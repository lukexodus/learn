## Where Used Reports and Pegging


A **where-used report** answers the question "which parents use this component?" by traversing the bill of materials **upward** from a component toward end items. **Pegging** answers a related but distinct question: "which specific demands (customer orders, forecasts, parent planned orders) created this requirement or supply?" Where-used is a **structural** relationship derived from the BOM; pegging is a **transactional** relationship derived from an MRP run. Both are traceability tools: where-used supports engineering change impact analysis, cost roll-ups, and quality containment, while pegging supports expediting, exception resolution, order prioritization, and allocation of scarce material.

### 1. Core Concepts and Terminology

**Key Points**

- **Where-used (implosion)**: upward traversal of the product structure from a component to its parents; the inverse of BOM explosion.
- **Single-level where-used**: lists only the immediate parents of a component.
- **Indented (multi-level) where-used**: walks upward through every ancestor until end items (or items with no parent) are reached.
- **Summarized where-used**: lists each ultimate end item once, optionally with the total quantity of the component per end item.
- **Pegging**: linking a requirement or supply to its source demand or destination.
- **Gross requirement pegging**: for a gross requirement, identifies the parent planned orders or independent demands that generated it.
- **Full pegging (multi-level)**: traces a requirement all the way back to the top-level independent demand (typically a sales order or forecast).
- **Single-level pegging**: identifies only the immediate parent order or requirement.
- **Where-used-by-requirement vs. where-used-by-structure**: structural where-used ignores time and demand; pegging includes both.
- **Peg record**: a stored or computed record connecting a supply element (planned order, purchase order, work order) to a demand element (gross requirement, allocation) with a quantity.
- **Firm pegging (hard peg)**: a reservation or allocation that ties specific supply to specific demand and prevents reuse elsewhere.
- **Soft pegging**: an informational link that can change with each MRP regeneration.

### 2. Where-Used: Structure and Purpose

Where-used is the reverse index of the BOM. If the BOM edge table stores `(parent, component, qty_per)`, where-used is a query on `component_id` returning `parent_id`.

**Typical business uses**

| Use case | Where-used role |
| --- | --- |
| Engineering change (ECO/ECN) | Identify every assembly affected when a component is revised, superseded, or discontinued |
| Cost roll-up | Determine which parents require repricing when a component cost changes |
| Quality containment / recall | Find every finished good that may contain a defective component lot |
| Obsolescence management | Verify a component is not used anywhere before end-of-life |
| Substitution and alternates | Discover where a substitute component can be applied |
| Supplier risk analysis | Determine which products depend on a single-sourced part |
| Safety stock / service parts planning | Estimate aggregate demand from shared usage |

```mermaid
flowchart BT
    C["C: Screw Pack"] --> A["A: Leg Assembly"]
    C --> B["B: Drawer Unit"]
    C --> S["S: Bookshelf Kit"]
    A --> X["X: Desk (End Item)"]
    B --> X
    S --> Y["Y: Bookshelf (End Item)"]
```

Reading the diagram bottom-to-top, a change to item **C** propagates upward through **A**, **B**, and **S** to the end items **X** and **Y**. That upward path is exactly what a multi-level where-used report enumerates.

### 3. Single-Level vs. Indented Where-Used

**Single-level where-used for C**

```plaintext
Component: C (Screw Pack)
Parent   Description       Qty Per   Effective From   Effective To
A        Leg Assembly      1         2024-01-01       -
B        Drawer Unit       1         2024-01-01       -
S        Bookshelf Kit     2         2024-01-01       -
```

**Indented where-used for C**

```plaintext
Level  Item  Description      Qty Per Parent
0      C     Screw Pack       -
.1     A     Leg Assembly     1
..2    X     Desk             4
.1     B     Drawer Unit      1
..2    X     Desk             1
.1     S     Bookshelf Kit    2
..2    Y     Bookshelf        1
```

**Summarized where-used (total C per end item)**

$$Q_{C|X} = (1 \times 4) + (1 \times 1) = 5 \qquad Q_{C|Y} = 2 \times 1 = 2$$

Formally, the total quantity of component $c$ per unit of ancestor $e$ is the sum over all upward paths of the product of usage quantities along each path:

$$Q_{c|e} = \sum_{\text{paths } \pi: c \to e} \; \prod_{(p_i \to p_{i+1}) \in \pi} Q_{p_i | p_{i+1}}$$

This is the same total-requirements relationship derived from the matrix formulation $T = (I - M)^{-1}$, read in the opposite direction.

**Key Points**

- Indented where-used repeats an ancestor once per distinct path; summarized where-used aggregates them.
- The **depth** of a where-used traversal equals, at most, the maximum structural depth of any product containing the component.
- A component with many parents (high commonality) produces wide where-used output; report filters (effectivity date, plant, BOM usage) are essential to keep results actionable.

### 4. Computing Where-Used

**Recursive SQL (upward traversal)**

```sql
WITH RECURSIVE where_used AS (
    -- Anchor: immediate parents of the target component
    SELECT b.component_id AS root_component,
           b.parent_id,
           b.qty_per,
           1 AS lvl,
           b.qty_per AS extended_qty
    FROM bom_line b
    WHERE b.component_id = 'C'
      AND CURRENT_DATE BETWEEN b.eff_from AND COALESCE(b.eff_to, DATE '9999-12-31')

    UNION ALL

    -- Recursive step: parents of parents
    SELECT w.root_component,
           b.parent_id,
           b.qty_per,
           w.lvl + 1,
           w.extended_qty * b.qty_per
    FROM bom_line b
    JOIN where_used w ON b.component_id = w.parent_id
    WHERE CURRENT_DATE BETWEEN b.eff_from AND COALESCE(b.eff_to, DATE '9999-12-31')
)
SELECT parent_id,
       MAX(lvl) AS max_depth,
       SUM(extended_qty) AS total_qty_of_C_per_parent
FROM where_used
GROUP BY parent_id
ORDER BY max_depth, parent_id;
```

**Output**

```plaintext
parent_id | max_depth | total_qty_of_C_per_parent
----------+-----------+---------------------------
A         | 1         | 1
B         | 1         | 1
S         | 1         | 2
X         | 2         | 5
Y         | 2         | 2
```

Note that intermediate parents (A, B, S) also appear; to restrict output to **end items only**, add a filter that keeps parents having no parents of their own:

```sql
... 
SELECT parent_id, SUM(extended_qty) AS total_qty
FROM where_used
WHERE parent_id NOT IN (SELECT component_id FROM bom_line)
GROUP BY parent_id;
```

**Python (reverse adjacency)**

```python
from collections import defaultdict

bom = {
    "X": [("A", 4), ("B", 1)],
    "Y": [("S", 1)],
    "A": [("C", 1)],
    "B": [("C", 1)],
    "S": [("C", 2)],
    "C": [],
}

# Build reverse index: component -> [(parent, qty_per)]
where_used_index = defaultdict(list)
for parent, comps in bom.items():
    for comp, qty in comps:
        where_used_index[comp].append((parent, qty))

def where_used(component, multiplier=1, path=()):
    """Yield (ancestor, extended_qty, path) for every upward path."""
    for parent, qty in where_used_index.get(component, []):
        ext = multiplier * qty
        new_path = path + (parent,)
        yield parent, ext, new_path
        yield from where_used(parent, ext, new_path)

end_totals = defaultdict(int)
for ancestor, ext, path in where_used("C"):
    if ancestor not in where_used_index:      # no parents => end item
        end_totals[ancestor] += ext

print(dict(end_totals))
```

**Output**

```plaintext
{'X': 5, 'Y': 2}
```

**Performance considerations** (behavior varies by database and data volume)

- Maintain an index on `bom_line(component_id)` so the upward lookup does not require scanning the full table.
- For very large structures, precompute and store a **flattened where-used table** (transitive closure) refreshed when the BOM changes; the trade-off is storage and maintenance versus query latency.
- Always include a cycle guard (path tracking or depth limit) in case corrupt data introduces loops.

### 5. Where-Used Report Filters and Variants

Well-designed reports support parameters that constrain the output:

- **Effectivity date / revision**: show only structures valid on a given date or engineering revision.
- **BOM usage or type**: manufacturing, engineering, costing, or planning BOM.
- **Plant / organization**: restrict to structures in specific facilities.
- **Alternative BOM**: include or exclude alternates.
- **Component status**: active parents only versus including obsolete or inactive parents.
- **Level limit**: single-level or up to $n$ levels.
- **Item type**: end items only, subassemblies only, or all.
- **Phantom handling**: whether phantom assemblies are shown as parents or "blown through" to their own parents.
- **Reference designators / find numbers**: for discrete electronics or complex assemblies, which position uses the component.

### 6. Pegging: Concept and Purpose

Where-used tells you what *could* need a component. **Pegging tells you what *does* need it in the current plan.** During MRP explosion, gross requirements for a component are the sum of many parent planned order releases and independent demands. Netting merges these into a single time-phased record, which discards the origin of each quantity. Pegging preserves (or reconstructs) that origin.

**Typical business uses**

| Use case | Pegging role |
| --- | --- |
| Expediting a late purchase order | Identify which customer orders will be delayed |
| Shortage resolution | Rank competing demands to decide which gets scarce material |
| Order prioritization | Trace a component to its highest-priority sales order |
| Make-to-order / project manufacturing | Ensure supply is dedicated to a specific order or project |
| Reschedule messages | Determine the ultimate impact of a date change on end items |
| Customer promise dates | Confirm which supply supports a committed delivery |
| Reporting and auditing | Demonstrate why a planned order exists |

### 7. Pegging Mechanics

Consider the netting of a component C over several periods. Gross requirements arrive from multiple parents; supply consists of on-hand, scheduled receipts, and planned orders. A **peg** allocates supply elements to demand elements.

```mermaid
flowchart LR
    SO1["Sales Order 1001 (Desk x100)"] --> PO_X["Planned Order: X x100"]
    SO2["Sales Order 1002 (Bookshelf x50)"] --> PO_Y["Planned Order: Y x50"]
    PO_X --> PO_A["Planned Order: A x400"]
    PO_X --> PO_B["Planned Order: B x100"]
    PO_Y --> PO_S["Planned Order: S x50"]
    PO_A --> GR_C["Gross Req C: 400 (from A)"]
    PO_B --> GR_C2["Gross Req C: 100 (from B)"]
    PO_S --> GR_C3["Gross Req C: 100 (from S)"]
    GR_C --> C_SUPPLY["Supply of C: PO-7788 qty 600"]
    GR_C2 --> C_SUPPLY
    GR_C3 --> C_SUPPLY
```

The diagram shows **full pegging** in the downward direction (demand to supply) and, read right-to-left, the **upward pegging** used when exception messages must be traced back to sales orders.

**Pegging record structure** (illustrative)

```sql
CREATE TABLE peg (
    peg_id            BIGINT PRIMARY KEY,
    item_id           VARCHAR(30) NOT NULL,
    supply_type       VARCHAR(20) NOT NULL,   -- ONHAND, PO, WO, PLANNED, TRANSFER
    supply_ref        VARCHAR(40),
    supply_date       DATE,
    demand_type       VARCHAR(20) NOT NULL,   -- SO, FORECAST, WO_COMPONENT, PLANNED_COMPONENT
    demand_ref        VARCHAR(40),
    demand_date       DATE,
    pegged_qty        NUMERIC(14,4) NOT NULL,
    top_demand_ref    VARCHAR(40),            -- ultimate sales order/forecast
    peg_level         INT,                    -- distance from top demand
    peg_type          CHAR(1)                 -- 'H' hard, 'S' soft
);
```

**Key Points**

- **Single-level pegging** stores only the immediate parent reference; the multi-level chain is reconstructed by following parent references upward.
- **Full pegging** stores (or computes on demand) `top_demand_ref`, allowing direct answers to "which sales order does this purchase order support?"
- Pegging quantity is generally **fractional and split**: one supply may be pegged to several demands, and one demand may draw from several supplies.

### 8. Allocation Rules and Pegging Order

When supply is insufficient or shared, the order in which demands are pegged determines who receives material. Common rules:

| Rule | Description | Typical use |
| --- | --- | --- |
| **FIFO by due date** | Earliest demand receives supply first | General MRP netting |
| **Priority-based** | Demand priority (customer tier, order priority) overrides date | Shortage resolution |
| **Sequence by order entry** | Older orders pegged first | Service-level fairness |
| **Project / order-specific (hard peg)** | Supply dedicated to one order | Engineer-to-order, make-to-order |
| **Minimize lateness** | Allocate to reduce total tardiness | Advanced planning systems |

**Worked example (FIFO pegging).** Component C has supply of 250 units arriving in week 3. Demands in week 3: Order 1001 requires 100, Order 1002 requires 120, Order 1003 requires 100.

| Demand | Requirement | Pegged supply | Remaining supply | Shortfall |
| --- | --- | --- | --- | --- |
| 1001 | 100 | 100 | 150 | 0 |
| 1002 | 120 | 120 | 30 | 0 |
| 1003 | 100 | 30 | 0 | 70 |

The 70-unit shortfall on order 1003 is visible only because pegging retains the association between the shared gross requirement and its individual source demands.

A simple Python model:

```python
def fifo_peg(supply_qty, demands):
    """demands: list of (demand_ref, qty, due_date), assumed sorted by priority."""
    pegs, remaining = [], supply_qty
    for ref, qty, due in demands:
        allocated = min(qty, remaining)
        remaining -= allocated
        pegs.append({"demand": ref, "required": qty,
                     "pegged": allocated, "short": qty - allocated})
    return pegs, remaining

demands = [("SO-1001", 100, "W3"), ("SO-1002", 120, "W3"), ("SO-1003", 100, "W3")]
pegs, leftover = fifo_peg(250, demands)
for p in pegs:
    print(p)
print("Unallocated supply:", leftover)
```

**Output**

```plaintext
{'demand': 'SO-1001', 'required': 100, 'pegged': 100, 'short': 0}
{'demand': 'SO-1002', 'required': 120, 'pegged': 120, 'short': 0}
{'demand': 'SO-1003', 'required': 100, 'pegged': 30, 'short': 70}
Unallocated supply: 0
```

### 9. Single-Level vs. Full Pegging

**Single-level pegging** answers "which parent order created this requirement?" It is cheap to store because each requirement carries only a reference to its immediate source. Reconstructing the chain to a sales order requires iterative lookups.

**Full pegging** carries the ultimate demand identifier down through every level, so each requirement or planned order can be traced to the sales order or forecast directly.

$$\text{Peg}_{\text{full}}(r) = \text{Peg}_{\text{full}}(\text{parent}(r)) \quad \text{with} \quad \text{Peg}_{\text{full}}(\text{independent demand}) = \text{itself}$$

| Aspect | Single-level | Full (multi-level) |
| --- | --- | --- |
| Storage | Low | Higher (top-demand attribute carried at every level) |
| Query for top demand | Iterative traversal | Direct lookup |
| Behavior with consolidated (lot-sized) orders | Simple | Requires splitting quantities across multiple top demands |
| Recalculation cost | Low | Higher when plans regenerate |

**Complication: lot sizing and netting.** When a planned order is a lot-for-lot quantity, pegging is one-to-one. When a fixed order quantity, period order quantity, or minimum quantity aggregates demand from several parents, the planned order supports **multiple demands proportionally** (or by allocation rule). Excess quantity created by lot sizing is not pegged to any demand (it becomes projected inventory) and should be flagged separately from demand-driven quantity.

### 10. Pegging in Different Planning Environments

**Regenerative and net-change MRP.** Pegging is computed as a by-product of each planning run; results reflect the plan at that time. In net-change mode, only affected items are relinked (specific behavior varies by ERP).

**Make-to-order and engineer-to-order.** Supply is often hard-pegged to a sales order or project. Netting is restricted to supply carrying the same peg reference, preventing cross-order consumption.

**Make-to-stock.** Pegging typically ties supply to forecast consumption and aggregate demand; soft pegs are informational.

**Multi-plant and distribution networks.** Pegging extends across transfer orders, linking a component shortage at one plant to demand at a receiving plant (sometimes called *distribution pegging* or *supply chain pegging*).

**Advanced planning systems (APS).** Pegging is often produced by constraint-based engines and drives supply-demand matching, order promising, and re-planning after disruptions.

### 11. Pegging Reports and Interpretation

A typical **pegging report** for a purchased component shows each supply element with the demands it supports.

```plaintext
Item: C (Screw Pack)          Plan Date: 2024-06-03

Supply Ref   Type   Qty    Due     Pegged Demand         Peg Qty  Top Demand
PO-7788      PO     600    W3      WO-4501 (Item A)      400      SO-1001
                                   WO-4502 (Item B)      100      SO-1001
                                   WO-4610 (Item S)      100      SO-1002
```

**Reading the report**

- The **Pegged Demand** column shows the immediate consumer (single-level peg).
- The **Top Demand** column shows the ultimate sales order (full peg).
- If PO-7788 slips one week, the report identifies sales orders SO-1001 and SO-1002 as at risk without requiring manual BOM navigation.

**Inverse view (demand-side pegging).** For a sales order, the report lists all supply elements (work orders, purchase orders, on-hand) committed to fulfilling it, providing an order-level pipeline status.

### 12. Where-Used vs. Pegging: Comparison

| Dimension | Where-Used | Pegging |
| --- | --- | --- |
| Question answered | "Where is this component used?" | "Which demand needs this supply, or which supply covers this demand?" |
| Basis | BOM structure (static) | MRP results (dynamic) |
| Time dimension | Effectivity dates only | Full time-phased plan |
| Quantity meaning | Usage per parent | Allocated quantity |
| Refresh frequency | On BOM change | On each planning run or transaction |
| Scope | All potential parents | Only parents with actual demand in the plan |
| Primary users | Engineering, cost accounting, quality | Planners, buyers, customer service, production control |
| Storage | Derived from BOM (may be cached) | Stored peg records or computed at plan time |

They are complementary: where-used narrows the *possible* impact of a change, and pegging identifies the *actual* orders affected.

```mermaid
flowchart TD
    Q["Question about component C"] --> D{"Structural or transactional?"}
    D -->|"Structural: what products contain C?"| WU["Where-Used Report (BOM reverse traversal)"]
    D -->|"Transactional: which orders need C now?"| PG["Pegging Report (MRP peg records)"]
    WU --> ECN["Engineering change impact, cost roll-up, recall scope"]
    PG --> EXP["Expediting, shortage allocation, order promising"]
```

### 13. Worked Scenario: Supplier Quality Containment

**Situation.** A supplier notifies the manufacturer that lot L-9921 of Screw Pack (item C) is defective. The company must decide which finished goods are affected and which open orders are at risk.

**Step 1: Where-used (structural scope).** Indented where-used for C shows the candidate parents (A, B, S) and end items (X, Y). This defines the maximum **product** exposure.

**Step 2: Lot traceability (historical).** Lot genealogy identifies which work orders consumed lot L-9921 (typically a separate lot-tracking function that complements where-used).

**Step 3: Pegging (open plan).** For **unconsumed** inventory of lot L-9921 and for open purchase orders from the same supplier, the pegging report reveals which upcoming work orders and sales orders would consume the suspect material. Planners can quarantine the lot and use pegging to identify which sales orders need alternative supply.

**Step 4: Reallocation.** Rerun MRP after blocking the lot. New pegs show the replacement purchase orders and any newly late sales orders, feeding customer communication.

**Conclusion.** Where-used defines the *product* blast radius, lot genealogy defines the *historical* blast radius, and pegging defines the *forward-looking order* blast radius.

### 14. Design and Implementation Considerations

- **Data volume.** Full pegging can multiply record counts significantly, since every requirement at every level may carry one or more peg rows. Many systems keep pegging only for a bounded planning horizon or only for specific item classes (behavior varies by ERP).
- **Regeneration stability.** Because pegs are recomputed with each run, reports may show different associations between successive runs even without demand changes. Hard pegs (reservations) provide stability where required.
- **Netting scope.** Decide whether netting may cross peg boundaries. Order-specific netting isolates orders but can create excess inventory.
- **Phantoms.** Pegging typically passes through phantom assemblies; the peg links the phantom's components directly to the parent's demand.
- **Alternates and substitutes.** Where-used should include alternate-component relationships; pegging must record which component variant actually satisfied the demand.
- **Performance.** Recursive where-used should be index-backed with cycle protection; consider closure tables for read-heavy environments.
- **Security and scope.** Where-used across plants or business units may expose cost or engineering data; apply role-based filters.
- **Auditability.** Retain peg history for a defined period when regulatory traceability (aerospace, medical, food) requires demonstrating supply-to-demand linkage.

### 15. Common Pitfalls

- **Confusing where-used with pegging**: assuming a structural parent implies current demand.
- **Ignoring effectivity** in where-used, producing lists of obsolete or future-dated parents.
- **Omitting phantom handling**, leading to phantom assemblies appearing as real stocking parents or being skipped entirely.
- **Stale peg data** after manual changes made outside the planning run.
- **Over-reliance on soft pegs** for commitments that require guaranteed supply.
- **Lot-size distortion**: attributing an entire planned order quantity to a single demand when it actually supports several.
- **Ignoring excess supply**: treating projected inventory created by lot sizing as demand-driven.
- **Missing cycle protection** in recursive where-used queries.
- **Incomplete where-used** when engineering BOMs and manufacturing BOMs are maintained separately and only one is searched.

**Validation checklist**

1. The where-used of a component returns every parent listed in the BOM edge table for the effectivity date.
2. Sum of peg quantities against a supply never exceeds the supply quantity.
3. Sum of peg quantities against a demand never exceeds the demand quantity.
4. Every peg chain terminates at an independent demand (sales order, forecast, or stock replenishment).
5. Hard-pegged supply is never consumed by unrelated demand.

**Key Points**

- Where-used is the reverse traversal of the product structure; it is static, structural, and driven by BOM data and effectivity.
- Pegging preserves the origin of dependent demand through netting and lot sizing; it is dynamic and driven by the MRP plan.
- Single-level pegging tracks the immediate parent; full pegging tracks the top demand and supports order-level impact analysis.
- Allocation rules (FIFO, priority, hard peg) determine which demands receive scarce supply.
- Together, the two tools support engineering change control, quality containment, expediting, and customer commitment management.

**Related Topics**

- BOM Explosion and Implosion
- Lot Traceability and Genealogy
- Engineering Change Orders and Revision Control
- Available-to-Promise (ATP) and Capable-to-Promise (CTP)
- Make-to-Order and Engineer-to-Order Planning
- Netting Logic and Lot-Sizing Rules
- MRP Exception Messages and Action Messages
- Distribution Requirements Planning (DRP) Pegging
- Allocation and Reservation Management
- Alternate and Substitute Components