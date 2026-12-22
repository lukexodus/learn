## ROS 2 Design Goals and Architecture


### Overview

ROS 2 (Robot Operating System 2) is an open-source middleware framework for building robot software. It is not an operating system in the traditional sense. It provides a communication layer, a set of client libraries, build and packaging tools, and a large ecosystem of reusable packages (navigation, manipulation, perception, simulation, and more). Code written against ROS 2 is organized as many small, independent processes (**nodes**) that exchange typed messages.

ROS 2 was created because the original ROS (now called ROS 1) was designed around assumptions that stopped holding as robotics moved into products: a single robot, a reliable network, a workstation-class computer, and a research setting. ROS 2 is a re-architecture, not an incremental update, and it reflects lessons from ROS 1 deployments.

**Key Points**

- ROS 2 is a layered architecture: application code sits on a client library (`rclcpp`, `rclpy`), which sits on a language-independent C core (`rcl`), which sits on an abstract middleware interface (`rmw`), which sits on a concrete transport implementation (DDS or another RMW).
- The default discovery and transport model is **decentralized**. There is no central master process.
- **Quality of Service (QoS)** policies make reliability, durability, and timing behavior explicit and configurable per connection.
- Real-time capable design, multi-robot operation, security, and cross-platform support are explicit goals, but real-time behavior depends on how the application is built and deployed, not on ROS 2 alone.
- ROS 2 is released as **distributions** on a fixed cadence, with long-term-support (LTS) releases for production use.
- Details such as defaults, available RMW implementations, and supported features vary by distribution. Verify against the documentation for the release in use.

---

### Design Goals

#### Motivations and Limitations of ROS 1

| ROS 1 limitation | Consequence |
| --- | --- |
| Central **ROS Master** for naming and discovery | Single point of failure; all nodes must reach one host |
| Custom TCP-based transport (TCPROS/UDPROS) | Poor behavior on lossy links, no configurable reliability per topic |
| Assumed reliable, low-latency network | Hard to use over Wi-Fi or across unreliable links |
| No built-in real-time support | Unsuitable for hard or firm real-time control without workarounds |
| Weak security model | No authentication or encryption of graph traffic |
| Single-robot assumption | Multi-robot setups required manual namespacing and network tricks |
| Primary support for Linux | Limited Windows and macOS support |
| Tight coupling between node execution and process boundaries | No first-class way to compose nodes in one process without serialization |

#### Goals of ROS 2

| Goal | How the architecture addresses it |
| --- | --- |
| **Distributed, no single point of failure** | Decentralized discovery over DDS (no master) |
| **Configurable communication reliability** | QoS policies per publisher and subscriber |
| **Multi-robot support** | Domain IDs for isolation, namespaces, and no global master |
| **Production readiness** | Lifecycle nodes, deterministic build tooling, LTS distributions, testing infrastructure |
| **Real-time suitability** | Executors and memory-allocation practices that permit real-time design, use of real-time kernels and careful coding |
| **Security** | SROS 2 using DDS-Security (authentication, access control, encryption) |
| **Cross-platform** | Linux, Windows, and macOS support at varying tiers |
| **Language flexibility** | Shared C core (`rcl`) under thin language bindings |
| **Embedded and microcontroller reach** | micro-ROS brings ROS 2 concepts to resource-constrained devices |
| **Standards-based middleware** | Build on an existing standard (DDS) instead of a custom protocol |
| **Modularity and swappability** | Abstract middleware interface (`rmw`) permits different transport implementations |

**Conclusion:** the design favors explicit configuration (QoS, security, lifecycle) over implicit behavior, trading some ease of first use for predictability in deployed systems.

---

### Layered Architecture

```mermaid
flowchart TD
    APP[Application: user nodes, launch files, packages] --> CL[Client libraries: rclcpp, rclpy, others]
    CL --> RCL[rcl: language-independent C client library core]
    RCL --> RMW[rmw: ROS middleware interface - abstract API]
    RMW --> IMPL[RMW implementations: rmw_fastrtps, rmw_cyclonedds, rmw_connextdds, rmw_zenoh, others]
    IMPL --> TRANSPORT[Transport: UDP, shared memory, TCP, others]
    TRANSPORT --> OS[Operating system and network]
```

#### Layer Responsibilities

| Layer | Package examples | Responsibility |
| --- | --- | --- |
| **Application** | User packages, `nav2`, `moveit2` | Robot logic built from nodes |
| **Client library** | `rclcpp`, `rclpy` | Idiomatic API in each language: nodes, publishers, subscribers, timers, services, actions, executors, parameters |
| **`rcl`** | `rcl` (C) | Common logic shared by all client libraries, so behavior is consistent across languages |
| **`rmw`** | `rmw` (C interface) | Abstract middleware contract: create publishers, subscribers, services, wait sets, graph queries, QoS types |
| **RMW implementation** | `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`, `rmw_connextdds`, `rmw_zenoh_cpp` | Adapts a concrete middleware to the `rmw` interface |
| **Middleware / transport** | eProsima Fast DDS, Eclipse Cyclone DDS, RTI Connext DDS, Zenoh | Discovery, serialization on the wire, reliability, transport |

Supporting pieces include `rosidl` (interface definition and code generation), `rcutils` (C utilities), `rcl_logging`, and `tracetools` (tracing instrumentation).

The available RMW implementations, their maintenance tier, and the default one differ between distributions. Check the documentation for the distribution in use before relying on a specific one [Unverified for any given release].

#### Why the Layers Matter

- Swapping the middleware is a runtime configuration choice (`RMW_IMPLEMENTATION`), not a code change, provided the application uses standard QoS.
- Because `rcl` is shared, a new language binding only needs to wrap the C API.
- Different RMW implementations can interoperate on the wire when they implement the same DDS/RTPS standard, though QoS support and corner-case behavior differ [Unverified for specific version pairs].

---

### The ROS Computation Graph

The **computation graph** is the network of processes exchanging data. Its elements:

| Concept | Description |
| --- | --- |
| **Node** | A process-level or component-level unit of computation with a name and namespace. Each node has publishers, subscribers, services, actions, timers, and parameters. |
| **Topic** | A named, typed, many-to-many, asynchronous publish/subscribe channel |
| **Message** | A typed data structure defined in `.msg` files, carried over topics |
| **Service** | A synchronous-style request/response interaction (`.srv` files), intended for short operations |
| **Action** | A long-running, goal-oriented interaction with feedback and cancellation (`.action` files) |
| **Parameter** | A named, typed, node-local configuration value, changeable at runtime |
| **Interface** | Collective name for message, service, and action types |

#### Communication Patterns

| Pattern | Direction | Timing | Typical use |
| --- | --- | --- | --- |
| **Topic** | One-to-many, many-to-many | Asynchronous, streaming | Sensor data, state, velocity commands |
| **Service** | Client to server, then reply | Request/response | Query state, trigger a short operation, set a mode |
| **Action** | Client to server with feedback stream and result | Long-running, cancellable | Navigate to pose, grasp an object, follow a trajectory |
| **Parameter** | Node configuration | On-demand | Tuning values, feature flags |

Actions are built on top of topics and services internally: a goal service, a result service, a cancel service, and feedback and status topics.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>ROS 2 Computation Graph Patterns (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">ROS 2 Computation Graph Patterns (svg_diagram)</text>
<rect x="40" y="60" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="115" y="83" font-family="sans-serif" font-size="13" text-anchor="middle">camera_driver</text>
<text x="115" y="99" font-family="sans-serif" font-size="11" text-anchor="middle">node (publisher)</text>
<rect x="310" y="40" width="160" height="40" rx="20" fill="#fef7e0" stroke="#f9ab00" />
<text x="390" y="64" font-family="sans-serif" font-size="12" text-anchor="middle">/camera/image_raw</text>
<rect x="590" y="30" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="665" y="53" font-family="sans-serif" font-size="13" text-anchor="middle">detector</text>
<text x="665" y="69" font-family="sans-serif" font-size="11" text-anchor="middle">node (subscriber)</text>
<rect x="590" y="100" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="665" y="123" font-family="sans-serif" font-size="13" text-anchor="middle">recorder</text>
<text x="665" y="139" font-family="sans-serif" font-size="11" text-anchor="middle">node (subscriber)</text>
<line x1="190" y1="80" x2="310" y2="64" stroke="#555555" stroke-width="2" />
<line x1="470" y1="60" x2="590" y2="55" stroke="#555555" stroke-width="2" />
<line x1="470" y1="68" x2="590" y2="120" stroke="#555555" stroke-width="2" />
<text x="390" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">topic: many-to-many, asynchronous</text>
<rect x="40" y="190" width="150" height="50" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="115" y="213" font-family="sans-serif" font-size="13" text-anchor="middle">client node</text>
<text x="115" y="229" font-family="sans-serif" font-size="11" text-anchor="middle">service client</text>
<rect x="590" y="190" width="150" height="50" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="665" y="213" font-family="sans-serif" font-size="13" text-anchor="middle">server node</text>
<text x="665" y="229" font-family="sans-serif" font-size="11" text-anchor="middle">service server</text>
<line x1="190" y1="205" x2="590" y2="205" stroke="#555555" stroke-width="2" />
<line x1="590" y1="228" x2="190" y2="228" stroke="#555555" stroke-dasharray="5,4" />
<text x="390" y="198" font-family="sans-serif" font-size="11" text-anchor="middle">request</text>
<text x="390" y="245" font-family="sans-serif" font-size="11" text-anchor="middle">response</text>
<rect x="40" y="280" width="150" height="50" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="115" y="303" font-family="sans-serif" font-size="13" text-anchor="middle">action client</text>
<text x="115" y="319" font-family="sans-serif" font-size="11" text-anchor="middle">goal, cancel</text>
<rect x="590" y="280" width="150" height="50" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="665" y="303" font-family="sans-serif" font-size="13" text-anchor="middle">action server</text>
<text x="665" y="319" font-family="sans-serif" font-size="11" text-anchor="middle">feedback, result</text>
<line x1="190" y1="295" x2="590" y2="295" stroke="#555555" stroke-width="2" />
<line x1="590" y1="315" x2="190" y2="315" stroke="#555555" stroke-dasharray="5,4" />
<text x="390" y="288" font-family="sans-serif" font-size="11" text-anchor="middle">goal, cancel request</text>
<text x="390" y="333" font-family="sans-serif" font-size="11" text-anchor="middle">feedback stream, final result</text>
</svg>

---

### Middleware: DDS and the RMW Abstraction

#### What DDS Provides

The **Data Distribution Service (DDS)** is an Object Management Group standard for data-centric publish/subscribe. Its wire protocol is **RTPS** (Real-Time Publish-Subscribe). ROS 2 adopted it to avoid maintaining a custom transport and discovery stack. Relevant capabilities:

- **Decentralized discovery:** participants find each other without a central broker.
- **Rich QoS policies:** reliability, durability, history, deadline, lifespan, liveliness.
- **Typed, serialized data** using CDR (Common Data Representation).
- **Multiple transports**, including UDP and, in some implementations, shared memory.
- **Security** through the DDS-Security specification.

ROS 2 uses a *subset* of DDS concepts and hides most DDS types behind the `rmw` layer, so users rarely write DDS code directly.

#### DDS Concepts Mapped to ROS 2

| DDS concept | ROS 2 equivalent |
| --- | --- |
| Domain | **ROS domain ID** (`ROS_DOMAIN_ID`) |
| DomainParticipant | Typically one per **context** (process), not per node, in current designs |
| Topic | ROS topic (with `rt/` name prefix for topics, `rq/` and `rr/` for service requests and replies) |
| DataWriter / DataReader | Publisher / subscription |
| QoS policy | ROS 2 QoS profile |
| Type support | Generated from `.msg` files by `rosidl` |

Participant-per-context (rather than per-node) reduces discovery overhead. This mapping is version-dependent, so verify in the documentation of the distribution used.

#### RMW Implementations

| Implementation | Notes |
| --- | --- |
| `rmw_fastrtps_cpp` | eProsima Fast DDS. Historically the default in many distributions |
| `rmw_cyclonedds_cpp` | Eclipse Cyclone DDS. Commonly chosen for lean footprint and predictable behavior |
| `rmw_connextdds` | RTI Connext DDS, a commercial implementation with a free-for-research option |
| `rmw_zenoh_cpp` | Zenoh-based, a non-DDS implementation aimed at routed and constrained networks |

The default implementation and the support tier of each change across releases. Select explicitly for production:

```bash
# Select the middleware at runtime (must be installed)
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ros2 run demo_nodes_cpp talker

# Show which implementation is active
ros2 doctor --report | grep -i middleware
```

---

### Quality of Service

QoS policies are attached to each publisher and subscriber. A connection forms only when the offered and requested policies are **compatible**.

#### Core Policies

| Policy | Values | Meaning |
| --- | --- | --- |
| **Reliability** | `RELIABLE`, `BEST_EFFORT` | Retransmit lost samples, or do not |
| **Durability** | `VOLATILE`, `TRANSIENT_LOCAL` | Whether late-joining subscribers receive previously published samples |
| **History** | `KEEP_LAST` (with `depth`), `KEEP_ALL` | How many samples are retained for delivery |
| **Deadline** | Duration | Maximum expected period between samples |
| **Lifespan** | Duration | How long a sample remains valid |
| **Liveliness** | `AUTOMATIC`, `MANUAL_BY_TOPIC`, plus a lease duration | How the system decides a publisher is alive |

#### Compatibility Rules

| Publisher offers | Subscriber requests | Connects? |
| --- | --- | --- |
| `RELIABLE` | `RELIABLE` | Yes |
| `RELIABLE` | `BEST_EFFORT` | Yes (subscriber gets best-effort behavior) |
| `BEST_EFFORT` | `RELIABLE` | **No** |
| `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` | Yes |
| `TRANSIENT_LOCAL` | `VOLATILE` | Yes |
| `VOLATILE` | `TRANSIENT_LOCAL` | **No** |

A silent failure to connect is very often a QoS mismatch. ROS 2 can raise QoS incompatibility events, and `ros2 topic info -v` shows the QoS of each endpoint.

#### Predefined Profiles

| Profile | Approximate settings | Use |
| --- | --- | --- |
| Default | Reliable, volatile, keep last (depth 10) | General-purpose topics |
| Sensor data | Best effort, volatile, small depth | High-rate sensor streams |
| Services | Reliable, volatile | Service request and reply traffic |
| Parameters | Reliable, volatile, larger depth | Parameter services |
| System default | Defers to the RMW implementation's defaults | Interoperability testing |

Exact values of predefined profiles can change between releases. Check the `rclcpp` and `rclpy` documentation for the distribution in use.

**Example**

Publisher and subscriber with explicit QoS in `rclpy`:

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import (QoSProfile, ReliabilityPolicy, HistoryPolicy,
                       DurabilityPolicy, qos_profile_sensor_data)
from std_msgs.msg import String


class QosDemo(Node):
    def __init__(self):
        super().__init__("qos_demo")

        # Reliable, keep the last 5 samples, late joiners get the latest sample
        status_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=5,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
        )
        self.status_pub = self.create_publisher(String, "robot/status", status_qos)

        # Sensor-style stream: best effort, latest sample wins
        self.sensor_sub = self.create_subscription(
            String, "robot/sensor", self.on_sensor, qos_profile_sensor_data)

        self.timer = self.create_timer(1.0, self.publish_status)

    def publish_status(self):
        msg = String()
        msg.data = "nominal"
        self.status_pub.publish(msg)

    def on_sensor(self, msg: String):
        self.get_logger().info(f"sensor: {msg.data}")


def main():
    rclpy.init()
    rclpy.spin(QosDemo())


if __name__ == "__main__":
    main()
```

---

### Discovery and Network Configuration

#### Decentralized Discovery

By default, participants discover each other by exchanging discovery messages (commonly via UDP multicast on the local network). Each participant learns the set of matching endpoints and their QoS, then data flows directly between them (peer-to-peer).

| Setting | Purpose |
| --- | --- |
| `ROS_DOMAIN_ID` | Integer that partitions the network into isolated graphs. Nodes in different domains do not discover each other. Valid range depends on platform and port mapping, commonly 0 to 101 safely |
| `ROS_LOCALHOST_ONLY` (older) / `ROS_AUTOMATIC_DISCOVERY_RANGE` (newer) | Limit discovery to the local machine or subnet |
| `ROS_STATIC_PEERS` (newer) | Explicit list of peers for unicast discovery |
| Discovery Server (Fast DDS) | Central discovery point that reduces multicast traffic |
| Zenoh router (`rmw_zenoh_cpp`) | Router-based discovery for routed or lossy networks |

```bash
export ROS_DOMAIN_ID=42
# Newer distributions:
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
```

The domain ID is **not** a security boundary. It only partitions discovery. Use SROS 2 for access control.

Multicast discovery works poorly on many Wi-Fi networks because multicast frames are sent at low rates without acknowledgment and are sometimes filtered by access points. Unicast peers, a discovery server, or a router-based RMW are the usual remedies.

#### Namespaces, Remapping, and Names

| Mechanism | Example | Effect |
| --- | --- | --- |
| Namespace | `ros2 run pkg exe --ros-args -r __ns:=/robot1` | Prefix all names of the node with `/robot1` |
| Remapping | `-r chatter:=robot1/chatter` | Change a name at launch without modifying code |
| Fully qualified name | `/robot1/camera/image_raw` | Absolute, unambiguous |
| Relative name | `camera/image_raw` | Resolved against the node's namespace |
| Private name | `~/debug` | Resolved against the node's fully qualified name |

Namespaces and remapping are the main tools for running several robots, or several instances of the same software, in one ROS graph.

---

### Nodes, Executors, and Concurrency

A node registers **callbacks** (subscription handlers, timers, service handlers, action handlers). The **executor** decides when and on which thread each callback runs.

| Executor | Behavior | Use |
| --- | --- | --- |
| **SingleThreadedExecutor** | One thread runs callbacks sequentially | Simple, deterministic, no shared-data races between callbacks |
| **MultiThreadedExecutor** | A thread pool runs callbacks concurrently | Higher throughput, requires thread-safe shared state |
| **StaticSingleThreadedExecutor** (C++) | Precomputes the wait set, lower overhead for static graphs | Performance-sensitive fixed graphs |
| **EventsExecutor** (C++, availability varies by distribution) | Event-driven instead of polling wait sets | Lower latency and CPU use |

#### Callback Groups

Callback groups control concurrency within a node under a multi-threaded executor.

| Type | Behavior |
| --- | --- |
| **MutuallyExclusive** | Callbacks in the group never run concurrently |
| **Reentrant** | Callbacks in the group may run concurrently, including several instances of the same callback |

A common deadlock: calling a service synchronously from inside a callback that belongs to the same mutually exclusive group, so the response callback cannot run. Use separate callback groups or asynchronous calls.

**Example**

Two callback groups in `rclpy` so a slow service client call does not block a timer:

```python
import rclpy
from rclpy.node import Node
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from std_srvs.srv import Trigger


class Worker(Node):
    def __init__(self):
        super().__init__("worker")
        timer_group = MutuallyExclusiveCallbackGroup()
        client_group = MutuallyExclusiveCallbackGroup()
        self.client = self.create_client(Trigger, "do_work", callback_group=client_group)
        self.timer = self.create_timer(0.5, self.on_timer, callback_group=timer_group)

    def on_timer(self):
        self.get_logger().info("timer tick")
        if self.client.service_is_ready():
            future = self.client.call_async(Trigger.Request())   # non-blocking
            future.add_done_callback(self.on_done)

    def on_done(self, future):
        self.get_logger().info(f"service replied: {future.result().success}")


def main():
    rclpy.init()
    node = Worker()
    executor = MultiThreadedExecutor(num_threads=2)
    executor.add_node(node)
    executor.spin()


if __name__ == "__main__":
    main()
```

#### Composition and Intra-Process Communication

Nodes can be compiled as **components** (shared libraries) and loaded into a single process by a **component container**. When publisher and subscriber live in the same process, **intra-process communication** can pass messages by pointer, avoiding serialization and copies. Constraints: the feature is implemented in the C++ client library, it has QoS limitations, and zero-copy behavior depends on using `std::unique_ptr` message publishing [Unverified for specific version details].

| Deployment | Isolation | Overhead |
| --- | --- | --- |
| Separate processes | Strong (fault isolation) | Serialization and IPC per message |
| Composed in one process | Weak (one crash takes all) | Minimal, pointer passing possible |

Composition trades fault isolation for performance. Decide per subsystem.

---

### Lifecycle (Managed) Nodes

A **lifecycle node** follows a defined state machine so that startup, activation, and shutdown are deterministic and externally controllable.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
    Finalized --> [*]
```

| State | Typical behavior |
| --- | --- |
| **Unconfigured** | Node exists, no resources allocated |
| **Inactive** | Configured (parameters read, resources created), not processing data or publishing |
| **Active** | Fully operating |
| **Finalized** | Terminal state, ready for destruction |

Transitions invoke callbacks (`on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, `on_shutdown`) that return `SUCCESS`, `FAILURE`, or `ERROR`. A manager can bring a system up in a controlled order and take it down cleanly, which matters for hardware drivers and safety-relevant sequences. Nav2 uses lifecycle nodes for this.

```bash
ros2 lifecycle list /my_node
ros2 lifecycle get /my_node
ros2 lifecycle set /my_node configure
ros2 lifecycle set /my_node activate
```

---

### Interfaces and Code Generation

Interface files are language-neutral definitions that `rosidl` converts into language-specific code and type support.

```text
# my_interfaces/msg/WheelState.msg
builtin_interfaces/Time stamp
string name
float64 velocity        # rad/s
float64 effort          # N*m
```

```text
# my_interfaces/srv/SetMode.srv
string mode
---
bool success
string message
```

```text
# my_interfaces/action/Navigate.action
geometry_msgs/PoseStamped target
---
bool reached
float32 final_error
---
float32 distance_remaining
```

| Concept | Notes |
| --- | --- |
| Field types | Primitives, strings, arrays, bounded arrays, sequences, nested messages |
| Constants and defaults | Supported in `.msg` definitions |
| Generated artifacts | C, C++, Python types, plus type support for each RMW |
| Naming | Message types are referred to as `package/msg/Name`, for example `std_msgs/msg/String` |
| Message headers | `std_msgs/Header` (timestamp and `frame_id`) is used by convention for stamped data |

Prefer small, fixed-size messages on real-time paths, since variable-size fields (unbounded strings, sequences) imply dynamic memory allocation during message construction.

---

### Parameters

Each node owns its parameters. They are declared, typed, and can change at runtime through services, with optional validation callbacks.

```python
import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import SetParametersResult


class Tunable(Node):
    def __init__(self):
        super().__init__("tunable")
        self.declare_parameter("max_speed", 1.0)      # type inferred: double
        self.declare_parameter("frame_id", "base_link")
        self.add_on_set_parameters_callback(self.validate)

    def validate(self, params):
        for p in params:
            if p.name == "max_speed" and not (0.0 < p.value <= 3.0):
                return SetParametersResult(successful=False,
                                           reason="max_speed must be in (0, 3]")
        return SetParametersResult(successful=True)


def main():
    rclpy.init()
    rclpy.spin(Tunable())


if __name__ == "__main__":
    main()
```

```bash
ros2 param list /tunable
ros2 param get /tunable max_speed
ros2 param set /tunable max_speed 2.0
ros2 param dump /tunable > tunable.yaml
```

A YAML file can supply parameters at launch. Parameters must be **declared** in current distributions (unless the node allows undeclared parameters), which prevents typos from silently creating new values.

---

### Time and Clocks

| Clock type | Behavior | Use |
| --- | --- | --- |
| **System time** | Wall-clock time from the OS | Timestamping, correlating with real-world time |
| **Steady time** | Monotonic, unaffected by clock adjustments | Timeouts and durations |
| **ROS time** | Equals system time by default, or follows `/clock` when `use_sim_time` is true | Simulation, bag replay |

Setting the `use_sim_time` parameter to `true` makes a node follow the `/clock` topic, which lets simulation and recorded-data replay run faster or slower than real time while timers and transform lookups stay consistent. Nodes in one system must agree on this setting, otherwise timestamps diverge and transform lookups fail.

---

### Transform Library (tf2) in Context

`tf2` tracks coordinate frames over time as a tree and answers queries such as "where was frame A relative to frame B at time t." Transforms are published on `/tf` (dynamic) and `/tf_static` (unchanging). Because the transform tree is shared data distributed over topics, tf2 is a typical consumer of correct clock handling and QoS settings (the static topic uses transient-local durability so late joiners receive it).

---

### Launch System

The launch system starts and supervises groups of nodes, sets parameters and remappings, and can respond to events.

```python
# launch/robot.launch.py
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument("robot_ns", default_value="robot1"),
        Node(
            package="demo_nodes_cpp",
            executable="talker",
            namespace=LaunchConfiguration("robot_ns"),
            parameters=[{"use_sim_time": False}],
            remappings=[("chatter", "status")],
            output="screen",
        ),
    ])
```

```bash
ros2 launch my_pkg robot.launch.py robot_ns:=robot2
```

Launch files can be written in Python, XML, or YAML. Python offers the most flexibility (conditions, event handlers, composition of other launch files).

---

### Build System and Packaging

| Tool | Role |
| --- | --- |
| **colcon** | Meta-build tool that builds many packages in dependency order |
| **ament** | The build and package infrastructure family (`ament_cmake`, `ament_python`) |
| **CMake** | Build system for C++ packages |
| **`package.xml`** | Package manifest: name, version, dependencies, maintainers, license |
| **rosdep** | Resolves and installs system dependencies declared in `package.xml` |
| **Overlay / underlay workspaces** | Workspace layering: your packages (overlay) on top of an installed distribution (underlay) |

```bash
source /opt/ros/<distro>/setup.bash
mkdir -p ~/ws/src && cd ~/ws
rosdep install --from-paths src --ignore-src -r -y
colcon build --symlink-install
source install/setup.bash
```

`--symlink-install` lets edits to Python files and resources take effect without rebuilding.

---

### Security (SROS 2)

SROS 2 applies the DDS-Security specification to ROS 2 graphs.

| Capability | Mechanism |
| --- | --- |
| **Authentication** | Each participant presents a certificate signed by a trusted certificate authority |
| **Access control** | Signed permissions files define which topics, services, and actions each identity may publish, subscribe, or call |
| **Encryption** | Data in transit can be encrypted and signed |

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot1/driver

export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENCLAVE=/robot1/driver
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

Security adds latency and CPU cost and requires key management. Support depends on the RMW implementation. Security protects the ROS graph, not the robot's physical safety function, which must remain independent.

---

### Real-Time Considerations

ROS 2 is designed to *permit* real-time systems, but the framework alone does not make a system real time. Achieving bounded latency requires work at several levels:

| Level | Practice |
| --- | --- |
| **OS** | A real-time kernel (for example `PREEMPT_RT` on Linux), CPU isolation and pinning, locked memory |
| **Process** | Real-time scheduling policy and priorities, disabled page faults (`mlockall`), pre-faulted stack |
| **Code** | No dynamic allocation, blocking I/O, or unbounded loops in the control path after initialization |
| **Middleware** | An RMW and configuration chosen and tested for bounded latency, avoiding large dynamic messages |
| **Executor** | Careful callback-group and priority design, single-threaded for determinism in the control loop |

A common architecture keeps the hard real-time control loop **outside** ROS 2 (on a microcontroller or a dedicated real-time process, often with `ros2_control`), and uses ROS 2 for the non-real-time or soft-real-time layers that send setpoints and receive state. `ros2_control` provides a hardware abstraction and controller framework whose real-time loop is decoupled from the general communication layer.

Measured latency and jitter figures depend heavily on hardware, configuration, and load, and they should be measured on the target system rather than assumed [Unverified for any specific number].

---

### micro-ROS and Constrained Devices

**micro-ROS** brings ROS 2 concepts to microcontrollers (RTOS-based devices with limited memory). It uses a lightweight DDS implementation (Micro XRCE-DDS) in which a small **client** on the microcontroller talks to an **agent** running on a larger computer, and the agent bridges it into the full ROS 2 graph.

| Aspect | Full ROS 2 node | micro-ROS client |
| --- | --- | --- |
| Target | Linux, Windows, macOS | RTOS on microcontrollers |
| Discovery | DDS/RTPS participant | Through an agent bridge |
| Transport | UDP and others | Serial, UDP, and others to the agent |
| Language | C++, Python | C (with C++ wrappers) |

---

### Architecture in Practice: A Reference System

```mermaid
flowchart LR
    subgraph Sensors[Sensor layer]
        LID[lidar_driver]
        CAM[camera_driver]
        IMU[imu_driver]
    end
    subgraph Perception[Perception and state estimation]
        LOC[localization]
        DET[object_detector]
    end
    subgraph Planning[Planning and behavior]
        NAV[navigation planner]
        BT[behavior tree]
    end
    subgraph Control[Control layer]
        CTRL[ros2_control controller manager]
        HW[hardware interface to motor drivers]
    end
    LID -->|/scan| LOC
    IMU -->|/imu| LOC
    CAM -->|/image_raw| DET
    LOC -->|/tf, /odom| NAV
    DET -->|/detections| BT
    BT -->|goal action| NAV
    NAV -->|/cmd_vel| CTRL
    CTRL --> HW
```

**Design choices visible in the diagram**

- Drivers publish sensor data as best-effort, small-depth topics (QoS sensor profile).
- Long-running operations (navigate to a pose) use **actions** with feedback and cancellation.
- Short configuration queries use **services**. Tunable values use **parameters**.
- Hardware drivers and controllers are **lifecycle nodes**, brought up in a controlled order.
- The controller manager and hardware interface own the real-time loop.

---

### Tools for Introspection and Debugging

| Command | Purpose |
| --- | --- |
| `ros2 node list` / `ros2 node info <node>` | Enumerate nodes and their endpoints |
| `ros2 topic list -t` | List topics with their types |
| `ros2 topic echo <topic>` | Print messages |
| `ros2 topic hz <topic>` / `ros2 topic bw <topic>` | Measure rate and bandwidth |
| `ros2 topic info -v <topic>` | Show publishers, subscribers, and their **QoS** (first check for connection problems) |
| `ros2 service list -t` / `ros2 service call` | Inspect and call services |
| `ros2 action list` / `ros2 action send_goal` | Inspect and send action goals |
| `ros2 param list` / `get` / `set` / `dump` | Inspect and change parameters |
| `ros2 interface show <type>` | Show an interface definition |
| `ros2 doctor` | Check the installation and network configuration |
| `ros2 bag record` / `play` | Record and replay topic data |
| `rqt_graph` | Visualize the computation graph |
| `ros2 run tf2_tools view_frames` | Produce a diagram of the transform tree |

```bash
ros2 topic info -v /scan
ros2 bag record -o run1 /scan /odom /tf /tf_static
ros2 bag play run1 --clock
```

Bag file storage formats and default plugins vary by distribution. Verify with `ros2 bag record --help`.

---

### Release Model and Distributions

- ROS 2 is released as named **distributions** tied to specific Ubuntu LTS versions, on a regular cadence.
- Some releases are **LTS** with several years of support. Others are short-lived.
- Support for Windows, macOS, and other Linux distributions is offered at defined tiers.
- Package availability, default RMW, and API details differ per distribution. Pin a distribution and test upgrades deliberately.

The specific release names, end-of-life dates, and tier definitions change over time. Consult the official REP documents and release pages for current information [Unverified here, version-dependent].

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| QoS mismatch (best-effort publisher, reliable subscriber) | Silent lack of data | `ros2 topic info -v`, match or relax the subscriber policy |
| Using reliable QoS for high-rate sensor streams over Wi-Fi | Latency spikes and stale data | Sensor QoS (best effort, small depth) |
| Relying on multicast discovery over Wi-Fi | Nodes fail to discover each other | Discovery server, static peers, or a router-based RMW |
| Nodes on different `ROS_DOMAIN_ID` values | No communication | Standardize and document domain IDs |
| Treating the domain ID as a security boundary | Unauthorized access remains possible | SROS 2 with enforced permissions |
| Blocking service calls inside a callback of the same mutually exclusive group | Deadlock | Separate callback groups, asynchronous calls |
| Shared state in a multi-threaded executor without synchronization | Data races | Mutexes, reentrant-safe design, or a single-threaded executor |
| Mixing `use_sim_time` settings across nodes | Timestamp mismatch, transform lookup failures | Set it consistently for the whole graph |
| Publishing large messages with best-effort QoS on lossy links | Whole-message loss if one fragment is lost | Compress, downsample, keep messages small |
| Hard real-time control loop inside a general-purpose node | Jitter from allocation and scheduling | Dedicated real-time process, `ros2_control`, real-time OS configuration |
| Assuming behavior is identical across RMW implementations | Surprises in QoS support and performance | Select explicitly and test on the chosen RMW |
| Not sourcing the workspace overlay | Stale or missing packages | Source the underlay, then the overlay, in that order |
| Composing everything into one process without considering isolation | One fault crashes the whole stack | Compose selectively, isolate risky components |

---

**Conclusion**

ROS 2 replaces the central-master, custom-transport design of ROS 1 with a layered architecture built on a standards-based middleware, decentralized discovery, explicit Quality of Service, lifecycle management, and optional security. The client library, `rcl`, and `rmw` layers keep application code independent of the middleware choice. The computation graph of nodes, topics, services, actions, and parameters provides the programming model, while executors, callback groups, and composition control concurrency and performance. Production systems build on these primitives with deliberate QoS selection, pinned distributions, tested discovery configuration, and, where timing matters, a real-time control path that is engineered separately from the general communication layer.

**Related Topics**

- Nodes, topics, services, and actions in depth
- QoS profile design and tuning for lossy networks
- Executors, callback groups, and real-time design patterns
- Lifecycle nodes and system bring-up orchestration
- `ros2_control` and hardware abstraction
- Launch system composition and event handling
- DDS discovery configuration: Discovery Server, static peers, Zenoh
- SROS 2 keystores, enclaves, and permissions
- Intra-process communication and zero-copy transports
- tf2 and coordinate frame management
- micro-ROS for microcontroller integration
- Testing ROS 2 systems: `launch_testing`, unit tests, and fault injection