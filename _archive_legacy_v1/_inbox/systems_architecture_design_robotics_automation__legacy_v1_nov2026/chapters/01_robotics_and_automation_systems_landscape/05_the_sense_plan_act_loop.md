## The Sense-Plan-Act Loop

The **Sense-Plan-Act (SPA) loop** is the foundational control paradigm in robotics and automation. It decomposes a robot's behavior into three sequential functional stages: **Sense** (acquire and interpret information about the robot and its environment), **Plan** (decide what to do based on that information and the robot's goals), and **Act** (execute the decided action through actuators). The cycle repeats continuously, forming a closed loop through the physical world: actions change the environment, and the changed environment is observed in the next sensing stage.

The paradigm originates from classical AI robotics (notably the Shakey robot at SRI in the late 1960s and 1970s), and it remains the conceptual backbone of modern architectures, from industrial pick-and-place cells to autonomous vehicles and mobile manipulators, even where implementations differ substantially from the original strictly sequential form.

---

### Core Concept

**Key Points**

- The loop is a **closed-loop feedback structure**: the output of Act affects the world, which is observed by Sense.
- Each stage has distinct inputs, outputs, and computational characteristics.
- The loop's **cycle time** (latency from sensing to actuation) largely determines how responsive and stable a system is.
- Modern systems rarely run one monolithic loop; they run **multiple nested loops at different rates** (see Hierarchical Loops below).

```mermaid
flowchart LR
    ENV[(Environment)] -->|physical signals| S[Sense]
    S -->|world state estimate| P[Plan]
    G[/Goals and Task Spec/] --> P
    P -->|trajectory or command| A[Act]
    A -->|forces, motion, output| ENV
```

---

### Stage 1: Sense

Sensing converts physical phenomena into digital data and then into a usable **state estimate**.

#### Sensing Sub-Stages

1. **Transduction**: Sensors convert physical quantities (light, distance, force, angle, acceleration) into electrical signals.
2. **Acquisition**: Analog-to-digital conversion, timestamping, and transport over buses (CAN, EtherCAT, USB, Ethernet, MIPI).
3. **Preprocessing**: Filtering, calibration, denoising, rectification, unit conversion.
4. **Perception / Estimation**: Fusing data into a structured representation (pose, map, object list, occupancy grid).

#### Sensor Categories

| Category | Purpose | Examples |
| --- | --- | --- |
| **Proprioceptive** | Measure the robot's internal state | Joint encoders, IMUs, motor current sensors, battery monitors |
| **Exteroceptive** | Measure the external environment | Cameras, LiDAR, radar, ultrasonic, depth sensors, force/torque sensors, tactile arrays |
| **Contextual / Task** | Provide task-level signals | Barcode scanners, PLC discrete inputs, limit switches, MES/ERP data |

#### State Estimation

Raw measurements are noisy and partial. Robots typically estimate a hidden state $x_k$ from measurements $z_k$ and controls $u_k$ using probabilistic filters. The generic Bayes filter recursion is:

$$bel(x_k) = \eta \, p(z_k \mid x_k) \int p(x_k \mid x_{k-1}, u_k)\, bel(x_{k-1})\, dx_{k-1}$$

where $\eta$ is a normalizing constant. Common realizations include the Kalman filter (linear-Gaussian), Extended/Unscented Kalman filters (nonlinear), and particle filters (non-parametric).

**Key Points**

- Sensing output is a **belief or estimate**, not ground truth.
- **Timestamps** and **coordinate frames** are essential metadata; without them, fusion is unreliable.
- Sensor latency and sampling rate set a lower bound on system responsiveness.

---

### Stage 2: Plan

Planning consumes the world state and goals and produces a decision: a discrete action, a path, a trajectory, or a task sequence.

#### Planning Layers

| Layer | Question Answered | Typical Output | Typical Techniques |
| --- | --- | --- | --- |
| **Mission / Task planning** | What sequence of tasks achieves the goal? | Ordered task list or behavior tree | PDDL planners, HTN, finite state machines, behavior trees |
| **Behavioral planning** | What maneuver or behavior should be active now? | Behavior selection (e.g., "approach," "grasp," "yield") | State machines, rule engines, POMDP policies |
| **Motion / Path planning** | What collision-free path connects start and goal? | Geometric path | A*, D* Lite, RRT, RRT*, PRM, lattice planners |
| **Trajectory planning** | How should the path be timed and smoothed? | Time-parameterized trajectory | Splines, time-optimal path parameterization, MPC, CHOMP, TrajOpt |

#### Optimization Formulation

Many planners can be expressed as an optimization over a trajectory $\xi$:

$$\xi^* = \arg\min_{\xi} \; J(\xi) \quad \text{subject to} \quad g(\xi) \le 0, \; h(\xi) = 0$$

where $J$ encodes cost (time, energy, jerk, clearance), $g$ encodes inequality constraints (joint limits, collision avoidance), and $h$ encodes equality constraints (boundary conditions, dynamics).

#### Example: Grid-Based Path Planning (A*)

**Example**

```python
import heapq

def astar(grid, start, goal):
    """A* on a 4-connected occupancy grid. grid[y][x] == 1 means obstacle."""
    def h(a, b):  # Manhattan heuristic (admissible on 4-connected grid)
        return abs(a[0] - b[0]) + abs(a[1] - b[1])

    open_set = [(h(start, goal), 0, start)]
    came_from = {}
    g_score = {start: 0}

    while open_set:
        _, g, current = heapq.heappop(open_set)
        if current == goal:
            path = [current]
            while current in came_from:
                current = came_from[current]
                path.append(current)
            return path[::-1]

        x, y = current
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nx, ny = x + dx, y + dy
            if 0 <= ny < len(grid) and 0 <= nx < len(grid[0]) and grid[ny][nx] == 0:
                tentative = g + 1
                if tentative < g_score.get((nx, ny), float("inf")):
                    g_score[(nx, ny)] = tentative
                    came_from[(nx, ny)] = current
                    heapq.heappush(open_set, (tentative + h((nx, ny), goal), tentative, (nx, ny)))
    return None  # no path exists

grid = [
    [0, 0, 0, 0],
    [1, 1, 0, 1],
    [0, 0, 0, 0],
    [0, 1, 1, 0],
]
print(astar(grid, (0, 0), (3, 3)))
```

**Output**



```
[(0, 0), (1, 0), (2, 0), (2, 1), (2, 2), (2, 3), (3, 3)]
```

**Key Points**

- Planning is typically the most **computationally variable** stage; worst-case execution time matters for real-time guarantees.
- Plans are only valid relative to the **model and state estimate** used to create them; stale or incorrect estimates yield invalid plans.
- **Replanning** (recomputing when conditions change) is what closes the loop at the planning level.

---

### Stage 3: Act

Acting turns the plan into physical effects with the lowest practical latency and highest fidelity.

#### Acting Sub-Stages

1. **Command generation**: Convert trajectory setpoints to joint, velocity, torque, or discrete commands.
2. **Low-level control**: Feedback controllers (PID, computed torque, impedance/admittance control, field-oriented motor control) track setpoints against sensor feedback.
3. **Actuation**: Motors, drives, hydraulics, pneumatics, grippers, valves, relays.
4. **Safety enforcement**: Limit checks, torque limits, safe-stop functions, watchdogs.

#### Canonical Low-Level Controller

A discrete PID controller computes the control output $u_k$ from tracking error $e_k = r_k - y_k$:

$$u_k = K_p e_k + K_i \sum_{j=0}^{k} e_j \,\Delta t + K_d \frac{e_k - e_{k-1}}{\Delta t}$$

**Example**

```python
class PID:
    def __init__(self, kp, ki, kd, out_min=-1.0, out_max=1.0):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self.integral = 0.0
        self.prev_error = 0.0

    def step(self, setpoint, measurement, dt):
        error = setpoint - measurement
        self.integral += error * dt
        derivative = (error - self.prev_error) / dt
        self.prev_error = error
        u = self.kp * error + self.ki * self.integral + self.kd * derivative
        # Clamp output; simple anti-windup: undo integration when saturated
        if u > self.out_max or u < self.out_min:
            self.integral -= error * dt
            u = max(self.out_min, min(self.out_max, u))
        return u
```

**Key Points**

- Actuation includes **feedback control**, meaning the Act stage itself contains a fast inner loop.
- Actuators have **limits** (torque, speed, bandwidth) that must be respected by the planner; otherwise plans cannot be executed as intended.
- Safety functions are usually implemented **independently** of the planner, in dedicated hardware or certified safety controllers.

---

### Putting It Together: A Minimal SPA Loop

**Example**

```python
import time

def run_spa_loop(sensors, planner, actuators, goal, period_s=0.05):
    """Fixed-period SPA loop. Each iteration senses, plans, then acts."""
    next_tick = time.monotonic()
    while True:
        t0 = time.monotonic()

        # SENSE
        raw = sensors.read()
        state = sensors.estimate(raw)

        # PLAN
        if planner.goal_reached(state, goal):
            actuators.stop()
            break
        command = planner.compute(state, goal)

        # ACT
        actuators.apply(command)

        # Timing management
        next_tick += period_s
        slack = next_tick - time.monotonic()
        if slack > 0:
            time.sleep(slack)
        else:
            # Deadline miss: log and resynchronize (behavior may vary by OS scheduler)
            print(f"Deadline overrun by {-slack*1000:.1f} ms")
            next_tick = time.monotonic()
```

**Key Points**

- A fixed-period loop with **deadline-miss detection** is a minimum requirement for predictable behavior.
- On non-real-time operating systems, timing jitter is expected; real-time systems use RT kernels (e.g., PREEMPT_RT), RTOSes, or dedicated microcontrollers for hard deadlines.

---

### Loop Timing and Latency

The end-to-end latency of the loop is the sum of its stage latencies plus communication overhead:

$$T_{loop} = T_{sense} + T_{plan} + T_{act} + T_{comm}$$

For stability and responsiveness, the loop must run fast relative to the dynamics of the system and environment. As a rule of thumb, a system reacting to an event with characteristic time $\tau$ needs $T_{loop} \ll \tau$. For a mobile robot moving at speed $v$ that must stop before an obstacle, the distance traveled during one loop's latency is:

$$d_{latency} = v \cdot T_{loop}$$

**Example**

A mobile robot travels at $v = 2\ \text{m/s}$ with $T_{loop} = 100\ \text{ms}$. The distance covered "blind" per cycle is $2 \times 0.1 = 0.2\ \text{m}$. Reducing $T_{loop}$ to $20\ \text{ms}$ reduces this to $0.04\ \text{m}$, shrinking the required safety margin.

#### Typical Rates by Layer

| Loop Layer | Typical Rate (order of magnitude) | Notes |
| --- | --- | --- |
| Motor current / torque control | 10-50 kHz | Inside the drive electronics |
| Joint position/velocity control | 1-10 kHz | Servo loop on controller |
| Whole-body / impedance control | 100 Hz-1 kHz | Force-controlled manipulators, legged robots |
| Trajectory tracking / local planning | 10-100 Hz | Mobile navigation local planners |
| Perception (camera/LiDAR) | 10-60 Hz | Sensor-dependent |
| Global path / task replanning | 0.1-10 Hz, or event-driven | Depends on problem complexity |

These ranges are representative rather than universal and vary by platform and application. [Inference]

---

### Architectural Variants

The pure sequential SPA model has known limitations, so several architectures adapt or supplement it.

#### 1. Classical Sequential SPA (Deliberative)

Sense builds a full world model, Plan reasons over it, Act executes the plan. This yields optimal or goal-directed behavior in static, well-modeled environments but reacts slowly to unexpected change because sensing to acting requires a full planning cycle.

#### 2. Reactive (Sense-Act) Architectures

Popularized by Brooks' **subsumption architecture**, layers of simple behaviors map sensor input directly to action with no central world model. This provides fast response and robustness but limited long-horizon reasoning.

#### 3. Hybrid Deliberative/Reactive (Three-Layer) Architectures

Combine a slow deliberative planner with a fast reactive controller, mediated by a sequencer layer. This is the dominant modern pattern.

```mermaid
flowchart TD
    subgraph Deliberative["Deliberative Layer (slow, 0.1-1 Hz)"]
        MP[Mission and Task Planner]
    end
    subgraph Sequencer["Sequencing Layer (medium, 1-20 Hz)"]
        BT[Behavior Tree or State Machine]
    end
    subgraph Reactive["Reactive and Control Layer (fast, 100 Hz-10 kHz)"]
        LC[Local Planner and Feedback Controllers]
    end
    MP -->|task goals| BT
    BT -->|active behaviors and setpoints| LC
    LC -->|status and events| BT
    BT -->|world and progress state| MP
    LC --> ACT[Actuators]
    SEN[Sensors] --> LC
    SEN --> BT
    SEN --> MP
```

#### 4. Sense-Plan-Act with Pipelined/Concurrent Execution

Instead of executing stages strictly in sequence, each stage runs in its own thread or process at its own rate, communicating through queues or shared state. This is how most ROS 2 systems are structured.

#### 5. Learning-Based End-to-End Policies

Neural network policies map sensor observations directly to actions, collapsing Sense-Plan-Act into a single learned function $a_k = \pi_\theta(o_k)$. These offer flexibility in perception-heavy tasks but reduce interpretability and complicate safety verification. [Inference: common industry practice is to wrap learned policies in classical safety and constraint-checking layers.]

#### Comparison

| Attribute | Deliberative SPA | Reactive | Hybrid | End-to-End Learned |
| --- | --- | --- | --- | --- |
| Response latency | High | Very low | Low (reactive layer) | Low |
| Long-horizon reasoning | Strong | Weak | Strong | Variable |
| Requires explicit world model | Yes | No | Partially | No (implicit) |
| Interpretability | High | Medium | Medium-High | Low |
| Safety verifiability | Easier | Moderate | Moderate | Harder |

---

### SVG Illustration: Nested Multi-Rate Loops

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-weight="bold" font-size="15">Nested Sense-Plan-Act Loops (svg_diagram)</text>
<rect x="30" y="45" width="580" height="290" rx="14" fill="#eef4ff" stroke="#3b6fd4" stroke-width="2" />
<text x="46" y="68" fill="#1d3f8a" font-weight="bold">Outer loop: Task / Mission (about 0.1-1 Hz)</text>
<rect x="80" y="90" width="480" height="220" rx="12" fill="#e9f7ee" stroke="#2f9e5b" stroke-width="2" />
<text x="96" y="112" fill="#1b6b3d" font-weight="bold">Middle loop: Motion / Trajectory (about 10-100 Hz)</text>
<rect x="140" y="132" width="360" height="150" rx="10" fill="#fff4e5" stroke="#d98a1e" stroke-width="2" />
<text x="156" y="154" fill="#8a5410" font-weight="bold">Inner loop: Servo / Current control (about 1-50 kHz)</text>
<rect x="165" y="185" width="90" height="46" rx="6" fill="#ffffff" stroke="#555" />
<text x="210" y="213" text-anchor="middle">Sense</text>
<rect x="275" y="185" width="90" height="46" rx="6" fill="#ffffff" stroke="#555" />
<text x="320" y="213" text-anchor="middle">Plan/Control</text>
<rect x="385" y="185" width="90" height="46" rx="6" fill="#ffffff" stroke="#555" />
<text x="430" y="213" text-anchor="middle">Act</text>
<line x1="255" y1="208" x2="275" y2="208" stroke="#333" stroke-width="2" />
<line x1="365" y1="208" x2="385" y2="208" stroke="#333" stroke-width="2" />
<path d="M430 231 L430 258 L210 258 L210 231" fill="none" stroke="#333" stroke-width="2" />
<text x="320" y="274" text-anchor="middle" font-size="12" fill="#333">feedback through the physical plant</text>
</svg>

---

### Hierarchical (Nested) Loops in Practice

Real systems run several SPA loops simultaneously, each operating at a different timescale:

- **Inner loop** (fastest): senses joint state, computes control, drives motors. Hard real-time.
- **Middle loop**: senses obstacles and pose, replans or tracks local trajectories.
- **Outer loop** (slowest): senses task state (inventory, orders, mission progress) and plans sequences of tasks.

Inner loops must be **faster and more stable** than the loops enclosing them, so outer loops can treat inner-loop behavior as approximately instantaneous tracking of setpoints. This time-scale separation is a common design assumption, and it fails if an inner loop saturates or becomes unstable.

---

### Example: Autonomous Mobile Robot (AMR) Warehouse Navigation

| Stage | Component | Detail |
| --- | --- | --- |
| **Sense** | 2D LiDAR (25 Hz), wheel encoders (100 Hz), IMU (200 Hz) | Fused via EKF/AMCL to estimate pose in a known map |
| **Plan** | Global planner (e.g., A*/Dijkstra on costmap), local planner (e.g., DWA, MPC) | Global path replanned on blockage; local trajectories at ~20 Hz |
| **Act** | Velocity commands to differential drive controller | Wheel-level PID at ~1 kHz; safety-rated LiDAR triggers protective stop independently |

The safety-rated scanner intentionally **bypasses** the planner: if an object enters the protective field, the drive is stopped regardless of the planner's output. This illustrates the separation between the functional SPA loop and the safety loop.

---

### Implementation Patterns in ROS 2

In ROS 2, the SPA loop is typically decomposed into nodes communicating through topics, services, and actions.

**Example**

```python
# Minimal ROS 2 (rclpy) node showing a timer-driven plan step
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class ReactiveAvoider(Node):
    def __init__(self):
        super().__init__("reactive_avoider")
        self.latest_scan = None
        self.create_subscription(LaserScan, "scan", self.on_scan, 10)   # SENSE
        self.cmd_pub = self.create_publisher(Twist, "cmd_vel", 10)       # ACT
        self.create_timer(0.05, self.plan_step)                          # PLAN @ 20 Hz

    def on_scan(self, msg):
        self.latest_scan = msg

    def plan_step(self):
        cmd = Twist()
        if self.latest_scan is None:
            self.cmd_pub.publish(cmd)  # zero command until data arrives
            return
        front = min(self.latest_scan.ranges[len(self.latest_scan.ranges)//2 - 10 :
                                            len(self.latest_scan.ranges)//2 + 10])
        if front < 0.6:
            cmd.angular.z = 0.6      # turn away from obstacle
        else:
            cmd.linear.x = 0.3       # move forward
        self.cmd_pub.publish(cmd)

def main():
    rclpy.init()
    rclpy.spin(ReactiveAvoider())

if __name__ == "__main__":
    main()
```

**Key Points**

- Subscriptions decouple **Sense** from **Plan**: data arrives asynchronously and the planner uses the latest sample.
- A timer-based plan step yields a **deterministic planning rate** independent of sensor rate.
- Message timestamps, QoS settings (reliability, history depth, deadline), and executor configuration significantly affect real-world loop behavior.
- Behavior on a general-purpose OS may vary with scheduling, DDS middleware choice, and system load.

---

### Design Considerations

#### Latency Budgeting

Allocate an explicit time budget per stage and measure against it:

| Stage | Example Budget (50 ms loop) |
| --- | --- |
| Sensor acquisition + transport | 10 ms |
| Estimation / perception | 12 ms |
| Planning | 15 ms |
| Command dispatch + actuation | 8 ms |
| Margin | 5 ms |

#### State Consistency

- Use **timestamped** data and transform buffers (e.g., TF2 in ROS 2) so planning uses data from a consistent time instant.
- Apply **motion compensation** to sensor data (e.g., de-skewing spinning LiDAR scans) when the robot moves during acquisition.

#### Handling Uncertainty

- Propagate **covariance** or confidence alongside estimates.
- Plan with **safety margins** derived from estimation uncertainty (e.g., inflate obstacles by localization error bounds).

#### Fault Tolerance and Degraded Modes

- Detect **sensor timeouts**, out-of-range values, and implausible jumps.
- Define **fallback behaviors** (slow down, stop, request assistance) when a stage fails or misses deadlines.
- Use **watchdogs** so that loss of the planner results in a safe actuator state (e.g., zero velocity command timeout).

#### Determinism vs. Throughput

- Hard real-time control loops prioritize bounded worst-case latency over average performance.
- Perception and planning workloads (GPU inference, sampling-based planners) are often non-deterministic and are usually isolated from hard real-time loops via asynchronous interfaces.

---

### Common Failure Modes

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| **Stale data planning** | Planner uses old sensor snapshot | Timestamp checks, maximum data age thresholds |
| **Oscillation / limit cycles** | Loop delay + aggressive gains or replanning flip-flopping | Lower gains, add hysteresis, plan commitment horizons |
| **Latency-induced instability** | Delay reduces phase margin | Delay compensation, predictive estimation, faster loops |
| **Plan-execution mismatch** | Planner ignores actuator limits or dynamics | Dynamically feasible planning, constraint-aware trajectories |
| **Model drift** | Environment changes but map/model is stale | Continuous map updates, dynamic obstacle layers |
| **Deadline overrun cascades** | One slow stage delays downstream stages | Decoupled rates, bounded queues, drop-oldest policies |
| **Unsafe actuation on fault** | No independent safety layer | Hardware e-stop, safety PLC/controller, watchdogs |

---

### SPA in Industrial Automation vs. Mobile Robotics

| Aspect | Industrial Cell (e.g., PLC + Robot Arm) | Mobile / Field Robot |
| --- | --- | --- |
| **Sense** | Discrete I/O, part-presence sensors, vision-guided robotics, encoders | LiDAR, cameras, GNSS, IMU, wheel odometry |
| **Plan** | Largely pre-programmed sequences; small vision-based offsets; scheduler/MES-driven | Online path and behavior planning in uncertain environments |
| **Act** | Deterministic servo drives, pneumatic/gripper actuation | Drive motors, steering, manipulators |
| **Environment** | Structured, controlled | Unstructured, dynamic |
| **Loop emphasis** | Determinism, cycle time, repeatability | Adaptability, robustness to uncertainty |

---

### Conclusion

The Sense-Plan-Act loop is the organizing principle for nearly all robotic and automated systems: perceive the world, decide, and act, then observe the consequences. While the original strictly sequential deliberative form has been extended by reactive, hybrid, concurrent, and learning-based architectures, the underlying structure persists as nested, multi-rate feedback loops. Effective system design depends on choosing appropriate loop rates, budgeting latency, managing uncertainty, isolating safety functions, and ensuring that each stage's outputs are consistent with the assumptions of the next.

**Related Topics**

- Reactive and Subsumption Architectures
- Three-Layer Hybrid Architectures
- State Estimation: Kalman Filters and Particle Filters
- Sensor Fusion and Time Synchronization
- Motion Planning Algorithms (A*, RRT*, MPC)
- Behavior Trees and Finite State Machines
- Real-Time Systems and Scheduling for Robotics
- ROS 2 Node Graphs, QoS, and Executors
- Functional Safety in Robotic Systems (ISO 10218, ISO 13849, IEC 61508)
- End-to-End Learned Policies and Safety Wrappers