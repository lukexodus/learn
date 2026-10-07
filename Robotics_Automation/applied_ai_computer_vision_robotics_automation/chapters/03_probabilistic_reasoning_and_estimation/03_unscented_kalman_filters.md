## Unscented Kalman Filters

### Overview

The Unscented Kalman Filter (UKF) is a Bayesian state estimator for nonlinear systems that avoids the explicit linearization step used by the Extended Kalman Filter (EKF). Rather than approximating a nonlinear function with a first-order Taylor expansion (Jacobian), the UKF propagates a small, deterministic set of sample points — the **sigma points** — through the true nonlinear function unmodified, then reconstructs a Gaussian approximation of the result from the transformed samples. This approach, the **Unscented Transform**, generally captures the mean and covariance of a nonlinearly transformed Gaussian more accurately than first-order linearization, without requiring analytic derivatives.

### Motivation: The Limitation the UKF Addresses

The EKF linearizes a nonlinear function $g(x)$ around the current mean estimate $\mu$, using only local (first-derivative) information. When $g$ is strongly curved (highly nonlinear) or the estimate's uncertainty is large, this local linear approximation can diverge substantially from the true transformed distribution.

```mermaid
flowchart TD
    A[Gaussian input distribution] --> B{Nonlinear transform g}
    B -->|EKF approach| C[Linearize g via Jacobian at mean]
    C --> D[Propagate mean/covariance through linear approximation]
    B -->|UKF approach| E[Generate sigma points around mean]
    E --> F[Propagate each sigma point through true g]
    F --> G[Reconstruct mean/covariance from transformed points]
    D --> H[Approximate output Gaussian - EKF]
    G --> I[Approximate output Gaussian - UKF, generally closer to true distribution]
```

**Key Points**

- The EKF's error stems entirely from linearization — it uses the true nonlinear function only to propagate the mean, but a linear approximation to propagate covariance
- The UKF's sigma points are propagated through the *exact* nonlinear function with no linearization at any stage, so its approximation error stems purely from the finite number of sample points, not from a derivative-based approximation
- [Inference] For functions well-approximated by a first-order Taylor expansion near the mean, EKF and UKF perform comparably; the UKF's advantage grows as nonlinearity or estimate uncertainty increases, though the exact crossover point is problem-dependent rather than a fixed threshold

### The Unscented Transform

Given a random variable $x$ of dimension $n$ with mean $\mu$ and covariance $\Sigma$, the Unscented Transform selects $2n+1$ sigma points deterministically:

$$\chi_0 = \mu$$



$$\chi_i = \mu + \left(\sqrt{(n+\lambda)\Sigma}\right)_i, \quad i = 1, \dots, n$$



$$\chi_i = \mu - \left(\sqrt{(n+\lambda)\Sigma}\right)_{i-n}, \quad i = n+1, \dots, 2n$$

where $\left(\sqrt{(n+\lambda)\Sigma}\right)_i$ denotes the $i$-th column of the matrix square root (typically computed via Cholesky decomposition), and $\lambda = \alpha^2(n+\kappa) - n$ is a scaling parameter.

Each sigma point carries an associated weight for reconstructing the mean and covariance:

$$W_0^{(m)} = \frac{\lambda}{n+\lambda}, \qquad W_0^{(c)} = \frac{\lambda}{n+\lambda} + (1-\alpha^2+\beta)$$



$$W_i^{(m)} = W_i^{(c)} = \frac{1}{2(n+\lambda)}, \quad i = 1, \dots, 2n$$

| Parameter | Role |
| --- | --- |
| $\alpha$ | Controls sigma point spread around the mean, typically small (e.g., $10^{-3}$) |
| $\kappa$ | Secondary scaling parameter, often set to 0 or $3-n$ |
| $\beta$ | Incorporates prior knowledge of the distribution shape; $\beta = 2$ is optimal for Gaussian distributions |

After propagating each sigma point through the nonlinear function $g$, i.e. $\mathcal{Y}_i = g(\chi_i)$, the transformed mean and covariance are reconstructed as:

$$\mu' = \sum_{i=0}^{2n} W_i^{(m)} \mathcal{Y}_i$$



$$\Sigma' = \sum_{i=0}^{2n} W_i^{(c)} (\mathcal{Y}_i - \mu')(\mathcal{Y}_i - \mu')^T$$

**Key Points**

- $2n+1$ sigma points captures the mean exactly and the covariance to at least second order (third order for true Gaussian inputs) for *any* nonlinear function — this second-order accuracy is what typically exceeds the EKF's first-order accuracy
- The weights can be negative (particularly $W_0^{(c)}$ for certain parameter choices), which is expected and required for correct moment reconstruction — this is a common point of confusion for implementers unfamiliar with the scheme
- Choice of $\alpha$, $\beta$, $\kappa$ affects numerical conditioning and how tightly sigma points cluster around the mean; poor choices can produce a non-positive-definite reconstructed covariance in edge cases

### UKF Algorithm

```mermaid
flowchart TD
    A["Posterior: mu_t-1, Sigma_t-1"] --> B["Generate 2n+1 sigma points
    from mu_t-1, Sigma_t-1"]
    B --> C["PREDICT: pass each sigma point
    through motion model g(chi_i, u_t)"]
    C --> D["Reconstruct predicted mean mu_bar_t,
    covariance Sigma_bar_t; add process noise Q"]
    D --> E["Regenerate sigma points
    from mu_bar_t, Sigma_bar_t"]
    E --> F["UPDATE: pass each sigma point
    through measurement model h(chi_i)"]
    F --> G["Reconstruct predicted measurement
    z_bar_t, innovation covariance S_t"]
    G --> H["Compute cross-covariance,
    Kalman gain K_t"]
    H --> I["mu_t = mu_bar_t + K_t*(z_t - z_bar_t)
    Sigma_t = Sigma_bar_t - K_t*S_t*K_t^T"]
    I -.->|next timestep| A
```

**Prediction step:**

1. Generate sigma points $\chi_{t-1}^{(i)}$ from $\mu_{t-1}, \Sigma_{t-1}$
2. Propagate through motion model: $\mathcal{X}_t^{(i)} = g(\chi_{t-1}^{(i)}, u_t)$
3. Reconstruct: $\bar{\mu}_t = \sum W_i^{(m)} \mathcal{X}_t^{(i)}$, $\bar{\Sigma}_t = \sum W_i^{(c)}(\mathcal{X}_t^{(i)} - \bar{\mu}_t)(\mathcal{X}_t^{(i)} - \bar{\mu}_t)^T + Q$

**Update step:**

1. Regenerate sigma points from $\bar{\mu}_t, \bar{\Sigma}_t$
2. Propagate through measurement model: $\mathcal{Z}_t^{(i)} = h(\mathcal{X}_t^{(i)})$
3. Reconstruct predicted measurement: $\bar{z}_t = \sum W_i^{(m)} \mathcal{Z}_t^{(i)}$
4. Innovation covariance: $S_t = \sum W_i^{(c)}(\mathcal{Z}_t^{(i)} - \bar{z}_t)(\mathcal{Z}_t^{(i)} - \bar{z}_t)^T + R$
5. Cross-covariance: $\Sigma_t^{x,z} = \sum W_i^{(c)}(\mathcal{X}_t^{(i)} - \bar{\mu}_t)(\mathcal{Z}_t^{(i)} - \bar{z}_t)^T$
6. Kalman gain: $K_t = \Sigma_t^{x,z} S_t^{-1}$
7. Correction: $\mu_t = \bar{\mu}_t + K_t(z_t - \bar{z}_t)$, $\Sigma_t = \bar{\Sigma}_t - K_t S_t K_t^T$

### Implementation Example: UKF for Range-Bearing Localization

A robot state $x = [p_x, p_y, \theta]^T$ observed by a range-bearing sensor to a known landmark at $(l_x, l_y)$ — a classic nonlinear measurement model unsuitable for the standard KF.

```python
import numpy as np

def generate_sigma_points(mu, Sigma, alpha=1e-3, kappa=0.0, beta=2.0):
    n = len(mu)
    lam = alpha**2 * (n + kappa) - n
    sigma_points = np.zeros((2 * n + 1, n))
    sigma_points[0] = mu

    sqrt_matrix = np.linalg.cholesky((n + lam) * Sigma)
    for i in range(n):
        sigma_points[i + 1] = mu + sqrt_matrix[:, i]
        sigma_points[i + 1 + n] = mu - sqrt_matrix[:, i]

    Wm = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wc = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wm[0] = lam / (n + lam)
    Wc[0] = lam / (n + lam) + (1 - alpha**2 + beta)
    return sigma_points, Wm, Wc

def h_range_bearing(x, landmark):
    lx, ly = landmark
    px, py, theta = x
    dx, dy = lx - px, ly - py
    r = np.sqrt(dx**2 + dy**2)
    bearing = np.arctan2(dy, dx) - theta
    return np.array([r, bearing])

def ukf_update(mu_bar, Sigma_bar, z, landmark, R):
    n = len(mu_bar)
    sigma_pts, Wm, Wc = generate_sigma_points(mu_bar, Sigma_bar)

    # Propagate sigma points through nonlinear measurement model
    Z = np.array([h_range_bearing(pt, landmark) for pt in sigma_pts])
    z_bar = np.sum(Wm[:, None] * Z, axis=0)

    S = R.copy()
    cross_cov = np.zeros((n, len(z)))
    for i in range(len(sigma_pts)):
        dz = Z[i] - z_bar
        dx = sigma_pts[i] - mu_bar
        S += Wc[i] * np.outer(dz, dz)
        cross_cov += Wc[i] * np.outer(dx, dz)

    K = cross_cov @ np.linalg.inv(S)
    mu_new = mu_bar + K @ (z - z_bar)
    Sigma_new = Sigma_bar - K @ S @ K.T
    return mu_new, Sigma_new
```

**Key Points**

- The measurement model `h_range_bearing` is used directly and unmodified — no Jacobian of the arctangent/square-root expressions is ever derived, which eliminates a common source of implementation error present in the EKF equivalent of this same problem
- Bearing measurements wrap around $\pm\pi$; the innovation $z - \bar{z}_t$ must be angle-normalized (wrapped to $[-\pi, \pi]$) before use in both KF and UKF variants, or the filter will produce large spurious corrections near the wraparound boundary

### UKF vs. EKF: Practical Comparison

| Aspect | EKF | UKF |
| --- | --- | --- |
| Derivative computation | Requires analytic or numerical Jacobian | Not required |
| Accuracy for moderate nonlinearity | First-order accurate | Second/third-order accurate |
| Computational cost per step | Lower (one function evaluation + Jacobian) | Higher ($2n+1$ function evaluations) |
| Implementation complexity | Higher (deriving/maintaining Jacobians) | Lower (no derivatives, but tuning $\alpha,\beta,\kappa$) |
| Behavior with discontinuous functions | Fails (derivative undefined) | Can still function (no derivative needed) |
| Consistency in strongly nonlinear regimes | Prone to divergence | Generally more robust, not immune |

[Inference] The $2n+1$ function evaluations required per UKF step scale linearly with state dimension $n$, so for very high-dimensional state vectors (e.g., large SLAM state vectors with many landmarks) the UKF's computational cost relative to the EKF can become significant — this makes EKF or sparse optimization-based approaches more common in high-dimensional SLAM contexts, while the UKF is frequently favored for lower-dimensional pose/sensor-fusion problems.

### Common Pitfalls

- **Non-positive-definite covariance from Cholesky failure:** the sigma point generation requires a Cholesky decomposition of $(n+\lambda)\Sigma$, which fails if $\Sigma$ is not positive definite — numerical drift over long runs can cause this; adding a small regularization term or using the Joseph-form-equivalent covariance update helps maintain valid covariance matrices
- **Angle wraparound in mean/covariance reconstruction:** for state or measurement components representing angles, naively averaging sigma points containing angles near $\pm\pi$ produces an incorrect mean (e.g., averaging $179°$ and $-179°$ naively yields $0°$ instead of $180°$); circular mean formulations are required for angular state components
- **Poor $\alpha, \beta, \kappa$ tuning:** an inappropriate $\alpha$ can cause sigma points to spread too far (amplifying nonlinear effects unfavorably) or too close (approaching first-order EKF-like accuracy, negating the UKF's advantage)
- **Treating UKF as a universal replacement for particle filters:** the UKF still represents the belief as a single unimodal Gaussian — it does not address genuinely multi-modal beliefs (e.g., ambiguous localization), a limitation it shares with the EKF despite its improved handling of nonlinearity

**Related Topics**

- Extended Kalman filters and Jacobian-based linearization
- Particle filters for multi-modal, non-Gaussian estimation
- Cubature Kalman filters as an alternative deterministic-sampling approach
- Sensor fusion architectures for multi-rate, multi-modal sensor inputs
- Consistency and observability analysis in nonlinear state estimation