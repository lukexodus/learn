## Alarm Displays on HMI


### Overview

An **alarm display** is the part of an HMI that tells operators an abnormal condition needs attention, identifies what and where it is, shows how urgent it is, and provides the means to acknowledge and respond. Alarm displays include the alarm banner, alarm summary, alarm history/journal, alarm indicators on process graphics, and device-level alarm views.

The **alarm lifecycle** is the sequence of states an alarm passes through. Alarm display design is largely about presenting each state clearly and giving the operator the right controls at each point.

**Key Points**

- An alarm display is an operator decision-support tool, not a data log. Every alarm presented should require an operator response.
- Alarm philosophy is defined by the site's alarm management standard. ANSI/ISA-18.2 (Management of Alarm Systems for the Process Industries) and IEC 62682 define the lifecycle, and ANSI/ISA-101.01 covers HMI design. EEMUA 191 provides widely used performance guidance.
- Alarm generation (limits, deadbands, delays) usually belongs in the PLC or the alarm server, while the HMI is responsible for presentation, acknowledgment, filtering, and navigation.
- Alarm displays support operations but are not a safety function. Safety-instrumented functions must be implemented in safety-rated logic and hardwired protection, independent of HMI state.
- Feature names, configuration steps, and defaults vary by vendor and software version. Verify against the documentation of the platform in use.

### Alarm Concepts and Terminology

| Term | Definition |
| --- | --- |
| Alarm | An audible and/or visible indication that an abnormal condition requires a timely operator response |
| Event | A recorded occurrence that does not require operator action (for example, a mode change or login) |
| Alert/Notification | Information that does not need immediate action; handled separately from alarms in many designs |
| Priority | The relative urgency/consequence ranking of an alarm |
| Setpoint/Limit | The process value threshold that triggers the alarm (for example, High, High-High) |
| Deadband | A margin around the limit that prevents repeated activation from noise |
| On-delay / Off-delay | A time the condition must persist before activation or clearing |
| Acknowledge | An operator action confirming that the alarm has been seen |
| Return to normal (RTN) | The condition has cleared |
| Shelving | Temporary, operator-initiated suppression of an alarm, with a time limit and logging |
| Suppression | Designed or conditional hiding of alarms (for example, state-based suppression) |
| Out-of-service | Alarm removed from service by an authorized process, typically under change control |
| Chattering alarm | An alarm that repeatedly activates and clears in a short period |
| Stale alarm | An alarm that remains active for an extended period (a commonly cited guideline is over 24 hours) |
| Flood | A large number of alarms in a short period (a commonly cited guideline is more than 10 alarms in 10 minutes per operator) |

### Alarm States

The state model combines the **condition** (active or cleared) with the **acknowledgment** status (acknowledged or unacknowledged). The following is the common basic model, and extended models in ISA-18.2 add shelved, suppressed-by-design, and out-of-service states.

| State | Condition | Acknowledged | Typical Display |
| --- | --- | --- | --- |
| Normal | Cleared | n/a | No indication |
| Active unacknowledged | Active | No | Flashing, audible annunciation |
| Active acknowledged | Active | Yes | Steady (flash stops), audible silenced |
| Returned to normal unacknowledged | Cleared | No | Distinct indication (often a different flash or color) |
| Returned to normal acknowledged | Cleared | Yes | Removed from the active list |

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnack: Condition true after on-delay
    ActiveUnack --> ActiveAck: Operator acknowledges
    ActiveUnack --> RtnUnack: Condition clears
    ActiveAck --> Normal: Condition clears
    RtnUnack --> Normal: Operator acknowledges
    ActiveUnack --> Shelved: Operator shelves
    ActiveAck --> Shelved: Operator shelves
    Shelved --> Normal: Shelve expires and condition is clear
    Shelved --> ActiveUnack: Shelve expires and condition is still true
```

### Alarm Priority and Presentation

Priority is generally assigned from a combination of consequence severity and the time available for the operator to respond. A typical ISA-18.2-style approach uses three or four priority levels, and a commonly cited target distribution for steady-state operation is roughly 80% low, 15% medium, and 5% high (EEMUA 191 guidance, treated as a benchmark rather than a requirement).

| Priority | Typical Meaning | Example Presentation Convention |
| --- | --- | --- |
| Critical/High | Immediate action required, severe consequence | Red, distinct shape, dedicated audible tone |
| Medium | Prompt action required | Yellow/Amber |
| Low | Awareness and routine response | Cyan, white, or a muted tone, as site standard dictates |
| Advisory | Information only | Not shown as an alarm, usually separate |

Presentation rules:

- **Do not rely on color alone.** Combine color with shape, a priority number or letter, and text. Color-vision deficiency is common.
- **Reserve saturated alarm colors for alarms.** ISA-101-style graphics use muted colors for normal conditions so abnormal states stand out. Avoid using alarm colors (red, yellow) for normal equipment states such as "running".
- **Use consistent audible tones** per priority and limit the number of distinct sounds so operators can distinguish them.
- **Use a consistent color-to-priority mapping** across every screen, banner, symbol, and faceplate.

### Alarm Display Components

An alarm system on an HMI normally has several complementary views, each serving a different task.

```mermaid
flowchart TD
    A["PLC / Alarm Server: Detects and timestamps alarms"] --> B["HMI Alarm Engine"]
    B --> C["Alarm Banner: Always visible, top priority"]
    B --> D["Alarm Summary: Active alarms list"]
    B --> E["Alarm History: Journal of events"]
    B --> F["Graphic Indicators: Symbols and faceplates"]
    B --> G["Audible Annunciation"]
    D --> H["Operator Action: Acknowledge, filter, shelve"]
    H --> B
```

#### Alarm Banner

A compact strip, usually at the top or bottom of every screen, that remains visible regardless of the page being shown.

| Feature | Recommendation |
| --- | --- |
| Content | Highest-priority unacknowledged alarms, with tag, short description, priority, and time |
| Count | Show counts per priority and total unacknowledged |
| Interaction | Click to open the alarm summary filtered to the selected alarm |
| Acknowledge | A button for the visible alarm(s), according to site policy |
| Behavior | Must not be hidden by popups (for example, faceplates) |

#### Alarm Summary (Active Alarm List)

The primary working display. It lists all current alarms and unacknowledged returns.

Typical columns:

| Column | Purpose |
| --- | --- |
| Priority | Symbol and number, color-coded |
| Time/Date | Activation timestamp (timestamp source should be defined) |
| Tag/Source | Device or instrumentation tag |
| Description | Short, action-oriented text |
| Value / Limit | Process value and the limit that was exceeded |
| State | Active, acknowledged, returned |
| Area/Unit | For filtering by plant region |
| Acknowledged by/time | Optional, often in a detail view |

Sort and filter options:

- Default sort: **priority first, then newest time first** (a common choice, but follow site policy)
- Filters by area, priority, state, and equipment group
- Operators should only see alarms in their assigned area of responsibility by default

#### Alarm History / Journal

A time-ordered log of alarm activations, acknowledgments, returns, shelving actions, and operator comments. It is used for incident review and performance analysis. It must support filtering by time range, tag, priority, area, and event type, and often supports export.

#### Alarm Indicators on Process Graphics

- Symbols show a state-dependent indicator (for example, a colored border or a priority badge) next to the alarmed device.
- Navigation aids show alarm counts on **overview displays and navigation buttons** so operators can see which areas contain alarms without opening each page.
- Process values with limits may display a limit-violation marker (for example, a letter indicating H, HH, L, LL).

#### Device-Level Alarm View

A faceplate tab that lists only the alarms for that device, along with limits, priorities, enable/disable state, and shelving status. It should link to the plant-wide summary instead of duplicating it. For a deeper treatment of device detail displays, see the topic *Faceplates and Reusable Objects*, which describes parameterized per-device displays bound to a structured tag.

### Alarm Data Model

Alarm information can be sourced in three common ways. Each has different consequences for timestamp accuracy, bandwidth, and scalability.

| Source | Description | Considerations |
| --- | --- | --- |
| HMI-side detection | The HMI compares tag values against limits | Simple, but timestamps reflect the HMI polling time, and alarms are lost if the HMI is offline |
| PLC-generated alarms | PLC logic sets alarm bits (or structures) and the HMI interprets them | Alarm logic is centrally testable, and PLC-based timestamping can give accurate sequence-of-events resolution |
| Native controller alarms | Controller provides alarm and event services (for example, Rockwell ALMD/ALMA instructions, Siemens program alarms, OPC UA Alarms & Conditions) | Typically the most capable, but vendor- and version-dependent |

**Key Points**

- Alarm timestamps should come from the source closest to the event wherever possible, so event sequences remain meaningful.
- Alarm logic that exists only in the HMI is lost if the HMI stops running. Where the process requires alarm detection to continue regardless of HMI state, implement detection in the controller.

### PLC-Side Alarm Structure

A structured alarm data type simplifies both PLC logic and HMI binding. The HMI alarm system can reference the Boolean `Active` member and the associated text.

**Example: Alarm Structure and Analog Alarm Logic (IEC 61131-3 Structured Text)**

```iecst
TYPE UDT_Alarm :
STRUCT
    Active    : BOOL;  // alarm condition (after delay and deadband)
    Ack       : BOOL;  // HMI acknowledge request (momentary)
    Shelved   : BOOL;  // set by shelving logic
    Suppress  : BOOL;  // designed suppression (state-based)
    Priority  : INT;   // 1 = critical, 2 = medium, 3 = low
    Setpoint  : REAL;  // limit value
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_AnalogHighAlarm
VAR_INPUT
    iValue    : REAL;
    iDeadband : REAL;
    iOnDelay  : TIME;
    iEnable   : BOOL;
END_VAR
VAR_IN_OUT
    Alm : UDT_Alarm;
END_VAR
VAR
    xCond   : BOOL;
    tOn     : TON;
END_VAR

// Condition with hysteresis (deadband applies on return to normal)
IF iValue >= Alm.Setpoint THEN
    xCond := TRUE;
ELSIF iValue < (Alm.Setpoint - iDeadband) THEN
    xCond := FALSE;
END_IF;

// On-delay to reject short transients
tOn(IN := xCond AND iEnable AND NOT Alm.Suppress, PT := iOnDelay);

// Active only when delayed condition holds and the alarm is not shelved
Alm.Active := tOn.Q AND NOT Alm.Shelved;
```

**Output**

When `iValue` rises to the setpoint and stays there for `iOnDelay`, `Alm.Active` becomes TRUE. It returns to FALSE only after the value falls below `Setpoint - iDeadband` (or the alarm is shelved or suppressed).

The hysteresis and delay are the main defenses against chattering alarms.

### Deadband and Delay Selection

For a process signal with noise amplitude of approximately $\pm n$ (in engineering units), a deadband smaller than the noise peak-to-peak range allows repeated re-trigger. A simple screening rule is:

$$DB \geq 2n$$

where $DB$ is the deadband. The result is a starting estimate, and actual values should be validated against process dynamics and the site alarm philosophy [Inference: the factor of 2 is a rule of thumb, not a standard requirement].

On-delay should be shorter than the time the operator has to respond, so that it does not consume the response window. A delay is a trade-off between nuisance reduction and detection speed.

### Acknowledgment Behavior

| Model | Description | Considerations |
| --- | --- | --- |
| Individual acknowledge | Operator acknowledges one alarm at a time | Safest for critical alarms, slower during floods |
| Acknowledge visible/selected | Acknowledges alarms in the current view or selection | Common compromise |
| Acknowledge all | Acknowledges every alarm | Risks acknowledging alarms never seen. Many philosophies restrict or forbid it |
| Auto-acknowledge on return to normal | Alarm clears without operator action | Appropriate only for low-priority alarms per site policy |

Best practices:

- Acknowledge should require the operator to have access to the alarm details (for example, a button in the alarm summary rather than a blind global button).
- The acknowledge command should be recorded with user, time, and workstation.
- Where there are multiple operator stations, acknowledgment from one station should silence or update the other stations consistently, according to the system design. Behavior depends on the platform's alarm server architecture.

### Annunciation and Audible Signals

- Use distinct tones for at least critical and non-critical priorities.
- Provide a *silence* control that silences the audible without acknowledging the alarm (platform-dependent).
- Audible devices must be tested periodically, and workstation audio failure should itself be alarmed where the horn matters.
- Avoid continuous audible repetition for low-priority alarms.

### Shelving, Suppression, and Out-of-Service

| Mechanism | Initiated By | Duration | Display Requirement |
| --- | --- | --- | --- |
| Shelving | Operator (permission-controlled) | Time-limited, auto-unshelves | A visible list of shelved alarms and remaining time |
| Designed suppression | Control logic (for example, a pump is stopped, so a low-flow alarm is suppressed) | While the condition holds | Suppressed state indication available to authorized users |
| Out-of-service | Maintenance under change control | Until returned to service | Documented, tracked, and visible in a list |

**Key Points**

- Shelved, suppressed, and out-of-service alarms must remain *discoverable*. A hidden alarm that nobody can find becomes a safety and operational risk.
- Every shelving action should require a reason and be logged.
- Suppression logic should be reviewed, because incorrect suppression can mask real events.

### Alarm Filtering and Area-of-Responsibility

Large plants require filters to ensure each operator sees alarms relevant to their responsibilities.

| Filter | Example Use |
| --- | --- |
| Area / Unit | Operator for Unit 2 sees only Unit 2 alarms by default |
| Priority | Focus on critical alarms during upsets |
| Equipment group | Pumps, tanks, analyzers |
| State | Unacknowledged only, shelved only |
| Time range | History searches |

Filters must be clearly indicated on screen. If a filter is hiding any active alarms, a visible indicator (for example, "Filter active: 14 hidden") is recommended so operators know the list is partial.

### Alarm Message Design

Good alarm text allows rapid recognition and response.

| Guideline | Example |
| --- | --- |
| Identify the equipment or point | `T-101 Level` |
| State the abnormal condition | `High-High` |
| Keep text short and consistent | Fixed word order across the plant |
| Prefer action-oriented messages where possible | `Check feed pump P-101 suction` as a response hint |
| Avoid vague wording | Avoid `Fault`, `Error`, `Problem` with no context |
| Use standard abbreviations | Defined in the alarm philosophy |

A consistent format such as **[Tag] [Condition] [Limit or Value]** simplifies sorting and searching. Detailed response guidance (cause, consequence, corrective action, expected response time) is often stored in a separate **alarm rationalization** record and linked from the display, for example through an "Alarm Help" button.

### Implementation on Common Platforms

The following is a conceptual summary. Product names, editions, and capabilities change between versions, so confirm exact procedures in the platform documentation.

| Platform | Alarm Capability (Conceptual) | Typical Configuration Approach |
| --- | --- | --- |
| Rockwell FactoryTalk View SE | FactoryTalk Alarms and Events, with tag-based or device-based alarm sources and alarm summary/banner objects | Define alarm servers and alarm sources, then place alarm objects on displays |
| Rockwell ALMD / ALMA | Instructions in Logix controllers providing built-in alarm state and timestamps | Configure alarm instruction parameters and subscribe from the HMI |
| Siemens WinCC | Discrete and analog alarms, alarm classes, and alarm controls (alarm view, alarm window) | Define alarm classes and alarm lists, then configure the alarm control |
| Ignition (Perspective and Vision) | Alarm pipelines and alarm status tables, with alarms defined on tags | Configure alarms on tags, then add an Alarm Status Table or Alarm Journal component |
| AVEVA System Platform / InTouch | Alarm Client controls, with alarm attributes defined on application objects | Configure alarm attributes and alarm display controls |
| CODESYS | Alarm Manager with alarm classes, groups, and alarm table visualization elements | Define alarm configuration, then add an alarm table or banner element |
| OPC UA Alarms & Conditions | Standardized information model for alarm and condition states | Server exposes condition objects, and the client subscribes to events |

#### Example: Ignition-Style Alarm Query Script

An example of fetching active, unacknowledged alarms for a script-driven display (shown for illustration, and function behavior varies by version):

```python
# Query active alarms for a given source path and priority threshold
alarms = system.alarm.queryStatus(
    source=["*Plant/Area1*"],
    state=["ActiveUnacked"],
    priority=["High", "Critical"]
)

for a in alarms:
    print(a.getDisplayPath(), a.getName(), a.getPriority(), a.getActiveTime())
```

#### Example: Acknowledging From the HMI

```python
# Acknowledge selected alarms and record the operator
ids = [a.getId() for a in selectedAlarms]
system.alarm.acknowledge(ids, "Acknowledged from Unit 1 console")
```

Acknowledgment should be tied to an authenticated user, so audit records identify who acted.

### Alarm Display Layout Recommendations

```mermaid
flowchart TD
    subgraph Screen["Operator Screen"]
        direction TB
        B1["Alarm Banner: Top priority, counts per priority, silence and acknowledge"]
        N1["Navigation Bar: Area buttons with alarm count badges"]
        P1["Process Graphic: Symbols with alarm indicators"]
        S1["Alarm Summary Panel: Docked or on demand"]
    end
    B1 --> N1 --> P1
    P1 --> S1
```

| Recommendation | Rationale |
| --- | --- |
| Keep the banner on every screen | Operators never lose alarm awareness |
| Provide a dedicated alarm page in the main navigation | One-click access |
| Show alarm counts on navigation buttons | Direct operators to the affected area |
| Avoid obscuring alarm components with popups | Faceplates and dialogs should not cover the banner |
| Use consistent font sizes and column order | Faster reading and sorting |
| Provide readable text at operator viewing distance | Follow site ergonomic standards |

### Alarm Performance Metrics

Metrics help determine whether the alarm display and the underlying alarm system are working. Commonly cited EEMUA 191 and ISA-18.2 benchmark values (for use as guidance, not mandatory limits) include:

| Metric | Commonly Cited Target |
| --- | --- |
| Average alarm rate in steady state | About 1 alarm per operator per 10 minutes (or fewer) |
| Maximum acceptable rate | About 2 alarms per operator per 10 minutes |
| Peak rate after an upset | Not exceeding about 10 alarms in 10 minutes |
| Stale alarms | Few active for more than 24 hours |
| Top 10 contributors | Less than about 5% of total alarms in a well-performing system |

Alarm rate per operator is computed as:

$$R_{op} = \frac{N_{alarms}}{N_{operators} \times T_{window}}$$

where $N_{alarms}$ is the count of alarm activations in the window, $N_{operators}$ is the number of operators responsible, and $T_{window}$ is the window length (for example, 10 minutes). As an example, 36 alarms in 60 minutes handled by 1 operator gives an average of 6 alarms per 10 minutes, which exceeds the commonly cited target and indicates rationalization work is needed.

Most alarm journals support exporting data for these analyses. Dedicated alarm management software can automate the reports.

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Trigger an alarm | Appears in the banner and summary with correct priority, text, and time |
| Acknowledge | State changes, flashing stops, and the audible silences |
| Return to normal | Alarm shows the return state or is removed according to configuration |
| Chattering input | Deadband/delay prevents repeated activation |
| Shelve and unshelve | Alarm hidden from the active list, listed in the shelved view, and returns after expiry |
| Multi-station | Acknowledgment and silence propagate as designed |
| Alarm flood simulation | Display remains responsive, with the highest priority still visible |
| Communication loss | A communication-failure alarm appears, and process values show a bad-quality indicator |
| Security | Only authorized users can shelve, suppress, or change limits |
| Server/HMI restart | Active alarms are restored from the source or the alarm server as designed |

Test alarm behavior with the actual deployed architecture (servers, clients, redundancy), because behavior can differ from single-station development testing.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Too many alarms (poor rationalization) | Alarm floods and operator desensitization | Rationalize alarms and apply the consequence/response-time criteria |
| Alarms with no defined operator action | Nuisance alarms | Remove or convert to an event/notification |
| Color-only priority coding | Missed information for color-blind users | Add shape, text, and number |
| Inconsistent colors between screens | Confusion | Central library of alarm colors and symbols |
| Hidden filters | Operators miss active alarms | Always show filter status and a hidden-alarm count |
| Global acknowledge available to all | Unreviewed alarms acknowledged | Restrict and log |
| Shelved alarms forgotten | Permanent loss of protection | Time limits, shelved list, and periodic review |
| HMI-only alarm logic | Alarm detection stops when the HMI is offline | Detect critical alarms in the controller |
| Using alarms for status messages | Dilutes real alarms | Use event or notification channels |
| Alarm banner covered by popups | Missed alarms during device interaction | Reserve the banner area on every screen |
| Inaccurate timestamps | Sequence of events is unreliable | Timestamp at the source, with synchronized clocks (for example, NTP or PTP) |

### Cybersecurity and Operational Notes

- Restrict alarm limit changes, shelving, and out-of-service actions to authorized roles.
- Log every limit change and alarm configuration change in an audit trail.
- Synchronize clocks across PLCs, servers, and HMI clients so alarm timestamps are comparable.
- Include alarm configuration in backup and version-control procedures, and manage changes through a documented change process.

### Documentation Checklist for the Alarm Display Design

- Alarm philosophy document (priority definitions, colors, sounds, acknowledgment policy)
- Alarm list with tag, text, limit, priority, deadband, delay, and area
- Alarm response documentation (cause, consequence, action, response time)
- Display standards (banner placement, summary columns, filters)
- Security matrix (who can acknowledge, shelve, suppress, change limits)
- Test records and performance baselines
- Change history of alarm configuration

**Conclusion**

Effective alarm displays present only actionable alarms, communicate priority through redundant visual coding, and give operators clear controls for acknowledgment, filtering, and shelving, while keeping every hidden or suppressed alarm discoverable. Reliable results depend on detection logic placed in the controller where required, accurate source timestamps, rationalized limits with deadbands and delays, consistent presentation across all screens, and ongoing measurement against alarm performance benchmarks.

**Related Topics**

- ANSI/ISA-18.2 and IEC 62682 alarm management lifecycle
- Alarm rationalization and philosophy development
- EEMUA 191 alarm system performance guidance
- ANSI/ISA-101.01 display hierarchy and color usage
- Rockwell ALMD/ALMA alarm instructions
- OPC UA Alarms & Conditions information model
- Alarm shelving and state-based suppression design
- Alarm flood analysis and root-cause reduction
- Sequence-of-events recording and time synchronization
- Alarm reporting and KPI dashboards
- Mobile and remote alarm notification
- Operator action logging and audit trails