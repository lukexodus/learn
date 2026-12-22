## Alarm Shelving and Suppression

### Overview

Alarm shelving and alarm suppression are the mechanisms that **temporarily prevent an alarm from being annunciated to the operator** even though its underlying condition may still exist. They exist because real alarm systems contain alarms that are, for a period of time, either not meaningful or actively harmful to operator attention: an instrument that has failed and is awaiting repair, equipment that is intentionally out of service, or a condition that is expected during a particular operating state.

ANSI/ISA-18.2 and IEC 62682 distinguish three related but different mechanisms:

- **Shelving**: a *manual*, *operator-initiated* temporary suppression of an alarm. It is performed from the operator interface through a controlled method, usually with a reason and a time limit, and the alarm returns automatically when the shelving period ends.
- **Suppression by design**: *automatic*, *logic-driven* suppression of an alarm based on process or equipment conditions, defined during alarm rationalization and implemented in the control system. Examples are inhibiting a low-flow alarm while its pump is intentionally stopped.
- **Out-of-service**: a *manual*, *maintenance-initiated* removal of an alarm from active evaluation, normally through a work-permit process, for equipment that is being repaired or isolated.

All three must be **controlled, visible, time-limited where appropriate, and auditable**. Uncontrolled suppression is one of the most common root causes of alarm system degradation and has appeared as a contributing factor in industrial incident investigations. This reference covers the definitions, the ISA-18.2 state model, design rules, classification-driven restrictions, PLC implementation in Structured Text, auditing, performance metrics, and common pitfalls.

### Foundational Concepts

- **Alarm state**: the condition of an alarm within the alarm state model (for example Normal, Unacknowledged, Acknowledged, Return-to-Normal Unacknowledged, Shelved, Suppressed by Design, Out of Service).
- **Shelving**: the operator-initiated temporary removal of an alarm from the active alarm list, with automatic return after a set time.
- **Unshelving**: the return of a shelved alarm to normal evaluation, either manually by the operator or automatically when the shelve timer expires.
- **Suppressed by design**: an alarm automatically inhibited by logic according to a documented design rule. Its annunciation is blocked while the suppression condition is true.
- **Out of service (OOS)**: an alarm removed from service, typically for maintenance, with administrative authorization (for example a work order or permit).
- **Alarm annunciation**: the presentation of an alarm to the operator through visual, audible, or other indication.
- **Highly managed alarm**: an alarm subject to stricter requirements, often belonging to a Safety, Environmental, or similar class. These usually have restricted or prohibited shelving.
- **Alarm class**: a grouping of alarms with common management requirements. Class rules commonly determine whether shelving is permitted and who may approve it.
- **Alarm philosophy**: the site document that defines allowed shelving, suppression, and out-of-service practices, approval levels, time limits, and audit requirements.
- **Alarm bypass**: a general term sometimes used informally. In functional-safety contexts, *bypass* refers to overriding a safety function and is governed by IEC 61511 procedures, which are separate from alarm shelving.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (2009, revised 2016) | Defines the alarm state model including Shelved, Suppressed by Design, and Out of Service, and requires control and monitoring of these states |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-TR18.2.4 | Technical report on enhanced and advanced alarm methods, including state-based alarming and suppression |
| ISA-TR18.2.6 | Technical report addressing alarm systems for batch and discrete processes |
| EEMUA 191 | Guidance covering alarm suppression, including the need for control and a means of tracking suppressed alarms |
| IEC 61511 / IEC 61508 | Functional safety. Bypassing of safety instrumented functions follows these standards and the site's safety procedures |
| ISA-101 | HMI design, relevant to how shelved and suppressed states are indicated to the operator |

**Note:** Details differ between standard editions and between site philosophies. Confirm all numeric limits (shelve durations, counts, approval levels) against your organization's alarm philosophy.

### Distinguishing the Mechanisms

| Attribute | Shelving | Suppression by Design | Out of Service |
| --- | --- | --- | --- |
| Initiated by | Operator | Control logic (automatic) | Maintenance or authorized personnel |
| Trigger | Operator judgment, such as a nuisance or a known fault | Process or equipment state defined in rationalization | Equipment removal, repair, or isolation |
| Duration | Time-limited, returns automatically | While the design condition is true | Until returned to service by authorization |
| Authorization | Per class and philosophy, may need a reason or supervisor | Approved through rationalization and management of change | Work permit or maintenance order |
| Visibility | Operator sees a shelved list with remaining time | Operator may see a suppressed list or indicator | Listed as out-of-service |
| Typical use | Nuisance alarm during a shift, instrument failure with a repair pending | Alarms not meaningful in a given mode | Instrument or equipment removed for maintenance |
| Audit record | Who, when, why, duration | Rule definition and change records | Permit reference, who, when |

An alarm that is *shelved* still exists in the system and its state changes are normally still recorded. An alarm that is *out of service* is typically no longer evaluated for annunciation, so conditions occurring during that period may be missed unless the system records them separately.

### Alarm State Model

The following state model shows how Normal, Shelved, Suppressed by Design, and Out-of-Service states relate to the active alarm states. Actual implementations vary between systems.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> UnackAlarm : condition true after delays
    UnackAlarm --> AckAlarm : operator acknowledges
    UnackAlarm --> RTNUnack : condition clears
    AckAlarm --> Normal : condition clears
    RTNUnack --> Normal : operator acknowledges
    Normal --> Shelved : operator shelves, authorized
    UnackAlarm --> Shelved : operator shelves, authorized
    AckAlarm --> Shelved : operator shelves, authorized
    Shelved --> Normal : timeout or manual unshelve, condition clear
    Shelved --> UnackAlarm : timeout or manual unshelve, condition still true
    Normal --> SuppressedByDesign : suppression logic true
    SuppressedByDesign --> Normal : suppression logic false, condition clear
    SuppressedByDesign --> UnackAlarm : suppression logic false, condition still true
    Normal --> OutOfService : maintenance authorization
    OutOfService --> Normal : returned to service
```

Key behaviors in this model:

- When a shelved or suppressed alarm leaves its state while its condition is still true, it **re-annunciates** as a new unacknowledged alarm. Returning it silently to Acknowledged would hide a real active condition.
- Out-of-service return requires an explicit action, and the system should verify the condition state at that moment.

### Shelving

#### Purpose and Appropriate Use

Shelving is designed for situations where an alarm is **temporarily a distraction** and the operator has judged that it should not occupy the alarm list for a defined period. Typical legitimate uses include:

- A nuisance alarm identified during a shift that has been queued for rationalization or tuning.
- A known failed or drifting instrument, with a work request raised and the process being managed by other indications.
- An alarm that is irrelevant because of a temporary abnormal operating arrangement, where no suppression-by-design rule exists yet.

Shelving is **not** a substitute for fixing the alarm. Each shelved alarm should be linked to an action that will remove the need for shelving, such as a work order or a rationalization review.

#### Shelving Requirements

Common requirements from ISA-18.2 and typical alarm philosophies include:

1. **Controlled access**: only authorized operators (by role or login level) can shelve, and the permission can depend on alarm class and priority.
2. **Reason recording**: the operator selects or enters a reason, and the system records who, when, and why.
3. **Time limit**: a maximum shelve duration is enforced and the alarm automatically unshelves at expiry.
4. **Visibility**: a dedicated shelved-alarm list shows every shelved alarm, with the remaining time, so the operator and supervisors can see what is hidden.
5. **Re-annunciation**: when the alarm returns from the shelved state, it annunciates again if the condition is still true.
6. **Class restrictions**: shelving may be restricted or prohibited for highly managed classes, and higher-priority alarms may require additional approval.
7. **Auditing**: all shelve and unshelve actions are logged and reviewed regularly.

#### Shelve Duration Design

A single fixed duration is simple but may not fit all alarms. A common approach is to define **maximum durations per priority or class**, with the operator selecting a duration up to that maximum.

Illustrative example (site-specific, defined in the alarm philosophy):

| Class / Priority | Shelving permitted | Maximum duration | Approval |
| --- | --- | --- | --- |
| Safety class | Not permitted from the operator interface | Not applicable | Use the controlled bypass procedure |
| Environmental class | Permitted only with supervisor approval | 4 h | Shift supervisor |
| Asset protection, High | Permitted with reason | 8 h | Operator, supervisor notified |
| General, Medium | Permitted with reason | 12 h | Operator |
| General, Low | Permitted with reason | 24 h | Operator |
| Diagnostic | Permitted with reason | 24 h | Operator |

These values are illustrative. They must come from the site philosophy and risk assessment.

The remaining time on a shelve timer is computed as:

$$t_{remaining} = t_{shelve,max} - (t_{now} - t_{shelve,start})$$

The alarm unshelves when $t_{remaining} \leq 0$.

#### Shelving Workflow

```mermaid
flowchart TD
    A["Operator identifies nuisance or failed alarm"] --> B{"Class allows shelving?"}
    B -- No --> X["Use controlled bypass or maintenance process"]
    B -- Yes --> C["Operator selects reason and duration"]
    C --> D{"Duration within class maximum?"}
    D -- No --> E["Reject request or require supervisor approval"]
    D -- Yes --> F["Controller sets shelved state and starts timer"]
    F --> G["Alarm hidden from active list and shown in shelved list"]
    G --> H["Work request or rationalization action raised"]
    H --> I{"Timer expired or manual unshelve?"}
    I -- No --> G
    I -- Yes --> J{"Condition still true?"}
    J -- Yes --> K["Alarm re-annunciates as unacknowledged"]
    J -- No --> L["Alarm returns to normal"]
    K --> M["Log event and review in periodic shelving audit"]
    L --> M
```

#### Shelving Limits

- Limit the **number of alarms an operator may have shelved at once** to the extent the philosophy specifies, and trigger a notification when a threshold is exceeded.
- Prevent **re-shelving loops** in which an operator shelves the same alarm again and again to avoid addressing it. A repeated-shelve counter, or required supervisor approval after repeated shelving, discourages this.
- Do not allow shelving to clear the **latched or first-out information** that investigators need after an upset.

### Suppression by Design

#### Purpose

Suppression by design removes alarms that are **expected, consequential, or meaningless** in a specific operating state. It reduces nuisance alarms and alarm floods without relying on operators to take manual action. It is closely related to **state-based alarming** and **conditional alarming**.

#### Typical Suppression Scenarios

| Scenario | Example | Suppression condition |
| --- | --- | --- |
| Equipment not running | Low discharge pressure alarm on a pump | Pump run feedback is false |
| Start-up transient | Low flow on a new run before flow establishes | Time since start is less than a defined start-up period |
| Operating mode | Temperature deviation during batch heating phase | Recipe phase equals heating |
| Consequential alarms | Many downstream alarms following a main trip | Upstream trip active |
| Maintenance isolation | Alarms from an isolated section | Isolation state is true, via an approved interlock |
| Shutdown | Low level alarms when a tank is deliberately emptied | Plant mode equals shutdown |

#### Design Rules

1. **Document each rule** in the master alarm database with its justification, the suppression condition, and the approver.
2. **Suppress only what the operator cannot or need not act on** in that state. Never suppress an alarm that protects against a consequence that remains possible during the state.
3. **Use reliable conditions.** If the suppression condition depends on a single instrument, its failure could keep an alarm suppressed. Consider fail-safe behavior: if the condition signal quality is bad, do **not** suppress.
4. **Keep suppression visible.** Operators should be able to see which alarms are currently suppressed and why, typically on a dedicated list or indicator.
5. **Prevent operator override** of design suppression from the HMI. Changes are engineering actions under change control.
6. **Limit the suppression scope.** Suppress the specific alarm for the specific state rather than whole areas.
7. **Re-evaluate on exit.** When the suppression condition becomes false and the alarm condition is still true, the alarm annunciates.
8. **Test both directions**: the alarm is suppressed when intended, and the alarm is **not** suppressed when it should annunciate.

#### Suppression Delay After Start-up

A common pattern suppresses a low-flow or low-pressure alarm for a defined time after a pump start. The suppression period must be shorter than the time it takes for a genuine failure to cause a consequence:

$$T_{supp} < t_{avail}$$

and it should reflect the actual establishment time of the process variable:

$$T_{supp} \geq T_{establish} + T_{margin}$$

where $T_{establish}$ is the measured time for the variable to reach normal operating values after start, and $T_{margin}$ is a safety margin.

**Example:** A pump takes about 8 s to build discharge pressure. A margin of 4 s is added, so $T_{supp} = 12$ s. The consequence (dry-running damage) takes roughly 60 s to develop, so $12 \ll 60$ and the suppression window is acceptable.

#### Suppression by Design Versus Delay

An on-delay filters short transients on a *persistent signal*. Suppression by design blocks the alarm because of a *known state*. They are complementary. Using long on-delays to emulate state-based suppression is poor practice, because the delay also applies in normal operation where the alarm should be fast.

### Out of Service

#### Purpose

Out-of-service removes an alarm from active evaluation because the associated equipment or instrument is **intentionally removed from operation**, for example during calibration, repair, or replacement. The status must be formally authorized and visible.

#### Requirements

- **Authorization**: normally tied to a work permit or maintenance order, with an identified person and reason.
- **Visibility**: the alarm appears in an out-of-service list and the equipment display shows the status.
- **Duration tracking**: the system records how long the alarm has been out of service and flags long durations for review.
- **Return to service**: an explicit action, with a check of the current condition. If the condition is still true on return, the alarm annunciates.
- **Compensating measures**: where the alarm protects against a significant consequence, the permit should document compensating controls such as additional monitoring or manual checks.
- **Reconciliation**: during audits, the out-of-service list is compared against open work orders so that no alarm remains out of service without a valid reason.

#### Shelved Versus Out of Service

| Question | Shelved | Out of Service |
| --- | --- | --- |
| Is the equipment or instrument physically unavailable? | Not necessarily | Typically yes |
| Who decides? | Operator (within rules) | Maintenance or authorized personnel |
| Is it time-limited automatically? | Yes | Normally not, tracked by administrative review |
| Is the condition still evaluated? | Yes, internally | Often no |

### Interaction with Priority and Class

Alarm class and priority determine whether and how each mechanism is allowed. The following matrix is illustrative.

| Class | Shelving | Suppression by design | Out of service |
| --- | --- | --- | --- |
| Safety | Prohibited or restricted to formal bypass procedure | Permitted only through rationalization with safety review | Permitted only with formal permit and compensating measures |
| Environmental | Restricted, supervisor approval | Permitted through rationalization | Permit required |
| Quality / GMP | Restricted, record and reason required | Permitted through validated change control | Permit required, deviation record may be required |
| Asset protection | Permitted with reason and limits | Permitted through rationalization | Permit required |
| General process | Permitted with reason | Permitted through rationalization | Permit required |
| Diagnostic | Permitted with reason | Permitted through rationalization | Permit required |

Alarms generated by a safety instrumented system, and the bypassing of safety instrumented functions, are governed by IEC 61511 and the site's safety procedures. These are separate from ordinary alarm shelving, and **must not** be handled with ordinary shelving features.

### Data Model

The following IEC 61131-3 Structured Text declarations are a vendor-neutral pattern. Syntax details vary between platforms, so adapt to your environment.

```st
TYPE E_SuppressReason :
(
    None            := 0,
    NuisanceAlarm   := 1,
    InstrumentFault := 2,
    TemporaryProcess:= 3,
    Other           := 9
) INT;
END_TYPE

TYPE ST_ShelveRule :
STRUCT
    AllowShelve     : BOOL;      // derived from alarm class
    MaxShelveTime   : TIME;      // maximum allowed duration
    NeedsSupervisor : BOOL;      // approval required
END_STRUCT
END_TYPE

TYPE ST_ShelveStatus :
STRUCT
    Shelved         : BOOL;
    Reason          : E_SuppressReason;
    StartTimeMs     : ULINT;      // timestamp source is platform specific
    DurationMs      : UDINT;      // approved duration
    RemainingMs     : UDINT;
    ShelveCount     : UINT;       // number of shelve actions, for audit
    UserId          : UINT;       // identifier of requesting user
END_STRUCT
END_TYPE
```

Timestamp functions and data types (`ULINT`, system time access) differ between platforms. Replace them with the available system-time mechanism.

### PLC Implementation

#### Shelving Function Block

The block below accepts a shelve request, validates it against the class rule, runs a timer, and returns the alarm to evaluation automatically at expiry. It uses elapsed time accumulated from a consistently called task, which avoids dependence on a platform-specific absolute clock.

```st
FUNCTION_BLOCK FB_AlarmShelve
VAR_INPUT
    ShelveReq        : BOOL;               // operator request (rising edge)
    UnshelveReq      : BOOL;               // operator request to unshelve (rising edge)
    ReqDuration      : TIME;               // requested duration
    ReqReason        : E_SuppressReason;
    SupervisorOK     : BOOL;               // supervisor approval input if required
    AuthOperator     : BOOL;               // operator has permission to shelve
    CondActive       : BOOL;               // alarm condition after delays
    CycleTime        : TIME := T#100ms;    // execution period of the calling task
END_VAR
VAR_IN_OUT
    Rule             : ST_ShelveRule;
END_VAR
VAR_OUTPUT
    Shelved          : BOOL;
    Rejected         : BOOL;               // one-scan pulse if request denied
    Remaining        : TIME;
    Reason           : E_SuppressReason;
    ReAnnunciate     : BOOL;               // one-scan pulse when alarm returns while condition true
    ShelveCount      : UINT;
END_VAR
VAR
    rtShelve         : R_TRIG;
    rtUnshelve       : R_TRIG;
    elapsed          : TIME;
    approved         : TIME;
END_VAR

rtShelve(CLK := ShelveReq);
rtUnshelve(CLK := UnshelveReq);

Rejected     := FALSE;
ReAnnunciate := FALSE;

// 1. Process a new shelve request
IF rtShelve.Q AND NOT Shelved THEN
    IF AuthOperator
       AND Rule.AllowShelve
       AND (ReqDuration > T#0s)
       AND (ReqDuration <= Rule.MaxShelveTime)
       AND ((NOT Rule.NeedsSupervisor) OR SupervisorOK) THEN

        Shelved     := TRUE;
        approved    := ReqDuration;
        elapsed     := T#0s;
        Reason      := ReqReason;
        ShelveCount := ShelveCount + 1;
    ELSE
        Rejected := TRUE;
    END_IF;
END_IF;

// 2. Run the timer while shelved
IF Shelved THEN
    elapsed   := elapsed + CycleTime;
    Remaining := approved - elapsed;

    // Manual unshelve or automatic expiry
    IF rtUnshelve.Q OR (elapsed >= approved) THEN
        Shelved := FALSE;
        Remaining := T#0s;
        Reason := E_SuppressReason.None;
        // Re-annunciate if the condition is still active
        IF CondActive THEN
            ReAnnunciate := TRUE;
        END_IF;
    END_IF;
ELSE
    Remaining := T#0s;
END_IF;
```

Implementation notes:

- Accumulating `CycleTime` assumes the block is called once per task cycle at a stable period. If the task period varies (for example, during overruns), accumulated time can drift from real time. For long durations, compare against a real-time clock or use a platform timestamp function.
- Shelved state should be stored in **retentive** memory if the shelve should survive a controller restart. The site philosophy should state whether it should. Many sites choose to clear shelving on a restart so that all alarms start visible [Inference, site-dependent].
- TIME arithmetic and comparison are supported by most IEC 61131-3 runtimes, but overflow behavior for long durations differs. Verify on the target platform.
- The `Rejected` pulse should drive a message to the operator explaining why the request was denied.

#### Suppression by Design Function Block

This block evaluates a documented suppression rule with a post-start timer and a **fail-safe** quality check: if the condition signal is untrustworthy, suppression is released.

```st
FUNCTION_BLOCK FB_AlarmSuppress
VAR_INPUT
    EquipRunning     : BOOL;     // running feedback
    SigGood          : BOOL;     // quality of the running feedback
    StartupTime      : TIME;     // suppression window after start
    ModeSuppress     : BOOL;     // e.g. operating mode where alarm is not meaningful
END_VAR
VAR_OUTPUT
    Suppressed       : BOOL;
    SuppressReasonNotRunning : BOOL;
    SuppressReasonStartup    : BOOL;
    SuppressReasonMode       : BOOL;
END_VAR
VAR
    tonStart         : TON;
END_VAR

// Timer measures how long the equipment has been running
tonStart(IN := EquipRunning AND SigGood, PT := StartupTime);

// Reasons are evaluated only when the control signal is trustworthy
SuppressReasonNotRunning := SigGood AND NOT EquipRunning;
SuppressReasonStartup    := SigGood AND EquipRunning AND NOT tonStart.Q;
SuppressReasonMode       := ModeSuppress;

// Fail-safe: if quality is bad, equipment-based suppression is released
Suppressed := SuppressReasonNotRunning
           OR SuppressReasonStartup
           OR SuppressReasonMode;
```

If `SigGood` is FALSE, the two equipment-based reasons evaluate to FALSE and the alarm is not suppressed by them. `ModeSuppress` is assumed to come from a validated mode signal and should itself be quality-checked in a real project.

#### Integrating Shelving and Suppression with the Alarm Block

The shelve and suppress outputs feed the alarm function block. The following program fragment shows the combination for one alarm and produces a single annunciation decision.

```st
PROGRAM PRG_AlarmChannel
VAR
    // Instances
    fbSupp     : FB_AlarmSuppress;
    fbShelve   : FB_AlarmShelve;
    fbAlarm    : FB_LimitAlarm;   // limit, deadband, and delay block
    ruleCfg    : ST_ShelveRule := (AllowShelve := TRUE, MaxShelveTime := T#8h, NeedsSupervisor := FALSE);
    alarmCfg   : ST_AlarmLimitCfg;

    // Inputs (mapped from I/O, HMI, or other logic)
    pumpRun, pumpRunGood : BOOL;
    flowPV               : REAL;
    flowGood             : BOOL;
    hmiShelveReq, hmiUnshelveReq, opAuth, supOK, ack : BOOL;
    hmiDuration          : TIME;
    hmiReason            : E_SuppressReason;
    oos                  : BOOL;      // out-of-service flag set under permit

    // Outputs
    Annunciate, Unacked  : BOOL;
    rtActive             : R_TRIG;
    rtAck                : R_TRIG;
END_VAR

// 1. Evaluate suppression by design
fbSupp(EquipRunning := pumpRun, SigGood := pumpRunGood,
       StartupTime := T#12s, ModeSuppress := FALSE);

// 2. Evaluate limit alarm with design suppression and OOS applied before delays
fbAlarm(PV := flowPV, PVGood := flowGood, ScanTime := T#100ms,
        Suppress := fbSupp.Suppressed OR oos, Cfg := alarmCfg);

// 3. Evaluate shelving using the delayed condition
fbShelve(ShelveReq := hmiShelveReq, UnshelveReq := hmiUnshelveReq,
         ReqDuration := hmiDuration, ReqReason := hmiReason,
         SupervisorOK := supOK, AuthOperator := opAuth,
         CondActive := fbAlarm.Active, CycleTime := T#100ms, Rule := ruleCfg);

// 4. Acknowledgment tracking
rtActive(CLK := fbAlarm.Active AND NOT fbShelve.Shelved);
rtAck(CLK := ack);
IF rtActive.Q OR fbShelve.ReAnnunciate THEN
    Unacked := TRUE;
ELSIF rtAck.Q THEN
    Unacked := FALSE;
END_IF;

// 5. Final annunciation decision
Annunciate := (fbAlarm.Active OR Unacked) AND NOT fbShelve.Shelved;
```

Design points in this arrangement:

- Design suppression and out-of-service are applied **before the delay timers**, so a suppressed alarm does not accumulate on-delay time.
- Shelving is applied **after** the alarm condition, because a shelved alarm should still be evaluated internally for logging and for re-annunciation at expiry.
- The suppress and shelve states are exposed as outputs so the HMI can list them.

#### Event Logging

Every state transition should generate a time-stamped record. A minimal logging pattern detects transitions and writes them to a buffer or event queue.

```st
FUNCTION_BLOCK FB_AlarmEventLog
VAR_INPUT
    Shelved      : BOOL;
    Suppressed   : BOOL;
    OutOfService : BOOL;
    TagId        : UINT;
END_VAR
VAR_OUTPUT
    EventCode    : INT;      // 0 none, 1 shelved, 2 unshelved, 3 suppressed, 4 unsuppressed, 5 OOS, 6 returned
    EventPulse   : BOOL;     // one-scan pulse, consumed by the logging mechanism
END_VAR
VAR
    rtShelve, ftShelve   : R_TRIG;
    rtSupp, ftSupp       : R_TRIG;
    rtOos, ftOos         : R_TRIG;
    ftShelveF            : F_TRIG;
    ftSuppF              : F_TRIG;
    ftOosF               : F_TRIG;
END_VAR

rtShelve(CLK := Shelved);   ftShelveF(CLK := Shelved);
rtSupp(CLK := Suppressed);  ftSuppF(CLK := Suppressed);
rtOos(CLK := OutOfService); ftOosF(CLK := OutOfService);

EventCode  := 0;
EventPulse := FALSE;

IF      rtShelve.Q  THEN EventCode := 1; EventPulse := TRUE;
ELSIF   ftShelveF.Q THEN EventCode := 2; EventPulse := TRUE;
ELSIF   rtSupp.Q    THEN EventCode := 3; EventPulse := TRUE;
ELSIF   ftSuppF.Q   THEN EventCode := 4; EventPulse := TRUE;
ELSIF   rtOos.Q     THEN EventCode := 5; EventPulse := TRUE;
ELSIF   ftOosF.Q    THEN EventCode := 6; EventPulse := TRUE;
END_IF;
```

If several transitions occur in the same scan, this simplified version records only the first. A production design should use a queue so no transition is lost. Time-stamping is normally supplied by the HMI/SCADA or historian, or by the controller's sequence-of-events (SOE) capability where available.

### Worked Example

A cooling-water pump P-401 feeds a heat exchanger. A low-flow alarm FAL-401 is configured at 40 m³/h. The pump takes about 8 s to establish flow.

**Step 1: Suppression by design**

The alarm is not meaningful when the pump is stopped or in its first seconds of running.

- Suppress while the pump is not running.
- Suppress for 12 s after start (8 s establishment plus 4 s margin).
- Do not suppress if the pump run feedback has bad quality.

**Step 2: Check against time available**

Dry heat exchanger damage develops over roughly 60 s of no flow, so $12\ \text{s} \ll 60\ \text{s}$ and the window is acceptable.

**Step 3: Shelving rule**

FAL-401 is an asset-protection, Medium priority alarm. The philosophy allows shelving with a reason, a maximum of 8 h, and no supervisor approval.

**Step 4: Scenario**

The flow transmitter develops a noisy reading. The operator shelves FAL-401 for 4 h with the reason `InstrumentFault` and raises a work request. After 4 h the alarm unshelves automatically. By then the transmitter has not been repaired and the signal is still below the limit, so the alarm re-annunciates and prompts renewed attention.

**Output**

| Time | Event | Alarm state | Annunciated |
| --- | --- | --- | --- |
| 08:00:00 | Pump stopped | Suppressed by design | No |
| 08:10:00 | Pump started | Suppressed (startup window) | No |
| 08:10:12 | Startup window ends, flow normal | Normal | No |
| 09:30:00 | Noisy transmitter causes alarm | Unacknowledged alarm | Yes |
| 09:31:00 | Operator shelves for 4 h, reason InstrumentFault | Shelved | No |
| 13:31:00 | Shelve timer expires, condition still true | Unacknowledged alarm | Yes |
| 13:35:00 | Operator acknowledges, transmitter replaced under permit | Acknowledged alarm | Yes |
| 14:20:00 | Flow normal after repair | Normal | No |

The shelved period appears in the audit log with the user, reason, and duration, and in the shelved-alarm list during the 4 hours.

### Presentation Requirements

The HMI must make hidden alarms **visible and reviewable**.

| Feature | Description |
| --- | --- |
| Shelved alarm list | Displays tag, description, priority, shelve reason, user, start time, and remaining time |
| Suppressed-by-design list | Displays which alarms are currently suppressed and the active suppression reason |
| Out-of-service list | Displays alarms out of service, the permit reference, the user, and the duration |
| Summary indicators | A counter or banner on the main alarm display showing the number of shelved, suppressed, and out-of-service alarms |
| Unshelve control | A simple method to return an alarm to service before the timer ends |
| Timeout warning | Optional notification shortly before a shelve expires |
| Distinct symbols | Standard symbols for each state, not relying on color alone |
| Operator-visible reasons | Reason text, so the next shift understands why an alarm is hidden |

A shift-handover checklist should include a review of shelved, suppressed, and out-of-service lists, so that hidden alarms are not forgotten.

### Monitoring and Performance Metrics

ISA-18.2 and EEMUA 191 guidance emphasize monitoring the use of suppression mechanisms. Commonly tracked indicators:

| Indicator | Meaning | Typical use |
| --- | --- | --- |
| Number of currently shelved alarms | Instantaneous count | Notification above a threshold |
| Average shelve duration | Mean time alarms stay shelved | Detect long-term hiding |
| Shelve frequency per tag | Count of shelve actions | Identifies chronic nuisance alarms for rationalization |
| Repeated shelving | The same alarm shelved many times | Trigger a rationalization review |
| Number of currently suppressed by design | Instantaneous count | Verify that it matches the expected plant state |
| Number out of service | Count and duration | Reconcile against work orders |
| Long-duration OOS | Alarms out of service beyond a defined time | Escalate for resolution |
| Shelved alarms by class | Count per class | Confirm restricted classes are not being shelved |

The fraction of the configured alarm population that is hidden at a given time is:

$$f_{hidden} = \frac{N_{shelved} + N_{suppressed} + N_{OOS}}{N_{configured}} \times 100\%$$

**Example:** A system has 600 configured alarms, with 9 shelved, 24 suppressed by design in the current plant state, and 4 out of service.

$$f_{hidden} = \frac{9 + 24 + 4}{600} \times 100\% = 6.2\%$$

A high value, or a value that rises over time, warrants investigation. Note that the suppressed-by-design count legitimately varies with plant state, so the meaningful trend usually focuses on shelved and out-of-service counts. Any numeric target is site-defined [Inference].

The average shelve duration over $n$ shelve events with durations $d_i$ is:

$$\bar{d} = \frac{1}{n}\sum_{i=1}^{n} d_i$$

A rising average duration suggests that shelving is being used as a long-term workaround rather than a temporary measure.

### Auditing and Management of Change

- **Periodic audit**: review the shelved, suppressed, and out-of-service history. Check who shelved what, for how long, with what justification, and whether follow-up actions were completed.
- **Rationalization feedback**: alarms that are frequently shelved should be re-examined. Typical outcomes are tuning the limit, adding a deadband or delay, adding a suppression-by-design rule, or removing the alarm.
- **Suppression rule changes** are changes to alarm configuration and follow the management-of-change process, with additional review for Safety, Environmental, and Quality classes.
- **Authorization lists**: review operator permissions to shelve, and make sure that class-based restrictions are still correct.
- **Reconciliation with maintenance**: compare out-of-service alarms with open work orders and permits.
- **Commissioning tests**: verify suppression conditions in both directions and verify that class restrictions actually block prohibited shelving.
- **Records**: retain logs for the period required by the site and any applicable regulations.

### Common Pitfalls

- **Shelving as a permanent fix**: nuisance alarms remain shelved or are re-shelved indefinitely instead of being rationalized.
- **No time limit**: alarms shelved with no automatic return disappear from awareness.
- **Silent return**: a shelved or suppressed alarm becomes acknowledged without ever re-annunciating, hiding a still-active condition.
- **Shelving allowed on highly managed alarms** that should follow a stricter procedure.
- **Operator-editable suppression logic**: suppression-by-design rules that can be changed from runtime screens without change control.
- **Suppression conditions that fail unsafe**: a bad-quality or frozen signal keeps an alarm suppressed.
- **Over-broad suppression**: suppressing an entire area when only one alarm needs it, hiding genuine abnormal conditions.
- **Invisible hidden alarms**: no shelved or suppressed list, so operators and supervisors are unaware of what is hidden.
- **Missing reasons**: no recorded reason, so the next shift cannot judge whether the shelve is still valid.
- **Using out-of-service without a permit**, so alarms remain disabled with no tracking.
- **Confusing alarm shelving with safety bypass**: safety function bypasses require their own controlled procedures and must not be handled through ordinary shelving.
- **Suppression emulated with excessive delays**: long on-delays that slow the alarm during normal operation.
- **Shelve state lost or retained unintentionally on restart**: the behavior after a controller restart is not specified or tested.
- **Task period drift**: shelve timers based on accumulated scan time that drift when task timing is not consistent.
- **Unlogged transitions**: no audit trail of who shelved what and when.

### Platform Notes

Behavior and features differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (ALMD / ALMA, FactoryTalk Alarms and Events)**: the alarm instructions include shelve, suppress, and disable-type controls, with operator-initiated and programmatic commands. Exact behavior, member names, and timeout capabilities are version-dependent [Unverified]. Consult the product documentation.
- **Siemens (TIA Portal / WinCC)**: WinCC provides mechanisms to disable or hide alarms, and shelving-like behavior is configured at the HMI level in some variants. How the state is propagated to the controller differs between versions and variants [Unverified].
- **CODESYS-based controllers**: the Alarm Manager supports enabling and disabling alarms and alarm groups. Features for timed shelving and audit depend on the runtime and licensing, so custom logic like that shown above is common.
- **Where native support exists**, prefer the platform's alarm objects and their built-in audit trail. Where it does not, implement shelving in controlled PLC logic with a clear data model, and keep a single authoritative source of shelve state to avoid HMI and controller disagreement.
- **Cybersecurity and access control**: shelving authorization depends on authenticated user roles. Verify that role checks are enforced in the HMI/SCADA layer and, where applicable, in the controller.

**Key Points**

- **Shelving** is manual, operator-initiated, time-limited suppression. **Suppression by design** is automatic, logic-driven suppression. **Out of service** is maintenance-authorized removal of an alarm from evaluation.
- Every form of suppression must be **controlled, visible, auditable, and justified**.
- Shelved and suppressed alarms must **re-annunciate** when they return to service if their condition is still true.
- Alarm class and priority decide whether each mechanism is permitted, with restricted or prohibited shelving for highly managed classes.
- Suppression-by-design rules should **fail safe**: bad-quality condition signals must release the suppression.
- Apply suppression and out-of-service before delay timers, and keep shelving downstream so the condition continues to be evaluated.
- Maintain shelved, suppressed, and out-of-service lists on the HMI, and review them at shift handover.
- Track shelve counts, durations, and repeated shelving, and feed chronic cases back into rationalization.
- Bypassing safety instrumented functions follows IEC 61511 procedures and is separate from alarm shelving.

**Conclusion**

Alarm shelving and suppression give operators and engineers controlled ways to keep the alarm list meaningful when an alarm is temporarily unhelpful. Their value depends entirely on the controls around them: documented rules, class-based restrictions, time limits, visible lists, re-annunciation, audit trails, and follow-up actions that eliminate the underlying cause. When implemented with these controls in PLC logic and the HMI, they reduce nuisance load without hiding hazards. When implemented without them, they quietly erode the alarm system's protective function.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm priority and classification
- Alarm limits, deadbands, and delays
- State-based and conditional alarming
- Chattering, repeating, and stale alarm remediation
- Alarm flood detection and suppression strategies
- First-out and consequential alarm handling
- Highly managed alarms and safety instrumented system interfaces
- Bypass and override management for safety functions
- Alarm audit, logging, and historian integration
- HMI alarm list design and ISA-101 presentation
- Management of change and work permit integration for alarm configuration