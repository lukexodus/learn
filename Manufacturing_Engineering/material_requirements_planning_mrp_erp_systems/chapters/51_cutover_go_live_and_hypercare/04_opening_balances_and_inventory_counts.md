## Opening Balances and Inventory Counts

### Overview

Opening balances and inventory counts establish the foundational quantitative starting point from which the new ERP/MRP system calculates all subsequent net requirements, available-to-promise figures, and financial valuations. Because MRP's core logic (gross requirements minus on-hand and scheduled receipts equals net requirements) is entirely dependent on accurate starting inventory, errors introduced at this stage propagate directly into every planned order the system generates from day one.

### The Criticality of Accurate Opening Balances

**Key Points**

- MRP net requirement calculations use on-hand inventory as a direct input; a quantity error of even a few units on a critical component can trigger a false shortage (unnecessary expedite) or mask a real one (missed shortage) in the very first planning run
- Financial inventory valuation at go-live typically becomes the new system's opening general ledger balance, making count accuracy a finance and audit concern in addition to a planning concern
- Unlike most other master data (item master, BOM, routing), inventory balances are inherently time-sensitive and continue changing until the moment of freeze, requiring precise synchronization between the physical count event and the freeze/cutover timeline
- Errors discovered post-go-live are costly to correct because they require reconciling against transactions that have already occurred in the new system, compounding rather than simply overwriting the mistake

### Types of Balances Requiring Migration

| Balance Type | Description | MRP Relevance |
| --- | --- | --- |
| On-hand inventory by location/lot | Physical quantity present in each warehouse/bin/lot | Direct input to net requirements calculation |
| Open purchase order balances | Quantity ordered, received, and outstanding per PO line | Feeds scheduled receipts in MRP logic |
| Open work order balances | Quantity released, completed, and remaining per work order | Feeds scheduled receipts and consumes component allocations |
| Open sales order balances | Quantity ordered and shipped, remaining to fulfill | Feeds gross requirements (demand) |
| In-transit inventory | Quantity shipped but not yet received (interplant or supplier) | Often modeled as a distinct scheduled receipt type |
| Consignment/vendor-owned inventory | Quantity on-site but not yet owned | May be excluded from or specially flagged in on-hand balance depending on business rules |
| Quality hold/inspection inventory | Quantity physically present but not available for consumption | Must be excluded from available on-hand or flagged as unavailable status |

### Physical Inventory Count Approaches

#### Full Physical Count (Wall-to-Wall)

**Key Points**

- Complete count of every item in every location, typically requiring a full or partial operational shutdown
- Provides the highest confidence in starting accuracy but carries the greatest operational disruption and labor cost
- Most appropriate for big bang go-live strategies where a single, comprehensive freeze window already exists

#### Cycle Count Reconciliation

- Leverages an existing, mature cycle counting program to validate balances incrementally in the weeks leading up to cutover rather than a single disruptive event
- Requires that the cycle count program already demonstrates high accuracy (commonly ABC-classified, with A items counted most frequently) before it can be trusted as a substitute for a full count
- Reduces go-live-weekend labor burden but requires sustained counting discipline over an extended pre-cutover period

#### Hybrid Approach

**Key Points**

- High-value or planning-critical items (typically A-classified or components on the critical path for near-term production) receive a full recount immediately before freeze
- Lower-value or low-movement items rely on existing cycle count data validated as sufficiently current
- Balances risk concentration against labor cost, commonly used when a full wall-to-wall count is operationally infeasible

### Opening Balance Migration Process

1. **Freeze Inventory Transactions**: Establish the hard freeze boundary (see freeze periods and transaction backlog handling) after which no further receipts, issues, or adjustments occur in the legacy system
2. **Execute Physical Count**: Conduct the count per the selected approach, using count sheets or mobile scanning tools reconciled against a blind count (no visibility to system-expected quantity) to avoid confirmation bias
3. **Resolve Count Variances**: Investigate and adjust discrepancies between physical count and legacy system book balance before finalizing the migration extract, since migrating an unreconciled variance simply relocates the error into the new system
4. **Extract Final Balances**: Pull the reconciled quantities, valued at the appropriate costing method (standard, average, FIFO) consistent with the new system's configuration
5. **Load and Validate in Target System**: Import balances into the production environment and validate record counts, quantity totals, and valuation totals against the extract
6. **Financial Reconciliation Sign-Off**: Finance confirms the opening inventory valuation ties to the general ledger opening balance before the balances are considered final

```mermaid
flowchart TD
    A[Inventory Transaction Freeze] --> B[Execute Physical Count]
    B --> C[Blind Count vs. Legacy Book Balance]
    C --> D{Variance Identified?}
    D -->|Yes| E[Investigate and Adjust]
    E --> C
    D -->|No| F[Extract Reconciled Balances]
    F --> G[Load Balances to Production System]
    G --> H[Validate Record Count & Quantity Totals]
    H --> I[Finance Reconciliation Sign-Off]
    I --> J[Opening Balances Locked]
    J --> K[First MRP Regeneration Run]
```

### Handling Open Order Balances at Cutover

**Key Points**

- Open purchase orders, work orders, and sales orders require a disposition decision: fully closed and re-created fresh in the new system, or migrated with their existing status (quantity ordered, received-to-date, remaining balance) preserved
- Migrating with preserved status is generally preferred for MRP accuracy, since closing and re-creating loses the original order's history and can disrupt supplier/customer-facing document continuity (PO numbers, order acknowledgments)
- Partially received/completed orders require careful field mapping — the new system's open quantity must reflect (ordered minus received-to-date), not the original full order quantity, or MRP will overstate scheduled receipts

### Common Errors and Mitigations

**Key Points**

- **Timing Mismatch Between Count and Freeze**: Physical count conducted before transaction freeze is fully effective, allowing further movement to occur post-count and pre-migration — mitigated by sequencing the freeze strictly before the count begins
- **Unreconciled Variance Migrated As-Is**: Pressure to meet the cutover schedule leads to migrating known-inaccurate balances "to fix later" — mitigated by treating variance resolution as a hard gate in the runbook, not a deferrable task
- **Double-Counted In-Transit Inventory**: Inventory counted both at the shipping location and receiving location during a count spanning multiple sites — mitigated by clear count-boundary definitions and in-transit inventory tracked as a distinct category
- **Costing Method Discrepancy**: Legacy system's costing method (e.g., average cost) not correctly translated to the new system's configuration (e.g., standard cost), producing a valuation mismatch even when quantities are correct — mitigated by finance validation of unit costs, not only quantities, during reconciliation

**Example**

A manufacturer's blind count reveals a 340-unit shortage on a critical fastener component versus the legacy book balance. Investigation traces the discrepancy to an unrecorded scrap transaction from three weeks prior. The variance is adjusted in the legacy system and the extract re-pulled before migration, preventing the new system's first MRP run from understating the true shortage and issuing a correspondingly late expedite exception message.

**Conclusion**

Opening balances and inventory counts are the data foundation on which the new system's very first planning outputs depend. Because MRP has no mechanism to distinguish an inaccurate starting balance from a genuine supply/demand imbalance, rigor at this stage — full freeze discipline, blind counting, variance resolution before migration, and joint operational/financial sign-off — is a prerequisite for planner trust in the system during the critical early-adoption window.

**Next Steps**

- Freeze Periods and Transaction Backlog Handling
- Data Migration Validation and Reconciliation Procedures
- Initial MRP Run Validation and Exception Review Post-Cutover
- Cycle Counting Program Design and ABC Classification
- Cutover Planning and Runbooks