## Model Checking (SPIN, NuSMV, UPPAAL, TLA+)


### Overview

Model checking is an automated technique that exhaustively explores the reachable behaviors of a formal model $M$ and decides whether $M\models\varphi$ for a specification $\varphi$ written in a temporal logic. If the property fails, the checker returns a **counterexample**, a concrete execution that violates $\varphi$, which can be replayed, debugged, and turned into a regression test.

Four tools represent four different modeling worlds:

| Tool | Modeling paradigm | Primary strength |
| --- | --- | --- |
| **SPIN** | Concurrent processes and message channels (Promela) | Protocols, concurrency, deadlocks, LTL |
| **NuSMV / nuXmv** | Synchronous or asynchronous finite-state machines (SMV language) | Hardware-like control logic, mode logic, CTL and LTL, symbolic checking |
| **UPPAAL** | Networks of timed automata with real-valued clocks | Real-time deadlines, timeouts, schedulability |
| **TLA+** | Mathematical specification of state machines (sets, functions, actions) | Distributed algorithms, design-level protocols, refinement |

**Key Points**

- Model checking verifies a **model**, not the code. The result is only as trustworthy as the model's fidelity to the real system and the correctness of the property.
- The central obstacle is **state-space explosion**. Every tool is a different bundle of countermeasures: partial-order reduction, bitstate hashing, BDDs, SAT/SMT, zones, symmetry, and abstraction.
- Safety properties ("bad things never happen") reduce to reachability. Liveness properties ("good things eventually happen") need cycle detection and usually **fairness assumptions**.
- A passing result on a small finite instance (for example two robots and two tasks) is strong evidence for design bugs but not a proof for all sizes. Parameterized proofs need theorem proving (for example TLAPS) or cutoff arguments.
- A counterexample is the most valuable output. Always inspect it and decide whether it is a design bug, a modeling error, or a missing environment assumption.

### Foundations

#### The model-checking problem

A **Kripke structure** $M=(S,S_0,R,L)$ has states $S$, initial states $S_0$, a total transition relation $R\subseteq S\times S$, and a labeling $L:S\to 2^{AP}$ giving the atomic propositions true in each state. The problem is to decide:

$$M\models\varphi$$

Two temporal logics appear throughout this topic:

- **Linear Temporal Logic (LTL)** states properties of every individual infinite execution using operators $X$ (next), $F$ (eventually), $G$ (always), and $U$ (until). $M\models\varphi$ holds if all paths from initial states satisfy $\varphi$.
- **Computation Tree Logic (CTL)** states properties of the tree of all executions using path quantifiers $A$ (all paths) and $E$ (some path) paired with temporal operators, as in $AG\,EF\,\text{home}$ ("from every reachable state the robot can still get home").

Timed extensions (TCTL, UPPAAL's query fragment) and TLA's temporal formulas are covered in their own sections.

#### Safety, liveness, and counterexamples

| Class | Violation witness | Checking reduces to |
| --- | --- | --- |
| Safety (invariant, assertion) | Finite path to a bad state | Reachability search |
| Liveness (response, termination) | Infinite lasso: prefix plus a cycle | Accepting-cycle detection (nested DFS, SCC search) |

Liveness checks frequently report spurious counterexamples in which one process or the environment is never scheduled. **Fairness constraints** (weak fairness: continuously enabled actions eventually fire; strong fairness: infinitely often enabled actions fire infinitely often) rule these out. They are assumptions about the environment and the scheduler and must be reviewed like any other requirement.

#### State-space explosion

For $n$ asynchronous processes each with up to $k$ local control states and $m$ shared Boolean variables, the reachable state count can approach:

$$|S|\;\le\;k^{\,n}\cdot 2^{\,m}$$

Explicit storage at $10^8$ states with a 100-byte state vector needs about 10 GB, which is why reduction techniques are central.

| Technique | Idea | Typical tool |
| --- | --- | --- |
| Partial-order reduction (POR) | Explore only one interleaving of independent actions | SPIN, TLC (limited) |
| Bitstate hashing (supertrace) | Store visited states as bits in a hash table, trading completeness for memory | SPIN |
| State compression, minimized automaton | Compress state vectors or store the visited set as a DFA | SPIN |
| BDD-based symbolic checking | Represent state sets as Boolean functions | NuSMV |
| Bounded model checking (BMC), k-induction, IC3/PDR | Reduce to SAT/SMT queries | NuSMV, nuXmv, Apalache |
| Zone abstraction (DBMs) | Represent infinite sets of clock valuations as convex polyhedra | UPPAAL |
| Symmetry reduction | Treat permutations of identical components as equivalent | SPIN (limited), TLC, UPPAAL (symmetry reduction option) |
| Abstraction and CEGAR | Verify a coarser model, refine on spurious counterexamples | Software model checkers |
| Cone of influence | Drop variables irrelevant to the property | NuSMV |

#### Explicit-state versus symbolic algorithms

An **explicit-state** checker enumerates individual states with DFS or BFS and stores each in a hash table. It is on-the-fly (it can stop at the first error) and works well with irregular, data-heavy concurrent models.

A **symbolic** checker manipulates sets of states. With a transition relation $T(s,s')$, the image of a set $Z$ is:

$$\mathrm{Img}(Z)(s')=\exists s.\ Z(s)\wedge T(s,s')$$

The reachable set is the least fixpoint $\mu Z.\ I\cup\mathrm{Img}(Z)$. A CTL formula such as $EG\,p$ is computed as a greatest fixpoint $\nu Z.\ p\cap\mathrm{Pre}(Z)$. BDDs make this efficient for regular, bit-level structures but can blow up for arithmetic.

**Bounded model checking** unrolls the transition relation $k$ steps and asks a SAT/SMT solver whether a violation exists:

$$I(s_0)\;\wedge\;\bigwedge_{i=0}^{k-1}T(s_i,s_{i+1})\;\wedge\;\bigvee_{i=0}^{k}\neg P(s_i)$$

A satisfying assignment is a counterexample of length at most $k$. Plain BMC proves nothing beyond depth $k$ unless combined with k-induction or IC3.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Model Checking Loop (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Model Checking Loop (svg_diagram)</text>
<rect x="20" y="60" width="170" height="70" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="105" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Model M</text>
<text x="105" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Promela / SMV / TA / TLA+</text>
<rect x="20" y="170" width="170" height="70" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="105" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Property φ</text>
<text x="105" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">LTL / CTL / TCTL / TLA</text>
<rect x="290" y="105" width="190" height="90" rx="8" fill="#fff4e0" stroke="#ff7f0e" stroke-width="1.5" />
<text x="385" y="135" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Exploration engine</text>
<text x="385" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">explicit-state, BDD, SAT/SMT,</text>
<text x="385" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">zones, POR, symmetry</text>
<rect x="570" y="50" width="170" height="70" rx="8" fill="#e6f6e6" stroke="#2ca02c" stroke-width="1.5" />
<text x="655" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">M ⊨ φ holds</text>
<text x="655" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">within the model's scope</text>
<rect x="570" y="180" width="170" height="70" rx="8" fill="#fde8e8" stroke="#d62728" stroke-width="1.5" />
<text x="655" y="208" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Counterexample trace</text>
<text x="655" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">replay and diagnose</text>
<line x1="190" y1="95" x2="288" y2="135" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="190" y1="205" x2="288" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="130" x2="568" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="170" x2="568" y2="210" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M655,250 L655,290 L105,290 L105,242" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="380" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">fix design, correct model, or add environment assumption</text>
</svg>

```mermaid
flowchart TD
    A["Requirement"] --> B["Abstract the system: choose variables, processes, environment"]
    B --> C["Write the model"]
    A --> D["Formalize the property"]
    C --> E["Sanity checks: simulate, deadlock freedom, reachability of key states"]
    D --> E
    E --> F["Run the checker"]
    F --> G{"Result?"}
    G -->|"Property holds"| H["Check vacuity and coverage"]
    G -->|"Counterexample"| I["Replay the trace"]
    G -->|"Out of memory or time"| J["Reduce: abstraction, smaller parameters, symmetry, BMC, bitstate"]
    I --> K{"Real design bug?"}
    K -->|"Yes"| L["Fix design and re-verify"]
    K -->|"No: model flaw"| C
    K -->|"No: missing assumption"| M["Document fairness or environment assumption"]
    J --> F
    L --> F
    M --> D
    H --> N["Record in CI with traceability to the requirement"]
```

### SPIN

SPIN is an explicit-state, on-the-fly model checker for **Promela** (Process Meta Language) models. It supports assertions, deadlock (invalid end state) detection, and LTL via translation to Büchi automata (never claims).

#### Promela essentials

| Construct | Meaning |
| --- | --- |
| `proctype P(...) { ... }` | Process template |
| `active [n] proctype` / `run P()` | Instantiate processes |
| `chan c = [k] of { mtype, byte }` | Channel with capacity $k$ (capacity 0 is a rendezvous) |
| `c ! msg` / `c ? msg` | Send, receive (blocking) |
| `c ?? pattern` | Receive the first matching message anywhere in the buffer |
| `eval(x)` in a receive | Match against the current value of `x` |
| `do :: ... od`, `if :: ... fi` | Guarded nondeterministic loop and choice |
| `atomic { }`, `d_step { }` | Indivisible sequences (`d_step` forbids nondeterminism and blocking inside) |
| `assert(expr)` | Safety check |
| `ltl name { formula }` | Inline LTL property (SPIN 6 and later) |
| `progress`, `accept`, `end` labels | Mark progress cycles, acceptance cycles, valid end states |

Statements in Promela are **executable** or **blocked**. A bare boolean expression blocks until it is true, which is how guards and waits are written. Execution interleaves enabled statements of all processes nondeterministically, and the checker explores all interleavings.

#### Example: Peterson's mutual exclusion

```promela
bool flag[2];
byte turn;
byte critical = 0;

active [2] proctype P() {
    byte me = _pid;
    byte other = 1 - _pid;
again:
    flag[me] = true;
    turn = other;
    (flag[other] == false || turn == me);   /* wait */
    critical++;
    assert(critical == 1);                   /* safety: at most one inside */
    critical--;
    flag[me] = false;
    goto again;
}
```

Removing the `turn = other;` line makes the assertion fail, and SPIN reports an interleaving in which both processes enter the critical section.

#### Example: Two robots sharing a workcell zone via an arbiter

```promela
#define N 2
mtype = { REQ, GRANT, RELEASE };

chan req      = [N] of { mtype, byte };
chan grant[N] = [1] of { mtype };

bool in_zone[N];
bool wants[N];

proctype Arbiter() {
    byte who;
    do
    :: req ? REQ, who ->
         grant[who] ! GRANT;
         req ?? RELEASE, eval(who)       /* wait for the matching release */
    od
}

proctype Robot(byte id) {
    do
    :: wants[id] = true;
       req ! REQ, id;
       grant[id] ? GRANT;
       wants[id] = false;
       in_zone[id] = true;               /* work in the shared cell */
       in_zone[id] = false;
       req ! RELEASE, id
    od
}

init {
    atomic { run Arbiter(); run Robot(0); run Robot(1) }
}

ltl exclusion { [] !(in_zone[0] && in_zone[1]) }
ltl service0  { [] (wants[0] -> <> in_zone[0]) }
```

**Running the checks**

```bash
spin -a robot_zone.pml            # generate verifier source pan.c
gcc -O2 -o pan pan.c              # compile the verifier
./pan -a -N exclusion             # safety property (acceptance-cycle search is valid)
./pan -a -f -N service0           # liveness under weak fairness (-f)
spin -t -p robot_zone.pml         # replay a counterexample trail, if one was written
```

**Output**

Illustrative and abbreviated. Exact layout and counts depend on the SPIN version and settings:



```
Full statespace search for:
        never claim             + (exclusion)
        acceptance   cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)
State-vector ... byte, depth reached ..., errors: 0
```

`errors: 0` means no violation exists in the explored model. `service0` also needs `-f`, because without fairness the checker can report a lasso in which the arbiter or a robot is never scheduled.

**Injecting a bug.** Delete the `req ?? RELEASE, eval(who)` line in the arbiter. The arbiter then grants to both robots without waiting, and `exclusion` fails. SPIN writes a trail file, and `spin -t -p` prints the interleaving that places both robots in the zone.

#### Verification options

| Option | Purpose |
| --- | --- |
| `-DSAFETY` (compile time) | Specialize the verifier for safety-only checking, which is faster and uses less memory |
| `-DBITSTATE` | Hash-compaction by bit array. Fast and memory-light but may miss states, so a clean run is not a proof |
| `-DCOLLAPSE` | Compress state vectors |
| `-DMA=<n>` | Minimized-automaton storage for the visited set |
| `-DNOREDUCE` | Disable partial-order reduction (useful for debugging) |
| `-m<N>` (run time) | Maximum search depth |
| `-w<N>` (run time) | Hash table size as $2^N$ |

Treat these as a starting list and consult `pan -h` for your installed version.

Partial-order reduction is sound only for properties that are insensitive to stuttering, so write LTL without the $X$ operator when POR is enabled. SPIN's `Modex` tool can extract Promela models from C code to narrow the model-to-code gap. [Unverified] Its maintenance status and supported C subset vary by release.

### NuSMV and nuXmv

NuSMV is a symbolic model checker for finite-state systems described in the **SMV** language. It verifies CTL and LTL properties and supports both BDD-based and SAT-based bounded checking. **nuXmv** extends it with SMT-based verification of infinite-state systems (integers and reals), IC3-style algorithms, and further property types.

#### SMV language essentials

| Construct | Meaning |
| --- | --- |
| `MODULE main` | Entry module. Other modules are instantiated like parameterized components |
| `VAR x : boolean;` / `{a,b,c}` / `0..7;` | Finite-domain state variables |
| `ASSIGN init(x) := ...; next(x) := ...;` | Functional style transition definition |
| `INIT`, `TRANS`, `INVAR` | Relational style: initial constraint, transition relation, state invariant |
| Variables with no assignment | Free, nondeterministic inputs |
| `case ... esac` | First-match conditional. Order matters |
| `process` instantiation | Asynchronous composition (the default is synchronous) |
| `FAIRNESS`, `JUSTICE`, `COMPASSION` | Fairness constraints |
| `SPEC`/`CTLSPEC`, `LTLSPEC`, `INVARSPEC` | CTL, LTL, and invariant properties |

#### Example: pick-and-place controller with a safety door

```smv
MODULE main
VAR
  arm          : {home, to_pick, grasp, to_place, release, fault};
  holding      : boolean;
  part_present : boolean;   -- free input: part sensor
  guard_open   : boolean;   -- free input: safety door
ASSIGN
  init(arm)     := home;
  init(holding) := FALSE;

  next(arm) := case
    guard_open                : fault;      -- highest priority
    arm = fault               : home;       -- reached only when the door is closed
    arm = home & part_present : to_pick;
    arm = to_pick             : grasp;
    arm = grasp               : to_place;
    arm = to_place            : release;
    arm = release             : home;
    TRUE                      : arm;
  esac;

  next(holding) := case
    guard_open     : FALSE;
    arm = grasp    : TRUE;
    arm = release  : FALSE;
    arm = fault    : FALSE;
    TRUE           : holding;
  esac;

FAIRNESS !guard_open        -- the door is closed infinitely often

-- Safety: opening the door forces a fault on the next step
LTLSPEC  G (guard_open -> X (arm = fault))
-- Restart discipline: leave the fault state only toward home
LTLSPEC  G (arm = fault -> X (arm = fault | arm = home))
-- State invariant: a part is held only during transport
INVARSPEC holding -> (arm = to_place | arm = release)
-- Recoverability (CTL): home is always reachable
CTLSPEC  AG EF (arm = home)
-- Recurrence: holds only under the fairness constraint above
LTLSPEC  GF (arm = home)
```

**Running the checks**

```bash
NuSMV pickplace.smv                       # check all specs, BDD-based
NuSMV -dynamic pickplace.smv              # enable dynamic BDD variable reordering
NuSMV -bmc -bmc_length 30 pickplace.smv   # bounded model checking up to depth 30
NuSMV -int pickplace.smv                  # interactive shell
# inside the shell: go; check_ltlspec; check_ctlspec; check_invar; show_traces
```

Without `FAIRNESS !guard_open`, `GF (arm = home)` has a counterexample in which the door stays open forever. This is correct behavior for an unconstrained environment, and it shows that the recurrence property depends on an environment assumption.

**Injecting a bug.** Move the `arm = to_place : release;` line above `guard_open : fault;`. The first LTL property then fails.

**Output**

Illustrative and abbreviated:



```
-- specification G (guard_open -> X arm = fault)  is false
-- as demonstrated by the following execution sequence
Trace Type: Counterexample
-> State: 1.1 <-  arm = home      guard_open = FALSE  part_present = TRUE ...
-> State: 1.2 <-  arm = to_pick   ...
-> State: 1.3 <-  arm = grasp     ...
-> State: 1.4 <-  arm = to_place  guard_open = TRUE ...
-> State: 1.5 <-  arm = release   ...
```

In the trace, the door opens while the arm is in `to_place`, and the controller continues to `release` instead of faulting.

#### nuXmv additions

- Infinite-domain variables (`integer`, `real`) and SMT-based engines, activated with `go_msat`.
- IC3/PDR-based invariant checking and k-induction, commonly `check_invar_ic3`. [Unverified] Command names and options vary across nuXmv versions, so consult the user manual for yours.
- Support for real-time and hybrid abstractions through its input extensions. Capabilities depend on the release.

**Modeling guidance.** Leave environment inputs unconstrained and add constraints only when they reflect real assumptions. Prefer `INVARSPEC` for pure invariants because it uses specialized, faster algorithms. Keep variable domains small, and use cone-of-influence reduction (`-coi`) for large models.

### UPPAAL

UPPAAL verifies **networks of timed automata**: finite automata extended with real-valued clocks that advance uniformly. It targets properties about real time, such as deadlines, timeouts, and response times.

#### Timed automata

A timed automaton is a tuple $(L,l_0,C,\Sigma,E,I)$:

- $L$ is a set of locations and $l_0$ is the initial location.
- $C$ is a set of clocks.
- $\Sigma$ is a set of synchronization actions (channels).
- $E\subseteq L\times G(C)\times\Sigma\times 2^{C}\times L$ is a set of edges carrying a guard $g$, an action, and a set of clocks to reset.
- $I:L\to G(C)$ assigns an invariant to each location. A location may be occupied only while its invariant holds, so it forces the system to leave in time.

Guards and invariants compare clocks with constants, as in $x\le 5$ or $x\ge 2$. Reachability for timed automata is PSPACE-complete (Alur and Dill). Because time is dense, the checker does not enumerate clock values. It manipulates **zones**: convex sets of clock valuations represented by **difference bound matrices (DBMs)** whose entries encode constraints $x_i-x_j\prec c$ with $\prec\in\{<,\le\}$. Extrapolation based on the largest constant in the model keeps the number of zones finite.

#### Modeling features

| Feature | Meaning |
| --- | --- |
| `chan c;` | Binary synchronization: one sender `c!` pairs with one receiver `c?` |
| `broadcast chan c;` | One sender, all enabled receivers participate; the sender never blocks |
| `urgent chan c;` | Synchronization must happen with no delay once enabled |
| Urgent location | Time cannot pass |
| Committed location | Time cannot pass and the next transition must leave a committed location |
| Select, templates with parameters | Compact instantiation of many similar components |
| C-like declarations | Integers, arrays, functions, structs |

#### Query language

UPPAAL's verifier supports a restricted TCTL fragment with no nesting of path formulas:

| Query | Meaning |
| --- | --- |
| `A[] p` | Invariantly $p$ (safety) |
| `E<> p` | Possibly $p$ (reachability) |
| `E[] p` | Potentially always $p$ |
| `A<> p` | Eventually $p$ on all paths |
| `p --> q` | Whenever $p$ holds, $q$ eventually holds (leads-to) |
| `A[] not deadlock` | No reachable deadlock |

#### Example: emergency-stop deadline

Four templates form a closed system. Global declarations:

```c
clock g;                         // optional global observer clock
chan estop, brake_cmd;
broadcast chan stopped;          // both Controller and Environment listen
const int C_MAX    = 1;          // controller must issue the command within 1 ms
const int D_MIN    = 2;          // brake actuation delay bounds (ms)
const int D_MAX    = 4;
const int DEADLINE = 10;         // end-to-end requirement (ms)
```

| Template | Locations and clock usage | Edges |
| --- | --- | --- |
| **Environment** (local `clock z;`) | `Run`, `Sent`, `Done` | `Run→Sent`: `estop!`, reset `z = 0`. `Sent→Done`: `stopped?` |
| **Controller** (local `clock x;`) | `Idle`, `Cmd` with invariant `x <= C_MAX`, `Wait` | `Idle→Cmd`: `estop?`, reset `x = 0`. `Cmd→Wait`: `brake_cmd!`. `Wait→Idle`: `stopped?` |
| **Brake** (local `clock y;`) | `Idle`, `Braking` with invariant `y <= D_MAX` | `Idle→Braking`: `brake_cmd?`, reset `y = 0`. `Braking→Idle`: guard `y >= D_MIN`, `stopped!` |

The worst-case end-to-end latency is $C_{max}+D_{max}=1+4=5$ ms, well within the 10 ms deadline.

**Queries**



```
A[] not deadlock
E<> Environment.Done
Environment.Sent --> Environment.Done
A[] (Environment.Sent imply Environment.z <= DEADLINE)
```

**Running the checks**

```bash
verifyta estop.xml estop.q          # command-line verifier on model and query files
verifyta -t 2 estop.xml estop.q     # request a fastest diagnostic trace on failure
```

[Unverified] Trace-option semantics and the output wording vary by UPPAAL version, so check `verifyta -h`.

**Output**

For this model, all four queries are reported as satisfied. If `D_MAX` is changed to 10, the worst-case latency becomes 11 ms and the fourth query is reported as not satisfied. The diagnostic trace (a delay of 1 ms in `Cmd`, followed by a 10 ms delay in `Braking`) can be loaded into the simulator, which makes the timing violation concrete.

#### Beyond exhaustive verification

- **UPPAAL SMC** performs statistical model checking with stochastic semantics, answering queries like `Pr[<=100](<> Environment.Done)` with confidence bounds. It scales to models too large or too stochastic for exhaustive search, but gives statistical evidence, not proof.
- **UPPAAL Stratego** synthesizes and evaluates control strategies over timed games with cost and stochastic aspects. **TIGA** solves timed games with reachability and safety objectives, and **CORA** performs cost-optimal reachability. [Unverified] Availability and licensing of these variants differ by release, so confirm on the vendor site.

**Modeling guidance.** Model the environment with explicit timing assumptions, such as sensor period and jitter, as UPPAAL automata. Use committed locations for atomic multi-step actions, and keep clock constants small, since the zone graph grows with clock count and constant magnitude. [Inference] Fewer clocks usually yield the largest scalability gains.

### TLA+

TLA+ is a specification language based on set theory and the Temporal Logic of Actions. It describes a system as a state machine over mathematical variables and verifies properties with the **TLC** explicit-state model checker, the **Apalache** symbolic model checker, or the **TLAPS** proof system. It is widely used for distributed and concurrent algorithms, where it checks designs before implementation.

#### Core concepts

A specification has the canonical form:

$$Spec\;\triangleq\;Init\;\wedge\;\Box[Next]_{vars}\;\wedge\;Fairness$$

- $Init$ is a state predicate describing initial states.
- $Next$ is an **action**: a predicate over unprimed (current) and primed (next-state) variables.
- $[Next]_{vars}\equiv Next\vee(vars'=vars)$ allows **stuttering** steps. This is what makes refinement possible, because a lower-level step that changes nothing at the abstract level appears as a stutter.
- Weak fairness is $WF_{vars}(A)\equiv\Diamond\Box\,\mathrm{ENABLED}\langle A\rangle_{vars}\Rightarrow\Box\Diamond\langle A\rangle_{vars}$.

Typical properties are **invariants** (`Inv` checked in every reachable state), **temporal properties** (for example `<>done`), and **refinement** claims (`Impl => Abstract!Spec`).

| Construct | Meaning |
| --- | --- |
| `x' = e` | Next-state value of `x` |
| `UNCHANGED \<\<x, y\>\>` | Both variables keep their values |
| `[f EXCEPT ![k] = v]` | Function update (`@` refers to the old value) |
| `\E r \in S : P` / `\A` | Quantifiers, used for nondeterministic choice and global conditions |
| `SUBSET S`, `[S -> T]` | Power set and function space, used in type invariants |
| `CHOOSE x \in S : P` | Deterministic selection |
| `ENABLED A` | Whether action `A` has any successor from the current state |

#### Example: robots claiming tasks with crash recovery

```tla
---- MODULE TaskClaim ----
EXTENDS FiniteSets

CONSTANTS Robots, Tasks
NoOwner == "none"
ASSUME NoOwner \notin Robots

VARIABLES owner, alive, ranBy, done
vars == \<\<owner, alive, ranBy, done\>\>

TypeOK ==
  /\ owner \in [Tasks -> Robots \cup {NoOwner}]
  /\ alive \in [Robots -> BOOLEAN]
  /\ ranBy \in [Tasks -> SUBSET Robots]
  /\ done  \in [Tasks -> BOOLEAN]

Init ==
  /\ owner = [t \in Tasks |-> NoOwner]
  /\ alive = [r \in Robots |-> TRUE]
  /\ ranBy = [t \in Tasks |-> {}]
  /\ done  = [t \in Tasks |-> FALSE]

Claim(r, t) ==
  /\ alive[r] /\ owner[t] = NoOwner /\ ~done[t]
  /\ owner' = [owner EXCEPT ![t] = r]
  /\ UNCHANGED \<\<alive, ranBy, done\>\>

Execute(r, t) ==
  /\ alive[r] /\ owner[t] = r /\ r \notin ranBy[t]
  /\ ranBy' = [ranBy EXCEPT ![t] = @ \cup {r}]
  /\ UNCHANGED \<\<owner, alive, done\>\>

Complete(r, t) ==
  /\ alive[r] /\ owner[t] = r /\ r \in ranBy[t]
  /\ done' = [done EXCEPT ![t] = TRUE]
  /\ UNCHANGED \<\<owner, alive, ranBy\>\>

Crash(r) ==                        \* at least one robot always survives
  /\ alive[r]
  /\ Cardinality({x \in Robots : alive[x]}) > 1
  /\ alive' = [alive EXCEPT ![r] = FALSE]
  /\ UNCHANGED \<\<owner, ranBy, done\>\>

Reclaim(t) ==                      \* a failure detector frees a dead robot's task
  /\ owner[t] # NoOwner
  /\ ~alive[owner[t]]
  /\ ~done[t]
  /\ owner' = [owner EXCEPT ![t] = NoOwner]
  /\ UNCHANGED \<\<alive, ranBy, done\>\>

Next ==
  \/ \E r \in Robots, t \in Tasks :
        (Claim(r, t) \/ Execute(r, t) \/ Complete(r, t))
  \/ \E r \in Robots : Crash(r)
  \/ \E t \in Tasks : Reclaim(t)

Fairness ==
  /\ \A r \in Robots, t \in Tasks :
        WF_vars(Claim(r, t)) /\ WF_vars(Execute(r, t)) /\ WF_vars(Complete(r, t))
  /\ \A t \in Tasks : WF_vars(Reclaim(t))

Spec == Init /\ [][Next]_vars /\ Fairness

AtMostOneExecutor == \A t \in Tasks : Cardinality(ranBy[t]) <= 1
Liveness          == \A t \in Tasks : <>done[t]
====
```

**TLC configuration (`TaskClaim.cfg`)**



```
SPECIFICATION Spec
CONSTANTS
    r1 = r1
    r2 = r2
    t1 = t1
    t2 = t2
    Robots = {r1, r2}
    Tasks  = {t1, t2}
INVARIANT TypeOK
INVARIANT AtMostOneExecutor
CHECK_DEADLOCK FALSE
```

`CHECK_DEADLOCK FALSE` is needed because once every task is done no action is enabled, and TLC would otherwise report that terminal state as a deadlock. The `r1 = r1` lines declare model values, and the exact config syntax can differ slightly between TLC versions and the Toolbox. Add `PROPERTY Liveness` in a separate run so safety and liveness results are not mixed.

```bash
java -cp tla2tools.jar tlc2.TLC -config TaskClaim.cfg -workers auto TaskClaim.tla
```

**Output**

Illustrative and abbreviated:



```
Error: Invariant AtMostOneExecutor is violated.
State 1: <Initial predicate>
State 2: <Claim(r1, t1)>      owner = (t1 :> r1 ...)
State 3: <Execute(r1, t1)>    ranBy = (t1 :> {r1} ...)
State 4: <Crash(r1)>          alive = (r1 :> FALSE @@ r2 :> TRUE)
State 5: <Reclaim(t1)>        owner = (t1 :> "none" ...)
State 6: <Claim(r2, t1)>
State 7: <Execute(r2, t1)>    ranBy = (t1 :> {r1, r2} ...)
```

The violated invariant exposes a real design flaw. A robot can execute a task, crash before marking it complete, and then a second robot executes it again, so the protocol provides **at-least-once** semantics, not at-most-once. Typical remedies are idempotent task execution, fencing tokens or leases, and committing execution and completion atomically in one transaction. Re-model the chosen remedy and re-run TLC to confirm.

With `AtMostOneExecutor` removed, the `Liveness` property is expected to hold under the stated fairness and the at-least-one-survivor assumption [Inference]. Confirm with TLC, because liveness results are sensitive to how fairness is stated.

#### Example: PlusCal and a lost-update race

PlusCal is an algorithm-style notation that translates to TLA+. This classic race has two workers performing a non-atomic increment:

```tla
---- MODULE Counter ----
EXTENDS Naturals, TLC
CONSTANT N

(* --algorithm Counter
variables x = 0;

process w \in 1..N
variables tmp = 0;
begin
  Read:  tmp := x;
  Write: x := tmp + 1;
end process;
end algorithm; *)

\* BEGIN TRANSLATION (generated by the PlusCal translator)
\* END TRANSLATION

Correct == (\A self \in 1..N : pc[self] = "Done") => x = N
====
```

With `N = 2`, TLC finds the interleaving Read(1), Read(2), Write(1), Write(2), which ends with `x = 1` and violates `Correct`. Merging the two labels into one atomic step removes the bug.

#### Tooling

| Tool | Role |
| --- | --- |
| **TLC** | Explicit-state checker with multi-threaded search, invariants, temporal properties, simulation mode |
| **Apalache** | Symbolic checker using SMT. Typically needs type annotations in comments, and checks invariants up to a bounded length, for example `apalache-mc check --inv=AtMostOneExecutor TaskClaim.tla` |
| **TLAPS** | Proof assistant for machine-checked proofs, including parameterized (unbounded) results |
| **TLA+ Toolbox / VS Code extension** | Editors, model setup, trace exploration |

**Caveats**

- Symmetry sets reduce the state space but, per the TLC documentation, can make liveness checking unsound, so use them for safety checks only.
- TLC's cost grows with the number of distinct states. Keep constants tiny (two or three robots and tasks) and use state constraints to bound counters.
- A TLA+ spec verifies the **design**. Connecting it to code requires separate techniques such as conformance testing or trace validation. [Inference] Teams that log implementation traces and replay them against the spec tend to catch drift earlier than those that do not.

### Comparison and Selection

| Criterion | SPIN | NuSMV / nuXmv | UPPAAL | TLA+ (TLC / Apalache) |
| --- | --- | --- | --- | --- |
| Input language | Promela | SMV | Timed automata (GUI plus XML) | TLA+ / PlusCal |
| Time model | Untimed (interleaving) | Untimed (nuXmv has real-time extensions) | Dense real time | Untimed (time can be modeled as a variable) |
| Property logic | LTL, assertions | CTL, LTL, invariants | TCTL fragment | Invariants, temporal formulas, refinement |
| Core algorithm | Explicit-state, nested DFS, POR | BDDs, SAT/SMT BMC, IC3 | Zone-based symbolic reachability | Explicit-state (TLC), SMT (Apalache) |
| Data handling | Bounded integers, arrays, channels | Finite domains (nuXmv adds integers and reals) | Bounded integers plus clocks | Rich: sets, functions, sequences, records |
| Strongest at | Concurrency and message passing | Mode logic and hardware-like control | Deadlines, timeouts, latency | Distributed protocols, consensus, recovery |
| Main limitation | State explosion with large data | BDD blow-up with arithmetic | Clock and constant growth | Small finite instances only |

#### Mapping to robotics and automation

| Verification question | Suggested tool |
| --- | --- |
| Can two robots ever occupy a shared zone simultaneously? | SPIN or UPPAAL |
| Does a pick-and-place state machine always fall into a safe state when the door opens? | NuSMV |
| Does an emergency-stop chain meet a millisecond deadline? | UPPAAL |
| Does a fleet manager reassign tasks correctly under robot crashes and message loss? | TLA+ |
| Do ROS node handshakes (publish/subscribe, service calls) deadlock? | SPIN |
| Is a PLC-style interlock logic free of conflicting outputs? | NuSMV / nuXmv |

#### Common pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Over-constrained environment | Property passes because bad inputs were excluded | Document each assumption and model the environment as nondeterministic by default |
| Vacuous satisfaction | An implication passes because its antecedent is unreachable | Check that antecedents are reachable (`E<>`, `EF`, or a witness run) |
| Model-code gap | The model is verified, but the code differs | Review the mapping, test conformance, and monitor at runtime |
| Missing fairness | Spurious lassos for liveness properties | State explicit fairness and review it |
| Unbounded counters and queues | State space is infinite or huge | Bound them deliberately and justify the bound |
| Bitstate or BMC treated as proof | Missed errors beyond the explored space | Report the coverage limits with the result |
| Trusting a pass without a negative test | The property may be unfalsifiable | Inject a known bug and confirm the checker catches it |

### Integrating Model Checking into Engineering Practice

1. **Choose the abstraction level first.** Model only the behavior that the property depends on. Everything else becomes nondeterminism.
2. **Sanity-check the model.** Simulate it, verify absence of deadlock, and check that key states are reachable before trusting any property result.
3. **Version models and properties with the code.** Link each property to a requirement ID.
4. **Run checks in CI.** The script below parses logs because verifier exit codes are inconsistent across tools and versions. [Unverified] Output strings may change between releases.

```bash
#!/usr/bin/env bash
set -euo pipefail

fail() { echo "FAILED: $1"; exit 1; }

# SPIN
spin -a models/robot_zone.pml && gcc -O2 -o pan pan.c
./pan -a -N exclusion | tee spin_exclusion.log
grep -q "errors: 0" spin_exclusion.log || fail "SPIN exclusion"

# NuSMV
NuSMV models/pickplace.smv | tee nusmv.log
if grep -q "is false" nusmv.log; then fail "NuSMV"; fi

# UPPAAL
verifyta models/estop.xml models/estop.q | tee uppaal.log
if grep -qi "NOT satisfied" uppaal.log; then fail "UPPAAL"; fi

# TLC
java -cp tla2tools.jar tlc2.TLC -config models/TaskClaim.cfg \
     -workers auto models/TaskClaim.tla | tee tlc.log
if grep -q "Error:" tlc.log; then fail "TLC"; fi
```

5. **Keep a library of known-bad mutants.** A mutant that the checker should reject proves that the property has teeth and guards against accidental weakening.
6. **Treat counterexamples as assets.** Convert them to simulator scenarios or hardware-in-the-loop test cases.

**Conclusion**

SPIN, NuSMV/nuXmv, UPPAAL, and TLA+ occupy complementary niches: SPIN for message-passing concurrency, NuSMV for symbolic analysis of finite-state control logic, UPPAAL for dense-time deadlines, and TLA+ for distributed-system design. All four turn a model and a temporal property into either a verified result within the model's scope or a counterexample trace. The practical value comes from disciplined modeling: a deliberately chosen abstraction, explicit environment and fairness assumptions, vacuity checks, injected-bug validation, and a plan for connecting verified models back to the implementation.

**Related Topics**

- Partial-order reduction theory and ample sets
- BDD variable ordering and symbolic reachability
- IC3/PDR, k-induction, and SMT-based model checking
- Counterexample-guided abstraction refinement (CEGAR) and software model checkers (CBMC, CPAchecker)
- Probabilistic model checking with PRISM and Storm (PCTL)
- Hybrid-systems verification and reachability tools (SpaceEx, Flow*, dReach)
- Timed CTL, hybrid automata, and statistical model checking
- Refinement proofs and TLAPS
- Trace validation and conformance checking between specs and implementations
- Runtime verification as a complement to design-time model checking
- Assume-guarantee reasoning and compositional verification
- Model extraction from C and ROS 2 code (Modex and related tooling)