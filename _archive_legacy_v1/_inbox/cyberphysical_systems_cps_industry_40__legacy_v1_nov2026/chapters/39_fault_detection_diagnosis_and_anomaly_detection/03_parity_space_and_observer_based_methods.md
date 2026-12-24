## Parity Space and Observer Based Methods


### Introduction and Scope

Parity space methods and observer-based methods are the two classical families of **model-based residual generation** for fault detection. Both exploit *analytical redundancy*: the known dynamics of a system relate its inputs and outputs, so measurements can be checked against each other and against commands without duplicating hardware. Both produce a **residual**, a signal that is ideally zero in healthy operation and non-zero when a fault is present.

- **Parity space methods** check the consistency of a finite window of recent inputs and outputs using a projection that eliminates the unknown internal state. They are non-recursive and have finite memory.
- **Observer-based methods** reconstruct the state (or outputs) recursively with a feedback gain and use the output estimation error as the residual. They have infinite memory (an IIR structure) and a tunable convergence rate.

This reference covers the system and fault models, the derivation of dynamic parity relations, optimal parity vector design, Luenberger and Kalman observers, unknown input observers, observer banks, fault estimation with augmented observers, the exact relationship between the two families, isolation, CPS implementation issues, and a runnable comparison with real output.

### Background: Residual Generation with Analytical Redundancy

A residual generator is a function of the known signals $u$ (inputs or commands) and $y$ (measurements). The residual is zero in the fault-free, disturbance-free case and deviates from zero when a fault occurs:

$$r = 0 \ \text{ if } f = 0, \qquad r \neq 0 \ \text{ if } f \neq 0$$

The usual process model is a linear time-invariant (LTI) system with additive faults $f$, unknown disturbances $d$, and measurement noise $\epsilon$. In discrete time:

$$x_{k+1} = Ax_k + Bu_k + E_d d_k + E_f f_k$$



$$y_k = Cx_k + Du_k + F_d d_k + F_f f_k + \epsilon_k$$

where $x \in \mathbb{R}^n$ is the state, $y \in \mathbb{R}^m$ the measurement, and $E_f, F_f$ ($E_d, F_d$) distribute faults (disturbances) into the state and output equations. The continuous-time version replaces $x_{k+1}$ by $\dot{x}$.

| Fault type | Typical entry in the model |
| --- | --- |
| Sensor fault on output $i$ | $F_f$ has a unit entry in row $i$, $E_f = 0$ |
| Actuator fault on input $j$ | $E_f = B_j$ (column $j$ of $B$), $F_f = D_j$ |
| Component / parameter fault | Multiplicative ($A \to A + \Delta A$); approximated as an additive term only near an operating point |

For a residual generator with fault and disturbance transfer functions $G_{rf}$ and $G_{rd}$,

$$r(z) = G_{rf}(z)\,f(z) + G_{rd}(z)\,d(z)$$

A fault is **detectable** by that generator if $G_{rf} \neq 0$. A good design makes $G_{rd}$ zero or small (robustness) while keeping $G_{rf}$ large (sensitivity).

### Parity Space Methods

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 310" width="960" height="310" font-family="Arial, Helvetica, sans-serif">
<rect width="960" height="310" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Parity Space vs Observer Residual Structures (svg_diagram)</text>
<rect x="20" y="44" width="440" height="250" rx="8" fill="none" stroke="#94a3b8" stroke-width="1.5" />
<text x="240" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Parity space: finite-memory window</text>
<rect x="40" y="95" width="130" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="117" text-anchor="middle" font-size="12" fill="#1e3a8a">Outputs y</text>
<text x="105" y="133" text-anchor="middle" font-size="11" fill="#1e293b">samples k−s … k</text>
<rect x="40" y="185" width="130" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="207" text-anchor="middle" font-size="12" fill="#1e3a8a">Inputs u</text>
<text x="105" y="223" text-anchor="middle" font-size="11" fill="#1e293b">samples k−s … k</text>
<rect x="225" y="130" width="150" height="70" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="300" y="160" text-anchor="middle" font-size="12" fill="#4c1d95">r = vᵀ( y_s − H_u u_s )</text>
<text x="300" y="180" text-anchor="middle" font-size="11" fill="#1e293b">with vᵀ H_o = 0</text>
<line x1="170" y1="120" x2="223" y2="152" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="170" y1="210" x2="223" y2="178" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="375" y1="165" x2="440" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="408" y="157" text-anchor="middle" font-size="12" fill="#475569">r_k</text>
<text x="240" y="268" text-anchor="middle" font-size="11" fill="#475569">No state estimate; unknown x(k−s) eliminated by the projection</text>
<rect x="500" y="44" width="440" height="250" rx="8" fill="none" stroke="#94a3b8" stroke-width="1.5" />
<text x="720" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Observer: recursive estimate</text>
<text x="535" y="162" font-size="12" fill="#475569">u</text>
<line x1="520" y1="170" x2="598" y2="170" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<rect x="600" y="140" width="150" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="675" y="168" text-anchor="middle" font-size="12" fill="#1e3a8a">Model (A, B, C)</text>
<text x="675" y="188" text-anchor="middle" font-size="11" fill="#1e293b">+ observer gain L</text>
<line x1="750" y1="185" x2="810" y2="185" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="780" y="177" text-anchor="middle" font-size="12" fill="#475569">ŷ</text>
<circle cx="830" cy="185" r="18" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="830" y="190" text-anchor="middle" font-size="14" font-weight="bold" fill="#78350f">Σ</text>
<line x1="830" y1="95" x2="830" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="842" y="112" font-size="12" fill="#475569">y</text>
<line x1="848" y1="185" x2="925" y2="185" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="900" y="177" font-size="12" fill="#475569">r</text>
<polyline points="885,185 885,250 675,250 675,212" fill="none" stroke="#334155" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="780" y="243" text-anchor="middle" font-size="11" fill="#475569">feedback L·r</text>
<text x="720" y="280" text-anchor="middle" font-size="11" fill="#475569">Error dynamics: e(k+1) = (A − LC) e(k) + …</text>
</svg>

#### Static Parity Relations

If the outputs are related by a static (algebraic) equation, a parity vector $v$ with $v^T C = 0$ removes the state:

$$r_k = v^T\left(y_k - Du_k\right)$$

Example: two sensors measuring the same quantity, $y_1 = \omega + f_1$ and $y_2 = \omega + f_2$, give $C = [1,\ 1]^T$, $v = [1,\ -1]^T$, and $r = y_1 - y_2$. The residual detects a fault in either sensor but cannot say which one. Static parity needs $m > \operatorname{rank}(C)$, which means genuinely redundant sensors.

#### Dynamic (Temporal) Parity Relations: Chow–Willsky Scheme

When no static redundancy exists, **temporal redundancy** (the same state evolves through the dynamics over several samples) provides it. Stack $s+1$ consecutive samples:

$$y_s(k) = H_o\,x_{k-s} + H_u\,u_s(k) + H_d\,d_s(k) + H_f\,f_s(k) + \epsilon_s(k)$$

with $y_s(k) = [y_{k-s}^T, \dots, y_k^T]^T$ and likewise $u_s$, $d_s$, $f_s$, $\epsilon_s$. The matrices are

$$H_o = \begin{bmatrix} C \\ CA \\ \vdots \\ CA^{s} \end{bmatrix}, \qquad H_u = \begin{bmatrix} D & 0 & \cdots & 0 \\ CB & D & \ddots & \vdots \\ \vdots & \ddots & \ddots & 0 \\ CA^{s-1}B & \cdots & CB & D \end{bmatrix}$$

$H_d$ and $H_f$ have the same block lower-triangular Toeplitz structure with $(E_d, F_d)$ and $(E_f, F_f)$ replacing $(B, D)$. Note that if $F_d = 0$, the block multiplying the most recent $d_k$ is zero, so that disturbance sample has no effect inside the window.

**Parity space.** The set of vectors that annihilate the unknown state term is the left null space of $H_o$:

$$\mathcal{P}_s = \left\{v \in \mathbb{R}^{(s+1)m} : v^T H_o = 0\right\}$$

Its dimension is $(s+1)m - \operatorname{rank}(H_o)$. For an observable system, $\operatorname{rank}(H_o) = n$ once $s \ge n - 1$ (by the Cayley–Hamilton theorem, increasing $s$ beyond $n$ adds no new rank). Hence a non-trivial parity space exists when $(s+1)m > n$, which for a single-output system requires $s \ge n$.

**Residual.** For any $v \in \mathcal{P}_s$:

$$r_k = v^T\left(y_s(k) - H_u u_s(k)\right) = v^T H_d\,d_s(k) + v^T H_f\,f_s(k) + v^T\epsilon_s(k)$$

The unknown initial state $x_{k-s}$ has been eliminated, so the residual depends only on disturbances, faults, and noise. Computation is a single inner product per step.

**Computing the parity space.** The numerically preferred method is the singular value decomposition $H_o = U\Sigma V^T$. The columns of $U$ corresponding to zero singular values span $\mathcal{P}_s$. Use a rank tolerance relative to the largest singular value, and watch conditioning for long windows.

**Disturbance decoupling.** To make the residual independent of an unknown input, require

$$v^T\begin{bmatrix} H_o & H_d \end{bmatrix} = 0$$

This has a non-trivial solution only if the stacked matrix has fewer independent columns than rows, i.e. $(s+1)m > \operatorname{rank}[H_o\ H_d]$. Each independent disturbance consumes redundancy, so the number of decouplable disturbances is limited by the number of sensors and the window length.

**Optimal parity vector (fault-matched design).** Let $h$ be the signature of the fault to detect over the window (for a persistent bias on sensor $j$, $h$ has ones at that sensor's entries across the window and zeros elsewhere), and let $\Sigma_\epsilon$ be the covariance of the stacked noise. Writing $v = Vc$ with $V$ an orthonormal basis of the allowed parity space (either $\mathcal{P}_s$ or its disturbance-decoupled subspace), maximizing the signal-to-noise ratio

$$\max_{c}\ \frac{(v^T h)^2}{v^T \Sigma_\epsilon v}$$

gives $c \propto (V^T\Sigma_\epsilon V)^{-1}V^T h$. With white, equal-variance noise this reduces to the projection $v \propto VV^T h$, which is the choice used in the worked example below. For non-specific detection of many faults at once, a generalized Rayleigh quotient with the weights $H_f H_f^T$ in the numerator and $H_d H_d^T + \Sigma_\epsilon$ in the denominator is used.

**Statistical properties.** With Gaussian noise of covariance $\Sigma_\epsilon$ the healthy residual has variance $\sigma_r^2 = v^T\Sigma_\epsilon v$, so a threshold $J_{th} = z\sigma_r$ is natural. Because consecutive windows overlap, residual samples are correlated across up to $s$ lags (a moving-average structure), which matters when designing sequential tests.

#### Parity Relations in Polynomial (Input-Output) Form

For a SISO system with transfer function $G(z) = b(z)/a(z)$, the parity relation is just the difference equation rearranged:

$$r_k = y_k + a_1 y_{k-1} + \dots + a_n y_{k-n} - b_1 u_{k-1} - \dots - b_n u_{k-n}$$

This is an ARX-form residual. It needs no state-space realization, is cheap to evaluate, and corresponds to the parity vector formed from the polynomial coefficients. Shaping filters can be added to reduce noise or decouple a disturbance.

#### Strengths and Limitations of Parity Space Methods

| Strengths | Limitations |
| --- | --- |
| Simple, non-recursive, finite memory | No inherent noise filtering; noise gain depends on $v$ |
| Independent of the initial state; no start-up transient | Needs an accurate model; model errors enter the residual directly |
| Effects of a transient or outlier vanish after $s+1$ samples | Window length trades sensitivity against latency |
| Disturbance decoupling is a linear-algebra operation | $H_o$ becomes ill-conditioned for fast sampling relative to the dynamics |
| Fixed small computation per sample | Handling time-varying or nonlinear systems requires recomputation or local models |

### Observer-Based Methods

#### Full-Order Luenberger Observer

The observer reconstructs the state recursively from $u$ and $y$ and uses the output error as the residual. In discrete time:

$$\hat{x}_{k+1} = A\hat{x}_k + Bu_k + L\left(y_k - C\hat{x}_k - Du_k\right), \qquad r_k = y_k - C\hat{x}_k - Du_k$$

With estimation error $e_k = x_k - \hat{x}_k$:

$$e_{k+1} = (A - LC)\,e_k + (E_d - LF_d)\,d_k + (E_f - LF_f)\,f_k$$



$$r_k = Ce_k + F_d d_k + F_f f_k$$

so, in the $z$-domain,

$$r(z) = \left[C(zI - A + LC)^{-1}(E_f - LF_f) + F_f\right]f(z) + \left[C(zI - A + LC)^{-1}(E_d - LF_d) + F_d\right]d(z)$$

Key consequences:

- With $f = d = 0$ and $A - LC$ stable (Schur stable in discrete time), $r_k \to 0$ for any input and initial error. Convergence speed is set by the eigenvalues of $A - LC$.
- A **high gain** $L$ makes the estimate follow the measurement closely, which suppresses model-error effects but also lets the observer absorb sensor faults, reducing $G_{rf}$. A **low gain** keeps the model dominant, which raises fault sensitivity but also sensitivity to disturbances and model errors. Gain selection is therefore a sensitivity-robustness trade-off.
- For a constant fault the steady residual is determined by $G_{rf}$ at zero frequency (continuous time) or $z = 1$ (discrete time). Faults with a zero DC gain only produce transients.

Pole placement for the observer is the dual of state-feedback pole placement (for example Ackermann's formula). Optimal designs (Kalman filter, $H_\infty$) are preferred when noise statistics or robustness requirements are specified.

#### Kalman Filter Innovation

For a stochastic model with process noise covariance $Q$ and measurement noise covariance $R$, the Kalman filter has the same structure with a time-varying (or steady-state) gain, and the **innovation** serves as the residual:

$$r_k = y_k - C\hat{x}_{k|k-1} - Du_k, \qquad S_k = CP_{k|k-1}C^T + R$$

Under healthy conditions and a correct model, $r_k$ is zero-mean, white, Gaussian with covariance $S_k$. Hence the normalized innovation squared

$$\nu_k = r_k^T S_k^{-1} r_k \sim \chi^2_m$$

and a windowed sum over $N$ samples follows $\chi^2_{Nm}$. A threshold at the quantile for false alarm probability $\alpha$ is $J_{th} = \chi^2_{Nm,\,1-\alpha}$. Mismatched $Q$ or $R$ breaks these properties, so they should be verified on healthy data.

#### Unknown Input Observers (UIO)

An UIO makes the state estimation error, and therefore the residual, independent of an unknown disturbance $d$ entering through a known matrix $E$. For $x_{k+1} = Ax_k + Bu_k + Ed_k$, $y_k = Cx_k$ define

$$H = E(CE)^{+}, \qquad T = I - HC, \qquad F = TA - K_1C, \qquad K = K_1 + FH$$

with $(CE)^{+}$ the Moore–Penrose pseudo-inverse. The observer

$$z_{k+1} = Fz_k + TBu_k + Ky_k, \qquad \hat{x}_k = z_k + Hy_k, \qquad r_k = y_k - C\hat{x}_k$$

has an error that obeys $e_{k+1} = Fe_k$, independent of $d$, provided (Chen–Patton conditions)

1. $\operatorname{rank}(CE) = \operatorname{rank}(E)$, and
2. the pair $(C, TA)$ is detectable, so $K_1$ can make $F$ stable (equivalently, the invariant zeros of $(A, E, C)$ are stable).

The price of exact decoupling is a loss of sensitivity to any fault whose signature lies in the same direction as the disturbance. Approximate decoupling through $H_\infty$ optimization is used when the exact conditions fail.

#### Fault Detection Filters

The Beard–Jones **detection filter** chooses $L$ so that a fault in a given direction produces a residual confined to a fixed direction (or subspace) in residual space. This builds isolation into the observer design by eigenstructure assignment, and it is related to the structured residual approach below.

#### Observer Banks for Isolation

- **Dedicated Observer Scheme (DOS):** observer $i$ is driven only by sensor $i$ and predicts the other outputs. It is used for sensor fault isolation when each sensor's data suffices to reconstruct the state.
- **Generalized Observer Scheme (GOS):** observer $i$ is driven by all sensors except sensor $i$, so its residuals are insensitive to a fault in sensor $i$ and sensitive to faults in the others. With three or more sensors, the pattern of triggered residuals identifies the faulty one.

| Fault | $r_1$ (observer without sensor 1) | $r_2$ (without sensor 2) | $r_3$ (without sensor 3) |
| --- | --- | --- | --- |
| Sensor 1 | 0 | 1 | 1 |
| Sensor 2 | 1 | 0 | 1 |
| Sensor 3 | 1 | 1 | 0 |
| Actuator | 1 | 1 | 1 |

Each fault has a unique code, so all four are isolable under the single-fault assumption.

#### Fault Estimation with Augmented Observers

If a fault $f$ varies slowly, treat it as an extra state with $f_{k+1} \approx f_k$ and estimate it jointly with $x$:

$$\begin{bmatrix} x_{k+1} \\ f_{k+1} \end{bmatrix} = \begin{bmatrix} A & E_f \\ 0 & I \end{bmatrix}\begin{bmatrix} x_k \\ f_k \end{bmatrix} + \begin{bmatrix} B \\ 0 \end{bmatrix}u_k, \qquad y_k = \begin{bmatrix} C & F_f \end{bmatrix}\begin{bmatrix} x_k \\ f_k \end{bmatrix}$$

An observer or Kalman filter on this augmented model yields $\hat{f}_k$, which gives both detection and fault size. It requires that the augmented pair be observable, which fails when the fault direction cannot be separated from the state or disturbances. Sliding-mode observers estimate faults through the equivalent output injection term.

#### Robust Design with $H_\infty$ / $H_-$ Optimization

When disturbances and model uncertainty are not exactly decoupable, the observer gain $L$ and a post-filter $R(z)$ are designed to minimize disturbance transfer while maintaining fault transfer, for example

$$\min_{L,\,R}\ \frac{\lVert G_{rd}\rVert_\infty}{\lVert G_{rf}\rVert_-}$$

where $\lVert G\rVert_\infty$ is the peak singular value over frequency and $\lVert G\rVert_- = \inf_{\omega\in\Omega}\underline{\sigma}\left(G(e^{j\omega})\right)$ is the minimum singular value over a chosen frequency band $\Omega$. The $H_-$ index is not a true norm and is only meaningful over the band where faults are expected. Such problems are typically solved with linear matrix inequalities (LMIs).

#### Nonlinear Extensions

| Technique | Idea | Notes |
| --- | --- | --- |
| Extended or unscented Kalman filter | Linearize or propagate sigma points through the nonlinear model | Innovation is the residual; tuning is sensitive |
| High-gain observer | Fast estimation for a class of nonlinear systems | Noise amplification |
| Sliding-mode observer | Discontinuous injection with robustness to matched uncertainty | Chattering; fault estimation via equivalent injection |
| Local linear parity or observer per mode | Switch among LTI designs by operating point | Used in CPS with discrete modes |

### Relationship Between Parity Space and Observer-Based Methods

The two families are not rivals; they are different parameterizations of the same class of linear residual generators. Every LTI residual generator can be written as

$$r(z) = R(z)\left(\hat{M}_u(z)\,y(z) - \hat{N}_u(z)\,u(z)\right)$$

where $G_{yu} = \hat{M}_u^{-1}\hat{N}_u$ is a left coprime factorization over stable transfer functions and $R(z)$ is a stable post-filter. An observer with gain $L$ fixes $\hat{M}_u = I - C(zI - A + LC)^{-1}L$ and $\hat{N}_u = D + C(zI - A + LC)^{-1}(B - LD)$. A parity relation is the special case in which the generator has a **finite impulse response**, which corresponds to an observer whose matrix $A - LC$ is nilpotent (all eigenvalues at zero, a deadbeat observer) followed by a suitable post-filter.

**Worked illustration (one-step parity).** For $C = I$ and $D = 0$ the choice $L = A$ gives $A - LC = 0$ and

$$\hat{x}_{k+1} = Ay_k + Bu_k \quad\Rightarrow\quad r_{k+1} = y_{k+1} - Ay_k - Bu_k$$

which is exactly the parity relation with window $s = 1$. The numerical example below confirms this to machine precision.

| Property | Parity space | Observer-based |
| --- | --- | --- |
| Structure | FIR (finite memory) | IIR (recursive) |
| State handling | Eliminated by projection | Estimated recursively |
| Start-up | No transient after $s+1$ samples | Convergence transient set by poles |
| Memory of past faults/outliers | Vanishes after $s+1$ samples | Decays at the rate of $A - LC$ |
| Noise handling | Via vector choice (matched filter) | Via gain (Kalman) and filtering |
| Design freedom | Choice of $v$ and window $s$ | Choice of $L$ (and $R(z)$) |
| Disturbance decoupling | Null-space computation | UIO or $H_\infty$ design |
| Computation per step | $O((s+1)m)$ multiply-adds | $O(n^2)$ for a full state update |
| Natural fit | Short horizons, redundant sensors, fast recovery | Noisy sensors, statistical tests, estimation of states or faults |

### Residual Evaluation and Thresholds

A scalar evaluation function converts the residual into a decision:

| Function | Formula |
| --- | --- |
| Instantaneous | $J_k = \lvert r_k\rvert$ or $\lVert r_k\rVert$ |
| Windowed RMS | $J_k = \left(\frac{1}{N}\sum_{j=k-N+1}^{k} r_j^T r_j\right)^{1/2}$ |
| Statistical (normalized) | $\nu_k = r_k^T S_k^{-1} r_k$, compared with $\chi^2$ quantiles |
| CUSUM | $g_k = \max\left(0,\ g_{k-1} + s_k\right)$, with $s_k = \frac{\mu_1 - \mu_0}{\sigma^2}\left(r_k - \frac{\mu_0 + \mu_1}{2}\right)$ for a mean shift from $\mu_0$ to $\mu_1$ |

For a Gaussian healthy residual with standard deviation $\sigma_r$, a threshold $J_{th} = z\sigma_r$ gives a per-sample two-sided false alarm probability $2(1 - \Phi(z))$, about $0.0027$ for $z = 3$. An empirical threshold (for example the 99.9th percentile of the evaluation function on independent healthy data) is a practical alternative when the noise is not Gaussian or the residual is correlated, as in the worked example below, but it requires enough healthy data to estimate the tail. Thresholds that depend on input activity or operating mode (adaptive thresholds) accommodate multiplicative model uncertainty.

### Fault Isolation Schemes

- **Structured residuals:** each residual is designed to be insensitive to a chosen subset of faults, so the pattern of non-zero residuals forms a fault code (see the GOS table). Both parity vectors and observers can implement this: choose several parity vectors, each orthogonal to the signatures of different fault subsets, or use several observers.
- **Directional residuals:** the residual vector is designed to point in a fixed direction for each fault. Isolation picks the direction that best matches the observed residual vector.
- **Limits:** isolation fails when two faults have identical signatures, when several faults occur at once (signatures superpose), or when feedback control spreads one fault across several residuals. Guarantees usually assume one fault at a time.

### Method Selection and Design Workflow

```mermaid
flowchart TD
    A["Linear or locally linear model available?"] -->|"No"| N["Consider data-driven or nonlinear methods"]
    A -->|"Yes"| B{"Is sensor noise the dominant issue?"}
    B -->|"Yes"| K["Kalman filter innovation with chi-square test"]
    B -->|"No or moderate"| C{"Unknown disturbance with known direction?"}
    C -->|"Yes"| D{"Enough sensors for decoupling?"}
    D -->|"Yes"| E["UIO or disturbance-decoupled parity vector"]
    D -->|"No"| F["H-infinity optimized observer or parity design"]
    C -->|"No"| G{"Need finite memory and no start-up transient?"}
    G -->|"Yes"| H["Parity space with chosen window s"]
    G -->|"No"| I["Luenberger observer with tuned gain L"]
    E --> J{"Isolation required?"}
    H --> J
    I --> J
    K --> J
    F --> J
    J -->|"Yes"| M["Structured residuals: observer bank DOS/GOS or several parity vectors"]
    J -->|"No"| Z["Design evaluation function and threshold"]
    M --> Z
    Z --> V["Validate with fault injection and healthy data"]
```

### CPS and Industry 4.0 Implementation Considerations

- **Sampling and window length.** If the sample time is short relative to the process dynamics, a short parity window cannot distinguish a constant sensor offset from a slowly varying state, because $H_o$ is nearly rank-deficient in the relevant directions. Extend the window, subsample, or switch to an observer. The worked example shows this effect.
- **Computation and memory.** Parity relations need a buffer of $s+1$ samples and an inner product per step, which suits PLCs and microcontrollers. Observers need an $n$-dimensional state update. Both can run in fixed-point arithmetic with care for scaling and conditioning.
- **Recovery and mode changes.** After a mode switch, outlier, or communication gap, a parity residual is clean after $s+1$ valid samples, whereas an observer needs its error to decay (or must be re-initialized). Precomputed parity vectors per operating mode form a lookup table suited to mode-switching machines.
- **Networked data.** Time-stamp, align, and handle missing samples explicitly. A missing sample invalidates a parity window until the window is refilled, while a Kalman filter can skip the measurement update.
- **Closed loop.** Feedback can compensate a fault and hide it in the output while the control signal changes. Include the controller output in the model and the monitored signals.
- **Data quality and security.** Propagate validity flags into the evaluation logic. A residual test sees only inconsistency with the model. An attacker who knows the model can craft injections that lie in the space the residual cannot see (for example, a measurement injection within the range of the output matrix in static state estimation, or replayed valid data). Combine residual tests with authentication and independent sensing paths where security matters.
- **Model governance.** Record the model version, vectors or gains, noise assumptions, and thresholds alongside alarms so results are reproducible.

### Worked Example: Mass-Spring-Damper with Unknown Force and Sensor Bias

**System.** A mass-spring-damper with position and velocity sensors ($C = I$) and force input $u$:

$$\dot{x} = \begin{bmatrix} 0 & 1 \\ -4 & -0.4 \end{bmatrix}x + \begin{bmatrix} 0 \\ 1 \end{bmatrix}(u + d)$$

discretized with $T_s = 0.1$ s. An unknown force $d$ acts like an additional input. The sensor noise standard deviations are $0.01$ (position) and $0.02$ (velocity). The input is $u = \sin(2\pi t/6)$.

**Scenarios** (60 s each, thresholds from an independent healthy run at the 99.9th percentile):

- **Disturbance:** unknown force $d = 2$ for $20 \le t < 30$ s (no fault). A good residual should *not* alarm.
- **Velocity bias:** velocity sensor bias $+0.10$ from $t = 40$ s.
- **Position bias:** position sensor bias $+0.10$ from $t = 40$ s.

**Residual generators compared:**

- Two Luenberger observers with all poles at $0.8$ and $0.95$, evaluated as the normalized residual norm.
- A **parity vector** matched to the velocity-bias signature within the full parity space (window $s = 8$, i.e. 0.8 s).
- A **disturbance-decoupled parity vector** matched to the same signature within the null space of $[H_o\ H_d]$.

**Example**

```python
"""Parity-space vs observer-based residuals on a mass-spring-damper (illustrative)."""
import numpy as np
from numpy.linalg import matrix_power as mpow, svd, solve
try:
    from scipy.linalg import expm
except ImportError:
    def expm(M, n=40):
        out = np.eye(len(M)); term = np.eye(len(M))
        for k in range(1, n): term = term @ M / k; out = out + term
        return out

Ts, T_END = 0.1, 60.0
N = int(T_END / Ts)
Ac = np.array([[0, 1.0], [-4.0, -0.4]]); Bc = np.array([[0.0], [1.0]])
Ad = expm(Ac * Ts); Bd = solve(Ac, Ad - np.eye(2)) @ Bc; Ed = Bd     # disturbance acts as a force
C = np.eye(2); m = 2
SIG = np.array([0.01, 0.02])                                           # sensor noise std

def toeplitz_blocks(G, s):
    p = G.shape[1]; H = np.zeros(((s + 1) * m, (s + 1) * p))
    for i in range(s + 1):
        for j in range(i):
            H[i*m:(i+1)*m, j*p:(j+1)*p] = C @ mpow(Ad, i - j - 1) @ G
    return H

def design(s):
    Ho = np.vstack([C @ mpow(Ad, i) for i in range(s + 1)])
    Hu, Hd = toeplitz_blocks(Bd, s), toeplitz_blocks(Ed, s)
    h = np.zeros((s + 1) * m); h[[j * m + 1 for j in range(s + 1)]] = 1.0       # signature of a persistent velocity-sensor bias
    U, sv, _ = svd(Ho, full_matrices=True); V = U[:, int((sv > 1e-9).sum()):]   # parity space basis (left null space of Ho)
    v_par = V @ (V.T @ h); v_par /= np.linalg.norm(v_par)                       # best parity vector for that fault direction
    Ud, sd, _ = svd(np.hstack([Ho, Hd]), full_matrices=True)
    Vd = Ud[:, int((sd > 1e-9).sum()):]                                         # null space of [Ho Hd]: decoupled from x and d
    v_dec = Vd @ (Vd.T @ h); v_dec /= np.linalg.norm(v_dec)
    return dict(s=s, Hu=Hu, v_sens=v_par, v_dec=v_dec, dim=V.shape[1], ndec=Vd.shape[1],
                g_par=float(v_par @ h), g_dec=float(v_dec @ h), d_par=float(np.abs(v_par @ Hd).max()), d_dec=float(np.abs(v_dec @ Hd).max()))

def simulate(scn, seed=5):
    rng = np.random.default_rng(seed); x = np.zeros(2)
    Y = np.zeros((N, m)); Uin = np.zeros(N)
    for k in range(N):
        t = k * Ts; u = np.sin(2 * np.pi * t / 6.0); Uin[k] = u
        d = 2.0 if (scn == "disturbance" and 20 <= t < 30) else 0.0
        y = C @ x + rng.normal(0, SIG)
        if t >= 40 and scn == "vel_bias": y[1] += 0.10
        if t >= 40 and scn == "pos_bias": y[0] += 0.10
        Y[k] = y; x = Ad @ x + Bd.ravel() * u + Ed.ravel() * d
    return Y, Uin

def parity_res(Y, Uin, D, v):
    s = D["s"]; r = np.zeros(N)
    for k in range(s, N):
        r[k] = v @ (Y[k - s:k + 1].ravel() - D["Hu"] @ Uin[k - s:k + 1])
    return r

def observer_res(Y, Uin, L):
    xh = np.zeros(2); r = np.zeros((N, m))
    for k in range(N):
        r[k] = Y[k] - C @ xh
        xh = Ad @ xh + Bd.ravel() * Uin[k] + L @ r[k]
    return r

def residuals(Y, Uin, D):
    out = {}
    for pole in (0.8, 0.95):
        ro = observer_res(Y, Uin, Ad - pole * np.eye(2))
        out[f"obs({pole})"] = np.sqrt(((ro / SIG) ** 2).sum(axis=1))
    out["parity"] = np.abs(parity_res(Y, Uin, D, D["v_sens"]))
    out["par-decoup"] = np.abs(parity_res(Y, Uin, D, D["v_dec"]))
    return out

SCN = [("disturbance", 20, 30), ("vel_bias", 40, 60), ("pos_bias", 40, 60)]
def evaluate(D, verbose=True):
    base = residuals(*simulate("healthy", seed=11), D)
    th = {k: np.percentile(v[40:], 99.9) for k, v in base.items()}
    table = {}
    for scn, t0, t1 in SCN:
        res = residuals(*simulate(scn), D)
        for key, r in res.items():
            a = r[int(t0/Ts):int(t1/Ts)] > th[key]
            table[(scn, key)] = (100 * a.mean(), (np.argmax(a) * Ts) if a.any() else None)
    return table, list(base.keys())

if __name__ == "__main__":
    # equivalence: deadbeat observer (L = Ad, C = I) vs one-step parity relation
    Y, Uin = simulate("disturbance"); rd = observer_res(Y, Uin, Ad)
    par1 = Y[1:] - Y[:-1] @ Ad.T - np.outer(Uin[:-1], Bd.ravel())
    print(f"deadbeat observer vs s=1 parity relation, max |diff| = {np.abs(rd[1:] - par1).max():.1e}")
    D = design(8)
    print(f"s=8: parity-space dim = {D['dim']}, disturbance-decoupled vectors = {D['ndec']}")
    table, keys = evaluate(D)
    print("\nWindow s = 8 (0.8 s). Entry: % of event-window samples above threshold / first-alarm delay")
    print(f"{'scenario':<13}" + "".join(f"{k:>16}" for k in keys))
    for scn, _, _ in SCN:
        row = ""
        for k in keys:
            p, d = table[(scn, k)]; row += f"{p:7.0f}% /{'   -  ' if d is None else f'{d:5.1f}s'}"
        print(f"{scn:<13}{row}")
    print("\nEffect of window length s (unit-norm parity vectors):")
    print(f"{'s':>3}{'win[s]':>7}{'bias gain par':>14}{'bias gain dec':>14}{'|v^T Hd| par':>13}{'|v^T Hd| dec':>13}{'vel-bias det par/dec':>22}")
    for s in (2, 4, 8, 12, 20):
        Ds = design(s); tb, _ = evaluate(Ds)
        print(f"{s:>3}{s*Ts:>7.1f}{Ds['g_par']:>14.2f}{Ds['g_dec']:>14.2f}{Ds['d_par']:>13.3f}{Ds['d_dec']:>13.1e}"
              f"{tb[('vel_bias','parity')][0]:>12.0f}% /{tb[('vel_bias','par-decoup')][0]:>4.0f}%")
```

**Output**

The output below was produced by executing the script with Python 3 and NumPy (SciPy available). Exact values depend on library versions and the random seed.

```plaintext
deadbeat observer vs s=1 parity relation, max |diff| = 1.7e-16
s=8: parity-space dim = 16, disturbance-decoupled vectors = 8

Window s = 8 (0.8 s). Entry: % of event-window samples above threshold / first-alarm delay
scenario             obs(0.8)       obs(0.95)          parity      par-decoup
disturbance       99% /  0.1s     99% /  0.1s     99% /  0.1s      0% /   -  
vel_bias          92% /  0.0s    100% /  0.0s    100% /  0.0s     98% /  0.2s
pos_bias         100% /  0.0s    100% /  0.0s     86% /  0.1s      4% /  0.0s

Effect of window length s (unit-norm parity vectors):
  s win[s]  bias gain par bias gain dec |v^T Hd| par |v^T Hd| dec  vel-bias det par/dec
  2    0.2          0.15          0.14        0.029      7.2e-18           3% /   4%
  4    0.4          0.34          0.31        0.034      2.3e-17          44% /  53%
  8    0.8          0.89          0.75        0.050      4.0e-17         100% /  98%
 12    1.2          1.68          1.25        0.068      1.4e-17         100% /  98%
 20    2.0          3.78          2.32        0.098      2.4e-17         100% /  98%
```

**Interpretation:**

- **Equivalence:** the deadbeat observer ($L = A_d$) and the one-step parity relation agree to about $10^{-16}$, confirming that the parity relation is the nilpotent-observer special case.
- **Parity space size:** with $m = 2$, $n = 2$, and $s = 8$ the parity space has dimension $(s+1)m - n = 16$. Because the disturbance enters through a column that does not affect the newest sample, $[H_o\ H_d]$ has rank 10, leaving 8 disturbance-decoupled parity vectors.
- **Unknown force:** all observers and the non-decoupled parity vector alarm on about 99% of the disturbance window, because an unmodelled force looks like a fault to any residual that is not decoupled from it. The decoupled parity vector produces no alarms. The residual sensitivity $v^T H_d$ confirms this: it is about $0.05$ for the non-decoupled vector and numerically zero ($\sim10^{-17}$) for the decoupled one.
- **Velocity-sensor bias:** all generators detect it. The decoupled vector still catches 98% of samples with a 0.2 s delay, because a velocity offset cannot be produced by any external force in steady state. The higher-pole observer (0.95, lower gain) is more sensitive than the 0.8 observer (92%), which absorbs part of the bias, illustrating the gain trade-off.
- **Position-sensor bias:** the decoupled parity vector essentially misses the persistent bias (4% of samples). In steady state a constant unknown force shifts only the position (by $d/4$) with zero velocity, which is the same signature as a position-sensor offset. Exact decoupling from $d$ therefore removes the ability to see faults whose signature coincides with the disturbance direction. The non-decoupled generators detect the position bias (86–100%) but cannot tell it from a real force. This is the central detectability-versus-robustness trade-off. The explanation relies on the model structure above, and different disturbance directions would change which faults are masked.
- **Window length:** with a 0.2 s window the response to a 0.1 offset is small relative to noise (3–4% detection), improving to about 50% at 0.4 s and saturating near 100% (98% for the decoupled vector) from 0.8 s. The fault gain grows with window length, while the disturbance sensitivity of the non-decoupled vector also grows, so window length should be chosen from required sensitivity, latency, and noise, not maximized blindly.
- **Statistical caveat:** the thresholds come from one healthy run of about 560 evaluated samples, so the 99.9th percentile is a rough estimate. Longer healthy data and repeated seeds are needed before relying on specific false alarm rates.

### Pitfalls and Best Practices

- **Check observability and the rank of $H_o$.** An unobservable state or a near-singular $H_o$ makes the parity space ill-defined or the observer unable to converge. Compute with SVD and a relative tolerance.
- **Tune the window or the gain against the dynamics.** Fast sampling relative to the process time constants requires longer parity windows, subsampling, or low-gain observers to see slow faults.
- **Do not decouple blindly.** Decoupling from a disturbance also removes sensitivity to any fault with a similar signature. Check the fault-to-residual map after designing the decoupling.
- **Verify the model on healthy data first.** Residual quality cannot exceed model quality. Test residual mean, variance, whiteness, and behaviour across operating modes.
- **Use consistent signals.** If the model uses the commanded input and the actuator degrades, the residual shows the fault. If the model uses a measured actuator output, the fault may be hidden.
- **Watch for fault masking by feedback and by adaptive observers.** Monitor controller outputs and, if used, estimated parameters.
- **Keep thresholds tied to a false-alarm requirement.** Re-estimate them after retuning, sensor replacement, or process changes, and validate them with long healthy data and injected faults.
- **Plan isolation early.** Ensure enough sensors and distinct signatures, or add residuals with different structure.
- **Handle transients.** De-weight or gate residuals during start-up, saturation, and mode switches, which violate the model assumptions.

**Key Points**

- Parity space methods eliminate the unknown state by projecting a window of inputs and outputs onto the left null space of the observability matrix $H_o$; the residual is $r_k = v^T(y_s - H_u u_s)$.
- Observer-based methods estimate the state recursively and use the output estimation error as the residual, with the gain $L$ controlling convergence, noise sensitivity, and fault sensitivity.
- Parity relations are a finite-memory special case of the general LTI residual generator, equivalent to an observer whose error dynamics are nilpotent (deadbeat), as the numerical check confirms.
- Disturbance decoupling is achieved with $v^T[H_o\ H_d] = 0$ in parity space or with an unknown input observer under rank and zero-stability conditions. It reduces robustness problems but can mask faults aligned with the disturbance direction.
- Kalman innovations give statistically well-founded residuals (chi-square tests) when noise statistics are known, and augmented observers estimate fault size as well as presence.
- Observer banks (DOS, GOS) and structured parity vectors provide isolation under a single-fault assumption.
- Window length (parity) and observer gain trade fault sensitivity against noise, disturbance sensitivity, and latency, and must be validated by fault injection and healthy-data tests.

**Conclusion**

Parity space and observer-based methods give two complementary views of the same idea: use a model to check whether recent signals are mutually consistent. Parity relations offer simplicity, finite memory, and clean recovery, while observers offer filtering, statistical tests, state and fault estimation, and flexible gain design. A practical CPS design chooses between them (or combines them) according to noise, available redundancy, computing resources, and the need for disturbance decoupling and isolation, and always checks the resulting fault sensitivity, since decoupling and gain choices change which faults remain visible.

**Related Topics**

- Residual evaluation and threshold design: CUSUM, GLR, SPRT, adaptive thresholds
- Unknown input observers and eigenstructure assignment for fault detection filters
- $H_\infty$ and $H_-$ fault detection filter design via LMIs
- Kalman filtering for diagnosis and innovation-based tests
- Fault estimation: augmented-state and sliding-mode observers
- Structural analysis and analytical redundancy relations for isolation
- Nonlinear and hybrid-system observers for diagnosis
- Data-driven parity methods (subspace identification, PCA/PLS residual spaces)
- Fault-tolerant control using fault estimates
- Cyber-attack detection and stealthy attacks on residual-based detectors
- Digital twin calibration and model maintenance for diagnosis
- Further reading: Chow and Willsky (analytical redundancy), Chen and Patton (robust model-based diagnosis), Ding (model-based fault diagnosis techniques), Frank (observer-based diagnosis)