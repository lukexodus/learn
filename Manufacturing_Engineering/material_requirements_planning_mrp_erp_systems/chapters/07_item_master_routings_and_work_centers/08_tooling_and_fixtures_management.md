## Tooling and Fixtures Management

### Overview

Tooling and Fixtures Management is the discipline of tracking, maintaining, and scheduling the physical tools, dies, molds, jigs, fixtures, and gauges required to perform manufacturing operations, integrated with the ERP system so that tooling availability and condition are treated as a planning constraint alongside labor and machine capacity. Tooling is frequently the overlooked third capacity dimension in MRP/ERP environments — routings define work center and labor requirements in detail, but the specific tool or fixture required for an operation, its current condition, its location, and its maintenance schedule are often managed informally outside the system, creating a gap between what the ERP believes is producible and what is actually producible on the shop floor at a given moment.

### Why Tooling Management Matters in MRP/ERP

- **Hidden capacity constraint**: A work center may have available machine and labor capacity, but if the specific tool or fixture required for an operation is unavailable (in use elsewhere, under maintenance, or worn beyond tolerance), the operation cannot proceed — MRP and CRP that do not model tooling as a constraint will show false capacity availability.
- **Quality linkage**: Worn or damaged tooling is a common root cause of quality defects and scrap; tooling condition tracking ties directly into quality management and cost of poor quality.
- **Lead time accuracy**: Tool changeover, tool procurement (for new or replacement tooling), and tool maintenance downtime all affect actual achievable lead time, complementing the standard routing lead time components (see Routings and Operations: Setup, Run, Queue, Move, and Wait Times).
- **Cost accounting**: Tooling cost (acquisition, maintenance, replacement) must be allocated to product cost, either through amortization into overhead rates or as a direct cost element for customer-owned or product-specific tooling.
- **New product introduction**: Tooling design, procurement, and qualification lead time is frequently the longest single lead time element in bringing a new product to production, particularly for injection-molded, stamped, or cast components.

### Categories of Tooling and Fixtures

| Category | Description | Example |
| --- | --- | --- |
| Perishable/Consumable Tooling | Wears out with use and requires periodic replacement | Cutting inserts, drill bits, grinding wheels |
| Durable Tooling | Long-lived but requires periodic maintenance/refurbishment | Injection molds, stamping dies, forging dies |
| Fixtures | Holds/positions the workpiece during an operation, generally reusable indefinitely absent damage | Welding fixtures, machining jigs, assembly fixtures |
| Gauges/Inspection Tooling | Used for quality verification rather than production itself | Go/no-go gauges, CMM fixtures, calibrated measurement tools |
| Customer-Owned Tooling (COT) | Tooling owned by the customer but used at the manufacturer's facility | Molds owned by an OEM customer, used by a contract manufacturer |

### Tooling Data Structure in ERP

```mermaid
flowchart TB
    T[Tool/Fixture Master Record] --> A[Identification: Tool ID, Description, Type]
    T --> B[Location/Storage Assignment]
    T --> C[Associated Item/Routing Operation Links]
    T --> D[Capacity/Availability Status]
    T --> E[Maintenance Schedule and History]
    T --> F[Life Tracking: Cycle Count or Usage Hours]
    T --> G[Cost/Ownership Data]
    T --> H[Calibration Data - for gauges]
```

**Key Points**

- **Identification**: Unique tool ID, description, classification (tool type, material, specification).
- **Routing linkage**: Which operations, on which items, require this specific tool — this is the critical linkage that allows the tool to be treated as a planning constraint tied to specific production orders.
- **Location/storage**: Physical location (tool crib, work center staging area) for retrieval; supports tool tracking and reduces search/retrieval non-value-added time.
- **Availability status**: In use, available, under maintenance, awaiting repair, retired — analogous to a work center's capacity status but at the tool level.
- **Life tracking**: Cumulative usage (cycle count for dies/molds, hours for some tooling) tracked against a defined service life or maintenance interval trigger.
- **Maintenance schedule**: Preventive maintenance intervals (by calendar time, cycle count, or both), maintenance history log, next scheduled maintenance date.
- **Cost/ownership data**: Acquisition cost, depreciation/amortization method, ownership (company-owned vs. customer-owned), replacement cost.
- **Calibration data**: For gauges and inspection tooling, calibration due dates and certificate references — often tied into the quality management module.

### Tooling as a Routing/Capacity Constraint

**Key Points**

- In more sophisticated ERP or MES (Manufacturing Execution System) configurations, a routing operation references not only a work center but also a specific required tool or fixture ID.
- Advanced capacity planning logic can then check tool availability alongside work center and labor availability when scheduling an operation — if the required tool is committed to another job or under maintenance, the system flags a scheduling conflict even if the work center itself is free.
- Where this integration is absent (common in many mid-market ERP implementations), tooling availability must be managed manually by production schedulers and shop floor supervisors, reintroducing the risk of a schedule that looks feasible in the system but is infeasible in reality. [Inference: the degree of native tooling-capacity integration varies significantly across ERP systems and editions; many implementations rely on supplementary spreadsheets, MES modules, or dedicated tool-crib management systems rather than fully integrated ERP-native tooling capacity planning.]

### Tool Life and Maintenance Triggers

**Key Points**

- **Cycle-based maintenance**: Maintenance or replacement triggered after a defined number of production cycles (e.g., "replace stamping die insert every 50,000 hits").
- **Calendar-based maintenance**: Maintenance triggered on a fixed schedule regardless of usage (e.g., quarterly preventive maintenance), often used in combination with cycle-based triggers.
- **Condition-based maintenance**: Maintenance triggered by direct measurement of tool condition (wear measurement, dimensional inspection) rather than a fixed interval — more precise but requires inspection infrastructure.

**Example — Tool Life Tracking Record**

| Field | Value |
| --- | --- |
| Tool ID | DIE-4471-A |
| Tool Type | Progressive Stamping Die |
| Associated Item | Bracket-Assy-2201 |
| Rated Life | 500,000 cycles |
| Current Cycle Count | 412,000 cycles |
| Remaining Life | 88,000 cycles (~17.6%) |
| Last Maintenance Date | 2026-07-15 |
| Next Scheduled Maintenance | Every 100,000 cycles or 6 months, whichever comes first |
| Status | Active — Monitor for Replacement Planning |

**Formula — Remaining Tool Life Percentage**

$$\text{Remaining Life \%} = \frac{\text{Rated Life} - \text{Current Cycle Count}}{\text{Rated Life}} \times 100$$

### Tooling Lead Time in New Product Introduction

**Key Points**

- For products requiring dedicated tooling (injection molds, stamping dies, custom fixtures), tool design and fabrication lead time is frequently the single longest lead time element in the entire product introduction timeline — commonly measured in months rather than weeks for complex tooling.
- This tooling lead time must be explicitly planned as a predecessor activity before production routing lead time becomes relevant at all; it typically falls under project/program management rather than standard MRP planning, but its completion date becomes an input constraint to when the item can first be released to production.
- Tool qualification (first article inspection using the new tool, dimensional verification, process capability studies) adds additional time after physical tool completion before the tool is approved for production use — this qualification step should not be omitted from tooling lead time estimates.

### Tooling Cost Allocation Methods

| Method | Description | Best Suited For |
| --- | --- | --- |
| Amortization into Overhead Rate | Tool cost spread across expected production volume, embedded in the work center overhead rate | Company-owned tooling used across ongoing production |
| Direct Customer Charge | Tooling cost billed directly to the customer as a one-time charge, often for customer-specific tooling | Contract manufacturing, customer-owned tooling arrangements |
| Capitalized Asset with Depreciation | Tool treated as a fixed asset on the balance sheet, depreciated over its useful life per standard accounting policy | High-value, long-life tooling (molds, dies) |
| Expensed at Acquisition | Tool cost fully expensed in the period acquired rather than capitalized | Low-value, short-life, or consumable tooling |

### Tool Crib / Tool Room Management

**Key Points**

- Many manufacturing environments maintain a **tool crib** — a controlled storage and issue point for tooling, often integrated with the ERP or MES for check-out/check-in transaction tracking.
- Tool crib transactions (issue, return, condition report) provide the usage data feeding cycle-based tool life tracking and support accountability for tool loss or damage.
- Barcode or RFID-based tool tracking is commonly used to automate check-out/check-in transactions and reduce manual data entry errors in tool location and availability status.

### Common Pitfalls

- **Tooling not linked to routing operations in the system**: Tool requirements known only informally by experienced operators/schedulers, with no system record connecting a specific tool to a specific operation — this creates schedule risk invisible to MRP/CRP.
- **No preventive maintenance schedule tracked in the system**: Tool maintenance managed reactively (fix when it breaks or produces defects) rather than proactively, causing unplanned downtime and potential quality escapes from undetected tool wear.
- **Tool life/cycle tracking not integrated with production reporting**: Cycle counts not automatically incremented from actual production transactions, requiring manual tracking that is prone to error or neglect.
- **Long tooling lead times omitted from new product introduction schedules**: Tooling procurement treated as a minor line item rather than the critical-path activity it frequently is, causing systematic delays in production ramp-up.
- **Customer-owned tooling not clearly flagged/segregated**: Ambiguous ownership tracking creating disputes or confusion during audits, tooling relocation, or contract transitions.
- **No formal tool qualification step before production release**: A newly fabricated or repaired tool put into production use without dimensional verification or first article inspection, risking systemic quality defects across an entire production run before the issue is detected.

### Related Topics

- Routings and Operations: Setup, Run, Queue, Move, and Wait Times
- Work Center and Resource Definition
- Standard Times and Time Studies
- Manufacturing Lead Time Components
- Standard Cost Roll-Up from the BOM
- Capacity Requirements Planning (CRP)
- Preventive Maintenance Management (PM) in ERP
- New Product Introduction (NPI) Process Management
- First Article Inspection and Quality Management