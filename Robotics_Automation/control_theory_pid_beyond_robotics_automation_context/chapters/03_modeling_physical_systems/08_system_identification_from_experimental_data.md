## System Identification from Experimental Data


### Purpose and Context

Every modeling approach covered so far (Newtonian derivation, Lagrangian derivation, electromechanical coupling) is a **first-principles (white-box)** method — building a model analytically from known physical laws and parameters. System identification is the complementary **empirical (black-box or gray-box)** approach: deriving a mathematical model directly from measured input-output data when physical parameters are unknown, difficult to measure, or when unmodeled dynamics (friction, backlash, flexibility) make first-principles derivation impractically complex. In robotics and control practice, system identification is often the only feasible route to an accurate plant model for real hardware.

### White-Box, Gray-Box, and Black-Box Modeling

| Approach | Description | When used |
| --- | --- | --- |
| White-box | Full first-principles derivation (Newton-Euler, Lagrangian) | Parameters known/measurable, simple systems |
| Gray-box | Known model structure (e.g., second-order form), unknown parameter values | Structure known from physics, but $m$, $b$, $k$, etc. uncertain |
| Black-box | No assumed structure; model form itself estimated from data | Complex/unmodeled dynamics, no clean first-principles derivation available |

**[Inference]** Gray-box identification is the most common approach in practical robotics work, since the general structure (e.g., second-order mechanical system, DC motor transfer function form) is usually known from physics, while specific parameter values (friction coefficients, exact inertias, motor constants) are difficult to measure directly and are instead fitted from data.

### The General System Identification Workflow

```mermaid
flowchart TD
    A[Design excitation input signal] --> B[Apply input to physical plant]
    B --> C[Measure input/output data]
    C --> D[Preprocess: filter noise, remove offset/trend]
    D --> E[Choose candidate model structure]
    E --> F[Estimate parameters via fitting algorithm]
    F --> G[Validate model against separate test data]
    G --> H{Model accuracy acceptable?}
    H -- No --> E
    H -- Yes --> I[Use identified model for controller design]
```

### Step 1: Excitation Signal Design

The input signal used to excite the plant must be **persistently exciting** — rich enough in frequency content to reveal the dynamics of interest. Common choices:

- **Step input**: simplest; step response directly reveals $\zeta$, $\omega_n$ for a second-order system via overshoot/settling-time measurements, and DC gain via final value.
- **Impulse (or approximate impulse)**: theoretically reveals the full impulse response (which is the inverse Laplace transform of the transfer function itself), but is difficult to realize physically with sufficient energy without saturating actuators.
- **Sinusoidal sweep (chirp)**: applies sinusoids across a frequency range, directly producing frequency response data (Bode plot) point by point — the standard method for frequency-domain identification.
- **Pseudo-random binary sequence (PRBS)**: a broadband signal exciting many frequencies simultaneously in one experiment, standard for black-box/statistical identification methods (e.g., ARX, ARMAX models).

### Step 2: Time-Domain Identification from Step Response

For a system assumed (from physical insight) to follow the standard second-order form, key parameters can be extracted directly from measured step-response features using the standard formulas (previously established for mass-spring-damper and RLC analysis, now applied in reverse):

**From percent overshoot**, solve for $\zeta$:

$$\%OS = e^{-\zeta\pi/\sqrt{1-\zeta^2}}\times 100\% \implies \zeta = \frac{-\ln(\%OS/100)}{\sqrt{\pi^2+\ln^2(\%OS/100)}}$$

**From peak time** $t_p$ (time to first overshoot peak):

$$t_p = \frac{\pi}{\omega_n\sqrt{1-\zeta^2}} \implies \omega_n = \frac{\pi}{t_p\sqrt{1-\zeta^2}}$$

**From settling time** $t_s$ (2% criterion):

$$t_s \approx \frac{4}{\zeta\omega_n}$$

**From final (steady-state) value**, via the final value theorem in reverse — the measured steady-state output divided by the step input magnitude directly gives the DC gain $K$.

**Worked example**: a measured step response shows $\%OS = 20\%$, $t_p = 0.5\ \text{s}$, final value $= 2.0$ for a unit step input.

$$\zeta = \frac{-\ln(0.20)}{\sqrt{\pi^2+\ln^2(0.20)}} = \frac{1.609}{\sqrt{9.87+2.59}} \approx 0.456$$



$$\omega_n = \frac{\pi}{0.5\sqrt{1-0.456^2}} = \frac{\pi}{0.5(0.890)} \approx 7.05\ \text{rad/s}$$



$$K = 2.0$$

The identified transfer function:

$$G(s) = \frac{K\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2} = \frac{99.4}{s^2+6.43s+49.7}$$

This directly reverses the forward analysis process used throughout the previous mechanical/electrical system topics — instead of computing $c(t)$ from known $\zeta,\omega_n$, the measured $c(t)$ features are used to back out $\zeta,\omega_n$.

### Step 3: First-Order System Identification

For systems assumed first-order (e.g., DC motor velocity loop, established previously as $\Omega(s)/V_a(s) = K_m/(\tau_m s+1)$):

- **Time constant $\tau_m$**: time for the step response to reach 63.2% of its final value.
- **DC gain $K_m$**: final steady-state value divided by step input magnitude.

This is the standard, widely used method for experimentally characterizing DC motor parameters without needing to directly measure $R_a$, $J$, $b$, $K_t$, $K_b$ individually.

### Step 4: Frequency-Domain Identification (Bode Plot Fitting)

Applying sinusoidal inputs at a range of frequencies $\omega$ and measuring the steady-state output amplitude ratio and phase shift produces empirical magnitude and phase data:

$$|G(j\omega)| = \frac{\text{output amplitude}}{\text{input amplitude}}, \qquad \angle G(j\omega) = \text{phase lag}$$

Plotting these points and fitting standard Bode plot asymptotic patterns (corner frequencies indicating poles/zeros, slope changes of $-20\ \text{dB/decade}$ per pole) allows direct identification of pole/zero locations without needing a full parametric time-domain model fit. **[Inference]** This method is particularly well-suited to systems where the assumed model order is uncertain, since the number of distinct corner frequencies observed in the Bode data directly suggests the required model order.

### Parametric Identification: Least-Squares Fitting

For black-box or higher-order gray-box identification, a common numerical approach is to fit a discrete-time difference equation model (ARX — AutoRegressive with eXogenous input) to sampled data:

$$y[k] = -a_1y[k-1] - \cdots - a_ny[k-n] + b_0u[k] + \cdots + b_mu[k-m] + e[k]$$

where $e[k]$ represents unmodeled disturbance/noise. The parameters $a_i, b_i$ are estimated by minimizing the sum of squared prediction errors:

$$\min_{a,b} \sum_k \left(y[k] - \hat y[k]\right)^2$$

This linear least-squares problem has a closed-form solution and is the standard numerical backbone of most system identification software toolchains. **[Unverified]** The specific numerical conditioning and regularization requirements depend on the data's signal-to-noise ratio and excitation richness, which is why raw least-squares fits are often supplemented with regularization or instrumental-variable methods in practice for noisy real-world data.

### Model Validation

A critical, often-overlooked step: the identified model must be validated on **data not used during fitting** (a separate validation dataset), since a model can fit training data well while failing to generalize (overfitting), especially for high-order black-box models with many free parameters. Standard validation metrics include:

$$\text{Fit percentage} = \left(1 - \frac{\|y_{measured} - y_{model}\|}{\|y_{measured} - \bar y_{measured}\|}\right)\times 100\%$$

where higher percentages indicate better model fit to the validation data.

### Worked Example: Identifying a DC Motor Model

Given step-response measurements of a motor's angular velocity for a $5\ \text{V}$ step input: the output rises to $63.2\%$ of its final value ($\Omega_{final} = 50\ \text{rad/s}$) at $t = 0.2\ \text{s}$.

$$\tau_m = 0.2\ \text{s}, \qquad K_m = \frac{\Omega_{final}}{V_{step}} = \frac{50}{5} = 10\ \text{rad/s/V}$$



$$\frac{\Omega(s)}{V_a(s)} = \frac{10}{0.2s+1} = \frac{50}{s+5}$$

This identified transfer function can be used directly for PID velocity-loop tuning, without ever needing to independently measure $R_a$, $J$, $b$, $K_t$, or $K_b$ — illustrating the practical value of identification over first-principles derivation when component-level parameters are inaccessible or uncertain.

### Comparison: First-Principles vs. Identified Models

| Aspect | First-principles (white-box) | System identification |
| --- | --- | --- |
| Requires | Known physical parameters ($m$, $J$, $R_a$, etc.) | Measured input/output data |
| Captures unmodeled effects | No (idealized) | Yes, implicitly (friction, backlash, sensor dynamics) |
| Physical insight | High — parameters have direct meaning | Lower — fitted parameters may lack direct physical interpretation |
| Best suited for | Design-stage analysis, well-characterized components | Existing hardware, complex/unknown dynamics |

### Common Pitfalls

- **Insufficient excitation signal richness**: a step input alone cannot reliably identify all parameters of higher-order systems; content across the relevant frequency range is required.
- **Neglecting sensor/actuator dynamics**: measured data includes the dynamics of the measurement chain (sensor bandwidth, filtering, quantization) in addition to the plant itself — the identified model technically represents the combined system, not the isolated physical plant, unless explicitly deconvolved.
- **Overfitting high-order black-box models** to noisy data without validation on separate test data, producing a model that fits training data well but generalizes poorly.
- **Ignoring nonlinearities during identification near operating-point boundaries**: an identified linear model, like an analytically linearized one, is only locally valid near the conditions under which the identification experiment was performed.
- **[Unverified]** The specific choice of sampling rate for discrete-time identification (ARX-type models) relative to the system's fastest relevant time constant affects estimation accuracy, and appropriate rules of thumb (e.g., Nyquist-based guidelines) should be applied, though the precise margin needed varies by application.

**Related Topics**

- Standard second-order system response formulas (used in reverse for parameter extraction)
- Electromechanical systems (DC motors) — common identification target
- Frequency response analysis and Bode plots
- Linearization of nonlinear models (validity range of identified linear models)
- PID controller tuning methods (Ziegler-Nichols, relay feedback — themselves identification-adjacent techniques)
- Kalman filtering and state estimation (related but distinct from parameter identification)