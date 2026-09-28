## Project Based Planning and Make to Order Pegging


### Overview

**Project-based planning** organizes supply, production, and cost around a specific customer project, contract, or work breakdown structure (WBS) rather than around anonymous, plant-wide stock. **Make-to-Order (MTO) pegging** is the mechanism that ties every supply element (planned order, purchase requisition, purchase order, production order, stock) to the specific demand element (sales order line, project element, or parent requirement) it exists to satisfy.

Together they solve a problem that standard MRP does not: in netting-by-quantity MRP, all supply for a material is pooled and any demand can consume any supply. In project and MTO environments (shipbuilding, capital equipment, construction, aerospace, engineered machinery), that pooling is undesirable because:

- Material purchased for Project A must not silently be consumed by Project B.
- Costs must accumulate against the correct project or sales order.
- Customer-specific or engineered items have no use outside the order they were made for.
- Delivery commitments, milestones, and revenue recognition are project-specific.

**Key Points**

- **Pegging** is a traceability link between supply and demand; it can be *soft* (informational, reallocatable) or *hard* (stock is segregated and reserved to one demand).
- **Project stock / sales order stock** is inventory that carries a project or order reference and can only be consumed by that reference.
- **Netting** in project-based planning is performed *within* the project/order segment, not across the whole plant.
- Terminology and behavior vary by ERP (SAP individual/project stock, Oracle Project Manufacturing, Dynamics 365 pegging/Project management, Infor, IFS, etc.). Verify exact behavior against your vendor documentation and release.

---

### Standard MRP vs. Project/MTO Planning

| Aspect | Standard (anonymous) MRP | Project / MTO Planning |
| --- | --- | --- |
| Stock model | Pooled, plant-level | Segregated by project/order (or pooled with pegging) |
| Netting scope | Material + plant | Material + plant + project/order segment |
| Demand source | Forecast, sales orders, dependent demand | Sales order line or project element (WBS), plus dependent demand |
| Supply-to-demand link | Not maintained (only aggregate) | Explicit pegging chain |
| Costing | Standard/average cost, variances by order | Actual cost collected on project/order |
| Change impact analysis | Limited | Trace exactly which orders are affected |
| Typical strategy | MTS, ATO | MTO, ETO, project manufacturing |

---

### Core Concepts

#### 1. Demand Types in Project-Based Planning

| Demand Source | Description | Typical Trigger |
| --- | --- | --- |
| Sales order line (MTO) | Customer order for a configured or custom item | Order entry |
| Project WBS element requirement | Requirement from a project network/activity or WBS material assignment | Project planning |
| Dependent demand | Component requirements from exploded BOM of the above | MRP explosion |
| Reservation | Manual requirement for a project | Planner/engineer |

#### 2. Stock Segmentation Models

Two broad models exist:

1. **Segregated (physically/logically separate) project stock:** Inventory records carry a project/order key. Goods receipts post directly into the project stock; goods issues can only draw from that stock.
2. **Pooled stock with pegging/reservation:** Stock remains in the general pool, but supply and demand are linked by allocation records. Allocations can be reassigned by planners under authorization.

```mermaid
flowchart TD
    subgraph Segregated["Segregated Project Stock"]
        A1[Project A stock] 
        B1[Project B stock]
    end
    subgraph Pooled["Pooled Stock with Pegging"]
        P[General stock pool]
        P -. allocated .-> DA[Demand: Project A]
        P -. allocated .-> DB[Demand: Project B]
    end
    GR[Goods Receipt] -->|assigned to project| A1
    GR -->|assigned to project| B1
    GR2[Goods Receipt] --> P
```

| Attribute | Segregated | Pooled with Pegging |
| --- | --- | --- |
| Flexibility to reallocate | Low (needs transfer/conversion posting) | High |
| Protection against cross-project consumption | Strong | Depends on allocation controls |
| Inventory visibility | Per project | Aggregate plus allocation view |
| Risk of obsolete project leftovers | Higher | Lower |
| Typical fit | Engineered, customer-specific items | Standard items used by many projects |

#### 3. Pegging Types

| Pegging Type | Definition | Use Case |
| --- | --- | --- |
| **Single-level pegging** | Links a supply directly to its immediate demand | Simple order-to-supply tracing |
| **Multi-level (full) pegging** | Traces supply through every BOM level up to the originating demand | Impact analysis, delivery-date propagation |
| **Hard pegging** | Supply is locked to a specific demand; cannot be consumed elsewhere | Customer-specific parts, contractual commitments |
| **Soft pegging** | Link is a recommendation; MRP or planners may reassign | Standard items, priority changes |
| **Upward pegging** | From a supply element up to the demands it satisfies (where-used direction) | "Which projects need this PO?" |
| **Downward pegging** | From a demand down to the supplies planned to fulfill it | "What is covering this sales order?" |

**Note:** Some vendors use different names (for example "hard/soft pegging" in Oracle and Dynamics, "requirements grouping" and "settlement"-related concepts in SAP). The taxonomy above is conceptual.

---

### Project-Based Planning Workflow

```mermaid
flowchart TD
    A[Customer contract / Sales order] --> B[Create project / WBS structure]
    B --> C[Assign material demand to WBS / order line]
    C --> D[MRP run: segment-level netting]
    D --> E[Planned orders and purchase requisitions pegged to project]
    E --> F[Convert to production orders and purchase orders]
    F --> G[Goods receipt into project/order stock]
    G --> H[Goods issue to production order]
    H --> I[Finished goods into project stock]
    I --> J[Delivery to customer]
    J --> K[Project settlement and cost/revenue recognition]
```

**Steps**

1. **Project setup:** Create the project/WBS (or sales order with an account assignment category that enables MTO/project stock). Define planning-relevant milestones, network activities, and budget.
2. **Demand entry:** Enter the sales order line or assign material components to WBS elements/activities. This creates a requirement carrying the project/order reference.
3. **MRP run:** The planning run explodes the BOM and nets requirements within the project segment. Existing project stock and open supply pegged to the same project are considered; pooled stock from other projects is not (unless explicitly configured).
4. **Procurement and production:** Planned orders are converted to purchase orders and production orders. The project reference is inherited.
5. **Receipt and issue:** Goods are received into project stock and issued to the specific production order or project activity.
6. **Delivery and settlement:** Finished goods ship to the customer; costs are settled against the project or sales order.

---

### Netting Logic with Segments

In standard MRP, projected available quantity for period $t$ is:

$$PAB_t = PAB_{t-1} + S_t - D_t$$

where $S_t$ is scheduled receipts/planned supply and $D_t$ is gross requirements. In project-based planning, the same equation is evaluated **per planning segment** $s$ (project, WBS element, or sales order line):

$$PAB_{s,t} = PAB_{s,t-1} + S_{s,t} - D_{s,t}$$

Net requirement in segment $s$:

$$NR_{s,t} = \max(0,\; D_{s,t} - PAB_{s,t-1} - S_{s,t} + SS_s)$$

where $SS_s$ is safety stock for the segment (typically zero for MTO/project items, since demand is deterministic).

**Example**

| Period | Gross Req. (Project A) | Project A Stock | Scheduled Receipts (A) | Net Requirement (A) |
| --- | --- | --- | --- | --- |
| W1 | 50 | 20 | 0 | 30 |
| W2 | 40 | 0 | 30 (planned order) | 10 |
| W3 | 25 | 0 | 10 (planned order) | 15 |

Stock belonging to Project B is ignored in this calculation even if it exists in the same plant, unless a formal transfer or reallocation is posted.

---

### Multi-Level Pegging Through the BOM

Consider a Project P-1 with a top-level assembly requiring subassemblies and purchased parts.

```mermaid
flowchart TD
    SO["Sales Order SO-5001 (Qty 2)"] --> FG["Pump Skid FG-100 (Prod. Order PRD-9001)"]
    FG --> SA1["Motor Assembly SA-10 (Prod. Order PRD-9002)"]
    FG --> SA2["Control Panel SA-20 (Prod. Order PRD-9003)"]
    SA1 --> RM1["Stator Coil RM-1 (PO-4001)"]
    SA1 --> RM2["Rotor Shaft RM-2 (PO-4002)"]
    SA2 --> RM3["PLC Module RM-3 (PO-4003)"]
    SA2 --> RM4["Enclosure RM-4 (Stock: Project P-1)"]
```

**Downward pegging from SO-5001** reveals: PRD-9001 → PRD-9002, PRD-9003 → PO-4001, PO-4002, PO-4003, and the reserved stock of RM-4.

**Upward pegging from PO-4003** reveals: PO-4003 → PRD-9003 → PRD-9001 → SO-5001. If PO-4003 slips by two weeks, the planner can immediately see that SO-5001's delivery is at risk.

**Delivery-date propagation:** Let $t_{PO}$ be the receipt date of the delayed purchase order. The earliest feasible finish of the parent is:

$$t_{finish,parent} = \max_{c \in components}(t_{avail,c}) + LT_{parent}$$

where $t_{avail,c}$ is the availability date of each pegged component and $LT_{parent}$ is the parent operation's lead time. The pegging chain identifies which component defines the maximum (the critical supply).

---

### Data Model Sketch

```sql
-- Illustrative relational model for pegging (not vendor-specific)
CREATE TABLE demand_element (
    demand_id      BIGINT PRIMARY KEY,
    demand_type    VARCHAR(20) NOT NULL,   -- SALES_ORDER, WBS, DEPENDENT, RESERVATION
    project_ref    VARCHAR(40),            -- project / WBS / sales order line key
    item_id        VARCHAR(40) NOT NULL,
    qty_required   NUMERIC(14,3) NOT NULL,
    due_date       DATE NOT NULL
);

CREATE TABLE supply_element (
    supply_id      BIGINT PRIMARY KEY,
    supply_type    VARCHAR(20) NOT NULL,   -- STOCK, PLANNED_ORDER, PROD_ORDER, PO, REQ
    project_ref    VARCHAR(40),
    item_id        VARCHAR(40) NOT NULL,
    qty_available  NUMERIC(14,3) NOT NULL,
    avail_date     DATE NOT NULL
);

CREATE TABLE peg (
    peg_id         BIGINT PRIMARY KEY,
    demand_id      BIGINT NOT NULL REFERENCES demand_element(demand_id),
    supply_id      BIGINT NOT NULL REFERENCES supply_element(supply_id),
    qty_pegged     NUMERIC(14,3) NOT NULL,
    peg_type       VARCHAR(4) NOT NULL CHECK (peg_type IN ('HARD','SOFT')),
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Upward pegging: which demands does a given supply serve?
SELECT d.demand_id, d.demand_type, d.project_ref, p.qty_pegged
FROM peg p
JOIN demand_element d ON d.demand_id = p.demand_id
WHERE p.supply_id = :supply_id;

-- Downward pegging: what supplies cover a given demand?
SELECT s.supply_id, s.supply_type, s.avail_date, p.qty_pegged
FROM peg p
JOIN supply_element s ON s.supply_id = p.supply_id
WHERE p.demand_id = :demand_id;
```

---

### Pegging Algorithm Example (Python)

The following is a simplified, single-item allocation using earliest-due-date first, with hard pegging restricted to matching project references.

```python
from dataclasses import dataclass, field
from datetime import date
from typing import List, Optional, Tuple

@dataclass
class Demand:
    id: str
    project: Optional[str]
    qty: float
    due: date
    pegged: List[Tuple[str, float]] = field(default_factory=list)  # (supply_id, qty)

    @property
    def open_qty(self) -> float:
        return self.qty - sum(q for _, q in self.pegged)

@dataclass
class Supply:
    id: str
    project: Optional[str]   # None = anonymous/pooled supply
    qty: float
    avail: date
    used: float = 0.0

    @property
    def open_qty(self) -> float:
        return self.qty - self.used

def peg(demands: List[Demand], supplies: List[Supply], allow_pool: bool = False):
    """Allocate supply to demand by earliest due date.
    Project supply may only serve its own project.
    Pooled supply (project=None) may serve any demand if allow_pool is True."""
    for d in sorted(demands, key=lambda x: x.due):
        # eligible supplies: same project, or pooled if permitted; available on/before due
        eligible = [
            s for s in supplies
            if s.open_qty > 0
            and s.avail <= d.due
            and (s.project == d.project or (allow_pool and s.project is None))
        ]
        # prefer dedicated project supply over pooled, then earliest available
        eligible.sort(key=lambda s: (s.project is None, s.avail))
        for s in eligible:
            if d.open_qty <= 0:
                break
            take = min(d.open_qty, s.open_qty)
            s.used += take
            d.pegged.append((s.id, take))

demands = [
    Demand("D1", "PRJ-A", 50, date(2025, 3, 10)),
    Demand("D2", "PRJ-B", 30, date(2025, 3, 12)),
]
supplies = [
    Supply("S1", "PRJ-A", 40, date(2025, 3, 5)),
    Supply("S2", None,    60, date(2025, 3, 8)),   # pooled stock
    Supply("S3", "PRJ-B", 10, date(2025, 3, 6)),
]

peg(demands, supplies, allow_pool=True)
for d in demands:
    print(d.id, d.project, "pegged:", d.pegged, "open:", d.open_qty)
```

**Output**

```text
D1 PRJ-A pegged: [('S1', 40), ('S2', 10)] open: 0.0
D2 PRJ-B pegged: [('S3', 10), ('S2', 20)] open: 0.0
```

Real systems add priorities, partial-quantity rules, lot/serial constraints, time-phased availability, and reservation locking. This sketch illustrates the core idea only.

---

### Project-Specific Planning Constructs

#### Work Breakdown Structure and Network Integration

A **WBS** decomposes the project into hierarchical elements, each of which can carry material requirements, budget, and cost collection. A **network** (activity network) sequences activities with durations and dependencies.

| Construct | Role in Planning |
| --- | --- |
| WBS element | Cost/budget collector; account assignment target; planning segment |
| Network activity | Schedulable work; component assignment drives dependent requirements |
| Milestone | Payment/billing trigger and progress checkpoint |
| Project version/baseline | Snapshot for plan-vs-actual comparison |

Material assigned to a network activity generates a requirement dated by the activity's scheduled start (or a configurable offset), so **project scheduling directly drives MRP dates**. Schedule changes to activities therefore reschedule component requirements and, through pegging, downstream supply.

```mermaid
flowchart LR
    W[WBS Element 1.2 Assembly] --> N[Network Activity 0020 Assemble]
    N --> C1[Component requirement: Motor Assembly]
    N --> C2[Component requirement: Control Panel]
    C1 --> MRP[MRP netting in project segment]
    C2 --> MRP
    MRP --> S[Pegged supply: production and purchase orders]
```

#### Critical Path and Supply Alignment

Project duration is determined by the critical path. If pegged supply for an activity is late, the planner evaluates float:

$$Float_{a} = LS_{a} - ES_{a}$$

where $LS_a$ is the latest start and $ES_a$ is the earliest start of activity $a$. Activities with zero float are critical; a late pegged supply on such an activity delays the project completion date one-for-one.

---

### MTO Pegging Strategies and Policies

| Policy | Behavior | Trade-off |
| --- | --- | --- |
| **Strict segregation** | Supply and stock can only serve the originating project | Maximum traceability; risk of leftover project stock |
| **Segregation with controlled reassignment** | Planner or workflow may transfer supply between projects with authorization | Flexibility with audit trail |
| **Pegging only (no segregation)** | Plan pegs supply to demand, but stock is physically pooled | Lower inventory; weaker protection |
| **Hybrid by item class** | Customer-specific items strictly segregated; commodity items pooled | Balances control and efficiency |
| **Reserve-on-receipt** | Receipts auto-allocate to earliest pegged demand | Fewer manual steps |

**Recommendation pattern:** Segregate items that have no alternative use (engineered, customer-labeled, long-lead special parts). Pool standard commodity items (fasteners, common electricals) and use soft pegging with reallocation rules.

---

### Handling Changes and Exceptions

Project environments change frequently. Pegging supports controlled response.

| Event | Pegging-Based Response |
| --- | --- |
| Supplier delay on PO | Upward peg to affected orders and projects; re-promise delivery; consider expedite or alternate source |
| Sales order quantity change | Adjust pegged supply proportionally; cancel or reduce planned orders; identify surplus project stock |
| Engineering change (BOM revision) | Identify open orders pegged to the changed component; apply effectivity; rework or scrap decisions |
| Project cancellation | Release hard pegs; return unallocated stock to pool or write off; cancel open POs subject to contract terms |
| Priority change between projects | Reassign soft pegs; re-run MRP for affected segments |
| Scrap/yield loss | Increase requirement in segment; create new supply pegged to same demand |

```mermaid
flowchart TD
    E[Exception: Supplier delays PO-4003 by 14 days] --> U[Upward pegging: find affected demands]
    U --> A[Impact: PRD-9003, PRD-9001, SO-5001]
    A --> D{Float available?}
    D -- Yes --> R[Reschedule; notify project manager]
    D -- No --> X[Expedite / alternate source / re-promise customer]
    X --> UPD[Update pegs and delivery dates]
    R --> UPD
```

---

### Costing and Financial Integration

In project/MTO planning, cost follows the peg:

- **Material cost** posts to the project/WBS or sales order on goods issue.
- **Labor and overhead** post via confirmations against production orders or network activities.
- **Purchased-to-project items** can be expensed to the project on goods receipt (non-valuated) or capitalized in project stock (valuated), depending on configuration.
- **Settlement** transfers accumulated cost to the receiving object (asset, cost of sales, profitability segment) at milestones or completion.

Simplified project cost roll-up:

$$C_{project} = \sum_{o \in orders} (C^{mat}_o + C^{lab}_o + C^{oh}_o) + C^{ext}_{project}$$

where $C^{ext}_{project}$ covers external services and other direct project costs.

Where revenue recognition is percentage-of-completion, progress is often measured as:

$$\%Complete = \frac{C_{incurred}}{C_{estimated\_total}}$$

The valuation approach for project stock (valuated vs. non-valuated) varies by system and accounting policy; confirm with finance and vendor documentation.

---

### ERP Implementation Patterns

| System | Typical Mechanism | Notes |
| --- | --- | --- |
| SAP ERP / S/4HANA | Sales order stock and project stock via account assignment categories and special stock indicators; planning strategies for MTO (e.g., individual and collective requirements); PS integration with WBS/network | Planning strategy numbers and indicators depend on customizing and release; verify in your system |
| Oracle EBS / Fusion | Project Manufacturing: project/task references on demand and supply, hard and soft pegging, seiban (project-based) planning | Feature names vary by module and version |
| Microsoft Dynamics 365 SCM | Pegging on supply/demand (reservations), Project management and accounting integration, MTO-style planning with sales order references | Pegging behavior configured through coverage groups and reservation hierarchy |
| Infor / IFS / Odoo | Project modules with material demand by project; MTO routes in simpler systems (e.g., Odoo "Replenish on Order" route linking sales order to manufacturing/purchase order) | Depth of segregated stock varies widely |

[Unverified] Vendor-specific terminology (for example "seiban", strategy group numbers, or coverage group behavior) is commonly cited but depends on release and configuration. Confirm against current vendor documentation.

---

### Implementation Guidance

**Master data prerequisites**

- Items flagged for MTO/project planning (or planning strategy assigned).
- Project/WBS or sales-order account assignment enabled where segregated stock is required.
- Lead times and calendars maintained; project schedules aligned to plant calendars.
- Clear ownership between engineering (BOM/revision), project management (schedule), planning (MRP), and procurement.

**Configuration checklist**

1. Define which item classes use strict segregation, pegging-only, or pooled planning.
2. Set MRP parameters so that netting occurs at the correct segment level.
3. Configure procurement flow so that POs and production orders inherit the project reference.
4. Establish authorization for reallocation between projects and audit logging of reassignments.
5. Configure costing and settlement rules (valuated vs. non-valuated project stock).
6. Build exception reports: late pegged supply, unpegged demand, orphaned project stock.

**Testing scenarios**

| Scenario | Expected Result |
| --- | --- |
| Two projects order the same component | Each project shows its own net requirement; no cross-consumption |
| Project A has surplus stock; Project B needs it | Requires explicit reallocation; audit trail recorded |
| Supplier delays pegged PO | Upward pegging identifies impacted orders |
| Sales order quantity reduced | Planned orders reduced; excess pegged stock flagged |
| BOM revision effective mid-project | Open pegged orders reviewed and updated per effectivity |

---

### Performance and Data Governance Considerations

- **Data volume:** Pegging records grow with the number of demand-supply relationships; multi-level pegging on large projects can be storage- and compute-intensive [Inference]. Many systems generate pegging on demand rather than persisting all levels.
- **Planning run scope:** Project-segment planning creates many more planning segments than anonymous MRP, which can lengthen run times; behavior varies by system.
- **Stale pegs:** Orders that are closed or cancelled without releasing pegs leave orphaned links; schedule periodic cleanup and reconciliation.
- **Surplus management:** Establish a process for leftover project stock (return to pool, transfer to another project, scrap) with defined approval and financial treatment.
- **Auditability:** Maintain history of peg creation, changes, and reassignments to support contract compliance.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Segregating everything | Excess inventory and leftover stock across many projects | Pool commodity items; segregate only unique or contract-specific ones |
| Pooling everything | Cross-project consumption, cost distortion, missed commitments | Use hard pegging or segregation for critical items |
| Schedule and MRP not integrated | Requirement dates disconnected from project reality | Drive requirement dates from network/activity schedule |
| Project reference lost on conversion | Orders become anonymous; cost posts to wrong object | Enforce inheritance and validate in testing |
| No process for project surplus | Write-offs and hidden inventory | Define surplus disposition policy and reporting |
| Ignoring multi-level pegging in impact analysis | Late discovery of delivery risk | Use upward pegging in exception workflows |
| Uncontrolled reallocation | Loss of traceability and audit issues | Restrict authorization; log all reassignments |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Pegging coverage | % of demand quantity fully pegged to supply |
| Unpegged supply value | Value of supply/stock without a demand link |
| On-time project milestone delivery | % of milestones met vs. baseline |
| Project stock aging | Value and age of project-segregated stock not yet consumed |
| Reallocation rate | Count/value of supply reassigned across projects |
| Supply-exception response time | Time from supply delay detection to re-plan decision |
| Cost-to-plan variance | Actual project cost vs. baseline cost |

Pegging coverage:

$$Coverage = \frac{\sum_{d} qty\_pegged_d}{\sum_{d} qty\_required_d} \times 100\%$$



---

### Conclusion

Project-based planning and MTO pegging replace anonymous, plant-level netting with segment-level netting and explicit supply-to-demand traceability. The critical design decisions are the **segregation policy** (which items are strictly reserved to a project versus pooled), the **pegging depth and type** (hard vs. soft, single-level vs. multi-level), and the **integration between project scheduling, MRP, and costing**. Well-governed pegging enables reliable delivery promises, rapid impact analysis when supply or demand changes, and accurate project cost collection. Because vendors implement these concepts differently, map the conceptual model to the target ERP's stock types, planning strategies, and reservation mechanisms before configuring.

---

### Related Topics

- Engineer-to-Order (ETO) Planning and Engineering BOM (EBOM) to Manufacturing BOM (MBOM) Conversion
- Work Breakdown Structure (WBS) Design and Network Scheduling
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) for Projects
- Project Costing, Settlement, and Revenue Recognition (Percentage of Completion)
- Special Stock Types: Sales Order Stock, Project Stock, Consignment
- Reservation Hierarchies and Coverage Groups
- Demand-Supply Exception Management and Action Messages
- Engineering Change Management with Effectivity in Project Environments
- Critical Path Method (CPM) and Critical Chain Integration with MRP
- Long-Lead Item Procurement and Supplier Collaboration in Projects