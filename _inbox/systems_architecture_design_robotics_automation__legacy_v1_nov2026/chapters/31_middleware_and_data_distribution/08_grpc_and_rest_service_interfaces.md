## gRPC and REST Service Interfaces


### Introduction

A **service interface** is a request/response contract through which one component asks another to read state, change configuration, or perform an operation, and receives a result. In robotics and automation, service interfaces form the **control and management plane**: fleet managers submit missions, dashboards read robot state, configuration tools change parameters, MES and WMS systems integrate with robots, and on-robot services expose hardware functions to applications.

Two styles dominate:

- **REST** (Representational State Transfer, applied over HTTP) models the system as addressable **resources** manipulated through a small, uniform set of HTTP methods, usually with JSON representations.
- **gRPC** is a remote procedure call framework built on **HTTP/2** and **Protocol Buffers**, where a schema defines **services** and **methods**, and generated code provides typed clients and servers with deadlines, streaming, and a standard status model.

Service interfaces are **synchronous in intent**: the caller waits for an answer (or a streamed series of answers). They differ from publish/subscribe messaging, which decouples senders and receivers in time and fan-out. Mature robot systems use both: pub/sub for high-rate state distribution and RPC or REST for commands, queries, and administration.

**Key Points**

- REST excels at broad compatibility, cacheability, human debuggability, and third-party integration. gRPC excels at typed contracts, low overhead, deadlines, and streaming between services you control.
- Both can run over HTTP/2, so much of the transport efficiency gap is about encoding, contract, and streaming semantics rather than the wire protocol alone.
- A schema-first approach lets one Protocol Buffers definition drive gRPC services, a REST/JSON gateway, and OpenAPI documentation.
- Long-running robot operations (missions, docking, map builds) should be modeled as **operations with identifiers and status**, not as one blocking call.
- Retries, idempotency, deadlines, and explicit error semantics matter more than the choice of style.
- Neither style is suitable for hard real-time control loops or safety-rated functions. Both run over TCP, so latency and jitter are not bounded.

### Service Interface Landscape

| Technology | Model | Typical Transport | Typical Robotics/Automation Use | Limitations |
| --- | --- | --- | --- | --- |
| REST / JSON (OpenAPI) | Resources and HTTP methods | HTTP/1.1, HTTP/2, HTTP/3 | Dashboards, partner and enterprise integration, device management | Verbose payloads, no native bidirectional streaming |
| gRPC | Typed RPC with streaming | HTTP/2 | Service-to-service, robot agent to backend, on-robot microservices | Browser access needs a proxy or alternative protocol, heavier libraries |
| gRPC-Web and Connect | Browser-friendly RPC protocols | HTTP/1.1 or HTTP/2 | Web dashboards calling RPC services | Limited streaming modes in browsers |
| JSON-RPC 2.0 | Method calls encoded as JSON | HTTP, WebSocket | Lightweight device APIs | No standard schema or streaming model |
| GraphQL | Client-shaped queries | HTTP | Aggregated read APIs for dashboards | Complexity, weaker fit for commands |
| ROS 2 services and actions | Request/response and goal/feedback/result over the ROS middleware | DDS or other RMW | On-robot and LAN interaction between ROS 2 nodes | Tied to the ROS graph, awkward across WAN |
| Thrift, Cap'n Proto RPC | Schema-defined RPC | TCP, others | Specialized or legacy systems | Smaller ecosystems for robotics tooling |
| OPC UA client/server | Information-model services | OPC UA binary over TCP, others | Industrial controller and PLC integration | Own stack and modeling concepts |
| MQTT, AMQP, Zenoh | Messaging, queries | TCP, others | Telemetry, events, command queues | Different semantics, not request/response by default |

**Selection heuristics**

- Public or partner-facing integration, browser clients, and cacheable resources point to REST with OpenAPI.
- Internal, performance-sensitive, strongly typed service calls with streaming point to gRPC.
- High-rate fan-out to many consumers points to publish/subscribe, not RPC.
- Microcontrollers with tens of kilobytes of memory usually point to MQTT, CoAP, or a purpose-built lightweight client, with an agent or gateway exposing gRPC or REST upstream. [Inference] The gRPC core libraries are generally too heavy for small microcontrollers.

### REST Fundamentals

#### Constraints and Resource Modeling

REST is an architectural style with these constraints: client/server separation, statelessness (each request carries everything needed to process it), cacheability, a uniform interface, layered systems, and optional code on demand. In practice, "REST API" usually means resource-oriented URLs with standard HTTP semantics and JSON bodies.

**Robot fleet resource model**

```text
/v1/sites/{siteId}
/v1/robots                         collection of robots
/v1/robots/{robotId}               one robot
/v1/robots/{robotId}/config        configuration sub-resource
/v1/robots/{robotId}/missions      missions for a robot (POST creates one)
/v1/missions/{missionId}           one mission (state, progress, result)
/v1/missions/{missionId}/cancel    cancel action (POST)
/v1/maps/{mapId}                   map metadata, with bulk data by reference
```

**Naming and design guidelines**

- Use plural nouns for collections, stable opaque identifiers, and shallow nesting (two levels is usually enough).
- Model commands as the creation of a resource (a mission) or as a narrowly scoped action sub-resource (`/cancel`), instead of RPC-style verbs in paths.
- Return the resource that was created or changed, so clients need no extra read.
- Keep representation fields stable and additive. Use lowercase snake_case or camelCase consistently.

#### HTTP Method Semantics

| Method | Safe | Idempotent | Robotics Use |
| --- | --- | --- | --- |
| GET | Yes | Yes | Read robot state, list missions |
| HEAD | Yes | Yes | Check existence or size of a map without downloading it |
| PUT | No | Yes | Replace a configuration document |
| PATCH | No | Not guaranteed | Partial configuration update |
| DELETE | No | Yes | Remove a map or finished mission |
| POST | No | No (unless made so with a key) | Create a mission, trigger an action |

A **safe** method must not change server state in a way the client is accountable for. An **idempotent** method has the same intended effect whether it is sent once or several times, which makes it safe to retry after a timeout.

#### Status Codes

| Code | Meaning | Typical Use |
| --- | --- | --- |
| 200 | OK | Successful read or update |
| 201 | Created | Resource created, with `Location` |
| 202 | Accepted | Work accepted for asynchronous processing |
| 204 | No Content | Successful delete |
| 304 | Not Modified | Conditional GET with a matching ETag |
| 400 | Bad Request | Malformed request |
| 401 | Unauthorized | Missing or invalid credentials |
| 403 | Forbidden | Authenticated but not permitted |
| 404 | Not Found | Unknown resource |
| 409 | Conflict | State conflict (for example, a robot is already executing a mission) |
| 412 | Precondition Failed | `If-Match` did not match the current ETag |
| 415 | Unsupported Media Type | Wrong `Content-Type` |
| 422 | Unprocessable Content | Well-formed but semantically invalid |
| 428 | Precondition Required | Server requires a conditional request |
| 429 | Too Many Requests | Rate limited, with `Retry-After` |
| 500 | Internal Server Error | Unexpected server failure |
| 503 | Service Unavailable | Overloaded or draining, retry later |
| 504 | Gateway Timeout | Upstream did not answer in time |

#### Errors, Caching, Concurrency, and Evolution

- **Error format.** RFC 9457 defines "problem details" (`application/problem+json`) with `type`, `title`, `status`, `detail`, and `instance` members. Use one error shape across the whole API.
- **Conditional requests.** An `ETag` identifies a representation version. `If-None-Match` on GET returns 304 when unchanged, and `If-Match` on PUT or PATCH implements optimistic concurrency, returning 412 on a lost update.
- **Caching.** Static or slowly changing resources (maps, capability documents) can use `Cache-Control` with validators. Live state typically uses `no-cache` with ETags.
- **Idempotency keys.** A client sends an `Idempotency-Key` header (a unique value per logical operation) on POST. The server stores the result for that key and returns it on replays, so a retry after a timeout never creates a second mission.
- **Long-running operations.** Return `202 Accepted` with a `Location` header pointing to a status resource, which the client polls or watches.
- **Pagination.** Use cursor-based pagination (`page_size`, `page_token`, and a `next_page_token` in the response), which stays stable under concurrent inserts, rather than offsets.
- **Partial update.** JSON Merge Patch (RFC 7396) is simple, and JSON Patch (RFC 6902) expresses precise operations.
- **Versioning.** Put a major version in the path (`/v1`) and evolve additively within it. Signal retirement with `Deprecation` and `Sunset` (RFC 8594) headers.
- **Rate limiting.** Return 429 with `Retry-After`, and apply quotas per client identity.
- **Server push to browsers.** Server-Sent Events (`text/event-stream`, resumable with `Last-Event-ID`) or WebSocket complement REST for live updates.

#### Example: OpenAPI Description

```yaml
openapi: 3.1.0
info:
  title: Fleet API
  version: 1.0.0
paths:
  /v1/robots/{robotId}/missions:
    post:
      operationId: createMission
      summary: Submit a mission to a robot
      security:
        - bearerAuth: []
      parameters:
        - name: robotId
          in: path
          required: true
          schema: { type: string }
        - name: Idempotency-Key
          in: header
          required: true
          schema: { type: string, maxLength: 128 }
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/MissionRequest'
      responses:
        '202':
          description: Mission accepted
          headers:
            Location:
              schema: { type: string }
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Mission'
        '404':
          description: Unknown robot
          content:
            application/problem+json:
              schema:
                $ref: '#/components/schemas/Problem'
        '409':
          description: Robot cannot accept a mission in its current state
          content:
            application/problem+json:
              schema:
                $ref: '#/components/schemas/Problem'
        '429':
          description: Rate limited
components:
  securitySchemes:
    bearerAuth:
      type: http
      scheme: bearer
  schemas:
    MissionRequest:
      type: object
      required: [type, target]
      properties:
        type: { type: string, enum: [goto, dock] }
        target: { type: string, minLength: 1, maxLength: 64 }
        deadline_s: { type: integer, minimum: 1, maximum: 86400, default: 300 }
    Mission:
      type: object
      properties:
        mission_id: { type: string }
        robot_id: { type: string }
        state: { type: string, enum: [pending, running, succeeded, failed, cancelled] }
    Problem:
      type: object
      properties:
        type: { type: string }
        title: { type: string }
        status: { type: integer }
        detail: { type: string }
        instance: { type: string }
```

### gRPC Fundamentals

#### Architecture

gRPC defines services and messages in a `.proto` schema and generates client **stubs** and server **skeletons** for many languages. A client creates a **channel** (a managed, long-lived connection or connection pool to a target) and calls methods on a stub. The server registers service implementations and handles calls on worker threads or an event loop.

**Four RPC types**

| Type | Shape | Robotics Example |
| --- | --- | --- |
| Unary | One request, one response | `GetState`, `SubmitMission` |
| Server streaming | One request, a stream of responses | `WatchTelemetry`, `WatchMission` progress |
| Client streaming | A stream of requests, one response | Chunked `UploadMap` with a final summary |
| Bidirectional streaming | Two independent streams | `Teleop` commands and feedback |

#### Protocol on the Wire

gRPC maps each call to one HTTP/2 stream.

| Element | Value |
| --- | --- |
| Method and path | HTTP `POST` to `/{package.Service}/{Method}` |
| Content type | `application/grpc` (optionally `+proto`) |
| Request headers | `te: trailers`, optional `grpc-timeout` (the deadline), `grpc-encoding`, custom metadata |
| Message framing | 1-byte compressed flag, 4-byte big-endian length, then the serialized message |
| Response | HTTP 200 headers, `DATA` frames with framed messages, then **trailers** carrying `grpc-status` and `grpc-message` |
| Errors without a body | A "Trailers-Only" response puts status in the initial headers |

Because status travels in trailers, any proxy in the path must support HTTP/2 end to end and pass trailers through.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: HEADERS path, content-type application/grpc, grpc-timeout
    C->>S: DATA length-prefixed request message
    C->>S: END_STREAM half-close
    S-->>C: HEADERS 200 content-type application/grpc
    S-->>C: DATA length-prefixed response message
    S-->>C: TRAILERS grpc-status 0
    Note over C,S: If the deadline expires first the client resets the stream and sees DEADLINE_EXCEEDED
```

#### Status Codes

gRPC has its own status model, independent of HTTP status codes.

| Code | Name | Typical Meaning | HTTP Equivalent (gateway mapping) |
| --- | --- | --- | --- |
| 0 | OK | Success | 200 |
| 1 | CANCELLED | Caller cancelled | 499 (non-standard) |
| 2 | UNKNOWN | Unclassified error | 500 |
| 3 | INVALID_ARGUMENT | Bad input regardless of state | 400 |
| 4 | DEADLINE_EXCEEDED | Deadline passed (operation may or may not have completed) | 504 |
| 5 | NOT_FOUND | Entity missing | 404 |
| 6 | ALREADY_EXISTS | Entity already present | 409 |
| 7 | PERMISSION_DENIED | Authenticated but not allowed | 403 |
| 8 | RESOURCE_EXHAUSTED | Quota or capacity exhausted | 429 |
| 9 | FAILED_PRECONDITION | System not in the required state | 400 |
| 10 | ABORTED | Concurrency conflict | 409 |
| 11 | OUT_OF_RANGE | Value outside valid range | 400 |
| 12 | UNIMPLEMENTED | Method not supported | 501 |
| 13 | INTERNAL | Invariant broken | 500 |
| 14 | UNAVAILABLE | Transient failure, retry may succeed | 503 |
| 15 | DATA_LOSS | Unrecoverable data loss | 500 |
| 16 | UNAUTHENTICATED | Missing or invalid credentials | 401 |

**Choosing codes.** `INVALID_ARGUMENT` means the request is wrong regardless of system state, while `FAILED_PRECONDITION` means the request is valid but the system is not in a state to accept it (for example, a robot in a fault state). `UNAVAILABLE` is the code most clients treat as safely retryable for idempotent calls. For richer errors, attach structured details (such as `google.rpc.Status` with typed detail messages) in trailers.

When an HTTP proxy returns an HTTP error instead of a gRPC response, clients map it to a gRPC status (for example 401 to `UNAUTHENTICATED`, 403 to `PERMISSION_DENIED`, 404 to `UNIMPLEMENTED`, and 429, 502, 503, and 504 to `UNAVAILABLE`).

#### Deadlines and Cancellation

A **deadline** is an absolute time by which the call must complete. Clients specify a timeout, which gRPC converts to a deadline sent as `grpc-timeout`. Servers can read the remaining time and should abandon work when the client cancels or the deadline passes.

- Always set a deadline on every call. Without one, a call can wait indefinitely and exhaust resources.
- In multi-hop systems, each hop should pass the **remaining** time downstream. Some languages propagate this automatically through their context objects, while others (Python, for example) require you to pass `timeout=context.time_remaining()` explicitly.
- `DEADLINE_EXCEEDED` is ambiguous: the server may have finished the work. Pair mutating calls with idempotency keys.

#### Metadata, Interceptors, and Services Built In

- **Metadata** is a set of key-value headers (and trailers) used for authentication tokens, trace context, and request IDs. Binary keys end in `-bin`.
- **Interceptors** are middleware around client or server calls for authentication, logging, metrics, tracing, and retries.
- **Health checking** (`grpc.health.v1.Health`) is a standard service that load balancers and orchestrators can query, with `Check` and `Watch` methods.
- **Reflection** lets tools such as `grpcurl` discover services at runtime. Disable it on production endpoints that face untrusted networks.

### Protocol Buffers

#### Encoding

A serialized Protocol Buffers message is a sequence of **fields**, each encoded as a **tag** followed by a value. The tag combines the field number $n$ and a 3-bit wire type $w$:

$$\text{tag} = 8n + w$$

| Wire Type | Value | Used For |
| --- | --- | --- |
| VARINT | 0 | int32, int64, uint32, uint64, bool, enum, sint32, sint64 |
| I64 | 1 | fixed64, sfixed64, double |
| LEN | 2 | string, bytes, embedded messages, packed repeated fields |
| I32 | 5 | fixed32, sfixed32, float |

Field numbers 1 to 15 fit in a one-byte tag and numbers 16 to 2047 need two, so assign the lowest numbers to the most frequent fields. A **varint** stores 7 bits per byte (least significant group first) with the high bit signaling continuation, so a value needing $b$ bits occupies $\lceil b/7 \rceil$ bytes. Negative `int32` and `int64` values always take 10 bytes, so use `sint32` or `sint64` (ZigZag encoding) for fields that are often negative.

#### Schema Evolution Rules

- Never change the meaning or type of an existing field number, and never reuse a number. Mark retired numbers and names with `reserved`.
- Adding fields is backward and forward compatible. Old readers skip unknown fields, and new readers see defaults for absent ones.
- In proto3, scalar fields have no presence by default (a zero value equals "not set"). Use `optional` or wrapper or message types when "unset" must be distinguishable from zero.
- Make the first enum value a zero-valued `..._UNSPECIFIED` so a missing field is never mistaken for a real state.
- Use `oneof` for mutually exclusive alternatives, `map` for dictionaries, and well-known types (`Timestamp`, `Duration`, `FieldMask`, `Empty`) rather than inventing equivalents.
- Do not use `float` or `double` for identifiers, and do not put secrets or unbounded blobs in frequently sent messages.

#### Worked Example: Message Size

Consider this message:

```proto
message Pose {
  double x   = 1;
  double y   = 2;
  double yaw = 3;
}
```

Each `double` costs 1 tag byte plus 8 value bytes. A variant with `float` fields costs 1 tag byte plus 4 value bytes per field. Adding an `int64 t_ns = 4` field holding a Unix nanosecond timestamp (about $1.8 \times 10^{18}$, which needs 61 bits) costs 1 tag byte plus $\lceil 61/7 \rceil = 9$ varint bytes.

**Example**

```text
Pose with 3 doubles:            3 * (1 + 8)            = 27 bytes
Pose with 3 floats:             3 * (1 + 4)            = 15 bytes
Pose (doubles) + t_ns:          27 + (1 + 9)           = 37 bytes
gRPC message framing:           +5 bytes               = 42 bytes per message
HTTP/2 DATA frame header:       +9 bytes               = 51 bytes (headers and TCP/IP/TLS excluded)
JSON text {"x":12.41,"y":-3.07,"yaw":1.571}             = 33 bytes before the timestamp
```

**Output**

```text
Protobuf (doubles) 27 bytes, protobuf (floats) 15 bytes, equivalent JSON 33 bytes.
```

`float` halves the payload but carries about 7 significant decimal digits, which can lose centimeter-level precision for large map coordinates. Choose precision deliberately. The per-message framing and HTTP/2 overhead is small for streams on a persistent connection, but the **TLS, TCP, and IP overhead** often exceeds the application payload for tiny messages.

#### Canonical JSON Mapping

Protocol Buffers defines a standard JSON mapping used by REST gateways and tools such as `grpcurl`. Notable rules: field names become lowerCamelCase by default, `int64` and `uint64` values are encoded as JSON **strings** (to avoid precision loss in JavaScript), `bytes` is base64, enums are names, `Timestamp` is an RFC 3339 string, and `Duration` is a string such as `"3.5s"`. Clients that assume JSON numbers for 64-bit integers are a common source of bugs.

### Designing a Robot Service Contract

#### Example: robot.proto

```proto
syntax = "proto3";

package acme.robot.v1;

import "google/protobuf/duration.proto";
import "google/protobuf/field_mask.proto";
import "google/protobuf/timestamp.proto";

service RobotService {
  // Unary: current state snapshot.
  rpc GetState(GetStateRequest) returns (RobotState);

  // Server streaming: periodic telemetry for one robot.
  rpc WatchTelemetry(WatchTelemetryRequest) returns (stream TelemetrySample);

  // Unary and idempotent through request_id: accepts a mission and returns immediately.
  rpc SubmitMission(SubmitMissionRequest) returns (Mission);
  rpc GetMission(GetMissionRequest) returns (Mission);
  rpc CancelMission(CancelMissionRequest) returns (Mission);

  // Server streaming: mission events, resumable with after_seq.
  rpc WatchMission(WatchMissionRequest) returns (stream MissionEvent);

  // Client streaming: chunked map upload with a final summary.
  rpc UploadMap(stream MapChunk) returns (UploadMapResponse);

  // Bidirectional streaming: teleoperation commands and feedback.
  rpc Teleop(stream TeleopCommand) returns (stream TeleopFeedback);

  // Partial update of the robot configuration.
  rpc UpdateConfig(UpdateConfigRequest) returns (RobotConfig);
}

message Pose {
  double x = 1;
  double y = 2;
  double yaw = 3;
}

enum RobotMode {
  ROBOT_MODE_UNSPECIFIED = 0;
  ROBOT_MODE_IDLE = 1;
  ROBOT_MODE_EXECUTING = 2;
  ROBOT_MODE_CHARGING = 3;
  ROBOT_MODE_FAULT = 4;
}

message RobotState {
  string robot_id = 1;
  Pose pose = 2;
  float battery_percent = 3;
  RobotMode mode = 4;
  google.protobuf.Timestamp update_time = 5;
}

message GetStateRequest { string robot_id = 1; }

message WatchTelemetryRequest {
  string robot_id = 1;
  google.protobuf.Duration min_interval = 2;
}

message TelemetrySample {
  uint64 seq = 1;
  google.protobuf.Timestamp source_time = 2;
  Pose pose = 3;
  float battery_percent = 4;
}

enum MissionType {
  MISSION_TYPE_UNSPECIFIED = 0;
  MISSION_TYPE_GOTO = 1;
  MISSION_TYPE_DOCK = 2;
}

enum MissionState {
  MISSION_STATE_UNSPECIFIED = 0;
  MISSION_STATE_PENDING = 1;
  MISSION_STATE_RUNNING = 2;
  MISSION_STATE_SUCCEEDED = 3;
  MISSION_STATE_FAILED = 4;
  MISSION_STATE_CANCELLED = 5;
}

message MissionSpec {
  MissionType type = 1;
  string target = 2;
  google.protobuf.Duration deadline = 3;
}

message SubmitMissionRequest {
  string robot_id = 1;
  string request_id = 2;   // client-generated UUID, reused on every retry
  MissionSpec spec = 3;
}

message Mission {
  string mission_id = 1;
  string robot_id = 2;
  MissionState state = 3;
  MissionSpec spec = 4;
  google.protobuf.Timestamp create_time = 5;
  google.protobuf.Timestamp update_time = 6;
  string failure_reason = 7;
  reserved 8, 9;           // retired field numbers must never be reused
  reserved "legacy_priority";
}

message GetMissionRequest { string mission_id = 1; }
message CancelMissionRequest { string mission_id = 1; }

message WatchMissionRequest {
  string mission_id = 1;
  uint64 after_seq = 2;    // resume after this event sequence number
}

message MissionEvent {
  uint64 seq = 1;
  google.protobuf.Timestamp event_time = 2;
  oneof payload {
    MissionState state_change = 3;
    float progress_percent = 4;
  }
}

message MapChunk {
  oneof content {
    MapHeader header = 1;  // first message
    bytes data = 2;        // subsequent messages, keep each well under the message size limit
  }
}

message MapHeader {
  string map_id = 1;
  uint64 total_bytes = 2;
  bytes sha256 = 3;
}

message UploadMapResponse {
  uint64 bytes_received = 1;
  bool accepted = 2;
}

message TeleopCommand {
  uint64 seq = 1;
  google.protobuf.Timestamp command_time = 2;
  float linear_mps = 3;
  float angular_rps = 4;
}

message TeleopFeedback {
  uint64 ack_seq = 1;
  Pose pose = 2;
  bool speed_limited = 3;
}

message RobotConfig {
  float max_speed_mps = 1;
  float low_battery_percent = 2;
}

message UpdateConfigRequest {
  string robot_id = 1;
  RobotConfig config = 2;
  google.protobuf.FieldMask update_mask = 3;
}
```

**Contract design guidelines**

- Put an explicit version in the package name (`acme.robot.v1`) and add a new package for breaking changes.
- Return the full resource from mutating calls.
- Use a client-generated `request_id` for all non-idempotent calls so retries are safe.
- Use resumable watch streams (`after_seq`) so a reconnecting client does not lose or replay events blindly.
- Keep streamed messages small and bounded, and transfer large blobs in chunks with a header and a checksum, or by reference.
- Use `FieldMask` for partial updates, and `page_size`, `page_token`, and `next_page_token` for list methods.
- Lint and break-check schemas in continuous integration with a tool such as `buf`.

### Comparing REST and gRPC

| Dimension | REST / JSON | gRPC |
| --- | --- | --- |
| Contract | OpenAPI (optional, often retrofitted) | `.proto` (required, central) |
| Encoding | Text (JSON), human readable | Binary protobuf, compact |
| Transport | HTTP/1.1, HTTP/2, HTTP/3 | HTTP/2 |
| Streaming | SSE, WebSocket, chunked responses (add-ons) | Native server, client, and bidirectional streaming |
| Browser support | Native | gRPC-Web or Connect through a proxy or compatible server |
| Caching | HTTP caching and CDNs work naturally | No standard HTTP caching |
| Tooling and debugging | `curl`, browsers, universal | `grpcurl`, generated clients, binary payloads need tooling |
| Code generation | Optional, varied quality | First class, consistent across languages |
| Error model | HTTP status plus problem details | Fixed status codes plus typed details |
| Deadlines | Client timeouts only, no standard propagation | Built-in deadline and cancellation |
| Evolution | Convention-based | Field-number rules enforced by the toolchain |
| Load balancing | Any L4 or L7 balancer | Needs L7-aware or client-side balancing for even spread |
| Typical audience | External developers, partners, UIs | Internal services and robot agents |

[Unverified] Claims such as "gRPC is N times faster" depend heavily on payload shape, language runtime, connection reuse, and network conditions. Benchmark with representative payloads before using performance as a deciding factor.

#### Recommended Interface by Scenario

| Scenario | Prefer | Reason |
| --- | --- | --- |
| Browser dashboard and third-party integration | REST (OpenAPI) | Universal clients, caching, easy debugging |
| Fleet backend to robot agent commands | gRPC | Typed contract, deadlines, streaming, mTLS |
| Few clients watching one robot's state | gRPC server stream | Flow control and backpressure |
| Many consumers of the same telemetry | Publish/subscribe (MQTT, Zenoh, DDS) | Efficient fan-out |
| Robot configuration management | REST with ETags, or gRPC with `FieldMask` | Resource semantics and optimistic concurrency |
| Bulk map or firmware transfer | HTTP with pre-signed URLs and `Range` support | Avoids message size limits, uses object storage |
| Teleoperation | gRPC bidirectional stream or a dedicated low-latency media transport | Continuous bidirectional flow, with a local watchdog on the robot |
| On-robot service-to-service calls | gRPC over a Unix domain socket | Low overhead, typed contracts, local-only exposure |
| Microcontrollers | CoAP, MQTT, Zenoh-Pico, or a gateway | Memory and power constraints |

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="100%" role="img" aria-label="Service Interface Layers (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Service Interface Layers (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Service Interface Layers (svg_diagram)</text>
<text x="100" y="68" text-anchor="middle" font-size="12" fill="#4a5568">Clients</text>
<rect x="15" y="85" width="170" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="100" y="108" text-anchor="middle" fill="#1a202c">Web dashboard</text>
<text x="100" y="126" text-anchor="middle" font-size="11" fill="#1a202c">REST and SSE</text>
<rect x="15" y="155" width="170" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="100" y="178" text-anchor="middle" fill="#1a202c">WMS, MES, ERP</text>
<text x="100" y="196" text-anchor="middle" font-size="11" fill="#1a202c">REST and webhooks</text>
<rect x="15" y="225" width="170" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="100" y="248" text-anchor="middle" fill="#1a202c">Internal services</text>
<text x="100" y="266" text-anchor="middle" font-size="11" fill="#1a202c">gRPC</text>
<rect x="245" y="105" width="150" height="145" rx="8" fill="#e3edf9" stroke="#4a5568" />
<text x="320" y="135" text-anchor="middle" font-weight="bold" fill="#1a202c">API Gateway</text>
<text x="320" y="157" text-anchor="middle" font-size="12" fill="#1a202c">TLS termination</text>
<text x="320" y="177" text-anchor="middle" font-size="12" fill="#1a202c">authN, rate limits</text>
<text x="320" y="197" text-anchor="middle" font-size="12" fill="#1a202c">REST to gRPC mapping</text>
<text x="320" y="217" text-anchor="middle" font-size="12" fill="#1a202c">routing, tracing</text>
<line x1="185" y1="112" x2="245" y2="150" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrS)" />
<line x1="185" y1="182" x2="245" y2="178" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrS)" />
<line x1="185" y1="252" x2="245" y2="208" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrS)" />
<rect x="445" y="105" width="145" height="145" rx="8" fill="#fdf1e3" stroke="#4a5568" />
<text x="517" y="135" text-anchor="middle" font-weight="bold" fill="#1a202c">Fleet Backend</text>
<text x="517" y="157" text-anchor="middle" font-size="12" fill="#1a202c">gRPC services</text>
<text x="517" y="177" text-anchor="middle" font-size="12" fill="#1a202c">missions, state, maps</text>
<text x="517" y="197" text-anchor="middle" font-size="12" fill="#1a202c">queues and database</text>
<text x="517" y="217" text-anchor="middle" font-size="12" fill="#1a202c">idempotency store</text>
<line x1="395" y1="178" x2="445" y2="178" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrS)" />
<rect x="630" y="50" width="165" height="270" rx="10" fill="none" stroke="#718096" stroke-dasharray="6 4" />
<text x="642" y="70" fill="#4a5568" font-size="12">Robot</text>
<rect x="645" y="85" width="135" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="712" y="108" text-anchor="middle" fill="#1a202c">Robot agent</text>
<text x="712" y="126" text-anchor="middle" font-size="11" fill="#1a202c">gRPC server, mTLS</text>
<rect x="645" y="155" width="135" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="712" y="178" text-anchor="middle" fill="#1a202c">ROS 2 bridge</text>
<text x="712" y="196" text-anchor="middle" font-size="11" fill="#1a202c">services and actions</text>
<rect x="645" y="225" width="135" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="712" y="248" text-anchor="middle" fill="#1a202c">Hardware services</text>
<text x="712" y="266" text-anchor="middle" font-size="11" fill="#1a202c">gRPC on Unix socket</text>
<line x1="590" y1="150" x2="645" y2="112" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrS)" />
<line x1="712" y1="140" x2="712" y2="155" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrS)" />
<line x1="712" y1="210" x2="712" y2="225" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrS)" />
<text x="400" y="355" text-anchor="middle" font-size="12" fill="#1a202c">Robots dial out or are reached only through the gateway and backend, never exposed directly to the internet.</text>
<text x="400" y="375" text-anchor="middle" font-size="12" fill="#1a202c">Commands carry deadlines and idempotency keys. Long operations return an identifier and are watched.</text>
<text x="400" y="395" text-anchor="middle" font-size="12" fill="#1a202c">Safety-rated stops and motion limits stay in local safety hardware, outside this path.</text>
</svg>

**Key Points**

- The gateway is the single place for TLS termination, external authentication, rate limiting, and REST-to-gRPC mapping.
- Internal traffic stays on gRPC with mutual TLS, and the on-robot hardware services are reachable only through local sockets.
- The robot agent is the only network-facing component on the robot.

### Single Source of Truth: One Schema, Two Interfaces

A schema-first workflow can generate both interfaces from one `.proto` file:

```mermaid
flowchart LR
    P["robot.proto source of truth"] --> G1["Generated gRPC stubs"]
    P --> G2["HTTP mapping annotations"]
    P --> G3["Generated OpenAPI document"]
    G1 --> S["gRPC server"]
    C1["gRPC clients"] --> S
    C2["Browsers and partners"] --> GW["REST gateway or Envoy transcoder"]
    GW --> S
    G2 -.-> GW
    G3 -.-> D["Documentation and client SDKs"]
```

#### HTTP Annotations

```proto
import "google/api/annotations.proto";

service RobotService {
  rpc GetState(GetStateRequest) returns (RobotState) {
    option (google.api.http) = { get: "/v1/robots/{robot_id}/state" };
  }
  rpc SubmitMission(SubmitMissionRequest) returns (Mission) {
    option (google.api.http) = {
      post: "/v1/robots/{robot_id}/missions"
      body: "spec"
    };
  }
  rpc CancelMission(CancelMissionRequest) returns (Mission) {
    option (google.api.http) = { post: "/v1/missions/{mission_id}/cancel" body: "*" };
  }
}
```

**Gateway options and caveats**

- **grpc-gateway** generates a reverse proxy in Go that translates REST/JSON into gRPC calls. **Envoy's gRPC-JSON transcoder** performs the same mapping inside a proxy using the schema descriptor.
- Path variables map to request fields, and `body` selects which field the JSON body populates (`"*"` for the whole request).
- Server-streaming methods surface as streamed JSON (typically newline-delimited). Bidirectional streaming has no REST equivalent.
- The gateway translates gRPC status codes into HTTP status codes using the standard mapping, and the response body carries the status details.
- Headers such as `Idempotency-Key` must be mapped to request fields or metadata explicitly, so verify the mapping configuration of your gateway.

#### Browser Access to gRPC

Browsers cannot access HTTP/2 framing and trailers directly. Options:

- **gRPC-Web**: a protocol variant with a translating proxy (such as Envoy) in front of the server. It supports unary and server streaming only.
- **Connect**: a family of libraries whose protocol works over HTTP/1.1 or HTTP/2, serves browsers directly, and can also speak gRPC and gRPC-Web.
- **REST gateway**: expose the same schema as REST/JSON for browsers, as shown above.

### Reliability: Deadlines, Retries, and Idempotency

#### Retry Policy

A retry is safe only when the operation is idempotent, or when the server deduplicates by an idempotency key. gRPC supports **transparent retries** (when the request never left the client or never reached application code) and a configurable **retry policy** in the service config.

| Parameter | Meaning |
| --- | --- |
| `maxAttempts` | Total attempts including the first (implementations cap this at a small number such as 5) |
| `initialBackoff`, `maxBackoff`, `backoffMultiplier` | Bounds and growth of the delay between attempts |
| `retryableStatusCodes` | Codes that trigger a retry, normally `UNAVAILABLE` only |
| `retryThrottling` | A token bucket (`maxTokens`, `tokenRatio`) that suppresses retries when failures are widespread |

The delay before retry attempt $k$ (counting from 1) is drawn uniformly at random:

$$d_k = \text{Uniform}\left(0,\; \min\left(b_0 \cdot m^{k-1},\; b_{max}\right)\right)$$

where $b_0$ is the initial backoff, $m$ the multiplier, and $b_{max}$ the maximum backoff. Randomization prevents synchronized retry waves from many clients. Streaming calls are retried only before the response has been committed (before the client has received headers or messages), after which the application must resume from its own state.

**Retry amplification.** With per-attempt failure probability $p$ and at most $m$ attempts, the expected number of attempts per call is:

$$E[A] = \sum_{k=0}^{m-1} p^k = \frac{1 - p^m}{1 - p}$$

**Example**

For $p = 0.2$ and $m = 3$, $E[A] = (1 - 0.008) / 0.8 = 1.24$, so load rises by about 24%. During a widespread outage, where $p$ approaches 1, $E[A]$ approaches $m$, which triples the load on a struggling server. This is why throttling and a cap on attempts matter, and why multi-hop retry stacking (each layer retrying three times) can multiply load geometrically.

#### Idempotency and Operation Identity

- Clients generate one `request_id` (or `Idempotency-Key`) per logical command and reuse it on every retry.
- The server stores the key together with the outcome for a bounded retention window, and returns the stored outcome on replays. If the same key arrives with a different request body, reject it as a conflict.
- For commands to robots, also include a deadline or expiry, so a queued or retried command is not executed long after it was meaningful.

#### Long-Running Operations

```mermaid
sequenceDiagram
    participant U as Client
    participant A as Fleet API
    participant R as Robot agent
    U->>A: POST missions with Idempotency-Key
    A-->>U: 202 Accepted and Location header
    A->>R: SubmitMission with request_id
    R-->>A: Mission PENDING
    U->>A: GET mission status
    A-->>U: 200 state RUNNING
    R-->>A: WatchMission event SUCCEEDED
    U->>A: GET mission status
    A-->>U: 200 state SUCCEEDED
```

- Return quickly with an identifier and a status resource, and let clients poll with `GET`, watch with a server stream or SSE, or receive a webhook callback.
- Keep a bounded `RUNNING` state history, and persist mission state in the backend so that it survives robot reconnects.
- Model cancellation as its own idempotent call, and make the final state authoritative: a cancel request on a finished mission returns the finished mission rather than an error.
- Do not hold an RPC open for the duration of a mission. Long-held calls are exposed to deadlines, proxy idle timeouts, and connection resets.

### Flow Control, Message Size, and Throughput

HTTP/2 uses **flow control windows** at the stream and connection level. A sender may transmit at most one window of unacknowledged data per round trip, so sustained throughput on a stream is bounded by:

$$\lambda_{max} \approx \frac{W}{RTT}$$

where $W$ is the window size in bytes and $RTT$ the round-trip time.

**Example**

With the HTTP/2 default initial window of 65,535 bytes and an RTT of 100 ms:

```text
65,535 B / 0.1 s = 655,350 B/s, about 5.2 Mbit/s per stream
```

Many gRPC implementations grow windows dynamically by estimating the bandwidth-delay product, and they expose settings to raise initial windows, so actual limits vary by implementation and configuration. Long, high-latency links such as cellular uplinks are where window sizing and congestion control matter most.

**Concurrency sizing.** By Little's law, the number of in-flight calls is:

$$N = \lambda \cdot T$$

for arrival rate $\lambda$ and mean call duration $T$. At 200 calls per second and 50 ms mean latency, about 10 calls are in flight on average. Provision worker capacity and concurrency limits with headroom above that average.

**Message size practices**

- Many gRPC implementations limit the maximum **received** message size by default (4 MiB is a common default), and large messages increase memory use and latency for other calls on the same connection. Raise limits deliberately, and stream large payloads in chunks.
- Per-message gzip compression is supported through `grpc-encoding`, but it adds CPU cost and rarely helps for small messages. Test before enabling.
- Large binary artifacts (maps, point clouds, firmware images) are better delivered through object storage with short-lived pre-signed URLs, with the API carrying only metadata and a checksum.
- Bound every server-side stream buffer. A slow consumer on a server-streaming call must not make the server queue unbounded data. Prefer dropping stale samples for telemetry and applying backpressure for data that must arrive.

### Load Balancing, Discovery, and Connections

- gRPC clients keep **long-lived HTTP/2 connections** and multiplex many calls on each. A plain L4 (TCP) load balancer balances connections, not calls, so a few busy clients can overload one backend. Use an L7 proxy that understands HTTP/2, or **client-side load balancing** with a name resolver that returns multiple addresses.
- The default policy `pick_first` uses one backend. Use `round_robin` (set through the service config) or an xDS-driven policy for per-call distribution.
- Use the standard health-checking service so balancers remove draining or unhealthy backends. During shutdown, mark the service not serving, stop accepting new work, and allow in-flight calls to finish within a grace period.
- Set connection limits such as maximum connection age on servers so clients periodically re-resolve addresses and rebalance.
- **Keepalive** pings detect dead connections (for example, after a Wi-Fi roam or NAT timeout). Servers enforce a minimum interval for client pings, and clients that ping too often receive a GOAWAY with a "too many pings" error. Align client and server keepalive settings, and verify defaults for your language and version.
- Local services can use a Unix domain socket target (for example `unix:///run/robot/hal.sock`), which avoids network exposure and TLS overhead for same-host calls.

### Security

| Threat | Mitigation |
| --- | --- |
| Eavesdropping or tampering | TLS 1.2 or later (prefer 1.3) for every non-local connection |
| Robot or service impersonation | Mutual TLS with a unique certificate per robot and service, keys stored in a TPM or secure element where available |
| Stolen user credentials | Short-lived OAuth 2.0 access tokens (for example JWT) sent as `authorization: Bearer ...` metadata or header, with audience and scope checks |
| Over-broad access | Per-method authorization (role or scope per operation), and per-robot scoping (a robot identity can act only on its own resources) |
| Injection and malformed input | Schema validation, length limits on strings and repeated fields, enum validation, and strict content types |
| Resource exhaustion | Limits on message size, concurrent calls per client, stream count, and call rate, with `RESOURCE_EXHAUSTED` or 429 responses |
| Information disclosure | Disable gRPC reflection and debug endpoints on exposed listeners, return generic error details to external callers |
| Browser attacks on REST | Strict CORS allow lists (no wildcard with credentials), CSRF defenses when cookies authenticate requests, secure headers |
| Replay of commands | Idempotency keys with bounded retention, command expiry, and sequence numbers on streams |
| Credential lifecycle | Automated issuance and rotation, revocation procedures, and secret storage outside images and repositories |

**Notes**

- Per-call credentials in gRPC (tokens) require a secure channel, and client libraries refuse to attach them to plaintext channels in most configurations.
- Terminate TLS either at the gateway or end to end. When a proxy terminates TLS, protect the hop from proxy to service with mTLS or a trusted network boundary.
- Service meshes (Envoy-based or otherwise) can provide mTLS, retries, and telemetry transparently for backend services. Running a full sidecar on a resource-limited robot is rarely worthwhile, so use a robot-side agent instead.

### Client and Server Implementation

#### Example: gRPC Server (Python)

The server uses mutual TLS, a bearer-token interceptor, health checking, bounded concurrency, idempotent mission submission, and a cancellable telemetry stream. Library APIs follow `grpcio` and may vary by version. The `robot_pb2` modules are generated from the schema with `python -m grpc_tools.protoc -I. --python_out=. --grpc_python_out=. robot.proto`.

```python
#!/usr/bin/env python3
"""gRPC robot service with mTLS, auth interceptor, health, and idempotent commands."""
import threading
import uuid
from concurrent import futures

import grpc
from google.protobuf.timestamp_pb2 import Timestamp
from grpc_health.v1 import health, health_pb2, health_pb2_grpc

import robot_pb2
import robot_pb2_grpc


def now_ts():
    ts = Timestamp()
    ts.GetCurrentTime()
    return ts


def read_state(robot_id):
    # Replace with a read from the robot application or a state cache.
    if robot_id != "r042":
        return None
    return robot_pb2.RobotState(
        robot_id=robot_id,
        pose=robot_pb2.Pose(x=12.41, y=-3.07, yaw=1.571),
        battery_percent=87.5,
        mode=robot_pb2.ROBOT_MODE_IDLE,
        update_time=now_ts(),
    )


def validate_token(token):
    # Placeholder: verify signature, expiry, audience, and scopes of a JWT.
    return bool(token)


class BearerAuthInterceptor(grpc.ServerInterceptor):
    def __init__(self, validate):
        self._validate = validate

        def deny(request, context):
            context.abort(grpc.StatusCode.UNAUTHENTICATED, "invalid or missing token")

        self._deny = grpc.unary_unary_rpc_method_handler(deny)

    def intercept_service(self, continuation, handler_call_details):
        if handler_call_details.method.startswith("/grpc.health.v1.Health/"):
            return continuation(handler_call_details)
        metadata = dict(handler_call_details.invocation_metadata)
        token = metadata.get("authorization", "").removeprefix("Bearer ")
        if self._validate(token):
            return continuation(handler_call_details)
        return self._deny  # test the deny path for streaming methods in your grpcio version


class RobotService(robot_pb2_grpc.RobotServiceServicer):
    def __init__(self):
        self._lock = threading.Lock()
        self._missions = {}    # mission_id -> Mission
        self._by_request = {}  # (robot_id, request_id) -> mission_id

    def GetState(self, request, context):
        if not request.robot_id:
            context.abort(grpc.StatusCode.INVALID_ARGUMENT, "robot_id is required")
        state = read_state(request.robot_id)
        if state is None:
            context.abort(grpc.StatusCode.NOT_FOUND, f"unknown robot {request.robot_id}")
        return state

    def WatchTelemetry(self, request, context):
        interval = max(request.min_interval.ToTimedelta().total_seconds(), 0.05)
        stop = threading.Event()
        context.add_callback(stop.set)  # fires when the client cancels or the deadline passes
        seq = 0
        while not stop.wait(interval):
            state = read_state(request.robot_id)
            if state is None:
                context.abort(grpc.StatusCode.NOT_FOUND, "unknown robot")
            seq += 1
            yield robot_pb2.TelemetrySample(
                seq=seq, source_time=now_ts(), pose=state.pose,
                battery_percent=state.battery_percent)

    def SubmitMission(self, request, context):
        if not request.request_id:
            context.abort(grpc.StatusCode.INVALID_ARGUMENT, "request_id is required")
        remaining = context.time_remaining()
        if remaining is not None and remaining < 0.05:
            context.abort(grpc.StatusCode.DEADLINE_EXCEEDED, "not enough time left")
        key = (request.robot_id, request.request_id)
        with self._lock:
            existing = self._by_request.get(key)
            if existing is not None:  # replayed request: return the stored outcome
                return self._missions[existing]
            mission = robot_pb2.Mission(
                mission_id=str(uuid.uuid4()),
                robot_id=request.robot_id,
                state=robot_pb2.MISSION_STATE_PENDING,
                spec=request.spec,
                create_time=now_ts(),
            )
            self._missions[mission.mission_id] = mission
            self._by_request[key] = mission.mission_id
        return mission  # return a copy in production code

    def GetMission(self, request, context):
        mission = self._missions.get(request.mission_id)
        if mission is None:
            context.abort(grpc.StatusCode.NOT_FOUND, "unknown mission")
        return mission


def serve():
    with open("/etc/robot/server.key", "rb") as f:
        key = f.read()
    with open("/etc/robot/server.crt", "rb") as f:
        cert = f.read()
    with open("/etc/robot/ca.crt", "rb") as f:
        ca = f.read()
    creds = grpc.ssl_server_credentials(
        [(key, cert)], root_certificates=ca, require_client_auth=True)

    server = grpc.server(
        futures.ThreadPoolExecutor(max_workers=32),
        interceptors=[BearerAuthInterceptor(validate_token)],
        maximum_concurrent_rpcs=64,   # excess calls fail with RESOURCE_EXHAUSTED
        options=[
            ("grpc.max_receive_message_length", 4 * 1024 * 1024),
            ("grpc.keepalive_time_ms", 60000),
            ("grpc.keepalive_timeout_ms", 10000),
            ("grpc.http2.min_ping_interval_without_data_ms", 20000),
            ("grpc.keepalive_permit_without_calls", 1),
        ],
    )
    robot_pb2_grpc.add_RobotServiceServicer_to_server(RobotService(), server)

    health_servicer = health.HealthServicer()
    health_pb2_grpc.add_HealthServicer_to_server(health_servicer, server)
    health_servicer.set("", health_pb2.HealthCheckResponse.SERVING)
    health_servicer.set("acme.robot.v1.RobotService", health_pb2.HealthCheckResponse.SERVING)

    server.add_secure_port("[::]:50051", creds)
    server.start()
    try:
        server.wait_for_termination()
    except KeyboardInterrupt:
        health_servicer.enter_graceful_shutdown()  # report NOT_SERVING while draining
        server.stop(grace=10).wait()


if __name__ == "__main__":
    serve()
```

A synchronous Python server dedicates one worker thread to each active call, so many long-lived streams exhaust the pool. For many concurrent streams, use `grpc.aio` or a language runtime built for it.

#### Example: gRPC Client with Retry Policy (Python)

```python
import json
import uuid

import grpc

import robot_pb2
import robot_pb2_grpc

SERVICE_CONFIG = json.dumps({
    "methodConfig": [{
        "name": [{"service": "acme.robot.v1.RobotService"}],   # all methods of the service
        "retryPolicy": {
            "maxAttempts": 4,
            "initialBackoff": "0.1s",
            "maxBackoff": "2s",
            "backoffMultiplier": 2,
            "retryableStatusCodes": ["UNAVAILABLE"],
        },
    }],
    "retryThrottling": {"maxTokens": 10, "tokenRatio": 0.1},
    "loadBalancingConfig": [{"round_robin": {}}],
})


def make_channel(target, ca, cert, key, token):
    channel_creds = grpc.ssl_channel_credentials(
        root_certificates=ca, private_key=key, certificate_chain=cert)
    call_creds = grpc.access_token_call_credentials(token)
    creds = grpc.composite_channel_credentials(channel_creds, call_creds)
    return grpc.secure_channel(target, creds, options=[
        ("grpc.service_config", SERVICE_CONFIG),
        ("grpc.enable_retries", 1),
        ("grpc.keepalive_time_ms", 30000),
        ("grpc.keepalive_timeout_ms", 10000),
        ("grpc.keepalive_permit_without_calls", 1),
    ])


def submit_goto(stub, robot_id, target, request_id=None):
    # Generate the request_id once per logical command and reuse it on any manual retry.
    request_id = request_id or str(uuid.uuid4())
    request = robot_pb2.SubmitMissionRequest(
        robot_id=robot_id,
        request_id=request_id,
        spec=robot_pb2.MissionSpec(type=robot_pb2.MISSION_TYPE_GOTO, target=target),
    )
    try:
        return stub.SubmitMission(request, timeout=3.0)   # always set a deadline
    except grpc.RpcError as err:
        code = err.code()
        if code == grpc.StatusCode.DEADLINE_EXCEEDED:
            # The robot may have accepted the mission. Retry with the same request_id.
            return stub.SubmitMission(request, timeout=3.0)
        raise


def watch_telemetry(stub, robot_id, seconds):
    call = stub.WatchTelemetry(
        robot_pb2.WatchTelemetryRequest(robot_id=robot_id), timeout=seconds)
    try:
        for sample in call:
            print(sample.seq, sample.pose.x, sample.pose.y)
    except grpc.RpcError as err:
        if err.code() != grpc.StatusCode.DEADLINE_EXCEEDED:   # expected when the window ends
            raise
    finally:
        call.cancel()
```

#### Example: REST Service (Python, FastAPI)

This service demonstrates optimistic concurrency with `ETag` and `If-Match`, idempotent `POST` with `Idempotency-Key`, asynchronous acceptance with `202` and `Location`, and problem-details errors. It assumes FastAPI and Pydantic v2.

```python
import hashlib
import json
import uuid

from fastapi import FastAPI, Header, Request, Response
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field

app = FastAPI(title="Fleet API", version="1.0.0")

ROBOTS = {"r042": {"id": "r042", "mode": "idle", "battery_percent": 87.5,
                   "config": {"max_speed_mps": 1.2}}}
MISSIONS = {}
IDEMPOTENT = {}   # (robot_id, key) -> mission_id


class ApiProblem(Exception):
    def __init__(self, status, title, detail):
        self.status, self.title, self.detail = status, title, detail


@app.exception_handler(ApiProblem)
async def on_problem(request: Request, exc: ApiProblem):
    body = {"type": "about:blank", "title": exc.title, "status": exc.status,
            "detail": exc.detail, "instance": request.url.path}
    return JSONResponse(body, status_code=exc.status, media_type="application/problem+json")


def etag_of(doc):
    digest = hashlib.sha256(json.dumps(doc, sort_keys=True).encode()).hexdigest()[:16]
    return f'"{digest}"'


class RobotConfig(BaseModel):
    max_speed_mps: float = Field(gt=0, le=2.0)


class MissionRequest(BaseModel):
    type: str = Field(pattern="^(goto|dock)$")
    target: str = Field(min_length=1, max_length=64)
    deadline_s: int = Field(default=300, ge=1, le=86400)


def require_robot(robot_id):
    robot = ROBOTS.get(robot_id)
    if robot is None:
        raise ApiProblem(404, "Robot not found", f"No robot with id {robot_id}")
    return robot


@app.get("/v1/robots/{robot_id}")
def get_robot(robot_id: str):
    return require_robot(robot_id)


@app.get("/v1/robots/{robot_id}/config")
def get_config(robot_id: str, if_none_match: str | None = Header(default=None)):
    config = require_robot(robot_id)["config"]
    tag = etag_of(config)
    if if_none_match == tag:
        return Response(status_code=304, headers={"ETag": tag})
    return JSONResponse(config, headers={"ETag": tag, "Cache-Control": "no-cache"})


@app.put("/v1/robots/{robot_id}/config")
def put_config(robot_id: str, cfg: RobotConfig, if_match: str | None = Header(default=None)):
    robot = require_robot(robot_id)
    if if_match is None:
        raise ApiProblem(428, "Precondition required", "Send If-Match with the current ETag")
    if if_match != etag_of(robot["config"]):
        raise ApiProblem(412, "Precondition failed", "Configuration changed since it was read")
    robot["config"] = cfg.model_dump()
    return JSONResponse(robot["config"], headers={"ETag": etag_of(robot["config"])})


@app.post("/v1/robots/{robot_id}/missions", status_code=202)
def create_mission(robot_id: str, body: MissionRequest,
                   idempotency_key: str | None = Header(default=None)):
    robot = require_robot(robot_id)
    if not idempotency_key:
        raise ApiProblem(400, "Missing Idempotency-Key", "Send a unique Idempotency-Key header")
    if robot["mode"] == "fault":
        raise ApiProblem(409, "Robot unavailable", "Robot is in a fault state")
    key = (robot_id, idempotency_key)
    mission_id = IDEMPOTENT.get(key)
    if mission_id is None:   # a replay with a different body should be rejected in production
        mission_id = str(uuid.uuid4())
        MISSIONS[mission_id] = {"mission_id": mission_id, "robot_id": robot_id,
                                "state": "pending", **body.model_dump()}
        IDEMPOTENT[key] = mission_id
    return JSONResponse(MISSIONS[mission_id], status_code=202,
                        headers={"Location": f"/v1/missions/{mission_id}"})


@app.get("/v1/missions/{mission_id}")
def get_mission(mission_id: str):
    mission = MISSIONS.get(mission_id)
    if mission is None:
        raise ApiProblem(404, "Mission not found", f"No mission with id {mission_id}")
    return mission


@app.post("/v1/missions/{mission_id}/cancel")
def cancel_mission(mission_id: str):
    mission = get_mission(mission_id)
    if mission["state"] in ("pending", "running"):   # idempotent: finished missions are returned as is
        mission["state"] = "cancelled"
    return mission
```

By default, FastAPI returns its own 422 body for validation errors. Register an additional handler if you want those responses in problem-details form as well.

#### Command-Line Tools

```bash
# REST: create a mission (replaying the same Idempotency-Key returns the same mission)
curl -i -X POST https://api.example.com/v1/robots/r042/missions \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -H 'Idempotency-Key: 6f1c2d1e-7a9b-4c53-9a58-2f7e8d1b0c42' \
  -d '{"type":"goto","target":"dock_A","deadline_s":300}'

# gRPC: call a method using the schema file instead of server reflection
grpcurl -cacert ca.crt -cert client.crt -key client.key \
  -proto robot.proto \
  -d '{"robot_id":"r042"}' \
  robot-api.example.com:50051 acme.robot.v1.RobotService/GetState

# gRPC: check service health
grpcurl -cacert ca.crt -cert client.crt -key client.key \
  robot-api.example.com:50051 grpc.health.v1.Health/Check
```

**Output**

```text
HTTP/2 202
location: /v1/missions/3d0b7a52-6e1c-4b6f-8a1d-0c9b4f2a7e11
content-type: application/json

{"mission_id":"3d0b7a52-...","robot_id":"r042","state":"pending","type":"goto","target":"dock_A","deadline_s":300}

{
  "robotId": "r042",
  "pose": { "x": 12.41, "y": -3.07, "yaw": 1.571 },
  "batteryPercent": 87.5,
  "mode": "ROBOT_MODE_IDLE"
}
```

### Integration with ROS 2 and Industrial Systems

#### Mapping ROS 2 Concepts to Service Interfaces

ROS 2 **topics** are publish/subscribe streams, **services** are synchronous request/response calls between nodes, and **actions** are long-running goals with feedback, a final result, and cancellation. All three run over the ROS 2 middleware layer (RMW), which is often DDS-based and tuned for a local network, not for WAN exposure.

| ROS 2 Concept | Service Interface Mapping | Notes |
| --- | --- | --- |
| Service | Unary RPC or `POST`/`GET` | Apply a deadline matching the ROS service timeout |
| Action | `SubmitMission` plus `WatchMission` (server stream) plus `CancelMission` | Goal ID becomes the mission ID, feedback becomes stream events, result becomes the final state |
| Topic (state) | `GetState` snapshot plus a bounded server stream | Downsample before exposing it off the robot |
| Topic (high rate sensor) | Do not map to RPC | Use pub/sub, media transports, or on-robot processing |
| Parameters | `GetConfig` and `UpdateConfig` (with `FieldMask` or `If-Match`) | Validate ranges before applying |
| Lifecycle transitions | Command with explicit state preconditions | Return `FAILED_PRECONDITION` or 409 for invalid transitions |

#### Bridge Design Guidance

- Run the gRPC or REST server in a **robot agent** that talks to ROS 2 through client libraries. The agent translates, validates, rate-limits, and authorizes, and it is the only network-facing component.
- Never block the ROS 2 executor inside an RPC handler. Let the ROS 2 node spin in its own thread (with a multi-threaded executor where needed) and have RPC handlers wait on futures with a timeout derived from the call's remaining deadline.
- Use thread-safe queues between the RPC threads and ROS callbacks. Never touch ROS objects from threads the ROS executor does not manage without the synchronization the client library requires.
- Cancel the ROS 2 goal when the gRPC call is cancelled, and report the true terminal state afterward.
- Do not expose raw ROS message types in the external contract. Define a stable, versioned API contract and translate.

#### Example: gRPC Handler Calling a ROS 2 Service (rclpy)

```python
import threading

import grpc
import rclpy
from rclpy.node import Node
from std_srvs.srv import Trigger


class RosGateway(Node):
    def __init__(self):
        super().__init__("grpc_gateway")
        self._dock_client = self.create_client(Trigger, "dock")

    def call_dock(self, timeout_s):
        """Called from a gRPC worker thread while the node spins in another thread."""
        if not self._dock_client.wait_for_service(timeout_sec=min(timeout_s, 1.0)):
            return None
        done = threading.Event()
        future = self._dock_client.call_async(Trigger.Request())
        future.add_done_callback(lambda _: done.set())
        if not done.wait(timeout_s):
            future.cancel()      # stop waiting for a response that arrived too late
            return None
        return future.result()


def dock_handler(gateway, context):
    remaining = context.time_remaining()
    timeout_s = 5.0 if remaining is None else max(remaining - 0.05, 0.0)
    response = gateway.call_dock(timeout_s)
    if response is None:
        context.abort(grpc.StatusCode.UNAVAILABLE, "dock service did not respond in time")
    if not response.success:
        context.abort(grpc.StatusCode.FAILED_PRECONDITION, response.message)
    return response


def main():
    rclpy.init()
    gateway = RosGateway()
    executor = rclpy.executors.MultiThreadedExecutor()
    executor.add_node(gateway)
    threading.Thread(target=executor.spin, daemon=True).start()
    # Start the gRPC server here and register handlers that call dock_handler(gateway, context).
```

#### Industrial and Enterprise Systems

- **PLC and controller integration** commonly uses OPC UA, fieldbus gateways, or vendor-specific REST interfaces. A gateway service translates between those interfaces and the robot's service contract.
- **WMS, MES, and ERP integration** is typically REST/JSON with webhooks or message queues. Expose a REST facade with OpenAPI, and use idempotency keys and event callbacks for order and task updates.
- Keep deterministic control on the controller or fieldbus, and use service interfaces for supervisory commands, recipes, queries, and status.

### Resilience and Operations

- **Circuit breakers and load shedding.** When a dependency fails repeatedly, stop calling it for a cool-down period and fail fast. Shed excess load with explicit `RESOURCE_EXHAUSTED` or 429 responses before queues grow without bound.
- **Bulkheads.** Isolate thread pools and connection limits per downstream dependency, so one slow service cannot consume all capacity.
- **Timeout budgets.** Give the outermost caller a deadline, then divide the remaining time across hops. A downstream timeout longer than the upstream deadline wastes work.
- **Reconnect behavior.** A robot agent that loses its connection should retry with exponential backoff and jitter and re-establish watch streams from the last processed sequence number.
- **Offline autonomy.** The robot must remain safe and useful without any service connectivity. Commands carry expiry times, and stale commands are discarded after reconnection.
- **Watchdogs.** For streaming teleoperation, the robot must stop or hold position when command messages stop arriving within a local timeout, independent of the network layer.
- **Graceful shutdown.** Report not-serving through health checks, stop accepting new work, finish in-flight calls within a grace period, then exit.
- **Backward compatibility.** Deploy servers before clients for additive changes, detect breaking schema changes in CI, and keep old API versions running through a deprecation window while fleets update.

### Observability and Testing

**Signals to track per method**

| Signal | Why It Matters |
| --- | --- |
| Request rate, error rate, duration (RED) | Core health of each method |
| Status code distribution | Separates client mistakes, overload, and server faults |
| Latency percentiles (p50, p95, p99) | Tail behavior matters more than averages |
| In-flight calls and active streams | Capacity and leaks |
| Retry and deadline-exceeded counts | Amplification and misconfigured timeouts |
| Message size distribution | Detects oversized payloads |
| Connection counts and churn | Reconnect storms and balancing problems |
| Idempotency replay counts | Client retry behavior |

- Propagate **W3C Trace Context** (`traceparent`) in HTTP headers and gRPC metadata, and instrument with OpenTelemetry so that a mission can be followed across gateway, backend, and robot agent.
- Log method, status, duration, peer identity, and a request ID. Do not log tokens or full payloads containing sensitive data.
- Use `grpcurl` for ad hoc gRPC calls, and `curl` or an OpenAPI-aware client for REST. Lint schemas (`buf lint`, and an OpenAPI linter such as Spectral), detect breaking changes (`buf breaking`), and use property-based API testing tools such as Schemathesis for REST.
- Load test with a tool suited to each style (for example `ghz` for gRPC and `k6` for HTTP) using realistic payloads and connection counts.

**Fault injection**

```bash
# Add 150 ms delay with 30 ms jitter and 3% loss to emulate a poor cellular uplink
sudo tc qdisc add dev eth0 root netem delay 150ms 30ms loss 3%

# Remove the emulation
sudo tc qdisc del dev eth0 root
```

**Testing checklist**

- Verify that every client call has a deadline, and that servers stop work after cancellation.
- Replay a mutating request with the same idempotency key and verify that only one mission is created.
- Kill a server mid-stream and verify that the client resumes a watch stream from the last sequence number.
- Verify that retry policies apply only to the intended status codes, and that retry throttling suppresses retries during an outage.
- Verify authorization for each method with valid, expired, wrong-audience, and insufficient-scope tokens, and with the wrong client certificate.
- Verify behavior at message size limits, with oversized and malformed inputs.
- Verify that load balancing spreads calls (not just connections) across backends.
- Verify that a draining server completes in-flight calls and reports not-serving.
- Verify compatibility: old clients against new servers and new clients against old servers.

### Common Pitfalls

- **No deadlines**, which lets slow dependencies tie up threads and connections.
- **Retrying non-idempotent calls** without idempotency keys, which duplicates missions or commands.
- **Treating `DEADLINE_EXCEEDED` as failure**, when the operation may have completed.
- **Holding one RPC open for a whole mission** instead of using an operation identifier and a watch stream.
- **Reusing or renumbering protobuf fields**, which silently corrupts data between old and new peers.
- **Missing zero-value enums** (`UNSPECIFIED`), so absent values look like valid states.
- **Assuming 64-bit integers are JSON numbers** in REST gateway output, which loses precision in JavaScript clients.
- **Layer-4 load balancing of long-lived HTTP/2 connections**, which concentrates load on a few backends.
- **Proxies that drop trailers or buffer streams**, which breaks gRPC status delivery and streaming.
- **Keepalive misconfiguration**, which either misses dead connections or triggers "too many pings" disconnects.
- **Unbounded server-side stream buffers** for slow consumers.
- **Exhausting a synchronous server's thread pool** with long-lived streams.
- **Putting large blobs through RPC messages** instead of chunks or pre-signed URLs.
- **Exposing gRPC reflection, debug endpoints, or raw ROS interfaces** to untrusted networks.
- **Leaking internal error details** to external callers.
- **Unscoped robot credentials**, where one robot identity can command others.
- **Stacked retries** at the client, proxy, and service layers, which multiply load during failures.
- **Placing safety functions on a request/response network path**, which provides no bounded latency.

**Conclusion**

REST and gRPC are complementary tools for the control and management plane of robotic systems. A robust design combines these elements:

- REST with OpenAPI for browsers, partners, and enterprise integration, with ETags, problem-details errors, idempotency keys, and resource-oriented models.
- gRPC with Protocol Buffers for typed, low-overhead internal and robot-agent communication, with deadlines, streaming, and resumable watch streams.
- A single schema as the source of truth, from which gRPC stubs, REST gateway mappings, and OpenAPI documents are generated and checked for breaking changes.
- Long-running operations modeled as identified, observable resources with idempotent submission and cancellation.
- Disciplined retries (idempotent calls only, jittered backoff, throttling), propagated deadlines, bounded concurrency, and graceful draining.
- Mutual TLS identities, scoped tokens, per-method authorization, and a gateway that is the only externally exposed entry point.
- A robot agent that translates the external contract into ROS 2 and hardware interfaces without exposing them directly.

Keep high-rate telemetry on publish/subscribe transports, keep bulk data on object storage, and keep real-time control and safety functions off the request/response path.

**Related Topics**

- Protocol Buffers advanced features: `Any`, extensions, editions, and schema registries
- gRPC interceptors, authentication plugins, and per-RPC credentials
- gRPC load balancing with xDS and service meshes
- Envoy gRPC-JSON transcoding and gRPC-Web configuration
- Connect protocol and browser-native RPC
- OpenAPI tooling: linting, code generation, and contract testing
- HTTP/2 and HTTP/3 behavior: flow control, multiplexing, and QUIC
- Idempotency, sagas, and the transactional outbox for command reliability
- Long-running operation patterns and webhook delivery guarantees
- Server-Sent Events and WebSocket for browser live updates
- API versioning, deprecation policies, and compatibility testing
- OAuth 2.0, OpenID Connect, JWT validation, and SPIFFE-based workload identity
- ROS 2 services and actions, and ROS 2 to web bridges
- OPC UA and industrial gateway integration
- Distributed tracing with OpenTelemetry across service interfaces
- Resilience patterns: circuit breakers, bulkheads, and load shedding