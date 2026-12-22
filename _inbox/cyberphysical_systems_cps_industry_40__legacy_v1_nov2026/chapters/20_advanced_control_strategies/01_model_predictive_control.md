## Model Predictive Control


### Overview

**Model Predictive Control (MPC)**, also called receding-horizon control, computes the control action at every sampling instant by solving a finite-horizon optimal control problem. It uses an explicit dynamic model to predict future behavior, minimizes a cost over the prediction window subject to input, state, and output constraints, applies only the **first** element of the optimal input sequence, and then repeats the whole procedure at the next sample using fresh measurements.

Its defining strengths are:

- **Native constraint handling**: actuator limits, rate limits, safety envelopes, and quality bounds are part of the optimization, not afterthoughts.
- **Multivariable coordination**: coupled inputs and outputs are handled in one formulation without decoupling design.
- **Preview**: known future references and measured disturbances can be used ahead of time.
- **Explicit performance trade-offs**: tracking error, energy, and actuator wear are balanced through cost weights.

Its main costs are the need for a reasonably accurate model and the requirement to solve an optimization problem within every sampling period. In Cyber-Physical Systems (CPS) and Industry 4.0 architectures, MPC typically occupies the supervisory or advanced-regulatory layer (running on an industrial PC, edge node, or a capable PLC/embedded target), often commanding setpoints to fast low-level loops, although embedded MPC at kilohertz rates is also practiced on microcontrollers and FPGAs for drives and power converters.

### Receding-Horizon Principle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 310" width="720" height="310" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">Receding Horizon Prediction (svg_diagram)</text>
<line x1="50" y1="150" x2="690" y2="150" stroke="#333" />
<line x1="50" y1="35" x2="50" y2="150" stroke="#333" />
<text x="20" y="95" transform="rotate(-90 20 95)" text-anchor="middle">output y</text>
<line x1="50" y1="48" x2="690" y2="48" stroke="#b00020" stroke-dasharray="2,4" />
<text x="680" y="43" text-anchor="end" fill="#b00020" font-size="11">output limit</text>
<line x1="50" y1="70" x2="690" y2="70" stroke="#2f7d32" stroke-dasharray="6,4" />
<text x="680" y="65" text-anchor="end" fill="#2f7d32" font-size="11">reference r</text>
<path d="M 60 140 C 140 135 220 112 340 96" stroke="#1f5fa8" stroke-width="2.5" fill="none" />
<path d="M 340 96 C 420 82 490 73 640 70" stroke="#a87a1f" stroke-width="2.5" stroke-dasharray="7,4" fill="none" />
<circle cx="340" cy="96" r="4" fill="#1f5fa8" />
<text x="200" y="128" fill="#1f5fa8">past outputs</text>
<text x="470" y="100" fill="#a87a1f">predicted outputs</text>
<line x1="340" y1="35" x2="340" y2="290" stroke="#555" stroke-dasharray="4,3" />
<line x1="640" y1="150" x2="640" y2="290" stroke="#555" stroke-dasharray="4,3" />
<text x="340" y="305" text-anchor="middle">now (k)</text>
<text x="640" y="305" text-anchor="middle">k+N</text>
<line x1="50" y1="280" x2="690" y2="280" stroke="#333" />
<line x1="50" y1="165" x2="50" y2="280" stroke="#333" />
<text x="20" y="225" transform="rotate(-90 20 225)" text-anchor="middle">input u</text>
<line x1="50" y1="180" x2="690" y2="180" stroke="#b00020" stroke-dasharray="2,4" />
<text x="680" y="175" text-anchor="end" fill="#b00020" font-size="11">input limit</text>
<path d="M 60 255 H 110 V 240 H 160 V 228 H 210 V 218 H 260 V 212 H 340" stroke="#1f5fa8" stroke-width="2.5" fill="none" />
<path d="M 340 212 H 390 V 218 H 440 V 228 H 490 V 238 H 540 V 244 H 590 V 247 H 640" stroke="#a87a1f" stroke-width="2.5" stroke-dasharray="7,4" fill="none" />
<text x="390" y="200" fill="#a87a1f" font-size="11">planned input sequence (only first move applied)</text>
<line x1="345" y1="270" x2="635" y2="270" stroke="#555" />
<polygon points="635,270 627,266 627,274" fill="#555" />
<text x="490" y="266" text-anchor="middle" font-size="11">prediction horizon N</text>
</svg>

```mermaid
flowchart TD
    A[Measure outputs y at sample k] --> B[State estimator: Kalman filter or MHE]
    B --> C[Target calculation: steady-state x_s and u_s]
    C --> D[Build optimization problem from model, cost, constraints]
    D --> E[Solve QP or NLP over horizon N, warm-started]
    E --> F{Solution found within time budget?}
    F -- yes --> G[Take first input u_0 of optimal sequence]
    F -- no --> H[Fallback: shifted previous plan or backup controller]
    G --> I[Apply u to actuators via ZOH]
    H --> I
    I --> J[Plant evolves during one sampling period]
    J --> K[Shift horizon: k becomes k+1]
    K --> A
```

### Problem Formulation

#### Prediction Model

For a discrete-time linear time-invariant (LTI) plant (obtained, for example, by zero-order-hold discretization of a continuous model at sampling period $T_s$):

$$x_{k+1} = A x_k + B u_k,\qquad y_k = C x_k$$

where $x\in\mathbb{R}^{n_x}$ is the state, $u\in\mathbb{R}^{n_u}$ the input, and $y\in\mathbb{R}^{n_y}$ the output. The notation $x_{i|k}$ denotes the prediction of $x_{k+i}$ made at time $k$.

#### Finite-Horizon Optimal Control Problem

At each time $k$, with measured or estimated state $x_k$, solve

$$\min_{u_{0|k},\dots,u_{N-1|k}}\;\; x_{N|k}^\top P\,x_{N|k} + \sum_{i=0}^{N-1}\Big( x_{i|k}^\top Q\,x_{i|k} + u_{i|k}^\top R\,u_{i|k}\Big)$$

subject to

$$x_{0|k}=x_k,\qquad x_{i+1|k}=A x_{i|k}+B u_{i|k},$$



$$u_{\min}\le u_{i|k}\le u_{\max},\qquad x_{\min}\le x_{i|k}\le x_{\max},\qquad x_{N|k}\in\mathcal{X}_f$$

The weights satisfy $Q\succeq 0$, $R\succ 0$, and $P\succeq 0$ is the terminal weight; $\mathcal{X}_f$ is the terminal constraint set. Let $U^\star_k=\{u^\star_{0|k},\dots,u^\star_{N-1|k}\}$ be the minimizer. The controller applies

$$u_k = u^\star_{0|k}$$

and discards the remaining moves (they serve as a warm start for the next problem).

**Tracking formulation.** For reference tracking, replace $x$ and $u$ in the cost by deviations from steady-state targets $(x_s,u_s)$, which satisfy $(I-A)x_s = Bu_s$ and $Cx_s = r$ (when a solution exists).

**Rate-of-change penalty (move suppression).** Often the cost includes $\Delta u_{i|k}^\top S\,\Delta u_{i|k}$ with $\Delta u_{i|k}=u_{i|k}-u_{i-1|k}$ to limit actuator wear; rate constraints $\Delta u_{\min}\le\Delta u\le\Delta u_{\max}$ are common.

#### Condensed (Dense) Quadratic Program

Stack the predicted states $X=[x_{1|k}^\top\;\cdots\;x_{N|k}^\top]^\top$ and the inputs $U=[u_{0|k}^\top\;\cdots\;u_{N-1|k}^\top]^\top$. Then

$$X=\Phi\,x_k+\Gamma\,U,\qquad \Phi=\begin{bmatrix}A\\A^2\\\vdots\\A^N\end{bmatrix},\quad \Gamma=\begin{bmatrix}B&0&\cdots&0\\AB&B&\cdots&0\\\vdots&&\ddots&\\A^{N-1}B&A^{N-2}B&\cdots&B\end{bmatrix}$$

With $\bar Q=\mathrm{blkdiag}(Q,\dots,Q,P)$ and $\bar R=\mathrm{blkdiag}(R,\dots,R)$, the problem becomes the standard QP

$$\min_U\;\tfrac12 U^\top H\,U + f^\top U,\qquad H=2(\Gamma^\top\bar Q\,\Gamma+\bar R),\quad f=2\,\Gamma^\top\bar Q\,\Phi\,x_k$$

subject to linear inequality constraints, for example

$$u_{\min}\le U\le u_{\max},\qquad \begin{bmatrix}\Gamma\\-\Gamma\end{bmatrix}U\le\begin{bmatrix}x_{\max}-\Phi x_k\\-x_{\min}+\Phi x_k\end{bmatrix}$$

The Hessian $H$ is constant for a fixed model and horizon; only $f$ and the constraint right-hand sides depend on $x_k$. This structure is what makes precomputation, warm starting, and code generation effective.

#### Worked Example (scalar, one-step horizon)

Plant $x_{k+1}=x_k+u_k$, cost weights $Q=1$, $R=1$, terminal weight $P=1$, horizon $N=1$. The cost is $J=x^2+u^2+P(x+u)^2$, whose minimizer is found from $2u+2P(x+u)=0$:

$$u^\star=-\frac{P}{1+P}\,x=-0.5\,x$$

With an input constraint $|u|\le 0.3$ and $x=2$, the unconstrained solution $u=-1$ violates the limit. Because $J$ is a convex quadratic in the scalar $u$, the constrained optimum is the clipped value $u^\star=-0.3$, giving $x_{k+1}=1.7$. For larger horizons and multiple inputs, the constrained solution is no longer a simple clip of the unconstrained one, which is why a QP solver is needed.

**Key Points**

- Only $f$ and the constraint bounds change online in linear MPC with fixed weights; $H$ and its factorizations can be computed offline.
- Constraints make the control law nonlinear (piecewise affine for linear models) even though the model is linear.
- Cost weights, horizon length, and constraint softness are the primary tuning parameters.

### Stability and Feasibility

A finite horizon does not guarantee closed-loop stability by itself. The classical remedy is a choice of **terminal ingredients**:

1. A local stabilizing feedback $u=Kx$ (commonly the LQR gain for $(A,B,Q,R)$).
2. A terminal weight $P$ satisfying the Lyapunov-type inequality, for $A_K=A+BK$,



   $$A_K^\top P A_K - P \preceq -(Q+K^\top R K)$$

   (the discrete algebraic Riccati equation (DARE) solution is a standard choice, which equals the infinite-horizon unconstrained LQR cost).
3. A terminal set $\mathcal{X}_f$ that is positively invariant under $u=Kx$ and in which all input and state constraints hold.

Under these conditions, and if the optimization is feasible at the initial state, the optimal cost $J^\star(x)$ serves as a Lyapunov function: it decreases along closed-loop trajectories by at least the stage cost, and feasibility is **recursive** (feasible at $k$ implies feasible at $k+1$ in the nominal, disturbance-free case). Practical notes:

- Very long horizons can approximate the same effect without an explicit terminal set, but without proof of stability for the chosen horizon [Inference: the required length is problem dependent].
- Feasibility guarantees are nominal; model error, disturbances, and measurement noise can still cause infeasibility, so production implementations use **soft constraints** (slack variables with large penalties) on state or output limits while keeping physical input limits hard.
- Hard constraints on outputs under a disturbance may be infeasible regardless of the control action, which is another reason to soften them.

### Closed-Form and Explicit Solutions

- **Unconstrained case:** the minimizer is $U^\star=-H^{-1}f$, a linear function of $x_k$; the first block row gives a constant feedback gain $u_k=-K_{mpc}x_k$. With a terminal weight from the DARE, this equals the LQR gain.
- **Explicit MPC (multiparametric QP):** the constrained solution is a **piecewise-affine** function of $x_k$ over a partition of the state space into polyhedral regions. Online evaluation reduces to point location (finding the active region) plus an affine function, which gives very fast and predictable execution. The number of regions can grow rapidly with horizon, constraint count, and state dimension, so it is practical mainly for low-order problems (a few states and short horizons) [Inference: practical limits depend on memory and the point-location method used].

### Offset-Free Tracking and Disturbance Handling

Model mismatch and unmeasured disturbances produce steady-state offset unless addressed. The standard approach augments the model with a constant disturbance estimate:

$$\begin{aligned} x_{k+1}&=Ax_k+Bu_k+B_d d_k\\ d_{k+1}&=d_k\\ y_k&=Cx_k+C_d d_k\end{aligned}$$

A **state estimator** (a Kalman filter, which is the minimum-variance linear estimator for linear Gaussian models, or moving horizon estimation (MHE), which handles constraints and nonlinearities) estimates both $x_k$ and $d_k$. The steady-state **target calculation** then solves for $(x_s,u_s)$ that meet the reference given the estimated disturbance. Offset-free behavior requires the augmented system to be detectable and the number of integrating disturbances not to exceed the number of measured outputs.

An alternative is the **velocity (incremental) form**, in which the decision variable is $\Delta u$ and the model includes the previous input as a state, which provides integral action implicitly.

**Important implementation rule:** the estimator must be fed the input that was **actually applied** to the plant (after saturation, rate limiting, or overrides). Feeding it the unconstrained command makes the estimate diverge from reality, which is the MPC analogue of integrator windup.

### Nonlinear MPC

For nonlinear dynamics $x_{k+1}=f(x_k,u_k)$ (or continuous-time $\dot x=f(x,u)$), the optimization is a **nonlinear program (NLP)**, generally nonconvex. Common transcription methods:

| Method | Idea | Properties |
| --- | --- | --- |
| Single shooting | Only $U$ as variables; states by forward simulation | Small problem, but poor conditioning for unstable or long-horizon systems |
| Multiple shooting | States at node points are variables with continuity constraints | Better numerical behavior, sparse structure, parallelizable |
| Direct collocation | States and polynomial coefficients as variables | Very sparse, accurate for stiff dynamics, larger problem |

Typical solution strategies include sequential quadratic programming (SQP) and interior-point methods. For real-time use, the **Real-Time Iteration (RTI)** scheme performs a single SQP iteration per sampling period, split into a preparation phase (linearization and condensing, done before the new measurement arrives) and a short feedback phase (one QP solve with the new state), so that the feedback delay is small. Warm starting from the shifted previous solution is essential. Established open-source toolchains include CasADi (symbolic and automatic differentiation), acados (embedded NMPC with RTI and code generation), and do-mpc; their features and license terms should be checked for the version in use.

### MPC Variants

| Variant | Purpose | Core Idea |
| --- | --- | --- |
| **Robust MPC** | Guaranteed constraint satisfaction under bounded uncertainty | Min-max formulations or **tube MPC**: a nominal trajectory plus an ancillary feedback keeps the true state within a tube; constraints are tightened by the tube size |
| **Stochastic MPC** | Probabilistic uncertainty | Chance constraints, e.g. $\Pr(x\in\mathcal{X})\ge 1-\epsilon$, often reformulated using the uncertainty's mean and covariance |
| **Economic MPC** | Optimize cost directly instead of tracking | Stage cost is an economic objective (energy, throughput, profit); stability analysis uses dissipativity |
| **Distributed / decentralized MPC** | Large interconnected systems | Local MPCs coordinate through shared variables or prices (e.g., ADMM, dual decomposition) |
| **Hybrid / mixed-integer MPC** | Discrete decisions, logic, piecewise dynamics | Mixed-integer QP/NLP; computationally heavy, so horizons are kept short |
| **Finite-control-set MPC (FCS-MPC)** | Power converters and drives | Enumerate the finite set of converter switching states, predict, and select the one minimizing the cost; no modulator needed |
| **Learning-based / data-driven MPC** | Imperfect or unknown models | Learned or identified models (Gaussian processes, neural networks) or direct data-driven methods such as DeePC, with safety layers for constraints |
| **Multi-rate / blocking MPC** | Reduce problem size | Coarser input parameterization (move blocking) or non-uniform sampling along the horizon |

### Tuning Guidelines

These are common heuristics, not guarantees; validate by simulation on the specific plant.

- **Sampling period $T_s$:** fast enough to capture the dominant dynamics, commonly about 10 to 20 samples over the closed-loop rise time, and slow enough that the solver finishes with margin.
- **Prediction horizon $N$:** long enough to cover the plant's settling time or to "see" the consequences of an input move, including any dead time (the horizon must exceed the delay in samples).
- **Control horizon $N_u<N$:** holding inputs constant beyond $N_u$ reduces problem size and smooths the response; $N_u$ of a few moves is common in process applications.
- **Weights $Q$, $R$, $S$:** scale variables to comparable magnitudes first (normalization); increase $R$ or $S$ for smoother, less aggressive action; increase $Q$ on critical outputs.
- **Terminal weight:** use the DARE solution as a starting point.
- **Constraint softening:** slack penalties much larger than the primary weights so constraints are violated only when infeasible otherwise.
- **Disturbance model:** tune the estimator's noise covariances to set the speed of disturbance rejection, which is separate from the regulator weights.

### Implementation

#### Software Example: Constrained MPC in Python

An illustrative closed-loop simulation of a double integrator (position and velocity) with input and velocity constraints, using `cvxpy` with the OSQP solver. Parameters are examples; the code omits an explicit terminal set (it uses only the DARE terminal weight), so it does not carry a formal stability proof.

```python
import numpy as np
import cvxpy as cp
from scipy.linalg import solve_discrete_are

Ts = 0.1
A = np.array([[1.0, Ts], [0.0, 1.0]])
B = np.array([[0.5 * Ts**2], [Ts]])
Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])
N = 20
u_max, v_max = 1.0, 1.5

P = solve_discrete_are(A, B, Q, R)
P = 0.5 * (P + P.T)                      # enforce symmetry

x = cp.Variable((2, N + 1))
u = cp.Variable((1, N))
x0 = cp.Parameter(2)

cost = cp.quad_form(x[:, N], P)
cons = [x[:, 0] == x0]
for k in range(N):
    cost += cp.quad_form(x[:, k], Q) + cp.quad_form(u[:, k], R)
    cons += [x[:, k + 1] == A @ x[:, k] + B @ u[:, k],
             cp.abs(u[0, k]) <= u_max,
             cp.abs(x[1, k]) <= v_max]
prob = cp.Problem(cp.Minimize(cost), cons)

xs = np.array([5.0, 0.0])                # start 5 units from the target, at rest
history = [xs.copy()]
for t in range(60):
    x0.value = xs
    prob.solve(solver=cp.OSQP, warm_start=True)
    u0 = float(u[0, 0].value)            # apply only the first move
    xs = A @ xs + B.flatten() * u0       # plant (here equal to the model)
    history.append(xs.copy())
```

Because the plant equals the model and there is no disturbance, this example demonstrates constraint handling and the receding-horizon mechanism only; to test robustness, simulate with a perturbed plant and add the disturbance estimator described above.

#### Embedded Example: Fixed-Iteration Box-Constrained Solver (C)

For microcontroller targets with only **input box constraints**, a projected fast gradient method (Nesterov acceleration) on the condensed QP gives a bounded execution time. $H$, $F$ (with $f=Fx$), and $L_{inv}=1/\lambda_{\max}(H)$ are precomputed offline.

```c
#include <math.h>

#define NX 2
#define NU 1
#define N  10
#define NV (NU * N)

extern const float H[NV][NV];     /* condensed Hessian, precomputed          */
extern const float F[NV][NX];     /* gradient map: f = F * x                 */
extern const float L_INV;         /* 1 / lambda_max(H), precomputed          */
extern const float U_LO, U_HI;    /* input bounds                            */

static float U[NV];               /* warm-started decision vector            */

static inline float clampf(float v, float lo, float hi)
{
    return (v < lo) ? lo : (v > hi) ? hi : v;
}

void mpc_solve(const float x[NX], float u_out[NU], int iters)
{
    float f[NV], y[NV], g[NV], U_prev[NV];

    for (int i = 0; i < NV; i++) {                 /* f = F * x               */
        f[i] = 0.0f;
        for (int j = 0; j < NX; j++) f[i] += F[i][j] * x[j];
    }

    for (int i = 0; i < NV - NU; i++)              /* shift warm start; the   */
        U[i] = U[i + NU];                          /* last block is repeated  */

    for (int i = 0; i < NV; i++) y[i] = U[i];
    float theta = 1.0f;

    for (int k = 0; k < iters; k++) {              /* fixed iteration count   */
        for (int i = 0; i < NV; i++) {             /* g = H*y + f             */
            g[i] = f[i];
            for (int j = 0; j < NV; j++) g[i] += H[i][j] * y[j];
        }
        for (int i = 0; i < NV; i++) {
            U_prev[i] = U[i];
            U[i] = clampf(y[i] - L_INV * g[i], U_LO, U_HI);  /* projection  */
        }
        float theta_next = 0.5f * (1.0f + sqrtf(1.0f + 4.0f * theta * theta));
        float beta = (theta - 1.0f) / theta_next;
        for (int i = 0; i < NV; i++) y[i] = U[i] + beta * (U[i] - U_prev[i]);
        theta = theta_next;
    }

    for (int i = 0; i < NU; i++) u_out[i] = U[i];  /* apply first move only   */
}
```

**Notes on this pattern**

- The projection keeps every iterate inside the input bounds, so the applied command is always feasible with respect to those bounds, even if the iteration count is too low to converge.
- A fixed iteration count gives deterministic execution time, but the solution is only approximately optimal; closed-loop stability under early termination should be verified by simulation or inexact-MPC analysis rather than assumed.
- State constraints are not handled here; options include softening them via penalties, using an augmented-Lagrangian or ADMM-based solver, or switching to a general QP solver.

#### Solver Landscape

| Solver / Tool | Algorithm Family | Typical Use |
| --- | --- | --- |
| OSQP | Operator splitting (ADMM) | Embedded and general QP; code generation available |
| qpOASES | Online active set | Small to medium dense QPs, strong warm-start behavior |
| HPIPM / HPMPC | Structure-exploiting interior point | Sparse MPC-structured QPs, very fast |
| CVXGEN | Code-generated interior point | Small problems with fixed structure |
| acados | SQP-RTI with embedded QP solvers | Embedded nonlinear MPC |
| CasADi + IPOPT | Interior-point NLP | Offline and prototyping NMPC |
| Commercial toolchains | Various | Certified code generation, industrial support |

Availability, licensing, and performance vary by version and platform; benchmark on the actual target.

### Real-Time and Platform Considerations

**Computational cost.** A dense condensed QP has $n_u N$ decision variables, and each interior-point iteration costs on the order of $(n_u N)^3$; a sparse (non-condensed) formulation with a structure-exploiting solver scales roughly linearly in $N$ (about $N(n_x+n_u)^3$ per iteration). For short horizons on small systems the condensed form is often faster; for long horizons the sparse form wins [Inference: the crossover depends on problem size and solver].

**Computation delay compensation.** The solve takes time $\tau_c$ after the measurement. To avoid acting on stale information, predict the state one step ahead using the model and the input already being applied, then solve for the next period:

$$\hat{x}_{k+1|k}=A\,x_k+B\,u_{k-1\text{ (applied)}}$$

The newly computed input is applied at the next sample instant, so the computation delay becomes a known one-sample delay already included in the prediction.

**Timing safety.**

- Bound the solver's worst-case execution time (fixed iteration counts, iteration limits, or explicit MPC).
- Provide a **fallback** if the solver does not finish in time or reports infeasibility: apply the shifted tail of the previous plan, a precomputed unconstrained or LQR gain, or a safe-state action.
- Use a watchdog for the optimization task and monitor its execution-time statistics, since jitter in the computation-to-actuation instant erodes performance (see the timing-jitter effects on sampled-data loops).
- Use static memory allocation and avoid dynamic allocation or unbounded loops in embedded solvers.

**PLC and industrial-controller deployment.**

- Small MPCs (explicit laws, unconstrained gains, or fixed-iteration solvers) can be written in IEC 61131-3 Structured Text or deployed as compiled code blocks (for example, from C code generation) called from a cyclic task; support for external code and floating-point performance varies by vendor and controller family.
- Larger MPC applications typically run on an industrial PC, edge server, or dedicated advanced-process-control platform that exchanges setpoints and measurements with the PLC through OPC UA or a fieldbus gateway, while the PLC retains the low-level PID loops, interlocks, and safety functions.
- The PLC must supervise the MPC: watch for communication timeouts, validate that setpoints are within allowed ranges, rate-limit changes, and revert to local control if the MPC link fails.

**Cascade architecture.**

```mermaid
flowchart LR
    ref[Reference or schedule] --> MPC[MPC at supervisory layer: slow, constrained, multivariable]
    MPC -- setpoints --> PID1[Low-level loop 1: PID, fast]
    MPC -- setpoints --> PID2[Low-level loop 2: PID, fast]
    PID1 --> P[Plant]
    PID2 --> P
    P -- measurements --> EST[State and disturbance estimator]
    EST --> MPC
    P -- measurements --> PID1
    P -- measurements --> PID2
    SAFE[Safety PLC logic and interlocks] -. overrides .-> P
```

### Application Areas

| Domain | Typical Role of MPC | Indicative Timescale |
| --- | --- | --- |
| Process industries (refining, chemicals, distillation) | Multivariable constraint-based optimization of setpoints | Seconds to minutes |
| Buildings and HVAC | Weather- and occupancy-aware energy optimization | Minutes to hours |
| Automotive | Powertrain, thermal management, lane keeping, adaptive cruise control | Milliseconds to 100 ms |
| Motor drives and power electronics | Current and torque control, FCS-MPC | Microseconds to milliseconds |
| Robotics and motion systems | Trajectory tracking with kinematic and dynamic limits | Milliseconds to tens of milliseconds |
| Energy systems and microgrids | Dispatch, storage scheduling with forecasts | Minutes to hours |
| Batch and semiconductor manufacturing | Run-to-run and within-run control | Seconds to batch time |

Timescales are indicative and depend on plant dynamics and hardware.

### Industry 4.0 and CPS Integration

- **Digital twins as prediction models:** a physics-based or hybrid twin can supply and continuously refresh the prediction model; model-update logic must validate parameter changes before they reach the controller.
- **Model maintenance and monitoring:** track prediction error, constraint-activity statistics, solver time, and infeasibility counts to detect model drift; degraded models are a leading cause of MPC performance decay in practice.
- **Forecast integration:** feed energy prices, demand forecasts, weather data, or production schedules into the MPC through standardized interfaces (OPC UA, MQTT), taking care to time-stamp and validate the data.
- **Edge-cloud split:** heavy offline computations (model identification, explicit-law generation, scenario analysis) can run in the cloud, whereas the real-time optimization runs at the edge or on the controller.
- **Cybersecurity and integrity:** authenticate configuration and setpoint changes, sign deployed models and solver binaries, and range-check every MPC output before it reaches an actuator.

### Verification and Testing

1. **Model validation:** compare model predictions against logged plant data over the intended operating range; quantify error and delay.
2. **Closed-loop simulation:** test nominal, constrained, and infeasible scenarios; include measurement noise, disturbances, and parameter mismatch (Monte Carlo runs with perturbed plants).
3. **Solver timing analysis:** measure worst-case solve time across the state space on the real target, with the actual compiler and optimization flags.
4. **Software-in-the-loop and processor-in-the-loop:** run generated solver code against the simulated plant to compare with the reference solver output.
5. **Hardware-in-the-loop:** inject sensor faults, communication loss, delayed outputs, and actuator saturation; verify the fallback logic.
6. **Commissioning:** start with conservative weights and constraints, check step responses, then tighten gradually while monitoring constraint activity.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Horizon shorter than plant dead time or settling time | Poor or unstable response | Choose $N$ to cover the delay and dominant dynamics |
| No terminal cost or set with a short horizon | No stability guarantee | Use DARE terminal weight and, where required, a terminal set |
| Hard output or state constraints | Infeasible problems under disturbances | Soften with slack variables; keep input limits hard |
| Poorly scaled variables | Ill-conditioned QP, unpredictable tuning | Normalize inputs, states, and outputs |
| No disturbance model | Steady-state offset | Augment the model and use an estimator |
| Estimator fed the unconstrained command | Estimate diverges after saturation | Feed the applied (post-limit) input |
| Ignoring computation delay | Reduced phase margin and degraded performance | Predict one step ahead; apply on the next tick |
| Unbounded solver time | Missed deadlines | Iteration limits, warm starts, fallback controller |
| Model drift unmonitored | Gradual performance loss | Prediction-error monitoring, scheduled re-identification |
| Overly aggressive weights | Actuator chatter and sensitivity to noise | Add move-suppression and rate constraints; tune the estimator |
| Treating MPC as a replacement for safety logic | Hazardous failure modes | Keep interlocks and safety functions independent of the optimizer |

**Conclusion**

Model Predictive Control unifies prediction, optimization, and constraint handling in one repeating computation: predict with a model, optimize the future input sequence, apply the first move, and re-plan with new data. Linear MPC reduces to a convex quadratic program with a fixed Hessian that can be precomputed, while nonlinear, robust, stochastic, economic, and distributed variants extend the idea at higher computational and modeling cost. Successful deployment depends as much on engineering details as on theory: accurate and maintained models, an estimator that sees the applied inputs, offset-free formulations, softened constraints, bounded solver time, delay compensation, fallback behavior, and independent safety logic. Performance, stability margins, and execution times quoted for any particular design should be confirmed by simulation and measurement on the actual hardware and plant, since they vary with the model, solver, platform, and operating conditions.

**Related Topics**

- Linear-Quadratic Regulator (LQR) and the discrete algebraic Riccati equation
- Kalman filtering and moving horizon estimation
- Quadratic programming algorithms: active set, interior point, ADMM
- Explicit MPC and multiparametric programming
- Nonlinear MPC and the real-time iteration scheme
- Tube-based robust MPC and stochastic MPC
- Economic MPC and real-time optimization
- Distributed MPC and ADMM coordination
- Finite-control-set MPC for power converters and drives
- Data-driven predictive control (DeePC) and learning-based MPC
- Model identification and digital-twin model maintenance
- Embedded code generation and solver verification