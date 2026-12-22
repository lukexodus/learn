## Discrete, Process, Batch, and Hybrid Manufacturing


### Overview

Manufacturing and production operations are commonly classified by the nature of the product, the way material flows through the plant, and the way the product is counted. The four classes covered here are **discrete**, **continuous process**, **batch**, and **hybrid** manufacturing. The class of production determines the control strategy, the I/O mix, the choice of controller (PLC, DCS, or a combination), the communication protocols that dominate, the safety and regulatory regime, and the data model used by higher-level systems such as MES and historians.

The classification is a spectrum rather than a set of strict categories. Most real plants combine elements of several classes.

| Class | Product Nature | Counted As | Typical Industries |
| --- | --- | --- | --- |
| Discrete | Distinct, countable units | Pieces, units | Automotive, electronics, machinery, packaging, aerospace |
| Continuous process | Undifferentiated material flowing without interruption | Mass, volume, flow rate | Oil and gas, refining, power generation, water treatment, bulk chemicals |
| Batch | Finite quantity of material produced by a defined sequence | Batch lots (kg, L) | Pharmaceuticals, specialty chemicals, food and beverage, cosmetics |
| Hybrid | Combination of the above within one plant | Mixed | Beverage bottling, food processing and packaging, steel (casting and rolling), consumer goods |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-label="Manufacturing classification spectrum">
<title>Manufacturing Classification Spectrum (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#888888">Manufacturing Classification Spectrum (svg_diagram)</text>
<text x="450" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#888888">From countable units to uninterrupted material flow</text>
<rect x="20" y="80" width="190" height="90" rx="6" fill="#E8F1FB" stroke="#2B5C9A" stroke-width="1.5" />
<text x="115" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Discrete</text>
<text x="115" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Units, BOM, routing</text>
<text x="115" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC, motion, robots</text>
<rect x="250" y="80" width="190" height="90" rx="6" fill="#FFF4D6" stroke="#B8860B" stroke-width="1.5" />
<text x="345" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Batch</text>
<text x="345" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Recipes, phases, lots</text>
<text x="345" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DCS or PLC + batch engine</text>
<rect x="480" y="80" width="190" height="90" rx="6" fill="#E6F4EA" stroke="#2E7D32" stroke-width="1.5" />
<text x="575" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Continuous Process</text>
<text x="575" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Flow, PID, steady state</text>
<text x="575" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DCS, SIS, HART/APL</text>
<rect x="710" y="80" width="170" height="90" rx="6" fill="#F3E8FB" stroke="#7B3FA0" stroke-width="1.5" />
<text x="795" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Hybrid</text>
<text x="795" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Process + discrete</text>
<text x="795" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Integrated PLC/DCS</text>
<line x1="40" y1="215" x2="860" y2="215" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<text x="40" y="245" font-family="Arial, sans-serif" font-size="12" fill="#888888">Countable, individually tracked</text>
<text x="860" y="245" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#888888">Bulk, flow-based, tracked by quantity</text>
<text x="450" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#888888">Hybrid plants combine elements from several classes</text>
</svg>

### Discrete Manufacturing

#### Definition and Characteristics

Discrete manufacturing produces distinct items that can be counted, serialized, and often disassembled. Production is organized around a **bill of materials (BOM)** and a **routing** (sequence of operations through work centers). Each unit may be tracked individually through serial numbers or lot codes.

| Attribute | Discrete Manufacturing |
| --- | --- |
| Product | Distinct units (cars, phones, appliances, machines) |
| Process nature | Assembly, machining, forming, welding, packaging, and testing |
| Material flow | Parts move through stations; work-in-process (WIP) is countable |
| Production model | Make-to-stock, make-to-order, engineer-to-order, mixed-model assembly |
| Control focus | Sequencing, interlocks, positioning, timing, motion, vision, robotics |
| Throughput metric | Units per hour, cycle time, takt time |
| Quality focus | Dimensional tolerances, defect counts, traceability to part/serial |

#### Control Characteristics

Discrete control is dominated by **event-driven, logic-based control**: inputs (sensors, pushbuttons, vision results) trigger outputs (valves, motors, robots, conveyors) in sequences with strict timing.

- **Controllers**: PLCs and PACs, motion controllers, CNC controllers, robot controllers.
- **Languages**: IEC 61131-3 Ladder Diagram, Structured Text, Function Block Diagram, Sequential Function Chart; also PLCopen Motion function blocks.
- **I/O profile**: predominantly digital I/O (proximity sensors, photoeyes, limit switches, solenoid valves, contactors) plus servo/encoder interfaces and some analog.
- **Scan behavior**: cyclic scan; typical program scan times range from sub-millisecond to tens of milliseconds [vendor- and program-dependent].
- **Networks**: PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK, CC-Link IE, IO-Link, AS-Interface, CANopen, and safety protocols (PROFIsafe, CIP Safety, FSoE).

#### Key Performance Metrics

**Takt time** is the maximum time allowed to produce one unit in order to meet customer demand:

$$T_{takt} = \frac{T_{available}}{D_{customer}}$$

**Example**

A line runs two 7.5-hour shifts with 1 hour total breaks (net available time $= 14\ \text{h}$ $= 50{,}400\ \text{s}$). Customer demand is 700 units per day:

$$T_{takt} = \frac{50{,}400}{700} = 72\ \text{s per unit}$$

**Overall Equipment Effectiveness (OEE)**:

$$OEE = A \times P \times Q$$

where $A$ is Availability (run time / planned production time), $P$ is Performance (actual rate / ideal rate), and $Q$ is Quality (good count / total count).

**Example**: $A = 0.90$, $P = 0.95$, $Q = 0.98$:

$$OEE = 0.90 \times 0.95 \times 0.98 \approx 0.838\ (83.8\%)$$

**Throughput relationship (Little's Law)**, useful for WIP analysis in steady state:

$$L = \lambda W$$

where $L$ is average WIP, $\lambda$ is throughput, and $W$ is average cycle time (flow time).

#### Typical Discrete Line Architecture

A typical discrete line is divided into **cells** or **stations**, each with a local PLC or a controller covering several stations, connected via industrial Ethernet to a line controller, HMI, and MES.

```mermaid
flowchart LR
    RAW["Raw Parts Feed"] --> ST1["Station 1: Machining"]
    ST1 --> ST2["Station 2: Assembly"]
    ST2 --> ST3["Station 3: Vision Inspection"]
    ST3 --> ST4["Station 4: Test"]
    ST4 --> ST5["Station 5: Packaging"]
    ST5 --> OUT["Finished Goods"]
    ST3 -- "Reject" --> REJ["Reject Bin"]
    MES["MES: Work Orders, Genealogy"] -.-> ST1
    MES -.-> ST4
    MES -.-> ST5
```

#### Discrete Sequencing Example (IEC 61131-3 Structured Text)

The following is a simple station state machine that clamps a part, runs an operation, and releases it. It illustrates the event-driven, state-based pattern common in discrete control.

```pascal
TYPE E_StationState : (
    ST_IDLE := 0,
    ST_CLAMP := 10,
    ST_WORK := 20,
    ST_RELEASE := 30,
    ST_FAULT := 99
);
END_TYPE

FUNCTION_BLOCK FB_Station
VAR_INPUT
    bStart        : BOOL;   (* start request from line controller *)
    bPartPresent  : BOOL;   (* photoeye *)
    bClampedFb    : BOOL;   (* clamp closed sensor *)
    bUnclampedFb  : BOOL;   (* clamp open sensor *)
    bWorkDone     : BOOL;   (* operation complete *)
    bReset        : BOOL;
END_VAR
VAR_OUTPUT
    bClampCmd     : BOOL;
    bWorkCmd      : BOOL;
    bBusy         : BOOL;
    bDone         : BOOL;
END_VAR
VAR
    eState        : E_StationState := ST_IDLE;
    tonClamp      : TON;
    tonRelease    : TON;
END_VAR

CASE eState OF
    ST_IDLE:
        bClampCmd := FALSE; bWorkCmd := FALSE; bBusy := FALSE;
        IF bStart AND bPartPresent THEN
            bDone := FALSE;
            eState := ST_CLAMP;
        END_IF

    ST_CLAMP:
        bBusy := TRUE; bClampCmd := TRUE;
        tonClamp(IN := NOT bClampedFb, PT := T#2S);
        IF bClampedFb THEN
            eState := ST_WORK;
        ELSIF tonClamp.Q THEN
            eState := ST_FAULT;           (* clamp timeout *)
        END_IF

    ST_WORK:
        bWorkCmd := TRUE;
        IF bWorkDone THEN
            bWorkCmd := FALSE;
            eState := ST_RELEASE;
        END_IF

    ST_RELEASE:
        bClampCmd := FALSE;
        tonRelease(IN := NOT bUnclampedFb, PT := T#2S);
        IF bUnclampedFb THEN
            bBusy := FALSE; bDone := TRUE;
            eState := ST_IDLE;
        ELSIF tonRelease.Q THEN
            eState := ST_FAULT;
        END_IF

    ST_FAULT:
        bClampCmd := FALSE; bWorkCmd := FALSE; bBusy := FALSE;
        IF bReset THEN eState := ST_IDLE; END_IF
END_CASE
END_FUNCTION_BLOCK
```

**Key Points**

- Discrete manufacturing is unit-based, with BOM, routing, serialization, and genealogy.
- Control is event-driven and sequence-oriented, with heavy use of digital I/O, motion, robotics, and vision.
- Typical KPIs are OEE, takt time, cycle time, first-pass yield, and throughput.

### Continuous Process Manufacturing

#### Definition and Characteristics

Continuous process manufacturing handles materials (liquids, gases, powders, slurries) that flow without interruption through connected equipment, typically 24 hours a day with scheduled shutdowns for maintenance (turnarounds). Products are not individually countable and are specified by composition, purity, density, viscosity, temperature, or other properties.

| Attribute | Continuous Process |
| --- | --- |
| Product | Fungible bulk material (fuel, chemicals, electricity, treated water, paper, cement) |
| Process nature | Reaction, separation, heat transfer, distillation, mixing, compression |
| Material flow | Steady-state, through pipes, vessels, columns, and heat exchangers |
| Control focus | Regulatory control (PID loops), cascade, ratio, feedforward, advanced process control, safety instrumented systems |
| Throughput metric | Flow rate (kg/h, m³/h, bbl/day), yield, conversion |
| Quality focus | Product specification, composition, energy efficiency, emissions |

#### Control Characteristics

Process control is dominated by **continuous analog control** of variables such as temperature, pressure, level, and flow.

- **Controllers**: DCS (Distributed Control System) is the traditional platform; PLC/PAC-based systems are used in smaller or modular plants; SIS (Safety Instrumented System) logic solvers provide independent protection layers.
- **I/O profile**: predominantly analog (4–20 mA, HART, RTD, thermocouple) with discrete I/O for valves and motor starters, often over PROFIBUS PA, FOUNDATION Fieldbus H1, or Ethernet-APL.
- **Design standards and practices**: P&IDs, loop diagrams, cause-and-effect matrices, IEC 61511 (functional safety for process industries), ISA-5.1 (instrument symbols and identification).
- **Operator model**: operators supervise a running process from a control room through graphical displays, trends, and alarm management (ISA-18.2 / IEC 62682).

#### The PID Controller

The PID algorithm is the workhorse of continuous process control. In its ideal (ISA standard) form:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

where $e(t) = SP - PV$ is the error, $K_p$ the proportional gain, $T_i$ the integral time, and $T_d$ the derivative time. Implementations vary between vendors (parallel, series, and ISA forms; derivative filtering; setpoint weighting; anti-windup), so tuning parameters are not directly portable between platforms.

**Discrete-time form** (positional, sample period $T_s$):

$$u_k = K_p\left[e_k + \frac{T_s}{T_i}\sum_{j=0}^{k} e_j + \frac{T_d}{T_s}(e_k - e_{k-1})\right]$$

**Example (first-order process with dead time, Ziegler–Nichols open-loop reaction-curve estimates)**

For a process modeled as $G(s) = \dfrac{K e^{-\theta s}}{\tau s + 1}$ with $K = 2$, $\theta = 5\ \text{s}$, $\tau = 50\ \text{s}$, the classic PI tuning rules give approximately:

$$K_p = \frac{0.9\,\tau}{K\,\theta} = \frac{0.9 \times 50}{2 \times 5} = 4.5,\qquad T_i = 3.33\,\theta \approx 16.7\ \text{s}$$

These are starting values; Ziegler–Nichols tunings are known to be aggressive and are typically refined in practice.

#### Common Control Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| Single-loop PID | One PV, one manipulated variable | Flow, pressure, level |
| Cascade | Outer (primary) loop sets setpoint of an inner (secondary) loop | Reactor temperature via jacket temperature |
| Ratio | Maintain a ratio between two flows | Blending, combustion air/fuel |
| Feedforward | Compensates for measured disturbances | Boiler drum level (steam flow) |
| Override / selector | Select between competing controllers | Compressor surge and pressure limits |
| Split-range | One controller output drives multiple final elements | Heating/cooling valves |
| Model predictive control (MPC) | Optimizes multivariable moves over a prediction horizon | Distillation columns, refineries |

#### Process Control Loop Example: Level Control with Cascade to Flow

```mermaid
flowchart LR
    SP["Level Setpoint"] --> LIC["LIC: Level Controller (Primary)"]
    LT["LT: Level Transmitter"] --> LIC
    LIC --> FIC["FIC: Flow Controller (Secondary)"]
    FT["FT: Flow Transmitter"] --> FIC
    FIC --> FCV["FCV: Control Valve"]
    FCV --> TANK["Tank and Process"]
    TANK --> LT
    TANK --> FT
```

#### Protection Layers and Safety Instrumented Systems

Process plants apply **layers of protection**: basic process control system (BPCS), alarms and operator response, SIS, physical protection (relief valves), and emergency response. IEC 61511 requires that the BPCS and SIS be sufficiently independent. A **Safety Integrity Level (SIL)** is allocated to each safety instrumented function (SIF) based on a risk assessment such as LOPA.

| SIL | PFDavg (low demand mode) | Risk Reduction Factor |
| --- | --- | --- |
| SIL 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |
| SIL 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | 100 to 1000 |
| SIL 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | 1000 to 10,000 |
| SIL 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |

**Key Points**

- Continuous processes emphasize stability, regulatory control, and safety over unit tracking.
- Analog instruments, HART, fieldbus, and Ethernet-APL are common field-level technologies.
- DCS platforms provide integrated engineering, redundancy, alarm management, and historian functions.

### Batch Manufacturing

#### Definition and Characteristics

Batch manufacturing produces a **finite quantity of material** by subjecting defined quantities of input materials to an ordered set of processing activities over a finite time using one or more pieces of equipment (ISA-88 definition, paraphrased). The same equipment can produce different products by following different **recipes**.

| Attribute | Batch Manufacturing |
| --- | --- |
| Product | Lots of a defined quantity (e.g., 5000 L of a formulation) |
| Process nature | Charge, mix, heat, react, hold, cool, transfer, discharge, clean |
| Material flow | Intermittent; vessels are filled, processed, emptied, and cleaned |
| Control focus | Recipe management, sequencing, phase logic, equipment arbitration, traceability |
| Throughput metric | Batches per day, batch cycle time, yield per batch |
| Quality focus | Lot genealogy, batch records, compliance (GMP, 21 CFR Part 11, EU Annex 11), deviations |

#### ISA-88 (IEC 61512) Batch Control Standard

ISA-88 provides models and terminology that separate **what to make** (recipe) from **how equipment makes it** (equipment control). This separation allows the same recipe to be reused on different equipment and the same equipment to run many recipes.

**Physical Model (equipment hierarchy)**

| Level | Description | Example |
| --- | --- | --- |
| Enterprise | Business entity | Corporation |
| Site | Physical, geographical location | Plant |
| Area | Group of process cells | Formulation area |
| Process cell | Logical grouping of units producing one or more batches | Reactor train |
| Unit | Major processing equipment that holds one batch at a time | Reactor R-101 |
| Equipment module | Functional group performing a finite activity | Dosing module, agitator module |
| Control module | Lowest-level group of devices acting as a single entity | Valve with limit switches, pump with feedback |

**Procedural Control Model (recipe hierarchy)**

| Level | Description | Example |
| --- | --- | --- |
| Procedure | Strategy for carrying out a batch | Make Product A |
| Unit procedure | Sequence of operations on a single unit | Reactor processing |
| Operation | Independent processing activity | Heat and hold |
| Phase | Smallest element of procedural control that accomplishes a process-oriented task | Add Water, Agitate, Heat to Setpoint |

**Recipe Types**

| Recipe Type | Description |
| --- | --- |
| General recipe | Enterprise-level, equipment- and site-independent |
| Site recipe | Specific to a site, accounting for local language, regulations, and capabilities |
| Master recipe | Equipment-class-specific; the basis for creating control recipes |
| Control recipe | Instance of a master recipe for a particular batch, with actual quantities and equipment assigned |

A master recipe consists of four elements: **header** (identification, version), **formula** (process inputs, parameters, outputs), **equipment requirements**, and the **procedure** itself.

```mermaid
flowchart TB
    subgraph PHYS["Physical Model"]
        E["Enterprise"] --> S["Site"] --> A["Area"] --> PC["Process Cell"] --> U["Unit"] --> EM["Equipment Module"] --> CM["Control Module"]
    end
    subgraph PROC["Procedural Model"]
        PR["Procedure"] --> UP["Unit Procedure"] --> OP["Operation"] --> PH["Phase"]
    end
    PH -- "Executed by" --> EM
    PH -- "Commands" --> CM
```

#### Phase State Model

ISA-88 Part 1 defines a **phase state model** (also commonly used through ISA-88 Part 5 and the related PackML-style state machines) governing how a phase responds to commands such as Start, Hold, Restart, Stop, and Abort. States include Idle, Running, Complete, Pausing/Paused, Holding/Held, Restarting, Stopping/Stopped, and Aborting/Aborted. Implementation names differ by vendor and platform.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Logic done
    Complete --> Idle: Reset
    Running --> Holding: Hold
    Holding --> Held: Hold actions done
    Held --> Restarting: Restart
    Restarting --> Running: Restart actions done
    Running --> Stopping: Stop
    Holding --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Stop actions done
    Stopped --> Idle: Reset
    Running --> Aborting: Abort
    Held --> Aborting: Abort
    Stopping --> Aborting: Abort
    Aborting --> Aborted: Abort actions done
    Aborted --> Idle: Reset
```

#### Batch Execution Architecture

A typical implementation divides work between:

- **Batch manager / batch execution engine** (recipe procedure interpreter, unit allocation, arbitration of shared resources).
- **Phase logic** in the controller (PLC or DCS) that directly manipulates equipment.
- **Recipe management and electronic batch record (EBR)** for versioning, approval, and compliance.
- **Historian** for batch-contextualized time-series data.
- **MES / LIMS / ERP** for material consumption, quality results, and scheduling.

Communication between the batch manager and the controller commonly uses OPC UA, vendor-specific interfaces, or protocol-native mechanisms. **OPC UA for Machinery** and the **PackML** state model are related companion approaches for packaging and machine-level state signaling [applicability varies by plant].

#### Batch Phase Example (Structured Text)

A simplified "Charge Material" phase in the equipment layer, controlled by a batch engine via command and status bits.

```pascal
FUNCTION_BLOCK FB_ChargePhase
VAR_INPUT
    iCmd         : INT;        (* 1=Start, 2=Hold, 3=Restart, 4=Stop, 5=Abort, 6=Reset *)
    rTargetKg    : REAL;       (* recipe parameter: target mass *)
    rToleranceKg : REAL;       (* recipe parameter: tolerance *)
    rWeightKg    : REAL;       (* load cell weight, net *)
END_VAR
VAR_OUTPUT
    iState       : INT;        (* 0=Idle, 1=Running, 2=Held, 3=Complete, 4=Aborted *)
    bValveOpen   : BOOL;
    rActualKg    : REAL;       (* reported to batch record *)
END_VAR
VAR
    rStartWeight : REAL;
END_VAR

CASE iState OF
    0: (* Idle *)
        bValveOpen := FALSE;
        IF iCmd = 1 THEN
            rStartWeight := rWeightKg;
            iState := 1;
        END_IF

    1: (* Running *)
        rActualKg := rWeightKg - rStartWeight;
        bValveOpen := TRUE;
        IF rActualKg >= (rTargetKg - rToleranceKg) THEN
            bValveOpen := FALSE;
            iState := 3;
        ELSIF iCmd = 2 THEN
            bValveOpen := FALSE;
            iState := 2;
        ELSIF iCmd = 5 THEN
            bValveOpen := FALSE;
            iState := 4;
        END_IF

    2: (* Held *)
        bValveOpen := FALSE;
        IF iCmd = 3 THEN iState := 1; END_IF
        IF iCmd = 5 THEN iState := 4; END_IF

    3: (* Complete *)
        IF iCmd = 6 THEN iState := 0; END_IF

    4: (* Aborted *)
        bValveOpen := FALSE;
        IF iCmd = 6 THEN iState := 0; END_IF
END_CASE
END_FUNCTION_BLOCK
```

In production, a charging phase also includes in-flight or overshoot compensation, flow-rate profiling, interlocks (for example, vessel level and agitator status), instrument-fault handling, and timeout logic.

#### Batch Yield and Mass Balance

Batch yield is a core performance and quality indicator:

$$Y = \frac{m_{product,actual}}{m_{product,theoretical}} \times 100\%$$

**Example**: a reaction theoretically produces 1000 kg of product, and 940 kg is recovered. Then $Y = 940 / 1000 = 94\%$.

Mass balance for a batch unit over the batch:

$$\sum m_{in} - \sum m_{out} = \Delta m_{accumulated} + m_{generated} - m_{consumed}$$

#### Batch Scheduling and Equipment Arbitration

Shared equipment (such as a common CIP skid or a transfer line) requires **arbitration**: only one unit at a time may use an exclusive resource. Batch engines implement resource requests, queues, and deadlock avoidance. Scheduling at Level 3 considers recipe duration, cleaning and changeover time, and campaign structures (grouping similar batches to reduce changeovers).

#### Regulatory and Data Integrity Considerations

Regulated batch industries (pharmaceutical, biotech, food) commonly need:

- Electronic batch records and e-signatures (21 CFR Part 11, EU Annex 11).
- Audit trails for recipe edits, parameter changes, and alarm acknowledgments.
- Validation lifecycle practices aligned with GAMP 5 and computerized system validation.
- Data integrity principles often summarized as **ALCOA+** (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, and available).

**Key Points**

- Batch separates recipe (product definition) from equipment control, per ISA-88 / IEC 61512.
- The controller executes phases; the batch engine sequences operations and manages recipes and arbitration.
- Traceability, lot genealogy, and regulatory compliance are central concerns.

### Hybrid Manufacturing

#### Definition and Characteristics

Hybrid manufacturing combines continuous, batch, and discrete elements in one plant or even one production line. A common pattern is that **bulk material is prepared by a batch or continuous process, and then converted into countable discrete units** (for example, filling and packaging). The boundary between process and discrete handling often appears at the filler, extruder, press, or packaging line.

| Industry | Process / Batch Portion | Discrete Portion |
| --- | --- | --- |
| Food and beverage | Mixing, cooking, pasteurizing, fermentation, CIP | Filling, capping, labeling, palletizing |
| Pharmaceuticals | Granulation, compounding, formulation | Tablet pressing, blister packing, serialization |
| Steel and metals | Melting, continuous casting (continuous/batch) | Cutting, rolling, bundling, shipping |
| Consumer goods | Formulation, blending | Bottling, case packing |
| Automotive paint shop | Paint mixing, circulation | Vehicle body handling, robots, ovens with conveyor sequencing |
| Plastics | Extrusion (continuous) | Injection molding, assembly (discrete) |
| Semiconductors | Wet chemistry, gas delivery (process) | Wafer handling, lithography (discrete) |

#### Control and Architecture Implications

Hybrid plants must reconcile the characteristics of different control domains:

| Concern | Discrete Side | Process / Batch Side | Hybrid Resolution |
| --- | --- | --- | --- |
| Controller | PLC / PAC | DCS | Integrated PAC/DCS platforms, or PLC + DCS with a well-defined interface |
| Engineering model | Machine-centric | Recipe/phase-centric (ISA-88) | Apply ISA-88 modularization to machines, often through PackML for packaging |
| Data model | Units, serials | Lots, batches | Unified lot-genealogy across process and packaging, usually through MES |
| Timing | ms-level determinism | Seconds to minutes | Zoned networks and appropriate QoS or TSN where needed |
| Alarm philosophy | Machine faults | Process alarms | Common alarm management policy (ISA-18.2) |
| Safety | Machine safety (ISO 13849, IEC 62061) | Process safety (IEC 61511) | Separate, documented safety lifecycles with shared interface points |

**PackML (ISA-TR88.00.02 / OMAC)** supplies a standard state model, modes, and tag naming for packaging machines so that machine-level behavior fits into batch and MES layers. PackML states include Idle, Starting, Execute, Completing, Complete, Resetting, Holding/Held, Unholding, Suspending/Suspended, Unsuspending, Stopping/Stopped, Aborting/Aborted, and Clearing.

```mermaid
flowchart LR
    subgraph PROCESS["Process / Batch Zone"]
        RM["Raw Material Receiving"] --> MIX["Batch Mixing and Cooking"]
        MIX --> PAST["Continuous Pasteurizer"]
        PAST --> BUF["Buffer Tank"]
    end
    subgraph DISCRETE["Discrete / Packaging Zone"]
        FILL["Filler (PackML)"] --> CAP["Capper"]
        CAP --> LAB["Labeler"]
        LAB --> CASE["Case Packer"]
        CASE --> PAL["Palletizer"]
    end
    BUF --> FILL
    MES["MES: Lot Genealogy, Scheduling, OEE"] -.-> MIX
    MES -.-> FILL
    MES -.-> PAL
    DCS["DCS or PAC: Process Control"] -.-> PROCESS
    PLC["PLCs: Machine Control"] -.-> DISCRETE
```

#### Interface Between Process and Discrete Zones

The **buffer tank** or intermediate accumulation is a typical decoupling point. It absorbs differences in rate between the (often continuous) upstream process and the (often start-stop) downstream packaging equipment. Control strategies at the interface include:

- **Level-based demand signaling**: the filler's demand modulates upstream flow or batch release.
- **Rate matching**: upstream line speed follows downstream consumption within allowed limits.
- **Changeover coordination**: a product change at the filler triggers CIP, line flush, and new recipe download upstream.
- **Genealogy linking**: a batch/lot ID from the process side is bound to the pallets and cases produced.

Buffer sizing from a simple material balance:

$$V_{buffer} \ge (Q_{in} - Q_{out,min})\, t_{downstream\ stop}$$

**Example**: upstream flow is 10 m³/h and the packaging line can stop for up to 15 minutes (0.25 h) with essentially zero draw (assuming $Q_{out,min} = 0$):

$$V_{buffer} \ge 10 \times 0.25 = 2.5\ \text{m}^3$$

This ignores operating level bands and safety margins, which would add to the required working volume.

### Comparative Summary

| Dimension | Discrete | Continuous Process | Batch | Hybrid |
| --- | --- | --- | --- | --- |
| Product measure | Units | Flow, mass, volume | Lots | Mixed |
| Variable type | Mostly digital, motion | Mostly analog | Analog + digital with sequencing | Both |
| Dominant platform | PLC / PAC / CNC / robot controller | DCS / SIS | DCS or PLC with batch engine | PAC/DCS integration, PLC + DCS |
| Governing standards (examples) | IEC 61131-3, PLCopen, ISO 13849, IEC 62061, PackML | ISA-5.1, IEC 61511, ISA-18.2, IEC 61131-3 | ISA-88 / IEC 61512, GAMP 5, 21 CFR Part 11 | ISA-88, ISA-95, PackML, IEC 62443 |
| Typical fieldbus / network | PROFINET, EtherNet/IP, EtherCAT, IO-Link | PROFIBUS PA, FF H1, HART, Ethernet-APL, Modbus | PROFINET, EtherNet/IP, OPC UA, HART | Combination, zoned |
| Operation mode | Cyclic, event-driven | Steady-state, 24/7 | Intermittent, recipe-driven | Combined |
| Key KPIs | OEE, takt, cycle time, first-pass yield | Throughput, yield, energy intensity, uptime | Batch cycle time, yield, right-first-time, deviations | OEE, yield, genealogy completeness |
| Tracking | Serial / lot / unit | Time-based, property-based | Batch ID, lot genealogy | Batch-to-unit traceability |
| Change handling | Retooling, program change | Grade transitions | Recipe changes, cleaning, changeover | Both |

### Relationship to ISA-95 and Industrial Network Design

ISA-95 (IEC 62264) defines the functional hierarchy and information exchange between enterprise and control systems. All four production classes map to the same levels, but the content of each level differs.

| ISA-95 Level | Discrete | Process / Batch |
| --- | --- | --- |
| Level 0 | Sensors, actuators, drives, robots | Transmitters, control valves, analyzers, motors |
| Level 1 | PLCs, motion controllers, CNC | DCS controllers, PLCs, SIS logic solvers |
| Level 2 | HMI, SCADA, line supervision | Operator workstations, alarm and trend servers |
| Level 3 | MES: dispatching, tracking, genealogy, OEE | Batch management, recipes, LIMS integration, historian |
| Level 4 | ERP: orders, materials, planning | ERP: orders, materials, planning |

Network design implications:

- **Discrete**: needs high determinism, short cycle times for motion and safety, and rapid I/O updates. Cell/area segmentation with industrial Ethernet rings or lines, and possibly TSN, is common.
- **Process**: needs high availability and redundancy (redundant controllers, networks, and power), long distances, and hazardous-area compatibility (intrinsic safety, Ethernet-APL).
- **Batch**: needs reliable transactional exchange between batch engine and controllers, strong data integrity, and secure integration with MES and quality systems.
- **Hybrid**: needs zoned architectures with firewalls and conduits between the process, packaging, and enterprise zones (IEC 62443 zone and conduit model), and clear ownership of time synchronization and naming conventions.

### Data Exchange and Contextualization Example

Contextualizing time-series data with batch and unit identifiers allows analysis by batch, product, or equipment. The following Python sketch illustrates a simple batch-context record joining process measurements with ISA-88 identifiers. It is illustrative only.

```python
from dataclasses import dataclass, asdict
from datetime import datetime, timezone
import json

@dataclass
class BatchContext:
    batch_id: str
    recipe: str
    unit: str
    phase: str

@dataclass
class Sample:
    tag: str
    value: float
    units: str
    ts: str
    ctx: BatchContext

ctx = BatchContext(batch_id="B-2026-001245", recipe="Syrup_A_v3", unit="R-101", phase="HEAT_TO_SP")
sample = Sample(
    tag="R101.TT101.PV",
    value=82.4,
    units="degC",
    ts=datetime(2026, 11, 3, 8, 15, 0, tzinfo=timezone.utc).isoformat(),
    ctx=ctx,
)
print(json.dumps(asdict(sample), indent=2))
```

**Output**

```text
{
  "tag": "R101.TT101.PV",
  "value": 82.4,
  "units": "degC",
  "ts": "2026-11-03T08:15:00+00:00",
  "ctx": {
    "batch_id": "B-2026-001245",
    "recipe": "Syrup_A_v3",
    "unit": "R-101",
    "phase": "HEAT_TO_SP"
  }
}
```

### Selection Guidance: Choosing Control Platform and Approach

| Situation | Typical Direction |
| --- | --- |
| Machine with fast motion, many digital I/O, tight cycle times | PLC/PAC with motion and safety integration |
| Large process plant with thousands of analog loops, redundancy, and alarm management needs | DCS with SIS |
| Recipe-driven plant with multiple products on shared equipment | ISA-88 modular design with a batch engine |
| Packaging lines fed by a process area | PackML-based machine control, with MES-level genealogy |
| Small skid-mounted process units | PLC/PAC with packaged recipe logic |
| Plant with strict regulatory requirements | Validated systems with electronic records, audit trails, and controlled change |

Vendor capabilities have converged (modern PACs can run substantial process control, and modern DCSs can run discrete logic), so the decision is usually driven by plant scale, availability needs, existing standards, safety lifecycle, and lifecycle support rather than by a strict technical boundary [Inference; varies by vendor and project].

### Common Pitfalls

- **Forcing one control paradigm onto another domain**, such as treating a batch phase as a free-form ladder program with no state model.
- **Embedding recipe values in equipment code**, which prevents recipe reuse and complicates validation.
- **Ignoring the process/discrete interface**: undersized buffers, mismatched rates, and missing handshake signals cause starvation, overflow, and downtime.
- **Inconsistent alarm philosophy** between process and machine sections, resulting in alarm floods or missed events.
- **Weak genealogy**: failure to link raw-material lots to finished-goods units limits recall capability.
- **Mixing safety lifecycles**: applying machine-safety methods to process hazards, or the reverse, without documented justification.
- **Flat networks in hybrid plants**, which expose process systems to machine-level traffic and security risks.
- **Time-base mismatches** between DCS, PLCs, and MES, producing misaligned records; use consistent time synchronization (for example, NTP or PTP).

**Conclusion**

Discrete, continuous process, batch, and hybrid manufacturing differ in what is produced, how it is counted, and how it is controlled. These differences shape the choice of controllers, field devices, network protocols, safety standards, data models, and compliance practices. Discrete production emphasizes event-driven logic, motion, and unit tracking; continuous process emphasizes regulatory control and safety over steady flow; batch emphasizes recipe-driven sequencing with strict traceability; and hybrid plants require careful integration across these domains. A sound industrial network and automation architecture reflects the production class at each level of the ISA-95 hierarchy while using standards (IEC 61131-3, ISA-88, ISA-95, PackML, IEC 61511, IEC 62443) to keep interfaces consistent.

**Related Topics**

- ISA-95 / IEC 62264 functional hierarchy and MES integration
- ISA-88 / IEC 61512 recipe and equipment modeling in depth
- PackML and OMAC state models for packaging machines
- DCS versus PLC/PAC architecture and selection
- PID tuning, cascade, feedforward, and model predictive control
- Safety instrumented systems (IEC 61511) and machine safety (ISO 13849, IEC 62061)
- Alarm management (ISA-18.2 / IEC 62682)
- OPC UA information models, OPC UA for Machinery, and companion specifications
- Industrial Ethernet protocols (PROFINET, EtherNet/IP, EtherCAT) and TSN
- Ethernet-APL for process instrumentation
- Lot genealogy, traceability, and electronic batch records
- Validation and data integrity (GAMP 5, 21 CFR Part 11, ALCOA+)
- IEC 62443 zones and conduits for hybrid plants