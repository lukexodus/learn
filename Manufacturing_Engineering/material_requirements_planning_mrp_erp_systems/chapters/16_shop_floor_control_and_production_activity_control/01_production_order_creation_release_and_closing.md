## Production Order Creation, Release, and Closing

### Definition and Position in Execution Workflow

**Key Points**

- Production order (also called manufacturing order, work order, or shop order) lifecycle management is the core transactional mechanism through which MRP's planned orders become executed, tracked, and closed shop-floor activities.
- The order lifecycle bridges the *planning* domain (MRP-generated planned orders based on infinite-capacity netting) and the *execution* domain (Production Activity Control, or PAC), where real resources, real materials, and real time are consumed.
- Three distinct lifecycle stages — creation, release, and closing — each carry distinct data transformations, validation checks, and downstream system impacts within ERP.

### Stage 1: Production Order Creation

#### From Planned Order to Firm Production Order

MRP generates **planned orders** as suggestions — soft, system-generated recommendations that can be automatically rescheduled or deleted as the MRP engine re-nets each run. **Order creation** (also called "firming" or "converting") transforms a planned order into a firm production order, which:

- Is no longer automatically rescheduled or deleted by subsequent MRP runs (it becomes a fixed, planner-controlled commitment).
- Is assigned a unique order number for tracking, costing, and reference throughout its lifecycle.
- Triggers explosion of the Bill of Materials (BOM) into a formal component requirements list and the routing into a formal operations list, both snapshotted at creation time.

#### Data Elements Established at Creation

- **Order quantity**: The planned production quantity, potentially adjusted for scrap allowance.
- **Component requirements list**: BOM-exploded material requirements, quantities, and required dates per operation.
- **Operations list**: Routing-derived sequence of operations, work centers, standard setup/run times.
- **Order dates**: Start date and due date, derived from backward/forward scheduling logic against the routing and lead times.
- **Cost estimate**: A preliminary standard-cost rollup based on planned material and labor/overhead rates, used for later variance analysis.

#### Creation Methods

- **MRP-driven automatic conversion**: Planning parameters (e.g., an item's planning policy) can auto-convert planned orders to firm orders within a defined "firm zone" horizon (see also safety lead time logic).
- **Manual creation**: A planner manually creates an order outside the MRP-suggested planned order (e.g., in response to an unplanned need).
- **Batch/collective conversion**: Planners review a screen of planned orders and select a batch to convert simultaneously, often filtered by date range, item, or work center.

```mermaid
flowchart LR
    A[MRP Planned Order - Soft, Auto-Rescheduled] --> B{Firming Decision}
    B -->|Convert| C[Firm Production Order Created]
    C --> D[BOM Exploded to Component List]
    C --> E[Routing Exploded to Operations List]
    C --> F[Preliminary Cost Estimate]
    C --> G[Order Status: Created / Planned]
    G --> H[Availability Check]
    H -->|Pass| I[Order Released]
    H -->|Fail| J[Hold / Exception Message]
```

### Stage 2: Production Order Release

#### Purpose of Release

Release is the formal authorization for shop-floor execution to begin — the transition from a "paper" (system) order to an order the shop floor is permitted to work on. Release typically triggers or requires:

- **Material availability check (ATP-style check against on-hand and allocated inventory)**: Confirms all required components are physically available or reserved before authorizing floor work, preventing starts that would stall mid-operation.
- **Capacity/resource availability confirmation**: In systems with finite scheduling or APS integration, release may be gated on confirmed resource availability at the scheduled operations.
- **Document generation**: Shop packets, pick lists, traveler/router documents, and barcode/RFID labels are generated for floor use.
- **Material reservation/allocation**: Component inventory is formally reserved (soft-allocated) against the order, removing it from availability for other demands.
- **Status change**: Order status moves from "Created/Planned" to "Released," making it visible and actionable in shop-floor dispatch lists and Production Activity Control (PAC) systems.

#### Release Timing Strategies

- **Immediate release**: Release as soon as created; suited to simple, high-confidence environments with reliable material availability.
- **Time-phased/staged release**: Release only within a defined window before the scheduled start date, avoiding excess WIP and floor congestion from prematurely released orders.
- **Constraint-gated release**: Release is held until both material and capacity constraints are confirmed satisfied — closely related to the "rope" mechanism in Drum-Buffer-Rope scheduling (see Bottleneck Identification and Management), which explicitly paces material release to the bottleneck's consumption rate to control WIP.

### Stage 3: Order Execution Tracking (Bridging Release and Closing)

While execution detail belongs to Production Activity Control proper, the order record accumulates transactional data throughout its active life that determines closing behavior:

- **Material issues**: Component consumption transactions (backflush or manual issue) reduce inventory and are charged to the order's actual cost.
- **Labor/time reporting**: Operation start/complete transactions, clock times, or standard-hour reporting accumulate actual labor cost and update operation status.
- **Quantity reporting**: Completed (good) quantity and scrap/rejected quantity are reported per operation or at final completion.
- **Partial completions**: Orders can report partial quantity completion, allowing partial stock receipt before the full order quantity is finished.

### Stage 4: Production Order Closing

#### Types of Closing Status

- **Technically complete (TECO)**: All physical production activity is finished (full quantity reported, no further operations pending), but the order remains open for cost settlement, allowing final invoices, labor corrections, or overhead postings to still be applied.
- **Closed (fully closed)**: All costs have been settled/absorbed, no further postings are permitted against the order, and the order is locked for historical reference/reporting only.

#### Closing Validations and Activities

1. **Quantity reconciliation**: Confirm reported completed + scrapped quantity reconciles against the order quantity; flag material variance for review.
2. **Final cost settlement**: Actual material, labor, and overhead costs are compared against the standard cost estimate; **cost variance** is calculated and posted to variance/financial accounts.

$$\text{Cost Variance} = \text{Actual Cost} - \text{Standard Cost}$$

3. **Inventory receipt**: Completed goods are received into finished goods (or next-level WIP) inventory at standard or actual cost, depending on the organization's costing method.
4. **Order status lock**: Prevents further material issues, labor postings, or quantity changes against the order.
5. **Variance reporting**: Material usage variance, labor efficiency variance, and rate variance reports are generated for management review.

```mermaid
flowchart TD
    A[Order Released] --> B[Material Issues + Labor Reporting]
    B --> C[Quantity Completion Reporting]
    C --> D{All Operations Complete?}
    D -->|No| B
    D -->|Yes| E[Technically Complete - TECO]
    E --> F[Final Cost Settlement]
    F --> G[Variance Calculation: Actual vs Standard]
    G --> H[Finished Goods Receipt]
    H --> I[Order Fully Closed]
    I --> J[Locked for Reporting Only]
```

### Quantitative Example

**Example**

A production order for 500 units has a standard cost estimate of $12,000 (materials: $8,000; labor: $3,000; overhead: $1,000).

Actual results at closing:

- Materials consumed: $8,400 (5% over standard due to scrap)
- Labor reported: $2,700 (10% under standard due to faster-than-planned changeover, reflecting a successful SMED initiative)
- Overhead applied: $1,000 (standard rate, no variance)

$$\text{Total Actual Cost} = 8{,}400 + 2{,}700 + 1{,}000 = \$12{,}100$$



$$\text{Total Variance} = 12{,}100 - 12{,}000 = \$100 \text{ (unfavorable, net)}$$

The order closes with a net $100 unfavorable variance, driven by an unfavorable material variance (+$400, likely scrap) partially offset by a favorable labor variance (-$300).

### ERP System Considerations

- **Backflushing vs. manual issue**: Many ERP configurations use backflushing (automatic component consumption calculated from BOM at order completion reporting) to reduce transaction volume, trading real-time inventory accuracy for reduced data-entry burden.
- **Order status codes**: Most ERP systems implement a formal status state machine (e.g., Created → Released → In Process → Technically Complete → Closed), often with additional hold/exception states (Material Shortage, Quality Hold) that block progression.
- **Audit trail requirements**: Order closing is typically an irreversible or difficult-to-reverse transaction in most ERP systems, since it triggers financial postings; reopening a closed order for correction usually requires elevated permissions and generates its own audit trail entry.
- **Integration with Production Activity Control**: The release event is the handoff point where the order becomes visible to shop-floor dispatching, scheduling sequence lists, and machine-level data collection systems.

### Related Topics

- Bottleneck Identification and Management
- Drum-Buffer-Rope Scheduling and Theory of Constraints
- Backflushing and Material Issue Transactions
- Shop-Floor Dispatching and Sequencing Rules
- Standard Costing and Variance Analysis
- Work-in-Process (WIP) Inventory Valuation