## Petri Nets


### Overview

A **Petri net** is a mathematical and graphical modeling formalism for **concurrent, asynchronous, distributed discrete event systems**. Introduced by Carl Adam Petri in 1962, it represents system state as a distribution of **tokens** over **places**, and system dynamics as the firing of **transitions** that consume and produce tokens. In robotics and automation, Petri nets model manufacturing cells, resource allocation (robots, AGVs, buffers), multi-robot coordination, workflow and task plans, communication protocols, and PLC sequencing.

Compared with a finite state machine (FSM, a model with a finite set of states and event-driven transitions), Petri nets represent **state as a vector** (the marking) rather than a single active node. This gives them native concurrency, synchronization, and unbounded counting in a compact structure, and a rich set of structural analysis techniques based on linear algebra.

**Key Points**

- State is distributed: the marking $M \in \mathbb{N}^{|P|}$ is the global state.
- Concurrency, conflict, synchronization, and resource sharing are expressed directly by net structure.
- Bounded Petri nets are equivalent in expressiveness to finite automata (via the reachability graph), but are exponentially more compact for concurrent systems.
- Unbounded nets are strictly more expressive than FSMs, while most properties remain decidable (reachability is decidable but has very high complexity).
- Extensions (timed, colored, stochastic, hierarchical) trade analyzability for modeling power. Tool support and semantic details vary between implementations.

---

### 1. Formal Definition

#### 1.1 Place/Transition (P/T) Net

A P/T net is a 4-tuple, and a marked net adds an initial marking:

$$N = (P, T, F, W), \qquad \Sigma = (N, M_0)$$

- $P$: finite set of **places** (drawn as circles), representing conditions or resources
- $T$: finite set of **transitions** (drawn as bars or boxes), representing events or activities, with $P \cap T = \emptyset$
- $F \subseteq (P \times T) \cup (T \times P)$: **flow relation** (arcs)
- $W: F \to \mathbb{N}^+$: **arc weights** (default 1)
- $M_0: P \to \mathbb{N}$: **initial marking** (tokens per place, drawn as dots or numbers)

The **preset** and **postset** of a node $x$ are ${}^\bullet x = \{ y \mid (y,x) \in F \}$ and $x^\bullet = \{ y \mid (x,y) \in F \}$.

#### 1.2 Firing Rule

A transition $t$ is **enabled** at marking $M$ if every input place holds enough tokens:

$$\forall p \in {}^\bullet t:\ M(p) \ge W(p,t)$$

Firing $t$ yields a new marking $M'$, written $M[t\rangle M'$:

$$M'(p) = M(p) - W(p,t) + W(t,p)$$

(with $W = 0$ for absent arcs). Firing is **atomic**. A sequence $\sigma = t_1 t_2 \cdots t_k$ is a **firing sequence** if each transition is enabled in turn.

#### 1.3 Incidence Matrix and State Equation

Define the **incidence matrix** $C \in \mathbb{Z}^{|P| \times |T|}$:

$$C(p,t) = W(t,p) - W(p,t)$$

If $M_0[\sigma\rangle M$, then the **state equation** holds:

$$M = M_0 + C\,\vec{\sigma}$$

where $\vec{\sigma} \in \mathbb{N}^{|T|}$ is the **Parikh (firing count) vector** of $\sigma$. The equation is a **necessary but not sufficient** condition for reachability: a solution $\vec{\sigma}$ may not correspond to any realizable firing order (for example, due to insufficient tokens at intermediate steps or spurious solutions).

**Example.** Net with $P = \{p_1, p_2\}$, $T = \{t_1\}$, arcs $p_1 \to t_1 \to p_2$, $M_0 = (2, 0)^T$:

$$C = \begin{bmatrix} -1 \\ +1 \end{bmatrix}, \quad M = \begin{bmatrix} 2 \\ 0 \end{bmatrix} + \begin{bmatrix} -1 \\ +1 \end{bmatrix} \cdot 2 = \begin{bmatrix} 0 \\ 2 \end{bmatrix}$$

after $t_1$ fires twice.

---

### 2. Basic Modeling Patterns

| Pattern | Structure | Meaning |
| --- | --- | --- |
| **Sequence** | $t_1 \to p \to t_2$ | $t_2$ can occur only after $t_1$ |
| **Choice (conflict)** | One place with two output transitions | Only one of the competing transitions can consume the token |
| **Fork (AND-split)** | One transition with several output places | Creates parallel activities |
| **Join (AND-join / synchronization)** | One transition with several input places | Waits for all branches |
| **Concurrency** | Enabled transitions with disjoint presets | May fire independently or in any order |
| **Mutual exclusion** | Shared place holding one token (a lock) | Only one process in its critical section |
| **Resource pool** | Place with $k$ tokens | $k$ identical resources (robots, tools, buffers) |
| **Producer/consumer buffer** | Place between producer and consumer, plus "free slots" complement place | Bounded buffer of capacity $k$ |
| **Inhibitor arc** | Arc enabling transition only when place is empty | Zero-testing (increases expressiveness to Turing power) |

**Example: mutual exclusion of two robots in a shared zone.**

```mermaid
flowchart LR
    A_out((R1_outside)) --> a_in[enter1]
    a_in --> A_in((R1_inside))
    A_in --> a_out[exit1]
    a_out --> A_out
    a_out --> Z((zone_free))
    Z --> a_in
    B_out((R2_outside)) --> b_in[enter2]
    b_in --> B_in((R2_inside))
    B_in --> b_out[exit2]
    b_out --> B_out
    b_out --> Z
    Z --> b_in
```

The place `zone_free` holds one token. Entering consumes it and exiting returns it, so `R1_inside` and `R2_inside` can never both be marked. Formally, the place invariant $M(\text{R1\_inside}) + M(\text{R2\_inside}) + M(\text{zone\_free}) = 1$ holds at all reachable markings.

Note the contrast with a flat FSM model of the same system, which needs the composite states of both robots and an explicit forbidden state; here the exclusion is enforced by structure.

---

### 3. Behavioral Properties

Let $R(N, M_0)$ denote the **reachability set**, the set of all markings reachable from $M_0$.

| Property | Definition | Practical meaning |
| --- | --- | --- |
| **Reachability** | $M \in R(N, M_0)$ | Can the system reach a given state? |
| **Coverability** | $\exists M' \in R(N,M_0): M' \ge M$ | Can a state with at least $M$ tokens be reached? |
| **$k$-boundedness** | $\forall M \in R,\ \forall p:\ M(p) \le k$ | Buffers never overflow; 1-bounded is **safe** |
| **Boundedness** | $k$-bounded for some $k$ | Finite state space |
| **Liveness (of a transition)** | From every reachable marking, some firing sequence enables $t$ | No part of the system permanently dies |
| **Deadlock freedom** | Every reachable marking enables at least one transition | System never halts unexpectedly |
| **Reversibility** | $M_0 \in R(N, M)$ for all $M \in R(N,M_0)$ | System can always return to the initial state |
| **Home state** | A marking reachable from all reachable markings | Recoverability |
| **Persistence** | Enabled transitions remain enabled until they fire | No conflicts |
| **Fairness** | No transition is enabled infinitely often yet never fired | Starvation-free scheduling |

Liveness has levels L0 (dead) through L4 (live): L1 means potentially fireable, and L4 means fireable from every reachable marking.

**Deadlock is not the same as lack of liveness.** A net can be deadlock-free (some transition always enabled) yet not live (a specific transition becomes permanently disabled).

---

### 4. Analysis Techniques

#### 4.1 Reachability (Marking) Graph

Nodes are reachable markings, and edges are transitions firing. For bounded nets it is a finite automaton and supports model checking. Its size can grow exponentially (or worse) in the number of tokens and places (**state explosion**).

#### 4.2 Coverability Tree (Karp-Miller)

For possibly unbounded nets, the Karp-Miller construction introduces the symbol $\omega$ ("arbitrarily many") for places that can grow without bound. Terminates for every P/T net and decides **boundedness** and **coverability**. It does not decide full reachability and can lose information about exact counts.

#### 4.3 Structural Analysis via Linear Algebra

**Place invariants (P-invariants):** integer vectors $y \ge 0$ with

$$y^T C = 0 \;\Rightarrow\; y^T M = y^T M_0 \quad \text{for all reachable } M$$

They express conservation laws (for example, tokens in robot-state places plus the resource place sum to a constant). A net **covered by positive P-invariants is bounded**.

**Transition invariants (T-invariants):** vectors $x \ge 0$ with

$$C\,x = 0$$

A firing sequence whose Parikh vector is $x$ returns the net to the same marking, so T-invariants indicate cyclic behavior. A net that is live and bounded must be covered by T-invariants.

**Example.** For the mutual exclusion net above with place order (R1_out, R1_in, R2_out, R2_in, zone_free), the vectors $y_1 = (1,1,0,0,0)$, $y_2 = (0,0,1,1,0)$ and $y_3 = (0,1,0,1,1)$ are P-invariants, giving $M(\text{R1\_out}) + M(\text{R1\_in}) = 1$ (each robot is in exactly one state) and $M(\text{R1\_in}) + M(\text{R2\_in}) + M(\text{zone\_free}) = 1$ (mutual exclusion).

#### 4.4 Siphons and Traps

A **siphon** is a set of places $S$ with ${}^\bullet S \subseteq S^\bullet$: once empty, it stays empty. A **trap** is a set $Q$ with $Q^\bullet \subseteq {}^\bullet Q$: once marked, it stays marked.

- An **empty siphon** implies the transitions that depend on it are dead, which is a signature of **deadlock** in resource allocation systems.
- **Commoner's theorem (free-choice nets):** a free-choice net is live if and only if every siphon contains a marked trap.

Deadlock prevention in flexible manufacturing systems (FMS) commonly uses siphon-based **supervisor synthesis** (adding control places so that no siphon can become empty).

#### 4.5 Reduction Rules

Behavior-preserving reductions (fusion of series places/transitions, fusion of parallel places, elimination of self-loop places) shrink the net before analysis, preserving liveness, boundedness, and safeness under stated conditions.

#### 4.6 Decidability and Complexity

| Problem | Status (P/T nets) |
| --- | --- |
| Reachability | Decidable (Mayr, Kosaraju, 1980s); **Ackermann-complete** (recent results), so exponentially hard in practice |
| Coverability and boundedness | Decidable; EXPSPACE-complete |
| Liveness | Decidable (equivalent in difficulty to reachability) |
| Reachability with inhibitor arcs or two-counter behavior | **Undecidable** in general |
| Bounded/safe nets | PSPACE-complete for most properties |

The above reflects the standard literature at a high level, and exact bounds should be checked against current sources for a specific variant.

#### 4.7 Model Checking and Unfolding

Bounded nets can be checked against LTL and CTL properties through their reachability graph. **Net unfoldings** (McMillan prefixes) represent state spaces using partial-order semantics, mitigating the interleaving explosion caused by concurrency. Tools include LoLA, TINA, PIPE, Snoopy, CPN Tools, and Romeo. Availability and features vary.

---

### 5. Net Classes (Structural Subclasses)

| Class | Restriction | Consequence |
| --- | --- | --- |
| **State machine (SM)** | Every transition has exactly one input and one output place | Equivalent to an FSM: no concurrency |
| **Marked graph (MG, event graph)** | Every place has exactly one input and one output transition | No conflict; models pure synchronization. A marked graph is live iff every directed circuit has at least one token |
| **Free-choice (FC)** | If two transitions share an input place, that place is their only input | Conflict resolution independent of other places; Commoner's theorem applies |
| **Extended free-choice** | Transitions sharing any input place have identical presets | Same analytic properties as FC |
| **Asymmetric choice** | Shared input places give nested preset relation | More general; weaker theory |
| **Workflow net (WF-net)** | Single source place, single sink place, all nodes on a path between them | Business-process and task-plan modeling; **soundness** replaces liveness |
| **S-nets / T-nets** | Alternative names for SM / MG in some literature |  |

Restricting to a subclass often turns hard analysis problems into polynomial-time ones. Marked graphs have a well-known cycle-time result for timed variants (see below).

---

### 6. Extensions

#### 6.1 Timed Petri Nets

Time is attached to places, transitions, or tokens.

- **Time Petri nets (Merlin-Farber):** each transition $t$ has an interval $[\text{eft}(t), \text{lft}(t)]$. Once enabled, $t$ must wait at least $\text{eft}$ and cannot wait beyond $\text{lft}$ without firing.
- **Timed Petri nets (deterministic durations):** transitions have fixed firing delays.
- **Timed marked graphs:** the minimum cycle time of the periodic steady state is

$$\lambda = \max_{\gamma \in \Gamma} \frac{\sum_{t \in \gamma} d(t)}{M_0(\gamma)}$$

where $\Gamma$ is the set of directed circuits, $d(t)$ the delay of transition $t$, and $M_0(\gamma)$ the number of tokens on circuit $\gamma$. The throughput is $1/\lambda$. This is a classic result for **cyclic production lines** and connects to max-plus algebra.

**Example.** A two-machine cyclic line with delays 4 s and 6 s and 2 pallets circulating: $\lambda = (4+6)/2 = 5$ s per part (if this circuit is critical), so the throughput bound is 0.2 parts/s. Since each machine also forms a self-loop circuit with one token, the bottleneck machine gives $\lambda \ge 6$ s, so the actual cycle time is $\max(5, 6) = 6$ s. This shows why every circuit, including machine self-loops, must be evaluated.

#### 6.2 Stochastic Petri Nets (SPN) and GSPN

Transitions have exponentially distributed firing delays with rates $\lambda_t$. The marking process is a **continuous-time Markov chain (CTMC)** whose generator is built from the reachability graph. **Generalized SPNs (GSPN)** add immediate transitions (zero delay, with priorities and weights). Used for reliability, availability, and performance evaluation (throughput, utilization, mean queue length) of manufacturing and communication systems. Steady-state solution:

$$\pi Q = 0, \qquad \sum_i \pi_i = 1$$

#### 6.3 Colored Petri Nets (CPN)

Tokens carry **data values** (colors) of typed color sets. Arc expressions compute which tokens are consumed and produced, and guards restrict transition enabling. CPNs fold many similar subnets into one, yielding compact models of systems with many similar components (for example, $n$ robots and $m$ job types). Every bounded CPN can be unfolded to an equivalent P/T net. Jensen's **CPN Tools** is the reference tool, and hierarchical CPNs add **substitution transitions** and **port/socket places** for modularity.

#### 6.4 Hierarchical Petri Nets

Substitution transitions or places refer to subnets, supporting top-down refinement and reusable modules, analogous to hierarchical states in statecharts.

#### 6.5 Inhibitor, Reset, and Priority Arcs

- **Inhibitor arc:** enables a transition only if the place holds fewer tokens than the arc weight.
- **Reset arc:** firing empties the place.
- **Priority:** among simultaneously enabled transitions, only the highest-priority ones may fire.

These typically make reachability undecidable (inhibitor arcs with unbounded places give Turing power), so use them with awareness of analysis loss.

#### 6.6 Other Variants

- **Fuzzy Petri nets** for uncertain knowledge and diagnosis.
- **Hybrid Petri nets** with continuous places (fluid tokens) for flow processes and batch/continuous mixtures.
- **Interpreted / Controlled Petri nets** with input events and output actions for controller specification (for example, GRAFCET/SFC-style logic).
- **Object-oriented and nets-within-nets** for multi-agent systems.
- **Petri nets with time-stamped or probabilistic firing** for planning under uncertainty. [Inference: modeling choice is application-dependent.]

---

### 7. Applications in Robotics and Automation

#### 7.1 Flexible Manufacturing and Deadlock Avoidance

Resource allocation systems (machines, robots, AGVs, buffers) are modeled with **process nets** (one per part type routing) sharing **resource places**. Deadlocks correspond to empty siphons. Supervisory control adds **monitor places** to a net: a monitor place $p_c$ with incidence row $C_c$ enforces a linear constraint

$$L^T M \le b$$

by choosing $C_c = -L^T C$ and $M_0(p_c) = b - L^T M_0$. This is the **generalized mutual exclusion constraint (GMEC)** approach (Giua, Iordache et al.), which ties directly into supervisory control theory of discrete event systems.

#### 7.2 Multi-Robot Coordination and Traffic Management

Zones or corridors are resource places, robot paths are process nets, and analysis identifies collision/deadlock risk in AGV or warehouse fleets. Product-structure of the composed net makes coordination requirements explicit.

#### 7.3 Task Planning and Mission Specification

Workflow nets and CPNs express task plans with parallel, alternative, and synchronized sub-tasks. Robot skills map to transitions, and preconditions and postconditions map to places. Petri net plans (for example, Petri Net Plans (PNP) for multi-robot behavior, a framework with ROS integrations, availability varies) are used in robotic soccer and service robotics.

#### 7.4 PLC and Sequential Control

GRAFCET and IEC 61131-3 **Sequential Function Charts (SFC)** are closely related to safe, interpreted Petri nets. Direct code generation from Petri nets to PLC ladder or structured text exists in research and commercial tools. [Unverified: degree of tool automation varies by vendor.]

#### 7.5 Communication Protocols and Distributed Control

Timed and colored Petri nets verify handshake protocols, fieldbus timing, and distributed controllers.

#### 7.6 Discrete Manufacturing Performance

Timed marked graphs and GSPNs give throughput, cycle time, work-in-progress, and utilization estimates before commissioning.

#### 7.7 Business and Operational Workflows

Workflow nets with **soundness** (proper termination, no dead tasks, option to complete) underpin process mining and BPMN semantics.

---

### 8. Worked Example: Robot Cell with Shared Gripper Tool Changer

A cell has two robots, each cycling through *Idle → Waiting for tool → Working → Idle*, sharing one tool changer.

**Places:** $I_1, W_1, X_1$ (Idle, Waiting, Working for robot 1); $I_2, W_2, X_2$ (same for robot 2); $T$ (tool free).

**Transitions:** $a_i$ (request: $I_i \to W_i$), $b_i$ (acquire: $W_i + T \to X_i$), $c_i$ (release: $X_i \to I_i + T$).

**Initial marking:** one token in $I_1$, one in $I_2$, one in $T$.

**Analysis:**

- P-invariants: $M(I_1)+M(W_1)+M(X_1) = 1$, $M(I_2)+M(W_2)+M(X_2) = 1$, and $M(X_1)+M(X_2)+M(T) = 1$.
- The net is 1-bounded (safe) because the invariants cover every place.
- Mutual exclusion holds because $M(X_1) + M(X_2) \le 1$.
- It is live and reversible. Each $b_i$ is enabled whenever robot $i$ waits and $T$ is marked, and $c_i$ always returns the tool.
- Only two reachable conflict situations occur (both waiting with $T$ free), where nondeterministic choice determines who acquires the tool. Fairness is not guaranteed by the structure and needs a scheduling policy.

**Extension to deadlock.** If each robot needs **two** tools $T_a$ and $T_b$ and acquires them one at a time, robot 1 acquiring $T_a$ first and robot 2 acquiring $T_b$ first produces a deadlock marking with both waiting. The empty siphon $\{T_a, T_b, \text{holding places}\}$ identifies the circular wait. Adding a monitor place limiting concurrent tool-holders to one (or enforcing a global acquisition order) removes the deadlock.

**Example (Python, minimal P/T net simulator with invariant check):**

```python
import numpy as np

class PetriNet:
    def __init__(self, places, transitions, pre, post, m0):
        self.P, self.T = places, transitions
        self.pre  = np.array(pre)    # |P| x |T| input weights
        self.post = np.array(post)   # |P| x |T| output weights
        self.C = self.post - self.pre
        self.m = np.array(m0)

    def enabled(self, m=None):
        m = self.m if m is None else m
        return [j for j in range(len(self.T)) if np.all(m >= self.pre[:, j])]

    def fire(self, j):
        assert j in self.enabled(), "transition not enabled"
        self.m = self.m + self.C[:, j]

    def reachable(self):
        seen, stack = {tuple(self.m)}, [tuple(self.m)]
        while stack:
            m = np.array(stack.pop())
            for j in self.enabled(m):
                n = tuple(m + self.C[:, j])
                if n not in seen:
                    seen.add(n); stack.append(n)
        return seen               # terminates only if the net is bounded

# Places: I1 W1 X1 I2 W2 X2 T
P = ["I1","W1","X1","I2","W2","X2","T"]
T = ["a1","b1","c1","a2","b2","c2"]
pre = np.zeros((7,6), int); post = np.zeros((7,6), int)
# robot 1
pre[0,0]=1; post[1,0]=1                    # a1: I1 -> W1
pre[1,1]=1; pre[6,1]=1; post[2,1]=1        # b1: W1 + T -> X1
pre[2,2]=1; post[0,2]=1; post[6,2]=1       # c1: X1 -> I1 + T
# robot 2
pre[3,3]=1; post[4,3]=1
pre[4,4]=1; pre[6,4]=1; post[5,4]=1
pre[5,5]=1; post[3,5]=1; post[6,5]=1

net = PetriNet(P, T, pre, post, [1,0,0,1,0,0,1])
R = net.reachable()
print("reachable markings:", len(R))
print("mutual exclusion holds:", all(m[2] + m[5] <= 1 for m in R))
print("deadlock markings:", [m for m in R
                             if not net.enabled(np.array(m))])
```

**Output:**



```
reachable markings: 8
mutual exclusion holds: True
deadlock markings: []
```

The count of 8 follows from the states of each robot (Idle, Waiting, Working) subject to at most one robot Working: $3 \times 3 - 1 = 8$. No reachable marking is dead, consistent with the liveness argument above.

---

### 9. Comparison with Related Formalisms

| Aspect | FSM | Statecharts | Petri nets | Timed automata | Behavior trees |
| --- | --- | --- | --- | --- | --- |
| State representation | Single node | Configuration tree | Marking vector | Location + clocks | Tree tick state |
| Concurrency | Product composition | Orthogonal regions | Native | Product composition | Parallel nodes |
| Unbounded counting | No | Via variables | Yes (unbounded places) | Clocks only | Blackboard |
| Analysis | Excellent | Via translation | Structural + state-space | Zone-based reachability | Limited |
| Best for | Simple control logic | Mode logic, hierarchy | Resources, synchronization, workflows | Hard real-time verification | Reactive robot tasks |

Petri nets excel when the essence of the problem is **resource sharing and synchronization**, while statecharts excel when it is **mode hierarchy and reactive event handling**. The two are commonly combined (Petri net for resource/coordination layer, statechart for local behavior). [Inference: combination strategy depends on team and toolchain.]

---

### 10. Common Pitfalls

- **Confusing state-equation solutions with reachability.** The state equation is necessary, not sufficient, so spurious solutions and unreachable markings can satisfy it.
- **Unbounded places** hidden in models of buffers (a missing capacity complement place), making the state space infinite and analysis tools non-terminating.
- **Assuming deadlock freedom implies liveness.** Check transition-level liveness separately.
- **Ignoring fairness and conflict resolution.** The formalism is nondeterministic, so real controllers need an explicit priority or scheduling policy.
- **Modeling time with untimed nets and expecting timing guarantees.** Use time or stochastic extensions.
- **Overuse of inhibitor and reset arcs,** which forfeits decidability results.
- **State-space explosion** with many tokens or colors. Use invariants, reduction, symmetry, unfoldings, or compositional decomposition.
- **Semantic mismatch across tools** (firing semantics: interleaving versus step; single-server versus infinite-server timing; race versus preselection policies), so behavior may vary between implementations.
- **Mixing model and controller.** Keep the plant model, specification, and supervisor as distinct nets to permit synthesis.
- **Ambiguity between "safe" (1-bounded) and "safety property."** These are different concepts.

---

### 11. Modeling and Validation Workflow

1. **Identify** resources, activities, and synchronization constraints.
2. **Model** each process or robot as a small net, then compose through shared places (resource places) or fused transitions.
3. **Check structural properties**: P- and T-invariants, siphons and traps, subclass membership.
4. **Check behavioral properties** on the reachability or coverability graph: boundedness, liveness, deadlock, reversibility.
5. **Add timing or stochastic annotations** for performance analysis.
6. **Synthesize a supervisor** (monitor places, siphon control, or GMEC) if properties fail.
7. **Generate code** (for PLC, ROS node, or embedded runtime) and re-verify against the implemented behavior.
8. **Validate against the physical or simulated system**, checking that the abstraction (for example, instantaneous transitions) is faithful.

```mermaid
flowchart TD
    A[System requirements] --> B[Component nets: robots, machines, parts]
    B --> C[Compose via shared resource places]
    C --> D[Structural analysis: invariants, siphons, traps]
    D --> E[State-space analysis: reachability, model checking]
    E --> F{Properties satisfied?}
    F -- No --> G[Supervisor synthesis: monitor places, deadlock control]
    G --> D
    F -- Yes --> H[Timed or stochastic analysis: cycle time, throughput]
    H --> I[Code generation: PLC, ROS, embedded]
    I --> J[Validation on plant or simulation]
```

---

### 12. Tools

| Tool | Focus |
| --- | --- |
| **CPN Tools** | Colored/hierarchical/timed nets, simulation and state-space analysis |
| **TINA** | Time and P/T nets, model checking, LTL/CTL |
| **LoLA** | Low-level analyzer, structural reduction, model checking |
| **Snoopy / Charlie / Marcie** | Editing and analysis suite (qualitative, stochastic, continuous) |
| **PIPE / PIPE2** | Educational P/T net editor and analyzer |
| **Romeo** | Time Petri nets |
| **GreatSPN** | GSPN and colored variants, performance analysis |
| **Petri Net Plans (PNP)** | Robot behavior specification |
| **ProM, PM4Py** | Workflow nets and process mining |
| **Python libraries** (for example, PM4Py, SNAKES) | Programmatic construction and analysis |

Maintenance status and feature sets of these tools vary and should be checked against current releases.

---

**Conclusion**

Petri nets give a compact, mathematically grounded model for systems where **concurrency, synchronization, and shared resources** dominate. State as a marking vector lets structural methods (state equation, P- and T-invariants, siphons and traps) prove properties without exhaustive enumeration, while reachability and coverability analysis handle the rest. Extensions for time, probability, and data make them applicable to throughput evaluation, supervisory control, multi-robot coordination, and workflow verification. Effective practice pairs modest, well-structured nets with invariant-based reasoning, explicit conflict and fairness policies, and supervisor synthesis for deadlock avoidance, while remaining alert to state explosion and to the loss of decidability caused by powerful arc types.

**Related Topics**

- Supervisory control theory (Ramadge-Wonham) and its Petri net formulations
- Siphon-based deadlock prevention and resource allocation systems (S3PR, S4R classes)
- Max-plus algebra and timed event graphs
- Colored Petri nets and CPN Tools workflows
- Stochastic Petri nets, GSPNs, and CTMC analysis
- Net unfoldings and partial-order verification
- Workflow nets, soundness, and process mining
- GRAFCET and IEC 61131-3 Sequential Function Charts
- Petri Net Plans for multi-robot task specification
- Timed automata and UPPAAL (comparison and translation)
- Hybrid Petri nets for continuous and discrete manufacturing
- Vector addition systems and decidability theory