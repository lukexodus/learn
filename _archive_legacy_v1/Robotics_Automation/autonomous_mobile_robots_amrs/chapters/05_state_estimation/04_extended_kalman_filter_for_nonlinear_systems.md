## Extended Kalman Filter for Nonlinear Systems

### Overview

The Extended Kalman Filter (EKF) is the most widely used adaptation of the Kalman filter for systems whose motion or measurement models are non-linear — which describes nearly every real-world Autonomous Mobile Robot (AMR) system, since motion models involving heading (orientation) inherently include trigonometric, non-linear terms. Rather than requiring a linear system as the standard Kalman filter does, the EKF approximates non-linearity by linearizing the system's motion and measurement functions around the current state estimate at each timestep, using a first-order Taylor series expansion. This makes the EKF the default choice for real-time AMR localization and sensor fusion, implemented widely in tools such as ROS's `robot_localization` package.

### The Core Problem: Non-Linear Dynamics

A general non-linear system is described by:

$$x_k = f(x_{k-1}, u_{k-1}) + w_{k-1}$$



$$z_k = h(x_k) + v_k$$

Where $f(\cdot)$ is a (possibly non-linear) state transition function, $h(\cdot)$ is a (possibly non-linear) measurement function, and $w_{k-1}$, $v_k$ are zero-mean Gaussian process and measurement noise respectively. Unlike the standard Kalman filter's matrix multiplications ($A x$, $H x$), a non-linear $f$ or $h$ cannot be directly propagated through the standard Kalman covariance equations, since those equations rely on the algebraic properties of linear transformations.

**Key Points**

- A canonical example for AMRs: the differential-drive motion model $x_{k+1} = x_k + v\Delta t \cos(\theta_k)$ involves $\cos(\theta_k)$, a non-linear function of the state — making the vanilla Kalman filter inapplicable without modification.
- The EKF's solution is to *linearize* $f$ and $h$ around the current best estimate at each timestep, rather than attempting to solve the fully non-linear propagation exactly.

### Linearization via Jacobian Matrices

The EKF replaces the constant matrices $A$ and $H$ from the standard Kalman filter with Jacobian matrices — matrices of partial derivatives — evaluated at the current state estimate:

$$F_k = \frac{\partial f}{\partial x}\bigg|_{x_{k-1}, u_{k-1}}, \qquad H_k = \frac{\partial h}{\partial x}\bigg|_{x_k^-}$$

These Jacobians represent the best local *linear approximation* of the non-linear functions at the current operating point, analogous to how a tangent line locally approximates a curve. The key insight is that while $f$ and $h$ themselves are non-linear, their local linear approximation is sufficiently accurate over a single small timestep, provided the system does not change too abruptly relative to the discretization interval.

### The EKF Predict-Update Cycle

```mermaid
flowchart TD
    A["Previous State Estimate<br/>x_k-1, P_k-1"] --> B["Predict: Apply nonlinear<br/>motion model f(x,u)"]
    B --> C["Predicted State x_k^-"]
    A --> D["Compute Jacobian F_k<br/>of f() at x_k-1"]
    D --> E["Propagate Covariance<br/>P_k^- = Fk Pk-1 Fk^T + Q"]
    F["New Measurement z_k"] --> G["Compute Jacobian H_k<br/>of h() at x_k^-"]
    C --> H["Predicted Measurement<br/>h(x_k^-)"]
    H --> I["Innovation:<br/>y_k = z_k - h(x_k^-)"]
    G --> J["Compute Kalman Gain K_k"]
    E --> J
    I --> K["Update State:<br/>x_k = x_k^- + K_k y_k"]
    J --> K
    K --> L["Update Covariance:<br/>P_k = (I - K_k H_k) P_k^-"]
```

#### Prediction Step

$$x_k^- = f(x_{k-1}, u_{k-1})$$



$$P_k^- = F_k P_{k-1} F_k^T + Q$$

The state itself is propagated using the *full, non-linear* function $f$ (no approximation needed here, since this is a direct forward simulation) — it is only the *covariance* propagation that requires the linearized Jacobian $F_k$, since covariance propagation fundamentally relies on the linear-algebra structure of matrix transformations.

#### Update Step

$$K_k = P_k^- H_k^T (H_k P_k^- H_k^T + R)^{-1}$$



$$x_k = x_k^- + K_k (z_k - h(x_k^-))$$



$$P_k = (I - K_k H_k) P_k^-$$

Similarly, the innovation term $z_k - h(x_k^-)$ uses the full non-linear measurement function $h$, while the Kalman gain calculation (which depends on covariance propagation) uses the linearized Jacobian $H_k$.

### Worked Example: Differential-Drive EKF Jacobian

Consider the standard differential-drive motion model with state $x = [x, y, \theta]^T$, control input $u = [v, \omega]^T$ (linear and angular velocity), and timestep $\Delta t$:

$$f(x, u) = \begin{bmatrix} x + v\Delta t \cos\theta \\ y + v\Delta t \sin\theta \\ \theta + \omega\Delta t \end{bmatrix}$$

The Jacobian $F_k = \frac{\partial f}{\partial x}$ is computed by differentiating each row with respect to each state variable:

$$F_k = \begin{bmatrix} 1 & 0 & -v\Delta t \sin\theta \\ 0 & 1 & v\Delta t \cos\theta \\ 0 & 0 & 1 \end{bmatrix}$$

Note that the only non-linear (state-dependent) terms appear in the third column, reflecting how a change in heading $\theta$ affects the projected $x$ and $y$ displacement — this is precisely the heading-position coupling responsible for dead-reckoning error propagation. This Jacobian must be recomputed at every timestep using the *current* estimate of $\theta$, since the linearization point changes as the robot moves.

### Comparison: Kalman Filter vs. EKF

| Property | Standard Kalman Filter | Extended Kalman Filter |
| --- | --- | --- |
| Motion/measurement model | Must be linear | Can be non-linear |
| Linearization | Not needed | Required (Jacobians) at each step |
| Optimality guarantee | Provably optimal (linear-Gaussian case) | No optimality guarantee; approximation quality depends on non-linearity severity |
| Computational cost | Lower | Slightly higher (Jacobian computation) |
| Common AMR use | Rare (few truly linear robot models) | Very common (pose/velocity fusion, EKF-SLAM) |

### Sources of EKF Approximation Error

**Key Points**

- **Linearization error**: because the EKF uses only a first-order (linear) approximation of $f$ and $h$, any higher-order curvature in the true non-linear function is discarded, introducing approximation error that grows with the degree of non-linearity and the size of the timestep/uncertainty region being linearized over.
- **Large uncertainty regions**: if the state covariance $P_k$ is large (high uncertainty), the linearization — accurate only very close to the current estimate — may poorly represent the true non-linear behavior across the full spread of plausible states, since the tangent-line approximation degrades farther from the linearization point.
- **Consistency**: an EKF that systematically underestimates its own uncertainty (due to linearization error) is termed "inconsistent" — its reported covariance no longer accurately reflects true estimation error, which can cause the filter to overtrust its own state estimate. [Inference] The degree of inconsistency in practice depends heavily on the specific non-linearity and operating regime, and is often assessed empirically via consistency checks (e.g., Normalized Estimation Error Squared, NEES) against ground truth.

### When EKF Linearization Struggles

- **Highly non-linear dynamics over large timesteps**: low control-loop update rates relative to the rate of state change increase linearization error, since the tangent-line approximation is being extrapolated over a larger effective step.
- **Sharp turns or aggressive maneuvers**: rapid heading changes exercise the non-linear $\cos\theta$/$\sin\theta$ terms more strongly, increasing the mismatch between the true non-linear trajectory and its linear approximation.
- **Multi-modal or highly uncertain initial states**: since the EKF represents the state as a single Gaussian, it cannot represent genuinely ambiguous situations (e.g., global localization with multiple plausible robot poses) — this is a fundamental limitation, not merely an approximation-quality issue, and typically necessitates a particle filter instead for that specific problem class.

### Alternatives When EKF Linearization Is Insufficient

| Alternative | Approach | Tradeoff |
| --- | --- | --- |
| Unscented Kalman Filter (UKF) | Propagates deterministically chosen sigma points through the true non-linear function rather than linearizing | Better accuracy for strongly non-linear systems; moderately higher computational cost |
| Particle Filter | Represents the state distribution via weighted random samples, avoiding linearization entirely | Handles multi-modal distributions and arbitrary non-linearity; computational cost scales with particle count |
| Iterated EKF (IEKF) | Re-linearizes iteratively around the updated state estimate within a single timestep, rather than only at the prior estimate | Improves accuracy for cases with significant non-linearity within the update step; added computation per timestep |

### Practical Implementation Considerations

- **Analytical vs. numerical Jacobians**: Jacobians can be derived analytically (as in the differential-drive example above) for maximum computational efficiency, or approximated numerically via finite differences when an analytical derivative is impractical to derive — at the cost of additional computation and potential numerical sensitivity.
- **Jacobian correctness verification**: since an incorrectly derived Jacobian is a common and subtle bug source, comparing analytically derived Jacobians against numerically computed finite-difference approximations during development is a standard debugging practice.
- **Numerical stability**: repeated matrix operations (particularly matrix inversion in the Kalman gain calculation) can accumulate floating-point error over long runtimes; alternative numerically stable formulations (e.g., the Joseph form covariance update, or square-root filtering) are sometimes used in safety-critical or long-duration deployments to mitigate this.
- **Multi-sensor EKF fusion**: in practice, AMR EKF implementations (e.g., `robot_localization`) typically support fusing multiple asynchronous sensor sources (odometry, IMU, GNSS) by running the prediction step continuously and applying the update step whenever a new measurement of any type arrives, each with its own measurement function $h$ and Jacobian $H$.

### Common Pitfalls

- **Incorrect Jacobian derivation**: an algebra error in computing $F_k$ or $H_k$ is one of the most common EKF implementation bugs, often producing subtly wrong (rather than obviously broken) filter behavior.
- **Re-using a stale linearization point**: failing to recompute the Jacobian at the *current* state estimate (instead reusing an earlier linearization) introduces unnecessary additional approximation error.
- **Applying EKF to problems requiring multi-modal representation**: attempting to use an EKF for genuinely ambiguous global localization problems, where a particle filter's multi-hypothesis representation is fundamentally better suited.
- **Ignoring linearization error in highly dynamic maneuvers**: assuming EKF accuracy remains constant regardless of maneuver aggressiveness, when in fact rapid heading changes or high angular velocities increase linearization error relative to slower, gentler motion.

**Related Topics**

- Kalman filter fundamentals
- Unscented Kalman Filter (UKF)
- Particle filters and Monte Carlo Localization (MCL)
- EKF-SLAM
- Sensor fusion principles
- Error propagation in dead reckoning
- Jacobian matrices and linearization techniques