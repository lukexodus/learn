## Automation Hierarchy and the ISA 95 Model


### Purpose and Scope

An **automation hierarchy** is a layered functional model that organizes the systems, data, and responsibilities of a manufacturing or process enterprise, from the physical process up to business planning. **ISA-95** (also published as **IEC 62264**) is the international standard family, developed by the International Society of Automation (ISA), that defines how enterprise (business) systems and control systems should be integrated. It provides:

- A **functional hierarchy model** (the levels).
- **Object and information models** that define what data is exchanged (resources, equipment, material, personnel, production schedules, performance).
- **Activity models** that define what operations management functions exist.
- **Transaction models** (and an XML/JSON-oriented exchange schema, B2MML) that describe how the exchange occurs.

The standard is vendor-neutral. It states what information and functions exist at each level and across the interface between them, and it deliberately does not prescribe specific products or network designs. Edition details and part numbering vary by publication date, so confirm the current edition in the ISA or IEC catalog before citing specifics.

A closely related, but distinct, concept is the **Purdue Enterprise Reference Architecture (PERA)** and the **Purdue Model for Control Hierarchy**, which is widely used in industrial network and cybersecurity design. ISA-95 adopted a levels structure derived from this lineage, and the two are often presented together.

### Historical Context

- **Late 1980s to early 1990s:** Theodore Williams and colleagues at Purdue University developed the Purdue Reference Model for computer-integrated manufacturing.
- **2000 onward:** ISA published ISA-95 (parts released over several years) to formalize enterprise-control system integration; the IEC adopted it as IEC 62264.
- **2000s to present:** Additional parts covering operations management activity models, object models, and transactions were added, along with B2MML, the XML implementation maintained by the MESA International community.
- **Recent years:** Industry 4.0, IIoT, cloud, and edge computing have prompted discussion about how well a strict layered hierarchy represents modern data flows (see the Limitations section).

### The Functional Hierarchy Levels

ISA-95 defines functional levels based on the **time horizon** and **nature of the activity** at each level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 520" width="800" height="520" role="img" aria-labelledby="isa-title">
<title id="isa-title">ISA-95 Functional Hierarchy (svg_diagram)</title>
<rect width="800" height="520" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">ISA-95 Functional Hierarchy (svg_diagram)</text>
<rect x="150" y="46" width="500" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="400" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 4: Business Planning and Logistics</text>
<text x="400" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">ERP, supply chain, order and inventory planning (days to months)</text>
<rect x="120" y="124" width="560" height="64" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="400" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 3: Manufacturing Operations Management</text>
<text x="400" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">MES, scheduling, quality, maintenance, historian (shifts to days)</text>
<rect x="90" y="202" width="620" height="64" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="400" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 2: Monitoring and Supervisory Control</text>
<text x="400" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">SCADA, HMI, operator interaction, alarms (seconds to minutes)</text>
<rect x="60" y="280" width="680" height="64" rx="6" fill="#ffe082" stroke="#e65100" stroke-width="2.5" />
<text x="400" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 1: Sensing and Manipulating (Basic Control)</text>
<text x="400" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">PLC, PAC, DCS controller, RTU, drives (milliseconds to seconds)</text>
<rect x="30" y="358" width="740" height="64" rx="6" fill="#eceff1" stroke="#455a64" stroke-width="1.5" />
<text x="400" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 0: The Physical Process</text>
<text x="400" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Sensors, actuators, motors, valves, machines (real time)</text>
<line x1="95" y1="450" x2="95" y2="500" stroke="#555555" stroke-width="1.5" />
<text x="105" y="470" font-family="Arial, sans-serif" font-size="11" fill="#333333">Interface between enterprise and control domains</text>
<text x="105" y="488" font-family="Arial, sans-serif" font-size="11" fill="#333333">is defined primarily between Level 3 and Level 4.</text>
</svg>

#### Level-by-Level Description

| Level | Name | Typical Systems | Time Horizon | Primary Functions |
| --- | --- | --- | --- | --- |
| **4** | Business Planning and Logistics | ERP, SCM, CRM, supply planning | Days to months | Order management, production planning, inventory, procurement, financials |
| **3** | Manufacturing Operations Management | MES, MOM, LIMS, historian, batch management, CMMS | Shifts to days | Detailed scheduling, dispatching, tracking, quality, genealogy, performance analysis |
| **2** | Monitoring and Supervisory Control | SCADA, HMI, DCS operator stations, alarm systems | Seconds to minutes | Operator display, alarming, trending, supervisory setpoints, recipe download |
| **1** | Sensing and Manipulating | PLC, PAC, DCS controller, RTU, drives, safety controllers | Milliseconds to seconds | Real-time regulatory and discrete control, interlocks, motion |
| **0** | Physical Process | Sensors, actuators, instruments, machines | Continuous (real time) | The actual production process being sensed and manipulated |

Level 5 (an enterprise or corporate layer above Level 4) appears in some Purdue-style diagrams but is not part of the core ISA-95 functional hierarchy. Time horizons are indicative, not normative.

#### Where PLCs Fit

The **PLC lives at Level 1**. It reads sensors, executes the control program on a cyclic scan, and drives actuators in real time. It exchanges data upward with Level 2 (HMI, SCADA) and, in modern architectures, sometimes directly with Level 3 or higher through OPC UA or MQTT (see the Industry 4.0 section). The PLC does not plan production or manage orders; it executes deterministic control within the constraints set by higher levels.

### The Level 3 / Level 4 Boundary

The central integration concern of ISA-95 is the **interface between business systems (Level 4) and manufacturing operations (Level 3)**. Business systems operate on planning horizons and accounting models; operations systems manage detailed, time-critical execution. Without a defined interface, integrations become custom, point-to-point, and fragile.

```mermaid
flowchart LR
    subgraph L4["Level 4: Business Planning"]
        ERP["ERP"]
    end
    subgraph L3["Level 3: Operations Management"]
        MOM["MES / MOM"]
    end
    ERP -->|"Production schedule, product definitions, material and personnel requirements"| MOM
    MOM -->|"Production performance, inventory and equipment status, actuals"| ERP
```

The information exchanged generally falls into categories such as **product definition**, **production capability**, **production schedule**, and **production performance**.

### ISA-95 Models

#### Functional (Enterprise-Control) Model

Defines the functions of the enterprise and the control system and the information flows between them, showing which functions belong to Level 4 and which to Level 3.

#### Object Models

Object models define the data structures used in exchanges. The principal resource categories are:

| Resource Category | Examples |
| --- | --- |
| **Personnel** | Operators, personnel classes, qualifications |
| **Equipment** | Enterprise, site, area, work center, work unit; equipment classes and capabilities |
| **Physical assets** | Individual physical items, tracked for maintenance and calibration |
| **Material** | Material definitions, lots, sublots, material classes |
| **Process segment** | A logical grouping of resources needed for a manufacturing step |
| **Product definition** | Bills of material, resources, and segment dependencies for a product |

#### Equipment Hierarchy (Role-Based)

ISA-95 includes a **role-based equipment hierarchy**, which is distinct from the functional levels above:

```mermaid
flowchart TD
    E["Enterprise"] --> S["Site"]
    S --> A["Area"]
    A --> P["Process Cell / Production Unit / Production Line / Storage Zone"]
    P --> U["Unit / Work Cell / Storage Unit"]
    U --> EM["Equipment Module (not always present)"]
    EM --> CM["Control Module (not always present)"]
```

The upper part (Enterprise, Site, Area, Work Center, Work Unit) is defined in ISA-95. The lower part (Process Cell, Unit, Equipment Module, Control Module) aligns with ISA-88 batch concepts. A given site may not use every layer.

#### Operations Management Activity Model

ISA-95 defines generic operations management activities and four principal categories of operations:

| Operations Category | Activities (Examples) |
| --- | --- |
| **Production operations** | Detailed scheduling, dispatching, execution management, data collection, tracking |
| **Maintenance operations** | Work order management, preventive maintenance, calibration |
| **Quality operations** | Test definition, sample management, results analysis, certification |
| **Inventory operations** | Material movement, storage management, lot tracking |

Each category follows a similar generic pattern: definition management, resource management, detailed scheduling, dispatching, execution management, data collection, tracking, and performance analysis.

```mermaid
flowchart TD
    DM["Definition Management"] --> DS["Detailed Scheduling"]
    RM["Resource Management"] --> DS
    DS --> DP["Dispatching"]
    DP --> EX["Execution Management"]
    EX --> DC["Data Collection"]
    DC --> TR["Tracking"]
    TR --> PA["Performance Analysis"]
    PA --> DS
```

#### Transaction Models and B2MML

Transactions describe the verbs and nouns of exchange: for example, a *Get*, *Process*, *Show*, or *Sync* operation on a production schedule or performance object. **B2MML (Business To Manufacturing Markup Language)** is an XML implementation of the ISA-95 schemas. A simplified illustrative fragment follows:

**Example**

```xml
<ProductionSchedule>
  <ID>PS-2026-0451</ID>
  <ProductionRequest>
    <ID>PR-8890</ID>
    <ProductProductionRuleID>PKG-LINE-RECIPE-12</ProductProductionRuleID>
    <StartTime>2026-11-05T06:00:00Z</StartTime>
    <EndTime>2026-11-05T14:00:00Z</EndTime>
    <SegmentRequirement>
      <ID>SR-1</ID>
      <ProcessSegmentID>FILL_AND_CAP</ProcessSegmentID>
      <MaterialRequirement>
        <MaterialDefinitionID>BOTTLE-500ML</MaterialDefinitionID>
        <Quantity>
          <QuantityString>24000</QuantityString>
          <UnitOfMeasure>EA</UnitOfMeasure>
        </Quantity>
      </MaterialRequirement>
    </SegmentRequirement>
  </ProductionRequest>
</ProductionSchedule>
```

> This fragment is illustrative. Element names, nesting, and required fields differ across B2MML versions and implementations; consult the schema release in use.

### Data Flow Example: From Order to Actuator

**Scenario:** A customer order triggers production of 24,000 bottles on a filling line.

```mermaid
sequenceDiagram
    participant ERP as Level 4 ERP
    participant MES as Level 3 MES
    participant SCADA as Level 2 SCADA/HMI
    participant PLC as Level 1 PLC
    participant FIELD as Level 0 Process
    ERP->>MES: Production schedule (24,000 units, recipe 12)
    MES->>SCADA: Work order dispatched, recipe parameters
    SCADA->>PLC: Download recipe values, start command
    PLC->>FIELD: Drive motors, valves, servos (scan cycle)
    FIELD-->>PLC: Sensor feedback, counts
    PLC-->>SCADA: Status, alarms, production counts
    SCADA-->>MES: Actuals, downtime reasons, quality data
    MES-->>ERP: Production performance, material consumed
```

At Level 1, the PLC implements the recipe values within its control program. A simplified Structured Text fragment shows how a PLC receives parameters from above while keeping the real-time control local:

```st
VAR
    // Parameters written by SCADA/MES layer (Level 2/3)
    Recipe_FillVolume_ml  : REAL;
    Recipe_ConveyorSpeed  : REAL;
    WorkOrder_TargetCount : DINT;
    WorkOrder_Start       : BOOL;
    // Real-time control values (Level 1)
    ActualCount           : DINT;
    LineRunning           : BOOL;
    CountTrig             : R_TRIG;
    BottleSensor          : BOOL;
    EStopOK               : BOOL;
    // Validated copies (guard against bad upstream data)
    FillVolume_Active     : REAL;
END_VAR

// Validate recipe data before using it in control
IF Recipe_FillVolume_ml >= 100.0 AND Recipe_FillVolume_ml <= 1000.0 THEN
    FillVolume_Active := Recipe_FillVolume_ml;
END_IF;

// Run only if the order is started, interlocks are healthy, and target not reached
LineRunning := WorkOrder_Start AND EStopOK AND (ActualCount < WorkOrder_TargetCount);

// Count produced bottles
CountTrig(CLK := BottleSensor);
IF CountTrig.Q AND LineRunning THEN
    ActualCount := ActualCount + 1;
END_IF;
```

**Output**

```plaintext
Level 3 dispatches order: TargetCount = 24000, FillVolume = 500 ml
PLC validates 500 ml within 100-1000 ml -> accepted
LineRunning = TRUE while ActualCount < 24000 and E-stop healthy
ActualCount reported upward every few seconds to SCADA, then to MES
```

The principle illustrated: upper levels supply **targets and parameters**, and Level 1 retains **authority over real-time execution and safety interlocks**. Input from higher layers should be range-checked and treated as untrusted.

### Hierarchy and Communication Technologies

| Boundary | Typical Technologies |
| --- | --- |
| **Level 0 ↔ Level 1** | Discrete and analog wiring, IO-Link, HART, PROFIBUS, PROFINET, EtherNet/IP, EtherCAT |
| **Level 1 ↔ Level 1** | Controller-to-controller messaging (PROFINET IO, EtherNet/IP, OPC UA PubSub, Modbus TCP) |
| **Level 1 ↔ Level 2** | OPC UA, EtherNet/IP, PROFINET, Modbus TCP, vendor drivers, DNP3 (utilities) |
| **Level 2 ↔ Level 3** | OPC UA, SQL/database connectors, REST APIs, MQTT, OPC DA (legacy) |
| **Level 3 ↔ Level 4** | B2MML over web services, message queues, REST, middleware or ESB, vendor connectors |

### Purdue Model and Network Zoning

Cybersecurity practice commonly maps the hierarchy onto network zones. The following is a widely used interpretation, not part of ISA-95 itself, and actual designs vary by organization.

| Zone | Levels | Description |
| --- | --- | --- |
| **Enterprise Zone** | 4 and 5 | Corporate IT networks and business applications |
| **Industrial DMZ** | Between 3 and 4 | Brokered, controlled data exchange (jump hosts, historian replicas, patch servers) |
| **Manufacturing Zone** | 3 | Operations systems, site servers |
| **Cell/Area Zone** | 0 to 2 | Control networks, supervisory systems, controllers, field devices |
| **Safety Zone** | Often 0 to 1 | Safety instrumented systems, kept logically separated |

```mermaid
flowchart TB
    subgraph ENT["Enterprise Zone (Levels 4-5)"]
        ERP["ERP and Business IT"]
    end
    subgraph DMZ["Industrial DMZ"]
        BR["Historian replica, patch server, remote access gateway"]
    end
    subgraph MFG["Manufacturing Zone (Level 3)"]
        MES["MES / MOM / Site Historian"]
    end
    subgraph CELL["Cell / Area Zone (Levels 0-2)"]
        SC["SCADA / HMI"]
        PLC["PLC / PAC / DCS controller"]
        FLD["Field devices"]
        SC --> PLC --> FLD
    end
    ERP <--> BR
    BR <--> MES
    MES <--> SC
```

Firewalls and controlled conduits are placed between zones, consistent with the zones-and-conduits concept in **IEC 62443**. Direct connections that bypass the DMZ (for example, a PLC talking straight to a cloud service) should be deliberately designed and secured, not ad hoc.

### Relationship to Other Standards

| Standard | Relationship to ISA-95 |
| --- | --- |
| **IEC 62264** | International adoption of the ISA-95 family |
| **ISA-88 (IEC 61512)** | Batch control models and recipes; shares equipment terminology at the lower levels of the equipment hierarchy |
| **IEC 61131-3** | PLC programming languages used at Level 1 |
| **IEC 62443** | Industrial cybersecurity; zones and conduits map onto the hierarchy |
| **ISA-99** | Earlier designation of the cybersecurity series that became IEC 62443 |
| **PackML (ISA-TR88.00.02)** | Machine state model that a PLC exposes to upper levels |
| **OPC UA (IEC 62541)** | Information-model-based vertical integration, with companion specifications |
| **RAMI 4.0** | Reference architecture that extends the hierarchy with life-cycle and layer dimensions |
| **ISA-18.2** | Alarm management at Level 2 |

### Industry 4.0, IIoT, and the Limits of the Strict Hierarchy

The layered pyramid assumes information flows level by level. Modern architectures often introduce:

- **Direct vertical access:** A PLC or edge gateway publishes data through OPC UA or MQTT to a historian, cloud platform, or MES without passing through SCADA.
- **Unified Namespace (UNS):** A publish/subscribe architecture, commonly built on MQTT with Sparkplug B, in which systems publish contextualized data to a central broker organized by the ISA-95 equipment hierarchy (enterprise/site/area/line/cell). The ISA-95 *equipment hierarchy* is frequently used to structure topic names.
- **Edge computing:** Local processing at or near Level 1 for analytics, filtering, and buffering.
- **Cloud-based MES and analytics:** Level 3 and 4 functions may run in the cloud or hybrid environments.
- **Software-defined and virtualized controllers:** Control logic may run on servers or industrial PCs, partially decoupling function from physical location.

An illustrative UNS topic structure follows:

```plaintext
AcmeFoods/Davao/Packaging/Line2/FillerCell/Filler01/Status/State
AcmeFoods/Davao/Packaging/Line2/FillerCell/Filler01/Metrics/ActualCount
```

Here the topic path mirrors the ISA-95 role-based equipment hierarchy: Enterprise / Site / Area / Line / Cell / Equipment.

```mermaid
flowchart LR
    PLC["PLC / Edge Gateway"] -->|"MQTT Sparkplug B or OPC UA"| BRK["Unified Namespace Broker"]
    SCADA["SCADA"] --> BRK
    BRK --> MES["MES / MOM"]
    BRK --> HIST["Historian"]
    BRK --> ANA["Analytics / Cloud"]
    BRK --> ERP["ERP Connector"]
```

[Inference: The UNS approach is gaining adoption, but its maturity, governance practices, and security posture vary widely between organizations and vendors.] Even with flatter data flows, the ISA-95 information models remain useful as a shared vocabulary for equipment, material, and production data, and the real-time control responsibilities of Level 1 are unchanged.

### Practical Application: Mapping a Plant to the Hierarchy

**Scenario:** A beverage plant wants to document its systems and identify integration gaps.

**Example (system inventory mapped to levels)**

| System | ISA-95 Level | Notes |
| --- | --- | --- |
| SAP-style ERP | 4 | Production orders and inventory |
| MES | 3 | Scheduling, genealogy, OEE |
| Plant historian | 3 (with collectors at 2) | Process data archive |
| LIMS | 3 | Quality sample results |
| SCADA servers and operator HMIs | 2 | Alarming, trending, setpoints |
| Line PLCs (filler, capper, palletizer) | 1 | Machine control, PackML states |
| Variable-frequency drives and servo drives | 1 (and 0 for the motors) | Motion and speed control |
| Safety PLC | 1 | Safety functions, kept independent |
| Sensors, valves, motors | 0 | Physical process |

**Gap analysis steps:**

1. List every system and place it at a level based on its function and time horizon, not on its vendor or hardware.
2. Draw every data flow between systems and note the protocol and direction.
3. Identify flows that skip levels or bypass the DMZ, and assess their security controls.
4. Identify manual data transfers (spreadsheets, re-keying) as candidates for automation through defined interfaces.
5. Define the master source for each data object (for example, ERP owns material master data, MES owns work order execution state).
6. Specify the exchanged objects using ISA-95 terminology so vendors and integrators share one vocabulary.

### Benefits of Using the Hierarchy and ISA-95

- Common vocabulary across engineering, IT, operations, and vendors
- Clear separation of responsibilities and time horizons
- Reduced custom integration effort through standard object models
- Better requirement specification for MES and integration projects
- A framework for network segmentation and security planning
- Easier migration and replacement of individual systems when interfaces are well defined

### Limitations and Common Pitfalls

- **Pyramid rigidity:** Real systems often have cross-level data flows, and strict level-by-level routing can add latency and complexity.
- **Boundary ambiguity:** Some systems (for example, a historian, batch engine, or edge platform) span more than one level.
- **Not a security standard:** The Purdue-style zoning is a design convention; the authoritative security framework is IEC 62443.
- **Confusing the two hierarchies:** The *functional levels* (0 to 4) and the *role-based equipment hierarchy* (enterprise, site, area, and so on) are different models.
- **Over-literal adoption:** Small plants may merge levels (for example, one platform serving as SCADA and MES-lite), which is acceptable if responsibilities remain clear.
- **Ignoring data ownership:** Without a defined master for each data object, synchronization conflicts and duplicated logic arise.
- **Treating upper-level data as trusted:** Controllers should validate inputs received from higher layers.
- **Assuming time horizons are fixed:** The time ranges are indicative; actual requirements depend on the process.

**Key Points**

- The automation hierarchy organizes systems into levels from the physical process (Level 0) up to business planning (Level 4), distinguished by function and time horizon.
- ISA-95 (IEC 62264) standardizes the enterprise-control integration interface, especially the Level 3 to Level 4 boundary, through functional, object, activity, and transaction models.
- PLCs, PACs, DCS controllers, and RTUs reside at Level 1, performing deterministic real-time control; SCADA and HMI reside at Level 2; MES/MOM at Level 3; ERP at Level 4.
- ISA-95 defines both a functional hierarchy (levels) and a separate role-based equipment hierarchy (enterprise, site, area, and below).
- The Purdue-style zoning model is commonly used to structure network segmentation, with an industrial DMZ between Levels 3 and 4, in alignment with IEC 62443 concepts.
- Modern IIoT patterns such as OPC UA, MQTT, edge computing, and the Unified Namespace relax the strict pyramid, yet the ISA-95 information models and Level 1 real-time responsibilities remain relevant.

**Conclusion**

The automation hierarchy and ISA-95 give engineers a shared structure for describing where functions, data, and responsibilities belong in an industrial enterprise. For PLC practitioners, the key takeaway is that the PLC occupies Level 1, where it must deliver deterministic control and safe behavior regardless of the state of higher layers, while exchanging well-defined data with supervisory, operations, and business systems. Understanding the levels, the equipment hierarchy, the standardized information models, and the zoning concepts used in security design enables clearer system documentation, more maintainable integrations, and more defensible architectures, even as modern data architectures flatten the traditional pyramid.

**Related Topics**

- ISA-88 batch control and the physical model
- MES and MOM functions and architecture
- B2MML and ISA-95 Part 5 transaction messaging
- OPC UA information modeling and companion specifications
- MQTT, Sparkplug B, and the Unified Namespace
- IEC 62443 zones and conduits
- Purdue Model network segmentation and industrial DMZ design
- RAMI 4.0 and the Industry 4.0 reference architecture
- PackML machine state model
- SCADA and HMI architecture
- Edge computing and virtualized controllers
- OEE and production performance analytics