## Bridging Heterogeneous Robot Systems

### Overview

Bridging heterogeneous robot systems addresses the integration challenge of connecting robots or subsystems that do not share a common middleware, ROS version, or communication protocol — for example, ROS 1 to ROS 2 migration periods, multi-vendor fleets using different internal stacks, or non-ROS robots that must interoperate with a ROS 2-based fleet management layer. This requires translation layers that map messages, services, and semantics across incompatible systems.

### Key Points

- **ROS 1 to ROS 2 bridging** is a common transitional need, handled primarily by `ros1_bridge`, which dynamically or statically maps equivalent message types between the two middleware generations.
- **Cross-domain ROS 2 bridging** (`domain_bridge`) relays specific topics/services between ROS 2 systems on different domain IDs, useful when systems are intentionally isolated but need selective interoperability.
- **Non-ROS integration** (proprietary robot APIs, industrial protocols) typically requires a custom adapter node that translates between the foreign protocol and standard ROS 2 interfaces.
- Bridges introduce a **translation boundary** with associated latency, potential message loss under load, and type-mapping limitations — they are integration conveniences, not transparent zero-cost pass-throughs.

### ROS 1 to ROS 2 Bridge (`ros1_bridge`)

`ros1_bridge` runs as a standalone process with connections to both a ROS 1 master and a ROS 2 DDS domain, translating messages between equivalent types on each side.

```mermaid
flowchart LR
    A[ROS 1 Node] -->|ROS 1 topic| B[ros1_bridge]
    B -->|ROS 2 topic - translated message| C[ROS 2 Node]
    C -->|ROS 2 topic| B
    B -->|ROS 1 topic - translated message| A
```

**Dynamic bridging** automatically discovers and bridges all topics with known equivalent message type mappings:

```bash
# Requires sourcing both a ROS 1 and ROS 2 workspace
source /opt/ros/noetic/setup.bash
source /opt/ros/humble/setup.bash

ros2 run ros1_bridge dynamic_bridge
```

**Static bridging** explicitly configures which specific topics/types to bridge, offering more control and lower overhead than dynamically scanning all available topics:

```yaml
# bridge.yaml
topics:
  - topic: /scan
    type: sensor_msgs/LaserScan
    queue_size: 10
  - topic: /cmd_vel
    type: geometry_msgs/Twist
    queue_size: 1
```

```bash
ros2 run ros1_bridge parameter_bridge __params:=bridge.yaml
```

| Mode | Trade-off |
| --- | --- |
| Dynamic bridge | Convenient, automatically bridges all mappable topics, but scans continuously and bridges everything indiscriminately (higher overhead, less control) |
| Static/parameter bridge | Explicit topic list, lower overhead, requires manual configuration maintenance as topics change |

[Inference] `ros1_bridge` can only translate message types for which an equivalent mapping has been generated at build time (via its message-generation tooling comparing ROS 1 and ROS 2 message definitions); custom message types require the bridge to be rebuilt with both message packages available, or bridging falls back to being unavailable for that type.

### Service and Action Bridging

Beyond topics, `ros1_bridge` also supports service bridging, though with directionality constraints (bridging is typically only supported in one calling direction per service, depending on bridge configuration and version) and does not natively support bridging ROS 2 actions, since ROS 1 has no native action concept equivalent — action bridging typically requires wrapping the ROS 1 side's approximate action-like pattern (e.g. `actionlib`) with additional translation logic.

### domain_bridge for Cross-Domain ROS 2

When two ROS 2 systems intentionally operate on separate `ROS_DOMAIN_ID` values (for isolation) but need selective data sharing, `domain_bridge` relays specified topics between domains without merging them entirely:

```yaml
# domain_bridge_config.yaml
topics:
  robot_status:
    type: my_msgs/msg/RobotStatus
    from_domain: 1
    to_domain: 0
  fleet_command:
    type: my_msgs/msg/FleetCommand
    from_domain: 0
    to_domain: 1
```

```bash
ros2 run domain_bridge domain_bridge domain_bridge_config.yaml
```

```mermaid
flowchart LR
    A[Domain 1: Robot Internal Stack] -->|robot_status| B[domain_bridge]
    B -->|robot_status relayed| C[Domain 0: Fleet Management]
    C -->|fleet_command| B
    B -->|fleet_command relayed| A
```

This pattern is common when a robot's internal stack is deliberately isolated (its own domain, reducing internal discovery traffic and avoiding accidental cross-robot topic collisions) while still needing a controlled channel to fleet-level infrastructure.

### Bridging Non-ROS Systems

Robots or subsystems using proprietary protocols (vendor-specific TCP/serial protocols, industrial fieldbus protocols, REST APIs) require a custom adapter node translating between the foreign interface and standard ROS 2 topics/services/actions.

```mermaid
flowchart LR
    A[Proprietary Robot API - REST/TCP] <-->|custom adapter node| B[ROS 2 Topics/Services/Actions]
    B --> C[Fleet Management / Nav2 / Other ROS 2 Consumers]
```

Example structure for a custom adapter:

```python
class VendorRobotAdapter(Node):
    def __init__(self):
        super().__init__('vendor_robot_adapter')
        self.vendor_client = VendorAPIClient(host='192.168.1.50')

        self.status_pub = self.create_publisher(RobotStatus, 'status', 10)
        self.cmd_sub = self.create_subscription(
            Twist, 'cmd_vel', self.cmd_vel_callback, 10)

        self.create_timer(0.1, self.poll_vendor_status)

    def poll_vendor_status(self):
        native_status = self.vendor_client.get_status()
        self.status_pub.publish(translate_to_ros_msg(native_status))

    def cmd_vel_callback(self, msg):
        self.vendor_client.send_velocity_command(msg.linear.x, msg.angular.z)
```

This pattern underlies Open-RMF's Fleet Adapter concept and similar multi-vendor integration approaches — the adapter absorbs all protocol-specific translation, presenting a uniform ROS 2 (or RMF-standardized) interface outward.

### Bridging Considerations and Limitations

| Concern | Detail |
| --- | --- |
| **Latency** | Every bridge hop adds translation and (de)serialization latency; generally acceptable for status/command topics, potentially problematic for high-frequency control loops |
| **Message loss under load** | Bridges typically use bounded queues (`queue_size`); sustained high-throughput topics can overflow these and drop messages |
| **Type mapping completeness** | Not all message types have established mappings (especially custom messages); mapping generation/maintenance is an ongoing integration cost |
| **QoS mismatch** | ROS 1 has no native QoS concept; ROS 2's QoS profiles must be given sensible defaults when bridging, which may not match the original publisher's intent |
| **Semantic mismatch** | Even with successful type translation, differing conventions (coordinate frames, units, timing semantics) between systems being bridged require careful validation, not just message compatibility |

[Inference] Bridges are best treated as integration infrastructure for specific, deliberately chosen interfaces rather than a blanket mechanism for merging two systems — bridging every topic indiscriminately (particularly via the dynamic `ros1_bridge` mode) can introduce unnecessary latency and resource overhead for topics that didn't actually need cross-system visibility.

### Common Issues

- **Bridged topic exists but carries no data**: verify QoS compatibility on the ROS 2 side (bridges typically expose configurable QoS, but a mismatch with a ROS 2 subscriber's requested QoS can prevent delivery) and confirm the bridge process has resolved both endpoints (ROS 1 master and ROS 2 domain).
- **Custom message type not bridging**: `ros1_bridge`'s type mapping must be generated at build time with both message packages present; verify the bridge was built in an environment where both message definitions were available.
- **High-frequency topic causes dropped messages through bridge**: increase the bridge's queue size, or reconsider whether that specific topic genuinely needs cross-system bridging versus being resolvable locally.
- **domain_bridge relays topic but downstream consumer never receives target type**: verify the message type is registered identically (including full type name) in the bridge configuration and matches the actual publisher/subscriber type exactly.

**Related Topics**

- Distributed Discovery Across Networks and DDS domain isolation strategies
- Fleet Management Concepts and the Fleet Adapter integration pattern
- Namespacing Strategies for Robot Fleets as a complementary isolation mechanism
- ROS 1 to ROS 2 migration strategies beyond bridging (full stack porting)
- QoS profile configuration and compatibility across bridged systems