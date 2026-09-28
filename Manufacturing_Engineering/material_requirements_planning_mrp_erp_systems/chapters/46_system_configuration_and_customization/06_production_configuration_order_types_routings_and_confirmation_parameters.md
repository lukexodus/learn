## Production Configuration: Order Types, Routings, and Confirmation Parameters


### Definition and Purpose

Production Configuration is the set of Implementation Guide activities that establish how manufacturing execution is structured, sequenced, and recorded within the ERP system, once MRP Configuration has determined *what* and *when* to produce. Where MRP parameters govern planning behavior, Production Configuration governs execution: how a production order is created and classified, how the manufacturing steps themselves are defined and sequenced (routing), and how actual production activity is recorded back into the system (confirmation).

This configuration domain is the direct execution-layer counterpart to the planning-layer decisions made in MRP Configuration, and its output — actual component consumption and finished goods receipt postings — feeds directly into the Inventory Management and Finance integration points discussed in Logistics Configuration.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[MRP Configuration] --> B[Planned Order Generation]
    B --> C[Production Order Type Configuration]
    C --> D[Routing Configuration]
    D --> E[Production Execution]
    E --> F[Confirmation Configuration]
    F --> G[Component Consumption / Finished Goods Receipt]
```

### Core Production Configuration Components

```mermaid
flowchart TD
    ProdConfig[Production Configuration] --> OT[Order Types]
    ProdConfig --> RT[Routings / Work Centers]
    ProdConfig --> CP[Confirmation Parameters]
```

### Production Order Types

The production order type is the foundational classification object that controls number ranges, screen layout, costing behavior, and settlement rules for a manufacturing execution document — directly analogous in structural role to sales document types and purchasing document types configured elsewhere in Logistics Configuration.

**Key Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Order Type Definition | Classifies the production order category (standard production, rework, engineering/prototype order) |
| Number Range Assignment | Sequential numbering scheme, often segmented by plant or order category |
| Costing Variant Assignment | Determines how planned and actual production costs are calculated and valued |
| Settlement Profile | Defines how completed order costs are settled to the receiving cost object (finished goods inventory, cost center, or sales order) |
| Status Management Scheme | Defines the allowed sequence of order statuses (created, released, confirmed, technically complete, closed) |

**Key Points**

- Order type differentiation between standard production and rework/exception order categories allows distinct cost tracking and reporting visibility into non-standard manufacturing activity, which is often a specific requirement surfaced during Business Process Workshops for quality-sensitive manufacturing environments
- Settlement profile configuration directly determines how production costs ultimately post to Finance, making this a key cross-functional configuration point requiring coordination with the Finance Configuration team, particularly around cost variance handling (planned vs. actual cost differences)

### Order Status Management

Production order status control governs which actions are permitted at each stage of the order lifecycle, providing a system-enforced process discipline layer.

```mermaid
flowchart LR
    A[Created] --> B[Released]
    B --> C[Partially Confirmed]
    C --> D[Fully Confirmed]
    D --> E[Technically Complete]
    E --> F[Closed/Settled]
```

**Key Points**

- Status-dependent authorization (e.g., preventing component consumption postings against an order that has not been released) is a common configuration-driven control mechanism, reducing reliance on purely manual process discipline

### Routing Configuration

A routing defines the sequence of operations, work centers, and standard time values required to manufacture a material, serving as the execution-level blueprint that the production order references at creation time.

**Key Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Work Center Definition | Represents a production resource (machine, labor pool, work station) with associated capacity and cost rate data |
| Operation Sequence | Defines the ordered list of manufacturing steps and their work center assignment |
| Standard Values | Defines expected setup time, machine time, and labor time per operation, used for both capacity planning and cost calculation |
| Routing Usage/Task List Type | Classifies the routing for different purposes (production, engineering reference, cost estimation only) |

```mermaid
flowchart TD
    A[Work Center: Cutting] --> B[Operation 10: Cut Raw Material]
    B --> C[Work Center: Assembly]
    C --> D[Operation 20: Assemble Components]
    D --> E[Work Center: Quality Inspection]
    E --> F[Operation 30: Final Inspection]
    F --> G[Work Center: Packaging]
    G --> H[Operation 40: Pack Finished Good]
```

**Key Points**

- Work center cost rate configuration (labor rate, machine rate, overhead rate) directly feeds production order cost calculation, making routing configuration another key integration point with Finance and Controlling configuration rather than a purely operational/technical setup activity
- Standard value accuracy directly affects both capacity planning reliability (used by MRP-adjacent capacity leveling functions) and production cost variance analysis; routings built with placeholder or unvalidated standard values are a common source of downstream cost variance investigation during early production support

### Work Center Capacity Configuration

Work centers carry capacity definitions used to validate whether planned production load is feasible within available resource capacity — a function that operates downstream of the MRP planning run discussed in MRP Configuration.

| Element | Purpose |
| --- | --- |
| Capacity Category | Defines the type of capacity being modeled (machine, labor, setup) |
| Available Capacity Formula | Defines operating time, shift patterns, and utilization/efficiency factors |
| Capacity Requirements Calculation | Derived from routing standard values multiplied by planned order quantities |

$$\text{Capacity Load \%} = \frac{\text{Capacity Requirement}}{\text{Available Capacity}} \times 100\%$$

A capacity load consistently exceeding 100% across the planning horizon typically signals either a genuine resource constraint requiring business decision (overtime, subcontracting, capacity investment) or a routing/work center configuration error understating available capacity.

### Confirmation Parameters

Confirmation is the process by which actual production execution data — quantities produced, time consumed, components used — is recorded back into the system against the production order, triggering inventory movements and cost postings.

**Key Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Confirmation Type | Defines whether confirmation is recorded per individual operation or only at final order completion |
| Automatic Goods Movement Settings | Determines whether component consumption and finished goods receipt are posted automatically upon confirmation, or require separate manual posting |
| Milestone Confirmation Points | For long-running production orders, defines intermediate confirmation checkpoints rather than requiring only start/end confirmation |
| Variance Tolerance | Defines acceptable deviation thresholds between planned and confirmed quantities/times before triggering exception handling |
| Reason Codes for Variance | Classification scheme requiring explanation when confirmed values deviate materially from planned values (e.g., scrap, rework, machine downtime) |

```mermaid
flowchart LR
    A[Operation Execution] --> B[Confirmation Entry]
    B --> C{Automatic Goods Movement?}
    C -->|Yes| D[Automatic Component Consumption + Finished Goods Receipt]
    C -->|No| E[Manual Goods Movement Posting Required]
    B --> F{Variance Beyond Tolerance?}
    F -->|Yes| G[Reason Code Required]
    F -->|No| H[Standard Confirmation Processing]
```

**Key Points**

- Automatic goods movement configuration ("backflushing") reduces manual transaction volume and shop-floor data entry burden, but requires confidence in bill of material accuracy, since backflushed component consumption is calculated from the BOM rather than manually verified at the point of consumption — an accuracy dependency that should be validated during Conference Room Pilot cycles before enabling automatic movement broadly
- Reason code configuration for variance provides the structured data foundation for later production performance analysis (e.g., scrap rate trending, downtime root cause analysis), and is frequently underspecified in initial configuration passes, limiting the analytical value of confirmation data captured post-go-live

### Configuration Register Example

| Config ID | Element | Requirement ID | Setting | Status |
| --- | --- | --- | --- | --- |
| PC-001 | Order Type: Standard Production | (Production Process Design) | ZP01 - Standard Order, Std Costing Variant | Complete |
| PC-002 | Order Type: Rework | (Quality Process Design) | ZP02 - Rework Order, Separate Settlement | Complete |
| PC-003 | Confirmation: Automatic Goods Movement | (Shop Floor Efficiency Requirement) | Enabled for BOM-stable materials only | In Test |
| PC-004 | Variance Reason Codes | (Production Analytics Requirement) | Scrap, Rework, Downtime, Material Shortage | Complete |

### Relationship to Testing

Production Configuration should be validated end-to-end within the Plan-to-Produce test scenario referenced in Logistics Configuration, since order type, routing, and confirmation settings interact continuously across a single production order's lifecycle rather than functioning as independently testable units:

$$\text{Requirement ID} \rightarrow \text{MRP Planned Order} \rightarrow \text{Production Order (Order Type)} \rightarrow \text{Routing Execution} \rightarrow \text{Confirmation} \rightarrow \text{Cost Settlement}$$

### Common Pitfalls

- Building routings with placeholder or unvalidated standard time values, undermining both capacity planning reliability and cost variance accuracy
- Enabling automatic goods movement (backflushing) before bill of material accuracy has been sufficiently validated, propagating BOM errors silently into inventory and cost postings
- Under-configuring variance reason codes, limiting the organization's ability to analyze production performance trends post-go-live
- Treating order type, routing, and confirmation configuration as independently testable rather than validating the full production order lifecycle end-to-end
- Misaligning settlement profile configuration with Finance Configuration's cost variance handling expectations, causing unexpected cost postings discovered only during month-end close testing

**Next Steps**

- MRP Configuration: Planning Strategies, MRP Types, Lot Size Settings, and Time Fences
- Logistics Configuration
- Finance Configuration
- Bill of Material and Routing Configuration
- Capacity Planning and Leveling
- Integration Testing and Cross-Module Validation