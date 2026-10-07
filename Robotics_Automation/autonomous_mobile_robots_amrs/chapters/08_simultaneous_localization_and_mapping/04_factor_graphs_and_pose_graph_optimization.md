## Factor Graphs and Pose Graph Optimization


### Overview

A **factor graph** is a bipartite graphical model that represents the factorization of a joint probability density (or, equivalently, a cost function) over a set of variables. In SLAM, the variables are robot poses, landmarks, and auxiliary states such as sensor biases, and the **factors** encode probabilistic constraints derived from odometry, scan matching, landmark observations, loop closures, and priors. **Pose graph optimization (PGO)** is the special case in which all variables are robot poses and all factors are relative-pose constraints between pairs of poses (plus a prior that anchors the graph).

**Refresher on the underlying problem:** *Graph-based SLAM* casts full SLAM, the estimation of the entire trajectory and map from all controls and observations, as a maximum a posteriori (MAP) problem that reduces to sparse nonlinear least squares. Factor graphs are the modeling language for that formulation, and PGO is its most widely deployed instance in AMR systems.

**Key Points**

- A factor graph has two node types: **variable nodes** (unknowns) and **factor nodes** (constraints or measurements). Edges connect each factor only to the variables it depends on.
- MAP inference on a factor graph with Gaussian noise is equivalent to **nonlinear least squares**.
- The sparsity of the factor graph directly determines the sparsity of the Jacobian and the Hessian (information matrix), which makes large problems tractable.
- PGO removes landmarks from the state, which yields a smaller problem, and treats front-end-derived relative-pose measurements as the data.
- Because all measurements are relative, the problem has **gauge freedom**, which must be fixed with a prior or an anchored node.
- Rotations make PGO **nonconvex**, so initialization and solver choice matter; certifiable methods exist for a class of problems.

---

### Factor Graph Fundamentals

#### Probabilistic Factorization

Let $\Theta = \{\theta_1, \dots, \theta_n\}$ be the set of variables. The joint posterior given all measurements factorizes into a product of local factors:

$$p(\Theta \mid Z) \;\propto\; \prod_{k} \phi_k(\Theta_k)$$

where each factor $\phi_k$ depends only on a small subset $\Theta_k \subseteq \Theta$ (the variables adjacent to factor $k$ in the graph).

The MAP estimate is:

$$\Theta^{*} = \arg\max_{\Theta} \prod_k \phi_k(\Theta_k)$$

#### Gaussian Factors and Least Squares

A measurement $z_k$ with model $h_k(\Theta_k)$ and Gaussian noise $v_k \sim \mathcal{N}(0, \Sigma_k)$ gives a factor:

$$\phi_k(\Theta_k) \;\propto\; \exp\!\left( -\tfrac{1}{2} \left\| h_k(\Theta_k) - z_k \right\|^2_{\Sigma_k} \right)$$

where $\|e\|^2_{\Sigma} = e^\top \Sigma^{-1} e$ is the squared Mahalanobis norm. Taking the negative logarithm turns the product into a sum, so MAP estimation becomes:

$$\Theta^{*} = \arg\min_{\Theta} \sum_k \left\| h_k(\Theta_k) - z_k \right\|^2_{\Sigma_k}$$

**Standard factor types in SLAM:**

| Factor | Variables | Measurement |
| --- | --- | --- |
| **Prior factor** | One pose (or landmark) | Absolute pose or position with covariance; anchors the gauge |
| **Between (odometry) factor** | Two consecutive poses | Relative transform from odometry or scan matching |
| **Loop closure factor** | Two temporally distant poses | Relative transform from place recognition plus verification |
| **Landmark (projection or range-bearing) factor** | One pose, one landmark | Camera pixel, range, bearing |
| **IMU preintegration factor** | Two poses, two velocities, IMU biases | Preintegrated inertial measurements |
| **GPS / absolute-position factor** | One pose | Global position measurement |

#### Bipartite Structure

```mermaid
flowchart LR
    x0((x0)) --- fp[/prior/]
    x0 --- f01[/odom/]
    f01 --- x1((x1))
    x1 --- f12[/odom/]
    f12 --- x2((x2))
    x2 --- f23[/odom/]
    f23 --- x3((x3))
    x3 --- fl[/loop closure/]
    fl --- x0
    x1 --- fo1[/obs/]
    fo1 --- l1{l1}
    x3 --- fo2[/obs/]
    fo2 --- l1
```

Circles and diamonds denote variable nodes; parallelograms denote factor nodes. Every factor connects only to the variables it constrains, and the graph contains no variable-to-variable or factor-to-factor edges.

#### Factor Graph vs. Markov Random Field vs. Bayesian Network

| Model | Structure | Relation to factor graphs |
| --- | --- | --- |
| **Bayesian network** | Directed acyclic graph of conditional probabilities | Each conditional becomes one factor |
| **Markov random field** | Undirected graph with clique potentials | Each clique potential becomes one factor |
| **Factor graph** | Bipartite graph exposing the factorization explicitly | Superset view; makes the exact factorization unambiguous |

The factor graph is preferred in SLAM because it makes the exact structure of the cost function explicit, including higher-arity factors that an undirected graph would hide inside a clique.

---

### Pose Graph Optimization

#### Problem Statement

Given $n$ poses $x = \{x_1, \dots, x_n\}$ and a set of relative-pose measurements $\{\hat{z}_{ij}\}$ for edges $(i,j) \in \mathcal{E}$, each with an information matrix $\Omega_{ij}$, find:

$$x^{*} = \arg\min_{x} \sum_{(i,j) \in \mathcal{E}} e_{ij}(x_i, x_j)^\top \, \Omega_{ij} \, e_{ij}(x_i, x_j)$$

with the relative-pose error defined on the pose group.

#### Error Functions

**$SE(2)$ error.** With $X_i$ the homogeneous matrix of pose $x_i$ and $Z_{ij}$ that of the measurement:

$$e_{ij} = t2v\!\left( Z_{ij}^{-1} \, X_i^{-1} X_j \right)$$

Equivalently, with $R_i = R(\theta_i)$, measured translation $t_{ij}$, and measured rotation angle $\theta_{ij}$:

$$e_{ij} =
\begin{bmatrix}
R(\theta_{ij})^\top \left( R_i^\top (t_j - t_i) - t_{ij} \right) \\
\operatorname{wrap}(\theta_j - \theta_i - \theta_{ij})
\end{bmatrix}$$

**$SE(3)$ error.** With $T_i, T_j \in SE(3)$ and measured relative transform $\hat{T}_{ij}$:

$$e_{ij} = \operatorname{Log}\!\left( \hat{T}_{ij}^{-1} \, T_i^{-1} T_j \right)^{\vee} \in \mathbb{R}^6$$

where $\operatorname{Log}$ is the logarithm map from $SE(3)$ to $\mathfrak{se}(3)$ and $(\cdot)^\vee$ maps the Lie algebra element to $\mathbb{R}^6$.

**Separated rotation-translation form (common in PGO literature):**

$$e_{ij}^{R} = \operatorname{Log}\!\left( \hat{R}_{ij}^\top R_i^\top R_j \right), \qquad
e_{ij}^{t} = R_i^\top (t_j - t_i) - \hat{t}_{ij}$$

with a total cost weighting the two parts by rotation and translation information ($\kappa_{ij}$ and $\tau_{ij}$ in the isotropic Langevin/Gaussian model used by SE-Sync).

#### Gauge Freedom

Applying any rigid transform $G$ to all poses, $x_i \mapsto G \oplus x_i$, leaves every relative constraint, and therefore the cost, unchanged. The solution is only defined up to $G \in SE(2)$ (3 degrees of freedom) or $SE(3)$ (6 degrees of freedom). Remedies:

- Add a **prior factor** on the first pose with high information.
- **Fix** the first pose (remove it from the optimized variable set).
- Add a Levenberg-Marquardt damping term (works but is not a principled fix).

Without one of these, the Hessian is singular and a direct solver will fail or return arbitrary results.

---

### Manifold Optimization

Poses live on Lie groups, not in $\mathbb{R}^n$, so increments are applied through a **retraction**:

$$x_i \leftarrow x_i \boxplus \delta_i, \qquad \delta_i \in \mathbb{R}^{d}, \quad d = 3 \text{ for } SE(2),\; d = 6 \text{ for } SE(3)$$

Common choices for $SE(3)$:

| Parameterization | Update | Notes |
| --- | --- | --- |
| **Right perturbation** | $T \leftarrow T \cdot \operatorname{Exp}(\delta)$ | Increment expressed in the body frame; widely used in GTSAM |
| **Left perturbation** | $T \leftarrow \operatorname{Exp}(\delta) \cdot T$ | Increment expressed in the world frame |
| **Euler angles** | Additive on angles | Gimbal lock and singularities; avoid |
| **Quaternion (over-parameterized)** | Normalize after update | Requires handling of the unit-norm constraint |

Using a **minimal local parameterization** keeps $H$ at size $d \cdot n$ and avoids constrained optimization. The Jacobian is taken with respect to $\delta$ evaluated at $\delta = 0$.

---

### Solving the Optimization

#### Gauss-Newton on the Factor Graph

Linearize each factor about the current estimate $\breve{x}$:

$$e_k(\breve{x} \boxplus \Delta x) \approx e_k(\breve{x}) + J_k \, \Delta x$$

Stack all whitened residuals and Jacobians (whitening: multiply by $\Sigma_k^{-1/2}$) into $\tilde{J}$ and $\tilde{e}$. The linear least-squares problem is:

$$\Delta x^{*} = \arg\min_{\Delta x} \left\| \tilde{J} \, \Delta x + \tilde{e} \right\|^2$$

with normal equations:

$$\underbrace{\tilde{J}^\top \tilde{J}}_{H} \, \Delta x = \underbrace{-\tilde{J}^\top \tilde{e}}_{-b}$$

Then update $\breve{x} \leftarrow \breve{x} \boxplus \Delta x$ and repeat until convergence.

#### Sparsity Structure

- Each row-block of $\tilde{J}$ (one per factor) has nonzero blocks only in the columns of the variables adjacent to that factor.
- $H = \tilde{J}^\top \tilde{J}$ has a nonzero block $H_{[ij]}$ if and only if variables $i$ and $j$ share at least one factor, so **the sparsity pattern of $H$ equals the adjacency structure of the variable-to-variable graph** obtained by eliminating factor nodes.
- For a pure odometry chain, $H$ is block-tridiagonal. Each loop closure adds off-diagonal blocks and can create fill-in during factorization.

#### Direct Solvers and Factorization

| Method | Factorization | Notes |
| --- | --- | --- |
| **Sparse Cholesky** | $H = L L^\top$ | Fastest on well-conditioned problems; requires $H$ positive definite (gauge fixed) |
| **Sparse QR** | $\tilde{J} = Q R$ | More numerically stable (avoids squaring the condition number); slower |
| **Sparse LDL$^\top$** | $H = L D L^\top$ | Variant of Cholesky with fewer square roots |
| **Preconditioned conjugate gradient (PCG)** | Iterative | Scales to very large problems; convergence depends on the preconditioner (for example, block-Jacobi, incomplete Cholesky) |

#### Variable Elimination and the Bayes Net

Eliminating variables in a chosen order $\pi$ converts the factor graph into a **Bayes net** (a directed model of conditionals) whose structure equals that of the Cholesky factor $R$ (in the QR view) of the ordered system. The elimination order strongly influences **fill-in**:

- A poor ordering can turn a sparse $H$ into a nearly dense factor.
- Heuristics such as **COLAMD** and **AMD** minimize fill-in approximately; **nested dissection** is used for very large planar-like graphs.
- Loop closures increase treewidth, so cost grows with the number and structure of loops [Inference: exact scaling depends on graph topology and ordering].

#### Trust-Region and Damped Variants

| Method | Update | Behavior |
| --- | --- | --- |
| **Gauss-Newton** | $H \Delta x = -b$ | Fast near optimum; may diverge from poor initialization |
| **Levenberg-Marquardt** | $(H + \lambda \, \mathrm{diag}(H)) \Delta x = -b$ or $(H + \lambda I)$ | Adaptive damping interpolates between GN and gradient descent |
| **Dogleg** | Combines the Gauss-Newton and steepest-descent steps inside a trust region | Efficient; used in iSAM2 |

---

### Incremental Inference: iSAM and iSAM2

Re-solving from scratch on every new pose is wasteful. **iSAM2** maintains and updates the factorization incrementally using a **Bayes tree**.

#### Bayes Tree

The Bayes tree is a directed tree whose nodes are **cliques** (groups of variables) obtained by converting the Bayes net into a chordal structure. Each clique stores a conditional density $p(F \mid S)$ over its frontal variables $F$ given its separator $S$.

- Adding a new factor only affects the path from the involved cliques up to the root.
- The affected portion of the tree is **re-eliminated**; the rest of the factorization is reused.
- **Fluid relinearization** relinearizes only variables whose estimates changed beyond a threshold since their last linearization.
- **Partial state updates** update only the variables affected by the change instead of the full state.

```mermaid
flowchart TD
    A[New factors arrive] --> B[Identify affected cliques in Bayes tree]
    B --> C[Remove affected sub-tree]
    C --> D[Convert to factor graph + new factors]
    D --> E[Re-eliminate with new variable ordering]
    E --> F[Reattach new cliques to tree]
    F --> G{Variables exceed relinearization threshold?}
    G -- yes --> H[Relinearize selected variables]
    G -- no --> I[Back-substitute for updated estimate]
    H --> I
    I --> J[Publish updated trajectory / map]
```

#### Windowing and Marginalization

| Strategy | Idea | Trade-off |
| --- | --- | --- |
| **Batch optimization** | Solve the whole graph when needed (for example, after a loop closure) | Simple; latency grows with graph size |
| **Fixed-lag smoothing** | Optimize only the last $L$ states; marginalize older ones | Bounded cost; marginalization creates dense prior factors and can hurt consistency (mitigated by first-estimates Jacobian techniques) |
| **Submapping** | Optimize local submaps, then a graph over submap poses | Reduces graph size; introduces approximation |
| **Graph sparsification** | Remove nodes and replace them with an approximating sparse factor set | Bounds long-term growth; approximation error is introduced [Inference: depends on the pruning criterion] |

---

### Robust Pose Graph Optimization

A single false loop closure can destroy the estimate. Robust PGO addresses outliers at the back end.

#### Robust Cost Functions

Replace the quadratic cost with $\rho(\cdot)$:

$$F(x) = \sum_{(i,j)} \rho\!\left( e_{ij}^\top \Omega_{ij} e_{ij} \right)$$

| Kernel $\rho(s)$, with $s$ the squared error and $\delta$ a threshold | Behavior |
| --- | --- |
| **Huber**: $s$ for $\sqrt{s} \le \delta$, else $2\delta\sqrt{s} - \delta^2$ | Quadratic near zero, linear tails; convex |
| **Cauchy**: $\delta^2 \log(1 + s/\delta^2)$ | Heavier suppression of outliers; nonconvex |
| **Geman-McClure**: $\dfrac{s}{1 + s/\delta^2}$ (up to scaling) | Strongly saturating; nonconvex |
| **Tukey (biweight)** | Zero influence beyond a cutoff; nonconvex |

Solved via **Iteratively Reweighted Least Squares (IRLS)**: at each iteration, scale each edge's information matrix by $w_{ij} = \rho'(s_{ij})$ and re-solve the weighted problem.

#### Outlier-Rejection Frameworks

| Method | Mechanism |
| --- | --- |
| **Switchable constraints** | Add a latent switch variable $s_{ij} \in [0,1]$ per loop closure with a prior pulling it toward 1; the optimizer can turn off inconsistent edges |
| **Dynamic Covariance Scaling (DCS)** | Closed-form scaling of the edge covariance as a function of residual; removes the extra variables of switchable constraints |
| **Max-Mixtures** | Model each edge as a mixture with a null hypothesis (wide covariance) and take the maximum-likelihood component |
| **Graduated Non-Convexity (GNC)** | Start from a convex surrogate of a nonconvex robust cost and gradually increase nonconvexity |
| **Pairwise Consistent Measurement set maximization (PCM)** | Find the largest set of loop closures that are mutually consistent under pairwise checks |
| **RANSAC-style verification** | Reject candidates in the front end using geometric consistency |

All of these reduce false-positive impact but do not eliminate it; strong perceptual aliasing may still require conservative loop closure acceptance criteria [Inference].

---

### Nonconvexity and Certifiable Methods

The rotation component makes the PGO cost **nonconvex**. Consequences and remedies:

- **Local minima:** Gauss-Newton or LM from a poor initial guess may converge to an incorrect local minimum.
- **Initialization strategies:**
  - Chained odometry (simple; drifts, yet adequate for many AMR problems).
  - **Rotation averaging** (solve for rotations first, then translations by a linear problem), followed by nonlinear refinement. The chordal relaxation is a common variant for $SE(3)$.
- **Certifiably optimal solvers:** **SE-Sync** relaxes PGO to a semidefinite program (Riemannian staircase over a rank-restricted relaxation) and can *certify* global optimality of the solution when the relaxation is tight, which empirically holds when measurement noise is below a threshold. The guarantees apply to the standard noise model used in its formulation, not to arbitrary outlier-laden data.

---

### Uncertainty Recovery

The posterior over the linearized variables is approximately Gaussian with information matrix $H$ and covariance $\Sigma = H^{-1}$.

- The **marginal covariance** of a variable is a diagonal block of $H^{-1}$.
- Inverting $H$ fully is $O(n^3)$ in the dense worst case and destroys sparsity; instead, needed blocks are recovered from the sparse Cholesky factor using the **Takahashi recurrence** (sparse-inverse subset), which GTSAM exposes through its `Marginals` class.
- Covariances are conditioned on the **gauge choice**: they express uncertainty relative to the anchored pose.
- They reflect only the **linearized Gaussian approximation** and assume the noise model is correct; overly confident edge information matrices yield overly confident marginals.

---

### Example

A 2D pose graph built with GTSAM's factor graph API, including a robust loop closure, marginal covariance extraction, and comparison against odometry-only initialization. GTSAM's Python API names can vary across versions; verify against the installed release [Unverified].

```python
import numpy as np
import gtsam
from gtsam.symbol_shorthand import X

# ---------- Build the factor graph ----------
graph = gtsam.NonlinearFactorGraph()

# Noise models are given as standard deviations (x, y, theta)
prior_noise = gtsam.noiseModel.Diagonal.Sigmas(np.array([1e-4, 1e-4, 1e-4]))
odom_noise  = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.10, 0.10, 0.05]))
loop_noise  = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.15, 0.15, 0.08]))

# Robust wrapper: Huber M-estimator around the loop closure noise model
robust_loop_noise = gtsam.noiseModel.Robust.Create(
    gtsam.noiseModel.mEstimator.Huber.Create(1.345), loop_noise)

# Prior factor fixes the gauge freedom
graph.add(gtsam.PriorFactorPose2(X(0), gtsam.Pose2(0.0, 0.0, 0.0), prior_noise))

# Odometry chain around a 1 m square: each step moves 1 m forward, then turns +90 deg
step = gtsam.Pose2(1.0, 0.0, np.pi / 2)
n_poses = 8                                   # two laps
for i in range(n_poses - 1):
    graph.add(gtsam.BetweenFactorPose2(X(i), X(i + 1), step, odom_noise))

# Loop closures: pose 4 revisits pose 0, pose 7 revisits pose 3
graph.add(gtsam.BetweenFactorPose2(X(4), X(0), step, robust_loop_noise))
graph.add(gtsam.BetweenFactorPose2(X(7), X(3), step, robust_loop_noise))

# ---------- Drifted initial estimate from chained (noisy) odometry ----------
rng = np.random.default_rng(3)
initial = gtsam.Values()
pose = gtsam.Pose2(0.0, 0.0, 0.0)
initial.insert(X(0), pose)
for i in range(1, n_poses):
    noisy_step = gtsam.Pose2(1.0 + rng.normal(0, 0.05),
                             rng.normal(0, 0.05),
                             np.pi / 2 + rng.normal(0, 0.04))
    pose = pose.compose(noisy_step)
    initial.insert(X(i), pose)

# ---------- Optimize (Levenberg-Marquardt) ----------
params = gtsam.LevenbergMarquardtParams()
params.setVerbosityLM("SUMMARY")
optimizer = gtsam.LevenbergMarquardtOptimizer(graph, initial, params)
result = optimizer.optimize()

print("Initial error:", graph.error(initial))
print("Final error  :", graph.error(result))

# ---------- Marginal covariances ----------
marginals = gtsam.Marginals(graph, result)
for i in (0, 3, 7):
    cov = marginals.marginalCovariance(X(i))
    sigmas = np.sqrt(np.diag(cov))
    print(f"X({i}) pose = {result.atPose2(X(i))}, sigma(x,y,theta) = {np.round(sigmas, 4)}")
```

**Output**

```text
Initial error: (large value, dominated by loop closure residuals)
Final error  : (small value near the number of effective degrees of freedom)
X(0) pose = (0, 0, 0), sigma(x,y,theta) = [~0.0001 ~0.0001 ~0.0001]
X(3) pose = (0, 1, -1.571), sigma(x,y,theta) = [small values, larger than X(0)]
X(7) pose = (0, 1, -1.571), sigma(x,y,theta) = [small values, comparable to X(3)]
```

The numeric values depend on the random seed, GTSAM version, and noise settings, so they are shown as qualitative expectations: the anchored pose has near-zero uncertainty, uncertainty grows with graph distance from the anchor, and loop closures reduce it relative to an odometry-only chain [Inference].

#### Incremental Variant with iSAM2

```python
import numpy as np
import gtsam
from gtsam.symbol_shorthand import X

isam = gtsam.ISAM2(gtsam.ISAM2Params())

prior_noise = gtsam.noiseModel.Diagonal.Sigmas(np.array([1e-4, 1e-4, 1e-4]))
odom_noise  = gtsam.noiseModel.Diagonal.Sigmas(np.array([0.10, 0.10, 0.05]))
step = gtsam.Pose2(1.0, 0.0, np.pi / 2)

# First pose with prior
graph = gtsam.NonlinearFactorGraph()
values = gtsam.Values()
graph.add(gtsam.PriorFactorPose2(X(0), gtsam.Pose2(0, 0, 0), prior_noise))
values.insert(X(0), gtsam.Pose2(0, 0, 0))
isam.update(graph, values)

estimate = isam.calculateEstimate()
for i in range(1, 8):
    graph = gtsam.NonlinearFactorGraph()
    values = gtsam.Values()
    graph.add(gtsam.BetweenFactorPose2(X(i - 1), X(i), step, odom_noise))
    values.insert(X(i), estimate.atPose2(X(i - 1)).compose(step))  # predicted initial guess
    if i == 4:  # loop closure arrives incrementally
        graph.add(gtsam.BetweenFactorPose2(X(4), X(0), step, odom_noise))
    isam.update(graph, values)
    estimate = isam.calculateEstimate()

print(estimate.atPose2(X(7)))
```

Each `isam.update` call adds only the new factors and variables; iSAM2 re-eliminates just the affected part of the Bayes tree and relinearizes selectively.

---

### Library Landscape

| Library | Language | Modeling abstraction | Notable strengths |
| --- | --- | --- | --- |
| **GTSAM** | C++ with Python bindings | Factor graph, Bayes net, Bayes tree | iSAM2, IMU preintegration, robust noise models, marginals |
| **g2o** | C++ | Hyper-graph of vertices and edges | Extensible vertex/edge types, wide use in visual SLAM |
| **Ceres Solver** | C++ | Residual blocks and parameter blocks | Automatic differentiation, manifold support, trust-region solvers |
| **SE-Sync** | C++ (with MATLAB/Python wrappers) | Pose graph specifically | Certifiably optimal PGO |
| **Sophus / manif** | C++ | Lie group utilities | Right/left Jacobians and Exp/Log maps for building custom factors |
| **Karto / slam_toolbox (SPA)** | C++ (ROS) | Pose graph | Sparse pose adjustment for 2D LiDAR SLAM |
| **Cartographer** | C++ (ROS) | Submap and constraint graph | Ceres-based sparse pose adjustment |

---

### Practical Guidance

**Modeling**

- Prefer **information matrices derived from a calibrated noise model** over arbitrary constants; scan-matching covariances tend to be optimistic and usually need inflation [Inference].
- Keep translation and rotation units consistent when setting sigmas (meters vs. radians); a poorly scaled information matrix biases the solution toward one component.
- Use a **prior factor** with a very small sigma on the anchor pose rather than removing the variable, unless the library's fixed-variable mechanism is preferred.
- Give **loop closures a robust kernel** and stricter front-end verification than odometry edges; keep odometry edges non-robust unless the odometry source is itself unreliable.

**Solving**

- Start with **Levenberg-Marquardt** for batch problems; use **iSAM2** for online operation with frequent updates.
- Verify convergence by checking the **final cost**, the number of iterations, and the **chi-square** of the final residual against the expected degrees of freedom. A final cost far above expectation suggests a bad constraint or a mis-specified noise model.
- Inspect **per-edge residuals** after optimization to locate suspicious loop closures.

**Debugging checklist**

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Solver reports an indefinite or singular system | Gauge freedom not fixed, or a disconnected graph component | Add a prior; verify graph connectivity |
| Map "folds" or is globally warped after a loop closure | False loop closure | Add robust kernel; tighten verification; inspect edge residuals |
| Optimization diverges | Poor initialization or wrong Jacobian or manifold update | Initialize from odometry; verify Jacobians numerically; use LM |
| Optimized graph barely changes after a loop closure | Loop closure information too small relative to odometry, or a bad edge direction convention | Check edge direction ($i \to j$ convention) and information scaling |
| Angles jump by $2\pi$ | Missing angle wrapping in the error or update | Wrap the angular residual and update |
| Very slow optimization | Poor variable ordering, dense loop-closure structure, or a huge graph | Use AMD/COLAMD ordering, iSAM2, keyframing, or sparsification |

---

### Comparison: Full Factor Graph SLAM vs. Pose Graph Optimization

| Aspect | Full factor graph SLAM (poses and landmarks) | Pose graph optimization |
| --- | --- | --- |
| **Variables** | Poses, landmarks, calibration, biases | Poses only |
| **Measurements** | Raw observations (pixels, ranges) | Relative-pose constraints from the front end |
| **Problem size** | Larger (landmarks dominate in visual SLAM) | Smaller |
| **Information retained** | Full raw geometric constraints | Compressed into relative-pose edges; the front end's covariance estimates carry all uncertainty information |
| **Bundle-adjustment relation** | Includes bundle adjustment | Bundle adjustment can be performed locally and then summarized as relative-pose edges |
| **Typical use** | Visual and visual-inertial SLAM, where landmark structure matters | 2D/3D LiDAR SLAM, multi-session map merging, global consistency layer |
| **Risk** | Heavy compute | Information loss and overconfident edges if front-end covariances are poor |

---

### Conclusion

Factor graphs provide a modular representation of SLAM as a product of local probabilistic factors, and MAP inference over Gaussian factors reduces to sparse nonlinear least squares whose structure is dictated by the graph topology. Pose graph optimization specializes this to relative-pose constraints between robot poses, yielding a compact and widely deployed back end for LiDAR and multi-session SLAM. Achieving reliable results requires fixing the gauge freedom, respecting the manifold structure of poses, providing calibrated information matrices, handling outliers with robust cost functions or dedicated rejection schemes, and choosing between batch, incremental (iSAM2), and windowed solvers according to latency and scale requirements.

---

**Related Topics**

- Lie groups, $SE(2)$/$SE(3)$ exponential and logarithm maps, and Jacobians on manifolds
- Sparse Cholesky and QR factorization, variable ordering (AMD, COLAMD), and fill-in
- Bayes net, Bayes tree, and the iSAM2 algorithm
- IMU preintegration factors and visual-inertial factor graphs
- Bundle adjustment and Schur complement reduction
- Robust back ends: switchable constraints, DCS, Max-Mixtures, GNC, PCM
- Rotation averaging and chordal initialization
- Certifiable PGO with SE-Sync and semidefinite relaxations
- Marginalization, fixed-lag smoothing, and graph sparsification
- Covariance recovery and uncertainty-aware loop closure search
- Multi-robot and multi-session pose graph merging
- GTSAM, g2o, and Ceres usage patterns for custom factors
- Front-end covariance estimation for scan matching