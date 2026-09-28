## Sequential Function Chart Design Patterns


### Overview

Sequential Function Chart (SFC) design patterns are recurring, proven structural approaches for organizing step/transition logic to solve common process control problems — handling faults, allowing manual intervention, coordinating parallel equipment, and managing recipe-driven variability. While the base syntax of SFC (steps, transitions, actions, branching) defines what is graphically possible, design patterns address how experienced practitioners combine those elements to produce robust, maintainable, and operationally sound sequence control.

### Linear Sequence with Fault Branch Pattern

**Structure**

A primary linear sequence runs the normal process, with a parallel or alternate path providing an escape route to a dedicated fault-handling state from any point in the sequence.

```mermaid
stateDiagram-v2
    [*] --> Step_Idle
    Step_Idle --> Step_Fill: StartCmd
    Step_Fill --> Step_Mix: FillComplete
    Step_Mix --> Step_Discharge: MixComplete
    Step_Discharge --> Step_Idle: DischargeComplete
    Step_Fill --> Step_Fault: AnyFault
    Step_Mix --> Step_Fault: AnyFault
    Step_Discharge --> Step_Fault: AnyFault
    Step_Fault --> Step_Idle: FaultAcknowledged
```

**Key Points**

- Rather than adding a fault-check condition to every single normal transition individually, this pattern typically uses a selection branch from each normal step, where a global `AnyFault` condition provides a common escape transition to the fault state from any active step in the main sequence.
- The fault state's exit condition (returning to Idle or resuming the sequence) should generally require deliberate operator acknowledgment rather than automatically clearing when the fault condition itself clears, ensuring an operator is aware a fault occurred even if it was transient.
- A key design decision is whether the sequence resumes from where it was interrupted after a fault clears, or always restarts from a defined safe state (commonly Idle) — resuming mid-sequence requires the chart to preserve enough state information to safely continue, while restarting from Idle is simpler but may discard partially-completed work.

### Manual/Automatic Mode Selection Pattern

**Structure**

A selection branch near the top of the chart routes execution into either an automatic sequence path or a manual/jog control path, based on a mode-select input, with both paths converging back to a common point.

**Key Points**

- This pattern keeps automatic sequencing logic and manual override logic clearly separated within the chart structure, rather than interleaving mode-check conditions throughout every individual step of a single unified sequence.
- Transitioning between manual and automatic mode mid-sequence requires careful design consideration: abruptly switching modes while equipment is mid-operation (e.g., a valve partially open, a motor running) can leave the system in an inconsistent state if the chart does not explicitly define safe transition behavior between the two paths.
- Many implementations restrict mode switching to only be permitted when the sequence is in a defined safe state (such as Idle), using an interlock condition on the mode-select transition itself, rather than allowing an uncontrolled mode change from any arbitrary point in an active sequence.

### Parallel Equipment Synchronization Pattern

**Structure**

Simultaneous (AND) branching is used to coordinate multiple pieces of equipment that must complete their individual operations before a joint next step can proceed — for example, two independent fill stations that must both complete filling before a combined mixing step begins.

```mermaid
flowchart TD
    A[Step: Start Both Fills] ==> B[Branch A: Fill Station 1]
    A ==> C[Branch B: Fill Station 2]
    B --> D[Station 1 Complete]
    C --> E[Station 2 Complete]
    D ==> F[Convergence: Both Complete]
    E ==> F
    F --> G[Step: Begin Combined Mix]
```

**Key Points**

- The double-line simultaneous branch/convergence notation ensures the combined mixing step cannot begin until both independent fill branches have genuinely reached their respective completion steps, correctly modeling the process requirement that neither station's contribution can be skipped or assumed complete prematurely.
- This pattern is particularly valuable where the two parallel branches may complete at differing times due to normal process variation (e.g., differing fill rates), since the convergence transition inherently waits for the slower of the two branches without requiring explicit additional timing logic.

### Recipe-Driven Step Parameterization Pattern

**Structure**

Rather than encoding fixed setpoint values directly into each step's actions, a step's actions reference variables that are populated from a selected recipe data structure (an array of structures, indexed by a selected recipe number) before the sequence begins.

**Key Points**

- This pattern separates the sequence's structural logic (the steps and transitions themselves) from the specific numerical parameters governing each run (mix time, temperature setpoint, fill quantity), allowing the same chart structure to produce different product variants simply by loading a different recipe's parameter set before starting the sequence.
- Combining this pattern with the array-of-structures data organization approach and a block-copy instruction to atomically load the selected recipe's parameters into active working variables before the sequence begins is a common, robust implementation approach, avoiding inconsistent partial-parameter states.

### Interlocked Step Entry Pattern

**Structure**

A transition into a given step includes not only the "normal" progression condition but also an explicit safety or equipment-readiness interlock condition, ensuring the step is never entered unless genuinely safe/ready conditions are met, independent of whether the nominal process condition alone would otherwise be satisfied.



```
Transition condition: PreviousStepComplete AND SafetyInterlockOK AND EquipmentReady
```

**Key Points**

- This pattern deliberately keeps interlock conditions explicit and visible directly on the relevant transitions, rather than relying solely on a separate, less visible mechanism (such as a Master Control Relay zone) to prevent unsafe step entry, improving the auditability of exactly which conditions guard each critical step transition.

### Hold/Resume (Pause) Pattern

**Structure**

A selection branch allows the active sequence to divert into a dedicated "Held" step whenever a pause command is received, with a return transition back to the specific step that was active when the hold occurred, requiring the chart to record which step to resume.

**Key Points**

- Implementing a genuine resume-from-hold capability (returning to the exact step that was active, rather than restarting) typically requires an auxiliary variable that records the identity of the step active at the moment of the hold, since the SFC's own step-active states alone do not inherently provide a mechanism to "remember" a previously active step once execution has left it.
- A simpler, often more robust alternative used in some designs is to place equipment into a known, explicitly-defined safe hold condition (rather than literally freezing mid-step) and always resume from a small set of well-defined resumption points, reducing the complexity and risk of resuming into an ambiguous or unsafe partial-completion state.

### Common Errors and Pitfalls

**Key Points**

- **Fault branch without deliberate acknowledgment**: Allowing a fault-handling branch to automatically clear and return to normal sequencing the moment the underlying fault condition disappears, without requiring operator acknowledgment, risks masking transient faults that should have prompted investigation.
- **Uncontrolled mode switching mid-sequence**: Permitting manual/automatic mode transitions from any arbitrary point in an active sequence, without restricting them to defined safe states, can leave equipment in an inconsistent condition.
- **Incomplete parallel branch convergence conditions**: Designing a simultaneous convergence that does not correctly require all parallel branches to reach genuine completion (e.g., relying on a timeout instead of an actual completion confirmation from each branch) can allow a combined step to begin prematurely.
- **Recipe parameters loaded inconsistently or mid-transfer**: Failing to use an atomic block-copy approach when loading recipe parameters into active variables risks a scan boundary occurring mid-transfer, potentially exposing the sequence to a mix of old and new parameter values. [Inference — general data-consistency concern, consistent with related Data Move instruction guidance]
- **Ambiguous resume-from-hold behavior**: Implementing a hold/resume pattern without a well-defined mechanism for tracking or safely re-establishing the correct resumption point can result in the sequence resuming into an unsafe or ambiguous state.

**Next Steps**

- Sequential Function Chart (SFC) Language
- Modular Program Organization Units
- Arrays and User-Defined Data Structures
- Master Control Relay Instructions
- Recipe Management and HMI Data Integration
- Batch Process Control and ISA-88