## Communication Protocols for Robot Fleets


### Overview

Communication protocols define how a fleet of Autonomous Mobile Robots (AMRs) exchanges state, commands, maps, tasks, and diagnostics with one another, with a fleet manager, and with facility infrastructure (elevators, doors, conveyors, warehouse management systems). The protocol stack spans physical and link layers (Wi-Fi, 5G, mesh radio), network and transport layers (IP, TCP, UDP), and application-level messaging (publish/subscribe, request/response, streaming).

Choosing a protocol is a trade-off among latency, bandwidth, reliability, discovery, security, and interoperability. A fleet typically uses several protocols at once: a low-latency middleware for robot-to-robot traffic, a broker-based or cloud-friendly protocol for telemetry and fleet management, and an industry-standard interface for multi-vendor interoperability.

**Key Points**

- No single protocol fits every traffic class; separate control-critical, telemetry, bulk-data, and integration traffic.
- Wireless links are lossy, jittery, and subject to roaming gaps, so protocols must tolerate disconnection and stale data.
- Quality of Service (QoS) settings (reliability, durability, deadlines, priorities) matter as much as the choice of protocol.
- Safety functions should not depend on the wireless fleet network; treat it as a performance and coordination layer. Behavior may vary by implementation, vendor, and network conditions.

### Communication Layers

```mermaid
flowchart TD
    A[Application: task assignment, traffic reservations, telemetry, maps] --> B[Messaging: DDS, MQTT, Zenoh, AMQP, REST, gRPC, VDA 5050]
    B --> C[Transport: UDP, TCP, QUIC, TLS]
    C --> D[Network: IPv4/IPv6, multicast, VPN, DNS]
    D --> E[Link: Wi-Fi 6/6E, 5G, LTE, mesh radio, Ethernet]
```

| Layer | Concerns | Typical choices for AMR fleets |
| --- | --- | --- |
| Link / PHY | Range, throughput, roaming, latency | Wi-Fi 5/6/6E, private 5G, LTE, proprietary mesh radios |
| Network | Addressing, routing, segmentation | IPv4/IPv6, VLANs, VPN (WireGuard, IPsec), multicast |
| Transport | Reliability, ordering, congestion | UDP (low latency), TCP (reliable), QUIC (multiplexed, loss tolerant) |
| Messaging | Pattern, QoS, discovery, serialization | DDS, MQTT, Zenoh, AMQP, gRPC, REST/WebSocket |
| Application schema | Semantics and interoperability | VDA 5050, MassRobotics interoperability standard, Open-RMF messages |

### Communication Patterns

| Pattern | Description | Fleet use |
| --- | --- | --- |
| Publish/subscribe | Producers publish to topics; consumers subscribe without knowing the producer | Telemetry, pose sharing, map updates |
| Request/response (RPC) | Client calls a service and awaits a reply | Task submission, parameter queries |
| Action / long-running goal | Goal, feedback stream, result, cancel | Navigation goals, docking |
| Streaming | Continuous ordered data flow | Video, LiDAR point clouds |
| Broadcast / multicast | One sender, many receivers | Emergency stop notices, time sync |
| Gossip | Random peer-to-peer state exchange | Decentralized state dissemination |
| Store-and-forward | Buffer messages until a link returns | Intermittent connectivity zones |

### Network Topologies

- **Star (infrastructure mode)**: robots connect through access points to a central server or broker. Simple to manage, but the server and access points are critical dependencies.
- **Mesh**: robots relay traffic for one another, extending range where infrastructure is absent (mining, disaster response, outdoor agriculture). Adds routing complexity and latency per hop.
- **Peer-to-peer (ad hoc)**: direct robot-to-robot links, used in swarms and for infrastructure-free operation.
- **Hierarchical / edge-cloud**: robots talk to an on-premises edge server for time-critical coordination and to the cloud for analytics and remote management.

[Inference] Most warehouse and hospital deployments use infrastructure-mode Wi-Fi with an on-premises fleet manager, sometimes adding a cloud tier for fleet analytics.

### Wireless Link Technologies

| Technology | Strengths | Limitations |
| --- | --- | --- |
| Wi-Fi (802.11ac/ax) | Inexpensive, high throughput, widely available | Roaming handoff gaps, contention in dense deployments, interference |
| Wi-Fi 6E / 7 | Cleaner 6 GHz spectrum, better latency | Shorter range, device support varies |
| Private 5G / LTE | Managed spectrum, scheduled access, seamless mobility | Cost, operator or integrator expertise needed |
| Public cellular | Wide-area coverage | Variable latency, dependency on carrier |
| LoRa / sub-GHz radio | Long range, low power | Very low bandwidth, telemetry only |
| Proprietary mesh radios | Long range, multi-hop | Vendor lock-in |
| Bluetooth / UWB | Short range, ranging (UWB) | Not a fleet backbone |

**Roaming considerations**: AMRs move between access points continuously. Fast roaming standards (802.11r, 802.11k, 802.11v) reduce handoff time, and mis-tuned roaming is a common cause of momentary command loss. [Inference] Site surveys, controlled channel plans, and roaming tests along robot routes are standard practice before commissioning.

### Transport Protocols

- **UDP**: connectionless, low latency, no built-in retransmission; used by DDS/RTPS and real-time streams. Applications add their own reliability where needed.
- **TCP**: ordered, reliable, congestion controlled; suitable for commands and configuration, but head-of-line blocking can add latency on lossy wireless links.
- **QUIC**: UDP-based, multiplexed streams without head-of-line blocking across streams, built-in TLS 1.3, and connection migration when IP addresses change; increasingly used by modern robotics middleware. [Unverified] Support level varies across middleware and versions.
- **WebSocket**: bidirectional persistent channel over TCP, common for web dashboards and rosbridge-style gateways.

### Messaging Middleware and Protocols

#### DDS (Data Distribution Service) and RTPS

DDS is an OMG standard for data-centric publish/subscribe, and it underlies ROS 2. The wire protocol is RTPS (Real-Time Publish-Subscribe), typically over UDP.

- **Discovery**: Simple Discovery Protocol uses multicast to find participants. On wireless networks multicast can be unreliable, so unicast peer lists, discovery servers (Fast DDS Discovery Server), or Zenoh bridges are commonly used for fleets.
- **QoS policies**: Reliability (best effort versus reliable), Durability (volatile versus transient local), History and Depth, Deadline, Lifespan, Liveliness, and Latency Budget.
- **Domain IDs and partitions** isolate groups of participants.
- **Strengths**: low latency, rich QoS, typed data, no broker.
- **Limitations**: discovery traffic scales poorly with participant count, multicast issues across Wi-Fi and subnets, and wide-area use requires additional infrastructure.

#### ROS 2 Middleware Layer (RMW)

ROS 2 abstracts the transport through the RMW interface, allowing different implementations (Fast DDS, Cyclone DDS, Connext DDS, and Zenoh via `rmw_zenoh`). [Unverified] `rmw_zenoh` maturity and supported distributions depend on the ROS 2 release; check current documentation.

Common multi-robot practices in ROS 2:

- Use namespaces (`/robot_1/cmd_vel`) and separate `ROS_DOMAIN_ID` values or discovery servers to isolate robots.
- Limit what crosses the wireless link using topic relays or bridges instead of exposing every topic.
- Set QoS explicitly (for example, sensor data `best_effort`, task commands `reliable`).

#### MQTT

MQTT is a lightweight broker-based publish/subscribe protocol over TCP, standard in IoT and adopted by VDA 5050.

- **Topics** are hierarchical strings (for example `fleet/robot_12/state`), with wildcards `+` (single level) and `#` (multi-level).
- **QoS levels**: 0 (at most once), 1 (at least once), 2 (exactly once).
- **Retained messages** store the last value for new subscribers.
- **Last Will and Testament (LWT)**: the broker publishes a predefined message when a client disconnects ungracefully, providing fleet-level offline detection.
- **Persistent sessions** queue QoS 1/2 messages for disconnected clients.
- **Strengths**: small footprint, tolerant of unreliable links, simple firewall traversal.
- **Limitations**: central broker as a dependency (mitigated by clustering), TCP head-of-line blocking, not designed for high-rate sensor streams.

#### Zenoh

Zenoh is a protocol unifying publish/subscribe, queries, and storage across devices, edge, and cloud. It supports peer-to-peer, routed, and brokered topologies, with a scalable discovery design and a bridge for DDS and ROS 2. [Unverified] Feature details evolve quickly, so consult the current Eclipse Zenoh documentation before adoption.

#### AMQP

AMQP (for example RabbitMQ) provides broker-based routing with queues, exchanges, and acknowledgments. It suits back-end integration, durable task queues, and enterprise messaging more than robot control loops.

#### gRPC and REST

- **gRPC** (HTTP/2 with Protocol Buffers): strongly typed RPC with streaming, well suited to fleet-manager services, task APIs, and robot-to-cloud commands.
- **REST/HTTP with JSON**: simplest integration with warehouse management systems (WMS), dashboards, and third-party software; polling adds latency and load.

#### Serialization Formats

| Format | Characteristics |
| --- | --- |
| Protocol Buffers | Compact binary, schema evolution, wide language support |
| FlatBuffers / Cap'n Proto | Zero-copy access, low overhead |
| CDR (DDS/ROS 2) | Native to DDS |
| JSON | Human-readable, larger, common for MQTT/REST |
| MessagePack / CBOR | Compact binary JSON-like formats |

#### Protocol Comparison

| Protocol | Pattern | Broker | Transport | Typical latency | Best for |
| --- | --- | --- | --- | --- | --- |
| DDS/RTPS | Pub/sub, data-centric | No | UDP (mostly) | Low | On-robot and local-network real-time data |
| MQTT | Pub/sub | Yes | TCP | Moderate | Telemetry, fleet state, VDA 5050 |
| Zenoh | Pub/sub, query | Optional | TCP, UDP, QUIC, others | Low to moderate | Mixed edge-cloud, constrained networks |
| AMQP | Queues, exchanges | Yes | TCP | Moderate | Durable enterprise messaging |
| gRPC | RPC, streaming | No | HTTP/2 (TCP) | Low to moderate | Service APIs, cloud control |
| REST | Request/response | No | HTTP (TCP) | Moderate | WMS and dashboard integration |

[Inference] Latency ratings are qualitative and depend heavily on network conditions, payload size, and configuration; benchmark on the target network.

### Fleet Interoperability Standards

#### VDA 5050

VDA 5050 is an interface standard, developed by the German Association of the Automotive Industry (VDA) with VDMA, for communication between a master control system and AGVs/AMRs from multiple vendors. It uses MQTT with JSON messages.

Core topics per vehicle (under a configurable interface name, manufacturer, and serial number hierarchy):

| Topic | Direction | Content |
| --- | --- | --- |
| `order` | Master to vehicle | Graph of nodes and edges with actions |
| `instantActions` | Master to vehicle | Immediate actions (pause, cancel, initPosition) |
| `state` | Vehicle to master | Position, order progress, battery, errors, load |
| `visualization` | Vehicle to master | High-rate position for display |
| `connection` | Vehicle to master | Online/offline status (uses LWT) |
| `factsheet` | Vehicle to master | Static vehicle capabilities and parameters |

Key concepts: an order is a sequence of nodes and edges with `orderId` and `orderUpdateId`; the vehicle reports progress in `state`; the master can extend an order without interrupting motion by sending an update with the released base part plus new horizon. Vehicles follow the path and actions given, while route planning stays with the master control. [Unverified] Message field details vary by standard version (for example 2.0 versus 2.1), so verify against the specification revision used.

#### MassRobotics Interoperability Standard

Defines a JSON-based data model (WebSocket transport in reference implementations) for status reporting and interoperability between robots and fleet or monitoring systems. [Unverified] Scope and adoption should be confirmed against the current MassRobotics specification.

#### Open-RMF

Open-RMF (Robotics Middleware Framework) provides fleet adapters that translate between vendor robot APIs and a common ROS 2 based traffic schedule, plus door, lift, and workcell adapters. It centralizes the shared traffic schedule while robots keep local autonomy. [Unverified] Consult current documentation for supported adapters and message definitions.

#### Other Relevant Standards

- **OPC UA**: industrial interoperability standard, often used to reach PLCs, conveyors, and MES systems; the OPC UA companion specification for robotics defines information models. [Unverified] Robotics companion specification coverage varies by vendor.
- **OPC UA over TSN / pub/sub** and **MQTT Sparkplug B** appear in industrial IoT integrations.

### Message Design for Fleets

**Common message classes and delivery requirements**

| Class | Content | Rate | Reliability | Latency sensitivity |
| --- | --- | --- | --- | --- |
| Heartbeat / liveliness | ID, timestamp | 1 to 10 Hz | Best effort | Medium |
| State / pose | Position, velocity, battery, mode | 1 to 20 Hz | Best effort or reliable, latest wins | Medium |
| Intent / trajectory | Planned path with time stamps | On change | Reliable | Medium to high |
| Task / order | Goal, actions, priority | Event-driven | Reliable, acknowledged | Low |
| Reservation / traffic | Resource claims | Event-driven | Reliable | High |
| Map / submap | Occupancy grid, pose graph fragments | Event-driven, large | Reliable, chunked | Low |
| Diagnostics / logs | Errors, metrics | Low | Best effort | Low |
| Emergency / stop | Fleet-wide halt | Rare | Highest priority | Very high |

**Design rules**

1. Include `sender_id`, `sequence_number`, `timestamp`, and a schema version in every message.
2. Make messages idempotent so duplicates and retransmissions are harmless.
3. Use "latest value wins" semantics for state messages (QoS `KEEP_LAST` depth 1) to avoid stale queue build-up.
4. Version schemas and support backward compatibility to allow rolling fleet upgrades.
5. Send deltas or compressed data for maps, and chunk large payloads.
6. Attach validity or expiry times to commands so delayed messages are rejected.

### Time Synchronization

Fleet coordination requires comparable timestamps for reservations, sensor fusion across robots, and event ordering.

- **NTP**: millisecond-level accuracy over networks, adequate for many logging and scheduling uses.
- **PTP (IEEE 1588)**: sub-microsecond to microsecond accuracy with hardware timestamping; used where precise cross-robot fusion or wired synchronization is required.
- **Chrony** is a common NTP implementation on Linux robots.

Each robot's clock drift and offset relative to the server can be estimated from timestamped exchanges. With client send time $t_1$, server receive time $t_2$, server send time $t_3$, and client receive time $t_4$:

$$\theta = \frac{(t_2 - t_1) + (t_3 - t_4)}{2}, \qquad \delta = (t_4 - t_1) - (t_3 - t_2)$$

where $\theta$ is the estimated clock offset and $\delta$ the round-trip delay. This assumes symmetric path delay, which wireless links may violate.

### Reliability and Fault Tolerance

- **Heartbeats and liveliness**: each robot publishes periodic heartbeats; a supervisor declares a robot lost after $k$ missed intervals. MQTT LWT and DDS Liveliness QoS provide built-in mechanisms.
- **Acknowledgments and retries** with exponential backoff and jitter to avoid synchronized retry storms.
- **Sequence numbers and deduplication** for at-least-once delivery.
- **Local autonomy on disconnect**: on link loss a robot should complete or safely halt the current action, hold position in a safe state, and resume when connectivity returns; the behavior should be defined per action type.
- **Broker and server redundancy**: clustered MQTT brokers, hot-standby fleet managers, and separate networks for critical traffic.
- **Store-and-forward and state reconciliation**: after reconnect, the robot reports its full state and the manager reconciles orders (VDA 5050 does this through `orderId` and `orderUpdateId` handling).
- **Partition tolerance**: detect network partitions and avoid two subgroups making conflicting reservations of the same resource, often by making resource ownership explicit and time-limited (leases).

### Quality of Service and Traffic Management

- **VLANs and DSCP marking** separate control, telemetry, and bulk traffic; Wi-Fi WMM (Wi-Fi Multimedia) access categories prioritize voice/video over background.
- **Bandwidth budgeting**: for $N$ robots each sending $B$ bytes at rate $f$, aggregate load is approximately $N \cdot B \cdot f$ per direction, before protocol overhead. Point clouds and camera streams should not share the control channel.
- **Rate limiting and decimation**: downsample telemetry at the edge; send compressed or region-of-interest data.
- **Multicast management**: IGMP snooping on switches; on Wi-Fi, multicast is often sent at low basic rates and can degrade the whole cell, so avoid heavy multicast over wireless.

**Example**

Estimating load for a fleet:

```python
def fleet_bandwidth_kbps(n_robots, msg_bytes, rate_hz, overhead=1.3):
    """Approximate uplink kbps for one message class, with protocol overhead factor."""
    return n_robots * msg_bytes * rate_hz * 8 * overhead / 1000.0

n = 100
state = fleet_bandwidth_kbps(n, msg_bytes=300,  rate_hz=5)    # pose/state
viz   = fleet_bandwidth_kbps(n, msg_bytes=120,  rate_hz=10)   # visualization
diag  = fleet_bandwidth_kbps(n, msg_bytes=1000, rate_hz=0.2)  # diagnostics
total = state + viz + diag

print(f"state: {state:.0f} kbps")
print(f"viz:   {viz:.0f} kbps")
print(f"diag:  {diag:.0f} kbps")
print(f"total: {total:.0f} kbps ({total/1000:.2f} Mbps)")
```

**Output**

```text
state: 1560 kbps
viz:   1248 kbps
diag:  208 kbps
total: 3016 kbps (3.02 Mbps)
```

The figures are illustrative arithmetic on assumed message sizes. The aggregate is small compared with Wi-Fi capacity, but airtime contention, retransmissions, and per-AP client limits (rather than raw throughput) usually determine real limits.

### Security

| Threat | Mitigation |
| --- | --- |
| Eavesdropping | TLS 1.2/1.3 for MQTT, gRPC, HTTPS, and WebSocket; DDS-Security encryption |
| Spoofed robots or commands | Mutual TLS with per-robot X.509 certificates; signed messages |
| Unauthorized access | Topic-level access control lists (MQTT ACLs, DDS-Security permissions) |
| Replay attacks | Timestamps, nonces, sequence numbers with acceptance windows |
| Denial of service | Rate limiting, network segmentation, broker quotas |
| Rogue access points | WPA3-Enterprise (802.1X), certificate-based authentication, wireless intrusion detection |
| Compromised robot | Least-privilege credentials, revocation, anomaly detection |

**SROS 2** provides DDS-Security integration in ROS 2 (keystores, certificates, and permission files). [Unverified] Operational complexity and performance overhead depend on the middleware and version.

Additional practices: certificate rotation, secrets management outside firmware images, network segmentation between OT (robots) and IT (corporate), signed over-the-air updates, and audit logging.

### Architecture Example

```mermaid
flowchart LR
    subgraph Robot
        S[Sensors and local nav stack] --> M[On-robot ROS 2 DDS]
        M --> G[Gateway: VDA 5050 / MQTT client]
    end
    G <-->|MQTT over TLS via Wi-Fi/5G| B[MQTT Broker cluster]
    B <--> F[Fleet Manager / Master Control]
    F <--> W[WMS / MES via REST or OPC UA]
    F <--> T[Traffic scheduler / Open-RMF]
    F --> D[Dashboard via WebSocket]
    T <-->|Reservations| F
```

In this pattern, on-robot subsystems use DDS locally (never crossing the wireless link), a gateway exposes a standards-based interface through MQTT, and the fleet manager consumes it while integrating with enterprise systems.

### Implementation Example: MQTT Robot State Publisher

**Example**

```python
import json, time, uuid
import paho.mqtt.client as mqtt

ROBOT_ID = "amr_012"
BASE = f"fleet/{ROBOT_ID}"

client = mqtt.Client(client_id=ROBOT_ID, clean_session=False)
client.tls_set()   # uses system CA; configure client certs for mutual TLS in production

# Last Will: broker announces the robot as offline if the connection drops
client.will_set(f"{BASE}/connection",
                json.dumps({"state": "CONNECTIONBROKEN", "ts": time.time()}),
                qos=1, retain=True)

def on_message(c, userdata, msg):
    order = json.loads(msg.payload)
    # Deduplicate using order id and update id before acting
    print("received order:", order.get("orderId"), order.get("orderUpdateId"))

client.on_message = on_message
client.connect("broker.example.com", 8883, keepalive=10)
client.subscribe(f"{BASE}/order", qos=1)
client.publish(f"{BASE}/connection",
               json.dumps({"state": "ONLINE", "ts": time.time()}), qos=1, retain=True)
client.loop_start()

seq = 0
while True:
    state = {
        "header": seq, "ts": time.time(), "robot": ROBOT_ID,
        "pose": {"x": 12.4, "y": 3.1, "theta": 1.57},
        "battery": 0.82, "mode": "AUTOMATIC"
    }
    client.publish(f"{BASE}/state", json.dumps(state), qos=0)   # latest value wins
    seq += 1
    time.sleep(0.2)
```

**Output**

```text
received order: ORD-1043 2
```

The robot publishes state at 5 Hz with QoS 0 (loss of one sample is acceptable), receives orders with QoS 1, and announces disconnection via Last Will. The example is a sketch: production code adds reconnection handling, certificate authentication, schema validation, and exception handling.

### Implementation Example: ROS 2 QoS Profiles for Fleet Traffic

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy

# High-rate pose sharing: latest value only, tolerate loss
pose_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    history=HistoryPolicy.KEEP_LAST, depth=1,
)

# Task assignment and reservations: must arrive, late joiners get last value
task_qos = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST, depth=10,
)
```

`TRANSIENT_LOCAL` durability lets a robot that joins or reconnects receive the last published samples. Publisher and subscriber QoS must be compatible; a `RELIABLE` subscriber cannot match a `BEST_EFFORT` publisher.

### Discovery and Configuration at Scale

| Approach | Description | Notes |
| --- | --- | --- |
| Multicast discovery (DDS default) | Participants find each other automatically | Fragile on Wi-Fi and across subnets; traffic grows with participants |
| Static peers | Explicit unicast lists | Predictable, manual maintenance |
| Discovery server (Fast DDS) | Central lookup for participants | Reduces discovery traffic; server becomes a dependency (can be replicated) |
| Broker-based (MQTT) | Clients only know the broker address | Simple, scales well |
| Zenoh routers | Router hierarchy with scalable discovery | Requires deployment of routers |
| DNS / service registry (mDNS, Consul) | Locate services by name | Adds infrastructure |

### Testing and Validation

- **Network emulation**: inject latency, jitter, loss, and bandwidth caps (Linux `tc netem`, Mininet) to test protocol behavior.
- **Roaming tests**: drive robots along all routes while logging AP transitions, packet loss, and command latency.
- **Load tests**: simulate hundreds of virtual robots against the broker or fleet manager.
- **Fault injection**: kill the broker, partition the network, drop a robot, and confirm the recovery behavior.
- **Monitoring**: track message rates, end-to-end latency, queue depth, dropped messages, reconnect counts, RSSI, and AP association per robot.
- **Conformance testing** against VDA 5050 or other standards using vendor test suites or reference implementations.

**Metrics**

$$\text{Availability} = \frac{T_{connected}}{T_{total}}, \qquad \text{Message loss rate} = \frac{N_{sent} - N_{received}}{N_{sent}}$$

### Illustration: Traffic Classes and Channels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Fleet Traffic Classes and Channels (svg_diagram)</text>
<rect x="20" y="50" width="140" height="200" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="72" text-anchor="middle" font-weight="bold">AMR</text>
<text x="90" y="100" text-anchor="middle">Local DDS</text>
<text x="90" y="125" text-anchor="middle">Safety PLC (wired)</text>
<text x="90" y="150" text-anchor="middle">Gateway client</text>
<rect x="250" y="50" width="140" height="90" fill="#fef9c3" stroke="#854d0e" />
<text x="320" y="75" text-anchor="middle" font-weight="bold">Wi-Fi / 5G</text>
<text x="320" y="100" text-anchor="middle">Control VLAN (high priority)</text>
<text x="320" y="120" text-anchor="middle">Telemetry VLAN</text>
<rect x="250" y="170" width="140" height="80" fill="#fee2e2" stroke="#991b1b" />
<text x="320" y="195" text-anchor="middle" font-weight="bold">Bulk channel</text>
<text x="320" y="218" text-anchor="middle">Maps, logs, video</text>
<rect x="480" y="50" width="140" height="200" fill="#dcfce7" stroke="#166534" />
<text x="550" y="72" text-anchor="middle" font-weight="bold">Server side</text>
<text x="550" y="105" text-anchor="middle">MQTT broker</text>
<text x="550" y="130" text-anchor="middle">Fleet manager</text>
<text x="550" y="155" text-anchor="middle">Traffic scheduler</text>
<text x="550" y="180" text-anchor="middle">WMS gateway</text>
<line x1="160" y1="95" x2="250" y2="95" stroke="#333" marker-end="url(#ar)" />
<line x1="390" y1="95" x2="480" y2="95" stroke="#333" marker-end="url(#ar)" />
<line x1="160" y1="210" x2="250" y2="210" stroke="#333" stroke-dasharray="4" marker-end="url(#ar)" />
<line x1="390" y1="210" x2="480" y2="210" stroke="#333" stroke-dasharray="4" marker-end="url(#ar)" />
<text x="320" y="280" text-anchor="middle">Safety-critical functions stay on-robot and wired; the wireless network carries coordination</text>
</svg>

### Design Guidelines

1. **Segment traffic by class**: control, telemetry, and bulk data on separate QoS profiles, VLANs, or channels.
2. **Keep safety local**: emergency stops and collision protection run on-robot with certified components, independent of Wi-Fi, 5G, or the fleet manager.
3. **Prefer standards** (VDA 5050, OPC UA, Open-RMF adapters) at the boundary between vendors to reduce integration cost and lock-in.
4. **Design for disconnection**: define per-action behavior on link loss, use leases and expiries, and reconcile state on reconnect.
5. **Minimize what crosses the air**: bridge only required topics and decimate high-rate data.
6. **Secure by default**: mutual authentication, encrypted transport, topic-level authorization, and certificate lifecycle management.
7. **Observe everything**: collect per-robot network metrics and end-to-end latency, and alert on anomalies.
8. **Survey and test the RF environment** (metal racking, moving obstacles, reflective surfaces) before deployment and after layout changes.

### Conclusion

Communication protocols for robot fleets combine link technologies, transports, messaging middleware, and interoperability standards, each fitted to a traffic class. DDS or Zenoh serve low-latency local exchange, MQTT with VDA 5050 provides broker-based, multi-vendor fleet control, and gRPC, REST, or OPC UA connect fleets to enterprise and industrial systems. Reliability depends on QoS configuration, heartbeats, idempotent messages, time synchronization, and defined behavior under disconnection, while security requires authenticated, encrypted, and authorized communication throughout. Because wireless links are inherently imperfect, safety-critical behavior should remain on the robot, and protocol choices should be validated with realistic network testing on the target site. Performance and behavior may vary by hardware, software version, and environment.

### Related Topics

- VDA 5050 order graph semantics and state machine details
- Open-RMF fleet adapters and traffic schedule internals
- ROS 2 DDS tuning, Fast DDS Discovery Server, and `rmw_zenoh`
- MQTT broker clustering, shared subscriptions, and MQTT 5 features
- Wi-Fi roaming (802.11r/k/v), site surveys, and private 5G for AMRs
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- SROS 2, DDS-Security, and PKI management for fleets
- Delay-tolerant and mesh networking for infrastructure-free fleets
- Network emulation and fault injection for robot fleets
- Digital twins and fleet observability pipelines
- Edge computing and cloud offloading for multi-robot systems