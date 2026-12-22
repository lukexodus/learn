## Bridging Protocols and Domain Boundaries


### Scope and Definitions

Robotic and automation systems are rarely built on a single communication technology. A typical deployment spans several layers:

- **Field level:** CAN/CANopen, EtherCAT, Modbus, PROFINET, with cyclic and often hard real-time traffic.
- **Cell/robot level:** ROS 2 over DDS (Data Distribution Service), OPC UA (Open Platform Communications Unified Architecture), gRPC.
- **Site/enterprise/cloud level:** MQTT, AMQP, Kafka, HTTP/REST.

Two related but distinct problems arise at the seams between these layers:

| Problem | Question it answers | Typical mechanism |
| --- | --- | --- |
| **Protocol bridging** | How do I translate between different wire protocols, data models, and QoS semantics? | Gateway, adapter, translator node |
| **Domain boundary bridging** | How do I selectively connect or isolate logical communication scopes that use the *same* protocol? | Domain bridge, router, namespace/ACL filter |

A **domain** here means any scope in which discovery and data exchange occur freely. Examples include a DDS domain (identified by an integer domain ID), a network segment or VLAN, an IEC 62443 security zone, a real-time versus non-real-time execution partition, or a tenant namespace on a broker. A **bridge** is a component that is a member of two or more domains and forwards a controlled subset of traffic between them.

### Terminology

| Term | Meaning |
| --- | --- |
| **Adapter** | Converts one endpoint's native API into the system's common interface (one side only) |
| **Bridge** | Forwards between two scopes, usually with minimal semantic change |
| **Gateway** | Bridge plus translation of data model, security, and QoS between heterogeneous protocols |
| **Router** | Forwards by name or key across a federated mesh of peers |
| **Proxy** | Stands in for a remote endpoint locally, often caching or filtering |
| **Data diode** | Hardware-enforced unidirectional bridge |

**Key Points**

- Bridging is a *controlled* relaxation of an isolation boundary. Isolation is the default, and forwarding is an explicit, audited exception.
- Every bridge is a translation point for **data model**, **QoS**, **identity/security**, **time**, and **failure semantics**. Mismatches in any of these are the source of most field bugs.
- A bridge is also a failure domain, a latency contributor, and a security-relevant component. Design it as a first-class system element, not glue code.

### Topology Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" role="img" aria-labelledby="t1">
<title id="t1">Protocol and Domain Bridge Topology (svg_diagram)</title>
<rect x="1" y="1" width="778" height="328" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Protocol and Domain Bridge Topology (svg_diagram)</text>
<rect x="20" y="50" width="200" height="240" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="120" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Field Zone</text>
<text x="120" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CAN / CANopen</text>
<text x="120" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">EtherCAT</text>
<text x="120" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Modbus RTU/TCP</text>
<text x="120" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">cyclic, deterministic</text>
<rect x="290" y="50" width="200" height="240" rx="8" fill="#eaf7ea" stroke="#2f855a" />
<text x="390" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot / Cell Domain</text>
<text x="390" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ROS 2 nodes (DDS domain 0)</text>
<text x="390" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ROS 2 nodes (DDS domain 1)</text>
<text x="390" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">OPC UA server</text>
<text x="390" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">pub/sub with rich QoS</text>
<rect x="560" y="50" width="200" height="240" rx="8" fill="#fdf1e3" stroke="#c05621" />
<text x="660" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Site / Cloud Zone</text>
<text x="660" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">MQTT broker</text>
<text x="660" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Kafka / time-series DB</text>
<text x="660" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fleet management</text>
<text x="660" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">WAN, TLS, at-least-once</text>
<rect x="222" y="190" width="66" height="44" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="255" y="209" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Field</text>
<text x="255" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gateway</text>
<rect x="492" y="190" width="66" height="44" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="525" y="209" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cloud</text>
<text x="525" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gateway</text>
<line x1="220" y1="212" x2="222" y2="212" stroke="#333333" stroke-width="2" />
<line x1="288" y1="212" x2="290" y2="212" stroke="#333333" stroke-width="2" />
<line x1="490" y1="212" x2="492" y2="212" stroke="#333333" stroke-width="2" />
<line x1="558" y1="212" x2="560" y2="212" stroke="#333333" stroke-width="2" />
<rect x="330" y="195" width="120" height="30" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="390" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Domain Bridge 0 to 1</text>
</svg>

### DDS Domains as a Boundary Primitive

A **DDS domain** is a logical partition of the global data space. Participants (processes) joined to different domain IDs do not discover one another, even on the same network. ROS 2 selects the domain via the `ROS_DOMAIN_ID` environment variable (default `0`).

The RTPS (Real-Time Publish-Subscribe) wire protocol derives UDP ports from the domain ID. With the default parameters (port base $PB = 7400$, domain gain $DG = 250$), the multicast discovery port for domain $d$ is:

$$\text{port}_{\text{disc}} = PB + DG \cdot d$$

For example, domain 0 uses UDP port 7400 and domain 5 uses $7400 + 250 \cdot 5 = 8650$. The port formula bounds the usable range of domain IDs. ROS 2 documentation recommends IDs 0–101 as safe on all platforms. IDs 102–232 can collide with the operating system's ephemeral port range depending on the OS [Unverified: exact boundaries depend on the OS and RMW implementation].

**Why partition domains?**

- **Traffic isolation:** a high-bandwidth sensor stream in one domain does not load discovery or data paths in another.
- **Multi-robot separation:** several robots on one LAN run independently without name clashes.
- **Fault containment:** a misbehaving participant (discovery storm, QoS flood) affects one domain only.
- **Security scoping:** different domains can carry different DDS-Security permissions.

Related discovery-scoping controls in ROS 2 include `ROS_AUTOMATIC_DISCOVERY_RANGE` (values such as `SUBNET`, `LOCALHOST`, `OFF`) and `ROS_STATIC_PEERS` in newer distributions (introduced around ROS 2 Iron [Unverified: check your distribution's documentation]). A Discovery Server (Fast DDS) replaces multicast discovery with a unicast client-server model, which is useful across subnets and Wi-Fi.

### Bridging Between DDS Domains

#### Domain Bridge Package

The `domain_bridge` package is a ROS 2 tool that joins two or more domains in one process and forwards selected topics (and services) between them. It is configured declaratively with YAML.

**Example**

```yaml
# bridge.yaml
name: cell_to_supervisor
topics:
  chatter:
    type: std_msgs/msg/String
    from_domain: 2
    to_domain: 3
  odom:
    type: nav_msgs/msg/Odometry
    from_domain: 2
    to_domain: 3
    remap: /robot1/odom
    qos:
      reliability: best_effort
      durability: volatile
      history: keep_last
      depth: 5
```

Running the experiment in three terminals:

```bash
# Terminal 1: publisher in domain 2
ROS_DOMAIN_ID=2 ros2 run demo_nodes_cpp talker

# Terminal 2: the bridge process
ros2 run domain_bridge domain_bridge bridge.yaml

# Terminal 3: subscriber in domain 3
ROS_DOMAIN_ID=3 ros2 topic echo /chatter
```

**Output**

```text
data: 'Hello World: 1'
---
data: 'Hello World: 2'
---
```

The exact YAML schema (keys such as `bidirectional`, per-entity QoS overrides, and service support) varies across releases [Unverified: consult the package README for your distribution]. Actions are composed of several topics and services, so bridging them requires bridging each underlying entity and confirming support in your version.

#### QoS Compatibility at the Bridge

DDS endpoints match only if the subscriber's **requested** QoS is satisfiable by the publisher's **offered** QoS. For example, a `RELIABLE` subscriber cannot match a `BEST_EFFORT` publisher. A bridge contains both a subscriber (source side) and a publisher (destination side), so it must choose both QoS profiles deliberately:

- The source-side subscriber must be compatible with the original publisher.
- The destination-side publisher must be compatible with downstream subscribers.
- Bridging a `RELIABLE` stream over a lossy link does not make the *downstream* path lossless. Reliability is per-hop, not end-to-end.

#### Federated Routing with Zenoh

Zenoh is a pub/sub/query protocol designed for constrained and wide-area topologies. `zenoh-bridge-ros2dds` attaches to a DDS domain, discovers its endpoints, and exposes them as Zenoh resources that can traverse routers, NAT, and WAN links without relying on multicast.

```json5
// zenoh-bridge-ros2dds config (illustrative)
{
  plugins: {
    ros2dds: {
      domain: 0,
      namespace: "/robot1",
      allow: {
        publishers:  ["/tf", "/odom", "/battery_state"],
        subscribers: ["/cmd_vel"],
      },
    },
  },
  mode: "client",
  connect: { endpoints: ["tcp/router.example.com:7447"] },
}
```

```bash
zenoh-bridge-ros2dds -c bridge.json5
```

Configuration key names and CLI flags are version-dependent [Unverified]. The `namespace` prefix and `allow` lists implement the principle of least exposure: only listed topics cross the boundary, and the namespace keeps multiple robots from colliding.

#### Legacy ROS 1 Bridge

`ros1_bridge` translates between ROS 1 and ROS 2 messages. A `dynamic_bridge` bridges only topics that have both a publisher and a subscriber. Custom message types require building the bridge from source with both message sets visible. ROS 1 Noetic reached end-of-life in May 2025, so this path is mainly for migration.

### Bridging Between Heterogeneous Protocols

#### Mapping Common Pairs

| Source | Destination | Typical approach | Main difficulty |
| --- | --- | --- | --- |
| ROS 2 (DDS) | MQTT | Custom node or generic bridge; serialize to JSON/Protobuf | Loss of QoS richness, large payloads |
| ROS 2 (DDS) | OPC UA | Gateway node using an OPC UA SDK; map topics to information-model nodes | Semantic modeling, subscription rates |
| OPC UA | MQTT | OPC UA PubSub (Part 14) over MQTT, or Sparkplug B profile | Choosing the message encoding (UADP vs JSON) |
| CAN | ROS 2 | SocketCAN driver node plus frame decoder (DBC-driven) | Bit-level signal decoding, timing |
| Modbus | ROS 2/OPC UA | Polling node (register map to typed topics) | Polling-only model, no push, register semantics |
| EtherCAT | ROS 2 | Real-time master process exposes shared memory or a ros2_control hardware interface | Hard real-time must not cross into non-RT middleware |

The OMG DDS-OPCUA specification defines a standardized mapping between the two models [Unverified: vendor support and maturity vary].

#### QoS Semantics Translation

DDS has a richer QoS vocabulary than most IoT protocols. Translation is partly lossy:

| DDS QoS | MQTT 5 equivalent | Notes |
| --- | --- | --- |
| `BEST_EFFORT` | QoS 0 (at most once) | Close match |
| `RELIABLE` | QoS 1 (at least once) | Duplicates possible at the MQTT hop, so make consumers idempotent |
| (none) | QoS 2 (exactly once) | No direct DDS counterpart; costlier handshake |
| `TRANSIENT_LOCAL` (depth 1) | Retained message | DDS can retain a deeper history, while MQTT keeps one value per topic |
| `LIFESPAN` | Message Expiry Interval | MQTT 5 only |
| `DEADLINE`, `LIVELINESS` | none | Implement at application level (heartbeat topics, timeout monitors) |
| `HISTORY: KEEP_LAST(n)` | none | Broker queues behave differently, so size explicitly |

**Key Points**

- Where the target protocol lacks a QoS feature, **move the semantics into the payload or application layer** (sequence numbers, timestamps, heartbeat messages) rather than silently dropping them.
- Document each mapping decision in the bridge configuration so that reviewers can see what guarantees exist at each hop.

#### Data Model Translation

Three levels of translation exist, from cheapest to most difficult:

1. **Syntactic:** encoding conversion (CDR ↔ JSON ↔ Protobuf ↔ CBOR). Field names and types map one-to-one.
2. **Structural:** flattening, nesting, unit conversion, array reshaping, enum mapping.
3. **Semantic:** reconciling meaning (frame conventions, coordinate systems, status codes, engineering units, sign conventions).

Semantic mismatches are the most dangerous because they produce *valid but wrong* data. Examples are a quaternion ordering difference ($xyzw$ versus $wxyz$), degrees versus radians, and a PLC register scaled by 10.

#### Canonical Data Model

With $N$ protocols, direct pairwise translation requires $N(N-1)$ directed translators. Introducing a **canonical data model** (a neutral schema such as Protobuf or JSON Schema) reduces this to $2N$ adapters (one inbound and one outbound per protocol):

$$T_{\text{pairwise}} = N(N-1) \qquad T_{\text{hub}} = 2N$$

For $N = 6$, that is 30 translators versus 12. The cost is one extra conversion per message and the need to govern the canonical schema.

#### Example: OPC UA to ROS 2 Gateway

This sketch subscribes to an OPC UA variable and republishes it as a ROS 2 topic using `asyncua` and `rclpy`. It omits production concerns such as reconnection backoff and certificate handling.

```python
import asyncio
import threading

import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64
from asyncua import Client


class GatewayNode(Node):
    def __init__(self):
        super().__init__("opcua_gateway")
        self.pub = self.create_publisher(Float64, "plc/temperature", 10)

    def publish_value(self, value):
        msg = Float64()
        msg.data = float(value)
        self.pub.publish(msg)


class DataChangeHandler:
    def __init__(self, gateway: GatewayNode):
        self.gateway = gateway

    def datachange_notification(self, node, val, data):
        self.gateway.publish_value(val)


async def run_bridge(gateway: GatewayNode, url: str, node_id: str):
    while rclpy.ok():
        try:
            async with Client(url=url) as client:
                node = client.get_node(node_id)
                sub = await client.create_subscription(100, DataChangeHandler(gateway))
                await sub.subscribe_data_change(node)
                while rclpy.ok():
                    await asyncio.sleep(0.5)
        except Exception as exc:
            gateway.get_logger().warning(f"OPC UA link lost: {exc}; retrying")
            await asyncio.sleep(2.0)


def main():
    rclpy.init()
    gateway = GatewayNode()
    threading.Thread(target=rclpy.spin, args=(gateway,), daemon=True).start()
    asyncio.run(run_bridge(gateway, "opc.tcp://192.168.1.10:4840", "ns=2;i=1001"))


if __name__ == "__main__":
    main()
```

The `100` argument is the requested publishing interval in milliseconds. The server may revise it.

#### Example: MQTT-to-MQTT Broker Bridge

Mosquitto can forward topic subtrees between a local edge broker and a remote broker:

```conf
# mosquitto.conf (edge broker)
connection edge-to-cloud
address broker.example.com:8883
remote_clientid edge-gw-01
cleansession false
start_type automatic

bridge_cafile   /etc/mosquitto/certs/ca.crt
bridge_certfile /etc/mosquitto/certs/edge.crt
bridge_keyfile  /etc/mosquitto/certs/edge.key

# pattern  direction  qos  local-prefix  remote-prefix
topic robots/+/telemetry out 1 "" site1/
topic robots/+/command   in  1 "" site1/
```

The `out`/`in` directions make the bridge asymmetric. Telemetry flows up and commands flow down, and nothing else crosses.

### Decision Flow

```mermaid
flowchart TD
    A["Need to connect two endpoints"] --> B{"Same wire protocol?"}
    B -- Yes --> C{"Same logical domain?"}
    B -- No --> D["Protocol bridge or gateway"]
    C -- Yes --> E["Direct pub/sub, no bridge needed"]
    C -- No --> F["Domain bridge"]
    D --> G{"Data models compatible?"}
    G -- Yes --> H["Transport-level adapter"]
    G -- No --> I["Semantic translator via canonical model"]
    F --> J{"Crosses WAN or security zone?"}
    J -- Yes --> K["Router-based bridge with ACLs and TLS"]
    J -- No --> L["In-host domain bridge"]
```

### Message Path Through a Gateway

```mermaid
sequenceDiagram
    participant R as Robot Node (DDS domain 0)
    participant G as Gateway
    participant B as MQTT Broker
    participant C as Cloud Consumer
    R->>G: /battery_state (RELIABLE, VOLATILE)
    G->>G: Serialize to JSON, preserve source timestamp
    G->>B: PUBLISH robots/r1/battery QoS 1
    B-->>G: PUBACK
    B->>C: PUBLISH QoS 1
    C-->>B: PUBACK
    Note over G,B: On link loss the gateway buffers up to N messages
```

### Design Concerns

#### Time and Clocks

A bridge should **preserve the source timestamp** instead of restamping on forwarding. Restamping hides transport delay and corrupts sensor fusion or control logic downstream. Clock domains on either side of a bridge may differ, so synchronize with PTP (IEEE 1588) where sub-millisecond agreement is needed. If clocks differ by an offset $\delta$, a timestamp translated across the boundary becomes:

$$t_{\text{dst}} = t_{\text{src}} + \delta$$

#### Latency Budget

End-to-end latency across a bridge is the sum of its stages:

$$L_{\text{e2e}} = L_{\text{src}} + L_{\text{ser}} + L_{\text{queue}} + L_{\text{net}} + L_{\text{deser}} + L_{\text{dst}}$$

Serialization and queueing often dominate on embedded gateways. For image or point-cloud data, bridge **compressed** representations (or metadata and a reference) instead of raw payloads over low-bandwidth links.

#### Queueing and Overload

Model the bridge as a queue with arrival rate $\lambda$ (messages/s) and service rate $\mu$. Utilization is:

$$\rho = \frac{\lambda}{\mu}$$

If $\rho \ge 1$, the queue grows without bound. In a simple M/M/1 approximation (a simplification; real traffic is bursty), the mean time in system is:

$$W = \frac{1}{\mu - \lambda}$$

Little's law gives the average number of messages in the system as:

$$N = \lambda W$$

Use these to size buffers, and choose a defined overload policy: drop oldest, drop newest, or apply backpressure to the producer.

A **token bucket** limiter with rate $r$ and burst size $b$ allows at most this many messages in any interval of length $T$:

$$M_{\max}(T) = b + rT$$

#### Loop Prevention

A bidirectional bridge, or two bridges connected in a ring, can re-forward a message it already forwarded and create an infinite loop. Common countermeasures are:

- Use **directional** rules and distinct topic prefixes per direction.
- Tag each message with an **origin or hop list** and drop messages already carrying the local bridge ID.
- Use a TTL or hop counter.

```python
BRIDGE_ID = "gw-edge-01"

def forward(envelope: dict, publish) -> None:
    hops = envelope.get("hops", [])
    if BRIDGE_ID in hops:
        return  # already traversed this bridge: drop to break the loop
    envelope["hops"] = hops + [BRIDGE_ID]
    publish(envelope)
```

#### Failure Semantics

| Failure | Recommended behavior |
| --- | --- |
| Downstream link down | Store-and-forward with bounded buffer, drop-oldest policy for telemetry |
| Upstream publisher dies | Propagate liveliness loss as an explicit "stale" status, not silence |
| Schema/version mismatch | Reject and log at the bridge. Never forward an unparseable payload as an empty one |
| Bridge process crash | Supervised restart, state reconstruction from retained or latched topics |
| Duplicate delivery | Idempotent consumers keyed on sequence number or message ID |

### Security Boundaries

Bridges sit on trust boundaries, so they are high-value targets.

- **Zones and conduits (IEC 62443):** a *zone* groups assets with a common security requirement, and a *conduit* is the controlled channel between zones. A bridge or gateway is the implementation of a conduit.
- **Purdue-style layering:** traffic between field/control levels and enterprise levels should pass through a controlled demilitarized zone, not a flat network.
- **Authentication and encryption:** DDS-Security (SROS2 in ROS 2) for DDS, mutual TLS for MQTT, and OPC UA SecurityPolicies with signed and encrypted messages.
- **Allow-listing:** forward only named topics, types, and directions. Deny everything else by default.
- **Rate limiting and validation:** bound message sizes and rates, and validate ranges and schemas before forwarding commands into a control domain.
- **Unidirectional gateways:** where information must leave a zone but nothing may enter, use a data diode.

**Safety boundary note:** a general-purpose gateway must not be treated as part of a safety function. Safety-rated communication (for example, PROFIsafe or FSoE) relies on a "black channel" principle in which the safety protocol detects corruption end to end, independent of the intermediate transport. Never route safety-critical stop commands through a non-certified translation path.

### Real-Time Boundaries

Hard real-time domains (an EtherCAT cycle at 1 kHz, for example) should be isolated from non-real-time middleware by a **decoupling interface**: lock-free ring buffers or shared memory written by the RT thread and read by a non-RT bridge thread. The RT side never blocks on network I/O, memory allocation, or serialization.

```mermaid
flowchart LR
    subgraph RT["Real-time domain"]
        A["EtherCAT master cycle"] --> B["Lock-free ring buffer"]
    end
    subgraph NRT["Non-real-time domain"]
        C["Bridge thread"] --> D["ROS 2 publisher"]
        C --> E["MQTT client"]
    end
    B --> C
```

### Testing and Observability

**Validation checklist**

1. Verify **discovery isolation**: confirm nodes in domain A cannot see domain B except through the bridge.
2. Verify **type and field fidelity**: compare payloads on both sides, including units and ordering.
3. Verify **QoS compatibility** with `ros2 topic info -v <topic>` on both sides.
4. Measure **latency and rate** across the bridge.
5. Run **fault injection**: link loss, delay, packet loss, bridge restarts.

```bash
# Inspect endpoints and QoS in each domain
ROS_DOMAIN_ID=2 ros2 topic info /chatter -v
ROS_DOMAIN_ID=3 ros2 topic info /chatter -v

# Measure rate on the bridged side
ROS_DOMAIN_ID=3 ros2 topic hz /chatter

# Emulate a degraded WAN link (Linux, requires root)
sudo tc qdisc add dev eth0 root netem delay 50ms loss 1%
sudo tc qdisc del dev eth0 root
```

Expose bridge metrics (messages forwarded, dropped, queue depth, translation errors, reconnect count, end-to-end latency histogram) and alert on sustained queue growth.

### Common Pitfalls

- **Bridging everything:** forwarding all topics creates bandwidth storms and widens the attack surface. Use explicit allow-lists.
- **Multicast over WAN:** DDS discovery relies on multicast by default and does not traverse most WAN links. Use a Discovery Server, static peers, or a router-based bridge such as Zenoh.
- **QoS mismatch:** silent non-matching endpoints (no error, no data). Always check `ros2 topic info -v`.
- **Restamped timestamps:** hidden latency and invalid sensor fusion.
- **Unbounded buffers:** memory exhaustion on a long link outage.
- **Implicit unit conversion:** valid but wrong data crossing the boundary.
- **Treating `RELIABLE` as end-to-end:** reliability applies per hop.
- **Single point of failure:** a lone gateway can disconnect the cell. Plan redundancy or graceful degradation.

**Conclusion**

Bridging protocols and domain boundaries is the discipline of connecting heterogeneous or isolated communication scopes while preserving the guarantees that matter and making the lost ones explicit. A sound design chooses the narrowest bridge that works, applies least-privilege forwarding, translates data model, QoS, time, and security deliberately, bounds every queue, and treats the bridge itself as a monitored, secured, and testable component.

**Related Topics**

- DDS Discovery Server and static peer configuration
- DDS-Security and SROS2 permissions design
- Zenoh routers, storage, and query semantics
- MQTT 5 features: shared subscriptions, session expiry, user properties
- OPC UA information modeling and PubSub (Part 14)
- Sparkplug B for industrial MQTT
- IEC 62443 zones and conduits in robotic cells
- ros2_control hardware interfaces and real-time decoupling
- Time synchronization with PTP and clock-offset handling
- Schema evolution and canonical data model governance