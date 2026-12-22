## Physical, Procedural, and Process Models


### Overview

ISA-88 (ANSI/ISA-88, adopted internationally as IEC 61512) describes batch manufacturing with three complementary models. Each answers a different question, and together they separate *what is made* from *how it is sequenced* and *what equipment does the work*.

| Model | Question It Answers | Describes | Typical Owner |
| --- | --- | --- | --- |
| Physical Model | What equipment exists and how is it organized? | Hierarchy of equipment from enterprise down to control module | Process and automation engineers |
| Procedural Control Model | How are the steps sequenced and executed? | Hierarchy of procedural elements from procedure down to phase | Automation and recipe engineers |
| Process Model | What happens to the material, regardless of equipment? | Hierarchy of process activities from process down to process action | Process and product development engineers |

The core design principle is the **separation of product knowledge from equipment capability**. A recipe refers to process activities and equipment requirements. The equipment supplies phases and basic control. A batch manager, which may be PLC code or batch software, binds the two at run time. As a result, a plant can change products by changing recipe data, and can change equipment by providing the same phase capabilities.

**Key Points**

- The Physical Model is about **equipment**, the Process Model is about **material transformation**, and the Procedural Control Model is about **sequence execution**.
- The **unit** is the central object of the physical hierarchy: it executes one batch at a time and is the unit of allocation.
- The **phase** is the central object of the procedural hierarchy: it is the lowest level that performs a process-oriented task and the main interface between recipe logic and PLC code.
- The three models are linked by **mapping** (process actions map to phases, process operations map to operations, and procedural elements execute on units and equipment modules).
- The models are conceptual. They do not prescribe a programming language, a vendor, or a specific number of levels that must be implemented in a given project.

### How the Three Models Relate

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img">
<title>Relationship of the Physical, Procedural, and Process Models (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Physical, Procedural, and Process Models (svg_diagram)</text>
<text x="130" y="60" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#7e22ce">Process Model</text>
<text x="430" y="60" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d4ed8">Procedural Control Model</text>
<text x="730" y="60" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#15803d">Physical Model</text>
<rect x="30" y="80" width="200" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="130" y="110" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Process</text>
<rect x="30" y="160" width="200" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="130" y="190" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Process Stage</text>
<rect x="30" y="240" width="200" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="130" y="270" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Process Operation</text>
<rect x="30" y="320" width="200" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="130" y="350" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Process Action</text>
<rect x="330" y="80" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="430" y="110" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Procedure</text>
<rect x="330" y="160" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="430" y="190" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Unit Procedure</text>
<rect x="330" y="240" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="430" y="270" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Operation</text>
<rect x="330" y="320" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="430" y="350" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Phase</text>
<rect x="630" y="80" width="200" height="50" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="730" y="110" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Process Cell</text>
<rect x="630" y="160" width="200" height="50" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="730" y="190" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Unit</text>
<rect x="630" y="240" width="200" height="50" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="730" y="270" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Equipment Module</text>
<rect x="630" y="320" width="200" height="50" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="730" y="350" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Control Module</text>
<line x1="130" y1="130" x2="130" y2="160" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="130" y1="210" x2="130" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="130" y1="290" x2="130" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="430" y1="130" x2="430" y2="160" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="430" y1="210" x2="430" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="430" y1="290" x2="430" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="730" y1="130" x2="730" y2="160" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="730" y1="210" x2="730" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="730" y1="290" x2="730" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr2)" />
<line x1="230" y1="105" x2="330" y2="105" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="230" y1="185" x2="330" y2="185" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="230" y1="265" x2="330" y2="265" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="230" y1="345" x2="330" y2="345" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="530" y1="105" x2="630" y2="105" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="530" y1="185" x2="630" y2="185" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="530" y1="265" x2="630" y2="265" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<line x1="530" y1="345" x2="630" y2="345" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr2)" />
<text x="280" y="400" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">mapped to (what)</text>
<text x="580" y="400" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">executed on (where)</text>
<text x="430" y="435" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Horizontal arrows show typical alignment. Real systems may map levels differently.</text>
</svg>

The horizontal alignment is a teaching aid. For example, an operation may run on a unit or on an equipment module, and a phase may reside at either level. Treat the alignment as a guide, not as a strict one-to-one rule.

### Physical Model

The Physical Model is a hierarchy of equipment and its logical grouping. The upper levels (enterprise, site, area) are organizational. Batch control focuses on the levels from process cell downward.

```mermaid
flowchart TD
    A[Enterprise] --> B[Site]
    B --> C[Area]
    C --> D[Process Cell]
    D --> E[Unit]
    E --> F[Equipment Module]
    F --> G[Control Module]
```

#### Level Definitions

| Level | Definition | Example |
| --- | --- | --- |
| Enterprise | Organization responsible for manufacturing, engineering, and distribution of products | The company |
| Site | Physical, geographical, or logical grouping determined by the enterprise | A plant location |
| Area | Grouping within a site, determined by physical, geographical, or logical considerations | Building or production area |
| Process Cell | Logical grouping of equipment needed to produce one or more batches; it defines the equipment that can be involved in a batch | Blending and filling line |
| Unit | Collection of equipment modules and control modules where one or more major processing activities occur; it executes one batch at a time and is generally centered on a vessel or major equipment item | Reactor R101 |
| Equipment Module | Functional group of control modules that carries out a finite number of minor processing activities | Weigh and dose group, transfer line, CIP supply |
| Control Module | Lowest level of basic control, a collection of sensors, actuators, and associated processing that acts as a single entity | On/off valve, pump, PID loop, temperature transmitter |

#### Boundaries and Rules

- A **unit** processes one batch at a time. This property makes the unit the natural resource for allocation and scheduling.
- A unit is usually not subdivided by process activity. Dividing a vessel into several units because it does different things at different times is a common modeling error.
- An **equipment module** can be **exclusive-use** (belongs to one unit) or **shared-use** (serves several units, such as a common transfer header, vacuum system, or CIP skid). Shared-use modules need allocation and arbitration.
- A **control module** exposes a simple interface (command, feedback, mode, fault) and holds interlocks and device diagnostics. It contains no recipe knowledge.
- Equipment modules and control modules may be nested in some designs, for example a control module containing other control modules (a valve plus its position switches, or a loop plus its transmitter and valve). The standard permits this kind of grouping.

#### Equipment Classes

An **equipment class** groups units (or modules) that share the same capabilities, such as "Jacketed Reactor with Load Cell". Recipes refer to a class rather than to a specific unit, so any available unit of the class can run the batch. This is the basis for flexible allocation.

| Binding Style | Recipe Refers To | Result |
| --- | --- | --- |
| Fixed | A specific unit (R101) | Simple, no flexibility |
| Class-based | An equipment class (Reactor) | Any matching unit may be used |

#### Equipment Entity Content

Each equipment entity (unit, equipment module, control module) contains **equipment control** made of three kinds of control:

| Kind | Function | Examples |
| --- | --- | --- |
| Basic Control | Establishes and maintains a specific state of the equipment and responds to commands | PID loops, interlocks, device monitoring, exception handling |
| Procedural Control | Directs the equipment to carry out a process-oriented task or sequence | Equipment phases, equipment operations |
| Coordination Control | Directs, initiates, or modifies other control activities, including allocation and arbitration | Unit supervision, resource arbitration, mode propagation |

#### Example: Reactor Physical Model

| Level | Item |
| --- | --- |
| Process Cell | Detergent Production Cell |
| Unit | R101 (Reactor) |
| Equipment Module | R101_EM_Water (water dose), R101_EM_Heat (jacket heating), R101_EM_Agit (agitation) |
| Control Module | XV101 (water valve), FT101 (flow transmitter), TT101 (temperature), TIC101 (temperature loop), M101 (agitator drive) |

```mermaid
flowchart TD
    PC[Process Cell: Detergent Production] --> U1[Unit: R101 Reactor]
    PC --> U2[Unit: B201 Blender]
    U1 --> EM1[EM: Water Dose]
    U1 --> EM2[EM: Jacket Heating]
    U1 --> EM3[EM: Agitation]
    EM1 --> CM1[CM: XV101 Valve]
    EM1 --> CM2[CM: FT101 Flow Transmitter]
    EM2 --> CM3[CM: TIC101 Temp Loop]
    EM2 --> CM4[CM: XV102 Steam Valve]
    EM3 --> CM5[CM: M101 Agitator]
```

### Process Model

The Process Model describes the **material and energy transformations** of the product independently of the equipment that will perform them. It supports communication between process development and manufacturing.

#### Level Definitions

| Level | Definition | Example |
| --- | --- | --- |
| Process | Sequence of chemical, physical, or biological activities for the conversion, transport, or storage of material or energy | Manufacture of liquid detergent base |
| Process Stage | Part of a process that usually operates independently of other stages and results in a planned sequence of chemical or physical changes in the material being processed | Reaction stage, blending stage, filling stage |
| Process Operation | Major processing activity that usually results in a chemical or physical change in the material being processed | Charge, heat, react, cool, discharge |
| Process Action | Minor processing activity that is combined with other process actions to make up a process operation | Add water, start agitation, heat to 60 °C |

#### Characteristics

- The Process Model is **equipment-independent**. "Heat to 60 °C" states a transformation, not a heat exchanger.
- It is the basis of **general recipes** and **site recipes**, which state process knowledge without binding to specific equipment.
- Process stages usually map to unit procedures or groups of them, process operations map to operations, and process actions map to phases (or to parts of phases). The mapping is a design decision, and one process action may become one phase or several.

#### Example: Process Model for Detergent Base

| Process Level | Content |
| --- | --- |
| Process | Make liquid detergent base |
| Process Stage 1 | Reaction |
| Process Operations (Stage 1) | Charge raw materials; heat and react; cool |
| Process Actions (Charge) | Add water; add surfactant; add additive |
| Process Actions (Heat and react) | Heat to 60 °C; agitate and hold for 30 min |
| Process Stage 2 | Finishing |
| Process Operations (Stage 2) | Add fragrance; adjust pH; discharge |

```mermaid
flowchart TD
    P[Process: Make Detergent Base] --> S1[Stage: Reaction]
    P --> S2[Stage: Finishing]
    S1 --> O1[Operation: Charge]
    S1 --> O2[Operation: Heat and React]
    S1 --> O3[Operation: Cool]
    O1 --> A1[Action: Add Water]
    O1 --> A2[Action: Add Surfactant]
    O2 --> A3[Action: Heat to 60 C]
    O2 --> A4[Action: Agitate and Hold 30 min]
    S2 --> O4[Operation: Add Fragrance]
    S2 --> O5[Operation: Discharge]
```

### Procedural Control Model

The Procedural Control Model describes how procedural elements are organized to carry out process-oriented tasks. It is a hierarchy of procedures, and the **same hierarchy** applies to both recipe procedures and equipment procedural control (equipment phases and operations).

#### Level Definitions

| Level | Scope | Executes On | Example |
| --- | --- | --- | --- |
| Procedure | Strategy for carrying out a batch in a process cell | Process cell | Make Detergent Base |
| Unit Procedure | Strategy for carrying out a contiguous process within a single unit; an ordered set of operations | Unit | Reaction in R101 |
| Operation | Independent processing activity, an ordered set of phases, that accomplishes a major processing task | Unit (or equipment module) | Charge, Heat and React, Discharge |
| Phase | Smallest element of procedural control that accomplishes a process-oriented task | Unit or equipment module | Add Material, Heat to Setpoint, Agitate and Hold |

```mermaid
flowchart TD
    PR[Procedure: Make Base] --> UP1[Unit Procedure: React in R101]
    PR --> UP2[Unit Procedure: Finish in B201]
    UP1 --> OP1[Operation: Charge]
    UP1 --> OP2[Operation: Heat and React]
    UP2 --> OP3[Operation: Blend]
    UP2 --> OP4[Operation: Discharge]
    OP1 --> PH1[Phase: Add Material Water]
    OP1 --> PH2[Phase: Add Material Surfactant]
    OP2 --> PH3[Phase: Heat to Setpoint]
    OP2 --> PH4[Phase: Agitate and Hold]
```

#### Recipe Procedure versus Equipment Procedural Control

| Aspect | Recipe Procedure | Equipment Procedural Control |
| --- | --- | --- |
| Lives in | The recipe (master or control recipe) | The equipment (PLC, DCS, or controller) |
| Knows about | Product: materials, quantities, parameters, order of steps | Equipment: how to dose, heat, agitate, and transfer safely |
| Changes when | The product or formula changes | The equipment or its capabilities change |
| Link | A recipe phase refers to an equipment phase by identifier, passing parameters and receiving reports | The equipment phase executes and reports back |

#### Phase Characteristics

- A phase is **parameterized** by the recipe (target mass, setpoint, duration) and returns **report values** (actual mass, actual time, peak temperature).
- A phase follows a **standard state model** (Idle, Running, Complete, Held, Aborted, and related transitional states) and responds to commands such as Start, Hold, Restart, Stop, Abort, and Reset.
- A phase knows how to hold, restart, stop, and abort safely, but it **does not know which product** is being made.
- Phases are sized to be meaningful. "Add Material" is a suitable phase. "Open Valve XV101" is a control module action and not a phase.
- Phases do not normally invoke one another. Sequencing belongs to the operation or unit procedure above them.
- Where several phases run in parallel (for example agitate while heating), the parent operation or unit procedure coordinates them, and the design must define the interaction of their hold and abort behavior.

#### Phase State Model

The state set below is the commonly used ISA-88-style model. Exact states and transitions vary by implementation and by the applicable standard or technical report, so confirm against the batch software and project specification.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Run logic done
    Running --> Holding: Hold or failure
    Holding --> Held: Hold done
    Held --> Restarting: Restart
    Restarting --> Running: Restart done
    Running --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Stop done
    Running --> Aborting: Abort
    Held --> Aborting: Abort
    Stopping --> Aborting: Abort
    Aborting --> Aborted: Abort done
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

| State | Type | Meaning |
| --- | --- | --- |
| Idle | Wait | Ready, not executing |
| Running | Active | Performing its task |
| Complete | Wait | Finished normally, waiting for reset |
| Holding / Held | Active / Wait | Orderly suspension on command or detected failure; can resume |
| Restarting | Active | Returning from Held to Running |
| Stopping / Stopped | Active / Wait | Orderly termination, normally without resuming |
| Aborting / Aborted | Active / Wait | Fast shutdown to a safe state |

### Mapping the Three Models

The models are connected by mapping decisions made during design.

| Process Model | Procedural Control Model | Physical Model |
| --- | --- | --- |
| Process | Procedure | Process cell |
| Process stage | Unit procedure | Unit |
| Process operation | Operation | Unit or equipment module |
| Process action | Phase | Unit or equipment module |
| (none) | (none) | Control module (reached through phases and equipment control) |

**Mapping notes**

- This table is a typical starting point. A single process stage may require several unit procedures (for example two vessels in sequence), and a single process action may require more than one phase.
- A **recipe** is where the models meet. Its procedure uses the procedural hierarchy, its process content comes from the process model, and its equipment requirements refer to the physical model (units and equipment classes).
- **Master recipes** are tied to a process cell and its equipment classes. **General** and **site recipes** are written in process terms only.

#### Recipe Types and Their Model Basis

| Recipe Type | Scope | Described In Terms Of |
| --- | --- | --- |
| General recipe | Enterprise | Process model, no equipment or site specifics |
| Site recipe | Site | Process model adapted to local conditions and materials |
| Master recipe | Process cell | Procedural model, equipment classes or units |
| Control recipe | Single batch | A copy of the master recipe, scaled and bound to actual equipment |

### Worked Example: Tracing One Product Through the Models

**Product:** liquid detergent base, nominal batch size 1000 kg.

| Step | Process Model (what) | Procedural Control (how) | Physical Model (where) |
| --- | --- | --- | --- |
| 1 | Process action: add water, 650 kg | Phase `Add Material`, parameters: material = Water, target = 650 | Unit R101, EM Water Dose, CM valve XV101 and flow meter FT101 |
| 2 | Process action: add surfactant, 250 kg | Phase `Add Material`, target = 250 | Unit R101, EM Surfactant Dose |
| 3 | Process action: heat to 60 °C | Phase `Heat to Setpoint`, setpoint = 60 | Unit R101, EM Jacket Heating, CM loop TIC101 and valve XV102 |
| 4 | Process action: agitate and hold 30 min | Phase `Agitate and Hold`, speed = 120 rpm, time = 30 min | Unit R101, EM Agitation, CM drive M101 |
| 5 | Process operation: discharge to blender | Operation `Discharge`, phase `Transfer Out`, destination = B201 | R101 (source), B201 (destination), shared transfer line EM |

Notice that the recipe refers to `Add Material` several times with different parameters, while the equipment implements `Add Material` once. This reuse is the practical benefit of the model.

### Implementation Patterns in a PLC

#### Mapping the Hierarchy to Code Structure

| Model Element | Typical PLC Implementation |
| --- | --- |
| Process cell | Project or controller scope, plus a set of unit instances |
| Unit | A unit program or UDT instance with its state, mode, ownership, and phase array |
| Equipment module | A function block with its own interlocks and commands to control modules |
| Control module | A reusable function block per device type (valve, motor, PID loop, analog input) |
| Equipment phase | A function block wrapping a standard phase state engine plus phase-specific logic |
| Recipe (master) | A data table or database record (parameters, step list), not hard-coded logic |
| Unit procedure or operation | A table-driven executor that steps through recipe rows |

#### Types for a Table-Driven Design

```iecst
TYPE E_PhaseState :
(
    PS_IDLE       := 0,
    PS_RUNNING    := 1,
    PS_COMPLETE   := 2,
    PS_HOLDING    := 3,
    PS_HELD       := 4,
    PS_RESTARTING := 5,
    PS_STOPPING   := 6,
    PS_STOPPED    := 7,
    PS_ABORTING   := 8,
    PS_ABORTED    := 9
);
END_TYPE

TYPE E_PhaseCmd :
(
    PC_NONE    := 0,
    PC_START   := 1,
    PC_HOLD    := 2,
    PC_RESTART := 3,
    PC_STOP    := 4,
    PC_ABORT   := 5,
    PC_RESET   := 6
);
END_TYPE

TYPE ST_PhaseIF :
STRUCT
    eCmd    : E_PhaseCmd;               // written by the executor
    eState  : E_PhaseState;             // written by the phase block
    rParam  : ARRAY[1..4] OF REAL;      // recipe parameters
    rReport : ARRAY[1..2] OF REAL;      // report parameters
    iFault  : INT;                      // failure code for Hold or Abort
END_STRUCT
END_TYPE

TYPE ST_RecipeStep :
STRUCT
    iPhaseId : INT;                     // which equipment phase to call
    rParam   : ARRAY[1..4] OF REAL;     // parameters for that call
END_STRUCT
END_TYPE

TYPE ST_UnitIF :
STRUCT
    iOwnerBatch : DINT;                 // 0 = not allocated
    iMode       : INT;                  // 1 = Auto, 2 = Semi-auto, 3 = Manual
    aPhase      : ARRAY[1..10] OF ST_PhaseIF;
END_STRUCT
END_TYPE
```

#### Control Module: Reusable Valve Block

The control module implements device behavior, interlocks, and fault detection, independently of any recipe.

```iecst
FUNCTION_BLOCK FB_CM_OnOffValve
VAR_INPUT
    xCmdOpen    : BOOL;     // request from an equipment module or phase
    xFbOpen     : BOOL;     // open limit switch
    xFbClosed   : BOOL;     // closed limit switch
    xInterlock  : BOOL;     // TRUE = permitted to open
    xResetFault : BOOL;
    tTravel     : TIME := T#5S;
END_VAR

VAR_OUTPUT
    xOutOpen    : BOOL;
    xFault      : BOOL;
END_VAR

VAR
    tonOpen     : TON;
    tonClose    : TON;
END_VAR

tonOpen(IN  := xOutOpen AND NOT xFbOpen,       PT := tTravel);
tonClose(IN := NOT xOutOpen AND NOT xFbClosed, PT := tTravel);

IF xResetFault THEN
    xFault := FALSE;
END_IF
IF tonOpen.Q OR tonClose.Q THEN
    xFault := TRUE;
END_IF

xOutOpen := xCmdOpen AND xInterlock AND NOT xFault;
```

#### Equipment Module: Water Dose

The equipment module groups control modules and coordinates them for one minor processing activity. It exposes a small command interface to the phase.

```iecst
FUNCTION_BLOCK FB_EM_Dose
VAR_INPUT
    xEnable   : BOOL;       // request from the phase: dose now
    rMass     : REAL;       // scale reading, kg
    xSupplyOk : BOOL;       // supply available
END_VAR

VAR_OUTPUT
    xValveCmd : BOOL;       // to the control module
    xReady    : BOOL;
    xFailure  : BOOL;
END_VAR

VAR
    rLast     : REAL;
    tonNoFlow : TON;
    xProgress : BOOL;
END_VAR

xReady := xSupplyOk;
xValveCmd := xEnable AND xSupplyOk;

xProgress := rMass >= (rLast + 0.05);
IF xProgress OR NOT xEnable THEN
    rLast := rMass;
END_IF
tonNoFlow(IN := xEnable AND NOT xProgress, PT := T#30S);
xFailure := tonNoFlow.Q;
```

The no-flow supervision is placed at the equipment module level because it concerns the equipment's ability to deliver material. The phase decides what to do about the failure (request a Hold).

#### Phase and Executor

A full phase state engine and table-driven unit procedure executor appear in the ISA-88 batch control references and the vendor manuals. A compact version of the key idea follows. The executor reads a row, writes the parameters, issues Start, waits for Complete, resets the phase, and advances.

```iecst
FUNCTION_BLOCK FB_UnitProcedure
VAR_INPUT
    xStart     : BOOL;      // pulse
    xAbort     : BOOL;      // pulse
    xReset     : BOOL;      // pulse
    iStepCount : INT;
END_VAR

VAR_IN_OUT
    aSteps     : ARRAY[1..20] OF ST_RecipeStep;
    aPhase     : ARRAY[1..10] OF ST_PhaseIF;
END_VAR

VAR_OUTPUT
    iStepIdx   : INT;
    xRunning   : BOOL;
    xComplete  : BOOL;
    xAborted   : BOOL;
END_VAR

VAR
    iExec      : INT := 0;
    iPh        : INT;
END_VAR

CASE iExec OF

    0: // IDLE
        xComplete := FALSE;
        xAborted  := FALSE;
        IF xStart AND (iStepCount > 0) THEN
            iStepIdx := 1;
            xRunning := TRUE;
            iExec    := 10;
        END_IF

    10: // write parameters before Start
        iPh := aSteps[iStepIdx].iPhaseId;
        aPhase[iPh].rParam := aSteps[iStepIdx].rParam;
        aPhase[iPh].eCmd   := PC_START;
        iExec := 20;

    20: // wait for the phase to accept the Start
        IF aPhase[iPh].eState <> PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 30;
        END_IF

    30: // supervise
        IF xAbort THEN
            aPhase[iPh].eCmd := PC_ABORT;
            iExec := 80;
        ELSIF aPhase[iPh].eState = PS_COMPLETE THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 40;
        END_IF

    40: // wait for Idle, then advance
        IF aPhase[iPh].eState = PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            IF iStepIdx >= iStepCount THEN
                xRunning  := FALSE;
                xComplete := TRUE;
                iExec     := 50;
            ELSE
                iStepIdx := iStepIdx + 1;
                iExec    := 10;
            END_IF
        END_IF

    50: // wait for acknowledgment
        IF xReset THEN
            iExec := 0;
        END_IF

    80: // aborting
        IF aPhase[iPh].eState = PS_ABORTED THEN
            xRunning := FALSE;
            xAborted := TRUE;
            iExec    := 90;
        END_IF

    90: // wait for reset
        IF xReset THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 0;
        END_IF

END_CASE
```

**Key Points**

- The executor holds no product knowledge. Changing a product means changing the `aSteps` table.
- Parameters are written **before** the Start command, and the phase latches them when it leaves Idle.
- The command is acknowledged by a state change, and the executor then clears the command to avoid stale commands.
- Production code needs more: parallel phases, step transitions with conditions, Hold and Restart handling, persistent step tracking, and failure-driven recovery.

#### Example Recipe Table

| Step | iPhaseId | Meaning | Param 1 | Param 2 | Param 3 |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | Add Material (Water) | 650.0 kg | 2.0 kg pre-act | 0 |
| 2 | 1 | Add Material (Surfactant) | 250.0 kg | 1.0 kg pre-act | 0 |
| 3 | 2 | Heat to Setpoint | 60.0 °C | 0 | 0 |
| 4 | 3 | Agitate and Hold | 120 rpm | 1800 s | 0 |
| 5 | 4 | Transfer Out | 0 (destination code) | 0 | 0 |

### Design Guidance for Defining the Models

#### Physical Model Design

1. List the vessels and major equipment items, and define each as a **unit** when it can process one batch independently.
2. Group associated devices into **equipment modules** by function (dose, heat, agitate, transfer).
3. Identify **shared** equipment modules and define how ownership is allocated.
4. Define **control modules** for each device type, with a standard interface and diagnostics.
5. Group similar units into **equipment classes**.

#### Process Model Design

1. Describe the process in material and energy terms, with no equipment names.
2. Divide it into **stages** that can be operated independently.
3. Define **operations** (major changes) and **actions** (minor activities).
4. Record quantities, setpoints, and tolerances as process parameters.

#### Procedural Model Design

1. Map process stages to unit procedures, operations to operations, and actions to phases.
2. Define the **phase library**: each phase's parameters, reports, failure modes, and hold, restart, stop, and abort behavior.
3. Check that each phase is generic, reusable, and recipe-independent.
4. Confirm that the sequence logic lives in the operation or unit procedure and not inside phases.

#### Consistency Checks

| Check | Question |
| --- | --- |
| Unit definition | Does a unit process exactly one batch at a time? |
| Phase granularity | Is each phase a process-oriented task and not a single device action? |
| Recipe independence | Can a new product be created without changing PLC code? |
| Equipment independence | Can the same recipe run on any unit of the equipment class? |
| Traceability | Does every phase report the actual values the batch record needs? |
| Safe states | Is the Hold, Stop, and Abort behavior defined for every phase and every output? |

### Common Modeling Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Treating each device as a unit | Excessive allocation overhead, unclear batch ownership | Define units around vessels or major processing equipment |
| Splitting one vessel into several units by activity | Allocation conflicts, confusing recipes | Keep one unit and model activities as operations or phases |
| Phases that are single device actions | Very long recipes, poor readability | Move device actions into control modules and equipment modules |
| Product-specific logic inside phases | New products require PLC changes | Parameterize phases and keep product knowledge in the recipe |
| Process model written with equipment names | Recipe cannot be reused on other equipment | Describe transformations, then bind to equipment later |
| Missing shared-resource arbitration | Two batches collide on a shared line or skid | Treat shared equipment modules as allocated resources |
| Phases calling phases | Tight coupling, hard to hold or abort | Sequence at operation or unit procedure level |
| Mixing the three models in one diagram | Confusion over what is equipment, process, or sequence | Keep the three hierarchies separate and map them explicitly |

### Verification and Testing

1. Verify the physical model against the P&ID: each unit, equipment module, and control module has a tag.
2. Test each control module with simulated I/O: command, feedback, interlock, and fault.
3. Test each phase alone: Start, Running, Complete, Hold, Restart, Stop, Abort, and Reset, with simulated failures.
4. Test the executor with a short recipe, using water or a surrogate material before real product.
5. Test allocation: attempt to start two batches that need the same unit or shared module.
6. Test recovery: power cycle during a phase, and confirm the defined recovery behavior.
7. Review batch reports: every recipe parameter and report parameter appears with the correct units.

### Best Practices

- Keep the three models conceptually separate, and document the mapping between them.
- Define units around the equipment that holds and processes a batch, and keep unit boundaries stable.
- Keep process descriptions free of equipment names until binding.
- Keep phases generic, parameterized, and recipe-independent.
- Let control modules enforce interlocks and device diagnostics regardless of what the phase requests.
- Store recipes as data, and version and approve them under change control.
- Design hold, restart, stop, and abort behavior for each phase during design, not at commissioning.
- Use consistent naming, for example `R101`, `R101_EM_Dose`, `R101_XV101`, `R101_PH_ADD`.
- Keep safety functions in a separate, risk-assessed safety system (for example following IEC 61511 in process industries). The batch state model complements these functions and does not replace them.

**Conclusion**

The Physical, Procedural, and Process Models give batch automation a clear division of responsibility. The Physical Model organizes equipment from process cell down to control module and defines the unit as the allocation target. The Process Model describes the transformation of material in equipment-independent terms. The Procedural Control Model organizes sequences from procedure down to phase, and applies equally to recipes and to equipment control. Mapping process actions to phases, and phases to units and equipment modules, lets recipes remain product-specific data while equipment remains reusable, safe, and independent of any one product. A PLC implementation that follows these boundaries produces flexible, maintainable, and traceable batch control.

**Related Topics**

- ISA-88 Batch Control Model overview and standard family
- Recipe types and recipe content (header, formula, equipment requirements, procedure)
- Equipment phases and the phase state model
- Equipment classes, allocation, and arbitration of shared resources
- Control module design patterns and device libraries
- Table-driven recipe executors and batch server architectures
- Recipe scaling, parameter categories, and report parameters
- Batch records, traceability, and electronic signatures
- ISA-95 and ISA-88 integration (MES, scheduling, B2MML, BatchML)
- Process safety integration with batch control (IEC 61511)