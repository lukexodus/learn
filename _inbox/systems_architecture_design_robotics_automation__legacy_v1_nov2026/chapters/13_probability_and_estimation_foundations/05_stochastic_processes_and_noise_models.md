## Stochastic Processes and Noise Models


### Overview

A **stochastic process** is a collection of random variables $\{X(t)\}_{t \in T}$ indexed by time (or space). Robots and automated systems are driven by such processes: sensor readings fluctuate, actuators deviate from commands, disturbances such as wind or terrain act unpredictably, and the states being estimated evolve under uncertainty. A **noise model** is a mathematical description of these random perturbations, and choosing it well is one of the most consequential decisions in the design of state estimators, controllers, and simulators.

**Key Points**

- A stochastic process is characterized by its finite-dimensional joint distributions, and in practice by its mean, autocovariance, and power spectral density (PSD).
- White noise is a convenient idealization; real sensors also exhibit colored noise, bias drift, quantization, and outliers.
- Estimators such as the Kalman filter assume specific noise structure (zero-mean, white, Gaussian, uncorrelated). Violating these assumptions degrades consistency.
- Noise parameters (variances, PSDs, correlation times) are identified from data, for example with Allan variance analysis for inertial sensors.
- Continuous-time noise intensities and discrete-time covariances are related by discretization formulas that depend on the sampling period.

### Foundations of Stochastic Processes

#### Classification

| Criterion | Categories |
| --- | --- |
| Time index | Discrete-time $X_k$ or continuous-time $X(t)$ |
| State space | Discrete (e.g., Markov chains for fault modes) or continuous |
| Dependence structure | Independent increments, Markov, martingale, general |
| Statistical stationarity | Strict-sense, wide-sense (WSS), non-stationary |

#### Moments and Correlation Functions

$$m_X(t) = \mathbb{E}[X(t)]$$



$$R_X(t_1, t_2) = \mathbb{E}[X(t_1)\,X(t_2)^\top] \quad \text{(autocorrelation)}$$



$$C_X(t_1, t_2) = \mathbb{E}\left[(X(t_1) - m_X(t_1))(X(t_2) - m_X(t_2))^\top\right] \quad \text{(autocovariance)}$$

#### Stationarity and Ergodicity

A process is **wide-sense stationary (WSS)** if its mean is constant and its autocovariance depends only on the lag $\tau = t_1 - t_2$:

$$C_X(t_1, t_2) = C_X(\tau)$$

A process is **ergodic** (in the mean) if time averages over one long realization converge to ensemble averages. Ergodicity is what justifies estimating noise statistics from a single recorded dataset, for instance a long static sensor log.

#### Power Spectral Density

For WSS processes, the **Wiener–Khinchin theorem** relates the PSD to the autocovariance:

$$S_X(\omega) = \int_{-\infty}^{\infty} C_X(\tau)\,e^{-j\omega\tau}\,d\tau, \qquad C_X(\tau) = \frac{1}{2\pi}\int_{-\infty}^{\infty} S_X(\omega)\,e^{j\omega\tau}\,d\omega$$

The PSD describes how noise power is distributed across frequency, which matters for filter design and for identifying dominant noise mechanisms.

**Linear system response**: if a WSS input with PSD $S_u(\omega)$ passes through a stable linear time-invariant system with frequency response $G(j\omega)$, the output PSD is

$$S_y(\omega) = |G(j\omega)|^2\,S_u(\omega)$$

### Core Stochastic Processes

#### White Noise

Discrete-time white noise $w_k$ satisfies:

$$\mathbb{E}[w_k] = 0, \qquad \mathbb{E}[w_k w_l^\top] = Q\,\delta_{kl}$$

Continuous-time white noise $w(t)$ is a generalized process (not a function in the ordinary sense) with a flat PSD:

$$\mathbb{E}[w(t)\,w(s)^\top] = Q_c\,\delta(t - s), \qquad S_w(\omega) = Q_c$$

Ideal continuous white noise has infinite variance, so it exists only as a modeling abstraction, and physical noise is band-limited.

#### Gaussian Processes and Gaussian White Noise

A process is **Gaussian** if every finite collection of samples is jointly Gaussian. Gaussian processes are fully specified by their mean and covariance function, and linear transformations of Gaussian processes remain Gaussian, which is the property that makes Kalman filtering exact for linear systems.

$$w_k \sim \mathcal{N}(0, Q)$$

#### Random Walk and Wiener Process (Brownian Motion)

The **Wiener process** $W(t)$ has $W(0) = 0$, independent Gaussian increments, and continuous (nowhere differentiable) paths:

$$W(t) - W(s) \sim \mathcal{N}(0, \sigma^2 (t - s)), \quad t > s$$

Its formal derivative is continuous-time white noise. The discrete **random walk** is its cumulative-sum counterpart:

$$x_{k+1} = x_k + w_k, \qquad w_k \sim \mathcal{N}(0, Q)$$



$$\text{Var}(x_k) = x_0\text{ term} + kQ \quad \Rightarrow \quad \text{variance grows linearly in time; the process is non-stationary}$$

The random walk is the standard model for **sensor bias drift** and for the position error accumulated by dead reckoning.

#### Gauss–Markov (Ornstein–Uhlenbeck) Process

A first-order Gauss–Markov process has exponentially decaying correlation and is the canonical *colored noise* model:

$$\dot{x}(t) = -\frac{1}{\tau}\,x(t) + w(t), \qquad w \sim \mathcal{N}(0, q_c)$$



$$C_x(\tau_\ell) = \sigma^2 e^{-|\tau_\ell|/\tau}, \qquad \sigma^2 = \frac{q_c\,\tau}{2}$$



$$S_x(\omega) = \frac{2\sigma^2/\tau}{\omega^2 + (1/\tau)^2}$$

Here $\tau$ is the correlation time. The discrete-time equivalent at sampling period $\Delta t$ is:

$$x_{k+1} = e^{-\Delta t/\tau}\,x_k + w_k, \qquad w_k \sim \mathcal{N}\left(0, \sigma^2\left(1 - e^{-2\Delta t/\tau}\right)\right)$$

As $\tau \to \infty$ the process approaches a random walk; as $\tau \to 0$ (with fixed $\sigma^2$) it approaches white noise. It is widely used for bias instability, wind gusts, GPS multipath errors, and slowly varying environmental disturbances.

#### Markov Chains

A discrete-state **Markov chain** satisfies $P(s_{k+1} \mid s_k, s_{k-1}, \dots) = P(s_{k+1} \mid s_k)$, described by a transition matrix $\Pi_{ij} = P(s_{k+1} = j \mid s_k = i)$. Markov chains model discrete regime switching such as sensor healthy/faulty modes, communication link up/down states, or interacting multiple model (IMM) filtering.

#### Poisson Process

A **Poisson process** counts events with rate $\lambda$; inter-arrival times are exponentially distributed:

$$P(N(t) = n) = \frac{(\lambda t)^n e^{-\lambda t}}{n!}$$

It models random discrete events such as dropped packets, photon or particle arrivals (shot noise), and random fault occurrences.

#### Colored Noise Taxonomy

| Noise type | PSD shape | Typical origin |
| --- | --- | --- |
| White | $S(f) \propto f^{0}$ | Thermal noise, angle/velocity random walk (inertial sensors) |
| Pink (flicker) | $S(f) \propto 1/f$ | Bias instability (flicker) in gyros, accelerometers, electronics |
| Brownian (red) | $S(f) \propto 1/f^{2}$ | Rate/acceleration random walk |
| Blue / violet | Increasing with $f$ | Quantization-related and dithered noise |

### Sensor Noise Models

A general additive sensor model is:

$$z_k = s\,h(x_k) + b_k + v_k$$

where $s$ is a scale factor, $b_k$ is a bias (constant, random walk, or Gauss–Markov), and $v_k$ is measurement noise.

| Noise/Error Source | Model | Notes |
| --- | --- | --- |
| Additive white Gaussian | $v_k \sim \mathcal{N}(0, R)$ | Default assumption in Kalman filtering |
| Constant bias (turn-on bias) | $b$ constant unknown | Estimated as a state or calibrated offline |
| Bias drift | $b_{k+1} = b_k + \eta_k$ (random walk) or Gauss–Markov | Requires online estimation for long missions |
| Scale-factor error | Multiplicative $(1 + \epsilon)$ | Common in wheel encoders and inertial sensors |
| Quantization | Uniform error, variance $\Delta^2/12$ | $\Delta$ = quantization step (ADC/encoder resolution) |
| Saturation / clipping | Nonlinear limit | Requires nonlinear or censored-data handling |
| Outliers | Heavy-tailed or mixture distribution | Multipath, false matches, spikes |
| Dropouts / latency | Bernoulli availability, delays | Network and bus effects |
| Range-dependent noise | $\sigma(r) = \sigma_0 + k r^2$ | Depth cameras, time-of-flight sensors |
| Poisson (shot) noise | Variance proportional to signal | Image sensors, photon counting |

#### Inertial Sensor (IMU) Noise Model

A common gyroscope model is:

$$\tilde{\omega}(t) = \omega(t) + b_g(t) + n_g(t), \qquad \dot{b}_g(t) = n_{bg}(t)$$

with $n_g$ white noise of continuous-time density $\sigma_g$ (unit: rad/s/$\sqrt{\text{Hz}}$) and $n_{bg}$ white noise of density $\sigma_{bg}$ that drives the bias random walk. Accelerometers follow the analogous form. Continuous-time densities convert to discrete-time standard deviations at sample period $\Delta t$:

$$\sigma_{g,d} = \frac{\sigma_g}{\sqrt{\Delta t}}, \qquad \sigma_{bg,d} = \sigma_{bg}\sqrt{\Delta t}$$

#### Allan Variance

The **Allan variance** characterizes noise types in a stationary sensor recording as a function of averaging time $\tau$. For cluster averages $\bar{\Omega}_k(\tau)$ of the output:

$$\sigma_A^2(\tau) = \frac{1}{2}\,\mathbb{E}\left[\left(\bar{\Omega}_{k+1}(\tau) - \bar{\Omega}_k(\tau)\right)^2\right]$$

On a log–log plot of $\sigma_A(\tau)$ versus $\tau$, different noise processes appear as distinct slopes:

| Noise process | Slope | Read-off |
| --- | --- | --- |
| Quantization noise | $-1$ | Amplitude at $\tau = \sqrt{3}$ |
| Angle/velocity random walk (white rate noise) | $-1/2$ | Value at $\tau = 1$ s gives the random-walk coefficient |
| Bias instability (flicker) | $0$ (flat minimum) | Minimum of the curve |
| Rate/acceleration random walk | $+1/2$ | Value at $\tau = 3$ s |
| Rate ramp | $+1$ | Deterministic drift |

Real curves overlap several regimes, so fitted coefficients are estimates that vary with dataset length and temperature.

### Process Noise in State-Space Models

#### Continuous-Time Model

$$\dot{x}(t) = F\,x(t) + G\,u(t) + L\,w(t), \qquad w \sim \mathcal{N}(0, Q_c\,\delta(t - s))$$

#### Discrete-Time Model

$$x_{k+1} = A\,x_k + B\,u_k + w_k, \qquad w_k \sim \mathcal{N}(0, Q_d)$$



$$z_k = H\,x_k + v_k, \qquad v_k \sim \mathcal{N}(0, R)$$

with the standard independence assumptions:

$$\mathbb{E}[w_k v_l^\top] = 0, \qquad \mathbb{E}[w_k w_l^\top] = Q_d\,\delta_{kl}, \qquad \mathbb{E}[v_k v_l^\top] = R\,\delta_{kl}$$

#### Discretization (Van Loan's Method)

With $A = e^{F\Delta t}$, the discrete process noise covariance is:

$$Q_d = \int_0^{\Delta t} e^{F s}\,L\,Q_c\,L^\top\,e^{F^\top s}\,ds$$

Van Loan's method computes $A$ and $Q_d$ together from a single matrix exponential:

$$M = \begin{bmatrix} -F & L Q_c L^\top \\ 0 & F^\top \end{bmatrix} \Delta t, \qquad e^{M} = \begin{bmatrix} \cdot & A^{-1}Q_d \\ 0 & A^\top \end{bmatrix}$$

so $Q_d = A \cdot (\text{upper-right block})$.

**Example: Constant-Velocity Model**

State $x = [p, v]^\top$ with acceleration modeled as white noise of intensity $q_c$:

$$F = \begin{bmatrix} 0 & 1 \\ 0 & 0 \end{bmatrix}, \quad L = \begin{bmatrix} 0 \\ 1 \end{bmatrix}$$



$$A = \begin{bmatrix} 1 & \Delta t \\ 0 & 1 \end{bmatrix}, \qquad Q_d = q_c \begin{bmatrix} \dfrac{\Delta t^3}{3} & \dfrac{\Delta t^2}{2} \\[6pt] \dfrac{\Delta t^2}{2} & \Delta t \end{bmatrix}$$

Note that $Q_d$ scales with $\Delta t$ in a state-dependent way, so covariance tuned at one sample rate does not carry over to another without re-deriving it.

**Example: Sensor Bias as an Augmented State**

Augment the state with a random-walk bias $b$:

$$\begin{bmatrix} x_{k+1} \\ b_{k+1} \end{bmatrix} = \begin{bmatrix} A & 0 \\ 0 & 1 \end{bmatrix}\begin{bmatrix} x_k \\ b_k \end{bmatrix} + \begin{bmatrix} w_k \\ \eta_k \end{bmatrix}, \qquad z_k = H x_k + b_k + v_k$$

The filter then estimates bias jointly with the state, provided the bias is observable from the available measurements.

```mermaid
flowchart LR
    W["Process noise w (white / colored)"] --> P["Plant dynamics<br/>x_{k+1} = A x_k + B u_k + w_k"]
    U["Control input u"] --> P
    P --> X["True state x"]
    X --> S["Sensor model<br/>z = H x + b + v"]
    BN["Bias drift n_b (random walk)"] --> S
    V["Measurement noise v"] --> S
    S --> Z["Measurement z"]
    Z --> E["State estimator<br/>(Kalman / particle / optimization)"]
    Q["Noise parameters Q, R"] --> E
    E --> XH["Estimate + covariance"]
```

### Propagation of Uncertainty

For the linear system $x_{k+1} = A x_k + w_k$, the state covariance $P_k = \text{Cov}(x_k)$ propagates as:

$$P_{k+1} = A P_k A^\top + Q_d$$

For a **stable** $A$ (all eigenvalues inside the unit circle), $P_k$ converges to the solution $P_\infty$ of the discrete Lyapunov equation:

$$P_\infty = A P_\infty A^\top + Q_d$$

For an **unstable or marginally stable** $A$ (e.g., integrators, random walks), $P_k$ grows without bound in open loop, which is why dead reckoning drifts and why external measurements are needed to bound the error.

For nonlinear dynamics $x_{k+1} = f(x_k) + w_k$, first-order propagation uses the Jacobian $F_k = \partial f / \partial x$:

$$P_{k+1} \approx F_k P_k F_k^\top + Q_d$$

This linearization is exact only for linear $f$; strong nonlinearity may need unscented or sampling-based propagation.

**Example: Odometry Error Growth**

A differential-drive robot integrates wheel encoder increments. If heading noise has variance $\sigma_\theta^2$ per step, heading variance after $k$ steps is $k\sigma_\theta^2$ and lateral position uncertainty grows faster than linearly because heading errors are integrated into position. The pose covariance therefore becomes elongated and banana-shaped in nonlinear cases.

### Estimating Noise Parameters from Data

| Method | Idea | Typical Use |
| --- | --- | --- |
| Static sample statistics | Compute mean, variance, and autocorrelation from a stationary log | Measurement noise $R$, bias offset |
| Allan variance | Log–log slope analysis over averaging time | IMU noise density and bias instability |
| Autocorrelation / PSD estimation | Sample autocovariance, Welch periodogram | Detecting color and correlation time |
| Maximum likelihood (with EM) | Maximize the likelihood of innovations over $Q, R$ | Offline tuning of filter covariances |
| Innovation-based adaptive estimation | Match filter innovation covariance to its theoretical value | Online adaptation of $R$ and $Q$ |
| Autocovariance least squares (ALS) | Fit $Q, R$ from innovation autocovariances | Data-driven covariance identification |

**Innovation consistency**: for a correctly tuned Kalman filter, the innovations $\nu_k = z_k - H\hat{x}_k^-$ are zero-mean, white, with covariance $S_k = H P_k^- H^\top + R$. The **normalized innovation squared (NIS)** should follow a chi-square distribution:

$$\epsilon_k = \nu_k^\top S_k^{-1} \nu_k \;\sim\; \chi^2_{m}$$

where $m$ is the measurement dimension. Persistent excursions above the confidence bounds indicate overconfidence (noise underestimated or model mismatch), while persistently low values indicate a conservative filter.

### Implementation Examples

#### Simulating Common Noise Processes

```python
import numpy as np

rng = np.random.default_rng(42)
dt, T = 0.01, 60.0
n = int(T / dt)

# White Gaussian noise
sigma_w = 0.05
white = rng.normal(0.0, sigma_w, n)

# Random walk (bias drift)
sigma_rw = 0.002
random_walk = np.cumsum(rng.normal(0.0, sigma_rw, n))

# First-order Gauss-Markov process
tau, sigma_gm = 20.0, 0.1
phi = np.exp(-dt / tau)
q_gm = sigma_gm**2 * (1.0 - phi**2)
gm = np.zeros(n)
for k in range(1, n):
    gm[k] = phi * gm[k - 1] + rng.normal(0.0, np.sqrt(q_gm))

# Composite sensor: truth + bias drift + colored error + white noise
truth = np.sin(0.2 * np.arange(n) * dt)
measured = truth + random_walk + gm + white
```

#### Discretizing Process Noise (Van Loan)

```python
import numpy as np
from scipy.linalg import expm

def van_loan(F, L, Qc, dt):
    n = F.shape[0]
    M = np.zeros((2 * n, 2 * n))
    M[:n, :n] = -F
    M[:n, n:] = L @ Qc @ L.T
    M[n:, n:] = F.T
    E = expm(M * dt)
    A = E[n:, n:].T                 # state transition matrix
    Qd = A @ E[:n, n:]              # discrete process noise covariance
    return A, Qd

F = np.array([[0.0, 1.0], [0.0, 0.0]])
L = np.array([[0.0], [1.0]])
Qc = np.array([[0.5]])
A, Qd = van_loan(F, L, Qc, dt=0.1)
print(A)
print(Qd)      # matches q_c * [[dt^3/3, dt^2/2],[dt^2/2, dt]]
```

#### Simplified Allan Deviation

```python
import numpy as np

def allan_deviation(data, fs, m_list):
    """Non-overlapping Allan deviation for cluster sizes m (samples)."""
    taus, adev = [], []
    for m in m_list:
        n_clusters = len(data) // m
        if n_clusters < 3:
            break
        means = data[: n_clusters * m].reshape(n_clusters, m).mean(axis=1)
        avar = 0.5 * np.mean(np.diff(means) ** 2)
        taus.append(m / fs)
        adev.append(np.sqrt(avar))
    return np.array(taus), np.array(adev)

# Usage: taus, adev = allan_deviation(gyro_static_log, fs=200.0,
#                                     m_list=np.unique(np.logspace(0, 4, 40).astype(int)))
```

#### NIS Consistency Check

```python
import numpy as np
from scipy.stats import chi2

def nis_consistency(nis_values, dim, alpha=0.05):
    lo, hi = chi2.ppf([alpha / 2, 1 - alpha / 2], df=dim)
    inside = np.mean((nis_values >= lo) & (nis_values <= hi))
    return inside      # ideally close to 1 - alpha for a well-tuned filter
```

### Architecture and Design Guidance

```mermaid
flowchart TD
    D["Raw sensor logs<br/>(static + dynamic)"] --> ID["Noise identification<br/>(stats, Allan variance, PSD)"]
    ID --> PM["Noise parameter store<br/>(versioned, per-sensor, per-temperature)"]
    PM --> F["Estimator configuration<br/>Q, R, bias models"]
    F --> RUN["Runtime estimator"]
    RUN --> MON["Consistency monitor<br/>(NIS, NEES, innovation whiteness)"]
    MON -->|"Inconsistent"| ADAPT["Retune / adapt / flag fault"]
    ADAPT --> PM
    MON -->|"Consistent"| OUT["Estimate + covariance to planner/controller"]
```

- Keep noise models **per sensor** and **parametric**, stored with metadata (sensor ID, temperature range, sampling rate, date) so that they can be revalidated.
- Express noise in **continuous-time densities** where possible, and derive discrete covariances from the actual timestamp deltas at runtime rather than hard-coding sample-rate-specific values.
- Publish covariance with every estimate so downstream modules can behave risk-aware.
- Simulate with the *same* noise models used by the estimator for baseline tests, then also with deliberately mismatched models (heavier tails, correlated noise, biases) to test robustness.

### Practical Considerations

**Non-Gaussian and Heavy-Tailed Noise**

- Real data often contain outliers (LiDAR multipath, GPS jumps, mismatched features). Gaussian likelihoods give outliers disproportionate influence. Remedies include innovation gating (chi-square tests), Student-t or Huber-type likelihoods, and mixture models.
- Non-Gaussian noise can be handled directly by particle filters and by robust optimization back ends.

**Correlated and Colored Noise**

- Treating correlated noise as white makes filters overconfident. Correct approaches include **state augmentation** (add a shaping-filter state such as a Gauss–Markov process) or **measurement differencing**.
- Correlation between process and measurement noise ($\mathbb{E}[w_k v_k^\top] \neq 0$) requires modified Kalman gain equations.

**Time-Varying and Non-Stationary Noise**

- Noise levels change with temperature, vibration, lighting, speed, and range. Options include lookup tables indexed by operating condition, heteroscedastic models, and adaptive covariance estimation. Stability of adaptive schemes is not guaranteed and should be validated.

**Timing Effects**

- Jitter, latency, and asynchronous sensors act as additional error sources: a timestamp error $\delta t$ on a signal with rate of change $\dot{z}$ produces an effective error of about $\dot{z}\,\delta t$. This error is state-dependent and not captured by additive white noise.

**Model Mismatch and Covariance Tuning**

- In practice, $Q$ often serves as a tuning knob absorbing unmodeled dynamics. Inflating $Q$ or $R$ improves robustness at the cost of accuracy (a more conservative filter). Tuning should be checked against consistency metrics, not just against estimation error on one dataset.

**Numerical Concerns**

- Covariance matrices must stay symmetric positive semi-definite. Use symmetrization, Joseph-form updates, or square-root filtering to prevent loss of positive definiteness.

### Common Pitfalls

- **Mixing continuous and discrete units**: continuous-time densities (e.g., rad/s/$\sqrt{\text{Hz}}$) and discrete-time standard deviations differ by factors of $\sqrt{\Delta t}$ and must not be interchanged.
- **Assuming white noise for a low-frequency-dominated sensor**: bias instability and drift dominate over long horizons even if short-term noise looks white.
- **Using the datasheet noise figure without verification**: datasheet values depend on bandwidth, temperature, and test conditions; they are typically starting points to be validated against data.
- **Ignoring quantization** in low-resolution encoders and ADCs, where noise is bounded and uniform rather than Gaussian.
- **Forgetting cross-correlation** introduced by shared clocks, shared power rails, or a common upstream processing step.
- **Double counting**: feeding the same noisy information to the estimator through multiple paths and treating each as independent.
- **Over-trusting Gaussian tails** for safety-critical rare-event reasoning, where heavy-tailed behavior can dominate.
- **Confusing variance growth with stationarity**: a random walk has increasing variance and does not admit a stationary distribution.

### Conclusion

Stochastic processes give a rigorous language for describing how uncertainty evolves in time, and noise models translate physical error sources into parameters an estimator can use. The core toolbox consists of white noise, the Wiener process and random walk, Gauss–Markov processes, Markov chains, and Poisson processes, combined with sensor-specific bias, scale, quantization, and outlier models. Correct discretization, data-driven parameter identification (static statistics, PSD, Allan variance), and continuous consistency monitoring (NIS/NEES) are what make a noise model trustworthy in practice. Suitability of any assumed model depends on the sensor, operating conditions, and the intended estimator, and should be validated empirically.

**Related Topics**

- Kalman Filter and Covariance Propagation
- Allan Variance and IMU Calibration
- Sensor Models and Measurement Likelihoods
- Motion Models and Odometry Uncertainty
- Robust Estimation and Outlier Rejection
- Hidden Markov Models and Interacting Multiple Model Filters
- Stochastic Differential Equations and Itô Calculus
- Gaussian Process Regression
- Filter Consistency Testing (NEES/NIS)
- Adaptive and Covariance-Estimating Filters