## Factor Graph and Optimization-Based Estimation


### Overview

Factor graph and optimization-based estimation reformulates robotic state estimation as a **batch optimization problem**: rather than recursively maintaining and propagating a single current belief forward in time (as filtering approaches like the Kalman filter or particle filter do), the entire trajectory and/or map is represented as a graph of variables and constraints, and the most probable overall solution is found by jointly optimizing over all variables simultaneously. This approach — often called **graph-based SLAM** or **smoothing** in the SLAM literature — has become the dominant paradigm for offline and increasingly real-time simultaneous localization and mapping (SLAM), largely displacing pure EKF-SLAM in modern robotic systems for applications where full-trajectory accuracy and efficient large-scale optimization matter.

### Factor Graphs as a Representation

A **factor graph** is a bipartite graph consisting of two types of nodes:

- **Variable nodes**: unknown quantities to be estimated (e.g., robot poses at each time step $x_1, x_2, \ldots, x_T$, and landmark positions $l_1, l_2, \ldots$).
- **Factor nodes**: probabilistic constraints between variables, each representing a measurement or prior belief (e.g., an odometry measurement between consecutive poses, a landmark observation, a loop-closure constraint, or a prior on the initial pose).

The joint posterior probability over all variables factors as a product over all factors:

$$p(X \mid Z) \propto \prod_{i} f_i(X_i)$$

where $X$ is the full set of variables, $Z$ the full set of measurements, and each factor $f_i$ depends only on a small subset $X_i$ of variables (e.g., a two-pose odometry factor depends only on the two connected poses).

```mermaid
flowchart LR
    P0((x0)) ---|odometry factor| P1((x1))
    P1 ---|odometry factor| P2((x2))
    P2 ---|odometry factor| P3((x3))
    P3 ---|odometry factor| P4((x4))
    P4 ---|loop closure factor| P1
    P1 ---|landmark observation| L1((l1))
    P3 ---|landmark observation| L1
    P2 ---|landmark observation| L2((l2))
    P4 ---|landmark observation| L2
    Prior[prior factor] --- P0
```

**Key Points**

- Each factor typically corresponds to a Gaussian error term derived from a sensor measurement model, so maximizing the joint probability is equivalent to minimizing a sum of squared, appropriately weighted (by measurement covariance) residual errors — casting the estimation problem as a **nonlinear least-squares optimization**.
- The sparsity of the graph (each factor connects only a small subset of variables, not all variables) is what makes large-scale factor graph optimization computationally tractable — modern sparse linear algebra techniques exploit this structure heavily, which is a key reason graph-based methods scale well to large SLAM problems with thousands to millions of variables.

### From Bayes' Rule to Nonlinear Least Squares

Given a set of Gaussian-noise measurement factors, the MAP (maximum a posteriori) estimate over the full variable set $X$ is:

$$\hat{X} = \arg\max_X \prod_i p(z_i \mid X_i) = \arg\min_X \sum_i \left\| h_i(X_i) - z_i \right\|^2_{\Sigma_i}$$

where $h_i(\cdot)$ is the measurement function for factor $i$, $z_i$ the actual measurement, and $\|\cdot\|^2_{\Sigma_i}$ the Mahalanobis-norm-squared weighted by the measurement's covariance $\Sigma_i$.

**Key Points**

- This is precisely a **weighted nonlinear least-squares problem** — the same class of problem solved by iterative methods such as Gauss-Newton or Levenberg-Marquardt, which is why factor graph SLAM implementations are built on general-purpose nonlinear least-squares optimization backends rather than requiring specialized SLAM-specific solvers.
- This formulation directly generalizes the Bayesian MAP estimation concept: rather than estimating a single static quantity, the "state" being estimated is now the *entire trajectory and map jointly*, and "measurements" are the full set of odometry and observation constraints collected over the whole run — a **smoothing** formulation, in contrast to a **filtering** formulation that estimates only the current state.

### Gauss-Newton and Levenberg-Marquardt Optimization

**Key Points**

- **Gauss-Newton** iteratively linearizes the nonlinear residuals $h_i(X_i) - z_i$ around the current estimate (via Jacobians, conceptually similar to the EKF's linearization but applied across the *entire* batch of variables and factors at once rather than recursively one step at a time), solves the resulting linear least-squares problem for an update step, and repeats until convergence.
- **Levenberg-Marquardt** augments Gauss-Newton with a damping term that interpolates between Gauss-Newton (fast convergence near the solution) and gradient descent (more robust, slower convergence far from the solution), improving robustness to poor initial estimates or highly nonlinear regions — a standard refinement used in most production factor graph optimization libraries.
- Because the underlying problem is nonlinear, a good initial estimate (often provided by odometry integration or a prior filtering-based estimate) is important for convergence to the correct (global, rather than a spurious local) optimum — poor initialization is a practical failure mode in graph-based SLAM, particularly in the presence of incorrect loop-closure constraints (a challenge distinct from, but related to, the general nonlinear-optimization initialization-sensitivity issue).

### Sparsity and Efficient Solving

**Key Points**

- The linear system solved at each Gauss-Newton/Levenberg-Marquardt iteration has a large but **sparse** structure (the information/Hessian matrix reflects the factor graph's connectivity, where most variable pairs are not directly connected by any factor) — exploiting this sparsity via sparse Cholesky factorization or QR decomposition is what allows graph-based SLAM to scale to large problems that would be intractable with dense linear algebra.
- **Variable ordering** (the order in which variables are eliminated during sparse factorization) significantly affects computational efficiency; heuristics such as approximate minimum degree (AMD) ordering are commonly used to reduce "fill-in" (new nonzero entries introduced during factorization) and keep the solve efficient. [Inference: specific ordering heuristic choice and impact is implementation- and problem-structure-dependent.]
- **Incremental/online solving**: Rather than re-solving the entire optimization from scratch as new measurements arrive, incremental algorithms (such as those underlying the iSAM/iSAM2 family of solvers) update only the parts of the solution affected by new information, enabling near-real-time graph-based SLAM despite its batch-optimization formulation. [Unverified: specific solver names, current maintenance status, and algorithmic details should be verified against current documentation/publications before being cited as current best practice, since SLAM optimization libraries and their capabilities evolve over time.]

### Loop Closure

**Key Points**

- A **loop closure** is a factor connecting two non-consecutive poses recognized (typically via place recognition on sensor data — e.g., matching current LiDAR/camera observations against previously visited locations) as corresponding to the same or a geometrically related physical location, despite having accumulated significant odometric drift between them in the estimated trajectory.
- Incorporating a correct loop closure factor allows the optimizer to distribute and correct accumulated drift across the entire affected portion of the trajectory (not just at the loop-closure point itself), which is the primary mechanism by which graph-based SLAM achieves globally consistent maps despite noisy, drifting odometry.
- **Incorrect (false-positive) loop closures** are a well-known and serious failure mode: a spurious loop-closure factor connecting unrelated locations can severely distort the optimized trajectory, since the optimizer has no inherent way to distinguish a genuinely correct constraint from an erroneous one without additional robustness measures — this motivates **robust cost functions** (e.g., Huber or Cauchy loss applied to residuals instead of plain squared error) and outlier-rejection schemes (e.g., switchable constraints, dynamic covariance scaling) specifically designed to down-weight or reject inconsistent loop-closure factors during optimization. [Inference: specific robustification technique choice varies across implementations and is an active area of SLAM research.]

```mermaid
flowchart TD
    A[Raw Odometry / Sensor Measurements] --> B[Build Factor Graph - poses, landmarks, constraints]
    C[Loop Closure Detection - place recognition] --> D[Add Loop Closure Factor]
    D --> B
    B --> E[Nonlinear Least-Squares Optimization - Gauss-Newton / Levenberg-Marquardt]
    E --> F{Converged?}
    F -->|No| E
    F -->|Yes| G[Globally Consistent Trajectory and Map Estimate]
```

### Factor Graph SLAM vs. Filtering (EKF-SLAM)

**Key Points**

- **EKF-SLAM** maintains a single joint Gaussian belief over the current robot pose and all mapped landmarks, updated recursively — its computational cost per step grows with the square (or worse, depending on implementation) of the number of landmarks due to the dense joint covariance matrix, and it discards past poses (no longer explicitly represented once marginalized out), which limits its ability to later correct the full historical trajectory upon a loop closure.
- **Graph-based/factor-graph SLAM** retains the full history of poses (or a suitably reduced/marginalized subset) as variables, allowing loop closures to retroactively correct the *entire* affected trajectory — a capability that recursive filtering approaches handle less naturally as history variables are eliminated. This is a widely cited reason for graph-based methods' displacement of EKF-SLAM in most modern large-scale SLAM systems. [Inference: reflects general research/practice consensus rather than a claim that EKF-SLAM has been universally abandoned — it remains used in specific smaller-scale or resource-constrained contexts.]
- Sparsity exploitation gives graph-based SLAM a significant computational scaling advantage over the dense-covariance EKF-SLAM formulation for large maps, which is a primary driver of graph-based methods' adoption for large-scale mapping applications.

### Practical Example: Simple Pose-Graph Residual (Conceptual)

```python
import numpy as np

def odometry_residual(pose_i, pose_j, measured_delta):
    """
    pose_i, pose_j: [x, y, theta] estimated poses (consecutive graph nodes)
    measured_delta: [dx, dy, dtheta] odometry measurement between them
    returns: residual vector (zero when poses are perfectly consistent
             with the odometry measurement)
    """
    dx = pose_j[0] - pose_i[0]
    dy = pose_j[1] - pose_i[1]
    dtheta = pose_j[2] - pose_i[2]

    # Rotate the relative translation into pose_i's local frame
    c, s = np.cos(pose_i[2]), np.sin(pose_i[2])
    local_dx = c * dx + s * dy
    local_dy = -s * dx + c * dy

    residual = np.array([
        local_dx - measured_delta[0],
        local_dy - measured_delta[1],
        dtheta - measured_delta[2]
    ])
    return residual
```

**Key Points**

- This residual is exactly zero when the estimated poses $pose_i$, $pose_j$ are perfectly consistent with the measured odometry $measured\_delta$; the optimizer's job is to adjust all pose variables in the graph to jointly minimize the sum of squared (covariance-weighted) residuals like this one across every factor in the graph.
- The angular residual (`dtheta - measured_delta[2]`) requires angle-wrapping normalization in a production implementation, exactly analogous to the bearing-residual wrapping concern in EKF-based range-bearing localization — an easily overlooked but important practical detail.

### Related Topics

- Bayesian Estimation Fundamentals and Maximum A Posteriori Estimation
- EKF-Based Simultaneous Localization and Mapping (EKF-SLAM)
- Nonlinear Least Squares: Gauss-Newton and Levenberg-Marquardt Methods
- Loop Closure Detection and Place Recognition
- Sparse Linear Algebra and Variable Elimination Ordering
- Robust Cost Functions for Outlier-Resistant Optimization
- Incremental Smoothing and Mapping (iSAM-Family Solvers)