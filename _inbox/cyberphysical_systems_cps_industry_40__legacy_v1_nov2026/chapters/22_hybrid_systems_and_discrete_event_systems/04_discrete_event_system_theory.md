## Discrete Event System Theory


### Overview

A **Discrete Event System (DES)** is a dynamic system whose state space is discrete (finite or countably infinite) and whose state evolution is driven by the occurrence of asynchronous **events** rather than by the passage of time. State changes happen instantaneously at event instants, and between events the state is constant. DES theory provides the modeling languages, analysis methods, and synthesis procedures for systems such as manufacturing cells, communication protocols, PLC-controlled sequences, traffic and logistics networks, and software-controlled production lines.

In Cyber-Physical Systems (CPS) and Industry 4.0, DES theory underpins:

- Sequential control logic of PLCs (IEC 61131-3, IEC 61499, GRAFCET/SFC)
- Flexible manufacturing systems, AGV routing, and conveyor/buffer networks
- Supervisory control to enforce safety, interlock, and deadlock-avoidance requirements
- Fault diagnosis and prognosis of automated equipment
- Performance evaluation (throughput, cycle time, queue lengths)
- Cyber-physical security (opacity, attack detection) and digital twin event logs (process mining)

**Key Points**

- Time-driven systems are described by differential or difference equations; event-driven systems are described by automata, Petri nets, and algebras over event traces.
- DES models can be **logical** (untimed: which sequences of events are possible), **timed** (when events occur), or **stochastic** (probabilistic event timing or choices).
- The central engineering question is often not "what is the trajectory?" but "which event sequences are legal, safe, nonblocking, and productive?"
- Hybrid systems arise when DES logic interacts with continuous dynamics; DES theory supplies the discrete layer.

---

### Fundamental Concepts

#### Events, Alphabets, and Languages

- **Event**: an instantaneous occurrence (a sensor trips, a part arrives, a command is issued).
- **Alphabet** $\Sigma$: finite set of event labels.
- **String (trace)**: finite sequence $s = \sigma_1\sigma_2\cdots\sigma_k$ with $\sigma_i \in \Sigma$; the empty string is $\varepsilon$. $\Sigma^*$ is the set of all finite strings (the Kleene closure).
- **Language** $L \subseteq \Sigma^*$: a set of strings; the **behavior** of a DES.

Key operations on languages:

| Operation | Definition |
| --- | --- |
| Concatenation | $L_1L_2 = \{s_1s_2 \mid s_1\in L_1, s_2\in L_2\}$ |
| Prefix closure | $\overline{L} = \{s \mid \exists t\in\Sigma^*,\ st\in L\}$ |
| Union / intersection | Set-theoretic |
| Natural projection | $P: \Sigma^* \to \Sigma_o^*$ erases events not in $\Sigma_o\subseteq\Sigma$ |
| Inverse projection | $P^{-1}(L') = \{s \in\Sigma^* \mid P(s)\in L'\}$ |
| Synchronous product | $L_1 \parallel L_2 = P_1^{-1}(L_1)\cap P_2^{-1}(L_2)$ |

A language $L$ is **prefix-closed** if $L = \overline{L}$. The **generated language** $L(G)$ of a system is prefix-closed (every prefix of a feasible trace is feasible); the **marked language** $L_m(G)$ records traces that represent completed tasks.

#### Time-Driven vs Event-Driven Views

$$\text{Time-driven: } \dot{x} = f(x,u) \qquad \text{Event-driven: } x' = \delta(x,\sigma)$$

The DES state transition $\delta$ is triggered by event $\sigma$, not by a clock tick. Timed DES add a **clock structure** to assign event occurrence times.

---

### Modeling Formalisms

#### Finite-State Automata

A deterministic automaton (generator) is

$$G = (X, \Sigma, \delta, x_0, X_m)$$

- $X$: state set
- $\Sigma$: event alphabet
- $\delta: X\times\Sigma\to X$: partial transition function
- $x_0$: initial state
- $X_m\subseteq X$: marked (accepting) states

The extended transition function $\delta(x, s\sigma) = \delta(\delta(x,s),\sigma)$ defines

$$L(G) = \{s \in\Sigma^* \mid \delta(x_0,s)!\}, \qquad L_m(G)=\{s\in L(G)\mid \delta(x_0,s)\in X_m\}$$

where $!$ means "is defined." Nondeterministic automata allow $\delta: X\times\Sigma\to 2^X$ (and silent $\varepsilon$-transitions); every nondeterministic automaton has an equivalent deterministic one via subset construction (worst-case exponential state growth).

**Regular languages.** A language is regular iff it is marked by some finite automaton. Regular languages are closed under union, intersection, complement, concatenation, Kleene star, projection, and inverse projection, which is why finite-state DES admit complete algorithmic analysis.

**Automaton composition.**

- **Product** $G_1\times G_2$: events must occur in both (common alphabet).
- **Parallel composition** $G_1\parallel G_2$: shared events synchronize; private events interleave.

$$L(G_1\parallel G_2)=P_1^{-1}L(G_1)\cap P_2^{-1}L(G_2)$$

A monolithic model of $n$ components with $m$ states each has up to $m^n$ states (**state-space explosion**), the main scalability barrier.

#### Moore and Mealy Machines

DES with outputs: Moore machines attach output to states; Mealy machines attach output to transitions. They are used to model PLC input–output behavior and sensor/actuator signaling.

#### Petri Nets

A Petri net is $N=(P,T,\text{Pre},\text{Post},M_0)$:

- $P$: places; $T$: transitions
- $\text{Pre}(p,t)$, $\text{Post}(p,t)$: arc weights
- $M:P\to\mathbb{N}$: marking (token distribution)

A transition $t$ is **enabled** at $M$ if $M \ge \text{Pre}(\cdot,t)$. Firing yields

$$M' = M + C\,\mathbf{e}_t, \qquad C=\text{Post}-\text{Pre}$$

For a firing sequence with count vector $\mathbf{v}$, the **state equation** is

$$M = M_0 + C\mathbf{v}$$

This is a necessary (not sufficient) condition for reachability.

**Structural properties via linear algebra.**

- **P-invariants**: vectors $y$ with $y^\top C = 0$; then $y^\top M = y^\top M_0$ is conserved (resource conservation).
- **T-invariants**: vectors $x$ with $Cx=0$; firing sequences returning to the same marking (cyclic behavior).

**Behavioral properties.**

| Property | Meaning |
| --- | --- |
| **Reachability** | Is marking $M$ reachable from $M_0$? (decidable, EXPSPACE-hard) |
| **Boundedness / $k$-safeness** | Token count in each place bounded (by $k$) |
| **Liveness** | Every transition can always eventually fire again (from any reachable marking) |
| **Deadlock-freedom** | Some transition always enabled |
| **Reversibility** | $M_0$ reachable from every reachable marking |
| **Coverability** | Is there a reachable marking $\ge M$? (decidable via Karp–Miller tree) |

**Analysis methods:** reachability/coverability graphs, invariant analysis, siphon–trap analysis (for deadlock in resource allocation nets), reduction rules, and unfoldings.

**Extensions:** timed Petri nets (delays on places/transitions), stochastic Petri nets (exponential firing delays, mapping to continuous-time Markov chains), colored Petri nets (typed tokens, compact large models), and inhibitor arcs (which make the model Turing-equivalent and thus undecidable for reachability-type questions).

#### Other Formalisms

| Formalism | Use |
| --- | --- |
| **Statecharts / UML state machines** | Hierarchical, concurrent reactive behavior |
| **GRAFCET / SFC** | PLC sequential control specification |
| **Process algebras (CSP, CCS)** | Compositional reasoning about concurrency |
| **Max-plus algebra** | Timed event graphs (linear in the max-plus semiring) |
| **Queueing networks** | Stochastic performance |
| **IEC 61499 function blocks** | Event-driven distributed automation |

---

### Timed and Stochastic DES

#### Timed Event Graphs and Max-Plus Algebra

In the max-plus semiring $(\mathbb{R}\cup\{-\infty\},\oplus,\otimes)$ with $a\oplus b=\max(a,b)$ and $a\otimes b=a+b$, the event times of a timed event graph (a Petri net where each place has one input and one output transition) evolve linearly:

$$x(k+1)=A\otimes x(k)\oplus B\otimes u(k)$$

where $x_i(k)$ is the time of the $k$-th firing of transition $i$. The asymptotic cycle time is the max-plus eigenvalue of $A$, which equals the **maximum cycle mean** of the precedence graph:

$$\lambda = \max_{\text{cycles } c}\frac{w(c)}{|c|}$$

The throughput of a production line modeled this way is $1/\lambda$.

#### Generalized Semi-Markov Processes and Clock Structures

A stochastic timed automaton with clock structure $\{F_\sigma\}$ assigns each event a lifetime distribution. The **event scheduling scheme** at state $x$:

1. Feasible events $\Gamma(x)$ each have a residual clock.
2. The next event is $\sigma^*=\arg\min_{\sigma\in\Gamma(x)} y_\sigma$.
3. Advance time by $y_{\sigma^*}$, update state $x'=f(x,\sigma^*)$, decrement other clocks, sample a new clock for $\sigma^*$ (and for newly enabled events).

If all lifetimes are exponential, the process is a continuous-time Markov chain (CTMC) with generator $Q$ and stationary distribution $\pi Q=0$, $\pi\mathbf{1}=1$.

#### Queueing Basics

For an M/M/1 queue with arrival rate $\lambda$ and service rate $\mu$ ($\rho=\lambda/\mu<1$):

$$L=\frac{\rho}{1-\rho}, \qquad W=\frac{1}{\mu-\lambda}$$

**Little's law** $L=\lambda W$ holds for any stable queueing system in steady state (under mild conditions), and is widely used for work-in-process (WIP) estimation in production lines.

---

### Supervisory Control Theory (Ramadge–Wonham)

Supervisory Control Theory (SCT) synthesizes a **supervisor** that restricts a plant's behavior to satisfy a specification while remaining as permissive as possible.

#### Framework

- **Plant** $G$ with alphabet $\Sigma=\Sigma_c\,\dot\cup\,\Sigma_{uc}$: controllable events $\Sigma_c$ can be disabled; uncontrollable events $\Sigma_{uc}$ (sensor readings, failures, part arrivals) cannot.
- **Supervisor** $S$: a map $S: L(G)\to\Gamma$ where $\Gamma=\{\gamma\subseteq\Sigma\mid\Sigma_{uc}\subseteq\gamma\}$ is the set of **control patterns** (always enabling all uncontrollable events).
- **Closed-loop language** $L(S/G)$: the behavior of $G$ under $S$.

```mermaid
flowchart LR
    S[Supervisor S] -- "enabled events γ(s)" --> G[Plant G]
    G -- "observed events σ" --> S
    G -- "closed-loop behavior L(S/G)" --> O[Output traces]
```

#### Controllability

A prefix-closed language $K\subseteq L(G)$ is **controllable** with respect to $L(G)$ and $\Sigma_{uc}$ if

$$\overline{K}\,\Sigma_{uc}\cap L(G)\subseteq\overline{K}$$

Intuition: no uncontrollable event can take the plant outside the specification.

**Theorem (Controllability).** For nonempty $K\subseteq L(G)$ there exists a supervisor $S$ with $L(S/G)=\overline{K}$ iff $K$ is controllable. With nonblocking requirements, a supervisor with $L_m(S/G)=K$ and $L(S/G)=\overline{K}$ exists iff $K$ is controllable and **$L_m(G)$-closed** ($K=\overline{K}\cap L_m(G)$).

#### Supremal Controllable Sublanguage

If the desired specification $K$ is not controllable, the **supremal controllable sublanguage**

$$K^{\uparrow}=\sup\mathcal{C}(K)$$

(the union of all controllable sublanguages of $K$) exists and is unique, since controllability is closed under arbitrary union. This yields the **minimally restrictive** (maximally permissive) supervisor.

#### Nonblocking Property

A closed loop is **nonblocking** if every generated string can be extended to a marked (completed-task) string:

$$\overline{L_m(S/G)}=L(S/G)$$

Blocking includes **deadlock** (no event possible, not in a marked state) and **livelock** (events possible but marked states unreachable).

#### Synthesis Algorithm (Finite-State)



```
Input: plant G, specification automaton E, controllable set Σ_c
1. H ← G ∥ E                        (target behavior; marked states = both marked)
2. Repeat until fixed point:
     a. Remove "bad" states of H from which an uncontrollable
        event leads to a state outside H or an already-removed state.
        (controllability pruning)
     b. Trim: remove states that are not reachable from x0 or not
        co-reachable to a marked state.
        (nonblocking enforcement)
3. Output supervisor S = remaining automaton.
```

Complexity is polynomial in the product-state size $|X_G|\cdot|X_E|$, but the product itself is exponential in the number of components in a monolithic design.

**Key Points**

- The synthesized supervisor is correct by construction with respect to the modeled plant and specification.
- Maximal permissiveness means the supervisor never disables an event unless necessary to satisfy safety or nonblocking.
- The result is only as valid as the plant model; unmodeled behavior (timing, sensor faults) undermines the guarantees.

#### Example: Machine with Buffer

Two machines $M_1$, $M_2$ separated by a one-slot buffer $B$.

- Events: $a_1$ (M1 starts, controllable), $b_1$ (M1 finishes and deposits in buffer, uncontrollable), $a_2$ (M2 starts by taking from buffer, controllable), $b_2$ (M2 finishes, uncontrollable).
- Specification: buffer must not overflow or underflow.

```python
# Supervisor synthesis sketch for finite automata (illustrative)
from itertools import product

def synthesize(G, E, unc):
    """G, E: dict with keys 'states','init','marked','delta' (partial dict (x,e)->x').
    Returns (states, delta) of a trimmed controllable-nonblocking supervisor."""
    events = {e for (_, e) in G['delta']} | {e for (_, e) in E['delta']}
    # Parallel composition (shared events synchronize)
    shared = {e for (_, e) in G['delta']} & {e for (_, e) in E['delta']}
    states = set(product(G['states'], E['states']))
    delta = {}
    for (xg, xe) in states:
        for e in events:
            ng = G['delta'].get((xg, e))
            ne = E['delta'].get((xe, e))
            inG = any(k == (xg, e) for k in G['delta'])
            inE = any(k == (xe, e) for k in E['delta'])
            if e in shared:
                if inG and inE: delta[((xg, xe), e)] = (ng, ne)
            elif inG and e not in {k[1] for k in E['delta']}:
                delta[((xg, xe), e)] = (ng, xe)
            elif inE and e not in {k[1] for k in G['delta']}:
                delta[((xg, xe), e)] = (xg, ne)
    init = (G['init'], E['init'])
    marked = {(a, b) for (a, b) in states if a in G['marked'] and b in E['marked']}

    good = set(states)
    changed = True
    while changed:
        changed = False
        # reachable from init within good
        reach, stack = {init}, [init]
        while stack:
            s = stack.pop()
            for (st, e), t in delta.items():
                if st == s and t in good and t not in reach:
                    reach.add(t); stack.append(t)
        # co-reachable to marked within good
        co = set(marked & good)
        grew = True
        while grew:
            grew = False
            for (st, e), t in delta.items():
                if st in good and t in co and st not in co:
                    co.add(st); grew = True
        keep = reach & co
        # controllability: uncontrollable event enabled in plant must stay in good
        for s in list(keep):
            xg = s[0]
            for e in unc:
                if (xg, e) in G['delta'] and ((s, e) not in delta or delta[(s, e)] not in keep):
                    keep.discard(s)
        if keep != good:
            good = keep; changed = True
    sup = {k: v for k, v in delta.items() if k[0] in good and v in good}
    return good, sup
```

**Output**

Qualitative expectation (exact structure depends on the plant and specification models): the supervisor disables $a_1$ when the buffer is full and disables $a_2$ when the buffer is empty; uncontrollable events $b_1,b_2$ are never disabled. The resulting closed loop is nonblocking and maximally permissive. Behavior may vary with the chosen model details; this code is a conceptual sketch, not an optimized or tool-validated implementation.

---

### Extensions of Supervisory Control

#### Partial Observation

Let $\Sigma=\Sigma_o\,\dot\cup\,\Sigma_{uo}$ and $P:\Sigma^*\to\Sigma_o^*$. A supervisor sees only $P(s)$.

A language $K$ is **observable** with respect to $L(G)$, $P$, $\Sigma_c$ if, for all $s\in\overline{K}$ and $\sigma\in\Sigma_c$:

$$(s\sigma\notin\overline{K})\wedge(s'\sigma\in\overline{K})\wedge P(s)=P(s') \ \text{ with } s'\sigma\in L(G)\ \Rightarrow\ \text{contradiction}$$

Informally: if two strings look identical to the supervisor, the supervisor must make the same enable/disable decision for both. **Theorem:** a supervisor under partial observation achieving $K$ exists iff $K$ is **controllable and observable**. Observability is **not** closed under union, so no supremal observable sublanguage exists in general; one uses **normality** (closed under union, stronger than observability) or **controllable and normal** supremal sublanguages.

#### Decentralized and Modular Control

- **Decentralized control**: multiple local supervisors, each with its own observation and control sets; a specification is achievable iff it is **co-observable** (together with controllability), using a fusion rule (conjunctive or disjunctive).
- **Modular control**: each specification gets its own supervisor; the conjunction of local supervisors is valid if the supervisors are **nonconflicting** (their joint closed loop remains nonblocking).
- **Hierarchical control**: abstraction to a high-level model via a **natural observer** property, which preserves nonblocking and controllability properties across levels.

Both reduce the monolithic state-space explosion.

#### Timed and Quantitative Supervisory Control

Brandin–Wonham **timed DES** add a `tick` event and treat forcible events (which preempt `tick`) to enforce deadlines. Other lines of work include **optimal supervisory control** (minimizing cost, e.g., energy or makespan over the permissible language), **probabilistic** supervision, and **supervisory control of Petri nets** via **linear enabling predicates (generalized mutual exclusion constraints, GMEC)**:

$$\ell^\top M\le b$$

enforced by adding a control place (monitor) with incidence $-\ell^\top C$ and initial marking $b-\ell^\top M_0$. This is compact and avoids state enumeration.

---

### Fault Diagnosis and Opacity

#### Diagnosability

Let $\Sigma_f\subseteq\Sigma_{uo}$ be fault events. A plant is **diagnosable** if every fault is detected within a bounded number of subsequent events:

$$\exists n\ \forall s\in\Psi(\Sigma_f)\ \forall t\in L/s,\ |t|\ge n\Rightarrow D$$

where $D$: every string $s'\in L$ with $P(s')=P(st)$ contains a fault event.

**Diagnoser construction (Sampath et al.).** Build an automaton whose states are sets of pairs $(x,\ell)$ with $x\in X$ and label $\ell\in\{N,F\}$ (normal or faulty). The system is diagnosable iff the diagnoser has no **indeterminate cycle** (a cycle of uncertain states containing both $N$ and $F$ labels for the same underlying cycle in $G$). The **verifier / twin plant** construction checks the same property in polynomial time (in $|X|$) without constructing the exponential diagnoser.

#### Opacity

A system is **current-state opaque** if for every secret path there is a non-secret path producing the same observation, so an observer cannot be sure the secret state was visited. Opacity verification uses an observer automaton (subset construction) and is PSPACE-complete in general. In Industry 4.0, opacity addresses privacy of production recipes and supervisory attacks.

---

### Verification and Model Checking

| Task | Method |
| --- | --- |
| Reachability of forbidden states | Graph search on product automaton |
| Deadlock detection | Search for non-marked states with no outgoing transitions |
| Property verification | **LTL/CTL model checking** (SPIN, NuSMV, nuXmv, UPPAAL) |
| Symbolic state space | **BDDs** (binary decision diagrams) encode state sets and transition relations compactly |
| Partial-order reduction | Avoid exploring equivalent interleavings of independent events |
| Compositional/assume-guarantee | Break large verification into component checks |
| Bounded model checking | SAT/SMT unrolling to a bounded depth |

**Temporal logic properties** relevant to automation:

- Safety: $\square\,\neg(\text{valve\_open}\wedge\text{pressure\_high})$
- Liveness: $\square(\text{request}\rightarrow\Diamond\,\text{grant})$
- Response with deadline: expressed in timed logics (MTL, TCTL) or timed automata.

---

### Simulation of DES

**Discrete-event simulation (DES-sim)** advances a global clock by jumping between scheduled events stored in a priority queue (event list).

```python
import heapq, random

def simulate_mm1(lam=0.8, mu=1.0, horizon=10000.0, seed=1):
    random.seed(seed)
    t, q, busy = 0.0, 0, False
    area_q, last_t = 0.0, 0.0
    evq = [(random.expovariate(lam), 'arrival')]
    served = 0
    while evq:
        t_new, ev = heapq.heappop(evq)
        if t_new > horizon: break
        area_q += q * (t_new - last_t); last_t = t_new; t = t_new
        if ev == 'arrival':
            heapq.heappush(evq, (t + random.expovariate(lam), 'arrival'))
            if not busy:
                busy = True
                heapq.heappush(evq, (t + random.expovariate(mu), 'departure'))
            else:
                q += 1
        else:  # departure
            served += 1
            if q > 0:
                q -= 1
                heapq.heappush(evq, (t + random.expovariate(mu), 'departure'))
            else:
                busy = False
    return area_q / last_t, served / last_t

avg_in_queue, throughput = simulate_mm1()
print(f"Avg waiting-queue length ~ {avg_in_queue:.3f}, throughput ~ {throughput:.3f}")
```

**Output**

For $\rho=0.8$, theory gives mean number waiting in queue $L_q=\rho^2/(1-\rho)=3.2$ and throughput $\approx\lambda=0.8$. The simulated values converge toward these as the horizon grows; individual runs vary with the random seed and horizon (statistical estimates, not exact values).

**Practical simulation tools:** SimPy, AnyLogic, Arena, Simio, FlexSim, Tecnomatix Plant Simulation, and Simulink SimEvents / Stateflow for combined DES–continuous models. Variance reduction (common random numbers, antithetic variates), warm-up deletion, and confidence interval estimation (batch means, replications) are standard for output analysis.

---

### Perturbation Analysis and Optimization

**Infinitesimal perturbation analysis (IPA)** estimates the derivative of a performance measure $J(\theta)$ with respect to a parameter $\theta$ (for example, service rate) from a **single** sample path:

$$\frac{dJ}{d\theta}\approx\frac{1}{N}\sum_{k}\frac{\partial T_k}{\partial\theta}$$

by propagating event-time sensitivities along the path (a deterministic recursion in event times). IPA is unbiased under commuting-condition requirements and is used for online optimization of buffer sizes, scheduling thresholds, and routing probabilities. [Inference] IPA estimators can be biased or high-variance for systems with discontinuities (for example, blocking with finite buffers), where extensions (smoothed IPA, SPA) are used.

---

### Relationship to Hybrid Systems and CPS

```mermaid
flowchart TD
    A[Physical plant: continuous dynamics] --> B[Sensors and event generators]
    B --> C[Discrete event layer: PLC, supervisor, scheduler]
    C --> D[Actuator commands and mode switches]
    D --> A
    C --> E[Digital twin and event logs]
    E --> F[Process mining, diagnosis, optimization]
    F --> C
```

- A hybrid automaton's discrete structure (modes, guards, resets) is a DES; **abstraction** of continuous dynamics into **events** (threshold crossings, level changes) lets SCT be applied to the discrete layer.
- **Discrete abstractions** (bisimulations, simulation relations) derive finite automata from continuous plants to synthesize controllers for temporal-logic specifications.
- **Timed automata** (clocks $\dot c=1$, guards, resets) are the decidable bridge between DES and hybrid systems; UPPAAL verifies real-time properties of automation logic.
- **Sampled-data execution** of PLCs (scan cycle) turns a continuous-time event model into a clocked DES.

---

### Illustration: Supervisor in Closed Loop with Plant

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Supervisory Control Loop (svg_diagram)</text>
<rect x="60" y="90" width="150" height="70" fill="#cfe3f5" stroke="#1f77b4" stroke-width="2" />
<text x="135" y="120" text-anchor="middle" font-weight="bold">Supervisor S</text>
<text x="135" y="140" text-anchor="middle">γ(s) ⊇ Σuc</text>
<rect x="400" y="90" width="150" height="70" fill="#ffe0b3" stroke="#ff7f0e" stroke-width="2" />
<text x="475" y="120" text-anchor="middle" font-weight="bold">Plant G</text>
<text x="475" y="140" text-anchor="middle">L(G), Lm(G)</text>
<line x1="210" y1="110" x2="400" y2="110" stroke="#444" stroke-width="2" />
<polygon points="400,110 390,105 390,115" fill="#444" />
<text x="305" y="102" text-anchor="middle">enabled events γ</text>
<line x1="400" y1="145" x2="210" y2="145" stroke="#444" stroke-width="2" />
<polygon points="210,145 220,140 220,150" fill="#444" />
<text x="305" y="165" text-anchor="middle">observed events σ</text>
<line x1="550" y1="125" x2="610" y2="125" stroke="#444" stroke-width="2" />
<polygon points="610,125 600,120 600,130" fill="#444" />
<text x="590" y="115" text-anchor="middle">trace</text>
<text x="320" y="225" text-anchor="middle" fill="#555">Controllable events can be disabled; uncontrollable events cannot.</text>
</svg>

---

### Industry 4.0 Application Contexts

- **PLC programming and verification**: Specifications written as automata or Petri nets are translated to IEC 61131-3 (Ladder, SFC, ST) or IEC 61499 function blocks; formal verification checks interlocks and absence of deadlock before commissioning.
- **Flexible manufacturing and AGV traffic**: Petri nets with resource-allocation structure model shared machines and tracks; siphon-based controllers or supervisors avoid deadlock in routing.
- **Reconfigurable manufacturing**: Supervisors synthesized from plant and specification models can be regenerated automatically when a module is added, supporting plug-and-produce.
- **Digital twins and process mining**: Event logs (OPC UA, MES) are used to discover automata or Petri nets (alpha miner, inductive miner), check conformance, and detect anomalies.
- **Safety and cybersecurity**: Diagnosability analysis for fault detection; opacity and supervisory attack models for secure control.
- **Performance engineering**: Max-plus and queueing models for throughput and cycle-time bounds; simulation for buffer sizing and bottleneck analysis.
- **Software-defined automation**: Event-driven microservice orchestration and Industrial IoT message flows can be modeled as DES for correctness checking.

---

### Common Pitfalls

- **State-space explosion**: Monolithic composition grows exponentially; use modular, decentralized, hierarchical, or symbolic (BDD) approaches, or Petri net structural methods.
- **Wrong controllability classification**: Misclassifying an event as controllable (for example, a part arrival) produces a supervisor that cannot be implemented.
- **Blocking from conflicting modular supervisors**: Individually nonblocking supervisors may be jointly blocking; check nonconflict.
- **Ignoring observation limits**: Synthesizing under full observation and deploying with sensor gaps invalidates the guarantees.
- **Model–plant gap**: Correct-by-construction holds only relative to the model; unmodeled timing, sensor faults, and race conditions can violate it. Validate against the real PLC scan-cycle semantics.
- **Untimed models for timing problems**: Logical DES cannot express deadlines or throughput; use timed automata, timed Petri nets, or max-plus models.
- **Unbounded Petri nets and inhibitor arcs**: Reachability-based analysis may be undecidable or non-terminating; impose bounds or restrict the net class.
- **Simulation without statistical rigor**: A single run or missing warm-up deletion yields misleading averages.
- **Confusing deadlock and livelock**: Both violate nonblocking, but detection methods differ (livelock requires co-reachability analysis, not just absence of enabled events).

---

### Design Checklist

1. Identify components, their events, and classify events as controllable/uncontrollable and observable/unobservable.
2. Model each component as an automaton or Petri net; model specifications separately (forbidden states, ordering, mutual exclusion).
3. Compose plant models; check size, and decide whether modular or hierarchical decomposition is needed.
4. Verify plant properties (deadlock, boundedness, reachability) before synthesis.
5. Synthesize the supervisor (supremal controllable, nonblocking); if partial observation applies, use controllable-and-normal sublanguages or observability checks.
6. Check nonconflict for modular supervisors and diagnosability for fault-handling requirements.
7. Add timing (timed automata, tick events, or max-plus) where deadlines or throughput matter.
8. Implement as PLC code or function blocks; test with a plant simulation (hardware-in-the-loop where possible).
9. Maintain the model with the plant: regenerate and re-verify the supervisor on each configuration change.

---

**Conclusion**

Discrete Event System theory models systems by event traces rather than continuous trajectories, using languages, finite automata, Petri nets, and (max,+) algebra to represent behavior. Its core engineering results are supervisory control (controllability, nonblocking, supremal sublanguages, partial observation, modular and hierarchical architectures), fault diagnosis and opacity analysis, formal verification, and performance evaluation through simulation, queueing theory, and perturbation analysis. In CPS and Industry 4.0, these tools provide correct-by-construction control logic, deadlock-free resource allocation, and data-driven models from event logs. Guarantees are always relative to the model, and scalability depends on exploiting modularity, symbolic representations, and structural analysis. Actual tool behavior and performance vary with model structure and implementation.

**Next Steps**

- Model a two-machine, one-buffer line as automata, synthesize a supervisor, and compare with a GMEC-based Petri net monitor.
- Build a timed event graph of a production line and compute its cycle time with max-plus algebra.
- Implement a diagnoser and a twin-plant verifier for a small plant with an unobservable fault.
- Translate a synthesized supervisor into IEC 61131-3 Structured Text and test it against a simulated plant.
- Apply process mining to a synthetic MES event log and check conformance to a reference Petri net.

**Related Topics**

- Finite Automata and Regular Languages
- Petri Nets and Structural Analysis
- Supervisory Control Theory and Supremal Controllable Sublanguages
- Partial Observation, Normality, and Decentralized Control
- Timed Automata and Real-Time Verification
- Max-Plus Algebra and Timed Event Graphs
- Fault Diagnosis and Diagnosability
- Opacity and Security in DES
- Hybrid Automata and Discrete Abstractions
- Model Checking and Temporal Logics
- Discrete-Event Simulation and Output Analysis
- Process Mining and Digital Twin Event Logs
- IEC 61131-3 and IEC 61499 Programming
- Queueing Theory and Stochastic DES