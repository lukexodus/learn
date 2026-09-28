## Effect of Each PID Term on Transient Response

### Overview

While each PID term (proportional, integral, derivative) is often introduced individually by its steady-state or frequency-domain role, their combined effect on the **transient response** — rise time, overshoot, settling time, and steady-state error — is what practically governs controller tuning decisions. This reference consolidates the qualitative and quantitative impact of each term on standard step-response metrics, building on the individual term analyses in this chapter.

### Standard Transient Response Metrics

**Key Points**

- **Rise time ($t_r$)**: time for the output to go from 10% to 90% (or 0% to 100%, convention-dependent) of its final value.
- **Overshoot ($M_p$)**: the peak amount by which the response exceeds the final steady-state value, usually expressed as a percentage.
- **Settling time ($t_s$)**: time for the response to remain within a specified tolerance band (commonly $\pm2\%$ or $\pm5\%$) of final value.
- **Steady-state error ($e_{ss}$)**: the residual error remaining as $t\to\infty$.

### Summary Table: Qualitative Effect of Increasing Each Gain

| Gain increased | Rise Time | Overshoot | Settling Time | Steady-State Error |
| --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change / increases | Decreases (not eliminated for Type 0) |
| $K_i$ | Decreases | Increases | Increases | Eliminated (for step inputs) |
| $K_d$ | Minor change | Decreases | Decreases | No direct effect |

[Inference] This table reflects the classical, widely taught qualitative tendencies for a well-behaved second-order-dominant system; actual behavior for specific plants can deviate, particularly for higher-order or non-minimum-phase systems, and gain interactions are not strictly independent or monotonic across the full parameter space.

### Proportional Term: Effect on Transient Response

Refer to Proportional Control and Its Limitations for the full derivation. In transient-response terms:

**Key Points**

- Increasing $K_p$ raises the closed-loop bandwidth, directly shortening rise time.
- For a second-order-dominant approximation, increasing $K_p$ raises the effective natural frequency $\omega_n=\sqrt{(k+K_p)/m}$ while the damping ratio $\zeta=\frac{b}{2\sqrt{m(k+K_p)}}$ **decreases** as $K_p$ grows (since $b$ is unchanged) — this is the direct mechanism behind increasing overshoot at higher $K_p$.
- Settling time behavior is non-monotonic in general: initially, higher $K_p$ can reduce settling time (faster decay envelope from higher $\omega_n$), but beyond a certain point the reduced damping ratio causes longer oscillatory ringing, increasing settling time despite the faster nominal decay rate.

### Integral Term: Effect on Transient Response

Refer to Integral Control and Elimination of Steady-State Error for the full derivation. In transient-response terms:

**Key Points**

- The dominant transient effect of adding/increasing $K_i$ is a **trade of steady-state accuracy for transient degradation**: $e_{ss}\to0$ is achieved, but the extra pole at the origin combined with the added phase lag near crossover typically increases overshoot and lengthens settling time relative to a P-only or PD design with the same $K_p$.
- Because integral action has "memory," it produces a characteristic slow oscillatory decay ("integrator hunting") when $K_i$ is too large relative to $K_p$/$K_d$ — even if the initial rise appears well-behaved, a lightly-damped low-frequency mode can persist, dominating settling time.
- Rise time is often slightly reduced by adding integral action (since the accumulated error briefly adds extra control effort during the initial transient), but this is a secondary effect compared to $K_p$'s influence on rise time.

### Derivative Term: Effect on Transient Response

Refer to Derivative Control and Damping Improvement for the full derivation. In transient-response terms:

**Key Points**

- Increasing $K_d$ directly increases the effective damping coefficient ($b+K_d$ in the mass-spring-damper analogy), which is the direct mechanism for **overshoot reduction**.
- Because derivative action anticipates the error trend, it allows $K_p$ to be raised (for faster rise time) while $K_d$ compensates by restoring adequate damping — this is the practical justification for why PD/PID controllers can achieve both faster response *and* acceptable overshoot, an outcome unreachable by tuning $K_p$ alone.
- Excessive $K_d$ can overdamp the response (increasing rise time again, since a critically or over-damped second-order system rises more slowly than an underdamped one) and, in practice, amplifies noise-driven actuator chatter well before overdamping becomes the dominant concern (see derivative filtering, previously discussed).

### Worked Example: Comparative Step Responses

Using the second-order plant $G(s)=\frac{1}{ms^2+bs+k}$ with representative values $m=1$, $b=0.5$, $k=1$ (lightly damped, $\zeta\approx0.25$ open-loop):

**Example**

1. **P only, $K_p=9$**: closed-loop $\omega_n=\sqrt{10}\approx3.16$, $\zeta=\frac{0.5}{2\sqrt{10}}\approx0.079$ — very lightly damped, large overshoot ($M_p\gg 20\%$), oscillatory settling.
2. **PD, $K_p=9$, $K_d=2$**: effective damping becomes $b+K_d=2.5$, giving $\zeta=\frac{2.5}{2\sqrt{10}}\approx0.40$ — moderate overshoot (~25%), faster settling than P-only despite identical rise-time-governing $\omega_n$.
3. **PID, $K_p=9$, $K_i=3$, $K_d=2$**: steady-state error to a step and to a constant disturbance both go to zero (unlike cases 1–2), but the added integrator pole introduces a slower decaying mode; settling time is typically longer than the PD case above unless $K_i$ is kept conservatively small relative to $K_p$, $K_d$.

**Output**: This progression illustrates the classic PID tuning narrative — P alone is fast but oscillatory and offset-prone; adding D tames the oscillation; adding I removes the offset but reintroduces a slow transient mode that must be managed by keeping $K_i$ proportionately modest.

```mermaid
flowchart TD
    A["Step reference applied"] --> B["P-only response"]
    B --> C["Fast rise, high overshoot, oscillatory, nonzero steady-state error"]
    A --> D["Add derivative: PD response"]
    D --> E["Similar rise time, reduced overshoot, faster settling, still nonzero offset"]
    A --> F["Add integral: PID response"]
    F --> G["Zero steady-state error, but reintroduces slow oscillatory settling mode if Ki too large"]
    C --> H["Tuning goal: balance Kp, Ki, Kd for acceptable rise/overshoot/settling/offset tradeoff"]
    E --> H
    G --> H
```

### Interaction Effects (Non-Independence of Gains)

**Key Points**

- The three gains do not act in isolation: e.g., raising $K_p$ shifts the crossover frequency, which changes how effective a *fixed* derivative filter cutoff is at providing phase lead exactly where needed — a $K_d$ value well-tuned for one $K_p$ may be insufficiently or excessively damping after $K_p$ is changed.
- Similarly, the acceptable range of $K_i$ before onset of oscillatory hunting depends on how much damping margin $K_d$ has already provided — this is why practical PID tuning is typically **iterative** (adjust one gain, re-evaluate, adjust another) rather than a single closed-form independent calculation, except when using explicit pole-placement or optimization-based tuning methods.
- This interaction is the underlying reason systematic tuning procedures (Ziegler-Nichols, relay feedback, model-based pole placement) exist — manual "guess and check" tuning of interacting gains is time-consuming and often suboptimal for anything beyond simple plants.

### Practical Considerations for Robotics

**Key Points**

- In robotic joint control, the **rise time vs. overshoot** tradeoff is often constrained by mechanical limits: excessive overshoot in position control can cause physical overtravel, collision risk, or excitation of structural resonances not captured in a simplified rigid-body second-order model.
- **Settling time** is frequently the metric of most direct practical concern in pick-and-place or repetitive-motion robotics, since cycle time is often dominated by how long the system must wait for oscillation to decay within tolerance before proceeding to the next motion segment.
- Behavior of these transient tradeoffs can shift substantially once actuator saturation, backlash, or structural flexibility are present, since the idealized rigid second-order model no longer captures the full dynamics (behavior may vary depending on how closely the physical system matches the rigid-body assumption).

**Conclusion**: Each PID term shapes transient response through a distinct physical mechanism — $K_p$ sets bandwidth/stiffness, $K_i$ trades steady-state accuracy for a slower transient mode, and $K_d$ restores damping lost to higher $K_p$ or added by $K_i$'s phase lag. Effective tuning requires treating these as interacting, not independent, parameters, which is precisely why systematic PID tuning methodologies were developed rather than relying on isolated single-gain intuition.

**Next Steps**

- PID Tuning Methods: Ziegler-Nichols, Cohen-Coon, and Relay Feedback
- Pole Placement and Model-Based PID Gain Selection
- Second-Order System Response Characteristics (formal $\zeta$, $\omega_n$ derivations)
- Setpoint Weighting and Two-Degree-of-Freedom PID Structures
- Frequency-Domain Loop Shaping with PID as a Lag-Lead Compensator