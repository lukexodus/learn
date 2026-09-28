## Quality and Maintenance Modules


### Overview

Quality Management (QM) and Plant Maintenance (PM) are core ERP modules that support the physical integrity and compliance of manufacturing and asset-intensive operations. QM governs inspection, testing, and non-conformance handling across procurement, production, and sales; PM governs the upkeep, repair, and lifecycle management of equipment and facilities. Both modules are tightly integrated with Materials Management (MM), Production Planning (PP), and Finance/Controlling (FI/CO), since quality holds and maintenance downtime directly affect material availability and MRP calculations.

### Quality Management (QM) Module

#### Core Functional Areas

- **Quality Planning**: Defines inspection plans, quality info records (per vendor-material combination), master inspection characteristics, and sampling procedures.
- **Quality Inspection**: Executes inspection lots triggered automatically by business transactions (goods receipt, in-process production, goods issue, shipping).
- **Quality Control**: Records results against characteristics, performs usage decisions (accept/reject/conditional accept), and triggers follow-up actions.
- **Quality Notifications**: Captures internal or external complaints (customer complaints, vendor complaints, internal defects) and routes them through a corrective/preventive action (CAPA) workflow.
- **Certificates & Compliance**: Manages certificates of analysis (CoA), certificates of conformance, and audit management for regulatory industries (pharma, food, aerospace).

#### Inspection Lot Origins

Inspection lots are typically triggered by an **origin indicator** tied to a business process:

| Origin | Trigger Event | Typical Use |
| --- | --- | --- |
| 01 | Goods receipt from production order | In-house manufactured material check |
| 03 | Goods receipt from purchase order | Incoming vendor material inspection |
| 04 | Goods receipt from other movements | Stock transfers, returns |
| 05 | Production in-process inspection | Shop floor quality checkpoints |
| 09 | Goods issue inspection | Outbound/shipping quality check |
| 10 | Quality audit | Scheduled internal/external audits |

#### Quality Notification Lifecycle

```mermaid
flowchart TD
    A[Defect/Complaint Detected] --> B[Create Quality Notification]
    B --> C[Assign Priority and Coordinator]
    C --> D[Root Cause Analysis]
    D --> E[Define Corrective Action - CAPA]
    E --> F[Task Execution and Tracking]
    F --> G{Effectiveness Verified?}
    G -->|No| D
    G -->|Yes| H[Complete and Close Notification]
    H --> I[Update Quality Info Record / Vendor Rating]
```

#### Stock Posting and MRP Impact

A critical integration point: when material is received against a purchase order or production order that requires inspection, it is posted to **quality inspection stock**, a stock type distinct from unrestricted-use stock.

- Inspection stock is **not** available for consumption or sales order allocation by default.
- Depending on MRP configuration, inspection stock can be included or excluded from the **available-to-promise (ATP)** calculation.
- Until a usage decision is made, MRP may perceive an artificial shortage even though physical stock exists, potentially triggering unnecessary reorder proposals.
- Upon usage decision "accept," stock is transferly posted to unrestricted-use; upon "reject," it may be posted to blocked stock, scrapped, or returned to vendor.

$$Stock_{available} = Stock_{unrestricted} + Stock_{inspection} \times I_{QM\_relevant}$$

Where $I_{QM\_relevant}$ is a binary configuration flag (0 or 1) determining whether inspection stock counts toward availability in a given plant/material combination.

#### Sampling and Statistical Process Control (SPC)

Quality modules commonly integrate sampling procedures based on standards such as ANSI/ASQ Z1.4 or ISO 2859. A sample size $n$ is derived from lot size $N$ and an Acceptable Quality Level (AQL):

$$n = f(N, AQL, InspectionLevel)$$

SPC charts (X-bar, R-chart) monitor process variation over time and can trigger automatic notification creation when control limits are breached:

$$UCL = \bar{X} + A_2 \bar{R}, \quad LCL = \bar{X} - A_2 \bar{R}$$

**Key Points**

- QM inspection lots gate material availability, directly influencing MRP's net requirements calculation.
- Usage decisions are the pivotal control point separating "received" from "usable" stock.
- Vendor quality ratings computed from notification history feed into source-of-supply / quota arrangement decisions in MM.
- Certificate management ensures regulatory traceability (lot genealogy, CoA matching).

### Plant Maintenance (PM) Module

#### Core Functional Areas

- **Technical Objects**: Functional locations, equipment master records, bills of material for maintenance (BOMs), and serial numbers — the hierarchical representation of physical assets.
- **Maintenance Notifications**: Malfunction reports, requests for maintenance work, or activity reports raised by operators or automated sensors.
- **Maintenance Orders**: Work orders that plan labor, spare parts, and external services required to execute a maintenance task.
- **Maintenance Planning**: Preventive maintenance (PM) strategies based on time intervals, counter-based triggers (e.g., operating hours, cycles), or condition-based monitoring.
- **Maintenance Bills of Material**: Spare part structures linked to equipment for planning replacement parts.

#### Maintenance Strategy Types

| Strategy | Trigger | Example |
| --- | --- | --- |
| Time-based (calendar) | Fixed calendar interval | Monthly HVAC filter replacement |
| Performance-based (counter) | Meter reading threshold | Oil change every 5,000 operating hours |
| Condition-based | Sensor/IoT threshold breach | Vibration analysis triggers bearing replacement |
| Corrective (breakdown) | Unplanned failure notification | Emergency pump repair |

#### Maintenance Order Process Flow

```mermaid
flowchart LR
    A[Maintenance Notification] --> B[Maintenance Order Created]
    B --> C[Planning: Labor, Spare Parts, Tools]
    C --> D[Order Release]
    D --> E[Execution / Confirmation]
    E --> F[Technical Completion]
    F --> G[Settlement to Cost Center/Asset]
    G --> H[Business Completion]
```

#### Spare Parts and MRP Integration

Spare parts consumed by maintenance orders are typically stocked as regular materials with an MRP type assigned (reorder point or forecast-based). This creates a direct dependency:

- Maintenance orders generate **reservations** against spare part inventory, consuming available stock in the MRP net requirements calculation just like a production order.
- Critical/emergency spares are often planned with **safety stock** buffers explicitly to protect against unplanned maintenance demand, since unplanned corrective maintenance is inherently non-forecastable.
- Preventive maintenance plans (scheduled in advance) generate **planned independent requirements** for spare parts, allowing MRP to procure in advance of the scheduled maintenance date rather than reactively.

$$SafetyStock_{spare} = z \times \sigma_{LT} \times \sqrt{LT}$$

Where $z$ is the service-level factor, $\sigma_{LT}$ is the standard deviation of demand during lead time $LT$.

#### Equipment Downtime and Capacity Planning

Unplanned equipment downtime directly reduces available production capacity, which is a critical input to MRP's capacity requirements planning (CRP) pass:

- A functional location or work center linked to equipment under an active breakdown maintenance order is typically flagged unavailable in the capacity planning table.
- This can cascade into rescheduling of dependent production orders and, transitively, into revised material requirement dates.

**Example**

A stamping press (Equipment #10023456) linked to Work Center WC-PRESS-01 goes down unexpectedly:

1. Operator creates a breakdown maintenance notification (M2 type).
2. System auto-generates a maintenance order and reserves spare parts (hydraulic seal kit) from inventory.
3. Work center capacity is reduced to zero for the outage duration.
4. Capacity leveling (CM25/CM27-equivalent transactions) reschedules dependent production orders.
5. MRP recalculates material requirement dates for components feeding those production orders, potentially triggering expedite messages to procurement.

### Cross-Module Integration Architecture

```mermaid
flowchart TB
    subgraph MM["Materials Management"]
        GR[Goods Receipt]
        INV[Inventory / Stock Types]
    end
    subgraph QM["Quality Management"]
        IL[Inspection Lot]
        UD[Usage Decision]
        QN[Quality Notification]
    end
    subgraph PM["Plant Maintenance"]
        MN[Maintenance Notification]
        MO[Maintenance Order]
        EQ[Equipment / Functional Location]
    end
    subgraph PP["Production Planning / MRP"]
        MRPRUN[MRP Run]
        CRP[Capacity Requirements Planning]
    end
    subgraph FICO["Finance / Controlling"]
        COST[Cost Settlement]
    end

    GR --> IL --> UD --> INV
    UD -->|Reject| QN
    INV --> MRPRUN
    EQ -->|Breakdown| MN --> MO
    MO -->|Spare Part Reservation| INV
    MO -->|Downtime| CRP --> MRPRUN
    MO --> COST
    QN --> COST
```

#### Integration Points Summary

| Source Module | Target Module | Data/Trigger Exchanged |
| --- | --- | --- |
| MM (Goods Receipt) | QM | Inspection lot creation |
| QM (Usage Decision) | MM | Stock type transfer (inspection → unrestricted/blocked) |
| QM (Usage Decision) | MRP | Availability recalculation |
| PM (Breakdown Notification) | PP/MRP | Capacity reduction, order rescheduling |
| PM (Maintenance Order) | MM | Spare part reservation and goods issue |
| PM/QM | FI/CO | Cost settlement to cost centers, orders, or assets |
| QM (Vendor rating) | MM | Source list / quota arrangement adjustment |

**Key Points**

- QM and PM are not isolated modules — they are control layers that gate material availability (QM) and production capacity (PM), both of which are direct inputs to MRP's net requirements and scheduling logic.
- Inspection stock handling and breakdown maintenance are the two most common real-world causes of "phantom" MRP shortages that don't reflect true unavailability of physical resources.
- Both modules generate cost objects (notifications, orders) that settle into Controlling, tying quality and reliability performance to financial reporting.

[Inference] The exact transaction codes, stock-type nomenclature, and configuration paths referenced above follow SAP ERP/S4HANA conventions as the most widely deployed reference implementation of these modules; other ERP platforms (Oracle, Infor, Microsoft Dynamics) implement equivalent concepts under different naming and configuration structures.

### Next Steps

- **Related Topics**:
  - Available-to-Promise (ATP) and Backorder Processing
  - MRP Types and Reorder Point Planning
  - Capacity Requirements Planning (CRP) and Finite Scheduling
  - Preventive Maintenance Strategy Scheduling and Maintenance Plans
  - Vendor Evaluation and Source List Management
  - Batch Management and Genealogy Tracing
  - Cost Center Accounting and Order Settlement (CO-PC)