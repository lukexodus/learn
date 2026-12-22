## Cyber Physical Systems Fundamentals


A Cyber-Physical System (CPS) is an engineered system in which computation, communication, and control are tightly integrated with physical processes. Sensors observe the physical world, computational elements process that information and make decisions, and actuators act back on the physical world, closing a feedback loop whose correctness depends on both logical results and timing. Robots, automated production lines, autonomous vehicles, smart grids, and medical devices are canonical examples. Because the "cyber" and "physical" halves are inseparable, CPS design requires reasoning simultaneously about discrete software behavior and continuous physical dynamics.

**Key Points**

- A CPS is defined by the closed-loop coupling of computation and physical dynamics, not merely by the presence of a computer inside a machine.
- Correctness is a joint property: a computationally correct result delivered too late can be a physical failure.
- CPS combines continuous-time dynamics (differential equations) with discrete-event logic (state machines, software), forming hybrid systems.
- Uncertainty, timing, safety, security, and heterogeneity are the dominant sources of architectural difficulty.
- CPS architecture is inherently multi-disciplinary: mechanical, electrical, control, software, networking, and human factors all contribute.

---

### Defining Characteristics

| Characteristic | Description | Robotics/Automation Example |
| --- | --- | --- |
| Physical coupling | Computation is directly affected by, and affects, physical state | A servo controller regulating joint torque |
| Real-time constraints | Correctness depends on when results are produced | A control loop that must execute every 1 ms |
| Feedback control | Sensor data drives actuation in closed loops | Force-controlled grinding |
| Hybrid dynamics | Continuous evolution combined with discrete mode switching | A legged robot switching between stance and swing phases |
| Networked and distributed | Components communicate over wired/wireless links | Robots and PLCs linked by EtherCAT or industrial Ethernet |
| Heterogeneity | Diverse hardware, protocols, timescales, and vendors | Legacy PLCs alongside ROS 2 nodes |
| Uncertainty | Noise, disturbance, model error, and partial observability | Slip on a wheeled robot, sensor noise |
| Safety-criticality | Failures can harm people, equipment, or environment | Collaborative robot near human workers |
| Human interaction | Humans supervise, cooperate with, or share space with the system | Operator HMI and shared workspaces |
| Adaptivity and autonomy | System adjusts behavior to context | Adaptive grasp planning |

#### CPS vs. Related Concepts

| Concept | Emphasis | Relationship to CPS |
| --- | --- | --- |
| Embedded system | Computer dedicated to a function inside a device | A CPS often contains embedded systems but adds networked, system-level physical interaction |
| Mechatronics | Integration of mechanics, electronics, and control | A mechatronic device is often a CPS building block |
| Internet of Things (IoT) | Connectivity and data from many devices | IoT emphasizes sensing and connectivity; CPS emphasizes closed-loop physical control |
| Industrial Automation / Control Systems (ICS, SCADA, DCS) | Supervisory and process control | A specific, mature class of CPS |
| Digital twin | Virtual model synchronized with a physical asset | A technique used within CPS design and operation |
| Cyber-Physical Production System (CPPS) | CPS applied to manufacturing (Industry 4.0) | A domain-specific CPS |

Boundaries between these terms are not universally standardized, and usage varies by community.

---

### Fundamental Architecture

A CPS can be viewed as a set of physical processes, a sensing layer, a computation and decision layer, a communication layer, and an actuation layer forming a closed loop, often supervised by a human or higher-level system.

```mermaid
flowchart LR
    PP[Physical Process / Plant] -->|physical signals| S[Sensors]
    S -->|measurements| CN[Communication Network]
    CN --> C[Computation and Control]
    C -->|commands| CN2[Communication Network]
    CN2 --> A[Actuators]
    A -->|forces, torques, flows| PP
    H[Human Operator / Supervisory System] <-->|goals, status| C
    E[Environment and Disturbances] --> PP
```

#### The 5C Architecture (Industry 4.0 Perspective)

A commonly cited reference model organizes CPS capability into five levels:

| Level | Name | Function |
| --- | --- | --- |
| 1 | Connection | Sensing, data acquisition, plug-and-play connectivity |
| 2 | Conversion | Data-to-information: feature extraction, health assessment |
| 3 | Cyber | Networked twin, analytics, comparison across a fleet |
| 4 | Cognition | Decision support, diagnosis, visualization for experts |
| 5 | Configuration | Self-configuration, self-adjustment, resilience |

#### Layered View for Robotics and Automation

| Layer | Typical Timescale | Typical Technologies |
| --- | --- | --- |
| Enterprise / Cloud | Minutes to days | MES, ERP, analytics, fleet management |
| Supervisory / Orchestration | Seconds to minutes | SCADA, cell controllers, mission planners |
| Planning and Coordination | 10 ms to seconds | Motion planning, task planning, perception pipelines |
| Real-Time Control | Microseconds to 10 ms | Servo loops, PLC scan cycles, PID, MPC |
| Physical Interface | Sub-microsecond to ms | Drives, encoders, ADCs, fieldbus |
| Physical Plant | Continuous | Mechanics, thermal, fluid, and electrical dynamics |

Faster loops are placed lower and closer to the hardware; slower, more intelligent functions sit higher and may tolerate non-deterministic latency.

---

### Physical Modeling: Continuous Dynamics

The physical process is typically modeled with differential equations. A general nonlinear state-space model:

$$\dot{x}(t) = f(x(t), u(t), d(t))$$



$$y(t) = h(x(t), u(t)) + v(t)$$

where $x$ is the state vector, $u$ the control input, $d$ a disturbance, $y$ the measured output, and $v$ measurement noise.

For a Linear Time-Invariant (LTI) system:

$$\dot{x} = Ax + Bu, \quad y = Cx + Du$$

**Example: DC Motor Joint**

A simplified motor model with angular velocity $\omega$ and armature current $i$:

$$J\dot{\omega} = K_t i - b\omega - \tau_{load}$$



$$L\dot{i} = V - Ri - K_e \omega$$

Choosing state $x = [\omega, i]^T$ and input $u = V$ gives:

$$A = \begin{bmatrix} -\dfrac{b}{J} & \dfrac{K_t}{J} \\ -\dfrac{K_e}{L} & -\dfrac{R}{L} \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ \dfrac{1}{L} \end{bmatrix}$$

#### Discretization

Because software executes at discrete instants, continuous models are sampled with period $T_s$. The zero-order-hold discretization of an LTI system:

$$x_{k+1} = A_d x_k + B_d u_k, \quad A_d = e^{AT_s}, \quad B_d = \int_0^{T_s} e^{A\tau}\,d\tau \; B$$

The choice of $T_s$ is a core CPS design decision: too slow degrades control performance or destabilizes the loop; too fast wastes computation and may amplify noise. A common rule of thumb is to sample at 10 to 30 times the closed-loop bandwidth, though the appropriate ratio is application-dependent.

---

### Cyber Modeling: Discrete and Hybrid Behavior

Software behavior is naturally modeled as discrete events, finite state machines, or reactive programs. A CPS combines these with continuous dynamics as a **hybrid system**.

#### Hybrid Automaton

A hybrid automaton is a tuple with discrete modes, continuous dynamics per mode, guard conditions for transitions, and reset maps.

**Example: Mobile Robot Docking**

```mermaid
stateDiagram-v2
    [*] --> Navigate
    Navigate --> Approach: distance_to_dock < 2.0 m
    Approach --> Align: distance_to_dock < 0.5 m
    Align --> Dock: heading_error < 2 deg
    Dock --> Charging: contact_detected
    Align --> Approach: heading_error > 5 deg
    Approach --> Navigate: obstacle_detected
    Charging --> [*]
```

Each state has its own continuous controller (for example, a path-following law in Navigate, a fine-positioning law in Align), and transitions are triggered by continuous quantities crossing thresholds (guards).

**Key issue:** Zeno behavior (infinitely many mode switches in finite time) and chattering near guard boundaries are known hazards in hybrid design; hysteresis or dwell-time constraints are common mitigations.

---

### Sensing, Computation, and Actuation

#### Sensing

| Sensor Type | Measures | Considerations |
| --- | --- | --- |
| Encoders / resolvers | Position, velocity | Resolution, quantization, index calibration |
| IMU | Acceleration, angular rate | Bias drift, noise, temperature sensitivity |
| Force/torque sensors | Contact wrenches | Bandwidth, cross-talk, thermal drift |
| Cameras / depth sensors | Scene geometry and appearance | Latency, lighting, calibration |
| LiDAR / radar | Range, obstacles | Field of view, reflectivity, update rate |
| Current/voltage sensors | Electrical state | ADC resolution, sampling alignment |

Every sensor introduces noise, latency, quantization, bias, and possible failure. These are modeled explicitly rather than ignored.

**Sensor measurement model (example)**

$$y_k = x_k + b + v_k, \quad v_k \sim \mathcal{N}(0, R)$$

#### State Estimation

Real systems rarely measure the full state, so estimators reconstruct it. The Kalman filter is the standard for linear-Gaussian systems.

Predict:

$$\hat{x}_{k|k-1} = A_d \hat{x}_{k-1|k-1} + B_d u_{k-1}$$



$$P_{k|k-1} = A_d P_{k-1|k-1} A_d^T + Q$$

Update:

$$K_k = P_{k|k-1} C^T (C P_{k|k-1} C^T + R)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k (y_k - C\hat{x}_{k|k-1})$$



$$P_{k|k} = (I - K_k C) P_{k|k-1}$$

Nonlinear variants (Extended and Unscented Kalman Filters, particle filters) are common in robotics.

#### Computation

Computing platforms in CPS include microcontrollers, PLCs, industrial PCs, FPGAs, GPUs, and edge or cloud servers. Selection depends on determinism, latency, compute throughput, power, safety certification, and cost.

#### Actuation

Actuators (electric motors, hydraulics, pneumatics, piezoelectrics) impose saturation limits, rate limits, backlash, friction, and dead zones. Controllers must account for these nonlinearities, for example through anti-windup schemes.

---

### Control in CPS

#### Feedback Control Basics

A feedback controller computes the control input from the error between reference and measurement.

**PID Controller**

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

**Example: Discrete PID with Anti-Windup**

```python
class PID:
    def __init__(self, kp, ki, kd, ts, u_min, u_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.ts = ts
        self.u_min, self.u_max = u_min, u_max
        self.integral = 0.0
        self.prev_error = 0.0

    def step(self, reference, measurement):
        error = reference - measurement
        derivative = (error - self.prev_error) / self.ts

        # Tentative integral update
        candidate_integral = self.integral + error * self.ts
        u_unsat = (self.kp * error
                   + self.ki * candidate_integral
                   + self.kd * derivative)

        # Saturate output
        u = max(self.u_min, min(self.u_max, u_unsat))

        # Anti-windup: only accept integral if not saturating further
        if u == u_unsat or (error * u_unsat) < 0:
            self.integral = candidate_integral

        self.prev_error = error
        return u
```

#### Advanced Control Approaches

| Approach | Idea | Typical Use |
| --- | --- | --- |
| State feedback / LQR | Optimal gain from a quadratic cost | Balancing, stabilization |
| Model Predictive Control (MPC) | Optimize over a receding horizon with constraints | Trajectory tracking, process control |
| Adaptive control | Adjust parameters online | Varying payloads |
| Robust control ($H_\infty$) | Guarantee performance under bounded uncertainty | Systems with model error |
| Impedance / admittance control | Regulate interaction dynamics | Contact-rich manipulation |
| Learning-based control | Policies learned from data | Complex perception-driven tasks |

Formal guarantees for learning-based controllers are an active area of research, and [Inference] deploying them in safety-critical loops typically requires an independent safety monitor or verified fallback controller.

**Stability** of the closed loop is the central property. For an LTI closed loop with state matrix $A_{cl}$, asymptotic stability holds when all eigenvalues satisfy $\text{Re}(\lambda_i) < 0$ (continuous time) or $|\lambda_i| < 1$ (discrete time).

---

### Timing: The Defining CPS Constraint

In a pure software system, a late answer is a slow answer. In a CPS, a late answer can be a wrong answer, because the plant continues to evolve in real time.

#### Real-Time Classifications

| Class | Consequence of Deadline Miss | Example |
| --- | --- | --- |
| Hard real-time | Catastrophic or unacceptable failure | Safety stop, motor commutation |
| Firm real-time | Result becomes useless but no catastrophe | Video frame for inspection |
| Soft real-time | Degraded quality | UI update, logging |

#### End-to-End Latency

The loop latency from sensing to actuation is the sum of stage delays:

$$L_{e2e} = L_{sense} + L_{net,in} + L_{compute} + L_{net,out} + L_{actuate}$$

A delay of $\tau$ in a feedback loop reduces phase margin by approximately $\omega_c \tau$ radians at the crossover frequency $\omega_c$, which can destabilize a loop that was stable without delay.

**Example**

A loop with crossover frequency $\omega_c = 100$ rad/s and an added 5 ms delay loses about:

$$\Delta\phi = \omega_c \tau = 100 \times 0.005 = 0.5 \text{ rad} \approx 28.6^\circ$$

If the original phase margin was 45 degrees, the remaining margin is roughly 16 degrees, which is fragile.

#### Jitter

Variation in sampling or actuation instants (jitter) acts as an additional disturbance. Control performance degrades with jitter even when the average period is met.

#### Scheduling

For periodic tasks with computation time $C_i$ and period $T_i$, the rate-monotonic sufficient utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \leq n\left(2^{1/n} - 1\right)$$

Earliest Deadline First (EDF) can schedule up to $U \leq 1$ on a single processor for implicit-deadline periodic tasks. Worst-Case Execution Time (WCET) analysis, priority inversion avoidance (priority inheritance or ceiling protocols), and separation of real-time and non-real-time domains are standard practice.

#### Time-Triggered vs. Event-Triggered Design

| Aspect | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Activation | At predetermined instants | On event occurrence |
| Predictability | High | Lower, load-dependent |
| Efficiency | May waste cycles | Efficient under sparse events |
| Verification | Easier to analyze | Harder, requires careful load modeling |
| Examples | PLC scan cycles, TTEthernet, TDMA | Interrupt-driven handlers, publish/subscribe callbacks |

---

### Communication and Networking

#### Industrial and Robotics Communication Technologies

| Technology | Character | Typical Use |
| --- | --- | --- |
| CAN / CANopen | Robust, low-bandwidth serial bus | Drives, sensors, vehicles |
| EtherCAT | Deterministic, high-speed Ethernet-based fieldbus | Multi-axis motion control |
| PROFINET (IRT) | Real-time industrial Ethernet | Factory automation |
| Time-Sensitive Networking (TSN) | IEEE 802.1 standards for deterministic Ethernet | Converged real-time and IT traffic |
| OPC UA | Platform-independent information model and transport | Vertical integration, machine-to-machine |
| DDS (used by ROS 2) | Data-centric publish/subscribe with QoS | Robot software middleware |
| MQTT | Lightweight publish/subscribe | Telemetry to cloud |
| 5G / Wi-Fi | Wireless links | Mobile robots, remote operation |

Specific latency, jitter, and throughput figures depend on topology, hardware, configuration, and load, so they should be measured for each deployment rather than assumed from nominal specifications.

#### Networked Control Issues

- **Delay and jitter:** Variable transport latency degrades stability margins.
- **Packet loss:** Requires estimators or controllers tolerant of missing samples.
- **Bandwidth limits:** Constrain sampling rate and quantization.
- **Clock synchronization:** Distributed sensing and actuation need a shared time base (for example, IEEE 1588 Precision Time Protocol, or gPTP in TSN).
- **Quality of Service (QoS):** Reliability, history depth, deadline, and lifespan policies (for example, in DDS) must be matched to the data's role.

**Example: ROS 2 QoS profile for control-critical sensor data**

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy
from rclpy.duration import Duration

sensor_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,  # prefer freshness over retransmission
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    durability=DurabilityPolicy.VOLATILE,
    deadline=Duration(seconds=0, nanoseconds=5_000_000),  # expect data every 5 ms
)
```

---

### Design Methodology

#### Platform-Based and Co-Design

Traditional sequential design (design the plant, then the controller, then the software) fails for CPS because decisions are interdependent. Co-design considers control, computation, and communication together. For example, a controller may be designed jointly with the scheduling policy so that its sampling-period variations are accounted for.

#### V-Model for CPS Development

```mermaid
flowchart TD
    A[Stakeholder Needs] --> B[System Requirements]
    B --> C[System Architecture]
    C --> D[Subsystem Design]
    D --> E[Component Design and Implementation]
    E --> F[Component Verification]
    F --> G[Subsystem Integration Test]
    G --> H[System Integration and Verification]
    H --> I[System Validation in Operational Context]
    B -.traces to.-> H
    C -.traces to.-> G
    D -.traces to.-> F
    A -.traces to.-> I
```

#### Model-Based Design and Simulation

- **Model-in-the-Loop (MIL):** Controller model against plant model.
- **Software-in-the-Loop (SIL):** Generated or actual code against plant model.
- **Processor-in-the-Loop (PIL):** Code on target processor against plant model.
- **Hardware-in-the-Loop (HIL):** Real controller hardware against a real-time plant simulation.
- **Co-simulation:** Coupling multiple domain simulators (for example, via the Functional Mock-up Interface, FMI, standard) so mechanical, electrical, and software models interact.

Simulation fidelity is bounded by model accuracy, so [Inference] simulation-validated behavior should be confirmed through staged physical testing.

#### Requirements Specific to CPS

- Physical performance (accuracy, settling time, bandwidth).
- Timing (latency, jitter, deadlines).
- Safety (hazard mitigation, integrity levels).
- Reliability and availability.
- Security (integrity and authenticity of commands and data).
- Environmental (temperature, vibration, ingress protection, EMC).
- Resource (power, memory, compute).

---

### Safety in CPS

Because CPS act on the physical world, failures can cause injury or damage. Safety engineering is integral to architecture rather than an afterthought.

#### Safety Process

1. **Hazard analysis and risk assessment** (for example, HAZOP, STPA, FMEA).
2. **Safety requirements** derived from hazards.
3. **Safety architecture** implementing the requirements.
4. **Verification and validation** demonstrating the requirements are met.
5. **Operational monitoring** and incident feedback.

#### Common Standards (Domain-Dependent)

| Standard | Scope |
| --- | --- |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable systems |
| ISO 13849-1 / IEC 62061 | Safety-related control systems for machinery |
| ISO 10218-1/-2 | Industrial robot safety |
| ISO/TS 15066 | Collaborative robot safety |
| ISO 26262 | Automotive functional safety |
| IEC 61511 | Process industry safety instrumented systems |
| ISO 21448 (SOTIF) | Safety of the intended functionality |

Applicability and required integrity levels depend on the specific product, jurisdiction, and risk assessment. These standards should be consulted directly for compliance decisions.

#### Architectural Safety Patterns

- **Independent safety supervisor:** A small, deterministic safety controller monitors the main controller and can force a safe state.
- **Redundancy:** Duplicated sensors, channels, or processors (for example, 1oo2 or 2oo3 voting).
- **Diversity:** Different implementations to reduce common-cause failures.
- **Watchdog and heartbeat monitoring:** Detect stalled or crashed components.
- **Safe state design:** Define the state (for example, power removal, brake engaged, controlled stop) reached upon fault.
- **Graceful degradation:** Reduce capability rather than fail abruptly.
- **Runtime assurance (simplex architecture):** A verified simple controller takes over when a complex controller (for example, learning-based) violates a safety envelope.

```mermaid
flowchart LR
    REF[Reference] --> CC[Complex Controller]
    REF --> SC[Safety Controller]
    CC --> DM{Decision Module / Safety Envelope Check}
    SC --> DM
    ST[Plant State] --> DM
    DM -->|selected command| PL[Plant]
    PL --> ST
```

**Example: Safety envelope check (simplex)**

```python
def select_command(state, cmd_complex, cmd_safe, envelope):
    """
    Use the complex controller's command only if the predicted
    next state stays within the verified safe envelope.
    """
    predicted = envelope.predict(state, cmd_complex)
    if envelope.contains(predicted) and envelope.rate_ok(cmd_complex):
        return cmd_complex
    return cmd_safe
```

---

### Security in CPS

Unlike conventional IT, a compromised CPS can cause physical consequences. The traditional confidentiality-integrity-availability ordering is often inverted in control contexts: availability and integrity of commands typically outrank confidentiality.

#### Threat Categories

| Threat | Example |
| --- | --- |
| Sensor spoofing | Injecting false measurements |
| Command injection | Forged actuator commands over the fieldbus |
| Denial of service | Flooding a control network |
| Replay attacks | Re-sending recorded valid messages |
| Firmware tampering | Malicious update to a controller |
| Supply-chain compromise | Trojaned component or library |
| Insider misuse | Unauthorized configuration changes |

#### Defensive Architecture

- **Network segmentation** and defense in depth (for example, zones and conduits per IEC 62443).
- **Authentication and authorization** for commands, updates, and engineering access.
- **Message integrity** (authenticated communication such as OPC UA security modes, DDS-Security, TLS).
- **Secure boot and signed firmware.**
- **Anomaly detection** using physics-based or statistical models to flag implausible sensor or command behavior.
- **Least privilege** and role-based access.
- **Patch and vulnerability management** compatible with operational uptime requirements.
- **Safety-security co-engineering:** Security failures must be analyzed as potential safety hazards.

**Example: Physics-based residual detection**

$$r_k = y_k - C\hat{x}_{k|k-1}$$

An alarm is raised when a normalized residual statistic (for example, $r_k^T S_k^{-1} r_k$ with innovation covariance $S_k$) exceeds a threshold derived from the acceptable false-alarm rate. Sophisticated attackers who know the model may craft stealthy attacks that stay within the threshold, so [Inference] residual detection is best treated as one layer among several.

---

### Human Interaction

CPS often operate alongside people, from supervisory operators to collaborating coworkers.

- **Human-in-the-loop:** A person is part of the control loop (teleoperation).
- **Human-on-the-loop:** A person supervises and can intervene.
- **Human-out-of-the-loop:** Fully autonomous operation.

Design considerations include situational awareness, transparent status and intent display, explainable alarms, workload management (alarm flooding), and defined authority and handover between human and automation. Mode confusion, where operators misunderstand the system's current mode, is a recognized cause of incidents in automated systems.

---

### Uncertainty, Robustness, and Resilience

- **Aleatoric uncertainty:** Irreducible randomness (sensor noise).
- **Epistemic uncertainty:** Lack of knowledge (unmodeled dynamics), reducible with more information.
- **Robustness:** Maintaining performance under bounded perturbations.
- **Resilience:** Withstanding, adapting to, and recovering from disruptive events, including faults and attacks.
- **Fault tolerance:** Continuing correct operation despite component failures.

**Fault detection, isolation, and recovery (FDIR)** is a standard structure:

```mermaid
flowchart LR
    M[Monitoring: residuals, watchdogs, limits] --> D[Detection]
    D --> I[Isolation: identify faulty element]
    I --> R[Recovery: reconfigure, degrade, or safe-stop]
    R --> L[Logging and Reporting]
    L --> M
```

---

### Digital Twins in CPS

A digital twin is a virtual representation of a physical asset, updated with data from the asset, used for monitoring, prediction, and optimization.

**Typical uses**

- Predictive maintenance (remaining useful life estimation).
- What-if analysis before changing a production line.
- Virtual commissioning of control code.
- Operator training.
- Fleet-level performance comparison.

**Data flow**

```mermaid
flowchart LR
    PA[Physical Asset] -->|telemetry| DT[Digital Twin: model + state]
    DT -->|predictions, recommendations| DEC[Decision / Optimization]
    DEC -->|setpoints, maintenance actions| PA
    HIST[(Historical Data Store)] <--> DT
```

Twin usefulness depends on model fidelity, data quality, and synchronization latency, and a twin that drifts from the asset can mislead decisions. [Inference] Periodic recalibration against measured behavior is generally needed.

---

### Worked Example: Autonomous Mobile Robot (AMR) as a CPS

**Scenario:** A warehouse AMR transports totes, avoids people and obstacles, and reports to a fleet manager.

**Step 1: Physical model**

A differential-drive kinematic model with pose $(x, y, \theta)$:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \omega$$

with wheel speeds mapping to $v$ and $\omega$ via wheel radius $r$ and track width $L$:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \quad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

**Step 2: Layered architecture**

| Layer | Function | Rate |
| --- | --- | --- |
| Fleet manager | Task allocation, traffic management | 1 Hz or slower |
| Global planner | Route on warehouse map | 1 to 5 Hz |
| Local planner | Obstacle-aware trajectory | 10 to 20 Hz |
| Velocity controller | Track $v, \omega$ commands | 100 to 1000 Hz |
| Motor drive loop | Current and speed regulation | 10 to 20 kHz (drive firmware) |
| Safety controller | Scanner-based speed-and-separation and e-stop | Deterministic, independent |

Rates are representative values, not requirements, and vary by platform.

**Step 3: Sensing and estimation**

Wheel encoders and an IMU feed an odometry filter; a 2D LiDAR feeds localization (for example, particle-filter or scan-matching against a map); the fused pose drives planning.

**Step 4: Timing budget for obstacle response**

$$d_{stop} = v \cdot (t_{sense} + t_{compute} + t_{actuate}) + \frac{v^2}{2a_{brake}}$$

For $v = 1.5$ m/s, total reaction latency 0.15 s, and braking deceleration $a_{brake} = 1.0$ m/s$^2$:

$$d_{stop} = 1.5 \times 0.15 + \frac{1.5^2}{2 \times 1.0} = 0.225 + 1.125 = 1.35 \text{ m}$$

The protective field of the safety scanner must extend beyond this distance (plus margins for measurement error and tolerances), which in turn limits permissible speed in crowded zones.

**Step 5: Safety and security**

The safety scanner connects to a safety controller that can trigger a safe torque off (STO) function independent of the navigation software. Fleet communications use authenticated, encrypted channels, and firmware updates are signed.

**Step 6: Verification**

Unit tests for planners; simulation of thousands of randomized scenarios; HIL testing of the drive and safety chain; fault injection (LiDAR dropout, network loss, encoder slip); staged pilot in a controlled aisle before full deployment.

**Conclusion:** The AMR's correctness depends on physical dynamics (braking distance), timing (reaction latency), software (planners), networking (fleet manager), safety (independent supervisor), and security (authenticated commands) working together, which is the essence of a CPS.

---

### Common Challenges and Anti-Patterns

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Model-reality gap | Simulation does not match hardware | Calibration, system identification, staged testing |
| Timing surprises | Jitter and load cause instability | Timing budgets, WCET analysis, real-time OS, measurement |
| Integration across disciplines | Assumptions differ between teams | Interface control documents, shared models, co-simulation |
| State explosion | Modes and configurations multiply | Hierarchical state machines, formal verification, modular design |
| Legacy integration | Old protocols and proprietary systems | Gateways, protocol adapters, phased migration |
| Testing coverage | Rare physical scenarios are hard to reproduce | Simulation, fault injection, scenario-based testing, replay |
| Long lifecycles | Hardware outlives software support | Modularity, version management, obsolescence planning |
| Scalability | Fleet or plant growth strains architecture | Decentralization, hierarchical coordination, edge computing |

**Anti-patterns**

- Treating control and software as separate, unconnected design efforts.
- Assuming network delivery is instantaneous and reliable.
- Embedding safety logic inside complex, frequently changing application code.
- Ignoring units, frames, and time bases at interfaces.
- Validating only in simulation.
- Retrofitting security after deployment.
- Relying on average-case timing for hard real-time functions.

---

### Emerging Directions

- **AI-enabled CPS:** Learning-based perception and control, with associated assurance challenges.
- **Edge-cloud continuum:** Distributing computation between on-device, edge, and cloud tiers based on latency and data-volume constraints.
- **Software-defined machines and virtual PLCs:** Decoupling control software from dedicated hardware, enabled by real-time containers and TSN.
- **Formal verification and runtime monitoring:** Using temporal logic and reachability analysis to provide guarantees.
- **Resilient and self-healing CPS:** Automated reconfiguration after faults or attacks.
- **Standardized interoperability:** Asset Administration Shell, OPC UA companion specifications, and similar efforts in industrial contexts.

The maturity and standardization status of these directions varies, and specific tools and standards evolve over time.

---

**Related Topics**

- Hybrid Systems Modeling and Verification
- Real-Time Operating Systems and Scheduling
- State Estimation and Sensor Fusion
- Model Predictive Control
- Networked Control Systems and Time-Sensitive Networking
- Functional Safety Architecture (IEC 61508, ISO 13849, ISO 10218)
- Industrial Cybersecurity (IEC 62443)
- Digital Twins and Co-Simulation (FMI)
- STPA and Hazard Analysis
- Runtime Assurance and Simplex Architectures
- Human-Robot Interaction and Collaborative Safety
- Model-Based Systems Engineering with SysML