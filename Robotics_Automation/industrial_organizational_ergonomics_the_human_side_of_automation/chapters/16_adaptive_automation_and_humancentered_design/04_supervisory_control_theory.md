## Supervisory Control Theory


### Definition and Conceptual Foundation

Supervisory control theory describes a paradigm in which a human operator does not directly control a system's low-level actuators but instead intermittently programs, monitors, and adjusts an automated controller that executes the closed-loop control task itself. The term was formalized by Thomas Sheridan (MIT), building on earlier work with William Verplanck, as a generalization of remote manipulation and teleoperation research into a broader human-automation systems framework.

The defining structural feature is a hierarchical control architecture: the human interacts with a computer at a high, supervisory level (goals, plans, constraints), and that computer, in turn, closes the loop with the controlled process (a vehicle, robot, plant, or subsystem) at a lower level, generally faster than the human could manage directly.

### The Five-Function Model

Sheridan's canonical formulation decomposes supervisory control into five interacting functions, typically executed in a cycle:

1. **Plan** — The operator formulates or selects a goal and a strategy for achieving it, given current system and environmental state.
2. **Teach (Program)** — The operator translates the plan into commands the automated controller can execute (parameters, setpoints, sequences, constraints).
3. **Monitor** — The automated controller executes the plan while the operator observes system and process state, comparing observed behavior against expectations.
4. **Intervene** — The operator adjusts, corrects, or overrides the automated controller's behavior when monitoring reveals a deviation, fault, or changed goal.
5. **Learn** — The operator (and, in modern systems, the automated controller itself) updates internal models based on outcomes, improving future planning and intervention.

This cycle is not strictly linear; monitoring can trigger a return to planning without intervention, and intervention can occur without a full re-plan.

**Key Points**

- Supervisory control is explicitly a two-level hierarchy: human-to-computer (supervisory, symbolic, intermittent) and computer-to-process (direct, continuous, fast). This distinguishes it from direct manual control, where the human closes the process loop personally.
- The theory predates and underlies later concepts such as Levels of Automation and adaptive automation; LOA can be read as describing *how much* of the five-function cycle is delegated to the automated controller at any given level.
- Supervisory control was originally motivated by problems with long time-delay or bandwidth-limited teleoperation (e.g., undersea and space manipulator control), where direct closed-loop manual control is infeasible due to latency, forcing operators into a "move-and-wait" supervisory strategy.

### Time-Delay and the Origin Problem

A key historical driver of supervisory control theory was the discovery that direct manual teleoperation becomes unstable or highly inefficient under communication time delay (e.g., Earth-to-Moon or Earth-to-Mars latency, or deep-sea acoustic links). Under delay, an operator issuing continuous corrective commands cannot observe the effect of a command before issuing the next one, producing overcorrection and oscillation. Supervisory control resolves this by having the operator issue discrete, higher-level goals that a local automated controller executes in closed loop without delay, only reporting outcomes back to the operator after execution — converting an unstable continuous control problem into a stable discrete/supervisory one.

### Structural Diagram

```mermaid
flowchart TD
    H[Human Operator] -->|Plan and Teach| C[Computer Controller]
    C -->|Execute low-level closed-loop control| P[Controlled Process]
    P -->|Sensor feedback| C
    C -->|Status and summarized state| H
    H -->|Monitor| C
    H -->|Intervene on deviation| C
    C -->|Model update| H
    H -->|Learn and revise plan| H
```

### Example

In undersea telerobotics for offshore oil-well maintenance, an operator on a surface vessel specifies a manipulator arm's target trajectory and force constraints (Plan/Teach) rather than directly joysticking each joint. An onboard controller executes the motion in closed loop locally, compensating for real-time disturbances without operator involvement (fast inner loop). The operator monitors a delayed telemetry feed and video, intervening only if the arm deviates from the expected trajectory or contacts an unexpected obstacle (Monitor/Intervene), then updates future plans based on observed terrain (Learn).

### Relationship to Modern Human-Automation Concepts

| Supervisory Control Concept | Modern Extension |
| --- | --- |
| Plan/Teach functions | Levels of Automation — degree of automated support for planning |
| Monitor function | Situation awareness theory (Endsley); vigilance research |
| Intervene function | Trust calibration; automation reliability research |
| Learn function | Adaptive automation; operator and system co-learning |
| Two-level hierarchy | Human-on-the-loop control (see HITL/HOTL/HOOTL reference) |

Supervisory control theory is generally treated as the parent framework from which "on-the-loop" terminology derives: an operator in Sheridan's supervisory paradigm is, by definition, on-the-loop with respect to the process being controlled, monitoring and intervening rather than directly manipulating actuators.

### Design Considerations

- **Feedback fidelity and latency**: The Monitor function's effectiveness depends on feedback that is timely, sufficiently detailed, and correctly summarized; excessive abstraction in status displays can mask developing faults (a design-level contributor to the out-of-the-loop performance problem).
- **Predictive displays**: To compensate for time delay or automation opacity, predictive displays (showing projected future system state) are a well-established supervisory-control design pattern, particularly in teleoperation.
- **Authority and override latency**: The Intervene function requires clearly defined and rapidly accessible override mechanisms; poorly designed intervention pathways increase the time between fault detection and corrective action.
- **Cognitive load distribution**: Because supervisory control intermittently shifts operator load between high-level planning and monitoring, workload is not constant across the five-function cycle — a consideration directly relevant to dynamic function allocation trigger design.

**Related Topics**

- Levels of Automation (Sheridan-Verplanck taxonomy)
- Human-in-the-loop, on-the-loop, and out-of-the-loop control
- Triggers and methods for dynamic function allocation
- Teleoperation and time-delay compensation
- Predictive displays in supervisory interfaces
- Situation awareness in supervisory monitoring tasks