## Self-Tuning Regulators

### Overview

A Self-Tuning Regulator (STR) is an adaptive control architecture that combines online **parameter estimation** of an unknown plant with **automatic controller design** based on those estimates, updated recursively at each sampling instant. STR is the canonical example of **indirect adaptive control**: rather than adjusting controller gains directly from a tracking error (as in Model Reference Adaptive Control), an STR first builds an estimated plant model, then computes controller parameters from that estimated model using a chosen design method (pole placement, minimum variance, LQG, etc.).

The term originates from the **certainty equivalence principle**: at each time step, the controller is designed *as if* the current parameter estimates were the true plant parameters, even though they are still converging.

### Architecture

```mermaid
flowchart LR
    R[Reference r] --> CD[Controller Design Block]
    CD -->|controller params| CTRL[Controller]
    CTRL -->|u| PLANT[Plant]
    PLANT -->|y| EST[Recursive Parameter Estimator]
    PLANT -->|y| OUT[Output]
    EST -->|plant param estimates theta_hat| CD
    CTRL -.->|u, y fed back| EST
```

Two loops operate at different conceptual timescales:

- **Inner loop (fast):** the ordinary feedback loop of controller and plant.
- **Outer loop (slow):** the estimation-and-design loop, which updates the controller's parameters based on the plant's estimated model.

This two-loop structure is why STR is sometimes described as adaptation with an explicit intermediate model, in contrast to MRAC's typically single-loop direct parameter update.

### Core Components

#### 1. Recursive Parameter Estimation

The plant is typically modeled in discrete-time ARX (AutoRegressive with eXogenous input) form:

$$y(k) = -a_1 y(k-1) - \cdots - a_n y(k-n) + b_1 u(k-1) + \cdots + b_m u(k-m) + e(k)$$

or compactly:

$$y(k) = \phi^T(k-1)\,\theta + e(k)$$

where $\phi(k-1)$ is the regressor vector of past inputs/outputs and $\theta = [a_1,\dots,a_n,b_1,\dots,b_m]^T$ is the unknown parameter vector.

**Recursive Least Squares (RLS)** is the most common estimator used in STR:

$$\hat{\theta}(k) = \hat{\theta}(k-1) + K(k)\left[y(k) - \phi^T(k-1)\hat{\theta}(k-1)\right]$$



$$K(k) = \frac{P(k-1)\phi(k-1)}{\lambda + \phi^T(k-1)P(k-1)\phi(k-1)}$$



$$P(k) = \frac{1}{\lambda}\left[P(k-1) - K(k)\phi^T(k-1)P(k-1)\right]$$

where $P(k)$ is the estimation error covariance matrix and $\lambda \in (0,1]$ is a **forgetting factor** that discounts old data, allowing the estimator to track slowly time-varying plant parameters.

**Key Points:**

- $\lambda = 1$ gives standard least squares with infinite memory (no forgetting).
- $\lambda < 1$ (typically 0.95–0.99) enables tracking of time-varying dynamics but increases estimate variance and risk of **covariance windup** if the input signal is not persistently exciting.
- $P(k)$ can grow unbounded in directions of the parameter space that are not excited by the input, a well-known failure mode requiring modifications such as directional forgetting.

#### 2. Controller Design Block

Once $\hat{\theta}(k)$ is available, a controller is synthesized using a chosen design method. Common choices:

- **Pole-placement STR:** solves a Diophantine equation to place closed-loop poles at desired locations given the estimated plant polynomial.
- **Minimum-variance STR:** minimizes the variance of the output error, originally developed by Åström and Wittenmark for stochastic disturbance rejection.
- **Generalized Minimum Variance (GMV) STR:** adds control-effort weighting to minimum-variance control to avoid excessive actuator activity.
- **LQG-based STR:** combines a Kalman filter with an LQR design computed from the estimated model.

### Explicit vs. Implicit STR

**Explicit STR:** the plant parameters are estimated directly, then a mapping (e.g., a Diophantine equation solve) converts them into controller parameters at each step. This design is conceptually transparent but requires solving the design equations online at every sample.

**Implicit STR:** the estimator is reparameterized to directly estimate the *controller* parameters (or a quantity closely related to them), bypassing the explicit plant-to-controller mapping step. This is computationally cheaper per iteration but less transparent, since the estimated quantities no longer correspond directly to physical plant parameters.

### Worked Example: Pole-Placement STR for a First-Order Plant

Consider an unknown discrete-time plant:

$$y(k) = -a\,y(k-1) + b\,u(k-1)$$

**Step 1 — Estimation:** At each sample, update $\hat{a}, \hat{b}$ using RLS with regressor $\phi(k-1) = [-y(k-1), u(k-1)]^T$.

**Step 2 — Controller design:** Choose a desired closed-loop pole $p_d$ (with $|p_d| < 1$ for discrete-time stability). Using a simple proportional-plus-reference control law $u(k) = \frac{1}{\hat{b}}\left[-\hat{a}_c\, y(k) + \gamma r(k)\right]$, select $\hat{a}_c$ so the closed-loop characteristic equation matches $z - p_d = 0$.

**Step 3 — Apply and repeat:** Apply $u(k)$, observe $y(k+1)$, update estimates, redesign, repeat every sample.

```python
import numpy as np

# --- Simulation of true (unknown to estimator) plant ---
a_true, b_true = -0.5, 1.0

# --- RLS estimator state ---
theta_hat = np.array([0.0, 0.0])  # [a_hat, b_hat]
P = np.eye(2) * 1000.0            # large initial covariance
lam = 0.98                        # forgetting factor

y_prev, u_prev = 0.0, 0.0
p_d = 0.3   # desired closed-loop pole

y_hist, u_hist = [0.0], [0.0]

for k in range(1, 200):
    r = 1.0  # step reference

    # Controller design using current estimates (certainty equivalence)
    a_hat, b_hat = theta_hat
    if abs(b_hat) < 1e-3:
        b_hat = 1e-3  # guard against division blow-up

    a_c = -p_d  # desired closed-loop pole placement target
    u = (1.0 / b_hat) * (-a_c * y_prev + r)

    # True plant response
    y = -a_true * y_prev + b_true * u

    # RLS update
    phi = np.array([-y_prev, u_prev])
    K = P @ phi / (lam + phi @ P @ phi)
    err = y - phi @ theta_hat
    theta_hat = theta_hat + K * err
    P = (P - np.outer(K, phi @ P)) / lam

    y_hist.append(y)
    u_hist.append(u)
    y_prev, u_prev = y, u

# theta_hat should converge toward [a_true, b_true] = [-0.5, 1.0]
```

**Output** [behavior may vary with initial covariance scaling, forgetting factor, and reference richness]: parameter estimates $\hat{a}, \hat{b}$ typically converge toward the true values within a few dozen samples for a persistently exciting reference such as a step or PRBS (pseudo-random binary sequence) signal; a constant zero input would leave the estimator unable to distinguish $a$ from $b$.

### Stability and Convergence Considerations

- **Certainty equivalence risk:** Because the controller is designed from estimates that are still converging, transient instability can occur if the design mapping is discontinuous or ill-conditioned near the current estimate (e.g., $\hat{b}$ passing near zero in the example above, which would cause the control law to demand unbounded input).
- **Persistent excitation:** As with MRAC, accurate parameter convergence (not just bounded tracking error) requires that the input signal be persistently exciting. In closed-loop self-tuning operation, the controller's own action can reduce excitation once tracking is good, which is a known self-limiting effect sometimes mitigated by injecting a small dither/probing signal.
- **Covariance resetting/bursting:** To combat covariance windup from lack of excitation, practical implementations often include periodic covariance resetting or bounding techniques.

### STR vs. MRAC

| Property | Self-Tuning Regulator | MRAC |
| --- | --- | --- |
| Adaptation target | Plant parameters, then controller derived | Controller parameters directly |
| Reference model required | No (though can incorporate one) | Yes, explicit |
| Typical formulation | Discrete-time, recursive estimation | Often continuous-time, Lyapunov-based |
| Design flexibility | High — any controller design method can plug into the estimated model | Constrained to the matching-condition structure |
| Stability proof style | Often stochastic/estimation-theoretic | Typically Lyapunov-based deterministic |

### Robotics & Automation Application

STR is commonly applied in robotics and process automation contexts such as:

- Adaptive joint-level control for robotic manipulators with unknown or slowly varying payload mass, where the estimator tracks changes in effective inertia between pick-and-place cycles.
- Adaptive vibration damping in flexible robotic arms, where structural resonance parameters can shift with arm configuration.
- Web tension control and other process-automation loops where plant time constants drift with material properties or operating conditions, and STR's discrete recursive structure fits naturally with digital control implementations running at fixed sample rates.

### Practical Implementation Considerations

- **Sampling rate:** STR is inherently a discrete-time design; sampling rate must be fast enough relative to plant dynamics for the ARX model structure to be a valid approximation.
- **Model order selection:** Choosing $n, m$ too low causes structural bias in estimates; too high increases estimator variance and computational cost. This is typically chosen via prior process knowledge or offline system identification trials.
- **Numerical robustness:** The $P(k)$ update is prone to numerical issues (loss of positive-definiteness) in long-running implementations; square-root or UD-factorization forms of RLS are often used in production systems for numerical robustness. [Inference — standard numerical-linear-algebra practice for RLS implementations, not universal to every STR deployment.]

### Related Topics

- Model Reference Adaptive Control (direct adaptive control comparison)
- Recursive Least Squares and Kalman Filtering
- Pole-Placement Control Design
- Minimum Variance Control (Åström–Wittenmark)
- System Identification (offline vs. online)
- Persistent Excitation Conditions
- Gain Scheduling
- Dual Control and the Exploration–Exploitation Tradeoff in Adaptive Systems