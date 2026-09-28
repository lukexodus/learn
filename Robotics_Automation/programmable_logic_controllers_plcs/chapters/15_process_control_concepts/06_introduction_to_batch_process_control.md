## Introduction to Batch Process Control


### Overview

Batch process control governs processes that produce material in discrete, finite quantities (batches) through a defined sequence of operations, as opposed to continuous processes that run indefinitely at steady state. Batch control combines sequential logic (discrete state transitions), regulatory control (PID loops within each state), and recipe management into a unified control strategy.

### Batch vs. Continuous Process Control

| Characteristic | Continuous Process | Batch Process |
| --- | --- | --- |
| Operation | Runs indefinitely at steady state | Discrete, finite production runs with defined start/end |
| Control focus | Maintaining steady-state setpoints | Executing an ordered sequence of steps/phases |
| Product identity | Single continuous stream | Discrete lots/batches, individually traceable |
| Typical control tools | PID loops, cascade, feedforward | State machines/sequencing plus embedded PID loops |
| Examples | Oil refining, power generation, water treatment | Pharmaceutical manufacturing, food/beverage production, specialty chemicals |

**Key Points**

- [Inference] Many real industrial processes are not purely one or the other; a batch process frequently contains continuous-style PID loops operating within individual steps (e.g., a heating step regulated by a temperature PID loop), so the distinction is about overall process structure rather than the complete absence of continuous control techniques.

### The ISA-88 (IEC 61512) Standard

**Key Points**

- ISA-88 (also published internationally as IEC 61512) is the standard reference framework for batch process control terminology and structure, widely adopted across pharmaceutical, food/beverage, and specialty chemical industries.
- It establishes a **physical model** (equipment hierarchy) and a **procedural model** (recipe hierarchy) that are deliberately kept separate, allowing the same procedural logic to be reused across different physical equipment where feasible.

**Physical Model Hierarchy**

```mermaid
flowchart TD
    Enterprise --> Site
    Site --> Area
    Area --> ProcessCell[Process Cell]
    ProcessCell --> Unit
    Unit --> EquipmentModule[Equipment Module]
    EquipmentModule --> ControlModule[Control Module]
```

- **Process Cell**: A collection of units that together can carry out one or more batches.
- **Unit**: A collection of equipment (e.g., a reactor vessel with its associated agitator, jacket, and instrumentation) that can carry out one or more major processing activities.
- **Equipment Module**: A functional group of equipment within or across units that can carry out a specific process function (e.g., a dosing skid).
- **Control Module**: The lowest level — typically a single actuator/sensor pairing (e.g., a valve and its associated PLC control logic) that performs a basic control function.

**Procedural (Recipe) Model Hierarchy**

```mermaid
flowchart TD
    Procedure --> UnitProcedure[Unit Procedure]
    UnitProcedure --> Operation
    Operation --> Phase
```

- **Procedure**: The highest-level strategy for making a batch, often spanning multiple units.
- **Unit Procedure**: A sequence of operations that takes place within a single unit (e.g., all steps performed within one reactor).
- **Operation**: A sequence of phases that together accomplish a significant processing task (e.g., "Charge Reactants").
- **Phase**: The smallest independently executable element of a procedure (e.g., "Open Feed Valve," "Heat to Setpoint") — phases are the building blocks that map most directly onto PLC-level logic.

### Recipe Types (ISA-88)

**Key Points**

- **General recipe**: Site-independent, equipment-independent description of the process (e.g., a formulation and process description usable across an enterprise).
- **Site recipe**: Adapted from the general recipe for a specific site's terminology, units, and regulatory requirements.
- **Master recipe**: Adapted for a specific process cell, including equipment-specific parameters and formulas, ready to generate control recipes.
- **Control recipe**: A copy of the master recipe, instantiated for a specific batch execution, that may be modified with batch-specific values (e.g., actual raw material lot quantities) without altering the master recipe itself.

[Inference] This layered recipe structure exists specifically to separate "how we make this product in general" from "how this specific batch was actually made," which supports both recipe reuse across sites and batch-specific genealogy/traceability records required in regulated industries.

### Batch State Model

ISA-88 also defines a standard state model governing how a batch, procedure, or phase can transition between execution states:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Paused: Hold
    Paused --> Running: Restart
    Running --> Complete: Finish
    Running --> Aborting: Abort
    Paused --> Aborting: Abort
    Aborting --> Aborted
    Complete --> [*]
    Aborted --> [*]
```

**Key Points**

- **Hold/Restart**: Allows an operator to safely pause a batch step (e.g., due to an upstream delay) and later resume from the same state, rather than requiring a full stop and restart from the beginning.
- **Abort**: A controlled termination of the batch, typically triggering a defined shutdown sequence to leave the equipment in a safe state, distinct from simply de-energizing outputs.
- [Inference] Implementing a full standard state model (rather than ad hoc start/stop logic) is what allows a batch control system to handle real-world operational interruptions (equipment faults, material shortages, operator intervention) without requiring the entire batch to restart from scratch.

### PLC Implementation Patterns for Batch Sequencing

**Sequential Function Chart (SFC)**

Many PLC platforms (particularly those supporting IEC 61131-3) implement batch phase logic using Sequential Function Charts, a graphical language specifically designed for representing sequential, step-based logic with defined transition conditions.

```mermaid
flowchart TD
    S1[Step 1: Open Feed Valve] -->|Valve Confirmed Open| T1{Transition}
    T1 --> S2[Step 2: Start Agitator]
    S2 -->|Agitator Running Confirmed| T2{Transition}
    T2 --> S3[Step 3: Heat to Setpoint]
    S3 -->|Temperature Reached| T3{Transition}
    T3 --> S4[Step 4: Hold Time]
```

**Key Points**

- Each step in an SFC typically maps to actions (e.g., energize an output, start a PID loop) executed while that step is active, and transitions define the conditions (sensor feedback, timer expiration, operator confirmation) required to advance to the next step.
- [Confirmed] IEC 61131-3 formally defines Sequential Function Chart as one of its standard programming languages, alongside Ladder Diagram, Function Block Diagram, Structured Text, and Instruction List, though vendor support and specific SFC feature sets vary by PLC platform.

**State Machine Implementation in Structured Text**

Where a platform lacks native SFC support, equivalent sequencing logic is commonly implemented as an explicit state variable checked via CASE/switch logic:

```text
// Simplified batch phase state machine (Structured Text style)
CASE Phase_State OF
    0: // Idle
        IF Start_Command THEN
            Phase_State := 10;
        END_IF;

    10: // Open Feed Valve
        Feed_Valve := TRUE;
        IF Feed_Valve_Confirmed THEN
            Phase_State := 20;
        END_IF;

    20: // Start Agitator
        Agitator_Run := TRUE;
        IF Agitator_Running_Feedback THEN
            Phase_State := 30;
        END_IF;

    30: // Heat to Setpoint
        Heater_PID_Enable := TRUE;
        Heater_PID_Setpoint := Recipe_Target_Temp;
        IF Temp_PV >= Recipe_Target_Temp THEN
            Phase_State := 40;
        END_IF;

    40: // Hold Timer
        Hold_Timer.Start(duration := Recipe_Hold_Time);
        IF Hold_Timer.Done THEN
            Phase_State := 999; // Complete
        END_IF;

    999: // Complete
        Batch_Complete := TRUE;
END_CASE;
```

**Key Points**

- Note the pattern of setting an output or enabling a regulatory control loop (e.g., `Heater_PID_Enable`), then checking a confirming feedback condition before advancing — this reflects the same feedback-driven verification principle found in basic closed-loop control, applied at the sequencing level.
- Recipe parameters (`Recipe_Target_Temp`, `Recipe_Hold_Time` in the example) are read from a recipe/formula data structure rather than hardcoded, allowing the same phase logic to execute different batches with different parameters.

### Recipe-Driven Parameterization

**Key Points**

- A key benefit of batch control architecture is separating fixed **equipment phase logic** (the sequence and safety interlocks, which change infrequently) from variable **recipe parameters** (target temperatures, hold times, ingredient quantities, which change per product or per batch).
- This separation allows the same physical equipment to produce multiple different products by loading different recipe parameter sets into otherwise identical phase logic.

### Batch Records and Traceability

**Key Points**

- Regulated industries (particularly pharmaceutical manufacturing under GMP requirements) require an **electronic batch record** documenting every parameter, timestamp, operator action, and deviation associated with a specific batch execution.
- This traceability requirement is closely related to historian and data logging concepts (covered separately) — batch-specific data is often tagged with a batch ID so historian records can be queried and associated with a specific control recipe execution after the fact.
- [Inference] The combination of a control recipe (a copy of the master recipe specific to one batch execution) and a complete historian-logged record of actual process values during that execution together form the basis of batch genealogy — the ability to trace a finished product lot back to the exact conditions under which it was produced.

### Common Batch Control System Components

| Component | Role |
| --- | --- |
| Recipe management system | Stores master/general recipes; generates control recipes for execution |
| Batch execution engine | Sequences phases/operations according to the procedural model, handling hold/resume/abort |
| Equipment phase logic (PLC) | Implements the actual step-by-step control actions and interlocks at the equipment level |
| Historian/batch reporting | Logs process data tagged by batch ID for traceability and quality review |

**Next Steps**

- ISA-88 procedural model in depth: procedures, unit procedures, operations, and phases
- Interlocking and permissive logic design for batch phase safety
- Batch reporting and electronic batch record (EBR) systems
- Recipe management software integration with PLC-level phase logic
- Exception handling patterns: hold, restart, and abort sequence design