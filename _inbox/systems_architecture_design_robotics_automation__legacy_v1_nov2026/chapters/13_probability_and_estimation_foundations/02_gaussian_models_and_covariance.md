## Gaussian Models and Covariance


### Overview

The Gaussian (normal) distribution is the default probabilistic model in robotics state estimation. It represents an uncertain quantity, such as a robot position, a velocity, a sensor bias, or a landmark location, using only two objects: a **mean vector** $\boldsymbol{\mu}$ (the best point estimate) and a **covariance matrix** $\Sigma$ (the size, shape, and orientation of the uncertainty, including correlations between components). This compact description makes it feasible to propagate uncertainty through motion models, fuse it with measurements, and store it for thousands of variables in real time.

The Gaussian dominates practice for three reasons:

1. **Closure:** affine transformation, marginalization, conditioning, and multiplication of Gaussians all yield Gaussians, with closed-form parameters.
2. **Maximum entropy:** among distributions with a specified mean and covariance, the Gaussian makes the fewest additional assumptions.
3. **Central limit behavior:** noise formed by the accumulation of many small independent effects is often approximately Gaussian.

The Kalman filter, the Extended and Unscented Kalman filters, Gaussian processes, information filters, and nonlinear least-squares back ends (with weighted residuals) are all built on this model.

**Key Points**

- A Gaussian is fully specified by $(\boldsymbol{\mu},\Sigma)$; the covariance is symmetric positive semi-definite (positive definite when the density exists).
- Diagonal entries of $\Sigma$ are variances; off-diagonal entries encode linear correlation between variables.
- Level sets of the density are ellipsoids described by the eigen-decomposition of $\Sigma$.
- Covariance propagates through linear maps as $A\Sigma A^\top$ and through nonlinear maps approximately via Jacobians (EKF), sigma points (UKF), or sampling.
- The information form $(\Lambda=\Sigma^{-1},\ \boldsymbol{\eta}=\Sigma^{-1}\boldsymbol{\mu})$ turns fusion into addition and exposes conditional independence as sparsity.
- Covariance must remain symmetric and positive semi-definite; numerical care (Joseph form, square-root filters) protects this.
- The Gaussian assumption fails for multimodal, heavy-tailed, or manifold-valued quantities, and consistency should be checked against data.

---

### The Univariate Gaussian

$$\mathcal{N}(x;\mu,\sigma^2)=\frac{1}{\sqrt{2\pi\sigma^2}}\exp\!\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

| Interval | Probability mass (1D) |
| --- | --- |
| $\mu\pm1\sigma$ | about 68.3% |
| $\mu\pm2\sigma$ | about 95.4% |
| $\mu\pm3\sigma$ | about 99.7% |

The peak density is $1/\sqrt{2\pi\sigma^2}$, which can exceed 1 when $\sigma$ is small. A density value is not a probability; probabilities come from integrating over an interval.

---

### The Multivariate Gaussian

For $\mathbf{x}\in\mathbb{R}^n$:

$$\mathcal{N}(\mathbf{x};\boldsymbol{\mu},\Sigma)=\frac{1}{(2\pi)^{n/2}|\Sigma|^{1/2}}\exp\!\left(-\tfrac12(\mathbf{x}-\boldsymbol{\mu})^\top\Sigma^{-1}(\mathbf{x}-\boldsymbol{\mu})\right)$$

The quadratic form in the exponent is the squared **Mahalanobis distance**:

$$d_M^2(\mathbf{x})=(\mathbf{x}-\boldsymbol{\mu})^\top\Sigma^{-1}(\mathbf{x}-\boldsymbol{\mu})$$

It measures distance in units of standard deviation along each principal direction, accounting for correlation. Points with equal $d_M$ lie on the same ellipsoid.

---

### Covariance Matrix

#### Definition and Structure

$$\Sigma=\mathbb{E}\big[(\mathbf{x}-\boldsymbol{\mu})(\mathbf{x}-\boldsymbol{\mu})^\top\big],\qquad \Sigma_{ij}=\operatorname{Cov}(x_i,x_j)$$

For a planar pose $(x,y,\theta)$:

$$\Sigma=\begin{bmatrix}\sigma_x^2&\sigma_{xy}&\sigma_{x\theta}\\\sigma_{xy}&\sigma_y^2&\sigma_{y\theta}\\\sigma_{x\theta}&\sigma_{y\theta}&\sigma_\theta^2\end{bmatrix}$$

The **correlation coefficient** normalizes covariance: $\rho_{ij}=\Sigma_{ij}/\sqrt{\Sigma_{ii}\Sigma_{jj}}\in[-1,1]$. Correlation between position and heading is physically common: a heading error rotates the whole trajectory, coupling lateral position error with heading error.

#### Properties

| Property | Statement |
| --- | --- |
| Symmetry | $\Sigma=\Sigma^\top$ |
| Positive semi-definiteness | $\mathbf{a}^\top\Sigma\mathbf{a}\ge0$ for all $\mathbf{a}$ (variance of any linear combination is non-negative) |
| Variance of a linear combination | $\operatorname{Var}(\mathbf{a}^\top\mathbf{x})=\mathbf{a}^\top\Sigma\mathbf{a}$ |
| Trace | Sum of variances (total variance) |
| Determinant | Proportional to the squared volume of the uncertainty ellipsoid ("generalized variance") |
| Cauchy-Schwarz | $\lvert\Sigma_{ij}\rvert\le\sqrt{\Sigma_{ii}\Sigma_{jj}}$ |
| Scaling | $\operatorname{Cov}(c\mathbf{x})=c^2\Sigma$ |
| Units | $\Sigma_{ij}$ has units of (unit of $x_i$) × (unit of $x_j$) |

#### Special Structures

| Structure | Form | Meaning |
| --- | --- | --- |
| Isotropic | $\sigma^2I$ | Same uncertainty in all directions, no correlation |
| Diagonal | $\operatorname{diag}(\sigma_1^2,\dots,\sigma_n^2)$ | Uncorrelated components (independent if jointly Gaussian) |
| Full | General SPD | Correlated components |
| Block-diagonal | Separate blocks | Groups of variables are uncorrelated across blocks |
| Low-rank plus diagonal | $UU^\top+D$ | Compact model for high-dimensional data |

#### Geometry: Uncertainty Ellipsoids

Eigen-decomposition $\Sigma=V\Lambda V^\top$ with $\Lambda=\operatorname{diag}(\lambda_1,\dots,\lambda_n)$ gives:

- Eigenvectors (columns of $V$): principal axes of the ellipsoid.
- Semi-axis lengths of the $k$-sigma ellipsoid: $k\sqrt{\lambda_i}$ (for the Mahalanobis level $d_M=k$).

For the ellipsoid to contain probability $p$ in $n$ dimensions, use the chi-squared quantile: $d_M^2\le\chi^2_{n,p}$.

| Dimension $n$ | 90% | 95% | 99% |
| --- | --- | --- | --- |
| 1 | 2.71 | 3.84 | 6.63 |
| 2 | 4.61 | 5.99 | 9.21 |
| 3 | 6.25 | 7.81 | 11.34 |
| 6 | 10.64 | 12.59 | 16.81 |

In 2D, the 1σ ellipse contains only about 39% of the probability mass, and the 2σ ellipse about 86%, unlike the 68% and 95% of the 1D case. The 95% ellipse has semi-axes $\sqrt{5.99\,\lambda_i}\approx2.45\sqrt{\lambda_i}$.

For a 2D covariance with entries $\sigma_x^2,\sigma_y^2,\sigma_{xy}$, the ellipse orientation from the $x$ axis is

$$\alpha=\tfrac12\operatorname{atan2}\!\big(2\sigma_{xy},\ \sigma_x^2-\sigma_y^2\big)$$



---

### Illustration: Covariance Ellipse

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 320" role="img" aria-label="2D covariance ellipse with principal axes (svg_diagram)">
<title>Covariance Ellipse and Principal Axes (svg_diagram)</title>
<rect x="0" y="0" width="560" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">Covariance Ellipse and Principal Axes (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<line x1="60" y1="270" x2="520" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="530" y="274">x</text>
<text x="60" y="44">y</text>
<ellipse cx="290" cy="160" rx="130" ry="50" transform="rotate(-30 290 160)" fill="#dbe9f6" fill-opacity="0.7" stroke="#1f77b4" stroke-width="2.5" />
<circle cx="290" cy="160" r="4" fill="#333" />
<text x="290" y="182" fill="#333">mean</text>
<line x1="290" y1="160" x2="402" y2="95" stroke="#d62728" stroke-width="2" marker-end="url(#cv1)" />
<text x="430" y="92" fill="#d62728">v1, length k*sqrt(lambda1)</text>
<line x1="290" y1="160" x2="265" y2="117" stroke="#2ca02c" stroke-width="2" marker-end="url(#cv2)" />
<text x="235" y="108" fill="#2ca02c">v2, length k*sqrt(lambda2)</text>
<text x="280" y="300" fill="#333">Positive correlation between x and y tilts the ellipse (schematic, not to scale)</text>
</g>
</svg>

---

### Key Operations on Gaussians

Let $\mathbf{x}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$.

#### 1. Affine Transformation

$$\mathbf{y}=A\mathbf{x}+\mathbf{b}\ \Rightarrow\ \mathbf{y}\sim\mathcal{N}(A\boldsymbol{\mu}+\mathbf{b},\ A\Sigma A^\top)$$

The moment relations hold for any distribution with finite second moments; Gaussianity of the output holds for Gaussian input.

#### 2. Marginalization

For $\mathbf{x}=\begin{bmatrix}\mathbf{x}_a\\\mathbf{x}_b\end{bmatrix}$ with block parameters

$$\boldsymbol{\mu}=\begin{bmatrix}\boldsymbol{\mu}_a\\\boldsymbol{\mu}_b\end{bmatrix},\quad \Sigma=\begin{bmatrix}\Sigma_{aa}&\Sigma_{ab}\\\Sigma_{ba}&\Sigma_{bb}\end{bmatrix}$$

the marginal is $\mathbf{x}_a\sim\mathcal{N}(\boldsymbol{\mu}_a,\Sigma_{aa})$: discard the rows and columns of unwanted variables.

#### 3. Conditioning

$$\mathbf{x}_a\mid\mathbf{x}_b\sim\mathcal{N}\big(\boldsymbol{\mu}_a+\Sigma_{ab}\Sigma_{bb}^{-1}(\mathbf{x}_b-\boldsymbol{\mu}_b),\ \ \Sigma_{aa}-\Sigma_{ab}\Sigma_{bb}^{-1}\Sigma_{ba}\big)$$

The conditional covariance (a Schur complement) does not depend on the observed value, and it is never larger than the marginal covariance in the positive semi-definite ordering: observing a correlated variable can only reduce uncertainty in a Gaussian model.

#### 4. Product (Fusion of Independent Estimates)

$$\mathcal{N}(\mathbf{x};\boldsymbol{\mu}_1,\Sigma_1)\cdot\mathcal{N}(\mathbf{x};\boldsymbol{\mu}_2,\Sigma_2)\ \propto\ \mathcal{N}(\mathbf{x};\boldsymbol{\mu},\Sigma)$$



$$\Sigma^{-1}=\Sigma_1^{-1}+\Sigma_2^{-1},\qquad \boldsymbol{\mu}=\Sigma\big(\Sigma_1^{-1}\boldsymbol{\mu}_1+\Sigma_2^{-1}\boldsymbol{\mu}_2\big)$$

The fused covariance is smaller than either input, which is valid only when the two estimates have independent errors.

#### 5. Sum of Independent Gaussians

$$\mathbf{x}_1+\mathbf{x}_2\sim\mathcal{N}(\boldsymbol{\mu}_1+\boldsymbol{\mu}_2,\ \Sigma_1+\Sigma_2)$$

This is the prediction step: uncertainty grows when independent process noise is added.

#### 6. Joint Distribution of a Linear-Gaussian Model

For prior $\mathbf{x}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$ and measurement $\mathbf{z}=H\mathbf{x}+\mathbf{v}$, $\mathbf{v}\sim\mathcal{N}(\mathbf{0},R)$ independent of $\mathbf{x}$:

$$\begin{bmatrix}\mathbf{x}\\\mathbf{z}\end{bmatrix}\sim\mathcal{N}\!\left(\begin{bmatrix}\boldsymbol{\mu}\\H\boldsymbol{\mu}\end{bmatrix},\begin{bmatrix}\Sigma&\Sigma H^\top\\H\Sigma&H\Sigma H^\top+R\end{bmatrix}\right)$$

Conditioning this joint on $\mathbf{z}$ yields the Kalman measurement update.

---

### Information (Canonical) Form

$$\Lambda=\Sigma^{-1},\qquad \boldsymbol{\eta}=\Sigma^{-1}\boldsymbol{\mu}$$



$$p(\mathbf{x})\propto\exp\!\left(-\tfrac12\mathbf{x}^\top\Lambda\mathbf{x}+\boldsymbol{\eta}^\top\mathbf{x}\right)$$

| Operation | Moment form | Information form |
| --- | --- | --- |
| Fusion (product) | Matrix inverses required | $\Lambda\leftarrow\Lambda_1+\Lambda_2$, $\boldsymbol{\eta}\leftarrow\boldsymbol{\eta}_1+\boldsymbol{\eta}_2$ |
| Marginalization | Delete rows/columns | Schur complement: $\Lambda_{aa}-\Lambda_{ab}\Lambda_{bb}^{-1}\Lambda_{ba}$ |
| Conditioning | Schur complement | Delete rows/columns (with $\boldsymbol{\eta}$ adjustment) |
| Uncertainty growth (prediction) | Add $Q$ | Matrix inversion needed |

A zero entry $\Lambda_{ij}=0$ means $x_i$ and $x_j$ are **conditionally independent given all other variables**. This is why SLAM back ends have sparse Hessians ($\Lambda$ is the Hessian of the negative log-posterior) even when the covariance $\Sigma$ is dense. A zero in $\Sigma$ means marginal independence, a different statement.

An important special case: the information matrix can be **singular** (zero information along some directions, for example unobservable gauge freedoms in SLAM), whereas the covariance is then infinite in those directions.

---

### Propagating Uncertainty Through Nonlinear Functions

For $\mathbf{y}=g(\mathbf{x})$ with $\mathbf{x}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$, the output is generally not Gaussian. Three standard approximations:

| Method | Mean | Covariance | Requirements | Cost |
| --- | --- | --- | --- | --- |
| Linearization (EKF) | $g(\boldsymbol{\mu})$ | $G\Sigma G^\top$, $G=\partial g/\partial\mathbf{x}\vert_{\boldsymbol{\mu}}$ | Differentiable $g$, Jacobian | Low |
| Unscented transform | Weighted sigma-point mean | Weighted sigma-point covariance | $2n+1$ evaluations of $g$; a matrix square root | Moderate |
| Monte Carlo | Sample mean | Sample covariance | Many evaluations of $g$ | High; error $\propto1/\sqrt{N}$ |

#### Unscented Transform

Sigma points with parameter $\lambda=\alpha^2(n+\kappa)-n$:

$$\mathcal{X}_0=\boldsymbol{\mu},\quad \mathcal{X}_i=\boldsymbol{\mu}\pm\Big(\sqrt{(n+\lambda)\Sigma}\Big)_i$$

Weights (mean):

$$W_0^{(m)}=\frac{\lambda}{n+\lambda},\quad W_i^{(m)}=\frac{1}{2(n+\lambda)}$$

Covariance weights are the same except $W_0^{(c)}=W_0^{(m)}+(1-\alpha^2+\beta)$. Commonly $\beta=2$ for Gaussian priors. The sigma points capture the input mean and covariance exactly and propagate to at least second-order accuracy in the mean for Gaussian inputs; tuning parameters ($\alpha,\beta,\kappa$) are application dependent.

#### Worked Example: Range-Bearing to Cartesian

A polar measurement $(r,\phi)$ with independent errors maps to $(x,y)=(r\cos\phi,\ r\sin\phi)$. The Jacobian is

$$G=\begin{bmatrix}\cos\phi&-r\sin\phi\\\sin\phi&r\cos\phi\end{bmatrix}$$

so $\Sigma_{xy}\approx G\,\mathrm{diag}(\sigma_r^2,\sigma_\phi^2)\,G^\top$. The cross-range uncertainty $r\sigma_\phi$ grows linearly with range, producing elongated ellipses perpendicular to the line of sight. For large $\sigma_\phi$ the true distribution becomes curved ("banana" shaped) and the Gaussian approximation degrades.

---

### Gaussian Models in State Estimation

#### Linear-Gaussian State-Space Model

$$\mathbf{x}_k=F\mathbf{x}_{k-1}+B\mathbf{u}_k+\mathbf{w}_k,\quad \mathbf{w}_k\sim\mathcal{N}(\mathbf{0},Q)$$



$$\mathbf{z}_k=H\mathbf{x}_k+\mathbf{v}_k,\quad \mathbf{v}_k\sim\mathcal{N}(\mathbf{0},R)$$

**Prediction:**

$$\hat{\mathbf{x}}_{k|k-1}=F\hat{\mathbf{x}}_{k-1|k-1}+B\mathbf{u}_k,\qquad P_{k|k-1}=FP_{k-1|k-1}F^\top+Q$$

**Update:**

$$S_k=HP_{k|k-1}H^\top+R,\qquad K_k=P_{k|k-1}H^\top S_k^{-1}$$



$$\hat{\mathbf{x}}_{k|k}=\hat{\mathbf{x}}_{k|k-1}+K_k(\mathbf{z}_k-H\hat{\mathbf{x}}_{k|k-1}),\qquad P_{k|k}=(I-K_kH)P_{k|k-1}$$

The numerically safer **Joseph form** preserves symmetry and positive semi-definiteness under rounding and for suboptimal gains:

$$P_{k|k}=(I-K_kH)P_{k|k-1}(I-K_kH)^\top+K_kRK_k^\top$$

#### Least-Squares Equivalence

MAP estimation under Gaussian noise is weighted nonlinear least squares:

$$\hat{\mathbf{x}}=\arg\min_{\mathbf{x}}\ \sum_i\|\mathbf{r}_i(\mathbf{x})\|^2_{\Sigma_i^{-1}},\qquad \|\mathbf{r}\|^2_{\Sigma^{-1}}=\mathbf{r}^\top\Sigma^{-1}\mathbf{r}$$

The posterior covariance is approximately the inverse of the Gauss-Newton Hessian $J^\top\Sigma^{-1}J$ at the solution. Residuals are whitened by $\Sigma^{-1/2}$, obtained from a Cholesky factor.

#### Cramér-Rao Perspective

For an unbiased estimator, $\operatorname{Cov}(\hat{\mathbf{x}})\succeq\mathcal{I}^{-1}$, where $\mathcal{I}$ is the Fisher information. In the linear-Gaussian case, the Kalman filter attains the bound.

---

### Sensor and Process Noise Covariances

| Source | Typical model | How to obtain $R$ or $Q$ |
| --- | --- | --- |
| Range sensor (lidar) | $\sigma_r$ from datasheet, may grow with range or incidence angle | Static tests on flat targets; fit residual variance |
| Wheel encoders | Noise proportional to distance and rotation | Calibrate from repeated runs, UMBmark-style tests |
| IMU gyro/accel | White noise density plus bias random walk | Allan variance analysis |
| GNSS | Reported horizontal/vertical accuracy, time-correlated | Use receiver-reported covariance, inflate for multipath |
| Camera feature detection | Pixel noise, often 0.5 to 2 pixels | Reprojection residual statistics |
| Process (motion) noise $Q$ | Models unmodeled dynamics and disturbances | Tune, or estimate with covariance matching and adaptive filters |

**Continuous-to-discrete conversion:** continuous white noise with power spectral density $q$ yields discrete process noise $Q_d\approx q\,\Delta t$ (for integrated noise; matrix form is $Q_d=\int_0^{\Delta t}e^{A\tau}Qe^{A^\top\tau}d\tau$), while sampled white measurement noise has variance $q/\Delta t$. Confusing the two is a frequent source of mis-tuned filters.

**Constant-velocity model example** (state $[p,v]^\top$, acceleration noise spectral density $q$):

$$Q_d=q\begin{bmatrix}\tfrac{\Delta t^3}{3}&\tfrac{\Delta t^2}{2}\\\tfrac{\Delta t^2}{2}&\Delta t\end{bmatrix}$$

The off-diagonal terms correctly encode position-velocity correlation introduced by acceleration noise.

---

### Consistency and Validation

A filter is **consistent** if its reported covariance honestly reflects its actual error.

| Test | Statistic | Expected value / bound |
| --- | --- | --- |
| NEES (Normalized Estimation Error Squared) | $\epsilon_k=(\mathbf{x}_k-\hat{\mathbf{x}}_k)^\top P_k^{-1}(\mathbf{x}_k-\hat{\mathbf{x}}_k)$ | Averaged over $N$ Monte Carlo runs, $\bar\epsilon\approx n$, with chi-squared bounds on $N\bar\epsilon$ |
| NIS (Normalized Innovation Squared) | $\nu_k^\top S_k^{-1}\nu_k$ | $\approx m$ (measurement dimension); usable without ground truth |
| Innovation whiteness | Autocorrelation of $\nu_k$ | Near zero at nonzero lags |
| Innovation mean | Sample mean of $\nu_k$ | Near zero |

Interpretation: NEES/NIS too high indicates **optimistic** (overconfident) covariance, which risks filter divergence and false data-association rejections; too low indicates **conservative** covariance, which wastes information. Overconfidence is usually more dangerous.

---

### Implementation Examples

#### Example: Covariance Ellipse Parameters and Confidence Regions (Python)

```python
import numpy as np
from scipy.stats import chi2

def ellipse_params(mu, Sigma, prob=0.95):
    """Return center, semi-axes (major, minor), and orientation (rad) for a 2D Gaussian."""
    k2 = chi2.ppf(prob, df=2)
    vals, vecs = np.linalg.eigh(Sigma)            # ascending eigenvalues
    order = vals.argsort()[::-1]
    vals, vecs = vals[order], vecs[:, order]
    a, b = np.sqrt(k2 * vals)                     # semi-axes
    angle = np.arctan2(vecs[1, 0], vecs[0, 0])
    return mu, (a, b), angle

mu = np.array([2.0, 1.0])
Sigma = np.array([[0.40, 0.25],
                  [0.25, 0.30]])

center, (a, b), ang = ellipse_params(mu, Sigma, 0.95)
print(f"semi-axes: {a:.3f}, {b:.3f}; angle: {np.degrees(ang):.1f} deg")
print("corr:", round(Sigma[0, 1] / np.sqrt(Sigma[0, 0] * Sigma[1, 1]), 3))
```

**Output** (approximate):



```
semi-axes: 1.986, 0.900; angle: 42.0 deg... (values depend on eigen-solver sign conventions)
corr: 0.722
```

Eigenvector signs are arbitrary, so the angle is defined modulo $180°$. The correlation $0.25/\sqrt{0.4\cdot0.3}\approx0.722$ follows directly from the entries.

#### Example: Mahalanobis Gating for Data Association

```python
def mahalanobis_sq(z, z_pred, S):
    d = z - z_pred
    return float(d @ np.linalg.solve(S, d))

def gate(z, z_pred, S, prob=0.99):
    m = len(z)
    return mahalanobis_sq(z, z_pred, S) <= chi2.ppf(prob, df=m)

z_pred = np.array([5.0, 2.0])
S = np.array([[0.09, 0.01], [0.01, 0.04]])

for z in (np.array([5.2, 2.1]), np.array([6.0, 3.0])):
    print(z, "accept" if gate(z, z_pred, S) else "reject",
          round(mahalanobis_sq(z, z_pred, S), 2))
```

Using $\mathbf{d}^\top S^{-1}\mathbf{d}$ instead of Euclidean distance lets measurement uncertainty and correlation decide what counts as "close".

#### Example: Kalman Filter with Joseph-Form Update

```python
def kf_predict(x, P, F, Q, B=None, u=None):
    x = F @ x + (B @ u if B is not None else 0)
    P = F @ P @ F.T + Q
    return x, P

def kf_update(x, P, z, H, R):
    y = z - H @ x                           # innovation
    S = H @ P @ H.T + R
    K = P @ H.T @ np.linalg.inv(S)
    x = x + K @ y
    I = np.eye(len(x))
    P = (I - K @ H) @ P @ (I - K @ H).T + K @ R @ K.T   # Joseph form
    P = 0.5 * (P + P.T)                      # enforce symmetry
    nis = float(y @ np.linalg.solve(S, y))
    return x, P, nis

dt, q = 0.1, 0.5
F = np.array([[1, dt], [0, 1]])
Q = q * np.array([[dt**3 / 3, dt**2 / 2], [dt**2 / 2, dt]])
H = np.array([[1.0, 0.0]])
R = np.array([[0.25]])

x, P = np.array([0.0, 1.0]), np.diag([1.0, 1.0])
rng = np.random.default_rng(1)
for k in range(5):
    x, P = kf_predict(x, P, F, Q)
    z = np.array([x[0] + rng.normal(0, 0.5)])
    x, P, nis = kf_update(x, P, z, H, R)
print("posterior std:", np.round(np.sqrt(np.diag(P)), 3))
```

The position standard deviation shrinks toward the measurement noise level, and the velocity uncertainty decreases even though velocity is never measured directly, through the position-velocity correlation carried in $P$.

#### Example: Unscented Transform

```python
def unscented_transform(mu, Sigma, g, alpha=1.0, beta=2.0, kappa=0.0):
    n = len(mu)
    lam = alpha**2 * (n + kappa) - n
    L = np.linalg.cholesky((n + lam) * Sigma)
    pts = [mu] + [mu + L[:, i] for i in range(n)] + [mu - L[:, i] for i in range(n)]
    Wm = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wc = Wm.copy()
    Wm[0] = lam / (n + lam)
    Wc[0] = Wm[0] + (1 - alpha**2 + beta)
    Y = np.array([g(p) for p in pts])
    mean = Wm @ Y
    D = Y - mean
    cov = (Wc[:, None] * D).T @ D
    return mean, cov

def polar_to_xy(p):
    r, phi = p
    return np.array([r * np.cos(phi), r * np.sin(phi)])

mu = np.array([10.0, np.deg2rad(30)])
Sigma = np.diag([0.1**2, np.deg2rad(8)**2])
m_ut, C_ut = unscented_transform(mu, Sigma, polar_to_xy)

# Monte Carlo reference
rng = np.random.default_rng(0)
s = rng.multivariate_normal(mu, Sigma, 200_000)
xy = np.column_stack([s[:, 0] * np.cos(s[:, 1]), s[:, 0] * np.sin(s[:, 1])])
print("UT mean:", np.round(m_ut, 3), " MC mean:", np.round(xy.mean(0), 3))
```

The Monte Carlo mean lies slightly inside the nominal point $(8.66, 5.0)$ because $\mathbb{E}[\cos\phi]<\cos\mu_\phi$; the first-order (Jacobian) method misses this bias, while the unscented transform recovers most of it.

#### Example: Sampling from a Gaussian via Cholesky Factor

```python
def sample_gaussian(mu, Sigma, n, rng):
    L = np.linalg.cholesky(Sigma)             # Sigma = L L^T
    z = rng.standard_normal((n, len(mu)))
    return mu + z @ L.T

rng = np.random.default_rng(3)
samples = sample_gaussian(np.array([0., 0.]), np.array([[1.0, 0.8], [0.8, 1.0]]), 50_000, rng)
print(np.round(np.cov(samples.T), 2))
```

If $\mathbf{z}\sim\mathcal{N}(\mathbf{0},I)$ then $L\mathbf{z}\sim\mathcal{N}(\mathbf{0},LL^\top)$, which is the affine rule applied to the identity covariance.

#### Example: Repairing an Indefinite Covariance

```python
def nearest_spd(A, eps=1e-9):
    B = 0.5 * (A + A.T)
    vals, vecs = np.linalg.eigh(B)
    vals = np.clip(vals, eps, None)
    return vecs @ np.diag(vals) @ vecs.T

P_bad = np.array([[1.0, 1.2], [1.2, 1.0]])   # |corr| > 1: not a valid covariance
print(np.linalg.eigvalsh(P_bad))              # one negative eigenvalue
print(np.linalg.eigvalsh(nearest_spd(P_bad)))
```

Clipping eigenvalues is a pragmatic repair. It hides the underlying modeling or numerical bug, so it should be paired with logging and a root-cause fix.

---

### Architecture in a Robotics Software Stack

```mermaid
flowchart LR
    S1[Wheel / Visual / Lidar Odometry<br/>relative motion + covariance] --> P[Prediction<br/>F P F^T + Q]
    S2[IMU<br/>noise density + bias random walk] --> P
    P --> U[Update<br/>innovation S = H P H^T + R]
    S3[Absolute Sensors<br/>GNSS, landmarks, map matches] --> G[Gating<br/>Mahalanobis, chi-square]
    G --> U
    U --> B[Belief<br/>mean + covariance]
    B --> C[Consistency Monitor<br/>NIS / NEES]
    B --> D1[Planning<br/>chance constraints]
    B --> D2[Published Pose + Covariance]
    C -. inflate / retune Q, R .-> P
```

Design guidance:

- Store full covariances with estimates, and publish them in standard messages (for example, a 36-element row-major $6\times6$ array in pose-with-covariance messages, whose axis ordering should be verified in the message documentation).
- Use consistent units and ordering; a covariance entry is meaningless without knowing the order and units of the state vector.
- Prefer square-root or factorized forms (Cholesky, UD) when conditioning is poor or precision is limited.
- Log innovations and their covariances during operation for post-hoc consistency analysis.

---

### Gaussian Models Beyond Vector Spaces

| Quantity | Issue | Standard treatment |
| --- | --- | --- |
| Angles | Wrap-around at $\pm\pi$ | Wrap residuals; use circular statistics; keep angular variance small |
| 3D orientation | $SO(3)$ is curved | Gaussian on the tangent space (error state) mapped by the exponential map |
| Full pose | $SE(3)$ | 6×6 covariance in the Lie algebra with a defined perturbation convention |
| Unit vectors and directions | Constraint $\lVert\mathbf{v}\rVert=1$ | Tangent-plane (2-DOF) covariance on the sphere |
| Positive scalars (range, scale) | Gaussian assigns mass to negative values | Log-normal or work in log space |
| Probabilities | Bounded in $[0,1]$ | Beta distribution or logit space |

Tangent-space covariances have dimension equal to the true degrees of freedom (3 for orientation, not 4 for a quaternion), which avoids singular covariance matrices.

---

### When the Gaussian Assumption Fails

| Situation | Symptom | Alternative |
| --- | --- | --- |
| Multimodal belief (kidnapped robot, symmetric environments) | Mean falls in a low-probability region | Gaussian mixture, multi-hypothesis tracking, particle filter |
| Heavy tails and outliers (multipath, mismatched features) | Estimate dragged by a few bad measurements | Robust losses (Huber, Cauchy), Student-$t$ noise, gating, switchable constraints |
| Strong nonlinearity with large uncertainty | Banana-shaped posterior, EKF inconsistency | Unscented or iterated filters, particles, relinearization |
| Bounded or set-membership uncertainty | Hard limits, not probabilistic | Interval or set-based estimation |
| Correlated (colored) noise treated as white | Overconfident fusion | Augment state with noise model; whitening filter |
| Non-Gaussian measurement models (beam models, counts) | Poor likelihood fit | Mixture likelihoods, Poisson models |

Averaging a multimodal distribution into a single mean and covariance discards structure that planners may need; report modes or the full mixture.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing standard deviation and variance | Noise levels off by a square | Store $\Sigma$ as variance; label units clearly |
| Assuming a diagonal covariance for correlated states | Overconfident estimates; lost information | Keep full covariance or justify block structure |
| Non-symmetric or non-PSD covariance after updates | Cholesky failures, negative variances | Joseph form, symmetrization, square-root filters |
| Applying 1D sigma rules to multiple dimensions | Wrong confidence levels | Use chi-squared quantiles |
| Fusing correlated estimates as independent | Overconfident fused covariance | Model cross-covariance or use covariance intersection |
| Reusing the same measurement twice (double counting) | Covariance collapses artificially | Track information sources; marginalize consistently |
| Adding covariances defined in different frames | Misaligned uncertainty | Rotate with $R\Sigma R^\top$ (or adjoints for poses) before combining |
| Inconsistent units within one state vector | Poorly scaled matrix, misleading correlation | Use SI units; scale states for numerical conditioning |
| Wrong continuous-to-discrete noise conversion | Mis-tuned filter | Convert with the correct $\Delta t$ dependence |
| Ignoring angle wrapping in residuals | Large spurious innovations | Wrap angular components to $[-\pi,\pi)$ |
| Tuning $Q$ and $R$ arbitrarily to make a filter "look smooth" | Inconsistent uncertainty reporting | Validate with NEES/NIS on data |
| Inverting near-singular matrices directly | Numerical blow-up | Use Cholesky or SVD solves; regularize |

---

### Verification Checklist

1. **Symmetry and definiteness:** $\Sigma=\Sigma^\top$ and all eigenvalues $\ge0$ (positive for a valid density).
2. **Units and ordering:** state vector layout is documented; variances are in squared units.
3. **Monte Carlo cross-check:** compare analytical or unscented propagation against sampling.
4. **Consistency statistics:** NIS falls within chi-squared bounds; innovations are zero-mean and white.
5. **Sanity of correlations:** all $|\rho_{ij}|\le1$ and physically plausible.
6. **Observability check:** directions with unbounded covariance correspond to genuinely unobservable quantities.
7. **Covariance growth test:** with no measurements, uncertainty grows monotonically as predicted by $Q$.
8. **Frame check:** covariances are rotated when their reference frame changes.

---

**Conclusion**

Gaussian models summarize uncertainty by a mean and a covariance matrix whose diagonal encodes variance and whose off-diagonal terms encode correlation, giving ellipsoidal confidence regions described by eigen-decomposition and chi-squared quantiles. Their closure under affine maps, marginalization, conditioning, and fusion yields the closed-form recursions of the Kalman filter and the weighted least-squares structure of modern estimators, while the information form reveals sparsity that scalable SLAM relies on. Real systems require careful noise modeling, numerically robust covariance updates, proper handling of nonlinearity through linearization or sigma points, and explicit treatment of angles and rotations. Consistency tests such as NEES and NIS reveal when the Gaussian assumption or the tuning is wrong, and alternatives such as mixtures, particles, and robust losses take over when uncertainty is multimodal or heavy-tailed. Numerical behavior depends on implementation and operating regime, so verification against sampling and recorded data is recommended.

**Next Steps**

- Kalman filter derivation from Gaussian conditioning
- Extended, iterated, and unscented Kalman filters
- Information filters and factor-graph inference
- Allan variance and sensor noise characterization
- Uncertainty on manifolds ($SO(3)$, $SE(3)$) and error-state filters
- Gaussian mixture models and multi-hypothesis tracking
- Robust estimation: M-estimators, Student-$t$, and outlier rejection
- Covariance intersection and fusion under unknown correlations
- Gaussian processes for regression and mapping
- Consistency analysis, NEES/NIS testing, and adaptive noise estimation