## Automation Pyramid and Functional Hierarchy


### Overview and Motivation

The **automation pyramid** is a layered reference model that organizes the functions, systems, and data of a manufacturing or process enterprise into hierarchical levels. Each level handles a different time scale and scope. The lowest levels sense and move physical matter within milliseconds. The highest levels plan enterprise resources over weeks or months. The model is the conceptual basis for most industrial architectures, network segmentation schemes, and system-integration projects.

The pyramid appears in several closely related forms:

| Model | Origin | Levels | Primary use |
| --- | --- | --- | --- |
| **Automation pyramid** | Industrial practice | Typically 4 to 5 layers (field, control, supervisory, operations, enterprise) | Teaching, architecture discussions, vendor positioning |
| **ISA-95 / IEC 62264 functional hierarchy** | ISA and IEC standards | Levels 0 to 4 | Defining the interface between enterprise and manufacturing operations |
| **Purdue Enterprise Reference Architecture / Purdue Model** | Purdue University (1990s) | Levels 0 to 5, plus a demilitarized zone commonly shown as Level 3.5 | Network segmentation and security zoning |
| **ISA-88 / IEC 61512 physical model** | Batch control standards | Enterprise down to control module | Equipment and batch-recipe structure |
| **RAMI 4.0 hierarchy axis** | Industry 4.0 reference architecture | Product to connected world | Extending the hierarchy to Industry 4.0 concepts |

**Why it matters for Cyber-Physical Systems (CPS) and Industry 4.0**

- A CPS in a factory is not a single controller. It is a hierarchy of cooperating computational and physical elements. The pyramid tells an engineer *where* a function belongs, *how fast* it must run, and *what data* it needs.
- Digital twins, edge analytics, and cloud services are placed relative to this hierarchy. Understanding the original structure explains both what Industry 4.0 keeps and what it deliberately breaks.
- Integration effort in real plants is dominated by the interfaces between levels, so the model is also a map of where interoperability standards are needed.

**Key Points**

- The pyramid is a **functional** model first. It assigns *functions* to levels, not necessarily products to boxes. One physical device can implement functions from more than one level.
- Time scale, determinism requirements, and data granularity change by roughly orders of magnitude from one level to the next.
- The classical strict hierarchy is increasingly complemented by flat, publish-subscribe, and service-oriented architectures. These modern patterns still reference the same functional levels.

### The Automation Pyramid at a Glance

(svg_diagram) The diagram below shows the five layers with typical time scales.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Automation Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Automation Pyramid (svg_diagram)</text>
<polygon points="320,50 440,50 484,106 276,106" fill="#f3e8fb" stroke="#6b46c1" />
<text x="380" y="75" text-anchor="middle" font-weight="bold">Level 4</text>
<text x="380" y="93" text-anchor="middle" font-size="12">ERP, planning</text>
<polygon points="276,106 484,106 528,162 232,162" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="380" y="131" text-anchor="middle" font-weight="bold">Level 3</text>
<text x="380" y="149" text-anchor="middle" font-size="12">MES / MOM</text>
<polygon points="232,162 528,162 572,218 188,218" fill="#e6f6ec" stroke="#2f855a" />
<text x="380" y="187" text-anchor="middle" font-weight="bold">Level 2</text>
<text x="380" y="205" text-anchor="middle" font-size="12">SCADA, HMI, supervisory control</text>
<polygon points="188,218 572,218 616,274 144,274" fill="#fff4dc" stroke="#b7791f" />
<text x="380" y="243" text-anchor="middle" font-weight="bold">Level 1</text>
<text x="380" y="261" text-anchor="middle" font-size="12">PLC, DCS controllers, drives</text>
<polygon points="144,274 616,274 660,330 100,330" fill="#fbe3e3" stroke="#c53030" />
<text x="380" y="299" text-anchor="middle" font-weight="bold">Level 0</text>
<text x="380" y="317" text-anchor="middle" font-size="12">Sensors, actuators, physical process</text>

<text x="500" y="82" font-size="12" fill="`#444444`">days to months</text>

<text x="545" y="138" font-size="12" fill="`#444444`">minutes to days</text>

<text x="590" y="194" font-size="12" fill="`#444444`">seconds to minutes</text>

<text x="630" y="250" font-size="12" fill="`#444444`">milliseconds to seconds</text>

<text x="675" y="306" font-size="12" fill="`#444444`">physical dynamics</text>

<text x="450" y="362" text-anchor="middle" font-size="12" fill="`#444444`">Downward: orders, recipes, setpoints. Upward: status, events, performance data. Time scales are typical, not normative.</text>

</svg>

### ISA-95 and the Functional Hierarchy

**ISA-95** (adopted internationally as **IEC 62264**) defines models and terminology for the interface between enterprise (business) systems and manufacturing operations and control systems. Its **functional hierarchy model** defines levels 0 to 4.

| Level | ISA-95 name | Scope | Typical time frame | Typical systems |
| --- | --- | --- | --- | --- |
| **4** | Business planning and logistics | Plant production scheduling, order management, inventory, material and energy use, plant-level planning | Months, weeks, days | ERP, supply chain management, product lifecycle management |
| **3** | Manufacturing operations management | Dispatching production, detailed scheduling, quality, maintenance, tracking, performance analysis | Shifts, hours, minutes | MES or MOM systems, historians, LIMS, batch managers, CMMS |
| **2** | Monitoring, supervising, and automated control | Operator supervision, alarms, trends, supervisory control | Hours down to sub-seconds | SCADA, HMI, DCS operator stations, area supervisory controllers |
| **1** | Sensing and manipulating | Basic control: logic, sequencing, regulation | Seconds and sub-seconds | PLCs, DCS controllers, drives, safety controllers, RTUs |
| **0** | The production process | The physical process itself | Physical process dynamics | Sensors, actuators, machines, the plant |

Level 0 is *the process*, not the instruments. In practice the sensors and actuators that interact with the process are grouped with Level 1 or treated as the field layer.

#### Parts of the ISA-95 Standard Family

| Part | Content (summary) |
| --- | --- |
| Part 1 | Models and terminology, including the functional hierarchy and resource models |
| Part 2 | Object models and attributes for exchanging information across the boundary |
| Part 3 | Activity models for manufacturing operations management (production, maintenance, quality, inventory) |
| Part 4 | Object models and attributes for manufacturing operations management |
| Part 5 | Business-to-manufacturing transactions |
| Further parts | Messaging and service-oriented models [Unverified: check the current ISA and IEC catalogue for later parts and editions] |

**Refresher: MES and MOM.** A *Manufacturing Execution System (MES)* tracks and controls the transformation of raw materials into finished goods in real time. The more general term *Manufacturing Operations Management (MOM)* covers production, maintenance, quality, and inventory operations in the ISA-95 Part 3 sense.

#### Typical Level 3 Functions

Level 3 functions are commonly described by the eleven-function MES model published by the MESA industry association. The list below is a widely used summary.

1. Resource allocation and status
2. Operations and detailed scheduling
3. Dispatching production units
4. Document control
5. Data collection and acquisition
6. Labor management
7. Quality management
8. Process management
9. Maintenance management
10. Product tracking and genealogy
11. Performance analysis

### The Purdue Model

The **Purdue Reference Model** extends the hierarchy upward to include enterprise-wide networks and is the common reference for **network zoning** in industrial control systems.

| Purdue level | Name | Typical content |
| --- | --- | --- |
| 5 | Enterprise network | Corporate IT, enterprise applications, internet access |
| 4 | Site business planning and logistics | Site ERP interfaces, business servers |
| **3.5** | Industrial demilitarized zone (DMZ) | Brokers, proxies, jump hosts, patch and antivirus servers; boundary between IT and OT |
| 3 | Site operations | MES, historian, engineering workstations, site-level servers |
| 2 | Area supervisory control | SCADA servers, HMIs, local operator stations |
| 1 | Basic control | PLCs, DCS controllers, drives, safety controllers |
| 0 | Process | Sensors, actuators, field devices |

**Security relevance.** Segmenting networks by function and controlling the conduits between segments is the idea behind the **zones and conduits** concept in the IEC 62443 series of industrial security standards. A zone groups assets with similar security requirements. A conduit is a controlled communication path between zones. The Purdue levels are a common *starting point* for defining zones, but IEC 62443 does not mandate the Purdue structure. Modern architectures with cloud connectivity and wireless links often depart from a strict level-by-level model, and the zoning has to follow the actual data flows.

### Level-by-Level Detail

#### Level 0: Field Devices and the Physical Process

| Element | Examples | Common interfaces |
| --- | --- | --- |
| Sensors | Temperature, pressure, flow, level, proximity, encoders, vision sensors | 4-20 mA, HART, IO-Link, discrete 24 V DC, fieldbus |
| Actuators | Valves, motors, servo drives, solenoids, pneumatic cylinders | Analog and discrete I/O, drive buses, fieldbus |
| Smart field devices | Transmitters with diagnostics, positioners | HART, FOUNDATION Fieldbus, PROFIBUS PA, IO-Link, Ethernet-APL [Unverified: check APL adoption for the target industry] |

The defining feature is the **physical dynamics**: thermal lags of seconds to hours, mechanical dynamics of milliseconds, and electrical dynamics of microseconds. Everything above must respect these.

#### Level 1: Basic Control

Level 1 executes control logic cyclically and deterministically.

**Refresher: PLC.** A *Programmable Logic Controller (PLC)* is a ruggedized industrial computer that repeatedly executes a control program in a fixed **scan cycle**: read inputs, execute the program, write outputs, perform communication and housekeeping. The IEC 61131-3 standard defines the programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart).

The cycle time sets a lower bound on reaction time. A common worst-case estimate for the delay from an input change to the corresponding output response is:

$$T_{\text{resp,max}} \approx T_{\text{in}} + 2\,T_{\text{scan}} + T_{\text{out}}$$

where $T_{\text{in}}$ is the input filter or sampling delay, $T_{\text{scan}}$ is the scan time, and $T_{\text{out}}$ is the output update delay. The factor of two reflects that an event can arrive just after the input phase and must wait for the next scan. Real systems add fieldbus cycle times and task scheduling effects, so the figure is an engineering estimate and the exact value depends on the controller and network.

| Controller type | Typical role |
| --- | --- |
| PLC | Discrete and hybrid machine and line control |
| DCS controller | Continuous and batch process control with integrated engineering |
| Motion controller or drive | Coordinated axis control at sub-millisecond to millisecond cycles |
| Safety controller | Safety-rated functions (emergency stop, guard interlocks) certified to functional-safety standards |
| RTU | Remote data acquisition and control over wide-area links |

**Example: Structured Text for a pump with interlocks.** This is a standard-logic illustration. Safety-critical functions such as emergency stop must be implemented on safety-rated hardware, not in standard logic alone.

```iecst
PROGRAM PumpControl
VAR_INPUT
    StartCmd  : BOOL;   // from HMI or sequence
    StopCmd   : BOOL;
    LevelLow  : BOOL;   // low-level switch active (TRUE = tank nearly empty)
    Overload  : BOOL;   // motor protection tripped
    EStopOK   : BOOL;   // TRUE when safety circuit is healthy (from safety system)
END_VAR
VAR_OUTPUT
    MotorRun  : BOOL;
    Fault     : BOOL;
END_VAR
VAR
    Running   : BOOL;
    Permissive: BOOL;
END_VAR

Permissive := EStopOK AND NOT Overload AND NOT LevelLow;

// Seal-in start logic with stop priority and permissives
Running := (StartCmd OR Running) AND NOT StopCmd AND Permissive;

Fault    := Overload OR NOT EStopOK;
MotorRun := Running;
END_PROGRAM
```

**Explanation.** The `Running` bit seals itself in once started and drops when stop is commanded or any permissive is lost. `Fault` is an indication for Level 2 to display and log. The program makes no assumption about *why* a start was requested, which keeps the Level 1 logic independent of Level 2 and Level 3 decisions.

#### Level 2: Supervisory Control and Operator Interface

**Refresher: SCADA.** *Supervisory Control and Data Acquisition (SCADA)* systems collect data from controllers, present it to operators through a *Human-Machine Interface (HMI)*, handle alarms, record trends, and issue supervisory commands such as setpoint changes and start requests.

| Function | Description |
| --- | --- |
| Visualization | Process graphics, trends, status displays |
| Alarm management | Prioritization, annunciation, acknowledgement, shelving, rationalization |
| Supervisory commands | Setpoints, mode changes, recipe downloads |
| Data logging | Short-term archive and event journal |
| Local interlock coordination | Area-level sequencing across several controllers |

Two points deserve emphasis. First, Level 2 should not be required for safe operation, because operators and networks can fail. Controllers retain safe behaviour independently. Second, alarm design strongly affects operator performance, so alarm philosophy is an engineering topic of its own.

#### Level 3: Manufacturing Operations Management

Level 3 coordinates *what* is made, *when*, and *with which resources*, and it collects *what actually happened*.

| Activity domain (ISA-95 Part 3) | Examples |
| --- | --- |
| Production operations | Dispatching work orders, execution tracking, genealogy |
| Maintenance operations | Work orders, preventive maintenance, downtime reasons |
| Quality operations | Inspection plans, sample results, nonconformance |
| Inventory operations | Material lots, movements, storage status |

Level 3 data have *business meaning* (orders, lots, shifts) and are keyed by identifiers that Level 1 does not know. A central integration task is therefore **context**: attaching order, lot, recipe, and equipment identity to raw process values.

**Example: Overall Equipment Effectiveness (OEE) at Level 3.** OEE is a common performance indicator that combines three ratios:

$$\text{OEE} = A \times P \times Q, \quad A = \frac{t_{\text{run}}}{t_{\text{planned}}}, \quad P = \frac{t_{\text{ideal}}\, N_{\text{total}}}{t_{\text{run}}}, \quad Q = \frac{N_{\text{good}}}{N_{\text{total}}}$$

where $t_{\text{ideal}}$ is the ideal cycle time per unit. The following program computes it from shift data.

```python
def oee(planned_min, downtime_min, ideal_cycle_min, total_count, good_count):
    run = planned_min - downtime_min
    availability = run / planned_min
    performance  = (ideal_cycle_min * total_count) / run
    quality      = good_count / total_count
    return availability, performance, quality, availability * performance * quality

A, P, Q, OEE = oee(planned_min=480, downtime_min=60,
                   ideal_cycle_min=0.02, total_count=19000, good_count=18400)
print(f"A={A:.3f}  P={P:.3f}  Q={Q:.3f}  OEE={OEE:.3f}")
```

**Output**



```
A=0.875  P=0.905  Q=0.968  OEE=0.767
```

**Explanation.** The inputs come from different levels. Downtime and counts originate in Level 1 and Level 2 signals, the planned time and ideal cycle time come from the Level 3 or Level 4 production definition, and the calculation itself is a Level 3 function. Definitions of "planned time" and "downtime" vary by company, so OEE values are comparable only when the same rules are used.

#### Level 4: Business Planning and Logistics

Level 4 owns commercial commitments: customer orders, procurement, inventory valuation, capacity planning, and financial reporting. It exchanges with Level 3 mainly:

- **Downward:** production requests or schedules, product definitions, resource availability targets
- **Upward:** production performance, material consumption, inventory, quality results, equipment and labor capacity

The ISA-95 object models standardize this exchange. Implementations often use XML-based **B2MML** (an XML implementation of the ISA-95 models) or equivalent JSON and web-service schemas [Unverified: check the current B2MML schema version and tooling].

### Data Flows and Interfaces Between Levels

```mermaid
flowchart TD
    L4["Level 4: ERP and planning"]
    L3["Level 3: MES / MOM"]
    L2["Level 2: SCADA, HMI, supervisory"]
    L1["Level 1: PLC, DCS, drives"]
    L0["Level 0: sensors, actuators, process"]
    L4 -->|"production requests, product definitions"| L3
    L3 -->|"work orders, recipes, parameters"| L2
    L2 -->|"setpoints, modes, commands"| L1
    L1 -->|"outputs: valve and drive commands"| L0
    L0 -->|"measurements"| L1
    L1 -->|"process values, status, alarms"| L2
    L2 -->|"events, batch and lot data, downtime"| L3
    L3 -->|"production performance, consumption"| L4
```

| Boundary | Typical interfaces | Notes |
| --- | --- | --- |
| L0 to L1 | 4-20 mA, discrete I/O, IO-Link, fieldbus, industrial Ethernet | Hard real-time or deterministic |
| L1 to L1 | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, CC-Link IE, and others | Controller-to-controller exchange, often cyclic |
| L1 to L2 | OPC UA, vendor protocols, Modbus, legacy OPC | Tag-based; sample rates of tens of milliseconds to seconds |
| L2 to L3 | OPC UA, SQL or historian interfaces, message queues | Adds production context |
| L3 to L4 | B2MML, web services (REST or SOAP), message brokers, file exchange | Business-document style, event-driven or batch |

**Refresher: OPC UA.** *OPC Unified Architecture (IEC 62541)* is a platform-independent standard for industrial data exchange. It provides an *information model* (nodes with types, references, and semantics), client-server and publish-subscribe communication, and built-in security (authentication, signing, encryption).

**Example: reading a value over OPC UA from a Level 2 or Level 3 application.** The endpoint URL and node identifier are placeholders.

```python
import asyncio
from asyncua import Client

async def main():
    url = "opc.tcp://plc-line1.example:4840"
    async with Client(url=url) as client:
        node = client.get_node("ns=2;s=Line1.Pump1.Speed")
        value = await node.read_value()
        print(f"Pump1 speed = {value}")

asyncio.run(main())
```

**Explanation.** The client reads a named process variable without knowing the controller's vendor or memory layout. In production deployments the connection should use a secured endpoint with certificate-based authentication and message encryption, not the anonymous, unencrypted mode that suits only lab testing.

### Hierarchies Within Control and Within Equipment

The pyramid describes the *enterprise-to-process* hierarchy. Two other hierarchies are often combined with it.

#### Control Function Hierarchy (Especially Process Industries)

| Layer | Function | Typical period |
| --- | --- | --- |
| Regulatory control | PID loops, interlocks, sequences | Milliseconds to seconds |
| Advanced control | Model predictive control, constraint handling | Seconds to minutes |
| Real-time optimization | Economic setpoint optimization | Minutes to hours |
| Planning and scheduling | Production planning, campaign scheduling | Hours to weeks |

Layers are separated in time. In cascade control, the inner loop is usually designed to be several times faster than the outer loop, a commonly cited rule of thumb being a factor of three to ten. The separation lets the outer loop treat the inner loop as an approximately instantaneous actuator.

#### Equipment and Batch Hierarchy (ISA-88 and ISA-95)

The **ISA-88 / IEC 61512** *physical model* organizes batch equipment:

| ISA-88 physical model level | Example |
| --- | --- |
| Enterprise | Company |
| Site | Plant location |
| Area | Production building or department |
| Process cell | Group of units that produce a batch |
| Unit | A reactor, mixer, or tank with its associated equipment |
| Equipment module | A functional group, such as a dosing skid |
| Control module | The lowest group, such as a valve with its position switches |

The ISA-88 *procedural model* organizes the recipe: procedure, unit procedure, operation, phase. The ISA-95 *role-based equipment hierarchy* uses enterprise, site, area, work center, and work unit. It lists work center types such as process cell, production unit, production line, and storage zone, and work unit types such as unit, work cell, and storage unit. The two hierarchies overlap at the upper levels and diverge in how they name lower levels, so mapping tables are a routine part of integration projects.

### From Pyramid to Industry 4.0

#### RAMI 4.0 and the Hierarchy Axis

The **Reference Architectural Model Industrie 4.0 (RAMI 4.0)** is a three-axis model. One axis, the *hierarchy levels*, builds on IEC 62264 and IEC 61512 and extends them at both ends.

| RAMI 4.0 axis | Content |
| --- | --- |
| Hierarchy levels | Product, field device, control device, station, work centers, enterprise, connected world |
| Layers | Asset, integration, communication, information, functional, business |
| Life cycle and value stream | Type and instance, development, maintenance and usage |

Compared with the classic pyramid, the added elements are the **product** itself (a product can carry information and participate), the **connected world** (collaboration beyond a single enterprise), and the explicit **layers**, which separate physical assets from their digital representations.

**Refresher: Asset Administration Shell (AAS).** The AAS is the Industry 4.0 concept for a standardized digital representation of an asset. It carries identity, structured sub-models (for example nameplate, technical data, documentation), and references to live data. It is the main mechanism for giving each hierarchy element a machine-readable description.

#### Why the Strict Pyramid Is Being Relaxed

| Classical pyramid assumption | Industry 4.0 pressure |
| --- | --- |
| Data pass level by level through gateways | Analytics, cloud, and digital twins need direct access to field-level data at fine granularity |
| Each level has its own proprietary protocol | Vendor-neutral semantics and transport (OPC UA, MQTT) |
| Intelligence resides in a few central systems | Intelligence is pushed to edge devices and services |
| Static, long-lived integration | Frequent reconfiguration and plug-and-produce |
| Tight vertical integration of one vendor's stack | Heterogeneous multi-vendor ecosystems |

Several architectures respond to this:

- **Unified Namespace (UNS).** A common pattern is a message broker that serves as a single, hierarchically named source of current state. Producers at all levels publish to it, and consumers subscribe. The topic hierarchy typically mirrors the ISA-95 equipment hierarchy.
- **Edge computing.** Local gateways preprocess data, run models, and decouple the plant from cloud connectivity.
- **NAMUR Open Architecture (NOA).** This process-industry approach keeps the core process control undisturbed and adds a separate, one-way-protected channel for monitoring and optimization applications [Unverified: check the current NAMUR documents for the exact specification and numbering].
- **Service-oriented and software-defined automation.** Control functions are packaged as deployable services, possibly on virtualized controllers [Inference: the degree of adoption varies widely by sector].

(The pattern below shows how a unified namespace relates to the levels.)

```mermaid
flowchart LR
    subgraph Producers
        PLC["Level 1: PLC edge node"]
        SCADA["Level 2: SCADA gateway"]
        MES["Level 3: MES / MOM"]
        ERP["Level 4: ERP"]
    end
    BROKER["Unified namespace: message broker with ISA-95 style topic hierarchy"]
    subgraph Consumers
        HIST["Historian and analytics"]
        TWIN["Digital twin"]
        DASH["Dashboards"]
        CLOUD["Cloud services"]
    end
    PLC -->|"publish state and events"| BROKER
    SCADA -->|"publish"| BROKER
    MES -->|"publish and subscribe"| BROKER
    ERP -->|"publish and subscribe"| BROKER
    BROKER --> HIST
    BROKER --> TWIN
    BROKER --> DASH
    BROKER --> CLOUD
```

**Example: ISA-95 style topic naming and payload for a unified namespace.** This follows a common convention in which the topic path mirrors enterprise, site, area, line, and cell. The MQTT Sparkplug specification uses a different fixed namespace of the form `spBv1.0/group_id/message_type/edge_node_id/device_id`, so the two conventions are often bridged.

```text
Topic:   acme/dallas/packaging/line3/cell2/pump1/state

Payload (JSON, example):
{
  "timestamp": "2026-10-04T09:15:30.250Z",
  "speed_rpm": 1480.0,
  "running": true,
  "fault": false,
  "work_order": "WO-48213",
  "recipe": "R-117"
}
```

**Explanation.** The path encodes the *equipment hierarchy*, and the payload includes **context** (work order and recipe) that a Level 3 system needs. Topic design, payload schemas, quality flags, and retention rules need governance, otherwise a flat broker becomes an unstructured data swamp.

### Application of the Hierarchy to CPS Co-Simulation and Digital Twins

A hierarchical plant naturally yields a **hierarchical co-simulation**, where each level is modelled with the paradigm that fits its time scale.

| Level | Typical model | Time semantics | Typical purpose |
| --- | --- | --- | --- |
| 0 | Physical plant: continuous dynamics, kinematics, fluid and thermal models | Continuous time, small steps | Plant behaviour, sensor and actuator models |
| 1 | Virtual or soft controller running the real control logic | Fixed-step, cyclic scan | Logic testing, virtual commissioning |
| 2 | Simulated HMI and supervisory logic | Event and periodic | Operator training, alarm testing |
| 3 | Discrete-event production model with schedules, buffers, and resources | Discrete events | Throughput, scheduling policy, bottleneck analysis |
| 4 | Supply chain and capacity models | Discrete events or system dynamics, coarse steps | Planning scenarios |

Coupling these models raises well-known issues:

- **Mixed time scales.** A communication step small enough for the plant dynamics makes coupling to a day-scale production model very expensive. Multi-rate schemes or aggregation of fine-grained signals into event summaries are typical remedies.
- **Interface fidelity.** Virtual commissioning is credible only if the simulated I/O timing, signal ranges, and failure modes are representative.
- **Context mapping.** The simulation should use the same identifiers and hierarchy as the real system, so test scenarios and results transfer to the plant.
- **Digital twin placement.** A twin of a machine sits at Levels 0 to 2, a twin of a line or cell at Levels 2 to 3, and a twin of a supply network at Level 4. Each is validated against the data produced by the matching level of the real system.

### Typical Examples Across Industries

| Industry type | Level 0 | Level 1 | Level 2 | Level 3 | Level 4 |
| --- | --- | --- | --- | --- | --- |
| Automotive assembly (discrete) | Robots, conveyors, torque tools | PLCs, robot controllers | Line SCADA, andon boards | MES with sequencing, traceability | ERP with production program |
| Chemical batch (process) | Reactors, valves, analyzers | DCS controllers | DCS operator stations | Batch manager, electronic batch records | ERP and supply planning |
| Food and beverage (hybrid) | Fillers, ovens, labelers | PLCs, drives | SCADA with recipe management | MES with lot tracking and quality | ERP, demand planning |
| Power and utilities | Breakers, transformers, sensors | RTUs, protection relays | Control-center SCADA | Asset and outage management | Market and billing systems |

### Strengths and Limitations of the Pyramid Model

| Strengths | Limitations |
| --- | --- |
| Common vocabulary across disciplines and vendors | Suggests a rigid, strictly vertical data flow that no longer matches practice |
| Clarifies responsibilities and time scales | Tends to hide cross-cutting functions such as security, safety, and analytics |
| Basis for standards (ISA-95, ISA-88, IEC 62443 zoning) | Product-to-level mappings are ambiguous for modern converged devices |
| Useful for planning integration interfaces | Does not model the product, the workforce, or inter-company collaboration |
| Supports modular, testable architectures | Enterprise IT and OT cultures and lifecycles differ, which the model does not resolve |

### Design Guidelines

- **Place each function at the lowest level that can fulfill its time and reliability needs.** Keep safety and basic control independent of higher levels.
- **Define interfaces by information model, not by tag lists.** Use shared semantics (ISA-95 objects, OPC UA companion specifications) to reduce point-to-point mapping effort.
- **Add context at the source or at the nearest gateway.** Attaching asset identity, order, and unit of measure early avoids ambiguity downstream.
- **Segment networks by function and risk.** Define zones and conduits, mediate IT-to-OT traffic through a DMZ, and limit write access from upper levels to controllers.
- **Design for degraded operation.** Each level should continue defined behaviour when the level above is unavailable.
- **Keep time bases consistent.** Synchronize clocks (for example with network time protocols or precision time protocols) so events from different levels can be correlated.
- **Version and govern the namespace and schemas.** Changes to topic structures or message schemas propagate widely.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating level boundaries as product boundaries | Misplaced functions and duplicated logic | Reason in terms of functions and responsibilities |
| Putting time-critical logic in Level 2 or Level 3 software | Jitter and failures when networks or PCs hiccup | Keep deterministic control in Level 1 controllers |
| Allowing unrestricted writes from higher levels | Safety and security exposure | Use permissions, write-protection, and mediated interfaces |
| Missing context in raw time-series data | Data cannot be tied to orders, lots, or recipes | Model equipment hierarchy and attach context at ingestion |
| Inconsistent definitions of KPIs across sites | Non-comparable OEE and downtime figures | Standardize definitions and document calculation rules |
| Flat networks that ignore zone design | Single compromise spreads across the plant | Apply segmentation and conduit controls |
| Unmanaged unified namespace | Topic sprawl and incompatible payloads | Establish naming conventions, schemas, and ownership |
| Simulating one level in isolation and generalizing | Missing cross-level interaction effects | Co-simulate across adjacent levels where interactions matter |
| Assuming IT lifecycles apply to OT assets | Unpatched or unsupported systems, or disruptive updates | Plan lifecycle management per level and per vendor support window |

**Conclusion**

The automation pyramid and the ISA-95 functional hierarchy explain how a manufacturing enterprise divides work between sensing and actuation, control, supervision, operations management, and business planning, and how time scales and data granularity change across those layers. The Purdue model turns the same structure into a basis for network zoning, ISA-88 supplies the equipment and batch hierarchy, and RAMI 4.0 extends the picture to the product and the connected world. Industry 4.0 architectures such as unified namespaces, edge computing, and asset administration shells relax the strict vertical data path, but they keep the functional separation that the hierarchy describes. A CPS engineer who understands the levels can decide where a function belongs, what interfaces it needs, how to secure it, and how to model it in a co-simulation.

**Related Topics**

- ISA-95 / IEC 62264 object models and B2MML
- ISA-88 / IEC 61512 batch control and recipe management
- Purdue Model network segmentation and DMZ design
- IEC 62443 zones, conduits, and security levels
- RAMI 4.0 and the Asset Administration Shell
- OPC UA information models and companion specifications
- MQTT, Sparkplug, and unified namespace design
- PLC programming with IEC 61131-3 and scan-cycle timing
- SCADA and DCS architectures and alarm management
- MES / MOM functions and OEE measurement
- Edge computing and virtualized control
- NAMUR Open Architecture
- Virtual commissioning and hierarchical co-simulation
- Digital twin placement across the automation hierarchy