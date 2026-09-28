## Full-Stack Control Pipeline: Sensing to Actuation


### Overview

A full-stack control pipeline integrates every layer discussed across this chapter — sensing, estimation, control design, real-time execution, and deployment infrastructure — into a single coherent system spanning from raw physical sensor signals to final actuator commands. This capstone topic synthesizes the individual case studies (robotic arm joint, self-balancing robot, drone flight controller, autonomous vehicle MPC) into a general architectural pattern applicable across control application domains.

### End-to-End Pipeline Architecture

```mermaid
flowchart TB
    subgraph SENSE["Sensing Layer"]
        A1[Raw Sensors: encoders, IMU, GPS, cameras, current sensors]
    end
    subgraph EST["Estimation Layer"]
        A2[Signal Conditioning / Filtering]
        A3[Sensor Fusion: complementary filter, Kalman filter]
        A4[State Estimate: position, velocity, attitude]
    end
    subgraph CTRL["Control Layer"]
        A5[Outer Loop: position/trajectory control]
        A6[Inner Loop: rate/velocity/current control]
        A7[Control Law: PID, LQR, MPC]
    end
    subgraph ACT["Actuation Layer"]
        A8[Motor Mixer / Actuator Allocation]
        A9[Actuator Driver: ESC, motor controller]
        A10[Physical Actuator: motor, servo]
    end
    subgraph INFRA["Execution Infrastructure"]
        B1[RTOS / Real-Time Scheduling]
        B2[Data Logging / Analytics]
        B3[Hardware-in-the-Loop Validation]
    end

    A1 --> A2 --> A3 --> A4
    A4 --> A5 --> A6 --> A7
    A7 --> A8 --> A9 --> A10
    A10 -.physical feedback.-> A1
    INFRA -.governs timing/validation of.-> CTRL
```

### Layer 1: Sensing

**Key Points**

- Raw sensor selection and characteristics (resolution, noise, bandwidth, sampling rate) fundamentally bound what the downstream control layers can achieve — no amount of filtering or control-law sophistication compensates for sensors that cannot resolve the relevant physical quantity at adequate rate or precision.
- Sensor types recur across the case studies in this chapter: encoders/current sensors (robotic arm joint), IMU accelerometer/gyroscope (self-balancing robot, drone), and GPS/visual-inertial odometry (autonomous vehicle) — each with distinct noise characteristics and failure modes requiring domain-specific handling.
- Sensor placement and mounting directly affect signal quality independent of the sensor's intrinsic specifications, as illustrated by IMU vibration sensitivity on drone airframes (Tuning a Drone Flight Controller From Scratch), where mechanical isolation and mounting rigidity are as consequential as sensor selection itself.

### Layer 2: Estimation

**Key Points**

- Raw sensor signals are rarely fed directly into the control law; signal conditioning (filtering, calibration, unit conversion) and sensor fusion (combining multiple sensor sources into a single, more accurate and lower-noise state estimate) sit between sensing and control across every case study in this chapter.
- The complementary filter and Kalman filter, introduced in Building a Self-Balancing Robot Controller and extended to full 3D attitude estimation in Tuning a Drone Flight Controller From Scratch, exemplify a general pattern: combining a low-noise-but-drifting sensor (gyroscope) with a drift-free-but-noisy sensor (accelerometer) is a recurring estimation motif applicable well beyond these two specific case studies.
- The fidelity of the state estimate directly bounds achievable control performance — a control law's theoretical stability margins (per Python-Based Control Design) are computed assuming accurate state feedback, and estimation lag or noise erodes those margins in practice, a connection made explicit in the diagnostic workflow of Debugging and Diagnosing Control Loop Performance.

### Layer 3: Control Design

**Key Points**

- The control law selection — PID (robotic arm joint), state feedback/LQR (self-balancing robot), cascaded PID (drone flight controller), or MPC (autonomous vehicle) — reflects a spectrum of complexity matched to application requirements: PID for simpler, largely decoupled single-axis systems; state feedback for coupled multi-state unstable systems; MPC when explicit constraint handling and multi-step lookahead are required.
- Nested/cascaded loop architectures recur across nearly every case study in this chapter (joint current→velocity→position, drone rate→attitude→velocity→position) as the dominant practical pattern for systems with naturally separable fast-inner/slow-outer dynamics, following the bandwidth-separation principle discussed throughout.
- The choice between these approaches is not merely academic preference: it reflects genuine engineering trade-offs in implementation complexity, computational cost, constraint-handling capability, and the degree to which the underlying plant dynamics are accurately known versus requiring robust/adaptive treatment.

### Layer 4: Actuation

**Key Points**

- The motor mixer / actuator allocation stage — converting a unified control command (e.g., desired body torques in a drone, or desired wheel torque in a self-balancing robot) into individual actuator-level commands — is a distinct pipeline stage often underemphasized relative to control-law design, yet directly responsible for translating abstract control outputs into physically realizable commands.
- Actuator-level nonlinearities (motor deadband, gear backlash, ESC response lag) discussed across the case studies (robotic arm joint's gear backlash, self-balancing robot's motor deadband, drone's motor/ESC lag) are pipeline-stage-specific phenomena that the upstream control law generally cannot compensate for without explicit modeling, motivating either feedforward compensation or acceptance of the resulting performance limitation.
- The actuator driver layer (ESC firmware, motor controller) often itself contains an embedded control loop (e.g., current control within a motor driver), meaning the "actuation layer" in a full-stack pipeline frequently constitutes its own nested control system rather than a purely passive final stage.

### Layer 5: Execution Infrastructure

**Key Points**

- Real-time scheduling (Real-Time Operating Systems for Control) governs the entire pipeline's timing integrity — sensing, estimation, control computation, and actuation commands must all execute within their respective deadlines for the pipeline's control-theoretic guarantees (derived assuming a fixed sample period) to hold in practice.
- Data logging and analytics (Data Logging and Control System Analytics) instrument every pipeline layer, not merely the final control output, since diagnosing pipeline-level issues (per Debugging and Diagnosing Control Loop Performance) often requires distinguishing whether a performance problem originates in sensing, estimation, control-law tuning, or actuation.
- Validation infrastructure (Hardware-in-the-Loop Testing, Processor-in-the-Loop, Software-in-the-Loop) applies across the entire pipeline stack, with the specific validation stage determining which pipeline layers are exercised against real hardware versus simulated equivalents.

### Integration Considerations Across Layers

**Key Points**

- **Latency accumulation**: Each pipeline stage (sensor acquisition, filtering, estimation, control computation, actuator command transmission) contributes some latency; the cumulative end-to-end latency — not any single stage's latency in isolation — determines the effective time delay the closed-loop system experiences, which can erode stability margins if not accounted for in control design.
- **Timescale mismatch across layers**: Different pipeline layers often naturally operate at different rates (e.g., a vision-based position estimate updating at 30 Hz while an IMU-based attitude estimate updates at 1 kHz), requiring explicit handling (e.g., prediction/extrapolation between updates, or multi-rate Kalman filter formulations) rather than assuming a uniform pipeline-wide sample rate.
- **Fault propagation and graceful degradation**: A full-stack pipeline should generally handle degraded or lost sensor input (e.g., GPS dropout, an IMU fault) without discontinuous or dangerous control behavior, motivating cross-layer failure-mode design (sensor fault detection, estimator fallback behavior, control-law graceful degradation) rather than treating fault handling as isolated to any single layer.
- [Inference: the appropriate specific fault-handling strategy is highly application- and safety-criticality-dependent; a hobbyist self-balancing robot and a certified aerospace flight-control system warrant substantially different rigor in this regard.]

### Illustrative Full-Stack Trace: Drone Example

Tracing a single control cycle through every layer, connecting back to Tuning a Drone Flight Controller From Scratch:

**Output**

1. **Sense**: Gyroscope and accelerometer sample raw angular rate and specific force at the IMU's native rate (e.g., 8 kHz raw, often decimated).
2. **Condition/Estimate**: Raw gyro signal passes through low-pass and dynamic notch filtering; fused with accelerometer data via a complementary or Kalman filter to produce an attitude and angular-rate estimate.
3. **Control (inner)**: The rate PID loop compares filtered angular rate against the rate setpoint (from the attitude loop or direct pilot input), computing a corrective torque demand per axis.
4. **Control (outer, if active)**: Attitude and, if enabled, velocity/position loops compute the rate setpoint feeding the inner loop, based on position/velocity estimates from GPS or visual-inertial odometry fusion.
5. **Mix**: The motor mixer converts per-axis torque demands plus overall thrust demand into individual motor thrust commands, accounting for motor positions and rotation directions on the airframe.
6. **Actuate**: Motor thrust commands are transmitted to ESCs (e.g., via DShot protocol), which internally regulate motor current/commutation to achieve the commanded thrust, subject to the motor/ESC response lag characterized during rate-loop tuning.
7. **Log**: Relevant signals at each stage (raw and filtered gyro, attitude estimate, rate/attitude setpoints and errors, motor commands) are logged for post-flight analysis per Data Logging and Control System Analytics.

### Common Pitfalls

- Optimizing a single pipeline layer (e.g., aggressively tuning the control law) in isolation without recognizing that the achievable performance ceiling may actually be set by a different layer (e.g., sensor noise or actuator lag), leading to diminishing or counterproductive tuning effort.
- Treating the actuation layer as an idealized, instantaneous, linear command-to-output mapping, neglecting actuator-level nonlinearities and dynamics that materially affect closed-loop behavior, as emphasized across every case study in this chapter.
- Designing and validating each pipeline layer independently without end-to-end integration testing, risking emergent issues (latency accumulation, timescale mismatches, fault-propagation gaps) that only manifest when the full stack operates together.
- Underinvesting in logging and diagnostic infrastructure until after integration issues arise, rather than instrumenting the full pipeline from the outset to support the diagnostic workflow described in Debugging and Diagnosing Control Loop Performance.

**Next Steps**

- Cross-layer latency budgeting and its impact on achievable closed-loop bandwidth and stability margin
- Multi-rate estimation and control techniques for pipelines with heterogeneous sensor update rates
- Fault-tolerant control architecture design for graceful degradation under sensor or actuator failure
- End-to-end system identification, treating the full sensing-to-actuation pipeline as a single characterized system rather than independently modeled layers
- Formal integration testing methodologies spanning Software-in-the-Loop through Hardware-in-the-Loop validation for full-stack control pipelines