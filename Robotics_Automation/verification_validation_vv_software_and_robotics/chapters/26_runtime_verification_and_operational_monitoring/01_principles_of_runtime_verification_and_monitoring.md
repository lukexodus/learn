## Principles of Runtime Verification and Monitoring


### Overview

**Runtime Verification (RV)** is a lightweight formal verification technique that checks whether a **single execution trace** of a running system satisfies or violates a formally specified property. A **monitor** is the software or hardware component that observes the system, consumes events, and emits a verdict. Unlike exhaustive techniques (model checking, theorem proving), RV does not attempt to prove that *all* possible behaviors are correct; it evaluates the behavior that actually occurs. Unlike ad-hoc testing, the property is expressed in a precise formal language and the monitor is derived from it systematically.

In Verification & Validation (V&V) for software and robotics, RV occupies the space between static analysis and testing:

| Technique | Coverage | Timing | Guarantee |
| --- | --- | --- | --- |
| Theorem proving / model checking | All behaviors of a model | Design time | Proof for the model |
| Testing | Sampled inputs | Test time | Absence of failure only on tested inputs |
| **Runtime verification** | The observed execution(s) | Test time, simulation, or deployment | Correctness of the observed trace w.r.t. a formal property |

RV is especially valuable where exhaustive verification is infeasible (learned components, complex robotic stacks, third-party code, environments that cannot be fully modeled) or where the environment is only known at runtime.

**Key Points**

- RV answers a **trace-membership question**: does the finite prefix of behavior observed so far belong to the set of behaviors allowed by the specification?
- A monitor is a **function from finite traces to verdicts**, synthesized automatically from a formal specification.
- Monitoring is **sound with respect to the observed trace**, but it does not guarantee properties of unobserved executions.
- Central design concerns are **expressiveness of the specification language**, **monitorability**, **overhead**, **observability**, and **what to do after a violation is detected**.
- RV can be used for **offline analysis** (log checking), **online monitoring** (checking during execution), and **enforcement** (steering or halting the system on violation).

---

### Core Concepts and Terminology

#### Traces, Events, and Properties

- An **event** is an observable occurrence, or a snapshot of observable state, at a point in time (a function call, a sensor reading, a message, a state variable assignment).
- A **trace** is a sequence of events. Let $\Sigma$ be a finite alphabet of events (or, in signal-based settings, a valuation of observable variables). A finite trace is $u \in \Sigma^*$, and an infinite trace is $w \in \Sigma^\omega$.
- A **property** (specification) $\varphi$ defines a set of allowed traces $L(\varphi) \subseteq \Sigma^\omega$.
- The **trace prefix** $u$ observed so far is finite, while the property is usually defined on infinite behaviors. This mismatch is the source of most theoretical subtleties in RV.

#### Monitors and Verdicts

A **monitor** for property $\varphi$ is a procedure $M_\varphi : \Sigma^* \to \mathbb{V}$ that maps each finite prefix to a verdict from a verdict domain $\mathbb{V}$.

**Two-valued (finite-trace) semantics:** $\mathbb{V} = \{\top, \bot\}$, appropriate when the trace ends and the property is interpreted over finite words.

**Three-valued semantics (RV-LTL / LTL$_3$):** $\mathbb{V} = \{\top, \bot, ?\}$, defined for a prefix $u$ as:

$$M_\varphi(u) = \begin{cases}
\top & \text{if } \forall w \in \Sigma^\omega: u\,w \models \varphi \quad \text{(satisfied on every continuation)} \\
\bot & \text{if } \forall w \in \Sigma^\omega: u\,w \not\models \varphi \quad \text{(violated on every continuation)} \\
? & \text{otherwise (inconclusive)}
\end{cases}$$

- $\top$ (**conclusively true**) and $\bot$ (**conclusively false**) are **irrevocable**: once emitted, no extension of the trace can change them.
- $?$ means the prefix does not yet determine the outcome.

**Four-valued semantics (RV-LTL)** refines $?$ into $\{\top_p, \bot_p\}$ ("presumably true" / "presumably false"), reflecting the likely outcome if the trace stopped now. This is useful for properties such as $\mathbf{F}\, p$ (eventually $p$), where a finite prefix without $p$ is "presumably false."

**Example**

For $\varphi = \mathbf{G}\,(\text{request} \rightarrow \mathbf{F}\,\text{grant})$:

- After the prefix `request` (no `grant` yet), the verdict is $?$ (a grant may still occur), or "presumably false" in four-valued semantics.
- No finite prefix can yield $\top$, because a future `request` could always remain ungranted.
- A safety-style violation, by contrast, yields $\bot$ on a bad prefix (see below).

#### Safety, Liveness, and Monitorability

Classification of properties by the shape of their violations:

- **Safety property:** "something bad never happens." Every violation is witnessed by a **finite bad prefix**. Example: $\mathbf{G}\,\neg\,\text{collision}$. Safety properties are fully **monitorable** for violation: a $\bot$ verdict is reachable.
- **Liveness property:** "something good eventually happens." No finite prefix can violate it, because the good event may still occur. Example: $\mathbf{F}\,\text{goal\_reached}$. Pure liveness properties are **not monitorable** in the strict three-valued sense (no conclusive verdict on a finite prefix).
- **Co-safety property:** every satisfaction is witnessed by a finite good prefix (e.g., $\mathbf{F}\,p$). Monitorable for satisfaction ($\top$).

**Monitorability** (Pnueli–Zaks, and later refinements) formalizes which properties admit useful monitors. A property $\varphi$ is **monitorable after prefix $u$** if there exists a finite extension $v$ such that $M_\varphi(u\,v) \in \{\top, \bot\}$. A property is **monitorable** if it is monitorable after every prefix. Any safety or co-safety property is monitorable; some properties (e.g., "infinitely often $p$", $\mathbf{G}\mathbf{F}\,p$) are not.

In practice, engineers convert liveness into a **bounded liveness** property using timing (e.g., "grant within 100 ms"), which becomes a safety property and is monitorable.

```mermaid
flowchart TD
    A[Property phi] --> B{Bad prefix exists for every violation?}
    B -- yes --> C[Safety: monitor can return BOTTOM]
    B -- no --> D{Good prefix exists for every satisfaction?}
    D -- yes --> E[Co-safety: monitor can return TOP]
    D -- no --> F{Monitorable after every prefix?}
    F -- yes --> G[Monitorable: conclusive verdict reachable]
    F -- no --> H[Non-monitorable: e.g. GF p; use bounded or timed variant]
    C --> I[Best monitoring case]
    E --> I
```

---

### The Runtime Verification Architecture

A generic RV pipeline has the following stages:

```mermaid
flowchart LR
    S[System under observation] --> I[Instrumentation / trace extraction]
    I --> E[Event stream]
    E --> M[Monitor: state machine or evaluator]
    SP[Formal specification] --> SY[Monitor synthesis]
    SY --> M
    M --> V[Verdict: TOP / BOTTOM / ?]
    V --> R[Reaction: log, alert, recover, enforce]
    R --> S
```

1. **Specification:** properties are written in a formal language (temporal logic, regular expressions, state machines, stream equations).
2. **Monitor synthesis:** the specification is compiled to an executable monitor (automaton, rewriting engine, stream network).
3. **Instrumentation / observation:** the system is made observable, yielding an event stream.
4. **Monitoring:** the monitor consumes events incrementally and updates its internal state.
5. **Verdict and reaction:** on violation (or at chosen points), the system logs, alerts, triggers recovery, or enforces a safe behavior.

---

### Specification Languages

The choice of language determines what can be expressed and how efficiently it can be monitored.

#### 1. Linear Temporal Logic (LTL) and Finite-Trace Variants

Syntax (with $p$ an atomic proposition):

$$\varphi ::= p \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \mathbf{X}\,\varphi \mid \varphi_1 \,\mathbf{U}\, \varphi_2$$

with derived operators $\mathbf{F}\,\varphi \equiv \top \,\mathbf{U}\, \varphi$ and $\mathbf{G}\,\varphi \equiv \neg\mathbf{F}\neg\varphi$.

Practical monitoring commonly uses:

- **LTL$_3$ / RV-LTL:** three- or four-valued semantics over finite prefixes.
- **LTLf (LTL over finite traces):** interprets formulas on finite words, with a "strong next" operator to distinguish the end of the trace.
- **Past-time LTL (ptLTL):** operators referring to the past ($\mathbf{Y}$ yesterday, $\mathbf{S}$ since, $\mathbf{O}$ once, $\mathbf{H}$ historically). Past-time formulas can be monitored with **constant memory per formula** (a bit per subformula) in a single forward pass, because evaluation depends only on history already seen.

**Example**

A past-time formulation of "the motor may only run if the safety door has been closed since the last emergency stop":

$$\mathbf{G}\big(\text{motor\_on} \rightarrow (\neg\text{estop}) \,\mathbf{S}\, \text{door\_closed}\big)$$

Note: here $\mathbf{G}$ is applied at monitoring time by evaluating the inner past-time formula at every step and flagging any step where it is false.

#### 2. Metric Temporal Logic (MTL) and Signal Temporal Logic (STL)

For real-time and cyber-physical systems, timing constraints matter.

- **MTL** annotates temporal operators with time intervals: $\mathbf{F}_{[a,b]}\,\varphi$, $\mathbf{G}_{[a,b]}\,\varphi$, $\varphi_1 \,\mathbf{U}_{[a,b]}\, \varphi_2$.
- **STL** extends MTL to **real-valued continuous signals** with predicates $\mu(x(t)) > 0$.

STL admits **quantitative (robustness) semantics** $\rho(\varphi, x, t) \in \mathbb{R}$, whose sign indicates satisfaction and whose magnitude indicates how robustly. For predicate $\mu$ and formula operators:

$$\rho(\mu, x, t) = \mu(x(t)), \qquad \rho(\neg\varphi, x, t) = -\rho(\varphi, x, t)$$



$$\rho(\varphi_1 \wedge \varphi_2, x, t) = \min\big(\rho(\varphi_1, x, t),\ \rho(\varphi_2, x, t)\big)$$



$$\rho(\mathbf{G}_{[a,b]}\,\varphi, x, t) = \min_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t'), \qquad \rho(\mathbf{F}_{[a,b]}\,\varphi, x, t) = \max_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$

**Example**

"Whenever the obstacle distance drops below 2 m, the speed must be below 0.5 m/s within 1 s, and remain so until the distance exceeds 2 m":

$$\mathbf{G}\Big( (d < 2) \rightarrow \mathbf{F}_{[0,1]}\big( (v < 0.5) \,\mathbf{U}\, (d \ge 2) \big) \Big)$$

Robustness values can be logged as a continuous "safety margin" signal, enabling early warning before a violation actually occurs.

#### 3. Regular Expressions, Finite-State Machines, and Automata

Properties over event sequences can be written as regular expressions or explicit state machines (for example, protocol conformance: "an `open` must precede `read`, and `close` must follow"). Monitors are deterministic finite automata (DFAs) where each state carries a verdict.

#### 4. Context-Free and Parametric Specifications

- **Context-free grammars** capture properly nested behaviors (matching call/return, balanced locks); monitoring uses pushdown-style algorithms.
- **Parametric monitoring** (e.g., in the JavaMOP, MarQ, and DejaVu lines of work) supports properties quantified over data such as objects or identifiers: "for every file $f$, `open(f)` precedes `read(f)`." The monitor maintains one instance per parameter binding, and the cost grows with the number of live bindings. First-order temporal logics (e.g., MFOTL) provide a logical foundation.

#### 5. Stream-Based Specification Languages

Languages such as **Lola**, **TeSSLa**, and **RTLola** define monitors as networks of **stream equations**: output streams are computed from input streams with arithmetic, aggregations, and windows. They support **quantitative** and **data-rich** monitoring beyond Boolean verdicts, and they enable static analysis of memory bounds and timing. [Unverified] Specific syntax and feature sets differ per tool and version; consult the current documentation.

#### 6. Trace-Checking and Rule-Based Formalisms

Rewriting-logic and rule-based engines (e.g., Maude-based monitors, Drools-style rules) and trace-checkers for logs provide flexible but often less optimized monitoring.

**Language selection guide**

| Need | Suitable formalism |
| --- | --- |
| Discrete event ordering | LTL, LTLf, regular expressions, automata |
| Real-time deadlines | MTL, timed automata |
| Continuous signals, robotics/CPS | STL with robustness |
| Data-parametric properties | Parametric/first-order temporal logic |
| Quantitative aggregates, statistics | Stream-based languages |
| Nested/recursive behavior | Context-free / pushdown |

---

### Monitor Synthesis Techniques

#### Automata-Based Synthesis

For LTL$_3$, the standard construction (Bauer, Leucker, Schallhart):

1. Build a Büchi automaton $\mathcal{A}_\varphi$ for $\varphi$ and one $\mathcal{A}_{\neg\varphi}$ for $\neg\varphi$.
2. For each automaton, compute the set of states from which a non-empty language remains (non-emptiness).
3. Determinize and combine into a **Moore machine** whose output at each state is $\top$, $\bot$, or $?$ according to which of the two languages remains non-empty from the current state set.

The resulting monitor takes **one transition per event**, giving $O(1)$ time per event for a fixed property. The price is that the automaton size can be **doubly exponential** in $|\varphi|$ in the worst case. [Inference] Typical hand-written specifications are far smaller than worst-case bounds, but blow-up does occur for complex formulas.

**Example (a Moore monitor for $\mathbf{G}\,\neg\,\text{bad}$)**

```python
from enum import Enum

class Verdict(Enum):
    TRUE = "top"
    FALSE = "bottom"
    UNKNOWN = "?"

class SafetyMonitor:
    """Monitor for G(not bad): irrevocable violation on the first 'bad' event."""
    def __init__(self):
        self.state = "ok"

    def step(self, event: str) -> Verdict:
        if self.state == "violated":
            return Verdict.FALSE          # irrevocable
        if event == "bad":
            self.state = "violated"
            return Verdict.FALSE
        return Verdict.UNKNOWN            # safety: never conclusively TRUE on a finite prefix

m = SafetyMonitor()
for e in ["a", "b", "bad", "c"]:
    print(e, m.step(e).value)
```

**Output**



```
a ?
b ?
bad bottom
c bottom
```

The monitor never returns `top` for a pure safety property (no finite prefix proves it forever), but returns `bottom` irrevocably at the first bad event.

#### Rewriting / Formula-Progression

Instead of a precompiled automaton, the monitor keeps a **residual formula** and rewrites it at each event ("progression"):

$$\text{prog}(\mathbf{X}\,\varphi, e) = \varphi, \qquad \text{prog}(\varphi_1 \,\mathbf{U}\, \varphi_2, e) = \text{prog}(\varphi_2, e) \,\vee\, \big(\text{prog}(\varphi_1, e) \wedge \varphi_1 \,\mathbf{U}\, \varphi_2\big)$$

If the residual simplifies to $\top$ or $\bot$, a conclusive verdict is reached. This avoids upfront automaton construction but can grow the residual formula during the run (bounded by simplification and, for bounded temporal operators, by the interval width).

**Example**

```python
# Minimal formula progression for a tiny LTL fragment (illustrative sketch).
# Formulas: ("ap", name), ("not", f), ("and", f, g), ("or", f, g),
#           ("X", f), ("U", f, g), ("G", f), ("F", f), True/False literals.

TRUE, FALSE = ("true",), ("false",)

def simp(f):
    op = f[0]
    if op == "and":
        a, b = simp(f[1]), simp(f[2])
        if FALSE in (a, b): return FALSE
        if a == TRUE: return b
        if b == TRUE: return a
        return ("and", a, b)
    if op == "or":
        a, b = simp(f[1]), simp(f[2])
        if TRUE in (a, b): return TRUE
        if a == FALSE: return b
        if b == FALSE: return a
        return ("or", a, b)
    if op == "not":
        a = simp(f[1])
        return FALSE if a == TRUE else TRUE if a == FALSE else ("not", a)
    return f

def prog(f, event):
    """event: set of atomic propositions true at this step."""
    op = f[0]
    if op in ("true", "false"): return f
    if op == "ap":  return TRUE if f[1] in event else FALSE
    if op == "not": return simp(("not", prog(f[1], event)))
    if op == "and": return simp(("and", prog(f[1], event), prog(f[2], event)))
    if op == "or":  return simp(("or",  prog(f[1], event), prog(f[2], event)))
    if op == "X":   return f[1]
    if op == "U":   # f1 U f2
        return simp(("or", prog(f[2], event),
                     simp(("and", prog(f[1], event), f))))
    if op == "G":   return simp(("and", prog(f[1], event), f))
    if op == "F":   return simp(("or",  prog(f[1], event), f))
    raise ValueError(op)

# G(not bad)
spec = ("G", ("not", ("ap", "bad")))
for ev in [set(), {"a"}, {"bad"}, set()]:
    spec = prog(spec, ev)
    print(ev, "->", "BOTTOM" if spec == FALSE else "TOP" if spec == TRUE else "?")
```

**Output**

The residual stays as $\mathbf{G}(\neg\text{bad})$ (verdict `?`) until `bad` occurs, then collapses to `false` (verdict `BOTTOM`) and stays there.

#### Efficient Evaluation for Past-Time and Timed Logics

- **Past-time LTL:** a dynamic-programming recurrence over a fixed-size Boolean vector (one bit per subformula) yields $O(|\varphi|)$ time and $O(|\varphi|)$ space per event.
- **Bounded-future MTL/STL:** monitors buffer a bounded window of past samples (a **sliding window** with monotonic queues for min/max) to evaluate operators like $\mathbf{G}_{[a,b]}$ in amortized constant time per sample.
- **Online STL robustness:** compute robustness with a **delay** equal to the future-horizon of the formula, since future values are needed before a verdict can be finalized.

---

### Observation and Instrumentation

How events reach the monitor determines both correctness and overhead.

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Source/bytecode instrumentation** | Insert probes at compile or load time (e.g., aspect-oriented weaving) | Fine-grained; requires access to code; can perturb timing |
| **Binary instrumentation / dynamic tracing** | Hook running binaries (e.g., eBPF, dynamic binary translation) | Works without source; overhead and stability vary |
| **Middleware/message tapping** | Subscribe to topics/messages (e.g., publish–subscribe topics in a robotics middleware) | Non-intrusive to component code; sees only exposed interfaces |
| **Hardware / bus monitoring** | Snoop a bus or trace port | Minimal perturbation; limited to visible signals |
| **Log analysis (offline)** | Check recorded logs after the fact | Zero runtime overhead; no real-time reaction |
| **Sensor/state sampling** | Periodically sample state variables | Simple; may miss events between samples (sampling gap) |

**Instrumentation concerns:**

- **Observability:** properties can only be checked over what is observable; unobservable state produces gaps.
- **Probe effect:** monitoring changes timing and can affect real-time behavior or even correctness.
- **Event ordering and timestamps:** in distributed or multi-threaded systems, the observed order may differ from the true causal order; clock synchronization and logical clocks (vector/Lamport clocks) matter.
- **Sampling vs. event-triggered:** sampled signals can miss short-lived violations between samples; the specification semantics (continuous vs. discrete-time) must match the observation model.

---

### Overhead, Scalability, and Resource Considerations

Monitors consume CPU, memory, and bandwidth. Key metrics and techniques:

- **Time overhead per event** (ideally constant and bounded, critical for hard real-time systems).
- **Memory footprint** (state size, window buffers, parametric instance count).
- **Space complexity of monitorable fragments:** for example, bounded-future MTL requires memory proportional to the largest interval bound times the sampling rate.
- **Reduction techniques:**
  - **Sampling** and **event filtering** (monitor only relevant events).
  - **Static analysis** to remove probes that cannot affect the property.
  - **Monitor-instance garbage collection** in parametric monitors (drop bindings that can no longer lead to a verdict change).
  - **Offloading** monitors to a separate core, thread, or dedicated hardware (FPGA) to isolate timing.
  - **Time-triggered / decoupled monitoring** to keep monitor timing independent of the monitored system.

**Real-time considerations:** for safety-critical systems, the monitor should have **bounded worst-case execution time (WCET)** and, ideally, not share failure modes with the monitored system (a monitor that crashes with the system provides no protection).

---

### Monitoring Modes: Online, Offline, and Enforcement

```mermaid
flowchart TD
    A[Monitoring mode] --> B[Offline]
    A --> C[Online]
    A --> D[Enforcement / Runtime assurance]
    B --> B1[Recorded logs, unbounded lookahead, richer analysis]
    C --> C1[Incremental, bounded resources, real-time verdicts]
    D --> D1[Detect and act: block, correct, or switch to safe controller]
    C --> C2[Passive: observe and report only]
```

- **Offline monitoring** checks recorded traces. It permits full-trace lookahead, complex analysis, and no runtime overhead, but cannot influence behavior. Common in post-mortem analysis, simulation regression, and field-data auditing.
- **Online monitoring** evaluates incrementally during execution with bounded memory and time. It supports timely alerts and reactions.
- **Enforcement (runtime enforcement / runtime assurance):** the monitor is coupled with an **enforcer** that modifies the system's behavior to preserve the property. Formal enforcement models include:
  - **Security automata / edit automata:** can *halt* execution (truncation), *suppress*, or *insert/edit* events.
  - **Shields:** in learning-enabled systems, a shield intercepts an action proposed by a learned policy and replaces it with a safe alternative when the proposed action would lead to a violation.
  - **Simplex / runtime assurance architecture:** a verified **safety controller** and a **decision module** monitor an unverified **performance controller**; on a predicted or detected violation, control switches to the safety controller.

Only **safety** properties are generally **enforceable** by truncation-style enforcers; enforcing some properties requires the ability to buffer or edit events, and not all properties are enforceable in practice (e.g., when the violating event has already taken physical effect).

---

### Application to Robotics and Cyber-Physical Systems

Typical monitored properties:

- **Safety envelopes:** speed, force, and workspace limits; minimum separation from humans and obstacles.
- **Timing and liveness-with-deadline:** control-loop deadlines, sensor freshness, message latency.
- **Protocol/state-machine conformance:** mission-mode sequencing, handshake and lifecycle correctness for components.
- **Plausibility and consistency checks:** sensor cross-validation, estimator consistency, actuator command versus achieved motion.
- **Mission-level requirements:** goal-reaching within a deadline, coverage or patrol requirements, expressed in STL or temporal logic.
- **Assumption monitoring:** checking that the *assumptions* under which offline verification was performed still hold at runtime (operating domain, noise bounds, model validity).

**Example**

A robotics-flavored monitor using STL-style robustness on a sampled speed/distance signal:

```python
from collections import deque

class BoundedGloballyMonitor:
    """
    Online monitor for G_[0,H] (margin(t) > 0), sampled every dt seconds.
    margin(t) is a real-valued signal, e.g. (distance - 0.5) or (v_max - speed).
    Reports the minimum robustness over the most recent window of H seconds.
    """
    def __init__(self, horizon_s: float, dt: float):
        self.window = int(round(horizon_s / dt)) + 1
        self.buf = deque()      # holds (index, value), values increasing
        self.i = 0

    def update(self, margin: float) -> float:
        # monotonic-deque sliding-window minimum: O(1) amortized per sample
        while self.buf and self.buf[-1][1] >= margin:
            self.buf.pop()
        self.buf.append((self.i, margin))
        while self.buf[0][0] <= self.i - self.window:
            self.buf.popleft()
        self.i += 1
        return self.buf[0][1]   # robustness of G over the window ending now

mon = BoundedGloballyMonitor(horizon_s=1.0, dt=0.1)
for d in [1.2, 1.0, 0.8, 0.6, 0.55, 0.7]:
    rho = mon.update(d - 0.5)                 # margin: distance above 0.5 m
    print(f"dist={d:.2f}  robustness={rho:+.2f}  ->", "OK" if rho > 0 else "VIOLATION")
```

**Output**

Robustness decreases as the distance approaches 0.5 m and remains positive here (minimum margin $+0.05$), which would signal a near-violation warning even though no violation occurred. A negative robustness would signal a violation.

---

### Runtime Verification for Learning-Enabled Components

Monitoring is a primary assurance strategy when formal verification of a neural network is infeasible.

- **Specification-based monitoring of outputs:** check that outputs and downstream behavior satisfy temporal/safety properties, treating the network as a black box.
- **Input/OOD monitoring:** detect inputs outside the training or verified operational domain (density estimation, feature-space distance, ensemble disagreement, conformal prediction) and trigger a fallback. [Inference] Detector reliability is itself an empirical claim that needs validation.
- **Uncertainty monitoring:** track predictive uncertainty; low-confidence periods raise alerts or switch modes.
- **Assumption monitoring for verified models:** confirm that runtime inputs and conditions remain inside the region where a verification result holds.
- **Perception-consistency monitors:** temporal consistency of detections and tracking (e.g., an object should not vanish within one frame).
- **Shielding and runtime assurance** around policies from reinforcement learning.

A key caveat: the monitor's own reliability becomes part of the safety case. Learned monitors need their own validation, and specification-based monitors are limited by what the specification captures.

---

### Handling Imperfect Observation and Uncertainty

Real monitoring rarely has perfect information.

- **Noisy or partial observation:** sensor noise can cause false alarms or missed violations. Approaches include robustness thresholds/margins, state estimation (filters) before monitoring, and probabilistic monitors that output a violation probability.
- **Missing events / lossy channels:** monitors can adopt conservative verdicts (treat missing data as potentially violating) or use three-valued logic to distinguish "unknown due to missing data."
- **Asynchrony and distribution:** decentralized monitoring (multiple monitors over local traces with communication) must cope with unsynchronized clocks and partial views; verdicts may be delayed or approximate.
- **Monitor false positives/negatives:** false positives reduce availability (unnecessary fallbacks); false negatives compromise safety. Thresholds trade one against the other.

---

### Evaluation Metrics for Monitors

| Metric | Meaning |
| --- | --- |
| **Detection latency** | Time between the actual violation (or its earliest determinable moment) and the verdict |
| **False-positive / false-negative rate** | Spurious alarms vs. missed violations (for imperfect observation or learned monitors) |
| **Overhead** | CPU, memory, and timing perturbation |
| **Verdict delay (lookahead)** | For future-time operators, the delay needed before a conclusive verdict |
| **Coverage of specification** | Fraction of requirements captured by monitored properties |
| **Robustness margin (quantitative)** | How close the system came to violating a property |

---

### Relation to Other V&V Techniques

- **Testing:** RV supplies an **oracle** for tests (automated pass/fail from a formal property) and enables checking of long or continuous runs. **Falsification** tools use STL robustness as an objective to search for violating inputs.
- **Model checking / static verification:** results are complementary; verified properties reduce what needs runtime checks, while monitors cover assumptions and unmodeled behaviors. **Runtime verification is also used to check that the assumptions of a static proof hold in operation.**
- **Simulation and hardware-in-the-loop:** the same specifications can monitor simulation, HIL, and field operation, giving traceability across V&V stages.
- **Fault detection and diagnosis (FDD) and anomaly detection:** RV is specification-driven; FDD and anomaly detection are typically model- or data-driven. They can be combined.
- **Safety cases and standards:** monitors can serve as **safety mechanisms** or **diagnostic coverage** elements in functional-safety arguments (e.g., under ISO 26262 or IEC 61508 style processes), but the monitor itself requires appropriate development rigor. [Unverified] The exact classification and credit given to monitors depends on the standard, integrity level, and assessor.

---

### Common Pitfalls

1. **Treating a $?$ verdict as safe.** An inconclusive verdict means "no violation yet," not "correct." State this explicitly in the assurance argument.
2. **Specifying non-monitorable properties.** Pure liveness cannot be conclusively violated at runtime; use bounded/timed variants.
3. **Semantics mismatch.** A specification interpreted over continuous time evaluated on sampled data, or finite-trace semantics applied to an infinite-run property, can give incorrect or misleading verdicts.
4. **Ignoring the observation gap.** Unobserved state, sampling, and instrumentation errors create blind spots.
5. **Unbounded monitor resources.** Parametric monitors and unbounded windows can exhaust memory; design with resource bounds.
6. **Probe effect.** Instrumentation can hide timing bugs or introduce new ones.
7. **No reaction plan.** A detected violation with no defined recovery is only diagnostic; define who acts, how fast, and to what safe state.
8. **Monitor is not independent of the monitored system.** Shared faults (same process, same clock, same bug) can disable both.
9. **Unverified monitors.** The monitor and the specification are software artifacts that can contain errors; validate them (test the monitor, review the specification, and, where critical, formally verify the monitor).
10. **Vacuous or wrong specifications.** A perfectly implemented monitor for the wrong property gives false assurance; specification validation is a separate activity.

---

### Design Checklist for Applying RV

1. **Elicit requirements** and identify which are runtime-checkable (safety, bounded liveness, assumptions).
2. **Choose the specification language** to match data types and timing (discrete events vs. real-valued signals vs. parametric data).
3. **Confirm monitorability** and define verdict semantics (two-, three-, or four-valued; quantitative robustness where useful).
4. **Define observability:** what events/signals, at what rate, with which timestamps and clocks.
5. **Select the monitor architecture:** in-process vs. separate component vs. hardware; centralized vs. decentralized.
6. **Bound resources** (time per event, memory) and evaluate the probe effect on real-time behavior.
7. **Define the reaction policy:** log, warn, degrade, recover, or enforce; specify the safe fallback and its own verification.
8. **Validate the monitor and specification** (unit tests with known-violating and known-satisfying traces, review, mutation-style checks).
9. **Integrate with the broader V&V plan:** reuse specifications in simulation, test oracles, and field monitoring; record verdicts for traceability.
10. **Plan for evolution:** version specifications, handle system updates, and re-validate monitors.

---

### Summary

Runtime verification bridges formal methods and practical operation: it converts formal specifications into executable monitors that judge actual executions, offering rigorous checking with modest cost and applicability to systems that resist exhaustive verification. Its guarantees are **trace-specific**, bounded by **specification quality, monitorability, and observability**. Effective use requires careful choice of specification language and semantics, awareness of overhead and observation limits, a defined reaction strategy, and validation of the monitor itself. In robotics and learning-enabled systems, RV is a central component of defense-in-depth assurance, complementing static verification, testing, and runtime enforcement architectures.

---

**Related Topics**

- LTL$_3$, RV-LTL, and monitorability theory
- Signal Temporal Logic (STL) robustness monitoring and falsification
- Stream-based runtime verification (Lola, RTLola, TeSSLa)
- Parametric and first-order temporal monitoring
- Runtime enforcement: edit automata, shields, and Simplex runtime assurance
- Decentralized and distributed runtime verification
- Instrumentation techniques (aspect-oriented, eBPF, middleware tapping)
- Monitoring of learning-enabled components (OOD detection, uncertainty, conformal prediction)
- Runtime monitoring in robotics middleware (ROS-based monitors, mission specification)
- Monitor verification and specification validation
- Assurance cases and safety standards for runtime monitors