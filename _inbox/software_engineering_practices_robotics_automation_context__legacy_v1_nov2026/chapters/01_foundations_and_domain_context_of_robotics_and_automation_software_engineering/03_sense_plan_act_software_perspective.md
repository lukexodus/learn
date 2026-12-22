## Sense Plan Act Software Perspective


### Overview

**Sense-Plan-Act (SPA)** is the foundational decomposition of robotic behavior into three functional stages executed in a loop:

1. **Sense**: acquire raw measurements from the physical world and internal state (cameras, LiDAR, IMUs, encoders, force/torque sensors, joint currents) and convert them into a usable model of the world and the robot.
2. **Plan**: use that model plus goals and constraints to decide what the robot should do (task planning, motion planning, trajectory generation, decision making).
3. **Act**: translate decisions into physical effects by commanding actuators through low-level controllers (motor drivers, valves, grippers).

From a **software perspective**, SPA is more than a conceptual model. It is an **architectural pattern** that determines module boundaries, data flow, timing budgets, interface contracts, failure isolation, testing strategy, and team organization. Every robotics codebase, whether it uses the classical SPA pipeline, a reactive layered design, or a modern learned end-to-end policy, must resolve the same questions that SPA makes explicit: where does perception end, where does decision making begin, and how do commands reach hardware safely and on time.

The SPA loop can be expressed as a discrete-time closed-loop computation:

$$z_k = h(x_k) + v_k, \qquad \hat{x}_k = \text{Estimate}(\hat{x}_{k-1}, u_{k-1}, z_k), \qquad \pi_k = \text{Plan}(\hat{x}_k, g, \mathcal{M}), \qquad u_k = \text{Control}(\hat{x}_k, \pi_k)$$



$$x_{k+1} = f(x_k, u_k) + w_k$$

where $x_k$ is the true physical state, $z_k$ is the measurement corrupted by noise $v_k$, $\hat{x}_k$ is the state estimate, $g$ is the goal, $\mathcal{M}$ is the world model (map, constraints), $\pi_k$ is the plan (path or trajectory), $u_k$ is the actuation command, and $w_k$ is process disturbance. The loop is **closed through the physical world**: actions change the next observation.

### Historical and Conceptual Context

- **Classical SPA (deliberative paradigm)**: Associated with early mobile robotics such as the Shakey robot. The robot builds a complete symbolic world model, plans over it, then executes the plan open-loop. It is elegant but slow and brittle in dynamic environments because the world may change during long planning cycles.
- **Reactive paradigm (sense-act)**: Introduced in response to SPA's latency, notably through subsumption-style architectures. Sensors are wired to actuators through simple behaviors, with no explicit global world model or planner.
- **Hybrid deliberative/reactive (three-layer) architectures**: Combine a slow deliberative planner with a fast reactive layer and an intermediate sequencing layer. Most practical robot software today follows this hybrid pattern.
- **Modern practice**: SPA persists as a *logical* decomposition. Runtime behavior often involves multiple SPA loops at different rates, feedback between stages, and learned components (for example, a neural network performing perception, or an end-to-end policy replacing planning and control).

**Key Points**

- SPA is best understood as a **decomposition of responsibilities**, not as a rigid single-threaded sequence.
- Real systems run several nested SPA-like loops at different rates (for example, a fast servo loop and a slower mission planner).

### The Basic Loop

```mermaid
flowchart LR
    ENV[Physical Environment] -->|raw signals| SENSE
    subgraph SENSE[Sense]
        DRV[Sensor Drivers] --> PRE[Filtering / Calibration]
        PRE --> PERC[Perception]
        PERC --> EST[State Estimation / World Model]
    end
    EST -->|world model, robot state| PLAN
    subgraph PLAN[Plan]
        TASK[Task / Mission Planning] --> MOT[Motion Planning]
        MOT --> TRAJ[Trajectory Generation]
    end
    TRAJ -->|reference trajectory| ACT
    subgraph ACT[Act]
        CTRL[Feedback Controllers] --> SAFE[Safety Limits]
        SAFE --> HW[Actuator Drivers]
    end
    HW -->|forces, motion| ENV
    EST -.->|feedback| CTRL
```

### Stage 1: Sense

#### Responsibilities

- **Driver layer**: interface with hardware over buses and protocols (USB, Ethernet, CAN, EtherCAT, serial, MIPI), producing timestamped raw data.
- **Signal conditioning**: unit conversion, calibration (intrinsic and extrinsic), filtering, outlier rejection, undistortion, synchronization.
- **Perception**: extract structure from raw data (object detection, segmentation, feature extraction, point cloud processing, pose estimation).
- **State estimation and world modeling**: fuse measurements over time into a coherent estimate of robot state and environment (localization, mapping, tracking, occupancy grids, semantic maps).

#### Software Concerns

| Concern | Description | Typical Approach |
| --- | --- | --- |
| Timestamping | Every measurement needs an acquisition time, not just an arrival time | Hardware timestamps, PTP synchronization, per-message headers |
| Synchronization | Sensors run at different rates and latencies | Time-aligned buffers, interpolation, approximate time synchronizers |
| Coordinate frames | Each sensor reports in its own frame | Explicit transform tree with named frames and units |
| Calibration | Sensor geometry and intrinsics drift or vary per unit | Versioned calibration files, calibration tooling |
| Data volume | Cameras and LiDAR produce high bandwidth streams | Zero-copy transport, shared memory, compression, decimation |
| Fault handling | Dropouts, stuck values, noise bursts | Plausibility checks, staleness detection, health flags |
| Determinism | Perception pipelines can have variable runtime | Bounded queues, latest-value semantics, fixed-budget algorithms |

The classical recursive state estimator (for a linear-Gaussian model) is the Kalman filter:

$$\hat{x}_{k|k-1} = A\hat{x}_{k-1|k-1} + Bu_{k-1}, \qquad P_{k|k-1} = AP_{k-1|k-1}A^\top + Q$$



$$K_k = P_{k|k-1}H^\top\left(HP_{k|k-1}H^\top + R\right)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k\left(z_k - H\hat{x}_{k|k-1}\right), \qquad P_{k|k} = (I - K_kH)P_{k|k-1}$$

where $A$, $B$ describe the dynamics, $H$ the measurement model, $Q$ and $R$ the process and measurement noise covariances, and $K_k$ the Kalman gain.

#### Example: A Validated, Timestamped Sensor Interface

```python
import math
import time
from dataclasses import dataclass

@dataclass(frozen=True)
class Measurement:
    value: float
    stamp: float          # acquisition time (monotonic seconds), not arrival time
    valid: bool
    frame: str            # coordinate frame identifier
    unit: str             # explicit unit, e.g. "rad", "m/s"

class RangeSensorFilter:
    """Rejects physically implausible readings and flags stale data."""
    def __init__(self, lo, hi, max_rate, max_age):
        self.lo, self.hi = lo, hi
        self.max_rate = max_rate      # max plausible change per second
        self.max_age = max_age        # seconds before data is considered stale
        self._last = None

    def process(self, raw_value, stamp) -> Measurement:
        valid = not math.isnan(raw_value) and self.lo <= raw_value <= self.hi
        if valid and self._last is not None:
            dt = stamp - self._last.stamp
            if dt > 0 and abs(raw_value - self._last.value) / dt > self.max_rate:
                valid = False
        m = Measurement(raw_value if valid else (self._last.value if self._last else 0.0),
                        stamp, valid, "base_link", "m")
        if valid:
            self._last = m
        return m

    def is_stale(self, m: Measurement) -> bool:
        return (time.monotonic() - m.stamp) > self.max_age
```

**Key Points**

- Carry **timestamp, frame, unit, and validity** with every measurement. Losing any of these is a common source of subtle integration bugs.
- Perception output should include **uncertainty** (covariance or confidence), not only a point estimate, so downstream planning can reason about risk.

### Stage 2: Plan

#### Responsibilities

Planning is usually a hierarchy operating at increasing time resolution:

| Planning Level | Question Answered | Typical Output | Typical Rate |
| --- | --- | --- | --- |
| Mission/task planning | What sequence of goals achieves the objective? | Task sequence, behavior tree, symbolic plan | Event-driven, seconds to minutes |
| Behavior/decision layer | Which behavior applies right now? | Active behavior or mode | 1 to 20 Hz |
| Path/motion planning | What collision-free geometric route reaches the goal? | Waypoints or configuration-space path | 1 to 20 Hz (or on demand) |
| Trajectory generation | How should the path be timed within dynamic limits? | Time-parameterized trajectory (position, velocity, acceleration) | 10 to 100 Hz |

Planning is often posed as an optimization problem:

$$\min_{u_{0:N-1}} \; \sum_{k=0}^{N-1} \ell(x_k, u_k) + \ell_f(x_N) \quad \text{s.t.} \quad x_{k+1} = f(x_k, u_k),\; x_k \in \mathcal{X}_{free},\; u_k \in \mathcal{U}$$

where $\ell$ is the stage cost, $\ell_f$ the terminal cost, $\mathcal{X}_{free}$ the collision-free state set, and $\mathcal{U}$ the admissible actuation set.

Common algorithm families (all conceptual, chosen per problem):

- Graph search (A*, D* Lite) for grid or lattice planning
- Sampling-based planning (RRT, RRT*, PRM) for high-dimensional configuration spaces
- Optimization-based and trajectory optimization (MPC, CHOMP-style, spline optimization)
- Symbolic and task planning (PDDL-style planners, hierarchical task networks)
- Behavior trees and finite state machines for decision structure

#### Software Concerns

- **Latency and anytime behavior**: A plan that arrives late is useless. Planners are often designed to be *anytime* (return the best plan found so far within a time budget).
- **Replanning**: When the world model changes, the plan must be revised. Software must define triggers (obstacle detected, plan invalidated, goal changed, execution deviation).
- **Plan validity checking**: A cached plan should be re-validated against the latest world model before execution.
- **Separation of policy and mechanism**: Planning logic should be independent of specific hardware, exposed through abstract goal and constraint interfaces.
- **Determinism and reproducibility**: Sampling-based planners are stochastic; seeds should be controllable for testing.
- **Constraint handling**: Joint limits, velocity and acceleration limits, keep-out zones, and safety margins must be applied explicitly, not assumed.

#### Example: An Anytime Planner Interface With a Time Budget

```python
import time
from dataclasses import dataclass
from typing import Optional, List, Tuple

Waypoint = Tuple[float, float]

@dataclass
class PlanResult:
    path: Optional[List[Waypoint]]
    cost: float
    complete: bool          # True if search finished within budget
    elapsed: float

class AnytimePlanner:
    """Improves a solution until a deadline. Always returns the best-so-far."""
    def __init__(self, world_model, seed=0):
        self.world = world_model
        self.rng_seed = seed                     # controllable for reproducible tests

    def plan(self, start: Waypoint, goal: Waypoint, budget_s: float) -> PlanResult:
        t0 = time.monotonic()
        best_path, best_cost = None, float("inf")
        while time.monotonic() - t0 < budget_s:
            candidate = self._improve(best_path, start, goal)   # refine or sample
            if candidate is None:
                break
            cost = self._cost(candidate)
            if cost < best_cost and self.world.path_is_free(candidate):
                best_path, best_cost = candidate, cost
        return PlanResult(best_path, best_cost,
                          complete=(time.monotonic() - t0 < budget_s),
                          elapsed=time.monotonic() - t0)

    def _improve(self, current, start, goal):
        ...   # algorithm-specific: RRT* rewiring, lattice refinement, etc.

    def _cost(self, path):
        return sum(((a[0]-b[0])**2 + (a[1]-b[1])**2) ** 0.5
                   for a, b in zip(path, path[1:]))
```

#### Example: Behavior-Level Decision With a Finite State Machine

```python
from enum import Enum, auto

class State(Enum):
    IDLE = auto()
    PLANNING = auto()
    EXECUTING = auto()
    REPLANNING = auto()
    FAULT = auto()

class Coordinator:
    def __init__(self, planner, executor, world):
        self.state = State.IDLE
        self.planner, self.executor, self.world = planner, executor, world
        self.goal, self.path = None, None

    def set_goal(self, goal):
        self.goal = goal
        self.state = State.PLANNING

    def tick(self):
        if self.state == State.PLANNING or self.state == State.REPLANNING:
            result = self.planner.plan(self.world.robot_pose(), self.goal, budget_s=0.2)
            if result.path:
                self.path = result.path
                self.executor.follow(self.path)
                self.state = State.EXECUTING
            elif self.state == State.REPLANNING:
                self.state = State.FAULT           # cannot recover; escalate
        elif self.state == State.EXECUTING:
            if not self.world.path_is_free(self.path):
                self.state = State.REPLANNING       # world changed under the plan
            elif self.executor.done():
                self.state = State.IDLE
```

### Stage 3: Act

#### Responsibilities

- **Trajectory tracking and feedback control**: Compute actuation commands so the physical state follows the reference despite disturbances.
- **Command shaping**: Apply rate limits, saturation, jerk limiting, and gain scheduling.
- **Safety enforcement**: Bound commands, monitor limits, trigger safe stops.
- **Hardware interfacing**: Encode commands into actuator-specific protocols and deliver them within timing constraints.

The canonical discrete PID law used in many low-level loops:

$$u_k = K_p e_k + K_i T \sum_{j=0}^{k} e_j + K_d \frac{e_k - e_{k-1}}{T}, \qquad e_k = r_k - y_k$$

where $e_k$ is the tracking error, $r_k$ the reference from the planner, $y_k$ the feedback measurement, and $T$ the sampling period.

#### Software Concerns

| Concern | Description | Typical Approach |
| --- | --- | --- |
| Hard timing | Control loops need bounded, low-jitter periods | RTOS or real-time kernel, dedicated threads, pre-allocated memory |
| Command staleness | Actuators must not follow old commands indefinitely | Command timeouts, heartbeat watchdogs |
| Saturation and windup | Actuators have physical limits | Clamping, anti-windup, rate limiting |
| Safety independence | The safety function must not depend on complex planning code | Separate safety controller, simple verifiable logic |
| Hardware abstraction | Same control logic should run in simulation and on hardware | Driver interfaces with simulated and real implementations |
| Graceful degradation | Loss of upstream data should lead to a safe outcome | Defined fallback modes (hold, decelerate, stop) |

#### Example: A Control Step With Anti-Windup, Limits, and Command Timeout

```python
import time

class ActuationStage:
    def __init__(self, kp, ki, kd, u_min, u_max, max_du, cmd_timeout):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.u_min, self.u_max, self.max_du = u_min, u_max, max_du
        self.cmd_timeout = cmd_timeout
        self.integral = 0.0
        self.prev_err = 0.0
        self.prev_u = 0.0
        self.last_ref_time = time.monotonic()
        self.ref = 0.0

    def set_reference(self, ref):
        self.ref = ref
        self.last_ref_time = time.monotonic()

    def step(self, measurement, dt):
        # Command timeout: do not track a stale reference indefinitely
        if time.monotonic() - self.last_ref_time > self.cmd_timeout:
            return self._decay_to_zero()

        err = self.ref - measurement
        deriv = (err - self.prev_err) / dt
        cand_integral = self.integral + err * dt
        u_raw = self.kp * err + self.ki * cand_integral + self.kd * deriv

        u_sat = max(self.u_min, min(self.u_max, u_raw))
        if u_raw == u_sat:                      # anti-windup: integrate only if unsaturated
            self.integral = cand_integral

        # Rate limiting (slew) to protect the mechanism
        u_out = max(self.prev_u - self.max_du,
                    min(self.prev_u + self.max_du, u_sat))
        self.prev_err, self.prev_u = err, u_out
        return u_out

    def _decay_to_zero(self):
        self.prev_u = max(self.prev_u - self.max_du, 0.0) if self.prev_u > 0 \
            else min(self.prev_u + self.max_du, 0.0)
        return self.prev_u
```

### Software Architecture Perspective

#### Modules, Interfaces, and Data Contracts

A well-structured SPA system defines **typed, versioned interfaces** between stages so that each can be developed, tested, and replaced independently.

```mermaid
flowchart TB
    subgraph SENSE[Sense Layer]
        S1[Sensor Drivers] -->|SensorData| S2[Calibration and Filtering]
        S2 -->|Measurement| S3[Perception]
        S3 -->|Detections| S4[State Estimator / World Model]
    end
    subgraph PLAN[Plan Layer]
        P1[Task Planner] -->|Goals| P2[Motion Planner]
        P2 -->|Path| P3[Trajectory Generator]
    end
    subgraph ACT[Act Layer]
        A1[Trajectory Controller] -->|Commands| A2[Safety Filter]
        A2 -->|Limited Commands| A3[Actuator Drivers]
    end
    S4 -->|RobotState, WorldModel| P1
    S4 -->|RobotState| A1
    P3 -->|Trajectory| A1
    SAFETY[Independent Safety Controller] -.->|monitors and can override| A3
```

Interface design principles:

- **Explicit data contracts**: message types with timestamp, frame, unit, and validity fields.
- **Dependency direction**: Sense produces data, Plan consumes world models, Act consumes trajectories. Avoid Plan directly reading raw sensors, which bypasses estimation and creates hidden coupling.
- **Abstraction at boundaries**: Depend on interfaces (for example, `WorldModel`, `TrajectoryFollower`) rather than concrete hardware or algorithms.
- **Safety bypass**: The safety path from monitoring to actuators is separate from the planning path.

#### Example: Typed Interfaces Between Stages

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import List, Sequence

@dataclass(frozen=True)
class RobotState:
    stamp: float
    pose: Sequence[float]          # x, y, yaw in "map" frame, meters/radians
    velocity: Sequence[float]
    covariance: Sequence[float]    # uncertainty travels with the estimate

@dataclass(frozen=True)
class TrajectoryPoint:
    t: float                       # time offset from trajectory start (s)
    pose: Sequence[float]
    velocity: Sequence[float]

class StateProvider(ABC):          # Sense -> Plan / Act
    @abstractmethod
    def latest_state(self) -> RobotState: ...

class Planner(ABC):                # Plan
    @abstractmethod
    def plan(self, state: RobotState, goal: Sequence[float],
             budget_s: float) -> List[TrajectoryPoint]: ...

class TrajectoryFollower(ABC):     # Act
    @abstractmethod
    def follow(self, traj: List[TrajectoryPoint]) -> None: ...
    @abstractmethod
    def stop(self) -> None: ...
```

#### Multi-Rate, Multi-Loop Execution

Real systems run stages at different rates and often on different processors:

| Loop | Stage(s) | Typical Rate | Timing Class | Typical Runtime Location |
| --- | --- | --- | --- | --- |
| Current/torque loop | Act | 5 to 20 kHz | Hard real-time | Microcontroller or motor driver firmware |
| Joint/velocity loop | Act | 500 Hz to 2 kHz | Hard real-time | Real-time controller |
| State estimation | Sense | 50 to 500 Hz | Firm real-time | Onboard real-time or high-priority process |
| Perception | Sense | 10 to 60 Hz | Soft/firm real-time | Onboard CPU/GPU |
| Motion planning | Plan | 1 to 20 Hz or event-driven | Soft real-time, anytime | Onboard CPU |
| Task/mission planning | Plan | Event-driven | Soft real-time | Onboard or cloud |

A key implication: **slower stages must not block faster ones**. Faster loops consume the *latest available* output of slower stages (for example, the most recent trajectory), typically through non-blocking, bounded-latency handoff.

```mermaid
sequenceDiagram
    participant PL as Planner (10 Hz)
    participant TG as Trajectory Buffer
    participant CT as Controller (1 kHz)
    participant HW as Actuators
    PL->>TG: publish trajectory v1
    loop every 1 ms
        CT->>TG: read latest trajectory sample
        CT->>HW: command
    end
    PL->>TG: publish trajectory v2 (replan)
    Note over CT,TG: Controller switches to v2 at next tick, never blocks on planner
    loop every 1 ms
        CT->>TG: read latest trajectory sample
        CT->>HW: command
    end
```

#### Example: Non-Blocking Handoff Between Slow Planner and Fast Controller

```python
import threading

class LatestValue:
    """Single-slot mailbox: writers overwrite, readers never block on a producer.
    (In hard real-time code, use a lock-free or wait-free equivalent.)"""
    def __init__(self):
        self._lock = threading.Lock()
        self._value = None
        self._version = 0

    def publish(self, value):
        with self._lock:
            self._value = value
            self._version += 1

    def read(self):
        with self._lock:
            return self._value, self._version

trajectory_slot = LatestValue()

def planner_thread(planner, state_provider, goal):
    while True:
        traj = planner.plan(state_provider.latest_state(), goal, budget_s=0.05)
        if traj:
            trajectory_slot.publish(traj)      # slow producer

def controller_tick(follower, t_since_start):
    traj, version = trajectory_slot.read()     # fast consumer, bounded wait
    if traj is None:
        follower.stop()
        return
    follower.track(traj, t_since_start)
```

### Data Flow, Latency, and Timing Budget

End-to-end latency from a physical event to a physical response is the sum of stage latencies:

$$L_{e2e} = L_{sensor} + L_{transport,1} + L_{perception} + L_{estimation} + L_{planning} + L_{transport,2} + L_{control} + L_{actuator}$$

The stability and performance of the closed loop depend on this total delay. A useful design discipline is to assign each stage an explicit **latency budget** and measure it in operation.

| Stage | Example Budget | Notes |
| --- | --- | --- |
| Sensor exposure and readout | 5 to 30 ms | Camera exposure and readout, LiDAR scan time |
| Transport and deserialization | 1 to 10 ms | Depends on middleware, message size, copies |
| Perception | 10 to 60 ms | Inference and processing |
| Estimation | 1 to 5 ms | Filter update |
| Planning | 5 to 100 ms | Anytime, bounded |
| Control and actuation | 1 to 5 ms | Loop period plus driver latency |

[Inference: The budget values above are illustrative order-of-magnitude figures. Actual values depend on the sensors, compute platform, middleware, and application, and must be measured on the target system.]

**Key Points**

- Measure latency using timestamps propagated through the pipeline (from sensor acquisition time), not arrival times.
- A pipeline can meet its *average* budget and still fail because of *tail* latency (worst-case spikes).
- Because the world model is a snapshot that ages, planning on stale estimates is a common source of collisions; compensate using timestamps and motion prediction.

### Variants and Evolution of SPA

| Architecture | Structure | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Classical (deliberative) SPA | Sense → world model → plan → act, sequential | Optimal, explainable, good for structured environments | High latency, brittle to change, requires accurate model |
| Reactive (sense-act) | Direct sensor-to-actuator behaviors, no global model | Fast, robust to dynamic changes | Limited long-horizon reasoning, hard to compose complex goals |
| Hybrid three-layer | Reactive control layer, sequencing layer, deliberative planning layer | Balances responsiveness with goal-directed behavior | More complex integration, interface definition burden |
| Behavior-tree/state-machine driven | Explicit decision structure orchestrating skills | Modular, readable, reusable | Requires disciplined skill interfaces |
| Learned end-to-end policy | Neural network maps observations to actions | Handles complex perception-to-control mappings | Hard to verify, needs safety wrappers, data dependency |
| Hybrid learned/classical | Learned perception or planning components inside an SPA structure | Combines flexibility with structure and safety envelopes | Requires careful uncertainty handling and validation |

Practical guidance: even when a learned component replaces one stage, retaining the SPA *interfaces* (a defined input state, an output command type, and a safety filter afterward) preserves testability and safety.

```mermaid
flowchart TB
    subgraph DELIB[Deliberative Layer - slow]
        D1[Mission Planner]
    end
    subgraph SEQ[Sequencing Layer - medium]
        S1[Behavior Tree / FSM]
        S2[Skill Library]
    end
    subgraph REACT[Reactive Layer - fast]
        R1[Obstacle Avoidance]
        R2[Trajectory Tracking]
        R3[Reflexes / Limits]
    end
    D1 --> S1
    S1 --> S2
    S2 --> R2
    R1 --> R3
    R2 --> R3
    R3 --> HW[Actuators]
    HW --> WORLD[Environment]
    WORLD --> SENS[Sensors]
    SENS --> R1
    SENS --> S1
    SENS --> D1
```

### Mapping SPA to Common Robotics Software Structures

| SPA Concept | Common Software Realization |
| --- | --- |
| Sensor drivers | Hardware driver nodes/processes, fieldbus masters, camera SDK wrappers |
| Perception | Detection/segmentation nodes, point cloud pipelines, inference servers |
| State estimation | EKF/UKF/particle filter/factor-graph nodes, localization and SLAM modules |
| World model | Occupancy grids, costmaps, scene graphs, semantic maps, TF (transform) trees |
| Task planning | Behavior trees, state machines, symbolic planners, mission managers |
| Motion planning | Global and local planners, manipulation planners, trajectory optimizers |
| Trajectory generation | Time parameterization and smoothing libraries |
| Control | Real-time controllers (PID, computed torque, MPC), motion controllers |
| Safety | Safety-rated PLC or safety controller, limit monitors, watchdogs |
| Communication | Publish/subscribe middleware (for example, ROS 2 topics/actions/services over DDS), shared memory, fieldbuses |

In a component-graph framework, the standard communication patterns map naturally:

- **Topics (publish/subscribe)**: continuous data streams such as sensor data, state estimates, and commands.
- **Services (request/response)**: short synchronous queries such as "is this pose reachable?".
- **Actions (goal/feedback/result)**: long-running, preemptible operations such as "navigate to pose", which fit planning and execution.

### Failure Modes and Resilience

| Stage | Failure Mode | Consequence | Mitigation |
| --- | --- | --- | --- |
| Sense | Sensor dropout or stuck value | Blind or wrong world model | Health flags, redundancy, plausibility checks, degraded modes |
| Sense | Misaligned timestamps or frames | Incorrect fusion, drift | Hardware timestamps, time synchronization, frame conventions |
| Sense | Perception misclassification | Wrong plan | Uncertainty propagation, multi-sensor cross-checks, conservative margins |
| Plan | No feasible plan | Robot stalls | Fallback behaviors, goal relaxation, request operator help |
| Plan | Plan too slow | Stale plan executed | Anytime planning, deadlines, plan validation before execution |
| Plan | Plan violates constraints | Collision or hardware stress | Independent constraint check after planning |
| Act | Actuator saturation or fault | Loss of tracking | Anti-windup, fault detection, degraded control |
| Act | Command stream lost | Uncontrolled motion | Command timeouts, watchdogs, safe-stop |
| Loop | Delay growth | Instability | Latency monitoring, budgets, backpressure |
| System | Crash of one module | Partial loss of function | Process isolation, supervision, restart policy consistent with safety |

Resilience patterns commonly applied across the loop:

- **Watchdogs and heartbeats** between stages
- **Bounded queues** with drop-oldest policy for sensor data
- **Fail-safe defaults** (de-energize or hold, as appropriate to the system)
- **Independent safety layer** that filters commands regardless of upstream health
- **Degraded operating modes** (reduced speed, restricted workspace)

#### Example: Stage Health Supervision

```python
import time

class StageMonitor:
    """Tracks heartbeat freshness for each SPA stage and drives a safe response."""
    def __init__(self, timeouts, on_fault):
        self.timeouts = timeouts                       # {"sense": 0.1, "plan": 1.0, "act": 0.02}
        self.last_beat = {k: time.monotonic() for k in timeouts}
        self.on_fault = on_fault

    def beat(self, stage):
        self.last_beat[stage] = time.monotonic()

    def check(self):
        now = time.monotonic()
        for stage, timeout in self.timeouts.items():
            if now - self.last_beat[stage] > timeout:
                self.on_fault(stage)                   # e.g. hold, decelerate, or stop
                return False
        return True

def handle_fault(stage):
    if stage == "plan":
        print("Planner late: continue current trajectory to a safe stop point")
    else:
        print(f"{stage} lost: command safe stop")

monitor = StageMonitor({"sense": 0.1, "plan": 1.0, "act": 0.02}, handle_fault)
```

### Testing Strategy by Stage

SPA's modular decomposition enables **stage-wise and loop-level testing**.

| Test Type | Scope | Technique |
| --- | --- | --- |
| Unit tests | Filters, planners, controllers | Deterministic inputs, injected clocks, fixed random seeds |
| Component tests | One stage with mocked neighbors | Replay recorded sensor data into Sense; feed synthetic world models into Plan; feed synthetic trajectories into Act |
| Contract tests | Interface conformance | Validate message fields, units, frames, timestamps |
| Software-in-the-loop | Full SPA stack against simulator | Physics simulation, scripted scenarios |
| Hardware-in-the-loop | Real controllers against simulated plant | Real-time plant model, fault injection |
| Recorded-data replay | Perception and estimation regression | Time-stamped logs replayed into the pipeline |
| Fault injection | Resilience | Drop sensors, delay messages, corrupt values, kill processes |
| Field trials | End-to-end validation | Staged, supervised, with safety limits |

#### Example: Testing the Act Stage in Isolation

```python
import unittest

class TestActuationStage(unittest.TestCase):
    def test_output_never_exceeds_limits(self):
        stage = ActuationStage(kp=50.0, ki=0.0, kd=0.0,
                               u_min=-5.0, u_max=5.0, max_du=100.0, cmd_timeout=1.0)
        stage.set_reference(1000.0)                   # absurdly large error
        u = stage.step(measurement=0.0, dt=0.001)
        self.assertLessEqual(abs(u), 5.0)             # saturation enforced

    def test_stale_command_decays_to_zero(self):
        stage = ActuationStage(kp=1.0, ki=0.0, kd=0.0,
                               u_min=-5.0, u_max=5.0, max_du=1.0, cmd_timeout=0.0)
        stage.prev_u = 3.0
        u = stage.step(measurement=0.0, dt=0.001)     # reference is immediately stale
        self.assertLess(u, 3.0)                       # decaying toward zero, not holding

if __name__ == "__main__":
    unittest.main()
```

#### Example: Replay-Based Regression for the Sense Stage

```python
def replay_regression(recording, pipeline, expected_estimates, tol):
    """Feed a recorded sensor log through the pipeline and compare estimates."""
    errors = []
    for stamp, raw in recording:
        est = pipeline.process(raw, stamp)
        ref = expected_estimates.get(stamp)
        if ref is not None:
            errors.append(abs(est - ref))
    assert max(errors) < tol, f"Estimation regression: max error {max(errors):.4f}"
```

**Key Points**

- Deterministic replay (fixed timestamps, seeds, and recorded inputs) is central to debugging and regression testing for Sense and Plan stages.
- Loop-level tests must include timing, not just functional correctness; a stage that is correct but slow can fail the system.

### Design Guidelines and Best Practices

1. **Make the loop structure explicit in the code layout.** Separate packages or modules for sense, plan, act, and shared interfaces, with dependencies pointing in one direction.
2. **Carry metadata with data.** Timestamps, coordinate frames, units, validity, and uncertainty should be first-class message fields.
3. **Decouple rates.** Let each stage run at its natural rate and hand off latest values through bounded, non-blocking mechanisms.
4. **Keep hard real-time code small and isolated.** Restrict the real-time path to control and safety; avoid dynamic allocation, blocking calls, and unbounded loops there.
5. **Put safety in an independent layer.** The safety function should not depend on the planner or perception.
6. **Design for replanning.** Assume plans become invalid; validate before and during execution.
7. **Use hardware abstraction.** Enable identical logic to run against simulation and real hardware.
8. **Budget and measure latency end to end.** Monitor tail latency, not only averages.
9. **Plan for degraded operation.** Define what each stage does when its inputs are missing, late, or untrustworthy.
10. **Log for replay.** Record enough timestamped data to reproduce incidents offline.
11. **Version interfaces.** Message and API changes should be explicit, since different components may be deployed at different versions.
12. **Wrap learned components.** When perception or planning is learned, surround it with monitors, constraint checks, and fallback logic.

### Common Pitfalls

- **Treating SPA as strictly sequential and single-threaded**, causing planning latency to stall control.
- **Planner reading raw sensors**, bypassing estimation and creating inconsistent world views.
- **Using arrival time instead of acquisition time**, corrupting fusion and delay compensation.
- **Ignoring uncertainty**, so the planner treats an estimate as ground truth.
- **Open-loop execution of long plans**, without monitoring for deviation or invalidation.
- **Blocking calls in the control path** (network I/O, logging, allocation, disk writes).
- **Mismatched frames and units** between stages, a frequent integration defect.
- **Putting safety logic inside the planner**, making it as complex and unverifiable as the planner itself.
- **No defined behavior on stage failure**, leading to undefined or hazardous outcomes when data is lost.
- **Over-tight coupling between stages**, preventing independent testing and replacement.
- **Assuming simulation success guarantees real-world behavior**, given the reality gap in dynamics and sensing.
- **Unbounded queues**, causing latency growth and eventual memory exhaustion when a consumer falls behind.

### Worked Example: Autonomous Mobile Robot Navigating to a Goal

Scenario: A warehouse mobile robot receives the goal "go to dock 7".

**Sense**

- Wheel encoders (500 Hz), IMU (200 Hz), and 2D LiDAR (25 Hz) publish timestamped data.
- A localization estimator fuses encoders, IMU, and LiDAR scan matching into a pose estimate with covariance in the `map` frame.
- A costmap builder converts LiDAR into a local occupancy grid and inflates obstacles by a safety margin.

**Plan**

- A global planner computes a route on the static map (event-driven, on goal receipt or blockage).
- A local planner generates a dynamically feasible trajectory around the newest obstacles (10 to 20 Hz), with velocity and acceleration limits.
- A behavior tree monitors progress: if no progress for a set time, it triggers recovery behaviors (back up, replan, request assistance).

**Act**

- A trajectory follower converts the reference into velocity commands (50 to 100 Hz).
- A motor controller runs closed-loop wheel velocity control (1 kHz) with current limiting.
- A safety-rated laser scanner and safety controller independently enforce protective stop fields.

```mermaid
flowchart LR
    ENC[Encoders 500 Hz] --> LOC[Localization / Estimator]
    IMU[IMU 200 Hz] --> LOC
    LID[LiDAR 25 Hz] --> LOC
    LID --> COST[Costmap Builder]
    LOC --> GP[Global Planner]
    COST --> LP[Local Planner 10-20 Hz]
    GP --> LP
    LOC --> LP
    LP --> TF[Trajectory Follower 50-100 Hz]
    TF --> MC[Motor Controller 1 kHz]
    MC --> WHL[Wheels]
    WHL -.-> ENC
    SLID[Safety Laser Scanner] --> SC[Safety Controller]
    SC -.->|protective stop| MC
    BT[Behavior Tree] -.->|goals, recovery| GP
    BT -.-> LP
```

Behavior under a disturbance: A person steps into the aisle.

1. The safety scanner's warning field triggers; the safety controller reduces the speed limit in hardware-level logic (independent of planning).
2. The costmap updates within one or two LiDAR scans; the local planner replans around or stops within its budget.
3. If the protective field is violated, the safety controller commands a protective stop regardless of what the planner is doing.
4. After the obstruction clears, the behavior tree resumes the goal.

This illustrates the layered interplay: fast, simple, independent reflexes protect safety, while slower planning restores progress.

### Comparison With Related Architectural Views

| View | Focus | Relationship to SPA |
| --- | --- | --- |
| Sense-Plan-Act | Functional pipeline and closed loop | Baseline decomposition |
| Layered (three-layer) architecture | Time scale and abstraction levels | Overlays multiple SPA loops at different rates |
| Behavior-based/subsumption | Reactive behavior arbitration | Emphasizes sense-act shortcuts bypassing global planning |
| Component/node graph (for example, ROS 2) | Deployment and communication structure | A concrete realization of SPA modules and data flow |
| Perception-Action loop (cognitive/learning view) | Continuous coupling of perception and action | SPA with tighter feedback and often learned mappings |
| OODA/observe-orient-decide-act | Decision cycle | Conceptual analog with an added orientation step |
| Skill-based / task-level architecture | Reusable capabilities coordinated by a supervisor | Structures the Plan stage into skills |

### Conclusion

From a software engineering standpoint, Sense-Plan-Act provides the organizing skeleton of robotics software: a closed loop that turns physical measurements into a world model, turns goals and models into plans, and turns plans into safe, timely physical actions. Its value lies in the clear separation of responsibilities, which supports modular interfaces, independent testing, explicit latency budgets, and isolation of safety-critical functions. Real systems extend the pure sequential pipeline into multi-rate, layered, and sometimes learned architectures, but they still resolve the same questions that SPA raises. Engineers applying SPA should carry rich metadata through interfaces, decouple stage rates with non-blocking handoffs, plan for replanning and degraded operation, keep real-time paths minimal, and place safety functions in an independent layer. Actual timing, robustness, and safety behavior depends on the hardware, middleware, algorithms, and operating environment, and must be validated on the target system.

**Related Topics**

- Reactive, behavior-based, and subsumption architectures
- Hybrid three-layer robot architectures
- Behavior trees and finite state machines for robot decision making
- State estimation, sensor fusion, and SLAM
- Motion planning algorithms (A*, RRT*, trajectory optimization, MPC)
- Feedback control fundamentals and trajectory tracking
- Robotics middleware and communication patterns (ROS 2 topics, services, actions; DDS)
- Coordinate frames, transforms, and time synchronization
- Real-time scheduling and latency analysis
- Independent safety layers and functional safety standards
- Simulation-based testing, replay, and hardware-in-the-loop
- Integrating learned components (perception, policies) into SPA with safety wrappers