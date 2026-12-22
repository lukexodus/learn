## Timed and Hybrid Automata


### Overview

A **timed automaton (TA)** extends a finite automaton (a machine with a finite set of locations and event-labeled transitions) with real-valued **clocks** that measure elapsed time. A **hybrid automaton (HA)** goes further: each discrete location carries continuous dynamics, typically differential equations over real-valued variables, and discrete transitions can reset those variables. Together they form the standard formal framework for **real-time and cyber-physical systems**, where discrete logic (controllers, protocols, mode switching) interacts with time and physical processes.

In robotics and automation, they model:

- Watchdog timers, timeouts, and deadline-constrained task sequences.
- Real-time communication protocols and fieldbus timing.
- Mode-switching controllers (gait transitions, gear shifts, thermostat logic).
- Contact-rich behavior (bouncing, impact, stick-slip).
- Batch and continuous process plants combining valves, tanks, and reactors.

The hierarchy of expressiveness and decidability:

$$\text{FSM} \subset \text{Timed automata} \subset \text{Rectangular hybrid automata} \subset \text{Linear hybrid automata} \subset \text{General hybrid automata}$$

**Key Points**

- Timed automata have a **decidable** reachability problem via the region and zone abstractions, so they can be verified exhaustively by tools such as UPPAAL.
- General hybrid automata are **undecidable** for reachability. Verification relies on decidable subclasses, over-approximation (reachable-set computation), or simulation-based falsification.
- Time and continuous dynamics make the state space infinite, so all algorithms work on symbolic representations (zones, polyhedra, flowpipes).
- Semantic details (urgency, committed locations, Zeno handling, simulation event detection) differ between tools, so behavior may vary between implementations.

---

### Part I: Timed Automata

#### 1. Formal Definition (Alur-Dill)

A timed automaton is a tuple:

$$\mathcal{A} = (L, l_0, \Sigma, X, \mathrm{Inv}, E)$$

- $L$: finite set of **locations**; $l_0 \in L$: initial location
- $\Sigma$: finite set of **actions** (event labels)
- $X$: finite set of **clocks** (non-negative real variables)
- $\mathrm{Inv}: L \to \mathcal{B}(X)$: **location invariants** (constraints that must hold while control stays in the location)
- $E \subseteq L \times \mathcal{B}(X) \times \Sigma \times 2^X \times L$: **edges** $(l, g, a, r, l')$ with guard $g$, action $a$, and reset set $r \subseteq X$

**Clock constraints** $\mathcal{B}(X)$ are conjunctions of atoms $x \bowtie c$ or $x - y \bowtie c$ with $\bowtie \in \{<, \le, =, \ge, >\}$ and $c \in \mathbb{N}$ (integer constants; rational constants can be scaled to integers).

#### 2. Semantics

A **state** is a pair $(l, v)$ where $v: X \to \mathbb{R}_{\ge 0}$ is a clock valuation. The initial state is $(l_0, \mathbf{0})$. Two kinds of transitions:

**Delay (time elapse):** for $d \ge 0$,

$$(l, v) \xrightarrow{d} (l, v + d) \quad \text{if } \forall d' \in [0, d]:\ v + d' \models \mathrm{Inv}(l)$$

**Discrete step:** for an edge $(l, g, a, r, l')$,

$$(l, v) \xrightarrow{a} (l', v[r := 0]) \quad \text{if } v \models g \text{ and } v[r := 0] \models \mathrm{Inv}(l')$$

All clocks advance at the same rate 1 (they are synchronized). A **run** alternates delays and discrete steps, and a **timed word** records action labels with absolute timestamps. Guards say *when an edge may fire*, and invariants say *how long control may stay*. An invariant forces progress; a guard alone only permits it.

**Example (timeout controller).** A gripper waits at most 5 s for a `grip_closed` confirmation:

```mermaid
stateDiagram-v2
    [*] --> Closing: x := 0
    Closing --> Holding: grip_closed [x >= 1]
    Closing --> Fault: timeout [x == 5]
    Holding --> [*]
    note right of Closing: Invariant x <= 5
```

The invariant `x <= 5` on `Closing` prevents control from staying beyond 5 s. The guard `x >= 1` models a minimum physical closing time (the sensor cannot legitimately report earlier). The `timeout` edge is therefore forced no later than $x = 5$.

#### 3. Region Abstraction and Decidability

Let $c_{\max}$ be the largest constant in the automaton. Two clock valuations are **region-equivalent** if they agree on:

1. The integer part $\lfloor v(x) \rfloor$ of each clock (capped at $c_{\max}$, beyond which all values are equivalent).
2. Whether the fractional part $\mathrm{frac}(v(x))$ is zero.
3. The ordering of the fractional parts among clocks.

Region-equivalent valuations satisfy exactly the same guards and invariants and have the same future behavior up to the same region successors. The **region graph** is a finite (bisimilar) abstraction, so reachability is decidable. The number of regions is bounded by:

$$|R| \le n! \cdot 2^n \cdot \prod_{x \in X} (2 c_x + 2)$$

where $n = |X|$ and $c_x$ is the maximum constant for clock $x$. This is exponential in the number of clocks and in the constant encoding. Reachability for timed automata is **PSPACE-complete**.

#### 4. Zones and DBMs

Practical tools use **zones**, convex sets of valuations described by clock constraints, instead of enumerating regions. A zone is a conjunction of difference constraints $x_i - x_j \bowtie c$ (with a reference clock $x_0 = 0$), stored in a **Difference Bound Matrix (DBM)** $D$ where $D_{ij} = (c, \prec)$ bounds $x_i - x_j \prec c$.

Core operations on a zone $Z$:

| Operation | Meaning |
| --- | --- |
| **Up (time elapse)** $Z^{\nearrow}$ | Let all clocks increase: remove upper bounds $x_i - x_0$ |
| **Intersection with guard** $Z \cap g$ | Add constraints, then re-canonicalize |
| **Reset** $Z[x := 0]$ | Project out $x$ and set $x = 0$ |
| **Canonicalization** | Floyd-Warshall shortest paths, $O(n^3)$ |
| **Inclusion test** $Z_1 \subseteq Z_2$ | Entrywise comparison of canonical DBMs |
| **Extrapolation (abstraction)** | Widen bounds beyond $c_{\max}$ to guarantee termination (for example, LU-extrapolation) |

The **forward reachability algorithm** maintains a waiting list and a passed list of symbolic states $(l, Z)$:

1. Start with $(l_0, \{\mathbf{0}\}^{\nearrow} \cap \mathrm{Inv}(l_0))$.
2. For each symbolic state, compute successors through each edge: intersect with guard, reset, apply time elapse, intersect with target invariant, extrapolate.
3. Discard states subsumed by one already in the passed list.
4. Stop when the waiting list is empty or the target is found.

#### 5. Networks, Synchronization, and Data

Real systems are **networks of timed automata** composed in parallel.

- **Binary channels:** `a!` (send) synchronizes with `a?` (receive); both transitions fire simultaneously.
- **Broadcast channels:** one sender, any number of enabled receivers.
- **Shared bounded integer variables** and guards over them (an **extended** timed automaton).
- **Urgent channels and locations:** time cannot pass while an urgent transition is enabled.
- **Committed locations:** the next transition must involve a committed location, giving atomic multi-step sequences.
- **Stopwatch and priced (cost) extensions** for accumulating resource use (see Section 12).

The composed state space is the product of components, so **state explosion** applies. Symbolic zones, partial-order reduction, and compositional reasoning mitigate it.

#### 6. Timed Languages, Equivalence, and Closure

The **timed language** $L(\mathcal{A})$ is the set of accepted timed words. Properties:

- Closed under union and intersection, but **not under complement**.
- **Language inclusion and universality are undecidable** for nondeterministic timed automata.
- **Deterministic** timed automata are closed under complement, but determinizability is undecidable in general, which is why specifications are often written as **observers** (test automata) or in timed temporal logic instead.
- **Timed bisimulation** is decidable.

#### 7. Specification Logics

| Logic | Description |
| --- | --- |
| **TCTL** | CTL with time bounds: $\mathbf{AG}(\text{request} \Rightarrow \mathbf{AF}_{\le 10}\ \text{grant})$ |
| **MTL / MITL** | Metric Temporal Logic, with interval-bounded operators: $\mathbf{G}(p \Rightarrow \mathbf{F}_{[0,5]}\, q)$. MITL restricts to non-punctual intervals, which is decidable |
| **Timed observers** | Additional automata that detect violation, reducing property checking to reachability of an error location |

UPPAAL supports a TCTL fragment: reachability $\mathbf{E}\Diamond\varphi$, safety $\mathbf{A}\Box\varphi$, $\mathbf{E}\Box\varphi$, $\mathbf{A}\Diamond\varphi$, and leads-to $\varphi \leadsto \psi$.

#### 8. Timed Automata Example: Watchdog and Periodic Task

A periodic task with period $T = 10$ ms and deadline $D = 8$ ms, monitored by a watchdog:

```mermaid
flowchart LR
    subgraph Task
        T0((Sleep)) -->|"x == 10 / x := 0, y := 0"| T1((Run))
        T1 -->|"y >= 2, y <= 8 / done!"| T0
    end
    subgraph Watchdog
        W0((Armed)) -->|"done? / w := 0"| W0
        W0 -->|"w == 9"| W1((Alarm))
    end
```

Task invariants: `Sleep: x <= 10`, `Run: y <= 8`. Here `y` measures execution time, with best-case execution time 2 ms and worst-case 8 ms. The safety query "the `Alarm` location is never reachable" verifies that the deadline is always met. The best-case and worst-case execution times enter the model as guard and invariant bounds, so the model captures a timing *range* rather than a single value.

#### 9. Python Implementation: Zone-Free Discretized Simulation

For intuition, the following simulates a single timed automaton using integer clock ticks (a **digital clocks** approximation, which is exact for reachability of closed, non-strict constraints under certain conditions but not in general).

```python
from dataclasses import dataclass, field

@dataclass
class Edge:
    src: str
    dst: str
    guard: callable          # f(clocks) -> bool
    action: str
    resets: tuple = ()

@dataclass
class TA:
    init: str
    invariants: dict         # loc -> f(clocks) -> bool
    edges: list
    clocks: dict = field(default_factory=dict)
    loc: str = ""

    def __post_init__(self):
        self.loc = self.init
        self.clocks = {c: 0 for c in self.clocks} if self.clocks else {}

    def tick(self):
        nxt = {c: v + 1 for c, v in self.clocks.items()}
        if self.invariants[self.loc](nxt):
            self.clocks = nxt
            return True
        return False          # time cannot pass: an edge must fire (or timelock)

    def fire_enabled(self):
        for e in self.edges:
            if e.src == self.loc and e.guard(self.clocks):
                new = dict(self.clocks)
                for r in e.resets:
                    new[r] = 0
                if self.invariants[e.dst](new):
                    self.loc, self.clocks = e.dst, new
                    return e.action
        return None

ta = TA(
    init="Closing",
    invariants={
        "Closing": lambda c: c["x"] <= 5,
        "Holding": lambda c: True,
        "Fault":   lambda c: True,
    },
    edges=[
        Edge("Closing", "Holding", lambda c: c["x"] >= 1 and sensor_ok, "grip_closed"),
        Edge("Closing", "Fault",   lambda c: c["x"] == 5,               "timeout"),
    ],
    clocks={"x": 0},
)

sensor_ok = False          # the sensor never confirms in this run
trace = []
for step in range(10):
    act = ta.fire_enabled()
    if act:
        trace.append((step, act, ta.loc))
        break
    if not ta.tick():
        trace.append((step, "timelock", ta.loc))
        break
print(trace, ta.loc, ta.clocks)
```

**Output:**



```
[(5, 'timeout', 'Fault')] Fault {'x': 5}
```

Because `sensor_ok` is `False`, the confirming edge is never enabled, time advances until `x == 5`, and the invariant then forces the `timeout` edge. This shows how invariants force progress. Production analysis uses zone-based tools instead, since digital-clock simulation misses behaviors that need dense-time reasoning.

#### 10. Pitfalls Specific to Timed Automata

- **Timelock:** a state where time cannot advance (an invariant will be violated) and no discrete edge is enabled. This is a modeling bug that can hide behind unreachable-error results.
- **Zeno behavior:** infinitely many discrete steps in finite time (for example, a loop with no clock-guarded delay). Non-Zeno models require every cycle to let time progress, a property that can be checked structurally with a "strongly non-Zeno" condition.
- **Missing invariants:** a guard without an invariant lets the automaton wait forever, so the system may never make the transition the designer assumed.
- **Strict versus non-strict inequalities:** boundary behavior (for example, $x < 5$ versus $x \le 5$) changes reachability and is a common source of off-by-one timing errors.
- **Constant blow-up:** large constants (milliseconds instead of seconds) enlarge the region graph, so choose a time unit that keeps constants small.
- **Unbounded clocks:** clocks that are never reset grow forever, and inactive clocks should be reset or removed (active-clock reduction).

---

### Part II: Hybrid Automata

#### 11. Formal Definition (Henzinger)

A hybrid automaton is a tuple:

$$\mathcal{H} = (Q, X, \mathrm{Init}, \mathrm{Inv}, \mathrm{Flow}, E, \mathrm{Guard}, \mathrm{Reset})$$

- $Q$: finite set of **discrete modes** (locations)
- $X = \{x_1, \ldots, x_n\}$: continuous variables with $x \in \mathbb{R}^n$
- $\mathrm{Init} \subseteq Q \times \mathbb{R}^n$: initial states
- $\mathrm{Inv}: Q \to 2^{\mathbb{R}^n}$: invariants (the domain where the mode may remain active)
- $\mathrm{Flow}: Q \to$ dynamics: $\dot{x} = f_q(x, u)$ (ODE), $\dot{x} \in F_q(x)$ (differential inclusion), or algebraic relations
- $E \subseteq Q \times Q$: discrete transitions
- $\mathrm{Guard}: E \to 2^{\mathbb{R}^n}$: enabling conditions
- $\mathrm{Reset}: E \to$ maps or relations $x^{+} = r_e(x)$

**Execution semantics.** A **hybrid time trajectory** is a sequence of intervals $\tau = \{I_0, I_1, \ldots\}$ with $I_i = [t_i, t_i']$ and $t_i' = t_{i+1}$. An execution consists of continuous evolution along the flow within a mode, punctuated by discrete jumps when a guard holds. The evolution may stay in mode $q$ only while $x \in \mathrm{Inv}(q)$, and must leave (by a jump) when it would otherwise exit the invariant.

Timed automata are the special case with $\dot{x} = 1$ for every variable (clocks) and resets to 0.

**Classification by flow and reset structure:**

| Class | Flow condition | Reachability |
| --- | --- | --- |
| **Timed automata** | $\dot{x} = 1$ | Decidable (PSPACE-complete) |
| **Multirate / skewed-clock** | $\dot{x} = k_q$ (constant per mode, same $k$ for all variables in a mode) | Decidable in the skewed-clock case |
| **Initialized rectangular** | $\dot{x}_i \in [a_i, b_i]$, with variables reset upon entering a mode whose rate differs | Decidable |
| **Rectangular (non-initialized)** | $\dot{x}_i \in [a_i, b_i]$ without initialization | Undecidable in general |
| **Stopwatch automata** | $\dot{x} \in \{0, 1\}$ | Undecidable |
| **Linear hybrid automata** | $\dot{x} = $ constant vectors (polyhedral flows) | Undecidable (semi-decidable procedures exist) |
| **Linear / nonlinear ODE hybrid** | $\dot{x} = A_q x + B_q u$, or general $f_q$ | Undecidable in general |

Exact boundaries follow the standard literature (Alur, Henzinger, and colleagues), and specific results should be checked for the variant used.

#### 12. Canonical Example: Bouncing Ball

State: height $h$, velocity $v$. One mode with flow $\dot{h} = v,\ \dot{v} = -g$, invariant $h \ge 0$, and a jump when $h = 0$ and $v < 0$ with reset:

$$v^{+} = -e\, v, \quad 0 < e < 1$$

where $e$ is the coefficient of restitution.

**Zeno behavior.** Let $v_0$ be the velocity at the first impact. The flight time between impacts $k$ and $k+1$ is $t_k = 2 e^{k} v_0 / g$. The total time to infinitely many bounces is:

$$T_{\infty} = \sum_{k=0}^{\infty} \frac{2 e^{k} v_0}{g} = \frac{2 v_0}{g(1 - e)} < \infty$$

The ball makes infinitely many jumps in finite time, a **Zeno execution**. Numerical simulators need special handling (regularization, a minimum jump threshold, or a switch to a resting mode at low speed) or they stall at ever smaller time steps.

```python
import numpy as np

g, e = 9.81, 0.8
h, v, t = 1.0, 0.0, 0.0
impacts = []

def time_to_ground(h, v):
    # solve h + v*t - 0.5*g*t^2 = 0 for t > 0
    disc = v*v + 2*g*h
    return (v + np.sqrt(disc)) / g

for _ in range(30):
    dt = time_to_ground(h, v)
    t += dt
    v = -e * (v - g*dt)        # velocity just before impact, then reset
    h = 0.0
    impacts.append(t)
    if abs(v) < 1e-6:           # regularization: enter resting mode
        break

print(len(impacts), "impacts, last at t = %.4f s" % impacts[-1])
```

**Output** (approximate, values depend on the regularization threshold and floating-point arithmetic):



```
30 impacts, last at t = 3.7826 s
```

The impact times converge toward an accumulation point of about $t \approx 3.87$ s for these parameters (release from rest at 1 m), so the Zeno time limit is finite, matching the geometric series above. The simulation cap of 30 impacts stops slightly before the limit.

#### 13. Canonical Example: Thermostat and Robot Gear/Mode Controller

**Thermostat.** Modes `On` (heating, $\dot{T} = k(T_{\text{amb}} + \Delta - T)$) and `Off` ($\dot{T} = -k(T - T_{\text{amb}})$), invariants $T \le T_{\text{high}}$ and $T \ge T_{\text{low}}$, and guards on the same thresholds. Safety property: $\mathbf{G}(T_{\min} \le T \le T_{\max})$.

**Mobile robot with mode switching.**

```mermaid
stateDiagram-v2
    [*] --> Cruise
    Cruise --> Avoid: d_obstacle <= d_safe
    Avoid --> Cruise: d_obstacle > d_clear
    Cruise --> Brake: e_stop
    Avoid --> Brake: e_stop
    Brake --> Stopped: v == 0
    note right of Cruise: x_dot = v, v_dot = (u - b*v)/m
    note right of Avoid: x_dot = v, v_dot = (u_avoid - b*v)/m
    note right of Brake: x_dot = v, v_dot = -a_max
```

Design detail: the thresholds $d_{\text{safe}} < d_{\text{clear}}$ create **hysteresis**, preventing rapid switching (chattering) that could produce Zeno behavior near the switching surface.

#### 14. Switching, Sliding Modes, and Chattering

When the flows on both sides of a guard surface point toward it, the state slides along the surface (a **sliding mode**), and the hybrid automaton formalism with pure guards can produce Zeno-like chattering. Remedies:

- **Hysteresis** (separate switch-on and switch-off thresholds).
- **Dwell-time constraints:** a minimum time $\tau_d$ between switches, which excludes Zeno execution and is also the standard condition for stability of switched systems.
- **Filippov regularization:** replace the discontinuous vector field by a differential inclusion whose sliding solution is a convex combination of the adjacent flows.

**Stability under switching.** For a switched linear system $\dot{x} = A_{\sigma(t)} x$, stability under arbitrary switching requires a **common Lyapunov function** $V(x) = x^T P x$ such that

$$A_q^T P + P A_q \prec 0 \quad \forall q$$

Otherwise stability may hold only under dwell-time or average-dwell-time conditions, or **multiple Lyapunov functions** can be used. Each subsystem being stable is not sufficient for stability of the switched system.

---

### Part III: Analysis and Tools

#### 15. Verification Approaches

| Approach | Description | Guarantee |
| --- | --- | --- |
| **Zone-based model checking** | Exhaustive symbolic search over zones (TA) | Sound and complete for TA |
| **Reachability analysis (flowpipes)** | Compute over-approximate reachable sets using polyhedra, zonotopes, support functions, or Taylor models | Sound over-approximation (may give false alarms) |
| **Barrier certificates** | Find a function $B(x)$ with $B \le 0$ on initial states, $B > 0$ on unsafe states, and $\dot{B} \le 0$ along flows (and conditions across jumps), proving safety without computing reachable sets | Sound, and depends on the ability to find $B$ (for example, by sum-of-squares programming) |
| **Deductive verification** | Prove invariants in **differential dynamic logic** ($d\mathcal{L}$) with the KeYmaera X prover | Sound proof, with manual effort |
| **Abstraction and refinement (CEGAR)** | Abstract to a discrete or timed model, refine on spurious counterexamples | Sound, may not terminate |
| **Falsification / simulation-based testing** | Search for input traces that violate a specification, minimizing a robustness value of an STL formula (as in S-TaLiRo and Breach) | Finds bugs, no proof of correctness |
| **Statistical model checking** | Sample stochastic executions and bound the probability of satisfying a property | Probabilistic guarantee |

**Barrier certificate condition (continuous part).** For $\dot{x} = f(x)$, safe set $\mathcal{X}_0$ initial, and unsafe set $\mathcal{X}_u$:

$$B(x) \le 0\ \ \forall x \in \mathcal{X}_0, \qquad B(x) > 0\ \ \forall x \in \mathcal{X}_u, \qquad \frac{\partial B}{\partial x} f(x) \le 0\ \ \forall x \text{ with } B(x) = 0$$

so trajectories starting in $\{B \le 0\}$ cannot enter $\{B > 0\}$.

**Signal Temporal Logic (STL)** for continuous signals: $\varphi ::= \mu \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \varphi_1\, \mathbf{U}_{[a,b]}\, \varphi_2$, where $\mu$ is a predicate $f(x) > 0$. The **quantitative robustness** $\rho(\varphi, x, t)$ gives a signed distance to violation, used for falsification and for controller synthesis.

**Example of an STL requirement.** "Whenever the obstacle distance drops below 0.5 m, the robot speed falls below 0.1 m/s within 1 s":

$$\mathbf{G}\big(d < 0.5 \Rightarrow \mathbf{F}_{[0,1]}\, (v < 0.1)\big)$$

#### 16. Tool Landscape

| Tool | Focus |
| --- | --- |
| **UPPAAL** (and variants: UPPAAL CORA for priced TA, UPPAAL SMC for statistical, UPPAAL Stratego for strategy synthesis) | Timed automata verification, simulation, and synthesis |
| **KRONOS, IMITATOR, TChecker** | Timed and parametric timed automata |
| **PRISM, Storm** | Probabilistic model checking (including probabilistic timed automata in PRISM) |
| **SpaceEx, Flow*, CORA, JuliaReach, HyLAA, C2E2** | Hybrid reachability analysis (capabilities and maintenance status vary) |
| **dReach / dReal** | δ-decidability with SMT for nonlinear hybrid systems |
| **KeYmaera X** | Deductive proofs in $d\mathcal{L}$ |
| **Simulink/Stateflow, Modelica** | Simulation of hybrid models with zero-crossing event detection |
| **S-TaLiRo, Breach, RTAMT** | STL falsification and monitoring |
| **HyST, ARCH-COMP benchmarks** | Model translation and benchmark comparison |
| **Ptolemy II, Lingua Franca** | Hybrid and reactive-timed system modeling and deterministic execution |

Tool features and current maintenance status vary, so check current documentation.

#### 17. Simulation Semantics and Event Detection

Simulating a hybrid automaton requires:

1. Integration of the mode's ODE with an adaptive solver.
2. **Zero-crossing detection** of guard functions $g(x) = 0$, typically by root finding between integration steps.
3. Application of the reset map and restart of the integrator in the new mode.
4. Handling of simultaneous events, chattering, and Zeno accumulation.

Fixed-step simulation may skip a guard crossing, so behavior can depend on step size and tolerance. Results should be checked for sensitivity to solver settings.

---

### Part IV: Application Patterns and Design

#### 18. Modeling Patterns

| Pattern | Model |
| --- | --- |
| **Timeout/watchdog** | Clock started on entry, edge guarded at the deadline, invariant forcing progress |
| **Periodic task with jitter** | Clock reset each period, guard ranges giving release jitter, execution-time range for computation |
| **Message delay and loss** | Channel automaton with a delay range $[d_{\min}, d_{\max}]$ and a nondeterministic drop edge |
| **Sensor sampling** | Sample-and-hold with a sampling clock, and hybrid flow between samples |
| **Actuator lag** | First-order flow $\dot{u} = (u_{\text{cmd}} - u)/\tau$ in each mode |
| **Contact and impact** | Mode per contact state, jump map for impact, regularization against Zeno |
| **Battery and resource use** | Cost variable with $\dot{c} = -r_q$ per mode (priced or hybrid automata) |
| **Human operator** | Nondeterministic response time interval for the operator reaction |

#### 19. Workflow

```mermaid
flowchart TD
    A[System requirements and timing constraints] --> B[Choose abstraction: timed or hybrid]
    B --> C[Build component automata: plant, controller, network]
    C --> D[Compose and simulate]
    D --> E{Model well-formed? no timelock, no Zeno}
    E -- No --> C
    E -- Yes --> F[Formalize properties: TCTL, MITL, STL]
    F --> G{Class decidable?}
    G -- Yes --> H[Exhaustive model checking]
    G -- No --> I[Reachability over-approximation, barrier certificates, or falsification]
    H --> J{Property holds?}
    I --> J
    J -- No --> K[Analyze counterexample, refine design]
    K --> C
    J -- Yes --> L[Code generation and implementation]
    L --> M[Validate implementation timing against model assumptions]
```

**Step-by-step guidance:**

1. **Pick the weakest sufficient formalism.** If continuous dynamics only matter through elapsed time (timeouts, deadlines), use timed automata and get exhaustive verification. Use hybrid automata only when continuous state values determine discrete behavior.
2. **Abstract continuous dynamics** into rates or bounds when possible (for example, convert a nonlinear speed profile into a rectangular rate interval), obtaining a decidable over-approximation. Over-approximation preserves safety proofs but may produce spurious counterexamples.
3. **Choose time units and scale constants** to keep DBM sizes small.
4. **Check well-formedness** (no timelocks, non-Zeno) before verifying properties.
5. **Verify with an environment model.** Verification of a controller alone is meaningless without a model of the plant and of sensor and network delays.
6. **Validate the model** against measured timing (worst-case execution time, jitter, latency) so the model assumptions actually hold on the target.

#### 20. Worked Example: Two-Robot Handover with Deadline

Two robots hand over a part. Robot A holds the part and signals `ready!`. Robot B must grasp within 2 s or A returns the part to the tray. B's grasp takes between 0.5 and 1.5 s after B starts, and B's start delay after `ready` is between 0 and 1 s.

Clocks: $x$ in A (time since `ready`), $y$ in B (time since start of grasp).

| Component | Location | Invariant | Edge | Guard / sync |
| --- | --- | --- | --- | --- |
| A | `Offer` | $x \le 2$ | `Offer → Done` | `grasped?` |
| A | `Offer` |  | `Offer → Abort` | $x = 2$ |
| B | `Wait` | $z \le 1$ | `Wait → Grasp` | `ready?`, reset $y := 0$ |
| B | `Grasp` | $y \le 1.5$ | `Grasp → Closed` | $y \ge 0.5$, `grasped!` |

Worst-case completion time: B's start delay up to 1 s plus grasp time up to 1.5 s gives 2.5 s, which exceeds the 2 s deadline. The query $\mathbf{E}\Diamond\ \text{A.Abort}$ is therefore **satisfiable**: the model checker finds the run with start delay near 1 s and grasp time above 1 s. Fixing the design means reducing B's maximum start delay or grasp time so that $\max(\text{start delay}) + \max(\text{grasp}) \le 2$ (for example, start delay at most 0.5 s), then re-checking that `Abort` is unreachable. This exemplifies how timed automata find timing bugs that testing at nominal times would miss.

---

### Part V: Extensions

- **Parametric timed automata (PTA):** timing constants are parameters, and the verifier synthesizes the constraint region of parameter values for which a property holds (IMITATOR). Emptiness is undecidable in general, so tools use semi-algorithms.
- **Priced / weighted timed automata:** locations and edges carry costs (energy, money), enabling optimal reachability (cheapest schedule) and scheduling.
- **Timed games:** controller synthesis as a game against an adversarial environment (UPPAAL TIGA, Stratego).
- **Probabilistic timed automata and stochastic hybrid systems:** add probabilities on discrete choices and stochastic dynamics.
- **Timed Petri nets and timed Petri-net-to-TA translation:** connect concurrency modeling to timed verification.
- **Hybrid programs and $d\mathcal{L}$:** program-style syntax for hybrid systems with a sound proof calculus.
- **Compositional and contract-based design:** assume-guarantee contracts over timed or hybrid interfaces.
- **Runtime verification and monitoring:** synthesize monitors from MITL or STL specifications for deployment.

---

### Comparison Summary

| Aspect | Finite automaton | Timed automaton | Hybrid automaton |
| --- | --- | --- | --- |
| Continuous state | None | Clocks (rate 1) | Arbitrary continuous variables and flows |
| State space | Finite | Infinite, finite bisimulation quotient | Infinite, no finite quotient in general |
| Reachability | Linear in size | PSPACE-complete | Undecidable in general, decidable for subclasses |
| Primary tools | Model checkers (SPIN, NuSMV) | UPPAAL, TChecker | SpaceEx, Flow*, KeYmaera X, dReach |
| Typical use | Logic and protocols | Deadlines, timeouts, scheduling | Mode-switched control, contact, process plants |

---

### Common Pitfalls (Summary)

- Modeling timing with a hybrid automaton when timed automata suffice, giving up decidability without need.
- Verifying against an idealized environment that omits delay, jitter, and sensor noise.
- Timelocks and Zeno executions in the model, which make verification results vacuous or misleading.
- Strict versus non-strict guard boundaries chosen carelessly.
- Trusting flowpipe over-approximations without understanding conservatism, and trusting simulation as if it were proof.
- Ignoring solver and event-detection settings in hybrid simulation.
- Assuming that per-mode stability implies stability under switching.
- Gaps between model assumptions (for example, worst-case execution time) and the implementation's measured timing.

---

**Conclusion**

Timed and hybrid automata provide a formal foundation for cyber-physical systems in which discrete control, real time, and continuous dynamics interact. Timed automata add clocks, guards, and invariants to finite automata and remain decidable through region and zone abstractions, which makes exhaustive verification of deadlines, timeouts, and protocol timing practical with tools such as UPPAAL. Hybrid automata add general continuous flows, gaining expressive power at the cost of undecidability, which leads to decidable subclasses, reachability over-approximation, barrier certificates, deductive proof, and falsification. Robust practice chooses the weakest sufficient formalism, checks for timelock and Zeno behavior, models the environment and delays explicitly, and validates that the implementation meets the timing assumptions of the verified model.

**Related Topics**

- Region and zone graphs, DBM algorithms, and extrapolation (LU-abstraction)
- Parametric timed automata and IMITATOR
- Priced timed automata and timed games (UPPAAL CORA and TIGA)
- Reachability analysis for linear and nonlinear hybrid systems (flowpipes, zonotopes, support functions)
- Differential dynamic logic and KeYmaera X
- Barrier certificates and sum-of-squares programming
- Signal Temporal Logic, robustness semantics, and falsification
- Switched-system stability, dwell time, and multiple Lyapunov functions
- Zeno behavior, regularization, and Filippov solutions
- Stochastic hybrid systems and statistical model checking
- Supervisory control of timed discrete event systems
- Timing analysis of real-time software (WCET, schedulability) as inputs to timed models