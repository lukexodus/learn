## Disturbance Rejection for Aerial Systems (Wind Gusts)


### Overview

Wind gusts represent a primary environmental disturbance for both multirotor and fixed-wing aerial vehicles, injecting time-varying forces and moments that standard trajectory-tracking cascades must reject to maintain accurate position and attitude control. Effective gust rejection spans several complementary techniques — from simply relying on feedback loop gain, to explicit disturbance estimation and feedforward compensation, to disturbance-observer-based and robust control formulations — each trading off complexity against the level of disturbance magnitude and frequency content they can effectively handle.

### Key Points

- **Wind acts at multiple points in the dynamics**: A gust produces both a direct aerodynamic force (drag-like, roughly proportional to relative airspeed) and, for asymmetric vehicles or partial gust exposure, a disturbance torque — meaning rejection must be addressed at both the translational and rotational levels of the control cascade.
- **Feedback alone has fundamental limits**: Pure feedback disturbance rejection is bounded by loop bandwidth — gusts with frequency content near or above the control loop's bandwidth cannot be fully rejected by feedback correction alone, motivating feedforward and estimation-based approaches for higher-frequency or higher-magnitude disturbances.
- **Estimation-based rejection separates "sensing" from "correcting"**: Rather than relying solely on the tracking error signal (which conflates disturbance effects with genuine trajectory-following lag), disturbance-observer approaches explicitly estimate the disturbance itself, enabling more targeted and often faster-responding compensation.

### Wind Gust Modeling

**Deterministic gust models**: Simple analytical models such as the "1-cosine" discrete gust profile represent a gust as a smooth pulse of specified peak magnitude and duration, commonly used in certification and worst-case analysis:

$$V_{gust}(t) = \frac{V_m}{2}\left[1 - \cos\left(\frac{2\pi t}{T_g}\right)\right], \quad 0 \le t \le T_g$$

where $V_m$ is peak gust velocity and $T_g$ is gust duration.

**Stochastic turbulence models**: For continuous atmospheric turbulence (as opposed to discrete gust events), models such as the **Dryden turbulence model** represent wind velocity components as the output of a shaping filter driven by white noise, with power spectral density characteristics matched to empirically observed atmospheric turbulence statistics.

**Key characteristics:**

- **[Inference]** Deterministic gust models are typically used for worst-case, bounded-disturbance robustness analysis and controller design validation, while stochastic models are more often used for simulation-based statistical performance evaluation (e.g., Monte Carlo assessment of tracking error distributions under realistic turbulence).
- Small UAVs (especially multirotors) generally have a much lower disturbance-rejection margin relative to typical wind/gust magnitudes than larger manned aircraft, since gust force scales with vehicle frontal area while inertia and available control authority scale differently with vehicle size — making gust rejection a proportionally larger design concern for small aerial vehicles.

### Feedback-Based Rejection (Baseline)

The simplest disturbance rejection mechanism is inherent to any well-designed feedback loop: a disturbance force $\mathbf{F}_{dist}$ acting on the vehicle produces a position/velocity deviation, which the existing position/velocity feedback loops (as in the standard cascade) correct via increased control effort.

**Key characteristics:**

- Rejection effectiveness is fundamentally bounded by loop bandwidth: disturbances with frequency content well below the control loop's bandwidth are substantially attenuated, while disturbances near or above that bandwidth pass through largely uncorrected — a standard result from feedback control sensitivity function analysis (the closed-loop sensitivity transfer function from disturbance to output is small at low frequency and approaches unity at high frequency).
- Simply increasing feedback gain to improve rejection has practical limits: excessive gain amplifies sensor noise, risks actuator saturation, and can destabilize the loop, particularly given the finite bandwidth separation required in cascaded architectures — gain increases in an outer loop cannot be pushed arbitrarily high without violating the bandwidth-separation assumption from the inner loop.

### Disturbance Observer-Based Control

A disturbance observer (DOB) estimates the equivalent disturbance force/torque acting on the system by comparing the actual measured dynamic response to the response predicted by a nominal (disturbance-free) model, then feeds this estimate forward to cancel the disturbance's effect before it substantially affects tracking error.

**Basic structure**: Given the nominal dynamics $\dot{\mathbf{x}} = f(\mathbf{x}, u)$ and actual measured state evolution, the observer estimates:

$$\hat{d} = \text{(measured acceleration or momentum change)} - \text{(nominal model prediction given commanded input)}$$

This estimate $\hat{d}$ is then subtracted from (or compensated for in) the nominal control law:

$$u = u_{nominal} - \hat{d}$$

**Key characteristics:**

- DOB-based rejection is not fundamentally bandwidth-limited by the outer tracking loop in the same way pure feedback is — the observer can be designed with its own (typically fast) bandwidth, providing an additional, largely independent channel of disturbance attenuation layered on top of standard feedback.
- For multirotors specifically, a common practical implementation estimates the disturbance as an equivalent constant or slowly-varying additional force/torque appended to the standard dynamic model, often using a simple first-order or Kalman-filter-based estimator on the residual between predicted and measured acceleration.
- **[Inference]** DOB effectiveness depends on accurate nominal model knowledge; significant unmodeled dynamics (beyond the disturbance itself) can be misattributed to the disturbance estimate, potentially degrading rather than improving performance — model fidelity is a practical prerequisite for DOB-based approaches to deliver their expected benefit.

### Wind Estimation and Feedforward Compensation

Rather than treating wind purely as an unknown disturbance to be rejected reactively, some architectures explicitly estimate the wind velocity vector (e.g., by comparing commanded/expected acceleration against actual IMU-measured acceleration, or via dedicated airspeed sensors on fixed-wing platforms) and feed this estimate forward into the control law.

**Key characteristics:**

- For fixed-wing aircraft, wind estimation is particularly important because airspeed (not groundspeed) determines aerodynamic control authority and stall margin; a strong headwind or tailwind component significantly affects the relationship between commanded ground-track and required airspeed/attitude, making explicit wind estimation a standard element of fixed-wing autopilot design, closely tied to the airspeed management discussed in fixed-wing control architectures.
- For multirotors, wind feedforward compensation typically appears as an additional term in the velocity or position loop's force computation, anticipating the drag-like force expected from the estimated relative wind velocity, rather than waiting for tracking error to accumulate before correcting.
- **[Inference]** The achievable benefit of wind feedforward over pure reactive feedback scales with how accurately and quickly wind can be estimated — a slowly-varying, low-frequency wind estimate provides meaningfully better rejection than pure feedback, whereas rapidly fluctuating turbulence may be difficult to estimate accurately enough for feedforward to outperform a well-tuned feedback-plus-DOB combination.

### Robust and $H_\infty$ Control Formulations

For applications requiring formal guarantees on worst-case disturbance rejection performance (rather than empirically tuned feedback/feedforward combinations), robust control techniques — particularly $H_\infty$ control — explicitly formulate the control design problem as minimizing the worst-case gain from disturbance input to a specified performance output, subject to bounded model uncertainty.

**Key characteristics:**

- **[Inference]** $H_\infty$ and related robust control formulations are more common in research and high-assurance aerial vehicle applications (where formal robustness guarantees against bounded model uncertainty and disturbance are a design requirement) than in typical consumer/commercial UAV autopilots, which more commonly rely on the empirically-tuned feedback/feedforward/DOB combination described above, given the added design and validation complexity of the robust control approach.
- These techniques explicitly trade nominal (disturbance-free) performance for guaranteed worst-case robustness — a design choice that, unlike simpler heuristic tuning, makes the performance/robustness trade-off an explicit, quantifiable parameter of the design problem itself.

### Comparative Summary

| Technique | Mechanism | Bandwidth Limitation | Model Dependency | Typical Use |
| --- | --- | --- | --- | --- |
| Pure feedback | Corrects after error accumulates | Bounded by loop bandwidth | Low | Baseline, always present |
| Disturbance observer (DOB) | Estimates and cancels disturbance directly | Can exceed outer-loop bandwidth (own observer dynamics) | Moderate — needs nominal model | Multirotor position control under moderate gusts |
| Wind estimation + feedforward | Anticipates disturbance effect before it manifests as error | Limited by estimation update rate/accuracy | Moderate-high | Fixed-wing autopilots, precision multirotor hovering |
| Robust / $H_\infty$ control | Formal worst-case optimization under bounded uncertainty | Explicit design parameter | High — requires uncertainty bounds | Research, high-assurance/safety-critical platforms |

### Worked Example: Feedback Bandwidth Limitation

Consider a multirotor velocity control loop with closed-loop bandwidth $\omega_c = 5\,\text{rad/s}$ (roughly $0.8\,\text{Hz}$), subject to a wind gust with dominant frequency content at $\omega_g = 20\,\text{rad/s}$ (a relatively sharp, short-duration gust). Since $\omega_g \gg \omega_c$, the sensitivity function magnitude at this frequency is close to unity — the feedback loop provides little attenuation of this gust's effect on velocity tracking. This illustrates concretely why a fast, sharp gust is poorly rejected by feedback alone regardless of feedback gain tuning within reasonable bounds, motivating the addition of a faster-responding disturbance observer or feedforward mechanism specifically to address disturbance content above the achievable feedback loop bandwidth.

### Diagram: Disturbance Observer Architecture

```mermaid
flowchart TD
    A[Commanded input u_nominal] --> B[Actual vehicle dynamics]
    A --> C[Nominal model prediction]
    B --> D[Measured state/acceleration]
    C --> E[Predicted state/acceleration]
    D --> F[Disturbance observer: compare measured vs predicted]
    E --> F
    F --> G["Estimated disturbance d_hat"]
    G --> H[Feedforward compensation: u = u_nominal - d_hat]
    H --> B
    I[Standard feedback loop: position/velocity error] --> A
```

### Diagram: Layered Gust Rejection Strategy (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 360">
<text x="310" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Layered Gust Rejection Strategy (svg_diagram)</text>
<rect x="40" y="60" width="150" height="70" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="115" y="90" font-size="11" text-anchor="middle" fill="#1a1a1a">Pure Feedback</text>
<text x="115" y="108" font-size="10" text-anchor="middle" fill="#1a1a1a">Low-frequency gusts</text>
<rect x="230" y="60" width="150" height="70" rx="6" fill="#fef3e0" stroke="#c08a3b" stroke-width="1.5" />
<text x="305" y="90" font-size="11" text-anchor="middle" fill="#1a1a1a">Disturbance Observer</text>
<text x="305" y="108" font-size="10" text-anchor="middle" fill="#1a1a1a">Faster, moderate gusts</text>
<rect x="420" y="60" width="150" height="70" rx="6" fill="#fce8e6" stroke="#c0453b" stroke-width="1.5" />
<text x="495" y="90" font-size="11" text-anchor="middle" fill="#1a1a1a">Wind Feedforward</text>
<text x="495" y="108" font-size="10" text-anchor="middle" fill="#1a1a1a">Anticipated/estimated wind</text>
<line x1="115" y1="180" x2="115" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="305" y1="180" x2="305" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="495" y1="180" x2="495" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="115" y1="180" x2="495" y2="180" stroke="#333" stroke-width="1.5" />
<rect x="200" y="200" width="220" height="40" rx="6" fill="#e6f4ea" stroke="#3b8a4a" stroke-width="1.5" />
<text x="310" y="225" font-size="11" text-anchor="middle" fill="#1a1a1a">Combined layered rejection</text>

<text x="60" y="290" font-size="12" fill="`#1a1a1a`">Layers complement rather than replace each other --</text>

<text x="60" y="308" font-size="12" fill="`#1a1a1a`">each addresses a different disturbance frequency/type.</text>

</svg>

### Common Pitfalls

- **Attempting to reject high-frequency gusts by increasing feedback gain alone**: Feedback rejection is fundamentally bandwidth-limited; pushing gain higher to chase fast disturbances risks noise amplification and instability well before achieving meaningful rejection of disturbance content above the loop's achievable bandwidth.
- **Conflating tracking-error-based correction with true disturbance estimation**: Standard feedback reacts to the *symptom* (tracking error, which mixes disturbance effects with genuine trajectory-following lag); disturbance-observer approaches explicitly separate these, which is why DOB methods can provide faster, more targeted rejection than tuning feedback gains alone.
- **Assuming feedforward wind compensation eliminates the need for feedback**: Wind estimates are inherently imperfect and lag real conditions somewhat; feedforward reduces the feedback loop's burden but does not eliminate the need for feedback to correct residual/estimation-error effects.
- **Ignoring nominal model fidelity requirements for disturbance observers**: A DOB's disturbance estimate quality is only as good as the nominal model it compares against; significant unmodeled dynamics unrelated to wind (e.g., unmodeled aerodynamic drag, motor dynamics) can corrupt the disturbance estimate and degrade rather than improve closed-loop performance.

**Next Steps**

- Dryden and von Kármán turbulence models in detail
- $H_\infty$ and robust control formulations for aerial vehicles
- Wind estimation techniques (accelerometer-based, airspeed-sensor-based)
- Position control cascade integration points for disturbance compensation
- Adaptive control approaches for time-varying disturbance magnitude
- Sensor fusion for accurate acceleration/disturbance estimation (IMU, GPS, airspeed)