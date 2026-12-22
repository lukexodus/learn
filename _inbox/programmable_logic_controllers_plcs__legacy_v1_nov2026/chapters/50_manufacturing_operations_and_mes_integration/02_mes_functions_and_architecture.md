## MES Functions and Architecture


### Overview

A **Manufacturing Execution System (MES)** is the operations-layer software that turns business intent (orders, schedules, product definitions) into controlled, recorded production on the plant floor. It sits between enterprise systems (ERP, supply chain, planning) and control systems (PLC, DCS, SCADA). Its job is to answer, in near real time: *what should be made now, on which equipment, by whom, with which materials, to what specification, and what actually happened.*

The industry term has broadened to **MOM (Manufacturing Operations Management)**, which covers Production, Maintenance, Quality, and Inventory operations. In the ISA-95 functional hierarchy (a model that divides enterprise and control functions into Levels 0 to 4), MES functions live at **Level 3**. The Level 4 boundary is business planning and logistics, and the Level 2 boundary is monitoring, supervising, and automated control, where PLCs operate.

For PLC engineers, MES matters in three ways:

- The PLC is the primary **source of truth for events and counts** (states, quantities, consumption, cycle times, alarms, measurements) that MES turns into records.
- The PLC is the **executor of work instructions** (job orders, recipes, setpoints, start/stop commands) that MES dispatches.
- The quality of the PLC-side interface (identifiers, timestamps, handshakes, buffering) determines how reliable the MES data is.

**Key Points**

- MES is **not** ERP (which plans resources and finances at the business level) and **not** SCADA (which supervises and visualizes the process in real time). It occupies the gap: execution, tracking, genealogy, and enforcement of how work is done.
- Two industry reference sources define the functional scope. **MESA International's 11 functions** is the classic list. **ISA-95 Part 3** defines generic activity models (definition management, resource management, detailed scheduling, dispatching, execution management, data collection, tracking, performance analysis) across Production, Maintenance, Quality, and Inventory.
- An MES typically has a **layered architecture**: integration and connectivity, data and event services, a core functional layer, a workflow/rules engine, and presentation (operator terminals, dashboards, APIs).
- **Deployment topologies** range from a single-site on-premises server to edge-plus-cloud and multi-site federations. Each has a different tolerance for network outages and latency.
- The PLC interface should be **standardized and idempotent**: sequence numbers, explicit acknowledgements, UTC source timestamps, and store-and-forward buffering.
- **Genealogy and traceability** are the highest-value MES outputs in regulated and recall-sensitive industries. They depend on reliable material identification at the PLC and scanner level.
- Treat MES vendor feature sets as **product-specific**. Module names, data models, and integration options vary widely, so confirm against vendor documentation.

---

### Scope and Positioning

#### MES Compared with Adjacent Systems

| Aspect | ERP | MES / MOM | SCADA / HMI | PLC / DCS |
| --- | --- | --- | --- | --- |
| ISA-95 level | 4 | 3 | 2 | 1 to 2 |
| Primary question | What should we make, buy, and ship? | How is it being made, and is it right? | What is the process doing right now? | How do I control this machine? |
| Typical time frame | Days to months | Minutes to shifts | Seconds to minutes | Milliseconds to seconds |
| Main data | Orders, BOMs, inventory, finance | Work orders, lots, genealogy, quality, downtime | Process values, alarms, trends | I/O, state, setpoints |
| Granularity | Order and plant | Job, lot, operation, unit | Tag | Signal |
| Determinism | None | Soft real time | Soft real time | Hard real time |
| Typical user | Planner, finance | Supervisor, operator, quality | Operator | Engineer, maintenance |

#### Boundaries in Practice

Overlap exists and varies by product and by project:

- **SCADA historians vs MES data collection.** A historian stores continuous process values by tag and time. MES records are **contextualized**: tied to an order, lot, operation, and equipment.
- **SCADA alarms vs MES quality deviations.** An alarm is a process condition. A deviation is a documented departure from the approved procedure that may need disposition.
- **Batch control vs MES recipes.** Batch control (ISA-88/IEC 61512) executes phases on equipment. MES manages the **master recipe, its versions, approvals, and the electronic batch record**.
- **ERP scheduling vs MES scheduling.** ERP produces a rough-cut plan. MES produces a **detailed, finite-capacity schedule** reflecting actual equipment status and changeovers.

A good project decision log states which system **owns** each piece of data, to avoid duplicate master data and conflicting sources of truth.

---

### Functional Models

#### MESA-11 Functions

The MESA International model, published in the 1990s, lists eleven functions. It remains widely used as a checklist when scoping systems.

| # | Function | Description | Typical PLC-Related Touchpoint |
| --- | --- | --- | --- |
| 1 | Resource Allocation and Status | Tracks status of machines, tools, labor, and materials, and reserves them for jobs | Machine state, mode, readiness, tooling IDs |
| 2 | Operations/Detailed Scheduling | Sequences operations on specific resources based on priorities, attributes, and constraints | Queued job orders delivered to the line |
| 3 | Dispatching Production Units | Releases jobs, lots, and orders to the floor | Job order loaded into the machine interface |
| 4 | Document Control | Manages and distributes work instructions, drawings, and procedures | Instruction display at HMI or terminal |
| 5 | Data Collection/Acquisition | Gathers production and process data automatically or manually | Counters, process values, timestamps, scanner reads |
| 6 | Labor Management | Tracks personnel time, skills, and certifications | Operator login at HMI, authorization checks |
| 7 | Quality Management | Real-time analysis of measurements, with in-process checks and disposition | Inspection results, test data, pass/fail |
| 8 | Process Management | Monitors production and may direct automated corrective action | Setpoint download, parameter verification |
| 9 | Maintenance Management | Schedules and tracks maintenance activities | Runtime hours, cycle counts, fault history |
| 10 | Product Tracking and Genealogy | Records where each item or lot was, what went into it, and what resulted | Lot IDs, serial numbers, consumption by lot |
| 11 | Performance Analysis | Compares actual results with targets, calculates KPIs | State times, good and scrap counts for OEE |

#### ISA-95 Part 3 Activity Model

ISA-95 Part 3 generalizes the same ground into eight activities, applied to each operations category. Definitions of the activities and the operations categories are summarized below.

| Activity | Purpose |
| --- | --- |
| Definition management | Maintains work masters, recipes, and product-related rules |
| Resource management | Tracks availability and status of equipment, personnel, materials |
| Detailed scheduling | Sequences work on specific resources |
| Dispatching | Releases work to execution |
| Execution management | Starts, monitors, and completes work |
| Data collection | Gathers production data |
| Tracking | Maintains history and genealogy |
| Performance analysis | Computes KPIs and compares with targets |

| Category | Scope |
| --- | --- |
| Production | Making product |
| Maintenance | Keeping equipment capable |
| Quality | Verifying product and process |
| Inventory | Moving and storing material |

#### Mapping Between the Two Models

| MESA-11 Function | ISA-95 Part 3 Activity (closest) |
| --- | --- |
| Operations/Detailed Scheduling | Detailed scheduling |
| Dispatching Production Units | Dispatching |
| Resource Allocation and Status | Resource management |
| Document Control, Process Management | Definition management, Execution management |
| Data Collection/Acquisition | Data collection |
| Product Tracking and Genealogy | Tracking |
| Performance Analysis | Performance analysis |
| Quality, Maintenance, Labor Management | Applied as operations categories (Quality, Maintenance) and resource types (Personnel) |

The mapping is approximate. The two models were created for different purposes, and no standard defines an exact one-to-one correspondence.

---

### Core MES Functions in Detail

#### Production Order Management and Dispatching

MES receives production requests from ERP, validates that they are executable (material, equipment, recipe, qualified personnel), and releases them to the floor in the planned sequence.

Typical order lifecycle:

```mermaid
stateDiagram-v2
    [*] --> Received
    Received --> Planned: Validated and scheduled
    Planned --> Released: Material and resources confirmed
    Released --> Running: First operation started
    Running --> Paused: Hold or interruption
    Paused --> Running: Resume
    Running --> Completed: Final operation confirmed
    Released --> Cancelled: Cancel
    Planned --> Cancelled: Cancel
    Completed --> Closed: Performance reported to ERP
    Cancelled --> [*]
    Closed --> [*]
```

Design considerations:

- **Operation-level tracking.** An order consists of operations (routing steps), each assigned to a work center or unit. MES tracks each independently.
- **Split and merge.** Orders may be split across lines or merged into a campaign. Identifiers must remain unambiguous.
- **Order status ownership.** Decide whether the PLC reports status continuously and MES decides transitions, or the PLC drives transitions. Most designs keep the PLC authoritative for machine state and MES authoritative for order state.

#### Detailed Scheduling

Detailed scheduling refines the ERP plan against actual conditions. Typical inputs and constraints:

- equipment availability and planned maintenance
- changeover and cleaning times (sequence-dependent setup)
- material availability and shelf-life
- operator skills and shift calendars
- tooling and fixture availability
- due dates and priorities

Techniques range from rule-based dispatching lists (earliest due date, shortest processing time, minimize changeover) to finite-capacity scheduling and optimization solvers. Scheduling is typically **not PLC-resident**. Its results appear to the PLC as a queue of job orders.

#### Recipe and Work Instruction Management

MES holds the **master recipe or work master** and its version history under change control.

- Versions have states such as Draft, In Review, Approved, Effective, Retired.
- Only Approved/Effective versions may be dispatched.
- The PLC receives **parameters** (setpoints, limits, sequences) and reports back the **version identifier** actually loaded, so MES can verify that the machine runs what was approved.
- Work instructions (documents, images, checklists) are displayed to operators, with acknowledgement captured as a record.

#### Data Collection and Contextualization

Raw PLC data becomes a manufacturing record when it is linked to a context key. A typical record carries:

| Context Field | Source |
| --- | --- |
| Order and operation ID | MES job order |
| Equipment ID | Configured in the PLC interface, matches MES equipment model |
| Material lot IDs (input and output) | Scanner, operator entry, or MES allocation |
| Operator ID | Login at HMI or MES terminal |
| Recipe or work master version | PLC report-back |
| UTC source timestamp | PLC or I/O hardware clock |
| Data quality and clock quality | PLC logic |

Collection modes:

| Mode | Description | Example |
| --- | --- | --- |
| Event-based | Record on a state change or completion | Job end, state transition, alarm |
| Cyclic | Sample at a fixed interval | Temperature every 10 s during a hold step |
| Triggered by step | Capture a defined set at a recipe phase | Weights at end of dosing phase |
| Manual | Operator entry with validation | Visual inspection result |
| Counter-based | Cumulative counts with periodic reporting | Good and scrap counters |

Preferring **cumulative counters** and per-job baselines over instantaneous rates ensures a lost message does not lose production.

#### Material Management, Tracking, and Genealogy

**Genealogy** (also called traceability) is the recorded family tree of a product: which input lots, on which equipment, under which conditions, by which operators, were consumed to make each output lot or serial number.

- **Forward trace** answers "where did this input lot go?" (used for recalls).
- **Backward trace** answers "what went into this output lot?" (used for root cause).

```mermaid
flowchart LR
    R1["Raw lot R-1001"] --> M["Mix operation: Mixer02, order PO-77, recipe v3"]
    R2["Raw lot R-1002"] --> M
    M --> I1["Intermediate lot I-2001"]
    I1 --> F["Fill operation: Filler01, order PO-78"]
    P1["Packaging lot P-3001"] --> F
    F --> FG1["Finished lot FG-9001"]
    F --> FG2["Finished lot FG-9002"]
```

In this example, a recall of raw lot R-1001 forward-traces to I-2001, FG-9001, and FG-9002. A complaint on FG-9002 backward-traces to R-1001, R-1002, P-3001, plus equipment and recipe version.

PLC contributions to genealogy:

- reading barcodes or RFID tags and passing the code to MES with a timestamp
- reporting consumed quantity per lot (weigh feeders, flow totals, counters)
- reporting produced quantity per output lot, container, or serial number
- enforcing **material verification** (interlock: refuse to start if the scanned lot is wrong or expired, based on MES validation)

Two granularity styles exist:

| Style | Identification | Typical Industries |
| --- | --- | --- |
| Lot/batch genealogy | Lots with quantities | Food, chemical, pharmaceutical |
| Serial/unit genealogy | Individual item serial numbers with component records | Electronics, automotive, medical devices |

#### Quality Management

- **In-process checks** with limits, captured automatically (gauges, vision systems, test stands) or manually.
- **Statistical process control (SPC)**: control charts using sample statistics, with run rules that flag out-of-control conditions.
- **Disposition**: quarantine, rework, scrap, release, with approvals and reasons.
- **Non-conformance and deviation records**, linked to the lot and operation.
- **First article and changeover verification**: line cannot proceed until approvals are recorded.

For a subgroup average chart with sample size $n$, the control limits are:

$$UCL = \bar{\bar{X}} + A_2 \bar{R} \qquad LCL = \bar{\bar{X}} - A_2 \bar{R}$$

where $\bar{\bar{X}}$ is the grand mean, $\bar{R}$ is the mean subgroup range, and $A_2$ is a tabulated constant that depends on $n$ (for $n = 5$, $A_2 \approx 0.577$).

**Example**

A fill-weight process samples $n = 5$ containers per subgroup. Over 25 subgroups, $\bar{\bar{X}} = 500.0$ g and $\bar{R} = 4.0$ g:

$$UCL = 500.0 + 0.577 \times 4.0 = 502.308\ \text{g}$$



$$LCL = 500.0 - 0.577 \times 4.0 = 497.692\ \text{g}$$

A subgroup average of 502.6 g falls above the UCL, so MES raises a flag that may trigger an operator prompt, a hold, or a deviation record, depending on configuration.

#### Equipment, Downtime, and OEE Tracking

MES derives availability and downtime from PLC **state data**. A common practice is to map machine states to time categories:

| Machine State (for example, PackML-style) | Typical Time Category |
| --- | --- |
| Execute (producing) | Productive |
| Idle, Standby, Suspended (waiting for upstream or downstream) | Waiting (starved/blocked) |
| Held, Holding | Planned or unplanned stop (reason required) |
| Stopped, Aborted, Faulted | Downtime (reason required) |
| Changeover, Cleaning (if modeled) | Planned non-production |

Classification rules vary by plant and should be agreed and documented. Each downtime interval should carry a **reason code**, captured automatically from fault codes where possible, or selected by the operator.

**Overall Equipment Effectiveness (OEE)** combines three factors:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{N_{total} \cdot t_{ideal}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$

**Example**

Planned time is 480 min, downtime is 60 min, so $T_{run} = 420$ min. Ideal cycle time is 0.4 min/unit. Produced: 960 units, of which 930 are good.

$$A = \frac{420}{480} = 0.875 \qquad P = \frac{960 \times 0.4}{420} = 0.914 \qquad Q = \frac{930}{960} = 0.969$$



$$OEE = 0.875 \times 0.914 \times 0.969 \approx 0.775$$

OEE is about 77.5%. Cross-check: $\frac{930 \times 0.4}{480} = 0.775$. ISO 22400 provides standardized KPI definitions for manufacturing operations management, and plants should state which definition they use.

#### Labor and Personnel Management

- Operator login, role, and qualification checks (for example, only trained operators may start a certain machine or approve a changeover).
- Time and attendance linked to orders and operations.
- Electronic signatures for approvals, with identity, meaning, and time recorded, and linked to the record signed.

PLC relevance: the PLC rarely authenticates people. Instead, MES or the HMI authenticates and passes an **operator identifier** or an **authorization flag** to the PLC, which can then enable or inhibit functions.

#### Maintenance Management Interface

MES (or a linked CMMS) consumes PLC data for condition- and usage-based maintenance:

- cumulative run hours, cycle counts, starts, and stroke counts
- fault and alarm history
- tool life counters
- calibration due dates (tracked in MES, with status enforced at start)

A maintenance trigger based on usage:

$$N_{remaining} = N_{limit} - N_{count}$$

When $N_{remaining}$ falls below a threshold, MES creates a work request. The counter must be stored in a retentive way and not silently reset.

#### Electronic Batch Record and Compliance

In regulated industries, MES can assemble the **electronic batch record (eBR)** or **device history record**: a compiled, reviewable record of order, materials, equipment, parameters, deviations, signatures, and results.

Compliance considerations (always verify against the current regulation text):

- **21 CFR Part 11** and **EU GMP Annex 11** for electronic records and signatures, audit trails, and validation.
- **ALCOA+** data integrity principles: Attributable, Legible, Contemporaneous, Original, Accurate, and Complete, Consistent, Enduring, Available.
- **Review by exception**: the system flags out-of-limit data and deviations, so reviewers focus on exceptions.
- **Validation**: risk-based testing following approaches such as GAMP 5.

---

### Architecture

#### Logical Layers

```mermaid
flowchart TB
    subgraph PRES["Presentation Layer"]
        P1["Operator terminals and HMI clients"]
        P2["Supervisor and quality dashboards"]
        P3["Reports and APIs"]
    end
    subgraph CORE["Core Functional Layer"]
        C1["Order and dispatch"]
        C2["Scheduling"]
        C3["Recipe and document control"]
        C4["Genealogy and quality"]
        C5["Downtime, OEE, maintenance"]
        C6["Labor and signatures"]
    end
    subgraph WF["Workflow and Rules Engine"]
        W1["Process workflows"]
        W2["Validation rules and interlock logic"]
        W3["Event and alarm routing"]
    end
    subgraph DATA["Data and Event Services"]
        D1["Relational operational database"]
        D2["Message broker or event bus"]
        D3["Time-series or historian store"]
        D4["Audit trail"]
    end
    subgraph INT["Integration Layer"]
        I1["ERP connector (B2MML or API)"]
        I2["Equipment connectors: OPC UA, MQTT, DB, driver"]
        I3["Alias and master data mapping"]
    end
    PRES --> CORE
    CORE --> WF
    WF --> DATA
    CORE --> DATA
    DATA --> INT
```

| Layer | Responsibilities |
| --- | --- |
| Presentation | Operator and supervisor screens, dashboards, reports, external API |
| Core functional | Domain logic: orders, scheduling, recipes, genealogy, quality, OEE, maintenance, labor |
| Workflow and rules | Configurable process flows, validation rules, interlock decisions, notifications |
| Data and event services | Operational database, event bus, time-series store, audit trail |
| Integration | Connectors to ERP, equipment, historians, quality instruments, other systems |

#### Reference Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 600" width="860" height="600" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>MES Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="600" fill="#ffffff" stroke="#cccccc" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">MES Reference Architecture (svg_diagram)</text>
<rect x="250" y="44" width="360" height="46" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="430" y="64" text-anchor="middle" font-weight="bold" fill="#111111">Level 4: ERP, PLM, Supply Chain</text>
<text x="430" y="82" text-anchor="middle" fill="#111111">Orders, BOM, material master</text>
<line x1="430" y1="90" x2="430" y2="118" stroke="#333333" stroke-width="1.5" marker-start="url(#mesArr)" marker-end="url(#mesArr)" />
<text x="446" y="108" font-size="11" fill="#111111">ISA-95 Part 5 transactions (B2MML or API), via DMZ</text>
<rect x="30" y="118" width="800" height="350" rx="8" fill="#fffdf2" stroke="#f08c00" />
<text x="46" y="138" font-weight="bold" fill="#111111">Level 3: MES / MOM Platform</text>
<rect x="50" y="150" width="760" height="44" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="430" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Presentation</text>
<text x="430" y="185" text-anchor="middle" fill="#111111">Operator terminals | Supervisor dashboards | Reports | REST API</text>
<rect x="50" y="204" width="760" height="100" rx="6" fill="#ffffff" stroke="#e8590c" />
<text x="430" y="222" text-anchor="middle" font-weight="bold" fill="#111111">Core Functional Modules</text>
<rect x="64" y="232" width="116" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="122" y="258" text-anchor="middle" fill="#111111">Orders and</text>
<text x="122" y="274" text-anchor="middle" fill="#111111">Dispatch</text>
<rect x="190" y="232" width="116" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="248" y="258" text-anchor="middle" fill="#111111">Scheduling</text>
<rect x="316" y="232" width="116" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="374" y="258" text-anchor="middle" fill="#111111">Recipes and</text>
<text x="374" y="274" text-anchor="middle" fill="#111111">Documents</text>
<rect x="442" y="232" width="116" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="500" y="258" text-anchor="middle" fill="#111111">Genealogy and</text>
<text x="500" y="274" text-anchor="middle" fill="#111111">Quality</text>
<rect x="568" y="232" width="116" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="626" y="258" text-anchor="middle" fill="#111111">Downtime and</text>
<text x="626" y="274" text-anchor="middle" fill="#111111">OEE</text>
<rect x="694" y="232" width="106" height="60" rx="4" fill="#fff9db" stroke="#f08c00" />
<text x="747" y="258" text-anchor="middle" fill="#111111">Maintenance</text>
<text x="747" y="274" text-anchor="middle" fill="#111111">and Labor</text>
<rect x="50" y="314" width="760" height="44" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="430" y="332" text-anchor="middle" font-weight="bold" fill="#111111">Workflow and Rules Engine</text>
<text x="430" y="349" text-anchor="middle" fill="#111111">Process flows | Validation | Interlock decisions | Notifications</text>
<rect x="50" y="368" width="760" height="44" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="430" y="386" text-anchor="middle" font-weight="bold" fill="#111111">Data and Event Services</text>
<text x="430" y="403" text-anchor="middle" fill="#111111">Relational DB | Event bus | Time-series store | Audit trail</text>
<rect x="50" y="422" width="760" height="36" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="430" y="445" text-anchor="middle" font-weight="bold" fill="#111111">Integration: ERP connector | Equipment connectors | Alias mapping</text>
<line x1="430" y1="468" x2="430" y2="500" stroke="#333333" stroke-width="1.5" marker-start="url(#mesArr)" marker-end="url(#mesArr)" />
<text x="446" y="488" font-size="11" fill="#111111">Job order and response, OPC UA, MQTT, DB staging, gateway</text>
<rect x="130" y="500" width="600" height="56" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="430" y="522" text-anchor="middle" font-weight="bold" fill="#111111">Level 2 and below: PLC, DCS, SCADA, Scanners, Gauges, Vision</text>
<text x="430" y="542" text-anchor="middle" fill="#111111">Standard machine interface, source timestamps, store-and-forward</text>
</svg>

#### Component Roles

| Component | Role | Notes |
| --- | --- | --- |
| Relational operational database | Transactional store of orders, lots, genealogy, quality results, configuration | Needs transactional integrity, backup, and an audit trail |
| Event bus or message broker | Decouples producers (equipment) from consumers (MES modules, analytics) | Provides buffering and fan-out |
| Time-series store or historian | High-rate process data | Linked to MES context by time range and equipment ID |
| Workflow and rules engine | Executes configurable procedures and validation | Determines how much can be configured instead of coded |
| Integration layer | Protocol translation and identifier mapping | Often the highest-effort part of a project |
| Audit trail service | Immutable, time-stamped record of changes and actions | Required in regulated environments |
| Identity and access management | Users, roles, electronic signature | Often integrated with directory services |

---

### Deployment Topologies

| Topology | Description | Strengths | Cautions |
| --- | --- | --- | --- |
| Single-site, on-premises | MES server(s) in the plant | Low latency, independent of WAN, full control | Site-level IT effort, scaling per site |
| Centralized multi-site | One MES instance serves several plants | Standard model, fewer instances | WAN dependency, latency, outage impact |
| Federated / site-plus-corporate | Site MES instances with a corporate roll-up | Local autonomy plus enterprise visibility | Master data synchronization, version drift |
| Edge plus cloud | Edge nodes at the line handle execution and buffering, cloud hosts services and analytics | Scalability, remote management, analytics | Latency to cloud, outage behavior, data egress and security design |
| Hybrid | Critical execution on-premises, non-critical analytics and reporting in the cloud | Balances resilience and agility | Interface and ownership complexity |

A core design question is **autonomy during outages**: what can the plant still do if the WAN, the central server, or the MES itself is unavailable? Options include local execution with store-and-forward, operator-entered fallback records reconciled later (a "paper or degraded mode" procedure), and redundant MES nodes.

#### Availability and Sizing Notes

- Availability requirements should come from the cost of downtime. Typical techniques are failover clustering, database replication, and redundant network paths.
- Sizing depends on event rate, tag count, retention, and concurrent users. As an illustration, a line reporting 200 events per second with 100-byte records generates $200 \times 100 \times 86400 \approx 1.73$ GB per day before indexing and compression.
- Disaster recovery needs defined RPO (maximum tolerable data loss) and RTO (maximum tolerable recovery time) values, with tested restores.

---

### Integration Architecture

#### Northbound: MES to ERP

Exchanges follow the ISA-95 Part 5 pattern: schedules and product definitions flow down, performance and capability flow up.

| Information | Direction | Pattern |
| --- | --- | --- |
| Production schedule and orders | ERP to MES | Push (Process) or pull (Get/Show) |
| Material master, BOM, routing | ERP to MES | Sync or pull |
| Production performance (quantities, times, consumption) | MES to ERP | Publish or push |
| Inventory movements and lot status | MES to ERP | Publish |
| Quality results and holds | MES to ERP | Publish |

Common serializations include **B2MML** (XML, maintained by MESA International), JSON over REST, and vendor-specific ERP adapters (for example, IDocs or BAPIs in SAP environments). Transactions should be **idempotent** and **acknowledged**, with an error queue and retry policy for failed messages.

#### Southbound: MES to Equipment

| Pattern | Description | Strengths | Cautions |
| --- | --- | --- | --- |
| OPC UA client/server | MES or gateway reads, writes, and subscribes to PLC nodes | Typed, secure, browsable | PLC must expose nodes, reconnection handling needed |
| MQTT / Unified Namespace | Equipment publishes state and consumes commands on a hierarchical topic tree | Decoupled, scalable | Needs QoS discipline, sequencing, retained message policy |
| Database staging | MES and gateway exchange rows in staging tables | Simple, tolerant of outages, auditable | Polling latency, schema ownership |
| Gateway or middleware | Protocol translation, buffering, and transformation | Isolates MES from PLC protocol detail | Critical component, needs redundancy |
| Direct driver | Native protocol (for example, EtherNet/IP, S7) | Fast, simple | Tight coupling, scales poorly across vendors |
| Standardized job interface | Fixed UDT with command, acknowledgement, and state | Repeatable per machine | Requires discipline on all machines |

The OPC Foundation has published companion specifications aimed at ISA-95 job control and common object models. Support varies by PLC and gateway product, so verify specification versions and product support before committing.

#### Typical Interaction Sequence

```mermaid
sequenceDiagram
    participant ERP as ERP
    participant MES as MES
    participant GW as Gateway
    participant PLC as PLC
    participant HIST as Historian
    ERP->>MES: Production order (PO-5001)
    MES->>MES: Validate material, recipe, operator, equipment
    MES->>GW: Dispatch job order (JobSeq 12)
    GW->>PLC: Load job and recipe parameters
    PLC-->>GW: Accepted, recipe version reported
    GW-->>MES: Ack with version check
    PLC->>GW: Scanned lot IDs and consumption (UTC timestamps)
    GW->>MES: Material events (buffered if link is down)
    PLC->>HIST: Process values
    PLC-->>GW: State changes, good and scrap counters
    GW-->>MES: Job response (quantities, times, downtime events)
    MES->>MES: Genealogy, quality, OEE update
    MES->>ERP: Production performance
```

#### Master Data and Identifier Strategy

The same machine, material, and order has different identifiers in ERP, MES, PLC, and historian. A **master data and alias strategy** is therefore a foundation, not an afterthought:

| Entity | Typical Owner | Typical Identifier Issue |
| --- | --- | --- |
| Material definition | ERP | Different codes or units per system |
| Equipment hierarchy | MES (engineering-controlled) | PLC program names differ from MES names |
| Work master / recipe | MES under change control | PLC holds a copy, must report version |
| Work order | ERP creates, MES refines | Order split into operations or jobs with new IDs |
| Lot and serial numbers | MES (generation and tracking) | Format and uniqueness rules across plants |

Use one equipment ID standard (for example, a path such as `Site/Area/Line/Unit`) in the MES equipment model, the PLC interface configuration, the historian, and every message.

---

### PLC-Side Implementation Patterns

#### Machine Interface Requirements

A repeatable machine interface typically includes:

1. **Identity**: equipment ID constant and interface version.
2. **Job control**: command with sequence number, acknowledgement, result code, job state.
3. **Recipe verification**: loaded recipe or parameter-set version reported back.
4. **Production data**: cumulative good and scrap counters, per-job baselines, UTC start and end timestamps.
5. **State and downtime**: machine state with timestamped transitions and reason codes.
6. **Material data**: input lot IDs, consumption quantities, output lot or serial IDs.
7. **Quality data**: measurements with units, limits, and pass/fail.
8. **Health**: heartbeat, clock synchronization status, buffer fill level.

#### Heartbeat and Connection Supervision

A heartbeat lets each side detect a dead peer. Both sides increment a counter, and each monitors the other's counter for change.

**Example**

**Structured Text: heartbeat watchdog for the MES link**

```pascal
FUNCTION_BLOCK FB_MesHeartbeat
VAR_INPUT
    nMesBeat     : UINT;      // counter incremented by MES or gateway (for example, once per second)
    tTimeout     : TIME := T#5S;
END_VAR
VAR_OUTPUT
    nPlcBeat     : UINT;      // counter incremented by PLC for MES to monitor
    bMesAlive    : BOOL;      // TRUE while MES heartbeat is changing
    bLinkLost    : BOOL;
END_VAR
VAR
    nLastBeat    : UINT;
    tonLoss      : TON;
    tonPlcTick   : TON;
    bChanged     : BOOL;
END_VAR

// Detect change of the MES counter
bChanged  := (nMesBeat <> nLastBeat);
nLastBeat := nMesBeat;

// Time-out timer restarts on every change
tonLoss(IN := NOT bChanged, PT := tTimeout);
// The restart behavior below needs a self-resetting pattern, so the timer
// input must drop for one scan when a change is seen. NOT bChanged does that.

bLinkLost := tonLoss.Q;
bMesAlive := NOT bLinkLost;

// PLC heartbeat: increment once per second
tonPlcTick(IN := NOT tonPlcTick.Q, PT := T#1S);
IF tonPlcTick.Q THEN
    nPlcBeat := nPlcBeat + 1;      // UINT wraps naturally at 65535
END_IF
```

What the PLC does when the link is lost must be a documented, process-specific decision, for example: continue the current job and buffer data, hold at the next safe point, or refuse new jobs. Safety functions must never depend on the MES heartbeat.

#### Material Verification Interlock

**Example**

**Structured Text: start permissive based on an MES-validated lot**

```pascal
// MES validates the scanned lot (expiry, status, recipe compatibility)
// and writes a verdict plus the lot ID it evaluated.
// The PLC checks that the verdict applies to the lot actually loaded.
bLotVerified := (stMes.LotVerdictOk)
                AND (stMes.VerifiedLotId = stScan.CurrentLotId)
                AND (stMes.VerifiedSeq = stScan.ScanSeq);   // verdict matches this scan, not an earlier one

bStartPermissive := bMachineReady
                    AND bLotVerified
                    AND bRecipeVersionMatches
                    AND bOperatorAuthorized
                    AND bMesAlive;
```

Binding the verdict to the specific scan (`ScanSeq`) prevents a stale approval from authorizing a different lot. Whether a lost MES link blocks or permits the start (`bMesAlive`) is a policy decision, for example a degraded mode with local verification and later reconciliation.

#### Timestamps, Sequence, and Buffering

- Stamp events with **UTC** time as close to the source as possible, and keep the source timestamp separate from the message arrival time.
- Keep time synchronized (NTP or PTP) across PLCs, gateways, and MES servers. Without this, durations, event order, and genealogy times are unreliable.
- Give every event a **per-source sequence number** (plus a session ID that changes on cold start), so receivers can detect gaps and discard duplicates.
- Use **store-and-forward**: release buffered records only after an acknowledgement covering them. Size the buffer from record rate and the longest outage to ride through:

$$B_{min} = R \cdot T_{out} \cdot s \cdot k$$

where $R$ is the record rate, $T_{out}$ is the outage duration, $s$ is the record size, and $k$ is a safety factor.

**Example**

With 20 events/s, a 2-hour outage, 64-byte records, and $k = 1.5$:

$$B_{min} = 20 \times 7200 \times 64 \times 1.5 = 13{,}824{,}000\ \text{bytes} \approx 13.8\ \text{MB}$$



---

### Data Model Essentials

A simplified relational core for orders, lots, and consumption illustrates how context links MES records. This schema is illustrative and not a vendor model.

```sql
CREATE TABLE equipment (
    equipment_id   TEXT PRIMARY KEY,          -- e.g. 'Acme/Lisbon/Packaging/Line3/Filler01'
    class_id       TEXT NOT NULL,
    description    TEXT
);

CREATE TABLE material_lot (
    lot_id         TEXT PRIMARY KEY,
    material_id    TEXT NOT NULL,
    quantity       NUMERIC NOT NULL,
    unit           TEXT NOT NULL,
    status         TEXT NOT NULL,             -- Quarantine, Released, Consumed, Rejected
    expiry_date    DATE
);

CREATE TABLE work_order (
    order_id       TEXT PRIMARY KEY,
    product_id     TEXT NOT NULL,
    target_qty     NUMERIC NOT NULL,
    status         TEXT NOT NULL,
    recipe_version TEXT
);

CREATE TABLE operation_run (
    run_id         BIGSERIAL PRIMARY KEY,
    order_id       TEXT NOT NULL REFERENCES work_order(order_id),
    equipment_id   TEXT NOT NULL REFERENCES equipment(equipment_id),
    start_ts       TIMESTAMPTZ,
    end_ts         TIMESTAMPTZ,
    good_qty       NUMERIC,
    scrap_qty      NUMERIC
);

CREATE TABLE material_consumption (
    run_id         BIGINT NOT NULL REFERENCES operation_run(run_id),
    lot_id         TEXT NOT NULL REFERENCES material_lot(lot_id),
    quantity       NUMERIC NOT NULL,
    unit           TEXT NOT NULL,
    PRIMARY KEY (run_id, lot_id)
);

CREATE TABLE material_production (
    run_id         BIGINT NOT NULL REFERENCES operation_run(run_id),
    output_lot_id  TEXT NOT NULL REFERENCES material_lot(lot_id),
    quantity       NUMERIC NOT NULL,
    unit           TEXT NOT NULL,
    PRIMARY KEY (run_id, output_lot_id)
);
```

A **forward trace** from a raw lot to all downstream lots can be written as a recursive query:

```sql
WITH RECURSIVE fwd(lot_id, depth) AS (
    SELECT 'R-1001'::text, 0
    UNION ALL
    SELECT p.output_lot_id, f.depth + 1
    FROM fwd f
    JOIN material_consumption c ON c.lot_id = f.lot_id
    JOIN material_production  p ON p.run_id = c.run_id
    WHERE f.depth < 20           -- guard against cycles
)
SELECT DISTINCT lot_id FROM fwd WHERE lot_id <> 'R-1001';
```

**Output**

For the genealogy shown earlier, the query returns `I-2001`, `FG-9001`, and `FG-9002`. The same query with the join direction reversed gives a backward trace.

A subtle point: when an operation consumes several inputs and produces several outputs, the tables above link *all* inputs of a run to *all* outputs of that run. That is correct for blended or mixed processes, but it overstates the relationship for processes that keep input-to-output pairings (for example, discrete assembly with serial numbers). Such processes need a finer-grained link table.

---

### Security, Validation, and Operations

#### Security

- Segment the MES network zone from enterprise and control zones, using a **DMZ or controlled conduit** between Level 4 and Level 3 (IEC 62443 zone-and-conduit concepts).
- Use authenticated and encrypted transport (TLS, OPC UA SignAndEncrypt) with managed certificates.
- Grant MES **write access only to the defined job interface** on PLCs, not to arbitrary tags.
- Validate every received parameter **in the PLC** against limits. The PLC must not rely on MES to enforce safe operating ranges.
- Keep safety functions independent of MES. No job command or MES failure may be able to defeat safety logic.
- Apply role-based access, unique user accounts, and segregation of duties. Log commands, rejections, overrides, and parameter changes with identity and UTC time.

#### Validation and Testing

| Test | Expected Result |
| --- | --- |
| Normal order lifecycle | States and quantities agree across ERP, MES, and PLC |
| Duplicate dispatch | Not executed twice, acknowledgement unchanged |
| Invalid or unapproved recipe version | Dispatch refused, reason logged |
| Wrong or expired lot scanned | Start blocked, event recorded |
| Network outage mid-job | Data buffered and delivered on recovery, no loss, no duplicates |
| MES restart | State re-read from PLC, no replayed commands |
| PLC cold start | No stale command executed, session ID incremented |
| Clock step or loss of sync | Flagged, handled per policy |
| Unauthorized operator | Function inhibited, attempt logged |
| Forward and backward trace test | Returns complete and correct lot sets |
| Backup and restore | Restored system consistent, RPO and RTO met |
| Schema or version mismatch on messages | Rejected with explicit error, not silently dropped |

In regulated environments, follow a documented validation lifecycle (requirements, risk assessment, qualification testing, change control, periodic review).

#### Operational Monitoring

Treat integration health as a monitored process:

| Indicator | Alarm Condition |
| --- | --- |
| Heartbeat between MES, gateway, and PLC | Loss beyond timeout |
| Message queue depth and age | Growing backlog |
| Buffer fill level at the edge | Above 70 to 80 % |
| Rejected or error-queue messages | Any sustained rate |
| Sequence gaps | Unresolved beyond expected recovery time |
| Clock synchronization status | Any unsynchronized source |
| Database growth and free space | Projected exhaustion |
| Backup job age | Older than RPO |

---

### Implementation Approach

#### Build, Buy, or Configure

| Approach | Description | Considerations |
| --- | --- | --- |
| Commercial MES/MOM suite | Packaged product with configurable modules | Faster start, vendor lock-in, licensing, upgrade cycles |
| Industry-specific MES | Targeted at pharma, semiconductor, discrete, and similar | Built-in compliance and domain models, narrower fit |
| Platform plus configuration | Low-code workflow and data platform with MES templates | Flexible, depends on in-house skills |
| Custom development | Purpose-built to local needs | Highest control and highest long-term maintenance burden |

#### Project Phases

1. **Scope and requirements**: select the functions needed (use MESA-11 or the ISA-95 activity model as a checklist), identify data owners, define KPIs, and agree on the equipment hierarchy.
2. **Architecture and interface design**: choose topology, integration patterns, identifier strategy, and outage behavior.
3. **Standard machine interface**: define the reusable PLC interface (UDT, state model, handshakes) before connecting machines.
4. **Pilot line**: implement one line end to end, including failure tests.
5. **Validation**: execute documented tests and fix gaps.
6. **Roll-out**: replicate using templates, with a change-management and training plan.
7. **Operate and improve**: monitor, tune, manage versions, and review KPIs.

#### Common Success Factors

- Process owners (production, quality, maintenance) participate in design, not only IT and automation.
- Standardize machine interfaces and naming across lines. Per-machine custom mappings do not scale.
- Start with a few high-value functions (typically order execution, data collection, downtime/OEE, genealogy) and expand in phases.
- Keep master data clean before go-live.
- Define manual or degraded-mode procedures for outages.

---

### Troubleshooting and Common Pitfalls

| Symptom | Likely Cause | Check / Fix |
| --- | --- | --- |
| MES quantities differ from ERP | Different treatment of scrap, rework, or units of measure | Agree definitions, convert units explicitly, report good and scrap separately |
| Duplicate production records | Retransmission without idempotency | Unique record keys, sequence numbers, receiver-side duplicate handling |
| Machine runs unapproved recipe | No version report-back or verification | PLC reports loaded version, MES compares before allowing start |
| Genealogy gaps | Lot scan missed or consumption not attributed to a lot | Enforce scan interlock, log consumption by lot, reconcile at order close |
| Downtime reasons missing or "unknown" | State changes not timestamped, reason not captured | Log transitions with fault codes, require operator reason within a time window |
| OEE inconsistent between systems | Different state-to-category mapping or ideal rates | Document the mapping and ideal cycle time ownership |
| Data lost after outage | No buffering or buffer released before acknowledgement | Store-and-forward with acknowledged release |
| Durations or order of events wrong | Unsynchronized clocks, local time, DST | Use UTC and synchronized clocks |
| Equipment unknown to MES | Naming mismatch between systems | Maintain alias map, one equipment ID standard |
| Slow MES screens or queries | Unindexed tables, unpartitioned history, mixing analytics with transactions | Index and partition, offload analytics, archive old data |
| Integration works in test, fails in plant | Firewall, DMZ, certificate, or permission differences | Verify required ports, certificate trust, allowed flows |
| Version drift between sites | Local changes without governance | Central template management and change control |

---

### Best Practices Checklist

- Define MES scope from process needs, using MESA-11 and ISA-95 Part 3 as checklists, and document what is in and out of scope.
- Decide which system is the **system of record** for each data type, and avoid duplicated master data.
- Standardize the equipment hierarchy and identifier scheme across PLC, MES, historian, and messages.
- Implement a reusable PLC machine interface with idempotent, acknowledged commands, cold-start protection, and result codes.
- Report recipe or parameter-set versions back from the PLC, and verify before allowing production.
- Capture material lots at the source, enforce verification interlocks, and keep genealogy complete.
- Use cumulative counters, UTC source timestamps, sequence numbers, and store-and-forward buffering.
- Design explicit behavior for MES, network, and ERP outages, and test it.
- Keep safety logic independent, validate parameters in the PLC, and restrict MES write access.
- Secure zones and conduits, use encrypted transport, and log commands and changes.
- Monitor integration health indicators as process variables.
- Validate end to end, including failure scenarios, and keep the evidence.
- Treat module names, schemas, and interface options as product-specific and confirm against the vendor documentation.

**Conclusion**

An MES converts plan into execution and execution into record. Its functional scope, whether described by MESA's eleven functions or ISA-95's activity models, centers on dispatching work, enforcing how it is done, collecting what happened, and tracing materials and quality. Architecturally, it is a layered platform of presentation, domain modules, workflow and rules, data and event services, and an integration layer, deployed on-premises, at the edge, in the cloud, or in combination, with outage behavior as a first-class design concern. For PLC-based automation, success depends less on the MES product than on the interface discipline beneath it: a standard machine interface, consistent identifiers, UTC timestamps, idempotent and acknowledged commands, buffered delivery, and PLC-side validation. When those foundations are in place, MES can deliver dependable genealogy, OEE, and compliance records without every project reinventing the connection.

**Related Topics**

- ISA-95 object models, Part 5 transactions, and B2MML
- ISA-88 batch control, master recipes, and electronic batch records
- PackML state model and machine-state-to-downtime mapping
- OPC UA information models and Job Control companion specifications
- Unified Namespace architecture with MQTT and Sparkplug B
- Lot genealogy and serialization data design
- OEE, ISO 22400 KPIs, and downtime reason code design
- Statistical process control and quality data capture
- 21 CFR Part 11, EU GMP Annex 11, and computerized system validation
- IEC 62443 zones, conduits, and DMZ design for MES networks
- Edge computing and store-and-forward architectures for plant-floor data
- Scheduling algorithms and finite-capacity planning