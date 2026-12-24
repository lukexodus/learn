## Interfacing Across Middleware Generations


### Overview

Robotics systems rarely live inside a single middleware generation. Legacy ROS1 (DDS-less, TCPROS/UDPROS-based) deployments, ROS2 (DDS-based) systems, non-ROS lightweight middleware, and proprietary industrial protocols frequently must coexist during migrations, multi-team integrations, or heterogeneous deployments where different subsystems were built years apart on different stacks. Interfacing across these generations requires understanding where the boundaries are architecturally incompatible versus where a bridge can transparently translate.

### The Core Incompatibility: ROS1 vs. ROS2 Transport

ROS1 uses a custom TCP-based transport (TCPROS) with a centralized **ROS Master** for discovery and a homegrown serialization format. ROS2 replaced this with DDS (or DDS-XRCE for micro-ROS), which provides decentralized peer-to-peer discovery and a standardized wire format (typically CDR). These are not wire-compatible — a ROS1 node cannot directly discover or exchange messages with a ROS2 node without an intermediary.

```mermaid
flowchart LR
    subgraph ROS1["ROS1 Domain"]
        M[ROS Master] --- N1[ros1_node_a]
        M --- N2[ros1_node_b]
    end
    BRIDGE[ros1_bridge]
    subgraph ROS2["ROS2 Domain"]
        D[DDS Discovery] --- N3[ros2_node_a]
        D --- N4[ros2_node_b]
    end
    N1 <-->|TCPROS| BRIDGE
    BRIDGE <-->|DDS/RTPS| N3
```

### ros1_bridge

**Key Points**

- `ros1_bridge` is the standard tool for connecting ROS1 and ROS2 graphs: it runs as a dual-linked process, participating simultaneously in the ROS1 Master's topic registry and the ROS2 DDS domain, and republishes messages between matched topics
- Message type mapping must be explicit and pre-generated for each `.msg`/`.srv` pair the bridge is expected to translate — types without a registered mapping are silently unavailable across the bridge, not an error at the bridge's own level
- The bridge introduces a serialization/deserialization hop per message on every crossed topic, adding latency compared to native intra-generation communication — unsuitable as a permanent solution for high-frequency, latency-sensitive topics such as raw sensor streams or control loops

```bash
# Typical invocation (requires both ROS1 and ROS2 environments sourced)
source /opt/ros/noetic/setup.bash
source /opt/ros/humble/setup.bash
export ROS_MASTER_URI=http://localhost:11311
ros2 run ros1_bridge dynamic_bridge --bridge-all-topics
```

**Key Points**

- `dynamic_bridge --bridge-all-topics` auto-discovers and bridges any topic with a known type mapping on both sides, convenient for migration phases but wasteful of bandwidth/CPU in production if only a handful of topics actually need cross-generation visibility
- A static, explicitly configured bridge (specifying exact topic names and types via a YAML config or a custom bridge node) is standard practice for production deployments, since it avoids bridging unrelated internal topics and makes the cross-generation data flow auditable

### Migration Strategy: Strangler Pattern

**Key Points**

- Rather than a single cutover, ROS1-to-ROS2 migrations commonly follow a strangler pattern: new subsystems are built natively in ROS2, `ros1_bridge` connects them to the still-running legacy ROS1 system, and legacy nodes are incrementally ported and removed from the ROS1 side as their ROS2 replacements come online
- This keeps the system continuously operable throughout a multi-month or multi-year migration rather than requiring a full-system rewrite before anything can ship — a standard justification for the strangler pattern's use in staged infrastructure migrations generally, not unique to robotics

```mermaid
flowchart TD
    A["Phase 1: Full ROS1"] --> B["Phase 2: ROS1 core + ROS2 new modules, bridged"]
    B --> C["Phase 3: ROS2 core + shrinking ROS1 legacy, bridged"]
    C --> D["Phase 4: Full ROS2, bridge removed"]
```

### Interfacing ROS2 with Non-ROS Middleware

**Gateway Node Pattern**

The general solution for connecting ROS2 to any non-ROS middleware (MQTT, ZeroMQ, a proprietary fieldbus protocol, a vendor robot controller SDK) is a **gateway node**: a ROS2 node that speaks native ROS2 on one side and the foreign protocol's client library on the other, translating message content and lifecycle events between the two domains.

```python
# Simplified MQTT-to-ROS2 gateway sketch
import rclpy
from rclpy.node import Node
from std_msgs.msg import String
import paho.mqtt.client as mqtt

class MqttGateway(Node):
    def __init__(self):
        super().__init__('mqtt_gateway')
        self.publisher = self.create_publisher(String, 'from_mqtt', 10)
        self.mqtt_client = mqtt.Client()
        self.mqtt_client.on_message = self.on_mqtt_message
        self.mqtt_client.connect('broker.local', 1883)
        self.mqtt_client.subscribe('telemetry/#')
        self.mqtt_client.loop_start()

        self.subscription = self.create_subscription(
            String, 'to_mqtt', self.on_ros_message, 10)

    def on_mqtt_message(self, client, userdata, msg):
        ros_msg = String()
        ros_msg.data = msg.payload.decode('utf-8')
        self.publisher.publish(ros_msg)

    def on_ros_message(self, msg):
        self.mqtt_client.publish('command/from_ros', msg.data)
```

**Key Points**

- The gateway owns exactly one responsibility: protocol translation. Business logic belongs in nodes on either side of it, not inside the gateway — conflating the two makes the gateway a bottleneck for both protocol maintenance and application logic changes
- Message semantics rarely map one-to-one across protocol boundaries (e.g., MQTT's QoS levels 0/1/2 versus DDS's reliability/durability/history QoS policies) — the gateway must make an explicit, documented decision about how foreign delivery guarantees degrade or map onto ROS2 QoS profiles, since an implicit or undocumented mapping is a common source of silent message loss discovered only under load [Inference]

### Interfacing with rmw_zenoh as a Transitional Layer

**Key Points**

- Because `rmw_zenoh` implements the standard `rmw` interface, a ROS2 system can switch its underlying middleware from a DDS implementation to Zenoh via an environment variable / build configuration change (`RMW_IMPLEMENTATION=rmw_zenoh_cpp`) without any application code changes, since node/topic/service APIs remain unchanged above the `rmw` layer
- This makes Zenoh usable as an interim bridging layer for WAN-spanning or bandwidth-constrained links between two ROS2 domains, rather than requiring a custom gateway node — it operates at the middleware substitution layer, distinct from the application-level gateway pattern used for genuinely foreign protocols

### Interfacing micro-ROS with Full ROS2

**Key Points**

- The micro-ROS Agent (see micro-ROS architecture) is itself the interfacing layer between DDS-XRCE MCU clients and the full DDS graph — no additional bridge is required beyond the Agent process, since the Agent participates natively in both protocol domains
- The interfacing consideration specific to this boundary is QoS and memory-bound topic count on the MCU side: a full ROS2 node with unconstrained QoS settings publishing to a micro-ROS subscriber configured for a small, fixed memory pool can silently drop messages once the MCU's static buffer is exhausted — matching QoS depth/reliability settings deliberately across this boundary is required, not automatic

### Version Skew Within a Single Generation

**Key Points**

- Even within ROS2 alone, DDS vendor interoperability is not guaranteed by default — Fast DDS and Cyclone DDS, though both RTPS-compliant, have historically required explicit interoperability configuration (matching QoS profiles, sometimes vendor-specific discovery tuning) to communicate reliably across a shared domain
- Message definition (`.msg`/`.srv`/`.action`) changes across a project's own versions require careful field-compatible evolution (adding fields is typically safe; removing or retyping fields breaks binary compatibility across nodes built against different message versions) — a rolling upgrade of a multi-node system must account for this or risk partial-graph incompatibility during the rollout window

### Interfacing Considerations Summary

**Example**

| Boundary | Typical Bridge Mechanism | Primary Risk |
| --- | --- | --- |
| ROS1 ↔ ROS2 | `ros1_bridge` | Added per-message latency; incomplete type mapping coverage |
| ROS2 ↔ MQTT/ZeroMQ/proprietary | Custom gateway node | QoS/delivery-guarantee semantic mismatch |
| ROS2 (DDS) ↔ ROS2 (Zenoh) | `rmw_zenoh` substitution | Maturity/tooling gaps versus established DDS vendors |
| Full ROS2 ↔ micro-ROS | micro-ROS Agent | MCU static memory pool exhaustion under mismatched QoS |
| DDS vendor A ↔ DDS vendor B | RTPS interop configuration | Discovery/QoS profile mismatches despite RTPS compliance |
| Same-generation, different message versions | Field-compatible schema evolution | Binary incompatibility during rolling upgrades |

---

**Related Topics**

- QoS policy compatibility matrices across DDS vendors and protocol generations
- `ros1_bridge` message-pair generation and custom type mapping authoring
- Strangler-pattern migration planning for multi-year legacy system replacement
- DDS-Security and TLS/mTLS considerations when bridging across trust boundaries
- Schema evolution and backward/forward compatibility for `.msg`/`.srv`/`.action` interfaces