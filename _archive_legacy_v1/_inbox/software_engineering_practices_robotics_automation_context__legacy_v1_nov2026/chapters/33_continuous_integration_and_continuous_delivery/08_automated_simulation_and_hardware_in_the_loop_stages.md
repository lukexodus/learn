## Automated Simulation and Hardware in the Loop Stages


### Overview

An **automated simulation stage** executes the software under test against a computational model of the robot, its sensors, and its environment, with no physical hardware involved. A **hardware-in-the-loop (HIL) stage** executes the software (or firmware) on real target hardware while the plant, environment, or some sensors and actuators are emulated or physically present. Both are pipeline stages that run unattended, produce machine-readable pass/fail results, and gate promotion of a change toward deployment.

These stages exist because unit tests cannot answer the questions that matter most in robotics: Does the controller remain stable when the plant has delay and noise? Does the navigation stack avoid obstacles in a cluttered corridor? Does the firmware meet its timing deadline on the real MCU? Does the motor driver respond correctly to a fault? Simulation answers the first class cheaply and at scale. HIL answers the second class with real silicon, real buses, and real timing.

**Note:** Tool flags, container images, API names, and platform limits vary by version and vendor. Verify against current documentation before production use. Items tagged [Inference], [Speculation], or [Unverified] are less certain.

---

### Core Concepts Refresher

- **X-in-the-loop (XIL):** a family of test configurations that differ in what is real and what is simulated.
  - **MIL (model-in-the-loop):** controller model against plant model, usually in a modeling environment.
  - **SIL (software-in-the-loop):** compiled production code against a simulated plant, running on a host PC.
  - **PIL (processor-in-the-loop):** compiled code running on the target processor (or an accurate emulator) against a simulated plant, to validate numerical and resource behavior.
  - **HIL (hardware-in-the-loop):** real controller hardware connected to a real-time or emulated plant through physical I/O.
  - **Vehicle/robot-in-the-loop:** the full physical robot operating in a controlled test area, sometimes with virtual obstacles or sensors injected.
- **Device under test (DUT):** the hardware or software being exercised.
- **Plant model:** the mathematical or physics model of the controlled system (dynamics, actuators, sensors, environment).
- **Physics engine:** software that integrates rigid-body dynamics and contacts (Gazebo with DART, Bullet, or other backends; MuJoCo; NVIDIA Isaac Sim with PhysX; Webots; PyBullet).
- **Simulation time vs. wall-clock time:** simulation can run faster or slower than real time. Software must read the simulated clock (ROS 2 `use_sim_time`) so that timers and timestamps stay consistent.
- **Determinism:** the property that identical inputs and seeds produce identical outputs. Reproducible CI results depend on it, and it is hard to achieve with multi-threaded physics, GPU rendering, and DDS middleware.
- **Scenario:** a declarative description of a test situation: world, robot configuration, initial state, stimuli, and pass/fail criteria.
- **Oracle / pass criterion:** the automated rule that decides whether a run succeeded (reached the goal, no collisions, tracking error below a bound).
- **Flaky test:** a test whose outcome varies without a code change.

---

### Where Each Stage Sits in the Pipeline

```mermaid
flowchart LR
    A[Commit or PR] --> B[Static analysis and unit tests]
    B --> C[Build artifacts per architecture]
    C --> D[SIL: headless simulation scenarios]
    D --> E{Scenario gate passed?}
    E -- No --> X[Fail and publish logs and replays]
    E -- Yes --> F[PIL: target CPU or emulator]
    F --> G[HIL: flash and run on rig]
    G --> H{HIL gate passed?}
    H -- No --> X
    H -- Yes --> I[Staging robot or test cell]
    I --> J[Release candidate and deployment]
```

| Stage | Environment | Typical duration | Runs on | What it protects against |
| --- | --- | --- | --- | --- |
| Unit / component tests | Host process, mocks | Seconds to minutes | Hosted runners | Logic errors |
| MIL | Modeling tool | Minutes | Workstation or license-bound runner | Algorithm design errors |
| SIL | Headless simulator, production code | Minutes to tens of minutes | Hosted or self-hosted (often GPU for sensors) | Integration, behavior, regression in closed loop |
| PIL | Target CPU or QEMU/Renode | Minutes | Self-hosted with target or emulator | Numeric, ABI, memory, and CPU-budget issues |
| HIL | Real controller hardware plus emulated or real I/O | Minutes to hours | Self-hosted rigs | Timing, driver, bus, power, and fault-handling issues |
| Field / staged robot | Full robot in a test cell | Hours | Supervised lab | Real-world effects no model captures |

**Principle:** push as many checks as possible *left* (cheaper, faster, more parallel), and reserve right-hand stages for what only they can verify.

---

### Architecture of a Simulation Stage

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="t1">
<title id="t1">Closed-Loop Simulation Test Harness (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Closed-Loop Simulation Test Harness (svg_diagram)</text>
<rect x="20" y="70" width="200" height="250" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="120" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">Test Orchestrator</text>
<text x="120" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Scenario loader</text>
<text x="120" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Seed and clock control</text>
<text x="120" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Stimulus injection</text>
<text x="120" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Oracles / assertions</text>
<text x="120" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Result and replay export</text>
<rect x="300" y="70" width="230" height="250" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="415" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#064e3b">Software Under Test</text>
<text x="415" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Perception</text>
<text x="415" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Planning / navigation</text>
<text x="415" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Control</text>
<text x="415" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Safety monitor</text>
<text x="415" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Same binaries as production</text>
<rect x="610" y="70" width="270" height="250" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="745" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Simulator</text>
<text x="745" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Physics engine</text>
<text x="745" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Sensor models (lidar, camera, IMU)</text>
<text x="745" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Actuator and motor models</text>
<text x="745" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">World and obstacles</text>
<text x="745" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Simulated clock (/clock)</text>
<line x1="530" y1="150" x2="610" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="570" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Commands</text>
<line x1="610" y1="200" x2="530" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="570" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Sensor data</text>
<line x1="220" y1="195" x2="300" y2="195" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="260" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Goals / probes</text>
<path d="M 120 320 L 120 370 L 745 370 L 745 320" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="430" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Orchestrator controls world reset, spawn poses, fault injection, and run termination</text>
<text x="450" y="415" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">The software under test should be unmodified production code connected through its normal interfaces.</text>
</svg>

**Key design rule:** the software under test should use the **same interfaces** in simulation as in production (same topics, same message types, same drivers' ROS interfaces). Simulation replaces the hardware layer, not the application.

---

### Simulation Platforms

| Simulator | Strengths | Considerations |
| --- | --- | --- |
| **Gazebo (Harmonic and later)** | Native ROS 2 integration via `ros_gz`, headless server mode, SDFormat worlds, multiple physics backends | Rendering sensors headlessly may need software rendering or a GPU |
| **NVIDIA Isaac Sim** | High-fidelity rendering, synthetic data, GPU-accelerated physics, ROS 2 bridge | Requires NVIDIA GPU; heavier infrastructure and licensing terms to check |
| **Webots** | Easy setup, many robot models, headless mode | Different world format and ecosystem |
| **MuJoCo / dm_control** | Fast, accurate contact dynamics, popular for control and learning research | Less out-of-box ROS integration |
| **PyBullet / Bullet** | Lightweight, scriptable | Lower fidelity for some contact-rich tasks |
| **CARLA / LGSVL-style driving simulators** | Road scenarios for vehicles | Domain-specific |
| **Simulink / Modelica (MIL/SIL/HIL)** | Model-based design, code generation, real-time targets | Commercial licensing often needs license-aware runners |
| **Renode / QEMU** | Emulate whole MCU or SBC systems, peripherals scriptable | Peripheral fidelity and timing are approximations |

[Inference] Choose by the questions you must answer. If the question is "does the planner avoid a moving obstacle," a mid-fidelity simulator is usually enough. If it is "does the grasp succeed on a deformable object," fidelity requirements rise sharply and sim-to-real gaps dominate.

---

### Making Simulation Tests Deterministic and Reliable

Flaky simulation tests destroy trust in the pipeline. Techniques:

1. **Control time.** Run nodes with simulated time and have the simulator publish `/clock`. In ROS 2:

```bash
   ros2 launch my_robot_sim sim.launch.py use_sim_time:=true headless:=true
```

Avoid wall-clock sleeps. Wait on *conditions* with timeouts.

2. **Fix seeds.** Seed every random source (world generation, sensor noise, planner sampling), and log the seed in the report so failures can be replayed.

3. **Fix the physics step.** Use a fixed step size and a fixed solver configuration, and pin the simulator version.

4. **Reset between scenarios.** Prefer launching a **fresh simulator process per scenario** for isolation, or use a verified reset service. State leakage across runs is a common flake source.

5. **Handle startup races.** Wait for readiness signals (controllers active, `/clock` ticking, TF tree complete) before injecting stimuli.

6. **Isolate DDS traffic.** Set a unique `ROS_DOMAIN_ID` per concurrent job, or restrict discovery to localhost, so parallel runs on the same host do not cross-talk:

```bash
   export ROS_DOMAIN_ID=$((RANDOM % 100))
   export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST     # newer distributions; older ones use ROS_LOCALHOST_ONLY=1
```

7. **Bound everything.** Every scenario has a timeout, and a watchdog kills hung simulators.
8. **Quantify nondeterminism.** Run a scenario repeatedly (for example 20 times) and measure the pass rate. A scenario that passes 18 out of 20 times is a flake or a marginal design, and should be classified rather than retried silently.

**Statistical pass criteria.** When the system or environment is stochastic, a single run proves little. Define a pass rate threshold over $n$ randomized runs. If the observed success count is $k$, a Wilson score lower bound at confidence $z$ gives a conservative estimate of the true success probability $p$:

$$p_{\text{lower}} = \frac{\hat{p} + \frac{z^2}{2n} - z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}, \qquad \hat{p} = \frac{k}{n}$$

**Example:** with $n = 50$, $k = 49$, and $z = 1.96$ (about 95% confidence), $\hat{p} = 0.98$ and $p_{\text{lower}} \approx 0.89$. A gate such as "lower bound at least 0.95" would need many more passing runs. Choose thresholds from the risk of the failure, not from convenience.

---

### Scenario-Based Testing

Define scenarios as data, not code, so they can be reviewed, versioned, parameterized, and generated.

`scenarios/corridor_obstacle.yaml`:

```yaml
scenario:
  name: corridor_obstacle_avoidance
  world: worlds/corridor.sdf
  robot: configs/amr_v2.yaml
  seed: 1234
  time_limit_s: 90
  initial_pose: {x: 0.5, y: 0.0, yaw: 0.0}
  goal: {x: 12.0, y: 0.0, tolerance_m: 0.3}
  events:
    - at_s: 10.0
      action: spawn_obstacle
      model: box_0p5
      pose: {x: 6.0, y: 0.0}
  faults:
    - at_s: 20.0
      type: lidar_dropout
      duration_s: 1.5
  pass_criteria:
    reached_goal: true
    min_clearance_m: 0.25
    max_speed_mps: 1.2
    collisions: 0
    max_cross_track_error_m: 0.4
```

Parameter sweeps cover the input space systematically:

```python
import itertools
import yaml

speeds = [0.5, 0.8, 1.2]            # m/s
obstacle_offsets = [-0.3, 0.0, 0.3] # m
friction = [0.4, 0.7, 1.0]
seeds = [1, 2, 3]

scenarios = []
for v, off, mu, seed in itertools.product(speeds, obstacle_offsets, friction, seeds):
    scenarios.append({"max_speed": v, "obstacle_offset": off, "floor_mu": mu, "seed": seed})

with open("generated_matrix.json", "w") as f:
    import json
    json.dump({"include": scenarios}, f)
```

The scenario count grows as $N = \prod_i n_i$ over the parameter axes. Here $3 \times 3 \times 3 \times 3 = 81$ runs. For larger spaces consider **pairwise (all-pairs) combinatorial testing**, **Latin hypercube sampling**, or **search-based falsification** (an optimizer searches for parameter values that minimize a safety margin, which finds edge cases that grids miss).

**Scenario categories worth covering:**

| Category | Examples |
| --- | --- |
| Nominal | Normal tasks in typical environments |
| Boundary | Maximum payload, narrowest passage, steepest slope, minimum lighting |
| Degraded sensing | Lidar dropout, camera blur, IMU bias, GNSS loss, latency spikes |
| Actuator faults | Motor saturation, stuck joint, encoder noise, reduced torque |
| Communication faults | Packet loss, message delay, node crash and restart |
| Adversarial | Sudden obstacles, people crossing, localization kidnapping |
| Regression | Every previously found field failure, encoded as a scenario |

---

### Implementing Simulation Tests in ROS 2

#### launch_testing with an in-process oracle

```python
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest
import rclpy
from geometry_msgs.msg import PoseStamped
from nav_msgs.msg import Odometry


@pytest.mark.launch_test
def generate_test_description():
    sim = launch.actions.IncludeLaunchDescription(
        launch.launch_description_sources.PythonLaunchDescriptionSource(
            "sim.launch.py"
        ),
        launch_arguments={"headless": "true", "use_sim_time": "true"}.items(),
    )
    nav = launch_ros.actions.Node(package="my_nav", executable="nav_stack",
                                  parameters=[{"use_sim_time": True}])
    return launch.LaunchDescription([sim, nav, launch_testing.actions.ReadyToTest()])


class TestReachesGoal(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()
        cls.node = rclpy.create_node("goal_oracle")

    @classmethod
    def tearDownClass(cls):
        cls.node.destroy_node()
        rclpy.shutdown()

    def test_robot_reaches_goal(self):
        latest = {}
        self.node.create_subscription(
            Odometry, "/odom", lambda m: latest.update(msg=m), 10)

        deadline = time.monotonic() + 120.0           # wall-clock guard
        goal = (12.0, 0.0)
        while time.monotonic() < deadline:
            rclpy.spin_once(self.node, timeout_sec=0.1)
            if "msg" in latest:
                p = latest["msg"].pose.pose.position
                if ((p.x - goal[0]) ** 2 + (p.y - goal[1]) ** 2) ** 0.5 < 0.3:
                    return
        self.fail("goal not reached within the time limit")
```

Notes: pair the wall-clock guard with the simulated time limit from the scenario. The wall-clock guard protects the CI job if the simulator stalls. Use `launch_testing` post-shutdown tests (`@launch_testing.post_shutdown_test()`) to assert on process exit codes.

#### Safety and invariant monitors

Run **always-on monitors** in every simulation scenario, independent of the scenario's own goal:

- Velocity and acceleration within limits.
- Minimum distance to obstacles above a threshold.
- No command published after an emergency-stop signal.
- Watchdog heartbeats continuous.
- TF tree consistent and timestamps monotonic.

An invariant that fails in any scenario fails the run, even if the task goal succeeded.

#### Headless simulation

```bash
# Gazebo server only (no GUI); verify the exact flags for your Gazebo release
gz sim -s -r --headless-rendering worlds/corridor.sdf

# Containerized, with software rendering when no GPU is present
docker run --rm -e LIBGL_ALWAYS_SOFTWARE=1 my-sim-image:1.0 \
  ros2 launch my_robot_sim sim.launch.py headless:=true
```

Camera and lidar sensors that rely on GPU rendering may need a virtual display (`xvfb-run`), EGL headless rendering, or a GPU runner. [Unverified] Software rendering is often much slower and can change sensor timing, so keep perception-heavy scenarios on GPU runners.

---

### GitHub Actions Workflow: Simulation Stage

```yaml
name: simulation
on:
  pull_request:
    paths: ["src/**", "scenarios/**", "worlds/**"]
  schedule:
    - cron: "0 2 * * *"

permissions:
  contents: read

jobs:
  plan:
    runs-on: ubuntu-24.04
    outputs:
      matrix: ${{ steps.m.outputs.matrix }}
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - id: m
        run: |
          if [ "${{ github.event_name }}" = "schedule" ]; then
            python3 ci/make_matrix.py --tier full  > matrix.json
          else
            python3 ci/make_matrix.py --tier smoke > matrix.json
          fi
          echo "matrix=$(jq -c . matrix.json)" >> "$GITHUB_OUTPUT"

  simulate:
    needs: plan
    runs-on: [self-hosted, linux, sim]        # or a hosted runner for CPU-only scenarios
    timeout-minutes: 30
    strategy:
      fail-fast: false
      max-parallel: 4
      matrix: ${{ fromJSON(needs.plan.outputs.matrix) }}
    container:
      image: ghcr.io/example/robot-sim:1.4
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - name: Build workspace
        shell: bash
        run: |
          source /opt/ros/${ROS_DISTRO}/setup.bash
          colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
      - name: Run scenario
        shell: bash
        env:
          ROS_DOMAIN_ID: ${{ strategy.job-index }}
        run: |
          source /opt/ros/${ROS_DISTRO}/setup.bash
          source install/setup.bash
          python3 ci/run_scenario.py \
            --scenario "scenarios/${{ matrix.scenario }}.yaml" \
            --seed "${{ matrix.seed }}" \
            --out results/
      - name: Upload results and replays
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: sim-${{ matrix.scenario }}-${{ matrix.seed }}
          path: |
            results/**
            ~/.ros/log/**

  gate:
    if: always()
    needs: [simulate]
    runs-on: ubuntu-24.04
    steps:
      - name: Require all scenarios to pass
        run: '[ "${{ needs.simulate.result }}" = "success" ]'
```

The `ROS_DOMAIN_ID` derived from `strategy.job-index` keeps concurrent jobs on a shared self-hosted host from discovering each other, provided the value stays within the valid DDS domain range. For parallel jobs on one machine, also consider network namespaces or separate containers.

---

### Recording, Replay, and Artifacts

A simulation failure is only useful if it can be diagnosed. Always preserve:

- **Logs** from every node and the simulator.
- **A recording** of relevant topics (`ros2 bag record`), including `/tf`, `/clock`, commands, and key sensor topics.
- **Scenario file, seed, software version (commit SHA), and simulator version**.
- **Metrics and verdict** in JSON or JUnit XML.
- **Video or rendered replay** for failed runs when feasible.

```bash
ros2 bag record -o results/bag \
  --max-bag-size 536870912 \
  /clock /tf /tf_static /odom /cmd_vel /scan /diagnostics
```

Large recordings consume storage and upload time, so record selectively, compress (`--compression-mode file --compression-format zstd`), and keep full recordings only for failures. Design retention policies for artifacts and bags.

**Replay-based regression.** A recorded bag from a real field incident can be replayed into the software stack (`ros2 bag play`) to reproduce perception or planning behavior offline. Replay tests the software against *real sensor data* but is **open-loop**, because the robot's own outputs no longer influence the data. Use it for perception and estimation regression, and use closed-loop simulation for control and planning.

---

### Metrics and Pass/Fail Oracles

| Metric | Definition | Typical use |
| --- | --- | --- |
| Success rate | Fraction of runs reaching the goal | Navigation, manipulation |
| Time to goal | Elapsed simulated time | Efficiency regression |
| Path length / cross-track error | Deviation from reference path | Controller quality |
| Minimum clearance | Smallest distance to any obstacle | Safety margin |
| Collision count | Contacts with the environment | Safety |
| Tracking error (RMS) | Root-mean-square error of a tracked signal | Control quality |
| Control effort / jerk | Integrated command magnitude or derivative | Actuator wear, comfort |
| Estimator error | Position error vs. ground truth | Localization quality |
| CPU / memory / latency | Resource and timing budget | Performance regression |

RMS tracking error over $N$ samples of reference $r_k$ and measured $y_k$:

$$e_{\text{RMS}} = \sqrt{\frac{1}{N}\sum_{k=1}^{N}\left(r_k - y_k\right)^2}$$

**Regression gating on continuous metrics.** Instead of absolute thresholds only, compare against a baseline from the main branch:

```python
def check_regression(current, baseline, rel_tol=0.10):
    """Fail if the metric degrades by more than rel_tol relative to baseline."""
    return current <= baseline * (1.0 + rel_tol)
```

Because simulation metrics have run-to-run variance, set tolerances from observed variance rather than a guess, and consider comparing distributions (for example over many seeds) instead of single values.

---

### Hardware-in-the-Loop Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-labelledby="t2">
<title id="t2">Hardware-in-the-Loop Test Rig (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Hardware-in-the-Loop Test Rig (svg_diagram)</text>
<rect x="20" y="70" width="210" height="280" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="125" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">CI Runner Host</text>
<text x="125" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Test framework (pytest)</text>
<text x="125" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Flasher (OpenOCD, probe-rs)</text>
<text x="125" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Rig control and power</text>
<text x="125" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Log and trace capture</text>
<text x="125" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Artifact upload</text>
<rect x="320" y="70" width="230" height="280" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="435" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Plant Emulator / Signal Layer</text>
<text x="435" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Real-time plant model</text>
<text x="435" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Encoder / resolver emulation</text>
<text x="435" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Analog and digital I/O</text>
<text x="435" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">CAN / EtherCAT / UART nodes</text>
<text x="435" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Fault insertion switches</text>
<rect x="640" y="70" width="240" height="280" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="760" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#064e3b">Device Under Test</text>
<text x="760" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Controller board or SBC</text>
<text x="760" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Production firmware</text>
<text x="760" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Real peripherals and buses</text>
<text x="760" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Debug and trace port</text>
<text x="760" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Power input (switchable)</text>
<line x1="230" y1="170" x2="320" y2="170" stroke="#374151" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="275" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Control / data</text>
<line x1="550" y1="170" x2="640" y2="170" stroke="#374151" stroke-width="2" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="595" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Physical I/O</text>
<line x1="230" y1="250" x2="640" y2="250" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<text x="435" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Flash, debug, UART log, power cycle</text>
<rect x="320" y="370" width="230" height="45" rx="6" fill="#fee2e2" stroke="#dc2626" stroke-width="2" />
<text x="435" y="398" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Independent hardware E-stop</text>
<line x1="435" y1="370" x2="435" y2="350" stroke="#dc2626" stroke-width="2" marker-end="url(#arr2)" />
</svg>

#### HIL variants by what is real

| Variant | Real | Emulated | Use |
| --- | --- | --- | --- |
| **Controller HIL** | MCU or ECU with production firmware | Plant, sensors, actuators via signal layer | Closed-loop control timing, fault handling |
| **Sensor HIL** | Sensor hardware | Environment stimuli (lidar target boards, camera test charts, IMU on motion table) | Sensor integration and calibration regressions |
| **Actuator HIL / dyno** | Motor, drive, gearbox | Load via dynamometer or load emulator | Torque, thermal, and efficiency characterization |
| **Bus HIL** | ECU network | Remaining nodes via CAN/EtherCAT simulators | Network integration, bus-off and timeout behavior |
| **Compute HIL** | SBC (Jetson, Raspberry Pi) with full software stack | Sensors through recorded or simulated streams | Performance, GPU, thermal, and driver validation |
| **Robot-in-the-loop** | Whole robot on a stand or test cell | Environment virtually or partially | Final integration before field |

#### The signal layer

For controller HIL, the DUT's I/O must be connected to something that behaves like the plant:

- **Real-time target machines** (dSPACE, Speedgoat, NI, OPAL-RT, or open-source options such as a Linux PREEMPT_RT box with I/O cards) run the plant model at a fixed step (often 10 to 100 microseconds for power electronics, 1 ms for mechanical dynamics [Unverified: typical figures, vary by application]).
- **I/O conditioning:** level shifters, analog front ends, galvanic isolation, and protected inputs to avoid damaging the DUT or the rig.
- **Fault-insertion units:** relays or electronic switches that create open circuits, short circuits, and cross-connections on signal lines.
- **Low-cost alternative:** a second microcontroller board acting as a "plant emulator" that generates encoder pulses, ADC-like analog outputs through DACs, and CAN messages, controlled over USB or Ethernet by the test host.

The plant model's real-time step $\Delta t$ must be small compared with the fastest dynamics being simulated. A common rule of thumb is to keep the step at least an order of magnitude below the smallest relevant time constant $\tau_{\min}$:

$$\Delta t \lesssim \frac{\tau_{\min}}{10}$$

[Inference] This is a heuristic, and stiff or switching systems may need much smaller steps or specialized solvers. Verify numerically against a reference simulation.

---

### Rig Operation as Code

The mechanics of attaching a CI runner to hardware (labels, udev naming, group permissions, power cycling, job hooks, ephemeral runners, and security hardening) form a dedicated topic. For this stage, the essential points are:

- A **self-hosted runner** with labels such as `hil`, a target label, and a rig identity executes the hardware stage.
- Device identity is made stable through **udev symlinks** keyed on adapter serial numbers or USB port paths.
- A **job-started hook** power-cycles and verifies the DUT, and a **job-completed hook** drives outputs to a safe state.
- Hardware stages are serialized per rig, because a rig is one physical resource.

#### Rig abstraction in test code

Separate **what the test wants** from **how the rig provides it**, so the same test can run on different rigs or in simulation:

```python
from abc import ABC, abstractmethod


class Rig(ABC):
    @abstractmethod
    def power_cycle(self) -> None: ...
    @abstractmethod
    def flash(self, image_path: str) -> None: ...
    @abstractmethod
    def read_log_until(self, pattern: str, timeout_s: float) -> str: ...
    @abstractmethod
    def set_plant_input(self, name: str, value: float) -> None: ...
    @abstractmethod
    def read_signal(self, name: str) -> float: ...
    @abstractmethod
    def inject_fault(self, kind: str, enable: bool) -> None: ...
    @abstractmethod
    def safe_state(self) -> None: ...
```

```python
import pytest


@pytest.fixture
def rig(request):
    r = make_rig(request.config.getoption("--rig"))
    r.power_cycle()
    r.flash(request.config.getoption("--firmware"))
    yield r
    r.safe_state()          # always executed, even when the test fails
```

Implementations might be `SimRig` (software-only, for fast CI), `BenchRig` (MCU with emulator board), and `LabRig` (full real-time HIL target). Running the same test suite against `SimRig` first catches most test-logic bugs before consuming scarce hardware time.

[Inference] Frameworks such as **labgrid** (resource and place management for embedded test benches) and **pytest-embedded** can provide parts of this abstraction, so evaluate them before writing your own.

---

### Writing HIL Tests

#### Closed-loop controller test

```python
import math
import time


def test_velocity_loop_step_response(rig):
    rig.set_plant_input("load_torque_nm", 0.2)
    rig.read_log_until(r"BOOT OK", timeout_s=10)

    rig.set_plant_input("velocity_ref_rad_s", 50.0)
    t0 = time.monotonic()
    samples = []
    while time.monotonic() - t0 < 2.0:
        samples.append((time.monotonic() - t0, rig.read_signal("velocity_rad_s")))
        time.sleep(0.005)

    final = samples[-1][1]
    overshoot = max(v for _, v in samples) / 50.0 - 1.0
    settle_t = next((t for t, v in samples if abs(v - 50.0) < 0.02 * 50.0), math.inf)

    assert abs(final - 50.0) < 1.0, f"steady-state error too high: {final}"
    assert overshoot < 0.10, f"overshoot {overshoot:.2%} exceeds 10%"
    assert settle_t < 0.5, f"settling time {settle_t:.3f}s exceeds 0.5s"
```

The test-host timing loop above is for illustration. When timing assertions must be precise, capture data **on the real-time target or the DUT** (hardware timestamps, trace buffers, logic analyzer) and transfer afterward, because a non-real-time host loop adds jitter that can be larger than the quantity being measured.

#### Fault-handling test

```python
def test_encoder_loss_triggers_safe_stop(rig):
    rig.set_plant_input("velocity_ref_rad_s", 30.0)
    rig.read_log_until(r"STATE=RUN", timeout_s=3)

    rig.inject_fault("encoder_channel_a_open", True)

    out = rig.read_log_until(r"FAULT=ENCODER.*STATE=SAFE_STOP", timeout_s=0.5)
    assert rig.read_signal("motor_enable") == 0.0
    assert "STATE=SAFE_STOP" in out
```

The 0.5 s bound encodes the **fault-reaction time requirement** of the system. Requirements should trace to tests, and every safety requirement should have at least one automated HIL case where feasible.

#### Timing and resource tests

| Measurement | Method |
| --- | --- |
| Control loop period and jitter | GPIO toggle in the ISR captured by a logic analyzer or timer-capture input, or DWT cycle counter on Cortex-M |
| Worst-case execution time (WCET) | Measured over long runs plus static WCET analysis where required [Inference: measurement alone does not prove a bound] |
| Interrupt latency | GPIO-in to GPIO-out loopback measured on a scope or capture peripheral |
| CPU load and stack headroom | RTOS runtime statistics, stack watermark APIs |
| Boot time | UART timestamp or power-rail-to-GPIO measurement |
| Bus load and message timing | CAN analyzer, `candump -L` with timestamps, bus-load calculation |
| Power and thermal | Programmable supply with current logging, thermal sensor reads, soak runs |

Jitter statistics for a periodic task with nominal period $T$ and measured periods $T_k$:

$$J_{\max} = \max_k \lvert T_k - T \rvert, \qquad \sigma_T = \sqrt{\frac{1}{N-1}\sum_{k=1}^{N}\left(T_k - \bar{T}\right)^2}$$

Assert on the **maximum** for hard real-time requirements and track percentiles for soft real-time systems. A short test run may miss rare worst cases, so include long-duration soak tests in nightly pipelines.

---

### HIL Workflow Example

```yaml
name: hil
on:
  push:
    branches: [main]
  pull_request:
    types: [labeled]          # run HIL only when a maintainer applies a label

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - run: |
          cmake --preset arm-release
          cmake --build --preset arm-release
      - uses: actions/upload-artifact@v4
        with:
          name: firmware
          path: build/firmware.elf

  hil:
    needs: build
    if: github.event_name == 'push' || contains(github.event.pull_request.labels.*.name, 'run-hil')
    runs-on: [self-hosted, linux, hil, stm32h7]
    environment: hil-rig
    timeout-minutes: 30
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: actions/download-artifact@v4
        with:
          name: firmware
      - name: Rig preflight
        run: /opt/rig/bin/rig-doctor rig01
      - name: Smoke test
        run: pytest tests/hil -m smoke --rig rig01 --firmware firmware.elf --junitxml=smoke.xml
      - name: Control and fault suites
        run: pytest tests/hil -m "control or fault" --rig rig01 --firmware firmware.elf --junitxml=suite.xml
      - name: Drive to safe state
        if: always()
        run: /opt/rig/bin/rig-safe-state rig01
      - name: Upload traces and reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: hil-results
          path: |
            *.xml
            logs/**
            traces/**
```

Choices to note:

- HIL is triggered by a **label** on pull requests, so untrusted fork contributions cannot reach hardware automatically. Restricting who can apply the label is part of the security policy.
- The **smoke test** runs first as a cheap rig-and-firmware sanity check, and long suites run only after it passes.
- The build occurs on hosted runners so the rig is occupied only for flash and test.
- A manual-approval **environment** adds a human check before motion-capable tests.

---

### Combining Simulation and HIL: Co-Simulation and Hybrid Setups

```mermaid
sequenceDiagram
    participant O as Orchestrator
    participant S as Simulator (world, sensors)
    participant B as Bridge
    participant D as DUT (real controller)
    participant R as Real-time plant emulator
    O->>S: Load scenario and seed
    O->>D: Flash firmware and boot
    loop Each control cycle
        S->>B: Simulated sensor data
        B->>D: Frames over real bus (CAN, Ethernet)
        D->>R: Actuator commands over physical I/O
        R-->>D: Encoder and current feedback
        D->>B: Status and commands
        B->>S: Actuator setpoints
    end
    O->>O: Evaluate oracles on logged signals
    O->>D: Drive to safe state
```

Hybrid patterns:

- **Real controller, simulated world:** the DUT receives sensor data generated by a simulator through the real bus (Ethernet, CAN, USB). The robot's wheel or joint dynamics come from an emulator, while perception inputs come from simulated cameras and lidar. This validates the real compute platform and drivers against realistic scenarios.
- **Real robot, virtual obstacles:** on a test stand or in a lab arena, the robot's perception stack receives injected virtual objects, so collision-avoidance logic is validated without placing physical obstacles.
- **Digital twin synchronization:** a simulation configured with calibrated parameters from the real robot (inertia, friction, delays) improves fidelity. Re-identify parameters when hardware changes.

**Synchronization concerns.** Co-simulation requires agreeing on a time base:

- Run the simulator in **lock-step** (it advances only when the DUT cycle completes) when determinism matters, accepting that the loop may run slower than real time.
- Run in **real time** with bounded latency when the DUT's timing is part of what is tested. The bridge latency $L$ adds to the loop delay, which erodes phase margin. For a control loop with crossover frequency $\omega_c$ (rad/s), an added pure delay $L$ costs phase:

$$\Delta\phi = -\omega_c L \quad \text{(radians)}$$

For example, $\omega_c = 100$ rad/s and $L = 5$ ms cost $0.5$ rad, about $28.6^\circ$ of phase margin. Measure and budget bridge latency so the test setup does not create instability that production hardware would not have.

---

### Sim-to-Real Gap and Model Validity

A passing simulation does not prove real-world behavior. Known sources of gap:

| Source | Example |
| --- | --- |
| Unmodeled dynamics | Backlash, cable drag, flex, thermal drift |
| Sensor model simplifications | Ideal lidar returns, no multipath, no motion blur or rolling shutter |
| Contact and friction | Wheel slip, grasp compliance, deformable objects |
| Timing and scheduling | Ideal communication, no jitter, no priority inversion |
| Environment diversity | Lighting, reflective surfaces, clutter, weather |
| Parameter error | Mass, inertia, friction coefficients measured imprecisely |

Mitigations:

- **Calibrate and validate** the model against real logs. Compare simulated and real responses to the same input, and quantify the error (for example RMS error between recorded and simulated trajectories).
- **Domain randomization:** vary friction, mass, latency, noise, and lighting across runs so the software is not tuned to one idealized configuration.
- **Inject realistic imperfections:** latency, dropouts, quantization, bias, and noise.
- **Treat simulation as a screening tool:** it rejects bad changes and explores the space cheaply, and then HIL and field tests confirm.
- **Close the loop with field data:** every field failure becomes a regression scenario.
- **Record the model's intended validity range** (speeds, payloads, environments), and flag tests outside it.

---

### Safety, Security, and Governance

#### Safety for actuated HIL and robot-in-the-loop stages

- An **independent hardware E-stop** removes actuator power without relying on CI software, networks, or the runner.
- A **DUT-side watchdog** disables outputs if the test host stops sending heartbeats.
- Safe-state steps run in `if: always()` and in runner completed-hooks, and hardware protections cover runner or host failure.
- **Bounded energy:** current-limited supplies, torque and speed limits in the test profile, mechanical stops, and enclosures with interlocks.
- Restrict motion-producing tests to supervised windows, or gate them behind required reviewers.
- These are engineering practices, not a substitute for a formal risk assessment. Consult a qualified safety engineer and the applicable standards (for example ISO 10218 for industrial robots and ISO 13849 or IEC 61508 for safety-related control).

#### Security

- Run hardware stages only for trusted code, with approval gates for outside contributors.
- Keep production signing keys and cloud credentials off rig hosts, and use test keys on rigs.
- Segment rig networks, use unprivileged runner accounts, and prefer ephemeral runners.
- Treat connected peripherals and DUTs as untrusted devices.

#### Traceability and compliance

For regulated products, record for every run: requirement IDs covered, software commit, firmware hash, simulator and tool versions, scenario or test ID, rig identity and calibration status, raw data, and verdict. Standards such as ISO 26262 and IEC 61508 expect documented verification evidence and, in some cases, qualification of test tools. [Inference] A simulation or HIL result supports a safety argument only when the model or rig has been shown to be adequate for that purpose, so plan model and rig validation as part of the safety case.

---

### Scheduling, Capacity, and Cost

#### Tiering

| Tier | Trigger | Contents |
| --- | --- | --- |
| Fast PR gate | Every push | Unit tests, a short headless SIL smoke set (a few nominal scenarios), no hardware |
| Extended PR / merge | Merge to main or labeled PR | Broader SIL scenario set, PIL where relevant, HIL smoke and core control suites |
| Nightly | Schedule | Full scenario matrix with many seeds, randomized sweeps, long soak HIL, performance benchmarks |
| Release | Tag | Full SIL and HIL, fault-injection suites, thermal and endurance runs, traceability report |

#### Throughput

For $c$ identical rigs, arrival rate $\lambda$ (jobs per hour), and mean service time $\bar{s}$ (hours), utilization is:

$$\rho = \frac{\lambda \bar{s}}{c}$$

Queueing delay grows sharply as $\rho \to 1$. **Example:** $\lambda = 12$ jobs/hour, $\bar{s} = 15$ minutes $= 0.25$ hour gives offered load $a = 3$ erlangs. For a target utilization of 0.7, $c \ge 3/0.7 = 4.29$, so provision **5 rigs**. [Inference] Utilization targets of about 0.6 to 0.8 are a common rule of thumb, and should be tuned against measured queue times.

Simulation scales horizontally. With $N$ scenario runs of mean duration $\bar{t}$ across $p$ workers, wall-clock time is approximately:

$$T_{\text{wall}} \approx \left\lceil \frac{N}{p} \right\rceil \bar{t}$$

#### Cost levers

- Run SIL on cheap CPU instances and reserve GPU runners for scenarios that need rendered sensors.
- Use **change-based selection:** run the scenario subsets relevant to changed packages, with the full set nightly.
- **Fail fast:** run the cheapest, highest-signal scenarios first and skip HIL when SIL fails.
- Run simulation faster than real time where determinism permits, and cap per-scenario time.
- Reduce HIL occupancy: build and cross-compile elsewhere, flash only artifacts, and keep reset time short.
- Keep spare probes, cables, and a known-good DUT so a failed rig does not stall the queue.

---

### Flakiness and Rig Health Management

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Busy: job assigned
    Busy --> Reset: job completed hook
    Reset --> Idle: smoke check passes
    Reset --> Quarantined: smoke check fails
    Busy --> Triage: test fails
    Triage --> Idle: classified as product failure
    Triage --> Quarantined: classified as infrastructure failure
    Quarantined --> Idle: repair and re-verify
```

**Classify failures** so that hardware faults do not masquerade as software regressions:

| Class | Examples | Action |
| --- | --- | --- |
| Product failure | Assertion on behavior fails consistently across rigs | Block the change |
| Infrastructure failure | Device missing, flash failed, probe error, bus-off from cabling | Quarantine rig, retry on another rig, alert |
| Environment failure | Network outage, registry timeout, simulator crash at startup | Retry with limit, track rate |
| Test defect | Race in the test, bad timing assumption | Fix or quarantine the test |

**Practices:**

- Use distinct exit codes for infrastructure vs. product failures.
- **Retry sparingly and visibly.** Automatic retries hide flakiness, so record every retry, report flaky-pass explicitly, and keep a flake budget.
- Track failure rate **per rig** and **per test**. A failure concentrated on one rig indicates hardware, and one concentrated on one test indicates test or product nondeterminism.
- Run a **golden-image check** periodically: flash a known-good firmware and verify a baseline result, which detects rig drift.
- Calibrate and document measurement equipment (shunts, scopes, analog front ends), and record calibration status in results.

---

### Test Data, Versioning, and Reproducibility

- **Version everything that affects results:** scenarios, worlds, robot models, controller parameters, plant models, simulator version, container image digest, firmware hash, rig configuration.
- **Pin simulator and base images by digest** for release evidence runs, and use floating versions in a canary job to detect upstream breakage early.
- Store **golden results** (reference trajectories, metric baselines) in version control or an artifact store, and update them only through reviewed changes with a stated reason.
- Large assets (meshes, maps, point clouds, bags) belong in an artifact store or Git LFS rather than directly in repository history.
- Keep a **run manifest** with every result set:

```json
{
  "run_id": "2026-10-06T09-12-44Z-rig01-4821",
  "git_sha": "<commit>",
  "firmware_sha256": "<hash>",
  "simulator": {"name": "gazebo", "version": "<version>", "image_digest": "<digest>"},
  "scenario": "corridor_obstacle_avoidance",
  "seed": 1234,
  "rig": {"id": "rig01", "board_rev": "C", "probe_fw": "<version>"},
  "verdict": "pass",
  "metrics": {"time_to_goal_s": 41.7, "min_clearance_m": 0.31}
}
```

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| Simulation passes locally, fails in CI | Different simulator or GPU driver version, headless rendering differences, CPU speed affecting real-time factor | Run the same container image locally, log real-time factor, pin versions |
| Timers behave oddly or never fire | Node not using simulated time, or `/clock` not publishing | Set `use_sim_time:=true` everywhere, verify `ros2 topic echo /clock` |
| Intermittent scenario failures | Startup race, unseeded randomness, state leakage between runs | Wait on readiness conditions, fix seeds, launch a fresh simulator per scenario |
| Parallel jobs interfere | Shared DDS domain on one host or network | Unique `ROS_DOMAIN_ID`, localhost-only discovery, separate containers or namespaces |
| Simulation runs far slower than real time | Software rendering, too many sensors, small physics step | GPU runner, reduce sensor rates and resolution, profile the real-time factor |
| Rendered sensors produce blank data headlessly | No display or GL context available | Use EGL or `xvfb-run`, install the correct drivers, test a minimal sensor world |
| HIL flash fails sporadically | USB brownout, bad cable, ModemManager interference | Powered hub, short cables, check `dmesg`, ignore the device in ModemManager |
| HIL timing assertions flaky | Non-real-time host loop adds jitter | Capture timestamps on the DUT or real-time target, assert on captured data |
| DUT behaves differently on rig than on robot | Plant emulator mismatch, grounding or signal-level issues, missing sensor dynamics | Validate the emulator against measurements, review grounding and isolation |
| Control loop unstable only in co-simulation | Bridge latency eroding phase margin | Measure end-to-end latency, lower it, or model it explicitly in the controller design |
| Test passes but robot fails in the field | Sim-to-real gap or uncovered scenario | Add the field case as a regression scenario, calibrate the model, widen randomization |
| Artifacts too large or uploads slow | Recording every topic at full rate | Record selected topics, compress, retain full data only for failures |
| Rig stuck busy after cancelled job | Cleanup steps did not run | Job completed-hook safe-state, timeouts, hardware watchdog, quarantine on stale state |
| Metric regression gate triggers randomly | Tolerance below natural run-to-run variance | Estimate variance over many seeds and set tolerances accordingly |

---

**Key Points**

- Automated simulation (SIL) stages run production software against simulated plants and environments, and HIL stages run real controller hardware against emulated or real I/O. Together they verify closed-loop behavior, timing, and fault handling that unit tests cannot.
- Push verification left: use simulation for breadth and speed, PIL for target numerics and resource budgets, HIL for real timing, buses, and fault reactions, and field tests for what no model captures.
- Keep the software under test identical to production and use the same interfaces in simulation. Replace the hardware layer, not the application.
- Make simulation tests deterministic and diagnosable: simulated time, fixed seeds and physics steps, readiness waits, isolated DDS domains, fresh processes per scenario, bounded runtime, and recorded logs, bags, and run manifests.
- Define scenarios as versioned data with explicit pass criteria and always-on safety invariants, and extend coverage with parameter sweeps, pairwise sampling, and falsification. Use statistical pass criteria when randomness is involved.
- Design HIL with a clear signal layer, fault insertion, and a rig abstraction so tests run on simulated, bench, and lab rigs. Capture precise timing on the DUT or real-time target rather than on a non-real-time host.
- Budget co-simulation latency, because added delay reduces phase margin, and choose lock-step or real-time synchronization deliberately.
- Treat the sim-to-real gap explicitly through model validation, domain randomization, injected imperfections, and conversion of field failures into regression scenarios.
- Protect actuated stages with independent hardware E-stops, DUT watchdogs, bounded energy, approval gates, and segmented networks, and keep records that support traceability.
- Manage rig health and flakiness with failure classification, per-rig statistics, visible retries, golden-image checks, and quarantine automation.

**Conclusion**

Automated simulation and hardware-in-the-loop stages turn robotic behavior from something observed occasionally in the lab into something verified on every change. The strongest pipelines layer these stages by cost and fidelity, keep production code and interfaces unchanged across them, and invest heavily in determinism, observability, and failure classification so that results are trusted. Simulation provides breadth and speed, HIL provides timing and hardware truth, and disciplined feedback from field incidents keeps both models and tests honest.

**Related Topics**

- Self-hosted runners with attached hardware and rig provisioning
- ROS 2 `launch_testing`, simulation time, and DDS isolation
- Gazebo, Isaac Sim, Webots, and MuJoCo scenario automation
- Renode and QEMU for processor-in-the-loop and firmware emulation
- labgrid, pytest-embedded, and board-farm management
- Scenario generation, combinatorial testing, and search-based falsification
- Co-simulation standards (FMI/FMU) and digital twins
- Real-time Linux (PREEMPT_RT), WCET analysis, and timing measurement
- Functional safety evidence and tool qualification (ISO 26262, IEC 61508, ISO 13849)
- Domain randomization and sim-to-real transfer
- Flaky test detection, quarantine policies, and failure analytics
- Fuzzing and fault injection for robot communication interfaces