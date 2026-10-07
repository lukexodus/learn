## Alarming and event logging


### Overview

Alarming and event logging is the part of an HMI (and the wider SCADA/PLC system) that detects abnormal conditions, notifies operators, and records what happened for later analysis. It has two related but distinct functions:

| Function | Definition | Operator-facing? |
| --- | --- | --- |
| Alarming | Detecting a condition that requires operator attention or action, presenting it with priority and context, and tracking acknowledgment and return to normal | Yes, in real time |
| Event logging | Recording time-stamped occurrences (alarms, state changes, operator actions, system messages) in a persistent store | Mainly after the fact, for review, diagnostics, and compliance |

An **alarm** is an audible or visible means of indicating to the operator an equipment malfunction, process deviation, or abnormal condition requiring a response. An **event** is any recorded occurrence. Every alarm produces events (activation, acknowledgment, return to normal), but many events (a setpoint change, a login, a mode switch) are not alarms.

**Key Points**

- An alarm should be actionable: it should tell the operator something requiring a response, and a response should exist.
- Alarm floods and nuisance alarms are among the most common HMI failures, and they degrade operator response to genuine problems.
- Event logs support troubleshooting, root-cause analysis, regulatory audit trails, and performance monitoring.
- Guidance from ISA-18.2 and IEC 62682 defines an alarm management lifecycle. Adopt it according to site policy and applicable regulation.

### Architecture

```mermaid
flowchart LR
    PLC[PLC Logic: alarm bits, analog values, timestamps] --> DRV[Communication Driver]
    DRV --> TAGS[(Tag Database)]
    TAGS --> ENG[Alarm Engine: limits, deadband, delay, priority]
    ENG --> BAN[Alarm Banner and Indicators]
    ENG --> SUM[Alarm Summary]
    ENG --> ACK[Acknowledgment and Shelving]
    ENG --> LOG[(Event / Alarm Log Database)]
    OPS[Operator Actions] --> LOG
    SYS[System Events: logins, comms, config] --> LOG
    LOG --> HIS[History Viewer and Reports]
    LOG --> EXT[Historian / SCADA / Notification]
```

Alarm detection can occur in the PLC, in the HMI runtime, or in both. Where the PLC generates the alarm state and timestamp, timing and reliability are better because the HMI's polling cycle and connection status do not affect detection. HMI-side (analog limit) alarms are simpler to configure but depend on the polling rate and on the HMI being connected and running. Choose the location deliberately and avoid duplicating the same alarm in both places.

### Alarm Types

| Type | Trigger | Example |
| --- | --- | --- |
| Discrete (digital) | A bit or state changes | Motor overload trip, low-pressure switch, door open |
| Analog limit | Value crosses a threshold | Tank level high, temperature low-low |
| Rate of change | Value changes faster than allowed | Pressure rising too quickly |
| Deviation | Process value departs from setpoint | Temperature PV more than 5 °C from SP |
| Calculated / expression | Logical or arithmetic combination of tags | Flow low while pump running |
| System / diagnostic | Infrastructure health | PLC communication loss, drive fault, battery low |
| Sequence / timeout | A step takes too long | Valve failed to reach open position in time |

#### Analog Alarm Limits

| Level | Abbreviation | Typical meaning |
| --- | --- | --- |
| Low-low | LL | Critical low, often near a trip or interlock |
| Low | L | Warning low |
| High | H | Warning high |
| High-high | HH | Critical high, often near a trip or interlock |

Limits should sit inside the range where the process is safe and outside the normal operating band. Alarm limits are not interlock or trip settings, and safety-instrumented functions should be implemented in the PLC or safety system, not solely as HMI alarms.

### Alarm Attributes

| Attribute | Purpose |
| --- | --- |
| Tag / source | The signal that generates the alarm |
| Trigger condition | Threshold, state, or expression |
| Priority / severity | Ranking that determines urgency and presentation |
| Classification | Category such as process, equipment, safety, environmental, quality, or system |
| Deadband (hysteresis) | Margin the value must recover past before the alarm clears |
| On-delay | Time the condition must persist before the alarm activates |
| Off-delay | Time the condition must be normal before the alarm clears |
| Message text | Short description shown to the operator |
| Acknowledgment requirement | Whether operator acknowledgment is required and by which role |
| Area / zone | Grouping used for filtering and responsibility assignment |
| Consequence and response | Documented outcome of inaction and expected operator action (in the alarm rationalization database) |
| Suppression rules | Conditions under which the alarm is inhibited |

#### Deadband and Delay

With a high limit $L_H$ and deadband $\delta$, the alarm activates when $PV > L_H$ and clears when $PV < L_H - \delta$. This prevents chatter when the value hovers around the limit.

**Example:** a high temperature alarm at 80 °C with a 2 °C deadband and a 5 s on-delay activates only if the temperature exceeds 80 °C for at least 5 seconds, then clears only after falling below 78 °C.

**Example** (simulating limit, deadband, and on-delay logic):

```python
class AnalogHighAlarm:
    def __init__(self, limit, deadband, on_delay_s):
        self.limit = limit
        self.deadband = deadband
        self.on_delay_s = on_delay_s
        self.active = False
        self._exceed_since = None

    def update(self, pv, t):
        if not self.active:
            if pv > self.limit:
                if self._exceed_since is None:
                    self._exceed_since = t
                if t - self._exceed_since >= self.on_delay_s:
                    self.active = True
            else:
                self._exceed_since = None
        else:
            if pv < self.limit - self.deadband:
                self.active = False
                self._exceed_since = None
        return self.active

alarm = AnalogHighAlarm(limit=80.0, deadband=2.0, on_delay_s=5)
samples = [(0, 78), (1, 81), (3, 82), (6, 83), (7, 79), (8, 77.5)]
for t, pv in samples:
    print(f"t={t}s PV={pv} active={alarm.update(pv, t)}")
```

**Output**

```text
t=0s PV=78 active=False
t=1s PV=81 active=False
t=3s PV=82 active=False
t=6s PV=83 active=True
t=7s PV=79 active=True
t=8s PV=77.5 active=False
```

The alarm activates at t = 6 s (5 s after the first excursion at t = 1 s), remains active at 79 °C because the value has not dropped below 78 °C, and clears at 77.5 °C.

### Priority and Classification

Priority should reflect the consequence of inaction and the time available to respond. A small number of priority levels is easier to learn and use.

| Priority | Typical use | Typical presentation |
| --- | --- | --- |
| Critical / High | Immediate action needed to avoid serious harm, loss, or environmental release | Distinct color, flashing, loud audible |
| Medium | Prompt action needed to avoid escalation | Steady color, standard audible |
| Low | Attention needed, no immediate consequence | Subdued color, quiet or no audible |
| Advisory / Message | Information only | Not treated as an alarm (log only) |

A distribution often cited in ISA-18.2 guidance is roughly 5% high, 15% medium, and 80% low priority, though the intended purpose is to avoid over-assigning high priority. [Inference: such ratios are guidelines, not requirements, and the right distribution depends on the process.]

Priority can be derived from a severity/response-time matrix:

| Response time available | Minor consequence | Major consequence | Severe consequence |
| --- | --- | --- | --- |
| Long (over 30 min) | Low | Low | Medium |
| Medium (10-30 min) | Low | Medium | High |
| Short (under 10 min) | Medium | High | High |

Values above are illustrative. Each site should define its own matrix in its alarm philosophy document.

### Alarm State Model

Alarms follow a lifecycle of states. A common model combines the alarm condition (active or normal) with the acknowledgment state.

| State | Condition | Acknowledged? | Operator sees |
| --- | --- | --- | --- |
| Normal | Not active | n/a | Nothing |
| Active, unacknowledged | Active | No | Flashing indication, audible |
| Active, acknowledged | Active | Yes | Steady indication, audible silenced |
| Returned to normal, unacknowledged | Cleared | No | Indication requiring acknowledgment of the return |
| Returned to normal, acknowledged | Cleared | Yes | Removed from active list |

Additional states that appear in ISA-18.2-style systems:

| State | Description |
| --- | --- |
| Shelved | Operator temporarily hides the alarm, with a time limit and recorded reason |
| Suppressed by design | Automatically inhibited by logic, for example during a known plant state or startup |
| Out of service | Removed for maintenance under an administrative control process |

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnack: Condition true (after on-delay)
    ActiveUnack --> ActiveAck: Operator acknowledges
    ActiveUnack --> RTNUnack: Condition clears
    ActiveAck --> RTNAck: Condition clears
    RTNUnack --> Normal: Operator acknowledges
    RTNAck --> Normal: Returns to list-clear
    ActiveUnack --> Shelved: Operator shelves
    ActiveAck --> Shelved: Operator shelves
    Shelved --> ActiveUnack: Shelve timer expires and condition still true
    Shelved --> Normal: Condition clears
```

The exact state names and behavior differ between platforms (for example, some auto-remove acknowledged alarms once they clear). Confirm behavior in the platform documentation.

### Alarm Presentation

#### Alarm Banner

A one- or two-line area on every screen that shows the most recent or highest-priority active alarm and the count of unacknowledged alarms. Selecting it opens the alarm summary.

#### Alarm Summary (Active List)

A table of current alarms, typically sorted by priority and then time.

| Column | Content |
| --- | --- |
| Time | Activation timestamp |
| Priority | Icon and color |
| Tag / equipment | Source identity |
| Description | Message text |
| Value / limit | Process value at activation and the limit |
| State | Active, acknowledged, or returned to normal |
| Area | Responsibility zone |

Support filtering by area, priority, and state, and sorting by any column.

#### Alarm History

A searchable record of past alarms with activation, acknowledgment, and return-to-normal times.

#### On-Screen Indication

- Show alarm state at the equipment symbol, using color plus a shape or text cue so it is readable without relying on color alone.
- Use alarm roll-up: overview symbols and navigation buttons show the highest alarm state of everything beneath them.
- Reserve alarm colors for alarm states only.

#### Audible Notification

| Guideline | Reason |
| --- | --- |
| Use distinct tones per priority | Lets operators judge urgency without looking |
| Limit the number of different sounds | Too many tones are hard to learn |
| Provide silence and acknowledge controls | Avoid audible fatigue |
| Ensure volume is adequate for the environment | Plants can be noisy |
| Avoid sounding for advisories | Keeps sound meaningful |

Panel-mount HMIs may support only a buzzer or relay output, while industrial PCs typically support sound files and multi-channel audio. Verify per device.

### Alarm Management Lifecycle

ISA-18.2 and IEC 62682 describe a lifecycle for managing alarms as a controlled system rather than a one-time configuration.

```mermaid
flowchart TD
    A[Philosophy: define principles, priorities, classes] --> B[Identification: find candidate alarms]
    B --> C[Rationalization: justify, set limit, priority, consequence, response]
    C --> D[Detailed design: presentation, suppression, logic]
    D --> E[Implementation: configure and test]
    E --> F[Operation: operators respond and acknowledge]
    F --> G[Maintenance: test and repair instrumentation]
    G --> H[Monitoring and assessment: KPIs and reports]
    H --> I[Management of change: controlled modifications]
    I --> J[Audit: periodic review]
    J --> A
    H --> C
```

**Rationalization** is the review of each potential alarm to confirm it meets the criteria for being an alarm: it must be unique, relevant, require operator action, and have a defined consequence and response. Alarms failing these criteria should be removed, converted to messages, or redesigned.

### Alarm Performance Metrics

Monitoring keeps the alarm system healthy. Common KPIs include:

| Metric | Description | Commonly cited benchmark |
| --- | --- | --- |
| Average alarm rate per operator | Alarms per 10-minute or per hour | About 1 to 2 alarms per 10 minutes is often described as manageable |
| Peak alarm rate | Highest count in 10 minutes | Often benchmarked around 10 per 10 minutes |
| Alarm flood | More than a set number of alarms in 10 minutes | Commonly defined as over 10 |
| Stale alarms | Alarms active for a long period (often over 24 h) | Few or none |
| Chattering alarms | Repeated activations in a short time | Should be eliminated |
| Top-N frequent alarms | The small number of alarms producing most activations | Focus improvement here |
| Priority distribution | Share of alarms per priority | Compare with the philosophy |

[Inference: the benchmarks above are widely cited guideline values, but acceptable rates depend on the process, operator workload, and site policy.]

A simple flood-detection calculation counts alarms in a sliding window:

$$R_{10}(t) = \left|\{ a_i : t - 600\,\text{s} < t_i \le t \}\right|$$

A flood is declared when $R_{10}(t)$ exceeds the threshold.

**Example** (computing alarm KPIs from a log):

```python
from collections import Counter

# (timestamp_seconds, tag)
log = [
    (10, "Tank1_LevelHigh"), (55, "Pump2_Fault"), (120, "Tank1_LevelHigh"),
    (125, "Tank1_LevelHigh"), (130, "Tank1_LevelHigh"), (400, "Line1_Jam"),
    (610, "Tank1_LevelHigh"), (900, "Pump2_Fault"), (905, "Tank1_LevelHigh"),
]

def max_in_window(events, window=600):
    times = sorted(t for t, _ in events)
    best, start = 0, 0
    for end in range(len(times)):
        while times[end] - times[start] >= window:
            start += 1
        best = max(best, end - start + 1)
    return best

counts = Counter(tag for _, tag in log)
print("Total alarms:", len(log))
print("Peak alarms in a 10-minute window:", max_in_window(log))
print("Top frequent:", counts.most_common(2))
```

**Output**

```text
Total alarms: 9
Peak alarms in a 10-minute window: 7
Top frequent: [('Tank1_LevelHigh', 6), ('Pump2_Fault', 2)]
```

The result shows that a single tag, `Tank1_LevelHigh`, produces two thirds of the activations. This is a typical pattern (a few "bad actors" cause most nuisance alarms) and it identifies where deadband, delay, or limit changes will help most.

### Reducing Nuisance Alarms and Floods

| Technique | Description |
| --- | --- |
| Deadband | Prevents chatter around limits |
| On-delay / off-delay | Ignores brief spikes |
| Filtering | Smooths noisy analog signals before alarm evaluation |
| State-based suppression | Inhibits alarms not meaningful in the current mode (for example, low flow while a pump is intentionally stopped) |
| Grouping / first-out | Shows the initiating alarm ahead of consequential ones |
| Alarm shelving | Lets the operator hide a known nuisance temporarily under control |
| Rationalization | Removes redundant or non-actionable alarms |
| Limit revision | Moves limits to values that separate abnormal from normal |
| Priority review | Reduces over-prioritization |
| Root-cause alarms | Alarms on causes rather than every downstream effect |

Suppression and shelving should be logged and controlled. Suppression logic that hides a safety-relevant alarm needs formal review under management of change.

### Event Logging

#### What to Log

| Event category | Examples |
| --- | --- |
| Process alarms | Activation, acknowledgment, return to normal, shelving |
| Operator actions | Setpoint changes, start/stop commands, mode changes, recipe downloads |
| System events | Logins and logouts, failed login attempts, communication loss and restore, runtime start/stop |
| Configuration changes | Alarm limit edits, user changes, project downloads |
| Equipment state changes | Pump run/stop, valve open/close, sequence step transitions |
| Batch / production events | Batch start and end, product changeover |

#### Event Record Fields

| Field | Purpose |
| --- | --- |
| Timestamp | When it occurred, ideally to millisecond resolution |
| Timestamp source | PLC or HMI clock |
| Event type / category | Alarm, action, system, and so on |
| Source | Tag, equipment, or device |
| Description | Readable message |
| Value before / after | For changes, the old and new value |
| User | Who performed the action |
| Workstation | Where the action was performed |
| Priority / severity | For alarm-type events |
| Acknowledgment info | Who acknowledged and when |

**Example** (a structured event record, shown as JSON):

```json
{
  "timestamp": "2026-09-29T08:14:32.417Z",
  "timestamp_source": "PLC",
  "category": "OperatorAction",
  "source": "Mix01_Pump02_Speed_SP",
  "description": "Setpoint changed",
  "old_value": 1200,
  "new_value": 1400,
  "unit": "rpm",
  "user": "operator_jdoe",
  "workstation": "HMI-Mix-01"
}
```

#### Timestamping and Time Synchronization

Accurate sequence reconstruction depends on time quality.

| Approach | Description | Trade-off |
| --- | --- | --- |
| HMI timestamp | HMI assigns time when it detects the change | Simple, but resolution is limited by the polling interval |
| PLC timestamp (sequence of events) | PLC assigns time at the moment of the change | More accurate, needs PLC and driver support |
| Synchronized clocks | NTP or PTP keeps PLCs, HMIs, and servers aligned | Required for meaningful cross-device comparison |

Without clock synchronization, events from different devices cannot be ordered reliably. Note also that a polled HMI can miss short pulses between scans, so critical short events should be latched in the PLC.

#### Storage Options

| Storage | Description | Considerations |
| --- | --- | --- |
| Local file / flash on panel | Log files on the device's internal or removable memory | Limited capacity, wear on flash, retrieval requires access |
| Local database (on IPC) | SQL or embedded database | Good query ability, needs backup |
| Central historian / SCADA database | Server-based event store | Scalable, supports multi-station views |
| Syslog / SIEM forwarding | Security and system events sent to a central monitor | Supports cybersecurity monitoring |

Design points:

- Size the log for the expected event rate and the required retention period.
- Use rollover or archiving rules so storage does not fill and stop logging.
- Buffer events locally when the network or server is unavailable, then forward them on reconnection (store-and-forward), where the platform supports it.
- Back up logs and protect them against tampering.

An approximate storage estimate:

$$S = R \times B \times T$$

where $R$ is events per day, $B$ is average bytes per record, and $T$ is retention in days. For 5,000 events/day at 300 bytes for 365 days: $S = 5000 \times 300 \times 365 = 547{,}500{,}000$ bytes, or about 0.55 GB, before indexing and database overhead.

### Audit Trails and Compliance

Some industries (pharmaceutical, food, water, utilities) require secure audit trails. Requirements vary by regulation and jurisdiction, so consult the applicable rules (for example, 21 CFR Part 11 for regulated life-science environments, where relevant).

Typical audit trail expectations:

| Requirement | Description |
| --- | --- |
| Attributable | Each record identifies who did it |
| Time-stamped | Secure, computer-generated timestamps |
| Original and new values | Both values captured for changes |
| Non-editable | Records cannot be altered or deleted by ordinary users |
| Retained | Kept for the required period and retrievable |
| Reviewable | Reports available for periodic review |

Use individual user accounts rather than shared logins, otherwise attribution is meaningless.

### Notification and Escalation

Alarms may need to reach people who are not at a screen.

| Channel | Use | Caution |
| --- | --- | --- |
| SMS / text message | Off-shift on-call notification | Delivery is not guaranteed or instantaneous |
| Email | Non-urgent reports and summaries | Slow, may be missed |
| Pager / mobile app push | On-call escalation | Requires device management and coverage |
| Voice call | High-priority escalation | Depends on telephony integration |
| Beacon / horn / stack light | Local area notification | Needs wiring or a PLC output |

Escalation logic can route an unacknowledged alarm to the next recipient after a timeout. Notification is a convenience layer. Critical safety actions should not depend on messaging services whose delivery cannot be assured, and the notification path should itself be monitored. [Unverified: message delivery times differ between providers and networks.]

### Implementation Considerations by Platform

| Consideration | Panel-mount (embedded) | Industrial PC / SCADA |
| --- | --- | --- |
| Alarm capacity | Limited number of alarms and history depth on some models | Larger, limited mainly by database and licensing |
| Log storage | Flash or removable card | Disk or server database |
| Audible output | Buzzer or relay | Audio output, multiple tones |
| Multi-client views | Usually a single local view | Multiple clients on a shared alarm server |
| Notification | Often limited or needs a gateway | Email, SMS, and mobile integration |
| Time sync | May depend on NTP support | Standard NTP/PTP support |

Capacities, features, and limits vary by vendor, model, and license, so check the specific product documentation.

### PLC-Side Alarm Design

Generating alarm bits in the PLC gives a consistent, HMI-independent record.

**Example** (structured-text-style logic for a latched, delayed discrete alarm; adapt syntax to the PLC platform):

```text
// Inputs:  Tank_Level (REAL), HiLimit (REAL), Deadband (REAL), AckCmd (BOOL)
// Outputs: HiAlarm_Active (BOOL), HiAlarm_Unack (BOOL)

Cond := Tank_Level > HiLimit;

// On-delay of 5 s before the alarm becomes active
OnDelayTimer(IN := Cond, PT := T#5s);

IF OnDelayTimer.Q AND NOT HiAlarm_Active THEN
    HiAlarm_Active := TRUE;
    HiAlarm_Unack  := TRUE;          // requires acknowledgment
END_IF;

// Clear only after the value has fallen below limit minus deadband
IF HiAlarm_Active AND (Tank_Level < (HiLimit - Deadband)) THEN
    HiAlarm_Active := FALSE;
END_IF;

// Operator acknowledgment from the HMI (pulse)
IF AckCmd THEN
    HiAlarm_Unack := FALSE;
END_IF;
```

Guidance for PLC-side alarms:

- Use a consistent structured type (for example, a UDT with fields for active, unacknowledged, shelved, timestamp, and value at activation) for every alarm.
- Make the acknowledgment a pulse from the HMI, and let the PLC reset the pulse, so a lost connection cannot leave it stuck.
- Capture the PLC timestamp at the transition when sequence accuracy matters.
- Keep interlocks and trips in the PLC or safety system, independent of the alarm.

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Trigger verification | Force or simulate each alarm condition and confirm activation |
| Limits and deadband | Approach limits from both directions and confirm activation and clearing points |
| Delay behavior | Apply short and long excursions and confirm on-delay handling |
| Priority and presentation | Verify color, tone, banner, and summary placement |
| Acknowledgment | Test acknowledgment by authorized and unauthorized roles |
| Shelving and suppression | Confirm the reason capture, time limits, and logging |
| Communication loss | Disconnect the PLC and verify a clear system alarm and safe display of stale data |
| Restart | Restart the HMI and PLC and confirm alarm state recovery and continued logging |
| Log integrity | Confirm records contain correct time, user, and value fields |
| Load / flood test | Trigger many alarms and confirm the display and logging keep up |
| Notification | Send test notifications through each channel and confirm escalation |

Testing on live equipment must follow site safety and change-control procedures. Simulation or offline modes help, but they can behave differently from real communication.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Alarm chattering | No deadband or delay, noisy signal | Add hysteresis, on-delay, or filtering |
| Alarm floods during upsets | Redundant and consequential alarms all firing | Apply state-based suppression, root-cause alarms, and rationalization |
| Missed short alarms | HMI polling slower than the pulse | Latch the alarm in the PLC |
| Wrong event order across devices | Unsynchronized clocks | Implement NTP or PTP |
| Alarm does not clear | Deadband larger than expected recovery, latched logic, or stale tag quality | Check limit and deadband values and PLC latch logic |
| Alarm log stops recording | Storage full, no rollover, database error | Configure rollover, monitor free space, check database health |
| Duplicate alarms | Same condition alarmed in both PLC and HMI | Choose one detection location |
| Stale alarms remain for days | Unmanaged conditions or shelved indefinitely | Review, repair, or remove, and enforce shelve time limits |
| Operator ignores alarms | Too many low-value alarms | Rationalize and reduce |
| Unauthorized acknowledgment or changes | Shared accounts, missing role checks | Use individual accounts and role-based permissions |

### Design Best Practices

1. Write an alarm philosophy before configuring alarms, covering priorities, classes, presentation, and responsibilities.
2. Rationalize each alarm: confirm it needs operator action and document consequence and response.
3. Keep alarm counts low and priorities meaningful.
4. Put alarm access on every screen and support one-step navigation from an alarm to the related equipment.
5. Use color together with shape or text so alarm states are not conveyed by color alone.
6. Log operator actions and configuration changes as well as alarms.
7. Synchronize clocks and prefer PLC timestamps for sequence-critical events.
8. Monitor alarm KPIs regularly and act on the worst offenders.
9. Control changes to alarm settings through management of change, with authorization and records.
10. Keep protective functions independent of the alarm system.

**Conclusion**

Alarming and event logging turn PLC and process data into actionable operator information and a trustworthy historical record. Effective systems rest on a documented alarm philosophy, rationalized and correctly prioritized alarms, deadbands and delays that prevent nuisance behavior, and clear presentation with consistent acknowledgment handling. Event logging with synchronized, reliable timestamps, sufficient storage, secure attribution, and defined retention supports troubleshooting, performance monitoring, and compliance. Ongoing measurement and controlled change keep the system effective over the plant's lifetime.

**Related Topics**

- ISA-18.2 and IEC 62682 alarm management lifecycle
- Alarm rationalization and alarm philosophy documents
- Alarm shelving, suppression, and first-out logic
- HMI screen navigation and alarm roll-up design
- Sequence of events (SOE) recording and time synchronization (NTP, PTP)
- Historian and data logging architecture
- Audit trails and electronic records for regulated industries
- HMI user security and role-based access
- Alarm notification and escalation systems
- Industrial cybersecurity event monitoring (IEC 62443)