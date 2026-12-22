## ROS 2 Design Goals and Architecture


### Overview

**ROS 2** (Robot Operating System 2) is an open-source robotics middleware framework and ecosystem: a set of libraries, tools, conventions, and communication infrastructure for building distributed robot software. Despite its name it is not an operating system; it runs on top of Linux, Windows, and macOS (and on real-time operating systems or microcontrollers through related projects) and provides a **computation graph** of cooperating processes (*nodes*) that exchange data through typed, quality-of-service-controlled channels.

ROS 2 was designed as a re-architecture of the original ROS (ROS 1) to meet requirements that emerged as robots moved from research prototypes toward products: multi-robot systems, real-time control paths, unreliable wireless networks, embedded targets, security, and long-term maintainability. Its central architectural decision is a layered design in which the communication layer is accessed through an abstract middleware interface, historically implemented on top of the **Data Distribution Service (DDS)** standard.

**Key Points**

- ROS 2 removes the central master of ROS 1; nodes discover each other through a distributed discovery protocol.
- Communication is typed (interface definitions compiled to language bindings) and governed by explicit **QoS policies**.
- A layered stack (client library, `rcl`, `rmw`, middleware implementation) separates language-specific APIs from the transport and allows middleware to be exchanged.
- Execution control (executors, callback groups, composition, intra-process communication, lifecycle nodes) supports deterministic and resource-efficient designs.
- Distribution names, default middleware, tier levels, and tool behaviors change between releases; verify details against the documentation of the distribution in use.

### Design Goals

The ROS 2 design articles and community requirements documents motivate the following goals.

| Goal | Rationale | Architectural Response |
| --- | --- | --- |
| Multi-robot systems | ROS 1 relied on one master, a single point of failure and a poor fit for fleets | Decentralized discovery; domains and namespaces |
| Real-time capable | Control loops require bounded latency and jitter | Executor control, real-time-safe middleware paths, intra-process communication, loaned messages |
| Non-ideal networks | Wi-Fi and cellular links lose and reorder packets | QoS (reliability, durability, deadline, liveliness); UDP-based transports |
| Production readiness | Commercial products need reliability, security, and support | Security framework (SROS2), lifecycle management, quality levels, long-term-support distributions |
| Small embedded targets | Microcontrollers cannot run a full desktop stack | `rcl` in C, micro-ROS with a resource-constrained middleware client |
| Cross-platform | Industrial users run Windows; developers use macOS and Linux | Platform support tiers; portable build tooling |
| Multiple middleware options | No single transport fits all deployments | `rmw` abstraction with several implementations |
| Prescribed patterns | Ad hoc node behavior hinders integration | Managed (lifecycle) nodes, actions, parameter conventions, interface standards |
| Evolvable interfaces and tooling | Large ecosystems need stable APIs and clear policies | Enhancement proposals (REPs), release policy, deprecation cycle |

#### ROS 1 vs ROS 2

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Discovery | Central master | Distributed (DDS discovery, or router-based in some middleware) |
| Transport | Custom TCPROS and UDPROS | DDS-RTPS over UDP (and shared memory where supported), or other middleware |
| QoS | Limited (queue size, TCP or UDP) | Rich, per-endpoint QoS policies |
| Real-time | Not a design goal | Supported design target with caveats |
| Security | None built in | DDS-Security via SROS2 |
| Lifecycle | None standardized | Managed node state machine |
| Multi-robot | Awkward (multimaster workarounds) | Native through domains, namespaces, and discovery configuration |
| Platforms | Primarily Linux | Linux, Windows, macOS, RTOS targets via micro-ROS |
| Build system | catkin | ament with colcon |
| Language support | C++, Python (plus others) | C++ and Python as first-class; C, others via `rcl` |
| Composition | Nodelets | Components with intra-process communication |

### Layered Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 560" width="780" height="560" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>ROS 2 Layered Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">ROS 2 Layered Architecture (svg_diagram)</text>
<rect x="40" y="45" width="700" height="75" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Application Layer</text>
<text x="390" y="92" text-anchor="middle">User nodes | Navigation | Manipulation | Perception | ros2_control</text>
<text x="390" y="110" text-anchor="middle">Launch files | Parameters | Lifecycle management</text>
<rect x="40" y="135" width="700" height="75" fill="#eaf7ec" stroke="#2f855a" />
<text x="390" y="158" text-anchor="middle" font-weight="bold">Client Libraries</text>
<text x="390" y="182" text-anchor="middle">rclcpp (C++) | rclpy (Python) | rclc (C, micro-ROS) | other language bindings</text>
<text x="390" y="200" text-anchor="middle">Executors | Callback groups | Timers | Components</text>
<rect x="40" y="225" width="700" height="60" fill="#fff6e5" stroke="#c05621" />
<text x="390" y="248" text-anchor="middle" font-weight="bold">rcl (ROS Client Library, C API)</text>
<text x="390" y="268" text-anchor="middle">Nodes, publishers, subscriptions, services, actions, timers, wait sets, graph</text>
<rect x="40" y="300" width="700" height="60" fill="#fdecec" stroke="#c53030" />
<text x="390" y="323" text-anchor="middle" font-weight="bold">rmw (ROS Middleware Interface)</text>
<text x="390" y="343" text-anchor="middle">Abstract middleware API | rosidl type support | QoS mapping</text>
<rect x="40" y="375" width="700" height="75" fill="#f3f0fa" stroke="#6b46c1" />
<text x="390" y="398" text-anchor="middle" font-weight="bold">RMW Implementations</text>
<text x="390" y="422" text-anchor="middle">Fast DDS | Cyclone DDS | Connext DDS | Zenoh | others</text>
<text x="390" y="440" text-anchor="middle">Discovery | Serialization (CDR) | Transport | Security</text>
<rect x="40" y="465" width="700" height="75" fill="#f5f5f5" stroke="#555555" />
<text x="390" y="488" text-anchor="middle" font-weight="bold">Operating System and Network</text>
<text x="390" y="512" text-anchor="middle">Linux / Windows / macOS / RTOS | UDP, TCP, shared memory</text>
<text x="390" y="530" text-anchor="middle">PREEMPT_RT kernel | NIC and network configuration</text>
</svg>

#### Layer Responsibilities

| Layer | Package Examples | Responsibility |
| --- | --- | --- |
| Application | User packages, Nav2, MoveIt 2, `ros2_control` | Robot behavior and algorithms |
| Client library | `rclcpp`, `rclpy`, `rclc` | Idiomatic language API; executors; callback dispatch |
| `rcl` | `rcl`, `rcutils`, `rcl_lifecycle`, `rcl_action` | Language-independent C implementation of core concepts (names, remapping, parameters, graph, timers) |
| `rmw` | `rmw`, `rmw_dds_common` | Interface that every middleware adapter implements |
| RMW implementation | `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`, `rmw_connextdds`, `rmw_zenoh_cpp` | Maps `rmw` calls to a concrete middleware |
| Interface generation | `rosidl_*` | Converts `.msg`, `.srv`, `.action` definitions to language bindings and type support |
| Tooling | `ros2cli`, `launch`, `rosbag2`, `ament`, `colcon` | Introspection, launching, recording, building |

The separation allows a new language to be supported by binding to `rcl`, and a new transport to be supported by implementing `rmw`, without changing application code. Selecting the middleware at runtime uses an environment variable:

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ros2 run demo_nodes_cpp talker
```

Default middleware, and which implementations hold the highest support tier, differ between distributions. Mixing different RMW implementations among machines in one system is not guaranteed to work, because QoS handling, discovery details, and type-support conventions may differ. [Unverified for specific version pairs]

### Computation Graph Concepts

| Concept | Description |
| --- | --- |
| Node | A process-level or component-level unit of computation with a name, namespace, and communication endpoints |
| Topic | Named, typed, many-to-many publish and subscribe channel |
| Service | Request and response interaction for short operations |
| Action | Long-running goal with feedback, result, and cancellation, built on topics and services |
| Parameter | Named, typed node configuration, readable and settable at runtime |
| Interface | Message (`.msg`), service (`.srv`), or action (`.action`) definition |
| Namespace and remapping | Mechanisms to relocate names without modifying code |
| Domain ID | Integer partitioning the discovery space so separate systems do not see each other |
| Lifecycle node | Node with a managed state machine for controlled startup and shutdown |
| Executor | Component that waits for events and dispatches callbacks |
| Context | The initialized ROS 2 instance within a process |

#### Communication Patterns

| Pattern | Directionality | Typical Use | Characteristics |
| --- | --- | --- | --- |
| Topic | One-to-many, many-to-many | Sensor streams, state, events | Asynchronous; QoS-governed; no delivery acknowledgement to the publisher application |
| Service | Client to server, one response | Configuration queries, triggers, short computations | Should complete quickly; blocking waits risk deadlocks if misused |
| Action | Client to server with feedback | Navigation, manipulation, trajectories | Goal state machine; cancel support; periodic feedback |
| Parameter | Client to node | Tuning and configuration | Implemented with services and an event topic |

### Interface Definitions

Interfaces are language-neutral and compiled into bindings for each client library.

**Example: custom message, service, and action definitions**

```text
# my_robot_interfaces/msg/RobotState.msg
std_msgs/Header header
string robot_id
float64 x_m
float64 y_m
float64 yaw_rad
float32 battery_soc    # 0.0 to 1.0

# my_robot_interfaces/srv/SetMode.srv
string mode            # "IDLE", "MOVING", "CHARGING"
---
bool accepted
string message

# my_robot_interfaces/action/Transport.action
string pickup
string dropoff
---
bool success
float32 duration_s
---
float32 progress       # 0.0 to 1.0
```

The generator produces an IDL representation and per-language code. A simplified view of the intermediate IDL:

```text
module my_robot_interfaces {
  module msg {
    struct RobotState {
      std_msgs::msg::Header header;
      string robot_id;
      double x_m;
      double y_m;
      double yaw_rad;
      float battery_soc;
    };
  };
};
```

Interface conventions are described in enhancement proposals (REPs); for example, REP 103 standardizes units (SI) and coordinate conventions, and REP 105 defines coordinate frames for mobile platforms. Message evolution is addressed by proposals on type description and hashing (REP 2011), whose availability depends on the distribution. [Unverified]

### The DDS Foundation and the RMW Abstraction

DDS is an Object Management Group (OMG) standard for data-centric publish and subscribe. ROS 2 uses the DDS programming model and the **DDSI-RTPS** wire protocol (where DDS-based middleware is used), mapped onto ROS concepts:

| DDS Concept | ROS 2 Concept |
| --- | --- |
| Domain | ROS domain (`ROS_DOMAIN_ID`) |
| DomainParticipant | Context or node (mapping depends on implementation and release) |
| Topic | Topic (with ROS name mangling, for example prefix `rt/` for topics) |
| DataWriter / DataReader | Publisher / Subscription |
| QoS policies | ROS 2 QoS profiles |
| Discovery (SPDP / SEDP) | Graph discovery |
| DDS-Security | SROS2 |

Non-DDS middleware can implement `rmw` as well. For example, Zenoh-based implementations use a router-and-session model for discovery and transport, which can reduce multicast dependence and discovery overhead across networks. Availability, maturity, and support tier of non-DDS implementations vary by distribution. [Unverified]

#### Discovery and Scaling

With simple (peer-to-peer) discovery, each participant exchanges endpoint information with every other participant. The number of participant pairs is:

$$P(N) = \binom{N}{2} = \frac{N(N-1)}{2}$$

so discovery traffic grows quadratically with the number of participants $N$. Large multi-robot or multi-node deployments therefore often constrain discovery (domain IDs, localhost-only or subnet-limited discovery ranges, static peers) or use a discovery server or router-based architecture.

Fan-out bandwidth for a topic published at rate $f$ (Hz) with message size $s$ (bytes) to $n$ remote subscribers over unicast transports is approximately:

$$B \approx f \cdot s \cdot n$$

where each subscriber receives a separate copy. Multicast, shared memory (same host), or intra-process communication (same process) can reduce this cost, subject to middleware and network support.

```mermaid
sequenceDiagram
    participant A as Node A (publisher)
    participant NET as Discovery and Transport
    participant B as Node B (subscriber)
    A->>NET: Announce participant and publisher endpoint (topic, type, QoS)
    B->>NET: Announce participant and subscription endpoint (topic, type, QoS)
    NET-->>A: Remote subscription discovered
    NET-->>B: Remote publisher discovered
    A->>A: Compare offered QoS with requested QoS
    B->>B: Compare requested QoS with offered QoS
    alt QoS compatible
        A->>B: Samples delivered (reliability and durability per QoS)
    else QoS incompatible
        A-->>A: Incompatible QoS event raised
        B-->>B: Incompatible QoS event raised
        Note over A,B: No data flows between the endpoints
    end
```

### Quality of Service

QoS policies are set per endpoint and negotiated between publisher and subscriber. Incompatible requests result in *no connection* (with an event), not silent degradation.

| Policy | Values | Meaning |
| --- | --- | --- |
| History | Keep last (depth N), Keep all | How many samples are retained for delivery |
| Reliability | Reliable, Best effort | Whether lost samples are retransmitted |
| Durability | Volatile, Transient local | Whether late-joining subscribers receive previously published samples |
| Deadline | Duration | Maximum expected interval between samples |
| Lifespan | Duration | Sample validity period |
| Liveliness | Automatic, Manual by topic (and lease duration) | How an endpoint proves it is alive |

#### Common Preset Profiles

| Profile | Approximate Settings | Typical Use |
| --- | --- | --- |
| Default | Reliable, volatile, keep last (depth 10) | General topics |
| Sensor data | Best effort, volatile, keep last (small depth) | High-rate sensor streams where latest data matters |
| Services | Reliable, volatile | Service requests and replies |
| Parameters | Reliable, volatile, large depth | Parameter services and events |
| Transient local latched-style | Reliable, transient local, keep last (depth 1) | Configuration or map data for late joiners |

Exact preset values can differ by release.

#### Compatibility Rules (Offered by Publisher vs Requested by Subscriber)

| Policy | Compatible | Incompatible |
| --- | --- | --- |
| Reliability | Reliable offered, reliable or best effort requested; best effort offered, best effort requested | Best effort offered, reliable requested |
| Durability | Transient local offered, transient local or volatile requested; volatile offered, volatile requested | Volatile offered, transient local requested |
| Deadline | Offered deadline less than or equal to requested deadline | Offered deadline longer than requested |
| Liveliness | Manual by topic offered, automatic or manual requested; automatic offered, automatic requested | Automatic offered, manual requested; offered lease longer than requested |

**Example: publisher and subscriber with explicit QoS (Python)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, qos_profile_sensor_data)
from std_msgs.msg import Float64


class BatteryPublisher(Node):
    def __init__(self):
        super().__init__("battery_publisher")
        qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,  # late joiners receive the last value
        )
        self.pub = self.create_publisher(Float64, "battery_soc", qos)
        self.soc = 1.0
        self.create_timer(0.5, self.tick)

    def tick(self):
        self.soc = max(0.0, self.soc - 0.001)
        self.pub.publish(Float64(data=self.soc))


class BatteryMonitor(Node):
    def __init__(self):
        super().__init__("battery_monitor")
        # Best effort and volatile is compatible with a reliable, transient-local publisher
        self.sub = self.create_subscription(
            Float64, "battery_soc", self.on_soc, qos_profile_sensor_data)

    def on_soc(self, msg):
        if msg.data < 0.2:
            self.get_logger().warn(f"Low battery: {msg.data:.2f}")


def main():
    rclpy.init()
    executor = rclpy.executors.SingleThreadedExecutor()
    executor.add_node(BatteryPublisher())
    executor.add_node(BatteryMonitor())
    try:
        executor.spin()
    finally:
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Inspecting the graph and QoS (command line)**

```bash
ros2 node list
ros2 topic list -t
ros2 topic info /battery_soc --verbose
ros2 topic hz /battery_soc
```

**Output** (typical shape; exact formatting differs by release):



```
/battery_monitor
/battery_publisher
/battery_soc [std_msgs/msg/Float64]
Type: std_msgs/msg/Float64
Publisher count: 1
  Node name: battery_publisher
  Endpoint type: PUBLISHER
  QoS profile:
    Reliability: RELIABLE
    Durability: TRANSIENT_LOCAL
    History (Depth): KEEP_LAST (1)
Subscription count: 1
  Node name: battery_monitor
  Endpoint type: SUBSCRIPTION
  QoS profile:
    Reliability: BEST_EFFORT
    Durability: VOLATILE
average rate: 2.000
```

### Execution Model

#### Executors and Callbacks

Callbacks (subscription handlers, timers, service handlers, action handlers) do not run on their own threads. An **executor** waits for ready events and dispatches callbacks.

| Executor | Behavior | Considerations |
| --- | --- | --- |
| Single-threaded | Callbacks run sequentially on the spinning thread | Simple, deterministic ordering; a long callback delays all others |
| Multi-threaded | Callbacks may run in parallel on a thread pool, subject to callback groups | Requires thread-safe state; scheduling is less predictable |
| Static single-threaded (C++) | Fixed entity set, reduced overhead | Entities cannot be added after spin starts |
| Events executor (C++, in recent releases) | Event-driven dispatch instead of wait-set polling | Lower overhead; availability and maturity release-dependent |

**Callback groups** control concurrency within a node:

- *Mutually exclusive*: callbacks in the group never run concurrently.
- *Reentrant*: callbacks in the group may run concurrently, including multiple instances of the same callback.

A classic deadlock occurs when a callback synchronously calls a service served by the same mutually exclusive group on a single-threaded executor; the response callback can never run. The remedy is placing client and server callbacks in separate callback groups under a multi-threaded executor, or using asynchronous calls.

**Example: callback groups with a multi-threaded executor (Python)**

```python
import rclpy
from rclpy.node import Node
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from std_msgs.msg import Float64
from std_srvs.srv import Trigger


class Controller(Node):
    def __init__(self):
        super().__init__("controller")
        self.sensor_group = MutuallyExclusiveCallbackGroup()   # serialized sensor handling
        self.service_group = ReentrantCallbackGroup()          # services may overlap
        self.create_subscription(Float64, "battery_soc", self.on_soc, 10,
                                 callback_group=self.sensor_group)
        self.create_service(Trigger, "emergency_stop", self.on_stop,
                            callback_group=self.service_group)

    def on_soc(self, msg):
        pass  # state update

    def on_stop(self, request, response):
        response.success = True
        response.message = "stopped"
        return response


def main():
    rclpy.init()
    executor = MultiThreadedExecutor(num_threads=4)
    executor.add_node(Controller())
    executor.spin()
```

#### Latency Reasoning

For a processing chain of $k$ callbacks across nodes, a simplified end-to-end latency model is:

$$L_{\text{e2e}} \approx \sum_{i=1}^{k} \left( C_i + I_i + T_i \right)$$

where $C_i$ is the execution time of callback $i$, $I_i$ is queueing or interference delay behind other callbacks on the same executor or thread, and $T_i$ is serialization plus transport delay. Worst-case analysis of executor scheduling requires considering the executor's callback selection policy, callback groups, and thread priorities; published response-time analyses exist for specific executor designs and release versions. [Inference]

#### Real-Time Design Considerations

ROS 2 provides building blocks for real-time systems but does not make an arbitrary node real-time by itself. Common practices:

- Run time-critical loops (for example, `ros2_control` controller managers) in dedicated threads with real-time scheduling policies on a PREEMPT_RT-patched kernel.
- Avoid dynamic memory allocation, blocking calls, and unbounded loops in the real-time path; preallocate messages and use bounded containers.
- Keep logging, parameter handling, and discovery off the real-time thread.
- Prefer fixed-size message types and loaned messages to reduce serialization and copies where the middleware supports it.
- Use intra-process communication within a process for the lowest latency.
- Measure latency and jitter on the target hardware; claims about determinism are implementation- and platform-specific. [Unverified]

### Composition and Intra-Process Communication

**Components** are nodes compiled as shared libraries and loaded into a *container* process at runtime, giving the flexibility of separate nodes with the efficiency of a single process.

| Mechanism | Description |
| --- | --- |
| Component container | A process hosting multiple nodes (`component_container`, `component_container_mt`, isolated variants) |
| Intra-process communication | Publishers and subscribers in the same process exchange messages by pointer ownership transfer, avoiding serialization |
| Loaned messages | Middleware-allocated message buffers that can be filled and published without copies |
| Shared memory transports | Same-host inter-process transport (for example, via middleware data-sharing features) for plain, fixed-size types |

Intra-process communication in C++ is enabled per node (`use_intra_process_comms`) and works best when publishers publish `std::unique_ptr` messages. QoS and subscription semantics apply, but some combinations (for example, certain durability settings) have restrictions that vary by release.

**Example: composable nodes in a launch file**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[
            ComposableNode(
                package="image_proc",
                plugin="image_proc::RectifyNode",
                name="rectify",
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
            ComposableNode(
                package="my_perception",
                plugin="my_perception::DetectorNode",
                name="detector",
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

### Lifecycle (Managed) Nodes

A **lifecycle node** exposes a standard state machine so that a supervisor can bring a system up and down in a controlled order (for example, configure all drivers, then activate them together).

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Configuring: configure
    Configuring --> Inactive: on_configure SUCCESS
    Configuring --> Unconfigured: on_configure FAILURE
    Configuring --> ErrorProcessing: on_configure ERROR
    Inactive --> Activating: activate
    Activating --> Active: on_activate SUCCESS
    Activating --> Inactive: on_activate FAILURE
    Active --> Deactivating: deactivate
    Deactivating --> Inactive: on_deactivate SUCCESS
    Inactive --> CleaningUp: cleanup
    CleaningUp --> Unconfigured: on_cleanup SUCCESS
    Unconfigured --> ShuttingDown: shutdown
    Inactive --> ShuttingDown: shutdown
    Active --> ShuttingDown: shutdown
    ShuttingDown --> Finalized: on_shutdown SUCCESS
    ErrorProcessing --> Unconfigured: on_error SUCCESS
    ErrorProcessing --> Finalized: on_error FAILURE
    Finalized --> [*]
```

| State | Typical Meaning |
| --- | --- |
| Unconfigured | Node exists; no resources allocated |
| Inactive | Configured; resources allocated; not processing or publishing |
| Active | Fully operational |
| Finalized | Terminal state before destruction |

**Example: a lifecycle node skeleton (C++)**

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "std_msgs/msg/float64.hpp"

using CallbackReturn =
  rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

class DriverNode : public rclcpp_lifecycle::LifecycleNode
{
public:
  explicit DriverNode(const rclcpp::NodeOptions & options)
  : rclcpp_lifecycle::LifecycleNode("driver", options) {}

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    pub_ = create_publisher<std_msgs::msg::Float64>("reading", 10);
    // Open device handles and allocate buffers here
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    pub_->on_activate();   // lifecycle publishers must be activated
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    pub_->on_deactivate();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    pub_.reset();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_shutdown(const rclcpp_lifecycle::State &) override
  {
    return CallbackReturn::SUCCESS;
  }

private:
  rclcpp_lifecycle::LifecyclePublisher<std_msgs::msg::Float64>::SharedPtr pub_;
};
```

```bash
ros2 lifecycle set /driver configure
ros2 lifecycle set /driver activate
ros2 lifecycle get /driver
```

**Output**



```
Transitioning successful
Transitioning successful
active [3]
```

### Parameters, Names, and Launch

#### Parameters

Parameters are typed values (bool, integer, double, string, byte arrays and arrays of these) declared by a node. Declaring them enables type checking and range constraints, and changes can be observed through the parameter-events topic.

```python
from rcl_interfaces.msg import ParameterDescriptor, FloatingPointRange

descriptor = ParameterDescriptor(
    description="Maximum linear speed in m/s",
    floating_point_range=[FloatingPointRange(from_value=0.0, to_value=2.0, step=0.0)],
)
self.declare_parameter("max_speed_mps", 1.0, descriptor)
```

#### Names, Namespaces, and Remapping

```bash
# Run two instances of the same executable as separate robots
ros2 run my_robot driver --ros-args -r __ns:=/robot1 -p max_speed_mps:=0.8
ros2 run my_robot driver --ros-args -r __ns:=/robot2 -p max_speed_mps:=1.2

# Remap a topic without changing code
ros2 run my_robot driver --ros-args -r reading:=/lidar/raw
```

#### Launch Files

```python
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_robot",
            executable="driver",
            namespace="robot1",
            name="driver",
            parameters=[{"max_speed_mps": 0.8, "use_sim_time": False}],
            remappings=[("reading", "/lidar/raw")],
            output="screen",
        ),
    ])
```

Launch files can be written in Python, XML, or YAML; the Python form allows conditional logic and composition of other launch files.

### Time

| Clock | Behavior |
| --- | --- |
| System time | Wall-clock time of the operating system |
| Steady time | Monotonic time, unaffected by clock adjustments |
| ROS time | System time by default; follows the `/clock` topic when `use_sim_time` is true |

Setting `use_sim_time` to true makes nodes follow simulated or replayed time, enabling reproducible simulation and bag replay. Timers and time-stamped transforms then depend on a consistent time source across nodes.

### Security

ROS 2 security (**SROS2**) uses DDS-Security features to provide authentication, access control, and encryption for DDS-based middleware.

| Element | Role |
| --- | --- |
| Keystore | Directory holding certificate authority material and enclave credentials |
| Enclave | A security context (typically one per process) with its own identity and permissions |
| Governance and permissions files | Signed XML documents defining domain-wide rules and per-enclave topic permissions |
| Enforcement strategy | Whether security violations are blocked (enforce) or only logged (permissive) |

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot1/driver

export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run my_robot driver --ros-args --enclave /robot1/driver
```

Security tooling, environment variables, and support differ among middleware implementations and releases; non-DDS middleware may use different mechanisms (for example, transport-level TLS and access control rules). Security configuration complements, and does not replace, network segmentation and operating system hardening. [Unverified for specific implementations]

### Build System, Packaging, and Tooling

| Tool | Purpose |
| --- | --- |
| `ament` (`ament_cmake`, `ament_python`) | Build and packaging conventions for ROS 2 packages |
| `colcon` | Multi-package build and test orchestration |
| `package.xml` | Package metadata and dependency declaration |
| `rosdep` | Resolution and installation of system dependencies |
| `ros2` CLI | Introspection and control (`node`, `topic`, `service`, `action`, `param`, `lifecycle`, `bag`, `doctor`) |
| `launch` | Process and node orchestration |
| `rosbag2` | Recording and replay of topic data (pluggable storage formats such as MCAP and SQLite) |
| `rviz2`, `rqt` | Visualization and GUI tools |
| `tf2` | Coordinate frame transform management |
| `ros2_control` | Real-time-oriented hardware abstraction and controller framework |

Workspaces are layered as *underlay* and *overlay*: a workspace sourced later overrides packages from earlier ones.

```bash
source /opt/ros/<distro>/setup.bash          # underlay
cd ~/ws && colcon build --symlink-install    # build the workspace
source install/setup.bash                    # overlay
ros2 doctor                                  # diagnose configuration issues
```

### Releases, Support, and Quality

- ROS 2 distributions are released on a regular cadence (annually, in May) with names from an alphabetical series; some are **long-term support (LTS)** releases with extended maintenance (typically five years), while others have shorter support windows. Check the current release schedule and end-of-life dates before selecting a distribution.
- **REP 2000** defines target platforms and support tiers per release; **REP 2004** defines package quality categories (quality declaration levels) covering versioning, testing, documentation, and security practices.
- Rolling is the continuously updated development distribution; it is not recommended for production.
- API and ABI stability expectations are stated per package and distribution; pin versions and test upgrades.

### Design Guidance

| Concern | Recommendation |
| --- | --- |
| Middleware selection | Evaluate candidate RMW implementations on target hardware and network; standardize one per deployment |
| QoS | Choose per topic: sensor streams best effort with small depth; commands and configuration reliable; latched-style data transient local |
| Discovery scope | Use domain IDs, discovery range controls, static peers, or a discovery server or router for larger systems |
| Node granularity | Group tightly coupled, high-bandwidth nodes into a composition container; separate processes for isolation and fault containment |
| Executors | Use a single-threaded executor by default; move to multi-threaded with explicit callback groups where concurrency is required |
| Real-time paths | Isolate in dedicated threads with real-time scheduling; avoid ROS 2 graph operations inside the loop |
| Startup order | Use lifecycle nodes and a supervising launch or orchestration layer |
| Interfaces | Use SI units, define frames, version message packages, avoid breaking changes |
| Observability | Record bags, expose diagnostics, and monitor QoS events and topic rates |
| Security | Apply SROS2 or equivalent access control; segment robot and enterprise networks |

### Failure Modes and Mitigations

| Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Incompatible QoS | Publisher and subscriber silently never connect (only an event or warning appears) | Inspect with `ros2 topic info --verbose`; handle incompatible-QoS events; align profiles |
| Callback blocking | Executor starvation; missed timers and messages | Keep callbacks short; offload heavy work to worker threads or separate nodes |
| Service call deadlock | Node hangs waiting on its own callback group | Separate callback groups; asynchronous clients; multi-threaded executor |
| Discovery storms | High network load and slow startup in large systems | Restrict discovery; use discovery server or router-based middleware |
| Multicast blocked on network | Nodes on different hosts cannot discover each other | Configure unicast peers, discovery server, or alternative middleware |
| Large messages over lossy links | Fragmentation and loss; latency spikes | Compress, reduce rates, tune transport and fragmentation parameters, use best effort for streams |
| Mismatched middleware versions | Subtle interoperability faults | Pin the same distribution and RMW implementation across hosts |
| Clock inconsistency | Transform lookups fail; replay misbehaves | Consistent `use_sim_time`; synchronized clocks (PTP or NTP) on hardware |
| Unbounded queues or deep history | Memory growth and stale data | Bounded history depth; deadline and lifespan policies |
| Security misconfiguration | Nodes fail to start or run unprotected | Test enforce mode in staging; automate keystore and permissions management |

### Metrics and Evaluation

| Dimension | Metric |
| --- | --- |
| Latency | End-to-end latency percentiles and maximum per processing chain |
| Jitter | Variation in publication period of control and sensor loops |
| Throughput | Messages per second and bandwidth per topic |
| Reliability | Message loss rate under realistic network conditions |
| Startup | Time to reach all lifecycle nodes active |
| Resource use | CPU, memory, and thread counts per process; discovery traffic volume |
| Scalability | Behavior as node and robot counts grow |
| Quality | Package quality declaration level, test coverage, and static analysis results |

### Conclusion

ROS 2 addresses the production and multi-robot limitations of its predecessor with a layered architecture: language-specific client libraries over a common C client library (`rcl`), an abstract middleware interface (`rmw`), and exchangeable middleware implementations built largely on DDS. Its design goals (decentralized discovery, explicit QoS, real-time capability, security, embedded and cross-platform support, and managed lifecycles) are realized through interface definitions compiled to typed bindings, executors and callback groups for execution control, composition and intra-process communication for efficiency, and a standard tooling ecosystem. Effective use depends on matching QoS to data semantics, controlling discovery scope, designing execution and threading deliberately, and pinning distributions and middleware across a deployment.

**Related Topics**

- ROS 2 Nodes, Topics, Services, and Actions in Practice
- DDS, RTPS, and Discovery Protocol Internals
- QoS Tuning for Wireless and Lossy Networks
- Executors, Callback Groups, and Real-Time Scheduling
- Composition, Loaned Messages, and Zero-Copy Transport
- Lifecycle Nodes and System Bring-Up Orchestration
- SROS2 Keystores, Enclaves, and Access Control Policies
- ros2_control and Hardware Abstraction
- micro-ROS for Microcontrollers
- Alternative RMW Implementations and Router-Based Middleware