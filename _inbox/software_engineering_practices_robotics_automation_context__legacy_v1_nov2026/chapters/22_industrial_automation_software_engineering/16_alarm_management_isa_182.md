## Alarm Management (ISA 18.2)


### Overview

**Alarm management** is the set of practices that makes an alarm system effective. Each alarm tells an operator about an abnormal condition that needs a timely response, and the total alarm load stays within what an operator can handle. **ANSI/ISA-18.2** (*Management of Alarm Systems for the Process Industries*, adopted internationally as **IEC 62682**) defines a lifecycle model for this. It covers philosophy, identification, rationalization, design, implementation, operation, maintenance, monitoring, change management, and audit.

An **alarm**, in ISA-18.2 terms, is an audible and/or visible indication to the operator of an equipment malfunction, process deviation, or abnormal condition that requires a timely response. Three parts of this definition drive most of the standard:

- **Abnormal condition:** the alarm signals something outside normal operation.
- **Requires a response:** an alarm with no defined operator action is not an alarm.
- **Timely:** the consequence develops over a known time, so the alarm must give the operator enough of it.

Alarm systems degrade easily. Adding an alarm is cheap, since it takes a few clicks in a configuration tool, while its cost is paid later in operator attention. Over years of modifications, many sites accumulate alarms that fire constantly, chatter, or duplicate each other. During a plant upset these can reach hundreds of alarms in minutes, burying the few that matter. Investigations of major process incidents have repeatedly cited alarm overload and poor alarm presentation among contributing factors.

The ideas apply equally to software-defined automation, such as PLC-based machines, robotic cells, and supervisory software. The alarm engine, its state machine, its configuration database, and its analytics are all software artifacts that need engineering discipline.

**Key Points**

- An alarm system is a managed asset with a lifecycle, not a configuration side effect.
- Every alarm must be justified (rationalized), prioritized, documented, and kept under change control.
- The number of alarms an operator can handle is limited, so alarm quantity is a design constraint.
- Alarms are not safety functions. Hazard protection that depends on instrumentation belongs in an independent safety system.
- Measurement (KPIs and analytics) is what keeps an alarm system from degrading after commissioning.

### Terminology

| Term | Meaning |
| --- | --- |
| **Alarm system** | The collection of hardware and software that detects alarm conditions, annunciates them to the operator, and records them |
| **Alarm philosophy** | The governing document that defines alarm principles, priorities, classes, performance targets, and rules for operator actions |
| **Alarm rationalization** | A review of each potential alarm against the philosophy to confirm it is valid, then setting its limit, priority, class, and documented response |
| **Alarm class** | A group of alarms that share requirements for testing, training, monitoring, and reporting (for example, safety-related or environmental) |
| **Priority** | A ranking of alarm importance, normally derived from consequence severity and time available to respond |
| **Annunciation** | The audible and visual presentation of an alarm to the operator |
| **Acknowledgment** | Operator action confirming that the alarm was noticed |
| **Return to normal (RTN)** | The condition clears and the process variable is back within the normal region |
| **Deadband (hysteresis)** | The distance below the alarm limit that the value must fall before the alarm clears |
| **On-delay / off-delay** | The time the condition must persist before the alarm activates or clears |
| **Shelving** | A temporary, operator-initiated suppression of an alarm, with an automatic time limit and audit trail |
| **Suppression by design** | Automatic, logic-driven suppression when the alarm is irrelevant in the current plant state |
| **Out of service** | An administrative removal of an alarm, usually for maintenance, which requires authorization and tracking |
| **Alarm flood** | A period of excessive alarm arrivals. A common definition is more than 10 alarms in 10 minutes per operator, ending when the rate falls below 5 in 10 minutes |
| **Chattering alarm** | An alarm that repeatedly activates and clears in a short period (three or more times within a minute is a common working definition) |
| **Fleeting alarm** | An alarm that activates and clears quickly, typically too fast for the operator to respond |
| **Stale alarm** | An alarm that remains active for a long time (commonly more than 24 hours) |
| **Nuisance alarm** | An alarm that annunciates excessively or unnecessarily, or that does not return to normal after the operator action |
| **Consequential alarm** | An alarm that is a predictable effect of another alarm, so it adds no new information |
| **Master alarm database** | The authoritative record of all alarm attributes, against which the live system is compared |
| **BPCS** | Basic Process Control System, the system that performs normal control and usually hosts the alarms |
| **SIS** | Safety Instrumented System, an independent system that performs safety functions (trips) |

### Alarms and Related Concepts

| Concept | Operator response required? | Typical annunciation | Notes |
| --- | --- | --- | --- |
| **Alarm** | Yes, timely | Audible and visual, prioritized | Subject to the full lifecycle |
| **Event / log entry** | No | Recorded in a journal only | Operator actions, state changes, equipment starts |
| **Alert / advisory / prompt** | Maybe, not time-critical | Visual, lower salience | Maintenance reminders, sequence prompts |
| **Trip / interlock action** | No (automatic) | Often accompanied by an alarm | The protective action itself is performed by control or SIS logic |

A common failure is using the alarm channel for information that belongs in an event journal or a maintenance system. Every such misuse raises the rate that the operator has to read and ignore.

### Standards Landscape

| Document | Role |
| --- | --- |
| **ANSI/ISA-18.2** | The core lifecycle standard for process-industry alarm systems |
| **IEC 62682** | International version of the same material [Unverified: check for a newer edition than the one a project cites] |
| **ISA-TR18.2.x technical reports** | Implementation guidance, covering philosophy, identification and rationalization, basic alarm design, enhanced and advanced methods, monitoring and auditing, and batch and discrete processes [Unverified: exact numbering and titles by edition] |
| **EEMUA 191** | Widely used guidance on alarm system design, management, and procurement, with performance benchmarks |
| **ISA-101** | HMI standard covering the display side of alarm presentation |
| **IEC 61511 / IEC 61508** | Functional safety. Define the independence needed for safety functions and limits on crediting alarms |
| **ISO 11064** | Ergonomic design of control centers |
| **OPC UA Part 9 (IEC 62541-9)** | Alarms and Conditions information model for exchanging alarm state across systems |

### The Alarm Management Lifecycle

ISA-18.2 organizes work into ten stages. Monitoring feeds back into the earlier stages, and change management and audit govern the whole loop.

```mermaid
flowchart TD
    A["A. Philosophy"] --> B["B. Identification"]
    B --> C["C. Rationalization"]
    C --> D["D. Detailed design"]
    D --> E["E. Implementation"]
    E --> F["F. Operation"]
    F --> G["G. Maintenance"]
    F --> H["H. Monitoring and assessment"]
    G --> H
    H --> I["I. Management of change"]
    I --> C
    I --> D
    H --> J["J. Audit"]
    J --> A
    J --> H
```

| Stage | Purpose | Typical outputs |
| --- | --- | --- |
| **A. Philosophy** | Define principles and rules for the whole alarm system | Alarm philosophy document, KPI targets, priority and class definitions |
| **B. Identification** | Find candidate alarms | Candidate list from hazard studies, incident reviews, P&IDs, permits, operator input |
| **C. Rationalization** | Validate and document each alarm | Master alarm database records (consequence, response, limit, priority, class) |
| **D. Detailed design** | Specify configuration and presentation | Limits, deadband, delays, advanced methods, HMI design, alarm help text |
| **E. Implementation** | Build, test, train, and commission | Configured system, test records, trained operators |
| **F. Operation** | Use the system day to day | Operator responses, shelving and out-of-service records |
| **G. Maintenance** | Keep alarm sources and logic healthy | Repairs, calibrations, periodic tests, work orders |
| **H. Monitoring and assessment** | Measure performance | KPI reports, bad-actor lists, flood analysis |
| **I. Management of change** | Control modifications | Change requests, authorizations, updated database |
| **J. Audit** | Periodically verify the whole program | Audit findings, philosophy revisions |

### Stage A: Alarm Philosophy

The philosophy turns principles into rules that every engineer and operator can follow. Typical contents:

- **Purpose and scope:** which systems, units, and operator positions are covered.
- **Alarm definition and criteria:** what qualifies as an alarm, and what must go to a different channel.
- **Roles and responsibilities:** who may add, change, shelve, or remove alarms, and who approves.
- **Priority scheme:** the number of priority levels, the consequence categories, and the severity-by-time method for assigning priority.
- **Classes:** the alarm classes and the requirements attached to each (testing interval, training, reporting).
- **Alarm design rules:** limit setting, deadband and delay defaults, naming, message text conventions, alarm help.
- **HMI rules:** annunciation (sounds, colors, shapes), alarm list contents and sorting, acknowledgment behavior.
- **Advanced methods allowed:** state-based alarming, suppression by design, flood suppression, and the approval needed for each.
- **Shelving and out-of-service rules:** maximum durations, authorization, and handover reporting.
- **Performance targets and reporting:** KPIs, thresholds, and review cadence.
- **Change management and audit procedures.**

### Alarm States

ISA-18.2 defines a state model that covers both the operator-facing sequence (activation, acknowledgment, return to normal) and the administrative states that remove an alarm from view.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnack : condition true (after on-delay)
    ActiveUnack --> ActiveAck : operator acknowledges
    ActiveUnack --> RtnUnack : condition clears
    ActiveAck --> Normal : condition clears
    RtnUnack --> Normal : operator acknowledges
    RtnUnack --> ActiveUnack : condition returns
    Normal --> Shelved : operator shelves (timed)
    Shelved --> Normal : shelve expires or is cancelled and condition false
    Shelved --> ActiveUnack : shelve expires or is cancelled and condition true
    Normal --> Suppressed : design logic suppresses
    Suppressed --> Normal : suppression ends
    Normal --> OutOfService : administrative removal
    OutOfService --> Normal : returned to service
```

| State | Annunciated to operator? | Notes |
| --- | --- | --- |
| Normal | No | Condition not present |
| Active, unacknowledged | Yes | Needs operator attention |
| Active, acknowledged | Visible, not flashing | Operator is aware and working on it |
| Return to normal, unacknowledged | Yes | Condition cleared but the operator has not acknowledged (some philosophies latch this) |
| Shelved | No (listed in a shelved list) | Operator-initiated, time-limited, audited |
| Suppressed by design | No (visible on request) | Logic-driven, based on plant state or equipment status |
| Out of service | No | Administrative, requires authorization and tracking |

The key engineering point is that **suppressed states must not lose the underlying condition**. When a shelve expires or a suppression ends, the alarm must re-evaluate against the current process condition and re-annunciate if it is still true. A common defect is an implementation that stores only "alarm active" and forgets the process condition during suppression.

#### State Machine Implementation

This compact Python model keeps the process condition separate from the administrative gates, so every unblocking transition re-evaluates correctly.

```python
# alarm_sm.py (standard library only)
from __future__ import annotations

from enum import Enum, auto

MAX_SHELVE_S = 8 * 3600     # philosophy-defined limit (example value)


class State(Enum):
    NORMAL = auto()
    ACTIVE_UNACK = auto()
    ACTIVE_ACK = auto()
    RTN_UNACK = auto()
    SHELVED = auto()
    SUPPRESSED = auto()
    OUT_OF_SERVICE = auto()


GATE_STATES = (State.SHELVED, State.SUPPRESSED, State.OUT_OF_SERVICE)


class AlarmSM:
    def __init__(self, tag: str) -> None:
        self.tag = tag
        self.condition = False            # the underlying process condition
        self.state = State.NORMAL
        self.log: list[tuple[float, str, str, str]] = []
        self._shelved_until: float | None = None
        self._suppressed = False
        self._oos = False

    # ---- internals ----
    def _set(self, t: float, new: State, why: str) -> None:
        if new is not self.state:
            self.log.append((t, self.state.name, new.name, why))
            self.state = new

    def _blocked(self) -> bool:
        return self._oos or self._suppressed or self._shelved_until is not None

    def _resync(self, t: float, why: str) -> None:
        """Recompute the state after an administrative gate changes.
        Priority of gates: out of service > suppressed > shelved."""
        if self._oos:
            self._set(t, State.OUT_OF_SERVICE, why)
        elif self._suppressed:
            self._set(t, State.SUPPRESSED, why)
        elif self._shelved_until is not None:
            self._set(t, State.SHELVED, why)
        elif self.state in GATE_STATES:
            # Leaving a gate: re-evaluate against the live condition.
            self._set(t, State.ACTIVE_UNACK if self.condition else State.NORMAL, why)

    # ---- process side ----
    def on_condition(self, t: float, active: bool) -> None:
        self.condition = active
        if self._blocked():
            return                          # condition is tracked, state is gated
        if active:
            if self.state in (State.NORMAL, State.RTN_UNACK):
                self._set(t, State.ACTIVE_UNACK, "condition true")
        else:
            if self.state is State.ACTIVE_UNACK:
                self._set(t, State.RTN_UNACK, "condition cleared")
            elif self.state is State.ACTIVE_ACK:
                self._set(t, State.NORMAL, "condition cleared")

    # ---- operator and administrative side ----
    def acknowledge(self, t: float) -> None:
        if self.state is State.ACTIVE_UNACK:
            self._set(t, State.ACTIVE_ACK, "acknowledged")
        elif self.state is State.RTN_UNACK:
            self._set(t, State.NORMAL, "acknowledged")

    def shelve(self, t: float, duration_s: float, reason: str) -> None:
        if not reason:
            raise ValueError("a shelving reason is required")
        if not 0 < duration_s <= MAX_SHELVE_S:
            raise ValueError("shelve duration outside philosophy limits")
        self._shelved_until = t + duration_s
        self._resync(t, f"shelved: {reason}")

    def unshelve(self, t: float) -> None:
        self._shelved_until = None
        self._resync(t, "unshelved by operator")

    def tick(self, t: float) -> None:
        if self._shelved_until is not None and t >= self._shelved_until:
            self._shelved_until = None
            self._resync(t, "shelve expired")

    def suppress(self, t: float, flag: bool) -> None:
        self._suppressed = flag
        self._resync(t, "suppression on" if flag else "suppression off")

    def set_out_of_service(self, t: float, flag: bool) -> None:
        self._oos = flag
        self._resync(t, "out of service" if flag else "returned to service")


if __name__ == "__main__":
    sm = AlarmSM("FIC-101-LOW")
    sm.on_condition(0, True)
    sm.shelve(5, 3600, "sensor fault, WO-1234")
    sm.on_condition(10, False)      # condition tracked while shelved
    sm.on_condition(20, True)
    sm.tick(3605)                   # shelve expires, condition still true
    sm.acknowledge(3610)
    sm.on_condition(3700, False)
    for t, a, b, why in sm.log:
        print(f"t={t:>5}  {a} -> {b}  ({why})")
```

**Output** (illustrative; produced by tracing the code above)

```text
t=    0  NORMAL -> ACTIVE_UNACK  (condition true)
t=    5  ACTIVE_UNACK -> SHELVED  (shelved: sensor fault, WO-1234)
t= 3605  SHELVED -> ACTIVE_UNACK  (shelve expired)
t= 3610  ACTIVE_UNACK -> ACTIVE_ACK  (acknowledged)
t= 3700  ACTIVE_ACK -> NORMAL  (condition cleared)
```

The alarm re-annunciates as unacknowledged when the shelve expires, because the condition was true at that moment. The cleared-then-raised events during the shelve are intentionally not annunciated, but a production system should still record them in the event journal.

### Stages B and C: Identification and Rationalization

#### Identification Sources

| Source | What it provides |
| --- | --- |
| Hazard and operability studies (HAZOP) and process hazard analysis | Deviations that need an operator response |
| Layer of protection analysis (LOPA) | Credited operator-response layers and their required performance |
| Incident and near-miss investigations | Missing or ineffective alarms |
| P&ID and control narrative review | Equipment protection and process limits |
| Environmental and regulatory permits | Required alarms on emissions or discharges |
| Operator and maintenance input | Practical knowledge of early indicators |
| Existing alarm database | Legacy alarms to rationalize or retire |

#### Rationalization Criteria

Each candidate alarm should pass these questions. If any answer is no, the signal belongs in a different channel (event, advisory, or maintenance system), or the alarm should be redesigned.

1. Does it indicate an abnormal condition?
2. Is there a defined operator action that prevents or reduces the consequence?
3. Is there enough time for the operator to act before the consequence occurs?
4. Is it unique, meaning no other alarm already tells the operator the same thing?
5. Can the operator see it in the right context, with the information needed to respond?

#### Rationalization Record

Each rationalized alarm becomes an entry in the master alarm database. The following fields are representative.

| Field | Purpose |
| --- | --- |
| Tag and alarm type | Identifier, and what is detected (HIGH, LOW, deviation, state mismatch, etc.) |
| Description | Operator-facing message text |
| Limit, deadband, on-delay, off-delay | Detection settings |
| Consequence of inaction | What happens if the operator does nothing, with severity category |
| Operator action | Specific, verifiable response |
| Maximum time to respond | Time between annunciation and the latest effective action |
| Priority and class | Derived from the philosophy rules |
| Cause and related alarms | For consequential-alarm analysis |
| Area / operator position | Who receives the alarm |
| Approver and date | Accountability |

```yaml
# master_alarm_db.yaml (illustrative schema)
alarms:
  - tag: LAH-201
    type: HIGH
    description: "T-201 level high"
    limit: 80.0          # percent
    unit: "%"
    deadband: 2.0
    on_delay_s: 5
    off_delay_s: 0
    class: environmental
    consequence:
      description: "Tank overflow to containment, product release"
      severity: major
    operator_action: "Close inlet valve XV-201 or reduce feed at FIC-100"
    max_response_min: 12
    priority: High
    area: Tank Farm
    approved_by: "Process Engineering"
    approved_on: 2026-09-15
```

#### Priority Assignment

Priority is derived from two inputs: how severe the consequence is if the operator fails to respond, and how long the operator has. The matrix below is an **example only**. Real matrices, categories, and thresholds are set in each site's philosophy.

| Max time to respond | Minor | Moderate | Major | Severe |
| --- | --- | --- | --- | --- |
| 5 min or less | Medium | High | High | High |
| 5 to 15 min | Low | Medium | High | High |
| 15 to 30 min | Low | Low | Medium | High |
| Over 30 min | Low | Low | Low | Medium |

```python
SEVERITY = {"minor": 0, "moderate": 1, "major": 2, "severe": 3}

# (upper bound of max response time in minutes, priority per severity column)
PRIORITY_MATRIX = [
    (5,            ["Medium", "High", "High", "High"]),
    (15,           ["Low", "Medium", "High", "High"]),
    (30,           ["Low", "Low", "Medium", "High"]),
    (float("inf"), ["Low", "Low", "Low", "Medium"]),
]


def assign_priority(severity: str, max_response_min: float) -> str:
    col = SEVERITY[severity]
    for bound, row in PRIORITY_MATRIX:
        if max_response_min <= bound:
            return row[col]
    raise AssertionError("unreachable")


print(assign_priority("major", 12))   # High   (tank overflow example)
print(assign_priority("major", 20))   # Medium
```

The priority distribution that results should be shaped like a pyramid. Commonly cited guidance is roughly 80% low, 15% medium, and 5% high among annunciated alarms when three priority levels are used. If most alarms come out high, the priority criteria or the alarm set need review, because everything marked urgent means nothing is.

### Stage D: Detailed Design

#### Limit Setting and Time Available

The alarm limit must be placed so the operator has enough time between annunciation and the point of consequence. If $L_c$ is the process value at which the consequence occurs, $L_a$ the alarm limit, and $\dot{x}_{max}$ the maximum credible rate of approach, the time available is

$$t_{avail} = \frac{L_c - L_a}{\dot{x}_{max}}$$

and the design requirement is

$$t_{avail} \ge t_{response} + t_{margin}$$

where $t_{response}$ is the time for the operator to diagnose and act (including the effect of the action) and $t_{margin}$ covers delays such as the on-delay and the time to reach the operator's attention.

**Example.** A tank overflows at $L_c = 100\%$ and fills at a worst-case $\dot{x}_{max} = 0.5\ \%/\text{min}$. The operator needs 12 minutes to respond, with 5 minutes of margin. The alarm must be set at or below

$$L_a \le 100 - 0.5 \times (12 + 5) = 91.5\%$$

A limit of 80% gives $t_{avail} = (100-80)/0.5 = 40$ minutes. This is ample, but if the alarm fires on routine operating swings, a limit nearer 90% might be a better trade-off. This is the sort of decision rationalization documents.

#### Deadband, On-Delay, and Filtering

These settings control **nuisance behavior** without changing the underlying measurement.

| Technique | What it does | Risk if misused |
| --- | --- | --- |
| **Deadband** | Alarm clears only after the value is back by a margin from the limit | Too large: the alarm stays active after the process has recovered |
| **On-delay** | Condition must persist for a time before annunciating | Too long: delays detection, consuming time available |
| **Off-delay** | Condition must be absent for a time before clearing | Too long: keeps alarm active unnecessarily |
| **Signal filtering** | Smooths noise before the limit comparison | Excess filtering hides real fast events |

A practical starting point is to size the deadband from the signal's noise. A common heuristic is a deadband of at least 2 to 3 times the noise standard deviation $\sigma$ [Inference: a rule of thumb, not a guarantee], then tune from monitoring data. Delays should be justified against $t_{avail}$, since every second of on-delay is a second removed from the operator's response window. Defaults by signal type (flow, pressure, level, temperature) are better defined in the philosophy than chosen alarm by alarm.

#### Alarm Presentation Design

ISA-18.2 sets requirements for how alarms are presented. Representative practices:

- **Audible annunciation:** distinct sounds by priority, with the audio level suitable for the control room. Annunciating low-priority alarms with the same urgency as high ones trains operators to ignore sound.
- **Visual coding:** priority communicated by more than color alone (shape, position, text) so it works for color-vision-deficient operators.
- **Alarm list:** shows at least time, tag, description, value, limit, priority, and state, sortable and filterable.
- **Alarm help:** quick access to cause, consequence, and recommended action from the same screen.
- **Acknowledgment:** a deliberate operator action, never automatic. Acknowledging should not clear the alarm display while the condition is still true.
- **Shelved and out-of-service lists:** visible at all times to the operator and supervisor.
- **First-out indication:** for trips or sequences, identifies which condition occurred first.
- **Area and responsibility filtering:** each operator sees the alarms for their own responsibility.

Presentation should be validated with operators in realistic scenarios, not decided only from guidelines.

#### Enhanced and Advanced Alarm Methods

When a basic limit alarm fires in situations where it is meaningless or redundant, **enhanced** methods adapt the alarm to context.

| Method | Description | Example |
| --- | --- | --- |
| **State-based (dynamic) alarming** | Limits or enablement depend on operating mode or equipment state | Low-flow alarm is suppressed while its pump is stopped |
| **Suppression by design** | Logic removes alarms that cannot be meaningful in the current state | Alarms on a tank section are suppressed while it is isolated for maintenance |
| **Consequential-alarm suppression** | Hide alarms that are predictable effects of a primary alarm | Downstream low-pressure alarms hidden when the feed pump trip alarm is active |
| **Flood suppression** | Automatically reduce presentation during floods, keeping high-priority and first-out alarms | Show only priority 1 and root-cause alarms while the rate exceeds a threshold |
| **Redundant-sensor logic** | Alarm on voted value or on sensor disagreement, not on each sensor | Two-out-of-three high temperature, plus a mismatch alarm |
| **Deviation / rate-of-change alarms** | Alarm on abnormal behavior relative to a setpoint or trend | PV differs from SP by more than a threshold for a set time |
| **Calculated alarms** | Alarm on a derived value | Heat balance or efficiency below a limit |
| **Alarm grouping / area summaries** | Roll many minor conditions into one annunciation | A single "Conveyor line 3 trouble" with drill-down |

Each advanced method adds configuration that can fail silently. For that reason, ISA-18.2 treats suppression logic as something to be designed, tested, and documented, and it must be subject to change control.

**Key Points**

- Fix the cause first (instrument, control tuning, process) before adding logic to hide the symptom.
- Suppression logic needs a safe failure mode. If the state signal is bad, the alarm should default to being visible.
- Every suppressed alarm should remain visible in a list, so an operator can see what is currently hidden.

### Stage E: Implementation

- **Staged rollout:** pilot on one unit or operator position, measure, and then extend. Mass reconfiguration without a pilot risks hiding real alarms.
- **Testing:** verify each changed alarm's limit, delay, priority, message, and routing. Test advanced methods, including loss of the state signal and restart behavior. Include operator displays and sound.
- **Training:** operators need to know the priority scheme, how to shelve properly, how to read alarm help, and how to behave during floods. Classes can drive refresher frequency.
- **Cutover and fallback:** keep the previous configuration available and a defined rollback.
- **Baseline measurement:** record KPIs before and after, so improvement is measurable.

### Stages F and G: Operation and Maintenance

**Operation**

- Operators respond to alarms according to priority and the documented action.
- Shelving is allowed only within philosophy limits: a reason, a maximum duration, and automatic return. Shelved alarms are reported at shift handover.
- Out-of-service status requires authorization, a work order, and a planned return. It is tracked as an open item, not forgotten.
- Operators should have a way to report nuisance alarms and suspected bad configuration, and this feedback should flow into rationalization.

**Maintenance**

- Instruments feeding alarms are maintained and calibrated, because bad measurements create bad alarms.
- Alarms of higher classes (for example, safety-related) are periodically tested end to end. Test intervals are defined by class.
- Repair requests for faulty alarm sources are prioritized by how often the alarm fires, since a fault that triggers hundreds of alarms a day does more harm than one that triggers one.
- Test and repair activity is recorded, with the alarm placed out of service during the work and restored afterward.

### Stage H: Monitoring and Assessment

#### Key Performance Indicators

The table lists commonly cited benchmark values from ISA-18.2 and EEMUA 191 style guidance. They are starting points. The site's own philosophy sets binding targets, and numbers should be confirmed against the licensed edition in use.

| Metric | Commonly cited target |
| --- | --- |
| Average annunciated alarms per operator position | About 6 per hour (about 1 per 10 minutes) is very likely acceptable. About 12 per hour is a maximum manageable level |
| Peak alarms in any 10-minute period | 10 or fewer |
| Share of time in flood | Under 1% of 10-minute periods exceeding 10 alarms |
| Chattering and fleeting alarms | None. Each instance is fixed promptly |
| Stale alarms | Fewer than 5 on any day |
| Priority distribution | About 80% low, 15% medium, 5% high (three-level scheme) |
| Shelved and out-of-service alarms | Counted, reviewed, with durations within limits |
| Unauthorized attribute changes | Zero |

The average rate over a period of $T$ hours for one operator position is

$$R = \frac{N_{annunciated}}{T}$$

and the daily average rate implied by 6 per hour is $6 \times 24 = 144$ alarms per day per position.

#### A Quantitative View of Alarm Load

Why do floods matter? Two simple models give intuition.

**Arrival model.** If alarms arrived independently at a constant average rate $\lambda$ per 10-minute window (a Poisson model), the probability of exceeding the flood threshold of 10 would be

$$P(N \ge 11) = 1 - \sum_{k=0}^{10} \frac{e^{-\lambda}\lambda^{k}}{k!}$$

| Average rate $\lambda$ per 10 min | $P(N \ge 11)$ in a window |
| --- | --- |
| 1 (6 per hour) | about $1\times10^{-8}$ |
| 3 (18 per hour) | about $2.9\times10^{-4}$ |
| 6 (36 per hour) | about $4.3\times10^{-2}$ |

The probabilities rise by orders of magnitude as the average rate rises, so a system running at a high average has frequent floods. In practice, real alarms are **not** independent. A single upset triggers a cascade of consequential alarms, so floods occur far more often than a Poisson model predicts [Inference: bursty arrivals are the usual cause of floods, which is why consequential-alarm analysis is valuable].

**Operator workload model.** If alarms arrive at rate $\lambda$ per minute and each takes on average $h$ minutes of operator attention, the fraction of operator time demanded by alarms alone is

$$\rho = \lambda h$$

In routine operation with $\lambda = 0.1$ per minute and $h = 2$ minutes, $\rho = 0.2$. During a flood of 12 alarms in 4 minutes, $\lambda = 3$ per minute, and even with $h = 1$ minute, $\rho = 3$. The demand exceeds the available attention by a factor of three, so alarms are necessarily ignored or handled out of order. [Inference: this is a simplified model that ignores parallel tasks and operator strategies, but it explains why flood protection and priority matter.]

#### Analysis Techniques

| Technique | Purpose |
| --- | --- |
| **Bad-actor (Pareto) analysis** | Rank tags by activation count. A small number of tags often produce a large share of all alarms [Inference: typical, but the proportion varies by site] |
| **Chattering and fleeting detection** | Find alarms that repeat or clear faster than a person can respond |
| **Flood analysis** | Identify flood periods, then study which alarms led them |
| **Stale-alarm review** | Find alarms active for a long time, usually a sign of bad configuration, a stuck condition, or an ignored alarm |
| **Event correlation / consequential analysis** | Find alarms that routinely occur together within a short window, as candidates for suppression or grouping |
| **Response analysis** | Measure acknowledgment time and time-to-clear by priority |
| **Change tracking** | Compare the live configuration to the master database |

#### KPI Analyzer Example

This standard-library script computes priority split, peak counts, floods, chattering tags, stale alarms, and top tags from an alarm event log. Flood detection uses a sliding 10-minute window evaluated on a 1-minute grid, with the start and end thresholds described above.

```python
# alarm_kpi.py (standard library only)
from __future__ import annotations

from bisect import bisect_right
from collections import Counter, defaultdict
from dataclasses import dataclass
from datetime import datetime, timedelta


@dataclass(frozen=True)
class Event:
    ts: datetime
    tag: str
    kind: str          # "ACTIVE" | "ACK" | "RTN"
    priority: int      # 1 = high, 3 = low
    position: str      # operator position


def find_floods(times, start_thr=10, end_thr=5,
                window=timedelta(minutes=10), step=timedelta(minutes=1)):
    """Flood starts when more than start_thr alarms fall in the trailing window
    and ends when fewer than end_thr do. Evaluated on a fixed time grid, so
    reported times have the grid's resolution."""
    if not times:
        return []
    floods, in_flood, start, peak = [], False, None, 0
    t, stop = times[0], times[-1] + window + step
    while t <= stop:
        n = bisect_right(times, t) - bisect_right(times, t - window)   # window is (t-window, t]
        if not in_flood and n > start_thr:
            in_flood, start, peak = True, t, n
        elif in_flood:
            peak = max(peak, n)
            if n < end_thr:
                floods.append((start, t, peak))
                in_flood = False
        t += step
    return floods


def peak_fixed_bin(times, minutes=10):
    bins = Counter(t.replace(minute=t.minute // minutes * minutes, second=0, microsecond=0)
                   for t in times)
    return max(bins.values(), default=0)


def chattering_tags(act, limit=3, span=timedelta(seconds=60)):
    per_tag = defaultdict(list)
    for e in act:                                  # act is time-sorted
        per_tag[e.tag].append(e.ts)
    return sorted(tag for tag, ts in per_tag.items()
                  if any(ts[i + limit - 1] - ts[i] <= span for i in range(len(ts) - limit + 1)))


def stale_alarms(events, as_of, limit=timedelta(hours=24)):
    active_since = {}
    for e in events:                               # events are time-sorted
        if e.kind == "ACTIVE":
            active_since[e.tag] = e.ts
        elif e.kind == "RTN":
            active_since.pop(e.tag, None)          # ACK alone does not clear an alarm
    stale = [(tag, as_of - since) for tag, since in active_since.items() if as_of - since > limit]
    return sorted(stale, key=lambda x: x[1], reverse=True)


def analyze(events, as_of):
    events = sorted(events, key=lambda e: e.ts)
    act = [e for e in events if e.kind == "ACTIVE"]
    total = len(act)
    prio = Counter(e.priority for e in act)
    print(f"Total annunciated alarms: {total}")
    print("Priority split: " + " | ".join(f"P{p} {100 * prio[p] / total:.0f}%" for p in (1, 2, 3)))

    by_pos = defaultdict(list)
    for e in act:
        by_pos[e.position].append(e.ts)
    for pos in sorted(by_pos):
        times = by_pos[pos]
        floods = find_floods(times)
        print(f"{pos}: alarms={len(times)} peak_10min={peak_fixed_bin(times)} floods={len(floods)}")
        for s, f, p in floods:
            print(f"  flood {s:%H:%M} -> {f:%H:%M} peak={p} in trailing 10 min")

    print(f"Chattering tags: {', '.join(chattering_tags(act)) or 'none'}")
    stale = stale_alarms(events, as_of)
    print("Stale (> 24 h active): " +
          (", ".join(f"{t} ({d.total_seconds() / 3600:.1f} h)" for t, d in stale) or "none"))
    print("Top tags: " + ", ".join(f"{t} x{c}" for t, c in Counter(e.tag for e in act).most_common(3)))


def demo_events():
    d = datetime(2026, 10, 4, 8, 0, 0)
    ev = []
    for on, off in [(0, 10), (25, 35), (50, 60)]:            # chattering tag
        ev.append(Event(d + timedelta(seconds=on), "LIC-301", "ACTIVE", 3, "OP1"))
        ev.append(Event(d + timedelta(seconds=off), "LIC-301", "RTN", 3, "OP1"))
    for i in range(12):                                       # 12 alarms in under 4 minutes
        pr = 1 if i == 0 else (2 if i < 4 else 3)
        ev.append(Event(d + timedelta(minutes=10, seconds=20 * i), f"FAH-5{i:02d}", "ACTIVE", pr, "OP1"))
    ev.append(Event(datetime(2026, 10, 2, 6, 0, 0), "PAH-410", "ACTIVE", 2, "OP2"))   # never clears
    return ev


if __name__ == "__main__":
    analyze(demo_events(), as_of=datetime(2026, 10, 4, 12, 0, 0))
```

**Output** (illustrative; produced by tracing the code above)

```text
Total annunciated alarms: 16
Priority split: P1 6% | P2 25% | P3 69%
OP1: alarms=15 peak_10min=12 floods=1
  flood 08:14 -> 08:23 peak=12 in trailing 10 min
OP2: alarms=1 peak_10min=1 floods=0
Chattering tags: LIC-301
Stale (> 24 h active): PAH-410 (54.0 h)
Top tags: LIC-301 x3, PAH-410 x1, FAH-500 x1
```

The 11th flood alarm actually arrives at 08:13:20, but the 1-minute evaluation grid reports the flood at the next grid point, 08:14. Fixed 10-minute bins and sliding windows can give different peaks, and a production analyzer should state which it uses.

### Stage I: Management of Change

Any change that affects what the operator sees or how the system behaves must be reviewed and authorized. This covers alarm limits, priorities, deadbands, delays, enablement, suppression logic, message text, routing, and the addition or removal of alarms.

A workable change process:

1. **Request:** a documented reason, the proposed new attribute values, and the alarms affected.
2. **Assessment:** rationalization review, impact on time available and on safety-related or environmental alarms, and training impact.
3. **Authorization:** approval by roles defined in the philosophy, with stricter approval for higher classes.
4. **Implementation and test:** change applied in a controlled way, with verification.
5. **Documentation:** master alarm database updated, change record retained.
6. **Verification after change:** monitoring confirms the effect.

**Temporary changes** (for example, an alarm placed out of service during a maintenance task) need an expiry date and an owner. Temporary changes that quietly become permanent are a common way alarm systems decay.

#### Detecting Configuration Drift

If the live system's alarm settings can be edited directly, they will eventually differ from the master database. Automated comparison finds unauthorized or undocumented changes.

```python
def find_drift(master: dict[str, dict], live: dict[str, dict],
               fields=("limit", "priority", "deadband", "on_delay_s", "class")):
    """Compare a master alarm database to a live configuration export."""
    report = []
    for tag in sorted(master):
        m, l = master[tag], live.get(tag)
        if l is None:
            report.append((tag, "MISSING_IN_LIVE", None))
            continue
        for f in fields:
            if m.get(f) != l.get(f):
                report.append((tag, f, (m.get(f), l.get(f))))
    for tag in sorted(live.keys() - master.keys()):
        report.append((tag, "NOT_IN_MASTER", None))
    return report


master = {"LAH-201": {"limit": 80.0, "priority": "High", "deadband": 2.0, "on_delay_s": 5, "class": "environmental"}}
live   = {"LAH-201": {"limit": 88.0, "priority": "High", "deadband": 2.0, "on_delay_s": 5, "class": "environmental"},
          "XAH-999": {"limit": 1.0}}

for row in find_drift(master, live):
    print(row)
```

**Output** (illustrative)

```text
('LAH-201', 'limit', (80.0, 88.0))
('XAH-999', 'NOT_IN_MASTER', None)
```

Behavior depends on how the live export is produced, so the comparison should normalize units, data types, and tag naming first.

### Stage J: Audit

Audits periodically check the entire program, not only the KPI numbers.

- **Philosophy compliance:** are new alarms rationalized, and do alarms follow the design rules?
- **System performance:** do KPIs meet targets over a representative period?
- **Change records:** do the records match what is actually configured?
- **Operational practice:** are shelving and out-of-service rules followed, and are those lists reviewed?
- **Training:** are operators trained to the current philosophy?
- **Maintenance:** are tests on higher classes performed on schedule?
- **Findings and actions:** each finding gets an owner and due date, and results feed back into the philosophy.

### Alarm System Software Architecture

An alarm system is a data pipeline with a controlled configuration. Whether in a DCS, a SCADA product, or a custom machine HMI, similar stages appear.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 290" width="860" height="290" font-family="sans-serif" font-size="13">
<title>Alarm System Data Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="860" height="290" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Alarm System Data Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="136" height="110" rx="6" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="88" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Sources</text>
<text x="88" y="108" text-anchor="middle" font-size="12" fill="#111111">sensors, PLCs,</text>
<text x="88" y="126" text-anchor="middle" font-size="12" fill="#111111">robot controllers,</text>
<text x="88" y="144" text-anchor="middle" font-size="12" fill="#111111">ROS 2 diagnostics</text>
<rect x="191" y="60" width="136" height="110" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="259" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Normalization</text>
<text x="259" y="112" text-anchor="middle" font-size="12" fill="#111111">quality, timestamp,</text>
<text x="259" y="130" text-anchor="middle" font-size="12" fill="#111111">scaling, mapping</text>
<rect x="362" y="60" width="136" height="110" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="430" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Alarm Engine</text>
<text x="430" y="108" text-anchor="middle" font-size="12" fill="#111111">limits, deadband,</text>
<text x="430" y="126" text-anchor="middle" font-size="12" fill="#111111">on-delay, state</text>
<text x="430" y="144" text-anchor="middle" font-size="12" fill="#111111">machine, gating</text>
<rect x="533" y="60" width="136" height="110" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="601" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Distribution</text>
<text x="601" y="108" text-anchor="middle" font-size="12" fill="#111111">alarm list, sound,</text>
<text x="601" y="126" text-anchor="middle" font-size="12" fill="#111111">notification,</text>
<text x="601" y="144" text-anchor="middle" font-size="12" fill="#111111">event journal</text>
<rect x="704" y="60" width="136" height="110" rx="6" fill="#f3f0ff" stroke="#6741d9" stroke-width="2" />
<text x="772" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Analytics</text>
<text x="772" y="112" text-anchor="middle" font-size="12" fill="#111111">KPIs, bad actors,</text>
<text x="772" y="130" text-anchor="middle" font-size="12" fill="#111111">floods, audit</text>
<line x1="156" y1="115" x2="191" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<line x1="327" y1="115" x2="362" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<line x1="498" y1="115" x2="533" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<line x1="669" y1="115" x2="704" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<rect x="290" y="212" width="280" height="56" rx="6" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="430" y="236" text-anchor="middle" font-weight="bold" fill="#111111">Master Alarm Database</text>
<text x="430" y="254" text-anchor="middle" font-size="12" fill="#111111">attributes under change control</text>
<line x1="430" y1="212" x2="430" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<polyline points="772,170 772,240 570,240" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#alarr)" />
<text x="780" y="206" font-size="11" fill="#111111">findings, drift</text>
</svg>

Design guidance for the software:

- **Carry quality and source timestamps** from the device through to the alarm record. An alarm decided on stale or bad-quality data is a false alarm.
- **Keep the state machine in one place.** Duplicate implementations in the PLC, HMI, and historian drift apart.
- **Keep configuration as data**, loaded from the master database, not hard-coded into logic. This makes drift detection and change control possible.
- **Record everything** in an append-only event journal: activations, acknowledgments, returns to normal, shelving, suppression, out-of-service changes, and operator setpoint and attribute changes, each with user identity.
- **Protect administrative actions.** Shelving, suppression, and attribute changes need authenticated, role-based access.
- **Decouple the alarm path from the control path.** A failure in alarm distribution must not affect control, and heavy alarm bursts must not stall data acquisition (apply back-pressure and rate limits to notification channels, not to the journal).

### Robotics and Automation Context

Robotic cells and automated machines introduce alarm sources that did not exist in classic process plants: robot controllers with large fault code catalogs, drives, vision systems, conveyors, and safety devices. The same lifecycle applies.

**Mapping device faults into the alarm model**

Robot and drive controllers often expose hundreds of error codes, many of them informational or self-clearing. Passing all of them to the operator creates floods and obscures real faults. Each code should be rationalized and routed to one of: operator alarm, advisory, maintenance notification, or event journal only.

| Cell condition | Typical treatment |
| --- | --- |
| Robot protective stop / safety stop triggered | Annunciate with a high priority and the cause. The stop itself is performed by the safety system, not by the alarm |
| Gripper did not close within time | Operator alarm, with recovery instruction and a defined hold state |
| Part-presence sensor disagrees with sequence | Alarm with a deadband in time (on-delay) to avoid transient triggering |
| Conveyor jam (motor current high, no motion) | Alarm, with downstream "starved" conditions suppressed as consequential |
| Low air pressure | Alarm, prioritized by how soon cycles will fail |
| Drive communication lost | Alarm, with equipment-dependent alarms suppressed while the source is bad quality |
| Scheduled maintenance counter reached | Advisory, not an alarm |
| Door opened during automatic mode | Alarm or event according to the risk assessment, with the safety function handled independently |

**Standard interfaces**

- **OPC UA Alarms and Conditions** (IEC 62541-9) defines condition types with states such as enabled, active, acknowledged, confirmed, suppressed, shelved, and out of service. Shelving can be timed or one-shot. These map closely onto the ISA-18.2 state model, so a controller or gateway can expose alarms to a supervisory system in a vendor-neutral way [Inference: the exact state mapping and supported features vary by server implementation].
- **ROS 2 diagnostics** use `diagnostic_msgs/DiagnosticStatus` with levels OK, WARN, ERROR, and STALE. A bridge node can map these levels into alarm conditions, but the mapping must go through rationalization (priority, on-delay, deadband), not a direct one-to-one conversion. Diagnostics published at a high rate can otherwise produce chattering at WARN/OK transitions.
- **MQTT-based edge architectures:** carry alarm state as retained, structured messages with quality and timestamp, and keep the authoritative state machine in one component rather than in every subscriber.

**Safety boundary.** Alarms inform the operator. They do not replace safeguards. Safety functions (emergency stop, safe torque off, light curtains, safety-rated speed monitoring) are designed and validated under machinery and functional-safety standards such as ISO 13849-1, IEC 62061, and ISO 10218, with their own diagnostics. IEC 61511 and related practice allow crediting an operator response to an alarm as a protection layer only under strict conditions, including independence from the initiating cause and demonstrated adequate response time. An alarm system that merely "usually works" cannot be credited as a safety barrier.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Adding alarms without rationalization | Alarm count grows, rate rises, important alarms are missed | Require rationalization and approval for every alarm |
| Alarms with no defined operator action | Operators learn to ignore them | Convert to events or advisories |
| Too many high-priority alarms | Priority loses meaning | Review priority criteria, target a pyramid distribution |
| Chattering from missing deadband or delay | Floods of repeated alarms | Deadband, on-delay, and fixing the underlying signal |
| Using on-delay to hide a real problem | Detection delayed beyond the time available | Check delays against $t_{avail}$ |
| Suppression logic that fails open or silently | Real alarms hidden | Fail visible when the state signal is bad, and list what is suppressed |
| Permanent shelving as a workaround | Alarm effectively removed without review | Time limits, handover reporting, repair tracking |
| Treating alarms as safety functions | Hazard protection depends on a non-safety system | Independent SIS and documented layers of protection |
| Uncontrolled direct edits to live alarm settings | Configuration drifts from design | Role-based access, MOC, automated drift checks |
| Ignoring data quality | False alarms from bad or stale data | Quality gating and bad-quality alarms handled separately |
| Counting only averages | Floods are hidden by calm periods | Report peak rates, flood periods, and time in flood |
| Passing all device fault codes to the operator | Floods from robots and drives | Rationalize and route each code |
| Alarm audio with equal urgency for all priorities | Habituation | Distinct, priority-based annunciation |
| Not measuring after changes | Improvements and regressions unseen | Baseline and post-change KPI comparison |

### Alarm Management Checklist

- An alarm philosophy exists, is approved, and defines priority, classes, targets, and roles.
- Every alarm is rationalized with consequence, operator action, time to respond, priority, and class.
- Alarm limits are checked against the time available for the operator to respond.
- Deadband, on-delay, and filtering are set by documented rules and justified by data.
- Suppression, state-based logic, and flood handling are designed, tested, and fail visible.
- Priority distribution is a pyramid, and high priority is rare and meaningful.
- The alarm HMI shows required fields, uses non-color-only coding, and provides alarm help.
- Shelving and out-of-service are authorized, time-limited, recorded, and reviewed at handover.
- Alarm data carries quality and source timestamps, and events are journaled with user identity.
- KPIs (rate, peaks, floods, chattering, stale, priority split) are measured and reviewed regularly.
- Bad actors and flood causes are analyzed and fixed at the source.
- A master alarm database exists, with automated drift detection against the live system.
- All alarm changes follow management of change, with temporary changes expiring.
- Higher-class alarms are periodically tested end to end.
- Safety functions are independent of the alarm system and validated separately.
- Audits are performed periodically, and findings feed back into the philosophy.

**Conclusion**

ISA-18.2 treats the alarm system as a lifecycle-managed engineering asset. A philosophy sets the rules, rationalization ensures each alarm earns its place, detailed design gives operators usable information in the time available, and monitoring, change management, and audit prevent decay. The central quantities are measurable: alarm rate, peaks, floods, chattering, stale alarms, priority distribution, and configuration drift. In software terms, this means a single authoritative state machine, configuration held as controlled data, quality-aware inputs, a complete event journal, and automated analytics. In robotic and automated systems, the same discipline applies to the flood of device-level fault codes, which must be rationalized and routed before reaching the operator. The alarm system supports the operator but does not replace independent safety functions.

**Related Topics**

- Alarm rationalization workshops and consequence-severity matrix design
- ISA-TR18.2 technical reports on enhanced and advanced alarm methods
- EEMUA 191 benchmarking and operator-capacity models
- Alarm flood analysis and sequence-pattern mining of alarm logs
- State-based alarming and operating-mode logic design
- OPC UA Alarms and Conditions information model and server implementation
- Mapping ROS 2 diagnostics and robot fault codes into operator alarm models
- High-performance HMI design (ISA-101) and alarm display layouts
- Layers of protection analysis and the limits of crediting operator response
- Functional safety lifecycle (IEC 61508, IEC 61511) and independent safety systems
- Event journaling, audit trails, and electronic records for alarm data
- Management of change workflows and master alarm database tooling
- Alarm management for batch and discrete manufacturing
- Machine-learning-assisted alarm analytics and anomaly detection