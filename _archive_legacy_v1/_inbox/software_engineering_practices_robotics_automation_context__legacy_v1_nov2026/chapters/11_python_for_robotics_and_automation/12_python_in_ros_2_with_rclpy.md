## Python in ROS 2 with rclpy


### Overview

ROS 2 (Robot Operating System 2) is a middleware framework for building robot software as a graph of communicating processes called nodes. `rclpy` is the official Python client library for ROS 2. It wraps the language-independent C library `rcl`, which in turn sits on top of the ROS Middleware Interface (`rmw`) and a DDS (or other) transport implementation. Python nodes written with `rclpy` interoperate seamlessly with C++ nodes (`rclcpp`) because both use the same message definitions and wire protocols.

Python is a good fit for ROS 2 tasks such as high-level behavior logic, orchestration, prototyping, tooling, tests, and glue between components. Tight, latency-critical control loops are generally better placed in C++ (or a real-time controller), since Python's interpreter and garbage collector do not provide hard real-time guarantees.

**Key Points**

- A **node** is the basic unit of computation; nodes communicate over **topics** (publish/subscribe), **services** (request/response), **actions** (long-running goals with feedback), and **parameters** (runtime configuration).
- `rclpy` exposes these through the `Node` class, plus executors, timers, callback groups, QoS profiles, and lifecycle support.
- Callbacks are executed by an **executor**; the choice of executor and callback group determines concurrency behavior.
- Distribution-specific details (available APIs, default RMW, defaults for QoS or logging) vary between ROS 2 releases such as Humble, Iron, Jazzy, and Rolling; verify against the documentation of your installed distribution.

### Architecture

```mermaid
flowchart TD
    A[Your Python node code] --> B[rclpy: Python API]
    B --> C[rclpy C extension]
    C --> D[rcl: C client library]
    D --> E[rmw: middleware interface]
    E --> F[RMW implementation: e.g. Fast DDS, Cyclone DDS, Zenoh]
    F --> G[Network / shared memory]
    H[rclcpp C++ nodes] --> I[rcl]
    I --> E
```

The `rmw` abstraction lets you swap transport implementations (for example via the `RMW_IMPLEMENTATION` environment variable) without changing node code.

### Environment Setup

ROS 2 is installed per distribution (binary packages on Ubuntu, or built from source). After installation, source the setup script in every new shell:

```bash
source /opt/ros/<distro>/setup.bash      # replace <distro>, e.g. humble, jazzy
python3 -c "import rclpy; print(rclpy.__file__)"
ros2 --help
```

Important notes:

- `rclpy` is built against the system Python that ROS 2 targets for that distribution. Using a different interpreter (for example a conda environment with another Python version) can cause import errors because the compiled extension must match the Python ABI [version-dependent behavior].
- If you use a virtual environment, create it with `--system-site-packages` so it can see ROS 2 Python packages, or install dependencies alongside the system ones.
- Use `colcon` to build workspaces and `rosdep` to resolve dependencies.

```bash
sudo apt install python3-colcon-common-extensions python3-rosdep
rosdep init && rosdep update
```

### Creating a Python Package

```bash
mkdir -p ~/ros2_ws/src && cd ~/ros2_ws/src
ros2 pkg create --build-type ament_python --node-name minimal_node my_robot_py \
    --dependencies rclpy std_msgs geometry_msgs sensor_msgs
```

Resulting layout:

```plaintext
my_robot_py/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── my_robot_py
├── my_robot_py/
│   ├── __init__.py
│   └── minimal_node.py
└── test/
    ├── test_copyright.py
    ├── test_flake8.py
    └── test_pep257.py
```

Key files:

- `package.xml` declares metadata and dependencies (`<depend>rclpy</depend>`).
- `setup.py` registers executables through `entry_points`, which makes them runnable via `ros2 run`.
- `resource/<package_name>` is a marker file used by the ament index.

```python
# setup.py (excerpt)
from setuptools import find_packages, setup

package_name = "my_robot_py"

setup(
    name=package_name,
    version="0.1.0",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", [f"resource/{package_name}"]),
        (f"share/{package_name}", ["package.xml"]),
        (f"share/{package_name}/launch", ["launch/robot.launch.py"]),
        (f"share/{package_name}/config", ["config/params.yaml"]),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    entry_points={
        "console_scripts": [
            "minimal_node = my_robot_py.minimal_node:main",
            "obstacle_stop = my_robot_py.obstacle_stop:main",
        ],
    },
)
```

Build and run:

```bash
cd ~/ros2_ws
rosdep install --from-paths src --ignore-src -y
colcon build --symlink-install --packages-select my_robot_py
source install/setup.bash
ros2 run my_robot_py minimal_node
```

`--symlink-install` links Python sources instead of copying them, so edits take effect without rebuilding (data files such as launch files may still require the symlink or a rebuild depending on setup).

### The Node Lifecycle in rclpy

Every rclpy program follows the same skeleton: initialize the context, create nodes, spin, then shut down.

```python
import rclpy
from rclpy.node import Node


class MinimalNode(Node):
    def __init__(self) -> None:
        super().__init__("minimal_node")
        self.get_logger().info("Node started")


def main(args=None) -> None:
    rclpy.init(args=args)
    node = MinimalNode()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == "__main__":
    main()
```

- `rclpy.init()` creates the default context and parses ROS-specific command-line arguments (remapping, parameter overrides).
- `rclpy.spin(node)` blocks and processes callbacks until shutdown.
- Guarding `rclpy.shutdown()` with `rclpy.ok()` avoids errors when the context has already been shut down (for example after a signal).

### Topics: Publishers and Subscribers

Topics implement many-to-many, asynchronous streaming communication. Messages are typed; message types are imported from interface packages (`std_msgs`, `geometry_msgs`, `sensor_msgs`, or your own).

#### Publisher

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist


class CmdVelPublisher(Node):
    def __init__(self) -> None:
        super().__init__("cmd_vel_publisher")
        self._pub = self.create_publisher(Twist, "cmd_vel", 10)
        self._timer = self.create_timer(0.1, self._on_timer)   # 10 Hz
        self._count = 0

    def _on_timer(self) -> None:
        msg = Twist()
        msg.linear.x = 0.2
        msg.angular.z = 0.1
        self._pub.publish(msg)
        self._count += 1
        self.get_logger().debug(f"Published #{self._count}")
```

The third argument (`10`) is shorthand for a QoS history depth with the default profile (`KEEP_LAST`, depth 10).

#### Subscriber

```python
from sensor_msgs.msg import LaserScan
from rclpy.node import Node


class ScanListener(Node):
    def __init__(self) -> None:
        super().__init__("scan_listener")
        self._sub = self.create_subscription(LaserScan, "scan", self._on_scan, 10)

    def _on_scan(self, msg: LaserScan) -> None:
        valid = [r for r in msg.ranges if msg.range_min < r < msg.range_max]
        if valid:
            self.get_logger().info(f"Nearest obstacle: {min(valid):.2f} m")
```

Keep the reference to publishers, subscriptions, and timers (assign them to attributes); objects that are garbage collected stop working.

### Quality of Service (QoS)

QoS policies control delivery behavior. A publisher and subscriber only connect if their policies are compatible.

| Policy | Common values | Effect |
| --- | --- | --- |
| Reliability | `RELIABLE`, `BEST_EFFORT` | Retransmit lost samples vs. drop them |
| Durability | `VOLATILE`, `TRANSIENT_LOCAL` | Whether late joiners receive stored samples |
| History | `KEEP_LAST` (depth), `KEEP_ALL` | How many samples are queued |
| Deadline / Lifespan / Liveliness | durations | Timing contracts and staleness |

```python
from rclpy.qos import (
    QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy,
    qos_profile_sensor_data,
)

sensor_qos = qos_profile_sensor_data     # BEST_EFFORT, small depth: typical for sensor streams

map_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,   # latched-like behavior
)

self.create_subscription(LaserScan, "scan", self._on_scan, sensor_qos)
```

Common compatibility pitfall: a `RELIABLE` subscriber will not receive data from a `BEST_EFFORT` publisher. Many drivers publish sensor data as `BEST_EFFORT`, so a default subscriber may appear to receive nothing. Inspect with:

```bash
ros2 topic info /scan --verbose
```

### Services

Services provide synchronous-style request/response for short operations (for example, "reset odometry").

#### Service Server

```python
from example_interfaces.srv import AddTwoInts
from rclpy.node import Node


class AddServer(Node):
    def __init__(self) -> None:
        super().__init__("add_server")
        self._srv = self.create_service(AddTwoInts, "add_two_ints", self._handle)

    def _handle(self, request, response):
        response.sum = request.a + request.b
        return response
```

#### Service Client

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class AddClient(Node):
    def __init__(self) -> None:
        super().__init__("add_client")
        self._client = self.create_client(AddTwoInts, "add_two_ints")
        while not self._client.wait_for_service(timeout_sec=1.0):
            self.get_logger().info("Waiting for service...")

    def call(self, a: int, b: int):
        req = AddTwoInts.Request()
        req.a, req.b = a, b
        return self._client.call_async(req)


def main(args=None):
    rclpy.init(args=args)
    node = AddClient()
    future = node.call(3, 4)
    rclpy.spin_until_future_complete(node, future)
    node.get_logger().info(f"Result: {future.result().sum}")
    node.destroy_node()
    rclpy.shutdown()
```

Avoid calling a blocking `client.call()` from inside a callback running on a single-threaded executor; it can deadlock because the executor cannot process the response while blocked. Prefer `call_async` with a future callback, `async`/`await`, or a multi-threaded executor with separate callback groups.

### Actions

Actions model long-running tasks with feedback and cancellation, for example "navigate to pose" or "move arm to configuration". Internally they combine services (goal, cancel, result) and topics (feedback, status).

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.node import Node
from example_interfaces.action import Fibonacci


class FibonacciServer(Node):
    def __init__(self) -> None:
        super().__init__("fibonacci_server")
        self._server = ActionServer(
            self,
            Fibonacci,
            "fibonacci",
            execute_callback=self._execute,
            goal_callback=self._on_goal,
            cancel_callback=self._on_cancel,
        )

    def _on_goal(self, goal_request):
        return GoalResponse.ACCEPT if goal_request.order >= 0 else GoalResponse.REJECT

    def _on_cancel(self, goal_handle):
        return CancelResponse.ACCEPT

    def _execute(self, goal_handle):
        feedback = Fibonacci.Feedback()
        seq = [0, 1]
        for _ in range(1, goal_handle.request.order):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return Fibonacci.Result()
            seq.append(seq[-1] + seq[-2])
            feedback.sequence = seq
            goal_handle.publish_feedback(feedback)
            time.sleep(0.5)
        goal_handle.succeed()
        result = Fibonacci.Result()
        result.sequence = seq
        return result
```

Action client sketch:

```python
from rclpy.action import ActionClient

class FibonacciClient(Node):
    def __init__(self) -> None:
        super().__init__("fibonacci_client")
        self._client = ActionClient(self, Fibonacci, "fibonacci")

    def send(self, order: int):
        self._client.wait_for_server()
        goal = Fibonacci.Goal()
        goal.order = order
        send_future = self._client.send_goal_async(goal, feedback_callback=self._on_feedback)
        send_future.add_done_callback(self._on_goal_response)

    def _on_feedback(self, fb_msg):
        self.get_logger().info(f"Partial: {fb_msg.feedback.sequence}")

    def _on_goal_response(self, future):
        handle = future.result()
        if not handle.accepted:
            self.get_logger().warn("Goal rejected")
            return
        handle.get_result_async().add_done_callback(self._on_result)

    def _on_result(self, future):
        self.get_logger().info(f"Final: {future.result().result.sequence}")
```

The `time.sleep` in the server's execute callback blocks its executor thread; to keep other callbacks responsive, run the action server in a callback group and executor that allow concurrency (see the concurrency section).

### Parameters

Parameters are per-node, typed runtime configuration that can be set from launch files, YAML files, the command line, or other nodes.

```python
from rcl_interfaces.msg import ParameterDescriptor, SetParametersResult
from rclpy.node import Node
from rclpy.parameter import Parameter


class ConfigurableNode(Node):
    def __init__(self) -> None:
        super().__init__("configurable_node")
        self.declare_parameter(
            "max_speed",
            0.5,
            ParameterDescriptor(description="Maximum linear speed (m/s)"),
        )
        self.declare_parameter("frame_id", "base_link")
        self.add_on_set_parameters_callback(self._validate)

    def _validate(self, params: list[Parameter]) -> SetParametersResult:
        for p in params:
            if p.name == "max_speed" and not (0.0 <= p.value <= 2.0):
                return SetParametersResult(successful=False, reason="max_speed out of range")
        return SetParametersResult(successful=True)

    @property
    def max_speed(self) -> float:
        return self.get_parameter("max_speed").get_parameter_value().double_value
```

Parameters must be declared before use unless the node is created with `allow_undeclared_parameters=True`. Setting a value with a different type than declared is rejected unless the descriptor disables type checking.

YAML parameter file:

```yaml
# config/params.yaml
configurable_node:
  ros__parameters:
    max_speed: 0.8
    frame_id: "odom"
```

```bash
ros2 run my_robot_py configurable_node --ros-args --params-file config/params.yaml
ros2 param list
ros2 param get /configurable_node max_speed
ros2 param set /configurable_node max_speed 1.0
```

### Timers, Clocks, and Time

```python
timer = self.create_timer(0.02, self._control_step)   # 50 Hz nominal period
now = self.get_clock().now()                          # rclpy.time.Time
stamp_msg = now.to_msg()                              # builtin_interfaces/Time
```

- Timers fire on the executor thread, so callback duration plus scheduling jitter determines the actual rate; the period is a target, not a guarantee.
- Nodes use **ROS time**, which follows wall time by default but follows the `/clock` topic when the `use_sim_time` parameter is `true` (simulation or bag replay). Always take timestamps from `self.get_clock()` rather than `time.time()` so nodes behave correctly in simulation.
- Use `self.create_rate(...)` only with a dedicated spinning thread; timers are the more idiomatic choice.

### Executors and Callback Groups

An **executor** decides which thread runs ready callbacks.

| Executor | Behavior |
| --- | --- |
| `SingleThreadedExecutor` (default for `rclpy.spin`) | Runs callbacks one at a time; simple, no data races between callbacks |
| `MultiThreadedExecutor` | Runs callbacks on a thread pool; callbacks from different groups may run concurrently |

**Callback groups** constrain concurrency inside a node:

- `MutuallyExclusiveCallbackGroup`: callbacks in the group never run at the same time (default).
- `ReentrantCallbackGroup`: callbacks in the group may run in parallel, including multiple instances of the same callback.

```python
import rclpy
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node


class Concurrent(Node):
    def __init__(self) -> None:
        super().__init__("concurrent")
        self._sensor_group = MutuallyExclusiveCallbackGroup()
        self._service_group = ReentrantCallbackGroup()
        self.create_subscription(LaserScan, "scan", self._on_scan, 10,
                                 callback_group=self._sensor_group)
        self._client = self.create_client(AddTwoInts, "add_two_ints",
                                          callback_group=self._service_group)


def main(args=None):
    rclpy.init(args=args)
    node = Concurrent()
    executor = MultiThreadedExecutor(num_threads=4)
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        executor.shutdown()
        node.destroy_node()
        rclpy.shutdown()
```

Because CPython's Global Interpreter Lock (GIL) serializes Python bytecode, a `MultiThreadedExecutor` helps with blocking I/O and waiting on services, but not with pure-Python CPU-bound work; heavy computation should be delegated to compiled libraries (NumPy, OpenCV) that release the GIL or moved to separate processes [behavior depends on Python version and libraries]. When callbacks share mutable state under a multi-threaded executor, protect it with `threading.Lock`.

```mermaid
flowchart LR
    W[Wait set: timers, subscriptions, services, clients] --> E[Executor]
    E -->|single-threaded| T1[Thread 1 runs callbacks sequentially]
    E -->|multi-threaded| P[Thread pool]
    P --> T2[Callback group A: mutually exclusive]
    P --> T3[Callback group B: reentrant, parallel]
```

### Custom Messages, Services, and Actions

Custom interfaces are defined in a dedicated CMake package (interface generation uses `rosidl`, which requires `ament_cmake` even if your nodes are Python).

```plaintext
my_robot_interfaces/
├── CMakeLists.txt
├── package.xml
├── msg/
│   └── BatteryStatus.msg
├── srv/
│   └── SetMode.srv
└── action/
    └── MoveTo.action
```

```plaintext
# msg/BatteryStatus.msg
std_msgs/Header header
float32 voltage
float32 percentage
bool charging
```

```plaintext
# srv/SetMode.srv
string mode
---
bool success
string message
```

```plaintext
# action/MoveTo.action
geometry_msgs/Pose target
---
bool reached
---
float32 distance_remaining
```

```cmake
# CMakeLists.txt (excerpt)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/BatteryStatus.msg"
  "srv/SetMode.srv"
  "action/MoveTo.action"
  DEPENDENCIES std_msgs geometry_msgs
)
ament_export_dependencies(rosidl_default_runtime)
```

`package.xml` needs `<buildtool_depend>rosidl_default_generators</buildtool_depend>`, `<exec_depend>rosidl_default_runtime</exec_depend>`, and `<member_of_group>rosidl_interface_packages</member_of_group>`. Use them from Python:

```python
from my_robot_interfaces.msg import BatteryStatus
from my_robot_interfaces.srv import SetMode
from my_robot_interfaces.action import MoveTo
```

### Launch Files in Python

Python launch files compose nodes, parameters, remappings, and included launch files.

```python
# launch/robot.launch.py
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description() -> LaunchDescription:
    pkg = get_package_share_directory("my_robot_py")
    params = os.path.join(pkg, "config", "params.yaml")

    use_sim_time = LaunchConfiguration("use_sim_time")

    return LaunchDescription([
        DeclareLaunchArgument("use_sim_time", default_value="false"),
        Node(
            package="my_robot_py",
            executable="obstacle_stop",
            name="obstacle_stop",
            output="screen",
            parameters=[params, {"use_sim_time": use_sim_time}],
            remappings=[("scan", "/robot/scan"), ("cmd_vel", "/robot/cmd_vel")],
        ),
    ])
```

```bash
ros2 launch my_robot_py robot.launch.py use_sim_time:=true
```

Install launch and config directories through `data_files` in `setup.py` (shown earlier), or they will not be found at runtime.

### Worked Example: Obstacle-Stop Node

The node subscribes to laser scans, publishes velocity commands, and halts the robot when an obstacle is inside a configurable distance. It combines parameters, QoS, timers, and a safety timeout for stale sensor data.

```python
# my_robot_py/obstacle_stop.py
from __future__ import annotations

import math

import rclpy
from geometry_msgs.msg import Twist
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import LaserScan


class ObstacleStop(Node):
    def __init__(self) -> None:
        super().__init__("obstacle_stop")

        self.declare_parameter("stop_distance_m", 0.5)
        self.declare_parameter("cruise_speed_mps", 0.2)
        self.declare_parameter("scan_timeout_s", 0.5)
        self.declare_parameter("control_rate_hz", 20.0)

        self._min_range: float | None = None
        self._last_scan_time = self.get_clock().now()

        self._cmd_pub = self.create_publisher(Twist, "cmd_vel", 10)
        self.create_subscription(LaserScan, "scan", self._on_scan, qos_profile_sensor_data)

        period = 1.0 / self.get_parameter("control_rate_hz").value
        self.create_timer(period, self._control_step)

    def _on_scan(self, msg: LaserScan) -> None:
        valid = [r for r in msg.ranges if math.isfinite(r) and msg.range_min < r < msg.range_max]
        self._min_range = min(valid) if valid else None
        self._last_scan_time = self.get_clock().now()

    def _control_step(self) -> None:
        stop_dist = self.get_parameter("stop_distance_m").value
        timeout = self.get_parameter("scan_timeout_s").value
        speed = self.get_parameter("cruise_speed_mps").value

        age = (self.get_clock().now() - self._last_scan_time).nanoseconds * 1e-9
        stale = age > timeout
        blocked = self._min_range is not None and self._min_range < stop_dist

        cmd = Twist()
        if stale:
            self.get_logger().warn("Scan data stale; stopping", throttle_duration_sec=2.0)
        elif blocked:
            self.get_logger().info(f"Obstacle at {self._min_range:.2f} m; stopping",
                                   throttle_duration_sec=1.0)
        else:
            cmd.linear.x = speed
        self._cmd_pub.publish(cmd)      # a zero Twist commands a stop


def main(args=None) -> None:
    rclpy.init(args=args)
    node = ObstacleStop()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.publish_stop() if hasattr(node, "publish_stop") else None
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Design notes:

- Treating missing or stale sensor data as "stop" implements a fail-safe default. This node is a teaching sketch; a production safety function should be validated, and safety-rated stopping belongs in certified hardware or a safety controller, not solely in a Python node.
- Publishing a zero `Twist` on every cycle continuously reasserts the stop command.
- `throttle_duration_sec` limits log spam from high-rate callbacks.

### Logging

```python
logger = self.get_logger()
logger.debug("verbose detail")
logger.info("normal event")
logger.warn("something odd")
logger.error("failure")
logger.fatal("unrecoverable")

logger.info("once only", once=True)
logger.info("rate limited", throttle_duration_sec=1.0)
logger.info("skip first call", skip_first=True)
```

Set the level at runtime: `ros2 run my_robot_py minimal_node --ros-args --log-level debug`, or per logger: `--log-level my_logger:=warn`.

### Transforms with tf2

Robots express poses in many coordinate frames. `tf2_ros` provides transform broadcasting and lookup.

```python
from geometry_msgs.msg import TransformStamped
from tf2_ros import TransformBroadcaster, Buffer, TransformListener, TransformException
from rclpy.node import Node
from rclpy.time import Time


class FrameDemo(Node):
    def __init__(self) -> None:
        super().__init__("frame_demo")
        self._broadcaster = TransformBroadcaster(self)
        self._buffer = Buffer()
        self._listener = TransformListener(self._buffer, self)
        self.create_timer(0.1, self._tick)

    def _tick(self) -> None:
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = "odom"
        t.child_frame_id = "base_link"
        t.transform.translation.x = 1.0
        t.transform.rotation.w = 1.0
        self._broadcaster.sendTransform(t)

        try:
            tf = self._buffer.lookup_transform("odom", "base_link", Time())
            self.get_logger().info(f"x = {tf.transform.translation.x:.2f}")
        except TransformException as exc:
            self.get_logger().warn(f"lookup failed: {exc}")
```

Passing `Time()` (zero) requests the latest available transform. Keep the `TransformListener` alive as an attribute so it continues receiving `/tf` messages.

### Lifecycle (Managed) Nodes

Managed nodes expose a state machine (`unconfigured`, `inactive`, `active`, `finalized`) so systems can bring components up and down in a controlled order. The `rclpy.lifecycle` module provides `LifecycleNode` with transition callbacks.

```python
import rclpy
from rclpy.lifecycle import Node, State, TransitionCallbackReturn


class ManagedDriver(Node):
    def __init__(self) -> None:
        super().__init__("managed_driver")

    def on_configure(self, state: State) -> TransitionCallbackReturn:
        self.get_logger().info("Opening device")
        return TransitionCallbackReturn.SUCCESS

    def on_activate(self, state: State) -> TransitionCallbackReturn:
        self.get_logger().info("Publishing enabled")
        return super().on_activate(state)

    def on_deactivate(self, state: State) -> TransitionCallbackReturn:
        return super().on_deactivate(state)

    def on_cleanup(self, state: State) -> TransitionCallbackReturn:
        return TransitionCallbackReturn.SUCCESS
```

```bash
ros2 lifecycle set /managed_driver configure
ros2 lifecycle set /managed_driver activate
```

Lifecycle support in `rclpy` has matured across releases; confirm the API surface for your distribution.

### Async/Await Support

`rclpy` futures are awaitable inside coroutines run by the executor:

```python
async def _call_and_use(self):
    result = await self._client.call_async(request)
    self.get_logger().info(f"Got {result}")
```

Register coroutine callbacks (for example a timer or subscription callback declared with `async def`); executors in modern distributions accept coroutine callbacks. Blocking calls inside a coroutine still block the executor thread.

### Composing Python with Other Ecosystem Libraries

- **NumPy/OpenCV:** convert messages with helpers such as `cv_bridge` (`CvBridge().imgmsg_to_cv2(msg, "bgr8")`) for images and `np.frombuffer` for point clouds or raw byte arrays.
- **Third-party message helpers:** `sensor_msgs_py.point_cloud2.read_points` parses `PointCloud2` messages into NumPy structured arrays.
- **Threads:** avoid spawning uncontrolled threads that call `rclpy` APIs; prefer executors and timers. If a background thread is required (for example a GUI), ensure node calls are thread-safe or use a dedicated executor.
- **Performance:** message (de)serialization in Python has overhead for large payloads (images, point clouds); consider zero-copy transport features and C++ components for high-bandwidth paths [performance depends on RMW, message size, and hardware].

### Testing rclpy Code

#### Unit Tests with pytest

Isolate logic from ROS by separating pure functions from node wiring:

```python
# my_robot_py/logic.py
def should_stop(min_range: float | None, stop_distance: float) -> bool:
    return min_range is not None and min_range < stop_distance
```

```python
# test/test_logic.py
from my_robot_py.logic import should_stop

def test_should_stop_when_close():
    assert should_stop(0.3, 0.5)

def test_no_stop_without_data():
    assert not should_stop(None, 0.5)
```

#### Node-Level Tests

```python
import pytest
import rclpy
from geometry_msgs.msg import Twist
from sensor_msgs.msg import LaserScan
from my_robot_py.obstacle_stop import ObstacleStop


@pytest.fixture(scope="module", autouse=True)
def ros_context():
    rclpy.init()
    yield
    rclpy.shutdown()


def test_stops_when_obstacle_close():
    node = ObstacleStop()
    helper = rclpy.create_node("test_helper")
    received: list[Twist] = []
    helper.create_subscription(Twist, "cmd_vel", received.append, 10)
    scan_pub = helper.create_publisher(LaserScan, "scan", 10)

    scan = LaserScan()
    scan.range_min, scan.range_max = 0.1, 10.0
    scan.ranges = [0.2, 3.0, 4.0]

    executor = rclpy.executors.SingleThreadedExecutor()
    executor.add_node(node)
    executor.add_node(helper)

    scan_pub.publish(scan)
    for _ in range(30):
        executor.spin_once(timeout_sec=0.05)

    assert received and received[-1].linear.x == 0.0

    executor.shutdown()
    node.destroy_node()
    helper.destroy_node()
```

Discovery and QoS matching take time; tests that depend on message delivery should spin with a bounded timeout and poll, rather than assume immediate delivery. Note that a `qos_profile_sensor_data` subscriber (used in the node) is compatible with a default `RELIABLE` publisher in the test, because a `BEST_EFFORT` subscriber accepts either.

#### Launch Tests

`launch_testing` starts real nodes and asserts on their behavior and output:

```python
import unittest
import launch
import launch_testing
import launch_testing.actions
import pytest
from launch_ros.actions import Node


@pytest.mark.launch_test
def generate_test_description():
    return launch.LaunchDescription([
        Node(package="my_robot_py", executable="obstacle_stop"),
        launch_testing.actions.ReadyToTest(),
    ])


class TestProcessOutput(unittest.TestCase):
    def test_exit_code_ok(self, proc_info):
        pass
```

Run tests with `colcon test` and view results with `colcon test-result --verbose`. The package template also includes linters (`flake8`, `pep257`, copyright checks) as ament tests.

### Command-Line Introspection Tools

| Command | Purpose |
| --- | --- |
| `ros2 node list` / `ros2 node info /name` | Inspect the node graph |
| `ros2 topic list -t` | Show topics and types |
| `ros2 topic echo /scan` | Print messages |
| `ros2 topic hz /scan` | Measure publish rate |
| `ros2 topic pub /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.1}}"` | Publish manually |
| `ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 1, b: 2}"` | Call a service |
| `ros2 action send_goal /fibonacci example_interfaces/action/Fibonacci "{order: 5}"` | Send an action goal |
| `ros2 param list` | Inspect parameters |
| `ros2 interface show geometry_msgs/msg/Twist` | Show message definition |
| `ros2 bag record -a` / `ros2 bag play file` | Record and replay data |
| `ros2 doctor` | Diagnose setup problems |
| `rqt_graph` | Visualize the computation graph |

### Best Practices

**Key Points**

- Subclass `Node`; keep constructors light and store every publisher, subscriber, timer, and client as an attribute.
- Separate pure logic from ROS wiring so it can be unit-tested without a running graph.
- Use parameters for tunables and validate them in a set-parameters callback.
- Choose QoS deliberately: `qos_profile_sensor_data` for high-rate sensor streams, `RELIABLE`/`TRANSIENT_LOCAL` for configuration-like or latched data.
- Use ROS time (`self.get_clock()`), not `time.time()`, so simulation and bag replay work.
- Never block inside callbacks on a single-threaded executor; use `call_async`, futures, or a multi-threaded executor with appropriate callback groups.
- Design for failure: handle stale data, missing services, and shutdown; send a stop command on exit when controlling actuators.
- Keep heavy computation out of the callback thread (compiled libraries, worker processes, or C++ nodes).
- Use `--symlink-install` during development, and install launch/config files through `data_files`.
- Add type hints and run linters and `mypy` on the package; ROS 2 message classes have limited static typing, so wrap them in typed helper functions where needed.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Forgetting to source the workspace | `ModuleNotFoundError` for packages or messages | Source `install/setup.bash` in each shell |
| Publisher/subscriber QoS mismatch | Silent lack of messages | Inspect with `ros2 topic info --verbose`; match policies |
| Not keeping a reference to a subscription or timer | Callback never fires | Assign to `self._...` |
| Blocking service call inside a callback | Executor deadlock | Use `call_async` or a multi-threaded executor with separate groups |
| `time.sleep` in callbacks | Starves other callbacks | Use timers or a dedicated thread/executor |
| Using wall-clock time | Breaks simulation and replay | Use the node clock and `use_sim_time` |
| Missing `entry_points` or `data_files` | `ros2 run`/`launch` cannot find executables or files | Update `setup.py`, rebuild |
| Undeclared parameters | `ParameterNotDeclaredException` | `declare_parameter` before `get_parameter` |
| Using an incompatible Python interpreter | Import error for `rclpy` C extension | Use the system Python the ROS distribution targets |
| Shared mutable state in a multi-threaded executor | Race conditions | Locks or a mutually exclusive callback group |
| Calling `rclpy.shutdown()` twice | Exceptions on exit | Guard with `rclpy.ok()` |
| Domain ID or network mismatch | Nodes on different machines cannot see each other | Set the same `ROS_DOMAIN_ID` and check DDS/network configuration |

### Conclusion

`rclpy` provides idiomatic Python access to the ROS 2 communication model: topics, services, actions, parameters, timers, transforms, lifecycle nodes, and launch files, all built on a common middleware stack shared with C++. Effective use comes from understanding the executor and callback-group model, choosing QoS profiles that match the data being exchanged, treating time and failure explicitly, and structuring code so that logic is testable outside the ROS graph. Use Python where its productivity matters (behavior, orchestration, tooling, prototyping) and delegate hard real-time or high-bandwidth paths to C++ components or dedicated controllers. API details and defaults differ across ROS 2 distributions, so verify against the documentation for the release you deploy.

**Related Topics**

- ROS 2 Nav2 navigation stack and behavior trees (`py_trees_ros`)
- MoveIt 2 motion planning with Python bindings (`moveit_py`)
- `ros2_control` and hardware interfaces
- Component composition and intra-process communication (rclcpp)
- DDS tuning, discovery, and alternative RMW layers (Cyclone DDS, Fast DDS, Zenoh)
- `ros2 bag` recording, replay, and data analysis
- Simulation with Gazebo and `use_sim_time`
- Real-time Linux and executor performance in ROS 2
- Security in ROS 2 (SROS 2: authentication, encryption, access control)
- Docker and CI pipelines for ROS 2 workspaces