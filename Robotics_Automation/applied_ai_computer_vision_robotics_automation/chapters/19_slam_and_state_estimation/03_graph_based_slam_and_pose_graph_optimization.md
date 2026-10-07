## Graph Based SLAM and Pose Graph Optimization


### Overview

Graph-based SLAM reformulates simultaneous localization and mapping as a nonlinear least-squares optimization over a graph, rather than a recursive filter (EKF-SLAM, FastSLAM). Nodes represent robot poses (and optionally landmarks), and edges represent relative measurements between them (odometry, loop closures, landmark observations) with associated uncertainty. Solving the graph means finding the node configuration that best satisfies all edge constraints simultaneously — the dominant paradigm in modern SLAM back-ends (e.g., g2o, GTSAM, Ceres-based systems), largely displacing filtering approaches for offline and many online large-scale SLAM systems due to superior consistency and scalability.

### Pose Graph Formulation

A pose graph consists of:

- **Nodes** $x_i$: robot poses at discrete times (or landmark positions, in landmark-augmented graphs).
- **Edges** $(i,j)$: relative pose constraints $z_{ij}$ derived from odometry (between consecutive poses) or loop closures (between non-consecutive poses recognized as revisiting the same place), each with an information matrix $\Omega_{ij}$ (inverse covariance) encoding constraint confidence.

**Objective**: minimize the sum of squared, information-weighted constraint errors:

$$x^* = \arg\min_{x} \sum_{(i,j) \in E} e_{ij}(x_i, x_j)^T \Omega_{ij} \, e_{ij}(x_i, x_j)$$

where $e_{ij}(x_i, x_j) = z_{ij} \ominus (x_j \ominus x_i)$ is the error between the measured relative transform and the relative transform implied by the current node estimates ($\ominus$ denotes the appropriate pose-space difference operator, e.g., $SE(2)$/$SE(3)$ composition inverse).

This is a nonlinear least-squares problem due to the rotational components of pose composition, solved iteratively via Gauss-Newton or Levenberg-Marquardt.

### Solving the Graph: Gauss-Newton / Levenberg-Marquardt

At each iteration, the error function is linearized around the current estimate:

$$e_{ij}(x + \Delta x) \approx e_{ij}(x) + J_{ij} \Delta x$$

giving a linear system:

$$H \Delta x = -b, \quad H = \sum_{ij} J_{ij}^T \Omega_{ij} J_{ij}, \quad b = \sum_{ij} J_{ij}^T \Omega_{ij} e_{ij}$$

$H$ (the information/Hessian matrix) is sparse — each pose typically connects to only a few others (previous pose, nearby loop closures) — which is the key structural property exploited by efficient solvers. The update $\Delta x$ is computed by solving this sparse linear system (via sparse Cholesky factorization or conjugate gradient), applied to all nodes, and the process repeats until convergence. Levenberg-Marquardt adds a damping term to $H$ for improved robustness against poor initialization compared to plain Gauss-Newton.

**Sparse solvers**: g2o and GTSAM exploit the graph's sparsity pattern with variable reordering (e.g., COLAMD) to minimize fill-in during Cholesky factorization, making optimization of graphs with tens of thousands of nodes tractable in real time or near-real time.

### Front-End vs. Back-End Architecture

Graph-based SLAM systems are typically split into two components:

- **Front-end**: processes raw sensor data to produce graph edges — odometry integration (wheel/visual/LiDAR odometry) for sequential edges, and **loop closure detection** (place recognition via appearance-based methods like bag-of-visual-words, or geometric scan matching like ICP) for non-sequential edges. The front-end also performs **data association**, deciding which past pose/landmark a new observation corresponds to.
- **Back-end**: takes the assembled graph (nodes + edges + information matrices) and solves the least-squares optimization to produce globally consistent pose estimates.

This separation is a major structural advantage over filtering approaches: the back-end optimization is largely decoupled from front-end sensor-specific processing, allowing the same optimization machinery to serve visual SLAM, LiDAR SLAM, and multi-sensor fusion systems interchangeably.

### Loop Closure and Its Effect on the Graph

When the front-end detects that the robot has returned to a previously visited location, it adds a loop-closure edge connecting the current pose to the earlier matching pose. Because the graph solves all constraints jointly, this single new edge triggers correction propagating backward through the entire trajectory — redistributing accumulated odometric drift across all poses in the loop, rather than only correcting the most recent pose as a naive filter might. This global consistency is a principal reason graph-based SLAM is preferred over EKF-SLAM for large-scale, loop-rich environments.

**False loop closures** are a serious failure mode: an incorrect data association inserts a wrong constraint that can severely distort the entire graph. Robust back-ends address this via:

- **Robust kernels** (Huber, Cauchy loss) that down-weight the influence of outlier edges with unusually large residuals, reducing (but not eliminating) sensitivity to individual bad loop closures.
- **Switchable constraints / dynamic covariance scaling**: augment each loop-closure edge with an additional optimizable "switch" variable that can effectively disable the edge if it's inconsistent with the rest of the graph.
- **RANSAC-based front-end verification**: geometric consistency checking before an edge is even added to the graph, rejecting implausible matches upstream.

### Incremental and Real-Time Variants

- **iSAM / iSAM2**: incremental smoothing and mapping, which updates the sparse factorization incrementally as new nodes/edges arrive rather than re-solving the full graph from scratch each time, using a Bayes-tree data structure to localize which parts of the solution need re-linearization — enabling real-time graph-based SLAM.
- **Sliding window / local bundle adjustment**: for very long trajectories, older parts of the graph are marginalized out (summarized into a prior on the remaining "sliding window" of recent poses) to bound computational cost, common in visual-inertial odometry/SLAM systems.

### Landmark-Augmented Graphs (Factor Graphs)

Beyond pure pose graphs, **factor graphs** generalize the representation to include landmark nodes and arbitrary factor types (odometry factors, landmark-observation factors, prior factors, IMU pre-integration factors), providing a unifying framework (used in GTSAM) that subsumes both pose-graph SLAM and landmark-based SLAM under one optimization formulation, and naturally extends to multi-sensor fusion (visual-inertial, LiDAR-inertial systems).

### Comparative Table

| Aspect | EKF-SLAM (filtering) | Graph-Based SLAM (smoothing) |
| --- | --- | --- |
| Estimation approach | Recursive, marginalizes past states | Batch/incremental, retains full trajectory (or windowed) |
| Consistency | Can become inconsistent from repeated linearization | Better consistency via joint re-linearization each iteration |
| Loop closure handling | Propagates via covariance, single-pass | Globally redistributes error via joint optimization |
| Scalability | $O(n^2)$, poor for large maps | Sparse, scales to large graphs with efficient solvers |
| Outlier/false-loop robustness | Limited, hard to undo bad updates | Robust kernels, switchable constraints available |
| Real-time capability | Naturally sequential/real-time | Requires incremental solvers (iSAM2) for real-time use |

### Illustration: Pose Graph with Loop Closure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.node { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.edge { stroke: #2c5282; stroke-width: 2; fill: none; }
.loop { stroke: #c53030; stroke-width: 2; stroke-dasharray: 6,4; fill: none; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
\</style\>
<text x="250" y="20" class="title">Pose Graph with Loop Closure (svg_diagram)</text>
<circle cx="80" cy="150" r="22" class="node" />
<text x="70" y="155" class="txt">x0</text>
<circle cx="220" cy="90" r="22" class="node" />
<text x="210" y="95" class="txt">x1</text>
<circle cx="380" cy="70" r="22" class="node" />
<text x="370" y="75" class="txt">x2</text>
<circle cx="540" cy="90" r="22" class="node" />
<text x="530" y="95" class="txt">x3</text>
<circle cx="680" cy="150" r="22" class="node" />
<text x="665" y="155" class="txt">x4</text>
<circle cx="720" cy="260" r="22" class="node" />
<text x="705" y="265" class="txt">x5</text>
<circle cx="580" cy="280" r="22" class="node" />
<text x="565" y="285" class="txt">x6</text>
<circle cx="400" cy="260" r="22" class="node" />
<text x="385" y="265" class="txt">x7</text>
<circle cx="220" cy="220" r="22" class="node" />
<text x="205" y="225" class="txt">x8</text>
<path d="M100 140 L200 100" class="edge" />
<path d="M240 82 L360 72" class="edge" />
<path d="M400 75 L520 90" class="edge" />
<path d="M560 95 L662 145" class="edge" />
<path d="M690 170 L710 240" class="edge" />
<path d="M700 270 L600 280" class="edge" />
<path d="M560 280 L420 262" class="edge" />
<path d="M380 255 L235 222" class="edge" />
<path d="M200 210 L95 165" class="edge" />
<path d="M95 155 Q400 -20 705 245" class="loop" />
<text x="330" y="30" class="txt" fill="#c53030">loop closure edge (x0 - x5 revisit)</text>

<text x="60" y="310" class="txt">Solid = odometry edges. Dashed red = loop-closure constraint distributing correction across the cycle.</text>

</svg>

### Mermaid Diagram: Graph-Based SLAM Pipeline

```mermaid
flowchart TD
    A[Sensor Data Stream] --> B[Front-End: Odometry Estimation]
    B --> C[Add Sequential Pose Node + Edge]
    A --> D[Front-End: Place Recognition]
    D --> E{Loop closure candidate found?}
    E -->|Yes| F[Geometric Verification - RANSAC/ICP]
    F -->|Verified| G[Add Loop-Closure Edge with Information Matrix]
    F -->|Rejected| H[Discard candidate]
    E -->|No| H
    C --> I[Pose Graph]
    G --> I
    I --> J[Back-End: Sparse Nonlinear Least-Squares]
    J --> K{Incremental update or full batch?}
    K -->|Incremental| L[iSAM2 - Bayes tree update]
    K -->|Batch| M[Full Gauss-Newton/Levenberg-Marquardt solve]
    L --> N[Globally Consistent Trajectory + Map]
    M --> N
```

### Practical Example: Loop Closure Correction in a Corridor-Loop Environment

**Scenario**: Robot traverses a rectangular corridor loop of ~50 poses, accumulating odometric drift, then returns near its starting position.

1. **Sequential edges**: as the robot moves, the front-end adds an odometry edge between each consecutive pose pair, with information matrix derived from the odometry sensor's noise characteristics.
2. **Drift accumulation**: by the time the robot returns near the start, accumulated odometric error means the estimated pose $x_{49}$ may be meters away from where it should coincide with $x_0$.
3. **Loop detection**: the front-end's place-recognition module flags visual/geometric similarity between the current view and an early pose, proposing a loop-closure candidate.
4. **Verification**: geometric consistency check (e.g., ICP scan alignment) confirms the match and computes the relative transform, which becomes a new edge $(x_{49}, x_0)$ with its own information matrix.
5. **Global optimization**: the back-end re-solves the full graph; because $H$ is sparse but globally connected through this new edge, the correction is distributed smoothly across all 50 poses proportional to their accumulated uncertainty — nearby poses to the loop closure see larger corrections, and the entire loop "snaps" into a geometrically consistent rectangle.

This global redistribution, rather than a single retroactive patch, is what distinguishes graph-based correction from the sequential belief update of a filter.

### Common Pitfalls

- **Poor initialization for Gauss-Newton**: nonlinear least-squares over $SE(2)/SE(3)$ poses can converge to poor local minima from a bad initial guess (e.g., odometry-only initialization with large heading drift); Levenberg-Marquardt damping and good odometry-based initialization mitigate but don't eliminate this risk. [Inference — convergence basin size depends on trajectory geometry and drift magnitude]
- **Perceptual aliasing causing false loop closures**: visually or geometrically similar but distinct locations can be misidentified as revisits, injecting severely wrong constraints; robust kernels and switchable constraints reduce but do not fully guarantee immunity against this.
- **Information matrix miscalibration**: overconfident (too-small covariance) edges dominate the optimization disproportionately, while underconfident edges contribute too little — accurate uncertainty estimation from the front-end sensor models is important for a well-conditioned graph.
- **Unbounded graph growth**: without marginalization or keyframe selection strategies, long-duration operation can grow the graph unmanageably large; sliding-window marginalization or keyframe-based graph pruning is standard for long-term operation.

### Related Topics

- Probabilistic robotics fundamentals and the Bayes filter foundation
- Kalman filter and particle filter SLAM (filtering-based alternatives)
- Loop closure detection and place recognition (bag-of-visual-words, learned descriptors)
- Visual-inertial odometry and factor-graph sensor fusion
- Bundle adjustment in structure-from-motion and visual SLAM
- Long-term SLAM and map maintenance strategies