## Discrete, Continuous, Batch, and Hybrid Processes


### Purpose and Scope

Industrial production is commonly classified by how material and product move through the plant and how the process is controlled. The four principal categories are **discrete**, **continuous**, **batch**, and **hybrid**. The classification influences the choice of control platform, programming approach, I/O types, standards, data models, and validation requirements.

- **Discrete process:** Produces distinct, countable items (units) through a sequence of operations. The product can be individually identified, counted, and tracked.
- **Continuous process:** Material flows without interruption through the process. Product is measured by quantity or rate (flow, volume, mass), not by count, and operating conditions are maintained near steady state.
- **Batch process:** A finite quantity of material is processed as a whole through an ordered sequence of steps (a recipe) using defined equipment, producing a quantity of product called a batch.
- **Hybrid process:** Combines two or more of the above, for example a batch or continuous process whose output is packaged by a discrete line.

A **Programmable Logic Controller (PLC)** is used in all four, but the control strategy differs. Discrete control emphasizes logic, sequencing, and motion; continuous control emphasizes analog signals and feedback loops; batch control emphasizes recipes, phases, and state management.

### Classification Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" role="img" aria-labelledby="cls-title">
<title id="cls-title">Process Types and Their Control Emphasis (svg_diagram)</title>
<rect width="820" height="420" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Process Types and Their Control Emphasis (svg_diagram)</text>
<rect x="20" y="50" width="185" height="200" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="112" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Discrete</text>
<text x="112" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Countable units</text>
<text x="112" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Logic and sequencing</text>
<text x="112" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Motion, robotics</text>
<text x="112" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Mostly digital I/O</text>
<text x="112" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Metric: units/hour</text>
<text x="112" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#333333">Assembly, packaging</text>
<rect x="215" y="50" width="185" height="200" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="307" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Continuous</text>
<text x="307" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Uninterrupted flow</text>
<text x="307" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">PID and regulatory control</text>
<text x="307" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Steady-state operation</text>
<text x="307" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Mostly analog I/O</text>
<text x="307" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Metric: throughput, yield</text>
<text x="307" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#333333">Refining, power, water</text>
<rect x="410" y="50" width="185" height="200" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="502" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Batch</text>
<text x="502" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Finite quantity per run</text>
<text x="502" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Recipes, phases, states</text>
<text x="502" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Flexible equipment use</text>
<text x="502" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Genealogy and traceability</text>
<text x="502" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Metric: batch cycle time</text>
<text x="502" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#333333">Pharma, food, specialty chem</text>
<rect x="605" y="50" width="195" height="200" rx="6" fill="#ffe082" stroke="#e65100" stroke-width="1.5" />
<text x="702" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Hybrid</text>
<text x="702" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Combination of types</text>
<text x="702" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Process plus packaging</text>
<text x="702" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Mixed control strategies</text>
<text x="702" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Integration across areas</text>
<text x="702" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Metric: OEE plus yield</text>
<text x="702" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#333333">Beverage, cement, food</text>
<rect x="20" y="272" width="780" height="120" rx="6" fill="#eceff1" stroke="#455a64" stroke-width="1.5" />
<text x="410" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Typical PLC Programming Emphasis</text>
<text x="410" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Discrete: Ladder Diagram, Structured Text, state machines, motion function blocks</text>
<text x="410" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Continuous: Function Block Diagram, PID blocks, analog scaling, cascade and ratio control</text>
<text x="410" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Batch: Sequential Function Chart, Structured Text, phase and state-model libraries</text>
<text x="410" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Hybrid: a combination, coordinated through interfaces and standard state models</text>
</svg>

### Discrete Processes

#### Definition

A discrete process manufactures individual, distinguishable units. Each unit can be counted, identified (by serial number, barcode, or RFID), and moved between stations. Operations are typically event-driven: a part arrives, a sensor trips, an action follows.

#### Characteristics

- Product is measured in **units** (parts per minute, units per shift).
- Control is dominated by **Boolean logic, timers, counters, and sequences**.
- I/O is mostly **digital** (proximity sensors, limit switches, solenoids, contactors) with some analog (position, force, vision results).
- **Motion control** (servos, steppers, robots) is common.
- Cycle times can be very short (milliseconds to seconds), so **scan time** and **interrupt tasks** matter.
- Line balancing, buffering, and changeover are key operational concerns.

#### Typical Industries and Examples

| Industry | Examples |
| --- | --- |
| Automotive | Body welding, assembly lines, engine test |
| Electronics | Pick-and-place, board inspection |
| Packaging | Cartoning, labeling, case packing, palletizing |
| Machinery | Machine tools, injection molding, stamping presses |
| Logistics | Conveyors, sorters, automated storage and retrieval systems |

#### PLC Control Approach

Discrete control is typically implemented as **state machines** with interlocks. A standard machine-state model such as **PackML** (ISA-TR88.00.02) is commonly used so that machines expose consistent states (Idle, Starting, Execute, Held, Stopped, Aborted, and others) to supervisory systems.

**Example:** A simple sequential station using a state variable in Structured Text:

```st
PROGRAM DiscreteStation
VAR
    State        : INT := 0;       // 0=Idle, 10=Clamp, 20=Drill, 30=Retract, 40=Release
    StartCmd     : BOOL;
    PartPresent  : BOOL;
    ClampClosed  : BOOL;
    DrillDown    : BOOL;
    DrillUp      : BOOL;
    ClampOut     : BOOL;
    DrillOut     : BOOL;
    DrillMotor   : BOOL;
    PartsDone    : DINT;
    DrillTimer   : TON;
    EStopOK      : BOOL;
END_VAR

IF NOT EStopOK THEN
    State := 0;
END_IF;

CASE State OF
    0:  // Idle
        ClampOut := FALSE; DrillOut := FALSE; DrillMotor := FALSE;
        IF StartCmd AND PartPresent AND EStopOK THEN
            State := 10;
        END_IF;

    10: // Clamp part
        ClampOut := TRUE;
        IF ClampClosed THEN
            State := 20;
        END_IF;

    20: // Drill down for a fixed time
        DrillMotor := TRUE;
        DrillOut := TRUE;
        DrillTimer(IN := DrillDown, PT := T#2s);
        IF DrillTimer.Q THEN
            State := 30;
        END_IF;

    30: // Retract drill
        DrillOut := FALSE;
        DrillTimer(IN := FALSE, PT := T#2s);
        IF DrillUp THEN
            DrillMotor := FALSE;
            State := 40;
        END_IF;

    40: // Release and count
        ClampOut := FALSE;
        PartsDone := PartsDone + 1;
        State := 0;
END_CASE;
END_PROGRAM
```

**Output**

```plaintext
State 0  -> StartCmd and PartPresent: move to 10
State 10 -> Clamp closed: move to 20
State 20 -> Drill held down for 2 s: move to 30
State 30 -> Drill up: motor off, move to 40
State 40 -> Clamp released, PartsDone + 1, return to 0
```

This is a simplified illustration. A production design would add fault states, timeouts for each step, manual and automatic modes, and a standard state model.

### Continuous Processes

#### Definition

In a continuous process, material flows through the plant without discrete interruption and is transformed while moving. The plant normally runs 24 hours a day, and shutdowns and startups are infrequent, costly, and sometimes hazardous.

#### Characteristics

- Product is measured by **rate and quantity** (liters per minute, tonnes per day), and quality by composition, temperature, pressure, or density.
- Control is dominated by **regulatory feedback loops** (PID), **ratio**, **cascade**, **feedforward**, and **override** schemes.
- I/O is mostly **analog** (4–20 mA, RTD, thermocouple, HART-enabled instruments).
- Dynamics involve **dead time, lags, and interactions** between loops.
- High availability matters; redundancy, online modification, and smooth bumpless transfer are common requirements.
- Safety is usually handled by an independent **safety instrumented system (SIS)** designed under **IEC 61511**.

#### Typical Industries and Examples

| Industry | Examples |
| --- | --- |
| Oil and gas | Crude distillation, pipelines, compressor stations |
| Chemicals | Reactors, distillation columns, polymer lines |
| Power | Boiler control, turbine auxiliaries |
| Water and wastewater | Treatment trains, pressure and flow control |
| Pulp and paper | Digesters, paper machines |
| Cement and minerals | Kilns, grinding circuits |

#### Control Fundamentals

A continuous loop compares a measured **process variable (PV)** with a **setpoint (SP)** and adjusts a **control variable (CV)** (the controller output).

The error is:

$$e(t) = SP(t) - PV(t)$$

The ideal continuous PID law is:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $K_p$, $K_i$, and $K_d$ are the proportional, integral, and derivative gains. In a PLC, this is implemented in discrete time with sample time $T_s$:

$$u(k) = K_p\,e(k) + K_i\,T_s\sum_{j=0}^{k} e(j) + K_d\,\frac{e(k)-e(k-1)}{T_s}$$

Implementation details (anti-windup, derivative filtering, setpoint weighting, and units of gain, such as proportional band versus gain, or repeats per minute versus integral time) vary by vendor and function block.

**Analog scaling** converts raw counts to engineering units. For a 4–20 mA input mapped to a raw range of 0 to 27648 (a common range on some platforms; confirm the value for the specific module):

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})}\,(EU_{max} - EU_{min})$$

**Example:** A level transmitter spans 0 to 5 m. A raw value of 13824 with a raw range of 0 to 27648 gives:

$$EU = 0 + \frac{13824 - 0}{27648 - 0}\,(5 - 0) = 2.5\ m$$

#### Common Control Structures

```mermaid
flowchart LR
    SP["Setpoint (SP)"] --> SUM(("Σ"))
    SUM -->|"Error e"| PID["PID Controller"]
    PID -->|"Output u"| ACT["Final Control Element (valve, VFD)"]
    ACT --> PROC["Process"]
    PROC --> SENS["Sensor / Transmitter"]
    SENS -->|"PV"| SUM
```

| Strategy | Purpose |
| --- | --- |
| **Cascade** | An outer (master) loop sets the setpoint of an inner (slave) loop for faster disturbance rejection |
| **Ratio** | Maintains a defined ratio between two flows |
| **Feedforward** | Compensates for a measured disturbance before it affects the PV |
| **Override / selector** | Protects a constraint (for example, limiting pressure) |
| **Split range** | One controller output drives two or more final elements over different ranges |

**Example:** A PID loop in Structured Text using a function block. The block name and parameters below are illustrative, since PID function blocks differ by vendor:

```st
PROGRAM TankLevelControl
VAR
    LevelRaw     : INT;           // Raw analog input
    LevelPV      : REAL;          // Scaled level in meters
    LevelSP      : REAL := 2.5;   // Setpoint in meters
    ValveCmd     : REAL;          // 0.0 to 100.0 percent
    AutoMode     : BOOL := TRUE;
    ManualOut    : REAL := 0.0;
    LevelPID     : PID_VENDOR_FB; // Placeholder: use the vendor's PID block
END_VAR

// Scale raw counts (0..27648) to 0..5 m
LevelPV := INT_TO_REAL(LevelRaw) / 27648.0 * 5.0;

// Call the controller. Parameter names differ between platforms.
LevelPID(
    PV      := LevelPV,
    SP      := LevelSP,
    Auto    := AutoMode,
    ManOut  := ManualOut,
    Kp      := 2.0,
    Ti      := T#30s,
    Td      := T#0s,
    OutMin  := 0.0,
    OutMax  := 100.0,
    Out     => ValveCmd
);
END_PROGRAM
```

> The function block `PID_VENDOR_FB` is a placeholder. Refer to the controller manufacturer's PID or the PLCopen-aligned library for the actual interface, tuning units, and anti-windup behavior.

**Output**

```plaintext
Level = 2.0 m, SP = 2.5 m -> error = +0.5 m -> controller output increases
Level = 2.5 m             -> error near 0   -> output settles near steady value
```

#### Continuous Process Safety

Basic process control and safety functions should be separated. Safety functions (high-high level trips, emergency shutdown) are typically implemented in a SIS with certified logic solvers and independent sensors, designed under IEC 61511 and, for the logic solver hardware, often IEC 61508. [Inference: In practice the degree of separation is determined by the plant's hazard and risk assessment.]

### Batch Processes

#### Definition

A batch process produces a **defined quantity of material** by subjecting input materials to an ordered set of processing activities over a finite time using one or more pieces of equipment. The same equipment can often produce different products by running different recipes.

#### Characteristics

- Production is organized into **batches**, each with a unique identifier.
- Behavior is driven by **recipes** (formulas plus procedures).
- Control combines **sequential logic** (steps, phases) with **regulatory control** (temperature and level loops during a phase).
- **Traceability** (genealogy) and **electronic records** are often mandatory, especially in regulated industries such as pharmaceuticals (for example, FDA 21 CFR Part 11 and EU GMP Annex 11).
- Equipment is shared and scheduled; cleaning (CIP/SIP) and changeovers matter.
- Exception handling (hold, restart, abort) is an important design topic.

#### Typical Industries and Examples

| Industry | Examples |
| --- | --- |
| Pharmaceutical and biotech | Fermentation, granulation, formulation |
| Food and beverage | Brewing, dairy, sauces, confectionery |
| Specialty chemicals | Paints, adhesives, resins |
| Cosmetics and consumer goods | Mixing, blending, filling preparation |

#### The ISA-88 (IEC 61512) Batch Standard

**ISA-88** defines models and terminology for batch control. It separates **recipes** (what to make) from **equipment** (what makes it), which allows the same equipment to run many recipes without reprogramming.

**Procedural control model (recipe hierarchy):**

```mermaid
flowchart TD
    P["Procedure"] --> UP["Unit Procedure"]
    UP --> OP["Operation"]
    OP --> PH["Phase"]
```

**Physical model (equipment hierarchy):**

```mermaid
flowchart TD
    E["Enterprise"] --> S["Site"]
    S --> A["Area"]
    A --> PC["Process Cell"]
    PC --> U["Unit"]
    U --> EM["Equipment Module"]
    EM --> CM["Control Module"]
```

**Recipe types:**

| Recipe Type | Description |
| --- | --- |
| **General recipe** | Enterprise-level, equipment-independent description of the process |
| **Site recipe** | Adapted to a specific site's capabilities |
| **Master recipe** | Equipment-specific; the basis for running batches in a process cell |
| **Control recipe** | A copy of the master recipe used to manage one specific batch |

A **recipe** contains a header, formula (parameters such as quantities and setpoints), equipment requirements, and procedure (the ordered steps).

#### Phase State Model

ISA-88 Part 1 (and the related ISA-88 state concepts used by many batch engines) describe phases that follow a state model with states such as Idle, Running, Complete, Pausing, Paused, Holding, Held, Restarting, Stopping, Stopped, Aborting, and Aborted. Exact state sets and naming differ by implementation and product.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Done
    Running --> Holding: Hold
    Holding --> Held
    Held --> Restarting: Restart
    Restarting --> Running
    Running --> Stopping: Stop
    Stopping --> Stopped
    Running --> Aborting: Abort
    Holding --> Aborting: Abort
    Held --> Aborting: Abort
    Aborting --> Aborted
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

#### Batch Execution Flow

```mermaid
sequenceDiagram
    participant MES as MES / Batch Manager
    participant PLC as PLC (Unit and Phase Logic)
    participant EQ as Equipment
    MES->>PLC: Load control recipe (batch ID, parameters)
    MES->>PLC: Start phase ADD_WATER (target 500 L)
    PLC->>EQ: Open inlet valve, run flow control
    EQ-->>PLC: Flow totalizer reading
    PLC-->>MES: Phase complete, actual quantity
    MES->>PLC: Start phase HEAT (target 80 C, hold 20 min)
    PLC->>EQ: Steam valve under temperature PID
    EQ-->>PLC: Temperature feedback
    PLC-->>MES: Phase complete, actuals logged
```

#### Example: Batch Phase in Structured Text

The following is a simplified illustration of a phase that adds a target quantity of an ingredient using a state model. It is not a complete ISA-88 phase implementation.

```st
PROGRAM AddWaterPhase
VAR
    // Commands from batch manager (Level 3)
    Cmd_Start      : BOOL;
    Cmd_Hold       : BOOL;
    Cmd_Abort      : BOOL;
    Cmd_Reset      : BOOL;
    // Parameters from recipe
    Param_Target_L : REAL;     // Target volume in liters
    // Reports to batch manager
    Rpt_Actual_L   : REAL;
    PhaseState     : INT := 0; // 0=Idle,1=Running,2=Held,3=Complete,4=Aborted
    // Process I/O
    FlowTotal_L    : REAL;     // Totalizer reading from flow meter
    InletValve     : BOOL;
    EStopOK        : BOOL;
    StartTotal_L   : REAL;
END_VAR

IF Cmd_Abort OR NOT EStopOK THEN
    InletValve := FALSE;
    PhaseState := 4;
END_IF;

CASE PhaseState OF
    0: // Idle
        InletValve := FALSE;
        IF Cmd_Start AND Param_Target_L > 0.0 THEN
            StartTotal_L := FlowTotal_L;
            PhaseState   := 1;
        END_IF;

    1: // Running
        InletValve   := TRUE;
        Rpt_Actual_L := FlowTotal_L - StartTotal_L;
        IF Cmd_Hold THEN
            InletValve := FALSE;
            PhaseState := 2;
        ELSIF Rpt_Actual_L >= Param_Target_L THEN
            InletValve := FALSE;
            PhaseState := 3;
        END_IF;

    2: // Held
        InletValve := FALSE;
        IF NOT Cmd_Hold THEN
            PhaseState := 1;
        END_IF;

    3, 4: // Complete or Aborted
        InletValve := FALSE;
        IF Cmd_Reset THEN
            PhaseState := 0;
        END_IF;
END_CASE;
END_PROGRAM
```

**Output**

```plaintext
Recipe target: 500 L
Phase running: valve open, actual climbs 0 -> 500 L
At 500 L: valve closes, phase = Complete, actual reported to batch manager
If Hold: valve closes, quantity preserved, resumes when Hold is released
```

A real implementation typically also includes in-flight (anticipation) compensation for valve closing delay, a flow-rate or no-flow timeout, tolerance checks, and electronic batch record entries.

#### Batch Data, Traceability, and Validation

- **Batch record:** Events, parameters, operator actions, alarms, and material lots linked to each batch ID
- **Genealogy:** Forward and backward tracing of material lots
- **Audit trail:** Who changed what and when, important under regulated frameworks
- **Validation (for example, GAMP 5-style approaches):** Documented evidence that systems perform as intended [Inference: Specific validation requirements depend on the industry, region, and the regulator's expectations.]

### Hybrid Processes

#### Definition

A hybrid process combines characteristics of discrete, continuous, and batch operations within one facility or product flow. Many real plants are hybrid. The term is used loosely, so context matters.

#### Common Hybrid Patterns

| Pattern | Description | Example |
| --- | --- | --- |
| **Batch plus discrete** | A batch process feeds a discrete packaging line | Batch brewing, then bottling and palletizing |
| **Continuous plus discrete** | A continuous process feeds discrete output | Continuous extrusion cut into units; cement kiln with bagging |
| **Continuous plus batch** | Continuous upstream, batch downstream or vice versa | Continuous polymerization followed by batch compounding |
| **Semi-continuous** | Operation that alternates between continuous run and periodic cycles | Filtration cycles, pressure-swing adsorption |

```mermaid
flowchart LR
    RM["Raw Materials"] --> B["Batch Area: Mixing and Cooking"]
    B --> BUF["Buffer Tank"]
    BUF --> C["Continuous Area: Pasteurization (PID control)"]
    C --> F["Discrete Area: Filling and Capping"]
    F --> PK["Discrete Area: Case Packing and Palletizing"]
    PK --> WH["Warehouse"]
```

#### Design Challenges in Hybrid Plants

- **Interface between areas:** Buffer tanks, accumulation conveyors, and surge capacity decouple batch or continuous output from discrete line rates.
- **Different control philosophies in one plant:** Discrete areas use machine state models (PackML); batch areas use ISA-88 phases; continuous areas use regulatory loops. A unified supervisory layer (SCADA/MES) is needed.
- **Platform choice:** A PLC or PAC can cover all areas in some plants, while other plants combine PLCs with a DCS for process areas.
- **Data consistency:** Batch IDs and lot numbers must carry through discrete packaging for traceability.
- **Scheduling coupling:** Batch size, filler speed, and changeover sequence must be coordinated.

**Example:** A buffer tank between a batch cooker and a continuous filler can be sized from a simple mass balance. The level change is:

$$\frac{dV}{dt} = Q_{in}(t) - Q_{out}(t)$$

If a batch cooker discharges $Q_{in} = 600\ L/min$ for 10 minutes and the filler draws a constant $Q_{out} = 200\ L/min$ continuously, the volume accumulated at the end of the discharge is:

$$\Delta V = (600 - 200)\times 10 = 4000\ L$$

The tank must provide at least this much free capacity (plus a design margin) to avoid overflow. The filler can then continue running from stored volume while the next batch is prepared.

### Comparison Table

| Attribute | Discrete | Continuous | Batch | Hybrid |
| --- | --- | --- | --- | --- |
| **Product form** | Countable units | Fluid, powder, or sheet flow | Quantity per batch | Mixed |
| **Operation** | Event-driven cycles | Steady, uninterrupted | Recipe-driven sequences | Mixed |
| **Main control** | Logic, sequencing, motion | Regulatory loops (PID) | Recipes, phases, state models | Combined |
| **Dominant I/O** | Digital | Analog | Digital and analog | Both |
| **Typical standard or model** | PackML, IEC 61131-3 | IEC 61131-3, ISA-5.1 (P&ID symbols), IEC 61511 for safety | ISA-88 (IEC 61512), 21 CFR Part 11 where applicable | All applicable |
| **Typical platform** | PLC, PAC | DCS, PLC, PAC | PLC with batch software, DCS with batch | Mixed PLC/DCS with SCADA/MES |
| **Key metrics** | Throughput, OEE, cycle time | Yield, stability, energy use, quality variability | Cycle time, yield, right-first-time, batch compliance | OEE, yield, schedule adherence |
| **Changeover** | Tooling, format, program | Rare; grade transitions | Recipe change, cleaning | Between and within areas |
| **Flexibility** | Moderate | Low (dedicated) | High | Varies |
| **Traceability need** | Serial and lot per unit | Lot or time-based | Batch genealogy | Batch-to-unit linkage |
| **Failure impact** | Stops a machine or line | Possible upset or hazardous condition | Possible lost batch | Depends on interface |

These are general tendencies. Real plants often deviate.

### Mapping to the Automation Hierarchy

Process type affects which functions sit at each level, though the hierarchy itself is the same.

| Level | Discrete Emphasis | Continuous Emphasis | Batch Emphasis |
| --- | --- | --- | --- |
| **Level 0** | Proximity sensors, solenoids, servos | Transmitters, control valves, analyzers | Valves, load cells, flow meters, agitators |
| **Level 1** | PLC logic, motion, safety | PID loops, interlocks | Unit and phase logic, equipment modules |
| **Level 2** | HMI, machine states, alarms | Operator displays, trends, alarm management | Batch visualization, manual operations |
| **Level 3** | MES: work orders, OEE, track and trace | Historian, advanced process control, LIMS | Batch management, electronic batch records |
| **Level 4** | Order and capacity planning | Production planning, supply chain | Campaign planning, material availability |

### Selecting a Control Approach

```mermaid
flowchart TD
    A["Identify the product and flow"] --> B{"Countable individual units?"}
    B -- "Yes" --> C["Discrete: PLC logic, state machines, motion"]
    B -- "No" --> D{"Finite quantity processed per recipe?"}
    D -- "Yes" --> E["Batch: ISA-88 recipes, phases, and equipment model"]
    D -- "No" --> F["Continuous: regulatory control, high availability, SIS"]
    C --> G{"Other process types in the same plant?"}
    E --> G
    F --> G
    G -- "Yes" --> H["Hybrid: define interfaces, buffers, and common data model"]
    G -- "No" --> I["Single-type design"]
```

Additional considerations:

1. **Scale and I/O count**: Machine-level systems favor PLCs; plant-wide continuous or batch systems may favor DCS or a large PLC/PAC architecture with SCADA.
2. **Availability**: Continuous processes commonly require redundancy and online changes.
3. **Regulatory requirements**: Batch in regulated industries needs audit trails, electronic records, and validation.
4. **Flexibility**: Batch plants benefit from recipe-driven, equipment-independent programming.
5. **Safety**: Hazardous continuous and batch processes need a SIS and layer-of-protection analysis; machine-level discrete automation uses machine-safety standards such as ISO 13849-1 and IEC 62061.
6. **Integration**: Hybrid plants need common data models (ISA-95 for operations data, OPC UA for connectivity).

### Common Pitfalls

- Treating a batch process as a sequence of fixed code, which makes every recipe change a programming change; separating recipe data from equipment logic avoids this.
- Applying discrete-style on/off logic to a loop that needs analog feedback control, producing oscillation or poor quality.
- Ignoring the dynamics of a continuous process (dead time, lag) when tuning loops, leading to instability.
- Omitting hold, restart, and abort handling in batch phases.
- Losing batch or lot identity at the boundary between the process area and the packaging line.
- Under-sizing buffers between areas with different production rates.
- Placing safety functions in basic control logic only.
- Assuming one classification fits the entire plant, when different areas may be different types.
- Not defining who owns master data (recipes, materials, equipment) across the PLC, batch system, and MES.

**Key Points**

- **Discrete** processes make countable units and emphasize logic, sequencing, and motion; **continuous** processes handle uninterrupted flows and emphasize analog signals and PID loops; **batch** processes make finite quantities by recipe and emphasize phases, state models, and traceability; **hybrid** processes combine these.
- PLCs serve all four types, but the programming style differs: state machines for discrete, PID and analog scaling for continuous, ISA-88 phases and recipes for batch.
- ISA-88 (IEC 61512) separates recipe from equipment, enabling flexible, reusable batch control; PackML provides a common machine state model for discrete machines.
- Hybrid plants require deliberate interface design: buffers, common identifiers, and a coordinated supervisory and MES layer.
- Safety (IEC 61511 for process industries, ISO 13849-1 and IEC 62061 for machinery) and regulatory validation requirements depend on the process type and industry.

**Conclusion**

Classifying a production system as discrete, continuous, batch, or hybrid determines how it is controlled, which standards apply, what data must be captured, and which platforms are most suitable. A PLC is the common building block across all of them, but its program structure changes: logic and motion for discrete machines, regulatory loops for continuous plants, and recipe-driven phase logic for batch operations. Most real facilities are hybrids, so the central engineering task is often not choosing a single category but defining clean interfaces, shared data models, and consistent safety and traceability practices where the categories meet.

**Related Topics**

- ISA-88 batch control: physical and procedural models
- PackML machine state model
- PID control, tuning, and advanced regulatory strategies
- Analog signal conditioning and scaling
- Sequential Function Chart and state machine design
- Alarm management (ISA-18.2)
- Safety instrumented systems (IEC 61511) and machine safety (ISO 13849-1)
- MES, electronic batch records, and 21 CFR Part 11
- ISA-95 integration of batch and discrete data
- Recipe management and changeover design
- Process simulation and virtual commissioning