## ISA 95 Models and Interfaces


### Overview

**ISA-95** (ANSI/ISA-95, with the international counterpart **IEC 62264**) is a family of standards that defines how enterprise business systems (ERP, supply chain, planning) integrate with manufacturing operations and control systems (MES/MOM, SCADA, PLC, DCS). It supplies a shared vocabulary, a set of information models, and standard interface definitions, so that "work order", "material lot", "equipment", and "production performance" mean the same thing on both sides of an integration.

For PLC practitioners, ISA-95 matters because the PLC is the source of most of the facts that flow upward: counts, states, consumption, timestamps, and quality results. It is also the receiver of the work definitions that flow downward: jobs, recipes, parameters, and commands. A well-structured PLC interface makes MES integration repeatable. An ad hoc one makes every project a custom mapping exercise.

The standard separates **what information is exchanged** (the object models) from **how it is exchanged** (messaging and transport). It is not a software product, a database schema, or a protocol, and it does not prescribe how a PLC program must be written.

**Key Points**

- ISA-95 organizes manufacturing into a **functional hierarchy** (Levels 0 to 4). Level 3 (manufacturing operations management) sits between the business layer and the control layer.
- Two interfaces carry most of the integration value: **Level 4 to Level 3** (business to manufacturing, defined by Part 5 transactions) and **Level 3 to Level 2** (operations to control, where PLCs live).
- A **role-based equipment hierarchy** (Enterprise, Site, Area, Work Center, Work Unit) provides consistent names for where production happens. It should drive tag naming, message topics, and data paths.
- The four **resource models** are Personnel, Equipment, Physical Asset, and Material. They are described with classes, definitions, properties, and capabilities, and they are the nouns of every message.
- The **operations models** follow one pattern: definition, schedule (requests), performance (responses), and capability. In the generic Part 4 form, the dispatchable unit sent to control is the **Job Order**, and the result returned is the **Job Response**.
- **Part 3** defines the activities MES performs: definition management, resource management, detailed scheduling, dispatching, execution management, data collection, tracking, and performance analysis. These are applied to Production, Maintenance, Quality, and Inventory operations.
- **B2MML** (an XML implementation from MESA) is the most common serialization of the ISA-95 models. **OPC UA** companion specifications and **MQTT-based namespaces** are increasingly used for the Level 3 to Level 2 side.
- Reliable interfaces need **idempotent commands, sequence numbers, UTC source timestamps, store-and-forward, and an identifier mapping strategy**.
- Treat ISA-95 as a menu. Adopt the subset (terms, hierarchy, job order and response, selected transactions) that the project needs, and document what was chosen.

---

### The ISA-95 Standard Family

| Part | Subject | Role in Integration |
| --- | --- | --- |
| Part 1 | Models and terminology | Functional hierarchy, equipment hierarchy, functional data flows, basic vocabulary. IEC counterpart: IEC 62264-1 |
| Part 2 | Object model attributes | Detailed attributes of the production-oriented object models (personnel, equipment, material, process segment, production schedule, and so on). IEC counterpart: IEC 62264-2 |
| Part 3 | Activity models of manufacturing operations management | Generic Level 3 activities and the data they exchange. IEC counterpart: IEC 62264-3 |
| Part 4 | Object models and attributes for manufacturing operations management integration | Generalizes the models for Production, Maintenance, Quality, and Inventory operations, and introduces Work Master, Work Schedule, Job Order, and Job Response. IEC counterpart: IEC 62264-4 |
| Part 5 | Business-to-manufacturing transactions | Verb-based transaction patterns (pull, push, publish) for exchanging Part 2 and Part 4 information. IEC counterpart: IEC 62264-5 |
| Part 6 | Messaging service model | Technology-neutral messaging services that transactions map onto. IEC counterpart: IEC 62264-6 |
| Part 7 | Alias service model | Mapping of identifiers for the same object across systems |
| Part 8 | Information exchange profiles | Profiles that constrain the models for specific exchange scenarios [Unverified: scope and publication status vary, check with ISA] |

Edition years, part titles, and IEC numbering change over time. Verify against the current ISA and IEC catalogs before citing a specific edition in a specification.

---

### Functional Hierarchy Model

The **functional hierarchy** (closely related to the Purdue Reference Model, which divides industrial systems into levels from the physical process up to enterprise business systems) divides functions into five levels. It is a model of functions, not of physical devices. One physical server or PLC can perform functions of more than one level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="820" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>ISA-95 Functional Hierarchy and Interfaces (svg_diagram)</title>
<rect x="0" y="0" width="820" height="520" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">ISA-95 Functional Hierarchy and Interfaces (svg_diagram)</text>
<text x="240" y="48" text-anchor="middle" font-size="12" fill="#555555">Level and typical systems</text>
<text x="640" y="48" text-anchor="middle" font-size="12" fill="#555555">Typical time frame</text>
<rect x="40" y="60" width="400" height="52" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="240" y="82" text-anchor="middle" font-weight="bold" fill="#111111">Level 4: Business Planning and Logistics</text>
<text x="240" y="101" text-anchor="middle" fill="#111111">ERP, supply chain, order management</text>
<text x="640" y="90" text-anchor="middle" fill="#111111">Months, weeks, days</text>
<line x1="420" y1="112" x2="420" y2="152" stroke="#333333" stroke-width="1.5" marker-start="url(#isaArr)" marker-end="url(#isaArr)" />
<text x="436" y="136" fill="#111111" font-size="11">Part 5 transactions (B2MML), typical DMZ or conduit</text>
<rect x="40" y="152" width="400" height="52" rx="6" fill="#fff9db" stroke="#f08c00" />
<text x="240" y="174" text-anchor="middle" font-weight="bold" fill="#111111">Level 3: Manufacturing Operations Management</text>
<text x="240" y="193" text-anchor="middle" fill="#111111">MES/MOM, scheduling, quality, maintenance, genealogy</text>
<text x="640" y="182" text-anchor="middle" fill="#111111">Days, shifts, hours, minutes, seconds</text>
<line x1="420" y1="204" x2="420" y2="244" stroke="#333333" stroke-width="1.5" marker-start="url(#isaArr)" marker-end="url(#isaArr)" />
<text x="436" y="228" fill="#111111" font-size="11">Job Order and Job Response (OPC UA, MQTT, database)</text>
<rect x="40" y="244" width="400" height="52" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="240" y="266" text-anchor="middle" font-weight="bold" fill="#111111">Level 2: Monitoring, Supervising, Automated Control</text>
<text x="240" y="285" text-anchor="middle" fill="#111111">PLC, DCS, SCADA, HMI</text>
<text x="640" y="274" text-anchor="middle" fill="#111111">Hours, minutes, seconds, subseconds</text>
<line x1="420" y1="296" x2="420" y2="336" stroke="#333333" stroke-width="1.5" marker-start="url(#isaArr)" marker-end="url(#isaArr)" />
<text x="436" y="320" fill="#111111" font-size="11">Fieldbus and I/O network, cyclic data</text>
<rect x="40" y="336" width="400" height="52" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="240" y="358" text-anchor="middle" font-weight="bold" fill="#111111">Level 1: Sensing and Manipulating</text>
<text x="240" y="377" text-anchor="middle" fill="#111111">Sensors, actuators, drives, I/O modules</text>
<text x="640" y="366" text-anchor="middle" fill="#111111">Seconds, subseconds</text>
<line x1="420" y1="388" x2="420" y2="428" stroke="#333333" stroke-width="1.5" marker-start="url(#isaArr)" marker-end="url(#isaArr)" />
<text x="436" y="412" fill="#111111" font-size="11">Physical signals</text>
<rect x="40" y="428" width="400" height="52" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="240" y="450" text-anchor="middle" font-weight="bold" fill="#111111">Level 0: The Production Process</text>
<text x="240" y="469" text-anchor="middle" fill="#111111">Machines, equipment, material being transformed</text>
<text x="640" y="458" text-anchor="middle" fill="#111111">Physical process dynamics</text>
<rect x="40" y="499" width="14" height="14" fill="#ebfbee" stroke="#2b8a3e" />
<text x="62" y="511" fill="#111111" font-size="12">Typical PLC and control domain (Levels 0 to 2)</text>
</svg>

#### Information Flowing Across the Level 4 and Level 3 Boundary

Part 1 groups the business-to-manufacturing exchange into four categories of information:

| Category | Direction | Content | Typical Trigger |
| --- | --- | --- | --- |
| Product definition | Level 4 to 3 (and 3 to 4) | Bills of material, routings, product-specific rules and parameters | Product introduction or change |
| Production capability | Level 3 to 4 | Available equipment, personnel, materials, and capacity | Periodic or on change |
| Production schedule | Level 4 to 3 | Production requests, quantities, due dates, priorities | Planning cycle, order release |
| Production performance | Level 3 to 4 | Actual quantities, consumption, yields, times, and quality | Order completion, periodic |

#### Information Flowing Across the Level 3 and Level 2 Boundary

| Direction | Typical Content | Typical Timing |
| --- | --- | --- |
| Level 3 to 2 (down) | Job orders, recipe or parameter sets, target quantities, material lot assignments, start/stop/pause/abort commands | Event-driven, seconds |
| Level 2 to 3 (up) | Job status, produced and scrapped counts, material consumed (by lot or by total), equipment states and downtime reasons, process values, alarms, quality measurements, timestamps | Event-driven plus periodic, sub-second to minutes |

The ISA-95 standard does not specify the Level 3 to Level 2 protocol. It specifies the information content, leaving the transport to the implementation. Level 2 to Level 1 interfaces are handled by fieldbus and I/O standards and are outside ISA-95's scope.

---

### Role-Based Equipment Hierarchy

The **role-based equipment hierarchy** gives every piece of production equipment a place in a consistent tree. "Role-based" means the levels describe the role an element plays in production, not a particular physical structure.

| Level | Meaning | Examples |
| --- | --- | --- |
| Enterprise | The whole company | "Acme" |
| Site | A physical manufacturing location | "Lisbon" |
| Area | A grouping of related production within a site, often by process or building | "Packaging" |
| Work Center | A collection of equipment performing a production function | Process Cell, Production Unit, Production Line, Storage Zone |
| Work Unit | An individual piece of equipment or a cell inside a work center | Unit, Work Cell, Storage Unit |

Work center and work unit types correspond to production styles:

| Production Style | Work Center | Work Unit |
| --- | --- | --- |
| Batch | Process Cell | Unit |
| Continuous | Production Unit | Unit |
| Discrete / repetitive | Production Line | Work Cell |
| Storage and movement | Storage Zone | Storage Unit |

**Relationship to IEC 61512 (ISA-88).** The batch control standard IEC 61512 defines a physical model of Enterprise, Site, Area, Process Cell, Unit, Equipment Module, and Control Module. The upper levels line up with ISA-95. Equipment Modules and Control Modules sit below the work-unit granularity ISA-95 normally exchanges, and they are typically implemented as PLC program modules.

#### Using the Hierarchy in the PLC and Namespace

The hierarchy is most valuable when it is applied consistently to identifiers:

| ISA-95 Element | PLC / Integration Construct | Example |
| --- | --- | --- |
| Site, Area | Namespace prefix, historian path, MQTT topic levels | `Acme/Lisbon/Packaging` |
| Production Line | A PLC program or task group, or a UDT instance for line-level state | `Line3` |
| Work Cell / Unit | A machine-level UDT instance exposing the standard interface | `Filler01` |
| Equipment property | A tag in the UDT with a documented unit and range | `Filler01.SpeedSetpoint` |
| Equipment capability and state | Mode and state tags (for example, PackML states) | `Filler01.State` |

A full equipment identifier, for example `Acme/Lisbon/Packaging/Line3/Filler01`, should be identical in the MES equipment model, the historian, the PLC interface (as a constant or configuration string), and every message. Mismatched names for the same machine are one of the most common integration defects.

---

### Resource Models

Part 2 and Part 4 describe four categories of resources that production consumes, uses, or involves:

| Resource | Class | Definition / Instance | Typical PLC-Relevant Information |
| --- | --- | --- | --- |
| Personnel | Personnel Class (roles, skills) | Person | Operator or supervisor ID for authorizations, usually supplied by MES or HMI login, not by the PLC |
| Equipment | Equipment Class | Equipment (the specific machine) | State, mode, capabilities, equipment properties, running and downtime times |
| Physical Asset | Physical Asset Class | Physical Asset (tooling, molds, fixtures) | Tool ID and usage counts, calibration status |
| Material | Material Class | Material Definition, Material Lot, Material Sublot | Lot IDs read by scanner or entered by operator, consumption quantities, produced quantities |

Each resource has the same structural pattern:

- A **Class** groups resources sharing properties (for example, "Filler Machines" or "Resin Materials").
- A **Definition or specific instance** describes one concrete resource (a particular filler, or the material "FG-2001").
- **Properties** are named, typed, unit-bearing attributes (for example, nominal speed, viscosity, or mold cavity count).
- **Capability** describes what the resource can currently do or supply (for example, a machine available for production at a given time).
- A **Lot** (and **Sublot**) is a specific quantity of material with its own identity, which is the basis of traceability and genealogy.

**Equipment versus Physical Asset.** Equipment is the long-lived, role-bearing machine in the hierarchy. A physical asset is a trackable physical item (such as a mold or a pallet) that can be mounted on equipment. Many plants simplify by modeling only equipment, but tooling-dependent processes benefit from the distinction.

---

### Operations Management Information Model

Part 2 describes the production-oriented models, which use names such as Product Definition, Production Schedule, Production Request, Segment Requirement, and Production Performance. Part 4 generalizes them so that the same structure serves Production, Maintenance, Quality, and Inventory operations.

#### Part 2 and Part 4 Naming

| Concept | Part 2 Production Terminology | Part 4 Generic Terminology |
| --- | --- | --- |
| Reusable description of the work | Product Definition, Product Segment | Work Master |
| The set of work requested | Production Schedule | Work Schedule |
| One requested unit of work | Production Request | Work Request |
| A part of a request assigned to a segment | Segment Requirement | Job Order (the dispatchable unit sent toward control) |
| Result of a request | Production Response | Work Response |
| Result for a segment | Segment Response | Job Response |
| Collected results | Production Performance | Work Performance |
| What can be produced and when | Production Capability | Work Capability |

The **Process Segment** model describes a logical grouping of resources (equipment, personnel, material) needed to perform a step in production. It sits between the product definition and the equipment that executes it.

#### Object Flow

```mermaid
flowchart LR
    WM["Work Master: reusable template of work"] --> WD["Work Directive: master with job-specific parameters"]
    WSC["Work Schedule: set of work requests"] --> WRQ["Work Request: one requested unit of work"]
    WRQ --> JO["Job Order: dispatchable unit for one segment"]
    WD -.->|"references"| JO
    JO --> JR["Job Response: actuals for the segment"]
    JR --> WRS["Work Response: result of the request"]
    WRS --> WP["Work Performance: collected results"]
    CAP["Work Capability: what can be done and when"] -.-> WSC
    RES["Resources: Personnel, Equipment, Physical Asset, Material"] -.->|"required by"| JO
    RES -.->|"actually used in"| JR
```

How this maps to what a PLC sees:

- A **Job Order** carries the parameters the machine needs: what product or recipe, how many, which material lots, and which equipment.
- The PLC, the machine, or a gateway fills the corresponding **Job Response** with start time, end time, quantities produced and scrapped, material consumed, and events.
- **Requirements versus actuals.** Each resource appears twice: as a *requirement* in the order (what was planned) and as an *actual* in the response (what was really used). Comparing them is the basis of yield and variance reporting.

---

### Activity Models

**Part 3** defines the activities that make up manufacturing operations management at Level 3. The same eight generic activities apply to each operations category:

| Activity | Purpose | Typical PLC-Side Touchpoint |
| --- | --- | --- |
| Definition management | Maintains work masters, recipes, and rules | Recipe or parameter sets downloaded to PLC, version identifiers reported back |
| Resource management | Tracks availability and status of equipment, personnel, and materials | Machine state, mode, and readiness tags |
| Detailed scheduling | Sequences work on specific resources within the Level 4 schedule | Rarely PLC-resident, but results appear as queued job orders |
| Dispatching | Releases work to execution | Job order delivered to the PLC interface |
| Execution management | Starts, monitors, pauses, and completes work | Command and handshake logic, job state machine |
| Data collection | Gathers production data from the process | Counters, consumption, process values, timestamps |
| Tracking | Maintains history and genealogy of what happened | Lot IDs, serial numbers, scanned codes |
| Performance analysis | Computes KPIs and compares with targets | Inputs to OEE and yield (state times, good and scrap counts) |

The four operations categories are:

| Category | Scope | PLC-Related Examples |
| --- | --- | --- |
| Production | Making product | Counts, cycle times, recipe execution |
| Maintenance | Keeping equipment capable | Run hours, cycle counters, fault history |
| Quality | Verifying product and process | Inspection results, in-process measurements, test pass/fail |
| Inventory | Moving and storing material | Weighed quantities, lot transfers, AS/RS events |

Most PLC projects touch Production and Quality directly and feed Maintenance and Inventory with counters and events.

---

### Interfaces and Integration Patterns

#### Business-to-Manufacturing Transactions (Part 5)

Part 5 defines how the Part 2 and Part 4 objects are exchanged using transaction patterns built from verbs. Typical verbs in this model include Get, Show, Process, Change, Cancel, Sync, Respond, and Acknowledge [verify the exact verb set in the edition in use]. The patterns are:

| Pattern | Flow | Example |
| --- | --- | --- |
| Pull | Requester sends Get, provider returns Show | MES requests the current product definition from ERP |
| Push | Sender sends Process (or Change, Cancel), receiver returns an Acknowledge or Respond | ERP pushes a production schedule to MES |
| Publish | Sender sends Sync when data changes, without a prior request | MES publishes completed production performance |

Each transaction carries a **noun** (for example, ProductionSchedule, ProductionPerformance, MaterialDefinition), so a message such as "ProcessProductionSchedule" or "ShowProductionPerformance" combines verb and noun.

#### B2MML

**B2MML** (Business To Manufacturing Markup Language, maintained by MESA International) is the widely used XML Schema implementation of the ISA-95 models. It provides schema definitions for the objects and the transaction wrappers. Names and structure differ somewhat between B2MML versions, so always generate and validate against the schema version both parties have agreed on.

**Example**

**Illustrative B2MML-style production schedule push (element names vary by version)**

```xml
<ProcessProductionSchedule xmlns="http://www.mesa.org/xml/B2MML">
  <ProductionSchedule>
    <ID>SCHED-2026-W47</ID>
    <StartTime>2026-11-17T06:00:00Z</StartTime>
    <EndTime>2026-11-17T18:00:00Z</EndTime>
    <ProductionRequest>
      <ID>PO-4500123</ID>
      <Description>Fill and pack 10000 units, product FG-2001</Description>
      <Priority>1</Priority>
      <StartTime>2026-11-17T06:00:00Z</StartTime>
      <EndTime>2026-11-17T12:00:00Z</EndTime>
      <SegmentRequirement>
        <ID>PO-4500123-10-FILL</ID>
        <ProcessSegmentID>FILL</ProcessSegmentID>
        <EquipmentRequirement>
          <EquipmentID>Acme/Lisbon/Packaging/Line3/Filler01</EquipmentID>
        </EquipmentRequirement>
        <MaterialRequirement>
          <MaterialDefinitionID>FG-2001</MaterialDefinitionID>
          <MaterialUse>Produced</MaterialUse>
          <Quantity>
            <QuantityString>10000</QuantityString>
            <UnitOfMeasure>each</UnitOfMeasure>
          </Quantity>
        </MaterialRequirement>
        <ProductionParameter>
          <ID>RecipeId</ID>
          <Value>
            <ValueString>2001</ValueString>
            <DataType>integer</DataType>
          </Value>
        </ProductionParameter>
      </SegmentRequirement>
    </ProductionRequest>
  </ProductionSchedule>
</ProcessProductionSchedule>
```

PLCs do not parse XML in practice. An MES or gateway translates the schedule into a simpler job order payload for the controller, and translates the PLC's status into the corresponding performance message.

#### Messaging and Alias Services (Parts 6 and 7)

- **Part 6, messaging service model**, describes technology-neutral messaging services (for example, point-to-point and publish/subscribe exchange). Implementations map them onto concrete technologies such as message brokers, web services, or MQTT.
- **Part 7, alias service model**, addresses a practical problem: the same material, equipment, or work order has different identifiers in ERP, MES, the PLC program, and the historian. An alias service holds the mapping so that each system can use its own identifiers and still be reconciled.

**Example**

A single filling machine has four identities. The mapping is maintained centrally rather than hard-coded in each system:

| System | Identifier |
| --- | --- |
| ERP | Work center `WC-L3-FIL` |
| MES | Equipment `Acme/Lisbon/Packaging/Line3/Filler01` |
| PLC | Program instance `Line3.Filler01` |
| Historian | Tag prefix `LIS.PKG.L3.FIL01` |

#### Level 3 to Level 2 Interface Options

| Pattern | How It Works | Strengths | Cautions |
| --- | --- | --- | --- |
| OPC UA client/server | MES or a gateway reads and writes a defined set of PLC nodes, or calls methods | Typed data, security, browsable information model | PLC must expose the nodes, client must handle reconnect and subscriptions |
| OPC UA with an ISA-95 information model | PLC or gateway exposes Job Order and Job Response objects per a companion specification | Standardized structure and state machine | PLC or gateway support varies, verify spec version and product support |
| MQTT with a unified namespace | Equipment publishes status and consumes commands on topics whose path follows the equipment hierarchy | Decoupled, scalable, easy fan-out | Needs QoS, retained-message, and sequencing discipline, no built-in transaction semantics |
| Database staging | MES and PLC gateway exchange rows in a staging table | Simple, auditable, tolerant of outages | Polling latency, schema ownership, locking |
| REST or web services via gateway | Gateway exposes job APIs and translates to PLC tags | Familiar to IT, firewall-friendly | Gateway becomes a critical component, needs buffering |
| Direct tag mapping over a fieldbus or native protocol | Handshake words exchanged cyclically | Deterministic, no extra software | Limited payload size, fixed structure, tight coupling |

Relevant companion specifications include OPC UA for ISA-95 (a common object model and a Job Control specification from the OPC Foundation) [verify the current specification numbers and PLC product support before committing to them].

**Unified Namespace (UNS) refresher.** A UNS is an architecture pattern, not part of ISA-95, in which all systems publish and subscribe on one shared, hierarchical message namespace. It commonly reuses the ISA-95 equipment hierarchy for the topic path:

```plaintext
acme/lisbon/packaging/line3/filler01/job/order       (MES to PLC, command)
acme/lisbon/packaging/line3/filler01/job/response    (PLC to MES, result)
acme/lisbon/packaging/line3/filler01/status/state    (PLC to all, machine state)
```

Sparkplug B, a common MQTT payload specification for industrial use, defines its own topic structure (group, edge node, device), so a mapping between it and the ISA-95 path is needed if both are in use.

---

### PLC-Side Implementation

#### A Standard Job Interface

A job interface defines a fixed structure that every machine implements the same way, so the MES integration is configured once per machine instead of coded once per machine. The design goals are:

- **Idempotent commands.** A repeated or replayed command must not repeat its effect.
- **Explicit acknowledgement.** The MES must be able to tell whether the PLC accepted or rejected a command, and why.
- **Cold-start safety.** A PLC restart must not replay a stale command left in the interface.
- **State owned by the PLC.** The MES requests transitions, and the PLC decides whether they are allowed.

A typical job state set (Idle, Accepted, Running, Paused, Ended, Aborted) mirrors the OPC UA Job Control concept, which defines its own state machine and command set [verify names against the specification version].

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Accepted: Load with valid job
    Accepted --> Running: Start and machine ready
    Running --> Paused: Pause or fault
    Paused --> Running: Resume and machine ready
    Running --> Ended: Target quantity reached
    Accepted --> Aborted: Abort
    Running --> Aborted: Abort
    Paused --> Aborted: Abort
    Ended --> Idle: Clear
    Aborted --> Idle: Clear
```

**Example**

**Structured Text: job interface with sequence-number handshake**

This is vendor-neutral code. `FC_ReadUtcNs` is a wrapper you bind to the platform's UTC time read, returning nanoseconds since 1970-01-01. Verify enum scoping and `STRING` handling for the target runtime.

```pascal
TYPE E_JobState :
(
    JS_IDLE     := 0,   // no job loaded
    JS_ACCEPTED := 1,   // job validated, waiting for start
    JS_RUNNING  := 2,
    JS_PAUSED   := 3,
    JS_ENDED    := 4,   // target reached, waiting for MES to clear
    JS_ABORTED  := 5    // aborted, waiting for MES to clear
) USINT;
END_TYPE

TYPE E_JobCmd :
(
    JC_NONE := 0, JC_LOAD := 1, JC_START := 2, JC_PAUSE := 3,
    JC_RESUME := 4, JC_ABORT := 5, JC_CLEAR := 6
) USINT;
END_TYPE

TYPE E_JobResult :
(
    JR_OK := 0, JR_REJ_BUSY := 1, JR_REJ_INVALID := 2,
    JR_REJ_STATE := 3, JR_REJ_NOT_READY := 4
) USINT;
END_TYPE

TYPE ST_JobOrder :
STRUCT
    JobId     : STRING[40];
    RecipeId  : UINT;
    TargetQty : UDINT;
END_STRUCT
END_TYPE

TYPE ST_MesCommand :
STRUCT
    CmdSeq : UDINT;        // MES writes Cmd and Job first, then increments CmdSeq last
    Cmd    : E_JobCmd;
    Job    : ST_JobOrder;  // valid with JC_LOAD
END_STRUCT
END_TYPE

TYPE ST_PlcStatus :
STRUCT
    AckSeq       : UDINT;      // equals the last CmdSeq the PLC processed
    Result       : E_JobResult;
    State        : E_JobState;
    JobId        : STRING[40];
    GoodQty      : UDINT;
    ScrapQty     : UDINT;
    StartTsUtcNs : ULINT;
    EndTsUtcNs   : ULINT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_MesJobInterface
VAR_INPUT
    stCmd         : ST_MesCommand;  // written by MES or gateway
    bMachineReady : BOOL;           // machine able to run
    bFault        : BOOL;           // machine fault active
    nGoodCount    : UDINT;          // cumulative counter from machine logic
    nScrapCount   : UDINT;          // cumulative counter from machine logic
END_VAR
VAR_OUTPUT
    stStatus      : ST_PlcStatus;   // read by MES or gateway
    bRun          : BOOL;           // permission for the machine to produce
END_VAR
VAR
    bInit      : BOOL := TRUE;
    nLastSeq   : UDINT;
    nGoodBase  : UDINT;
    nScrapBase : UDINT;
    stJob      : ST_JobOrder;
END_VAR

// Cold start: adopt the sequence number currently in the interface WITHOUT executing it,
// so a command left in the MES tags is not replayed after a restart.
IF bInit THEN
    nLastSeq        := stCmd.CmdSeq;
    stStatus.AckSeq := stCmd.CmdSeq;
    bInit           := FALSE;
END_IF

// A changed sequence number means a new command (inequality also tolerates counter wrap)
IF stCmd.CmdSeq <> nLastSeq THEN
    nLastSeq        := stCmd.CmdSeq;
    stStatus.Result := E_JobResult.JR_OK;

    CASE stCmd.Cmd OF
        E_JobCmd.JC_LOAD:
            IF stStatus.State <> E_JobState.JS_IDLE THEN
                stStatus.Result := E_JobResult.JR_REJ_BUSY;
            ELSIF (stCmd.Job.TargetQty = 0) OR (stCmd.Job.RecipeId = 0) THEN
                stStatus.Result := E_JobResult.JR_REJ_INVALID;
            ELSE
                stJob            := stCmd.Job;
                stStatus.JobId   := stJob.JobId;
                stStatus.GoodQty := 0;
                stStatus.ScrapQty := 0;
                stStatus.StartTsUtcNs := 0;
                stStatus.EndTsUtcNs   := 0;
                nGoodBase        := nGoodCount;
                nScrapBase       := nScrapCount;
                stStatus.State   := E_JobState.JS_ACCEPTED;
            END_IF

        E_JobCmd.JC_START, E_JobCmd.JC_RESUME:
            IF (stStatus.State = E_JobState.JS_ACCEPTED) OR (stStatus.State = E_JobState.JS_PAUSED) THEN
                IF bMachineReady AND NOT bFault THEN
                    IF stStatus.State = E_JobState.JS_ACCEPTED THEN
                        stStatus.StartTsUtcNs := FC_ReadUtcNs();
                    END_IF
                    stStatus.State := E_JobState.JS_RUNNING;
                ELSE
                    stStatus.Result := E_JobResult.JR_REJ_NOT_READY;
                END_IF
            ELSE
                stStatus.Result := E_JobResult.JR_REJ_STATE;
            END_IF

        E_JobCmd.JC_PAUSE:
            IF stStatus.State = E_JobState.JS_RUNNING THEN
                stStatus.State := E_JobState.JS_PAUSED;
            ELSE
                stStatus.Result := E_JobResult.JR_REJ_STATE;
            END_IF

        E_JobCmd.JC_ABORT:
            IF (stStatus.State = E_JobState.JS_ACCEPTED) OR (stStatus.State = E_JobState.JS_RUNNING)
               OR (stStatus.State = E_JobState.JS_PAUSED) THEN
                stStatus.EndTsUtcNs := FC_ReadUtcNs();
                stStatus.State      := E_JobState.JS_ABORTED;
            ELSE
                stStatus.Result := E_JobResult.JR_REJ_STATE;
            END_IF

        E_JobCmd.JC_CLEAR:
            IF (stStatus.State = E_JobState.JS_ENDED) OR (stStatus.State = E_JobState.JS_ABORTED) THEN
                stStatus.JobId := '';
                stStatus.State := E_JobState.JS_IDLE;
            ELSE
                stStatus.Result := E_JobResult.JR_REJ_STATE;
            END_IF
    END_CASE

    stStatus.AckSeq := nLastSeq;   // acknowledge after the result is set
END_IF

// Machine-driven behavior
IF stStatus.State = E_JobState.JS_RUNNING AND bFault THEN
    stStatus.State := E_JobState.JS_PAUSED;    // policy choice: fault interrupts the job
END_IF

IF (stStatus.State = E_JobState.JS_RUNNING) OR (stStatus.State = E_JobState.JS_PAUSED) THEN
    stStatus.GoodQty  := nGoodCount  - nGoodBase;    // unsigned subtraction tolerates counter wrap
    stStatus.ScrapQty := nScrapCount - nScrapBase;
END_IF

IF (stStatus.State = E_JobState.JS_RUNNING) AND (stStatus.GoodQty >= stJob.TargetQty) THEN
    stStatus.EndTsUtcNs := FC_ReadUtcNs();
    stStatus.State      := E_JobState.JS_ENDED;
END_IF

bRun := (stStatus.State = E_JobState.JS_RUNNING);
```

Notes on the design:

- The MES writes the job content first and increments `CmdSeq` last, and the PLC should copy the command structure once at the start of the task, so a half-written command is not processed. If the transport cannot write a structure atomically, use a method call or a message-based interface instead.
- The MES waits for `AckSeq = CmdSeq`, then reads `Result`. If no acknowledgement arrives before a timeout, the MES should read `State` and `JobId` to find out what happened before deciding whether to send the command again. Retrying with the same sequence number has no effect, which is the point.
- The PLC enforces the transition rules. A start command in the wrong state is rejected with a reason, rather than silently ignored or blindly executed.
- Whether a fault pauses the job, aborts it, or only flags it is a documented design decision, and it depends on the process.
- Retaining the job state across power cycles is optional. If the state is retained, the cold-start rule above still applies to the command sequence number.

**Output**

A typical exchange, as seen in the interface tags:

| Step | MES Writes (`CmdSeq`, `Cmd`) | PLC Reports (`AckSeq`, `Result`, `State`) |
| --- | --- | --- |
| Initial | 57, JC_CLEAR (already processed) | 57, OK, Idle |
| Load job | 58, JC_LOAD with job `PO-4500123-10-FILL` | 58, OK, Accepted |
| Start | 59, JC_START | 59, OK, Running |
| Duplicate start (retry) | 59, JC_START (unchanged) | 59, OK, Running (not re-executed) |
| Target reached | (no command) | 59, OK, Ended |
| Clear | 60, JC_CLEAR | 60, OK, Idle |

#### End-to-End Order Flow

```mermaid
sequenceDiagram
    participant ERP as ERP (Level 4)
    participant MES as MES (Level 3)
    participant PLC as PLC (Level 2)
    participant HIST as Historian
    ERP->>MES: ProcessProductionSchedule (PO-4500123)
    MES-->>ERP: Acknowledge
    MES->>MES: Detailed scheduling and dispatching
    MES->>PLC: Load job order (CmdSeq 58)
    PLC-->>MES: AckSeq 58, Result OK, State Accepted
    MES->>PLC: Start (CmdSeq 59)
    PLC-->>MES: AckSeq 59, State Running
    PLC->>HIST: Counts, states, UTC timestamps
    PLC-->>MES: State Ended, GoodQty, ScrapQty, timestamps
    MES->>MES: Data collection, tracking, performance analysis
    MES->>ERP: ShowProductionPerformance (actuals)
    MES->>PLC: Clear (CmdSeq 60)
    PLC-->>MES: AckSeq 60, State Idle
```

#### Mapping ISA-95 Concepts to PLC Constructs

| ISA-95 Concept | PLC or Interface Construct |
| --- | --- |
| Equipment (Work Cell, Unit) | Machine UDT instance with a configured equipment ID |
| Equipment Class | A UDT or function block type reused across identical machines |
| Equipment Property | Parameter or setpoint tag with unit and limits |
| Equipment Capability and status | Mode and state tags (for example, PackML state), readiness flags |
| Job Order | Command and job structure (`ST_MesCommand`) |
| Job Order parameters | `RecipeId`, targets, setpoints, limits |
| Job Response | Status and result structure (`ST_PlcStatus`) |
| Material Lot (consumed or produced) | Lot ID strings plus quantities per lot, or raw consumption counters mapped to lots by MES |
| Segment Response quantity | `GoodQty`, `ScrapQty` |
| Segment start and end times | `StartTsUtcNs`, `EndTsUtcNs` |
| Equipment state change event | Timestamped state change record with reason code |
| Work Master (recipe) | Recipe or parameter set in PLC memory, with a version identifier reported to MES |

**PackML refresher.** PackML (an OMAC guideline, aligned with ISA-88 concepts) defines a standard machine state model (for example Idle, Starting, Execute, Held, Stopped, Aborted) and standard tags. Using it for machine state lets MES derive availability and downtime categories consistently across machines from different vendors. A common mapping classifies Execute as productive time, Idle, Held, and Suspended as standby or waiting, and Stopped and Aborted as downtime, though classification rules should be agreed per plant.

#### Job Response as a Message

A gateway can convert the PLC status into a message. The JSON structure below is a simplified illustration inspired by the Job Response concept, not a normative schema.

```python
from datetime import datetime, timezone

STATE_NAMES = {0: "Idle", 1: "Accepted", 2: "Running", 3: "Paused", 4: "Ended", 5: "Aborted"}

def ns_to_iso(ts_ns: int) -> str:
    secs, ns = divmod(ts_ns, 1_000_000_000)
    dt = datetime.fromtimestamp(secs, tz=timezone.utc)
    return dt.strftime("%Y-%m-%dT%H:%M:%S") + f".{ns // 1_000_000:03d}Z"

def build_job_response(equipment_id: str, product_id: str, status: dict) -> dict:
    """Convert a PLC status snapshot into a job-response-style message."""
    good, scrap = status["good_qty"], status["scrap_qty"]
    msg = {
        "jobOrderId": status["job_id"],
        "equipmentId": equipment_id,
        "state": STATE_NAMES[status["state"]],
        "sourceSeq": status["ack_seq"],
        "materialActual": [
            {"materialDefinitionId": product_id, "use": "Produced", "quality": "good",
             "quantity": good, "unit": "each"},
            {"materialDefinitionId": product_id, "use": "Produced", "quality": "scrap",
             "quantity": scrap, "unit": "each"},
        ],
    }
    if status["start_ts_ns"]:
        msg["startTime"] = ns_to_iso(status["start_ts_ns"])
    if status["end_ts_ns"]:
        msg["endTime"] = ns_to_iso(status["end_ts_ns"])
    return msg
```

**Output**

For a completed job, the message might look like this (values are illustrative):

```plaintext
{
  "jobOrderId": "PO-4500123-10-FILL",
  "equipmentId": "Acme/Lisbon/Packaging/Line3/Filler01",
  "state": "Ended",
  "sourceSeq": 59,
  "materialActual": [
    {"materialDefinitionId": "FG-2001", "use": "Produced", "quality": "good",  "quantity": 10000, "unit": "each"},
    {"materialDefinitionId": "FG-2001", "use": "Produced", "quality": "scrap", "quantity": 112,   "unit": "each"}
  ],
  "startTime": "2026-11-17T06:05:12.304Z",
  "endTime": "2026-11-17T08:41:50.118Z"
}
```

---

### Worked Example: From Counters to Production Performance

Using the message above:

- **Duration:** from 06:05:12.304 to 08:41:50.118 is 2 h 36 min 37.814 s, which is 9397.814 s.
- **Good output rate:** $10000 / 9397.814 \approx 1.064$ units per second, or about 63.8 units per minute.
- **Total produced:** $10000 + 112 = 10112$ units.
- **Scrap rate:** $112 / 10112 \approx 1.11\%$.
- **Quality factor:** $10000 / 10112 \approx 98.89\%$.

MES then returns a performance message to ERP with the good quantity, scrap quantity, material consumed, and actual start and end. It also keeps the finer-grained history (state changes, downtime reasons) for performance analysis.

#### OEE from ISA-95 Data

**Overall Equipment Effectiveness (OEE)** is a widely used KPI built from three factors (KPI definitions are also standardized in ISO 22400):

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{N_{total} \cdot t_{ideal}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$

Here $A$ is availability, $P$ is performance, $Q$ is quality, $T_{planned}$ is planned production time, $T_{run}$ is run time (planned time minus downtime), $N_{total}$ is total units produced, $t_{ideal}$ is the ideal cycle time per unit, and $N_{good}$ is good units.

**Example**

Planned time is 480 min, downtime is 48 min, so $T_{run} = 432$ min. The ideal cycle time is 0.5 min per unit, with 756 units produced, of which 740 are good:

$$A = \frac{432}{480} = 0.900 \qquad P = \frac{756 \times 0.5}{432} = 0.875 \qquad Q = \frac{740}{756} \approx 0.979$$



$$OEE = 0.900 \times 0.875 \times 0.979 \approx 0.771$$

The result is about 77.1%. A shortcut check gives the same value: $\frac{N_{good} \cdot t_{ideal}}{T_{planned}} = \frac{740 \times 0.5}{480} \approx 0.771$.

The PLC contributes the inputs: reliable state timestamps (for $T_{run}$ and downtime reasons), cumulative good and scrap counters (for $N_{good}$ and $N_{total}$), and a stable ideal-rate parameter owned by the MES or product definition.

---

### Reliability, Time, and Identity in the Interface

The models define content. The interface must also preserve its trustworthiness.

- **Timestamps.** Send UTC timestamps captured as close to the source as possible, with the event time kept separate from the message arrival time. Clocks across PLCs, gateways, and the MES must be synchronized (for example with NTP or PTP). Without that, sequences of events and durations in the Job Response are unreliable.
- **Sequence numbers and idempotency.** Every command and every response stream needs a sequence number or unique ID so that duplicates are ignored and gaps are detected.
- **Store-and-forward.** When Level 2 to Level 3 communication fails, the producer buffers records and resends them with their original timestamps. The receiver must accept late data, using the source time.
- **Counters instead of rates.** Send cumulative or per-job counts rather than instantaneous values for quantities, so a lost message does not lose production.
- **Consistent identity.** Maintain the alias mapping for equipment, material, and order identifiers. Reject messages with unknown identifiers explicitly, rather than silently dropping them.
- **System of record.** Decide which system owns each kind of data:

| Data | Typical System of Record |
| --- | --- |
| Customer orders, material master | ERP |
| Equipment model, work masters, recipes | MES (or batch system), under change control |
| PLC parameters and logic | Engineering, under configuration management |
| Production counts and machine states | PLC (source), MES (aggregated record) |
| Lot genealogy | MES |

---

### Security and Validation

#### Security

- Place Level 3 systems and the Level 4 interface behind a **DMZ** or controlled conduit, following IEC 62443 zone-and-conduit thinking (grouping assets into security zones with controlled connections between them).
- Use authenticated, encrypted transport (OPC UA SignAndEncrypt, TLS for MQTT and web services) with certificate management.
- Give the MES **write access only to the job interface**, not to arbitrary PLC tags.
- **Validate in the PLC.** Check ranges, state, and limits on every received parameter. The PLC should never trust an upstream system to enforce its safe operating limits.
- Keep safety functions independent of the MES interface. Job commands must never be able to override safety logic.
- Log commands, rejections, and parameter changes with user or system identity and UTC time.

#### Validation Tests

| Test | Expected Result |
| --- | --- |
| Valid load, start, complete, clear sequence | States follow the model, counts match the machine |
| Duplicate command (same `CmdSeq`) | Not re-executed, acknowledgement unchanged |
| Command in wrong state | Rejected with a result code, state unchanged |
| Invalid job (zero quantity, unknown recipe) | Rejected with `JR_REJ_INVALID` |
| PLC cold start with a stale command in the interface | Command not replayed |
| Communication loss during a running job | Job continues or pauses per design, data buffered and delivered on recovery |
| MES restart | Re-reads PLC state and resumes without duplicating commands |
| Counter wrap | Quantities remain correct |
| Parameter outside limits | Rejected and logged |
| Clock step or unsynchronized clock | Flagged, timestamps handled per policy |
| Schema validation of outbound messages | Messages conform to the agreed schema version |
| Unknown or mismatched identifiers | Reported and rejected, not silently dropped |

---

### Troubleshooting and Common Pitfalls

| Symptom | Likely Cause | Check / Fix |
| --- | --- | --- |
| Machine starts a job unexpectedly after a restart | Stale command replayed at cold start | Adopt the current `CmdSeq` without executing on the first scan |
| Duplicate production in MES | Retransmitted response treated as new | Use unique response IDs and sequence numbers, make receivers idempotent |
| MES and ERP quantities disagree | Different treatment of scrap, rework, or units of measure | Agree definitions, convert units explicitly, report good and scrap separately |
| Equipment appears as "unknown" in MES | Naming mismatch between systems | Maintain an alias map, use one equipment ID standard |
| Job never leaves Accepted | Machine never ready, or start rejected | Read `Result` and readiness tags, log rejection reasons |
| Counts reset to zero mid-job | Counter not retentive, or machine counter reset by operator | Use baselines and cumulative counters, handle resets explicitly |
| Downtime reasons missing | State changes not timestamped or reason not captured | Log state transitions with reason codes at the source |
| Durations or OEE look wrong | Unsynchronized clocks, local time used, or DST changes | Use UTC and synchronized time sources |
| Data lost after a network outage | No buffering, or buffer released before acknowledgement | Store-and-forward with acknowledged release |
| Different machines report the same event differently | Per-project custom interfaces | Standardize a reusable interface UDT and state model |
| B2MML messages rejected by the receiver | Schema version mismatch or invalid content | Validate against the agreed schema, version the interface |
| Interface works in test but not on the plant network | Firewall, DMZ, or certificate issues | Verify required ports, certificates, and allowed flows |

---

### Best Practices Checklist

- Choose the ISA-95 subset in scope (hierarchy, resources, job order and response, selected transactions) and document it.
- Use one equipment hierarchy and identifier standard across PLC, MES, historian, and messages.
- Define a reusable PLC job interface (UDT, state machine, result codes) and implement it identically on every machine.
- Make commands idempotent with sequence numbers, acknowledge them explicitly, and reject invalid requests with reasons.
- Protect against cold-start replay, partial writes, and counter wrap.
- Report requirements versus actuals, with quantities by quality class and material lot where traceability is required.
- Send UTC source timestamps from synchronized clocks, and keep event time separate from arrival time.
- Buffer and resend data after outages, and design receivers to accept late and duplicate data.
- Maintain an identifier alias strategy and define the system of record for each data type.
- Validate all parameters in the PLC, keep safety logic independent, and restrict MES write access.
- Use schema validation and versioning for messages (for example B2MML, JSON, or OPC UA information models).
- Test failure scenarios (outages, restarts, duplicates, wrong-state commands) as part of commissioning.
- Treat standard edition, B2MML version, and OPC UA companion specification details as version-dependent and confirm against current documents.

**Conclusion**

ISA-95 gives PLC-based automation a common language for connecting to business and operations systems. Its functional hierarchy places the controller in Level 2 beneath MES. Its equipment hierarchy supplies consistent names and structure. Its resource and operations models define the vocabulary of orders, jobs, materials, equipment, and performance. Its activity and transaction models describe what MES does and how information moves. In practice, the strongest implementations pair these models with disciplined interface engineering: a standard job interface on every machine, idempotent and acknowledged commands, UTC timestamps, store-and-forward delivery, and a managed identifier mapping. Adopted selectively and verified through failure testing, ISA-95 turns machine counters and states into trustworthy production records without rebuilding the integration for every project.

**Related Topics**

- ISA-88 (IEC 61512) batch control, recipe models, and their relationship to ISA-95 work masters
- PackML state model and PackTags for standardized machine data
- OPC UA information models, including ISA-95 Common Object Model and Job Control companion specifications
- Unified Namespace architecture with MQTT and Sparkplug B
- B2MML schema versions, validation, and ERP-MES integration patterns
- Material genealogy, lot tracking, and traceability data design
- OEE, ISO 22400 KPIs, and downtime reason code design
- Recipe management and parameter download with versioning and change control
- IEC 62443 zones, conduits, and DMZ design for the MES and ERP boundary
- Store-and-forward, time synchronization, and data integrity for production records