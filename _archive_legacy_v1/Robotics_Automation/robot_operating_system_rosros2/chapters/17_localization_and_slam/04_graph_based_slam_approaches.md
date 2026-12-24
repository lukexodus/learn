## Graph Based SLAM Approaches


### Overview

Graph-based SLAM (also called pose-graph SLAM) formulates the Simultaneous Localization and Mapping problem as a graph optimization task rather than a recursive filtering problem (as in EKF-SLAM or particle-filter SLAM). Nodes in the graph represent robot poses (and optionally landmarks) at discrete time steps, while edges represent spatial constraints derived from odometry, scan matching, or loop closures. Solving SLAM reduces to finding the node configuration that best satisfies all edge constraints simultaneously — a nonlinear least-squares optimization problem.

### Key Points

- Separates the SLAM problem into two phases: **front-end** (constructing the graph — data association, scan matching, loop closure detection) and **back-end** (optimizing the graph — computing the maximum-likelihood configuration of poses).
- Scales better than filter-based approaches for large maps because the graph is sparse, and modern solvers exploit this sparsity.
- Naturally supports **loop closure**: revisiting a previously mapped area adds a constraint edge that, once optimized, corrects accumulated drift across the entire trajectory.
- Underlies most modern SLAM systems, including `slam_toolbox`, Cartographer, ORB-SLAM, and RTAB-Map.

### Problem Formulation

Each node $x_i$ represents a robot pose $(x, y, \theta)$ at time $i$. An edge between nodes $i$ and $j$ encodes a relative transformation measurement $z_{ij}$ with an associated information matrix $\Omega_{ij}$ (inverse covariance, representing measurement confidence).

The graph-SLAM objective minimizes total weighted error across all edges:

$$x^* = \arg\min_x \sum_{(i,j) \in \mathcal{E}} e_{ij}(x_i, x_j)^\top \Omega_{ij} \, e_{ij}(x_i, x_j)$$

where $e_{ij}(x_i, x_j)$ is the error function — the difference between the measured relative transform $z_{ij}$ and the relative transform implied by the current pose estimates $x_i$ and $x_j$.

### Front-End Responsibilities

- **Odometry edges**: sequential constraints between consecutive poses, typically from wheel odometry or IMU integration.
- **Scan matching edges**: constraints derived by aligning consecutive laser scans or point clouds (e.g. via ICP or correlative scan matching).
- **Loop closure detection**: identifying when the robot has returned to a previously visited location, despite accumulated drift making this non-obvious from odometry alone. Common techniques include:
  - Place recognition via appearance-based descriptors (e.g. bag-of-words, learned embeddings)
  - Geometric verification via scan-to-scan or scan-to-submap matching within a search radius
  - Branch-and-bound correlative search (used in Cartographer)

Loop closure is the step most vulnerable to **perceptual aliasing** — false positive matches between geometrically similar but distinct locations — which can catastrophically corrupt the graph if not filtered (e.g. via RANSAC-style outlier rejection or robust kernels).

### Back-End Optimization

The back-end solves the nonlinear least-squares problem, typically via:

- **Gauss-Newton** or **Levenberg-Marquardt** iterative linearization
- Sparse linear solvers (Cholesky decomposition, Conjugate Gradient) exploiting the graph's sparsity structure

Popular back-end libraries:

| Library | Notes |
| --- | --- |
| **g2o** | General graph optimization framework; widely used historically (ORB-SLAM2) |
| **Ceres Solver** | Google's nonlinear least-squares library; used by `slam_toolbox` and Cartographer |
| **GTSAM** | Factor-graph formulation, supports incremental optimization (iSAM2) for real-time updates |

[Inference] Choice between these libraries in a given system is often driven by ecosystem integration and incremental-update requirements rather than raw solver performance, since all three are mature and broadly comparable on standard benchmarks.

### Graph Structure Illustration

```mermaid
graph LR
    X0((x0)) -->|odom| X1((x1))
    X1 -->|odom| X2((x2))
    X2 -->|odom| X3((x3))
    X3 -->|odom| X4((x4))
    X4 -->|odom| X5((x5))
    X0 -.->|loop closure constraint| X5
```

The dashed edge represents a loop closure constraint discovered when the robot revisits the vicinity of $x_0$ at time step 5. Optimizing the graph with this added edge redistributes accumulated odometric error across the entire chain of poses, rather than leaving it concentrated at the end of the trajectory.

### Incremental vs. Batch Optimization

- **Batch optimization**: the entire graph is re-optimized from scratch whenever a new constraint is added. Simple but computationally expensive as the graph grows.
- **Incremental optimization** (e.g. iSAM, iSAM2 in GTSAM): maintains a factorized representation (Bayes tree) that is incrementally updated, avoiding full re-optimization on every new node. Essential for real-time operation on large-scale maps.

Many practical systems use a hybrid: incremental updates during normal operation, with periodic or loop-closure-triggered full re-optimization (global bundle adjustment in visual SLAM terms).

### Landmark-Based vs. Pose-Only Graphs

- **Pose-only graphs**: nodes are exclusively robot poses; landmark information is implicitly encoded through scan-matching constraints between poses (used by `slam_toolbox`, Cartographer).
- **Pose-landmark graphs**: nodes include both robot poses and explicit landmark positions, with edges representing observations. Common in visual SLAM and sparse feature-based SLAM (e.g. ORB-SLAM's map points).

### Robust Back-End Techniques

To mitigate the effect of erroneous loop closures corrupting the entire graph:

- **Robust kernels / M-estimators** (Huber, Cauchy loss) down-weight the influence of outlier edges during optimization.
- **Switchable constraints**: augment each loop closure edge with a switch variable that the optimizer can effectively "turn off" if the edge is inconsistent with the rest of the graph.
- **Realizing, Reversing, Recovering (RRR)**: a family of techniques that cluster loop closure hypotheses and validate them for mutual consistency before acceptance.

### Comparison to Filter-Based SLAM

| Aspect | Graph-Based SLAM | Filter-Based SLAM (EKF/PF) |
| --- | --- | --- |
| Represents | Full trajectory + constraints | Current state estimate only |
| Loop closure correction | Retroactively corrects entire trajectory | Cannot revisit/correct past poses easily |
| Computational pattern | Batch/incremental sparse optimization | Sequential recursive update |
| Scalability | Better for large maps (sparse structure) | Degrades with landmark count (EKF) or particle count (PF) |
| Typical implementations | `slam_toolbox`, Cartographer, ORB-SLAM | EKF-SLAM, FastSLAM |

### Practical Example: Minimal 1D Pose-Graph Optimization

A simplified illustration of the least-squares principle using three 1D poses and a loop closure:

```python
import numpy as np
from scipy.optimize import least_squares

# Odometry: x0->x1 = 1.0, x1->x2 = 1.0 (measured)
# Loop closure: x2->x0 = -2.1 (measured, implying slight drift)

def residuals(x):
    x0, x1, x2 = x
    r_odom1 = (x1 - x0) - 1.0
    r_odom2 = (x2 - x1) - 1.0
    r_loop  = (x0 - x2) - (-2.1)
    return [r_odom1, r_odom2, r_loop]

x_init = np.array([0.0, 1.0, 2.0])
result = least_squares(residuals, x_init)
print(result.x)  # optimized poses distributing the 0.1 drift across all edges
```

This demonstrates the core mechanism: the loop closure residual forces redistribution of the discrepancy across the whole chain rather than leaving it isolated at one edge.

### Common Issues

- **Scale drift in monocular visual SLAM**: pose-graph optimization alone does not resolve scale ambiguity without additional constraints (e.g. IMU fusion, known baseline).
- **Catastrophic loop closure failure**: a single false-positive loop closure with high confidence weight can severely distort the entire map; robust kernels and consistency checks are essential in real-world deployments.
- **Memory growth**: pose-only graphs over long-duration operation can grow unbounded; techniques like keyframe selection, graph pruning, or submapping mitigate this.

**Related Topics**

- `slam_toolbox` Usage and its Ceres-based back-end
- Google Cartographer architecture and branch-and-bound loop closure
- Factor graphs and GTSAM / iSAM2 incremental smoothing
- Visual SLAM (ORB-SLAM, VINS-Fusion) and bundle adjustment
- Robust estimation techniques (M-estimators, switchable constraints) in SLAM back-ends