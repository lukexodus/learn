## Unscented Kalman Filter


### Overview

The Unscented Kalman Filter (UKF) is a nonlinear extension of the Kalman filter that avoids explicit Jacobian linearization by instead propagating a small, deterministically chosen set of sample points — **sigma points** — through the true nonlinear process and measurement functions, then reconstructing a Gaussian approximation of the resulting mean and covariance from the transformed points. It addresses two practical limitations of the Extended Kalman Filter (EKF): the need to derive and compute analytic Jacobians, and the first-order linearization error the EKF incurs under strong nonlinearity.

### Motivation: The Limits of Linearization

**Key Points**

- The EKF approximates a nonlinear function by its first-order Taylor expansion around the current estimate, which is accurate only locally and can introduce significant bias and covariance error when the function is strongly curved over the range of current uncertainty, or when the estimate is far from the true state.
- The **unscented transform**, the mathematical core of the UKF, is built on the observation that it is generally easier to approximate a probability distribution with a small set of representative points than it is to approximate an arbitrary nonlinear function analytically — propagating those points through the *exact* nonlinear function and then fitting a Gaussian to the transformed points captures the true mean and covariance to higher order (typically at least second-order accuracy for the mean, versus the EKF's first-order accuracy) without requiring any derivatives. [Inference: exact order of accuracy achieved depends on sigma-point parameter tuning and the specific nonlinearity; second-order accuracy is the commonly cited general result.]

### The Unscented Transform

Given a state estimate $\hat{x}$ (dimension $n$) with covariance $P$, the unscented transform generates a set of $2n+1$ sigma points:

$$\mathcal{X}_0 = \hat{x}$$



$$\mathcal{X}_i = \hat{x} + \left(\sqrt{(n+\lambda)P}\right)_i, \quad i = 1, \ldots, n$$



$$\mathcal{X}_i = \hat{x} - \left(\sqrt{(n+\lambda)P}\right)_{i-n}, \quad i = n+1, \ldots, 2n$$

where $\left(\sqrt{(n+\lambda)P}\right)_i$ denotes the $i$-th column of the matrix square root (typically computed via Cholesky decomposition), and $\lambda$ is a scaling parameter (commonly $\lambda = \alpha^2(n+\kappa) - n$, with tunable parameters $\alpha$, $\kappa$ controlling sigma-point spread).

**Associated weights** for reconstructing the mean and covariance:

$$W_0^{(m)} = \frac{\lambda}{n+\lambda}, \qquad W_0^{(c)} = \frac{\lambda}{n+\lambda} + (1 - \alpha^2 + \beta)$$



$$W_i^{(m)} = W_i^{(c)} = \frac{1}{2(n+\lambda)}, \quad i = 1, \ldots, 2n$$

where $\beta$ incorporates prior knowledge about the distribution shape ($\beta = 2$ is optimal for Gaussian distributions, a commonly used default).

**Key Points**

- The $2n+1$ sigma points are chosen specifically so their sample mean and covariance *exactly* match $\hat{x}$ and $P$ before any nonlinear transformation — the approximation error is introduced only when these points are passed through the nonlinear function, not in the point-selection step itself.
- Unlike Monte Carlo/particle-filter sampling (which uses many random samples), sigma points are a small, deterministic, minimal set — this is what keeps UKF computational cost close to (though somewhat higher than) the EKF, rather than approaching the much larger sample counts particle filters typically require.

### UKF Recursive Cycle

```mermaid
flowchart TD
    A["Posterior at k-1: x_hat(k-1), P(k-1)"] --> B[Generate Sigma Points from mean and covariance]
    B --> C[Propagate each sigma point through nonlinear f]
    C --> D[Reconstruct predicted mean x_hat_minus and covariance P_minus from transformed points]
    D --> E[Propagate sigma points through nonlinear h to predicted measurement space]
    E --> F[Reconstruct predicted measurement mean and covariance, and cross-covariance]
    G[Measurement z_k] --> H[Compute Kalman Gain and Correct]
    F --> H
    H --> I["Posterior at k: x_hat(k), P(k)"]
    I -.next cycle.-> A
```

#### Prediction Step

1. Generate sigma points $\mathcal{X}_i$ from $\hat{x}_{k-1}$, $P_{k-1}$.
2. Propagate each through the nonlinear process model: $\mathcal{X}_i^- = f(\mathcal{X}_i, u_k)$.
3. Reconstruct the predicted mean and covariance:

$$\hat{x}_k^- = \sum_{i=0}^{2n} W_i^{(m)} \mathcal{X}_i^-$$



$$P_k^- = \sum_{i=0}^{2n} W_i^{(c)} (\mathcal{X}_i^- - \hat{x}_k^-)(\mathcal{X}_i^- - \hat{x}_k^-)^T + Q_k$$

#### Correction Step

1. Propagate the predicted sigma points through the nonlinear measurement model: $\mathcal{Z}_i = h(\mathcal{X}_i^-)$.
2. Compute predicted measurement mean, covariance, and state-measurement cross-covariance:

$$\hat{z}_k = \sum_{i=0}^{2n} W_i^{(m)} \mathcal{Z}_i$$



$$S_k = \sum_{i=0}^{2n} W_i^{(c)} (\mathcal{Z}_i - \hat{z}_k)(\mathcal{Z}_i - \hat{z}_k)^T + R_k$$



$$C_k = \sum_{i=0}^{2n} W_i^{(c)} (\mathcal{X}_i^- - \hat{x}_k^-)(\mathcal{Z}_i - \hat{z}_k)^T$$

3. Compute Kalman gain and update:

$$K_k = C_k S_k^{-1}$$



$$\hat{x}_k = \hat{x}_k^- + K_k (z_k - \hat{z}_k)$$



$$P_k = P_k^- - K_k S_k K_k^T$$

**Key Points**

- Note that **no Jacobian appears anywhere** in this cycle — both the process and measurement nonlinearities are handled by direct sigma-point propagation through the true functions $f(\cdot)$ and $h(\cdot)$, which is the UKF's defining structural difference from the EKF.
- The cross-covariance $C_k$ (between predicted state and predicted measurement) plays the role that $P_k^- H_k^T$ plays in the EKF — but here it is computed directly from the sigma-point statistics rather than via a linearized measurement matrix.

### Practical Example: Sigma Point Generation (Python, conceptual)

```python
import numpy as np
from scipy.linalg import cholesky

def generate_sigma_points(x_hat, P, alpha=1e-3, beta=2.0, kappa=0.0):
    n = len(x_hat)
    lam = alpha**2 * (n + kappa) - n

    sigma_points = np.zeros((2 * n + 1, n))
    sigma_points[0] = x_hat

    sqrt_matrix = cholesky((n + lam) * P, lower=True)
    for i in range(n):
        sigma_points[i + 1]     = x_hat + sqrt_matrix[:, i]
        sigma_points[n + i + 1] = x_hat - sqrt_matrix[:, i]

    Wm = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wc = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wm[0] = lam / (n + lam)
    Wc[0] = lam / (n + lam) + (1 - alpha**2 + beta)

    return sigma_points, Wm, Wc
```

**Key Points**

- The scaling parameter $\alpha$ (commonly set small, e.g., $10^{-3}$ to $1$) controls how tightly sigma points cluster around the mean — very small $\alpha$ concentrates points near the mean (favoring local accuracy but potential numerical sensitivity), while larger values spread points further to better capture broader nonlinear behavior; correct tuning is problem-dependent and often set empirically. [Inference]
- The Cholesky decomposition requires $P$ (or $(n+\lambda)P$) to be positive definite — numerical issues causing loss of positive-definiteness during long filter operation (e.g., from accumulated floating-point error) are a practical implementation concern requiring safeguards such as covariance symmetrization or regularization in production systems. [Inference: mitigation approach is implementation-specific.]

### UKF vs. EKF: Trade-offs

**Key Points**

- **Accuracy**: The UKF generally captures the true posterior mean and covariance to higher order than the EKF's first-order linearization, particularly beneficial for systems with strong nonlinearity (e.g., highly curved dynamics, or measurement models with singularities/discontinuities near the operating region). [Inference: the specific accuracy advantage is problem-dependent and not universal — for near-linear systems, the two methods perform comparably.]
- **Implementation complexity**: The UKF avoids deriving and coding analytic Jacobians (a common source of implementation error in EKF deployments), at the cost of requiring correct sigma-point and weight computation, and generally requires evaluating the nonlinear functions $2n+1$ times per step rather than once (for the mean) plus a Jacobian evaluation — a different but not necessarily larger computational burden depending on how expensive Jacobian computation is for the specific model in question.
- **Numerical robustness considerations**: The need for a matrix square root (Cholesky) at every prediction step introduces a numerical dependency not present in the EKF's covariance propagation, though this is a well-understood and generally manageable implementation detail in mature UKF libraries. [Inference]
- **State dimensionality**: Sigma-point count scales linearly with state dimension ($2n+1$), which keeps the UKF computationally tractable even for moderately high-dimensional states (in contrast to the particle filter's typically much larger and less favorably scaling sample requirements), though very high-dimensional states can still make the per-step function evaluation cost significant. [Inference]

### Positioning Within the Nonlinear Estimation Landscape

**Key Points**

- The UKF sits between the EKF and the particle filter in generality: it improves on the EKF's linearization accuracy while retaining a Gaussian-belief representation (mean and covariance only), whereas the particle filter drops the Gaussian assumption entirely to represent arbitrary, potentially multimodal distributions at substantially higher computational cost.
- Because the UKF still assumes the posterior is well-approximated by a single Gaussian, it is not suited to genuinely multimodal estimation problems (e.g., global localization with multiple plausible hypotheses) — for those, a particle filter or a multi-hypothesis filter bank remains the more appropriate tool.
- In practice, the choice between EKF and UKF for a given robotic application often comes down to whether the reduction in linearization error is worth the modest additional implementation and computational complexity — many production systems use the EKF successfully where nonlinearity is mild, while systems with more severe nonlinearity (certain visual-inertial odometry formulations, some highly maneuverable vehicle dynamics) more often favor the UKF or related sigma-point methods. [Inference: this reflects general practice trends rather than a strict rule, and specific system requirements should guide the choice.]

### Related Topics

- Extended Kalman Filter and Jacobian-Based Linearization
- Bayesian Estimation Fundamentals and the Recursive Bayes Filter
- Particle Filters for Multimodal and Non-Gaussian Estimation
- Error-State Kalman Filters for Inertial Navigation
- Cubature Kalman Filters and Other Sigma-Point Variants
- Filter Consistency and Covariance Numerical Stability
- Visual-Inertial Odometry State Estimation Architectures