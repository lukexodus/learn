## Nonlinear Model Predictive Control


### Overview

**Model Predictive Control (MPC)** computes the control input at each sampling instant by solving a finite-horizon optimal control problem (OCP) with an explicit dynamic model, applies only the first element of the optimal input sequence, and repeats at the next sample with updated measurements (the *receding-horizon* principle). **Nonlinear Model Predictive Control (NMPC)** uses a nonlinear prediction model $\dot{x}=f(x,u)$ (and possibly nonlinear cost and constraints), so each sampling period requires solving a **nonlinear program (NLP)**, which is generally nonconvex, instead of a convex quadratic program.

NMPC is chosen when:

- The plant operates over a wide range where a single linearization is inaccurate (chemical reactors with multiple steady states, aerodynamic or vehicle dynamics at the handling limits, robot manipulators).
- Constraints are intrinsically nonlinear (obstacle avoidance, friction-circle limits, quality specifications expressed as nonlinear functions of states).
- The objective is economic or nonquadratic (energy, throughput, profit).
- The system has nonholonomic structure, for which no smooth static state feedback can stabilize a point (see Brockett's condition below).

The trade-off is computational: nonconvexity, model-derivative evaluation, and the need for bounded solution time in real time make solver design, initialization, and fallback logic central engineering concerns. In Cyber-Physical Systems (CPS) and Industry 4.0, NMPC typically runs on industrial PCs, edge nodes, or embedded controllers via generated C code, exchanging setpoints and measurements with PLCs and drives.

### Problem Formulation

#### Continuous-Time Optimal Control Problem

At sampling time $t_k$, with the estimated state $\hat{x}_k$, NMPC solves over a horizon of length $T_h$:

$$\min_{x(\cdot),\,u(\cdot)}\;\; \int_0^{T_h} \ell\big(x(t),u(t)\big)\,dt \;+\; E\big(x(T_h)\big)$$

subject to

$$x(0)=\hat{x}_k,\qquad \dot{x}(t)=f\big(x(t),u(t)\big),\qquad g\big(x(t),u(t)\big)\le 0,\qquad x(T_h)\in\mathcal{X}_f$$

where $\ell$ is the stage cost, $E$ the terminal cost, $g$ the path constraints (input limits, state bounds, nonlinear inequalities), and $\mathcal{X}_f$ the terminal set. The input is typically parameterized as piecewise constant over $N$ intervals of length $h=T_h/N$, which matches a zero-order-hold actuator. Only the first interval's value $q_0^\star$ is applied.

**Typical least-squares tracking cost:**

$$\ell(x,u)=\tfrac12\|x-x_{ref}\|_Q^2+\tfrac12\|u-u_{ref}\|_R^2$$

which enables the Gauss–Newton Hessian approximation described later. Rate limits and move penalties are included by adding the previous input as a state (or augmenting $u$ with a rate variable).

#### Transcription into an NLP (Direct Methods)

Direct methods discretize the OCP and optimize the resulting finite-dimensional problem. With **multiple shooting**, the state at each node $s_i$ becomes an optimization variable and continuity is enforced by equality constraints:

$$\min_{s_0,\dots,s_N,\;q_0,\dots,q_{N-1}}\;\; \sum_{i=0}^{N-1}\ell_d(s_i,q_i)+E(s_N)$$



$$\text{s.t.}\quad s_0=\hat{x}_k,\qquad s_{i+1}=F(s_i,q_i),\qquad g(s_i,q_i)\le 0,\qquad g_N(s_N)\le 0$$

Here $F(s,q)$ is the numerical integration of the ODE over one interval starting at $s$ with constant input $q$, and $\ell_d(s,q)=\int_0^h\ell(x(t),q)\,dt$ is evaluated by augmenting the ODE with a quadrature state.

| Method | Decision Variables | Characteristics |
| --- | --- | --- |
| **Single shooting** | Inputs only; states obtained by forward simulation | Smallest NLP, dense derivatives; poor conditioning and sensitivity for unstable or long-horizon dynamics; cannot be warm-started with a state guess |
| **Multiple shooting** | Inputs and node states with continuity constraints | Sparse structure, better convergence, parallelizable integration, accepts state initial guesses |
| **Direct collocation** | Inputs, node states, and collocation-point states | Very sparse, handles stiff and DAE systems well; largest NLP |

**Integration accuracy example.** For $\dot{x}=-x^2$, $x(0)=1$, the exact solution is $x(t)=1/(1+t)$, so $x(0.1)=0.909091$. One classical Runge–Kutta (RK4) step with $h=0.1$ gives the stages $k_1=-1$, $k_2=-0.9025$, $k_3\approx-0.911786$, $k_4\approx-0.825956$, and

$$x_1=x_0+\tfrac{h}{6}(k_1+2k_2+2k_3+k_4)\approx 0.90909$$

which agrees with the exact value to about six digits. Explicit fixed-step RK4 is widely used inside NMPC for non-stiff models; stiff dynamics usually require implicit integrators (implicit Runge–Kutta, BDF) with sensitivity propagation, and differential-algebraic equation (DAE) models need integrators that handle algebraic states.

```python
# RK4 step (illustrative): used as the shooting-interval map F(s, q)
def rk4_step(f, x, u, h):
    k1 = f(x, u)
    k2 = f(x + 0.5 * h * k1, u)
    k3 = f(x + 0.5 * h * k2, u)
    k4 = f(x + h * k3, u)
    return x + (h / 6.0) * (k1 + 2 * k2 + 2 * k3 + k4)
```

### Solution Algorithms

Stack all variables as $w=(s_0,q_0,\dots,s_N)$ and write the NLP as $\min_w J(w)$ s.t. $G(w)=0$ (dynamics and initial condition) and $H(w)\le 0$ (path and terminal inequalities). The Lagrangian is

$$\mathcal{L}(w,\lambda,\mu)=J(w)+\lambda^\top G(w)+\mu^\top H(w)$$

and a local solution satisfies the Karush–Kuhn–Tucker (KKT) conditions.

#### Sequential Quadratic Programming (SQP)

At the current iterate $w$, SQP solves the QP subproblem

$$\min_{\Delta w}\;\tfrac12\Delta w^\top B\,\Delta w+\nabla J(w)^\top\Delta w\quad\text{s.t.}\quad G(w)+\nabla G(w)^\top\Delta w=0,\;\;H(w)+\nabla H(w)^\top\Delta w\le 0$$

and updates $w\leftarrow w+\alpha\Delta w$. The matrix $B$ approximates the Lagrangian Hessian $\nabla_w^2\mathcal{L}$:

| Hessian choice | Description |
| --- | --- |
| **Exact Hessian** | Fastest local convergence; requires second derivatives (automatic differentiation) and may be indefinite, so regularization is used |
| **BFGS / quasi-Newton** | Built from gradient differences; superlinear convergence; dense updates |
| **Gauss–Newton** | For $J=\tfrac12\sum_i\|r_i(s_i,q_i)\|^2$, use $B\approx J_r^\top J_r$ with $J_r=\partial r/\partial w$; always positive semidefinite; excellent for tracking costs with small residuals |

**Structure of the linearized dynamics.** For shooting interval $i$, the QP contains

$$\Delta s_{i+1}=A_i\Delta s_i+B_i\Delta q_i+c_i,\quad A_i=\frac{\partial F}{\partial s}\Big|_{(s_i,q_i)},\; B_i=\frac{\partial F}{\partial q}\Big|_{(s_i,q_i)},\; c_i=F(s_i,q_i)-s_{i+1}$$

where $c_i$ is the continuity *defect*. The sensitivities $A_i$, $B_i$ are obtained by automatic differentiation of the integrator or by integrating the variational equations. The resulting QP has the same block-banded structure as a linear MPC problem, so structure-exploiting QP solvers apply.

**Globalization.** In offline use, SQP is combined with a line search on a merit function (or a filter) or a trust region to ensure convergence from poor starting points; real-time schemes usually forgo this and rely on good initialization.

#### Interior-Point Methods

Interior-point NLP solvers (for example IPOPT) replace inequalities with a logarithmic barrier and apply Newton steps on the perturbed KKT system, driving the barrier parameter to zero. They are robust and widely used for offline trajectory optimization and prototyping; warm starting is less natural than in active-set SQP, which is one reason SQP-type schemes dominate hard real-time NMPC.

#### Real-Time Iteration (RTI)

The **Real-Time Iteration** scheme runs exactly **one** SQP iteration per sampling period, without iterating to convergence, and exploits the fact that the shifted previous solution is a good initial guess. Its two key ingredients are:

1. **Initial value embedding:** the measurement enters the QP only through the linear initial-state constraint $\Delta s_0=\hat{x}_k-s_0$, so the QP solution is a first-order predictor of the optimal solution as a function of the new state.
2. **Phase splitting:** the expensive computations that do not depend on $\hat{x}_k$ are done *before* the measurement arrives.

| Phase | Work | Duration |
| --- | --- | --- |
| **Preparation** | Integrate the model, compute sensitivities, evaluate cost and constraint derivatives, build and (partially) condense the QP | Long (dominates the computation) |
| **Feedback** | Insert the new state estimate into the QP, solve it, update the primal-dual iterate, extract the first input | Short (determines input-output latency) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">Real-Time Iteration Timeline (svg_diagram)</text>
<line x1="40" y1="130" x2="700" y2="130" stroke="#333" stroke-width="2" />
<polygon points="700,130 690,125 690,135" fill="#333" />
<g stroke="#999" stroke-dasharray="4,3">
<line x1="60" y1="55" x2="60" y2="150" />
<line x1="360" y1="55" x2="360" y2="150" />
<line x1="660" y1="55" x2="660" y2="150" />
</g>
<text x="60" y="168" text-anchor="middle">sample k</text>
<text x="360" y="168" text-anchor="middle">sample k+1</text>
<text x="660" y="168" text-anchor="middle">sample k+2</text>
<rect x="60" y="85" width="40" height="35" fill="#cfe8ff" stroke="#1f5fa8" />
<text x="80" y="107" text-anchor="middle" font-size="11">FB</text>
<rect x="100" y="85" width="190" height="35" fill="#ffe9b3" stroke="#a87a1f" />
<text x="195" y="107" text-anchor="middle" font-size="11">preparation for next step</text>
<rect x="290" y="85" width="70" height="35" fill="#eeeeee" stroke="#999" />
<text x="325" y="107" text-anchor="middle" font-size="11">idle</text>
<rect x="360" y="85" width="40" height="35" fill="#cfe8ff" stroke="#1f5fa8" />
<text x="380" y="107" text-anchor="middle" font-size="11">FB</text>
<rect x="400" y="85" width="190" height="35" fill="#ffe9b3" stroke="#a87a1f" />
<text x="495" y="107" text-anchor="middle" font-size="11">preparation for next step</text>
<rect x="590" y="85" width="70" height="35" fill="#eeeeee" stroke="#999" />
<text x="625" y="107" text-anchor="middle" font-size="11">idle</text>
<line x1="100" y1="60" x2="100" y2="130" stroke="#b00020" stroke-width="2" />
<text x="100" y="52" text-anchor="middle" fill="#b00020" font-size="11">u applied</text>
<line x1="400" y1="60" x2="400" y2="130" stroke="#b00020" stroke-width="2" />
<text x="400" y="52" text-anchor="middle" fill="#b00020" font-size="11">u applied</text>
<text x="80" y="200" text-anchor="middle" font-size="11">FB = feedback phase:</text>
<text x="80" y="214" text-anchor="middle" font-size="11">new state in, QP solved, u out</text>
</svg>

Because the feedback phase is short, the latency between measurement and applied input is small, and the total execution time per sample is bounded (one QP plus one linearization). Stability results for RTI exist under assumptions on the contractivity of the underlying Newton-type iteration and the quality of the initial guess; they are weaker than for fully converged NMPC, so [Inference] the guarantees should be viewed as conditional on sufficiently small sampling-time-to-dynamics ratios and good initializations.

#### Other Real-Time Schemes

- **Continuation/GMRES (C/GMRES):** a matrix-free approach that tracks the solution of the optimality conditions as a continuous-time flow using Krylov-subspace linear solves; effective for fast dynamics with unconstrained or lightly constrained problems.
- **Sensitivity-based (advanced-step) NMPC:** solve the full NLP for the *predicted* next state in the background and correct with sensitivity updates when the real measurement arrives.
- **Inexact and suboptimal NMPC:** terminate the solver early (fixed iteration count or time limit) and apply the resulting feasible point; analysis shows that stability can be preserved if the cost decreases sufficiently, which is something to verify rather than assume.

#### Structure Exploitation and Warm Starting

- **Condensing** eliminates the node states and yields a smaller dense QP with $n_uN$ variables (cost grows roughly cubically in $N$); **sparse** solvers (Riccati-recursion-based interior point, for example) scale roughly linearly in $N$. **Partial condensing** provides a middle ground and is often the best choice for medium horizons [Inference: the optimum depends on problem sizes and hardware].
- **Warm start (shift initialization):** shift the previous input and state trajectory by one interval and duplicate (or extend via the terminal feedback law) the last element. A poor guess can drive the solver to a different local minimum or to infeasibility.
- **Scaling:** normalize states, inputs, and constraints to comparable magnitudes to avoid ill-conditioned QPs and tolerance issues.

### Stability and Feasibility

For nominal (model-exact, disturbance-free) NMPC, closed-loop stability is established with the optimal cost as a Lyapunov function. The classical sufficient conditions require terminal ingredients:

1. A local control law $u=\kappa_f(x)$ that keeps $\mathcal{X}_f$ positively invariant and satisfies all constraints in $\mathcal{X}_f$.
2. A terminal cost $E$ that is a local control Lyapunov function, i.e.



   $$E\big(f_d(x,\kappa_f(x))\big)-E(x)\le-\ell\big(x,\kappa_f(x)\big)\quad\forall x\in\mathcal{X}_f$$

   where $f_d$ is the discrete-time model.

Then feasibility at one time step implies feasibility at the next (**recursive feasibility**), and the optimal cost decreases by at least the stage cost, giving asymptotic stability. A *globally optimal* solution is not required; feasibility plus a sufficient cost decrease is enough, which is why local solvers can be used in theory.

**Practical approaches to the terminal ingredients:**

| Approach | Idea | Remarks |
| --- | --- | --- |
| **Terminal equality constraint** $x_N=x_{ref}$ | Force the end state to the target | Simple proof; shrinks the feasible region and is numerically demanding |
| **Quasi-infinite horizon NMPC** | Terminal cost $E(x)=x^\top Px$ with $P$ from a Lyapunov equation of the linearization under a local feedback; terminal set is a level set $\{x^\top Px\le\alpha\}$ chosen so the nonlinear remainder is dominated | Established construction; the set size depends on model nonlinearity |
| **Long horizon without terminal constraint** | Rely on a sufficiently long horizon with a suitable cost | Guarantees follow from controllability-based bounds; the required $N$ is problem specific |
| **Terminal penalty only (heuristic)** | Weighted terminal cost, no set | Common in practice; no formal guarantee |

**Brockett's condition.** Some nonlinear systems, such as the nonholonomic unicycle or car-like robot, cannot be asymptotically stabilized to a point by a continuous time-invariant state feedback. Because NMPC is implicitly a discontinuous feedback, it can address such systems, but the standard terminal-set constructions based on a smooth local controller do not apply directly; formulations with time-varying references or specialized terminal conditions are used [Inference: practical designs often rely on tuned terminal penalties plus verification by simulation].

**Robustness and feasibility in practice:**

- Nominal guarantees do not cover model error, disturbances, or noise. Use **soft constraints** (slack variables with $\ell_1$ and/or quadratic penalties) for state and output limits; keep actuator limits hard.
- **Robust NMPC** options: tube-based NMPC (nominal trajectory plus an ancillary feedback that bounds deviations, with constraint tightening), multi-stage (scenario-tree) NMPC for discrete uncertainty realizations, and min-max formulations (computationally heavy).
- **Local minima:** the NLP is nonconvex, so the solution depends on the initial guess. Mitigations include warm starts from a previous solution, a library of precomputed trajectories, multiple initializations when time permits, or a convex warm-start problem for the initial guess.

### State and Parameter Estimation

NMPC requires a state estimate $\hat{x}_k$ and typically an estimate of unmeasured disturbances or parameters.

| Estimator | Description | Notes |
| --- | --- | --- |
| **Extended Kalman filter (EKF)** | Linearizes model and measurement maps around the current estimate | Cheap; can diverge with strong nonlinearity or poor initialization |
| **Unscented Kalman filter (UKF)** | Propagates sigma points through the nonlinear model | Avoids Jacobians; handles moderate nonlinearity |
| **Moving horizon estimation (MHE)** | Optimization-based estimator over a window of past data; handles constraints and nonlinear models | Dual of MPC; solved with the same machinery |

A typical nonlinear MHE problem over a window of $M$ samples is

$$\min_{x_{k-M},\{w_j\}}\;\|x_{k-M}-\bar{x}_{k-M}\|_{P}^2+\sum_{j=k-M}^{k-1}\|w_j\|_{Q^{-1}}^2+\sum_{j=k-M}^{k}\|y_j-h(x_j)\|_{R^{-1}}^2$$

subject to $x_{j+1}=f_d(x_j,u_j)+w_j$ and state constraints, where $\bar{x}$ and $P$ form the *arrival cost* (often updated with an EKF). A key implementation rule is that the estimator must use the input that was **actually applied** to the plant (after saturation, rate limiting, or manual override), not the unconstrained NMPC command.

**Offset-free tracking.** Add a disturbance model $d_{k+1}=d_k$ entering the dynamics or outputs, estimate it jointly, and recompute the targets $(x_s,u_s)$ for the reference at each step (for nonlinear systems this is a small steady-state optimization problem or is absorbed into the OCP by tracking the reference over the horizon).

### Implementation Example: NMPC in Python with CasADi

The following illustrative example regulates a unicycle robot (state $[p_x,p_y,\theta]$, inputs $[v,\omega]$) to a target pose using multiple shooting, an RK4 integrator, input bounds, and IPOPT, with a shifted warm start. Parameters are examples; the code uses a terminal penalty without a terminal set, so it carries no formal stability proof, and heading-angle wrapping is omitted for brevity.

```python
import numpy as np
import casadi as ca

T = 0.1                       # sampling time and shooting interval [s]
N = 20                        # horizon length (intervals)
v_max, w_max = 0.6, 1.0

# Continuous-time unicycle model
def f(x, u):
    return ca.vertcat(u[0] * ca.cos(x[2]),
                      u[0] * ca.sin(x[2]),
                      u[1])

def rk4(x, u, h):
    k1 = f(x, u)
    k2 = f(x + 0.5 * h * k1, u)
    k3 = f(x + 0.5 * h * k2, u)
    k4 = f(x + h * k3, u)
    return x + (h / 6.0) * (k1 + 2 * k2 + 2 * k3 + k4)

# Wrap the integrator as a CasADi function (also used for plant simulation)
xs_sym = ca.MX.sym('x', 3)
us_sym = ca.MX.sym('u', 2)
F = ca.Function('F', [xs_sym, us_sym], [rk4(xs_sym, us_sym, T)])

opti = ca.Opti()
X = opti.variable(3, N + 1)
U = opti.variable(2, N)
x0 = opti.parameter(3)
xref = opti.parameter(3)

Q = ca.diag(ca.DM([10.0, 10.0, 1.0]))
R = ca.diag(ca.DM([0.1, 0.1]))

cost = 0
opti.subject_to(X[:, 0] == x0)
for k in range(N):
    e = X[:, k] - xref
    cost += ca.mtimes([e.T, Q, e]) + ca.mtimes([U[:, k].T, R, U[:, k]])
    opti.subject_to(X[:, k + 1] == F(X[:, k], U[:, k]))      # continuity
    opti.subject_to(opti.bounded(-v_max, U[0, k], v_max))
    opti.subject_to(opti.bounded(-w_max, U[1, k], w_max))
eN = X[:, N] - xref
cost += 10.0 * ca.mtimes([eN.T, Q, eN])                      # heuristic terminal penalty
opti.minimize(cost)
opti.solver('ipopt', {'print_time': False}, {'print_level': 0, 'max_iter': 100})

xr = np.array([2.0, 1.0, 0.0])
xs = np.array([0.0, 0.0, 0.0])
opti.set_value(xref, xr)

for t in range(100):
    opti.set_value(x0, xs)
    try:
        sol = opti.solve()
    except RuntimeError:
        # Solver failure: apply a fallback (shifted previous plan or safe action)
        break
    Xs, Us = sol.value(X), sol.value(U)
    u0 = Us[:, 0]                                            # apply first move only
    # Shifted warm start for the next problem
    opti.set_initial(X, np.hstack([Xs[:, 1:], Xs[:, -1:]]))
    opti.set_initial(U, np.hstack([Us[:, 1:], Us[:, -1:]]))
    xs = np.array(F(xs, u0)).flatten()                       # simulate the plant
```

In a deployment, the plant step would be replaced by real measurements and an estimator, and the IPOPT call would be replaced by generated embedded code (below).

### Embedded Real-Time Loop

For embedded and edge targets, NMPC problems are typically transcribed once offline and compiled into static C code with a structure-exploiting QP solver. The loop below shows the RTI pattern; function names are placeholders for whatever the chosen code generator (for example acados or a vendor tool) provides.

```c
/* Illustrative RTI control loop. Names are placeholders, not a real API. */
void nmpc_task(void)                       /* released by a periodic timer */
{
    float x_hat[NX], u0[NU];

    read_state_estimate(x_hat);            /* output of EKF / MHE            */

    nmpc_set_initial_state(x_hat);         /* initial value embedding        */
    int status = nmpc_feedback_phase();    /* solve the (already built) QP   */

    if (status == NMPC_OK) {
        nmpc_get_first_input(u0);
    } else {
        fallback_get_input(u0);            /* shifted plan, LQR, or safe stop */
    }

    saturate_and_rate_limit(u0);           /* hard actuator limits           */
    write_actuators(u0);                   /* low-latency output             */

    nmpc_shift_solution();                 /* shift initialization           */
    nmpc_preparation_phase();              /* linearize and build next QP    */
}
```

**Real-time engineering notes**

- **Execution time:** the preparation phase is the dominant cost; reported execution times for small to medium NMPC problems on modern embedded processors range from microseconds to milliseconds [Inference: strongly dependent on horizon length, state and input dimensions, integrator, solver, and hardware, so measure on the target].
- **Fixed iteration counts and iteration limits** give bounded worst-case execution time. Treat a timeout as a fault condition with a defined fallback, not as a normal case.
- **Static memory:** use code generation with preallocated workspaces; avoid dynamic allocation and unbounded loops.
- **Delay compensation:** if computing the input takes noticeable time, initialize the problem from a model-predicted state one sample ahead (using the input already being applied) so that the computed input is applied at the next tick as a known one-sample delay.
- **Numerical safety:** check for NaN or infinite values in the output, clip the command to hardware limits, and monitor solver status codes and KKT residuals.

### Tools and Software Landscape

| Tool | Role | Notes |
| --- | --- | --- |
| **CasADi** | Symbolic framework with automatic differentiation; NLP and OCP modeling | Python/MATLAB/C++ interfaces; can call IPOPT, SQP-type, and QP solvers |
| **acados** | Embedded NMPC with SQP and RTI, structured QP solvers, C code generation | Targets real-time and embedded use; interfaces for Python and MATLAB |
| **IPOPT** | Interior-point NLP solver | Common for offline optimization and prototyping |
| **do-mpc** | Python toolbox for (robust) NMPC and MHE on top of CasADi | Rapid prototyping |
| **HPIPM / qpOASES / OSQP** | QP solvers inside SQP loops | Structure exploiting, active-set, or operator-splitting variants |
| **Commercial NMPC and APC packages** | Industrial deployment, model management, monitoring | Vendor-specific functionality and certification support |

Versions, features, and licenses change; consult the current documentation before selection.

### Model Preparation

- **Model sources:** first-principles equations, system identification, hybrid grey-box models, or digital-twin models exported via the Functional Mock-up Interface (FMI) or Modelica toolchains where tool support exists for derivative generation.
- **Model complexity trade-off:** accuracy versus computational cost; reduce order, remove fast stable dynamics (singular perturbation), or use simplified surrogate models for the prediction while a higher-fidelity twin is used for validation.
- **Smoothness:** gradient-based solvers require continuously differentiable models; smooth discontinuities (friction, saturation, switching) with differentiable approximations (for example smoothed absolute value or `tanh`) or use complementarity/mixed-integer formulations if exact behavior is essential.
- **Derivatives:** use automatic differentiation rather than finite differences; finite differences are slow and inaccurate, and hurt convergence.
- **Validation:** compare open-loop predictions against measured data over the whole operating range, including actuator dynamics and delays.

### Tuning Guidelines

These are heuristics; validate by simulation on the specific plant.

- **Sampling time:** typically 10 to 20 samples over the dominant closed-loop response time; shorter times increase computation load per unit time.
- **Horizon length $N h$:** cover the dominant dynamics and any dead time; longer horizons improve stability margins but increase NLP size and sensitivity to model error.
- **Weights:** normalize variables first; raise $R$ or add rate penalties for smoother actions; raise $Q$ on critical outputs; use a terminal weight from the linearized Riccati or Lyapunov solution as a starting point.
- **Constraint softening:** slack penalties much larger than the primary weights so constraints are relaxed only when necessary.
- **Solver tolerances and iteration counts:** looser tolerances are acceptable in feedback because the next sample corrects errors, but test the closed-loop behavior at the chosen settings.
- **Regularization:** add a small positive-definite term to the Hessian (or use Levenberg–Marquardt) to avoid singular or indefinite QPs.

### NMPC Variants

| Variant | Purpose | Key Idea |
| --- | --- | --- |
| **Economic NMPC** | Optimize cost directly, not tracking | Stage cost is an economic criterion (energy, profit); stability analysis uses dissipativity |
| **Robust (tube / multi-stage) NMPC** | Constraint satisfaction under uncertainty | Constraint tightening with ancillary feedback, or scenario trees |
| **Stochastic NMPC** | Probabilistic uncertainty | Chance constraints, with uncertainty propagated by linearization, unscented transform, or polynomial chaos |
| **Distributed NMPC** | Large interconnected plants | Local NMPCs coordinate through shared variables or dual decomposition (ADMM) |
| **Mixed-integer NMPC** | Discrete decisions and logic | Combines NLP with branch-and-bound or relaxation; heavy computationally |
| **Learning-based NMPC** | Imperfect or unknown models | Gaussian-process or neural-network models of unmodeled dynamics, learned cost or constraints, with safety layers |
| **Explicit/approximate NMPC** | Very fast evaluation | Approximate the NMPC law with neural networks or lookup tables; requires verification of constraint satisfaction and stability |

### Application Areas

| Domain | Role of NMPC | Indicative Sampling Time |
| --- | --- | --- |
| Chemical and polymer processes | Nonlinear reactor control, grade transitions, economic optimization | Seconds to minutes |
| Automotive and autonomous driving | Path tracking and obstacle avoidance with vehicle models, powertrain and air-path control | 10 ms to 100 ms |
| Aerial vehicles | Quadrotor and fixed-wing trajectory tracking under thrust and attitude limits | 5 ms to 50 ms |
| Robotics | Manipulator and mobile-base motion with kinematic and dynamic limits | 1 ms to 50 ms |
| Energy systems | Battery thermal and electrochemical management, wind turbine control, nonlinear HVAC | Seconds to minutes |
| Marine and offshore | Dynamic positioning and vessel motion control | 100 ms to seconds |
| Manufacturing | Process-parameter optimization, machine-tool path control | Milliseconds to seconds |

Sampling times are indicative and depend on dynamics, model, and hardware.

### System Architecture and Deployment

```mermaid
flowchart TD
    M[Nonlinear model: first-principles, grey-box, or digital twin] --> T[Transcription: multiple shooting, integrator, cost, constraints]
    T --> G[Code generation: derivatives via automatic differentiation, static C solver]
    G --> V[Verification: closed-loop simulation, SIL and PIL, timing analysis]
    V --> D[Deployment on embedded target, IPC, or edge node]
    D --> L[Runtime loop: estimator, NMPC feedback and preparation, actuator interface]
    L --> P[Plant]
    P --> S[Sensors]
    S --> L
    L --> W[Runtime monitor: solver status, KKT residuals, solve time, constraint violation]
    W -->|failure| F[Fallback controller or safe state]
    F --> P
    L --> O[OPC UA or fieldbus: setpoints, diagnostics, parameter updates]
    O --> DT[Digital twin and model maintenance]
    DT --> M
```

**Industry 4.0 and CPS considerations**

- **Layering:** NMPC at the supervisory or advanced-regulatory layer commands setpoints (or references) to fast local loops (drive controllers, PID), while PLC safety logic and interlocks stay independent of the optimizer.
- **Interfaces:** exchange measurements, setpoints, diagnostics, and parameters via OPC UA, MQTT, or fieldbus gateways; time-stamp data and validate ranges before use.
- **Model lifecycle:** monitor prediction error and re-identify or recalibrate parameters; version the model, cost weights, and generated solver binaries, and validate each update in simulation before deployment.
- **Safety filter:** place a runtime monitor or safety filter (for example based on control barrier functions or reachability sets) between the NMPC output and the actuators, so that constraint violations by an incorrect or non-converged solution are caught independently of the optimizer.
- **Cybersecurity:** authenticate configuration changes, sign deployed solver code and models, segment control networks, and range-check commanded outputs.
- **Monitoring KPIs:** solver iterations, status codes, solve time statistics, KKT residuals, constraint-violation counts, prediction error, and fallback activation rate.

### Verification and Testing

1. **Model validation:** compare simulated and measured responses over the full operating envelope, including delays and actuator dynamics.
2. **Closed-loop simulation:** test nominal operation, large setpoint steps, constraint activation, infeasible requests, and sensor noise; run Monte Carlo studies with perturbed parameters and varied initial conditions.
3. **Solver robustness tests:** sweep the state space to find regions of non-convergence or large iteration counts; test cold starts after a fallback event.
4. **Timing analysis:** measure worst-case execution time and its tail distribution on the real target, with communication and logging active.
5. **SIL, PIL, and HIL:** run the generated code against the simulated plant on the host, then on the target processor, then with real I/O and fault injection (stuck sensors, delayed outputs, communication loss).
6. **Commissioning:** begin with conservative weights, narrow constraints, and a limited operating range; widen gradually while logging solver diagnostics.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Poor initialization or cold start | Convergence to a bad local minimum or to infeasibility | Shift warm start, trajectory library, fallback re-initialization |
| Iterating to full convergence in a hard real-time loop | Missed deadlines | RTI or fixed iteration limits with bounded execution time |
| Non-smooth model elements | Gradient-based solvers stall or oscillate | Smooth approximations or alternative formulations |
| Finite-difference derivatives | Slow, noisy, inaccurate Jacobians | Automatic differentiation with code generation |
| Unscaled variables | Ill-conditioned QPs, tolerance problems | Normalize states, inputs, and constraints |
| Hard state constraints under disturbances | Infeasible problems | Soft constraints with large slack penalties |
| Estimator fed the unconstrained command | Estimate diverges after saturation | Use the applied (post-limit) input |
| Ignoring computation delay | Reduced performance and margins | Predict one step ahead; apply on the next tick |
| Model mismatch unmonitored | Gradual performance loss, constraint violations | Prediction-error monitoring and scheduled recalibration |
| No fallback on solver failure | Unsafe or erratic actuation | Defined fallback (shifted plan, backup controller, safe stop) |
| Treating the optimizer as a safety function | Hazardous failure modes | Independent safety logic and runtime monitor |
| Angle and periodic-state handling omitted | Spurious large errors near $\pm\pi$ | Use sine/cosine embeddings or error wrapping in the cost |

**Conclusion**

Nonlinear Model Predictive Control extends the receding-horizon idea to nonlinear models, nonlinear constraints, and economic objectives by solving a nonconvex NLP at every sample. Direct multiple shooting turns the OCP into a structured NLP; SQP-type methods, and in particular the Real-Time Iteration scheme with initial value embedding, make hard real-time execution feasible by running a single, structure-exploiting QP-based iteration per sample, split into a long preparation phase and a short feedback phase. Stability theory relies on terminal ingredients and recursive feasibility, while practical deployments depend on good initialization, scaled and smooth models, an estimator that sees the applied inputs, softened constraints, bounded solver time, delay compensation, fallbacks, and independent safety logic. Execution times, convergence behavior, and robustness for a specific design must be established by simulation and measurement on the target hardware and plant, since they vary with the model, solver settings, platform, and operating conditions.

**Related Topics**

- Linear MPC and quadratic programming solvers
- Direct optimal control: single shooting, multiple shooting, collocation
- Sequential quadratic programming and interior-point methods
- Automatic differentiation and sensitivity analysis of ODE/DAE integrators
- Moving horizon estimation and nonlinear Kalman filtering
- Tube-based, multi-stage, and stochastic NMPC
- Economic NMPC and dissipativity theory
- Distributed NMPC and ADMM
- Control barrier functions and safety filters
- Learning-based and neural-network approximations of NMPC
- Embedded code generation and solver verification
- FMI/Modelica model exchange and digital-twin model maintenance