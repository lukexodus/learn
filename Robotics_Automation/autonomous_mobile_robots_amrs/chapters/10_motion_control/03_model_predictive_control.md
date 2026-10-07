## Model Predictive Control


### Overview

**Model Predictive Control (MPC)**, also called receding-horizon control, computes control inputs by repeatedly solving a finite-horizon optimal control problem online. At each sampling instant the controller:

1. Measures or estimates the current state $\mathbf{x}_k$.
2. Predicts the future evolution of the system over a horizon of $N$ steps using a model.
3. Solves an optimization problem that minimizes a cost function subject to model dynamics and constraints.
4. Applies only the first control input $\mathbf{u}_0^*$.
5. Shifts the horizon forward one step and repeats.

For Autonomous Mobile Robots (AMRs), MPC is attractive because it natively handles **actuator limits, acceleration/jerk bounds, obstacle constraints, nonholonomic kinematics, and preview of the upcoming reference**, all within one unified formulation. The price is computational cost, which must fit inside the control period on embedded hardware.

**Key Points**

- MPC replaces a hand-derived feedback law with an online optimization; the "control law" is implicit in the optimizer.
- Feedback arises because the problem is re-solved from the newly measured state every cycle, which corrects model error and disturbances.
- Constraint satisfaction is explicit rather than handled by after-the-fact saturation.
- Guarantees (stability, recursive feasibility) depend on the formulation (terminal cost/set) and are frequently relaxed in practical implementations.

### The Receding-Horizon Principle

```mermaid
flowchart LR
    A[State Estimate x_k] --> B[Build Prediction Model over N steps]
    R[Reference Trajectory Preview] --> B
    B --> C[Solve Constrained Optimization]
    C --> D["Optimal sequence u_0*, u_1*, ..., u_{N-1}*"]
    D -->|"apply only u_0*"| E[AMR Plant]
    E --> F[Sensors / Localization]
    F --> A
    D -.->|"warm start: shift sequence"| C
```

At time $k$ the optimizer plans over $[k, k+N]$; at time $k+1$ it plans over $[k+1, k+N+1]$. The predicted trajectory is discarded and recomputed, which is what turns an open-loop plan into a closed-loop controller.

### General Problem Formulation

#### Continuous-time optimal control problem

$$\min_{\mathbf{u}(\cdot)}\; \int_0^{T} \ell(\mathbf{x}(t),\mathbf{u}(t),t)\,dt + V_f(\mathbf{x}(T))$$



$$\text{s.t.}\quad \dot{\mathbf{x}} = f(\mathbf{x},\mathbf{u}),\quad \mathbf{x}(0)=\hat{\mathbf{x}},\quad g(\mathbf{x},\mathbf{u}) \le 0,\quad \mathbf{x}(T)\in\mathcal{X}_f$$

#### Discrete-time form (used in practice)

$$\min_{\mathbf{u}_{0:N-1},\,\mathbf{x}_{0:N}} \; \sum_{k=0}^{N-1} \ell(\mathbf{x}_k,\mathbf{u}_k) + V_f(\mathbf{x}_N)$$



$$\text{s.t.}\quad \mathbf{x}_{k+1}=f_d(\mathbf{x}_k,\mathbf{u}_k),\quad \mathbf{x}_0=\hat{\mathbf{x}}$$



$$\mathbf{x}_k \in \mathcal{X},\quad \mathbf{u}_k \in \mathcal{U},\quad \mathbf{x}_N \in \mathcal{X}_f$$

| Component | Meaning | AMR example |
| --- | --- | --- |
| $\ell(\mathbf{x},\mathbf{u})$ | Stage cost | Weighted tracking error + control effort + smoothness |
| $V_f(\mathbf{x}_N)$ | Terminal cost | Approximates cost-to-go beyond the horizon |
| $\mathcal{X}$ | State constraints | Stay inside the corridor, avoid obstacles |
| $\mathcal{U}$ | Input constraints | $v \in [v_{min},v_{max}]$, $|\omega|\le\omega_{max}$ |
| $\mathcal{X}_f$ | Terminal set | Region where a local stabilizing controller is valid |
| $N$ | Prediction horizon | 10–50 steps typical [Inference: task dependent] |

#### Typical tracking cost

$$J = \sum_{k=0}^{N-1}\left(\|\mathbf{x}_k-\mathbf{x}_{r,k}\|_Q^2 + \|\mathbf{u}_k-\mathbf{u}_{r,k}\|_R^2 + \|\Delta\mathbf{u}_k\|_S^2\right) + \|\mathbf{x}_N-\mathbf{x}_{r,N}\|_P^2$$

with $\|\mathbf{z}\|_W^2 = \mathbf{z}^T W \mathbf{z}$, $Q \succeq 0$, $R \succ 0$, $S \succeq 0$, $P\succeq 0$, and $\Delta\mathbf{u}_k = \mathbf{u}_k - \mathbf{u}_{k-1}$. The $\Delta\mathbf{u}$ term penalizes rate of change and yields smooth commands.

### AMR Prediction Models

#### Differential drive (unicycle) kinematics

State $\mathbf{x}=[x,y,\theta]^T$, input $\mathbf{u}=[v,\omega]^T$:

$$\dot{x}=v\cos\theta,\qquad \dot{y}=v\sin\theta,\qquad \dot{\theta}=\omega$$

Euler discretization with sampling time $T_s$:

$$\mathbf{x}_{k+1}=\mathbf{x}_k + T_s\begin{bmatrix}v_k\cos\theta_k\\ v_k\sin\theta_k\\ \omega_k\end{bmatrix}$$

An exact (arc-based) discretization is often more accurate for larger $T_s$:

$$x_{k+1}=x_k+\frac{v_k}{\omega_k}\left[\sin(\theta_k+\omega_kT_s)-\sin\theta_k\right],\quad
y_{k+1}=y_k-\frac{v_k}{\omega_k}\left[\cos(\theta_k+\omega_kT_s)-\cos\theta_k\right]$$

with the limit $\omega_k \to 0$ handled separately as straight-line motion.

#### Bicycle (Ackermann) model

With wheelbase $\ell$ and steering angle $\delta$:

$$\dot{x}=v\cos\theta,\quad \dot{y}=v\sin\theta,\quad \dot{\theta}=\frac{v}{\ell}\tan\delta$$

Steering-rate and steering-angle limits enter as input and rate constraints.

#### Extended models that improve fidelity

| Extension | Added states/inputs | Purpose |
| --- | --- | --- |
| Velocity states | $v,\omega$ as states; accelerations $a,\alpha$ as inputs | Enforce acceleration/jerk limits directly |
| First-order actuator lag | $\dot{v}=\frac{1}{\tau_v}(v_{cmd}-v)$ | Compensate wheel-loop delay |
| Input delay | Augment state with buffered past inputs | Compensate communication/actuation latency |
| Dynamic (slip) model | Lateral velocity, tire/wheel forces | High-speed or low-friction operation |
| Disturbance state | Integrating disturbance $d_k$ | Offset-free tracking |

**Key Points**

- Model fidelity vs. solve time is the central design trade-off. A kinematic model is usually adequate below speeds where slip is significant.
- Including the actuator lag in the model often improves closed-loop performance more than tuning weights does.

### Linear MPC

Linear MPC uses a linear (or linearized) model and a quadratic cost, producing a convex **Quadratic Program (QP)** that can be solved reliably and quickly.

#### Linear time-varying (LTV) error model along a reference

Linearizing the unicycle about a reference trajectory $(\mathbf{x}_r,\mathbf{u}_r)$ gives, in the error variables $\tilde{\mathbf{x}}=\mathbf{x}-\mathbf{x}_r$, $\tilde{\mathbf{u}}=\mathbf{u}-\mathbf{u}_r$:

$$\tilde{\mathbf{x}}_{k+1}=A_k\tilde{\mathbf{x}}_k+B_k\tilde{\mathbf{u}}_k$$



$$A_k=\begin{bmatrix}1&0&-v_{r,k}\sin\theta_{r,k}T_s\\0&1&v_{r,k}\cos\theta_{r,k}T_s\\0&0&1\end{bmatrix},\qquad
B_k=\begin{bmatrix}\cos\theta_{r,k}T_s&0\\ \sin\theta_{r,k}T_s&0\\0&T_s\end{bmatrix}$$

#### Condensed QP form

Stacking predictions $\tilde{\mathbf{X}}=\mathcal{A}\tilde{\mathbf{x}}_0+\mathcal{B}\tilde{\mathbf{U}}$ and substituting into the cost gives:

$$\min_{\tilde{\mathbf{U}}}\; \tfrac{1}{2}\tilde{\mathbf{U}}^T H\tilde{\mathbf{U}} + \mathbf{f}^T\tilde{\mathbf{U}}\quad\text{s.t.}\quad G\tilde{\mathbf{U}}\le\mathbf{h}$$



$$H=\mathcal{B}^T\bar{Q}\mathcal{B}+\bar{R},\qquad \mathbf{f}=\mathcal{B}^T\bar{Q}\mathcal{A}\tilde{\mathbf{x}}_0$$

Here $\bar{Q}=\text{blkdiag}(Q,\dots,Q,P)$ and $\bar{R}=\text{blkdiag}(R,\dots,R)$. The **sparse (uncondensed)** form, which keeps the states as decision variables, is usually preferred with modern solvers such as OSQP because the structure is exploited.

**Example** (linear MPC tracking with CVXPY, differential drive):

```python
import cvxpy as cp
import numpy as np

def linearize(v_r, th_r, Ts):
    A = np.array([[1, 0, -v_r*np.sin(th_r)*Ts],
                  [0, 1,  v_r*np.cos(th_r)*Ts],
                  [0, 0,  1]])
    B = np.array([[np.cos(th_r)*Ts, 0],
                  [np.sin(th_r)*Ts, 0],
                  [0,               Ts]])
    return A, B

def solve_lmpc(x0, ref_x, ref_u, Ts, N=20,
               Q=np.diag([20, 20, 5]), R=np.diag([0.5, 0.2]),
               S=np.diag([1.0, 1.0]), P=None,
               v_lim=(0.0, 1.0), w_lim=(-1.5, 1.5),
               dv_max=0.5, dw_max=2.0, u_prev=np.zeros(2)):
    P = Q if P is None else P
    ex = cp.Variable((3, N+1))
    eu = cp.Variable((2, N))
    cost = 0
    cons = [ex[:, 0] == x0 - ref_x[:, 0]]
    for k in range(N):
        A, B = linearize(ref_u[0, k], ref_x[2, k], Ts)
        cons += [ex[:, k+1] == A @ ex[:, k] + B @ eu[:, k]]
        u_abs = ref_u[:, k] + eu[:, k]
        cons += [u_abs[0] >= v_lim[0], u_abs[0] <= v_lim[1],
                 u_abs[1] >= w_lim[0], u_abs[1] <= w_lim[1]]
        u_last = u_prev if k == 0 else ref_u[:, k-1] + eu[:, k-1]
        du = u_abs - u_last
        cons += [cp.abs(du[0]) <= dv_max*Ts, cp.abs(du[1]) <= dw_max*Ts]
        cost += cp.quad_form(ex[:, k], Q) + cp.quad_form(eu[:, k], R) \
                + cp.quad_form(du, S)
    cost += cp.quad_form(ex[:, N], P)
    prob = cp.Problem(cp.Minimize(cost), cons)
    prob.solve(solver=cp.OSQP, warm_start=True)
    if prob.status not in ("optimal", "optimal_inaccurate"):
        return None
    return ref_u[:, 0] + eu.value[:, 0]
```

[Inference: this is a readable prototype. Production code would use a compiled solver, preallocated matrices (CVXPY parameters), and worst-case timing analysis.]

**Key Points**

- The QP is convex, so a global optimum is found and worst-case solve time is predictable.
- LTV linearization is accurate near the reference; it degrades for large tracking errors or sharp maneuvers.
- The heading error should be wrapped before it enters the state.

### Nonlinear MPC (NMPC)

NMPC keeps the nonlinear dynamics $f_d$, giving a **Nonlinear Program (NLP)**. It is more accurate for aggressive maneuvers, tight turns, and large errors, but is non-convex (local minima possible) and costlier.

#### Transcription methods

| Method | Decision variables | Characteristics |
| --- | --- | --- |
| **Single shooting** | Controls only; states via forward simulation | Small NLP; poor conditioning for long/unstable horizons |
| **Multiple shooting** | Controls + node states, continuity constraints | Better numerical behavior; most common in practice |
| **Direct collocation** | Controls + states + collocation points | High accuracy; larger problem |

Multiple-shooting continuity constraint: $\mathbf{x}_{k+1}=F(\mathbf{x}_k,\mathbf{u}_k)$, where $F$ integrates $f$ over $T_s$ (e.g., with RK4):

$$F(\mathbf{x},\mathbf{u})=\mathbf{x}+\tfrac{T_s}{6}(\mathbf{k}_1+2\mathbf{k}_2+2\mathbf{k}_3+\mathbf{k}_4)$$

#### Solution algorithms

- **Sequential Quadratic Programming (SQP)** and its real-time variant **Real-Time Iteration (RTI)**: perform a single SQP iteration per control cycle, splitting work into a preparation phase (linearize, before the new state arrives) and a feedback phase (solve the QP once the state is known). RTI reduces latency significantly and is standard in embedded NMPC.
- **Interior-point methods** (e.g., IPOPT): robust for general NLPs, heavier per solve.
- **Sampling-based MPC** (see MPPI below) avoids gradients altogether.

#### Example: NMPC with CasADi (multiple shooting)

```python
import casadi as ca
import numpy as np

def build_nmpc(N=25, Ts=0.1):
    x = ca.SX.sym('x', 3)          # [x, y, theta]
    u = ca.SX.sym('u', 2)          # [v, omega]
    xdot = ca.vertcat(u[0]*ca.cos(x[2]), u[0]*ca.sin(x[2]), u[1])

    # RK4 integrator
    f = ca.Function('f', [x, u], [xdot])
    k1 = f(x, u)
    k2 = f(x + Ts/2*k1, u)
    k3 = f(x + Ts/2*k2, u)
    k4 = f(x + Ts*k3, u)
    F = ca.Function('F', [x, u], [x + Ts/6*(k1 + 2*k2 + 2*k3 + k4)])

    opti = ca.Opti()
    X = opti.variable(3, N+1)
    U = opti.variable(2, N)
    x0 = opti.parameter(3)
    Xref = opti.parameter(3, N+1)
    Uprev = opti.parameter(2)

    Q = ca.diag(ca.DM([20, 20, 5]))
    R = ca.diag(ca.DM([0.5, 0.2]))
    S = ca.diag(ca.DM([1.0, 1.0]))

    cost = 0
    opti.subject_to(X[:, 0] == x0)
    for k in range(N):
        e = X[:, k] - Xref[:, k]
        e[2] = ca.atan2(ca.sin(e[2]), ca.cos(e[2]))      # angle wrapping
        u_last = Uprev if k == 0 else U[:, k-1]
        du = U[:, k] - u_last
        cost += e.T @ Q @ e + U[:, k].T @ R @ U[:, k] + du.T @ S @ du
        opti.subject_to(X[:, k+1] == F(X[:, k], U[:, k]))
        opti.subject_to(opti.bounded(0.0, U[0, k], 1.0))
        opti.subject_to(opti.bounded(-1.5, U[1, k], 1.5))
    eN = X[:, N] - Xref[:, N]
    cost += eN.T @ (2*Q) @ eN
    opti.minimize(cost)

    opti.solver('ipopt', {'ipopt.print_level': 0, 'print_time': 0,
                          'ipopt.max_iter': 50})
    return opti, X, U, x0, Xref, Uprev
```

[Inference: for embedded real-time use, code generation with `acados` (RTI + HPIPM) or CasADi's C-code export is typically preferable to calling IPOPT at runtime.]

### Constraint Handling

#### Input and rate constraints

$$u_{min}\le u_k\le u_{max},\qquad |u_k-u_{k-1}|\le \Delta u_{max}T_s$$

These express velocity limits, acceleration limits, and steering-rate limits directly.

#### Obstacle avoidance

For circular obstacle $j$ with center $\mathbf{c}_j$ and radius $r_j$, and a robot footprint approximated by radius $r_{rob}$:

$$\|\mathbf{p}_k-\mathbf{c}_j\|^2 \ge (r_j+r_{rob}+d_{safe})^2$$

This is non-convex. Common handling strategies:

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Direct nonconvex constraint | Include the constraint in NMPC | Accurate, may get stuck in local minima |
| Linearized half-plane | Replace with a separating half-plane $\mathbf{n}_j^T(\mathbf{p}_k-\mathbf{c}_j)\ge d_j$ each iteration | Convex QP; conservative, needs a good linearization point |
| Signed-distance/ESDF constraint | Use $d(\mathbf{p}_k)\ge d_{safe}$ from a distance map | Handles arbitrary maps; requires gradients |
| Soft/barrier penalty | Add cost $\propto \exp(-d/\sigma)$ or $1/d$ | Simple; safety is not guaranteed |
| Convex corridor (safe flight corridor) | Constrain $\mathbf{p}_k$ to a convex polygon $A\mathbf{p}\le\mathbf{b}$ | Convex; requires corridor generation |

#### Soft constraints and slack variables

To keep the problem feasible under disturbances, relax constraints with slack $\epsilon_k \ge 0$ and penalize it heavily:

$$g(\mathbf{x}_k)\le \epsilon_k,\qquad J \mathrel{+}= \rho_1\|\epsilon_k\|_1 + \rho_2\|\epsilon_k\|_2^2$$

An $\ell_1$ penalty with a large enough weight yields an *exact* penalty (the constraint is respected whenever feasible). Hard constraints should be reserved for physical actuator limits.

### Stability and Feasibility

**Recursive feasibility** means that if the problem is feasible at time $k$, it remains feasible at $k+1$. **Stability** is typically established through a Lyapunov argument in which the optimal cost $J^*(\mathbf{x})$ serves as the Lyapunov function.

The classical sufficient conditions (Mayne et al.) require:

1. A terminal set $\mathcal{X}_f$ that is positively invariant under a local control law $\kappa_f(\mathbf{x})$.
2. Constraint satisfaction within $\mathcal{X}_f$.
3. A terminal cost satisfying:

$$V_f\big(f(\mathbf{x},\kappa_f(\mathbf{x}))\big) - V_f(\mathbf{x}) \le -\ell(\mathbf{x},\kappa_f(\mathbf{x})),\quad \forall\,\mathbf{x}\in\mathcal{X}_f$$

For a linear system, $V_f=\mathbf{x}^TP\mathbf{x}$ with $P$ the solution of the discrete algebraic Riccati equation (DARE) for $(A,B,Q,R)$ and $\kappa_f=-K_{LQR}\mathbf{x}$.

**AMR-specific caveat.** Nonholonomic systems cannot be stabilized to a *point* by any smooth, time-invariant static feedback (Brockett's condition). Consequently, standard terminal-set arguments for point stabilization do not apply directly, and MPC for parking/docking needs discontinuous or time-varying formulations, or the tracking problem is posed relative to a time-varying reference. In practice, many deployed controllers omit terminal ingredients and rely on a sufficiently long horizon and empirical validation [Inference: this is common engineering practice rather than a formal guarantee].

**Practical rules**

- A longer horizon generally improves stability and lookahead, at the price of computation.
- Use a terminal cost $P$ from the DARE or a scaled version of $Q$ as a cheap approximation.
- Soft constraints preserve feasibility during transients.
- Monitor solver status; on failure, fall back to the shifted previous solution or a safe braking action.

### Offset-Free Tracking and Disturbance Handling

Model mismatch (wheel slip, payload changes, slopes) causes steady-state error. Two standard remedies:

1. **Augmented disturbance model**: add an integrating disturbance state:

$$\begin{bmatrix}\mathbf{x}_{k+1}\\ \mathbf{d}_{k+1}\end{bmatrix}=\begin{bmatrix}A&B_d\\0&I\end{bmatrix}\begin{bmatrix}\mathbf{x}_k\\ \mathbf{d}_k\end{bmatrix}+\begin{bmatrix}B\\0\end{bmatrix}\mathbf{u}_k$$

estimated jointly by a Kalman filter/EKF or moving-horizon estimator, and used in the prediction.

2. **Velocity (incremental) form**: use $\Delta\mathbf{u}$ as the decision variable with the previous input as a state, which yields integral-like action.

**Robust and stochastic variants**

| Variant | Idea | Cost |
| --- | --- | --- |
| **Tube MPC** | Nominal MPC plus an ancillary feedback keeping the true state within a tube around the nominal trajectory; constraints tightened by the tube size | Moderate; conservative |
| **Min-max / robust MPC** | Optimize against worst-case disturbance | High |
| **Chance-constrained / stochastic MPC** | Constraints hold with probability $1-\varepsilon$; covariance propagated | Moderate–high |
| **Adaptive MPC** | Update model parameters online (e.g., friction, mass) | Moderate |
| **Learning-based MPC** | Learned residual dynamics (GP, neural network) added to the nominal model [Inference: benefits depend on data quality and validation] | Varies |

### Sampling-Based MPC: MPPI

**Model Predictive Path Integral (MPPI)** control is a derivative-free, sampling-based MPC. It handles nonlinear dynamics and non-convex, even non-differentiable, costs (such as occupancy-grid lookups) with a GPU/SIMD-friendly structure.

Algorithm at each cycle:

1. Sample $K$ perturbed control sequences $\mathbf{U}^{(i)}=\bar{\mathbf{U}}+\boldsymbol{\epsilon}^{(i)}$, with $\boldsymbol{\epsilon}^{(i)}\sim\mathcal{N}(0,\Sigma)$.
2. Roll out each sequence through the model and compute the trajectory cost $S^{(i)}$.
3. Compute importance weights with temperature $\lambda$:

$$w^{(i)}=\frac{\exp\!\left(-\tfrac{1}{\lambda}(S^{(i)}-S_{min})\right)}{\sum_j\exp\!\left(-\tfrac{1}{\lambda}(S^{(j)}-S_{min})\right)}$$

4. Update the nominal sequence: $\bar{\mathbf{U}}\leftarrow\bar{\mathbf{U}}+\sum_i w^{(i)}\boldsymbol{\epsilon}^{(i)}$.
5. Apply the first control, shift the sequence, repeat.

**Example** (vectorized NumPy MPPI for a unicycle):

```python
import numpy as np

def mppi_step(x0, U_nom, ref, cost_fn, Ts=0.05, K=1000, N=30,
              sigma=np.array([0.2, 0.5]), lam=1.0,
              u_min=np.array([0.0, -1.5]), u_max=np.array([1.0, 1.5])):
    eps = np.random.randn(K, N, 2) * sigma
    U = np.clip(U_nom[None] + eps, u_min, u_max)     # (K, N, 2)

    X = np.tile(x0, (K, 1))                          # (K, 3)
    S = np.zeros(K)
    for k in range(N):
        v, w = U[:, k, 0], U[:, k, 1]
        X[:, 0] += v * np.cos(X[:, 2]) * Ts
        X[:, 1] += v * np.sin(X[:, 2]) * Ts
        X[:, 2] += w * Ts
        S += cost_fn(X, U[:, k], ref[k])             # vectorized stage cost

    w_i = np.exp(-(S - S.min()) / lam)
    w_i /= w_i.sum()
    U_nom = U_nom + np.einsum('k,knd->nd', w_i, U - U_nom[None])

    u_apply = U_nom[0].copy()
    U_nom = np.roll(U_nom, -1, axis=0)               # shift for the next cycle
    U_nom[-1] = U_nom[-2]
    return u_apply, U_nom
```

**Key Points**

- No gradients or convexity are required, so collision costs can come straight from a costmap.
- Solution quality depends on the sample count $K$, the noise covariance $\Sigma$, and the temperature $\lambda$; output can be noisy without smoothing (e.g., Savitzky–Golay filtering or control-rate penalties).
- Constraints are typically enforced by clipping and cost penalties rather than exactly.
- It is available in the ROS 2 Nav2 stack as the MPPI controller (see the implementation section).

### Solvers and Software

| Tool | Problem class | Notes |
| --- | --- | --- |
| **OSQP** | Convex QP | ADMM-based, warm-startable, embeddable, widely used for linear MPC |
| **qpOASES** | QP | Active-set; efficient for small dense problems |
| **HPIPM / HPMPC** | Structured QP (OCP-QP) | Exploits MPC block structure; used inside acados |
| **acados** | NMPC (SQP-RTI) | Code generation, embedded-oriented; Python/MATLAB interface |
| **CasADi** | NLP modeling, AD, IPOPT/SNOPT interface | Flexible prototyping, C-code export |
| **IPOPT** | General NLP (interior point) | Robust, heavier per solve |
| **FORCES Pro** | Embedded QP/NLP | Commercial, generated solvers |
| **do-mpc / CVXPY** | Modeling frameworks | Prototyping and research |
| **Nav2 MPPI controller** | Sampling-based MPC | Plug-in for `nav2_controller` |

[Inference: the appropriate choice depends on the hardware budget, licensing constraints, and required update rate; validate performance on the target platform.]

### Implementation Considerations

#### Real-time performance

- **Warm starting:** initialize with the previous solution shifted by one step (append a copy or terminal-controller step). This often cuts iteration counts sharply.
- **Time-budgeted solving:** cap iterations or solver time; apply the best available iterate or fall back when exceeded.
- **Computation delay compensation:** if solving takes time $T_c$, predict the state forward by $T_c$ and solve for that predicted state, so the applied control matches the actual time it is used.
- **Fixed control rate:** typical AMR MPC runs at 10–50 Hz [Inference: depends on the model and hardware]; wheel/current loops run much faster below it.
- **Horizon and step choice:** cover enough lookahead to see upcoming curvature (e.g., $N T_s \approx 1$–$3$ s), and use non-uniform time steps (fine near, coarse far) to extend the horizon without raising $N$.

#### Reference handling

- The reference over the horizon comes from the planner, sampled at the MPC time grid $t_k+jT_s$.
- For **path following** (contouring), reparameterize with a path-progress variable $s$ and maximize progress while penalizing contour and lag errors, which gives time flexibility (MPCC, Model Predictive Contouring Control):

$$J = \sum_k \|e^c_k\|_{q_c}^2 + \|e^l_k\|_{q_l}^2 - \gamma\,\dot{s}_k + \|\Delta\mathbf{u}_k\|_S^2$$

- Pre-check that the reference is dynamically feasible; an infeasible reference leads to persistent constraint activity.

#### Numerical hygiene

- Wrap heading errors to $(-\pi,\pi]$ (or use $\sin,\cos$ representations to avoid discontinuity).
- Scale variables so the Hessian is well conditioned.
- Choose weights so the cost terms have comparable magnitudes.
- Handle $v\to 0$ singularities in models that divide by speed.

### Tuning Guidance

| Parameter | Effect of increasing | Guidance |
| --- | --- | --- |
| $Q$ (state error) | Tighter tracking, more aggressive control | Weight position error more than heading initially |
| $R$ (input magnitude) | Gentler, slower commands | Keep small if tracking a feasible reference |
| $S$ (input rate) | Smoother, less jerky motion; slower response | Primary knob for ride comfort |
| $P$ (terminal weight) | Better long-term convergence | Start from DARE solution or scaled $Q$ |
| $N$ | Better preview and stability; higher cost | Cover the dominant dynamics and upcoming curvature |
| $T_s$ | Longer look-ahead per step; coarser model | Match to the actuator dynamics and compute budget |
| Slack penalty $\rho$ | Constraints treated more strictly | Large enough to be effectively exact |

Recommended workflow: (1) validate the model against logged data; (2) tune with a nominal simulation, starting with $S$ large and reducing; (3) add delay and noise; (4) test disturbances and slip; (5) stress-test solver timing under worst-case conditions (obstacle-dense scenes, large initial errors).

### MPC vs. Classical Controllers

| Aspect | PID / Lyapunov tracker | MPC |
| --- | --- | --- |
| Model use | None / kinematic error model | Explicit prediction model |
| Constraint handling | Saturation, anti-windup | Native, optimal |
| Lookahead | None (or heuristic) | Built in via horizon |
| Multi-variable coupling | Manual decoupling | Natural |
| Computation | Trivial | Significant (QP/NLP each cycle) |
| Tuning | Few gains | Weights, horizon, constraints, solver settings |
| Guarantees | Analytical (Lyapunov) | Requires terminal design; often empirical |
| Failure mode | Poor performance | Infeasibility, solver timeout |

### Failure Modes and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Solver infeasible | Hard constraints unattainable (large disturbance, obstacle too close) | Slack variables, feasibility-recovery mode, emergency braking |
| Solve time overruns | Horizon too long, cold start, dense constraints | Warm start, RTI, reduce $N$, sparse solver, constraint selection |
| Oscillating/jerky commands | Low $S$, noisy state estimate, model mismatch | Raise $S$, filter state, include actuator lag, longer $T_s$ |
| Corner cutting or overshoot | Horizon too short, weights unbalanced | Lengthen the horizon, raise heading/position weights |
| Stuck in local minimum near obstacles | Nonconvex constraint linearization | Global planner guidance, multiple initial guesses, MPPI |
| Steady-state offset | Model mismatch, slip | Disturbance estimation or incremental formulation |
| Instability at low speed | Model singularity, poor observability | Speed floor, regulation mode near stops |
| Behavior differs sim vs. real | Unmodeled latency/dynamics | Identify delay and lag, add to the model |

### Implementation in ROS 2 / Nav2

- **Nav2 MPPI controller** (`nav2_mppi_controller::MPPIController`) is a plugin providing sampling-based MPC over a costmap, with motion models for differential, omnidirectional, and Ackermann drives, plus a critic-based cost structure [Inference: available parameters and critics vary by Nav2 release; consult the documentation for the installed version].
- Custom MPC controllers can be written as `nav2_core::Controller` plugins, calling an embedded solver (OSQP, acados) inside `computeVelocityCommands()`.
- Common integration pattern: the controller subscribes to the local plan and odometry, builds the horizon reference from the plan and speed profile, solves the OCP, and outputs `TwistStamped` to a velocity smoother.

Illustrative MPPI parameter fragment:

```yaml
controller_server:
  ros__parameters:
    controller_frequency: 30.0
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_mppi_controller::MPPIController"
      time_steps: 56
      model_dt: 0.05
      batch_size: 2000
      vx_std: 0.2
      wz_std: 0.4
      vx_max: 0.5
      vx_min: -0.35
      wz_max: 1.9
      temperature: 0.3
      motion_model: "DiffDrive"
      critics: ["ConstraintCritic", "GoalCritic", "GoalAngleCritic",
                "PathAlignCritic", "PathFollowCritic", "PathAngleCritic",
                "PreferForwardCritic", "CostCritic"]
```

### Validation Workflow

1. **Offline simulation** of the closed loop with the prediction model equal to the plant, to verify the formulation and confirm the ideal performance.
2. **Model-mismatch tests:** perturb wheel radius, mass, friction, and delay; add sensor noise.
3. **Timing profiling:** measure mean and worst-case solve time on the target CPU; verify that it stays below the control period with margin.
4. **Physics simulation** (Gazebo, Isaac Sim) with the full navigation stack and dynamic obstacles.
5. **Hardware trials:** standard maneuvers (circle, figure-eight, lane change, narrow-passage traverse) and logging of tracking error, constraint activity, solver status, and iteration counts.
6. **Fault handling:** verify the fallback behavior for infeasible or timed-out solves and for stale state estimates.

**Metrics:** RMS cross-track and heading error, along-track (timing) error, control-rate smoothness/jerk, constraint violations, minimum obstacle clearance, and solve-time statistics (mean, P99, max).

**Conclusion**

Model Predictive Control gives AMRs a principled way to combine trajectory tracking, actuator limits, smoothness, and obstacle avoidance in one optimization solved online at each cycle. Linear MPC offers convex, predictable QPs suited to modest hardware; nonlinear MPC captures nonholonomic kinematics and large-error maneuvers with SQP-RTI solvers; and sampling-based methods such as MPPI trade optimality guarantees for flexibility with arbitrary cost maps. Success depends less on the optimization formalism than on engineering details: an accurate model (including actuator lag and delay), warm starting and time-budgeted solves, slack-based feasibility, disturbance estimation for offset-free tracking, and a well-designed fallback when the solver fails.

**Related Topics**

- Linear Quadratic Regulator (LQR) and the DARE terminal cost
- Nonlinear programming and Sequential Quadratic Programming (SQP)
- acados, CasADi, and OSQP solver workflows
- Model Predictive Contouring Control (MPCC) for path following
- Model Predictive Path Integral (MPPI) control and Nav2 critics
- Tube, robust, and stochastic MPC
- Control Barrier Functions (CBF) and MPC-CBF safety filters
- Moving Horizon Estimation (MHE) and disturbance estimation
- Trajectory optimization and time-optimal path parameterization
- Learning-based and data-driven MPC
- Multi-robot distributed MPC and coordination
- Embedded real-time optimization and code generation