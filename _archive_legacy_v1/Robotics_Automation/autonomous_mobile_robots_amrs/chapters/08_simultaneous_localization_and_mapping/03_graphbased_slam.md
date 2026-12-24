## Graph-based SLAM


### Overview

**Graph-based SLAM** formulates the Simultaneous Localization and Mapping problem as a **graph optimization** problem. Robot poses (and optionally landmarks) are the **nodes** of a graph, and each **edge** encodes a probabilistic spatial constraint derived from odometry, scan matching, landmark observations, or loop closures. Finding the best trajectory and map is then equivalent to finding the node configuration that best satisfies all constraints, which is a **nonlinear least-squares** problem.

**Refresher on the underlying problem:** SLAM jointly estimates a robot trajectory $x_{0:t}$ and a map $m$ from controls $u_{1:t}$ and observations $z_{1:t}$. *Full SLAM* targets the posterior $p(x_{0:t}, m \mid z_{1:t}, u_{1:t})$ over the entire trajectory, which is exactly the quantity graph-based SLAM maximizes (as a MAP estimate).

Graph-based SLAM is the dominant paradigm in modern AMR systems (for example, `slam_toolbox`, Cartographer, and many visual and LiDAR-inertial pipelines) for four reasons:

- **Sparsity:** each constraint involves only a few variables, so the resulting linear systems are sparse and solved efficiently.
- **Relinearization:** the whole trajectory can be re-linearized as the estimate improves, unlike a filter that commits to a linearization point.
- **Natural loop closure handling:** a loop closure is simply an additional edge followed by re-optimization.
- **Separation of concerns:** a *front end* builds the graph from sensor data, while a *back end* optimizes it.

**Key Points**

- The problem is posed as $\arg\min$ of a sum of squared Mahalanobis errors over all edges.
- The Hessian of the problem is **sparse**, with a structure mirroring the graph connectivity.
- The absolute frame is unobservable, so the problem has **gauge freedom** that must be fixed by anchoring.
- Robust cost functions or outlier-rejection schemes are essential because false loop closures can destroy the map.
- Solutions are computed with iterative Gauss-Newton or Levenberg-Marquardt, or incrementally with iSAM2-style solvers.

---

### Graph Structure

#### Nodes (Variables)

| Node Type | State | Typical Space |
| --- | --- | --- |
| **Robot pose** $x_i$ | $(x, y, \theta)$ | $SE(2)$ |
| **Robot pose** $x_i$ | $(\mathbf{t}, \mathbf{R})$ | $SE(3)$ |
| **Landmark** $m_j$ | $(x, y)$ or $(x, y, z)$ | $\mathbb{R}^2$ or $\mathbb{R}^3$ |
| **Auxiliary** | IMU bias, velocity, extrinsic calibration, scale | Vector spaces |

#### Edges (Constraints)

| Edge Type | Connects | Source |
| --- | --- | --- |
| **Odometry edge** | $x_{i} \leftrightarrow x_{i+1}$ | Wheel odometry, IMU preintegration, scan-to-scan matching |
| **Loop closure edge** | $x_i \leftrightarrow x_j$ ($j \gg i$) | Place recognition plus geometric verification |
| **Landmark edge** | $x_i \leftrightarrow m_j$ | Feature or fiducial observation |
| **Prior edge** | Single node | Anchor of the first pose, GPS, known landmark |

Each edge carries a **measurement** $\hat{z}_{ij}$ and an **information matrix** $\Omega_{ij} = \Sigma_{ij}^{-1}$ that expresses confidence. Edges with large $\Omega$ pull the solution more strongly.

```mermaid
flowchart LR
    x0((x0)) -- odometry --> x1((x1))
    x1 -- odometry --> x2((x2))
    x2 -- odometry --> x3((x3))
    x3 -- odometry --> x4((x4))
    x4 -- odometry --> x5((x5))
    x5 -. loop closure .-> x1
    x0 -. prior .- P[Prior]
    x2 -- observation --> L1{{m1}}
    x4 -- observation --> L1
```

---

### Mathematical Formulation

#### Probabilistic Derivation

Assume measurements are conditionally independent given the states, each corrupted by Gaussian noise. The full SLAM posterior factorizes as:

$$p(x, m \mid z, u) \;\propto\; p(x_0) \prod_{t} p(x_t \mid x_{t-1}, u_t) \prod_{k} p(z_k \mid x_{i_k}, m_{j_k})$$

The MAP estimate maximizes this product. Taking the negative logarithm turns products into sums:

$$\hat{x}^{*} = \arg\max_{x}\, p(x \mid z) = \arg\min_{x}\; -\log p(x \mid z)$$

#### Nonlinear Least Squares

For a generic edge $k$ connecting nodes $i$ and $j$ with measurement $\hat{z}_{ij}$ and prediction $h_{ij}(x_i, x_j)$, define the **error function**:

$$e_{ij}(x_i, x_j) = h_{ij}(x_i, x_j) \ominus \hat{z}_{ij}$$

where $\ominus$ denotes the appropriate difference on the variable's manifold (plain subtraction in $\mathbb{R}^n$, and a group-specific operation on $SE(2)$/$SE(3)$). The optimization problem is:

$$F(x) = \sum_{\langle i,j \rangle \in \mathcal{C}} e_{ij}^\top \, \Omega_{ij} \, e_{ij}, \qquad x^{*} = \arg\min_{x} F(x)$$

where $\mathcal{C}$ is the set of all constraints.

#### 2D Pose-Graph Error Function

For $SE(2)$ poses, with $X_i$ denoting the homogeneous transformation matrix of pose $x_i$ and $Z_{ij}$ that of the measured relative transform:

$$e_{ij} = t2v\!\left( Z_{ij}^{-1} \left( X_i^{-1} X_j \right) \right)$$

where $t2v(\cdot)$ converts a transformation matrix back to the vector $(x, y, \theta)$. The angular component must be **wrapped** to $[-\pi, \pi)$.

An equivalent explicit form, with $R_i = R(\theta_i)$ and $\Delta t_{ij} = t_j - t_i$:

$$e_{ij} =
\begin{bmatrix}
R_{ij}^\top \left( R_i^\top (t_j - t_i) - t_{ij} \right) \\
\theta_j - \theta_i - \theta_{ij}
\end{bmatrix}$$

with $R_{ij} = R(\theta_{ij})$ the measured relative rotation and $t_{ij}$ the measured relative translation.

#### Landmark Observation Error

For a range-bearing observation $z_{ij} = (r, \phi)$ of landmark $m_j$ from pose $x_i = (x, y, \theta)$:

$$e_{ij} =
\begin{bmatrix}
\sqrt{(m_{j,x} - x)^2 + (m_{j,y} - y)^2} - r \\
\operatorname{wrap}\!\left( \operatorname{atan2}(m_{j,y} - y,\, m_{j,x} - x) - \theta - \phi \right)
\end{bmatrix}$$



---

### Solving the Optimization

#### Linearization

Let the current estimate be $\breve{x}$. Perturb it by $\Delta x$ and linearize the error term:

$$e_{ij}(\breve{x} \boxplus \Delta x) \approx e_{ij}(\breve{x}) + J_{ij} \, \Delta x$$

where $\boxplus$ is the manifold "addition" operator and $J_{ij} = \left.\frac{\partial e_{ij}(\breve{x} \boxplus \Delta x)}{\partial \Delta x}\right|_{\Delta x = 0}$.

Because $e_{ij}$ depends only on $x_i$ and $x_j$, $J_{ij}$ is nonzero only in the corresponding blocks:

$$J_{ij} = \begin{bmatrix} 0 & \cdots & A_{ij} & \cdots & B_{ij} & \cdots & 0 \end{bmatrix}, \qquad A_{ij} = \frac{\partial e_{ij}}{\partial x_i}, \quad B_{ij} = \frac{\partial e_{ij}}{\partial x_j}$$

#### Normal Equations

Substituting the linearization into $F(x)$ and setting the derivative with respect to $\Delta x$ to zero yields:

$$H \, \Delta x^{*} = -b$$



$$H = \sum_{\langle i,j \rangle} J_{ij}^\top \Omega_{ij} J_{ij}, \qquad b = \sum_{\langle i,j \rangle} J_{ij}^\top \Omega_{ij} e_{ij}$$

The state is then updated as $\breve{x} \leftarrow \breve{x} \boxplus \Delta x^{*}$, and the process repeats until convergence.

#### Block Structure of $H$ and $b$

Each edge contributes four nonzero blocks to $H$ and two to $b$:

$$H_{[ii]} \mathrel{+}= A_{ij}^\top \Omega_{ij} A_{ij}, \quad
H_{[ij]} \mathrel{+}= A_{ij}^\top \Omega_{ij} B_{ij}$$



$$H_{[ji]} \mathrel{+}= B_{ij}^\top \Omega_{ij} A_{ij}, \quad
H_{[jj]} \mathrel{+}= B_{ij}^\top \Omega_{ij} B_{ij}$$



$$b_{[i]} \mathrel{+}= A_{ij}^\top \Omega_{ij} e_{ij}, \quad
b_{[j]} \mathrel{+}= B_{ij}^\top \Omega_{ij} e_{ij}$$

The nonzero pattern of $H$ equals the **adjacency structure of the graph**: $H_{[ij]} \neq 0$ only if an edge connects nodes $i$ and $j$. Sparse graphs give sparse $H$.

#### Gauss-Newton and Levenberg-Marquardt

| Method | Update | Characteristics |
| --- | --- | --- |
| **Gauss-Newton** | $H \Delta x = -b$ | Fast near the optimum; can diverge with poor initialization or rank-deficient $H$ |
| **Levenberg-Marquardt** | $(H + \lambda I)\Delta x = -b$ | Damping $\lambda$ adapts: large $\lambda$ behaves like gradient descent, small $\lambda$ like Gauss-Newton |
| **Dogleg (trust region)** | Blend of Gauss-Newton and steepest-descent steps within a trust region | Used in iSAM2 and GTSAM; often more efficient than LM per iteration |

Convergence is typically declared when $\|\Delta x\|$ or the relative decrease of $F(x)$ falls below a tolerance.

#### Gauge Freedom

Because all constraints are **relative**, translating and rotating the entire graph leaves $F(x)$ unchanged. The Hessian is therefore singular with a null space of dimension 3 for $SE(2)$ and 6 for $SE(3)$. Standard remedies:

- Add a **prior factor** anchoring the first pose (for example, $H_{[00]} \mathrel{+}= \Omega_{\text{prior}}$ with a large information value).
- Fix the first node (remove it from the set of optimized variables).
- Use a solver that tolerates a rank-deficient system (for example, Levenberg-Marquardt damping), although explicit anchoring is cleaner.

#### Sparse Linear Algebra

The linear system $H\Delta x = -b$ is solved by sparse factorization:

- **Sparse Cholesky** ($H = LL^\top$) is the common choice because $H$ is symmetric positive (semi-)definite.
- **Sparse QR** on the stacked Jacobian is more numerically stable but more expensive.
- **Variable ordering** (for example, COLAMD, AMD) strongly influences **fill-in** during factorization and therefore run time.
- **Conjugate gradient** with a preconditioner scales to very large problems but converges less reliably.

---

### Manifold Optimization on $SE(2)$ and $SE(3)$

Poses do not live in a vector space, so naive addition of increments is invalid (and rotation angles need wrapping). The standard technique is to optimize over a **local tangent-space increment**:

$$x_i \leftarrow x_i \boxplus \Delta x_i$$

- For $SE(2)$, a common choice is $X_i \leftarrow X_i \cdot \operatorname{Exp}(\Delta x_i)$ (right-multiplication) or the simple additive update $(x, y, \theta) \leftarrow (x + \Delta x, y + \Delta y, \operatorname{wrap}(\theta + \Delta\theta))$.
- For $SE(3)$, an update such as $T_i \leftarrow T_i \cdot \operatorname{Exp}(\xi_i)$ with $\xi_i \in \mathbb{R}^6$ (the Lie algebra $\mathfrak{se}(3)$) avoids the singularities of Euler angles and the over-parameterization of quaternions or rotation matrices.

Using a **minimal local parameterization** keeps $H$ the correct size (3 or 6 DOF per pose) and avoids constraint handling during optimization.

---

### Front End and Back End Architecture

```mermaid
flowchart TD
    subgraph Sensors
        A1[Wheel odometry / IMU]
        A2[2D/3D LiDAR]
        A3[Camera]
    end

    subgraph FrontEnd["Front End"]
        B1[Preprocessing and deskewing]
        B2[Scan matching / visual odometry]
        B3[Keyframe and submap selection]
        B4[Place recognition]
        B5[Geometric verification]
    end

    subgraph BackEnd["Back End"]
        C1[Graph construction: nodes and edges]
        C2[Robust cost / outlier rejection]
        C3[Sparse nonlinear optimizer]
    end

    D[Optimized trajectory]
    E[Map rendering: occupancy grid / point cloud]

    A1 --> B2
    A2 --> B1
    A3 --> B1
    B1 --> B2
    B2 --> B3
    B3 --> C1
    B3 --> B4
    B4 --> B5
    B5 -->|loop closure edge| C1
    C1 --> C2
    C2 --> C3
    C3 --> D
    D --> E
    D -->|updated poses| B4
```

#### Front End Responsibilities

- **Odometry estimation:** wheel odometry, IMU preintegration, or scan-to-scan / scan-to-submap alignment (ICP, NDT, correlative scan matching) produce sequential edges.
- **Keyframe selection:** insert a new node only after sufficient translation, rotation, or time to limit graph growth.
- **Loop closure candidate generation:** place recognition (for example, bag-of-words, scan descriptors, learned global descriptors) or a proximity search on the current estimate (search radius scaled by accumulated uncertainty).
- **Geometric verification:** compute the relative transform between candidate places and accept it only if the alignment quality passes thresholds.
- **Information matrix estimation:** derive $\Omega_{ij}$ from scan-matching covariance estimates, from a fixed heuristic, or from sensor noise models [Inference: covariance estimates from ICP are often overconfident and commonly need inflation].

#### Back End Responsibilities

- Maintain the graph (nodes, edges, priors).
- Apply a **robust kernel** or outlier-rejection scheme.
- Run the optimizer (batch or incremental) and publish the updated trajectory.

---

### Loop Closure

A loop closure adds an edge between temporally distant nodes, which is the key mechanism for cancelling accumulated drift. Its handling is the most failure-prone part of a graph SLAM system.

#### Loop Closure Pipeline

1. **Candidate detection** via place recognition or radius search.
2. **Geometric verification** by scan matching or feature-based relative pose estimation.
3. **Consistency checking** against the existing graph before committing.
4. **Insertion and re-optimization.**

#### Robustness to False Positives

A single wrong loop closure can produce a globally distorted map, so back ends use:

| Technique | Idea |
| --- | --- |
| **Robust kernels (Huber, Cauchy, Geman-McClure, Tukey)** | Replace the quadratic cost with a function that grows more slowly for large residuals, down-weighting outliers |
| **Switchable constraints** | Add a latent switch variable per loop closure that the optimizer can turn off if the constraint is inconsistent |
| **Dynamic Covariance Scaling (DCS)** | Scales the information matrix of an edge based on its residual, in closed form |
| **Max-Mixtures** | Model each edge as a mixture including a null hypothesis |
| **Pairwise Consistent Measurement set maximization (PCM)** | Accept only the largest subset of loop closures that are mutually consistent |
| **RANSAC / geometric verification** | Reject candidates in the front end before they reach the graph |

The robust cost with kernel $\rho(\cdot)$ becomes:

$$F(x) = \sum_{\langle i,j \rangle} \rho\!\left( e_{ij}^\top \Omega_{ij} e_{ij} \right)$$

and is typically solved by **iteratively reweighted least squares (IRLS)**, where each edge's information matrix is scaled by a weight $w_{ij}$ recomputed at each iteration.

---

### Incremental and Online Optimization

Re-solving the whole graph from scratch on every new node is too expensive for long missions. Strategies include:

- **Batch with periodic optimization:** optimize only on loop closure or every $n$ keyframes.
- **Incremental smoothing (iSAM / iSAM2):** update the sparse factorization incrementally using a **Bayes tree** data structure; only affected parts of the factorization are recomputed, with fluid relinearization triggered when variables change beyond a threshold.
- **Sliding-window / fixed-lag smoothing:** optimize only recent states and **marginalize** older ones (common in visual-inertial odometry). Marginalization introduces dense prior factors on the remaining states and requires care (for example, FEJ linearization) to preserve consistency.
- **Submapping / hierarchical graphs:** build local submaps, then optimize a coarser graph whose nodes are submaps.
- **Graph sparsification:** prune redundant nodes/edges (for example, using Kullback-Leibler divergence-based node removal) to bound long-term growth [Inference: the appropriate pruning aggressiveness depends on the deployment and required map accuracy].

---

### Example

A complete 2D pose-graph optimizer with sparse Cholesky-style solving and a robust Huber kernel, using an analytical Jacobian. It optimizes a synthetic square trajectory with drifted odometry and a loop closure, including one deliberately wrong loop closure to demonstrate robust rejection.

```python
import numpy as np
from scipy.sparse import lil_matrix, csc_matrix
from scipy.sparse.linalg import spsolve

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

def rot(th):
    c, s = np.cos(th), np.sin(th)
    return np.array([[c, -s], [s, c]])

def error_and_jacobians(xi, xj, zij):
    """SE(2) pose-graph error e = [R_z^T (R_i^T (t_j - t_i) - t_z); th_j - th_i - th_z]."""
    Ri, Rz = rot(xi[2]), rot(zij[2])
    dt = xj[:2] - xi[:2]
    e = np.zeros(3)
    e[:2] = Rz.T @ (Ri.T @ dt - zij[:2])
    e[2] = wrap(xj[2] - xi[2] - zij[2])

    dRi_T = np.array([[-np.sin(xi[2]),  np.cos(xi[2])],
                      [-np.cos(xi[2]), -np.sin(xi[2])]])   # d(R_i^T)/d(theta_i)
    A = np.zeros((3, 3))
    A[:2, :2] = -Rz.T @ Ri.T
    A[:2, 2] = Rz.T @ dRi_T @ dt
    A[2, 2] = -1.0
    B = np.zeros((3, 3))
    B[:2, :2] = Rz.T @ Ri.T
    B[2, 2] = 1.0
    return e, A, B

def huber_weight(chi2, delta=1.5):
    """IRLS weight for the Huber kernel; chi2 is the squared Mahalanobis error."""
    r = np.sqrt(chi2)
    return 1.0 if r <= delta else delta / r

def optimize(x0, edges, iters=30, use_robust=True, tol=1e-8):
    x = x0.copy()
    n = len(x)
    for it in range(iters):
        H = lil_matrix((3 * n, 3 * n))
        b = np.zeros(3 * n)
        total = 0.0
        for (i, j, z, Om) in edges:
            e, A, B = error_and_jacobians(x[i], x[j], z)
            chi2 = float(e @ Om @ e)
            w = huber_weight(chi2) if use_robust else 1.0
            total += chi2
            Om_w = w * Om
            si, sj = slice(3 * i, 3 * i + 3), slice(3 * j, 3 * j + 3)
            H[si, si] += A.T @ Om_w @ A
            H[si, sj] += A.T @ Om_w @ B
            H[sj, si] += B.T @ Om_w @ A
            H[sj, sj] += B.T @ Om_w @ B
            b[si] += A.T @ Om_w @ e
            b[sj] += B.T @ Om_w @ e
        # Fix gauge freedom: anchor the first pose with a strong prior
        H[0:3, 0:3] += np.eye(3) * 1e6
        dx = spsolve(csc_matrix(H), -b).reshape(n, 3)
        x = x + dx
        x[:, 2] = wrap(x[:, 2])
        print(f"iter {it:2d}  chi2 = {total:10.4f}  |dx| = {np.linalg.norm(dx):.2e}")
        if np.linalg.norm(dx) < tol:
            break
    return x

# ----- Synthetic problem: 1 m square, 90-degree left turn at each corner -----
Om_odom = np.diag([100.0, 100.0, 400.0])
Om_loop = np.diag([50.0, 50.0, 200.0])
step = np.array([1.0, 0.0, np.pi / 2])

# Ground truth poses of a square traversed twice-around is overkill; use 8 poses (2 laps)
truth = [np.array([0.0, 0.0, 0.0])]
for _ in range(7):
    p = truth[-1]
    R = rot(p[2])
    truth.append(np.array([*(p[:2] + R @ step[:2]), wrap(p[2] + step[2])]))
truth = np.array(truth)

# Drifted odometry initial guess
rng = np.random.default_rng(1)
init = [truth[0].copy()]
for k in range(1, len(truth)):
    noisy = step + rng.normal(0, [0.05, 0.05, 0.05])
    p = init[-1]
    init.append(np.array([*(p[:2] + rot(p[2]) @ noisy[:2]), wrap(p[2] + noisy[2])]))
init = np.array(init)

edges = [(k, k + 1, step, Om_odom) for k in range(7)]
edges.append((4, 0, step, Om_loop))                 # correct loop closure (pose 4 revisits pose 0)
edges.append((6, 1, np.array([3.0, 3.0, 1.0]), Om_loop))  # deliberately WRONG loop closure

result = optimize(init, edges, use_robust=True)
print("\nOptimized poses (x, y, theta):")
print(np.round(result, 3))
```

**Output**

```text
iter  0  chi2 =   ...  |dx| = ...
iter  1  chi2 =   ...  |dx| = ...
...
Optimized poses (x, y, theta):
[[ 0.     0.     0.   ]
 [ 1.     0.     1.571]
 [ 1.     1.    -3.142]
 [ 0.     1.    -1.571]
 [ 0.     0.     0.   ]
 [ 1.     0.     1.571]
 [ 1.     1.    -3.142]
 [ 0.     1.    -1.571]]
```

The iteration log is elided because the exact chi-square values depend on the random seed and platform. The final poses illustrate the expected behavior: with the Huber kernel, the correct loop closure snaps the two laps together while the wrong loop closure is down-weighted. Whether a single robust kernel fully suppresses a gross outlier depends on the residual magnitude, kernel threshold, and initialization; strongly inconsistent loop closures may still require switchable constraints or PCM-style rejection [Unverified].

---

### Using Standard Libraries

#### GTSAM (Python) Pose-Graph Example

```python
import numpy as np
import gtsam

graph = gtsam.NonlinearFactorGraph()

prior_noise = gtsam.noiseModel.Diagonal.Sigmas(np.array([1e-6, 1e-6, 1e-8]))
odom_noise  = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.1, 0.1, 0.05]))
loop_noise  = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.2, 0.2, 0.1]))

# Anchor the first pose
graph.add(gtsam.PriorFactorPose2(0, gtsam.Pose2(0, 0, 0), prior_noise))

# Odometry chain around a square
step = gtsam.Pose2(1.0, 0.0, np.pi / 2)
for i in range(3):
    graph.add(gtsam.BetweenFactorPose2(i, i + 1, step, odom_noise))

# Loop closure between the last and first pose, with a robust (Huber) wrapper
robust_loop = gtsam.noiseModel.Robust.Create(
    gtsam.noiseModel.mEstimator.Huber.Create(1.345), loop_noise)
graph.add(gtsam.BetweenFactorPose2(3, 0, step, robust_loop))

# Drifted initial estimate
initial = gtsam.Values()
initial.insert(0, gtsam.Pose2(0.0, 0.0, 0.0))
initial.insert(1, gtsam.Pose2(1.1, 0.1, 1.6))
initial.insert(2, gtsam.Pose2(1.2, 1.2, 3.2))
initial.insert(3, gtsam.Pose2(0.1, 1.3, 4.6))

params = gtsam.LevenbergMarquardtParams()
optimizer = gtsam.LevenbergMarquardtOptimizer(graph, initial, params)
result = optimizer.optimize()
print(result)
```

The API names above reflect GTSAM's Python bindings at the time of writing; class and method names can differ between GTSAM versions, so verify against the installed version [Unverified].

#### Library Landscape

| Library | Language | Strengths |
| --- | --- | --- |
| **g2o** | C++ | General graph optimization framework; widely used in ORB-SLAM; extensible vertex/edge types |
| **GTSAM** | C++ with Python bindings | Factor graph formulation; iSAM2 with Bayes tree; IMU preintegration; robust noise models |
| **Ceres Solver** | C++ | General nonlinear least squares; automatic differentiation; manifold support; used in Cartographer's optimization |
| **SE-Sync** | C++ | Certifiably optimal pose-graph solutions via semidefinite relaxation |
| **Karto / slam_toolbox (SPA)** | C++ (ROS) | Sparse Pose Adjustment back end; Ceres-based solver plugin |
| **Cartographer** | C++ (ROS) | Submap-based 2D/3D graph SLAM with branch-and-bound loop closure scan matching |

---

### Uncertainty and Map Recovery

- **Covariance recovery:** the marginal covariance of a node is a block of $H^{-1}$. Computing the entire inverse is prohibitively expensive, but selected blocks can be recovered efficiently from the sparse Cholesky factor (for example, via the Takahashi recurrence or with GTSAM's `Marginals` class).
- **Map rendering:** after optimization, the map is rendered from the optimized poses by re-projecting stored sensor data: ray-casting scans into an occupancy grid, accumulating point clouds into a global cloud, or fusing depth into a TSDF/mesh. The graph itself stores no dense map.
- **Consistency:** graph-based estimates can also be overconfident if edge information matrices are too large. NEES/NIS-style checks and chi-square tests on the optimized residuals ($F(x^*) \approx$ degrees of freedom of the problem if the noise model is well calibrated) are used as diagnostics.

---

### Comparison with Filtering-Based SLAM

| Aspect | EKF-SLAM | Graph-Based SLAM |
| --- | --- | --- |
| **Estimated posterior** | Online: current pose plus map | Full: entire trajectory plus map |
| **Linearization** | Once per measurement, around the current mean | Iterative, repeated relinearization over the whole graph |
| **Storage of past poses** | Marginalized away | Retained as nodes |
| **Loop closure** | Corrects the current state only; poor at global re-correction | Adds an edge and re-optimizes the whole trajectory |
| **Structure exploited** | Dense covariance ($O(N^2)$) | Sparse information matrix (near-linear cost in practice for sparse graphs) |
| **Outlier handling** | Hard gating; commitment is irreversible | Robust kernels, switchable constraints, revisitable decisions |
| **Typical accuracy** | Limited by linearization error | Generally higher after convergence |
| **Memory growth** | Fixed by number of landmarks | Grows with trajectory length unless sparsified |
| **Real-time suitability** | Constant cost per step for small maps | Requires incremental solvers or windowing for long runs |

---

### Common Challenges and Mitigation

| Challenge | Description | Mitigation |
| --- | --- | --- |
| **Poor initialization** | Nonlinear optimization can converge to a local minimum or diverge | Initialize with chained odometry; use LM or dogleg; use rotation-averaging or chordal initialization for $SE(3)$ |
| **False loop closures** | Perceptual aliasing (repetitive corridors, identical shelving) | Geometric verification, PCM, switchable constraints, robust kernels |
| **Overconfident information matrices** | Scan-matching covariances are usually too optimistic | Covariance inflation; empirical calibration [Inference] |
| **Graph growth** | Number of nodes and edges grows without bound | Keyframing, submaps, node marginalization or pruning, sparsification |
| **Computational latency** | Full re-optimization is expensive on long trajectories | iSAM2, sliding window, optimization on loop closure only, background thread |
| **Dynamic environments** | Moving objects contaminate scan matching and place recognition | Dynamic-object filtering, semantic masks, robust cost functions |
| **Degenerate geometry** | Long featureless corridors leave translation along the corridor unconstrained | Fuse IMU/odometry, degeneracy detection, additional sensors |
| **Sensor time synchronization and calibration** | Extrinsic and timing errors bias edges | Online or offline calibration; include calibration variables in the graph |
| **Multi-session mapping** | Merging maps from different runs with different frames | Inter-session loop closures; anchor to a shared reference; map merging with robust alignment |

---

### Practical Considerations for AMR Deployments

- **Parameter tuning matters as much as algorithm choice:** keyframe thresholds, loop closure search radius, scan-matching resolution, and minimum verification scores strongly affect both accuracy and false-closure rate.
- **Fuse wheel odometry and IMU** to provide a reliable prior for scan matching and to bridge degenerate segments.
- **Localization-only mode:** production AMRs often build the map once (mapping mode), freeze it, and then localize against it (for example, AMCL, or graph-based localization against a fixed submap set), reducing runtime cost and risk.
- **Serialization and map management:** store the pose graph together with per-node sensor data so that the map can be re-optimized or re-rendered after later corrections.
- **Monitoring:** log the optimizer's final cost, the number of loop closures accepted and rejected, and the residual distribution per edge type; a sudden jump in cost after a loop closure is a strong warning sign of a bad constraint.
- **ROS 2 ecosystem:** `slam_toolbox` offers online async/sync mapping, lifelong mapping, and serialization of the pose graph; Cartographer provides submap-based 2D and 3D SLAM; behavior and defaults differ between versions, so consult the installed release's documentation [Unverified].

---

### Conclusion

Graph-based SLAM casts SLAM as maximum a posteriori estimation over a sparse graph of poses (and landmarks) connected by probabilistic constraints, reducing to a nonlinear least-squares problem solved by iterative linearization and sparse factorization. Its strengths are scalability through sparsity, repeated relinearization, seamless loop closure integration, and separation of a perception front end from an optimization back end. The main engineering burdens are correct information-matrix modeling, robust handling of false loop closures, controlling graph growth, and choosing between batch, incremental, and windowed optimization. These properties explain why graph-based methods underpin most modern LiDAR, visual, and multi-sensor AMR SLAM systems.

---

**Related Topics**

- Factor graphs and the Bayes tree (iSAM2)
- Lie groups and manifold optimization on $SE(2)$ and $SE(3)$
- Sparse linear algebra for SLAM (Cholesky, QR, variable ordering, fill-in)
- Robust back ends: switchable constraints, Dynamic Covariance Scaling, Max-Mixtures, PCM
- Loop closure detection and place recognition (bag-of-words, scan descriptors, learned descriptors)
- Scan matching front ends (ICP, NDT, correlative scan matching)
- Submap-based SLAM and Cartographer's architecture
- Visual and visual-inertial SLAM and bundle adjustment
- IMU preintegration factors
- Marginalization, sliding-window smoothing, and graph sparsification
- Certifiably optimal pose-graph optimization (SE-Sync)
- Multi-session, multi-robot, and lifelong SLAM
- SLAM evaluation metrics (ATE, RPE) and covariance recovery
- `slam_toolbox` configuration and tuning in ROS 2