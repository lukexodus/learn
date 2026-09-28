## Sources of Model Uncertainty


### Overview

Robust control design begins from the recognition that no mathematical model of a physical system exactly matches the real plant. **Model uncertainty** refers to the discrepancy between the nominal model $G(s)$ (or $\dot{x} = f(x,u)$) used for controller design and the true, unknown plant $G_p(s)$. Robust control theory (H-infinity, $\mu$-synthesis, Quantitative Feedback Theory) exists specifically to guarantee stability and performance despite this discrepancy, rather than assuming the nominal model is exact, as classical/optimal control (PID, LQR) implicitly does. Correctly classifying the *source* and *structure* of uncertainty is the prerequisite step for choosing an appropriate uncertainty model and, subsequently, a robust synthesis method.

### Taxonomy of Uncertainty Sources

Model uncertainty in a control context is generally categorized along two orthogonal axes: **origin** (why the mismatch exists) and **mathematical structure** (how it is represented for analysis). This section covers origin; structural representation (additive, multiplicative, parametric) is a related but separate topic.

#### 1. Parametric Uncertainty

Arises when the model's mathematical structure (order, form of equations) is believed correct, but specific physical parameter values are imprecisely known or vary. Common causes:

- **Manufacturing tolerances**: component values (resistors, spring constants, link lengths) vary between physical units within a specified tolerance band.
- **Unknown or estimated physical parameters**: mass, moment of inertia, center of gravity, friction coefficients — especially in robotics, where payload mass is often unknown or variable (e.g., a robot arm gripping objects of different mass), or friction/damping coefficients are estimated via system identification with residual error.
- **Environmental variation**: temperature-dependent parameters (e.g., resistance, viscosity, battery internal resistance), altitude-dependent aerodynamic coefficients, terrain-dependent friction.
- **Aging and wear**: degradation of physical components over operational lifetime (bearing wear, actuator backlash increase, battery capacity fade) causes parameters to drift slowly over time relative to the original identified values.

Parametric uncertainty is typically represented as a parameter $\theta$ known to lie within a bounded interval or set, $\theta \in [\theta_{min}, \theta_{max}]$, or as an interval/box uncertainty on multiple parameters simultaneously.

#### 2. Unmodeled (Unstructured) Dynamics

Arises when the model's mathematical structure itself is a simplification and does not capture certain physical phenomena at all, regardless of parameter tuning. Common causes:

- **Neglected high-frequency dynamics**: actuator and sensor bandwidth limits, structural resonances (flexible-link/flexible-joint effects in lightweight robot arms), unmodeled vibration modes — these are frequently omitted from a design-stage rigid-body model because including them would raise model order substantially.
- **Order reduction / model truncation**: deliberately simplifying a high-order or infinite-dimensional system (e.g., a flexible beam, a distributed thermal system) to a low-order lumped approximation for tractable controller design.
- **Neglected nonlinearities**: linearizing a nonlinear plant about an operating point discards higher-order terms; the discarded nonlinearity (e.g., aerodynamic drag beyond a linear regime, actuator saturation, backlash, static friction/stiction, hysteresis) becomes unmodeled dynamics relative to the linear design model.
- **Time delays**: computational delay, communication latency (especially in networked/teleoperated robotic systems), and sensor processing delay are often approximated or neglected in the nominal model, or approximated by a low-order Padé approximant that itself introduces residual error.
- **Actuator and sensor dynamics**: real actuators (motors, hydraulics) and sensors have their own dynamic response (bandwidth, phase lag) frequently approximated as ideal (instantaneous) or first-order in the design model.

Unmodeled dynamics are typically represented as unstructured uncertainty — a norm-bounded but otherwise arbitrary transfer function $\Delta(s)$ with $\|\Delta\|_\infty \le 1$, entering additively or multiplicatively at the plant input/output, without assuming any particular internal structure.

#### 3. Disturbances and Noise

Distinguished from "uncertainty in the model" proper but frequently grouped with it because both are handled by the same robust-design machinery (weighting functions, $H_\infty$ norm bounds):

- **Exogenous disturbances**: external forces/torques not part of the control action — wind gusts on a drone, uneven terrain forces on a mobile robot, payload disturbances, electrical/EMI noise on control signals.
- **Sensor noise**: measurement noise from encoders, IMUs, force/torque sensors, cameras — typically modeled as bounded or stochastic (though robust $H_\infty$ methods use bounded-energy, deterministic-worst-case noise models rather than the stochastic Gaussian noise models used in Kalman filtering/LQG).
- **Process noise**: unmodeled stochastic forcing internal to the plant dynamics.

#### 4. Linearization Error

When a nonlinear plant $\dot{x} = f(x,u)$ is linearized about an operating point $(x_0, u_0)$ to obtain $\dot{\delta x} = A \delta x + B \delta u$, the linearization is only locally valid. As the true state/input trajectory departs from $(x_0, u_0)$, the mismatch between the true nonlinear dynamics and the linear approximation grows — this is a specific, important case of unmodeled dynamics that is especially relevant in robotics, where operating ranges (joint angles, velocities) are often wide and linearization is performed about a single nominal point (e.g., a hover condition for a drone, an upright equilibrium for a balancing robot).

#### 5. Discretization and Computational Approximation Error

When a continuous-time model is implemented digitally, several additional sources of mismatch between the analysis model and the deployed system arise:

- **Sampling and zero-order hold effects**: a continuous plant model does not capture the phase lag introduced by digital sampling at finite rate, particularly significant when the sample rate is not much faster than the dominant closed-loop bandwidth.
- **Quantization**: finite word length in sensors (ADC resolution) and actuators (DAC resolution, PWM resolution) introduces a nonlinear, uncertainty-like error not present in the continuous model.
- **Numerical integration error**: in simulation-based model validation, the numerical solver's discretization error is itself a (usually small, but nonzero) source of mismatch between the "model as designed" and the "model as simulated/deployed."

#### 6. System Identification Error

When the nominal model itself is obtained empirically (rather than from first principles), the identification process introduces its own uncertainty:

- **Finite data / estimation variance**: parameter estimates from a finite experimental dataset carry statistical uncertainty (confidence intervals), which shrinks with more data but never vanishes.
- **Structural mismatch in identification**: fitting a fixed-order model structure (e.g., a 2nd-order transfer function) to data generated by a higher-order or nonlinear true system introduces bias, distinct from the variance above.
- **Excitation limitations**: identification experiments performed over a limited input frequency range or operating envelope leave the fitted model's behavior outside that range essentially unvalidated.

### Comparative Summary Table

| Source | Origin | Typical Uncertainty Representation | Robotics Example |
| --- | --- | --- | --- |
| Parametric | Known structure, unknown parameter value | Interval/box on $\theta$ | Unknown payload mass |
| Unmodeled dynamics | Simplification of true physics | Unstructured norm-bounded $\Delta(s)$ | Flexible-link resonance |
| Nonlinearity/linearization | Local validity of a linear approximation | Unstructured, often frequency-shaped | Drag beyond linear regime |
| Time delay | Computation/communication latency | Padé approx. + residual, or explicit delay block | Teleoperation latency |
| Disturbance/noise | External forcing, sensor imperfection | Bounded-energy exogenous signal | Wind gust, encoder noise |
| Discretization | Digital implementation | Neglected in continuous design, validated after | PWM quantization |
| System ID error | Empirical model fitting | Confidence bounds from identification | Estimated friction coefficient |

### Why Source Classification Matters for Design

The choice of robust control synthesis technique depends directly on how the uncertainty is structured:

- **Purely parametric uncertainty** with known bounds is well-suited to $\mu$-synthesis (structured singular value analysis) or Quantitative Feedback Theory (QFT), which exploit the known structure to avoid the conservatism of treating parametric uncertainty as unstructured.
- **Unmodeled/unstructured dynamics** are naturally handled by $H_\infty$ loop-shaping and small-gain-theorem-based analysis, which make no structural assumption about $\Delta(s)$ beyond a norm bound.
- **Mixed uncertainty** (both parametric and unstructured, common in practice — e.g., known mass range *and* unmodeled flexible dynamics) requires **mixed-$\mu$ analysis**, combining real parametric blocks and complex unstructured blocks in the same uncertainty structure.

Misclassifying a parametric uncertainty as unstructured (treating a known-bounded real parameter as an arbitrary complex perturbation) is a common source of excessive design conservatism — the resulting controller sacrifices more performance than necessary because it must guard against a much larger set of possible "plants" than physically exist. [Inference] Conversely, treating genuinely unstructured, high-order unmodeled dynamics as if it were low-order and parametric can produce a design that appears robust in analysis but fails against real unmodeled resonances not captured by the assumed structure — this is a standard cautionary point in robust control practice, though the specific margin of failure is problem-dependent.

### Diagram: Uncertainty Sources Feeding Into the Design Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" font-family="sans-serif">
<text x="380" y="26" font-size="17" font-weight="bold" text-anchor="middle">Sources of Model Uncertainty (svg_diagram)</text>
<rect x="20" y="55" width="150" height="60" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="95" y="80" font-size="12" text-anchor="middle" font-weight="bold">Parametric</text>
<text x="95" y="98" font-size="10" text-anchor="middle">mass, friction, tolerances</text>
<rect x="185" y="55" width="150" height="60" rx="8" fill="#fef3e6" stroke="#e8730c" stroke-width="1.5" />
<text x="260" y="80" font-size="12" text-anchor="middle" font-weight="bold">Unmodeled Dynamics</text>
<text x="260" y="98" font-size="10" text-anchor="middle">flexible modes, HF actuator dyn.</text>
<rect x="350" y="55" width="150" height="60" rx="8" fill="#eafaf0" stroke="#2f9e44" stroke-width="1.5" />
<text x="425" y="80" font-size="12" text-anchor="middle" font-weight="bold">Linearization Error</text>
<text x="425" y="98" font-size="10" text-anchor="middle">local validity of A, B matrices</text>
<rect x="515" y="55" width="115" height="60" rx="8" fill="#fff5f5" stroke="#c92a2a" stroke-width="1.5" />
<text x="572" y="80" font-size="12" text-anchor="middle" font-weight="bold">Time Delay</text>
<text x="572" y="98" font-size="10" text-anchor="middle">latency, comms</text>
<rect x="645" y="55" width="105" height="60" rx="8" fill="#f3f0fc" stroke="#7048e8" stroke-width="1.5" />
<text x="697" y="80" font-size="12" text-anchor="middle" font-weight="bold">Disturbance/Noise</text>
<text x="697" y="98" font-size="10" text-anchor="middle">wind, sensor noise</text>
<line x1="95" y1="115" x2="330" y2="200" stroke="#333" stroke-width="1.3" marker-end="url(#arrow3)" />
<line x1="260" y1="115" x2="340" y2="200" stroke="#333" stroke-width="1.3" marker-end="url(#arrow3)" />
<line x1="425" y1="115" x2="380" y2="200" stroke="#333" stroke-width="1.3" marker-end="url(#arrow3)" />
<line x1="572" y1="115" x2="420" y2="200" stroke="#333" stroke-width="1.3" marker-end="url(#arrow3)" />
<line x1="697" y1="115" x2="460" y2="200" stroke="#333" stroke-width="1.3" marker-end="url(#arrow3)" />
<rect x="240" y="205" width="280" height="60" rx="8" fill="#fef9e7" stroke="#b8860b" stroke-width="1.5" />
<text x="380" y="228" font-size="12" text-anchor="middle" font-weight="bold">Nominal Model + Uncertainty Set</text>
<text x="380" y="246" font-size="10" text-anchor="middle">G_p = G_nominal combined with Delta(s), |Delta| less than or equal 1</text>
<line x1="380" y1="265" x2="380" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<rect x="220" y="305" width="320" height="55" rx="8" fill="#e6fcf5" stroke="#0ca678" stroke-width="1.5" />
<text x="380" y="328" font-size="12" text-anchor="middle" font-weight="bold">Robust Synthesis</text>
<text x="380" y="346" font-size="10" text-anchor="middle">H-infinity / mu-synthesis / QFT, selected by uncertainty structure</text>
</svg>

### Application to Robotics and Automation

- **Manipulator control**: payload mass and inertia uncertainty (parametric) is one of the most common motivating examples for robust/adaptive manipulator control, since the same arm must handle a range of unknown payloads without model re-identification.
- **Flexible-joint and lightweight arm control**: unmodeled structural resonance is a first-order concern in lightweight collaborative robots and space manipulators, where mass minimization increases structural flexibility relative to traditional rigid industrial arms.
- **Aerial robotics (drones)**: aerodynamic disturbance (wind), battery-voltage-dependent actuator gain drift, and unmodeled rotor dynamics jointly motivate $H_\infty$ or $\mu$-synthesis attitude controllers over naive PID in demanding conditions.
- **Networked/teleoperated robotics**: communication time delay is a dominant, often variable (jitter) source of uncertainty, motivating delay-robust control architectures (e.g., wave-variable/scattering-based teleoperation, Smith predictor variants).
- **Legged robots**: terrain-dependent contact friction and ground stiffness are parametric uncertainties with wide, often poorly characterized bounds, motivating robust or adaptive foot-placement and force control strategies.

### Key Points

- Model uncertainty sources are broadly classified as parametric (known structure, uncertain values), unmodeled/unstructured dynamics (missing or simplified physics), and exogenous disturbances/noise.
- Linearization error, time delay, discretization effects, and system identification error are important specific sub-cases that frequently arise in practical robotic systems.
- Correct classification of uncertainty source and structure directly determines the appropriate robust synthesis method ($H_\infty$, $\mu$-synthesis, QFT) and avoids unnecessary design conservatism.
- Mixed real-parametric and complex-unstructured uncertainty, common in real robotic systems, requires mixed-$\mu$ analysis rather than a single uncertainty-type framework.

**Related Topics**

- Structured vs. Unstructured Uncertainty Representations (Additive, Multiplicative, Coprime Factor)
- Small-Gain Theorem
- $H_\infty$ Control and Loop Shaping
- Structured Singular Value ($\mu$) Analysis and $\mu$-Synthesis
- Quantitative Feedback Theory (QFT)
- Robust Stability and Robust Performance Conditions
- System Identification for Control