## The ISA-88 Batch Control Standard


### Overview

ISA-88 (formally ANSI/ISA-88, published internationally as IEC 61512) is a family of standards for designing, specifying, and operating batch manufacturing control systems. It is widely used in pharmaceuticals, food and beverage, specialty chemicals, and other industries where products are made in discrete quantities called batches. It gives engineers, operators, and software vendors a shared vocabulary and a set of models.

**Core idea:** separate *what is made* (the recipe) from *what makes it* (the equipment). When product knowledge lives in recipes and equipment capability lives in reusable equipment control code, the same equipment can make many products, and a new product usually needs a new recipe rather than new PLC code.

**Why it matters for PLC engineers:** the standard's lower levels (equipment modules, control modules, and equipment phases) are normally implemented in PLC or DCS controllers. The higher levels (recipe management, scheduling, batch execution, and records) usually run on a batch server or MES. Understanding the boundary is central to designing modular, reusable, testable PLC code.

**Parts of the standard** (editions and numbering vary, so verify the current edition with ISA or IEC):

| Part | Title (short) | Content |
| --- | --- | --- |
| ISA-88.00.01 (IEC 61512-1) | Models and terminology | Physical, procedural, process, and recipe models; control activities; terminology |
| ISA-88.00.02 (IEC 61512-2) | Data structures and guidelines for languages | Data models for recipes, equipment requirements, and procedural elements |
| ISA-88.00.03 (IEC 61512-3) | General and site recipe models | Recipe representation, including general and site recipes |
| ISA-88.00.04 | Batch production records | Data model for batch history and records |
| ISA-88.00.05 | Modular equipment control implementation | Implementation models and terminology for equipment control [Unverified: publication year and current edition] |
| ISA-TR88.00.02 | Machine and unit states | Informative state-model implementation example, related to the PackML state model |

**Safety and regulatory note:** ISA-88 defines control structure, not safety. Safety functions belong in safety instrumented systems designed under IEC 61511 or IEC 61508 and are kept separate from batch sequencing. Regulated industries typically add validation and electronic-record requirements (for example FDA 21 CFR Part 11, EU GMP Annex 11, and GAMP 5 practices), which vary by jurisdiction.

### Key Terminology

| Term | Meaning |
| --- | --- |
| **Batch** | Material produced by one execution of a batch process, or the entity that represents its production |
| **Batch process** | A process that produces finite quantities of material by subjecting input quantities to an ordered set of processing activities in one or more pieces of equipment |
| **Recipe** | The minimum set of information that uniquely defines the production requirements for a specific product |
| **Formula** | The part of a recipe containing process inputs, process parameters, and process outputs |
| **Procedure** | The strategy for carrying out a process (the top of the procedural control model) |
| **Phase** | The lowest level of procedural element, accomplishing a minimal process-oriented task |
| **Equipment phase** | Procedural control logic in the equipment that performs a phase |
| **Unit** | A collection of equipment and control modules that can perform one or more major processing activities, and processes one batch at a time |
| **Equipment module** | A functional group of equipment that carries out a finite minor processing activity, such as dosing or agitating |
| **Control module** | The lowest level grouping of equipment that acts as a single entity, such as a valve, pump, or motor with its interlocks |
| **Process cell** | A logical grouping of units and associated equipment used to make one or more batches |
| **Allocation and arbitration** | Assigning equipment to a batch and resolving competing requests for shared resources |

### The Three Core Models

ISA-88 describes a batch plant using three related, independent models.

1. **Process model:** the product-oriented, equipment-independent description of the chemistry or process.
2. **Physical model:** the hierarchy of equipment that exists in the plant.
3. **Procedural control model:** the hierarchy of control elements that execute the process on the equipment.

A *recipe procedure* links the process model to the physical model, and the *equipment* implements it.

```mermaid
flowchart TB
    subgraph PHY["Physical model"]
        direction TB
        E1["Enterprise"] --> S1["Site"]
        S1 --> A1["Area"]
        A1 --> PC1["Process cell"]
        PC1 --> U1["Unit"]
        U1 --> EM1["Equipment module"]
        EM1 --> CM1["Control module"]
    end
    subgraph PRC["Procedural control model"]
        direction TB
        P1["Procedure"] --> UP1["Unit procedure"]
        UP1 --> OP1["Operation"]
        OP1 --> PH1["Phase"]
    end
    U1 -.->|"hosts execution of"| UP1
    U1 -.->|"hosts execution of"| OP1
    EM1 -.->|"may execute"| PH1
```

#### Process Model

The process model has four levels. It describes the transformation of materials without reference to specific equipment.

| Process model level | Typical example |
| --- | --- |
| **Process** | Manufacture of a coating resin |
| **Process stage** | Reaction stage, then blending stage |
| **Process operation** | Charge, heat, react, cool |
| **Process action** | Add a raw material, hold a temperature |

#### Physical Model

The physical model has seven levels. The top three (enterprise, site, area) are business and geographic groupings, and the lower four (process cell, unit, equipment module, control module) are where batch control acts.

| Level | Description | Example |
| --- | --- | --- |
| **Enterprise** | Organization responsible for manufacturing | Company |
| **Site** | Physical, geographic, or logical grouping | A production facility |
| **Area** | Grouping within a site | Building or production area |
| **Process cell** | Equipment needed to make one or more batches | A reactor train |
| **Unit** | Major processing equipment operating on one batch at a time | Reactor R-101 |
| **Equipment module** | Functional group performing a finite task | Reactor jacket heating/cooling, dosing skid |
| **Control module** | Lowest-level equipment entity | On/off valve, pump, PID loop, agitator drive |

Levels may be omitted or combined in an implementation if the concept does not apply, and the standard is a reference model, not a mandate for a specific number of layers. Equipment modules can also exist inside a unit or at process cell level, and control modules may themselves contain other control modules.

#### Procedural Control Model

The procedural model has four levels. Each maps to the process model and to the physical model.

| Procedural level | Executes on | Corresponds to (process model) |
| --- | --- | --- |
| **Procedure** | Process cell | Process |
| **Unit procedure** | A unit | Process stage |
| **Operation** | A unit | Process operation |
| **Phase** | Unit or equipment module | Process action |

The mapping is typical rather than rigid, and a given implementation may map differently.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, sans-serif" font-size="12">
<title>Recipe Types and Their Relationships (svg_diagram)</title>
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Recipe Types and Their Relationships (svg_diagram)</text>
<rect x="20" y="50" width="150" height="120" fill="#eef2ff" stroke="#333333" />
<text x="95" y="72" text-anchor="middle" font-weight="bold" fill="#111111">General recipe</text>
<text x="95" y="94" text-anchor="middle" fill="#333333">Enterprise level</text>
<text x="95" y="112" text-anchor="middle" fill="#333333">Independent of</text>
<text x="95" y="128" text-anchor="middle" fill="#333333">site and equipment</text>
<text x="95" y="150" text-anchor="middle" fill="#333333">Raw materials, process</text>
<rect x="210" y="50" width="150" height="120" fill="#eef2ff" stroke="#333333" />
<text x="285" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Site recipe</text>
<text x="285" y="94" text-anchor="middle" fill="#333333">Site specific</text>
<text x="285" y="112" text-anchor="middle" fill="#333333">Local language,</text>
<text x="285" y="128" text-anchor="middle" fill="#333333">materials, constraints</text>
<text x="285" y="150" text-anchor="middle" fill="#333333">Not equipment specific</text>
<rect x="400" y="50" width="150" height="120" fill="#e8f5e9" stroke="#333333" />
<text x="475" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Master recipe</text>
<text x="475" y="94" text-anchor="middle" fill="#333333">Process cell level</text>
<text x="475" y="112" text-anchor="middle" fill="#333333">Equipment class</text>
<text x="475" y="128" text-anchor="middle" fill="#333333">requirements</text>
<text x="475" y="150" text-anchor="middle" fill="#333333">Needed to make a batch</text>
<rect x="590" y="50" width="150" height="120" fill="#fff3e0" stroke="#333333" />
<text x="665" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Control recipe</text>
<text x="665" y="94" text-anchor="middle" fill="#333333">One specific batch</text>
<text x="665" y="112" text-anchor="middle" fill="#333333">Copy of master,</text>
<text x="665" y="128" text-anchor="middle" fill="#333333">scaled and bound</text>
<text x="665" y="150" text-anchor="middle" fill="#333333">Executed and recorded</text>
<line x1="170" y1="110" x2="208" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="110" x2="398" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="550" y1="110" x2="588" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="190" y="200" text-anchor="middle" fill="#333333">Adds site detail</text>
<text x="380" y="200" text-anchor="middle" fill="#333333">Adds equipment-class detail</text>
<text x="570" y="200" text-anchor="middle" fill="#333333">Adds batch ID, size, equipment</text>
<text x="380" y="240" text-anchor="middle" fill="#111111">Information becomes more specific left to right, and only the control recipe runs on equipment.</text>
</svg>

### Recipes

#### Recipe Types

| Recipe type | Scope | Key characteristics |
| --- | --- | --- |
| **General recipe** | Enterprise | Defines raw materials, relative quantities, and processing objectives independent of any site or equipment. It is the basis for local recipes |
| **Site recipe** | Site | Adapts the general recipe to a site's local conditions, such as available materials and site constraints. It does not reference specific equipment |
| **Master recipe** | Process cell | Written in terms of equipment classes and process cell capability. It is the lowest level that can be used to create a control recipe |
| **Control recipe** | Single batch | Created from a master recipe when a batch is started, and carries batch-specific data such as batch ID, size, and allocated equipment. It is executed and produces the batch record |

Only the master recipe and control recipe are required for a batch to run, and the general and site recipes are optional enterprise-level constructs.

#### Recipe Content

The standard groups recipe information into five categories.

| Category | Content |
| --- | --- |
| **Header** | Recipe ID, version, product ID, author, approval, dates, batch size limits |
| **Formula** | Process inputs (materials and quantities), process parameters (setpoints, times, temperatures), and process outputs (expected products and yields) |
| **Equipment requirements** | Constraints on the equipment, expressed by class, capability, or specific requirements |
| **Recipe procedure** | The procedural elements (unit procedures, operations, phases) in order, with the logic linking them |
| **Other information** | Regulatory, safety, or handling instructions |

Process parameters are formula values that define how the process runs, such as temperature, pressure, or time. They are not material inputs or outputs.

#### Example: Master Recipe Structure

A simplified resin recipe is organized as follows.

```plaintext
Procedure: MAKE_RESIN
├── Unit Procedure: PREPARE (unit class: Mixer)
│   ├── Operation: CHARGE_SOLVENT
│   │   └── Phase: ADD_MATERIAL (material = SOLVENT, target = 350 kg)
│   └── Operation: DISSOLVE
│       ├── Phase: AGITATE (speed = 60 %)
│       └── Phase: HOLD_TIME (time = 30 min)
├── Unit Procedure: REACT (unit class: Reactor)
│   ├── Operation: CHARGE
│   │   ├── Phase: ADD_MATERIAL (material = MONOMER_A, target = 400 kg)
│   │   └── Phase: ADD_MATERIAL (material = MONOMER_B, target = 250 kg)
│   ├── Operation: HEAT_AND_REACT
│   │   ├── Phase: HEAT (setpoint = 85 °C, ramp = 1.5 °C/min)
│   │   └── Phase: HOLD_TEMP (setpoint = 85 °C, time = 120 min)
│   └── Operation: COOL
│       └── Phase: COOL (setpoint = 40 °C)
└── Unit Procedure: DISCHARGE (unit class: Reactor)
    └── Operation: TRANSFER
        └── Phase: TRANSFER_OUT (destination = STORAGE_TANK)
```

Each phase references an equipment phase in the allocated unit, with formula values passed as phase parameters.

#### Scaling

Batch-size scaling lets one recipe produce different quantities. If a recipe is written for a base batch $B_{base}$ and the actual batch is $B_{actual}$, the scaling factor is:

$$S = \frac{B_{actual}}{B_{base}}$$

Scaled material quantities are $Q_i = S \cdot Q_{i,base}$. Time-based and temperature-based parameters usually do not scale linearly, and the recipe must mark which parameters are scalable.

**Example:** base batch 1000 kg (400 kg monomer A, 250 kg monomer B, 350 kg solvent), actual batch 1500 kg.

$$S = \frac{1500}{1000} = 1.5$$

Scaled charges are 600 kg, 375 kg, and 525 kg.

Equipment constraints must then be checked. If the batch density is $\rho = 1.1\ kg/L$, the volume is:

$$V = \frac{m}{\rho} = \frac{1500}{1.1} \approx 1364\ L$$

For a 2000 L reactor, this is a $68\%$ fill level. If the unit's allowed operating range (for example agitator coverage to a maximum fill, illustrative values 30% to 90%) contains it, the batch is allowed. Otherwise, the control system should reject the batch size or the recipe needs adjusting.

**Output (interpretation):** scaling is a recipe-management function with equipment-capability checks, and the PLC should also enforce limits on phase parameters independently of recipe checks.

### Equipment Control

#### Equipment Entities and Control Types

An equipment entity (a unit, equipment module, or control module) combines three kinds of control:

| Control type | Purpose | Examples |
| --- | --- | --- |
| **Basic control** | Maintains a defined state of the equipment; the foundation | Regulatory control (PID), interlocking, monitoring, exception handling, device sequencing |
| **Procedural control** | Runs equipment phases in a defined order | Equipment phase logic, state-machine handling |
| **Coordination control** | Directs, initiates, or modifies procedural and basic control, and handles allocation | Arbitration of shared equipment, sequencing between modules |

#### Equipment Phases and Their Interface

An *equipment phase* is a PLC (or DCS) routine that carries out a minimal task and exposes a standard interface to the batch engine. A well-designed phase library is the most important reusable asset in an ISA-88 implementation.

| Interface element | Direction | Content |
| --- | --- | --- |
| **Command** | Batch engine to phase | Start, Hold, Restart, Stop, Abort, Reset |
| **Status / state** | Phase to batch engine | Current state (Idle, Running, Held, and so on), mode |
| **Parameters** | Batch engine to phase | Setpoints, target quantities, tolerances, times, material identifiers |
| **Reports** | Phase to batch engine | Actual quantities, final values, measured times, results for the batch record |
| **Failure / hold reason** | Phase to batch engine | Code identifying why a phase failed or held, to drive exception handling |

The batch engine writes parameters and commands and reads status and reports. The phase logic must not depend on recipe content beyond its parameters, which is what keeps it reusable.

#### Phase State Model

A commonly used state model for phases (based on ISA-88, and described further in informative ISA documents and in PackML-style implementations) has the following states:

| State type | States |
| --- | --- |
| **Wait states** | Idle, Complete, Paused, Held, Stopped, Aborted |
| **Acting states** | Running, Pausing, Holding, Restarting, Stopping, Aborting |

Wait states persist until a command or condition moves the phase on. Acting states execute logic and end when that logic finishes.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Logic done
    Complete --> Idle: Reset
    Running --> Holding: Hold
    Holding --> Held: Safe state reached
    Held --> Restarting: Restart
    Restarting --> Running: Resume ready
    Running --> Pausing: Pause condition
    Pausing --> Paused: Safe state reached
    Paused --> Restarting: Condition cleared
    Running --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Stop complete
    Stopped --> Idle: Reset
    Running --> Aborting: Abort
    Held --> Aborting: Abort
    Aborting --> Aborted: Abort complete
    Aborted --> Idle: Reset
```

The diagram shows representative transitions. Stop and Abort are normally accepted from most active and wait states (Abort with the highest priority), and the exact transition set, the meaning of Pausing/Paused, and whether a Restart is automatic vary by implementation and vendor.

**State behavior guidelines:**

- **Holding/Held:** put the equipment in a safe, resumable condition (for example close a dosing valve but keep the agitator running) and remember progress so Restart can continue.
- **Stopping/Stopped:** bring the equipment to an orderly end-state that does not necessarily allow resumption.
- **Aborting/Aborted:** get to a safe state quickly, and accept that the batch step may not be resumable. Abort must always be available.
- **Complete, Stopped, Aborted:** require a Reset before the phase can run again.

#### Modes

Equipment and phases run in one of several control modes.

| Mode | Meaning |
| --- | --- |
| **Automatic** | The batch engine issues commands and parameters |
| **Semi-automatic** | The batch engine and the operator share control (for example the operator confirms steps) |
| **Manual** | The operator controls the equipment directly, and the batch engine does not command it |

Mode changes and manual interventions should be logged, because they affect batch record integrity.

### Example: Phase Implementation in a PLC

The following IEC 61131-3 Structured Text examples are illustrative. Enumerated-type syntax, timers, and data access differ between platforms and vendor batch packages, so adapt them to the target controller. Valve control modules, high-level trips, and other safety interlocks should exist independently of this logic.

**Example: reusable phase state machine**

```iecst
TYPE E_PhaseState :
(
    ST_IDLE := 0, ST_RUNNING := 1, ST_COMPLETE := 2,
    ST_PAUSING := 3, ST_PAUSED := 4,
    ST_HOLDING := 5, ST_HELD := 6, ST_RESTARTING := 7,
    ST_STOPPING := 8, ST_STOPPED := 9,
    ST_ABORTING := 10, ST_ABORTED := 11
);
END_TYPE

FUNCTION_BLOCK FB_PhaseSM
VAR_INPUT
    cmdStart, cmdHold, cmdRestart, cmdStop, cmdAbort, cmdReset : BOOL;
    logicDone       : BOOL;   (* Running logic finished normally *)
    pauseRequest    : BOOL;   (* internal condition requiring a pause *)
    safeStateReached: BOOL;   (* Holding / Pausing actions finished *)
    restartComplete : BOOL;
    stopComplete    : BOOL;
    abortComplete   : BOOL;
END_VAR
VAR_OUTPUT
    state : E_PhaseState := ST_IDLE;
END_VAR
VAR
    rtStart, rtHold, rtRestart, rtStop, rtAbort, rtReset : R_TRIG;
END_VAR

rtStart(CLK := cmdStart);     rtHold(CLK := cmdHold);
rtRestart(CLK := cmdRestart); rtStop(CLK := cmdStop);
rtAbort(CLK := cmdAbort);     rtReset(CLK := cmdReset);

(* Abort has the highest priority, then Stop *)
IF rtAbort.Q AND state <> ST_ABORTING AND state <> ST_ABORTED THEN
    state := ST_ABORTING;
ELSIF rtStop.Q AND (state = ST_RUNNING OR state = ST_HOLDING OR state = ST_HELD
                    OR state = ST_PAUSING OR state = ST_PAUSED
                    OR state = ST_RESTARTING) THEN
    state := ST_STOPPING;
ELSE
    CASE state OF
        ST_IDLE:
            IF rtStart.Q THEN state := ST_RUNNING; END_IF;
        ST_RUNNING:
            IF rtHold.Q THEN
                state := ST_HOLDING;
            ELSIF pauseRequest THEN
                state := ST_PAUSING;
            ELSIF logicDone THEN
                state := ST_COMPLETE;
            END_IF;
        ST_HOLDING:
            IF safeStateReached THEN state := ST_HELD; END_IF;
        ST_HELD:
            IF rtRestart.Q THEN state := ST_RESTARTING; END_IF;
        ST_PAUSING:
            IF safeStateReached THEN state := ST_PAUSED; END_IF;
        ST_PAUSED:
            IF NOT pauseRequest THEN state := ST_RESTARTING; END_IF;
        ST_RESTARTING:
            IF restartComplete THEN state := ST_RUNNING; END_IF;
        ST_STOPPING:
            IF stopComplete THEN state := ST_STOPPED; END_IF;
        ST_ABORTING:
            IF abortComplete THEN state := ST_ABORTED; END_IF;
        ST_COMPLETE, ST_STOPPED, ST_ABORTED:
            IF rtReset.Q THEN state := ST_IDLE; END_IF;
    END_CASE;
END_IF;
END_FUNCTION_BLOCK
```

**Example: a dosing (ADD_MATERIAL) equipment phase**

```iecst
FUNCTION_BLOCK FB_PH_AddMaterial
VAR_INPUT
    cmd_Start, cmd_Hold, cmd_Restart, cmd_Stop, cmd_Abort, cmd_Reset : BOOL;
    p_Target_kg : REAL;      (* parameter: quantity to add *)
    p_PreAct_kg : REAL;      (* parameter: close early by this amount *)
    p_Tol_kg    : REAL;      (* parameter: acceptable deviation *)
    totalizer_kg: REAL;      (* flow meter totalizer *)
END_VAR
VAR_OUTPUT
    valveOpen         : BOOL;   (* command to the valve control module *)
    rep_Delivered_kg  : REAL;   (* report to batch record *)
    rep_InTolerance   : BOOL;
    state             : E_PhaseState;
END_VAR
VAR
    sm        : FB_PhaseSM;
    tonSettle : TON;
    totStart  : REAL;
    delivered : REAL;
    dosed     : BOOL;
END_VAR

delivered := totalizer_kg - totStart;

tonSettle(IN := dosed AND sm.state = ST_RUNNING, PT := T#5S);

sm(cmdStart := cmd_Start, cmdHold := cmd_Hold, cmdRestart := cmd_Restart,
   cmdStop := cmd_Stop, cmdAbort := cmd_Abort, cmdReset := cmd_Reset,
   logicDone := tonSettle.Q, pauseRequest := FALSE,
   safeStateReached := NOT valveOpen, restartComplete := TRUE,
   stopComplete := NOT valveOpen, abortComplete := NOT valveOpen);
state := sm.state;

CASE sm.state OF
    ST_IDLE:
        valveOpen := FALSE;  dosed := FALSE;
        totStart  := totalizer_kg;        (* zero the delivered quantity *)
    ST_RUNNING:
        IF NOT dosed THEN
            valveOpen := TRUE;
            IF delivered >= p_Target_kg - p_PreAct_kg THEN
                valveOpen := FALSE;
                dosed := TRUE;            (* wait for the flow to settle *)
            END_IF;
        END_IF;
    ST_HOLDING, ST_HELD, ST_PAUSING, ST_PAUSED,
    ST_STOPPING, ST_STOPPED, ST_ABORTING, ST_ABORTED:
        valveOpen := FALSE;
    ST_RESTARTING:
        ;                                 (* resume dosing where it left off *)
    ST_COMPLETE:
        valveOpen := FALSE;
        rep_Delivered_kg := delivered;
        rep_InTolerance  := ABS(delivered - p_Target_kg) <= p_Tol_kg;
END_CASE;
END_FUNCTION_BLOCK
```

**Output (expected behavior):** on Start, the valve opens and material is delivered until the target minus the pre-act quantity is reached. The valve then closes, and after a 5-second settle time the phase reports Complete with the delivered mass and an in-tolerance flag. A Hold closes the valve and preserves the totalizer baseline, so Restart continues the same dose. Abort and Stop close the valve. A real implementation would add flow-rate monitoring, timeouts, a two-speed (bulk/trickle) dosing option, material verification, and failure codes. The out-of-tolerance handling (retry, operator prompt, or fail) is defined by the batch engine and recipe, not by the phase.

### Batch Control Activities

The standard's control activity model describes the functions that surround batch execution.

| Activity | Purpose |
| --- | --- |
| **Recipe management** | Create, store, approve, and version recipes |
| **Production planning and scheduling** | Decide what to make, when, in what quantity, and on what equipment |
| **Production information management** | Collect, store, and report production data, including batch records |
| **Process management** | Execute batches: batch management, unit supervision, and process control |

Within process management, *batch management* (the batch engine) manages recipe execution, *unit supervision* coordinates the equipment in a unit (including allocation), and *process control* (basic control) operates the field devices.

**Allocation and arbitration:**

- **Allocation** assigns specific units or shared equipment to a batch. Binding may occur at recipe creation, at scheduling, or at run time. Later binding gives more flexibility, and earlier binding gives more predictable behavior.
- **Arbitration** resolves competing requests when multiple batches want the same shared resource, such as a transfer line, a utility, or a dosing skid. Resources may be exclusive use (one user at a time) or shared use (several users at once).
- An acquisition method must prevent deadlock, for example by acquiring resources in a fixed order or by acquiring all required resources at once.

### Architecture and Division of Responsibility

```mermaid
flowchart LR
    A["ERP / MES: orders and materials"] --> B["Batch management: recipes, scheduling, batch engine"]
    B -->|"Control recipe, parameters, commands"| C["Phase interface: OPC UA or vendor protocol"]
    C --> D["PLC / DCS: unit supervision and equipment phases"]
    D --> E["Equipment modules and control modules"]
    E --> F["Field devices: valves, pumps, agitators, sensors"]
    D -->|"Status, reports, hold reasons"| C
    C -->|"Events and process data"| B
    B --> G["Batch record and historian"]
```

| Layer | Typical platform | Responsibility |
| --- | --- | --- |
| Recipe management, scheduling, batch record | Batch server, MES, database | Recipes, versions, scale-up, batch history, reporting |
| Batch engine | Batch server or a controller-resident sequencer | Executes recipe procedures, issues phase commands and parameters, handles allocation |
| Equipment phases and unit supervision | PLC / DCS | Runs phase state logic, coordination and arbitration between equipment modules |
| Equipment and control modules | PLC / DCS | Interlocks, PID loops, device drivers, alarms |
| Safety | Safety PLC / SIS | Independent protection functions |

Common commercial batch packages that implement the ISA-88 model include Rockwell FactoryTalk Batch, Siemens SIMATIC BATCH, Emerson DeltaV Batch, AVEVA Batch Management, and Honeywell Experion Batch. Feature sets and interfaces differ, so check vendor documentation. Some small systems run the procedural layer entirely in the PLC using sequential function charts (SFC), which is a sequencing language where steps and transitions define an ordered procedure. The ISA-88 models still apply in that case as a design discipline.

### Batch Production Records

ISA-88.00.04 defines a data model for batch records. A complete record allows the batch history to be reconstructed and reviewed.

| Record content | Examples |
| --- | --- |
| **Identification** | Batch ID, product ID, recipe ID and version, batch size |
| **Equipment** | Units and equipment modules used, and their identifiers |
| **Material** | Lots and quantities of raw materials consumed, and products and quantities produced |
| **Parameters and results** | Requested and actual values for formula parameters, phase reports |
| **Events** | Timestamps for phase state changes, operator actions and confirmations, mode changes |
| **Alarms and exceptions** | Alarms, holds, aborts, deviations, and how they were resolved |
| **Approvals** | Electronic signatures and review status where required |

For regulated products, record integrity requirements (accurate timestamps, audit trails, access control, and tamper resistance) affect how the PLC time base, the batch server, and the historian are designed and validated.

### Design Method

A practical engineering workflow for ISA-88 based systems:

1. **Model the process.** Describe stages, operations, and actions independent of equipment.
2. **Model the equipment.** Define process cells, units, equipment modules, and control modules, and group them into equipment classes with defined capabilities.
3. **Define the phase library.** For each reusable task (ADD_MATERIAL, AGITATE, HEAT, HOLD_TIME, TRANSFER), define parameters, reports, states, failure codes, and hold behavior.
4. **Implement the equipment layer.** Build control module and equipment module templates, then phase logic, with standard interfaces and naming.
5. **Build recipes.** Assemble master recipes from the phase library and set parameters and equipment requirements.
6. **Test.** Test phases individually (simulated I/O), then units, then complete recipes, including hold, restart, stop, abort, and failure paths.
7. **Validate and release.** Under change control, especially in regulated industries.

**Sizing a phase and a module:**

- A phase should represent a task with a clear beginning and end that a process engineer could name in a recipe.
- Phases should be recipe-independent and should not contain product-specific constants.
- An equipment module groups equipment that must be controlled together (a dosing skid with its valves and meter), while a control module wraps a single device.
- If two units share identical hardware and logic, use the same phase code and only different configuration.

**Throughput of a multi-unit train.** Where each batch occupies units in sequence, the plant's steady-state throughput is limited by the busiest unit:

$$\text{Batches per day} = \frac{24\ h}{\max_i \left(T_{i} + T_{turnaround,i}\right)}$$

**Example:** a mixer needs 3 h, a reactor 6.5 h plus 0.5 h cleaning turnaround, and a discharge stage 2 h. The bottleneck is the reactor at 7 h per batch, giving $24/7 \approx 3.4$ batches per day. Overlapping batches (a pipelined schedule) lets the mixer prepare the next batch while the reactor works, so the average time between batches approaches the reactor cycle time rather than the sum of all unit times.

**Yield.** A common batch performance indicator is:

$$Y = \frac{M_{out,actual}}{M_{out,theoretical}} \times 100\%$$

Comparing the yield reported by the batch record against expectations helps detect dosing errors, losses, and equipment problems.

### Relationship to Other Standards and Concepts

| Standard / concept | Relationship |
| --- | --- |
| **IEC 61131-3** | Programming languages (Structured Text, Function Block Diagram, Sequential Function Chart) used to implement equipment phases and control modules |
| **ISA-95 (IEC 62264)** | Enterprise-control integration and MES functions. It covers what is made and scheduled at the enterprise level, while ISA-88 covers how batches execute. The two are commonly combined |
| **PackML (ISA-TR88.00.02)** | A machine state model for packaging that is derived from the same state concepts, used for discrete machines rather than batch recipes |
| **IEC 61511 / IEC 61508** | Functional safety, kept independent of batch sequencing |
| **IEC 62443** | Industrial cybersecurity, relevant for the batch server, phase interface, and recipe integrity |
| **BatchML / B2MML** | XML schemas (from the World Batch Forum / MESA lineage) for exchanging recipes and batch data, aligned with ISA-88 and ISA-95 data models |

### Common Pitfalls

- **Embedding product knowledge in PLC code:** hard-coded quantities or sequences in equipment logic defeat the recipe/equipment separation.
- **Phases that are too large or too small:** overly large phases are inflexible, and overly small ones flood the batch engine with commands.
- **Ignoring Hold and Restart behavior:** phases that work only on the "happy path" fail during real operation when operators hold or abort.
- **Missing safe states:** Abort and Stop logic that does not close valves, stop pumps, or depressurize as needed.
- **Duplicated logic across units:** copy-and-modify code makes fixes hard to roll out. Use templates and instances.
- **Unmanaged shared equipment:** no arbitration leads to deadlocks or two batches using the same line.
- **Unclear boundary of interlocks:** batch logic should not be the only protection, since safety interlocks belong to control and safety systems.
- **Weak record integrity:** untrusted clocks, missing event logging, or manual changes not recorded.
- **Scaling without checks:** applying a scale factor without verifying equipment limits, fill levels, or non-linear parameters.
- **Inconsistent naming and parameter units:** mismatched units between recipe and phase cause real dosing errors.

**Key Points**

- ISA-88 (IEC 61512) separates recipes (product knowledge) from equipment (capability), so equipment can be reused for many products.
- Three models work together: the process model (what happens), the physical model (Enterprise, Site, Area, Process cell, Unit, Equipment module, Control module), and the procedural control model (Procedure, Unit procedure, Operation, Phase).
- Recipes come in four types: general, site, master, and control. The master recipe is process cell specific, and the control recipe is the instance run for a single batch.
- A recipe contains a header, formula (inputs, parameters, outputs), equipment requirements, procedure, and other information.
- Equipment phases in the PLC provide a standard interface (commands, states, parameters, reports, failure reasons) and a state model with acting and wait states.
- Hold, Restart, Stop, and Abort behavior must be designed deliberately for every phase.
- Allocation and arbitration manage shared equipment and prevent conflicts and deadlocks.
- Batch records assembled from batch events, parameters, material data, and alarms provide traceability and support regulatory compliance.
- ISA-88 does not replace functional safety, which remains a separate, independent design.
- Edition details, state-model variants, and vendor implementations differ, so verify against the current standard and the platform documentation.

**Conclusion**

ISA-88 provides the structure that makes batch systems flexible and maintainable: recipes that describe products, equipment that describes capability, and a small set of well-defined interfaces between them. For PLC engineers, the practical value lies in the lower models: designing control modules and equipment modules with clean interfaces, building a reusable library of state-managed equipment phases, and letting recipes, not code changes, define new products. Applied consistently, the standard reduces engineering effort, shortens validation, improves traceability, and makes batch plants easier to expand and maintain.

**Related Topics**

- Equipment phase library design and phase parameter standards
- Sequential Function Charts (SFC) for batch and phase sequencing
- Batch engine and phase interfaces (OPC UA and vendor protocols)
- Recipe management, versioning, and change control
- Allocation, arbitration, and shared-resource management
- Batch exception handling, hold logic, and failure recovery
- Electronic batch records and data integrity (21 CFR Part 11, GAMP 5)
- ISA-95 and MES integration with batch control
- PackML and machine state models
- BatchML and B2MML data exchange
- Batch scheduling and throughput optimization
- Functional safety in batch processes (IEC 61511)