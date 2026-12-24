## Deployment and Fair Share Allocation

### Overview

Deployment and Fair Share Allocation are core mechanics of Distribution Requirements Planning (DRP) that determine how limited supply at a source (factory or central warehouse) is distributed across a network of downstream locations (regional distribution centers, branch warehouses) when total demand from those locations exceeds available supply.

**Key Points**

- Deployment is the process of matching available/planned supply at a source to the net requirements of destination locations in a distribution network
- Fair Share Allocation is the specific rationing logic used when the source cannot fully satisfy all destination requirements simultaneously
- These mechanics sit at the intersection of DRP and Supply Network Planning, operating after time-phased net requirements have been calculated at each network node

---

### Position in the DRP Process Flow

DRP normally executes in two logical passes across a multi-echelon network:

1. **Requirements generation (bottom-up):** Each destination location runs its own time-phased net requirements calculation (à la MRP/DRP logic — gross requirements, on-hand, scheduled receipts, safety stock, lot sizing) to produce planned order releases.
2. **Deployment (top-down):** These planned order releases become gross requirements at the supplying source. If the source's available supply is sufficient, deployment simply confirms/ships according to each location's request. If supply is insufficient, Fair Share Allocation logic rations the shortage.

```mermaid
flowchart TD
    A[Source Plant / Central DC] -->|Available Supply| B{Total Demand<br/>vs Supply Check}
    B -->|Supply Sufficient| C[Full Deployment<br/>to all locations]
    B -->|Supply Deficit| D[Fair Share Allocation Engine]
    D --> E[Regional DC 1]
    D --> F[Regional DC 2]
    D --> G[Regional DC 3]
    E --> H[Store/Branch Requirements]
    F --> H
    G --> H
```

---

### The Deployment Problem

At any given time bucket, deployment answers: *"Given X units available at the source, and destinations collectively wanting Y units where Y > X, how much does each destination actually receive?"*

Deployable Available-to-Promise (DATP) at the source is generally computed as:

$$DATP_t = OH_t + \sum_{i=1}^{t} SR_i - \sum_{i=1}^{t} AR_i$$

Where:

- $OH_t$ = on-hand inventory at the source at period $t$
- $SR_i$ = scheduled receipts (production completions, inbound POs) through period $i$
- $AR_i$ = allocations already released to destinations through period $i$

When $DATP_t$ is less than the sum of destination net requirements for period $t$, the system triggers allocation logic rather than a naive first-come-first-served fill.

---

### Fair Share Allocation Methods

#### 1. Fair Share A (Proportional to Requirement)

The most common baseline method. Each location receives supply proportional to its share of total demand.

$$Allocation_i = Available \times \frac{Requirement_i}{\sum_{j=1}^{n} Requirement_j}$$

**Example**

Available supply: 600 units

Requirements: DC-North = 400, DC-South = 500, DC-East = 300 (Total = 1,200)

- DC-North: $600 \times (400/1200) = 200$
- DC-South: $600 \times (500/1200) = 250$
- DC-East: $600 \times (300/1200) = 150$

All three DCs receive the same fill percentage (50%), preserving relative fairness but leaving every location equally short.

#### 2. Fair Share B (Proportional to Requirement Minus On-Hand/Safety Stock)

Refines Fair Share A by allocating based on *need* (the deficit against a target, such as safety stock coverage) rather than raw requirement, preventing locations that already hold healthy stock from receiving supply they don't urgently need.

$$Need_i = \max(0,\ Requirement_i - Available Stock_i + Safety Stock_i)$$



$$Allocation_i = Available \times \frac{Need_i}{\sum_{j=1}^{n} Need_j}$$

**Example**

| Location | Requirement | On-Hand | Safety Stock | Need |
| --- | --- | --- | --- | --- |
| DC-North | 400 | 100 | 50 | 350 |
| DC-South | 500 | 0 | 50 | 550 |
| DC-East | 300 | 250 | 50 | 100 |

Total Need = 1,000; Available = 600

- DC-North: $600 \times (350/1000) = 210$
- DC-South: $600 \times (550/1000) = 330$
- DC-East: $600 \times (100/1000) = 60$

DC-East, which already has healthy on-hand coverage, receives proportionally less than under Fair Share A — a more capital-efficient distribution.

#### 3. Priority-Based / Sequential Allocation

Locations are ranked (by customer tier, revenue contribution, contractual service level, or strategic designation) and filled in priority order until supply is exhausted. This is not "fair" in a proportional sense — it is a deliberate business-rule override, often used for A-class customers or emergency/regulatory shipments (relevant in civic/LGU contexts, e.g., prioritizing barangay health centers over administrative offices during a shortage).

#### 4. Time-Phased Fair Share

Extends any of the above across multiple future periods simultaneously, rather than period-by-period, to avoid a myopic allocation in period 1 that starves a location that would have had a legitimate need only in period 2. This typically uses a rolling look-ahead window and re-optimizes as new supply becomes available or requirements change (replanning).

[Inference] The exact look-ahead window length and re-optimization trigger are implementation/policy choices rather than a fixed standard — commercial APS (Advanced Planning & Scheduling) tools like SAP APO/IBP, Oracle DRP, and Kinaxis RapidResponse expose these as configurable parameters.

---

### Constraints Layered onto Allocation

Real-world deployment rarely runs on pure proportional math. Common constraints applied before or after the Fair Share calculation:

- **Minimum order quantities / pack sizes:** Allocated quantity is rounded to case-pack or pallet multiples, which can cause allocation totals to slightly exceed or fall short of available supply (requiring a reconciliation pass)
- **Transportation capacity:** Truck/container capacity may cap what a location can physically receive even if allocation math says otherwise
- **Shelf-life / lot constraints:** For perishable or dated goods, allocation may be constrained to lots with sufficient remaining shelf life for the destination's transit + sell-through time
- **Maximum stocking limits:** A destination may have a storage ceiling; allocation is capped, and excess is redistributed to other nodes (this is the classic "allocation redistribution" or "fair share iteration" loop)

**Allocation Redistribution Loop**

```mermaid
flowchart LR
    A[Run Fair Share Allocation] --> B{Any location<br/>capped by max<br/>storage/MOQ?}
    B -->|Yes| C[Remove capped location<br/>Fix its allocation]
    C --> D[Recompute Fair Share<br/>on remaining supply<br/>and remaining locations]
    D --> B
    B -->|No| E[Finalize Allocation]
```

This iterative capping-and-redistribution process ensures no location receives more than it can use/store while still distributing the full available supply among the remaining unconstrained locations.

---

### Relationship to Push vs. Pull Distribution

- **Pull-based deployment:** Destinations generate their own replenishment requirements (via reorder point, min/max, or DRP net requirements), and Fair Share Allocation is invoked only when source supply is short
- **Push-based deployment:** The source proactively allocates based on projected sell-through, market share, or promotional plans without waiting for destination-triggered requirements — Fair Share methods here often use POS/demand-forecast share rather than open requirement share

[Unverified] Whether a given ERP module (e.g., SAP IBP for Response and Supply, or a legacy SAP APO DRP run) defaults to push or pull deployment depends on the configured planning run type and network model; this is not a universal default across systems.

---

### Worked End-to-End Example

**Scenario:** A central DC has 900 units of Item SKU-100 available for the coming week. Three regional warehouses have submitted net requirements from their own DRP runs.

| Warehouse | Net Requirement | Current On-Hand | Safety Stock Target |
| --- | --- | --- | --- |
| WH-A | 500 | 50 | 100 |
| WH-B | 300 | 200 | 100 |
| WH-C | 400 | 0 | 100 |

**Step 1 — Check sufficiency:** Total requirement = 1,200; Available = 900 → Deficit of 300. Allocation logic triggers.

**Step 2 — Compute Need (Fair Share B):**

- WH-A: $500 - 50 + 100 = 550$
- WH-B: $300 - 200 + 100 = 200$
- WH-C: $400 - 0 + 100 = 500$
- Total Need = 1,250

**Step 3 — Allocate proportionally to Need:**

- WH-A: $900 \times (550/1250) = 396$
- WH-B: $900 \times (200/1250) = 144$
- WH-C: $900 \times (500/1250) = 360$

**Step 4 — Apply pack-size rounding** (assume case pack = 12): round each to nearest multiple of 12 → WH-A = 396 (already aligned), WH-B = 144, WH-C = 360. Sum = 900 — no reconciliation needed in this instance.

**Output**

| Warehouse | Allocated Qty | Fill Rate vs. Requirement |
| --- | --- | --- |
| WH-A | 396 | 79.2% |
| WH-B | 144 | 48.0% |
| WH-C | 360 | 90.0% |

Note the fill rates are *not* equal (unlike Fair Share A), because WH-C had zero on-hand and thus greater urgency relative to its requirement, while WH-B's existing stock reduced its allocated share.

---

### ERP/APS System Implementation Notes

- **SAP (APO/SNP or IBP):** Fair share rules configured via allocation profiles; supports both "Fair Share A" and "Fair Share B" terminology directly in SNP heuristics
- **Oracle DRP (Fusion / e-Business Suite):** Implements fair share via the "Push" deployment logic within Oracle's Replenishment Planning, with allocation percentages configurable per source-destination relationship
- **Kinaxis RapidResponse:** Uses concurrent planning with configurable allocation rules embedded in the supply chain model, often applying fair share at the resource-constrained node during a scenario simulation

[Inference] Feature naming and exact configuration screens vary by version/release across these platforms; treat the above as conceptual mappings rather than a current UI reference — verify against the specific system version in use before documenting configuration steps.

---

### Common Pitfalls

- Applying Fair Share A in networks with highly uneven starting inventory, which perpetuates imbalance rather than correcting it (Fair Share B or a target-inventory-based method is usually preferable)
- Ignoring transportation lead time differences between source and destinations, causing allocated stock to arrive too late relative to the destination's own DRP timeline
- Failing to iterate the redistribution loop when caps are hit, leaving supply unallocated or destinations over-capped
- Running allocation on stale requirement data when destination DRP runs are not synchronized in timing with the source's deployment run

---

**Related Topics**

- Distribution Requirements Planning (DRP) time-phased order point mechanics
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) calculations
- Multi-echelon inventory optimization
- Safety stock policy design in distribution networks
- Vendor-Managed Inventory (VMI) vs. traditional DRP push allocation
- Transportation Load Building and constraint-based deployment
- Sales & Operations Planning (S&OP) integration with supply allocation