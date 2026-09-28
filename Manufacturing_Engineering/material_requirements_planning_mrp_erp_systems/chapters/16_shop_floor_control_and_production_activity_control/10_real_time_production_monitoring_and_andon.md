## Real Time Production Monitoring and Andon

### Definition and Origin

Real-time production monitoring is the continuous capture and display of shop floor status — machine states, throughput, quality events, and downtime — as it occurs, giving supervisors and operators immediate visibility into production versus plan. **Andon** (行灯, Japanese for "paper lantern") is the visual/audible signaling system originating in the Toyota Production System (TPS) that surfaces abnormalities to the entire team the instant they occur, embodying the principle of *jidoka* — automation with a human touch, or "stop the line" quality at the source.

Andon is one specific, historically significant implementation of real-time monitoring; modern real-time monitoring systems are typically the broader digital infrastructure of which an Andon system is one component (the alerting/escalation layer).

### Core Andon Principles (Jidoka)

1. **Any operator can stop the line** when a defect or abnormality is detected — authority is pushed to the point of occurrence, not reserved for supervisors.
2. **Visual signaling is immediate and unambiguous** — a colored light, tone, or display change that requires no interpretation.
3. **Escalation is time-boxed** — if the issue is not resolved within a defined window, it automatically escalates to the next level of support.
4. **Root cause is addressed before restart** — the stoppage is a forcing function for problem-solving, not merely a status indicator.

**Key Points**

- Andon converts hidden problems into visible, mandatory-response events
- The "stop authority" delegated to line operators is the cultural/organizational core of Andon; without it, an Andon board is merely a dashboard, not a jidoka system
- Historically implemented with a physical pull-cord (*andon cord*) at Toyota; modern implementations use pushbuttons, touchscreens, or automated sensor triggers

### Classic Andon Light Tower (Signal Tower) Convention

Andon signals are traditionally implemented via a stack light (signal tower) at each workstation, using a standardized color convention:

| Color | Meaning | Typical Response |
| --- | --- | --- |
| Green | Running normally | No action |
| Yellow/Amber | Attention needed (changeover, minor stop, material low) | Team lead monitors |
| Red | Line stopped / quality issue / safety concern | Immediate response required, escalation timer starts |
| Blue (in some conventions) | Material replenishment needed | Material handler dispatched |
| White | Maintenance called | Technician dispatched |

[Inference] The specific color-to-meaning mapping is not universally standardized across all plants; the table above reflects the most common industrial convention, but individual facilities define their own schemes in written work instructions.

### Andon Escalation Workflow

```mermaid
flowchart TD
    A[Operator detects abnormality] --> B[Andon triggered: pull cord / button / auto-sensor]
    B --> C[Light tower + audible signal activates at station]
    C --> D[Andon board updates plant-wide display]
    D --> E{Team Lead responds within threshold time?}
    E -->|Yes| F[Team Lead resolves issue on-site]
    F --> G[Line resumes, event logged]
    E -->|No, timer expires| H[Auto-escalate to Supervisor]
    H --> I{Supervisor resolves within next threshold?}
    I -->|Yes| G
    I -->|No| J[Escalate to Plant Manager / Cross-functional team]
    J --> G
```

**Example**

An operator on a final assembly line detects a torque reading outside tolerance and pulls the andon cord. The station's light tower immediately switches from green to red, an audible tone sounds, and the central andon board (visible plant-wide on a large monitor) flags Station 12 in red with an elapsed timer starting at 0:00. Per the escalation policy, if the team lead does not acknowledge and respond within 2 minutes, the system automatically pages the shift supervisor. If unresolved at 5 minutes, the line may be halted entirely pending engineering support, and the event is timestamped and logged for later root-cause review in a daily Tier meeting.

### Real-Time Monitoring Data Architecture

Modern real-time monitoring extends the Andon concept with continuous data acquisition feeding live dashboards, not just exception-based alerts. The architecture layers typically are:

```mermaid
flowchart LR
    A[Machine PLC / Sensors] -->|OPC-UA, Modbus| B[Edge Data Collector]
    C[Operator HMI / Andon Button] -->|Digital I/O| B
    D[Barcode / RFID Scan] -->|Serial / REST| B
    B -->|MQTT / REST API| E[MES / Historian Database]
    E --> F[Real-Time Andon Board]
    E --> G[Supervisor Dashboard / KPI Display]
    E --> H[Automated Escalation Engine: SMS/Email/Pager]
```

Key architectural components:

- **Edge data collector / gateway**: aggregates signals from PLCs, sensors, and manual input devices, normalizing protocols before forwarding to the central system.
- **Andon board (central display)**: a plant-wide visual dashboard, typically wall-mounted, showing real-time status of every monitored station/line simultaneously.
- **Escalation engine**: rule-based logic (often configurable per line/station) that fires notifications through SMS, email, pager, or messaging platforms when a threshold is breached.
- **Historian/database**: persists every event with timestamp, duration, reason code, and responder, forming the dataset for downtime and OEE analysis.

### What Gets Monitored in Real Time

Real-time monitoring typically tracks:

- **Machine cycle status**: running, idle, down, in setup
- **Throughput/pace**: units produced vs. takt-time-based target, often shown as a running rate chart
- **Downtime events**: with reason codes captured at the point of occurrence (not reconstructed after shift end)
- **Quality events**: defects, out-of-tolerance measurements, SPC violations
- **Material availability**: low-stock or stockout signals at the point of use
- **Safety events**: emergency stops, safety interlock trips

### Andon vs. General Real-Time Dashboard

| Aspect | Andon System | General Real-Time Dashboard |
| --- | --- | --- |
| Primary purpose | Trigger immediate human response to abnormality | Provide continuous visibility into status/trends |
| Trigger model | Exception-based (something is wrong) | Continuous (always displaying current state) |
| Response expectation | Mandatory, time-boxed escalation | Informational, discretionary |
| Cultural component | Requires delegated stop-authority to operators | Primarily a data/visibility tool |
| Typical display | Colored light tower + centralized board | Screens with charts, gauges, trend lines |

An effective shop floor deployment combines both: the Andon system for immediate exception handling, and the broader real-time dashboard for ongoing trend visibility (e.g., pace-vs-target charts, running OEE).

### Takt Time and Pace Boards

A common real-time monitoring artifact is the **pace board** or **hour-by-hour board**, which compares actual output to the takt-time-derived target for each time bucket (commonly hourly).

$$Takt\ Time = \frac{Available\ Production\ Time}{Customer\ Demand}$$

**Example**

If a line has 450 available minutes in a shift and customer demand requires 900 units, takt time is:

$$Takt\ Time = \frac{450\ min}{900\ units} = 0.5\ min/unit = 30\ seconds/unit$$

The pace board displays, hour by hour, the cumulative target (e.g., 120 units by end of hour 1) against actual production, making variance visually obvious to anyone walking the floor — a manual or digital extension of the same "make abnormalities visible" principle underlying Andon.

### Integration with MES and ERP

Real-time monitoring and Andon systems are typically implemented as functions within, or tightly integrated with, the broader MES platform (see Resource Allocation/Status and Data Collection/Acquisition functions). Downtime and quality events captured in real time feed:

- OEE calculations (Availability component directly derives from Andon-logged downtime)
- Maintenance work order generation (a red Andon for equipment failure can auto-generate a CMMS work order)
- ERP-level production confirmations (actual output quantities relieve the work order and update inventory)

**Key Points**

- The value of real-time monitoring depends on data capture discipline; if reason codes are entered inconsistently or after the fact, downstream OEE and root-cause analysis quality degrades
- Andon events logged with timestamps form the raw dataset for Pareto analysis of downtime causes in continuous improvement (Kaizen) activities

### Implementation Considerations

- **Threshold calibration**: escalation timers that are too short generate alert fatigue; too long delays response and defeats the purpose
- **Reason code taxonomy**: must be granular enough for meaningful root-cause analysis but simple enough for operators to select quickly under time pressure
- **Cultural adoption**: the technology is straightforward; the harder implementation challenge is establishing genuine operator stop-authority and ensuring escalation is followed without blame-oriented responses that discourage operators from triggering Andon
- **Visibility placement**: central Andon boards are most effective when positioned where both floor personnel and supervisors pass frequently, reinforcing visibility as a management behavior, not just a data system

[Inference] The specific escalation timing and organizational response protocols described are illustrative of common industry practice rather than a single universal standard; actual thresholds are calibrated per facility based on line criticality and historical response capability.

**Related Topics**

- Jidoka and the Toyota Production System (TPS)
- OEE (Overall Equipment Effectiveness) and downtime Pareto analysis
- Manufacturing Execution System (MES) data collection functions
- Statistical Process Control (SPC) and quality hold triggers
- Total Productive Maintenance (TPM)
- Takt time, cycle time, and line balancing
- Tiered daily management meetings (Tier 1/2/3 huddles)