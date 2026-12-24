## Runtime Verification


### Overview and Motivation

**Runtime verification (RV)** is a lightweight, dynamic verification technique that checks whether a *single observed execution* of a system satisfies a formal specification. A **monitor**, typically synthesized automatically from a temporal-logic or automata-based specification, observes the system's events or signals and emits a **verdict**. RV sits between testing (ad hoc oracles, no formal semantics) and exhaustive verification (model checking, theorem proving). It gives formal guarantees about the *observed trace*, not about all possible executions.

In Robotics & Automation, RV addresses gaps that static verification leaves open:

- **Unmodeled environment.** Sensor noise, human behavior, wear, and unanticipated physical interactions are hard to capture in a design-time model.
- **Unverifiable components.** Learned perception modules, third-party libraries, and legacy PLC code are often treated as black boxes.
- **Model-to-reality gap.** Even a proven model says nothing about whether the deployed system matches the model's assumptions.
- **Complexity.** Full-system verification of a ROS 2 graph or a multi-robot fleet is often infeasible, while monitoring is tractable.

**Key Points**

- RV answers "*does this execution satisfy the property?*", not "*do all executions satisfy it?*".
- A monitor can run **offline** (on recorded logs), **online** (alongside the live system), or **in the loop** (triggering a corrective action).
- RV complements rather than replaces model checking, theorem proving, and testing. The same specification can drive all four.
- Guarantees are relative to the **specification, the observation mechanism, and the monitor's correctness**.

### Foundational Concepts (Refresher)

**Trace.** A trace is a sequence (discrete time) or signal (continuous time) of observations. In discrete time, a trace $\sigma = \sigma_0\sigma_1\sigma_2\ldots$ has each $\sigma_i \subseteq AP$ as the set of atomic propositions true at step $i$. In continuous time, a signal is a function $x: \mathbb{R}_{\ge 0} \to \mathbb{R}^n$.

**Linear Temporal Logic (LTL).** A logic with operators $\mathbf{X}$ (next), $\mathbf{F}$ (eventually), $\mathbf{G}$ (always), and $\mathbf{U}$ (until), interpreted over *infinite* traces. **Metric Temporal Logic (MTL)** and **Signal Temporal Logic (STL)** add time bounds such as $\mathbf{G}_{[a,b]}$ and real-valued predicates over signals.

**Safety and liveness.** A *safety* property has violations witnessed by a finite prefix ("never two robots in one zone"). A *liveness* property can only be violated by an infinite behavior ("every request is eventually served"). This distinction is central to what a monitor can decide, as shown below.

**Monitorability.** A property is *monitorable* if every finite prefix can still be extended into one that yields a conclusive verdict, meaning the monitor is never permanently stuck in an inconclusive state.

### The Runtime Verification Problem

Given a specification $\varphi$ and a finite prefix $u = \sigma_0 \ldots \sigma_{n-1}$ observed so far, a monitor is a function $M_\varphi$ mapping $u$ to a verdict. The prefix is a finite object, while LTL semantics is defined on infinite words, so the verdict must say something about *all possible continuations*.

**Three-valued LTL semantics ($\text{LTL}_3$)** defines the verdict as:

$$[u \models \varphi] = \begin{cases} \top & \text{if } \forall w \in \Sigma^{\omega}.\ u\,w \models \varphi \\ \bot & \text{if } \forall w \in \Sigma^{\omega}.\ u\,w \not\models \varphi \\ ? & \text{otherwise} \end{cases}$$

- $\top$ (**satisfied**): every continuation satisfies $\varphi$. The property is permanently decided.
- $\bot$ (**violated**): no continuation can satisfy $\varphi$. The violation is irrevocable.
- $?$ (**inconclusive**): both outcomes are still possible.

The standard construction builds a finite-state **Moore machine** from $\varphi$ by combining the Büchi automata for $\varphi$ and $\neg\varphi$ and determinizing their *prefix* languages. Each state carries one of the three verdicts.

**Consequences for safety and liveness**

| Property class | Example | What a monitor can conclude |
| --- | --- | --- |
| Safety | $\mathbf{G}\,\neg collision$ | $\bot$ at the first violation, never $\top$ (always $?$ otherwise) |
| Co-safety | $\mathbf{F}\,goal\_reached$ | $\top$ once achieved, never $\bot$ |
| Bounded liveness | $\mathbf{F}_{[0,10]}\,ack$ | Both $\top$ and $\bot$ possible, since the deadline makes the property decidable on finite prefixes |
| Pure (unbounded) liveness | $\mathbf{G}\mathbf{F}\,at\_A$ | Always $?$ (not monitorable): no finite prefix decides it |

[Inference] Because unbounded liveness is not monitorable on finite traces, practical specifications for monitoring are typically rewritten with explicit deadlines (MTL/STL bounds), which matches the real-time nature of robotic requirements.

**Finite-trace semantics.** When a run ends (a mission finishes or a log is fully read), the trace is finite and complete. **LTL on finite traces (LTLf)** defines satisfaction on finite words, where the end of trace is definite, and the strong and weak "next" operators differ at the final position. Offline analysis of recorded logs commonly uses this semantics.

### Anatomy of an RV Framework

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-label="Runtime verification architecture (svg_diagram)">
<title>Runtime Verification Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Runtime Verification Architecture (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<rect x="30" y="120" width="190" height="110" rx="8" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="125" y="150" text-anchor="middle" font-weight="bold">System Under Observation</text>
<text x="125" y="172" text-anchor="middle">Robot, PLC, ROS 2 nodes,</text>
<text x="125" y="190" text-anchor="middle">simulator, or recorded log</text>



```
<rect x="290" y="120" width="170" height="110" rx="8" fill="#fdf0d5" stroke="#c48a1a" />
<text x="375" y="150" text-anchor="middle" font-weight="bold">Instrumentation</text>
<text x="375" y="172" text-anchor="middle">Event / signal extraction,</text>
<text x="375" y="190" text-anchor="middle">sampling, time-stamping,</text>
<text x="375" y="208" text-anchor="middle">predicate evaluation</text>

<rect x="530" y="120" width="170" height="110" rx="8" fill="#e3f4e1" stroke="#4c9a45" />
<text x="615" y="150" text-anchor="middle" font-weight="bold">Monitor</text>
<text x="615" y="172" text-anchor="middle">Automaton or recursive</text>
<text x="615" y="190" text-anchor="middle">evaluator synthesized</text>
<text x="615" y="208" text-anchor="middle">from specification</text>

<rect x="740" y="120" width="140" height="110" rx="8" fill="#fde2e0" stroke="#c0504d" />
<text x="810" y="150" text-anchor="middle" font-weight="bold">Verdict Handler</text>
<text x="810" y="172" text-anchor="middle">Log, alarm, degrade,</text>
<text x="810" y="190" text-anchor="middle">safe stop, or</text>
<text x="810" y="208" text-anchor="middle">switch controller</text>

<rect x="290" y="300" width="410" height="50" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="495" y="322" text-anchor="middle" font-weight="bold">Specification (LTL / MTL / STL / automata / stream language)</text>
<text x="495" y="340" text-anchor="middle">Compiled offline into the monitor</text>
```

</g>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#arr)">
<path d="M220 175 H288" />
<path d="M460 175 H528" />
<path d="M700 175 H738" />
<path d="M615 298 V232" />
<path d="M810 118 V70 H125 V118" />
</g>
<text x="470" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Optional feedback: enforcement or mitigation acts on the system</text>
</svg>

A complete RV pipeline has four concerns:

1. **Specification.** Properties expressed in a formal language (LTL, MTL, STL, regular expressions, stream equations, first-order temporal logics with data).
2. **Instrumentation.** Extracting events or signals from the system (code instrumentation, ROS topic subscription, bus sniffing, simulator hooks, log parsing) and mapping raw data to atomic propositions.
3. **Monitor synthesis.** Translating the specification into an executable monitor (finite-state machine, rewriting engine, or recursive robustness evaluator).
4. **Verdict handling.** Deciding what to do with the output: log, alert, trigger a safe state, or switch to a fallback controller.

### Specification Formalisms for Monitoring

#### Temporal Logics over Discrete Events

LTL, past-time LTL, MTL, and first-order extensions (for example, parametric or data-carrying events such as "for every robot id $r$, `request(r)` is followed by `grant(r)` within 5 seconds").

**Past-time LTL (ptLTL)** is especially convenient for monitoring because its semantics refers only to the history already observed. Its operators include $\mathbf{Y}\varphi$ (previously), $\mathbf{O}\varphi$ (once), $\mathbf{H}\varphi$ (historically), and $\varphi\ \mathbf{S}\ \psi$ (since). A future-time safety property $\mathbf{G}(\varphi)$ with $\varphi$ in ptLTL can be monitored by evaluating $\varphi$ at each step from a small Boolean state vector, in constant memory and time per step.

Example: "a grasp command must be preceded at some point by an object detection since the last release":

$$\mathbf{G}\Big( grasp \rightarrow \big(\neg release\ \mathbf{S}\ detect\big) \Big)$$

#### Signal Temporal Logic and Robustness Monitoring

STL is interpreted over real-valued signals. Atomic predicates have the form $\mu: f(x) \ge 0$, and temporal operators carry time intervals. The **quantitative robustness** $\rho(\varphi, x, t)$ gives the signed margin by which a signal satisfies ($\rho > 0$) or violates ($\rho < 0$) a formula:

$$\rho(\mu, x, t) = f(x(t)) \qquad \rho(\varphi \wedge \psi, x, t) = \min\big(\rho(\varphi,x,t),\ \rho(\psi,x,t)\big)$$



$$\rho(\mathbf{G}_{[a,b]}\varphi, x, t) = \inf_{t'\in[t+a,\,t+b]} \rho(\varphi, x, t') \qquad \rho(\mathbf{F}_{[a,b]}\varphi, x, t) = \sup_{t'\in[t+a,\,t+b]} \rho(\varphi, x, t')$$

For online monitoring of a bounded-horizon formula, the monitor reports either a **robustness interval** $[\rho_{\min}, \rho_{\max}]$ (the tightest bounds consistent with all continuations of the partial signal) or a delayed exact value once the horizon elapses. An interval whose lower bound is positive means "already satisfied", one whose upper bound is negative means "already violated", and an interval containing zero is inconclusive.

**Example**

A mobile manipulator with separation distance $d(t)$ (m) and end-effector speed $v(t)$ (m/s), requirement thresholds illustrative:

$$\varphi = \mathbf{G}\Big( \big(0.2 \le d(t) < 0.5\big) \rightarrow v(t) \le 0.25 \Big)$$

At time $t$, suppose $d = 0.4$ and $v = 0.30$. The implication's consequent has margin $0.25 - 0.30 = -0.05$, and its antecedent is true with margin $\min(0.4 - 0.2,\ 0.5 - 0.4) = 0.1$. Robustness of the implication, written as $\neg A \vee C$, is $\max(-0.1,\ -0.05) = -0.05$. The monitor reports $\rho = -0.05$ at this instant, and since the top-level operator is $\mathbf{G}$ the overall robustness is at most $-0.05$, so a violation is reported.

#### Stream Runtime Verification

**Stream-based specification languages** describe monitors as *equations over streams*. Input streams carry observations, output streams are defined by expressions over current and past values of other streams, and *trigger* conditions emit verdicts. This generalizes temporal logics with arbitrary data computation (counters, statistics, sliding windows, filters).

Illustrative stream specification (pseudo-syntax in the style of Lola/RTLola/Copilot):



```
input  dist : Float64
input  speed : Float64

output too_close  := dist < 0.5
output over_speed := too_close && speed > 0.25
output violations := violations.offset(by: -1, or: 0) + if over_speed then 1 else 0

trigger violations > 3 "repeated speed violation near human"
```

**Copilot** (used in NASA research), **RTLola**, and **Lola** are examples of stream-based languages. Copilot generates constant-time, constant-memory C monitors suited to embedded targets. Exact syntax varies by language and version, so check the tool documentation.

#### Regular Expressions and Automata

Properties over event sequences can be written as regular expressions or finite automata, for example a required handshake order `cmd ack execute done`. A **violation automaton** has a dedicated rejecting sink state. Simple, explicit, and efficient, but limited to regular (non-parametric, data-free) behaviors unless extended with counters or data.

### Monitor Synthesis Techniques

| Technique | Idea | Typical Use |
| --- | --- | --- |
| **Automata-based** | Compile the specification to a Moore machine or DFA, one transition per event | LTL₃, regular properties, PLC-friendly |
| **Rewriting / formula progression** | Rewrite the formula at each step into the residual obligation $\varphi \mapsto \varphi'$, reporting $\top$ or $\bot$ when it reduces to a constant | Flexible, handles rich logics, memory can grow |
| **Dynamic programming over history (ptLTL)** | Keep one Boolean per subformula and update from the previous vector | Constant memory and time per event |
| **Interval / sliding-window algorithms (MTL, STL)** | Maintain monotone queues of min/max values over time windows | Efficient online STL robustness |
| **Stream compilation** | Compile stream equations to imperative code with fixed buffers | Embedded, hard real-time |
| **Symbolic / SMT-based** | Delegate first-order or data constraints to a solver | Data-rich properties, slower |

**Formula progression** deserves detail. For a formula $\varphi$ and the next observation $\sigma$, define $\text{prog}(\varphi, \sigma)$ so that $\sigma\,w \models \varphi$ iff $w \models \text{prog}(\varphi,\sigma)$:

$$\text{prog}(p, \sigma) = \begin{cases}\top & p \in \sigma \\ \bot & p \notin \sigma\end{cases} \qquad \text{prog}(\mathbf{X}\varphi, \sigma) = \varphi$$



$$\text{prog}(\varphi\ \mathbf{U}\ \psi, \sigma) = \text{prog}(\psi,\sigma) \ \vee\ \big(\text{prog}(\varphi,\sigma) \wedge (\varphi\ \mathbf{U}\ \psi)\big)$$



$$\text{prog}(\mathbf{G}\varphi, \sigma) = \text{prog}(\varphi,\sigma) \wedge \mathbf{G}\varphi \qquad \text{prog}(\mathbf{F}\varphi, \sigma) = \text{prog}(\varphi,\sigma) \vee \mathbf{F}\varphi$$

After each event the monitor replaces its current formula with the progressed, simplified formula. If it simplifies to $\bot$, the violation is reported at once.

**Worked progression example.** Property $\mathbf{G}(req \rightarrow \mathbf{F}_{\le 2}\, ack)$ in discrete steps, where $\mathbf{F}_{\le 2}\,ack \equiv ack \vee \mathbf{X}\,ack \vee \mathbf{X}\mathbf{X}\,ack$.

| Step | Observation | Residual formula after the step |
| --- | --- | --- |
| 0 | $\{req\}$ | $\mathbf{X}\,ack \vee \mathbf{X}\mathbf{X}\,ack$ (obligation pending) $\wedge\ \mathbf{G}(\ldots)$ |
| 1 | $\{\}$ | $ack \vee \mathbf{X}\,ack$ $\wedge\ \mathbf{G}(\ldots)$ |
| 2 | $\{\}$ | $ack$ $\wedge\ \mathbf{G}(\ldots)$ |
| 3 | $\{\}$ | $\bot$ (deadline missed, violation) |

If $ack$ had been observed at step 1 or 2, the obligation would have reduced to $\top$ and the monitor would continue with only $\mathbf{G}(\ldots)$.

### Online vs. Offline vs. In-the-Loop Monitoring

| Mode | Data source | Latency | Typical use |
| --- | --- | --- | --- |
| **Offline** | Recorded logs (for example ROS bag, CSV, black-box recorder) | None (post-mortem) | Test analysis, incident investigation, regression, simulation oracles |
| **Online (passive)** | Live stream, monitor observes only | Must keep up with event rate | Alarms, dashboards, diagnostics, certification evidence |
| **Online (active / enforcement)** | Live stream plus authority to act | Must be bounded and deterministic | Safe stop, mode switch, command filtering |
| **Hardware-based** | Bus taps, FPGA | Very low | Hard real-time, isolation from software faults |

**Design choices for online monitors:**

- **Synchronous vs. asynchronous.** A synchronous monitor is invoked at each control step (deterministic, lower overhead in the loop). An asynchronous monitor runs in a separate thread, process, or device (better isolation, but it introduces latency and possible event reordering).
- **Time-triggered vs. event-triggered sampling.** Time-triggered sampling bounds monitor load but may miss short events between samples. Event-triggered sampling captures everything but can overload the monitor during bursts.
- **Centralized vs. decentralized.** Multi-robot systems may use local monitors that exchange summaries, because a central monitor is a communication bottleneck and single point of failure.

### Runtime Enforcement and Runtime Assurance

**Runtime enforcement** goes beyond detection: an **enforcer** modifies the execution (suppressing, delaying, inserting, or substituting events or commands) so that the output satisfies the specification.

- A **shield** (in safe reinforcement learning) sits between a learned policy and the actuators, overriding actions that would leave the safe set. It is typically synthesized from a safety automaton or a game abstraction.
- A **safety filter** (for example, using control barrier functions) minimally modifies a nominal command $u_{nom}$ to satisfy a safety constraint. A common formulation solves the quadratic program:

$$u^{*} = \arg\min_{u}\ \|u - u_{nom}\|^{2} \quad \text{s.t.}\quad \dot{h}(x,u) \ge -\alpha\big(h(x)\big)$$

where $h(x) \ge 0$ defines the safe set and $\alpha$ is an extended class-$\mathcal{K}$ function.

- The **simplex architecture** pairs a high-performance unverified controller with a verified safety controller and a decision module that switches to the safe controller when the monitor predicts imminent violation.

**Key Points**

- Detection is passive and always safe to add. Enforcement changes behavior, so the enforcer itself must be verified, and it must not destabilize the system or create deadlocks.
- A switching decision must trigger *early enough*: the monitor must flag the condition with enough remaining margin for the fallback controller to recover safely. This is a timing and reachability argument, not just a logical one.
- Enforcement guarantees hold only under the assumptions about actuator authority, latency, and the fallback controller's recoverable region.

### Runtime Verification for Robotics and Automation

#### ROS and ROS 2

Monitors are commonly implemented as ROS nodes that subscribe to topics (and sometimes services and actions), convert messages to atomic propositions or signals, evaluate the specification, and publish verdicts.

- **ROSMonitoring** is a framework that intercepts ROS messages and checks them against specifications, supporting both passive and intervening monitors.
- **ROSRV** is an earlier approach that instruments ROS communication for monitoring and safety.
- **RTAMT** provides STL monitoring libraries (Python and C++) with bindings usable in ROS nodes.
- **R2U2** is a real-time, resource-constrained monitor for temporal logic and probabilistic reasoning, used in UAS research.

[Unverified] Tool feature sets, ROS distribution support, and maintenance status change between releases. Confirm current compatibility with your ROS 2 distribution before adoption.

**Practical ROS 2 pitfalls:**

- Message timestamps: prefer the *header stamp* (source time) over *receipt time* to avoid distortion from middleware jitter.
- Out-of-order or dropped messages under best-effort QoS can produce spurious violations or hide real ones. Specify QoS deliberately and treat loss as part of the observation model.
- Clock domains: simulated time (`use_sim_time`) versus wall time must be consistent across the monitor and the system.

#### PLC and Industrial Automation

Monitors for IEC 61131-3 systems are often implemented as additional function blocks executing in the scan cycle, observing I/O and internal variables. A monitor compiled to Structured Text must respect **bounded execution time** per scan, so constant-memory, constant-time approaches (ptLTL dynamic programming, compiled stream monitors) are preferred.

#### Autonomous Vehicles, UAVs, and Learning-Enabled Components

- **Perception monitors** check properties of neural network outputs over time (temporal consistency of detections, plausibility against map or physics), often written in STL or stream languages.
- **Out-of-distribution and confidence monitors** flag inputs that differ from training data. These are statistical and differ from logic-based monitors in that they have no formal guarantee of exact correctness.
- Learning-enabled controllers are commonly wrapped with a runtime assurance layer, because formal verification of the learned component itself is difficult.

### Worked Examples

#### Example 1: Finite-State Monitor for a Handshake Protocol

**Specification (safety, informal):** after `cmd`, the next relevant event must be `ack` before any second `cmd`; `execute` may occur only after `ack`.

Mermaid diagram of the violation automaton:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitAck: cmd
    WaitAck --> Acked: ack
    WaitAck --> Violation: cmd
    WaitAck --> Violation: execute
    Acked --> Idle: execute
    Acked --> Violation: cmd
    Idle --> Violation: ack
    Idle --> Violation: execute
    Violation --> Violation: any
```

**Output (illustrative)**

| Event sequence | Final verdict |
| --- | --- |
| `cmd, ack, execute, cmd, ack, execute` | $?$ (no violation so far, safety property never reaches $\top$) |
| `cmd, cmd` | $\bot$ at the second `cmd` |
| `cmd, execute` | $\bot$ at `execute` (executed before ack) |

#### Example 2: ptLTL Monitor in Constant Memory

Property: "the gripper may close only if an object was detected since the last open."

$$\mathbf{G}\big( close \rightarrow (\neg open\ \mathbf{S}\ detect)\big)$$

The monitor keeps one Boolean state $s$ for the subformula $\neg open\ \mathbf{S}\ detect$ and updates it each step:

$$s_{k} = detect_k\ \vee\ \big(\neg open_k \wedge s_{k-1}\big), \qquad s_{-1} = \text{false}$$

The monitor reports $\bot$ at step $k$ if $close_k \wedge \neg s_k$. Memory is one bit and time is constant per step, which suits a PLC scan cycle or microcontroller.

```python
# Illustrative monitor for: G( close -> (not open) S detect )
class GripperMonitor:
    def __init__(self):
        self.s = False          # state of (not open) S detect

    def step(self, detect: bool, open_: bool, close: bool) -> str:
        self.s = detect or ((not open_) and self.s)
        if close and not self.s:
            return "VIOLATED"
        return "OK"             # safety: never permanently "SATISFIED"

m = GripperMonitor()
trace = [
    dict(detect=False, open_=True,  close=False),
    dict(detect=True,  open_=False, close=False),
    dict(detect=False, open_=False, close=True),   # allowed
    dict(detect=False, open_=True,  close=False),  # opened again
    dict(detect=False, open_=False, close=True),   # violation: no detection since open
]
print([m.step(**e) for e in trace])
```

**Output**



```
['OK', 'OK', 'OK', 'OK', 'VIOLATED']
```

The third step is allowed because $s = \text{true}$ from the detection at step 1 with no `open` since. After the `open` at step 3, $s$ becomes false, so `close` at step 4 violates the property.

#### Example 3: Online STL Robustness for a Speed Limit

Requirement: $\varphi = \mathbf{G}_{[0,\infty)}\big(v(t) \le v_{max}\big)$ with $v_{max} = 1.0$ m/s.

The per-sample robustness is $\rho_k = v_{max} - v_k$, and the running robustness of the $\mathbf{G}$ operator is the running minimum:

$$\rho_{\mathbf{G}}(k) = \min_{j \le k} \big(v_{max} - v_j\big)$$

```python
# Illustrative online monitor for G(v <= vmax) with running robustness
def monitor_speed(samples, vmax=1.0):
    rho_min = float("inf")
    out = []
    for k, v in enumerate(samples):
        rho_min = min(rho_min, vmax - v)
        out.append((k, round(rho_min, 3), "VIOLATED" if rho_min < 0 else "OK"))
    return out

for row in monitor_speed([0.4, 0.9, 1.05, 0.7]):
    print(row)
```

**Output**



```
(0, 0.6, 'OK')
(1, 0.1, 'OK')
(2, -0.05, 'VIOLATED')
(3, -0.05, 'VIOLATED')
```

The running minimum stays at $-0.05$ after the exceedance because an unbounded $\mathbf{G}$ cannot be repaired by later good samples. The graded value also shows the margin shrinking before the actual violation, which can be used for early warnings.

#### Example 4: Bounded-Response Monitor with Deadline

Property: $\mathbf{G}\big(alarm \rightarrow \mathbf{F}_{[0,0.3]}\ (speed \le 0.01)\big)$ (after an alarm, the robot must be stopped within 0.3 s).

```python
# Illustrative discrete-time monitor; timestamps in seconds, sorted ascending
class StopDeadlineMonitor:
    def __init__(self, deadline=0.3, eps=0.01):
        self.deadline, self.eps = deadline, eps
        self.pending = []                      # alarm times with unmet obligation

    def step(self, t, alarm, speed):
        if alarm:
            self.pending.append(t)
        if speed <= self.eps:
            self.pending.clear()               # all pending obligations satisfied
        if any(t - t0 > self.deadline for t0 in self.pending):
            return "VIOLATED"
        return "OK"
```

**Key Points**

- Each alarm creates an obligation with an absolute deadline $t_0 + 0.3$. The monitor holds the earliest unmet deadline, so memory is bounded by the alarm rate times the deadline window.
- A stop observed at or after the alarm satisfies all pending obligations created at or before that time, which is why clearing the list is sound here. Changing the operator or interval changes this argument, so re-derive it for each property.
- Timing resolution matters. With a 50 ms sampling period the monitor cannot certify a 0.3 s deadline more precisely than one sample.

### Workflow: From Requirement to Deployed Monitor

```mermaid
flowchart TD
    A["Safety requirements and hazard analysis"] --> B["Formalize: LTL, MTL, STL, or stream spec"]
    B --> C{"Monitorability and realizability check"}
    C -->|"Not monitorable, unbounded liveness"| B
    C -->|"Monitorable"| D["Define observation model: signals, events, sampling, clocks"]
    D --> E["Synthesize monitor: automaton, progression, or stream compiler"]
    E --> F["Validate monitor offline: traces with known verdicts, mutation of traces"]
    F --> G{"Verdicts correct?"}
    G -->|"No"| B
    G -->|"Yes"| H["Integrate: ROS node, PLC block, or hardware monitor"]
    H --> I["Measure overhead, latency, and worst-case execution time"]
    I --> J{"Within real-time budget?"}
    J -->|"No"| K["Simplify spec, reduce events, or move to async or hardware"]
    K --> E
    J -->|"Yes"| L["Deploy with verdict handler: log, alarm, or enforce"]
    L --> M["Collect violations and near-miss robustness data"]
    M --> N["Refine specification and environment model"]
    N --> B
```

### Challenges and Pitfalls

- **Observation gap.** A monitor sees only what is instrumented. Unobserved state, sensor faults, and time quantization can make a monitor say "satisfied" while reality violates the property.
- **Specification quality.** Vacuous, over-permissive, or overly strict specifications are as dangerous as in static verification. Validate each specification against known-good and known-bad traces.
- **Overhead and interference.** Instrumentation can change timing (the "probe effect"). Use bounded-time monitors and measure worst-case execution time on the target.
- **Time handling.** Clock skew between components, jitter, and out-of-order events require an explicit timing model. Distributed monitors need a defined notion of global time or a partial-order semantics.
- **Monitorability limits.** Pure liveness cannot be decided on finite prefixes. Re-express it with deadlines or restrict it to finite-trace (LTLf) offline analysis.
- **Verdict latency for future operators.** A formula with $\mathbf{F}_{[0,b]}$ cannot be fully evaluated at time $t$ until $t+b$. The monitor must either delay or report interval or partial verdicts.
- **Monitor correctness.** The monitor is itself software in the trusted computing base. Generate it from the specification where possible, and test or verify the generator.
- **False alarms.** Noise near thresholds can produce chatter. Techniques include debouncing, hysteresis, and using robustness margins rather than raw Boolean verdicts.
- **Enforcement side effects.** An enforcer that overrides commands can cause oscillation, deadlock, or loss of stability if not designed together with the controller.
- **Learned components.** Statistical monitors for neural networks offer probabilistic, not absolute, guarantees.

### Comparison with Other Verification Techniques

| Aspect | Runtime Verification | Model Checking | Deductive Verification | Testing |
| --- | --- | --- | --- | --- |
| Object analyzed | Actual execution (trace) | Model of all executions | Model or code, all executions | Sampled executions |
| Coverage claim | The observed run only | All behaviors of the model | All behaviors (relative to spec and TCB) | Only tested scenarios |
| State explosion | None (per-trace) | Major concern | Not applicable | Not applicable |
| Needs a model? | No | Yes | Yes | No |
| Handles black boxes | Yes | Hard | Hard | Yes |
| Runs in deployment | Yes | No | No | Usually no |
| Main limitation | Detects but cannot prove absence | Abstraction gap, scale | Human effort | No exhaustiveness |

A common combined strategy is: prove the critical core deductively, model-check the discrete control logic, and deploy runtime monitors to detect violations of the *assumptions* and properties that the static analysis depends on.

### Tooling Landscape

| Purpose | Representative Tools |
| --- | --- |
| Temporal logic monitoring (discrete) | LamaConv and LTL₃ tooling, MonPoly (first-order temporal), DejaVu, Larva, MarQ |
| Stream-based monitoring | Copilot, RTLola, Lola, TeSSLa |
| STL / signal monitoring | RTAMT, Breach, S-TaLiRo (falsification and monitoring) |
| Embedded and resource-constrained | R2U2, Copilot-generated C |
| ROS integration | ROSMonitoring, ROSRV |
| Java / software instrumentation | JavaMOP, Larva |
| Hybrid-system model monitors | ModelPlex (from the differential dynamic logic line of work) |
| Requirement capture feeding monitors | FRET (structured natural language to temporal logic) |

Capabilities, supported logics, and maintenance status vary by tool and version, so verify against current documentation before adopting one in a safety-critical pipeline.

### Standards and Assurance Considerations

[Inference] RV evidence can contribute to a safety case as a *runtime safety measure* or as evidence that design-time assumptions hold in operation, but acceptance depends on the applicable standard, the integrity level, and the assessor. The monitor itself typically needs to be developed and qualified at an integrity level commensurate with the safety function it supports, particularly if it triggers a safe-state transition (for example, in the IEC 61508 and ISO 13849 families for machinery and industrial automation, and ISO 26262 for road vehicles). Independence between the monitored function and the monitor is a common design goal, since shared faults can disable both.

**Conclusion**

Runtime verification brings formal specifications into operation: a monitor synthesized from temporal logic, signal logic, or stream equations continuously checks the real system against its requirements, and optionally enforces them. Its strengths are scalability, applicability to black-box and learned components, and the ability to detect when the deployed system or environment departs from design-time assumptions. Its limits are equally important: it reasons about observed traces rather than all behaviors, unbounded liveness is not monitorable on finite prefixes, and guarantees depend on the observation model, timing assumptions, and monitor correctness. Practical success comes from choosing monitorable, time-bounded specifications, engineering the instrumentation and clock model carefully, bounding monitor overhead, validating monitors against labeled traces, and integrating verdicts into a well-designed mitigation or runtime assurance architecture.

**Related Topics**

- Monitorability theory and the safety/liveness landscape on finite and infinite traces
- Signal temporal logic: robustness semantics, falsification, and parameter mining
- Stream runtime verification (Lola, RTLola, Copilot) and code generation for embedded targets
- Runtime enforcement: edit automata, shields, and control barrier function safety filters
- Simplex and runtime assurance architectures with verified fallback controllers
- Decentralized and distributed runtime verification for multi-robot systems
- Runtime verification of ROS 2 systems, behavior trees, and PLC programs
- Monitoring learning-enabled components and out-of-distribution detection
- Hybrid-system monitor synthesis (ModelPlex) and conformance checking between model and reality
- Specification mining and trace-based anomaly detection from operational data