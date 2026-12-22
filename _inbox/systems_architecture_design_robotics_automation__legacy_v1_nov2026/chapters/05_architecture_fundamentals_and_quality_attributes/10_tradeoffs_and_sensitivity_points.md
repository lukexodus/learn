## Tradeoffs and Sensitivity Points


### Overview

No architecture can maximize every quality attribute at once. Decisions that improve one attribute usually cost something in another, and a small number of decisions have an outsized influence on whether a required response measure is met. Architecture evaluation therefore concentrates on two kinds of decision points:

- A **sensitivity point** is an architectural element or decision to which a specific quality attribute response measure is highly sensitive. A small change to it produces a large change in that one attribute.
- A **tradeoff point** is an element or decision that is a sensitivity point for **two or more** attributes, where improving one attribute degrades another.

These terms are used in the Architecture Tradeoff Analysis Method (ATAM) from the Software Engineering Institute (SEI). ATAM also uses **risks** (architectural decisions that may lead to undesirable consequences in light of quality attribute requirements), **non-risks** (decisions judged sound and reasoned), and **risk themes** (recurring patterns across risks that point to systemic weaknesses). Definitions vary slightly between sources, so teams should state the vocabulary they adopt.

In robotics and automation these concepts have particular force. Timing, safety, availability, security, cost, and modifiability are tightly coupled through physical constraints, and a single parameter (a control loop period, a queue depth, a stopping deceleration, a sensor mounting position) can dominate several attributes at once.

**Key Points**

- Sensitivity points are **per attribute**; tradeoff points are sensitivity points that **span conflicting attributes**.
- Tradeoffs are not defects. They are inherent, and the architect's task is to make them **explicit, quantified, and deliberately resolved** according to stakeholder priorities.
- Sensitivity and tradeoff points are found by tracing **prioritized quality attribute scenarios** through the architecture and asking which decisions the response measure depends on.
- Quantification (budgets, models, sensitivity analysis, prototypes) is stronger evidence than qualitative argument.
- Every resolved tradeoff should be recorded, with alternatives considered, in an **architectural decision record (ADR)**, and revisited when assumptions change.
- Numerical values in examples are illustrative and must be derived from the actual project.

### Core Definitions

| Term | Meaning | Example |
| --- | --- | --- |
| **Sensitivity point** | Decision or parameter to which one attribute's response measure is highly sensitive | Control loop period determines control latency and phase margin |
| **Tradeoff point** | Decision that is a sensitivity point for multiple attributes with opposing effects | Message queue depth: deeper improves throughput and burst tolerance, worsens latency |
| **Risk** | Decision that may cause an unmet requirement | No bound on planner execution time feeding a fixed-rate controller |
| **Non-risk** | Decision judged sound given the requirements | Independent safety controller for the protective stop |
| **Risk theme** | Recurring weakness across several risks | Timing assumptions are repeatedly unverified |
| **Tradeoff** | A compromise in which gain in one attribute is accepted at the cost of another | Accepting spurious stops to gain safety margin |
| **Pareto-optimal design** | A design where no attribute can be improved without worsening another | Design on the efficient frontier of cost versus latency |

A useful distinction: a sensitivity point tells you **where to look**; a tradeoff point tells you **where stakeholders must decide**.

### Why Tradeoffs Arise

Attribute conflicts arise because the same structural resource serves multiple goals.

| Root Cause | Explanation | Example |
| --- | --- | --- |
| **Shared resources** | CPU, memory, bandwidth, power, and physical space are finite | Logging consumes CPU and bandwidth needed for control |
| **Indirection** | Layers add flexibility and delay | Hardware abstraction adds latency on the data path |
| **Redundancy** | Extra channels raise fault tolerance and add cost and new failure points | Voter becomes a single point of failure |
| **Checking and diagnostics** | More monitoring detects more faults and triggers more nuisance events | Aggressive self-tests reduce availability |
| **Openness** | Extensibility and remote access enlarge the attack surface | Plug-in interface admits unverified code |
| **Binding time** | Late binding adds flexibility and reduces verifiability | Runtime plug-in loading complicates timing analysis |
| **Physical coupling** | Mechanical and electrical choices constrain software | Lower deceleration increases required protective field size |
| **Time and money** | Effort spent on one attribute is unavailable for another | Certification effort limits release frequency |

### Common Tradeoff Pairs in Robotics and Automation

| Attribute A | Attribute B | Typical Conflict |
| --- | --- | --- |
| Safety | Availability | Fail-safe behavior and conservative limits cause more stops |
| Safety | Performance/throughput | Speed limits, monitoring, and redundancy reduce cycle rate and add latency |
| Performance | Modifiability | Hardware-specific tuning reduces flexibility |
| Latency | Abstraction | Layers, serialization, and indirection add delay |
| Throughput | Latency | Batching and deep queues raise throughput and delay |
| Determinism | Utilization | Reserved margin and isolated resources leave capacity idle |
| Determinism | Flexibility | Static schedules are predictable but hard to change |
| Security | Usability/serviceability | Strong access control slows field maintenance |
| Security | Performance | Encryption and authentication add processing and delay |
| Observability | Performance/determinism | Logging and tracing add overhead and jitter |
| Observability | Privacy/bandwidth | More telemetry exposes more data and consumes links |
| Testability | Security/safety | Test hooks and fault injection are hazards if left in production |
| Extensibility | Safety/security | Open extension points admit unverified behavior |
| Portability | Performance | Portable code may not exploit accelerators |
| Reliability | Cost | Higher-grade components and redundancy raise unit cost |
| Autonomy/learned behavior | Verifiability | Data-dependent behavior is hard to bound and certify |
| Frequent updates | Certification effort | Rapid change conflicts with maintaining safety evidence |
| Energy efficiency | Performance | Frequency scaling and duty cycling save power and add latency |

### Identifying Sensitivity and Tradeoff Points

Sensitivity and tradeoff points are found by analysis of scenarios against the architecture, not by inspecting components in isolation.

```mermaid
flowchart TD
    A[Prioritized quality attribute scenarios] --> B[Trace each scenario through architecture]
    B --> C[List decisions the response measure depends on]
    C --> D{Decision affects only one attribute?}
    D -- Yes --> E[Sensitivity point]
    D -- No, multiple attributes affected --> F{Effects in opposite directions?}
    F -- Yes --> G[Tradeoff point]
    F -- No --> E
    E --> H[Quantify sensitivity and record]
    G --> H
    H --> I[Assess risk and decide with stakeholders]
    I --> J[Record in ADR and verify]
```

Practical techniques:

| Technique | How It Finds Points |
| --- | --- |
| **Scenario tracing** | Walk the stimulus through components and note the decisions that set the response measure |
| **Utility tree analysis** | High-importance, high-difficulty leaves point to decisions that need scrutiny |
| **Budget decomposition** | Latency, power, or mass budgets show which term dominates |
| **Sensitivity (what-if) analysis** | Vary a parameter and observe the change in each attribute measure |
| **Fault and threat analysis** | Reveal decisions that dominate dependability or security outcomes |
| **Prototype or spike** | Measure the actual sensitivity on target hardware |
| **Architecture review with stakeholders** | Surfaces disagreement about priorities that marks a tradeoff |
| **Co-change and dependency analysis** | Reveals structural decisions to which modifiability is highly sensitive |

### Quantifying Sensitivity

Qualitative statements such as "latency is sensitive to queue depth" are more useful when quantified.

For a response measure $y$ that depends on a design parameter $x$, the local absolute sensitivity is the derivative

$$S_{abs} = \frac{\partial y}{\partial x}$$

and the dimensionless normalized (relative) sensitivity is

$$S_{rel} = \frac{\partial y / y}{\partial x / x} = \frac{x}{y}\frac{\partial y}{\partial x}$$

$S_{rel}$ approximates the percentage change in $y$ per percentage change in $x$, which allows comparison across parameters with different units. A parameter with $|S_{rel}| \gg 1$ is a strong sensitivity point for that attribute. These are local, linearized measures, so they can mislead near thresholds, saturation, or discontinuities (for example, when a queue overflows or a deadline is missed), and nonlinear or empirical sweeps are then more reliable.

When behavior is not analytic, a finite-difference estimate from measurements works:

$$S_{rel} \approx \frac{(y_2 - y_1)/\bar{y}}{(x_2 - x_1)/\bar{x}}$$

where $\bar{y}$ and $\bar{x}$ are mean values across the two measurements.

**Example: stopping distance sensitivity**

For a mobile platform, stopping distance is approximately

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

with speed $v$, total reaction time $t_{react}$, and guaranteed deceleration $a$. The normalized sensitivities are:

$$S_{rel}(v) = \frac{v}{d}\left(t_{react} + \frac{v}{a}\right), \qquad S_{rel}(a) = -\frac{v^2}{2 a d}, \qquad S_{rel}(t_{react}) = \frac{v\, t_{react}}{d}$$

Using illustrative values $v = 1.5\ \text{m/s}$, $t_{react} = 0.15\ \text{s}$, $a = 1.0\ \text{m/s}^2$:

$$d_{stop} = 1.5 \times 0.15 + \frac{1.5^2}{2 \times 1.0} = 0.225 + 1.125 = 1.35\ \text{m}$$



$$S_{rel}(v) = \frac{1.5}{1.35}(0.15 + 1.5) \approx 1.83$$



$$S_{rel}(a) = -\frac{1.125}{1.35} \approx -0.83$$



$$S_{rel}(t_{react}) = \frac{0.225}{1.35} \approx 0.17$$

Interpretation: at these values, stopping distance is most sensitive to speed (roughly 1.8% increase per 1% speed increase), moderately sensitive to deceleration, and only weakly sensitive to reaction time. Speed and deceleration are therefore the strong sensitivity points for the stopping-distance requirement, and speed limits tied to protective field size are an effective architectural lever. The conclusion changes at other operating points, so the analysis must be repeated across the operating envelope.

**Example: control loop period**

For a sampled control loop with period $T$, the effective delay $\tau$ from sampling and computation reduces phase margin. A common approximation of the phase lag from a delay $\tau$ at crossover frequency $\omega_c$ is

$$\Delta\phi \approx \omega_c \, \tau \quad (\text{radians})$$

with the effective delay often approximated as $\tau \approx 1.5\,T$ to include sample-and-hold and computation delay. This is an approximation whose applicability depends on controller structure and discretization method. It shows that the loop period is a sensitivity point for stability margin, while shortening it raises CPU utilization, making it a tradeoff point with resource use and determinism.

### Tradeoff Analysis Methods

| Method | Description | Strength | Limit |
| --- | --- | --- | --- |
| **ATAM** | Scenario-based review by stakeholders identifying sensitivity points, tradeoff points, risks, and non-risks | Structured and stakeholder-inclusive | Qualitative unless supplemented by analysis |
| **Utility tree prioritization** | Ranks scenarios by importance and difficulty | Focuses effort | Ordinal ratings are subjective |
| **Weighted scoring / decision matrix** | Scores options against weighted criteria | Simple, transparent | Weights and scores are subjective; hides threshold effects |
| **Multi-criteria decision analysis (AHP, etc.)** | Structured pairwise weighting | More systematic | Requires consistent judgments; false precision risk |
| **Pareto front analysis** | Identifies non-dominated designs across attributes | Removes clearly inferior options | Requires quantified attributes |
| **Cost Benefit Analysis Method (CBAM)** | Adds economic value and cost to architectural strategies | Connects to business value | Estimates are uncertain |
| **Simulation and prototyping** | Measures actual behavior | Empirical evidence | Fidelity and cost limits |
| **Formal or probabilistic models** | Reliability, queueing, schedulability analysis | Rigorous where assumptions hold | Assumptions often idealized |
| **Fault tree and threat analysis** | Quantifies dependability and security effects | Traces causes | Requires credible data |

#### Weighted Decision Matrix

A weighted score for candidate design $d$ across attributes $k$ is

$$\text{Score}(d) = \sum_{k} w_k \cdot s_k(d), \qquad \sum_k w_k = 1$$

where $w_k$ is the stakeholder weight and $s_k(d)$ the normalized score of design $d$ on attribute $k$. [Inference] This is a discussion aid rather than a rigorous measure, because ordinal scores do not support true arithmetic and a weighted sum can mask a failure on a hard-constraint attribute. Safety and regulatory requirements are typically treated as **constraints** (pass or fail) rather than weighted criteria, so a design that fails a hard constraint is excluded before scoring.

**Example (illustrative)**

| Criterion | Weight | Option A: Single-channel with diagnostics | Option B: 1oo2 dual channel | Option C: 2oo3 voting |
| --- | --- | --- | --- | --- |
| Safety (must meet constraint) | Gate | Fails required integrity | Passes | Passes |
| Availability | 0.30 | n/a (excluded) | 3 | 5 |
| Unit cost | 0.25 | n/a (excluded) | 4 | 2 |
| Complexity and verification effort | 0.25 | n/a (excluded) | 3 | 2 |
| Modifiability | 0.20 | n/a (excluded) | 3 | 3 |
| Weighted score |  | excluded | 3.25 | 3.10 |

Option A is removed by the safety gate before scoring. The remaining scores are close and depend on the weights, which is the signal that this is a genuine tradeoff point requiring a stakeholder decision and sensitivity checking of the weights themselves.

#### Pareto Analysis

When attributes can be quantified, designs can be compared on the efficient frontier. Design $d_1$ dominates $d_2$ if it is at least as good on every attribute and strictly better on at least one. The non-dominated set is the Pareto front, and choosing among its members is exactly the tradeoff decision.

```mermaid
flowchart LR
    subgraph Design Space Cost vs Latency
        D1["D1: low cost, high latency (non-dominated)"]
        D2["D2: medium cost, medium latency (non-dominated)"]
        D3["D3: high cost, low latency (non-dominated)"]
        D4["D4: high cost, high latency (dominated by D2)"]
    end
    D1 --- D2
    D2 --- D3
    D4 -. dominated .-> D2
```

Weight sensitivity is also worth testing: if a small change in $w_k$ flips the preferred option, the decision is fragile and deserves more evidence.

### Worked Tradeoff Examples

#### 1. Queue Depth: Throughput versus Latency

A message queue of depth $N$ between a perception producer and a planner consumer absorbs bursts. By Little's Law, for a stable system,

$$L = \lambda W$$

where $L$ is the average number of items in the system, $\lambda$ the arrival rate, and $W$ the average time in system. For a full queue of depth $N$ served at rate $\mu$, the worst-case queuing delay is approximately

$$W_{max} \approx \frac{N}{\mu}$$

Illustrative values: $\mu = 30\ \text{items/s}$.

| Queue Depth $N$ | Approximate Max Queuing Delay | Burst Tolerance | Data Freshness |
| --- | --- | --- | --- |
| 1 | about 33 ms | Very low, drops frequent | Highest |
| 5 | about 167 ms | Moderate | Reduced |
| 20 | about 667 ms | High | Poor (stale data possible) |

Queue depth is a **tradeoff point** between throughput and burst tolerance versus latency and data age. For a planner acting on images, stale data can be more harmful than dropped data, so a shallow queue with a "keep latest" policy is often preferred. For a logging or telemetry stream the opposite holds. Little's Law relates averages in steady state, so it does not bound worst-case behavior, and the delay estimate assumes a constant service rate.

#### 2. Fail-Safe Stop Sensitivity: Safety versus Availability

**Decision:** how aggressively the safety monitor triggers a protective stop.

| Setting | Safety Effect | Availability and Throughput Effect |
| --- | --- | --- |
| Large warning and protective fields | Higher margin | More nuisance stops; lower throughput |
| Small fields | Lower margin | Fewer stops; may fail the stopping-distance requirement |
| 1oo2 stop logic | Safer against dangerous failure | More spurious trips |
| 2oo2 stop logic | Fewer spurious trips | Less safe against dangerous failure |

The field size is a sensitivity point for the stopping-distance requirement (a hard safety constraint) and simultaneously a tradeoff point with throughput. The resolution is typically to fix a minimum size derived from the stopping calculation and applicable standards, then recover throughput through other levers: reduced speed in zones, better sensing to lower $t_{react}$, improved braking to raise $a$, or dynamic speed and separation monitoring.

#### 3. Hardware Abstraction Layer: Modifiability versus Latency

A hardware abstraction layer isolates vendor drivers and improves modifiability and portability. On the sensor-to-perception path it adds a data copy and a function boundary.

| Path | HAL Effect |
| --- | --- |
| Perception and higher layers | Latency cost is small relative to inference time; modifiability benefit is high |
| Servo control loop at 1 kHz | Added indirection and copies can consume a meaningful fraction of a 1 ms period |

Resolution: apply the abstraction to perception and higher layers, and keep the servo path thin or implemented directly on the real-time controller, with a narrow interface to the rest of the system. The decision is a tradeoff point with a location-dependent answer, so it should be evaluated per path rather than globally. Measured overhead should confirm the assumption on target hardware.

#### 4. Observability versus Determinism and Bandwidth

Recording all sensor streams improves diagnosability and consumes CPU, memory bandwidth, storage, and uplink capacity.

A first-order storage estimate is

$$S = r \cdot t \cdot n$$

where $r$ is the data rate, $t$ the retention duration, and $n$ the number of robots. With illustrative values $r = 40\ \text{MB/s}$ (multiple camera and lidar streams), $t = 8\ \text{h}$, $n = 1$:

$$S = 40 \times 8 \times 3600 = 1{,}152{,}000\ \text{MB} \approx 1.15\ \text{TB per robot per shift}$$

This shows why continuous full recording is usually infeasible at fleet scale and why event-triggered ring-buffer recording, sampling, compression, and tiered retention are standard resolutions. The recording rate and trigger policy are sensitivity points for storage and bandwidth, and the logging thread priority is a sensitivity point for control-loop jitter. The resolution places recording on lower-priority threads with bounded queues and measures the overhead against a defined budget.

#### 5. Security versus Serviceability

Strong authentication, network segmentation, and disabled debug interfaces reduce attack surface and slow field diagnosis and repair.

| Option | Security Effect | Maintainability Effect |
| --- | --- | --- |
| Always-on remote shell for support | Larger attack surface | Fast diagnosis |
| Time-limited, authenticated, audited remote sessions | Reduced exposure | Small delay; needs process |
| No remote access | Smallest exposure | Site visits required; longer repair time |

Repair time decomposes as

$$MTTR = T_{detect} + T_{diagnose} + T_{access} + T_{repair} + T_{verify}$$

and remote access policy is a sensitivity point for $T_{access}$ and $T_{diagnose}$. Resolution often combines time-limited authenticated access, role-based permissions, structured event data that reduces the need for interactive access, and a guarantee that diagnostic channels cannot alter safety limits.

#### 6. Learned Components: Autonomy versus Verifiability

A learned perception model can improve capability and adaptability while making behavior data-dependent and hard to specify exhaustively.

| Decision | Benefit | Cost |
| --- | --- | --- |
| Learned model directly drives actuation | Capability, flexibility | Difficult to bound and certify |
| Learned model behind a simple verified safety layer | Consequences bounded independent of the model | Conservative behavior, more design effort |
| Diverse redundant estimator for cross-check | Detects some perception failures | Cost, complexity, disagreement handling |

The placement of the safety layer relative to the learned component is a tradeoff point between capability and assurance. [Inference] The reliability of uncertainty estimates under distribution shift is itself limited, so confidence outputs are better treated as prompts for degradation and investigation than as guarantees.

### Interpreting Sensitivity Points, Risks, and Non-Risks

ATAM analysis produces categorized findings.

| Finding | Description | Example |
| --- | --- | --- |
| **Sensitivity point** | Decision to which one measure is highly sensitive | The stop chain timing budget is highly sensitive to safety controller scan time |
| **Tradeoff point** | Decision affecting multiple attributes in opposition | Field size: safety versus throughput |
| **Risk** | Problematic decision given a requirement | No worst-case bound on inference latency in the stop path |
| **Non-risk** | Decision judged sound | Stop path independent of the planner |
| **Risk theme** | Pattern across risks | Timing assumptions repeatedly unverified on target hardware |

A sensitivity or tradeoff point becomes a **risk** when the current decision, together with uncertainty about assumptions, may violate a requirement. It is a **non-risk** when analysis or evidence shows adequate margin. The distinction depends on evidence, so the same decision can be reclassified as evidence improves.

```mermaid
flowchart TD
    SP[Sensitivity or tradeoff point identified] --> Q{Evidence of adequate margin?}
    Q -- Yes --> NR[Non-risk: record rationale]
    Q -- No or uncertain --> R[Risk: record consequence]
    R --> M{Mitigation available?}
    M -- Yes --> MP[Plan mitigation: prototype, analysis, redesign]
    M -- No --> AC[Accept with stakeholder sign-off and monitoring]
    MP --> V[Verify and reclassify]
    AC --> V
    V --> Q
```

### Resolving and Managing Tradeoffs

Common resolution strategies:

| Strategy | Description | Example |
| --- | --- | --- |
| **Prioritize by scenario ranking** | Favor the higher-priority attribute | Safety constraint outranks throughput |
| **Separate concerns spatially** | Apply different decisions in different parts of the system | Thin abstraction in control loop, thick abstraction in application |
| **Separate by mode** | Different behavior per operating mode | Strict limits near people, relaxed in a caged cell |
| **Separate by time** | Bind decisions at different times | Static core, configurable upper tier |
| **Introduce a new mechanism that relaxes the conflict** | Change the design so both attributes improve | Faster brakes lower stopping distance, allowing smaller fields |
| **Buy margin with resources** | Add compute or hardware to relieve a conflict | Accelerator lowers inference latency without reducing model quality |
| **Adjust the requirement** | Negotiate a requirement with stakeholders | Accept a longer response time with justification |
| **Accept and monitor** | Keep the tradeoff and track it in operation | Nuisance stop rate monitored against a target |
| **Defer with a reversible decision** | Choose an option that is cheap to change | Configurable threshold instead of fixed constant |

Reversibility is an important criterion. A decision that is hard to reverse (bus topology, real-time OS choice, safety architecture) deserves more analysis than one that is easily changed later (a tunable parameter).

### Documenting Tradeoffs: Architectural Decision Records

An ADR captures the decision, its context, the alternatives, and the consequences. It should name the sensitivity and tradeoff points it addresses.

**Example**

```markdown
# ADR-011: Bounded "Keep-Latest" Queue Between Perception and Planner

## Status
Accepted

## Context
Scenario QAS-04: pick pose must be based on data no older than 60 ms at
the time of grasp planning. Perception publishes at 30 Hz; planner
consumption time varies. Queue depth is a sensitivity point for data age
and a tradeoff point against burst tolerance.

## Decision
Use a depth-1 queue with keep-latest semantics and a timestamp check;
messages older than 60 ms are discarded and counted.

## Alternatives Considered
1. Depth-20 queue (rejected: worst-case age about 667 ms at 30 items/s)
2. Unbounded queue (rejected: unbounded age, memory growth)
3. Depth-5 queue (rejected: worst-case age about 167 ms exceeds budget)

## Consequences
+ Bounded data age; meets QAS-04 by analysis
- Dropped frames under planner overload; drop counter is a monitored metric
- Sensitivity: planner compute time above about 33 ms increases drops

## Verification
- Measure end-to-end data age on target hardware under peak load
- Fault injection: stall planner and confirm bounded age and drop counts

## Revisit Triggers
- Camera rate change, planner redesign, new latency requirement
```

A tradeoff register keeps the set of decisions visible.

| ID | Tradeoff Point | Attributes in Conflict | Resolution | Evidence | Owner | Revisit Trigger |
| --- | --- | --- | --- | --- | --- | --- |
| T-01 | Protective field size | Safety vs. throughput | Minimum from stopping calculation; speed zoning for throughput | Timing and stopping tests | Safety lead | Braking change, speed change |
| T-02 | Queue depth, perception to planner | Latency vs. burst tolerance | Depth-1 keep-latest | Data-age measurement | Perception lead | Rate or budget change |
| T-03 | HAL placement | Modifiability vs. latency | Abstraction above control loop only | Loop overhead measurement | Architect | New hardware |
| T-04 | Recording policy | Observability vs. bandwidth and jitter | Triggered ring buffer, low-priority thread | Overhead and storage tests | Platform lead | Fleet growth |
| T-05 | Remote access policy | Security vs. MTTR | Time-limited authenticated sessions | Penetration and drill results | Security lead | Incident, standard change |

### Verification of Sensitivity and Tradeoff Assumptions

Sensitivity analyses rest on models that must be checked against reality.

| Assumption | Verification |
| --- | --- |
| The sensitive parameter dominates as modeled | Parameter sweep on target hardware or high-fidelity simulation |
| Margin holds across the operating envelope | Corner-case testing (maximum load, temperature, payload, wear) |
| The tradeoff resolution does not violate a constraint | Requirement-level tests and fault injection |
| Overheads of tactics are within budget | Measurement with and without the tactic enabled |
| Assumptions remain valid after change | Regression tests and architecture fitness checks in continuous integration |
| Operating conditions match design assumptions | Field monitoring and incident review |

For requirements expressed as a proportion of successful trials, note that with zero failures in $n$ independent trials, an approximate upper bound on the per-trial failure probability at confidence $1-\alpha$ is

$$p_{upper} \approx \frac{-\ln \alpha}{n}$$

so establishing very low failure probabilities purely by test requires very large trial counts, and analysis and architectural mitigation must complement testing. Results depend on the fidelity of the test environment and should be repeated after changes to software, hardware, or configuration.

### Worked Example: Tradeoff Analysis for an Autonomous Mobile Robot

**Example**

**Context (illustrative):** An AMR fleet operates in a shared warehouse. Stakeholders want high throughput, strict safety around people, low unit cost, and remote diagnosability.

**Prioritized scenarios**

| ID | Scenario Summary | Attribute | Importance | Difficulty |
| --- | --- | --- | --- | --- |
| S-1 | Person in path: stop before contact at up to 1.5 m/s | Safety | H | H |
| S-2 | Mission completion rate at or above target per shift | Availability/throughput | H | M |
| S-3 | Unit hardware cost under target | Cost | M | M |
| S-4 | Remote root cause within 1 hour | Observability | M | H |
| S-5 | Localization stays within tolerance during sensor loss | Availability | H | M |

**Identified sensitivity points**

| Sensitivity Point | Attribute Measure Affected | Normalized Sensitivity (illustrative) |
| --- | --- | --- |
| Vehicle speed | Stopping distance (S-1) | High: about 1.8 at operating point |
| Guaranteed deceleration | Stopping distance (S-1) | Moderate: about $-0.8$ |
| Safety scanner range and field geometry | Achievable maximum speed (S-1, S-2) | High |
| Localization fusion filter design | Position error during dropout (S-5) | High |
| Recording trigger policy | Storage and uplink use (S-4) | High |

**Identified tradeoff points**

| Tradeoff Point | Conflict | Resolution |
| --- | --- | --- |
| Maximum speed | S-1 safety versus S-2 throughput | Speed tied to field size and zone type; lower speed near people, higher in clear aisles |
| Safety scanner grade | S-1 versus S-3 cost | Certified scanner for the protective function; lower-cost sensors for navigation only |
| Redundant localization | S-5 availability versus S-3 cost | Diverse but inexpensive second estimator (wheel odometry plus vision) instead of a second lidar |
| Recording depth | S-4 observability versus bandwidth and control jitter | Event-triggered ring buffer, low-priority thread, tiered upload |

**Risks recorded**

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Braking performance degrades with brake wear or wet floor, reducing $a$ | Stopping distance exceeds protective field | Brake wear monitoring, derated speed under detected low traction, periodic proof tests |
| Inference latency variation on shared GPU | Perception delay under peak load | Reserved GPU share, latency budget monitoring, degraded speed on budget overrun |
| Diverse localization estimators disagree frequently | Nuisance degradations lower throughput | Threshold tuning with field data; disagreement rate monitored |

**Non-risks recorded**

- Independent safety controller and direct safe-torque-off path for the protective stop (supported by fault-injection evidence).
- Hardware abstraction layer above the control loop for sensor replacement (supported by a driver-swap prototype).

**Risk theme:** several risks depend on unverified assumptions about the operating envelope (floor conditions, wear, load). The team commits to envelope characterization tests and field monitoring of these parameters.

**Decision outcome:** the design accepts a modest throughput reduction near people in exchange for a defensible safety margin, keeps cost within target by concentrating certified-grade components on the protective function, and uses triggered recording to meet observability within the bandwidth budget. The decisions are recorded in ADRs with revisit triggers.

All values in this example are illustrative and must be derived from the hazard analysis, applicable standards, and operating conditions of the actual product.

### Evolution of Tradeoffs Over Time

Tradeoff resolutions are valid under assumptions that change.

| Change | Effect on Tradeoffs |
| --- | --- |
| New hardware (faster compute, better sensors) | Can relax latency versus modifiability conflicts |
| Fleet growth | Shifts observability versus bandwidth and cost |
| New regulation or standard edition | Can convert a soft tradeoff into a hard constraint |
| Incident or near miss | Raises the priority of the involved attribute |
| Product line expansion | Increases the value of modifiability and configurability |
| Component obsolescence | Raises portability and maintainability priority |
| Security threat landscape change | Shifts security versus serviceability decisions |

Revisit triggers in ADRs, periodic architecture reviews, and fitness checks in continuous integration keep decisions aligned with current conditions.

### Common Pitfalls

- Treating tradeoffs as defects to eliminate rather than decisions to make deliberately.
- Naming sensitivity or tradeoff points without evidence, leaving them as opinion.
- Treating safety and regulatory constraints as weighted preferences instead of pass or fail gates.
- Using weighted scoring with unjustified weights and treating the total as objective truth.
- Evaluating a parameter globally when its sensitivity differs by location, mode, or operating point.
- Relying on local sensitivity linearization near thresholds, saturation, or discontinuities.
- Ignoring the tradeoff side effects of tactics (redundancy adds complexity and new failure points).
- Recording decisions without alternatives, rationale, and revisit triggers.
- Discovering conflicts late because attributes were optimized in isolation by separate teams.
- Missing hidden tradeoff points that arise from shared resources such as CPU, bandwidth, power, or a common clock.
- Assuming a mitigation resolves a risk without verifying it on target hardware.
- Accepting risks silently instead of obtaining explicit stakeholder sign-off and monitoring.
- Failing to revisit tradeoffs when hardware, regulation, fleet size, or threats change.
- Confusing an observed test maximum with a proven worst case for a timing or safety requirement.
- Treating attribute conflicts as purely technical when they reflect unresolved stakeholder priorities.

### Conclusion

Sensitivity points and tradeoff points focus architectural scrutiny where it matters most. A sensitivity point is a decision to which a particular quality attribute response measure is highly sensitive; a tradeoff point is a decision that is sensitive for several attributes with opposing effects. They are found by tracing prioritized quality attribute scenarios through the architecture, decomposing budgets, running sensitivity analyses, prototyping, and reviewing with stakeholders. Quantification through derivatives, parameter sweeps, queueing and timing models, Pareto analysis, and constrained decision matrices turns qualitative concern into evidence, while recognizing the limits of local linearization and subjective weights. In robotics and automation, where timing, safety, availability, security, cost, and evolvability are tightly coupled by physical and resource constraints, resolving tradeoffs is a central architectural activity. Sound practice treats safety and regulatory requirements as constraints, resolves conflicts by separating concerns across space, mode, and time where possible, records decisions with alternatives and revisit triggers in ADRs, classifies residual concerns as risks or non-risks based on evidence, and re-examines the decisions as assumptions and conditions change.

**Related Topics**

- Architecture Tradeoff Analysis Method (ATAM) and risk themes
- Utility trees and scenario prioritization
- Cost Benefit Analysis Method (CBAM)
- Multi-criteria decision analysis and Pareto optimization
- Sensitivity analysis and parameter sweeps for system models
- Architectural tactics and their side effects
- Architectural decision records and tradeoff registers
- Queueing theory and schedulability analysis for timing tradeoffs
- Safety versus availability architecture patterns (1oo2, 2oo2, 2oo3)
- Architecture fitness functions and continuous verification of decisions