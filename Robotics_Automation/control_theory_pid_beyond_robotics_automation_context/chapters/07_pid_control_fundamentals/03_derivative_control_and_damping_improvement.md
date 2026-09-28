## Derivative Control and Damping Improvement

### Overview

Derivative control acts on the **rate of change** of the error signal, providing a control contribution proportional to how quickly the error is growing or shrinking. Unlike proportional action (reacts to present error) and integral action (reacts to accumulated past error), derivative action is inherently anticipatory — it responds to the error's *trend*, allowing it to counteract fast-developing deviations before they grow large. Its primary practical benefit is improved damping and reduced overshoot, achieved by adding phase lead independently of the loop's DC gain.

### Mathematical Formulation

The ideal derivative control law is:

$$u(t)=K_d\frac{de(t)}{dt}$$

where $K_d$ is the derivative gain. In the Laplace domain:

$$C(s)=K_ds$$

Combined into the full **PID** structure:

$$u(t)=K_pe(t)+K_i\int_0^te(\tau)\,d\tau+K_d\frac{de(t)}{dt}$$



$$C(s)=K_p+\frac{K_i}{s}+K_ds=\frac{K_ds^2+K_ps+K_i}{s}$$

The derivative gain is sometimes expressed via the **derivative time constant** $T_d=K_d/K_p$.

### Why Derivative Action Improves Damping

**Key Points**

- A pure differentiator $C(s)=K_ds$ contributes $+90°$ phase **lead** at all frequencies, directly counteracting the phase lag introduced by plant poles and by integral action.
- This phase lead increases phase margin at the gain crossover frequency $\omega_{gc}$ (see Stability Margins from Frequency Response) **without requiring a reduction in loop gain**, unlike simply lowering $K_p$ to improve stability.
- Because it acts on the error's *slope*, derivative action effectively "predicts" near-future error growth and opposes it early, which manifests as reduced overshoot and faster settling for a step response, without necessarily sacrificing steady-state accuracy (which is governed by $K_p$/$K_i$, not $K_d$).

### Worked Example: Second-Order Plant

Consider a mass-spring-damper-like second-order plant (representative of a robotic joint with inertia and low intrinsic damping):

$$G(s)=\frac{1}{ms^2+bs+k}$$

**Example**

Under proportional-only control $C(s)=K_p$, the closed-loop characteristic equation is:

$$ms^2+bs+(k+K_p)=0$$

Increasing $K_p$ raises the effective stiffness term but does **not** increase the damping coefficient $b$ — as $K_p$ grows, the closed-loop natural frequency $\omega_n=\sqrt{(k+K_p)/m}$ increases while the damping ratio $\zeta=\frac{b}{2\sqrt{m(k+K_p)}}$ actually **decreases**, driving the response toward increased oscillation/overshoot at high gain.

Adding a derivative term, $C(s)=K_p+K_ds$, changes the characteristic equation to:

$$ms^2+(b+K_d)s+(k+K_p)=0$$

**Output**: The derivative gain $K_d$ directly adds to the effective damping coefficient. This allows independent tuning: $K_p$ (via $k+K_p$) sets the effective stiffness/bandwidth, while $K_d$ (via $b+K_d$) sets the damping ratio — recovering the ability to keep $\zeta$ at a well-damped value (e.g., $\zeta\approx0.7$) even as $K_p$ is raised for faster response. This decoupling is the core practical value of the derivative term.

### Damping Ratio Relationship

For the closed-loop pair of dominant poles approximated as a standard second-order system:

$$\zeta=\frac{b+K_d}{2\sqrt{m(k+K_p)}}$$

Increasing $K_d$ alone increases $\zeta$ (more damping, less overshoot, slower rise time); increasing $K_p$ alone (holding $K_d$ fixed) decreases $\zeta$ (faster but more oscillatory). Balancing both is the essence of PD/PID tuning for second-order-dominant systems.

```mermaid
flowchart TD
    A["Error e(t)"] --> B["Compute de/dt"]
    B --> C["Derivative term: Kd * de/dt"]
    A --> D["Proportional term: Kp * e(t)"]
    C --> E["Sum: u(t) = P + D"]
    D --> E
    E --> F["Plant G(s): ms^2 + bs + k"]
    F --> G["Output y(t)"]
    G --> A
    F --> H["Effective damping: b + Kd"]
    F --> I["Effective stiffness: k + Kp"]
    H --> J["Higher Kd: more damping, less overshoot"]
    I --> K["Higher Kp: faster, but less damped unless Kd compensates"]
```

### Practical Problem: Derivative Kick and Noise Amplification

**Key Points**

- **Setpoint (derivative) kick**: if $e(t)=r(t)-y(t)$ and the reference $r(t)$ changes as a step, the ideal derivative term produces an instantaneous impulse (theoretically infinite spike) in the control signal, since $de/dt$ of a step is a Dirac delta. In practice this manifests as a large, undesirable actuator transient.
  - **Standard fix**: differentiate the *measured output* $y(t)$ instead of the error, since $y(t)$ is continuous even when $r(t)$ jumps: $u_D(t)=-K_d\frac{dy(t)}{dt}$. This is the "derivative on measurement" (or "derivative on PV") form found in most industrial and robotics PID implementations.
- **High-frequency noise amplification**: an ideal differentiator's gain grows unboundedly with frequency ($|C(j\omega)|=K_d\omega\to\infty$), so sensor noise — inevitably present at high frequency — is amplified severely, producing actuator chatter and excessive wear.
  - **Standard fix**: implement a **filtered derivative** (a first-order low-pass-augmented differentiator), commonly:



    $$C_D(s)=\frac{K_ds}{1+\frac{T_d}{N}s}$$

    where $N$ (typically in the range 8–20) limits the high-frequency gain of the derivative term to $K_d N/T_d$ instead of growing unbounded [Inference — the specific range for $N$ is a widely used industrial convention, not a universal requirement, and optimal values are plant- and noise-profile-dependent].

### Discrete-Time Implementation Note

In digital PID implementations, the derivative is commonly approximated via **backward difference**:

$$D_k=K_d\frac{y_{k-1}-y_k}{T_s}$$

(derivative on measurement, negated as noted above) or with the filtered form implemented as a discrete first-order IIR filter applied to the raw finite-difference estimate. Direct unfiltered finite-differencing of noisy sensor data is a common source of poor real-world PID performance despite a theoretically sound continuous-time design [Inference — exact filter coefficients and discretization method vary by control library and are not standardized].

### Practical Considerations for Robotics

**Key Points**

- Derivative action is especially valuable in **position control loops** for robotic joints, where inertia and low intrinsic damping (light structures, low-friction bearings/transmissions) make pure PI control prone to oscillation.
- **Velocity/current loops**, which are typically already fast and well-damped by the electrical time constant of the motor, often use little or no derivative term — excessive $K_d$ in a high-bandwidth current loop mostly amplifies switching/PWM noise.
- Derivative-on-measurement is the near-universal choice in commercial motion controllers and robotics middleware (e.g., typical industrial servo drive PID implementations) specifically to avoid derivative kick on setpoint changes/trajectory waypoints.
- Behavior of the derivative term under quantized position feedback (e.g., low-resolution encoders) can introduce significant noise into the raw finite difference, making the low-pass filter cutoff a critical, often plant-specific tuning parameter (behavior may vary depending on sensor resolution and sampling rate).

**Conclusion**: Derivative control's core contribution is damping enhancement via phase lead, decoupling the "speed" tuning knob ($K_p$) from the "stability/overshoot" tuning knob ($K_d$) in a way pure PI control cannot achieve. Its practical implementation, however, requires care: derivative-on-measurement to avoid setpoint kick, and a low-pass filter to avoid pathological high-frequency noise amplification — both standard modifications in virtually every real-world PID controller.

**Next Steps**

- Full PID transfer function synthesis and tuning heuristics (Ziegler-Nichols, Cohen-Coon, and modern methods)
- Derivative filtering design and the tradeoff between noise rejection and phase lead
- Cascade control architectures separating fast (velocity/current) and slow (position) loop damping requirements
- Discrete-time PID implementation and finite-difference/IIR filter design
- Feedforward control combined with PID for trajectory tracking in robotic motion control