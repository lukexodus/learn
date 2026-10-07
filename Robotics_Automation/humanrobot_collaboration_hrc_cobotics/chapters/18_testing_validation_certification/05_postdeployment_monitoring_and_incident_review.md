## Post-Deployment Monitoring and Incident Review


### Overview

**Post-deployment monitoring** is the continuous collection, analysis, and review of operational, safety, and human-factors data from a collaborative robot (cobot) application after it enters routine production. **Incident review** is the structured investigation of accidents, near-misses, safety-function trips, and abnormal events to determine causes, implement corrective actions, and feed lessons back into the risk assessment, design, and procedures.

Validation and pilot deployment demonstrate that an application was safe and effective at a point in time. Real operation then introduces drift: wear, sensor degradation, firmware and process changes, staff turnover, production pressure, and unanticipated worker behavior. Monitoring and incident review close the loop in the safety lifecycle, so residual risk stays at or below the level claimed in the risk assessment throughout the application's service life.

Obligations for incident reporting, record retention, and periodic inspection vary by jurisdiction, industry, and edition of applicable standards. Verify against current legal and standards texts before defining a program.

**Key Points**

- Monitoring is a **safety lifecycle activity**, not only a maintenance or productivity function.
- The strongest signals are often **leading indicators** (near-misses, nuisance stops, workarounds, diagnostic warnings) rather than lagging indicators (injuries).
- Incident review aims at **system causes** (design, process, organization), not individual blame.
- Every confirmed finding should trigger a defined path: corrective action, revalidation of affected elements, and update of the risk assessment.
- Data collection must respect worker privacy and applicable data-protection and labor rules.

---

### Monitoring and Review Loop

```mermaid
flowchart TD
    A[Operation<br/>cobot cell in production] --> B[Data Collection<br/>controller logs, safety events, sensors, reports]
    B --> C[Analysis<br/>trends, thresholds, anomalies]
    C --> D{Event or trend<br/>requiring action?}
    D -- No --> A
    D -- Yes --> E[Triage<br/>severity and immediate containment]
    E --> F[Investigation<br/>facts, timeline, root cause]
    F --> G[Corrective and Preventive Actions]
    G --> H[Revalidation of changed elements]
    H --> I[Update risk assessment,<br/>procedures, training]
    I --> J[Share lessons learned<br/>across cells and sites]
    J --> A
```

---

### Monitoring Domains

| Domain | What to Monitor | Example Data Sources |
| --- | --- | --- |
| Safety function health | Protective stop counts and causes, diagnostic faults, safety input discrepancies, checksum or configuration changes | Safety controller logs, robot controller event logs |
| Safety performance drift | Stopping time and distance, brake performance, sensor detection response | Periodic tests, brake tests, stop-time measurements |
| Contact and force behavior | Collision detection events, torque or force anomalies, force-limit approaches | Controller torque logs, dedicated force measurements at revalidation |
| Sensor health | Scanner contamination, misalignment, field changes, camera obstruction | Sensor diagnostics, periodic test-piece checks |
| Configuration integrity | Program, parameter, firmware, and safety-configuration versions | Configuration management records, checksums |
| Process and productivity | Cycle time, throughput, OEE, availability, MTBF, MTTR | MES, PLC, controller counters |
| Human factors | Workload, trust, comfort, workarounds, training status | Surveys, observation, interviews, reports |
| Environment and layout | New obstacles, moved fixtures, changed traffic patterns | Walk-downs, layout audits |
| Cybersecurity | Access events, unauthorized changes, network anomalies | Network monitoring, access logs |

---

### Leading and Lagging Indicators

| Type | Examples | Value |
| --- | --- | --- |
| Lagging | Injuries, lost-time incidents, property damage, regulatory findings | Confirms outcomes, but arrives after harm |
| Leading | Near-misses, nuisance-stop rate, bypass or workaround reports, overdue inspections, training gaps, rising diagnostic warnings | Enables intervention before harm |

A useful practice is to trend leading indicators per cell and per shift. Sustained upward trends in nuisance stops or workarounds typically indicate a design or process problem that could erode safety performance.

---

### Key Metrics

Availability and mean times, computed from logged data:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Protective-stop rate normalized by operating time:

$$r_{stop} = \frac{N_{stop}}{T_{op}}$$

Nuisance-stop ratio, indicating stops with no genuine hazard:

$$\rho_{nuis} = \frac{N_{nuisance}}{N_{stop}}$$

Near-miss-to-incident ratio, a rough measure of reporting culture and exposure (higher reporting of near-misses generally indicates a healthier reporting culture rather than a less safe system):

$$\rho_{nm} = \frac{N_{near\text{-}miss}}{N_{incident}}$$

For detecting drift in a monitored quantity $x_t$ (for example, stopping time), a simple control-chart rule flags values outside $\mu \pm k\sigma$ of a baseline:

$$\text{alarm if } |x_t - \mu_0| > k\,\sigma_0$$

where $\mu_0$ and $\sigma_0$ come from the validated baseline and $k$ is commonly 3, though the choice depends on acceptable false-alarm rate. For small persistent shifts, cumulative-sum (CUSUM) methods detect drift earlier:

$$S_t = \max\left(0,\; S_{t-1} + (x_t - \mu_0 - \kappa)\right), \qquad \text{alarm if } S_t > h$$

with $\kappa$ a slack parameter and $h$ a decision threshold.

---

### Event Classification

Define classes in advance so that triage is fast and consistent.

| Class | Definition | Typical Response |
| --- | --- | --- |
| Accident or injury | Harm to a person | Immediate stop-work, first aid and medical care, secure the scene, notify per legal requirements, formal investigation |
| Dangerous occurrence | Event that could have caused serious harm (for example, contact exceeding validated limits without injury) | Stop-work pending review, formal investigation |
| Near-miss | Unplanned event with potential for harm but no harm | Log, review, corrective action where warranted |
| Safety function trip | Protective stop or safe-state entry | Classify as genuine or nuisance, trend by cause |
| Safety function fault | Diagnostic failure, discrepancy, or loss of protective function | Remove from service or apply defined degraded mode until repaired and verified |
| Unsafe condition or workaround | Bypassed sensor, blocked zone, altered procedure | Investigate as a design or process signal |
| Cybersecurity event | Unauthorized access or configuration change | Contain, investigate, and revalidate configuration integrity |

---

### Incident Response and Review Process

#### Step 1: Immediate Response

1. **Make safe**: stop the cell using the defined stop procedure, and keep unauthorized people away.
2. **Care for people**: first aid and emergency services as needed.
3. **Preserve evidence**: avoid altering the scene, and secure controller logs, safety-controller data, video, and configuration state. Power-cycling or reconfiguring before capturing data can destroy evidence.
4. **Notify**: follow internal escalation and any applicable external reporting obligations.

#### Step 2: Investigation

Assemble a team including safety, operations, maintenance, engineering, and, where applicable, worker representatives. For serious events, independent or regulatory involvement may apply.

Build a **timeline** from data and interviews:

- What the robot was doing (program, mode, speed, payload, tool).
- Which safety functions were active and their states.
- What the person was doing and why.
- Recent changes (configuration, maintenance, tooling, staffing, layout).
- Environmental and organizational conditions.

#### Step 3: Root Cause Analysis

Common structured techniques:

| Technique | Use |
| --- | --- |
| 5 Whys | Iterative questioning from effect to underlying cause, suitable for simpler events |
| Fault tree analysis (FTA) | Top-down logical decomposition of the event into contributing failures |
| Fishbone (Ishikawa) diagram | Categorized brainstorming (machine, method, people, environment, management, measurement) |
| Barrier analysis | Which protective barriers existed, and which failed or were absent |
| Event and causal factor charting | Sequenced events with conditions and causes |
| STAMP/CAST | Systems-theoretic accident analysis, useful for complex socio-technical events |

Distinguish **direct causes** (what happened), **contributing factors** (conditions that enabled it), and **root causes** (underlying system weaknesses). Avoid stopping at "operator error." Ask why the system allowed or encouraged that action.

#### Step 4: Corrective and Preventive Actions (CAPA)

Prioritize actions using the risk reduction hierarchy:

1. **Eliminate or reduce hazards by design** (lower speed or force, remove pinch points, change tool geometry).
2. **Add or improve safeguards** (sensor coverage, additional protective functions, fixtures).
3. **Improve information for use** (procedures, signage, training).

Training and warnings alone are the weakest controls and should not be the sole response to a design-related cause.

Each action needs an owner, a due date, a verification method, and a check that it did not introduce new hazards.

#### Step 5: Revalidation and Documentation

- Revalidate any safety-relevant element changed by a corrective action, such as stopping distance, contact force, sensor coverage, or safety configuration.
- Update the **risk assessment** and safety documentation.
- Record the event, analysis, actions, and closure evidence.

#### Step 6: Share Lessons

Distribute findings to other cells and sites with similar configurations, and update templates, checklists, and training content.

---

### Periodic Verification and Inspection

Scheduled checks detect degradation that event-driven review can miss.

| Check | Purpose | Typical Frequency Basis |
| --- | --- | --- |
| Daily or per-shift function check | Confirm protective devices, emergency stops, and enabling devices respond | Risk assessment and manufacturer instructions |
| Periodic stop-time and distance test | Detect brake or drive degradation | Manufacturer data and risk assessment |
| Sensor test with test pieces | Confirm detection capability and field integrity | Manufacturer instructions |
| Force and pressure re-measurement | Confirm contact behavior remains within validated limits | After changes and at defined intervals |
| Configuration integrity check | Compare safety configuration and checksums to the validated baseline | Periodically and after any maintenance |
| Mechanical inspection | Wear, loosened fasteners, cable condition, tool attachment | Maintenance plan |
| Training and competency audit | Confirm staff currency | Periodic and after turnover |

Intervals should derive from the risk assessment and manufacturer documentation. Numeric intervals are not universal.

---

### Practical Example: Log Analysis and Drift Detection

The following illustrative Python sketch analyzes a controller event log to compute nuisance-stop ratios by cell and applies a CUSUM detector to measured stopping time. All data and thresholds are **placeholders for demonstration only**.

**Example**

```python
import numpy as np
from collections import Counter

rng = np.random.default_rng(7)

# ---- Placeholder protective-stop event log: (cell, cause) ----
events = (
    [("cell_A", "genuine_intrusion")] * 14 + [("cell_A", "nuisance_scanner_reflection")] * 5 +
    [("cell_B", "genuine_intrusion")] * 11 + [("cell_B", "nuisance_scanner_reflection")] * 27 +
    [("cell_B", "sensor_fault")] * 2
)
by_cell = {}
for cell, cause in events:
    by_cell.setdefault(cell, []).append(cause)

print("Cell   Stops  Nuisance  Ratio")
for cell, causes in sorted(by_cell.items()):
    n = len(causes)
    nuis = sum(c.startswith("nuisance") for c in causes)
    print(f"{cell:6} {n:5d} {nuis:9d} {nuis / n:6.2f}")

# ---- CUSUM drift detection on periodic stop-time measurements (ms) ----
mu0, sigma0 = 120.0, 4.0                 # validated baseline (placeholder)
kappa = 0.5 * sigma0                     # slack
h = 5.0 * sigma0                         # decision threshold

healthy = rng.normal(mu0, sigma0, 20)
degrading = rng.normal(mu0 + 6.0, sigma0, 20)   # e.g., brake wear increases stop time
series = np.concatenate([healthy, degrading])

S, alarm_at = 0.0, None
for i, x in enumerate(series):
    S = max(0.0, S + (x - mu0 - kappa))
    if S > h and alarm_at is None:
        alarm_at = i

print(f"\nDrift alarm at measurement index: {alarm_at}")
print("Action:", "Investigate brake/drive performance and re-measure stopping time"
      if alarm_at is not None else "No drift detected")
```

**Output**

```plaintext
Cell   Stops  Nuisance  Ratio
cell_A    19         5    0.26
cell_B    40        27    0.68

Drift alarm at measurement index: ~24   (approximate; depends on random seed and inputs)
Action: Investigate brake/drive performance and re-measure stopping time
```

(Values are approximate.) The example illustrates two typical findings: one cell shows a high nuisance-stop ratio, suggesting a sensing or zone-configuration problem that could encourage bypassing, and a slow upward drift in stop time, consistent with wear, is detected before it exceeds a validated limit. Both findings should feed the corrective action process.

---

### Data Architecture for Monitoring

| Layer | Function | Considerations |
| --- | --- | --- |
| Edge collection | Robot controller, safety controller, sensors, PLC | Time synchronization across sources is essential for reconstruction |
| Transport | OPC UA, MQTT, vendor APIs, fieldbus gateways | Segmentation and access control to protect safety networks |
| Storage | Time-series database and event store | Retention aligned with legal and organizational requirements, and tamper-evident records for incident evidence |
| Analytics | Dashboards, alerting, statistical process control | Alert thresholds tuned to limit alarm fatigue |
| Case management | Incident and CAPA tracking system | Traceability from event to closure |

Monitoring systems must not interfere with safety functions. Keep safety-rated functions independent of analytics and connectivity, and treat remote access as a cybersecurity risk requiring review.

---

### Human and Organizational Factors

- **Reporting culture**: near-miss reporting depends on trust that reports lead to fixes rather than blame. Provide simple, non-punitive channels, and close the loop by telling reporters what changed.
- **Workaround detection**: bypassed sensors and altered procedures are diagnostic information about design and workload, so investigate why they occurred.
- **Worker involvement**: include operators and maintenance staff in reviews and in judging whether corrective actions are practical.
- **Fatigue and complacency**: long-term familiarity can lower vigilance. Refresher training and periodic reviews counter this.
- **Turnover and onboarding**: new staff need the same training and competence checks as the original cohort.
- **Privacy and labor considerations**: video, wearable, and behavioral data raise privacy concerns, so define purpose, access, and retention, and follow applicable regulations and agreements.
- **Management commitment**: resource allocation and response to findings determine whether monitoring improves safety in practice.

---

### Change Management and Revalidation Triggers

Any of the following should prompt review and, where safety-relevant, revalidation:

- New or modified tool, workpiece, fixture, or payload.
- Changes to trajectories, speeds, or zone definitions.
- Robot, controller, or safety firmware updates.
- Sensor replacement, relocation, or reconfiguration.
- Layout changes or altered personnel traffic.
- Repairs affecting brakes, drives, or safety devices.
- An incident, near-miss cluster, or drift alarm.
- Newly published standards or manufacturer safety bulletins relevant to the application.

---

### Common Pitfalls

- Treating monitoring as **productivity reporting only**, with no safety metrics.
- Relying on **lagging indicators**, so problems surface only after harm.
- Ignoring **nuisance stops**, which drive workarounds and bypassing.
- Destroying or losing **evidence** through premature restart, power-cycling, or log overwrite.
- Stopping investigation at **operator error** without examining system causes.
- Closing corrective actions without **verification** or **revalidation**.
- Unsynchronized clocks across systems, which makes timeline reconstruction unreliable.
- Alarm fatigue from poorly tuned thresholds.
- Failing to update the **risk assessment** after incidents and changes.
- Not sharing **lessons learned** across similar cells and sites.
- Connecting monitoring to plant networks without reviewing **cybersecurity** exposure.
- Allowing **configuration drift** without periodic integrity checks.
- A punitive culture that suppresses near-miss reporting.

---

### Conclusion

Post-deployment monitoring and incident review keep the safety case for a collaborative robot application valid over its operating life. Effective programs instrument safety functions, configuration integrity, process performance, and human-factors signals, emphasize leading indicators such as near-misses and nuisance stops, and apply statistical drift detection to catch degradation early. When events occur, disciplined response, evidence preservation, system-oriented root cause analysis, prioritized corrective actions, revalidation, and updated risk assessments convert each event into lasting improvement. Sustained success depends equally on organizational factors: a non-punitive reporting culture, worker involvement, management commitment, and cross-site learning. Because legal reporting duties, inspection intervals, and standards vary by jurisdiction and edition, confirm applicable requirements before finalizing a program.

---

**Related Topics**

- Pilot Deployment and Phased Rollout Methodologies
- Collaborative Operation Validation Methods
- Root Cause Analysis Techniques: FTA, 5 Whys, and STAMP/CAST
- Statistical Process Control and CUSUM for Safety Metrics
- Nuisance Stop Analysis and Protective Device Tuning
- Change Management and Configuration Control for Robot Cells
- Safety Function Periodic Testing and Proof Testing
- Incident Reporting Regulations and Record Retention
- Cybersecurity Monitoring for Industrial Robot Networks
- Safety Culture and Near-Miss Reporting Programs