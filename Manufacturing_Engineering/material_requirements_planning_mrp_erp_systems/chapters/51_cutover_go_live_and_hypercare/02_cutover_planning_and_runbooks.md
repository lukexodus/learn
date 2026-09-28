## Cutover Planning and Runbooks

### Overview

Cutover planning translates the selected go-live strategy into a detailed, time-sequenced execution plan covering the final transition from legacy operations to the production ERP/MRP system. The runbook is the operational artifact that governs this transition — a minute-by-minute or hour-by-hour task list with owners, dependencies, and validation checkpoints that removes ambiguity during the highest-risk window of the entire implementation.

### Cutover Planning Fundamentals

#### Scope Definition

**Key Points**

- Identifies every system, interface, and business process affected during the transition window, not just the primary ERP/MRP modules
- Establishes the "freeze" boundary: the point at which legacy system transactions stop and new-system transactions begin, including how in-flight transactions (open orders, in-process work orders, partially received shipments) are handled
- Defines the cutover window duration (hours, a weekend, or an extended multi-day freeze) based on data volume and validation complexity
- Scopes which go-live strategy elements apply (per the big bang/phased/parallel/pilot decision), since runbook structure differs significantly between a single-event big bang cutover and a sequenced phased cutover

#### Cutover Team Structure

| Role | Responsibility |
| --- | --- |
| Cutover Manager | Owns the runbook, tracks task completion in real time, makes go/no-go calls at checkpoints |
| Data Migration Lead | Executes and validates final data loads (item masters, open orders, inventory balances, BOMs) |
| Functional Leads | Validate their process area's readiness at each checkpoint (planning, procurement, shop floor, finance) |
| Technical/Basis Team | Manages system environment changes, interface activation/deactivation, batch job scheduling |
| Business Process Owners | Confirm business-side readiness (physical inventory freeze, open transaction closure) |
| Communication Lead | Manages status updates to the broader organization throughout the cutover window |

#### Pre-Cutover Activities

**Key Points**

- **Freeze Period Communication**: Advance notice to all affected departments specifying exact freeze start/end times and what transactions are prohibited during freeze
- **Final Data Extract Timing**: Legacy system data extracts for final migration must occur after transaction freeze to avoid capturing stale or in-flight data
- **Physical Inventory Reconciliation**: For MRP-dependent operations, on-hand inventory counts must be reconciled and locked before final balance migration, since MRP net requirements calculations depend entirely on accurate starting inventory
- **Open Order Closure or Carry-Forward Decision**: Explicit disposition for every open purchase order, work order, and sales order — closed in legacy and re-entered, or migrated as-is into the new system
- **Environment Readiness Confirmation**: Production environment configuration, security roles, and interfaces validated as production-ready (not just test-environment-validated) prior to cutover start

### The Cutover Runbook

#### Structure and Format

A cutover runbook is a sequenced task list, typically maintained as a shared tracking document or dedicated cutover management tool, with each entry containing:

**Key Points**

- **Task ID and Description**: Unique identifier and clear, unambiguous action description (e.g., "Execute final item master data load — Batch 3")
- **Owner**: Named individual (not a team or role title) accountable for execution
- **Planned Start/End Time**: Scheduled window, sequenced against dependencies
- **Actual Start/End Time**: Logged in real time during execution for post-cutover review
- **Dependencies**: Predecessor tasks that must complete before this task can begin
- **Validation Criteria**: Explicit, objective pass/fail criteria (e.g., "Record count in target system matches source extract count exactly")
- **Status**: Not Started / In Progress / Complete / Blocked / Failed
- **Rollback Trigger**: Condition under which this task's failure requires invoking contingency procedures

#### Runbook Task Categories

1. **Pre-Freeze Tasks**: Final legacy transaction cleanup, communication broadcasts, environment preparation
2. **Freeze Execution Tasks**: Confirming transaction freeze is in effect across all source systems
3. **Data Migration Tasks**: Sequenced extract-transform-load execution, typically ordered by data dependency (e.g., item master before BOM, BOM before open work orders)
4. **Validation Tasks**: Reconciliation checks comparing source and target record counts, control totals, and spot-check accuracy
5. **Interface Activation Tasks**: Turning on production interfaces (EDI, warehouse systems, financial postings) in the correct sequence to avoid duplicate or orphaned transactions
6. **Business Readiness Tasks**: Final confirmation from functional leads that their area is validated and ready for go-live
7. **Go-Live Declaration**: Formal checkpoint where the cutover manager, with functional lead sign-off, declares the system open for production transactions
8. **Post-Go-Live Immediate Tasks**: First-transaction validation, initial MRP run execution and output review, hypercare team activation

#### Example Runbook Excerpt

| Task ID | Description | Owner | Planned Start | Dependency | Validation Criteria | Status |
| --- | --- | --- | --- | --- | --- | --- |
| CO-014 | Freeze legacy PO creation | Procurement Lead | Fri 18:00 | — | No new POs created after freeze timestamp | Complete |
| CO-022 | Extract final open PO data | Data Migration Lead | Fri 18:30 | CO-014 | Extract count matches legacy report count | Complete |
| CO-031 | Load open POs to production | Data Migration Lead | Fri 20:00 | CO-022 | Load count = extract count, zero error log entries | In Progress |
| CO-045 | Run initial MRP regeneration | MRP Analyst | Sat 06:00 | CO-031, CO-038 (BOM load) | MRP completes without fatal error; exception count within expected range | Not Started |
| CO-050 | Functional lead go-live sign-off | Cutover Manager | Sat 08:00 | All CO-0xx data tasks | All functional leads confirm readiness | Not Started |

### Checkpoint and Go/No-Go Governance

**Key Points**

- Runbooks embed formal go/no-go checkpoints at critical junctures (e.g., after data migration validation, before interface activation, before final go-live declaration)
- Each checkpoint has predefined, objective criteria — not a subjective "feels ready" judgment — to avoid pressure-driven decisions to proceed despite unresolved issues
- Decision authority for each checkpoint is named in advance (typically the cutover manager jointly with the executive sponsor or steering committee representative), preventing ambiguity during a high-stress live event
- A "no-go" or partial rollback decision at any checkpoint should have a predefined contingency procedure already documented in the runbook, not improvised in real time

### Rehearsal: Mock Cutover

**Key Points**

- A full or near-full dry run of the runbook executed in a test/staging environment before the actual production cutover, using production-like data volumes
- Validates task duration estimates (a common failure mode is underestimating data load or validation time, causing the actual cutover to overrun the planned freeze window)
- Surfaces missing dependencies, unclear ownership, or ambiguous validation criteria while consequences are limited to schedule impact rather than production risk
- Best practice is at least one full mock cutover; complex or high-risk cutovers (e.g., big bang across multiple integrated sites) often warrant two, with the second incorporating fixes identified in the first

### Cutover Sequencing Logic

```mermaid
flowchart TD
    A[Pre-Freeze Communication & Prep] --> B[Transaction Freeze Confirmed]
    B --> C[Final Data Extract from Legacy]
    C --> D[Data Load: Item Master]
    D --> E[Data Load: BOM/Routing]
    E --> F[Data Load: Inventory Balances]
    F --> G[Data Load: Open Orders]
    G --> H[Reconciliation & Validation Checks]
    H --> I{Validation Passed?}
    I -->|No| J[Invoke Contingency/Rollback Procedure]
    I -->|Yes| K[Activate Production Interfaces]
    K --> L[Run Initial MRP Regeneration]
    L --> M[Functional Lead Sign-Off]
    M --> N{Go/No-Go Decision}
    N -->|Go| O[Go-Live Declaration]
    N -->|No-Go| J
    O --> P[Activate Hypercare Support]
```

### Common Cutover Risks and Mitigations

**Key Points**

- **Underestimated Data Volume Processing Time**: Mitigated by mock cutover timing validation and building schedule buffer into the runbook
- **Undetected Data Quality Issues Surfacing Only at Load**: Mitigated by pre-freeze data quality audits, not deferring all validation to the cutover window itself
- **Task Owner Unavailability During the Live Event**: Mitigated by naming a backup owner for every critical task in the runbook
- **Scope Creep During Execution** (ad hoc fixes attempted mid-cutover outside the runbook): Mitigated by a strict change-control rule that any deviation from the runbook requires cutover manager approval and is logged
- **Interface Activation Sequencing Errors** producing duplicate or missed transactions: Mitigated by explicit interface activation order in the runbook and a defined verification transaction run immediately after each interface goes live

**Example**

During a mock cutover, a manufacturer discovers that BOM data validation (comparing 40,000 component relationships between source and target) takes 3.5 hours rather than the planned 45 minutes. The runbook is revised to run BOM validation in parallel with inventory balance loading (which has no dependency on BOM completion) rather than sequentially, reducing the critical path by over 2 hours before the actual production cutover.

**Conclusion**

The cutover runbook is the single authoritative execution artifact that converts the abstract go-live strategy into accountable, time-bound, validated action. Its value is proportional to the rigor of its rehearsal — a runbook that has not been tested via mock cutover carries substantially higher execution risk regardless of how thoroughly it was drafted.

**Next Steps**

- Data Migration Validation and Reconciliation Procedures
- Rollback Criteria and Contingency Planning
- Hypercare Support Model and Escalation Tiering
- Go/No-Go Decision Governance and Criteria Definition
- Initial MRP Run Validation and Exception Review Post-Cutover