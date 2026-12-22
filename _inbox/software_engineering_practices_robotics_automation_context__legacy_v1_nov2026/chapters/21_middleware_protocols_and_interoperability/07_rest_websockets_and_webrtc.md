## REST, WebSockets, and WebRTC


### Overview and Scope

Robotic and automation systems exchange several distinct kinds of data: configuration and inventory records, mission commands, high-rate telemetry, event notifications, and live video or teleoperation control. No single network protocol serves all of these well. Three web-native technologies cover most of the space:

- **REST** (Representational State Transfer): a resource-oriented architectural style, normally implemented over HTTP request/response. It suits the control plane: CRUD, configuration, mission dispatch, audit and history.
- **WebSockets** (RFC 6455): a persistent, full-duplex, message-oriented channel established by upgrading an HTTP connection and running over TCP. It suits ordered, low-overhead streaming of telemetry and events.
- **WebRTC** (Web Real-Time Communication): a suite of standards for peer-to-peer, UDP-based, congestion-controlled media and data transport with built-in NAT traversal and mandatory encryption. It suits live video and latency-critical control.

**Key Points**

- REST is stateless and cache-friendly, and works with commodity infrastructure (load balancers, CDNs, API gateways), but it is poorly suited to continuous streams.
- WebSockets remove per-message HTTP overhead and enable server push, but they inherit TCP head-of-line blocking, so a lost packet delays all later messages on the connection.
- WebRTC offers the lowest media latency and supports unreliable or unordered delivery, but it needs a signaling channel, STUN/TURN infrastructure, and more operational complexity.
- Production robotics systems usually combine all three in a control-plane/data-plane split.
- None of these protocols provides functional-safety guarantees. Emergency stop and safety interlocks must live in the robot's local, safety-rated control layer.

### Architecture Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Helvetica, Arial, sans-serif">
<title>Hybrid Robot Connectivity Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Hybrid Robot Connectivity Architecture (svg_diagram)</text>
<rect x="20" y="50" width="200" height="310" rx="8" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="120" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#14365e">Robot (Onboard Computer)</text>
<rect x="30" y="100" width="180" height="50" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="120" y="130" text-anchor="middle" font-size="12" fill="#111111">REST client (HTTPS)</text>
<rect x="30" y="165" width="180" height="50" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="120" y="195" text-anchor="middle" font-size="12" fill="#111111">WebSocket client (wss)</text>
<rect x="30" y="230" width="180" height="50" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="120" y="260" text-anchor="middle" font-size="12" fill="#111111">WebRTC peer + camera</text>
<rect x="30" y="295" width="180" height="50" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="120" y="325" text-anchor="middle" font-size="12" fill="#111111">Control loop + watchdog</text>
<rect x="310" y="50" width="180" height="310" rx="8" fill="#eaf6ea" stroke="#2f7d32" stroke-width="2" />
<text x="400" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b4d1e">Cloud / Edge Gateway</text>
<rect x="320" y="100" width="160" height="50" rx="5" fill="#ffffff" stroke="#2f7d32" />
<text x="400" y="130" text-anchor="middle" font-size="12" fill="#111111">REST API</text>
<rect x="320" y="165" width="160" height="50" rx="5" fill="#ffffff" stroke="#2f7d32" />
<text x="400" y="195" text-anchor="middle" font-size="12" fill="#111111">WebSocket hub</text>
<rect x="320" y="230" width="160" height="50" rx="5" fill="#ffffff" stroke="#2f7d32" />
<text x="400" y="260" text-anchor="middle" font-size="12" fill="#111111">Signaling + STUN/TURN</text>
<rect x="320" y="295" width="160" height="50" rx="5" fill="#ffffff" stroke="#2f7d32" />
<text x="400" y="325" text-anchor="middle" font-size="12" fill="#111111">Fleet DB / pub-sub</text>
<rect x="580" y="50" width="200" height="310" rx="8" fill="#fdf1e0" stroke="#b36b00" stroke-width="2" />
<text x="680" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#6b4000">Operator Web UI</text>
<rect x="590" y="100" width="180" height="50" rx="5" fill="#ffffff" stroke="#b36b00" />
<text x="680" y="130" text-anchor="middle" font-size="12" fill="#111111">Dashboard (fetch)</text>
<rect x="590" y="165" width="180" height="50" rx="5" fill="#ffffff" stroke="#b36b00" />
<text x="680" y="195" text-anchor="middle" font-size="12" fill="#111111">Live telemetry (WebSocket)</text>
<rect x="590" y="230" width="180" height="50" rx="5" fill="#ffffff" stroke="#b36b00" />
<text x="680" y="260" text-anchor="middle" font-size="12" fill="#111111">Teleop (RTCPeerConnection)</text>
<rect x="590" y="295" width="180" height="50" rx="5" fill="#ffffff" stroke="#b36b00" />
<text x="680" y="325" text-anchor="middle" font-size="12" fill="#111111">Gamepad / keyboard input</text>
<line x1="210" y1="125" x2="320" y2="125" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="265" y="118" text-anchor="middle" font-size="10" fill="#333333">request/response</text>
<line x1="210" y1="190" x2="320" y2="190" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="265" y="183" text-anchor="middle" font-size="10" fill="#333333">stream</text>
<line x1="210" y1="255" x2="320" y2="255" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="265" y="248" text-anchor="middle" font-size="10" fill="#333333">SDP + ICE</text>
<line x1="480" y1="125" x2="590" y2="125" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="535" y="118" text-anchor="middle" font-size="10" fill="#333333">request/response</text>
<line x1="480" y1="190" x2="590" y2="190" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="535" y="183" text-anchor="middle" font-size="10" fill="#333333">push</text>
<line x1="480" y1="255" x2="590" y2="255" stroke="#333333" stroke-width="1.5" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="535" y="248" text-anchor="middle" font-size="10" fill="#333333">SDP + ICE</text>
<path d="M120,360 L120,400 L680,400 L680,362" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" marker-start="url(#arrS)" marker-end="url(#arrE)" />
<text x="400" y="420" text-anchor="middle" font-size="11" fill="#c0392b">Media path: SRTP video + SCTP data channel (direct P2P, or TURN relay fallback)</text>
</svg>

**Protocol at a glance**

| Attribute | REST | WebSocket | WebRTC |
| --- | --- | --- | --- |
| Governing specs | HTTP semantics (RFC 9110), Fielding's REST constraints | RFC 6455 (plus RFC 7692 compression) | W3C WebRTC API, IETF RTCWEB suite (ICE, DTLS, SRTP, SCTP) |
| Transport | TCP (HTTP/1.1, HTTP/2) or QUIC (HTTP/3) | TCP (typically over TLS) | UDP (with TCP/TLS relay fallback via TURN) |
| Interaction model | Client-initiated request/response | Persistent, full-duplex messages | Persistent peer connection with media tracks and data channels |
| Delivery semantics | Reliable, per request | Reliable and ordered | Media: lossy, congestion-controlled. Data channel: configurable |
| NAT traversal | Not needed (client connects out to a server) | Not needed (client connects out) | Built in (ICE, STUN, TURN) |
| Encryption | TLS | TLS (`wss://`) | Mandatory (DTLS-SRTP, DTLS-SCTP) |
| Natural robotics use | Config, inventory, mission dispatch, history | Telemetry, events, ROS bridging | Live video, low-latency teleoperation |

### Transport Refresher

**TCP** provides a reliable, ordered byte stream. Lost segments are retransmitted, and later data is held back until the gap is filled (head-of-line blocking). **UDP** provides unreliable, unordered datagrams with no built-in congestion control, so higher layers must supply it. **QUIC** (the transport under HTTP/3) is UDP-based, multiplexes independent streams, and avoids cross-stream head-of-line blocking.

The **bandwidth-delay product** estimates how much data must be in flight to fill a link:

$$BDP = B \times RTT$$

For $B = 10\ \text{Mbps}$ and $RTT = 80\ \text{ms}$, $BDP = 10^7 \times 0.08 = 8 \times 10^5$ bits, or about 100 kB. A sender with a smaller window or buffer will not saturate that link.

In a teleoperation loop, added one-way delay $T_d$ contributes phase lag at the loop's crossover frequency $\omega_c$:

$$\Delta\phi = -\omega_c T_d$$

This reduces phase margin and can destabilize closed-loop control. It is why latency, and not just bandwidth, drives protocol choice for remote control.

---

### REST

#### Architectural Constraints

Roy Fielding's dissertation (2000) defines REST as an architectural style with these constraints:

1. **Client-server**: separation of UI concerns from data storage concerns.
2. **Stateless**: each request carries all context needed to process it, and the server keeps no per-client session state between requests.
3. **Cacheable**: responses declare whether they may be cached.
4. **Uniform interface**: resource identification by URI, manipulation through representations, self-descriptive messages, and hypermedia as the engine of application state (HATEOAS).
5. **Layered system**: proxies, gateways, and load balancers can be inserted transparently.
6. **Code on demand** (optional).

In practice, "REST APIs" are usually JSON-over-HTTP APIs that follow the first five constraints loosely and skip HATEOAS.

**Richardson Maturity Model**

| Level | Description |
| --- | --- |
| 0 | One endpoint, HTTP used purely as a tunnel (RPC style) |
| 1 | Individual resources with their own URIs |
| 2 | Correct use of HTTP verbs and status codes |
| 3 | Hypermedia controls (links describe available transitions) |

Most production APIs target level 2.

#### Resource Modeling for Robot Fleets

Model nouns as resources and use HTTP methods as the verbs:

```text
GET    /v1/robots                      list robots (filter, paginate)
GET    /v1/robots/{robotId}            read one robot
PATCH  /v1/robots/{robotId}            partial update of configuration
POST   /v1/missions                    create a mission (asynchronous)
GET    /v1/missions/{missionId}        read mission status
POST   /v1/missions/{missionId}/cancel action sub-resource (state transition)
GET    /v1/robots/{robotId}/telemetry?from=...&to=...   historical queries
```

Guidelines:

- Use plural nouns and stable identifiers (UUIDs or opaque IDs), and keep URIs free of verbs. Use action sub-resources such as `/cancel` only when a state transition does not map cleanly to CRUD.
- Treat commands that take time (navigate, dock, calibrate) as resources that are created and then polled or subscribed to, rather than as blocking calls.
- Keep resource representations stable and versioned (`/v1/...` or a media-type version).

#### HTTP Semantics

| Method | Safe | Idempotent | Typical use |
| --- | --- | --- | --- |
| GET | Yes | Yes | Read a resource or collection |
| HEAD | Yes | Yes | Read headers only |
| OPTIONS | Yes | Yes | Capability discovery, CORS preflight |
| PUT | No | Yes | Replace a resource |
| DELETE | No | Yes | Remove a resource |
| PATCH | No | Not guaranteed | Partial modification |
| POST | No | No | Create, or trigger processing |

*Safe* means the request should not change server state. *Idempotent* means repeating the identical request has the same intended effect as sending it once. Idempotency determines whether a client may blindly retry after a timeout.

**Common status codes**

| Code | Meaning | Robotics example |
| --- | --- | --- |
| 200 OK | Success with body | Robot state returned |
| 201 Created | Resource created, `Location` header set | New waypoint set stored |
| 202 Accepted | Work accepted but not finished | Mission queued |
| 204 No Content | Success, no body | Config applied |
| 304 Not Modified | Conditional GET matched | Map metadata unchanged |
| 400 / 422 | Malformed / semantically invalid input | Waypoint outside map bounds |
| 401 / 403 | Unauthenticated / unauthorized | Operator lacks dispatch role |
| 404 | Not found | Unknown robot ID |
| 409 | Conflict with current state | Robot is in a fault state |
| 412 / 428 | Precondition failed / required | Stale `If-Match` ETag |
| 429 | Rate limited (`Retry-After`) | Client polling too fast |
| 503 | Unavailable (`Retry-After`) | Gateway restarting |

#### Long-Running Operations

A robot action may take minutes, which exceeds any sensible HTTP request timeout. The standard pattern:

1. `POST /v1/missions` returns `202 Accepted` with a `Location` header pointing to the new mission resource.
2. The client polls `GET /v1/missions/{id}`, honoring `Retry-After`, or subscribes to a WebSocket or SSE event stream.
3. The mission resource exposes a status field (`queued`, `running`, `succeeded`, `failed`, `canceled`) and result or error details.

#### Concurrency Control

Optimistic concurrency uses entity tags. The server returns an `ETag` on reads. The client sends `If-Match: <etag>` on updates. If the resource changed in the meantime, the server returns `412 Precondition Failed`, which prevents lost updates, for example two operators editing the same robot configuration.

#### Idempotency Keys

POST is not idempotent, so a client that times out cannot know whether the server processed the request. The widely adopted mitigation is an `Idempotency-Key` header (an IETF HTTP API working-group draft at the time of writing, and a common industry convention). The client generates a unique key once and reuses it on every retry. The server stores the key with the outcome and replays the original response for duplicates. Scope keys per client, expire them after a retention window, and reject a reused key whose request body differs.

#### Pagination, Filtering, and Versioning

- **Keyset (cursor) pagination** (`?limit=50&cursor=<opaque>`) stays stable under concurrent inserts and scales better than offset pagination on large telemetry tables.
- Filter with query parameters (`?state=fault&site=warehouse-3`) and cap `limit` server-side.
- Version through the URI path or media type, and make additive changes (new optional fields) backward compatible. Clients should ignore unknown fields.

#### Error Format

RFC 9457 (which obsoletes RFC 7807) defines `application/problem+json`:

```json
{
  "type": "https://api.example.com/problems/robot-in-fault",
  "title": "Robot in fault state",
  "status": 409,
  "detail": "Robot amr-001 reports fault code E-27 and cannot accept missions.",
  "instance": "/v1/missions"
}
```

A consistent machine-readable error shape lets client code branch on `type` rather than parsing prose.

#### Example: Fleet API Server

**Example**

```python
import hashlib
import uuid
from datetime import datetime, timezone
from enum import Enum
from typing import Annotated

from fastapi import FastAPI, Header, Query, Request, Response
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field

app = FastAPI(title="Fleet API", version="1.0.0")


class RobotState(str, Enum):
    IDLE = "idle"
    MOVING = "moving"
    CHARGING = "charging"
    FAULT = "fault"


class MissionStatus(str, Enum):
    QUEUED = "queued"
    RUNNING = "running"
    SUCCEEDED = "succeeded"
    FAILED = "failed"
    CANCELED = "canceled"


class Robot(BaseModel):
    id: str
    name: str
    state: RobotState
    battery_pct: float = Field(ge=0, le=100)
    max_speed_mps: float = Field(gt=0, le=2.0)


class RobotPatch(BaseModel):
    name: str | None = None
    max_speed_mps: float | None = Field(default=None, gt=0, le=2.0)


class MissionCreate(BaseModel):
    robot_id: str
    waypoints: list[tuple[float, float]] = Field(min_length=1, max_length=500)


class Mission(BaseModel):
    id: str
    robot_id: str
    status: MissionStatus
    waypoints: list[tuple[float, float]]
    created_at: datetime


# In-memory stores for illustration only; use a database in production.
ROBOTS: dict[str, Robot] = {
    "amr-001": Robot(id="amr-001", name="Picker 1", state=RobotState.IDLE,
                     battery_pct=87.5, max_speed_mps=1.2),
    "amr-002": Robot(id="amr-002", name="Picker 2", state=RobotState.CHARGING,
                     battery_pct=41.0, max_speed_mps=1.2),
}
MISSIONS: dict[str, Mission] = {}
IDEMPOTENCY: dict[str, str] = {}  # idempotency key -> mission id


class ProblemError(Exception):
    def __init__(self, status: int, title: str, detail: str):
        self.status, self.title, self.detail = status, title, detail


@app.exception_handler(ProblemError)
async def problem_handler(request: Request, exc: ProblemError):
    return JSONResponse(
        status_code=exc.status,
        content={"type": "about:blank", "title": exc.title, "status": exc.status,
                 "detail": exc.detail, "instance": request.url.path},
        media_type="application/problem+json",
    )


def etag_of(model: BaseModel) -> str:
    return '"' + hashlib.sha256(model.model_dump_json().encode()).hexdigest()[:16] + '"'


@app.get("/v1/robots")
def list_robots(limit: int = Query(20, ge=1, le=100),
                cursor: str | None = None,
                state: RobotState | None = None):
    ids = [i for i in sorted(ROBOTS) if cursor is None or i > cursor]  # keyset pagination
    items = [ROBOTS[i] for i in ids if state is None or ROBOTS[i].state == state][:limit]
    next_cursor = items[-1].id if len(items) == limit else None
    return {"items": items, "next_cursor": next_cursor}


@app.get("/v1/robots/{robot_id}", response_model=Robot)
def get_robot(robot_id: str, request: Request, response: Response):
    robot = ROBOTS.get(robot_id)
    if robot is None:
        raise ProblemError(404, "Robot not found", f"No robot with id {robot_id}.")
    tag = etag_of(robot)
    if request.headers.get("if-none-match") == tag:
        return Response(status_code=304, headers={"ETag": tag})
    response.headers["ETag"] = tag
    response.headers["Cache-Control"] = "private, max-age=0, must-revalidate"
    return robot


@app.patch("/v1/robots/{robot_id}", response_model=Robot)
def patch_robot(robot_id: str, patch: RobotPatch, response: Response,
                if_match: Annotated[str | None, Header()] = None):
    robot = ROBOTS.get(robot_id)
    if robot is None:
        raise ProblemError(404, "Robot not found", f"No robot with id {robot_id}.")
    if if_match is None:
        raise ProblemError(428, "Precondition required", "Send If-Match with the last seen ETag.")
    if if_match != etag_of(robot):
        raise ProblemError(412, "Precondition failed", "Resource changed since it was read.")
    updated = robot.model_copy(update=patch.model_dump(exclude_unset=True))
    ROBOTS[robot_id] = updated
    response.headers["ETag"] = etag_of(updated)
    return updated


@app.post("/v1/missions", status_code=202, response_model=Mission)
def create_mission(body: MissionCreate, response: Response,
                   idempotency_key: Annotated[str, Header(min_length=8, max_length=128)]):
    existing = IDEMPOTENCY.get(idempotency_key)
    if existing:  # replay the original outcome for a retried request
        response.headers["Location"] = f"/v1/missions/{existing}"
        return MISSIONS[existing]
    robot = ROBOTS.get(body.robot_id)
    if robot is None:
        raise ProblemError(404, "Robot not found", f"No robot with id {body.robot_id}.")
    if robot.state == RobotState.FAULT:
        raise ProblemError(409, "Robot in fault state", "Clear the fault before dispatching.")
    mission = Mission(id=str(uuid.uuid4()), robot_id=body.robot_id,
                      status=MissionStatus.QUEUED, waypoints=body.waypoints,
                      created_at=datetime.now(timezone.utc))
    MISSIONS[mission.id] = mission
    IDEMPOTENCY[idempotency_key] = mission.id
    response.headers["Location"] = f"/v1/missions/{mission.id}"
    response.headers["Retry-After"] = "1"
    return mission


@app.get("/v1/missions/{mission_id}", response_model=Mission)
def get_mission(mission_id: str):
    mission = MISSIONS.get(mission_id)
    if mission is None:
        raise ProblemError(404, "Mission not found", f"No mission with id {mission_id}.")
    return mission


@app.post("/v1/missions/{mission_id}/cancel", response_model=Mission)
def cancel_mission(mission_id: str):
    mission = MISSIONS.get(mission_id)
    if mission is None:
        raise ProblemError(404, "Mission not found", f"No mission with id {mission_id}.")
    if mission.status in (MissionStatus.QUEUED, MissionStatus.RUNNING):
        mission = mission.model_copy(update={"status": MissionStatus.CANCELED})
        MISSIONS[mission_id] = mission
    return mission  # canceling an already-terminal mission is a no-op (idempotent outcome)
```

Framework APIs evolve between versions, so check the FastAPI and Pydantic documentation for your installed release.

#### Example: Resilient Client

```python
import random
import time
import uuid

import httpx


def submit_mission(client: httpx.Client, robot_id: str, waypoints: list[list[float]]) -> dict:
    key = str(uuid.uuid4())  # generated ONCE and reused across every retry
    payload = {"robot_id": robot_id, "waypoints": waypoints}
    for attempt in range(5):
        try:
            r = client.post("/v1/missions", json=payload,
                            headers={"Idempotency-Key": key}, timeout=5.0)
            if r.status_code in (429, 503):
                time.sleep(float(r.headers.get("Retry-After", 2 ** attempt)))
                continue
            r.raise_for_status()  # 4xx other than 429 are not retried
            return r.json()
        except httpx.TransportError:  # includes timeouts and connection errors
            time.sleep(random.uniform(0, min(30, 2 ** attempt)))
    raise RuntimeError("mission submission failed after retries")


with httpx.Client(base_url="https://fleet.example.com",
                  headers={"Authorization": "Bearer <token>"}) as client:
    mission = submit_mission(client, "amr-001", [[1.0, 2.0], [4.5, 2.0]])
    print(mission["id"], mission["status"])
```

**Output**

```text
HTTP/1.1 202 Accepted
Location: /v1/missions/8c5e1a52-3f4b-4a07-9d0e-6a41b9d3c7f2
Retry-After: 1
Content-Type: application/json

{"id":"8c5e1a52-3f4b-4a07-9d0e-6a41b9d3c7f2","robot_id":"amr-001","status":"queued",
 "waypoints":[[1.0,2.0],[4.5,2.0]],"created_at":"2026-10-02T03:14:07.512000Z"}
```

#### Security and Operations

- Use TLS everywhere. Use OAuth 2.0 / OpenID Connect bearer tokens for humans and mutual TLS or short-lived signed credentials for robots.
- Authorize per resource (a technician may read a robot but not dispatch missions).
- Document the API with OpenAPI so clients, mocks, and contract tests can be generated.
- Apply rate limits, request size limits, and structured logging with correlation IDs (`X-Request-ID`).
- HTTP/2 multiplexes requests over one connection, and HTTP/3 removes transport-level head-of-line blocking. Both reduce per-request cost, but request/response remains the interaction model.

#### Limitations for Robotics

- Polling wastes bandwidth and adds up to one polling interval of latency. For streams, prefer WebSockets or Server-Sent Events.
- Per-request headers add overhead (HTTP/2 header compression mitigates this).
- It is not suited to continuous control or media streaming.

---

### WebSockets

#### Handshake

A WebSocket connection begins as an HTTP/1.1 request that asks to upgrade the protocol:

```http
GET /ws HTTP/1.1
Host: gateway.example.com
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==
Sec-WebSocket-Version: 13
Sec-WebSocket-Protocol: robot.telemetry.v1
Origin: https://operator.example.com
```

```http
HTTP/1.1 101 Switching Protocols
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Accept: s3pPLMBiTxaQ9kYGzzhZRbK+xOo=
Sec-WebSocket-Protocol: robot.telemetry.v1
```

The server computes `Sec-WebSocket-Accept` as:

$$\text{Accept} = \text{Base64}\big(\text{SHA-1}(\text{Key} \parallel \text{"258EAFA5-E914-47DA-95CA-C5AB0DC85B11"})\big)$$

This proves the server understood the WebSocket handshake. It is not an authentication mechanism. `Sec-WebSocket-Protocol` negotiates an application subprotocol, and the server selects one of the client's offered values. After the `101` response, the TCP connection carries WebSocket frames instead of HTTP. Over HTTP/2, WebSockets can be bootstrapped with extended CONNECT (RFC 8441), though support varies by server and proxy.

#### Frame Format

| Field | Size | Purpose |
| --- | --- | --- |
| FIN | 1 bit | Final fragment of a message |
| RSV1–3 | 3 bits | Reserved for extensions (RSV1 marks compression with permessage-deflate) |
| Opcode | 4 bits | `0x0` continuation, `0x1` text, `0x2` binary, `0x8` close, `0x9` ping, `0xA` pong |
| MASK | 1 bit | Payload is masked (required for client-to-server frames) |
| Payload length | 7 bits, +16 or +64 | Values 0–125 direct, 126 adds a 16-bit length, 127 adds a 64-bit length |
| Masking key | 32 bits | Present only when MASK is set |
| Payload | variable | Application data |

Header overhead is therefore about 2 to 10 bytes for server-to-client frames and 6 to 14 bytes for client-to-server frames, far less than repeating HTTP headers. Control frames (close, ping, pong) carry at most 125 bytes of payload and cannot be fragmented. Client masking exists to defend intermediaries against cache-poisoning attacks. It is not encryption.

**Common close codes**

| Code | Meaning |
| --- | --- |
| 1000 | Normal closure |
| 1001 | Endpoint going away |
| 1002 / 1003 | Protocol error / unsupported data type |
| 1006 | Abnormal closure (reported locally, never sent on the wire) |
| 1008 | Policy violation (for example failed authentication) |
| 1009 | Message too big |
| 1011 | Internal server error |
| 1012 / 1013 | Service restart / try again later |

#### Connection Lifecycle

```mermaid
stateDiagram-v2
    [*] --> CONNECTING: new WebSocket(url)
    CONNECTING --> OPEN: 101 Switching Protocols
    CONNECTING --> CLOSED: handshake fails
    OPEN --> CLOSING: close() or close frame received
    OPEN --> CLOSED: TCP drop (code 1006)
    CLOSING --> CLOSED: close handshake complete
    CLOSED --> CONNECTING: reconnect with backoff
```

In the browser API, `readyState` takes the values 0 (CONNECTING), 1 (OPEN), 2 (CLOSING), and 3 (CLOSED).

#### Message Envelope Design

WebSockets deliver raw messages with no built-in schema, routing, or request correlation, so define an application protocol:

```json
{
  "v": 1,
  "type": "telemetry.pose",
  "seq": 48213,
  "ts": 1790910847.512,
  "robot_id": "amr-001",
  "payload": { "x": 3.21, "y": 1.07, "yaw": 0.62 }
}
```

- `v` supports protocol evolution. `type` supports dispatch.
- `seq` supports loss, duplicate, and reordering detection (for example after reconnects). `ts` lets a consumer measure staleness.
- For request/reply over a socket, add an `id` field and echo it in the response so replies can be correlated.
- Use binary frames (MessagePack, CBOR, Protocol Buffers, or raw packed structs) for high-rate or bulky data such as point clouds. JSON text frames are easier to debug.
- Validate every inbound message against a schema and enforce a maximum message size.

#### Backpressure, Head-of-Line Blocking, and Conflation

WebSockets run over TCP, so one lost segment stalls all later messages on that connection until it is retransmitted. For telemetry this causes stale bursts: the consumer receives old values, then a rush of newer ones. Mitigations:

- **Latest-value-wins (conflation)**: for state-like data (pose, battery), keep only the newest value per topic per client and drop older unsent ones. The example server below does this with a bounded mailbox.
- **Separate connections** for latency-critical and bulk traffic so a large transfer cannot delay control messages.
- **Rate limiting at the source**: downsample high-rate topics for remote consumers (for example 100 Hz internal data published at 10 Hz).
- **Monitor send buffers**: in browsers, check `socket.bufferedAmount` before sending, because the browser WebSocket API does not apply backpressure to the sender by itself.
- Where drops are acceptable and latency dominates, an unreliable WebRTC data channel is the better fit.

Many implementations enable `TCP_NODELAY` to avoid Nagle-algorithm batching delays, but this is implementation-dependent, so verify for your library.

#### Heartbeats and Reconnection

TCP can stay half-open without either side noticing. Protocol-level ping/pong frames detect dead peers, and most server libraries can send them automatically. Browser JavaScript cannot send or observe ping/pong frames, so browser clients need an application-level heartbeat or a staleness timer.

Reconnect with **exponential backoff and full jitter** so a fleet of robots does not stampede the server after an outage:

$$t_n = \text{rand}\big(0,\ \min(t_{max},\ t_0 \cdot 2^n)\big)$$

For example, with $t_0 = 0.5\ \text{s}$ and $t_{max} = 30\ \text{s}$, the fifth retry waits a uniformly random time between 0 and 8 s. After reconnecting, clients should re-authenticate, re-subscribe, and use `seq` to detect gaps, or fetch missed state over REST.

For any robot accepting remote motion commands, implement a **command watchdog on the robot**: if no valid command arrives within $T_{wd}$, the robot ramps to zero velocity. Choose $T_{wd}$ above the command period plus expected jitter. For example, with 20 Hz commands (50 ms period), a watchdog of 200 to 300 ms is a plausible starting point to tune against measured link jitter.

#### Authentication, Authorization, and Origin Checks

- Browsers cannot set arbitrary headers on WebSocket handshakes. Common approaches are a short-lived token in the first message, a token carried in a subprotocol value, or a cookie. Tokens in query strings can leak into logs and proxies, so avoid long-lived credentials there.
- Validate the `Origin` header for browser clients to prevent cross-site WebSocket hijacking. Non-browser clients can forge `Origin`, so it supplements authentication and never replaces it.
- Use `wss://` (TLS) for all traffic, authorize per message type (a viewer must not be able to send motion commands), and cap message size and connection count.
- Bridges that expose robot middleware over WebSockets (for example rosbridge-style servers) often ship without authentication enabled by default. Place them behind an authenticating, TLS-terminating proxy and restrict which topics and services are exposed.

#### Scaling

Each WebSocket is a long-lived stateful connection, so scaling differs from stateless REST:

- Load balancers need WebSocket support and sensible idle timeouts (often 60 s by default on many products, so heartbeats must be more frequent).
- Sticky routing or a shared pub/sub backplane (Redis, NATS, Kafka, MQTT broker) lets any gateway node deliver messages to subscribers connected elsewhere.
- Plan for connection draining during deploys (close with code 1012 or 1001 and let clients reconnect with jitter).
- Memory per connection and file-descriptor limits are the usual capacity constraints.

#### Example: Telemetry Server with Conflation

**Example**

```python
import asyncio
import hmac
import json
import time

from websockets.asyncio.server import serve
from websockets.exceptions import ConnectionClosed

AUTH_TOKEN = "change-me"  # placeholder; verify a real signed token (e.g. JWT) in production
MAX_VX, MAX_WZ = 1.0, 1.5  # server-side limits, never trust client-supplied values


class Subscriber:
    """Per-client mailbox that drops the oldest message when full (latest-value-wins)."""

    def __init__(self, ws):
        self.ws = ws
        self.mailbox: asyncio.Queue[str] = asyncio.Queue(maxsize=2)

    def offer(self, payload: str) -> None:
        if self.mailbox.full():
            try:
                self.mailbox.get_nowait()
            except asyncio.QueueEmpty:
                pass
        self.mailbox.put_nowait(payload)

    async def pump(self) -> None:
        try:
            while True:
                await self.ws.send(await self.mailbox.get())
        except ConnectionClosed:
            return


SUBSCRIBERS: set[Subscriber] = set()


def clamp(value: float, limit: float) -> float:
    return max(-limit, min(limit, value))


async def handler(ws):
    # The first message must authenticate within 5 seconds.
    try:
        hello = json.loads(await asyncio.wait_for(ws.recv(), timeout=5))
        ok = hello.get("type") == "auth" and hmac.compare_digest(
            str(hello.get("token", "")), AUTH_TOKEN)
    except (asyncio.TimeoutError, json.JSONDecodeError, ConnectionClosed):
        ok = False
    if not ok:
        await ws.close(code=1008, reason="authentication required")
        return
    await ws.send(json.dumps({"v": 1, "type": "auth_ok"}))

    sub = Subscriber(ws)
    SUBSCRIBERS.add(sub)
    pump_task = asyncio.create_task(sub.pump())
    try:
        async for raw in ws:
            try:
                msg = json.loads(raw)
            except json.JSONDecodeError:
                await ws.send(json.dumps({"v": 1, "type": "error", "detail": "invalid JSON"}))
                continue
            if msg.get("type") == "cmd_vel":
                vx = clamp(float(msg.get("vx", 0.0)), MAX_VX)
                wz = clamp(float(msg.get("wz", 0.0)), MAX_WZ)
                # Forward to the motion controller here. A separate watchdog on the
                # robot must zero velocity if these updates stop arriving.
                print(f"cmd seq={msg.get('seq')} vx={vx:.2f} wz={wz:.2f}")
    except ConnectionClosed:
        pass
    finally:
        SUBSCRIBERS.discard(sub)
        pump_task.cancel()


async def publish_telemetry() -> None:
    seq = 0
    while True:
        seq += 1
        payload = json.dumps({"v": 1, "type": "telemetry.pose", "seq": seq,
                              "ts": time.time(), "payload": {"x": 1.0, "y": 2.0, "yaw": 0.1}})
        for sub in list(SUBSCRIBERS):
            sub.offer(payload)
        await asyncio.sleep(0.05)  # 20 Hz


async def main() -> None:
    # Terminate TLS (wss://) at a reverse proxy or pass an ssl context to serve().
    async with serve(handler, "0.0.0.0", 8765,
                     ping_interval=10, ping_timeout=10, max_size=64 * 1024):
        await publish_telemetry()


if __name__ == "__main__":
    asyncio.run(main())
```

The `websockets` library reorganized its API across major versions (a new asyncio implementation lives under `websockets.asyncio`), so match imports to your installed version.

#### Example: Browser Client with Reconnect and Staleness Detection

```javascript
class RobotSocket {
  constructor(url, token, onTelemetry) {
    this.url = url;
    this.token = token;
    this.onTelemetry = onTelemetry;
    this.attempt = 0;
    this.lastRx = 0;
    this.cmdSeq = 0;
  }

  connect() {
    this.ws = new WebSocket(this.url);
    this.ws.onopen = () => {
      this.attempt = 0;
      this.lastRx = performance.now();
      this.ws.send(JSON.stringify({ type: "auth", token: this.token }));
    };
    this.ws.onmessage = (ev) => {
      this.lastRx = performance.now();
      const msg = JSON.parse(ev.data);
      if (msg.type === "telemetry.pose") this.onTelemetry(msg);
    };
    this.ws.onclose = () => this.scheduleReconnect();
    this.ws.onerror = () => {}; // a close event always follows an error
    // Browsers cannot observe ping/pong, so detect silent stalls ourselves.
    clearInterval(this.watch);
    this.watch = setInterval(() => {
      if (performance.now() - this.lastRx > 3000) this.ws.close();
    }, 1000);
  }

  scheduleReconnect() {
    const cap = Math.min(30000, 500 * 2 ** this.attempt++);
    setTimeout(() => this.connect(), Math.random() * cap); // full jitter
  }

  sendVelocity(vx, wz) {
    if (this.ws.readyState !== WebSocket.OPEN) return;
    if (this.ws.bufferedAmount > 16 * 1024) return; // skip stale commands when congested
    this.ws.send(JSON.stringify({ type: "cmd_vel", seq: ++this.cmdSeq, vx, wz }));
  }
}

const sock = new RobotSocket("wss://gateway.example.com/ws", "<token>",
  (m) => console.log("pose", m.payload));
sock.connect();
```

#### Robotics Bridging Protocols

Several robotics tools use WebSockets as the browser-facing transport for middleware topics. A representative example is **rosbridge**, which exposes ROS topics and services through a JSON protocol, by default on port 9090:

```json
{"op": "subscribe", "topic": "/odom", "type": "nav_msgs/msg/Odometry", "throttle_rate": 100, "queue_length": 1}
{"op": "publish", "topic": "/cmd_vel", "msg": {"linear": {"x": 0.2, "y": 0.0, "z": 0.0}, "angular": {"x": 0.0, "y": 0.0, "z": 0.1}}}
```

`throttle_rate` (milliseconds) and `queue_length` apply the rate-limiting and conflation ideas described earlier. Foxglove's WebSocket protocol is another example, built for visualization with a declared subprotocol and support for binary message payloads. Exact message fields, topic type names (for example the ROS 1 versus ROS 2 naming style), and options vary by package and release, so consult the specific server's documentation.

#### Limitations

- TCP head-of-line blocking and the lack of unreliable delivery make WebSockets a weaker fit for high-rate control over lossy links.
- No built-in media pipeline: video over WebSockets means shipping encoded frames (such as MJPEG) yourself, without adaptive bitrate or loss concealment.
- Reconnection, resubscription, and message-schema management are the application's responsibility.

---

### WebRTC

#### Component Stack

WebRTC is a collection of protocols assembled behind the browser's `RTCPeerConnection` API:

| Layer | Standard | Role |
| --- | --- | --- |
| Signaling | Not standardized (WebSocket, HTTP, MQTT, and others) | Exchange SDP descriptions and ICE candidates |
| Session description | SDP offer/answer (JSEP, RFC 8829) | Describe media, codecs, transport parameters |
| NAT traversal | ICE (RFC 8445), STUN (RFC 8489), TURN (RFC 8656) | Find a working network path between peers |
| Key exchange | DTLS (RFC 6347 / RFC 9147) | Authenticate and establish keys over UDP |
| Media transport | RTP/RTCP (RFC 3550), SRTP (RFC 3711) | Timestamped, encrypted media with feedback |
| Data transport | SCTP over DTLS (RFC 8261), data channels (RFC 8831, 8832) | Message channels with configurable reliability |
| Codecs | Video: VP8 and H.264 mandatory (RFC 7742), VP9 and AV1 common. Audio: Opus and G.711 (RFC 7874) | Compression |

#### Signaling

WebRTC deliberately leaves signaling undefined. Peers must exchange session descriptions through some channel before they can connect directly. In robotics deployments, signaling usually runs over the same authenticated gateway used for WebSockets or REST. After the connection is established, signaling is no longer on the media path.

Standardized HTTP-based alternatives exist for media ingestion and playback. WHIP (WebRTC-HTTP Ingestion Protocol) was published as an RFC, and WHEP (the playback counterpart) was an IETF draft as of my knowledge [Unverified: check current status]. Both replace custom signaling with a single HTTP POST of the SDP offer.

```mermaid
sequenceDiagram
    participant O as Operator Peer
    participant S as Signaling Server
    participant R as Robot Peer
    participant T as STUN and TURN
    O->>S: join room
    R->>S: join room
    O->>O: createOffer and setLocalDescription
    O->>S: offer SDP
    S->>R: offer SDP
    R->>R: setRemoteDescription, createAnswer, setLocalDescription
    R->>S: answer SDP
    S->>O: answer SDP
    O->>T: STUN binding request
    T-->>O: server-reflexive address
    R->>T: STUN binding or TURN allocate
    O-->>S: ICE candidate
    S-->>R: ICE candidate
    R-->>S: ICE candidate
    S-->>O: ICE candidate
    O->>R: ICE connectivity checks
    Note over O,R: DTLS handshake, then SRTP media and SCTP data channel
    R->>O: SRTP video
    O->>R: data channel control messages
```

#### SDP and ICE

An SDP offer describes media sections (`m=` lines), codecs (`a=rtpmap`), transport credentials (`a=ice-ufrag`, `a=ice-pwd`), and the DTLS certificate fingerprint (`a=fingerprint`). An abbreviated, illustrative fragment:

```text
m=video 9 UDP/TLS/RTP/SAVPF 96 97
a=rtpmap:96 VP8/90000
a=rtpmap:97 H264/90000
a=ice-ufrag:Zx3k
a=ice-pwd:9f8a7c6d5e4b3a2f1e0d9c8b
a=fingerprint:sha-256 4A:1F:...:9C
a=setup:actpass
a=recvonly
```

**ICE** gathers candidate transport addresses and tests pairs for connectivity:

| Candidate type | Source |
| --- | --- |
| `host` | A local interface address |
| `srflx` | Server-reflexive: the public address seen by a STUN server |
| `prflx` | Peer-reflexive: discovered during connectivity checks |
| `relay` | Allocated on a TURN server that relays all traffic |

```text
candidate:842163049 1 udp 1677729535 203.0.113.5 46154 typ srflx raddr 10.0.0.12 rport 46154
```

- **STUN** tells a peer its public address and port. It does not relay traffic.
- **TURN** relays media when direct paths fail, notably with symmetric NATs and restrictive firewalls. This is common for robots on cellular or enterprise networks. TURN costs bandwidth and adds latency, so provision it for production use.
- **Trickle ICE** sends candidates incrementally as they are discovered, which speeds up connection setup. Some libraries instead gather all candidates before producing a complete description.
- **ICE restart** (`pc.restartIce()`) renegotiates paths after a network change, which matters for mobile robots that roam between Wi-Fi access points or switch to cellular.
- Consent freshness (RFC 7675) lets endpoints detect a dead path, but detection time depends on the implementation. For teleoperation, rely on an application-level heartbeat and a robot-side watchdog as well.

For TURN, use ephemeral credentials. The common "TURN REST API" scheme sets `username = <expiry-unix-time>:<identity>` and `credential = Base64(HMAC-SHA1(shared_secret, username))`, which servers such as coturn can validate without a per-user database. This is a widely deployed convention, and exact configuration is server-specific.

#### Security Model

- All WebRTC media and data is encrypted. DTLS-SRTP derives media keys from a DTLS handshake whose certificate fingerprints were exchanged in the SDP.
- The signaling channel must be authenticated and integrity-protected. An attacker who can alter SDP can substitute fingerprints and interpose, so signaling security determines who your peer actually is.
- Authorize who may request a robot's video or control channel (per-robot, per-operator permissions), and use short-lived TURN credentials.
- Host candidates can reveal local IP addresses. Browsers commonly obfuscate them with mDNS names, but behavior varies by browser and configuration.

#### Media Pipeline: RTP, RTCP, and Congestion Control

Video frames are encoded, packetized into RTP packets with sequence numbers and timestamps, and sent over UDP. The receiver reassembles frames through an adaptive **jitter buffer** that trades smoothness against latency. RTCP carries feedback:

- **NACK** requests retransmission of lost packets, and RTX carries the retransmissions.
- **PLI/FIR** requests a new keyframe after unrecoverable loss.
- **Transport-wide congestion control** and Google Congestion Control (GCC) estimate available bandwidth from delay trends and loss, then adapt the encoder bitrate.
- Optional forward error correction (ULPFEC/FlexFEC) adds redundancy for lossy links.

Raw video is far beyond practical bandwidth, which is why encoding is essential:

$$B_{raw} = W \times H \times fps \times bpp$$

For 1280×720 at 30 fps with 12 bits per pixel (YUV 4:2:0): $B_{raw} = 1280 \times 720 \times 30 \times 12 = 331{,}776{,}000\ \text{bps}$, about 332 Mbps, compared with a typical encoded teleoperation stream of a few Mbps.

Encoder choices for low latency: avoid B-frames, use a low-latency tuning (for example x264 `zerolatency`) or a hardware encoder, keep GOP structure short or use intra-refresh so loss recovery does not require large keyframes, and prefer hardware encoding on embedded platforms where available.

Browser controls relevant to robotics:

- `RTCRtpSender.setParameters()` caps `maxBitrate` and `maxFramerate`.
- `degradationPreference` (`maintain-framerate` or `maintain-resolution`) chooses what degrades under congestion. Navigation views usually favor frame rate, while inspection views may favor resolution.
- `track.contentHint` (for example `"motion"` or `"detail"`) hints at the content type.

Support for individual parameters varies by browser.

#### Data Channels

`RTCDataChannel` carries arbitrary application messages over SCTP/DTLS with per-channel reliability settings:

| Option | Effect |
| --- | --- |
| `ordered: true` (default) | In-order delivery |
| `ordered: false` | Messages may be delivered out of order |
| `maxRetransmits: n` | Give up after n retransmissions (partial reliability) |
| `maxPacketLifeTime: ms` | Give up after a time budget (mutually exclusive with `maxRetransmits`) |
| `negotiated: true`, `id` | Both sides create the channel with an agreed ID (no in-band negotiation) |

A common robotics split is two channels on one peer connection:

- `control`: `{ordered: false, maxRetransmits: 0}`. Velocity commands are superseded by the next one, so late retransmissions are worthless.
- `events`: reliable and ordered, for mode changes, acknowledgments, and parameters that must not be lost.

Unreliable data-channel semantics still sit under congestion control and SCTP framing, so this is not identical to raw UDP. Respect the negotiated maximum message size (`pc.sctp.maxMessageSize` in browsers), fragment large payloads yourself, and watch `bufferedAmount` and the `bufferedamountlow` event for backpressure.

#### Topologies

| Topology | Description | Fit |
| --- | --- | --- |
| Mesh | Every peer connects to every other | One robot to one operator. Does not scale to many viewers |
| SFU (Selective Forwarding Unit) | Server receives one upstream and forwards to many viewers without transcoding | One robot stream to many monitors. Examples include LiveKit, mediasoup, Janus, and cloud-managed WebRTC services |
| MCU | Server decodes, mixes, and re-encodes | Rarely needed for robotics, and CPU-intensive |

Common implementations on the robot side include aiortc (Python), GStreamer's `webrtcbin`, libdatachannel (C++), Pion (Go), and the ROS-integrated `webrtc_ros` package. Library capabilities, codec support, and hardware-encoder integration differ, so verify against your platform.

#### Glass-to-Glass Latency Budget

End-to-end video latency is the sum of its stages:

$$L_{g2g} = L_{capture} + L_{encode} + L_{packetize} + L_{network} + L_{jitter} + L_{decode} + L_{render}$$

| Stage | Illustrative range [Inference] |
| --- | --- |
| Camera capture and exposure | 10–35 ms |
| Encode | 5–30 ms |
| Network (one way) | 10–100+ ms |
| Jitter buffer | 0–100+ ms (adaptive) |
| Decode | 5–15 ms |
| Display refresh and render | 8–20 ms |

Total glass-to-glass latency commonly falls in the low hundreds of milliseconds [Inference: depends heavily on hardware, codec settings, and network]. Measure it directly, for example by filming a stopwatch or LED timestamp displayed beside the camera feed.

#### Example: Robot-Side Peer (Python, aiortc)

**Example**

```python
import asyncio
import json

from aiohttp import web
from aiortc import RTCConfiguration, RTCIceServer, RTCPeerConnection, RTCSessionDescription
from aiortc.contrib.media import MediaPlayer

ICE = RTCConfiguration(iceServers=[
    RTCIceServer(urls="stun:stun.l.google.com:19302"),
    # RTCIceServer(urls="turn:turn.example.com:3478", username="<ephemeral>", credential="<secret>"),
])
pcs: set[RTCPeerConnection] = set()


async def offer(request: web.Request) -> web.Response:
    params = await request.json()
    pc = RTCPeerConnection(configuration=ICE)
    pcs.add(pc)

    @pc.on("connectionstatechange")
    async def on_state_change():
        if pc.connectionState in ("failed", "closed"):
            await pc.close()
            pcs.discard(pc)

    @pc.on("datachannel")
    def on_datachannel(channel):
        @channel.on("message")
        def on_message(message):
            if isinstance(message, str):
                cmd = json.loads(message)
                if cmd.get("type") == "cmd_vel":
                    # Forward to the motion controller. A watchdog must stop the robot
                    # if commands cease. Consider dropping commands with stale timestamps.
                    pass
                elif cmd.get("type") == "ping":
                    channel.send(json.dumps({"type": "pong", "t": cmd.get("t")}))

    # For several viewers, share one capture via aiortc's MediaRelay instead of
    # opening the camera per connection.
    player = MediaPlayer("/dev/video0", format="v4l2",
                         options={"framerate": "30", "video_size": "640x480"})
    pc.addTrack(player.video)

    await pc.setRemoteDescription(RTCSessionDescription(sdp=params["sdp"], type=params["type"]))
    answer = await pc.createAnswer()
    await pc.setLocalDescription(answer)  # aiortc gathers candidates here (no trickle)
    return web.json_response({"sdp": pc.localDescription.sdp,
                              "type": pc.localDescription.type})


async def on_shutdown(app: web.Application):
    await asyncio.gather(*(pc.close() for pc in pcs))
    pcs.clear()


app = web.Application()
app.router.add_post("/offer", offer)  # protect with authentication in production
app.on_shutdown.append(on_shutdown)

if __name__ == "__main__":
    web.run_app(app, port=8080)
```

Device paths, capture options, and codec behavior depend on the OS, camera, and library version.

#### Example: Browser Operator

```javascript
async function connectToRobot() {
  const pc = new RTCPeerConnection({
    iceServers: [
      { urls: "stun:stun.l.google.com:19302" },
      // { urls: "turn:turn.example.com:3478", username: "<ephemeral>", credential: "<secret>" },
    ],
  });

  // Unreliable, unordered channel for superseded velocity commands.
  const control = pc.createDataChannel("control", { ordered: false, maxRetransmits: 0 });
  // Reliable channel for events that must not be lost.
  const events = pc.createDataChannel("events", { ordered: true });

  pc.addTransceiver("video", { direction: "recvonly" });
  pc.ontrack = (ev) => { document.querySelector("#feed").srcObject = ev.streams[0]; };

  await pc.setLocalDescription(await pc.createOffer());
  await waitForIceGathering(pc);

  const res = await fetch("/offer", {
    method: "POST",
    headers: { "Content-Type": "application/json", Authorization: "Bearer <token>" },
    body: JSON.stringify(pc.localDescription),
  });
  await pc.setRemoteDescription(await res.json());

  let seq = 0;
  setInterval(() => {
    if (control.readyState === "open") {
      control.send(JSON.stringify({ type: "cmd_vel", seq: ++seq, t: performance.now(), vx: 0.2, wz: 0 }));
    }
  }, 50); // 20 Hz
  return { pc, control, events };
}

function waitForIceGathering(pc, timeoutMs = 3000) {
  if (pc.iceGatheringState === "complete") return Promise.resolve();
  return new Promise((resolve) => {
    const check = () => {
      if (pc.iceGatheringState === "complete") {
        pc.removeEventListener("icegatheringstatechange", check);
        resolve();
      }
    };
    pc.addEventListener("icegatheringstatechange", check);
    setTimeout(resolve, timeoutMs);
  });
}
```

#### Monitoring with getStats

```javascript
async function sampleStats(pc) {
  const report = await pc.getStats();
  report.forEach((s) => {
    if (s.type === "inbound-rtp" && s.kind === "video") {
      console.log({
        fps: s.framesPerSecond,
        packetsLost: s.packetsLost,
        jitter: s.jitter,
        freezeCount: s.freezeCount, // availability varies by browser
        jitterBufferMs: (s.jitterBufferDelay / s.jitterBufferEmittedCount) * 1000,
      });
    }
    if (s.type === "candidate-pair" && s.nominated && s.state === "succeeded") {
      console.log({ rttMs: s.currentRoundTripTime * 1000 });
    }
  });
}
setInterval(() => sampleStats(pc), 1000);
```

Stats field names and availability differ among browsers. In Chrome, `chrome://webrtc-internals` provides a live inspector.

#### Limitations

- Signaling, TURN, and (for multi-viewer cases) SFU infrastructure must be built or purchased, and TURN relays consume substantial bandwidth.
- Debugging is harder than with HTTP or WebSockets, and it requires familiarity with ICE, SDP, and RTCP behavior.
- Server-side and embedded library maturity varies, and a full browser-grade stack (such as libwebrtc) is large for constrained devices.
- Fraction of sessions needing a TURN relay varies widely by network population (commonly cited as a minority of sessions [Unverified]), so plan capacity from your own measurements.

---

### Comparing and Combining

#### Selection by Data Class

| Data | Recommended | Rationale |
| --- | --- | --- |
| Fleet inventory, maps metadata, configuration | REST | Cacheable, auditable, easy to secure and version |
| Mission dispatch and cancellation | REST (asynchronous operation) | Idempotency keys, clear status codes, retry-safe |
| Mission and alarm events to dashboards | WebSocket (or SSE) | Server push, ordered delivery |
| Telemetry at 1–50 Hz | WebSocket with conflation | Low overhead, simple fan-out |
| Teleoperation commands (20–100 Hz) | WebRTC unreliable data channel (or WebSocket on stable links, plus watchdog) | Avoids head-of-line blocking and stale retransmissions |
| Live camera video | WebRTC media track | Adaptive bitrate, loss recovery, low latency |
| Point clouds or large frames to a browser | WebSocket binary, or WebRTC data channel (design-dependent) | Requires compression and rate control |
| Logs, maps, firmware images | REST with resumable or presigned transfers | Integrity checks, retries, large payload handling |

```mermaid
flowchart TD
    A[New robot data flow] --> B{Continuous audio or video?}
    B -- yes --> W[WebRTC media track]
    B -- no --> C{Server push or low-latency bidirectional?}
    C -- no --> R[REST]
    C -- yes --> D{Latency matters more than ordering and delivery?}
    D -- yes --> DC[WebRTC data channel, unreliable]
    D -- no --> WS[WebSocket]
```

#### Hybrid Pattern

A control-plane/data-plane split is the common production design:

1. **Authenticate and authorize over REST** and obtain short-lived tokens, including TURN credentials.
2. **Dispatch and manage over REST** (missions, configuration), with idempotency keys and ETags.
3. **Stream state over WebSocket** (telemetry, mission events), with conflation, heartbeats, and jittered reconnects.
4. **Open a WebRTC peer connection** for live video and low-latency control, using the authenticated gateway for signaling.
5. **Fall back gracefully**: if WebRTC fails or degrades, show telemetry and reduced-rate video over WebSockets, and let the robot's watchdog bring it to a safe state if control is lost.

#### Safety Boundaries

Network-delivered commands are advisory inputs to a local controller. Practices that reflect standard engineering guidance for networked robots:

- Keep emergency stop and safety functions in hardwired or safety-rated local systems, independent of any of these protocols.
- Enforce velocity, acceleration, and workspace limits on the robot, not only in the UI or gateway.
- Use a command watchdog and a deadman mechanism so loss of the link results in a controlled stop.
- Reject stale or out-of-sequence commands using `seq` and timestamps.
- Compliance obligations (for example functional-safety standards) depend on your application and jurisdiction, so involve a qualified safety engineer.

### Testing and Observability

- **Network impairment**: emulate latency, jitter, and loss on Linux with traffic control, for example `sudo tc qdisc add dev eth0 root netem delay 80ms 20ms loss 2%`, and observe reconnect behavior, conflation, and video quality.
- **Tools**: `curl` and an OpenAPI-driven client or mock for REST. `websocat` or `wscat` for WebSockets. Load tools such as k6 for REST and WebSocket workloads. `chrome://webrtc-internals` and Wireshark for WebRTC.
- **Metrics**: REST latency percentiles and error rates, WebSocket connection counts and message rates with drop counters, application-level RTT from heartbeat echoes, WebRTC bitrate, packet loss, jitter-buffer delay, and ICE candidate-pair RTT.
- **Correlation**: propagate a request or session ID across REST calls, WebSocket messages, and signaling so one operator session can be traced end to end.
- **Soak tests**: run long-duration tests with repeated network handovers to expose leaks, stuck reconnect loops, and ICE-restart bugs.

### Common Pitfalls

- Polling REST endpoints at high frequency instead of subscribing to a stream.
- Retrying non-idempotent POSTs without idempotency keys, creating duplicate missions.
- Sending large or bursty traffic over the same WebSocket as time-critical commands.
- Trusting the `Origin` header or the handshake alone for WebSocket authentication.
- Letting send buffers grow unbounded for slow clients instead of conflating or dropping.
- Reconnecting without jitter after an outage, causing a thundering herd.
- Assuming STUN alone suffices and shipping WebRTC without TURN.
- Treating signaling as trusted without authentication, which undermines DTLS fingerprint verification.
- Using retransmission-heavy reliable channels for superseded control messages.
- Relying on the network link, rather than a local watchdog, for stopping a robot.

**Conclusion**

REST, WebSockets, and WebRTC occupy complementary positions. REST gives a stateless, cacheable, auditable control plane for resources and long-running operations. WebSockets provide a simple persistent channel for ordered telemetry and events, at the cost of TCP head-of-line blocking. WebRTC delivers adaptive, encrypted, low-latency media and configurable-reliability data, at the cost of signaling and NAT-traversal infrastructure. Robust robotic systems select a protocol per data class, design for impaired networks (idempotency, conflation, heartbeats, jittered reconnects), and keep safety-critical behavior on the robot itself.

**Related Topics**

- Server-Sent Events as a lightweight one-way streaming alternative
- WebTransport and HTTP/3 (QUIC) for multiplexed, optionally unreliable browser transport
- gRPC, Protocol Buffers, and streaming RPC for service-to-service robotics APIs
- MQTT and publish/subscribe brokers for constrained and intermittently connected devices
- DDS and ROS 2 middleware, including quality-of-service profiles
- Zenoh and other edge-to-cloud data fabrics
- OpenAPI contract-first design and API gateways
- TURN deployment (coturn), SFU selection, and WHIP/WHEP-based streaming
- Adaptive video encoding, hardware encoders, and glass-to-glass latency measurement
- Network resilience testing with traffic shaping and fault injection
- Authentication patterns: OAuth 2.0, mutual TLS, and short-lived robot credentials