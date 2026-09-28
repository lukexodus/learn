## Self Service Analytics and Data Democratization


### Definition and Scope

Self-service analytics (SSA) is an approach to business intelligence in which non-technical business users — planners, buyers, production supervisors — query, visualize, and analyze data without depending on IT or a dedicated BI team to write reports on their behalf. Data democratization is the broader organizational goal that SSA supports: making governed, trustworthy data accessible to the people who need it, at the moment they need it, in a form they can interpret without specialized query skills.

In an MRP/ERP context, this matters because operational data — inventory levels, work order status, purchase order aging, supplier lead times — is generated continuously by transactional systems, but decisions using that data are made by people (planners, buyers) who are not SQL engineers. Traditional BI delivery (IT builds a fixed report, business waits days/weeks for changes) creates a bottleneck that is incompatible with the pace of operational decision-making in manufacturing and distribution environments.

### Core Architecture Components

**1. Semantic Layer**

The semantic layer translates raw database schema (normalized tables like `work_order_operations`, `inventory_transactions`, `po_line_items`) into business-friendly entities ("On-Time Delivery," "Inventory Turns," "Late Purchase Orders") that users can drag-and-drop without understanding joins or foreign keys. Tools implementing this: Looker (LookML), Power BI (Datasets/composite models), Tableau (Data Source layer), dbt (metrics layer + `semantic_models`).

**2. Data Access Tier**

Two architectural patterns dominate:

- **Direct query / live connection**: BI tool issues SQL against the operational database or a replica in real time. Low latency to data changes, but risks contention with OLTP workloads on the live ERP database.
- **Extract-based**: Data is periodically materialized into an in-memory or columnar store (Power BI's VertiPaq, Tableau Hyper extracts). Better performance for large aggregations, but introduces data staleness that must be communicated to users.

**3. Governed Data Catalog**

A catalog (e.g., Alation, Collibra, Microsoft Purview, or lighter-weight options like dbt's auto-generated docs) provides discoverability: what tables/metrics exist, who owns them, what a given field actually means (`quantity_on_hand` vs `quantity_available` vs `quantity_allocated` — distinctions that are easy to conflate and produce materially wrong planning decisions if confused).

**4. Self-Service Visualization/Query Tools**

Power BI, Tableau, Looker, Metabase, or embedded analytics inside the ERP/MRP application itself. The trend in modern MRP/ERP suites (NetSuite SuiteAnalytics, Dynamics 365 embedded Power BI, Odoo's built-in pivot/dashboard views) is to embed lightweight self-service directly in the transactional UI, reducing context-switching.

### The MRP-Specific Data Democratization Problem

MRP systems generate several data domains that benefit disproportionately from self-service access, because the questions asked of this data are frequent, varied, and time-sensitive — exactly the profile that breaks a request-a-report-from-IT workflow:

| Domain | Example Self-Service Question | Why It's Ad Hoc |
| --- | --- | --- |
| Material shortages | "Which open work orders are blocked by component X this week?" | Changes hourly as receipts post |
| Supplier performance | "Which suppliers missed promise date >3 times this quarter?" | Ad hoc, varies by category manager |
| Inventory aging | "What raw material hasn't moved in 90 days, by warehouse?" | Different thresholds per user/purpose |
| Capacity utilization | "Which work centers are over 90% loaded next week?" | Planners need this daily, differently sliced |

A centralized reporting team cannot anticipate every slice and filter combination these questions require; self-service lets the planner reshape the analysis themselves.

### Governance: The Tension Self-Service Must Resolve

Self-service analytics without governance produces "spreadmart" proliferation — every planner maintains a personal Excel extract, each with slightly different logic, leading to conflicting numbers in the same meeting. The architectural answer is governed self-service:

- **Certified datasets**: IT/data team curates and certifies a small number of trusted semantic models (e.g., "Certified: Inventory On-Hand by Warehouse"). Users build their own visuals *on top of* certified data, rather than writing their own extraction logic.
- **Row-level security (RLS)**: A planner should see only their assigned material categories or plants; a purchasing agent should see only their supplier portfolio. Implemented via RLS rules in the BI semantic layer keyed to the user's identity, often synced from the ERP's own role/permission model.
- **Metric standardization**: A single authoritative definition for "on-time delivery" (e.g., received within ±2 days of promise date) prevents each department from calculating it differently.
- **Data lineage and freshness indicators**: Users need to know if they are looking at real-time transactional data or last night's extract, since MRP decisions (e.g., expediting a purchase order) are highly time-sensitive.

### Data Freshness and the Real-Time Requirement

MRP execution decisions (dispatch a work order, expedite a shortage) have a lower tolerance for stale data than strategic/financial reporting does. This creates an architectural fork:

- **Operational self-service** (shortage lists, dispatch lists): typically requires near-real-time or direct-query access to the operational database, often via a read replica to avoid impacting OLTP performance.
- **Analytical self-service** (trend analysis, supplier scorecards, capacity forecasting): tolerates extract/ELT latency of hours, and benefits more from a dimensional model (star schema) than from live transactional tables.

$$\text{Data Latency Tolerance} \propto \frac{1}{\text{Decision Urgency}}$$

### Reference Architecture Diagram

```mermaid
flowchart LR
    subgraph Source["Operational Layer"]
        ERP[(ERP / MRP<br/>Transactional DB)]
    end

    subgraph Integration["Integration Layer"]
        CDC[Change Data Capture /<br/>Scheduled ELT]
        DW[(Data Warehouse<br/>Star Schema)]
        Replica[(Read Replica)]
    end

    subgraph Semantic["Governed Semantic Layer"]
        Metrics[Certified Metrics &<br/>Business Definitions]
        RLS[Row-Level Security<br/>Rules]
    end

    subgraph SelfService["Self-Service Consumption"]
        Planner[Planner:<br/>Shortage Dashboards]
        Buyer[Buyer:<br/>Supplier Scorecards]
        Exec[Executive:<br/>KPI Summary]
    end

    ERP -->|near-real-time| Replica
    ERP -->|batch| CDC
    CDC --> DW
    Replica --> Metrics
    DW --> Metrics
    Metrics --> RLS
    RLS --> Planner
    RLS --> Buyer
    RLS --> Exec
```

### Implementation Pattern: Embedded Self-Service in an MRP Application

For a custom MRP/DMS system (as opposed to buying a commercial suite with built-in analytics), self-service can be layered in incrementally:

**Stage 1 — Parameterized Reports**: Pre-built reports with user-adjustable filters (date range, plant, category). Lowest engineering cost, limited flexibility.

**Stage 2 — Pivot/Slice Interface on Governed Views**: Expose a small number of denormalized, pre-joined database views (e.g., `vw_work_order_status_flat`) to a lightweight pivot-table frontend (e.g., a React table with grouping, or embedding a tool like Metabase pointed at read-only views). This is usually the highest-leverage stage for an internal LGU/SME system: it avoids exposing raw normalized schema to end users while giving real flexibility.

**Stage 3 — Full BI Tool Integration**: Connect Power BI/Tableau/Metabase/Looker to a proper analytical layer (star schema or semantic model), with SSO and RLS tied to the application's own role system.

Example of a governed, flattened view designed specifically for self-service consumption (illustrative, PostgreSQL/Drizzle-adjacent):

```sql
CREATE VIEW vw_work_order_status_flat AS
SELECT
    wo.id AS work_order_id,
    wo.wo_number,
    p.plant_name,
    wc.work_center_name,
    wo.status,
    wo.promise_date,
    wo.actual_completion_date,
    CASE
        WHEN wo.actual_completion_date IS NULL AND wo.promise_date < CURRENT_DATE
            THEN TRUE ELSE FALSE
    END AS is_late,
    m.material_code,
    m.material_description,
    wo.required_qty,
    wo.available_qty,
    (wo.required_qty - wo.available_qty) AS shortage_qty
FROM work_orders wo
JOIN plants p ON p.id = wo.plant_id
JOIN work_centers wc ON wc.id = wo.work_center_id
JOIN materials m ON m.id = wo.material_id;
```

This view intentionally pre-computes derived flags (`is_late`, `shortage_qty`) rather than leaving that logic to be reimplemented inconsistently by each self-service user — a direct application of the "certified metrics" governance principle above.

### Common Anti-Patterns

- **Ungoverned extract sprawl**: Users pull raw data into Excel and apply their own (undocumented, divergent) business logic — the exact failure mode self-service governance exists to prevent.
- **Exposing normalized OLTP schema directly**: Asking business users to join `work_orders` to `work_order_operations` to `routing_steps` themselves produces both incorrect joins and query performance problems on the live transactional database.
- **No usage monitoring**: Without tracking which self-service dashboards/datasets are actually used, organizations accumulate unmaintained artifacts. [Inference] this is a commonly cited failure mode in BI governance literature, though the specific attrition rate varies significantly by organization and is not a fixed, universal figure.
- **Treating self-service as a tooling purchase rather than an organizational capability**: License acquisition without investment in data literacy training and a curated semantic layer tends to reproduce the spreadmart problem inside the new tool.

### Key Metrics to Govern Centrally in an MRP Self-Service Deployment

- On-time delivery / on-time in-full (OTIF)
- Inventory turns and days of supply
- Purchase price variance (PPV)
- Work center utilization / OEE components
- Material shortage count and shortage-days
- Supplier lead time adherence

Each should have a single, documented calculation formula, owned by a named business function (e.g., Planning owns "shortage-days" definition), and enforced at the semantic layer rather than left to individual dashboard authors.

**Related Topics**

- Dimensional Modeling and Star Schema Design for Manufacturing Data
- Row-Level Security Implementation Patterns in BI Semantic Layers
- Change Data Capture (CDC) Architectures for Near-Real-Time Reporting
- KPI Standardization and Metric Governance Frameworks
- OEE (Overall Equipment Effectiveness) Calculation and Data Sourcing
- Data Literacy Programs as an Adoption Prerequisite for Self-Service BI