## Steady-State Error Analysis

### Purpose and Context

Steady-state error analysis addresses the final piece of transient-response characterization not yet covered: the persistent, long-term discrepancy between a system's output and its reference input as $t\to\infty$, after all transient dynamics (governed by $\zeta$, $\omega_n$, $\tau$) have decayed. Where the previous topic's four metrics (rise time, peak time, overshoot, settling time) fully describe *how* a system gets to its final value, steady-state error describes *whether that final value is correct* — a distinct and equally essential design requirement, and one directly resolved by system type and error constants rather than pole location.

### Definition and the Final Value Theorem

For a unity-feedback closed-loop system with open-loop transfer function $G(s)$, reference input $R(s)$, and error signal $E(s) = R(s) - C(s)$:

$$e_{ss} = \lim_{t\to\infty} e(t) = \lim_{s\to0} sE(s) \quad \text{(Final Value Theorem, valid only if all closed-loop poles have negative real parts)}$$

For unity negative feedback, $E(s) = \dfrac{R(s)}{1+G(s)}$, so:

$$e_{ss} = \lim_{s\to0} \frac{sR(s)}{1+G(s)}$$

**[Inference]** The Final Value Theorem's validity condition (closed-loop stability) is frequently glossed over in introductory application but is essential — applying the theorem to an unstable closed-loop system produces a numerically finite but physically meaningless result, since $e(t)$ does not actually converge in that case.

### System Type Classification

The **system type** is defined as the number of pure integrators ($1/s$ factors) in the open-loop transfer function $G(s)$:

$$G(s) = \frac{K\prod_i(s+z_i)}{s^N\prod_j(s+p_j)}$$

where $N$ is the **system type**. This single integer classification, combined with the input signal type, entirely determines whether steady-state error is zero, a finite nonzero constant, or infinite — the central organizing result of this topic.

### Standard Test Inputs and Error Constants

Three canonical test inputs are used to characterize steady-state error, each with an associated **error constant**:

**Step input** $r(t) = u(t)$, $R(s) = 1/s$ — **Position error constant**:

$$K_p = \lim_{s\to0} G(s), \qquad e_{ss} = \frac{1}{1+K_p}$$

**Ramp input** $r(t) = t\cdot u(t)$, $R(s) = 1/s^2$ — **Velocity error constant**:

$$K_v = \lim_{s\to0} sG(s), \qquad e_{ss} = \frac{1}{K_v}$$

**Parabolic input** $r(t) = \frac{1}{2}t^2u(t)$, $R(s) = 1/s^3$ — **Acceleration error constant**:

$$K_a = \lim_{s\to0} s^2G(s), \qquad e_{ss} = \frac{1}{K_a}$$

### The Master Table: System Type vs. Input Type

This table is the single most important reference result in steady-state error analysis, derived by evaluating each error constant for each system type $N$:

| System Type $N$ | Step input $e_{ss}$ | Ramp input $e_{ss}$ | Parabolic input $e_{ss}$ |
| --- | --- | --- | --- |
| $N=0$ | $\dfrac{1}{1+K_p}$ (finite, nonzero) | $\infty$ | $\infty$ |
| $N=1$ | $0$ | $\dfrac{1}{K_v}$ (finite, nonzero) | $\infty$ |
| $N=2$ | $0$ | $0$ | $\dfrac{1}{K_a}$ (finite, nonzero) |

The pattern: a system of type $N$ tracks inputs of "order" up to $N$ with zero steady-state error, tracks the next-higher-order input with finite nonzero error, and cannot track (diverges on) any higher-order input at all.

### Diagram: System Type Determination Flow

```mermaid
flowchart TD
    A[Open-loop transfer function G of s] --> B[Count pure integrator poles at s=0]
    B --> C{How many integrators, N?}
    C -- N=0 --> D[Type 0: finite error on step, infinite on ramp/parabolic]
    C -- N=1 --> E[Type 1: zero error on step, finite on ramp, infinite on parabolic]
    C -- N=2 --> F[Type 2: zero error on step/ramp, finite on parabolic]
    D --> G[Compute Kp = limit of G as s to 0]
    E --> H[Compute Kv = limit of s*G as s to 0]
    F --> I[Compute Ka = limit of s^2*G as s to 0]
```

### Worked Example: Type 0 System (Step Input)

Consider the mass-spring-damper position-control loop with open-loop transfer function $G(s) = \dfrac{1}{ms^2+bs+k}$ under unity feedback, with a step reference position command.

This $G(s)$ has **no** pole at $s=0$ (the denominator is $ms^2+bs+k$, all terms nonzero at $s=0$ since $k\neq0$) — this is a **Type 0** system.

$$K_p = \lim_{s\to0}\frac{1}{ms^2+bs+k} = \frac{1}{k}$$



$$e_{ss} = \frac{1}{1+1/k} = \frac{k}{k+1}$$

This nonzero steady-state error directly explains a well-known practical fact: **a pure spring-restrained mechanical position system under simple proportional (unity-gain) feedback control will never exactly reach a commanded step position** — it settles to a position offset by a finite error proportional to $1/(k+1)$. This is precisely the motivation for adding integral control (raising the effective system type) in PID design, discussed further below.

### Worked Example: Type 1 System (DC Motor Position, Step and Ramp)

Recall the DC motor position transfer function (previously derived): $G(s) = \dfrac{K_m}{s(\tau_ms+1)}$ — this has exactly **one** pole at $s=0$ (the free integrator inherent to converting angular velocity to angular position), making it a **Type 1** system.

**Step input** (commanded step in position):

$$K_p = \lim_{s\to0}\frac{K_m}{s(\tau_ms+1)} = \infty \implies e_{ss} = \frac{1}{1+\infty} = 0$$

The motor position loop tracks a step position command with **zero** steady-state error — a direct consequence of the integrator inherent in the $\theta = \int\omega\,dt$ relationship, requiring no additional integral control action for step tracking.

**Ramp input** (commanded constant-velocity position ramp):

$$K_v = \lim_{s\to0}\frac{sK_m}{s(\tau_ms+1)} = K_m$$



$$e_{ss} = \frac{1}{K_m}$$

The same motor position loop exhibits **finite, nonzero** steady-state error when tracking a constant-velocity ramp (i.e., a constant-speed rotation command) — the system lags the commanded trajectory by a fixed offset proportional to $1/K_m$, a standard and expected result for velocity-tracking servo loops using only proportional position feedback.

### Effect of Adding Integral Control (Connecting to PID)

Adding an integrator to the controller (the "I" in PID) increases the effective system type by one, since the controller's own $1/s$ term combines multiplicatively with the plant's existing integrators in the open-loop transfer function $G_c(s)G_p(s)$:

$$G_c(s) = K_p + \frac{K_i}{s} = \frac{K_ps+K_i}{s}$$

Applying this to the **Type 0** mass-spring-damper position example above, the open-loop transfer function becomes:

$$G_{OL}(s) = \frac{K_ps+K_i}{s}\cdot\frac{1}{ms^2+bs+k}$$

This now has **one** pole at $s=0$ (contributed by the controller) — the closed loop is now effectively **Type 1**, and by the master table result, **step-input steady-state error is driven to exactly zero**. This is the fundamental mathematical justification for including integral action in PID control: it directly eliminates steady-state error for step commands by raising the effective system type, at the cost of potential stability/overshoot trade-offs addressed elsewhere in classical PID tuning theory.

### Steady-State Error for Non-Unity Feedback

For systems with a feedback element $H(s) \neq 1$ (e.g., a sensor with non-unity gain or dynamics), the error signal is more carefully defined relative to the actual reference-tracking error rather than the raw loop error $R(s)-C(s)$:

$$E(s) = \frac{R(s)}{1+G(s)H(s)}$$

**[Unverified]** Precise handling of non-unity feedback steady-state error, especially when $H(s)$ itself has dynamics (not just a constant gain), requires careful definition of what "error" means physically (true reference-tracking error vs. raw summing-junction error) and is typically treated as a refinement addressed after mastering the unity-feedback case.

### Disturbance-Induced Steady-State Error

Steady-state error also arises from constant disturbances $D(s)$ entering the loop (e.g., a constant gravitational torque on a robot joint, or a constant load torque on a motor). For a disturbance entering after the plant's integrator(s), the achievable disturbance rejection also depends on system type at the point of disturbance injection — **[Inference]** this is a standard extension of the same final-value-theorem methodology, applied to the disturbance-to-error transfer function rather than the reference-to-error transfer function, and is a primary practical motivation for integral control in robotic joint controllers subject to constant gravitational loading.

### Common Pitfalls

- **Applying the Final Value Theorem to an unstable closed-loop system**: produces a mathematically computable but physically meaningless result; closed-loop stability must always be verified first (e.g., via Routh-Hurwitz).
- **Confusing open-loop system type with closed-loop pole count**: system type is defined strictly from the **open-loop** transfer function $G(s)$, not the closed-loop transfer function.
- **Forgetting that error constants ($K_p$, $K_v$, $K_a$) are evaluated on the open-loop transfer function**, not the closed-loop one — a very common setup error.
- **Assuming zero steady-state error implies good transient performance**: system type and error constants say nothing about $\zeta$, $\omega_n$, overshoot, or settling time — a system can have zero steady-state error and still exhibit poor (e.g., highly oscillatory or slow) transient response; these are independent design axes.

**Related Topics**

- PID controller structure and the role of integral action
- Second-order system response and transient performance metrics (independent design axis from steady-state error)
- Root locus design (effect of added poles/integrators on closed-loop stability)
- Routh-Hurwitz stability criterion (prerequisite validity check for Final Value Theorem)
- Disturbance rejection in feedback control
- Electromechanical systems (DC motors) — source of the Type 1 worked example