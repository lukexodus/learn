## Proportional Control and Its Limitations

### Overview

Proportional control is the simplest feedback control law: the control action is directly proportional to the instantaneous error between a desired setpoint and the measured process variable. It forms the foundational "P" term of PID control and is often the first control strategy taught and implemented, but it carries structural limitations that motivate the addition of integral and derivative terms.

### Mathematical Formulation

Given a reference (setpoint) $r(t)$ and measured output $y(t)$, define the error:

$$e(t)=r(t)-y(t)$$

The proportional control law is:

$$u(t)=K_pe(t)$$

where $K_p$ is the proportional gain and $u(t)$ is the control signal applied to the plant (actuator command).

In the Laplace domain, the proportional controller transfer function is simply:

$$C(s)=K_p$$

### Closed-Loop Behavior

For a plant $G(s)$ under unity-feedback proportional control, the closed-loop transfer function is:

$$T(s)=\frac{K_pG(s)}{1+K_pG(s)}$$

**Key Points**

- Increasing $K_p$ generally increases loop gain, reducing steady-state error magnitude but not eliminating it (except in special plant structures — see Steady-State Error below).
- Increasing $K_p$ typically increases closed-loop bandwidth and speeds up the transient response.
- Beyond a certain gain, increasing $K_p$ degrades relative stability, producing overshoot, ringing, or outright instability, since higher gain erodes phase and gain margins.

### Worked Example: First-Order Plant

Consider a DC motor velocity loop modeled as a first-order plant:

$$G(s)=\frac{1}{\tau s+1}$$

**Example**

Closed-loop transfer function under proportional control:

$$T(s)=\frac{K_p}{\tau s+1+K_p}=\frac{K_p/(1+K_p)}{\frac{\tau}{1+K_p}s+1}$$

This is a first-order system with:

- **DC gain**: $\frac{K_p}{1+K_p}$ — approaches 1 as $K_p\to\infty$, but never exactly reaches 1 for finite $K_p$.
- **Time constant**: $\frac{\tau}{1+K_p}$ — decreases (faster response) as $K_p$ increases.

**Output**: For a unit step reference, steady-state error is $e_{ss}=1-\frac{K_p}{1+K_p}=\frac{1}{1+K_p}$. As $K_p\to\infty$, $e_{ss}\to0$, but any finite gain leaves a nonzero residual error — this is the classic **proportional droop** or **offset**.

### Limitation 1: Steady-State Error (Offset)

**Key Points**

- For plants without a free integrator (Type 0 systems, no pole at $s=0$), proportional-only control always leaves a nonzero steady-state error to a step reference, proportional to $\frac{1}{1+K_p}$ (using the final value theorem and the system's static gain).
- This error can be driven arbitrarily small by increasing $K_p$, but never eliminated for finite gain — and arbitrarily large $K_p$ is rarely achievable due to actuator saturation, noise amplification, and the stability tradeoff below.
- If the plant itself contains an integrator (Type 1, e.g., $G(s)=\frac{1}{s(\tau s+1)}$, common in position control from a velocity-integrating actuator), proportional control alone *can* achieve zero steady-state error to a step, since the loop already has infinite DC gain from the plant's own pole at the origin.
- Steady-state error to a **ramp** reference, however, persists even for Type 1 systems under pure P control — this requires Type 2 behavior (an integrator in the controller itself, i.e., the "I" in PID) to eliminate.

### Limitation 2: Stability–Performance Tradeoff

Raising $K_p$ to reduce steady-state error and speed up response simultaneously reduces phase margin and gain margin (see Stability Margins from Frequency Response), because the gain crossover frequency $\omega_{gc}$ shifts higher into a region of greater plant phase lag.

**Example**

For a plant with multiple poles, e.g.:

$$G(s)=\frac{K}{(s+1)(s+2)(s+5)}$$

low $K_p$ yields a well-damped, sluggish response with high phase margin; increasing $K_p$ pushes $\omega_{gc}$ toward the phase crossover frequency $\omega_{pc}$, shrinking phase margin, until at a critical gain $K_p=K_{crit}$ the loop reaches the stability boundary (phase margin $=0$), and any further increase causes sustained oscillation or divergence.

This tradeoff is fundamental to any single-gain proportional design — it cannot be resolved by proportional action alone, only mitigated by adding compensation (lead/lag, PID terms) that reshapes the frequency response independently of raw gain.

### Limitation 3: Sensitivity to Disturbances and Noise

- **Load disturbances**: because proportional control only reacts to *current* error, a constant external disturbance (e.g., gravity load on a robotic arm joint, friction) produces a persistent nonzero error unless $K_p$ is very high (again bounded by stability and actuator limits).
- **Measurement noise**: proportional gain amplifies sensor noise directly and linearly into the control signal ($u=K_pe$); high $K_p$ for better tracking directly increases actuator chatter and wear, a particularly relevant concern in precision robotics and CNC systems.

### Limitation 4: No Predictive or Historical Compensation

**Key Points**

- Proportional control has no memory of past error (unlike the integral term) and no anticipation of error trend (unlike the derivative term).
- It cannot correct for systematic, slowly-varying disturbances or model biases — this is precisely the gap the integral term is designed to close.
- It provides no damping enhancement beyond what is achievable via gain alone — the derivative term is needed to add phase lead independently of DC gain.

```mermaid
flowchart TD
    A["Reference r(t)"] --> B["Error e(t) = r(t) - y(t)"]
    B --> C["Proportional Controller: u(t) = Kp * e(t)"]
    C --> D["Plant G(s)"]
    D --> E["Output y(t)"]
    E --> B
    D --> F{"Increase Kp?"}
    F -->|"Yes"| G["Faster response, lower offset"]
    F -->|"Yes"| H["Reduced phase/gain margin, risk of oscillation"]
    G --> I["Tradeoff: cannot achieve zero offset AND high stability margin simultaneously with P-only"]
    H --> I
```

### Practical Illustration: Gain Sweep Behavior (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<text x="320" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" font-weight="bold">Step Response vs. Proportional Gain (svg_diagram)</text>
<line x1="60" y1="300" x2="600" y2="300" stroke="black" stroke-width="1.5" />
<line x1="60" y1="300" x2="60" y2="40" stroke="black" stroke-width="1.5" />
<text x="330" y="330" text-anchor="middle" font-size="13" font-family="sans-serif">Time</text>
<text x="25" y="170" text-anchor="middle" font-size="13" font-family="sans-serif" transform="rotate(-90 25 170)">Output y(t)</text>
<line x1="60" y1="120" x2="600" y2="120" stroke="gray" stroke-width="1" stroke-dasharray="4,3" />
<text x="605" y="124" font-size="11" font-family="sans-serif">Setpoint</text>
<path d="M 60 300 C 150 280, 250 250, 600 210" fill="none" stroke="#2266cc" stroke-width="2" />
<text x="500" y="225" font-size="11" fill="#2266cc" font-family="sans-serif">Low Kp (slow, high offset)</text>
<path d="M 60 300 C 130 200, 200 150, 600 135" fill="none" stroke="#22aa55" stroke-width="2" />
<text x="470" y="150" font-size="11" fill="#22aa55" font-family="sans-serif">Moderate Kp (faster, small offset)</text>
<path d="M 60 300 C 100 80, 160 160, 220 110 C 280 70, 340 135, 400 118 C 460 108, 520 122, 600 120" fill="none" stroke="#cc4422" stroke-width="2" />
<text x="430" y="90" font-size="11" fill="#cc4422" font-family="sans-serif">High Kp (overshoot, ringing)</text>
</svg>

**Conclusion**: Proportional control is computationally trivial, intuitive, and effective for simple, well-damped plants where moderate steady-state error is acceptable. However, its fundamental limitation — coupling error reduction directly to gain, which simultaneously degrades stability margins — makes it insufficient alone for most precision robotics and automation tasks requiring both zero steady-state error and robust dynamic performance. This motivates augmentation with integral action (eliminating offset) and derivative action (adding damping/phase lead independent of gain), forming the full PID structure.

**Next Steps**

- Integral action and elimination of steady-state error
- Derivative action and phase lead compensation
- Combined PID transfer function and controller tuning heuristics (Ziegler-Nichols and beyond)
- Anti-windup mechanisms for integral action under actuator saturation
- Frequency-domain interpretation of P, PI, PD, and PID loop shaping