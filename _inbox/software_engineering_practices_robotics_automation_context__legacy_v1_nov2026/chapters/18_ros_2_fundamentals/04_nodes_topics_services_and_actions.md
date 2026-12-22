## Nodes, Topics, Services, and Actions


### Overview

ROS 2 applications are built as a graph of independent processes (or components) that communicate through a middleware layer based on DDS (Data Distribution Service) or an alternative RMW (ROS Middleware Interface) implementation. The four core abstractions are:

- **Node**: a participant in the ROS graph that performs a focused computation.
- **Topic**: an asynchronous, many-to-many, typed publish/subscribe channel.
- **Service**: a synchronous-style (from the caller's perspective), one-to-one request/response call.
- **Action**: a long-running, preemptible task with goal, feedback, and result semantics, built on top of topics and services.

| Mechanism | Pattern | Cardinality | Blocking | Best For |
| --- | --- | --- | --- | --- |
| Topic | Publish/Subscribe | N publishers : M subscribers | No | Streaming data (sensors, state, commands) |
| Service | Request/Response | 1 server : N clients | Caller waits for response (should be async in code) | Short queries and configuration |
| Action | Goal/Feedback/Result | 1 server : N clients | No (async with feedback) | Long-running, cancellable tasks |
| Parameter | Key/Value (built on services and topics) | Per node | Short | Runtime configuration |

### Communication Architecture

```mermaid
flowchart LR
    subgraph NodeA["Node: camera_driver"]
        PUB["Publisher<br/>/image_raw"]
    end
    subgraph NodeB["Node: detector"]
        SUB["Subscriber<br/>/image_raw"]
        PUB2["Publisher<br/>/detections"]
        SRV["Service Server<br/>/set_threshold"]
    end
    subgraph NodeC["Node: planner"]
        SUB2["Subscriber<br/>/detections"]
        CLI["Service Client<br/>/set_threshold"]
        AC["Action Client<br/>/navigate"]
    end
    subgraph NodeD["Node: navigator"]
        AS["Action Server<br/>/navigate"]
    end
    PUB --> SUB
    PUB2 --> SUB2
    CLI --> SRV
    AC --> AS
```

### Nodes

#### Definition

A node is the fundamental unit of execution in ROS 2. Each node should have a single, well-defined purpose (for example, a camera driver, a localization filter, or a motion planner). A node can own publishers, subscribers, service servers/clients, action servers/clients, parameters, timers, and loggers.

#### Node Properties

| Property | Description |
| --- | --- |
| Name | Unique within its namespace (for example, `detector`) |
| Namespace | Prefix grouping (for example, `/robot1`), yielding the fully qualified name `/robot1/detector` |
| Parameters | Declared, typed, runtime-configurable values |
| Context | Owns the middleware initialization (`rclcpp::init` / `rclpy.init`) |
| Executor | Schedules callbacks (single-threaded or multi-threaded) |
| Lifecycle (optional) | Managed state machine: unconfigured, inactive, active, finalized |

#### Minimal Python Node

```python
import rclpy
from rclpy.node import Node


class HeartbeatNode(Node):
    def __init__(self):
        super().__init__('heartbeat')
        self.declare_parameter('period_sec', 1.0)
        period = self.get_parameter('period_sec').value
        self.count = 0
        self.timer = self.create_timer(period, self.on_timer)

    def on_timer(self):
        self.count += 1
        self.get_logger().info(f'beat {self.count}')


def main():
    rclpy.init()
    node = HeartbeatNode()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

#### Minimal C++ Node

```cpp
#include <chrono>
#include <memory>
#include "rclcpp/rclcpp.hpp"

using namespace std::chrono_literals;

class HeartbeatNode : public rclcpp::Node
{
public:
  HeartbeatNode() : Node("heartbeat"), count_(0)
  {
    this->declare_parameter<double>("period_sec", 1.0);
    const double period = this->get_parameter("period_sec").as_double();
    timer_ = this->create_wall_timer(
      std::chrono::duration<double>(period),
      std::bind(&HeartbeatNode::on_timer, this));
  }

private:
  void on_timer()
  {
    RCLCPP_INFO(this->get_logger(), "beat %zu", ++count_);
  }

  size_t count_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<HeartbeatNode>());
  rclcpp::shutdown();
  return 0;
}
```

#### Executors and Callback Groups

An **executor** pulls ready work (timers, subscriptions, services, actions) and invokes callbacks.

| Executor | Behavior |
| --- | --- |
| `SingleThreadedExecutor` | Runs callbacks sequentially; simplest, no data races between callbacks |
| `MultiThreadedExecutor` | Runs callbacks in parallel across a thread pool; requires callback groups to control concurrency |
| `StaticSingleThreadedExecutor` (C++) | Lower overhead when the node graph is static; availability varies by distribution |
| `EventsExecutor` | Event-driven executor; availability and maturity vary by distribution |

**Callback groups** control which callbacks may run concurrently:

- `MutuallyExclusive`: callbacks in the group never run simultaneously.
- `Reentrant`: callbacks in the group may run in parallel, including multiple instances of the same callback.

A common deadlock occurs when a callback synchronously waits for a service response while the executor has no free thread to process that response. Use asynchronous calls, separate callback groups, or a multi-threaded executor to avoid it.

#### Lifecycle (Managed) Nodes

Managed nodes implement a state machine so that system bring-up is deterministic.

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

In the `Active` state the node processes data and publishes; in `Inactive` it is configured but does not process. Transitions can be triggered with:

```bash
ros2 lifecycle set /my_managed_node configure
ros2 lifecycle set /my_managed_node activate
ros2 lifecycle get /my_managed_node
```

#### Node CLI

```bash
ros2 run <package> <executable> [--ros-args -r __node:=<name> -r __ns:=/ns -p key:=value]
ros2 node list
ros2 node info /robot1/detector
```

`ros2 node info` lists the node's subscribers, publishers, service servers/clients, and action servers/clients.

#### Remapping and Namespaces

```bash
ros2 run demo_nodes_cpp talker --ros-args \
  -r __ns:=/robot1 \
  -r chatter:=/robot1/status_chatter
```

Remapping changes names at launch time without altering source code, enabling reuse of the same node in multiple robot instances.

### Topics

#### Definition

A topic is a named bus for typed messages. Publishers send messages to a topic; subscribers receive them. Communication is decoupled in both time and identity: publishers do not know who (if anyone) is listening.

#### Message Definition

Messages are defined in `.msg` files and compiled into language-specific types by `rosidl`.



```
# robot_msgs/msg/JointState2.msg
std_msgs/Header header
string[] name
float64[] position
float64[] velocity
float64[] effort
```

Common built-in interface packages: `std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`, `builtin_interfaces`.

#### Publisher and Subscriber (Python)

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class Talker(Node):
    def __init__(self):
        super().__init__('talker')
        self.pub = self.create_publisher(String, 'chatter', 10)
        self.create_timer(0.5, self.tick)
        self.i = 0

    def tick(self):
        msg = String()
        msg.data = f'hello {self.i}'
        self.i += 1
        self.pub.publish(msg)


class Listener(Node):
    def __init__(self):
        super().__init__('listener')
        self.create_subscription(String, 'chatter', self.on_msg, 10)

    def on_msg(self, msg: String):
        self.get_logger().info(f'heard: {msg.data}')
```

#### Publisher and Subscriber (C++)

```cpp
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

class Talker : public rclcpp::Node
{
public:
  Talker() : Node("talker")
  {
    pub_ = create_publisher<std_msgs::msg::String>("chatter", 10);
    timer_ = create_wall_timer(std::chrono::milliseconds(500), [this]() {
      std_msgs::msg::String msg;
      msg.data = "hello " + std::to_string(i_++);
      pub_->publish(msg);
    });
  }
private:
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
  size_t i_ = 0;
};

class Listener : public rclcpp::Node
{
public:
  Listener() : Node("listener")
  {
    sub_ = create_subscription<std_msgs::msg::String>(
      "chatter", 10,
      [this](const std_msgs::msg::String & msg) {
        RCLCPP_INFO(get_logger(), "heard: %s", msg.data.c_str());
      });
  }
private:
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_;
};
```

#### Quality of Service (QoS)

QoS policies govern delivery semantics. Publisher and subscriber QoS must be **compatible**, or no connection is established (a QoS incompatibility event is reported).

| Policy | Options | Meaning |
| --- | --- | --- |
| Reliability | `RELIABLE`, `BEST_EFFORT` | Retransmit lost samples, or accept loss for lower latency |
| Durability | `VOLATILE`, `TRANSIENT_LOCAL` | Whether late-joining subscribers receive previously published samples |
| History | `KEEP_LAST(n)`, `KEEP_ALL` | How many samples are buffered |
| Depth | integer | Queue size for `KEEP_LAST` |
| Deadline | duration | Maximum expected period between samples |
| Lifespan | duration | Sample expiry time |
| Liveliness | `AUTOMATIC`, `MANUAL_BY_TOPIC` | How publisher liveness is asserted |
| Liveliness lease | duration | Time before an entity is considered not alive |

**Compatibility rules (summary):**

| Publisher | Subscriber | Result |
| --- | --- | --- |
| `RELIABLE` | `RELIABLE` | Connects |
| `RELIABLE` | `BEST_EFFORT` | Connects |
| `BEST_EFFORT` | `BEST_EFFORT` | Connects |
| `BEST_EFFORT` | `RELIABLE` | Does not connect |
| `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` | Connects, late joiners receive history |
| `VOLATILE` | `TRANSIENT_LOCAL` | Does not connect |
| `TRANSIENT_LOCAL` | `VOLATILE` | Connects, no history delivered |

**Predefined profiles** (Python: `rclpy.qos.qos_profile_*`, C++: `rclcpp::*QoS`):

| Profile | Typical Use |
| --- | --- |
| Default (reliable, volatile, keep last 10) | General topics |
| Sensor data (best effort, volatile, small depth) | High-rate sensor streams |
| Services (reliable, volatile) | Service internals |
| Parameters | Parameter events |
| Latched-like (reliable + transient local, depth 1) | Static data such as maps, robot descriptions |

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy

map_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
)
pub = node.create_publisher(OccupancyGrid, 'map', map_qos)
```

#### Topic CLI

```bash
ros2 topic list -t                 # names with types
ros2 topic info /chatter -v        # endpoints and their QoS
ros2 topic echo /chatter           # print messages
ros2 topic hz /chatter             # measured rate
ros2 topic bw /chatter             # bandwidth
ros2 topic delay /scan             # header-stamp-based latency (requires header)
ros2 topic pub -r 1 /chatter std_msgs/msg/String "{data: 'hi'}"
ros2 topic echo --qos-reliability best_effort /scan
```

#### Intra-Process Communication and Zero-Copy

When publisher and subscriber live in the same process (for example, composed components in one container), ROS 2 can pass `std::unique_ptr` messages without serialization.

```cpp
rclcpp::NodeOptions opts;
opts.use_intra_process_comms(true);
auto node = std::make_shared<MyNode>(opts);

// Publish by moving a unique_ptr to enable copy-free delivery
auto msg = std::make_unique<sensor_msgs::msg::Image>();
pub_->publish(std::move(msg));
```

Behavior depends on QoS (for example, some durability settings have restrictions) and distribution version. Consult the documentation for your distribution.

### Services

#### Definition

A service is a request/response interaction: a client sends one request and receives one response from a server. Services are appropriate for short, bounded operations such as querying state, triggering a one-shot computation, or setting a configuration. They are not appropriate for long-running tasks (use actions) or streaming data (use topics).

#### Service Definition

A `.srv` file has a request section and a response section separated by `---`.



```
# robot_msgs/srv/SetMode.srv
string mode          # request
---
bool success         # response
string message
```

#### Service Server (Python)

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class AdderServer(Node):
    def __init__(self):
        super().__init__('adder_server')
        self.srv = self.create_service(AddTwoInts, 'add_two_ints', self.handle)

    def handle(self, request, response):
        response.sum = request.a + request.b
        self.get_logger().info(f'{request.a} + {request.b} = {response.sum}')
        return response
```

#### Service Client (Python, Asynchronous)

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class AdderClient(Node):
    def __init__(self):
        super().__init__('adder_client')
        self.cli = self.create_client(AddTwoInts, 'add_two_ints')
        while not self.cli.wait_for_service(timeout_sec=1.0):
            self.get_logger().info('waiting for service...')

    def call(self, a, b):
        req = AddTwoInts.Request()
        req.a, req.b = a, b
        future = self.cli.call_async(req)
        future.add_done_callback(self.on_done)

    def on_done(self, future):
        self.get_logger().info(f'result: {future.result().sum}')


def main():
    rclpy.init()
    node = AdderClient()
    node.call(2, 3)
    rclpy.spin(node)
    rclpy.shutdown()
```

#### Service Server and Client (C++)

```cpp
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"

using AddTwoInts = example_interfaces::srv::AddTwoInts;

class AdderServer : public rclcpp::Node
{
public:
  AdderServer() : Node("adder_server")
  {
    srv_ = create_service<AddTwoInts>(
      "add_two_ints",
      [this](const std::shared_ptr<AddTwoInts::Request> req,
             std::shared_ptr<AddTwoInts::Response> res) {
        res->sum = req->a + req->b;
      });
  }
private:
  rclcpp::Service<AddTwoInts>::SharedPtr srv_;
};

class AdderClient : public rclcpp::Node
{
public:
  AdderClient() : Node("adder_client")
  {
    client_ = create_client<AddTwoInts>("add_two_ints");
  }

  void send(int64_t a, int64_t b)
  {
    while (!client_->wait_for_service(std::chrono::seconds(1))) {
      if (!rclcpp::ok()) { return; }
      RCLCPP_INFO(get_logger(), "waiting for service...");
    }
    auto req = std::make_shared<AddTwoInts::Request>();
    req->a = a; req->b = b;
    client_->async_send_request(
      req,
      [this](rclcpp::Client<AddTwoInts>::SharedFuture fut) {
        RCLCPP_INFO(get_logger(), "sum = %ld", fut.get()->sum);
      });
  }
private:
  rclcpp::Client<AddTwoInts>::SharedPtr client_;
};
```

#### Service Design Guidance

**Key Points**

- Prefer `call_async` with callbacks or futures. Blocking calls from inside a callback can deadlock a single-threaded executor.
- Always use `wait_for_service` (with a timeout) before calling.
- Include a `success` flag and a descriptive `message` in responses so callers can handle failures.
- Keep service handlers fast. Long processing belongs in an action.
- Services have no built-in cancellation or progress reporting.

#### Service CLI

```bash
ros2 service list -t
ros2 service type /add_two_ints
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 2, b: 3}"
ros2 service find example_interfaces/srv/AddTwoInts
```

#### Sequence of a Service Call

```mermaid
sequenceDiagram
    participant C as Client Node
    participant M as Middleware (DDS)
    participant S as Server Node
    C->>M: wait_for_service (discovery)
    M-->>C: server available
    C->>M: request (sequence id)
    M->>S: request
    S->>S: handler executes
    S->>M: response (same sequence id)
    M-->>C: response
    C->>C: future resolves / callback fires
```

### Actions

#### Definition

An action models a long-running, goal-oriented task such as "navigate to a pose", "pick up an object", or "follow a trajectory". It provides:

- **Goal**: the request to begin a task (sent by the client).
- **Feedback**: periodic progress updates (from server to client).
- **Result**: the final outcome.
- **Cancellation**: the client can request that the goal be cancelled.

#### Composition

An action is implemented as a set of underlying interfaces:

| Component | Mechanism | Purpose |
| --- | --- | --- |
| `send_goal` | Service | Submit a goal, receive accept/reject |
| `cancel_goal` | Service | Request cancellation |
| `get_result` | Service | Retrieve final result when finished |
| `feedback` | Topic | Stream progress |
| `status` | Topic | Publish goal state transitions |

#### Action Definition

An `.action` file contains three sections separated by `---`: goal, result, feedback.



```
# robot_msgs/action/MoveTo.action
# Goal
geometry_msgs/PoseStamped target
float32 max_speed
---
# Result
bool reached
float32 final_error
---
# Feedback
float32 distance_remaining
geometry_msgs/PoseStamped current_pose
```

Action interfaces are generated by the same `rosidl_generate_interfaces` call as messages and services.

```cmake
rosidl_generate_interfaces(${PROJECT_NAME}
  "action/MoveTo.action"
  DEPENDENCIES geometry_msgs
)
```

#### Goal State Machine

```mermaid
stateDiagram-v2
    [*] --> Accepted: goal accepted
    Accepted --> Executing: execute
    Executing --> Canceling: cancel requested
    Canceling --> Canceled: cancel completes
    Executing --> Succeeded: goal reached
    Executing --> Aborted: server fails
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
```

A goal may also be rejected at submission time, in which case it never enters the accepted state.

#### Action Server (Python)

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.node import Node
from rclpy.callback_groups import ReentrantCallbackGroup
from example_interfaces.action import Fibonacci


class FibServer(Node):
    def __init__(self):
        super().__init__('fib_server')
        self._server = ActionServer(
            self,
            Fibonacci,
            'fibonacci',
            execute_callback=self.execute,
            goal_callback=self.on_goal,
            cancel_callback=self.on_cancel,
            callback_group=ReentrantCallbackGroup(),
        )

    def on_goal(self, goal_request):
        if goal_request.order < 0:
            return GoalResponse.REJECT
        return GoalResponse.ACCEPT

    def on_cancel(self, goal_handle):
        return CancelResponse.ACCEPT

    def execute(self, goal_handle):
        feedback = Fibonacci.Feedback()
        seq = [0, 1]
        for i in range(1, goal_handle.request.order):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return Fibonacci.Result()
            seq.append(seq[i] + seq[i - 1])
            feedback.sequence = seq
            goal_handle.publish_feedback(feedback)
            time.sleep(0.5)

        goal_handle.succeed()
        result = Fibonacci.Result()
        result.sequence = seq
        return result
```

Use a `MultiThreadedExecutor` with this server so that cancel requests and feedback can be processed while `execute` runs.

#### Action Client (Python)

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from example_interfaces.action import Fibonacci


class FibClient(Node):
    def __init__(self):
        super().__init__('fib_client')
        self._client = ActionClient(self, Fibonacci, 'fibonacci')

    def send(self, order):
        self._client.wait_for_server()
        goal = Fibonacci.Goal()
        goal.order = order
        future = self._client.send_goal_async(goal, feedback_callback=self.on_feedback)
        future.add_done_callback(self.on_goal_response)

    def on_goal_response(self, future):
        handle = future.result()
        if not handle.accepted:
            self.get_logger().warn('goal rejected')
            return
        handle.get_result_async().add_done_callback(self.on_result)

    def on_feedback(self, fb_msg):
        self.get_logger().info(f'feedback: {list(fb_msg.feedback.sequence)}')

    def on_result(self, future):
        self.get_logger().info(f'result: {list(future.result().result.sequence)}')
        rclpy.shutdown()
```

#### Action Server (C++)

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_action/rclcpp_action.hpp"
#include "example_interfaces/action/fibonacci.hpp"

using Fibonacci = example_interfaces::action::Fibonacci;
using GoalHandle = rclcpp_action::ServerGoalHandle<Fibonacci>;

class FibServer : public rclcpp::Node
{
public:
  FibServer() : Node("fib_server")
  {
    using namespace std::placeholders;
    server_ = rclcpp_action::create_server<Fibonacci>(
      this, "fibonacci",
      std::bind(&FibServer::handle_goal, this, _1, _2),
      std::bind(&FibServer::handle_cancel, this, _1),
      std::bind(&FibServer::handle_accepted, this, _1));
  }

private:
  rclcpp_action::GoalResponse handle_goal(
    const rclcpp_action::GoalUUID &,
    std::shared_ptr<const Fibonacci::Goal> goal)
  {
    return goal->order < 0 ? rclcpp_action::GoalResponse::REJECT
                           : rclcpp_action::GoalResponse::ACCEPT_AND_EXECUTE;
  }

  rclcpp_action::CancelResponse handle_cancel(const std::shared_ptr<GoalHandle>)
  {
    return rclcpp_action::CancelResponse::ACCEPT;
  }

  void handle_accepted(const std::shared_ptr<GoalHandle> gh)
  {
    // Do not block the executor: run the work on a separate thread
    std::thread{std::bind(&FibServer::execute, this, gh)}.detach();
  }

  void execute(const std::shared_ptr<GoalHandle> gh)
  {
    auto feedback = std::make_shared<Fibonacci::Feedback>();
    auto result = std::make_shared<Fibonacci::Result>();
    auto & seq = feedback->sequence;
    seq = {0, 1};
    rclcpp::Rate rate(2);

    for (int i = 1; i < gh->get_goal()->order && rclcpp::ok(); ++i) {
      if (gh->is_canceling()) {
        result->sequence = seq;
        gh->canceled(result);
        return;
      }
      seq.push_back(seq[i] + seq[i - 1]);
      gh->publish_feedback(feedback);
      rate.sleep();
    }
    if (rclcpp::ok()) {
      result->sequence = seq;
      gh->succeed(result);
    }
  }

  rclcpp_action::Server<Fibonacci>::SharedPtr server_;
};
```

#### Action CLI

```bash
ros2 action list -t
ros2 action info /fibonacci
ros2 action send_goal /fibonacci example_interfaces/action/Fibonacci "{order: 8}" --feedback
ros2 interface show example_interfaces/action/Fibonacci
```

#### Action Sequence

```mermaid
sequenceDiagram
    participant C as Action Client
    participant S as Action Server
    C->>S: send_goal (service)
    S-->>C: accepted / rejected
    loop while executing
        S-->>C: feedback (topic)
    end
    opt cancel requested
        C->>S: cancel_goal (service)
        S-->>C: cancel response
    end
    C->>S: get_result (service)
    S-->>C: result + final status
```

### Choosing the Right Mechanism

| Situation | Use | Reason |
| --- | --- | --- |
| Continuous sensor stream | Topic | Many consumers, no request needed |
| Robot state broadcast | Topic | Decoupled, latest value semantics |
| Static configuration data at startup | Topic with transient local durability | Late joiners get the last sample |
| Query "what is X right now?" | Service | Bounded request/response |
| Enable/disable a component | Service | One-shot command with acknowledgment |
| Navigate to a goal, run a trajectory | Action | Long-running, feedback, cancellable |
| Tuning a node's behavior | Parameter | Declared, validated, introspectable |
| High-rate control command stream | Topic (best effort, small depth) | Low latency; newest data matters most |

### Interface Introspection

```bash
ros2 interface list
ros2 interface package example_interfaces
ros2 interface show geometry_msgs/msg/Twist
ros2 interface proto example_interfaces/srv/AddTwoInts
```

### Parameters (Related Mechanism)

Parameters are per-node key/value settings. Internally they use services (`get_parameters`, `set_parameters`, `list_parameters`) and publish changes on `/parameter_events`.

```python
self.declare_parameter('threshold', 0.5)
self.add_on_set_parameters_callback(self.on_params)

from rcl_interfaces.msg import SetParametersResult
def on_params(self, params):
    for p in params:
        if p.name == 'threshold' and not (0.0 <= p.value <= 1.0):
            return SetParametersResult(successful=False, reason='out of range')
    return SetParametersResult(successful=True)
```

```bash
ros2 param list /detector
ros2 param get /detector threshold
ros2 param set /detector threshold 0.7
ros2 param dump /detector > detector.yaml
ros2 run pkg exe --ros-args --params-file detector.yaml
```

### Discovery and Graph Introspection

Nodes discover each other via the middleware's discovery protocol. With DDS-based RMW implementations, discovery is typically multicast-based within a **domain**, selected by `ROS_DOMAIN_ID`.

| Variable | Purpose |
| --- | --- |
| `ROS_DOMAIN_ID` | Partitions the graph; nodes in different domains do not see each other |
| `RMW_IMPLEMENTATION` | Selects the middleware (for example, `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`) |
| `ROS_LOCALHOST_ONLY` / `ROS_AUTOMATIC_DISCOVERY_RANGE` | Restrict discovery to the local machine; the variable name and semantics depend on the distribution |

```bash
export ROS_DOMAIN_ID=42
ros2 doctor --report
rqt_graph
```

[Unverified] Discovery traffic volume and latency in large graphs vary significantly by RMW implementation, network topology, and configuration; benchmark in your target environment.

### Launching a Graph of Nodes

```python
# launch/demo.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package='demo_nodes_cpp',
            executable='talker',
            name='talker',
            namespace='robot1',
            remappings=[('chatter', 'status')],
            parameters=[{'use_sim_time': False}],
        ),
        Node(
            package='demo_nodes_py',
            executable='listener',
            name='listener',
            namespace='robot1',
            remappings=[('chatter', 'status')],
        ),
    ])
```

### Testing Communication

```python
# test/test_pubsub.py (uses launch_testing style setup conceptually)
import rclpy
from std_msgs.msg import String


def test_publish_receive():
    rclpy.init()
    node = rclpy.create_node('test_node')
    received = []
    node.create_subscription(String, 'chatter', lambda m: received.append(m.data), 10)
    pub = node.create_publisher(String, 'chatter', 10)

    msg = String(); msg.data = 'ping'
    # Allow discovery to complete before publishing
    end = node.get_clock().now().nanoseconds + int(2e9)
    while node.get_clock().now().nanoseconds < end and not received:
        pub.publish(msg)
        rclpy.spin_once(node, timeout_sec=0.1)

    assert 'ping' in received
    node.destroy_node()
    rclpy.shutdown()
```

Message delivery in tests depends on discovery completing first; publish-once-then-assert patterns are a common source of flaky tests.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Subscriber receives nothing | QoS incompatibility, different `ROS_DOMAIN_ID`, namespace or remap mismatch | `ros2 topic info -v`, check QoS and names |
| Service call hangs | Server not running, or client blocking the executor thread | `wait_for_service`, use async calls |
| Action cancel has no effect | Server never checks `is_cancel_requested` / `is_canceling` | Poll the flag inside the execute loop |
| Action feedback not delivered while executing | Single-threaded executor blocked by execute callback | Use multi-threaded executor or a worker thread |
| Late subscriber misses map or description | Volatile durability | Use `TRANSIENT_LOCAL` on both ends |
| Growing latency under load | Deep reliable queues with slow consumers | Reduce depth, use best effort, profile callbacks |
| Messages dropped on Wi-Fi | Reliable retransmission or multicast issues | Tune QoS, consider discovery server or unicast configuration |
| Type mismatch | Different message versions in different workspaces | Verify `ros2 interface show`, rebuild against one interface package |

### Best Practices

**Key Points**

- Give each node a single responsibility and expose configuration as parameters.
- Name topics with a consistent hierarchy and avoid hardcoding absolute names; use remapping and namespaces.
- Choose QoS deliberately: sensor data best effort, state and commands reliable, static data transient local.
- Use services only for short operations; promote anything long-running to an action.
- Validate action goals in the goal callback and always honor cancellation.
- Stamp messages with `std_msgs/Header` when timing matters, and use `use_sim_time` consistently in simulation.
- Keep interface definitions in dedicated packages.
- Prefer composition (multiple nodes in one process) when latency or copy overhead matters.
- Monitor with `ros2 topic hz`, `ros2 topic info -v`, and `rqt_graph` during development.

### Conclusion

Nodes are the execution units; topics provide decoupled streaming; services provide bounded request/response; and actions add goal management, feedback, and cancellation for long-running work. Selecting the correct mechanism, pairing it with appropriate QoS, and scheduling callbacks with the right executor and callback-group configuration are the core skills for building reliable ROS 2 systems.

### Related Topics

- Parameters, parameter events, and dynamic reconfiguration
- Launch system (Python, XML, YAML launch files, event handlers, substitutions)
- Component composition and `rclcpp_components`
- Lifecycle nodes and system bring-up orchestration
- QoS tuning, QoS overriding via parameters, and `ros2 bag` QoS overrides
- `tf2` transforms as a topic-based subsystem
- Executors, callback groups, and real-time considerations
- RMW implementations, DDS configuration, and Discovery Server
- `ros2 bag` recording and playback
- Security (SROS 2): authentication, encryption, and access control
- Behavior trees orchestrating actions (for example, BehaviorTree.CPP with Nav2)
- Custom message, service, and action design guidelines