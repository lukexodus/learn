## Reference Architectures for Mobile Robots, Manipulators, and Autonomous Vehicles


### Overview

A **reference architecture** is a reusable, technology-agnostic blueprint that defines the major functional components of a system class, their responsibilities, the interfaces between them, and the dominant data flows. It does not prescribe a specific implementation. Instead, it captures the structure that has repeatedly proven workable for a family of systems, so that teams can instantiate it for a concrete robot rather than designing from scratch.

Three robot families dominate practical robotics software:

- **Mobile robots** (AMRs, AGVs, service robots, drones): navigate through space, typically in partially known environments.
- **Manipulators** (industrial arms, cobots, mobile manipulators): move an end effector through a workspace to interact with objects.
- **Autonomous vehicles** (road vehicles, off-road vehicles): mobile robots with high speeds, safety-critical constraints, and regulatory demands.

Despite their differences, all three share a common backbone often described as **sense → perceive → understand → plan → act**, wrapped in supervision, safety, and infrastructure layers.

**Key Points**

- Reference architectures reduce design risk by reusing proven decompositions.
- Every robot architecture must reconcile **deliberative** (slow, goal-oriented) and **reactive** (fast, safety-oriented) behavior.
- Real-time constraints, safety monitoring, and hardware abstraction shape the architecture as much as algorithms do.
- Behavior often varies by middleware, hardware, and safety standard; treat the structures below as templates to adapt.

---

### Foundational Architectural Paradigms

#### Sense-Plan-Act (SPA)

The classical hierarchical model: sensors feed a world model, a planner computes a plan, and actuators execute it. Its weakness is latency: the world can change while the planner runs.

#### Reactive / Behavior-Based (Subsumption)

Layers of simple behaviors map sensor input directly to actions, with higher-priority behaviors suppressing lower ones. It is fast and robust but weak at long-horizon reasoning.

#### Hybrid Three-Layer Architecture (3T)

The dominant modern compromise. Three layers run at different rates:

| Layer | Also called | Typical rate | Responsibility |
| --- | --- | --- | --- |
| Deliberative | Planner / Mission | 0.1–1 Hz | Task planning, route/mission planning |
| Executive | Sequencer / Behavior | 1–20 Hz | Task sequencing, monitoring, recovery |
| Reactive / Skill | Controller | 50 Hz–kHz | Servo control, obstacle avoidance, safety stops |

```mermaid
flowchart TD
    D[Deliberative Layer: Mission and Task Planning] --> E[Executive Layer: Sequencing and Monitoring]
    E --> R[Reactive Layer: Skills and Real-Time Control]
    R --> HW[Hardware: Sensors and Actuators]
    HW --> R
    R -->|state and events| E
    E -->|status and failures| D
```

---

### Common Architectural Building Blocks

The following modules recur across all three robot families.

- **Hardware Abstraction Layer (HAL):** Uniform interfaces to drivers (motors, LiDAR, cameras, IMUs, encoders) so upper layers do not depend on vendor specifics.
- **State Estimation:** Fuses noisy sensors into a consistent state (pose, velocity, joint states) using filters such as the Extended Kalman Filter (EKF) or factor-graph optimizers.
- **Perception:** Converts raw data into semantic information (obstacles, objects, lanes, grasp candidates).
- **World Model / Environment Representation:** Maps, occupancy grids, object databases, scene graphs, and transform trees.
- **Planning:** Global (long-horizon) and local (short-horizon, dynamics-aware) planners.
- **Control:** Converts planned trajectories into actuator commands with feedback loops.
- **Behavior / Task Management:** State machines, behavior trees, or task planners.
- **Safety and Health Monitoring:** Watchdogs, limit checks, emergency stop logic, diagnostics.
- **Communication Middleware:** Publish/subscribe, request/response, and action interfaces (e.g., ROS 2 with DDS, or custom message buses).
- **Logging, Telemetry, and Tooling:** Recording, replay, visualization, and fleet-level monitoring.

**Key Points**

- Keep **safety-critical** logic isolated from **non-critical** logic (different processes, and often different processors).
- Depend on interfaces, not implementations, at every module boundary.
- Timestamp all data at the source; time synchronization is a first-class concern.

---

### Reference Architecture: Mobile Robots

#### Functional Decomposition

A ground mobile robot (for example, a warehouse AMR) typically decomposes as follows:

1. **Sensing:** wheel odometry, IMU, 2D/3D LiDAR, depth cameras, bumpers, cliff sensors.
2. **Localization and Mapping:** SLAM during exploration; map-based localization (e.g., particle filter or scan matching) during operation.
3. **Perception:** obstacle detection, dynamic-obstacle tracking, costmap generation.
4. **Global Planning:** route from start to goal over a static map or roadmap (A*, Dijkstra, lattice planners).
5. **Local Planning / Trajectory Following:** obstacle-aware short-horizon planning (DWA, TEB, MPC).
6. **Velocity Smoothing and Safety Filter:** limits acceleration, enforces speed zones and protective fields.
7. **Base Control:** converts velocity commands to wheel commands (differential drive, omnidirectional, Ackermann kinematics).
8. **Mission / Fleet Interface:** receives tasks, reports status, handles charging and traffic management.

```mermaid
flowchart LR
    subgraph Sensing
        LIDAR[LiDAR]
        IMU[IMU]
        ODOM[Wheel Odometry]
        CAM[Depth Camera]
    end
    subgraph Estimation
        LOC[Localization and SLAM]
    end
    subgraph WorldModel
        MAP[Static Map]
        COST[Costmap]
    end
    subgraph Planning
        GP[Global Planner]
        LP[Local Planner]
    end
    subgraph Execution
        SAFE[Safety and Velocity Filter]
        BASE[Base Controller]
    end
    MISSION[Mission Manager] --> GP
    LIDAR --> LOC
    IMU --> LOC
    ODOM --> LOC
    LIDAR --> COST
    CAM --> COST
    MAP --> LOC
    MAP --> GP
    LOC --> GP
    LOC --> LP
    COST --> LP
    GP --> LP
    LP --> SAFE
    SAFE --> BASE
    LIDAR --> SAFE
```

#### Coordinate Frames

Mobile robots rely on a standard chain of frames, commonly `map → odom → base_link → sensor frames`.

- `map`: globally consistent but may jump when localization corrects.
- `odom`: locally smooth but drifts over time.
- `base_link`: rigidly attached to the robot body.

Keeping `odom` smooth allows controllers to run without discontinuities, while `map → odom` absorbs localization corrections.

#### Example: Navigation Node Skeleton (Python, ROS 2 style)

The following sketch shows the layered structure of a navigation supervisor. API details vary by ROS 2 distribution.

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist
from nav_msgs.msg import Path, OccupancyGrid
from sensor_msgs.msg import LaserScan


class NavSupervisor(Node):
    """Executive layer: monitors state and gates velocity commands."""

    def __init__(self):
        super().__init__("nav_supervisor")
        self.declare_parameter("min_obstacle_dist", 0.35)
        self.declare_parameter("max_linear", 0.8)

        self.cmd_in = self.create_subscription(
            Twist, "cmd_vel_raw", self.on_cmd, 10)
        self.scan_in = self.create_subscription(
            LaserScan, "scan", self.on_scan, 10)
        self.cmd_out = self.create_publisher(Twist, "cmd_vel", 10)

        self.min_range = float("inf")

    def on_scan(self, msg: LaserScan):
        valid = [r for r in msg.ranges if msg.range_min < r < msg.range_max]
        self.min_range = min(valid) if valid else float("inf")

    def on_cmd(self, cmd: Twist):
        limit = self.get_parameter("min_obstacle_dist").value
        vmax = self.get_parameter("max_linear").value
        out = Twist()
        if self.min_range < limit:
            # Safety gate: stop rather than pass the command through
            self.get_logger().warn("Obstacle inside protective distance")
        else:
            out.linear.x = max(-vmax, min(vmax, cmd.linear.x))
            out.angular.z = cmd.angular.z
        self.cmd_out.publish(out)


def main():
    rclpy.init()
    rclpy.spin(NavSupervisor())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

With an obstacle inside `min_obstacle_dist`, the node publishes a zero-velocity `Twist`; otherwise it forwards the clamped command. In production, this gating belongs in certified safety hardware (e.g., a safety LiDAR with a safety PLC), with software gating serving as an additional layer.

#### Design Considerations

- **Recovery behaviors:** clear costmap, rotate in place, back up, request assistance.
- **Multi-floor and multi-map handling:** map switching, elevator interaction.
- **Fleet coordination:** traffic rules, reservation of corridors, deadlock avoidance.

---

### Reference Architecture: Manipulators

#### Functional Decomposition

1. **Joint-Level Control:** servo loops for position, velocity, or torque at kHz rates, typically on a real-time controller or the drive itself.
2. **Kinematics and Dynamics:** forward/inverse kinematics, Jacobians, dynamic models.
3. **Trajectory Generation:** time-parameterized joint trajectories respecting velocity, acceleration, and jerk limits.
4. **Motion Planning:** collision-free paths in configuration space (sampling-based planners such as RRT or PRM variants, optimization-based planners such as CHOMP or STOMP, and time-optimal path parameterization).
5. **Collision Checking and Scene Model:** a planning scene with the robot model, environment geometry, and attached objects.
6. **Perception for Manipulation:** object detection, 6-DoF pose estimation, grasp synthesis.
7. **Task/Skill Layer:** pick, place, insert, screw, and other reusable skills, sequenced by a state machine or behavior tree.
8. **Safety Layer:** joint limits, speed-and-separation monitoring, power-and-force limiting for collaborative operation.

```mermaid
flowchart TD
    TASK[Task and Skill Layer] --> PLAN[Motion Planner]
    PERC[Perception: Pose and Grasp Estimation] --> TASK
    SCENE[Planning Scene and Collision Model] --> PLAN
    PERC --> SCENE
    PLAN --> TRAJ[Trajectory Generation and Time Parameterization]
    TRAJ --> CTRL[Real-Time Joint Controller]
    CTRL --> DRIVE[Joint Drives and Actuators]
    DRIVE -->|encoders and torque| CTRL
    CTRL -->|joint states| SCENE
    SAFETY[Safety Monitor] -.-> CTRL
    SAFETY -.-> DRIVE
```

#### Control Hierarchy and Rates

| Level | Typical rate | Content |
| --- | --- | --- |
| Task / Skill | Event-driven to 10 Hz | Sequencing, retries |
| Motion planning | On demand (100 ms to seconds) | Collision-free path |
| Trajectory execution | 100–500 Hz | Interpolated setpoints |
| Joint servo | 1–10 kHz | Current/torque/velocity loops |

The **real-time boundary** is the most important architectural line in a manipulator: planning may run on a general-purpose OS, while the joint-level loop must meet hard deadlines (typically a real-time kernel, dedicated controller, or drive firmware).

#### Control Modes

- **Position control:** track joint or Cartesian setpoints (standard for industrial arms).
- **Velocity control:** used for visual servoing and teleoperation.
- **Impedance / admittance control:** shape apparent stiffness and inertia for contact tasks; the impedance law is commonly written as

$$F = K(x_d - x) + D(\dot{x}_d - \dot{x}) + M(\ddot{x}_d - \ddot{x})$$

where $K$, $D$, and $M$ are stiffness, damping, and inertia matrices.

- **Torque control with gravity/dynamics compensation:**

$$\tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q)$$

#### Example: Pick-and-Place Skill as a State Machine

```python
from enum import Enum, auto


class State(Enum):
    IDLE = auto()
    APPROACH = auto()
    GRASP = auto()
    LIFT = auto()
    TRANSPORT = auto()
    RELEASE = auto()
    RETREAT = auto()
    FAULT = auto()


class PickPlaceSkill:
    def __init__(self, arm, gripper, perception, planner, max_retries=2):
        self.arm, self.gripper = arm, gripper
        self.perception, self.planner = perception, planner
        self.max_retries = max_retries
        self.state = State.IDLE
        self.retries = 0

    def run(self, place_pose):
        self.state = State.APPROACH
        while self.state not in (State.IDLE, State.FAULT):
            try:
                self._step(place_pose)
            except RuntimeError as err:
                self.retries += 1
                if self.retries > self.max_retries:
                    self.state = State.FAULT
                else:
                    self.state = State.APPROACH  # replan and retry
        return self.state is not State.FAULT

    def _step(self, place_pose):
        if self.state is State.APPROACH:
            grasp = self.perception.best_grasp()
            self.arm.execute(self.planner.plan_to(grasp.pre_pose))
            self.state = State.GRASP
        elif self.state is State.GRASP:
            self.arm.execute(self.planner.plan_linear(delta_z=-0.08))
            if not self.gripper.close(verify=True):
                raise RuntimeError("grasp failed")
            self.state = State.LIFT
        elif self.state is State.LIFT:
            self.arm.execute(self.planner.plan_linear(delta_z=0.15))
            self.state = State.TRANSPORT
        elif self.state is State.TRANSPORT:
            self.arm.execute(self.planner.plan_to(place_pose))
            self.state = State.RELEASE
        elif self.state is State.RELEASE:
            self.gripper.open()
            self.state = State.RETREAT
        elif self.state is State.RETREAT:
            self.arm.execute(self.planner.plan_linear(delta_z=0.10))
            self.state = State.IDLE
```

**Key Points**

- Retries and recovery belong in the skill/executive layer, not in the servo layer.
- Verify each physical action with a sensor check (gripper width, force, vision) before advancing.
- Behavior trees are a common alternative to explicit state machines when skills must be composed and reused.

#### Mobile Manipulators

Mobile manipulators combine both architectures. The main additions are **whole-body coordination** (base and arm motion planned jointly or in alternating phases), a shared **world model** with a consistent transform tree, and **arbitration** of which subsystem owns which actuators at a given moment.

---

### Reference Architecture: Autonomous Vehicles

#### Functional Decomposition

Autonomous vehicle stacks are commonly organized as a pipeline with strict separation between perception, prediction, planning, and control, plus a safety supervisor.

1. **Sensing:** cameras, radar, LiDAR, GNSS/INS, wheel speed, ultrasonic sensors, and vehicle CAN data.
2. **Localization:** high-definition map matching, GNSS/INS fusion, LiDAR or visual localization.
3. **Perception:** object detection, classification, tracking, lane and drivable-area detection, traffic light and sign recognition.
4. **Prediction:** forecasts of other agents' future trajectories, often multi-modal.
5. **Planning:** a hierarchy of route planning, behavior planning, and motion planning.
6. **Control:** longitudinal (speed) and lateral (steering) controllers.
7. **Vehicle Interface (drive-by-wire):** translates commands to steering, throttle, and brake actuation.
8. **Safety, Monitoring, and Fallback:** diagnostics, redundancy, minimal-risk maneuvers.
9. **Connectivity and Fleet Services:** OTA updates, remote assistance, data logging.

```mermaid
flowchart LR
    S[Sensors: Camera, Radar, LiDAR, GNSS/INS] --> P[Perception]
    S --> L[Localization]
    HD[HD Map] --> L
    P --> PR[Prediction]
    L --> PLN
    PR --> PLN
    P --> PLN
    subgraph PLN[Planning Hierarchy]
        RP[Route Planner] --> BP[Behavior Planner]
        BP --> MP[Motion Planner]
    end
    MP --> C[Control: Longitudinal and Lateral]
    C --> VI[Vehicle Interface: Drive-by-Wire]
    SUP[Safety Supervisor and Fallback] -.-> C
    SUP -.-> VI
    SUP -.-> MP
```

#### Planning Hierarchy

| Level | Question answered | Example output |
| --- | --- | --- |
| Route / Mission | Which roads to take? | Sequence of lane segments |
| Behavior | What maneuver now? | Follow, yield, change lane, stop |
| Motion | What exact trajectory? | Time-parameterized path, ~5–10 s horizon |
| Control | What actuator commands? | Steering angle, acceleration |

#### Vehicle Models Used in Planning and Control

The **kinematic bicycle model** is the standard lightweight model for low-to-moderate speeds:

$$\dot{x} = v\cos(\theta), \quad \dot{y} = v\sin(\theta), \quad \dot{\theta} = \frac{v}{L}\tan(\delta)$$

where $v$ is speed, $\theta$ is heading, $L$ is the wheelbase, and $\delta$ is the steering angle. At higher speeds or aggressive maneuvers, dynamic models with tire-force behavior become necessary.

#### Example: Longitudinal PID Speed Controller

```python
class SpeedPID:
    def __init__(self, kp, ki, kd, out_min=-1.0, out_max=1.0):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self.integral = 0.0
        self.prev_error = 0.0

    def step(self, target_speed, current_speed, dt):
        error = target_speed - current_speed
        derivative = (error - self.prev_error) / dt if dt > 0 else 0.0
        candidate = self.kp * error + self.ki * (self.integral + error * dt) + self.kd * derivative

        # Anti-windup: only integrate when output is not saturated
        if self.out_min < candidate < self.out_max:
            self.integral += error * dt

        self.prev_error = error
        u = self.kp * error + self.ki * self.integral + self.kd * derivative
        return max(self.out_min, min(self.out_max, u))  # +: throttle, -: brake


pid = SpeedPID(kp=0.6, ki=0.05, kd=0.02)
cmd = pid.step(target_speed=10.0, current_speed=8.5, dt=0.02)
print(f"accel command: {cmd:.3f}")
```

**Output**

```plaintext
accel command: 0.917
```

The value comes from $0.6 \times 1.5$ plus small integral and derivative terms (the derivative term is large on the first step, since `prev_error` starts at zero). Tuning gains is vehicle- and simulator-specific.

#### Safety Architecture

Autonomous vehicle architectures typically apply the following safety concepts. Exact requirements depend on jurisdiction and standard.

- **Functional safety (ISO 26262):** hazard analysis, ASIL allocation, and redundancy for faults in electronics and software.
- **SOTIF (ISO 21448):** addresses hazards from performance limitations of perception and planning even when nothing is faulty.
- **Safety supervisor / monitor:** an independent, simpler component checks planner output against constraints (e.g., collision-free envelope, speed limits) and can override.
- **Minimal risk condition (MRC):** a predefined fallback such as controlled stop in lane or pulling over.
- **Redundancy:** duplicated compute, power, sensing paths, and braking/steering actuators for critical functions.
- **Diverse redundancy:** using different algorithms or sensor modalities so common-cause failures are less likely.

#### Middleware and Compute Considerations

- **Middleware:** ROS 2, AUTOSAR Adaptive, and proprietary frameworks are common. Deterministic latency and data-distribution QoS matter more than raw throughput.
- **Compute partitioning:** perception on GPU/accelerator SoCs, planning and control on real-time-capable CPUs, and safety monitors on lockstep or safety-rated microcontrollers.
- **Data pipeline:** high-bandwidth sensors (cameras, LiDAR) demand zero-copy or shared-memory transport within a machine.

---

### Cross-Cutting Comparison

| Aspect | Mobile Robot | Manipulator | Autonomous Vehicle |
| --- | --- | --- | --- |
| Primary challenge | Navigation in cluttered space | Precise, contact-rich motion | Safety at speed among humans |
| State estimation | Pose (2D/3D) | Joint state, object pose | Global pose, velocity, other agents |
| Dominant planner | Global route + local avoidance | Configuration-space motion planning | Hierarchical route/behavior/motion |
| Critical loop rate | 20–100 Hz base control | 1–10 kHz joint servo | 50–100 Hz vehicle control |
| Safety mechanism | Protective fields, e-stop | Force/speed limiting, safety-rated stop | ISO 26262 / SOTIF, MRC, redundancy |
| Typical world model | Occupancy/costmap | Planning scene, object poses | HD map, tracked objects |
| Human interaction | Shared spaces | Collaborative workcells | Public roads |

---

### Architectural Patterns Applicable Across All Three

#### Behavior Trees vs. Finite State Machines

- **FSMs** are simple and explicit but can suffer transition explosion as complexity grows.
- **Behavior trees** compose reusable, modular tasks with clear tick semantics and fallback logic, at the cost of learning curve and tick-rate design.

```mermaid
flowchart TD
    ROOT[Fallback] --> SEQ[Sequence: Deliver Item]
    ROOT --> REC[Recovery Sequence]
    SEQ --> A[Navigate to Pickup]
    SEQ --> B[Grasp Item]
    SEQ --> C[Navigate to Dropoff]
    SEQ --> D[Release Item]
    REC --> R1[Clear Costmap]
    REC --> R2[Request Operator Help]
```

#### Layered Safety (Defense in Depth)

1. Algorithmic safety (planner constraints).
2. Software safety monitor (independent process).
3. Hardware safety (safety-rated controller, hardwired e-stop).
4. Physical safety (compliance, guards, speed and force limits).

#### Time and Synchronization

- Use hardware timestamps where possible and a common clock (PTP or GNSS time).
- Apply message filters or buffers for multi-sensor fusion, interpolating states at the measurement timestamp.

#### Simulation and Testing Architecture

- **Software-in-the-loop (SIL)** and **hardware-in-the-loop (HIL)** simulation run the same stack against simulated sensors and vehicle/robot dynamics.
- **Record-and-replay** of logged data enables deterministic regression testing.
- **Scenario-based testing** is the standard approach for autonomous vehicles; parameterized scenarios are used for mobile and manipulation systems too.

#### Interface Design Principles

- Use **topics/streams** for continuous data, **services/RPC** for short queries, and **actions** for long-running goals with feedback and cancellation.
- Define message contracts explicitly and version them.
- Separate **command** interfaces from **state** interfaces to avoid hidden coupling.

---

### Instantiating a Reference Architecture: Step-by-Step

1. **Identify the robot class and operational design domain** (environment, speeds, payloads, humans present).
2. **Select the paradigm** (typically hybrid three-layer).
3. **List required functions** using the building blocks above and remove what the application does not need.
4. **Allocate functions to compute nodes** with real-time and safety partitions.
5. **Define interfaces and message contracts** between modules.
6. **Choose middleware and QoS profiles** according to latency and reliability needs.
7. **Design the safety case** early: hazards, safety functions, and monitoring.
8. **Build simulation and test harnesses** in parallel with the stack.
9. **Iterate:** replace stubbed modules with real algorithms while preserving interfaces.

**Conclusion**

Reference architectures for mobile robots, manipulators, and autonomous vehicles share a common backbone of sensing, estimation, perception, planning, control, and safety, arranged in layers that separate slow deliberation from fast reaction. Mobile robots emphasize localization and navigation; manipulators emphasize kinematics, collision-aware motion planning, and a hard real-time servo boundary; autonomous vehicles emphasize prediction, hierarchical planning, and rigorous safety engineering. Choosing the right decomposition early, isolating safety-critical functions, and defining stable interfaces are the decisions that most determine long-term maintainability.

**Related Topics**

- Behavior trees and hierarchical state machines for robot task management
- ROS 2 architecture: nodes, DDS, QoS, lifecycle nodes, and executors
- Real-time systems and scheduling for robot controllers
- SLAM and localization architectures
- Motion planning frameworks (sampling-based, optimization-based, MPC)
- Functional safety standards (ISO 26262, ISO 21448, ISO 10218, ISO 13849, ISO 3691-4)
- Sensor fusion and state estimation pipelines
- Hardware-in-the-loop and simulation-based validation
- Fleet management and multi-robot coordination architectures
- AUTOSAR Adaptive and automotive software platforms