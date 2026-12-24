## ISA 88 Batch Control Model


### Overview

ISA-88 (ANSI/ISA-88, adopted internationally as IEC 61512) is the standard for batch control. It gives a common vocabulary and a set of models for describing batch processes, the equipment that runs them, and the recipes that tell the equipment what to make. It is often called **S88**.

The central idea is the **separation of product knowledge from equipment capability**:

- The **recipe** states *what* to make: ingredients, quantities, process parameters, and the order of steps.
- The **equipment** states *what it can do*: its phases (add, heat, agitate, transfer), interlocks, and safe behavior.

A batch manager, which may be a PLC program or batch software, joins the two at run time. The same equipment can then make many products without reprogramming, and the same recipe can run on different equipment when the capabilities match.

**Key Points**

- ISA-88 defines models and terminology. It does not mandate a language, a vendor, or an implementation.
- Three hierarchies are used together: the **Physical Model** (equipment), the **Procedural Control Model** (how equipment and recipes are sequenced), and the **Process Model** (what happens to the material).
- A **phase** is the lowest level of procedural control that does a process-oriented task. It is the main interface between recipe logic and PLC code.
- Recipes come in four types (general, site, master, control) and have five content categories (header, formula, equipment requirements, procedure, other information).
- Phases follow a standard state model (Idle, Running, Complete, Held, Aborted, and others) with commands such as Start, Hold, Restart, Stop, Abort, and Reset.
- Recipe changes should be data changes. They should not require editing PLC logic.

### Standard Family and Scope

| Part | Common Designation | Content |
| --- | --- | --- |
| Part 1 | ANSI/ISA-88.00.01 (IEC 61512-1) | Models and terminology |
| Part 2 | ANSI/ISA-88.00.02 (IEC 61512-2) | Data structures and guidelines for languages |
| Part 3 | ANSI/ISA-88.00.03 (IEC 61512-3) | General and site recipe models and representation |
| Part 4 | ANSI/ISA-88.00.04 | Batch production records |
| Part 5 | ANSI/ISA-88.00.05 | Implementation models and terminology for modular equipment control |
| Technical report | ISA-TR88.00.02 | Machine and unit states, an implementation example of ISA-88 |

Edition years and part numbering have changed over time, so verify the current edition from the publisher (ISA or IEC) before citing a specific clause.

#### Where Batch Fits

| Characteristic | Continuous | Batch | Discrete |
| --- | --- | --- | --- |
| Product flow | Uninterrupted | Finite quantities (a batch) | Individual items |
| Equipment use | Dedicated | Multipurpose, reconfigured by recipe | Dedicated or flexible |
| Control emphasis | Regulatory control | Sequential control plus regulatory control | Motion and logic |
| Product identity | Lot or time-based | Batch ID with full genealogy | Serial or lot number |
| Typical industries | Refining, power | Pharmaceuticals, food and beverage, specialty chemicals, cosmetics | Assembly, packaging |

A batch plant typically contains all three control types: regulatory control (PID loops for temperature and pressure), sequential control (phases), and discrete control (valves, pumps, interlocks).

### Model Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img">
<title>ISA-88 Procedural and Physical Model Relationship (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">ISA-88 Procedural and Physical Models (svg_diagram)</text>
<text x="155" y="62" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d4ed8">Procedural Control (Recipe)</text>
<text x="645" y="62" font-family="Arial" font-size="13" font-weight="bold" text-anchor="middle" fill="#15803d">Physical Model (Equipment)</text>
<rect x="40" y="80" width="230" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="155" y="111" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Procedure</text>
<rect x="40" y="160" width="230" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="155" y="191" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Unit Procedure</text>
<rect x="40" y="240" width="230" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="155" y="271" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Operation</text>
<rect x="40" y="320" width="230" height="52" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="155" y="351" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Phase</text>
<rect x="530" y="80" width="230" height="52" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="111" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Process Cell</text>
<rect x="530" y="160" width="230" height="52" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="191" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Unit</text>
<rect x="530" y="240" width="230" height="52" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="271" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Equipment Module</text>
<rect x="530" y="320" width="230" height="52" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="351" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Control Module</text>
<line x1="155" y1="132" x2="155" y2="160" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="155" y1="212" x2="155" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="155" y1="292" x2="155" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="645" y1="132" x2="645" y2="160" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="645" y1="212" x2="645" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="645" y1="292" x2="645" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<line x1="270" y1="106" x2="530" y2="106" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="400" y="98" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">executed by</text>
<line x1="270" y1="186" x2="530" y2="186" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="400" y="178" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">executed on (one batch at a time)</text>
<line x1="270" y1="266" x2="530" y2="266" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="400" y="258" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">unit or equipment module</text>
<line x1="270" y1="346" x2="530" y2="346" stroke="#a16207" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="400" y="338" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">equipment phase drives modules</text>
<text x="400" y="405" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Recipe states what to make. Equipment states what it can do.</text>
<text x="400" y="424" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Binding at run time is guided by the equipment requirements.</text>
</svg>

The relationships are conceptual. Real systems may place an operation on a unit or on an equipment module, and equipment phases may live at either level.

### Physical Model

The Physical Model is a seven-level hierarchy of equipment. Batch control focuses mainly on the levels from process cell down.

```mermaid
flowchart TD
    A[Enterprise] --> B[Site]
    B --> C[Area]
    C --> D[Process Cell]
    D --> E[Unit]
    E --> F[Equipment Module]
    F --> G[Control Module]
```

| Level | Definition | Example |
| --- | --- | --- |
| Enterprise | Organization responsible for manufacturing, engineering, and distribution | Company |
| Site | Physical, geographical, or logical grouping determined by the enterprise | Plant location |
| Area | Physical, geographical, or logical grouping within a site | Building or production area |
| Process Cell | Logical grouping of equipment needed to produce one or more batches | Mixing and blending line |
| Unit | Collection of control modules and equipment modules in which major processing activities (react, mix, crystallize) happen. A unit executes one batch at a time | Reactor R101 |
| Equipment Module | Functional group of equipment that carries out a finite number of minor processing activities (dose, weigh, transfer) | Scale and feed valve group, transfer line |
| Control Module | Lowest-level grouping that carries out basic control; it can be one device or a small group | On/off valve, pump, PID loop, temperature transmitter with its logic |

**Key Points**

- A **unit** is the central object for batch scheduling. A batch occupies one unit at a time, and allocation is handled per unit.
- An **equipment module** can belong to one unit (exclusive) or be shared by several (shared-use), for example a common transfer header.
- A **control module** exposes a clean interface (command, feedback, mode, fault) and holds interlocks and device diagnostics. It does not hold recipe-specific logic.

### Process Model

The Process Model describes what happens to the material, independently of the equipment.

| Level | Definition | Example |
| --- | --- | --- |
| Process | Sequence of chemical, physical, or biological activities for converting, transporting, or storing material or energy | Make liquid detergent base |
| Process Stage | Part of a process that usually operates independently and produces a planned sequence of changes | Reaction stage, blending stage |
| Process Operation | Major processing activity that usually results in a chemical or physical change | Charge, heat, react, cool |
| Process Action | Minor processing activity combined with others to form an operation | Add water, start agitation |

A **general recipe** is typically described with the process model. A **master recipe**, tied to actual equipment, uses procedural elements (procedure, unit procedure, operation, phase).

### Procedural Control Model

Procedural control is a four-level hierarchy of sequences.

```mermaid
flowchart TD
    P[Procedure] --> UP1[Unit Procedure A]
    P --> UP2[Unit Procedure B]
    UP1 --> OP1[Operation: Charge]
    UP1 --> OP2[Operation: React]
    OP1 --> PH1[Phase: Add Water]
    OP1 --> PH2[Phase: Add Ingredient]
    OP2 --> PH3[Phase: Heat to Setpoint]
    OP2 --> PH4[Phase: Agitate and Hold]
```

| Level | Scope | Example |
| --- | --- | --- |
| Procedure | Strategy for carrying out a batch within a process cell | Make Base Product |
| Unit Procedure | Ordered set of operations that executes in a single unit | Reaction in R101 |
| Operation | Ordered set of phases that accomplishes a major processing activity in a unit | Charge, Heat, Discharge |
| Phase | Smallest procedural element that accomplishes a process-oriented task | Add Water, Agitate, Heat to Setpoint |

**Phase design rules**

- A phase is parameterized by the recipe (for example target mass, setpoint, duration) and reports results back (for example actual mass added).
- A phase knows how to do its task and how to hold, restart, stop, and abort safely. It does not know which product is being made.
- A phase should be large enough to be meaningful, such as "Add Material", and not so small that it becomes a single device action such as "Open Valve XV101". Device actions belong in control modules.
- Phases do not call each other directly. Sequencing is the job of the operation or unit procedure above them.

### Recipe Model

#### Recipe Types

| Recipe Type | Level | Contents | Equipment Dependency |
| --- | --- | --- | --- |
| General recipe | Enterprise | Raw materials, general processing, no site specifics | None |
| Site recipe | Site | Adaptation to local language, materials, and site constraints | Site-level, not specific equipment |
| Master recipe | Process cell | Equipment-specific instructions needed for batch control | Process cell, equipment classes or specific units |
| Control recipe | Batch | A copy of a master recipe, scaled and customized for one batch | Actual allocated equipment |

The **master recipe** is the type most PLC engineers work with. A **control recipe** is created from the master recipe when a batch is scheduled or started. It receives a batch ID, scaled quantities, and the actual equipment binding, and it is modified during execution (recording what actually happened).

#### Recipe Content

| Category | Content | Examples |
| --- | --- | --- |
| Header | Identification and administrative data | Recipe ID, version, product ID, author, approval status, batch size limits |
| Formula | Process inputs, process parameters, process outputs | Material quantities, setpoints, times, expected yield |
| Equipment Requirements | Constraints on equipment needed | Unit class "Reactor", minimum volume, jacketed, load cell |
| Recipe Procedure | Procedure, unit procedures, operations, phases | Step sequence with parameter assignments |
| Other Information | Anything else needed | Regulatory data, safety notes, special instructions |

**Parameter categories**

| Category | Direction | Meaning |
| --- | --- | --- |
| Process input | Into the process | Quantity and identity of material added |
| Process parameter | Control setting | Temperature, speed, duration, pH setpoint |
| Process output | Out of the process | Expected product quantity, quality targets |
| Report parameter | From equipment to recipe | Actual value recorded during execution (actual mass, actual time, peak temperature) |

#### Example Master Recipe

| Item | Value |
| --- | --- |
| Recipe ID / Version | DET-100 / 3.2 |
| Nominal batch size | 1000 kg (allowed range 500 to 1500 kg) |
| Equipment requirement | Unit class Reactor, working volume of at least 2000 L, jacketed, with load cell |
| Process inputs | Water 650 kg, Surfactant A 250 kg, Additive B 80 kg, Fragrance C 20 kg |
| Process parameters | Reaction temperature 60 °C, mixing time 30 min, agitator speed 120 rpm |
| Process outputs | Yield, final pH |

| Step | Operation | Phase | Parameters |
| --- | --- | --- | --- |
| 1 | Charge | Add Material | Material = Water, Target = 650 kg |
| 2 | Charge | Add Material | Material = Surfactant A, Target = 250 kg |
| 3 | Charge | Add Material | Material = Additive B, Target = 80 kg |
| 4 | React | Heat to Setpoint | Setpoint = 60 °C |
| 5 | React | Agitate and Hold | Speed = 120 rpm, Time = 30 min |
| 6 | Finish | Add Material | Material = Fragrance C, Target = 20 kg |
| 7 | Discharge | Transfer Out | Destination = Tank T201 |

### Equipment Control and Equipment Entities

Every equipment entity (unit, equipment module, control module) contains **equipment control**. ISA-88 groups it into three kinds:

| Kind | Function | Examples |
| --- | --- | --- |
| Basic Control | Establishes and maintains a specific state of equipment, and responds to commands | PID loops, interlocks, device monitoring, exception handling, discrete device control |
| Procedural Control | Directs equipment to carry out a process-oriented sequence | Equipment phases, equipment operations |
| Coordination Control | Directs, initiates, or modifies other control activities (including allocation and arbitration) | Unit supervision, resource arbitration, mode propagation |

**Equipment phases** reside in the equipment entities and are called by the batch manager when the recipe's phase is reached. A recipe phase and an equipment phase are linked through a phase identifier, a parameter list, and a report list.

### Control Activity Model

The control activity model describes the functions that surround batch execution.

| Activity | Responsibility |
| --- | --- |
| Production Planning and Scheduling | Decides what to make and when; creates the production schedule |
| Production Information Management | Stores recipes, batch records, and history |
| Process Management | Creates control recipes, executes recipe procedures, allocates equipment, and manages batches (the batch manager) |
| Unit Supervision | Supervises a unit, enforces unit state, acquires and releases the unit for a batch, and coordinates unit-level modes and exceptions |
| Process Control | Executes the equipment phases and basic control |

In a PLC-based system, Process Control and Unit Supervision run in the PLC. Process Management may run in the PLC (a small recipe executor) or in a dedicated batch server.

### Implementation Architectures

| Architecture | Where recipe execution runs | Typical Fit |
| --- | --- | --- |
| PLC-embedded | Recipe tables and executor in the PLC | Small or single-unit systems, fixed number of recipes |
| PLC with batch execution software | Batch server holds recipes and runs procedures; PLC holds phases | Multi-unit plants, regulated industries, many recipes |
| DCS-integrated batch | Batch engine inside the DCS | Large process plants |

Several PLC and DCS vendors provide ISA-88-aligned tooling. Examples include PLC-embedded phase state machines (such as Rockwell's PhaseManager) and batch servers (such as FactoryTalk Batch, SIMATIC BATCH, and AVEVA Batch Management). Features and terminology vary by product and version, so check the vendor documentation.

### Phase State Model

A phase follows a state machine. The set below is the commonly used ISA-88-style model. Exact states and transitions vary by implementation, so confirm against the project's batch software and any applicable technical report.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Run logic done
    Running --> Pausing: Pause request
    Pausing --> Paused: Pause done
    Paused --> Restarting: Resume
    Running --> Holding: Hold or failure
    Pausing --> Holding: Hold
    Paused --> Holding: Hold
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
| Complete | Wait | Task finished normally; waiting for reset |
| Pausing / Paused | Active / Wait | Phase-initiated temporary suspension (for example waiting for a condition) |
| Holding / Held | Active / Wait | Orderly suspension on command or detected failure; the process can continue later |
| Restarting | Active | Returning from Held to Running |
| Stopping / Stopped | Active / Wait | Orderly termination, normally without resuming |
| Aborting / Aborted | Active / Wait | Fast, uncontrolled-by-sequence shutdown into a safe state |

**Commands**

| Command | Typical Source | Effect |
| --- | --- | --- |
| Start | Batch manager | Idle to Running |
| Hold | Operator or batch manager | Running to Holding |
| Restart | Operator or batch manager | Held to Restarting |
| Stop | Operator or batch manager | Orderly stop |
| Abort | Operator, batch manager, or interlock | Fast safe shutdown |
| Reset | Operator or batch manager | Complete, Stopped, or Aborted back to Idle |

**Modes**

| Mode | Behavior |
| --- | --- |
| Automatic | The batch manager or recipe executor issues phase commands |
| Semi-automatic | The recipe sequence runs, but certain steps require operator confirmation |
| Manual | The operator commands equipment or phases directly; recipe execution is not controlling |

### Batch Manager and Phase Interface

```mermaid
sequenceDiagram
    participant BM as Batch Manager
    participant PH as Equipment Phase in PLC
    BM->>PH: Acquire unit and write parameters
    BM->>PH: Command Start
    PH-->>BM: State Running
    PH-->>BM: Report values and State Complete
    BM->>PH: Command Reset
    PH-->>BM: State Idle
```

A typical phase interface contains:

| Element | Direction | Notes |
| --- | --- | --- |
| Command | Batch manager to phase | Start, Hold, Restart, Stop, Abort, Reset |
| State | Phase to batch manager | The state enumeration above |
| Parameters | Batch manager to phase | Written before Start; held constant during Running |
| Reports | Phase to batch manager | Actual values, valid at Complete (and snapshotted on Hold and Abort) |
| Failure code | Phase to batch manager | Reason for Hold or Abort |
| Mode and ownership | Both | Who currently owns the phase (operator or batch manager) |

**Handshake rules**

- Parameters are written **before** the Start command, and the phase latches them when it leaves Idle.
- The command is acknowledged by a state change. A command is not "done" until the state shows it.
- The batch manager clears or changes the command after observing the response, which avoids stale commands.
- A restart of the PLC or the batch server must be survivable. Retain the phase state, parameters, and batch step index, or define a safe recovery path (for example, force all phases to Held or Aborted and require operator recovery).

### Allocation and Arbitration

A unit or shared equipment module must be reserved before a recipe uses it.

| Concept | Description |
| --- | --- |
| Allocation | Assigning equipment to a batch, with ownership recorded |
| Arbitration | Resolving conflicting requests for the same resource |
| Exclusive-use resource | Used by one user (batch or unit) at a time |
| Shared-use resource | May be used by several users at once (for example a vent header) |
| Equipment binding | Linking a recipe's equipment requirement to a specific unit |

**Binding strategies**

| Strategy | Binding Time | Use |
| --- | --- | --- |
| Fixed binding | At recipe design | Single-unit process cells |
| Binding at batch start | When the control recipe is created | Pools of similar units |
| Dynamic binding | When the unit procedure starts | Flexible utilization, parallel equipment |

### Recipe Scaling and Process Math

#### Scaling

Quantities in a master recipe are scaled to the actual batch size $S_{batch}$ relative to the nominal size $S_{master}$:

$$Q_i^{batch} = Q_i^{master} \cdot \frac{S_{batch}}{S_{master}}$$

Scaling applies to material quantities. Many process parameters do not scale linearly: temperature setpoints stay fixed, and mixing times may stay fixed or scale by a rule defined by process engineering. Mark each formula parameter as scalable or not.

**Example**

Scaling the DET-100 recipe (nominal 1000 kg) to a 1500 kg batch:

| Input | Master (kg) | Scale factor | Scaled (kg) |
| --- | --- | --- | --- |
| Water | 650 | 1.5 | 975 |
| Surfactant A | 250 | 1.5 | 375 |
| Additive B | 80 | 1.5 | 120 |
| Fragrance C | 20 | 1.5 | 30 |

Check the allowed range from the equipment requirements before accepting the batch:

$$S_{min} \le S_{batch} \le S_{max}$$

The agitator may also need a minimum liquid level to be effective, which sets a practical $S_{min}$.

#### Yield

$$Y = \frac{m_{actual}}{m_{theoretical}} \times 100\%$$

The theoretical mass comes from the formula and the actual mass from a report parameter. A yield outside the recipe's limits is a candidate for a deviation record.

#### Batch Cycle Time and Throughput

For units used in sequence, with each batch using every unit once and no overlap loss, the production rate is limited by the slowest unit (the bottleneck):

$$T_{cycle} = \max_j (t_j), \qquad N_{day} = \left\lfloor \frac{1440}{T_{cycle}} \right\rfloor$$

where $t_j$ is the occupancy time of unit $j$ in minutes, including charging, processing, discharging, and cleaning.

**Example**

Reactor occupancy 180 min, blender 90 min, filler 120 min. The bottleneck is the reactor, so $T_{cycle} = 180$ and $N_{day} = \lfloor 1440/180 \rfloor = 8$ batches per day. Adding a second reactor in parallel (alternating batches) lets the filler at 120 min limit the line instead, giving $\lfloor 1440/120 \rfloor = 12$ batches per day. This is a simplified model that ignores changeovers, waiting on shared resources, and downtime.

### Structured Text Implementation

The following example shows a minimal, PLC-based realization of the model: a reusable phase state engine, one equipment phase, a control module, a unit procedure executor, and a simple resource arbiter. Treat it as a teaching pattern. A production system also needs retentive state, alarm handling, mode logic, and validated interfaces.

#### Types

```iecst
TYPE E_PhaseState :
(
    PS_IDLE       := 0,
    PS_RUNNING    := 1,
    PS_COMPLETE   := 2,
    PS_PAUSING    := 3,
    PS_PAUSED     := 4,
    PS_HOLDING    := 5,
    PS_HELD       := 6,
    PS_RESTARTING := 7,
    PS_STOPPING   := 8,
    PS_STOPPED    := 9,
    PS_ABORTING   := 10,
    PS_ABORTED    := 11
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
    eCmd     : E_PhaseCmd;                // written by the executor
    eState   : E_PhaseState;              // written by the phase block
    rParam   : ARRAY[1..4] OF REAL;       // recipe parameters
    rReport  : ARRAY[1..2] OF REAL;       // report parameters
END_STRUCT
END_TYPE

TYPE ST_RecipeStep :
STRUCT
    iPhaseId : INT;                       // index into the unit's phase array
    rParam   : ARRAY[1..4] OF REAL;
END_STRUCT
END_TYPE
```

Enumeration names are prefixed to avoid collisions. Some platforms require qualified names (for example `E_PhaseState.PS_IDLE`), so adjust to your compiler.

#### Phase State Engine

```iecst
FUNCTION_BLOCK FB_PhaseStateEngine
VAR_INPUT
    eCmd         : E_PhaseCmd;
    xRunDone     : BOOL;   // phase-specific logic finished its work
    xPauseReq    : BOOL;   // optional phase-internal pause request
    xPauseDone   : BOOL;
    xHoldDone    : BOOL;   // outputs are in the hold condition
    xRestartDone : BOOL;
    xStopDone    : BOOL;
    xAbortDone   : BOOL;
    xFailure     : BOOL;   // detected failure, requests a hold
END_VAR

VAR_OUTPUT
    eState       : E_PhaseState := PS_IDLE;
END_VAR

VAR
    xStoppable   : BOOL;
    xAbortable   : BOOL;
END_VAR

xStoppable := (eState = PS_RUNNING) OR (eState = PS_PAUSING) OR (eState = PS_PAUSED)
              OR (eState = PS_HOLDING) OR (eState = PS_HELD) OR (eState = PS_RESTARTING);
xAbortable := xStoppable OR (eState = PS_STOPPING);

// Abort has priority, then Stop. Both are accepted from active states.
IF (eCmd = PC_ABORT) AND xAbortable THEN
    eState := PS_ABORTING;
ELSIF (eCmd = PC_STOP) AND xStoppable THEN
    eState := PS_STOPPING;
ELSE
    CASE eState OF

        PS_IDLE:
            IF eCmd = PC_START THEN
                eState := PS_RUNNING;
            END_IF

        PS_RUNNING:
            IF xRunDone THEN
                eState := PS_COMPLETE;
            ELSIF (eCmd = PC_HOLD) OR xFailure THEN
                eState := PS_HOLDING;
            ELSIF xPauseReq THEN
                eState := PS_PAUSING;
            END_IF

        PS_PAUSING:
            IF eCmd = PC_HOLD THEN
                eState := PS_HOLDING;
            ELSIF xPauseDone THEN
                eState := PS_PAUSED;
            END_IF

        PS_PAUSED:
            IF eCmd = PC_HOLD THEN
                eState := PS_HOLDING;
            ELSIF NOT xPauseReq THEN
                eState := PS_RESTARTING;
            END_IF

        PS_HOLDING:
            IF xHoldDone THEN
                eState := PS_HELD;
            END_IF

        PS_HELD:
            IF eCmd = PC_RESTART THEN
                eState := PS_RESTARTING;
            END_IF

        PS_RESTARTING:
            IF (eCmd = PC_HOLD) OR xFailure THEN
                eState := PS_HOLDING;
            ELSIF xRestartDone THEN
                eState := PS_RUNNING;
            END_IF

        PS_STOPPING:
            IF xStopDone THEN
                eState := PS_STOPPED;
            END_IF

        PS_ABORTING:
            IF xAbortDone THEN
                eState := PS_ABORTED;
            END_IF

        PS_COMPLETE, PS_STOPPED, PS_ABORTED:
            IF eCmd = PC_RESET THEN
                eState := PS_IDLE;
            END_IF

    END_CASE
END_IF
```

#### Equipment Phase: Add Material

This phase doses material into a vessel using a feed valve and a scale. The target quantity comes from the recipe, and the actual quantity goes back as a report.

```iecst
FUNCTION_BLOCK FB_Ph_AddMaterial
VAR_INPUT
    eCmd       : E_PhaseCmd;
    rTarget    : REAL;                 // kg, recipe parameter
    rPreAct    : REAL := 0.0;          // kg, in-flight compensation (closes valve early)
    rMass      : REAL;                 // kg, scale reading
    rMinStep   : REAL := 0.05;         // kg, minimum change that counts as flow
    tNoFlow    : TIME := T#30S;        // time without flow that raises a failure
END_VAR

VAR_OUTPUT
    eState     : E_PhaseState;
    xValveCmd  : BOOL;
    rAdded     : REAL;                 // kg, report parameter
    xFailure   : BOOL;
END_VAR

VAR
    fbEngine   : FB_PhaseStateEngine;
    rStartMass : REAL;
    rLastMass  : REAL;
    xProgress  : BOOL;
    xRunDone   : BOOL;
    tonNoFlow  : TON;
END_VAR

// 1. Run logic works from the state of the previous scan
IF fbEngine.eState = PS_IDLE THEN
    rStartMass := rMass;               // tare reference, captured while idle
    rLastMass  := rMass;
    rAdded     := 0.0;
ELSIF fbEngine.eState <> PS_COMPLETE THEN
    rAdded := rMass - rStartMass;      // frozen at completion
END_IF

xRunDone := (fbEngine.eState = PS_RUNNING) AND (rAdded >= (rTarget - rPreAct));

// 2. No-flow supervision
xProgress := rMass >= (rLastMass + rMinStep);
IF xProgress OR (fbEngine.eState <> PS_RUNNING) THEN
    rLastMass := rMass;
END_IF
tonNoFlow(IN := (fbEngine.eState = PS_RUNNING) AND NOT xProgress, PT := tNoFlow);
xFailure := tonNoFlow.Q;

// 3. State engine: the valve is closed in every state except Running,
//    so hold, stop, and abort are satisfied once the valve is closed
fbEngine(eCmd         := eCmd,
         xRunDone     := xRunDone,
         xHoldDone    := NOT xValveCmd,
         xRestartDone := TRUE,
         xStopDone    := NOT xValveCmd,
         xAbortDone   := NOT xValveCmd,
         xFailure     := xFailure);

eState    := fbEngine.eState;
xValveCmd := (eState = PS_RUNNING);
```

**Key Points**

- The recipe parameter `rTarget` is read in the Running state, while `rAdded` is the report parameter. A production design should capture the settled scale value after the valve closes and stored in-flight material has arrived. Subtracting a fixed pre-act amount is only an approximation.
- The no-flow timer converts a physical problem (empty supply tank, blocked line) into a failure that drives the phase to Held. The operator can then correct the cause and restart.
- Because the phase closes its valve in all non-running states, the "done" flags for hold, stop, and abort are easy to prove. More complex phases (heating, agitating, transferring) need explicit hold and abort behavior for each output.

#### Control Module: On/Off Valve

```iecst
FUNCTION_BLOCK FB_CM_OnOffValve
VAR_INPUT
    xCmdOpen     : BOOL;     // request from the equipment phase or module
    xFbOpen      : BOOL;     // open limit switch
    xFbClosed    : BOOL;     // closed limit switch
    xInterlock   : BOOL;     // TRUE = permitted to open
    xResetFault  : BOOL;
    tTravel      : TIME := T#5S;
END_VAR

VAR_OUTPUT
    xOutOpen     : BOOL;
    xFault       : BOOL;
END_VAR

VAR
    tonOpen      : TON;
    tonClose     : TON;
END_VAR

tonOpen(IN  := xOutOpen AND NOT xFbOpen,        PT := tTravel);
tonClose(IN := NOT xOutOpen AND NOT xFbClosed,  PT := tTravel);

IF xResetFault THEN
    xFault := FALSE;
END_IF
IF tonOpen.Q OR tonClose.Q THEN
    xFault := TRUE;                              // travel-time or feedback fault
END_IF

xOutOpen := xCmdOpen AND xInterlock AND NOT xFault;
```

The control module enforces its own interlocks and fault detection regardless of what the phase requests. This is the basic-control layer of ISA-88.

#### Unit Procedure Executor

A small recipe executor that steps through a table of phase calls.

```iecst
FUNCTION_BLOCK FB_UnitProcedure
VAR_INPUT
    xStart     : BOOL;   // pulse
    xHold      : BOOL;   // pulse
    xRestart   : BOOL;   // pulse
    xAbort     : BOOL;   // pulse
    xReset     : BOOL;   // pulse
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

    10: // load parameters and start the phase for the current step
        iPh := aSteps[iStepIdx].iPhaseId;
        aPhase[iPh].rParam := aSteps[iStepIdx].rParam;
        aPhase[iPh].eCmd   := PC_START;
        iExec := 20;

    20: // wait until the phase has accepted the start
        IF aPhase[iPh].eState <> PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 30;
        END_IF

    30: // supervise the phase
        IF xAbort THEN
            aPhase[iPh].eCmd := PC_ABORT;
            iExec := 80;
        ELSIF xHold AND (aPhase[iPh].eState = PS_RUNNING) THEN
            aPhase[iPh].eCmd := PC_HOLD;
        ELSIF xRestart AND (aPhase[iPh].eState = PS_HELD) THEN
            aPhase[iPh].eCmd := PC_RESTART;
        ELSIF aPhase[iPh].eState = PS_COMPLETE THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 40;
        END_IF

    40: // wait for the phase to return to Idle, then advance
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

    50: // DONE, wait for acknowledgment
        IF xReset THEN
            iExec := 0;
        END_IF

    80: // ABORTING
        IF aPhase[iPh].eState = PS_ABORTED THEN
            xRunning := FALSE;
            xAborted := TRUE;
            iExec    := 90;
        END_IF

    90: // ABORTED, wait for reset
        IF xReset THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 95;
        END_IF

    95:
        IF aPhase[iPh].eState = PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 0;
        END_IF

END_CASE
```

**Wiring an equipment phase to the interface array** (executed in the unit's main program):

```iecst
fbAddMaterial(eCmd    := aPhase[1].eCmd,
              rTarget := aPhase[1].rParam[1],
              rPreAct := aPhase[1].rParam[2],
              rMass   := rScale_kg);

aPhase[1].eState     := fbAddMaterial.eState;
aPhase[1].rReport[1] := fbAddMaterial.rAdded;
```

**Key Points**

- The executor contains no product knowledge. It only walks a table of phase IDs and parameters, so a new recipe is new data.
- The executor handles hold, restart, and abort by commanding the active phase. Failures raised inside a phase (such as no-flow) appear as a Held state, and the operator or batch manager decides what happens next.
- Production code needs more: multiple parallel phases, step-level conditions and transitions, recipe branching, and persistent step tracking across a restart.

#### Resource Arbiter

A simple arbiter that grants a shared resource (for example a transfer line or CIP skid) to the longest-waiting requester.

```iecst
FUNCTION_BLOCK FB_ResourceArbiter
VAR_INPUT
    aRequest : ARRAY[1..8] OF BOOL;     // TRUE while a requester wants or holds the resource
END_VAR

VAR_OUTPUT
    iOwner   : INT;                     // 0 = free
    aGranted : ARRAY[1..8] OF BOOL;
END_VAR

VAR
    i        : INT;
    diWait   : ARRAY[1..8] OF DINT;     // scan-count aging, a stand-in for a time stamp
    iBest    : INT;
    diBest   : DINT;
END_VAR

// The owner releases by dropping its request
IF iOwner <> 0 THEN
    IF NOT aRequest[iOwner] THEN
        iOwner := 0;
    END_IF
END_IF

// Age every waiting requester
FOR i := 1 TO 8 DO
    IF aRequest[i] AND (i <> iOwner) THEN
        diWait[i] := diWait[i] + 1;
    ELSE
        diWait[i] := 0;
    END_IF
END_FOR

// Grant to the longest-waiting requester when the resource is free
IF iOwner = 0 THEN
    iBest := 0;
    diBest := 0;
    FOR i := 1 TO 8 DO
        IF aRequest[i] AND (diWait[i] > diBest) THEN
            iBest  := i;
            diBest := diWait[i];
        END_IF
    END_FOR
    iOwner := iBest;
END_IF

FOR i := 1 TO 8 DO
    aGranted[i] := (i = iOwner);
END_FOR
```

Real systems often add priorities, deadlock detection, and timeouts. The owner and queue should be retained or reconstructable after a restart.

### Batch Execution Flow

```mermaid
flowchart TD
    A[Schedule received] --> B[Select master recipe and version]
    B --> C[Create control recipe: batch ID, scale, bind equipment]
    C --> D{Equipment available?}
    D -- No --> E[Wait or arbitrate]
    E --> D
    D -- Yes --> F[Allocate unit and shared modules]
    F --> G[Execute unit procedure: operations and phases]
    G --> H{Exception?}
    H -- Hold or failure --> I[Held: operator action]
    I --> J{Restart or abort?}
    J -- Restart --> G
    J -- Abort --> K[Abort and record deviation]
    H -- No --> L{All steps complete?}
    L -- No --> G
    L -- Yes --> M[Release equipment]
    K --> M
    M --> N[Close batch record and report]
```

### Exception Handling

| Situation | Typical Response | Result |
| --- | --- | --- |
| Device fault (valve fails to open) | Control module faults; phase detects it and requests Hold | Held, operator intervenes |
| Process deviation (temperature too high) | Phase detects it, goes to Hold, or an interlock acts at the control level | Held or Aborted by the interlock |
| Operator Hold | Command Hold | Orderly suspension, then Restart |
| Material shortage | Phase failure, Hold, resupply | Restart after correction |
| Safety interlock trip | Abort (or the safety system acts independently) | Aborted, safe state |
| Communication loss to batch server | Phases run to a safe state or hold (defined per phase) | Held, recovery on reconnect |
| PLC restart | Restore retained states or force Held or Aborted | Operator-verified recovery |

Safety functions are independent of batch logic. Safety interlocks and emergency shutdown belong in a safety-rated system designed under a risk assessment (for example following IEC 61511 for process industries). The batch phase state model complements these functions and does not replace them.

### Batch Records and Traceability

Part 4 of the standard covers batch production records. A batch record typically includes:

- Batch ID, product, recipe name and version, and start and end times
- Equipment used (unit and shared modules) with allocation times
- Actual quantities and parameters (the report values)
- Operator actions and confirmations, including who and when
- Alarms, holds, aborts, and their reasons
- Material lot numbers and genealogy
- Deviations from the recipe and approvals

**Integration**

- A scheduling and ERP or MES layer typically follows ISA-95. The relationship between the two standards is well established, with ISA-95 describing business-to-manufacturing data and ISA-88 describing batch control.
- XML implementations exist for exchanging recipes and records (for example BatchML for ISA-88 data and B2MML for ISA-95 data).
- Regulated industries (for example pharmaceutical manufacturing) apply requirements such as electronic records and signatures rules (for example 21 CFR Part 11 and EU GMP Annex 11), which affect audit trails, access control, and recipe approval workflows. The applicable rules vary by jurisdiction and product, so consult a qualified compliance specialist.

### Design Procedure for a PLC-Based Batch System

1. **Define the process cell**: list units, shared equipment, and utilities.
2. **Define equipment classes**: group units with the same capabilities so recipes can bind to a class.
3. **Identify phases**: list the process-oriented tasks (add, heat, cool, agitate, transfer, clean), and define for each its parameters, reports, failure modes, and hold, restart, stop, and abort behavior.
4. **Design equipment modules and control modules**: create reusable function blocks with a standard interface (command, feedback, mode, interlock, fault).
5. **Define the state and command interface**: use the phase state model and a consistent command and handshake pattern across the system.
6. **Define recipe structure**: header, formula, equipment requirements, and procedure. Decide where recipes are stored and how they are approved and versioned.
7. **Implement allocation and arbitration**: define unit ownership, shared resources, and release rules.
8. **Design exception handling**: define hold, stop, and abort strategy per phase and per unit, and the recovery steps.
9. **Define batch records**: choose what to log and where it is stored.
10. **Test**: unit-test phases with simulated I/O, then integrate and run full recipes with water or a surrogate before using real material.

### Naming and Organization Conventions

A consistent naming scheme speeds up diagnosis. One common pattern (adapt to local standards) is:

| Object | Pattern | Example |
| --- | --- | --- |
| Unit | `<Area><UnitNo>` | `R101` |
| Equipment module | `<Unit>_EM_<Function>` | `R101_EM_Dose` |
| Control module | `<Unit>_<Tag>` | `R101_XV101` |
| Equipment phase | `<Unit>_PH_<Action>` | `R101_PH_ADD` |
| Recipe | `<Product>_<Version>` | `DET100_V3_2` |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Product-specific logic hard-coded in phases | Every new product needs PLC changes | Keep phases generic and parameterized |
| Phases too small (single device actions) | Large recipes, poor readability | Move device actions to control modules |
| Phases too large (entire unit procedure) | No reuse, difficult hold and restart | Split into operation-level phases |
| Direct phase-to-phase communication | Tight coupling, hard to maintain | Sequence at the operation or unit procedure level |
| No hold or restart design | Any disturbance forces a batch abort | Design hold and restart for every phase |
| State lost at power cycle | Unsafe or incorrect recovery | Retain state, or force a defined recovery state |
| Recipe edited without version control | No traceability or reproducibility | Version and approve recipes, log changes |
| Mixed units and scaling errors | Wrong quantities | Use consistent engineering units and validate scaling and ranges |
| Missing equipment arbitration | Two batches use the same resource | Implement allocation and arbitration |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Phase will not start | Phase not Idle, unit not allocated, mode not Automatic | Check the state, ownership, and mode |
| Phase stuck in Holding | Hold-done condition never true (output still on, device not confirmed) | Review hold logic and device feedback |
| Phase stuck in Aborting | Abort logic waiting on a condition that cannot occur | Make abort logic unconditional and fast |
| Executor does not advance | Command not cleared, Complete not reset | Trace the command and state handshake |
| Wrong quantity delivered | Wrong scale factor, parameter units, or in-flight error | Check scaling, units, and pre-act tuning |
| Parameter has old value | Parameters written after Start | Write parameters before Start, latch on leaving Idle |
| Two batches in one unit | Arbitration missing or bypassed | Review allocation logic |
| Report values missing or zero | Report captured too late or after Reset | Capture at Complete, Hold, and Abort |
| Batch cannot recover after restart | No retentive step or state data | Retain or reconstruct state, and require operator verification |

### Best Practices

- Keep recipes as data, and keep phases and equipment logic recipe-independent.
- Use one reusable state engine for every phase so that behavior is uniform.
- Design the hold, restart, stop, and abort behavior of each phase at design time, not during commissioning.
- Use control modules to carry out interlocks and device diagnostics, and keep them separate from sequence logic.
- Write parameters before Start, and treat the parameter set as constant while the phase is Running.
- Confirm every important action with feedback, and add timeouts to every wait.
- Retain batch step, phase state, and critical totals across restarts, and define an operator-verified recovery.
- Version recipes and phase libraries, and require approval for changes in regulated environments.
- Keep safety functions in a separate, risk-assessed safety system.
- Test phases individually with simulated I/O before running whole recipes.

**Conclusion**

The ISA-88 Batch Control Model gives batch plants a shared language and structure: a Physical Model for equipment, a Process Model for the material transformation, a Procedural Control Model for sequences, and a recipe model that keeps product knowledge separate from equipment capability. In a PLC implementation, the key building blocks are control modules for device-level behavior, equipment modules and units for grouped functions, and parameterized equipment phases that follow a standard state machine. A batch manager or recipe executor connects recipes to phases through allocation, commands, parameters, and reports. Applying these concepts consistently produces reusable, flexible, and maintainable batch control, along with the traceable records that regulated industries need.

**Related Topics**

- ISA-88 Part 2 data structures and recipe data modeling
- Recipe management systems: versioning, approval workflows, and electronic signatures
- PhaseManager and vendor-specific equipment phase implementations
- Batch server software architecture and PLC-to-batch-server communication
- Allocation, arbitration, and scheduling of shared resources
- Clean-in-place (CIP) and sanitation as batch procedures
- Unit-level modes, states, and ISA-TR88.00.02 machine states
- ISA-95 and ISA-88 integration (MES, scheduling, B2MML, BatchML)
- Batch records, audit trails, and 21 CFR Part 11 and Annex 11 considerations
- Process safety integration with batch control (IEC 61511, interlocks, emergency shutdown)
- Batch analytics: golden batch comparison, yield, and deviation analysis