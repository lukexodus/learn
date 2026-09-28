## Human-in-the-Loop and Human-on-the-Loop System Design


### Overview

Human-in-the-loop (HITL) and human-on-the-loop (HOTL) are two paradigms for structuring the relationship between human operators and autonomous or semi-autonomous systems in cyber-physical environments. The distinction centers on where human judgment sits relative to the control loop: as a required participant in each decision cycle (HITL), or as a supervisor monitoring and able to intervene in an otherwise autonomous loop (HOTL). This distinction shapes safety architecture, latency requirements, and operator workload design in Industry 4.0 systems such as collaborative robotics, autonomous guided vehicles, and adaptive process control.

### Core Concepts

#### Definitional Comparison

| Dimension | Human-in-the-Loop (HITL) | Human-on-the-Loop (HOTL) |
| --- | --- | --- |
| Human role | Active participant in each decision | Supervisor, intervenes as needed |
| Autonomy level | Low to moderate | High, with override capability |
| Decision latency | Bounded by human response time | System-paced; human acts on exception |
| Typical use case | Teleoperation, quality inspection sign-off | Fleet supervision, autonomous process control |
| Failure mode risk | Operator fatigue, bottleneck | Automation complacency, skill decay |

A third category, **human-out-of-the-loop** (fully autonomous, no human oversight point), is generally avoided in safety-critical industrial contexts except within well-bounded, extensively validated subsystems.

#### Control Loop Placement

```mermaid
flowchart TD
    subgraph HITL["Human-in-the-Loop"]
        A1[Sensor Input] --> A2[System Proposes Action]
        A2 --> A3{Human Reviews/Approves}
        A3 -->|Approve| A4[Actuator Executes]
        A3 -->|Reject/Modify| A2
    end

    subgraph HOTL["Human-on-the-Loop"]
        B1[Sensor Input] --> B2[System Decides Autonomously]
        B2 --> B3[Actuator Executes]
        B3 --> B4[Human Monitors Dashboard]
        B4 -->|Anomaly Detected| B5[Human Intervenes / Overrides]
        B5 --> B2
    end
```

### Design Considerations by Paradigm

#### Human-in-the-Loop Design

- **Key Points**
  - Requires explicit interaction design: what information is presented, in what format, and within what decision window
  - Common in applications with legal/regulatory sign-off requirements (e.g., pharmaceutical batch release, safety-critical weld inspection)
  - System must degrade gracefully if the human does not respond within the expected window (timeout behavior must be defined: hold state, safe stop, or default action)
  - Interaction latency budget must account for cognitive processing time, not just UI response time

**Example: HITL Approval Gate in a Robotic Cell**

```python
class HITLApprovalGate:
    """
    Requires operator confirmation before a robotic arm executes
    a high-force or safety-relevant action.
    """
    def __init__(self, timeout_seconds=30, default_action="safe_hold"):
        self.timeout_seconds = timeout_seconds
        self.default_action = default_action

    def request_approval(self, proposed_action, context):
        """
        Presents proposed_action and context to the HMI, waits for
        operator input up to timeout_seconds.
        Returns: 'approved', 'rejected', or the default_action on timeout.
        """
        display_to_hmi(proposed_action, context)
        response = wait_for_operator_input(timeout=self.timeout_seconds)

        if response is None:
            log_event("HITL_TIMEOUT", proposed_action, self.default_action)
            return self.default_action

        log_event("HITL_DECISION", proposed_action, response)
        return response

    def execute_if_approved(self, robot_controller, proposed_action, context):
        decision = self.request_approval(proposed_action, context)
        if decision == "approved":
            robot_controller.execute(proposed_action)
        else:
            robot_controller.enter_safe_state()
```

[Unverified]: specific timeout durations and default-action policies are application-specific and typically defined by a risk assessment (e.g., per ISO 12100) rather than a universal standard value.

#### Human-on-the-Loop Design

- **Key Points**
  - Central design challenge is **automation complacency**: as autonomous performance improves, operator vigilance tends to decrease, degrading intervention readiness — a well-documented phenomenon in human factors research on supervisory control
  - Alerting design must balance sensitivity (catching real anomalies) against alarm fatigue (excessive false positives eroding trust and response)
  - Override mechanisms require unambiguous, low-latency activation (physical e-stop, single-action software override) — override should never be gated behind multi-step confirmation in time-critical scenarios
  - Situational awareness dashboards must convey system state, confidence, and rationale, not just raw sensor values, to support effective intervention decisions

**Example: HOTL Supervisory Monitor with Anomaly Escalation**

```python
class HOTLSupervisoryMonitor:
    """
    Monitors an autonomous process loop, escalating to human operator
    only when confidence drops below threshold or an anomaly is detected.
    """
    def __init__(self, confidence_threshold=0.85):
        self.confidence_threshold = confidence_threshold
        self.autonomous_controller = AutonomousController()

    def control_cycle(self, sensor_state):
        action, confidence = self.autonomous_controller.decide(sensor_state)

        if confidence < self.confidence_threshold:
            self.escalate_to_operator(sensor_state, action, confidence)
            return  # Hold pending operator decision

        self.autonomous_controller.execute(action)
        self.update_dashboard(sensor_state, action, confidence, status="autonomous")

    def escalate_to_operator(self, sensor_state, proposed_action, confidence):
        alert = {
            "sensor_state": sensor_state,
            "proposed_action": proposed_action,
            "confidence": confidence,
            "severity": self.classify_severity(confidence)
        }
        send_alert_to_hmi(alert)
        log_event("HOTL_ESCALATION", alert)

    def classify_severity(self, confidence):
        if confidence < 0.5:
            return "critical"
        elif confidence < self.confidence_threshold:
            return "warning"
        return "nominal"
```

### Safety Architecture Integration

Both paradigms must integrate with functional safety frameworks rather than exist as a separate layer bolted onto control logic.

- **Key Points**
  - IEC 61508 / ISO 13849 (machinery safety) define requirements for safety-related control functions; human override paths are typically implemented as a Safety Instrumented Function (SIF) independent of the primary autonomous control path
  - The override/e-stop path should be architected on a separate, simpler, and more rigorously verified control channel than the primary decision logic, following diverse redundancy principles
  - Response time for HOTL override must be validated against worst-case hazard propagation time in the physical process (how fast can harm occur if intervention is delayed)

```mermaid
flowchart LR
    A[Primary Autonomous Control Path] --> B[Actuator]
    C[Operator Override Input] -->|Independent Safety Channel| D[Safety PLC / SIF]
    D -->|Overrides| B
    D -.->|Diagnostic Feedback| E[HMI Status Display]
```

### Operator Workload and Human Factors

- **Key Points**
  - Task allocation between human and system should follow function-allocation principles (e.g., adapted Fitts' List: assign tasks based on relative human vs. machine strengths — humans for judgment/exception handling, machines for repetitive precision/speed)
  - Skill decay is a documented risk in long-running HOTL deployments: operators who rarely intervene may lose proficiency needed for the rare high-stakes intervention
  - Periodic manual-control drills or simulated intervention scenarios are a common mitigation for skill decay, though [Inference] effectiveness varies by implementation and is difficult to benchmark generally
  - Mode confusion (operator uncertain whether the system is in autonomous or manual mode) is a recurring root cause in automation-related incidents across domains (aviation, process control); explicit, unambiguous mode indication is a standard mitigation

### Transition Strategies: HITL to HOTL

Systems often evolve from HITL toward HOTL as autonomous reliability is validated over time, rather than being designed as HOTL from initial deployment.

```mermaid
flowchart TD
    A[Phase 1: Full HITL - every action approved] --> B[Phase 2: HITL with batch approval]
    B --> C[Phase 3: HOTL with narrow autonomy scope]
    C --> D[Phase 4: HOTL with expanded autonomy scope]
    D -.->|Confidence validated via incident data| C
```

- **Key Points**
  - This staged approach allows accumulation of performance and failure data at each phase before expanding autonomous scope
  - Rollback capability (returning to a more conservative phase) should be architecturally preserved, not treated as a one-way migration

### Practical Implementation Considerations

- **Key Points**
  - HMI design should be validated with representative operators under realistic time pressure, not just functional walkthroughs, since decision quality under cognitive load differs from idealized testing conditions
  - Logging must capture both system decisions and human decisions/overrides with sufficient context for post-incident analysis
  - Regulatory and insurance requirements in some sectors (e.g., autonomous mobile robots in shared workspaces) may mandate a specific paradigm or minimum human oversight level; this should be confirmed against applicable regional standards before architecture is finalized

### Conclusion

Human-in-the-loop and human-on-the-loop are not merely UI choices but fundamental architectural decisions that determine safety design, latency budgets, and operator training requirements. HITL trades throughput for direct human judgment at each decision point; HOTL trades constant engagement for supervisory efficiency at the cost of complacency risk. Effective systems treat the human-machine interface as a safety-critical component, with override paths engineered as independently verified safety functions rather than software conveniences.

**Related Topics**

- Function allocation frameworks (Fitts' List and modern adaptations)
- Automation complacency and vigilance decrement in supervisory control research
- ISO 13849 / IEC 61508 functional safety architecture for human override paths
- Mode confusion and automation surprise in human-machine interaction
- Collaborative robot (cobot) safety standards (ISO/TS 15066)
- HMI design validation methodologies under cognitive load