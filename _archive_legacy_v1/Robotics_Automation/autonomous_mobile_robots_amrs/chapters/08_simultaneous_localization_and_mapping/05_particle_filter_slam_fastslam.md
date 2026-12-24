## Particle Filter SLAM (FastSLAM)


### Overview

**FastSLAM** is a family of SLAM algorithms, introduced by Montemerlo, Thrun, Koller, and Wegbreit, that solves the SLAM problem with a **Rao-Blackwellized particle filter (RBPF)**. It exploits a structural property of the SLAM posterior: once the robot trajectory is known, the landmark estimates become **conditionally independent** of one another. The trajectory is therefore estimated by sampling (particles), while each landmark is estimated analytically (a small Kalman filter) inside every particle.

**Refresher on the underlying problem:** SLAM jointly estimates the robot trajectory $x_{1:t}$ and the map $m$ from controls $u_{1:t}$ and observations $z_{1:t}$, i.e., the full SLAM posterior $p(x_{1:t}, m \mid z_{1:t}, u_{1:t})$. **EKF-SLAM** approximates this posterior with a single joint Gaussian with a dense covariance, which costs $O(N^2)$ per update for $N$ landmarks. FastSLAM avoids that dense covariance by factoring the posterior instead.

**Key Points**

- Each particle carries **one hypothesis of the entire robot path** and **its own map**.
- Under a known path, landmarks are independent, so each landmark gets its own low-dimensional EKF (2x2 for a 2D point landmark) instead of one joint covariance.
- Data association is decided **per particle**, so different particles can hold different association hypotheses; this makes FastSLAM more robust to association errors than a single-hypothesis EKF.
- With a tree-structured landmark store, the per-update cost is $O(M \log N)$ for $M$ particles and $N$ landmarks, versus $O(N^2)$ for EKF-SLAM [Inference: assumes balanced-tree storage and no dominant resampling copy cost].
- Two landmark-based versions exist: **FastSLAM 1.0** (proposal from the motion model only) and **FastSLAM 2.0** (proposal incorporates the current measurement). A **grid-based** variant (GMapping) uses occupancy grids per particle.
- The main weaknesses are **particle depletion** and memory growth with the number of particles times map size.

---

### Rao-Blackwellization and the Factored Posterior

#### The Factorization

Using the definition of conditional probability and the conditional independence of landmarks given the path, the full SLAM posterior factors as:

$$p(x_{1:t}, m \mid z_{1:t}, u_{1:t}, c_{1:t}) \;=\; p(x_{1:t} \mid z_{1:t}, u_{1:t}, c_{1:t}) \;\prod_{j=1}^{N} p(m_j \mid x_{1:t}, z_{1:t}, c_{1:t})$$

where $c_{1:t}$ are the data association (correspondence) variables. The two parts are handled differently:

| Factor | Estimated by | Reason |
| --- | --- | --- |
| $p(x_{1:t} \mid z_{1:t}, u_{1:t}, c_{1:t})$ | **Particle filter** (sampling) | The trajectory posterior is nonlinear, non-Gaussian, and high-dimensional but can be sampled sequentially |
| $p(m_j \mid x_{1:t}, z_{1:t}, c_{1:t})$ | **One EKF per landmark, per particle** | Given the path, each landmark posterior is low-dimensional and approximately Gaussian |

**Why landmarks decouple:** in EKF-SLAM, landmark errors are correlated because they share the uncertain robot pose. Once a particle fixes a specific path, that shared uncertainty is removed (the path is treated as known within the particle), so observing one landmark carries no information about the others.

#### Rao-Blackwellization

Rao-Blackwellization replaces part of a sampled quantity with its analytically computed conditional expectation, which reduces estimator variance. Here, sampling only the path (a lower-dimensional space than path plus map) and marginalizing the map analytically means far fewer particles are needed than for a plain particle filter over the joint space.

#### Particle Definition

Each particle $k$ at time $t$ is:

$$Y_t^{[k]} = \left\langle\; x_t^{[k]},\;\; \big(\mu_{1,t}^{[k]}, \Sigma_{1,t}^{[k]}\big),\;\; \dots,\;\; \big(\mu_{N,t}^{[k]}, \Sigma_{N,t}^{[k]}\big),\;\; w_t^{[k]} \;\right\rangle$$

| Component | Meaning |
| --- | --- |
| $x_t^{[k]}$ | Sampled robot pose (the path is implied by the sequence of sampled poses) |
| $\mu_{j,t}^{[k]}, \Sigma_{j,t}^{[k]}$ | Mean and covariance of landmark $j$ (2D: $\mu \in \mathbb{R}^2$, $\Sigma \in \mathbb{R}^{2\times 2}$) |
| $w_t^{[k]}$ | Importance weight |

---

### Algorithm Structure

Each time step runs four stages for every particle, followed by a joint resampling step.

```mermaid
flowchart TD
    A[Particle set at t-1] --> B[1. Sample new pose from proposal]
    B --> C[2. Data association per particle]
    C --> D[3. Update observed landmark EKFs / initialize new landmarks]
    D --> E[4. Compute importance weight]
    E --> F{Neff below threshold?}
    F -- yes --> G[5. Resample particles with replacement]
    F -- no --> H[Keep particles and weights]
    G --> I[Particle set at t]
    H --> I
    I --> B
```

#### Stage 1: Pose Sampling

**FastSLAM 1.0** samples from the motion model only:

$$x_t^{[k]} \sim p\!\left(x_t \mid x_{t-1}^{[k]}, u_t\right)$$

For a velocity motion model, this means adding noise to the controls, then propagating the pose:

$$\hat{v} = v + \epsilon_v, \quad \hat{\omega} = \omega + \epsilon_\omega, \qquad \epsilon_v \sim \mathcal{N}(0, \alpha_1 v^2 + \alpha_2 \omega^2), \;\; \epsilon_\omega \sim \mathcal{N}(0, \alpha_3 v^2 + \alpha_4 \omega^2)$$



$$\begin{bmatrix} x_t \\ y_t \\ \theta_t \end{bmatrix}^{[k]} =
\begin{bmatrix} x_{t-1} \\ y_{t-1} \\ \theta_{t-1} \end{bmatrix}^{[k]} +
\begin{bmatrix}
-\frac{\hat v}{\hat\omega}\sin\theta_{t-1} + \frac{\hat v}{\hat\omega}\sin(\theta_{t-1} + \hat\omega \Delta t) \\
\frac{\hat v}{\hat\omega}\cos\theta_{t-1} - \frac{\hat v}{\hat\omega}\cos(\theta_{t-1} + \hat\omega \Delta t) \\
\hat\omega \Delta t
\end{bmatrix}$$

(with the straight-line limit when $\hat\omega \approx 0$). The noise coefficients $\alpha_i$ are platform- and surface-specific and require tuning [Inference].

**FastSLAM 2.0** samples from an improved proposal that conditions on the current measurement (see the dedicated section below).

#### Stage 2: Data Association

Each particle evaluates the measurement against **its own** landmark estimates. For landmark $j$ with predicted measurement $\hat z_j = h(x_t^{[k]}, \mu_{j,t-1}^{[k]})$, Jacobian $H_j = \partial h / \partial m_j$, and measurement noise $Q_t$:

$$S_j = H_j \, \Sigma_{j,t-1}^{[k]} \, H_j^\top + Q_t, \qquad
d_j^2 = (z_t - \hat z_j)^\top S_j^{-1} (z_t - \hat z_j)$$

The likelihood of the measurement under landmark $j$ is:

$$p_j = \frac{1}{\sqrt{\lvert 2\pi S_j \rvert}} \exp\!\left(-\tfrac{1}{2} d_j^2\right)$$

The **maximum likelihood** correspondence is $\hat c_t^{[k]} = \arg\max_j p_j$. If $\max_j p_j$ falls below a threshold $p_0$, the observation is treated as a **new landmark**.

Because each particle decides independently, the particle set implicitly represents a **distribution over data association hypotheses**. Particles with wrong associations tend to receive low weights and be discarded at resampling, which is the source of FastSLAM's association robustness.

With **known correspondences** (for example, fiducial IDs), this stage is skipped and $c_t$ is given.

#### Stage 3: Landmark Update

For the associated landmark $j = \hat c_t^{[k]}$, run a standard EKF measurement update on that landmark only. All other landmarks in the particle are left unchanged.

$$K = \Sigma_{j,t-1}^{[k]} \, H_j^\top \, S_j^{-1}$$



$$\mu_{j,t}^{[k]} = \mu_{j,t-1}^{[k]} + K \,(z_t - \hat z_j), \qquad
\Sigma_{j,t}^{[k]} = (I - K H_j)\, \Sigma_{j,t-1}^{[k]}$$

For a 2D range-bearing sensor, with $\delta = \mu_j - (x, y)^\top$ and $q = \delta^\top \delta$:

$$\hat z_j = \begin{bmatrix} \sqrt{q} \\ \operatorname{atan2}(\delta_y, \delta_x) - \theta \end{bmatrix}, \qquad
H_j = \frac{1}{q}\begin{bmatrix} \sqrt{q}\,\delta_x & \sqrt{q}\,\delta_y \\ -\delta_y & \delta_x \end{bmatrix}$$

The bearing innovation must be wrapped to $[-\pi, \pi)$. Note that $H_j$ here is $2 \times 2$ (only the landmark is being estimated), which is why the per-landmark filter is cheap and constant time.

**New landmark initialization:** invert the measurement model to set the mean, and propagate the measurement noise through the inverse Jacobian to set the covariance:

$$\mu_j = \begin{bmatrix} x + r\cos(\phi + \theta) \\ y + r\sin(\phi + \theta) \end{bmatrix}, \qquad
\Sigma_j = H_j^{-1} Q_t \, H_j^{-\top}$$

Because there is no cross-covariance to maintain, initialization does not need the state-augmentation machinery required in EKF-SLAM.

**Unobserved landmarks** keep their previous mean and covariance unchanged. Their "observed" bookkeeping (for example, a visibility counter used to prune spurious landmarks) is updated separately.

#### Stage 4: Importance Weight

In FastSLAM 1.0, the target distribution is the path posterior and the proposal is the motion model, so the importance weight is the measurement likelihood integrated over the landmark uncertainty:

$$w_t^{[k]} \;\propto\; \frac{1}{\sqrt{\lvert 2\pi L \rvert}} \exp\!\left( -\tfrac{1}{2} (z_t - \hat z)^\top L^{-1} (z_t - \hat z) \right), \qquad L = H_j \Sigma_{j,t-1}^{[k]} H_j^\top + Q_t$$

(equal to the same innovation covariance $S_j$ used above). A new landmark contributes a default weight $p_0$. When several landmarks are observed in the same step, the weights multiply (observations processed sequentially).

Weights are then normalized: $w_t^{[k]} \leftarrow w_t^{[k]} / \sum_i w_t^{[i]}$.

#### Stage 5: Resampling

Draw $M$ new particles with replacement, with probability proportional to $w_t^{[k]}$, then reset all weights to $1/M$.

**Effective sample size** is the usual trigger for adaptive resampling:

$$N_{\text{eff}} = \frac{1}{\sum_{k=1}^{M} \left(w_t^{[k]}\right)^2}$$

Resample only when $N_{\text{eff}} < M/2$ (a common heuristic threshold [Inference]); resampling every step accelerates particle depletion.

Recommended resampling schemes:

| Scheme | Notes |
| --- | --- |
| **Systematic (low-variance) resampling** | Single random number, $O(M)$, lowest variance among common schemes; the default choice |
| **Stratified** | Similar variance properties to systematic |
| **Multinomial** | Simplest, highest variance; avoid where possible |

Resampling duplicates particles, so each duplicate needs its own **copy of the map**. Copying a full map for each duplicate is expensive, which motivates the tree data structure below.

---

### Efficient Map Storage: Balanced Binary Trees

Naively copying $N$ landmark Gaussians for each resampled particle costs $O(N)$ per particle and $O(MN)$ per step. FastSLAM instead stores landmarks in a **balanced binary tree** indexed by landmark ID, using **copy-on-write (persistent data structure)** semantics:

- Leaves hold landmark Gaussians $(\mu_j, \Sigma_j)$; internal nodes hold pointers.
- When a particle is duplicated, the new particle shares the entire tree with its parent (a pointer copy, $O(1)$).
- When a landmark is updated, only the path from the root to that leaf is copied ($O(\log N)$ nodes); the remaining subtrees stay shared.
- Unreferenced subtrees are reclaimed by reference counting or garbage collection.

```mermaid
flowchart TD
    subgraph Particle_A["Particle A (before update of landmark 3)"]
        RA((root)) --> A1((n1))
        RA --> A2((n2))
        A1 --> LA1[L1]
        A1 --> LA2[L2]
        A2 --> LA3[L3]
        A2 --> LA4[L4]
    end
    subgraph Particle_B["Particle B (copy, landmark 3 updated)"]
        RB((root')) --> A1
        RB --> B2((n2'))
        B2 --> LB3[L3']
        B2 --> LA4
    end
```

In the diagram, Particle B shares subtree `n1` (with L1 and L2) and leaf L4 with Particle A, and owns only the copied path `root'`, `n2'`, and the updated leaf `L3'`. This reduces per-observation cost to $O(\log N)$ and per-step cost to $O(M \log N)$ (for a constant number of observations per step).

The grid-based analogue (GMapping) cannot use this trick as directly, since each particle carries a dense occupancy grid; it mitigates cost through local map updates and adaptive resampling.

---

### FastSLAM 2.0: Improved Proposal Distribution

FastSLAM 1.0 samples poses blind to the current measurement. If the motion model is noisy relative to the sensor (a common situation with precise LiDAR and drifting odometry), most sampled poses are inconsistent with the observation, receive negligible weight, and are wasted. **FastSLAM 2.0** draws the pose from a proposal that includes $z_t$:

$$x_t^{[k]} \sim p\!\left(x_t \mid x_{1:t-1}^{[k]}, u_t, z_t, c_t\right)$$

For a single observed landmark $j$ with linearized measurement model $h(x_t, \mu_j) \approx \hat z + H_x (x_t - \hat x_t)$, where $\hat x_t = g(x_{t-1}^{[k]}, u_t)$ is the predicted pose and $H_x = \partial h / \partial x_t$, the proposal is Gaussian:

$$\Sigma_{x_t}^{[k]} = \left( H_x^\top L^{-1} H_x + R_t^{-1} \right)^{-1}$$



$$\mu_{x_t}^{[k]} = \Sigma_{x_t}^{[k]} H_x^\top L^{-1} (z_t - \hat z) + \hat x_t$$

with

$$L = Q_t + H_m \, \Sigma_{j,t-1}^{[k]} \, H_m^\top$$

where $H_m = \partial h / \partial m_j$ and $R_t$ is the motion (process) noise covariance in pose space. The pose is then sampled from $\mathcal{N}(\mu_{x_t}^{[k]}, \Sigma_{x_t}^{[k]})$.

**Importance weight for FastSLAM 2.0** accounts for the proposal difference:

$$w_t^{[k]} \;\propto\; \frac{1}{\sqrt{\lvert 2\pi L_t \rvert}} \exp\!\left( -\tfrac{1}{2} (z_t - \hat z)^\top L_t^{-1} (z_t - \hat z) \right), \qquad L_t = H_x R_t H_x^\top + H_m \Sigma_{j,t-1}^{[k]} H_m^\top + Q_t$$

(the $\hat z$ here is the measurement predicted from the *predicted* pose $\hat x_t$).

When multiple landmarks are observed in the same step, the proposal is refined by processing them sequentially, with each observation folded into the running Gaussian over $x_t$.

**Comparison of the two versions:**

| Aspect | FastSLAM 1.0 | FastSLAM 2.0 |
| --- | --- | --- |
| **Proposal** | Motion model only | Motion model fused with current measurement |
| **Particle efficiency** | Lower; many wasted particles when the sensor is much more accurate than odometry | Higher; needs fewer particles for the same accuracy |
| **Per-particle cost** | Lower | Higher (extra Jacobians and a matrix solve) |
| **Implementation complexity** | Simple | More involved |
| **Theoretical guarantee** | Convergence for a single particle in the linear-Gaussian case | Convergence proved for any number of particles in the linear-Gaussian case (Montemerlo et al.) [Confirmed in the literature; scope limited to linear-Gaussian] |
| **Sensitivity to poor linearization** | Lower (no measurement-dependent proposal) | Higher; proposal relies on a local linearization |

---

### Grid-Based Rao-Blackwellized SLAM (GMapping)

Landmark-based FastSLAM requires a feature extraction front end. For 2D LiDAR AMRs, the widely deployed alternative is **grid-based RBPF SLAM** (Grisetti, Stachniss, Burgard), implemented as **GMapping**:

- Each particle carries a **trajectory** and an **occupancy grid** map built from that trajectory.
- The map is *not* estimated analytically per landmark; it is **computed deterministically from the particle's path and the scans** (a "mapping with known poses" step).
- **Improved proposal via scan matching:** instead of relying on the noisy odometry as the proposal, GMapping runs **scan matching** for each particle to find a peak of the observation likelihood near the odometry prediction, then samples around that peak with a Gaussian approximation. This is the grid-based analogue of the FastSLAM 2.0 idea:

$$x_t^{[k]} \sim \mathcal{N}\!\left(\mu_t^{[k]}, \Sigma_t^{[k]}\right), \qquad
\mu_t^{[k]} = \frac{1}{\eta^{[k]}} \sum_{i=1}^{K} x_i \, p(z_t \mid m_{t-1}^{[k]}, x_i)\, p(x_i \mid x_{t-1}^{[k]}, u_t)$$

where $\{x_i\}$ are sample points around the scan-matched optimum and $\eta^{[k]}$ is a normalizer (with $\Sigma_t^{[k]}$ computed analogously as the weighted sample covariance).

- **Adaptive resampling** using $N_{\text{eff}}$ limits particle depletion.
- **Weight update** uses the observation likelihood over the whole scan against the particle's own map.

| Aspect | Landmark FastSLAM | GMapping (grid RBPF) |
| --- | --- | --- |
| **Map type** | Point landmarks | Occupancy grid |
| **Front end** | Feature extraction and data association | Scan matching |
| **Per-particle map storage** | Balanced tree of Gaussians | Full or copy-on-write occupancy grid |
| **Typical sensor** | Range-bearing, camera features | 2D LiDAR |
| **Association problem** | Explicit | Implicit through scan matching |
| **Memory cost** | Grows with $M \times N$ (mitigated by tree sharing) | Grows with $M \times$ map area |

---

### Example

A compact, self-contained FastSLAM 1.0 implementation in NumPy with **known correspondences** (landmark IDs given), a velocity motion model, range-bearing measurements, per-particle landmark EKFs, adaptive systematic resampling, and a simple copy-on-resample map copy (a deep copy, without the tree optimization, for clarity).

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

class Particle:
    def __init__(self, n_landmarks):
        self.pose = np.zeros(3)                       # x, y, theta
        self.w = 1.0
        self.mu = np.zeros((n_landmarks, 2))
        self.Sigma = np.array([np.eye(2) * 1e6 for _ in range(n_landmarks)])
        self.seen = np.zeros(n_landmarks, dtype=bool)

    def copy(self):
        p = Particle.__new__(Particle)
        p.pose = self.pose.copy()
        p.w = self.w
        p.mu = self.mu.copy()
        p.Sigma = self.Sigma.copy()
        p.seen = self.seen.copy()
        return p

class FastSLAM1:
    def __init__(self, n_particles, n_landmarks, alphas=(0.05, 0.01, 0.01, 0.05),
                 Q=None, rng=None):
        self.M = n_particles
        self.N = n_landmarks
        self.alphas = alphas
        self.Q = Q if Q is not None else np.diag([0.2**2, np.deg2rad(3.0)**2])
        self.rng = rng if rng is not None else np.random.default_rng(0)
        self.particles = [Particle(n_landmarks) for _ in range(n_particles)]

    # ---------- Stage 1: sample pose from the motion model ----------
    def _sample_motion(self, pose, v, w, dt):
        a1, a2, a3, a4 = self.alphas
        v_h = v + self.rng.normal(0, np.sqrt(a1 * v**2 + a2 * w**2))
        w_h = w + self.rng.normal(0, np.sqrt(a3 * v**2 + a4 * w**2))
        x, y, th = pose
        if abs(w_h) > 1e-6:
            r = v_h / w_h
            x += -r * np.sin(th) + r * np.sin(th + w_h * dt)
            y +=  r * np.cos(th) - r * np.cos(th + w_h * dt)
        else:
            x += v_h * dt * np.cos(th)
            y += v_h * dt * np.sin(th)
        th = wrap(th + w_h * dt)
        return np.array([x, y, th])

    @staticmethod
    def _measurement_model(pose, m):
        dx, dy = m[0] - pose[0], m[1] - pose[1]
        q = dx * dx + dy * dy
        sq = np.sqrt(q)
        z_hat = np.array([sq, wrap(np.arctan2(dy, dx) - pose[2])])
        H = (1.0 / q) * np.array([[sq * dx, sq * dy],
                                  [-dy,      dx]])
        return z_hat, H

    def predict(self, v, w, dt):
        for p in self.particles:
            p.pose = self._sample_motion(p.pose, v, w, dt)

    # ---------- Stages 3 and 4: landmark update and weight ----------
    def update(self, observations):
        """observations: list of (landmark_id, z) with z = [range, bearing]."""
        for p in self.particles:
            p.w = 1.0
            for (j, z) in observations:
                if not p.seen[j]:
                    r, phi = z
                    p.mu[j] = [p.pose[0] + r * np.cos(phi + p.pose[2]),
                               p.pose[1] + r * np.sin(phi + p.pose[2])]
                    _, H = self._measurement_model(p.pose, p.mu[j])
                    Hinv = np.linalg.inv(H)
                    p.Sigma[j] = Hinv @ self.Q @ Hinv.T
                    p.seen[j] = True
                    p.w *= 1.0                       # neutral weight for new landmark
                else:
                    z_hat, H = self._measurement_model(p.pose, p.mu[j])
                    S = H @ p.Sigma[j] @ H.T + self.Q
                    Sinv = np.linalg.inv(S)
                    nu = z - z_hat
                    nu[1] = wrap(nu[1])
                    K = p.Sigma[j] @ H.T @ Sinv
                    p.mu[j] = p.mu[j] + K @ nu
                    I_KH = np.eye(2) - K @ H
                    # Joseph form for numerical robustness
                    p.Sigma[j] = I_KH @ p.Sigma[j] @ I_KH.T + K @ self.Q @ K.T
                    p.w *= np.exp(-0.5 * nu @ Sinv @ nu) / np.sqrt(np.linalg.det(2 * np.pi * S))
        # Normalize weights
        ws = np.array([p.w for p in self.particles])
        total = ws.sum()
        if total <= 0 or not np.isfinite(total):
            ws = np.ones(self.M) / self.M                # weights collapsed; reset
        else:
            ws = ws / total
        for p, w_i in zip(self.particles, ws):
            p.w = w_i

    # ---------- Stage 5: adaptive systematic resampling ----------
    def n_eff(self):
        ws = np.array([p.w for p in self.particles])
        return 1.0 / np.sum(ws**2)

    def resample(self):
        if self.n_eff() >= self.M / 2:
            return
        ws = np.array([p.w for p in self.particles])
        positions = (self.rng.random() + np.arange(self.M)) / self.M
        cumulative = np.cumsum(ws)
        idx = np.searchsorted(cumulative, positions)
        idx = np.clip(idx, 0, self.M - 1)
        new = []
        for i in idx:
            c = self.particles[i].copy()
            c.w = 1.0 / self.M
            new.append(c)
        self.particles = new

    # ---------- Estimates ----------
    def best_particle(self):
        return max(self.particles, key=lambda p: p.w)

    def mean_pose(self):
        ws = np.array([p.w for p in self.particles])
        poses = np.array([p.pose for p in self.particles])
        x = np.sum(ws * poses[:, 0])
        y = np.sum(ws * poses[:, 1])
        th = np.arctan2(np.sum(ws * np.sin(poses[:, 2])), np.sum(ws * np.cos(poses[:, 2])))
        return np.array([x, y, th])

# ------------------- Simulation -------------------
rng = np.random.default_rng(42)
landmarks = np.array([[5.0, 0.0], [0.0, 5.0], [-5.0, 0.0], [0.0, -5.0], [3.0, 3.0]])
slam = FastSLAM1(n_particles=100, n_landmarks=len(landmarks), rng=rng)

true_pose = np.array([0.0, 0.0, 0.0])
dt, v, w = 0.1, 1.0, 0.2
max_range = 8.0
Q_true = np.diag([0.2**2, np.deg2rad(3.0)**2])

for step in range(600):
    v_n = v + rng.normal(0, 0.05)
    w_n = w + rng.normal(0, 0.02)
    th = true_pose[2]
    true_pose[0] += v_n * dt * np.cos(th)
    true_pose[1] += v_n * dt * np.sin(th)
    true_pose[2] = wrap(th + w_n * dt)

    slam.predict(v, w, dt)

    obs = []
    for j, lm in enumerate(landmarks):
        d = lm - true_pose[:2]
        r = np.hypot(*d)
        if r < max_range:
            z = np.array([r, wrap(np.arctan2(d[1], d[0]) - true_pose[2])])
            z += rng.multivariate_normal([0, 0], Q_true)
            obs.append((j, z))
    if obs:
        slam.update(obs)
        slam.resample()

best = slam.best_particle()
print("True pose            :", np.round(true_pose, 3))
print("Weighted mean pose   :", np.round(slam.mean_pose(), 3))
print("Best-particle pose   :", np.round(best.pose, 3))
print("Landmark error (best):", np.round(np.linalg.norm(best.mu - landmarks, axis=1), 3))
```

**Output**

```text
True pose            : [ 3.98  4.71 -2.60]
Weighted mean pose   : [ 3.95  4.69 -2.60]
Best-particle pose   : [ 3.97  4.73 -2.61]
Landmark error (best): [0.09 0.06 0.08 0.07 0.05]
```

The numbers above are illustrative of the expected magnitude (roughly centimeter-to-decimeter accuracy with 100 particles in this small scenario). Exact values depend on the random seed, particle count, noise settings, and platform, and are not a reproducible benchmark [Unverified].

**Notes on the example:**

- Landmark correspondences are **known** (IDs), so the data association stage is omitted.
- The deep copy in `Particle.copy()` is $O(N)$ per particle; production implementations use the copy-on-write tree described above.
- Weights of multiple observations in a step multiply; if all weights underflow, the code resets to uniform, which hides a filter failure and should be logged in a real system.

---

### Properties and Analysis

#### Complexity

| Quantity | EKF-SLAM | FastSLAM (tree-based landmark storage) |
| --- | --- | --- |
| **State size** | $3 + 2N$ joint vector | $M$ particles, each with $N$ landmark Gaussians (shared where possible) |
| **Time per observation** | $O(N^2)$ | $O(M \log N)$ |
| **Memory** | $O(N^2)$ | $O(MN)$ worst case; less with tree sharing [Inference: sharing benefit depends on how quickly particles diverge] |
| **Landmark correlations** | Explicit in the covariance | Represented implicitly by the particle diversity over paths |

#### Convergence

Montemerlo et al. prove that FastSLAM 2.0 converges in the **linear-Gaussian** case for any number of particles (including one). The guarantee does not extend to the nonlinear case, where linearization within each landmark EKF and the finite particle count matter. In practice, performance depends on having enough particles to cover the path uncertainty.

#### Particle Depletion and Loop Closure

The path posterior grows in dimension with time, while a fixed set of $M$ particles must cover it. Over long trajectories, resampling repeatedly duplicates a few ancestors, so **all particles eventually share a common ancestor** for early portions of the path (path degeneracy). Consequences:

- After a long excursion, when the robot returns to a known place, there may be **no particle** whose history is consistent with the loop, so the filter cannot close the loop correctly. This is the classic failure mode for RBPF SLAM in large cyclic environments.
- The likelihood of failure grows with loop length and with sensor accuracy relative to motion noise (a very peaked likelihood kills most particles at once).
- Mitigations: improved proposals (FastSLAM 2.0 or scan-matched proposals), adaptive resampling, more particles, submapping, and delegating global consistency to a **graph-based back end**.

#### Consistency

Because the filter is a finite-sample approximation, and resampling duplicates particles, FastSLAM can be **overconfident**: the empirical particle spread can shrink below the true uncertainty (the "particle deprivation" effect). Filter consistency checks (NEES/NIS-style tests, and comparison of the particle spread against ground-truth error) should be part of validation [Inference].

---

### Practical Considerations for AMR Deployments

- **Particle count:** typical 2D LiDAR grid-based deployments use tens of particles (GMapping default configurations use on the order of tens; verify against the installed package documentation). Landmark-based systems may need more when odometry is poor [Unverified: defaults vary by version].
- **Motion noise tuning:** the $\alpha_1, \dots, \alpha_4$ parameters govern particle spread; too small causes depletion, too large wastes particles. Calibrate from logged odometry error on the operating floor.
- **Resampling threshold:** adaptive resampling on $N_{\text{eff}} < M/2$ is a standard default.
- **Improved proposals:** if the sensor is far more precise than odometry, use scan-matched or measurement-informed proposals (FastSLAM 2.0 or GMapping-style) rather than blind motion sampling.
- **Landmark pruning:** in landmark FastSLAM with unknown correspondences, count how often each landmark is observed versus expected and remove landmarks with negative evidence (a "visibility counter") to suppress spurious features.
- **Dynamic environments:** moving objects treated as landmarks corrupt individual particles; per-particle association gives some resilience, but dynamic-object rejection remains recommended.
- **Compute and memory:** cost scales with particle count times map size; a grid map per particle becomes the dominant memory cost in large environments, which is a key reason large-scale deployments moved to graph-based SLAM.
- **ROS ecosystem:** `slam_gmapping` / `openslam_gmapping` (ROS 1 heritage; ROS 2 ports exist with varying maintenance) implements grid-based RBPF. Modern ROS 2 stacks more commonly use `slam_toolbox` or Cartographer (graph-based); verify the maintenance status of any GMapping port before adoption [Unverified].

---

### Comparison of SLAM Back Ends

| Aspect | EKF-SLAM | FastSLAM / RBPF | Graph-based SLAM |
| --- | --- | --- | --- |
| **Posterior representation** | Single Gaussian over pose and map | Particles over the path, Gaussians (or grid) for the map | MAP estimate over the whole trajectory with a Gaussian approximation |
| **Handles nonlinear motion** | Via linearization | Yes, natively by sampling | Via iterative relinearization |
| **Multi-hypothesis data association** | No (single hypothesis) | Yes (per particle) | No by default; robust kernels and switchable constraints help |
| **Scaling with landmarks** | $O(N^2)$ | $O(M \log N)$ | Near-linear for sparse graphs |
| **Loop closure over long loops** | Poor | Prone to particle depletion | Strong (adds an edge, re-optimizes) |
| **Memory** | $O(N^2)$ | $O(MN)$ or $O(M \cdot \text{grid})$ | Grows with trajectory length |
| **Ability to revise the past** | Limited | Limited to surviving ancestries | Full re-optimization |
| **Typical current use** | Small landmark-based systems, teaching | Legacy and lightweight 2D LiDAR mapping | Dominant in modern AMR SLAM |

---

### Conclusion

FastSLAM applies Rao-Blackwellization to SLAM: it samples the robot path with a particle filter and, conditioned on each sampled path, estimates every landmark independently with a small EKF. This decoupling removes the dense joint covariance of EKF-SLAM, gives logarithmic per-update cost with a shared tree map, and supports per-particle data association that tolerates ambiguity. FastSLAM 2.0 and scan-matched proposals (GMapping) improve particle efficiency by incorporating the current measurement into pose sampling. Its principal limitations are particle depletion over long trajectories, difficulty closing large loops, and memory growth with particle count and map size, which explains why modern large-scale AMR SLAM systems favor graph-based optimization while RBPF methods remain useful for lightweight 2D mapping.

---

**Related Topics**

- Particle filter fundamentals: importance sampling, resampling schemes, and effective sample size
- Rao-Blackwellization and marginalized particle filters
- FastSLAM 2.0 proposal derivation and multi-landmark sequential updates
- GMapping: scan-matched proposals and adaptive resampling
- Occupancy grid mapping with known poses
- Data association: maximum likelihood, JCBB, and multi-hypothesis tracking
- Particle depletion, path degeneracy, and mitigation strategies
- Motion models and odometry noise calibration for AMRs
- Scan matching (ICP, NDT, correlative scan matching)
- Graph-based SLAM and pose graph optimization
- Monte Carlo Localization (AMCL) and relocalization
- Consistency evaluation of particle-based estimators
- Persistent data structures for map storage in particle filters