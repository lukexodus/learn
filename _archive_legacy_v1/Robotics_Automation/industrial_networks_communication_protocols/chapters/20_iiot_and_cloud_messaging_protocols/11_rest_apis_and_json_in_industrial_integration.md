## REST APIs and JSON in Industrial Integration


### Overview and Positioning

**REST (Representational State Transfer)** is an architectural style for networked systems, described by Roy Fielding in his 2000 doctoral dissertation. In practice, "REST API" usually means an HTTP API that exposes **resources** (assets, tags, alarms, work orders) at URIs and manipulates them with standard HTTP methods. **JSON (JavaScript Object Notation)**, standardized in RFC 8259 and ECMA-404, is the text data format most such APIs use.

In industrial environments, REST/JSON mostly lives at the **IT/OT boundary** and above. It connects MES, ERP, CMMS, historians, dashboards, cloud platforms, and edge gateways. Field-level communication usually stays on fieldbus and industrial Ethernet protocols.

Typical uses:

- Querying historians and time-series stores (raw and aggregated data)
- Reading the last-known value of tags through an edge gateway
- Configuration, provisioning, and recipe/parameter management
- Work-order, batch, and quality-record exchange between MES and ERP
- Alarm acknowledgment and operator workflow
- Submitting commands or setpoint changes through a controlled, audited path
- Exposing digital-twin and asset-model data to applications
- Webhook-style event notifications to business systems

REST/JSON is **not** a substitute for deterministic control networking. It runs over TCP and TLS, so latency and jitter are non-deterministic, and it should never carry hard real-time or safety-rated functions.

**Key Points**

- REST gives a uniform, well-tooled, firewall-friendly interface that IT developers already know, which lowers integration cost across organizational boundaries.
- JSON is human-readable, schema-validatable, and supported in every mainstream language, at the cost of larger payloads than binary encodings.
- REST is **request/response**. For continuous high-rate telemetry, publish-subscribe protocols or streaming channels are usually a better fit; REST is best for queries, configuration, commands, and bulk transfer.
- Industrial-grade REST needs more than "GET returns JSON": explicit timestamps, quality codes, units, optimistic concurrency, idempotency, rate limiting, audit, and careful security.
- A REST API should decouple northbound client load from southbound device polling by serving values from a gateway-side cache.

### Standards and Specifications

| Specification | Purpose |
| --- | --- |
| **RFC 9110** | HTTP semantics (methods, status codes, headers, content negotiation, conditional requests) |
| **RFC 9111** | HTTP caching |
| **RFC 9112 / 9113 / 9114** | HTTP/1.1, HTTP/2, HTTP/3 message syntax and transport mappings |
| **RFC 8259 / ECMA-404** | JSON syntax and data types |
| **RFC 3339** | Internet date/time profile (used for JSON timestamps, a profile of ISO 8601) |
| **RFC 9457** | Problem Details for HTTP APIs (obsoletes RFC 7807) |
| **RFC 6901 / 6902 / 7396** | JSON Pointer, JSON Patch, JSON Merge Patch |
| **RFC 8288** | Web Linking (`Link` header, pagination relations) |
| **RFC 6585** | Additional status codes (428, 429) |
| **RFC 7240** | `Prefer` header (for example, `respond-async`, `return=minimal`) |
| **RFC 6749 / 8705 / 7519** | OAuth 2.0, OAuth mutual-TLS client authentication, JSON Web Token |
| **RFC 8446** | TLS 1.3 |
| **RFC 8594** | `Sunset` header for API retirement |
| **JSON Schema 2020-12** | Structural validation vocabulary for JSON |
| **OpenAPI Specification 3.1** | Machine-readable REST API description (aligned with JSON Schema 2020-12) |
| **AsyncAPI** | Machine-readable description of event-driven APIs |
| **W3C Trace Context** | `traceparent` and `tracestate` headers for distributed tracing |

Revisions and related drafts evolve (for example, the `Idempotency-Key` header and the HTTP `QUERY` method were IETF drafts at the time of writing), so verify current status before relying on them.

### REST Architectural Constraints

| Constraint | Meaning | Industrial implication |
| --- | --- | --- |
| **Client-server** | UI/consumer concerns are separated from data storage and device access | The gateway owns device protocols; clients never talk fieldbus |
| **Stateless** | Each request carries everything needed to process it | Horizontal scaling and simple failover; authentication is sent with every request (token), not stored in a server session |
| **Cacheable** | Responses declare whether they may be reused | Reference data (asset hierarchy, tag metadata) caches well; live values need `no-cache` or very short lifetimes |
| **Uniform interface** | Resource identification, manipulation through representations, self-descriptive messages, hypermedia | Predictable URIs, standard methods and status codes, media types |
| **Layered system** | Clients cannot tell whether they reach the origin or an intermediary | API gateways, reverse proxies, and DMZ brokers can be inserted transparently |
| **Code on demand** (optional) | Server ships executable code | Rarely used in industrial APIs |

#### Richardson Maturity Model

| Level | Description | Typical industrial example |
| --- | --- | --- |
| 0 | One endpoint, one method, RPC style | `POST /service` with an action name in the body |
| 1 | Individual resources with URIs | `/tags/TT-101` but always `POST` |
| 2 | Correct HTTP methods and status codes | `GET /tags/TT-101/value` returning 200/404 |
| 3 | Hypermedia controls (HATEOAS) | Response includes links to the actions currently allowed |

Most industrial APIs sit at level 2. Hypermedia is valuable where allowed actions depend on state, for example a machine that can only be started when idle:

```json
{
  "id": "press-07",
  "state": "Idle",
  "links": {
    "self":  { "href": "/api/v1/assets/press-07" },
    "start": { "href": "/api/v1/assets/press-07/commands", "method": "POST", "body": { "name": "start" } }
  }
}
```

When the state is `Running`, the `start` link is absent and a `stop` link appears, so clients do not hard-code state-machine rules.

### HTTP Semantics for Industrial APIs

#### Methods

| Method | Safe | Idempotent | Industrial use |
| --- | --- | --- | --- |
| `GET` | Yes | Yes | Read assets, tags, history, alarms |
| `HEAD` | Yes | Yes | Check existence or ETag without a body |
| `OPTIONS` | Yes | Yes | Discover allowed methods; CORS preflight |
| `PUT` | No | Yes | Replace a setpoint or configuration document |
| `DELETE` | No | Yes | Remove a subscription, registration, or configuration |
| `POST` | No | No (by default) | Create resources, submit commands, acknowledge alarms, trigger batch reads |
| `PATCH` | No | Not guaranteed | Partial update (JSON Merge Patch or JSON Patch) |

**Safe** means the client does not request or expect state changes. **Idempotent** means repeating the request has the same intended effect as sending it once, which matters because network retries are unavoidable. `POST` needs an explicit idempotency mechanism (see the command pattern below).

#### Status Codes

| Code | Name | Typical use |
| --- | --- | --- |
| 200 | OK | Successful read or update with body |
| 201 | Created | New resource; `Location` header points to it |
| 202 | Accepted | Command or job accepted for asynchronous processing |
| 204 | No Content | Success without body (for example, a delete) |
| 304 | Not Modified | Conditional GET matched the ETag |
| 400 | Bad Request | Malformed JSON or invalid parameters |
| 401 | Unauthorized | Missing or invalid credentials |
| 403 | Forbidden | Authenticated but not permitted (for example, lacks write scope) |
| 404 | Not Found | Unknown asset or tag |
| 405 | Method Not Allowed | For example, `PUT` on a read-only tag |
| 406 | Not Acceptable | Cannot satisfy the `Accept` header |
| 409 | Conflict | State conflict (for example, command not valid in the current machine state) |
| 412 | Precondition Failed | `If-Match` did not match (concurrent modification) |
| 413 | Content Too Large | Payload over the limit |
| 415 | Unsupported Media Type | Wrong `Content-Type` |
| 422 | Unprocessable Content | Syntactically valid JSON that violates business rules (value outside limits) |
| 428 | Precondition Required | Server demands `If-Match` |
| 429 | Too Many Requests | Rate limit exceeded; includes `Retry-After` |
| 500 | Internal Server Error | Unexpected server fault |
| 502 / 503 / 504 | Bad Gateway / Unavailable / Gateway Timeout | Upstream or device unreachable; overload; upstream timeout |

Mapping "device offline" to 502, 503, or 504 is a design choice; document the convention consistently.

#### Important Headers

| Header | Purpose |
| --- | --- |
| `Authorization` | Bearer token or other credentials |
| `Accept` / `Content-Type` | Content negotiation (`application/json`, `application/problem+json`, `application/merge-patch+json`) |
| `ETag` / `If-None-Match` | Cache validation; 304 responses save bandwidth |
| `If-Match` | Optimistic concurrency for writes |
| `Cache-Control` | Freshness rules (`no-store`, `no-cache`, `max-age`) |
| `Retry-After` | Back-off hint on 429/503 |
| `Location` | URI of created resource or status resource |
| `Link` | Pagination and related resources |
| `Content-Encoding` | `gzip` or `br` compression |
| `Prefer` | `respond-async`, `return=minimal` |
| `Idempotency-Key` | Client-generated key so a retried `POST` is not executed twice (IETF draft; widely used by convention) |
| `traceparent` | Distributed tracing context |

### JSON Data Format

#### Types and Rules

| JSON type | Notes for industrial data |
| --- | --- |
| **object** | Unordered name/value pairs; names should be unique (duplicate behavior is undefined across parsers) |
| **array** | Ordered list; use for samples, tag lists, batch requests |
| **string** | Unicode, UTF-8 encoded on the wire; use for identifiers, enumerations, timestamps, large integers |
| **number** | Decimal text; no separate integer type; no `NaN`, `Infinity`, or hexadecimal |
| **boolean** | `true` / `false` |
| **null** | Explicit "no value" |

JSON has no comments, no date type, no binary type, and no schema built in.

#### Numeric Pitfalls

Many parsers (notably JavaScript) read all numbers as IEEE 754 double-precision floats, which represent integers exactly only up to $2^{53}-1 = 9007199254740991$.

| Data | Risk | Recommendation |
| --- | --- | --- |
| Millisecond epoch timestamps (about $1.7\times10^{12}$) | Safe | Number is acceptable |
| Nanosecond epoch timestamps (about $1.7\times10^{18}$) | Exceeds $2^{53}$, loses precision | Use an RFC 3339 string, or a decimal string |
| 64-bit counters, totalizers, serial numbers | May exceed $2^{53}$ | Encode as strings |
| 32-bit `REAL` values from a PLC | `72.4` as float32 widens to about `72.4000015258789` as double | Round to meaningful precision or emit the shortest float32 representation |
| `NaN` / `Inf` from sensors | Not legal JSON | Emit `null` plus a `quality` of `Bad` and a reason |
| Exact decimals (quantities, currency) | Binary floats introduce rounding | Use decimal strings where exactness matters |
| Raw bytes (for example, a device blob) | No binary type | Base64 (or Base64url) string |
| Bit fields | Ambiguous as numbers | Use named booleans or an array of flag names |

#### Timestamps

- Use **RFC 3339 in UTC** with fractional seconds and the `Z` suffix, for example `2026-10-01T08:15:30.250Z`.
- Distinguish the **source timestamp** (when the device measured), the **server/gateway timestamp** (when it was received), and optionally an **ingest timestamp**.
- Never send local time without an offset. Plants cross daylight-saving changes and time zones.
- Cross-system correlation depends on clock synchronization (NTP or PTP); state the clock source in the API documentation.

#### Companion Specifications

| Specification | Example use |
| --- | --- |
| **JSON Schema** | Validate requests and responses; generate code and documentation |
| **JSON Pointer (RFC 6901)** | Address a value inside a document (`/limits/high`) |
| **JSON Patch (RFC 6902)** | Ordered list of operations (`add`, `remove`, `replace`, `test`) |
| **JSON Merge Patch (RFC 7396)** | Send only changed members; `null` deletes a member |
| **JSON Lines / NDJSON** | One JSON object per line for bulk export and streaming |
| **JSON-LD** | Semantic annotation (used by the W3C Web of Things Thing Description) |
| **SenML (JSON)** | Standard sensor measurement records with base time and base unit |
| **CBOR** | Binary encoding of the JSON data model for constrained links |

### Modeling Industrial Data as JSON

#### The Reading Object

A trustworthy industrial value is never just a number. A minimal reading carries identity, time, value, unit, and quality:

```json
{
  "tag": "TT-101",
  "timestamp": "2026-10-01T08:15:30.250Z",
  "value": 72.4,
  "unit": "Cel",
  "quality": "Good"
}
```

A failed sensor is represented honestly, not with a stale or invented number:

```json
{
  "tag": "TT-102",
  "timestamp": "2026-10-01T08:15:30.250Z",
  "value": null,
  "unit": "Cel",
  "quality": "Bad",
  "reason": "SensorFailure"
}
```

| Field | Guidance |
| --- | --- |
| `tag` / `id` | Stable, unique, opaque-friendly identifier (not a display name that may be renamed) |
| `timestamp` | Source timestamp in RFC 3339 UTC |
| `value` | Number, string, boolean, or `null` when quality is `Bad` |
| `unit` | Unit code; UCUM strings such as `Cel`, `kPa`, `m3/h` give machine-readable units |
| `quality` | `Good`, `Uncertain`, or `Bad`, mapped from the source system |
| `reason` | Optional sub-status for diagnostics |

The OPC UA StatusCode (a 32-bit value) encodes severity in its two most significant bits: `00` Good, `01` Uncertain, `10` Bad. A gateway can map it to the three-valued `quality` string and optionally expose the original code as a hex string for diagnostics.

#### Payload Shapes for Time Series

| Shape | Example | Trade-off |
| --- | --- | --- |
| **Row-oriented** (array of reading objects) | `[{"t":"...","v":72.4}, ...]` | Simplest, self-describing, largest |
| **Columnar** | `{"start":"...","intervalMs":250,"values":[72.4,72.5]}` | Much smaller for regular sampling; needs a clear spec |
| **Compact tuples** | `{"columns":["t","v","q"],"rows":[["...",72.4,"Good"]]}` | Good middle ground for irregular data |

```json
{
  "tag": "TT-101",
  "unit": "Cel",
  "start": "2026-10-01T08:15:30.000Z",
  "intervalMs": 250,
  "values": [72.4, 72.4, 72.5, 72.6],
  "quality": ["Good", "Good", "Good", "Uncertain"]
}
```

#### Asset Models

Represent the physical hierarchy (enterprise, site, area, line, cell, unit, equipment, following the ISA-95 equipment model) as resources with stable IDs and explicit relationships, not as deeply nested URIs:

```json
{
  "id": "asset-7f3a",
  "name": "Feed Pump 3",
  "type": "CentrifugalPump",
  "parent": "/api/v1/assets/area-utilities",
  "tags": [
    { "tag": "FT-301", "description": "Discharge flow", "unit": "m3/h" },
    { "tag": "PT-302", "description": "Discharge pressure", "unit": "kPa" }
  ],
  "links": {
    "self": { "href": "/api/v1/assets/asset-7f3a" },
    "history": { "href": "/api/v1/assets/asset-7f3a/history" }
  }
}
```

Keep semantic meaning explicit: include type, engineering unit, and, where your ecosystem uses them, semantic identifiers from a dictionary (for example, eCl@ss or IEC Common Data Dictionary references, as the Asset Administration Shell does).

### Resource and URI Design

| Guideline | Example |
| --- | --- |
| Nouns for resources, plural collections | `/assets`, `/tags`, `/alarms` |
| Stable identifiers, not display names | `/assets/asset-7f3a` |
| Limit nesting to about two levels | `/assets/{id}/tags` rather than `/sites/a/areas/b/lines/c/cells/d/...` |
| Filters as query parameters | `/assets?type=pump&area=utilities&limit=50` |
| Actions as sub-resources | `POST /assets/{id}/commands`, `POST /alarms/{id}/acknowledgements` |
| Durations in ISO 8601 | `interval=PT1M` |
| Consistent casing | Choose camelCase or snake_case for JSON members and keep it everywhere |
| Version in the path or a media type | `/api/v1/...` |

Representative endpoint set:

| Operation | Request |
| --- | --- |
| List assets | `GET /api/v1/assets?type=pump&limit=50` |
| Read tag value | `GET /api/v1/tags/{tag}/value` |
| Batch read | `POST /api/v1/tags/values:read` with a JSON list of tags |
| Read history | `GET /api/v1/tags/{tag}/history?from=...&to=...&aggregate=avg&interval=PT1M` |
| Read setpoint | `GET /api/v1/setpoints/{tag}` |
| Write setpoint | `PUT /api/v1/setpoints/{tag}` with `If-Match` |
| Submit command | `POST /api/v1/assets/{id}/commands` |
| Command status | `GET /api/v1/commands/{commandId}` |
| Active alarms | `GET /api/v1/alarms?state=active&minSeverity=3` |
| Acknowledge alarm | `POST /api/v1/alarms/{alarmId}/acknowledgements` |

#### Filtering, Sorting, Projection

- Support `fields=` to limit returned members, and `limit` with a server-enforced maximum.
- For large tag sets, avoid very long query strings (proxies and servers often limit URLs to several KB). Use a **read-style `POST`** such as `POST /tags/values:read`, or the HTTP `QUERY` method where your stack supports it [Unverified: standardization was still in progress].
- OData-style query options (`$filter`, `$top`, `$orderby`) are an established alternative where an OData-based MES or ERP API is already in use.

#### Pagination

| Style | Mechanism | Industrial fit |
| --- | --- | --- |
| **Offset** (`offset`, `limit`) | Skip N rows | Simple but unstable when data is being appended; slow for deep pages |
| **Cursor / keyset** (`cursor`) | Opaque token pointing after the last item | Preferred for time series and alarm journals |
| **Time-window** | `from`/`to` slices | Natural for history; combine with `limit` and a cursor |

```json
{
  "items": [ { "timestamp": "2026-10-01T08:00:00Z", "value": 71.9, "quality": "Good" } ],
  "next": "https://gw.plant.example/api/v1/tags/TT-101/history?cursor=eyJ0IjoxNzU...&limit=1000"
}
```

The same relation can also be sent in a `Link: <...>; rel="next"` header.

#### Optimistic Concurrency

Two operators or systems may edit the same setpoint or configuration. Use **ETag + If-Match** so the second writer is told its view is stale instead of silently overwriting:

1. `GET` returns `ETag: "17"`.
2. `PUT` includes `If-Match: "17"`.
3. If the resource changed, the server returns `412 Precondition Failed`; the client re-reads and decides again.
4. Servers may require the header by returning `428 Precondition Required` when it is missing.

### Integration Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-label="REST/JSON Integration Layers (svg_diagram)">
<title>REST/JSON Integration Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">REST/JSON Integration Layers (svg_diagram)</text>
<rect x="30" y="50" width="520" height="62" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="290" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise and Cloud (ISA-95 Levels 4-5)</text>
<text x="290" y="96" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">ERP, analytics, cloud IoT platform, digital twin</text>
<rect x="30" y="130" width="520" height="62" rx="8" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="290" y="154" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Industrial DMZ and API Gateway</text>
<text x="290" y="176" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">TLS termination, OAuth 2.0, rate limiting, schema validation, audit</text>
<rect x="30" y="210" width="520" height="62" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="290" y="234" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Site Operations (Level 3)</text>
<text x="290" y="256" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">MES, historian REST API, SCADA web services</text>
<rect x="30" y="290" width="520" height="62" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="290" y="314" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge Gateway / Integration Service</text>
<text x="290" y="336" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Tag model, last-value cache, buffering, JSON mapping, command validation</text>
<rect x="30" y="370" width="520" height="62" rx="8" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="290" y="394" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Control and Field (Levels 0-2)</text>
<text x="290" y="416" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">PLCs, drives, sensors via OPC UA, Modbus, PROFINET, EtherNet/IP</text>
<line x1="290" y1="112" x2="290" y2="130" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="290" y1="192" x2="290" y2="210" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="290" y1="272" x2="290" y2="290" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="290" y1="352" x2="290" y2="370" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<rect x="575" y="50" width="165" height="222" rx="8" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="657" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">REST / JSON</text>
<text x="657" y="158" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">over HTTPS</text>
<text x="657" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">request/response,</text>
<text x="657" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">webhooks, SSE</text>
<rect x="575" y="290" width="165" height="62" rx="8" fill="#ffffff" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="657" y="318" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Translation</text>
<text x="657" y="336" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">boundary</text>
<rect x="575" y="370" width="165" height="62" rx="8" fill="#ffffff" stroke="#c2185b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="657" y="398" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Native OT</text>
<text x="657" y="416" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">protocols</text>
<line x1="550" y1="161" x2="575" y2="161" stroke="#999999" stroke-width="1" stroke-dasharray="3 3" />
<line x1="550" y1="321" x2="575" y2="321" stroke="#999999" stroke-width="1" stroke-dasharray="3 3" />
<line x1="550" y1="401" x2="575" y2="401" stroke="#999999" stroke-width="1" stroke-dasharray="3 3" />
<text x="380" y="456" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Clients talk REST to the gateway; only the gateway speaks device protocols.</text>
</svg>

#### Integration Patterns

| Pattern | Description | When to use |
| --- | --- | --- |
| **Edge gateway facade** | Gateway polls or subscribes to devices, caches last values, and exposes REST northbound | Standard approach; protects PLCs from client load |
| **Historian API** | Historian exposes query endpoints for raw and aggregated data | Trending, analytics, reporting |
| **API gateway in the DMZ** | Central entry point for authentication, rate limiting, and logging | Any cross-zone access |
| **Backend-for-frontend** | Purpose-built API for one HMI or dashboard | Web HMIs needing tailored payloads |
| **Hybrid REST + pub-sub** | Publish-subscribe carries streaming telemetry; REST handles configuration, queries, commands | Most IIoT platforms |
| **Webhook push** | Gateway POSTs events to subscriber URLs | Business systems needing event notification without polling |
| **Bulk file exchange** | Large exports via signed URLs or NDJSON download | Batch records, audit exports |

**Key design principle:** REST reads should be answered from the gateway's **last-known-value cache** (with source timestamp and quality), not by triggering a fresh device read per request. Device load then depends on the gateway's scan rate, not on the number of API clients. If $C$ clients each poll at rate $r$ and every request hit the device, device load would be $C \cdot r$ requests per second. With a cache, device load stays at the configured scan rate.

#### Latency Budget

$$L_{total} = L_{net} + L_{tls} + L_{gw} + L_{svc} + L_{dev}$$

| Component | Illustrative magnitude [Inference] |
| --- | --- |
| Network round trip (LAN / WAN) | about 1 to 5 ms / tens of ms |
| TLS handshake (new connection) | 1 to 2 round trips for TLS 1.3 and 2 for TLS 1.2 |
| API gateway processing | low single-digit milliseconds |
| Service logic and serialization | low milliseconds to tens of milliseconds |
| Direct device read | tens of milliseconds or more, protocol dependent |

Reuse connections (HTTP keep-alive, HTTP/2) and keep reads cache-backed to stay near the low end.

### Asynchronous Commands and Long-Running Operations

Writing to equipment is not like updating a database row. The action may take seconds or minutes, may be rejected by interlocks, and may never complete. Model commands as **resources with a lifecycle** rather than blocking `PUT`/`POST` calls.

State model: `Pending` → `Accepted` → `Executing` → `Succeeded` / `Failed` / `Rejected` / `Expired`

```mermaid
sequenceDiagram
    participant C as Client (MES)
    participant A as API Gateway
    participant G as Edge Service
    participant P as PLC
    C->>A: POST /assets/press-07/commands (Idempotency-Key K1, expiresAt)
    A->>A: Authenticate, authorize scope, validate schema
    A->>G: Forward request
    G->>G: Check limits, permissives, and duplicate key K1
    G-->>A: Command cmd-42 accepted
    A-->>C: 202 Accepted (Location /commands/cmd-42, Retry-After 1)
    G->>P: Write via native protocol
    P-->>G: Confirmation and new state
    C->>A: GET /commands/cmd-42
    A-->>C: 200 OK, state Executing
    C->>A: GET /commands/cmd-42
    A-->>C: 200 OK, state Succeeded
    Note over C,P: A webhook callback can replace status polling
```

**Example**

```json
{
  "name": "setSpeed",
  "parameters": { "rpm": 1200 },
  "expiresAt": "2026-10-01T08:20:00Z",
  "requestedBy": "mes-line-3"
}
```

**Output**



```
HTTP/1.1 202 Accepted
Location: /api/v1/commands/cmd-42
Retry-After: 1
Content-Type: application/json

{ "id": "cmd-42", "state": "Accepted", "links": { "self": { "href": "/api/v1/commands/cmd-42" } } }
```

Safety-relevant design points:

- **Idempotency key:** if a response is lost and the client retries, the server recognizes the key and returns the original command instead of executing twice.
- **Expiry (`expiresAt`):** a command delayed by an outage must not execute minutes later in a changed process state. The service rejects it as `Expired`.
- **Validation at the authoritative layer:** range checks, permissives, and interlocks must be enforced by the controller or an equivalent trusted layer. The API validation is a convenience, not the safety mechanism.
- **Audit:** record who, what, when, previous value, new value, and outcome.
- **Preconditions:** use `If-Match` or explicit state checks so commands apply to the state the operator saw (return `409` if the state no longer allows the action).
- **Generic async support:** `Prefer: respond-async` lets a client ask for asynchronous handling of any operation, and `303 See Other` can redirect a completed job to its result.

### Events, Streaming, and Push Alternatives

Pure polling wastes bandwidth and adds delay. The average age of polled data with polling period $T$ and latency $L$ is

$$\bar{A} = \frac{T}{2} + L, \qquad A_{max} = T + L$$

For $T = 1\ \text{s}$ and $L = 50\ \text{ms}$, the average data age is 0.55 s and the worst case is 1.05 s. A change can be missed entirely if it happens and reverts between two polls.

| Mechanism | Direction | Notes |
| --- | --- | --- |
| **Polling with ETag** | Client pull | Simplest; 304 keeps responses small |
| **Long polling** | Client pull, held open | Works through restrictive proxies; ties up connections |
| **Webhooks** | Server pushes HTTP POST to a registered URL | Good for business events; needs subscriber security and retry handling |
| **Server-Sent Events (SSE)** | Server to client, one-way stream over HTTP (`text/event-stream`) | Automatic reconnect with `Last-Event-ID`; ideal for dashboards |
| **WebSocket** | Bidirectional | Flexible; needs its own authentication and message contract |
| **HTTP/2 or gRPC streaming** | Multiplexed streams | Efficient service-to-service; less browser-friendly (gRPC) |
| **Publish-subscribe protocols** | Broker or data-centric distribution | Better fit for sustained telemetry fan-out |

#### Webhook Design

- Subscribers register with `POST /subscriptions` (event types, callback URL, secret).
- The sender signs the body (HMAC-SHA-256 over timestamp plus body) and includes the timestamp, so receivers can reject forgeries and replays.
- Receivers respond quickly with `2xx`, then process asynchronously. Senders retry with backoff and eventually mark the subscription as failing.
- Include a unique event ID so receivers can deduplicate (delivery is at-least-once).
- Validate callback URLs to prevent server-side request forgery (block internal address ranges unless intended).

### Reliability and Resilience

#### Timeouts, Retries, and Backoff

Every client call needs an explicit **connect timeout** and **read timeout**, and an overall deadline. Retry only what is safe, using exponential backoff with jitter so recovering servers are not hit by synchronized retries:

$$t_n = U\!\left(0,\ \min\left(t_{max},\ t_0 \cdot 2^{n}\right)\right)$$

where $n$ is the retry number, $t_0$ the base delay, $t_{max}$ the cap, and $U(a,b)$ a uniform random draw ("full jitter").

```mermaid
flowchart TD
    A["Request failed or returned an error"] --> B{"HTTP status received?"}
    B -- "No: timeout or connection error" --> C{"Method idempotent or has Idempotency-Key?"}
    C -- "Yes" --> R["Retry with exponential backoff and full jitter"]
    C -- "No" --> Q["Query resource state before retrying"]
    B -- "4xx except 408 and 429" --> F["Do not retry: fix the request"]
    B -- "408, 429, 502, 503, 504" --> D{"Retry-After present?"}
    D -- "Yes" --> W["Wait for Retry-After, then retry"]
    D -- "No" --> R
    B -- "500" --> E["Retry a limited number of times if idempotent, then alert"]
    R --> M{"Attempts and deadline remaining?"}
    W --> M
    M -- "Yes" --> A2["Send request again"]
    M -- "No" --> S["Give up: buffer locally and raise an alarm"]
```

Additional resilience measures:

| Technique | Purpose |
| --- | --- |
| **Store-and-forward at the edge** | Buffer readings locally during WAN outages and upload in batches on recovery |
| **Deduplication keys** | Reading identity (`tag` + `timestamp`) lets the receiver discard repeats after retried uploads |
| **Circuit breaker** | Stop calling a failing dependency for a cooling-off period |
| **Bulkheads** | Separate connection pools/thread pools for critical and bulk traffic |
| **Backpressure** | Return `429`/`503` with `Retry-After` instead of accepting unbounded work |
| **Health endpoints** | `/health/live` (process up) and `/health/ready` (dependencies reachable) for orchestrators and load balancers |
| **Graceful degradation** | Serve the last-known value with `quality: Uncertain` and a stale timestamp rather than failing outright |

#### Rate Limiting

A **token bucket** with capacity $b$ and refill rate $r$ allows bursts up to $b$ and sustained rate $r$. Over any interval $\Delta t$, the number of admitted requests is bounded by

$$N(\Delta t) \le b + r\,\Delta t$$

Return `429 Too Many Requests` with `Retry-After`, and apply limits per client identity, not just per IP.

### Performance and Capacity

#### Bandwidth Model

$$B = \frac{n_{req}}{T}\,\left(S_{hdr} + S_{body}\right) \cdot 8$$

where $n_{req}$ is the number of requests per polling cycle of period $T$, $S_{hdr}$ the combined request and response header bytes, and $S_{body}$ the payload size.

A single reading like `{"tag":"TT-101","t":"2026-10-01T08:15:30.250Z","v":72.4,"q":"Good"}` is about 67 bytes.

**Example**

1,000 tags polled every 1 s, assuming about 700 bytes of HTTP headers per request/response pair [Inference: varies with cookies, tokens, and HTTP version]:

| Approach | Requests per second | Bytes per second | Approximate bit rate |
| --- | --- | --- | --- |
| One request per tag | 1,000 | $1000 \times (700+67) = 767{,}000$ | about 6.1 Mbit/s |
| One batch request | 1 | $700 + 1000 \times 67 = 67{,}700$ | about 0.54 Mbit/s |
| Batch plus gzip | 1 | often a fraction of the above [Inference: repetitive JSON compresses well] | lower still |

Batching removes per-request overhead. HTTP/2 header compression (HPACK) also reduces repeated header cost.

#### Concurrency Sizing

By Little's Law, the average number of requests in flight is

$$N = \lambda W$$

With an arrival rate $\lambda = 200$ requests per second and a mean service time $W = 40\ \text{ms}$, about $N = 200 \times 0.04 = 8$ requests are in service at once. Size worker pools and connection limits above that, with headroom for bursts.

#### Performance Techniques

| Technique | Effect |
| --- | --- |
| Connection reuse (keep-alive, HTTP/2 multiplexing) | Avoids repeated TCP and TLS handshakes |
| TLS session resumption | Cheaper reconnects on cellular or satellite links |
| HTTP/3 (QUIC) | Can help on lossy or mobile links [Inference: benefit depends on the network] |
| Response compression (`gzip`, `br`) | Major savings on JSON |
| `fields` projection and `return=minimal` | Smaller payloads |
| Conditional requests (`ETag`, `If-None-Match`) | Avoid re-sending unchanged data |
| Server-side aggregation | Return one averaged value per minute instead of 60 raw samples |
| Columnar/compact time-series payloads | Reduce per-sample overhead |
| Limit page sizes | Protect memory and latency |
| Avoid zero-RTT data for non-idempotent requests | TLS 1.3 early data is replayable |

### Security

REST endpoints in an industrial network extend the attack surface, so apply defense in depth.

#### Transport

- Require **TLS 1.2 or higher**, preferably TLS 1.3, for all traffic, including internal plant networks. Disable legacy protocol versions and weak ciphers.
- Use **mutual TLS (mTLS)** for machine-to-machine links where certificate lifecycle management is feasible.
- Automate certificate issuance and rotation; expired certificates are a common cause of industrial integration outages. Certificate validation needs correct device clocks.

#### Authentication and Authorization

| Mechanism | Use |
| --- | --- |
| **OAuth 2.0 client credentials** | Service-to-service access with short-lived bearer tokens (JWT or opaque) |
| **OAuth 2.0 / OpenID Connect authorization code** | Human users of web applications, federated with the corporate identity provider |
| **mTLS-bound tokens** (RFC 8705) | Tokens usable only with the holder's certificate |
| **API keys** | Legacy or simple integrations; treat as secrets, scope narrowly, rotate |
| **Basic authentication** | Avoid except behind TLS for legacy gear; poor credential hygiene |

Authorization should be **fine-grained and least-privilege**:

- Scopes such as `tags:read`, `history:read`, `setpoints:write`, `commands:execute`, `alarms:acknowledge`.
- Object-level checks (this client may read site A only). Broken object-level authorization is the top item in the OWASP API Security Top 10.
- Separate credentials and ideally separate endpoints or listeners for **read-only** and **write** operations. Default-deny writes.
- Server-side enforcement of per-tag writability and engineering limits.

#### Hardening Checklist

| Area | Practice |
| --- | --- |
| Network | Place the API behind a reverse proxy/API gateway in an industrial DMZ; allow-list source addresses; do not expose control-network hosts directly to the internet |
| Input validation | Validate against JSON Schema; cap body size, array length, and nesting depth; reject unknown content types |
| Output handling | Do not leak stack traces or internal IPs in error bodies |
| Rate limiting | Per client and per endpoint; stricter on write routes |
| Resource consumption | Timeouts, pagination limits, query cost limits on history endpoints |
| CORS | Only for browser clients; allow explicit origins, never wildcard with credentials |
| Secrets | Store in a secrets manager; never in URLs, logs, or source control |
| Logging and audit | Structured logs with request IDs; immutable audit trail for writes; avoid logging tokens and payload secrets |
| Webhooks | HMAC signatures, timestamp tolerance, callback URL validation |
| Inventory | Keep an accurate list of API versions and endpoints; retire unused ones (improper inventory management is an OWASP item) |
| Dependencies | Patch frameworks; scan for known vulnerabilities |
| Segmentation | Follow zone-and-conduit thinking from IEC 62443; one-way gateways (data diodes) where data must only flow out of a zone |

The IEC 62443-3-3 foundational requirements (identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, resource availability) map naturally onto API controls: tokens and mTLS, scopes and RBAC, input validation and signatures, TLS, network zoning, audit and alerting, and rate limiting with redundancy.

**Key Points**

- Never expose an unauthenticated write endpoint.
- Keep the control system's own protections (limits, interlocks, key switches) as the final authority. An API must not be the only line of defense.
- Security controls add CPU and latency cost; measure on the target gateway hardware.

### Error Handling

Use a consistent machine-readable error format. **Problem Details (RFC 9457)** defines the `application/problem+json` media type with `type`, `title`, `status`, `detail`, and `instance`, plus extension members.

**Example**

```json
{
  "type": "https://api.plant.example/problems/setpoint-out-of-range",
  "title": "Setpoint out of range",
  "status": 422,
  "detail": "Requested 120.0 Cel; allowed range is 40.0 to 95.0 Cel.",
  "instance": "/api/v1/setpoints/SP-101",
  "min": 40.0,
  "max": 95.0,
  "requestId": "req-8a1c"
}
```

| Condition | Suggested response |
| --- | --- |
| Malformed JSON | 400 |
| Unknown tag/asset | 404 |
| Write to read-only tag | 405 or 403 (document which) |
| Value outside engineering limits | 422 |
| Stale `If-Match` | 412 |
| Command invalid for machine state | 409 |
| Device/PLC unreachable | 503 or 504, with cached data optionally served as `Uncertain` on reads |
| Client exceeded limits | 429 with `Retry-After` |
| Partial batch success | 200 with per-item status in the body, or 207-style semantics documented in the contract |

For batch endpoints, return per-item results so one bad tag does not fail the whole call.

### Versioning and Evolution

Plants run for decades and integrations are rarely updated in lockstep. Plan for long-lived compatibility.

| Practice | Detail |
| --- | --- |
| **Major version in the path** | `/api/v1`, `/api/v2`; run versions side by side |
| **Additive changes are non-breaking** | New optional members and endpoints do not bump the major version |
| **Tolerant reader** | Consumers ignore unknown members; producers never change the meaning or type of existing members |
| **Breaking changes** | Removing/renaming fields, changing types or units, tightening validation |
| **Deprecation signaling** | `Sunset` header (RFC 8594) and a documented timeline; a `Deprecation` header exists as a newer standard, verify its status for your tooling |
| **Contract as source of truth** | Maintain the OpenAPI document in version control; diff it in CI to catch accidental breaking changes |
| **Strict input, tolerant output** | Requests are validated strictly; clients should still ignore extra response fields |
| **Unit and enumeration stability** | Adding a new enumeration value can break strict consumers; document extensibility |

### Practical Examples

#### Example: curl Requests

```bash
# Read a tag value
curl -sS -i https://gw.plant.example/api/v1/tags/TT-101/value \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/json"

# Conditional re-read (304 if unchanged)
curl -sS -i https://gw.plant.example/api/v1/tags/TT-101/value \
  -H "Authorization: Bearer $TOKEN" \
  -H 'If-None-Match: "9f2c1a7b3d4e5f60"'

# Batch read
curl -sS https://gw.plant.example/api/v1/tags/values:read \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"tags":["TT-101","PT-302","FT-301"]}'

# Write a setpoint with optimistic concurrency
curl -sS -i -X PUT https://gw.plant.example/api/v1/setpoints/SP-101 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -H 'If-Match: "1"' \
  -d '{"value": 72.0}'
```

**Output**



```
HTTP/1.1 200 OK
Content-Type: application/json
ETag: "9f2c1a7b3d4e5f60"
Cache-Control: no-cache

{"tag":"TT-101","value":72.4,"unit":"Cel","quality":"Good","timestamp":"2026-10-01T08:15:30.250Z"}
```



```
HTTP/1.1 304 Not Modified
ETag: "9f2c1a7b3d4e5f60"
```



```
HTTP/1.1 412 Precondition Failed
Content-Type: application/problem+json

{"type":"about:blank","title":"Precondition failed","status":412,"detail":"Setpoint changed since it was read","currentEtag":"\"2\""}
```

#### Example: Partial Updates with Merge Patch and JSON Patch

Merge Patch changes only the members sent; `null` removes a member.

```bash
curl -sS -X PATCH https://gw.plant.example/api/v1/alarm-config/TT-101 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/merge-patch+json" \
  -H 'If-Match: "5"' \
  -d '{"high": 85.0, "deadband": null}'
```

JSON Patch is an ordered operation list. A `test` operation gives a built-in precondition:

```json
[
  { "op": "test",    "path": "/high", "value": 80.0 },
  { "op": "replace", "path": "/high", "value": 85.0 }
]
```

Send it with `Content-Type: application/json-patch+json`. If the test fails, the patch is not applied.

#### Example: OpenAPI 3.1 Description

```yaml
openapi: 3.1.0
info:
  title: Plant Data API
  version: 1.0.0
servers:
  - url: https://gw.plant.example/api/v1
security:
  - oauth2: [tags:read]
paths:
  /tags/{tagId}/history:
    get:
      operationId: getTagHistory
      summary: Read historical values for one tag
      parameters:
        - name: tagId
          in: path
          required: true
          schema: { type: string, pattern: "^[A-Za-z0-9_.-]{1,64}$" }
        - name: from
          in: query
          required: true
          schema: { type: string, format: date-time }
        - name: to
          in: query
          required: true
          schema: { type: string, format: date-time }
        - name: aggregate
          in: query
          schema: { type: string, enum: [raw, avg, min, max, last], default: raw }
        - name: interval
          in: query
          description: ISO 8601 duration, required when aggregate is not raw
          schema: { type: string, examples: [PT1M] }
        - name: limit
          in: query
          schema: { type: integer, minimum: 1, maximum: 5000, default: 1000 }
        - name: cursor
          in: query
          schema: { type: string }
      responses:
        "200":
          description: One page of samples
          content:
            application/json:
              schema:
                $ref: "#/components/schemas/HistoryPage"
        "404":
          description: Unknown tag
          content:
            application/problem+json:
              schema:
                $ref: "#/components/schemas/Problem"
        "429":
          description: Rate limit exceeded
          headers:
            Retry-After:
              schema: { type: integer }
          content:
            application/problem+json:
              schema:
                $ref: "#/components/schemas/Problem"
components:
  securitySchemes:
    oauth2:
      type: oauth2
      flows:
        clientCredentials:
          tokenUrl: https://auth.plant.example/oauth2/token
          scopes:
            tags:read: Read tag values and history
            setpoints:write: Write setpoints
  schemas:
    Sample:
      type: object
      required: [timestamp, value, quality]
      properties:
        timestamp: { type: string, format: date-time }
        value: { type: [number, "null"] }
        quality: { type: string, enum: [Good, Uncertain, Bad] }
    HistoryPage:
      type: object
      required: [items]
      properties:
        items:
          type: array
          items: { $ref: "#/components/schemas/Sample" }
        next: { type: string, format: uri }
    Problem:
      type: object
      required: [title, status]
      properties:
        type: { type: string }
        title: { type: string }
        status: { type: integer }
        detail: { type: string }
        instance: { type: string }
```

From this single document, tooling can generate documentation, client SDKs, server stubs, mock servers, and request/response validators.

#### Example: JSON Schema for a Reading

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://schemas.plant.example/reading.json",
  "title": "Reading",
  "type": "object",
  "required": ["tag", "timestamp", "quality", "value"],
  "additionalProperties": false,
  "properties": {
    "tag": { "type": "string", "pattern": "^[A-Za-z0-9_.-]{1,64}$" },
    "timestamp": { "type": "string", "format": "date-time" },
    "value": { "type": ["number", "string", "boolean", "null"] },
    "unit": { "type": "string", "maxLength": 16 },
    "quality": { "enum": ["Good", "Uncertain", "Bad"] },
    "reason": { "type": "string" }
  },
  "if": { "properties": { "quality": { "const": "Good" } } },
  "then": { "properties": { "value": { "not": { "type": "null" } } } }
}
```

In JSON Schema 2020-12 the `format` keyword is an annotation by default, so enable format assertion in your validator if you need `date-time` enforced. `additionalProperties: false` suits strict request validation; consumers of responses should still ignore unknown members.

#### Example: Python Server (FastAPI)

The server simulates a gateway's last-known-value cache, conditional GET, batch reads, and a guarded setpoint write. API names follow FastAPI with Pydantic v2 and may change between releases. TLS, authentication, authorization, and audit are omitted for brevity and must be added in production.

```python
# app.py  (run: uvicorn app:app --port 8080)
from datetime import datetime, timezone
from typing import Annotated
import hashlib
import json

from fastapi import FastAPI, Header
from fastapi.responses import JSONResponse, Response
from pydantic import BaseModel, Field

app = FastAPI(title="Plant Tag API", version="1.0.0")


def now_iso() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")


# Simulated last-known-value cache, normally refreshed by a southbound scanner
TAGS = {
    "TT-101": {"value": 72.4, "unit": "Cel", "quality": "Good", "timestamp": now_iso()},
    "PT-302": {"value": 412.0, "unit": "kPa", "quality": "Good", "timestamp": now_iso()},
}
SETPOINTS = {
    "SP-101": {"value": 70.0, "unit": "Cel", "min": 40.0, "max": 95.0, "rev": 1, "timestamp": now_iso()},
}


def problem(status: int, title: str, detail: str, **extra) -> JSONResponse:
    body = {"type": "about:blank", "title": title, "status": status, "detail": detail, **extra}
    return JSONResponse(body, status_code=status, media_type="application/problem+json")


def etag_of(obj: dict) -> str:
    digest = hashlib.sha256(json.dumps(obj, sort_keys=True).encode()).hexdigest()[:16]
    return f'"{digest}"'


@app.get("/api/v1/tags/{tag}/value")
def read_tag(tag: str, if_none_match: Annotated[str | None, Header()] = None):
    rec = TAGS.get(tag)
    if rec is None:
        return problem(404, "Tag not found", f"No tag named {tag}")
    body = {"tag": tag, **rec}
    etag = etag_of(body)
    if if_none_match == etag:
        return Response(status_code=304, headers={"ETag": etag})
    return JSONResponse(body, headers={"ETag": etag, "Cache-Control": "no-cache"})


class BatchRead(BaseModel):
    tags: list[str] = Field(min_length=1, max_length=500)


@app.post("/api/v1/tags/values:read")
def read_batch(req: BatchRead):
    values = [{"tag": t, **TAGS[t]} for t in req.tags if t in TAGS]
    missing = [t for t in req.tags if t not in TAGS]
    return {"values": values, "missing": missing}


class SetpointWrite(BaseModel):
    value: float = Field(allow_inf_nan=False)


@app.get("/api/v1/setpoints/{tag}")
def read_setpoint(tag: str):
    sp = SETPOINTS.get(tag)
    if sp is None:
        return problem(404, "Setpoint not found", f"No setpoint named {tag}")
    return JSONResponse({"tag": tag, **sp}, headers={"ETag": f'"{sp["rev"]}"'})


@app.put("/api/v1/setpoints/{tag}")
def write_setpoint(tag: str, body: SetpointWrite,
                   if_match: Annotated[str | None, Header()] = None):
    sp = SETPOINTS.get(tag)
    if sp is None:
        return problem(404, "Setpoint not found", f"No setpoint named {tag}")
    if if_match is None:
        return problem(428, "Precondition required",
                       "Send If-Match with the ETag from the last read")
    if if_match != f'"{sp["rev"]}"':
        return problem(412, "Precondition failed", "Setpoint changed since it was read",
                       currentEtag=f'"{sp["rev"]}"')
    if not (sp["min"] <= body.value <= sp["max"]):
        return problem(422, "Setpoint out of range",
                       f"Allowed range is {sp['min']} to {sp['max']} {sp['unit']}",
                       min=sp["min"], max=sp["max"])
    sp.update(value=body.value, rev=sp["rev"] + 1, timestamp=now_iso())
    # A real service would also: authorize, write an audit record, and forward
    # the change to the control system through a validated path.
    return JSONResponse({"tag": tag, **sp}, headers={"ETag": f'"{sp["rev"]}"'})
```

A live stream for dashboards can be added with Server-Sent Events:

```python
import asyncio
from fastapi.responses import StreamingResponse


async def event_stream(tag: str):
    event_id = 0
    while True:
        event_id += 1
        payload = {"tag": tag, **TAGS.get(tag, {})}
        yield f"id: {event_id}\nevent: reading\ndata: {json.dumps(payload)}\n\n"
        await asyncio.sleep(1)


@app.get("/api/v1/tags/{tag}/stream")
async def stream_tag(tag: str):
    return StreamingResponse(event_stream(tag), media_type="text/event-stream",
                             headers={"Cache-Control": "no-cache"})
```

A production stream would emit only on change, honor the `Last-Event-ID` request header to resume, and stop when the client disconnects.

#### Example: Python Client with Retries, Batching, and Pagination

```python
import requests
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry

BASE = "https://gw.plant.example/api/v1"
TIMEOUT = (3.05, 10)          # (connect, read) seconds; requests has no default timeout


def make_session(token: str) -> requests.Session:
    retry = Retry(
        total=4,
        backoff_factor=0.5,                         # exponential backoff between attempts
        status_forcelist=(429, 502, 503, 504),
        allowed_methods=frozenset({"GET", "HEAD", "PUT", "DELETE", "OPTIONS"}),  # POST excluded
        respect_retry_after_header=True,
    )
    s = requests.Session()
    s.mount("https://", HTTPAdapter(max_retries=retry, pool_maxsize=10))
    s.headers.update({"Authorization": f"Bearer {token}", "Accept": "application/json"})
    return s


def read_batch(s: requests.Session, tags: list[str]) -> list[dict]:
    r = s.post(f"{BASE}/tags/values:read", json={"tags": tags}, timeout=TIMEOUT)
    r.raise_for_status()
    return r.json()["values"]


def iter_history(s: requests.Session, tag: str, start: str, end: str, page_size: int = 1000):
    url = f"{BASE}/tags/{tag}/history"
    params = {"from": start, "to": end, "limit": page_size}
    while url:
        r = s.get(url, params=params, timeout=TIMEOUT)
        r.raise_for_status()
        body = r.json()
        yield from body["items"]
        url = body.get("next")      # absolute URL that already carries the cursor
        params = None


def write_setpoint(s: requests.Session, tag: str, value: float) -> dict:
    r = s.get(f"{BASE}/setpoints/{tag}", timeout=TIMEOUT)
    r.raise_for_status()
    etag = r.headers["ETag"]
    w = s.put(f"{BASE}/setpoints/{tag}", json={"value": value},
              headers={"If-Match": etag}, timeout=TIMEOUT)
    if w.status_code == 412:
        raise RuntimeError("Setpoint changed by another client; re-read and decide again")
    w.raise_for_status()
    return w.json()
```

`POST` is deliberately excluded from automatic retries. A retried `POST` needs an `Idempotency-Key` or a status query first. Retry parameter names and behavior vary by urllib3 version.

#### Example: Verifying a Webhook Signature

```python
import hashlib
import hmac
import time


def verify_webhook(secret: bytes, body: bytes, signature_hex: str,
                   timestamp: str, tolerance_s: int = 300) -> bool:
    """Reject forged or replayed callbacks. Header names are an API design choice."""
    try:
        ts = int(timestamp)
    except ValueError:
        return False
    if abs(time.time() - ts) > tolerance_s:
        return False                                   # too old or from the future
    signed = timestamp.encode() + b"." + body
    expected = hmac.new(secret, signed, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, signature_hex)   # constant-time comparison
```

The receiver should also store processed event IDs to discard duplicates.

### Industrial Standards and Products Using REST/JSON

| Domain | REST/JSON relevance |
| --- | --- |
| **Asset Administration Shell (IDTA)** | The AAS API specification defines REST interfaces with JSON serialization for shells, submodels, and submodel elements; path identifiers are Base64url-encoded. Verify the current API part and version. |
| **W3C Web of Things Thing Description** | A JSON-LD document describes a device's properties, actions, and events, with protocol "forms" (including HTTP bindings) telling clients how to interact. |
| **MTConnect** | Machine-tool data published over HTTP endpoints such as `/probe`, `/current`, and `/sample`. XML is the classic representation; newer agents can also provide JSON [verify per agent version]. |
| **OPC UA** | The OPC UA specification defines a JSON data encoding (used notably for publish-subscribe messages) and an HTTPS transport mapping; most deployments still use the binary TCP mapping, and many vendors add their own REST gateways. |
| **Historian and SCADA platforms** | Commercial historians and SCADA suites commonly expose REST/JSON endpoints (for example, web APIs for tag reads, history, and alarms). Endpoints and semantics are vendor-specific, so consult product documentation. |
| **Cloud IoT platforms** | Platforms typically offer REST management APIs and HTTPS device endpoints, while MQTT is usually preferred for device telemetry [verify current limits per service]. |
| **Edge and integration tools** | Low-code flow tools and protocol gateways commonly include HTTP request/response nodes or built-in REST servers for tag access. |
| **MES/ERP integration** | Work orders, material movements, and quality results are increasingly exchanged as REST/JSON, alongside legacy XML-based ISA-95 message schemas and SOAP services. |

A vendor's "REST API" does not guarantee a consistent model across vendors. Expect to write mapping layers for naming, units, quality, and timestamp conventions.

### Comparison with Other Protocols

Short refreshers: **MQTT** is a broker-based publish-subscribe protocol over TCP. **OPC UA** is an industrial client/server and publish-subscribe framework with a typed information model. **gRPC** is a binary RPC framework over HTTP/2 using Protocol Buffers. **GraphQL** is a query language that lets clients select the exact fields they need from a single endpoint.

| Aspect | REST/JSON | MQTT | OPC UA (client/server) | gRPC | GraphQL |
| --- | --- | --- | --- | --- | --- |
| Interaction model | Request/response (plus webhooks, SSE) | Publish-subscribe via broker | Client/server with subscriptions | RPC with streaming | Query/mutation, subscriptions optional |
| Payload | Text JSON | Opaque bytes (often JSON) | Binary typed data (JSON encoding also defined) | Protobuf binary | JSON |
| Data model | Defined by your API | Topic tree, convention-based | Rich built-in information model | Defined by `.proto` | Schema with types |
| Discovery | OpenAPI, links | Topic conventions | Built-in browse services | Reflection, `.proto` | Introspection |
| Browser/IT tooling | Excellent | Good (WebSocket) | Limited | Limited (gRPC-Web) | Excellent |
| Streaming telemetry | Weak | Strong | Good | Strong | Limited |
| Real-time determinism | No | No | Not hard real-time over TCP | No | No |
| Typical role | Queries, config, commands, business integration | Telemetry distribution to cloud/enterprise | Plant-floor semantic interoperability | Internal microservices | Flexible dashboards |

```mermaid
flowchart TD
    S["Integration requirement"] --> Q1{"Continuous high-rate telemetry or events?"}
    Q1 -- "Yes" --> P["Use publish-subscribe: MQTT, OPC UA PubSub, or a streaming platform"]
    Q1 -- "No" --> Q2{"Query, configuration, command, or bulk transfer?"}
    Q2 -- "Yes" --> Q3{"Hard real-time or safety function?"}
    Q3 -- "Yes" --> X["Use deterministic industrial Ethernet or fieldbus, not REST"]
    Q3 -- "No" --> R["Use REST over HTTPS with JSON"]
    Q2 -- "No" --> Q4{"Typed information model and subscriptions required?"}
    Q4 -- "Yes" --> O["Consider OPC UA client/server"]
    Q4 -- "No" --> R
```

Common hybrids: a gateway that subscribes to OPC UA or Modbus, publishes telemetry to an MQTT broker, and offers REST for history, configuration, and commands.

### Testing and Observability

| Activity | Practice |
| --- | --- |
| **Contract testing** | Validate requests/responses against the OpenAPI/JSON Schema in CI; run consumer-driven contract tests before releasing changes |
| **Property-based/fuzz testing** | Generate inputs from the schema to find crashes and validation gaps |
| **Mock servers** | Run a mock from the OpenAPI document so client teams can develop before the gateway exists |
| **Load testing** | Model realistic client mixes (dashboards, batch jobs, bursts after an outage); test on gateway-class hardware |
| **Failure injection** | Simulate device timeouts, expired tokens, 429/503 responses, slow networks, partial batches |
| **Security testing** | Authorization tests per role and object; token expiry and scope tests; dependency scanning |
| **Tracing** | Propagate `traceparent` through gateway, service, and southbound adapter |
| **Metrics** | Request rate, error rate, and duration (RED) per endpoint; cache hit ratio; southbound scan latency; command success/expiry counts |
| **Logging** | Structured logs with request ID, client ID, route, status, latency; immutable audit trail for writes |
| **Synthetic checks** | Periodic known-tag reads to verify end-to-end freshness (alarm if the source timestamp stops advancing) |

### Troubleshooting

| Symptom | Likely causes |
| --- | --- |
| 401 on every call | Expired/invalid token; clock skew invalidating the JWT; wrong audience or issuer |
| 403 on writes only | Missing write scope; role not authorized for that site/object |
| TLS handshake failure | Expired or untrusted certificate; wrong hostname; clock error on the device; unsupported TLS version or cipher |
| Random 502/504 | Gateway cannot reach southbound devices; upstream timeout shorter than device response time |
| Values look frozen | Serving a stale cache (scanner stopped); ignoring `timestamp` and `quality`; client-side caching of a live value |
| Numbers slightly wrong (72.4000015) | float32 widened to double; round or format to meaningful precision |
| Large integers altered in JavaScript clients | Values above $2^{53}$ sent as JSON numbers; send as strings |
| Missing `NaN` values or parse errors | Non-finite floats emitted as bare `NaN`; use `null` with `Bad` quality |
| Timestamps offset by hours | Local time without offset; daylight-saving changes; wrong zone assumption |
| Duplicate commands executed | Retried `POST` without idempotency key; lost 202 response |
| Overwritten operator changes | Missing `If-Match`; last-write-wins behavior |
| History queries slow or timing out | Unbounded time range, no pagination, no server-side aggregation |
| Browser client blocked | Missing or overly strict CORS configuration; mixed-content (HTTP call from an HTTPS page) |
| 429 storms after an outage | Clients retrying in lockstep; add jitter and honor `Retry-After` |
| Clients break after an upgrade | Removed/renamed members, changed units or enumerations, stricter validation |

### Design Best Practices

1. Put a gateway between clients and devices; serve reads from a last-known-value cache and never let API load drive device polling.
2. Always include source timestamp, unit, and quality with every value; represent bad data as `null` plus `Bad`, not as fake numbers.
3. Use RFC 3339 UTC timestamps, and encode 64-bit integers and nanosecond times as strings.
4. Choose stable, opaque identifiers for assets and tags, and keep URIs shallow.
5. Provide batch endpoints and cursor pagination, and cap page and batch sizes.
6. Use `ETag` with `If-Match` for every mutable resource to prevent lost updates.
7. Model commands as asynchronous resources with idempotency keys, expiry, state, and audit. Enforce interlocks and limits in the control layer.
8. Publish an OpenAPI 3.1 contract and JSON Schemas, validate against them in CI, and diff for breaking changes.
9. Return RFC 9457 problem details with stable `type` URIs, and document every status code per endpoint.
10. Require TLS everywhere, use OAuth 2.0 scopes (and mTLS where feasible), separate read and write privileges, and place the API behind an industrial DMZ gateway.
11. Set explicit timeouts, retry with exponential backoff and jitter, honor `Retry-After`, and buffer at the edge during outages.
12. Use push mechanisms (SSE, webhooks, or a pub-sub protocol) instead of aggressive polling for changing data.
13. Version in the path, evolve additively, and deprecate with long, announced timelines.
14. Instrument with request IDs, distributed tracing, metrics, and immutable audit logs, and monitor data freshness end to end.
15. Test failure paths: device outage, token expiry, clock skew, retried writes, concurrent edits, oversized or malicious payloads.

**Conclusion**

REST and JSON provide a widely understood, tool-rich way to connect industrial data and operations to enterprise, cloud, and web applications. They work best at the IT/OT boundary for queries, configuration, business transactions, and carefully controlled commands, while fieldbus, industrial Ethernet, OPC UA, and publish-subscribe protocols handle deterministic control and high-rate streaming underneath. Industrial-grade APIs go beyond simple endpoints. They model values with timestamps, units, and quality, enforce optimistic concurrency and idempotent command handling, isolate devices behind caching gateways, and apply layered security and audit. A disciplined contract, consistent error handling, resilient client behavior, and long-term versioning keep these integrations dependable over the multi-decade life of industrial plants.

**Related Topics**

- OpenAPI 3.1 and JSON Schema authoring for industrial APIs
- OAuth 2.0, OpenID Connect, and mTLS for machine-to-machine access
- API gateway configuration and industrial DMZ architecture (IEC 62443 zones and conduits)
- Asset Administration Shell API and digital-twin data models
- W3C Web of Things Thing Descriptions and protocol bindings
- Server-Sent Events, WebSockets, and webhook delivery guarantees
- OPC UA JSON encoding, HTTPS transport, and REST gateways
- MQTT and Sparkplug for telemetry alongside REST configuration APIs
- Time-series query design: aggregation, downsampling, and historian APIs
- SenML, CBOR, and compact payload encodings for constrained links
- ISA-95 and B2MML data exchange between MES and ERP
- API observability: tracing, metrics, and audit trails
- Edge buffering, store-and-forward, and offline-first gateway design