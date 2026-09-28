## Human-in-the-loop, On-the-loop, and Out-of-the-loop Control

### Definition and Conceptual Foundation

These three terms describe a spectrum of operator involvement in a closed control loop between a human operator and an automated or autonomous system, distinguished by where monitoring, decision authority, and execution responsibility sit at any given moment.

- **In-the-loop (HITL)**: The human actively performs or directly commands each control action; the system executes only what the operator specifies, cycle by cycle.
- **On-the-loop (HOTL)**: The system operates autonomously through full control cycles; the human monitors system behavior and retains override/intervention authority but does not issue routine commands. Also referred to as "management by exception" or supervisory control.
- **Out-of-the-loop (HOOTL)**: The system operates with no active human monitoring or intervention capability in real time; the human is excluded from the control cycle entirely, whether by design (full autonomy) or as an unintended side effect of sustained on-the-loop supervision.

This taxonomy is distinct from, but closely related to, Sheridan and Verplanck's Levels of Automation (LOA) scale: LOA describes *how much* of a task is automated at a given level, while in/on/out-of-the-loop describes the operator's *cognitive and attentional position relative to the control loop* at that level.

### The OOTL Performance Problem

"Out-of-the-loop" carries a second, more specific meaning in human factors research: a well-documented degradation in operator capability that results from prolonged on-the-loop supervision of automation, distinct from designed-in full autonomy. This is the central risk that motivates dynamic function allocation and adaptive automation research (see the DFA reference on triggers and allocation methods for the mitigation mechanism).

The OOTL problem has three principal components, identified primarily through the work of Raja Parasuraman, Mica Endsley, and Christopher Wickens:

#### 1. Vigilance Decrement

Sustained passive monitoring of a reliable automated system produces declining detection rates for rare failure events, consistent with classic vigilance research (Mackworth's Clock Test paradigm). Detection rates for automation failures can fall substantially below those observed under active manual control of the same task.

#### 2. Skill Decay

Manual skills not regularly exercised degrade over time (psychomotor skills degrade faster than cognitive/procedural skills). This is especially significant in domains with rare manual-takeover requirements, such as commercial aviation, where "automation dependency" has been implicated in accident investigations involving delayed or incorrect manual recovery from automation-off states.

#### 3. Loss of Situation Awareness (SA)

Passive monitors build and maintain substantially weaker mental models of system and environmental state than active controllers performing the same task, per Endsley's three-level SA model (perception, comprehension, projection). This occurs because active control requires continuous integration of state information to generate the next action, whereas passive monitoring does not impose this integration demand — a mechanism sometimes termed the "generation effect" in SA literature.

**Key Points**

- The OOTL problem is not merely "attention lapses" — it is a structural consequence of *how* information is processed differently under active control versus passive monitoring, even when perceptual attention is nominally maintained.
- Higher automation reliability paradoxically *worsens* OOTL risk, since near-perfect reliability further reduces the base rate of events that would otherwise refresh operator engagement and SA.
- The problem is most severe at high, static levels of automation; intermittent active engagement (via DFA or scheduled manual segments) is the primary mitigation studied in the literature.

### Comparison Across the Spectrum

| Dimension | In-the-loop | On-the-loop | Out-of-the-loop |
| --- | --- | --- | --- |
| Command authority | Human, continuous | System, human can override | System, no human override path |
| Operator role | Controller | Monitor/supervisor | None (excluded) or passive observer |
| Workload | Higher, sustained | Lower, episodic (monitoring) | Minimal to none |
| Situation awareness | High (self-generated) | Degrades over time | Typically low |
| Takeover readiness | N/A (already in control) | Variable, degrades with time-on-task | Often poor if takeover is later required |
| Failure detection | Immediate (direct feedback) | Delayed, vigilance-dependent | Absent |

### Control Loop Position Diagram

```mermaid
flowchart LR
    subgraph InLoop [In-the-loop]
    A1[Sense] --> A2[Decide] --> A3[Act - Human]
    end
    subgraph OnLoop [On-the-loop]
    B1[Sense - System] --> B2[Decide - System] --> B3[Act - System]
    B3 -.monitor.-> B4[Human Supervisor]
    B4 -.override path.-> B2
    end
    subgraph OutLoop [Out-of-the-loop]
    C1[Sense - System] --> C2[Decide - System] --> C3[Act - System]
    C4[Human - no active channel]
    end
```

### Example

In a commercial flight deck, the pilot is in-the-loop during manual takeoff and landing, on-the-loop during cruise under autopilot and flight management system control (monitoring flight path, fuel, and traffic while retaining override authority via autopilot disconnect), and can become functionally out-of-the-loop during extended stable cruise segments if monitoring vigilance and SA degrade — a condition implicated in several loss-of-control-in-flight investigations where pilots did not recognize or correctly diagnose an automation mode change before manual intervention was required.

### Mitigation Approaches

- **Dynamic function allocation**: Periodically returning tasks to the operator to refresh SA and skill (see the dedicated reference on DFA triggers and methods).
- **Automation transparency**: Continuous, salient feedback on system state and intent, reducing the SA gap inherent to on-the-loop supervision without requiring full manual control.
- **Adaptive aiding at intermediate LOA**: Selecting LOA levels that preserve some form of active engagement (e.g., management-by-consent rather than management-by-exception) rather than jumping directly from full manual to full autonomy.
- **Scheduled manual practice**: Deliberately scheduling manual control segments independent of triggers, to counteract skill decay directly (a design-level rather than trigger-driven mitigation).

**Related Topics**

- Levels of Automation (Sheridan-Verplanck taxonomy)
- Triggers and methods for dynamic function allocation
- Vigilance and sustained attention theory
- Endsley's three-level situation awareness model
- Automation trust calibration
- Mode confusion and automation surprises