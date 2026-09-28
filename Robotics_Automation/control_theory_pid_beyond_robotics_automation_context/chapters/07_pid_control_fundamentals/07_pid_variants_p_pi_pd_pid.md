## PID Variants (P, PI, PD, PID)


### Overview

The full PID control law is rarely deployed in its complete three-term form for every application. Depending on plant characteristics, disturbance profile, and performance requirements, practitioners commonly select a **subset** of the P, I, and D terms — yielding the P, PI, PD, and full PID variants. Each variant carries a distinct combination of the strengths and limitations discussed individually in this chapter (Proportional Control and Its Limitations, Integral Control and Elimination of Steady-State Error, Derivative Control and Damping Improvement). This reference consolidates their comparative structure, use cases, and tradeoffs.

### Summary Comparison Table

| Variant | Control Law | Eliminates Step $e_{ss}$? | Adds Damping? | Common Use Case |
| --- | --- | --- | --- | --- |
| P | $u=K_pe$ | No (Type 0 plants) | No | Simple, fast loops tolerant of offset (e.g., some flow control) |
| PI | $u=K_pe+K_i\int e\,d\tau$ | Yes | No | Where zero steady-state error matters more than transient damping (e.g., temperature, level control) |
| PD | $u=K_pe+K_d\dot e$ | No | Yes | Fast, lightly-damped mechanical systems where offset is tolerable or handled elsewhere (e.g., some position loops with gravity feedforward) |
| PID | $u=K_pe+K_i\int e\,d\tau+K_d\dot e$ | Yes | Yes | General-purpose default; most robotic joint and process control loops |

### Proportional (P) Control

**Key Points**

- Simplest form: $C(s)=K_p$.
- Leaves nonzero steady-state error for Type 0 plants; can achieve zero steady-state error for step references on Type 1 plants (where the plant itself already contains an integrator).
- No damping enhancement beyond what raw gain provides — increasing $K_p$ to reduce offset directly trades against stability margin.
- Appropriate when: the plant already has acceptable intrinsic damping, some steady-state offset is tolerable, and computational/tuning simplicity is prioritized over precision.

### Proportional-Integral (PI) Control

**Key Points**

- Control law: $C(s)=K_p+\frac{K_i}{s}=K_p\frac{s+K_i/K_p}{s}$ — adds one pole at the origin and one real zero.
- Eliminates steady-state error to step references and constant disturbances by raising the loop's effective Type by one (see Integral Control and Elimination of Steady-State Error).
- Does **not** directly improve damping; in fact, the added phase lag from the integrator's pole at the origin typically *reduces* phase margin relative to a P-only design at the same crossover frequency, all else equal.
- **Best suited to plants with naturally adequate or easily-achieved damping**, where the primary tuning objective is offset elimination rather than overshoot control. Classic application: temperature control loops, where thermal plant dynamics are typically slow and well-damped, and the practical requirement is zero steady-state temperature offset — derivative action is often omitted or minimal because temperature sensor noise makes derivative action difficult to use effectively and thermal plants rarely need additional damping.
- Also common in **liquid level control** and other slow process-control loops for similar reasons.

### Proportional-Derivative (PD) Control

**Key Points**

- Control law: $C(s)=K_p+K_ds=K_d\left(s+\frac{K_p}{K_d}\right)$ — adds one real zero, no additional pole.
- Improves damping by adding phase lead, allowing higher $K_p$ (faster response) without the overshoot penalty a P-only design would incur (see Derivative Control and Damping Improvement).
- Does **not** eliminate steady-state error to a step for Type 0 plants — since there is no integrator, the same $e_{ss}=\frac{1}{1+K_p}$-type offset persists as in P-only control.
- **Best suited to fast mechanical/robotic position or velocity loops where an alternative mechanism already handles steady offset** — e.g., a robotic manipulator joint with explicit **gravity compensation feedforward** ($\tau=-K_p\tilde q-K_d\dot q+G(q)$) can achieve zero steady-state position error via the feedforward term alone, making integral action unnecessary and allowing PD to focus purely on transient shaping.
- Also common in systems where integral windup risk is a serious concern and the steady-state offset can be tolerated or handled by other means (e.g., some fast inner-loop torque/current controllers).

### Full PID Control

**Key Points**

- Combines all three benefits: bandwidth/responsiveness ($K_p$), offset elimination ($K_i$), and damping ($K_d$), at the cost of a more complex three-way tuning interaction (see Effect of Each PID Term on Transient Response) and the practical hazards of integral windup and derivative noise sensitivity.
- The general-purpose default for the majority of single-axis robotic position and velocity control loops, and for most industrial process control loops where both steady-state accuracy and transient quality matter.
- Requires the most complete set of practical safeguards: derivative-on-measurement (avoiding setpoint kick), derivative filtering (avoiding noise amplification), and anti-windup (avoiding integral runaway under actuator saturation).

```mermaid
flowchart TD
    A["Select PID variant based on plant/requirements"] --> B{"Steady-state error to step must be zero?"}
    B -->|"No"| C{"Damping/overshoot a concern?"}
    B -->|"Yes"| D{"Damping/overshoot a concern?"}
    C -->|"No"| E["P control"]
    C -->|"Yes"| F["PD control"]
    D -->|"No"| G["PI control"]
    D -->|"Yes"| H["Full PID control"]
    F --> I["Consider feedforward for offset elimination instead of I term"]
    G --> J["Verify phase margin adequate despite integrator lag"]
    H --> K["Requires anti-windup + derivative filtering + derivative-on-measurement"]
```

### Selecting a Variant: Decision Considerations

**Key Points**

- **Does the plant already have an integrator (Type 1+)?** If so, P or PD may already achieve zero steady-state error to a step, making the I term unnecessary for that specific input class (though a ramp reference would still show offset without integral action).
- **Is a feedforward or bias-compensation path available?** In many robotic systems, known disturbances (gravity, known friction models) can be compensated via feedforward rather than integral action, allowing a PD-only feedback structure with faster, better-behaved dynamics and no windup risk.
- **Is actuator saturation frequent?** Frequent saturation strongly favors either omitting the integral term (using PD) or including robust anti-windup logic if PI/PID is required — see Integral Windup and Its Consequences.
- **Is sensor noise significant?** Heavy sensor noise disfavors aggressive derivative gain regardless of variant chosen, and may push toward a PI-only design in exchange for accepting the associated phase-lag/damping tradeoff.
- **Is the process slow relative to control update rate (typical of thermal/chemical process control)?** These processes often favor PI over PID, since derivative action on noisy slow-sensor data provides little benefit and adds implementation complexity.

### Practical Considerations for Robotics and Automation

**Key Points**

- **Robotic position/velocity loops**: typically full PID or PD-with-feedforward, since both fast response and low overshoot matter, and gravity/friction compensation is often available as feedforward.
- **Torque/current loops** (innermost cascade loop, high bandwidth): commonly PI, since the electrical/motor dynamics are usually already well-damped and the priority is fast, offset-free current tracking rather than additional damping shaping.
- **Process control (temperature, flow, level)**: typically PI, occasionally PID with conservative derivative gain, rarely aggressive PD, due to slow, noise-prone process dynamics.
- Behavior of any variant under model mismatch (the assumed plant structure deviating from the true physical system) can differ meaningfully from the idealized second-order analysis presented in the individual-term references (behavior may vary depending on how well the plant model matches reality).

**Conclusion**: The choice among P, PI, PD, and full PID is not a matter of "more terms is always better" — each added term brings both a specific benefit and a specific cost (added phase lag from I, added noise sensitivity from D). Effective controller design starts from an assessment of which limitation (offset, damping, or both) is actually operative for the plant and application at hand, and selects the minimal variant that addresses it, reserving full PID for cases genuinely requiring both offset elimination and transient shaping.

**Related Topics**

- PID Tuning Methods: Ziegler-Nichols, Cohen-Coon, and Relay Feedback
- Cascade Control Architectures Separating Fast and Slow Loops
- Feedforward and Computed-Torque Control Augmenting PID
- Two-Degree-of-Freedom Control Structures (Setpoint Weighting)
- Model-Based Alternatives to PID: LQR, MPC, and State-Feedback Control