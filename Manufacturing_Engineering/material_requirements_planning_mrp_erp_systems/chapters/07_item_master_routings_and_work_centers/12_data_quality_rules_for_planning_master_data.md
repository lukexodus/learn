## Data Quality Rules for Planning Master Data


### Overview

Data Quality Rules for Planning Master Data are the validation logic, governance policies, and control mechanisms that ensure the item master, BOM, routing, and work center data feeding MRP and capacity planning remain accurate, complete, and internally consistent over time. Every prior topic in this chapter — item master views, planning attributes, UOM conversions, work centers, routings, standard times, tooling, calendars, and production versions — depends on the underlying data being correct; this topic addresses the cross-cutting discipline of *how* that correctness is defined, validated, and maintained as an ongoing system capability rather than a one-time setup activity.

### Why Data Quality Rules Matter

- **MRP output is only as reliable as its inputs**: The MRP net requirements calculation, capacity load calculation, and cost roll-up are deterministic functions of master data; there is no algorithmic sophistication that compensates for incorrect source data — a principle sometimes summarized as "garbage in, garbage out."
- **Errors compound across a interconnected data model**: Item master, BOM, routing, and work center data are not independent; an error in one object (e.g., an incorrect UOM conversion) propagates into every calculation that references it (MRP explosion, cost roll-up, capacity planning), often in ways that are difficult to trace back to the root cause after the fact.
- **Planner trust and system adoption**: When planners repeatedly encounter system-generated recommendations that prove unreliable due to underlying data errors, they lose confidence in the system and revert to manual workarounds (spreadsheets, informal knowledge) — a well-documented failure mode that undermines the entire ERP investment regardless of how well the software itself functions.
- **Certification and audit requirements**: Formal frameworks (e.g., Class A MRP II/ERP certification standards) treat master data accuracy as a foundational prerequisite metric, alongside inventory record accuracy and BOM accuracy, before an organization can be considered to have a mature, reliable planning system.

### Categories of Data Quality Rules

```mermaid
flowchart TD
    A[Data Quality Rule Categories] --> B[Completeness Rules]
    A --> C[Validity/Format Rules]
    A --> D[Consistency/Cross-Reference Rules]
    A --> E[Timeliness Rules]
    A --> F[Uniqueness Rules]
    A --> G[Referential Integrity Rules]
```

#### 1. Completeness Rules

**Key Points**

- Mandate that all required fields within each item master view are populated before an item can be released to active status (see Item Master Data Structure and Views).
- Example rules: an item with MRP Type = "MRP-Planned" cannot be released without a populated lead time and lot sizing rule; a purchased item cannot be released without at least one assigned vendor in the purchasing view; a manufactured item cannot be released without an assigned production version linking a valid BOM and routing.
- Completeness rules are typically enforced through **mandatory field configuration** and **workflow gating** (an item creation workflow that blocks progression to "Active" status until all required departmental views are complete — see the governance model described in Item Master Data Structure and Views).

#### 2. Validity/Format Rules

**Key Points**

- Ensure that populated data conforms to expected formats, ranges, and business logic constraints, independent of whether other related fields are consistent with it.
- Example rules: lead time must be a positive number within a plausible range (flagging a lead time of 0 days or 900 days as likely data entry error); UOM conversion factors must be positive non-zero values; safety stock cannot exceed a configured multiple of average demand without triggering a review flag.
- Often implemented as **field-level validation** at data entry time, preventing invalid values from being saved in the first place, which is generally more effective than downstream detection because it stops the error before it can propagate.

#### 3. Consistency/Cross-Reference Rules

**Key Points**

- Validate that related data elements across different objects or views agree with one another.
- Example rules: an item's BOM UOM and the component's base UOM must have a defined conversion factor (see Units of Measure and Conversions); a routing operation's work center must exist and be active in the work center master; a production version's referenced BOM and routing must both be currently effective (not expired) as of the order date (see Production Versions and Resource Assignment).
- These rules are inherently more complex to implement than single-field validity rules because they require querying across multiple master data objects, but they catch a category of error that field-level validation cannot — individually valid values that are collectively inconsistent.

#### 4. Timeliness Rules

**Key Points**

- Address the risk that master data was accurate when originally entered but has since become stale relative to current operating reality.
- Example rules: flag items whose lead time has not been reviewed/updated in over a defined period (e.g., 12 months) for planner review; flag routings whose standard times have not been validated against actual production reporting within a defined window (see Standard Times and Time Studies); flag factory calendars not yet extended into the upcoming planning horizon (see Factory Calendars and Shift Patterns).
- Timeliness rules are generally implemented as **periodic exception reports** rather than real-time blocking validation, since staleness is a matter of degree rather than a binary pass/fail condition at the moment of data entry.

#### 5. Uniqueness Rules

**Key Points**

- Prevent duplicate master data records that create planning ambiguity.
- Example rules: no two active item master records with functionally identical specifications should exist under different item numbers (duplicate item detection); no item should have two BOMs simultaneously flagged as the primary/active BOM for the same effective date range without an explicit alternate/production-version relationship.
- Duplicate detection is often the hardest category to enforce purely through system validation, since duplicates frequently arise from different departments or sites independently creating similar items without visibility into each other's work — this is as much an organizational governance challenge as a technical validation challenge.

#### 6. Referential Integrity Rules

**Key Points**

- Ensure that every reference from one master data object to another points to a record that actually exists and is in an appropriate status.
- Example rules: a BOM component reference must point to an existing, active item master record; a routing operation's work center reference must point to an existing, active work center; an item flagged as obsolete should not remain referenced as an active component on any currently effective BOM.
- Referential integrity violations are often the easiest category to detect systematically (since they are structural rather than judgment-based), making them good candidates for automated, frequent (even daily) system-generated exception reports.

### Data Quality Rule Enforcement Points

```mermaid
flowchart LR
    A[Data Entry Time] --> B[Field-Level Validation]
    C[Workflow/Approval Time] --> D[Completeness Gating]
    E[Periodic Batch Audit] --> F[Exception Report Generation]
    G[Transaction Time] --> H[Real-Time Cross-Reference Check]
    B --> I[Prevent Bad Data at Source]
    D --> I
    F --> J[Detect Drift After the Fact]
    H --> I
```

**Key Points**

- **Preventive controls** (field-level validation, workflow gating, real-time cross-reference checks at transaction time) stop errors before they enter the system — generally the most effective and lowest-cost point of enforcement, since the cost of correcting an error grows substantially the further downstream it is discovered.
- **Detective controls** (periodic batch audits, exception reports) catch errors that preventive controls missed or that emerged from data staleness rather than initial entry error — necessary as a safety net but inherently reactive.
- A mature data quality program typically layers both approaches: strong preventive controls to minimize the error rate at the point of entry, combined with systematic detective controls to catch what preventive controls cannot (particularly timeliness-related drift, which by definition cannot be caught at the original entry time).

### Example Data Quality Rule Set for MRP-Critical Fields

| Field | Rule Type | Rule Logic |
| --- | --- | --- |
| Lead Time | Validity | Must be > 0 and < configured maximum threshold (e.g., 365 days) for the item type |
| Lot Sizing Rule | Completeness | Must be populated for any item with MRP Type = "MRP-Planned" |
| Safety Stock | Validity + Consistency | Must be ≥ 0; flagged for review if > configured multiple of average demand |
| BOM Component UOM | Consistency | Must have a valid, non-zero conversion factor to the component's base UOM |
| Routing Work Center Reference | Referential Integrity | Must reference an existing, active work center record |
| Item Status | Referential Integrity | Obsolete items must not appear as active components on any currently effective BOM |
| Production Version Effectivity | Timeliness + Consistency | BOM and routing referenced by an active production version must both currently be within their effectivity date range |
| Standard Time (Setup/Run) | Timeliness | Flagged for review if not validated against actual production data within the configured review interval |

### Data Governance Roles and Responsibilities

**Key Points**

- **Data Steward/Master Data Owner**: Typically a cross-functional role (or small team) responsible for defining and maintaining data quality rules, monitoring exception reports, and coordinating corrective action across departments — distinct from the individual departmental owners of specific item master views (purchasing, planning, engineering, costing).
- **Departmental Data Owners**: Each functional area (purchasing, planning, engineering, quality, costing) remains responsible for the accuracy of the specific item master view(s) it owns, even though overall data quality governance may be centrally coordinated.
- **Change Control Integration**: Data quality governance should be tightly integrated with Engineering Change Management (see Engineering Change Management: ECR, ECO, and ECN), since a significant proportion of master data drift originates from engineering changes not being fully or correctly propagated into all affected master data objects.

### Measuring Data Quality

**Key Points**

- **Audit-based accuracy percentage**: Similar in structure to BOM Accuracy Auditing, periodic sampling audits can be extended to item master, routing, and work center data, producing an accuracy percentage metric trackable over time.
- **Exception report volume and aging**: Tracking the number of open data quality exceptions and how long they remain unresolved provides a leading indicator of data governance health, complementing lagging accuracy audit results.
- **Planner override/manual intervention frequency**: A high rate of planners manually overriding system-generated recommendations (planned order quantities, dates, or production version selections) can be an indirect signal of underlying data quality problems, since planners often develop informal workarounds when they've learned not to trust specific system outputs.

### Common Pitfalls

- **Data quality treated as an IT/system configuration issue rather than a cross-functional governance discipline**: Validation rules implemented technically but without corresponding organizational ownership and accountability for actually resolving flagged exceptions.
- **Preventive controls implemented without detective controls, or vice versa**: Relying solely on entry-time validation misses timeliness-related drift; relying solely on periodic audits allows preventable errors to enter the system and propagate before detection.
- **Rules defined once and never recalibrated**: Validity thresholds (e.g., "flag lead times over 365 days") set at initial implementation and never revisited as the business, product mix, or supply base evolves, causing rules to become either too permissive or too restrictive over time.
- **No clear ownership for resolving detected exceptions**: Exception reports generated regularly but with no assigned accountability for reviewing and correcting flagged records, causing the reports to be ignored and the underlying data quality problems to persist indefinitely.
- **Data quality rules siloed by department without cross-reference validation**: Each department validates its own view in isolation without system-enforced consistency checks across views (e.g., purchasing lead time and planning lead time maintained independently without reconciliation), allowing contradictory data to coexist undetected.
- **Underestimating the organizational change management required**: Introducing stricter data quality rules into a previously loosely governed system without adequate training, communication, and phased rollout can create significant user resistance and workarounds, undermining the initiative's long-term sustainability. [Inference: the specific degree of resistance and the effectiveness of various change management approaches vary substantially by organizational culture and are not governed by a single documented standard.]

### Related Topics

- Item Master Data Structure and Views
- BOM Accuracy Auditing
- Units of Measure and Conversions
- Engineering Change Management: ECR, ECO, and ECN
- Standard Times and Time Studies
- Production Versions and Resource Assignment
- Master Data Governance in ERP Systems
- Class A MRP II / ERP Certification Standards