## Reachability Analysis for Hybrid Systems


### Overview

**Reachability analysis** computes (exactly or as an over-/under-approximation) the set of states a system can occupy over time, starting from a set of initial states and subject to all admissible inputs, disturbances, and nondeterministic choices. For **hybrid systems**, which combine continuous flows (differential equations or inclusions) with discrete jumps (mode switches, resets, logic), reachability is the central algorithmic tool for **safety verification**: a system is safe if the reachable set never intersects a set of unsafe (bad) states.

In Cyber-Physical Systems (CPS) and Industry 4.0, reachability analysis is used to verify:

- PLC-supervised process control (tank filling, batch reactors, conveyor interlocks)
- Automotive and drivetrain controllers (adaptive cruise control, gear shifting, powertrain mode logic)
- Power converters and smart-grid switching logic
- Robotic cells, AGV collision avoidance, and human–robot collaboration zones
- Medical and safety-critical devices (insulin pumps, ventilators)
- Networked and event-triggered control loops

**Key Points**

- Reachability converts "does any trajectory violate the specification?" into a set-propagation problem.
- For hybrid automata, exact reachability is **undecidable** in general; decidable only for restricted classes (timed automata, initialized rectangular automata, o-minimal hybrid systems).
- Practical tools compute **over-approximations** (sound for proving safety) using geometric set representations such as polytopes, zonotopes, support functions, and Taylor models.
- Over-approximation can produce **spurious counterexamples**; refinement (smaller time steps, tighter sets, CEGAR) mitigates this.

---

### Formal Foundations

#### Hybrid Automaton

A hybrid automaton is a tuple

$$\mathcal{H} = (Q, X, \text{Init}, f, \text{Inv}, E, G, R)$$

- $Q$: finite set of discrete modes (locations)
- $X \subseteq \mathbb{R}^n$: continuous state space
- $\text{Init} \subseteq Q \times X$: initial states
- $f : Q \times X \to \mathbb{R}^n$: vector field (or differential inclusion $\dot{x} \in F(q,x)$)
- $\text{Inv}(q) \subseteq X$: invariant (the system may flow in mode $q$ only while $x \in \text{Inv}(q)$)
- $E \subseteq Q \times Q$: discrete transitions
- $G(e) \subseteq X$: guard set enabling transition $e$
- $R(e, x) \subseteq X$: reset map applied when $e$ is taken

A **hybrid state** is $(q,x)$. An execution alternates between continuous evolution (flow) and discrete jumps.

#### Reachable Set Definitions

Let $\varphi_q(t, x_0)$ denote the flow of mode $q$ from $x_0$. The one-step operators are:

**Continuous (flow) successor:**

$$\text{Post}_C(q, S) = \{\varphi_q(t, x_0) \mid x_0 \in S,\ t \ge 0,\ \varphi_q(s,x_0) \in \text{Inv}(q)\ \forall s \in [0,t]\}$$

**Discrete (jump) successor:**

$$\text{Post}_D(q, S) = \bigcup_{e=(q,q')} \{(q', x') \mid x \in S \cap G(e),\ x' \in R(e,x)\}$$

The **forward reachable set** $\text{Reach}$ is the least fixed point:

$$\text{Reach} = \text{Init} \cup \text{Post}_C(\text{Reach}) \cup \text{Post}_D(\text{Reach})$$

The system is **safe** with respect to unsafe set $\mathcal{U}$ if $\text{Reach} \cap \mathcal{U} = \emptyset$.

**Time-bounded reachability** restricts $t \in [0,T]$ and a bounded number of jumps $j \le J$, which makes the problem finite (though still hard for nonlinear dynamics):

$$\text{Reach}_{[0,T],\le J}$$

**Backward reachability** computes the set of states that can reach a target set (used to compute **unsafe-region preimages**, controlled invariant sets, and safety controllers).

#### Types of Reachability Computation

| Type | Description | Use |
| --- | --- | --- |
| **Forward** | Propagate from Init | Safety verification |
| **Backward** | Propagate from target/unsafe set | Controller synthesis, region of attraction |
| **Over-approximation** | $\widehat{\text{Reach}} \supseteq \text{Reach}$ | Proving safety (sound) |
| **Under-approximation** | $\widetilde{\text{Reach}} \subseteq \text{Reach}$ | Proving a bad state is truly reachable (falsification) |
| **Bounded-time** | Finite horizon $[0,T]$ | Most practical tools |
| **Unbounded-time** | Fixed point or invariant | Requires invariants/abstraction |
| **Hamilton–Jacobi (HJ)** | Viscosity solution of a PDE | Exact for low dimension, handles games |

#### Decidability Landscape

| Class | Reachability |
| --- | --- |
| Finite automata / finite-state discrete event systems | Decidable |
| **Timed automata** (clocks $\dot x = 1$) | Decidable (region/zone abstraction), PSPACE-complete |
| **Initialized rectangular automata** | Decidable (bisimulation to timed automata) |
| **Multirate / skewed-clock automata** | Undecidable in general |
| Linear hybrid automata (general polyhedral) | Undecidable |
| Hybrid systems with $\dot x = Ax$ (linear dynamics) | Undecidable in general; decidable for restricted cases |
| **O-minimal hybrid systems** | Decidable (finite bisimulation) |
| Piecewise-constant derivative (PCD), planar | Decidable; in 3D undecidable |

**Key Points**

- Undecidability motivates **approximate** methods: over-approximate flowpipes with controlled error.
- Decidability results are structural (finite bisimulation quotient exists); they rarely cover realistic nonlinear plants.

---

### Set Representations

The choice of set representation governs the trade-off between accuracy and scalability.

| Representation | Operations | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Hyperrectangles / boxes (intervals)** | Cheap, closed under many ops | Very fast | Wrapping effect, loose |
| **Convex polytopes (H/V-rep)** | Intersection (H), Minkowski sum (V), exact linear map | Precise | Exponential blow-up in dimension (vertices/facets) |
| **Zonotopes** | Linear map, Minkowski sum are cheap | Scalable (tens to hundreds of dims); generators grow | Intersection with guards not closed; need order reduction |
| **Support functions** | Linear map, Minkowski sum, convex hull evaluated in directions | Very scalable for linear systems (SpaceEx LGG algorithm) | Intersection costly (needs LP/convex optimization) |
| **Ellipsoids** | Linear map exact; Minkowski sum approximated | Smooth; good for LMI-based methods | Overapproximate sums |
| **Taylor models** | Polynomial + interval remainder | Handles nonlinear dynamics, tight | Cost grows with order/dimension |
| **Star sets / generalized stars** | Linear map, intersection with half-spaces cheap | Used in NNV and HyST-style tools | Representation size growth |
| **Polynomial zonotopes** | Nonlinear maps | Tight for nonlinear systems | Higher cost |
| **Level sets** | Grid-based HJ solutions | Handles nonconvex, games | Curse of dimensionality (typically $n \le 5$ or $6$) |

#### Wrapping Effect

When a set (for example, a box) is propagated through a rotation or any non-axis-aligned dynamics and re-enclosed by the same representation at each step, errors accumulate. After $k$ steps the over-approximation can grow exponentially in $k$ even when the true set does not. Representations that are closed (or nearly closed) under linear maps — zonotopes, support functions, polytopes — avoid this for linear dynamics.

---

### Reachability for Continuous Dynamics (Flowpipes)

The core subroutine of hybrid reachability is computing a **flowpipe**: a sequence of sets $R_0, R_1, \dots, R_K$ with step $\delta$ such that

$$\{\varphi(t, x_0) \mid x_0 \in X_0,\ t \in [k\delta, (k+1)\delta]\} \subseteq R_k$$

#### Linear Time-Invariant Systems

For $\dot x = Ax + Bu$, $x(0) \in X_0$, $u(t) \in U$:

$$x(t) = e^{At} x_0 + \int_0^t e^{A(t-s)} B u(s)\, ds$$

Discretizing with step $\delta$ gives the recursion:

$$X_{k+1} = e^{A\delta} X_k \oplus \mathcal{V}_\delta$$

where $\oplus$ is the Minkowski sum and $\mathcal{V}_\delta$ bounds the effect of inputs over one step.

**Bloating (convexification) of the time-interval.** Between sample times, the true trajectories deviate from the straight line connecting $x_k$ and $x_{k+1}$. A standard conservative enclosure is

$$R_k = \text{ConvexHull}(X_k \cup e^{A\delta} X_k) \oplus \alpha_\delta B_{\infty}$$

with a bloating factor, for example

$$\alpha_\delta = \left(e^{\|A\|\delta} - 1 - \|A\|\delta\right) \sup_{x_0 \in X_0} \|x_0\|$$

(as derived in the Girard et al. zonotope-based method; the exact form depends on the algorithm and norm choice).

#### Support Function Method (LGG / SpaceEx)

For a convex set $S$, the support function in direction $\ell$ is

$$\rho_S(\ell) = \max_{x \in S} \ell^\top x$$

A set is represented by evaluating $\rho_S$ in a finite set of template directions. The flow successor satisfies

$$\rho_{e^{A\delta}S}(\ell) = \rho_S\left((e^{A\delta})^\top \ell\right)$$

and the Minkowski sum satisfies

$$\rho_{S_1 \oplus S_2}(\ell) = \rho_{S_1}(\ell) + \rho_{S_2}(\ell)$$

so the entire flowpipe is computed by repeated evaluation of $\rho$ at transformed directions, with no explicit set construction. This scales to systems with hundreds of continuous variables when the sets are convex.

#### Nonlinear Systems

Common approaches:

1. **Linearization with error bounds.** Linearize around a reference trajectory and bound the Lagrange remainder (conservative linearization, as in CORA).
2. **Taylor model integration (Flow*).** Represent the flow as a Taylor polynomial in the initial state and time plus an interval remainder; integrate via Picard operator.
3. **Interval / validated numerics.** Use interval Taylor methods (CAPD, VNODE-LP) to enclose solutions with verified bounds.
4. **Hamilton–Jacobi–Isaacs (HJI).** Solve the PDE



   $$\frac{\partial V}{\partial t} + \min\left(0,\ \max_{u}\min_{d}\ \nabla V^\top f(x,u,d)\right) = 0$$

   for the backward reachable tube; level sets $\{V \le 0\}$ give the reachable/avoidable region (used in tools such as the Level Set Toolbox and helperOC).
5. **Barrier certificates (alternative to set propagation).** Find $B(x)$ with $B \le 0$ on Init, $B > 0$ on $\mathcal{U}$, and $\nabla B^\top f \le 0$ on $B = 0$; then $\{B \le 0\}$ is a forward-invariant set excluding $\mathcal{U}$. This proves unbounded-time safety without explicit propagation, using SOS programming.
6. **Monte Carlo / data-driven reachability.** Sample trajectories and use conformal or scenario-based guarantees (probabilistic, not sound in the deterministic sense).

---

### Hybrid Reachability Algorithms

#### Basic Forward Algorithm

The standard hybrid reachability loop alternates flowpipe computation and discrete post-computation:



```
Algorithm: HybridReach(H, T, J)
  Waiting ← {(q0, X0, jumps=0)}   // symbolic states
  Passed  ← ∅
  while Waiting ≠ ∅:
      pop (q, S, j) from Waiting
      if (q,S) ⊆ Passed: continue              // inclusion check
      flowpipe ← Flow(q, S, T)                  // intersect with Inv(q)
      add (q, flowpipe) to Passed
      if flowpipe ∩ Unsafe ≠ ∅: report possibly unsafe
      if j < J:
          for each edge e = (q, q') :
              for each R_k in flowpipe:
                  S' ← Reset_e( R_k ∩ Guard(e) )
                  if S' ≠ ∅: push (q', S', j+1) to Waiting
  return Passed
```

The complexity comes from:

- **Guard intersection**: computing $R_k \cap G(e)$ with set representations that are not closed under intersection (zonotopes, support functions).
- **Aggregation**: many flowpipe segments intersect the guard, producing many successor sets; **aggregation** (convex hull or zonotope union) reduces the branching but loses precision.
- **Jump-count explosion**: number of symbolic states grows exponentially with $J$ if not aggregated.

#### Guard Intersection Techniques

| Technique | Idea | Notes |
| --- | --- | --- |
| **Template polyhedra** | Bound intersection in fixed directions | Fast, loose |
| **Zonotope–halfspace intersection** | Over-approximate by parallelotopes or convex-optimization-based enclosures | Used in CORA |
| **Support-function intersection** | Evaluate via LP/convex optimization | Used in SpaceEx |
| **Orthogonal projection / hyperplane method** | Project intersection onto guard hyperplane and lift | Reduces dimension |
| **Time-refinement** | Smaller steps near guard | Improves accuracy, higher cost |

#### Aggregation Strategies

- **Convex hull aggregation** (all intersecting segments combined into one successor set)
- **Clustering** (group by proximity before aggregating)
- **No aggregation** (exact enumeration of segments; exponential growth)
- **Deaggregation / refinement** (split sets that cause spurious violations)

#### Handling Zeno and Time Convergence

Executions with infinitely many jumps in finite time (Zeno behavior) cause the jump-bounded algorithm to never terminate if the jump bound is omitted. Practical tools enforce $J_{\max}$ or time bound $T$, so verification results are only valid over the bounded horizon; this must be stated explicitly in any safety claim.

#### Abstraction-Based Methods

| Method | Description |
| --- | --- |
| **Predicate abstraction / CEGAR** | Abstract continuous space by predicates; refine using spurious counterexamples |
| **Finite bisimulation quotients** | Exact for timed/rectangular/o-minimal classes |
| **Hybridization** | Approximate nonlinear dynamics by piecewise-affine models with bounded error (affine-with-input-uncertainty) and run linear reachability on each cell |
| **Discrete abstractions of control systems (e.g., symbolic models)** | Approximately bisimilar finite-state models enabling controller synthesis |

#### Deductive Alternative: Differential Dynamic Logic

**KeYmaera X** proves safety of hybrid programs using **differential dynamic logic** $d\mathcal{L}$ with proof rules for differential invariants, differential cuts, and ghosts:

$$\phi \rightarrow [\alpha]\psi$$

reads "if $\phi$ holds initially, then after all runs of hybrid program $\alpha$, $\psi$ holds." Deductive verification provides unbounded-time, parametric proofs (symbolic parameters) but requires human guidance for invariants, in contrast to the automatic but bounded nature of set-propagation tools.

---

### Worked Example: Thermostat Hybrid Automaton

A room with temperature $x$; heater ON raises temperature, heater OFF lowers it.

- Mode `Off`: $\dot x = -a x$, invariant $x \ge 18$
- Mode `On`: $\dot x = -a x + b$, invariant $x \le 22$
- Transition `Off → On` guard $x \le 19$
- Transition `On → Off` guard $x \ge 21$
- Initial: `Off`, $x \in [19, 20]$; Unsafe: $x < 17$ or $x > 23$

The safety property is that $x$ always remains in $[17, 23]$.

```mermaid
stateDiagram-v2
    [*] --> Off : x in [19,20]
    Off --> On : x <= 19
    On --> Off : x >= 21
    note right of Off
        flow: x' = -a*x
        inv: x >= 18
    end note
    note right of On
        flow: x' = -a*x + b
        inv: x <= 22
    end note
```

Because the thresholds are separated (19 and 21, a hysteresis band), the minimum dwell time is bounded below, so Zeno behavior is excluded and a bounded-jump analysis is representative of long-horizon behavior.

**Example (Python, interval-based flowpipe with explicit Euler enclosure)**

This is a conceptual sketch using closed-form solutions for the scalar affine system. It illustrates the forward-reachability loop and is not a validated-numerics tool.

```python
import numpy as np

a, b = 0.1, 3.0          # cooling rate, heating input
dt   = 0.05
T    = 40.0
J    = 20

# Interval [lo, hi] represents the reachable set of x
def flow_interval(lo, hi, mode, steps):
    """Exact interval propagation for scalar affine dynamics x' = -a x + c."""
    c = 0.0 if mode == "Off" else b
    xeq = c / a
    pipe = []
    for k in range(steps + 1):
        t = k * dt
        decay = np.exp(-a * t)
        # monotone map in x0, so interval endpoints map to endpoints
        l = xeq + (lo - xeq) * decay
        h = xeq + (hi - xeq) * decay
        pipe.append((min(l, h), max(l, h), t))
    return pipe

def hybrid_reach():
    waiting = [("Off", 19.0, 20.0, 0, 0.0)]  # mode, lo, hi, jumps, t0
    results = []
    while waiting:
        mode, lo, hi, j, t0 = waiting.pop()
        steps = int((T - t0) / dt)
        pipe = flow_interval(lo, hi, mode, steps)
        guard_hits = []
        for (l, h, t) in pipe:
            # invariants
            if mode == "Off" and l < 18.0: break
            if mode == "On"  and h > 22.0: break
            results.append((mode, l, h, t0 + t))
            if mode == "Off" and l <= 19.0 and h >= 0:   # intersects x <= 19
                guard_hits.append((max(l, -np.inf), min(h, 19.0), t))
            if mode == "On" and h >= 21.0:
                guard_hits.append((max(l, 21.0), h, t))
        if guard_hits and j < J:
            # aggregation: hull of all intersecting segments
            glo = min(g[0] for g in guard_hits)
            ghi = max(g[1] for g in guard_hits)
            gt  = guard_hits[0][2]
            nxt = "On" if mode == "Off" else "Off"
            waiting.append((nxt, glo, ghi, j + 1, t0 + gt))
    return results

res = hybrid_reach()
unsafe = [r for r in res if r[1] < 17.0 or r[2] > 23.0]
print("Reachable segments:", len(res), " | unsafe hits:", len(unsafe))
```

**Output**

Qualitative expectation (exact numbers depend on parameters, step size, and the simplified aggregation used here):

- The reachable interval oscillates inside roughly $[18, 22]$ after the first few jumps.
- No segment intersects the unsafe region, so the bounded-horizon safety claim holds for the chosen $T$ and $J$.
- Because aggregation takes the hull of all guard-intersecting segments, the computed intervals are an over-approximation and may be somewhat wider than the true reachable set.

---

### Tools Landscape

| Tool | Approach | Dynamics | Notes |
| --- | --- | --- | --- |
| **SpaceEx** | Support functions, polyhedra | Linear hybrid automata | High-dimensional linear systems; legacy but influential |
| **CORA** (MATLAB) | Zonotopes, polynomial zonotopes, conservative linearization | Linear, nonlinear, hybrid | Active development; supports neural-network verification |
| **Flow*** | Taylor models | Nonlinear hybrid | Polynomial ODEs, validated integration |
| **JuliaReach (ReachabilityAnalysis.jl, LazySets.jl)** | Lazy set computations, multiple algorithms | Linear, nonlinear, hybrid | Julia ecosystem; composable |
| **HyLAA** | Simulation-guided reachability | Linear hybrid | Uses simulation to focus the analysis |
| **C2E2** | Simulation-based with discrepancy functions | Nonlinear hybrid | Bounded verification |
| **dReach / dReal** | δ-decidability with SMT | Nonlinear hybrid | Bounded model checking; δ-complete answers |
| **KeYmaera X** | Deductive $d\mathcal{L}$ proofs | Hybrid programs | Unbounded-time, parametric |
| **HyST** | Model translator | Multiple formats | Converts between tool input languages |
| **Level Set Toolbox / helperOC** | Hamilton–Jacobi | Nonlinear, differential games | Low dimension |
| **PHAVer** | Exact polyhedral arithmetic | Linear hybrid | Rational arithmetic; slower |
| **UPPAAL** | Zone-based | Timed automata (and priced/stochastic variants) | Industrial-grade for real-time systems |
| **Breach / S-TaLiRo** | Falsification via temporal-logic robustness | Simulink models | Black-box testing rather than proof |

[Unverified] Tool maintenance status and supported versions change over time; consult each project's repository for current capabilities. The **ARCH-COMP** (Applied Verification for Continuous and Hybrid Systems) friendly competition provides periodic benchmark comparisons of tools across categories (linear, nonlinear, hybrid, neural-network control systems).

---

### Specifications Beyond Safety

| Property | Formulation | Method |
| --- | --- | --- |
| **Safety (invariance)** | $\square\, \neg\mathcal{U}$ | Forward reachability, barrier certificates |
| **Reachability / liveness (goal)** | $\Diamond\, \mathcal{G}$ | Backward reachability, Lyapunov-like functions |
| **Reach-avoid** | $\neg\mathcal{U}\ \mathcal{U}_{\text{until}}\ \mathcal{G}$ | HJ reach-avoid, abstraction + games |
| **Signal Temporal Logic (STL)** | Bounded-time properties over real-valued signals | Reachability with STL monitors, robustness-based falsification |
| **Stability / region of attraction** | Inner approximation of basin | Backward reachable tube, SOS |
| **Invariance (controlled)** | Maximal controlled invariant set | Fixed-point of backward operator, viability kernel |

**Controller synthesis with reachability.** Given a control input $u \in U$ and adversarial disturbance $d \in D$, the **viability / safe set** is the largest set from which a controller can keep the system out of $\mathcal{U}$ forever. It is computed as the complement of the backward reachable set of $\mathcal{U}$ under the worst-case disturbance and best-case control, for example via HJI. This yields **safety filters** (also called least-restrictive supervisors) that override a performance controller only near the boundary of the safe set.

---

### Workflow for Reachability-Based Verification of a CPS

```mermaid
flowchart TD
    A[Model plant and controller as hybrid automaton] --> B[Specify Init, Unsafe, horizon T and jump bound J]
    B --> C{Dynamics class?}
    C -- Linear --> D[Support function or zonotope flowpipe]
    C -- Nonlinear --> E[Taylor model, conservative linearization, or hybridization]
    C -- Timed or rectangular --> F[Zone or region abstraction]
    D --> G[Intersect flowpipe with guards, apply resets]
    E --> G
    F --> G
    G --> H[Aggregate successors, check inclusion with Passed]
    H --> I{Unsafe intersection?}
    I -- No --> J[Safe over horizon: document assumptions]
    I -- Yes --> K{Counterexample real?}
    K -- Spurious --> L[Refine: smaller step, tighter sets, deaggregate]
    L --> D
    K -- Real --> M[Redesign controller, add hysteresis, tighten guards]
    M --> A
```

---

### Illustration: Flowpipe and Guard Intersection

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Hybrid Reachability: Flowpipe, Guard, Reset (svg_diagram)</text>

<line x1="50" y1="320" x2="610" y2="320" stroke="#444" />
<line x1="50" y1="320" x2="50" y2="50" stroke="#444" />
<text x="610" y="338" text-anchor="end">x1</text>
<text x="40" y="58" text-anchor="end">x2</text>

<rect x="520" y="60" width="80" height="120" fill="#f8d0d0" stroke="#d62728" />
<text x="560" y="125" text-anchor="middle" fill="#d62728">Unsafe</text>

<line x1="400" y1="70" x2="400" y2="310" stroke="#2ca02c" stroke-width="2" stroke-dasharray="6,4" />
<text x="400" y="62" text-anchor="middle" fill="#2ca02c">Guard G(e)</text>

<rect x="70" y="250" width="40" height="40" fill="#cfe3f5" stroke="#1f77b4" />
<text x="90" y="305" text-anchor="middle" fill="#1f77b4">Init</text>

<polygon points="70,250 110,250 150,225 190,200 230,185 270,175 310,170 350,168 395,168 395,210 350,215 310,222 270,232 230,245 190,262 150,280 110,290 70,290" fill="#cfe3f5" fill-opacity="0.6" stroke="#1f77b4" />
<text x="230" y="160" text-anchor="middle" fill="#1f77b4">Flowpipe, mode q1</text>

<path d="M 400 190 C 430 240, 440 270, 470 280" fill="none" stroke="#9467bd" stroke-width="2" />
<polygon points="470,280 460,270 464,284" fill="#9467bd" />
<text x="445" y="228" fill="#9467bd">reset R(e,x)</text>

<polygon points="470,270 505,262 540,268 575,285 575,305 540,300 505,296 470,298" fill="#ffe0b3" fill-opacity="0.8" stroke="#ff7f0e" />
<text x="525" y="320" text-anchor="middle" fill="#ff7f0e" dy="-30">q2 flowpipe</text>
</svg>

---

### Handling Uncertainty and Scalability

**Sources of nondeterminism.**

- Initial set uncertainty (parameter ranges, sensor offsets)
- Bounded disturbances and measurement noise
- Nondeterministic discrete choices (e.g., scheduler decisions)
- Parametric uncertainty (uncertain plant coefficients, modeled as intervals or as additional constant states with $\dot p = 0$)

**Scalability techniques.**

| Technique | Benefit |
| --- | --- |
| **Lazy set computation** | Delay constructing sets until a query (safety check) requires it |
| **Order reduction (zonotopes)** | Bound generator count, trading precision for speed |
| **Decoupling / compositional verification** | Exploit weakly coupled subsystems; assume-guarantee contracts |
| **Parallel reachability** | Split initial set and propagate branches in parallel |
| **Simulation-guided reachability** | Use simulations to determine tight bloating (discrepancy functions) |
| **Symmetry and reduction** | Exploit symmetric agents (platoons, swarms) |
| **Neural-network surrogates** | Verify closed loops with NN controllers using star sets or polynomial zonotopes |

---

### Reachability in Industry 4.0 Contexts

- **Automated guided vehicle (AGV) fleets**: Reach-avoid analysis with worst-case human or obstacle motion yields safe-speed and stopping-distance limits within shared floor spaces.
- **Human–robot collaboration (ISO/TS 15066 context)**: Forward reachable occupancy of a manipulator over its stopping time defines the protective separation distance; set-based occupancy checks can verify that a human body model cannot enter the robot's reachable volume faster than the controller can react.
- **Process industry (batch reactors, tank networks)**: Hybrid automata of valves and pumps verify that levels or temperatures never exceed safety thresholds under bounded disturbances.
- **Smart grid and power electronics**: Verify voltage and current bounds in converters with switching logic; hysteresis bands remove Zeno risk and bound switching frequency.
- **Automotive and ADAS**: Online reachability computes drivable-area and collision-free sets for motion planning; offline verification validates mode-switching logic in adaptive cruise control and lane-keeping.
- **PLC logic verification**: Translate IEC 61131-3 programs (ladder, structured text) together with a plant model into a hybrid or timed automaton; prove interlock properties with zone-based or SMT-based tools.
- **Digital twins**: The twin supplies the plant model; reachability on the twin provides runtime safety monitoring and what-if analysis before deploying a new control mode.
- **Runtime assurance (Simplex architecture)**: A verified safety controller and a decision module based on reachable sets switch from an unverified high-performance controller to the safe controller when the reachable set approaches the unsafe boundary.

---

### Common Pitfalls

- **Treating bounded-horizon results as unbounded.** A flowpipe over $[0,T]$ with $J$ jumps proves nothing beyond that horizon unless an invariant or fixed point is established.
- **Ignoring spurious counterexamples.** An unsafe intersection from an over-approximation may not correspond to any real trajectory; always attempt refinement or validate with simulation before concluding the design is unsafe.
- **Unsound numerics.** Floating-point round-off can make computed sets slightly smaller than the true sets. Sound tools use interval or rational arithmetic, or outward rounding; verify that a tool provides this if soundness is required.
- **Model fidelity gap.** Safety of the model does not imply safety of the plant: unmodeled delays, sensor quantization, actuator saturation, and sampling must be included, or the safety claim must state the assumptions.
- **Excessively coarse aggregation.** Convex-hull aggregation over a nonconvex union can include states far from any true execution, producing false alarms.
- **Choosing a time step too large.** The bloating term grows with the step, so coarse steps produce loose flowpipes; very small steps increase cost and numerical drift in set representations.
- **Zeno executions.** Models with accumulating switching can stall jump-bounded algorithms or hide behavior past the accumulation time; regularize (hysteresis, minimum dwell time) before analysis.
- **Dimension blow-up.** Grid-based HJ methods are limited to low dimension; use decomposition or switch to set-propagation methods for larger systems.

---

### Design Checklist

1. Define the hybrid model: modes, invariants, guards, resets, inputs, disturbances; include sampling and delays where relevant.
2. State the specification: unsafe set $\mathcal{U}$, goal set, temporal-logic formula, horizon $T$, and jump bound $J$.
3. Classify the dynamics (timed, rectangular, linear, nonlinear) and select a matching algorithm and set representation.
4. Check for Zeno risk and regularize guards with hysteresis or minimum dwell time.
5. Run the forward computation with sound arithmetic; monitor flowpipe width to detect excessive over-approximation.
6. If an unsafe intersection appears, refine (step size, deaggregation, higher-order models) and cross-check with simulation or falsification.
7. For unbounded-time claims, supplement with invariants, barrier certificates, or deductive proofs.
8. Document all assumptions (model validity, disturbance bounds, horizon) alongside the verification result.
9. Re-run the analysis whenever controller parameters, plant parameters, or mode logic change, and integrate into the CI pipeline where practical.

---

**Conclusion**

Reachability analysis turns the safety question for hybrid systems into a computable set-propagation problem. Exact reachability is undecidable for general hybrid automata, so practical verification relies on sound over-approximations (support functions, zonotopes, Taylor models), abstractions (timed, rectangular, hybridization, CEGAR), Hamilton–Jacobi methods for low-dimensional games, barrier certificates for unbounded-time invariance, and deductive proof systems such as differential dynamic logic. Success depends on choosing the right set representation, managing guard intersections and aggregation, regularizing Zeno-prone models, and stating clearly the horizon and assumptions under which a safety claim holds. Tool capabilities and performance vary with model structure, version, and solver settings.

**Next Steps**

- Implement zonotope-based flowpipes for a linear system and compare against support-function results on the same model.
- Model the thermostat or a two-tank system in JuliaReach or CORA and compare aggregation strategies.
- Derive a barrier certificate with SOS programming for a polynomial system and compare to forward reachability.
- Compute a Hamilton–Jacobi backward reachable tube for a low-dimensional vehicle model and build a safety filter.
- Explore ARCH-COMP benchmarks to evaluate tools on standard hybrid problems.

**Related Topics**

- Hybrid Automata and Hybrid Time Domains
- Switching Stability and Zeno Behavior
- Timed Automata and Zone-Based Verification
- Barrier Certificates and Sum-of-Squares Programming
- Hamilton–Jacobi Reachability and Differential Games
- Differential Dynamic Logic and KeYmaera X
- Signal Temporal Logic and Falsification
- Neural Network Controller Verification
- Runtime Assurance and the Simplex Architecture
- Supervisory Control of Discrete Event Systems
- Digital Twins for Verification and Monitoring
- Symbolic Control and Discrete Abstractions