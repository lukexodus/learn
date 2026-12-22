## Nodes, Topics, Services and Actions


### Overview

ROS 2 (Robot Operating System 2) structures robot software as a **computation graph**: a set of independently running units of computation, called **nodes**, that exchange data through named, typed communication channels. Three channel types cover most inter-node interaction:

- **Topics**: continuous, asynchronous, many-to-many publish and subscribe streams.
- **Services**: request and response calls for short operations.
- **Actions**: long-running goals with periodic feedback, a final result, and cancellation.

Choosing the right primitive for each interaction is one of the most consequential design decisions in a ROS 2 system, because it determines coupling, failure behavior, timing characteristics, and how well the system can be observed and tested.

**Key Points**

- A node is the unit of composition and naming; a process may host one or many nodes.
- Topics decouple producers from consumers in time and identity; services and actions couple a client to a specific server.
- Actions are built from services and topics: three services (send goal, cancel goal, get result) and two topics (feedback and status).
- All channels carry typed messages defined in interface files (`.msg`, `.srv`, `.action`) and are subject to Quality of Service (QoS) policies and name resolution rules.
- Default QoS values, tool output formats, and some APIs differ between ROS 2 distributions; verify details against the documentation of the distribution in use.

### Interface Definitions (Refresher)

Every message, service, and action has a language-neutral **interface definition** that the build system compiles into bindings for each supported client library (for example, `rclcpp` for C++ and `rclpy` for Python).

```text
# my_robot_interfaces/msg/RobotState.msg
std_msgs/Header header
string robot_id
float64 x_m
float64 y_m
float64 yaw_rad
float32 battery_soc            # 0.0 to 1.0

# my_robot_interfaces/srv/SetMode.srv
string mode                    # "IDLE", "MOVING", "CHARGING"
---
bool accepted
string message

# my_robot_interfaces/action/Transport.action
string pickup                  # goal
string dropoff
---
bool success                   # result
float32 duration_s
---
float32 progress               # feedback, 0.0 to 1.0
```

- A `.msg` file defines one message.
- A `.srv` file has a request section and a response section separated by `---`.
- An `.action` file has goal, result, and feedback sections, separated by two `---` lines in that order.

### Nodes

#### Definition and Responsibilities

A **node** is a named participant in the ROS 2 graph that owns communication endpoints (publishers, subscriptions, service servers and clients, action servers and clients), parameters, timers, and a logger. Nodes are the unit that tools list, introspect, remap, and configure.

| Node Property | Description |
| --- | --- |
| Name | Base name, such as `battery_monitor` |
| Namespace | Prefix that scopes names, such as `/robot1` |
| Fully qualified name | Namespace plus name, such as `/robot1/battery_monitor` |
| Parameters | Typed, runtime-configurable values owned by the node |
| Endpoints | Publishers, subscriptions, services, clients, action servers and clients |
| Timers | Periodic callbacks scheduled by an executor |
| Clock | Time source (system, steady, or ROS time with optional simulated time) |
| Logger | Named logger writing to the console and to the `/rosout` topic |

Running two nodes with the same fully qualified name is permitted by the infrastructure but discouraged: tools and parameter access become ambiguous, and a warning is typically printed. Use unique names or distinct namespaces.

#### Node Granularity

| Design Choice | Benefits | Costs |
| --- | --- | --- |
| Many small nodes | Reuse, fault isolation, independent testing and restart | More discovery and communication overhead; more processes if not composed |
| Few large nodes | Lower overhead; simpler deployment | Reduced reuse and fault isolation; harder to test pieces |
| Composition (several nodes in one process) | Efficient intra-process communication with node-level modularity | Shared fate within the process; shared executor and threads |

#### Execution: Executors and Callbacks (Refresher)

Callbacks for subscriptions, timers, services, and actions do not run on their own threads. An **executor** waits for ready events and dispatches callbacks, typically through `rclpy.spin(node)` or `rclcpp::spin(node)`.

- A single-threaded executor runs callbacks one at a time.
- A multi-threaded executor can run callbacks concurrently, subject to **callback groups**: *mutually exclusive* groups never run two callbacks at once; *reentrant* groups may.
- A callback that blocks (long computation, sleep, synchronous wait) delays every other callback served by the same executor thread.

#### Minimal Node Examples

**Example: Python node with publisher, subscription, timer, and parameter**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class Chatter(Node):
    def __init__(self):
        super().__init__("chatter")
        self.declare_parameter("prefix", "hello")
        self.pub = self.create_publisher(String, "chatter", 10)
        self.sub = self.create_subscription(String, "chatter", self.on_msg, 10)
        self.count = 0
        self.create_timer(0.5, self.tick)           # 2 Hz

    def tick(self):
        prefix = self.get_parameter("prefix").get_parameter_value().string_value
        msg = String(data=f"{prefix} {self.count}")
        self.count += 1
        self.pub.publish(msg)

    def on_msg(self, msg):
        self.get_logger().info(f"heard: {msg.data}")


def main():
    rclpy.init()
    node = Chatter()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Example: equivalent C++ node**

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;

class Chatter : public rclcpp::Node
{
public:
  Chatter() : Node("chatter"), count_(0)
  {
    declare_parameter<std::string>("prefix", "hello");
    pub_ = create_publisher<std_msgs::msg::String>("chatter", 10);
    sub_ = create_subscription<std_msgs::msg::String>(
      "chatter", 10,
      [this](const std_msgs::msg::String & msg) {
        RCLCPP_INFO(get_logger(), "heard: %s", msg.data.c_str());
      });
    timer_ = create_wall_timer(500ms, [this]() {
      std_msgs::msg::String msg;
      msg.data = get_parameter("prefix").as_string() + " " + std::to_string(count_++);
      pub_->publish(msg);
    });
  }

private:
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr pub_;
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_;
  rclcpp::TimerBase::SharedPtr timer_;
  size_t count_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<Chatter>());
  rclcpp::shutdown();
  return 0;
}
```

**Node introspection (command line)**

```bash
ros2 node list
ros2 node info /chatter
ros2 param list /chatter
ros2 param set /chatter prefix "robot ready"
```

**Output** (typical shape; formatting differs by release)



```
/chatter
/chatter
  Subscribers:
    /chatter: std_msgs/msg/String
  Publishers:
    /chatter: std_msgs/msg/String
    /parameter_events: rcl_interfaces/msg/ParameterEvent
    /rosout: rcl_interfaces/msg/Log
  Service Servers:
    /chatter/get_parameters: rcl_interfaces/srv/GetParameters
    /chatter/set_parameters: rcl_interfaces/srv/SetParameters
    ...
```

### Names, Namespaces, and Remapping

Names for topics, services, and actions are resolved relative to the node's namespace unless they are absolute.

| Name Form | Example | Resolves To (node `/ns/driver`) |
| --- | --- | --- |
| Relative | `reading` | `/ns/reading` |
| Absolute | `/lidar/raw` | `/lidar/raw` |
| Private | `~/debug` | `/ns/driver/debug` |

Names may contain alphanumeric characters, underscores, and forward slashes, and may not begin with a digit.

**Remapping** changes names at launch time without modifying code:

```bash
# Move the node into a namespace
ros2 run my_robot driver --ros-args -r __ns:=/robot1

# Rename the node
ros2 run my_robot driver --ros-args -r __node:=front_driver

# Remap a topic
ros2 run my_robot driver --ros-args -r reading:=/lidar/raw
```

Under the hood, middleware names are *mangled* with prefixes distinguishing entity kinds. In DDS-based implementations, topics typically appear with an `rt/` prefix, and services with `rq/` (request) and `rr/` (reply) prefixes. Application code and the `ros2` tools use the unmangled names.

### Topics

#### Semantics

A **topic** is a named channel carrying messages of a single type. Publishers write; subscriptions read; neither knows the other's identity.

| Property | Behavior |
| --- | --- |
| Cardinality | Many publishers and many subscribers per topic |
| Coupling | Loose; publishers do not wait for subscribers |
| Timing | Asynchronous; the publisher's `publish` call returns without waiting for delivery |
| Typing | One message type per topic; mismatched types do not connect |
| History | Governed by QoS (keep last N, keep all) |
| Late joiners | Receive earlier samples only with transient local durability |

#### Quality of Service Essentials

A QoS profile is attached to each publisher and subscription. If the *requested* QoS of a subscription cannot be satisfied by the *offered* QoS of a publisher, the two endpoints do not connect, and an incompatible-QoS event is raised.

| Policy | Common Values | Effect |
| --- | --- | --- |
| Reliability | Reliable, Best effort | Retransmit lost samples, or accept loss for lower latency |
| Durability | Volatile, Transient local | Whether late joiners receive stored samples |
| History and depth | Keep last (depth N), Keep all | How many samples are queued |
| Deadline | Duration | Expected maximum interval between samples |
| Liveliness | Automatic, Manual by topic | How endpoint liveness is asserted |

| Offered by Publisher | Requested by Subscriber | Result |
| --- | --- | --- |
| Reliable | Reliable | Connects |
| Reliable | Best effort | Connects (best-effort delivery) |
| Best effort | Reliable | Does not connect |
| Transient local | Transient local | Connects; late joiner receives stored samples |
| Transient local | Volatile | Connects (no stored samples delivered) |
| Volatile | Transient local | Does not connect |

Typical profile choices: sensor streams use best effort with a small depth (the newest sample matters most); commands and configuration use reliable; slowly changing data needed by late joiners (maps, robot descriptions) uses reliable plus transient local with depth 1.

**Example: sensor publisher and consumer with appropriate QoS (Python)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data, QoSProfile, DurabilityPolicy, ReliabilityPolicy
from sensor_msgs.msg import LaserScan, BatteryState


class SensorNode(Node):
    def __init__(self):
        super().__init__("sensor_node")
        # High-rate stream: best effort, volatile, small depth
        self.scan_pub = self.create_publisher(LaserScan, "scan", qos_profile_sensor_data)
        # Slow state needed by late joiners: reliable, transient local, depth 1
        latched = QoSProfile(depth=1,
                             reliability=ReliabilityPolicy.RELIABLE,
                             durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.batt_pub = self.create_publisher(BatteryState, "battery", latched)
```

#### Message Content Conventions

- Include a `std_msgs/Header` (timestamp and `frame_id`) in messages describing physical measurements or poses so that consumers can transform and synchronize data.
- Use SI units and standard coordinate conventions (REP 103 and REP 105 describe the ROS conventions).
- Use explicit "unknown" representations (for example, NaN for invalid floating-point values where the message documentation allows it) rather than sentinel values.
- Prefer standard message packages (`std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`) where the semantics fit, to maximize interoperability with existing tools.

#### Time Synchronization of Multiple Topics

When a computation needs data from several topics captured at nearly the same time (for example, camera and lidar), use the `message_filters` package with exact or approximate time synchronization policies rather than combining the most recent values manually.

```python
import message_filters
from sensor_msgs.msg import Image, PointCloud2

img_sub = message_filters.Subscriber(self, Image, "camera/image")
pc_sub = message_filters.Subscriber(self, PointCloud2, "lidar/points")
sync = message_filters.ApproximateTimeSynchronizer([img_sub, pc_sub], queue_size=10, slop=0.05)
sync.registerCallback(self.on_pair)
```

#### Bandwidth and Queue Arithmetic

For a topic published at rate $f$ (Hz) with serialized message size $s$ (bytes) to $n$ remote subscribers over unicast transport, bandwidth is approximately:

$$B \approx f \cdot s \cdot n$$

**Worked example**: an uncompressed 1920 by 1080 RGB image has $s = 1920 \times 1080 \times 3 = 6{,}220{,}800$ bytes. At $f = 30$ Hz to one remote subscriber, $B \approx 186.6$ MB/s, or about 1.5 Gbit/s, which saturates a gigabit link. Compressed transport, lower resolution or rate, same-host shared memory, or intra-process communication is required.

If a publisher produces at rate $f_p$ and a subscriber's callback sustains only $f_c < f_p$, a keep-last queue of depth $d$ fills in approximately:

$$t_{\text{fill}} = \frac{d}{f_p - f_c}$$

after which the oldest samples are dropped (keep last) or memory grows (keep all). Persistent overload indicates a need to reduce work per message, raise consumer throughput, or reduce publication rate.

#### Topic Command-Line Tools

```bash
ros2 topic list -t                          # topics and types
ros2 topic info /chatter --verbose          # endpoints and QoS
ros2 topic echo /chatter                    # print messages
ros2 topic hz /chatter                      # measure rate
ros2 topic bw /scan                         # measure bandwidth
ros2 topic pub --rate 1 /chatter std_msgs/msg/String "{data: 'test'}"
ros2 interface show std_msgs/msg/String
```

**Output** (typical)



```
/chatter [std_msgs/msg/String]
/parameter_events [rcl_interfaces/msg/ParameterEvent]
/rosout [rcl_interfaces/msg/Log]
average rate: 2.000
	min: 0.500s max: 0.500s std dev: 0.00012s window: 3
```

### Services

#### Semantics

A **service** is a synchronous-style request and response interaction between one client and one server: a client sends a request, the server computes, and the server returns exactly one response. Service servers are identified by name and type; multiple servers for the same service name are not supported in a meaningful way, since a request may be answered by any of them. Multiple clients per server are fine.

| Property | Behavior |
| --- | --- |
| Cardinality | Many clients, one logical server |
| Coupling | Client depends on the server being available |
| Timing | Server callback runs on an executor; client receives the response asynchronously |
| Duration | Intended to be short; long operations should use actions |
| Feedback | None |
| Cancellation | Not provided by the service mechanism |

Typical uses: querying or setting configuration, triggering a discrete operation, short computations (for example, inverse kinematics for a pose), and mode changes.

#### Standard Service Types

| Type | Purpose |
| --- | --- |
| `std_srvs/srv/Empty` | Trigger with no data |
| `std_srvs/srv/Trigger` | Trigger returning success flag and message |
| `std_srvs/srv/SetBool` | Set a boolean state, returning success and message |
| `rcl_interfaces/srv/*` | Parameter services (get, set, list, describe) |

#### Server and Client Examples

**Example: service server (Python)**

```python
import rclpy
from rclpy.node import Node
from std_srvs.srv import SetBool


class MotorService(Node):
    def __init__(self):
        super().__init__("motor_service")
        self.enabled = False
        self.srv = self.create_service(SetBool, "set_motor_enable", self.on_request)

    def on_request(self, request, response):
        self.enabled = request.data
        response.success = True
        response.message = "motor enabled" if self.enabled else "motor disabled"
        self.get_logger().info(response.message)
        return response


def main():
    rclpy.init()
    rclpy.spin(MotorService())
    rclpy.shutdown()
```

**Example: service client with timeout (Python)**

```python
import sys
import rclpy
from rclpy.node import Node
from std_srvs.srv import SetBool


class EnableClient(Node):
    def __init__(self):
        super().__init__("enable_client")
        self.cli = self.create_client(SetBool, "set_motor_enable")

    def request(self, enable: bool, wait_s: float = 5.0):
        if not self.cli.wait_for_service(timeout_sec=wait_s):
            raise RuntimeError("service not available")
        req = SetBool.Request()
        req.data = enable
        return self.cli.call_async(req)


def main():
    rclpy.init()
    node = EnableClient()
    try:
        future = node.request(True)
        rclpy.spin_until_future_complete(node, future, timeout_sec=5.0)
        if future.done():
            res = future.result()
            node.get_logger().info(f"success={res.success} message='{res.message}'")
        else:
            node.get_logger().error("request timed out")
            future.cancel()
    except RuntimeError as exc:
        node.get_logger().error(str(exc))
        sys.exit(1)
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

**Example: service server (C++)**

```cpp
#include "rclcpp/rclcpp.hpp"
#include "std_srvs/srv/set_bool.hpp"

class MotorService : public rclcpp::Node
{
public:
  MotorService() : Node("motor_service")
  {
    srv_ = create_service<std_srvs::srv::SetBool>(
      "set_motor_enable",
      [this](const std::shared_ptr<std_srvs::srv::SetBool::Request> req,
             std::shared_ptr<std_srvs::srv::SetBool::Response> res) {
        enabled_ = req->data;
        res->success = true;
        res->message = enabled_ ? "motor enabled" : "motor disabled";
      });
  }

private:
  bool enabled_{false};
  rclcpp::Service<std_srvs::srv::SetBool>::SharedPtr srv_;
};
```

**Command-line**

```bash
ros2 service list -t
ros2 service type /set_motor_enable
ros2 service call /set_motor_enable std_srvs/srv/SetBool "{data: true}"
```

**Output** (typical)



```
requester: making request: std_srvs.srv.SetBool_Request(data=True)

response:
std_srvs.srv.SetBool_Response(success=True, message='motor enabled')
```

#### Service Design Rules

- **Keep handlers short**: a long-running handler blocks the executor thread (and, in a mutually exclusive callback group, blocks other callbacks of that group).
- **Never wait synchronously for a response inside a callback that shares the response's executor thread**: with a single-threaded executor, or a mutually exclusive callback group containing both the calling callback and the client, the response callback can never run and the node deadlocks. Use asynchronous calls with completion callbacks, or place the client in a separate callback group served by a multi-threaded executor.
- **Always use timeouts** when waiting for availability or responses; handle absence of the server as a normal condition.
- **Design for retry**: a client that times out cannot tell whether the server processed the request. Make operations idempotent, or include request identifiers so the server can detect duplicates.
- **Do not poll services at high rate** for state; publish state on a topic instead.
- **Use meaningful failure signaling**: return success flags and diagnostic messages in the response, rather than relying only on logs.

Round-trip time is approximately:

$$t_{\text{RTT}} = t_{\text{req}} + t_{\text{queue}} + t_{\text{proc}} + t_{\text{resp}}$$

where $t_{\text{queue}}$ is the delay before the server's executor picks up the request. A client timeout should exceed a high percentile of observed round-trip times plus margin, to avoid false failures under load.

### Actions

#### Semantics

An **action** supports long-running, preemptible tasks such as navigation, manipulation, or trajectory execution. A client sends a **goal**; the server accepts or rejects it, executes it while publishing periodic **feedback**, and eventually returns a **result**. The client may request **cancellation** at any time.

| Element | Mechanism | Purpose |
| --- | --- | --- |
| Send goal | Service (`<action>/_action/send_goal`) | Submit a goal; receive accept or reject plus goal ID |
| Cancel goal | Service (`<action>/_action/cancel_goal`) | Request cancellation of one or more goals |
| Get result | Service (`<action>/_action/get_result`) | Retrieve the final result and status |
| Feedback | Topic (`<action>/_action/feedback`) | Periodic progress updates |
| Status | Topic (`<action>/_action/status`) | Goal state updates (typically reliable and transient local) |

An action server may handle multiple goals concurrently or may preempt earlier goals depending on its implementation policy.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Topic, Service, and Action Communication Patterns (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Topic, Service, and Action Communication Patterns (svg_diagram)</text>
<rect x="30" y="45" width="720" height="95" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="60" y="68" font-weight="bold">Topic (publish and subscribe)</text>
<rect x="60" y="80" width="130" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="125" y="105" text-anchor="middle">Publisher node</text>
<rect x="330" y="80" width="120" height="40" fill="#ffffff" stroke="#2b6cb0" />
<text x="390" y="105" text-anchor="middle">/topic</text>
<rect x="590" y="75" width="130" height="25" fill="#ffffff" stroke="#2b6cb0" />
<text x="655" y="92" text-anchor="middle">Subscriber 1</text>
<rect x="590" y="105" width="130" height="25" fill="#ffffff" stroke="#2b6cb0" />
<text x="655" y="122" text-anchor="middle">Subscriber 2</text>
<line x1="190" y1="100" x2="330" y2="100" stroke="#2b6cb0" stroke-width="2" />
<line x1="450" y1="100" x2="590" y2="88" stroke="#2b6cb0" stroke-width="2" />
<line x1="450" y1="100" x2="590" y2="118" stroke="#2b6cb0" stroke-width="2" />
<rect x="30" y="155" width="720" height="95" fill="#eaf7ec" stroke="#2f855a" />
<text x="60" y="178" font-weight="bold">Service (request and response)</text>
<rect x="60" y="190" width="130" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="125" y="215" text-anchor="middle">Client node</text>
<rect x="330" y="190" width="120" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="390" y="215" text-anchor="middle">/service</text>
<rect x="590" y="190" width="130" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="655" y="215" text-anchor="middle">Server node</text>
<line x1="190" y1="200" x2="330" y2="200" stroke="#2f855a" stroke-width="2" />
<text x="260" y="194" text-anchor="middle" fill="#2f855a">request</text>
<line x1="330" y1="220" x2="190" y2="220" stroke="#2f855a" stroke-width="2" stroke-dasharray="5 3" />
<text x="260" y="238" text-anchor="middle" fill="#2f855a">response</text>
<line x1="450" y1="210" x2="590" y2="210" stroke="#2f855a" stroke-width="2" />
<rect x="30" y="265" width="720" height="185" fill="#fff6e5" stroke="#c05621" />
<text x="60" y="288" font-weight="bold">Action (goal, feedback, result, cancel)</text>
<rect x="60" y="305" width="130" height="125" fill="#ffffff" stroke="#c05621" />
<text x="125" y="330" text-anchor="middle">Action client</text>
<rect x="590" y="305" width="130" height="125" fill="#ffffff" stroke="#c05621" />
<text x="655" y="330" text-anchor="middle">Action server</text>
<line x1="190" y1="320" x2="590" y2="320" stroke="#c05621" stroke-width="2" />
<text x="390" y="314" text-anchor="middle" fill="#c05621">send_goal (service)</text>
<line x1="190" y1="345" x2="590" y2="345" stroke="#c05621" stroke-width="2" />
<text x="390" y="339" text-anchor="middle" fill="#c05621">cancel_goal (service)</text>
<line x1="190" y1="370" x2="590" y2="370" stroke="#c05621" stroke-width="2" />
<text x="390" y="364" text-anchor="middle" fill="#c05621">get_result (service)</text>
<line x1="590" y1="395" x2="190" y2="395" stroke="#c05621" stroke-width="2" stroke-dasharray="5 3" />
<text x="390" y="389" text-anchor="middle" fill="#c05621">feedback (topic)</text>
<line x1="590" y1="420" x2="190" y2="420" stroke="#c05621" stroke-width="2" stroke-dasharray="5 3" />
<text x="390" y="414" text-anchor="middle" fill="#c05621">status (topic)</text>
</svg>

#### Goal State Machine

```mermaid
stateDiagram-v2
    [*] --> ACCEPTED: goal accepted
    ACCEPTED --> EXECUTING: server begins execution
    ACCEPTED --> CANCELING: cancel requested
    EXECUTING --> CANCELING: cancel requested
    EXECUTING --> SUCCEEDED: goal completed
    EXECUTING --> ABORTED: server fails the goal
    CANCELING --> CANCELED: cancel completed
    CANCELING --> SUCCEEDED: finished before cancel took effect
    CANCELING --> ABORTED: failed while canceling
    SUCCEEDED --> [*]
    CANCELED --> [*]
    ABORTED --> [*]
```

Rejected goals never enter the state machine; the client learns of rejection in the response to the send-goal call.

#### Interaction Sequence

```mermaid
sequenceDiagram
    participant C as Action Client
    participant S as Action Server
    C->>S: send_goal(goal)
    S->>S: goal_callback decides accept or reject
    S-->>C: accepted (goal ID)
    C->>S: get_result(goal ID) (asynchronous wait)
    loop while executing
        S-->>C: feedback(progress)
    end
    opt client cancels
        C->>S: cancel_goal(goal ID)
        S-->>C: cancel response
    end
    S-->>C: result(status, result data)
```

#### Action Server and Client Examples

**Example: action server (Python)**

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.callback_groups import ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from my_robot_interfaces.action import Transport


class TransportServer(Node):
    def __init__(self):
        super().__init__("transport_server")
        self._server = ActionServer(
            self, Transport, "transport",
            execute_callback=self.execute,
            goal_callback=self.on_goal,
            cancel_callback=self.on_cancel,
            callback_group=ReentrantCallbackGroup(),
        )

    def on_goal(self, goal_request):
        if not goal_request.pickup or not goal_request.dropoff:
            self.get_logger().warn("rejecting goal: missing location")
            return GoalResponse.REJECT
        return GoalResponse.ACCEPT

    def on_cancel(self, goal_handle):
        self.get_logger().info("cancel requested")
        return CancelResponse.ACCEPT

    def execute(self, goal_handle):
        start = time.monotonic()
        feedback = Transport.Feedback()
        steps = 10
        for i in range(steps + 1):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return Transport.Result(success=False, duration_s=time.monotonic() - start)
            feedback.progress = i / steps
            goal_handle.publish_feedback(feedback)
            time.sleep(0.5)                       # stands in for real work
        goal_handle.succeed()
        return Transport.Result(success=True, duration_s=time.monotonic() - start)


def main():
    rclpy.init()
    executor = MultiThreadedExecutor()
    executor.add_node(TransportServer())
    executor.spin()
```

**Example: action client (Python)**

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from my_robot_interfaces.action import Transport


class TransportClient(Node):
    def __init__(self):
        super().__init__("transport_client")
        self._client = ActionClient(self, Transport, "transport")

    def send(self, pickup, dropoff):
        if not self._client.wait_for_server(timeout_sec=5.0):
            self.get_logger().error("action server not available")
            rclpy.shutdown()
            return
        goal = Transport.Goal(pickup=pickup, dropoff=dropoff)
        send_future = self._client.send_goal_async(goal, feedback_callback=self.on_feedback)
        send_future.add_done_callback(self.on_goal_response)

    def on_goal_response(self, future):
        handle = future.result()
        if not handle.accepted:
            self.get_logger().warn("goal rejected")
            rclpy.shutdown()
            return
        self._goal_handle = handle
        handle.get_result_async().add_done_callback(self.on_result)

    def on_feedback(self, feedback_msg):
        self.get_logger().info(f"progress: {feedback_msg.feedback.progress:.0%}")

    def on_result(self, future):
        wrapped = future.result()
        self.get_logger().info(
            f"status={wrapped.status} success={wrapped.result.success} "
            f"duration={wrapped.result.duration_s:.1f}s")
        rclpy.shutdown()


def main():
    rclpy.init()
    node = TransportClient()
    node.send("dock_a", "line_3")
    rclpy.spin(node)
```

To cancel, the client calls `self._goal_handle.cancel_goal_async()` and handles the result with status `CANCELED`.

**Command-line**

```bash
ros2 action list -t
ros2 action info /transport
ros2 action send_goal /transport my_robot_interfaces/action/Transport \
  "{pickup: dock_a, dropoff: line_3}" --feedback
```

**Output** (typical shape)



```
/transport [my_robot_interfaces/action/Transport]
Action: /transport
Action clients: 0
Action servers: 1
    /transport_server

Waiting for an action server to become available...
Sending goal:
     pickup: dock_a
     dropoff: line_3

Goal accepted with ID: 7c3f0a9d5b3e4a2e8f1c0d6a4b2e9c11

Feedback:
    progress: 0.0
Feedback:
    progress: 0.1
...
Result:
    success: true
    duration_s: 5.0

Goal finished with status: SUCCEEDED
```

#### Action Design Rules

- **Validate in the goal callback** and reject early with a clear reason (log, and use result fields in the `.action` definition for richer error codes when needed).
- **Check cancellation regularly** inside the execute loop, and leave hardware in a safe state when canceling.
- **Return a meaningful result for every terminal state**: define result fields that describe outcomes (success flag, error code, measured values) so clients can act on failures.
- **Choose a concurrency policy explicitly**: accept multiple concurrent goals, queue them, or preempt the current goal. Document it for client authors.
- **Use a multi-threaded executor and a reentrant callback group** (or a dedicated thread) for server execution that blocks or sleeps, so that goal, cancel, and result requests continue to be served.
- **Publish feedback at a bounded rate**; feedback is for progress display and supervision, not for high-rate control data.
- **Keep safety functions out of the action path**: an action's cancel request is a software request, not an emergency stop.

### Choosing Among Topics, Services, and Actions

| Criterion | Topic | Service | Action |
| --- | --- | --- | --- |
| Interaction style | Continuous stream or event notification | Single request, single response | Long-running goal with progress |
| Typical duration | Not applicable | Milliseconds to about a second | Seconds to minutes or longer |
| Feedback | Continuous data by nature | None | Periodic feedback |
| Cancellation | Not applicable | Not available | Built in |
| Number of consumers | Many | One server, many clients | One server, many clients |
| Delivery confirmation | None at application level | Response is the confirmation | Accept or reject plus final result |
| Late-joiner data | Via transient local durability | Not applicable | Status via transient local topic |
| Failure visibility | Silent unless monitored (deadline, liveliness) | Timeout or failure response | Aborted or canceled status |
| Typical examples | Sensor data, robot state, velocity commands, diagnostics | Set mode, reset odometry, compute inverse kinematics | Navigate to pose, pick object, execute trajectory |

```mermaid
flowchart TD
    A[New interaction between nodes] --> B{Continuous data or event stream?}
    B -- yes --> C[Topic: choose QoS by data semantics]
    B -- no --> D{Short operation, quick answer?}
    D -- yes --> E{Needs a response to the caller?}
    E -- yes --> F[Service: add timeout and idempotency]
    E -- no --> G[Topic event or command message]
    D -- no --> H{Needs progress, preemption, or a result later?}
    H -- yes --> I[Action: define goal, feedback, result, cancel policy]
    H -- no --> J[Reconsider: split operation or use a topic with state machine]
```

**Common patterns**

| Need | Typical Design |
| --- | --- |
| Command with state feedback | Command on a topic; state published on another topic; supervisor monitors consistency |
| Mode switch | Service for the request; state topic for the resulting mode |
| Navigation task | Action with pose goal, distance-remaining feedback, outcome result |
| Periodic health reporting | Topic with diagnostics messages and a heartbeat |
| Configuration at startup | Parameters, or a reliable transient-local topic for shared data |
| Event notification | Topic with a stamped event message |

### Observability and Testing

| Tool | Use |
| --- | --- |
| `ros2 node`, `topic`, `service`, `action`, `param` | Introspect the graph and interact manually |
| `ros2 topic hz`, `bw`, `delay` | Measure rate, bandwidth, and latency using message timestamps |
| `rqt_graph` | Visualize nodes and connections |
| `ros2 bag record` and `play` | Capture and replay topic data for debugging and regression |
| `launch_testing` with `pytest` | Integration tests that launch nodes and assert on messages, services, and actions |
| `/rosout` and logging | Centralized log collection |
| Diagnostics (`diagnostic_updater`) | Structured health reporting |

**Example: integration test sketch using a service**

```python
import unittest
import launch
import launch_ros.actions
import launch_testing.actions
import pytest
import rclpy
from std_srvs.srv import SetBool


@pytest.mark.launch_test
def generate_test_description():
    return launch.LaunchDescription([
        launch_ros.actions.Node(package="my_robot", executable="motor_service"),
        launch_testing.actions.ReadyToTest(),
    ])


class TestMotorService(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()
        cls.node = rclpy.create_node("test_client")

    @classmethod
    def tearDownClass(cls):
        cls.node.destroy_node()
        rclpy.shutdown()

    def test_enable_returns_success(self):
        client = self.node.create_client(SetBool, "set_motor_enable")
        self.assertTrue(client.wait_for_service(timeout_sec=5.0))
        future = client.call_async(SetBool.Request(data=True))
        rclpy.spin_until_future_complete(self.node, future, timeout_sec=5.0)
        self.assertTrue(future.result().success)
```

### Performance and Scalability Considerations

- **Message size and copies**: serialization and copying dominate latency for large messages. Use intra-process communication (nodes composed in one process), loaned messages, or shared-memory transports where supported by the middleware, and compress images and point clouds for network transport.
- **Rates**: publish only as fast as consumers need; use best effort for high-rate data and reliable for low-rate critical data.
- **Queue depth**: small depths for freshest-data semantics; larger depths only when bursts must be absorbed.
- **Discovery overhead**: the number of endpoint pairs grows with node count; constrain discovery scope (domain IDs, discovery range settings, static peers, or discovery server) in large deployments.
- **Executor design**: keep callbacks short, separate heavy computation from message handling, and use callback groups deliberately.
- **Service and action load**: avoid high-rate service polling; actions add status and feedback traffic per active goal, so bound feedback rates.

Performance and determinism characteristics depend on the middleware implementation, transport configuration, and hardware; measure on the target system. [Unverified]

### Failure Modes and Mitigations

| Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Incompatible QoS between publisher and subscriber | Endpoints never connect; no data | Inspect with `ros2 topic info --verbose`; align profiles; handle QoS events |
| Message type mismatch | Topic names match but no connection | Verify types with `ros2 topic list -t` |
| Wrong name resolution (namespace, remap) | Nodes talk to different topics than intended | Print resolved names; use absolute names for shared infrastructure |
| Blocking callback | Delayed timers, dropped messages | Offload work; use multi-threaded executor and callback groups |
| Service call deadlock | Node freezes waiting for response | Separate callback groups; asynchronous calls; timeouts |
| Missing server at startup | Client calls fail | `wait_for_service` or `wait_for_server` with timeout and retry policy |
| Lost or duplicated requests after timeout | Inconsistent state | Idempotent operations or request IDs |
| Action server ignores cancel | Goal cannot be stopped | Poll cancel flag; define bounded cancel latency; keep hardware safety separate |
| Action goal leak | Goals remain executing after client death | Server-side timeouts and supervision; monitor goal status |
| Publisher overrun | Subscriber queue overflows and drops data | Rate limiting, depth tuning, faster consumers |
| Stale data after publisher failure | Consumers act on old values | Deadline and liveliness QoS; timestamp checks in consumers |
| Multiple publishers on one command topic | Conflicting commands | Use a command multiplexer node with explicit priority |

### Metrics and Evaluation

| Dimension | Metric |
| --- | --- |
| Topic health | Publication rate, jitter, drop count, bandwidth |
| Latency | Message age at the consumer (receive time minus header stamp), service round-trip time, goal-accept latency |
| Service reliability | Success rate, timeout rate, response-time percentiles |
| Action quality | Goal success, abort, and cancel ratios; time to completion; cancel response time |
| Executor load | Callback duration distribution, queue depth over time |
| Graph stability | Node restarts, discovery time, count of unconnected endpoints |
| Resource use | CPU, memory, and thread count per node or container |

### Conclusion

Nodes, topics, services, and actions form the communication vocabulary of ROS 2. Nodes provide naming, configuration, and execution structure; topics carry continuous or event-driven data with QoS-governed delivery; services provide short, answered requests; actions manage long-running, observable, cancelable tasks by combining services and topics into a goal state machine. Sound designs match each interaction to the primitive whose semantics fit, set QoS and timeouts deliberately, keep callbacks short and concurrency explicit, design for retries and failures, and verify behavior with the introspection and testing tools provided by the ecosystem.

**Related Topics**

- Quality of Service Policies and Compatibility Debugging
- Executors, Callback Groups, and Concurrency Patterns
- Parameters, Launch Files, and Configuration Management
- Custom Interface Design and Message Evolution
- Composition and Intra-Process Communication
- Lifecycle Nodes and Managed Startup
- Time, Clocks, and Message Synchronization
- Transform Management with tf2
- Recording and Replay with rosbag2
- Command Multiplexing and Safety Supervision Patterns