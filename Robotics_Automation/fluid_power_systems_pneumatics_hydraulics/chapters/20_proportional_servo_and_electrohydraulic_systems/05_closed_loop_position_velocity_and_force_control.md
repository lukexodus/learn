## Closed-Loop Position, Velocity, and Force Control


### Overview

Closed-loop control is the algorithmic core of electrohydraulic systems — the logic that compares a commanded setpoint against measured feedback and continuously adjusts a valve command to drive the error toward zero. While preceding topics addressed the sensing (electrohydraulic actuators) and valve technology (proportional and servo valves) that make closed-loop control physically possible, this topic focuses on the control theory and practical implementation considerations for position, velocity, and force control loops specifically as applied to hydraulic systems.

### The Basic Closed-Loop Structure

Every closed-loop control application shares the same fundamental structure: a commanded setpoint is compared against measured feedback to compute an error signal, which a control algorithm processes to produce a correction command sent to the final control element (a proportional or servo valve), which affects the physical process (actuator motion), which is measured again by the sensor to close the loop.

```mermaid
flowchart LR
    A[Setpoint] --> B((Sum/Error))
    C[Feedback sensor] --> B
    B --> D[Controller: PID or advanced algorithm]
    D --> E[Valve command]
    E --> F[Proportional/servo valve]
    F --> G[Hydraulic actuator]
    G --> H[Physical output: position, velocity, or force]
    H --> C
```

### PID Control Fundamentals

**The Three Terms**

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\, d\tau + K_d \frac{de(t)}{dt}$$

- **Proportional ($K_p$)**: produces a correction directly proportional to the current error; higher $K_p$ gives a faster response but excessive gain risks oscillation/instability
- **Integral ($K_i$)**: accumulates error over time, eliminating steady-state error that a proportional term alone cannot fully correct (since a pure proportional controller requires some residual error to produce any output at all); excessive integral gain can cause overshoot and slow oscillation ("integral windup" in extreme cases)
- **Derivative ($K_d$)**: responds to the rate of change of error, providing a damping effect that can reduce overshoot and improve stability margin, but is also more sensitive to sensor noise, since differentiating a noisy signal amplifies that noise

**Why Hydraulic Systems Present Distinct Tuning Challenges**

Hydraulic systems have dynamic characteristics that differ from purely electrical/electromechanical systems, which affects PID tuning approaches:

- **Fluid compressibility**: while hydraulic fluid is often treated as incompressible for basic circuit analysis, at the control-loop level, fluid compressibility (along with hose/line expansion under pressure) introduces a spring-like compliance element in the system's dynamic response, contributing to resonance behavior that must be accounted for in tuning
- **Valve nonlinearity**: proportional and servo valve flow gain is often nonlinear across the spool's range (particularly near the null/center position, where overlap or underlap geometry affects the flow-vs-position relationship), meaning a controller tuned for good performance at one operating point may behave differently at another
- **Friction (stiction and viscous friction)**: static friction in cylinder seals and valve spools introduces nonlinear, position/velocity-dependent behavior that can cause limit cycling (a persistent small oscillation around the setpoint) if not adequately addressed, which is part of why dither is applied at the valve level as discussed in proportional/servo valve topics
- **Load dynamics**: the mass, inertia, and any external spring/damping characteristics of the driven load significantly affect the overall system's natural frequency and damping, meaning the same valve and actuator combination can require different tuning for different loads

[Inference — these hydraulic-specific dynamic characteristics and their effect on control tuning are well-established considerations in electrohydraulic control engineering literature broadly; the specific magnitude of each effect is highly system-specific and would require system identification/testing for precise characterization in a given application.]

### Position Control Loops

**Typical Application**

Driving a cylinder or rotary actuator to reach and hold a commanded position, using position feedback (magnetostrictive transducer, encoder, or potentiometer as covered in electrohydraulic actuators) in the loop.

**Common Challenges**

- **Overshoot near the target position**: aggressive proportional/derivative tuning to achieve fast approach can cause the actuator to overshoot the commanded position before settling, particularly problematic in applications with hard mechanical stops or precision positioning requirements
- **Position holding under load disturbance**: once at the commanded position, external load changes (e.g., an added weight, a changing external force) require the control loop to actively counteract the disturbance to maintain position, which is where integral action becomes particularly important for eliminating steady-state position error under a sustained disturbance

### Velocity Control Loops

**Typical Application**

Maintaining a commanded actuator speed (linear cylinder speed or rotary motor speed) regardless of load-induced pressure variation, often building on (or working in coordination with) the pressure-compensated proportional flow control valve technology covered separately, but implemented here as a full closed-loop system with velocity feedback (commonly derived from differentiating position feedback, or from a direct tachometer signal on a rotary motor).

**Velocity Loop vs. Hardware Pressure Compensation**

A pressure-compensated flow control valve provides load-pressure-independent flow (and therefore reasonably constant velocity) through a purely hydro-mechanical mechanism without requiring an external electronic control loop. A full closed-loop velocity control system adds electronic feedback and correction on top of (or instead of) this hydro-mechanical compensation, which can achieve tighter velocity regulation and adapt to conditions the hydro-mechanical compensator alone might not fully address (e.g., temperature-driven viscosity changes affecting the valve's flow characteristic, if not also temperature-compensated). [Inference — this comparison reflects the general relationship between hydro-mechanical compensation and electronic closed-loop control as complementary rather than mutually exclusive approaches; specific system designs vary in how much they rely on each.]

### Force Control Loops

**Typical Application**

Controlling actuator force output to a commanded setpoint, using load cell feedback (most accurate) or pressure-based force estimation (lower cost, less accurate) as covered in electrohydraulic actuators.

**Distinct Stability Characteristics**

Force control loops often exhibit different stability characteristics than position control loops for the same physical hydraulic system, because the relationship between valve command and force output depends heavily on the stiffness of the load being pushed against. Pushing against a very stiff (rigid) load can make force control loops prone to instability at gains that would be perfectly stable when pushing against a more compliant load, since a rigid load produces a much steeper force-response-to-small-position-change relationship. [Inference — this stiffness-dependent stability characteristic of hydraulic force control is a recognized phenomenon in electrohydraulic control engineering, though quantifying the specific stability boundary for a given application requires system-specific analysis rather than a general numeric rule.]

**Position-to-Force Transition**

As introduced in electrohydraulic actuators, many practical applications transition from position control (during a rapid, non-contact approach phase) to force control (once contact with a workpiece or load is established), since attempting force control before contact is made is generally undefined/unstable (there's no meaningful force feedback to control against until contact occurs), and attempting to precisely position-control the final force-critical contact would require impractically precise knowledge of exact geometry.

```mermaid
flowchart TD
    A[Cycle start: rapid approach] --> B[Position control mode active]
    B --> C{Contact detected? via position plateau or minimum pressure threshold}
    C -->|No| B
    C -->|Yes| D[Switch to force control mode]
    D --> E[Force/pressure feedback now used for control loop]
    E --> F{Commanded force reached?}
    F -->|No| E
    F -->|Yes| G[Hold force / proceed to next process step]
```

### Feedforward Control (Supplementing PID)

Many practical electrohydraulic control implementations add a feedforward term to the basic PID structure — a command component calculated directly from the setpoint trajectory (e.g., commanded velocity profile) rather than purely from feedback error. Feedforward can significantly improve tracking performance for known, predictable motion profiles, since it doesn't need to "wait" for an error to develop before responding, unlike pure feedback (PID) control which is inherently reactive. [Inference — feedforward control as a supplement to PID feedback is a standard control engineering technique broadly applied across many domains including electrohydraulics; its specific implementation and benefit magnitude are application-dependent.]

### PID with Feedforward Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260">
<text x="330" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">PID Control with Feedforward Path (svg_diagram)</text>


<text x="60" y="100" text-anchor="middle" font-size="10" fill="#333">Setpoint</text>

<path d="M 60 110 L 60 160" stroke="#333" stroke-width="2" />


<path d="M 60 110 L 150 80" stroke="#1a6b34" stroke-width="2" fill="none" />
<rect x="150" y="55" width="100" height="40" fill="#dfeee0" stroke="#333" stroke-width="2" />
<text x="200" y="79" text-anchor="middle" font-size="10" fill="#1a6b34">Feedforward</text>

<circle cx="90" cy="160" r="14" fill="none" stroke="#333" stroke-width="2" />
<text x="90" y="165" text-anchor="middle" font-size="10" fill="#333">Σ</text>
<path d="M 104 160 L 150 160" stroke="#333" stroke-width="2" />
<rect x="150" y="140" width="100" height="40" fill="#e8f4fc" stroke="#333" stroke-width="2" />
<text x="200" y="164" text-anchor="middle" font-size="10" fill="#333">PID</text>

<path d="M 250 75 L 320 75 L 320 130" stroke="#1a6b34" stroke-width="2" fill="none" />
<path d="M 250 160 L 300 160 L 300 130" stroke="#333" stroke-width="2" fill="none" />
<circle cx="320" cy="130" r="14" fill="none" stroke="#333" stroke-width="2" />
<text x="320" y="134" text-anchor="middle" font-size="10" fill="#333">+</text>
<path d="M 334 130 L 420 130" stroke="#333" stroke-width="2" />
<rect x="420" y="110" width="110" height="40" fill="#f5eadd" stroke="#333" stroke-width="2" />
<text x="475" y="134" text-anchor="middle" font-size="10" fill="#333">Valve + Actuator</text>
<path d="M 530 130 L 590 130 L 590 200 L 90 200 L 90 174" stroke="#333" stroke-width="2" fill="none" />
<text x="340" y="220" text-anchor="middle" font-size="9" fill="#333">Feedback (position/velocity/force sensor)</text>
</svg>

### Advanced Control Strategies Beyond PID

For applications where standard PID (with or without feedforward) doesn't provide sufficient performance, additional control strategies are sometimes employed:

- **Gain scheduling**: adjusting PID gains dynamically based on operating conditions (e.g., different gains for different load ranges or actuator positions), addressing the nonlinear behavior that a single fixed set of PID gains cannot optimally handle across the full operating range
- **Adaptive control**: automatically adjusting control parameters in response to observed system behavior, useful where load characteristics change unpredictably or over time
- **Model-based/model-predictive control**: using a mathematical model of the hydraulic system's dynamics to predict and optimize control action, potentially offering better performance than reactive PID alone for complex or fast-changing control problems

[Speculation — the prevalence of these advanced strategies specifically within mainstream industrial/mobile electrohydraulic applications, as opposed to specialized high-performance/research contexts, is not something I can characterize with confidence; standard PID with feedforward remains widely reported as sufficient for the large majority of practical electrohydraulic control applications, but I don't have a verified basis for quantifying the adoption rate of more advanced strategies across the broader industry.]

### Common Closed-Loop Control Problems

- **Limit cycling**: a persistent small-amplitude oscillation around the setpoint, often caused by valve/actuator stiction combined with integral action attempting to correct a small steady-state error, sometimes mitigated by dither at the valve or careful tuning of integral gain
- **Instability from excessive gain**: manifests as growing oscillation rather than settling to the setpoint, requiring gain reduction or improved damping (derivative term or physical system damping)
- **Poor disturbance rejection**: a loop tuned only for good setpoint-tracking performance may respond poorly to external load disturbances if integral action is insufficient
- **Force control instability against stiff loads**: as noted above, a control loop stable in position mode or against compliant loads may become unstable when transitioned to force control against a very rigid load, requiring gain reduction or a different control strategy for that phase

### Key Points

- Closed-loop position, velocity, and force control share the same fundamental error-feedback structure but differ in sensor type, typical challenges, and stability characteristics.
- PID tuning for hydraulic systems must account for fluid compressibility, valve nonlinearity, friction/stiction, and load dynamics — distinct considerations compared to purely electromechanical control systems.
- Force control loops are particularly sensitive to load stiffness, often requiring different (typically lower) gains than a position control loop on the same physical system.
- Position-to-force mode switching is a common practical strategy for applications requiring both rapid approach and precise final force control.
- Feedforward control, added alongside PID feedback, can significantly improve tracking performance for predictable motion profiles.

**Related Topics**

- Electrohydraulic actuators (sensing technologies feeding these control loops)
- Proportional directional and pressure valves / Servo valve construction and operation (final control elements)
- Proportional flow control valves (hydro-mechanical velocity regulation as a complement to electronic velocity control)
- System identification and hydraulic system dynamic modeling
- Gain scheduling and adaptive control strategies for nonlinear hydraulic systems