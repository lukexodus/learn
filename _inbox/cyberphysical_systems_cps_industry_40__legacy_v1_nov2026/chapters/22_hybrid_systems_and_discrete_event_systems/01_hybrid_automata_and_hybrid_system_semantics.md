## Hybrid Automata and Hybrid System Semantics


### Overview

A **hybrid system** couples **continuous dynamics** (differential or difference equations describing physical quantities such as temperature, position, or fluid level) with **discrete dynamics** (mode switches, logic, events, and state-machine transitions). Cyber-Physical Systems (CPS) in Industry 4.0 are hybrid by nature: a PLC executing sequential logic drives a physical plant; a robot switches between free motion and contact; a batch reactor moves through recipe phases while its temperature evolves continuously.

A **hybrid automaton** is the standard mathematical model for such systems. It is a finite-state machine whose states (called **locations** or **modes**) each carry a continuous dynamical law, together with **invariants** that constrain how long the system may stay in a location, **guards** that enable discrete transitions, and **reset maps** that update the continuous state when a transition is taken. The **semantics** of a hybrid system define precisely what constitutes a valid behavior (an *execution*), how time and events interleave, and what happens in degenerate situations (blocking, nondeterminism, Zeno behavior, sliding).

**Key Points**

- A hybrid automaton is a tuple of locations, continuous state space, flows, invariants, edges, guards, and resets; its behaviors are **executions** over **hybrid time**, alternating continuous flow and discrete jumps.
- Models can be **non-deterministic** (several enabled transitions, set-valued resets), **blocking** (no continuation exists), or **Zeno** (infinitely many jumps in finite time); each must be analyzed or designed away.
- The distinction between **may** transitions (enabled by guards) and **must** transitions (forced by invariants) is central to semantics and a frequent source of tool-to-tool differences.
- Subclasses (timed automata, rectangular automata, linear hybrid automata) trade expressiveness against **decidability** of reachability.
- Alternative formalisms (hybrid inclusions, switched and piecewise-affine systems, mixed logical dynamical systems, hybrid programs) emphasize robustness, control synthesis, or deductive verification.
- Practical simulation requires **event detection** (zero-crossing location), consistent re-initialization, and careful handling of Zeno and sliding behavior.

---

### Motivating Examples

| Example | Continuous part | Discrete part | Semantic phenomenon illustrated |
| --- | --- | --- | --- |
| Thermostat | Room temperature $T$ | Heater Off/On | Invariants force switching; hysteresis band |
| Bouncing ball | Height $h$, velocity $v$ | Impact event | State reset; **Zeno** behavior |
| Relay feedback $\dot{x}=-\mathrm{sgn}(x)$ | Scalar state | Sign mode | Sliding along a switching surface |
| Batch process | Tank level, temperature | Recipe phases (fill, heat, hold, drain) | Guard-driven phase changes, interlocks |
| Gear shifting | Vehicle speed, engine speed | Gear 1..n | Mode-dependent dynamics, guard hysteresis |
| Machine with PackML states | Axis position, product flow | Idle, Execute, Held, Aborted... | Sequential logic coupled to motion |
| Robot grasp | Joint positions and forces | Free motion / contact / slip | Impacts, complementarity |

---

### Formal Definition of a Hybrid Automaton

A (deterministic or non-deterministic) hybrid automaton, following the widely used formulation (Henzinger; Lygeros, Johansson, Sastry and co-authors), is a tuple

$$H = (Q,\ X,\ \mathrm{Init},\ f,\ \mathrm{Dom},\ E,\ G,\ R)$$

| Component | Meaning |
| --- | --- |
| $Q$ | Finite set of discrete states (**locations** or **modes**) |
| $X \subseteq \mathbb{R}^n$ | Continuous state space |
| $\mathrm{Init} \subseteq Q \times X$ | Set of initial states |
| $f : Q \times X \to \mathbb{R}^n$ | Vector field; in location $q$ the flow is $\dot{x} = f(q,x)$ (assumed Lipschitz in $x$) |
| $\mathrm{Dom} : Q \to 2^X$ | **Domain** (also called **invariant**): the continuous state must remain in $\mathrm{Dom}(q)$ while in $q$ |
| $E \subseteq Q \times Q$ | Set of edges (discrete transitions) |
| $G : E \to 2^X$ | **Guard**: the set of continuous states from which edge $e$ may be taken |
| $R : E \times X \to 2^X$ | **Reset map**: the set of possible post-transition continuous states (empty means the transition is disabled at that point) |

Frequent extensions:

- **Event labels** $\Sigma$ attached to edges, used for synchronization in parallel composition.
- **Inputs, outputs, and disturbances:** $\dot{x} = f(q, x, u, d)$, $y = h(q,x)$, giving an *open* system suitable for control design and compositional reasoning (hybrid I/O automata).
- **Differential inclusions** $\dot{x} \in F(q,x)$ in place of a single vector field, to model uncertainty and non-determinism.
- **Urgency/priority annotations** on edges, which settle which enabled transitions must be taken.

#### Worked Example: Thermostat

A heater is switched to keep a room temperature $T$ (in °C) within $[19, 21]$.

- Locations: $Q = \{\text{Off}, \text{On}\}$; state $X=\mathbb{R}$ holds $T$.
- Flows: $f(\text{Off},T) = -a\,(T - T_{out})$ and $f(\text{On},T) = -a\,(T - T_h)$, with $T_{out}=5$, $T_h=40$ (the asymptotic temperature when heating), $a = 0.02\ \mathrm{min^{-1}}$.
- Domains: $\mathrm{Dom}(\text{Off}) = \{T \ge 19\}$, $\mathrm{Dom}(\text{On}) = \{T \le 21\}$.
- Edges and guards: $G(\text{Off},\text{On}) = \{T \le 19\}$, $G(\text{On},\text{Off}) = \{T \ge 21\}$; resets are the identity.
- Initial state: $(\text{Off}, 20)$.

Because the domain boundary coincides with the guard, the transitions are **forced**: the flow cannot continue past $T=19$ in Off (or $T = 21$ in On), so the jump must occur there. The model is deterministic and non-blocking.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-label="Thermostat hybrid automaton">
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Thermostat Hybrid Automaton (svg_diagram)</text>
<rect x="70" y="100" width="240" height="130" rx="14" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="190" y="128" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Off</text>
<text x="190" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">flow: dT/dt = -a (T - T_out)</text>
<text x="190" y="184" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">domain (invariant): T &gt;= 19</text>
<rect x="470" y="100" width="240" height="130" rx="14" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="590" y="128" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">On</text>
<text x="590" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">flow: dT/dt = -a (T - T_h)</text>
<text x="590" y="184" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">domain (invariant): T &lt;= 21</text>
<line x1="310" y1="140" x2="470" y2="140" stroke="#374151" stroke-width="2" marker-end="url(#th)" />
<text x="390" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">guard: T &lt;= 19</text>
<text x="390" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">reset: T unchanged</text>
<line x1="470" y1="200" x2="310" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#th)" />
<text x="390" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">guard: T &gt;= 21</text>
<text x="390" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">reset: T unchanged</text>
<line x1="14" y1="165" x2="70" y2="165" stroke="#374151" stroke-width="2" marker-end="url(#th)" />
<text x="14" y="152" font-family="sans-serif" font-size="11" fill="#111827">Init: T = 20</text>
<text x="390" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Parameters (illustrative): T_out = 5, T_h = 40, a = 0.02 per minute</text>
</svg>

**Analytical behavior of the thermostat.** Within a mode the flow is a first-order exponential relaxation toward the mode's asymptote. Time to cool from 21 to 19 in Off and to heat from 19 to 21 in On:

$$t_{off} = \frac{1}{a}\ln\frac{21 - T_{out}}{19 - T_{out}}, \qquad t_{on} = \frac{1}{a}\ln\frac{T_h - 19}{T_h - 21}$$

With the parameters above, $t_{off} = 50\ln(16/14) \approx 6.68$ min and $t_{on} = 50\ln(21/19) \approx 5.00$ min, so the heater duty cycle is about $5.00/(6.68+5.00) \approx 43\%$. Starting from $T=20$ in Off, the first switch occurs at $50\ln(15/14) \approx 3.45$ min, and the switching instants are approximately 3.45, 8.45, 15.13, 20.13, 26.81 min.

---

### Hybrid Time and Executions

Behaviors of hybrid systems unfold over **hybrid time**, a sequence of intervals separated by jumps. A **hybrid time set** is

$$\tau = \{I_i\}_{i=0}^{N}, \qquad I_i = [\tau_i,\ \tau_i'], \qquad \tau_i' = \tau_{i+1}$$

where $N$ may be finite or infinite, and the last interval may be half-open or unbounded. A point in hybrid time is a pair $(t, i)$: continuous time $t \in I_i$ and the number $i$ of jumps taken so far. Two points are ordered lexicographically by $t$ then $i$, which allows several jumps to occur at the same real time $t$ (distinct values of $i$).

An **execution** $\chi = (\tau, q, x)$ of $H$ consists of a hybrid time set and functions $q(\cdot)$ and $x(\cdot)$ such that:

1. **Initial condition:** $(q(\tau_0), x(\tau_0)) \in \mathrm{Init}$.
2. **Continuous evolution:** for every $i$ with $\tau_i < \tau_i'$, $q$ is constant on $I_i$, $x$ is continuous and satisfies $\dot{x}(t) = f(q(t), x(t))$, and $x(t) \in \mathrm{Dom}(q(t))$ for all $t \in [\tau_i, \tau_i')$.
3. **Discrete evolution:** for every $i$ (for which $\tau_{i+1}$ exists), with $e = (q(\tau_i'), q(\tau_{i+1})) \in E$: $x(\tau_i') \in G(e)$ and $x(\tau_{i+1}) \in R(e, x(\tau_i'))$.

Classification of executions:

| Type | Definition |
| --- | --- |
| Finite | The hybrid time set is a finite sequence of closed intervals |
| Infinite | The hybrid time set has infinitely many intervals, or its total duration is infinite |
| **Zeno** | Infinitely many jumps, but $\tau_\infty = \sum_i (\tau_i' - \tau_i) < \infty$ |
| Maximal | Not a strict prefix of any other execution |
| **Blocking** | A maximal execution that is finite and not extendable although time has not ended (no flow possible and no jump enabled) |
| Non-deterministic | More than one maximal execution exists from the same initial state |

---

### Semantic Design Choices

Different tools and papers resolve the following questions differently; a model should state its choices explicitly.

| Question | Typical options | Consequence |
| --- | --- | --- |
| Are transitions **forced** or **optional**? | *Must* (urgent): taken as soon as guard is true or when invariant would be violated. *May*: enabled while guard holds, chosen non-deterministically | Forced transitions give determinism; optional ones model uncertain timing (delays in actuators or networks) |
| Role of invariant | The system may stay only while invariant holds (invariant-forced exit) | If no guard is enabled at the invariant boundary, the model **blocks** |
| Guard and invariant overlap | Guard enabled strictly inside the domain (window of opportunity) versus exactly at the boundary | A window yields non-determinism in switching time |
| Several edges enabled | Priority ordering, non-deterministic choice, or modeling error | Stateflow-like tools use evaluation order; formal models usually allow any |
| Reset map | Single-valued (deterministic), set-valued (uncertain), identity | Set-valued resets model uncertain impacts or measurement jumps |
| Zero-duration loops | Allowed (instantaneous chain of jumps) or prohibited | Loops can cause livelock or Zeno behavior |
| Interpretation of non-determinism | *Demonic* (adversary chooses; safety must hold for all), *angelic* (we choose; control synthesis) | Determines verification versus synthesis goals |
| Time model | Dense real time with instantaneous jumps; or discrete-time semantics (PLC scan cycles) | Event detection granularity (scan period) affects behavior |

**Example (non-deterministic thermostat).** Replace the guard $T \ge 21$ on On→Off by $T \ge 20.5$ while keeping $\mathrm{Dom}(\text{On}) = \{T \le 21\}$. The switch may now occur at any temperature in $[20.5, 21]$, and the set of executions contains a continuum of switching times. A verification that every execution keeps $T \in [19, 21]$ remains valid (a *demonic* reading), whereas a duty-cycle estimate becomes an interval.

---

### Determinism, Non-Blocking, and Well-Posedness

#### Standard Sufficient Conditions (informal statement)

Let $f(q,\cdot)$ be Lipschitz continuous for each $q$, so that flows are unique within a mode. Define the set of states **from which the flow immediately leaves the domain** (these states *must* jump to continue).

- **Non-blocking:** from every reachable state at which the flow immediately leaves $\mathrm{Dom}(q)$, at least one guard is enabled with a non-empty reset set. In the thermostat, this holds because guards cover the domain boundary.
- **Deterministic:** additionally, (i) a guard is enabled only at states where the flow would leave the domain (no choice between flowing and jumping), (ii) at most one edge is enabled at any such state, and (iii) the reset is single-valued.

The precise theorem statements (see the hybrid-automaton literature, for example work by Lygeros and co-authors) use reachable-set and domain-exit sets; the conditions above express the idea.

#### Transversality, Grazing, and Tangential Guards

Suppose a guard surface is $\{x : g(x) = 0\}$. The vector field crosses it **transversally** if the Lie derivative $L_f g(x) = \nabla g(x)^\top f(x) \ne 0$ at the crossing. When $L_f g = 0$ at the crossing point (a **tangential** or **grazing** contact), small perturbations decide whether the guard is hit, causing discontinuous dependence of executions on initial conditions and making event detection numerically fragile.

#### Sliding Modes and Filippov Semantics

Consider the relay system $\dot{x} = -\mathrm{sgn}(x)$ modeled as a hybrid automaton with location Pos (domain $x \ge 0$, flow $\dot x = -1$) and location Neg (domain $x \le 0$, flow $\dot x = +1$). Starting at $x_0 > 0$, the state reaches $0$ at time $x_0$. At $x=0$ both vector fields point *toward* the surface, so the automaton would jump back and forth infinitely often without advancing time: a **Zeno execution** with accumulation at $x=0$.

The **Filippov solution** replaces the discontinuous right-hand side by the convex hull $\dot{x} \in \mathrm{co}\{f_{Pos}, f_{Neg}\}$ at the switching surface, giving the sliding solution $x(t) \equiv 0$ for $t \ge x_0$ (the convex combination with weights 1/2 yields zero velocity). In practice, **hysteresis** (switch to Neg when $x \le -\varepsilon$ and to Pos when $x \ge \varepsilon$), a **minimum dwell time**, or an explicit sliding location removes the Zeno behavior at the cost of chattering of amplitude on the order of $\varepsilon$.

---

### Zeno Behavior

A Zeno execution performs infinitely many discrete transitions in a finite time interval; the hybrid time set is infinite in $i$ but bounded in $t$. Zeno behavior is a semantic artifact of idealized models (rigid impacts, ideal relays) and a practical obstacle to simulation, since an event-driven solver will take smaller and smaller steps.

#### Example: Bouncing Ball

The ball has state $(h, v)$ with $\dot{h} = v$, $\dot{v} = -g$ in the single flight mode, domain $h \ge 0$, guard $h = 0 \wedge v < 0$, and reset $v^+ = -e\,v$, where $e \in [0,1)$ is the coefficient of restitution.

Dropped from rest at height $h_0$: first impact at $t_1 = v_0/g$ with $v_0 = \sqrt{2 g h_0}$. After the $k$-th impact the speed is $e^k v_0$ and the next flight lasts $2e^k v_0/g$. The impact times converge to the finite accumulation time

$$T_\infty = \frac{v_0}{g} + \sum_{k=1}^{\infty}\frac{2e^k v_0}{g} = \frac{v_0}{g}\left(1 + \frac{2e}{1-e}\right) = \frac{v_0}{g}\cdot\frac{1+e}{1-e}$$

**Example:** $h_0 = 1$ m, $g = 9.81\ \mathrm{m/s^2}$, $e = 0.8$: $v_0 \approx 4.429$ m/s, $v_0/g \approx 0.4515$ s, $(1+e)/(1-e) = 9$, so $T_\infty \approx 4.064$ s. Infinitely many bounces occur before this time, and the state converges to the **Zeno equilibrium** $(h,v) = (0,0)$.

#### Remedies

- **Regularize the model:** add a *Rest* (contact) location entered when the post-impact speed falls below a threshold $\varepsilon$ (reset $v := 0$), and leave it only upon an external input or force.
- **Add physical dwell time** (finite switching delay, hysteresis, minimum on/off time), which is also a good engineering practice for actuators and relays.
- **Detect Zeno** in analysis by monitoring the jump count within a time window, and terminate or switch to a sliding/rest mode.
- **Extend the time domain** past $\tau_\infty$ (semantics that continue executions beyond Zeno accumulation points), as studied for Zeno hybrid systems; support in tools is limited. [Inference: availability depends on the specific tool and semantics chosen.]

```mermaid
stateDiagram-v2
    [*] --> Flight
    Flight --> Flight: impact when h=0 and v below 0, reset v to -e*v
    Flight --> Rest: h=0 and speed below epsilon, reset v to 0
    Rest --> Flight: external launch input
```

---

### The Hybrid Inclusion Framework

A complementary formalism (Goebel, Sanfelice, Teel) models a hybrid system as

$$\mathcal{H}:\quad \begin{cases} \dot{x} \in F(x), & x \in C \quad \text{(flow set)}\\ x^{+} \in G(x), & x \in D \quad \text{(jump set)} \end{cases}$$

Solutions are defined on **hybrid time domains** of the form $\bigcup_{j}\left([t_j, t_{j+1}]\times\{j\}\right) \subset \mathbb{R}_{\ge 0}\times\mathbb{N}$, with $x(t,j)$ continuous in $t$ and updated at jumps. Instead of locations, the discrete state is part of $x$ (a logic variable $q\in\{0,1\}$ can be appended).

**Bouncing ball in this framework.** With $x=(h,v)$:

- $C = \{h \ge 0\}$, $F(x) = (v,\ -g)$.
- $D = \{h = 0,\ v \le 0\}$, $G(x) = (0,\ -e\,v)$.

**Hybrid basic conditions** (sufficient for well-posedness): $C$ and $D$ are closed; $F$ and $G$ are outer semicontinuous and locally bounded (with $F$ convex-valued). Under these conditions, the solution set is sequentially compact and stability properties are **robust** to small perturbations (a property classical hybrid automata with open or non-closed guards do not guarantee). The framework is therefore popular for control design with Lyapunov-based synthesis, where jump and flow sets are chosen to be closed deliberately (for example, using $D = \{h = 0, v\le 0\}$ with the closed condition rather than the open $v<0$).

---

### Related Formalisms and Subclasses

| Formalism | Discrete part | Continuous part | Strength |
| --- | --- | --- | --- |
| Hybrid automata (Alur, Henzinger) | Locations, edges | Flows, invariants | General modeling; verification by reachability |
| Hybrid inclusions (Goebel et al.) | Jump map | Flow inclusion | Robust stability and control synthesis |
| Switched systems $\dot{x} = f_{\sigma}(x)$ | Switching signal $\sigma$ | Family of vector fields | Stability under arbitrary or constrained switching |
| Piecewise affine (PWA) systems | Polyhedral regions | Affine dynamics per region | Identification, explicit MPC |
| Mixed Logical Dynamical (MLD) | Binary variables and logic | Linear dynamics with mixed-integer constraints | Optimization-based control (MPC as MIQP) |
| Complementarity systems | Complementarity conditions | Differential algebraic equations | Contact, friction, ideal diodes |
| Timed automata | Locations | Clocks ($\dot{x}=1$) | Decidable verification of real-time behavior |
| Differential dynamic logic (dL) hybrid programs | Programs with choice, loops, assignments | Differential equations with domain constraints | Deductive (proof-based) verification |
| Stateflow / Modelica / Ptolemy models | Charts, `when` clauses, directors | Continuous solvers | Executable engineering models |
| Hybrid Petri nets | Places and transitions | Continuous places | Manufacturing and process flow |

**Mixed Logical Dynamical form.** For control design with discrete decisions:

$$x_{k+1} = A x_k + B_1 u_k + B_2 \delta_k + B_3 z_k, \qquad E_2\delta_k + E_3 z_k \le E_1 u_k + E_4 x_k + E_5$$

with binary $\delta_k$ (logical conditions such as "the guard is active") and auxiliary continuous $z_k$ (products of logic and continuous variables). The inequality set is a standard transformation of if-then conditions into linear constraints (big-M style). Model predictive control (which repeatedly solves a finite-horizon optimization) of an MLD model becomes a mixed-integer quadratic or linear program.

#### Taxonomy and Decidability of Reachability

```mermaid
flowchart TD
    H["General hybrid automata: reachability undecidable"]
    L["Linear hybrid automata: polyhedral flows, undecidable, semi-algorithms exist"]
    R["Rectangular automata: flows within intervals, undecidable in general"]
    S["Stopwatch automata: clocks that can pause, undecidable"]
    IR["Initialized rectangular automata: decidable"]
    T["Timed automata: clocks with rate 1, PSPACE-complete reachability"]
    F["Finite automata via region abstraction"]
    H --> L
    L --> R
    R --> S
    R --> IR
    S --> T
    IR --> T
    T --> F
```

Key results (from the foundational literature on decidability of hybrid automata):

- **Timed automata:** reachability is decidable (PSPACE-complete) via a finite *region* abstraction of clock valuations.
- **Initialized rectangular automata** (where a variable is reset whenever its rate interval changes) are decidable by translation to timed automata.
- **Stopwatch automata and general rectangular or linear hybrid automata:** reachability is undecidable. Piecewise-constant derivative systems are decidable in the plane and undecidable in three dimensions.
- Consequently, tools for linear and nonlinear hybrid automata compute **over-approximations** of the reachable set (flowpipes) and give conclusive answers only when the approximation avoids the unsafe set, or use semi-algorithms that may not terminate.

---

### Composition and Interconnection

Practical systems are built from many interacting automata (controller, plant modes, network, supervisor).

- **Synchronous composition over events:** automata synchronize on shared event labels; an event labeled in both automata can only occur when both enable it (rendezvous). Local events interleave.
- **Shared-variable composition:** automata read and write common variables; the semantics must define atomicity and ordering of updates.
- **Hybrid I/O automata:** explicitly separate inputs, outputs, and internal variables, enabling compositional proofs (an *input-enabled* automaton cannot block on inputs) and refinement relations.
- **Communicating through a network:** the channel itself is modeled as an automaton with delay and loss, so the composed system captures timing semantics.
- **Semantic pitfalls:** *causality loops* (instantaneous cycles of events between components), *delayed vs. immediate reaction* (zero-delay feedback), and *non-compositional non-determinism* (parallel composition of deterministic automata can be non-deterministic).

---

### Simulation and Numerical Semantics

Simulating a hybrid automaton requires an **event-driven** integration scheme, not simply a standard ODE solver.

```text
EVENT-DRIVEN SIMULATION
1. Initialize (t, q, x) from Init.
2. Repeat until t >= t_end:
   a. Integrate x' = f(q, x) with adaptive steps while evaluating
      zero-crossing functions g_e(x) for each edge e and for the invariant.
   b. If a sign change is detected within a step [t_n, t_n+1]:
        locate the event time t* by root finding on the dense output
        (bisection, secant, or Brent), truncate the step at t*.
   c. Event handling at t*:
        select the edge (priority or non-deterministic choice)
        apply the reset  x <- R(e, x(t*)),  change location q <- target(e)
        re-evaluate guards at the new state (event iteration),
        bounded by a maximum number of iterations to catch instantaneous loops.
   d. Restart the integrator (discard history, reset step size and Jacobian).
3. Stop on t_end, on Zeno detection (jump-rate threshold), or on deadlock.
```

Numerical issues to be aware of:

- **Event localization tolerance:** the post-reset state may lie slightly inside or outside the invariant (for example $h = -10^{-12}$), which can re-trigger the guard; resets typically project the state onto the guard set.
- **Direction filtering:** specifying crossing direction (falling versus rising) avoids retriggering at the starting point.
- **Fixed-step methods** detect events only at step boundaries, introducing a switching-time error of up to one step and potentially overshooting the invariant.
- **Co-simulation:** with independently stepped components (for example under the Functional Mock-up Interface, FMI), events that occur within a communication step may be detected late or missed unless the master supports step rejection and event handling; FMI 3.0 adds clocks and event handling for co-simulation. [Inference: capabilities depend on the exact FMI version and the tools used on both sides.]
- **Tool-specific semantics:** Modelica `when` clauses, Stateflow transition ordering, and Ptolemy II director rules all define slightly different treatments of simultaneous events and re-initialization; always verify against the tool documentation.

#### Example 1: Generic Event-Driven Hybrid Simulator (Python)

The code below implements a small hybrid-automaton simulator using SciPy's event detection, and applies it to the thermostat and the bouncing ball. It is a pedagogical illustration; production tools handle more cases (nondeterminism, priorities, invariant checks, Zeno detection).

```python
import numpy as np
from dataclasses import dataclass, field
from typing import Callable, Dict, List
from scipy.integrate import solve_ivp


@dataclass
class Edge:
    target: str
    guard: Callable[[np.ndarray], float]      # event fires when guard(x) crosses zero
    direction: int                            # -1 falling, +1 rising, 0 either
    reset: Callable[[np.ndarray], np.ndarray]


@dataclass
class Mode:
    flow: Callable[[float, np.ndarray], np.ndarray]
    edges: List[Edge] = field(default_factory=list)


def simulate(modes: Dict[str, Mode], q0: str, x0, t_end: float, max_jumps: int = 1000):
    t, q, x = 0.0, q0, np.asarray(x0, dtype=float)
    segments, jump_log = [], []
    while t < t_end and len(jump_log) < max_jumps:
        mode = modes[q]
        events = []
        for e in mode.edges:
            def ev(tt, xx, e=e):
                return e.guard(xx)
            ev.terminal = True
            ev.direction = e.direction
            events.append(ev)
        sol = solve_ivp(mode.flow, (t, t_end), x, events=events,
                        rtol=1e-9, atol=1e-12, dense_output=True)
        segments.append((q, sol.t.copy(), sol.y.copy()))
        if sol.status == 1:                               # a terminal event occurred
            idx = next(i for i, te in enumerate(sol.t_events) if len(te) > 0)
            t = float(sol.t_events[idx][0])
            edge = mode.edges[idx]
            x = edge.reset(sol.y_events[idx][0])
            jump_log.append((t, q, edge.target))
            q = edge.target
        else:
            t = t_end
    return segments, jump_log


# ---- Thermostat -----------------------------------------------------------
a, T_out, T_h = 0.02, 5.0, 40.0
thermostat = {
    "Off": Mode(lambda t, T: -a * (T - T_out),
                [Edge("On", lambda T: T[0] - 19.0, -1, lambda T: T)]),
    "On":  Mode(lambda t, T: -a * (T - T_h),
                [Edge("Off", lambda T: T[0] - 21.0, +1, lambda T: T)]),
}
_, jumps = simulate(thermostat, "Off", [20.0], t_end=30.0)
print("thermostat switches (min):", [round(j[0], 2) for j in jumps])

# ---- Bouncing ball --------------------------------------------------------
g, e_rest = 9.81, 0.8
ball = {
    "Flight": Mode(lambda t, s: np.array([s[1], -g]),
                   [Edge("Flight", lambda s: s[0], -1,
                         lambda s: np.array([0.0, -e_rest * s[1]]))]),
}
_, impacts = simulate(ball, "Flight", [1.0, 0.0], t_end=10.0, max_jumps=60)
print("impacts:", len(impacts), " last impact time:", round(impacts[-1][0], 4))
v0 = np.sqrt(2 * g * 1.0)
print("Zeno time (analytical):", round(v0 / g * (1 + e_rest) / (1 - e_rest), 4))
```

**Output (expected behavior):** The thermostat switches at approximately 3.45, 8.45, 15.13, 20.13, and 26.81 minutes, matching the analytical switching times. The ball simulation reaches the 60-impact cap with the last impact time extremely close to the analytical Zeno time of about 4.064 s, illustrating infinitely many impacts accumulating at a finite time. Exact values near the accumulation point depend on the solver tolerances and floating-point behavior, so a practical simulator would add a Rest mode as shown in the state diagram.

#### Example 2: Modelica Bouncing Ball

```modelica
model BouncingBall
  parameter Real e = 0.8  "Coefficient of restitution";
  parameter Real g = 9.81 "Gravity";
  Real h(start = 1, fixed = true) "Height";
  Real v(start = 0, fixed = true) "Velocity";
equation
  der(h) = v;
  der(v) = -g;
  when h < 0 then
    reinit(v, -e * pre(v));
  end when;
end BouncingBall;
```

The `when` clause defines an event triggered at the zero crossing of `h`, with `pre(v)` denoting the value just before the event and `reinit` implementing the reset. Treatment of the Zeno accumulation (for example numerical stalling or an automatic switch to a resting state) differs between Modelica tools, so contact models usually include an explicit resting condition.

---

### Analysis of Hybrid Automata

#### Reachability and Safety

The **reachable set** $\mathrm{Reach}_H$ collects all states visited by some execution. A safety property "the system never enters the unsafe set $\mathcal{U}$" holds if $\mathrm{Reach}_H \cap \mathcal{U} = \emptyset$. Methods:

- **Flowpipe computation:** over-approximate the reachable set over time using convex set representations (polyhedra, zonotopes, support functions, Taylor models), then intersect with guards to compute successor sets after jumps.
- **Abstraction:** map the hybrid system to a finite-state transition system (simulation or bisimulation relations), and verify with model checking; refine when the abstraction is too coarse.
- **Bounded model checking** and SMT-based techniques for nonlinear systems with delta-decidability guarantees.
- **Deductive verification** with differential dynamic logic: properties such as $\phi \to [\alpha]\psi$ ("every run of hybrid program $\alpha$ from a state satisfying $\phi$ ends in a state satisfying $\psi$") are proven by invariants, including **differential invariants** that hold along continuous flows without solving the ODE.

#### Barrier Certificates (Sufficient Conditions for Safety)

Without computing reachable sets, a safe-by-construction argument uses functions $B_q(x)$ per location satisfying (a sufficient form):

- $B_q(x) \le 0$ for all $(q,x) \in \mathrm{Init}$,
- $B_q(x) > 0$ for all $x \in \mathcal{U}_q$ (unsafe states),
- $L_{f_q} B_q(x) \le 0$ for $x \in \mathrm{Dom}(q)$ (the function does not increase along flows),
- for every edge $e=(q,q')$: if $B_q(x) \le 0$ and $x\in G(e)$ then $B_{q'}(x') \le 0$ for all $x' \in R(e,x)$.

Then no execution reaches the unsafe set. Relaxed versions (requiring the derivative condition only on the zero level set) and computational search by sum-of-squares programming are common. [Inference: the exact strictness conditions vary between formulations.]

#### Stability

- **Common Lyapunov function:** a positive definite $V$ with $L_{f_q}V(x) \le -\alpha(\|x\|)$ in all flow modes and $V(x') \le V(x)$ across all resets guarantees asymptotic stability under arbitrary switching (subject to the usual technicalities for Zeno and unbounded hybrid time).
- **Multiple Lyapunov functions:** each mode has its own $V_q$ decreasing along its flow, and the values of $V_q$ at successive entries to the same mode $q$ form a decreasing sequence.
- **Average dwell time for switched systems:** if each mode satisfies $\dot{V}_q \le -2\lambda_0 V_q$ and $V_p(x) \le \mu V_q(x)$ for all modes $p,q$ and all $x$, then stability holds for switching signals with average dwell time

$$\tau_a > \frac{\ln\mu}{2\lambda_0}$$

since $V$ decays at rate $2\lambda_0$ between switches and increases by at most the factor $\mu$ at each switch. **Interpretation:** switching sufficiently slowly always recovers stability when every individual mode is stable.

- **Zeno stability:** Zeno executions converging to an equilibrium may be stable in the ordinary sense even though hybrid time never reaches infinity, so stability definitions should state whether they are over hybrid time or real time.

---

### Application Patterns in CPS and Industry 4.0

- **PLC logic and plant:** an IEC 61131-3 program executes in a scan cycle (read inputs, run logic, write outputs), so guards are only evaluated at scan boundaries. A guard crossed between scans is detected up to one scan period late, so the switching error and overshoot can reach roughly $\|\dot{x}\|_{\max} T_{scan}$ plus I/O delays; this latency should be built into the hybrid model (as a bounded delay or discrete-time semantics).
- **Sequential Function Charts (SFC) and state machines:** steps correspond to locations, transitions to guarded edges, and actions to flows or output assignments. SFC transitions are *urgent*: they fire as soon as the step is active and the condition is true.
- **Machine and process state models:** PackML states (Idle, Execute, Held, Aborted, and so on) and the batch procedural model of ISA-88 act as the discrete layer above continuous process control; interlocks are guards, and abnormal-condition transitions (Hold, Abort) are high-priority, always-enabled edges.
- **Supervisory control and mode logic:** gain-scheduled, mode-switching, and fault-tolerant controllers are hybrid automata whose guards are conditions on measured signals; hysteresis and minimum dwell time prevent chattering and Zeno behavior.
- **Digital twins:** twins of machines with contact, wear states, or process phases need hybrid models and event-aware co-simulation to remain faithful.
- **Robotics and AGVs:** mode switching between navigation, docking, and obstacle avoidance; contact tasks use impact and complementarity models.
- **Power electronics and drives:** switching converters are hybrid systems with PWM-driven modes; averaged models hide the switching, while hybrid models capture ripple and fault transitions.
- **Safety:** safety-critical mode transitions (to a safe state) should be modeled as *must* transitions that cannot be blocked, and verified as non-blocking and reachable from all operating modes.

---

### Modeling Methodology and Pitfalls

1. **Identify the modes** from physical regimes and operating logic, and the signals that cause transitions.
2. **Write flows** with explicit parameters and units; choose the level of fidelity per mode.
3. **Define invariants and guards** with an explicit decision about *forced versus optional* transitions.
4. **Define resets** for every transition, including which continuous states are continuous across the jump.
5. **Check well-posedness:** non-blocking, determinism (or intended non-determinism), absence of instantaneous loops, and Zeno behavior; add hysteresis and dwell time where needed.
6. **Compose** components with explicit interface semantics (events, shared variables, delays).
7. **Choose analysis:** simulation for scenarios, reachability for safety envelopes, barrier or Lyapunov functions for proofs, falsification for complex nonlinear models.
8. **Validate against measurements** and test in hardware-in-the-loop with realistic scan times and I/O delays.

**Common Pitfalls**

- Leaving a gap between an invariant boundary and the guard, causing a **blocking** model that appears to "freeze" in simulation.
- Overlapping guards without a priority rule, producing unintended non-determinism or tool-dependent behavior.
- Using open guards ($v<0$) that make the solution set not closed, so tiny perturbations change the behavior (use closed sets when robustness matters).
- Ignoring **Zeno** behavior in contact, relay, and switching models, then wondering why the solver slows to a crawl.
- Assuming the same event semantics across tools (Stateflow, Modelica, FMI co-simulation, PLC runtime).
- Detecting events only at fixed communication steps in co-simulation, which silently shifts switching times.
- Forgetting that the reset must be consistent (for example, preserving conserved quantities or energy where physically required).
- Treating a verified hybrid model as a guarantee about the implementation without accounting for sampling, quantization, and communication delay.

**Conclusion**

Hybrid automata provide a precise language for systems whose behavior combines continuous evolution and discrete decisions. Their semantics, built on hybrid time, invariants, guards, and resets, determine which behaviors are legal and expose the subtle cases that matter in practice: forced versus optional transitions, non-determinism, blocking, Zeno executions, and sliding. Understanding these semantics, together with the decidability landscape and the available analysis methods (reachability, barrier certificates, Lyapunov-based arguments, deductive proof), allows engineers to build models that are well-posed, simulate them correctly, and verify the safety and stability properties that Industry 4.0 machines and processes require.

---

### Related Topics

**Related Topics**

- Timed automata, clock regions, and UPPAAL-style verification
- Discrete event systems: supervisory control theory (Ramadge–Wonham) and controllable languages
- Petri nets and hybrid Petri nets for manufacturing systems
- Switched systems: stability under arbitrary switching, dwell-time, and common Lyapunov functions
- Piecewise affine and mixed logical dynamical models with hybrid MPC
- Hybrid inclusions: Lyapunov theory, robustness, and hybrid control design
- Reachability tools: SpaceEx, Flow*, CORA, JuliaReach
- Deductive verification with KeYmaera X and differential dynamic logic
- Barrier certificates and sum-of-squares synthesis
- Falsification and testing of cyber-physical systems with temporal logic (signal temporal logic, STL)
- Zeno behavior, sliding modes, and Filippov systems
- Contact mechanics, complementarity systems, and impact models
- Co-simulation, FMI event handling, and Stateflow/Modelica semantics
- IEC 61131-3 SFC, IEC 61499, PackML, and ISA-88 state models
- Compositional reasoning and hybrid I/O automata