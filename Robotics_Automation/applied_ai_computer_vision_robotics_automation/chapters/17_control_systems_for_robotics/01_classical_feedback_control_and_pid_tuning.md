## Classical Feedback Control and PID Tuning


### Overview

Proportional-Integral-Derivative (PID) control is the most widely deployed feedback control architecture in robotics, forming the basis of joint-level position/velocity control loops in the overwhelming majority of industrial and research manipulators, mobile robots, and legged systems. Despite the availability of more sophisticated model-based control techniques (computed-torque control, whole-body optimization), PID remains dominant at the innermost control loop level due to its simplicity, robustness to unmodeled dynamics, and minimal computational requirements.

### The PID Control Law

Given a reference (desired) value $r(t)$ and measured output $y(t)$, define error $e(t) = r(t) - y(t)$. The PID control law computes:

$$u(t) = K_p e(t) + K_i\int_0^t e(\tau)d\tau + K_d\frac{de(t)}{dt}$$

**Key Points**

- $K_p$ (proportional gain): produces control action proportional to current error — the primary term driving the system toward the setpoint
- $K_i$ (integral gain): accumulates past error over time, driving steady-state error toward zero even in the presence of constant disturbances or model bias (e.g., gravity torque on a robot joint) that a pure proportional term alone cannot fully cancel
- $K_d$ (derivative gain): responds to the rate of change of error, providing anticipatory damping that counteracts overshoot and oscillation

### Effect of Each Term

#### Proportional-Only Control (P)

- **Key Points**: produces a control action directly proportional to error, but for many physical systems (including robot joints with any static load) leaves a persistent **steady-state error** — the system settles at an offset from the setpoint because a nonzero error is required to sustain the (nonzero) control action needed to counteract a constant disturbance/load

#### Adding Integral Action (PI)

- **Key Points**: eliminates steady-state error for constant reference/disturbance inputs by accumulating error over time until the accumulated term alone is sufficient to counteract the disturbance without requiring persistent proportional error
- **Integral windup**: a significant practical hazard — if the actuator saturates (cannot produce the commanded control action, e.g., hits a torque/velocity limit) while error persists, the integral term continues accumulating unboundedly, causing large overshoot once the system finally begins tracking again; standard mitigations include integral clamping (freezing accumulation during saturation) or back-calculation anti-windup schemes

#### Adding Derivative Action (PID)

- **Key Points**: introduces damping proportional to the rate of change of error, allowing higher proportional gain to be used (faster response) while maintaining stability/reduced overshoot than would be achievable with proportional action alone
- **Derivative kick and noise sensitivity**: pure derivative-of-error implementations produce a large transient spike when the setpoint changes abruptly (since $de/dt$ is large at a step change); a standard practical modification computes the derivative term from the *measured output* $y(t)$ rather than the error (**derivative-on-measurement**), avoiding this artifact since the setpoint itself doesn't appear in the derivative computation
- Derivative action is also inherently sensitive to measurement noise (differentiation amplifies high-frequency noise); practical implementations commonly apply a low-pass filter to the derivative term, trading some phase lag for reduced noise amplification

### PID Response Characteristics (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.setpoint { stroke: #999; stroke-width: 1.5; stroke-dasharray: 5,3; }
.p { fill: none; stroke: #4a6fa5; stroke-width: 2; }
.pi { fill: none; stroke: #2e7d32; stroke-width: 2; }
.pid { fill: none; stroke: #c62828; stroke-width: 2; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<line class="axis" x1="60" y1="270" x2="650" y2="270" />
<line class="axis" x1="60" y1="30" x2="60" y2="270" />
<text class="label" x="655" y="275">time</text>
<text class="label" x="20" y="30">output</text>
<line class="setpoint" x1="60" y1="80" x2="650" y2="80" />
<text class="label" x="560" y="75">setpoint</text>
<path class="p" d="M 60,270 C 150,150 250,100 650,140" />
<text class="label" x="500" y="160" fill="#4a6fa5">P only: steady-state error</text>
<path class="pi" d="M 60,270 C 130,140 220,60 300,90 S 450,85 650,80" />
<text class="label" x="350" y="55" fill="#2e7d32">PI: zero steady-state error, some overshoot</text>
<path class="pid" d="M 60,270 C 120,150 200,75 260,80 S 400,80 650,80" />
<text class="label" x="200" y="230" fill="#c62828">PID: reduced overshoot, damped settling</text>
</svg>

### PID Tuning Methods

#### Ziegler-Nichols Method

**Key Points**

- A classical empirical tuning heuristic: increase $K_p$ alone (with $K_i=K_d=0$) until the closed-loop system exhibits sustained oscillation at a critical gain $K_u$ with oscillation period $T_u$, then set $K_p, K_i, K_d$ according to fixed ratio formulas derived from $K_u$ and $T_u$ (e.g., for full PID: $K_p = 0.6K_u$, $K_i = 2K_p/T_u$, $K_d = K_pT_u/8$)
- [Inference] While historically significant and still referenced, Ziegler-Nichols tuning is widely regarded as producing relatively aggressive, oscillatory closed-loop responses by modern standards, and deliberately driving a real robotic system to sustained oscillation carries practical risk (mechanical stress, safety hazard) that makes the method less commonly applied directly on physical hardware without caution

#### Manual/Heuristic Tuning

- **Key Points**: a common practical approach — start with $K_p$ only, increasing until acceptable response speed with tolerable overshoot; add $K_d$ to damp oscillation and allow further $K_p$ increase; add small $K_i$ only if steady-state error is unacceptable, since integral action is the term most associated with oscillation/instability risk if increased carelessly
- Iterative and system-specific, requiring engineering judgment; general community heuristics exist (e.g., "increase $K_p$ until oscillation, then back off") but exact procedures and acceptable outcomes vary by application (a compliant, safety-critical joint near humans tolerates different tuning than a stiff industrial positioning application)

#### Model-Based Tuning

- Given an approximate linear model of the plant (e.g., a single joint approximated as a second-order mass-damper-spring-like system), analytical pole-placement or frequency-domain (Bode/Nyquist-based) design techniques can directly compute gains achieving specified performance criteria (settling time, overshoot, phase margin), offering more principled tuning than pure trial-and-error at the cost of requiring a reasonably accurate plant model

### PID Tuning Procedure

```mermaid
flowchart TD
    A[Start: Ki=0, Kd=0] --> B[Increase Kp until acceptable rise time]
    B --> C{Excessive overshoot or oscillation?}
    C -->|Yes| D[Add/increase Kd to add damping]
    D --> E{Overshoot acceptable now?}
    E -->|No| B
    E -->|Yes| F{Steady-state error present?}
    C -->|No| F
    F -->|Yes| G[Add small Ki to eliminate steady-state error]
    G --> H{New oscillation from Ki?}
    H -->|Yes| I[Reduce Ki, consider anti-windup]
    I --> H
    H -->|No| J[Validate across operating range and disturbances]
    F -->|No| J
    J --> K{Performance acceptable across full range?}
    K -->|No| B
    K -->|Yes| L[Tuning complete]
```

### PID in Robotic Joint Control Context

**Key Points**

- Most commonly deployed as an inner **position or velocity control loop** at each joint, often running at high update rates (kHz-range) directly in motor drive electronics or a dedicated real-time control layer, with higher-level trajectory/task planning providing the reference signal $r(t)$ tracked by each joint's PID loop
- Frequently combined with model-based feedforward terms (e.g., gravity compensation $G(q)$ computed via the manipulator dynamics equation) added directly to the PID output — this **feedforward + PID feedback** architecture reduces the burden on the feedback terms alone to counteract known, predictable disturbances (like gravity), often substantially improving tracking accuracy compared to PID feedback alone
- For multi-joint manipulators, each joint is typically controlled by an **independent** PID loop (decentralized control), implicitly treating cross-joint coupling effects (Coriolis/centrifugal terms from $C(q,\dot{q})$) as disturbances to be rejected by feedback rather than explicitly modeled — a simplification that works acceptably for many applications but can degrade at high speeds/accelerations where coupling effects become more significant relative to single-joint dynamics

### Practical Considerations

- **Actuator saturation and anti-windup**: since real actuators have finite torque/velocity limits, integral windup mitigation (clamping or back-calculation) is standard practice in any PID implementation intended for physical hardware, not merely a theoretical concern
- **Gain scheduling**: since a robot's effective joint dynamics (particularly inertia) can vary substantially with configuration (as discussed in dynamics/Jacobian topics), a single fixed set of PID gains tuned at one configuration may perform poorly at another; **gain scheduling** (varying PID gains as a function of configuration or operating condition) is a common practical extension for applications spanning a wide dynamic range
- **Sampling rate considerations**: digital PID implementations require careful handling of numerical integration (for $K_i$) and differentiation (for $K_d$) given a fixed sample rate; excessively low sample rates relative to the desired closed-loop bandwidth can introduce discretization-induced instability or performance degradation independent of gain tuning itself

### Example

For a single robot joint being tuned to track step position commands with a physical torque limit of ±5 N·m:

1. Starting with $K_p = 10$, $K_i=0$, $K_d=0$: the joint responds sluggishly with noticeable steady-state error under a gravitational load
2. Increasing to $K_p = 40$ produces faster response but visible oscillation/overshoot around the setpoint
3. Adding $K_d = 5$ damps the oscillation while retaining fast response
4. Adding a small $K_i = 2$ (with integral clamping active whenever the ±5 N·m torque limit is reached) eliminates the residual steady-state error from gravitational loading without reintroducing oscillation

### Conclusion

PID control remains the practical workhorse of robotic feedback control due to its simplicity, minimal computational cost, and reasonable robustness to unmodeled dynamics, despite more sophisticated model-based alternatives being available. Effective deployment requires attention not just to gain selection (via empirical, heuristic, or model-based tuning methods) but to practical implementation concerns — integral windup, derivative noise sensitivity, and gain scheduling across a robot's operating range — that determine real-world performance as much as the nominal gain values themselves.

### Related Topics

- Computed-torque and feedforward dynamic control
- Gain scheduling and adaptive control
- Frequency-domain control design (Bode/Nyquist methods)
- Anti-windup control architectures
- State-space and modern control formulations (as PID alternatives/complements)
- Impedance and force control for compliant interaction
- Digital control implementation and discretization effects