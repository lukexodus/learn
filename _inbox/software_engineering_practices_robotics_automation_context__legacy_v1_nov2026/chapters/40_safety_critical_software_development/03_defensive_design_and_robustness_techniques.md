## Defensive Design and Robustness Techniques


### Purpose and Scope

Robots and automated machines run in conditions their designers cannot fully control: noisy sensors, flaky buses, bad configuration, partial power loss, bit flips, late messages, operator mistakes and plain software defects. **Defensive design** is the practice of building software that assumes these things will happen and contains their effects. **Robustness** is the resulting property: the system keeps behaving acceptably, or moves to a safe state, when inputs, environment or its own components are not as expected.

This reference covers:

- The fault, error and failure chain, and where defensive barriers sit in it.
- The main technique families: validation, assertions, error handling, safe-state design, data integrity, control-flow and timing supervision, redundancy, degradation, resource and numerical robustness, and robust communication.
- How these techniques map to functional safety standards.
- How to verify defensive code, including fault injection and fuzzing.
- Six runnable worked examples in C and C++17.

> Standard clause content, tool behavior and compiler behavior vary by edition, vendor and version. Behavior described for code examples may differ between compilers, optimization levels and targets. Confirm normative requirements against the current standards and your certification body.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Defensive programming / design** | Writing and structuring software to detect and handle invalid inputs, internal inconsistencies and component failures instead of assuming they cannot occur. |
| **Robustness** | The degree to which a system operates correctly in the presence of invalid inputs or stressful environmental conditions (the classic IEEE definition). |
| **Fault** | The cause of an error: a software defect, a hardware failure, a bad input, an electromagnetic upset. |
| **Error** | A deviation of internal state or data from what is correct, caused by a fault. |
| **Failure** | A deviation of delivered service from the specification, visible at the system boundary. |
| **Fault tolerance** | Continuing to deliver the service (possibly degraded) despite faults. |
| **Fail-safe** | On failure, the system reaches or stays in a state that does not cause unacceptable harm. |
| **Fail-silent** | On failure, the component stops producing outputs rather than producing wrong ones. |
| **Fail-operational** | On failure, the system continues the function at full or reduced capability. |
| **Graceful degradation** | Controlled loss of capability (lower speed, fewer features) instead of abrupt total failure. |
| **Safe state** | A condition in which the hazard is not present or is controlled, for example drives de-energized and brakes applied. |
| **Plausibility check** | A test that a value is credible given physics, history or other signals, beyond mere range. |
| **Fault tolerant time interval (FTTI)** | The time between a fault occurring and a hazardous event if no reaction occurs. Detection plus reaction must fit inside it. |
| **Fault containment region** | A boundary within which a fault is prevented from propagating. |
| **Common cause failure (CCF)** | A single cause that defeats multiple redundant channels. |
| **Watchdog** | A supervisor, ideally independent of the supervised code, that forces a reaction when expected activity does not occur in time. |
| **Black channel** | A communication approach in which the safety layer detects all transport errors itself and does not trust the underlying channel. |

---

### Design Principles

| Principle | Meaning in practice |
| --- | --- |
| **Trust boundaries** | Treat everything that crosses a boundary (sensor, bus, file, network, user, another partition) as untrusted until validated. |
| **Fail-safe defaults** | Any unspecified, unexpected or corrupted condition leads to the safe state. Permission to act must be earned by passing checks. |
| **Detect, contain, react** | Every defensive mechanism needs all three: a detection method, a boundary to limit propagation, and a defined reaction. Detection without a reaction is only logging. |
| **Simplicity** | Defensive code is itself code. Small, analyzable mechanisms beat clever ones. |
| **Independence** | A monitor that shares the same failure causes as the thing it monitors is weak. Use independent clocks, memory, power or implementation where the risk justifies it. |
| **Bounded behavior** | Bound loops, queues, retries, stack depth, execution time and memory. Unbounded behavior cannot be proven safe. |
| **Least privilege and least interaction** | Narrow interfaces, single-writer data, minimal shared state, no direct non-safety access to safety data. |
| **Explicit states and modes** | Make states enumerated and reachable only through defined transitions. |
| **Strict acceptance** | In safety paths, accept only what the specification allows. Be conservative in what you accept, not liberal. |
| **Fail fast in development, fail safe in the field** | Debug builds should stop loudly at the first inconsistency. Released safety builds must reach a defined safe reaction, not undefined behavior. |

**Defensive versus offensive programming.** *Offensive* programming makes bugs crash visibly during development so they get fixed. *Defensive* programming keeps the deployed system safe. Both apply: assert aggressively in development, and in deployment convert the same conditions into defined reactions. Defensive code that silently masks a defect, so that nobody ever learns it exists, is an anti-pattern (see Pitfalls).

---

### The Fault, Error and Failure Chain

Defensive mechanisms are **barriers** placed along the chain from fault to hazardous event.

```mermaid
flowchart LR
    F["Fault: defect, bit flip, bad input, sensor drift"] --> B1{"Prevention and input validation"}
    B1 -- "blocked" --> N["No error created"]
    B1 -- "passes" --> E["Error in internal state or data"]
    E --> B2{"Detection: checks, CRC, comparison, monitors"}
    B2 -- "detected" --> R["Containment and reaction: recovery, degradation, safe state"]
    B2 -- "undetected" --> X["Failure at the service boundary"]
    X --> H["Hazardous event"]
    R --> S["Safe state reached within FTTI"]
```

The timing requirement for the right-hand path can be written as:

$$t_{detect} + t_{react} \le \text{FTTI}$$

where $t_{detect}$ is the worst-case time to detect the error and $t_{react}$ is the worst-case time for the reaction to take effect (for example drives reaching safe torque off). Every supervision period, filter confirmation count and communication timeout contributes to $t_{detect}$.

---

### Illustration: Defensive Layers in a Control Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Defensive Layers in a Control Path (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Defensive Layers in a Control Path (svg_diagram)</text>
<rect x="20" y="50" width="128" height="90" rx="6" fill="#eef3fb" stroke="#2f5597" />
<text x="84" y="72" text-anchor="middle" fill="#111111" font-weight="bold">1 Boundary</text>
<text x="84" y="92" text-anchor="middle" fill="#111111" font-size="11">range, rate, units</text>
<text x="84" y="108" text-anchor="middle" fill="#111111" font-size="11">freshness, format</text>
<text x="84" y="124" text-anchor="middle" fill="#111111" font-size="11">authentication</text>
<rect x="168" y="50" width="128" height="90" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="232" y="72" text-anchor="middle" fill="#111111" font-weight="bold">2 Integrity</text>
<text x="232" y="92" text-anchor="middle" fill="#111111" font-size="11">CRC, sequence count</text>
<text x="232" y="108" text-anchor="middle" fill="#111111" font-size="11">complementary data</text>
<text x="232" y="124" text-anchor="middle" fill="#111111" font-size="11">ECC, memory tests</text>
<rect x="316" y="50" width="128" height="90" rx="6" fill="#fdf1e3" stroke="#b36b00" />
<text x="380" y="72" text-anchor="middle" fill="#111111" font-weight="bold">3 Logic</text>
<text x="380" y="92" text-anchor="middle" fill="#111111" font-size="11">invariants, assertions</text>
<text x="380" y="108" text-anchor="middle" fill="#111111" font-size="11">plausibility, voting</text>
<text x="380" y="124" text-anchor="middle" fill="#111111" font-size="11">state validity</text>
<rect x="464" y="50" width="128" height="90" rx="6" fill="#f3e5f5" stroke="#7b1fa2" />
<text x="528" y="72" text-anchor="middle" fill="#111111" font-weight="bold">4 Supervision</text>
<text x="528" y="92" text-anchor="middle" fill="#111111" font-size="11">windowed watchdog</text>
<text x="528" y="108" text-anchor="middle" fill="#111111" font-size="11">flow checkpoints</text>
<text x="528" y="124" text-anchor="middle" fill="#111111" font-size="11">deadlines, heartbeats</text>
<rect x="612" y="50" width="128" height="90" rx="6" fill="#fdecea" stroke="#c62828" />
<text x="676" y="72" text-anchor="middle" fill="#111111" font-weight="bold">5 Reaction</text>
<text x="676" y="92" text-anchor="middle" fill="#111111" font-size="11">reject, hold, retry</text>
<text x="676" y="108" text-anchor="middle" fill="#111111" font-size="11">degrade, latch fault</text>
<text x="676" y="124" text-anchor="middle" fill="#111111" font-size="11">safe state</text>
<line x1="148" y1="95" x2="168" y2="95" stroke="#444444" marker-end="url(#arrD)" />
<line x1="296" y1="95" x2="316" y2="95" stroke="#444444" marker-end="url(#arrD)" />
<line x1="444" y1="95" x2="464" y2="95" stroke="#444444" marker-end="url(#arrD)" />
<line x1="592" y1="95" x2="612" y2="95" stroke="#444444" marker-end="url(#arrD)" />
<rect x="20" y="170" width="720" height="50" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="380" y="192" text-anchor="middle" fill="#111111" font-weight="bold">Cross-cutting: diagnostics, event logging, fault latching, reset policy</text>
<text x="380" y="210" text-anchor="middle" fill="#111111" font-size="11">Every layer reports to the same fault management function, which decides the reaction</text>
</svg>

---

### Catalog of Techniques

| Family | Typical techniques | Detects or prevents | Main limitation |
| --- | --- | --- | --- |
| **Input and interface validation** | Range, rate-of-change, plausibility, freshness, format, enumerated value checks | Bad sensor data, wrong units, stale or malformed commands | Cannot detect plausible but wrong values |
| **Assertions and contracts** | Preconditions, postconditions, invariants with defined reaction | Logic errors, violated assumptions | Need a reaction path. Coverage of rarely-true branches is hard |
| **Error handling and recovery** | Status codes, error propagation, bounded retry, fallback, latching | Transient and permanent faults | Recovery code is rarely exercised and often buggy |
| **Safe-state design** | Fail-safe defaults, de-energize-to-safe, latched faults, explicit reset | Unsafe behavior after any detected fault | Requires a safe state that is actually reachable |
| **Data integrity** | CRC, checksums, parity, ECC, complementary storage, duplicate storage | Memory corruption, transmission errors | Detects only error types the code is strong against |
| **Control-flow and time supervision** | Watchdogs (simple, windowed, question-and-answer), program-flow checkpoints, deadline monitors, heartbeats | Hangs, skipped steps, runaway loops, late execution | Needs independence and correct timing budgets |
| **Redundancy and diversity** | Dual-channel comparison, 2oo3 voting, diverse implementations | Random hardware faults, some systematic faults | Cost, complexity, common cause failures |
| **Containment and degradation** | Partitioning, bulkheads, circuit breakers, reduced-capability modes | Fault propagation, cascading failure | Degraded modes need their own safety argument |
| **Resource robustness** | Static allocation, bounded queues, stack and heap limits, overload shedding | Exhaustion, fragmentation, priority problems | Requires worst-case analysis |
| **Numerical robustness** | Overflow checks, saturation, NaN and infinity checks, anti-windup, outlier rejection | Arithmetic failure, unstable control | Compiler flags can undermine checks |
| **Robust communication** | Sequence numbers, CRC, timeouts, authentication, black channel, bounded retransmission | Loss, corruption, duplication, delay, replay, masquerade | Does not make the underlying transport reliable |

---

### Input and Interface Validation

Validation belongs at every **trust boundary**: hardware drivers, fieldbus gateways, parameter loaders, inter-process messages, and the interface from a non-safety partition into a safety partition.

#### Validation Checks

| Check | Question | Example in robotics |
| --- | --- | --- |
| **Type and format** | Is the message well formed (length, version, enumerations)? | Reject a frame shorter than its header. |
| **Range** | Within physical and configured limits? | Joint velocity within ±limit. |
| **Finite and valid number** | Not NaN, not infinity, not denormal where that matters? | Reject NaN setpoints from a planner. |
| **Rate of change** | Could the quantity physically change this fast? | Speed step limited by maximum acceleration. |
| **Freshness** | Is the data recent enough? | Reject a command older than 50 ms. |
| **Ordering and duplication** | Newer than the previous one? Not replayed? | Sequence counter or timestamp must advance. |
| **Cross-check** | Consistent with another independent signal? | Encoder velocity versus motor current model. |
| **Mode validity** | Allowed in the present mode? | Teach-mode commands rejected in automatic mode. |
| **Authenticity** | From an authorized source? | Signed configuration or firmware images. |

#### Reject, Clamp or Hold?

| Reaction | Use when | Caution |
| --- | --- | --- |
| **Reject and hold last valid value** | Brief glitch tolerable, last value still safe | Bound the hold duration. A held value goes stale. |
| **Reject and substitute a safe default** | A safe value exists (zero velocity) | The default must be safe in every mode. |
| **Clamp (saturate)** | Value slightly out of range and clamping is physically safe | Clamping hides a possible upstream defect. Count and report it. |
| **Reject and enter safe state** | Safety-critical input is invalid or repeated violations occur | Requires a defined reset path. |

Choose per signal and document the choice in the requirements. A reaction applied to many signals without analysis (for example clamping everything) can create new hazards.

#### Validate Before Use

Validate inputs **before** they influence state, and keep the validated value in a variable that the rest of the code uses. Re-reading the raw source later invites time-of-check to time-of-use problems when the source can change (shared memory, DMA buffers, mailboxes). Copy first, validate the copy, use the copy.

---

### Assertions and Design by Contract

A **contract** documents what a function requires from its caller (preconditions), what it guarantees (postconditions), and what always holds for its data (invariants). Assertions express these in code.

| Kind of check | Placement | Reaction in deployed safety code |
| --- | --- | --- |
| **Precondition** | Function entry | Reject the call with an error status, or enter the safe state if the violation indicates a defect. |
| **Postcondition** | Before return | Detect internal logic errors. Report as a fault. |
| **Invariant** | After state modification, or periodically | Detect corruption of data structures. |
| **Impossible default** | `default` branch of a `switch`, final `else` | Treat as corruption and take the safe reaction. |

Guidelines:

- Assertions must be **free of side effects**, because build configurations may remove or change them.
- A standard `assert` that is compiled out in release builds does **not** protect a safety function. For checks that must exist in the field, write explicit tests with defined reactions, or define a project assertion macro whose release behavior is specified and tested.
- A reaction that merely prints a message and continues is not a safety reaction.
- Do not use assertions to validate external input. External input is expected to be wrong sometimes, so it needs normal, tested error handling.
- Keep checks cheap and deterministic so they fit the timing budget.

---

### Error Handling and Recovery

#### The Error Lifecycle

```mermaid
flowchart TD
    A["Error detected"] --> B["Classify: transient, intermittent, permanent, unknown"]
    B --> C{"Safety-relevant?"}
    C -- "No" --> D["Record, bounded retry or fallback"]
    C -- "Yes" --> E["Contain: stop propagation, hold or zero outputs"]
    D --> F{"Recovered within limit?"}
    F -- "Yes" --> G["Resume, keep event counter"]
    F -- "No" --> E
    E --> H["Enter degraded mode or safe state"]
    H --> I["Latch fault and report"]
    I --> J{"Explicit authorized reset and checks pass?"}
    J -- "Yes" --> K["Re-initialize, run self-tests"]
    J -- "No" --> I
```

#### Recovery Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| **Forward recovery** | Move to a new correct state (re-initialize a sensor, switch to a backup). | Needs a correct target state. |
| **Backward recovery** | Roll back to a saved known-good state (checkpoint) and retry. | Needs consistent snapshots and bounded rollback time. |
| **Bounded retry** | Repeat an operation a fixed number of times. | Always cap retries and total time. Escalate on exhaustion. |
| **Fallback** | Use an alternate source or algorithm. | The fallback must itself be validated and have a documented capability limit. |
| **Static recovery** | Pre-defined, fixed reaction per fault class. | Preferred for safety paths because it is analyzable. |
| **Restart** | Re-initialize a component or the whole system. | Requires a safe state during restart and no unsafe motion after it. |

#### Mechanics

- **Make errors impossible to ignore.** Return status values for every operation that can fail, and enforce checking by tooling: `[[nodiscard]]` in C++17, warnings for unused results, and coding-standard rules on return values.
- **Prefer a fault taxonomy.** Define error codes by severity and required reaction (ignore, count, degrade, safe state), not only by origin.
- **Centralize reactions.** A single fault management module that receives reports and decides the reaction avoids inconsistent local handling.
- **Latch serious faults.** A fault that causes a safe-state transition should stay latched until an explicit, authorized, verified reset. Automatic clearing risks flapping between safe and unsafe.
- **Count and rate-limit.** Track fault counts and frequency. A transient fault that recurs ten times per minute is not transient.
- **Exceptions in C++.** Exceptions are a legal error mechanism but their timing and stack behavior are hard to bound on many embedded targets, and some projects disable them (`-fno-exceptions`). If used, ensure every exception is caught at a defined boundary, that destructors do not throw, and that worst-case execution time is analyzed.

---

### Safe-State and Fail-Safe Design

#### Fail-Safe Defaults

Structure code so that the safe outcome is what happens when nothing positively affirms otherwise:

```c
/* Pattern: outputs enabled only when ALL permissions are positively true */
bool enable = false;
if (self_test_passed && estop_released && comms_fresh && mode_valid) {
    enable = true;
}
drive_enable(enable);
```

Every `switch` gets a `default` that selects the safe reaction. Every `if ... else if` chain ends in an `else`.

#### Safe-State Properties

- **Reachable.** Verify the safe state can be entered from every state, including during faults. Power loss should lead to it by design (springs, brakes engaged without power, relays that drop out).
- **Held.** Once entered, it persists until reset.
- **Observable.** The fault and its cause are logged and signaled.
- **Time bounded.** Entry completes within the FTTI.

#### Robust State Encoding

A state variable stored as a small integer can be corrupted into another valid-looking state by a single bit flip. Encoding states with a large Hamming distance (the number of differing bits) means a few flipped bits produce an **invalid** code that the state machine can detect. For example, the codes `0x3C`, `0xC3`, `0x96` and `0x69` have a minimum pairwise distance of 4, so up to three flipped bits cannot turn one valid state into another.

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> READY: self-test pass
    READY --> RUN: start
    RUN --> READY: stop
    INIT --> FAULT: any unexpected event or invalid code
    READY --> FAULT: any unexpected event or invalid code
    RUN --> FAULT: any unexpected event or invalid code
    FAULT --> FAULT: any event except authorized reset
    FAULT --> INIT: authorized reset acknowledge
```

Policy choice shown in the diagram: any event not listed for a state leads to FAULT. This is strict. A project may deliberately tolerate benign events in some states, but each tolerated event should be a documented decision.

---

### Data Integrity Techniques

| Technique | How it works | Detects | Notes |
| --- | --- | --- | --- |
| **Parity** | One extra bit per word. | Odd number of bit flips. | Weak. Used in hardware memories. |
| **Checksum** | Sum of bytes or words. | Many random errors. | Misses reordered data and many multi-bit patterns. |
| **CRC** | Polynomial division remainder. | Burst errors and multi-bit errors up to polynomial-specific limits. | Error-detection strength depends on the polynomial and data length, so use polynomials chosen by analysis or specified by the safety protocol. |
| **ECC (for example SECDED)** | Extra bits allow correction of single-bit errors and detection of double-bit errors. | Memory bit flips. | Often a hardware feature. Check what the device reports and how software must react. |
| **Complementary storage** | Store a value and its bitwise inverse, verify on read. | Stuck bits, single or multi-bit corruption of either copy. | Both copies corrupted by one systematic overwrite can still pass only if the pair stays consistent, which is unlikely for random faults. Combine with memory protection. |
| **Duplicate storage** | Two independent copies compared. | Corruption of one copy. | Place copies in separate memory regions. |
| **Sequence counter** | Increment per message. | Loss, duplication, reordering, replay. | Pair with a timeout for loss of all messages. |
| **Memory tests** | March tests at startup, periodic RAM and flash CRC. | Hardware faults in memory. | Schedule so run time fits the cycle budget. |
| **Stack canaries and guard regions** | Known pattern at stack limits, or MPU guard pages. | Stack overflow. | Check periodically or let the MPU fault. |
| **Memory protection (MPU/MMU)** | Hardware-enforced access permissions. | Wild writes between partitions. | Key enabler for freedom from interference. |

Parameters that affect safety (limits, calibration, configuration) deserve special handling: validate at load, protect with CRC and range checks, store redundantly, and re-verify periodically.

---

### Control-Flow and Time Supervision

#### Watchdog Variants

| Variant | Behavior | Catches |
| --- | --- | --- |
| **Simple (timeout)** | Must be serviced before a deadline. | Hangs, deadlocks. |
| **Windowed** | Must be serviced **within** a time window (not too early, not too late). | Hangs and runaway loops that service the watchdog too often. |
| **Question-and-answer** | The watchdog poses a question, and the software must answer with a value computed through the intended code path. | Servicing from the wrong place, for example a timer interrupt that keeps firing while the main loop is dead. |
| **External (independent device)** | Separate chip with its own clock. | Failures of the main processor's clock and core. |

Rules for effective watchdogs:

- **Do not service the watchdog from a timer interrupt** that is independent of the supervised task. The watchdog then supervises only the interrupt.
- Service it **only after** the checks showing the whole cycle completed correctly (for example the flow monitor's verdict).
- Choose the timeout from a budget:

$$T_{wdg,max} \ge T_{cycle} + J_{max} \qquad\qquad T_{wdg,min} \le T_{cycle} - J_{max}$$

where $T_{cycle}$ is the nominal supervised period and $J_{max}$ is the worst-case scheduling jitter. The maximum value directly enters $t_{detect}$ in the FTTI inequality.

- The reaction path (reset line, drive disable) must itself be robust, and ideally independent of the main software.

#### Program Flow Monitoring

Software reports **checkpoints** as it passes through the intended sequence (read inputs, compute, write outputs). A monitor verifies that every checkpoint occurred, in the right order, exactly once per cycle. Variants include sequence counting, accumulated signatures, and external monitors that receive checkpoint messages.

#### Other Timing Supervision

- **Deadline monitoring** of tasks and end-to-end latency (sensor to actuator).
- **Heartbeats** between components, with a miss count threshold.
- **Timeouts** on every blocking call and every wait for a response. Never wait forever.
- **Execution-time monitoring** against the analyzed worst-case execution time.

---

### Redundancy, Diversity and Voting

| Architecture | Meaning (m out of n channels) | Typical purpose |
| --- | --- | --- |
| **1oo1** | One channel. | Baseline. |
| **1oo2** | Either channel can trigger the safe action. | High safety (low probability of failing to act). Lower availability (spurious trips). |
| **2oo2** | Both channels must agree to act. | High availability. Lower safety against failure to act. |
| **2oo3** | Majority of three. | Balance safety and availability. |
| **1oo2D** | Two channels with diagnostics. | Common in safety controllers: cross-comparison plus self-tests. |

For simple independent channels with reliability $R$ each over a mission time, the system reliability (probability the function is delivered correctly) is:

$$R_{2oo3} = 3R^2 - 2R^3 \qquad\qquad R_{1oo2,\ \text{operation}} = 1 - (1-R)^2$$

For $R = 0.99$: $R_{2oo3} = 3(0.9801) - 2(0.970299) = 0.999702$, and the parallel configuration gives $1 - 0.01^2 = 0.9999$. These formulas assume **independent** channels, which real systems violate. Common cause failures are often modeled with a beta factor:

$$\lambda_{CCF} = \beta\,\lambda$$

so that a fraction $\beta$ of each channel's failure rate $\lambda$ defeats both channels at once, and this term can dominate the redundant system's failure rate. Reduce it with separation, diversity, different components, staggered maintenance and independent power and clocks.

**Diversity.** Different hardware, different algorithms, or independently developed software reduce common cause and systematic faults. Empirical studies of independently developed software versions have found correlated failures (programmers tend to make similar mistakes on hard parts of a specification), so diversity helps but does not guarantee independence. Diversity of *method* (a simple monitor with a different principle of operation than the main function) is often more effective than duplicating complex code.

**Comparison and voting practicalities:**

- Define agreement tolerances from sensor accuracy and sampling skew. Too tight causes spurious trips, too loose masks faults.
- Define what happens on disagreement with no majority (safe state) and on degraded majority (continue in degraded mode and report).
- Make the voter simple, since it is a single point of failure.

---

### Fault Containment and Graceful Degradation

#### Containment Patterns

| Pattern | Idea |
| --- | --- |
| **Partitioning** | Spatial (memory protection) and temporal (fixed scheduling, time budgets) separation so one component cannot corrupt or starve another. |
| **Bulkhead** | Separate resource pools per function so overload in one does not exhaust others. |
| **Circuit breaker** | After repeated failures, stop calling the failing component for a cool-down period, then probe carefully. |
| **Safety kernel / monitor** | A small verified component bounds the output of a complex one. |
| **Sandboxing of untrusted input** | Parse and validate in a restricted component, then pass only validated data across. |

#### Degraded Modes (Illustrative for an Autonomous Mobile Robot)

| Fault | Reaction | Condition |
| --- | --- | --- |
| One of two redundant scanners fails | Reduce maximum speed, narrow operation to areas where remaining coverage meets requirements | Degraded mode must be covered by the risk assessment. |
| Wireless link lost | Continue the current task in a local mode or stop at the next safe point | Time bound on autonomous operation. |
| Localization confidence low | Slow down, then stop if it stays low | Thresholds validated by test. |
| Battery critical | Navigate to charger at reduced speed, or stop in a safe location | Ensure enough energy to reach the safe state. |
| Safety controller fault | Safe stop, latch fault | No degraded operation for the failed safety function itself. |

Each degraded mode has its own requirements, validation and transition rules, including how and when the system returns to full operation.

---

### Resource and Concurrency Robustness

| Area | Defensive practice |
| --- | --- |
| **Memory** | Static allocation, or allocate only during initialization. Fixed-size pools. Check every allocation result if allocation exists at all. |
| **Stack** | Static stack analysis plus run-time high-water-mark monitoring and guard regions. No recursion in safety code. |
| **Queues and buffers** | Fixed capacity with an explicit overflow policy (drop oldest, drop newest, fault). Never grow unboundedly. |
| **Loops** | Provable upper bounds. Add iteration caps on loops that wait for hardware. |
| **Overload** | Define priorities and shedding: drop low-priority work first, never starve the safety task. |
| **Shared data** | Single-writer ownership, immutable messages, atomic updates or double buffering. Avoid shared mutable state across criticality boundaries. |
| **Locks** | Fixed lock ordering, bounded hold times, priority inheritance or ceiling protocols to avoid unbounded priority inversion. Avoid locks in interrupt context. |
| **Interrupts** | Short handlers, no blocking, bounded rate (guard against interrupt storms). |
| **Scheduling** | Analyzable policy (fixed priority with rate-monotonic analysis, or time-triggered). Monitor deadline overruns. |
| **Time sources** | Use monotonic clocks for intervals. Handle counter wrap-around with modular arithmetic. |

---

### Numerical Robustness

| Hazard | Defense |
| --- | --- |
| **Integer overflow and wrap** | Check before the operation. Use wider intermediates, saturating arithmetic, or checked helpers. Signed overflow in C and C++ is undefined behavior. |
| **Division by zero** | Test the divisor, and define the result for the zero case. |
| **NaN and infinity** | Test with `isfinite` at boundaries. NaN comparisons are false, so a range check written as `if (x < limit)` can silently pass or fail wrongly. Test finiteness first. |
| **Compiler flags** | Options such as `-ffast-math` allow the compiler to assume no NaN or infinity and can remove the very checks you wrote. Avoid them in safety code. |
| **Floating-point equality** | Avoid exact comparisons for computed values. Use tolerances based on error analysis. |
| **Unit and frame mix-ups** | Use distinct types or naming for units (meters versus millimeters, degrees versus radians), and check frame identifiers. |
| **Integrator windup** | Clamp integrator state or use anti-windup logic so a saturated actuator does not accumulate unbounded error. |
| **Sensor outliers** | Median filters, gating by innovation size, multi-sensor consistency. Count rejections and flag persistent ones. |
| **Timestamp arithmetic** | Use unsigned modular differences (`now - then`) with a half-range test for ordering, not direct comparison. |
| **Fixed-point scaling** | Document Q-formats, saturate on conversion, and test boundary values. |

---

### Communication Robustness

The **black channel** principle: the safety layer does not trust the transport and adds its own protection.

| Threat | Countermeasure |
| --- | --- |
| Corruption | CRC (appropriate polynomial and length). |
| Loss | Sequence numbers, timeouts, watchdog on message arrival. |
| Duplication and replay | Sequence numbers, timestamps, nonces. |
| Reordering | Sequence numbers. |
| Delay | Timestamps with freshness limits, response-time monitoring. |
| Insertion and masquerade | Source and destination addressing, authentication codes, connection identifiers. |
| Memory corruption in buffers | Integrity check at both ends, end-to-end rather than hop-by-hop. |

Safety fieldbus protocols (for example PROFIsafe, CIP Safety and Fail Safe over EtherCAT) implement these ideas in standardized form.

**Middleware quality-of-service in robotics.** Frameworks such as ROS 2 expose quality-of-service policies (reliability, history depth, deadline, lifespan, liveliness) and event callbacks for missed deadlines and lost liveliness. These are valuable for **non-safety** monitoring and for building robust application behavior (detect a silent perception node, stop publishing stale data). They are not by themselves a certified safety channel. A safety function should use a protocol and platform whose integrity claims are established through the applicable safety standard, and treat middleware data as untrusted input at the boundary.

---

### Startup, Shutdown and Update Robustness

| Phase | Defensive measures |
| --- | --- |
| **Power-up** | Outputs default to the safe state. Run built-in self-tests (CPU, RAM, flash CRC, watchdog, clock, I/O loopback) before enabling actuation. Verify configuration and parameters (CRC, range, version compatibility). |
| **Initialization order** | Explicit, deterministic sequence. Fail to safe state if any step fails. |
| **Restart after fault** | Require an explicit reset and a check that the hazard condition is gone. No automatic resumption of motion. |
| **Brown-out and power loss** | Brown-out detection. Controlled safe shutdown while stored energy lasts. Never leave outputs undefined. |
| **Shutdown** | Orderly transition to the safe state. Persist fault logs with integrity protection. |
| **Software update** | Authenticate images (signatures), verify integrity before activation, keep a fallback image, make the swap atomic, verify compatibility between partitions at boot, and never update while hazardous operation is active. |
| **Configuration changes** | Validate, require confirmation for safety parameters, log changes, and protect against partial writes. |

---

### Mapping to Functional Safety Standards

Standards expect these techniques without always naming them identically. The list is a general orientation, so consult the normative tables of the edition you apply.

| Standard | Relevant expectations (summary) |
| --- | --- |
| **IEC 61508-3** | Annex tables recommend or highly recommend techniques such as defensive programming, error detecting codes, failure assertion programming, diverse monitor techniques, recovery and graceful degradation, with strength increasing at higher SIL. |
| **ISO 26262-6** | Software architectural error detection mechanisms (range checks of inputs and outputs, plausibility checks, detection of data errors, external monitoring, control flow monitoring, diverse design) and error handling mechanisms (static recovery, graceful degradation, independent parallel redundancy, correcting codes). Unit level includes defensive implementation techniques. |
| **ISO 13849-1 / IEC 62061** | Architectural categories and diagnostic coverage for safety functions, plus requirements on safety-related software design and fault reactions. |
| **IEC 62304** | Software risk control measures and segregation of items that implement risk control. |
| **ISO 10218-1/-2, ISO 3691-4** | Robot and mobile robot safety requirements that these software measures help implement (safe stops, speed limits, loss-of-communication reactions). |
| **MISRA / CERT coding standards** | Language-level defensive rules: check return values, avoid undefined behavior, bounded loops, no recursion. |

Assessors expect traceability from each defensive mechanism to the hazard or fault it addresses, evidence that detection and reaction fit within the FTTI, and tests that demonstrate the reaction actually happens.

---

### Verifying Defensive Code

Defensive code is hard to test precisely because it handles situations that rarely happen. Plan verification explicitly.

| Method | Purpose |
| --- | --- |
| **Boundary-value and negative testing** | Exercise every validation check at, just inside and just outside its limits, including NaN, infinity, zero, maximum and minimum values, empty and oversized inputs. |
| **Fault injection (software)** | Corrupt variables, force error returns, delay or drop messages, flip bits in state or parameters, and confirm the detection and reaction. |
| **Fault injection (hardware or HIL)** | Disconnect sensors, short signals, cut communication, inject power glitches on a hardware-in-the-loop bench. |
| **Fuzzing and property-based testing** | Generate large numbers of random or structured inputs and check invariants (outputs always within limits, state unchanged on rejection, no crash). |
| **Robustness testing of interfaces** | Malformed frames, protocol violations, rate floods, out-of-order delivery. |
| **Timing tests and analysis** | Measure detection-to-reaction latency and compare to the FTTI, and check watchdog budgets under worst-case load. |
| **Structural coverage** | Defensive branches count toward coverage. Cover them through fault injection or test hooks, or justify unreachable branches carefully (a check against hardware faults is not dead code merely because normal operation never triggers it). |
| **Sanitizers and runtime checks (host builds)** | AddressSanitizer, UndefinedBehaviorSanitizer and similar tools reveal defects that defensive checks must not paper over. |
| **Review and analysis** | Failure mode and effects analysis at software level, and review of every error path for a defined reaction. |

An important design aid is **testability**: provide test hooks (compile-time or protected runtime facilities) that inject faults, with controls so these hooks cannot be active in a released safety build.

---

### Worked Example 1: A Command Validator for a Velocity Setpoint

A planner on a non-safety computer sends velocity commands to a motion controller. The controller validates each command for finiteness, freshness, range, ordering and rate of change. A rejected command never updates the filter state, and the caller applies a safe default.

**Example**

`cmd_validate.h`:

```c
#ifndef CMD_VALIDATE_H
#define CMD_VALIDATE_H

#include <stdbool.h>
#include <stdint.h>

#define CMD_MAX_SPEED_MPS   (1.0F)
#define CMD_MAX_ACCEL_MPS2  (2.0F)
#define CMD_MAX_AGE_MS      (50U)

typedef enum {
    CMD_OK = 0,
    CMD_ERR_NULL,
    CMD_ERR_NON_FINITE,
    CMD_ERR_STALE,
    CMD_ERR_RANGE,
    CMD_ERR_ORDER,
    CMD_ERR_RATE
} CmdStatus;

typedef struct {
    float    last_value;
    uint32_t last_time_ms;
    bool     has_last;
} CmdFilterState;

void      cmd_init(CmdFilterState *st);

/* On CMD_OK: *out and the filter state are updated.
   On any other status: *out and the filter state are left unchanged. */
CmdStatus cmd_validate(CmdFilterState *st, float value,
                       uint32_t stamp_ms, uint32_t now_ms, float *out);

#endif
```

`cmd_validate.c`:

```c
#include "cmd_validate.h"

#include <math.h>
#include <stddef.h>

#define HALF_RANGE_U32 (0x80000000U)

void cmd_init(CmdFilterState *st)
{
    if (st != NULL) {
        st->last_value   = 0.0F;
        st->last_time_ms = 0U;
        st->has_last     = false;
    }
}

CmdStatus cmd_validate(CmdFilterState *st, float value,
                       uint32_t stamp_ms, uint32_t now_ms, float *out)
{
    CmdStatus status = CMD_OK;

    if ((st == NULL) || (out == NULL)) {
        status = CMD_ERR_NULL;
    } else if (isfinite(value) == 0) {
        /* Finiteness first: NaN would make later comparisons misleading. */
        status = CMD_ERR_NON_FINITE;
    } else if ((uint32_t)(now_ms - stamp_ms) > CMD_MAX_AGE_MS) {
        /* Modular difference: a stamp in the "future" wraps to a large age
           and is treated as stale. */
        status = CMD_ERR_STALE;
    } else if ((value > CMD_MAX_SPEED_MPS) || (value < -CMD_MAX_SPEED_MPS)) {
        status = CMD_ERR_RANGE;
    } else {
        if (st->has_last) {
            const uint32_t dt_ms = stamp_ms - st->last_time_ms;
            if (dt_ms >= HALF_RANGE_U32) {
                status = CMD_ERR_ORDER;          /* stamp older than last accepted */
            } else {
                const float max_delta = CMD_MAX_ACCEL_MPS2 * ((float)dt_ms / 1000.0F);
                if (fabsf(value - st->last_value) > max_delta) {
                    status = CMD_ERR_RATE;
                }
            }
        }
        if (status == CMD_OK) {
            st->last_value   = value;
            st->last_time_ms = stamp_ms;
            st->has_last     = true;
            *out             = value;
        }
    }
    return status;
}
```

`test_cmd_validate.c`:

```c
#include <math.h>
#include <stdio.h>

#include "cmd_validate.h"

static const char *const NAMES[] = {
    "OK", "NULL", "NON_FINITE", "STALE", "RANGE", "ORDER", "RATE"
};

static void run(const char *label, CmdFilterState *st,
                float value, uint32_t stamp, uint32_t now)
{
    float out = 0.0F;
    const CmdStatus s = cmd_validate(st, value, stamp, now, &out);

    if (s == CMD_OK) {
        printf("%-28s -> %s (out=%.2f)\n", label, NAMES[s], (double)out);
    } else {
        printf("%-28s -> %s\n", label, NAMES[s]);
    }
}

int main(void)
{
    CmdFilterState st;
    cmd_init(&st);

    run("T1 first valid command",     &st, 0.50F,       1000U, 1010U);
    run("T2 NaN value",               &st, (float)NAN,  1010U, 1015U);
    run("T3 above speed limit",       &st, 1.50F,       1020U, 1030U);
    run("T4 stale timestamp",         &st, 0.50F,        900U, 1030U);
    run("T5 step exceeds rate limit", &st, 0.90F,       1020U, 1030U);
    run("T6 valid ramp step",         &st, 0.52F,       1020U, 1030U);
    run("T7 out-of-order timestamp",  &st, 0.52F,       1010U, 1030U);
    return 0;
}
```

Build and run:

```bash
gcc -std=c11 -Wall -Wextra -Wconversion -o test_cmd test_cmd_validate.c cmd_validate.c -lm
./test_cmd
```

**Output**

```text
T1 first valid command       -> OK (out=0.50)
T2 NaN value                 -> NON_FINITE
T3 above speed limit         -> RANGE
T4 stale timestamp           -> STALE
T5 step exceeds rate limit   -> RATE
T6 valid ramp step           -> OK (out=0.52)
T7 out-of-order timestamp    -> ORDER
```

Design notes:

- At T5, 20 ms elapsed since the last accepted command, so the allowed change is $2.0 \times 0.020 = 0.04$ m/s, and the requested step of 0.4 m/s is rejected.
- Because rejection leaves the state unchanged, T6 is judged against the last accepted command (0.50 at 1000 ms).
- The caller's reaction policy is separate: for example, on any non-OK status command zero speed, count consecutive rejections, and latch a fault after a configured number.
- Compile this file without `-ffast-math`, which permits the compiler to assume no NaN or infinity.

---

### Worked Example 2: Program Flow Monitor with a Windowed Watchdog

A control cycle should execute three steps in order (read, compute, write) every 10 ms. The flow monitor verifies the sequence. The windowed watchdog accepts a service only when 8 to 12 ms have passed since the last one and the flow was correct.

**Example**

`flow_wdg.c`:

```c
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

#define CP_READ     (1U)
#define CP_COMPUTE  (2U)
#define CP_WRITE    (3U)
#define CP_DONE     (4U)

typedef struct { uint8_t expected; bool fault; } FlowMonitor;

typedef struct {
    uint32_t last_kick_ms;
    uint32_t win_min_ms;
    uint32_t win_max_ms;
    bool     tripped;
} WindowWatchdog;

static void flow_init(FlowMonitor *f)
{
    f->expected = (uint8_t)CP_READ;
    f->fault    = false;
}

static void flow_checkpoint(FlowMonitor *f, uint8_t id)
{
    if (id == f->expected) {
        f->expected = (uint8_t)(f->expected + 1U);
    } else {
        f->fault = true;
    }
}

static bool flow_cycle_ok(FlowMonitor *f)
{
    const bool ok = (!f->fault) && (f->expected == (uint8_t)CP_DONE);
    flow_init(f);
    return ok;
}

static void wdg_init(WindowWatchdog *w, uint32_t now, uint32_t mn, uint32_t mx)
{
    w->last_kick_ms = now;
    w->win_min_ms   = mn;
    w->win_max_ms   = mx;
    w->tripped      = false;
}

static bool wdg_kick(WindowWatchdog *w, uint32_t now)
{
    bool accepted = false;
    const uint32_t dt = now - w->last_kick_ms;

    if (!w->tripped) {
        if ((dt >= w->win_min_ms) && (dt <= w->win_max_ms)) {
            w->last_kick_ms = now;
            accepted = true;
        } else {
            w->tripped = true;      /* too early or too late */
        }
    }
    return accepted;
}

static bool wdg_poll(WindowWatchdog *w, uint32_t now)
{
    if ((now - w->last_kick_ms) > w->win_max_ms) {
        w->tripped = true;          /* missed service */
    }
    return !w->tripped;
}

static void run_cycle(FlowMonitor *f, WindowWatchdog *w,
                      uint32_t now, bool skip_compute)
{
    flow_checkpoint(f, (uint8_t)CP_READ);
    if (!skip_compute) {
        flow_checkpoint(f, (uint8_t)CP_COMPUTE);
    }
    flow_checkpoint(f, (uint8_t)CP_WRITE);

    if (flow_cycle_ok(f)) {
        const bool kicked = wdg_kick(w, now);
        printf("t=%3u ms  flow=%s  kick=%s\n", (unsigned)now, "ok",
               kicked ? "accepted" : "rejected (outside window)");
    } else {
        printf("t=%3u ms  flow=%s  kick=%s\n", (unsigned)now, "FAULT", "withheld");
    }
}

int main(void)
{
    FlowMonitor f;
    WindowWatchdog w;

    printf("Scenario A: loop runs too fast\n");
    flow_init(&f);
    wdg_init(&w, 0U, 8U, 12U);
    run_cycle(&f, &w, 10U, false);
    run_cycle(&f, &w, 20U, false);
    run_cycle(&f, &w, 22U, false);
    printf("watchdog tripped: %d\n", (int)w.tripped);

    printf("Scenario B: skipped step\n");
    flow_init(&f);
    wdg_init(&w, 0U, 8U, 12U);
    run_cycle(&f, &w, 10U, false);
    run_cycle(&f, &w, 20U, true);
    const bool alive = wdg_poll(&w, 25U);
    printf("poll at t=25 ms: watchdog %s\n", alive ? "alive" : "TRIPPED -> safe state");
    return 0;
}
```

Build and run:

```bash
gcc -std=c11 -Wall -Wextra -o flow_wdg flow_wdg.c && ./flow_wdg
```

**Output**

```text
Scenario A: loop runs too fast
t= 10 ms  flow=ok  kick=accepted
t= 20 ms  flow=ok  kick=accepted
t= 22 ms  flow=ok  kick=rejected (outside window)
watchdog tripped: 1
Scenario B: skipped step
t= 10 ms  flow=ok  kick=accepted
t= 20 ms  flow=FAULT  kick=withheld
poll at t=25 ms: watchdog TRIPPED -> safe state
```

Scenario A shows why a windowed watchdog matters: a runaway loop that services the watchdog too often is caught. Scenario B shows service withheld after a flow fault, so the missed deadline triggers the reaction. This example is a host simulation of the logic. A real implementation uses a hardware watchdog with an independent clock, and the reaction path must be independent of the supervised code.

---

### Worked Example 3: Complementary Storage and a 2oo3 Voter

**Example**

`protect_vote.c`:

```c
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/* ---- Complementary storage for a safety parameter ---- */
typedef struct { uint16_t value; uint16_t inverse; } ProtectedU16;

static void prot_write(ProtectedU16 *p, uint16_t v)
{
    p->value   = v;
    p->inverse = (uint16_t)(v ^ 0xFFFFU);
}

static bool prot_read(const ProtectedU16 *p, uint16_t *out)
{
    const bool ok = ((uint16_t)(p->value ^ p->inverse) == 0xFFFFU);
    if (ok) {
        *out = p->value;
    }
    return ok;
}

/* ---- 2oo3 voting with tolerance ---- */
typedef enum { VOTE_OK = 0, VOTE_DEGRADED, VOTE_FAIL } VoteStatus;

static int32_t abs_diff(int32_t a, int32_t b) { return (a > b) ? (a - b) : (b - a); }
static int32_t imin(int32_t a, int32_t b)     { return (a < b) ? a : b; }
static int32_t imax(int32_t a, int32_t b)     { return (a > b) ? a : b; }

/* Inputs are assumed range-validated to +/-1,000,000 so sums cannot overflow. */
static VoteStatus vote_2oo3(int32_t a, int32_t b, int32_t c,
                            int32_t tol, int32_t *out)
{
    const bool ab = (abs_diff(a, b) <= tol);
    const bool ac = (abs_diff(a, c) <= tol);
    const bool bc = (abs_diff(b, c) <= tol);
    VoteStatus s = VOTE_FAIL;

    if (ab && ac && bc) {
        *out = imax(imin(a, b), imin(imax(a, b), c));   /* median */
        s = VOTE_OK;
    } else if (ab) {
        *out = (a + b) / 2;
        s = VOTE_DEGRADED;                              /* c is the outlier */
    } else if (ac) {
        *out = (a + c) / 2;
        s = VOTE_DEGRADED;                              /* b is the outlier */
    } else if (bc) {
        *out = (b + c) / 2;
        s = VOTE_DEGRADED;                              /* a is the outlier */
    } else {
        s = VOTE_FAIL;                                  /* no two channels agree */
    }
    return s;
}

int main(void)
{
    static const char *const VNAME[] = { "OK", "DEGRADED", "FAIL" };

    ProtectedU16 p;
    uint16_t v = 0U;

    prot_write(&p, 500U);
    bool ok = prot_read(&p, &v);
    printf("protected read: %s value=%u\n", ok ? "ok" : "MISMATCH", (unsigned)v);

    p.value = (uint16_t)(p.value ^ 0x0004U);            /* inject single-bit upset */
    ok = prot_read(&p, &v);
    printf("after bit flip: %s\n", ok ? "ok" : "MISMATCH");

    const int32_t t[4][3] = {
        {100, 101, 102}, {100, 101, 150}, {100, 180, 101}, {100, 150, 200}
    };
    for (size_t i = 0U; i < 4U; i++) {
        int32_t out = 0;
        const VoteStatus s = vote_2oo3(t[i][0], t[i][1], t[i][2], 5, &out);
        if (s == VOTE_FAIL) {
            printf("(%d,%d,%d) -> FAIL\n", (int)t[i][0], (int)t[i][1], (int)t[i][2]);
        } else {
            printf("(%d,%d,%d) -> %s out=%d\n", (int)t[i][0], (int)t[i][1],
                   (int)t[i][2], VNAME[s], (int)out);
        }
    }
    return 0;
}
```

Note that the return value of `prot_read` is stored before printing, because the order in which function arguments are evaluated is unspecified in C, and reading `v` in the same call as the function that sets it would be unreliable.

**Output**

```text
protected read: ok value=500
after bit flip: MISMATCH
(100,101,102) -> OK out=101
(100,101,150) -> DEGRADED out=100
(100,180,101) -> DEGRADED out=100
(100,150,200) -> FAIL
```

On `DEGRADED`, a real system reports which channel disagreed, increments a fault counter and may reduce capability. On `FAIL`, it enters the safe state. The voter itself is a single point of failure, so keep it small and verify it thoroughly.

---

### Worked Example 4: State Machine with Redundant Encoding and Fail-Safe Default

**Example**

`safe_fsm.c`:

```c
#include <stdint.h>
#include <stdio.h>

/* Codes with minimum pairwise Hamming distance 4 */
enum { ST_INIT = 0x3C, ST_READY = 0xC3, ST_RUN = 0x96, ST_FAULT = 0x69 };

typedef enum { EV_SELFTEST_PASS, EV_START, EV_STOP, EV_RESET_ACK } Event;

static const char *const EV_NAMES[] = { "SELFTEST_PASS", "START", "STOP", "RESET_ACK" };

static uint8_t next_state(uint8_t s, Event ev)
{
    uint8_t n = (uint8_t)ST_FAULT;                 /* fail-safe default */

    switch (s) {
    case ST_INIT:
        if (ev == EV_SELFTEST_PASS) { n = (uint8_t)ST_READY; }
        break;
    case ST_READY:
        if (ev == EV_START)         { n = (uint8_t)ST_RUN; }
        break;
    case ST_RUN:
        if (ev == EV_STOP)          { n = (uint8_t)ST_READY; }
        break;
    case ST_FAULT:
        n = (ev == EV_RESET_ACK) ? (uint8_t)ST_INIT : (uint8_t)ST_FAULT;
        break;
    default:                                       /* corrupted state code */
        n = (uint8_t)ST_FAULT;
        break;
    }
    return n;
}

static const char *state_name(uint8_t s)
{
    const char *name = "INVALID";
    switch (s) {
    case ST_INIT:  name = "INIT";  break;
    case ST_READY: name = "READY"; break;
    case ST_RUN:   name = "RUN";   break;
    case ST_FAULT: name = "FAULT"; break;
    default:                       break;
    }
    return name;
}

static void apply(uint8_t *s, Event ev)
{
    *s = next_state(*s, ev);
    printf("event=%-13s state=%s\n", EV_NAMES[ev], state_name(*s));
}

int main(void)
{
    uint8_t s = (uint8_t)ST_INIT;

    apply(&s, EV_SELFTEST_PASS);
    apply(&s, EV_START);

    printf("injecting single-bit upset: 0x%02X -> 0x%02X\n",
           (unsigned)s, (unsigned)(s ^ 0x04U));
    s = (uint8_t)(s ^ 0x04U);

    apply(&s, EV_STOP);
    apply(&s, EV_START);
    apply(&s, EV_RESET_ACK);
    apply(&s, EV_SELFTEST_PASS);
    return 0;
}
```

**Output**

```text
event=SELFTEST_PASS state=READY
event=START         state=RUN
injecting single-bit upset: 0x96 -> 0x92
event=STOP          state=FAULT
event=START         state=FAULT
event=RESET_ACK     state=INIT
event=SELFTEST_PASS state=READY
```

The corrupted code `0x92` is not one of the four valid states, so the `default` branch sends the machine to FAULT even though the event (`STOP`) would have been legal from RUN. FAULT then ignores `START` and leaves only through an explicit reset followed by a fresh self-test. In real firmware the state variable's integrity can additionally be protected by complementary storage and by memory protection.

---

### Worked Example 5: Fuzzing the Validator for Invariants

The validator from the first worked example promises that a rejected command leaves the output and the state untouched, and that an accepted command is finite and within limits. A deterministic fuzz harness checks these properties over many inputs, including raw bit patterns that produce NaN, infinity and denormal values.

**Example**

`fuzz_cmd_validate.c`:

```c
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "cmd_validate.h"

static uint32_t lcg(uint32_t *s)
{
    *s = (*s * 1664525U) + 1013904223U;
    return *s;
}

int main(void)
{
    uint32_t seed = 12345U;
    uint32_t now  = 100000U;
    uint32_t violations = 0U;
    const uint32_t cases = 100000U;

    CmdFilterState st;
    cmd_init(&st);

    for (uint32_t i = 0U; i < cases; i++) {
        const uint32_t bits = lcg(&seed);
        float v;

        if ((i % 3U) == 0U) {                 /* raw bit patterns: NaN, Inf, denormals */
            memcpy(&v, &bits, sizeof v);
        } else if ((i % 3U) == 1U) {          /* wide plausible range */
            v = ((float)(bits % 3001U) - 1500.0F) / 1000.0F;
        } else {                              /* near the last accepted value */
            v = st.last_value + (((float)(bits % 101U) - 50.0F) / 1000.0F);
        }

        now += 1U + (lcg(&seed) % 20U);
        const uint32_t stamp = now - (lcg(&seed) % 60U);

        const CmdFilterState before = st;
        float out = 12345.0F;
        const CmdStatus s = cmd_validate(&st, v, stamp, now, &out);

        if (s == CMD_OK) {
            if ((isfinite(out) == 0) || (fabsf(out) > CMD_MAX_SPEED_MPS) ||
                (out != v) || (st.last_value != out) ||
                (st.last_time_ms != stamp) || (!st.has_last)) {
                violations++;
            }
        } else {
            if ((out != 12345.0F) ||
                (st.last_value != before.last_value) ||
                (st.last_time_ms != before.last_time_ms) ||
                (st.has_last != before.has_last)) {
                violations++;
            }
        }
    }

    printf("cases=%u violations=%u\n", (unsigned)cases, (unsigned)violations);
    return (violations == 0U) ? 0 : 1;
}
```

Build and run:

```bash
gcc -std=c11 -Wall -Wextra -o fuzz_cmd fuzz_cmd_validate.c cmd_validate.c -lm
./fuzz_cmd
```

**Output**

```text
cases=100000 violations=0
```

A production harness should also count results per status code, so you can confirm that every branch (including acceptance) was actually exercised, and should run under sanitizers on the host. Coverage-guided fuzzers and property-based testing frameworks extend this idea. The non-zero exit status lets CI fail the build if an invariant is ever broken.

---

### Worked Example 6: A Circuit Breaker for an Unreliable Component (C++17)

A navigation stack polls an unreliable sensor service. After repeated failures the breaker stops calling the component for a cool-down period, then allows one trial call before resuming.

**Example**

`breaker.cpp`:

```cpp
#include <cstdint>
#include <cstdio>

enum class BreakerState : std::uint8_t { Closed, Open, HalfOpen };

class CircuitBreaker final {
public:
    CircuitBreaker(std::uint32_t failure_limit, std::uint32_t cooldown_ms) noexcept
        : failure_limit_{failure_limit}, cooldown_ms_{cooldown_ms} {}

    [[nodiscard]] bool allow(std::uint32_t now_ms) noexcept
    {
        bool permitted {true};
        if (state_ == BreakerState::Open) {
            if ((now_ms - opened_at_ms_) >= cooldown_ms_) {
                state_ = BreakerState::HalfOpen;      // permit one trial call
            } else {
                permitted = false;
            }
        }
        return permitted;
    }

    void report_success() noexcept
    {
        failures_ = 0U;
        state_ = BreakerState::Closed;
    }

    void report_failure(std::uint32_t now_ms) noexcept
    {
        if (state_ == BreakerState::HalfOpen) {
            trip(now_ms);                             // trial failed
        } else {
            ++failures_;
            if (failures_ >= failure_limit_) {
                trip(now_ms);
            }
        }
    }

    [[nodiscard]] BreakerState state() const noexcept { return state_; }

private:
    void trip(std::uint32_t now_ms) noexcept
    {
        state_ = BreakerState::Open;
        opened_at_ms_ = now_ms;
        failures_ = 0U;
    }

    std::uint32_t failure_limit_;
    std::uint32_t cooldown_ms_;
    BreakerState  state_ {BreakerState::Closed};
    std::uint32_t failures_ {0U};
    std::uint32_t opened_at_ms_ {0U};
};

static const char* name(BreakerState s) noexcept
{
    const char* n = "?";
    switch (s) {
        case BreakerState::Closed:   n = "Closed";   break;
        case BreakerState::Open:     n = "Open";     break;
        case BreakerState::HalfOpen: n = "HalfOpen"; break;
    }
    return n;
}

struct Step { std::uint32_t t; bool sensor_ok; };

int main()
{
    CircuitBreaker cb {3U, 100U};
    const Step steps[] = {
        {0U, false}, {10U, false}, {20U, false}, {50U, true},
        {130U, false}, {200U, true}, {240U, true}
    };

    for (const Step& s : steps) {
        const char* result = "call=denied";
        if (cb.allow(s.t)) {
            if (s.sensor_ok) {
                cb.report_success();
                result = "call=ok";
            } else {
                cb.report_failure(s.t);
                result = "call=fail";
            }
        }
        std::printf("t=%3u  %-11s state=%s\n", static_cast<unsigned>(s.t),
                    result, name(cb.state()));
    }
    return 0;
}
```

Build and run:

```bash
g++ -std=c++17 -Wall -Wextra -o breaker breaker.cpp && ./breaker
```

**Output**

```text
t=  0  call=fail   state=Closed
t= 10  call=fail   state=Closed
t= 20  call=fail   state=Open
t= 50  call=denied state=Open
t=130  call=fail   state=Open
t=200  call=denied state=Open
t=240  call=ok     state=Closed
```

The breaker prevents a failing component from consuming the cycle budget with repeated slow calls, bounds retries by construction, and uses a single trial call to probe recovery. A real use would feed the breaker state into the system's degraded-mode logic (for example, run on the remaining sensors at reduced speed while the breaker is open). The `now_ms - opened_at_ms_` form stays correct across counter wrap-around when elapsed times are shorter than half the counter range.

---

### Common Pitfalls

- **Detection without reaction.** A check that logs and continues does nothing for safety.
- **Masking defects.** Silent clamping, retry loops that hide systematic faults, and catch-all handlers delay the discovery of real bugs. Count, report and surface every masked event.
- **Unbounded recovery.** Infinite retries, unbounded waits and unbounded rollbacks defeat timing guarantees.
- **Watchdog serviced from the wrong place.** A timer interrupt or a low-level driver that services it regardless of application health makes it meaningless.
- **Shared failure causes.** A monitor on the same clock, power supply, memory region or code path as the monitored function fails with it.
- **Assertions compiled out of release builds.** The protection disappears exactly where it is needed.
- **Side effects inside assertions or checks.** The behavior differs between build configurations.
- **Checking after use.** Validating a value after it has already driven an actuator, or re-reading a mutable source after validation.
- **NaN-blind comparisons.** Range checks that silently pass or fail for NaN, and `-ffast-math` removing finiteness checks.
- **Untested recovery paths.** Error handlers and degraded modes are rarely run, so they accumulate defects. Exercise them through fault injection.
- **Over-defensiveness.** Excess checks add complexity, execution time and new defects. Each check should trace to a credible fault and a defined reaction.
- **Defensive code that violates the coding standard or coverage goals.** Plan fault injection and justification for branches that normal tests cannot reach.
- **Automatic reset of latched faults.** The system oscillates between safe and unsafe states. Require an explicit, verified reset.
- **Assuming redundancy means independence.** Identical channels with a shared design flaw or a shared input fail together.
- **Ignoring the update path.** An unauthenticated or non-atomic update mechanism can defeat all other defenses.

---

### Practical Checklist

**Key Points**

- Identify trust boundaries and validate every input crossing them (type, range, finiteness, rate, freshness, order, authenticity).
- Define, per signal, the reaction to invalid data (reject, hold, substitute, clamp, safe state), and document the choice.
- Make the safe state the default outcome for every unspecified condition, with `default` and final `else` branches that react.
- Give every detection mechanism a containment boundary, a reaction and a time budget that fits within the FTTI.
- Bound everything: loops, retries, queues, stack, memory, execution time, hold durations.
- Protect safety data with integrity mechanisms and memory protection, and verify configuration at load and periodically.
- Supervise control flow and timing with independent, windowed watchdogs serviced only after verified correct cycles.
- Use redundancy and diversity where the risk justifies it, and analyze common cause failures.
- Latch serious faults and require explicit, verified resets.
- Treat startup, shutdown, brown-out and software updates as hazardous operations with their own checks.
- Verify defensive code with boundary tests, fault injection, fuzzing, timing measurements and structural coverage.
- Trace each defensive mechanism to the hazard it controls, so assessors can follow the argument.

---

### Emerging Directions

| Topic | Note |
| --- | --- |
| **Machine learning components** | Learned perception and planning can produce confident wrong outputs. A common defensive approach is to wrap them with a small, verified runtime monitor that enforces limits, checks plausibility and cross-checks against independent sensing. [Inference] Methods for certifying learned components in higher-integrity roles are still evolving, so agree on the approach with the certification body. |
| **Memory-safe languages** | Languages with stronger compile-time guarantees remove entire categories of memory defects, but run-time defensive design (validation, supervision, safe states) remains necessary. |
| **Runtime verification** | Monitors generated from formal specifications observe execution traces and flag violations of safety properties. |
| **Resilience engineering for fleets** | Remote monitoring, staged rollouts and rollback complement local defensive design for deployed robots. Safety-relevant updates still require controlled impact analysis. |
| **Security and safety convergence** | Input validation, authentication and secure update mechanisms serve both goals. Regulation and standards increasingly require them together. |

---

**Conclusion**

Defensive design and robustness techniques place layered barriers along the path from fault to hazardous event: validation at trust boundaries, integrity protection of data, logical and plausibility checks, supervision of control flow and timing, redundancy where justified, and containment with a reachable safe state. Their value depends on three properties: each mechanism has a defined reaction, its detection and reaction fit inside the fault tolerant time interval, and it is verified by tests that actually trigger it. Defensive code that masks defects, adds untestable complexity or shares failure causes with what it monitors can reduce safety rather than improve it. Keep mechanisms simple, bounded and independent, trace them to hazards, and confirm standard-specific requirements against the current editions and your certification body.

**Related Topics**

- Hazard Analysis and Risk Assessment (FMEA, FTA, STPA)
- Freedom from Interference and Mixed-Criticality Partitioning
- Watchdogs, Diagnostics and Built-In Self-Test
- Safe Coding Standards (MISRA C, MISRA C++, CERT)
- Fault Injection and Robustness Testing
- Black Channel Communication and Safety Protocols
- Redundancy Architectures and Common Cause Failure Analysis
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- Safe Software Update and Secure Boot
- Runtime Monitoring of Machine Learning Components