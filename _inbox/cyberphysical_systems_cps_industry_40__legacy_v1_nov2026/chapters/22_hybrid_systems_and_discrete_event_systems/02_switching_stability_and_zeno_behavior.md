## Switching Stability and Zeno Behavior


### Overview

A **hybrid system** combines continuous-time dynamics (differential equations) with discrete events (mode switches, resets, logic). In Cyber-Physical Systems (CPS) and Industry 4.0, such systems appear in PLC-supervised process control, power converters, gear-shifting drivetrains, thermostat and HVAC controllers, robot contact and locomotion, traffic and manufacturing line control, and networked control with scheduling.

Two properties are fundamental to the safe and meaningful operation of hybrid systems:

- **Switching stability**: whether the overall system remains stable (Lyapunov sense) when the active mode changes over time, even if each individual mode is stable.
- **Zeno behavior**: whether the system executes infinitely many discrete transitions in a finite amount of time, which makes the model's execution ill-defined beyond the accumulation point and which breaks simulation and implementation.

**Key Points**

- Stability of each subsystem does not imply stability of the switched system.
- Instability can be created by switching; stability can be created by switching among unstable modes.
- Zeno behavior is a modeling artifact (idealized instantaneous switching) that can appear in physical models with impacts and in sliding-mode or hysteresis-free controllers.
- Both topics require analysis of the *switching signal* (what rule or constraint governs when and how often switches occur).

---

### Part I: Switching Stability

#### Switched System Model

A switched system is described by

$$\dot{x}(t) = f_{\sigma(t)}(x(t)), \quad x \in \mathbb{R}^n, \quad \sigma : [0,\infty) \to \mathcal{P} = \{1, 2, \dots, N\}$$

where $\sigma(t)$ is a piecewise-constant **switching signal** and each $f_p$ is a vector field (locally Lipschitz). For the linear case:

$$\dot{x}(t) = A_{\sigma(t)} x(t)$$

A **hybrid automaton** generalizes this with guards, invariants, and reset maps:

$$\mathcal{H} = (Q, X, \text{Init}, f, \text{Inv}, E, G, R)$$

- $Q$: finite set of discrete modes
- $X \subseteq \mathbb{R}^n$: continuous state space
- $f(q,x)$: vector field in mode $q$
- $\text{Inv}(q)$: invariant (domain) set of mode $q$
- $E \subseteq Q \times Q$: edges (transitions)
- $G(e)$: guard set enabling edge $e$
- $R(e,x)$: reset map applied on transition

#### Types of Switching Signals

| Class | Description | Typical Stability Tool |
| --- | --- | --- |
| **Arbitrary switching** | $\sigma$ is any piecewise-constant signal | Common Lyapunov function (CLF) |
| **State-dependent switching** | $\sigma = \sigma(x)$, defined by regions or guards | Piecewise or multiple Lyapunov functions, S-procedure |
| **Time-dependent constrained** | Constraints on dwell time or switching frequency | Dwell-time, average dwell-time (ADT) |
| **Designed (controlled) switching** | $\sigma$ chosen to stabilize | Min-projection, Lyapunov-based switching, convexity of $\sum \alpha_p A_p$ |

#### Why Stable Subsystems Can Yield an Unstable Switched System

Consider two Hurwitz matrices $A_1, A_2 \in \mathbb{R}^{2\times 2}$. If the trajectory is switched so that it always moves along the "outward" portion of each mode's flow (for example, switching when the trajectory crosses axes where the energy of mode 1 is decreasing but the energy of mode 2 is momentarily increasing), the trajectory can spiral outward without bound. Each mode's eigenvalues have negative real part, but the transient growth of non-normal systems, combined with well-chosen switching instants, causes divergence.

A well-known illustration uses two stable focus-like systems whose level sets (ellipses) are rotated relative to each other. Switching to whichever mode increases a common quadratic norm yields unbounded growth.

**Key Points**

- The eigenvalues of $A_p$ alone do not determine switched stability.
- Stability under arbitrary switching requires a condition on the *family* $\{A_p\}$, not on each member.

#### Stability Under Arbitrary Switching

**Common Lyapunov Function (CLF).** If there exists a continuously differentiable, positive definite, radially unbounded $V(x)$ such that

$$\nabla V(x)^\top f_p(x) < 0 \quad \forall x \neq 0, \ \forall p \in \mathcal{P}$$

then the switched system is **globally uniformly asymptotically stable (GUAS)** under arbitrary switching.

For linear systems with a quadratic CLF $V(x) = x^\top P x$, the condition becomes a set of **Linear Matrix Inequalities (LMIs)**:

$$P \succ 0, \qquad A_p^\top P + P A_p \prec 0 \quad \forall p$$

This is a convex feasibility problem solvable with semidefinite programming (SDP) solvers.

**Necessary and Sufficient Conditions (linear case).**

- GUAS under arbitrary switching is equivalent to the existence of a (possibly non-quadratic) convex CLF. Quadratic CLFs are sufficient but not necessary in general.
- For $N=2$ with second-order systems, there are frequency-domain and algebraic tests. For commuting matrices ($A_pA_q = A_qA_p$ for all $p,q$) with all $A_p$ Hurwitz, a CLF exists and the switched system is GUAS.
- If the Lie algebra generated by $\{A_p\}$ is solvable, then (for Hurwitz $A_p$) the switched system is GUAS (Lie-algebraic criterion). The commutative case is a special case.

**Joint Spectral Radius (discrete-time).** For the switched discrete-time system $x_{k+1} = A_{\sigma_k} x_k$:

$$\rho(\mathcal{A}) = \lim_{k\to\infty} \max_{A_{i_j}\in\mathcal{A}} \|A_{i_k}\cdots A_{i_1}\|^{1/k}$$

The system is stable under arbitrary switching iff $\rho(\mathcal{A}) < 1$. Computing or deciding $\rho(\mathcal{A})<1$ is computationally hard in general (it is undecidable for the general matrix-set boundedness question in some formulations, so approximations are used).

#### Stability Under Constrained Switching

**Dwell Time.** A switching signal has dwell time $\tau_d > 0$ if consecutive switching instants satisfy $t_{k+1} - t_k \ge \tau_d$.

For linear systems where each $A_p$ is Hurwitz, there exist constants $M_p \ge 1, \lambda_p > 0$ such that

$$\|e^{A_p t}\| \le M_p e^{-\lambda_p t}$$

If the dwell time is large enough, the decay within each mode dominates the transient growth caused by switching, and the switched system is exponentially stable. A sufficient bound can be derived from the Lyapunov functions of each mode:

$$\tau_d > \frac{\ln \mu}{\lambda_0}$$

where $\mu \ge 1$ bounds the ratio $V_q(x)/V_p(x)$ between any two mode Lyapunov functions and $\lambda_0 > 0$ is a common decay rate such that $\dot V_p \le -2\lambda_0 V_p$.

**Average Dwell Time (ADT).** Let $N_\sigma(t,s)$ denote the number of switches in $(s,t)$. The signal has ADT $\tau_a$ if

$$N_\sigma(t,s) \le N_0 + \frac{t-s}{\tau_a} \quad \forall t \ge s \ge 0$$

with chatter bound $N_0 \ge 0$.

**Theorem (Hespanha–Morse, ADT).** Suppose there exist $C^1$ functions $V_p$ with

$$\alpha_1(\|x\|) \le V_p(x) \le \alpha_2(\|x\|), \quad \nabla V_p^\top f_p \le -2\lambda_0 V_p, \quad V_p(x) \le \mu V_q(x) \ \forall p,q$$

Then the switched system is GUAS for every switching signal with

$$\tau_a > \tau_a^* = \frac{\ln \mu}{2\lambda_0}$$

(the exact constant depends on the convention used for $\dot V_p$ decay rate; here $\dot V_p \le -2\lambda_0 V_p$.)

**Key Points**

- ADT allows occasional fast switching ("bursts") as long as the long-run average rate is bounded.
- Dwell time is a special case of ADT with $N_0 = 1$.
- Reducing the Lyapunov mismatch $\mu$ lowers the required ADT.

#### Multiple Lyapunov Functions (MLF)

When no CLF exists, each mode $p$ can have its own $V_p$. Stability follows if the values of $V_p$ at successive *activations* of the same mode form a decreasing sequence.

**Branicky's MLF condition.** Let $t_k$ be the instants at which mode $p$ is entered. If

$$V_p(x(t_{k+1})) < V_p(x(t_k))$$

for consecutive activations of mode $p$, and each $V_p$ is non-increasing while mode $p$ is active, then the origin is Lyapunov stable. Strict decrease gives asymptotic stability.



```
V
|  \
|   \   mode 1 active
|    \_____
|          \   (V1 resumes lower)
|           \
+--------------------> t
```

(Conceptual: each $V_p$ may jump up at switching, but its value at re-entry must be below its value at previous entry.)

#### State-Dependent Switching and Piecewise Quadratic Functions

When switching occurs based on regions $\Omega_p$ of state space, a **piecewise quadratic Lyapunov function** (PWQ) is used:

$$V(x) = x^\top P_p x, \quad x \in \Omega_p$$

with continuity conditions across boundaries. The S-procedure relaxes the conditions to LMIs:

$$A_p^\top P_p + P_p A_p + \sum_{q} \beta_{pq} E_{pq}^\top \Theta_{pq} E_{pq} \prec 0$$

where $E_{pq}$ encodes region constraints and $\Theta_{pq}$ is a symmetric matrix with nonnegative entries.

#### Stabilization by Switching

Even if every $A_p$ is unstable, switching can stabilize the system. A sufficient condition: there exist $\alpha_p \ge 0$, $\sum \alpha_p = 1$, such that the convex combination

$$A_\alpha = \sum_p \alpha_p A_p$$

is Hurwitz. Then there is a state-dependent switching law that stabilizes the origin.

**Min-projection strategy.** Given $P \succ 0$ satisfying

$$\sum_p \alpha_p (A_p^\top P + P A_p) \prec 0$$

define

$$\sigma(x) = \arg\min_p \; x^\top (A_p^\top P + P A_p) x$$

This selects, at each state, the mode with the smallest (most negative) energy derivative, guaranteeing $\dot V < 0$ away from the origin. Note that this law may produce **sliding modes** and chattering at the boundaries between regions, which connects directly to Zeno behavior in Part II.

#### Hybrid Systems with Resets: Stability Notions

For hybrid automata with reset maps $R$, stability is expressed in terms of a **hybrid time domain** $(t,j)$ where $t$ is continuous time and $j$ is the jump count. A set $\mathcal{A}$ is:

- **Stable** if for each $\epsilon>0$ there exists $\delta>0$ such that solutions starting within $\delta$ of $\mathcal{A}$ remain within $\epsilon$ for all hybrid time.
- **Attractive** if solutions converge to $\mathcal{A}$ as $t+j \to \infty$.
- **Asymptotically stable** if stable and attractive.

**Hybrid Lyapunov condition** (Goebel–Sanfelice–Teel framework): there exist $V$ and $\alpha_1,\alpha_2 \in \mathcal{K}_\infty$ with

$$\langle \nabla V(x), f(x)\rangle \le -\rho(V(x)) \ \text{(flows)}, \qquad V(g(x)) - V(x) \le -\rho'(V(x)) \ \text{(jumps)}$$

for positive definite $\rho,\rho'$. The system is then asymptotically stable in hybrid time.

#### Example: Two-Mode Linear Switched System (Python)

**Example**

```python
import numpy as np
import cvxpy as cp
from scipy.linalg import expm

# Two Hurwitz matrices (non-commuting)
A1 = np.array([[-0.1,  1.0],
               [-5.0, -0.1]])
A2 = np.array([[-0.1,  5.0],
               [-1.0, -0.1]])

# 1) Check each subsystem is Hurwitz
for i, A in enumerate([A1, A2], start=1):
    print(f"A{i} eigenvalues:", np.linalg.eigvals(A))

# 2) Search for a common quadratic Lyapunov function via LMI
n = 2
P = cp.Variable((n, n), symmetric=True)
eps = 1e-6
constraints = [P >> eps * np.eye(n)]
for A in (A1, A2):
    constraints.append(A.T @ P + P @ A << -eps * np.eye(n))

prob = cp.Problem(cp.Minimize(0), constraints)
prob.solve(solver=cp.SCS)
print("CQLF status:", prob.status)

# 3) Simulate worst-case-like periodic switching
def simulate(tau, T=60.0, x0=np.array([1.0, 0.0])):
    x = x0.copy()
    t = 0.0
    mode = 0
    mats = [A1, A2]
    traj = [(t, np.linalg.norm(x))]
    while t < T:
        x = expm(mats[mode] * tau) @ x
        t += tau
        mode = 1 - mode
        traj.append((t, np.linalg.norm(x)))
    return np.array(traj)

for tau in (0.2, 1.0, 5.0):
    tr = simulate(tau)
    print(f"tau={tau}: final |x| = {tr[-1,1]:.3e}")
```

**Output**

The exact numbers depend on the matrices and solver, and the following is a qualitative expectation (behavior may vary with the chosen matrices and solver tolerances):

- Both subsystems report eigenvalues with negative real parts.
- The CQLF problem may be reported infeasible for strongly non-normal pairs like the above.
- For short dwell time $\tau$ the norm can grow or decay depending on the alignment between the modes; for sufficiently large $\tau$ the norm decays, illustrating a dwell-time stabilization effect.

#### Computational Tools for Switching Stability

| Tool / Method | Purpose |
| --- | --- |
| CVXPY, YALMIP, MATLAB LMI Toolbox | Solve CLF and PWQ LMIs |
| SOS programming (SOSTOOLS, SumOfSquares.jl) | Polynomial Lyapunov functions for nonlinear switched systems |
| JSR toolboxes (JSR Toolbox, `jsr` Python packages) | Bound joint spectral radius |
| SpaceEx, CORA, Flow*, JuliaReach | Reachability-based verification of hybrid automata |
| Simulink/Stateflow, Modelica | Simulation of switched and hybrid models |

---

### Part II: Zeno Behavior

#### Definition

An execution of a hybrid system is **Zeno** if it performs an infinite number of discrete transitions in a finite amount of continuous time. Formally, let $t_0 < t_1 < t_2 < \dots$ be the transition instants; the execution is Zeno if

$$\lim_{k\to\infty} t_k = t_\infty < \infty$$

The accumulation time $t_\infty$ is the **Zeno time** and the limit state is the **Zeno equilibrium** (or Zeno state).

Equivalently, in hybrid time domain $(t,j)$ terms, the domain is **Zeno** if it is infinite in $j$ but bounded in $t$.

**Key Points**

- Zeno behavior is not the same as chattering at a finite rate; the switching frequency diverges.
- Execution cannot be continued beyond $t_\infty$ using only the standard hybrid semantics, so the model is incomplete there.
- Zeno behavior arises from idealizations (rigid impacts, instantaneous switching, ideal relays) and often signals missing physical detail.

#### Classic Example: Bouncing Ball

A ball dropped from height $h_0$ with coefficient of restitution $c \in [0,1)$:

- Flow: $\dot{x}_1 = x_2, \ \dot{x}_2 = -g$
- Guard: $x_1 = 0 \wedge x_2 < 0$
- Reset: $x_2^+ = -c\, x_2$

After the $k$-th bounce the impact speed is $v_k = c^k v_0$ and the flight time between bounces is $\Delta t_k = 2 v_k / g$. The total time is a geometric series:

$$t_\infty = t_0 + \frac{v_0}{g} + \sum_{k=1}^{\infty} \frac{2 c^k v_0}{g} = t_0 + \frac{v_0}{g}\cdot\frac{1+c}{1-c}$$

(for the first flight time from release measured as $v_0/g$ to impact speed $v_0$, using the energy conservation from the initial height.) The series converges, so infinitely many bounces occur in finite time, and the ball comes to rest at $x_1 = 0$, $x_2 = 0$, which is the Zeno equilibrium.

```
(The next block is the diagram, formatted per workflow requirements.)
```

```mermaid
stateDiagram-v2
    [*] --> Flight
    Flight --> Flight : x1 = 0 and x2 < 0 / x2 := -c * x2
    note right of Flight
        flow: x1' = x2, x2' = -g
        invariant: x1 >= 0
        Zeno: infinite jumps in finite time
    end note
```

#### Classic Example: Two-Tank (Water-Level) System

Two tanks share a single pump. The pump fills the tank whose level is lower than a threshold $r$, switching instantly between tanks when the active tank's level equals the other's. With drain rates $v_1,v_2$ and inflow $w$ satisfying $w < v_1 + v_2$, both levels converge to a common value near $r$ and the switching accumulates:

```mermaid
stateDiagram-v2
    [*] --> Fill1
    Fill1 --> Fill2 : x2 <= r
    Fill2 --> Fill1 : x1 <= r
    note right of Fill1
        x1' = w - v1
        x2' = -v2
    end note
    note right of Fill2
        x1' = -v1
        x2' = w - v2
    end note
```

When $\min(x_1,x_2)$ reaches the threshold, the intertransition times shrink to zero, producing a Zeno execution.

#### Classification of Zeno Behavior

| Type | Description | Example |
| --- | --- | --- |
| **Genuine (isolated) Zeno** | Infinitely many *discrete* jumps converging in time to a Zeno state | Bouncing ball |
| **Chattering Zeno** | Rapid switching across a switching surface, with the continuous state approaching the surface | Ideal relay feedback, sliding mode |
| **Non-isolated / Zeno limit cycle** | Zeno execution that returns to a cyclic pattern after each accumulation, requiring continuation | Some systems with resets after accumulation |
| **Instantaneous Zeno / deadlock-like** | Infinite jumps at a single time instant without flow (zero dwell) | Reset map that maps back into the guard (cyclic resets) |
| **Stable vs unstable Zeno** | Zeno equilibrium is attractive (nearby executions are also Zeno) or repelling | Bouncing ball (stable) vs degenerate cases |

**Zeno vs Deadlock vs Blocking.** *Deadlock* means no execution can continue (no flow possible and no enabled transition). A Zeno execution is *non-blocking* up to $t_\infty$ but cannot be extended past it in the standard semantics.

#### Zeno Equilibria and Stability

A point $x^* \in \mathcal{Z}$ is a **Zeno equilibrium** if it is the limit of a Zeno execution. Zeno equilibria are typically located on the intersection of guards (the "switching manifold" corners).

**Lyapunov-like Zeno stability (Lamperski–Ames).** Let $\mathcal{Z}$ be a set of Zeno equilibria. For hybrid systems with a particular two-domain structure, there exist sufficient conditions (via a *first-quadrant* or *Lyapunov-like* condition) under which stability of the equilibrium of the continuous part (the "pre-impact" dynamics) *extends* to stability of the Zeno equilibrium. This idea underlies *Lagrangian hybrid systems* and underactuated bipedal walking analysis.

[Inference] The extension of stability results from non-Zeno to Zeno settings depends on the structure of the reset map and the geometry of the guards; it is not guaranteed in general.

#### Sufficient Conditions for Absence of Zeno Behavior

1. **Uniform dwell time.** If there is $\delta>0$ such that between any two jumps the continuous flow lasts at least $\delta$ time, no Zeno behavior can occur.
2. **Reset maps that leave guards.** If $R(e,x) \notin G(e')$ for all enabled subsequent edges $e'$ (with a strict margin), jumps cannot occur back-to-back, and with bounded flows the dwell time is bounded below.
3. **Acyclic discrete structure.** If the discrete graph of the automaton has no cycles (or every cycle passes through a state whose flow strictly leaves all guards), only finitely many discrete transitions are possible.
4. **Time-triggered guards.** If some clock $\dot{c}=1$ must reach a positive threshold before the cycle can repeat, then a dwell time bound exists.
5. **Linear-hybrid structure (rectangular automata, timed automata).** For timed automata with a *non-Zeno* assumption on the clock structure (e.g., a strongly non-Zeno condition: every cycle in the region graph resets some clock with a lower bound >0 and also lets time elapse), Zeno executions are excluded. Checking this is decidable.
6. **Inherent mathematical structure.** For some classes (e.g., planar hybrid systems with specific transversality), results characterize when Zeno executions exist.

**Key Points**

- Zeno-freeness is a *property of the model* and can be verified for restricted classes (timed automata) but is undecidable in general for rich hybrid systems.
- A **cycle** in the discrete graph combined with *contractive* resets (as in the bouncing ball) is a typical source of Zeno behavior.

#### Detection and Analysis of Zeno Behavior

**1. Static analysis of the discrete graph.** Identify cycles; for each cycle, compute the *cycle return map* (composition of flows and resets) and check whether the inter-jump times can shrink geometrically. If the return map is a contraction and the flow time between jumps is proportional to the state magnitude, a Zeno execution is likely.

**2. Return-time analysis.** For a cycle with return times $\Delta t_k$, if $\Delta t_{k+1} \le \lambda \Delta t_k$ with $\lambda<1$ uniformly, then $\sum \Delta t_k < \infty$ and the execution is Zeno.

For the bouncing ball:

$$\Delta t_{k+1} = c\,\Delta t_k \quad \Rightarrow \quad \sum_k \Delta t_k = \frac{\Delta t_0}{1-c}$$

**3. Numerical simulation indicators.** Simulators often exhibit:

- Rapidly shrinking step sizes and event-detection failures
- Event counts exceeding a threshold within a tiny time window
- Solver warnings (for example, "step size reduced below minimum" in variable-step solvers)

**4. Formal verification.** Reachability tools (e.g., SpaceEx, Flow*, CORA, JuliaReach, KeYmaera X) analyze reachable sets and may report an explosion in the number of discrete steps. Many tools bound the number of jumps and therefore do not conclusively prove or disprove Zeno behavior.

#### Regularization and Continuation Past Zeno Time

When the model must continue beyond $t_\infty$, several approaches exist.

**a) Temporal regularization (add delay).** Insert a small minimum dwell time or a *sampling delay* $\epsilon$ at each switching event. Switching is permitted only after $\epsilon$ time has passed since the last switch. This removes Zeno behavior but introduces a perturbation of size dependent on $\epsilon$.

**b) Spatial regularization (hysteresis).** Replace a single threshold $x = r$ by two thresholds $r \pm h$. Switch from mode $p$ to $q$ only after the state crosses $r - h$, and back only after crossing $r + h$. The hysteresis width $h>0$ ensures a minimum dwell time proportional to $h$ divided by the maximum speed.

$$\Delta t_{\min} \ge \frac{2h}{\sup \|f\|}$$

**c) Filippov regularization (sliding mode).** For vector fields discontinuous across a surface $S=\{s(x)=0\}$, the Filippov solution is a convex combination of the two vector fields:

$$\dot{x} = \lambda f_1(x) + (1-\lambda) f_2(x), \quad \lambda \in [0,1]$$

with $\lambda$ chosen so that $\dot{x}$ is tangent to $S$:

$$\lambda = \frac{\nabla s^\top f_2}{\nabla s^\top (f_2 - f_1)}$$

This continues the solution *along* the surface instead of chattering, giving a well-defined continuation.

**d) Zeno-state continuation by reset (Zeno-aware semantics).** Extend the hybrid automaton with an explicit *Zeno exit* transition applied at $t_\infty$: for example, in the bouncing ball, set the state to the resting configuration and enter a "contact" mode with constraint $\dot x_1 = 0$. This is a *mode-extension* technique used in rigid-body contact simulation (complementarity formulations).

**e) Complementarity and time-stepping.** For mechanical systems with unilateral constraints, use time-stepping schemes (Moreau–Jean) based on measure differential inclusions and linear complementarity problems (LCP). These produce numerically well-defined trajectories that handle accumulating impacts without detecting individual events.

**f) Sampled-data implementation.** In CPS software, switching decisions are made at sampling instants with period $T_s$. This enforces $\Delta t \ge T_s$ and eliminates Zeno behavior in the implementation (at the cost of possible loss of exact switching-surface behavior and, potentially, stability margin).

#### Relationship Between Switching Stability and Zeno Behavior

| Aspect | Switching Stability | Zeno Behavior |
| --- | --- | --- |
| Concern | Does the state converge when modes switch? | Does the *execution* exist for all time? |
| Key quantity | Lyapunov functions, dwell time | Accumulation of switching instants |
| Failure effect | Divergence/instability | Model breakdown, simulation stalls |
| Enabling conditions | Slow switching, common Lyapunov function | Contractive resets, state-dependent guards |
| Remedy | Dwell-time constraints, design of $\sigma$ | Hysteresis, delay, continuation semantics |

The two topics interact:

- **Dwell-time constraints** simultaneously help stability (ADT stability theorem) and rule out Zeno behavior (minimum time between jumps).
- **State-dependent stabilizing switching laws** (such as min-projection) may create sliding behavior, so one must check or regularize the Zeno-prone surfaces.
- **Zeno executions may be stable**: the state may converge asymptotically to a Zeno equilibrium while the hybrid-time domain is bounded in $t$; stability should then be analyzed in terms of the *hybrid time domain* $(t,j)$ and with $t_\infty$-aware definitions.
- **Stability analysis in hybrid time** (with the $t+j$ metric) naturally accommodates Zeno executions, which is not the case for stability defined only over $t \to \infty$.

#### Workflow for Analyzing a Hybrid CPS Model

```mermaid
flowchart TD
    A[Define hybrid automaton: modes, guards, invariants, resets] --> B{Individual modes stable?}
    B -- No --> C[Redesign modes or consider stabilization by switching]
    B -- Yes --> D{Common Lyapunov function via LMI?}
    D -- Yes --> E[GUAS under arbitrary switching]
    D -- No --> F{Switching constrained?}
    F -- Yes --> G[Apply dwell time / average dwell time bound]
    F -- No --> H[Try multiple or piecewise Lyapunov functions]
    G --> I{Discrete graph has cycles with contractive resets?}
    E --> I
    H --> I
    I -- Yes --> J[Compute return times and check Zeno]
    I -- No --> K[Zeno excluded by acyclic structure]
    J --> L{Zeno possible?}
    L -- Yes --> M[Regularize: hysteresis, delay, Filippov, continuation]
    L -- No --> N[Verify and implement]
    M --> N
    K --> N
```

#### Illustration: Switching Signal Classes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Switching Signals: Dwell Time vs Zeno (svg_diagram)</text>

<text x="20" y="50" font-weight="bold">Dwell-time signal (non-Zeno)</text>
<line x1="20" y1="110" x2="620" y2="110" stroke="#444" />
<polyline fill="none" stroke="#1f77b4" stroke-width="2" points="20,100 120,100 120,70 240,70 240,100 360,100 360,70 480,70 480,100 600,100" />
<text x="620" y="125" text-anchor="end">t</text>
<text x="20" y="70">σ(t)</text>
<line x1="120" y1="115" x2="240" y2="115" stroke="#d62728" />
<text x="180" y="130" text-anchor="middle" fill="#d62728">τ ≥ τd</text>

<text x="20" y="165" font-weight="bold">Zeno signal (switch times accumulate at t∞)</text>
<line x1="20" y1="260" x2="620" y2="260" stroke="#444" />
<polyline fill="none" stroke="#ff7f0e" stroke-width="2" points="20,250 140,250 140,220 260,220 260,250 340,250 340,220 410,220 410,250 460,250 460,220 500,220 500,250 525,250 525,220 540,220 540,250 548,250 548,220 553,220 553,250 556,250 556,220 558,220 558,250" />
<line x1="560" y1="200" x2="560" y2="265" stroke="#d62728" stroke-dasharray="4,3" />
<text x="560" y="195" text-anchor="middle" fill="#d62728">t∞</text>
<text x="620" y="275" text-anchor="end">t</text>
<text x="20" y="225">σ(t)</text>
</svg>

#### Industry 4.0 / CPS Application Contexts

- **Power electronics (DC–DC converters, inverters):** Ideal switching with hysteresis-free comparators can produce chattering; practical designs add hysteresis bands or fixed-frequency PWM, which enforces a minimum dwell time.
- **Thermostat and HVAC supervisory control:** Without hysteresis, a thermostat near the setpoint toggles unboundedly fast; deadband parameters implement spatial regularization.
- **Robotics (legged locomotion, manipulation with contact):** Impacts with contact surfaces yield Zeno behavior in rigid models; simulators use compliant contact or complementarity time-stepping.
- **Manufacturing cells and PLCs:** Scan-cycle execution (period $T_s$) inherently prevents Zeno behavior, but high-level discrete-event models (such as Petri nets or supervisory control models) must be checked for zero-time cycles.
- **Networked and event-triggered control:** Event-triggered schemes must prove a positive *minimum inter-event time* (MIET) to rule out Zeno behavior; this is a central design requirement and often achieved by adding a time-regularization term to the triggering rule.
- **Vehicle powertrain / gear shifting:** Mode logic with hysteresis and minimum-hold timers avoids shift hunting and ensures practical dwell time.
- **Traffic and logistics (AGV scheduling):** Switching among routing or priority rules at conflict points requires dwell-time-like guards to avoid oscillation.

#### Event-Triggered Control and Minimum Inter-Event Time

An event-triggered controller updates the control input when a condition such as

$$\|e(t)\| \ge \sigma \|x(t)\|, \quad e(t) = x(t_k) - x(t)$$

is violated. Under Lipschitz dynamics, the inter-event time satisfies a positive lower bound $\tau_{\min}>0$ that depends on the Lipschitz constant and $\sigma$. Because $\tau_{\min}>0$ holds uniformly, Zeno behavior is excluded and the stability result (ISS-based or Lyapunov-based) extends to infinite time. In the presence of disturbances or measurement noise, the bound can vanish, so designers add a *dwell-time floor* or a *mixed absolute-relative threshold* (for example, $\|e\| \ge \sigma\|x\| + \delta$).

#### Common Pitfalls

- Assuming stable modes imply stable switching, particularly with state-dependent guards.
- Using a Lyapunov function that decreases in each mode but is discontinuous in a way that increases across switches without an MLF accounting.
- Declaring a model Zeno-free by simulation alone: the event-detection tolerance of the solver can mask accumulation.
- Regularizing with a very small hysteresis $h$, which technically removes Zeno behavior but yields extremely high switching frequency in implementation (hardware may not realize it).
- Ignoring that discretization (sampling) can change stability: a switched system stable in continuous time can be unstable in its sampled version, and vice versa.
- Treating Filippov solutions as physically exact; in practice, unmodeled delays and hysteresis determine the actual chattering amplitude and frequency.

#### Design Checklist

1. Verify each mode's stability and compute decay rates $\lambda_p$.
2. Attempt a common (quadratic) Lyapunov function via LMI; if infeasible, compute mode Lyapunov functions $V_p$ and the mismatch $\mu$.
3. Derive required dwell time or ADT and enforce it in the supervisory logic (timers, minimum-hold states).
4. Inspect the discrete graph for cycles and compute return maps for Zeno risk.
5. Add hysteresis or minimum inter-event timers at every guard that depends on a continuous quantity near an equilibrium.
6. Choose a continuation semantics (Filippov, complementarity, mode extension) if the physical idealization requires it.
7. Validate with simulation (with event-count monitors), and with reachability/verification tools where applicable.
8. Confirm the implemented sampling period and scan cycle preserve the proven properties.

---

**Conclusion**

Switching stability concerns whether a switched or hybrid system's state converges despite mode changes, and is established through common Lyapunov functions, multiple or piecewise Lyapunov functions, or restrictions on the switching signal (dwell time, average dwell time). Zeno behavior concerns whether the hybrid execution is well-defined for all time, and arises when switching instants accumulate, typically from contractive resets or state-dependent guards that meet at an equilibrium. In practice, enforcing a minimum dwell time, adding hysteresis, using event-triggering with a guaranteed minimum inter-event time, and choosing appropriate continuation semantics address both problems together. Specific numerical thresholds and tool behaviors vary with model details and solver settings.

**Next Steps**

- Implement a two-mode switched linear system and compare CLF, dwell-time, and ADT bounds numerically.
- Simulate the bouncing ball with a variable-step solver and observe event-detection failure near $t_\infty$.
- Design an event-triggered controller and derive its minimum inter-event time.
- Explore Filippov solutions and sliding-mode analysis for relay feedback systems.

**Related Topics**

- Lyapunov Stability Theory
- Common and Multiple Lyapunov Functions
- Linear Matrix Inequalities and Semidefinite Programming
- Joint Spectral Radius
- Hybrid Automata and Hybrid Time Domains
- Timed Automata and Non-Zeno Conditions
- Sliding Mode Control and Filippov Systems
- Event-Triggered and Self-Triggered Control
- Complementarity Systems and Time-Stepping Methods
- Reachability Analysis and Formal Verification of Hybrid Systems
- Hysteresis and Supervisory Control
- Contact Dynamics in Robotics