## Alarm Priority and Classification

### Overview

Alarm priority and alarm classification are the two attributes that determine how an alarm is ranked, presented, handled, tested, and governed. An **alarm** (as defined by ISA-18.2 and IEC 62682) is an audible or visible means of indicating to the operator an equipment malfunction, process deviation, or abnormal condition requiring a timely response.

- **Priority** answers the question: *"Which alarm should the operator deal with first?"* It is a ranking driven by consequence severity and the time available to respond.
- **Classification** answers the question: *"What rules govern this alarm?"* It groups alarms with similar requirements for training, testing, change authorization, documentation, and monitoring.

In a PLC-based control system, both attributes are stored as configuration data attached to every alarm point. They drive annunciation behavior (colors, sounds, sorting), shelving permissions, reporting, and audit. This reference covers the theory, the prioritization method, class design, PLC data structures, Structured Text implementation, and performance metrics.

### Foundational Concepts

- **Alarm system**: the collection of hardware and software that detects alarm conditions, notifies the operator, and records alarm events. In PLC systems this spans the controller logic, the HMI/SCADA alarm server, and the historian.
- **Alarm philosophy**: the site document that defines the rules for alarm design, prioritization, classification, presentation, and management of change. Priority and class definitions are normally fixed in this document before any alarm is configured.
- **Alarm rationalization**: the process of reviewing each candidate alarm against the philosophy, justifying its existence, and assigning its priority, class, setpoint, consequence, and corrective action.
- **Alert, advisory, event, operator message**: non-alarm notifications. An alarm requires an operator response. An alert or advisory is informational, and an event is simply recorded.
- **Consequence**: the outcome that is expected if the operator does not respond to the alarm.
- **Maximum time to respond (time available)**: the longest period after annunciation within which the operator can act and still prevent the consequence.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (originally 2009, revised 2016) | Alarm management lifecycle, definitions, requirements for priority, classification, and highly managed alarms |
| IEC 62682 | International counterpart to ISA-18.2 covering the same lifecycle |
| EEMUA 191 | Widely used guidance with alarm-rate benchmarks and recommended priority distribution |
| ISA-TR18.2 series | Technical reports on philosophy, rationalization, design, monitoring, and batch/discrete applications |
| NAMUR NA 102 | Process-industry guidance on alarm management |
| ISA-101 | HMI design, including color use and redundant coding of alarm information |
| IEC 61511 / IEC 61508 | Safety instrumented systems. Alarms that support safety functions are often placed in a specially managed class |

**Note:** Recommended numeric benchmarks differ between documents and editions. Treat them as starting guidelines and confirm against the edition your organization has adopted.

### Alarm Priority

#### Definition and Purpose

Priority is an attribute that indicates the **relative importance** of an alarm within the alarm system. It exists so that, when several alarms occur close together, the operator and the HMI can sequence attention correctly. Good prioritization provides:

- Predictable operator response order during upsets.
- Meaningful sorting and filtering on alarm summary screens.
- Distinct audible and visual cues for the alarms that matter most.
- A basis for performance metrics (for example, the proportion of high-priority alarms).

Priority is **not** the same as the following:

- **Process variable limit level** (for example, High versus High-High). A limit describes *where* in the process range the condition occurs, not how important the response is.
- **Class**, which groups alarms by governance needs rather than ranking them.
- **Urgency of maintenance work**, which belongs in a maintenance system.

#### Prioritization Inputs

The two inputs used in the most widely adopted method are:

1. **Severity of consequence** if the operator does not respond, assessed across several categories (safety, environment, production/financial, quality, equipment).
2. **Maximum time available to respond** before the consequence becomes unavoidable.

The combination is read from a priority matrix, so every alarm is prioritized by the same repeatable rule.

#### Consequence Severity Categories

The table below is illustrative. Actual thresholds are site-specific and must be defined in the alarm philosophy.

| Category | Minor | Major | Severe |
| --- | --- | --- | --- |
| Personnel safety | First-aid injury at most | Lost-time injury | Fatality or multiple serious injuries |
| Environment | Contained, no reportable release | Reportable on-site release | Off-site impact or regulatory enforcement |
| Production / financial | Loss below USD 10,000 | USD 10,000 to 100,000 | Above USD 100,000 |
| Product quality | Minor rework | Off-specification batch | Customer impact or recall |
| Equipment | Minor wear | Repairable damage | Major asset loss |

The **highest severity** found across all categories is used as the alarm's consequence severity.

#### Time Available to Respond

The setpoint of an alarm should give the operator enough time to detect, diagnose, and act. A common sufficiency check is:

$$t_{avail} \geq t_{diag} + t_{act} + t_{lag}$$

where $t_{diag}$ is the time to diagnose the situation, $t_{act}$ is the time to perform the corrective action, and $t_{lag}$ is the process lag before the action takes effect.

For a tank-level alarm, the time available can be estimated from the volume margin between the alarm setpoint and the point where the consequence occurs:

$$t_{avail} = \frac{V_{margin}}{Q_{net}}$$

**Example:** A 50 m³ tank has a high-level alarm at 85% and an overflow at 100%. The net inflow during the fault is 0.5 m³/min.

$$V_{margin} = 0.15 \times 50 = 7.5\,\text{m}^3$$



$$t_{avail} = \frac{7.5}{0.5} = 15\,\text{min}$$

A time available of 15 minutes falls in the 10 to 30 minute band of the matrix below. If the severity is Major, the resulting priority is Medium. If the available time were too short for a realistic operator response, the correct engineering action is to **move the alarm setpoint earlier or add automation**, not simply to raise the priority.

#### Priority Matrix

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Alarm priority matrix (svg_diagram)">
<title>Alarm Priority Matrix (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Alarm Priority Matrix (svg_diagram)</text>
<text x="395" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Maximum time available to respond</text>
<rect x="170" y="64" width="150" height="30" fill="#e6e6e6" stroke="#555555" />
<rect x="320" y="64" width="150" height="30" fill="#e6e6e6" stroke="#555555" />
<rect x="470" y="64" width="150" height="30" fill="#e6e6e6" stroke="#555555" />
<text x="245" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">&gt; 30 min</text>
<text x="395" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">10 to 30 min</text>
<text x="545" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">&lt; 10 min</text>
<text x="22" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222" transform="rotate(-90 22 190)">Consequence severity</text>
<rect x="40" y="100" width="130" height="70" fill="#e6e6e6" stroke="#555555" />
<rect x="40" y="170" width="130" height="70" fill="#e6e6e6" stroke="#555555" />
<rect x="40" y="240" width="130" height="70" fill="#e6e6e6" stroke="#555555" />
<text x="105" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Severe</text>
<text x="105" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Major</text>
<text x="105" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Minor</text>
<rect x="170" y="100" width="150" height="70" fill="#f0ad4e" stroke="#555555" />
<rect x="320" y="100" width="150" height="70" fill="#d9534f" stroke="#555555" />
<rect x="470" y="100" width="150" height="70" fill="#d9534f" stroke="#555555" />
<rect x="170" y="170" width="150" height="70" fill="#9ecae1" stroke="#555555" />
<rect x="320" y="170" width="150" height="70" fill="#f0ad4e" stroke="#555555" />
<rect x="470" y="170" width="150" height="70" fill="#d9534f" stroke="#555555" />
<rect x="170" y="240" width="150" height="70" fill="#9ecae1" stroke="#555555" />
<rect x="320" y="240" width="150" height="70" fill="#9ecae1" stroke="#555555" />
<rect x="470" y="240" width="150" height="70" fill="#f0ad4e" stroke="#555555" />
<text x="245" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">MEDIUM</text>
<text x="395" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">HIGH</text>
<text x="545" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">HIGH</text>
<text x="245" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">LOW</text>
<text x="395" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">MEDIUM</text>
<text x="545" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">HIGH</text>
<text x="245" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">LOW</text>
<text x="395" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">LOW</text>
<text x="545" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">MEDIUM</text>
<text x="320" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Illustrative only: bands and severities are defined in the site alarm philosophy</text>
</svg>

#### Number of Priority Levels and Distribution

- Three priority levels (High, Medium, Low) are the most common arrangement. More levels make it difficult for operators to distinguish them consistently.
- An optional **Journal** (or "event only") level may be used for conditions that are recorded but not annunciated. Strictly, these are events rather than alarms.
- A frequently cited guideline is a steady-state distribution of roughly **5% High, 15% Medium, and 80% Low** of configured alarms. The numbers are guidance, not a compliance threshold. A distribution heavily skewed toward High usually indicates that priorities were assigned by instinct rather than by the matrix.

The distribution of configured alarms is computed as:

$$p_i = \frac{N_i}{\sum_j N_j} \times 100\%$$

**Example:** A system has 200 configured alarms: 12 High, 34 Medium, and 154 Low.

$$p_{High} = \frac{12}{200} \times 100\% = 6\%,\quad p_{Medium} = 17\%,\quad p_{Low} = 77\%$$

This is close to the guideline and suggests the matrix is being applied discriminately.

#### Priority Assignment Workflow

```mermaid
flowchart TD
    A["Candidate alarm"] --> B{"Abnormal condition?"}
    B -- No --> X1["Do not alarm: log as event or show as status"]
    B -- Yes --> C{"Operator action required?"}
    C -- No --> X2["Alert or advisory message, not a prioritized alarm"]
    C -- Yes --> D["Identify consequence if no action is taken"]
    D --> E["Assess severity: Minor, Major, or Severe"]
    E --> F["Estimate maximum time available to respond"]
    F --> G["Look up priority in the matrix"]
    G --> H["Assign class: Safety, Environmental, Quality, and so on"]
    H --> I["Document cause, consequence, and corrective action"]
    I --> J["Approve and enter in master alarm database"]
```

#### Priority Versus Limit Level

An alarm's limit level (Low-Low, Low, High, High-High) is **not** its priority. A High-High level alarm on a non-critical utility may be Low priority, while a High level alarm on a flammable inventory may be High priority. Assigning priority directly from limit level is a well-known source of misprioritization.

#### Dynamic (State-Based) Priority

Some systems adjust priority according to operating state (for example, start-up, normal running, shutdown, or a specific recipe phase). This can reduce nuisance alarms, but it must be:

- Defined in the alarm philosophy.
- Implemented in controller logic under change control.
- Never changeable by the operator from the HMI.

Behavior of conditional alarming differs between platforms. Test it on the specific controller and HMI in use.

### Alarm Classification

#### Purpose of Classes

A class is a **group of alarms that share the same management requirements**. Instead of defining rules alarm by alarm, the philosophy defines rules per class. Typical class-driven requirements include:

- Training and competency requirements for operators.
- Testing method and interval.
- Who may approve a change to setpoint, priority, or class.
- Whether operators may shelve or suppress the alarm.
- Reporting, audit, and record-retention rules.

Within ISA-18.2, alarms that require a higher degree of rigor are called **highly managed alarms**. They are often implemented as one or more dedicated classes.

#### Typical Alarm Classes

| Class | Typical examples | Typical class-specific requirements |
| --- | --- | --- |
| Safety | Alarms protecting against injury or loss of containment, alarms indicating a safety function is bypassed or degraded | Independent change approval including safety review, scheduled functional testing, restricted or prohibited shelving, enhanced operator training |
| Environmental | Emission limits, effluent quality, tank overfill with off-site consequence | Regulatory record retention, scheduled testing, restricted shelving |
| Quality / GMP | Critical process parameters in regulated manufacturing | Validated change control, audit trail, electronic record retention |
| Asset protection | Bearing temperature, lube oil pressure, seal flush loss | Maintenance-coordinated testing, defined shelving rules |
| General process | Normal operational deviations | Standard change control, periodic review |
| Diagnostic / system | Controller faults, communication loss, I/O module failures | Routed to the appropriate responder (often maintenance or IT/OT) |

**Note:** Alarms generated *by* a safety instrumented system are produced by that system's logic solver, and design requirements follow IEC 61511. The control system class applies to the alarms the operator sees, including status alarms about the safety system.

#### Classification by Trigger Type

Alarms are also commonly categorized by how they are generated. This is a **technical** classification and is independent of the governance class above.

| Type | Condition | Example |
| --- | --- | --- |
| Absolute (limit) | Process value crosses a fixed limit | Level above 85% |
| Deviation | Difference between setpoint and process value exceeds a threshold | Temperature deviates more than 5 °C from setpoint |
| Rate of change | Value changes faster than a threshold | Pressure rising faster than 2 bar/min |
| Discrete / state | A binary signal enters an abnormal state | Motor tripped, valve failed to open |
| Bad quality / instrument fault | Signal out of range or failed | 4–20 mA loop below 3.6 mA |
| Calculated / composite | Derived from several conditions | Mass-balance discrepancy |
| System diagnostic | Controller or network fault | Redundant CPU lost sync |

#### Classification by Origin

- **Process alarms**: abnormal process conditions.
- **Equipment alarms**: machine or device malfunctions.
- **Safety-related alarms**: indications from or about safety functions.
- **System alarms**: faults in the control system itself.

Operator-facing alarm lists often filter on origin so that system diagnostics do not bury process alarms.

#### Alarm Versus Alert, Event, and Operator Message

| Notification | Requires operator response? | Annunciated with sound/priority? | Recorded? |
| --- | --- | --- | --- |
| Alarm | Yes | Yes | Yes |
| Alert / advisory | Awareness only | Typically no audible, lower prominence | Yes |
| Event | No | No | Yes |
| Operator message / prompt | Possibly, as a procedural step | No | Optional |

If a candidate alarm does not need an operator response, it should be reclassified as an alert or event.

#### Alarm State Model

Priority and class interact with alarm states. For example, an alarm's class may forbid entering the Shelved state.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> UnacknowledgedAlarm : condition true after on-delay
    UnacknowledgedAlarm --> AcknowledgedAlarm : operator acknowledges
    UnacknowledgedAlarm --> ReturnToNormalUnack : condition clears
    AcknowledgedAlarm --> Normal : condition clears
    ReturnToNormalUnack --> Normal : operator acknowledges
    Normal --> Shelved : authorized shelve
    Shelved --> Normal : timeout or unshelve
    Normal --> OutOfService : maintenance action
    OutOfService --> Normal : returned to service
```

ISA-18.2 also defines a *Suppressed by design* state for alarms automatically inhibited by logic (for example, during a shutdown).

### Presentation by Priority

Priority should be conveyed through **multiple redundant cues** so that no single channel carries the entire meaning.

| Cue | Common practice |
| --- | --- |
| Color | Red for the highest priority, yellow or amber for the next, and a third distinct color for the lowest. Exact choices vary by organization and vendor. |
| Shape or symbol | Distinct icons or shapes per priority |
| Priority number or letter | Displayed beside the alarm text |
| Audible | Different tones or cadences per priority, with the highest the most distinctive |
| Sorting | Alarm summary sorts by priority first, then by time |
| Flash behavior | Unacknowledged alarms flash. Acknowledged alarms are steady |

Key presentation rules:

- Do not rely on **color alone**. A substantial share of males (roughly 8%) have some form of color vision deficiency.
- Reserve alarm colors for alarms. Using red or yellow for non-alarm purposes on process graphics weakens their meaning (ISA-101 guidance).
- Keep the number of distinct audible signals small enough to be learned.

### PLC Implementation

#### Data Model

The alarm configuration should be a reusable data structure so that priority and class are consistent and auditable. The following IEC 61131-3 Structured Text declarations are a vendor-neutral pattern. Enumeration and structure syntax varies slightly between platforms, so adapt to your environment.

```st
TYPE E_AlarmPriority :
(
    Journal := 0,   // recorded as an event, not annunciated
    Low     := 1,
    Medium  := 2,
    High    := 3
) INT;
END_TYPE

TYPE E_AlarmClass :
(
    General         := 0,
    AssetProtection := 1,
    Quality         := 2,
    Environmental   := 3,
    Safety          := 4,
    Diagnostic      := 5
) INT;
END_TYPE

TYPE ST_AlarmConfig :
STRUCT
    Tag             : STRING[40];
    Description     : STRING[80];
    Priority        : E_AlarmPriority;
    AlarmClass      : E_AlarmClass;
    AlarmOnHigh     : BOOL;     // TRUE: alarm when PV >= Limit, FALSE: when PV <= Limit
    Limit           : REAL;
    Deadband        : REAL;
    OnDelay         : TIME;
    OffDelay        : TIME;
    MaxResponseTime : TIME;     // documented time available to respond
    AllowShelve     : BOOL;     // derived from class rules
END_STRUCT
END_TYPE
```

#### Alarm Function Block

This function block applies a deadband, on-delay and off-delay, acknowledgment tracking, class-governed shelving, and priority-aware annunciation.

```st
FUNCTION_BLOCK FB_Alarm
VAR_INPUT
    PV           : REAL;
    PVGood       : BOOL := TRUE;   // signal quality; bad quality is alarmed separately
    Ack          : BOOL;           // operator acknowledge command
    ShelveReq    : BOOL;           // operator shelve request
    OutOfService : BOOL;           // maintenance state
    Suppressed   : BOOL;           // suppressed by design (state-based logic)
END_VAR
VAR_IN_OUT
    Cfg          : ST_AlarmConfig;
END_VAR
VAR_OUTPUT
    Active        : BOOL;          // condition true after delays
    Unacked       : BOOL;          // awaiting acknowledgment
    ReturnedUnack : BOOL;          // returned to normal, not yet acknowledged
    Shelved       : BOOL;
    Annunciate    : BOOL;          // present to operator
    EventOnly     : BOOL;          // one-scan pulse for journal-priority events
    Priority      : E_AlarmPriority;
    AlarmClass    : E_AlarmClass;
END_VAR
VAR
    rawCond  : BOOL;
    tonOn    : TON;
    tofOff   : TOF;
    rtActive : R_TRIG;
    rtAck    : R_TRIG;
END_VAR

// 1. Evaluate process condition with deadband hysteresis
IF PVGood THEN
    IF Cfg.AlarmOnHigh THEN
        IF PV >= Cfg.Limit THEN
            rawCond := TRUE;
        ELSIF PV < (Cfg.Limit - Cfg.Deadband) THEN
            rawCond := FALSE;
        END_IF;
    ELSE
        IF PV <= Cfg.Limit THEN
            rawCond := TRUE;
        ELSIF PV > (Cfg.Limit + Cfg.Deadband) THEN
            rawCond := FALSE;
        END_IF;
    END_IF;
ELSE
    rawCond := FALSE;
END_IF;

// 2. On-delay and off-delay to reduce chattering
tonOn(IN := rawCond AND NOT Suppressed AND NOT OutOfService, PT := Cfg.OnDelay);
tofOff(IN := tonOn.Q, PT := Cfg.OffDelay);
Active := tofOff.Q;

// 3. Acknowledgment tracking
rtActive(CLK := Active);
rtAck(CLK := Ack);
IF rtActive.Q THEN
    Unacked := TRUE;
ELSIF rtAck.Q OR OutOfService THEN
    Unacked := FALSE;
END_IF;
ReturnedUnack := Unacked AND NOT Active;

// 4. Shelving is honored only if the alarm's class permits it
Shelved := ShelveReq AND Cfg.AllowShelve;

// 5. Priority-aware annunciation
Priority   := Cfg.Priority;
AlarmClass := Cfg.AlarmClass;
IF Cfg.Priority = E_AlarmPriority.Journal THEN
    Annunciate := FALSE;
    EventOnly  := rtActive.Q;
ELSE
    Annunciate := (Active OR Unacked) AND NOT Shelved;
    EventOnly  := FALSE;
END_IF;
```

Implementation notes:

- Timer behavior with a zero preset (`T#0s`) can differ slightly between runtimes. Verify on the target controller.
- Shelving should also have an **automatic timeout** and an audit record, which are not shown here.
- A real system should also log timestamps for activation, acknowledgment, and return to normal.

#### Aggregation and Audible Selection

The following program evaluates several alarms, counts active alarms per priority, and selects an audible pattern based on the highest-priority unacknowledged alarm.

```st
PROGRAM PRG_AlarmSummary
VAR CONSTANT
    ALARM_COUNT : INT := 4;
END_VAR
VAR
    aAlm      : ARRAY[1..ALARM_COUNT] OF FB_Alarm;
    aCfg      : ARRAY[1..ALARM_COUNT] OF ST_AlarmConfig;
    aPV       : ARRAY[1..ALARM_COUNT] OF REAL;
    aPVGood   : ARRAY[1..ALARM_COUNT] OF BOOL;
    aAck      : ARRAY[1..ALARM_COUNT] OF BOOL;
    aShelve   : ARRAY[1..ALARM_COUNT] OF BOOL;
    aOOS      : ARRAY[1..ALARM_COUNT] OF BOOL;
    aSupp     : ARRAY[1..ALARM_COUNT] OF BOOL;
    i         : INT;
    cntHigh   : INT;
    cntMed    : INT;
    cntLow    : INT;
    unackHigh : BOOL;
    unackMed  : BOOL;
    unackLow  : BOOL;
    HornPattern : INT;   // 0 = silent, 1 = single beep, 2 = slow pulse, 3 = fast pulse
END_VAR

cntHigh := 0;  cntMed := 0;  cntLow := 0;
unackHigh := FALSE;  unackMed := FALSE;  unackLow := FALSE;

FOR i := 1 TO ALARM_COUNT DO
    aAlm[i](PV := aPV[i], PVGood := aPVGood[i], Ack := aAck[i],
            ShelveReq := aShelve[i], OutOfService := aOOS[i],
            Suppressed := aSupp[i], Cfg := aCfg[i]);

    IF aAlm[i].Annunciate THEN
        CASE aAlm[i].Priority OF
            E_AlarmPriority.High:
                cntHigh := cntHigh + 1;
                IF aAlm[i].Unacked THEN unackHigh := TRUE; END_IF;
            E_AlarmPriority.Medium:
                cntMed := cntMed + 1;
                IF aAlm[i].Unacked THEN unackMed := TRUE; END_IF;
            E_AlarmPriority.Low:
                cntLow := cntLow + 1;
                IF aAlm[i].Unacked THEN unackLow := TRUE; END_IF;
        END_CASE;
    END_IF;
END_FOR;

// Highest unacknowledged priority selects the audible pattern
IF unackHigh THEN
    HornPattern := 3;
ELSIF unackMed THEN
    HornPattern := 2;
ELSIF unackLow THEN
    HornPattern := 1;
ELSE
    HornPattern := 0;
END_IF;
```

In a real project, acknowledgment is normally per alarm or per selected group from the HMI. A single global acknowledge would clear every alarm and defeats the purpose of prioritized attention.

**Example**

Configuration of four alarms on a solvent storage and transfer area:

| Tag | Condition | Severity | Time available | Priority | Class |
| --- | --- | --- | --- | --- | --- |
| LAHH-101 | Tank T-101 level very high | Severe (fire and release) | < 10 min | High | Environmental |
| FAL-201 | Pump P-201 seal flush low flow | Major (repairable damage) | 10 to 30 min | Medium | Asset protection |
| AAH-301 | Batch pH deviation | Major (off-spec batch) | 10 to 30 min | Medium | Quality |
| ZSF-305 | Valve position feedback invalid | Minor | > 30 min | Low | Diagnostic |

**Output**

Alarm summary with all four active and `LAHH-101` unacknowledged:

| Order | Tag | Priority | Class | State | Annunciate |
| --- | --- | --- | --- | --- | --- |
| 1 | LAHH-101 | High | Environmental | Unacknowledged alarm | TRUE |
| 2 | FAL-201 | Medium | Asset protection | Acknowledged alarm | TRUE |
| 3 | AAH-301 | Medium | Quality | Acknowledged alarm | TRUE |
| 4 | ZSF-305 | Low | Diagnostic | Acknowledged alarm | TRUE |

`cntHigh = 1`, `cntMed = 2`, `cntLow = 1`, `HornPattern = 3` (fast pulse, driven by the unacknowledged High alarm).

#### Platform Notes

Platform behavior and ranges differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (ALMD / ALMA instructions)**: the alarm instructions carry a numeric **Severity** member (commonly 1 to 1000) that FactoryTalk Alarms and Events maps into named priority bands. The exact band boundaries are version-dependent [Unverified], so check the product documentation before relying on specific numbers.
- **Siemens (TIA Portal / WinCC)**: alarm *classes* (for example, errors, warnings, and system) are configured on the HMI side and control acknowledgment behavior and display. How priority values are exposed differs between WinCC variants.
- **CODESYS-based controllers**: the Alarm Manager supports alarm classes and groups configured in the project, with priority and acknowledgment behavior defined per class. Capabilities depend on the runtime and licensing.
- **General rule**: where the platform's native alarm objects support priority and class, prefer them over custom logic, and keep one authoritative source for each attribute to avoid HMI and controller values disagreeing.

### Master Alarm Database

Each alarm's priority and class belong in a controlled **master alarm database** (sometimes a spreadsheet, sometimes a dedicated tool). The database is the source of truth from which controller and HMI configuration is generated or verified. Typical fields:

| Field | Purpose |
| --- | --- |
| Tag and description | Unique identification and clear alarm text |
| Priority and class | Result of rationalization |
| Limit, deadband, delays | Setpoint and nuisance-reduction parameters |
| Units and process range | Context for the limit |
| Consequence of inaction | Justification for the priority |
| Maximum time to respond | Input to the priority matrix |
| Probable cause | Diagnostic aid |
| Corrective action | Operator guidance |
| Approver and date | Accountability |
| Test interval and last test | Class-driven verification |

### Performance Metrics

Priority and class feed alarm system monitoring. Commonly tracked indicators include:

- **Average alarm rate per operator**:

$$R_{10} = \frac{N_{alarms}}{T_{min}/10}$$

where $N_{alarms}$ is the number of annunciated alarms over a period of $T_{min}$ minutes. Common benchmarks (such as those in EEMUA 191) regard an average of about one alarm per 10 minutes as very likely acceptable and about two per 10 minutes as manageable.

**Example:** 288 annunciated alarms over 24 hours, so $T_{min} = 1440$:

$$R_{10} = \frac{288}{1440/10} = \frac{288}{144} = 2\ \text{alarms per 10 min}$$

- **Alarm flood**: a period where the rate exceeds a defined threshold, commonly more than 10 alarms in 10 minutes.
- **Priority distribution of annunciated alarms**: the proportion of High, Medium, and Low alarms actually occurring, compared with the configured distribution.
- **Top frequent alarms** and **stale alarms**: alarms that dominate the count or remain active for long periods, often indicating misconfigured limits or incorrect priority.
- **Shelved and out-of-service counts**: tracked by class, since restricted classes should show very few.

### Common Pitfalls

- **Everything is High priority**: operators lose the ability to triage, and the High level loses meaning. Enforce the matrix and review the distribution.
- **Priority copied from limit level**: HH is automatically High and LL is automatically Medium. This ignores consequence and time available.
- **Priority used to compensate for a poor setpoint**: if time available is too short, move the setpoint or add automation.
- **Operator-editable priority or class**: attributes must be under change control, not adjustable from runtime screens.
- **No class-driven testing**: classes defined on paper but never tied to test schedules or approval rules.
- **Color-only differentiation**: priorities that cannot be distinguished without color vision, or colors reused for non-alarm graphics.
- **Mixing alarms and non-alarms**: informational messages carrying priorities dilute the alarm list. Reclassify them as alerts or events.
- **Inconsistent values between controller and HMI**: a priority maintained in two places will eventually diverge.

### Management of Change and Audit

- Any change to priority or class is a change to the alarm philosophy's application and should pass through the site's management of change process.
- Changes to Safety, Environmental, and Quality classes typically require additional review and approval.
- The controller and HMI should record who changed what and when. Where the platform does not do this natively, use external versioning of the project and the master alarm database.
- Periodic audits should compare deployed configuration with the master alarm database, and sample alarms in each class should be functionally tested at the interval the philosophy requires.

**Key Points**

- Priority ranks alarms by importance, using **consequence severity** and **time available to respond**. Classification groups alarms by shared **management requirements**.
- Limit level (High or High-High) is not priority. Priority is derived from consequence and response time.
- Three priority levels with a roughly 5% / 15% / 80% distribution is a commonly cited guideline, not a rigid rule.
- Verify that the time available is realistic. If it is not, fix the alarm design before adjusting priority.
- Classes drive testing, training, change approval, and shelving permissions. Highly managed alarms deserve dedicated classes.
- Convey priority through redundant cues (color, shape, number, sound, sort order), never color alone.
- Store priority and class as controlled configuration data in a master alarm database, and prevent operator modification.
- Monitor alarm rate, flood events, and priority distribution to confirm that the prioritization works in practice.

**Conclusion**

Alarm priority and classification turn a collection of individual signals into a manageable, defensible alarm system. A consistent matrix-based priority method gives operators a predictable order of response, while classes ensure that alarms with greater consequences receive correspondingly greater rigor in design, testing, and change control. Implemented as structured configuration data in the PLC and mirrored in a master alarm database, these two attributes support clear presentation, reliable behavior, and continuous performance monitoring.

**Related Topics**

- Alarm philosophy document development
- Alarm rationalization workshops and documentation
- Alarm setpoint determination, deadbands, and delay timers
- Nuisance alarms, chattering, and stale alarm remediation
- Alarm shelving, suppression by design, and out-of-service handling
- State-based and dynamic alarming
- Alarm flood detection and mitigation
- Alarm system performance metrics and KPI reporting
- HMI alarm presentation and ISA-101 color usage
- Highly managed alarms and safety instrumented system interfaces
- Alarm logging, historian integration, and audit trail design
- Management of change for alarm configuration