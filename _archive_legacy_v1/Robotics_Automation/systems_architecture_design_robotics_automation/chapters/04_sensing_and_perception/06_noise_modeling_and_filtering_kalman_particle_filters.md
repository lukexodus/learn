## Noise Modeling and Filtering (Kalman, Particle Filters)


### Definition and Scope

Noise modeling is the characterization of a system's random (stochastic) error processes — in both sensor measurements and the dynamic model of the system's own evolution — as formal probability distributions. Filtering is the recursive algorithmic process of using these noise models, together with incoming measurements, to maintain a best estimate of a system's true (hidden) state over time. Where calibration removes systematic error, filtering manages the residual random error that calibration cannot eliminate.

**Key Points**

- Filtering assumes a state-space formulation: a process model describing how the true state evolves, and a measurement model describing how noisy observations relate to that true state
- Noise is modeled at two distinct points: process noise (uncertainty in how the state evolves, e.g., unmodeled dynamics, disturbances) and measurement noise (uncertainty in sensor readings)
- The choice of filter (Kalman family vs. particle) is determined primarily by the linearity of the system and whether the state distribution can be reasonably approximated as unimodal Gaussian

---

### 1. State-Space Formulation

A general nonlinear discrete-time state-space system is written as:

$$x_k = f(x_{k-1}, u_k) + w_k, \qquad w_k \sim \mathcal{N}(0, Q_k)$$



$$z_k = h(x_k) + v_k, \qquad v_k \sim \mathcal{N}(0, R_k)$$

where $x_k$ is the (hidden) true state, $u_k$ is a known control input, $f(\cdot)$ is the process model, $w_k$ is process noise with covariance $Q_k$, $z_k$ is the measurement, $h(\cdot)$ is the measurement model, and $v_k$ is measurement noise with covariance $R_k$. Both $Q_k$ and $R_k$ are the formal noise models that filtering algorithms require as inputs — their accuracy directly determines filter performance, independent of which specific algorithm is used.

#### 1.1 Process Noise ($Q$)

Represents uncertainty in the process model itself: unmodeled dynamics, external disturbances, or simplifications made for tractability (e.g., assuming constant velocity between updates when true motion includes acceleration). A larger $Q$ tells the filter to trust the process model prediction less and weight incoming measurements more heavily.

#### 1.2 Measurement Noise ($R$)

Represents the sensor's intrinsic random error, typically derived from the sensor's datasheet specifications or empirical characterization (e.g., Allan Variance for IMUs, repeated static measurement for range sensors). A larger $R$ tells the filter to trust a given sensor's readings less relative to the model prediction or other sensors.

**Key Points**

- $Q$ and $R$ jointly determine the Kalman gain, which sets the relative weighting between prediction and measurement at every filter update
- Underestimating $Q$ causes the filter to become overconfident in its prediction and slow to respond to genuine state changes ("filter lag" or divergence under model mismatch)
- Overestimating $R$ causes the filter to under-trust good measurements; underestimating $R$ causes it to over-trust noisy ones, both degrading estimate quality

---

### 2. The Kalman Filter (Linear Case)

#### 2.1 Predict Step

$$\hat{x}_k^- = F_k \hat{x}_{k-1} + B_k u_k$$



$$P_k^- = F_k P_{k-1} F_k^T + Q_k$$

where $F_k$ is the linear state-transition matrix, $B_k$ maps control input to state, and $P_k^-$ is the predicted state covariance (uncertainty) propagated forward from the previous estimate's covariance $P_{k-1}$.

#### 2.2 Update Step

$$K_k = P_k^- H_k^T (H_k P_k^- H_k^T + R_k)^{-1}$$



$$\hat{x}_k = \hat{x}_k^- + K_k(z_k - H_k \hat{x}_k^-)$$



$$P_k = (I - K_k H_k) P_k^-$$

where $H_k$ is the linear measurement matrix, $K_k$ is the Kalman gain (the optimal weighting between prediction and measurement), and $(z_k - H_k\hat{x}_k^-)$ is the "innovation" — the discrepancy between the actual measurement and what the model predicted it would be.

Under the assumptions of linear $f, h$ and Gaussian $w_k, v_k$, the Kalman filter is the provably optimal (minimum mean-squared-error) linear estimator.

---

### 3. Nonlinear Extensions: EKF and UKF

#### 3.1 Extended Kalman Filter (EKF)

Since robotic process/measurement models ($f, h$) are almost always nonlinear (e.g., rotational kinematics, range-bearing measurement models), the EKF linearizes both around the current estimate using first-order Taylor expansion (Jacobian matrices):

$$F_k \approx \left.\frac{\partial f}{\partial x}\right|_{\hat{x}_{k-1}}, \qquad H_k \approx \left.\frac{\partial h}{\partial x}\right|_{\hat{x}_k^-}$$

These Jacobians replace $F_k, H_k$ in the standard KF predict/update equations. Linearization error grows with the degree of nonlinearity and the size of the state uncertainty, and can cause the filter to become inconsistent (overconfident) or diverge if the true state departs significantly from the linearization point.

#### 3.2 Unscented Kalman Filter (UKF)

Rather than linearizing the model, the UKF propagates a small deterministic set of "sigma points" — carefully chosen samples capturing the mean and covariance of the current state distribution — directly through the true nonlinear functions $f(\cdot)$ and $h(\cdot)$, then reconstructs the propagated mean and covariance from the transformed sigma points via the unscented transform. This captures nonlinear effects to (at least) second order without requiring analytic derivatives, generally improving accuracy over EKF for moderately nonlinear systems at a modest increase in computation (proportional to state dimension, since $2n+1$ sigma points are required for an $n$-dimensional state).

**Example**

A mobile robot's motion model, $x_{k} = x_{k-1} + v\cos(\theta)\Delta t$, is nonlinear in the heading angle $\theta$. An EKF linearizes this via the Jacobian $\partial f/\partial \theta = -v\sin(\theta)\Delta t$ evaluated at the current heading estimate; if the true heading uncertainty is large (e.g., immediately after a sharp, poorly-tracked turn), this single linearization point poorly represents the true nonlinear relationship, and a UKF's sigma-point propagation through the exact $\cos(\theta)$ function typically yields a more accurate covariance estimate under this condition.

---

### 4. Particle Filters

#### 4.1 Core Principle

Rather than assuming a Gaussian (or any parametric) form for the state distribution, particle filters represent it with a set of $N$ weighted discrete samples ("particles"), $\{x_k^{(i)}, w_k^{(i)}\}_{i=1}^{N}$, that collectively approximate $p(x_k \mid z_{1:k})$. This representation can capture arbitrary distribution shapes, including multi-modal distributions that a single Gaussian cannot represent.

#### 4.2 Sequential Importance Resampling (SIR)

The standard particle filter algorithm cycles through:

1. **Predict:** Propagate each particle through the (true, nonlinear) process model, optionally injecting process noise per-particle.
2. **Weight:** Update each particle's weight proportional to the measurement likelihood $p(z_k \mid x_k^{(i)})$ given the actual measurement.
3. **Resample:** Discard low-weight particles and duplicate high-weight ones, concentrating computational effort on the most probable regions of state space and preventing "particle degeneracy" (weight collapsing onto a single particle over successive iterations).

#### 4.3 Particle Depletion and Dimensionality

Particle filters suffer from the curse of dimensionality: the number of particles required to adequately represent a distribution grows rapidly (often considered to scale exponentially in the worst case) with state dimensionality, making naive particle filtering impractical for high-dimensional states (e.g., full 6-DOF pose plus velocity, bias terms). This is why particle filters in robotics are typically reserved for lower-dimensional, genuinely multi-modal problems (e.g., 2D/3D position-only global localization) rather than full high-dimensional state estimation. [Inference: practical particle count requirements are highly problem- and implementation-dependent]

#### 4.4 Monte Carlo Localization (MCL)

The canonical robotics application of particle filters: representing a mobile robot's pose (position + heading) as a particle cloud, initialized either with a known starting pose (particles clustered tightly) or with no prior knowledge (particles spread uniformly across the map, "global localization"). As the robot moves and receives sensor measurements (LIDAR scan matching against a known map), particles inconsistent with the observations are down-weighted and eliminated through resampling, and the particle cloud progressively converges — potentially collapsing from multiple competing hypotheses (e.g., ambiguous symmetric environments) down to a single dominant mode as disambiguating measurements arrive.

**Key Points**

- Particle filters' key advantage over the Kalman family is representing genuinely multi-modal or non-Gaussian distributions, such as global localization ambiguity in symmetric environments
- Resampling is essential to prevent particle degeneracy but introduces its own risk (particle impoverishment: loss of diversity when the same high-weight particles are repeatedly duplicated)
- Particle count is a direct compute/accuracy trade-off knob, unlike Kalman-family filters whose cost is fixed by state dimensionality alone

---

### 5. Filter Selection Criteria

| Criterion | Favors Kalman Family (EKF/UKF) | Favors Particle Filter |
| --- | --- | --- |
| System linearity | Mildly-to-moderately nonlinear | Highly nonlinear, no closed-form Jacobian needed |
| State distribution shape | Unimodal, well-approximated by Gaussian | Potentially multi-modal |
| State dimensionality | High-dimensional (tens of states) | Low-dimensional (few states) preferred |
| Computational budget | Fixed, predictable cost | Scales with particle count, tunable |
| Real-time embedded constraints | Well suited | Requires care in constrained environments |

---

### 6. Filtering Architecture Diagram

```mermaid
flowchart TD
    A[Prior State Estimate] --> B{Predict Step}
    B -->|Linear/Near-Linear| C[KF/EKF: Jacobian Linearization]
    B -->|Nonlinear, Unimodal| D[UKF: Sigma Point Propagation]
    B -->|Nonlinear, Multi-Modal| E[Particle Filter: Sample Propagation]
    F[New Sensor Measurement] --> G{Update Step}
    C --> G
    D --> G
    E --> G
    G -->|KF/EKF/UKF| H[Kalman Gain Weighted Correction]
    G -->|Particle Filter| I[Likelihood Weighting + Resampling]
    H --> J[Posterior State Estimate]
    I --> J
    J --> A
```

---

### 7. Gaussian vs. Multi-Modal Distribution Representation (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Kalman (Unimodal) vs Particle Filter (Multi-Modal) State Representation (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Unimodal vs Multi-Modal State Representation (svg_diagram)</text>

<text x="180" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Kalman Filter (Gaussian)</text>

<line x1="60" y1="180" x2="300" y2="180" stroke="`#666666`" stroke-width="1" />

<path d="M60,180 Q140,60 180,180 Q220,60 300,180" fill="none" stroke="`#1f6f9f`" stroke-width="2" />

<text x="180" y="200" font-size="11" text-anchor="middle" font-family="sans-serif">single mean + covariance</text>

<text x="520" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Particle Filter (Multi-Modal)</text>

<line x1="400" y1="180" x2="640" y2="180" stroke="`#666666`" stroke-width="1" />

<circle cx="440" cy="175" r="3" fill="`#d9534f`" /><circle cx="445" cy="170" r="3" fill="`#d9534f`" /><circle cx="435" cy="172" r="3" fill="`#d9534f`" /><circle cx="450" cy="176" r="3" fill="`#d9534f`" />

<circle cx="580" cy="175" r="3" fill="`#d9534f`" /><circle cx="585" cy="168" r="3" fill="`#d9534f`" /><circle cx="575" cy="171" r="3" fill="`#d9534f`" /><circle cx="590" cy="177" r="3" fill="`#d9534f`" /><circle cx="570" cy="176" r="3" fill="`#d9534f`" />

<text x="440" y="200" font-size="10" text-anchor="middle" font-family="sans-serif">hypothesis A</text>

<text x="580" y="200" font-size="10" text-anchor="middle" font-family="sans-serif">hypothesis B</text>

<text x="520" y="220" font-size="11" text-anchor="middle" font-family="sans-serif">weighted particle cloud</text>

<text x="350" y="270" font-size="12" text-anchor="middle" font-family="sans-serif">Gaussian filters cannot represent two simultaneous competing hypotheses; particle filters can</text>

</svg>

---

### 8. Practical Noise Model Tuning

- **Empirical Covariance Estimation:** $Q$ and $R$ are frequently initialized from datasheet specifications or Allan Variance analysis (for $R$) and refined through empirical tuning against ground-truth trajectories (for $Q$, which is harder to derive analytically since it represents model mismatch rather than a physical sensor property).
- **Innovation Consistency Checks:** A well-tuned filter's innovation sequence (measurement minus prediction) should be statistically consistent with its predicted covariance (e.g., via Normalized Innovation Squared, NIS, chi-squared testing); persistent inconsistency indicates mistuned $Q$/$R$ or unmodeled nonlinearity.
- **Adaptive Filtering:** Some implementations adjust $Q$ and/or $R$ online based on observed innovation statistics rather than using fixed values, improving robustness to time-varying noise conditions (e.g., $R$ increasing for a camera during motion blur) at the cost of additional implementation complexity. [Unverified: adaptive scheme effectiveness is highly implementation- and scenario-dependent]

**Conclusion**

Noise modeling formalizes a system's random uncertainty as process and measurement noise covariances, which every filtering algorithm — from the optimal linear Kalman filter through its nonlinear EKF/UKF extensions to the fully non-parametric particle filter — requires as input to produce a statistically meaningful state estimate. The Kalman family is preferred for computational efficiency under the assumption of unimodal, near-Gaussian state distributions, while particle filters trade computational cost for the ability to represent genuinely multi-modal ambiguity, making filter selection fundamentally a question of matching the estimator's representational assumptions to the true structure of the underlying estimation problem.

**Related Topics**

- Error-State Kalman Filter (ESKF) formulations for manifold-valued states
- Allan Variance-based derivation of IMU measurement noise covariance
- Normalized Innovation Squared (NIS) and filter consistency testing
- Monte Carlo Localization (MCL) and adaptive particle count (KLD-sampling)
- Factor graph / smoothing approaches as an alternative to recursive filtering
- Particle degeneracy, resampling strategies, and particle impoverishment mitigation
- Adaptive and robust Kalman filtering under time-varying or outlier-corrupted noise
- Multi-hypothesis tracking as a bridge between Gaussian and particle-based approaches