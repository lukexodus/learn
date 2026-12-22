## Operator Response and Alarm Documentation


### Overview

An alarm is an audible and/or visible means of indicating to the operator an equipment malfunction, process deviation, or abnormal condition requiring a response. In a PLC-based control system, the PLC detects the condition, but the alarm only delivers value if the operator understands it, knows what to do, and acts in time. This item covers two linked disciplines:

- **Operator response:** how an operator perceives, diagnoses, and acts on an alarm, and how the PLC, HMI, and procedures support that.
- **Alarm documentation:** the persistent records (master alarm database, response procedures, change records, shelving logs, event journals, performance reports) that make alarm behavior defined, auditable, and improvable.

**Key Points**

- Every alarm should have a documented purpose, consequence, expected operator action, and time available to act.
- The Master Alarm Database (MADB) is the authoritative record of alarm configuration. PLC and HMI configuration should be traceable to it.
- Operator actions (acknowledge, shelve, suppress, out-of-service) must be state-controlled, time-stamped, and logged.
- Documentation is only useful if it is under change control and compared against measured alarm performance.
- Standards referenced here are ANSI/ISA-18.2 (alarm management lifecycle for the process industries), IEC 62682 (the international equivalent), and EEMUA 191 (alarm systems guide). Check the current edition for exact requirements.

### Foundational Concepts

**Refresher terms used throughout this item:**

- **Alarm rationalization:** The review process that decides whether a candidate alarm is justified, then defines its limit, priority, classification, consequence, and operator action. Its output is recorded in the MADB.
- **Master Alarm Database (MADB):** The controlled repository of every alarm's rationalized attributes and approved configuration.
- **Alarm Response Procedure (ARP):** A concise, operator-facing document (often accessible from the HMI) describing cause, consequence, and corrective action for a specific alarm.
- **Alarm flood:** A condition where the alarm rate exceeds what an operator can reasonably handle. ISA-18.2 uses more than 10 new alarms in 10 minutes as a common guideline.
- **Time to consequence (TTC):** The time between the alarm activating and the consequence occurring if no action is taken.
- **Allowable response time:** The maximum time the operator may take to begin the response and still prevent the consequence.

### Alarm Lifecycle and Where Response and Documentation Fit

ISA-18.2 describes alarm management as a lifecycle. Operator response and documentation touch nearly every stage.

```mermaid
flowchart TD
    A[Philosophy] --> B[Identification]
    B --> C[Rationalization]
    C --> D[Detailed Design]
    D --> E[Implementation]
    E --> F[Operation]
    F --> G[Maintenance]
    F --> H[Monitoring and Assessment]
    G --> H
    H --> I[Management of Change]
    I --> C
    H --> J[Audit]
    J --> A
    C -. produces .-> K[(MADB and ARPs)]
    F -. generates .-> L[(Event Journal and Operator Action Logs)]
    L -. feeds .-> H
```

The rationalization stage generates the documents operators rely on (ARPs, priorities). The operation stage generates the records (event journals, shelving logs) that monitoring and audit consume.

### The Operator Response Model

Operator handling of an alarm is commonly modeled as four phases. The exact naming varies between references.

1. **Detect:** The operator notices the alarm through annunciation (sound, flashing, banner, list entry).
2. **Diagnose:** The operator identifies the cause, using the alarm text, trends, process graphics, and the ARP.
3. **Respond:** The operator takes the corrective action, which may be a setpoint change, a manual valve operation, a start of a standby unit, or a call to field or maintenance staff.
4. **Verify:** The operator confirms the process is returning to normal and the alarm clears.

**Timing relationship.** An alarm is only valid for operator response if the operator can complete the response before the consequence occurs. The margin can be expressed as:

$$T_{margin} = T_{TTC} - (T_{notice} + T_{diagnose} + T_{act} + T_{process})$$

where $T_{notice}$ is the time to detect, $T_{diagnose}$ is the time to determine the action, $T_{act}$ is the time to perform it, and $T_{process}$ is the lag for the process to respond to the action. If $T_{margin} \le 0$, the alarm cannot be reliably resolved by an operator. The remedy is a higher-priority alarm set earlier, an automatic action, or a safety instrumented function. This conclusion belongs in the rationalization record.

**Example**

For a tank high-level alarm: $T_{TTC} = 12$ min, $T_{notice} = 1$ min, $T_{diagnose} = 2$ min, $T_{act} = 1$ min, and $T_{process} = 3$ min. Then $T_{margin} = 12 - 7 = 5$ min, so the alarm is considered actionable with reasonable margin.

### Alarm States and Operator Actions

Alarm states describe where an alarm is in its handling cycle. The ISA-18.2 model uses states such as Normal, Unacknowledged Alarm, Acknowledged Alarm, Return-to-Normal Unacknowledged, Shelved, Suppressed by Design, and Out-of-Service.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" role="img" aria-label="Alarm state model">
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Alarm State Model (svg_diagram)</text>
<rect x="20" y="130" width="120" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="80" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Normal</text>
<rect x="230" y="130" width="140" height="50" rx="8" fill="#ffebee" stroke="#c62828" />
<text x="300" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Unacknowledged Alarm</text>
<rect x="470" y="130" width="140" height="50" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="540" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Acknowledged Alarm</text>
<rect x="230" y="250" width="140" height="50" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="300" y="271" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Return-to-Normal</text>
<text x="300" y="287" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Unacknowledged</text>
<rect x="230" y="40" width="140" height="44" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-dasharray="5,3" />
<text x="300" y="67" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Shelved</text>
<line x1="140" y1="155" x2="228" y2="155" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="184" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">condition</text>
<line x1="370" y1="155" x2="468" y2="155" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="419" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">acknowledge</text>
<path d="M540,180 L540,215 L80,215 L80,182" fill="none" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="310" y="209" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">condition clears</text>
<line x1="300" y1="180" x2="300" y2="248" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="312" y="222" font-family="sans-serif" font-size="11" fill="#222">clears</text>
<path d="M230,275 L80,275 L80,182" fill="none" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="155" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">acknowledge</text>
<line x1="300" y1="84" x2="300" y2="128" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="440" y="66" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">shelve / unshelve (timed, authorized, logged)</text>
</svg>

**Operator-initiated actions**

| Action | Purpose | Control and documentation requirement |
| --- | --- | --- |
| Acknowledge | Confirms the operator is aware; silences the audible | Time-stamp, operator or position ID |
| Shelve | Temporarily hides a nuisance alarm | Reason, authorization, maximum duration, auto-unshelve, log entry |
| Suppress by design | Hides an alarm automatically when it is not relevant (e.g., equipment stopped) | Logic documented in the MADB; the condition must be visible and traceable |
| Out-of-service | Alarm removed during maintenance | Work order reference, approval, tracked until returned to service |
| Silence | Mutes the horn only | Should not change the alarm state |

Shelving is not a substitute for fixing a bad alarm. A repeatedly shelved alarm is a signal for rationalization review.

### Alarm Response Procedures

An ARP translates rationalization output into guidance the operator can use during an event. It should be short enough to read under time pressure and accessible directly from the alarm summary or faceplate.

**Typical ARP content**

| Field | Description |
| --- | --- |
| Alarm tag and description | Unique identifier and plain-language message |
| Limit and priority | Setpoint, deadband, and priority class |
| Classification | Safety, environmental, quality, production, or equipment protection |
| Probable causes | Ranked list of the most likely causes |
| Consequence of inaction | What happens if no action is taken |
| Operator action | Ordered steps the operator can take |
| Time to respond | Allowable response time and time to consequence |
| Related information | Trends, displays, interlocks, and related alarms |
| Escalation | Who to call (supervisor, field operator, maintenance, safety) |
| Revision data | Version, approver, date |

**Example**

```text
Tag:                 LAH-101
Message:             T-101 LEVEL HIGH
Limit / Deadband:    85 % / 2 %
Priority:            High
Classification:      Environmental
Consequence:         Overflow to containment; reportable release
Time to consequence: ~12 min
Allowable response:  5 min
Probable causes:     1) Outlet valve XV-102 closed or stuck
                     2) Downstream pump P-102 tripped
                     3) Level transmitter LT-101 drifting high
Operator actions:    1) Confirm level on LT-101 trend and the redundant LT-101B
                     2) Verify XV-102 position and P-102 status
                     3) Stop feed pump P-100 if level continues rising
                     4) Dispatch field operator to inspect outlet line
Escalate:            Shift supervisor if level >92 % (LAHH-101)
```

Good ARPs reference actions the operator can actually perform from the console. If the required response is purely field-based, the procedure should state who is notified and how.

### Implementing State Handling in the PLC

The PLC should hold the authoritative alarm state, so the behavior is consistent across HMI clients and survives HMI restarts. The following IEC 61131-3 Structured Text function block implements a simplified state machine with an on-delay, acknowledge, timed shelving, out-of-service, and a one-scan event pulse for logging.

```iecst
FUNCTION_BLOCK FB_Alarm
VAR_INPUT
    Condition    : BOOL;          // Raw process condition (already deadbanded)
    AckCmd       : BOOL;          // Operator acknowledge request
    ShelveCmd    : BOOL;          // Authorized shelve request
    UnshelveCmd  : BOOL;          // Operator unshelve request
    OosCmd       : BOOL;          // Out-of-service request (maintenance)
    OnDelay      : TIME := T#3S;  // Alarm on-delay to reject transients
    ShelveLimit  : TIME := T#1H;  // Maximum shelve duration
    NowDT        : DT;            // System date-time supplied by the platform
END_VAR
VAR_OUTPUT
    State        : INT := 0;      // 0 Normal, 1 UnackAlarm, 2 AckAlarm, 3 RTNUnack, 4 Shelved, 5 OutOfService
    Audible      : BOOL;          // Horn request
    Flashing     : BOOL;          // Unacknowledged indication
    EventPulse   : BOOL;          // One-scan pulse on any state change
    EventState   : INT;           // New state at the time of the pulse
    EventTime    : DT;            // Time stamp for the pulse
END_VAR
VAR
    tonOn        : TON;
    tonShelf     : TON;
    rtAck        : R_TRIG;
    rtShelve     : R_TRIG;
    PrevState    : INT := 0;
END_VAR

tonOn(IN := Condition, PT := OnDelay);
tonShelf(IN := (State = 4), PT := ShelveLimit);
rtAck(CLK := AckCmd);
rtShelve(CLK := ShelveCmd);

// Out-of-service has priority over all other states
IF OosCmd THEN
    State := 5;
ELSIF State = 5 THEN
    State := 0;
END_IF;

CASE State OF
    0:  // Normal
        IF rtShelve.Q THEN
            State := 4;
        ELSIF tonOn.Q THEN
            State := 1;
        END_IF;
    1:  // Unacknowledged alarm
        IF rtAck.Q THEN
            State := 2;
        ELSIF NOT Condition THEN
            State := 3;
        ELSIF rtShelve.Q THEN
            State := 4;
        END_IF;
    2:  // Acknowledged alarm
        IF NOT Condition THEN
            State := 0;
        ELSIF rtShelve.Q THEN
            State := 4;
        END_IF;
    3:  // Return-to-normal unacknowledged
        IF rtAck.Q THEN
            State := 0;
        ELSIF tonOn.Q THEN
            State := 1;   // Re-alarmed before acknowledgment
        END_IF;
    4:  // Shelved
        IF UnshelveCmd OR tonShelf.Q THEN
            IF Condition THEN
                State := 1;
            ELSE
                State := 0;
            END_IF;
        END_IF;
END_CASE;

Audible  := (State = 1);
Flashing := (State = 1) OR (State = 3);

// Event pulse for the logger
EventPulse := (State <> PrevState);
IF EventPulse THEN
    EventState := State;
    EventTime  := NowDT;
END_IF;
PrevState := State;
```

**Notes and caveats**

- This is a simplified teaching model. Behavior of vendor alarm instructions and function blocks (for example, built-in alarm instructions on some platforms) varies, so check the platform documentation.
- The PLC does not capture the shelve reason or operator identity on its own. The HMI/SCADA layer typically collects these and writes them to the event record alongside the PLC's event pulse.
- A time source is platform-specific. Ensure the PLC clock is synchronized (for example via NTP or PTP, depending on the platform) so timestamps are consistent across controllers.
- Operator commands (`AckCmd`, `ShelveCmd`) should come from a controlled HMI interface, not from tags that any program can write.

### Alarm Documentation

#### Master Alarm Database

The MADB is the single source of truth for alarm configuration. A representative set of fields:

| Field | Example |
| --- | --- |
| Alarm ID / tag | LAH-101 |
| Description / message | T-101 LEVEL HIGH |
| Source (PLC, program, address) | PLC1 / Main / `T101.LevelHi` |
| Alarm type | High |
| Limit, units, deadband | 85 %, 2 % |
| On-delay / off-delay | 3 s / 0 s |
| Priority | High |
| Classification | Environmental |
| Consequence | Overflow to containment |
| Time to consequence | 12 min |
| Allowable response time | 5 min |
| Operator action | See ARP-LAH-101 |
| Related displays | Tank Farm Overview |
| Suppression logic | Suppressed when T-101 isolated (`T101.Isolated`) |
| Shelving allowed | Yes, max 1 h |
| Owner | Process Engineering |
| Revision, approver, date | Rev 3, J. Smith, 2026-03-12 |

#### Supporting Records

| Record | Contents | Used for |
| --- | --- | --- |
| Philosophy document | Priority scheme, classification, KPI targets, rules for shelving and suppression | Consistent design decisions |
| Rationalization records | Justification, consequence, response time analysis, participants | Defending why an alarm exists |
| ARP library | Operator procedures per alarm | Real-time operator guidance |
| Change records | What changed, why, who approved, test evidence | Management of change, audit |
| Event journal / alarm history | Time-stamped activations, acknowledgments, returns, state changes, operator IDs | Incident investigation, KPI calculation |
| Shelving, suppression, OOS logs | Reason, authorizer, start/end times, work order | Control of bypassed alarms |
| Performance reports | Alarm rates, floods, bad actors, stale alarms | Continuous improvement |
| Training records | Operator competency on alarm system and key ARPs | Compliance and competence |
| Audit reports | Findings against the philosophy | Governance |

#### Event Record Design

For each alarm event, a useful record includes:

```text
Timestamp (to ms)   Source   Tag      Event            State      Priority  Value  Operator/Position  Comment
2026-11-17 12:04:11.254  PLC1  LAH-101  ALARM_ACTIVE     UNACK      HIGH      86.1   --                 --
2026-11-17 12:04:19.870  PLC1  LAH-101  ACKNOWLEDGED     ACK        HIGH      86.4   OP-TANKFARM-1      --
2026-11-17 12:09:02.113  PLC1  LAH-101  RETURN_TO_NORMAL NORMAL     HIGH      82.9   --                 --
```

**Timestamping guidance**

- Time-stamp as close to the source as practical, ideally in the PLC or I/O module rather than at the HMI polling time, so the sequence of events is accurate.
- Keep all controllers and servers on a common synchronized time base.
- Record both the alarm trigger time and the operator action time. Their difference is the actual operator response time, which feeds performance analysis.

### Performance Monitoring Linked to Documentation

Measured behavior is compared with the documented design. Commonly cited guideline values from EEMUA 191 and ISA-18.2 are shown below. Treat them as starting targets, and take the final values from the site's alarm philosophy.

| Metric | Commonly cited target |
| --- | --- |
| Average alarms per operator position | About 1 per 10 minutes (roughly 150 per day) is a common guideline |
| Maximum manageable alarms per day | Around 300 [Inference: guideline levels vary by source and context] |
| Peak alarm rate | Fewer than 10 alarms in any 10-minute period |
| Alarm floods | Time in flood under about 1% of the time |
| Stale alarms (standing longer than 24 h) | Fewer than about 5 on average |
| Chattering alarms | None that persist; fix at the source |
| Top 10 most frequent alarms | Under about 5% of total alarm load |
| Priority distribution | Approximately 80% low, 15% medium, 5% high |

The average alarm rate can be computed as:

$$R_{avg} = \frac{N_{alarms}}{N_{days}}$$

for each operator position, using a representative period.

**Reports that tie back to documentation**

- **Bad actor report:** Top frequent alarms. For each, check the MADB entry for an inappropriate limit, missing deadband, or missing on-delay.
- **Response time report:** Time from activation to acknowledgment and to return to normal, compared with the documented allowable response time.
- **Shelved and OOS status report:** Everything bypassed and for how long, reviewed at shift handover.
- **Configuration compliance check:** Compare the live PLC/HMI alarm configuration with the MADB and flag unauthorized differences.

### Management of Change and Document Control

Alarm configuration changes can quietly degrade safety and operability if they bypass control. A practical process:

1. **Request:** Raise the change with reason and affected tags.
2. **Rationalize:** Review the change against the alarm philosophy, including consequence and response time.
3. **Approve:** Obtain sign-off from operations, process engineering, and, for safety-related alarms, safety personnel.
4. **Implement and test:** Change the PLC/HMI configuration and verify the alarm activates and clears correctly, including on-delay, deadband, and priority.
5. **Update documentation:** MADB, ARP, displays, and training material, all at the new revision.
6. **Inform operators:** Brief affected operators before the change goes live.
7. **Review:** Check performance after the change.

Version-control the MADB and ARPs with revision numbers and approval metadata. The PLC program revision, HMI project revision, and MADB revision should be traceable to each other.

### Operator Training and Feedback

- Train operators on the alarm philosophy (priority meanings, what acknowledge and shelve do), the HMI alarm tools, and key ARPs.
- Use simulators or scenario drills for high-priority and rare alarms so response is practiced before it is needed.
- Provide a simple route for operators to report a nuisance, unclear, or incorrect alarm, and track each report to a documented outcome. Operators often identify problems before the KPIs do.

### Common Pitfalls

- **Documentation drift:** The PLC configuration changes but the MADB and ARPs are not updated.
- **Alarms without actions:** Alarms that have no defined operator response should be reclassified as events or removed.
- **ARPs too long:** Procedures that cannot be read in the time available will not be used.
- **Uncontrolled shelving:** Shelving with no authorization, reason, or time limit hides real problems.
- **Acknowledge-only behavior:** Operators acknowledge without investigating when alarm volume is high. Reduce volume rather than blame the operator.
- **Poor timestamps:** Unsynchronized clocks make sequence-of-events analysis unreliable.
- **No post-event review:** Records exist but are never used to improve the system.

### Best Practices Checklist

- Every alarm has a MADB entry, a documented consequence, and an operator action.
- Response time margin ($T_{margin}$) is calculated and recorded for each prioritized alarm.
- ARPs are one page or less and reachable from the HMI in one action.
- Alarm states are held in the PLC and event pulses are time-stamped at the source.
- Shelving, suppression, and out-of-service actions require authorization and are logged and reviewed.
- Alarm KPIs are reported regularly and compared with the philosophy targets.
- All changes follow a documented change process with test evidence.
- Operators are trained, and their feedback is tracked to closure.

**Conclusion**

Operator response and alarm documentation turn alarm detection into dependable action. The PLC provides consistent state handling and accurate time-stamped events, the MADB and ARPs define why each alarm exists and what to do about it, and the logs and performance reports show whether the system works in practice. Keeping these elements aligned under change control is what sustains an effective alarm system over its lifetime.

**Related Topics**

- Alarm Rationalization and Prioritization
- Alarm Philosophy Document Development
- Alarm Shelving, Suppression, and Out-of-Service Management
- Alarm Flood Detection and Mitigation
- Alarm Performance KPIs and Reporting
- Sequence of Events Recording and Time Synchronization
- Management of Change for Alarm Systems
- Alarm Deadbands, On-Delays, and Chattering Reduction
- HMI Alarm Display Design and ISA-101
- Operator Training Simulators and Alarm Drills