## Period End and Year End Close


### Overview

Period-end and year-end close is the structured sequence of accounting activities performed at the conclusion of each fiscal period to ensure the general ledger and subledgers accurately reflect all business activity before financial statements are finalized. This process draws together nearly every financial topic covered in this chapter — general ledger postings, accounts payable and receivable open items, fixed asset depreciation, and cash reconciliation — into a single coordinated cycle. For MRP-driven manufacturing operations specifically, period-end close is the point at which the accumulated physical and cost effects of the period's production and procurement activity are finalized, valued, and locked into fiscal periods, directly connecting to the posting period control concepts introduced in the enterprise structure chapter.

### The Period-End Close Sequence

```mermaid
flowchart TD
    A[Sub-Ledger Closing Activities] --> B[Inventory/Materials Close]
    A --> C[AP/AR Open Item Reviews]
    A --> D[Fixed Asset Depreciation Run]
    A --> E[Bank Reconciliation]
    B & C & D & E --> F[Production Order Settlement]
    F --> G[Overhead Allocation]
    G --> H[Cost Center Assessment/Distribution]
    H --> I[Variance Calculation]
    I --> J[GL Reconciliation and<br/>Balance Verification]
    J --> K[Financial Statement Preparation]
    K --> L[Period Lock:<br/>Posting Period Closed]
```

### Inventory and Materials-Related Close Activities

| Activity | Description | MRP Connection |
| --- | --- | --- |
| Physical Inventory / Cycle Counting | Reconciling system-recorded stock quantities against actual physical counts | Discrepancies directly affect the stock quantities MRP's net requirements calculation will use going forward |
| GR/IR Clearing Account Review | Identifying aged, unmatched goods receipt/invoice pairs | An open item aging analysis, as discussed in Accounts Payable, often intensifies at period-end to minimize unreconciled balances on the balance sheet |
| Lower of Cost or Market (LCM) / Net Realizable Value Adjustment | Writing down inventory value when market value falls below carrying cost | Can indicate that MRP-driven inventory policies (safety stock, lot sizing) have produced excess or slow-moving stock |
| Consignment Stock Reconciliation | Verifying that vendor-owned consignment stock (excluded from MRP planning per earlier discussion) is accurately tracked separately from owned inventory | Ensures period-end inventory valuation does not inadvertently include non-owned stock |

$$InventoryAdjustment = Quantity_{physical} - Quantity_{system}$$

**Key Points**

- Physical inventory discrepancies discovered at period-end, once posted as adjustments, immediately become part of the stock quantity MRP's next planning run will net against — meaning a significant inventory count adjustment can materially shift MRP's perceived availability and generate unexpected shortage or excess signals in the subsequent planning cycle.
- Excess and obsolete inventory identified through LCM/NRV review is frequently traced back, in post-close analysis, to specific MRP parameter settings (oversized lot sizes, excessive safety stock, or a discontinued product still carrying active MRP type settings) — making this close activity a recurring feedback source for planning parameter governance.

### Production Order Settlement

**Production order settlement** is the period-end (or, in many implementations, more frequent) process that finalizes the actual costs accumulated on MRP-generated and executed production orders, comparing them against the standard cost at which the finished output was already valued into inventory.

```mermaid
flowchart LR
    A[Production Order:<br/>Actual Costs Accumulated] --> B[Material Consumption<br/>at Actual/Standard]
    A --> C[Labor/Machine Time<br/>Confirmed]
    A --> D[Overhead Applied<br/>via Costing Sheet]
    B & C & D --> E[Total Actual Cost]
    E --> F[Settlement Run]
    F --> G[Compare to Standard Cost<br/>Already Credited to Order]
    G --> H{Variance?}
    H -->|Yes| I[Post Variance to<br/>Price Difference / COGS]
    H -->|No| J[Order Fully Settled,<br/>No Variance]
```

$$Variance_{total} = ActualCost_{accumulated} - (StandardCost_{unit} \times Quantity_{delivered})$$

| Variance Category | Cause |
| --- | --- |
| Price Variance | Actual material cost differs from standard cost assumption |
| Quantity Variance | Actual material consumption differs from BOM-standard quantity (scrap, rework) |
| Efficiency/Time Variance | Actual labor/machine time differs from routing-standard time |
| Overhead Variance | Actual overhead absorption differs from the applied overhead rate |

**Key Points**

- Every production order MRP generates and schedules eventually requires settlement; a backlog of unsettled production orders at period-end is a common close bottleneck, particularly in high-volume discrete manufacturing environments where MRP may generate hundreds or thousands of orders per period.
- Variance analysis performed during settlement is one of the most valuable feedback loops back to MRP-adjacent master data: a persistent quantity variance may indicate the BOM's standard component quantities need revision, while a persistent efficiency variance may indicate the routing's standard time assumptions (which also drive MRP's capacity requirements planning) are inaccurate.
- Orders left technically but not financially complete (technical completion posted, but settlement not yet run) can create a temporary mismatch between the operational view (MRP considers the order's output fully available) and the financial view (the order's final cost is not yet reflected in inventory valuation) — a normal and expected timing difference that should resolve within the settlement cycle.

### Overhead Allocation and Cost Center Assessment

```mermaid
flowchart TD
    A[Cost Center: Plant Overhead] --> B[Allocation Cycle:<br/>Assessment or Distribution]
    B --> C[Cost Center: Machining]
    B --> D[Cost Center: Assembly]
    B --> E[Cost Center: Packaging]
    C & D & E --> F[Absorbed into Work Center<br/>Activity Rates]
    F --> G[Applied to Production Orders<br/>via Confirmed Activity]
```

| Mechanism | Description |
| --- | --- |
| Assessment | Allocates cost center costs to receiving cost centers using a single, often statistically-derived, allocation cost element |
| Distribution | Allocates cost center costs while preserving the original cost element detail on the receiving cost center |
| Activity-Based Overhead Application | Overhead absorbed into production orders proportional to confirmed activity (machine hours, labor hours) at the receiving cost center |

**Key Points**

- Overhead allocation cycles run at period-end distribute costs like plant management, utilities, and facilities across production cost centers using allocation bases (headcount, square footage, machine hours) that are typically stable period to period, meaning overhead absorption rates used in standard costing (which underlies MRP-adjacent cost estimates) are usually set in advance and only trued up periodically through this settlement and variance process.
- A significant shift in production volume driven by MRP (e.g., a large increase in planned orders due to a demand surge) changes the denominator in per-unit overhead absorption calculations, meaning higher MRP-driven throughput in a period can produce a favorable overhead variance (better absorption) purely as a volume effect, independent of any change in actual overhead spending.

### Fixed Asset and Depreciation Close Activities

As introduced in the fixed asset accounting discussion, the periodic depreciation run is itself a scheduled period-end activity:

| Activity | Timing | MRP-Adjacent Connection |
| --- | --- | --- |
| Depreciation Run | Typically monthly, as part of period-end close | Posts depreciation expense absorbed into work center activity rates, affecting the cost basis of MRP-driven production |
| Asset Reconciliation | Period-end, verifying the asset subledger total reconciles to the corresponding GL balance sheet account | Ensures the capitalized value of production equipment (the same equipment MRP's capacity planning treats as available resources) is accurately reflected |
| Capital Work-in-Progress Review | Periodic review of Asset Under Construction balances | Relevant when new MRP-plannable capacity is being brought online, as discussed previously |

**Key Points**

- The depreciation run must be executed and posted before work center activity rates used in that period's production order costing can be finalized, creating a sequencing dependency where fixed asset close activities feed into the production order settlement process discussed above.

### Financial Statement Preparation and Period Lock

Once subledger closing activities, production order settlement, and overhead allocation are complete, the final steps consolidate results into financial statements and formally close the period.

```mermaid
flowchart LR
    A[All Sub-Ledgers Reconciled] --> B[Trial Balance Review]
    B --> C[Balance Sheet and<br/>P&L Preparation]
    C --> D[Management/Statutory<br/>Review]
    D --> E[Posting Period Closed<br/>via Period Control]
    E --> F[Next Period Opens]
```

**Key Points**

- This is the direct application of the posting period control mechanism discussed in the enterprise structure chapter's fiscal calendar topic: once management is satisfied the period's activity is complete and accurate, the period is formally closed, after which any MRP-triggered transaction (goods receipt, invoice, order confirmation) with a posting date in that period will be rejected, forcing correction to the newly opened period.
- A well-run close minimizes the number of "closed period" posting errors encountered by operational users (warehouse staff, production planners) by ensuring the period transition is communicated and that any legitimately delayed transactions are identified and posted before the lock, rather than discovered as errors afterward.
- Special periods (introduced in the fiscal calendar discussion) are used at year-end specifically to segregate audit adjustments from the normal operational postings that comprise the bulk of MRP-driven transactional volume throughout the year.

### Year-End Specific Activities

| Activity | Description | Distinction from Routine Period-End |
| --- | --- | --- |
| Annual Physical Inventory | A comprehensive, often full-scope (rather than cyclical) count of all inventory | More extensive than routine cycle counts; may require a temporary MRP/transaction freeze during the count window |
| Carry-Forward of Balances | Balance sheet account balances (including inventory and fixed assets) roll forward into the new fiscal year | P&L accounts reset to zero for the new year; balance sheet accounts, including inventory value MRP's activity has built up, carry forward |
| Annual Standard Cost Release | Many organizations release a new standard cost estimate annually, incorporating updated material prices, labor rates, and overhead rates | Directly resets the cost basis against which the coming year's MRP-driven production variance will be measured |
| External Audit Support | Providing documentation and explanation for material transactions, including significant MRP-driven inventory movements or variances | May require detailed transaction-level support for large production orders or unusual inventory adjustments flagged during the year |

**Key Points**

- Annual standard cost release is a particularly significant year-end event for MRP-adjacent processes: because standard costs are used not only for financial valuation but often inform lot-sizing economic trade-off decisions and requisition value estimates, a major standard cost revision can shift the apparent economics of planning parameters that were previously calibrated against the prior year's cost basis, warranting a coordinated review between finance and planning teams around this event.
- A temporary transaction freeze during an annual physical inventory count directly affects MRP's operational cadence: if goods receipts and issues cannot be posted during the count window, MRP's view of stock will be temporarily static, and any real-world material movement during the freeze must be carefully reconciled once transactions resume to avoid a lasting discrepancy.

### Integrated Example

**Example**

A manufacturer's month-end close for September includes typical production order settlement alongside year-end-specific December activities in the same annual cycle.

1. During September's routine close, 340 production orders are settled; a persistent unfavorable quantity variance on one subassembly is traced to a BOM component quantity that has not been updated since a minor design change six months earlier — a corrective ECO is initiated, feeding back into the PLM change management process discussed earlier in this curriculum.
2. At December's year-end close, a full physical inventory count requires a two-day transaction freeze across all plants; MRP-generated purchase orders scheduled to arrive during the freeze window are coordinated with warehouse teams to either expedite receipt before the freeze or hold delivery until immediately after, minimizing disruption to the count.
3. The annual standard cost release in January incorporates updated steel pricing that increases the standard cost of several raw materials by 8%; the planning team reviews whether this cost shift changes the economic lot-size calculations for affected materials, since the cost-of-carrying-inventory assumption embedded in those calculations has now changed.
4. External auditors, reviewing the year's financial statements, request supporting documentation for a large unfavorable efficiency variance identified in Q3; the production planning team provides the underlying routing standard-time data and actual confirmation records, ultimately attributing the variance to a temporary capacity constraint during an equipment breakdown documented in the Plant Maintenance module months earlier.

### Cross-Structure Integration Summary

| Close Activity | Owning Process | MRP-Related Interaction |
| --- | --- | --- |
| Physical Inventory Adjustment | Materials Management / Finance | Directly updates the stock quantity baseline for MRP's next planning run |
| Production Order Settlement | Controlling | Finalizes actual cost of MRP-generated and executed production orders; variance feeds back to BOM/routing accuracy review |
| Overhead Allocation | Controlling | Absorbs allocated costs into work center rates, affecting the cost of MRP-driven production |
| Posting Period Lock | Finance / Enterprise Structure (Fiscal Calendar) | Directly constrains when MRP-triggered execution documents can post, independent of MRP's own continuous planning calculation |
| Annual Standard Cost Release | Controlling / Finance | Resets the cost basis that can influence MRP-adjacent lot-sizing economic trade-offs for the coming year |

[Inference] The specific terminology (production order settlement, assessment/distribution cycles, special periods, standard cost release) follows conventions common to SAP ERP/S4HANA period-end close and controlling processes as a widely referenced implementation pattern; other platforms (Oracle Cloud's "period close" processes, Microsoft Dynamics 365's "period-end procedures") implement functionally equivalent activities under different terminology, while the underlying sequence — subledger closing, cost object settlement, overhead allocation, and period lock — is a general characteristic of manufacturing-sector ERP financial close processes.

### Next Steps

- **Related Topics**:
  - Production Order Variance Analysis and Root Cause Categorization
  - Cost Center Assessment and Distribution Cycle Design
  - Annual Standard Cost Release and Economic Lot-Size Recalibration
  - Physical Inventory Freeze Procedures and MRP Coordination
  - Posting Period Control and Fiscal Calendar Configuration
  - External Audit Support for Manufacturing Cost Variance Documentation