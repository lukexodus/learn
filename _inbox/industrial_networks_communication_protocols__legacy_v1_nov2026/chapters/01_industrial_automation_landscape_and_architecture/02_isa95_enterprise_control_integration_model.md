## ISA-95 Enterprise Control Integration Model


### Introduction

**ISA-95** (formally ANSI/ISA-95, with the international counterpart **IEC 62264**) is a standard family for integrating enterprise business systems (for example ERP) with manufacturing control systems (for example PLC, DCS, SCADA, and MES). It supplies:

- A **functional hierarchy** that separates business planning from manufacturing operations and control.
- **Models and terminology** shared by business, operations, and automation teams.
- **Object models** that define what information is exchanged (schedules, performance, capability, definitions, resources).
- **Activity models** that describe what manufacturing operations management does.
- **Transaction and messaging models** that describe how information is exchanged.

ISA-95 is a **model and vocabulary**, not a fieldbus, a wire protocol, or a software product. It is usually implemented with XML or JSON messages (such as B2MML), web services, message brokers, or OPC UA information models, carried over ordinary IT networking, normally across an OT/IT boundary.

Two supporting terms are used throughout:

- **Manufacturing Operations Management (MOM)**: the set of activities at the operations level (Level 3) that coordinates production, maintenance, quality, and inventory. A **Manufacturing Execution System (MES)** is a common product implementing MOM functions.
- **ISA-88 (IEC 61512)**: the batch control standard that defines the physical model and procedural control concepts. ISA-95 reuses its equipment hierarchy at the lower levels.

### Standard Family Overview

| Part | Title (summary) | Purpose |
| --- | --- | --- |
| Part 1 | Models and terminology | Functional hierarchy, enterprise-control model, equipment hierarchy, information flows |
| Part 2 | Object model and attributes for enterprise-control integration | Data objects and attributes exchanged between Level 3 and Level 4 |
| Part 3 | Activity models of manufacturing operations management | Generic MOM activities and data flows inside Level 3 |
| Part 4 | Object models and attributes for MOM integration | Object models for exchange among MOM activities |
| Part 5 | Business-to-manufacturing transactions | Transaction patterns (verbs and nouns) for exchanging the Part 2 objects |
| Part 6 | Messaging service model | Service interaction patterns (for example request/response, publish/subscribe) |
| Part 7 | Alias service model | Mapping of names and identifiers between systems |
| Part 8 | Information exchange profiles | Concrete message profiles (for example XML and JSON) |

Part numbering, scope, and edition years differ between ANSI/ISA-95 and IEC 62264, and the two are not always published in lockstep. Confirm the edition in force for a project [Unverified: edition-level details vary and should be checked against the current standard catalogs].

### Functional Hierarchy Model

The functional hierarchy divides an enterprise into five levels. The interface of greatest integration interest is the **Level 3 / Level 4 boundary**, where business planning meets manufacturing operations.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" role="img" aria-label="ISA-95 functional hierarchy and Level 3 to Level 4 information flows">
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ISA-95 Functional Hierarchy and Domain Boundary (svg_diagram)</text>
<rect x="60" y="50" width="520" height="70" rx="6" fill="#d9d2e9" stroke="#674ea7" stroke-width="1.5" />
<text x="320" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 4 - Business Planning and Logistics</text>
<text x="320" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ERP, orders, plant production scheduling, inventory, procurement</text>
<line x1="40" y1="135" x2="870" y2="135" stroke="#b00020" stroke-width="1.5" stroke-dasharray="8,5" />
<text x="870" y="130" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#b00020">Enterprise-control integration boundary (typically with firewall / DMZ)</text>
<line x1="200" y1="122" x2="200" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#arrI)" />
<text x="212" y="143" font-family="Arial, sans-serif" font-size="10" fill="#111111">Schedule, Definition</text>
<line x1="440" y1="148" x2="440" y2="122" stroke="#333333" stroke-width="2" marker-end="url(#arrI)" />
<text x="452" y="143" font-family="Arial, sans-serif" font-size="10" fill="#111111">Capability, Performance</text>
<rect x="60" y="150" width="520" height="70" rx="6" fill="#dbe8fb" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 3 - Manufacturing Operations Management</text>
<text x="320" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Production, maintenance, quality, inventory operations (MES / MOM)</text>
<rect x="60" y="235" width="520" height="70" rx="6" fill="#e2f0d9" stroke="#548235" stroke-width="1.5" />
<text x="320" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 2 - Monitoring, Supervising, Automatic Control</text>
<text x="320" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SCADA, HMI, alarm handling, supervisory control</text>
<rect x="60" y="320" width="520" height="70" rx="6" fill="#fff2cc" stroke="#bf9000" stroke-width="1.5" />
<text x="320" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 1 - Sensing and Manipulating</text>
<text x="320" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC, DCS controllers, drives, instrumentation interfaces</text>
<rect x="60" y="405" width="520" height="70" rx="6" fill="#fce4d6" stroke="#c55a11" stroke-width="1.5" />
<text x="320" y="431" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 0 - Physical Production Process</text>
<text x="320" y="453" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">The actual process: material, energy, and equipment behavior</text>

<text x="720" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Typical time frames (indicative)</text>

<text x="720" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Months, weeks, days</text>

<text x="720" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Days, shifts, hours, minutes</text>

<text x="720" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Hours to sub-seconds</text>

<text x="720" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Seconds to sub-seconds</text>

<text x="720" y="442" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Process dynamics</text>

<text x="450" y="505" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Time frames follow ISA-95 guidance in spirit and vary by industry and implementation</text>

</svg>

| Level | Name in ISA-95 | Typical Systems | Responsibility |
| --- | --- | --- | --- |
| 4 | Business planning and logistics | ERP, SCM, order management | Plant schedule, materials, shipping, cost, establishing what to make |
| 3 | Manufacturing operations and control | MES/MOM, batch management, LIMS, historian, CMMS | Workflow and recipe control, detailed scheduling, dispatching, tracking, quality, maintenance, inventory |
| 2 | Monitoring, supervising, automatic control | SCADA, HMI, supervisory control | Operator visibility, alarms, supervisory setpoints |
| 1 | Sensing and manipulating | PLC, DCS controller, RTU, drives | Real-time control loops and sequences |
| 0 | Physical process | Equipment and the process itself | Actual transformation of material |

The standard's wording places Levels 0 to 2 in the domain of "control" and Level 3 in "manufacturing operations", with Level 4 in "business". Many practitioners describe Level 0 as the field devices (sensors and actuators), which differs slightly from the standard's definition of Level 0 as the process itself.

### Role-Based Equipment Hierarchy

ISA-95 defines a **role-based equipment hierarchy** so that every system names and addresses equipment consistently. It is aligned with the physical model in ISA-88.

| Hierarchy Level | Description | Example (bottling plant) |
| --- | --- | --- |
| Enterprise | The whole organization | Acme Beverages |
| Site | A physical production location | Manila Plant |
| Area | A logical or physical grouping within a site | Packaging Area |
| Work Center | A grouping of work units by role: process cell, production unit, production line, or storage zone | Line 2 (production line) |
| Work Unit | A unit that performs work: unit, work cell, or storage unit | Filler (unit) |
| Equipment Module / Control Module (from ISA-88 at lower levels) | Functional group of equipment and its control | Valve manifold, level-control loop |

Equipment is identified by its **role**, not by its manufacturer or vendor. The same role hierarchy is the basis for naming in many modern data architectures, including MQTT topic spaces (see the Unified Namespace section below).

### The Four Information Categories Exchanged at the Level 3 / Level 4 Boundary

Part 1 and Part 2 identify the categories of information that cross the boundary between business planning and manufacturing operations.

| Category | Direction | Meaning | Typical Content |
| --- | --- | --- | --- |
| **Product definition** | Between Level 4 and Level 3 (both ways) | How a product is made | Bill of materials, process segments, recipes, resource specifications |
| **Production capability** | Level 3 to Level 4 | What resources are available and what can be produced | Available equipment, personnel skills, material on hand, committed vs. available capacity |
| **Production schedule** | Level 4 to Level 3 | What is requested to be produced and when | Production requests, quantities, start and end times, priorities |
| **Production performance** | Level 3 to Level 4 | What was actually produced | Actual quantities, consumed materials, equipment used, times, genealogy |

In the 2010-era generalized model, "production" is one of several **operations categories**. The same four information categories exist for each category and are renamed as follows:

| Production-specific Name | Generic MOM Name |
| --- | --- |
| Product definition | Operations definition |
| Production capability | Operations capability |
| Production schedule | Operations schedule |
| Production performance | Operations performance |

The four operations categories defined are **production**, **maintenance**, **quality**, and **inventory**. An implementation can also define additional categories [Inference: via the "other" / extensible category mechanism in the standard].

### Resource Models

ISA-95 models resources consistently so the objects above can reference them.

| Resource Model | Description | Example Attributes |
| --- | --- | --- |
| Personnel | People and classes of people | ID, qualification, shift, availability |
| Equipment | Machines grouped by class and hierarchy | ID, class, capability, status |
| Physical asset | Physical items representing equipment | Serial number, location, calibration status |
| Material | Material definitions, lots, and sublots | Material class, lot ID, quantity, unit of measure, status |
| Process segment (operations segment) | A logical grouping of resources needed for a step of a process | Segment ID, duration, personnel/equipment/material specifications |

A **segment** is the building block of both a definition (what is needed to perform a step) and a request or response (what is required or what actually happened for that step).

### Object Relationships

```mermaid
flowchart TD
    PD["Product Definition (Operations Definition)"] --> PS
    PC["Production Capability"] --> PS
    PS["Production Schedule"] --> PR["Production Request"]
    PR --> SR["Segment Requirement"]
    SR --> MR["Material Requirement"]
    SR --> ER["Equipment Requirement"]
    SR --> PRS["Personnel Requirement"]
    SR --> PAR["Physical Asset Requirement"]

    PERF["Production Performance"] --> RESP["Production Response"]
    RESP --> SRESP["Segment Response"]
    SRESP --> MA["Material Actual"]
    SRESP --> EA["Equipment Actual"]
    SRESP --> PA["Personnel Actual"]
    SRESP --> PAA["Physical Asset Actual"]

    PR -. "answered by" .-> RESP
```

The request-and-response pairing is the core pattern: Level 4 expresses **requirements** in a schedule, and Level 3 reports **actuals** in a performance record against those requirements.

### Generic Manufacturing Operations Management Activities (Part 3)

Part 3 describes what happens inside Level 3. The generic activity model contains these activities, shown here for the production operations category (and repeated in analogous form for maintenance, quality, and inventory).

| Activity | Function |
| --- | --- |
| Resource management | Tracks availability and status of personnel, equipment, materials |
| Definition management | Manages the work definitions, recipes, and procedures |
| Detailed scheduling | Sequences and times operations to the resolution needed at the plant |
| Dispatching | Releases work to the execution level in the right order |
| Execution management | Directs execution of operations and coordinates with control |
| Data collection | Gathers data from Level 2 and Level 1 and from manual entry |
| Tracking | Follows work in progress and builds genealogy |
| Performance analysis | Computes KPIs and reports results back up |

```mermaid
flowchart LR
    L4["Level 4: ERP"] -->|"Operations schedule"| DS["Detailed Scheduling"]
    DS --> DISP["Dispatching"]
    DISP --> EXEC["Execution Management"]
    EXEC -->|"Commands, recipes"| CTRL["Levels 2/1: Control"]
    CTRL -->|"Process data"| DC["Data Collection"]
    DC --> TRK["Tracking"]
    TRK --> PA["Performance Analysis"]
    PA -->|"Operations performance"| L4
    DM["Definition Management"] --> DS
    DM --> EXEC
    RM["Resource Management"] --> DS
    RM --> DISP
```

### Business-to-Manufacturing Transactions (Part 5)

Part 5 defines how objects are exchanged using a **verb and noun** pattern:

- **Noun**: the object, for example Production Schedule, Production Performance, Equipment, Material.
- **Verb**: the action, for example **Get** (request), **Show** (provide in response), **Process** (request that the receiver act on data), **Change** (request a modification), **Respond** (answer a Process or Change), **Sync** (synchronize a master record), **Cancel**.

| Transaction Pattern | Example | Meaning |
| --- | --- | --- |
| Get / Show | GetProductionPerformance / ShowProductionPerformance | Query for data and return it |
| Process / Acknowledge | ProcessProductionSchedule / AcknowledgeProductionSchedule | Send data for the receiver to act on and confirm receipt or result |
| Change / Respond | ChangeProductionSchedule / RespondProductionSchedule | Ask for a modification and answer it |
| Sync | SyncMaterial | Propagate a master data record |

The exact verb set and response handling vary by edition and by implementation profile, so check the profile selected for the project.

```mermaid
sequenceDiagram
    participant ERP as Level 4 ERP
    participant MES as Level 3 MES
    participant CTRL as Level 2/1 Control
    ERP->>MES: ProcessProductionSchedule (order, quantity, due time)
    MES-->>ERP: Acknowledge (accepted)
    MES->>MES: Detailed scheduling and dispatching
    MES->>CTRL: Start work (recipe, parameters)
    CTRL-->>MES: Status, counts, process data
    MES->>ERP: ProcessProductionPerformance (actual quantities, materials, times)
    ERP-->>MES: Acknowledge (posted)
    ERP->>MES: GetProductionCapability (query availability)
    MES-->>ERP: ShowProductionCapability (available capacity)
```

### Implementing the Model

#### B2MML

**B2MML (Business To Manufacturing Markup Language)** is an XML implementation of the Part 2 object model and of the Part 5 transactions, maintained by MESA International. It is commonly used with a message broker, an enterprise service bus, or web services. The XML shape below is simplified for illustration, and actual element names, nesting, and required fields depend on the B2MML schema version in use. Messages should be validated against that schema.

```xml
<ProcessProductionSchedule xmlns="http://www.mesa.org/xml/B2MML">
  <ApplicationArea>
    <Sender><LogicalID>ERP01</LogicalID></Sender>
    <Receiver><LogicalID>MES01</LogicalID></Receiver>
    <CreationDateTime>2026-10-27T10:15:00Z</CreationDateTime>
  </ApplicationArea>
  <DataArea>
    <Process/>
    <ProductionSchedule>
      <ID>SCHED-2026-10-27-A</ID>
      <StartTime>2026-10-28T06:00:00Z</StartTime>
      <EndTime>2026-10-28T14:00:00Z</EndTime>
      <ProductionRequest>
        <ID>PO-100245</ID>
        <ProductProductionRuleID>BOTTLE-500ML-CLEAR</ProductProductionRuleID>
        <SegmentRequirement>
          <ID>FILL-SEG-01</ID>
          <MaterialRequirement>
            <MaterialDefinitionID>JUICE-ORANGE-BULK</MaterialDefinitionID>
            <Quantity>
              <QuantityString>24000</QuantityString>
              <UnitOfMeasure>L</UnitOfMeasure>
            </Quantity>
          </MaterialRequirement>
        </SegmentRequirement>
      </ProductionRequest>
    </ProductionSchedule>
  </DataArea>
</ProcessProductionSchedule>
```

#### Transport and Integration Options

| Approach | Description | Suitability |
| --- | --- | --- |
| Point-to-point interfaces | Direct custom integration between ERP and MES | Simple, but does not scale and is hard to maintain |
| Enterprise service bus / message broker (AMQP, JMS, MQTT) | Brokered, decoupled messaging with queuing and retry | Common for B2M transactions; tolerates temporary link loss |
| Web services (REST, SOAP) | Request/response over HTTPS | Common between MES and ERP |
| Database integration | Staging tables or views | Used in legacy systems; weak semantics and security |
| OPC UA with ISA-95 information models | Level 2 / Level 3 access with companion specifications aligned to ISA-95 concepts | Useful for structured job control and equipment data [Unverified: companion specification names and versions should be confirmed with the OPC Foundation] |
| Unified Namespace (UNS) with MQTT | Hierarchical topic space organized by the ISA-95 equipment hierarchy | Popular in IIoT architectures; a common practice, not mandated by ISA-95 |

#### Unified Namespace Naming Example

The role-based equipment hierarchy maps naturally onto an MQTT topic structure:

```plaintext
enterprise/site/area/line/cell/<metric-or-message>

acme/manila/packaging/line2/filler/state
acme/manila/packaging/line2/filler/rejectCount
acme/manila/packaging/line2/oee
```

This keeps data discoverable by location in the hierarchy. Topic design, retained messages, quality-of-service, and payload schemas still require explicit governance.

### Placement in the Network Architecture

The Level 3 / Level 4 boundary is where operational technology meets enterprise IT, so it is also the most important cybersecurity boundary.

| Concern | Typical Practice |
| --- | --- |
| Segmentation | Separate Level 3 site operations network from the enterprise network with an industrial DMZ |
| Brokered access | ERP exchanges messages with a DMZ broker or mirrored historian, not directly with Level 2 or Level 1 devices |
| Protocols across the boundary | HTTPS, AMQP, MQTT over TLS, database replication through controlled conduits |
| Zones and conduits | Defined under the IEC 62443 approach (zones group assets with similar security needs, conduits are controlled communication paths between zones) |
| Directionality | Prefer outbound-initiated connections from the control side where feasible |
| Time synchronization | Use a common time reference and exchange timestamps in UTC |

### Worked Example: Order to Performance Report

**Example**

A beverage plant receives a customer order that results in one production order for 24,000 L of orange juice in 500 mL bottles.

1. **Level 4 (ERP)** creates production order `PO-100245` and sends a `ProcessProductionSchedule` message with the product, quantity, and time window.
2. **Level 3 (MES)** acknowledges, checks resource availability, performs detailed scheduling on Line 2, and dispatches the work.
3. **Level 2 and Level 1** receive the recipe and setpoints (for example filler volume, capper torque) and run the line.
4. During production, the PLC counts bottles and rejects, and SCADA and the historian store process data. The MES collects counts and downtimes through OPC UA.
5. **Level 3 (MES)** compiles the data into a `ProcessProductionPerformance` message with actual quantities, consumed materials, equipment used, and times.
6. **Level 4 (ERP)** posts the confirmation, updates inventory and cost, and closes the order.

**Message volume estimate**

Assume 6 lines each send one performance report every 5 minutes (8,000 bytes per message), and 120 production schedule messages per day (15,000 bytes each). The daily volume and average data rate are:

$$V_{day} = \sum_i N_i S_i$$



$$R_{avg} = \frac{8\,V_{day}}{86400}$$

Performance messages: $N = 6 \times 288 = 1728$, so $1728 \times 8000 = 13{,}824{,}000$ bytes.

Schedule messages: $120 \times 15000 = 1{,}800{,}000$ bytes.

$$V_{day} = 13{,}824{,}000 + 1{,}800{,}000 = 15{,}624{,}000\ \text{bytes}$$



$$R_{avg} = \frac{8 \times 15{,}624{,}000}{86400} \approx 1447\ \text{bit/s}$$

**Output**

| Quantity | Value |
| --- | --- |
| Messages per day | 1,848 |
| Data per day | about 15.6 MB |
| Average data rate | about 1.45 kbit/s |

The Level 3 / Level 4 traffic is small compared with cyclic control traffic on the lower levels (which can use a large fraction of a 100 Mbit/s link). The main engineering challenges at this boundary are therefore **semantic consistency, reliability, security, and ownership of master data**, not bandwidth. Peak bursts, such as bulk master-data synchronization, can be much higher than the average. The figures are illustrative.

### Design Guidelines

1. **Establish master data ownership.** Decide which system owns materials, equipment, recipes, and personnel, and use Sync-style transactions to propagate changes.
2. **Use canonical identifiers.** Maintain consistent IDs and units of measure across systems, and use the alias service concept (Part 7) or a mapping table where legacy IDs differ.
3. **Define the interface contract.** Select the object subset and a message profile (for example B2MML or a JSON profile) and version it. Validate messages against the schema.
4. **Design for asynchronous, reliable delivery.** Use queues, acknowledgments, retries, and idempotent handlers, because plant and enterprise systems are frequently unavailable at different times.
5. **Use UTC timestamps** and record time zone only for display.
6. **Keep real-time control out of Level 3 and Level 4.** Time-critical logic stays in Level 1 controllers.
7. **Secure the boundary.** Place a DMZ between Levels 3 and 4, authenticate and authorize every conduit, encrypt transport, and log transactions.
8. **Start with a scoped integration.** Implement the schedule and performance exchange first, then add capability and definition exchange.
9. **Capture genealogy and traceability requirements early,** since they determine how much detail production performance messages must carry.

### Common Pitfalls

- Treating ISA-95 as a communication protocol or a certified product, instead of a modeling and terminology framework.
- Equating "MES" with Level 3 as a single product, when MOM functions may be spread across several systems.
- Direct database links between ERP and control systems that bypass the DMZ and the defined transactions.
- Inconsistent units of measure, material identifiers, or time zones between ERP and MES.
- No agreed ownership of master data, which produces duplicate or conflicting equipment and material records.
- Overly broad message schemas where only a subset is used, which creates mapping ambiguity.
- Ignoring schema version drift between sender and receiver.
- Assuming strict level-by-level data flow when modern architectures stream data directly from edge devices (while still preserving zone-based security).

**Key Points**

- ISA-95 (IEC 62264) is a standard family for integrating enterprise systems with manufacturing operations and control systems.
- It defines a five-level functional hierarchy, with the Level 3 / Level 4 boundary as the primary integration interface.
- Four information categories cross that boundary: product definition, production capability, production schedule, and production performance, generalized across production, maintenance, quality, and inventory operations.
- A role-based equipment hierarchy (enterprise, site, area, work center, work unit) provides consistent naming, aligned with ISA-88.
- Part 3 describes generic MOM activities (resource management, definition management, detailed scheduling, dispatching, execution management, data collection, tracking, performance analysis).
- Part 5 defines verb and noun transactions, commonly implemented with B2MML or JSON messages over brokers or web services.
- The boundary is both a semantic interface and a security boundary, normally protected with a DMZ and IEC 62443 zones and conduits.
- Edition details, message profiles, and implementation behavior vary, so the project profile should be defined and validated explicitly.

**Conclusion**

The ISA-95 Enterprise Control Integration Model gives business, operations, and automation teams a shared language: what belongs at each level, what information moves between planning and execution, how equipment and resources are named, and how transactions are structured. Applied well, it reduces custom integration, clarifies ownership, and supports a clean separation between the enterprise network and the control network. Applied poorly, it becomes a documentation exercise detached from real interfaces. The most effective implementations pick a concrete message profile, own the master data deliberately, and secure the Level 3 / Level 4 conduit.

**Related Topics**

- ISA-95 Part 2 object attributes and Part 4 MOM object models in detail
- ISA-88 batch control physical and procedural models
- B2MML schema structure, versions, and message validation
- OPC UA companion specifications and ISA-95 job control
- Unified Namespace architecture and Sparkplug B
- Industrial DMZ design and IEC 62443 zones and conduits
- Message brokers for OT/IT integration (AMQP, MQTT, Kafka)
- Manufacturing KPIs and OEE calculation (ISO 22400)
- MES functional requirements and MOM platform selection
- Master data management for manufacturing
- RAMI 4.0 and its relationship to the ISA-95 hierarchy