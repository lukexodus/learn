## Characteristics of Cyber Physical Systems


### Overview

A **Cyber-Physical System (CPS)** is an engineered system in which computational elements (software, networks, control logic) are tightly integrated with, and continuously interact with, physical processes (mechanical, electrical, chemical, biological, or environmental dynamics). Robots, autonomous vehicles, industrial automation cells, smart grids, medical devices, and building management systems are all CPS.

What distinguishes a CPS from a purely software system is that **correctness depends not only on logical results but also on physical consequences and timing**. What distinguishes it from a purely mechanical or electrical system is that **behavior is defined substantially by software** that can be updated, networked, and reasoned about.

A concise formal view models a CPS as a feedback interconnection of a physical plant and a cyber controller:

$$\dot{x}(t) = f(x(t), u(t), w(t)), \qquad y(t) = h(x(t), v(t))$$



$$u_k = \pi(y_{k}, y_{k-1}, \dots, r_k), \quad t_k = kT$$

where $x(t)$ is the continuous physical state, $u$ is the actuation input, $w$ is process disturbance, $y$ is the measured output, $v$ is sensor noise, $\pi$ is the discrete-time control policy running with sampling period $T$, and $r_k$ is the reference or goal. The mixture of continuous dynamics ($\dot{x}$) and discrete computation ($u_k$) is the defining structural feature.

### High-Level Architecture

```mermaid
flowchart LR
    ENV[Physical Environment / Plant] -->|physical quantities| SENS[Sensors]
    SENS -->|sampled signals| PERC[Perception and State Estimation]
    PERC --> DEC[Decision / Planning]
    DEC --> CTRL[Control Software]
    CTRL -->|commands| ACT[Actuators]
    ACT -->|forces, motion, energy| ENV
    CTRL <-->|network| NET[Networks / Cloud / Fleet]
    HMI[Human Operator] <--> DEC
    SAFE[Safety Monitor] -. supervises .-> CTRL
    SAFE -. can override .-> ACT
```

### Core Characteristics

#### 1. Tight Coupling of Computation and Physics

- Software outputs directly cause physical effects (motion, heat, pressure, force), and physical state directly drives software inputs.
- The **sensing → computing → actuation** loop is the fundamental behavioral unit.
- Software defects can therefore produce **physical harm or damage**, not just incorrect data.
- Physical laws (inertia, friction, thermal lag, saturation) constrain what software can achieve; software must model or compensate for them.

**Key Points**

- Correctness is a property of the *combined* cyber-physical behavior, not the code alone.
- Verification must include a model or a testbed of the physical environment.

#### 2. Hybrid Dynamics (Continuous and Discrete Behavior)

A CPS combines **continuous-time** physical evolution with **discrete** events and modes:

- Continuous: joint angles, velocities, temperatures, battery charge.
- Discrete: mode switches (idle → homing → operating → fault), state machine transitions, task scheduling, network messages.

This is formalized as a **hybrid automaton**, where each discrete mode $q$ has its own continuous dynamics:

$$\dot{x} = f_q(x, u), \quad x \in \text{Inv}(q)$$

with guarded transitions $q \to q'$ when a guard condition $g(x)$ is satisfied.

**Example**: A mobile robot's motion controller

```python
from enum import Enum, auto

class Mode(Enum):
    IDLE = auto()
    ACCELERATE = auto()
    CRUISE = auto()
    BRAKE = auto()
    E_STOP = auto()

class MotionController:
    def __init__(self, v_target: float, a_max: float):
        self.mode = Mode.IDLE
        self.v_target = v_target
        self.a_max = a_max

    def step(self, v: float, obstacle_dist: float, dt: float) -> float:
        """Discrete mode logic wrapping continuous velocity control.
        Returns commanded acceleration."""
        # Guard conditions (discrete transitions driven by continuous state)
        if obstacle_dist < 0.3:
            self.mode = Mode.E_STOP
        elif self.mode == Mode.IDLE:
            self.mode = Mode.ACCELERATE
        elif self.mode == Mode.ACCELERATE and v >= self.v_target:
            self.mode = Mode.CRUISE
        elif self.mode == Mode.CRUISE and obstacle_dist < 1.5:
            self.mode = Mode.BRAKE
        elif self.mode == Mode.BRAKE and obstacle_dist >= 1.5:
            self.mode = Mode.CRUISE

        # Mode-specific continuous behavior
        if self.mode == Mode.ACCELERATE:
            return self.a_max
        if self.mode == Mode.CRUISE:
            return 0.5 * (self.v_target - v)   # proportional hold
        if self.mode == Mode.BRAKE:
            return -self.a_max
        return -2.0 * self.a_max if v > 0 else 0.0  # E_STOP / IDLE
```

**Key Points**

- Mode changes are triggered by continuous quantities crossing thresholds (guards).
- Hybrid behavior makes exhaustive testing hard because the state space is continuous.
- Chattering (rapid mode switching near a guard boundary) is a classic hybrid-system failure; hysteresis is the usual mitigation.

#### 3. Real-Time and Timing Criticality

Timing is part of the functional specification. A correct value delivered too late can be a wrong answer.

| Timing Concept | Description |
| --- | --- |
| **Deadline** | Latest time by which a computation must complete |
| **Period** | Interval between successive executions of a periodic task |
| **Latency** | Delay from stimulus (sensor sample) to response (actuation) |
| **Jitter** | Variation in period or latency between iterations |
| **WCET** | Worst-Case Execution Time of a task |

Real-time classifications:

- **Hard real-time**: missing a deadline is a system failure (e.g., motor current loop, airbag deployment).
- **Firm real-time**: a late result is discarded and has no value, but the system tolerates occasional misses.
- **Soft real-time**: a late result is degraded in value (e.g., visualization, logging).

A classical schedulability test for rate-monotonic scheduling with $n$ periodic tasks (Liu and Layland bound) is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the WCET and $T_i$ is the period of task $i$. This is a sufficient (not necessary) condition.

**Example**: Fixed-rate control loop with jitter measurement (Python, illustrative)

```python
import time

PERIOD = 0.010  # 10 ms control period (100 Hz)

def control_loop(read_sensor, compute, write_actuator, n_iter=1000):
    jitters = []
    next_deadline = time.perf_counter() + PERIOD
    for _ in range(n_iter):
        y = read_sensor()
        u = compute(y)
        write_actuator(u)

        # Sleep until the absolute next deadline (avoids cumulative drift)
        now = time.perf_counter()
        if now > next_deadline:
            jitters.append(now - next_deadline)  # deadline miss magnitude
        else:
            time.sleep(next_deadline - now)
        next_deadline += PERIOD
    return jitters
```

> A general-purpose OS with a garbage-collected runtime (such as CPython on a standard Linux kernel) does not provide hard real-time guarantees. Production hard real-time loops typically use an RTOS or a PREEMPT_RT-patched kernel with compiled languages. [Inference: exact achievable jitter depends on hardware, kernel configuration, and system load.]

#### 4. Sensing, Actuation, and the Physical Interface

- **Sensors** convert physical quantities to signals: encoders, IMUs, LiDAR, cameras, force/torque sensors, thermocouples.
- **Actuators** convert commands to physical effects: motors, hydraulic cylinders, valves, heaters.
- The interface introduces non-idealities the software must handle:
  - **Quantization** (ADC resolution)
  - **Sampling** (Nyquist limit: sample rate $f_s > 2 f_{max}$ to avoid aliasing)
  - **Noise, bias, drift, and dropouts**
  - **Actuator saturation, backlash, deadband, and rate limits**
  - **Calibration and sensor synchronization** (timestamp alignment across sensors)

**Example**: Simple defensive sensor handling

```python
import math

def validate_reading(value, prev, lo, hi, max_rate, dt):
    """Reject implausible sensor values before they reach the controller."""
    if math.isnan(value) or not (lo <= value <= hi):
        return prev, False                      # out of physical range
    if abs(value - prev) / dt > max_rate:
        return prev, False                      # physically implausible jump
    return value, True

def saturate(u, u_min, u_max):
    return max(u_min, min(u_max, u))            # respect actuator limits
```

#### 5. Feedback Control and Closed-Loop Behavior

CPS commonly operate in **closed loops**, where outputs are measured and fed back to correct behavior in the presence of disturbances and model error.

The canonical discrete PID controller:

$$u_k = K_p e_k + K_i T \sum_{j=0}^{k} e_j + K_d \frac{e_k - e_{k-1}}{T}, \qquad e_k = r_k - y_k$$

**Example**: PID controller with anti-windup

```python
class PID:
    def __init__(self, kp, ki, kd, u_min, u_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.u_min, self.u_max = u_min, u_max
        self.integral = 0.0
        self.prev_error = 0.0

    def update(self, setpoint, measurement, dt):
        error = setpoint - measurement
        derivative = (error - self.prev_error) / dt
        candidate_integral = self.integral + error * dt

        u = self.kp * error + self.ki * candidate_integral + self.kd * derivative
        u_sat = max(self.u_min, min(self.u_max, u))

        # Anti-windup: only accept the integral update if not saturated
        if u == u_sat:
            self.integral = candidate_integral

        self.prev_error = error
        return u_sat
```

**Key Points**

- Stability, settling time, overshoot, and robustness are properties of the closed loop.
- Sampling period, latency, and jitter directly degrade control performance and can destabilize a loop.
- Feedback lets a CPS tolerate model uncertainty, but a delayed or lost feedback path is a primary failure mode.

#### 6. Concurrency and Heterogeneity

A CPS is inherently **concurrent**: many activities occur simultaneously and at different rates.

- Multiple loops at different rates (e.g., 1 kHz current loop, 100 Hz velocity loop, 10 Hz planner, 1 Hz telemetry).
- Heterogeneous compute: microcontrollers, PLCs, real-time CPUs, GPUs, FPGAs.
- Heterogeneous software: firmware, RTOS tasks, middleware (e.g., ROS 2, DDS, OPC UA), cloud services.
- Heterogeneous models of computation: continuous-time, discrete-event, dataflow, state machines.

```mermaid
flowchart TB
    subgraph L3[Cloud / Enterprise - seconds to hours]
        FLEET[Fleet Management]
        ANALYTICS[Analytics / Digital Twin]
    end
    subgraph L2[Edge / Supervisory - 10 ms to 1 s]
        PLAN[Path Planning]
        PERC[Perception]
        SUP[Task Supervisor]
    end
    subgraph L1[Real-Time Control - 0.1 ms to 10 ms]
        VEL[Velocity Loop]
        CUR[Current / Torque Loop]
        SAFETY[Safety Controller]
    end
    subgraph L0[Physical - continuous]
        MOT[Motors and Mechanics]
        SEN[Sensors]
    end
    L3 --> L2
    L2 --> L1
    L1 --> L0
    L0 --> L1
    L1 --> L2
    L2 --> L3
```

Concurrency risks include race conditions on shared state, priority inversion, deadlock, and non-deterministic message ordering.

#### 7. Distribution and Networked Operation

CPS are frequently **distributed** across multiple nodes connected by networks, which introduces:

- **Communication latency, jitter, and packet loss**
- **Clock synchronization** requirements (e.g., PTP/IEEE 1588, NTP with limitations)
- **Partial failure**: some nodes or links fail while others continue
- **Bandwidth constraints** and message prioritization
- **Determinism requirements** in industrial networks (e.g., Time-Sensitive Networking, EtherCAT, PROFINET, CAN)

**Key Points**

- A Networked Control System must be designed for delayed and lost measurements, not only ideal links.
- Time is a shared resource; unsynchronized clocks corrupt sensor fusion and logging.
- Typical mitigations include timestamping at the source, watchdogs, heartbeat messages, and sequence numbers.

**Example**: Heartbeat watchdog

```python
import time

class Watchdog:
    def __init__(self, timeout_s, on_timeout):
        self.timeout_s = timeout_s
        self.on_timeout = on_timeout
        self.last_beat = time.monotonic()

    def beat(self):
        self.last_beat = time.monotonic()

    def check(self):
        if time.monotonic() - self.last_beat > self.timeout_s:
            self.on_timeout()      # e.g., command a safe stop

wd = Watchdog(0.2, on_timeout=lambda: print("Comms lost: entering safe state"))
```

#### 8. Uncertainty, Noise, and Environmental Variability

The physical world is only partially observable and never perfectly modeled.

- **Sensor noise** and **process disturbance** ($v$, $w$ in the system model).
- **Model uncertainty**: parameters change with wear, payload, temperature.
- **Unstructured environments**: lighting, terrain, humans, weather.
- **Stochastic estimation** is therefore standard, e.g., the Kalman filter for a linear system with Gaussian noise:

$$\hat{x}_{k|k-1} = A\hat{x}_{k-1|k-1} + Bu_{k-1}$$



$$K_k = P_{k|k-1}H^\top\left(HP_{k|k-1}H^\top + R\right)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k\left(y_k - H\hat{x}_{k|k-1}\right)$$

Here $\hat{x}$ is the state estimate, $P$ the estimate covariance, $R$ the measurement noise covariance, and $K_k$ the Kalman gain.

#### 9. Safety-Criticality

Because CPS act on the physical world, failures can injure people, damage equipment, or harm the environment.

- **Safety** (avoiding unacceptable harm) is a first-class requirement, distinct from **security** and **reliability**.
- Typical safety mechanisms:
  - **Emergency stop (E-stop)** and **safe torque off (STO)**
  - **Safety-rated controllers/PLCs** separate from the main controller
  - **Interlocks, light curtains, speed and separation monitoring**
  - **Watchdogs and fail-safe defaults** (de-energize to a safe state)
  - **Redundancy** (dual-channel, voting, diverse implementations)
- Relevant standards families (verify current editions for a given project): IEC 61508 (functional safety), ISO 13849 and IEC 62061 (machinery safety), ISO 10218 (industrial robots), ISO/TS 15066 (collaborative robots), ISO 26262 (automotive), IEC 62304 (medical device software).

**Example**: Independent safety supervisor pattern

```python
class SafetySupervisor:
    """Runs independently of the main controller; can only make the system safer."""
    def __init__(self, v_limit, torque_limit):
        self.v_limit = v_limit
        self.torque_limit = torque_limit
        self.tripped = False

    def filter_command(self, cmd_torque, measured_v, estop_pressed, comms_ok):
        if estop_pressed or not comms_ok or abs(measured_v) > self.v_limit:
            self.tripped = True
        if self.tripped:
            return 0.0                                   # safe state
        return max(-self.torque_limit, min(self.torque_limit, cmd_torque))
```

**Key Points**

- Safety functions should be simple, independent, and verifiable, ideally not dependent on complex perception or planning software.
- A tripped safe state should require a deliberate, explicit reset.

#### 10. Reliability, Fault Tolerance, and Resilience

- CPS are expected to run for long periods, often unattended, in harsh conditions.
- **Fault types**: sensor faults, actuator faults, software faults, communication faults, power faults.
- **Fault-tolerance techniques**:
  - Redundancy (hardware, software, information, temporal)
  - Fault detection, isolation, and recovery (FDIR)
  - **Graceful degradation** (reduced capability rather than total failure)
  - Watchdog-based restart and state recovery
  - Health monitoring and prognostics

Reliability is often characterized by metrics such as Mean Time Between Failures (MTBF) and availability:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

where MTTR is the Mean Time To Repair.

#### 11. Security

Connecting physical systems to networks exposes them to cyber attacks that can have physical impact.

- Distinct from IT security because **integrity and availability usually outrank confidentiality**, and patching can be constrained by certification and uptime.
- Threats: spoofed sensor data, command injection, denial of service, firmware tampering, supply-chain compromise.
- Countermeasures: authenticated and encrypted communication, secure boot, signed firmware updates, network segmentation, least privilege, anomaly detection.
- The relevant industrial standard family is IEC 62443.

**Key Points**

- Safety and security interact: a security breach can defeat a safety function, and a safety mechanism can be an attack surface.
- Security design must consider the physical process, e.g., plausibility checks on commands as well as authentication.

#### 12. Human Interaction and Human-in-the-Loop Operation

- Humans act as operators, supervisors, collaborators, or bystanders.
- Interaction modes: teleoperation, supervisory control, shared autonomy, collaborative work.
- Design concerns: situational awareness, mode awareness, alarm management, latency in teleoperation, and predictable robot behavior around people.
- Human behavior is a source of uncertainty and must be included in hazard analysis.

#### 13. Resource Constraints

Embedded and edge CPS are frequently limited in:

- **Compute and memory** (microcontrollers with kilobytes to megabytes)
- **Energy** (battery-powered mobile robots, drones)
- **Thermal budget**
- **Size, weight, and cost**

This drives design trade-offs such as fixed-point arithmetic, static memory allocation, deterministic algorithms, and energy-aware scheduling.

#### 14. Long Lifecycle, Evolution, and Adaptability

- Physical assets often outlive their software by decades (industrial equipment can operate for 20 or more years).
- Requirements: over-the-air or field updates, backward compatibility, configuration management, hardware variants, and safe rollback.
- Modern CPS increasingly incorporate **learning-enabled components** (e.g., neural network perception), which complicate verification because behavior is data-dependent.

#### 15. Multi-Domain and Multi-Disciplinary Nature

Building a CPS requires collaboration across mechanical, electrical, control, computer science, safety, and domain engineering. A recurring challenge is **semantic gaps between disciplines**: differing models, tools, vocabularies, and assumptions. Model-Based Systems Engineering (MBSE), co-simulation (e.g., using the Functional Mock-up Interface, FMI), and digital twins are used to bridge these gaps.

#### 16. Verification, Validation, and Testability Challenges

CPS are difficult to verify because of:

- Continuous state spaces and hybrid behavior
- Timing-dependent and non-deterministic behavior
- Environmental variability that cannot be fully enumerated
- Cost and risk of physical testing

Common assurance approaches:

| Approach | Purpose |
| --- | --- |
| Model-in-the-Loop (MiL) | Test controller model against plant model |
| Software-in-the-Loop (SiL) | Test compiled control code against simulated plant |
| Processor-in-the-Loop (PiL) | Test code on target processor architecture |
| Hardware-in-the-Loop (HiL) | Test real controller hardware against real-time plant simulation |
| Formal verification / model checking | Prove properties of discrete logic or hybrid models |
| Runtime monitoring and assertions | Detect specification violations in operation |
| Fault injection | Evaluate behavior under faults |
| Field testing | Validate in real conditions with safety measures |

**Example**: Runtime property monitor

```python
class BoundedVelocityMonitor:
    """Checks the property: |v| <= V_MAX at all sampled times."""
    def __init__(self, v_max):
        self.v_max = v_max
        self.violations = []

    def observe(self, t, v):
        if abs(v) > self.v_max:
            self.violations.append((t, v))
            return False
        return True
```

### Characteristic Summary Table

| Characteristic | Implication for Software Engineering |
| --- | --- |
| Cyber-physical coupling | Model the plant; verify combined behavior |
| Hybrid dynamics | State machines plus continuous control; guard and hysteresis design |
| Real-time | Deadline analysis, WCET, RTOS, jitter budgets |
| Sensing and actuation | Validation, filtering, calibration, saturation handling |
| Feedback control | Stability and robustness analysis, anti-windup |
| Concurrency and heterogeneity | Layered architecture, careful synchronization, middleware |
| Distribution | Time sync, watchdogs, tolerance to delay and loss |
| Uncertainty | Estimation, robust and adaptive control, margins |
| Safety-criticality | Independent safety layer, standards compliance, hazard analysis |
| Reliability | FDIR, redundancy, graceful degradation |
| Security | Defense in depth, authenticated updates, plausibility checks |
| Human interaction | Predictable behavior, clear interfaces, hazard analysis of humans |
| Resource constraints | Efficient, deterministic implementations |
| Long lifecycle | Update mechanisms, configuration management, backward compatibility |
| Multi-disciplinary | MBSE, co-simulation, shared interface definitions |
| Verification difficulty | MiL/SiL/PiL/HiL pipeline, formal methods, runtime monitoring |

### Worked Example: Characteristics in a Mobile Manipulator Cell

Consider an autonomous mobile robot with a arm that picks parts from a bin in a factory:

1. **Coupling and hybrid dynamics**: Base velocity, arm joint torques, and gripper state interact; modes include *navigate*, *approach*, *grasp*, *transport*, *release*, *fault*.
2. **Real-time**: Motor current loops at 10 kHz, joint control at 1 kHz, planner at 10 Hz.
3. **Sensing**: Encoders, IMU, 2D LiDAR, RGB-D camera; timestamps synchronized via PTP.
4. **Uncertainty**: Part pose estimated with noise; floor friction varies; battery voltage sags under load.
5. **Distribution**: Fleet manager on the network assigns tasks; robot must operate safely if Wi-Fi drops.
6. **Safety**: Safety-rated laser scanner triggers protective and warning fields; independent safety controller enforces STO.
7. **Security**: Signed firmware, authenticated task commands, segmented factory network.
8. **Human interaction**: Workers share the aisle; the robot must slow predictably and signal intent.
9. **Verification**: SiL in a physics simulator, HiL for the motor control stack, plus field trials with staged safety-rated limits.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Navigate: task received
    Navigate --> Approach: at pick station
    Approach --> Grasp: pose within tolerance
    Grasp --> Transport: grip confirmed
    Grasp --> Approach: grasp failed / retry
    Transport --> Release: at drop station
    Release --> Idle: part released
    Navigate --> SafeStop: protective field violated
    Approach --> SafeStop: protective field violated
    Transport --> SafeStop: protective field violated
    SafeStop --> Idle: cleared and operator reset
    Navigate --> Fault: sensor/comms fault
    Fault --> SafeStop: enter safe state
```

### Comparison with Related System Classes

| System Class | Emphasis | Difference from CPS |
| --- | --- | --- |
| Embedded system | Computation inside a device | CPS emphasizes networking, physical-process modeling, and system-level integration |
| Real-time system | Timing guarantees | CPS adds continuous dynamics and physical coupling |
| Control system | Feedback regulation of a plant | CPS adds networking, distribution, and higher-level decision making |
| Internet of Things (IoT) | Connectivity and data | CPS emphasizes closed-loop actuation and safety-critical timing |
| Robotic system | Perception-planning-action with mobility/manipulation | A robot is a specific, prominent class of CPS |
| Digital twin | Virtual replica synchronized with asset | A supporting technology for CPS, not a CPS by itself |

### Common Pitfalls

- Treating the software as independent of the physical plant and testing only in isolation.
- Ignoring timing in design (assuming instantaneous computation and communication).
- Using general-purpose scheduling for hard real-time loops without analysis.
- Failing to bound actuator commands or handle saturation and integral windup.
- Trusting raw sensor data without plausibility checks.
- Missing a safe state for loss of communication, power, or sensor validity.
- Coupling safety functions to complex, hard-to-verify software.
- Underestimating integration and lifecycle cost (calibration, updates, hardware variants).
- Assuming simulation fidelity equals real-world behavior (the reality gap).

### Conclusion

Cyber-Physical Systems are defined by the deep integration of software with physical processes. Their principal characteristics are physical coupling, hybrid continuous-discrete dynamics, real-time constraints, feedback control, concurrency, distribution, uncertainty, safety-criticality, reliability demands, security exposure, human interaction, resource constraints, long lifecycles, multi-disciplinary development, and difficult verification. Robotics and automation software engineering practices (layered architectures, independent safety layers, model-based design, staged simulation-to-hardware testing, and runtime monitoring) exist largely to manage these characteristics together rather than in isolation. Actual timing, stability, and safety behavior varies with hardware, operating environment, and configuration, and must be validated on the target system.

**Related Topics**

- Hybrid automata and hybrid systems modeling
- Real-time scheduling theory (rate-monotonic, EDF) and WCET analysis
- Feedback control fundamentals (PID, state-space control, stability analysis)
- State estimation and sensor fusion (Kalman filters, complementary filters)
- Functional safety standards and hazard analysis (HARA, FMEA, FTA)
- Industrial and robotic communication protocols (CAN, EtherCAT, DDS, OPC UA, TSN)
- Time synchronization (PTP/IEEE 1588)
- Model-based systems engineering and co-simulation (FMI, Simulink, Modelica)
- Testing pipelines: MiL, SiL, PiL, HiL
- Cybersecurity for industrial control systems (IEC 62443)
- Digital twins and simulation-based verification
- Verification of learning-enabled components in CPS