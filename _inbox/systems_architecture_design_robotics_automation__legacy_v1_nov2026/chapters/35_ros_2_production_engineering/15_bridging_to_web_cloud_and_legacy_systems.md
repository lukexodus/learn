## Bridging to Web, Cloud and Legacy Systems


### Scope and Motivation

A ROS 2 graph is a set of nodes that exchange typed messages over **topics** (publish/subscribe), **services** (request/response), and **actions** (long-running goals with feedback and cancellation). The default transport is **DDS** (Data Distribution Service), a data-centric publish/subscribe standard whose wire protocol is **RTPS** (Real-Time Publish-Subscribe). The **RMW** (ROS Middleware) interface hides the concrete implementation, such as Fast DDS, Cyclone DDS, Connext, or the Zenoh-based `rmw_zenoh_cpp`. **QoS** (Quality of Service) policies, such as reliability, durability, history, deadline, and liveliness, govern delivery semantics between endpoints.

This design works well on a robot or a LAN. It breaks down at the system boundary:

- Browsers cannot speak RTPS, and web stacks expect HTTP, WebSocket, or WebRTC.
- DDS discovery relies on UDP multicast by default, which is typically unavailable across WANs, NATs, VPNs, and most cloud virtual networks.
- Cloud platforms ingest data through MQTT, Kafka, HTTPS, gRPC, or object storage, and each has its own authentication, quota, and payload-size model.
- Legacy assets speak other dialects: ROS 1, Modbus, OPC UA, EtherCAT, CANopen, serial protocols, SOAP/REST enterprise APIs, and proprietary binary formats.
- Trust boundaries differ. Internal DDS traffic is often unauthenticated, while external traffic must be authenticated, authorized, rate-limited, and audited.

A **bridge** is any component that translates between a ROS 2 graph and an external system across a protocol, schema, timing, trust, or network boundary.

**Key Points**

- A bridge is a *boundary component*. Its job is translation plus enforcement of identity, schema, rate, and timing contracts.
- Keep bridges outside the hard real-time and safety-critical control path. A bridge may *request* behavior, but a local, authoritative safety layer decides what executes.
- Design an **external contract** (OpenAPI, AsyncAPI, Protobuf, JSON Schema) that is deliberately decoupled from internal ROS 2 message definitions, so internal refactors do not break external consumers.
- Map QoS intent explicitly. Silent QoS or reliability mismatches are a common cause of "bridge connected but no data."
- Behavior described here varies by ROS 2 distribution, RMW implementation, and package version. Validate each configuration in the target environment.

### Architectural Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="100%" role="img" font-family="sans-serif">
<title>Bridge Architecture Overview (svg_diagram)</title>
<rect x="0" y="0" width="920" height="470" fill="#ffffff" stroke="#999999" />
<text x="460" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Bridge Architecture Overview (svg_diagram)</text>
<rect x="20" y="60" width="230" height="360" rx="8" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="135" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">ROS 2 Robot / Edge</text>
<rect x="35" y="100" width="200" height="44" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="135" y="127" text-anchor="middle" font-size="12" fill="#111111">Sensors and drivers</text>
<rect x="35" y="155" width="200" height="44" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="135" y="182" text-anchor="middle" font-size="12" fill="#111111">Nav2 / perception nodes</text>
<rect x="35" y="210" width="200" height="44" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="135" y="237" text-anchor="middle" font-size="12" fill="#111111">ros2_control + safety controller</text>
<rect x="35" y="265" width="200" height="44" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="135" y="292" text-anchor="middle" font-size="12" fill="#111111">Diagnostics and lifecycle</text>
<rect x="35" y="360" width="200" height="45" rx="5" fill="#cfe0fa" stroke="#3b6fb6" />
<text x="135" y="380" text-anchor="middle" font-size="12" fill="#111111">DDS domain (RTPS)</text>
<text x="135" y="396" text-anchor="middle" font-size="11" fill="#111111">QoS, discovery, SROS 2</text>
<rect x="330" y="60" width="270" height="360" rx="8" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="465" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Bridge Layer (DMZ)</text>
<rect x="345" y="100" width="240" height="60" rx="5" fill="#ffffff" stroke="#c27c0e" />
<text x="465" y="125" text-anchor="middle" font-size="12" fill="#111111">Web adapters</text>
<text x="465" y="144" text-anchor="middle" font-size="11" fill="#111111">foxglove_bridge, rosbridge, REST, WebRTC</text>
<rect x="345" y="172" width="240" height="60" rx="5" fill="#ffffff" stroke="#c27c0e" />
<text x="465" y="197" text-anchor="middle" font-size="12" fill="#111111">Cloud adapters</text>
<text x="465" y="216" text-anchor="middle" font-size="11" fill="#111111">MQTT, Zenoh, DDS Router, gRPC, bag upload</text>
<rect x="345" y="244" width="240" height="60" rx="5" fill="#ffffff" stroke="#c27c0e" />
<text x="465" y="269" text-anchor="middle" font-size="12" fill="#111111">Legacy adapters</text>
<text x="465" y="288" text-anchor="middle" font-size="11" fill="#111111">ros1_bridge, OPC UA, Modbus, CAN, serial</text>
<rect x="345" y="326" width="240" height="80" rx="5" fill="#fde7c2" stroke="#c27c0e" />
<text x="465" y="350" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Cross-cutting concerns</text>
<text x="465" y="369" text-anchor="middle" font-size="11" fill="#111111">AuthN/AuthZ, schema validation,</text>
<text x="465" y="385" text-anchor="middle" font-size="11" fill="#111111">QoS mapping, rate limits, audit</text>
<rect x="680" y="60" width="220" height="100" rx="8" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="790" y="100" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Web Clients</text>
<text x="790" y="122" text-anchor="middle" font-size="11" fill="#111111">Dashboards, teleop UIs, mobile</text>
<rect x="680" y="190" width="220" height="100" rx="8" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="790" y="230" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Cloud Services</text>
<text x="790" y="252" text-anchor="middle" font-size="11" fill="#111111">IoT ingestion, storage, fleet APIs</text>
<rect x="680" y="320" width="220" height="100" rx="8" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="790" y="360" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Legacy Systems</text>
<text x="790" y="382" text-anchor="middle" font-size="11" fill="#111111">ROS 1, PLCs, WMS/ERP, fieldbus</text>
<line x1="250" y1="240" x2="328" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="330" y1="260" x2="252" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="600" y1="110" x2="678" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="600" y1="240" x2="678" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<line x1="600" y1="370" x2="678" y2="370" stroke="#333333" stroke-width="2" marker-end="url(#arr1)" />
<text x="460" y="450" text-anchor="middle" font-size="12" fill="#111111">Bidirectional translation: external requests become validated, bounded ROS 2 interactions</text>
</svg>

### Bridging Patterns

| Pattern | Intent | Typical Use |
| --- | --- | --- |
| **Protocol gateway** | Stateless translation between two wire protocols | WebSocket-to-DDS, MQTT-to-topic |
| **Edge aggregator** | Fan-in of many local streams, filtering, downsampling, batching before uplink | Warehouse gateway serving a robot fleet |
| **Store-and-forward (outbox)** | Persist messages locally and deliver when the link is up | Intermittent cellular or Wi-Fi |
| **Anti-corruption layer** | Isolate the ROS 2 domain model from a legacy or enterprise model | WMS/ERP, PLC register maps |
| **Strangler fig** | Incrementally replace a legacy component behind a bridge | ROS 1 to ROS 2 migration |
| **Digital twin / device shadow** | Cloud-side mirror of last-known robot state plus desired state | Fleet dashboards, command reconciliation |
| **Sidecar** | Bridge process deployed beside a workload, sharing its lifecycle | Containerized or Kubernetes edge deployments |
| **Router/mesh** | Transparent extension of the pub/sub graph across networks | Zenoh router, eProsima DDS Router |

### Boundary Design Principles

1. **Separate the contract from the implementation.** External consumers depend on a versioned schema, not on `.msg` files. Use additive-only evolution (new optional fields) and carry a `schema_version` in every envelope.
2. **Never place the bridge in the safety loop.** The bridge produces *bounded, expiring requests*. A local arbiter (for example a velocity smoother and safety controller) clamps, validates, and falls back to a safe state on timeout.
3. **Make failure modes explicit.** For each flow, define behavior on link loss, slow consumers, malformed input, and replay: drop, buffer, degrade, or stop.
4. **Allowlist, never bridge everything.** Wildcard bridging such as `--bridge-all-topics` or `topics_glob: [*]` is acceptable for development and a liability in production.
5. **Stamp at the source.** Preserve `header.stamp` from the originating sensor. Bridges that overwrite timestamps destroy temporal correctness for downstream fusion and analytics.
6. **Use SI units and ROS conventions internally.** REP-103 specifies meters, radians, seconds, and kilograms, with right-handed frames. REP-105 defines the `map`, `odom`, and `base_link` frame conventions. Convert units and frame conventions only at the adapter edge.
7. **Bound every queue.** Unbounded buffers convert network trouble into memory exhaustion.

### Quantitative Foundations

#### Bandwidth

For a stream with message size $s$ bytes at rate $f$ Hz, the required link rate is:

$$B = 8 \cdot f \cdot s \quad \text{(bits per second)}$$

A raw 1280×720 `rgb8` image has $s = 1280 \times 720 \times 3 = 2\,764\,800$ bytes. At 30 Hz:

$$B = 8 \times 30 \times 2\,764\,800 \approx 663.6\ \text{Mbit/s}$$

This is why raw images are never bridged to the web or cloud. Compressed images (JPEG), point cloud compression, or hardware-encoded H.264/H.265/AV1 over WebRTC reduce this by one to two orders of magnitude [Inference: exact ratios depend on content and codec settings].

#### End-to-End Latency Budget

$$L_{e2e} = L_{ser} + L_{queue} + L_{net} + L_{deser} + L_{app}$$

where the terms are serialization, queueing, network transit, deserialization, and application processing. Budgets should be set against a high percentile (p99), not the mean, because jitter dominates teleoperation quality.

#### Queue Sizing (Little's Law)

For a stable queue with arrival rate $\lambda$ and mean residence time $W$, the mean occupancy is:

$$L = \lambda W$$

Disk sizing for an offline outbox is $\text{bytes} = \lambda \cdot s \cdot T_{outage}$. For 50 msg/s at 400 B tolerating a 1 hour outage: $50 \times 400 \times 3600 = 72\,000\,000$ B, about 72 MB.

#### Reconnect Backoff with Full Jitter

$$T_n = U\left(0,\ \min\left(T_{max},\ T_0 \cdot 2^{n}\right)\right)$$

Jitter prevents fleets from reconnecting in lockstep after a broker or network outage (thundering herd).

#### Token-Bucket Rate Limiting

With bucket capacity $b$ and refill rate $r$ tokens per second:

$$N(t) = \min\left(b,\ N(t_0) + r\,(t - t_0)\right)$$

A message is admitted if $N \ge 1$, consuming one token. This permits short bursts while bounding the sustained rate.

#### Clock Offset Estimation

When a client sends at $t_0$, the server receives at $t_1$ and replies at $t_2$, and the client receives at $t_3$, the NTP-style estimates are:

$$\theta = \frac{(t_1 - t_0) + (t_2 - t_3)}{2}, \qquad \delta = (t_3 - t_0) - (t_2 - t_1)$$

where $\theta$ is the clock offset and $\delta$ is the round-trip delay. Command expiry (a TTL $\tau$) is only meaningful if clocks are synchronized (chrony, PTP/IEEE 1588), or if expiry is evaluated against a locally measured monotonic receive time.

#### Serial Availability

For a chain of $n$ dependent hops with availabilities $A_i$:

$$A = \prod_{i=1}^{n} A_i$$

Four hops at 99.9% each give $0.999^4 \approx 99.6\%$. Every added dependency lowers the achievable availability, which motivates local autonomy and store-and-forward.

#### Cloud Offload Break-Even

Offloading computation to the cloud is worthwhile only if:

$$\frac{s_{in}}{B_{up}} + RTT + T_{cloud} + \frac{s_{out}}{B_{down}} < T_{local}$$

If this inequality fails, or the link is unreliable, the robot must run a local fallback.

#### JavaScript Integer Precision

JSON numbers consumed by JavaScript are IEEE 754 doubles. Integers beyond $2^{53} - 1$ lose precision, so ROS `int64`/`uint64` fields (such as nanosecond timestamps) must be serialized as strings or split into seconds and nanoseconds.

### Web Bridging

#### Option Comparison

| Option | Transport | Strengths | Limitations |
| --- | --- | --- | --- |
| `rosbridge_suite` | WebSocket, JSON (optional CBOR/PNG compression) | Simple, language-agnostic JSON protocol; `roslibjs`, `roslibpy` clients | JSON overhead; weaker for high-rate binary data |
| `foxglove_bridge` | WebSocket, binary Foxglove protocol | Efficient, supports many message types, parameters, services, assets; native Foxglove tooling | Primarily oriented to visualization/debug tooling and Foxglove-protocol clients |
| Custom REST/gRPC gateway | HTTP/1.1, HTTP/2 | Stable external API, auth integrates with standard middleware | Must be written and maintained |
| WebRTC pipeline | SRTP media plus data channels | Low-latency adaptive video, NAT traversal | Needs signaling, STUN/TURN, an encoder pipeline |

#### rosbridge Protocol Essentials

The rosbridge v2 protocol exchanges JSON operations over a WebSocket. Common operations include `advertise`, `unadvertise`, `publish`, `subscribe`, `unsubscribe`, `call_service`, and `service_response`. Subscriptions accept `throttle_rate` (ms) and `queue_length` to bound rates. Action operations exist in recent ROS 2 releases of the suite [Unverified: availability depends on the installed version]. Because every message is JSON, `NaN`/`Inf` floats and large arrays are problem areas, and binary payloads should use compression options or be avoided.

#### Example: Launching Bridges Bound to Localhost

Bind bridge servers to the loopback interface and expose them only through an authenticated reverse proxy.

```python
# bridge_bringup.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    foxglove = Node(
        package="foxglove_bridge",
        executable="foxglove_bridge",
        name="foxglove_bridge",
        parameters=[{
            "port": 8765,
            "address": "127.0.0.1",          # reachable only via the reverse proxy
            "tls": False,                     # TLS terminated at the proxy
            "topic_whitelist": [
                "^/tf$", "^/tf_static$", "^/robot_state/.*",
                "^/camera/image_raw/compressed$",
            ],
            "send_buffer_limit": 10000000,    # bytes; slow clients drop data
            "max_qos_depth": 10,
        }],
    )
    rosbridge = Node(
        package="rosbridge_server",
        executable="rosbridge_websocket",
        name="rosbridge_websocket",
        parameters=[{
            "port": 9090,
            "address": "127.0.0.1",
            "topics_glob": "[/robot_state/*, /cmd_vel_web]",
            "services_glob": "[/get_status]",
            "params_glob": "[none]",
            "max_message_size": 10000000,
        }],
    )
    return LaunchDescription([foxglove, rosbridge])
```

Parameter names and glob syntax differ between package versions, so verify them against the installed release.

#### Example: Browser Client (roslibjs)

```javascript
import ROSLIB from "roslib";

// Exchange credentials for a short-lived, single-use ticket over HTTPS first.
// Avoid long-lived tokens in URLs because proxies and logs may record them.
const ros = new ROSLIB.Ros({ url: `wss://robots.example.com/ws/amr-07?ticket=${ticket}` });

ros.on("connection", () => console.log("connected"));
ros.on("error", (e) => console.error("ws error", e));
ros.on("close", () => scheduleReconnectWithJitter());

const battery = new ROSLIB.Topic({
  ros,
  name: "/robot_state/battery",
  messageType: "sensor_msgs/msg/BatteryState",
  throttle_rate: 500,   // ms: server-side rate reduction
  queue_length: 1,      // latest-wins for state topics
});
battery.subscribe((msg) => render(msg.percentage));

const cmd = new ROSLIB.Topic({
  ros,
  name: "/cmd_vel_web",
  messageType: "geometry_msgs/msg/Twist",
});
// Publish at a fixed rate; the robot-side watchdog stops motion if messages cease.
setInterval(() => {
  cmd.publish(new ROSLIB.Message({
    linear:  { x: 0.3, y: 0.0, z: 0.0 },
    angular: { x: 0.0, y: 0.0, z: 0.1 },
  }));
}, 100);
```

#### Example: REST Gateway with an Expiring Command Model

A gateway that owns an `rclpy` node must run the ROS executor on its own thread, never inside the web framework's event loop. The sample below keeps a bounded, expiring setpoint and republishes it at a fixed rate. If the web client stops sending, the gateway publishes zero velocity.

```python
import threading
import time
from contextlib import asynccontextmanager

import rclpy
from fastapi import Depends, FastAPI, HTTPException, Request
from geometry_msgs.msg import Twist
from pydantic import BaseModel, Field
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from rclpy.qos import HistoryPolicy, QoSProfile, ReliabilityPolicy
from sensor_msgs.msg import BatteryState

MAX_VX, MAX_WZ = 0.5, 1.0  # m/s, rad/s (SI units per REP-103)


class Setpoint(BaseModel):
    vx: float = Field(ge=-MAX_VX, le=MAX_VX)   # NaN fails these bounds
    wz: float = Field(ge=-MAX_WZ, le=MAX_WZ)
    ttl_ms: int = Field(ge=50, le=500)
    seq: int = Field(ge=0)                     # monotonically increasing per session


class GatewayNode(Node):
    def __init__(self):
        super().__init__("web_gateway")
        self._lock = threading.Lock()
        self._battery = None
        self._cmd = (0.0, 0.0)
        self._deadline = 0.0
        self._last_seq = -1
        self.create_subscription(
            BatteryState, "/battery_state", self._on_battery,
            QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=1,
                       reliability=ReliabilityPolicy.BEST_EFFORT))
        self._pub = self.create_publisher(Twist, "/cmd_vel_web", 10)
        self.create_timer(0.1, self._tick)     # 10 Hz keep-alive

    def _on_battery(self, msg):
        with self._lock:
            self._battery = (msg.percentage, msg.voltage, time.monotonic())

    def battery(self):
        with self._lock:
            return self._battery

    def set_setpoint(self, sp: Setpoint) -> bool:
        with self._lock:
            if sp.seq <= self._last_seq:
                return False                   # replayed or reordered request
            self._last_seq = sp.seq
            self._cmd = (sp.vx, sp.wz)
            self._deadline = time.monotonic() + sp.ttl_ms / 1000.0
        return True

    def _tick(self):
        with self._lock:
            live = time.monotonic() < self._deadline
            vx, wz = self._cmd if live else (0.0, 0.0)
        msg = Twist()
        msg.linear.x = vx
        msg.angular.z = wz
        self._pub.publish(msg)


@asynccontextmanager
async def lifespan(app: FastAPI):
    rclpy.init()
    node = GatewayNode()
    executor = MultiThreadedExecutor(num_threads=2)
    executor.add_node(node)
    thread = threading.Thread(target=executor.spin, daemon=True)
    thread.start()
    app.state.node = node
    yield
    executor.shutdown()
    node.destroy_node()
    rclpy.shutdown()
    thread.join(timeout=2.0)


app = FastAPI(lifespan=lifespan)


def require_teleop(request: Request):
    # Placeholder. In production, trust only identity headers set by the proxy
    # after JWT/mTLS validation, and check the "teleop" scope for this robot.
    if request.headers.get("x-scope") != "teleop":
        raise HTTPException(status_code=403, detail="missing scope")


@app.get("/v1/battery")
def get_battery(request: Request):
    data = request.app.state.node.battery()
    if data is None:
        raise HTTPException(status_code=503, detail="no data yet")
    pct, volt, t = data
    return {"percentage": pct, "voltage": volt,
            "age_ms": int((time.monotonic() - t) * 1000)}


@app.post("/v1/setpoint", dependencies=[Depends(require_teleop)])
def post_setpoint(sp: Setpoint, request: Request):
    if not request.app.state.node.set_setpoint(sp):
        raise HTTPException(status_code=409, detail="stale sequence number")
    return {"accepted": True}
```

**Output**

```json
{"percentage": 0.82, "voltage": 24.6, "age_ms": 120}
```

Returning `age_ms` makes data staleness visible to consumers instead of presenting old values as current.

#### Sequence: Authenticated Teleoperation Path

```mermaid
sequenceDiagram
    autonumber
    participant B as Browser Operator
    participant P as Reverse Proxy
    participant G as Gateway Node
    participant S as Velocity Safety Layer
    participant R as Base Controller
    B->>P: WSS upgrade with short-lived ticket
    P->>P: Validate ticket and scope
    P->>G: Forward WebSocket
    B->>G: setpoint vx wz ttl_ms seq
    G->>G: Schema validate, clamp, rate limit
    G->>S: Twist on cmd_vel_web at 10 Hz
    S->>S: Arbitrate, smooth, check watchdog
    S->>R: Twist on cmd_vel
    Note over G,S: If no valid setpoint within ttl, publish zero
```

#### Mapping Actions to REST

Actions are asynchronous by nature, so a web API should expose them as resources rather than blocking calls.

| ROS 2 Action Concept | HTTP/Web Mapping |
| --- | --- |
| Send goal | `POST /v1/missions` returns `202 Accepted` with a mission ID |
| Feedback | Server-Sent Events or WebSocket stream on `/v1/missions/{id}/events` |
| Result | `GET /v1/missions/{id}` returns status and result |
| Cancel | `POST /v1/missions/{id}/cancel` (idempotent) |
| Goal status | `status` field: `accepted`, `executing`, `succeeded`, `canceled`, `aborted` |

#### Video to the Browser

- **Compressed images over WebSocket** are simple, using `image_transport` compressed topics (JPEG), and are acceptable for monitoring at modest rates.
- **WebRTC** is preferred for low-latency video. A hardware or software encoder (H.264/VP8/AV1, via GStreamer or FFmpeg) feeds an RTP/WebRTC endpoint. A **signaling** channel (typically WebSocket or HTTPS) exchanges SDP offers/answers and ICE candidates. **STUN/TURN** servers (for example coturn) handle NAT traversal and relay. Data channels can carry low-rate control or telemetry, using unordered, no-retransmit mode for latest-wins semantics. Glass-to-glass latency of roughly 100–300 ms is commonly achievable [Inference: it varies with network, encoder tuning, and display pipeline].
- **Point clouds** should use compression (for example `point_cloud_transport` plugins) or server-side voxel downsampling before leaving the robot.

#### Reverse Proxy Hardening

```nginx
map $http_upgrade $connection_upgrade { default upgrade; '' close; }

limit_req_zone $binary_remote_addr zone=ws:10m rate=5r/s;

server {
    listen 443 ssl;
    server_name robots.example.com;
    ssl_certificate     /etc/ssl/robots.crt;
    ssl_certificate_key /etc/ssl/robots.key;

    location /ws/ {
        auth_request /auth;                 # validates ticket/JWT before the upgrade
        limit_req zone=ws burst=20 nodelay;
        proxy_pass http://127.0.0.1:8765;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;
        proxy_read_timeout 60s;
        proxy_send_timeout 60s;
    }
}
```

### Cloud Bridging

#### Transport Selection

| Transport | Best For | Considerations |
| --- | --- | --- |
| **MQTT** (3.1.1 / 5) | Telemetry and commands over unreliable links; managed IoT brokers | Small headers, QoS 0/1/2, retained messages, Last Will, v5 message expiry; payload size limits are broker-specific [Unverified: check provider quotas] |
| **Kafka / streaming** | High-volume ingestion, replay, analytics pipelines | Needs stable connectivity; typically fed by an edge aggregator |
| **gRPC (HTTP/2)** | Bidirectional streaming, cloud offload, strongly typed APIs | Deadlines, flow control, and Protobuf schemas; requires a custom bridge |
| **HTTPS batch** | Periodic uploads, mission logs | Simple; high latency |
| **Object storage upload** | `rosbag2` recordings (MCAP), maps, models | Resumable multipart uploads; trigger post-processing on arrival |
| **Zenoh / DDS Router** | Extending the ROS graph transparently across sites | Router topology and security configuration |

#### Topic and Payload Design for MQTT

- Use a hierarchical topic namespace: `fleet/{site}/{robot_id}/telemetry/{stream}` for uplink and `fleet/{site}/{robot_id}/cmd/{command}` for downlink. This enables broker-side authorization with per-robot topic prefixes.
- Wrap every message in an **envelope**: `id` (UUID), `robot`, `seq`, `stamp_ns`, `type`, `schema_version`, `data`.
- Prefer compact encodings (Protobuf, CBOR, or compressed JSON with zstd) for high-volume streams. Keep JSON for low-rate or human-inspected streams.
- Split oversized payloads, since brokers enforce maximum message sizes.

#### QoS Mapping Across Boundaries

| ROS 2 Intent | MQTT | WebSocket (TCP) | WebRTC Data Channel |
| --- | --- | --- | --- |
| `RELIABLE`, events | QoS 1 with dedupe by `id`; QoS 2 for exactly-once at higher cost | Reliable but subject to head-of-line blocking | Reliable, ordered channel |
| `BEST_EFFORT`, sensor streams | QoS 0 | Application-level drop or latest-wins | Unordered, `maxRetransmits=0` |
| `TRANSIENT_LOCAL`, latched state | Retained message | Cache and replay on subscribe | Replay on channel open |
| `LIVELINESS` | Keepalive plus Last Will and Testament | Ping/pong | Heartbeat messages |
| `DEADLINE` | Application-level staleness check | Same | Same |
| `LIFESPAN` | MQTT v5 message expiry interval | `ttl_ms` field | `ttl_ms` field |

A bridge subscription must also be QoS-compatible with the local publishers. For high-rate sensor topics, subscribe with a best-effort profile such as `qos_profile_sensor_data`, because a reliable subscriber cannot match a best-effort publisher. For latched topics such as `/tf_static` and `/robot_description`, use `TRANSIENT_LOCAL` durability so late-joining bridges receive the last value.

#### Example: Store-and-Forward MQTT Uplink

This node persists every outgoing message to a local SQLite outbox (WAL mode), publishes with MQTT QoS 1, and deletes a row only after the broker acknowledges it. Delivery is therefore at-least-once, and the cloud consumer must be an **idempotent receiver** that deduplicates on `id`.

```python
import json
import math
import sqlite3
import threading
import time
import uuid

import paho.mqtt.client as mqtt
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from rosidl_runtime_py.convert import message_to_ordereddict
from sensor_msgs.msg import BatteryState

MAX_ROWS = 200_000


def sanitize(obj):
    """Replace NaN/Inf (invalid in strict JSON) with None."""
    if isinstance(obj, float) and not math.isfinite(obj):
        return None
    if isinstance(obj, dict):
        return {k: sanitize(v) for k, v in obj.items()}
    if isinstance(obj, (list, tuple)):
        return [sanitize(v) for v in obj]
    return obj


class CloudUplink(Node):
    def __init__(self):
        super().__init__("cloud_uplink")
        self.robot_id = self.declare_parameter("robot_id", "amr-07").value
        host = self.declare_parameter("broker_host", "mqtt.example.com").value
        self._seq = 0
        self._lock = threading.RLock()
        self._inflight = {}                      # mqtt mid -> outbox row id
        self._db = sqlite3.connect("/var/lib/uplink/outbox.db", check_same_thread=False)
        self._db.execute("PRAGMA journal_mode=WAL")
        self._db.execute(
            "CREATE TABLE IF NOT EXISTS outbox ("
            "id TEXT PRIMARY KEY, topic TEXT NOT NULL, "
            "payload TEXT NOT NULL, created REAL NOT NULL)")
        self._db.commit()

        # paho-mqtt 2.x requires a callback API version; 1.x differs.
        self._mqtt = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=self.robot_id)
        self._mqtt.tls_set(ca_certs="/etc/uplink/ca.pem",
                           certfile="/etc/uplink/device.pem",
                           keyfile="/etc/uplink/device.key")
        self._mqtt.will_set(f"fleet/{self.robot_id}/status",
                            b'{"online": false}', qos=1, retain=True)
        self._mqtt.on_publish = self._on_publish
        self._mqtt.reconnect_delay_set(min_delay=1, max_delay=60)
        self._mqtt.connect_async(host, 8883, keepalive=30)
        self._mqtt.loop_start()

        self.create_subscription(BatteryState, "/battery_state",
                                 self._on_battery, qos_profile_sensor_data)
        self.create_timer(1.0, self._drain)

    def _enqueue(self, suffix, type_name, msg):
        self._seq += 1
        env = {
            "id": str(uuid.uuid4()), "robot": self.robot_id, "seq": self._seq,
            "type": type_name, "schema_version": 1,
            "stamp_ns": self.get_clock().now().nanoseconds,
            "data": sanitize(message_to_ordereddict(msg)),
        }
        topic = f"fleet/{self.robot_id}/telemetry/{suffix}"
        with self._lock:
            self._db.execute("INSERT INTO outbox VALUES (?,?,?,?)",
                             (env["id"], topic, json.dumps(env, allow_nan=False), time.time()))
            self._db.commit()

    def _on_battery(self, msg):
        self._enqueue("battery", "sensor_msgs/msg/BatteryState", msg)

    def _drain(self):
        with self._lock:
            # Bound disk usage: drop the oldest rows beyond the cap.
            self._db.execute(
                "DELETE FROM outbox WHERE id IN (SELECT id FROM outbox "
                "ORDER BY created ASC LIMIT max(0, (SELECT count(*) FROM outbox) - ?))",
                (MAX_ROWS,))
            self._db.commit()
            if not self._mqtt.is_connected():
                return
            rows = self._db.execute(
                "SELECT id, topic, payload FROM outbox ORDER BY created LIMIT 200").fetchall()
            pending = set(self._inflight.values())
            for row_id, topic, payload in rows:
                if row_id in pending:
                    continue
                info = self._mqtt.publish(topic, payload, qos=1)
                self._inflight[info.mid] = row_id

    def _on_publish(self, client, userdata, mid, reason_code, properties):
        with self._lock:
            row_id = self._inflight.pop(mid, None)
            if row_id is not None:
                self._db.execute("DELETE FROM outbox WHERE id = ?", (row_id,))
                self._db.commit()


def main():
    rclpy.init()
    node = CloudUplink()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

Committing to flash storage per message can wear SD cards. For high rates, batch inserts or use a RAM-backed buffer with periodic flush, trading durability for lifetime.

#### Connection State Machine

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting: backoff timer fires
    Connecting --> Connected: TLS and auth succeed
    Connecting --> Disconnected: failure
    Connected --> Draining: outbox not empty
    Draining --> Connected: outbox empty
    Connected --> Disconnected: link lost or keepalive timeout
    Draining --> Disconnected: link lost
```

#### Commands from the Cloud

Downlink commands cross from a less-trusted to a more-trusted domain and need stricter handling than telemetry:

- **Authenticate and authorize** per robot and per command type (broker ACLs scoped to `fleet/{robot_id}/cmd/#`).
- **Expire**: every command carries `issued_at` and `ttl_ms`. Reject expired commands, using clock-offset-aware checks.
- **Deduplicate and order**: use a per-session `seq` and an idempotency key so retries do not repeat actions.
- **Acknowledge explicitly**: publish a command-result message so the cloud can reconcile desired versus actual state (the device-shadow pattern).
- **Validate against the robot's current state**: a cloud "go" command must still pass local checks for safety and mode.

#### Extending the Graph Across Networks

**Discovery configuration.** Where multicast is unavailable, use unicast discovery. Recent ROS 2 distributions provide environment variables for this:

```bash
export ROS_DOMAIN_ID=42
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET      # SUBNET | LOCALHOST | OFF | SYSTEM_DEFAULT
export ROS_STATIC_PEERS="10.0.0.5;10.0.0.6"      # semicolon-separated peer addresses
```

With Fast DDS, a **Discovery Server** replaces multicast discovery:

```bash
# Server host
fastdds discovery --server-id 0 --ip-address 0.0.0.0 --port 11811

# Client hosts
export ROS_DISCOVERY_SERVER="10.0.0.5:11811"
# For CLI tools such as ros2 topic list to see the full graph:
export ROS_SUPER_CLIENT=True
```

**Zenoh.** `rmw_zenoh_cpp` replaces DDS as the middleware, with a router process providing discovery and WAN connectivity. `zenoh-bridge-ros2dds` instead attaches to an existing DDS-based graph. Availability and maturity of `rmw_zenoh_cpp` vary by distribution [Unverified: confirm the support tier for the target release].

```bash
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd          # router
# Optional per-process configuration:
export ZENOH_ROUTER_CONFIG_URI=/etc/zenoh/router.json5
export ZENOH_SESSION_CONFIG_URI=/etc/zenoh/session.json5
```

An example `zenoh-bridge-ros2dds` configuration with namespacing, an allowlist, and rate caps (key names follow the project's documented schema and may change between versions [Unverified]):

```json5
{
  plugins: {
    ros2dds: {
      domain: 0,
      namespace: "/amr07",
      allow: {
        publishers:  ["/robot_state/.*", "/tf", "/tf_static"],
        subscribers: ["/cmd_vel_web"],
      },
      pub_max_frequencies: ["/robot_state/.*=10"],
    },
  },
  mode: "client",
  connect: { endpoints: ["tls/zenoh.example.com:7447"] },
}
```

**eProsima DDS Router** bridges DDS domains and WAN links using participants such as local, WAN, and discovery-server types. The configuration schema is version-specific [Unverified], so treat the following as a structural sketch:

```yaml
version: v3.0
allowlist:
  - name: "rt/telemetry/*"       # ROS 2 topics carry an "rt/" prefix at the DDS level
participants:
  - name: robot_domain
    kind: local
    domain: 7
  - name: wan_uplink
    kind: wan
    connection-addresses:
      - ip: "203.0.113.10"
        port: 11800
        transport: tcp
```

#### Recording and Shipping Data

```bash
ros2 bag record -s mcap \
  --max-bag-duration 300 \
  --compression-mode file --compression-format zstd \
  /tf /tf_static /robot_state/battery /scan
```

Shipping logs to object storage with resumable multipart uploads, then triggering processing on arrival, decouples heavy offline analytics from live links. Segmenting bags by duration or size bounds the cost of a failed upload.

#### Cloud Offload with Graceful Degradation

For remote inference or planning (via gRPC or HTTPS), apply the offload break-even inequality at run time. Enforce per-request deadlines, measure RTT continuously, and fall back to a local model or conservative behavior when the link degrades. The robot must remain safe and useful with zero cloud connectivity. Managed robotics services from cloud vendors change over time, so check the current availability of any managed service before depending on it [Unverified].

### Legacy Bridging

#### ROS 1 Interoperability

**`ros1_bridge`** translates topics and services between ROS 1 Noetic and ROS 2. ROS 1 Noetic reached end of life in May 2025, so a bridge is a migration aid, not a destination.

```bash
# Terminal 1: ROS 1 master
source /opt/ros/noetic/setup.bash
roscore

# Terminal 2: dynamic bridge (source ROS 1 first, then ROS 2)
source /opt/ros/noetic/setup.bash
source /opt/ros/<ros2_distro>/setup.bash
export ROS_MASTER_URI=http://localhost:11311
ros2 run ros1_bridge dynamic_bridge          # bridges topics with a matching publisher/subscriber pair on both sides
ros2 run ros1_bridge dynamic_bridge --bridge-all-topics   # development only
```

For a fixed allowlist, a parameter-driven bridge reads its topic list from parameters (invocation details differ across releases [Unverified]):

```yaml
topics:
  - topic: /legacy/odom
    type: nav_msgs/msg/Odometry
    queue_size: 10
```

**Custom messages** require building `ros1_bridge` from source in a workspace that contains both the ROS 1 and ROS 2 versions of the interface packages. A mapping rule file is needed when the message names differ between the two systems.

**Migration with the strangler fig pattern:**

1. Place the bridge between the ROS 1 and ROS 2 subsystems.
2. Port one node or subsystem at a time, such as drivers, then perception, then planning.
3. Remove bridged topics as each consumer and producer migrates.
4. Retire the bridge when no ROS 1 nodes remain.

Watch for differences in time and duration types, latched-topic semantics (ROS 1 latching versus ROS 2 `TRANSIENT_LOCAL`), `tf` versus `tf2` conventions, and single-process nodelet assumptions.

#### Industrial and Field Protocols

| Protocol | Layer | Typical ROS 2 Integration |
| --- | --- | --- |
| **OPC UA** | Industrial information model over TCP | Adapter node using an OPC UA client library; subscriptions map to topics |
| **Modbus TCP/RTU** | Register-based polling | Polling node with a register-mapping file |
| **EtherCAT** | Real-time fieldbus | `ros2_control` hardware interface with a real-time master |
| **CAN / CANopen** | Vehicle and drive buses | `ros2_canopen` or SocketCAN-based drivers |
| **PROFINET / EtherNet/IP** | PLC networks | Usually via a gateway or OPC UA server on the PLC |
| **Serial (RS-232/485)** | Point-to-point | Driver node with framing, CRC, and timeouts |
| **MQTT Sparkplug B** | Industrial MQTT payload convention | Adapter mapping Sparkplug metrics to ROS 2 interfaces |

For anything in the real-time actuation path (drives, EtherCAT slaves), implement a **`ros2_control` hardware interface** (`SystemInterface`), which executes `read()` and `write()` at the controller-manager rate. Reserve ordinary adapter nodes for non-real-time integration such as status, configuration, and supervisory signals. Emergency stops and safety interlocks must remain on safety-rated hardware (safety PLC or safety I/O) and must never depend on a ROS 2 bridge.

#### The Anti-Corruption Layer

Legacy systems embed their own models: integer register scaling, vendor-specific enumerations, local timestamps, and implicit units. An **anti-corruption layer** keeps those models from leaking into the ROS 2 graph. A well-built adapter has these responsibilities:

- **Decode** raw bytes to typed values (endianness, word order, signedness).
- **Scale** to SI units (for example, 0.1 °C resolution in an `int16` register).
- **Validate** ranges and rate-of-change, and flag stale or implausible readings.
- **Timestamp** at acquisition, and document that protocols such as Modbus carry no source timestamp.
- **Report health** through `diagnostic_msgs` rather than silently publishing stale values.
- **Reconnect** with backoff, using bounded timeouts on every blocking call.

#### Example: Modbus TCP Adapter

Point definitions live in a mapping file, which keeps the register map outside the code.

```yaml
# plc_map.yaml
points:
  oven_temp:
    kind: temperature
    address: 100
    count: 1
    type: int16
    scale: 0.1        # 0.1 degC per count
    offset: 0.0
    min: -20.0
    max: 400.0
```

```python
import struct

import rclpy
import yaml
from pymodbus.client import ModbusTcpClient
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from sensor_msgs.msg import Temperature


def decode(regs, dtype, word_swap=False):
    """Decode 16-bit Modbus registers (big-endian) to a Python number."""
    if dtype in ("int32", "uint32", "float32"):
        hi, lo = (regs[1], regs[0]) if word_swap else (regs[0], regs[1])
        raw = struct.pack(">HH", hi, lo)
        return struct.unpack({"int32": ">i", "uint32": ">I", "float32": ">f"}[dtype], raw)[0]
    raw = struct.pack(">H", regs[0])
    return struct.unpack({"int16": ">h", "uint16": ">H"}[dtype], raw)[0]


class PlcBridge(Node):
    def __init__(self):
        super().__init__("plc_bridge")
        host = self.declare_parameter("host", "192.168.10.20").value
        port = self.declare_parameter("port", 502).value
        self._unit = self.declare_parameter("unit_id", 1).value
        hz = self.declare_parameter("poll_hz", 5.0).value
        mapping_file = self.declare_parameter("mapping_file", "plc_map.yaml").value
        with open(mapping_file) as f:
            self._points = yaml.safe_load(f)["points"]

        self._client = ModbusTcpClient(host, port=port, timeout=0.5)   # bounded I/O time
        self._pubs = {
            name: self.create_publisher(Temperature, f"plc/{name}", 10)
            for name, p in self._points.items() if p["kind"] == "temperature"
        }
        # Blocking I/O runs in its own callback group so other callbacks are not starved.
        self.create_timer(1.0 / hz, self._poll,
                          callback_group=MutuallyExclusiveCallbackGroup())

    def _read(self, address, count):
        # The keyword for the unit/slave id differs across pymodbus releases.
        return self._client.read_holding_registers(address, count=count, slave=self._unit)

    def _poll(self):
        if not self._client.connected and not self._client.connect():
            self.get_logger().warning("PLC connect failed", throttle_duration_sec=5.0)
            return
        for name, p in self._points.items():
            try:
                rr = self._read(p["address"], p["count"])
                if rr.isError():
                    raise IOError(str(rr))
                raw = decode(rr.registers, p["type"], p.get("word_swap", False))
            except Exception as exc:
                self.get_logger().warning(f"{name}: {exc}", throttle_duration_sec=5.0)
                self._client.close()          # force a clean reconnect next cycle
                return
            value = raw * p.get("scale", 1.0) + p.get("offset", 0.0)
            if not (p["min"] <= value <= p["max"]):
                self.get_logger().warning(f"{name}: out of range ({value})",
                                          throttle_duration_sec=5.0)
                continue                      # do not publish implausible data
            msg = Temperature()
            msg.header.stamp = self.get_clock().now().to_msg()   # acquisition time
            msg.header.frame_id = name
            msg.temperature = float(value)    # degrees Celsius
            msg.variance = 0.0                # 0.0 means variance unknown per sensor_msgs
            self._pubs[name].publish(msg)


def main():
    rclpy.init()
    node = PlcBridge()
    executor = MultiThreadedExecutor(num_threads=2)
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

#### Enterprise Systems (REST, SOAP, Databases)

Treat WMS, ERP, and MES systems as **asynchronous partners**. A mission-dispatch service should:

1. Accept work items from the enterprise API (queue them durably).
2. Translate them to ROS 2 action goals through an anti-corruption layer.
3. Report status back using the **outbox pattern** (write status changes and outgoing events in one local transaction, then publish reliably).
4. Route unprocessable messages to a **dead-letter queue** for inspection instead of blocking the pipeline.

Synchronous calls from inside a ROS callback to a slow enterprise API will stall the executor, so isolate them in worker threads or separate processes with timeouts and circuit breakers.

### Message and Schema Mapping

ROS 2 interfaces are defined in `.msg`, `.srv`, and `.action` files that are converted to IDL and serialized on the wire with CDR (Common Data Representation). External systems use other models, so every bridge defines a mapping.

| ROS 2 Type | JSON | Protobuf | OPC UA |
| --- | --- | --- | --- |
| `bool` | `true`/`false` | `bool` | `Boolean` |
| `int32` | number | `int32` | `Int32` |
| `int64` / `uint64` | string (JavaScript precision limit) | `int64` / `uint64` | `Int64` / `UInt64` |
| `float32` / `float64` | number; `NaN`/`Inf` need a policy (null or string) | `float` / `double` | `Float` / `Double` |
| `string` | string | `string` | `String` |
| `uint8[]` | base64 string, or CBOR bytes | `bytes` | `ByteString` |
| `builtin_interfaces/Time` | `{sec, nanosec}` or RFC 3339 string | `google.protobuf.Timestamp` | `DateTime` (100 ns ticks) |
| Nested message | object | nested message | `Structure` / `ExtensionObject` |

Guidelines:

- **Version the contract**, and evolve it by adding optional fields only. Renaming or retyping a field is a breaking change that needs a new major version.
- **Do not leak internal message types** into public APIs. Maintain explicit mapping code with unit tests.
- Recent ROS 2 distributions attach **type hashes** to type descriptions to detect interface mismatches between peers [Unverified: availability and exact format depend on the distribution]. External schemas need their own compatibility checks, for example a schema registry.
- Large messages (images, point clouds, maps) must be compressed, downsampled, or chunked. At the DDS level, check fragmentation, maximum message size, and asynchronous publishing or flow-controller settings of the chosen RMW.

### Security Boundaries

#### Trust Zones and Conduits

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 930 320" width="100%" role="img" font-family="sans-serif">
<title>Trust Zones and Conduits (svg_diagram)</title>
<rect x="0" y="0" width="930" height="320" fill="#ffffff" stroke="#999999" />
<text x="465" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Trust Zones and Conduits (svg_diagram)</text>
<rect x="20" y="55" width="170" height="170" rx="8" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="105" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Zone 0</text>
<text x="105" y="105" text-anchor="middle" font-size="12" fill="#111111">Safety and real-time</text>
<text x="105" y="135" text-anchor="middle" font-size="11" fill="#111111">E-stop, safety PLC,</text>
<text x="105" y="152" text-anchor="middle" font-size="11" fill="#111111">motor drives, fieldbus</text>
<rect x="260" y="55" width="170" height="170" rx="8" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="345" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Zone 1</text>
<text x="345" y="105" text-anchor="middle" font-size="12" fill="#111111">Robot application</text>
<text x="345" y="135" text-anchor="middle" font-size="11" fill="#111111">ROS 2 graph, DDS,</text>
<text x="345" y="152" text-anchor="middle" font-size="11" fill="#111111">SROS 2 enclaves</text>
<rect x="500" y="55" width="170" height="170" rx="8" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="585" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Zone 2</text>
<text x="585" y="105" text-anchor="middle" font-size="12" fill="#111111">Bridge DMZ</text>
<text x="585" y="135" text-anchor="middle" font-size="11" fill="#111111">Gateways, proxies,</text>
<text x="585" y="152" text-anchor="middle" font-size="11" fill="#111111">validation, audit</text>
<rect x="740" y="55" width="170" height="170" rx="8" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="825" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Zone 3</text>
<text x="825" y="105" text-anchor="middle" font-size="12" fill="#111111">Internet / cloud / enterprise</text>
<text x="825" y="135" text-anchor="middle" font-size="11" fill="#111111">Browsers, brokers,</text>
<text x="825" y="152" text-anchor="middle" font-size="11" fill="#111111">fleet and ERP services</text>
<line x1="190" y1="140" x2="258" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="430" y1="140" x2="498" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="670" y1="140" x2="738" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<text x="224" y="130" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">C1</text>
<text x="464" y="130" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">C2</text>
<text x="704" y="130" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">C3</text>
<text x="20" y="255" font-size="12" fill="#111111">C1: hardwired or safety-rated I/O, no IP routing into the safety zone</text>
<text x="20" y="274" font-size="12" fill="#111111">C2: allowlisted topics only, SROS 2 permissions, schema-checked, rate-limited</text>
<text x="20" y="293" font-size="12" fill="#111111">C3: mTLS and OAuth2/JWT, per-robot ACLs, audit logging, command signing and expiry</text>
</svg>

This follows the zones-and-conduits approach used in industrial security frameworks such as IEC 62443: group assets by trust level and force all cross-zone traffic through explicit, inspected conduits.

#### SROS 2 for the Internal Graph

**SROS 2** applies DDS Security (authentication, access control, encryption) to ROS 2 nodes through a keystore of certificates and signed permission documents. Each node or group of nodes runs inside an *enclave* with its own identity.

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /bridge/web_gateway
ros2 security create_permission ~/sros2_keystore /bridge/web_gateway policies/web_gateway.policy.xml

export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run my_pkg gateway --ros-args --enclave /bridge/web_gateway
```

```xml
<policy version="0.2.0">
  <enclaves>
    <enclave path="/bridge/web_gateway">
      <profiles>
        <profile ns="/" node="web_gateway">
          <topics publish="ALLOW"><topic>cmd_vel_web</topic></topics>
          <topics subscribe="ALLOW"><topic>battery_state</topic></topics>
        </profile>
      </profiles>
    </enclave>
  </enclaves>
</policy>
```

With this policy, a compromised or misconfigured gateway cannot publish to `/cmd_vel` directly or read unrelated topics, because the enclave's permissions simply do not grant it.

#### External Identity and Authorization

- **Users** authenticate through OAuth2/OIDC. Issue short-lived tokens with scopes such as `telemetry:read` and `teleop:robot-07`.
- **Robots** authenticate to brokers and gateways with per-device X.509 certificates (mTLS), provisioned and rotated through a device registry. Robots without a reliable real-time clock may fail certificate validation after a power cycle, so plan time synchronization at boot.
- **Authorization** should be enforced at the broker or proxy (topic ACLs, per-robot scopes) *and* re-checked at the gateway.
- **Commands** from the cloud should be signed or delivered over an authenticated channel, with expiry and sequence numbers to defeat replay.

#### Threat Model Summary (STRIDE)

| Threat | Bridge Example | Mitigation |
| --- | --- | --- |
| **Spoofing** | Fake operator or robot identity | mTLS, OIDC, device certificates, short-lived tickets |
| **Tampering** | Modified commands in transit or malformed payloads | TLS, command signing, schema validation, range clamping |
| **Repudiation** | Unattributed teleop action | Structured audit logs with user, robot, command ID, and time |
| **Information disclosure** | Camera feeds or maps leaking | Topic allowlists, per-robot ACLs, encryption in transit and at rest |
| **Denial of service** | Flooding a gateway or slow-consumer buildup | Rate limits, bounded queues, connection quotas, send-buffer limits |
| **Elevation of privilege** | Web client reaching internal topics or services | Allowlists, SROS 2 permissions, bridge on a separate identity, no wildcard bridging |

**Operational rules:**

- Do not expose an unauthenticated `rosbridge` or `foxglove_bridge` port to an untrusted network.
- Validate input at the bridge (JSON Schema or Pydantic models) *and* clamp values at the robot-side safety layer.
- Apply a **dead-man watchdog**: if no valid command arrives within $T_{wd}$, output zero. A common rule of thumb is $T_{wd} \approx 3\text{–}5$ command periods [Inference: tune per platform and hazard analysis].
- Log security-relevant events (auth failures, rejected commands, permission denials) without logging secrets or raw sensor payloads.

### Reliability and Resilience Patterns

| Pattern | Purpose | Notes |
| --- | --- | --- |
| **Reconnect with jittered backoff** | Avoid reconnect storms | Use the full-jitter formula; cap the maximum delay |
| **Store-and-forward outbox** | Survive outages | Bound size; drop policy such as oldest-first for telemetry |
| **Idempotent receiver** | Safe at-least-once delivery | Dedupe on message `id` or `(robot, seq)` |
| **Latest-wins state** | Avoid stale backlog | Use `KEEP_LAST` depth 1 or throttled subscriptions for state topics |
| **Lossless events** | Preserve discrete occurrences | Use `RELIABLE`, bounded persistence, and acknowledgements |
| **Backpressure and shedding** | Protect memory and links | Per-client send buffers; drop or downsample for slow consumers |
| **Circuit breaker** | Isolate failing dependencies | Open after repeated failures; probe periodically |
| **Heartbeat / liveliness** | Detect half-open connections | Keepalive intervals shorter than NAT idle timeouts (often tens of seconds to minutes [Inference]) |
| **Command TTL and watchdog** | Fail safe on link loss | Local arbiter outputs a safe state on expiry |
| **Dead-letter queue** | Quarantine poison messages | Alert on growth |

**Time handling:**

- Use ROS time consistently, and honor `use_sim_time` in simulation. Mixing wall time and sim time is a frequent source of bridge bugs.
- Synchronize robot clocks with chrony (NTP) or PTP so that timestamps and TTLs are comparable across systems.
- Compute and log clock offset $\theta$ for diagnostics when commands are rejected as "expired."

### Deployment and Operations

**Process management:**

- Run bridges as **lifecycle (managed) nodes** where possible so configuration, activation, and deactivation are explicit and supervisable.
- Supervise with systemd or an orchestrator, with restart limits and health checks.
- Containerize adapters with pinned dependencies. For containers, plan the DDS networking explicitly: host networking, or a discovery server and unicast peers, instead of relying on multicast across bridge networks.
- On Kubernetes, DDS multicast is generally unavailable across pods and nodes, so use a router (Zenoh, DDS Router) or discovery server for cross-node graphs.

**Observability:**

- Publish diagnostics (`diagnostic_updater`) for connection state, queue depth, drop counters, and last-success timestamps.
- Export metrics (message rates, latencies, error counts, outbox size) to a metrics system, and propagate a correlation ID from external request to ROS goal to result.
- Use `ros2 topic hz`, `ros2 topic bw`, and `ros2 topic delay` for quick checks, and Foxglove or MCAP recordings for deeper analysis.

**Testing:**

| Test | Technique |
| --- | --- |
| Unit | Decode/scale functions, schema mappers, validators |
| Contract | JSON Schema or Protobuf compatibility checks in CI |
| Integration | `launch_testing` with a simulated PLC (for example a Modbus simulator) or a local MQTT broker |
| Fault injection | Kill the broker, drop the link, send malformed and out-of-range payloads |
| Network impairment | Emulate latency, jitter, and loss |
| Load | Many simulated web clients and robots, with slow-consumer scenarios |

```bash
# Emulate a poor WAN link on an interface (requires root; remove after testing)
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms loss 1%
sudo tc qdisc del dev eth0 root
```

### Selecting a Bridge

```mermaid
flowchart TD
    A["New integration need"] --> B{"Consumer type"}
    B -->|"Browser UI"| C{"Primary data"}
    C -->|"Visualization and debugging"| D["foxglove_bridge"]
    C -->|"Custom web app with JSON"| E["rosbridge_suite or REST gateway"]
    C -->|"Low latency video"| F["WebRTC with hardware encoder"]
    B -->|"Cloud backend"| G{"Link quality"}
    G -->|"Intermittent WAN"| H["Store and forward plus MQTT or Kafka"]
    G -->|"Stable WAN, many robots"| I["Zenoh router or DDS Router"]
    B -->|"Legacy system"| J{"Legacy type"}
    J -->|"ROS 1"| K["ros1_bridge with strangler migration"]
    J -->|"PLC or fieldbus"| L["ros2_control interface or protocol adapter node"]
    J -->|"Enterprise REST or SOAP"| M["Anti-corruption layer service"]
```

### Reference Scenario: Warehouse AMR Fleet

A fleet of autonomous mobile robots (AMRs) runs Nav2 on each robot. An **edge gateway** at each site aggregates telemetry and holds the site-level outbox. Components:

1. **On the robot**: ROS 2 graph with SROS 2 enclaves; a local safety controller owns the final `cmd_vel`; a lifecycle-managed MQTT uplink publishes batched, compressed telemetry using the store-and-forward pattern.
2. **Site edge**: a Zenoh router or discovery server provides unicast discovery between robots and the gateway. An OPC UA client adapter reads door and elevator PLC state and requests access through a PLC-owned handshake. Safety signals remain hardwired.
3. **Cloud**: an MQTT broker with per-robot ACLs; a stream processor deduplicates on `id`; a device-shadow store reconciles desired versus reported state; bag uploads land in object storage for offline analysis.
4. **Enterprise**: the WMS issues orders through a REST API. A mission service converts them to action goals through an anti-corruption layer and writes status through an outbox.
5. **Web**: operators open dashboards served through an authenticated reverse proxy. Live visualization uses `foxglove_bridge` bound to loopback behind the proxy, and supervised teleoperation goes through the expiring-setpoint gateway.

Design consequences: the fleet continues to operate if the WAN fails (local autonomy plus outbox), no external command can bypass the safety controller, and each external integration can be changed without touching the navigation stack.

### Common Pitfalls

1. **Blocking the ROS executor** with synchronous HTTP, database, or Modbus calls. Use worker threads, separate callback groups, timeouts, or separate processes.
2. **Running `rclpy` spin and an async web server on one thread.** Run the executor on a dedicated thread, as in the gateway example.
3. **Unbounded queues** in bridge code, client send buffers, or outboxes.
4. **Silent QoS incompatibility**: a reliable subscriber paired with a best-effort publisher receives nothing. Verify with `ros2 topic info --verbose`.
5. **`NaN`/`Inf` in JSON** and **64-bit integers in JavaScript** corrupting data.
6. **Relying on multicast** across VPNs, clouds, and containers.
7. **Bridging everything** in production (`--bridge-all-topics`, wildcard globs).
8. **Overwriting timestamps** in the bridge instead of preserving the source stamp.
9. **Putting a bridge in the safety path**, or letting a remote command bypass local arbitration.
10. **Mixing time bases** (wall time versus ROS sim time) or comparing command expiry across unsynchronized clocks.
11. **Underestimating message size**: raw images and point clouds saturate links and trigger DDS fragmentation problems.
12. **Idle connection drops** from NAT or carrier gateways when keepalives are longer than the idle timeout.
13. **Certificate expiry or clock skew on robots** breaking mTLS after reboot.
14. **Version drift**: parameter names, YAML schemas, and package behavior differ across distributions, so pin versions and test upgrades.

### Design Checklist

- [ ] External contract defined, versioned, and decoupled from internal `.msg` types
- [ ] Per-flow QoS and reliability mapping documented
- [ ] Allowlists for topics, services, and actions in every bridge
- [ ] Identity (mTLS/OIDC), authorization scopes, and audit logging in place
- [ ] Commands carry TTL, sequence number, and idempotency key
- [ ] Local safety arbiter and watchdog independent of any bridge
- [ ] Bounded queues, rate limits, and drop policies for each stream
- [ ] Store-and-forward and idempotent receivers for lossy links
- [ ] Clock synchronization and timestamp-at-source policy
- [ ] Diagnostics, metrics, and correlation IDs end to end
- [ ] Fault-injection and contract tests in CI

**Conclusion**

Bridging a ROS 2 system to the web, cloud, and legacy equipment is boundary engineering. Each bridge translates protocols and schemas, and it also enforces identity, timing, rate, and failure-handling contracts between domains that make different assumptions. Reliable designs keep external contracts stable and separate from internal interfaces, keep every bridge outside the safety loop, bound every queue, and make delivery semantics explicit through QoS mapping, idempotency, and expiry. Tools such as `foxglove_bridge`, `rosbridge_suite`, `ros1_bridge`, Zenoh, DDS Router, MQTT, OPC UA, and `ros2_control` cover most integrations. The architecture around them (zones and conduits, anti-corruption layers, store-and-forward, and local autonomy) determines whether the system stays safe and maintainable in production.

**Related Topics**

- DDS and RMW configuration: discovery servers, Zenoh router topologies, transport tuning
- SROS 2 keystore management, certificate rotation, and device provisioning
- `ros2_control` hardware interfaces and real-time fieldbus integration (EtherCAT, CANopen)
- OPC UA information modeling and Sparkplug B for industrial MQTT
- WebRTC pipelines: hardware encoding, congestion control, TURN deployment
- Fleet management and interoperability standards (for example Open-RMF)
- Digital twin and device-shadow design for robot fleets
- Observability: tracing, metrics, and structured logging across ROS 2 and cloud services
- IEC 62443 zones and conduits, and threat modeling for robotic systems
- ROS 1 to ROS 2 migration planning with the strangler fig pattern
- MCAP and `rosbag2` data pipelines for cloud analytics and ML training