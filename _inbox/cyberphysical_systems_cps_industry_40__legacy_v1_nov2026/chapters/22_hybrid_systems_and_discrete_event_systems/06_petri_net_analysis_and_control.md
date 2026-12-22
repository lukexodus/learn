## Petri Net Analysis and Control


### Overview

A **Petri net** is a bipartite graphical and mathematical model for concurrent, asynchronous, distributed discrete event systems. It captures **state** (tokens distributed over places), **events** (transition firings), **concurrency**, **synchronization**, **conflict** (choice), and **resource sharing** in a compact form that avoids the explicit state enumeration of automata. **Analysis** establishes behavioral and structural properties (boundedness, liveness, reversibility, deadlock-freedom, invariants). **Control** modifies or supervises the net so that it satisfies specifications such as mutual exclusion, resource limits, and deadlock-free operation.

In Cyber-Physical Systems (CPS) and Industry 4.0, Petri nets are used for:

- Flexible manufacturing systems (FMS), shared machines, buffers, and robots
- AGV and shared-track traffic management with deadlock avoidance
- PLC sequential logic (GRAFCET/SFC is closely related to Petri nets; IEC 61131-3 SFC semantics are net-like)
- Workflow nets for MES/ERP processes and process mining of event logs
- Performance evaluation (throughput, cycle time) with timed and stochastic nets
- Hybrid and continuous extensions for fluid-like flows (batch plants, logistics)
- Digital twin discrete layers and cyber-physical security analysis

**Key Points**

- State is **distributed** (marking) rather than a single global state, so models grow additively with components rather than multiplicatively.
- Many properties are checked **structurally** (linear algebra, graph theory) without enumerating the reachability set.
- Basic reachability is decidable but has very high complexity (EXPSPACE-hard); extensions with inhibitor arcs or unrestricted priorities are Turing-equivalent, which makes most questions undecidable.
- Control is often implemented by **adding monitor (control) places**, which keeps the closed loop a Petri net.

---

### Formal Definition

#### Place/Transition (P/T) Net

$$N=(P,T,\text{Pre},\text{Post},M_0)$$

- $P$: finite set of places; $T$: finite set of transitions; $P\cap T=\emptyset$
- $\text{Pre},\text{Post}:P\times T\to\mathbb{N}$: input and output arc weights
- $M:P\to\mathbb{N}$: **marking**; $M_0$: initial marking
- **Incidence matrix** $C=\text{Post}-\text{Pre}\in\mathbb{Z}^{|P|\times|T|}$

Notation: ${}^\bullet t$ is the preset (input places) of $t$; $t^\bullet$ the postset; similarly ${}^\bullet p$, $p^\bullet$ for places.

#### Firing Rule

A transition $t$ is **enabled** at $M$, written $M[t\rangle$, if

$$M\ge\text{Pre}(\cdot,t)$$

Firing $t$ yields

$$M'=M+C(\cdot,t)=M-\text{Pre}(\cdot,t)+\text{Post}(\cdot,t)$$

A firing sequence $\sigma=t_1t_2\cdots t_k$ leads from $M_0$ to $M$, written $M_0[\sigma\rangle M$. The **reachability set** is

$$R(N,M_0)=\{M\mid\exists\sigma,\ M_0[\sigma\rangle M\}$$

#### State Equation

If $M_0[\sigma\rangle M$ and $\mathbf{v}=\vec\sigma$ is the Parikh (firing-count) vector of $\sigma$:

$$M=M_0+C\mathbf{v},\qquad M\ge0,\ \mathbf{v}\ge0$$

This is a **necessary** condition for reachability. The converse fails because of **spurious solutions** (the equation ignores firing order and may be satisfied by an unfireable count vector, for example when it requires a token that a cycle can only produce after consuming it first).

#### Labeled Nets and Languages

Attach an event label to each transition via $\ell:T\to\Sigma\cup\{\varepsilon\}$. The **Petri net language** is the set of label sequences of firable sequences, linking Petri nets to the language-based DES framework. Petri net languages properly include regular languages but are incomparable with context-free languages in general.

---

### Graph Structure and Basic Patterns

| Pattern | Structure | Models |
| --- | --- | --- |
| **Sequence** | $t_1\to p\to t_2$ | Causal ordering |
| **Choice / conflict** | One place feeding several transitions | Nondeterministic or resource-arbitrated choice |
| **Fork (AND-split)** | One transition with multiple output places | Spawning parallel activities |
| **Join (synchronization)** | One transition with multiple input places | Rendezvous |
| **Mutual exclusion** | Shared place with one token | Exclusive resource |
| **Producer/consumer buffer** | Place with capacity complement place | Bounded buffer |
| **Cycle** | Closed path | Repeated operation |

#### Net Subclasses

| Class | Restriction | Properties |
| --- | --- | --- |
| **State machine (SM)** | Each transition has one input and one output place | No concurrency; behaves like an automaton |
| **Marked graph / (timed) event graph (MG)** | Each place has one input and one output transition | No conflict; linear in max-plus algebra when timed |
| **Free-choice (FC)** | If $p\in{}^\bullet t_1\cap{}^\bullet t_2$ then ${}^\bullet t_1={}^\bullet t_2=\{p\}$ ... (conflicts resolved independent of other places) | Liveness characterized by Commoner's theorem (siphon/trap structure) |
| **Extended free-choice (EFC)** | $p^\bullet\cap q^\bullet\ne\emptyset\Rightarrow p^\bullet=q^\bullet$ | Same liveness theorem as FC |
| **Asymmetric choice (AC)** | $p^\bullet\cap q^\bullet\ne\emptyset\Rightarrow p^\bullet\subseteq q^\bullet$ or $q^\bullet\subseteq p^\bullet$ | Models many resource allocation systems |
| **Workflow net** | Single source place, single sink place, every node on a path from source to sink | Soundness checking |
| **S³PR, S⁴PR, ... (RAS classes)** | Resource allocation nets with sequential processes sharing resources | Siphon-based deadlock analysis |

Restricting to a subclass trades expressiveness for stronger analysis results (for example, polynomial-time liveness checks for free-choice nets).

---

### Behavioral Properties

| Property | Definition | Practical meaning |
| --- | --- | --- |
| **Reachability** | $M\in R(N,M_0)$ | Can a (bad or goal) state occur? |
| **Coverability** | $\exists M'\in R(N,M_0)$ with $M'\ge M$ | Does a state at least as rich as $M$ occur? |
| **$k$-boundedness** | $M(p)\le k$ for all $p$ and all $M\in R$ | Finite buffers, finite state space |
| **Safeness** | 1-boundedness | Boolean-like places (flags) |
| **Boundedness** | $k$-bounded for some $k$ | Finite reachability set |
| **Deadlock-freedom** | Every reachable marking enables some transition | No total halt |
| **Transition liveness (L0–L4)** | L0 dead; L1 potentially firable; L2 fires arbitrarily often in some sequence; L3 fires infinitely often in some infinite sequence; L4 live (always eventually firable again) | Graded operability |
| **Live net** | All transitions L4 | Strong "no local deadlock" guarantee |
| **Reversibility** | $M_0\in R(N,M)$ for all $M\in R(N,M_0)$ | System can always return home (cyclic operation) |
| **Home state** | A marking reachable from every reachable marking | Recovery point |
| **Persistence** | An enabled transition stays enabled until fired (unless it fires) | No conflict |
| **Fairness** | No transition is starved | Scheduling guarantees |
| **Soundness (workflow nets)** | Always possible to reach the final marking, with no tokens left behind and no dead transitions | Process correctness |

**Liveness implies deadlock-freedom, but not conversely**: a net may avoid total deadlock while some part of it is dead (partial deadlock).

---

### Analysis Methods

#### 1. Reachability and Coverability Graphs

- **Reachability graph**: nodes are markings, edges are firings. Finite iff the net is bounded; exponential or worse in the number of places/tokens (state-space explosion).
- **Karp–Miller coverability tree**: handles unbounded nets by introducing the symbol $\omega$ (arbitrarily many tokens) when a marking strictly covers an ancestor marking. It decides **boundedness** and **coverability**, but does not preserve exact reachability or liveness information in general.



```
Karp–Miller sketch:
  root ← M0
  for each unprocessed node M:
      if M equals an ancestor node: mark as old; continue
      for each enabled t:
          M' ← M + C(·,t)
          for each ancestor A of M' on the path with A ≤ M' and A ≠ M':
              set M'(p) ← ω for each p with A(p) < M'(p)
          add M' as child of M
```

Reachability itself is decidable (Mayr, Kosaraju), with known complexity lower bounds of EXPSPACE; it is not primitive-recursive-bounded in general in the most recent results (reachability for general Petri nets is Ackermann-complete, a result established in recent years).

#### 2. Invariant Analysis (Linear Algebra)

**P-invariants (place invariants).** A nonzero vector $y\in\mathbb{Z}^{|P|}$ (typically nonnegative) such that

$$y^\top C=0\quad\Rightarrow\quad y^\top M=y^\top M_0\ \ \forall M\in R(N,M_0)$$

Interpretation: a weighted token count is conserved, corresponding to resource conservation. A net **covered by positive P-invariants** (every place in the support of some nonnegative invariant) is **structurally bounded**.

**T-invariants (transition invariants).** A nonzero $x\in\mathbb{Z}^{|T|}$, $x\ge0$, with

$$Cx=0$$

Firing counts $x$ (if realizable by an actual firing sequence) return the net to its starting marking. T-invariants characterize **cyclic behavior** and are a necessary condition for reversibility and liveness of bounded nets (a live bounded net is covered by T-invariants).

**Computation.** Minimal-support semi-positive invariants are computed by the **Farkas algorithm** (or Martinez–Silva), which may produce exponentially many minimal invariants in the worst case.

**Using invariants for verification.** To show a marking $M$ is unreachable, find $y\ge0$ such that $y^\top C=0$ and $y^\top M\ne y^\top M_0$ (or a marking-inequality version via LP). This is cheap but one-sided: failure to find a witness proves nothing.

#### 3. Siphons and Traps

- **Siphon**: $S\subseteq P$, $S\ne\emptyset$, with ${}^\bullet S\subseteq S^\bullet$. Once a siphon has no tokens, it remains token-free forever, so every transition in $S^\bullet$ becomes dead.
- **Trap**: $Q\subseteq P$, $Q\neq\emptyset$, with $Q^\bullet\subseteq{}^\bullet Q$. Once a trap holds a token, it always holds at least one.
- A siphon is **minimal** if it contains no other siphon; the **strict** siphon $S$ has ${}^\bullet S\subset S^\bullet$.

**Commoner's theorem (free-choice nets).** A free-choice net is live iff every siphon contains an initially marked trap. For extended free-choice nets, the same holds. For general nets, "every siphon contains a marked trap" is **necessary** for liveness in many classes (with extra conditions), not sufficient.

**Deadlock in resource allocation systems.** For well-structured classes such as S³PR, a marking is a (partial or total) deadlock only if some siphon (a *resource-induced* one) is emptied; hence liveness enforcement reduces to keeping every (minimal) siphon sufficiently marked.

Siphon enumeration is worst-case exponential. Typical computational approaches: MIP formulations (find an emptiable siphon given a marking), ILP-based "max-siphon" detection, and structural reduction.

#### 4. Structural Analysis and Reduction

- **Structural boundedness**: bounded for every initial marking (equivalent to existence of $y>0$ with $y^\top C\le0$).
- **Structural liveness**: live for some initial marking.
- **Reduction rules** (fusion of series places/transitions, elimination of self-loop places, parallel places/transitions) that preserve liveness, boundedness, and safeness reduce model size before analysis.
- **Unfoldings and stubborn sets/partial-order reduction**: avoid exploring equivalent interleavings of concurrent transitions.
- **Symbolic methods**: decision diagrams (BDD/MDD) encode reachable sets for bounded nets.
- **SAT/SMT and ILP-based checks**: bounded model checking and state-equation-based relaxations to prove or refute properties without full enumeration.

#### 5. Temporal-Logic Model Checking

LTL and CTL properties of bounded nets are verified using tools that explore the reachability graph or its reduced forms (for example, with partial-order reduction), for example:

- Safety: $\square\neg(p_{\text{robot\_in\_zone}}\wedge p_{\text{human\_in\_zone}})$
- Liveness: $\square(p_{\text{request}}\rightarrow\Diamond\,p_{\text{served}})$

---

### Worked Example: Two Processes Sharing Two Resources (Deadlock)

Two sequential processes $A$ and $B$ each need resources $R_1$ and $R_2$. $A$ acquires $R_1$ then $R_2$; $B$ acquires $R_2$ then $R_1$.

```mermaid
flowchart LR
    A0((A idle)) --> tA1[A takes R1]
    tA1 --> A1((A holds R1))
    A1 --> tA2[A takes R2]
    tA2 --> A2((A holds R1,R2))
    A2 --> tA3[A releases both]
    tA3 --> A0
    B0((B idle)) --> tB1[B takes R2]
    tB1 --> B1((B holds R2))
    B1 --> tB2[B takes R1]
    tB2 --> B2((B holds R1,R2))
    B2 --> tB3[B releases both]
    tB3 --> B0
    R1((R1 free)) --> tA1
    R1 --> tB2
    R2((R2 free)) --> tA2
    R2 --> tB1
    tA3 --> R1
    tA3 --> R2
    tB3 --> R1
    tB3 --> R2
```

**Deadlock.** If $A$ fires `A takes R1` and $B$ fires `B takes R2`, then both $R_1$ and $R_2$ are empty, $A$ waits for $R_2$ and $B$ waits for $R_1$: **circular wait**. The set $S=\{R_1,R_2,A_1,B_1\}$ (the "resource-induced siphon" combining the two resource places and the places where each process holds one resource) becomes empty, so transitions `A takes R2` and `B takes R1` are dead.

**Control.** A monitor place $p_c$ enforces the constraint that at most one of the processes may hold a first resource at a time:

$$M(A_1)+M(B_1)\le1$$

i.e., $\ell=e_{A_1}+e_{B_1}$, $b=1$. The monitor has incidence $C_c=-\ell^\top C$ and initial marking $M_0(p_c)=b-\ell^\top M_0=1$. After adding it, the siphon $S$ stays marked, and the controlled net is live. This is a (conservative, not maximally permissive) liveness-enforcing supervisor; it removes the circular-wait reachable markings at the cost of also forbidding some safe interleavings.

**Example (Python: state equation, P-invariants, and reachability exploration)**

```python
import numpy as np
from collections import deque
from itertools import product
import sympy as sp

# Places: A0, A1, A2, B0, B1, B2, R1, R2
P = ["A0","A1","A2","B0","B1","B2","R1","R2"]
T = ["tA1","tA2","tA3","tB1","tB2","tB3"]

Pre = np.zeros((len(P), len(T)), dtype=int)
Post = np.zeros((len(P), len(T)), dtype=int)
def idx(name): return P.index(name)

# A: A0 -tA1-> A1 (takes R1); A1 -tA2-> A2 (takes R2); A2 -tA3-> A0 (releases both)
Pre[idx("A0"),0]=1; Pre[idx("R1"),0]=1; Post[idx("A1"),0]=1
Pre[idx("A1"),1]=1; Pre[idx("R2"),1]=1; Post[idx("A2"),1]=1
Pre[idx("A2"),2]=1; Post[idx("A0"),2]=1; Post[idx("R1"),2]=1; Post[idx("R2"),2]=1
# B: B0 -tB1-> B1 (takes R2); B1 -tB2-> B2 (takes R1); B2 -tB3-> B0
Pre[idx("B0"),3]=1; Pre[idx("R2"),3]=1; Post[idx("B1"),3]=1
Pre[idx("B1"),4]=1; Pre[idx("R1"),4]=1; Post[idx("B2"),4]=1
Pre[idx("B2"),5]=1; Post[idx("B0"),5]=1; Post[idx("R1"),5]=1; Post[idx("R2"),5]=1

C = Post - Pre
M0 = np.zeros(len(P), dtype=int)
for p in ["A0","B0","R1","R2"]: M0[idx(p)] = 1

# --- P-invariants: integer basis of the left null space of C ---
ns = sp.Matrix(C.T).nullspace()
print("P-invariant basis vectors (over places", P, "):")
for v in ns:
    v = v * sp.ilcm(*[term.q for term in v])
    print(list(v))

# --- Reachability exploration and deadlock detection (bounded net) ---
def enabled(M):
    return [j for j in range(len(T)) if np.all(M >= Pre[:, j])]

seen = {tuple(M0)}
queue = deque([M0])
deadlocks = []
while queue:
    M = queue.popleft()
    en = enabled(M)
    if not en:
        deadlocks.append(M.copy())
    for j in en:
        Mn = M + C[:, j]
        if tuple(Mn) not in seen:
            seen.add(tuple(Mn)); queue.append(Mn)

print("Reachable markings:", len(seen))
print("Deadlock markings:")
for d in deadlocks:
    print({P[i]: int(d[i]) for i in range(len(P)) if d[i]})

# --- Add monitor place enforcing M(A1)+M(B1) <= 1 ---
ell = np.zeros(len(P), dtype=int); ell[idx("A1")] = 1; ell[idx("B1")] = 1
b = 1
Cc = -ell @ C                      # incidence row of monitor place
Pre_c = np.maximum(-Cc, 0); Post_c = np.maximum(Cc, 0)
Pre2 = np.vstack([Pre, Pre_c]); Post2 = np.vstack([Post, Post_c])
C2 = Post2 - Pre2
M02 = np.append(M0, b - ell @ M0)

def explore(Pre_, C_, M0_):
    seen = {tuple(M0_)}; q = deque([M0_]); dl = []
    while q:
        M = q.popleft()
        en = [j for j in range(Pre_.shape[1]) if np.all(M >= Pre_[:, j])]
        if not en: dl.append(M.copy())
        for j in en:
            Mn = M + C_[:, j]
            if tuple(Mn) not in seen:
                seen.add(tuple(Mn)); q.append(Mn)
    return len(seen), dl

n2, dl2 = explore(Pre2, C2, M02)
print("Controlled net: reachable =", n2, "| deadlocks =", len(dl2))
```

**Output**

Qualitative expectation (exact counts depend on the encoding; behavior may vary):

- The P-invariant basis includes weighted sums expressing conservation of each process token (for example $M(A_0)+M(A_1)+M(A_2)=1$) and resource conservation (for example $M(R_1)+M(A_1)+M(A_2)+M(B_2)=1$).
- The uncontrolled net has a small finite reachability set and at least one deadlock marking: $A_1$ and $B_1$ marked with $R_1$ and $R_2$ empty.
- The controlled net reports zero deadlock markings, at the cost of excluding the interleaving where both processes hold their first resource simultaneously.

---

### Control of Petri Nets

#### Specification by Linear Constraints (GMEC)

A **Generalized Mutual Exclusion Constraint** is

$$\ell^\top M\le b,\qquad \ell\in\mathbb{Z}^{|P|},\ b\in\mathbb{Z}$$

Typical uses: mutual exclusion on a shared resource, limited buffer, maximum number of vehicles in a zone, a weighted token budget.

#### Monitor (Control) Places

Add a place $p_c$ with

$$C_c=-\ell^\top C,\qquad M_0(p_c)=b-\ell^\top M_0$$

Then $\ell^\top M+M(p_c)=b$ is a P-invariant of the controlled net, so the constraint is enforced for all reachable markings. Properties:

- **Compact**: one place per constraint, no enumeration of the reachability set.
- **Maximally permissive** if all transitions are controllable and the constraint is the only requirement (the monitor only blocks firings that would violate the constraint).
- **Closed**: the supervisor is itself a net, so analysis tools apply directly to the closed loop.

#### Uncontrollable and Unobservable Transitions

If some transitions $T_{uc}\subseteq T$ cannot be disabled, a monitor place cannot block them. The constraint must be **transformed** into an admissible one. With $C_{uc}$ the incidence columns of $T_{uc}$, a sufficient condition for the monitor to be implementable is

$$\ell^\top C_{uc}\le0$$

(uncontrollable transitions never increase $\ell^\top M$). If this fails, one derives a stricter constraint $\ell'^\top M\le b'$ that accounts for the uncontrollable transitions (**Giua–DiCesare–Silva** and related transformation methods), at the price of some conservatism. For unobservable transitions the monitor cannot track their effect, and extra conditions apply.

#### Siphon-Based Liveness Enforcement

For resource allocation systems prone to circular wait:

1. **Compute (minimal) siphons**; identify those that can be emptied.
2. **Add a monitor** for each such siphon $S$ with a place invariant enforcing $\sum_{p\in S}M(p)\ge1$, i.e., the siphon always keeps a token.
3. **Iterate**: monitors can themselves introduce new siphons, so repeat until no emptiable siphon remains (**iterative siphon control**).
4. Alternatively, derive **deadlock prevention policies** (Ezpeleta–Colom–Martínez, Li–Zhou, Uzam) via ILP for a one-shot computation of control places for **maximally permissive** (optimal) or near-optimal behavior.

**Deadlock handling strategies.**

| Strategy | Idea | Trade-off |
| --- | --- | --- |
| **Prevention** | Static net-structure control (monitor places) | Offline, possibly conservative; runtime-free |
| **Avoidance** | Online check of whether a firing leads to an unsafe state (generalizes the Banker's algorithm) | Maximally permissive possible; online computation |
| **Detection and recovery** | Allow deadlock and resolve it afterward | Needs recovery actions (preemption, rollback) |
| **Ignore** | Accept the risk | Rarely acceptable in automation |

#### Supervisory Control of Net Languages

Language-based supervision (**Ramadge–Wonham theory applied to labeled nets**) works when the plant language is regular (bounded net). For unbounded nets, controllability can be checked structurally for restricted classes. Methods include:

- **Reachability-graph synthesis** (build the finite graph, apply automaton synthesis, then recover a net via **region theory** / **theory of regions**, which synthesizes a net from a transition system).
- **Region-based supervisor synthesis**, producing a compact net supervisor with monitor places from the automaton-level supervisor.
- **Integer linear programming** over place invariants to compute **optimal monitor sets**.

#### Control of Timed and Stochastic Nets

- **Timed event graphs** are controlled in the **max-plus** algebra: the dynamics $x(k+1)=A\otimes x(k)\oplus B\otimes u(k)$, with the cycle time $\lambda$ equal to the maximum cycle mean and the throughput $1/\lambda$.
- **Residuation theory** supplies the **latest** input schedule meeting a deadline specification (just-in-time control).
- **Stochastic Petri nets** (exponential delays) map onto CTMCs; $\pi Q=0$, $\pi\mathbf{1}=1$ yields steady-state probabilities and throughput.

---

### Extensions of Petri Nets

| Extension | Feature | Impact |
| --- | --- | --- |
| **Timed Petri nets** | Delays on places or transitions | Performance and real-time analysis |
| **Time Petri nets** | Firing intervals $[\text{eft},\text{lft}]$ on transitions | Real-time verification via state class graphs |
| **Stochastic Petri nets (SPN, GSPN)** | Exponential (and immediate) transitions | CTMC-based performance evaluation |
| **Colored Petri nets (CPN)** | Typed tokens, guards, arc expressions | Compact models of large systems (CPN Tools) |
| **Inhibitor arcs** | Transition enabled only if a place is empty | Zero-testing; Turing-equivalent power |
| **Priorities** | Higher-priority transitions preempt | Turing-equivalent with inhibitors; analysis harder |
| **Hybrid / continuous Petri nets** | Continuous token flow, rates | Fluid approximations of large discrete systems |
| **Interpreted nets (IPN, control interpreted)** | Inputs/outputs bound to sensors/actuators | PLC implementation |
| **Workflow nets** | Single source and sink | Business-process soundness |
| **Object / nested nets** | Tokens are nets | Multi-agent and mobile systems |

---

### Tools

| Tool | Capabilities |
| --- | --- |
| **TINA** | Reachability, state class graphs for time Petri nets, LTL model checking |
| **PIPE, PIPE2** | Editing and structural/behavioral analysis of P/T and GSPN |
| **CPN Tools** | Colored Petri net modeling, simulation, state-space analysis |
| **Snoopy / Charlie / Marcie** | Multiple net classes, invariants, symbolic analysis |
| **LoLA** | Explicit and stubborn-set-reduced state space verification |
| **Tapaal** | Timed-arc Petri nets, verification with reductions |
| **Romeo** | Time Petri nets and scheduling analysis |
| **PNML framework / PNML standard (ISO/IEC 15909)** | Interchange format |
| **ProM / PM4Py** | Process mining: discovering and checking workflow nets from event logs |
| **Supremica / CIF / libFAUDES** | Automaton-level supervisory synthesis for nets with finite state spaces |
| **PNSimulator, Visual Object Net++** | Simulation and hybrid nets |

[Unverified] Tool availability, maintenance status, and feature sets change; consult each project's current documentation.

---

### Implementation in Industrial Automation

- **Net-to-code translation**: Interpreted Petri nets can be translated to IEC 61131-3 Ladder, Structured Text, or SFC. A common pattern stores the marking in Boolean or integer variables, evaluates enabling conditions with sensor inputs, and fires transitions in a deterministic order within a scan cycle.
- **GRAFCET/SFC**: Steps correspond to places; transitions carry receptivity conditions; a GRAFCET step is typically a safe place, so many SFC programs are safe (1-bounded) nets.
- **Scan-cycle semantics**: Decide whether one or several transitions may fire per scan, and define the priority among conflicting transitions; otherwise behavior differs from the abstract net.
- **Control places as variables**: A monitor place becomes a counter variable `Mc` initialized to $b-\ell^\top M_0$, decremented or incremented when guarded transitions fire.



```
(* Structured Text sketch: transition tA1 guarded by a monitor place *)
IF (A0 > 0) AND (R1 > 0) AND (Mc > 0) AND cmd_A_start THEN
    A0 := A0 - 1;  R1 := R1 - 1;  A1 := A1 + 1;
    Mc := Mc - 1;                (* monitor consumes token *)
END_IF;
IF (A1 > 0) AND (R2 > 0) THEN    (* tA2: A takes R2, releases monitor token *)
    A1 := A1 - 1;  R2 := R2 - 1;  A2 := A2 + 1;
    Mc := Mc + 1;
END_IF;
```

- **Verification before deployment**: Check boundedness, liveness, and the safety constraints on the net, then test the generated code against a plant simulation (software-in-the-loop, then hardware-in-the-loop). Correctness of the net does not guarantee correctness of the translation or of real timing.

---

### Illustration: Place/Transition Net with a Monitor Place

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Petri Net with Monitor Place pc (svg_diagram)</text>

<circle cx="90" cy="130" r="22" fill="#fff" stroke="#1f77b4" stroke-width="2" />
<circle cx="90" cy="130" r="4" fill="#1f77b4" />
<text x="90" y="170" text-anchor="middle">p0 (idle)</text>
<rect x="150" y="112" width="12" height="36" fill="#333" />
<text x="156" y="105" text-anchor="middle">t1</text>
<circle cx="240" cy="130" r="22" fill="#fff" stroke="#1f77b4" stroke-width="2" />
<text x="240" y="170" text-anchor="middle">p1 (busy)</text>
<rect x="330" y="112" width="12" height="36" fill="#333" />
<text x="336" y="105" text-anchor="middle">t2</text>

<circle cx="240" cy="60" r="22" fill="#fdf1dc" stroke="#ff7f0e" stroke-width="2" />
<circle cx="240" cy="60" r="4" fill="#ff7f0e" />
<text x="240" y="30" text-anchor="middle" fill="#ff7f0e">pc (monitor)</text>

<line x1="112" y1="130" x2="150" y2="130" stroke="#444" stroke-width="2" />
<line x1="162" y1="130" x2="218" y2="130" stroke="#444" stroke-width="2" />
<line x1="262" y1="130" x2="330" y2="130" stroke="#444" stroke-width="2" />

<path d="M 342 130 C 380 200, 60 210, 80 152" fill="none" stroke="#444" stroke-width="2" />

<path d="M 222 70 C 180 90, 160 100, 156 112" fill="none" stroke="#ff7f0e" stroke-width="2" />
<path d="M 336 112 C 330 90, 290 70, 262 62" fill="none" stroke="#ff7f0e" stroke-width="2" />
<text x="440" y="70" fill="#555">Constraint: M(p1) + M(pc) = b</text>
<text x="440" y="90" fill="#555">pc consumed by t1, returned by t2</text>
<text x="440" y="110" fill="#555">(enforces M(p1) &lt;= b)</text>
</svg>

---

### Workflow for Petri Net Modeling, Analysis, and Control

```mermaid
flowchart TD
    A[Identify processes, resources, events] --> B[Build P/T net per component]
    B --> C[Compose via shared places or fused transitions]
    C --> D[Structural analysis: invariants, siphons, traps]
    D --> E{Bounded and small enough?}
    E -- Yes --> F[Reachability graph and model checking]
    E -- No --> G[Coverability tree, reductions, ILP or SAT relaxations]
    F --> H{Spec violated or deadlock?}
    G --> H
    H -- No --> I[Generate code, validate with simulation]
    H -- Yes --> J[Write specification as GMEC or siphon constraints]
    J --> K[Add monitor places or avoidance policy]
    K --> L[Re-verify: liveness, boundedness, permissiveness]
    L --> H
```

---

### Industry 4.0 Application Contexts

- **Flexible manufacturing and robotic cells**: Resource-allocation nets with S³PR-style structure; siphon-based monitors give deadlock-free routing and machine sharing, and iterative control reduces conservatism.
- **AGV and warehouse traffic**: Track segments and intersections as resource places; capacity constraints as GMEC; avoidance policies handle online routing.
- **PLC logic and GRAFCET**: Interpreted nets provide a verifiable intermediate model between specifications and IEC 61131-3 code.
- **MES/ERP workflows**: Workflow-net soundness for order-processing, quality-release, and maintenance workflows; process mining discovers nets from OPC UA/MES event logs and checks conformance.
- **Throughput and cycle-time analysis**: Timed event graphs with max-plus eigenvalue analysis for production lines; stochastic nets for buffer sizing and availability.
- **Reconfigurable manufacturing**: Modular net composition with automatic regeneration of monitors when modules are added.
- **Hybrid/continuous nets**: Fluid approximations for large logistics or batch-process systems where token counts are large.
- **Safety and security**: Interlock verification, and analysis of attack effects on net-based control logic (for example, forged sensor events that fire transitions).
- **Digital twins**: Net models run alongside the plant for runtime monitoring and conformance checking against observed events.

---

### Common Pitfalls

- **Treating the state equation as sufficient**: It is only necessary; spurious solutions can falsely suggest reachability.
- **Confusing deadlock-freedom with liveness**: A net may avoid total deadlock while parts of it are permanently dead.
- **State-space explosion**: Reachability analysis of large nets is intractable; use structural methods, reductions, symbolic or partial-order techniques.
- **Unbounded places in practice**: An unintended source transition or missing capacity place makes the net unbounded, invalidating finite-state assumptions.
- **Siphon controllers that create new siphons**: Adding monitors can introduce new deadlock structures; iterate and re-verify.
- **Over-conservative control**: Simple monitor-place policies can forbid safe behavior; compare with maximally permissive or avoidance-based policies if throughput matters.
- **Ignoring uncontrollable transitions**: A monitor that must block an uncontrollable transition is not implementable; transform the constraint or add actuation.
- **Subclass assumptions**: Applying free-choice theorems (such as Commoner's) to nets that are not free-choice gives invalid conclusions.
- **Translation gaps**: Scan-cycle ordering, simultaneous transitions, and sensor debouncing differ from idealized firing semantics.
- **Using inhibitor arcs or priorities casually**: They raise expressive power but make many properties undecidable and weaken invariant-based analysis.
- **Mis-specified initial marking**: Boundedness, liveness, and reachability are marking-dependent; check structural properties separately from behavioral ones.

---

### Design Checklist

1. Define places (states, resources, buffers) and transitions (events); mark controllable and uncontrollable transitions.
2. Build component nets and compose them; apply reduction rules that preserve the properties of interest.
3. Compute P- and T-invariants; confirm resource conservation, structural boundedness, and cyclic behavior.
4. Identify siphons and traps; check whether any siphon can be emptied (deadlock risk).
5. For small bounded nets, build the reachability graph and verify LTL/CTL properties; for large nets, use reductions, symbolic, or ILP/SAT-based checks.
6. Express requirements as GMEC or siphon constraints; compute monitor places; check admissibility with uncontrollable transitions.
7. Re-verify the controlled net (liveness, boundedness, permissiveness) and compare against maximally permissive or avoidance alternatives.
8. Add timing or stochastic structure where throughput, cycle time, or deadlines matter.
9. Generate PLC code with an explicit scan-cycle firing policy; validate through simulation and hardware-in-the-loop.
10. Maintain the net with the plant and re-run analysis after every configuration change.

---

**Conclusion**

Petri net analysis combines graph-theoretic, linear-algebraic, and state-space methods to establish boundedness, liveness, reversibility, and deadlock-freedom, while Petri net control enforces specifications through monitor places, siphon-based liveness enforcement, avoidance policies, and language-based supervisory synthesis. Subclasses such as marked graphs and free-choice nets admit efficient analysis, resource allocation systems admit siphon-based deadlock control, and timed or stochastic extensions support performance evaluation in the max-plus and CTMC settings. In CPS and Industry 4.0, these tools support correct-by-construction logic for manufacturing cells, AGV traffic, PLC sequencing, and workflow analysis. Guarantees hold relative to the model and its firing semantics, so validation against real scan-cycle behavior and timing remains essential. Tool capabilities, complexity in practice, and results vary with net structure and implementation.

**Next Steps**

- Extend the two-process, two-resource example to three processes and compute minimal siphons with an ILP or MIP formulation.
- Compare a one-shot monitor-place controller with an online deadlock-avoidance policy in terms of reachable states and throughput.
- Model a timed event graph of a three-station line and compute cycle time with max-plus algebra.
- Translate a safe interpreted Petri net to IEC 61131-3 Structured Text and test conflicting-transition priority handling.
- Use process mining to discover a workflow net from a synthetic MES log and check soundness.

**Related Topics**

- Discrete Event System Theory
- Supervisory Control Theory
- Siphons, Traps, and Commoner's Theorem
- Resource Allocation Systems and Deadlock Prevention
- Timed Event Graphs and Max-Plus Algebra
- Stochastic and Generalized Stochastic Petri Nets
- Colored Petri Nets
- Time Petri Nets and State Class Graphs
- Hybrid and Continuous Petri Nets
- Workflow Nets and Process Mining
- Theory of Regions and Net Synthesis
- GRAFCET, SFC, and PLC Code Generation
- Model Checking with LTL and CTL