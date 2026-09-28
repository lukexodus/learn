## Order Based Netting and Customer Specific Stock


### Overview

**Order-based netting** is a planning approach in which supply and demand are netted **only within the boundary of a specific customer order (or order line, project element, or other demand-owner segment)**, rather than against the anonymous, plant-wide pool of stock and supply. **Customer-specific stock** is inventory that carries an ownership reference (a sales order line, customer, or project) and can be consumed only by the demand that owns it, unless a controlled reallocation is posted.

The two concepts are tightly coupled. Netting defines *which supply may cover which demand* during the planning run; customer-specific stock defines *where the physical or logical inventory lives* and *who may consume it*. Together they form the technical foundation of make-to-order (MTO), configure-to-order (CTO), engineer-to-order (ETO), and customer-consignment scenarios.

In standard (anonymous) MRP, projected available quantity is computed at the material-plant level:

$$PAB_t = PAB_{t-1} + S_t - D_t$$

where $S_t$ is all scheduled supply and $D_t$ is all gross requirements, regardless of who owns them. This is efficient for make-to-stock (MTS), but it is wrong whenever:

- The material was purchased or produced specifically for one customer and has no other use.
- Contractual, regulatory, or quality obligations bind specific stock to a specific customer (customer-owned material, customer-approved batches, dedicated lots).
- Cost and revenue must be traced to a specific order for profitability, billing, or milestone reasons.
- The business wants to protect a customer commitment from being "stolen" by another order's demand.

**Key Points**

- **Order-based (segment) netting** replaces plant-level netting with netting inside a **planning segment** defined by the demand owner.
- **Customer-specific stock** is either *segregated stock* (separate inventory records keyed to the owner) or *allocated pooled stock* (shared physically but reserved logically).
- The two modes commonly coexist: standard items are pooled; unique or contract-bound items are segregated.
- Terminology and behavior vary by ERP (SAP sales order stock and project stock with special stock indicators, Oracle Project Manufacturing, Dynamics 365 reservations and inventory dimensions, Infor, IFS, Odoo). Verify exact behavior against vendor documentation and release.

---

### Anonymous vs. Order-Based Netting

| Aspect | Anonymous (Plant-Level) Netting | Order-Based (Segment) Netting |
| --- | --- | --- |
| Netting scope | Material + plant | Material + plant + demand owner (order line, WBS, customer) |
| Stock visibility to MRP | All unrestricted stock | Only stock owned by the segment (plus optionally pooled stock) |
| Demand competition | All demands compete for the same pool | Each order sees its own supply |
| Safety stock | Typically maintained | Usually zero; demand is deterministic |
| Lot sizing | Aggregated across demands | Per order (or per order-line group) |
| Traceability | Aggregate only | Full supply-to-demand link |
| Cost collection | Standard/average cost | Actual cost on order or project |
| Leftover risk | Low (pooled reuse) | Higher (surplus tied to an order) |
| Typical strategy | MTS, ATO | MTO, ETO, CTO, customer consignment |

---

### Core Concepts

#### 1. Planning Segment

A **planning segment** is the unit inside which MRP nets demand against supply. Its key is a combination of the material and an ownership reference.

| Segment Type | Ownership Key | Typical Use |
| --- | --- | --- |
| Sales order line segment | Sales order number + line | MTO, CTO |
| Project/WBS segment | WBS element or project | Project manufacturing, ETO |
| Customer segment | Customer number | Dedicated stock, customer-specific programs |
| Contract/call-off segment | Scheduling agreement or contract | Long-term supply agreements |
| Anonymous segment | (none) | Standard MTS items |

Segment-level projected balance for segment $s$ in period $t$:

$$PAB_{s,t} = PAB_{s,t-1} + S_{s,t} - D_{s,t}$$

Net requirement in segment $s$:

$$NR_{s,t} = \max\left(0,\; D_{s,t} - PAB_{s,t-1} - S_{s,t} + SS_s\right)$$

where $SS_s$ is segment safety stock (normally zero).

#### 2. Customer-Specific Stock Models

| Model | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Segregated stock** | Inventory record carries the owner key; only that owner can consume it | Strong protection, clear costing and audit | Leftovers stranded; transfers need explicit posting |
| **Pooled stock with allocation (reservation/peg)** | Stock is physically and logically shared, but allocations link supply to demand | Flexible; lower total inventory | Weaker protection; allocation governance needed |
| **Customer-owned (consignment-from-customer)** | Customer supplies material that remains customer property | Correct legal ownership, no valuation | Extra handling, reconciliation with customer |
| **Vendor-owned to customer (consignment-to-customer)** | Supplier's stock at the customer site, owned by the supplier until consumed | Enables JIT and VMI | Billing on consumption, ownership tracking |

```mermaid
flowchart TD
    subgraph Segregated["Segregated (Customer-Specific) Stock"]
        A1["SO 5001/10 stock"]
        A2["SO 5002/20 stock"]
        A3["Customer X program stock"]
    end
    subgraph Pooled["Pooled Stock with Allocation"]
        P["General unrestricted stock"]
        P -. "reservation" .-> D1["Demand: SO 5001/10"]
        P -. "reservation" .-> D2["Demand: SO 5003/10"]
    end
    GR1["Goods receipt with owner reference"] --> A1
    GR1 --> A2
    GR2["Goods receipt without owner"] --> P
```

#### 3. Requirement Types: Individual vs. Collective

| Requirement Mode | Description | Netting Behavior |
| --- | --- | --- |
| **Individual requirements** | Each sales order line generates its own requirement and planning segment | Order-based netting; supply pegged to order |
| **Collective requirements** | Demands of several orders are summed | Anonymous netting; lower administrative overhead |
| **Mixed strategy** | Top level individual, lower levels collective (or vice versa) | Customer-specific finished product, pooled commodity components |

The choice at each BOM level is a central design decision: the **individual-to-collective transition** determines where customer-specificity ends and pooled planning begins.

```mermaid
flowchart TD
    SO["Sales Order 5001/10 (individual)"] --> FG["Finished Good: customer-specific segment"]
    FG --> SA["Engineered Subassembly: customer-specific segment"]
    FG --> C1["Standard Component A: pooled (collective)"]
    SA --> C2["Standard Component B: pooled (collective)"]
    SA --> C3["Custom Part C: customer-specific segment"]
```

---

### How Order-Based Netting Works

**Netting sequence for a customer order demand:**

1. Identify the **segment key** (material, plant, order line).
2. Collect **supply elements in the same segment** (segment stock, planned/production orders, purchase orders/requisitions tagged with the same owner).
3. Optionally include **eligible pooled supply** (per configured policy) if segment supply is insufficient.
4. Compute net shortage per period using segment-level projected balance.
5. Create **planned supply tagged with the segment key** (planned order, purchase requisition).
6. Explode the BOM; dependent requirements inherit the segment key at individual-requirement levels or become anonymous at collective levels.

```mermaid
flowchart TD
    D["Demand: SO 5001/10, qty 100, due W10"] --> S1{"Segment stock available?"}
    S1 -- Yes --> C1["Cover from segment stock"]
    S1 -- Partial --> S2{"Segment open supply?"}
    S2 -- Yes --> C2["Cover from segment PO / production order"]
    S2 -- Partial --> S3{"Pooled supply eligible?"}
    S3 -- Yes --> C3["Allocate pooled stock (policy-controlled)"]
    S3 -- No --> N["Create segment-tagged planned order"]
    C1 --> DONE["Requirement covered"]
    C2 --> DONE
    C3 --> DONE
    N --> EXP["Explode BOM; dependent demand inherits segment or goes anonymous"]
```

**Example**

| Period | Gross Req. (SO 5001/10) | Segment Stock | Scheduled Receipts (same segment) | Net Requirement |
| --- | --- | --- | --- | --- |
| W8 | 30 | 20 | 0 | 10 |
| W9 | 40 | 0 | 10 (planned order) | 30 |
| W10 | 30 | 0 | 30 (planned order) | 0 |

An SO 5002/20 with 500 units of stock for the same material does not reduce the net requirement for SO 5001/10, because they belong to different segments.

---

### Customer-Specific Stock Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Planned: Segment-tagged planned order / requisition
    Planned --> Ordered: Convert to PO / production order
    Ordered --> Received: Goods receipt into customer-specific stock
    Received --> Reserved: Allocated to the owning order
    Reserved --> Issued: Goods issue to production / delivery
    Issued --> Delivered: Delivered to customer
    Received --> Surplus: Order quantity reduced / cancelled
    Surplus --> Transferred: Reallocated to another order or pool
    Surplus --> WrittenOff: Scrapped / returned to vendor
    Delivered --> [*]
    Transferred --> [*]
    WrittenOff --> [*]
```

**Lifecycle events**

| Event | System Action |
| --- | --- |
| Goods receipt (customer-specific) | Stock posted with owner key; valuation per policy |
| Goods issue to production | Consumption limited to owning order's production order/reservation |
| Delivery | Stock issued against outbound delivery of owning order |
| Order quantity reduction | Surplus flagged; disposition workflow starts |
| Order cancellation | Segment supply reviewed; open POs cancelled, stock disposed |
| Reallocation | Controlled transfer posting between owner keys (audit-logged) |

---

### Pegging and Allocation Rules

Netting defines coverage; pegging records it.

| Mechanism | Description | Interaction with Order-Based Netting |
| --- | --- | --- |
| **Hard peg** | Supply locked to a demand; not available to others | Reinforces segregation |
| **Soft peg** | Advisory link; can be reassigned | Useful for pooled items with priority changes |
| **Reservation** | Quantity reserved for a demand from stock | Common for pooled stock allocation |
| **Allocation priority** | Rules ranking competing demands (customer tier, due date, contract) | Decides who gets scarce supply |

**Allocation priority scoring (illustrative)**

$$Score_d = w_1 \cdot P_{customer} + w_2 \cdot \frac{1}{DaysToDue_d + 1} + w_3 \cdot P_{contract}$$

where $P_{customer}$ is a customer priority rating, $DaysToDue_d$ is remaining time to due date, $P_{contract}$ is a contractual penalty weight, and $w_i$ are policy weights. This is a conceptual formula; actual systems use rule-based sorting or configurable strategies.

---

### Data Model Sketch

```sql
-- Illustrative relational model for order-based netting and customer-specific stock (not vendor-specific)
CREATE TABLE demand_owner (
    owner_id       BIGINT PRIMARY KEY,
    owner_type     VARCHAR(15) NOT NULL CHECK (owner_type IN ('SALES_ORDER_LINE','PROJECT','CUSTOMER','CONTRACT')),
    owner_ref      VARCHAR(40) NOT NULL,        -- e.g., '5001/10'
    customer_id    VARCHAR(20),
    status         VARCHAR(10) NOT NULL DEFAULT 'OPEN'
);

CREATE TABLE stock_segment (
    stock_id       BIGINT PRIMARY KEY,
    item_id        VARCHAR(40) NOT NULL,
    plant_id       VARCHAR(10) NOT NULL,
    storage_loc    VARCHAR(10),
    batch_id       VARCHAR(30),
    owner_id       BIGINT REFERENCES demand_owner(owner_id),  -- NULL = pooled/anonymous
    stock_type     VARCHAR(20) NOT NULL CHECK (stock_type IN ('UNRESTRICTED','QUALITY','BLOCKED','CONSIGNMENT_CUST')),
    qty            NUMERIC(14,3) NOT NULL,
    valuated       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE requirement (
    req_id         BIGINT PRIMARY KEY,
    item_id        VARCHAR(40) NOT NULL,
    plant_id       VARCHAR(10) NOT NULL,
    owner_id       BIGINT REFERENCES demand_owner(owner_id),  -- NULL = collective/anonymous
    req_qty        NUMERIC(14,3) NOT NULL,
    req_date       DATE NOT NULL
);

CREATE TABLE supply_order (
    supply_id      BIGINT PRIMARY KEY,
    item_id        VARCHAR(40) NOT NULL,
    plant_id       VARCHAR(10) NOT NULL,
    owner_id       BIGINT REFERENCES demand_owner(owner_id),
    supply_type    VARCHAR(15) NOT NULL,   -- PLANNED, PROD_ORDER, PO, REQ
    qty            NUMERIC(14,3) NOT NULL,
    avail_date     DATE NOT NULL
);

CREATE TABLE stock_transfer_log (
    log_id         BIGINT PRIMARY KEY,
    stock_id       BIGINT NOT NULL REFERENCES stock_segment(stock_id),
    from_owner_id  BIGINT REFERENCES demand_owner(owner_id),
    to_owner_id    BIGINT REFERENCES demand_owner(owner_id),
    qty            NUMERIC(14,3) NOT NULL,
    reason_code    VARCHAR(20) NOT NULL,
    approved_by    VARCHAR(30) NOT NULL,
    posted_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Segment-level net position per item, owner, and date
SELECT r.owner_id,
       r.item_id,
       r.req_date,
       r.req_qty
         - COALESCE((SELECT SUM(s.qty) FROM stock_segment s
                     WHERE s.owner_id = r.owner_id AND s.item_id = r.item_id
                       AND s.stock_type = 'UNRESTRICTED'), 0)
         - COALESCE((SELECT SUM(o.qty) FROM supply_order o
                     WHERE o.owner_id = r.owner_id AND o.item_id = r.item_id
                       AND o.avail_date <= r.req_date), 0) AS net_requirement
FROM requirement r
WHERE r.owner_id IS NOT NULL;
```

---

### Order-Based Netting Algorithm (Python)

The following sketch nets each order segment independently, with an optional policy that allows eligible pooled stock to cover shortages.

```python
from dataclasses import dataclass, field
from datetime import date
from typing import Dict, List, Optional

@dataclass
class Requirement:
    owner: Optional[str]       # e.g., "SO5001/10"; None = anonymous
    item: str
    qty: float
    due: date

@dataclass
class Supply:
    owner: Optional[str]
    item: str
    qty: float
    avail: date
    kind: str = "STOCK"        # STOCK, PO, PRODORD
    used: float = 0.0

    @property
    def open_qty(self) -> float:
        return self.qty - self.used

@dataclass
class NettingResult:
    owner: Optional[str]
    item: str
    covered: Dict[str, float] = field(default_factory=dict)
    planned_order_qty: float = 0.0

def net_by_segment(reqs: List[Requirement],
                   supplies: List[Supply],
                   allow_pooled: bool = False) -> List[NettingResult]:
    """Net each requirement inside its own segment; optionally fall back to pooled supply."""
    results = []
    for r in sorted(reqs, key=lambda x: x.due):
        res = NettingResult(owner=r.owner, item=r.item)
        remaining = r.qty

        def eligible(s: Supply, same_segment: bool) -> bool:
            if s.item != r.item or s.open_qty <= 0 or s.avail > r.due:
                return False
            return (s.owner == r.owner) if same_segment else (s.owner is None)

        # Pass 1: supply in the same segment; Pass 2: pooled supply if policy allows
        for same_segment in ([True, False] if allow_pooled and r.owner else [True]):
            pool = sorted((s for s in supplies if eligible(s, same_segment)),
                          key=lambda s: s.avail)
            for s in pool:
                if remaining <= 0:
                    break
                take = min(remaining, s.open_qty)
                s.used += take
                remaining -= take
                key = f"{s.kind}:{'segment' if same_segment else 'pooled'}"
                res.covered[key] = res.covered.get(key, 0) + take

        res.planned_order_qty = max(0.0, remaining)   # shortage -> segment-tagged planned order
        results.append(res)
    return results

reqs = [
    Requirement("SO5001/10", "PUMP-HSG", 100, date(2025, 5, 12)),
    Requirement("SO5002/20", "PUMP-HSG", 50,  date(2025, 5, 14)),
]
supplies = [
    Supply("SO5001/10", "PUMP-HSG", 60, date(2025, 5, 5), "STOCK"),
    Supply("SO5002/20", "PUMP-HSG", 20, date(2025, 5, 6), "STOCK"),
    Supply(None,        "PUMP-HSG", 500, date(2025, 5, 1), "STOCK"),   # pooled stock
]

for allow in (False, True):
    for s in supplies:
        s.used = 0.0
    print(f"--- allow_pooled={allow} ---")
    for res in net_by_segment(reqs, supplies, allow_pooled=allow):
        print(res.owner, res.covered, "planned_order:", res.planned_order_qty)
```

**Output**

```text
--- allow_pooled=False ---
SO5001/10 {'STOCK:segment': 60} planned_order: 40.0
SO5002/20 {'STOCK:segment': 20} planned_order: 30.0
--- allow_pooled=True ---
SO5001/10 {'STOCK:segment': 60, 'STOCK:pooled': 40} planned_order: 0.0
SO5002/20 {'STOCK:segment': 20, 'STOCK:pooled': 30} planned_order: 0.0
```

With strict segment netting, each order generates its own shortage even though 500 units of pooled stock exist. With a controlled fallback policy, pooled stock covers the gap. Real systems add priorities, partial-quantity rules, lot constraints, and reservation locking; this sketch illustrates the core idea only.

---

### Policy Design: Where to Segregate and Where to Pool

| Item Class | Recommended Treatment | Rationale |
| --- | --- | --- |
| Customer-specific finished goods | Strict segregation, individual requirements | No alternative buyer |
| Engineered/custom parts | Strict segregation | Unique to the order |
| Customer-owned material | Segregated, non-valuated customer-owned stock | Legal ownership |
| Long-lead purchased items (special) | Segregation or hard pegging | Protect scarce, high-value supply |
| Standard components (fasteners, common electrical parts) | Pooled, collective requirements | High reuse, low risk |
| Commodity raw materials | Pooled with reservation | Avoid stranded stock |
| Regulated or lot-controlled items with customer approval | Segregated by batch and customer | Traceability and compliance |

```mermaid
flowchart TD
    Q1{"Item unique to one order/customer?"} -- Yes --> SEG["Strict segregation"]
    Q1 -- No --> Q2{"Contract or regulation binds stock to customer?"}
    Q2 -- Yes --> SEG
    Q2 -- No --> Q3{"High value or long lead time and scarce?"}
    Q3 -- Yes --> HP["Hard peg or segregation with controlled reassignment"]
    Q3 -- No --> POOL["Pooled stock with reservation / soft peg"]
```

**Trade-off summary**

Total expected inventory grows with segregation because pooling benefits vanish. For $n$ independent segments with equal demand variability $\sigma$, safety-stock needs scale as:

$$SS_{pooled} = z\,\sigma\sqrt{n} \quad\text{vs.}\quad SS_{segregated} = n\,z\,\sigma$$

This is a standard statistical result assuming independent, identically distributed demand; it shows why segregation should be limited to items where traceability or ownership outweighs the inventory penalty. For MTO items with deterministic order-backed demand, safety stock is normally zero, so the penalty appears mainly as **surplus and leftover risk** rather than buffer stock.

---

### Handling Changes and Exceptions

| Event | Response Under Order-Based Netting |
| --- | --- |
| Order quantity reduced | Reduce or cancel segment planned supply; excess segment stock flagged as surplus |
| Order date moved | Reschedule segment planned orders; re-net within segment |
| Order cancelled | Release hard pegs; decide on segment stock (transfer, return, scrap); cancel open POs subject to contract |
| Engineering/configuration change | Re-explode segment BOM; recalculate dependent segment requirements |
| Supplier delay on segment PO | Upward trace to the owning order; re-promise or expedite |
| Surplus segment stock | Reallocate to another order/pool through controlled transfer with approval |
| Priority conflict on pooled stock | Apply allocation priority rules; reserve for higher-priority order |
| Customer returns | Post return into customer-specific or pooled stock per policy |

```mermaid
flowchart TD
    E["Event: SO 5001/10 quantity reduced from 100 to 60"] --> R["Re-net segment: gross requirement 60"]
    R --> C{"Segment supply exceeds requirement?"}
    C -- Yes --> S["Surplus: 40 units (stock or open orders)"]
    S --> D{"Disposition"}
    D -- "Open PO/prod order" --> X["Reduce or cancel where contract allows"]
    D -- "Stock on hand" --> T["Transfer to another order or pool (approval + log)"]
    D -- "No use" --> W["Write off or return to vendor"]
    C -- No --> K["No action; update pegs"]
```

**Surplus quantity**

$$Surplus_s = \max\left(0,\; Stock_s + OpenSupply_s - Demand_s\right)$$

**Surplus value at risk**

$$V_{risk} = \sum_{s} Surplus_s \times C_{unit,s}$$



---

### Costing, Valuation, and Financial Considerations

Customer-specific stock raises accounting choices:

| Choice | Description | Implication |
| --- | --- | --- |
| **Valuated segregated stock** | Stock carries value on the balance sheet under the owner key | Inventory at owner level; leftover write-off risk visible |
| **Non-valuated stock** | Receipt expensed to the order/project on posting | Cost hits the order immediately; no inventory asset |
| **Customer-owned stock** | Not valuated (customer owns it) | Off-balance sheet; quantity tracking only |
| **Consignment to customer (vendor-owned)** | Remains vendor's asset until consumed | Revenue and billing triggered on consumption |

Order-level cost accumulation:

$$C_{order} = \sum_{i} (q_i \cdot c_i) + C_{labor} + C_{overhead} + C_{external}$$

Order margin and margin at risk from surplus:

$$M_{order} = R_{order} - C_{order}, \qquad M_{adj} = M_{order} - V_{risk,order}$$

where $R_{order}$ is expected revenue and $V_{risk,order}$ is the surplus value attributable to the order.

**Key Points**

- Valuation treatment must be agreed with finance; behavior varies by system and accounting policy.
- Cost of unusable surplus should be planned for at quotation time (minimum order quantities, MOQ-driven overbuy).
- Stock transfers between owners have accounting consequences (cost movement between orders); approval and audit trail are essential.

---

### Customer-Owned and Consigned Stock

| Scenario | Ownership | Planning Treatment |
| --- | --- | --- |
| **Customer-provided material** (subcontract/toll manufacturing) | Customer | Tracked in customer-owned stock; consumed in orders for that customer; not valuated |
| **Consignment stock at customer site** | Supplier until consumption | Visible to planning as supply at customer location; replenishment based on consumption |
| **Returnable packaging / containers** | Supplier or customer | Tracked as special stock with balances per customer |
| **Vendor-managed inventory (VMI)** | Varies by agreement | Replenishment triggered by customer stock levels |

```mermaid
sequenceDiagram
    participant Cust as Customer
    participant WH as Our Warehouse
    participant PRD as Production
    participant ERP as ERP

    Cust->>WH: Ships customer-owned material
    WH->>ERP: Post receipt to customer-owned stock (non-valuated)
    ERP->>PRD: Material available for owner's process order only
    PRD->>ERP: Consume customer-owned stock
    PRD->>WH: Finished goods
    WH->>Cust: Deliver product; report consumption and remainder
```

---

### ERP Implementation Patterns

| System | Typical Mechanism | Notes |
| --- | --- | --- |
| SAP ERP / S/4HANA | Special stock types (sales order stock, project stock, customer stock/consignment, returnable packaging), account assignment categories, requirements types and planning strategies for MTO (individual and collective requirements), MRP segment-level netting | Strategy numbers, indicators, and configuration depend on release and customizing; verify in your system |
| Oracle EBS / Fusion | Project Manufacturing with project/task-based supply and demand, hard and soft pegging, reservations tied to sales orders | Naming and modules vary by version |
| Microsoft Dynamics 365 SCM | Inventory dimensions and reservation hierarchy, reservations against sales orders, pegging, coverage groups | Reservation hierarchy and dimension settings drive segregation behavior |
| Infor / IFS / QAD | Project and order-linked stock, customer-order-specific planning, contract manufacturing modules | Depth varies by module |
| Odoo | "Replenish on Order" (MTO) route links sales order to procurement/manufacturing; reservations per order; limited native segregated stock ownership | Strict customer-specific valuation is more limited [Inference] |

[Unverified] Vendor-specific strategy numbers, indicator names, and module labels are commonly cited but change across releases. Confirm against current vendor documentation before implementation.

---

### Implementation Guidance

**Master data prerequisites**

- Materials classified by planning treatment: segregated, pooled, or hybrid.
- Requirement/planning strategy assigned per material (individual vs. collective; MTO vs. MTS).
- Account assignment or ownership categories defined for orders (sales order stock, project stock, customer-owned).
- Valuation approach agreed with finance for each stock type.
- Roles and approval workflow for stock transfers between owners.

**Configuration checklist**

1. Define which materials use individual requirements and where the individual-to-collective transition occurs in each BOM.
2. Enable customer-specific stock types and set valuation rules (valuated, non-valuated, customer-owned).
3. Configure MRP so that segment netting excludes stock and supply from other owners; define whether pooled fallback is allowed and under what rules.
4. Ensure supply documents (requisitions, POs, production orders) inherit the owner key on conversion.
5. Configure allocation priority rules and reservation behavior for pooled items.
6. Establish surplus disposition processes and reporting, including reallocation approval and audit logging.
7. Build exception reports: unassigned surplus segment stock, orders with unfulfilled segment supply, owner-key inheritance failures.

**Testing scenarios**

| Scenario | Expected Result |
| --- | --- |
| Two orders for the same material with separate stock | Each order nets only its own stock; no cross-consumption |
| Order quantity reduced after procurement | Surplus segment stock reported; disposition workflow available |
| Planned order converted to PO | PO inherits the owner key; goods receipt posts to segment stock |
| Cross-order transfer requested | Requires approval; log entry created; costs move correctly |
| Pooled fallback enabled | Shortage covered from pooled stock per priority; segregated stock untouched |
| Customer-owned material received | Posted as non-valuated customer stock; usable only for that customer's orders |
| Order cancelled | Hard pegs released; open POs and stock reviewed per disposition rules |

---

### Performance and Data Governance Considerations

- **Planning segment volume:** Individual requirements create one planning segment per order line and material, which can multiply MRP data and run time relative to collective planning [Inference]. Scope individual planning to items that need it.
- **Stock fragmentation:** Segregation splits inventory into many small records; reporting and warehouse handling must cope with owner-specific locations or identifiers.
- **Stale ownership:** Closed or cancelled orders can leave orphaned owner-tagged stock; schedule periodic reconciliation and surplus review.
- **Access control:** Only authorized roles should perform stock transfers between owners; log every reassignment.
- **Data consistency:** Owner keys must persist through every document in the chain (requisition, PO, receipt, production order, delivery); a lost key silently turns segment stock into pooled stock or vice versa.
- **Audit and privacy:** Customer identifiers on stock records may fall under contractual confidentiality or data-protection obligations [Unverified]; confirm requirements with legal and compliance.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Segregating everything | Inventory bloat, stranded surplus | Segregate only unique, contract-bound, or high-value items |
| Pooling everything | Cross-order consumption, missed commitments, cost distortion | Use hard pegging or segregation for critical items |
| Owner key lost on conversion | Supply becomes anonymous; cost posts to wrong object | Enforce inheritance rules; test each conversion step |
| No surplus disposition process | Write-offs and hidden inventory | Define ownership, approval, and financial treatment of surplus |
| Individual requirements at every BOM level | Excess planning data and complexity | Switch to collective requirements below the customer-specific level |
| Uncontrolled reallocation | Loss of traceability, audit issues | Approval workflow and transfer log |
| Ignoring MOQ and lot-size effects | Chronic surplus tied to orders | Include MOQ overbuy in quotation and margin analysis |
| Mismatch between valuation policy and stock type | Incorrect balance sheet or cost of sales | Align stock type, valuation, and settlement rules with finance |
| Netting ignores customer-owned material | Double-counting or shortages | Treat customer-owned stock as separate, non-valuated supply for the owner only |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Segment coverage rate | % of order-line demand covered by segment supply |
| Customer-specific stock value | Value of stock tagged to an owner |
| Surplus segment stock value | Value of owner-tagged stock exceeding remaining demand |
| Surplus aging | Age distribution of unassigned surplus segment stock |
| Reallocation rate | Count/value of transfers between owners |
| Owner-key integrity rate | % of supply documents carrying the correct owner key |
| Order fill on promised date | % of orders delivered by the confirmed date |
| Leftover write-off ratio | Write-offs of customer-specific stock divided by customer-specific material cost |

Segment coverage rate:

$$Coverage = \frac{\sum_{s} \min(Supply_s, Demand_s)}{\sum_{s} Demand_s} \times 100\%$$

Leftover write-off ratio:

$$LWR = \frac{V_{writeoff}}{V_{customer\text{-}specific\ material}} \times 100\%$$



---

### Conclusion

Order-based netting and customer-specific stock replace anonymous, plant-wide netting with **segment-level netting** and **owner-tagged inventory**, ensuring that supply built or bought for a specific order, project, or customer stays dedicated to it. The essential design decisions are the **segregation policy** (which item classes are strictly owner-bound versus pooled), the **individual-to-collective requirement transition** in each BOM, the **valuation treatment** of customer-specific stock, and the **governance of reallocation and surplus**. Well-designed implementations deliver reliable customer commitments, accurate order costing, and clear traceability, at the price of reduced pooling benefits and a need for disciplined surplus management. Because vendors implement these concepts differently, map the conceptual model to the target ERP's special stock types, planning strategies, and reservation mechanisms before configuring.

---

### Related Topics

- Project Based Planning and MTO Pegging (Hard/Soft Pegging, Multi-Level Trace)
- Planning Strategies and Requirement Types (MTS, MTO, ATO, CTO)
- Individual vs. Collective Requirements and BOM Transition Design
- Special Stock Types: Sales Order Stock, Project Stock, Customer Consignment, Returnable Packaging
- Customer-Owned Material and Subcontract/Toll Manufacturing
- Reservation Hierarchies, Allocation Priority, and Available-to-Promise (ATP)
- Surplus and Excess Stock Management, MOQ Effects, and Write-Off Policy
- Non-Valuated vs. Valuated Stock and Project/Order Settlement
- Vendor-Managed Inventory (VMI) and Consignment-to-Customer Processes
- Audit Trails, Transfer Approvals, and Segregation-of-Duties Controls