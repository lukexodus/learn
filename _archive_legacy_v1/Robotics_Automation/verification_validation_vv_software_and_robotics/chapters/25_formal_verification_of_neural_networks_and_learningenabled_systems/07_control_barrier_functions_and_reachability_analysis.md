## Control Barrier Functions and Reachability Analysis


### Overview

**Control Barrier Functions (CBFs)** and **reachability analysis** are two complementary formal frameworks for guaranteeing the safety of dynamical systems, including systems whose controllers are learned (neural networks, reinforcement-learning policies) or whose behavior is otherwise hard to characterize by inspection.

- **Reachability analysis** answers: *"Starting from a set of initial states, which states can the system reach, and does that set ever intersect an unsafe set?"* It is fundamentally an **analysis** tool: it takes a closed-loop system and produces a verdict.
- **Control Barrier Functions** answer: *"Can I find a function whose sublevel set is provably forward invariant, and can I use it to constrain the controller so that safety is maintained by construction?"* It is both an **analysis** and a **synthesis/enforcement** tool: it can certify a system or filter a controller's commands in real time.

In Verification & Validation (V&V) for software and robotics, both serve the same goal (a mathematical safety proof) but differ in horizon, computational profile, and role in the system architecture.

**Key Points**

- Reachability computes *sets of states over time*; CBFs certify *invariance of a set* without computing trajectories.
- Reachability is naturally **finite-horizon** and scales exponentially in state dimension for exact methods; CBFs give **infinite-horizon** guarantees but require finding a valid certificate.
- The two are linked through the **Hamilton–Jacobi (HJ) reachability** value function, which can itself be viewed as a (non-smooth) barrier function.
- Both are typically **model-based**: guarantees hold with respect to the assumed dynamics and disturbance bounds.

---

### Mathematical Foundations

#### System Classes

Most CBF theory targets **control-affine** systems:

$$\dot{x} = f(x) + g(x)\,u, \qquad x \in \mathbb{R}^n,\; u \in \mathcal{U} \subseteq \mathbb{R}^m$$

where $f$ and $g$ are locally Lipschitz. Reachability analysis handles the more general form:

$$\dot{x} = f(x, u, d), \qquad d \in \mathcal{D}$$

with $d$ a bounded disturbance (or adversarial input in the differential-game formulation).

#### Safe Sets and Forward Invariance

Define the **safe set** $\mathcal{C}$ as the zero-superlevel set of a continuously differentiable function $h : \mathbb{R}^n \to \mathbb{R}$:

$$\mathcal{C} = \{x \in \mathbb{R}^n : h(x) \ge 0\}$$



$$\partial\mathcal{C} = \{x : h(x) = 0\}, \qquad \mathrm{Int}(\mathcal{C}) = \{x : h(x) > 0\}$$

The set $\mathcal{C}$ is **forward invariant** under a controller if every trajectory starting in $\mathcal{C}$ remains in $\mathcal{C}$ for all $t \ge 0$. Safety is then the statement that $\mathcal{C}$ is forward invariant and $\mathcal{C} \cap \mathcal{X}_{\text{unsafe}} = \emptyset$.

**Example**

For a mobile robot with position $p \in \mathbb{R}^2$ avoiding a circular obstacle of radius $r$ centered at $p_o$:

$$h(p) = \|p - p_o\|^2 - r^2$$

Then $\mathcal{C}$ is the set of positions outside the obstacle, and $h(p) < 0$ means collision.

---

### Control Barrier Functions

#### Definition

A continuously differentiable function $h$ is a **Control Barrier Function** for $\dot{x} = f(x) + g(x)u$ on $\mathcal{C}$ if there exists an **extended class-$\mathcal{K}_\infty$ function** $\alpha$ (a strictly increasing, continuous function with $\alpha(0) = 0$) such that for all $x$ in a neighborhood of $\mathcal{C}$:

$$\sup_{u \in \mathcal{U}} \Big[ L_f h(x) + L_g h(x)\,u \Big] \;\ge\; -\alpha\big(h(x)\big)$$

where the Lie derivatives are:

$$L_f h(x) = \nabla h(x)^\top f(x), \qquad L_g h(x) = \nabla h(x)^\top g(x)$$

**Theorem (safety via CBF).** If $h$ is a CBF on $\mathcal{C}$ and a locally Lipschitz controller $u = k(x)$ satisfies, for all $x \in \mathcal{C}$,

$$L_f h(x) + L_g h(x)\,k(x) + \alpha\big(h(x)\big) \;\ge\; 0$$

then $\mathcal{C}$ is forward invariant. Intuitively, near the boundary ($h \to 0$), the constraint forces $\dot{h} \ge 0$, so the state cannot leave $\mathcal{C}$; deep in the interior, $\alpha(h)$ is large and the constraint is loose, allowing freedom.

#### Common Choices of $\alpha$

- **Linear:** $\alpha(h) = \gamma h$, $\gamma > 0$. Larger $\gamma$ allows the state to approach the boundary faster (less conservative, more aggressive). Smaller $\gamma$ gives more conservative behavior.
- **Nonlinear:** e.g., $\alpha(h) = \gamma h^3$, used to shape behavior near the boundary.

#### The CBF-QP Safety Filter

The most widely used enforcement mechanism is a **quadratic program (QP)** that minimally modifies a nominal (possibly learned) controller $u_{\text{nom}}(x)$:

$$u^*(x) = \arg\min_{u \in \mathcal{U}} \;\; \tfrac{1}{2}\,\|u - u_{\text{nom}}(x)\|^2$$



$$\text{s.t.} \quad L_f h(x) + L_g h(x)\,u + \alpha\big(h(x)\big) \;\ge\; 0$$

Because $h$ is fixed and $x$ is known at runtime, the constraint is **affine in $u$**, making this a small convex QP solvable in microseconds to milliseconds. This structure makes CBFs a natural **runtime assurance** layer for neural network controllers: the network proposes, the QP disposes.

```mermaid
flowchart LR
    S[State x] --> N[Nominal controller u_nom: NN / RL / human]
    S --> Q[CBF-QP safety filter]
    N --> Q
    Q --> U[Safe control u*]
    U --> P[Plant dynamics]
    P --> S
```

**Example**

```python
import numpy as np
import cvxpy as cp

def cbf_qp_filter(x, u_nom, f, g, h, grad_h, gamma=1.0, u_min=-1.0, u_max=1.0):
    """Minimal CBF-QP filter for a single-input control-affine system.

    x: state (n,), u_nom: nominal control (scalar)
    f(x): drift (n,), g(x): input matrix (n,)
    h(x): scalar barrier value, grad_h(x): gradient (n,)
    """
    Lfh = grad_h(x) @ f(x)
    Lgh = grad_h(x) @ g(x)

    u = cp.Variable()
    objective = cp.Minimize(0.5 * cp.square(u - u_nom))
    constraints = [
        Lfh + Lgh * u + gamma * h(x) >= 0,   # CBF condition
        u >= u_min, u <= u_max,               # actuator limits
    ]
    prob = cp.Problem(objective, constraints)
    prob.solve()

    if prob.status not in ("optimal", "optimal_inaccurate"):
        raise RuntimeError("CBF-QP infeasible: fall back to emergency behavior")
    return float(u.value)

# 1-D example: single integrator x_dot = u, keep x <= 5  ->  h(x) = 5 - x
f = lambda x: np.array([0.0])
g = lambda x: np.array([1.0])
h = lambda x: 5.0 - x[0]
grad_h = lambda x: np.array([-1.0])

x = np.array([4.8])
print(cbf_qp_filter(x, u_nom=1.0, f=f, g=g, h=h, grad_h=grad_h, gamma=2.0))
```

**Output**

With $x = 4.8$, $h = 0.2$, $\gamma = 2$: the constraint is $-u + 0.4 \ge 0 \Rightarrow u \le 0.4$. The filter clips the nominal command of $1.0$ down to $0.4$, slowing the approach to the boundary at $x = 5$.

#### High Relative-Degree Systems: Higher-Order CBFs

If $L_g h(x) \equiv 0$ (the input does not appear in $\dot h$), the constraint cannot influence safety directly. This occurs, for example, when $h$ depends on position but the input is acceleration (relative degree 2). The standard remedy is the **Higher-Order CBF (HOCBF)** or **Exponential CBF**: define a sequence

$$\psi_0(x) = h(x), \qquad \psi_{k}(x) = \dot\psi_{k-1}(x) + \alpha_k\big(\psi_{k-1}(x)\big)$$

and require the constraint on $\psi_{r-1}$, where $r$ is the relative degree, so the input appears in the final condition. Note that this requires **all** $\psi_k(x_0) \ge 0$ initially for the guarantee to hold.

#### Extensions

| Extension | Purpose | Key idea |
| --- | --- | --- |
| **Robust / ISSf-CBF** | Bounded disturbances or model error | Tighten the constraint by a margin proportional to the disturbance bound |
| **Stochastic CBF** | Noise-driven (SDE) dynamics | Uses the infinitesimal generator; yields probabilistic safety bounds |
| **Discrete-time CBF (DCBF)** | Sampled-data / digital implementation | Condition $h(x_{k+1}) \ge (1-\gamma)h(x_k)$ with $0 < \gamma \le 1$ |
| **Control Lyapunov–Barrier (CLF-CBF)** | Joint stability and safety | Combine a CLF and CBF in one QP, often with a slack variable on the CLF |
| **Learned CBFs** | Barrier defined by a neural network | Train $h_\phi$ from data, then verify conditions |
| **Measurement-robust CBF** | State-estimation error | Constrain using estimated state with an error bound |

#### Pitfalls of the CBF-QP

- **Infeasibility:** with input bounds $\mathcal{U}$, the CBF constraint may have no solution. A CBF must be valid *under* the actuation limits; otherwise the guarantee is vacuous. Handling: design $h$ with input constraints in mind, or add a slack variable (which sacrifices the hard guarantee) plus a fallback.
- **Conservatism:** a poorly chosen $h$ or small $\gamma$ produces overly cautious behavior (e.g., deadlock near obstacles).
- **Deadlock/local minima:** the filter can trap a robot at the boundary of a convex obstacle where $u_{\text{nom}}$ points into the obstacle.
- **Discretization gap:** a continuous-time CBF condition implemented at a finite control rate is not automatically safe; use DCBFs or margin terms.
- **Model mismatch:** guarantees depend on $f, g$; unmodeled dynamics can invalidate them.

---

### Reachability Analysis

#### Reachable Sets

Given a set of initial states $\mathcal{X}_0$, admissible inputs, and disturbances, the **forward reachable set** at time $t$ is:

$$\mathcal{R}(t; \mathcal{X}_0) = \Big\{\, x(t) \;\Big|\; x(0) \in \mathcal{X}_0,\; \dot x = f(x, u, d)\ \text{for admissible } u(\cdot), d(\cdot) \Big\}$$

The **reach tube** over $[0, T]$ is $\mathcal{R}_{[0,T]} = \bigcup_{t \in [0,T]} \mathcal{R}(t;\mathcal{X}_0)$. The system is safe over the horizon if $\mathcal{R}_{[0,T]} \cap \mathcal{X}_{\text{unsafe}} = \emptyset$.

The **backward reachable set (BRS)** is the set of states from which the system can (or must, depending on the game formulation) reach a target set $\mathcal{T}$ within time $T$. The **backward reachable tube (BRT)** aggregates over the whole interval. For safety, the BRT of the unsafe set is the set of states from which entering the unsafe set is unavoidable (under adversarial disturbance) or possible (under worst-case control).

#### Exact vs. Over-Approximate Methods

Exact reachable sets are computable only for restricted classes (e.g., certain linear systems with special initial-set shapes; low-dimensional nonlinear problems via PDE solvers). In practice, tools compute **over-approximations** $\overline{\mathcal{R}} \supseteq \mathcal{R}$ (sound for verification) or occasionally **under-approximations** $\underline{\mathcal{R}} \subseteq \mathcal{R}$ (useful for proving reachability or falsification). A verdict is asymmetric:

- $\overline{\mathcal{R}} \cap \mathcal{X}_{\text{unsafe}} = \emptyset \;\Rightarrow\;$ **safe** (a proof).
- $\overline{\mathcal{R}} \cap \mathcal{X}_{\text{unsafe}} \ne \emptyset \;\Rightarrow\;$ **inconclusive** (possibly a false alarm caused by over-approximation).

#### Families of Reachability Methods

**1. Set-propagation (flowpipe) methods**

Represent the reachable set with a set representation and propagate it through time steps.

| Representation | Properties |
| --- | --- |
| **Interval boxes** | Cheapest; suffer from severe wrapping effect |
| **Zonotopes** | Closed under linear maps and Minkowski sum; efficient in high dimension; not closed under intersection |
| **Polytopes / support functions** | Precise for linear systems; support functions scale well to high dimension |
| **Ellipsoids** | Closed-form for linear systems with bounded energy inputs |
| **Taylor models / polynomial zonotopes** | Track nonlinear dependencies; more precise for nonlinear dynamics |

For a linear time-invariant system $\dot x = Ax + Bu$ with $u \in \mathcal{U}$, the reachable set over a step $\delta$ is:

$$\mathcal{R}(t+\delta) = e^{A\delta}\,\mathcal{R}(t) \;\oplus\; \int_0^{\delta} e^{A s} B\,\mathcal{U}\, ds$$

where $\oplus$ denotes the Minkowski sum. Tools typically add a bloating term to cover the inter-step continuous evolution.

**2. Hamilton–Jacobi (HJ) reachability**

Formulates reachability as an optimal-control / differential-game problem and solves a PDE on a state-space grid. Let the target (unsafe) set be encoded as the zero-sublevel set of a Lipschitz function $l(x)$, i.e., $\mathcal{T} = \{x : l(x) \le 0\}$. The value function $V(x, t)$ solves the **Hamilton–Jacobi–Isaacs (HJI) variational inequality**:

$$\frac{\partial V}{\partial t} + \min\Big\{\,0,\; \max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} \nabla V(x,t)^\top f(x,u,d) \Big\} = 0, \qquad V(x, 0) = l(x)$$

(with time running backward from the target, and sign conventions varying across references). The backward reachable tube is then $\{x : V(x,t) \le 0\}$, and the optimal safety-preserving control can be read off from $\nabla V$.

- **Strengths:** handles nonlinear dynamics, bounded control and disturbance, and arbitrary (nonconvex) target sets; yields both the safe set and the least-restrictive safe controller.
- **Weakness:** grid-based, so cost scales exponentially with state dimension (the "curse of dimensionality"); practical for roughly up to 5–6 dimensions with standard solvers, with decomposition and learning-based approximations extending this. [Inference] The exact practical dimension limit depends on grid resolution and hardware.

**3. Abstraction, SMT, and Lyapunov-style methods**

Discretize the state space into a finite abstraction, or use $\delta$-complete SMT solvers to reason about bounded reachability of nonlinear systems.

**4. Data-driven and learning-based reachability**

- **Neural-network reachability tools** (for NN controllers in the loop) over-approximate the network output over a state set and combine it with a plant flowpipe.
- **Learned HJ value functions** (e.g., physics-informed networks approximating $V$) scale to higher dimensions but yield **approximate** rather than certified sets unless verified afterwards. [Unverified] Formal guarantees for such approximations require additional certification steps.
- **Sampling-based / conformal approaches** provide probabilistic coverage guarantees rather than deterministic soundness.

```mermaid
flowchart TD
    A[Closed-loop model + initial set + unsafe set] --> B{Dimension and nonlinearity}
    B -- Linear, high-dim --> C[Support functions / zonotopes]
    B -- Nonlinear, moderate-dim --> D[Taylor models / polynomial zonotopes]
    B -- Low-dim, game-theoretic, need controller --> E[HJ reachability PDE]
    B -- NN in loop --> F[NN bound propagation + plant flowpipe]
    C --> G[Over-approximate reach tube]
    D --> G
    E --> H[BRT + safe controller]
    F --> G
    G --> I{Intersects unsafe set?}
    I -- no --> J[SAFE: proof]
    I -- yes --> K[Refine or inconclusive]
    H --> J
```

**Example**

A minimal set-propagation reachability sketch for a linear system using zonotopes:

```python
import numpy as np

class Zonotope:
    """Z = { c + G @ xi : xi in [-1, 1]^m }"""
    def __init__(self, c, G):
        self.c = np.asarray(c, float)
        self.G = np.asarray(G, float)

    def linear_map(self, M):
        return Zonotope(M @ self.c, M @ self.G)

    def minkowski_sum(self, other):
        return Zonotope(self.c + other.c, np.hstack([self.G, other.G]))

    def interval_hull(self):
        r = np.abs(self.G).sum(axis=1)
        return self.c - r, self.c + r

def reach_linear(A, B, X0, U, delta, steps):
    """Discretized: x_{k+1} = Ad x_k + Bd u_k, u_k in U (zonotope).
    Uses forward-Euler-style discretization for illustration only.
    NOTE: does NOT bound inter-sample behavior; a rigorous tool must bloat the sets.
    """
    Ad = np.eye(A.shape[0]) + delta * A
    Bd = delta * B
    Z = X0
    tube = [Z]
    for _ in range(steps):
        Z = Z.linear_map(Ad).minkowski_sum(U.linear_map(Bd))
        tube.append(Z)
    return tube

# Damped oscillator with bounded force input
A = np.array([[0.0, 1.0], [-1.0, -0.5]])
B = np.array([[0.0], [1.0]])
X0 = Zonotope([0.0, 0.0], 0.1 * np.eye(2))
U = Zonotope([0.0], [[0.2]])

tube = reach_linear(A, B, X0, U, delta=0.05, steps=100)
lo, hi = tube[-1].interval_hull()
print("Final-step bounding box:", lo, hi)
```

**Output**

The printed box bounds the states reachable after 100 steps. Because the sketch uses a naive discretization without inter-sample bloating, it demonstrates the mechanics of set propagation but is **not** a sound verifier; production tools (e.g., CORA, JuliaReach, SpaceEx-style engines) add rigorous error terms.

---

### Relationship Between CBFs and Reachability

The two frameworks are formally connected:

- **HJ value function as a barrier.** The BRT of the unsafe set defines a **maximal control-invariant safe set** (the viability kernel). The HJ value function $V$ is a (generally non-smooth) barrier whose sublevel set is the largest set that can be kept safe under bounded control. A smooth CBF $h$ certifies an *inner approximation* of this maximal safe set.
- **Robust CBF and disturbances.** The disturbance margin in a robust CBF is the differential-game analogue of the worst-case disturbance in HJI.
- **Complementary computation.** CBFs check a *local differential inequality* (cheap, online); reachability computes a *global set* (expensive, typically offline).
- **Hybrid usage.** HJ reachability can generate a value function used to *construct or refine* a CBF (e.g., "reachability-based CBF" or value-function CBF), yielding an online filter whose safe set is derived from an offline global computation.

| Aspect | Control Barrier Functions | Reachability Analysis |
| --- | --- | --- |
| Core question | Is set $\mathcal{C}$ forward invariant under a constraint on $u$? | Which states can be reached from $\mathcal{X}_0$? |
| Horizon | Infinite (invariance) | Finite (typical), or fixed-point for invariance |
| Output | Certificate $h$, safe-control constraint | Reachable set / tube, value function |
| Online use | Real-time QP safety filter | Mostly offline; online variants exist (reachability-based planning) |
| Scaling | Polynomial in $n$ for QP; certificate search is the bottleneck | Exponential in $n$ for grid-based; polynomial for LTI set methods |
| Handles NN controller | Yes, as filter around NN or by verifying a learned $h$ | Yes, via NN bound propagation in the loop |
| Conservatism source | Choice of $h$, $\alpha$ | Over-approximation error (wrapping effect) |
| Failure mode | QP infeasibility, deadlock | Inconclusive verdict from over-approximation |

---

### Application to Learning-Enabled Systems

#### Pattern 1: Safety Filter Around an Untrusted Policy

A CBF-QP wraps a neural or RL policy. Verification effort concentrates on the **filter and its assumptions** rather than the black-box policy:

1. Verify (or prove analytically) that $h$ is a valid CBF under the actuation limits.
2. Prove QP feasibility over $\mathcal{C}$.
3. Validate model fidelity and disturbance bounds.
4. The policy can be retrained freely without invalidating the safety proof, provided the filter and model are unchanged.

#### Pattern 2: Verified Neural Barrier Certificates

Train a network $h_\phi$ so that:

- $h_\phi(x) \ge 0$ on initial states,
- $h_\phi(x) < 0$ on unsafe states,
- $\nabla h_\phi(x)^\top \big(f(x) + g(x)k(x)\big) + \alpha(h_\phi(x)) \ge 0$ on the region near $\{h_\phi = 0\}$.

Then use a **verifier** (SMT solver such as dReal, or bound-propagation/branch-and-bound) to search for violating states. A counterexample is fed back to training (counterexample-guided inductive synthesis). [Inference] Termination of this loop is not guaranteed in general.

#### Pattern 3: Reachability of the Neural-Controller Closed Loop

Compute an over-approximate reach tube of the plant with the NN in the loop (see NN-controller verification tools), certifying a bounded-horizon property. This is the standard route when the *controller itself* must be verified rather than filtered.

#### Pattern 4: Reachability-Derived Safety Monitors

Precompute a BRT offline; at runtime, evaluate whether the current state lies inside it (a lookup). If so, switch to the least-restrictive safe controller from HJ reachability.

**Conclusion**

CBFs suit scenarios demanding **low-latency enforcement** and long-horizon invariance when a good barrier can be found; reachability suits scenarios demanding **exhaustive analysis of a fixed closed loop** or a **globally optimal safe set** in low dimension. Practical assurance cases often combine both, adding falsification and runtime monitoring.

---

### Worked Design Example: Robot Collision Avoidance

**Setup.** A unicycle-like robot with a single-integrator approximation $\dot p = u$, $\|u\| \le u_{\max}$, must avoid a circular obstacle. Its goal-seeking policy is a neural network $u_{\text{nom}} = \pi_\theta(p, p_{\text{goal}})$.

**Barrier.** $h(p) = \|p - p_o\|^2 - (r + m)^2$, where $m$ is a safety margin covering localization error.

**Constraint.** Since $f = 0$ and $g = I$:

$$2\,(p - p_o)^\top u + \gamma\, h(p) \;\ge\; 0$$

**Feasibility check.** With $\|u\| \le u_{\max}$, the best achievable left-hand side is $2\,\|p - p_o\|\, u_{\max} + \gamma h(p)$ (choosing $u$ pointing directly away from the obstacle). This is nonnegative whenever $h(p) \ge 0$ and $u_{\max} > 0$, so the QP is feasible everywhere in $\mathcal{C}$.

**Verification checklist:**

1. Confirm $h$ is a valid CBF under $\|u\| \le u_{\max}$ (shown above).
2. Choose $\gamma$ so the tolerable approach speed at the boundary matches required responsiveness.
3. Account for **discretization**: at control period $\delta$, use a DCBF or add a margin so $h(p_{k+1}) \ge (1-\gamma)h(p_k)$ holds for the actual implementation.
4. Account for **model mismatch** (real robot has non-holonomic constraints and actuation lag) via a robust margin or a higher-order CBF on the true dynamics.
5. Cross-check with reachability: compute the reach tube of the closed loop (NN + filter) from the initial set and confirm disjointness from the unsafe set as an independent test of the model.
6. Handle **deadlock** by adding a tangential component or a higher-level planner, since the filter alone does not guarantee goal reaching.

---

### Tools and Software

| Tool / Library | Focus | Notes |
| --- | --- | --- |
| **hj_reachability / OptimizedDP / helperOC / BEACLS** | HJ reachability (grid-based PDE solvers) | Various implementations (JAX, C++/CUDA, MATLAB) |
| **CORA** (MATLAB) | Zonotope / polynomial-zonotope reachability, NN verification | Broad hybrid-system support |
| **JuliaReach (ReachabilityAnalysis.jl)** | Set-propagation flowpipes | Julia ecosystem |
| **Flow*** | Taylor-model flowpipes for nonlinear hybrid systems |  |
| **NNV** | Star-set reachability incl. NN controllers | MATLAB |
| **dReal** | $\delta$-complete SMT for barrier verification |  |
| **cvxpy / OSQP / qpOASES** | Solving the CBF-QP | OSQP and qpOASES are common in real-time contexts |
| **safe-control-gym, CBF-related toolkits** | Benchmarking safe learning and CBF-based control | [Unverified] Availability and API details vary by release; confirm against current documentation |

---

### Common Pitfalls and Verification Concerns

1. **Vacuous guarantees from wrong specifications.** An incorrectly defined $h$ or unsafe set makes a valid proof meaningless.
2. **Ignoring input constraints when certifying a CBF.** A CBF valid only with unbounded inputs fails on real actuators.
3. **Confusing over- and under-approximation.** Only over-approximations support safety proofs; under-approximations support falsification or reachability claims.
4. **Treating a grid-based HJ result as certified.** Numerical PDE solutions carry discretization error; rigorous safety needs error bounds or conservative margins. [Inference] Many practical uses treat them as high-fidelity approximations rather than proofs.
5. **Continuous-time proof, discrete-time implementation.** Sampling, latency, and quantization can violate guarantees.
6. **Noisy or delayed state estimates.** Safety is proven for the true state; the filter sees an estimate. Use measurement-robust formulations.
7. **Model mismatch.** Both approaches inherit the assumed dynamics; unmodeled effects require robustness margins or adaptive/learned uncertainty bounds.
8. **Learned certificates without verification.** A neural barrier that fits samples is not a proof; it must be checked against the barrier conditions over the whole domain.

---

**Related Topics**

- Control Lyapunov Functions and CLF-CBF quadratic programs
- Higher-Order and Exponential CBFs for high relative-degree systems
- Discrete-time and sampled-data CBFs
- Hamilton–Jacobi–Isaacs reachability and viability kernels
- Zonotope, polynomial-zonotope, and Taylor-model reachability
- Neural network controller verification in closed loop
- Learned barrier certificates and counterexample-guided synthesis
- Runtime assurance architectures (Simplex, shielding, safety monitors)
- Stochastic and probabilistic safety (stochastic CBFs, conformal reachability)
- Sum-of-squares (SOS) barrier certificate synthesis
- Robust and measurement-robust safety-critical control