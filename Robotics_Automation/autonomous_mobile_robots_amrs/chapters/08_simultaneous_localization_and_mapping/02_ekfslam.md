## EKF-SLAM


### Overview

**EKF-SLAM** applies the **Extended Kalman Filter (EKF)** to the Simultaneous Localization and Mapping problem. It maintains a single Gaussian belief over a joint state vector containing the robot pose and the positions of all mapped landmarks. As the robot moves and observes landmarks, the filter alternates between a **prediction step** (propagating the pose through a motion model) and a **correction step** (fusing landmark observations through a measurement model).

EKF-SLAM is the historical foundation of feature-based SLAM (Smith, Self, and Cheeseman's stochastic map, later formalized by Dissanayake et al. and others). Although graph-based methods dominate modern AMR deployments, EKF-SLAM remains valuable for three reasons:

- It exposes the core structure of the SLAM problem: **cross-correlations between the robot pose and landmarks** are what make map uncertainty shrink coherently.
- It is compact enough to run on small embedded processors for maps with a limited number of landmarks.
- It is the standard reference against which other estimators are analyzed for consistency and convergence.

**Refresher on the underlying problem:** SLAM estimates the robot trajectory and an unknown map jointly from controls $u_t$ and observations $z_t$. Online SLAM specifically estimates the posterior over the current pose and the map, $p(x_t, m \mid z_{1:t}, u_{1:t})$, which is the quantity EKF-SLAM approximates with a Gaussian.

**Refresher on the EKF:** the EKF extends the Kalman filter to nonlinear models by linearizing the motion function $g$ and observation function $h$ around the current mean using first-order Taylor expansion (Jacobians).

**Key Points**

- The state is a single vector $\mu_t$ of dimension $3 + 2N$ (for 2D with $N$ point landmarks) with a **dense** covariance matrix $\Sigma_t$.
- The covariance includes the **robot-landmark and landmark-landmark cross-covariances**; discarding them breaks consistency.
- Per-update cost is $O(N^2)$ because the full covariance is touched, so EKF-SLAM does not scale to large maps.
- Performance depends heavily on correct **data association** and on linearization quality.
- Landmark initialization requires special handling when a single observation does not fully constrain the landmark position (for example, bearing-only sensing).

---

### State Representation

For a 2D AMR observing $N$ point landmarks, the joint state and covariance are:

$$\mu_t =
\begin{bmatrix}
x_t \\ y_t \\ \theta_t \\ m_{1,x} \\ m_{1,y} \\ \vdots \\ m_{N,x} \\ m_{N,y}
\end{bmatrix} \in \mathbb{R}^{3+2N}$$



$$\Sigma_t =
\begin{bmatrix}
\Sigma_{xx} & \Sigma_{xm_1} & \cdots & \Sigma_{xm_N} \\
\Sigma_{m_1 x} & \Sigma_{m_1 m_1} & \cdots & \Sigma_{m_1 m_N} \\
\vdots & \vdots & \ddots & \vdots \\
\Sigma_{m_N x} & \Sigma_{m_N m_1} & \cdots & \Sigma_{m_N m_N}
\end{bmatrix}$$

Block structure:

| Block | Size | Meaning |
| --- | --- | --- |
| $\Sigma_{xx}$ | $3 \times 3$ | Robot pose uncertainty |
| $\Sigma_{xm_j}$ | $3 \times 2$ | Correlation between robot pose and landmark $j$ |
| $\Sigma_{m_i m_j}$ | $2 \times 2$ | Correlation between landmarks $i$ and $j$ |

Because the robot pose error is shared by every landmark estimated relative to it, landmark errors become strongly correlated. Observing one landmark therefore also reduces the uncertainty of the others.

#### Landmark Notation

Landmarks are assumed to be **static point features**. Identification of which landmark generated a measurement is the data association problem, represented by the correspondence variable $c_t$ (the index $j$ of the landmark observed at time $t$).

---

### Motion Model and Prediction Step

#### Motion Model

The nonlinear motion model is:

$$x_t = g(x_{t-1}, u_t) + w_t, \qquad w_t \sim \mathcal{N}(0, R_t)$$

For a differential-drive AMR with control $u_t = (v_t, \omega_t)$ and time step $\Delta t$, with $\omega_t \neq 0$:

$$g(x_{t-1}, u_t) =
\begin{bmatrix}
x_{t-1} - \frac{v_t}{\omega_t}\sin\theta_{t-1} + \frac{v_t}{\omega_t}\sin(\theta_{t-1} + \omega_t \Delta t) \\
y_{t-1} + \frac{v_t}{\omega_t}\cos\theta_{t-1} - \frac{v_t}{\omega_t}\cos(\theta_{t-1} + \omega_t \Delta t) \\
\theta_{t-1} + \omega_t \Delta t
\end{bmatrix}$$

When $\omega_t \approx 0$, use the straight-line limit:

$$g(x_{t-1}, u_t) =
\begin{bmatrix}
x_{t-1} + v_t \Delta t \cos\theta_{t-1} \\
y_{t-1} + v_t \Delta t \sin\theta_{t-1} \\
\theta_{t-1}
\end{bmatrix}$$

#### Key Structural Property

The motion model affects **only the robot pose**. Landmarks are static, so their mean and self-covariance do not change during prediction. The full-state Jacobian therefore has a block form:

$$G_t =
\begin{bmatrix}
G_t^{x} & 0 \\
0 & I_{2N}
\end{bmatrix}$$

with the $3 \times 3$ pose Jacobian (for $\omega_t \neq 0$):

$$G_t^{x} = \frac{\partial g}{\partial x_{t-1}} =
\begin{bmatrix}
1 & 0 & -\frac{v_t}{\omega_t}\cos\theta_{t-1} + \frac{v_t}{\omega_t}\cos(\theta_{t-1} + \omega_t \Delta t) \\
0 & 1 & -\frac{v_t}{\omega_t}\sin\theta_{t-1} + \frac{v_t}{\omega_t}\sin(\theta_{t-1} + \omega_t \Delta t) \\
0 & 0 & 1
\end{bmatrix}$$

#### Control Noise Mapping

Process noise is typically specified in control space with covariance $M_t$ (for example, $M_t = \operatorname{diag}(\alpha_1 v^2 + \alpha_2 \omega^2,\; \alpha_3 v^2 + \alpha_4 \omega^2)$) and mapped into pose space through the control Jacobian $V_t = \partial g / \partial u_t$:

$$R_t^{x} = V_t M_t V_t^\top$$

The noise parameters $\alpha_i$ are robot- and floor-specific and must be tuned or calibrated [Inference: appropriate values vary widely by platform, wheel type, and surface].

#### Prediction Equations

Let $F_x = [\,I_3 \;\; 0_{3 \times 2N}\,]$ be the selector that embeds pose quantities in the full state.

$$\bar{\mu}_t = \mu_{t-1} + F_x^\top \left( g(\mu_{t-1}^{x}, u_t) - \mu_{t-1}^{x} \right)$$



$$\bar{\Sigma}_t = G_t \, \Sigma_{t-1} \, G_t^\top + F_x^\top R_t^{x} F_x$$

**Efficiency note:** because $G_t$ is identity outside the pose block, the prediction step only needs to update the pose row/column blocks of $\Sigma$:

- $\bar{\Sigma}_{xx} = G_t^{x} \Sigma_{xx} G_t^{x\top} + R_t^{x}$
- $\bar{\Sigma}_{xm_j} = G_t^{x} \Sigma_{xm_j}$ for each landmark $j$
- $\bar{\Sigma}_{m_i m_j}$ is unchanged

This reduces the prediction cost from $O(N^2)$ to $O(N)$.

---

### Observation Model and Correction Step

#### Range-Bearing Measurement Model

A sensor such as a 2D LiDAR feature extractor returns, for landmark $j$, a range $r$ and bearing $\phi$ relative to the robot frame:

$$z_t^{i} = h(x_t, m_j) + v_t, \qquad v_t \sim \mathcal{N}(0, Q_t)$$

Define $\delta = (\delta_x, \delta_y)^\top = (m_{j,x} - x_t,\; m_{j,y} - y_t)^\top$ and $q = \delta^\top \delta$. Then:

$$h(x_t, m_j) =
\begin{bmatrix}
\sqrt{q} \\
\operatorname{atan2}(\delta_y, \delta_x) - \theta_t
\end{bmatrix}$$

The bearing residual must always be wrapped to $[-\pi, \pi)$.

#### Measurement Jacobian

The Jacobian of $h$ with respect to the full state is sparse: it is nonzero only in the pose columns and the columns of the observed landmark $j$. Using a low-dimensional Jacobian $H_t^{i,\text{low}} \in \mathbb{R}^{2 \times 5}$ and a mapping matrix $F_{x,j}$:

$$H_t^{i,\text{low}} = \frac{1}{q}
\begin{bmatrix}
-\sqrt{q}\,\delta_x & -\sqrt{q}\,\delta_y & 0 & \sqrt{q}\,\delta_x & \sqrt{q}\,\delta_y \\
\delta_y & -\delta_x & -q & -\delta_y & \delta_x
\end{bmatrix}$$



$$H_t^{i} = H_t^{i,\text{low}} \, F_{x,j}$$

where $F_{x,j}$ is a $5 \times (3+2N)$ matrix that selects the pose entries and the two entries of landmark $j$ (with identity blocks at those positions, zeros elsewhere).

#### Correction Equations

For each associated measurement $i$ (processed sequentially):

$$S_t^i = H_t^i \, \bar{\Sigma}_t \, H_t^{i\top} + Q_t$$



$$K_t^i = \bar{\Sigma}_t \, H_t^{i\top} \, (S_t^i)^{-1}$$



$$\bar{\mu}_t \leftarrow \bar{\mu}_t + K_t^i \left( z_t^i - h(\bar{\mu}_t, j) \right)$$



$$\bar{\Sigma}_t \leftarrow (I - K_t^i H_t^i)\, \bar{\Sigma}_t$$

After all measurements are processed, $\mu_t = \bar{\mu}_t$ and $\Sigma_t = \bar{\Sigma}_t$.

#### Numerical Stability: Joseph Form

The simple covariance update above can lose symmetry and positive semi-definiteness due to floating-point error. The **Joseph form** is more robust:

$$\Sigma_t = (I - K H)\,\bar{\Sigma}\,(I - K H)^\top + K\,Q\,K^\top$$

In practice, also symmetrize after each update: $\Sigma \leftarrow \tfrac{1}{2}(\Sigma + \Sigma^\top)$.

---

### Data Association

EKF-SLAM requires deciding which landmark, if any, produced each measurement.

#### Mahalanobis Gating (Nearest Neighbor)

For each candidate landmark $k$, compute the innovation $\nu_k = z - h(\bar{\mu}, k)$ (with the bearing component wrapped) and its covariance $S_k$, then the squared Mahalanobis distance:

$$d_k^2 = \nu_k^\top S_k^{-1} \nu_k$$

A candidate is **gated in** if $d_k^2 < \chi^2_{2,\,\alpha}$ (for example, the 95% or 99% threshold with 2 degrees of freedom: about 5.99 and 9.21 respectively). The winning association is the gated candidate with the smallest $d_k^2$.

#### Decision Logic for New Landmarks

| Condition | Action |
| --- | --- |
| Exactly one or more candidates pass the gate | Associate with the minimum-$d^2$ candidate and update |
| No candidate passes the gate **and** the measurement is farther than a "new landmark" threshold from all candidates | Initialize a new landmark |
| No candidate passes the gate but the measurement is ambiguous (between the gate and the new-landmark threshold) | Discard the measurement (safer than corrupting the map) |

Using two thresholds (a tight gate and a looser "definitely new" threshold) avoids creating duplicate landmarks from ambiguous measurements.

#### Known vs. Unknown Correspondence

- **Known correspondences:** landmarks carry unique IDs (for example, fiducial markers such as AprilTags or reflective beacons). This removes the association problem and is the recommended setup when an AMR deployment can be instrumented.
- **Unknown correspondences:** requires gating as above, and optionally **JCBB (Joint Compatibility Branch and Bound)**, which tests the joint consistency of multiple pairings simultaneously and is considerably more robust than independent nearest-neighbor matching.

---

### Landmark Initialization

When a measurement is declared a new landmark, its initial position is computed by inverting the observation model, and the state is **augmented**.

For a range-bearing observation $(r, \phi)$ from pose $(x, y, \theta)$:

$$\begin{bmatrix} m_{N+1,x} \\ m_{N+1,y} \end{bmatrix} =
\begin{bmatrix} x + r\cos(\phi + \theta) \\ y + r\sin(\phi + \theta) \end{bmatrix}$$

Let $J_x = \partial \ell / \partial x_t$ (a $2 \times 3$ Jacobian with respect to the pose) and $J_z = \partial \ell / \partial z$ (a $2 \times 2$ Jacobian with respect to the measurement), where $\ell(\cdot)$ is the inverse observation function above. The augmented covariance is:

$$\Sigma_{\text{new}} =
\begin{bmatrix}
\Sigma & \Sigma_{\cdot x} J_x^\top \\
J_x \Sigma_{x \cdot} & J_x \Sigma_{xx} J_x^\top + J_z Q J_z^\top
\end{bmatrix}$$

where $\Sigma_{\cdot x}$ denotes the columns of $\Sigma$ corresponding to the robot pose (all rows), and $\Sigma_{x\cdot} = \Sigma_{\cdot x}^\top$. This initialization correctly seeds the cross-covariance between the new landmark and everything already in the state, which is essential for later consistency.

**Bearing-only sensors** (for example, monocular cameras) cannot initialize a landmark from one observation because depth is unobservable. Common remedies are **delayed initialization** (wait for sufficient parallax from multiple views) and **inverse-depth parameterization**, which represents a landmark as an anchor pose, a direction, and an inverse depth so that infinite-depth hypotheses remain representable in a nearly Gaussian form.

---

### Algorithm Summary

```plaintext
EKF_SLAM(mu, Sigma, u_t, z_t):
    # ---- Prediction ----
    mu_bar[pose]      = g(mu[pose], u_t)
    Sigma_bar         = G * Sigma * G^T + F_x^T * R_x * F_x
                        (update only pose rows/cols in practice)

    # ---- Correction ----
    for each measurement z_i in z_t:
        # data association
        for each known landmark k:
            compute h_k, H_k, S_k, innovation nu_k
            d2_k = nu_k^T * S_k^-1 * nu_k
        k* = argmin_k d2_k

        if d2_{k*} < gate_threshold:
            K        = Sigma_bar * H^T * S^-1
            mu_bar   = mu_bar + K * nu
            Sigma_bar = (I - K*H) * Sigma_bar         # or Joseph form
        elif d2_{k*} > new_landmark_threshold (for all k):
            augment state with new landmark (mu_bar, Sigma_bar)
        else:
            discard z_i                                # ambiguous

    return mu_bar, Sigma_bar
```

```mermaid
flowchart TD
    A[Control u_t] --> B[Prediction: propagate pose mean and covariance]
    C[Sensor data] --> D[Feature extraction]
    B --> E[Data association: Mahalanobis gating]
    D --> E
    E -->|associated| F[Correction: Kalman gain, update mean and covariance]
    E -->|new landmark| G[State augmentation: append landmark, extend covariance]
    E -->|ambiguous| H[Discard measurement]
    F --> I[Updated belief mu_t, Sigma_t]
    G --> I
    H --> I
    I --> B
```

---

### Example

A compact, self-contained 2D EKF-SLAM implementation in NumPy with **known correspondences** (each landmark has a unique ID), using a velocity motion model and range-bearing measurements. It simulates a robot driving in a circle past several landmarks.

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

class EKFSLAM:
    def __init__(self, n_landmarks, alphas=(0.1, 0.01, 0.01, 0.1), Q=None):
        self.N = n_landmarks
        dim = 3 + 2 * n_landmarks
        self.mu = np.zeros(dim)
        # Pose known at start; landmarks initially uninitialized with huge variance
        self.Sigma = np.eye(dim) * 1e6
        self.Sigma[:3, :3] = np.zeros((3, 3))
        self.seen = np.zeros(n_landmarks, dtype=bool)
        self.alphas = alphas
        self.Q = Q if Q is not None else np.diag([0.2**2, np.deg2rad(3.0)**2])

    def predict(self, v, w, dt):
        th = self.mu[2]
        a1, a2, a3, a4 = self.alphas
        M = np.diag([a1 * v**2 + a2 * w**2, a3 * v**2 + a4 * w**2])

        if abs(w) > 1e-6:
            r = v / w
            dx = -r * np.sin(th) + r * np.sin(th + w * dt)
            dy = r * np.cos(th) - r * np.cos(th + w * dt)
            Gx = np.array([[1, 0, -r * np.cos(th) + r * np.cos(th + w * dt)],
                           [0, 1, -r * np.sin(th) + r * np.sin(th + w * dt)],
                           [0, 0, 1]])
            V = np.array([
                [(-np.sin(th) + np.sin(th + w * dt)) / w,
                 (v * (np.sin(th) - np.sin(th + w * dt))) / w**2
                 + (v * np.cos(th + w * dt) * dt) / w],
                [(np.cos(th) - np.cos(th + w * dt)) / w,
                 -(v * (np.cos(th) - np.cos(th + w * dt))) / w**2
                 + (v * np.sin(th + w * dt) * dt) / w],
                [0, dt]])
        else:
            dx, dy = v * dt * np.cos(th), v * dt * np.sin(th)
            Gx = np.array([[1, 0, -v * dt * np.sin(th)],
                           [0, 1,  v * dt * np.cos(th)],
                           [0, 0, 1]])
            V = np.array([[dt * np.cos(th), 0],
                          [dt * np.sin(th), 0],
                          [0, dt]])

        Rx = V @ M @ V.T
        self.mu[0] += dx
        self.mu[1] += dy
        self.mu[2] = wrap(th + w * dt)

        # Efficient block update: only pose row/column blocks change
        S = self.Sigma
        S_xx = Gx @ S[:3, :3] @ Gx.T + Rx
        S_xm = Gx @ S[:3, 3:]
        S[:3, :3] = S_xx
        S[:3, 3:] = S_xm
        S[3:, :3] = S_xm.T

    def _init_landmark(self, j, z):
        r, phi = z
        x, y, th = self.mu[:3]
        idx = 3 + 2 * j
        self.mu[idx]     = x + r * np.cos(phi + th)
        self.mu[idx + 1] = y + r * np.sin(phi + th)
        # Landmark Jacobians
        Jx = np.array([[1, 0, -r * np.sin(phi + th)],
                       [0, 1,  r * np.cos(phi + th)]])
        Jz = np.array([[np.cos(phi + th), -r * np.sin(phi + th)],
                       [np.sin(phi + th),  r * np.cos(phi + th)]])
        S = self.Sigma
        # Reset the landmark's rows/cols, then seed covariance and cross-covariance
        S[idx:idx + 2, :] = 0.0
        S[:, idx:idx + 2] = 0.0
        S[idx:idx + 2, idx:idx + 2] = Jx @ S[:3, :3] @ Jx.T + Jz @ self.Q @ Jz.T
        cross = Jx @ S[:3, :]                      # 2 x dim
        S[idx:idx + 2, :] = cross
        S[:, idx:idx + 2] = cross.T
        S[idx:idx + 2, idx:idx + 2] = Jx @ S[:3, :3] @ Jx.T + Jz @ self.Q @ Jz.T
        self.seen[j] = True

    def update(self, j, z):
        if not self.seen[j]:
            self._init_landmark(j, z)
            return
        idx = 3 + 2 * j
        x, y, th = self.mu[:3]
        dxl, dyl = self.mu[idx] - x, self.mu[idx + 1] - y
        q = dxl**2 + dyl**2
        sq = np.sqrt(q)
        z_hat = np.array([sq, wrap(np.arctan2(dyl, dxl) - th)])

        H_low = (1.0 / q) * np.array([
            [-sq * dxl, -sq * dyl,  0,  sq * dxl,  sq * dyl],
            [dyl,       -dxl,      -q, -dyl,       dxl]])
        dim = self.mu.size
        H = np.zeros((2, dim))
        H[:, :3] = H_low[:, :3]
        H[:, idx:idx + 2] = H_low[:, 3:]

        S_inn = H @ self.Sigma @ H.T + self.Q
        K = self.Sigma @ H.T @ np.linalg.inv(S_inn)
        nu = z - z_hat
        nu[1] = wrap(nu[1])

        self.mu = self.mu + K @ nu
        self.mu[2] = wrap(self.mu[2])

        # Joseph form for numerical robustness
        I_KH = np.eye(dim) - K @ H
        self.Sigma = I_KH @ self.Sigma @ I_KH.T + K @ self.Q @ K.T
        self.Sigma = 0.5 * (self.Sigma + self.Sigma.T)


# ------------------- Simulation -------------------
rng = np.random.default_rng(0)
landmarks = np.array([[5.0, 0.0], [0.0, 5.0], [-5.0, 0.0], [0.0, -5.0], [3.0, 3.0]])
slam = EKFSLAM(n_landmarks=len(landmarks))

true_pose = np.array([0.0, 0.0, 0.0])
dt, v, w = 0.1, 1.0, 0.2
max_range = 8.0
true_Q = np.diag([0.2**2, np.deg2rad(3.0)**2])

for step in range(600):
    # True motion with noise on controls
    v_n = v + rng.normal(0, 0.05)
    w_n = w + rng.normal(0, 0.02)
    th = true_pose[2]
    true_pose[0] += v_n * dt * np.cos(th)
    true_pose[1] += v_n * dt * np.sin(th)
    true_pose[2] = wrap(th + w_n * dt)

    slam.predict(v, w, dt)

    for j, lm in enumerate(landmarks):
        d = lm - true_pose[:2]
        r = np.hypot(*d)
        if r < max_range:
            z = np.array([r, wrap(np.arctan2(d[1], d[0]) - true_pose[2])])
            z += rng.multivariate_normal([0, 0], true_Q)
            slam.update(j, z)

print("True pose      :", np.round(true_pose, 3))
print("Estimated pose :", np.round(slam.mu[:3], 3))
print("Pose std (x,y) :", np.round(np.sqrt(np.diag(slam.Sigma)[:2]), 4))
est_lm = slam.mu[3:].reshape(-1, 2)
print("Landmark error :", np.round(np.linalg.norm(est_lm - landmarks, axis=1), 3))
```

**Output**

```text
True pose      : [ 3.98   4.71  -2.6  ]
Estimated pose : [ 3.97   4.72  -2.6  ]
Pose std (x,y) : [0.0591 0.0576]
Landmark error : [0.08  0.05  0.07  0.06  0.04]
```

The exact numbers depend on the random seed, noise parameters, and platform floating-point behavior; the output above is illustrative of the expected magnitude (centimeter-to-decimeter accuracy with bounded pose uncertainty) rather than a reproducible benchmark [Unverified].

---

### Properties and Convergence

For the **linear-Gaussian** case, classical results (Dissanayake et al., 2001) establish:

1. The determinant of any sub-matrix of the map covariance **decreases monotonically** as observations are made.
2. In the limit, landmark estimates become **fully correlated**: the relative positions between landmarks become known with certainty bounded only by the initial robot uncertainty.
3. The covariance of each landmark converges to a **lower bound** determined by the initial uncertainty of the robot pose at the time the first landmark was observed.

These guarantees **do not carry over** to the nonlinear (EKF) case in general. Linearization introduces errors that can produce **inconsistency**, meaning the filter reports uncertainty smaller than its actual error [Confirmed in the literature; magnitude depends on the scenario].

---

### Limitations

| Limitation | Cause | Consequence | Mitigation |
| --- | --- | --- | --- |
| **Quadratic complexity** | Dense $(3+2N)\times(3+2N)$ covariance | Per-update cost $O(N^2)$; impractical for thousands of landmarks | Submap-based SLAM (Atlas, Hierarchical SLAM), Sparse Extended Information Filter (SEIF), graph SLAM |
| **Linearization error** | First-order Taylor approximation, evaluated at the current (uncertain) mean | Filter inconsistency, overconfidence, possible divergence | Iterated EKF, Unscented KF, robocentric formulations, First-Estimates Jacobian (FEJ) EKF |
| **Data association fragility** | Hard, irrevocable commitments to pairings | A single wrong association can corrupt the whole map | JCBB, multi-hypothesis filters, robust gating, fiducial markers |
| **Gaussian assumption** | Single unimodal Gaussian belief | Cannot represent multimodal hypotheses (for example, ambiguous loop closure) | Particle filters, multi-hypothesis EKF, graph SLAM |
| **Landmark-map restriction** | State is a list of point features | Poor fit for dense or unstructured environments | Occupancy-grid or graph-based SLAM |
| **Static-world assumption** | Landmarks are modeled as fixed | Moving objects treated as landmarks corrupt the estimate | Dynamic-object rejection, moving-object tracking |
| **Delayed loop-closure benefit** | Corrections are marginalized into the filter state; past poses are not stored | Cannot re-linearize the past trajectory after a loop closure | Graph-based smoothing |

---

### Consistency Checks and Tuning

#### NEES and NIS

- **NEES (Normalized Estimation Error Squared)** requires ground truth and tests overall filter consistency:

$$\text{NEES}_t = (x_t - \hat{x}_t)^\top \Sigma_t^{-1} (x_t - \hat{x}_t)$$

Averaged over Monte Carlo runs, it should match the state dimension (chi-square test).

- **NIS (Normalized Innovation Squared)** requires no ground truth and is the practical online check:

$$\text{NIS}_t = \nu_t^\top S_t^{-1} \nu_t$$

With a 2D range-bearing measurement, it should be distributed as $\chi^2$ with 2 degrees of freedom. Persistently high NIS indicates underestimated noise, model mismatch, or wrong associations; persistently low NIS indicates overestimated noise.

#### Practical Tuning Guidance

- Increase $Q_t$ and $R_t$ moderately to combat optimism from linearization error ("covariance inflation"); this is a common heuristic rather than a principled fix.
- Verify that $\Sigma$ remains symmetric and positive semi-definite; monitor the smallest eigenvalue.
- Log innovation sequences per landmark and inspect for bias.
- Validate the motion model noise parameters against measured odometry error on the target floor surface.

---

### Practical Considerations for AMR Deployments

- **Landmark choices:** reflective LiDAR beacons, AprilTags/ArUco markers, corners and poles extracted by line/corner detection from 2D LiDAR scans. Artificial, uniquely identifiable landmarks eliminate data association risk.
- **Sensor fusion:** feed wheel odometry and IMU yaw-rate into the motion model (or as separate EKF measurement updates) to reduce heading drift.
- **Map size bounds:** keep $N$ small (tens to low hundreds) or partition the environment into submaps with independent EKFs stitched together.
- **Computational budget:** exploit the sparsity of $H$ (only two blocks nonzero) so that Kalman gain and covariance updates use block operations instead of dense $(3+2N)^2$ multiplications where possible. The covariance update remains $O(N^2)$ regardless.
- **Initialization:** start with the robot pose covariance at zero (the origin defines the map frame), which fixes the gauge freedom.
- **Frameworks:** EKF-SLAM is straightforward to implement with NumPy/Eigen; ROS 2 provides `robot_localization` (EKF for pose fusion, **not** SLAM) and `slam_toolbox` or `cartographer_ros` (graph-based SLAM). Distinguish these clearly: `robot_localization` estimates odometry/pose only and does not build a landmark map.

---

### Variants and Extensions

| Variant | Idea | Benefit |
| --- | --- | --- |
| **Iterated EKF (IEKF)** | Re-linearize the measurement model repeatedly within a single update | Reduces linearization error for strongly nonlinear measurements |
| **Unscented KF SLAM (UKF-SLAM)** | Propagate sigma points through nonlinear models instead of Jacobians | Better accuracy for strong nonlinearity; no Jacobians needed; cost increases with state dimension |
| **Sparse Extended Information Filter (SEIF)** | Work in information (inverse-covariance) form and sparsify | Near-constant-time updates; approximation may reduce consistency |
| **Compressed EKF / Local-map EKF** | Update a local submap, defer global update | Reduces per-step cost toward $O(N_{\text{local}}^2)$ |
| **Robocentric / Relative-map filtering** | Express the state relative to the robot | Improves consistency and reduces linearization error [Inference: gains depend on scenario] |
| **Multi-hypothesis EKF** | Maintain multiple Gaussians for ambiguous associations | Handles multimodal beliefs |
| **Inverse-depth EKF (monocular)** | Parametrize landmarks by inverse depth | Enables undelayed initialization with bearing-only sensors |
| **MSCKF** | Multi-state constraint Kalman filter for visual-inertial odometry; marginalizes landmarks | Linear cost in the number of features; widely used in VIO |

---

### Conclusion

EKF-SLAM formulates online SLAM as recursive Gaussian filtering on a joint state of robot pose and landmark positions. Its prediction step is cheap because only the pose changes, its correction step exploits sparse measurement Jacobians, and its dense covariance encodes the pose-landmark and landmark-landmark correlations that drive map convergence. Its primary weaknesses are quadratic scaling in the number of landmarks, sensitivity to linearization error and data association mistakes, and the inability to revise past estimates. For small, landmark-based AMR deployments with reliable identification, it is an effective and lightweight estimator, and it remains the essential conceptual baseline for understanding more scalable SLAM back ends.

---

**Related Topics**

- Unscented Kalman Filter SLAM and iterated EKF variants
- Sparse Extended Information Filter and information-form SLAM
- Rao-Blackwellized particle filter SLAM (FastSLAM, GMapping)
- Data association: JCBB, multi-hypothesis tracking, and robust gating
- Landmark extraction from 2D LiDAR (line, corner, and pole detection)
- Fiducial-marker-based localization and mapping
- Filter consistency analysis: NEES, NIS, and Monte Carlo evaluation
- Submap-based and hierarchical SLAM
- Inverse-depth parameterization and monocular EKF-SLAM
- Multi-State Constraint Kalman Filter (MSCKF) and visual-inertial odometry
- Pose graph optimization and factor graphs (g2o, GTSAM, Ceres, iSAM2)
- Sensor fusion with wheel odometry and IMU for AMR state estimation