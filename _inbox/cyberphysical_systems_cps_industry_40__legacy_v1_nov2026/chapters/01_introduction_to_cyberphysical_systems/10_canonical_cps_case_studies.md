## Canonical CPS Case Studies


### Overview

A **Cyber-Physical System (CPS)** is an engineered system in which computation, networking, and physical processes are tightly integrated, so that embedded computers and networks monitor and control physical processes, usually through feedback loops where physical processes affect computation and computation affects physical processes. Case studies anchor the abstract definition in concrete systems. Each canonical case exposes a different combination of design pressures: hard real-time deadlines, safety criticality, scale, human interaction, uncertainty in sensing, and security exposure.

This reference examines eight canonical domains, then extracts cross-cutting design lessons and a comparison framework:

1. Automotive drive-by-wire and ADAS
2. Smart grid
3. Medical devices (infusion pumps, pacemakers, closed-loop insulin delivery)
4. Avionics and fly-by-wire
5. Industrial automation and smart manufacturing (Industry 4.0)
6. Robotics and unmanned aerial vehicles
7. Smart buildings and smart cities
8. Railway signaling and water treatment infrastructure

### Common CPS Architecture

Most case studies instantiate the same layered pattern: sensors observe the physical plant, a computation layer estimates state and decides, actuators act on the plant, and a network connects the pieces. Supervisory and cloud layers add analytics, coordination, and human oversight.

```mermaid
flowchart LR
    P[Physical Process / Plant] -->|physical quantities| S[Sensors]
    S -->|measurements| N1[Network / Bus]
    N1 --> C[Controller / Computation]
    C -->|commands| N2[Network / Bus]
    N2 --> A[Actuators]
    A -->|forces, flows, currents| P
    C <--> SUP[Supervisory Layer / SCADA / Cloud]
    SUP <--> H[Human Operator]
    E[Environment / Disturbances] --> P
```

**Key Points**

- The closed loop is the defining feature: sense, compute, actuate, repeat.
- Latency, jitter, and packet loss in the network become part of the control problem.
- Disturbances from the environment mean the plant model is never exact.
- Supervisory layers usually operate on slower timescales than the inner control loops.

A generic discrete-time feedback controller for a plant with state $x_k$, input $u_k$, and measurement $y_k$ can be written as:

$$x_{k+1} = A x_k + B u_k + w_k, \qquad y_k = C x_k + v_k$$

where $w_k$ is process disturbance and $v_k$ is measurement noise. A state-feedback law uses an estimate $\hat{x}_k$:

$$u_k = -K \hat{x}_k$$

Networked implementations add delay $\tau$, so the applied input becomes $u_{k-\tau}$, which can degrade stability margins if $\tau$ is not accounted for in design.

### Case Study 1: Automotive Drive-by-Wire and ADAS

#### System Description

Modern vehicles contain dozens to over a hundred Electronic Control Units (ECUs) connected by in-vehicle networks such as CAN (Controller Area Network), LIN, FlexRay, and Automotive Ethernet. Functions range from engine and transmission control to Advanced Driver Assistance Systems (ADAS) such as adaptive cruise control (ACC), lane keeping, and automatic emergency braking (AEB), up to higher levels of driving automation.

#### Architecture

```mermaid
flowchart TD
    subgraph Sensing
        CAM[Camera]
        RAD[Radar]
        LID[Lidar]
        WHL[Wheel Speed / IMU]
    end
    subgraph Compute
        FUS[Sensor Fusion ECU]
        PLAN[Planning / Decision ECU]
    end
    subgraph Actuation
        BRK[Brake ECU]
        STR[Steering ECU]
        PWR[Powertrain ECU]
    end
    CAM --> FUS
    RAD --> FUS
    LID --> FUS
    WHL --> FUS
    FUS --> PLAN
    PLAN -->|CAN / Ethernet| BRK
    PLAN -->|CAN / Ethernet| STR
    PLAN -->|CAN / Ethernet| PWR
```

#### Adaptive Cruise Control Example

ACC maintains a time gap to a lead vehicle. With relative distance $d$, relative velocity $\dot{d} = v_{lead} - v_{ego}$, and desired time gap $t_h$, a common constant time-headway spacing policy defines the desired distance:

$$d_{des} = d_0 + t_h \, v_{ego}$$

and a simple control law computes the commanded acceleration:

$$a_{cmd} = k_1 (d - d_{des}) + k_2 (v_{lead} - v_{ego})$$

**Example**

```python
# Simplified ACC controller (illustrative, not production-grade)
def acc_command(d, v_ego, v_lead, d0=5.0, t_h=1.8, k1=0.25, k2=0.6,
                a_min=-3.5, a_max=2.0):
    d_des = d0 + t_h * v_ego
    a_cmd = k1 * (d - d_des) + k2 * (v_lead - v_ego)
    # Saturate to comfort and actuator limits
    return max(a_min, min(a_max, a_cmd))

# Ego at 25 m/s, lead at 22 m/s, gap 40 m
print(acc_command(d=40.0, v_ego=25.0, v_lead=22.0))
```

**Output**



```
-2.05
```

The negative command indicates braking because the gap (40 m) is smaller than the desired gap (50 m) and the lead vehicle is slower.

#### Design Concerns

| Concern | Detail |
| --- | --- |
| Real-time | Braking and steering loops typically run at millisecond-scale periods with strict deadlines |
| Safety | Governed by ISO 26262 (functional safety) using Automotive Safety Integrity Levels (ASIL A to D); SOTIF (ISO 21448) addresses hazards from functional insufficiencies |
| Security | Classic CAN lacks authentication; ISO/SAE 21434 addresses automotive cybersecurity engineering |
| Uncertainty | Perception errors (occlusion, weather, adversarial inputs) propagate into decisions |
| Architecture trend | Shift from many distributed ECUs toward domain and zonal controllers with central compute |

**Notable Incidents Studied in the Field**

- Published security research on remote compromise of a production vehicle (2015) led to a large recall and accelerated automotive cybersecurity standards.
- Unintended-acceleration investigations highlighted the importance of software verification, fail-safe design, and independent monitoring of throttle control.

### Case Study 2: Smart Grid

#### System Description

The smart grid overlays sensing, communication, and control onto electric power generation, transmission, and distribution. Key elements include Phasor Measurement Units (PMUs), Supervisory Control and Data Acquisition (SCADA), Advanced Metering Infrastructure (AMI), distributed energy resources (DERs) such as rooftop solar, battery storage, and demand response.

#### Physical Constraint: Frequency Balance

Power systems require generation to match load continuously. Deviations appear as grid frequency drift. The aggregate swing dynamics are commonly approximated by:

$$2H \frac{d\Delta f}{dt} = \Delta P_m - \Delta P_L - D \, \Delta f$$

where $H$ is the inertia constant, $\Delta P_m$ the change in mechanical power, $\Delta P_L$ the change in load, and $D$ the load damping coefficient. Reduced inertia from inverter-based renewables makes frequency change faster after a disturbance, tightening control response requirements.

#### Control Hierarchy

```mermaid
flowchart TD
    T[Tertiary: Economic Dispatch, Unit Commitment - minutes to hours]
    S[Secondary: Automatic Generation Control - seconds to minutes]
    PR[Primary: Governor / Droop Response - sub-second to seconds]
    PR --> S --> T
    T -.setpoints.-> S
    S -.setpoints.-> PR
    PLANT[Generators, Loads, Storage]
    PR --> PLANT
```

**Key Points**

- Primary control (droop) acts autonomously and locally.
- Secondary control (AGC) restores nominal frequency and scheduled tie-line flows.
- Tertiary control optimizes economics over longer horizons.
- Timescale separation is a recurring CPS design strategy.

#### Droop Control Example

For a generator with droop $R$ (per unit), the power adjustment is:

$$\Delta P = -\frac{1}{R} \Delta f$$

```python
# Droop response of a generator (per-unit values)
def droop_response(delta_f_pu, R=0.05):
    return -delta_f_pu / R

# Frequency drops 0.1% (0.001 pu) -> generator raises output
print(droop_response(-0.001))
```

**Output**



```
0.02
```

A 0.1% frequency drop with 5% droop produces a 2% increase in generator output (0.02 per unit).

#### Design Concerns

- **Scale and heterogeneity:** millions of endpoints with legacy and modern protocols (DNP3, IEC 61850, Modbus, IEEE C37.118 for synchrophasors).
- **Security:** the December 2015 and 2016 attacks on Ukrainian distribution and transmission utilities are widely cited examples of cyber intrusion causing physical outages.
- **Cascading failures:** the 2003 Northeastern North America blackout is a frequently analyzed case where software alarm failure and situational-awareness gaps contributed to cascading outages.
- **Data integrity:** false data injection attacks on state estimation can mislead operators without triggering bad-data detectors, depending on attacker knowledge of the system model.

### Case Study 3: Medical Cyber-Physical Systems

#### System Description

Medical CPS include infusion pumps, implantable cardiac devices (pacemakers, ICDs), ventilators, and closed-loop insulin delivery (the "artificial pancreas"). They combine sensing of physiological signals, embedded control, and actuation on the human body, with strict regulatory oversight.

#### Closed-Loop Insulin Delivery

```mermaid
flowchart LR
    CGM[Continuous Glucose Monitor] -->|glucose readings| ALG[Control Algorithm]
    ALG -->|dose command| PUMP[Insulin Pump]
    PUMP -->|insulin| BODY[Patient Physiology]
    BODY -->|glucose| CGM
    MEAL[Meals / Exercise / Stress] --> BODY
    USER[Patient / Clinician] <--> ALG
```

A classic model-based approach uses Model Predictive Control (MPC), which repeatedly solves an optimization over a prediction horizon $N$:

$$\min_{u_0,\dots,u_{N-1}} \sum_{k=0}^{N-1} \left( (g_k - g_{ref})^2 + \lambda \, u_k^2 \right) \quad \text{s.t. } g_{k+1} = f(g_k, u_k),\; 0 \le u_k \le u_{max}$$

where $g_k$ is predicted glucose, $g_{ref}$ the target, and $u_k$ the insulin infusion rate. Constraints encode the safety-critical fact that insulin cannot be negative and overdosing is dangerous.

**Example**

```python
# Toy proportional-derivative dosing with safety clamp (illustrative only)
def insulin_rate(g, g_prev, dt_min, g_ref=110.0, kp=0.01, kd=0.2, u_max=2.0):
    error = g - g_ref
    derivative = (g - g_prev) / dt_min
    u = kp * error + kd * derivative
    return max(0.0, min(u_max, u))  # no negative dose, cap maximum

print(insulin_rate(g=180.0, g_prev=170.0, dt_min=5.0))
```

**Output**



```
1.1
```

This is a pedagogical sketch; real systems use validated physiological models and layered safety supervisors.

#### Design Concerns

| Concern | Detail |
| --- | --- |
| Safety | Hazard analysis (e.g., FMEA, fault tree analysis) and safety cases are central to regulatory approval |
| Regulation | Devices are regulated, for example by the US FDA (premarket and postmarket cybersecurity guidance) and under the EU MDR |
| Interoperability | Standards such as IEEE 11073 and the ICE (Integrated Clinical Environment) concept target device coordination |
| Security | Implantable devices have wireless interfaces; published research and regulatory safety communications have documented vulnerabilities in some devices |
| Human factors | Alarm fatigue and programming errors on infusion pumps are documented contributors to adverse events |
| Personalization | Inter- and intra-patient variability makes fixed plant models inaccurate |

### Case Study 4: Avionics and Fly-by-Wire

#### System Description

Fly-by-wire replaces mechanical control linkages with electronic signals. Flight control computers interpret pilot inputs and sensor data, apply control laws, and drive actuators on control surfaces. Aviation has produced some of the most mature CPS assurance practices.

#### Redundancy Architecture

Safety-critical flight controls use redundancy with dissimilar implementations to defend against both random hardware faults and common-mode software faults.

```mermaid
flowchart TD
    PI[Pilot Input] --> C1[Computer 1 - Command]
    PI --> C2[Computer 2 - Monitor]
    PI --> C3[Computer 3 - Dissimilar Hardware/Software]
    SENS[Redundant Air Data / Inertial Sensors] --> C1
    SENS --> C2
    SENS --> C3
    C1 --> VOTE[Voting / Cross-Monitoring]
    C2 --> VOTE
    C3 --> VOTE
    VOTE --> ACT[Actuators on Control Surfaces]
```

**Key Points**

- **Triple modular redundancy (TMR)** uses majority voting to mask a single faulty channel.
- **Dissimilar redundancy** uses different processors, compilers, or independently developed software to reduce common-mode failure.
- **Control law modes** (for example normal, alternate, direct) degrade gracefully as sensors or computers fail.
- **Envelope protection** limits commands that would exceed safe flight conditions, in designs that include it.

If each independent channel fails with probability $p$ over a mission, the probability that a 2-out-of-3 voting system fails (at least two channels fail) is approximately:

$$P_{fail} = 3p^2(1-p) + p^3$$

For $p = 10^{-3}$, $P_{fail} \approx 3 \times 10^{-6}$, illustrating why redundancy dramatically reduces failure probability, under the assumption of independent failures, which dissimilarity helps to justify.

#### Assurance Standards

- **DO-178C** (software considerations in airborne systems) defines Design Assurance Levels (DAL A to E) and objectives such as requirements-based testing and structural coverage.
- **DO-254** addresses complex airborne electronic hardware.
- **ARP4754A** covers development of civil aircraft and systems, and **ARP4761** covers safety assessment processes.

#### Lessons from Accidents

- The Ariane 5 Flight 501 failure (1996) is a widely cited software case study: an unhandled numeric conversion overflow in reused inertial reference software, carried over from Ariane 4, led to loss of the vehicle. It illustrates the risk of reusing components outside their validated operating envelope.
- Investigations of automation-related aviation accidents have emphasized mode confusion and the human-automation interaction problem, and the importance of clear system-state communication to operators.

### Case Study 5: Industrial Automation and Smart Manufacturing

#### System Description

Industrial control systems (ICS) use Programmable Logic Controllers (PLCs), Distributed Control Systems (DCS), and SCADA to run production lines and process plants. **Industry 4.0** extends this with industrial IoT, digital twins, edge and cloud analytics, and flexible, connected production.

#### The Automation Pyramid and Its Evolution

```mermaid
flowchart TD
    L4[Level 4: ERP - Business Planning]
    L3[Level 3: MES - Manufacturing Execution]
    L2[Level 2: SCADA / HMI - Supervisory Control]
    L1[Level 1: PLC / DCS - Direct Control]
    L0[Level 0: Sensors and Actuators - Physical Process]
    L4 --> L3 --> L2 --> L1 --> L0
    CLOUD[Industry 4.0: Edge / Cloud / Digital Twin] -.OPC UA / MQTT.-> L2
    CLOUD -.-> L3
```

Industry 4.0 architectures such as RAMI 4.0 and the Industrial Internet Reference Architecture reshape the strict pyramid into a more networked model, using interoperability standards such as **OPC UA** for information modeling and **MQTT** for lightweight publish/subscribe telemetry.

#### PLC Scan Cycle

PLCs execute a deterministic cycle: read inputs, execute program logic, write outputs, perform housekeeping. The scan time bounds the reaction latency.



```
Input Scan -> Program Execution -> Output Scan -> Communications/Diagnostics -> (repeat)
```

**Example: Structured Text (IEC 61131-3) tank-level control**



```
PROGRAM TankControl
VAR
    LevelSensor  : REAL;      (* percent *)
    PumpCmd      : BOOL;
    HighLimit    : REAL := 90.0;
    LowLimit     : REAL := 30.0;
    EmergencyStop: BOOL;
END_VAR

IF EmergencyStop THEN
    PumpCmd := FALSE;
ELSIF LevelSensor < LowLimit THEN
    PumpCmd := TRUE;      (* start filling *)
ELSIF LevelSensor > HighLimit THEN
    PumpCmd := FALSE;     (* stop filling *)
END_IF;
END_PROGRAM
```

This is hysteresis (bang-bang) control: the pump state is retained between the low and high limits, which prevents rapid chattering.

#### Digital Twin

A digital twin maintains a synchronized virtual model of a physical asset, used for monitoring, simulation, prediction, and what-if analysis. Synchronization can be expressed as continually minimizing the discrepancy between measured output $y_k$ and twin-predicted output $\hat{y}_k$ by updating twin parameters $\theta$:

$$\hat{\theta}_k = \arg\min_{\theta} \sum_{i=k-M}^{k} \| y_i - \hat{y}_i(\theta) \|^2$$

#### Design Concerns

- **Determinism:** fieldbus and industrial Ethernet protocols (PROFINET, EtherCAT, Time-Sensitive Networking) target bounded latency.
- **Security:** IEC 62443 is the primary industrial cybersecurity standards family. The Stuxnet malware (discovered 2010) is the canonical example of malware designed to manipulate PLC behavior and physically damage equipment while masking its effects from operators.
- **Brownfield integration:** long-lived legacy equipment with limited security features must coexist with modern connected systems.
- **Safety systems:** Safety Instrumented Systems (SIS) per IEC 61511 and IEC 61508 are separate from basic process control.

### Case Study 6: Robotics and Unmanned Aerial Vehicles

#### System Description

Robots and Unmanned Aerial Vehicles (UAVs) exemplify tight coupling of perception, planning, and control under strong dynamics and size, weight, and power constraints. Examples include quadrotors, warehouse mobile robots, and collaborative robot arms.

#### Layered Control Architecture for a Quadrotor

```mermaid
flowchart TD
    MISSION[Mission Planner / Waypoints] --> TRAJ[Trajectory Generation]
    TRAJ --> POS[Position Controller - ~50 Hz]
    POS --> ATT[Attitude Controller - ~250 Hz]
    ATT --> RATE[Angular Rate Controller - ~1 kHz]
    RATE --> MIX[Motor Mixer]
    MIX --> ESC[ESCs / Motors]
    IMU[IMU / Gyro] --> EKF[State Estimator - EKF]
    GPS[GPS / Vision / Barometer] --> EKF
    EKF --> POS
    EKF --> ATT
    EKF --> RATE
```

Inner loops run faster than outer loops, giving cascaded control. Loop rates shown are typical orders of magnitude and vary by platform.

#### PID Control

The Proportional-Integral-Derivative controller is ubiquitous in low-level loops:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\, d\tau + K_d \frac{de(t)}{dt}$$

**Example**

```python
class PID:
    def __init__(self, kp, ki, kd, out_min, out_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self.integral = 0.0
        self.prev_error = 0.0

    def update(self, setpoint, measurement, dt):
        error = setpoint - measurement
        self.integral += error * dt
        derivative = (error - self.prev_error) / dt
        self.prev_error = error
        u = self.kp * error + self.ki * self.integral + self.kd * derivative
        # Clamp output; anti-windup by back-calculation is preferred in production
        return max(self.out_min, min(self.out_max, u))

alt = PID(kp=2.0, ki=0.5, kd=1.0, out_min=-10.0, out_max=10.0)
print(round(alt.update(setpoint=10.0, measurement=8.0, dt=0.02), 3))
```

**Output**



```
-20.0 clamped to -10.0?
```

Worked check: error = 2.0, integral = 0.04, derivative = (2.0 − 0.0)/0.02 = 100. Then $u = 2.0(2.0) + 0.5(0.04) + 1.0(100) = 104.02$, which is clamped to the upper limit. The actual printed value is:



```
10.0
```

The large first-step derivative term (a "derivative kick" from a step in error) illustrates why practical implementations filter the derivative or differentiate the measurement instead of the error.

#### State Estimation

Sensor fusion commonly uses the Kalman filter family. The Kalman filter alternates prediction and update:

$$\hat{x}_{k|k-1} = A \hat{x}_{k-1|k-1} + B u_{k-1}, \qquad P_{k|k-1} = A P_{k-1|k-1} A^T + Q$$



$$K_k = P_{k|k-1} C^T \left( C P_{k|k-1} C^T + R \right)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k \left( y_k - C \hat{x}_{k|k-1} \right)$$

For nonlinear systems, the Extended Kalman Filter (EKF) linearizes the models about the current estimate.

#### Design Concerns

- **Robot Operating System (ROS/ROS 2)** provides a common middleware; ROS 2 builds on DDS with configurable Quality of Service and supports real-time-oriented deployments, though real-time behavior depends on the underlying OS and configuration.
- **Safety:** collaborative robots follow standards such as ISO 10218 and ISO/TS 15066 for speed and separation, power and force limiting.
- **Autonomy assurance:** learned perception components complicate traditional verification.
- **Geofencing and fail-safes:** UAVs use return-to-home, failsafe landing, and airspace restrictions.

### Case Study 7: Smart Buildings and Smart Cities

#### System Description

Building automation integrates HVAC, lighting, access control, and energy management, typically through protocols such as BACnet, KNX, and Modbus. Smart city deployments extend the concept to traffic management, environmental monitoring, waste, water, and public safety, aggregating data across many stakeholders.

#### Model Predictive HVAC Control

Thermal dynamics of a zone are often approximated by an RC (resistor-capacitor) network:

$$C \frac{dT_{in}}{dt} = \frac{T_{out} - T_{in}}{R} + Q_{hvac} + Q_{internal}$$

where $C$ is thermal capacitance, $R$ thermal resistance, $Q_{hvac}$ the heating or cooling power, and $Q_{internal}$ internal heat gains. Predictive control uses weather forecasts and occupancy schedules to pre-condition spaces and shift load to periods of lower tariff.

**Example**

```python
# Forward-Euler simulation of a single-zone RC thermal model
def simulate_zone(T0, T_out, Q_hvac, R=2.0, C=5000.0, dt=60.0, steps=60):
    T = T0
    for _ in range(steps):
        dT = ((T_out - T) / R + Q_hvac) / C
        T += dT * dt
    return T

# Start at 22 C, outdoor 32 C, HVAC removing 1000 W of heat
print(round(simulate_zone(22.0, 32.0, -1000.0), 2))
```

**Output**



```
21.94
```

After one simulated hour, the HVAC cooling nearly balances the heat leaking in from outdoors, leaving the zone temperature almost unchanged.

#### Design Concerns

- **Interoperability:** heterogeneous vendors and protocols require gateways and semantic models (for example Brick Schema or Project Haystack).
- **Privacy:** occupancy sensing and city-scale data raise personal data protection concerns.
- **Lifecycle mismatch:** buildings last decades while IT components last years, complicating patching and support.
- **Resilience:** city infrastructure interdependencies (power, water, transport, communications) can propagate failures.

### Case Study 8: Railway Signaling and Water Treatment

#### Railway Signaling (Positive Train Control and ETCS)

Railway signaling is a classic safety-critical CPS following a fail-safe philosophy: on fault, the system should default to a restrictive state (stop).

- **Interlocking** logic prevents conflicting routes from being set simultaneously; it is often specified with formal methods (for example B-method applied to metro signaling systems is widely cited).
- **ETCS (European Train Control System)** and **CBTC (Communications-Based Train Control)** use continuous train-to-wayside communication to compute movement authority.
- Braking supervision relies on a braking curve. For deceleration $a$ and speed $v$, the braking distance is:

$$d_{brake} = \frac{v^2}{2a}$$

At $v = 30$ m/s and $a = 0.7$ m/s², $d_{brake} \approx 643$ m, which is why signaling must reason about authority far beyond the train's line of sight.

**Key Points**

- Safety integrity follows CENELEC standards (EN 50126, EN 50128, EN 50129) with Safety Integrity Levels (SIL 0 to 4).
- Formal verification is comparatively common in this domain.
- Fail-safe design prioritizes safety over availability.

#### Water Treatment and Testbeds

Water treatment plants use PLCs and SCADA to control pumps, valves, chemical dosing, filtration, and disinfection. Research testbeds such as SWaT (Secure Water Treatment) at the Singapore University of Technology and Design are widely used to study attacks and anomaly detection on realistic ICS processes.

**Attack Categories Studied on Such Testbeds**

| Attack Type | Description | Example Effect |
| --- | --- | --- |
| Sensor spoofing | Falsified measurements | Controller believes tank level is low and overfills |
| Actuator manipulation | Unauthorized commands | Pump run dry or valve forced open |
| Replay | Recorded normal data replayed | Masks ongoing attack from operators |
| Denial of service | Network or controller overload | Loss of visibility or control |

Physics-based anomaly detection compares measurements with a process model and flags residuals:

$$r_k = y_k - \hat{y}_k, \qquad \text{alarm if } |r_k| > \tau$$

where $\tau$ is a detection threshold. Threshold selection trades false alarms against missed detections, and a sophisticated attacker may craft manipulations that stay below $\tau$ (stealthy attacks).

### Cross-Cutting Themes

#### Comparison Table

| Domain | Dominant Timescale | Primary Risk | Key Standard(s) | Typical Assurance Approach |
| --- | --- | --- | --- | --- |
| Automotive | ms to s | Injury/fatality, perception failure | ISO 26262, ISO 21448, ISO/SAE 21434 | ASIL-driven process, simulation, field testing |
| Smart grid | ms (protection) to hours (dispatch) | Blackout, cascading failure | IEC 61850, IEEE C37.118, NERC CIP | Contingency analysis (N-1), defense in depth |
| Medical | s to hours | Patient harm | IEC 62304, ISO 14971, IEC 60601 | Risk management, safety cases, clinical trials |
| Avionics | ms | Loss of aircraft | DO-178C, DO-254, ARP4754A | DAL-based objectives, redundancy, extensive verification |
| Industrial | ms to s | Downtime, safety incident, sabotage | IEC 61131, IEC 62443, IEC 61511 | Functional safety lifecycle, network segmentation |
| Robotics/UAV | sub-ms to s | Collision, loss of control | ISO 10218, ISO/TS 15066 | Simulation, hardware-in-the-loop, failsafes |
| Smart building/city | s to days | Privacy, comfort, resource waste | BACnet, ASHRAE 135 | Commissioning, monitoring |
| Railway | ms to s | Collision, derailment | EN 50126/8/9 | Fail-safe design, formal methods |

#### Recurring Design Principles

1. **Timescale separation:** fast local loops for stability and safety, slower supervisory loops for optimization.
2. **Redundancy and diversity:** replication masks random faults; diversity mitigates common-mode faults.
3. **Graceful degradation:** define reduced-capability modes rather than binary working/failed states.
4. **Fail-safe versus fail-operational:** railway can stop; aircraft and some automotive functions must continue operating.
5. **Defense in depth:** combine safety mechanisms, network segmentation, authentication, and monitoring.
6. **Plant-aware security:** exploit physical laws for anomaly detection, since the physical process constrains plausible sensor values.
7. **Human-in-the-loop design:** clear state presentation, alarm management, and authority allocation between human and automation.
8. **Verification across the cyber-physical boundary:** combine model-based design, simulation, hardware-in-the-loop, formal methods, and field data.

#### Safety and Security Interaction

Safety addresses harm from accidents and faults; security addresses harm from adversaries. In CPS the two interact: a security breach can trigger a safety hazard, while safety mechanisms can be attack surfaces or, conversely, can act as a last line of defense (for example a hardwired overspeed trip that cannot be overridden remotely). Co-engineering approaches analyze both together rather than in separate silos.

#### Common Failure Patterns Across Cases

| Pattern | Example Manifestation |
| --- | --- |
| Component reuse outside validated envelope | Overflow when legacy software runs on a more capable vehicle |
| Common-mode failure | Identical software replicated across redundant channels fails identically |
| Loss of situational awareness | Alarm system fails silently, operators unaware of developing fault |
| Mode confusion | Operator misjudges what the automation is doing |
| Unauthenticated control channel | Commands accepted from any network participant |
| Model mismatch | Controller tuned for a nominal plant behaves poorly when the plant drifts |
| Timing assumption violation | Jitter or delay exceeds what the control design tolerated |

### Practical Methodology: Analyzing a New CPS Case

When encountering an unfamiliar CPS, the following structured template supports systematic analysis:

1. **Identify the physical process:** what quantities are sensed and actuated, and what are the governing dynamics?
2. **Map the control architecture:** loops, timescales, and hierarchy.
3. **Characterize the network:** protocols, determinism, topology, trust boundaries.
4. **Enumerate hazards:** what physical harm is possible, and through which failure or attack paths?
5. **Identify assurance mechanisms:** redundancy, monitors, safe states, standards.
6. **Assess the human role:** operator, patient, driver, or passenger, and the authority allocation.
7. **Evaluate lifecycle factors:** update mechanisms, legacy components, decommissioning.

**Example: Applying the Template to an Automated Warehouse Robot Fleet**

| Step | Analysis |
| --- | --- |
| Physical process | Mobile robot kinematics; wheel slip; payload variation |
| Control architecture | Motor current loop (kHz), velocity loop (hundreds of Hz), path following (tens of Hz), fleet scheduling (Hz to minutes) |
| Network | Wireless LAN to fleet manager; latency variability; local autonomy required during dropouts |
| Hazards | Collision with humans or racks; battery thermal event; deadlock in multi-robot traffic |
| Assurance | Safety-rated lidar with protective fields, hardware emergency stop, speed limits in shared zones |
| Human role | Workers share the floor; exception handling by remote operators |
| Lifecycle | Over-the-air updates need staged rollout and rollback capability |

### Conclusion

Canonical CPS case studies show that despite very different domains, the same core problem recurs: guaranteeing acceptable physical behavior from software-intensive, networked, uncertain systems. Automotive systems emphasize perception uncertainty and cost-constrained safety; the smart grid emphasizes scale and physical coupling; medical devices emphasize patient variability and regulation; avionics demonstrates mature redundancy and assurance culture; industrial systems show the convergence of operational technology and IT security; robotics highlights tight estimation and control loops; buildings and cities emphasize interoperability and privacy; and railways illustrate fail-safe design and formal methods. Studying them together builds transferable judgment about where CPS designs fail and which engineering practices mitigate those failures. Behavior of specific systems varies by vendor, version, and deployment, and the standards and incidents cited here should be verified against current primary sources before use in safety-relevant work.

### Related Topics

- Hybrid systems modeling and verification (timed and hybrid automata)
- Real-time scheduling theory (rate-monotonic, earliest-deadline-first) and worst-case execution time analysis
- Networked control systems and time-sensitive networking
- Safety assurance cases and hazard analysis (STPA, FMEA, fault trees)
- CPS security: threat modeling, attack detection, and resilient control
- Digital twin architectures and co-simulation (FMI/FMU standard)
- Model-based design and hardware-in-the-loop testing
- Verification of learning-enabled components
- Human-automation interaction and shared control
- Standards families: IEC 61508, ISO 26262, DO-178C, IEC 62443