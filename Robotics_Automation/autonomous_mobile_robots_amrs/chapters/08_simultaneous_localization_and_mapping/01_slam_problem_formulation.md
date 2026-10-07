## SLAM Problem Formulation


### Overview

**Simultaneous Localization and Mapping (SLAM)** is the problem of building a map of an unknown environment while concurrently estimating the pose of the robot within that map. Neither quantity is known in advance: localization requires a map, and mapping requires a known pose. This circular dependency is the defining difficulty of SLAM.

An Autonomous Mobile Robot (AMR) receives two streams of information:

- **Proprioceptive data (controls/odometry):** wheel encoders, IMU, commanded velocities. These describe how the robot moved, accumulate drift, and are corrupted by slip and calibration error.
- **Exteroceptive data (observations):** 2D/3D LiDAR, cameras, depth sensors, radar. These describe what the robot sees, and are corrupted by noise, occlusion, and ambiguity.

SLAM fuses both streams into a consistent joint estimate of the robot trajectory and the environment.

**Key Points**

- SLAM is a **state estimation** problem under uncertainty, typically posed probabilistically.
- The state contains the robot trajectory (or its current pose) **and** the map.
- Two canonical formulations exist: **online SLAM** (current pose only) and **full SLAM** (entire trajectory).
- Modern solvers fall into three families: filtering, smoothing/graph optimization, and (increasingly) learning-augmented hybrids.

---

### Notation

| Symbol | Meaning |
| --- | --- |
| $x_t$ | Robot pose at time $t$ (e.g., $(x, y, \theta) \in SE(2)$ or $SE(3)$) |
| $x_{0:t}$ | Trajectory from time 0 to $t$ |
| $m$ | Map (set of landmarks, an occupancy grid, or a surfel/mesh model) |
| $u_t$ | Control or odometry input applied between $t-1$ and $t$ |
| $z_t$ | Sensor observation at time $t$ |
| $c_t$ | Data association (correspondence) variable at time $t$ |
| $\eta$ | Normalization constant in Bayes' rule |

---

### Probabilistic Formulation

#### Full SLAM

Full SLAM estimates the posterior over the **entire trajectory** and the map:

$$p(x_{0:t}, m \mid z_{1:t}, u_{1:t})$$

This is the fullest description of the problem. It permits revisiting and correcting past poses when new information (for example, a loop closure) arrives.

#### Online SLAM

Online SLAM estimates only the **current pose** and the map:

$$p(x_t, m \mid z_{1:t}, u_{1:t}) = \int \cdots \int p(x_{0:t}, m \mid z_{1:t}, u_{1:t}) \, dx_0 \, dx_1 \cdots dx_{t-1}$$

Online SLAM is obtained from full SLAM by **marginalizing out** all past poses. It is the quantity that filtering approaches (EKF-SLAM, particle filters) maintain incrementally.

#### Recursive Bayes Filter Form

Applying Bayes' rule and the Markov assumption yields the recursive update for online SLAM:

$$p(x_t, m \mid z_{1:t}, u_{1:t}) = \eta \; p(z_t \mid x_t, m) \int p(x_t \mid x_{t-1}, u_t) \; p(x_{t-1}, m \mid z_{1:t-1}, u_{1:t-1}) \, dx_{t-1}$$

The two densities that parameterize the system are:

- **Motion model:** $p(x_t \mid x_{t-1}, u_t)$, the probability of reaching pose $x_t$ given the previous pose and the control.
- **Observation (measurement) model:** $p(z_t \mid x_t, m)$, the probability of the measurement given the robot pose and the map.

**Assumptions behind the recursion:**

1. **Markov (static world) assumption:** given $x_t$ and $m$, the current observation is independent of the past. The map does not change over time.
2. **Independent noise:** measurement and process noise are independent across time steps.
3. **Known models:** the motion and observation models (and their noise statistics) are known or well approximated.

Violations of these assumptions (dynamic objects, correlated noise, miscalibrated sensors) are a leading cause of SLAM failure in real deployments.

---

### Motion and Observation Models

#### Motion Model

The generic discrete-time motion model is:

$$x_t = f(x_{t-1}, u_t) + w_t, \qquad w_t \sim \mathcal{N}(0, Q_t)$$

For a differential-drive AMR in $SE(2)$ with linear velocity $v$, angular velocity $\omega$, and time step $\Delta t$ (assuming $\omega \neq 0$):

$$\begin{bmatrix} x_t \\ y_t \\ \theta_t \end{bmatrix} =
\begin{bmatrix} x_{t-1} \\ y_{t-1} \\ \theta_{t-1} \end{bmatrix} +
\begin{bmatrix}
-\frac{v}{\omega}\sin\theta_{t-1} + \frac{v}{\omega}\sin(\theta_{t-1} + \omega \Delta t) \\
\frac{v}{\omega}\cos\theta_{t-1} - \frac{v}{\omega}\cos(\theta_{t-1} + \omega \Delta t) \\
\omega \Delta t
\end{bmatrix}$$

When $\omega \to 0$, the model degenerates to straight-line motion and must be handled as a special case to avoid division by zero.

#### Observation Model

The generic observation model is:

$$z_t = h(x_t, m) + v_t, \qquad v_t \sim \mathcal{N}(0, R_t)$$

For a range-bearing sensor observing a point landmark $m_j = (m_{j,x}, m_{j,y})$ from pose $x_t = (x, y, \theta)$:

$$h(x_t, m_j) =
\begin{bmatrix}
\sqrt{(m_{j,x} - x)^2 + (m_{j,y} - y)^2} \\
\operatorname{atan2}(m_{j,y} - y,\; m_{j,x} - x) - \theta
\end{bmatrix}$$

Angular residuals must be wrapped to $[-\pi, \pi)$ before use in any estimator.

---

### Map Representations

The choice of $m$ determines the structure of the SLAM problem.

| Representation | Description | Typical Use | Trade-offs |
| --- | --- | --- | --- |
| **Landmark (feature) map** | $m = \{m_1, \dots, m_N\}$, discrete point features | EKF-SLAM, visual SLAM | Compact; requires reliable feature detection and data association |
| **Occupancy grid** | Cells with $p(m_i = \text{occupied})$ | 2D LiDAR SLAM (e.g., GMapping) | Dense and intuitive for navigation; memory grows with area and resolution |
| **Pose graph** | Map implicitly defined by trajectory plus sensor data anchored to poses | Graph SLAM | Scales well; the map is rendered after optimization |
| **Signed distance field / surfel / mesh** | Dense geometric surfaces | 3D and RGB-D SLAM | Rich geometry; computationally heavy |
| **Topological map** | Graph of places connected by traversable edges | Large-scale navigation | Coarse metric information |

---

### Data Association

Data association determines which map element generated each observation. It is represented by the correspondence variable $c_t$, giving the joint posterior:

$$p(x_t, m, c_t \mid z_{1:t}, u_{1:t})$$

Common strategies:

- **Nearest neighbor with Mahalanobis gating:** accept the closest landmark whose innovation satisfies $d^2 = \nu^\top S^{-1} \nu < \chi^2_{\text{threshold}}$, where $\nu$ is the innovation and $S$ its covariance.
- **Joint Compatibility Branch and Bound (JCBB):** tests the consistency of a set of pairings jointly, not one by one.
- **Scan matching (ICP, NDT, correlative matching):** aligns the current scan to the previous scan or local submap, avoiding explicit landmarks.
- **Appearance-based matching:** descriptor or place-recognition matching (bag-of-words, learned global descriptors) for loop closure detection.
- **Multi-hypothesis tracking:** maintains competing associations, used in particle-based and multi-hypothesis EKF variants.

Incorrect associations can corrupt the estimate irreversibly in filtering approaches, and produce outliers in graph approaches that require robust cost functions to survive.

---

### Graph-Based (Smoothing) Formulation

Full SLAM can be cast as a **maximum a posteriori (MAP)** estimation problem over a factor graph or pose graph.

Under Gaussian noise, the MAP estimate reduces to a **nonlinear least-squares** problem:

$$\{x^*, m^*\} = \arg\min_{x, m} \; \sum_{t} \left\| x_t - f(x_{t-1}, u_t) \right\|^2_{Q_t^{-1}} + \sum_{(t,j)} \left\| z_{t,j} - h(x_t, m_j) \right\|^2_{R_{t,j}^{-1}}$$

where $\|e\|^2_{\Sigma^{-1}} = e^\top \Sigma^{-1} e$ is the squared Mahalanobis norm.

For a pose graph with relative-pose constraints $\hat{z}_{ij}$ between poses $i$ and $j$:

$$x^* = \arg\min_{x} \sum_{(i,j) \in \mathcal{E}} e_{ij}(x_i, x_j)^\top \Omega_{ij} \, e_{ij}(x_i, x_j)$$

with the error term $e_{ij} = \log\!\left(\hat{z}_{ij}^{-1} \, x_i^{-1} x_j\right)^\vee$ evaluated on the appropriate Lie group, and $\Omega_{ij}$ the information matrix.

#### Gauss-Newton / Levenberg-Marquardt Solution

Linearize the error terms about the current estimate $\breve{x}$ and solve for the increment $\Delta x$:

$$H \, \Delta x = -b, \qquad H = \sum_{ij} J_{ij}^\top \Omega_{ij} J_{ij}, \qquad b = \sum_{ij} J_{ij}^\top \Omega_{ij} e_{ij}$$

Then update $\breve{x} \leftarrow \breve{x} \boxplus \Delta x$. Levenberg-Marquardt adds a damping term, $(H + \lambda I)\Delta x = -b$, to improve convergence far from the optimum.

**Structural properties that make this tractable:**

- $H$ is **sparse**, because each constraint couples only a small number of variables.
- The sparsity pattern mirrors the graph connectivity, enabling sparse Cholesky or QR factorizations.
- Incremental solvers (iSAM2) update the factorization as new constraints arrive instead of refactoring from scratch.

#### Gauge Freedom

The absolute pose of the whole map is unobservable from relative measurements alone. The problem has a gauge freedom (3 DOF in $SE(2)$, 6 DOF in $SE(3)$), which is fixed by anchoring the first pose with a prior, so that $H$ becomes full rank.

---

### Filtering Formulation

#### EKF-SLAM

EKF-SLAM maintains a Gaussian belief over the joint state of the robot pose and all landmarks:

$$\mu_t = \begin{bmatrix} x_t \\ m_1 \\ \vdots \\ m_N \end{bmatrix}, \qquad
\Sigma_t = \begin{bmatrix}
\Sigma_{xx} & \Sigma_{xm} \\
\Sigma_{mx} & \Sigma_{mm}
\end{bmatrix}$$

**Predict step:**

$$\bar{\mu}_t = g(\mu_{t-1}, u_t), \qquad \bar{\Sigma}_t = G_t \Sigma_{t-1} G_t^\top + R_t$$

**Update step:**

$$K_t = \bar{\Sigma}_t H_t^\top \left(H_t \bar{\Sigma}_t H_t^\top + Q_t\right)^{-1}$$



$$\mu_t = \bar{\mu}_t + K_t \left(z_t - h(\bar{\mu}_t)\right), \qquad \Sigma_t = (I - K_t H_t)\bar{\Sigma}_t$$

Here $G_t$ and $H_t$ are the Jacobians of the motion and observation functions, and $R_t$, $Q_t$ are the process and measurement noise covariances in this filter convention.

**Limitations:**

- The covariance is dense and grows as $O(N^2)$ in the number of landmarks; each update costs $O(N^2)$.
- Linearization errors accumulate and can make the filter **inconsistent** (overconfident).
- Data-association errors cannot be revised after the fact.

#### Particle Filter (Rao-Blackwellized) SLAM

FastSLAM and GMapping exploit a factorization of the full SLAM posterior:

$$p(x_{0:t}, m \mid z_{1:t}, u_{1:t}) = p(x_{0:t} \mid z_{1:t}, u_{1:t}) \prod_{j=1}^{N} p(m_j \mid x_{0:t}, z_{1:t})$$

Conditioned on the trajectory, the landmarks are independent. A particle filter samples the trajectory, while each particle maintains its own map (per-landmark EKFs or an occupancy grid). Cost scales roughly as $O(M \log N)$ for $M$ particles with tree-structured landmark storage in FastSLAM 2.0 [Inference: exact complexity depends on the implementation].

**Limitations:** particle depletion and the need for many particles in large or highly ambiguous environments.

---

### Loop Closure

**Loop closure** is the recognition that the robot has returned to a previously visited place. It adds a constraint between the current pose and a much earlier pose, which:

- Bounds the accumulated drift of odometry.
- Collapses the trajectory and map uncertainty.
- Enables global consistency.

A loop closure pipeline typically has three stages:

1. **Candidate detection:** place recognition proposes revisit candidates.
2. **Geometric verification:** scan matching or feature-based alignment estimates the relative transform and validates it.
3. **Constraint insertion and optimization:** a new edge is added to the graph and the graph is re-optimized.

False-positive loop closures are more damaging than missed ones, so robust back-ends use **robust kernels** (Huber, Cauchy), **switchable constraints**, or **pairwise-consistency checks** (for example, PCM) to reject outliers.

---

### Architecture: Front End and Back End

```mermaid
flowchart LR
    subgraph Sensors
        S1[Wheel Odometry / IMU]
        S2[LiDAR / Camera]
    end

    subgraph FrontEnd["Front End (Perception)"]
        F1[Feature Extraction / Scan Preprocessing]
        F2[Data Association / Scan Matching]
        F3[Loop Closure Detection]
    end

    subgraph BackEnd["Back End (Estimation)"]
        B1[Factor Graph / Pose Graph]
        B2[Nonlinear Optimizer]
    end

    S1 --> F2
    S2 --> F1
    F1 --> F2
    F2 -->|odometry constraints| B1
    F3 -->|loop constraints| B1
    F2 --> F3
    B1 --> B2
    B2 -->|optimized trajectory| F3
    B2 --> M[Map + Trajectory]
```

- **Front end:** converts raw sensor data into constraints (relative poses, landmark observations) and handles data association.
- **Back end:** consumes the constraints and computes the maximum a posteriori trajectory and map.

---

### Example

A minimal 2D pose-graph SLAM problem with four poses forming a square, with a loop closure between the last and first pose. This uses a plain Gauss-Newton solver in NumPy.

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

def v2t(p):
    c, s = np.cos(p[2]), np.sin(p[2])
    return np.array([[c, -s, p[0]],
                     [s,  c, p[1]],
                     [0,  0,  1.0]])

def t2v(T):
    return np.array([T[0, 2], T[1, 2], np.arctan2(T[1, 0], T[0, 0])])

def error(xi, xj, zij):
    Xi, Xj, Z = v2t(xi), v2t(xj), v2t(zij)
    E = np.linalg.inv(Z) @ np.linalg.inv(Xi) @ Xj
    e = t2v(E)
    e[2] = wrap(e[2])
    return e

def numeric_jacobians(xi, xj, zij, eps=1e-6):
    Ji, Jj = np.zeros((3, 3)), np.zeros((3, 3))
    for k in range(3):
        d = np.zeros(3); d[k] = eps
        Ji[:, k] = (error(xi + d, xj, zij) - error(xi - d, xj, zij)) / (2 * eps)
        Jj[:, k] = (error(xi, xj + d, zij) - error(xi, xj - d, zij)) / (2 * eps)
    return Ji, Jj

def optimize(poses, edges, iters=20):
    n = len(poses)
    x = poses.copy()
    for _ in range(iters):
        H = np.zeros((3 * n, 3 * n))
        b = np.zeros(3 * n)
        for (i, j, z, omega) in edges:
            e = error(x[i], x[j], z)
            Ji, Jj = numeric_jacobians(x[i], x[j], z)
            si, sj = slice(3 * i, 3 * i + 3), slice(3 * j, 3 * j + 3)
            H[si, si] += Ji.T @ omega @ Ji
            H[si, sj] += Ji.T @ omega @ Jj
            H[sj, si] += Jj.T @ omega @ Ji
            H[sj, sj] += Jj.T @ omega @ Jj
            b[si] += Ji.T @ omega @ e
            b[sj] += Jj.T @ omega @ e
        H[:3, :3] += np.eye(3) * 1e6   # anchor first pose (fix gauge freedom)
        dx = np.linalg.solve(H, -b)
        x += dx.reshape(n, 3)
        x[:, 2] = wrap(x[:, 2])
        if np.linalg.norm(dx) < 1e-9:
            break
    return x

# Ground truth: 1 m square, robot turns +90 deg at each corner
omega = np.diag([100.0, 100.0, 200.0])
step = np.array([1.0, 0.0, np.pi / 2])            # relative motion in the robot frame
edges = [(0, 1, step, omega), (1, 2, step, omega), (2, 3, step, omega),
         (3, 0, step, omega)]                       # last edge = loop closure

# Drifted initial guess (simulating odometry drift)
init = np.array([[0.0, 0.0, 0.0],
                 [1.1, 0.1, 1.6],
                 [1.2, 1.2, 3.2],
                 [0.1, 1.3, 4.6]])

result = optimize(init, edges)
print(np.round(result, 3))
```

**Output**

```text
[[ 0.     0.     0.   ]
 [ 1.     0.     1.571]
 [ 1.     1.    -3.142]
 [ 0.     1.    -1.571]]
```

The output shows the optimized poses closing the square. Exact digits and the sign of $\pm\pi$ for the third heading may differ depending on angle wrapping and solver tolerances [Inference].

---

### Observability, Consistency, and Convergence

- **Observability:** with only relative measurements, the global frame is unobservable (gauge freedom). Range-only or bearing-only sensing adds further partial-observability issues, such as landmark initialization difficulties in monocular systems, where depth is unobservable from a single view.
- **Consistency:** an estimator is consistent when its reported covariance matches the actual error statistics. It is commonly assessed using the **Normalized Estimation Error Squared (NEES)**:

$$\text{NEES}_t = (x_t - \hat{x}_t)^\top \Sigma_t^{-1} (x_t - \hat{x}_t)$$

which should follow a $\chi^2$ distribution with degrees of freedom equal to the state dimension when the estimator is consistent.

- **Convergence (EKF-SLAM, linear-Gaussian case):** classical results show that map covariance decreases monotonically and landmark estimates become fully correlated, converging to a lower bound set by the initial robot uncertainty. These results assume linear-Gaussian models and do not automatically carry over to the nonlinear case.

---

### Common Challenges

| Challenge | Description | Mitigation |
| --- | --- | --- |
| **Drift** | Odometry error accumulates unboundedly | Loop closure, sensor fusion (IMU, LiDAR, vision) |
| **Data association errors** | Wrong landmark or scan pairing | Gating, JCBB, robust kernels, multi-hypothesis |
| **Perceptual aliasing** | Different places look identical (e.g., long corridors) | Geometric verification, sequence-based place recognition |
| **Dynamic environments** | People, forklifts, moving pallets violate the static-world assumption | Dynamic-object filtering, semantic masks, robust cost functions |
| **Computational cost** | Growth with map size and trajectory length | Sparse solvers, keyframes, submaps, marginalization, sliding windows |
| **Kidnapped robot / initialization** | Pose lost or unknown at start | Global relocalization, place recognition |
| **Degenerate geometry** | Featureless or self-similar regions make scan matching ill-conditioned | Multi-sensor fusion, degeneracy detection (e.g., Hessian eigenvalue analysis) |

---

### Comparison of Formulation Families

| Aspect | EKF-SLAM | Particle Filter (FastSLAM/GMapping) | Graph-Based (Smoothing) |
| --- | --- | --- | --- |
| **Posterior estimated** | Online (current pose + map) | Sampled full trajectory; per-particle map | Full SLAM (MAP over trajectory and map) |
| **Uncertainty model** | Single Gaussian | Non-parametric (particles) | Gaussian around the MAP solution |
| **Linearization** | Once per step (can become inconsistent) | Per-landmark EKFs or none (grid) | Iterative relinearization |
| **Loop closure handling** | Difficult; corrections propagate through the dense covariance | Resampling can lose diversity | Natural: add an edge and re-optimize |
| **Scalability** | Poor ($O(N^2)$) | Moderate | Good (sparse) |
| **Typical modern use** | Small maps, teaching, embedded | 2D LiDAR grid mapping | Dominant in current systems |

---

### Conclusion

SLAM is formulated as the estimation of a joint posterior over robot pose (or trajectory) and map, given controls and observations. The problem is specified by a motion model, an observation model, a map representation, and a data-association strategy. Solving it can proceed recursively through filtering or by batch and incremental optimization over a factor graph. Graph-based smoothing is the prevailing approach in modern AMR systems because of its sparsity, its ability to relinearize, and its natural handling of loop closures.

---

**Related Topics**

- Extended Kalman Filter SLAM implementation details
- Rao-Blackwellized particle filter SLAM (FastSLAM, GMapping)
- Pose graph optimization and factor graphs (g2o, GTSAM, Ceres, iSAM2)
- Scan matching algorithms (ICP, NDT, Correlative Scan Matching)
- Loop closure detection and place recognition
- Occupancy grid mapping
- Visual and visual-inertial SLAM (feature-based and direct methods)
- LiDAR and LiDAR-inertial SLAM
- Robust back ends and outlier rejection (robust kernels, switchable constraints, PCM)
- SLAM evaluation metrics (ATE, RPE, NEES)
- Lie groups and manifold optimization on $SE(2)$/$SE(3)$
- Semantic and dynamic-environment SLAM
- Multi-robot and collaborative SLAM
- Lifelong SLAM and map maintenance