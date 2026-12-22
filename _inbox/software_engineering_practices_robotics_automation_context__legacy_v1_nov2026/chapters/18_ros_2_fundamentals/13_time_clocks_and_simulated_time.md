## Time, Clocks, and Simulated Time


### Overview

Robotic software depends on consistent time: sensor fusion aligns measurements by timestamp, control loops run at fixed periods, transforms are looked up at specific instants, and recorded data must replay as if it were live. ROS 2 provides a **clock abstraction** so the same code can run against wall-clock time on hardware or against a controlled, possibly paused or accelerated, time source in simulation and log replay.

| Concept | Description |
| --- | --- |
| `builtin_interfaces/msg/Time` | Message type for an instant: `int32 sec`, `uint32 nanosec` |
| `builtin_interfaces/msg/Duration` | Message type for a span: `int32 sec`, `uint32 nanosec` |
| `rclcpp::Time` / `rclpy.time.Time` | Client-library instant, bound to a clock type |
| `rclcpp::Duration` / `rclpy.duration.Duration` | Client-library time span |
| Clock | Source of "now": `ROS_TIME`, `SYSTEM_TIME`, or `STEADY_TIME` |
| ROS time | Clock that follows system time, or simulated time when `use_sim_time` is true |
| Simulated time | Time published on `/clock` by a simulator or bag player |
| Timer | Callback scheduled against a clock |
| Rate / Sleep | Loop pacing helpers bound to a clock |

### Clock Types

| Clock type | Source | Monotonic | Affected by system time jumps | Affected by `/clock` | Typical use |
| --- | --- | --- | --- | --- | --- |
| `SYSTEM_TIME` | OS real-time clock (for example, `CLOCK_REALTIME`) | No | Yes (NTP steps, manual changes) | No | Absolute wall-clock timestamps, logging |
| `STEADY_TIME` | OS monotonic clock (for example, `CLOCK_MONOTONIC`) | Yes | No | No | Measuring elapsed time, timeouts, watchdogs |
| `ROS_TIME` | System time by default; `/clock` when `use_sim_time` is true | Not guaranteed | Depends on mode | Yes (when enabled) | Message stamps, timers, `tf2`, anything that must work in simulation and replay |

```mermaid
flowchart TD
    A["Node requests now() on ROS clock"] --> B{"use_sim_time = true?"}
    B -- No --> C["Return system time"]
    B -- Yes --> D["Return latest time received on /clock"]
    D --> E{"Any /clock message received yet?"}
    E -- No --> F["Time is 0 until first message arrives"]
    E -- Yes --> G["Return simulated time"]
```

**Rules of thumb**

- Use **ROS time** for anything that is published, stamped, or synchronized with other nodes.
- Use **steady time** for local durations that must never run backward (timeouts, performance measurement).
- Use **system time** only when an absolute real-world timestamp is explicitly required.
- Do not mix time sources when subtracting: subtracting a ROS time from a system time, or times from different clock types, raises an error in the client libraries.

### Time and Duration Types

#### C++

```cpp
#include "rclcpp/rclcpp.hpp"

// Current time from the node's clock (ROS_TIME by default)
rclcpp::Time now = this->get_clock()->now();
rclcpp::Time now2 = this->now();               // convenience on rclcpp::Node

// Construction
rclcpp::Time t(1700000000, 500000000, RCL_ROS_TIME);   // seconds, nanoseconds, clock type
rclcpp::Duration d = rclcpp::Duration::from_seconds(1.5);
rclcpp::Duration d2(2, 0);                              // 2 s, 0 ns
using namespace std::chrono_literals;
rclcpp::Duration d3(250ms);

// Arithmetic
rclcpp::Time later = now + d;
rclcpp::Duration elapsed = later - now;
double seconds = elapsed.seconds();
int64_t ns = elapsed.nanoseconds();

// Conversions
builtin_interfaces::msg::Time msg_time = now;           // implicit conversion
rclcpp::Time from_msg(msg_time, RCL_ROS_TIME);          // specify the clock type

// Comparison (same clock type required)
if (now < later) { /* ... */ }
```

#### Python

```python
from rclpy.time import Time
from rclpy.duration import Duration
from rclpy.clock import Clock, ClockType

now = node.get_clock().now()                       # rclpy.time.Time
msg_time = now.to_msg()                            # builtin_interfaces/Time
t = Time(seconds=1700000000, nanoseconds=500_000_000)
t_from_msg = Time.from_msg(msg_time)

d = Duration(seconds=1, nanoseconds=500_000_000)
later = now + d
elapsed = later - now                               # Duration
print(elapsed.nanoseconds / 1e9)

steady = Clock(clock_type=ClockType.STEADY_TIME)
t0 = steady.now()
```

#### Key Semantics

| Topic | Behavior |
| --- | --- |
| Time subtraction | `Time - Time` yields `Duration`; both must have the same clock type |
| Time plus Duration | Yields `Time` with the same clock type |
| Zero time | `Time(0)` is a special "unset" or "latest" value in several APIs (notably `tf2`) |
| Negative durations | Allowed for `Duration`; `Time` is non-negative in normal use |
| Precision | Nanosecond resolution in the types; practical resolution depends on the clock |
| Floating-point seconds | Convert with care: double has about 15 to 16 significant digits, so large epoch seconds lose sub-microsecond precision |

### Simulated Time

#### The `use_sim_time` Parameter

Every node declares a `use_sim_time` parameter (default `false`). When it is `true`, the node's ROS clock is driven by messages on the `/clock` topic (`rosgraph_msgs/msg/Clock`) instead of the system clock.

```bash
ros2 run my_pkg my_node --ros-args -p use_sim_time:=true
ros2 param set /my_node use_sim_time true     # generally set at startup; runtime change behavior varies
```

```yaml
/**:
  ros__parameters:
    use_sim_time: true
```

```python
Node(package='my_pkg', executable='my_node',
     parameters=[{'use_sim_time': True}])
```

```python
from launch_ros.actions import SetParameter
GroupAction([SetParameter(name='use_sim_time', value=True), Node(...), Node(...)])
```

[Unverified] Toggling `use_sim_time` at runtime is supported by the clock subscription logic, but existing timers and time-dependent state may behave unexpectedly across a switch; set it at startup.

#### The `/clock` Topic



```
# rosgraph_msgs/msg/Clock
builtin_interfaces/Time clock
```

| Aspect | Detail |
| --- | --- |
| Publisher | The simulator (Gazebo, Isaac Sim, Webots bridges) or `ros2 bag play --clock` |
| QoS | Typically best-effort or sensor-data-like profile; nodes subscribe with a compatible profile |
| Rate | Set by the publisher; determines timer resolution in simulated time |
| Consumers | Every node with `use_sim_time:=true` |

```mermaid
sequenceDiagram
    participant S as Simulator / bag player
    participant T as /clock topic
    participant N1 as Node A (use_sim_time true)
    participant N2 as Node B (use_sim_time true)
    S->>T: publish Clock(t = 10.000)
    T->>N1: update ROS clock to 10.000
    T->>N2: update ROS clock to 10.000
    N1->>N1: timers with 10 Hz period fire against sim time
    S->>T: publish Clock(t = 10.100)
    T->>N1: update ROS clock to 10.100
    T->>N2: update ROS clock to 10.100
```

#### Publishing `/clock` from Your Own Code

```cpp
#include "rosgraph_msgs/msg/clock.hpp"

class SimClock : public rclcpp::Node
{
public:
  SimClock() : Node("sim_clock")
  {
    pub_ = create_publisher<rosgraph_msgs::msg::Clock>("/clock", rclcpp::ClockQoS());
    // Wall timer: the clock publisher itself must not use sim time
    timer_ = create_wall_timer(std::chrono::milliseconds(10), [this]() {
      sim_ns_ += 10'000'000;                       // advance 10 ms per tick (real-time factor 1.0)
      rosgraph_msgs::msg::Clock msg;
      msg.clock.sec = static_cast<int32_t>(sim_ns_ / 1'000'000'000LL);
      msg.clock.nanosec = static_cast<uint32_t>(sim_ns_ % 1'000'000'000LL);
      pub_->publish(msg);
    });
  }
private:
  int64_t sim_ns_{0};
  rclcpp::Publisher<rosgraph_msgs::msg::Clock>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

The node that publishes `/clock` must itself run on wall time (and use wall timers), otherwise it would depend on its own output.

#### Behavior Guarantees and Caveats

| Topic | Behavior |
| --- | --- |
| Before the first `/clock` message | `now()` returns 0 [Unverified: exact behavior (zero versus system time) can vary by distribution] |
| Time going backward | A jump back (for example, simulation reset or bag loop) triggers **time jump callbacks**; timers may be reset |
| Timers | Created on the node's ROS clock, so they follow simulated time; pausing `/clock` pauses timers |
| Wall timers | `create_wall_timer` in C++ uses the steady clock and ignores sim time |
| Sleeping | `rclcpp::Rate` and `Clock::sleep_for` use the clock they were created with |
| Real-time factor | Simulated seconds per wall second; any value including less than 1 (slow), more than 1 (fast), or 0 (paused) |
| Multi-machine systems | All participants must agree on `use_sim_time`; one node on sim time and another on system time produce inconsistent stamps |

### Timers, Rates, and Sleeping

#### Timers

```cpp
// ROS-time timer (follows use_sim_time)
timer_ = create_timer(std::chrono::milliseconds(100), [this]() { on_tick(); });

// Wall timer (steady clock, unaffected by sim time); use for real-world periodic work
wall_timer_ = create_wall_timer(std::chrono::seconds(1), [this]() { on_heartbeat(); });
```

```python
self.timer = self.create_timer(0.1, self.on_tick)                     # node clock (ROS time)
self.steady_timer = self.create_timer(1.0, self.on_heartbeat,
                                      clock=Clock(clock_type=ClockType.STEADY_TIME))
```

[Unverified] In C++, `create_timer` using the node clock and `create_wall_timer` using the steady clock are the standard pair; the exact overload set differs by distribution.

#### Choosing the Right Timer

| Need | Use |
| --- | --- |
| Control loop or sensor sampling that must follow simulation and bag replay | ROS-time timer |
| Real-world watchdog or hardware polling that must not stop when simulation pauses | Wall (steady) timer |
| Timeout measured against incoming data age | Compare `now()` with message stamps on the same clock |

#### Rate and Sleep

```cpp
rclcpp::Rate rate(50.0);                          // uses the steady clock by default
while (rclcpp::ok()) { step(); rate.sleep(); }

rclcpp::Clock::SharedPtr clock = get_clock();
clock->sleep_for(rclcpp::Duration::from_seconds(0.5));   // respects ROS time when supported
```

```python
rate = node.create_rate(50.0)          # follows node clock; needs a spinning executor in another thread
rate.sleep()
```

Busy loops that call `sleep()` on a rate need the executor to keep spinning elsewhere so `/clock` updates arrive. [Unverified] `rclcpp::Rate` clock semantics (steady versus ROS) and `Clock::sleep_for` support differ across distributions; verify before relying on sim-time-aware sleeping.

### Time in Messages

#### Header Stamps



```
# std_msgs/msg/Header
builtin_interfaces/Time stamp
string frame_id
```

| Convention | Meaning |
| --- | --- |
| `stamp` on sensor data | Time of measurement (acquisition time), not publication time |
| `stamp` on commands | Time the command was generated |
| `stamp` on estimates (for example, odometry, pose) | Time the estimate is valid for |
| Zero stamp | Often treated as "unset" or, in `tf2`, "latest available" |

```cpp
sensor_msgs::msg::Imu imu;
imu.header.stamp = this->now();                 // ROS time, consistent with sim
imu.header.frame_id = "imu_link";
```

Hardware drivers should stamp with the best estimate of the actual acquisition time (hardware timestamp translated to the ROS clock) rather than `now()` at publish time when latency is significant.

#### Computing Message Age and Latency

```cpp
rclcpp::Time stamp(msg->header.stamp, get_clock()->get_clock_type());
rclcpp::Duration age = this->now() - stamp;
if (age > rclcpp::Duration::from_seconds(0.2)) {
  RCLCPP_WARN(get_logger(), "stale data: %.3f s", age.seconds());
}
```

Constructing `rclcpp::Time` from a message stamp defaults to `RCL_SYSTEM_TIME` for some constructors; pass the clock type explicitly (or use the node's clock type) to avoid "can't subtract times with different time sources" errors.

### Time and `tf2`

`tf2` buffers transforms over time and looks them up at specific instants.

```cpp
tf2_ros::Buffer buffer(get_clock());
tf2_ros::TransformListener listener(buffer);

try {
  auto tf = buffer.lookupTransform(
    "map", "base_link", msg->header.stamp,
    tf2::durationFromSec(0.1));                  // wait up to 0.1 s for availability
} catch (const tf2::TransformException & ex) {
  RCLCPP_WARN(get_logger(), "%s", ex.what());
}
```

```python
from tf2_ros import Buffer, TransformListener
buffer = Buffer()
listener = TransformListener(buffer, node)
tf = buffer.lookup_transform('map', 'base_link', Time.from_msg(msg.header.stamp),
                             timeout=Duration(seconds=0.1))
```

| Symptom | Likely cause |
| --- | --- |
| "Lookup would require extrapolation into the future" | Requested stamp is newer than the latest transform; wait, use a timeout, or use `Time(0)` for latest |
| "Lookup would require extrapolation into the past" | Buffer does not hold data that old (default cache about 10 s) or the stamp is wrong |
| Works live but fails in simulation | Nodes disagree on `use_sim_time`, or `/clock` is not running |
| Transforms rejected after bag loop | Time jumped backward; `tf2` clears its buffer on backward jumps (by design) |

All broadcasters and listeners in one system must use the same time source. A broadcaster publishing with system time while a listener uses simulated time will produce extrapolation errors.

### Time Jump Callbacks

ROS clocks can notify code when time jumps (forward or backward, or when switching between ROS time and system time).

```cpp
rcl_jump_threshold_t threshold{};
threshold.on_clock_change = true;
threshold.min_forward.nanoseconds = 1'000'000'000;    // 1 s
threshold.min_backward.nanoseconds = -1'000'000'000;

auto handler = get_clock()->create_jump_callback(
  /*pre_callback=*/[]() {},
  /*post_callback=*/[this](const rcl_time_jump_t & jump) {
    RCLCPP_WARN(get_logger(), "time jumped by %ld ns", jump.delta.nanoseconds);
    reset_filters();
  },
  threshold);
```

```python
from rclpy.clock import JumpThreshold, TimeJump

def post(jump: TimeJump):
    node.get_logger().warn(f'time jump: {jump.delta.nanoseconds} ns')

threshold = JumpThreshold(min_forward=Duration(seconds=1),
                          min_backward=Duration(seconds=-1),
                          on_clock_change=True)
handle = node.get_clock().create_jump_callback(threshold, post_callback=post)
```

Use jump callbacks to reset state that assumes monotonic time: filters, integrators, rate estimators, and message caches. Keep the returned handle alive. [Unverified] Jump-callback API shape differs between distributions.

### Bags and Replay Time

```bash
ros2 bag record -a
ros2 bag play my_bag --clock                 # publish /clock from recorded timestamps
ros2 bag play my_bag --clock --rate 0.5      # half speed
ros2 bag play my_bag --clock 100             # publish /clock at 100 Hz
ros2 bag play my_bag --loop                  # loop; time jumps backward at each loop
ros2 bag play my_bag --start-offset 30       # begin 30 s into the bag
ros2 run my_pkg my_node --ros-args -p use_sim_time:=true
```

| Topic | Detail |
| --- | --- |
| Recorded stamps | Header stamps are preserved from recording; bag receive times are stored separately |
| `--clock` | Makes the player the `/clock` publisher; consumers need `use_sim_time:=true` |
| Without `--clock` | Messages replay on wall time; nodes using sim time will not advance |
| Duplicated data | Do not replay recorded `/clock` and `/tf` alongside live sources that also publish them |
| Rate changes | `--rate` scales playback; `/clock` advances accordingly |

```mermaid
flowchart LR
    B["Bag file<br/>(stamped messages)"] --> P["ros2 bag play --clock"]
    P --> C["/clock"]
    P --> D["Recorded topics<br/>(/scan, /imu, /tf ...)"]
    C --> N["Nodes with use_sim_time=true"]
    D --> N
    N --> O["Outputs stamped with simulated time"]
```

### Simulators and Time

| Simulator | Typical arrangement |
| --- | --- |
| Gazebo (gz sim) | A `ros_gz_bridge` bridges the simulator clock to `/clock`; all ROS nodes set `use_sim_time:=true` |
| Isaac Sim | ROS 2 bridge publishes `/clock` from simulation time |
| Webots | `webots_ros2` driver publishes `/clock` |
| Custom simulator | Publish `/clock` from a wall-clock node, advancing by simulation steps |

[Unverified] Bridge configuration syntax and default behavior vary by simulator and version.

**Lockstep simulation:** if simulated time is advanced only after controllers respond, determinism improves but the architecture must guarantee that all consumers process each step. Otherwise consumers may see `/clock` advance faster than they can compute, causing missed deadlines in simulated time.

### Synchronizing Streams by Time

#### `message_filters`

```python
from message_filters import Subscriber, ApproximateTimeSynchronizer

img_sub = Subscriber(node, Image, 'image')
info_sub = Subscriber(node, CameraInfo, 'camera_info')
sync = ApproximateTimeSynchronizer([img_sub, info_sub], queue_size=10, slop=0.05)
sync.registerCallback(lambda img, info: process(img, info))
```

| Policy | Behavior |
| --- | --- |
| Exact time | Delivers sets with identical stamps |
| Approximate time | Delivers sets whose stamps differ by at most `slop` seconds |

Synchronizers compare **header stamps**, so they work the same in live, simulated, and replayed operation as long as stamps come from a consistent source. Messages with a zero stamp or without a header cannot be synchronized this way (headerless synchronization requires explicit opt-in flags).

#### Time Synchronization Across Machines

In multi-computer robots, `SYSTEM_TIME` must agree across machines.

| Tool | Purpose |
| --- | --- |
| NTP (`chrony`, `ntpd`) | General clock alignment, typically millisecond-level |
| PTP (`linuxptp`, `ptp4l`, `phc2sys`) | Sub-microsecond to microsecond alignment with hardware support |
| Driver-side hardware timestamping | Sensors that stamp in hardware (for example, PTP-synchronized lidar and cameras) |

```bash
chronyc tracking                 # offset and frequency
timedatectl status
```

[Inference] Achievable accuracy depends on hardware support (NICs with PTP timestamping), network conditions, and configuration; measure offsets on the target system.

### Testing Time-Dependent Code

#### Injecting a Controllable Clock

Design components to accept a clock rather than calling the system clock directly.

```cpp
class Watchdog
{
public:
  Watchdog(rclcpp::Clock::SharedPtr clock, rclcpp::Duration timeout)
  : clock_(clock), timeout_(timeout), last_(clock->now()) {}

  void feed() { last_ = clock_->now(); }
  bool expired() const { return (clock_->now() - last_) > timeout_; }

private:
  rclcpp::Clock::SharedPtr clock_;
  rclcpp::Duration timeout_;
  rclcpp::Time last_;
};
```

#### Driving Simulated Time in Unit Tests (Python)

```python
import time
import rclpy
from rclpy.node import Node
from rclpy.parameter import Parameter
from rosgraph_msgs.msg import Clock
from builtin_interfaces.msg import Time as TimeMsg


def test_node_follows_sim_clock():
    rclpy.init()
    node = Node('sim_time_test', parameter_overrides=[
        Parameter('use_sim_time', Parameter.Type.BOOL, True)])
    clock_pub = node.create_publisher(Clock, '/clock', 10)

    def publish_sim(sec):
        msg = Clock()
        msg.clock = TimeMsg(sec=sec, nanosec=0)
        clock_pub.publish(msg)

    # Allow the clock subscription to connect, then publish
    end = time.time() + 3.0
    while time.time() < end and node.get_clock().now().nanoseconds == 0:
        publish_sim(100)
        rclpy.spin_once(node, timeout_sec=0.05)

    assert node.get_clock().now().nanoseconds // 1_000_000_000 == 100

    publish_sim(105)
    end = time.time() + 2.0
    while time.time() < end and node.get_clock().now().nanoseconds // 1_000_000_000 != 105:
        rclpy.spin_once(node, timeout_sec=0.05)
    assert node.get_clock().now().nanoseconds // 1_000_000_000 == 105

    node.destroy_node()
    rclpy.shutdown()
```

#### What to Test

| Case | Expected |
| --- | --- |
| Timers fire at simulated periods when `/clock` advances | Callback count matches simulated elapsed time |
| Timers stop when `/clock` pauses | No callbacks while time is frozen |
| Backward jump | Jump callback fires; filters reset; no crash |
| Mixed clock types | Subtraction raises an error (covered by tests rather than discovered in production) |
| Stale-data logic | Uses the same clock as message stamps |
| `tf2` lookups in replay | Succeed with consistent `use_sim_time` |

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Timers never fire in simulation | `use_sim_time:=true` but `/clock` not published, or QoS mismatch on `/clock` | Start the simulator or `ros2 bag play --clock`; check `ros2 topic info /clock --verbose` |
| One node ignores simulated time | `use_sim_time` not set for that node (parameter is per node) | Set it globally via launch (`SetParameter`) or YAML with `/**` |
| `tf2` extrapolation errors | Time sources disagree between broadcaster and listener, or stamps are stale | Align `use_sim_time`; use timeouts; inspect stamps with `ros2 topic echo --field header.stamp` |
| "Can't subtract times with different time sources" | Mixing `rclcpp::Time` objects with different clock types | Construct times with the node's clock type; use `now()` from one clock |
| Timestamps appear as 1970 | Stamp is zero or sim time near zero | Confirm `/clock` has started; check for unset stamps |
| Control loop runs at wrong speed in simulation | Wall timer used where a ROS-time timer was intended | Use `create_timer` with the node clock |
| Watchdog stops tripping during pause | Watchdog uses sim time | Use steady time for real-world watchdogs |
| Filters blow up after bag loop | Backward time jump not handled | Register jump callbacks and reset state |
| Sub-millisecond errors in time math | Conversion through `double` seconds | Use integer nanoseconds for arithmetic and comparisons |
| Replay plus live data conflict | Duplicate `/tf` or `/clock` publishers | Filter topics during playback (for example, `--topics` or `--remap`) |
| Messages stamped with publish time | Driver uses `now()` after processing delay | Use acquisition time or hardware timestamp |
| Real-time factor above 1 breaks logic | Code assumes wall-clock deadlines | Express deadlines in ROS time, and test at several real-time factors |

### Debugging Workflow

```bash
ros2 topic echo /clock --once
ros2 topic hz /clock
ros2 param get /my_node use_sim_time
ros2 param dump /my_node | grep use_sim_time
ros2 topic echo /scan --field header.stamp --once
ros2 run tf2_ros tf2_echo map base_link
ros2 run tf2_tools view_frames
ros2 topic info /clock --verbose
```

1. Confirm `/clock` exists and advances (if simulation is intended).
2. Confirm every relevant node has `use_sim_time` set consistently.
3. Compare header stamps against the current `/clock` value.
4. Check for time jumps (simulation resets, bag loops) in logs.
5. For multi-machine systems, check offsets with `chronyc tracking` or PTP tools.

### Best Practices

**Key Points**

- Use the node's ROS clock (`get_clock()->now()`) for stamps and timers that must work in live, simulated, and replayed operation.
- Use steady-clock timers and measurements for real-world durations that must not depend on simulation.
- Set `use_sim_time` consistently for all nodes in a system, preferably through a single launch-level `SetParameter` or a wildcard YAML entry.
- Stamp sensor data with acquisition time, not processing or publish time.
- Never mix clock types in arithmetic; carry the clock type with every `Time` object.
- Register time-jump callbacks for components with state that assumes monotonic time.
- Inject clocks into reusable components so tests can control time deterministically.
- Express deadlines and timeouts in a documented clock domain (ROS time or steady time) and stay consistent.
- Keep the `/clock` publisher on wall time, and avoid having multiple `/clock` publishers.
- Synchronize computers with NTP or PTP in multi-machine deployments, and monitor offsets.
- Test at multiple real-time factors, including paused and accelerated simulation.
- Use integer nanoseconds for precise time arithmetic.

### Conclusion

ROS 2 separates the question "what time is it?" from the source of that answer. ROS time follows the system clock on hardware and `/clock` in simulation or replay, which lets the same node code run unchanged in all three settings. Correct behavior depends on choosing the right clock for each purpose (ROS time for stamps and synchronized timers, steady time for real-world durations), keeping `use_sim_time` consistent across nodes, stamping data at acquisition, and handling time jumps gracefully. Injecting clocks and testing under paused, slowed, and accelerated time makes time-dependent behavior predictable and verifiable.

### Related Topics

- `tf2` buffering, extrapolation, and transform timeouts
- `ros2 bag` recording, playback options, and QoS overrides
- `message_filters` and sensor synchronization strategies
- PTP/NTP configuration and hardware timestamping for sensors
- Gazebo, Isaac Sim, and other simulator bridges and real-time factor control
- Real-time scheduling, executors, and timer behavior under load
- Lockstep and deterministic simulation architectures
- `ros2_tracing` for latency and timing analysis
- Filter design with variable or irregular time steps
- Lifecycle nodes and time-dependent bring-up sequencing