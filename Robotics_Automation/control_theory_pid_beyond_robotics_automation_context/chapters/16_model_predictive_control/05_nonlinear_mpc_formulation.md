## Nonlinear MPC Formulation

### Overview

Nonlinear Model Predictive Control (NMPC) extends the receding-horizon optimization framework to systems whose dynamics, costs, or constraints cannot be adequately captured by a linear model. Where linear MPC produces a convex Quadratic Program at each step, NMPC generally produces a non-convex Nonlinear Program (NLP), requiring different solution algorithms and offering weaker (though still practically useful) real-time guarantees. This reference assumes the receding-horizon loop, prediction-model choices, and cost/constraint formulation are already established, and focuses on how the optimization problem itself is structured and solved when the model $f(x,u)$ is nonlinear.

### The NMPC Optimal Control Problem

$$\min_{x(\cdot), u(\cdot)} \; \int_0^{T} \ell(x(\tau), u(\tau))\, d\tau + V_f(x(T)) \quad \text{(continuous-time form)}$$

or, in the discrete-time form actually solved numerically:

$$\min_{x_0,\dots,x_N,\,u_0,\dots,u_{N-1}} \; \sum_{i=0}^{N-1}\ell(x_i,u_i) + V_f(x_N)$$

subject to:

$$x_{i+1} = f(x_i,u_i), \quad i=0,\dots,N-1$$



$$x_0 = \hat{x}(t_k) \quad \text{(measured/estimated current state)}$$



$$h(x_i,u_i) \leq 0, \quad i=0,\dots,N-1$$



$$x_N \in \mathcal{X}_f$$

where $f$ is a nonlinear (generally smooth) function, and $h(\cdot,\cdot)\leq 0$ collects any nonlinear inequality constraints (e.g., nonlinear obstacle-avoidance boundaries, nonlinear friction-cone constraints).

**Key Points:**

- Both states $x_i$ and inputs $u_i$ are typically treated as decision variables in NMPC (a **multiple-shooting** formulation, discussed below), rather than eliminating states as is common in condensed linear MPC.
- The resulting NLP is generally non-convex because the equality constraints $x_{i+1}=f(x_i,u_i)$ are nonlinear, meaning the feasible set is not convex even when $\ell$ and $h$ are individually well-behaved.
- Solutions found by NLP solvers are, in general, only guaranteed to be **local** optima, not global ones — solver initialization and warm-starting materially affect solution quality and consistency between consecutive receding-horizon solves.

### Single Shooting vs. Multiple Shooting

```mermaid
flowchart TD
    A[NMPC Discretization Approach] --> B["Single Shooting"]
    A --> C["Multiple Shooting"]
    B --> B1["Only u_0...u_N-1 are decision variables"]
    B --> B2["States obtained by forward-simulating dynamics"]
    B --> B3["Fewer variables, but poorly conditioned for long/unstable horizons"]
    C --> C1["Both x_i and u_i are decision variables"]
    C --> C2["Dynamics enforced as equality constraints per step"]
    C --> C3["Better numerical conditioning, standard in acados/ACADO"]
```

#### Single Shooting

Only the control sequence $u_0,\dots,u_{N-1}$ is treated as a free decision variable; the state trajectory is obtained by forward-simulating the nonlinear dynamics starting from $x_0$. This reduces the number of decision variables but tends to produce highly nonlinear and poorly conditioned sensitivities for longer horizons or unstable/chaotic dynamics, since small changes in early inputs can be amplified substantially by the time the simulation reaches the end of the horizon.

#### Multiple Shooting

Both states and inputs at every horizon step are treated as decision variables, with the dynamics $x_{i+1}=f(x_i,u_i)$ enforced explicitly as equality constraints (rather than implicitly via simulation). This generally yields better-conditioned optimization problems and is the standard approach used in modern NMPC solver frameworks such as **acados** and **ACADO**, because it allows the solver to exploit the sparse, block-structured Jacobian pattern arising from the sequential dynamics constraints.

### Solving the NLP: SQP and Interior-Point Approaches

#### Sequential Quadratic Programming (SQP)

SQP solves the nonlinear program by iteratively linearizing the constraints and forming a local quadratic approximation of the Lagrangian, solving the resulting QP subproblem, and updating the current iterate — repeating until convergence:

$$\min_{\Delta z} \; \frac{1}{2}\Delta z^T \nabla^2_{zz}\mathcal{L}\,\Delta z + \nabla_z\mathcal{L}^T\Delta z \quad \text{s.t. linearized constraints}$$

Each SQP iteration itself involves solving a structured QP (using the same sparse QP solver techniques applicable to linear MPC), which is why fast QP solvers (HPIPM, qpOASES) are often embedded inside NMPC toolchains as the inner-loop subproblem solver.

#### Interior-Point NLP Solvers

**IPOPT** is a widely used general-purpose interior-point NLP solver that handles the full nonlinear program directly using barrier methods, generally converging to a high-accuracy solution but at higher per-iteration computational cost than a single SQP step, making it more common for offline or slower-rate NMPC applications than for very high control-rate embedded loops.

### Real-Time Iteration (RTI) Scheme

For high control rates where solving the NLP to full convergence within one sampling period is infeasible, the **Real-Time Iteration (RTI)** scheme — developed within the ACADO/acados ecosystem — performs exactly **one SQP-type step per control cycle** rather than iterating to convergence, using the previous cycle's solution as a warm start:

```mermaid
flowchart LR
    A["Measure x_k"] --> B["Preparation Phase: linearize dynamics/cost using previous solution"]
    B --> C["Feedback Phase: solve one QP step, get updated u_k"]
    C --> D["Apply u_k to plant"]
    D --> E["Shift horizon, next cycle"]
    E --> A
```

**Key Points:**

- The **preparation phase** (linearizing the model and constructing the QP subproblem) can often be computed using the *previous* state estimate, ahead of the new measurement arriving — this overlap is what allows the **feedback phase** (the actual QP solve incorporating the newest state) to be extremely fast, since it reuses precomputed sensitivities.
- RTI trades strict optimality (the solution is not the fully converged NLP optimum at each step) for real-time feasibility; because the horizon shifts and the problem is re-solved every cycle regardless, small suboptimality at one step is typically corrected in subsequent cycles — this is the same principle that gives standard MPC its feedback-corrective robustness against model mismatch.
- This scheme is what makes NMPC control rates in the hundreds of Hz to low kHz range achievable on modern embedded hardware for moderately sized problems. [Inference — achievable rates are strongly problem- and hardware-dependent; specific numbers vary by state dimension, horizon length, and target platform.]

### Worked Example: NMPC for a Unicycle Robot with Nonlinear Constraints

```python
# Conceptual structure using CasADi + IPOPT (a common NMPC prototyping stack)
import casadi as ca

N = 20
dt = 0.1

# State: [x, y, theta], Input: [v, omega]
x = ca.MX.sym('x', 3, N+1)
u = ca.MX.sym('u', 2, N)

def dynamics(x, u):
    return ca.vertcat(
        x[0] + u[0]*ca.cos(x[2])*dt,
        x[1] + u[0]*ca.sin(x[2])*dt,
        x[2] + u[1]*dt
    )

cost = 0
g = []       # constraint expressions
x0_param = ca.MX.sym('x0_param', 3)
g.append(x[:, 0] - x0_param)   # initial condition constraint

x_ref = ca.MX([5.0, 5.0, 0.0])
Q = ca.diag([10, 10, 1])
R = ca.diag([0.1, 0.1])

# Nonlinear obstacle avoidance constraint (circular obstacle)
obs_center = ca.MX([2.5, 2.5])
obs_radius = 0.8

for k in range(N):
    cost += ca.mtimes([(x[:,k]-x_ref).T, Q, (x[:,k]-x_ref)]) + ca.mtimes([u[:,k].T, R, u[:,k]])
    g.append(x[:, k+1] - dynamics(x[:,k], u[:,k]))          # multiple-shooting dynamics constraint
    dist_sq = (x[0,k]-obs_center[0])**2 + (x[1,k]-obs_center[1])**2
    g.append(dist_sq - obs_radius**2)                        # nonlinear inequality: stay outside obstacle

g_vec = ca.vertcat(*g)
z = ca.vertcat(ca.reshape(x, -1, 1), ca.reshape(u, -1, 1))

nlp = {'x': z, 'f': cost, 'g': g_vec, 'p': x0_param}
solver = ca.nlpsol('solver', 'ipopt', nlp)

# solver would then be called at each control cycle with the current x0_param,
# warm-started from the previous solution's shifted trajectory
```

**Output** [behavior may vary with solver tolerances, obstacle configuration, and warm-start quality]: IPOPT typically returns a locally optimal trajectory that steers the unicycle toward `x_ref` while maintaining `dist_sq >= obs_radius**2` throughout the horizon; because the obstacle constraint is nonlinear and non-convex (the robot could pass on either side), the specific solution found depends on the initial guess/warm start, and different initializations can converge to different locally optimal paths around the obstacle.

### NMPC Toolchains

| Framework | Approach | Typical Use |
| --- | --- | --- |
| **acados** | Structure-exploiting SQP/RTI, code generation for embedded targets | High-rate embedded NMPC (robotics, automotive) |
| **ACADO Toolkit** | RTI scheme, auto-generated C code | Embedded NMPC, predecessor/complement to acados |
| **CasADi** | Symbolic modeling framework, interfaces to IPOPT and other solvers | Rapid prototyping and research, not itself a solver |
| **IPOPT** | General interior-point NLP solver | Offline optimization, prototyping, slower-rate NMPC |
| **FORCES Pro** | Commercial code-generated solver (handles both convex and some nonconvex structured problems) | Embedded deployment requiring certified real-time performance |

[Inference — framework capabilities and typical use cases reflect general practice as commonly described in NMPC tooling documentation; exact performance characteristics are implementation- and problem-dependent, and this list is not exhaustive of the NMPC tooling ecosystem.]

### Stability Considerations for NMPC

As with linear MPC, nominal stability of the closed-loop NMPC scheme is not automatic simply from solving an optimization problem online — it generally requires a suitably designed terminal cost and/or terminal constraint set satisfying a Lyapunov-decrease condition along the nonlinear dynamics, or a sufficiently long horizon under specific technical conditions. The nonlinearity of $f$ makes constructing valid terminal ingredients analytically more difficult than in the linear case, and in practice this often involves computing a local linearization near the target equilibrium and using linear-MPC-style terminal set/cost design (e.g., an LQR-based terminal cost) as a locally valid approximation.

### NMPC vs. Linear MPC

| Property | Linear MPC | NMPC |
| --- | --- | --- |
| Optimization problem type | Convex QP | Generally non-convex NLP |
| Global optimality | Guaranteed (for convex QP) | Not guaranteed — local optima only |
| Typical solvers | OSQP, qpOASES, HPIPM | IPOPT, SQP/RTI (acados, ACADO) |
| Model fidelity for strongly nonlinear plants | Poor (requires linearization/LTV workarounds) | High — models true dynamics directly |
| Real-time predictability | Strong (QP solve times well-bounded) | Weaker; RTI scheme needed for hard real-time guarantees |
| Typical robotics use | Trajectory tracking near operating point | Aggressive maneuvers, legged locomotion, manipulation with contact |

### Robotics & Automation Applications

- **Legged robot locomotion:** NMPC is widely used for real-time center-of-mass and foothold trajectory optimization subject to nonlinear friction-cone and kinematic reachability constraints, typically using RTI-style solvers to meet the high control rates required for balance.
- **Aggressive quadrotor flight:** NMPC captures the full nonlinear rotational dynamics for maneuvers beyond the validity range of linearized models.
- **Manipulation with contact dynamics:** NMPC formulations increasingly incorporate contact-related nonlinear constraints (e.g., complementarity constraints for contact/no-contact switching), an active area of ongoing research. [Inference — contact-implicit NMPC remains a specialized and computationally demanding subfield relative to standard NMPC.]

### Related Topics

- MPC Fundamentals and Receding Horizon Concept
- Prediction Models for MPC
- Cost Function Formulation and Constraints
- Quadratic Programming for Linear MPC
- Sequential Quadratic Programming (SQP) Methods
- Real-Time Iteration Schemes and acados/ACADO Toolchains
- Terminal Set Design for Nonlinear Systems
- Contact-Implicit Trajectory Optimization