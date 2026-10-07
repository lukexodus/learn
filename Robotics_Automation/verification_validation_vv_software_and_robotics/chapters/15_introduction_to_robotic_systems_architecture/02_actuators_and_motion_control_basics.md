## Actuators and Motion Control Basics


### Overview

Actuators convert electrical, hydraulic, or pneumatic energy into mechanical motion. Motion control is the discipline of commanding actuators to achieve a desired position, velocity, or force trajectory with acceptable accuracy, stability, and response time. This forms the physical execution layer that a robot's control software ultimately drives, and it is a primary source of the non-linearities and disturbances that motion-control V&V must characterize.

### Actuator Types

**Electric Motors**

- **DC Brushed Motors**: Simple H-bridge drive, direct torque-current relationship ($\tau = K_t \cdot i$), but subject to brush wear and electrical noise (commutation arcing).
- **Brushless DC (BLDC) Motors**: Electronically commutated via Hall-effect sensors or sensorless back-EMF sensing; higher efficiency and lifespan than brushed motors, but require more complex driver electronics (three-phase inverters).
- **Stepper Motors**: Open-loop position control via discrete step commands (full-step, half-step, microstepping). No feedback required for basic operation, but susceptible to step loss under excessive load or acceleration — a key V&V risk since failures are silent unless an encoder is added for closed-loop verification.
- **Servo Motors**: A motor (typically DC or BLDC) paired with integrated position feedback and a local control loop, commanded via PWM or a digital bus (e.g., dynamixel protocol).

**Fluid Power Actuators**

- **Pneumatic Actuators**: Fast response, compliant/back-drivable, but compressible air limits precision and introduces control lag.
- **Hydraulic Actuators**: High force density, used in heavy-payload robotics; requires seals and pumps that introduce leak and maintenance failure modes.

**Compliant Actuation**

- **Series Elastic Actuators (SEAs)**: Insert a spring element between motor and load, enabling accurate force control and safer human-robot interaction at the cost of reduced position bandwidth.

### Motion Control Loop Structure

A typical closed-loop motion control system follows a cascaded structure:

```mermaid
flowchart LR
    REF[Reference Trajectory] --> POS[Position Controller]
    POS --> VEL[Velocity Controller]
    VEL --> CUR[Current/Torque Controller]
    CUR --> DRV[Motor Driver]
    DRV --> MOT[Motor]
    MOT --> LOAD[Mechanical Load]
    LOAD -->|Encoder Feedback| POS
    LOAD -->|Tachometer/Derived Velocity| VEL
    DRV -->|Current Sensor Feedback| CUR
```

Each inner loop (current, then velocity, then position) typically runs at a progressively lower bandwidth than the loop it contains, since each outer loop must be slower than the dynamics it is regulating to remain stable.

### PID Control Fundamentals

The most common feedback control law for each loop level is Proportional-Integral-Derivative (PID) control:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

- $K_p$: proportional gain — reduces steady-state error but excessive values induce oscillation.
- $K_i$: integral gain — eliminates residual steady-state error (e.g., from friction or gravity load) but can introduce "integral windup" if the actuator saturates.
- $K_d$: derivative gain — damps oscillation and improves transient response but amplifies sensor noise.

**Key Points**

- Integral windup must be explicitly handled (clamping, back-calculation) in any V&V test that drives the actuator into saturation, or the controller will exhibit large overshoot on recovery.
- Derivative term is frequently applied to the measured process variable rather than the error signal ("derivative on measurement") to avoid derivative kick on setpoint changes.

### Trajectory Generation

Rather than commanding a step change in setpoint, most systems generate a smooth trajectory to avoid excessive jerk (rate of change of acceleration), which stresses mechanical components and can excite structural resonances.

- **Trapezoidal velocity profiles**: constant acceleration, constant velocity, constant deceleration phases.
- **S-curve profiles**: bounded jerk, smoother transitions, reduced mechanical stress at the cost of longer move times for the same peak velocity.

### Feedback Sensors for Motion Control

- **Rotary encoders** (incremental or absolute) for position/velocity feedback — resolution (counts per revolution) bounds achievable positioning accuracy.
- **Current sensors** for torque estimation via the motor's torque constant, used in force-limited or collision-detection applications.
- **Limit switches / hard stops** for homing and safety interlocks.

### Common Failure Modes and V&V Focus

| Failure Mode | Cause | V&V Technique |
| --- | --- | --- |
| Position overshoot/oscillation | Poorly tuned $K_p$/$K_d$, mechanical resonance | Step response testing, frequency-domain (Bode) analysis |
| Steady-state error | Insufficient $K_i$, unmodeled friction/gravity | Static load testing across working range |
| Stepper step loss | Excess load/acceleration, missed pulses | Closed-loop encoder cross-check against commanded steps |
| Integral windup | Actuator saturation during large setpoint change | Saturation/recovery test sequences |
| Backlash-induced dead zone | Gear train mechanical play | Direction-reversal position error testing |

[Inference] Mechanical resonance frequencies are highly dependent on the specific chassis and payload configuration, so bench-identified gains often require re-validation after any structural or payload change.

**Next Steps**

- PID Tuning Methods (Ziegler-Nichols, Manual, Auto-tuning)
- State-Space Control and LQR for Multi-Axis Systems
- Trajectory Planning and Jerk-Limited Motion Profiles
- Torque and Force Control for Compliant Manipulation
- Hardware-in-the-Loop Testing for Motion Controllers