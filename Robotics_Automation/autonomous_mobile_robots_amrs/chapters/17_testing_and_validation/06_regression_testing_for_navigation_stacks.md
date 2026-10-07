## Regression Testing for Navigation Stacks


### Purpose and Scope

A **navigation stack** is the software pipeline that moves an AMR from its current pose to a goal pose. It typically includes localization, perception and costmaps, global planning, local control (trajectory following and obstacle avoidance), behavior orchestration (for example Nav2's **BT Navigator**, which runs a Behavior Tree), and recovery behaviors. **Nav2** is the standard ROS 2 implementation, and examples here use it, but the principles apply to any stack.

**Regression testing** checks that a change to code, parameters, maps, dependencies, or hardware has not degraded behavior that previously worked. Navigation is hard to regression-test because:

- Behavior is **emergent** from many interacting components (a small costmap inflation change can alter path choice, speed, and recovery frequency).
- Execution is **closed-loop**: the robot's actions change its future sensor input.
- Results are **non-deterministic** because of scheduling jitter, sensor noise, DDS timing, and physics-engine variance.
- "Correct" is often a **distribution** (success rate, time, clearance), not a single pass/fail value.

**Key Points**

- A navigation regression is any statistically and practically significant degradation in safety, success, quality, performance, or robustness relative to a trusted baseline.
- A good regression strategy combines a layered test pyramid, a curated scenario catalog, quantitative metrics, statistical gating, and automated triage.
- Because bit-exact reproducibility is rarely achievable in closed-loop simulation, gate on **distributions across seeds**, not on single runs.

---

### Regression Taxonomy

| Category | Example regression | Typical detector |
| --- | --- | --- |
| Safety | Collisions appear, minimum clearance shrinks, velocity limits exceeded | Invariant checks, contact sensor, cmd_vel audit |
| Functional | Robot fails to reach goals in a narrow corridor | Success-rate gate per scenario |
| Quality | Path becomes 20% longer, motion becomes jerky, oscillation near goal | Path efficiency, jerk, cross-track error |
| Localization | Pose drift or kidnapped-robot recovery fails | Absolute Trajectory Error (ATE) vs ground truth |
| Performance | Planner latency doubles, controller misses its 20 Hz deadline | Latency percentiles, loop jitter, CPU/memory |
| Robustness | Sensor dropout or TF delay now causes a stall | Fault-injection scenarios |
| Configuration | A parameter or BT XML edit silently changes behavior | Schema validation, parameter diff, lint |
| Integration | ROS distro, DDS vendor, or simulator upgrade changes timing | Full-suite nightly comparison |

**Change vectors** that should trigger regression runs (a robot's behavior depends on more than source code):

- Source code of planners, controllers, costmap layers, and BT plugins
- `nav2_params.yaml`, BT XML, robot URDF/footprint, and sensor calibration
- Maps and world models
- Dependencies: ROS 2 distro, Nav2 version, DDS middleware, Gazebo version, Eigen/OpenCV/PCL
- Docker base images, kernel and real-time configuration
- Hardware revisions (new LiDAR, new drive controller, new compute module)

---

### Test Pyramid for Navigation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" font-family="Helvetica, Arial, sans-serif">
<rect x="0" y="0" width="760" height="390" rx="10" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="30" text-anchor="middle" font-size="17" font-weight="bold" fill="#111827">Navigation Regression Test Pyramid (svg_diagram)</text>
<polygon points="230,60 270,60 310,116 190,116" fill="#fecaca" stroke="#374151" />
<polygon points="190,116 310,116 350,172 150,172" fill="#fed7aa" stroke="#374151" />
<polygon points="150,172 350,172 390,228 110,228" fill="#fef08a" stroke="#374151" />
<polygon points="110,228 390,228 430,284 70,284" fill="#bbf7d0" stroke="#374151" />
<polygon points="70,284 430,284 470,340 30,340" fill="#bfdbfe" stroke="#374151" />
<text x="250" y="93" text-anchor="middle" font-size="13" fill="#111827">5</text>
<text x="250" y="149" text-anchor="middle" font-size="13" fill="#111827">4</text>
<text x="250" y="205" text-anchor="middle" font-size="13" fill="#111827">3</text>
<text x="250" y="261" text-anchor="middle" font-size="13" fill="#111827">2</text>
<text x="250" y="317" text-anchor="middle" font-size="13" fill="#111827">1</text>
<text x="490" y="84" font-size="13" font-weight="bold" fill="#111827">5. Field canary routes</text>
<text x="490" y="100" font-size="12" fill="#374151">per release, few runs, highest fidelity</text>
<text x="490" y="140" font-size="13" font-weight="bold" fill="#111827">4. Hardware-in-the-loop</text>
<text x="490" y="156" font-size="12" fill="#374151">weekly/release, real sensors and compute</text>
<text x="490" y="196" font-size="13" font-weight="bold" fill="#111827">3. Closed-loop simulation suites</text>
<text x="490" y="212" font-size="12" fill="#374151">nightly, many scenarios x seeds</text>
<text x="490" y="252" font-size="13" font-weight="bold" fill="#111827">2. Component and replay tests</text>
<text x="490" y="268" font-size="12" fill="#374151">per PR, rosbag replay, golden paths</text>
<text x="490" y="308" font-size="13" font-weight="bold" fill="#111827">1. Unit and static checks</text>
<text x="490" y="324" font-size="12" fill="#374151">every commit, plugins, lint, schema</text>
<text x="380" y="372" text-anchor="middle" font-size="12" fill="#374151">Fidelity and cost increase upward; run frequency and test count increase downward</text>
</svg>

**Layer responsibilities**

1. **Unit and static checks.** Costmap layer logic, planner behavior on synthetic grids, math utilities, parameter schema validation, BT XML linting.
2. **Component and replay tests.** Run one component (localization, costmap, planner) on recorded or synthetic inputs and compare outputs to references. These are fast and deterministic enough for per-PR gating.
3. **Closed-loop simulation.** The whole stack runs against a simulator (for example Gazebo) with scripted scenarios. These are the main source of navigation regression signal.
4. **Hardware-in-the-loop (HIL).** The real compute and sensor drivers run, with simulated or replayed world input. This catches timing, driver, and resource issues the simulator hides.
5. **Field canaries.** A small set of fixed routes on real robots catches sim-to-real gaps.

---

### Defining Regression Scenarios

A **scenario** is a fully specified, versioned test case: world, map, robot model, initial pose, goals, dynamic actors, fault injections, seeds, timeout, and pass criteria. Store scenarios as data (YAML), not as code, so the suite can grow without new test code.

**Recommended scenario catalog**

- **Open-space goals:** short, medium, and long routes (sanity and speed baselines)
- **Narrow passages:** doorways and corridors with 1.1x to 1.5x robot width
- **Cluttered environments:** shelving aisles, chairs, pallets
- **Dynamic obstacles:** pedestrians crossing, a robot approaching head-on, sudden obstacle appearance
- **Recovery triggers:** blocked path, goal inside an inflated area, stuck-in-corner starts
- **Localization stress:** symmetric corridors, kidnapped robot, large initial pose error
- **Docking and precision goals:** tight goal tolerances (for example 0.05 m)
- **Long-horizon routes:** multi-waypoint missions that expose drift and memory growth
- **Fault injection:** LiDAR dropout, TF delay, odometry slip, map mismatch, CPU starvation
- **Previously-escaped bugs:** every field incident becomes a permanent scenario

**Example scenario file**

```yaml
id: corridor_narrow_01
description: Robot must traverse a 1.2 m wide corridor with a pedestrian crossing at the midpoint.
world: worlds/warehouse_a.sdf
map: maps/warehouse_a.yaml
robot: amr_diff_drive_v2
initial_pose: {x: 2.0, y: 1.5, yaw: 0.0}
goals:
  - {x: 18.0, y: 12.5, yaw: 1.57, tolerance_xy: 0.15, tolerance_yaw: 0.10}
dynamic_actors:
  - type: walker
    start: {x: 10.0, y: 6.0}
    waypoints: [[10.0, 9.0], [10.0, 6.0]]
    speed: 1.0
faults: []
timeout_s: 120
seeds: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
thresholds:
  success_rate_min: 0.95
  collisions_max: 0
  min_clearance_m_min: 0.12
  recoveries_max: 2
  duration_rel_regression_max: 0.10   # vs baseline median
```

**Key Points**

- Tag scenarios by tier (`smoke`, `nightly`, `release`), tags (`narrow`, `dynamic`, `recovery`), and owner.
- Keep per-scenario thresholds in the scenario file so they are reviewed alongside the scenario.
- Version maps and worlds together with the scenarios that depend on them.

---

### Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Success rate | Fraction of runs that reach the goal within tolerance and timeout | Judge with **ground truth**, not the stack's own goal checker |
| Time to goal | Elapsed (sim) time from goal acceptance to success | Use medians and percentiles |
| Path length | Integrated distance traveled | Compare to a reference path |
| Path efficiency | $\eta = L_{ref}/L_{actual}$ | $L_{ref}$ is the optimal or baseline path length |
| Collision count | Rising edges of a contact signal | Safety-critical; usually threshold is 0 |
| Minimum clearance | Smallest distance to any obstacle during the run | Needs sim ground truth |
| Recovery count | Number of recovery behaviors triggered | Available from NavigateToPose feedback |
| Cross-track error | Deviation from the planned path | See equation below |
| Jerk (RMS) | Smoothness of motion | See equation below |
| Goal pose error | Final distance and yaw error vs ground truth | Detects goal-checker drift |
| Localization error | ATE/RPE vs ground truth | See equation below |
| Planner latency | Time per `computePath` call | p50/p95/p99 |
| Controller period jitter | Deviation of actual loop period from target | Deadline misses |
| CPU / memory | Per-process usage across the run | Detect leaks and cost growth |

**Cross-track error** at time $t$, with robot position $\mathbf{p}(t)$ and reference path $\mathbf{r}(s)$:

$$e_{ct}(t)=\min_{s}\lVert \mathbf{p}(t)-\mathbf{r}(s)\rVert$$

**RMS jerk** over a run of duration $T$, where $\mathbf{x}(t)$ is position:

$$J_{rms}=\sqrt{\frac{1}{T}\int_{0}^{T}\left\lVert \dddot{\mathbf{x}}(t)\right\rVert^{2}dt}$$

**Absolute Trajectory Error** over $N$ time-aligned poses, estimated $\mathbf{t}_i^{est}$ vs ground truth $\mathbf{t}_i^{gt}$ (after any required alignment):

$$\mathrm{ATE}_{RMSE}=\sqrt{\frac{1}{N}\sum_{i=1}^{N}\left\lVert \mathbf{t}_i^{est}-\mathbf{t}_i^{gt}\right\rVert^{2}}$$

**Relative regression** of a metric with candidate median $\tilde m_{cand}$ and baseline median $\tilde m_{base}$:

$$\Delta=\frac{\tilde m_{cand}-\tilde m_{base}}{\tilde m_{base}}$$

**Safety invariant: stopping distance.** With speed $v$, end-to-end latency $t_{lat}$, and maximum deceleration $a_{max}$:

$$d_{stop}=v\,t_{lat}+\frac{v^{2}}{2a_{max}}$$

An invariant test can assert that when an obstacle appears at distance $d>d_{stop}$, the robot stops with nonnegative clearance.

---

### Baselines and Test Oracles

An **oracle** decides whether a run passed. Navigation tests use several, in combination:

1. **Absolute thresholds.** Hard limits such as zero collisions and goal error under 0.15 m. These are the least ambiguous.
2. **Relative-to-baseline thresholds.** The candidate must not be significantly worse than a stored baseline (for example the last accepted `main` run).
3. **Ground-truth oracles.** The simulator knows true pose and true obstacle distance. Use these instead of the stack's self-reported state, since a regression in localization can make the stack report success while the robot is in the wrong place.
4. **Invariants and properties.** Rules that must always hold:
   - Commanded velocity and acceleration stay within configured limits.
   - No motion command while an emergency stop is active.
   - The path never crosses lethal costmap cells.
   - Progress toward the goal is made within a bounded time or a recovery is triggered.
5. **Golden outputs.** For deterministic components (for example a grid planner on a static map), compare to a stored reference output within tolerance.

**Baseline management rules**

- Store baselines as per-scenario metric distributions (all seeds), not single numbers.
- Tie each baseline to a commit SHA, container image digest, and scenario version.
- Promote a new baseline only through an explicit, reviewed step. Never auto-promote on every green run, or slow degradation ("baseline creep") will be accepted gradually.
- Keep a rolling window of several nightly baselines to estimate natural run-to-run variance.

---

### Determinism, Flakiness, and Statistics

#### Reducing Nondeterminism

- Use simulated time everywhere (`use_sim_time:=true`) and a fixed physics step.
- Seed every random source: simulator noise models, actor motion, fault timing, and any stochastic planner or localizer parameters.
- Run headless with pinned container images and pinned dependency versions.
- Limit CPU contention (dedicated runners, CPU limits, consistent core counts). Simulated real-time factor drops under load and can change stack behavior.
- Use a consistent DDS configuration (vendor, QoS profiles, discovery settings), and isolate runs with unique `ROS_DOMAIN_ID` values to avoid cross-talk between parallel jobs.

Bit-exact reproducibility of closed-loop runs is generally not achievable across machines or even across runs, because of multithreaded scheduling and floating-point ordering effects [Inference; behavior varies by simulator, middleware, and hardware]. Plan for statistical gating instead.

#### Flake Management

- Classify failures as **infrastructure** (simulator crash, DDS startup timeout, bringup failure) or **product** (metric violation). Retry only infrastructure failures, with a bounded retry count. Never retry-until-green on product failures, because that hides real intermittent bugs.
- Track per-scenario flake rate over time. Quarantine unstable scenarios with an owner and an expiry date, and keep running them in non-blocking mode.
- An intermittent collision that appears in 1 of 20 runs is a **finding**, not noise.

#### Sample Size and Power

Binary outcomes need more runs than people expect. With $n$ runs and zero failures, the 95% upper bound on the true failure rate is approximately (the "rule of three"):

$$p_{fail}\le\frac{3}{n}$$

So 30 clean runs only demonstrates a failure rate under about 10%. Small smoke suites catch gross breakage; only larger nightly suites detect subtle drops.

The **Wilson score lower bound** for a success proportion $\hat p=k/n$ with critical value $z$ (use $z=1.645$ for one-sided 95%):

$$\mathrm{LB}=\frac{\hat p+\frac{z^{2}}{2n}-z\sqrt{\frac{\hat p(1-\hat p)}{n}+\frac{z^{2}}{4n^{2}}}}{1+\frac{z^{2}}{n}}$$

For example, with $n=10$ and 10 of 10 successes, $\mathrm{LB}\approx0.79$, so a threshold of 0.90 cannot be statistically demonstrated with 10 runs.

For continuous metrics (time to goal, jerk, latency), use a non-parametric test such as **Mann-Whitney U**, because these metrics are usually skewed and heavy-tailed. Require both **statistical significance** (for example $p<0.05$) and **practical significance** (for example $\Delta>10\%$) before failing a gate. This prevents noisy tiny differences from blocking merges.

---

### Nav2 Implementation

#### Layer 1: Static Checks and Unit Tests

**Parameter schema validation.** Catch typos, out-of-range values, and missing keys before any simulation runs.

```python
# tools/check_params.py
import sys
import yaml
from jsonschema import validate

SCHEMA = {
    "type": "object",
    "required": ["controller_server", "planner_server", "local_costmap", "global_costmap"],
    "properties": {
        "controller_server": {
            "type": "object",
            "properties": {
                "ros__parameters": {
                    "type": "object",
                    "properties": {
                        "controller_frequency": {"type": "number", "minimum": 10, "maximum": 50},
                    },
                }
            },
        },
    },
}

with open(sys.argv[1]) as f:
    params = yaml.safe_load(f)
validate(instance=params, schema=SCHEMA)
print("parameter schema OK")
```

**Protected-parameter diff.** Flag changes to safety-relevant keys so they require explicit review.

```python
# tools/diff_protected.py
import sys
import yaml

PROTECTED = {"footprint", "robot_radius", "inflation_radius", "max_vel_x", "vx_max", "acc_lim_x"}

def flatten(d, prefix=""):
    out = {}
    for k, v in d.items():
        key = f"{prefix}.{k}" if prefix else str(k)
        if isinstance(v, dict):
            out.update(flatten(v, key))
        else:
            out[key] = v
    return out

old = flatten(yaml.safe_load(open(sys.argv[1])))
new = flatten(yaml.safe_load(open(sys.argv[2])))
changed = [k for k in set(old) | set(new)
           if old.get(k) != new.get(k) and k.split(".")[-1] in PROTECTED]
if changed:
    print("Protected parameters changed (needs safety review):")
    for k in sorted(changed):
        print(f"  {k}: {old.get(k)} -> {new.get(k)}")
    sys.exit(1)
```

**Behavior Tree lint checks** (a BT is the XML tree the BT Navigator executes). Verify that:

- The XML parses and every `SubTree` reference resolves to a defined `BehaviorTree` ID.
- Every action/condition node used is registered in the configured `plugin_lib_names`.
- Retry counts and timeouts are bounded (no unbounded recovery loops).
- Required safety recovery branches still exist.

**Planner invariant test** (illustrative C++ gtest helper). The costmap constructor signature is `Costmap2D(cells_x, cells_y, resolution, origin_x, origin_y, default_value)`. Planner plugin interfaces differ across Nav2 releases (for example, newer releases add a cancel-checker argument to `createPlan`), so adapt to your version.

```cpp
#include <gtest/gtest.h>
#include "nav2_costmap_2d/costmap_2d.hpp"

// Returns true if every pose in the path lies on a non-lethal cell.
template <typename PoseContainer>
bool pathAvoidsLethal(const nav2_costmap_2d::Costmap2D & costmap, const PoseContainer & poses)
{
  for (const auto & p : poses) {
    unsigned int mx, my;
    if (!costmap.worldToMap(p.pose.position.x, p.pose.position.y, mx, my)) {
      return false;  // outside the map
    }
    if (costmap.getCost(mx, my) >= nav2_costmap_2d::LETHAL_OBSTACLE) {
      return false;
    }
  }
  return true;
}

TEST(PlannerInvariants, PathAvoidsLethalCells)
{
  nav2_costmap_2d::Costmap2D costmap(100, 100, 0.05, 0.0, 0.0, nav2_costmap_2d::FREE_SPACE);
  for (unsigned int y = 20; y < 80; ++y) {
    costmap.setCost(50, y, nav2_costmap_2d::LETHAL_OBSTACLE);  // wall with gaps at the ends
  }
  // 1. Call your planner plugin's createPlan(start, goal, ...) here.
  // 2. EXPECT_TRUE(pathAvoidsLethal(costmap, plan.poses));
}
```

#### Layer 2: Golden-Path and Replay Tests

**Golden-path test for deterministic planners.** Given a fixed map, start, and goal, a grid-based planner should produce nearly identical paths across commits unless something intentionally changed. Compare using the Hausdorff distance (the largest distance from any point on one path to the other path):

```python
import numpy as np

def hausdorff(a: np.ndarray, b: np.ndarray) -> float:
    """a, b: arrays of shape (N, 2) and (M, 2)."""
    d = np.linalg.norm(a[:, None, :] - b[None, :, :], axis=2)
    return float(max(d.min(axis=1).max(), d.min(axis=0).max()))

def test_golden_path(candidate_path, golden_path):
    assert hausdorff(candidate_path, golden_path) < 0.20  # meters; tune per planner
```

The discrete Fréchet distance is stricter because it respects point ordering. Compare lengths separately as well.

**Costmap replay.** Replay recorded sensor data (rosbag2, commonly in MCAP format) plus TF into the costmap stack and compare the resulting occupancy grid to a reference using the intersection over union of lethal cells:

$$\mathrm{IoU}=\frac{\lvert A\cap B\rvert}{\lvert A\cup B\rvert}$$

**Localization replay.** Replay LiDAR and odometry bags into the localizer (AMCL or a SLAM package) and compute ATE against a reference trajectory using a tool such as `evo` (`evo_ape`). Open-loop replay is deterministic enough for tight thresholds on localization, but it cannot evaluate closed-loop behavior because the recorded robot motion does not respond to the new stack's commands.

#### Layer 3: Closed-Loop Scenario Runner

The `BasicNavigator` class from `nav2_simple_commander` provides `setInitialPose`, `waitUntilNav2Active`, `goToPose`, `isTaskComplete`, `getFeedback`, `getResult`, and `cancelTask`. The runner below drives a scenario and judges success against simulator ground truth. The topics `/ground_truth/odom`, `/sim/collision`, and `/sim/min_clearance` are project-specific assumptions that your simulator integration must publish.

```python
#!/usr/bin/env python3
"""Closed-loop scenario runner (illustrative).
Usage: python3 run_scenario.py scenario.yaml --seed 3 --out results/ \
         --ros-args -p use_sim_time:=true
"""
import argparse, json, math, pathlib, sys
import rclpy
import yaml
from geometry_msgs.msg import PoseStamped
from nav_msgs.msg import Odometry
from rclpy.node import Node
from rclpy.utilities import remove_ros_args
from std_msgs.msg import Bool, Float32
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult


class Recorder(Node):
    def __init__(self):
        super().__init__("regression_recorder")
        self.length = 0.0
        self.last_xy = None
        self.pose = None            # (x, y, yaw) from ground truth
        self.collisions = 0
        self._in_contact = False
        self.min_clearance = math.inf
        self.create_subscription(Odometry, "/ground_truth/odom", self._odom, 50)
        self.create_subscription(Bool, "/sim/collision", self._collision, 10)
        self.create_subscription(Float32, "/sim/min_clearance", self._clearance, 10)

    def _odom(self, m):
        x, y = m.pose.pose.position.x, m.pose.pose.position.y
        q = m.pose.pose.orientation
        yaw = math.atan2(2 * (q.w * q.z + q.x * q.y), 1 - 2 * (q.y * q.y + q.z * q.z))
        if self.last_xy is not None:
            self.length += math.hypot(x - self.last_xy[0], y - self.last_xy[1])
        self.last_xy, self.pose = (x, y), (x, y, yaw)

    def _collision(self, m):
        if m.data and not self._in_contact:
            self.collisions += 1          # count rising edges only
        self._in_contact = m.data

    def _clearance(self, m):
        self.min_clearance = min(self.min_clearance, m.data)


def make_pose(nav, p):
    ps = PoseStamped()
    ps.header.frame_id = "map"
    ps.header.stamp = nav.get_clock().now().to_msg()
    ps.pose.position.x, ps.pose.position.y = float(p["x"]), float(p["y"])
    ps.pose.orientation.z = math.sin(p["yaw"] / 2.0)
    ps.pose.orientation.w = math.cos(p["yaw"] / 2.0)
    return ps


def angle_diff(a, b):
    return abs((a - b + math.pi) % (2 * math.pi) - math.pi)


def run(scn, seed):
    nav, rec = BasicNavigator(), Recorder()
    nav.setInitialPose(make_pose(nav, scn["initial_pose"]))
    nav.waitUntilNav2Active()

    t0 = nav.get_clock().now()
    recoveries, timed_out, ok = 0, False, True
    for goal in scn["goals"]:
        nav.goToPose(make_pose(nav, goal))
        cancelled = False
        while not nav.isTaskComplete():
            rclpy.spin_once(rec, timeout_sec=0.05)
            fb = nav.getFeedback()
            if fb:
                recoveries = max(recoveries, fb.number_of_recoveries)
            elapsed = (nav.get_clock().now() - t0).nanoseconds * 1e-9
            if elapsed > scn["timeout_s"] and not cancelled:
                nav.cancelTask()
                cancelled, timed_out = True, True
        # Judge with ground truth, not the stack's own goal checker.
        gx, gy, gyaw = goal["x"], goal["y"], goal["yaw"]
        px, py, pyaw = rec.pose if rec.pose else (math.inf, math.inf, math.inf)
        err_xy = math.hypot(px - gx, py - gy)
        err_yaw = angle_diff(pyaw, gyaw)
        ok = ok and nav.getResult() == TaskResult.SUCCEEDED \
             and err_xy <= goal["tolerance_xy"] and err_yaw <= goal["tolerance_yaw"]

    duration = (nav.get_clock().now() - t0).nanoseconds * 1e-9
    result = {
        "scenario": scn["id"], "seed": seed, "success": bool(ok and not timed_out),
        "duration_s": duration, "path_length_m": rec.length,
        "collisions": rec.collisions, "min_clearance_m": rec.min_clearance,
        "recoveries": recoveries, "timed_out": timed_out,
    }
    nav.destroy_node(); rec.destroy_node()
    return result


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("scenario"); ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--out", default="results")
    args = ap.parse_args(remove_ros_args(args=sys.argv)[1:])
    rclpy.init()
    scn = yaml.safe_load(open(args.scenario))
    res = run(scn, args.seed)
    out = pathlib.Path(args.out); out.mkdir(parents=True, exist_ok=True)
    (out / f"{scn['id']}_seed{args.seed}.json").write_text(json.dumps(res))
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Orchestration.** A suite driver (shell, Python, or `launch_testing`) should, for each scenario and seed: start the simulator and Nav2 with the seed and parameters, wait for activation, run the scenario runner, record a rosbag, tear everything down, and store the JSON result. Fresh processes per run prevent state leaking between runs.

**launch_testing wrapper** (for a pytest-integrated smoke test; launch argument names vary by Nav2 distro):

```python
import os, unittest
import launch, launch_testing, pytest
from ament_index_python.packages import get_package_share_directory
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource


@pytest.mark.launch_test
def generate_test_description():
    bringup = get_package_share_directory("nav2_bringup")
    sim = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(os.path.join(bringup, "launch", "tb3_simulation_launch.py")),
        launch_arguments={"headless": "True", "use_rviz": "False"}.items(),
    )
    return launch.LaunchDescription([sim, launch_testing.actions.ReadyToTest()])


class TestNavSmoke(unittest.TestCase):
    def test_reaches_goal(self):
        # Invoke the scenario runner here and assert on its JSON result.
        pass
```

**Output** (illustrative runner results for one scenario):

```json
{"scenario": "corridor_narrow_01", "seed": 3, "success": true, "duration_s": 74.2,
 "path_length_m": 27.9, "collisions": 0, "min_clearance_m": 0.18, "recoveries": 1, "timed_out": false}
```

---

### Statistical Gate

The gate compares candidate results to the baseline per scenario and exits nonzero if a regression is found.

```python
# tools/gate.py (core logic)
import math
import numpy as np
from scipy.stats import fisher_exact, mannwhitneyu


def wilson_lower(k, n, z=1.645):
    if n == 0:
        return 0.0
    p = k / n
    denom = 1 + z**2 / n
    centre = p + z**2 / (2 * n)
    margin = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return (centre - margin) / denom


def gate(base, cand, th, alpha=0.05):
    """base/cand: lists of per-seed result dicts. th: scenario thresholds."""
    findings = []

    # Safety: hard limits, no statistics.
    if sum(r["collisions"] for r in cand) > th["collisions_max"] * len(cand):
        findings.append("SAFETY: collisions exceed limit")
    if min(r["min_clearance_m"] for r in cand) < th["min_clearance_m_min"]:
        findings.append("SAFETY: minimum clearance below limit")

    # Success rate: absolute (Wilson lower bound) and relative (Fisher exact).
    kc, nc = sum(r["success"] for r in cand), len(cand)
    kb, nb = sum(r["success"] for r in base), len(base)
    if wilson_lower(kc, nc) < th["success_rate_min"] - 0.10:  # allow slack for small n
        findings.append(f"FUNCTIONAL: success {kc}/{nc} below target")
    _, p = fisher_exact([[kc, nc - kc], [kb, nb - kb]], alternative="less")
    if p < alpha:
        findings.append(f"FUNCTIONAL: success rate dropped vs baseline (p={p:.3f})")

    # Duration: statistical AND practical significance.
    b = [r["duration_s"] for r in base if r["success"]]
    c = [r["duration_s"] for r in cand if r["success"]]
    if len(b) >= 5 and len(c) >= 5:
        rel = (np.median(c) - np.median(b)) / np.median(b)
        p = mannwhitneyu(c, b, alternative="greater").pvalue
        if p < alpha and rel > th["duration_rel_regression_max"]:
            findings.append(f"QUALITY: median time +{rel:.0%} (p={p:.3f})")
    return findings
```

**Design notes**

- Safety metrics use hard limits because a single collision is meaningful.
- Statistical tests need adequate samples. When $n$ is too small, report "insufficient power" instead of silently passing.
- When many scenarios are tested at once, some will cross $p<0.05$ by chance. Mitigate with a practical-significance threshold, a larger alpha correction (for example Holm-Bonferroni) for nightly reports, or by requiring a regression to reproduce in a rerun with fresh seeds.

---

### Behavioral and Performance Regression

#### Latency and Timing

- **Planner latency:** time `computePath` calls or use ROS 2 tracing (for example `ros2_tracing` with LTTng) to measure without perturbing the stack. Track p50, p95, and p99, since tail latency causes visible stalls.
- **Controller deadline misses:** if the controller targets 20 Hz (50 ms period), count cycles exceeding the period plus a tolerance, and report jitter distributions.
- **Costmap update rate:** verify local costmap publishes at its configured rate under load.
- **Resource usage:** record peak and steady-state CPU and RSS per node. A monotonic memory trend over a long-horizon scenario signals a leak.

Express budgets as percentile thresholds (for example "planner p95 under 80 ms on the CI reference machine"), and compare to the baseline on the **same hardware class**. CI machines differ from robots, so absolute numbers need calibration [Inference; relationship between CI and onboard compute varies].

#### Robustness via Fault Injection

Run the same scenarios under injected faults and assert graceful behavior rather than success:

- **LiDAR dropout** for 1 to 3 seconds: robot should slow or stop, never collide.
- **TF delay or stale transforms:** robot should refuse to move on stale data and recover when it returns.
- **Odometry slip:** localization should remain bounded.
- **Network/DDS packet loss and latency** for multi-process or multi-robot setups.
- **Map mismatch** (obstacles not in the map): costmap layers should handle it.

---

### CI/CD Integration

```mermaid
flowchart LR
    A[Commit or PR] --> B[Build and unit tests]
    B --> C[Static checks: params, BT lint]
    C --> D{Smoke scenarios}
    D -- fail --> X[Block merge and attach artifacts]
    D -- pass --> E[Merge to main]
    E --> F[Nightly full suite]
    F --> G[Metrics store]
    G --> H{Statistical gate vs baseline}
    H -- regression --> I[Auto bisect and open issue]
    H -- ok --> J[Reviewed baseline promotion]
    J --> K[Release: HIL and field canary]
```

**Tiering strategy**

| Tier | Trigger | Content | Budget |
| --- | --- | --- | --- |
| Static | Every commit | Lint, schema, unit tests, golden paths | Minutes |
| Smoke | Every PR | 5 to 10 critical scenarios, 3 seeds | Under about 20 minutes |
| Nightly | Schedule | Full catalog, 10+ seeds, fault injection, long-horizon | Hours (sharded) |
| Release | Release candidate | Nightly plus HIL and field canary routes | Days |

**Example GitHub Actions workflow**

```yaml
name: nav-regression
on:
  pull_request:
  schedule:
    - cron: "0 18 * * *"          # nightly (UTC)

jobs:
  smoke:
    if: github.event_name == 'pull_request'
    runs-on: ubuntu-24.04
    container: ghcr.io/example-org/amr-nav-ci:pinned-digest   # pin by digest
    steps:
      - uses: actions/checkout@v4
      - run: rosdep install --from-paths src --ignore-src -y
      - run: colcon build --symlink-install --cmake-args -DCMAKE_BUILD_TYPE=Release
      - run: colcon test --event-handlers console_direct+
      - run: python3 tools/check_params.py config/nav2_params.yaml
      - run: python3 tools/run_suite.py --tier smoke --seeds 3 --out results/
      - run: python3 tools/gate.py --tier smoke --baseline baselines/main --results results/
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: nav-regression-artifacts
          path: results/

  nightly:
    if: github.event_name == 'schedule'
    runs-on: ubuntu-24.04
    strategy:
      fail-fast: false
      matrix:
        shard: [0, 1, 2, 3]
    container: ghcr.io/example-org/amr-nav-ci:pinned-digest
    steps:
      - uses: actions/checkout@v4
      - run: colcon build --symlink-install --cmake-args -DCMAKE_BUILD_TYPE=Release
      - run: python3 tools/run_suite.py --tier nightly --seeds 10 --shard ${{ matrix.shard }}/4 --out results/
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: nightly-results-${{ matrix.shard }}
          path: results/
```

**Pipeline principles**

- Pin everything: container digests, ROS distro, simulator version, dependency lockfiles.
- Run parallel jobs with unique `ROS_DOMAIN_ID` values (or isolated network namespaces).
- Always upload artifacts, especially on failure: rosbags, logs, parameter files, simulator state, and screenshots or video.
- Post a concise per-scenario comparison table to the PR so reviewers see deltas without opening logs.

---

### Triage and Bisection

When the nightly gate fails:

1. **Confirm and classify.** Rerun the failing scenario with fresh seeds. Separate infrastructure failures from product regressions.
2. **Narrow the change.** Automate `git bisect` using a scenario subset as the test command, with enough seeds per step to resist flakiness. Bisecting only works when the failure is reproducible with high probability; for rare failures, increase seeds or use the failing seed's recorded bag.
3. **Diff configuration.** Compare parameters, BT XML, maps, and dependency versions between good and bad runs. Many regressions are configuration, not code.
4. **Inspect artifacts.** Replay the failing rosbag in RViz, compare costmap snapshots, and overlay planned vs executed paths against the baseline.
5. **Lock it in.** Convert the minimal reproduction into a permanent scenario so it cannot silently return.

**Useful failure artifacts**

- Rosbag of all navigation-relevant topics (`/scan`, `/odom`, `/tf`, `/cmd_vel`, `/plan`, costmaps, BT log)
- Nav2 node logs and the exact parameter files in effect
- Seed, scenario version, and image digest
- Short video or trajectory plot of the failing run

---

### HIL and Field Regression

- **HIL:** run the real navigation stack on target compute with real drivers, fed by simulated or replayed sensors. This detects timing, memory, thermal, and driver regressions that desktop simulation hides.
- **Field canary routes:** a small fixed set of physical routes (including a tight passage, a dynamic-obstacle zone, and a precision dock) run on a schedule or per release, with a safety operator present. Compare their metrics with historical canary runs.
- **Fleet telemetry:** compare production metrics (intervention rate, stuck events, mean time between recoveries) across software versions with staged rollouts and automatic rollback criteria.
- **Log-to-scenario pipeline:** convert field incidents into simulation scenarios (reconstruct the map, obstacle layout, and goal from logs) so real-world failures expand the regression catalog.
- **Sim-to-real calibration:** periodically verify that simulated metrics track real ones for canary routes. If the gap widens, simulator fidelity (sensor noise, friction, latency) needs updating, otherwise simulation gates become misleading.

---

### Common Pitfalls

- **Trusting the stack's self-reported success.** Localization faults can produce confident, wrong "success". Judge with ground truth.
- **Testing only the happy path.** Navigation regressions concentrate in narrow, dynamic, and recovery cases.
- **Single-seed gating.** One passing run proves little; one failing run may be noise. Use distributions.
- **Auto-promoting baselines.** Gradual quality erosion goes unnoticed. Require reviewed promotion.
- **Retry-until-green.** Retries on product failures hide intermittent safety bugs.
- **Ignoring configuration changes.** Parameters and BT XML change behavior as much as code does, so test them.
- **Unpinned dependencies.** A silent simulator or middleware update looks like a code regression.
- **Over-tight thresholds.** If thresholds sit inside natural variance, the suite becomes noise and gets ignored. Calibrate from observed run-to-run variance across several baseline nights.
- **Open-loop replay for closed-loop questions.** Replay cannot evaluate how the robot's changed actions alter its future inputs.
- **Slow suites.** If feedback takes days, developers bypass it. Keep the PR tier fast and push breadth to nightly.

---

### Example Report

**Output** (illustrative nightly comparison):

```text
Scenario               n   Success  Base   Median time (s)  Δtime   Clearance min (m)  Verdict
open_long_01          10   10/10    10/10  41.2             +1.8%   0.62               PASS
corridor_narrow_01    10    9/10    10/10  76.9             +9.4%   0.14               PASS (watch)
pedestrian_cross_02   10    7/10    10/10  88.5             +21%    0.09               FAIL: success p=0.04, clearance < 0.12
dock_precision_01     10   10/10    10/10  63.0             +0.5%   0.21               PASS
lidar_dropout_03      10   10/10    10/10  70.4             +3.1%   0.17               PASS
```

In this example the `pedestrian_cross_02` failure would trigger an automatic bisect over the commit range since the last green nightly, and the failing seeds' rosbags would be attached to the issue.

---

### Conclusion

Effective regression testing for navigation stacks treats behavior as a measurable distribution, not a single pass/fail event. The core elements are:

1. A layered pyramid from fast static and component checks up to closed-loop simulation, HIL, and field canaries.
2. A versioned scenario catalog that grows with every incident.
3. Ground-truth oracles, explicit safety invariants, and relative-to-baseline metrics.
4. Statistical gating that demands both significance and practical effect size, with enough samples to be meaningful.
5. Pinned, reproducible infrastructure with careful flake handling.
6. Automated triage, bisection, and artifact capture so a detected regression becomes a fast fix and a permanent test.

Behavior varies by simulator, middleware, Nav2 version, and hardware, so calibrate thresholds and sample sizes against your own observed variance.

---

**Next Steps**

- Implement the parameter schema and protected-parameter diff checks as the first, cheapest gate.
- Build a 5-scenario smoke suite and measure its run-to-run variance for 20 nights before setting thresholds.
- Add ground-truth collision and clearance publishers to your simulator.
- Establish a baseline storage format and a reviewed promotion process.

**Related Topics**

- Simulation-based testing and scenario generation (procedural worlds, domain randomization)
- Hardware-in-the-loop test benches for AMRs
- Fault injection and chaos testing for robot middleware
- Localization evaluation (ATE/RPE, `evo`, SLAM benchmarking)
- Behavior Tree testing and verification
- ROS 2 tracing and latency analysis (`ros2_tracing`, LTTng)
- Rosbag2 record/replay workflows and MCAP storage
- Statistical methods for performance testing (bootstrap confidence intervals, multiple-comparison correction)
- Safety validation and standards for mobile robots (for example ISO 3691-4, ANSI/RIA R15.08)
- Fleet telemetry, staged rollouts, and automated rollback
- Property-based and metamorphic testing for planners and controllers