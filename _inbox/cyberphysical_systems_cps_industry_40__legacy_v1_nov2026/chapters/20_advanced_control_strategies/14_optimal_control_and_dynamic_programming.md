## Optimal Control and Dynamic Programming


### Overview

**Optimal control** chooses the input trajectory of a dynamical system so that a scalar performance index (cost) is minimized while the dynamics and constraints are respected. **Dynamic programming (DP)** is the recursive decomposition technique that solves such problems by working backward from the end of the horizon, using the *principle of optimality* to turn one large optimization over a trajectory into a sequence of small optimizations over single decisions.

In Cyber-Physical Systems (CPS) and Industry 4.0, optimal control is the mathematical engine behind:

- **Energy-optimal motion** of robots, conveyors, and drives.
- **Process regulation** (temperature, flow, pressure) under quadratic effort/error trade-offs.
- **Scheduling of resources** such as batteries, compressors, HVAC plants, and production lines against time-varying prices.
- **Receding-horizon control** (model predictive control, MPC), which re-solves a finite-horizon optimal control problem online.
- **Learning-based control**, since reinforcement learning (RL) is approximate dynamic programming.

**Key Points**

- Two classical solution philosophies exist: **dynamic programming / Hamilton-Jacobi-Bellman (HJB)**, which yields a *feedback policy* globally but suffers the *curse of dimensionality*, and **Pontryagin's Minimum Principle (PMP)**, which yields *open-loop optimal trajectories* from necessary conditions and scales to higher dimensions.
- The **linear-quadratic regulator (LQR)** is the rare case where the HJB/Bellman equation has a closed-form solution (the Riccati equation).
- Numerical methods trade optimality, generality, and computation time; real deployments usually combine offline design with online re-optimization.

### Problem Formulation

#### Continuous-Time (Bolza Form)

$$\min_{u(\cdot)}\ J = \phi\big(x(t_f)\big) + \int_{t_0}^{t_f} \ell\big(x(t), u(t), t\big)\,dt \quad \text{s.t.}\quad \dot x = f(x,u,t),\ \ x(t_0)=x_0,\ \ u(t)\in\mathcal{U},\ \ x(t)\in\mathcal{X}.$$

- $\ell$ is the **running (stage) cost**, $\phi$ the **terminal cost**.
- Special cases: *Mayer* ($\ell=0$), *Lagrange* ($\phi=0$), *minimum time* ($\ell=1$, $t_f$ free).

#### Discrete-Time

$$\min_{u_0,\dots,u_{N-1}}\ J = \phi(x_N) + \sum_{k=0}^{N-1} \ell(x_k, u_k, k) \quad \text{s.t.}\quad x_{k+1} = f(x_k,u_k,k).$$

#### Infinite-Horizon Variants

| Criterion | Cost | Typical use |
| --- | --- | --- |
| Undiscounted | $\sum_{k=0}^{\infty} \ell(x_k,u_k)$ | Regulation to an equilibrium (needs $\ell\to0$ at the target) |
| Discounted | $\sum_{k=0}^{\infty} \beta^k \ell(x_k,u_k)$, $0<\beta<1$ | Economic problems, RL |
| Average cost | $\lim_{N\to\infty}\frac1N\sum_{k=0}^{N-1}\ell$ | Continuous production, steady operation |

### Principle of Optimality and the Bellman Equation

**Principle of optimality (Bellman).** An optimal policy has the property that, whatever the initial state and first decision, the remaining decisions form an optimal policy for the problem that starts from the state reached after the first decision.

Define the **value function** (cost-to-go)

$$V_k(x) = \min_{u_k,\dots,u_{N-1}} \Big[\phi(x_N) + \sum_{j=k}^{N-1} \ell(x_j,u_j,j)\Big]\quad\text{with}\ x_k = x.$$

It satisfies the **Bellman recursion** (backward in time):

$$V_N(x) = \phi(x), \qquad V_k(x) = \min_{u\in\mathcal{U}(x)} \Big[\ell(x,u,k) + V_{k+1}\big(f(x,u,k)\big)\Big].$$

The minimizer defines the **optimal feedback policy** $u_k^\star = \mu_k^\star(x)$. A policy (a function of the state) differs fundamentally from an open-loop trajectory: DP automatically gives a closed-loop law that is optimal from *every* state.

**Infinite-horizon (stationary) Bellman equation**, discounted case:

$$V(x) = \min_{u}\ \big[\ell(x,u) + \beta\, V(f(x,u))\big].$$

### Dynamic Programming Algorithms

| Algorithm | Idea | Properties |
| --- | --- | --- |
| Backward recursion | Compute $V_N, V_{N-1},\dots,V_0$ | Exact for finite horizon on a finite/gridded state space |
| Value iteration | Iterate $V^{(i+1)} = \mathcal{T}V^{(i)}$ with the Bellman operator $\mathcal{T}$ | Converges for discounted problems (contraction); for undiscounted stabilizable problems with positive cost under standard assumptions |
| Policy iteration | Alternate *policy evaluation* (solve for $V^\mu$) and *policy improvement* (greedy in $V^\mu$) | Few iterations; each evaluation can be expensive |
| Modified/optimistic policy iteration | Partial evaluation sweeps | Interpolates between the two |
| Approximate DP / RL | Parameterize $V$ or $Q$ and fit by regression/sampling | Handles large or unknown systems; guarantees weaker |

**Computational complexity (grid DP).** With $n$ state dimensions discretized into $M$ points each and $|\mathcal{U}|$ candidate inputs, one Bellman sweep costs on the order of $M^n\,|\mathcal{U}|$ operations and $M^n$ memory. This exponential growth in $n$ is the **curse of dimensionality**; practical grid DP is limited to roughly low-dimensional state spaces (single digits at most).

### Continuous Time: The Hamilton-Jacobi-Bellman Equation

Taking the time step to zero in the Bellman recursion gives the **HJB partial differential equation** for the value function $V(x,t)$:

$$-\frac{\partial V}{\partial t}(x,t) = \min_{u\in\mathcal{U}}\Big[\ell(x,u,t) + \nabla_x V(x,t)^\top f(x,u,t)\Big],\qquad V(x,t_f) = \phi(x).$$

**Key Points**

- If a sufficiently smooth solution $V$ exists, the optimal feedback is $u^\star(x,t) = \arg\min_u\big[\ell + \nabla_xV^\top f\big]$.
- $V$ is in general **not differentiable** (for example with bang-bang or state constraints); the correct solution concept is the *viscosity solution*.
- HJB is a sufficient condition for optimality; solving it numerically is the continuous analogue of grid DP.

### Pontryagin's Minimum Principle

Define the **Hamiltonian** with costate (adjoint) variable $\lambda(t)\in\mathbb{R}^n$:

$$H(x,u,\lambda,t) = \ell(x,u,t) + \lambda^\top f(x,u,t).$$

**Necessary conditions** for an optimal pair $(x^\star, u^\star)$:

$$\dot x^\star = \frac{\partial H}{\partial \lambda}, \qquad \dot\lambda^\star = -\frac{\partial H}{\partial x}, \qquad u^\star(t) = \arg\min_{u\in\mathcal{U}} H\big(x^\star,u,\lambda^\star,t\big),$$

with the **boundary (transversality) condition** $\lambda(t_f) = \nabla\phi\big(x(t_f)\big)$ when $x(t_f)$ is free. For a time-invariant problem with free final time, $H\equiv 0$ along the optimal trajectory; with fixed final time and time-invariant dynamics, $H$ is constant.

The result is a **two-point boundary value problem (TPBVP)**: states have initial conditions, costates have terminal conditions.

**Relation to DP.** Along an optimal trajectory the costate equals the gradient of the value function, $\lambda(t) = \nabla_x V\big(x^\star(t),t\big)$ (when $V$ is differentiable). PMP therefore extracts *one* optimal trajectory, while DP computes the optimal cost from *all* states.

| Aspect | Dynamic programming / HJB | Pontryagin's principle |
| --- | --- | --- |
| Output | Feedback policy for all states | Open-loop optimal trajectory |
| Condition type | Sufficient | Necessary |
| Scalability | Poor in state dimension | Better (solves ODEs) |
| Constraints on $u$ | Handled by the minimization | Handled by pointwise minimization of $H$ |
| Typical numerical form | Grid / approximate value function | Shooting / TPBVP solvers |

### Linear-Quadratic Regulator (LQR)

#### Finite-Horizon, Continuous Time

For $\dot x = Ax+Bu$ and $J = \tfrac12 x(t_f)^\top S\,x(t_f) + \tfrac12\int_0^{t_f}\big(x^\top Qx + u^\top Ru\big)\,dt$ with $Q\succeq0$, $R\succ0$, $S \succeq 0$, the HJB equation has the solution $V(x,t) = \tfrac12 x^\top P(t)\,x$, where $P(t)$ solves the **Riccati differential equation**

$$-\dot P = A^\top P + PA - PBR^{-1}B^\top P + Q,\qquad P(t_f) = S,$$

and the optimal law is the time-varying linear feedback

$$u^\star(t) = -R^{-1}B^\top P(t)\,x(t) = -K(t)\,x(t).$$

#### Infinite-Horizon, Continuous Time

If $(A,B)$ is stabilizable and $(Q^{1/2},A)$ is detectable, the **algebraic Riccati equation (ARE)**

$$A^\top P + PA - PBR^{-1}B^\top P + Q = 0$$

has a unique stabilizing solution $P\succeq0$, and $u^\star = -R^{-1}B^\top P\,x$ makes $A - BK$ Hurwitz.

#### Discrete Time

For $x_{k+1} = Ax_k + Bu_k$ and $J=\tfrac12 x_N^\top S x_N + \tfrac12\sum_{k=0}^{N-1}\big(x_k^\top Qx_k + u_k^\top Ru_k\big)$, the Bellman recursion with $V_k = \tfrac12 x^\top P_k x$ gives (backward, $P_N = S$)

$$K_k = \big(R + B^\top P_{k+1}B\big)^{-1}B^\top P_{k+1}A,\qquad P_k = Q + A^\top P_{k+1}\big(A - BK_k\big),\qquad u_k^\star = -K_kx_k.$$

As $N\to\infty$, $P_k\to P_\infty$, the solution of the **discrete algebraic Riccati equation (DARE)**, and $K_k\to K_\infty$.

**Derivation sketch (why a quadratic value function works).** Insert $V_{k+1}(x)=\tfrac12x^\top P_{k+1}x$ into the Bellman recursion. The expression inside the minimum is a convex quadratic in $u$; setting its gradient to zero gives $u = -K_kx$, and substituting back returns a quadratic in $x$ whose matrix is $P_k$. Quadratic form is preserved, so induction closes.

**Properties and extensions**

- **Guaranteed margins (continuous-time, full-state LQR with $R$ diagonal)**: infinite gain margin upwards, at least 50% gain reduction, and at least 60° phase margin. These margins do not carry over to output-feedback LQG.
- **Weights**: Bryson's rule sets $Q_{ii}=1/x_{i,\max}^2$, $R_{jj}=1/u_{j,\max}^2$ as a starting point.
- **Tracking and integral action**: augment the state with the integral of the tracking error, or use a feedforward plus LQR on the error system.
- **LQG**: LQR combined with a Kalman filter; the *separation principle* allows independent design, and the optimal estimator is the dual of the optimal regulator.
- **Cross terms and discounting**: $2x^\top Nu$ cross-weights and discount factors modify the Riccati equation in standard ways.

### Constrained and Time-Optimal Control

#### Bang-Bang Principle (Minimum Time)

For $\dot x_1 = x_2$, $\dot x_2 = u$, $|u|\le1$, minimizing the time to reach the origin, PMP gives $u^\star = -\mathrm{sign}(\lambda_2)$ with $\lambda_2$ linear in time, so at most **one switch** occurs. The resulting feedback law uses the switching function

$$\sigma(x) = x_1 + \tfrac12\,x_2|x_2|, \qquad u^\star = \begin{cases}-\mathrm{sign}(\sigma), & \sigma\neq0\\ -\mathrm{sign}(x_2), & \sigma=0.\end{cases}$$

The minimum time from a state with $\sigma>0$ is $T^\star = x_2 + 2\sqrt{x_1 + x_2^2/2}$; for $\sigma<0$ it is $T^\star = -x_2 + 2\sqrt{-x_1 + x_2^2/2}$. From $x=(1,0)$ this gives $T^\star = 2$ s (accelerate for 1 s with $u=-1$, then decelerate for 1 s with $u=+1$).

#### Constraints in General

- **Input constraints** are handled directly by minimizing $H$ over $\mathcal{U}$ (saturation or bang-bang structures).
- **State constraints** produce *constrained arcs* with additional multipliers in PMP, or are enforced by restricting the DP state space and assigning infinite cost outside $\mathcal{X}$.
- **Penalty and barrier methods** add smooth terms to $\ell$ at the price of approximate constraint satisfaction.

### Numerical Methods

| Family | Method | Description | Strengths / limits |
| --- | --- | --- | --- |
| Direct | Single shooting | Parameterize $u(t)$, integrate dynamics, optimize with an NLP solver | Simple; sensitive for unstable systems |
| Direct | Multiple shooting | Break into segments with continuity constraints | More robust, parallelizable |
| Direct | Direct collocation | States and inputs at nodes, dynamics as algebraic defect constraints | Sparse NLP, handles path constraints well |
| Indirect | Shooting on TPBVP | Solve PMP conditions numerically | High accuracy, poor convergence basin, needs costate guess |
| DP | Grid value iteration | Discretize $x,u$ and sweep | Global, any nonlinearity; low-dimensional only |
| DP-based | DDP / iLQR | Local quadratic approximation of the Bellman recursion along a trajectory | Fast, scales to high-dimensional smooth problems; local optimum |
| Receding horizon | MPC | Re-solve a finite-horizon problem at each step, apply the first input | Constraint handling online; compute-bound |
| Approximate | ADP / RL | Learn $V$, $Q$ or a policy from data/simulation | Model-free options; limited guarantees |

**iLQR in one paragraph.** Linearize dynamics and quadratize cost around a nominal trajectory, run a backward LQR-style recursion to obtain feedforward and feedback gains, perform a forward rollout (with line search), and repeat until convergence. DDP additionally keeps second-order dynamics terms.

### Stochastic Optimal Control and Markov Decision Processes

With random disturbance $w_k$, $x_{k+1}=f(x_k,u_k,w_k)$, the Bellman recursion takes an expectation:

$$V_k(x) = \min_{u}\ \mathbb{E}_{w}\Big[\ell(x,u,w) + V_{k+1}\big(f(x,u,w)\big)\Big].$$

For finite state/action sets this is a **Markov decision process (MDP)** with transition probabilities $P(x'\mid x,u)$:

$$V^\star(x) = \min_u\Big[\ell(x,u) + \beta\sum_{x'}P(x'\mid x,u)\,V^\star(x')\Big],\qquad Q^\star(x,u) = \ell(x,u) + \beta\sum_{x'}P(x'\mid x,u)\min_{u'}Q^\star(x',u').$$

**LQG certainty equivalence**: for linear dynamics with additive Gaussian noise and quadratic cost, the optimal feedback is the same LQR gain applied to the Kalman state estimate.

**Approximate DP / RL connection**: Q-learning iterates stochastic approximations of the Q-Bellman equation; actor-critic methods use a learned $V$ or $Q$ (critic) to improve a parameterized policy (actor); fitted value iteration replaces tabular $V$ with a regressor. [Inference] Convergence guarantees weaken markedly once function approximation, off-policy data, and bootstrapping are combined.

### Diagrams

```mermaid
flowchart TD
    P[Optimal control problem: dynamics, cost, constraints] --> Q{Solution philosophy}
    Q --> DP[Dynamic programming]
    Q --> PMP[Pontryagin Minimum Principle]
    Q --> DIR[Direct transcription]
    DP --> HJB["HJB / Bellman equation"]
    HJB --> LQR[LQ case: Riccati equation, closed form]
    HJB --> GRID[General case: grid DP, ADP / RL]
    PMP --> TPBVP[Two-point boundary value problem]
    TPBVP --> TRAJ[Open-loop optimal trajectory]
    DIR --> NLP["NLP: shooting / collocation"]
    NLP --> MPC[Receding horizon: MPC]
    LQR --> FB[Feedback gain K]
    GRID --> POL[Feedback policy]
    TRAJ --> TRK[Tracking controller or feedforward]
```

```mermaid
flowchart LR
    VT["V_N = terminal cost"] --> B1["V_{N-1}(x) = min_u [ l(x,u) + V_N(f(x,u)) ]"]
    B1 --> B2["V_{N-2}(x) = min_u [ l(x,u) + V_{N-1}(f(x,u)) ]"]
    B2 --> BD[...]
    BD --> V0["V_0(x) and policy mu_0*(x)"]
    V0 --> FWD["Forward pass: x_0 -> u_0 = mu_0*(x_0) -> x_1 -> ..."]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>Backward Dynamic Programming on a Trellis (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Backward Dynamic Programming on a Trellis (svg_diagram)</text>
<g stroke="#999" stroke-width="1.2" fill="none">
<line x1="80" y1="70" x2="240" y2="70" /><line x1="80" y1="70" x2="240" y2="150" />
<line x1="80" y1="150" x2="240" y2="70" /><line x1="80" y1="150" x2="240" y2="150" /><line x1="80" y1="150" x2="240" y2="230" />
<line x1="80" y1="230" x2="240" y2="150" /><line x1="80" y1="230" x2="240" y2="230" />
<line x1="240" y1="70" x2="400" y2="70" /><line x1="240" y1="70" x2="400" y2="150" />
<line x1="240" y1="150" x2="400" y2="70" /><line x1="240" y1="150" x2="400" y2="150" /><line x1="240" y1="150" x2="400" y2="230" />
<line x1="240" y1="230" x2="400" y2="150" /><line x1="240" y1="230" x2="400" y2="230" />
<line x1="400" y1="70" x2="560" y2="150" /><line x1="400" y1="150" x2="560" y2="150" /><line x1="400" y1="230" x2="560" y2="150" />
</g>
<g stroke="#d62728" stroke-width="3" fill="none">
<line x1="80" y1="150" x2="240" y2="70" /><line x1="240" y1="70" x2="400" y2="150" /><line x1="400" y1="150" x2="560" y2="150" />
</g>
<g fill="#1f77b4">
<circle cx="80" cy="70" r="7" /><circle cx="80" cy="150" r="7" /><circle cx="80" cy="230" r="7" />
<circle cx="240" cy="70" r="7" /><circle cx="240" cy="150" r="7" /><circle cx="240" cy="230" r="7" />
<circle cx="400" cy="70" r="7" /><circle cx="400" cy="150" r="7" /><circle cx="400" cy="230" r="7" />
<circle cx="560" cy="150" r="9" fill="#2ca02c" />
</g>
<text x="80" y="265" text-anchor="middle">stage 0</text>
<text x="240" y="265" text-anchor="middle">stage 1</text>
<text x="400" y="265" text-anchor="middle">stage 2</text>
<text x="560" y="265" text-anchor="middle">terminal</text>
<text x="320" y="288" text-anchor="middle" fill="#444">Red path: optimal sequence found by sweeping V backward from the terminal stage (schematic).</text>
</svg>

### Implementation Example (Python)

Four demonstrations: **(1)** discrete-time LQR for a double integrator via backward Riccati recursion versus the DARE; **(2)** grid-based value iteration on the same system compared with the exact LQR value function; **(3)** finite-horizon DP for battery energy scheduling, cross-checked with a linear program; **(4)** bang-bang minimum-time control from the Pontryagin switching law.

**Example**

```python
import numpy as np
from scipy.linalg import solve_discrete_are
from scipy.interpolate import RegularGridInterpolator
from scipy.optimize import linprog

# ===== Demo 1: discrete-time LQR (double integrator): Riccati recursion vs DARE =====
dt = 0.1
A = np.array([[1, dt], [0, 1]]); B = np.array([[0.5*dt**2], [dt]])
Q = np.eye(2); R = np.array([[1.0]])
Pinf = solve_discrete_are(A, B, Q, R)
Kinf = np.linalg.solve(R + B.T @ Pinf @ B, B.T @ Pinf @ A)

def riccati_backward(N):
    P = Q.copy()
    for _ in range(N):
        K = np.linalg.solve(R + B.T @ P @ B, B.T @ P @ A)
        P = Q + A.T @ P @ (A - B @ K)
    return P

print("Demo 1: LQR")
print("Kinf =", np.round(Kinf, 4).ravel(), " |eig(A-BK)| =", np.round(np.abs(np.linalg.eigvals(A - B @ Kinf)), 4))
for N in (5, 20, 50, 200):
    print(f"  horizon N={N:3d}: ||P_0 - P_inf||_F = {np.linalg.norm(riccati_backward(N) - Pinf):.3e}")
x0 = np.array([1.0, 0.0]); x = x0.copy(); J = 0.0
for _ in range(2000):
    u = -Kinf @ x; J += x @ Q @ x + u @ R @ u; x = A @ x + B @ u
print(f"  x0'P x0 = {x0 @ Pinf @ x0:.6f}, simulated cost = {J:.6f}")

# ===== Demo 2: value iteration on a grid vs LQR value function =====
ng, nu = 61, 41
gp = np.linspace(-2, 2, ng); gv = np.linspace(-2, 2, ng); U = np.linspace(-4, 4, nu)
PP, VV = np.meshgrid(gp, gv, indexing="ij")
X = np.stack([PP.ravel(), VV.ravel()], axis=1)                       # (ng*ng, 2)
Xn = (X @ A.T)[:, None, :] + U[None, :, None] * B.ravel()[None, None, :]   # next states (S, nu, 2)
Xn = np.clip(Xn, -2, 2).reshape(-1, 2)
stage = (X ** 2).sum(1)[:, None] + R[0, 0] * U[None, :] ** 2        # (S, nu)
V = np.zeros(ng * ng)
for it in range(1, 1001):
    interp = RegularGridInterpolator((gp, gv), V.reshape(ng, ng))
    Vn = (stage + interp(Xn).reshape(-1, nu)).min(1)
    delta = np.abs(Vn - V).max(); V = Vn
    if delta < 1e-6: break
interp = RegularGridInterpolator((gp, gv), V.reshape(ng, ng))
print(f"\nDemo 2: value iteration on {ng}x{ng} grid, {nu} inputs: iterations={it}, last max change={delta:.2e}")
for s in ([1.0, 0.0], [0.5, -0.5], [0.0, 1.0], [-1.5, 0.5]):
    s = np.array(s); vg = float(interp(s[None, :])[0]); vl = s @ Pinf @ s
    print(f"  x={s}: grid V={vg:.4f}  LQR V={vl:.4f}  rel.err={(vg - vl) / vl:+.2%}")

# ===== Demo 3: finite-horizon DP for battery energy scheduling, cross-checked with LP =====
T = 24; S = 11; amax = 2; soc0 = 5
t = np.arange(T)
price = 50 + 20 * np.sin(2*np.pi*(t - 14)/24) + 10 * np.sin(4*np.pi*t/24)
Vt = np.full(S, np.inf); Vt[soc0] = 0.0                               # terminal: SoC must return to soc0
pol = np.zeros((T, S), dtype=int)
for k in range(T - 1, -1, -1):
    Vk = np.full(S, np.inf)
    for s in range(S):
        best, ba = np.inf, 0
        for a in range(-amax, amax + 1):                              # a>0 charge (buy), a<0 discharge (sell)
            s2 = s + a
            if 0 <= s2 < S:
                c = price[k] * a + Vt[s2]
                if c < best: best, ba = c, a
        Vk[s], pol[k, s] = best, ba
    Vt = Vk
dp_cost = Vt[soc0]
# LP cross-check: SoC_k = soc0 + cumsum(a) within [0, S-1]; SoC_T = soc0
L = np.tril(np.ones((T, T)))
res = linprog(price, A_ub=np.vstack([L, -L]), b_ub=np.r_[np.full(T, S - 1 - soc0), np.full(T, soc0)],
              A_eq=np.ones((1, T)), b_eq=[0], bounds=[(-amax, amax)] * T, method="highs")
s = soc0; sched = []
for k in range(T):
    a = int(pol[k, s]); sched.append(a); s += a
print(f"\nDemo 3: battery DP over {T} h: optimal profit = {-dp_cost:.2f}, LP profit = {-res.fun:.2f}, "
      f"do-nothing profit = 0.00")
print("  schedule (+charge / -discharge):", sched, " final SoC =", s)
print(f"  price range: {price.min():.1f} .. {price.max():.1f}")

# ===== Demo 4: minimum-time double integrator, |u|<=1, PMP bang-bang law =====
x1, x2, h, tt = 1.0, 0.0, 1e-4, 0.0
while tt < 5 and abs(x1) + abs(x2) > 5e-3:
    sw = x1 + 0.5 * x2 * abs(x2)
    u = -np.sign(sw) if abs(sw) > 1e-9 else -np.sign(x2)
    x1, x2, tt = x1 + h * x2, x2 + h * u, tt + h
print(f"\nDemo 4: bang-bang from (1,0): reached |x1|+|x2|<5e-3 at t={tt:.3f} s (analytic T*=2.000 s)")
```

**Output**

```text
Demo 1: LQR
Kinf = [0.9171 1.6356]  |eig(A-BK)| = [0.9171 0.9171]
  horizon N=  5: ||P_0 - P_inf||_F = 2.074e+01
  horizon N= 20: ||P_0 - P_inf||_F = 3.372e+00
  horizon N= 50: ||P_0 - P_inf||_F = 2.072e-02
  horizon N=200: ||P_0 - P_inf||_F = 6.563e-14
  x0'P x0 = 17.834931, simulated cost = 17.834931

Demo 2: value iteration on 61x61 grid, 41 inputs: iterations=293, last max change=9.78e-07
  x=[1. 0.]: grid V=19.2924  LQR V=17.8349  rel.err=+8.17%
  x=[ 0.5 -0.5]: grid V=4.9244  LQR V=3.9166  rel.err=+25.73%
  x=[0. 1.]: grid V=19.0741  LQR V=17.8566  rel.err=+6.82%
  x=[-1.5  0.5]: grid V=30.9893  LQR V=29.5740  rel.err=+4.79%

Demo 3: battery DP over 24 h: optimal profit = 428.17, LP profit = 428.17, do-nothing profit = 0.00
  schedule (+charge / -discharge): [-2, -2, -1, 0, 0, 0, 0, 2, 2, 2, 2, 2, 0, 0, 0, -2, -2, -2, -2, -2, 0, 1, 2, 2]  final SoC = 5
  price range: 20.7 .. 69.1

Demo 4: bang-bang from (1,0): reached |x1|+|x2|<5e-3 at t=1.995 s (analytic T*=2.000 s)
```

**Key Points (interpretation)**

- **Demo 1**: the finite-horizon Riccati matrix $P_0$ converges to the DARE solution as the horizon grows (error $\approx 2\times10^{-2}$ at $N=50$, $\approx 6\times10^{-14}$ at $N=200$). The simulated closed-loop cost equals $x_0^\top P_\infty x_0 = 17.8349$, confirming that the value function is exactly quadratic.
- **Demo 2**: grid value iteration reproduces the LQR value function only approximately (about 5% to 26% too high in these samples). The overestimate comes from the coarse input grid (0.2 spacing), linear interpolation of a convex function, and clipping of next states to the grid boundary. The 26% error at $x=(0.5,-0.5)$ occurs where the true value is small, so a modest absolute error appears large in relative terms. Refining the grids reduces error at the cost of $M^n|\mathcal{U}|$ growth.
- **Demo 3**: the DP schedule (charge during low-price hours, discharge during high-price hours, return to the initial state of charge) earns the same profit as the LP (428.17 in the price units used), a useful independent check. These numbers depend entirely on the synthetic price profile and battery limits.
- **Demo 4**: the single-switch bang-bang law reaches the origin neighborhood in about 2.0 s, matching the analytic $T^\star = 2$ s up to the stopping threshold and Euler step.
- Results are illustrative; exact values vary with discretization choices.

### Industry 4.0 and CPS Applications

| Application | Formulation | Method |
| --- | --- | --- |
| Servo/drive motion profiles | Minimize energy or jerk subject to torque and speed limits | Direct collocation, PMP |
| Process control (reactors, columns) | Quadratic tracking cost with input effort penalty | LQR/LQG, MPC |
| Robot arm trajectory | Minimize time or energy with joint limits | Collocation, iLQR |
| Battery, thermal storage, compressed air scheduling | Minimize energy cost over a price horizon | DP, LP/MILP, MPC |
| HVAC and building energy | Comfort-versus-energy cost | MPC (finite-horizon optimal control) |
| Production scheduling / lot sizing | Discrete-stage decisions with inventory state | DP, MDP |
| AGV routing, warehouse path planning | Shortest path on a graph (Bellman-Ford, Dijkstra as DP) | DP, A* |
| Predictive maintenance policy | Repair/replace decisions under degradation uncertainty | MDP, approximate DP |
| Autonomous vehicles / UAVs | Trajectory optimization under dynamics and obstacles | iLQR/DDP, MPC |
| Learned controllers on edge devices | Policy trained with RL/ADP, deployed with a safety layer | Approximate DP |

**Deployment considerations**

- **Offline versus online**: DP and Riccati gains are typically computed offline and deployed as lookup tables or gain matrices; collocation and MPC are solved online with warm starts.
- **Real-time budget**: bound the worst-case solver iterations; fall back to the previous feasible solution or a safe controller on timeout.
- **Digital twin**: use a calibrated model to tune $Q$, $R$, horizon, and constraints before commissioning; log cost and constraint margins in production.
- **Model mismatch**: optimality is with respect to the model; add integral action, disturbance observers, or robust/stochastic formulations.
- **Fixed-point/embedded targets**: precompute gain schedules; verify numerical conditioning of Riccati solutions.

### Design Procedure

1. **Specify objectives and constraints**: choose stage and terminal costs reflecting energy, time, quality, and wear.
2. **Model the system**: continuous or discretized dynamics, uncertainty, and constraints.
3. **Select the solution class**: LQR/LQG (linear, unconstrained), MPC (constrained), DP (low-dimensional, global), direct methods (trajectory optimization), RL/ADP (complex or unknown dynamics).
4. **Choose horizon and discretization**: sampling period consistent with dynamics, horizon long enough for the terminal cost to represent the tail.
5. **Tune weights**: start from Bryson's rule, then adjust in simulation.
6. **Verify**: stability (closed-loop eigenvalues or Lyapunov arguments with $V$ as candidate), constraint satisfaction, sensitivity to model error.
7. **Implement and monitor**: record realized cost versus predicted cost as a model-health indicator.

### Common Pitfalls

- **Treating DP as free of dimension limits**: grid DP is exponential in state dimension; use iLQR, MPC, or approximation beyond a few states.
- **Indirect methods without good initial costates**: PMP shooting can fail to converge; use direct methods first or homotopy.
- **Unstabilizable or undetectable setups**: the ARE may have no stabilizing solution; check stabilizability and detectability.
- **Finite-horizon artifacts**: without a suitable terminal cost or constraint, a receding-horizon controller may not be stable.
- **Interpolation and clipping errors** in grid DP near state-space boundaries (visible in Demo 2).
- **Non-smooth value functions**: classical HJB assumptions fail with constraints and bang-bang control; use viscosity-solution-aware numerics.
- **Overfitting to the model**: an optimal controller can exploit model inaccuracies; keep robustness margins.
- **Misreading LQR margins**: guaranteed margins apply to full-state feedback, not to LQG with estimators.

**Conclusion**

Optimal control formulates control design as cost minimization subject to dynamics and constraints; dynamic programming and the HJB equation provide a global, feedback-form solution through the principle of optimality, while Pontryagin's principle provides necessary conditions for open-loop trajectories. The linear-quadratic case collapses to Riccati equations with closed-form gains, as confirmed numerically by the convergence of the finite-horizon recursion to the DARE. For general nonlinear or constrained CPS problems, practice relies on approximations (grid DP in low dimension, direct transcription, iLQR/DDP, MPC, and RL/ADP), each with trade-offs in optimality, compute, and guarantees.

**Related Topics**

- Model predictive control: formulation, terminal ingredients, and stability
- Nonlinear MPC and real-time iteration schemes
- Differential dynamic programming (DDP) and iLQR in depth
- Hamilton-Jacobi reachability and viscosity solutions
- Linear-quadratic-Gaussian control and Kalman filtering duality
- Reinforcement learning and approximate dynamic programming (Q-learning, actor-critic)
- Robust and stochastic optimal control
- Direct collocation and trajectory optimization toolchains
- Optimal scheduling in smart factories (MDP and MILP formulations)
- Inverse optimal control and cost-function learning