## Verifying Neural Network Controllers in Hybrid Systems


### Overview

A **hybrid system** combines continuous dynamics (differential equations describing physical evolution) with discrete dynamics (mode switches, resets, and logic). A **neural network controller (NNC)** is a feedforward network $\pi_\theta : \mathbb{R}^n \to \mathbb{R}^m$ that maps sensed state to actuation commands. Verifying an NNC embedded in a hybrid system means proving, with mathematical rigor, that the closed-loop system satisfies a specification (safety, reachability, stability) for **all** initial conditions, disturbances, and mode sequences in a specified set, and not merely for the finite set of scenarios that testing can cover.

Context within Verification & Validation (V&V) for software and robotics:

- **Testing** samples behaviors and can falsify a property but cannot prove it.
- **Formal verification** exhaustively covers a specified set of behaviors, yielding a proof (or a counterexample).
- **Neural network controllers** are hard to verify because they are high-dimensional, nonlinear, and lack a human-readable specification of internal logic.
- **Hybrid dynamics** add the difficulty that verification must handle continuous flow, discrete jumps, and their interleaving, often with undecidable reachability in the general case.

**Key Points**

- The core object of study is the **closed-loop system**: plant dynamics composed with the NNC and, typically, a sampling/actuation model.
- The dominant verification paradigm is **reachability analysis**: compute an over-approximation of all reachable states and check disjointness from an unsafe set.
- Over-approximation is **sound but incomplete**: a "safe" verdict is a proof; an "unsafe/unknown" verdict may be spurious (false alarm).
- Trade-offs among precision, scalability, and generality drive nearly every design decision.

---

### Formal Problem Setting

#### Closed-Loop Hybrid System Model

A common model is a **sampled-data** closed loop with sampling period $\delta > 0$:

$$\dot{x}(t) = f\big(x(t),\, u_k,\, w(t)\big), \quad t \in [k\delta,\, (k+1)\delta)$$



$$u_k = \pi_\theta\big(x(k\delta)\big)$$

where:

- $x \in \mathbb{R}^n$ is the plant state,
- $u_k \in \mathbb{R}^m$ is the control held constant over each period (zero-order hold),
- $w(t) \in W$ is a bounded disturbance,
- $\pi_\theta$ is the neural network.

For a full hybrid automaton, the model is extended with a tuple:

$$\mathcal{H} = (Q,\, X,\, \mathrm{Init},\, f_q,\, \mathrm{Inv}_q,\, E,\, G_e,\, R_e)$$

- $Q$: finite set of discrete modes
- $X \subseteq \mathbb{R}^n$: continuous state space
- $\mathrm{Init} \subseteq Q \times X$: initial set
- $f_q$: vector field in mode $q$ (may include NNC output)
- $\mathrm{Inv}_q$: invariant (the mode may persist only while $x \in \mathrm{Inv}_q$)
- $E \subseteq Q \times Q$: discrete transitions with guards $G_e$ and reset maps $R_e$

The NNC may appear (a) inside the continuous vector field, (b) as the mode-selection logic (a neural **switching** policy), or (c) inside reset maps.

#### Specifications

| Property | Formal statement | Typical technique |
| --- | --- | --- |
| **Safety (invariance)** | $\forall t \ge 0: x(t) \notin \mathcal{U}$ | Reachable-set over-approximation; barrier certificates |
| **Bounded-horizon reachability** | $\mathrm{Reach}_{[0,T]}(\mathrm{Init}) \cap \mathcal{U} = \emptyset$ | Flowpipe computation |
| **Goal reaching** | $\exists t \le T: x(t) \in \mathcal{G}$ | Reach-avoid analysis |
| **Stability** | Lyapunov function $V$ with $\dot V < 0$ | Neural Lyapunov + SMT/SOS verification |
| **Temporal logic** | Signal Temporal Logic (STL) or LTL formulas | Robustness monitoring; abstraction |

Safety is the most-studied property and is the focus of the majority of tools.

**Example**

For an adaptive-cruise-control style system with relative distance $d$ and relative velocity $v$, a safety specification might be:

$$\mathcal{U} = \{(d, v) : d \le d_{\min}\}, \qquad \mathrm{Init} = [90, 110] \times [-1, 1]$$

Verification must show that, starting anywhere in $\mathrm{Init}$ and with the NNC in the loop, the state never enters $\mathcal{U}$ within the time horizon.

---

### Why the Problem Is Hard

1. **Nonconvexity of the NN.** Even a small ReLU network encodes a piecewise-linear function with a number of linear regions that can grow exponentially with depth.
2. **NP-hardness.** Verifying simple properties of ReLU networks (e.g., output range bounds) is NP-complete in general, so scalable methods rely on relaxations.
3. **Wrapping effect.** Set-based propagation across many control steps accumulates over-approximation error, causing reachable-set bounds to blow up.
4. **Dependency loss.** When the NN output is over-approximated independently of the state that produced it, the correlation between state and control is lost, inflating the closed-loop set.
5. **Hybrid interactions.** Guards, invariants, and resets introduce discontinuities; a set may straddle a guard and split into several branches, causing branching explosions.
6. **Continuous-time dynamics.** Plant dynamics are typically nonlinear ODEs without closed-form solutions and require validated integration.

---

### Verification Paradigms

#### 1. Reachability Analysis (Dominant Paradigm)

The reachable set at time $t$ is:

$$\mathrm{Reach}_t(\mathrm{Init}) = \{\, x(t) \mid x(0) \in \mathrm{Init},\; x(\cdot)\ \text{a trajectory of the closed loop} \,\}$$

Because exact computation is generally infeasible, tools compute an **over-approximation** $\overline{\mathrm{Reach}}_t \supseteq \mathrm{Reach}_t$. Soundness follows: if $\overline{\mathrm{Reach}}_t \cap \mathcal{U} = \emptyset$ for all $t$ in the horizon, the system is safe.

**Standard algorithm for the sampled-data loop:**

1. Start with the current state set $\mathcal{X}_k$ at time $k\delta$.
2. **NN step:** compute a sound over-approximation of the control set $\mathcal{U}_k \supseteq \{\pi_\theta(x) : x \in \mathcal{X}_k\}$.
3. **Plant step:** compute the flowpipe of the plant over $[k\delta, (k+1)\delta]$ for all $x \in \mathcal{X}_k$, $u \in \mathcal{U}_k$, $w \in W$ with a validated integrator.
4. Take the end-of-period set as $\mathcal{X}_{k+1}$; check each intermediate flowpipe segment against $\mathcal{U}$.
5. For a hybrid automaton, intersect flowpipes with guards, apply resets, and branch over enabled transitions.
6. Repeat until the horizon $T$ or a fixed point is reached.

```mermaid
flowchart TD
    A[Initial set X_0] --> B[Over-approximate NN output over X_k]
    B --> C[Validated plant flowpipe over one control period]
    C --> D{Intersects guard?}
    D -- yes --> E[Apply reset, branch into modes]
    D -- no --> F[Next state set X_k+1]
    E --> F
    F --> G{Intersects unsafe set?}
    G -- yes --> H[Report UNKNOWN / potential violation]
    G -- no --> I{Horizon reached?}
    I -- no --> B
    I -- yes --> J[Report SAFE]
```

#### 2. Barrier and Lyapunov Certificates

Instead of enumerating reachable states, prove an **inductive invariant**.

A **barrier certificate** $B : \mathbb{R}^n \to \mathbb{R}$ satisfies:

$$B(x) \le 0 \;\; \forall x \in \mathrm{Init}, \qquad B(x) > 0 \;\; \forall x \in \mathcal{U}, \qquad \dot{B}(x) = \nabla B(x) \cdot f\big(x, \pi_\theta(x)\big) \le 0 \;\; \text{on } \{B(x) = 0\}$$

If such a $B$ exists, the set $\{B \le 0\}$ is forward invariant, contains $\mathrm{Init}$, and excludes $\mathcal{U}$. This yields **unbounded-horizon** safety, which reachability cannot provide in general.

For discrete-time closed loops, the condition becomes:

$$B\big(F(x, \pi_\theta(x))\big) - B(x) \le 0 \quad \text{on the boundary region}$$

A **Lyapunov function** $V$ provides stability with $V(x) > 0$ for $x \ne x^*$, $V(x^*) = 0$, and $\dot V(x) < 0$ along closed-loop trajectories.

Two workflows exist:

- **Synthesize-then-verify (CEGIS):** a neural network candidate $B_\phi$ is trained on sampled data; a verifier (SMT solver or bound-propagation method) either certifies the conditions or returns a counterexample, which is added to the training set. [Inference] Convergence of this loop is not guaranteed and is instance-dependent.
- **Polynomial / SOS:** restrict $B$ to polynomials and solve via sum-of-squares programming, when the NN is replaced by a polynomial abstraction.

#### 3. Abstraction-Based Verification

Build a finite-state abstraction of the closed loop (a discrete transition system over a state-space partition), then apply model checking. Soundness requires that every concrete transition is represented by an abstract transition. This is well suited to temporal-logic specifications but suffers from the curse of dimensionality (partition size grows exponentially with $n$).

#### 4. SMT/MILP-Based Exact Encoding

For ReLU networks, each neuron $y = \max(0, z)$ is encoded with a binary variable $b$ and big-$M$ constraints:

$$y \ge z, \quad y \ge 0, \quad y \le z + M(1 - b), \quad y \le M b$$

The closed-loop one-step relation is then a mixed-integer linear program (for piecewise-linear dynamics) or an SMT problem over nonlinear real arithmetic (for nonlinear dynamics, e.g., with dReal). This is **complete** for the encoded question but scales poorly, and is mostly applied to small networks or one-step queries within a larger procedure.

---

### Neural Network Abstraction Techniques

Bounding $\{\pi_\theta(x) : x \in \mathcal{X}\}$ is the central subroutine. Common methods, ordered roughly by precision versus cost:

| Method | Idea | Precision | Cost |
| --- | --- | --- | --- |
| **Interval Bound Propagation (IBP)** | Propagate axis-aligned boxes layer by layer | Low | Very low |
| **Symbolic Interval Propagation** | Keep linear symbolic bounds in terms of inputs | Medium | Low |
| **DeepPoly / CROWN / $\alpha$-CROWN** | Back-substitute linear relaxations of each activation | Medium-High | Medium |
| **Zonotope / Star-set propagation** | Affine-set representations with exact affine layers | Medium-High (star sets: exact for ReLU when splitting) | Medium-High |
| **Taylor-model / Bernstein polynomial** | Polynomial over-approx with remainder | High (small dims) | High |
| **Branch-and-bound** | Split input domain, tighten bounds recursively | Arbitrarily tight | Exponential worst case |

#### Linear Relaxation of ReLU

For a neuron with pre-activation bounds $l \le z \le u$:

- If $u \le 0$: $y = 0$ (inactive).
- If $l \ge 0$: $y = z$ (active).
- If $l < 0 < u$ (**unstable**): use the triangle relaxation

$$y \ge 0, \quad y \ge z, \quad y \le \frac{u}{u - l}(z - l)$$

Tightness depends on the number of unstable neurons; methods like $\alpha$-CROWN optimize the lower-bound slope $\alpha \in [0,1]$ to shrink the relaxation.

**Example**

```python
import numpy as np

def interval_affine(W, b, lo, hi):
    """Propagate box [lo, hi] through z = W x + b (sound)."""
    W_pos, W_neg = np.maximum(W, 0), np.minimum(W, 0)
    new_lo = W_pos @ lo + W_neg @ hi + b
    new_hi = W_pos @ hi + W_neg @ lo + b
    return new_lo, new_hi

def interval_relu(lo, hi):
    return np.maximum(lo, 0), np.maximum(hi, 0)

def nn_output_bounds(layers, lo, hi):
    """layers: list of (W, b). ReLU on all but the last layer."""
    for i, (W, b) in enumerate(layers):
        lo, hi = interval_affine(W, b, lo, hi)
        if i < len(layers) - 1:
            lo, hi = interval_relu(lo, hi)
    return lo, hi

# Tiny controller: 2 -> 3 -> 1
rng = np.random.default_rng(0)
layers = [
    (rng.standard_normal((3, 2)), rng.standard_normal(3)),
    (rng.standard_normal((1, 3)), rng.standard_normal(1)),
]
lo, hi = nn_output_bounds(layers, np.array([-0.1, -0.1]), np.array([0.1, 0.1]))
print("Control bounds:", lo, hi)
```

**Output**

The printed bounds depend on the random weights; the invariant to check is that every actual network output for inputs in the box lies within `[lo, hi]` (soundness), while `hi - lo` measures conservatism.

---

### Handling the Closed Loop: Key Techniques

#### Reducing the Wrapping Effect and Dependency Loss

- **Symbolic/functional dependence:** represent the state set as a Taylor model or zonotope with generators shared between the state and the NN control output, so the coupling between $x$ and $u$ is preserved.
- **Input-set partitioning (refinement):** split $\mathcal{X}_0$ into cells and verify each independently; adaptive splitting focuses effort where the over-approximation intersects the unsafe set.
- **Piecewise-linear regional analysis:** for ReLU controllers, enumerate or partially enumerate activation patterns so the controller is exactly affine in each region.
- **Time-step tuning:** shorter validated-integration steps reduce plant flowpipe error but increase the number of steps and accumulated NN over-approximation.

#### Hybrid-Specific Mechanisms

- **Guard intersection:** use zonotope-guard intersection, support-function methods, or template polyhedra; over-approximate the intersection and continue.
- **Mode branching control:** cap branching by merging (convex hull) reachable sets in the same mode, trading precision for tractability.
- **Neural switching controllers:** when the NN selects the mode, treat the argmax decision as a set of linear constraints on the logits to derive which modes are reachable from a given set.

---

### Major Tools and Frameworks

| Tool | Approach | Notable characteristics |
| --- | --- | --- |
| **NNV** (MATLAB) | Star-set reachability for NNs and closed loops (incl. hybrid plants) | Supports feedforward NNs, NN-controlled linear/nonlinear plants |
| **Verisig / Verisig 2.0** | Transforms NN (sigmoid/tanh, later ReLU) into a hybrid system and uses a hybrid verifier (e.g., Flow*) | Verifies NN + plant as a single hybrid automaton |
| **ReachNN / ReachNN*** | Bernstein-polynomial approximation of the NN with error bounds | Handles general activation functions |
| **NNV 2.0 / JuliaReach (ReachabilityAnalysis.jl)** | Set-propagation in Julia | Supports hybrid-automata flowpipes |
| **CORA** (MATLAB) | Zonotope/polynomial-zonotope reachability; neural-network verification module | Rich hybrid-system support |
| **POLAR / POLAR-Express** | Taylor-model NN over-approximation with symbolic remainders | Aimed at reducing dependency loss |
| **Flow*** | Taylor-model flowpipe construction for nonlinear hybrid systems | Commonly used as a plant back-end |
| **dReal / dReach** | $\delta$-complete SMT for nonlinear reals | Used for barrier/Lyapunov verification |
| **$\alpha,\beta$-CROWN** | GPU bound propagation with branch-and-bound | Winner in the VNN-COMP competition series; primarily a NN-only verifier used as an NN-step component |
| **NNCS benchmark suites (ARCH-COMP AINNCS)** | Standard benchmarks for artificial-intelligence and neural-network control systems | Used for comparing tools |

**Note:** Tool capabilities, supported layers, and versions change over time. [Unverified] Specific feature lists should be confirmed against each tool's current documentation before adoption.

---

### Worked Example: Verifying an NN Controller for a Nonlinear Plant

Consider a discretized pendulum-like plant with state $x = (\theta, \omega)$:

$$\dot\theta = \omega, \qquad \dot\omega = -\frac{g}{\ell}\sin\theta + \frac{1}{m\ell^2}\,u$$

- NNC: $u_k = \pi_\theta(\theta_k, \omega_k)$, ReLU, two hidden layers of 32 units, output saturated to $[-u_{\max}, u_{\max}]$.
- $\mathrm{Init} = [-0.2, 0.2] \times [-0.2, 0.2]$; $\mathcal{U} = \{|\theta| \ge 1.0\}$; $\delta = 0.05$ s; horizon $T = 5$ s (100 steps).

**Procedure:**

1. **Bound the control:** run $\alpha$-CROWN or symbolic-interval propagation on the box hull of $\mathcal{X}_k$ to obtain $[u^-_k, u^+_k]$.
2. **Propagate the plant:** enclose $\sin\theta$ with a Taylor model and integrate with a validated method over $[0, \delta]$ with $u \in [u^-_k, u^+_k]$.
3. **Check safety per step:** test each flowpipe segment against $\{|\theta| \ge 1.0\}$.
4. **Refine on failure:** if a segment intersects $\mathcal{U}$, bisect $\mathcal{X}_0$ and repeat on each half; stop at a minimum cell width.
5. **Report:** safe over all cells (proof), or a cell that still intersects $\mathcal{U}$ at minimum width, which is then checked for a genuine counterexample via simulation.

**Conclusion (of the example)**

A "safe" result is a proof for the modeled dynamics and specification; it does not cover unmodeled effects (sensor noise outside $W$, actuator delays not in the model, numerical differences between the verified model and deployed implementation).

---

### Soundness, Completeness, and Trust

- **Soundness:** an over-approximating verifier never certifies an unsafe system, *assuming* the implementation is correct, floating-point issues are controlled, and the model matches the plant.
- **Completeness:** most scalable tools are incomplete; a failed verification is inconclusive.
- **Floating-point soundness:** many NN verifiers compute in floating point and may be unsound in rare cases unless sound rounding (interval or outward rounding) is used. [Unverified] Not all tools implement sound rounding by default.
- **Model-to-implementation gap:** the verified model (continuous-time ODE, real-valued network) differs from the deployed software (discretized code, quantized/float32 weights). Verification of the model does not verify the implementation.
- **Specification adequacy:** a proof is only as meaningful as the specification; an incorrect $\mathcal{U}$ or $\mathrm{Init}$ yields a vacuous or misleading guarantee.

---

### Complementary V&V Practices

Formal verification should be embedded in a broader V&V strategy:

- **Falsification:** search-based testing (e.g., optimization of STL robustness) to find counterexamples quickly before investing in a proof attempt.
- **Simulation-based statistical model checking:** probabilistic guarantees with confidence bounds when formal proof is infeasible.
- **Runtime monitoring and shielding:** a verified **safety shield** or Simplex-style fallback controller overrides the NNC when it approaches the boundary of a verified safe region.
- **Requirements traceability:** link each verified property to a system-level requirement and hazard analysis (e.g., STPA, ISO 26262 or DO-178C-aligned processes where applicable).
- **Regression verification:** re-run verification when weights are retrained or plant parameters change, since guarantees do not transfer automatically.

```mermaid
flowchart LR
    R[Requirements and hazards] --> S[Formal specification]
    S --> F[Falsification / simulation]
    F -- counterexample --> T[Retrain or redesign NNC]
    F -- none found --> V[Formal verification: reachability or certificates]
    V -- SAFE --> D[Deploy with runtime monitor / shield]
    V -- UNKNOWN --> RF[Refine partition or tighten abstraction]
    RF --> V
    T --> F
    D --> M[Monitoring and regression re-verification]
```

---

### Common Pitfalls

1. **Verifying the wrong model:** omitting actuator saturation, sensor noise, or delay from the closed-loop model.
2. **Unbounded initial sets:** stating specifications over sets so large that verification is trivially infeasible or over-conservative.
3. **Ignoring discretization mismatch:** proving safety of the sampled-data model but implementing a controller with jitter or variable sampling.
4. **Overfitting refinement effort:** splitting inputs indefinitely without diagnosing whether the failure stems from NN over-approximation, plant integration, or genuinely unsafe behavior.
5. **Treating "no counterexample found" as "verified":** falsification and verification provide different assurance levels.
6. **Neglecting training–verification co-design:** networks trained without regard for verifiability (large Lipschitz constants, many unstable neurons) are far harder to verify. Techniques such as Lipschitz regularization, ReLU-stability regularization, and certified training can improve verifiability at some cost in performance.

---

### Summary Comparison of Approaches

| Criterion | Reachability | Barrier/Lyapunov | Abstraction + Model Checking | SMT/MILP |
| --- | --- | --- | --- | --- |
| Horizon | Bounded (typically) | Unbounded | Unbounded (on abstraction) | One-step / bounded |
| Soundness | Yes (over-approx) | Yes (if certificate verified) | Yes (if abstraction sound) | Yes |
| Completeness | No | No | No | Yes (for encoded query) |
| Scalability in $n$ | Moderate | Moderate | Poor | Poor |
| Handles temporal logic | Limited | Limited | Strong | Moderate |
| Main weakness | Wrapping effect | Finding certificate | State explosion | NN size |

---

**Related Topics**

- Neural network verification fundamentals (bound propagation, $\alpha,\beta$-CROWN, branch-and-bound)
- Reachability analysis of nonlinear systems (Taylor models, zonotopes, support functions)
- Neural barrier and Lyapunov certificate synthesis (CEGIS)
- Signal Temporal Logic falsification and robustness
- Runtime assurance architectures (Simplex, shielding)
- Certified training and Lipschitz-constrained networks
- Verification of perception components in learning-enabled systems
- ARCH-COMP AINNCS benchmark category and VNN-COMP results
- Probabilistic and statistical verification for stochastic learning-enabled systems