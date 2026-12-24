## Dynamic Programming and Hamilton-Jacobi-Bellman Equation


### Overview

Dynamic Programming (DP), formalized by Richard Bellman in the 1950s, is a method for solving multi-stage decision problems by exploiting the **Principle of Optimality**: an optimal policy has the property that, regardless of the initial state and initial decision, the remaining decisions must constitute an optimal policy with respect to the state resulting from the first decision. Applied to continuous-time optimal control, this principle yields a partial differential equation — the **Hamilton-Jacobi-Bellman (HJB) equation** — whose solution is the optimal **value function**, from which an optimal feedback control law can be extracted directly. This is the central alternative to Pontryagin's Minimum Principle for solving optimal control problems, and it is the theoretical foundation underlying Linear Quadratic Regulator (LQR) design and much of Reinforcement Learning.

### The Principle of Optimality and the Value Function

Define the **value function** (also called cost-to-go) $V(x, t)$ as the minimum achievable cost from state $x$ at time $t$ onward to the final time $t_f$:

$$V(x, t) = \min_{u(\cdot)} \left[ \Phi(x(t_f), t_f) + \int_t^{t_f} L(x(\tau), u(\tau), \tau) \, d\tau \right]$$

subject to $\dot{x}(\tau) = f(x(\tau), u(\tau), \tau)$ and $x(t) = x$.

The Principle of Optimality states that this minimization can be split into an immediate decision over a small interval $[t, t+dt]$ plus the optimal cost-to-go from the resulting state:

$$V(x, t) = \min_{u(\cdot)} \left[ \int_t^{t+dt} L \, d\tau + V(x(t+dt), t+dt) \right]$$

This recursive relationship is the discrete-time DP **Bellman equation** in embryonic continuous-time form, and taking the limit $dt \to 0$ produces the HJB PDE.

### Discrete-Time Dynamic Programming (Bellman Equation)

For a discrete-time system $x_{k+1} = f(x_k, u_k, k)$ over horizon $N$, minimizing $J = \Phi(x_N) + \sum_{k=0}^{N-1} L(x_k, u_k, k)$, the Bellman equation is solved by **backward recursion**:

$$V_N(x) = \Phi(x)$$



$$V_k(x) = \min_{u_k \in U} \left[ L(x, u_k, k) + V_{k+1}(f(x, u_k, k)) \right], \quad k = N-1, \dots, 0$$

The optimal control at stage $k$ is the minimizer:

$$u_k^*(x) = \arg\min_{u_k \in U} \left[ L(x, u_k, k) + V_{k+1}(f(x, u_k, k)) \right]$$

Critically, this recursion computes $V_k(x)$ for **every** state $x$ in the state space at every stage, not just along one trajectory — the result is a full feedback policy $u_k^*(x)$, valid for any initial condition, not a single open-loop trajectory. This is the key structural distinction from Pontryagin's Minimum Principle, which produces one trajectory per boundary condition.

```mermaid
flowchart RL
    subgraph Backward Recursion
    VN[V_N x = Phi x, terminal cost] --> VNm1[V_N-1 x = min_u L + V_N of next state]
    VNm1 --> VNm2[V_N-2 x = min_u L + V_N-1 of next state]
    VNm2 --> Vdots[...]
    Vdots --> V0[V_0 x = optimal cost-to-go from start]
    end
```

### The Hamilton-Jacobi-Bellman Equation (Continuous Time)

Taking the continuous-time limit of the Bellman recursion (via Taylor expansion of $V(x(t+dt), t+dt)$ and letting $dt \to 0$) yields the HJB partial differential equation:

$$-\frac{\partial V}{\partial t}(x,t) = \min_{u \in U} \left[ L(x, u, t) + \nabla_x V(x,t)^T f(x, u, t) \right]$$

with boundary condition $V(x, t_f) = \Phi(x, t_f)$.

This is a **first-order, generally nonlinear PDE** in $V(x,t)$, solved backward in time from the known terminal condition. Once $V(x,t)$ is known over the relevant region of state space, the optimal feedback control is recovered pointwise:

$$u^*(x,t) = \arg\min_{u \in U} \left[ L(x, u, t) + \nabla_x V(x,t)^T f(x, u, t) \right]$$

Note the term inside the minimization is structurally identical to the **Hamiltonian** from Pontryagin's Minimum Principle, $H(x, u, \lambda, t) = L(x,u,t) + \lambda^T f(x,u,t)$, with the costate $\lambda$ replaced by the value function gradient $\nabla_x V$. This identity, $\lambda^*(t) = \nabla_x V(x^*(t), t)$ along the optimal trajectory, is the formal bridge connecting the two frameworks: PMP's costate equation is the method of characteristics applied to the HJB PDE.

**Time-invariant (infinite-horizon or steady-state) case**: for autonomous systems with a stationary value function, $\partial V/\partial t = 0$, and the HJB equation reduces to a static PDE:

$$0 = \min_{u \in U} \left[ L(x, u) + \nabla_x V(x)^T f(x, u) \right]$$

### Worked Example: Linear Quadratic Regulator (LQR) via HJB

The LQR problem is the canonical case where HJB admits a closed-form analytical solution. System dynamics:

$$\dot{x} = Ax + Bu$$

Cost functional (infinite horizon):

$$J = \int_0^\infty \left( x^T Q x + u^T R u \right) dt, \quad Q \succeq 0, \, R \succ 0$$

**Ansatz**: guess the value function is quadratic in the state, $V(x) = x^T P x$ for some symmetric positive semi-definite matrix $P$. Substituting into the steady-state HJB equation:

$$0 = \min_u \left[ x^T Q x + u^T R u + 2x^T P (Ax + Bu) \right]$$

Since the bracketed expression is a smooth, strictly convex quadratic in $u$ (as $R \succ 0$) and $U = \mathbb{R}^m$ is unconstrained, the minimum is found via the interior stationarity condition $\partial H/\partial u = 0$:

$$2u^T R + 2x^T P B = 0 \implies u^* = -R^{-1} B^T P x$$

This confirms the LQR solution is a **linear state feedback law** $u^* = -Kx$ with $K = R^{-1}B^T P$. Substituting $u^*$ back into the HJB equation and requiring the resulting scalar equation to hold for all $x$ yields the **Algebraic Riccati Equation (ARE)**:

$$A^T P + PA - PBR^{-1}B^T P + Q = 0$$

$P$ is solved numerically (e.g., via eigenvalue decomposition of the associated Hamiltonian matrix, or iteratively) and is available in standard numerical libraries (e.g., `scipy.linalg.solve_continuous_are`, MATLAB's `lqr`/`care`). This derivation demonstrates concretely how HJB reduces an infinite-dimensional feedback synthesis problem to a finite-dimensional matrix equation, for the special case of linear dynamics and quadratic cost.

### Viscosity Solutions and Non-Smoothness

A significant theoretical complication: for general nonlinear systems, the value function $V(x,t)$ is frequently **not differentiable everywhere**, even when $f$, $L$, and $\Phi$ are smooth — trajectories can develop "kinks" where multiple optimal paths merge (analogous to shock formation in fluid dynamics). Classical (pointwise-differentiable) solutions to the HJB PDE may not exist, which is a serious issue since the equation is derived assuming $\nabla_x V$ exists.

The resolution, due to Crandall and Lions (1983), is the notion of a **viscosity solution**: a weak solution concept defined via test functions that touch $V$ from above and below, which is provably the *unique* solution matching the true value function even at non-differentiable points. [Inference] Practically, this means numerical HJB solvers must use schemes (e.g., upwind finite-difference schemes, semi-Lagrangian schemes) that are provably convergent to the viscosity solution, rather than naive finite-differencing, which can converge to a spurious non-viscosity weak solution.

### Curse of Dimensionality

The dominant practical limitation of the HJB/DP approach is the **curse of dimensionality**: to compute $V(x,t)$ via grid-based backward recursion or PDE solvers (e.g., finite differences, level-set methods), the state space must be discretized, and the number of grid points grows exponentially with state dimension $n$. For $n \gtrsim 5$–$6$, direct grid-based HJB solution becomes computationally intractable on standard hardware. This motivates:

- **Pontryagin's Minimum Principle / indirect and direct trajectory optimization methods**, which sidestep full state-space discretization by solving for a single trajectory (see Pontryagin's Minimum Principle).
- **Approximate Dynamic Programming (ADP)** and **Reinforcement Learning**, which approximate $V(x)$ (or the related $Q(x,u)$ function) using function approximators (e.g., neural networks) fit via sampled trajectories rather than exhaustive grids — this is the core theoretical link between classical optimal control and modern RL: value iteration, policy iteration, and Q-learning are sampled, approximate instantiations of the Bellman recursion.
- **Model Predictive Control (MPC)**, which solves a finite receding-horizon open-loop optimization (often via direct transcription) at each timestep rather than pre-computing a global value function.

### Comparison: HJB/Dynamic Programming vs. Pontryagin's Minimum Principle

| Aspect | HJB / Dynamic Programming | Pontryagin's Minimum Principle |
| --- | --- | --- |
| Solves for | Global value function $V(x,t)$ over state space | Single optimal trajectory $x^*(t), u^*(t)$ |
| Output type | Feedback policy $u^*(x,t)$ | Open-loop control (function of time only) |
| Optimality | Sufficient (global minimum, if solved exactly) | Necessary only (candidate extremal) |
| Scaling | Exponential in state dimension (curse of dimensionality) | Scales with boundary value problem size, generally better for moderate-high dimension |
| Typical solution method | Grid-based PDE solvers, value/policy iteration | Indirect shooting, direct collocation |
| Handles constraints on $u$ | Naturally, via constrained pointwise minimization | Naturally, via constrained pointwise minimization |

### Diagram: HJB Backward Solve and Feedback Extraction (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 380" font-family="sans-serif">
<text x="370" y="26" font-size="17" font-weight="bold" text-anchor="middle">HJB Solve and Feedback Extraction (svg_diagram)</text>
<rect x="270" y="50" width="200" height="55" rx="8" fill="#eafaf0" stroke="#2f9e44" stroke-width="1.5" />
<text x="370" y="72" font-size="12" text-anchor="middle" font-weight="bold">Terminal Condition</text>
<text x="370" y="90" font-size="11" text-anchor="middle">V(x, tf) = Phi(x, tf)</text>
<line x1="370" y1="105" x2="370" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="220" y="145" width="300" height="70" rx="8" fill="#fef3e6" stroke="#e8730c" stroke-width="1.5" />
<text x="370" y="168" font-size="12" text-anchor="middle" font-weight="bold">HJB PDE, solved backward in time</text>
<text x="370" y="186" font-size="11" text-anchor="middle">-dV/dt = min_u [ L + grad_x V . f ]</text>
<text x="370" y="202" font-size="10" text-anchor="middle" fill="#555">over full state-space grid at each t</text>
<line x1="370" y1="215" x2="370" y2="250" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="245" y="255" width="250" height="55" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="370" y="277" font-size="12" text-anchor="middle" font-weight="bold">Value Function V(x,t)</text>
<text x="370" y="295" font-size="11" text-anchor="middle">stored/approximated over state space</text>
<line x1="370" y1="310" x2="370" y2="335" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="200" y="340" width="340" height="35" rx="8" fill="#f3f0fc" stroke="#7048e8" stroke-width="1.5" />
<text x="370" y="362" font-size="12" text-anchor="middle" font-weight="bold">u*(x,t) = argmin_u [ L + grad_x V . f ] — feedback law</text>
</svg>

### Application to Robotics and Automation

- **LQR/LQG controllers**: the dominant closed-form application of HJB in robotics — used for stabilizing linearized dynamics of manipulators, drones, and balancing robots (e.g., inverted pendulum, segway-type platforms) around an operating point.
- **Reinforcement learning for control**: value-based RL methods (Q-learning, Deep Q-Networks, Actor-Critic) are sampled approximations of the Bellman/HJB recursion applied to robot state spaces too large or poorly modeled for exact PDE solution.
- **Reachability analysis and safety verification**: HJB reachability (via level-set methods, e.g., the `helperOC`/`optimized_dp` toolboxes) computes backward-reachable sets for collision avoidance guarantees in autonomous vehicles and multi-robot systems — a direct application of the viscosity-solution HJB machinery to safety rather than cost minimization.
- **Approximate/neural HJB solvers**: [Inference] recent research directions (e.g., physics-informed neural networks for HJB, DeepReach) target higher-dimensional systems (10+ states) by using neural network function approximation instead of grid discretization, though these methods are less mature and less standard in production robotics pipelines than direct trajectory optimization or classical LQR.

### Key Points

- DP's Principle of Optimality decomposes a multi-stage decision problem into a recursive relationship between adjacent-stage value functions.
- The continuous-time limit is the HJB PDE, whose solution $V(x,t)$ yields a globally optimal **feedback** policy, unlike PMP's single trajectory.
- LQR is the primary closed-form, exactly-solvable instance of HJB in robotics, reducing to the Algebraic Riccati Equation.
- Non-smooth value functions require the viscosity-solution framework for a well-posed, unique notion of solving the HJB PDE.
- The curse of dimensionality is the central practical obstruction, motivating trajectory-based methods (PMP, direct transcription) and sampled/approximate methods (RL, ADP) for higher-dimensional systems.

**Related Topics**

- Pontryagin's Minimum Principle
- Linear Quadratic Regulator (LQR) and Linear Quadratic Gaussian (LQG) Control
- Algebraic Riccati Equation, solution methods
- Reinforcement Learning: Value Iteration, Policy Iteration, Q-Learning
- Model Predictive Control (MPC)
- Hamilton-Jacobi Reachability Analysis for Safety Verification
- Viscosity Solutions of Partial Differential Equations