## Triggers and Methods for Dynamic Function Allocation

### Definition and Conceptual Foundation

Dynamic function allocation (DFA) refers to the real-time, in-mission reassignment of tasks between human operators and automated systems, in contrast to static allocation, where task assignments are fixed at system design time. DFA operates on the premise that the optimal human-automation task split is not constant but varies with operator state, task demands, and environmental conditions over the course of a task.

DFA is the operational mechanism underlying adaptive automation: the trigger detects a condition, and the allocation method executes the resulting change in task assignment. The two must be treated as separate but coupled subsystems — a trigger without a defensible allocation method produces arbitrary switching, while an allocation method without a validated trigger produces poorly timed automation.

### Historical Context: Static vs. Dynamic Allocation

Early human factors work relied on the Fitts List (1951, "MABA-MABA" — Men Are Better At / Machines Are Better At), which assigned functions permanently based on comparative strengths (e.g., machines for speed and repetitive precision, humans for judgment and flexibility). This approach was criticized for:

- Ignoring that human and machine capabilities are context-dependent, not fixed traits
- Producing brittle systems that could not respond to workload spikes, degraded operator states, or unexpected events
- Contributing to the "automation paradox" — automating routine tasks leaves operators with only the rare, high-difficulty tasks, degrading skill retention and situation awareness

DFA emerged in the 1990s (notably through work by Raja Parasuraman, Mica Endsley, and colleagues) as a direct response, reframing allocation as a continuous, condition-dependent process rather than a one-time design decision.

### Triggers for Dynamic Function Allocation

Triggers are the sensing/decision mechanisms that determine *when* a reallocation event should occur. They are typically grouped into four categories.

#### 1. Critical-Event (Event-Based) Triggers

Allocation changes occur upon detection of predefined operational events — system failures, alarms, airspace incursions, threshold breaches. This is deterministic and rule-based (if-then logic), making it the easiest to implement and validate, but it cannot anticipate degraded performance that precedes an event.

#### 2. Measured Operator Workload Triggers

Allocation changes are driven by real-time estimates of operator mental workload, using:

- **Primary/secondary task performance** — degradation in a secondary task indicates spare capacity has been exhausted
- **Physiological measures** — heart rate variability (HRV), electrodermal activity (EDA), pupillometry, electroencephalography (EEG, particularly frontal theta and parietal alpha band power)
- **Subjective workload scales** — NASA-TLX or SWAT, though these are generally too slow for real-time triggering and are used for offline validation of physiological models instead

The general logic: as estimated workload crosses an upper threshold, tasks are automated (offloaded from the human); as workload drops below a lower threshold, tasks may be returned to the human to preserve skill and engagement.

#### 3. Modeling-Based Triggers

A computational model of task demands (e.g., a queuing model of operator task load, or a cognitive architecture such as ACT-R) predicts operator state without direct physiological measurement, estimating workload from task-environment parameters such as number of concurrent subtasks, time pressure, and task interleaving.

#### 4. Performance-Based (Hybrid) Triggers

Allocation is adjusted based on direct measures of operator task performance (error rate, response latency, tracking deviation) relative to a performance criterion, often combined with physiological or event-based triggers in a hybrid architecture to reduce false-positive switching.

### Methods of Allocation (Execution Mechanisms)

Once a trigger fires, the *method* determines how control is transferred.

| Method | Description | Characteristics |
| --- | --- | --- |
| **Level-based (LOA shifting)** | System moves along a Level of Automation (LOA) taxonomy (e.g., Sheridan-Verplanck 10-level scale) in response to the trigger | Coarse-grained; well-suited to critical-event triggers |
| **Task/function-based** | Discrete functions (e.g., navigation, communication, monitoring) are individually handed off, rather than shifting the LOA of the entire system | Finer-grained; supports partial automation of a task set |
| **Model-based (adaptive aiding)** | Continuous adjustment driven by real-time operator/task models rather than discrete steps | Requires validated real-time state estimation; most technically demanding |
| **Human-initiated (adaptable automation)** | The operator explicitly requests the change (distinct from "adaptive automation," where the system initiates it) | Preserves operator authority; avoids trust/predictability issues, at the cost of relying on accurate operator self-assessment |

**Key Points**

- Adaptive automation = system-initiated DFA; adaptable automation = human-initiated DFA. These terms are frequently conflated but are functionally distinct in the literature.
- Trigger sensitivity trades off against stability: overly sensitive triggers cause "flip-flopping" between allocation states, degrading trust and situation awareness. This is analogous to hysteresis-avoidance problems in control systems, and is typically solved by requiring sustained threshold breaches (dwell time) before switching.
- The "out-of-the-loop" (OOTL) performance problem — reduced situation awareness and skill degradation under sustained automation — is a central justification for returning tasks to the operator during low-workload periods, not just offloading during high-workload periods.

### Trigger-to-Allocation Decision Flow

```mermaid
flowchart TD
    A[Continuous State Sensing] --> B{Trigger Type}
    B -->|Critical Event| C[Rule-based threshold check]
    B -->|Workload Measure| D[Physiological/performance estimate]
    B -->|Model-based| E[Predictive task-demand model]
    C --> F{Threshold breached and dwell time met}
    D --> F
    E --> F
    F -->|No| A
    F -->|Yes| G[Select Allocation Method]
    G --> H[LOA shift]
    G --> I[Task-level handoff]
    G --> J[Model-based continuous adjustment]
    H --> K[Update operator interface and feedback]
    I --> K
    J --> K
    K --> A
```

### Example

A UAV ground-control station uses EEG-derived engagement index as a workload trigger. When the index exceeds a threshold sustained for 8 seconds (dwell time to avoid false triggering), the system automatically executes a task-level handoff: waypoint navigation is transferred to autopilot while target identification remains manual. When the engagement index falls into a mid-range band for a sustained period, navigation is returned to the operator to counteract skill decay — an explicit application of the OOTL mitigation principle described above.

### Design Considerations

- **Predictability and trust**: Operators must be able to anticipate *why* a reallocation occurred; opaque triggering undermines calibrated trust in automation.
- **Feedback saliency**: The interface must clearly indicate current allocation state and the reason for any transition (event log, mode annunciation).
- **Validation burden**: Physiological and model-based triggers require substantial calibration per operator and per task domain; cross-operator generalizability is a persistent [Unverified] challenge, as individual physiological baselines vary considerably.
- **Certification/safety implications**: In safety-critical domains (aviation, nuclear control rooms), system-initiated reallocation raises certification and liability questions, since authority transfer must be auditable and bounded by clear operational envelopes.

**Related Topics**

- Levels of Automation (Sheridan-Verplanck taxonomy)
- Adaptive vs. adaptable automation
- Out-of-the-loop performance problem
- Operator workload measurement (physiological and subjective)
- Human-automation trust calibration
- Automation transparency and mode awareness