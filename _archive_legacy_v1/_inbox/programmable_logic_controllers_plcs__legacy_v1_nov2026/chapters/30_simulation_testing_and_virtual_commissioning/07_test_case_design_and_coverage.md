## Test Case Design and Coverage


### Overview

**Test case design** is the systematic derivation of test inputs, preconditions, stimuli sequences, and expected results from requirements, specifications, risks, and the structure of the code. **Coverage** is the quantitative measure of how much of a defined test basis (requirements, input domain, states, transitions, code structure, faults) the executed tests have exercised.

For PLC software, test design must account for cyclic execution (inputs are sampled once per scan, logic executes, outputs are written at the end of the scan), time-dependent function blocks (timers, counters, edge detectors), retentive data, operating modes, and failure behavior of field devices. The same techniques apply at every test level: unit tests of function blocks, Software in the Loop (SiL) tests against a simulated plant, Hardware in the Loop (HiL) tests on the real CPU, and on-site acceptance tests.

**Key Points**

- A test is only as good as its design. Executing many arbitrary tests does not give confidence, and a small, deliberately derived set often finds more defects.
- Techniques fall into three families: **specification-based** (black-box), **structure-based** (white-box), and **experience-based**. They complement each other.
- Coverage is a measure of *test adequacy*, not of correctness. Full coverage with weak assertions finds nothing.
- Every test case needs a **test oracle** (the rule that decides pass or fail), preferably derived from requirements, never copied from the code under test.
- PLC-specific design topics require explicit attention: multi-scan behavior, time injection, initialization and restart, mode transitions, analog scaling, fault injection, and interlock combinations.
- Coverage targets should be risk-based. Safety-relevant logic warrants stronger criteria (for example Modified Condition/Decision Coverage) than convenience functions.
- Traceability from requirement to test case to result is part of the deliverable, not an afterthought.

### Terminology

| Term | Meaning |
| --- | --- |
| Test basis | The documents or artifacts from which tests are derived (functional specification, I/O list, P&ID, cause-and-effect matrix, hazard analysis, code) |
| Test condition | An aspect of the test basis that can be verified, such as "pump starts only if the valve is open" |
| Test case | A set of preconditions, inputs or stimuli, and expected results, written to exercise one or more test conditions |
| Test procedure / script | The ordered execution steps for one or more test cases |
| Test suite | A collection of test cases that is executed together |
| Test oracle | The mechanism that provides the expected result (a requirement, a calculation, an invariant, or a previous trusted version) |
| Test adequacy criterion | A rule defining when testing is "enough" (for example 100% branch coverage) |
| Coverage item | A countable element of the test basis (a requirement, a state, a branch, a condition) |
| Decision | A Boolean expression that determines program flow (the condition of an `IF`, a rung's power flow, a transition condition) |
| Condition | An atomic Boolean sub-expression within a decision that contains no other Boolean operators |
| MC/DC | **Modified Condition/Decision Coverage**: every condition in a decision has been shown to independently affect the decision's outcome |
| Scan cycle | The repeating PLC execution loop: read inputs into the process image, execute the program, write outputs |
| Test double | A stand-in (stub, fake, spy, mock) replacing a dependency that is unavailable or uncontrollable in the test environment |
| Mutation | A small deliberate change to the code (for example `>=` to `>`) used to check whether the tests notice |

### Test Design Process

```mermaid
flowchart TD
    A["Collect test basis: requirements, I/O list, P&ID, hazard analysis, code"] --> B["Analyze risk and assign test depth per function"]
    B --> C["Derive test conditions"]
    C --> D["Select techniques: equivalence classes, boundaries, decision tables, state transitions, fault injection"]
    D --> E["Design test cases with expected results (oracles)"]
    E --> F["Link test cases to requirements (traceability matrix)"]
    F --> G["Execute: unit, SiL, HiL, site"]
    G --> H["Measure coverage: requirements, input domain, states, code structure, faults"]
    H --> I{"Coverage target met and results explained?"}
    I -- "No" --> J["Analyze gaps: add tests, justify unreachable items, fix requirements or code"]
    J --> D
    I -- "Yes" --> K["Baseline test suite and report"]
```

**Step-by-step procedure**

1. **Identify the test basis** and check it for ambiguity, contradictions, and missing behavior. Reviewing the specification for testability is itself a defect-finding activity.
2. **Assess risk.** Rank functions by consequence of failure (safety, product loss, equipment damage, downtime) and by likelihood of defects (complexity, novelty, change frequency).
3. **Derive test conditions** from each requirement, including negative conditions ("must not happen") and non-functional conditions (response time, restart behavior).
4. **Choose techniques** that fit each condition (see the technique catalogue below).
5. **Write test cases** with explicit preconditions, stimuli, timing, and expected results.
6. **Assign each test case to a level** (unit, SiL, HiL, site) according to what it needs: real timing and hardware belong to HiL, logic belongs to unit and SiL, wiring and safety validation belong to site.
7. **Trace** requirements to test cases and results.
8. **Execute and measure coverage.** Study uncovered items: missing tests, dead code, or missing requirements.
9. **Review** the test suite itself, using mutation checks or peer review.
10. **Maintain** the suite when requirements or code change.

### Test Case Anatomy

| Field | Content |
| --- | --- |
| ID | Unique, structured identifier (for example `TC-PUMP-REQ012-03`) |
| Title | Short statement of the behavior |
| Requirement / risk reference | Link to specification clause, hazard, or alarm entry |
| Level and environment | Unit, SiL, HiL, or site, and the platform configuration |
| Preconditions | Initial machine state, mode, recipe, retentive data, simulated plant state |
| Stimuli (with timing) | Inputs, forced values, fault injections, operator actions, with durations and scan counts |
| Expected result (oracle) | Output values, states, alarms, times, with tolerances |
| Pass/fail criteria | How the result is evaluated (exact, tolerance band, time window, invariant) |
| Cleanup / postconditions | Reset actions that return to a known state |
| Priority / risk class | Drives execution order and coverage depth |
| Notes | Known limitations of the test environment (stubs, model fidelity) |

**Naming guideline.** Name tests by behavior, not by implementation (`Rises_After_Debounce_Time`, not `Test1`).

### Specification-Based (Black-Box) Techniques

#### Equivalence Partitioning

The input domain is divided into classes in which the system is expected to behave identically. One representative per class is tested.

| Input | Valid classes | Invalid classes |
| --- | --- | --- |
| Operating mode (enumeration) | Auto, Manual, Setup | Undefined enumeration value, mode change during motion |
| Level transmitter (0–100 %) | 0–5 (very low), 5–15 (low), 15–85 (normal), 85–95 (high), 95–100 (very high) | Below range, above range, wire break, quality bad |
| Recipe speed (50–1500 rpm) | Within range | Below minimum, above maximum, zero |
| Sensor state | Healthy and active, healthy and inactive | Stuck active, stuck inactive, flickering |

For $n$ independent inputs with $p_i$ classes each, testing every class once needs at least $\max_i p_i$ tests, and testing all combinations needs $\prod_i p_i$ tests.

#### Boundary Value Analysis (BVA)

Defects cluster at the edges of classes (off-by-one errors, `>` versus `>=`, threshold handling). For each boundary $b$ with resolution $r$, tests are placed at $b-r$, $b$, and $b+r$.

For $n$ independent inputs with one lower and one upper bound each:

| Variant | Test count |
| --- | --- |
| Standard (min, min+1, nominal, max-1, max) | $4n+1$ |
| Robust (adds min-1 and max+1) | $6n+1$ |
| Worst-case (all combinations of the five values) | $5^n$ |
| Robust worst-case | $7^n$ |

**Analog scaling example.** A 0–100 % signal is delivered as a raw integer with a nominal range 0 to 27648 (a common but module-dependent representation, so check the module documentation):

$$X = 100\cdot\frac{N}{27648}$$

Boundary tests for the raw value: $N = -1$, $0$, $1$, $27647$, $27648$, $27649$, plus the module-specific over-range and wire-break values. Test the behavior beyond nominal range (clamp, substitute value, alarm) because it is a frequent source of faults.

**Timer-related boundaries.** For a timer-based decision with preset $T_{set}$ and scan time $T_{scan}$, the observable output change occurs in the window

$$T_{set} \le t_{obs} \le T_{set} + T_{scan}$$

(plus communication latency in coupled test setups). Tests should check that the output has *not* changed one scan before $T_{set}$ and *has* changed within one scan after it. When time is injected as a parameter, the boundary check is exact.

#### Decision Table Testing

A decision table lists combinations of conditions and the required actions. It suits permissives, interlocks, and mode logic.

**Example specification.** The pump may run (`RunOK`) only when: the machine is in Auto mode (`A`), the emergency stop circuit is healthy (`B`), the tank level is above the minimum (`C`), and either the suction valve is confirmed open (`D`) or the bypass is active (`E`).

$$RunOK = A \wedge B \wedge C \wedge (D \vee E)$$

Exhaustive testing needs $2^5 = 32$ combinations. Modified Condition/Decision Coverage (MC/DC) needs only $n+1 = 6$ cases here (derived in the worked example below).

#### Cause-and-Effect Matrix Testing

Process plants often specify interlocks in a cause-and-effect matrix (causes in rows, effects in columns). Each marked intersection is a test condition ("cause X trips effect Y"), and each blank intersection is a negative test condition ("cause X must not trip effect Z"). Coverage is measured as the fraction of intersections (marked and blank) that were tested.

#### State-Transition Testing

Sequences, modes, and machine states are naturally modeled as state machines. Test design derives cases from the state diagram and from the state-event table.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: T1 Start and permissive
    Starting --> Running: T2 Feedback OK
    Starting --> Fault: T3 Feedback timeout
    Starting --> Stopping: T8 Stop
    Running --> Stopping: T4 Stop
    Running --> Fault: T5 Overload or feedback lost
    Stopping --> Idle: T6 Speed zero
    Fault --> Idle: T7 Reset and healthy
```

**Coverage levels for state machines**

| Level | Definition | Count for the example (5 states, 8 transitions, 7 events) |
| --- | --- | --- |
| State coverage | Every state is visited | 5 |
| Transition (0-switch) coverage | Every transition is taken | 8 |
| 1-switch coverage | Every valid pair of consecutive transitions | 11 |
| Invalid event coverage | Every undefined state-event pair is tested for "ignored or defined reaction" | $5\times7-8 = 27$ cells |

The number of 1-switch sequences is

$$N_{1\text{-switch}} = \sum_{s\in S} in(s)\cdot out(s)$$

where $in(s)$ and $out(s)$ are the numbers of incoming and outgoing transitions of state $s$. For the example: Idle $2\cdot1$, Starting $1\cdot3$, Running $1\cdot2$, Stopping $2\cdot1$, Fault $2\cdot1$, total $2+3+2+2+2=11$.

Check that unspecified state-event combinations are defined. A specification that does not say what a `Start` command does in the `Fault` state has a gap that should be resolved, and the test is then written for the resolved behavior.

#### Combinatorial (Pairwise) Testing

When many parameters interact (product variants, recipe options, communication settings), exhaustive combination is impractical. Pairwise testing ensures every pair of parameter values appears in at least one test. Many defects are triggered by one or two factors, so pairwise sets detect a large share of interaction defects at a small cost. [Inference: the share varies by system, and higher-strength combinations (3-wise) are used where interactions are known to involve more factors.]

For $k$ parameters with $v$ values each:

$$N_{exhaustive} = v^{k}, \qquad N_{pairs} = \binom{k}{2}v^{2}, \qquad N_{pairwise,min} \ge v^{2}$$

Each test covers $\binom{k}{2}$ pairs, so a lower bound is $N_{pairwise,min} \ge N_{pairs}/\binom{k}{2} = v^2$. For $k=4$, $v=3$: exhaustive is $81$ tests, there are $54$ pairs to cover, and the theoretical minimum is $9$ tests. Practical generators typically produce a few more than the minimum.

#### Scenario and Use-Case Testing

Scenario tests follow an operator or production story from start to end: cold start, product changeover, production run, stop, restart after fault. They detect integration and sequencing defects that isolated unit tests do not find.

#### Timing and Sequence Testing

| Test type | Design approach |
| --- | --- |
| Response time | Stimulus at a known instant, measure output change, compare with the allowed window |
| Timeout supervision | Withhold feedback and check fault generation at $T_{set}$ |
| Simultaneous events | Apply two commands in the same scan and in adjacent scans |
| Event ordering | Reverse the order of normally ordered events |
| Pulse width | Use pulses longer than a minimum $t_{pulse} \ge k\,(T_{scan}+T_{comm})$ (with a safety factor $k \ge 2$ [Inference: choose per risk tolerance]) for functional tests, and deliberately shorter pulses to test robustness |
| Rate and frequency | Rapid toggling of inputs, counter overflow, high event rates |

#### Fault Injection and Robustness Testing

| Fault class | Examples | What the test verifies |
| --- | --- | --- |
| Sensor | Stuck high, stuck low, flicker, drift, out of range, wire break, bad quality | Plausibility checks, debounce, substitute values, alarms |
| Actuator | Valve not moving, cylinder too slow, motor feedback missing | Supervision timers, fault states, safe outputs |
| Drive / device | Fault bit, warning, communication loss | Diagnostics evaluation and recovery |
| Communication | Heartbeat lost, stale data, invalid quality, delayed telegrams | Fallback behavior, watchdogs |
| Operator | Invalid recipe, mode change mid-sequence, repeated commands | Robustness of the state machine and input validation |
| Power / medium | Air or power loss in motion, restart in any state | Fail-safe positions and restart logic |

Each injected fault is evaluated against three outcomes: **detected** (alarm or fault state within the specified time), **contained** (no hazardous output combination), and **recoverable** (a defined reset path exists). Fault coverage is

$$C_{fault} = \frac{N_{faults,tested}}{N_{faults,catalogued}} \times 100\%$$

#### Property-Based and Randomized Testing

Instead of fixed examples, tests generate random input sequences and check **invariants** that must always hold, for example "the fill valve and the drain valve are never open at the same time" or "the output never changes within 20 ms of the previous change." The random seed must be recorded so a failing sequence can be replayed. This technique suits state machines and interlock networks where hand-picked cases miss rare combinations.

### Structure-Based (White-Box) Techniques

#### Structural Coverage Criteria

| Criterion | Requirement | Strength |
| --- | --- | --- |
| Statement coverage | Every executable statement runs at least once | Weakest |
| Branch (decision) coverage | Every decision evaluates to both true and false | Subsumes statement coverage |
| Condition coverage | Every condition evaluates to both true and false | Does not guarantee decision coverage |
| Condition/decision coverage | Both of the above | Does not show independent influence |
| **MC/DC** | Each condition independently affects the decision outcome (shown by a pair of tests differing in that condition only, or by masking) | Subsumes branch and condition coverage |
| Multiple condition coverage (MCC) | All $2^n$ combinations of the conditions | Strongest, impractical for large $n$ |
| Path coverage | Every distinct path through the unit | Grows exponentially with decisions and loops |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Structural Coverage Subsumption (svg_diagram)</text>
<text x="410" y="48" text-anchor="middle" font-size="11" fill="#1a1a1a">An arrow points from the stronger criterion to the weaker criterion it subsumes</text>
<rect x="20" y="90" width="160" height="90" rx="6" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="100" y="116" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Statement</text>
<text x="100" y="138" text-anchor="middle" fill="#1a1a1a">Each statement runs</text>
<text x="100" y="158" text-anchor="middle" fill="#1a1a1a">Min tests: 1 path</text>
<rect x="230" y="90" width="160" height="90" rx="6" fill="#e8f4ea" stroke="#2f6b3a" stroke-width="1.5" />
<text x="310" y="116" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Branch</text>
<text x="310" y="138" text-anchor="middle" fill="#1a1a1a">Each decision T and F</text>
<text x="310" y="158" text-anchor="middle" fill="#1a1a1a">Decision: 2 tests</text>
<rect x="440" y="90" width="160" height="90" rx="6" fill="#fdf3e3" stroke="#a76a12" stroke-width="1.5" />
<text x="520" y="116" text-anchor="middle" font-weight="bold" fill="#1a1a1a">MC/DC</text>
<text x="520" y="138" text-anchor="middle" fill="#1a1a1a">Each condition independent</text>
<text x="520" y="158" text-anchor="middle" fill="#1a1a1a">n+1 to 2n tests</text>
<rect x="650" y="90" width="150" height="90" rx="6" fill="#fdecec" stroke="#a33a3a" stroke-width="1.5" />
<text x="725" y="116" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Multiple Condition</text>
<text x="725" y="138" text-anchor="middle" fill="#1a1a1a">All combinations</text>
<text x="725" y="158" text-anchor="middle" fill="#1a1a1a">2^n tests</text>
<line x1="650" y1="135" x2="602" y2="135" stroke="#37506b" stroke-width="1.5" marker-end="url(#cov_arr)" />
<line x1="440" y1="135" x2="392" y2="135" stroke="#37506b" stroke-width="1.5" marker-end="url(#cov_arr)" />
<line x1="230" y1="135" x2="182" y2="135" stroke="#37506b" stroke-width="1.5" marker-end="url(#cov_arr)" />
<rect x="230" y="250" width="160" height="90" rx="6" fill="#f3eefa" stroke="#5a3d82" stroke-width="1.5" />
<text x="310" y="276" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Path</text>
<text x="310" y="298" text-anchor="middle" fill="#1a1a1a">Every path through unit</text>
<text x="310" y="318" text-anchor="middle" fill="#1a1a1a">Grows with loops</text>
<line x1="310" y1="250" x2="310" y2="182" stroke="#37506b" stroke-width="1.5" marker-end="url(#cov_arr)" />
<text x="320" y="222" font-size="11" fill="#1a1a1a">subsumes</text>
<rect x="440" y="250" width="360" height="90" rx="6" fill="#ffffff" stroke="#555555" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="620" y="276" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Other adequacy views (not in the chain)</text>
<text x="620" y="298" text-anchor="middle" fill="#1a1a1a">Requirement, state, transition, input domain</text>
<text x="620" y="318" text-anchor="middle" fill="#1a1a1a">Fault coverage and mutation score</text>
<text x="410" y="400" text-anchor="middle" font-size="11" fill="#1a1a1a">Path coverage subsumes branch coverage but is not directly comparable to MC/DC in strength.</text>
</svg>

#### MC/DC Mechanics

For a decision with $n$ conditions, a minimal MC/DC set needs at least

$$N_{MC/DC,min} = n + 1$$

tests and at most $2n$ when no pair of tests can be shared. Exhaustive (multiple condition) testing needs $N_{MCC}=2^n$ tests. For an interlock with 8 conditions: 9 to 16 tests against 256.

A condition $c_i$ is shown to be independent when there exist two tests whose condition vectors differ only in $c_i$ (in the *unique-cause* form) and whose decision outcomes differ. The *masking* form accepts pairs in which the other differing conditions cannot influence the outcome because of the Boolean structure.

#### Cyclomatic Complexity as a Test-Effort Indicator

For a control flow graph with $E$ edges, $N$ nodes, and one connected component:

$$V(G) = E - N + 2$$

For a single-entry, single-exit unit, $V(G) = D + 1$ with $D$ the number of binary decision points. $V(G)$ is the number of linearly independent paths and a lower bound on the number of test cases needed for branch coverage. Units with $V(G)$ above roughly 10 are generally candidates for refactoring before testing. [Inference: thresholds are conventions, not standards.]

#### Coverage by PLC Language

| Language | Coverage items | Notes |
| --- | --- | --- |
| Structured Text (ST) | Statements, `IF`/`ELSIF` branches, `CASE` labels (including the `ELSE` path), loop executions (zero, one, many iterations), conditions in Boolean expressions | Closest to conventional software coverage |
| Ladder Diagram (LD) | Rungs (energized and de-energized), contacts (true and false), coils (set and reset), parallel branches (each branch independently conducting) | A rung is a decision, and each series-parallel contact network corresponds to a Boolean expression, so MC/DC applies |
| Function Block Diagram (FBD) | Networks, block outputs (both states), connections toggled, each input of Boolean blocks independently | Treat each Boolean network as an expression |
| Sequential Function Chart (SFC) | Steps, transitions, actions by qualifier (for example N, S, R, L, D, P), parallel branches and their synchronization | Transition coverage corresponds to state machine coverage |
| Instruction List (IL) | Instructions, conditional jumps and returns | Deprecated in the third edition of IEC 61131-3 |

Automated structural-coverage tooling is vendor-dependent and limited for IEC 61131-3 languages. Where tools are unavailable, teams use manual instrumentation (hit counters), simulator trace analysis, or review-based tracking. [Unverified: availability varies by product and version.]

### Experience-Based Techniques

| Technique | Description | PLC examples |
| --- | --- | --- |
| Error guessing | Tests designed from knowledge of typical defects | Counter wrap-around, division by zero, `INT` overflow, unsigned underflow, edge detection firing on the first scan after a download |
| Checklist-based testing | Reusable lists applied per unit type | Motor block checklist: start, stop, feedback timeout, overload, reset, mode change, restart |
| Exploratory testing | Simultaneous learning, design, and execution against a simulation | Operators experiment on the virtual plant to expose unexpected states |
| Defect-history testing | Tests derived from past incidents | Regression tests for every defect found on site |

### PLC-Specific Test Design Topics

| Topic | Design guidance |
| --- | --- |
| Multi-scan behavior | State machines and timers show behavior only over several scans. Specify the number of scans or the simulated time between steps, and check outputs after each step |
| Time injection | Where possible, units receive the elapsed time as an input, which lets tests simulate seconds in a few calls. For blocks using the runtime clock, use a scaled clock shared by the code and the plant model |
| Edge-triggered logic | Test the first scan after start, a held input, a missed pulse (shorter than a scan), and repeated edges |
| Set/reset dominance | Test simultaneous set and reset in the same scan for latches |
| Initialization and restart | Cold start, warm start, download during operation, retentive data after power loss, outputs in the first scan |
| Operating modes | Each mode's behavior and every legal and illegal mode transition, including transitions during motion |
| Alarm handling | Raise, acknowledge, clear, re-alarm, alarm flood, shelving, priority, and latching behavior |
| Analog processing | Scaling, clamping, filtering, hysteresis, over-range, under-range, wire break, `REAL` special values, and unit conversion |
| Data types and limits | Overflow of `INT` and `DINT`, signed and unsigned comparisons, `TIME` arithmetic range, string length limits, array bounds |
| Scan-order dependence | Logic that depends on block execution order or on a value written earlier in the same scan. Reorder or isolate to expose hidden coupling |
| Communication | Heartbeat loss, stale data, timestamp handling, reconnect, quality bits |
| Recipes and parameters | Valid ranges, defaults after download, parameter changes during operation |
| Safety-related logic | Logic can be exercised by tests, but validation of safety functions on the real safety system remains mandatory under the applicable machine-safety or process-safety standard |

### Test Oracles

| Oracle type | Description | Strengths and risks |
| --- | --- | --- |
| Requirement-derived | Expected value is computed from the specification | Preferred. Independent of the implementation |
| Table or reference data | Expected outputs from a decision table, a lookup, or an engineering calculation | Easy to review |
| Invariant / property | A rule that must hold in all states | Strong for random and long-running tests |
| Differential (back-to-back) | Compare the new version with a trusted previous version for the same input trace | Good for refactoring. Reproduces old defects too |
| Plant-model derived | The expected behavior arises from the simulated process | Depends on the model's validity |
| Human judgment | Inspection of alarms, HMI screens | Needed for usability, but not repeatable |

For numeric results a tolerance-aware comparison is used:

$$\left|y_{act}-y_{exp}\right| \le \varepsilon_{abs}+\varepsilon_{rel}\left|y_{exp}\right|$$

with an absolute tolerance $\varepsilon_{abs}$ (important near zero) and a relative tolerance $\varepsilon_{rel}$. Tolerances should follow from the accuracy requirement and the resolution of the signals, not from the observed output.

### Coverage Measures and Targets

| Measure | Formula or definition | Typical use |
| --- | --- | --- |
| Requirement coverage | $C_{req}=\dfrac{N_{req,tested}}{N_{req,total}}\times100\%$ | Verification completeness, traceability |
| Input domain coverage | Fraction of equivalence classes and boundaries exercised | Black-box adequacy |
| State coverage | $C_{state}=\dfrac{N_{states,visited}}{N_{states,total}}\times100\%$ | Sequence and mode logic |
| Transition coverage | $C_{trans}=\dfrac{N_{trans,taken}}{N_{trans,total}}\times100\%$ | Sequence and mode logic |
| Statement coverage | $C_{stmt}=\dfrac{N_{stmt,executed}}{N_{stmt,total}}\times100\%$ | Structural minimum |
| Branch coverage | $C_{br}=\dfrac{N_{outcomes,taken}}{N_{outcomes,total}}\times100\%$ | Common structural target |
| MC/DC coverage | $C_{MC/DC}=\dfrac{N_{conditions,independent}}{N_{conditions,total}}\times100\%$ | Safety-relevant decisions |
| I/O coverage | Fraction of I/O signals toggled in both directions at least once | Mapping and loop checks |
| Alarm coverage | Fraction of alarms triggered, acknowledged, and cleared | Alarm management |
| Fault coverage | $C_{fault}=\dfrac{N_{faults,tested}}{N_{faults,catalogued}}\times100\%$ | Diagnostic and robustness testing |
| Mutation score | $MS=\dfrac{N_{killed}}{N_{total}-N_{equivalent}}\times100\%$ | Quality of the assertions |

**Example of risk-based targets.** The following is an illustrative scheme, not a normative one. Project-specific values must be agreed with the stakeholders and, where relevant, with the safety assessor.

| Risk class | Example functions | Requirement coverage | Structural target (illustrative) | Additional measures |
| --- | --- | --- | --- | --- |
| Low | Convenience display logic, reporting | 100% of requirements | Statement coverage | Review |
| Medium | Production sequences, recipes, standard interlocks | 100% | Branch coverage, state and transition coverage | Fault injection for key devices |
| High | Equipment protection, product safety, critical alarms | 100% | MC/DC on interlock decisions | Mutation checks, independent review, HiL timing tests |
| Safety-related | Logic supporting a safety function | 100% | Stronger criteria as required by the applicable standard and integrity level | Formal verification evidence where applicable, validation on the real system |

[Inference: the examples illustrate common practice, and requirements for specific integrity levels are defined by the applicable standard.]

**Handling uncovered items.** For every uncovered coverage item, one of four outcomes is documented: (1) a new test is written, (2) the code is **dead** or unreachable and is removed, (3) the item is **defensive code** (for example, an unreachable `ELSE` for an enumeration) and is justified, or (4) the requirement is missing or wrong and is corrected. A coverage percentage without explanation of the remainder is a weak statement.

### Test Prioritization and Test Depth

Risk can be estimated per function as

$$R = S \times P$$

with $S$ the severity of failure consequences and $P$ the probability of a defect or failure (rating scales agreed in the project). A failure mode and effects analysis often uses a risk priority number:

$$RPN = S \times O \times D$$

where $O$ is occurrence and $D$ is detectability ratings. Higher scores receive earlier, deeper, and more independent tests.

For regression suites, the effectiveness of an execution order can be assessed with the Average Percentage of Faults Detected (APFD):

$$APFD = 1-\frac{TF_1+TF_2+\dots+TF_m}{n\,m}+\frac{1}{2n}$$

with $n$ test cases, $m$ faults, and $TF_i$ the position of the first test that detects fault $i$. Higher values mean faults are found earlier in the execution order.

### Worked Example 1: MC/DC for a Pump Permissive

**Specification.** `RunOK = A AND B AND C AND (D OR E)` with `A` = Auto mode, `B` = emergency stop healthy, `C` = level above minimum, `D` = suction valve confirmed open, `E` = bypass active.

**Derivation of a minimal MC/DC set (unique-cause form)**

Start with a base vector where the decision is true, then flip each condition so that the outcome changes.

| Test | A | B | C | D | E | RunOK | Independence demonstrated |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T1 | 1 | 1 | 1 | 1 | 0 | 1 | Base case. Pair partner for A, B, C, D |
| T2 | 0 | 1 | 1 | 1 | 0 | 0 | A (T1 and T2) |
| T3 | 1 | 0 | 1 | 1 | 0 | 0 | B (T1 and T3) |
| T4 | 1 | 1 | 0 | 1 | 0 | 0 | C (T1 and T4) |
| T5 | 1 | 1 | 1 | 0 | 0 | 0 | D (T1 and T5) |
| T6 | 1 | 1 | 1 | 0 | 1 | 1 | E (T5 and T6) |

Six tests satisfy $n+1 = 6$. Exhaustive testing would need 32.

**Block under test**

```pascal
FUNCTION_BLOCK FB_PumpPermissive
VAR_INPUT
    xAuto      : BOOL;   // A
    xEStopOK   : BOOL;   // B
    xLevelOK   : BOOL;   // C
    xValveOpen : BOOL;   // D
    xBypass    : BOOL;   // E
END_VAR
VAR_OUTPUT
    xRunOK : BOOL;
END_VAR

xRunOK := xAuto AND xEStopOK AND xLevelOK AND (xValveOpen OR xBypass);
```

**Table-driven test** (array initialization and structure syntax can vary slightly between vendors):

```pascal
TYPE ST_PermCase :
STRUCT
    xAuto      : BOOL;
    xEStopOK   : BOOL;
    xLevelOK   : BOOL;
    xValveOpen : BOOL;
    xBypass    : BOOL;
    xExpected  : BOOL;     // From the requirement, not from the code
    sId        : STRING(8);
END_STRUCT
END_TYPE
```

```pascal
PROGRAM PRG_Test_PumpPermissive
VAR
    fbDut   : FB_PumpPermissive;
    aCase   : ARRAY[1..6] OF ST_PermCase := [
        (xAuto := TRUE,  xEStopOK := TRUE,  xLevelOK := TRUE,  xValveOpen := TRUE,  xBypass := FALSE, xExpected := TRUE,  sId := 'T1'),
        (xAuto := FALSE, xEStopOK := TRUE,  xLevelOK := TRUE,  xValveOpen := TRUE,  xBypass := FALSE, xExpected := FALSE, sId := 'T2'),
        (xAuto := TRUE,  xEStopOK := FALSE, xLevelOK := TRUE,  xValveOpen := TRUE,  xBypass := FALSE, xExpected := FALSE, sId := 'T3'),
        (xAuto := TRUE,  xEStopOK := TRUE,  xLevelOK := FALSE, xValveOpen := TRUE,  xBypass := FALSE, xExpected := FALSE, sId := 'T4'),
        (xAuto := TRUE,  xEStopOK := TRUE,  xLevelOK := TRUE,  xValveOpen := FALSE, xBypass := FALSE, xExpected := FALSE, sId := 'T5'),
        (xAuto := TRUE,  xEStopOK := TRUE,  xLevelOK := TRUE,  xValveOpen := FALSE, xBypass := TRUE,  xExpected := TRUE,  sId := 'T6')];
    i       : INT;
    iFailed : INT;
    sFirst  : STRING(8);
    xDone   : BOOL;
END_VAR

IF NOT xDone THEN
    FOR i := 1 TO 6 DO
        fbDut(xAuto := aCase[i].xAuto, xEStopOK := aCase[i].xEStopOK,
              xLevelOK := aCase[i].xLevelOK, xValveOpen := aCase[i].xValveOpen,
              xBypass := aCase[i].xBypass);
        IF fbDut.xRunOK <> aCase[i].xExpected THEN
            iFailed := iFailed + 1;
            IF sFirst = '' THEN sFirst := aCase[i].sId; END_IF;
        END_IF;
    END_FOR
    xDone := TRUE;
END_IF;
```

**Output**

| Result item | Expected value (correct implementation) |
| --- | --- |
| `xDone` | TRUE after the first scan |
| `iFailed` | 0 |
| `sFirst` | empty |

**Mutation check.** If a mutant replaces `(xValveOpen OR xBypass)` with `(xValveOpen AND xBypass)`, T1 fails (expected TRUE, actual FALSE) and the mutant is killed. If a mutant drops `xLevelOK` from the expression, T4 fails. A test set that contained only the T1 base case would let both mutants survive.

### Worked Example 2: Boundary Tests Mapped to Branch Coverage

**Specification.** A level classifier receives `rValue` in percent with a resolution of 0.1. The valid range is $-5.0$ to $105.0$ (outside it, the result is *invalid*, class 9). Classes: very low (2) at $\le 5.0$, low (1) at $\le 15.0$, high (3) at $\ge 85.0$, very high (4) at $\ge 95.0$, otherwise normal (0).

```pascal
FUNCTION F_ClassifyLevel : INT
VAR_INPUT
    rValue : REAL;
END_VAR

IF rValue < -5.0 OR rValue > 105.0 THEN
    F_ClassifyLevel := 9;          // Branch 1: invalid
ELSIF rValue >= 95.0 THEN
    F_ClassifyLevel := 4;          // Branch 2: very high
ELSIF rValue >= 85.0 THEN
    F_ClassifyLevel := 3;          // Branch 3: high
ELSIF rValue <= 5.0 THEN
    F_ClassifyLevel := 2;          // Branch 4: very low
ELSIF rValue <= 15.0 THEN
    F_ClassifyLevel := 1;          // Branch 5: low
ELSE
    F_ClassifyLevel := 0;          // Branch 6: normal
END_IF;
```

**Boundary-derived test cases**

| Test | `rValue` | Expected class | Branch exercised |
| --- | --- | --- | --- |
| B01 | $-5.1$ | 9 | 1 |
| B02 | $-5.0$ | 2 | 4 |
| B03 | $5.0$ | 2 | 4 |
| B04 | $5.1$ | 1 | 5 |
| B05 | $15.0$ | 1 | 5 |
| B06 | $15.1$ | 0 | 6 |
| B07 | $84.9$ | 0 | 6 |
| B08 | $85.0$ | 3 | 3 |
| B09 | $94.9$ | 3 | 3 |
| B10 | $95.0$ | 4 | 2 |
| B11 | $105.0$ | 4 | 2 |
| B12 | $105.1$ | 9 | 1 |

**Output (coverage view)**

| Metric | Result |
| --- | --- |
| Tests | 12 |
| Branches covered | 6 of 6 (100%) |
| Boundaries tested | All 6 thresholds on both sides |
| Mutation `>=` to `>` at 95.0 | Killed by B10 |
| Mutation `<=` to `<` at 5.0 | Killed by B03 |

Floating-point comparisons at exact thresholds depend on the representation of values such as 84.9 or 15.1. Tests should use values that are exactly representable or apply the comparison semantic defined for the project. [Inference: exact decimal thresholds in `REAL` arithmetic can behave unexpectedly because of binary representation, so design requirements with this in mind.]

### Worked Example 3: Branch-Hit Instrumentation

When no coverage tool is available, a block can be instrumented with hit counters that exist only in test builds. Conditional compilation and build configuration details are vendor-specific.

```pascal
FUNCTION_BLOCK FB_CoverageProbe
VAR_INPUT
    iId : INT;                                  // Branch identifier 1..N
END_VAR
VAR_OUTPUT
    aHits : ARRAY[1..16] OF UDINT;              // Hit counter per branch
END_VAR

IF iId >= 1 AND iId <= 16 THEN
    aHits[iId] := aHits[iId] + 1;
END_IF;
```

The unit calls `fbProbe(iId := 3);` inside branch 3 in the test build only. After the test run, the host reads `aHits` and computes

$$C_{br} = \frac{\left|\{i : aHits_i > 0\}\right|}{N_{branches}} \times 100\%$$

Instrumentation changes timing and memory use. It must be removed (or compiled out) in the production build, and results should be interpreted with that in mind.

### Worked Example 4: Tooling to Check MC/DC and Generate Pairwise Sets (Python)

Computing MC/DC independence pairs and pairwise sets is easy to automate on a PC. The script is self-contained and operates on a Boolean expression and on parameter lists.

```python
"""test_design_tools.py - verify an MC/DC test set and generate a pairwise set (illustrative)."""
from itertools import combinations, product


def decision(a, b, c, d, e):
    return a and b and c and (d or e)


COND_NAMES = ["A", "B", "C", "D", "E"]


def independence_pairs(tests, f):
    """Unique-cause MC/DC: pairs that differ in exactly one condition and give different outcomes."""
    pairs = {i: [] for i in range(len(tests[0]))}
    for t1, t2 in combinations(tests, 2):
        diff = [i for i, (x, y) in enumerate(zip(t1, t2)) if x != y]
        if len(diff) == 1 and f(*t1) != f(*t2):
            pairs[diff[0]].append((t1, t2))
    return pairs


def achieves_mcdc(tests, f):
    pairs = independence_pairs(tests, f)
    return all(len(v) > 0 for v in pairs.values())


def minimal_mcdc_set(f, n):
    """Brute-force search for the smallest test set that achieves unique-cause MC/DC."""
    vectors = list(product([False, True], repeat=n))
    for size in range(n + 1, 2 * n + 1):
        for subset in combinations(vectors, size):
            if achieves_mcdc(list(subset), f):
                return list(subset)
    return None


def pairwise(params):
    """Greedy pairwise generator: params is a dict name -> list of values."""
    names = list(params)
    uncovered = set()
    for (i, a), (j, b) in combinations(enumerate(names), 2):
        for va in params[a]:
            for vb in params[b]:
                uncovered.add((i, va, j, vb))
    rows = list(product(*params.values()))
    suite = []
    while uncovered:
        best, best_gain = None, -1
        for row in rows:
            gain = sum(1 for (i, va, j, vb) in uncovered if row[i] == va and row[j] == vb)
            if gain > best_gain:
                best, best_gain = row, gain
        suite.append(best)
        uncovered = {(i, va, j, vb) for (i, va, j, vb) in uncovered
                     if not (best[i] == va and best[j] == vb)}
    return names, suite


if __name__ == "__main__":
    mcdc = minimal_mcdc_set(decision, 5)
    print("Minimal MC/DC set size:", len(mcdc))
    for t in mcdc:
        print([int(x) for x in t], "->", int(decision(*t)))

    names, suite = pairwise({
        "mode":   ["Auto", "Manual", "Setup"],
        "recipe": ["R1", "R2", "R3"],
        "speed":  ["Low", "Mid", "High"],
        "comm":   ["Online", "Degraded", "Offline"],
    })
    print("Pairwise rows:", len(suite), "(exhaustive: 81)")
    for row in suite:
        print(dict(zip(names, row)))
```

**Output** (illustrative, the exact vectors and row order can differ):

| Item | Result |
| --- | --- |
| Minimal MC/DC set size | 6, equal to $n+1$ |
| Pairwise rows | About 9 to 12, against 81 for exhaustive combination |

The brute-force MC/DC search examines subsets of the $2^5 = 32$ vectors, which is quick for small $n$ but grows rapidly for larger decisions. For larger expressions, dedicated tools or hand derivation using the Boolean structure are used.

### Test Design at Each Test Level

| Level | Typical test basis | Emphasis | Typical techniques |
| --- | --- | --- | --- |
| Unit | Function block specification, code | Logic correctness, boundaries, state machines | Equivalence classes, BVA, decision tables, MC/DC, mutation checks |
| Component / integration | Interface specification, device and station logic | Interactions of blocks, handshakes, initialization | State-transition tests, sequence tests, fault injection with fakes |
| System (SiL) | Functional specification, plant model | Complete sequences, modes, alarms, recipes | Scenario tests, cause-and-effect tests, property-based tests |
| System (HiL) | Hardware configuration, timing requirements | Real scan time, communication, restart, I/O behavior | Timing and load tests, electrical and communication faults |
| Site acceptance | Contract, loop-check lists, safety validation plan | Wiring, calibration, tuning, safety functions, performance | Loop checks, functional demonstrations, endurance runs |

Test cases defined at the unit or SiL level are frequently reusable at HiL with a different back-end adapter, which preserves the design effort.

### Traceability

A **traceability matrix** links requirements to test cases and results:

| Requirement | Description | Test cases | Level | Last result | Coverage status |
| --- | --- | --- | --- | --- | --- |
| REQ-012 | Pump runs only if A, B, C and (D or E) | TC-PUMP-012-01..06 | Unit | Pass | MC/DC achieved |
| REQ-021 | Level class thresholds with 0.1 % resolution | TC-LVL-021-01..12 | Unit | Pass | Boundaries covered |
| REQ-033 | Conveyor feedback timeout fault after 2 s | TC-CONV-033-01..04 | SiL | Pass | Window and boundary tested |
| REQ-047 | Restart after power loss resumes in safe state | TC-RST-047-01..05 | HiL | Open | Not yet executed |

The matrix is checked in both directions: every requirement has at least one test (forward traceability), and every test links to a requirement or risk (backward traceability). Tests without a link show either missing requirements or unnecessary tests.

### Test Suite Quality and Maintenance

| Practice | Purpose |
| --- | --- |
| Peer review of test cases | Finds wrong expected values and gaps |
| Mutation checks | Verifies that tests detect small code changes |
| Test independence | Each test establishes its own initial state. Randomize order periodically |
| Deterministic execution | Avoid timing-dependent assertions in non-deterministic environments, or use tolerance windows |
| Flaky-test policy | Treat intermittent failures as defects and fix the cause |
| Versioning | Keep test cases, scripts, models, and expected results under version control together with the code |
| Change impact analysis | After a requirement or code change, identify and update affected test cases |
| Retirement | Remove obsolete tests deliberately and document the reason |
| Metrics | Track defects found by level, defect escape rate to site, coverage trends, and test execution time |

**Defect detection percentage** per test level:

$$DDP_{L} = \frac{N_{L}}{N_{L}+N_{later}}\times100\%$$

where $N_L$ is the number of defects found at level $L$ and $N_{later}$ the number found in later phases. A persistently low value at one level indicates weak test design there.

### Standards and Reference Frameworks

| Standard / guideline | Relevance |
| --- | --- |
| IEC 61131-3 | PLC languages (ST, LD, FBD, SFC, IL), defining the code structures that coverage criteria map to |
| ISO/IEC/IEEE 29119 (notably Part 4) | Test processes, documentation, and test design techniques (equivalence partitioning, boundary value analysis, decision tables, state transition, combinatorial) |
| IEC 61508-3 | Software requirements for functional safety, including recommended testing and structural coverage measures that grow with integrity level |
| IEC 61511 | Process-industry safety instrumented systems, including verification and validation expectations |
| ISO 13849-1/-2 and IEC 62061 | Machinery safety, including validation of safety functions |
| ISO 26262 and DO-178C | Automotive and avionics standards in which MC/DC and structural coverage practices are formalized, often used as reference practice |
| GAMP 5 | Risk-based validation of automated systems in regulated industries |
| IEC 62443 series | Industrial cybersecurity, applicable to test infrastructure and test data |
| VDI/VDE 3693 | Guideline on virtual commissioning including test practice with simulation models |

Acceptance of specific coverage evidence depends on the applicable standard, the integrity level, and the assessor. [Inference: align the coverage criteria and the tool qualification approach with the safety assessor before relying on them in a compliance argument.] Standard editions change, so confirm current versions.

### Best Practices

- **Start from requirements and risk**, and let the structure of the code complement, not drive, the test design.
- **Combine techniques.** Use black-box techniques for functional completeness, white-box measures to find gaps, and fault injection for robustness.
- **Review the specification** for testability, ambiguity, and missing behavior before designing tests.
- **Test boundaries and negatives** for every threshold, timer, counter, and mode transition.
- **Use MC/DC for interlocks and safety-relevant decisions**, and branch coverage as a baseline elsewhere.
- **Make tests deterministic** through time injection, defined initial states, and scan-synchronized stimuli.
- **Derive expected results independently** from the requirement, not from the code.
- **Investigate every uncovered item** and document the decision (new test, dead code, justified defensive code, or requirement fix).
- **Keep tests small and focused**, with one behavior per test and descriptive names.
- **Automate** execution and coverage reporting so that the suite runs on every change.
- **Maintain traceability** continuously, not only at project end.
- **Declare the limits of the test environment** (stubs, model fidelity, unsupported functions) in each report.
- **Feed back site defects** as new regression tests.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Chasing coverage percentages | Tests execute code without meaningful assertions | Require assertions per test, use mutation checks and requirement coverage |
| Expected values copied from the code | The same defect is in code and test | Derive oracles from the requirements |
| Only happy-path tests | Fault handling and restarts untested | Include negative, fault-injection, and restart tests per unit |
| Ignoring multi-scan behavior | Timers and state machines appear correct in single-scan checks | Specify scan counts and check outputs after each step |
| Pulses shorter than a scan | Missed inputs and false failures | Use pulses with $t_{pulse} \ge k\,(T_{scan}+T_{comm})$ |
| Exhaustive combination of everything | Unmanageable suites | Use equivalence classes, pairwise testing, and MC/DC |
| Testing only at one level | Defects in timing or configuration escape | Allocate test conditions to unit, SiL, HiL, and site according to what each can verify |
| Floating-point equality at thresholds | Unstable results | Use exactly representable values or tolerance-aware assertions, and define threshold semantics in the requirement |
| Unclear initial state | Order-dependent failures | Define reset steps and run tests in random order periodically |
| Neglecting undefined state-event combinations | Unspecified behavior in the field | Complete the state-event table and test the resolved behavior |
| Unreviewed test cases | Wrong tests give false confidence | Peer-review tests as production artifacts |
| Instrumentation left in production | Altered timing and memory use | Keep coverage probes in test builds only and compare projects before download |
| Treating simulation coverage as validation of safety functions | Non-compliance, hazards | Validate safety functions on the real machine with real devices |

**Conclusion**

Test case design turns requirements, risks, and code structure into a finite, reviewable set of tests, and coverage measures show how much of the test basis those tests have exercised. For PLC software, the work is shaped by scan-cycle execution, time-dependent blocks, interlock logic, state machines, analog processing, and fault behavior. Specification-based techniques such as equivalence partitioning, boundary value analysis, decision tables, and state-transition testing establish functional completeness. Structure-based criteria, in particular branch coverage and MC/DC for critical decisions, reveal gaps and set measurable targets. Experience-based testing and fault injection add robustness. The suite is only trustworthy when oracles come from the requirements, uncovered items are explained, traceability is maintained, and the limits of each test level are stated, with wiring, calibration, and safety function validation remaining for the real machine.

**Related Topics**

- Unit testing frameworks for PLC code
- Software in the Loop testing and virtual controllers
- Hardware in the Loop testing and fault insertion
- Digital twins for commissioning and plant model fidelity
- Mutation testing and test suite quality metrics
- Requirements engineering and traceability for control software
- Cause-and-effect matrices and interlock specification
- Formal verification and model checking of PLC programs
- Risk analysis (FMEA, HAZOP) as input to test design
- Test automation, CI/CD pipelines, and regression test management
- Site acceptance testing and loop check procedures
- Functional safety verification and validation of safety functions