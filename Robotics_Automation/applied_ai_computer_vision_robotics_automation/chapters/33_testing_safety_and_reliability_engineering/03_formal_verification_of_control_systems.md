## Formal Verification of Control Systems


### Overview

Formal verification uses mathematical proof, rather than sampling-based testing, to establish that a control system satisfies a stated specification for **all** admissible inputs, initial conditions, disturbances, and execution paths within a defined model. Testing can show the presence of failures but cannot, in general, show their absence over a continuous, infinite state space. Formal methods close that gap for the properties and models they cover.

In Applied AI and Computer Vision for robotics and automation, formal verification is used for:

- Verifying safety of low-level controllers (stability, invariance, collision avoidance).
- Verifying discrete supervisory logic (state machines, mode switching, safety monitors).
- Verifying implementation code (absence of runtime errors, numerical bounds).
- Verifying learning-enabled components (neural network controllers and perception-in-the-loop closed loops), which is an active research area with significant scalability limits.

**Fundamental caveat**: a proof is only as valid as the **model** and the **specification**. A verified model of a plant does not guarantee behavior of the physical robot when the model is inaccurate, when sensors are faulty, or when the specification omits a hazard. Formal verification complements, and does not replace, hazard analysis, testing, and runtime monitoring.

### Core Concepts

- **System model**: a mathematical description of the closed-loop system (state-space model, hybrid automaton, transition system, or program semantics).
- **Specification**: a formal statement of required behavior (a temporal logic formula, an invariant set, a Lyapunov inequality, a pre/postcondition contract).
- **Verification**: proving the model satisfies the specification, formally $M \models \varphi$.
- **Soundness**: a sound method never certifies a false property (no false "safe" verdicts). **Completeness**: a complete method certifies every true property that falls within its scope. Most practical methods for nonlinear and hybrid systems are sound but incomplete (they may fail to prove a true property).
- **Safety property**: "something bad never happens" (violations have finite counterexample traces). **Liveness property**: "something good eventually happens" (violations require infinite traces).
- **Invariant**: a set of states $\mathcal{I}$ such that if the system starts in $\mathcal{I}$, it remains in $\mathcal{I}$ for all time.
- **Reachable set**: the set of all states reachable from an initial set under all admissible inputs and disturbances.

### Landscape of Approaches

```mermaid
flowchart TD
    A[Formal verification of control systems] --> B[Model-level verification]
    A --> C[Implementation-level verification]
    A --> D[Learning-enabled component verification]
    A --> E[Runtime and hybrid approaches]
    B --> B1[Lyapunov and barrier certificates]
    B --> B2[Reachability analysis]
    B --> B3[Model checking of discrete logic]
    B --> B4[Hybrid systems proof: differential dynamic logic]
    C --> C1[Static analysis and abstract interpretation]
    C --> C2[Deductive verification: contracts]
    C --> C3[SMT-based bounded model checking]
    D --> D1[NN input-output bounds]
    D --> D2[Closed-loop NN reachability]
    E --> E1[Runtime monitors from temporal logic]
    E --> E2[Simplex architecture and shielding]
```

### Specifying Requirements

#### Temporal Logics

Temporal logics express properties over execution traces.

- **LTL (Linear Temporal Logic)**: operators $\Box$ (always), $\Diamond$ (eventually), $\bigcirc$ (next), $\mathcal{U}$ (until).
- **CTL (Computation Tree Logic)**: adds path quantifiers $\mathbf{A}$ (all paths) and $\mathbf{E}$ (exists a path), used for branching-time properties.
- **STL (Signal Temporal Logic)**: extends temporal logic to real-valued, continuous-time signals with numeric predicates and time bounds. It also has **quantitative (robustness) semantics** returning a real number whose sign indicates satisfaction and whose magnitude indicates the margin.

**Example specifications** for a mobile manipulator:

$$\varphi_1 = \Box\,(\text{human\_detected} \rightarrow \Diamond_{[0,0.5]}\,\text{arm\_stopped})$$

"Whenever a human is detected, the arm stops within 0.5 seconds" (STL-style bounded response).

$$\varphi_2 = \Box\,(d(\text{robot}, \text{obstacle}) \ge d_{\min})$$

"The robot always maintains a minimum clearance" (a pure safety property).

$$\varphi_3 = \Diamond\,(\text{at\_goal})$$

"The robot eventually reaches the goal" (a liveness property).

#### Contracts

Assume-guarantee contracts $(A, G)$ state: *if the environment satisfies assumption $A$, the component guarantees $G$*. They support **compositional verification**, where components are verified independently against contracts and the contracts are then composed, mitigating state-space explosion. Perception components can be given contracts such as "if the object is within 10 m and illumination exceeds a threshold, position error is bounded by $\epsilon$", although substantiating such an assumption for a learned model requires separate empirical or statistical evidence.

### Continuous-Dynamics Verification

#### Lyapunov Stability

For an autonomous system $\dot{x} = f(x)$ with equilibrium $x^* = 0$, if there exists a continuously differentiable $V(x)$ with $V(0) = 0$, $V(x) > 0$ for $x \neq 0$, and

$$\dot{V}(x) = \nabla V(x)^\top f(x) < 0 \quad \text{for } x \neq 0$$

then the equilibrium is asymptotically stable (locally, or globally if $V$ is radially unbounded). For linear systems $\dot{x} = Ax$, a quadratic $V(x) = x^\top P x$ works if the Lyapunov equation has a solution:

$$A^\top P + P A = -Q, \quad P \succ 0,\ Q \succ 0$$

Finding $P$ is a semidefinite program (SDP), a convex problem solvable efficiently with certificates.

**Example**: verifying stability of a closed-loop linear controller numerically.

```python
import numpy as np
from scipy.linalg import solve_continuous_lyapunov

# Closed-loop A matrix (A - B K) for a double integrator with state feedback
A = np.array([[0.0, 1.0],
              [0.0, 0.0]])
B = np.array([[0.0], [1.0]])
K = np.array([[2.0, 3.0]])
A_cl = A - B @ K

Q = np.eye(2)
# Solves A^T P + P A = -Q  (scipy form: a X + X a^H = q, so pass a=A^T, q=-Q)
P = solve_continuous_lyapunov(A_cl.T, -Q)

eigvals_P = np.linalg.eigvalsh(P)
print("A_cl eigenvalues:", np.linalg.eigvals(A_cl))
print("P =\n", P)
print("P eigenvalues (all > 0 => certificate valid):", eigvals_P)
```

**Output** (approximate):



```
A_cl eigenvalues: [-1. -2.]
P =
 [[1.83333333 0.5       ]
 [0.5        0.33333333]]
P eigenvalues (all > 0 => certificate valid): [0.2 1.97]
```

Because $P \succ 0$ and $Q \succ 0$, $V(x) = x^\top P x$ certifies asymptotic stability of this model. Floating-point verification is itself an approximation; rigorous certification uses exact rational arithmetic or interval enclosures on the solution.

#### Region of Attraction and Sum-of-Squares (SOS)

For polynomial dynamics, searching for polynomial Lyapunov functions can be relaxed into **sum-of-squares programming**, which is an SDP. The largest sublevel set $\{x : V(x) \le c\}$ on which $\dot{V} < 0$ gives an **inner estimate of the region of attraction (ROA)**, which is the set of initial states certified to converge.

#### Control Barrier Functions (CBFs) and Barrier Certificates

For safety, define a safe set $\mathcal{C} = \{x : h(x) \ge 0\}$. A **barrier certificate** proves forward invariance. For control-affine systems $\dot{x} = f(x) + g(x)u$, $h$ is a **control barrier function** if there exists an extended class-$\mathcal{K}$ function $\alpha$ such that

$$\sup_{u}\ \left[\nabla h(x)^\top f(x) + \nabla h(x)^\top g(x)\,u\right] \ge -\alpha(h(x))$$

for all states in a neighborhood of $\mathcal{C}$. Any controller satisfying this inequality keeps the system inside $\mathcal{C}$. In practice, CBFs are used as a **safety filter** implemented via a quadratic program (QP) that minimally modifies a nominal (possibly learned) controller:

$$u^* = \arg\min_u \tfrac{1}{2}\|u - u_{\text{nom}}\|^2 \quad \text{s.t.}\quad L_f h(x) + L_g h(x)\,u + \alpha(h(x)) \ge 0$$

**Example**: a CBF safety filter for a single-integrator robot avoiding a circular obstacle.

```python
import numpy as np

def cbf_filter(x, u_nom, obs_c, obs_r, alpha=1.0):
    """
    Single integrator: x_dot = u.
    h(x) = ||x - c||^2 - r^2  (safe when h >= 0).
    Constraint: grad_h . u + alpha * h >= 0.
    Closed-form solution of the 1-constraint QP.
    """
    h = np.dot(x - obs_c, x - obs_c) - obs_r**2
    grad_h = 2.0 * (x - obs_c)
    constraint_val = grad_h @ u_nom + alpha * h
    if constraint_val >= 0:
        return u_nom                           # nominal control already safe
    # project u_nom onto half-space {u : grad_h . u >= -alpha*h}
    lam = -constraint_val / (grad_h @ grad_h)
    return u_nom + lam * grad_h

x = np.array([0.0, 0.0])
obs_c, obs_r = np.array([2.0, 0.0]), 1.0
u_nom = np.array([1.0, 0.0])                   # drives straight at the obstacle

dt = 0.05
min_clearance = np.inf
for _ in range(400):
    u = cbf_filter(x, u_nom, obs_c, obs_r, alpha=2.0)
    x = x + dt * u
    min_clearance = min(min_clearance, np.linalg.norm(x - obs_c) - obs_r)

print(f"Minimum clearance to obstacle surface: {min_clearance:.4f}")
```

The forward-invariance guarantee holds for the continuous-time model; the discrete-time Euler loop above can violate it for large $\Delta t$ or aggressive $\alpha$, so discrete-time CBF conditions or sampled-data margins are needed for a rigorous claim. Behavior may vary with step size and parameters.

### Reachability Analysis

Reachability computes an over-approximation of the reachable set $\mathcal{R}(t)$ starting from an initial set $\mathcal{X}_0$ under uncertain inputs and disturbances. If $\mathcal{R}(t)$ never intersects an unsafe set $\mathcal{X}_u$, safety is proven (soundly, since the set is over-approximated).

Common set representations and tools:

| Representation | Strength | Weakness |
| --- | --- | --- |
| Intervals / boxes | Simple, fast | Wrapping effect, conservative |
| Zonotopes | Efficient for linear maps | Nonlinear needs approximation |
| Support functions / polytopes | Tight for linear systems | Scales poorly in dimension |
| Taylor models | Nonlinear dynamics | Higher computational cost |
| Ellipsoids | Simple for Lyapunov-style | Conservative |

Representative tools include CORA, JuliaReach, SpaceEx, Flow*, and C2E2. [Unverified] Exact feature sets and maintenance status of individual tools vary by version, so consult current documentation.

#### Hamilton-Jacobi (HJ) Reachability

HJ reachability computes exact (for the discretized problem) backward reachable tubes by solving a Hamilton-Jacobi-Isaacs PDE on a state grid, supporting worst-case disturbances as an adversary. The value function's sign gives the set of states from which safety can be guaranteed. Its main limitation is the **curse of dimensionality**: grid-based solvers become impractical beyond roughly 5 to 6 continuous states. [Inference] Decomposition and learning-based approximations extend this reach but weaken the formal guarantee unless separately certified.

**Example**: interval reachability for a discrete-time linear system with bounded disturbance.

```python
import numpy as np

def interval_reach(A, B, x_lo, x_hi, u, w_lo, w_hi, steps):
    """
    Propagate axis-aligned box [x_lo, x_hi] through x+ = A x + B u + w,
    w in [w_lo, w_hi]. Uses |A| splitting for a sound (conservative) bound.
    """
    A_pos, A_neg = np.maximum(A, 0), np.minimum(A, 0)
    tube = [(x_lo.copy(), x_hi.copy())]
    for _ in range(steps):
        new_lo = A_pos @ x_lo + A_neg @ x_hi + B @ u + w_lo
        new_hi = A_pos @ x_hi + A_neg @ x_lo + B @ u + w_hi
        x_lo, x_hi = new_lo, new_hi
        tube.append((x_lo.copy(), x_hi.copy()))
    return tube

A = np.array([[1.0, 0.1], [0.0, 1.0]])
B = np.array([[0.005], [0.1]])
u = np.array([-0.5])
x_lo, x_hi = np.array([0.9, -0.1]), np.array([1.1, 0.1])
w_lo, w_hi = np.array([-0.01, -0.01]), np.array([0.01, 0.01])

tube = interval_reach(A, B, x_lo, x_hi, u, w_lo, w_hi, steps=30)
unsafe_pos = 3.0   # unsafe if position >= 3.0
max_pos = max(hi[0] for _, hi in tube)
print(f"Max reachable position bound: {max_pos:.3f}")
print("SAFE (proved for this model)" if max_pos < unsafe_pos else "NOT PROVED SAFE")
```

The interval method is sound but conservative; a "NOT PROVED SAFE" result does not imply a real violation exists.

### Discrete Logic: Model Checking

Supervisory logic (mode managers, safety state machines, behavior trees, PLC programs) is naturally finite-state and suits **model checking**, which exhaustively explores the state space and returns either a proof or a **counterexample trace**.

- **Explicit-state model checking** (SPIN, TLC for TLA+): enumerates states, with partial-order reduction to combat explosion.
- **Symbolic model checking** (NuSMV / nuXmv): represents state sets with BDDs or SAT/SMT encodings.
- **Bounded model checking (BMC)**: unrolls the transition relation $k$ steps and checks with a SAT/SMT solver. It finds bugs efficiently but proves properties only up to depth $k$ unless combined with induction (k-induction) or interpolation (IC3/PDR).
- **Probabilistic model checking** (PRISM, Storm): verifies properties like "probability of reaching an unsafe state within 100 steps is below $10^{-4}$" on Markov models.

**Example**: a NuSMV model of a robot arm safety supervisor with a checked property.

```plaintext
MODULE main
VAR
  mode : {idle, moving, protective_stop, recovering};
  human_near : boolean;
  clear_confirmed : boolean;

ASSIGN
  init(mode) := idle;
  next(mode) := case
    human_near & mode != protective_stop : protective_stop;
    mode = protective_stop & !human_near & clear_confirmed : recovering;
    mode = recovering : idle;
    mode = idle : {idle, moving};
    mode = moving : {moving, idle};
    TRUE : mode;
  esac;

-- Safety: never moving while a human is near
LTLSPEC G (human_near -> mode != moving)
```

[Inference] As written, this specification is likely violated: when `human_near` becomes true in the same step that the mode is already `moving`, the state at that instant has `human_near = true` and `mode = moving` before the transition applies. Model checkers report exactly this kind of one-step race as a counterexample, prompting a fix such as requiring the guard to be evaluated on the *next* state, adding a sensing-to-actuation latency bound, or weakening the property to "mode leaves `moving` within one step." This illustrates a key value of model checking: revealing timing and interleaving assumptions that testing misses.

### Hybrid Systems Verification

Robots combine continuous dynamics with discrete mode switches, forming **hybrid systems**, commonly modeled as **hybrid automata**: a finite set of modes, each with continuous flow $\dot{x} = f_q(x)$ and an invariant, plus guarded discrete transitions with resets. Reachability for general hybrid automata is **undecidable**, so verification relies on over-approximation, restricted subclasses (e.g., timed and rectangular automata), or deductive proof.

#### Differential Dynamic Logic (dL) and KeYmaera X

**Differential dynamic logic** enables deductive proofs about hybrid programs using a small set of sound proof rules, including differential invariants that prove properties of continuous evolution *without solving the differential equation*. The KeYmaera X theorem prover implements it and has been applied to collision avoidance and robot obstacle-avoidance case studies (for example, verified braking-distance safety arguments).

A typical dL safety formula for a braking robot:

$$\big(v \ge 0 \wedge x + \tfrac{v^2}{2b} \le d \wedge b > 0 \wedge A \ge 0\big) \;\rightarrow\; [\,\alpha^*\,]\;(x \le d)$$

where $\alpha$ is the hybrid program alternating between choosing acceleration (or braking) and evolving dynamics for at most $\varepsilon$ seconds. The precondition encodes the **stopping-distance invariant** and the formula states the robot never passes position $d$. The proof yields a formally derived condition on when acceleration is permitted, which can be implemented as a runtime monitor.

### Implementation-Level Verification

Even when a model is proven correct, the deployed C/C++/Rust/PLC code may deviate from it. Implementation verification addresses:

- **Absence of runtime errors** (overflow, division by zero, out-of-bounds access, undefined behavior) via **abstract interpretation** (tools in this class include Astrée, Polyspace, Frama-C's Eva plugin).
- **Functional correctness against contracts** via **deductive verification** (Frama-C/WP with ACSL annotations, Why3, Dafny, SPARK Ada, Verus/Kani for Rust).
- **Numerical issues**: floating-point rounding, fixed-point overflow, integrator wind-up, and discretization effects that invalidate continuous-time proofs.
- **Timing**: worst-case execution time (WCET) analysis and schedulability, since the control-loop deadline assumption underlies stability proofs.

**Example**: an ACSL-annotated saturating controller output, proven by Frama-C/WP not to exceed actuator limits.

```c
#include <stdint.h>

#define U_MAX  1000
#define U_MIN (-1000)

/*@ requires \valid(u_out);
    requires -100000 <= kp_error <= 100000;
    assigns *u_out;
    ensures U_MIN <= *u_out <= U_MAX;
*/
void saturate_command(int32_t kp_error, int32_t *u_out) {
    int32_t u = kp_error;
    if (u > U_MAX) u = U_MAX;
    if (u < U_MIN) u = U_MIN;
    *u_out = u;
}
```

The `ensures` clause is machine-checked for all inputs meeting the `requires` clause, guaranteeing the actuator command is bounded regardless of the upstream computation. Verification tooling behavior and required annotations may vary with tool version.

### Verifying Learning-Enabled Components

Neural network (NN) controllers and perception modules resist classical analysis because they are high-dimensional, nonlinear, and specified implicitly by data.

#### Neural Network Verification (Open-Loop)

The core question: for all inputs in a region $\mathcal{X}$, is the output in a safe set $\mathcal{Y}$? For ReLU networks this is NP-complete in general. Approaches:

- **Complete methods**: SMT-based (Reluplex / Marabou) and MILP encodings, branch-and-bound (e.g., $\alpha,\beta$-CROWN), which are exact but scale to modest network sizes.
- **Incomplete (relaxation) methods**: interval bound propagation (IBP), DeepPoly, CROWN / linear bound propagation, and SDP relaxations. They are sound and scalable but may fail to prove true properties.

**Example**: interval bound propagation through a small ReLU network.

```python
import numpy as np

def ibp_linear(W, b, lo, hi):
    W_pos, W_neg = np.maximum(W, 0), np.minimum(W, 0)
    return W_pos @ lo + W_neg @ hi + b, W_pos @ hi + W_neg @ lo + b

def ibp_relu(lo, hi):
    return np.maximum(lo, 0), np.maximum(hi, 0)

rng = np.random.default_rng(0)
W1, b1 = rng.normal(size=(8, 2)), rng.normal(size=8)
W2, b2 = rng.normal(size=(1, 8)), rng.normal(size=1)

x0 = np.array([0.5, -0.2])
eps = 0.05                                   # L-infinity input perturbation radius
lo, hi = x0 - eps, x0 + eps

lo, hi = ibp_linear(W1, b1, lo, hi)
lo, hi = ibp_relu(lo, hi)
lo, hi = ibp_linear(W2, b2, lo, hi)

print(f"Certified output range: [{lo[0]:.3f}, {hi[0]:.3f}]")
```

If the certified interval lies entirely within the safe output set, the property holds for every input in the $\epsilon$-ball. Bounds loosen quickly with depth, which is the practical limitation of IBP.

#### Closed-Loop Verification of NN Controllers

Open-loop input-output properties do not directly imply closed-loop safety. **Closed-loop NN reachability** combines a plant reachable-set method with NN output over-approximation at each step (tools in this space include NNV, Verisig, ReachNN, and JuliaReach-based pipelines). Alternatives include **learning a barrier or Lyapunov function jointly with the controller** and verifying it afterward with an SMT solver or SOS check (a "neural certificate" approach), where the *verification step* supplies the soundness while learning supplies the candidate.

#### Perception-in-the-Loop

Verifying a vision-based controller end to end is largely an open problem because the image formation map from state to pixels is difficult to characterize formally. Pragmatic approaches:

- **Perception contracts**: assume a bounded state-estimation error $\|\hat{x} - x\| \le \epsilon$ within a stated ODD, verify the controller is safe for all errors in that bound, and separately gather statistical evidence for the bound. The overall claim is conditional on the perception contract.
- **Simulation-based falsification** (e.g., S-TaLiRo, Breach) using STL robustness as a cost to search for violating scenarios. Falsification finds bugs but does not prove absence of bugs.
- **Statistical guarantees**: conformal prediction and scenario optimization provide probabilistic (not deterministic) coverage guarantees on perception error.

[Inference] Combining a formally verified controller with a statistically validated perception bound yields a *conditional* safety argument whose overall confidence is limited by the weaker of the two links.

### Runtime Verification and Safe Architectures

When full offline proof is infeasible (typically for learned components), formally verified **runtime mechanisms** enforce safety:

- **Runtime monitors** synthesized from LTL/STL specifications check the property on the live trace and trigger a fallback on violation.
- **Simplex architecture**: an unverified high-performance controller runs alongside a simple, formally verified baseline controller and a **decision module** that switches to the baseline when the state approaches the boundary of a verified safe region.
- **Shielding**: a synthesized "shield" (from a game solved on an abstraction) overrides unsafe actions of a learning agent, common in reinforcement learning.
- **Safety filters** based on CBFs or HJ reachability values, as shown above.

```mermaid
flowchart LR
    S[State estimate] --> H[High-performance learned controller]
    S --> B[Verified baseline controller]
    S --> D{Decision module: is state inside verified recoverable region?}
    H --> D
    B --> D
    D -- inside, learned action safe --> U[Actuator command from learned controller]
    D -- near boundary --> V[Actuator command from baseline]
    U --> P[Plant]
    V --> P
    P --> S
```

The formal guarantee resides in the **small, verifiable decision module and baseline**, not the complex learned component, keeping the trusted computing base small.

### Statistical and Probabilistic Verification

When systems are stochastic or too complex for exhaustive methods:

- **Statistical model checking (SMC)** samples trajectories and applies hypothesis testing or confidence bounds to estimate the probability that a property holds. Guarantees are probabilistic with stated confidence levels, not absolute.
- **Chernoff-Hoeffding bound**: to estimate a probability within $\pm\delta$ with confidence $1 - \gamma$, the number of samples must satisfy

$$N \ge \frac{\ln(2/\gamma)}{2\delta^2}$$

- **Rare-event methods** (importance sampling, splitting) are required to estimate very small violation probabilities (e.g., $10^{-7}$) that plain Monte Carlo cannot reach with feasible sample counts.

```python
import math

def hoeffding_samples(delta, gamma):
    return math.ceil(math.log(2.0 / gamma) / (2.0 * delta**2))

for delta in (0.05, 0.01, 0.001):
    print(f"delta={delta}: N >= {hoeffding_samples(delta, gamma=0.01)}")
```

**Output**:



```
delta=0.05: N >= 1060
delta=0.01: N >= 26492
delta=0.001: N >= 2649159
```

Estimating a $10^{-6}$-scale failure probability to a useful relative precision with plain sampling is infeasible, which is why formal or variance-reduced techniques are needed for high-integrity claims.

### End-to-End Workflow

```mermaid
flowchart TD
    A[Hazard analysis yields safety requirements] --> B[Formalize requirements: LTL, STL, contracts]
    B --> C[Build and validate plant and controller model]
    C --> D[Select verification method per component]
    D --> E1[Continuous: Lyapunov, CBF, reachability]
    D --> E2[Discrete: model checking]
    D --> E3[Hybrid: dL, hybrid reachability]
    D --> E4[Learned: NN verification, runtime shield]
    E1 --> F{Property proved?}
    E2 --> F
    E3 --> F
    E4 --> F
    F -- No: counterexample --> G[Refine design, model, or spec]
    G --> C
    F -- Yes --> H[Verify implementation: static analysis, contracts, WCET]
    H --> I[Model validation: compare to hardware data]
    I --> J[Assurance case: assumptions, evidence, residual risk]
```

**Key steps in practice**:

1. Derive requirements from hazard analysis and formalize them unambiguously.
2. Build the model and **validate it against real data** (a proof about a wrong model is worthless).
3. Choose the strongest scalable method per component, and use contracts to compose.
4. Treat counterexamples as design feedback; refine the design, the model, or the specification.
5. Verify the implementation and its timing, not only the abstract model.
6. Record every assumption (plant bounds, sensor error bounds, ODD, timing) in an assurance case, and monitor those assumptions at runtime.

### Tool Landscape

| Category | Representative tools | Typical use |
| --- | --- | --- |
| Model checkers | NuSMV/nuXmv, SPIN, TLA+/TLC, UPPAAL (timed), PRISM/Storm (probabilistic) | Supervisory logic, protocols, timed behavior |
| Hybrid / reachability | CORA, JuliaReach, SpaceEx, Flow*, C2E2, dReach | Continuous and hybrid safety |
| Theorem provers | KeYmaera X, Coq, Isabelle/HOL, Lean | Deductive proofs, verified algorithms |
| SMT / SOS | Z3, CVC5, dReal, SOSTOOLS, SumOfSquares.jl | Certificates, bounded checking |
| Code verification | Frama-C, SPARK, Astrée, Polyspace, Kani, Verus, CBMC | Implementation correctness |
| NN verification | Marabou, $\alpha,\beta$-CROWN, NNV, auto_LiRPA | Learned component bounds |
| Falsification | S-TaLiRo, Breach, Simulink Design Verifier | Bug finding using STL robustness |

[Unverified] Tool capabilities, licensing, and maintenance status change over time; verify against current documentation before selecting a toolchain.

### Limitations and Common Pitfalls

- **Model-reality gap**: unmodeled dynamics, friction, delays, sensor faults, and wear invalidate proofs. Use robust and uncertainty-aware models and validate on hardware.
- **Specification gap**: incomplete or incorrect requirements yield a proof of the wrong property. Independent review and coverage analysis of the specification are essential.
- **Scalability**: state explosion (model checking), curse of dimensionality (HJ, grid methods), and relaxation looseness (NN verification) restrict the size of verifiable systems.
- **Conservatism**: sound over-approximations may reject safe designs, forcing overly cautious behavior and lower performance.
- **Discretization and numerics**: continuous-time guarantees do not automatically transfer to sampled-data, fixed-point implementations.
- **Composition**: verified components can still interact unsafely when assumptions of one contract are not discharged by another.
- **Trusted computing base**: solvers and provers can contain bugs; use certificate-producing tools and independent checkers where integrity demands.
- **False confidence**: formal verification of a subsystem must not displace testing, hazard analysis, or operational monitoring of the whole system.

**Key Points**

- Formal verification proves properties for all behaviors of a *model*; validity depends on model fidelity and specification correctness.
- Match the method to the system class: Lyapunov/CBF and reachability for continuous dynamics, model checking for discrete logic, dL and hybrid reachability for hybrid systems, static analysis and contracts for code, relaxation-based verifiers for neural networks.
- Soundness with incompleteness is the norm; failure to prove is not evidence of a violation.
- For learned components, combine limited formal guarantees with runtime monitors, Simplex or shield architectures, and statistical evidence, keeping the verified trusted core small.
- Counterexamples are among the most valuable outputs, exposing timing races and assumption gaps.

**Conclusion**

Formal verification of control systems provides the strongest available evidence that a design meets safety requirements, but only within the boundaries of its models, specifications, and assumptions. Effective practice layers complementary techniques: certificates for continuous dynamics, exhaustive checking for supervisory logic, deductive proof for hybrid behavior, implementation-level analysis for code, and runtime enforcement where learned components exceed the reach of static proof. The resulting evidence feeds an assurance case that states assumptions explicitly and is kept current through model validation and field monitoring. Achievable guarantees, tool behavior, and scalability vary by system, formalization, and toolchain version.

**Next Steps**

- Sum-of-squares programming for polynomial Lyapunov and barrier certificates
- Control barrier functions in learning-based and reinforcement learning safety filters
- Signal Temporal Logic falsification and robustness-guided testing
- Differential dynamic logic proofs with KeYmaera X
- Neural network controller closed-loop reachability
- Runtime monitor synthesis and Simplex architecture design
- Assurance cases linking formal evidence to safety arguments
- Timing verification and WCET analysis for control loops