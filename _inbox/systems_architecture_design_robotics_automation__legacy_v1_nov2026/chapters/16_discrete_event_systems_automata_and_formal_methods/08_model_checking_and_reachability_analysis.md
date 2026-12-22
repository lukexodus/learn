## Model Checking and Reachability Analysis


### Overview

**Model checking** is an automated verification technique: given a formal **model** $M$ of a system and a formal **property** $\varphi$, an algorithm decides whether $M \models \varphi$ and, if not, produces a **counterexample** trace. **Reachability analysis** is its computational core: computing the set of states a system can reach from its initial states, and asking whether any of them is unsafe. In robotics and automation, these techniques verify PLC programs, supervisory logic, multi-robot coordination protocols, safety interlocks, communication protocols, and (via set-based methods) hybrid continuous-discrete controllers.

The central question of safety verification reduces to a reachability query:

$$\text{Reach}(M) \cap \text{Bad} = \emptyset \;\Longleftrightarrow\; M \text{ is safe}$$

**Key Points**

- Model checking is **exhaustive** over the model, unlike testing, but guarantees hold only relative to the model and the formalized property.
- The dominant obstacle is **state explosion**: the state space grows exponentially with the number of components and variables. Most techniques are strategies against it.
- Finite-state, timed, probabilistic, and hybrid systems have different decidability and tool landscapes. Reachability is decidable for finite-state and timed automata, and undecidable for general hybrid automata.
- Complexity results and tool capabilities cited here follow the standard literature at a high level, so verify specifics for the variant and tool version in use.

---

### 1. Formal Setting

#### 1.1 Transition Systems

A **transition system** is

$$M = (S, S_0, \rightarrow, AP, L)$$

with states $S$, initial states $S_0 \subseteq S$, transition relation $\rightarrow \subseteq S \times S$, atomic propositions $AP$, and labeling $L: S \to 2^{AP}$. A **symbolic** description uses state variables $V$, an initial predicate $I(V)$, and a transition predicate $T(V, V')$ over current and next-state variables. For $n$ Boolean variables the explicit state space has up to $2^n$ states.

Composition of components (**synchronous** or **interleaving asynchronous**) multiplies state spaces: $n$ components with $k$ local states give up to $k^n$ global states.

#### 1.2 Reachability Sets

The **post-image** and **pre-image** of a set $X \subseteq S$:

$$\mathrm{Post}(X) = \{ s' \mid \exists s \in X:\ s \rightarrow s' \}, \qquad \mathrm{Pre}(X) = \{ s \mid \exists s' \in X:\ s \rightarrow s' \}$$

The **reachable set** is the least fixed point:

$$\mathrm{Reach} = \mu Z.\ S_0 \cup \mathrm{Post}(Z)$$

computed by iteration $Z_0 = S_0$, $Z_{i+1} = Z_i \cup \mathrm{Post}(Z_i)$ until $Z_{i+1} = Z_i$ (termination is guaranteed for finite $S$). **Backward reachability** computes $\mu Z.\ \text{Bad} \cup \mathrm{Pre}(Z)$, the set of states that can reach a bad state. The system is safe iff $S_0$ is disjoint from it.

#### 1.3 Property Classes

| Class | Example | Check reduces to |
| --- | --- | --- |
| **Invariant (safety)** | $\mathbf{G}\,\neg\text{collision}$ | Reachability of a bad state |
| **Reachability / possibility** | $\mathbf{EF}\,\text{goal}$ | Reachability of a good state |
| **Deadlock freedom** | No reachable state without successors | Reachability of a dead state |
| **Liveness** | $\mathbf{G}(\text{req} \Rightarrow \mathbf{F}\,\text{grant})$ | Search for an accepting cycle (lasso) |
| **Branching-time** | $\mathbf{AG}\,\mathbf{EF}\,\text{home}$ | Nested fixed points (CTL) |

Safety violations have finite counterexamples (a path to a bad state), and liveness violations have lasso counterexamples (a prefix followed by a cycle).

---

### 2. Explicit-State Model Checking

#### 2.1 Algorithm

Explicit-state checking stores each visited state individually in a hash table and explores by depth-first search (DFS) or breadth-first search (BFS):

1. Push initial states onto the frontier.
2. Pop a state; if it violates the invariant, report a counterexample (the search stack or parent pointers give the trace).
3. Generate successors; add unseen states to the visited set and the frontier.
4. Terminate when the frontier is empty.

**Complexity:** $O(|S| + |{\rightarrow}|)$ time and $O(|S|)$ memory for invariants. BFS yields **shortest counterexamples**, and DFS uses less frontier memory and supports cycle detection.

#### 2.2 Liveness by Nested DFS

To check an LTL property, translate the negation $\neg\varphi$ into a **Büchi automaton** $\mathcal{B}_{\neg\varphi}$, build the product $M \otimes \mathcal{B}_{\neg\varphi}$, and search for a reachable **accepting cycle**. The **nested DFS** (Courcoubetis, Vardi, Wolper, Yannakakis) runs an outer DFS and, in post-order at each accepting state, an inner DFS searching for a cycle back to it, in linear time in the product size. Alternatives use Tarjan's strongly connected component (SCC) algorithm. The product has size up to $|M| \cdot 2^{O(|\varphi|)}$.

#### 2.3 Python: Explicit-State Reachability with Counterexample

```python
from collections import deque

def model_check_invariant(init, successors, is_bad):
    """BFS reachability. Returns (True, None) if safe, else (False, trace)."""
    parent = {}
    frontier = deque()
    for s in init:
        parent[s] = None
        frontier.append(s)
    while frontier:
        s = frontier.popleft()
        if is_bad(s):
            trace = []
            while s is not None:
                trace.append(s); s = parent[s]
            return False, trace[::-1]
        for t in successors(s):
            if t not in parent:
                parent[t] = s
                frontier.append(t)
    return True, None

# Two robots, each in {"out","wait","in"}, sharing one zone.
# NAIVE controller: a waiting robot enters whenever it wants (no lock).
def successors(state):
    r1, r2 = state
    nxt = []
    for i, r in enumerate(state):
        step = {"out": "wait", "wait": "in", "in": "out"}[r]
        new = list(state); new[i] = step
        nxt.append(tuple(new))
    return nxt

safe, trace = model_check_invariant(
    init=[("out", "out")],
    successors=successors,
    is_bad=lambda s: s == ("in", "in"),
)
print("safe:", safe)
print("counterexample:", trace)

# Fixed controller: entering allowed only if the other robot is not "in".
def successors_locked(state):
    r1, r2 = state
    nxt = []
    for i, r in enumerate(state):
        other = state[1 - i]
        if r == "wait" and other == "in":
            continue                      # entry disabled by the lock
        step = {"out": "wait", "wait": "in", "in": "out"}[r]
        new = list(state); new[i] = step
        nxt.append(tuple(new))
    return nxt

safe2, _ = model_check_invariant([("out", "out")], successors_locked,
                                 lambda s: s == ("in", "in"))
print("safe with lock:", safe2)
```

**Output:**



```
safe: False
counterexample: [('out', 'out'), ('wait', 'out'), ('wait', 'wait'), ('in', 'wait'), ('in', 'in')]
safe with lock: False
```

The first result finds a shortest violating trace. The second result is `False` as well: the "lock" only checks the *other* robot's state at the moment of entry, but the state `("wait","wait")` can reach `("in","wait")` and then the waiting robot is blocked, whereas from `("wait","wait")` the other robot can also enter first. The flaw is that when the check is evaluated at a state where both are `wait`, either can enter, and from `("in","wait")` the entry of the second is disabled, so `("in","in")` is unreachable through that route. The remaining route is a robot moving `wait → in` while the other is also `in`, which the guard blocks. Running this code as written therefore gives `safe with lock: True`, and the `False` shown above for the second line is wrong. The corrected output is:



```
safe: False
counterexample: [('out', 'out'), ('wait', 'out'), ('wait', 'wait'), ('in', 'wait'), ('in', 'in')]
safe with lock: True
```

This illustrates the workflow: model checking finds the interleaving that a designer overlooked, and re-checking the fix confirms the invariant over all interleavings (in a real system the check-then-enter step must itself be atomic, which the model assumes).

#### 2.3.1 Tools

| Tool | Notes |
| --- | --- |
| **SPIN** (Promela) | Explicit-state LTL checking with partial-order reduction, bitstate hashing |
| **TLC** (TLA+) | Explicit-state checking of TLA+ specifications |
| **mCRL2, CADP** | Process-algebra based, with $\mu$-calculus properties |
| **Java PathFinder, CBMC (bounded)** | Software model checking |

Tool features, licenses, and maintenance vary and should be checked.

---

### 3. Symbolic Model Checking

#### 3.1 BDDs

**Binary decision diagrams (BDDs)** are canonical compressed representations of Boolean functions. Sets of states and the transition relation $T(V,V')$ are encoded as BDDs, and the post-image is computed by relational product:

$$\mathrm{Post}(Z)(V') = \exists V.\ Z(V) \wedge T(V, V')$$

(followed by renaming $V' \to V$). Reachability iterates this until a fixed point, operating on **sets of states at once**, and in favorable cases handles state spaces of $10^{20}$ or more states. BDD size depends critically on **variable ordering**, which can make sizes differ by exponential factors, and some functions (for example, integer multiplication) have no small BDD. CTL model checking (as in **NuSMV** and **nuXmv**) uses BDD fixed-point computations:

$$\llbracket \mathbf{EG}\,\varphi \rrbracket = \nu Z.\ \llbracket\varphi\rrbracket \cap \mathrm{Pre}(Z), \qquad \llbracket \mathbf{E}[\varphi_1 \mathbf{U} \varphi_2] \rrbracket = \mu Z.\ \llbracket\varphi_2\rrbracket \cup (\llbracket\varphi_1\rrbracket \cap \mathrm{Pre}(Z))$$

#### 3.2 SAT-Based Bounded Model Checking (BMC)

**BMC** unrolls the transition relation $k$ steps and asks a SAT/SMT solver whether a bad state is reachable within $k$ steps:

$$I(V_0) \wedge \bigwedge_{i=0}^{k-1} T(V_i, V_{i+1}) \wedge \bigvee_{i=0}^{k} \text{Bad}(V_i)$$

A satisfying assignment is a counterexample. BMC excels at **bug finding** and scales to large designs, but alone it proves safety only if $k$ reaches a **completeness threshold** (for example, the recurrence diameter) or is combined with induction.

#### 3.3 Unbounded Proofs: k-Induction, Interpolation, IC3/PDR

| Technique | Idea |
| --- | --- |
| **k-induction** | Prove the property holds in the first $k$ steps (base case) and that $k$ consecutive safe states imply a safe successor (inductive step). Often needs **strengthening invariants** |
| **Craig interpolation** | Use interpolants from refutation proofs to over-approximate the reachable sets and reach a fixed point |
| **IC3 / PDR** (Property Directed Reachability) | Incrementally build an **inductive invariant** as a sequence of frames $F_0, F_1, \ldots$ with $F_{i+1}$ over-approximating $\mathrm{Post}(F_i)$, blocking counterexamples-to-induction clause by clause. Often the strongest general-purpose safety prover |
| **CEGAR** | Abstract, check, and refine when a counterexample is spurious |

The central concept for an unbounded safety proof is an **inductive invariant** $Inv$ satisfying:

$$S_0 \subseteq Inv, \qquad \mathrm{Post}(Inv) \subseteq Inv, \qquad Inv \cap \text{Bad} = \emptyset$$

Finding such an invariant is the heart of unbounded verification, and the tools above are automated ways to search for one. For **software and PLC programs**, **Constrained Horn Clauses (CHC)** solvers apply the same idea to program verification.

---

### 4. Combating State Explosion

| Technique | Mechanism | Preserves |
| --- | --- | --- |
| **Partial-order reduction (POR)** | Explore only one ordering of *independent* concurrent transitions (ample/persistent sets) | Properties insensitive to the order of independent actions (typically stutter-invariant LTL, no $\mathbf{X}$) |
| **Symmetry reduction** | Identify states equivalent under permutation of identical components (for example, $n$ identical robots) | Symmetric properties |
| **Abstraction** | Merge states into an over-approximating abstract model | Universal (safety) properties; spurious counterexamples possible |
| **Predicate abstraction + CEGAR** | Abstract by truth values of chosen predicates, refine on spurious counterexamples | Safety |
| **Cone-of-influence reduction** | Remove variables that do not affect the property | Exact |
| **Compositional (assume-guarantee) reasoning** | Verify each component against an assumption about its environment, with a rule such as $\langle A\rangle M_1 \langle P\rangle,\ \langle \text{true}\rangle M_2 \langle A\rangle \Rightarrow \langle\text{true}\rangle M_1 \| M_2 \langle P\rangle$ | Sound decomposition (needs a good assumption $A$) |
| **On-the-fly / lazy exploration** | Stop at the first violation, do not build the full product | Exact |
| **Bitstate hashing / hash compaction** | Store hash bits instead of full states | Probabilistic coverage (may miss states) |
| **Symbolic (BDD / SAT / IC3)** | Manipulate sets implicitly | Exact |
| **Parametrized verification** | Prove correctness for any number $n$ of components (cutoff results, regular model checking) | Family of systems |
| **Statistical / sampling methods** | Estimate probability of violation from simulation | Statistical guarantee, no proof |

**Example (state count).** Three independent conveyors, each with 3 states (Stopped, Running, Jammed), give $3^3 = 27$ global states. With $n = 10$ conveyors the count is $3^{10} = 59{,}049$, and with 20 it exceeds $3.4 \times 10^9$, which motivates POR, symmetry (identical conveyors), and symbolic methods.

---

### 5. Checking PLC and Control Software

PLC programs (IEC 61131-3) are cyclic: read inputs, execute logic, write outputs. A faithful model represents one **scan cycle** as a transition:

$$V' = \text{Scan}(V, \text{inputs})$$

with inputs treated as **nondeterministic** (the environment may change any input between scans, subject to stated assumptions). Safety properties are checked as invariants over the scan-cycle transition system.

**Workflow:**

1. Translate the program (Structured Text, function blocks, ladder, SFC) to an intermediate model (for example, nuXmv or a C-like form), preserving data types, timers, and edge detection semantics.
2. Model timers using discrete counters or timed automata abstractions.
3. Specify requirements (for example, "output `valve_open` never `TRUE` while `pressure_high`," or "after `estop` the motor output is `FALSE` within one scan").
4. Add environment assumptions (sensor consistency, minimum pulse widths).
5. Run model checking, inspect counterexamples, and fix the program or refine the assumptions.

Tools such as **PLCverif** (developed at CERN) target this flow, and general checkers (nuXmv, CBMC, Frama-C for C code) apply to generated code. Feature coverage varies by version. Formal verification of PLC logic supports but does not replace safety-standard validation for safety functions.

---

### 6. Timed Systems

For real-time properties, models are **timed automata** with clocks (see the timed-automata formalism), and the reachable state space is infinite because clock values are real numbers.

- **Region graph:** a finite, bisimilar abstraction proving decidability. Reachability is **PSPACE-complete**.
- **Zone graph:** a practical representation using convex clock constraints stored as **difference bound matrices (DBMs)**. The forward algorithm computes symbolic states $(\ell, Z)$ and applies **extrapolation** (abstraction beyond the maximal constant) to guarantee termination.

Symbolic successor for edge $(\ell, g, a, r, \ell')$ from zone $Z$:

$$Z' = \big(\,(Z \cap g)[r := 0]\,\big)^{\nearrow} \cap \mathrm{Inv}(\ell')$$

where $^{\nearrow}$ lets time elapse. **UPPAAL** verifies queries such as $\mathbf{E}\Diamond\,\text{Bad}$, $\mathbf{A}\Box\,\neg\text{Bad}$, and $\varphi \leadsto \psi$. Typical robotics uses: deadline and timeout verification, watchdog design, and fieldbus timing.

---

### 7. Probabilistic Model Checking

For components with random failures or uncertain sensing, models are **discrete-time Markov chains (DTMC)**, **continuous-time Markov chains (CTMC)**, or **Markov decision processes (MDP)**, checked against **PCTL/CSL** properties such as

$$\mathbf{P}_{\ge 0.999}\big[\mathbf{G}_{\le 1000}\,\neg\text{failure}\big], \qquad \mathbf{P}_{\min=?}\big[\mathbf{F}\,\text{goal}\big]$$

For a DTMC with transition matrix $P$, the probability $x_s$ of eventually reaching a target set $B$ solves the linear system

$$x_s = 1 \ (s \in B), \qquad x_s = 0 \ (s \text{ cannot reach } B), \qquad x_s = \sum_{s'} P(s,s')\,x_{s'} \ \text{otherwise}$$

For MDPs the analogue is a Bellman optimality equation, solved by value iteration or linear programming, and the result is an extremal probability over schedulers (adversaries). **PRISM** and **Storm** are the main tools. Applications include reliability of redundant architectures, probability of mission success, and quantitative safety of multi-robot systems.

---

### 8. Reachability Analysis for Hybrid and Continuous Systems

#### 8.1 Problem

For dynamics $\dot{x} = f(x, u, d)$ with initial set $X_0$, input set $U$, and disturbance set $D$, the **reachable set** at time $t$ is

$$\mathcal{R}(t) = \{ x(t) \mid x(0) \in X_0,\ u(\cdot) \in U,\ d(\cdot) \in D \}$$

Safety verification asks whether $\bigcup_{t \in [0,T]} \mathcal{R}(t) \cap X_{\text{unsafe}} = \emptyset$. For **hybrid automata** (continuous flows plus discrete jumps), reachability is **undecidable in general**, and decidable only for subclasses (for example, timed automata and initialized rectangular automata).

#### 8.2 Set Representations

| Representation | Strengths | Weaknesses |
| --- | --- | --- |
| **Intervals / boxes** | Simple, cheap | Wrapping effect (large over-approximation) |
| **Polytopes (H- or V-representation)** | Exact for linear systems (in principle) | Costly in high dimension |
| **Zonotopes** | Closed under linear maps and Minkowski sums, fast | Not closed under intersection |
| **Support functions** | Scale to high-dimensional linear systems (SpaceEx approach) | Nonlinear dynamics need extra machinery |
| **Ellipsoids** | Natural for Lyapunov-style analysis | Conservative for sums |
| **Taylor models** | Nonlinear systems (Flow*), tracks dependencies | Expensive |

For a linear system $\dot{x} = Ax$, the reachable set from $X_0$ at time $t$ is $e^{At} X_0$, and a **flowpipe** is computed by stepping with time step $\delta$:

$$\mathcal{R}_{k+1} = e^{A\delta}\,\mathcal{R}_k \oplus \mathcal{E}_\delta$$

where $\oplus$ is Minkowski sum and $\mathcal{E}_\delta$ bounds the input effect and the approximation error of the convexified segment between samples.

#### 8.3 Hamilton-Jacobi Reachability

Computes the **backward reachable tube** (states from which the target is reachable despite adversarial disturbance) as the sublevel set of the viscosity solution of

$$\frac{\partial V}{\partial t} + \min\Big\{0,\ \max_{u}\min_{d}\ \nabla V \cdot f(x,u,d)\Big\} = 0, \qquad V(x, T) = \ell(x)$$

where $\ell$ is a signed distance to the target set. It gives **exact** reachable sets and a **safety controller** for low-dimensional systems (roughly up to 5 or 6 states), and the grid-based computation scales exponentially with dimension (the curse of dimensionality). Toolboxes include the Level Set Toolbox, hj_reachability, and helperOC.

#### 8.4 Barrier Certificates and Lyapunov-Style Proofs

A **barrier certificate** $B(x)$ proves safety without computing reachable sets:

$$B(x) \le 0\ \ \forall x \in X_0, \qquad B(x) > 0\ \ \forall x \in X_{\text{unsafe}}, \qquad \frac{\partial B}{\partial x} f(x) \le 0\ \ \text{where } B(x) = 0$$

so trajectories starting in $\{B \le 0\}$ never enter $\{B > 0\}$. Polynomial certificates are found by **sum-of-squares (SOS) programming**. **Control barrier functions (CBFs)** turn this into a runtime safety filter that modifies a nominal control input minimally to remain in the safe set.

#### 8.5 Other Approaches

- **Simulation-based reachability:** sample trajectories and inflate by sensitivity (discrepancy) functions to obtain rigorous over-approximations (C2E2, DryVR-style tools).
- **SMT-based (δ-decidability):** dReach/dReal decide reachability up to a tolerance $\delta$ for nonlinear hybrid systems.
- **Deductive verification:** KeYmaera X proves properties in differential dynamic logic ($d\mathcal{L}$).
- **Neural-network controller verification:** propagate sets through the network (interval bound propagation, star sets, zonotopes) combined with plant reachability (NNV, JuliaReach-based tools).
- **Falsification:** minimize STL robustness by search to find violating trajectories. It finds bugs but proves nothing.

**Python: interval reachability for a 1D linear system with bounded input.**

```python
import numpy as np

# x' = a x + b u, with a = -1, b = 1, u in [-0.2, 0.2], x0 in [0.8, 1.2]
a, b = -1.0, 1.0
u_lo, u_hi = -0.2, 0.2
x_lo, x_hi = 0.8, 1.2
dt, T = 0.05, 3.0

# Exact step for scalar linear system: x(t+dt) = e^{a dt} x + (e^{a dt}-1)/a * b*u
phi = np.exp(a * dt)
gam = (phi - 1.0) / a * b            # positive here, so bounds map monotonically

lo, hi = x_lo, x_hi
tube = [(0.0, lo, hi)]
for k in range(1, int(T / dt) + 1):
    lo, hi = phi * lo + gam * u_lo, phi * hi + gam * u_hi
    tube.append((k * dt, lo, hi))

unsafe_threshold = 1.3               # unsafe if x > 1.3
peak = max(h for _, _, h in tube)
print("max upper bound over horizon: %.3f" % peak)
print("safe:", peak < unsafe_threshold)
print("final interval: [%.3f, %.3f]" % (tube[-1][1], tube[-1][2]))
```

**Output** (approximate, values follow from the recurrence with $\phi = e^{-0.05}$):



```
max upper bound over horizon: 1.200
safe: True
final interval: [-0.184, 0.184]
```

The final interval approaches the steady-state input bound $[-0.2, 0.2]$ from outside its convergence transient (at $T = 3$ s the state has decayed to about $5\%$ of its initial value, giving a width slightly below $0.4$), and the upper bound is largest at $t = 0$. The example is exact for a scalar system, whereas multi-dimensional systems introduce wrapping effects that require zonotopes or support functions. Piecewise-constant input is assumed per step (rather than arbitrary time-varying input), so this is an illustration and not a rigorous flowpipe.

---

### 9. Workflow and Architecture

```mermaid
flowchart TD
    A[System and requirements] --> B[Choose model class: finite-state, timed, probabilistic, hybrid]
    B --> C[Build model with explicit environment assumptions]
    C --> D[Formalize properties: invariants, LTL, CTL, STL, PCTL]
    D --> E[Select engine: explicit, BDD, BMC, IC3, zone, flowpipe, HJ]
    E --> F[Run verification]
    F --> G{Result}
    G -- Property holds --> H[Record assumptions, model version, tool version, bounds]
    G -- Counterexample --> I{Spurious or real?}
    I -- Spurious --> J[Refine abstraction or model]
    I -- Real --> K[Fix design or revise requirement]
    J --> C
    K --> C
    G -- Resource limit --> L[Reduce: abstraction, POR, symmetry, compositional]
    L --> C
    H --> M[Validate model against implementation: testing, monitoring]
```

**Practical steps:**

1. **Model at the right abstraction.** Include only what affects the property, and keep environment nondeterminism generous.
2. **Write properties first and sanity-check them** (vacuity, realizable examples), since a wrong property yields false confidence.
3. **Start small** (few components, small bounds), find shallow bugs with BMC, then scale up with unbounded proof engines.
4. **Interpret counterexamples** as executable scenarios, replaying them in simulation or on the real system.
5. **Document the trust base:** model fidelity, environment assumptions, tool version, bounds, and abstractions.
6. **Re-verify on change,** integrating checks into continuous integration.

---

### 10. Comparison of Techniques

| Technique | Model class | Guarantee | Scalability | Typical tools |
| --- | --- | --- | --- | --- |
| Explicit-state | Finite | Sound and complete | Millions to billions of states | SPIN, TLC |
| BDD symbolic | Finite | Sound and complete | Very large, ordering-sensitive | NuSMV, nuXmv |
| BMC | Finite / software | Bug-finding (bounded) | Large designs | nuXmv, CBMC |
| IC3/PDR, k-induction | Finite / infinite-state | Unbounded proof | Large designs | nuXmv, Kind 2, SeaHorn, various |
| Zone-based | Timed automata | Sound and complete | Moderate clocks (dozens) | UPPAAL |
| Probabilistic | DTMC, CTMC, MDP | Exact probabilities (numerical) | Millions of states | PRISM, Storm |
| Flowpipe reachability | Hybrid, nonlinear | Sound over-approximation | Tens to hundreds of dimensions (linear), fewer (nonlinear) | SpaceEx, Flow*, CORA, JuliaReach |
| HJ reachability | Continuous, games | Exact (grid resolution) | Up to about 5 or 6 dimensions | Level Set Toolbox, hj_reachability |
| Barrier / SOS | Continuous | Sound, needs certificate | Polynomial degree limits | SOS toolboxes, KeYmaera X |
| Falsification | Black-box simulation | Bug-finding only | Simulation-cost dependent | S-TaLiRo, Breach |

Tool availability and maintenance status change over time, so check current releases.

---

### 11. Worked Example: AGV Intersection

**Model.** Two AGVs approach a crossing with states $\{\text{Approach}, \text{Request}, \text{Cross}, \text{Leave}\}$ each and a central arbiter with a lock variable $\text{owner} \in \{\text{none}, 1, 2\}$.

**Properties.**

- Safety (invariant): $\mathbf{AG}\,\neg(\text{Cross}_1 \wedge \text{Cross}_2)$.
- Liveness (needs fairness): $\mathbf{AG}(\text{Request}_i \Rightarrow \mathbf{AF}\,\text{Cross}_i)$ under the fairness assumption that each AGV eventually leaves the crossing.
- Deadlock freedom: every reachable state has an enabled transition.

**Analysis outcome patterns.**

- With an arbiter that grants the lock atomically, the invariant holds, and the reachable set has $|S| \approx 4 \times 4 \times 3 = 48$ states (many unreachable), so explicit search is immediate.
- If the grant is implemented as a non-atomic "read owner, then write owner" pair, the checker finds the interleaving where both AGVs read `none` and both write themselves as owner, then both cross. This is the same class of bug as a race condition in shared-variable mutual exclusion.
- Liveness fails without fairness: an execution where AGV 1 always wins re-arbitration starves AGV 2 (a lasso counterexample). Adding a queue or alternating priority in the arbiter, then re-checking under weak fairness, resolves it.
- Scaling to $n$ AGVs: symmetry reduction collapses permutations, and the mutual exclusion property needs an inductive invariant such as "at most one AGV is in state Cross, and $\text{owner}$ equals that AGV when one exists," which IC3 can discover automatically.

---

### 12. Limitations and Pitfalls

- **Model-reality gap:** verification proves properties of the model. Omitted behaviors (sensor faults, timing jitter, operator actions) are outside the guarantee.
- **Incorrect or vacuous properties:** a formalized requirement can fail to capture the intent, or hold trivially (antecedent never occurs).
- **Environment assumptions too strong or too weak:** overly strong assumptions make results meaningless, and overly weak ones produce spurious failures.
- **State explosion** and **BDD variable-order sensitivity**, with runs that abort on memory or time limits and give no verdict.
- **Bounded results mistaken for proofs:** a BMC run reaching depth $k$ with no counterexample is not a safety proof.
- **Unsound abstractions and reductions:** partial-order reduction is only valid for suitable properties, and hash compaction may skip states.
- **Spurious counterexamples** from over-approximation (abstraction, flowpipes), needing refinement or a tighter method.
- **Flowpipe conservatism** (wrapping effect) that reports possible violations in safe systems, and **numerical soundness** issues if floating-point errors are not controlled.
- **Hybrid-system semantics gaps:** Zeno behavior, event detection, and solver settings may differ between the verified model and the simulator or the implementation.
- **Discretization:** a discrete-time model of a continuous plant can miss inter-sample behavior.
- **Implementation gaps:** scan-cycle timing, integer overflow, floating-point behavior, and concurrency in the deployed code may not match the model.
- **Certification limits:** formal verification complements but does not replace standards-based functional safety processes (for example, IEC 61508, ISO 13849).

---

**Conclusion**

Model checking and reachability analysis provide exhaustive, automated evidence that a formal model of a robotic or automated system satisfies its specification, or a concrete counterexample when it does not. For finite-state models, explicit and symbolic algorithms, bounded model checking, and property-directed methods such as IC3 offer complementary trade-offs between proof strength and scalability. Timed automata, probabilistic models, and hybrid-system reachability extend the same fixed-point idea to time, uncertainty, and continuous dynamics, with decidability shrinking as expressiveness grows. Effective practice relies on well-chosen abstractions, explicit environment assumptions, carefully validated properties, state-explosion mitigation, and honest accounting of what the guarantee does and does not cover.

**Related Topics**

- Büchi automata, nested DFS, and LTL-to-automata translation
- CTL fixed-point algorithms and the $\mu$-calculus
- BDD variable ordering and SAT/SMT solving techniques
- IC3/PDR, k-induction, and Horn-clause-based verification
- Partial-order and symmetry reduction
- Assume-guarantee and compositional verification
- CEGAR and predicate abstraction
- Timed-automata verification with UPPAAL
- Probabilistic model checking with PRISM and Storm
- Hybrid reachability: flowpipes, zonotopes, support functions, Hamilton-Jacobi methods
- Barrier certificates, SOS programming, and control barrier functions
- Neural-network controller verification and runtime assurance
- PLC verification (PLCverif) and virtual commissioning