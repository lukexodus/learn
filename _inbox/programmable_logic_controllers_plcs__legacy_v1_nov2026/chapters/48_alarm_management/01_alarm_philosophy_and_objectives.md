## Alarm Philosophy and Objectives


### Overview

An **alarm** is an audible and/or visible means of indicating to the operator an equipment malfunction, process deviation, or abnormal condition requiring a timely response. An **alarm philosophy** is the governing document of an alarm management program: it defines the principles, definitions, roles, rules, and performance targets that every alarm in a PLC/SCADA/DCS system must follow. The philosophy turns alarm design from an individual, ad hoc decision into a consistent, auditable engineering practice.

The central premise is that an alarm is not a generic notification. It is a request for human action. If an alarm does not require an operator response, it does not belong in the alarm system and should be handled as an event, a status indication, a log entry, or a maintenance notification.

**Terminology refresher**

- **PLC (Programmable Logic Controller):** a ruggedized controller that executes control logic in a repeating scan cycle (read inputs, execute logic, write outputs). Alarm conditions are commonly detected in PLC logic or in the SCADA/HMI layer.
- **SCADA (Supervisory Control and Data Acquisition):** the supervisory layer that presents process data, alarms, and trends to operators and archives them in a historian.
- **ISA-18.2 / IEC 62682:** the principal standards for the management of alarm systems in the process industries. ISA-18.2 (2016 edition) and IEC 62682 (2014) describe an alarm management lifecycle and its required work processes. Edition details should be verified for your project.
- **EEMUA 191:** a widely used industry guide from the Engineering Equipment and Materials Users Association describing alarm system design, management, and procurement, including benchmark performance figures.
- **Rationalization:** the structured review of each potential alarm to confirm it is justified, and to document its priority, setpoint, consequence, expected operator action, and allowable response time.
- **Operator:** the person who monitors the process and takes action in response to alarms from a control room or console.

**Key Points**

- The alarm philosophy is the foundation document of the alarm management lifecycle. It sets the rules against which design, rationalization, implementation, and audit are measured.
- Every alarm must be relevant, unique, timely, prioritized, understandable, diagnostic, advisory, and focused on a defined operator action.
- The objective is not to minimize the alarm count at any cost. It is to ensure that the operator can detect, understand, and respond to each alarm that matters, within the time available.
- Performance targets (such as alarm rates per operator and the share of time in flood) turn the philosophy into measurable commitments.
- An alarm system should never be treated as a substitute for good process design, adequate control, or independent safety layers.

### Why Alarm Philosophy Matters

Modern PLC and SCADA systems make adding an alarm nearly free. A single checkbox on a tag, or one additional rung of logic, creates a new alarm. Without governing rules, alarm counts grow over time, a condition often called alarm proliferation. The results are well documented in industry experience:

- **Alarm floods:** many alarms in a short period, exceeding the operator's ability to process them.
- **Nuisance alarms:** alarms that annunciate frequently but do not require action (chattering, stale, or repeating alarms).
- **Alarm fatigue and normalization of deviance:** operators learn to ignore or reflexively acknowledge alarms, which reduces the chance that a critical alarm receives attention.
- **Hidden defects:** poor setpoints, missing deadbands, and unmanaged suppression conceal real problems.
- **Investigations:** incident investigations in the process industries have repeatedly identified alarm overload or poor alarm design as a contributing factor. The exact contribution varies by incident and should be assessed case by case.

A philosophy document prevents these outcomes by setting a consistent, documented definition of what an alarm is and when one is allowed to exist.

### Core Objectives of an Alarm System

| Objective | Description | Example Design Implication |
| --- | --- | --- |
| Support safe operation | Alert the operator to conditions that could lead to harm to people, the environment, or equipment | Highest priority reserved for conditions with severe consequence and short response time |
| Support product, quality, and regulatory compliance | Alert the operator to deviations affecting quality or permits | Alarm on effluent turbidity before a permit limit is exceeded |
| Support asset protection and economics | Alert to conditions that cause equipment damage or production loss | Alarm on high bearing temperature before trip |
| Be actionable | Every alarm requires a defined, specific operator response | Alarm text and help include the expected action |
| Be timely | Alarm annunciates early enough for the operator to respond effectively | Setpoint placed so that response time exceeds the time-to-consequence |
| Be manageable | Number of alarms stays within operator capacity | Rate and flood targets in the philosophy |
| Be consistent | Similar conditions are treated alike across units and sites | Standard priority matrix, naming, and presentation |
| Be maintainable | Changes are controlled, documented, and reviewed | Management of change process for alarm configuration |

### Attributes of a Good Alarm

ISA-18.2 and related guidance describe a good alarm as having the following characteristics:

| Attribute | Meaning |
| --- | --- |
| Relevant | The alarm is not spurious or of low value; it applies to the current operating state |
| Unique | The alarm does not duplicate another alarm for the same condition |
| Timely | The alarm comes early enough for action, but not so early that it is unactionable |
| Prioritized | Priority reflects the consequence and urgency, so the operator knows which to handle first |
| Understandable | Alarm message text is clear, specific, and unambiguous |
| Diagnostic | The alarm identifies the problem or its source |
| Advisory | The alarm indicates what action is required |
| Focused | The alarm draws attention to the most important issues, not to routine information |

### Alarm Versus Other Notification Types

Many alarm problems begin when other kinds of information are presented as alarms. The philosophy should define the classification rules explicitly.

| Information Type | Requires Timely Operator Action? | Appropriate Presentation |
| --- | --- | --- |
| Alarm | Yes | Annunciated through the alarm system with acknowledgment and priority |
| Event | No | Event log or journal; no annunciation |
| Status or indication | No | Display element or lamp; trend |
| Operator prompt or message | Sometimes (procedural) | Prompt or message line, not the alarm list |
| Maintenance alert | Action by maintenance, not by operator in the short term | Maintenance or asset management system |
| Safety system trip indication | Yes, to respond and recover | Dedicated annunciation, usually also in the alarm system for visibility |

**Test for an alarm.** A candidate alarm is justified when all of the following are true:

1. The operator can and should do something about it.
2. There is a defined consequence if the operator does nothing.
3. The operator has enough time to respond before the consequence occurs.
4. No other alarm already alerts the operator to the same condition and action.

If any answer is no, reconsider whether the item should be an alarm.

### Alarm System Management Lifecycle

ISA-18.2 describes a lifecycle with defined stages, from philosophy through ongoing audit and improvement. The philosophy is the starting point and the reference throughout.

```mermaid
flowchart TD
    A["Philosophy: principles, priorities, targets"] --> B["Identification: potential alarms from HAZOP, P&IDs, incidents"]
    B --> C["Rationalization: justify, set limit, priority, class, response"]
    C --> D["Detailed design: HMI, logic, suppression, text"]
    D --> E["Implementation: configure, test, train"]
    E --> F["Operation: use, acknowledge, respond"]
    F --> G["Maintenance: test, repair, out-of-service control"]
    G --> H["Monitoring and assessment: KPIs and reports"]
    H --> I["Management of change: controlled changes"]
    I --> J["Audit: periodic review and benchmarking"]
    J --> A
    H --> C
    F --> H
```

**Key Points**

- The lifecycle is a loop. Monitoring and audit feed improvements back into rationalization and philosophy updates.
- Management of change applies to every alarm modification, whether configured in the PLC, SCADA, or HMI.
- The philosophy itself is a controlled document that is revised when audits show gaps, when standards change, or when the process changes substantially.

### Contents of an Alarm Philosophy Document

A complete philosophy typically covers the following sections. Individual organizations adapt the scope to their processes and regulatory context.

| Section | Typical Content |
| --- | --- |
| Purpose and scope | Systems, units, and alarm types covered; relationship to safety systems |
| Definitions | Alarm, event, alert, shelving, suppression, out-of-service, nuisance alarm, flood, and others |
| Roles and responsibilities | Who owns the philosophy, approves changes, rationalizes alarms, and reviews performance |
| Alarm design principles | Alarm test, attributes, one-condition-one-alarm rules |
| Alarm classification | Classes such as safety, environmental, quality, and asset; used to drive testing and training |
| Prioritization method | Consequence severity and response time matrix, number of levels, target distribution |
| Setpoint and limit rules | Rules for setting trip points, deadbands, time delays, and filtering |
| Alarm text and presentation | Naming, message format, color, sound, and flashing rules |
| Suppression and shelving | Types of suppression, authorization, time limits, and documentation |
| Dynamic alarming | State-based and mode-based alarm handling |
| Alarm response information | Standards for consequence, corrective action, and help text |
| Implementation and testing | Test requirements by class, commissioning, and training |
| Performance monitoring | KPIs, targets, reporting frequency, and escalation |
| Management of change | Approval flow, documentation, and audit trail for changes |
| Audit and benchmarking | Frequency and scope of audits |

### Prioritization

Prioritization lets the operator decide which alarm to address first when several are active. A typical method assigns priority from the **severity of consequence** if the operator does not respond and the **time available** to respond before the consequence develops.

**Example prioritization matrix (illustrative)**

| Consequence Severity | Response Time: Under 5 min | Response Time: 5 to 15 min | Response Time: Over 15 min |
| --- | --- | --- | --- |
| Severe (serious injury, major environmental release, major loss) | Critical | Critical | High |
| Major (minor injury, reportable release, significant loss) | Critical | High | Medium |
| Moderate (contained release, quality loss, moderate loss) | High | Medium | Low |
| Minor (little effect, small loss) | Medium | Low | Low |

The matrix is an example. Real matrices are tailored to the organization's risk criteria, and the thresholds for "severe" and "major" should be tied to the company's corporate risk matrix.

**Priority distribution target.** Guidance such as EEMUA 191 has historically cited a target pattern in which the large majority of alarms are low or medium priority and only a small share are the highest priority. A commonly quoted example is roughly 5 percent high, 15 percent medium, and 80 percent low in a three-priority system, but exact numbers vary by publication and process, and should be treated as an indicative starting point rather than a rule.

**Key Points**

- Fewer priority levels are easier for operators to learn. Three or four levels are common. A separate non-prioritized "advisory" or "journal" level is sometimes used for informational items.
- Priority is not the same as importance of equipment. It is the combination of consequence and urgency of response.
- If most alarms are marked as the highest priority, priority loses meaning.

### Alarm Classification

Classification groups alarms by the type of consequence. It supports different handling rules (testing frequency, training, change approval).

| Class | Typical Consequence Basis | Typical Handling Differences |
| --- | --- | --- |
| Safety-critical | Harm to people, major fire or explosion potential | Stricter testing, tighter change control, regular training, documented response |
| Environmental | Permit violation, release | Documented testing, regulatory reporting links |
| Quality | Product off-specification | Process review, batch record relationship |
| Asset or production | Equipment damage, throughput loss | Standard testing and review |
| Information-only | None immediate | Often handled outside the alarm system |

Where a class applies to alarms that depend on a safety instrumented function (SIF), the relationship to the functional safety standards (IEC 61511 and IEC 61508) should be documented. An alarm should not be counted as an independent protection layer unless the full criteria for independent protection layers are met, including operator response reliability, response time, and independence from the initiating cause.

### Operator Capacity and Performance Targets

The philosophy turns the objective of "manageable" into measurable targets. EEMUA 191 and ISA-18.2 related guidance describe commonly used metrics.

| Metric | Commonly Cited Guidance (Indicative) | Notes |
| --- | --- | --- |
| Average alarm rate per operator position, steady state | About 1 alarm per 10 minutes is often described as "manageable"; about 2 per 10 minutes as "maximum manageable" | Per EEMUA 191 style benchmarks. Values should be verified against current publications |
| Peak alarm rate in 10 minutes | Often targeted at 10 or fewer | Floods are usually defined as more than 10 alarms in 10 minutes |
| Percentage of time in flood | Often targeted at under 1 percent | Measured over a reporting period |
| Standing (stale) alarms | Often targeted at fewer than 5 at any time | Alarms active for more than 24 hours are a common definition of stale |
| Top 5 most frequent alarms | Often targeted to contribute under about 20 to 50 percent of total alarms, depending on maturity | Identifies nuisance alarms for action |
| Chattering and repeating alarms | Targeted at near zero | Often defined as repeated activation within a short window |
| Priority distribution | See prioritization section | Checks that priorities are meaningful |
| Annunciation, rate by priority | Fewer high-priority alarms per period | Allows time for adequate response |

These figures are indicative benchmarks. Organizations define their own targets in the philosophy and justify them against operator workload, process type, and staffing.

**Alarm rate calculation.** For an operator position with $N$ alarms annunciated over a reporting period of $T$ minutes, the average alarm rate per 10 minutes is:

$$R_{10} = \frac{N}{T} \times 10$$

**Example.** A console records 1,440 alarms in a 24-hour day (1,440 minutes):

$$R_{10} = \frac{1440}{1440} \times 10 = 10\ \text{alarms per 10 min}$$

That is far above a "manageable" average of about 1 per 10 minutes, and indicates a system needing rationalization.

**Operator workload estimate.** If an alarm requires on average $t_r$ minutes of operator attention, the fraction of operator time consumed by alarms is approximately:

$$U = \frac{R_{10}}{10} \times t_r$$

For $R_{10} = 1$ and $t_r = 2$ minutes, $U = 0.2$ (20 percent of the operator's time). At $R_{10} = 10$, the demand would be 200 percent of available time, which is impossible, so alarms must be ignored or delayed. This simple model ignores other duties and the added cost of interruptions, so it understates real workload.

**Time-in-flood calculation.** The percentage of time in flood over a period is:

$$F\% = \frac{T_{flood}}{T_{total}} \times 100$$

where $T_{flood}$ is the total time during which more than the defined number of alarms occurred in a rolling 10-minute window.

### Setpoint, Deadband, and Delay Rules

The philosophy should set rules for alarm limits so that alarms are neither too early (nuisance) nor too late (no time to respond).

| Rule | Description |
| --- | --- |
| Place the setpoint with response time in mind | Margin between alarm limit and consequence limit must provide enough time for operator action |
| Set deadband (hysteresis) | Prevents chattering around the limit. Often a percentage of the instrument span, tuned to noise |
| Use on-delay (time delay) | Filters brief excursions. Delay must be short compared to response time |
| Use off-delay as appropriate | Prevents rapid return-to-normal and re-alarm cycles |
| Filter noisy signals | Use signal filtering or rate-of-change limits appropriately |
| Avoid alarming on bad data separately | Instrument failure should produce one clear alarm, not many dependent alarms |
| Use consistent limit naming | High-high, high, low, low-low used consistently |

**Time margin check.** For an alarm to be useful, the available response time must exceed the sum of detection delay, operator reaction and diagnosis time, and action time:

$$t_{available} \ge t_{delay} + t_{detect} + t_{diagnose} + t_{act}$$

where $t_{available}$ is the time from alarm annunciation until the consequence occurs.

**Example.** A tank is filling at a rate that will raise the level from the high alarm limit to the overflow point in 12 minutes. The alarm on-delay is 5 s, the operator typically notices in 1 min, needs 3 min to diagnose, and 4 min to complete the action (such as closing a valve and starting transfer). The total needed is about $0.083 + 1 + 3 + 4 \approx 8.1$ min, which is less than 12 min, so the placement is adequate with about 3.9 min of margin. If the margin were negative, the alarm would need to be set earlier or the action automated.

### Dynamic and State-Based Alarming

A single static alarm configuration cannot fit all operating states. A pump that is stopped should not produce a "low flow" alarm. The philosophy should address dynamic alarm handling, in which alarm attributes or the alarm's enablement change with process state.

**Techniques**

- **State-based suppression:** automatically suppress alarms that are expected or meaningless in a specific state, such as low flow alarms on an equipment item that is shut down.
- **Mode-dependent limits:** use different limits for startup, normal, and shutdown modes.
- **Grouping and first-out:** show the initiating alarm for a cascade (first-out) and suppress consequential alarms.
- **Consequential alarm suppression:** suppress alarms that are direct results of an already-active higher-level alarm.

Dynamic suppression must be designed carefully. It must never hide a condition that the operator needs to see, and its logic must be tested like any other safety-relevant logic.

### Suppression, Shelving, and Out-of-Service

Operators and engineers sometimes need to remove alarms temporarily. The philosophy must control this because uncontrolled suppression is a major hazard.

| Type | Initiated By | Typical Use | Control Requirements |
| --- | --- | --- | --- |
| Shelving | Operator | Temporarily hide a nuisance alarm while awaiting repair | Time-limited with automatic return; reason recorded; visible shelved list |
| Suppression by design | Engineer (logic) | Automatic suppression based on process state | Documented in rationalization; tested; reviewed |
| Out-of-service | Maintenance or engineer with approval | Alarm disabled because equipment is removed, faulty, or under maintenance | Written authorization; tracked list; return-to-service verification; periodic review |

**Key Points**

- Every suppressed alarm should be visible in a list that supervisors review.
- Shelving should have a maximum duration and a log of who shelved it and why.
- Out-of-service status should require a work order or management of change reference, with a documented reinstatement plan.
- An alarm that is repeatedly shelved is a signal that the alarm design should be corrected.

### Alarm Response Information

Each rationalized alarm should carry the information the operator needs, recorded in a master alarm database. A minimal set is listed below.

| Field | Description |
| --- | --- |
| Tag and alarm identifier | Unique identifier and standard naming |
| Alarm text | Short, clear message using the project text standard |
| Setpoint, units, and deadband | Trip point and return behavior |
| Priority and class | From the prioritization matrix |
| Cause | Probable causes |
| Consequence | What happens if no action is taken |
| Corrective action | What the operator should do |
| Response time | Maximum allowable response time |
| Related displays and procedures | Where to find supporting information |
| Alarm owner | Responsible engineer or department |
| Validation status and test requirements | Whether and how the alarm is tested |
| Revision history | Controlled change record |

### Rationalization Process

Rationalization applies the philosophy to every candidate alarm.

```mermaid
flowchart TD
    A["Candidate alarm"] --> B{"Requires operator action?"}
    B -- "No" --> C["Reclassify as event, indication, or maintenance alert"]
    B -- "Yes" --> D{"Duplicate of an existing alarm?"}
    D -- "Yes" --> E["Remove duplicate or merge"]
    D -- "No" --> F{"Operator has time to respond?"}
    F -- "No" --> G["Move limit earlier, automate response, or redesign"]
    F -- "Yes" --> H["Set limit, deadband, delay"]
    H --> I["Assign priority and class from matrix"]
    I --> J["Document cause, consequence, action, response time"]
    J --> K["Approve and enter in master alarm database"]
```

**Practical inputs to rationalization**

- Piping and instrumentation diagrams (P&IDs) and process descriptions.
- Hazard and operability studies (HAZOP) and layers-of-protection analysis (LOPA), which identify alarms credited as risk reduction.
- Operating procedures and operator experience.
- Historical alarm and event data to find the frequent and stale alarms.
- Incident and near-miss reports.

### Example: Alarm Logic with Deadband, Delay, and Shelving in a PLC

The following illustrative IEC 61131-3 Structured Text function block implements a high-limit alarm following the philosophy: it uses a deadband, an on-delay, a latched unacknowledged state, a time-limited shelve, an out-of-service input, and a state-based suppression input. Timer, edge, and `TIME` behavior vary by platform, and this pattern should be adapted and tested before use in a real system.

```pascal
FUNCTION_BLOCK FB_AlarmHigh
VAR_INPUT
    PV          : REAL;        // Process value (engineering units)
    PVBad       : BOOL;        // TRUE when signal quality is bad
    SP_High     : REAL;        // High alarm limit
    Deadband    : REAL;        // Hysteresis to clear the alarm
    OnDelay     : TIME := T#3s;
    OffDelay    : TIME := T#2s;
    Ack         : BOOL;        // Operator acknowledge command
    ShelveReq   : BOOL;        // Operator shelve request
    ShelveMax   : TIME := T#1h;
    OutOfSvc    : BOOL;        // Controlled out-of-service flag
    StateSuppr  : BOOL;        // Design suppression (e.g., equipment not running)
END_VAR
VAR_OUTPUT
    AlarmActive   : BOOL;      // Condition currently in alarm (after delays)
    Annunciate    : BOOL;      // Alarm presented to operator
    Unacked       : BOOL;      // Alarm active and not yet acknowledged
    Shelved       : BOOL;
    Suppressed    : BOOL;      // Any suppression or out-of-service in effect
END_VAR
VAR
    Cond        : BOOL;        // Raw condition with hysteresis
    tOn         : TON;
    tOff        : TON;
    tShelf      : TON;
    rShelve     : R_TRIG;
    rAck        : R_TRIG;
    PrevActive  : BOOL;
END_VAR

// 1) Raw condition with hysteresis; bad data does not create a process alarm
IF NOT PVBad THEN
    IF PV >= SP_High THEN
        Cond := TRUE;
    ELSIF PV <= (SP_High - Deadband) THEN
        Cond := FALSE;
    END_IF;
END_IF;

// 2) On-delay to filter spikes; off-delay to avoid rapid re-alarm
tOn(IN := Cond, PT := OnDelay);
tOff(IN := NOT Cond, PT := OffDelay);
IF tOn.Q THEN
    AlarmActive := TRUE;
ELSIF tOff.Q THEN
    AlarmActive := FALSE;
END_IF;

// 3) Shelving: operator request starts a limited-duration shelve
rShelve(CLK := ShelveReq);
IF rShelve.Q THEN
    Shelved := TRUE;
END_IF;
tShelf(IN := Shelved, PT := ShelveMax);
IF tShelf.Q OR (NOT AlarmActive AND NOT ShelveReq) THEN
    Shelved := FALSE;   // Auto-return on timeout or after the condition clears
END_IF;

// 4) Suppression summary (out-of-service, design suppression, shelve)
Suppressed := OutOfSvc OR StateSuppr OR Shelved;

// 5) Annunciation and acknowledgment
Annunciate := AlarmActive AND NOT Suppressed;
rAck(CLK := Ack);
IF Annunciate AND NOT PrevActive THEN
    Unacked := TRUE;        // New alarm requires acknowledgment
END_IF;
IF rAck.Q THEN
    Unacked := FALSE;
END_IF;
IF NOT Annunciate THEN
    Unacked := FALSE;
END_IF;
PrevActive := Annunciate;
END_FUNCTION_BLOCK
```

**Output**

An illustrative sequence with `SP_High = 80.0`, `Deadband = 2.0`, `OnDelay = 3 s`, `OffDelay = 2 s`, no suppression, and no shelving:

| Time (s) | PV | Cond | AlarmActive | Annunciate | Unacked | Comment |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 75.0 | 0 | 0 | 0 | 0 | Normal |
| 1 | 81.0 | 1 | 0 | 0 | 0 | Above limit, on-delay running |
| 4 | 81.5 | 1 | 1 | 1 | 1 | On-delay expired; alarm annunciated |
| 6 | 81.5 | 1 | 1 | 1 | 0 | Operator acknowledges |
| 10 | 79.0 | 1 | 1 | 1 | 0 | Below limit but above clear threshold (78.0); deadband holds |
| 12 | 77.5 | 0 | 1 | 1 | 0 | Cleared condition; off-delay running |
| 14 | 77.5 | 0 | 0 | 0 | 0 | Off-delay expired; alarm cleared |

Brief excursions shorter than the on-delay (for example, a 2 s spike to 82.0) do not annunciate, which reduces nuisance alarms.

**Notes on the pattern**

- A bad-quality signal (`PVBad`) should have its own instrument-fault alarm, handled separately, so that a failed transmitter produces one clear alarm instead of a spurious process alarm.
- The shelving logic here is simplified. A production design records the user, reason, and time in an audit trail and shows shelved alarms in a dedicated list.
- Acknowledgment behavior (for example, whether return-to-normal also requires acknowledgment) is a philosophy decision, and should follow the project standard.

### Example: Alarm Rate Analysis Script

An illustrative Python script computing the key performance indicators from an exported alarm log, to check results against the philosophy's targets. Column names are assumed.

```python
import pandas as pd

# Assumed columns: timestamp (UTC), tag, priority, event ("ACTIVE" for alarm activation)
df = pd.read_csv("alarm_log.csv", parse_dates=["timestamp"])
act = df[df["event"] == "ACTIVE"].copy().sort_values("timestamp")

days = (act["timestamp"].max() - act["timestamp"].min()).total_seconds() / 86400
total = len(act)
avg_per_10min = total / (days * 24 * 6)
print(f"Total activations: {total}")
print(f"Average alarms per 10 min: {avg_per_10min:.2f}")

# Rolling 10-minute count for flood detection
act = act.set_index("timestamp")
act["one"] = 1
roll = act["one"].rolling("10min").sum()
flood_threshold = 10
in_flood = roll > flood_threshold

# Approximate flood time as the total span covered by flood samples (simplified)
flood_minutes = 0.0
prev_t, prev_f = None, False
for t, f in in_flood.items():
    if prev_t is not None and prev_f:
        flood_minutes += (t - prev_t).total_seconds() / 60.0
    prev_t, prev_f = t, f
total_minutes = days * 24 * 60
print(f"Approx. time in flood: {100 * flood_minutes / total_minutes:.2f}%")

# Top 5 most frequent alarms and their share of the total
top5 = act["tag"].value_counts().head(5)
print("Top 5 alarms:")
print(top5)
print(f"Top 5 share of total: {100 * top5.sum() / total:.1f}%")

# Priority distribution
dist = act["priority"].value_counts(normalize=True) * 100
print("Priority distribution (%):")
print(dist.round(1))
```

**Output**

An illustrative result for a one-week export (values are examples):

```plaintext
Total activations: 5880
Average alarms per 10 min: 5.83
Approx. time in flood: 6.40%
Top 5 alarms:
FIC-101.HI      912
LAH-205.HI      640
PAH-310.HI      488
TAH-412.HI      301
FAL-118.LO      255
Top 5 share of total: 40.8%
Priority distribution (%):
Low         52.3
Medium      31.7
High        16.0
```

This pattern would indicate an overloaded system: the average rate and flood time exceed typical targets, the top 5 alarms are a large share of the load, and the priority distribution is skewed toward high priority. The next step would be to rationalize the top alarms first, since reducing a few chronic alarms often yields the largest improvement.

### Alarm Presentation Principles

The philosophy usually includes presentation rules so that operators can recognize alarm priority and state at a glance.

| Principle | Guidance |
| --- | --- |
| Consistent color and shape coding | Color should indicate priority and be used for alarms only, so normal graphics are not saturated with alarm colors. A redundant cue (shape, text, or position) should support color so that color-vision deficiency does not remove information |
| Restrained use of sound | Different tones by priority; avoid constant loud sounds; provide for silence with acknowledgment |
| Flashing only where needed | Flashing for unacknowledged alarms, and often only for the highest priorities |
| Alarm list design | Sort by time and priority, filter by area, show state (active, acknowledged, returned), and show shelved and suppressed lists |
| Alarm summary and navigation | Provide direct navigation from an alarm to the relevant display |
| Text standards | Include tag, condition, and value; use consistent abbreviations; keep messages short |
| Acknowledgment rules | Define what acknowledgment means and who can do it |

Presentation guidance is aligned with HMI standards such as ISA-101 and, for pipelines, API RP 1165.

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Alarm philosophy owner (often control systems or operations engineering lead) | Maintain and approve the philosophy; resolve conflicts |
| Operations management | Support targets; ensure operator time for review work |
| Operators | Provide feedback; follow response procedures; report nuisance alarms |
| Process and control engineers | Rationalize, configure, and test alarms |
| Safety/risk specialists | Link alarms to hazard analysis and protection layers |
| Maintenance | Repair field causes; manage out-of-service alarms |
| Management of change reviewer | Approve alarm changes |
| Auditor | Independent review of performance and compliance with the philosophy |

### Management of Change and Auditing

All alarm changes (new alarms, setpoints, priorities, suppression logic, and deletions) should follow a controlled workflow.

1. A requester documents the change, reason, and expected effect.
2. The change is reviewed against the philosophy (alarm test, priority matrix, rules).
3. Approval is obtained from the designated authority.
4. The change is implemented in a test environment where practical, then validated.
5. The master alarm database, documentation, and operator training are updated.
6. The change is recorded in an audit trail and verified at the next review.

**Periodic audit.** Audits compare the configured system with the master alarm database, verify that the philosophy is followed, check KPIs, review shelved and out-of-service lists, and update targets. Audit frequency is a philosophy decision; annual audits plus regular monthly KPI reporting are a common pattern.

### Alarm Management Maturity

Many organizations assess alarm management maturity to plan improvements.

| Stage | Typical Characteristics |
| --- | --- |
| Overloaded | Frequent floods; many nuisance alarms; no philosophy or one that is ignored |
| Reactive | Some tuning after incidents; informal rules; limited metrics |
| Stable | Philosophy exists; KPIs reported; rationalization underway |
| Robust | Rationalized alarms; controlled changes; dynamic alarming where appropriate |
| Predictive | Continuous monitoring; operator feedback loops; use of analytics to anticipate problems |

EEMUA 191 historically characterizes these levels as overloaded, reactive, stable, robust, and predictive. Each stage assumes the previous stage's practices are in place.

### Sector Considerations

| Sector | Philosophy Emphasis |
| --- | --- |
| Water and wastewater | Overflow and loss-of-disinfection priorities; communication loss at unattended sites; on-call notification and escalation; compliance relevance |
| Oil and gas, pipelines | Leak and pressure alarms with short response times; control room management rules (for example, in US pipeline regulation, alarm management programs are required for control rooms); shift handover and alarm review expectations |
| Power generation and distribution | Large event volume with strict distinction between alarms and sequence-of-events records; priority for protection operations and loss of station supervision |
| Chemical, refining, and manufacturing | Strong linkage to HAZOP and LOPA; batch-phase-dependent alarming; regulated record keeping |
| Pharmaceutical and regulated manufacturing | Alarms that affect product quality and records; audit trail and electronic signature requirements |

Remote or unattended sites often require notification outside the control room, such as paging, SMS, or call-out. The philosophy should define escalation rules (who is notified, in what order, and with what timeouts), and make clear that remote notification is not a substitute for a defined response procedure.

### Common Pitfalls

- Treating every abnormal condition as an alarm, including events and status changes.
- Adding alarms during projects without applying the alarm test or documenting a response.
- Setting most alarms at the highest priority, so that priority carries no information.
- Using alarm limits copied from trip or design limits with no time margin for operator response.
- Omitting deadbands and delays, which causes chattering and repeat alarms.
- Allowing uncontrolled suppression, with alarms disabled and never returned to service.
- Creating multiple alarms for the same cause with no first-out or consequential suppression.
- Writing the philosophy once and never updating it, or failing to enforce it in project design.
- Crediting operator response to an alarm as risk reduction without verifying response time and reliability.
- Judging performance only by alarm count and ignoring flood events, standing alarms, and the quality of the operator response.
- Modifying alarm configuration in the PLC or HMI without updating the master alarm database.

### Alarm Philosophy Checklist

- Scope, definitions, and relationship to safety systems are documented.
- The alarm test (action, consequence, time, uniqueness) is stated and applied.
- A prioritization method with defined consequence severities and response times is established.
- Classification and handling rules by class are defined.
- Setpoint, deadband, and delay rules are specified.
- Alarm text, color, sound, and navigation standards are defined.
- Suppression, shelving, and out-of-service rules include authorization, time limits, and visibility.
- Dynamic alarming rules and testing requirements are included.
- Performance KPIs, targets, and reporting frequency are set.
- Roles, management of change, and audit procedures are assigned.
- Operators are trained on the philosophy and on how to provide alarm feedback.
- The master alarm database holds the required response information for each alarm.

**Conclusion**

An alarm philosophy defines what an alarm is, what it is for, and how it must be designed, presented, managed, and measured. Its objectives are consistent: every alarm should demand a specific operator action, arrive with enough time to act, carry a meaningful priority, and be few enough that the operator can respond to all of them. By establishing a clear alarm test, a consequence and urgency based priority scheme, rules for limits, deadbands, delays, and suppression, and measurable performance targets, the philosophy keeps the PLC and SCADA alarm system from degrading into noise as the plant grows. It is a living document, tied to the alarm lifecycle through rationalization, monitoring, management of change, and audit. The numeric benchmarks and code examples here are indicative, and exact targets, behavior, and regulatory requirements vary by organization, platform, and jurisdiction.

**Related Topics**

- ISA-18.2 and IEC 62682 alarm management lifecycle in depth
- Alarm rationalization workshops and master alarm database design
- Alarm KPIs, benchmarking, and reporting with EEMUA 191 metrics
- Dynamic and state-based alarming techniques
- Alarm flood analysis and first-out design
- Shelving, suppression, and out-of-service control procedures
- HMI design for alarms (ISA-101, API RP 1165)
- HAZOP, LOPA, and the role of alarms as protection layers
- Functional safety (IEC 61511) and alarm interfaces to safety systems
- Alarm audit trails and management of change records
- Remote alarm notification and escalation design