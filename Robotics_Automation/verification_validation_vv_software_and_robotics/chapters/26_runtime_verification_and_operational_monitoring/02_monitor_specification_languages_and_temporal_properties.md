## Monitor Specification Languages and Temporal Properties


### Overview

A **monitor specification language** is a formal notation used to state, precisely and unambiguously, the behavioral property that a runtime monitor must check against an observed execution. A **temporal property** is a property whose truth depends on the *ordering and timing* of events or state changes across a trace, rather than on a single state in isolation. The specification language determines three things at once: what requirements can be expressed, what verdicts a monitor can produce, and what resources (time and memory) the resulting monitor consumes.

In Verification & Validation (V&V) for software and robotics, specification languages serve as the bridge between natural-language requirements ("the arm must stop within 200 ms of a protective stop") and executable checkers (automata, evaluators, stream networks). Requirements traceability, test-oracle generation, simulation regression, and field monitoring can all reuse a single formal specification.

Two refreshers on foundational concepts used throughout this item:

- **Trace:** a sequence of observations (events, or valuations of signals/variables sampled over time) produced by the system under observation. A monitor consumes a finite *prefix* of the trace and emits a *verdict*.
- **Verdict:** the monitor's output for a prefix. In three-valued semantics the domain is $\{\top, \bot, ?\}$ (conclusively satisfied, conclusively violated, inconclusive); in quantitative semantics the verdict is a real number, a *robustness* value whose sign indicates satisfaction.

**Key Points**

- No single language is best: the choice depends on the **data domain** (discrete events vs. real-valued signals vs. parametric data), **time model** (untimed, discrete, dense), and **quantitative needs** (Boolean vs. robustness).
- Expressiveness and monitoring cost trade off: more expressive languages (first-order, context-free, full metric-temporal) generally require more memory and can be harder to monitor within hard real-time bounds.
- Semantics matter as much as syntax: the *same* formula can yield different verdicts under finite-trace, infinite-trace, discrete-time, or continuous-time interpretations.
- Practitioners frequently rely on **specification patterns** (catalogs of common property templates) rather than writing raw temporal logic from scratch, to reduce specification errors.
- A specification is itself an artifact needing validation: a perfectly implemented monitor for a wrong or vacuous property gives false assurance.

---

### Temporal Properties: Fundamental Classification

#### Safety, Liveness, and Their Refinements

Properties are classified by the shape of their violations and satisfactions:

| Class | Informal meaning | Witness on a finite prefix | Example |
| --- | --- | --- | --- |
| **Safety** | "Something bad never happens" | Violation has a finite *bad prefix* | $\mathbf{G}\,\neg\text{collision}$ |
| **Co-safety** (guarantee) | "Something good happens at least once" | Satisfaction has a finite *good prefix* | $\mathbf{F}\,\text{goal}$ |
| **Liveness** | "Something good eventually happens" (always possible to still satisfy) | None for violation | $\mathbf{G}(\text{req} \rightarrow \mathbf{F}\,\text{grant})$ |
| **Persistence** | "Eventually always" | Neither, in general | $\mathbf{F}\mathbf{G}\,\text{stable}$ |
| **Recurrence / fairness** | "Infinitely often" | Neither | $\mathbf{G}\mathbf{F}\,\text{sample}$ |
| **Obligation** | Boolean combination of safety and co-safety | Depends | $(\mathbf{G}\,a) \vee (\mathbf{F}\,b)$ |

This is the safety–progress (Manna–Pnueli) hierarchy, which underlies monitorability analysis.

#### Monitorability

A property is **monitorable** if, from every finite prefix, some finite extension yields a conclusive verdict ($\top$ or $\bot$). Consequences:

- Every safety and co-safety property is monitorable.
- Pure liveness, persistence, and recurrence properties are generally **not** monitorable in the strict sense, because no finite prefix determines their outcome.
- Engineers therefore convert unbounded liveness to **bounded liveness** by adding a deadline, turning it into a safety property: $\mathbf{G}(\text{req} \rightarrow \mathbf{F}_{[0,T]}\,\text{grant})$.

**Example**

"Every request is eventually granted" cannot be conclusively violated by any finite trace. "Every request is granted within 50 ms" can: a request without a grant after 50 ms is a bad prefix.

```mermaid
flowchart TD
    A[Temporal property] --> B{Bad prefix for every violation?}
    B -- yes --> S[Safety: monitorable for violation]
    B -- no --> C{Good prefix for every satisfaction?}
    C -- yes --> CS[Co-safety: monitorable for satisfaction]
    C -- no --> D{Conclusive verdict reachable after any prefix?}
    D -- yes --> M[Monitorable mixed property]
    D -- no --> N[Non-monitorable: add deadline or bound]
    N --> B
```

#### Time Models

| Model | Description | Typical language |
| --- | --- | --- |
| **Untimed / qualitative order** | Only event ordering matters | LTL, regular expressions |
| **Discrete time (step-based)** | Time advances in ticks | LTL with step counting, bounded operators |
| **Timed / real-time (metric)** | Events carry real-valued timestamps | MTL, timed regular expressions, timed automata |
| **Dense-time signals** | Continuous signals sampled or interpolated | STL |
| **Hybrid (event + signal)** | Mix of discrete events and continuous signals | Hybrid extensions of STL, stream languages |

---

### Linear Temporal Logic Family

#### Linear Temporal Logic (LTL)

Syntax over atomic propositions $p \in AP$:

$$\varphi ::= \top \mid p \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \mathbf{X}\,\varphi \mid \varphi_1 \,\mathbf{U}\, \varphi_2$$

Derived operators:

$$\mathbf{F}\,\varphi \equiv \top\,\mathbf{U}\,\varphi, \qquad \mathbf{G}\,\varphi \equiv \neg\mathbf{F}\,\neg\varphi, \qquad \varphi_1 \,\mathbf{R}\, \varphi_2 \equiv \neg(\neg\varphi_1 \,\mathbf{U}\, \neg\varphi_2), \qquad \varphi_1 \,\mathbf{W}\, \varphi_2 \equiv (\varphi_1 \,\mathbf{U}\, \varphi_2) \vee \mathbf{G}\,\varphi_1$$

Semantics on an infinite trace $w = w_0 w_1 w_2 \dots$ (each $w_i \subseteq AP$):

$$w, i \models \mathbf{X}\,\varphi \iff w, i+1 \models \varphi$$



$$w, i \models \varphi_1 \,\mathbf{U}\, \varphi_2 \iff \exists j \ge i:\; w, j \models \varphi_2 \;\wedge\; \forall k \in [i, j):\; w, k \models \varphi_1$$

LTL is defined over *infinite* traces, so runtime monitoring requires an adapted finite-prefix semantics (below).

#### Finite-Prefix Semantics for Monitoring

| Semantics | Verdict domain | Idea |
| --- | --- | --- |
| **LTLf** (finite traces) | $\{\top,\bot\}$ | Interpret formula on a finite word; adds a "strong next" $\mathbf{X}_s$ (requires a next step) and a "weak next" $\mathbf{X}_w$ (true at the last step) |
| **LTL$_3$** | $\{\top,\bot,?\}$ | $\top$/$\bot$ if *all* infinite continuations satisfy/violate the formula; else $?$ |
| **RV-LTL** | $\{\top,\top_p,\bot_p,\bot\}$ | Refines $?$ into "presumably true / presumably false" based on the finite-trace reading |
| **Truncated semantics (weak/strong/neutral)** | Various | Different conventions for evaluating future operators at the end of a finite trace |

**Example**

Formula $\varphi = \mathbf{F}\,\text{alarm}$ over the prefix `ok ok ok` (no alarm yet):

- LTLf (trace ends now): $\bot$ (no alarm occurred).
- LTL$_3$: $?$ (an alarm may still occur).
- RV-LTL: $\bot_p$ (presumably false if the run stopped now).

#### Past-Time LTL (ptLTL)

Adds operators referring to the history: $\mathbf{Y}\,\varphi$ (yesterday/previous), $\varphi_1 \,\mathbf{S}\, \varphi_2$ (since), $\mathbf{O}\,\varphi$ (once), $\mathbf{H}\,\varphi$ (historically).

$$w, i \models \varphi_1 \,\mathbf{S}\, \varphi_2 \iff \exists j \le i:\; w, j \models \varphi_2 \;\wedge\; \forall k \in (j, i]:\; w, k \models \varphi_1$$

Key advantage: because evaluation at step $i$ depends only on steps $\le i$, a monitor updates a **fixed-size Boolean vector** (one bit per subformula) in $O(|\varphi|)$ time per event with no lookahead delay. Past-time formulas are ideal for online monitoring of invariants of the form $\mathbf{G}\,\psi$ where $\psi$ is past-time.

**Example**

Requirement: "The valve may open only if the pressure has been below threshold since the last reset."

$$\mathbf{G}\big(\text{valve\_open} \rightarrow (\text{p\_low} \,\mathbf{S}\, \text{reset})\big)$$

#### Implementing a ptLTL Monitor

```python
class PastTimeMonitor:
    """
    Monitors  G( open -> (low S reset) )  using the standard recurrence:
        (a S b)_now = b_now  OR  (a_now AND (a S b)_prev)
    One Boolean of state; O(1) per event.
    """
    def __init__(self):
        self.since_prev = False      # value of (low S reset) at the previous step
        self.violated = False

    def step(self, open_: bool, low: bool, reset: bool) -> str:
        if self.violated:
            return "BOTTOM"          # irrevocable for a safety property
        since_now = reset or (low and self.since_prev)
        self.since_prev = since_now
        if open_ and not since_now:
            self.violated = True
            return "BOTTOM"
        return "?"                    # no conclusive TOP for G-properties

m = PastTimeMonitor()
trace = [
    dict(open_=False, low=True,  reset=True),    # reset occurs
    dict(open_=True,  low=True,  reset=False),   # OK: low since reset
    dict(open_=False, low=False, reset=False),   # pressure rises
    dict(open_=True,  low=False, reset=False),   # violation
]
for step in trace:
    print(step, "->", m.step(**step))
```

**Output**



```
{'open_': False, 'low': True, 'reset': True} -> ?
{'open_': True, 'low': True, 'reset': False} -> ?
{'open_': False, 'low': False, 'reset': False} -> ?
{'open_': True, 'low': False, 'reset': False} -> BOTTOM
```

---

### Real-Time and Cyber-Physical Specification Languages

#### Metric Temporal Logic (MTL)

MTL annotates temporal operators with intervals $I \subseteq \mathbb{R}_{\ge 0}$:

$$\varphi ::= p \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \varphi_1 \,\mathbf{U}_I\, \varphi_2$$

with $\mathbf{F}_I\,\varphi \equiv \top\,\mathbf{U}_I\,\varphi$ and $\mathbf{G}_I\,\varphi \equiv \neg\mathbf{F}_I\neg\varphi$. Semantics over timed words $(\sigma_i, \tau_i)$ where $\tau_i$ are timestamps:

$$(\sigma, \tau), i \models \varphi_1 \,\mathbf{U}_{[a,b]}\, \varphi_2 \iff \exists j \ge i:\; \tau_j - \tau_i \in [a,b] \;\wedge\; (\sigma,\tau), j \models \varphi_2 \;\wedge\; \forall k \in [i,j):\; (\sigma,\tau), k \models \varphi_1$$

Two interpretation choices matter: **point-based** (formula evaluated only at event instants) versus **interval-based / continuous** (evaluated at all real times). Bounded-future MTL can be monitored with memory proportional to the maximum interval bound (times the event or sampling rate). [Inference] Unbounded-future MTL over dense time can be undecidable or high-complexity for satisfiability and model checking; monitoring restricted fragments (bounded future or past-time) avoids most of these issues.

#### Signal Temporal Logic (STL)

STL extends MTL to real-valued signals $x : \mathbb{R}_{\ge 0} \to \mathbb{R}^n$ with predicates of the form $\mu(x) \ge 0$:

$$\varphi ::= \mu(x) \ge 0 \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \varphi_1 \,\mathbf{U}_{[a,b]}\, \varphi_2$$

**Boolean semantics** gives satisfaction; **quantitative (robustness) semantics** gives a signed margin:

$$\rho(\mu \ge 0, x, t) = \mu(x(t)), \qquad \rho(\neg\varphi, x, t) = -\rho(\varphi, x, t), \qquad \rho(\varphi_1 \wedge \varphi_2, x, t) = \min\big(\rho(\varphi_1,x,t),\, \rho(\varphi_2,x,t)\big)$$



$$\rho(\varphi_1 \,\mathbf{U}_{[a,b]}\, \varphi_2, x, t) = \max_{t' \in [t+a,\, t+b]} \min\Big(\rho(\varphi_2, x, t'),\; \min_{t'' \in [t, t')} \rho(\varphi_1, x, t'')\Big)$$

Properties of robustness (standard results):

- $\rho > 0 \Rightarrow x \models \varphi$, and $\rho < 0 \Rightarrow x \not\models \varphi$.
- $|\rho|$ lower-bounds how far the signal can be perturbed (in the sup-norm of predicate values) before the verdict changes.
- $\rho$ is computed by min/max composition, so it can be evaluated with sliding-window algorithms.

**Example (robotics)**

"If a human is within 1.5 m, the end-effector speed must not exceed 0.25 m/s for the whole time the human remains within 1.5 m, and a warning must be raised within 100 ms of entry."

$$\mathbf{G}\Big( \big(\text{dist} < 1.5\big) \rightarrow \mathbf{F}_{[0,0.1]}\,\text{warning} \Big) \;\wedge\; \mathbf{G}\Big( \big(\text{dist} < 1.5\big) \rightarrow \big(\text{speed} \le 0.25\big) \Big)$$

#### Online STL Monitoring

- **Delay:** for a formula with future horizon $h$ (sum of upper interval bounds along the deepest future path), the robustness at time $t$ is finalized only at $t + h$.
- **Algorithm:** monotonic-deque sliding-window min/max gives amortized $O(1)$ per sample per temporal operator; nested operators are evaluated bottom-up on streams of intermediate robustness signals.
- **Interpolation assumption:** robustness over sampled data assumes an interpolation between samples (commonly piecewise-linear or piecewise-constant); the choice affects results between samples.

```python
from collections import deque

class SlidingMin:
    """Amortized O(1) sliding-window minimum over the last `w` samples."""
    def __init__(self, w: int):
        self.w, self.i, self.q = w, 0, deque()
    def push(self, v: float) -> float:
        while self.q and self.q[-1][1] >= v:
            self.q.pop()
        self.q.append((self.i, v))
        while self.q[0][0] <= self.i - self.w:
            self.q.popleft()
        self.i += 1
        return self.q[0][1]

class StlRobustnessMonitor:
    """
    Past-window monitor for the bounded-history property
        H_[0,T] ( dist - d_min >= 0 )
    i.e. the distance stayed above d_min for the last T seconds.
    (A past-time bounded operator gives an immediate verdict; a future-time
    operator would delay the verdict by its horizon.)
    """
    def __init__(self, T: float, dt: float, d_min: float):
        self.win = SlidingMin(int(round(T / dt)) + 1)
        self.d_min = d_min
    def update(self, dist: float) -> float:
        return self.win.push(dist - self.d_min)

mon = StlRobustnessMonitor(T=0.5, dt=0.1, d_min=1.0)
for d in [2.0, 1.6, 1.2, 1.05, 0.95, 1.4]:
    rho = mon.update(d)
    print(f"dist={d:.2f}  rho={rho:+.2f}  {'OK' if rho > 0 else 'VIOLATION'}")
```

**Output**

Robustness shrinks as the distance approaches the 1.0 threshold, becomes negative at `dist=0.95` (violation), and remains negative until the low sample leaves the 0.5 s window.

#### Timed Regular Expressions and Timed Automata

- **Timed automata** (finite automata with real-valued clocks, guards, and resets) express timing constraints between events and can be turned directly into monitors. Deterministic timed automata are monitorable with clock-valuation state; non-determinism can require tracking sets of configurations.
- **Timed regular expressions (TRE)** extend regular expressions with time constraints, useful for pattern-matching timed behaviors (e.g., "a burst of three `msg` events within 10 ms, followed by an `ack` within 5 ms").

---

### Data-Rich and Parametric Specification

Real systems carry data (identifiers, values, object references). Propositional languages cannot say "for *every* file, `open` precedes `read`."

#### Parametric (Quantified) Specifications

- **Trace slicing / parametric monitoring:** a base monitor (e.g., an automaton) is instantiated per parameter binding. Formal treatment appears in parametric runtime verification frameworks and in first-order temporal logics.
- **First-order temporal logics:** e.g., MFOTL (metric first-order temporal logic) with quantifiers over data domains, evaluated over structures per time point.

$$\mathbf{G}\;\forall f.\;\big(\text{read}(f) \rightarrow \mathbf{O}\,\text{open}(f)\big)
\quad\text{(every read of } f \text{ is preceded by an open of } f\text{)}$$

Cost considerations:

- State grows with the number of **live bindings**; garbage collection of bindings that can no longer affect a verdict is essential.
- Some quantified fragments have unbounded state; monitorable fragments (e.g., "safe range" formulas) restrict quantifier use so that evaluation stays finite.

**Example**

```python
from collections import defaultdict

class ResourceMonitor:
    """
    Parametric monitor:  forall r.  G( use(r) -> O acquire(r) )   and
                         forall r.  G( release(r) -> O acquire(r) )
    One small state per resource id; instances created lazily.
    """
    def __init__(self):
        self.acquired = defaultdict(bool)

    def event(self, name: str, r: str) -> str:
        if name == "acquire":
            self.acquired[r] = True
        elif name == "release":
            if not self.acquired[r]:
                return f"VIOLATION: release({r}) without acquire"
            del self.acquired[r]      # garbage-collect the binding
        elif name == "use":
            if not self.acquired[r]:
                return f"VIOLATION: use({r}) without acquire"
        return "ok"

m = ResourceMonitor()
for ev in [("acquire", "A"), ("use", "A"), ("use", "B"), ("release", "A")]:
    print(ev, "->", m.event(*ev))
```

**Output**

`use(B)` is reported as a violation because no `acquire(B)` was observed; the binding for `A` is discarded after its release.

---

### Regular, Context-Free, and Rule-Based Specifications

| Formalism | Captures | Monitor structure | Notes |
| --- | --- | --- | --- |
| **Regular expressions / DFAs** | Ordered event patterns | DFA, $O(1)$ per event | Very efficient; cannot count unboundedly or nest |
| **Extended regular expressions (with complement/intersection)** | Richer patterns | Larger DFAs | State blow-up possible |
| **Context-free grammars** | Nested/balanced behavior (call/return, lock nesting) | Pushdown / parsing-based | Higher cost; only prefix-closed/monitorable fragments practical |
| **Rule-based / rewriting systems** | Flexible event-condition-action patterns | Rule engine or rewriting | Easy to author; harder to bound resources |
| **Behavior trees / state charts as specs** | Mission or protocol structure | State-machine evaluator | Common in robotics; must map to observable events |

---

### Stream-Based Specification Languages

Stream-based languages (e.g., **Lola**, **RTLola**, **TeSSLa**) define a monitor as a **set of stream equations**: each output stream is a function of input streams, past values of streams, and constants. This supports arithmetic, aggregation, sliding windows, and Boolean triggers in one framework.

Generic form of a specification:

$$\text{input: } a, b \qquad
\text{define: } c(t) = a(t) + b(t), \quad m(t) = \max\big(m(t-1),\, c(t)\big), \quad \text{trigger: } m(t) > \theta$$

Strengths:

- **Quantitative and data-rich monitoring** (counts, averages, statistics) beyond Boolean verdicts.
- **Static analysis** of memory bounds and dependency structure (which past values must be retained), enabling resource guarantees for embedded deployment.
- Natural fit for **telemetry and sensor-fusion checks** (e.g., consistency between redundant sensors).

[Unverified] Exact syntax, supported window semantics, and timing guarantees vary by language and version; consult the current tool documentation before adopting a specific dialect.

**Example**

```python
class StreamMonitor:
    """
    Stream-equation style monitor (hand-written illustration):
        diff(t)   = |imu_speed(t) - odom_speed(t)|
        avg(t)    = mean of diff over the last N samples
        trigger   = avg(t) > tol         (sensor inconsistency)
    """
    def __init__(self, n: int, tol: float):
        self.n, self.tol = n, tol
        self.buf, self.total = [], 0.0

    def step(self, imu_speed: float, odom_speed: float) -> dict:
        diff = abs(imu_speed - odom_speed)
        self.buf.append(diff); self.total += diff
        if len(self.buf) > self.n:
            self.total -= self.buf.pop(0)
        avg = self.total / len(self.buf)
        return {"diff": round(diff, 3), "avg": round(avg, 3), "trigger": avg > self.tol}

m = StreamMonitor(n=3, tol=0.3)
for imu, odo in [(1.0, 1.05), (1.0, 1.2), (1.0, 1.6), (1.0, 1.9)]:
    print(m.step(imu, odo))
```

**Output**

The `avg` stream rises as the two speed estimates diverge, and `trigger` becomes `True` once the windowed mean exceeds the tolerance.

---

### Specification Patterns

**Specification patterns** (Dwyer, Avrunin, Corbett; extended for real-time by Konrad and Cheng, and for robotics by Menghi et al.) are reusable templates that map common natural-language requirements to formulas. They reduce specification errors by fixing a *behavior* (pattern) and a *scope* (over which part of the execution it applies).

**Scopes:** Globally; Before $R$; After $Q$; Between $Q$ and $R$; After $Q$ until $R$.

**Common behaviors and canonical formulas (Globally scope):**

| Pattern | Natural language | LTL / MTL form |
| --- | --- | --- |
| **Absence** | $P$ never holds | $\mathbf{G}\,\neg P$ |
| **Existence** | $P$ holds at some point | $\mathbf{F}\,P$ |
| **Universality** | $P$ always holds | $\mathbf{G}\,P$ |
| **Response** | Every $S$ is followed by $P$ | $\mathbf{G}(S \rightarrow \mathbf{F}\,P)$ |
| **Bounded response** | Every $S$ is followed by $P$ within $T$ | $\mathbf{G}(S \rightarrow \mathbf{F}_{[0,T]}\,P)$ |
| **Precedence** | $P$ occurs only after $S$ | $\neg P \,\mathbf{W}\, S$ |
| **Stimulus–response chain** | $S$ then $P_1$ then $P_2$ | Nested response/precedence forms |
| **Minimum / maximum duration** | $P$ holds at least / at most $d$ | Bounded $\mathbf{G}$ / $\mathbf{F}$ with intervals |
| **Periodic / recurrence** | $P$ recurs every $T$ | Bounded response chains |

**Example**

Requirement: "After an emergency stop is requested, the robot shall be stationary within 300 ms, and shall remain stationary until a manual reset."

- Scope: *After $Q$ until $R$* with $Q = \text{estop\_req}$, $R = \text{manual\_reset}$.
- Behavior: bounded response followed by universality.

$$\mathbf{G}\Big(\text{estop\_req} \rightarrow \big(\mathbf{F}_{[0,0.3]}\,\text{stationary}\;\wedge\;\mathbf{X}\,(\text{stationary} \,\mathbf{W}\, \text{manual\_reset})\big)\Big)$$

Because pattern mappings differ across formalisms and have subtle boundary cases (e.g., whether the response may coincide with the stimulus), the concrete formula should be reviewed against the intended meaning.

---

### Choosing a Specification Language

```mermaid
flowchart TD
    A[Start: requirement to formalize] --> B{Data type observed?}
    B -- Discrete events only --> C{Timing constraints?}
    B -- Real-valued signals --> D[STL with robustness]
    B -- Events with data payloads --> E[Parametric or first-order temporal logic]
    B -- Numeric aggregates and statistics --> F[Stream-based language]
    C -- none --> G[LTL / LTLf / ptLTL / regular expressions]
    C -- deadlines or durations --> H[MTL / timed regular expressions / timed automata]
    D --> I{Need immediate verdict?}
    I -- yes --> J[Use past-time or bounded-future fragment]
    I -- no --> K[Accept verdict delay equal to future horizon]
```

**Comparison table**

| Language | Time model | Data | Verdict type | Typical cost per event | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- | --- |
| **LTL$_3$ / LTLf** | Step-based | Propositional | 3-valued / 2-valued | $O(1)$ after automaton build | Standard, well-studied | Automaton can be doubly exponential; no real time |
| **ptLTL** | Step-based | Propositional | Boolean | $O(\lvert\varphi\rvert)$ | Constant memory, no lookahead | Invariants over history only |
| **MTL** | Real/discrete time | Propositional | Boolean | Depends on interval bounds | Deadlines, durations | Memory grows with bounds; complexity on dense time |
| **STL** | Dense-time signals | Real-valued predicates | Boolean or robustness | Amortized $O(1)$ per operator (sliding window) | CPS, margins, falsification synergy | Sampling/interpolation assumptions; future delay |
| **Timed automata / TRE** | Real time | Events | Boolean | State + clock set | Timed patterns | Determinization limits |
| **First-order / parametric** | Discrete or metric | Structured data | Boolean | Grows with live bindings | Quantification over data | Unbounded state without restrictions |
| **Stream-based (Lola-style)** | Synchronous / real-time | Rich values | Any computed value | Bounded by static analysis | Quantitative, aggregation | Less standard logic semantics |
| **Regular / context-free** | Untimed | Events | Boolean | $O(1)$ DFA; higher for CFG | Simple, efficient | Limited expressiveness |

---

### Semantic Pitfalls and Subtleties

1. **Finite vs. infinite trace interpretation.** A formula's verdict at the trace end depends on the chosen semantics (LTLf vs. LTL$_3$ vs. truncated). State which one applies.
2. **Next-operator meaning in real time.** In sampled or event-based systems, $\mathbf{X}$ refers to the next *sample or event*, not a fixed duration; using it to mean "after 10 ms" is a common error.
3. **Sampling vs. continuous semantics.** A property holding at every sample can still be violated between samples; conversely, interpolation can create violations not present in samples. Choose semantics matching the physical system and sensors.
4. **Vacuity.** An implication $A \rightarrow B$ is vacuously true whenever $A$ never occurs. Monitor or test that the antecedent is exercised (antecedent-coverage checks).
5. **Strict vs. non-strict temporal operators.** Whether $\mathbf{F}\,p$ includes the *current* instant, and whether a response may coincide with its stimulus, differs across definitions.
6. **Interval endpoint conventions.** Open vs. closed interval bounds change verdicts at boundary timestamps.
7. **Timestamp source and ordering.** Event timestamps may come from different clocks; out-of-order or jittery events break assumptions of timed semantics.
8. **Robustness is not a probability.** Robustness magnitude depends on the units and scaling of predicates; combining terms with incomparable units under $\min$/$\max$ needs normalization.
9. **Monitorability gaps.** Specifying an unmonitorable property yields a monitor that returns $?$ forever; this is silent lack of assurance, not success.
10. **Specification–requirement mismatch.** A formal property may capture less (or something different) than the informal requirement; independent review and test traces (both satisfying and violating) are needed.

---

### Validating Specifications

A monitor is only as trustworthy as its specification. Recommended practices:

- **Positive and negative trace suites:** hand-crafted traces that must satisfy and must violate each property, executed against the monitor as unit tests.
- **Vacuity and coverage checks:** confirm antecedents are triggered in test and simulation runs.
- **Sanity properties:** verify that the conjunction of requirements is not contradictory (satisfiability check) and not trivially true (non-tautology).
- **Peer review with pattern catalogs** to cross-check natural-language intent against the formula.
- **Mutation-style checks:** inject faults into traces or the system and confirm the monitor detects them (assessing sensitivity).
- **Cross-tool consistency:** evaluate the same specification with two independent monitor implementations on the same traces to catch semantic or implementation discrepancies.
- **Traceability:** link each formal property to its source requirement and hazard, and record the semantics assumptions (time model, sampling, interpretation of finite traces).

---

### Robotics and Cyber-Physical Applications

Typical temporal properties by category:

| Category | Example property | Suitable formalism |
| --- | --- | --- |
| **Safety envelope** | Speed below limit near humans | STL / ptLTL with predicates |
| **Timing / deadlines** | Control command within 10 ms of sensor read | MTL / bounded response |
| **Mission behavior** | Visit waypoints in order, then return home | LTL / LTLf, behavior-tree-based specs |
| **Mode and protocol conformance** | Lifecycle transitions follow allowed order | Automata / regular expressions |
| **Sensor plausibility** | Redundant sensors agree within tolerance for 0.5 s | Stream-based / STL |
| **Assumption monitoring** | Noise stays within the bounds assumed by an offline proof | STL / stream-based |
| **Learning-enabled components** | Perception output temporally consistent (object does not vanish for one frame) | Bounded MTL / first-order over tracked IDs |

**Conclusion**

Specification languages determine which temporal requirements can be checked, with what verdict semantics, and at what cost. LTL-family languages suit ordering constraints on discrete events; past-time and bounded-future fragments enable constant-memory online monitoring; MTL and STL add real-time and continuous-signal reasoning with quantitative robustness; parametric and stream-based languages cover data-rich properties. Effective use requires matching the language to the observation model, checking monitorability, fixing semantic conventions explicitly, and validating the specification itself.

---

**Related Topics**

- Monitorability theory and the safety–progress hierarchy
- LTL$_3$/RV-LTL monitor synthesis and formula progression
- STL robustness, falsification, and online monitoring algorithms
- Timed automata and timed regular expressions
- Parametric runtime verification and trace slicing
- Metric first-order temporal logic (MFOTL) monitoring
- Stream runtime verification (Lola, RTLola, TeSSLa)
- Specification patterns for real-time and robotic missions
- Specification mining and requirements formalization from natural language
- Decentralized and distributed monitoring semantics
- Specification validation: vacuity, coverage, and consistency checking