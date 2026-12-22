## REST APIs and Web Services


### Overview

A **web service** is a software interface that lets one system call another over a network using standard web protocols (HTTP/HTTPS) and standard data formats (JSON, XML). **REST (Representational State Transfer)** is the dominant architectural style for web services. It models a system as **resources** identified by URIs and manipulated through a small, uniform set of HTTP operations.

For PLC engineers, REST and web services are the bridge between the control layer and IT systems (MES, ERP, historians, cloud platforms, dashboards, mobile apps). Many modern controllers embed a web server that exposes a REST or JSON-RPC interface, and gateways commonly wrap OPC UA data in REST endpoints for consumption by web and cloud software.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent communication standard in which a server exposes a typed *address space* of Objects, Variables, Methods, and Events to clients over secure sessions, with optional publish/subscribe transport. It provides rich semantics and real-time-oriented services, while REST provides ubiquitous, tool-friendly, stateless access that any HTTP-capable client can use.

**Key Points**

- REST is an architectural style, not a protocol or standard. HTTP is the protocol most commonly used to implement it.
- REST over HTTP is **not deterministic**. It is suitable for supervision, configuration, diagnostics, and integration, but not for closed-loop control or safety functions.
- REST complements OPC UA. OPC UA offers typed, session-based, subscription-driven access, while REST offers simple, stateless, universally supported access.
- The OPC UA specification defines HTTPS as a transport mapping for OPC UA binary or JSON encoding, but this is *not* the same as a resource-oriented REST API. [Unverified] whether any OPC Foundation specification currently defines a native REST mapping; check the OPC Foundation's current publications.

### Web Services Landscape

| Style | Message format | Description | Typical industrial use |
| --- | --- | --- | --- |
| **REST** | JSON (most common), XML, others | Resource-oriented, uses HTTP verbs and status codes | Controller web APIs, gateways, cloud integration, AAS APIs |
| **SOAP** | XML envelope, described by WSDL | Operation-oriented, strict contracts, WS-* extensions | Legacy enterprise integration, older OPC XML-DA |
| **JSON-RPC 2.0** | JSON | Method-call style over a single endpoint | Some PLC vendor APIs |
| **GraphQL** | JSON | Client-defined queries over a single endpoint | Rare on controllers, sometimes in IT-side data platforms |
| **gRPC** | Protocol Buffers over HTTP/2 | Binary, strongly typed, streaming | Edge and cloud microservices |
| **WebSocket / SSE** | Text or binary frames/events | Persistent connection for server push | Live dashboards, event streams |

**OPC XML-DA** was an early OPC web-service specification based on SOAP. It is considered legacy and was superseded by OPC UA.

### REST Architectural Constraints

Roy Fielding defined REST through six constraints:

| Constraint | Meaning | Consequence for PLC integration |
| --- | --- | --- |
| **Client-server** | Separation of concerns between UI/consumer and data provider | The PLC is the provider and does not care about the client's UI |
| **Stateless** | Each request carries everything needed to process it | Reduces session state on the controller, simplifies scaling and load balancing |
| **Cacheable** | Responses declare whether they may be cached | Static data (nameplate, configuration) may be cached, live values should not |
| **Uniform interface** | Resource identification, manipulation through representations, self-descriptive messages, hypermedia | Predictable, tool-friendly API |
| **Layered system** | Intermediaries (proxies, gateways) are transparent to the client | API gateways, reverse proxies, and firewalls can be inserted |
| **Code on demand** (optional) | Server may send executable code | Rarely used in industrial APIs |

#### Richardson Maturity Model

| Level | Characteristics |
| --- | --- |
| 0 | Single endpoint, one HTTP method (RPC over HTTP) |
| 1 | Multiple resources with their own URIs |
| 2 | Proper use of HTTP verbs and status codes |
| 3 | Hypermedia controls (HATEOAS): responses contain links to next actions |

Most industrial APIs reach Level 2. Level 3 is uncommon in controllers because of resource and payload constraints.

### HTTP Fundamentals for Automation Engineers

#### Anatomy of a Request and Response

```text
GET /api/v1/plc/tags/Motor1.Speed HTTP/1.1
Host: plc-gw.example.com
Accept: application/json
Authorization: Bearer eyJhbGciOi...

HTTP/1.1 200 OK
Content-Type: application/json
Cache-Control: no-store
ETag: "a1b2c3"

{"name":"Motor1.Speed","value":1480.5,"unit":"rpm","quality":"Good","timestamp":"2026-11-15T10:21:07.412Z"}
```

#### Methods and Semantics

| Method | Purpose | Safe | Idempotent | PLC example |
| --- | --- | --- | --- | --- |
| `GET` | Read a resource | Yes | Yes | Read a tag value or alarm list |
| `HEAD` | Read headers only | Yes | Yes | Check whether a resource exists or changed |
| `POST` | Create a resource or trigger a processing action | No | No | Start a recipe download, acknowledge an alarm |
| `PUT` | Replace a resource completely | No | Yes | Replace a configuration set |
| `PATCH` | Partially update a resource | No | Not guaranteed | Write one setpoint |
| `DELETE` | Remove a resource | No | Yes | Delete a stored recipe |
| `OPTIONS` | Discover allowed methods (also CORS preflight) | Yes | Yes | Browser pre-checks |

**Safe** means the request does not change server state. **Idempotent** means repeating the request has the same effect as sending it once. Idempotency matters for PLCs because network retries can duplicate commands. A write such as "set speed setpoint to 1500" is naturally idempotent, whereas "increase speed by 10" is not.

#### Status Codes

| Class | Codes commonly used | Meaning |
| --- | --- | --- |
| 2xx Success | `200 OK`, `201 Created`, `202 Accepted`, `204 No Content` | Request handled |
| 3xx Redirection | `301`, `304 Not Modified` | Resource moved or unchanged |
| 4xx Client error | `400 Bad Request`, `401 Unauthorized`, `403 Forbidden`, `404 Not Found`, `405 Method Not Allowed`, `409 Conflict`, `412 Precondition Failed`, `415 Unsupported Media Type`, `422 Unprocessable Content`, `429 Too Many Requests` | Caller must fix the request |
| 5xx Server error | `500`, `502`, `503 Service Unavailable`, `504 Gateway Timeout` | Server or upstream failure |

#### Important Headers

| Header | Use |
| --- | --- |
| `Content-Type` / `Accept` | Declare and negotiate the representation (`application/json`) |
| `Authorization` | Credentials or token |
| `Cache-Control` | Caching policy (`no-store` for live process values) |
| `ETag` / `If-Match` / `If-None-Match` | Versioning and optimistic concurrency, conditional reads |
| `Retry-After` | Back-off hint with `429` or `503` |
| `Location` | URI of a newly created resource or a job status resource |
| `Idempotency-Key` | Client-generated key so the server can de-duplicate retried `POST` requests (a widely used convention, not part of core HTTP) |

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img" aria-label="REST Integration Layers for PLC Data (svg_diagram)">
<title>REST Integration Layers for PLC Data (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">REST Integration Layers for PLC Data (svg_diagram)</text>
<rect x="20" y="60" width="190" height="320" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="115" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#bf360c">Control Layer</text>
<rect x="40" y="105" width="150" height="50" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="115" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">PLC runtime (cyclic)</text>
<rect x="40" y="170" width="150" height="50" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="115" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Embedded OPC UA</text>
<text x="115" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">server</text>
<rect x="40" y="235" width="150" height="50" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="115" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Embedded web server</text>
<text x="115" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">(vendor REST/JSON-RPC)</text>
<line x1="210" y1="215" x2="268" y2="215" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="239" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">OPC UA / HTTPS</text>
<rect x="270" y="60" width="200" height="320" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="370" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Edge / Gateway Layer</text>
<rect x="290" y="105" width="160" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="370" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Protocol adapters</text>
<rect x="290" y="170" width="160" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="370" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">REST API service</text>
<text x="370" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">(resource model)</text>
<rect x="290" y="235" width="160" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="370" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">API gateway: TLS, auth,</text>
<text x="370" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">rate limit, logging</text>
<line x1="470" y1="215" x2="528" y2="215" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="499" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">HTTPS + JSON</text>
<rect x="530" y="60" width="190" height="320" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="625" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Consumer Layer</text>
<rect x="550" y="105" width="150" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">MES / ERP</text>
<rect x="550" y="165" width="150" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Web dashboards</text>
<rect x="550" y="225" width="150" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Cloud / analytics</text>
<rect x="550" y="285" width="150" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Scripts / mobile apps</text>
<rect x="740" y="60" width="140" height="320" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="810" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a148c">Contract</text>
<text x="810" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">OpenAPI document</text>
<text x="810" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">JSON Schema</text>
<text x="810" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Versioned URIs</text>
<text x="810" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Error format</text>
<text x="810" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Security scheme</text>

<text x="450" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#555555`">Control-critical logic stays in the PLC. REST is used for supervision, configuration, and integration.</text>

</svg>

### Where REST Fits Relative to Other Industrial Protocols

| Criterion | REST / HTTP | OPC UA Client/Server | MQTT (pub/sub) |
| --- | --- | --- | --- |
| Interaction model | Request/response, stateless | Session-based request/response and subscriptions | Broker-based publish/subscribe |
| Semantics | Defined by API author (OpenAPI, JSON Schema) | Rich, standardized information models (companion specifications) | Topic and payload conventions (for example Sparkplug) |
| Change notification | Polling, webhooks, SSE, WebSocket | Native subscriptions and monitored items | Native |
| Tooling | Universal (browsers, curl, any language) | Specialized SDKs and clients | Wide, simple clients |
| Determinism | None guaranteed | Limited (client/server), better with PubSub plus TSN | None guaranteed |
| Typical payload overhead | Higher (HTTP headers plus JSON text) | Lower (binary encoding) | Low |
| Best use | Integration, configuration, on-demand queries, enterprise and cloud | Machine-to-machine, structured data exchange, plant floor | Telemetry to cloud and IT |

**Rule of thumb**: use OPC UA for rich, structured, subscription-driven machine data. Use REST for on-demand queries, configuration, commands, and integration with web tooling. Use MQTT for continuous telemetry fan-out.

### Resource Modeling for Automation Data

#### Principles

- **Nouns, not verbs**: URIs name things (`/tags`, `/alarms`, `/recipes`), and HTTP methods express the action.
- **Hierarchical and predictable**: `/devices/{deviceId}/tags/{tagName}`.
- **Plural collections**: `/alarms`, `/alarms/{alarmId}`.
- **Stable identifiers**: use opaque IDs or fully qualified tag names. Avoid IDs that change when the PLC program is recompiled.
- **Representations separate from storage**: the JSON shape does not have to mirror internal memory layout.

#### Example Resource Map

| Resource | URI | Methods | Description |
| --- | --- | --- | --- |
| Device info | `/api/v1/device` | `GET` | Model, firmware, serial number, operating mode |
| Tag collection | `/api/v1/tags` | `GET` | Browse and filter tags |
| Single tag | `/api/v1/tags/{name}` | `GET`, `PATCH` | Read or write a value |
| Bulk read | `/api/v1/tags:read` | `POST` | Read many tags in one request |
| Bulk write | `/api/v1/tags:write` | `POST` | Write many tags in one request |
| Alarms | `/api/v1/alarms` | `GET` | Active and historical alarms |
| Alarm acknowledgement | `/api/v1/alarms/{id}/ack` | `POST` | Acknowledge an alarm |
| Recipes | `/api/v1/recipes`, `/api/v1/recipes/{id}` | `GET`, `POST`, `PUT`, `DELETE` | Recipe management |
| Operating mode | `/api/v1/device/mode` | `GET`, `PUT` | Read or request RUN/STOP (heavily restricted) |
| Jobs | `/api/v1/jobs/{jobId}` | `GET`, `DELETE` | Status of long-running operations |

The colon-suffixed custom actions (`:read`, `:write`) are a naming convention used by some API styles. Alternatives are `POST /tags/read` or `POST /tag-reads`. Choose one convention and use it consistently.

### Mapping OPC UA Concepts to REST Resources

| OPC UA concept | REST representation | Notes |
| --- | --- | --- |
| Node (Object) | Resource at a URI | NodeId must be URL-encoded (it contains `;` and `=` characters) |
| Variable value | `GET` on a value resource, `PATCH` to write | Include `quality` and `timestamp` alongside the value |
| `StatusCode` | `quality` field (`Good`, `Uncertain`, `Bad`) | Map to HTTP status only for request failure, not for bad process quality |
| Method call | `POST` on an action resource | Inputs and outputs in the JSON body |
| Browse | `GET` on a collection with `parent` filter | Use pagination |
| Subscription / MonitoredItem | Webhook registration, SSE stream, or WebSocket | REST has no native equivalent |
| HistoryRead | `GET` with `from`, `to`, `aggregate`, `limit` query parameters | Return paginated time series |
| Events and alarms | `GET /alarms`, plus push channel |  |
| Session | Stateless token-based authentication |  |

**Key Points**

- Separate *transport failure* (HTTP status codes) from *data quality* (a field in the payload). A request that succeeds in reading a sensor with a bad quality flag should typically return `200` with `"quality":"Bad"`, not `500`.
- Always include a timestamp and quality with process values, because REST responses can be delayed, cached, or retried.

### Data Representation: Mapping IEC 61131-3 Types to JSON

| IEC 61131-3 | JSON representation | Caveat |
| --- | --- | --- |
| `BOOL` | `true` / `false` |  |
| `SINT`, `INT`, `DINT`, `USINT`, `UINT`, `UDINT` | number | Safe within double precision |
| `LINT`, `ULINT` | number or **string** | Values beyond $2^{53}-1 = 9007199254740991$ lose precision in clients that parse JSON numbers as IEEE 754 doubles (for example JavaScript) |
| `REAL`, `LREAL` | number | `NaN` and `Infinity` are not valid JSON numbers, so use `null` plus a quality flag or a documented sentinel |
| `STRING`, `WSTRING` | string (UTF-8) | Escape control characters, decide on encoding at the gateway |
| `TIME`, `LTIME` | integer (milliseconds or nanoseconds) or ISO 8601 duration string | Document the unit explicitly |
| `DATE_AND_TIME`, `DT` | RFC 3339 / ISO 8601 string in UTC | Always include a time zone |
| `BYTE`, `WORD`, `DWORD`, `LWORD` | number or hex string | Bit-string semantics are lost unless documented |
| `ARRAY` | JSON array | Specify the starting index and bounds |
| `STRUCT` | JSON object | One property per member |
| `ENUM` | string name (plus numeric value if needed) | Prefer names for readability |

### Reading and Writing Tags: A Worked API Example

**Example**

```bash
# Read one tag
curl -s -H "Authorization: Bearer $TOKEN" \
     "https://plc-gw.example.com/api/v1/tags/Motor1.Speed"

# Bulk read
curl -s -X POST -H "Authorization: Bearer $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"tags":["Motor1.Speed","Motor1.Current","Tank1.Level"]}' \
     "https://plc-gw.example.com/api/v1/tags:read"

# Write a setpoint (conditional on the version the client last saw)
curl -s -X PATCH -H "Authorization: Bearer $TOKEN" \
     -H "Content-Type: application/json" \
     -H 'If-Match: "a1b2c3"' \
     -d '{"value":1500.0}' \
     "https://plc-gw.example.com/api/v1/tags/Motor1.SpeedSetpoint"
```

**Output**

```json
{
  "results": [
    { "name": "Motor1.Speed",   "value": 1480.5, "unit": "rpm", "quality": "Good", "timestamp": "2026-11-15T10:21:07.412Z" },
    { "name": "Motor1.Current", "value": 12.7,   "unit": "A",   "quality": "Good", "timestamp": "2026-11-15T10:21:07.412Z" },
    { "name": "Tank1.Level",    "value": null,   "unit": "%",   "quality": "Bad",  "timestamp": "2026-11-15T10:21:07.410Z" }
  ]
}
```

The `Tank1.Level` entry shows a bad-quality value inside a successful `200` response. The API contract above is an illustrative design, not a specific vendor's interface.

### Concurrency and Conflict Handling

When several clients (HMI, MES, engineer's laptop) can modify the same resource, use **optimistic concurrency control**:

1. The server returns an `ETag` with each representation.
2. The client sends `If-Match: "<etag>"` on `PUT`/`PATCH`/`DELETE`.
3. If the resource changed, the server responds `412 Precondition Failed` and the client re-reads before retrying.

For commands that must not execute twice (for example "start batch"), require an `Idempotency-Key` header and store processed keys for a limited window so retried requests return the original result instead of repeating the action.

### Long-Running Operations

Operations such as recipe downloads, firmware updates, or calibration routines take longer than a typical HTTP timeout. Use the **asynchronous request-reply pattern**:

```mermaid
sequenceDiagram
    participant C as Client
    participant A as REST API
    participant P as PLC Task
    C->>A: POST /api/v1/recipes/42/download
    A->>P: Queue download job
    A-->>C: 202 Accepted + Location /api/v1/jobs/j-901
    loop Poll until complete
        C->>A: GET /api/v1/jobs/j-901
        A-->>C: 200 status running, progress 40
    end
    P-->>A: Job finished
    C->>A: GET /api/v1/jobs/j-901
    A-->>C: 200 status succeeded, result link
```

A job resource typically contains `status` (`queued`, `running`, `succeeded`, `failed`, `cancelled`), `progress`, timestamps, and a `result` or `error` object. `DELETE` on the job can request cancellation.

### Event Delivery: Polling, Webhooks, SSE, and WebSocket

REST is pull-based. Options for change notification:

| Mechanism | Direction | Strengths | Limitations |
| --- | --- | --- | --- |
| **Polling** | Client → server | Simplest, works through any firewall | Latency equals up to one poll interval, wasted requests |
| **Long polling** | Client → server | Lower latency than basic polling | Holds connections open, more complex |
| **Webhooks** | Server → client HTTP callback | Efficient, event-driven | Client must expose a reachable endpoint, needs retry and signature verification |
| **Server-Sent Events (SSE)** | Server → client over one HTTP stream | Simple, text-based, automatic reconnect in browsers | One-directional |
| **WebSocket** | Bidirectional | Low latency, interactive dashboards | More state to manage, proxies must support it |

#### Polling Load Estimation

For $N_c$ clients each issuing $N_r$ requests per polling cycle with polling period $T$ (seconds), the average request rate is:

$$R = \frac{N_c \cdot N_r}{T}$$

For example, 10 clients, 5 requests per cycle, and $T = 0.5\,\text{s}$ gives $R = 100$ requests per second. On a controller's embedded web server, such a load competes with other communication tasks, so prefer bulk reads, longer intervals, caching in a gateway, or push mechanisms. The maximum sustainable rate depends on the specific controller and firmware, and should be measured. [Unverified] for any specific device.

### Integration Patterns

```mermaid
flowchart LR
    subgraph OT["OT Network"]
        PLC["PLC"]
        OPC["OPC UA Server"]
        PLC --> OPC
    end
    subgraph DMZ["Edge / DMZ"]
        GW["REST Gateway (OPC UA client + REST server)"]
        APIGW["API Gateway (TLS, OAuth 2.0, rate limit)"]
        GW --> APIGW
    end
    subgraph IT["IT / Cloud"]
        MES["MES / ERP"]
        DASH["Dashboards"]
        CLOUD["Cloud Services"]
    end
    OPC -->|"OPC UA (secure channel)"| GW
    PLC -.->|"Direct embedded REST/JSON-RPC (optional)"| APIGW
    APIGW -->|"HTTPS + JSON"| MES
    APIGW -->|"HTTPS + JSON"| DASH
    APIGW -->|"HTTPS + JSON"| CLOUD
```

| Pattern | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Embedded API on the controller** | The PLC firmware hosts a REST or JSON-RPC service | No extra hardware, direct access | Limited resources, vendor-specific, feature set depends on firmware |
| **Gateway wrapping OPC UA** | Edge service reads OPC UA nodes and serves a REST API | Vendor-neutral, can aggregate many PLCs, caching | Extra component to maintain |
| **API gateway in front of services** | Central entry point for authentication, rate limiting, logging | Security and governance | Another layer to operate |
| **Cloud-hosted API** | Edge pushes data to a cloud service which exposes REST | Scalable analytics, global access | Connectivity dependency, data-governance concerns |
| **PLC as REST client** | PLC program calls external HTTP services | Direct push to MES/cloud | Burdens the controller, security and TLS support vary |

### PLC-Native Web APIs

Many controller families include a web server and some form of programmatic API. Examples (availability, protocol style, and feature scope are **version- and product-dependent**, so verify them in the vendor's current documentation):

| Vendor family | Typical mechanism |
| --- | --- |
| Siemens S7-1200/1500 | "Web API" delivered as JSON-RPC 2.0 over HTTPS on supported firmware, with user and role management |
| CODESYS-based controllers | Web server and WebVisu, optional REST-capable runtime services or libraries |
| WAGO PFC | REST-style API on supported firmware with OpenAPI (Swagger) documentation [Unverified] |
| Phoenix Contact PLCnext | REST Data Access and related web interfaces on supported firmware |
| Opto 22 groov EPIC | REST API for I/O and data stores |
| Beckhoff TwinCAT | HTTP/REST-style services via optional functions, plus ADS-based gateways |

#### JSON-RPC Example (Illustrative)

JSON-RPC 2.0 uses a single endpoint and a request object that names a method and its parameters. The request below is a generic illustration of the style, not a verified call for a specific device.

**Example**

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "PlcProgram.Read",
  "params": { "var": "\"DB_Process\".Tank1.Level" }
}
```

**Output**

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": 72.4
}
```

Method names, parameter shapes, and authentication flows differ per vendor. Always follow the device documentation.

### PLC as an HTTP Client (Structured Text Sketch)

Controllers that provide an HTTP client function block can push data to a REST service. Function block names, parameters, and TLS support are **vendor-specific**, so the code below is a structural pattern, not portable code.

**Example**

```iecst
// Illustrative pattern. fbHttpClient and its members are placeholders.
VAR
    fbHttp      : FB_HttpClient;      // vendor-specific function block
    state       : INT := 0;
    payload     : STRING(512);
    trigger     : BOOL;               // e.g. one-shot every 10 s from a timer
    lastStatus  : UINT;
    retryTimer  : TON;
END_VAR

CASE state OF
    0: // Idle
        IF trigger THEN
            payload := CONCAT('{"line":"L1","count":', DINT_TO_STRING(ProductCount));
            payload := CONCAT(payload, ',"state":"RUN"}');
            fbHttp(Execute := FALSE);
            state := 10;
        END_IF

    10: // Send request (non-blocking, called every scan)
        fbHttp(Execute   := TRUE,
               Url       := 'https://mes.example.com/api/v1/production',
               Method    := 'POST',
               Headers   := 'Content-Type: application/json',
               Body      := payload,
               Timeout   := T#3S);
        IF fbHttp.Done THEN
            lastStatus := fbHttp.StatusCode;
            state := 20;
        ELSIF fbHttp.Error THEN
            retryTimer(IN := TRUE, PT := T#30S);
            state := 30;
        END_IF

    20: // Evaluate response
        fbHttp(Execute := FALSE);
        state := 0;

    30: // Back off, then retry
        retryTimer(IN := TRUE, PT := T#30S);
        IF retryTimer.Q THEN
            retryTimer(IN := FALSE);
            state := 10;
        END_IF
END_CASE
```

Design rules for PLC-side HTTP calls:

- Use **non-blocking, state-machine** logic. Never stall the cyclic task waiting for a network response.
- Run HTTP communication in a low-priority task or the vendor's recommended communication context where available.
- Apply **timeouts**, **bounded retries with back-off**, and **buffer or discard policies** for data produced while the network is down.
- Keep payload sizes within the function block's string and buffer limits.

### OpenAPI: Describing the Contract

**OpenAPI** (formerly Swagger) is the standard machine-readable format for describing REST APIs. It enables documentation, client generation, mock servers, and validation.

**Example**

```yaml
openapi: 3.0.3
info:
  title: Line 1 PLC Gateway API
  version: 1.0.0
servers:
  - url: https://plc-gw.example.com/api/v1
security:
  - bearerAuth: []
paths:
  /tags/{name}:
    get:
      summary: Read a tag
      parameters:
        - name: name
          in: path
          required: true
          schema: { type: string }
      responses:
        '200':
          description: Tag value
          content:
            application/json:
              schema: { $ref: '#/components/schemas/TagValue' }
        '404':
          description: Unknown tag
          content:
            application/problem+json:
              schema: { $ref: '#/components/schemas/Problem' }
    patch:
      summary: Write a tag value
      parameters:
        - name: name
          in: path
          required: true
          schema: { type: string }
        - name: If-Match
          in: header
          schema: { type: string }
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [value]
              properties:
                value: {}
      responses:
        '204': { description: Written }
        '403': { description: Tag is read-only or caller lacks permission }
        '412': { description: Version mismatch }
components:
  securitySchemes:
    bearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
  schemas:
    TagValue:
      type: object
      required: [name, value, quality, timestamp]
      properties:
        name:      { type: string }
        value:     { description: Boolean, number, string, array or object }
        unit:      { type: string }
        quality:   { type: string, enum: [Good, Uncertain, Bad] }
        timestamp: { type: string, format: date-time }
    Problem:
      type: object
      properties:
        type:   { type: string, format: uri }
        title:  { type: string }
        status: { type: integer }
        detail: { type: string }
```

### Client Example: Robust Python Consumer

**Example**

```python
import time
import requests
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry

BASE = "https://plc-gw.example.com/api/v1"
TOKEN = "REPLACE_WITH_TOKEN"        # load from a secret store in real use

session = requests.Session()
session.headers.update({
    "Authorization": f"Bearer {TOKEN}",
    "Accept": "application/json",
})
retry = Retry(
    total=3,
    backoff_factor=0.5,
    status_forcelist=(429, 502, 503, 504),
    allowed_methods=frozenset({"GET", "HEAD", "PUT", "DELETE"}),  # not POST/PATCH
    respect_retry_after_header=True,
)
session.mount("https://", HTTPAdapter(max_retries=retry))


def read_tags(names):
    r = session.post(f"{BASE}/tags:read", json={"tags": names}, timeout=(2, 5))
    r.raise_for_status()
    return r.json()["results"]


def write_setpoint(name, value, etag=None):
    headers = {"If-Match": etag} if etag else {}
    r = session.patch(f"{BASE}/tags/{name}", json={"value": value},
                      headers=headers, timeout=(2, 5))
    if r.status_code == 412:
        raise RuntimeError("Value changed by another client, re-read before writing")
    r.raise_for_status()


while True:
    for item in read_tags(["Motor1.Speed", "Motor1.Current"]):
        if item["quality"] != "Good":
            print("Skipping", item["name"], "quality:", item["quality"])
            continue
        print(item["name"], item["value"], item.get("unit", ""))
    time.sleep(1.0)
```

Notes:

- The retry policy excludes `POST` and `PATCH` because automatic retries could repeat a non-idempotent action. Add an `Idempotency-Key` if retries of commands are required.
- TLS certificate verification is on by default in `requests`. Do not disable it in production.

### Security

#### Threats and Controls

| Threat | Control |
| --- | --- |
| Eavesdropping and tampering | HTTPS/TLS (current TLS versions only), valid certificates, certificate lifecycle management |
| Unauthorized access | Authentication (OAuth 2.0 / OpenID Connect tokens, API keys for simple cases, mutual TLS for machine clients) |
| Excess privileges | Role-based or attribute-based authorization with least privilege, separate read and write scopes |
| Unsafe writes | Allow-lists of writable tags, range validation, operator confirmation for critical commands, audit logging |
| Denial of service | Rate limiting, request size limits, timeouts, connection limits, an API gateway in front of the controller |
| Injection and malformed input | Schema validation, strict parsing, encoding checks |
| Information leakage | Minimal error messages, no stack traces or internal addresses in responses |
| Exposure of the OT network | Network segmentation, firewalls, DMZ, no direct internet exposure of controllers |
| Browser-based attacks | Restrictive CORS, secure token storage, CSRF protection for cookie-based sessions |

#### Authentication Options

| Method | Notes |
| --- | --- |
| HTTP Basic | Simple, only acceptable over TLS, credentials sent on every request |
| API key | Simple static secret, needs rotation and scoping |
| OAuth 2.0 client credentials | Standard machine-to-machine token flow |
| OAuth 2.0 / OIDC authorization code | For user-facing applications |
| Mutual TLS (mTLS) | Strong client authentication based on certificates |

Security programs for industrial automation commonly align with **IEC 62443** (security for industrial automation and control systems), which addresses zones and conduits, security levels, and secure development. Apply its concepts, such as segmenting the controller network and mediating REST access through a conduit (gateway), when exposing PLC data.

Never embed credentials, tokens, or private keys in PLC source code, OpenAPI documents, or version-controlled configuration.

### Error Handling: Problem Details

**RFC 9457** (which obsoletes RFC 7807) defines `application/problem+json`, a standard JSON error shape.

**Example**

```json
{
  "type": "https://example.com/problems/tag-read-only",
  "title": "Tag is read-only",
  "status": 403,
  "detail": "Tag Motor1.Speed is an input and cannot be written.",
  "instance": "/api/v1/tags/Motor1.Speed"
}
```

Guidelines:

- Use `4xx` for client mistakes and `5xx` for server or upstream faults.
- Distinguish `502`/`504` (gateway could not reach or hear from the PLC) from `500` (internal gateway defect).
- Provide machine-readable `type` URIs so clients can branch on error categories.
- Return `503` with `Retry-After` when the controller is busy or in a mode that prevents the operation.

### Versioning, Pagination, and Filtering

| Topic | Recommended approach |
| --- | --- |
| **Versioning** | Put a major version in the path (`/api/v1/`) or negotiate via headers. Do not make breaking changes within a version. |
| **Backward-compatible changes** | Adding optional fields, new endpoints, and new enum values (document that clients must tolerate unknown values) |
| **Pagination** | Cursor-based (`?limit=100&cursor=abc`) is preferable to offset-based for changing data sets such as alarm logs |
| **Filtering** | Query parameters (`?severity=high&from=2026-11-15T00:00:00Z`) |
| **Sparse fields** | `?fields=name,value,quality` to cut payload size |
| **Time series** | `from`, `to`, `interval`, `aggregate`, and `limit` parameters, with a documented maximum result size |

### Performance and Reliability

- **Batch**: bulk read and write endpoints reduce per-request overhead considerably compared to one request per tag.
- **Cache in a gateway**: keep a cache of recently read values and serve many clients from it. This decouples consumer count from controller load.
- **Compression**: `gzip` reduces large JSON responses but costs CPU on constrained devices, so apply it at the gateway.
- **Connection reuse**: HTTP keep-alive avoids repeated TLS handshakes.
- **Timeouts everywhere**: set connect and read timeouts on clients, gateways, and PLC function blocks.
- **Backpressure**: return `429` with `Retry-After` instead of letting queues grow.
- **Clock handling**: synchronize time (NTP or PTP) so timestamps across devices are comparable. Prefer timestamps generated at the data source over server receipt time.

### REST in the Asset Administration Shell Context

**Refresher: Asset Administration Shell (AAS).** The AAS is the standardized digital representation of an industrial asset (IEC 63278-1), composed of submodels containing typed submodel elements. The IDTA defines a standardized REST API for AAS repositories, submodel repositories, registries, and discovery services. It uses HTTP verbs on resource paths with base64url-encoded identifiers. This is an example of a domain-standardized REST API that gives interoperability across vendors, in contrast to the proprietary APIs found on individual controllers.

### Testing and Tooling

| Purpose | Tools |
| --- | --- |
| Manual exploration | `curl`, HTTPie, Postman, Insomnia, browser developer tools |
| Contract documentation | OpenAPI with Swagger UI or Redoc |
| Client and server code generation | OpenAPI Generator and similar tools |
| Mock servers | Prism, WireMock, or generated stubs |
| Automated API tests | Postman/Newman, pytest with `requests`, Schemathesis (schema-driven testing) |
| Load testing | k6, Locust, JMeter, wrk |
| Traffic inspection | Wireshark (use TLS key logging in test environments), mitmproxy |
| Reverse proxy / gateway | NGINX, Envoy, Traefik, Kong and similar |

Always test against realistic controller load, because embedded web servers can behave very differently from desktop servers under concurrent requests.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `401 Unauthorized` | Missing, expired, or malformed token | Refresh the token, verify the `Authorization` header format |
| `403 Forbidden` | Role lacks permission, tag not writable | Review role mapping and the write allow-list |
| `404 Not Found` | Wrong URI, unescaped special characters in a tag or NodeId, API version mismatch | URL-encode path segments, confirm the base path and version |
| `415 Unsupported Media Type` | Missing or wrong `Content-Type` on a body | Send `Content-Type: application/json` |
| `409` or `412` on writes | Concurrent modification | Re-read the resource and retry with the new `ETag` |
| `429 Too Many Requests` | Polling too aggressively | Use bulk calls, increase interval, honor `Retry-After` |
| `502`/`504` from the gateway | Gateway cannot reach the PLC or OPC UA server in time | Check network path, OPC UA session health, timeouts |
| TLS handshake failure | Untrusted or expired certificate, hostname mismatch, TLS version mismatch | Install the CA chain, renew certificates, use correct DNS names |
| Browser blocks the call | Missing CORS headers | Configure allowed origins and methods on the server or gateway |
| Numbers wrong in the client | 64-bit integer precision loss, `NaN` in `REAL` | Send `LINT`/`ULINT` as strings, map `NaN` to `null` plus a quality flag |
| Stale values | Caching or a gateway subscription that stopped updating | Set `Cache-Control: no-store`, check timestamps and quality fields |
| Slow responses | Controller CPU load from web service | Reduce request rate, cache in a gateway, lower the web server task priority if configurable |

### Best Practices

- Keep control logic and safety functions entirely inside the PLC. REST is for supervision and integration only.
- Design the API around business-meaningful resources, not raw memory addresses.
- Include `quality` and `timestamp` with every process value.
- Treat writes as privileged. Restrict writable tags to an explicit allow-list, validate ranges, and log every write with user identity.
- Prefer a gateway or edge service between the controller and consumers, so the controller serves one well-behaved client.
- Publish an OpenAPI document and keep it in version control alongside the PLC project.
- Use consistent naming, units (SI where possible), and ISO 8601/RFC 3339 timestamps in UTC.
- Never expose controllers directly to the internet.
- Make every client call resilient: timeouts, bounded retries with back-off, idempotency for commands.
- Monitor the API: request rates, latency, error rates, and authentication failures.

**Key Points**

- REST models data and actions as resources manipulated with a uniform set of HTTP methods, and it is stateless, cacheable, and layered.
- It is the lingua franca between OT and IT. Controllers may embed a vendor API (REST or JSON-RPC), or an edge gateway can wrap OPC UA data in a REST API.
- REST is not real-time and has no native push. Use polling, webhooks, SSE, or WebSocket for change notification, and use OPC UA or MQTT where subscriptions and efficient telemetry matter.
- Separate HTTP status (request outcome) from process data quality, map IEC 61131-3 types carefully to JSON, and send 64-bit integers as strings when precision matters.
- Use OpenAPI for the contract, ETags for concurrency, idempotency keys for commands, and `application/problem+json` for errors.
- Secure the API with TLS, token-based authentication, least privilege, network segmentation, and IEC 62443 principles.
- Behavior, features, and limits of controller-embedded APIs vary by vendor, product, and firmware, so verify against current documentation.

**Conclusion**

REST APIs and web services provide a standardized, tool-rich way to expose PLC and machine data to enterprise software, dashboards, and cloud platforms. They are best used alongside OPC UA: OPC UA carries structured, semantically rich, real-time-oriented machine data, while REST offers stateless, universally accessible, on-demand access for configuration, queries, and integration. A sound architecture keeps deterministic control inside the PLC, places an edge gateway or API gateway in front of the controller to handle caching, authentication, and rate limiting, defines the interface in an OpenAPI contract, and treats security, error handling, and data quality as first-class design concerns.

**Related Topics**

- OpenAPI 3.x authoring and code generation
- OAuth 2.0, OpenID Connect, and mutual TLS for industrial APIs
- API gateways and reverse proxies for OT/IT boundaries
- JSON Schema validation for process data
- WebSocket and Server-Sent Events for live dashboards
- MQTT and Sparkplug B for telemetry publishing
- OPC UA over HTTPS and OPC UA PubSub transport mappings
- Asset Administration Shell REST API (repositories, registries, discovery)
- Time series APIs and historian integration
- IEC 62443 security zones and conduits
- Siemens Web API, CODESYS, PLCnext, and WAGO REST interfaces
- Edge computing platforms for protocol translation