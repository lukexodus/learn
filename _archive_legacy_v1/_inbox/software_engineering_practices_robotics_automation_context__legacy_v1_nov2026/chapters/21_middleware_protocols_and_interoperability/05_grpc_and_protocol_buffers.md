## gRPC and Protocol Buffers


### Overview

**Protocol Buffers (protobuf)** is a language-neutral, platform-neutral mechanism for defining and serializing structured data. Developers write an interface definition language (IDL) file (`.proto`), and a compiler (`protoc`) generates typed classes and serialization code for many languages. The wire format is compact, binary, and schema-driven.

**gRPC** is an open-source remote procedure call (RPC) framework, originally created at Google and now hosted by the Cloud Native Computing Foundation. It maps service definitions written in the protobuf IDL onto **HTTP/2**, giving you generated client stubs, generated server skeletons, bidirectional streaming, deadlines, cancellation, metadata, pluggable authentication, and load-balancing hooks.

In robotics and automation, the combination is widely used for:

- Fleet and cloud back-ends (fleet managers, task allocators, map services, telemetry ingestion).
- Robot vendor SDKs and developer APIs. For example, the Boston Dynamics Spot SDK exposes its robot services through gRPC and protobuf.
- Edge AI inference services that receive sensor frames and return detections.
- Supervisory control, configuration, and diagnostics where a strongly typed, versioned API contract matters.
- Serialization for other systems. For example, the Sparkplug industrial MQTT specification uses a protobuf payload.

**Key Points**

- Protobuf provides the **schema and encoding**. gRPC provides the **call semantics and transport**. gRPC can carry other serializations, and protobuf can be used without gRPC (files, message buses, databases).
- Field **numbers**, not names, identify fields on the wire. Schema evolution rules revolve around never reusing or changing those numbers.
- gRPC has four call shapes: unary, server streaming, client streaming, and bidirectional streaming.
- gRPC runs over TCP with HTTP/2 (normally TLS). It is not a hard real-time transport. Keep closed-loop control and safety functions on deterministic fieldbuses or on-board real-time links, and use gRPC for supervisory, configuration, and data-service interfaces.
- Defaults (message size limits, keepalive behavior, retry support) and API details differ by language implementation and version. Verify them against the documentation of the library version you deploy.

### Stack Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 370" width="680" height="370" font-family="sans-serif" font-size="13">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold">gRPC Layered Stack (svg_diagram)</text>
<rect x="40" y="40" width="600" height="56" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="340" y="63" text-anchor="middle" font-weight="bold">Application code</text>
<text x="340" y="82" text-anchor="middle">Service implementation (server) and generated stub (client)</text>
<rect x="40" y="106" width="600" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="340" y="129" text-anchor="middle" font-weight="bold">Protocol Buffers runtime</text>
<text x="340" y="148" text-anchor="middle">Generated message classes: serialize, parse, validate types</text>
<rect x="40" y="172" width="600" height="56" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="340" y="195" text-anchor="middle" font-weight="bold">gRPC core</text>
<text x="340" y="214" text-anchor="middle">Channels, name resolution, load balancing, interceptors, deadlines, retries, status</text>
<rect x="40" y="238" width="600" height="56" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="340" y="261" text-anchor="middle" font-weight="bold">HTTP/2</text>
<text x="340" y="280" text-anchor="middle">Multiplexed streams, flow control, HPACK header compression, trailers</text>
<rect x="40" y="304" width="600" height="56" rx="6" fill="#f3e8ff" stroke="#6b21a8" />
<text x="340" y="327" text-anchor="middle" font-weight="bold">TLS (typical) over TCP</text>
<text x="340" y="346" text-anchor="middle">ALPN negotiates h2, mutual TLS authenticates peers; Unix sockets for local IPC</text>
</svg>

### Protocol Buffers

#### Schema Language

Protobuf has two classic syntaxes, `proto2` and `proto3`, and a newer **Editions** mechanism (for example `edition = "2023";`) that replaces the syntax split with per-feature settings. `proto3` remains the most common in gRPC projects, and the examples below use it. Language and plugin support for Editions varies by version.

**Scalar types**

| Proto type | Wire type | Notes |
| --- | --- | --- |
| `int32`, `int64`, `uint32`, `uint64`, `bool`, `enum` | Varint | Negative `int32`/`int64` values always take 10 bytes |
| `sint32`, `sint64` | Varint (ZigZag) | Efficient for values that are often negative |
| `fixed32`, `sfixed32`, `float` | 32-bit | Always 4 bytes |
| `fixed64`, `sfixed64`, `double` | 64-bit | Always 8 bytes |
| `string`, `bytes`, embedded messages, packed repeated fields | Length-delimited | Length prefix (varint) followed by content |

**Composite constructs**

- `message`: a record with numbered fields. Messages can be nested and can embed other messages.
- `enum`: named integer constants. In `proto3`, the first value must be `0`, and the convention is `<NAME>_UNSPECIFIED = 0`.
- `repeated`: a list. Repeated numeric scalars are **packed** by default in `proto3`, meaning one tag, one length, and then the concatenated values.
- `map<K, V>`: syntactic sugar for a repeated message with `key` and `value` fields. Map ordering is not guaranteed.
- `oneof`: at most one of a group of fields is set. Setting one clears the others.
- `optional`: explicit field presence for scalars, so "unset" is distinguishable from "set to the default value".
- `reserved`: prevents reuse of numbers or names.
- `import`, `package`, and `option` statements for organization and per-language code generation.

**Well-known types** (shipped with protobuf): `google.protobuf.Timestamp`, `Duration`, `Empty`, `Any`, `Struct`, `Value`, `FieldMask`, and wrapper types such as `DoubleValue` and `BoolValue`.

#### Field Presence

In `proto3`, a plain scalar field has **implicit presence**: a value equal to the default (`0`, `""`, `false`) is not serialized and cannot be distinguished from "not set". This matters in robotics: a setpoint of `0.0` m/s is a legitimate command, not an absent field.

| Technique | Use when |
| --- | --- |
| `optional` scalar | You need to know whether the sender set the value (`HasField`) |
| Wrapper types (`DoubleValue`) | Interop with older schemas that already use them |
| `oneof` | Exactly one of several alternatives is meaningful |
| `FieldMask` | Partial updates: the caller lists which paths of a message should be applied |

#### Wire Format

A serialized message is a sequence of **key-value records** in any order. Each record starts with a **tag** (a varint):

$$tag=(field\_number\ll 3)\ |\ wire\_type$$

| Wire type | ID | Used for |
| --- | --- | --- |
| VARINT | 0 | `int32`, `int64`, `uint32`, `uint64`, `sint32`, `sint64`, `bool`, `enum` |
| I64 | 1 | `fixed64`, `sfixed64`, `double` |
| LEN | 2 | `string`, `bytes`, embedded messages, packed repeated fields |
| I32 | 5 | `fixed32`, `sfixed32`, `float` |
| SGROUP, EGROUP | 3, 4 | Deprecated group delimiters |

**Varint encoding.** Each byte carries 7 payload bits (least-significant group first) and a most-significant continuation bit. The number of bytes for a positive value $v$ is:

$$B(v)=\max\left(1,\left\lceil\frac{\mathrm{bitlen}(v)}{7}\right\rceil\right)$$

A tag fits in one byte for field numbers 1 to 15 and in two bytes for 16 to 2047. Reserve the low numbers for frequent fields.

**ZigZag encoding** maps signed integers to unsigned ones so small magnitudes stay small:

$$zz(n)=(n\ll 1)\oplus(n\gg 31)\quad(\text{for 32-bit values})$$

so $0\mapsto0$, $-1\mapsto1$, $1\mapsto2$, $-2\mapsto3$.

**Worked example.** For `message Test { int32 a = 1; string b = 2; }` with `a = 150` and `b = "testing"`:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 190" width="700" height="190" font-family="monospace" font-size="13">
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Protobuf Wire Bytes for a=150, b="testing" (svg_diagram)</text>
<rect x="20" y="44" width="50" height="36" fill="#dbeafe" stroke="#1e40af" />
<text x="45" y="67" text-anchor="middle">08</text>
<rect x="70" y="44" width="50" height="36" fill="#dcfce7" stroke="#166534" />
<text x="95" y="67" text-anchor="middle">96</text>
<rect x="120" y="44" width="50" height="36" fill="#dcfce7" stroke="#166534" />
<text x="145" y="67" text-anchor="middle">01</text>
<rect x="190" y="44" width="50" height="36" fill="#fef9c3" stroke="#854d0e" />
<text x="215" y="67" text-anchor="middle">12</text>
<rect x="240" y="44" width="50" height="36" fill="#fee2e2" stroke="#991b1b" />
<text x="265" y="67" text-anchor="middle">07</text>
<rect x="290" y="44" width="350" height="36" fill="#f3e8ff" stroke="#6b21a8" />
<text x="465" y="67" text-anchor="middle">74 65 73 74 69 6e 67 ("testing")</text>
<text x="45" y="104" text-anchor="middle" font-family="sans-serif">tag</text>
<text x="120" y="104" text-anchor="middle" font-family="sans-serif">varint 150</text>
<text x="215" y="104" text-anchor="middle" font-family="sans-serif">tag</text>
<text x="265" y="104" text-anchor="middle" font-family="sans-serif">length</text>
<text x="465" y="104" text-anchor="middle" font-family="sans-serif">UTF-8 bytes</text>
<text x="350" y="136" text-anchor="middle" font-family="sans-serif">08 = (1 shifted left 3) OR 0 : field 1, varint</text>
<text x="350" y="156" text-anchor="middle" font-family="sans-serif">96 01 = 0010110 (with continuation) then 0000001 : 22 + 128 = 150</text>
<text x="350" y="176" text-anchor="middle" font-family="sans-serif">12 = (2 shifted left 3) OR 2 : field 2, length-delimited, length 07</text>
</svg>

**Size estimation.** The encoded size of a message is the sum over its present fields:

$$S_{pb}=\sum_{i\in\text{present}}\left(B_{tag}(i)+B_{val}(i)\right)$$

For a packed list of $N$ doubles under a one-byte tag, the cost is $1+B(8N)+8N$ bytes. A 7-joint position vector is $1+1+56=58$ bytes.

**Properties worth knowing**

- Parsers skip fields they do not recognize by using the wire type, and (in current runtimes) preserve them on re-serialization.
- Field order on the wire is not guaranteed, and serialization is not canonical across languages or versions. Do not hash serialized bytes for equality unless you use a deterministic mode and understand its limits.
- A single protobuf message is limited to 2 GiB.
- Protobuf is not self-describing. Without the schema you can only guess at structure. `protoc --decode_raw` does exactly that.

#### Schema Evolution Rules

| Change | Safe? | Notes |
| --- | --- | --- |
| Add a new field with a new number | Yes | Old readers ignore it; new readers see the default for old data |
| Remove a field | Yes, with `reserved` | Reserve both the number and the name |
| Reuse a removed field number | **No** | Old data will be decoded as the wrong type or meaning |
| Rename a field | Wire-safe | Breaks the JSON mapping and generated code APIs |
| Change a field number | **No** | Equivalent to delete plus add |
| `int32`, `uint32`, `int64`, `uint64`, `bool` among themselves | Wire-compatible | Values may be truncated or reinterpreted |
| `sint32` and `sint64` with each other | Wire-compatible | Not compatible with the plain integer types |
| `string` and `bytes` | Compatible if bytes are valid UTF-8 |  |
| `fixed32` with `sfixed32`, `fixed64` with `sfixed64` | Wire-compatible |  |
| `float` and `double` | **No** | Different wire types (32-bit and 64-bit) |
| Add enum values | Yes | Receivers in `proto3` keep unknown values; handle them explicitly |
| Move fields in or out of a `oneof` | Risky | Semantics change; avoid for existing fields |

**Practical rules**

1. Never reuse a number. Use `reserved 8, 9;` and `reserved "legacy_status";`.
2. Version the package (`acme.robot.v1`) and create `v2` only for breaking changes.
3. Put units in names (`speed_mps`, `theta_rad`) because the schema has no unit type.
4. Always define `*_UNSPECIFIED = 0` for enums so "unset" is detectable.
5. Use `Timestamp` and `Duration` instead of raw integers where time semantics matter.
6. Numbers 19000 to 19999 are reserved for the protobuf implementation. The maximum field number is $2^{29}-1$.

#### Canonical JSON Mapping

Protobuf defines a standard JSON representation, used by gateways, debugging tools, and REST transcoding: field names become `lowerCamelCase`, `int64` and `uint64` become strings, `bytes` become base64, enums become their names, and `Timestamp` becomes an RFC 3339 string. JSON is larger and slower to parse than binary protobuf, but it is convenient for human inspection.

### Tooling and Code Generation

```mermaid
flowchart LR
    P["robot_service.proto"]
    C["protoc or buf generate"]
    M["Message classes (*_pb2.py, *.pb.h, ...)"]
    S["Service stubs and skeletons (*_grpc.py, *.grpc.pb.h)"]
    I["Type stubs and descriptors (*.pyi, descriptor sets)"]
    A["Server implementation"]
    B["Client code"]
    P --> C
    C --> M
    C --> S
    C --> I
    M --> A
    S --> A
    M --> B
    S --> B
```

**Generating Python code**

```bash
pip install grpcio grpcio-tools grpcio-health-checking grpcio-reflection

mkdir -p gen
python -m grpc_tools.protoc \
  -I proto \
  --python_out=gen \
  --pyi_out=gen \
  --grpc_python_out=gen \
  proto/robot/v1/robot_service.proto
```

Generated Python modules import each other by package path (for example `from robot.v1 import robot_service_pb2`), so mirror the proto directory layout under the output directory and place that directory on `PYTHONPATH`.

**Buf** is a widely used toolchain that wraps `protoc` with linting, breaking-change detection, and managed generation.

```yaml
# buf.yaml
version: v2
modules:
  - path: proto
lint:
  use:
    - STANDARD
breaking:
  use:
    - FILE
```

```bash
buf lint
buf breaking --against '.git#branch=main'   # fails CI on wire- or source-breaking changes
buf generate
```

Running `buf breaking` in CI is the most effective guard against accidental field-number reuse.

### Defining a Robot Service

**Example** (`proto/robot/v1/robot_service.proto`)

```proto
syntax = "proto3";

package acme.robot.v1;

import "google/protobuf/duration.proto";
import "google/protobuf/field_mask.proto";
import "google/protobuf/timestamp.proto";

option go_package = "example.com/acme/robot/v1;robotv1";
option java_multiple_files = true;
option java_package = "com.acme.robot.v1";

enum RobotMode {
  ROBOT_MODE_UNSPECIFIED = 0;
  ROBOT_MODE_IDLE = 1;
  ROBOT_MODE_AUTO = 2;
  ROBOT_MODE_TELEOP = 3;
  ROBOT_MODE_FAULT = 4;
}

message Pose2D {
  double x_m = 1;
  double y_m = 2;
  double theta_rad = 3;
}

message RobotConfig {
  optional float max_speed_mps = 1;     // explicit presence: 0.0 is a valid value
  optional float max_accel_mps2 = 2;
}

message RobotState {
  string robot_id = 1;
  RobotMode mode = 2;
  Pose2D pose = 3;
  float battery_pct = 4;
  google.protobuf.Timestamp stamp = 5;
  map<string, string> labels = 6;
  RobotConfig config = 7;
  reserved 8, 9;
  reserved "legacy_status";
}

message GetStateRequest {
  string robot_id = 1;
}

message UpdateConfigRequest {
  string robot_id = 1;
  RobotConfig config = 2;
  google.protobuf.FieldMask update_mask = 3;   // which fields of config to apply
}

message StreamTelemetryRequest {
  string robot_id = 1;
  google.protobuf.Duration min_interval = 2;
}

message JointState {
  repeated string names = 1;
  repeated double position_rad = 2;            // packed by default
  repeated double velocity_rad_s = 3;
}

message Fault {
  uint32 code = 1;
  string description = 2;
}

message Telemetry {
  string robot_id = 1;
  google.protobuf.Timestamp stamp = 2;
  oneof payload {
    Pose2D pose = 3;
    JointState joints = 4;
    Fault fault = 5;
  }
}

message NavigateToRequest {
  string robot_id = 1;
  Pose2D goal = 2;
  string request_id = 3;                       // idempotency key chosen by the caller
}

message NavigateToProgress {
  enum Status {
    STATUS_UNSPECIFIED = 0;
    STATUS_ACCEPTED = 1;
    STATUS_RUNNING = 2;
    STATUS_SUCCEEDED = 3;
    STATUS_FAILED = 4;
  }
  Status status = 1;
  float distance_remaining_m = 2;
  Pose2D current = 3;
}

message TeleopCommand {
  uint64 sequence = 1;
  float linear_mps = 2;
  float angular_rad_s = 3;
}

message TeleopFeedback {
  uint64 acked_sequence = 1;
  float applied_linear_mps = 2;
  float applied_angular_rad_s = 3;
}

message MapHeader {
  string map_id = 1;
  uint64 total_bytes = 2;
}

message MapChunk {
  oneof item {
    MapHeader header = 1;
    bytes data = 2;
  }
}

message UploadMapResponse {
  string map_id = 1;
  uint64 received_bytes = 2;
}

service RobotService {
  rpc GetState(GetStateRequest) returns (RobotState);                       // unary
  rpc UpdateConfig(UpdateConfigRequest) returns (RobotConfig);              // unary
  rpc StreamTelemetry(StreamTelemetryRequest) returns (stream Telemetry);   // server streaming
  rpc UploadMap(stream MapChunk) returns (UploadMapResponse);               // client streaming
  rpc NavigateTo(NavigateToRequest) returns (stream NavigateToProgress);    // streaming feedback
  rpc Teleop(stream TeleopCommand) returns (stream TeleopFeedback);         // bidirectional
}
```

### gRPC Call Types

| Call type | Request | Response | Robotics use |
| --- | --- | --- | --- |
| **Unary** | 1 message | 1 message | Get state, update configuration, trigger a discrete action |
| **Server streaming** | 1 message | N messages | Telemetry feeds, progress and feedback for long-running goals |
| **Client streaming** | N messages | 1 message | Chunked map or log upload, batched sensor ingestion |
| **Bidirectional streaming** | N messages | N messages | Teleoperation, interactive perception sessions |

In bidirectional streaming, the two directions are independent streams. The server may reply after each request, after several, or before the client has finished sending.

### gRPC over HTTP/2

#### Request and Response Mapping

A gRPC call is one HTTP/2 stream:

| Element | Content |
| --- | --- |
| Method and path | `POST /<package>.<Service>/<Method>`, for example `/acme.robot.v1.RobotService/GetState` |
| Request headers | `:scheme`, `:authority`, `content-type: application/grpc` (optionally `+proto`), `te: trailers`, `grpc-timeout`, `grpc-encoding`, `grpc-accept-encoding`, `user-agent`, plus custom metadata |
| Request body | Zero or more **length-prefixed messages** in HTTP/2 DATA frames |
| Response headers | `:status 200`, `content-type: application/grpc`, optional initial metadata |
| Response body | Zero or more length-prefixed messages |
| **Trailers** | `grpc-status`, `grpc-message`, optional `grpc-status-details-bin`, trailing metadata. They end the stream. |

The HTTP status is `200` even for application errors. The real outcome is the `grpc-status` trailer. A **trailers-only** response (headers and trailers combined in one frame) is used when the call fails before any message is sent.

**Message framing.** Each gRPC message in a stream is prefixed by 5 bytes:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 130" width="700" height="130" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-size="16" font-weight="bold">gRPC Length-Prefixed Message (svg_diagram)</text>
<rect x="40" y="40" width="120" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="100" y="64" text-anchor="middle">Compressed flag (1 B)</text>
<rect x="160" y="40" width="160" height="40" fill="#dcfce7" stroke="#166534" />
<text x="240" y="64" text-anchor="middle">Length (4 B, big-endian)</text>
<rect x="320" y="40" width="340" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="490" y="64" text-anchor="middle">Serialized protobuf message (length bytes)</text>
<text x="350" y="108" text-anchor="middle">Flag 0 = uncompressed, 1 = compressed with the negotiated grpc-encoding</text>
</svg>

With one message per HTTP/2 DATA frame (9-byte frame header), a simplified payload bandwidth estimate for a stream publishing $f$ messages per second of $L$ protobuf bytes each is:

$$B\approx 8\,f\,(L+5+9)\ \text{bits/s}$$

excluding HTTP/2 control frames, TLS record overhead, and TCP/IP headers. Messages from a busy stream can share frames, which reduces the per-message cost. For the 58-byte joint vector at 100 Hz, this gives about $8\cdot100\cdot72=57{,}600$ bits per second.

```mermaid
sequenceDiagram
    participant C as Client stub
    participant S as Server
    C->>S: HEADERS (POST /acme.robot.v1.RobotService/GetState, grpc-timeout 500m)
    C->>S: DATA (5-byte prefix + GetStateRequest), END_STREAM
    Note right of S: Handler runs, deadline is enforced
    S->>C: HEADERS (status 200, content-type application/grpc)
    S->>C: DATA (5-byte prefix + RobotState)
    S->>C: HEADERS trailers (grpc-status 0), END_STREAM
```

#### Status Codes

| Code | Name | Typical meaning |
| --- | --- | --- |
| 0 | `OK` | Success |
| 1 | `CANCELLED` | Caller cancelled |
| 2 | `UNKNOWN` | Unmapped error |
| 3 | `INVALID_ARGUMENT` | Bad request regardless of system state |
| 4 | `DEADLINE_EXCEEDED` | Deadline passed before completion |
| 5 | `NOT_FOUND` | Entity missing |
| 6 | `ALREADY_EXISTS` | Entity conflict |
| 7 | `PERMISSION_DENIED` | Authenticated but not allowed |
| 8 | `RESOURCE_EXHAUSTED` | Quota, rate limit, or message too large |
| 9 | `FAILED_PRECONDITION` | System state does not permit the operation (for example robot in fault mode) |
| 10 | `ABORTED` | Concurrency conflict; retry at a higher level |
| 11 | `OUT_OF_RANGE` | Value outside the valid range |
| 12 | `UNIMPLEMENTED` | Method not supported |
| 13 | `INTERNAL` | Invariant broken |
| 14 | `UNAVAILABLE` | Transient failure; retrying with backoff is appropriate |
| 15 | `DATA_LOSS` | Unrecoverable data loss |
| 16 | `UNAUTHENTICATED` | Missing or invalid credentials |

Rich error details can be attached with the `google.rpc.Status` model (`grpc-status-details-bin`), using standard detail messages such as `BadRequest` and `RetryInfo`.

#### Deadlines, Cancellation, and Metadata

- A **deadline** is an absolute point in time, sent on the wire as a relative `grpc-timeout` value (for example `500m` for 500 ms). Always set one on every call. Calls without deadlines can wait indefinitely if the network partitions.
- Servers can observe cancellation and deadline expiry and should stop work. Deadlines are usually propagated across downstream calls, so a chain of services shares one time budget.
- **Metadata** is key-value headers or trailers. Keys are lowercase ASCII, and keys ending in `-bin` carry binary values (base64 on the wire). Use metadata for authentication tokens, trace identifiers, and robot or tenant ids, not for bulk data.

#### Flow Control and Streaming Behavior

HTTP/2 flow control applies per stream and per connection, so a slow consumer applies back-pressure on a stream instead of making the sender buffer without bound. The protocol-level initial window is 65,535 bytes, and implementations commonly tune it. Streaming handlers should respect back-pressure by awaiting writes and avoiding unbounded in-memory queues. Many streams multiplex over one TCP connection, so a lost packet delays all of them (TCP head-of-line blocking).

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Open: HEADERS sent
    Open --> HalfClosedLocal: client END_STREAM (request done)
    Open --> HalfClosedRemote: server trailers sent (response done)
    HalfClosedLocal --> Closed: server trailers received
    HalfClosedRemote --> Closed: client END_STREAM
    Open --> Closed: RST_STREAM (cancel or deadline)
    HalfClosedLocal --> Closed: RST_STREAM
    HalfClosedRemote --> Closed: RST_STREAM
    Closed --> [*]
```

### Server and Client Implementation

#### Python Server (grpc.aio)

```python
import asyncio
import math
import grpc
from google.protobuf.timestamp_pb2 import Timestamp
from grpc_health.v1 import health, health_pb2, health_pb2_grpc
from grpc_reflection.v1alpha import reflection

from robot.v1 import robot_service_pb2 as pb
from robot.v1 import robot_service_pb2_grpc as pb_grpc

def now_ts() -> Timestamp:
    ts = Timestamp()
    ts.GetCurrentTime()
    return ts

class RobotService(pb_grpc.RobotServiceServicer):
    def __init__(self):
        self.config = pb.RobotConfig(max_speed_mps=1.2)
        self.completed = {}     # request_id -> final progress, makes NavigateTo idempotent

    async def GetState(self, request, context):
        if not request.robot_id:
            await context.abort(grpc.StatusCode.INVALID_ARGUMENT, "robot_id is required")
        return pb.RobotState(
            robot_id=request.robot_id,
            mode=pb.ROBOT_MODE_AUTO,
            pose=pb.Pose2D(x_m=1.0, y_m=2.0, theta_rad=0.0),
            battery_pct=87.5,
            stamp=now_ts(),
            config=self.config,
        )

    async def UpdateConfig(self, request, context):
        # Apply only the paths listed in update_mask
        for path in request.update_mask.paths:
            if path == "max_speed_mps":
                if request.config.max_speed_mps > 2.0:
                    await context.abort(grpc.StatusCode.OUT_OF_RANGE, "max_speed_mps must be <= 2.0")
                self.config.max_speed_mps = request.config.max_speed_mps
            elif path == "max_accel_mps2":
                self.config.max_accel_mps2 = request.config.max_accel_mps2
            else:
                await context.abort(grpc.StatusCode.INVALID_ARGUMENT, f"unknown path: {path}")
        return self.config

    async def StreamTelemetry(self, request, context):
        interval = request.min_interval.seconds + request.min_interval.nanos / 1e9
        interval = max(interval, 0.05)
        t = 0.0
        while True:                                  # ends when the client cancels
            yield pb.Telemetry(
                robot_id=request.robot_id,
                stamp=now_ts(),
                joints=pb.JointState(
                    names=["j1", "j2", "j3"],
                    position_rad=[math.sin(t), math.cos(t), 0.0],
                    velocity_rad_s=[math.cos(t), -math.sin(t), 0.0],
                ),
            )
            t += interval
            await asyncio.sleep(interval)

    async def UploadMap(self, request_iterator, context):
        map_id, received = "", 0
        async for chunk in request_iterator:
            kind = chunk.WhichOneof("item")
            if kind == "header":
                map_id = chunk.header.map_id
            elif kind == "data":
                received += len(chunk.data)
        return pb.UploadMapResponse(map_id=map_id, received_bytes=received)

    async def NavigateTo(self, request, context):
        if request.request_id in self.completed:     # a retry of a finished goal
            yield self.completed[request.request_id]
            return
        yield pb.NavigateToProgress(status=pb.NavigateToProgress.STATUS_ACCEPTED)
        try:
            remaining = 10.0
            while remaining > 0:
                await asyncio.sleep(0.2)
                remaining = max(0.0, remaining - 1.0)
                yield pb.NavigateToProgress(
                    status=pb.NavigateToProgress.STATUS_RUNNING,
                    distance_remaining_m=remaining,
                )
            final = pb.NavigateToProgress(status=pb.NavigateToProgress.STATUS_SUCCEEDED)
            self.completed[request.request_id] = final
            yield final
        finally:
            # Runs on completion, cancellation, or deadline expiry: stop the base here
            pass  # stop_motion()

    async def Teleop(self, request_iterator, context):
        limit = self.config.max_speed_mps if self.config.HasField("max_speed_mps") else 1.0
        async for cmd in request_iterator:
            v = max(-limit, min(limit, cmd.linear_mps))
            yield pb.TeleopFeedback(
                acked_sequence=cmd.sequence,
                applied_linear_mps=v,
                applied_angular_rad_s=cmd.angular_rad_s,
            )

async def serve():
    server = grpc.aio.server(options=[
        ("grpc.max_receive_message_length", 4 * 1024 * 1024),
        ("grpc.keepalive_time_ms", 30000),
        ("grpc.keepalive_timeout_ms", 10000),
        ("grpc.keepalive_permit_without_calls", 1),
        ("grpc.http2.min_ping_interval_without_data_ms", 15000),
    ])
    pb_grpc.add_RobotServiceServicer_to_server(RobotService(), server)

    health_servicer = health.HealthServicer()
    health_pb2_grpc.add_HealthServicer_to_server(health_servicer, server)
    health_servicer.set("acme.robot.v1.RobotService", health_pb2.HealthCheckResponse.SERVING)

    reflection.enable_server_reflection(
        (pb.DESCRIPTOR.services_by_name["RobotService"].full_name,
         reflection.SERVICE_NAME,
         health.SERVICE_NAME),
        server,
    )

    with open("server.key", "rb") as f: key = f.read()
    with open("server.pem", "rb") as f: cert = f.read()
    with open("ca.pem", "rb") as f: ca = f.read()
    creds = grpc.ssl_server_credentials(
        [(key, cert)], root_certificates=ca, require_client_auth=True)   # mutual TLS
    server.add_secure_port("[::]:50051", creds)

    await server.start()
    await server.wait_for_termination()

asyncio.run(serve())
```

#### Python Client (deadlines, retries, streaming)

```python
import asyncio
import json
import grpc

from robot.v1 import robot_service_pb2 as pb
from robot.v1 import robot_service_pb2_grpc as pb_grpc

SERVICE_CONFIG = json.dumps({
    "methodConfig": [{
        "name": [{"service": "acme.robot.v1.RobotService", "method": "GetState"}],
        "retryPolicy": {
            "maxAttempts": 4,
            "initialBackoff": "0.1s",
            "maxBackoff": "1s",
            "backoffMultiplier": 2,
            "retryableStatusCodes": ["UNAVAILABLE"],
        },
    }]
})

OPTIONS = [
    ("grpc.enable_retries", 1),
    ("grpc.service_config", SERVICE_CONFIG),
    ("grpc.keepalive_time_ms", 30000),
    ("grpc.keepalive_timeout_ms", 10000),
]

async def main():
    with open("ca.pem", "rb") as f: ca = f.read()
    with open("client.key", "rb") as f: key = f.read()
    with open("client.pem", "rb") as f: cert = f.read()
    creds = grpc.ssl_channel_credentials(root_certificates=ca, private_key=key, certificate_chain=cert)

    async with grpc.aio.secure_channel("robot.example.com:50051", creds, options=OPTIONS) as channel:
        stub = pb_grpc.RobotServiceStub(channel)
        meta = (("authorization", "Bearer <token>"), ("x-trace-id", "abc123"))

        # Unary call with a deadline
        try:
            state = await stub.GetState(pb.GetStateRequest(robot_id="amr-017"),
                                        timeout=0.5, metadata=meta)
            print("battery:", state.battery_pct)
        except grpc.aio.AioRpcError as e:
            print("GetState failed:", e.code(), e.details())

        # Partial update using a FieldMask
        from google.protobuf.field_mask_pb2 import FieldMask
        cfg = await stub.UpdateConfig(
            pb.UpdateConfigRequest(
                robot_id="amr-017",
                config=pb.RobotConfig(max_speed_mps=0.8),
                update_mask=FieldMask(paths=["max_speed_mps"]),
            ),
            timeout=1.0, metadata=meta)
        print("max_speed:", cfg.max_speed_mps)

        # Server streaming, cancelled by the client after five messages
        call = stub.StreamTelemetry(pb.StreamTelemetryRequest(robot_id="amr-017"), metadata=meta)
        count = 0
        async for t in call:
            print(t.stamp.seconds, list(t.joints.position_rad))
            count += 1
            if count == 5:
                call.cancel()
                break

        # Goal with progress feedback and an overall deadline
        goal = pb.NavigateToRequest(robot_id="amr-017",
                                    goal=pb.Pose2D(x_m=5, y_m=2), request_id="goal-0001")
        async for p in stub.NavigateTo(goal, timeout=30.0, metadata=meta):
            print(pb.NavigateToProgress.Status.Name(p.status), p.distance_remaining_m)

asyncio.run(main())
```

**Output** (illustrative)

```text
battery: 87.5
max_speed: 0.800000011920929
1790942400 [0.0, 1.0, 0.0]
...
STATUS_ACCEPTED 0.0
STATUS_RUNNING 9.0
...
STATUS_SUCCEEDED 0.0
```

The `float` value prints as `0.800000011920929` because a 32-bit float cannot represent 0.8 exactly and Python displays it as a 64-bit float.

#### C++ Client

```cpp
#include <chrono>
#include <iostream>
#include <memory>
#include <grpcpp/grpcpp.h>
#include "robot/v1/robot_service.grpc.pb.h"

using acme::robot::v1::GetStateRequest;
using acme::robot::v1::RobotService;
using acme::robot::v1::RobotState;

int main() {
  // Unix domain socket for same-host IPC; use TLS credentials for network links
  auto channel = grpc::CreateChannel("unix:/tmp/robot.sock", grpc::InsecureChannelCredentials());
  std::unique_ptr<RobotService::Stub> stub = RobotService::NewStub(channel);

  grpc::ClientContext ctx;
  ctx.set_deadline(std::chrono::system_clock::now() + std::chrono::milliseconds(200));
  ctx.AddMetadata("x-trace-id", "abc123");

  GetStateRequest req;
  req.set_robot_id("amr-017");
  RobotState resp;

  grpc::Status status = stub->GetState(&ctx, req, &resp);
  if (!status.ok()) {
    std::cerr << status.error_code() << ": " << status.error_message() << "\n";
    return 1;
  }
  std::cout << "battery " << resp.battery_pct() << "\n";
  return 0;
}
```

Rust projects commonly use `tonic` (gRPC) with `prost` (protobuf). Go, Java, Kotlin, C#, Node.js, Dart, Ruby, PHP, and Objective-C are also supported.

#### Command-Line Inspection

```bash
# Requires server reflection (or pass -proto/-import-path)
grpcurl -plaintext localhost:50051 list
grpcurl -plaintext localhost:50051 describe acme.robot.v1.RobotService
grpcurl -plaintext -d '{"robot_id":"amr-017"}' localhost:50051 acme.robot.v1.RobotService/GetState

# Decode captured bytes without a schema
protoc --decode_raw < message.bin
```

### Reliability and Resilience

#### Retries and Idempotency

gRPC supports transparent retries (for calls that never left the client) and policy-driven retries configured in the **service config**. Retrying a command can execute it twice, because a request may reach the server even if the response is lost. Rules:

1. Retry only `UNAVAILABLE` (and similar transient codes) with exponential backoff and jitter.
2. For commands with physical side effects, include a client-generated **idempotency key** (`request_id` above), and make the server return the stored result for a repeated key.
3. Do not auto-retry streaming calls that have already delivered messages. Resume at the application level with a sequence number or cursor.

With an initial backoff $b_0$, multiplier $m$, attempt number $k$, and cap $b_{max}$, the delay before retry $k$ is drawn from:

$$delay_k\in\left[0,\ \min\left(b_{max},\ b_0\,m^{k-1}\right)\right]$$

#### Keepalive, Health, and Connection Management

- **HTTP/2 keepalive pings** detect dead connections on links that drop silently, such as Wi-Fi roaming or cellular handoffs. Servers enforce a minimum ping interval, and clients that ping too frequently receive `GOAWAY` with "too_many_pings". Align client and server settings.
- The standard **Health Checking Protocol** (`grpc.health.v1.Health`) lets orchestrators, load balancers, and clients probe per-service status. It supports both `Check` and `Watch` (streaming).
- **Graceful shutdown**: servers send `GOAWAY`, let in-flight calls finish within a grace period, then cancel the rest.
- Channels reconnect automatically with backoff. Create one long-lived channel per target and share it, because per-call channel creation repeats the TCP and TLS handshakes.

#### Load Balancing

| Approach | Description | Caveat |
| --- | --- | --- |
| Client-side (`pick_first`, `round_robin`) | The channel resolves DNS or a custom resolver to multiple addresses and balances per call | Needs a resolver that returns all backend addresses |
| Proxy-based L7 (for example Envoy) | The proxy understands HTTP/2 streams and balances per call | Adds a hop and requires gRPC-aware configuration |
| Lookaside / xDS | A control plane distributes endpoints and policies | More infrastructure; support varies by language |
| L4 (TCP) balancer | Balances connections, not calls | Long-lived HTTP/2 connections pin all calls to one backend |

### Security

- **TLS** with ALPN `h2` is the standard transport security. Use **mutual TLS (mTLS)** with per-robot certificates to authenticate robots and services.
- **Call credentials** (per-RPC tokens such as OAuth 2.0 access tokens or JWTs, carried in the `authorization` metadata key) are layered on top of channel credentials. Most libraries refuse to send call credentials over an insecure channel by default.
- **Authorization** is application logic, typically in interceptors keyed by the full method name and the authenticated identity. Command methods (`Teleop`, `NavigateTo`, `UpdateConfig`) deserve stricter rules than read-only methods such as `GetState`.
- Rotate certificates automatically and keep expiry monitored. Clock skew on embedded devices is a frequent cause of handshake failures.
- Insecure channels are acceptable only on loopback or isolated lab networks, and Unix domain sockets (`unix:` targets) rely on filesystem permissions.
- Validate every message at the service boundary (ranges, enum values, sizes). The schema guarantees types, not semantics.

### Robotics Design Patterns

| ROS-style or robotics concept | gRPC mapping |
| --- | --- |
| Topic (continuous data) | Server-streaming RPC; for many consumers, prefer a pub/sub broker or multicast-capable middleware |
| Service (request/reply) | Unary RPC |
| Action (goal, feedback, result, cancel) | Server-streaming RPC returning progress and a final result; cancel by cancelling the call, or add an explicit `Cancel` unary RPC for goals that outlive the connection |
| Parameter get/set | Unary RPCs with `FieldMask` partial updates |
| Teleoperation | Bidirectional stream with sequence numbers and a server-side **watchdog** that stops motion if no command arrives within a timeout |
| Bulk transfer (maps, logs, images) | Client or server streaming of chunks (64 KiB to 1 MiB) under the message-size limit, or a reference to an object store |

**Guidelines**

1. **Supervisory scope.** Use gRPC for task dispatch, configuration, state queries, telemetry, and perception services. Keep servo loops and safety interlocks on deterministic transports.
2. **Deadline on every call**, with values derived from the physical meaning of the call (a 200 ms deadline on a state query, 30 s on a navigation goal).
3. **Watchdogs for streaming control.** A stream that stalls must lead to a safe state on the robot. Do not rely on TCP alone to signal a lost operator.
4. **Message size.** Many implementations default to a 4 MiB receive limit. Large frames such as point clouds should be chunked or compressed, or sent out of band, and the limit should be raised only deliberately.
5. **Time.** Stamp samples with `Timestamp` at the source and synchronize clocks (NTP or PTP) so downstream consumers can order data across machines.
6. **Keep services small and cohesive.** One service per capability (navigation, manipulation, perception) is easier to version and authorize than one large service.
7. **Bridging.** A gateway process can translate selected ROS 2 topics, services, and actions into gRPC methods. ROS 2 messages use their own IDL and CDR serialization, so schema mapping is explicit work. Keep high-rate sensor streams local to the robot.
8. **Local IPC.** Unix domain sockets (`unix:/path`) avoid TCP overhead for processes on the same host and rely on filesystem permissions for access control.

### Observability and Testing

- **Tracing and metrics**: gRPC interceptors integrate with OpenTelemetry to produce per-method latency, error-rate, and message-size metrics and to propagate trace context through metadata.
- **Logging**: log method, status code, deadline remaining, peer identity, and request ids. Avoid logging full payloads that include credentials or sensitive operational data.
- **Unit tests**: call servicer methods with fake contexts, or start an in-process server on an ephemeral localhost port with insecure credentials.
- **Contract tests**: run `buf breaking` against the main branch in CI and keep golden serialized messages from older schema versions to prove old data still parses.
- **Fault injection**: test deadline expiry, mid-stream disconnects, `UNAVAILABLE` retries, and watchdog behavior with a network-impairment tool in integration environments.
- **Protocol analysis**: Wireshark can decode gRPC and protobuf when the schemas are supplied. Capture TLS session keys for encrypted traffic during debugging.

### Web and Interoperability Options

| Option | Purpose |
| --- | --- |
| **gRPC-Web** | Browser clients speak a gRPC variant through a proxy, since browsers cannot control HTTP/2 trailers directly |
| **gRPC-Gateway / Envoy transcoding** | Expose gRPC services as REST/JSON endpoints using HTTP annotations in the proto file |
| **Connect protocol** | Alternative RPC protocol compatible with gRPC services, usable from browsers over HTTP/1.1 or HTTP/2 |
| **Server reflection and descriptor sets** | Dynamic clients and tools without compiled stubs |

### Common Pitfalls

- **Reusing or renumbering fields** silently corrupts data between versions. Use `reserved` and enforce `buf breaking`.
- **Treating default values as "unset"** in `proto3` implicit-presence fields. Use `optional`, `oneof`, or `FieldMask` where absence matters.
- **No deadlines**, which leaves calls hanging indefinitely when a link drops.
- **Auto-retrying non-idempotent commands** such as "move arm" without an idempotency key.
- **Using unary RPC for high-rate telemetry** (one call per sample) instead of one long-lived stream.
- **Unbounded server-side buffering** on streams when consumers are slow. Respect back-pressure and bound queues.
- **L4 load balancers** that pin a connection's calls to one backend, producing uneven load.
- **Keepalive mismatch** between client and server, resulting in `GOAWAY` (too_many_pings) and flapping connections.
- **Oversized messages** exceeding the receive limit and returning `RESOURCE_EXHAUSTED`.
- **Creating a channel per call**, which repeats connection and TLS setup and exhausts file descriptors.
- **Assuming exactly-once semantics**. gRPC provides at-most-once per attempt, and retries make it at-least-once at the application level.
- **Floating-point equality and unit confusion**. Document units in field names and compare with tolerances.
- **Treating protobuf bytes as a stable hash input**. Serialization is not canonical across implementations.
- **Exposing reflection and unauthenticated health endpoints publicly** on production networks.

### Comparison with Other Middleware

| Aspect | gRPC + protobuf | Zenoh | MQTT with Sparkplug | OPC UA | DDS |
| --- | --- | --- | --- | --- | --- |
| Primary model | RPC with streaming | Pub/sub, query, storage | Broker pub/sub with a state model | Client/Server and PubSub with an information model | Brokerless pub/sub with QoS (Data Distribution Service) |
| Schema | `.proto` IDL, numbered fields | Payload-defined (encoding tag) | Protobuf metrics | Typed address space | IDL types |
| Fan-out to many consumers | Per-client streams | Native | Native via broker | PubSub | Native |
| Request/reply | Native | Queries | Convention on top | Methods and services | Patterns on top |
| Transport | HTTP/2 over TCP | TCP, UDP, QUIC, serial, and others | TCP via broker | TCP, UDP, Ethernet L2, brokers | UDP-based RTPS |
| Typical role in robotics | Cloud and fleet APIs, SDKs, inference services | Edge-to-cloud and mixed-network data | OT/IT telemetry | Machine and controller interoperability | Robot-internal distributed communication |

### Performance Considerations

- Protobuf is typically smaller and cheaper to parse than JSON for numeric-heavy messages, and the benefit depends on schema shape and language runtime. Measure with your own messages.
- Prefer `fixed*` types for large, uniformly distributed integers, `sint*` for small negative values, and packed `repeated` fields for numeric arrays.
- Avoid deeply nested optional messages on hot paths, since each nested message costs an allocation and a length prefix in most runtimes.
- Reuse channels and stubs. Use asynchronous APIs or thread pools sized to the expected concurrency.
- Consider message compression (gzip or others the library supports) for large, compressible payloads on slow links, and skip it for small or already-compressed data such as JPEG images.
- Zero-copy and shared-memory paths are not provided by gRPC. For same-host megabyte-scale payloads, pass references (file descriptors, shared-memory handles) over the RPC instead.

**Conclusion**

Protocol Buffers give robotics systems a compact, strongly typed, evolvable data contract, and gRPC turns that contract into production-ready services with streaming, deadlines, cancellation, authentication, and cross-language code generation. They are strongest for supervisory control, fleet and cloud APIs, vendor SDKs, and inference or data services, where a versioned interface and tooling matter more than microsecond latency. A robust deployment sets deadlines everywhere, designs commands to be idempotent, enforces schema compatibility in CI, secures channels with mutual TLS, and keeps hard real-time and safety-critical loops on deterministic transports.

**Related Topics**

- Protobuf Editions and advanced schema features (extensions, custom options, descriptors)
- Buf Schema Registry, linting, and breaking-change governance
- gRPC interceptors, authentication, and authorization architectures
- xDS-based load balancing and service mesh integration (Envoy)
- gRPC streaming flow control and back-pressure design
- gRPC-Web, Connect, and REST transcoding for browser and mobile clients
- Alternative serialization formats (FlatBuffers, Cap'n Proto, CBOR, ROS 2 CDR) and trade-offs
- Mapping ROS 2 topics, services, and actions to gRPC services
- Idempotency, saga, and outbox patterns for robot command APIs
- OpenTelemetry tracing for distributed robotic systems
- TLS and certificate lifecycle automation for robot fleets