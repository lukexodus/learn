## Motion Primitives and Trajectory Optimization

### Overview

Motion primitives are short, parameterized building-block motions — pre-computed or on-the-fly generated segments of feasible motion — used to compose complex trajectories or to structure the search space of a motion planner. Trajectory optimization is the complementary process of refining a candidate trajectory (whether built from primitives, produced by a sampling-based planner, or initialized as a straight line) to minimize a cost functional subject to dynamic feasibility and safety constraints. Together, these techniques bridge the gap between purely geometric path planning and dynamically executable, high-quality robot motion.

**Key Points**

- Motion primitives provide a discretization strategy that embeds dynamic feasibility directly into the search space, avoiding the two-stage inefficiency of first planning a geometric path and then separately checking/repairing dynamic feasibility.
- Trajectory optimization reformulates motion generation as a continuous numerical optimization problem, typically producing smoother and lower-cost trajectories than raw sampling-based planning output, at higher computational cost per solve.
- The two topics are closely linked in practice: primitives are often used to generate an initial feasible trajectory, which optimization then refines; and primitive libraries themselves are sometimes constructed via offline trajectory optimization.

### Motion Primitives: Definition and Construction

A motion primitive is typically defined as a short trajectory segment $\{ \mathbf{x}(t), \mathbf{u}(t) \}$ for $t \in [0, T]$, connecting a start state to an end state (or achieving a fixed state change) while satisfying the robot's dynamic constraints by construction. A **motion primitive library** or **motion primitive graph** is a finite (or parametrically indexed) set of such segments, precomputed offline or generated according to a fixed template.

**Construction Approaches**

- **Fixed control-input primitives**: apply a constant or simply-parameterized control input (e.g., constant steering angle and velocity for a car-like robot) for a fixed duration, integrating the robot's dynamics forward to obtain the resulting state trajectory.
- **Boundary-value-problem (BVP) primitives**: solve a two-point boundary value problem connecting specific start/end states (e.g., using polynomial trajectories, as in the quintic polynomial and LSPB techniques from trajectory generation) subject to the robot's dynamic model.
- **Learned/data-driven primitives**: extracted from demonstration data or learned policies, capturing recurring motion patterns (common in legged locomotion gait libraries and manipulation skill libraries).

```mermaid
flowchart TD
    A[Motion Primitive Library] --> B[Fixed control-input segments]
    A --> C[Boundary-value-problem segments]
    A --> D[Learned / demonstration-derived segments]
    B --> E[Search: e.g., Lattice/Hybrid A*]
    C --> E
    D --> E
    E --> F[Concatenated feasible trajectory]
```

### Motion Primitive-Based Search (Lattice Planning, State Lattices)

Rather than sampling randomly (as in RRT) or discretizing on a generic grid (as in A*), lattice planners restrict the search graph to states reachable via a fixed set of dynamically-feasible motion primitives, guaranteeing that any path found through the graph is directly executable.

**State Lattice Construction**

1. Define a discretized set of representative states (e.g., a regular grid over position and heading for a ground vehicle).
2. For each state, precompute a fixed set of motion primitives connecting it to nearby lattice states, respecting the robot's kinematic/dynamic constraints (e.g., minimum turning radius, maximum curvature rate).
3. The resulting graph has edges only where a dynamically feasible primitive exists, so any graph search (A*, weighted A*) over this lattice yields an executable path by construction.

**Key Points**

- Guarantees dynamic feasibility of the resulting path without a separate feasibility-checking or smoothing pass, since infeasible transitions simply do not exist as edges in the graph.
- **Hybrid A*** (introduced in the path planning algorithms topic) is a closely related technique that similarly restricts expansion to kinematically feasible motion primitives, but discretizes the search space more loosely (continuous state, discretized only for graph closure/duplicate detection) rather than using a fully precomputed fixed lattice.
- [Inference] The primary tradeoff versus sampling-based planners like RRT is a more restricted set of achievable motions (limited to the primitive library's coverage) in exchange for guaranteed feasibility and often more consistent, repeatable path quality, though the practical significance of this restriction depends on how densely and representatively the primitive library covers the relevant state space.

### Trajectory Optimization: Problem Formulation

Trajectory optimization formulates motion generation as a continuous optimal control or nonlinear programming problem: find the state and control trajectories $\mathbf{x}(t), \mathbf{u}(t)$ that minimize a cost functional subject to dynamics, boundary conditions, and inequality constraints.

$$\min_{\mathbf{x}(t), \mathbf{u}(t)} \int_0^T L\big(\mathbf{x}(t), \mathbf{u}(t)\big)\, dt$$



$$\text{subject to:} \quad \dot{\mathbf{x}}(t) = f(\mathbf{x}(t), \mathbf{u}(t)), \quad \mathbf{x}(0) = \mathbf{x}_0, \quad \mathbf{x}(T) = \mathbf{x}_f$$



$$g(\mathbf{x}(t), \mathbf{u}(t)) \leq 0 \quad \text{(inequality constraints: joint limits, obstacle clearance, torque limits)}$$

- $L(\mathbf{x}, \mathbf{u})$ is the running cost (e.g., control effort, squared jerk, time).
- $f(\mathbf{x}, \mathbf{u})$ is the system dynamics model.
- $g(\mathbf{x}, \mathbf{u})$ captures path constraints such as obstacle avoidance, actuator limits, and self-collision avoidance.

### Direct vs. Indirect Optimization Methods

**Indirect Methods**

Apply the calculus of variations / Pontryagin's Minimum Principle analytically to derive a two-point boundary value problem in terms of state and costate (adjoint) variables, then solve that BVP numerically (e.g., via shooting methods).

- Can produce highly accurate solutions with fewer discretization variables.
- [Inference] Generally considered more sensitive to the initial guess of the costate variables (which lack direct physical interpretation) and less numerically robust for problems with complex inequality constraints compared to direct methods, which is a major reason direct methods dominate modern robotics applications.

**Direct Methods**

Discretize the trajectory directly into a finite set of decision variables (states and/or controls at discrete time points), converting the continuous optimal control problem into a finite-dimensional nonlinear program (NLP) solved by standard NLP solvers (e.g., SQP, interior-point methods).

- **Direct shooting**: only control inputs at discrete time points are decision variables; states are obtained by forward-simulating the dynamics given those controls.
- **Direct collocation**: both states and controls at discrete time points are decision variables, with the dynamics enforced as equality constraints at each collocation point (e.g., via trapezoidal or Hermite-Simpson integration approximations) rather than through explicit simulation.
- **Direct multiple shooting**: a hybrid approach, dividing the trajectory into segments each solved via shooting, with continuity constraints enforced between segments — improves numerical conditioning over single shooting for longer trajectories.

**Key Points**

- Direct collocation is widely favored in modern robotics trajectory optimization because state constraints (e.g., obstacle avoidance, joint limits) can be enforced directly and explicitly at each collocation point, and because the resulting large, sparse NLP structure is well-suited to efficient sparse solvers.
- Direct shooting is simpler to implement but tends to produce more numerically sensitive (ill-conditioned) problems for longer time horizons, since small changes in early control inputs compound through forward simulation.

```mermaid
graph TD
    A[Trajectory Optimization] --> B[Indirect Methods<br/>Pontryagin/calculus of variations]
    A --> C[Direct Methods<br/>discretize then optimize]
    C --> D[Direct Shooting<br/>controls only as variables]
    C --> E[Direct Collocation<br/>states+controls as variables]
    C --> F[Direct Multiple Shooting<br/>segmented shooting]
    E --> G[Preferred for constrained,<br/>obstacle-aware robotics problems]
```

### Trajectory Optimization Algorithms in Robotics

**CHOMP (Covariant Hamiltonian Optimization for Motion Planning)**

Formulates trajectory optimization as gradient-based minimization of a cost functional combining a smoothness term (penalizing high velocity/acceleration, derived from a discretized trajectory's kinetic-energy-like quadratic form) and an obstacle-cost term (derived from a precomputed signed-distance field around obstacles). Uses **covariant gradient descent**, which rescales the gradient step using the smoothness cost's Hessian (a fixed matrix independent of the trajectory), improving convergence speed and stability over naive gradient descent in the high-dimensional trajectory space.

**STOMP (Stochastic Trajectory Optimization for Motion Planning)**

A gradient-free alternative to CHOMP, generating trajectory updates by sampling noisy perturbations of the current trajectory, evaluating their cost, and combining them (weighted by cost) into an updated trajectory — analogous to a stochastic/evolutionary optimization approach. Particularly useful for cost functions that are non-differentiable or difficult to differentiate through (e.g., certain collision-checking implementations).

**TrajOpt**

Formulates trajectory optimization as sequential convex optimization (SCO): iteratively approximates the (generally non-convex, due to obstacle constraints) problem as a sequence of convex sub-problems, each solved efficiently, with a trust-region mechanism controlling step size between iterations to maintain approximation validity — often demonstrating faster and more reliable convergence than pure gradient-based methods for manipulation planning problems with many obstacle constraints.

**Key Points**

- All three methods are typically used for **local trajectory refinement**, often initialized from a straight-line interpolation between start and goal or from a sampling-based planner's raw output, rather than as global planners capable of escaping arbitrary local minima on their own.
- [Unverified] Relative performance comparisons among CHOMP, STOMP, and TrajOpt (convergence speed, solution quality, success rate) are problem- and implementation-dependent; no single method is universally superior across all robot morphologies and environment types based on available benchmarking.

### Model Predictive Control (MPC) as Online Trajectory Optimization

Model Predictive Control applies trajectory optimization repeatedly online, in a receding-horizon fashion: at each control cycle, a trajectory optimization problem is solved over a finite future horizon $[t, t+T]$ given the current state, the first control action is executed, and the process repeats at the next cycle with an updated horizon.

$$\min_{\mathbf{u}(t:t+T)} \int_t^{t+T} L(\mathbf{x}(\tau), \mathbf{u}(\tau))\, d\tau + \Phi(\mathbf{x}(t+T))$$

where $\Phi(\mathbf{x}(t+T))$ is a terminal cost encouraging convergence toward a longer-term goal beyond the finite horizon.

**Key Points**

- MPC's receding-horizon re-solving naturally incorporates updated sensor information and handles dynamic obstacles and model uncertainty better than a single offline trajectory optimization, at the cost of requiring the optimization to be solved fast enough for the required control frequency.
- **Linear MPC** (using linearized dynamics and convex costs/constraints) can be solved extremely efficiently via quadratic programming, enabling high-frequency control loops; **Nonlinear MPC (NMPC)** handles the full nonlinear dynamics directly (e.g., via sequential quadratic programming or interior-point methods) at higher computational cost, but with better accuracy for highly nonlinear systems (e.g., legged robots, aggressive vehicle maneuvers).
- Widely used in conjunction with motion primitives: primitives can seed a good initial guess for the NMPC solver, improving convergence speed and avoiding poor local optima, given that trajectory optimization solvers are generally only locally convergent.

### Trajectory Optimization Cost Function Design

**Key Points**

- **Smoothness terms** typically penalize squared velocity, acceleration, or jerk (integrated or summed over the trajectory), directly analogous to the S-curve and polynomial smoothness objectives discussed under trajectory generation, but now embedded as one term within a larger joint optimization rather than solved via closed-form boundary conditions.
- **Obstacle cost terms** are commonly derived from a precomputed **signed distance field (SDF)**, giving a smooth, differentiable measure of clearance (positive outside obstacles, negative inside) that can be directly incorporated into gradient-based optimization.
- **Regularization/effort terms** (e.g., penalizing control magnitude or torque) discourage unnecessarily aggressive motion and can improve numerical conditioning of the optimization.
- **Constraint terms vs. penalty terms**: obstacle avoidance and joint limits can be enforced either as hard inequality constraints (guaranteeing satisfaction but requiring a constrained solver) or as soft penalty costs added to the objective (simpler to implement, faster to solve, but with no hard guarantee of satisfaction) — the choice affects both solver architecture and the strength of the resulting feasibility guarantees.

### Comparative Summary

| Approach | Search Space | Feasibility Guarantee | Typical Use |
| --- | --- | --- | --- |
| Fixed Motion Primitive Library | Discrete graph of precomputed segments | Feasible by construction | Real-time planning for vehicles, legged robots |
| Lattice / Hybrid A* Search | Primitive-restricted graph search | Feasible by construction | Autonomous vehicle path planning |
| CHOMP / STOMP | Continuous trajectory refinement | Not guaranteed; penalized via cost | Manipulator local trajectory smoothing |
| TrajOpt (Sequential Convex Opt.) | Continuous trajectory refinement | Can enforce as hard constraints | Manipulation planning with many obstacles |
| MPC / NMPC | Continuous, receding-horizon | Enforceable via constraints, re-solved online | Real-time control with dynamic obstacles/uncertainty |

```mermaid
flowchart LR
    A[Start/Goal + Environment] --> B{Need real-time<br/>guaranteed feasibility?}
    B -- Yes --> C[Motion Primitive Library<br/>+ Lattice/Hybrid A* Search]
    B -- No, offline refinement OK --> D[Trajectory Optimization<br/>CHOMP / STOMP / TrajOpt]
    C --> E[Feasible discrete-primitive path]
    D --> F[Smooth optimized trajectory]
    E --> G{Needs further<br/>smoothing?}
    G -- Yes --> D
    F --> H[Execution]
    G -- No --> H
    A --> I{Dynamic environment /<br/>online re-planning?}
    I -- Yes --> J[MPC / NMPC<br/>receding horizon]
    J --> H
```

### Practical Applications

**Key Points**

- **Autonomous ground vehicles**: motion primitive libraries respecting minimum turning radius and acceleration limits underlie lattice planners and Hybrid A*, forming the standard approach for real-time, kinematically feasible path search in structured (road) environments.
- **Manipulator arm planning in cluttered scenes**: CHOMP, STOMP, and TrajOpt are widely used to refine or directly generate smooth, obstacle-avoiding joint-space trajectories for pick-and-place and assembly tasks.
- **Legged robot locomotion**: gait-specific motion primitive libraries (e.g., trotting, walking, jumping templates) combined with online NMPC for balance and terrain adaptation are standard in modern legged robot control architectures.
- **Aggressive/agile robotics** (racing drones, high-speed ground vehicles): NMPC solved at high frequency directly over the full nonlinear dynamics is often required, since linearized or primitive-based approaches may not adequately capture the relevant dynamic behavior at the operating regime's extremes.

**Example**

An autonomous parking maneuver is planned using a lattice planner built from a library of motion primitives respecting the vehicle's minimum turning radius and forward/reverse gear constraints. A Hybrid A* search over this primitive graph produces a feasible, collision-free sequence of forward and reverse arcs from the vehicle's current pose to the parking spot. Because the lattice's discretization produces a path with slight redundancy and non-minimal curvature transitions, the resulting path is passed to a local trajectory optimizer (direct collocation, minimizing a weighted sum of path length and steering-rate-squared) to produce the final smooth, minimal-effort trajectory executed by the vehicle's low-level controller.

**Next Steps / Related Topics**

- Trajectory generation and time-parameterization (polynomial, S-curve profiles)
- Path planning algorithms (A*, RRT, PRM) and their relationship to primitive-based search
- Kinodynamic planning and dynamically-feasible sampling-based methods
- Model Predictive Control architectures and real-time solver considerations
- Signed distance fields and differentiable collision cost representations
- Nonlinear programming and sequential convex optimization fundamentals
- Legged robot gait generation and whole-body trajectory optimization