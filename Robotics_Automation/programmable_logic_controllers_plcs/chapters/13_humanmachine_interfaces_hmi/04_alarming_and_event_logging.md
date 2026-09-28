## Alarming and Event Logging

### Overview

Alarming and event logging systems detect abnormal process conditions, notify operators, and maintain a historical record of both alarm activity and general system events. Effective alarm system design is a well-studied discipline within industrial automation, with poor alarm management being a documented contributing factor in several major industrial incidents, making the principles covered here directly relevant to both operational efficiency and process safety.

### Alarms vs. Events: A Key Distinction

- **Alarms:** Represent an abnormal condition requiring operator awareness and, typically, some form of acknowledgment — a process value exceeding a threshold, an equipment fault, or a safety-related condition.
- **Events:** Represent a record of something that occurred, whether normal or abnormal — an operator changing a setpoint, a piece of equipment starting or stopping under normal command, a user logging in — without necessarily requiring the same acknowledgment/notification treatment as a true alarm.

Conflating these two categories — configuring routine, expected occurrences as alarms — is a common root cause of the alarm flooding problem discussed below, since it inflates alarm volume with occurrences that do not genuinely require the elevated operator attention an alarm implies.

```mermaid
flowchart LR
    A[Process Condition Occurs] --> B{Is Operator Response Required?}
    B -->|Yes - Abnormal, Needs Attention| C[Configure as Alarm]
    B -->|No - Normal Occurrence, Record Only| D[Configure as Event]
    C --> E[Alarm Summary Display, Acknowledgment Required]
    D --> F[Event Log, No Acknowledgment Required]
```

### Alarm Types by Detection Method

| Alarm Type | Detection Logic | Example |
| --- | --- | --- |
| High/Low limit | Value exceeds a fixed threshold | Tank level above 90% |
| High-high/Low-low | A second, more severe threshold beyond the standard high/low | Tank level above 95% - imminent overflow |
| Deviation | Difference between two values exceeds a threshold | Setpoint vs. actual value deviation |
| Rate-of-change | Value changes faster than a configured rate | Rapid pressure drop indicating a possible leak |
| Digital/discrete | A boolean condition indicating equipment fault or abnormal state | Motor overload trip, safety guard open |
| Communication/quality | Loss of communication with a device, or bad-quality data | PLC communication timeout |

### Alarm Priority Levels

Most alarm systems support multiple priority levels, allowing operators to distinguish and triage among simultaneously active alarms:

| Priority (Typical) | Description | Example |
| --- | --- | --- |
| Critical/Emergency | Immediate safety or major equipment risk | Overtemperature trip approaching equipment damage threshold |
| High | Significant process impact requiring prompt response | Major process deviation affecting product quality |
| Medium/Warning | Notable condition requiring attention but not immediately critical | Minor deviation, developing trend |
| Low/Informational | Advisory information, minimal urgency | Scheduled maintenance reminder |

[Inference] The specific number of priority levels and their exact naming convention vary between organizations and the specific alarm management standard or internal philosophy adopted, so a facility's alarm rationalization process — rather than a universal fixed scheme — typically determines the exact priority structure used.

### Alarm Lifecycle and States

```mermaid
flowchart TD
    A[Normal - Condition Not Present] -->|Condition Occurs| B[Alarm Active - Unacknowledged]
    B -->|Operator Acknowledges| C[Alarm Active - Acknowledged]
    B -->|Condition Clears Before Ack| D[Alarm Cleared - Unacknowledged]
    C -->|Condition Clears| E[Alarm Cleared - Acknowledged / Returned to Normal]
    D -->|Operator Acknowledges| E
```

An alarm's state combines two independent dimensions: whether the underlying condition is currently active or has cleared, and whether an operator has acknowledged it. A properly designed alarm system tracks and displays both dimensions, since an alarm that has cleared but was never acknowledged, or one still active despite having been acknowledged, both represent operationally meaningful states an operator or supervisor may need to review.

### Alarm Flooding and Rationalization

**Alarm flooding** refers to a situation where a large number of alarms activate in a short time period — often triggered by a single root-cause event cascading into numerous secondary/consequential alarms — overwhelming an operator's ability to process and respond effectively, a well-documented contributing factor in several major historical industrial incidents.

**Alarm rationalization** is the systematic engineering process of reviewing every configured alarm against defined criteria to determine whether it genuinely warrants alarm status, and if so, at what priority — commonly guided by standards such as **ISA-18.2** (Management of Alarm Systems for the Process Industries), which defines a structured alarm management lifecycle.

```mermaid
flowchart TD
    A[Alarm Philosophy Document] --> B[Alarm Identification]
    B --> C[Alarm Rationalization - Priority and Justification]
    C --> D[Basic Alarm Design - Setpoints, Deadbands]
    D --> E[Human-Machine Interface Design]
    E --> F[Implementation]
    F --> G[Operation]
    G --> H[Maintenance]
    H --> I[Monitoring and Assessment]
    I --> J[Management of Change]
    J --> B
```

**Common alarm rationalization techniques:**

- **Eliminating duplicate/redundant alarms:** Removing multiple separate alarms that all fire in response to the same underlying condition without providing distinct actionable information.
- **Alarm deadbands (hysteresis):** Configuring a threshold gap between the alarm activation point and the clear point, preventing an alarm from rapidly and repeatedly toggling active/clear ("chattering") when a value hovers near a single fixed threshold.
- **Alarm delay/on-delay timers:** Requiring a condition to persist for a minimum duration before the alarm activates, filtering out brief, self-correcting transients that do not represent a genuine sustained abnormal condition.
- **Alarm suppression during specific states:** Suppressing certain alarms during known conditions where they are expected and not actionable (e.g., suppressing a "low flow" alarm during an intentionally commanded shutdown sequence), sometimes termed state-based alarming.

### Alarm Chattering and Deadband Example

```mermaid
flowchart LR
    A[Value Hovers Near Threshold - No Deadband] --> B[Alarm Rapidly Toggles Active/Clear]
    C[Value Hovers Near Threshold - With Deadband] --> D[Alarm Remains in Stable State Until Value Clearly Crosses Deadband Range]
```

**Example (conceptual deadband configuration):**



```
High Alarm Setpoint: 80.0
Deadband: 2.0
Alarm activates when value >= 80.0
Alarm clears when value <= 78.0 (80.0 - deadband)
```

### Event Logging

Event logs record a broader category of system occurrences beyond just alarms, providing an audit trail valuable for troubleshooting, compliance, and operational review:

- **Operator actions:** Setpoint changes, mode changes, manual command execution, alarm acknowledgments — often logged with the specific user identity, timestamp, and the specific value changed (both old and new value where applicable).
- **System events:** Communication status changes, HMI/SCADA application start/stop, user login/logout.
- **Equipment state changes:** Normal start/stop sequences, mode transitions, not necessarily representing an abnormal condition but valuable for operational history and troubleshooting sequence-of-events analysis.

### Sequence of Events (SOE) Recording

For applications requiring precise determination of the exact order in which multiple related events occurred — particularly valuable for post-incident root-cause analysis where multiple alarms/events occur within a very short time window — **Sequence of Events (SOE)** functionality provides high-resolution timestamping (often to millisecond precision) to establish the true chronological order of events, which can be critical when standard system scan-rate-limited timestamping would be insufficient to distinguish the actual order of near-simultaneous occurrences.

[Inference] The specific timestamp resolution and synchronization method (such as reliance on a common time-synchronization protocol like NTP or IRIG-B across multiple distributed data sources) required for effective SOE analysis depends on the specific application's timing precision needs and the distributed nature of the data sources involved, so system design should be matched to the actual root-cause analysis requirements of the specific process rather than assuming a single standard timestamp resolution suffices universally.

### Alarm and Event Data Storage

- **Local HMI/SCADA alarm history:** Most HMI/SCADA platforms maintain a local alarm and event history database, accessible through a dedicated alarm history/event log viewer screen within the HMI application itself.
- **Centralized historian integration:** Larger installations often forward alarm and event data to a centralized historian or enterprise database, supporting facility-wide or multi-site alarm performance reporting and long-term archival beyond the retention capacity of the local HMI platform alone.
- **Alarm performance metrics and reporting:** Common metrics tracked for ongoing alarm system health assessment include alarms per operator per shift, percentage of time in alarm flood conditions, and frequently-recurring "bad actor" alarms warranting rationalization review — concepts central to the ongoing monitoring and assessment stage of the ISA-18.2 alarm management lifecycle.

### PLC-Level vs. HMI-Level Alarm Configuration

- **PLC-level alarm logic:** Alarm conditions calculated and latched within the PLC program itself, with the HMI simply displaying the PLC-provided alarm status bit — offers the advantage that alarm logic continues to function correctly even if HMI communication is temporarily lost, since the PLC's own logic and any associated physical outputs (e.g., an audible horn or beacon) are not dependent on HMI availability.
- **HMI-level alarm configuration:** Alarm thresholds and logic configured within the HMI/SCADA software itself, evaluating incoming tag values against configured limits — offers easier reconfiguration without requiring a PLC program change, but the alarm evaluation depends on the HMI software's own operation and communication with the PLC remaining functional.

[Inference] Because safety-critical or highly consequential alarm conditions benefit from continuing to function independently of HMI/SCADA software availability, PLC-level alarm evaluation (with the HMI simply displaying pre-calculated status) is often preferred for such conditions, while HMI-level configuration may be acceptable for less critical, more frequently adjusted operational alarms — though the appropriate division depends on the specific application's criticality analysis rather than a fixed universal rule.

### Common Alarm System Pitfalls

- **Excessive alarm configuration ("everything is an alarm"):** Configuring alarms for conditions that do not genuinely require operator action, leading to alarm fatigue where operators become desensitized to frequent, low-value alarms and potentially miss or delay response to genuinely critical ones.
- **Absent or inadequate deadbands:** Leading to alarm chattering that clutters the alarm summary and, over time, further contributes to alarm fatigue.
- **No formal rationalization process:** Alarms added ad-hoc over a system's operational life without systematic review, often resulting in alarm counts far exceeding recommended per-operator alarm rate guidelines found in alarm management standards.
- **Uniform priority for all alarms:** Failing to distinguish alarm priority meaningfully, undermining an operator's ability to triage effectively during a multi-alarm situation.
- **Lack of periodic alarm performance review:** Treating alarm configuration as a one-time setup activity rather than an ongoing management process, as emphasized by the monitoring/assessment and management-of-change stages of the ISA-18.2 lifecycle.

**Related Topics:**

- HMI Software and Screen Design Principles
- ISA-18.2 Alarm Management Lifecycle
- Tag Database Configuration
- Historian Systems and Time-Series Data Integration
- Safety Instrumented Systems (SIS) and Process Safety
- Root-Cause Analysis Using Sequence of Events Data