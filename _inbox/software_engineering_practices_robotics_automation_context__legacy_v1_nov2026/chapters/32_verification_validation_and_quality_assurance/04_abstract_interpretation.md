## Abstract Interpretation


### Purpose and Scope

**Abstract interpretation** is a theory of sound approximation of program semantics, introduced by Patrick and Radhia Cousot in the late 1970s. It provides a mathematical framework for computing, in finite time, a *superset* of the behaviors a program can exhibit, so that properties such as "this array index is always in bounds" or "this divisor is never zero" can be *proved* for all possible executions, or flagged as possibly violated.

It is the foundation of sound static analyzers used on safety-critical embedded software: tools that prove the absence of run-time errors (overflow, out-of-bounds access, division by zero, invalid dereference, uninitialized reads) in flight controllers, motor-control firmware, robot-arm controllers, and PLC-style cyclic code. Exhaustive proof is valuable in robotics and automation because many faults occur only for rare sensor values, rare mode transitions, or rare interleavings that testing seldom reaches.

| Approach | What it establishes | Typical limitation |
| --- | --- | --- |
| Testing | Behavior on the executed inputs | Cannot cover the whole input space |
| Bug-finding static analysis (pattern, bounded symbolic execution) | Defects along explored paths | Missed defects, no proof of absence |
| **Abstract interpretation** | Sound over-approximation: absence of the checked error class for *all* executions (under stated assumptions), or an unresolved alarm | False alarms from imprecision |
| Model checking | Exhaustive exploration of a finite (or abstracted) state space | State explosion |
| Deductive verification | Full functional correctness via proof | Needs annotations and expert effort |

**Key Points**

- Abstract interpretation computes a *sound over-approximation* of the set of reachable program states. Soundness means no real behavior is missing from the result.
- Because it over-approximates, it can report **false alarms**: warnings for behaviors that cannot actually happen. It never produces false negatives for the properties and assumptions it covers.
- Precision and cost are controlled by the choice of **abstract domain** (intervals, octagons, polyhedra, and others), and by how loops, calls, and control flow are handled.
- Termination is enforced by **widening**, and lost precision is partly recovered by **narrowing** and domain refinements.
- Soundness is relative to the analyzer's *assumptions*: the modeled language semantics, target data model, environment constraints, and the absence of bugs in the tool itself. Document and review them.
- Industrial tools differ in what they are sound about, which language subsets they support, and which edition and configuration their claims apply to. Verify against vendor documentation for the release in use.

### Intuition: The Rule of Signs

A classic illustration abstracts integers into their signs. The abstract values are $\{\bot, -, 0, +, \top\}$, where $\bot$ means "no value" (unreachable) and $\top$ means "any integer".

Concrete multiplication $3 \times (-4) = -12$ becomes abstract multiplication $+ \times - = -$. The abstract computation is finite and cheap, and its result describes every concrete result whose operands had those signs.

Abstract addition loses precision: $+ + - = \top$, since the sum of a positive and a negative number can have any sign. The analysis is still sound, because $\top$ includes every possibility, but it cannot prove properties such as "the result is non-zero".

```python
# Toy sign domain
BOT, NEG, ZERO, POS, TOP = "bot", "-", "0", "+", "top"


def abs_of(n: int) -> str:
    return NEG if n < 0 else ZERO if n == 0 else POS


def join(a: str, b: str) -> str:
    if a == b or b == BOT:
        return a
    if a == BOT:
        return b
    return TOP


def abs_add(a: str, b: str) -> str:
    if BOT in (a, b):
        return BOT
    if a == ZERO:
        return b
    if b == ZERO:
        return a
    if a == b and a in (NEG, POS):
        return a
    return TOP


def abs_mul(a: str, b: str) -> str:
    if BOT in (a, b):
        return BOT
    if ZERO in (a, b):
        return ZERO
    if TOP in (a, b):
        return TOP
    return POS if a == b else NEG


print(abs_mul(POS, NEG))   # '-'
print(abs_add(POS, NEG))   # 'top'  (sound but imprecise)
```

**Output**

```text
-
top
```

### Mathematical Foundations

#### Concrete Semantics and Collecting Semantics

Let a program have a set of states $\Sigma$ (variable valuations plus control location). Its **collecting semantics** assigns to each program point the set of states reachable there. That set is the least fixpoint of a monotone operator:

$$X = \mathrm{lfp}\; F, \qquad F(X) = I \cup \mathrm{post}(X)$$

where $I$ is the set of initial states and $\mathrm{post}$ maps a set of states to the set of states reachable in one step. The lattice is $(\mathcal{P}(\Sigma), \subseteq)$. This fixpoint is generally not computable because $\Sigma$ is huge or infinite.

#### Lattices

A **complete lattice** $(L, \sqsubseteq, \sqcup, \sqcap, \bot, \top)$ is a partially ordered set where every subset has a least upper bound (join) and a greatest lower bound (meet). In abstract interpretation, $\sqsubseteq$ means "is at least as precise as", the join merges information at control-flow merge points, and $\top$ means "no information".

#### Galois Connections

An abstraction is formalized by a pair of functions between the concrete lattice $(C, \sqsubseteq_C)$ and the abstract lattice $(A, \sqsubseteq_A)$:

$$\alpha: C \to A \quad (\text{abstraction}), \qquad \gamma: A \to C \quad (\text{concretization})$$

forming a **Galois connection** when, for all $c \in C$ and $a \in A$:

$$\alpha(c) \sqsubseteq_A a \iff c \sqsubseteq_C \gamma(a)$$

Intuitively, $\gamma(a)$ is the set of concrete states that the abstract element $a$ stands for, and $\alpha(c)$ is the most precise abstract element covering $c$. Many practical domains lack a best abstraction function $\alpha$ (for example polyhedra over certain sets), so analyses are sometimes formulated using only $\gamma$ (a *concretization-based* framework).

**Example: interval abstraction.** For a set of integers $S$,

$$\alpha(S) = [\min S, \max S], \qquad \gamma([l, u]) = \{ x \in \mathbb{Z} \mid l \le x \le u \}$$

so $\alpha(\{2, 5, 9\}) = [2, 9]$, which also covers $3, 4, 6, 7, 8$. This is the source of imprecision.

#### Sound Abstract Transformers

For each concrete operation $f$ (an assignment, a guard, an arithmetic operator), the analyzer defines an abstract counterpart $f^\#$ that is **sound**:

$$\alpha \circ f \sqsubseteq_A f^\# \circ \alpha \qquad\text{equivalently}\qquad f(\gamma(a)) \subseteq \gamma(f^\#(a))$$

The result of the abstract operation must cover every concrete result obtainable from concrete inputs described by $a$. The *best* abstract transformer is $\alpha \circ f \circ \gamma$. It is often too expensive or not computable, so practical transformers are sound but may be coarser.

#### Fixpoint Transfer Theorem

If $F^\#$ is a sound abstraction of $F$, then

$$\mathrm{lfp}\, F \;\sqsubseteq_C\; \gamma\bigl(\mathrm{lfp}\, F^\#\bigr)$$

Computing the abstract fixpoint therefore yields a sound approximation of the concrete reachable states. When the abstract lattice has finite height, Kleene iteration terminates. When it does not (intervals over unbounded integers), **widening** is required.

#### Widening and Narrowing

A **widening operator** $\nabla : A \times A \to A$ satisfies:

1. $a \sqcup b \sqsubseteq a \nabla b$ (it over-approximates the join)
2. Every increasing chain $a_0 \sqsubseteq a_1 \sqsubseteq \dots$ stabilizes after finitely many steps when $a_{i+1}$ is replaced by $a_i \nabla a_{i+1}$

For intervals, the classical widening drops unstable bounds to infinity:

$$[l_1, u_1] \,\nabla\, [l_2, u_2] = [\,l_2 < l_1 ? -\infty : l_1,\;\; u_2 > u_1 ? +\infty : u_1\,]$$

A **narrowing operator** $\Delta$ then refines the post-fixpoint by a bounded number of decreasing iterations, recovering precision lost to widening where guards permit.

**Widening with thresholds** replaces jumps to $\pm\infty$ with jumps to the next value in a finite set of thresholds (for example type limits, constants occurring in the program). This often recovers loop bounds without narrowing.

### Abstract Domains

An **abstract domain** defines the representation of abstract elements, the order, the join, the transformers, and the widening. Domains trade precision against cost.

| Domain | Represents | Typical cost | Captures | Cannot express |
| --- | --- | --- | --- | --- |
| Constants | $x = c$ or unknown | Linear | Constant propagation | Any range |
| Signs | $\{-, 0, +\}$ combinations | Linear | Sign-based facts | Magnitudes |
| Parity / congruences | $x \equiv r \pmod m$ | Linear | Alignment, stride | Ranges |
| **Intervals** | $x \in [l, u]$ | Linear in variables | Bounds on individual variables | Relations between variables |
| Interval with congruences | Range plus stride | Linear | Aligned array indices | Relations between variables |
| **Octagons** | $\pm x \pm y \le c$ | Cubic in variables for closure | Differences and sums of two variables | General linear relations |
| Zones (difference bounds) | $x - y \le c$ | Cubic | Variable differences | Sums |
| **Polyhedra** | General linear inequalities | Worst-case exponential | Arbitrary linear relations | Non-linear relations |
| Linear equalities (affine) | $\sum a_i x_i = c$ | Polynomial | Induction variable relations | Inequalities |
| Symbolic constants / expressions | Symbolic relations | Varies | Relations through unknown constants | Arithmetic reasoning |
| Ellipsoids and other specialized domains | Quadratic invariants | Specialized | Filter stability in digital control | General code |
| Pointer / alias / points-to | Set of possible targets | Varies | Null and aliasing | Numeric bounds |
| Memory and array domains | Abstract memory layout, array summaries | Varies | Bounds across array contents | Exact per-element values for large arrays |
| Floating-point domains | Intervals with rounding semantics | Linear | Floating-point overflow, NaN or infinity exclusion | Exact reasoning without care |

#### Relational versus Non-Relational Domains

**Non-relational** domains (intervals) track each variable independently, so they cannot represent that `x` and `y` are related. **Relational** domains (octagons, polyhedra) track relations between variables, giving more precision at higher cost.

**Example where relations matter**

```c
int x = read_sensor();          // x in [0, 100]
int y = x;                      // y == x
int d = 10 / (y - x + 1);       // y - x + 1 == 1, so the divisor is 1
```

An interval analysis computes $y \in [0,100]$, $x \in [0,100]$, hence $y - x \in [-100, 100]$ and $y - x + 1 \in [-99, 101]$, which contains 0, so it raises a possible division-by-zero alarm. A relational domain records $y = x$, concludes $y - x = 0$, and proves the divisor is $1$.

#### Reduced Products

A **reduced product** combines domains so each refines the other. For example, combining intervals with congruences lets $x \in [0, 10]$ and $x \equiv 0 \pmod 4$ imply $x \in \{0, 4, 8\}$, so the analyzer can tighten the interval to $[0, 8]$. Industrial analyzers commonly use a product of many domains with reduction.

#### Choosing a Domain

| Goal | Reasonable domain choice |
| --- | --- |
| Fast, scalable run-time error screening | Intervals (with congruences) |
| Loop counters tied to array bounds | Intervals with threshold widening, plus octagons for relations |
| Index arithmetic such as `i < n` and `j = i + 1` | Octagons or zones |
| Linear control computations, numeric invariants | Polyhedra on small variable packs |
| Digital filters and controllers | Specialized domains such as ellipsoids, or symbolic domains [Inference: availability depends on the tool] |
| Pointers and dynamic structures | Points-to and shape domains |

Relational domains are typically applied to small **packs** of related variables, not to the whole variable set, to avoid cubic or exponential cost. How packs are chosen (syntactically, by usage patterns) strongly affects both cost and precision.

### Worked Example: Interval Analysis of a Loop

```c
int table[10];
int i = 0;
while (i < 10) {
    table[i] = 0;
    i = i + 1;
}
```

Let $I_h$ be the interval of `i` at the loop head.

1. Entry: $i = 0$, so $I_h^{(0)} = [0, 0]$.
2. After one body execution under guard $i < 10$: $i \in [1, 1]$. Join with entry: $I_h^{(1)} = [0, 1]$.
3. Next iteration: $i \in [1, 2]$. Join: $I_h^{(2)} = [0, 2]$.
4. Without widening, this continues up to $[0, 10]$, taking about 10 iterations. With unbounded loops it never terminates.
5. **Widening** at the loop head: $[0, 1] \nabla [0, 2] = [0, +\infty]$.
6. Check stability: apply the loop body under guard $i < 10$ to $[0, +\infty]$ gives $i \in [0, 9]$ inside the body and $[1, 10]$ after increment. Join with entry gives $[0, 10]$, which is contained in $[0, +\infty]$, so the post-fixpoint is reached.
7. **Narrowing**: re-applying the transfer function to $[0, +\infty]$ yields $[0, 10]$, which is a more precise invariant.

Inside the body, the guard $i < 10$ constrains $i \in [0, 9]$, so `table[i]` is proven within bounds. After the loop the guard $i \ge 10$ combined with $i \le 10$ yields $i = 10$.

The following toy analyzer reproduces this reasoning.

```python
from dataclasses import dataclass
import math

INF = math.inf


@dataclass(frozen=True)
class Itv:
    lo: float
    hi: float

    @staticmethod
    def bottom():
        return Itv(INF, -INF)

    def is_bottom(self):
        return self.lo > self.hi

    def join(self, o):
        if self.is_bottom():
            return o
        if o.is_bottom():
            return self
        return Itv(min(self.lo, o.lo), max(self.hi, o.hi))

    def meet(self, o):
        r = Itv(max(self.lo, o.lo), min(self.hi, o.hi))
        return r if not r.is_bottom() else Itv.bottom()

    def widen(self, new):
        if self.is_bottom():
            return new
        if new.is_bottom():
            return self
        lo = self.lo if new.lo >= self.lo else -INF
        hi = self.hi if new.hi <= self.hi else INF
        return Itv(lo, hi)

    def narrow(self, new):
        if self.is_bottom() or new.is_bottom():
            return Itv.bottom()
        lo = new.lo if self.lo == -INF else self.lo
        hi = new.hi if self.hi == INF else self.hi
        return Itv(lo, hi)

    def add_const(self, c):
        return Itv(self.lo + c, self.hi + c) if not self.is_bottom() else self


def analyze_counter_loop(bound: int):
    """Analyze: i = 0; while (i < bound) { i = i + 1; }"""
    entry = Itv(0, 0)

    def step(head):
        body = head.meet(Itv(-INF, bound - 1))     # guard i < bound
        return entry.join(body.add_const(1))       # back edge joined with entry

    head = entry
    # Widening phase: Kleene iteration with widening
    while True:
        nxt = head.widen(step(head))
        if nxt == head:
            break
        head = nxt
    # Narrowing phase: bounded decreasing iterations
    for _ in range(2):
        head = head.narrow(step(head))

    exit_state = head.meet(Itv(bound, INF))        # guard i >= bound
    return head, exit_state


head, exit_state = analyze_counter_loop(10)
print("loop head:", head)
print("loop exit:", exit_state)
```

**Output**

```text
loop head: Itv(lo=0, hi=10)
loop exit: Itv(lo=10, hi=10)
```

This is a pedagogical sketch for a single variable. Real analyzers handle full programs: pointers, structs, arrays, function calls, floating point, and bit-level operations.

### Analysis Algorithms

#### Forward Dataflow with Abstract States

The analyzer associates an abstract state with each program point and iterates until stable.

```mermaid
flowchart TD
    A["Parse source and build control-flow graph"] --> B["Initialize entry state, all others bottom"]
    B --> C["Pick a program point from the worklist"]
    C --> D["Apply abstract transformer to predecessor states"]
    D --> E["Join incoming states at merge points"]
    E --> F{"Widening point and iteration threshold exceeded?"}
    F -->|"yes"| G["Apply widening against previous state"]
    F -->|"no"| H["Keep joined state"]
    G --> I{"State changed?"}
    H --> I
    I -->|"yes"| J["Add successors to worklist"]
    I -->|"no"| K{"Worklist empty?"}
    J --> K
    K -->|"no"| C
    K -->|"yes"| L["Narrowing passes to refine invariants"]
    L --> M["Check properties: raise alarm if an error state is not excluded"]
```

Widening is applied at selected points (typically loop heads, identified using a weak topological ordering or loop analysis), not everywhere, to preserve precision.

#### Iteration Strategies and Loop Handling

| Technique | Purpose |
| --- | --- |
| Worklist with a good ordering | Reduce the number of re-computations |
| Delayed widening | Run a few precise iterations before widening to retain structure |
| Threshold widening | Use program constants and type limits as stopping points |
| Loop unrolling | Peel the first iterations for precision, at a cost |
| Trace partitioning | Keep separate abstract states for different control paths instead of merging them immediately |
| Narrowing passes | Recover precision after widening |

#### Interprocedural Analysis

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Inlining | Analyze each call in the context of the caller | Most precise, most expensive, bad for deep call chains |
| Function summaries | Compute an input-to-output abstraction once and reuse it | Scalable, less precise |
| Context-sensitive analysis | Distinguish call contexts (call strings or abstract inputs) | Precision grows with context depth, cost too |
| Top-down analysis from `main` | Start from the entry point and propagate calling contexts | Needs a closed program |
| Bottom-up modular analysis | Analyze functions in isolation under assumptions about inputs | Handles libraries and partial code, needs input assumptions |

Recursion and function pointers require extra machinery (call-graph over-approximation, bounded context depth).

#### Disjunctive Reasoning

Joining at merge points can destroy disjunctive information. Consider `if (c) { x = 0; } else { x = 100; }`. Intervals join to $[0, 100]$, losing the fact that $x$ is either $0$ or $100$. **Trace partitioning** and **disjunctive completion** keep both cases separate until it is safe to merge, trading cost for precision.

### Soundness, Precision, and the Alarm Spectrum

#### What Soundness Means in Practice

A sound analysis for a property guarantees: if the analyzer reports no alarm for an operation, then no execution *within the analyzer's modeled assumptions* can violate the property at that operation. This guarantee depends on:

| Dependency | Examples |
| --- | --- |
| Language semantics model | Correct modeling of integer promotion, signed overflow, shifts, aliasing, evaluation order |
| Target model | Pointer size, integer widths, endianness, alignment, floating-point format and rounding mode |
| Environment assumptions | Ranges of volatile reads, input values, hardware register behavior, interrupt activity |
| Scope of checked properties | Which error classes the analyzer actually checks |
| Language coverage | Constructs the analyzer supports or approximates, such as inline assembly or unsupported library calls |
| Tool correctness | Absence of defects in the analyzer implementation |

Some industrial analyzers are sound for a defined set of run-time error classes under documented assumptions, while others mix sound reasoning with heuristics that trade soundness for precision or speed. Treat each tool's soundness claim as specific to a version, configuration, and property set, and confirm in vendor documentation.

#### Four Outcomes per Checked Operation

| Outcome | Meaning | Action |
| --- | --- | --- |
| **Proved safe** | No violating state in the over-approximation | None (evidence for the safety argument) |
| **Definite error** | Every reaching execution violates the property | Fix the defect |
| **Unreachable** | The operation is never executed | Review for dead code or modeling error |
| **Unproven (possible error)** | The over-approximation includes violating states, but they may be spurious | Inspect: real bug, false alarm from imprecision, or an assumption gap |

Unproven results are the central workflow problem. Each must be resolved by (a) fixing a real bug, (b) restructuring the code or adding an explicit check that makes safety provable, (c) refining the analysis configuration or domain, (d) adding or tightening an environment assumption that is justified by the design, or (e) recording a reviewed justification.

Selectivity (the fraction of checks proved safe, definitely failing, or unreachable) is a common summary metric:

$$\text{selectivity} = \frac{N_{\text{proved}} + N_{\text{definite}} + N_{\text{unreachable}}}{N_{\text{checks}}}$$

Selectivity depends on code style, domain choice, and the assumptions given. It is not a defect-detection rate, and a number from one code base does not transfer to another.

#### Sources of False Alarms

| Source | Example | Remedy |
| --- | --- | --- |
| Lost relation between variables | Index and bound related by $i < n$, analyzed with intervals | Relational domain or explicit check |
| Merged control paths | Two branches joined before use | Trace partitioning, restructure code |
| Widening | Loop bounds widened to infinity | Threshold widening, narrowing, explicit loop bounds |
| Missing environment constraints | Input read modeled as any 32-bit value | Document and apply valid ranges |
| Non-linear arithmetic | Product of unknowns | Specialized abstractions or restructure |
| Floating-point effects | Rounding and cancellation | Floating-point-aware domains, bounded input ranges |
| Pointer imprecision | Unknown alias targets | Stricter coding patterns, points-to refinement |
| Unmodeled library code | External call with unknown effects | Stub or model the function |
| Concurrency | Unconstrained interleavings | Describe tasks, interrupts, and critical sections |

### Environment Modeling in Embedded and Robotic Software

Embedded control software reads hardware registers and sensors, which an analyzer cannot see. The environment model is part of the proof.

| Element | Modeling practice |
| --- | --- |
| Sensor inputs | Constrain to the physical or specified range (for example a joint angle in $[-\pi, \pi]$ scaled to counts), as supported by a data sheet or interface specification |
| Volatile registers | Declare possible value ranges, or treat as fully unconstrained when unknown |
| Interrupts and tasks | Model concurrency so shared-data reasoning is sound, and describe critical sections |
| Actuator outputs | Treat as sinks with checks on range and rate |
| Timers and counters | Model wraparound explicitly, since wrap is a frequent source of overflow findings |
| Initialization | Establish a defined starting state, and analyze restart paths |
| Library and HAL calls | Provide stubs with sound effect descriptions (ranges returned, memory modified) |
| Entry points | Analyze each task and interrupt handler, and the initialization routine |

Over-constraining the environment yields false proofs. Under-constraining yields many unproven results. Record each constraint with its justification and its source (data sheet, specification, calibration limit), and review it as part of the safety case.

```c
// Entry-point stub for analysis of a control task (illustrative)
extern int32_t adc_read(uint8_t channel);    // environment function: unknown effect

void analysis_main(void) {
    // Assumption AS-017 (source: ADC datasheet, 12-bit unsigned result):
    //   adc_read returns a value in [0, 4095]
    control_step();
}
```

The way assumptions are expressed (comments, directives, or a stub body with range assertions) depends on the tool. The assumption identifier ties the constraint to a reviewed record.

### Floating-Point and Fixed-Point Reasoning

Control software is arithmetic-heavy, and floating-point semantics complicate sound analysis.

| Issue | Consequence |
| --- | --- |
| Rounding at every operation | Real-number identities do not hold, for example $(a + b) + c \ne a + (b + c)$ in general |
| Overflow to infinity and NaN | Errors that propagate silently through computations |
| Cancellation | Small relative errors become large |
| Compiler and hardware differences | Extended precision, fused multiply-add, and flush-to-zero modes can change results across targets |

A **floating-point interval domain** uses interval bounds with *directed rounding* (round the lower bound down and the upper bound up), so the abstract result covers the rounding of any concrete evaluation under the assumed rounding model. Rounding mode, precision, and fused-operation behavior of the real target must match the tool's model, or soundness claims lose their basis.

For fixed-point or integer arithmetic, the typical checks are signed overflow (undefined in C), unsigned wraparound that is semantically intended but often accidental, shift range, and conversion truncation.

$$\text{overflow possible for } z = x + y \iff x_{\max} + y_{\max} > M_{\max}\ \ \text{or}\ \ x_{\min} + y_{\min} < M_{\min}$$

where $[M_{\min}, M_{\max}]$ is the representable range of the result type. Interval analysis checks exactly this condition on the abstract ranges.

### Specialized Domains for Control Software

Closed-loop controllers and filters create numerical behavior that general domains handle poorly. A digital linear filter such as

$$x_{k+1} = a\,x_k + b\,x_{k-1} + u_k$$

is stable when its poles lie inside the unit circle, but an interval domain cannot prove that $x_k$ stays bounded, because the bound depends on a relation between $x_k$ and $x_{k-1}$. A **quadratic invariant** $\{(x_k, x_{k-1}) \mid \text{quadratic form} \le c\}$ (an ellipsoid) can be an inductive invariant for stable second-order filters, and analysis frameworks have used such domains to prove absence of overflow in large flight-control software. This illustrates a general pattern: domains matched to the algorithms found in the application domain extend what can be proved automatically.

### Concurrency and Interrupts

Sound analysis of concurrent embedded software must account for interleavings of tasks and interrupt handlers.

| Technique | Idea |
| --- | --- |
| Sequentialization of interleavings | Model the system as a nondeterministic scheduler choosing among tasks and interrupts |
| Lock-set and critical-section modeling | Track which locks or interrupt masks protect each shared access |
| Rely/guarantee-style abstractions | Abstract the effect of other threads on shared variables as a set of possible value changes |
| Priority and preemption models | Restrict interleavings using the real-time operating system scheduling policy |

Analyzers that support concurrency typically need the user to declare tasks, interrupt handlers, priorities, shared resources, and protection mechanisms. Missing or wrong configuration leads to unsound results or flood of alarms. Weak memory models and compiler reordering add further subtleties that tools handle to varying degrees [Unverified: depends on the tool and target].

### Relation to Other Verification Techniques

| Technique | Relation to abstract interpretation |
| --- | --- |
| Dataflow analysis | Classical dataflow analyses are instances of abstract interpretation with specific lattices |
| Type systems | Can be viewed as abstract interpretations, with types as abstract values |
| Symbolic execution | Explores paths with concrete-symbolic states and is typically under-approximating, whereas abstract interpretation over-approximates |
| Bounded model checking | Exhaustive up to a depth bound, SAT or SMT based, so a bound limits the claim |
| Predicate abstraction and CEGAR | Abstraction refined iteratively from counterexamples. Also in the abstract interpretation family |
| Deductive verification | User supplies specifications and invariants. Abstract interpretation infers invariants automatically but proves only the properties its domains express |
| Runtime verification | Observes actual executions, so no soundness over unobserved executions |
| Testing | Complementary. Tests validate assumptions of the environment model and cover functional behavior |

Tools in industrial use combine techniques (for example abstract interpretation for run-time error proof plus model checking for functional properties plus testing for behavior), and the combination should be driven by which property needs which strength of evidence.

### Industrial Tools and Frameworks

| Tool | Notes |
| --- | --- |
| Polyspace Code Prover (MathWorks) | Commercial, abstract-interpretation-based proof of absence of run-time errors for C and C++, with a green/red/gray/orange result scheme |
| Astrée (AbsInt) | Commercial sound analyzer developed from academic research, targeting run-time errors in embedded C, widely documented in avionics applications |
| Frama-C with the Eva plugin | Open-source platform (CEA LIST) for C analysis. Eva is a value analysis based on abstract interpretation. Other plugins provide deductive verification (WP) and more |
| IKOS (NASA) | Open-source abstract-interpretation framework for C and C++ built on LLVM |
| Clang Static Analyzer | Not abstract interpretation in the sound sense. It uses path-sensitive symbolic execution as a bug finder |
| CodeContracts static checker (historical, .NET) | Abstract-interpretation-based, no longer maintained |
| aiT, StackAnalyzer (AbsInt) | Use abstract interpretation for worst-case execution time and stack usage bounds on binaries [Unverified: confirm current product scope with the vendor] |
| Infer (Meta) | Uses separation logic with bi-abduction, a related but different formal approach |
| Academic libraries (Apron, PPL, ELINA) | Numeric abstract domain libraries used by research and some production analyzers |

Capabilities, soundness claims, supported language standards, and edition or licensing details vary between versions, so verify against vendor or project documentation before relying on any of them.

#### Example: Frama-C with Eva

```c
// scale.c
#include <stdint.h>

#define N 8
int32_t samples[N];

int32_t average(void) {
    int32_t sum = 0;
    for (int i = 0; i <= N; i++) {      // off-by-one defect
        sum += samples[i];
    }
    return sum / N;
}
```

```bash
frama-c -eva -eva-precision 2 scale.c
```

An Eva run reports an alarm at `samples[i]` for the iteration with `i == 8`, shown as an out-of-bounds read, along with the computed abstract values at program points. Option names, precision scales, and output wording differ across Frama-C releases, so consult the documentation for the installed version.

#### Example: Polyspace-Style Result Interpretation

```c
int32_t gain(int32_t counts, int32_t span) {
    return counts / span;     // division by span
}
```

| Analysis context | Result at the division |
| --- | --- |
| `span` unconstrained (function analyzed without callers) | Orange: divisor may be zero |
| All callers pass $span \in [1, 100]$ | Green for that analyzed context |
| A reachable call passes `0` | Red: definite division by zero |

Adding `if (span == 0) { return 0; }` makes the operation provable regardless of caller assumptions.

### Writing Analyzable Code

Code can be structured so that abstract interpretation proves more, with fewer annotations and false alarms. Many of these practices align with safety coding standards.

| Practice | Why it helps |
| --- | --- |
| Explicit range checks before array access and division | Guards narrow abstract values at the use site |
| Fixed loop bounds and bounded iteration counts | Enable precise or immediate widening |
| Avoid pointer arithmetic where indexing suffices | Reduces pointer imprecision |
| Avoid unbounded recursion and dynamic allocation in control paths | Simplifies analysis and also real-time reasoning |
| Narrow variable scope and use `const` | Fewer interactions, easier packing for relational domains |
| Separate saturating arithmetic into small, clear helpers | Local, provable clamp behavior |
| Avoid dependence on implementation-defined and undefined behavior | Removes semantic ambiguity |
| Keep state machines explicit | Makes control-flow structure analyzable |
| Prefer small functions with well-defined input ranges | Enables summaries and modular analysis |
| Encode physical units and ranges in types or named constants | Documents assumptions for environment modeling |

**Example: restructuring for provability**

```c
// Harder to prove: relation between idx and len is implicit
int32_t get_sample(const int32_t* buf, int32_t idx, int32_t len) {
    return buf[idx];
}

// Easier to prove: explicit guard narrows idx at the access
int32_t get_sample_checked(const int32_t* buf, int32_t idx, int32_t len, int32_t* ok) {
    if (buf != 0 && idx >= 0 && idx < len) {
        *ok = 1;
        return buf[idx];
    }
    *ok = 0;
    return 0;
}
```

The guard turns an undetermined access into a provably safe one under the assumption that `len` describes the actual buffer size. That assumption must hold at call sites, which is itself a checkable property of the callers.

### Implementing a Minimal Abstract Interpreter

The following compact example analyzes straight-line and branching integer code with intervals, to show the structure of an analyzer: abstract states as maps from variables to intervals, transformers per statement, and join at merges.

```python
from dataclasses import dataclass
import math

INF = math.inf


@dataclass(frozen=True)
class Itv:
    lo: float
    hi: float

    def join(self, o):
        return Itv(min(self.lo, o.lo), max(self.hi, o.hi))

    def contains_zero(self):
        return self.lo <= 0 <= self.hi

    def __add__(self, o): return Itv(self.lo + o.lo, self.hi + o.hi)
    def __sub__(self, o): return Itv(self.lo - o.hi, self.hi - o.lo)

    def __mul__(self, o):
        ps = [self.lo * o.lo, self.lo * o.hi, self.hi * o.lo, self.hi * o.hi]
        return Itv(min(ps), max(ps))


def join_env(a: dict, b: dict) -> dict:
    return {k: a[k].join(b[k]) for k in a.keys() & b.keys()}


def eval_expr(e, env):
    kind = e[0]
    if kind == "const":
        return Itv(e[1], e[1])
    if kind == "var":
        return env[e[1]]
    if kind == "add":
        return eval_expr(e[1], env) + eval_expr(e[2], env)
    if kind == "sub":
        return eval_expr(e[1], env) - eval_expr(e[2], env)
    if kind == "mul":
        return eval_expr(e[1], env) * eval_expr(e[2], env)
    raise ValueError(kind)


def run(stmts, env, alarms):
    for s in stmts:
        if s[0] == "assign":
            env = {**env, s[1]: eval_expr(s[2], env)}
        elif s[0] == "div_check":                      # operation "1 / expr"
            d = eval_expr(s[1], env)
            if d == Itv(0, 0):
                alarms.append(f"{s[2]}: definite division by zero")
            elif d.contains_zero():
                alarms.append(f"{s[2]}: possible division by zero, divisor in [{d.lo}, {d.hi}]")
            else:
                alarms.append(f"{s[2]}: safe, divisor in [{d.lo}, {d.hi}]")
        elif s[0] == "if_range":                        # if (var in [lo, hi]) then A else B
            _, var, lo, hi, then_b, else_b = s
            cur = env[var]
            then_env = {**env, var: Itv(max(cur.lo, lo), min(cur.hi, hi))}
            else_env = env                              # sound but coarse refinement of the else branch
            env = join_env(run(then_b, then_env, alarms), run(else_b, else_env, alarms))
    return env


program = [
    ("assign", "x", ("const", 0)),            # placeholder, overwritten below by an input range
]
alarms: list[str] = []
env0 = {"x": Itv(0, 100)}                     # environment assumption: x in [0, 100]
prog = [
    ("assign", "y", ("var", "x")),
    ("div_check", ("add", ("sub", ("var", "y"), ("var", "x")), ("const", 1)), "L1 (y - x + 1)"),
    ("div_check", ("sub", ("var", "x"), ("const", 50)), "L2 (x - 50)"),
    ("div_check", ("add", ("var", "x"), ("const", 1)), "L3 (x + 1)"),
]
run(prog, env0, alarms)
print("\n".join(alarms))
```

**Output**

```text
L1 (y - x + 1): possible division by zero, divisor in [-99, 101]
L2 (x - 50): possible division by zero, divisor in [-50, 50]
L3 (x + 1): safe, divisor in [1, 101]
```

Line L1 is a **false alarm** caused by the non-relational domain: in the concrete semantics $y - x + 1$ is always $1$. L2 is a genuine possible failure (the divisor can be zero when $x = 50$). L3 is proved safe. Replacing the interval environment with a relational domain would eliminate the L1 alarm, which demonstrates the precision-versus-cost trade-off directly. The sketch omits loops, widening, guards on else-branches, pointers, and many other features, so it is not a usable analyzer.

### Applying Abstract Interpretation in a Verification Process

```mermaid
flowchart TD
    A["Select modules and properties: run-time errors, rule compliance"] --> B["Define target model and toolchain settings"]
    B --> C["Define environment: entry points, input ranges, stubs, tasks, interrupts"]
    C --> D["Run analysis on the shipping configuration"]
    D --> E["Classify results: proved, definite, unreachable, unproven"]
    E --> F{"Unproven items?"}
    F -->|"yes"| G["Triage: real bug, restructure code, refine configuration, justify"]
    G --> D
    F -->|"no"| H["Record assumptions, configuration, tool version, results"]
    H --> I["Include in verification evidence and safety argument"]
    I --> J["Re-run after every relevant change"]
```

#### Process Elements

1. **Scope the claim.** State which error classes, modules, and configurations the proof covers.
2. **Fix the target model.** Match data model, endianness, compiler extensions, and floating-point behavior to the real build.
3. **Specify the environment.** List entry points, input ranges, hardware behavior, and concurrency structure, each with a source and an approver.
4. **Analyze the shipping configuration.** Preprocessor settings, optimization-relevant semantics, and generated code should match what is deployed.
5. **Resolve every unproven item** by one of the remedies listed above. Record decisions.
6. **Archive evidence:** tool version, options, assumption register, results database, and review records.
7. **Re-run on change.** A change to code, configuration, or assumptions invalidates prior proofs for affected code, so re-analysis is part of the change process.

**Example: assumption register entry**

```yaml
- id: AS-017
  statement: "adc_read(channel) returns a value in [0, 4095]"
  source: "ADC datasheet, section on output code range"
  applies_to: ["control_step", "sensor_filter"]
  used_by_analysis: "stub adc_read in analysis_main.c"
  approved_by: "software-safety-lead"
  review_trigger: "ADC part change, hardware revision, scaling change"
```

### Metrics and Evidence

| Metric | Meaning | Caution |
| --- | --- | --- |
| Proved fraction (selectivity) | Share of checks resolved without manual review | Depends on assumptions and style, not a quality score by itself |
| Unproven count by category | Remaining manual review work | Compare across versions on the same configuration |
| Definite-error count | Confirmed defects | Should reach zero before release |
| Unreachable code count | Dead code or modeling gaps | Review each case |
| Assumption count and age | Size of the trusted environment model | More assumptions mean more review burden |
| Analysis time and memory | Pipeline feasibility | Affects when deep analysis runs (nightly, release) |
| Alarm reduction after refactoring | Effect of analyzability work | Track per module |

### Tool Qualification and Standards Context

When abstract interpretation results serve as verification evidence in safety-related development, standards typically expect confidence that the tool does not mask defects. Software tool classification schemes in IEC 61508-3, ISO 26262-8, EN 50128, and DO-330 (with DO-333 on formal methods supplements for airborne software) describe how tool impact and error detection capability determine the evidence needed. Vendors of sound analyzers commonly provide qualification material, but scope depends on tool version, configuration, and the claimed use. Applicability and required evidence depend on the standard, edition, integrity level, and certification authority, so confirm with the project's safety assessor.

Formal-methods supplements to some standards explicitly allow formal analysis to replace or reduce certain testing activities if the soundness argument is accepted. Any such credit requires a documented argument that the analysis assumptions hold for the target.

### Limitations

| Limitation | Implication |
| --- | --- |
| Undecidability | No analyzer proves all true properties, so false alarms are unavoidable for sound analysis |
| Over-approximation | Imprecision may require code restructuring or manual justification |
| Scalability | Precision and whole-program analysis can be costly on very large code bases |
| Language coverage | Unsupported constructs (inline assembly, exotic extensions, dynamic code) require stubs or exclusion, and each is an assumption |
| Environment dependence | Proofs hold relative to modeled input ranges and hardware behavior |
| Property scope | Typically run-time error freedom and certain rules, not functional correctness of the control law or physical behavior |
| Target fidelity | Compiler optimizations and hardware behavior may differ from the analyzed semantics, so verify toolchain assumptions [Inference: risk grows when compiler behavior around undefined behavior is not constrained] |
| Concurrency and weak memory | Support varies, and configuration errors can invalidate results |
| Tool defects | Analyzers are software, so qualification evidence and independent checks matter |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating "no alarms" as proof without checking assumptions | False assurance | Review the assumption register and configuration as part of the claim |
| Over-constraining environment inputs to reduce alarms | Unsound proofs | Constrain only with justified, sourced assumptions |
| Mismatch between analyzer target settings and real toolchain | Proofs do not transfer to the binary | Align data model, compiler flags, and floating-point settings |
| Analyzing debug builds only | Release-only paths unchecked | Analyze the shipping configuration |
| Ignoring unproven results as "probably false alarms" | Real defects missed | Resolve each by fix, restructuring, refinement, or justified review |
| Silencing alarms with unreviewed annotations | Hidden defects | Require justification, approval, and traceable references |
| Whole-program analysis of an unclosed program without input assumptions | Alarm flood or unsound proofs | Define entry points and environment stubs |
| Omitting interrupts and tasks from the model | Missed or spurious data-race and shared-state results | Declare concurrency structure |
| Expecting proof of functional correctness | Misunderstanding of scope | Combine with testing, review, and functional verification |
| Using results from an older tool version without re-validation | Unclear qualification status | Treat tool upgrades as controlled changes |
| Reusing proofs after code changes | Stale evidence | Re-run analysis on affected code and record it |
| Comparing selectivity across unlike code bases | Misleading conclusions | Compare only within a consistent configuration |

### Study Checklist

1. Explain the collecting semantics and why its fixpoint is generally uncomputable.
2. Define a Galois connection and give the interval abstraction as an example.
3. State soundness of an abstract transformer and the fixpoint transfer theorem.
4. Compute an interval analysis of a counting loop with widening and narrowing by hand.
5. Distinguish relational from non-relational domains with a concrete false-alarm example.
6. List the four result categories for a checked operation and the remedies for unproven items.
7. Describe the environment assumptions needed to analyze an embedded control task.
8. Explain why floating-point analysis needs directed rounding and a matching target model.
9. Identify code restructurings that improve provability.
10. Describe how soundness claims depend on tool, configuration, and assumptions, and what evidence a safety case needs.

**Conclusion**

Abstract interpretation turns the undecidable problem of program verification into a family of decidable, sound approximations. By computing over-approximating abstract states with carefully chosen domains, widening for termination, and narrowing for recovered precision, it can prove the absence of whole classes of run-time errors for every execution within explicit assumptions, which is a strength that testing and bug-finding analysis cannot match. Its practical use in robotics and automation hinges on faithful target and environment modeling, disciplined resolution of unproven results, code written for analyzability, and a documented assumption register that is reviewed as part of the safety argument. It proves a limited but important set of properties soundly, and it belongs alongside reviews, testing, and functional verification in a layered evidence strategy.

**Related Topics**

- Static analysis tools (clang-tidy, cppcheck, Coverity, Polyspace, SonarQube)
- Lattice theory, fixpoints, and dataflow analysis
- Numeric abstract domains (intervals, octagons, polyhedra) and the Apron library
- Widening and narrowing strategies and trace partitioning
- Frama-C (Eva and WP plugins) and deductive verification
- Floating-point semantics and sound numerical analysis
- Worst-case execution time and stack usage analysis
- Model checking and bounded model checking
- Symbolic execution and its relation to abstract interpretation
- MISRA C and CERT C coding rules and analyzability
- Software tool qualification (IEC 61508, ISO 26262, DO-330, DO-333)
- Assumption management and environment modeling for safety cases