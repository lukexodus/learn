## Dynamic Programming and Bellman Optimality


### Overview

**Dynamic Programming (DP)** is a method for solving sequential decision problems by decomposing them into nested subproblems and reusing the solutions to those subproblems. **Bellman optimality** is the structural property that makes this decomposition valid: an optimal policy has the property that, whatever the initial state and first decision, the remaining decisions must form an optimal policy for the state that results from the first decision. This is the **Principle of Optimality**.

In robotics and automation, DP underlies shortest-path planning on roadmaps and grids, optimal control (LQR, iLQR, DDP), Markov Decision Process (MDP) planning, reinforcement learning (value iteration, Q-learning), sequence alignment for trajectory matching, dynamic time warping, task scheduling, and Viterbi decoding in state estimation.

**Key Points**

- DP applies when a problem has **optimal substructure** (optimal solutions are built from optimal sub-solutions) and **overlapping subproblems** (the same subproblems recur, so caching pays off).
- The **Bellman equation** expresses the value of a state as the best immediate reward plus the discounted value of the successor state.
- Exact tabular DP scales exponentially with the number of state dimensions (the **curse of dimensionality**), which motivates function approximation, structure exploitation (LQR), and local methods (DDP/iLQR).
- Most RL algorithms can be understood as approximate or sample-based DP.

---

### Principle of Optimality and Problem Structure

Consider a multistage decision problem with states $x_k$, decisions $u_k$, and stage costs. The problem has **optimal substructure** when the tail of an optimal solution, starting from any intermediate state on it, is itself optimal for that tail subproblem. It has **overlapping subproblems** when many different decision sequences reach the same state, so the value of that state is computed once and reused.

If the state does not summarize everything relevant to the future (the **Markov property** fails), the Bellman recursion is invalid unless the state is augmented. For example, a robot's remaining battery, its heading, or a history-dependent constraint must be included in the state if it affects future costs or feasibility.

| Property | Meaning | Consequence if violated |
| --- | --- | --- |
| **Markov state** | Future depends only on the current state and action | Recursion gives wrong values; augment the state |
| **Additive (separable) cost** | Total cost is a sum (or discounted sum) of stage costs | Standard Bellman form does not apply; reformulate (for example risk-sensitive or minimax recursions) |
| **Optimal substructure** | Tails of optimal paths are optimal | DP finds suboptimal answers |
| **Overlapping subproblems** | Subproblems recur | DP works but gives no speedup over brute force |

---

### Finite-Horizon Dynamic Programming

#### Problem Formulation

Given dynamics $x_{k+1} = f(x_k, u_k)$, stage cost $\ell(x_k, u_k)$, terminal cost $\ell_N(x_N)$, and a horizon $N$, minimize:

$$J = \ell_N(x_N) + \sum_{k=0}^{N-1} \ell(x_k, u_k)$$

#### Backward Recursion

Define the **value function** (cost-to-go) $V_k(x)$ as the minimum cost from state $x$ at time $k$. The Bellman recursion is:

$$V_N(x) = \ell_N(x)$$



$$V_k(x) = \min_{u \in \mathcal{U}(x)} \left[ \ell(x, u) + V_{k+1}\big(f(x, u)\big) \right], \quad k = N-1, \dots, 0$$

The optimal policy is recovered as the minimizing action:

$$\pi_k^*(x) = \arg\min_{u \in \mathcal{U}(x)} \left[ \ell(x, u) + V_{k+1}\big(f(x, u)\big) \right]$$

The result is a **feedback policy** defined for all states, not a single open-loop trajectory, which is why DP solutions remain optimal under disturbances that push the system to other states (subject to model accuracy).

**Computational cost.** For $|\mathcal{X}|$ discrete states and $|\mathcal{U}|$ actions, the backward pass costs $O(N \cdot |\mathcal{X}| \cdot |\mathcal{U}|)$ evaluations of the recursion, with memory $O(N \cdot |\mathcal{X}|)$ if the full policy is stored.

#### Stochastic Finite-Horizon Case

With random disturbance $w_k$ having distribution $p(w)$:

$$V_k(x) = \min_{u} \; \mathbb{E}_{w}\!\left[ \ell(x, u, w) + V_{k+1}\big(f(x, u, w)\big) \right]$$



---

### Infinite-Horizon Problems and Markov Decision Processes

An **MDP** is a tuple $(\mathcal{S}, \mathcal{A}, P, R, \gamma)$: states, actions, transition probabilities $P(s' \mid s, a)$, rewards $R(s, a)$, and discount factor $\gamma \in [0, 1)$.

A **policy** $\pi(a \mid s)$ maps states to (distributions over) actions. The **state-value function** and **action-value function** under $\pi$ are:

$$V^\pi(s) = \mathbb{E}_\pi\!\left[ \sum_{t=0}^{\infty} \gamma^t R(s_t, a_t) \,\Big|\, s_0 = s \right]$$



$$Q^\pi(s, a) = R(s, a) + \gamma \sum_{s'} P(s' \mid s, a)\, V^\pi(s')$$

#### Bellman Expectation Equation

$$V^\pi(s) = \sum_{a} \pi(a \mid s) \left[ R(s, a) + \gamma \sum_{s'} P(s' \mid s, a)\, V^\pi(s') \right]$$

In matrix form for a fixed policy, $V^\pi = R^\pi + \gamma P^\pi V^\pi$, so $V^\pi = (I - \gamma P^\pi)^{-1} R^\pi$, which is a linear system.

#### Bellman Optimality Equation

The optimal value functions satisfy:

$$V^*(s) = \max_{a} \left[ R(s, a) + \gamma \sum_{s'} P(s' \mid s, a)\, V^*(s') \right]$$



$$Q^*(s, a) = R(s, a) + \gamma \sum_{s'} P(s' \mid s, a) \max_{a'} Q^*(s', a')$$

Unlike the expectation equation, the optimality equation is **nonlinear** because of the $\max$. An optimal deterministic stationary policy exists for finite discounted MDPs and is:

$$\pi^*(s) = \arg\max_{a} Q^*(s, a)$$

For cost minimization, replace $\max$ with $\min$ and rewards with costs.

#### Bellman Operator and Contraction

Define the **Bellman optimality operator** $T$ acting on value functions:

$$(TV)(s) = \max_{a} \left[ R(s, a) + \gamma \sum_{s'} P(s' \mid s, a)\, V(s') \right]$$

$T$ is a **$\gamma$-contraction** in the sup norm:

$$\|TV - TV'\|_\infty \le \gamma \, \|V - V'\|_\infty$$

By the **Banach fixed-point theorem**, $T$ has a unique fixed point $V^*$, and repeated application $V_{k+1} = T V_k$ converges to it from any initial $V_0$ at a geometric rate:

$$\|V_k - V^*\|_\infty \le \gamma^k \, \|V_0 - V^*\|_\infty$$

This is the theoretical foundation of value iteration. The guarantee requires $\gamma < 1$ (or a properly terminating, stochastic-shortest-path structure).

---

### Core DP Algorithms for MDPs

```mermaid
flowchart TD
    A[Initialize V or policy] --> B{Choose algorithm}
    B --> C[Value Iteration]
    B --> D[Policy Iteration]
    B --> E[Modified Policy Iteration]
    C --> C1[Apply Bellman optimality backup to all states]
    C1 --> C2{Max change below tolerance?}
    C2 -- No --> C1
    C2 -- Yes --> F[Extract greedy policy]
    D --> D1[Policy evaluation: solve V^pi]
    D1 --> D2[Policy improvement: greedy w.r.t. V^pi]
    D2 --> D3{Policy unchanged?}
    D3 -- No --> D1
    D3 -- Yes --> F
    E --> E1[Partial evaluation: k sweeps]
    E1 --> D2
```

#### Value Iteration

Repeat the optimality backup until convergence:

$$V_{k+1}(s) = \max_{a} \left[ R(s, a) + \gamma \sum_{s'} P(s' \mid s, a)\, V_k(s') \right]$$

Stop when $\|V_{k+1} - V_k\|_\infty < \epsilon$. A standard bound on the resulting greedy policy's suboptimality is:

$$\|V^{\pi_k} - V^*\|_\infty \le \frac{2\gamma\,\epsilon}{1 - \gamma}$$

Each sweep costs $O(|\mathcal{S}|^2 |\mathcal{A}|)$ for dense transitions.

#### Policy Iteration

Alternate two steps:

1. **Policy evaluation:** compute $V^{\pi_i}$ by solving $V = R^{\pi_i} + \gamma P^{\pi_i} V$ (direct solve costs $O(|\mathcal{S}|^3)$, or iterate).
2. **Policy improvement:** $\pi_{i+1}(s) = \arg\max_a \left[ R(s,a) + \gamma \sum_{s'} P(s' \mid s, a) V^{\pi_i}(s') \right]$.

Each improvement step yields a policy at least as good as the previous one, and for finite MDPs the algorithm terminates in a finite number of iterations at an optimal policy. In practice it often needs few iterations, though each iteration is more expensive than one value-iteration sweep.

#### Modified Policy Iteration and Asynchronous DP

- **Modified policy iteration** truncates evaluation to a fixed number of sweeps, interpolating between value and policy iteration.
- **Asynchronous DP** updates states in arbitrary order (in-place, Gauss-Seidel style, prioritized sweeping, or real-time DP focused on states the robot actually visits). Convergence holds provided every state continues to be updated.

| Algorithm | Per-iteration cost | Iterations | Notes |
| --- | --- | --- | --- |
| **Value iteration** | Low (one backup per state-action) | Many; geometric convergence | Simple; easy to parallelize |
| **Policy iteration** | High (policy evaluation) | Few | Exact policy at termination |
| **Modified policy iteration** | Tunable | Intermediate | Common practical compromise |
| **Prioritized sweeping / RTDP** | Focused | Problem-dependent | Suits large state spaces with reachable-set structure |

---

### Worked Example: Value Iteration on a Grid World

**Example**

A robot navigates a 4×4 grid. The goal cell gives reward $+1$, a hazard cell gives $-1$, each step costs $-0.04$, and actions are stochastic: the intended move succeeds with probability $0.8$ and slips to each perpendicular direction with probability $0.1$.

```python
import numpy as np

ROWS, COLS = 4, 4
GOAL, HAZARD = (0, 3), (1, 3)
WALLS = {(1, 1)}
ACTIONS = {"U": (-1, 0), "D": (1, 0), "L": (0, -1), "R": (0, 1)}
PERP = {"U": ("L", "R"), "D": ("L", "R"), "L": ("U", "D"), "R": ("U", "D")}
GAMMA, STEP_REWARD, THETA = 0.95, -0.04, 1e-8

def move(s, a):
    r, c = s[0] + ACTIONS[a][0], s[1] + ACTIONS[a][1]
    if 0 <= r < ROWS and 0 <= c < COLS and (r, c) not in WALLS:
        return (r, c)
    return s  # bump into wall or boundary: stay

def transitions(s, a):
    """Return list of (probability, next_state)."""
    p1, p2 = PERP[a]
    return [(0.8, move(s, a)), (0.1, move(s, p1)), (0.1, move(s, p2))]

states = [(r, c) for r in range(ROWS) for c in range(COLS) if (r, c) not in WALLS]
terminal = {GOAL: 1.0, HAZARD: -1.0}
V = {s: 0.0 for s in states}
for s, v in terminal.items():
    V[s] = v

def q_value(s, a, V):
    return sum(p * (STEP_REWARD + GAMMA * V[s2]) for p, s2 in transitions(s, a))

while True:
    delta = 0.0
    for s in states:
        if s in terminal:
            continue
        best = max(q_value(s, a, V) for a in ACTIONS)
        delta = max(delta, abs(best - V[s]))
        V[s] = best
    if delta < THETA:
        break

policy = {s: max(ACTIONS, key=lambda a: q_value(s, a, V))
          for s in states if s not in terminal}

for r in range(ROWS):
    print(" ".join(
        "  ##  " if (r, c) in WALLS else f"{V[(r, c)]:6.3f}"
        for c in range(COLS)))
print()
for r in range(ROWS):
    print(" ".join(
        "#" if (r, c) in WALLS else
        ("G" if (r, c) == GOAL else "X" if (r, c) == HAZARD else policy[(r, c)])
        for c in range(COLS)))
```

**Output** (exact values depend on parameter choices and are shown here only in structure)

```plaintext
Value grid: values increase toward the goal cell and decrease near the hazard.
Policy grid: arrows (U/D/L/R) point around the hazard toward the goal,
             with the goal marked G, hazard marked X, and the wall marked #.
```

Because the dynamics are stochastic, the optimal policy tends to steer away from cells adjacent to the hazard even when a shorter path exists, since slips are penalized in expectation.

---

### Deterministic Shortest Paths as Dynamic Programming

For a directed graph with edge costs $c(i, j)$ and destination $t$, the cost-to-go $J(i)$ satisfies the Bellman equation:

$$J(i) = \min_{j \in \mathcal{N}(i)} \left[ c(i, j) + J(j) \right], \qquad J(t) = 0$$

| Algorithm | DP Interpretation | Complexity | Edge-Cost Requirement |
| --- | --- | --- | --- |
| **Bellman-Ford** | Value iteration over path lengths | $O(VE)$ | Handles negative edges, detects negative cycles |
| **Dijkstra** | Label-setting; finalizes states in cost order | $O((V+E)\log V)$ with a binary heap | Non-negative |
| **A*** | Dijkstra guided by an admissible heuristic $h$ | Problem-dependent | Non-negative, $h$ admissible (and consistent for no re-expansion) |
| **Floyd-Warshall** | DP over intermediate vertex sets | $O(V^3)$ | All-pairs; negative edges without negative cycles |

Dijkstra's algorithm works because non-negative costs ensure the cheapest unfinalized state cannot be improved by any later path, which is the Principle of Optimality applied in cost order.

---

### Continuous-Time Optimality: The HJB Equation

For continuous dynamics $\dot{x} = f(x, u)$ and cost $J = \phi(x(T)) + \int_0^T \ell(x, u)\, dt$, the value function $V(x, t)$ satisfies the **Hamilton-Jacobi-Bellman (HJB)** partial differential equation:

$$-\frac{\partial V}{\partial t}(x, t) = \min_{u} \left[ \ell(x, u) + \nabla_x V(x, t)^\top f(x, u) \right], \qquad V(x, T) = \phi(x)$$

For the infinite-horizon time-invariant case, the time derivative vanishes:

$$0 = \min_{u} \left[ \ell(x, u) + \nabla_x V(x)^\top f(x, u) \right]$$

The optimal control is $u^*(x) = \arg\min_u \left[ \ell(x, u) + \nabla_x V^\top f(x, u) \right]$. In general the HJB equation has no closed-form solution and $V$ may be non-differentiable, so the appropriate solution concept is the **viscosity solution**. Numerical solution on grids suffers from the curse of dimensionality, becoming impractical beyond roughly a handful of state dimensions [Inference: the exact practical limit depends on grid resolution, hardware, and the method used].

For **stochastic** dynamics driven by Brownian motion, $dx = f\,dt + \sigma\, dW$, the HJB gains a second-order diffusion term:

$$-\frac{\partial V}{\partial t} = \min_{u} \left[ \ell + \nabla_x V^\top f + \tfrac12 \operatorname{tr}\!\big(\sigma \sigma^\top \nabla_x^2 V\big) \right]$$



---

### Linear-Quadratic Regulator as a Closed-Form DP Solution

For linear dynamics $x_{k+1} = A x_k + B u_k$ and quadratic cost $\sum_{k=0}^{N-1} (x_k^\top Q x_k + u_k^\top R u_k) + x_N^\top Q_f x_N$ with $Q \succeq 0$, $R \succ 0$, the value function stays quadratic: $V_k(x) = x^\top P_k x$. The Bellman recursion collapses to the **Riccati recursion**:

$$P_N = Q_f$$



$$K_k = (R + B^\top P_{k+1} B)^{-1} B^\top P_{k+1} A$$



$$P_k = Q + A^\top P_{k+1} A - A^\top P_{k+1} B \,(R + B^\top P_{k+1} B)^{-1} B^\top P_{k+1} A$$

with optimal feedback $u_k^* = -K_k x_k$. In the infinite-horizon case, $P$ converges (under stabilizability and detectability conditions) to the solution of the **Discrete Algebraic Riccati Equation (DARE)**.

```python
import numpy as np

def finite_horizon_lqr(A, B, Q, R, Qf, N):
    """Backward Riccati recursion. Returns gains K_0..K_{N-1} and P_0."""
    P = Qf.copy()
    gains = [None] * N
    for k in reversed(range(N)):
        S = R + B.T @ P @ B
        K = np.linalg.solve(S, B.T @ P @ A)
        P = Q + A.T @ P @ A - A.T @ P @ B @ K
        gains[k] = K
    return gains, P

# Discretized double integrator (dt = 0.1)
dt = 0.1
A = np.array([[1.0, dt], [0.0, 1.0]])
B = np.array([[0.5 * dt**2], [dt]])
Q, R, Qf = np.diag([10.0, 1.0]), np.array([[0.1]]), np.diag([100.0, 10.0])

K, P0 = finite_horizon_lqr(A, B, Q, R, Qf, N=50)

x = np.array([1.0, 0.0])
for k in range(50):
    u = -K[k] @ x
    x = A @ x + B @ u.reshape(-1)
print("Final state:", x)
```

**Output** (approximate)

```plaintext
Final state: values near [0, 0] (the state is driven toward the origin)
```

LQR is the rare case where DP is exact in continuous state and action spaces, which is why it is the workhorse of linearized robot control.

---

### DP for Nonlinear Trajectory Optimization: DDP and iLQR

When dynamics are nonlinear, a global value function is intractable, so **Differential Dynamic Programming (DDP)** and **iterative LQR (iLQR)** perform DP **locally** around a nominal trajectory.

At each iteration, with the **Q-function** $Q_k(x, u) = \ell(x, u) + V_{k+1}(f(x, u))$, expand $Q_k$ to second order about the nominal $(\bar{x}_k, \bar{u}_k)$:

$$Q_x = \ell_x + f_x^\top V'_x, \qquad Q_u = \ell_u + f_u^\top V'_x$$



$$Q_{xx} = \ell_{xx} + f_x^\top V'_{xx} f_x, \quad Q_{uu} = \ell_{uu} + f_u^\top V'_{xx} f_u, \quad Q_{ux} = \ell_{ux} + f_u^\top V'_{xx} f_x$$

DDP additionally includes second derivatives of the dynamics (tensor terms $V'_x \cdot f_{xx}$ and so on), while iLQR omits them for lower cost. The locally optimal control update is:

$$\delta u_k^* = k_k + K_k \,\delta x_k, \qquad k_k = -Q_{uu}^{-1} Q_u, \qquad K_k = -Q_{uu}^{-1} Q_{ux}$$

and the value function is propagated backward:

$$V_x = Q_x + K^\top Q_{uu} k + K^\top Q_u + Q_{ux}^\top k, \qquad
V_{xx} = Q_{xx} + K^\top Q_{uu} K + K^\top Q_{ux} + Q_{ux}^\top K$$

The **backward pass** computes $(k_k, K_k)$, and the **forward pass** rolls out the nonlinear dynamics with $u_k = \bar{u}_k + \alpha k_k + K_k (x_k - \bar{x}_k)$, using a line search on $\alpha \in (0, 1]$. Regularization of $Q_{uu}$ (for example $Q_{uu} + \mu I$, Levenberg-Marquardt style) keeps it positive definite when the local model is poor.

```mermaid
flowchart LR
    A[Initial control sequence] --> B[Forward rollout: nominal trajectory]
    B --> C[Backward pass: compute Q-expansions, k_k, K_k]
    C --> D{Q_uu positive definite?}
    D -- No --> E[Increase regularization mu]
    E --> C
    D -- Yes --> F[Forward pass with line search on alpha]
    F --> G{Cost decreased?}
    G -- No --> H[Reduce alpha or increase mu]
    H --> F
    G -- Yes --> I{Converged?}
    I -- No --> B
    I -- Yes --> J[Output trajectory and feedback gains]
```

Both methods return a time-varying feedback gain sequence along with the trajectory, and they underlie many model-predictive control (MPC) implementations. Handling hard constraints requires extensions (for example control-limited DDP, augmented Lagrangian variants), and convergence is to a local optimum.

---

### Approximate Dynamic Programming and Reinforcement Learning

Tabular DP requires knowing $P$ and storing $V$ for every state. Approximate methods relax these requirements.

#### Temporal-Difference Learning

Learn from sampled transitions $(s, a, r, s')$ without a model. **Q-learning** is the sample-based version of value iteration:

$$Q(s, a) \leftarrow Q(s, a) + \alpha \left[ r + \gamma \max_{a'} Q(s', a') - Q(s, a) \right]$$

**SARSA** is on-policy and uses the next action actually taken:

$$Q(s, a) \leftarrow Q(s, a) + \alpha \left[ r + \gamma Q(s', a') - Q(s, a) \right]$$

The bracketed term is the **TD error**, a sampled measure of the Bellman residual. Tabular Q-learning converges to $Q^*$ under standard conditions (all state-action pairs visited infinitely often, suitable step-size decay).

#### Function Approximation

Represent $V(s; \theta)$ or $Q(s, a; \theta)$ with a parametric model (linear features, neural networks). The Bellman backup then becomes a regression target, as in **Fitted Value Iteration** and **Deep Q-Networks (DQN)**:

$$L(\theta) = \mathbb{E}\!\left[ \left( r + \gamma \max_{a'} Q(s', a'; \theta^-) - Q(s, a; \theta) \right)^2 \right]$$

where $\theta^-$ are the parameters of a periodically updated **target network**. Combining function approximation, bootstrapping, and off-policy learning (the **deadly triad**) can cause divergence, since the composed operator is no longer guaranteed to be a contraction. Stabilizers include target networks, replay buffers, and careful regularization, though guarantees remain limited.

#### Actor-Critic and Policy Gradient Links

Actor-critic methods learn a critic $V$ or $Q$ via Bellman-style updates and an actor via policy gradients, using the critic to reduce gradient variance (for example advantage $A(s, a) = Q(s, a) - V(s)$).

| Approach | Model Needed | State Space | Typical Robotics Use |
| --- | --- | --- | --- |
| **Tabular value/policy iteration** | Yes | Small, discrete | Grid navigation, task-level planning |
| **LQR / Riccati** | Linear model | Continuous | Stabilization, tracking |
| **DDP / iLQR** | Differentiable nonlinear model | Continuous, local | Trajectory optimization, MPC |
| **Q-learning / DQN** | No (model-free) | Discrete actions | Discrete-action control |
| **Actor-critic (for example SAC, PPO)** | No | Continuous | Locomotion, manipulation learning |
| **Fitted value iteration with a model** | Yes | Continuous, approximated | Model-based planning with function approximation |

---

### Partially Observable Problems

When the state is not directly observed, the problem is a **POMDP**. DP applies over the **belief state** $b(s)$, the posterior distribution over states given the history:

$$V^*(b) = \max_a \left[ \sum_s b(s) R(s, a) + \gamma \sum_{o} P(o \mid b, a)\, V^*\big(\tau(b, a, o)\big) \right]$$

where $\tau(b, a, o)$ is the Bayesian belief update. The belief space is continuous with dimension $|\mathcal{S}| - 1$, making exact solution very expensive (PSPACE-hard for finite horizons in general). Practical solvers use point-based value iteration (PBVI, SARSOP), online tree search (POMCP, DESPOT), or QMDP-style approximations.

---

### Other Classical DP Applications in Robotics and Automation

| Problem | State Definition | Recursion Sketch |
| --- | --- | --- |
| **Viterbi decoding (HMM state estimation)** | Best-path score ending in each hidden state | $\delta_t(j) = \max_i \delta_{t-1}(i)\, a_{ij}\, b_j(o_t)$ |
| **Dynamic Time Warping** | Alignment cost of two prefixes | $D(i,j) = d(i,j) + \min\{D(i-1,j),\, D(i,j-1),\, D(i-1,j-1)\}$ |
| **Knapsack / resource allocation** | Items considered and remaining capacity | $F(i, w) = \max\{F(i-1, w),\; v_i + F(i-1, w - w_i)\}$ |
| **Held-Karp TSP** | Visited subset and last city | $C(S, j) = \min_{i \in S \setminus \{j\}} C(S \setminus \{j\}, i) + d_{ij}$; $O(2^n n^2)$ |
| **Optimal sequencing / scheduling** | Completed-task subset and time | Bitmask DP over subsets |
| **Lattice-based motion planning** | Discretized pose (and time) on a state lattice | Shortest path over motion primitives |
| **Optimal stopping / replanning decisions** | Current information state | Threshold policy from backward recursion |

```python
import numpy as np

def dtw(a, b):
    """Dynamic Time Warping distance between two 1-D sequences."""
    n, m = len(a), len(b)
    D = np.full((n + 1, m + 1), np.inf)
    D[0, 0] = 0.0
    for i in range(1, n + 1):
        for j in range(1, m + 1):
            cost = abs(a[i - 1] - b[j - 1])
            D[i, j] = cost + min(D[i - 1, j], D[i, j - 1], D[i - 1, j - 1])
    return D[n, m]

ref = np.sin(np.linspace(0, 2 * np.pi, 60))
obs = np.sin(np.linspace(0, 2 * np.pi, 80) ** 1.05)  # time-warped version
print("DTW distance:", round(dtw(ref, obs), 4))
```

**Output** (approximate)

```plaintext
DTW distance: a small positive value, smaller than the plain pointwise distance
would suggest, because the alignment absorbs the time distortion.
```

---

### Handling the Curse of Dimensionality

The number of grid states grows as $M^d$ for $d$ dimensions with $M$ points each. Strategies to mitigate this include:

- **State abstraction and aggregation:** merge states with similar behavior or values.
- **Hierarchical decomposition:** options and MAXQ decompose tasks into subtasks with their own value functions.
- **Function approximation:** low-dimensional feature spaces or neural networks.
- **Structure exploitation:** linear-quadratic structure (LQR), separability, sparse interactions among subsystems.
- **Local methods:** DDP/iLQR and MPC solve only around the current trajectory instead of the whole state space.
- **Sampling-based DP:** RTDP, Monte Carlo tree search, and sparse sampling focus computation on reachable states.
- **Heuristic guidance:** A* and LAO* use admissible heuristics to expand only promising states.
- **Tensor / low-rank value representations** [Inference: effectiveness depends on whether the value function has low-rank structure].

---

### Implementation Guidelines

- **Define the state carefully.** Include every variable that influences future cost or constraints (for example velocity, battery, tool state, mode), and nothing more.
- **Discretization choices matter.** Coarse grids can give policies that are suboptimal or unsafe; interpolation of values between grid points reduces artifacts. Check sensitivity to resolution.
- **Vectorize backups.** Represent $P$ as arrays or sparse matrices and perform whole-sweep backups with array operations.
- **Choose the discount factor deliberately.** Values near 1 slow convergence (rate $\gamma^k$) and can cause numerical sensitivity; $\gamma$ also encodes how myopic the behavior is.
- **Use a terminal or absorbing structure** for episodic tasks so that values stay bounded.
- **Warm-start** value functions when the model changes slightly (for example after updating obstacle maps), and use prioritized sweeping to propagate local changes.
- **Verify optimality conditions numerically:** compute the Bellman residual $\|TV - V\|_\infty$ and confirm it is small.
- **Regularize DDP/iLQR** and use line searches; check that $Q_{uu}$ is positive definite.
- **Validate against a simulator** since DP optimality is with respect to the model, and model error can degrade real-world behavior. Behavior varies with model fidelity and discretization.

**Common pitfalls**

- Using a non-Markov state, which silently breaks the recursion.
- Treating discounted-reward code as cost-minimization (or the reverse) without flipping $\max$ and $\min$.
- Forgetting terminal-state handling, so terminal values get overwritten by backups.
- Applying Dijkstra to graphs with negative edges.
- Over-trusting neural value approximators near the edge of the training distribution.
- Ignoring stochastic slip or disturbances in the model, leading to policies that hug obstacles.

---

### Tools and Libraries

| Tool | Purpose |
| --- | --- |
| **NumPy / SciPy** | Array-based value iteration, Riccati solvers (`scipy.linalg.solve_discrete_are`) |
| **python-control** | LQR design (`control.dlqr`, `control.lqr`) |
| **Drake** | Optimal control, DP over grids (`DynamicProgramming` module), trajectory optimization |
| **Crocoddyl** | DDP/FDDP for robot trajectory optimization |
| **OpenAI Gymnasium** | Standard environments for RL and MDP experimentation |
| **Stable-Baselines3 / RLlib** | Reference implementations of RL algorithms based on approximate DP |
| **pomdp_py / POMDPs.jl** | POMDP modeling and solvers |
| **OMPL / lattice planners** | Graph search and sampling-based planning (shortest-path DP over roadmaps) |

Available features and interfaces may differ across versions.

---

### Conclusion

Dynamic Programming and Bellman optimality provide a unifying framework: whenever a problem decomposes into stages with a Markov state and additive cost, the value function obeys a recursion whose solution yields an optimal feedback policy. The same idea appears as the finite-horizon backward recursion, the contraction-based value and policy iteration of MDPs, the continuous-time HJB equation, the Riccati recursion of LQR, the local backward passes of DDP and iLQR, and the sample-based updates of reinforcement learning. Exact methods are limited by dimensionality, so practical robotic systems combine structure exploitation, local optimization, and function approximation to bring Bellman-style reasoning to high-dimensional problems.

**Key Points**

- The Principle of Optimality and the Markov property justify the Bellman recursion.
- The Bellman optimality operator is a $\gamma$-contraction, guaranteeing convergence of value iteration.
- LQR is the exact continuous DP solution for linear-quadratic problems; DDP/iLQR extend it locally to nonlinear systems.
- RL algorithms are sample-based or approximate versions of DP; function approximation can break contraction guarantees.
- Dimensionality is the central obstacle, addressed by abstraction, structure, and locality.

**Related Topics**

- Markov Decision Processes and Stochastic Shortest Path
- Hamilton-Jacobi-Bellman and Hamilton-Jacobi Reachability
- Linear Quadratic Regulator and Riccati Equations
- Differential Dynamic Programming and iLQR
- Model Predictive Control
- Reinforcement Learning and Temporal-Difference Methods
- Partially Observable Markov Decision Processes
- Graph Search and A* Variants
- Hierarchical Reinforcement Learning
- Approximate Dynamic Programming and Value Function Approximation
- Viterbi Algorithm and Hidden Markov Models