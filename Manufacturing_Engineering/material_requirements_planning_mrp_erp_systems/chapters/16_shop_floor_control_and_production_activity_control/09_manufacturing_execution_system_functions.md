## Manufacturing Execution System Functions

### Definition and Scope

A Manufacturing Execution System (MES) is a software layer that sits between enterprise planning systems (ERP/MRP) and the plant floor control systems (PLCs, SCADA, DCS), managing and monitoring work-in-process on the factory floor in real time. Where MRP/ERP answers "what should we make and when," MES answers "what is actually happening right now, and how do we execute the plan correctly." MES is the operational glue that converts a planned production order into a sequence of authorized, tracked, and verified shop floor activities.

The ISA-95 standard (ANSI/ISA-95, Enterprise-Control System Integration) formally defines MES as occupying **Level 3** of the automation hierarchy, between Level 4 (business planning/ERP) and Levels 0–2 (sensors, control devices, and process control).

$$\text{Level 4 (ERP/MRP)} \rightarrow \text{Level 3 (MES)} \rightarrow \text{Level 2/1/0 (SCADA/PLC/Sensors)}$$

### The MESA-11 / ISA-95 Function Model

The Manufacturing Enterprise Solutions Association (MESA International) originally defined eleven core MES functions; ISA-95 later formalized a compatible but distinct activity model. Both are widely referenced in practice, so a comprehensive treatment covers both lenses.

**MESA-11 Core Functions:**

1. Operations/Detail Scheduling
2. Resource Allocation and Status
3. Dispatching Production Units
4. Document Control
5. Data Collection/Acquisition
6. Labor Management
7. Quality Management
8. Process Management
9. Maintenance Management
10. Product Tracking and Genealogy
11. Performance Analysis

Each of these is expanded below as a functional domain.

### 1. Operations/Detail Scheduling

MES performs finite, sequence-level scheduling that is far more granular than the MRP-generated planned order. MRP determines *what* and *by when* at the order level (e.g., "500 units of Part A due March 15"); MES sequences the actual operations at each work center, accounting for:

- Machine and tooling availability at the minute/hour level
- Setup and changeover time minimization (grouping similar setups)
- Operator/skill availability
- Material staging readiness

This is sometimes delegated to a dedicated Advanced Planning and Scheduling (APS) engine that interfaces with MES, but the dispatch-level sequencing execution remains an MES function.

**Key Points**

- MRP schedule = order-level, days/weeks granularity, infinite capacity (in classical MRP)
- MES schedule = operation-level, minutes/hours granularity, finite capacity
- MES schedules are frequently re-sequenced intra-shift in response to real-time floor conditions

### 2. Resource Allocation and Status

MES maintains real-time status of all resources required for production: machines, tools, fixtures, labor, documents, and other entities. Resource status typically follows a defined state model.

```mermaid
stateDiagram-v2
    [*] --> Available
    Available --> Setup
    Setup --> Running
    Running --> Available
    Running --> Down
    Down --> Maintenance
    Maintenance --> Available
    Running --> Blocked
    Blocked --> Running
    Available --> [*]
```

Resource states commonly tracked:

| State | Meaning |
| --- | --- |
| Available | Ready to be assigned to a job |
| Setup | Undergoing changeover for next operation |
| Running | Actively processing |
| Blocked | Upstream/downstream constraint (starved or blocked) |
| Down (Unplanned) | Breakdown |
| Maintenance (Planned) | Scheduled PM |

This granular state tracking is the raw data feed for OEE (Overall Equipment Effectiveness) calculations, discussed under Performance Analysis.

### 3. Dispatching Production Units

Dispatching is the function that releases and routes discrete units of work (jobs, batches, lots, or work orders) to specific resources at specific times, replacing the paper traveler or manual "hot list" with electronic work instructions and routing directives.

**Example**

A work order for 200 units arrives at MES from the ERP/MRP system as a planned/released order. MES:

1. Confirms material availability at the point of use (not just plant-level inventory)
2. Assigns the order to Work Center 4B based on current queue and capability
3. Issues an electronic dispatch list to the operator's HMI terminal
4. Sequences it ahead of or behind other queued jobs per priority rules (due date, setup similarity, customer priority)

Dispatch rules commonly implemented include Earliest Due Date (EDD), Shortest Processing Time (SPT), Critical Ratio, and Setup-based sequencing.

### 4. Document Control

MES manages the creation, distribution, version control, and maintenance of records and documents associated with production, including:

- Work instructions and standard operating procedures (SOPs)
- Engineering drawings and CAD references
- Batch/lot records (critical in regulated industries: FDA 21 CFR Part 11 electronic batch records)
- Standard operating procedures, forms, recipes, and formulas
- Engineering change orders (ECOs) and their effectivity dates

A key MES capability here is enforcing that the *correct revision* of a document is presented to the operator based on effectivity rules, preventing production against obsolete specifications — a common quality escape point in paper-based systems.

### 5. Data Collection/Acquisition

This is the function that captures shop floor data in real time, either automatically (via PLC/OPC-UA/sensor integration) or manually (operator terminal entry, barcode/RFID scan). Data collected typically includes:

- Machine cycle counts, cycle times, and status changes
- Quantities produced, scrapped, and reworked
- Labor time by operation (clock-in/clock-out per job)
- Process parameters (temperature, pressure, torque, speed)
- Material lot consumption

Data acquisition architecture typically uses standard industrial protocols:

```mermaid
flowchart LR
    A[PLC / Sensor] -->|OPC-UA / Modbus| B[Edge Gateway]
    B -->|MQTT / REST| C[MES Data Historian]
    D[Operator HMI Terminal] -->|Manual Entry| C
    E[Barcode / RFID Scanner] -->|Serial / REST| C
    C --> F[MES Application Layer]
```

[Inference] The specific protocol stack (OPC-UA vs. MQTT vs. proprietary) varies significantly by vendor and plant vintage; legacy environments frequently still rely on Modbus or proprietary PLC drivers requiring middleware translation.

### 6. Labor Management

MES tracks labor in real time, going beyond simple time-and-attendance to include:

- Time and attendance by work order/operation (as opposed to just clock-in/out for payroll)
- Certification and skill tracking (ensuring only qualified operators are dispatched to skill-restricted operations)
- Indirect labor tracking (cleanup, training, meetings) for full labor utilization visibility
- Labor efficiency variance reporting (actual vs. standard time)

This data feeds directly into standard cost variance analysis (labor efficiency variance) that flows back to the ERP's cost accounting module.

### 7. Quality Management

MES provides real-time quality data capture and enforcement at the point of production rather than after-the-fact inspection alone. Core capabilities:

- In-process inspection data entry (SPC — Statistical Process Control charts, measurements against tolerance)
- Automatic hold/quarantine triggers when measurements fall outside control limits
- Non-conformance (NCR) creation and disposition workflow
- Certificate of Analysis (CoA) / Certificate of Conformance (CoC) generation
- Statistical Process Control integration: $\bar{X}$ and $R$ chart calculation directly from collected process data

**Key Points**

- MES quality function is often the enforcement point for "in-station quality" — physically preventing a unit from advancing if it fails an in-process check
- Tightly coupled with Document Control (correct inspection plan revision) and Product Tracking (linking quality results to specific serial/lot numbers)

### 8. Process Management

Process Management monitors production and either automatically corrects or alerts personnel to deviations, covering both discrete and continuous/batch process industries. Functions include:

- Real-time process parameter monitoring against setpoints
- Alarm management (deviation alerts, escalation rules)
- Recipe/formula management for batch processes
- Statistical process control feedback loops that can be tied to automated corrective action

In continuous/batch manufacturing (chemicals, pharma, food/beverage), this function overlaps heavily with the batch execution systems defined under ISA-88 (Batch Control), where MES often serves as or interfaces directly with the Batch Management System.

### 9. Maintenance Management

MES maintains equipment and tool records and can trigger, track, and schedule both preventive and corrective maintenance activities, or interface with a dedicated CMMS (Computerized Maintenance Management System). Functions include:

- Equipment history and downtime logging (linking directly to the Resource Status data from Function 2)
- Preventive Maintenance (PM) scheduling triggered by calendar time, run hours, or cycle counts
- Work order generation for corrective maintenance triggered by breakdown events
- Downtime reason coding, which is the primary input for OEE's Availability component

### 10. Product Tracking and Genealogy

This function provides full traceability of a unit or lot throughout production — "where used" and "where from" relationships — answering: which raw material lots went into this finished good, and which finished goods contain this raw material lot.

```mermaid
flowchart TD
    A[Raw Material Lot 4471] --> B[Sub-Assembly Batch 220]
    C[Raw Material Lot 4472] --> B
    B --> D[Finished Good Serial 55019]
    E[Raw Material Lot 4480] --> D
    D --> F[Shipment / Customer Record]
```

Genealogy tracking is mandatory in regulated industries (pharmaceutical, medical device, aerospace, food/beverage) for recall management — the ability to instantly identify every finished unit affected by a contaminated or defective input lot. This is typically implemented via unique serialization (serial numbers, lot/batch numbers) captured at every consumption and production transaction.

**Key Points**

- Genealogy is bidirectional: forward traceability (raw material → finished goods, for recalls) and backward traceability (finished good → components, for root-cause investigation)
- Genealogy data quality depends entirely on discipline in Function 5 (Data Collection) — every material consumption transaction must be scanned/recorded accurately

### 11. Performance Analysis

MES aggregates the real-time data collected across all other functions into performance metrics, most centrally **OEE (Overall Equipment Effectiveness)**:

$$OEE = Availability \times Performance \times Quality$$

Where:

$$Availability = \frac{Run\ Time}{Planned\ Production\ Time}$$



$$Performance = \frac{Ideal\ Cycle\ Time \times Total\ Count}{Run\ Time}$$



$$Quality = \frac{Good\ Count}{Total\ Count}$$

**Example**

A machine is scheduled for an 8-hour (480-minute) shift. It experiences 60 minutes of unplanned downtime (Availability = 420/480 = 87.5%). Its ideal cycle time is 1 minute/unit and it produced 350 units in the 420 run minutes (Performance = (1 × 350)/420 = 83.3%). Of those 350 units, 14 were scrapped (Quality = 336/350 = 96%).

$$OEE = 0.875 \times 0.833 \times 0.96 \approx 70.0\%$$

World-class OEE benchmarks are often cited around 85%, though this figure is industry- and process-dependent. [Unverified] The specific "world-class" benchmark percentage varies by source and manufacturing sector, and should not be treated as a universal target without context.

Other standard performance outputs include throughput reports, scrap/rework trend analysis, labor efficiency variance, and schedule adherence (on-time performance at the operation level).

### MES Position Relative to MRP/ERP and PAC

| Layer | System | Time Horizon | Key Question |
| --- | --- | --- | --- |
| Level 4 | MRP/ERP | Weeks to months | What should we produce, and when is it due? |
| Level 3 | MES | Shifts to hours | How is production being executed right now? |
| PAC (subset of MES/Level 3) | Production Activity Control | Real-time | Is this specific operation on track right now? |

Production Activity Control (PAC), the subject of this chapter's broader context, is essentially the classical/pre-MES-standard term for the dispatching, data collection, and status-tracking functions of MES (Functions 2, 3, 5, and 11 above). Modern MES platforms subsume and extend traditional PAC with the additional quality, genealogy, and document control functions.

### Integration Architecture

```mermaid
flowchart TB
    ERP[ERP / MRP System] -->|Released Work Orders, BOM, Routing| MES[MES Platform]
    MES -->|Production Confirmations, Actual Costs, Inventory Consumption| ERP
    MES <-->|Dispatch Lists, Parameters| SCADA[SCADA / PLC Layer]
    MES <-->|Quality Specs, NCR Data| QMS[Quality Management System]
    MES <-->|PM Schedules, Work Orders| CMMS[Maintenance / CMMS]
    MES -->|OEE, KPIs| BI[Reporting / BI Dashboards]
```

The ERP-to-MES interface conventionally uses standard integration patterns (flat file, message queue, or API-based, increasingly via B2MML — Business To Manufacturing Markup Language, the XML implementation of ISA-95 data models) to exchange work order releases, bills of material, and routings downstream, and production confirmations (actuals) upstream for inventory relief and cost accounting.

**Related Topics**

- Production Activity Control (PAC) fundamentals
- ISA-95 Enterprise-Control System Integration standard
- Overall Equipment Effectiveness (OEE) and TPM (Total Productive Maintenance)
- Statistical Process Control (SPC) methods
- Batch Management and ISA-88 standard
- Serialization and Lot Traceability strategies
- Advanced Planning and Scheduling (APS) systems
- Barcode/RFID data collection technologies