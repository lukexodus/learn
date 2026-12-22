## Migration Strategies Between Frameworks


### Prerequisites

Every strategy below is a different way of moving an **interface boundary**, so the vocabulary comes first. We start with a concrete analogy, then extract the principles.

**Analogy: moving house.** The furniture is your algorithms (path planning, state estimation, control laws). The wiring and plumbing is the framework: its APIs, build system, and communication layer. A migration keeps the furniture and rewires the house. The bridge is an extension cord that lets rooms in the old house talk to rooms in the new house while the move is underway.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Framework | Libraries, conventions, and tools used to structure robot software | ROS 1, ROS 2, OROCOS, YARP, OpenRTM |
| Middleware | The communication layer that moves data between processes | TCPROS (ROS 1), DDS via an RMW layer (ROS 2), Zenoh |
| Component model | The unit of deployment and composition | ROS node, nodelet, ROS 2 composable node, OROCOS TaskContext |
| Interface contract | Message types, services, actions, plus unwritten semantics (units, frames, rates) | `sensor_msgs/Image` at 30 Hz in `camera_optical_frame` |
| Coupling | How much business logic depends on framework APIs | A PID class that includes `ros/ros.h` is highly coupled |
| Bridge (gateway) | A process that translates between two middlewares at runtime | `ros1_bridge` |
| Adapter | Code that connects framework-independent logic to a specific framework | A thin ROS 2 node wrapping a pure C++ controller |

**Key Points**

- A framework migration changes four things: the API (code), the build system, the communication semantics (discovery, QoS, timing), and the tooling (launch, logging, bags, simulation).
- Most migration failures come from semantic differences, not syntax. Code that compiles and publishes the right message type can still behave differently.
- The more logic sits behind a framework-independent boundary, the cheaper every future migration becomes.

### Why Migrations Happen

- **End of support.** ROS 1 Noetic reached end-of-life in May 2025, and Gazebo Classic reached end-of-life in January 2025. Check REP 2000 for the current ROS 2 distribution support matrix.
- **Real-time and determinism needs.** These include executor control, lifecycle management, and `ros2_control`.
- **Security.** Examples are DDS-Security and SROS2.
- **Multi-robot and networking.** Examples are discovery without a central master and configurable transports.
- **Certification and process requirements.** Examples are traceable builds and managed lifecycles.
- **Vendor or licensing constraints.** A proprietary framework may be replaced with an open one.
- **Ecosystem gravity.** Navigation, manipulation, and perception stacks move to ROS 2-first development (Nav2, MoveIt 2).

### Common Source and Target Pairs

| Source | Target | Typical drivers | Typical approach |
| --- | --- | --- | --- |
| ROS 1 | ROS 2 | EOL, real-time, security, multi-robot | Incremental with `ros1_bridge`, or dual-stack single-source |
| Gazebo Classic | Gazebo (modern) | EOL, rendering and physics | Port SDF worlds and plugins, then replace the ROS integration layer |
| `ros_control` | `ros2_control` | Lifecycle hardware interfaces | Rewrite the hardware interface plugin and re-tune controllers |
| MoveIt 1 / `move_base` | MoveIt 2 / Nav2 | Maintained ecosystem | Re-configure behavior and planners, not just recompile |
| OROCOS RTT, YARP, OpenRTM, Player | ROS 2 | Community, tooling | Adapter layer, then component-by-component replacement |
| Vendor or PLC-centric stack | ROS 2 plus gateway | Open ecosystem, flexibility | Keep safety and real-time loops on the controller, migrate supervision layers |
| ROS 2 distro A | ROS 2 distro B | LTS rollover | Mostly API deprecation work, but RMW and QoS defaults can change |

### Step 0: Inventory and Coupling Analysis

Do not choose a strategy before measuring. Three artifacts are needed: a package dependency graph, a framework coupling map, and an interface catalog.

**Coupling ratio.** For a package $i$, define

$$c_i = \frac{L_{fw,i}}{L_{total,i}}$$

where $L_{fw,i}$ is the number of lines (or files) touching framework APIs and $L_{total,i}$ is the total. A low $c_i$ means most code is portable. A high $c_i$ means the package is effectively a framework adapter.

**Example: quick coupling scan (ROS 1 codebase).**

```bash
# Files that reference ROS 1 APIs
grep -rlE "ros/ros\.h|ros::|rospy|dynamic_reconfigure|actionlib|nodelet" src/ \
| wc -l

# Total source files
find src/ -type f \( -name "*.cpp" -o -name "*.hpp" -o -name "*.py" \) | wc -l
```

**Example: compute migration waves from the package dependency graph.** Packages with no local dependencies migrate first. A package can only migrate after the local packages it depends on.

```python
#!/usr/bin/env python3
"""Compute migration waves from package.xml files in a workspace."""
import sys
import pathlib
import xml.etree.ElementTree as ET

DEP_TAGS = {"depend", "build_depend", "build_export_depend", "exec_depend", "buildtool_depend"}

def load_packages(root: pathlib.Path) -> dict[str, set[str]]:
    pkgs: dict[str, set[str]] = {}
    for xml in root.rglob("package.xml"):
        tree = ET.parse(xml).getroot()
        name = tree.findtext("name")
        deps = {e.text.strip() for e in tree if e.tag in DEP_TAGS and e.text}
        pkgs[name] = deps
    names = set(pkgs)
    return {n: d & names for n, d in pkgs.items()}  # keep only local deps

def waves(graph: dict[str, set[str]]) -> dict[str, int]:
    level: dict[str, int] = {}
    visiting: set[str] = set()

    def visit(n: str) -> int:
        if n in level:
            return level[n]
        if n in visiting:
            raise RuntimeError(f"Dependency cycle through {n}")
        visiting.add(n)
        level[n] = 0 if not graph[n] else 1 + max(visit(d) for d in graph[n])
        visiting.discard(n)
        return level[n]

    for n in graph:
        visit(n)
    return level

if __name__ == "__main__":
    g = load_packages(pathlib.Path(sys.argv[1]))
    lv = waves(g)
    for w in range(max(lv.values()) + 1):
        print(f"Wave {w}: {sorted(n for n, l in lv.items() if l == w)}")
```

**Output** (illustrative):

```text
Wave 0: ['my_msgs', 'pid_core']
Wave 1: ['camera_driver', 'hw_driver', 'pid_node']
Wave 2: ['perception', 'controller_bringup']
Wave 3: ['planner']
```

Note that the dependency graph is not the runtime data-flow graph. Packages with no build dependency on each other can still exchange topics at runtime, so build the runtime graph too (for example with `rosnode`/`rostopic` introspection or `ros2 node info`, plus launch files).

### Architectural Foundation: Core, Ports, Adapters

The single most valuable investment is separating **framework-independent core logic** from **thin framework adapters** (the "ports and adapters" or hexagonal pattern). The core contains algorithms and state machines and has no middleware includes. The adapter handles subscriptions, publishers, parameters, and timing, and calls into the core.

**Example: framework-free core.**

```cpp
// core/pid_controller.hpp -- no middleware includes
#pragma once
#include <algorithm>

namespace core {

struct PidGains {
  double kp{1.0}, ki{0.0}, kd{0.0};
  double i_min{-1.0}, i_max{1.0};
  double out_min{-1.0}, out_max{1.0};
};

class PidController {
public:
  explicit PidController(PidGains g) : g_(g) {}

  double update(double setpoint, double measurement, double dt) {
    const double err = setpoint - measurement;
    integral_ = std::clamp(integral_ + err * dt, g_.i_min, g_.i_max);
    const double deriv = (dt > 0.0) ? (err - prev_err_) / dt : 0.0;
    prev_err_ = err;
    return std::clamp(g_.kp * err + g_.ki * integral_ + g_.kd * deriv,
                      g_.out_min, g_.out_max);
  }

  void reset() { integral_ = 0.0; prev_err_ = 0.0; }

private:
  PidGains g_;
  double integral_{0.0};
  double prev_err_{0.0};
};

}  // namespace core
```

**Example: ROS 1 adapter.**

```cpp
#include <ros/ros.h>
#include <std_msgs/Float64.h>
#include "core/pid_controller.hpp"

class PidNodeRos1 {
public:
  PidNodeRos1(ros::NodeHandle& nh, ros::NodeHandle& pnh)
  : pid_(loadGains(pnh)), setpoint_(pnh.param("setpoint", 0.0)) {
    sub_ = nh.subscribe("measurement", 10, &PidNodeRos1::onMeasurement, this);
    pub_ = nh.advertise<std_msgs::Float64>("command", 10);
  }

private:
  static core::PidGains loadGains(ros::NodeHandle& pnh) {
    core::PidGains g;
    pnh.param("kp", g.kp, 1.0);
    pnh.param("ki", g.ki, 0.0);
    pnh.param("kd", g.kd, 0.0);
    return g;
  }

  void onMeasurement(const std_msgs::Float64::ConstPtr& msg) {
    const ros::Time now = ros::Time::now();
    const double dt = last_.isZero() ? 0.0 : (now - last_).toSec();
    last_ = now;
    std_msgs::Float64 out;
    out.data = pid_.update(setpoint_, msg->data, dt);
    pub_.publish(out);
  }

  core::PidController pid_;
  double setpoint_;
  ros::Time last_;
  ros::Subscriber sub_;
  ros::Publisher pub_;
};

int main(int argc, char** argv) {
  ros::init(argc, argv, "pid_node");
  ros::NodeHandle nh, pnh("~");
  PidNodeRos1 node(nh, pnh);
  ros::spin();
}
```

**Example: ROS 2 adapter (as a composable node).**

```cpp
#include <rclcpp/rclcpp.hpp>
#include <rclcpp_components/register_node_macro.hpp>
#include <std_msgs/msg/float64.hpp>
#include "core/pid_controller.hpp"

class PidNodeRos2 : public rclcpp::Node {
public:
  explicit PidNodeRos2(const rclcpp::NodeOptions& options)
  : rclcpp::Node("pid_node", options) {
    core::PidGains g;
    g.kp = declare_parameter("kp", 1.0);
    g.ki = declare_parameter("ki", 0.0);
    g.kd = declare_parameter("kd", 0.0);
    setpoint_ = declare_parameter("setpoint", 0.0);
    pid_ = std::make_unique<core::PidController>(g);

    sub_ = create_subscription<std_msgs::msg::Float64>(
      "measurement", rclcpp::SensorDataQoS(),
      [this](std_msgs::msg::Float64::ConstSharedPtr msg) { onMeasurement(*msg); });
    pub_ = create_publisher<std_msgs::msg::Float64>("command", 10);
  }

private:
  void onMeasurement(const std_msgs::msg::Float64& msg) {
    const rclcpp::Time now = get_clock()->now();
    const double dt = (last_.nanoseconds() == 0) ? 0.0 : (now - last_).seconds();
    last_ = now;
    std_msgs::msg::Float64 out;
    out.data = pid_->update(setpoint_, msg.data, dt);
    pub_->publish(out);
  }

  std::unique_ptr<core::PidController> pid_;
  double setpoint_{0.0};
  rclcpp::Time last_{0, 0, RCL_ROS_TIME};
  rclcpp::Subscription<std_msgs::msg::Float64>::SharedPtr sub_;
  rclcpp::Publisher<std_msgs::msg::Float64>::SharedPtr pub_;
};

RCLCPP_COMPONENTS_REGISTER_NODE(PidNodeRos2)
```

**Key Points**

- The `core::PidController` file is identical in both stacks. Only the adapter changes.
- If your legacy code mixes algorithms and framework calls, the first migration task is refactoring the code into core and adapter. It can be done entirely within the old framework, so it carries no migration risk.
- Core libraries can be unit-tested without a middleware, which gives a stable regression baseline across the migration.

### Strategy Catalogue

**1. Big-bang rewrite.** Stop feature work, port everything, switch once.

- Pros: no bridge, no dual maintenance, clean end state.
- Cons: long period with no deployable system, integration risk concentrated at the end, hard to roll back.
- Fit: small codebases, prototypes, research platforms, low safety criticality.

**2. Incremental migration with a bridge (strangler fig).** New-framework components gradually replace old ones. A bridge carries traffic across the boundary until nothing remains on the old side. Progress can be tracked as

$$m(t) = \frac{N_{migrated}(t)}{N_{total}}$$

The bridge is retired when $m(t) = 1$.

- Pros: the system stays runnable, risk is spread out, rollback is per component.
- Cons: bridge overhead, semantic mismatches at the boundary, two toolchains running at once.
- Fit: large or production systems.

**3. Dual-stack single-source packages.** One source tree builds under both frameworks using conditional build files and a thin compatibility layer. This is useful when you must keep shipping on the old stack while validating the new one. Its main cost is conditional complexity, so it is usually a transitional tactic.

**4. Adapter and anti-corruption layer.** All framework access goes through your own interfaces (for example a `Transport` or `ParameterStore` abstraction). Migration means writing a new implementation of those interfaces. This costs more upfront, but it makes this and future migrations cheap.

**5. Shadow mode (parallel run).** The new stack runs alongside the old one, consumes the same inputs, and has its outputs compared but not actuated. It is a verification technique that combines with strategies 2 to 4.

**6. Containerized side-by-side deployment.** Each stack runs in its own container with an explicit boundary, which isolates the OS and dependency requirements of each framework. This is often needed when the old and new stacks target different OS releases.

| Strategy | Risk | Upfront cost | Duration to first deployable | Rollback ease | Bridge needed |
| --- | --- | --- | --- | --- | --- |
| Big-bang | High | Medium | Long | Hard | No |
| Incremental + bridge | Low–Medium | Medium | Short | Easy | Yes |
| Dual-stack single-source | Medium | Medium–High | Medium | Easy | Optional |
| Adapter / ACL | Low | High | Medium | Easy | Optional |
| Shadow mode | Low | Medium | Adds time | Easy | Often |
| Containerized side-by-side | Low–Medium | Medium | Short | Easy | Yes |

**Decision flow.**

```mermaid
flowchart TD
    A["Inventory and coupling analysis"] --> B{"System size and risk tolerance"}
    B -->|"Small, low criticality"| C["Big-bang rewrite"]
    B -->|"Large or safety-relevant"| D{"Can the system be partitioned at message boundaries?"}
    D -->|"Yes"| E["Incremental: strangler fig plus bridge"]
    D -->|"No, tightly coupled"| F["Refactor to core and adapters first"]
    F --> E
    E --> G["Shadow mode or parallel run"]
    G --> H{"Parity metrics met?"}
    H -->|"No"| I["Fix and iterate"]
    I --> G
    H -->|"Yes"| J["Cut over and decommission bridge"]
    C --> K["Validate against recorded data"]
    K --> J
```

### Choosing the Migration Order

Two heuristics are commonly combined: dependency order (migrate leaves first) and **minimum boundary cost**.

Let $G=(V,E)$ be the runtime data-flow graph, with edge weight $w_{uv}$ equal to the bandwidth (or criticality) of the topic from node $u$ to node $v$. For a set $S$ of migrated nodes, the bridged traffic is the weighted cut

$$\text{cut}(S) = \sum_{(u,v)\in E,\; u\in S,\; v\notin S} w_{uv} \;+\; \sum_{(u,v)\in E,\; u\notin S,\; v\in S} w_{uv}$$

A good migration unit is a set of nodes with a small cut. Intuitively, it is a cluster that talks mostly to itself.

**Example: mobile manipulator (illustrative numbers).**

| Edge | Payload | Rate | Bandwidth $w$ |
| --- | --- | --- | --- |
| `camera_driver` → `perception` | 640×480 RGB8 image (921,600 B) | 30 Hz | $921600 \times 30 \approx 27.6$ MB/s |
| `perception` → `planner` | object poses | 10 Hz | ≈ 0.05 MB/s |
| `planner` → `controller` | trajectory | 5 Hz | ≈ 0.01 MB/s |
| `controller` ↔ `hw_driver` | commands and joint states | 100 Hz | ≈ 0.01 MB/s |

Candidate migration sets:

- $S=\{\texttt{perception}\}$: cut is $27.6 + 0.05 \approx 27.65$ MB/s. This is a poor choice because it bridges the camera stream.
- $S=\{\texttt{camera\_driver},\texttt{perception}\}$: cut is only $0.05$ MB/s. This is a good first unit.
- $S=\{\texttt{controller},\texttt{hw\_driver}\}$: cut is $0.01$ MB/s. This is also a good unit, and the right choice if you want `ros2_control` early.

**Bridge cost model.** End-to-end latency across a bridge is roughly additive:

$$L_{e2e} = L_{pub} + L_{ser,1} + L_{bridge} + L_{ser,2} + L_{sub}$$

where $L_{ser,1}$ and $L_{ser,2}$ are the serialization and deserialization costs on each side. [Inference] Large messages such as images and point clouds are likely to dominate bridge cost because of extra copies and serialization, based on general serialization behavior rather than a benchmark. Measure on your own hardware and message sizes before committing to a boundary.

**Effort estimation heuristic.** [Inference] An illustrative planning model, not an empirical law:

$$E = \sum_i s_i\,(1 + \alpha c_i)\,(1 + \beta r_i) \;+\; E_{bridge} \;+\; E_{test}$$

Here $s_i$ is size (for example KLOC), $c_i$ is the coupling ratio from Step 0, $r_i$ is a risk score in $[0,1]$ (safety relevance, real-time sensitivity), and $\alpha$, $\beta$ are weights you calibrate from your own history.

### Bridging Mechanics

(Raw SVG source follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" font-family="Helvetica, Arial, sans-serif">
<title>Dual-Stack Bridge Topology (svg_diagram)</title>
<rect width="800" height="370" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Dual-Stack Bridge Topology (svg_diagram)</text>
<rect x="10" y="50" width="230" height="280" rx="10" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="125" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#7b241c">Legacy stack (ROS 1)</text>
<rect x="30" y="95" width="190" height="40" rx="6" fill="#ffffff" stroke="#c0392b" />
<text x="125" y="120" text-anchor="middle" font-size="13" fill="#111111">roscore (master)</text>
<rect x="30" y="155" width="190" height="40" rx="6" fill="#ffffff" stroke="#c0392b" />
<text x="125" y="180" text-anchor="middle" font-size="13" fill="#111111">camera_driver (not migrated)</text>
<rect x="30" y="215" width="190" height="40" rx="6" fill="#ffffff" stroke="#c0392b" />
<text x="125" y="240" text-anchor="middle" font-size="13" fill="#111111">legacy_planner</text>
<rect x="30" y="275" width="190" height="40" rx="6" fill="#ffffff" stroke="#c0392b" />
<text x="125" y="300" text-anchor="middle" font-size="13" fill="#111111">dynamic_reconfigure tools</text>
<rect x="300" y="120" width="200" height="140" rx="10" fill="#fef9e7" stroke="#b7950b" stroke-width="2" />
<text x="400" y="145" text-anchor="middle" font-size="14" font-weight="bold" fill="#7d6608">Bridge / Adapter layer</text>
<text x="400" y="175" text-anchor="middle" font-size="12" fill="#111111">message type mapping</text>
<text x="400" y="195" text-anchor="middle" font-size="12" fill="#111111">QoS mapping (latched, depth)</text>
<text x="400" y="215" text-anchor="middle" font-size="12" fill="#111111">topic and namespace remap</text>
<text x="400" y="235" text-anchor="middle" font-size="12" fill="#111111">rate limiting / filtering</text>
<line x1="240" y1="190" x2="300" y2="190" stroke="#333333" stroke-width="2" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<text x="270" y="180" text-anchor="middle" font-size="10" fill="#111111">TCPROS</text>
<line x1="500" y1="190" x2="560" y2="190" stroke="#333333" stroke-width="2" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<text x="530" y="180" text-anchor="middle" font-size="10" fill="#111111">DDS/RMW</text>
<rect x="560" y="50" width="230" height="280" rx="10" fill="#eafaf1" stroke="#1e8449" stroke-width="2" />
<text x="675" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#145a32">Target stack (ROS 2)</text>
<rect x="580" y="95" width="190" height="40" rx="6" fill="#ffffff" stroke="#1e8449" />
<text x="675" y="120" text-anchor="middle" font-size="13" fill="#111111">ros2_control (migrated)</text>
<rect x="580" y="155" width="190" height="40" rx="6" fill="#ffffff" stroke="#1e8449" />
<text x="675" y="180" text-anchor="middle" font-size="13" fill="#111111">new_perception</text>
<rect x="580" y="215" width="190" height="40" rx="6" fill="#ffffff" stroke="#1e8449" />
<text x="675" y="240" text-anchor="middle" font-size="13" fill="#111111">Nav2 / new planner</text>
<rect x="580" y="275" width="190" height="40" rx="6" fill="#ffffff" stroke="#1e8449" />
<text x="675" y="300" text-anchor="middle" font-size="13" fill="#111111">lifecycle manager</text>

<text x="400" y="352" text-anchor="middle" font-size="11" fill="`#333333`">Migration moves nodes from left to right until the bridge carries no traffic.</text>

</svg>

**Using `ros1_bridge`.** The bridge links ROS 1 and ROS 2 topics and services. It runs in an environment where both distributions are sourced, with ROS 1 sourced first and ROS 2 second.

```bash
# Terminal 1: legacy ROS 1 master
source /opt/ros/noetic/setup.bash
roscore

# Terminal 2: bridge (both environments sourced)
source /opt/ros/noetic/setup.bash
source /opt/ros/<ros2_distro>/setup.bash
export ROS_MASTER_URI=http://localhost:11311
ros2 run ros1_bridge dynamic_bridge --bridge-all-topics
```

Notes on behavior (behavior may vary by distribution and bridge version):

- Type names differ by convention: ROS 1 `std_msgs/String` corresponds to ROS 2 `std_msgs/msg/String`.
- Standard message packages are mapped automatically. Custom messages need the bridge built from source in a workspace containing both the ROS 1 and ROS 2 versions of the message package, plus mapping rules where names or fields differ.
- [Unverified] The stock bridge is generally documented as covering topics and services, not actions. Verify this for your distribution. If actions are not bridged, migrate an action client and its server in the same step.
- [Unverified] Because Noetic targets Ubuntu 20.04, pairing it with newer ROS 2 distributions that target newer Ubuntu releases may require containers or source builds. Check the `ros1_bridge` README and available container images for your specific pairing.
- For selective bridging, `parameter_bridge` takes a YAML list of topics and services. The format is version-dependent, so consult the README for your distribution.

```yaml
topics:
  - topic: /command
    type: std_msgs/msg/Float64
    queue_size: 10
```

**QoS translation.** ROS 1 has no QoS profiles, only queue sizes and latching. ROS 2 endpoints must have compatible QoS or they silently fail to connect. The offered QoS of a publisher must be at least as strong as the requested QoS of the subscriber.

| ROS 1 behavior | ROS 2 equivalent | Notes |
| --- | --- | --- |
| Default reliable TCP stream | `RELIABLE`, `VOLATILE`, `KEEP_LAST` | Default for most topics |
| `latch=true` publisher | `RELIABLE` + `TRANSIENT_LOCAL`, depth 1 | Used for maps, static transforms |
| High-rate lossy sensors | `SensorDataQoS` (`BEST_EFFORT`, shallow depth) | Mismatch with a `RELIABLE` subscriber is a classic silent failure |
| Queue size | `KEEP_LAST` with `depth` | Not identical in behavior under load |

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy

latched_equivalent = QoSProfile(
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
)
```

**Bridge design rules.**

1. Do not bridge high-bandwidth streams unless you have measured the cost. Co-locate producer and consumers on the same side (see the cut analysis above).
2. Keep the boundary at stable message contracts, not internal implementation topics.
3. Bridge in one direction where possible to avoid feedback loops.
4. Namespace and remap bridged topics so a node never sees the same data twice from both stacks.
5. Run the bridge as a monitored process. It is a single point of failure for every flow crossing it.

### Concept Mapping: ROS 1 to ROS 2

| ROS 1 | ROS 2 | Migration note |
| --- | --- | --- |
| `roscore` / master | Decentralized discovery (DDS), `ROS_DOMAIN_ID` | No central process. Discovery behavior depends on the RMW |
| catkin, `catkin_make` | ament, `colcon build` | Rewrite build files |
| `rospy` / `roscpp` | `rclpy` / `rclcpp` | Nodes become classes by convention |
| Parameter server (global) | Per-node declared parameters | Parameters live in and belong to a node |
| `dynamic_reconfigure` | Parameter callbacks (`add_on_set_parameters_callback`) | Validate in the callback |
| Nodelets | Composable nodes, intra-process communication | Zero-copy needs matching QoS and unique-pointer publishing |
| `actionlib` | `rclcpp_action` / `rclpy.action` | Different semantics and states |
| `.launch` XML | Python, XML, or YAML launch | Python launch is the most expressive |
| `tf` / `tf2` | `tf2_ros` | `/tf_static` uses a latched-like QoS |
| `rosbag` | `rosbag2` | Convert with a tool such as `rosbags-convert` |
| `rospy.Time` | `builtin_interfaces/msg/Time`, `rclcpp::Time` | `Header.seq` was removed |
| `ros_control` | `ros2_control` | Hardware interfaces are lifecycle-managed |

**Message definition changes.** ROS 2 message definitions are stricter:

- Field names must be lowercase with underscores.
- `time` and `duration` primitives become `builtin_interfaces/Time` and `builtin_interfaces/Duration`.
- `Header.seq` no longer exists.
- Generated types live in a `msg` (or `srv`, `action`) namespace.

**Example: Python node, ROS 1 to ROS 2.**

ROS 1:

```python
#!/usr/bin/env python3
import rospy
from std_msgs.msg import String

def cb(msg):
    rospy.loginfo("heard: %s", msg.data)

rospy.init_node("listener")
rospy.Subscriber("chatter", String, cb)
rospy.spin()
```

ROS 2:

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class Listener(Node):
    def __init__(self):
        super().__init__("listener")
        self.create_subscription(String, "chatter", self.cb, 10)

    def cb(self, msg):
        self.get_logger().info(f"heard: {msg.data}")

def main():
    rclpy.init()
    node = Listener()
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

**Example: CMake, catkin to ament.**

```cmake
# ROS 1 (catkin)
cmake_minimum_required(VERSION 3.0.2)
project(my_pkg)
find_package(catkin REQUIRED COMPONENTS roscpp std_msgs)
catkin_package(CATKIN_DEPENDS roscpp std_msgs)
include_directories(${catkin_INCLUDE_DIRS})
add_executable(my_node src/my_node.cpp)
target_link_libraries(my_node ${catkin_LIBRARIES})
install(TARGETS my_node RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION})
```

```cmake
# ROS 2 (ament_cmake)
cmake_minimum_required(VERSION 3.8)
project(my_pkg)
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
add_executable(my_node src/my_node.cpp)
ament_target_dependencies(my_node rclcpp std_msgs)
install(TARGETS my_node DESTINATION lib/${PROJECT_NAME})
ament_package()
```

[Unverified] In recent distributions, `ament_target_dependencies` is being deprecated in favor of linking imported targets directly, for example `target_link_libraries(my_node PUBLIC rclcpp::rclcpp ${std_msgs_TARGETS})`. This is version-dependent, so check your distribution's documentation.

**Example: dual-stack `package.xml` (format 3 conditions).** One manifest can serve both stacks, selected by the `ROS_VERSION` environment variable (1 or 2).

```xml
<?xml version="1.0"?>
<package format="3">
  <name>pid_node</name>
  <version>1.0.0</version>
  <description>PID node with a framework-independent core</description>
  <maintainer email="dev@example.com">Dev</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend condition="$ROS_VERSION == 1">catkin</buildtool_depend>
  <buildtool_depend condition="$ROS_VERSION == 2">ament_cmake</buildtool_depend>

  <depend condition="$ROS_VERSION == 1">roscpp</depend>
  <depend condition="$ROS_VERSION == 2">rclcpp</depend>
  <depend condition="$ROS_VERSION == 2">rclcpp_components</depend>
  <depend>std_msgs</depend>

  <export>
    <build_type condition="$ROS_VERSION == 1">catkin</build_type>
    <build_type condition="$ROS_VERSION == 2">ament_cmake</build_type>
  </export>
</package>
```

```cmake
# CMakeLists.txt (dual-stack sketch)
cmake_minimum_required(VERSION 3.8)
project(pid_node)

if($ENV{ROS_VERSION} EQUAL 1)
  find_package(catkin REQUIRED COMPONENTS roscpp std_msgs)
  catkin_package()
  include_directories(include ${catkin_INCLUDE_DIRS})
  add_executable(pid_node src/pid_node_ros1.cpp)
  target_link_libraries(pid_node ${catkin_LIBRARIES})
elseif($ENV{ROS_VERSION} EQUAL 2)
  find_package(ament_cmake REQUIRED)
  find_package(rclcpp REQUIRED)
  find_package(rclcpp_components REQUIRED)
  find_package(std_msgs REQUIRED)
  add_library(pid_component SHARED src/pid_node_ros2.cpp)
  target_include_directories(pid_component PUBLIC include)
  ament_target_dependencies(pid_component rclcpp rclcpp_components std_msgs)
  rclcpp_components_register_node(pid_component
    PLUGIN "PidNodeRos2" EXECUTABLE pid_node)
  install(TARGETS pid_component LIBRARY DESTINATION lib)
  ament_package()
endif()
```

**Example: launch file conversion.**

ROS 1:

```xml
<launch>
  <arg name="rate" default="50"/>
  <node pkg="my_pkg" type="my_node" name="my_node" output="screen">
    <param name="rate" value="$(arg rate)"/>
    <remap from="chatter" to="/robot/chatter"/>
  </node>
</launch>
```

ROS 2:

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument("rate", default_value="50"),
        Node(
            package="my_pkg",
            executable="my_node",
            name="my_node",
            output="screen",
            parameters=[{"rate": LaunchConfiguration("rate")}],
            remappings=[("chatter", "/robot/chatter")],
        ),
    ])
```

Parameter values coming from substitutions can arrive as strings and be re-interpreted, so a declared integer parameter may receive an unexpected type. If a type mismatch occurs, wrap the value with `ParameterValue(..., value_type=int)` from `launch_ros.parameter_descriptions`.

**Example: parameter file conversion.**

```yaml
# ROS 1 params.yaml (loaded into the global parameter server)
my_node:
  kp: 1.0
  ki: 0.1
```

```yaml
# ROS 2 params.yaml (scoped to the node)
my_node:
  ros__parameters:
    kp: 1.0
    ki: 0.1
```

### Behavioral Differences That Break Silent Equivalence

Matching message types and rates does not guarantee matching behavior.

**1. Discovery and connection.** ROS 1 connects through a master and direct TCP links. ROS 2 uses DDS discovery (or alternatives, depending on the RMW). Multicast restrictions, firewalls, and large fleets can all change discovery behavior, and behavior varies by RMW implementation.

**2. QoS mismatch is silent.** Incompatible QoS between a publisher and a subscriber results in no connection and, by default, no obvious error. Use `ros2 topic info -v` to inspect endpoint QoS.

**3. Latching versus durability.** A ROS 1 latched topic replays the last message to late subscribers. In ROS 2 this requires `TRANSIENT_LOCAL` on both ends.

**4. Time.** ROS 1 uses a global `use_sim_time` parameter. In ROS 2, `use_sim_time` is a per-node parameter, so one node left on wall time in a simulated system produces inconsistent timestamps.

**5. Executors and deadlock risk.** In ROS 1, a spinner thread pool processes callbacks. In ROS 2, callbacks are scheduled by an executor, and callback groups control concurrency. A synchronous service call inside a callback can deadlock when the executor has no spare thread to process the response. Use asynchronous calls and, where needed, a multi-threaded executor with a reentrant callback group.

**6. Lifecycle.** Hardware-facing components in ROS 2 commonly use managed (lifecycle) nodes with explicit configure, activate, and deactivate transitions. Legacy drivers that start and acquire hardware in their constructor must be restructured.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive : configure
    Inactive --> Active : activate
    Active --> Inactive : deactivate
    Inactive --> Unconfigured : cleanup
    Unconfigured --> Finalized : shutdown
    Inactive --> Finalized : shutdown
    Active --> Finalized : shutdown
```

**7. Real-time properties.** Moving to ROS 2 does not make a system real-time by itself. Real-time behavior depends on the executor, memory allocation in the control loop, OS scheduling, and the RMW. [Inference] A control loop that allocates memory or blocks in its callback will likely show jitter regardless of framework.

**8. Intra-process communication.** Composable nodes in one process can exchange messages without serialization, but only when the publish and subscribe patterns and QoS allow it. Behavior varies by distribution.

### Data, Configuration, and Tooling Migration

**Recorded data.** Keep old recordings useful as regression inputs by converting them.

```bash
pip install rosbags
rosbags-convert --src legacy.bag --dst converted_bag   # flags are version-dependent; check --help
ros2 bag info converted_bag
ros2 bag play converted_bag
```

**Robot description and tooling.**

- URDF and xacro files are largely portable. Re-check mesh paths and plugin names, especially for simulation plugins.
- RViz configurations usually need re-creation or conversion for RViz 2.
- Simulator plugins and world files need porting when the simulator itself changes (for example Gazebo Classic to modern Gazebo).
- Logging, diagnostics, and monitoring tools often rely on ROS 1 specific topics and need replacements or adapters.

### Verification and Cut-over

**Test layers.**

1. **Unit tests** of the framework-free core, identical across stacks.
2. **Contract tests** of message definitions, units, frames, and rates at each interface.
3. **Integration tests** using launch-based testing.
4. **Replay tests** feeding converted recordings through both implementations.
5. **Shadow mode** on the real robot, outputs compared but not actuated.
6. **Hardware-in-the-loop** and staged rollout (single robot, then a canary group, then the fleet).

**Example: parity monitor for shadow mode.**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64

class ParityMonitor(Node):
    def __init__(self):
        super().__init__("parity_monitor")
        self.declare_parameter("tolerance", 1e-3)
        self.tol = self.get_parameter("tolerance").value
        self.legacy = None
        self.errors = []
        self.create_subscription(Float64, "legacy/command", self.on_legacy, 10)
        self.create_subscription(Float64, "new/command", self.on_new, 10)
        self.create_timer(5.0, self.report)

    def on_legacy(self, msg):
        self.legacy = msg.data

    def on_new(self, msg):
        if self.legacy is not None:
            self.errors.append(abs(msg.data - self.legacy))

    def report(self):
        if not self.errors:
            return
        n = len(self.errors)
        ok = sum(e <= self.tol for e in self.errors)
        self.get_logger().info(
            f"samples={n} pass_rate={ok / n:.3f} max_err={max(self.errors):.6f}")
        self.errors.clear()

def main():
    rclpy.init()
    node = ParityMonitor()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()
```

This monitor compares the latest legacy value against each new value, so it is only a first-order check. For stricter comparison, use stamped messages and time-aligned matching, because the two streams are not synchronized.

**Output** (illustrative):

```text
[parity_monitor]: samples=250 pass_rate=0.996 max_err=0.004120
```

**Go/no-go criteria.** Define these before the cut-over from your requirements and safety case, for example a minimum pass rate, maximum latency increase, and zero unexplained actuation differences. The thresholds are project-specific and not universal.

**Rollback and decommissioning.**

- Keep the legacy stack deployable (for example as a container image) until the new stack has run in production for a defined period.
- Make the switch a launch-level or configuration-level selection, not a code change.
- Retire the bridge only after confirming nothing still subscribes through it. Check with introspection tools, not assumptions.
- Remove dual-stack conditionals and compatibility shims as the final cleanup, otherwise they become permanent technical debt.

**Safety note.** In safety-relevant robotic systems, a framework change typically triggers re-verification of the affected functions under the applicable safety standard and safety case. Keep safety-rated functions (for example emergency stop and safety-rated monitoring) on dedicated certified hardware where required, and consult your safety engineering process before migrating anything that supports them.

### Cross-Paradigm Migrations (Non-ROS Sources)

Migrating from a non-ROS framework (OROCOS, YARP, OpenRTM, Player, or a vendor SDK) follows the same pattern with extra work on the interface contract.

1. **Describe the contract in a neutral form.** Write down each interface in an IDL-style definition with units, frames, rates, and ownership, independent of either framework.
2. **Look for existing interoperability.** Some frameworks document interoperability layers with ROS (verify the current status of any layer before relying on it).
3. **Write a gateway process** that speaks both protocols if no interoperability layer exists.
4. **Move the real-time loop last.** Hard real-time control loops are the riskiest part. Keep them in the legacy runtime behind a gateway until the new stack's timing is characterized.

**Example: a minimal transport abstraction (anti-corruption layer).**

```cpp
// transport.hpp -- the only interface application code may use
#pragma once
#include <functional>
#include <string>
#include <vector>
#include <cstdint>

struct Bytes { std::vector<std::uint8_t> data; double stamp_sec; };

class Transport {
public:
  virtual ~Transport() = default;
  virtual void publish(const std::string& channel, const Bytes& payload) = 0;
  virtual void subscribe(const std::string& channel,
                         std::function<void(const Bytes&)> cb) = 0;
};

// Implementations live in separate libraries: Ros1Transport, Ros2Transport, ...
```

This design pays off when more than one future migration is plausible. Its cost is an extra serialization layer and less access to framework-native features such as QoS tuning or zero-copy paths, so use it where portability matters more than peak performance.

### Common Pitfalls

- **Starting with the bridge instead of the inventory.** Without a runtime data-flow graph, you cannot minimize the cut.
- **Bridging high-bandwidth streams.** Image and point-cloud topics across a bridge can saturate the process and add latency.
- **Assuming "builds" means "works".** QoS, time source, and executor behavior can differ silently.
- **Migrating action clients and servers separately** when actions are not bridged.
- **Letting the transition state become permanent.** Set a decommission date for the bridge and for dual-stack conditionals.
- **No baseline.** Without recorded legacy behavior, parity cannot be demonstrated.
- **Forgetting configuration drift.** Parameter files, launch arguments, and URDF plugin names diverge during a long migration.
- **Underestimating the OS and dependency matrix.** The old framework may be pinned to an OS release the new one does not support, which forces containers.

### Migration Checklist

| Phase | Deliverable |
| --- | --- |
| Assess | Package dependency graph, runtime data-flow graph, coupling ratios, interface catalog |
| Decide | Chosen strategy, migration units (small weighted cut), bridge policy, rollback plan |
| Prepare | Core/adapter refactor, converted recordings, dual CI (old and new stack), parity metrics defined |
| Migrate | One unit per iteration: port, unit-test, replay-test, shadow-run, deploy, observe |
| Cut over | Go/no-go review, staged rollout, legacy kept as fallback |
| Clean up | Bridge removed, conditionals removed, documentation and tooling updated |

### Checkpoint Questions

Answer these before moving on. Failing any of them usually signals a missing prerequisite from the primer above.

1. Why is bridging `camera_driver` → `perception` at 27.6 MB/s a worse boundary than bridging `perception` → `planner` at 0.05 MB/s? (Hint: the weighted cut.)
2. A ROS 2 subscriber connects to nothing even though the topic name and type match. What should you check first?
3. What changes when a latched ROS 1 map topic becomes a ROS 2 topic, and on which side must the change be made?
4. Why does separating core logic from adapters reduce risk even before any migration begins?
5. Why is shadow mode safer than a direct cut-over, and what does it not prove?

**Answer key (brief).** (1) The camera stream would cross the bridge continuously, adding serialization cost and latency, while the pose stream is tiny. (2) QoS compatibility, using `ros2 topic info -v`. (3) It needs `RELIABLE` plus `TRANSIENT_LOCAL` on both the publisher and the subscriber. (4) The core can be tested and kept unchanged while only a thin adapter is rewritten, and the refactor happens inside the old framework. (5) The new stack's outputs are checked against the old stack's without actuating them, but it does not prove closed-loop behavior, because the new outputs never affect the plant.

**Conclusion**

Framework migration is mainly an exercise in managing boundaries. Measure coupling and data flow first. Move the boundary in small, low-cut steps, using a bridge only where it is cheap. Verify behavior by replay and shadow mode rather than by compilation. Treat the bridge and dual-stack conditionals as temporary scaffolding with a removal date. Teams that isolate core logic behind thin adapters make this migration safer and every later one cheaper.

**Related Topics**

- Hexagonal architecture and anti-corruption layers for robotics software
- ROS 2 RMW implementations and QoS tuning
- Lifecycle (managed) nodes and `ros2_control` hardware interfaces
- Composable nodes and intra-process communication
- Executors, callback groups, and real-time design
- Rosbag conversion and replay-based regression testing
- Gazebo Classic to modern Gazebo porting
- Multi-robot networking and DDS/Zenoh bridging
- Functional safety and re-verification after software changes