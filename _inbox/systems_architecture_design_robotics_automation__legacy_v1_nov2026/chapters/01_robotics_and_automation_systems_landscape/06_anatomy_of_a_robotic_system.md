## Anatomy of a Robotic System


A robotic system is an integrated assembly of mechanical structure, actuation, sensing, computation, power, and software that together perceive an environment, decide on actions, and physically act on the world. Understanding its anatomy means understanding the subsystems, the interfaces between them, and the closed loops that bind them into a single functioning machine. This reference covers the canonical subsystems, the sense-plan-act control loop, the software stack, timing and safety concerns, and worked examples.

### Overview and Core Model

Every robotic system, from a fixed-base industrial arm to a mobile warehouse vehicle to a humanoid, can be decomposed into a small set of functional blocks connected by energy, signal, and data flows.

**Key Points**

- A robot is a **closed-loop system**: outputs (actions) change the environment, which changes the sensor readings, which feed back into the controller.
- The canonical functional blocks are: **mechanical structure**, **actuators**, **sensors**, **compute and control**, **power**, **communication**, **software**, and **safety**.
- Three flow types connect the blocks: **energy** (power to actuators), **signals** (sensor data, command setpoints), and **information** (state estimates, plans, and task goals).
- Design trade-offs are coupled: payload affects actuator size, which affects power draw, which affects battery mass, which affects payload again.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Robotic System Functional Blocks (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Robotic System Functional Blocks (svg_diagram)</text>
<rect x="30" y="60" width="150" height="60" fill="#e8f0fe" stroke="#1a73e8" />
<text x="105" y="95" text-anchor="middle">Environment</text>
<rect x="30" y="180" width="150" height="60" fill="#fef7e0" stroke="#f9ab00" />
<text x="105" y="215" text-anchor="middle">Sensors</text>
<rect x="300" y="180" width="160" height="60" fill="#e6f4ea" stroke="#188038" />
<text x="380" y="205" text-anchor="middle">Compute and Control</text>
<text x="380" y="222" text-anchor="middle" font-size="11">(perception, planning, control)</text>
<rect x="580" y="180" width="150" height="60" fill="#fce8e6" stroke="#d93025" />
<text x="655" y="215" text-anchor="middle">Actuators</text>
<rect x="580" y="60" width="150" height="60" fill="#f3e8fd" stroke="#9334e6" />
<text x="655" y="95" text-anchor="middle">Mechanical Structure</text>
<rect x="300" y="320" width="160" height="60" fill="#e8eaed" stroke="#5f6368" />
<text x="380" y="355" text-anchor="middle">Power System</text>
<line x1="105" y1="120" x2="105" y2="180" stroke="#333" stroke-width="2" />
<line x1="180" y1="210" x2="300" y2="210" stroke="#333" stroke-width="2" />
<line x1="460" y1="210" x2="580" y2="210" stroke="#333" stroke-width="2" />
<line x1="655" y1="180" x2="655" y2="120" stroke="#333" stroke-width="2" />
<line x1="580" y1="90" x2="180" y2="90" stroke="#333" stroke-width="2" stroke-dasharray="6,4" />
<line x1="380" y1="320" x2="380" y2="240" stroke="#d93025" stroke-width="2" />
<line x1="460" y1="350" x2="655" y2="350" stroke="#d93025" stroke-width="2" />
<line x1="655" y1="350" x2="655" y2="240" stroke="#d93025" stroke-width="2" />
<text x="112" y="155">measure</text>
<text x="222" y="200">signals</text>
<text x="505" y="200">commands</text>
<text x="662" y="155">motion</text>
<text x="330" y="80">physical interaction</text>
<text x="390" y="300" fill="#d93025">power</text>
</svg>

### Mechanical Structure

The mechanical structure is the physical body that transmits forces, defines the workspace, and determines the achievable kinematics.

**Components**

- **Links**: rigid members connecting joints. Stiffness, mass, and inertia directly influence dynamics and accuracy.
- **Joints**: connections permitting relative motion. Common types are revolute (rotation), prismatic (linear translation), spherical, and cylindrical.
- **End effector**: the tool interacting with the environment (gripper, welding torch, suction cup, sensor payload).
- **Base or chassis**: the fixed mount for manipulators, or the wheeled, tracked, or legged platform for mobile robots.
- **Transmission elements**: gears, harmonic drives, belts, cables, lead screws, and linkages that convert actuator output into joint motion.

**Kinematic Description**

A serial manipulator's pose is described by joint variables $\mathbf{q} = [q_1, q_2, \dots, q_n]^T$. Forward kinematics maps joint space to the end-effector pose:

$$\mathbf{x} = f(\mathbf{q})$$

The relationship between joint velocities and end-effector velocity uses the Jacobian $J(\mathbf{q})$:

$$\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

Degrees of freedom (DOF) count the independent motion variables. A rigid body in 3D space requires 6 DOF (3 translation, 3 rotation) for arbitrary pose; a manipulator with fewer than 6 cannot reach arbitrary poses, while one with more than 6 is **kinematically redundant**.

**Common Morphologies**

| Morphology | Typical Use | Characteristic |
| --- | --- | --- |
| Articulated arm (6-DOF) | Welding, assembly, palletizing | Large workspace, high dexterity |
| SCARA | Pick-and-place, electronics assembly | Fast planar motion, stiff in Z |
| Delta / parallel | High-speed packaging | Low moving mass, very fast |
| Cartesian / gantry | CNC, 3D printing, large-area handling | High rigidity, simple kinematics |
| Differential-drive mobile base | Indoor service robots | Simple, in-place rotation |
| Ackermann-steered vehicle | Outdoor autonomous vehicles | Car-like, nonholonomic |
| Legged platform | Rough-terrain traversal | Terrain adaptability, complex control |

### Actuation

Actuators convert energy (electrical, hydraulic, or pneumatic) into mechanical motion.

**Actuator Classes**

- **Electric motors**: the dominant choice. Types include brushed DC, brushless DC (BLDC), permanent-magnet synchronous motors (PMSM), stepper motors, and servo motors.
- **Hydraulic actuators**: very high force density; used in heavy machinery and some legged robots. Require pumps, fluid lines, and leak management.
- **Pneumatic actuators**: simple, fast, and compliant; used for grippers and simple pick-and-place. Difficult to position precisely.
- **Emerging actuators**: series elastic actuators (SEA), variable stiffness actuators, shape-memory alloys, and artificial muscles.

**Motor Drive Chain**

A typical electric joint has: motor, gearbox or transmission, output encoder, motor driver (power electronics), and often a brake.

The motor torque relates to current through the torque constant $K_t$:

$$\tau_m = K_t \, i$$

With a gear ratio $N$ and efficiency $\eta$, the output torque is approximately:

$$\tau_{out} = \eta \, N \, \tau_m$$

**Key Points**

- Higher gear ratios raise torque but increase **reflected inertia** (scaling with $N^2$), reduce **backdrivability**, and introduce backlash and friction.
- **Torque-controlled** joints enable compliant, force-sensitive behavior; **position-controlled** joints prioritize accuracy and stiffness.
- The motor driver typically closes fast inner loops (current, then velocity) in hardware or firmware at kilohertz rates.

### Sensing

Sensors provide the measurements the controller needs. They divide into two categories.

**Proprioceptive Sensors (internal state)**

- **Encoders** (incremental, absolute; optical, magnetic): joint angle and velocity.
- **Potentiometers and resolvers**: joint position.
- **Motor current sensors**: infer torque.
- **Inertial Measurement Units (IMU)**: accelerometers and gyroscopes for orientation and acceleration.
- **Force/torque sensors** (joint or wrist-mounted) and **strain gauges**: interaction forces.
- **Temperature and voltage monitors**: health and safety.

**Exteroceptive Sensors (external world)**

- **Cameras**: monocular, stereo, RGB-D, event cameras.
- **LiDAR**: 2D or 3D range scanning.
- **Radar and ultrasonic sensors**: range and obstacle detection, robust to lighting.
- **Tactile sensors**: contact and slip detection.
- **GNSS/GPS**: global position outdoors.
- **Microphones**: audio perception.

**Sensor Characteristics to Specify**

- **Resolution, range, and field of view**
- **Accuracy, precision, and noise** (often modeled as Gaussian with variance $\sigma^2$)
- **Update rate and latency**
- **Bias and drift** (especially for gyroscopes and IMUs)
- **Calibration**: intrinsic (e.g., camera lens model) and extrinsic (the rigid transform between sensor frames)

A common measurement model expresses a sensor reading $\mathbf{z}$ as a function of true state $\mathbf{x}$ plus noise:

$$\mathbf{z} = h(\mathbf{x}) + \mathbf{v}, \quad \mathbf{v} \sim \mathcal{N}(0, R)$$

### Compute and Control Hardware

The compute layer runs perception, planning, and control software. Most robots use a **tiered architecture** that separates hard real-time control from higher-level computation.

**Tiers**

1. **Motor drive / joint controller level**: microcontrollers or FPGAs running current and velocity loops at roughly 10 to 50 kHz.
2. **Real-time controller level**: an RTOS-based or real-time Linux controller running joint or Cartesian control loops, typically 250 Hz to 4 kHz.
3. **High-level compute level**: a general-purpose CPU/GPU (or embedded module) running perception, mapping, planning, and AI workloads at 1 to 100 Hz.
4. **Cloud/fleet level** (optional): fleet management, remote monitoring, map sharing, and offline learning.

**Key Points**

- **Determinism matters at the low tiers**: a missed control deadline can cause instability or unsafe motion.
- GPUs and NPUs accelerate vision and neural-network inference but are non-deterministic in latency relative to dedicated control hardware.
- The boundary between tiers is a frequent source of bugs; interface contracts (message rates, timestamps, units) must be explicit.

### Power System

The power subsystem supplies and distributes energy, and it constrains runtime and performance.

**Components**

- **Energy source**: mains supply (fixed robots), batteries (mobile robots; commonly Li-ion or LiFePO4), fuel cells, or tethers.
- **Battery Management System (BMS)**: monitors cell voltage, current, and temperature; protects against over-charge, over-discharge, and thermal events.
- **Power distribution**: DC-DC converters, fuses, contactors, and separate rails for logic versus motor power.
- **Regeneration and braking**: motors acting as generators during deceleration; braking resistors dissipate excess energy.
- **Emergency-stop power path**: hardware that can remove actuator power independent of software.

A first-order runtime estimate for a battery-powered robot:

$$t_{runtime} \approx \frac{E_{battery} \cdot \eta_{usable}}{P_{avg}}$$

where $E_{battery}$ is capacity in watt-hours, $\eta_{usable}$ accounts for depth-of-discharge limits and conversion losses, and $P_{avg}$ is average power draw.

**Design Considerations**

- **Separate logic and motor power** so motor current spikes and brownouts do not reset computers.
- Account for **peak versus average power**: acceleration and lifting create transient loads far above cruise power.
- **Thermal management**: motors, drivers, and compute modules all dissipate heat that affects continuous ratings.

### Communication and Buses

Subsystems exchange data over field buses, networks, and inter-process channels.

**Common Interfaces**

| Layer | Examples | Typical Use |
| --- | --- | --- |
| Chip/board level | SPI, I2C, UART | Sensors, small peripherals |
| Real-time field bus | CAN / CAN-FD, EtherCAT, PROFINET, CANopen | Motor drives, distributed I/O |
| General networking | Ethernet, Wi-Fi, 5G | Sensors, teleoperation, fleet links |
| Sensor streams | USB3, MIPI CSI, GigE Vision | Cameras and LiDAR |
| Software middleware | ROS 2 (DDS), MQTT, gRPC | Inter-process and inter-machine messaging |

**Key Points**

- **EtherCAT** is widely used for tightly synchronized multi-axis control because of its low latency and distributed-clock synchronization.
- **Time synchronization** across sensors and computers (using PTP/NTP or hardware triggers) is essential for sensor fusion.
- Bandwidth, latency, and jitter budgets should be computed early; high-rate camera and LiDAR data can saturate links.

### The Sense-Plan-Act Loop and Control Hierarchy

The behavior of a robot emerges from nested feedback loops running at different rates.

**Sense-Plan-Act (SPA)**

1. **Sense**: acquire raw data and estimate state.
2. **Plan**: decide what to do, from task-level goals down to trajectories.
3. **Act**: execute commands through actuators.

Modern architectures often blend SPA with **reactive** (behavior-based) layers, producing a **hybrid deliberative/reactive** architecture: a slow planner sets goals while fast reactive layers handle obstacle avoidance and disturbance rejection.

**Nested Control Loops**

- **Innermost**: current/torque loop (kHz to tens of kHz)
- **Middle**: velocity and position loop (hundreds of Hz to a few kHz)
- **Outer**: Cartesian, impedance, or trajectory-following loop (tens to hundreds of Hz)
- **Task/mission level**: behavior selection and planning (0.1 to 10 Hz)

A standard feedback controller is the PID law:

$$u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $e(t) = r(t) - y(t)$ is the error between reference and measured output.

For manipulators, computed-torque (inverse dynamics) control cancels nonlinear dynamics. The rigid-body dynamics are:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) = \boldsymbol{\tau}$$

where $M$ is the inertia matrix, $C$ captures Coriolis and centrifugal effects, and $\mathbf{g}$ is gravity torque.

```mermaid
flowchart TD
    subgraph Sense
        S1[Raw Sensor Data] --> S2[Filtering and Calibration]
        S2 --> S3[State Estimation and Perception]
    end
    subgraph Plan
        P1[Mission and Task Planning] --> P2[Motion Planning]
        P2 --> P3[Trajectory Generation]
    end
    subgraph Act
        A1[Feedback Controller] --> A2[Motor Drivers]
        A2 --> A3[Actuators and Mechanism]
    end
    S3 --> P1
    P3 --> A1
    A3 --> ENV[Environment]
    ENV --> S1
    S3 -.-> A1
```

### Software Architecture

Robot software is layered so that concerns such as hardware access, estimation, planning, and application logic remain modular.

**Typical Layers**

1. **Firmware / drivers**: hardware abstraction for sensors, drives, and I/O.
2. **Real-time control layer**: joint and Cartesian controllers, safety monitors.
3. **Perception and estimation**: SLAM, object detection, sensor fusion, localization.
4. **Planning and decision-making**: global and local planners, task planners, behavior trees, state machines.
5. **Application / mission layer**: workflows, user interfaces, fleet integration.
6. **Infrastructure**: logging, configuration, diagnostics, over-the-air updates.

**Middleware Patterns**

Frameworks such as **ROS 2** provide publish/subscribe topics, request/response services, long-running actions, and parameters, built over a data-distribution layer (DDS). Component nodes communicate by typed messages rather than direct calls, which decouples modules and simplifies testing and replay.

**Example: Minimal ROS 2 Node Structure**

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class SimpleAvoider(Node):
    """Reads range data (sense), decides (plan), publishes velocity (act)."""

    def __init__(self):
        super().__init__("simple_avoider")
        self.sub = self.create_subscription(
            LaserScan, "scan", self.on_scan, 10)
        self.pub = self.create_publisher(Twist, "cmd_vel", 10)
        self.safe_distance = 0.6  # meters

    def on_scan(self, msg: LaserScan):
        # Sense: nearest valid range reading
        valid = [r for r in msg.ranges if msg.range_min < r < msg.range_max]
        nearest = min(valid) if valid else float("inf")

        # Plan: trivial reactive rule
        cmd = Twist()
        if nearest < self.safe_distance:
            cmd.angular.z = 0.6   # rotate away
        else:
            cmd.linear.x = 0.3    # move forward

        # Act: publish command
        self.pub.publish(cmd)

def main():
    rclpy.init()
    node = SimpleAvoider()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == "__main__":
    main()
```

**Output**

When run against a laser scan source, the node publishes forward velocity commands until an obstacle is closer than 0.6 m, then publishes a rotation command until the path clears. Exact behavior depends on scan topic configuration, sensor field of view, and middleware quality-of-service settings.

### State Estimation and Perception

Robots rarely observe the true state directly. Estimators fuse noisy, delayed, multi-rate measurements into a coherent belief.

**Kalman Filter (Linear-Gaussian Case)**

Prediction:

$$\hat{\mathbf{x}}_{k|k-1} = F\,\hat{\mathbf{x}}_{k-1|k-1} + B\,\mathbf{u}_k$$



$$P_{k|k-1} = F\,P_{k-1|k-1}\,F^T + Q$$

Update:

$$K_k = P_{k|k-1} H^T \left(H P_{k|k-1} H^T + R\right)^{-1}$$



$$\hat{\mathbf{x}}_{k|k} = \hat{\mathbf{x}}_{k|k-1} + K_k\left(\mathbf{z}_k - H\hat{\mathbf{x}}_{k|k-1}\right)$$



$$P_{k|k} = (I - K_k H)\,P_{k|k-1}$$

Nonlinear variants include the Extended Kalman Filter (EKF), Unscented Kalman Filter (UKF), particle filters, and factor-graph optimization.

**Common Perception Functions**

- **Localization and mapping (SLAM)**: estimate pose while building a map.
- **Object detection and segmentation**: identify and delineate objects.
- **Pose estimation**: estimate object or human pose for grasping or interaction.
- **Free-space and obstacle estimation**: occupancy grids and costmaps for navigation.

### Planning and Decision-Making

Planning converts goals and world models into executable motion and behavior.

**Levels of Planning**

- **Task planning**: sequencing high-level actions (for example, pick, transport, place). Often symbolic or behavior-tree-based.
- **Path/motion planning**: computing collision-free paths through configuration space. Algorithm families include graph search (A*, D* Lite), sampling-based methods (RRT, PRM), and optimization-based methods.
- **Trajectory generation**: attaching time parameterization respecting velocity, acceleration, and jerk limits.
- **Local/reactive planning**: short-horizon obstacle avoidance and disturbance response.

A* evaluates nodes using the cost function:

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the cost from the start to node $n$ and $h(n)$ is an admissible heuristic estimate to the goal.

**Behavior Organization Options**

| Approach | Strength | Weakness |
| --- | --- | --- |
| Finite state machine | Simple, predictable | State explosion as complexity grows |
| Behavior tree | Modular, reusable, readable | Requires discipline in design |
| Hierarchical task network / PDDL | Powerful reasoning | Model authoring effort |
| Learned policies | Handle perception-rich tasks | Harder to verify and debug |

### Timing, Real-Time, and Latency

Correct robot behavior depends on **when** computations complete, not just their results.

**Key Concepts**

- **Hard real-time**: missing a deadline is a failure (for example, a servo loop).
- **Soft real-time**: occasional misses degrade quality (for example, a vision pipeline).
- **Jitter**: variation in loop period, which can degrade control performance.
- **End-to-end latency**: sensor capture to actuator response. Total latency is the sum across stages:

$$L_{total} = L_{sensor} + L_{transport} + L_{compute} + L_{actuation}$$

**Key Points**

- Stability margins in feedback loops shrink as delay grows; delay in a loop acts like added phase lag.
- Use real-time-capable operating systems or kernels (for example, PREEMPT_RT Linux) for control tiers, and isolate them with CPU pinning and priority scheduling. [Inference] Achievable jitter bounds depend heavily on hardware, kernel configuration, and system load.
- **Timestamp at the source** (at sensor capture), not at message arrival, so fusion algorithms can compensate for latency.

### Safety and Reliability

Safety is an architectural property, not a feature added at the end.

**Safety Mechanisms**

- **Emergency stop (E-stop)**: hardware-level power removal, independent of software.
- **Safety-rated monitored functions**: speed and separation monitoring, safe torque off (STO), safe limited speed, and workspace limits.
- **Watchdogs**: detect stalled software or lost communication and trigger a safe state.
- **Redundancy**: dual-channel sensing and dual-processor safety controllers for critical functions.
- **Fault detection and graceful degradation**: sensor plausibility checks, motor stall detection, and defined fallback behaviors.

**Relevant Standards (representative)**

- **ISO 10218** (industrial robots) and **ISO/TS 15066** (collaborative robots)
- **ISO 13849** and **IEC 62061** (safety of machinery control systems)
- **ISO 3691-4** (driverless industrial trucks)
- **IEC 61508** (functional safety)

Standards, versions, and applicability vary by region, application, and revision; verify requirements against current published editions for a specific deployment.

**Key Points**

- Keep the **safety function independent** of the main application software so that application bugs cannot disable protection.
- Define **safe states** explicitly for every failure mode (for example, brake-on and power-off versus hold-position).
- Perform hazard analysis (for example, HAZOP, FMEA) early, and log data to support incident analysis.

### Worked Example: Anatomy of a Differential-Drive Mobile Robot

A small indoor delivery robot illustrates how the subsystems map onto concrete components.

| Subsystem | Concrete Implementation |
| --- | --- |
| Mechanical | Aluminum chassis, two drive wheels, one or two casters, cargo bay |
| Actuation | Two BLDC hub motors with integrated gearing and motor drivers |
| Proprioception | Wheel encoders, IMU, motor current sensing, battery monitor |
| Exteroception | 2D LiDAR, forward depth camera, bumper switches, cliff sensors |
| Compute | Microcontroller for motor loops; embedded Linux computer for navigation |
| Power | 24 V Li-ion pack, BMS, separate 5 V and 12 V logic rails, E-stop contactor |
| Communication | CAN bus to motor drivers, Ethernet/USB to sensors, Wi-Fi to fleet server |
| Software | ROS 2 navigation stack: localization, global and local planners, behavior tree |
| Safety | Hardware E-stop, LiDAR-based protective field, watchdog on velocity commands |

**Differential-drive kinematics** relate wheel speeds to body motion. With wheel radius $r$, wheel separation $L$, and left/right wheel angular velocities $\omega_l, \omega_r$:

$$v = \frac{r(\omega_r + \omega_l)}{2}, \qquad \omega = \frac{r(\omega_r - \omega_l)}{L}$$

Inverting for commanded body velocity $(v, \omega)$:

$$\omega_r = \frac{v + \omega L/2}{r}, \qquad \omega_l = \frac{v - \omega L/2}{r}$$

**Example: Converting Body Velocity to Wheel Commands**

```python
def diff_drive_ik(v: float, w: float, wheel_radius: float, wheel_sep: float):
    """Return (omega_left, omega_right) in rad/s for body velocity (v, w)."""
    omega_r = (v + w * wheel_sep / 2.0) / wheel_radius
    omega_l = (v - w * wheel_sep / 2.0) / wheel_radius
    return omega_l, omega_r

# 0.5 m/s forward while turning at 0.4 rad/s; r = 0.1 m, L = 0.4 m
print(diff_drive_ik(0.5, 0.4, 0.1, 0.4))
```

**Output**



```
(4.2, 5.8)
```

The right wheel spins faster than the left, producing a gentle left turn while advancing.

### Integration Challenges and Design Trade-offs

**Common Pitfalls**

- **Frame and unit mismatches**: inconsistent coordinate frames, handedness, or units between modules.
- **Underestimated latency and jitter** between sensing and actuation.
- **Insufficient calibration** of extrinsics, leading to systematic perception errors.
- **Power-related resets** from motor transients sharing rails with compute.
- **Thermal derating** that silently reduces continuous performance.
- **Integration by accretion**: adding sensors and features without revisiting compute, bandwidth, and power budgets.

**Systematic Design Practice**

1. Define the **operational design domain** (environment, tasks, payloads, speeds, lifetime).
2. Derive **requirements** and allocate them to subsystems with explicit interfaces.
3. Build **budgets**: mass, power, compute, bandwidth, latency, and cost.
4. Prototype in **simulation** first, then progress to hardware-in-the-loop and full testing.
5. Instrument extensively: log, replay, and monitor for diagnosis and regression testing.

### Conclusion

A robotic system is best understood as a layered, closed-loop composition: a **mechanical body** shaped by kinematics, driven by **actuators**, informed by **sensors**, governed by **tiered compute and control**, sustained by a **power system**, connected by **communication buses**, orchestrated by **layered software**, and bounded by independent **safety mechanisms**. Mastering the interfaces and timing relationships between these blocks, rather than any single block in isolation, is what distinguishes robust system architecture from a collection of parts.

**Related Topics**

- Forward and inverse kinematics of serial manipulators
- Rigid-body dynamics and computed-torque control
- Sensor fusion and Kalman filtering in practice
- ROS 2 architecture: nodes, DDS, quality of service, and lifecycle management
- Motion planning algorithms: RRT, PRM, and trajectory optimization
- Real-time operating systems and deterministic control loops
- EtherCAT and industrial fieldbus design
- Functional safety and collaborative-robot standards
- Battery, power, and thermal design for mobile robots
- Simulation and digital twins for robotic system validation