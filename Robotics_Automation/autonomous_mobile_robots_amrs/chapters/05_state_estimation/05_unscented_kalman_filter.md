## Unscented Kalman Filter

### Overview

The Unscented Kalman Filter (UKF) is a non-linear state estimation algorithm that addresses a core limitation of the Extended Kalman Filter (EKF): rather than approximating a system's non-linear dynamics through first-order Taylor-series linearization (via Jacobian matrices), the UKF propagates a small, deterministically chosen set of sample points — called sigma points — directly through the true, unmodified non-linear functions. This approach, built on the Unscented Transform, generally captures the mean and covariance of a non-linearly transformed distribution more accurately than EKF linearization, particularly for systems with strong non-linearity, while avoiding the need to derive analytical Jacobian matrices at all.

### Motivation: The Limitation the UKF Solves

The EKF linearizes non-linear functions $f(x)$ and $h(x)$ around a single point (the current state estimate), discarding higher-order curvature information. For strongly non-linear systems, or when uncertainty (covariance) is large relative to the scale of non-linearity, this linear approximation can introduce significant estimation error and cause the filter to become inconsistent — reporting a covariance that no longer accurately reflects true estimation uncertainty.

**Key Points**

- The UKF operates on the underlying insight that it is generally easier to approximate a probability distribution well than it is to approximate an arbitrary non-linear function well.
- Rather than linearizing $f$ or $h$, the UKF selects a small set of representative points (sigma points) that capture the mean and covariance of the current state distribution, passes each one through the *true* non-linear function unchanged, and then reconstructs the mean and covariance of the transformed set.
- This sidesteps the need to compute Jacobian matrices entirely, simplifying implementation for systems with complex or difficult-to-differentiate motion/measurement models.

### The Unscented Transform

The core mathematical tool underlying the UKF is the Unscented Transform, which propagates a Gaussian distribution through a non-linear function via a specific set of sample points rather than linearization.

#### Sigma Point Selection

For a state vector of dimension $n$, the UKF generates $2n + 1$ sigma points, symmetrically distributed around the current mean estimate $\hat{x}$ according to the current covariance $P$:

$$\chi_0 = \hat{x}$$



$$\chi_i = \hat{x} + \left(\sqrt{(n+\lambda)P}\right)_i, \quad i = 1, \ldots, n$$



$$\chi_i = \hat{x} - \left(\sqrt{(n+\lambda)P}\right)_{i-n}, \quad i = n+1, \ldots, 2n$$

Where $\lambda$ is a scaling parameter controlling the spread of sigma points around the mean, and $\left(\sqrt{(n+\lambda)P}\right)_i$ denotes the $i$-th column of the matrix square root of $(n+\lambda)P$ (typically computed via Cholesky decomposition).

Each sigma point is also assigned a pair of weights — one for reconstructing the mean ($W_i^{(m)}$) and one for reconstructing the covariance ($W_i^{(c)}$) — chosen such that the weighted sigma points exactly reproduce the original mean and covariance before any non-linear transformation is applied.

#### Propagation and Reconstruction

```mermaid
flowchart TD
    A["Current State Estimate<br/>mean x_hat, covariance P"] --> B["Generate 2n+1<br/>Sigma Points"]
    B --> C["Pass EACH Sigma Point<br/>through TRUE nonlinear f(x)"]
    C --> D["Transformed<br/>Sigma Points"]
    D --> E["Reconstruct Predicted<br/>Mean (weighted average)"]
    D --> F["Reconstruct Predicted<br/>Covariance (weighted)"]
    E --> G["Predicted State x_k^-"]
    F --> H["Predicted Covariance P_k^-"]
```

Each sigma point $\chi_i$ is individually passed through the true non-linear function $f(\chi_i)$ (no approximation applied here), producing a transformed set $\mathcal{Y}_i = f(\chi_i)$. The predicted mean and covariance are then reconstructed as weighted combinations of these transformed points:

$$\hat{x}_k^- = \sum_{i=0}^{2n} W_i^{(m)} \mathcal{Y}_i$$



$$P_k^- = \sum_{i=0}^{2n} W_i^{(c)} (\mathcal{Y}_i - \hat{x}_k^-)(\mathcal{Y}_i - \hat{x}_k^-)^T + Q$$

Because each sigma point is propagated through the *exact* non-linear function rather than a linear approximation, the UKF captures the effects of non-linearity up to (at least) second-order accuracy in the Taylor expansion sense, compared to the EKF's first-order accuracy — a property often summarized by noting the UKF is accurate to the third order for Gaussian inputs, versus first order for the EKF.

### UKF Predict-Update Cycle

#### Prediction Step

1. Generate sigma points from the current state estimate and covariance.
2. Propagate each sigma point through the non-linear motion model $f(\chi_i, u)$.
3. Reconstruct the predicted mean $\hat{x}_k^-$ and covariance $P_k^-$ from the transformed sigma points, adding process noise $Q$.

#### Update Step

1. Propagate the *predicted* sigma points through the non-linear measurement model $h(\chi_i)$ to obtain predicted measurement sigma points.
2. Reconstruct the predicted measurement mean $\hat{z}_k^-$ and its covariance $S_k$ (including measurement noise $R$) from these transformed points.
3. Compute the cross-covariance between the state and measurement sigma points, then compute the Kalman gain and apply the standard Kalman update using the actual measurement:

$$K_k = P_{xz} S_k^{-1}$$



$$\hat{x}_k = \hat{x}_k^- + K_k(z_k - \hat{z}_k^-)$$



$$P_k = P_k^- - K_k S_k K_k^T$$

Note that this final update step retains the same general Kalman-gain structure as the standard Kalman filter and EKF — the UKF's distinguishing contribution lies entirely in *how* the predicted mean, covariance, and cross-covariance are computed (via sigma-point propagation) rather than in the fundamental update mechanism itself.

### Comparison: EKF vs. UKF

| Property | Extended Kalman Filter (EKF) | Unscented Kalman Filter (UKF) |
| --- | --- | --- |
| Non-linearity handling | First-order linearization (Jacobian) | Sigma-point propagation through true function |
| Jacobian required | Yes | No |
| Accuracy for strong non-linearity | Degrades with increasing non-linearity | Generally more accurate; captures higher-order effects |
| Computational cost | Lower | Moderate (must propagate $2n+1$ points, plus matrix square root) |
| Implementation complexity | Requires deriving analytical Jacobians | Requires only the forward functions $f$ and $h$ themselves |
| Consistency (reported vs. true uncertainty) | Can become inconsistent under strong non-linearity | Generally better calibrated uncertainty estimates |

### Tuning Parameters

The UKF introduces a small number of tuning parameters controlling sigma point spread and weighting, commonly denoted $\alpha$, $\beta$, and $\kappa$ in the widely used scaled unscented transform formulation:

| Parameter | Role |
| --- | --- |
| $\alpha$ | Controls the spread of sigma points around the mean; typically a small positive value (e.g., $10^{-3}$ to $1$) |
| $\beta$ | Incorporates prior knowledge of the distribution shape; $\beta = 2$ is optimal for Gaussian distributions |
| $\kappa$ | A secondary scaling parameter, often set to $0$ or $3-n$ depending on convention |

[Inference] Appropriate values for these parameters can be somewhat problem-dependent, and while commonly cited defaults (e.g., $\alpha = 10^{-3}$, $\beta = 2$, $\kappa = 0$) work well for many systems, empirical tuning against representative test data is often advisable for a specific AMR platform's motion and sensor models.

### When to Choose UKF Over EKF

**Key Points**

- **Strongly non-linear systems**: when the motion or measurement model has significant curvature relative to the scale of state uncertainty, the UKF's higher-order accuracy provides a meaningful improvement over EKF linearization.
- **Difficult-to-differentiate models**: when analytically deriving a Jacobian is impractical or error-prone (e.g., complex sensor models, or models involving lookup tables or non-differentiable operations), the UKF's derivative-free approach avoids this implementation burden entirely.
- **Better calibrated uncertainty**: applications where the filter's *reported* covariance must accurately reflect true uncertainty (e.g., for downstream decision-making that relies on confidence bounds) benefit from the UKF's generally better consistency properties.
- Conversely, for mildly non-linear systems with well-characterized, easily differentiable models and tight computational budgets (e.g., high-frequency embedded fusion loops), the EKF's lower computational cost often makes it the more practical choice, since the accuracy improvement from the UKF may be marginal for such systems.

### Practical Implementation Considerations

- **Matrix square root computation**: the sigma point generation step requires computing $\sqrt{(n+\lambda)P}$, typically via Cholesky decomposition; this requires $P$ to remain positive semi-definite throughout operation, and numerical safeguards (e.g., enforcing symmetry, adding small regularization terms) are commonly used to maintain numerical stability over long runtimes.
- **State dimension scaling**: since sigma point count scales as $2n+1$, computational cost grows with state dimensionality; for AMR systems with modest state vectors (pose, velocity, occasionally sensor biases), this is generally manageable, but very high-dimensional state spaces (e.g., full SLAM state vectors including many landmarks) can make the UKF considerably more expensive than sparse EKF-based or factor-graph-based alternatives.
- **Angle wraparound handling**: as with the EKF, state variables representing angles (heading) require careful handling during mean/covariance reconstruction to correctly account for angular wraparound (e.g., averaging $359°$ and $1°$ should yield $0°$, not $180°$), since naive arithmetic averaging of sigma points does not respect this periodicity.

### Common Pitfalls

- **Incorrect sigma point weighting**: an error in computing the mean/covariance weights $W_i^{(m)}$, $W_i^{(c)}$ produces a subtly biased or overconfident filter, similar in symptom to a Jacobian error in the EKF.
- **Numerical instability in matrix square root**: an ill-conditioned or nearly singular covariance matrix can cause the Cholesky decomposition to fail or produce numerically unstable sigma points; regularization or covariance conditioning safeguards are commonly needed in long-running implementations.
- **Assuming UKF is always superior**: while the UKF generally provides better accuracy for non-linear systems, its added computational cost is not always justified for mildly non-linear or well-characterized systems where the simpler and cheaper EKF performs adequately.
- **Neglecting angle wraparound in mean computation**: applying naive linear averaging to angular sigma points without wraparound correction introduces significant, hard-to-diagnose heading estimation errors.

**Related Topics**

- Extended Kalman Filter (EKF) for nonlinear systems
- Kalman filter fundamentals
- Particle filters and Monte Carlo Localization (MCL)
- Sensor fusion principles
- Cholesky decomposition and numerical linear algebra
- Sensor noise characterization