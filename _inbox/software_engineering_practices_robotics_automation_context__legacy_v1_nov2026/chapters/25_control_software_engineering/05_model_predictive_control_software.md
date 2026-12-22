## Model Predictive Control Software


### Overview

**Model Predictive Control (MPC)** computes each control action by solving a finite-horizon optimal control problem (OCP) online. It starts from the current state estimate, predicts the system with a dynamic model, minimizes a cost over a horizon subject to constraints, applies the first part of the optimal input, and repeats at the next sample. This is the **receding-horizon** principle.

For robotics and automation, MPC is attractive because it:

- Handles input, state and obstacle-style constraints directly.
- Treats multivariable coupling naturally.
- Can use preview information such as reference trajectories.

The software engineering challenge is that a numerical optimizer now sits inside a real-time loop. The code must solve reliably within a deadline, degrade safely when it cannot, and remain testable. This topic covers formulation choices that shape the code, solver and tooling selection, architecture, real-time execution, robustness and safety, reference implementations, and validation.

**Key Points**

- Pick the problem class first: linear MPC gives a convex QP, nonlinear MPC gives an NLP solved by SQP or similar methods. Everything downstream (solver, code generation, timing) follows from that choice.
- Separate what changes every cycle (initial state, reference, bounds) from what is fixed (model matrices, weights, sparsity pattern). Fixed structure allows cached factorizations, preallocated memory and code generation.
- Warm start every solve from the shifted previous plan, and always set a time budget and iteration cap.
- Build an explicit fallback ladder (hold plan, backup controller, safe stop). The optimizer must never be the only thing between the robot and a bad command.
- Use hard constraints on the model only where feasibility is guaranteed; use soft constraints and constraint tightening to cope with disturbances and model mismatch.
- Tune iteration limits, tolerances and solver parameters on representative closed-loop scenarios. Solver behavior depends on problem scaling, hardware and version.

---

### Problem Formulation

#### Receding-Horizon OCP

At sample $k$, with measured or estimated state $\hat{x}_k$, solve

$$\min_{u_0,\dots,u_{N-1}}\; \sum_{i=0}^{N-1} \ell(x_i, u_i) + V_f(x_N)$$



$$\text{s.t.}\quad x_0 = \hat{x}_k,\quad x_{i+1} = f(x_i, u_i),\quad x_i \in \mathcal{X},\quad u_i \in \mathcal{U},\quad x_N \in \mathcal{X}_f$$

and apply only $u_0^{\ast}$. Here $\ell$ is the stage cost, $V_f$ the terminal cost, $N$ the horizon length and $\mathcal{X}_f$ the terminal set.

**Terminal ingredients.** For a linear system with quadratic cost, a common choice is $V_f(x) = x^T P x$ with $P$ from the discrete algebraic Riccati equation (the infinite-horizon unconstrained LQR cost), combined with a terminal set on which the LQR law respects the constraints. These ingredients support stability and recursive-feasibility proofs. In practice, many implementations rely on a sufficiently long horizon plus the Riccati terminal cost, and verify the closed loop empirically.

#### Linear MPC as a QP

For $x_{i+1} = A x_i + B u_i$, stack $X = [x_1;\dots;x_N]$ and $U = [u_0;\dots;u_{N-1}]$.

**Condensed (dense) formulation** eliminates the states:

$$X = \Phi\, x_0 + \Gamma\, U, \qquad \Phi = \begin{bmatrix} A \\ A^2 \\ \vdots \\ A^N \end{bmatrix}, \qquad \Gamma_{k,j} = A^{k-1-j}B \;\; (j<k)$$

Using a block-diagonal state weight $\bar{Q}$ (stage weights, with the terminal weight in the last block) and $\bar{R} = I_N \otimes R$, the cost becomes

$$J(U) = \tfrac{1}{2} U^T H\, U + q^T U + \text{const}, \qquad H = \Gamma^T \bar{Q}\,\Gamma + \bar{R}, \qquad q = \Gamma^T \bar{Q}\,(\Phi x_0 - X_{ref})$$

Bounds on the stacked states become linear inequalities on $U$:

$$X_{min} - \Phi x_0 \;\le\; \Gamma\, U \;\le\; X_{max} - \Phi x_0$$

Only $q$ and the right-hand-side bounds depend on $x_0$ and the reference. $H$ and the constraint matrix are constant, which is what makes cached factorizations and code generation possible.

**Sparse (non-condensed) formulation** keeps $X$ and $U$ as decision variables with the dynamics as equality constraints. The KKT system is banded and block-structured.

| Aspect | Condensed (dense) | Sparse / structure-exploiting |
| --- | --- | --- |
| Variables | $Nm$ | $N(n+m)$ |
| Linear algebra cost per iteration | Grows roughly cubically in $Nm$ (dense factorization) | Grows roughly linearly in $N$ (banded or Riccati-like recursion) |
| Best for | Short horizons, small $m$, many states (large $n$) | Long horizons, many inputs, structured solvers |
| Conditioning | Hessian can become ill-conditioned for unstable or slowly decaying models over long horizons | Better numerical behavior for long horizons |
| Typical solvers | Dense QP solvers | Sparse and OCP-structured solvers |

#### Practical Formulation Extensions

| Extension | Formulation | Purpose |
| --- | --- | --- |
| Input-rate penalty or constraint | Use $\Delta u_i = u_i - u_{i-1}$ in the cost or as bounds; augment the state with $u_{i-1}$ | Smooth commands, respect slew limits |
| Soft constraints | Replace $x \le x_{max}$ with $x \le x_{max} + s,\; s \ge 0$ and add $\rho_s \lVert s\rVert_1$ (plus optionally a quadratic term) to the cost | Keep the QP feasible; a sufficiently large linear penalty can act as an exact penalty |
| Offset-free tracking | Augment the model with an estimated constant disturbance $\hat{d}$ and compute steady-state targets $(x_s, u_s)$ each cycle | Zero steady-state error under constant disturbances and moderate mismatch |
| Delay | Add delayed inputs as states, or predict the initial state forward over the known delay | Match the model to the real actuation path |
| Reference preview | Make $x_{ref,i}$ and $u_{ref,i}$ time-varying along the horizon | Better trajectory tracking |
| Constraint tightening | Shrink bounds by a margin | Robustness to mismatch, noise and discretization error |
| Move blocking / non-uniform grids | Hold inputs constant over groups of steps, or use longer steps late in the horizon | Longer effective horizon at lower cost |

#### Nonlinear MPC

For nonlinear dynamics $\dot{x} = f_c(x,u)$, the standard **direct multiple shooting** approach discretizes time with an integrator (for example Runge–Kutta 4):

$$x_{i+1} = F(x_i, u_i), \qquad \text{with } x_i \text{ and } u_i \text{ as decision variables}$$

**Sequential Quadratic Programming (SQP)** linearizes the dynamics and constraints around the current iterate and solves a QP for the step. For least-squares costs $\lVert y(x,u) - y_{ref}\rVert_W^2$, the **Gauss–Newton** Hessian approximation $J_y^T W J_y$ is cheap and positive semidefinite.

**Real-Time Iteration (RTI)** performs a single SQP iteration per sampling instant, split into two phases:

- **Preparation** (before the new measurement): linearize, evaluate sensitivities and build the QP.
- **Feedback** (after the measurement): insert $\hat{x}_0$, solve the QP and apply the result.

This shrinks the delay between measurement and command to roughly the feedback-phase time, at the cost of only approximately converged solutions per cycle (the iterates are meant to track the optimum over time as the plan is warm-started).

---

### Solver and Tooling Landscape

| Tool | Problem class | Main method | Notes for software integration |
| --- | --- | --- | --- |
| **OSQP** | Convex QP | ADMM (operator splitting), sparse linear algebra | Parametric updates, warm starting, infeasibility detection, embedded code generation |
| **qpOASES** | Dense QP | Online active-set | Well suited to small dense problems with hot starts |
| **HPIPM** | OCP-structured QP | Interior point exploiting stage structure | Commonly used with BLASFEO; usable standalone or via acados |
| **ProxQP / PIQP / Clarabel** | QP and conic problems | Proximal, interior-point | Alternatives to compare on your problem structure and size |
| **CasADi** | Modeling, AD, NLP interface | Symbolic graphs, automatic differentiation | Generates sensitivities and C code; interfaces to IPOPT and others |
| **IPOPT** | General NLP | Interior point | Good for offline and moderate-rate NMPC; hard real-time determinism is limited |
| **acados** | Nonlinear OCP and embedded NMPC | SQP, SQP-RTI, DDP with structured QP solvers | Code generation; Python, MATLAB and C interfaces |
| **do-mpc** | Python NMPC framework | CasADi-based | Rapid prototyping and simulation workflows |
| **Crocoddyl, OCS2** | Robotics trajectory optimization and MPC | DDP-family and related methods with rigid-body dynamics libraries | Legged and manipulator control; check each project's documentation for current features |
| **FORCESPRO** | Embedded OCP | Interior point, code generation | Commercial |
| **Explicit MPC (parametric programming)** | Small QPs | Precomputed piecewise-affine law | Memory grows with number of regions; evaluation is a lookup plus affine map |

**Verified notes.** OSQP is designed for repeated parametric QPs: it caches factorizations, exploits warm starting, and can detect infeasible problems (documented in the embedded code-generation paper). The OSQP C library reached version 1.0.0, and wrappers built on it expose explicit warm-start and cold-start calls and renamed some settings (for example the warm-starting and polishing options), so pin solver versions and re-read the release notes before upgrading (R-interface release notes). [stanford](https://www-leland.stanford.edu/~boyd/papers/pdf/osqp_embedded.pdf)[r-universe](https://osqp.r-universe.dev/osqp/NEWS.txt)

For acados, the Python interface exposes OCP formulation and solver classes (`AcadosOcp`, `AcadosOcpSolver`) in its Python interface documentation, supports real-time iterations and DDP besides standard SQP per its feature overview, and is built around BLASFEO and HPIPM with generated problem-specific C code according to course material from the developing group. [github.com +2](https://github.com/acados/acados/blob/main/docs/python_interface/index.md?plain=1)

**Selection guidance**

| Situation | Typical choice |
| --- | --- |
| Linear model, short horizon, hard real-time on a microcontroller | Dense QP solver with generated code, or explicit MPC for very small problems |
| Linear model, long horizon, many states | Sparse or OCP-structured QP solver |
| Nonlinear mobile robot or manipulator at tens to hundreds of Hz | Code-generated NMPC with SQP-RTI and a structured QP solver |
| Prototyping and offline analysis | CasADi plus IPOPT, or a Python NMPC framework |
| Legged or whole-body control with rigid-body dynamics | Robotics-specific DDP/SQP frameworks that integrate dynamics libraries |

---

### Software Architecture

#### Layered Structure

| Layer | Responsibility | Design guidance |
| --- | --- | --- |
| **Model** | Continuous or discrete dynamics, parameters, linearization or code-generated sensitivities | Single source of truth; unit-tested against simulation or data |
| **OCP definition** | Costs, constraints, horizon, sampling grid | Declarative; separate fixed structure from per-cycle parameters |
| **Solver adapter** | Wraps OSQP, HPIPM, acados and so on behind a narrow interface | Exposes `update`, `warm_start`, `solve(budget)`, status codes; hides vendor APIs |
| **State estimation** | Kalman filter, moving-horizon estimator, disturbance observer | Provides $\hat{x}$, timestamp and quality flag |
| **Reference management** | Trajectory sampling, preview, steady-state target calculation | Ensures references are dynamically reachable or flagged |
| **Supervisor** | Mode logic, fallback ladder, deadline monitoring | Owns the safety response; never blocks |
| **Low-level interface** | Inner-loop controller, actuator limits, safety filter | Runs at a higher, fixed rate |
| **Diagnostics** | Cost, iterations, solve time, constraint activity, status | Logged every cycle; bounded cost |

#### Per-Cycle Execution

```mermaid
flowchart TD
    A["Timer tick (MPC period)"] --> B["Read latest state estimate and timestamp"]
    B --> C["Predict ahead: x0 = f(x_hat, u_prev) over compute delay"]
    C --> D["Update parameters: reference, bounds, model scheduling"]
    D --> E["Warm start: shift previous plan"]
    E --> F["Solve QP or NLP under time budget"]
    F --> G{"Status solved and within deadline?"}
    G -->|Yes| H["Accept plan and select command"]
    G -->|No| I["Fallback ladder: hold plan, backup controller, safe stop"]
    H --> J["Safety filter and saturation"]
    I --> J
    J --> K["Send command, publish plan and diagnostics"]
    K --> L["Store plan for next shifted warm start"]
```

#### Control Stack Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 350" width="830" height="350" font-family="sans-serif" font-size="12">
<title>MPC Software Stack and Data Flow (svg_diagram)</title>
<text x="415" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">MPC Software Stack and Data Flow (svg_diagram)</text>
<rect x="470" y="40" width="100" height="45" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="520" y="59" text-anchor="middle" fill="currentColor">Reference /</text>
<text x="520" y="75" text-anchor="middle" fill="currentColor">planner</text>
<rect x="590" y="40" width="130" height="45" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="655" y="59" text-anchor="middle" fill="currentColor">Model, constraints,</text>
<text x="655" y="75" text-anchor="middle" fill="currentColor">cost weights</text>
<line x1="520" y1="85" x2="520" y2="133" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<line x1="640" y1="85" x2="640" y2="133" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<rect x="10" y="135" width="120" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="161" text-anchor="middle" fill="currentColor">Sensors</text>
<text x="70" y="177" text-anchor="middle" fill="currentColor">(encoders, IMU)</text>
<rect x="160" y="135" width="120" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="220" y="161" text-anchor="middle" fill="currentColor">State estimator</text>
<text x="220" y="177" text-anchor="middle" fill="currentColor">x̂, quality flag</text>
<rect x="310" y="135" width="130" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="161" text-anchor="middle" fill="currentColor">Predict ahead</text>
<text x="375" y="177" text-anchor="middle" fill="currentColor">x₀ = x̂(t + τ)</text>
<rect x="470" y="135" width="190" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="565" y="156" text-anchor="middle" fill="currentColor">MPC solver (QP / NLP)</text>
<text x="565" y="172" text-anchor="middle" fill="currentColor">warm start, time budget,</text>
<text x="565" y="187" text-anchor="middle" fill="currentColor">iteration cap</text>
<rect x="690" y="135" width="130" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="755" y="156" text-anchor="middle" fill="currentColor">Supervisor</text>
<text x="755" y="172" text-anchor="middle" fill="currentColor">safety filter,</text>
<text x="755" y="187" text-anchor="middle" fill="currentColor">fallback ladder</text>
<line x1="130" y1="165" x2="158" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<line x1="280" y1="165" x2="308" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<line x1="440" y1="165" x2="468" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<line x1="660" y1="165" x2="688" y2="165" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<text x="664" y="156" font-size="11" fill="currentColor">plan</text>
<line x1="755" y1="195" x2="755" y2="262" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<text x="762" y="232" font-size="11" fill="currentColor">u</text>
<rect x="690" y="265" width="130" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="755" y="286" text-anchor="middle" fill="currentColor">Low-level</text>
<text x="755" y="302" text-anchor="middle" fill="currentColor">controller (fast)</text>
<rect x="470" y="265" width="170" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="555" y="286" text-anchor="middle" fill="currentColor">Actuators and</text>
<text x="555" y="302" text-anchor="middle" fill="currentColor">robot plant</text>
<line x1="690" y1="290" x2="642" y2="290" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<line x1="470" y1="290" x2="70" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="290" x2="70" y2="197" stroke="currentColor" stroke-width="1.5" marker-end="url(#mpcarr)" />
<text x="250" y="283" font-size="11" fill="currentColor">measurements</text>
</svg>

#### Rate Separation

MPC is commonly run at a lower rate than the inner loop.

| Loop | Typical role | Notes |
| --- | --- | --- |
| Inner loop (fast) | Joint, current or velocity tracking | Fixed rate; independent of solver timing |
| MPC (medium) | Computes plans or setpoints over a horizon | May be tens to hundreds of Hz (application dependent) |
| Planner (slow) | Produces references or obstacle information | Can run asynchronously |

Between MPC solves, the inner loop should track an interpolated sample of the latest plan (and, if available, a feedback gain around it), not hold a stale single value. Timestamp plans so consumers can pick the sample matching their clock.

---

### Real-Time Execution Concerns

| Concern | Guidance |
| --- | --- |
| **Time budget** | Set the iteration cap and tolerances from the control period minus communication and actuation latency. Monitor solve time against a deadline every cycle |
| **Anytime behavior** | Prefer solvers and settings that return a feasible, improved iterate when stopped early (for example RTI-style or iteration-capped schemes). Treat a stopped solver's iterate as acceptable only after post-checks (finite values, bounds satisfied) |
| **Warm starting** | Shift the previous input and state trajectories by one step and extend the tail (repeat the last input or use the terminal controller). Reuse duals if the solver supports it |
| **Latency compensation** | Compute the plan from the state predicted to the time the command takes effect, using the known compute delay and the previously applied input |
| **Memory** | Allocate matrices, workspaces and logs at configuration time. Avoid dynamic allocation, exceptions and blocking I/O in the solve path |
| **Threading** | Run the solver in a dedicated real-time-priority thread; pass inputs and outputs through lock-free or priority-safe buffers. Pin to isolated cores if available |
| **Code generation** | For fixed structure, generate solver code so dimensions are compile-time constants and workspaces are static |
| **Parameter updates** | Update only the data that changed (linear cost term, bounds); avoid re-factoring when matrices are constant |
| **Determinism** | Run worst-case timing tests with cold starts, near-infeasible states and active-set changes, not only typical operation |
| **Floating point** | Verify single-precision builds against double-precision references; regularize Hessians; guard against NaN/Inf |

---

### Numerical Concerns and Tuning

#### Scaling and Conditioning

- Normalize states, inputs and constraints to comparable magnitudes (units of 1 for "typical maximum").
- Choose weights by Bryson's rule as a starting point: $Q_{ii} = 1/x_{i,max}^2$ and $R_{jj} = 1/u_{j,max}^2$, then tune on closed-loop simulation.
- Long horizons with unstable or marginally stable models can yield ill-conditioned condensed Hessians; prefer sparse formulations or prestabilize the model with a feedback gain $u = -Kx + v$ and optimize over $v$.

#### Horizon and Sample Time

| Parameter | Guidance (heuristic, validate in simulation) |
| --- | --- |
| Horizon length (time) | Long enough to cover the dominant dynamics and braking or settling distance; terminal cost reduces sensitivity |
| Sample time | Fine enough to resolve the fastest dynamics that matter; coarser grids late in the horizon reduce cost |
| Number of steps $N$ | Larger $N$ improves performance and foresight but increases solve time and conditioning problems |

#### Solver Settings (QP-Based Example: ADMM Solvers)

For OSQP-style ADMM iterations with penalty parameter $\rho$, step parameter $\sigma$ and relaxation $\alpha$:

$$\left(H + \sigma I + \rho A^T A\right)\tilde{x} = \sigma x^k - q + A^T\!\left(\rho z^k - y^k\right), \qquad \tilde{z} = A\tilde{x}$$



$$x^{k+1} = \alpha\tilde{x} + (1-\alpha)x^k$$



$$z^{k+1} = \Pi_{[l,u]}\!\left(\alpha\tilde{z} + (1-\alpha)z^k + y^k/\rho\right), \qquad y^{k+1} = y^k + \rho\left(\alpha\tilde{z} + (1-\alpha)z^k - z^{k+1}\right)$$

where $\Pi_{[l,u]}$ is projection onto the bounds. Iterations stop when the primal residual $\lVert Ax - z\rVert_\infty$ and dual residual $\lVert Hx + q + A^T y\rVert_\infty$ fall below absolute-plus-relative tolerances. Convergence speed is sensitive to $\rho$ (see the sweep in the worked example), so many implementations adapt $\rho$ online or tune it per problem.

For MPC, moderate tolerances are often acceptable because feedback corrects small errors every cycle. Always clip the applied command to the true actuator bounds after solving, because a tolerance-limited iterate can violate bounds slightly.

---

### Robustness and Safety

#### Infeasibility and Constraint Handling

| Situation | Cause | Handling |
| --- | --- | --- |
| Initial state outside constraints | Disturbance, noise, mismatch | Soft state constraints, or constrain only future states and relax early ones |
| Reference unreachable | Planner inconsistency | Reachability check, reference governor, or rate-limited references |
| Conflicting constraints | Configuration error | Offline feasibility tests; fail fast at startup |
| Solver numerical failure | Poor scaling, degenerate problem | Regularization, scaling, fallback |

#### Constraint Tightening

If the model overpredicts actuator authority or underpredicts disturbances, the real state can exceed a constraint even though the planned trajectory satisfies it. Tightening the bounds by a margin (see the worked example) is a simple and effective countermeasure. Choose margins from measured model error or simulation under mismatch.

#### Fallback Ladder

```mermaid
flowchart LR
    NOM["Nominal MPC"] -->|"solve failed or deadline missed"| HOLD["Hold shifted plan"]
    HOLD -->|"solve succeeds"| NOM
    HOLD -->|"hold limit reached"| BKP["Backup controller"]
    BKP -->|"MPC healthy for M cycles"| NOM
    BKP -->|"backup invalid or fault"| STOP["Safe stop"]
    STOP -->|"operator reset and checks pass"| NOM
```

Design rules for the supervisor:

- Define the hold limit (how many cycles the stored plan may be followed) from how long the plan remains valid for the model and environment.
- The backup controller (for example a saturated LQR, PID, or braking law) should be simple, deterministic, and tested independently.
- Always apply an independent saturation and rate limiter after MPC and fallbacks. For safety-critical constraints, consider a separate safety filter (for example a control-barrier-function filter or velocity limiter) that does not depend on the optimizer.

---

### Reference Implementations

#### Python: Condensed Linear MPC with an OSQP-Style ADMM Solver

This self-contained implementation is used in the worked example. It shows the structure of a parametric QP controller: constant matrices (factorized once) and per-cycle updates of the linear cost and bounds. For production work, replace `AdmmQP` with a maintained solver adapter.

```python
import numpy as np
from scipy.linalg import expm, solve_discrete_are, cho_factor, cho_solve


def zoh(A, B, Ts):
    """Exact zero-order-hold discretization."""
    n, m = A.shape[0], B.shape[1]
    M = np.zeros((n + m, n + m)); M[:n, :n] = A; M[:n, n:] = B
    E = expm(M * Ts)
    return E[:n, :n], E[:n, n:]


class AdmmQP:
    """min 0.5 x'Hx + q'x  s.t.  lo <= A x <= hi  (OSQP-style ADMM, fixed rho).
    H and A are constant, so the Cholesky factorization is computed once."""

    def __init__(self, H, A, rho=10.0, sigma=1e-6, alpha=1.6):
        self.H, self.A, self.rho, self.sigma, self.alpha = H, A, rho, sigma, alpha
        self.fac = cho_factor(H + sigma * np.eye(H.shape[0]) + rho * A.T @ A)
        self.x = np.zeros(H.shape[0])
        self.z = np.zeros(A.shape[0])
        self.y = np.zeros(A.shape[0])

    def reset(self):
        self.x[:] = 0.0; self.z[:] = 0.0; self.y[:] = 0.0

    def solve(self, q, lo, hi, eps_abs=1e-4, eps_rel=1e-4, max_iter=2000):
        H, A, rho, sig, al = self.H, self.A, self.rho, self.sigma, self.alpha
        x, z, y = self.x, self.z, self.y
        for it in range(1, max_iter + 1):
            xt = cho_solve(self.fac, sig * x - q + A.T @ (rho * z - y))
            zt = A @ xt
            x = al * xt + (1 - al) * x
            zr = al * zt + (1 - al) * z
            z_new = np.clip(zr + y / rho, lo, hi)
            y = y + rho * (zr - z_new)
            z = z_new
            if it % 5 == 0:                       # residual check every 5 iterations
                Ax = A @ x
                rp = np.max(np.abs(Ax - z))
                rd = np.max(np.abs(H @ x + q + A.T @ y))
                ep = eps_abs + eps_rel * max(np.max(np.abs(Ax)), np.max(np.abs(z)))
                ed = eps_abs + eps_rel * max(np.max(np.abs(H @ x)),
                                             np.max(np.abs(A.T @ y)),
                                             np.max(np.abs(q)))
                if rp <= ep and rd <= ed:
                    break
        self.x, self.z, self.y = x, z, y
        return x.copy(), it


class LinearMPC:
    """Condensed MPC: input bounds |u| <= u_max and output bound |Cc x| <= c_max."""

    def __init__(self, Ad, Bd, Q, R, N, u_max, Cc, c_max, rho=10.0):
        n, m = Bd.shape
        P = solve_discrete_are(Ad, Bd, Q, R)                       # terminal cost
        self.n, self.m, self.N = n, m, N
        self.Phi = np.vstack([np.linalg.matrix_power(Ad, k) for k in range(1, N + 1)])
        self.Gam = np.zeros((N * n, N * m))
        for k in range(1, N + 1):
            for j in range(k):
                self.Gam[(k-1)*n:k*n, j*m:(j+1)*m] = np.linalg.matrix_power(Ad, k-1-j) @ Bd
        Qbar = np.zeros((N * n, N * n))
        for k in range(N - 1):
            Qbar[k*n:(k+1)*n, k*n:(k+1)*n] = Q
        Qbar[-n:, -n:] = P
        self.Qbar = Qbar
        H = self.Gam.T @ Qbar @ self.Gam + np.kron(np.eye(N), R)
        H = 0.5 * (H + H.T)
        Cbar = np.kron(np.eye(N), Cc)
        self.Phic, Gc = Cbar @ self.Phi, Cbar @ self.Gam
        self.A = np.vstack([np.eye(N * m), Gc])
        self.u_max, self.c_max = u_max, c_max
        self.qp = AdmmQP(H, self.A, rho)
        self.first = True

    def control(self, x0, x_ref, warm=True):
        q = self.Gam.T @ self.Qbar @ (self.Phi @ x0 - np.tile(x_ref, self.N))
        c0 = self.Phic @ x0
        lo = np.concatenate([-self.u_max * np.ones(self.N * self.m), -self.c_max - c0])
        hi = np.concatenate([ self.u_max * np.ones(self.N * self.m),  self.c_max - c0])
        if warm and not self.first:               # shift previous plan by one step
            U = self.qp.x
            U = np.concatenate([U[self.m:], U[-self.m:]])
            self.qp.x, self.qp.z = U, np.clip(self.A @ U, lo, hi)
        elif not warm:
            self.qp.reset()
        U, iters = self.qp.solve(q, lo, hi)
        self.first = False
        return float(np.clip(U[0], -self.u_max, self.u_max)), iters


# --- usage: servo with velocity limit, 15% plant-gain mismatch -------------
a, b, Ts = 5.0, 50.0, 0.02
Ac = np.array([[0.0, 1.0], [0.0, -a]])
Ad, Bd = zoh(Ac, np.array([[0.0], [b]]), Ts)                 # model used by MPC
Ad_t, Bd_t = zoh(Ac, np.array([[0.0], [1.15 * b]]), Ts)      # "true" plant

mpc = LinearMPC(Ad, Bd, Q=np.diag([100.0, 0.1]), R=np.array([[0.1]]), N=25,
                u_max=1.0, Cc=np.array([[0.0, 1.0]]), c_max=6.0, rho=10.0)
x = np.zeros(2)
for k in range(150):                                         # 3 s at 50 Hz
    u, iters = mpc.control(x, np.array([2.0, 0.0]))
    x = Ad_t @ x + (Bd_t * u).ravel()
```

#### C++17: Solver-Agnostic Runtime with Deadline Check and Fallback Ladder

```cpp
#include <Eigen/Dense>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <functional>

enum class SolveStatus { kSolved, kMaxIter, kInfeasible, kNumericalError };

struct QpResult {
  Eigen::VectorXd u_seq;                 // preallocated, size N (single input)
  SolveStatus status{SolveStatus::kNumericalError};
  int iterations{0};
};

// Adapter around OSQP, qpOASES, HPIPM, ... (constant H and A; per-cycle q, bounds).
class IQpSolver {
 public:
  virtual ~IQpSolver() = default;
  virtual void update(const Eigen::VectorXd& q, const Eigen::VectorXd& lo,
                      const Eigen::VectorXd& hi) = 0;
  virtual void warmStart(const Eigen::VectorXd& u_seq) = 0;
  virtual void solve(QpResult& out, int max_iter) = 0;
};

class MpcRuntime {
 public:
  enum class Mode { kNominal, kHoldPlan, kBackup, kSafeStop };

  using BuildFn  = std::function<void(const Eigen::VectorXd& x0, const Eigen::VectorXd& ref,
                                      Eigen::VectorXd& q, Eigen::VectorXd& lo, Eigen::VectorXd& hi)>;
  using BackupFn = std::function<double(const Eigen::VectorXd& x_hat, const Eigen::VectorXd& ref)>;

  MpcRuntime(IQpSolver& qp, BuildFn build, BackupFn backup, const Eigen::MatrixXd& Ad,
             const Eigen::VectorXd& Bd, int N, double u_min, double u_max,
             double budget_s, int max_iter, int max_hold, int max_backup)
      : qp_(qp), build_(std::move(build)), backup_(std::move(backup)), Ad_(Ad), Bd_(Bd),
        N_(N), u_min_(u_min), u_max_(u_max), budget_(budget_s), max_iter_(max_iter),
        max_hold_(max_hold), max_backup_(max_backup) {
    plan_  = Eigen::VectorXd::Zero(N);
    shift_ = Eigen::VectorXd::Zero(N);
    q_.resize(0); lo_.resize(0); hi_.resize(0);       // sized by build_ on first call
    res_.u_seq = Eigen::VectorXd::Zero(N);
  }

  double step(const Eigen::VectorXd& x_hat, const Eigen::VectorXd& ref) {
    using clock = std::chrono::steady_clock;
    const Eigen::VectorXd x0 = Ad_ * x_hat + Bd_ * u_prev_;     // predict over one step of delay

    build_(x0, ref, q_, lo_, hi_);
    qp_.update(q_, lo_, hi_);
    shift_.head(N_ - 1) = plan_.tail(N_ - 1);                   // shifted warm start
    shift_(N_ - 1) = plan_(N_ - 1);
    qp_.warmStart(shift_);

    const auto t0 = clock::now();
    qp_.solve(res_, max_iter_);
    const double dt = std::chrono::duration<double>(clock::now() - t0).count();

    const bool finite = res_.u_seq.allFinite();
    const bool usable = finite && dt <= budget_ &&
                        (res_.status == SolveStatus::kSolved || res_.status == SolveStatus::kMaxIter);
    double u = 0.0;
    if (usable) {
      plan_ = res_.u_seq; hold_idx_ = 0; backup_cnt_ = 0; mode_ = Mode::kNominal;
      u = plan_(0);
    } else if (mode_ != Mode::kSafeStop && ++hold_idx_ < std::min(max_hold_, N_) &&
               mode_ != Mode::kBackup) {
      mode_ = Mode::kHoldPlan; u = plan_(hold_idx_);            // follow last good plan
    } else if (mode_ != Mode::kSafeStop && backup_cnt_ < max_backup_) {
      mode_ = Mode::kBackup; ++backup_cnt_; u = backup_(x_hat, ref);
    } else {
      mode_ = Mode::kSafeStop; u = 0.0;                         // application-specific safe command
    }
    if (!std::isfinite(u)) { mode_ = Mode::kSafeStop; u = 0.0; }
    u_prev_ = std::clamp(u, u_min_, u_max_);
    return u_prev_;
  }

  Mode mode() const { return mode_; }

 private:
  IQpSolver& qp_; BuildFn build_; BackupFn backup_;
  Eigen::MatrixXd Ad_; Eigen::VectorXd Bd_;
  int N_; double u_min_, u_max_, budget_; int max_iter_, max_hold_, max_backup_;
  Eigen::VectorXd plan_, shift_, q_, lo_, hi_; QpResult res_;
  double u_prev_{0.0}; int hold_idx_{0}, backup_cnt_{0}; Mode mode_{Mode::kNominal};
};
```

Notes on the C++ runtime:

- Single-input scalar form for clarity; generalize by indexing blocks of size $m$.
- The deadline check here is post-hoc. For hard guarantees, enforce time limits inside the solver (iteration caps, timeouts) or run the solver in a separate real-time thread with a watchdog.
- Recovery from `kBackup` and `kSafeStop` back to nominal should require several consecutive healthy solves and any application-specific checks; add that logic to the supervisor.

#### Nonlinear MPC Sketch with acados and CasADi

The following shows the overall shape of a generated-code NMPC for a unicycle robot. [Unverified] Option and attribute names change between acados versions, so treat this as a structural sketch and confirm each call against the documentation for the installed release.

```python
import numpy as np
import casadi as ca
from scipy.linalg import block_diag
from acados_template import AcadosModel, AcadosOcp, AcadosOcpSolver

# Model: states [px, py, yaw], inputs [v, w]
x = ca.SX.sym("x", 3); u = ca.SX.sym("u", 2); xdot = ca.SX.sym("xdot", 3)
f = ca.vertcat(u[0] * ca.cos(x[2]), u[0] * ca.sin(x[2]), u[1])

model = AcadosModel()
model.name = "unicycle"
model.x, model.u, model.xdot = x, u, xdot
model.f_expl_expr = f
model.f_impl_expr = xdot - f
model.cost_y_expr = ca.vertcat(x, u)
model.cost_y_expr_e = x

N, Tf = 30, 1.5
ocp = AcadosOcp()
ocp.model = model
ocp.solver_options.N_horizon = N
ocp.solver_options.tf = Tf
ocp.cost.cost_type = "NONLINEAR_LS"
ocp.cost.cost_type_e = "NONLINEAR_LS"
ocp.cost.W = block_diag(np.diag([10.0, 10.0, 1.0]), np.diag([0.1, 0.1]))
ocp.cost.W_e = np.diag([50.0, 50.0, 5.0])
ocp.cost.yref = np.zeros(5)
ocp.cost.yref_e = np.zeros(3)

ocp.constraints.idxbu = np.array([0, 1])
ocp.constraints.lbu = np.array([-0.5, -1.5])
ocp.constraints.ubu = np.array([ 1.0,  1.5])
ocp.constraints.x0 = np.zeros(3)

ocp.solver_options.nlp_solver_type = "SQP_RTI"
ocp.solver_options.qp_solver = "PARTIAL_CONDENSING_HPIPM"
ocp.solver_options.hessian_approx = "GAUSS_NEWTON"
ocp.solver_options.integrator_type = "ERK"

solver = AcadosOcpSolver(ocp)                       # generates and compiles C code

def mpc_step(x_hat, y_refs, yref_e):
    solver.set(0, "lbx", x_hat); solver.set(0, "ubx", x_hat)   # fix initial state
    for i in range(N):
        solver.set(i, "yref", y_refs[i])
    solver.set(N, "yref", yref_e)
    status = solver.solve()                          # one RTI iteration
    return solver.get(0, "u"), status
```

---

### Worked Example: Velocity-Constrained Servo

**Example**

The plant is a normalized position servo with states $x = [\theta,\;\omega]^T$, command $u \in [-1, 1]$:

$$A = \begin{bmatrix} 0 & 1 \\ 0 & -5 \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ 50 \end{bmatrix}$$

- Sample period $T_s = 20\ \text{ms}$, horizon $N = 25$ (0.5 s), exact ZOH discretization.
- Cost: $Q = \text{diag}(100,\; 0.1)$, $R = 0.1$, terminal weight from the Riccati equation.
- Constraints: $\lvert u\rvert \le 1$ and velocity $\lvert\omega\rvert \le 6$ rad/s on predicted states $1,\dots,N$. With full command, the unconstrained steady-state velocity would be $b/a = 10$ rad/s, so the velocity limit is active during the move.
- True plant has 15% higher input gain than the model.
- Scenario: reference step of 2 rad from rest, 3 s simulation, no sensor noise.
- Baseline: the unconstrained LQR gain from the same Riccati solution, with the command clipped to $\pm 1$.

QP size: 25 variables and 50 constraint rows; condition number of $H$ is about 3840.

**Output**

*Solver validation* at an operating point ($x_0 = [0.5, 3.0]$, $r = 2$), solved to tight tolerance ($10^{-6}$, $\rho = 10$) against SciPy's SLSQP:

| Quantity | Value |
| --- | --- |
| ADMM iterations | 290 |
| Objective (ADMM) | −1103.14131 |
| Objective (SLSQP) | −1103.14133 |
| Max difference in input sequence | 1.8e-3 |

*Closed-loop results* (tolerances $10^{-4}$, $\rho = 10$; overshoot is relative to the 2 rad step; "steps with $\omega > 6$" counts samples with $\omega > 6.001$ rad/s; settling is the first time the output stays within 2%):

| Controller | Overshoot | 2% settling | Peak $\omega$ (rad/s) | Steps with $\omega > 6$ | Steps with command at limit |
| --- | --- | --- | --- | --- | --- |
| Unconstrained LQR, command clipped | 4.94% | 0.46 s | 8.664 | 9 | 21 |
| MPC, cold start each cycle | about 0% | 0.42 s | 6.114 | 10 | 9 |
| MPC, warm start (shifted plan) | about 0% | 0.40 s | 6.114 | 10 | 8 |
| MPC, warm start, velocity bound tightened to 5.5 | about 0% | 0.42 s | 5.621 | 0 | 7 |

Interpretation:

- The clipped LQR respects only the input limit and reaches 8.7 rad/s. MPC keeps the velocity close to its limit.
- With the 15% gain mismatch, the nominal-bound MPC peaks at 6.114 rad/s, slightly above the 6 rad/s limit even though the model-based plan satisfies it. Tightening the planning bound to 5.5 rad/s keeps the real peak at 5.621 rad/s, below 6.

*Iteration counts* (ADMM, tolerance $10^{-4}$, checked every 5 iterations; the first solve is the same cold start in both runs, 135 iterations at $\rho = 10$):

| Statistic | Cold start | Warm start |
| --- | --- | --- |
| Mean iterations, steps 1–24 (large moves) | 102.1 | 46.2 |
| Max iterations, steps 1–24 | 200 | 100 |
| Mean iterations, all steps after the first | 22.6 | 12.6 |
| Max iterations, all steps after the first | 200 | 100 |

*Sensitivity to the ADMM penalty $\rho$* (cold first solve, capped at 2000 iterations; mean iterations over steps 1–24 for cold vs. warm):

| $\rho$ | First solve (iterations) | Mean, steps 1–24: cold | Mean, steps 1–24: warm |
| --- | --- | --- | --- |
| 0.1 | 2000 (cap reached) | 511.2 | 573.8 |
| 1 | 1305 | 124.6 | 131.9 |
| 10 | 135 | 102.1 | 46.2 |
| 30 | 205 | 292.9 | 80.4 |

Observations:

- Warm starting roughly halved iterations at a well-chosen $\rho$ but gave no benefit at poor values. Fixed-$\rho$ ADMM is sensitive to this parameter, which is why production solvers adapt it.
- After the reference is reached, the solution is near zero, so even a cold start is already close to the answer. Report iteration statistics separately for transients, not only run averages.
- Results come from a hand-written Python solver on one scenario. They illustrate trends, not the speed or iteration counts of any particular production solver. Wall-clock times from a desktop Python run are not representative of embedded hardware and are not reported.

---

### Integration with ROS 2

| Aspect | Guidance |
| --- | --- |
| Process layout | Run MPC either inside a controller plugin (when it fits the controller manager's cycle budget) or in a separate node/thread that publishes plans consumed by a fast controller |
| Timing | Use timestamps from the sensor to the command; apply latency compensation using the measured message and compute delays |
| Real-time safety | Preallocate everything; avoid dynamic allocation, blocking calls, logging and message construction in the solve path; hand off results through real-time-safe buffers |
| Parameters | Expose weights, bounds, horizon and tolerances as validated parameters. Changes to dimensions or matrices should trigger a controlled reconfiguration, not an in-loop change |
| Plan interface | Publish the predicted state and input trajectory with a time base so downstream controllers and visualization can use it |
| Lifecycle | Initialize the warm start from the current state on activation; reset on deactivation or fault |
| Diagnostics | Publish solve time, iterations, status and constraint-activity flags for monitoring and replay |

[Unverified] Specific controller base-class method names, chaining interfaces and executor behaviors differ between ROS 2 distributions; confirm them against the documentation for your release.

---

### Validation and Testing Checklist

1. **Model fidelity.** Compare model predictions to logged robot data across the operating range, including actuator limits and delays.
2. **Formulation tests.** Check that stacked matrices match step-by-step simulation, that the terminal cost solves the Riccati equation, and that constraints are active when expected.
3. **Solver cross-check.** Compare outputs against a reference solver on randomized parameters (initial states, references). Track objective gaps and constraint violations.
4. **Closed-loop simulation.** Include noise, delay, model mismatch (±10–30% typical starting range), disturbances and actuator rate limits.
5. **Constraint tests.** Verify that the real system respects safety-critical limits under mismatch; tune tightening margins accordingly.
6. **Infeasibility tests.** Start outside the feasible set; command unreachable references; confirm behavior is predictable and the fallback ladder triggers.
7. **Timing tests.** Measure worst-case solve time under cold starts and near-degenerate problems on the target hardware, with load from other threads.
8. **Fault injection.** Inject NaN/Inf states, stale timestamps, dropped sensor samples and solver failures.
9. **Regression tests.** Store golden closed-loop traces and compare after every solver, compiler or model change.
10. **Numerics tests.** Run single-precision builds against double-precision references; test long-duration stability and absence of drift in warm-started states.
11. **Mode-transition tests.** Check command continuity when switching between nominal, hold, backup and safe-stop modes.

---

### Common Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| No time budget or iteration cap | Deadline misses, jitter, stale commands | Cap iterations; monitor solve time; fallback on overrun |
| Cold starts every cycle | High iteration counts during transients | Warm start from the shifted plan |
| Using the unsaturated command to predict the next state | Wrong state prediction during saturation | Predict with the applied (clipped) command |
| Hard constraints on the current state | Infeasible QP after a disturbance | Constrain only future states, or use slack variables |
| Ignoring model mismatch at constraints | Real state exceeds limits although plan satisfies them | Constraint tightening validated under mismatch |
| Poorly scaled problem | Slow convergence, inaccurate solutions | Normalize variables; check conditioning |
| Untuned or fixed solver penalty parameters | Highly variable iteration counts | Tune or adapt (for example $\rho$ in ADMM solvers); test on transients |
| Using solver output without post-checks | Rare NaNs or bound violations reach the actuators | Check finiteness, bounds and status; clip |
| Dynamic allocation in the loop | Latency spikes | Preallocate or generate code |
| Recomputing factorizations every cycle | Unnecessary cost | Update only changing data (linear cost, bounds) |
| Evaluating only average timing | Intermittent overruns in the field | Measure worst-case timing across scenarios |
| Upgrading solver versions without regression tests | Changed defaults or settings | Pin versions; compare traces after upgrade |

---

**Conclusion**

Model predictive control software is a feedback controller built around an optimizer, so its quality depends as much on engineering around the solver as on the formulation. Fix the model and constraint structure so that only small, well-defined data changes each cycle. Warm start every solve, bound the time and iterations, and check every result before it reaches an actuator. Surround the optimizer with an estimator, latency compensation, constraint tightening and a tested fallback ladder. Validate the closed loop under noise, delay, mismatch and infeasible conditions on the target hardware, using worst-case timing rather than averages.

**Related Topics**

- Nonlinear MPC and real-time iteration schemes in depth
- Moving-horizon estimation and Kalman-filter-based state and disturbance estimation
- Explicit (multi-parametric) MPC for small embedded problems
- Robust and tube MPC; stochastic MPC
- Terminal sets, recursive feasibility and stability analysis
- Control barrier functions and safety filters
- Whole-body and legged-robot MPC with rigid-body dynamics libraries
- Model predictive path integral (MPPI) control and sampling-based MPC
- Learning-based and approximate MPC (policy distillation, learned models)
- Optimization solver internals: ADMM, interior-point and active-set methods
- Code generation and embedded deployment of optimization solvers
- Real-time scheduling, WCET analysis and latency budgeting
- Reference governors and trajectory generation under constraints
- ros2_control controller design and real-time-safe messaging