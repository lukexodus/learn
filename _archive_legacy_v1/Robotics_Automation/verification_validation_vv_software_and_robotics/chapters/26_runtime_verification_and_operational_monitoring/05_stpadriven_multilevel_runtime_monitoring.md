## STPA-Driven Multilevel Runtime Monitoring


### Overview

**STPA-driven multilevel runtime monitoring** is an approach in which the monitors deployed in an operating system are derived *systematically from a System-Theoretic Process Analysis (STPA) hazard analysis*, and are organized across the **levels of the system's hierarchical control structure** (for example, hardware/actuator level, software/controller level, mission/operational level, and organizational/human level). Instead of writing monitors ad hoc or only from functional requirements, the analyst uses the safety analysis itself as the source of *what* to monitor, *where* to place each monitor, and *what reaction* each verdict triggers.

Two refreshers on foundational concepts used throughout this item:

- **STPA (System-Theoretic Process Analysis):** a hazard-analysis method based on the STAMP accident model (Leveson). It treats safety as a *control problem*: accidents arise from inadequate control (unsafe control actions, flawed process models, missing or wrong feedback, inadequate enforcement of constraints), not only from component failures. STPA proceeds by modeling a hierarchical *control structure*, identifying *unsafe control actions* (UCAs), and deriving *loss scenarios* and *safety constraints*.
- **Runtime Verification (RV):** a lightweight formal technique in which a monitor synthesized from a formal property judges an observed execution trace, emitting verdicts such as conclusively satisfied ($\top$), conclusively violated ($\bot$), or inconclusive ($?$).

The rationale for combining them:

| Concern | STPA contributes | Runtime monitoring contributes |
| --- | --- | --- |
| **What to check** | Hazards, UCAs, safety constraints, loss scenarios derived systematically | Executable checkers for those constraints |
| **Where to check** | The control structure identifies controllers, actuators, sensors, and feedback paths | Monitor placement and observation points |
| **Completeness argument** | Traceable path from losses to monitors | Evidence that the constraints are enforced in operation |
| **Non-failure causes** | Captures design flaws, requirement gaps, interaction hazards, and process-model errors | Detects violations that component-failure analyses (FMEA/FTA) tend to miss |
| **Reaction** | Safety constraints imply intended mitigations | Runtime verdicts trigger degrade, restrict, or stop |

**Key Points**

- The central traceability chain is: **Loss → Hazard → System-level constraint → Control structure → Unsafe control action → Controller constraint → Loss scenario → Monitor specification → Reaction.** Every monitor should trace back to a specific STPA artifact.
- Monitors are **multilevel**: each level of the control structure has its own monitor types, observation points, timing scales, and reactions, and the levels cooperate (lower levels react fast, higher levels react broadly).
- STPA's focus on **process-model flaws and feedback inadequacy** naturally yields monitors that check *whether the controller's beliefs match reality*, a class of checks that pure component-failure monitoring overlooks.
- The approach produces a **documented rationale** for monitor coverage, which supports safety cases and regulatory arguments; the gaps (STPA scenarios with no monitor) are visible rather than implicit.
- Monitors are only as good as the STPA analysis and the observability of the relevant variables. A hazard analysis with omissions yields monitors with matching blind spots.

---

### STPA Foundations Relevant to Monitoring

#### The STPA Steps

```mermaid
flowchart TD
    S1[Step 1: Define purpose of analysis: losses, hazards, system-level constraints] --> S2[Step 2: Model the hierarchical control structure]
    S2 --> S3[Step 3: Identify unsafe control actions UCAs]
    S3 --> S4[Step 4: Identify loss scenarios: causal factors]
    S4 --> M[Derive monitors, reactions, and requirements]
    S1 -.-> M
    S2 -.-> M
    S3 -.-> M
```

**Step 1: Purpose of analysis.**

- **Losses (L):** things of value that must not be lost (life, mission, property, environment, reputation).
- **Hazards (H):** system states or conditions that, together with worst-case environmental conditions, lead to a loss.
- **System-level constraints (SC):** conditions that must hold to prevent each hazard.

**Step 2: Control structure.** A diagram of controllers, controlled processes, control actions, and feedback. Each controller has a **process model** (its beliefs about the controlled process), a **control algorithm**, and interfaces for **control actions** (downward) and **feedback** (upward).

**Step 3: Unsafe control actions.** For each control action, examine four generic ways it can be unsafe:

1. Not providing the control action leads to a hazard.
2. Providing the control action leads to a hazard.
3. Providing a potentially safe control action too early, too late, or in the wrong order.
4. The control action is stopped too soon or applied too long (for continuous actions).

Each UCA is stated as: *[source controller] [type] [control action] [context] [linked hazard]*, and converted into a **controller constraint** (the negation of the UCA).

**Step 4: Loss scenarios.** Explain *why* each UCA might occur, and why the control action might be improperly executed, by considering:

- **Inadequate controller behavior/algorithm** (flawed logic, unhandled cases).
- **Inaccurate or outdated process model** (the controller's beliefs diverge from reality).
- **Inadequate feedback and information** (missing, delayed, incorrect, or misinterpreted sensor data).
- **Inadequate control-action execution** (actuator failure, delay, wrong effect).
- **Unsafe interactions between controllers** (conflicts, coordination gaps).
- **Inadequate or missing controls from higher levels or organizational factors.**

Because loss scenarios identify concrete causal mechanisms, they are the most direct source of monitor specifications.

#### Why STPA Fits Runtime Monitoring

- **Process-model flaws are monitorable.** If a hazard scenario is "the controller believes the door is closed while it is open," a monitor can compare the controller's internal belief against independent evidence.
- **Feedback adequacy is monitorable.** Monitors on sensor freshness, plausibility, and consistency directly address "inadequate feedback" scenarios.
- **UCA context conditions are formalizable.** The context in a UCA ("when an obstacle is within 2 m") maps to a predicate in a temporal-logic property.
- **Timing categories map to real-time operators.** "Too early/too late" UCAs map to bounded-response and precedence properties.
- **The control structure supplies the architecture.** Levels and interfaces in the diagram become monitor placement points.

---

### The Multilevel Structure

STPA control structures are hierarchical. Monitoring can be organized to mirror the levels, with each level observing the behavior of the level below and enforcing constraints appropriate to its abstraction.

```mermaid
flowchart TD
    L4[Level 4: Organizational and operational: procedures, maintenance, regulation, fleet oversight]
    L3[Level 3: Mission and supervisory: mission planner, operator, remote supervisor]
    L2[Level 2: Software controllers: planner, perception, motion control, mode manager]
    L1[Level 1: Actuation and plant: motors, brakes, sensors, physical process]
    L4 -->|policies, constraints, updates| L3
    L3 -->|goals, mode commands| L2
    L2 -->|control actions| L1
    L1 -->|sensor feedback| L2
    L2 -->|status, diagnostics| L3
    L3 -->|reports, incidents| L4
```

| Level | Typical controllers / elements | Time scale | Monitor focus | Typical reaction |
| --- | --- | --- | --- | --- |
| **L1: Plant / actuation / sensing** | Actuators, sensors, power, low-level drives | Microseconds to milliseconds | Actuator response, sensor plausibility, hardware health, hard limits | Immediate inhibit, torque cut, hardware safe state |
| **L2: Software control** | Perception, planning, motion control, mode management | Milliseconds to seconds | UCA constraints, process-model consistency, timing, inter-controller coordination, learned-component checks | Switch controller, override command, degrade mode |
| **L3: Mission / supervisory / operator** | Mission logic, remote operator, task allocation | Seconds to minutes | Mission-level constraints, ODD membership, operator-interaction timing, cumulative risk | Restrict mission, request handover, return to base |
| **L4: Organizational / lifecycle** | Maintenance, updates, regulation, fleet monitoring | Hours to months | Assumption drift, near-miss trends, maintenance compliance, configuration integrity | Fleet-wide restriction, retraining, re-verification triggers |

**Design principles for multilevel monitoring:**

1. **Fast reactions at low levels, broad reactions at high levels.** A hardware-level monitor must act within milliseconds without waiting for supervisory logic; a fleet-level monitor may recommend a software rollback.
2. **Each level monitors the level below** (supervisory monitoring), and **each controller's constraints are also checked by an independent monitor** where criticality demands it.
3. **Escalation paths.** A violation that a lower level cannot resolve is escalated upward with context.
4. **Consistency across levels.** Constraints at different levels must not contradict each other; a higher-level "continue mission" policy must not override a lower-level safety inhibit.
5. **Independence increases with criticality.** Monitors for the most severe hazards are placed on separate, simpler, independently developed platforms.

---

### From STPA Artifacts to Monitors: The Derivation Process

```mermaid
flowchart LR
    A[STPA: losses, hazards, constraints] --> B[UCAs and controller constraints]
    B --> C[Loss scenarios and causal factors]
    C --> D[Monitor candidates by causal-factor type]
    D --> E[Formalize: temporal logic, predicates, statistics]
    E --> F[Assign level, placement, and independence]
    F --> G[Define verdicts, margins, reactions]
    G --> H[Validate: fault injection, replay, coverage]
    H --> I[Traceability matrix and safety case]
```

#### Mapping STPA Elements to Monitor Types

| STPA element | Monitor type derived | Level(s) |
| --- | --- | --- |
| **System-level constraint** (e.g., "vehicle must maintain separation from obstacles") | Specification monitor on the top-level safety property (an STL/LTL property) | L2, L3 |
| **UCA: control action provided when unsafe** | Guard/filter monitor on the command with context predicate; can *inhibit* the command | L2 (and L1 for hard limits) |
| **UCA: control action not provided when needed** | Bounded-response monitor ("required action must occur within $T$") | L2 |
| **UCA: too early / too late / wrong order** | Timing and ordering monitor (MTL bounded response, precedence, past-time properties) | L2 |
| **UCA: stopped too soon / applied too long** | Duration monitor (minimum/maximum duration properties) | L1, L2 |
| **Scenario: inaccurate process model** | Process-model consistency monitor: compare belief with independent evidence or a model prediction (residuals, cross-checks) | L2 |
| **Scenario: inadequate/missing feedback** | Feedback monitor: staleness, range, rate, redundancy agreement, estimator consistency | L1, L2 |
| **Scenario: inadequate actuation** | Command-versus-response monitor (tracking error, saturation, latency) | L1 |
| **Scenario: controller conflict / coordination** | Interaction monitor: detect contradictory concurrent commands or mode conflicts | L2, L3 |
| **Scenario: flawed algorithm on unforeseen input** | Assumption/ODD monitor; OOD and uncertainty monitors for learned components | L2, L3 |
| **Scenario: missing higher-level control (operator, procedure)** | Operator-interaction and procedure-compliance monitors | L3, L4 |
| **Scenario: degraded maintenance, configuration drift** | Configuration-integrity, version, and maintenance-status monitors | L4 |

#### Worked Derivation Example

**System:** a mobile manipulator working near humans.

**Step 1 (Purpose).**

- Loss L1: injury to a person.
- Hazard H1: the manipulator moves at unsafe speed within the human protective zone. [L1]
- System constraint SC1: the manipulator's tool speed must not exceed 0.25 m/s while a human is within 1.5 m.

**Step 2 (Control structure).** Elements: Mission Planner → Motion Controller → Joint Drives → Arm; Human Detector (sensor/perception) → feedback to Motion Controller and Safety Supervisor.

**Step 3 (UCAs).**

| ID | UCA | Type | Hazard |
| --- | --- | --- | --- |
| UCA-1 | Motion Controller provides a velocity command above 0.25 m/s when a human is within 1.5 m | Providing causes hazard | H1 |
| UCA-2 | Motion Controller does not reduce speed within 0.3 s after a human enters the 1.5 m zone | Not providing / too late | H1 |
| UCA-3 | Motion Controller applies the reduced-speed limit for less than the time the human remains in the zone | Stopped too soon | H1 |

Controller constraints: negations of the UCAs (for example, C-1: the Motion Controller must not command speeds above 0.25 m/s while a human is within 1.5 m).

**Step 4 (Loss scenarios).**

| ID | Scenario | Causal-factor type |
| --- | --- | --- |
| LS-1 | Human Detector misses a person due to occlusion or lighting; the Motion Controller's process model says "no human nearby" | Inadequate feedback → flawed process model |
| LS-2 | Detection message arrives 200 ms late; the reaction is delayed beyond 0.3 s | Feedback delay |
| LS-3 | Joint drive lags the command; achieved speed exceeds commanded | Inadequate actuation |
| LS-4 | The mission planner issues a fast trajectory that conflicts with the safety supervisor's speed limit; the last writer wins | Controller interaction |
| LS-5 | The perception network sees a lighting condition outside its validated domain | Flawed algorithm on unforeseen input |

**Step 5 (Derived multilevel monitors).**

| Monitor | Traces to | Level | Formalization |
| --- | --- | --- | --- |
| **M-L1-1 Hard speed limit** | SC1, UCA-1 | L1 (drive/safety MCU) | $\mathbf{G}\,\big(\text{human\_zone} \rightarrow v_{\text{tool}} \le 0.25\big)$ with an *independent* zone input; inhibits torque on violation |
| **M-L1-2 Tracking-error monitor** | LS-3 | L1 | $\lvert v_{\text{cmd}} - v_{\text{meas}}\rvert \le \tau$ for a debounced window |
| **M-L2-1 UCA-1 guard** | UCA-1 | L2 | Pre-command filter: clamp command to 0.25 m/s if `human_zone` |
| **M-L2-2 Response-time monitor** | UCA-2, LS-2 | L2 | $\mathbf{G}\,\big(\text{human\_enter} \rightarrow \mathbf{F}_{[0,0.3]}\,(v_{\text{tool}} \le 0.25)\big)$ |
| **M-L2-3 Duration monitor** | UCA-3 | L2 | $\mathbf{G}\,\big(\text{human\_zone} \rightarrow v_{\text{tool}} \le 0.25\big)$ over the entire zone occupancy (past-time form) |
| **M-L2-4 Detection freshness** | LS-2 | L2 | $\mathbf{G}\,\big(t_{\text{now}} - t_{\text{detection}} \le 50\text{ ms}\big)$ |
| **M-L2-5 Cross-sensor consistency** | LS-1 | L2 | Compare camera-based detection against an independent proximity sensor (e.g., a lidar or safety-rated scanner); flag disagreement |
| **M-L2-6 Command-conflict monitor** | LS-4 | L2 | Detect simultaneous conflicting speed limits/sources without priority resolution |
| **M-L2-7 OOD monitor for perception** | LS-5 | L2 | Input novelty score above threshold with persistence |
| **M-L3-1 ODD monitor** | LS-5 | L3 | Estimated lighting/environment within validated ODD; else restrict mission |
| **M-L4-1 Near-miss trend monitor** | Cumulative | L4 | Fleet-wide rate of low-margin events per operating hour; triggers review |

Every row carries a **trace link** to the STPA artifact that motivated it, enabling a bidirectional traceability matrix.

---

### Formalizing STPA Artifacts as Monitor Specifications

#### UCA Context to Predicate

A UCA has a *context* (a conjunction of conditions on process variables and controller state). Encoding:

- Context $c(x)$: a Boolean predicate over observed variables.
- "Providing" UCA: $\mathbf{G}\,\neg\big(\text{action} \wedge c\big)$ (safety property).
- "Not providing" UCA: $\mathbf{G}\,\big(c \rightarrow \mathbf{F}_{[0,T]}\,\text{action}\big)$ (bounded response).
- "Too late": the same bounded response with the deadline $T$ chosen from the hazard analysis (for example, from stopping-distance reasoning).
- "Too early/wrong order": precedence property, e.g., $\neg\,\text{action}\;\mathbf{W}\;\text{precondition}$.
- "Stopped too soon": $\mathbf{G}\,\big(c \rightarrow \text{action\_active}\big)$ or a minimum-duration property.
- "Applied too long": $\mathbf{G}\,\big(\text{action\_active} \rightarrow \mathbf{F}_{[0,T_{\max}]}\,\neg\text{action\_active}\big)$.

**Example**

UCA: "Brake Controller does not provide a brake command within 0.2 s when the forward collision warning is active and the ego vehicle speed exceeds 5 m/s."

$$\mathbf{G}\,\Big( (\text{fcw\_active} \wedge v > 5) \rightarrow \mathbf{F}_{[0,0.2]}\,\text{brake\_cmd} \Big)$$

#### Process-Model Consistency Monitors

For scenarios with "inaccurate process model", express the check as a relation between the controller's *believed* value $\hat p$ and an independently obtained observation $p$:

$$\mathbf{G}\,\Big( \big\lvert \hat p(t) - p(t) \big\rvert \le \delta_p \Big)$$

Because $p$ requires an independent observation path, the monitor's evidential strength depends on the independence of that path. When independent evidence is unavailable, use *plausibility* or *model-based prediction* checks and record the reduced confidence.

**Example**

```python
from dataclasses import dataclass

@dataclass
class Snapshot:
    t: float
    believed_door_closed: bool        # controller's process-model belief
    door_switch_closed: bool          # independent hard-wired sensor
    switch_fresh: bool                # freshness of the independent sensor

class ProcessModelConsistencyMonitor:
    """
    STPA loss-scenario monitor: the controller believes the door is closed
    while independent evidence disagrees. Debounced; distinguishes
    'disagreement' from 'independent evidence unavailable' (three-valued).
    """
    def __init__(self, debounce_n=3):
        self.n = debounce_n
        self.count = 0

    def step(self, s: Snapshot) -> str:
        if not s.switch_fresh:
            self.count = 0
            return "UNKNOWN (independent evidence unavailable)"
        if s.believed_door_closed != s.door_switch_closed:
            self.count += 1
            if self.count >= self.n:
                return "VIOLATION (process model inconsistent with independent sensor)"
            return "SUSPECT"
        self.count = 0
        return "OK"

mon = ProcessModelConsistencyMonitor(debounce_n=3)
trace = [
    Snapshot(0.00, True, True, True),
    Snapshot(0.05, True, False, True),
    Snapshot(0.10, True, False, True),
    Snapshot(0.15, True, False, True),
    Snapshot(0.20, True, False, False),
]
for s in trace:
    print(s.t, mon.step(s))
```

**Output**

The monitor reports `OK`, then `SUSPECT` twice, then a `VIOLATION` after three consecutive disagreements, and finally `UNKNOWN` when the independent sensor's data is stale. Keeping "unknown" distinct from "OK" avoids silently treating missing evidence as safe.

#### Guard (Enforcing) Monitors for UCAs

Where reaction time is short, a monitor can act as a **command filter** between controller and actuator, enforcing the controller constraint directly.

```python
import numpy as np

def enforce_speed_constraint(v_cmd, human_dist, zone_radius=1.5, v_limit=0.25,
                             dist_valid=True, v_fail_safe=0.0):
    """
    Guard for UCA-1: 'must not command speed above v_limit while a human is
    within zone_radius'. If the distance measurement is invalid, fail safe
    (treat the zone as occupied) rather than assume it is empty.
    Returns (v_out, intervened).
    """
    if not dist_valid:
        limit = min(v_limit, v_fail_safe) if v_fail_safe is not None else v_limit
        return min(v_cmd, limit), v_cmd > limit
    if human_dist < zone_radius and v_cmd > v_limit:
        return v_limit, True
    return v_cmd, False

print(enforce_speed_constraint(0.8, 3.0))                  # (0.8, False)
print(enforce_speed_constraint(0.8, 1.0))                  # (0.25, True)
print(enforce_speed_constraint(0.8, 1.0, dist_valid=False))# (0.0, True)
```

**Output**

The filter passes commands when no human is near, clamps them when a human is in the zone, and falls back to a conservative limit when the sensor reading is invalid. Interventions are logged so the L3/L4 levels can analyze how often the controller violated its own constraint.

---

### Architecture: Multilevel Monitor Composition

```mermaid
flowchart TD
    subgraph L4[Level 4: Fleet and lifecycle]
        M41[Near-miss and violation trend analytics]
        M42[Configuration and maintenance integrity]
    end
    subgraph L3[Level 3: Mission and supervisory]
        M31[ODD and mission-constraint monitors]
        M32[Operator-interaction monitors]
    end
    subgraph L2[Level 2: Software controllers]
        M21[UCA guards and temporal monitors]
        M22[Process-model consistency monitors]
        M23[Feedback and timing monitors]
        M24[Learned-component monitors]
    end
    subgraph L1[Level 1: Actuation and hardware]
        M11[Hard limits, watchdogs, tracking-error monitors]
    end
    M11 -->|fast inhibit| ACT[Actuators]
    M21 -->|filter or override| M11
    M22 --> SUP[Safety supervisor]
    M23 --> SUP
    M24 --> SUP
    SUP -->|mode change| M31
    M31 -->|restrict, handover| M32
    M32 --> M41
    M41 -->|policy updates| M31
```

**Verdict aggregation.** A supervisor at L2/L3 aggregates verdicts from many monitors. A simple structured approach:

- Assign each monitor a **severity** (informational, caution, serious, critical) from the STPA hazard severity.
- Define **voting or priority rules**: critical monitors override; persistent serious violations escalate; conflicting evidence yields a conservative state.
- Preserve **three-valued verdicts** ($\top$/$\bot$/$?$) and an explicit "monitor unavailable" state so that a failed monitor is itself a detected condition.

```python
from enum import IntEnum

class Sev(IntEnum):
    INFO = 0
    CAUTION = 1
    SERIOUS = 2
    CRITICAL = 3

class MonitorReport:
    def __init__(self, mid, level, severity, verdict, trace_ref):
        self.mid, self.level, self.severity = mid, level, severity
        self.verdict, self.trace_ref = verdict, trace_ref   # verdict in {'OK','VIOLATION','UNKNOWN','UNAVAILABLE'}

def aggregate(reports, max_unknown_critical=0):
    """
    Conservative aggregation:
      - any CRITICAL violation            -> SAFE_STOP
      - any CRITICAL unknown/unavailable  -> DEGRADED (cannot claim safety)
      - any SERIOUS violation             -> DEGRADED
      - any CAUTION violation             -> RESTRICTED
      - else                              -> NOMINAL
    Returns (mode, contributing trace references).
    """
    contrib = []
    def hit(pred):
        hs = [r for r in reports if pred(r)]
        contrib.extend(r.trace_ref for r in hs)
        return bool(hs)

    if hit(lambda r: r.severity == Sev.CRITICAL and r.verdict == "VIOLATION"):
        return "SAFE_STOP", contrib
    if hit(lambda r: r.severity == Sev.CRITICAL and r.verdict in ("UNKNOWN", "UNAVAILABLE")):
        return "DEGRADED", contrib
    if hit(lambda r: r.severity == Sev.SERIOUS and r.verdict == "VIOLATION"):
        return "DEGRADED", contrib
    if hit(lambda r: r.severity == Sev.CAUTION and r.verdict == "VIOLATION"):
        return "RESTRICTED", contrib
    return "NOMINAL", contrib

reports = [
    MonitorReport("M-L1-1", 1, Sev.CRITICAL, "OK", "SC1/UCA-1"),
    MonitorReport("M-L2-5", 2, Sev.SERIOUS, "VIOLATION", "LS-1"),
    MonitorReport("M-L2-7", 2, Sev.CAUTION, "OK", "LS-5"),
]
print(aggregate(reports))
```

**Output**

`('DEGRADED', ['LS-1'])`: the serious cross-sensor disagreement triggers degradation, and the returned trace reference identifies the STPA loss scenario responsible, which supports post-event analysis and safety-case evidence.

---

### Timing and Reaction Budgeting Across Levels

STPA provides the hazard-based deadlines; the monitor architecture must meet them.

$$T_{\text{detect}} + T_{\text{decide}} + T_{\text{actuate}} \;\le\; T_{\text{hazard}}$$

where $T_{\text{hazard}}$ is the maximum time from onset of the unsafe condition to an unrecoverable hazardous state (derived from the hazard analysis, for example via stopping distance or contact-time reasoning). Consequences:

- Monitors for hazards with short $T_{\text{hazard}}$ belong at **lower levels** (L1/L2) with bounded WCET and, if needed, hardware or dedicated safety-processor implementation.
- Hazards with long $T_{\text{hazard}}$ (minutes to days) can be handled at L3/L4 with richer analysis.
- **Cascading reaction:** L1 provides an immediate, coarse safe response (inhibit); L2 refines it (controlled deceleration); L3 decides the mission-level consequence; L4 decides the lifecycle-level consequence.

**Example**

For a hazard with $T_{\text{hazard}} = 0.5\ \text{s}$: sensing at 50 Hz contributes up to 20 ms, monitor evaluation 5 ms, decision 5 ms, actuation latency 100 ms; the sum (130 ms) leaves margin. A remote cloud monitor with 300 ms round-trip latency could not be the primary protection for this hazard.

---

### Monitoring for STPA's Distinctive Scenario Classes

#### Inadequate Feedback

- **Staleness and rate monitors** on each feedback path from the control structure.
- **Redundancy and diversity checks** across independent sensing paths.
- **Estimator consistency:** the normalized innovation squared, $\epsilon_k = \nu_k^\top S_k^{-1} \nu_k$, should follow a chi-squared distribution when the filter's assumptions hold; persistent excursions indicate degraded feedback or model mismatch. [Inference] The statistical guarantee depends on the filter's noise and linearization assumptions being approximately valid.

#### Inaccurate Process Model

- **Belief-versus-evidence monitors** (as shown above).
- **Model-residual monitors:** compare predicted and observed plant response.
- **Mode-confusion monitors:** ensure the controller's recorded mode matches the mode inferred from behavior (particularly for operator-interface and automation-mode hazards).

#### Controller Interaction and Coordination

- **Arbitration monitors:** confirm exactly one authority holds control of each actuator at any time; detect contested or orphaned control.
- **Handover monitors:** confirm the timing and acknowledgment of control transfers between software and human.
- **Temporal-ordering monitors** on multi-controller protocols.

#### Human and Organizational Levels

- **Operator response-time monitors** (time to acknowledge an alert or take over).
- **Procedure-compliance monitors** (required pre-operation checks completed).
- **Maintenance and calibration status monitors** (intervals exceeded, sensors out of calibration).
- **Software/configuration integrity monitors** (verified versions and hashes; detect unauthorized or unverified changes).

#### Learned Components

STPA treats a learned component as a controller or sensor whose process model or feedback may be flawed in ways not explained by hardware failure. Corresponding monitors:

- **OOD and uncertainty monitors** on inputs and outputs.
- **Temporal-consistency and cross-modal monitors** on perception output.
- **Specification-based output monitors** on the downstream behavior.
- **ODD monitors** for scenarios outside the validated domain.

These provide statistical evidence and belong in the safety case with measured error rates rather than as proofs.

---

### Traceability and the Safety Case

A key benefit of the STPA-driven approach is a **monitor-coverage traceability matrix**:

| STPA artifact | Monitor(s) | Level | Independence | Reaction | Validation evidence |
| --- | --- | --- | --- | --- | --- |
| UCA-1 | M-L1-1, M-L2-1 | L1, L2 | Separate safety MCU / software guard | Inhibit / clamp | Fault-injection results, replay |
| UCA-2 | M-L2-2 | L2 | Separate process | Mode change to reduced speed | Timing tests, WCET analysis |
| LS-1 | M-L2-5 | L2 | Independent sensing path | Degrade, request slowdown | Occlusion scenario simulation |
| LS-5 | M-L2-7, M-L3-1 | L2, L3 | — | Restrict mission | OOD calibration study |
| ... | ... | ... | ... | ... | ... |

Uses:

- **Coverage argument:** each hazard and UCA maps to at least one monitor or an explicitly justified alternative (design margin, procedure, accepted risk).
- **Gap identification:** loss scenarios with no observable variable are flagged as **residual risk** and documented rather than ignored.
- **Change impact:** when the control structure changes, affected UCAs and monitors are identifiable.
- **Regulatory evidence:** supports arguments under functional-safety and SOTIF-style frameworks by showing systematic derivation of safety mechanisms. [Unverified] The credit granted to monitors depends on the standard, the integrity level, and the assessor.
- **Dynamic assurance:** monitor verdicts can update the status of the safety claims tied to the associated constraints.

```mermaid
flowchart TD
    A[Loss] --> B[Hazard]
    B --> C[System-level constraint]
    C --> D[UCA and controller constraint]
    D --> E[Loss scenario]
    E --> F[Monitor specification]
    F --> G[Monitor implementation and placement]
    G --> H[Reaction policy]
    H --> I[Validation evidence]
    I --> J[Safety case claim: constraint enforced in operation]
    E -.-> K[No observable variable: residual risk register]
```

---

### Validation of the Monitoring Design

1. **Scenario-based fault injection:** inject each STPA loss scenario in simulation or hardware-in-the-loop (sensor dropout, delayed messages, actuator lag, occlusions, conflicting commands) and confirm the intended monitor fires within its latency budget.
2. **Sweeps beyond assumed bounds:** vary parameters past the assumed limits to check detection thresholds and early-warning margins.
3. **Replay of recorded logs** with injected faults, and mutation of traces, to estimate missed-detection and false-alarm rates.
4. **Nominal-operation soak testing** to characterize false-alarm rates and their availability impact.
5. **Specification review and vacuity checks:** confirm antecedent conditions in UCA-derived properties are exercised in test scenarios.
6. **Cross-implementation comparison** of critical monitors.
7. **STPA re-analysis after design changes:** re-run affected steps and update monitors.
8. **Independence analysis:** verify that critical monitors do not share failure modes (clock, power, memory, sensor) with the components they protect.

Metrics: **coverage** (fraction of UCAs/scenarios with monitors), **detection latency versus $T_{\text{hazard}}$**, **false-positive and false-negative rates**, **overhead**, **availability impact**, and **independence rating**.

---

### Common Pitfalls

1. **Treating STPA output as a one-time document.** Control structures, software, and environments evolve; UCAs and monitors must be maintained under configuration management.
2. **Deriving monitors only for component failures.** The value of STPA lies in process-model flaws, feedback inadequacy, and interaction hazards; monitoring only hardware health misses most STPA scenarios.
3. **Unobservable scenarios silently dropped.** Scenarios with no monitorable variable should appear in a residual-risk register with justification.
4. **Monitors sharing the controller's blind spots.** A monitor using the same sensor and model as the controller cannot detect a flawed process model; seek independent evidence or diverse sensing.
5. **Level inconsistency.** A higher-level policy overriding a lower-level safety inhibit, or a fast monitor undermined by a slow supervisory decision.
6. **Timing budgets ignored.** Assigning a short-deadline hazard to a slow level or remote monitor.
7. **Alarm fatigue.** Too many monitors with poorly tuned thresholds cause operators to disable or ignore them; use severity, debouncing, and aggregation.
8. **Collapsing "unknown" into "OK".** Missing or stale evidence must be represented explicitly and handled conservatively for critical constraints.
9. **Unvalidated monitors and reactions.** Monitors, guards, and fallback transitions are safety-relevant software and need their own verification; a reaction (for example, an abrupt stop) can itself create a hazard, which STPA should also analyze.
10. **Over-precise UCA contexts.** Overly narrow contexts yield monitors that miss nearby unsafe situations; derive contexts and margins conservatively and validate against boundary cases.
11. **Ignoring the monitor's own control structure.** The monitoring subsystem is part of the system; apply STPA to it (what if the monitor itself provides an unsafe reaction or fails silently?).

---

### Design Checklist

1. **Complete the STPA steps** (losses, hazards, constraints, control structure, UCAs, loss scenarios) with attention to process-model and feedback scenarios.
2. **Assign each hazard a time budget** $T_{\text{hazard}}$ and a severity, to drive level assignment and independence requirements.
3. **Derive candidate monitors** from each UCA and loss scenario using the mapping table; record trace links.
4. **Formalize** each monitor (temporal logic, predicates, statistical tests, residual checks), confirming monitorability and choosing verdict semantics (including explicit unknown/unavailable states).
5. **Allocate to levels and platforms**, ensuring fast reactions at low levels and independence for critical monitors.
6. **Define reactions and escalation paths**, verifying that reactions and fallbacks are themselves safe (apply STPA to the reaction logic).
7. **Establish aggregation and arbitration rules** across monitors, with conservative handling of conflicting or missing evidence.
8. **Validate** with fault injection, replay, sweeps, and soak testing; measure latency and error rates.
9. **Build the traceability matrix** and the residual-risk register; link monitor status to safety-case claims.
10. **Instrument logging** with context and trace identifiers for post-event analysis and fleet feedback.
11. **Maintain under change control:** re-run STPA and update monitors when the control structure, software, ODD, or environment changes.
12. **Monitor the monitors:** heartbeat, self-test, and independence checks for the monitoring subsystem itself.

---

### Summary

STPA-driven multilevel runtime monitoring uses a systematic, control-theoretic hazard analysis as the source and organizing principle for runtime monitors. Losses and hazards yield system constraints; the control structure identifies where to observe and act; unsafe control actions and loss scenarios provide precise properties and causal mechanisms to monitor, including process-model flaws, inadequate feedback, and controller interactions that failure-based analyses often miss. Monitors are organized across hierarchical levels, with fast, independent, low-level enforcement and slower, broader supervisory, mission, and organizational monitoring, tied together by aggregation rules, escalation paths, and a traceability matrix that supports the safety case. The approach's strength depends on the completeness of the STPA analysis, the observability and independence of the monitored variables, the validity of timing budgets, and the validation of the monitors and reactions themselves.

---

**Related Topics**

- STPA, STAMP, and related hazard-analysis methods (HARA, FMEA, FTA) and how they complement each other
- STPA for learning-enabled and software-intensive systems (process-model and feedback scenarios)
- Runtime assurance and Simplex architectures with hazard-derived switching logic
- Temporal-logic formalization of unsafe control actions (STL, MTL, past-time LTL)
- Design-time assumption checking and operational design domain (ODD) monitoring
- Control barrier function safety filters as UCA enforcement mechanisms
- Dynamic assurance cases and safety cases at runtime
- Safety-constraint traceability and requirements-management tooling
- Fault injection and scenario-based validation of safety monitors
- Fleet-level analytics, near-miss analysis, and continuous assurance
- Applying STPA to the monitoring and fallback subsystem itself