## Trajectory Optimization Methods

### Overview

Trajectory optimization formulates motion planning as a mathematical optimization problem: find a state-and-control trajectory that minimizes a cost functional while satisfying dynamics, boundary, and inequality constraints (collision avoidance, actuator limits, kinematic feasibility). Unlike sampling-based planners (RRT, PRM), trajectory optimization directly produces smooth, dynamically consistent, and often locally optimal paths, making it central to robotic arms, autonomous vehicles, legged robots, and aerial vehicles.

### Problem Formulation

A general continuous-time trajectory optimization problem is stated as:

$$\min_{x(t), u(t)} \int_{t_0}^{t_f} L(x(t), u(t)) \, dt + \Phi(x(t_f))$$

subject to:

$$\dot{x}(t) = f(x(t), u(t))$$



$$g(x(t), u(t)) \leq 0, \quad h(x(t), u(t)) = 0$$



$$x(t_0) = x_0, \quad x(t_f) = x_f$$

Where $x(t)$ is the state trajectory, $u(t)$ the control input, $L$ the running cost (e.g., control effort, jerk), $\Phi$ the terminal cost, $f$ the system dynamics, and $g$, $h$ the inequality/equality constraints (obstacle avoidance, joint limits).

### Core Method Categories

#### 1. Direct Transcription (Discretize-then-Optimize)

Converts the continuous problem into a finite-dimensional nonlinear program (NLP) by discretizing time into $N$ knot points.

**Direct Collocation**

State and control are parameterized at discrete nodes, and dynamics constraints are enforced via polynomial interpolation (commonly Hermite-Simpson). The defect constraint at each segment is:

$$x_{k+1} - x_k - \frac{h}{6}(f_k + 4f_{c} + f_{k+1}) = 0$$

where $f_c$ is the dynamics evaluated at the collocation midpoint. This yields a large sparse NLP solved with interior-point or SQP solvers (IPOPT, SNOPT).

**Direct Shooting / Multiple Shooting**

Single shooting integrates the dynamics forward from an initial control sequence, then optimizes controls via gradient-based updates — simple but numerically unstable over long horizons due to compounding sensitivity. Multiple shooting breaks the horizon into segments, each integrated independently with continuity constraints stitching segments together, which improves conditioning and convergence.

#### 2. Indirect Methods (Optimize-then-Discretize)

Apply Pontryagin's Minimum Principle (PMP) to derive necessary conditions for optimality analytically, then solve the resulting two-point boundary value problem (TPBVP).

The Hamiltonian is defined as:

$$H(x, u, \lambda) = L(x, u) + \lambda^T f(x, u)$$

Optimality requires:

$$\dot{\lambda} = -\frac{\partial H}{\partial x}, \quad u^*(t) = \arg\min_u H(x, u, \lambda)$$

Indirect methods yield highly accurate solutions but are sensitive to initial guesses for the costate $\lambda(t)$ and are difficult to extend to complex inequality constraints (e.g., non-convex obstacles), limiting their use in modern robotics compared to direct methods.

#### 3. Differential Dynamic Programming (DDP) and iLQR

DDP is a shooting-based method that exploits the sequential (Markovian) structure of the dynamics to compute a locally optimal control policy via backward Riccati-like recursion, then a forward rollout.

**iLQR (Iterative LQR)** is a Gauss-Newton approximation of DDP that ignores second-order dynamics terms, trading some convergence speed for much lower per-iteration cost. Backward pass:

$$Q_x = \ell_x + f_x^T V_x', \quad Q_u = \ell_u + f_u^T V_x'$$



$$Q_{xx} = \ell_{xx} + f_x^T V_{xx}' f_x, \quad Q_{uu} = \ell_{uu} + f_u^T V_{xx}' f_u$$

The optimal feedback control update is:

$$\delta u = -Q_{uu}^{-1}(Q_u + Q_{ux}\delta x)$$

iLQR/DDP is widely used in MPC pipelines (legged locomotion, manipulation) because it naturally produces local feedback gains alongside the nominal trajectory, and scales well to moderate-dimensional systems (10-40 states).

#### 4. Convex Optimization-Based Methods

When dynamics and constraints can be convexified (or are inherently convex), trajectory generation reduces to a convex program solvable to global optimality in real time.

- **Minimum-snap/jerk trajectories** (common in quadrotor planning): formulate the trajectory as piecewise polynomials, minimizing the integral of the $n$-th derivative squared, solved as a Quadratic Program (QP) with continuity constraints at waypoints.
- **Sequential Convex Programming (SCP)**: iteratively linearizes nonconvex dynamics/obstacle constraints around the current trajectory and solves a convexified subproblem (used in SCvx, GuSTO). Requires trust-region constraints to bound linearization error each iteration.

#### 5. Sampling-Augmented and Learning-Based Optimization

- **CHOMP (Covariant Hamiltonian Optimization for Motion Planning)**: treats trajectory optimization as covariant gradient descent over a functional combining smoothness and an obstacle-cost potential field, using a precomputed signed distance field (SDF) for collision gradients.
- **STOMP (Stochastic Trajectory Optimization for Motion Planning)**: derivative-free, using noisy trajectory samples to estimate a cost-weighted update, useful when the cost function is non-differentiable (e.g., discontinuous collision checks).
- **Model Predictive Control (MPC)** integrates trajectory optimization in a receding-horizon loop, re-solving at each control cycle (typically iLQR/DDP or QP-based) to reject disturbances and handle model mismatch in real time.

### Constraint Handling

**Collision Avoidance**

- Signed distance fields (SDF) provide differentiable obstacle-cost gradients for gradient-based methods (CHOMP, DDP).
- Big-M / mixed-integer formulations encode discrete obstacle-side selection for polytopic obstacles (used in MIQP-based planners for legged/aerial robots).
- Convex corridor/safe-flight-corridor (SFC) decomposition restricts the trajectory to a sequence of convex free-space regions, converting collision avoidance into linear constraints.

**Dynamic Feasibility**

Enforced either implicitly (shooting methods integrate true dynamics) or explicitly via defect constraints (collocation). Actuator and velocity/acceleration limits are added as box or second-order cone constraints.

### Comparative Table

| Method | Structure Exploited | Global Optimality | Real-Time Suitability | Typical Use |
| --- | --- | --- | --- | --- |
| Direct Collocation | Sparse NLP | Local | Offline / near real-time | High-DOF arms, complex constraints |
| Multiple Shooting | Segment continuity | Local | Moderate | Medium-horizon planning |
| iLQR/DDP | Markovian dynamics | Local | Real-time (MPC) | Legged locomotion, manipulation MPC |
| Convex QP (min-snap) | Convexity | Global (for convex form) | Real-time | Quadrotor trajectory generation |
| SCP | Iterative convexification | Local (per trust region) | Near real-time | Rocket landing, constrained UAVs |
| CHOMP/STOMP | Functional gradient | Local | Offline | Manipulator planning in clutter |

### Illustration: Trajectory Optimization Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; rx: 8; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #2c5282; stroke-width: 2; marker-end: url(#arrowhead); fill: none; }
\</style\>
<text x="300" y="20" class="title">Trajectory Optimization Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="160" height="60" class="box" />
<text x="35" y="75" class="txt">Initial Guess</text>
<text x="35" y="93" class="txt">(straight-line / RRT seed)</text>
<rect x="220" y="50" width="160" height="60" class="box" />
<text x="235" y="75" class="txt">Discretization</text>
<text x="235" y="93" class="txt">(collocation / shooting)</text>
<rect x="420" y="50" width="160" height="60" class="box" />
<text x="435" y="75" class="txt">Cost + Constraints</text>
<text x="435" y="93" class="txt">(dynamics, SDF, limits)</text>
<rect x="620" y="50" width="220" height="60" class="box" />
<text x="635" y="75" class="txt">NLP / QP Solver</text>
<text x="635" y="93" class="txt">(IPOPT, OSQP, DDP backward pass)</text>
<rect x="420" y="180" width="160" height="60" class="box" />
<text x="435" y="205" class="txt">Convergence Check</text>
<text x="435" y="223" class="txt">(cost decrease, feasibility)</text>
<rect x="220" y="180" width="160" height="60" class="box" />
<text x="235" y="205" class="txt">Re-linearize / Update</text>
<text x="235" y="223" class="txt">(SCP trust region, DDP forward pass)</text>
<rect x="20" y="180" width="160" height="60" class="box" />
<text x="35" y="205" class="txt">Optimized Trajectory</text>
<text x="35" y="223" class="txt">(state + control sequence)</text>
<path d="M180 80 H220" class="arrow" />
<path d="M380 80 H420" class="arrow" />
<path d="M580 80 H620" class="arrow" />
<path d="M730 110 V150 H500 V180" class="arrow" />
<path d="M420 210 H380" class="arrow" />
<path d="M220 210 H180" class="arrow" />
<path d="M300 180 V140 H300 V110" class="arrow" />
</svg>

### Mermaid Diagram: Method Selection Decision Flow

```mermaid
flowchart TD
    A[Trajectory Optimization Task] --> B{Real-time control loop?}
    B -->|Yes| C{Dynamics near-linear or feedback needed?}
    C -->|Yes| D[iLQR / DDP in MPC loop]
    C -->|No, convex constraints| E[Convex QP - min-snap/jerk]
    B -->|No, offline planning| F{Constraints highly nonconvex?}
    F -->|Yes| G[Direct Collocation - NLP solver]
    F -->|No, mostly obstacle field| H[CHOMP / STOMP]
    G --> I{Need global-ish guarantees?}
    I -->|Yes| J[Sequential Convex Programming - SCP]
    I -->|No| K[Multiple Shooting]
```

### Practical Example: iLQR for a 2-Link Manipulator

**Setup**: State $x = [\theta_1, \theta_2, \dot\theta_1, \dot\theta_2]$, control $u = [\tau_1, \tau_2]$ (joint torques), cost penalizing distance to goal end-effector pose plus control effort:

$$L(x, u) = (p_{ee}(x) - p_{goal})^T Q (p_{ee}(x) - p_{goal}) + u^T R u$$

**Iteration loop**:

1. Roll out current control sequence $u_{1:N}$ through the manipulator dynamics to get nominal trajectory $x_{1:N}$.
2. Linearize dynamics and quadraticize cost around the nominal trajectory at each timestep.
3. Backward pass computes feedback gains $K_k$ and feedforward terms $k_k$ via the Riccati-like recursion.
4. Forward pass applies $u_k' = u_k + \alpha k_k + K_k(x_k' - x_k)$ with line search on $\alpha$ to ensure cost decrease.
5. Repeat until cost convergence (typically 10-50 iterations for a 2-DOF arm).

This produces both an optimized trajectory and locally valid feedback gains $K_k$, which can be applied directly as a real-time tracking controller — a key advantage over open-loop collocation output.

### Common Pitfalls

- **Poor initialization**: Direct methods (especially shooting) can converge to poor local minima or fail to converge entirely from a bad initial guess; warm-starting with a coarse sampling-based plan (RRT*) is standard practice. [Inference — dependent on solver/problem conditioning]
- **Constraint infeasibility at initialization**: Interior-point solvers can struggle if the initial guess violates hard constraints severely; soft penalty relaxation in early iterations is common.
- **Discretization-induced infeasibility**: Coarse time discretization in collocation can produce trajectories that violate constraints between knot points; mitigated with adaptive mesh refinement.

### Related Topics

- Model Predictive Control (MPC) architectures for real-time trajectory tracking
- Signed distance fields and collision-cost gradient computation
- Sampling-based planners (RRT*, PRM*) as trajectory optimization initializers
- Mixed-integer convex programming for obstacle-avoidance sequencing
- Whole-body trajectory optimization for legged robots (centroidal dynamics)
- Reinforcement learning-based policy optimization as an alternative to explicit trajectory optimization