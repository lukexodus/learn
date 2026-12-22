## Model-Based Fault Detection and Residual Generation


### Introduction and Scope

Model-based fault detection exploits **analytical redundancy**: a mathematical model of the monitored system predicts what the measurements should be, and any significant, persistent difference between prediction and measurement is evidence of a fault. The difference signal is called a **residual**. In Cyber-Physical Systems (CPS) and Industry 4.0 plants, the model may be a first-principles state-space model, an identified input-output model, or a digital twin, and it runs on edge devices, controllers, or analytics servers next to the physical asset.

This reference covers:

- the three-stage architecture (residual generation, residual evaluation, decision logic)
- fault and process models used for residual design
- the main residual generation families: parity relations, observers and Kalman filters, unknown input observers, observer banks, parameter estimation, and nonlinear or data-driven extensions
- residual evaluation, threshold design, and performance metrics
- robustness against disturbances, noise, and model uncertainty
- fault isolation through structured residuals
- CPS-specific issues (sampling, networks, operating modes, cyber attacks)
- a runnable worked example with real output

### Principle of Model-Based Fault Detection

**Hardware redundancy** compares duplicate or triplicate physical components (for example, three temperature sensors with a voting scheme). It is robust but costly in weight, space, and money. **Analytical redundancy** uses the functional relationships among measured and commanded signals, so a single sensor can be checked against a model, other sensors, and the actuator commands.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" font-family="Arial, Helvetica, sans-serif">
<rect width="960" height="360" fill="#ffffff" />
<text x="480" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Model-Based Fault Detection Architecture (svg_diagram)</text>

<text x="250" y="48" text-anchor="middle" font-size="12" fill="`#475569`">d(t) disturbance</text>

<line x1="250" y1="54" x2="250" y2="78" stroke="`#334155`" stroke-width="1.5" marker-end="url(#arr3)" />

<text x="340" y="48" text-anchor="middle" font-size="12" fill="`#b91c1c`">f(t) fault</text>

<line x1="340" y1="54" x2="340" y2="78" stroke="`#b91c1c`" stroke-width="1.5" marker-end="url(#arr3)" />

<rect x="200" y="80" width="170" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="285" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#14532d">Process / CPS</text>
<text x="285" y="130" text-anchor="middle" font-size="11" fill="#1e293b">actuators, plant, sensors</text>
<rect x="200" y="220" width="170" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="285" y="250" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Model / Observer</text>
<text x="285" y="270" text-anchor="middle" font-size="11" fill="#1e293b">uses u(t), optionally y(t)</text>

<text x="46" y="106" font-size="12" fill="`#475569`">u(t)</text>

<line x1="40" y1="115" x2="198" y2="115" stroke="`#334155`" stroke-width="1.5" marker-end="url(#arr3)" />

<polyline points="100,115 100,255 198,255" fill="none" stroke="`#334155`" stroke-width="1.5" marker-end="url(#arr3)" />

<line x1="370" y1="115" x2="460" y2="115" stroke="#334155" stroke-width="1.5" />
<line x1="460" y1="115" x2="460" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="410" y="108" font-size="12" fill="#475569">y(t)</text>
<line x1="370" y1="255" x2="460" y2="255" stroke="#334155" stroke-width="1.5" />
<line x1="460" y1="255" x2="460" y2="205" stroke="#334155" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="408" y="248" font-size="12" fill="#475569">ŷ(t)</text>
<circle cx="460" cy="185" r="20" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="460" y="190" text-anchor="middle" font-size="15" font-weight="bold" fill="#78350f">Σ</text>
<text x="474" y="150" font-size="11" fill="#475569">+</text>
<text x="474" y="230" font-size="11" fill="#475569">−</text>
<line x1="480" y1="185" x2="538" y2="185" stroke="#334155" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="498" y="177" font-size="12" fill="#475569">r(t)</text>
<rect x="540" y="150" width="160" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="620" y="178" text-anchor="middle" font-size="13" font-weight="bold" fill="#4c1d95">Residual evaluation</text>
<text x="620" y="198" text-anchor="middle" font-size="11" fill="#1e293b">norm / statistic vs threshold</text>
<line x1="700" y1="185" x2="738" y2="185" stroke="#334155" stroke-width="1.5" marker-end="url(#arr3)" />
<rect x="740" y="150" width="160" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="820" y="178" text-anchor="middle" font-size="13" font-weight="bold" fill="#4c1d95">Decision logic</text>
<text x="820" y="198" text-anchor="middle" font-size="11" fill="#1e293b">detect, isolate, estimate</text>
<line x1="820" y1="220" x2="820" y2="262" stroke="#334155" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="820" y="280" text-anchor="middle" font-size="12" fill="#1e293b">Fault flag, location, size</text>
<line x1="190" y1="318" x2="482" y2="318" stroke="#1d4ed8" stroke-width="2" />
<text x="336" y="338" text-anchor="middle" font-size="12" fill="#1e3a8a">Residual generation</text>
<line x1="530" y1="318" x2="910" y2="318" stroke="#6d28d9" stroke-width="2" />
<text x="720" y="338" text-anchor="middle" font-size="12" fill="#4c1d95">Residual evaluation and decision making</text>
</svg>

**Stage 1: Residual generation.** A function of measured inputs $u$ and outputs $y$ produces a signal $r$. A basic residual is

$$r(t) = y(t) - \hat{y}(t)$$

where $\hat{y}$ is the model prediction.

**Stage 2: Residual evaluation.** The residual is turned into a scalar or logical indicator by comparing a norm or statistic with a threshold, so that noise and uncertainty do not trigger alarms.

**Stage 3: Decision logic.** Threshold crossings (often from several residuals) are combined to declare detection, isolate the faulty element, and sometimes estimate the fault size.

#### Desired Residual Properties

An ideal residual satisfies:

- $r \approx 0$ when no fault is present, even with disturbances, noise, and bounded model errors (**robustness**)
- $r$ deviates from zero when a fault $f$ occurs (**sensitivity**)
- different faults produce distinguishable residual patterns (**isolability**)
- the response appears quickly (**small detection delay**)

Robustness and sensitivity are in tension: a design that tolerates large model errors also tolerates small faults. Residual design is largely the art of managing that trade-off.

### Process and Fault Models

#### Linear State-Space Model with Faults and Disturbances

For an LTI system with additive faults $f$ and unknown disturbances $d$:

$$\dot{x} = Ax + Bu + E_d d + E_f f$$



$$y = Cx + Du + F_d d + F_f f$$

where $x \in \mathbb{R}^n$ is the state, $u$ the input, $y \in \mathbb{R}^m$ the measurement, $E_f, F_f$ the fault distribution matrices, and $E_d, F_d$ the disturbance distribution matrices. The discrete-time form replaces $\dot{x}$ with $x_{k+1}$.

How fault types enter the model:

| Fault | Typical entry |
| --- | --- |
| Sensor fault $i$ | $F_f$ has a unit column in row $i$ ($E_f = 0$) |
| Actuator fault $j$ | $E_f = B_j$ (column $j$ of $B$), $F_f = D_j$ |
| Component (process) fault | $E_f$ reflects the physical location; often parametric rather than additive |

Parametric faults, such as friction increase or resistance change, are multiplicative: $A \to A + \Delta A$. They can be approximated by an additive term $\Delta A\,x$ when $x$ is measurable or estimated, but the equivalent "fault" then depends on the operating point.

#### Input-Output Form

For the nominal transfer-function matrices $G_{yu}(s)$ and $G_{yd}(s)$ and fault transfer function $G_{yf}(s)$:

$$y(s) = G_{yu}(s)\,u(s) + G_{yd}(s)\,d(s) + G_{yf}(s)\,f(s)$$

Any linear residual generator can be written as a filter acting on $y$ and $u$, and its response to faults and disturbances is

$$r(s) = G_{rf}(s)\,f(s) + G_{rd}(s)\,d(s)$$

**Detectability** of a fault means $G_{rf}(s) \neq 0$ for the residual generator used. **Isolability** means that the response patterns of different faults across several residuals are distinguishable. Both depend on the system structure, which sensors exist, and the residual design.

#### General Parameterization of Residual Generators

Let $G_{yu}(s) = \hat{M}_u^{-1}(s)\,\hat{N}_u(s)$ be a left coprime factorization over stable transfer functions $RH_\infty$. The residual generator is

$$r(s) = R(s)\left(\hat{M}_u(s)\,y(s) - \hat{N}_u(s)\,u(s)\right)$$

where $R(s) \in RH_\infty$ is a free post-filter. Parity relation, observer-based, and Kalman filter residual generators are all special cases, differing in the choice of $\hat{M}_u$, $\hat{N}_u$, and $R$. For a Luenberger observer with gain $L$,

$$\hat{M}_u(s) = I - C(sI-A+LC)^{-1}L, \qquad \hat{N}_u(s) = D + C(sI-A+LC)^{-1}(B - LD)$$

### Residual Generation Methods

#### Parity Relations (Direct Redundancy)

**Static parity.** If the measurement vector satisfies a static relation, a parity vector $v$ with $v^T C = 0$ gives a residual independent of the state:

$$r = v^T\left(y - Du\right)$$

Example: two sensors measuring the same speed, $y_1 = \omega + f_1$ and $y_2 = \omega + f_2$, give $v = [1,\ -1]^T$ and $r = y_1 - y_2$. This residual detects a fault in either sensor but cannot say which one.

**Temporal (dynamic) parity** (Chow–Willsky). Stack $s+1$ consecutive samples of the discrete-time model:

$$y_s(k) = H_o\,x(k-s) + H_u\,u_s(k) + H_d\,d_s(k) + H_f\,f_s(k)$$

with $y_s(k) = [y_{k-s}^T, \dots, y_k^T]^T$, $u_s$, $d_s$, $f_s$ similarly stacked, and

$$H_o = \begin{bmatrix} C \\ CA \\ \vdots \\ CA^{s} \end{bmatrix}$$

$H_u$, $H_d$, $H_f$ are block lower-triangular Toeplitz matrices built from Markov parameters. The **parity space** is the left null space of $H_o$. A parity vector $v \neq 0$ with $v^T H_o = 0$ gives

$$r_k = v^T\left(y_s(k) - H_u u_s(k)\right) = v^T H_d\,d_s(k) + v^T H_f\,f_s(k)$$

so the residual is independent of the unknown initial state $x(k-s)$. Its dimension is $(s+1)m - \operatorname{rank}(H_o)$, and choosing the window $s \ge n - 1$ is typically needed for a non-empty parity space in single-output systems. If $v$ is also chosen orthogonal to the columns of $H_d$, the disturbance is decoupled (possible only if enough redundancy exists).

**Properties:** simple, non-iterative, finite memory, easy to implement on embedded hardware. Weaknesses: sensitivity to noise (no filtering), growth of $H_o$ dimensions with window length, and reliance on an accurate model.

#### Observer-Based Residuals

A Luenberger observer reconstructs the state from $u$ and $y$:

$$\dot{\hat{x}} = A\hat{x} + Bu + L\left(y - C\hat{x} - Du\right), \qquad r = y - C\hat{x} - Du$$

With estimation error $e = x - \hat{x}$ the error dynamics are

$$\dot{e} = (A - LC)\,e + (E_d - LF_d)\,d + (E_f - LF_f)\,f$$



$$r = Ce + F_d d + F_f f$$

so

$$G_{rf}(s) = C(sI - A + LC)^{-1}(E_f - LF_f) + F_f$$

and similarly for $G_{rd}(s)$. Properties:

- With $f = d = 0$ and $A - LC$ stable, $r \to 0$ for any $u$ and any initial error.
- The gain $L$ shapes both noise sensitivity and fault sensitivity. A high gain tracks measurements closely, which suppresses model-error effects but also makes the observer absorb sensor faults (the estimate follows the faulty measurement), reducing $G_{rf}$.
- For a constant fault, $r$ reaches a steady value determined by $G_{rf}(0)$. Faults with $G_{rf}(0) = 0$ produce only transient residuals.

#### Kalman Filter Innovation

For the stochastic discrete-time model with process noise covariance $Q$ and measurement noise covariance $R$, the Kalman filter produces the **innovation**

$$r_k = y_k - C\hat{x}_{k|k-1} - Du_k, \qquad S_k = C P_{k|k-1} C^T + R$$

Under healthy conditions with correct model and noise statistics, $r_k$ is zero-mean, white, Gaussian, with covariance $S_k$. Hence the **normalized innovation squared (NIS)**

$$\nu_k = r_k^T S_k^{-1} r_k \sim \chi^2_m$$

where $m$ is the number of measurements. A windowed sum over $N$ samples satisfies

$$\sum_{j=k-N+1}^{k} \nu_j \sim \chi^2_{Nm}$$

A fault breaks whiteness and zero mean, which makes this a statistically principled test. In practice, mismatch in $Q$, $R$, or the model inflates the NIS and must be checked on healthy data. For slowly varying systems the steady-state Kalman gain from the discrete algebraic Riccati equation can be precomputed, which is cheap enough for edge devices.

#### Unknown Input Observers (UIO)

An UIO decouples the state estimate (and residual) from an unknown disturbance $d$ that enters through $E$. For $\dot{x} = Ax + Bu + Ed$, $y = Cx$, define

$$H = E(CE)^{+}, \qquad T = I - HC, \qquad F = TA - K_1 C, \qquad K = K_1 + FH$$

with $(CE)^{+}$ the Moore–Penrose pseudo-inverse. The observer

$$\dot{z} = Fz + TBu + Ky, \qquad \hat{x} = z + Hy, \qquad r = y - C\hat{x}$$

has error dynamics $\dot{e} = Fe$ that do not depend on $d$, provided

1. $\operatorname{rank}(CE) = \operatorname{rank}(E)$ (the disturbance can be separated in the output), and
2. the pair $(C, TA)$ is detectable so that $K_1$ can make $F$ stable (equivalently, the invariant zeros of $(A, E, C)$ are stable).

The number of independent disturbances that can be decoupled is limited by the number of independent sensors, so UIOs trade sensitivity for exact disturbance decoupling. Approximate decoupling via $H_\infty$ design is more common when exact conditions fail.

#### Observer Banks for Isolation

- **Dedicated Observer Scheme (DOS):** observer $i$ is driven by sensor $i$ only and estimates the remaining outputs. It is used to isolate sensor faults, but needs enough redundancy among sensors for each observer to reconstruct all outputs.
- **Generalized Observer Scheme (GOS):** observer $i$ is driven by all sensors except $i$, so its residuals are insensitive to a fault in sensor $i$ and sensitive to all other sensor faults. With three sensors, the pattern of nonzero residuals identifies the faulty sensor (see the fault signature table below).

#### Parameter Estimation Approach

Faults that change physical parameters (resistance, friction, stiffness, fouling) are multiplicative and are best seen in the parameters. A regression model

$$y_k = \phi_k^T\theta + e_k$$

is identified online, for example with recursive least squares with forgetting factor $\lambda$:

$$\hat{\theta}_k = \hat{\theta}_{k-1} + \gamma_k\left(y_k - \phi_k^T\hat{\theta}_{k-1}\right), \qquad \gamma_k = \frac{P_{k-1}\phi_k}{\lambda + \phi_k^T P_{k-1}\phi_k}$$



$$P_k = \frac{1}{\lambda}\left(I - \gamma_k\phi_k^T\right)P_{k-1}$$

The estimated parameters are mapped back to physical parameters $p = g(\hat{\theta})$ and compared with nominal values: $\Delta p = \hat{p} - p_0$ acts as the residual, evaluated against a statistical bound. The method requires **persistent excitation** of the input, and the mapping from $\theta$ to $p$ must be well conditioned to allow isolation of individual physical faults.

#### Nonlinear and Hybrid Extensions

| Technique | Idea | Notes |
| --- | --- | --- |
| Extended / unscented Kalman filter | Linearize or sigma-point propagate the nonlinear model | Residual is the innovation; tuning sensitive |
| High-gain and sliding-mode observers | Robust estimation of states for nonlinear systems | Sliding-mode "equivalent output injection" can estimate faults directly |
| Particle filters | Sequential Monte Carlo for non-Gaussian systems | Higher compute cost |
| Hybrid-system observers | One model per operating mode, with mode identification | Common in discrete-event or switched systems |
| Neural or gray-box models as $\hat{y}$ | Learned plant model feeding a residual | Residual quality depends on training coverage [Inference] |

#### Data-Driven Residual Generation

When no first-principles model exists, residuals can be built from normal-operation data:

- **Subspace-identification-based parity:** estimate a parity vector or observer directly from input-output data without explicit state-space identification.
- **PCA / PLS residual spaces:** project measurements onto a principal subspace learned from healthy data. The squared prediction error $SPE = \lVert (I - PP^T)\,x \rVert^2$ on the residual subspace and the Hotelling statistic $T^2$ on the principal subspace serve as fault indicators.

These share the evaluation machinery of model-based methods but have no physical interpretation of the model structure, which limits isolation.

#### Comparison of Residual Generation Methods

| Method | Model need | Noise handling | Disturbance decoupling | Best suited to |
| --- | --- | --- | --- | --- |
| Static parity | Static relations | None | Limited | Redundant sensors |
| Temporal parity | State-space or transfer function | Weak (no filtering) | Via null-space design | Low-order embedded implementations |
| Luenberger observer | State-space | Via gain $L$ | Via $H_\infty$ design | General LTI systems |
| Kalman filter innovation | State-space plus noise statistics | Optimal under assumptions | Not explicit | Noisy sensors, statistical tests |
| UIO | State-space with known $E_d$ | Not optimized | Exact (if conditions hold) | Known disturbance directions |
| DOS / GOS banks | State-space, several sensors | Per observer | Per observer | Sensor fault isolation |
| Parameter estimation | Parametric model structure | Averaging in estimator | Not applicable | Multiplicative / component faults |
| PCA / data-driven | Normal data | Statistical | Implicit | No physical model available |

### Residual Evaluation and Threshold Design

#### Evaluation Functions

| Function | Formula | Comment |
| --- | --- | --- |
| Instantaneous magnitude | $J(k) = \lVert r_k \rVert$ | Fast, noise-sensitive |
| Windowed RMS (2-norm) | $J(k) = \left(\frac{1}{N}\sum_{j=k-N+1}^{k} r_j^T r_j\right)^{1/2}$ | Averages noise, adds delay |
| Normalized (statistical) | $\nu_k = r_k^T S_k^{-1} r_k$ | Uses residual covariance |
| EWMA | $z_k = \lambda r_k + (1-\lambda)z_{k-1}$ | Sensitive to small persistent shifts |
| CUSUM | $g_k = \max\left(0,\ g_{k-1} + s_k\right)$ | Fast detection of mean shifts |

For a scalar Gaussian residual with mean shift from $\mu_0$ to $\mu_1$ and variance $\sigma^2$, the CUSUM increment is

$$s_k = \frac{\mu_1 - \mu_0}{\sigma^2}\left(r_k - \frac{\mu_0 + \mu_1}{2}\right)$$

and an alarm is raised when $g_k > h$. The threshold $h$ trades detection delay against the false alarm rate through the average run length.

The **generalized likelihood ratio (GLR)** test generalizes this when the fault magnitude is unknown by maximizing the likelihood over the fault parameters within a window.

#### Threshold Design

For a Gaussian residual with healthy standard deviation $\sigma$, a fixed threshold $J_{th} = z\sigma$ gives a per-sample false alarm probability of $2\left(1 - \Phi(z)\right)$ for the two-sided test, where $\Phi$ is the standard normal CDF. For $z = 3$ this is about $0.0027$. For the chi-square test the threshold is the quantile

$$J_{th} = \chi^2_{\text{dof},\,1-\alpha}$$

where $\alpha$ is the desired false alarm probability. When samples overlap (sliding windows), the alarm rate over time is higher than the single-window $\alpha$ because consecutive tests are correlated, so validate the realized false alarm rate on long healthy data.

**Adaptive thresholds** account for model uncertainty that grows with excitation. A common pattern (a design heuristic, not a unique standard form) is

$$J_{th}(t) = \delta_0 + \delta_1\,\lVert u \rVert_{[t-T,\,t]}$$

where $\delta_0$ covers noise and $\delta_1$ covers multiplicative uncertainty proportional to input activity. Thresholds may also depend on the operating mode.

#### Performance Metrics

| Metric | Meaning |
| --- | --- |
| False alarm rate | Alarms per unit time in healthy operation |
| Missed detection probability | Faults not flagged within the allowed time |
| Detection delay | Time from fault onset to first alarm |
| Minimum detectable fault | Smallest fault magnitude flagged at a given false alarm rate |
| Isolation accuracy | Fraction of faults assigned to the correct source |
| ROC curve | Detection probability versus false alarm probability across thresholds |

### Robustness: Disturbances, Uncertainty, and Noise

Uncontrolled effects appear in the residual as

$$r(s) = G_{rf}(s)f(s) + G_{rd}(s)d(s) + G_{r\Delta}(s)\,\Delta(s)$$

where the last term represents model uncertainty $\Delta$ (parameter variation, unmodelled dynamics) and noise enters through the measurements. Design approaches:

- **Decoupling:** make $G_{rd} = 0$ exactly (UIO, parity with null-space design).
- **$H_\infty / H_-$ optimization:** choose the observer gain $L$ and post-filter $R(s)$ to make the disturbance effect small while keeping fault sensitivity large, for example

$$\min_{L,\,R}\ \frac{\lVert G_{rd} \rVert_\infty}{\lVert G_{rf} \rVert_-}$$

where $\lVert G \rVert_\infty = \sup_\omega \bar{\sigma}(G(j\omega))$ and the $H_-$ index $\lVert G \rVert_- = \inf_{\omega \in \Omega} \underline{\sigma}(G(j\omega))$ over a relevant frequency range $\Omega$. The $H_-$ index is not a true norm and is only meaningful over a chosen frequency band.

- **Frequency weighting:** shape $R(s)$ to attenuate frequency bands where disturbances dominate and amplify bands where faults appear (for example, low frequency for drift, higher frequency for bearing signatures).
- **Adaptive or set-based thresholds:** bound the worst-case residual under bounded uncertainty so that alarms imply a fault with certainty rather than probability, at the price of lower sensitivity.
- **Active methods:** inject small test signals to improve excitation and sensitivity, at the price of perturbing the process [Inference: appropriateness depends on process tolerance].

### Fault Isolation with Residual Structures

A **structured residual** set is designed so that each residual is sensitive to a chosen subset of faults and insensitive to others. The pattern of triggered residuals forms a fault code.

**Example: GOS for three redundant sensors plus an actuator fault**

| Fault | $r_1$ (no sensor 1) | $r_2$ (no sensor 2) | $r_3$ (no sensor 3) |
| --- | --- | --- | --- |
| Sensor 1 fault | 0 | 1 | 1 |
| Sensor 2 fault | 1 | 0 | 1 |
| Sensor 3 fault | 1 | 1 | 0 |
| Actuator fault | 1 | 1 | 1 |

Each fault has a unique column pattern, so all four are isolable. A **directional residual** approach instead designs the residual vector so that each fault produces a residual along a fixed direction, and isolation selects the direction with the best match (for example by maximum correlation).

Isolation fails when two faults have the same signature, when multiple faults occur simultaneously (signatures superpose), or when the closed loop spreads a fault across several residuals. Isolation guarantees therefore depend on the assumption of a single fault at a time unless explicitly designed otherwise.

### Practical Design Workflow

```mermaid
flowchart TD
    A["1. Define faults and requirements<br/>(types, minimum size, allowed delay, false alarm rate)"] --> B["2. Build the model<br/>(first principles, identification, digital twin)"]
    B --> C["3. Validate the model on healthy data<br/>(residual mean, whiteness, variance)"]
    C --> D["4. Check detectability and isolability<br/>(fault-to-residual transfer functions, structure)"]
    D --> E["5. Design residual generators<br/>(parity, observer, KF, UIO, observer bank)"]
    E --> F["6. Design evaluation and thresholds<br/>(statistics, adaptive limits)"]
    F --> G["7. Test with fault injection<br/>(simulation, HIL, recorded faults)"]
    G --> H{"Requirements met?"}
    H -->|"No"| B
    H -->|"Yes"| I["8. Deploy on edge / controller<br/>(monitor residual health, model versions)"]
    I --> J["9. Monitor and maintain<br/>(retune on drift, re-validate after changes)"]
    J -.-> C
```

### CPS and Industry 4.0 Considerations

- **Sampling and networks.** Measurements and commands may arrive late, out of order, or be dropped. Time-stamp all signals, align them before computing residuals, and treat missing samples explicitly (for example, skip the Kalman update step). Variable delay can generate false residuals if the model assumes fixed sampling.
- **Closed-loop operation.** Feedback control can compensate faults and hide them in the process output while the control effort changes. Include the controller signals in the model or monitor the controller output as well.
- **Operating modes.** Start-up, shutdown, load changes, and product changes switch the dynamics. Use mode-dependent models or thresholds, or gain-scheduled observers, and gate detection during transitions that the model does not capture.
- **Digital twins as model source.** A twin can supply $\hat{y}$ and parameter estimates. Residuals then measure twin-to-asset mismatch, which also arises from twin inaccuracy, so twin calibration and versioning are part of fault detection reliability.
- **Edge deployment.** Observer and parity computations are light enough for PLCs and edge gateways with deterministic cycle times. Heavier tasks (parameter estimation, nonlinear filters, model re-identification) may run on fog or cloud tiers with results fed back as updated parameters.
- **Data quality.** Propagate sensor validity flags, saturation indicators, and calibration state into the evaluation logic so that data-quality problems are not misdiagnosed as process faults.
- **Cyber attacks.** Residual tests also detect some attacks, for example crude false data injection. A knowledgeable attacker can craft stealthy injections. In static linear state estimation with $z = Hx + e$, an attack vector $a = Hc$ leaves the estimation residual unchanged while shifting the state estimate by $c$. Replay attacks re-send valid-looking data. Defences include randomized or watermarked control inputs, multiple independent sensing paths, and authentication, which go beyond the residual test itself.
- **Model and threshold governance.** Record model version, parameters, noise covariances, and thresholds with each alarm so that results are reproducible and auditable.

### Worked Example: Residuals for a DC Motor Drive

**System.** A DC motor with armature current $i$ and shaft speed $\omega$ as states:

$$\dot{x} = \begin{bmatrix} -20 & -2 \\ 10 & -0.1 \end{bmatrix}x + \begin{bmatrix} 20 \\ 0 \end{bmatrix}u, \qquad x = \begin{bmatrix} i \\ \omega \end{bmatrix}$$

with voltage input $u$ alternating between 6 V and 12 V every 3 s. Three sensors: a tachometer ($y_1 = \omega$), an encoder-derived speed ($y_2 = \omega$), and a current sensor ($y_3 = i$). The model is discretized at $T_s = 10$ ms.

**Residual generators compared:**

1. **Static parity** $r = y_1 - y_2$, evaluated with a 10-sample moving average and a $4\sigma$ limit.
2. **Steady-state Kalman filter innovation**, evaluated with a 5-sample sum of NIS against the $\chi^2_{15}$ quantile for $\alpha = 0.001$, which is about $37.7$.

**Fault scenarios** (all start at $t = 5$ s):

- tachometer bias of $+3$ rad/s
- current sensor gain error of $0.8$ (20% loss)
- actuator effectiveness loss of 25% ($u_{actual} = 0.75\,u$), unknown to the observer, which uses the commanded input

**Example**

```python
"""Observer-based (Kalman innovation) vs static-parity residuals on a DC motor (illustrative)."""
import numpy as np
try:
    from scipy.linalg import expm
except ImportError:                       # fallback: truncated series
    def expm(M, n=30):
        out = np.eye(len(M)); term = np.eye(len(M))
        for k in range(1, n): term = term @ M / k; out = out + term
        return out

Ts, K_END, K0, K_SKIP = 0.01, 1500, 500, 100
A = np.array([[-20.0, -2.0], [10.0, -0.1]]); B = np.array([[20.0], [0.0]])
C = np.array([[0, 1.0], [0, 1.0], [1.0, 0]])      # y1: tach speed, y2: encoder speed, y3: current
Ad = expm(A * Ts); Bd = np.linalg.solve(A, (Ad - np.eye(2))) @ B
Q = np.diag([1e-4, 1e-2]); R = np.diag([0.2**2, 0.2**2, 0.05**2])

def steady_state_kf():
    P = np.eye(2)
    for _ in range(5000):
        S = C @ P @ C.T + R
        P = Ad @ (P - P @ C.T @ np.linalg.solve(S, C @ P)) @ Ad.T + Q
    S = C @ P @ C.T + R
    return P @ C.T @ np.linalg.inv(S), S

KGAIN, S = steady_state_kf()
SINV = np.linalg.inv(S); SDIAG = np.sqrt(np.diag(S))

def simulate(fault=None, seed=3):
    rng = np.random.default_rng(seed)
    x = np.zeros(2); xp = np.zeros(2)               # true state, predicted state
    r_all = np.zeros((K_END, 3)); par = np.zeros(K_END)
    for k in range(K_END):
        t = k * Ts
        u = 9 + 3 * np.sign(np.sin(2 * np.pi * t / 6.0 + 0.01))
        ua = 0.75 * u if (fault == "actuator" and k >= K0) else u   # actuator effectiveness loss
        y = C @ x + rng.normal(0, np.sqrt(np.diag(R)))
        if k >= K0:
            if fault == "tach_bias":   y[0] += 3.0
            if fault == "cur_gain":    y[2] *= 0.80
        r = y - C @ xp                               # innovation residual (D = 0)
        r_all[k] = r; par[k] = y[0] - y[1]           # static parity relation: v^T y, v=[1,-1,0]
        xf = xp + KGAIN @ r                          # measurement update
        xp = Ad @ xf + (Bd * u).ravel()              # prediction uses COMMANDED input
        x = Ad @ x + (Bd * ua).ravel() + rng.multivariate_normal(np.zeros(2), Q)
    return r_all, par

CHI2_15_999 = 37.697          # chi-square quantile, 15 dof, alpha = 0.001
def alarms(r_all, par):
    nis = np.einsum("ki,ij,kj->k", r_all, SINV, r_all)
    w = 5; win = np.convolve(nis, np.ones(w), mode="full")[:K_END]
    kf = np.where((win > CHI2_15_999) & (np.arange(K_END) >= K_SKIP))[0]
    sp = np.sqrt(2) * 0.2; m = 10
    pm = np.convolve(par, np.ones(m) / m, mode="full")[:K_END]
    pa = np.where((np.abs(pm) > 4 * sp / np.sqrt(m)) & (np.arange(K_END) >= K_SKIP))[0]
    return (int(kf[0]) if len(kf) else None), (int(pa[0]) if len(pa) else None), nis

if __name__ == "__main__":
    print("steady-state KF gain K (2x3):\n", np.round(KGAIN, 3))
    print(f"\n{'scenario':<11}{'KF-NIS delay[s]':>16}{'parity delay[s]':>17}   mean normalized innovation (y1,y2,y3) after alarm")
    for f in [None, "tach_bias", "cur_gain", "actuator"]:
        r, par = simulate(f); a_kf, a_par, nis = alarms(r, par)
        fmt = lambda a: "none" if a is None else (f"{(a-K0)*Ts:.2f}" if f else f"FA@{a*Ts:.2f}s")
        sig = "-"
        if a_kf is not None and f:
            seg = r[a_kf:a_kf + 20] / SDIAG
            sig = np.round(seg.mean(axis=0), 1)
        print(f"{str(f):<11}{fmt(a_kf):>16}{fmt(a_par):>17}   {sig}")
```

**Output**

The output below was produced by executing the script with Python 3 and NumPy (with SciPy available). Exact values depend on library versions and the random seed.

```plaintext
steady-state KF gain K (2x3):
 [[-0.003 -0.003  0.096]
 [ 0.249  0.249 -0.047]]

scenario    KF-NIS delay[s]  parity delay[s]   mean normalized innovation (y1,y2,y3) after alarm
None                   none             none   -
tach_bias              0.00             0.00   [ 7.1 -5.5  1. ]
cur_gain               1.01             none   [ -0.   -0.  -14.2]
actuator               0.01             none   [ -0.8  -1.  -17.4]
```

**Interpretation:**

- **Healthy run:** neither detector alarmed in this 15 s run. This is one realization with one seed, so a long healthy dataset is needed to confirm the false alarm rate.
- **Tachometer bias:** both detectors fire immediately. The static parity residual only reveals that $y_1$ and $y_2$ disagree. The Kalman innovations show opposite signs on the two speed channels ($+7.1$ and $-5.5$) because the estimator splits the discrepancy between the redundant pair. This pattern says the speed pair is inconsistent but does not identify which sensor is wrong. A third independent source (for example, speed inferred from current and the model) would be needed for isolation.
- **Current sensor gain error:** the parity residual is blind to it because the current is not part of the parity relation. The Kalman test detects it after about 1 s. The delay matches the time until the input steps up to 12 V at $t = 6$ s: at the lower current level present at $t = 5$ s, a 20% gain loss yields a small absolute error. This illustrates that **multiplicative faults are only visible when the signal that multiplies them is excited**.
- **Actuator effectiveness loss:** parity is blind (both speed sensors remain consistent with each other). The innovation test detects it within one sample because the current responds quickly to the reduced voltage.
- **Isolation ambiguity:** in the 20-sample window after the alarm, both the current-gain fault and the actuator fault concentrate their innovation in the current channel ($-14.2$ and $-17.4$). A longer evaluation window separates them in this run: over 300 samples after the alarm, the speed-channel innovations stay at about $0$ for the sensor fault but drift to about $-2$ normalized units for the actuator fault, because the speed genuinely falls below the prediction only when the actuator is at fault. Reliable isolation therefore needs additional residuals or longer observation, and the result depends on the fault magnitude and operating profile.

### Pitfalls and Best Practices

- **Validate the model first.** Residual quality can never exceed model quality. Check the healthy residual mean, variance, and whiteness over all operating modes before tuning thresholds.
- **Use the commanded and measured signals consistently.** If the model uses the commanded input and the actuator fails, the residual reveals the fault. If the model uses a measured actuator output, an actuator fault may be hidden.
- **Do not choose gains purely for fast convergence.** A very high observer gain absorbs sensor faults and reduces detectability.
- **Account for excitation.** Multiplicative and parametric faults need input activity. Either schedule tests or raise thresholds only when excitation is present.
- **Treat thresholds as a design variable with a cost.** Quantify false alarms and missed detections on healthy and fault-injected data, and revisit them after maintenance, retuning, or process changes.
- **Plan for isolation early.** If signatures coincide, add sensors, add model-based residuals with different structure, or extend the evaluation window.
- **Handle transients.** Gate or de-weight residuals during mode switches, start-ups, and saturation.
- **Watch for fault masking and compensation.** Closed-loop control and adaptive observers can hide fault effects. Monitor controller outputs and estimated parameters too.
- **Beware of non-Gaussian and correlated residuals.** Chi-square thresholds assume white Gaussian residuals. Check this assumption on healthy data and use empirical or robust thresholds when it fails.
- **Secure the residual pipeline.** Protect model parameters, thresholds, and sensor data paths against tampering, and consider stealthy attacks in the threat model.

**Key Points**

- Model-based fault detection compares measured behaviour with model predictions (analytical redundancy) and processes the difference, the residual, in three stages: generation, evaluation, and decision.
- A good residual is near zero without faults, responds to faults, and is robust to disturbances, noise, and model error. Robustness and sensitivity trade off against each other.
- Parity relations, Luenberger observers, Kalman filter innovations, unknown input observers, observer banks (DOS/GOS), and parameter estimation are the main residual generation families. All linear generators fit the general form $r = R(s)(\hat{M}_u y - \hat{N}_u u)$.
- Kalman innovations are zero-mean, white, and Gaussian in healthy operation, so the normalized innovation squared follows a chi-square distribution, which gives principled thresholds.
- Multiplicative and parametric faults need parameter estimation or sufficient excitation. Additive sensor and actuator faults map naturally to observer residuals.
- Isolation relies on structured residuals whose pattern of triggered residuals is unique per fault. It typically assumes one fault at a time.
- In CPS, sampling jitter, network effects, operating modes, closed-loop compensation, and cyber attacks must be handled explicitly. Stealthy attacks can be invisible to residual tests.
- Always validate residual generators with fault injection and healthy data, since behaviour varies with the model, noise statistics, and operating profile.

**Conclusion**

Model-based fault detection turns a mathematical understanding of a machine or process into a continuous consistency check. Residual generators such as parity relations, observers, and Kalman filters make the check quantitative, and statistical evaluation turns it into reliable alarms. The approach gives fast detection, explainable signals, and the potential for isolation without extra hardware. Its success depends on model fidelity, honest treatment of uncertainty, and awareness of CPS-specific effects such as networks, closed-loop behaviour, operating modes, and adversaries.

**Related Topics**

- Residual evaluation: CUSUM, GLR, and sequential probability ratio tests
- Robust fault detection: $H_\infty$ and $H_-$ residual design, set-membership methods
- Fault isolation and structural analysis (analytical redundancy relations, Dulmage–Mendelsohn decomposition)
- Fault estimation and fault-tolerant control
- Nonlinear observers, sliding-mode observers, and particle filters for diagnosis
- Parameter-estimation-based diagnosis and persistent excitation
- Data-driven fault detection: PCA, PLS, and subspace-based parity
- Hybrid and switched system diagnosis
- Digital twin calibration for diagnosis
- Cyber-attack detection and stealthy attacks in CPS
- Anomaly detection with machine learning on residuals
- Prognostics and remaining useful life from diagnosed faults
- Further reading: Chen and Patton (robust model-based diagnosis), Ding (model-based diagnosis techniques), Isermann (fault-diagnosis systems), Gertler (fault detection and diagnosis in engineering systems)