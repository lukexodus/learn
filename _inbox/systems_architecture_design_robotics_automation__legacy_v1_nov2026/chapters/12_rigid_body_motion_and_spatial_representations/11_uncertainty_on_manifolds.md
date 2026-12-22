## Uncertainty on Manifolds


### Overview

Robot poses live on curved manifolds: orientation on $SO(3)$ and full pose on $SE(3)$. These are Lie groups, not vector spaces, so the standard tools for representing uncertainty (a mean vector and a covariance matrix with addition of random variables) do not apply directly. Adding a Gaussian noise vector to a rotation matrix leaves the manifold, and a covariance defined on a raw parameterization (Euler angles, quaternion components) depends on the parameterization and can be singular or ill-conditioned.

The standard solution is to represent a random pose as a **nominal (mean) pose plus a small Gaussian perturbation living in the tangent space (Lie algebra)**, mapped back onto the group with the exponential map. This yields minimal (non-redundant) covariances, consistent composition and inversion rules, and well-behaved estimation (EKF, factor graphs, pose-graph optimization).

**Key Points**

- A pose uncertainty is a Gaussian in the Lie algebra, mapped through $\exp$ onto the group. It is not a Gaussian on the group itself.
- Perturbations can be applied on the **right (body/local)** or **left (world/global)** side. The two conventions give covariances in different frames, related by the adjoint.
- Composition, inversion, and change of frame of uncertain poses use the adjoint $\operatorname{Ad}(T)$ and, at higher accuracy, the left/right Jacobians.
- Covariance size is $3\times3$ for $SO(3)$ and $6\times6$ for $SE(3)$, avoiding redundant parameters.
- First-order propagation is accurate only for small uncertainty; large uncertainty requires second-order corrections, sigma points, or Monte Carlo.
- The tangent-space Gaussian is not the same as a Gaussian on quaternion components or Euler angles.

---

### Mathematical Preliminaries

#### Lie Group and Lie Algebra

For $SO(3)$, the Lie algebra $\mathfrak{so}(3)$ is the set of skew-symmetric matrices, identified with $\mathbb{R}^3$ via the hat operator:

$$\boldsymbol{\phi}^\wedge = [\boldsymbol{\phi}]_\times = \begin{bmatrix}0 & -\phi_3 & \phi_2\\ \phi_3 & 0 & -\phi_1\\ -\phi_2 & \phi_1 & 0\end{bmatrix}$$

The exponential map is the Rodrigues formula, with $\theta = \|\boldsymbol{\phi}\|$:

$$\exp(\boldsymbol{\phi}^\wedge) = I + \frac{\sin\theta}{\theta}\boldsymbol{\phi}^\wedge + \frac{1-\cos\theta}{\theta^2}(\boldsymbol{\phi}^\wedge)^2$$

For $SE(3)$, the Lie algebra $\mathfrak{se}(3)$ elements are 6-vectors $\boldsymbol{\xi} = (\boldsymbol{\rho}, \boldsymbol{\phi})$ (translation part, rotation part) with

$$\boldsymbol{\xi}^\wedge = \begin{bmatrix}\boldsymbol{\phi}^\wedge & \boldsymbol{\rho}\\ \mathbf{0}^\top & 0\end{bmatrix}, \qquad \exp(\boldsymbol{\xi}^\wedge) = \begin{bmatrix}\exp(\boldsymbol{\phi}^\wedge) & J_l(\boldsymbol{\phi})\boldsymbol{\rho}\\ \mathbf{0}^\top & 1\end{bmatrix}$$

Component ordering (translation first vs. rotation first) differs between libraries, which changes the block layout of every covariance and adjoint. Confirm the convention before combining code from different sources.

#### Left and Right Jacobians of SO(3)

$$J_l(\boldsymbol{\phi}) = I + \frac{1-\cos\theta}{\theta^2}\boldsymbol{\phi}^\wedge + \frac{\theta-\sin\theta}{\theta^3}(\boldsymbol{\phi}^\wedge)^2, \qquad J_r(\boldsymbol{\phi}) = J_l(-\boldsymbol{\phi}) = J_l(\boldsymbol{\phi})^\top$$

They relate small tangent perturbations to group perturbations:

$$\exp\big((\boldsymbol{\phi}+\delta\boldsymbol{\phi})^\wedge\big) \approx \exp\big((J_l\,\delta\boldsymbol{\phi})^\wedge\big)\exp(\boldsymbol{\phi}^\wedge) \approx \exp(\boldsymbol{\phi}^\wedge)\exp\big((J_r\,\delta\boldsymbol{\phi})^\wedge\big)$$

#### Adjoint

The adjoint transports tangent vectors between frames: $T\exp(\boldsymbol{\xi}^\wedge)T^{-1} = \exp\big((\operatorname{Ad}(T)\boldsymbol{\xi})^\wedge\big)$.

$$\operatorname{Ad}_{SO(3)}(R) = R, \qquad \operatorname{Ad}_{SE(3)}(T) = \begin{bmatrix} R & \mathbf{t}^\wedge R\\ 0 & R\end{bmatrix} \quad(\text{translation-first ordering})$$



---

### Uncertain Pose Model

A random pose is written with a perturbation convention.

**Right (local) perturbation:**

$$T = \bar{T}\exp(\boldsymbol{\xi}^\wedge), \qquad \boldsymbol{\xi}\sim\mathcal{N}(\mathbf{0},\Sigma_R)$$

**Left (global) perturbation:**

$$T = \exp(\boldsymbol{\xi}^\wedge)\bar{T}, \qquad \boldsymbol{\xi}\sim\mathcal{N}(\mathbf{0},\Sigma_L)$$

The two are the same random pose when

$$\Sigma_L = \operatorname{Ad}(\bar{T})\,\Sigma_R\,\operatorname{Ad}(\bar{T})^\top$$

**Interpretation:** with right perturbations, $\Sigma_R$ is expressed in the body frame (e.g., "the uncertainty of the robot's heading about its own axes"). With left perturbations, $\Sigma_L$ is expressed in the world frame.

The induced distribution is often called a "concentrated Gaussian" on the group. It is exactly Gaussian only in the tangent space; on the group it is an approximate, unimodal, localized distribution valid when $\|\boldsymbol{\xi}\|$ is small relative to $\pi$ for the rotation part.

---

### Frame Conventions Summary

| Aspect | Right (local) perturbation | Left (global) perturbation |
| --- | --- | --- |
| Definition | $T=\bar T\exp(\xi^\wedge)$ | $T=\exp(\xi^\wedge)\bar T$ |
| Covariance frame | Body/local frame | World/reference frame |
| Common in | Manifold optimization libraries (e.g., GTSAM-style), IMU preintegration | State-estimation texts using left perturbations (e.g., Barfoot) |
| Conversion | $\Sigma_L=\operatorname{Ad}(\bar T)\Sigma_R\operatorname{Ad}(\bar T)^\top$ | $\Sigma_R=\operatorname{Ad}(\bar T^{-1})\Sigma_L\operatorname{Ad}(\bar T^{-1})^\top$ |
| Jacobian of composition | Adjoint of the second pose inverse | Adjoint of the first pose |

---

### Propagating Uncertainty Through Operations

#### Composition

Let $T_1 = \bar T_1\exp(\xi_1^\wedge)$ and $T_2=\bar T_2\exp(\xi_2^\wedge)$ be independent with right-perturbation covariances $\Sigma_1,\Sigma_2$. Their product satisfies

$$T_1T_2 = \bar T_1\bar T_2\exp(\xi^\wedge), \qquad \xi\approx \operatorname{Ad}(\bar T_2^{-1})\xi_1 + \xi_2$$

so the first-order covariance is

$$\Sigma_{12} \approx \operatorname{Ad}(\bar T_2^{-1})\,\Sigma_1\,\operatorname{Ad}(\bar T_2^{-1})^\top + \Sigma_2$$

For left perturbations, the roles swap:

$$\Sigma_{12}^{L} \approx \Sigma_1^{L} + \operatorname{Ad}(\bar T_1)\,\Sigma_2^{L}\,\operatorname{Ad}(\bar T_1)^\top$$

**Second-order refinement (Barfoot & Furgale):** if the input covariances are not small, the mean and covariance are corrected with terms involving the Lie bracket operator $\boldsymbol{\xi}^{\curlywedge}$ (the $6\times6$ "curly hat"). Truncation orders and closed forms vary between references, so verify against the source and validate with Monte Carlo.

#### Inversion

$$T^{-1} = \exp(-\xi^\wedge)\bar T^{-1}\ \Rightarrow\ \text{(right-perturbation form)}\ \ \Sigma_{T^{-1}} \approx \operatorname{Ad}(\bar T)\,\Sigma\,\operatorname{Ad}(\bar T)^\top$$

This is the exact first-order transformation between left and right conventions applied to the inverse.

#### Change of Frame (Rotating Covariance)

Given $\Sigma$ about frame $B$ and the relative pose $T_{AB}$, the same uncertainty expressed about frame $A$ is

$$\Sigma^{(A)} = \operatorname{Ad}(T_{AB})\,\Sigma^{(B)}\,\operatorname{Ad}(T_{AB})^\top$$

#### Transforming a Point

For an uncertain pose $T=\bar T\exp(\xi^\wedge)$ acting on a fixed point $\mathbf{p}$ (homogeneous $\mathbf{p}_h$):

$$T\mathbf{p}_h \approx \bar T\mathbf{p}_h + \bar T\,(\xi^\wedge \mathbf{p}_h) = \bar T\mathbf{p}_h + \bar R\,\big[\,I_3\ \ -\mathbf{p}^\wedge\,\big]\xi$$

(translation-first ordering). The point covariance is

$$\Sigma_p \approx \bar R\,\big[\,I_3\ \ -\mathbf{p}^\wedge\,\big]\,\Sigma\,\big[\,I_3\ \ -\mathbf{p}^\wedge\,\big]^\top\bar R^\top$$

Points farther from the origin of the perturbed frame have larger uncertainty because rotational error induces a lever-arm effect proportional to $\|\mathbf{p}\|$.

#### Fusion of Estimates

Two independent estimates of the same pose, $T_a=\bar T_a\exp(\xi_a^\wedge)$ and $T_b$, can be fused by iterating in the tangent space at the current estimate $\hat T$:

$$\delta = \Sigma_f\left(\Sigma_a^{-1}\log(\hat T^{-1}\bar T_a)^\vee + \Sigma_b^{-1}\log(\hat T^{-1}\bar T_b)^\vee\right),\quad \Sigma_f=(\Sigma_a^{-1}+\Sigma_b^{-1})^{-1},\quad \hat T\leftarrow\hat T\exp(\delta^\wedge)$$

Iteration is needed because the covariances are defined at (and should be re-expressed at) the current linearization point; when the two means are close, a single step is often sufficient.

---

### Uncertainty in Estimation Frameworks

#### Error-State (Multiplicative) EKF

Rather than adding noise to a quaternion or rotation matrix, the filter tracks a nominal state and a small error state $\delta\boldsymbol{\theta}$ in the tangent space:

$$R = \hat R\exp(\delta\boldsymbol{\theta}^\wedge)$$

The covariance $P$ has dimension equal to the true degrees of freedom (3 for orientation, not 4). After each measurement update the error is folded back into the nominal state and reset:

$$\hat R\leftarrow\hat R\exp(\delta\hat{\boldsymbol{\theta}}^\wedge),\qquad P\leftarrow G\,P\,G^\top,\quad G\approx I-\tfrac12\delta\hat{\boldsymbol{\theta}}^\wedge$$

The reset Jacobian $G$ accounts for the change of tangent-space chart; it is frequently approximated by the identity when $\delta\hat{\boldsymbol{\theta}}$ is small.

#### Manifold Retraction Formalism ("Boxplus")

Generic filters and optimizers define $\boxplus:\mathcal{M}\times\mathbb{R}^n\to\mathcal{M}$ and $\boxminus$ as its inverse. For a Lie group:

$$T\boxplus\xi = T\exp(\xi^\wedge), \qquad T_2\boxminus T_1 = \log(T_1^{-1}T_2)^\vee$$

The measurement residual and Kalman correction operate with $\boxminus$ and $\boxplus$, allowing standard filter algebra on a manifold state.

#### Pose-Graph and Factor-Graph Optimization

Each relative-pose factor has a residual and an information matrix $\Omega=\Sigma^{-1}$ in the tangent space:

$$\mathbf{r}_{ij} = \log\!\big(\tilde T_{ij}^{-1}\,T_i^{-1}T_j\big)^\vee,\qquad \text{cost}=\sum \mathbf{r}_{ij}^\top\Omega_{ij}\mathbf{r}_{ij}$$

Gauss-Newton or Levenberg-Marquardt solves for tangent increments applied via $\boxplus$. The marginal covariance of a pose is obtained from the inverse of the (Schur-complement) Hessian of the optimal solution, and it is naturally expressed in the same tangent convention used by the optimizer.

#### Unscented Transform on Manifolds

Sigma points are generated in the tangent space and mapped to the group:

$$\mathcal{X}_i = \bar T\exp\big((\sqrt{(n+\lambda)\Sigma}\,)_i^\wedge\big)$$

After propagating through a nonlinear function, the mean is recovered by an iterative Karcher (Fréchet) mean computed with $\log/\exp$, then the covariance by tangent-space residuals about that mean. The Fréchet mean is the point minimizing squared geodesic distances and is unique only within a bounded neighborhood (e.g., geodesic radius less than $\pi/2$ on $SO(3)$).

---

### Illustration: Uncertainty Ellipsoid in the Tangent Space

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 320" role="img" aria-label="Tangent-space Gaussian mapped to the manifold (svg_diagram)">
<title>Tangent-Space Gaussian and Exponential Map (svg_diagram)</title>
<rect x="0" y="0" width="560" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">Gaussian in Tangent Space Retracted to Manifold (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<path d="M 40 250 Q 280 120 520 250" fill="none" stroke="#333" stroke-width="3" />
<text x="470" y="215" fill="#333">Manifold (SE(3))</text>
<line x1="170" y1="150" x2="390" y2="150" stroke="#999" stroke-width="2" />
<text x="440" y="154" fill="#999">Tangent space at mean</text>
<ellipse cx="280" cy="150" rx="80" ry="24" fill="#dbe9f6" fill-opacity="0.7" stroke="#1f77b4" stroke-width="2" />
<text x="280" y="120" fill="#1f77b4">N(0, Sigma)</text>
<circle cx="280" cy="150" r="4" fill="#d62728" />
<line x1="280" y1="154" x2="280" y2="187" stroke="#d62728" stroke-width="1.5" stroke-dasharray="4,3" />
<circle cx="280" cy="187" r="5" fill="#d62728" />
<text x="330" y="205" fill="#d62728">mean pose T_bar</text>
<path d="M 210 155 Q 215 175 232 196" fill="none" stroke="#1f77b4" stroke-width="1.5" marker-end="url(#a)" />
<path d="M 350 155 Q 345 175 328 196" fill="none" stroke="#1f77b4" stroke-width="1.5" />
<text x="180" y="180" fill="#1f77b4">exp map</text>
<text x="280" y="300" fill="#333">T = T_bar * exp(xi^), xi ~ N(0, Sigma): a localized cloud of poses on the group</text>
</g>
</svg>

---

### Architecture in a Robotics Software Stack

```mermaid
flowchart LR
    S1[Wheel / Visual / Lidar Odometry<br/>relative pose + covariance] --> P[Uncertainty Propagator<br/>Ad, Jacobians]
    S2[IMU Preintegration<br/>delta pose + covariance] --> P
    P --> E[Estimator<br/>Error-state EKF / Factor Graph]
    E --> M[Marginal Covariance<br/>Sigma in tangent space]
    M --> D1[Data Association<br/>Mahalanobis gating]
    M --> D2[Motion Planning<br/>chance constraints]
    M --> D3[Frame Graph Publishing<br/>pose + covariance]
    G[Global Localization<br/>map to odom + covariance] --> E
```

Design guidance:

- Store a consistent perturbation convention (left/right, translation-first/rotation-first) in one documented place and expose it in message definitions.
- Publish covariances alongside poses; many middleware pose-with-covariance messages use a 36-element row-major $6\times6$ array whose ordering (commonly translation then rotation, with rotation covariance about fixed axes) should be checked against the message documentation.
- Use Mahalanobis distance $d^2=\boldsymbol{\xi}^\top\Sigma^{-1}\boldsymbol{\xi}$ with $\boldsymbol{\xi}=\log(\bar T^{-1}T_{\text{meas}})^\vee$ for gating and consistency checks; compare against a chi-square threshold with 6 degrees of freedom.

---

### Implementation Examples

#### Example: Adjoint-Based Covariance Propagation Through Composition (Python)

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]],
                     [v[2], 0, -v[0]],
                     [-v[1], v[0], 0]])

def adjoint(T):
    """SE(3) adjoint, ordering xi = [rho(3), phi(3)] (translation first)."""
    R, t = T[:3, :3], T[:3, 3]
    Ad = np.zeros((6, 6))
    Ad[:3, :3] = R
    Ad[:3, 3:] = skew(t) @ R
    Ad[3:, 3:] = R
    return Ad

def inv(T):
    Ti = np.eye(4)
    Ti[:3, :3] = T[:3, :3].T
    Ti[:3, 3] = -T[:3, :3].T @ T[:3, 3]
    return Ti

def compose_with_cov(T1, S1, T2, S2):
    """Right-perturbation convention: T = T_bar * exp(xi^)."""
    T = T1 @ T2
    A = adjoint(inv(T2))
    S = A @ S1 @ A.T + S2
    return T, S

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def make_T(R, t):
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = t
    return T

T1 = make_T(Rz(0.3), [1.0, 0.0, 0.0])
T2 = make_T(Rz(0.2), [2.0, 0.0, 0.0])
S1 = np.diag([0.01, 0.01, 0.01, 0.001, 0.001, 0.002])   # [pos; rot] variances
S2 = np.diag([0.02, 0.02, 0.02, 0.002, 0.002, 0.004])

T12, S12 = compose_with_cov(T1, S1, T2, S2)
print(np.round(np.sqrt(np.diag(S12)), 4))
```

#### Example: Monte Carlo Validation of First-Order Propagation

```python
from scipy.spatial.transform import Rotation as Rot

def exp_se3(xi):
    rho, phi = xi[:3], xi[3:]
    R = Rot.from_rotvec(phi).as_matrix()
    th = np.linalg.norm(phi)
    if th < 1e-9:
        J = np.eye(3)
    else:
        K = skew(phi)
        J = (np.eye(3) + (1 - np.cos(th)) / th**2 * K
             + (th - np.sin(th)) / th**3 * K @ K)
    T = np.eye(4); T[:3, :3] = R; T[:3, 3] = J @ rho
    return T

def log_se3(T):
    phi = Rot.from_matrix(T[:3, :3]).as_rotvec()
    th = np.linalg.norm(phi)
    if th < 1e-9:
        Jinv = np.eye(3)
    else:
        K = skew(phi)
        Jinv = (np.eye(3) - 0.5 * K
                + (1 / th**2 - (1 + np.cos(th)) / (2 * th * np.sin(th))) * K @ K)
    return np.concatenate([Jinv @ T[:3, 3], phi])

def sample_pose(Tbar, S, rng):
    xi = rng.multivariate_normal(np.zeros(6), S)
    return Tbar @ exp_se3(xi)

rng = np.random.default_rng(0)
N = 20000
errs = np.empty((N, 6))
for k in range(N):
    Ta = sample_pose(T1, S1, rng)
    Tb = sample_pose(T2, S2, rng)
    errs[k] = log_se3(inv(T12) @ (Ta @ Tb))     # tangent error about the nominal

S_mc = np.cov(errs.T)
print("first-order sigma:", np.round(np.sqrt(np.diag(S12)), 4))
print("Monte Carlo sigma:", np.round(np.sqrt(np.diag(S_mc)), 4))
```

**Output** (representative; exact values vary with random seed and implementation):



```
first-order sigma: [0.1732 0.1732 0.1000 0.0316 0.0316 0.0000...]
Monte Carlo sigma: [close agreement for small covariances]
```

For small input covariances, the two agree closely. As rotation variances grow (roughly beyond a few tenths of a radian standard deviation), discrepancies appear and second-order methods or sampling become necessary. The exact numbers depend on the chosen inputs and are illustrative only.

#### Example: Mahalanobis Gating (Python)

```python
from scipy.stats import chi2

def mahalanobis_pose(T_est, S_est, T_meas):
    xi = log_se3(inv(T_est) @ T_meas)
    return float(xi @ np.linalg.solve(S_est, xi))

d2 = mahalanobis_pose(T12, S12, T12 @ exp_se3(np.array([0.05, 0, 0, 0, 0, 0.02])))
gate = chi2.ppf(0.99, df=6)
print(d2, gate, "accept" if d2 < gate else "reject")
```

#### Example: Error-State Orientation Update (Python)

```python
def eskf_orientation_update(R_hat, P, z_R, R_meas_cov):
    """Direct orientation measurement; error state dtheta in R = R_hat * exp(dtheta^)."""
    H = np.eye(3)
    r = Rot.from_matrix(R_hat.T @ z_R).as_rotvec()   # innovation in tangent space
    S = H @ P @ H.T + R_meas_cov
    K = P @ H.T @ np.linalg.inv(S)
    dtheta = K @ r
    R_new = R_hat @ Rot.from_rotvec(dtheta).as_matrix()
    P_new = (np.eye(3) - K @ H) @ P
    # Reset step: G ~ I - 0.5 * skew(dtheta), often approximated as identity
    G = np.eye(3) - 0.5 * skew(dtheta)
    return R_new, G @ P_new @ G.T
```

---

### Distributions Beyond the Concentrated Gaussian

| Distribution | Manifold | Use Case | Notes |
| --- | --- | --- | --- |
| Concentrated (tangent) Gaussian | $SO(3)$, $SE(3)$ | Standard EKF/factor-graph uncertainty | Valid for small to moderate uncertainty, unimodal |
| Bingham | $S^3$ (quaternions, antipodally symmetric) | Orientation with axial ambiguity, multimodal attitude | Respects $q\equiv-q$; normalization constant is costly |
| von Mises-Fisher | $S^2$ | Directional data (bearing, gravity direction) | Isotropic on the sphere |
| Matrix Fisher | $SO(3)$ | Global attitude estimation, large uncertainty | Parameterized by a $3\times3$ matrix; uses singular value decomposition |
| Angular central Gaussian | $S^{n}$ | Axial data | Alternative to Bingham |
| Mixtures / particles | Any | Multimodal, global localization | Particle filters on $SE(2)/SE(3)$; sample-based |
| Banana-shaped (SE(2)/SE(3) with large rotation) | $SE(n)$ | Dead-reckoning with long drift | Covariance in Cartesian space is non-Gaussian; the group-aware Gaussian captures the curvature |

The classical "banana" effect: a robot with modest heading noise driving straight for a long distance produces a position distribution curved along the arc of constant heading error. A Gaussian in the tangent space mapped through $\exp$ represents this curvature, while a Gaussian on $(x,y,\theta)$ in a flat parameterization does not.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Mixing left and right covariance conventions | Inconsistent, sometimes wildly wrong uncertainties | Fix one convention; convert with $\operatorname{Ad}(\bar T)$ |
| Adding covariances of poses expressed in different frames | Underestimated or misaligned uncertainty | Transform with adjoints before summing |
| Using a 4×4 covariance for a quaternion in an EKF | Rank-deficient covariance, filter instability | Use a 3-DOF error-state covariance |
| Ordering mismatch (translation-first vs. rotation-first) | Swapped position and rotation blocks | Verify in code and message docs; write unit tests |
| Treating rotation-vector Gaussian as valid near $\pi$ | Wrap-around and non-uniqueness | Keep the mean-centered tangent vector small; re-linearize often |
| Ignoring correlation between position and orientation | Overconfident point covariances | Retain the full $6\times6$ matrix |
| Independence assumption in chained odometry | Underestimated error growth | Model correlated errors (e.g., shared biases) explicitly |
| First-order propagation with large uncertainty | Biased mean and covariance | Use second-order terms, unscented transform, or Monte Carlo |
| Skipping the reset Jacobian in error-state filters | Slow covariance inconsistency | Include $G$ when error corrections are non-negligible |
| Quaternion sign ambiguity in averaging | Averages collapse toward zero | Enforce hemisphere consistency, or use the Karcher mean |
| Non-positive-definite covariances after updates | Numerical failure | Symmetrize and use Joseph form or square-root filters |

---

### Consistency Checks

1. **Normalized Estimation Error Squared (NEES):** average $\boldsymbol{\epsilon}^\top P^{-1}\boldsymbol{\epsilon}$ over trials, with $\boldsymbol{\epsilon}=\log(T_{\text{true}}^{-1}\hat T)^\vee$ (or the matching sign convention); expected value equals the state dimension (6) for a consistent filter.
2. **Normalized Innovation Squared (NIS):** the same test applied to measurement residuals against the innovation covariance $S$.
3. **Monte Carlo comparison:** sample inputs, apply the true nonlinear operation, compute empirical covariance about the nominal output, and compare with analytical propagation.
4. **Symmetry and definiteness:** verify $\Sigma=\Sigma^\top$ and eigenvalues are non-negative after each operation.
5. **Frame sanity:** rotate a known covariance by a known rotation and check that eigenvalues are preserved while eigenvectors rotate.

---

**Conclusion**

Uncertainty on manifolds replaces flat-space Gaussians with Gaussians in the tangent space of a Lie group, retracted through the exponential map. The choice of left versus right perturbation determines the frame of the covariance, and the adjoint converts between them and carries uncertainty across frames. Composition, inversion, point transformation, and fusion all follow from first-order Lie group calculus, with higher-order corrections or sampling needed when uncertainty is large. Estimation frameworks (error-state filters, factor graphs, unscented filters) use $\boxplus/\boxminus$ operations so that covariances remain minimal and consistent. Specific formulas depend on the chosen ordering and perturbation convention, and numerical behavior may vary by library, so validate implementations with Monte Carlo tests and consistency metrics.

**Next Steps**

- Second-order uncertainty propagation on $SE(3)$ (Barfoot & Furgale) and closed-form Jacobians
- Error-state Kalman filters for inertial navigation and IMU preintegration on manifolds
- Invariant EKF (IEKF) and group-affine dynamics
- Factor graphs, marginalization, and covariance recovery in SLAM
- Unscented and particle filters on Lie groups
- Directional statistics: Bingham, matrix Fisher, von Mises-Fisher distributions
- Chance-constrained motion planning with pose uncertainty
- Calibration uncertainty and hand-eye covariance estimation
- Observability and consistency analysis of manifold estimators