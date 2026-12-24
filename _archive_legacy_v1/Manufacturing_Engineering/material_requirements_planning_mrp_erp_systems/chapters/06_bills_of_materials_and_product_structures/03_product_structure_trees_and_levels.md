## Product Structure Trees and Levels


A **product structure tree** is a hierarchical representation of how a finished product is assembled from subassemblies, components, and raw materials. Each **level** in the tree identifies how many steps of assembly separate an item from the finished product. Together, the tree and its level numbering form the backbone of MRP logic: they determine the order in which requirements are calculated, how demand cascades from parent to component, and how planned orders are timed through lead-time offsetting.

### 1. Core Concepts and Terminology

**Key Points**

- **Parent item**: an item that is assembled or produced from one or more other items.
- **Component (child) item**: an item consumed directly in making a parent.
- **End item (finished good)**: the top of the structure, typically subject to independent demand (customer orders, forecasts).
- **Subassembly (intermediate)**: an item that is both a component of a higher item and a parent of lower items.
- **Purchased item / raw material**: a leaf node with no components in the structure; procured from suppliers.
- **Single-level BOM**: lists only the immediate components of one parent.
- **Multi-level BOM**: the full indented explosion of every parent-component relationship down to the leaves.
- **Quantity per (usage quantity)**: the number of component units required to make one unit of the parent, written as $Q_{c|p}$.
- **Independent demand**: demand originating outside the plan (end items, service parts).
- **Dependent demand**: demand derived from the plan for a parent item (components, subassemblies).

### 2. Anatomy of a Product Structure Tree

A tree is a directed acyclic graph in practice (a tree in the strict sense when each component has only one parent, a DAG when components are shared).

```mermaid
flowchart TD
    A["A: Bicycle (Level 0)"] --> B["B: Frame Assembly x1 (Level 1)"]
    A --> C["C: Wheel Assembly x2 (Level 1)"]
    A --> D["D: Handlebar Kit x1 (Level 1)"]
    B --> E["E: Steel Tube x3 (Level 2)"]
    B --> F["F: Weld Bracket x4 (Level 2)"]
    C --> G["G: Rim x1 (Level 2)"]
    C --> H["H: Spoke x36 (Level 2)"]
    C --> I["I: Hub x1 (Level 2)"]
    D --> J["J: Grip x2 (Level 2)"]
    D --> F
```

Notice item **F** (Weld Bracket) appears under two different parents (B and D) at the same depth. Items that appear in multiple places in a structure are called **common-use** or **shared components**, and they are central to why level assignment (Section 4) must be done carefully.

### 3. Levels: Definitions and Numbering

**Level 0** is the end item. Each step down the tree increments the level by one. Two related notions must be kept distinct:

| Concept | Definition | Purpose |
| --- | --- | --- |
| **Structural (indented) level** | Depth of an item at a specific position in one particular parent-child path | Used for display and costing rollups |
| **Low-level code (LLC)** | The **deepest** level at which an item appears anywhere in any product structure in the database | Used to sequence MRP netting |

An item that appears at multiple depths has multiple structural levels but **exactly one** low-level code.

### 4. Low-Level Codes (LLC)

**Why LLCs exist.** MRP nets requirements level by level, from level 0 downward. If an item is processed at a shallow level before all of its demand has been accumulated from deeper parents, its requirements would be netted incomplete or recalculated repeatedly. Assigning the **lowest (numerically largest) level** at which the item occurs guarantees that, when MRP reaches that item, *all* parents that use it have already been processed and all gross requirements are known.

**Definition.**

$$LLC(i) = \max_{p \in Parents(i)} \left( LLC(p) + 1 \right), \quad LLC(\text{end item}) = 0$$

For items that are themselves independent-demand end items but also used as components (e.g., a service part that is also a component), the LLC is driven by the deepest component usage.

**Worked example.** Consider two end items sharing a component:

```plaintext
Product X (L0)                 Product Y (L0)
 ├── A x2 (L1)                  ├── B x1 (L1)
 │    └── C x1 (L2)             └── C x3 (L1)
 └── B x1 (L1)
      └── C x2 (L2)
```

Item C appears at structural level 2 (under A and under B within X) and at level 1 (directly under Y). Its low-level code is therefore 2, the maximum. During MRP processing, C is not netted until level 2, by which point demands from A (via X), B (via X), B (via Y), and Y directly have all been converted into gross requirements for C.

**Key Points**

- LLC is stored as an attribute on the item master record.
- LLCs must be **recomputed whenever the BOM structure changes** (new components added, structures re-parented, new products released). This is commonly a batch process, or done automatically at BOM save in modern systems (behavior varies by ERP).
- An incorrect LLC causes requirements to be netted before all demand has arrived, producing understated or oscillating planned orders.

### 5. Computing Levels Algorithmically

The LLC calculation is a longest-path computation on a DAG. A standard approach is a depth-first traversal that propagates the maximum depth, or a topological-order pass.

**Example (Python): computing structural levels and LLC**

```python
from collections import defaultdict

# BOM as adjacency list: parent -> list of (component, quantity_per)
bom = {
    "X": [("A", 2), ("B", 1)],
    "Y": [("B", 1), ("C", 3)],
    "A": [("C", 1)],
    "B": [("C", 2)],
    "C": [],
}

def compute_llc(bom):
    llc = defaultdict(int)  # default 0 for end items

    def visit(item, depth):
        # Keep the maximum depth seen for this item
        if depth > llc[item]:
            llc[item] = depth
        elif item in llc and depth <= llc[item] and item in visited_at_depth.get(item, set()):
            pass
        for child, _qty in bom.get(item, []):
            visit(child, depth + 1)

    visited_at_depth = {}
    # Identify end items: those that are never a component of anything
    all_components = {c for comps in bom.values() for c, _ in comps}
    end_items = [p for p in bom if p not in all_components]

    for e in end_items:
        llc[e] = 0
        visit(e, 0)
    return dict(llc)

print(compute_llc(bom))
```

**Output**

```plaintext
{'X': 0, 'Y': 0, 'A': 1, 'B': 1, 'C': 2}
```

A more robust production approach uses Kahn's algorithm (topological sort) to guarantee linear time and to detect cycles:

```python
from collections import deque, defaultdict

def compute_llc_topological(bom):
    indeg = defaultdict(int)
    items = set(bom.keys())
    for parent, comps in bom.items():
        for c, _ in comps:
            items.add(c)
            indeg[c] += 1
    for i in items:
        indeg.setdefault(i, 0)

    llc = {i: 0 for i in items}
    queue = deque([i for i in items if indeg[i] == 0])
    processed = 0

    while queue:
        p = queue.popleft()
        processed += 1
        for c, _ in bom.get(p, []):
            llc[c] = max(llc[c], llc[p] + 1)
            indeg[c] -= 1
            if indeg[c] == 0:
                queue.append(c)

    if processed != len(items):
        raise ValueError("Cycle detected in BOM: a component is (indirectly) its own parent")
    return llc
```

**Key Points**

- Complexity is $O(V + E)$ where $V$ is the number of items and $E$ the number of parent-component links.
- Cycle detection is essential: a BOM loop (A contains B, B contains A) makes LLC undefined and must be rejected at data entry.

### 6. Explosion: Cascading Requirements Through the Tree

**Bill of materials explosion** converts a demand for an end item into gross requirements for all components. For a component $c$ used in parent $p$:

$$GR_c(t) = \sum_{p \in Parents(c)} Q_{c|p} \times PlannedOrderRelease_p(t)$$

where $PlannedOrderRelease_p(t)$ is the planned order release quantity of the parent in period $t$ (already offset by the parent's lead time), plus any independent demand for $c$ itself.

**Worked example (quantity explosion, ignoring on-hand).** Demand: 100 units of X.

| Item | Path | Computation | Gross requirement |
| --- | --- | --- | --- |
| A | X → A | $100 \times 2$ | 200 |
| B (via X) | X → B | $100 \times 1$ | 100 |
| C (via A) | X → A → C | $200 \times 1$ | 200 |
| C (via B) | X → B → C | $100 \times 2$ | 200 |
| **C total** |  | $200 + 200$ | **400** |

The **total requirements** for C is aggregated across all paths, which is exactly why C must be processed only after all its parents.

The general multi-level total requirement can be expressed through the **total requirements matrix**. If $M$ is the direct-requirements matrix where $M_{ij}$ is the quantity of item $j$ needed per unit of item $i$, then the matrix of total (cumulative) requirements is:

$$T = (I - M)^{-1}$$

Since $M$ is nilpotent for an acyclic BOM, this equals the finite sum:

$$T = I + M + M^2 + \dots + M^{L}$$

where $L$ is the maximum depth. This gives a mathematical basis for "how many of each component in total per unit of each end item."

### 7. Indented vs. Summarized Views

**Indented BOM (multi-level explosion).** Shows the full structure with each level indented. Each occurrence of a shared component is repeated under every parent.

```plaintext
Level  Item  Description         Qty/Parent
0      X     Product X           1
.1     A     Subassembly A       2
..2    C     Component C         1
.1     B     Subassembly B       1
..2    C     Component C         2
```

**Summarized BOM.** Lists each component once with the **total** quantity required across the whole structure (e.g., C: 4 per unit of X), losing the hierarchy. Useful for purchasing and costing but not for MRP netting.

**Single-level where-used.** The reverse of a BOM: for a given component, list the immediate parents that use it. **Indented where-used** walks upward to end items. Where-used is critical for engineering change impact analysis and for tracing a defective component lot to affected finished goods.

### 8. Lead-Time Offsetting Along the Tree

Levels do not only order the calculation; they carry timing. Each parent's planned order **release** date is offset back from its **due** date by its lead time. The component's gross requirement is dated at the parent's release date.

$$\text{Release}_p = \text{Due}_p - LT_p$$



$$\text{Due}_c = \text{Release}_p$$

**Cumulative lead time** is the longest path from the end item down to a raw material, summing lead times along the path:

$$CLT(\text{end item}) = \max_{\text{paths}} \sum_{i \in \text{path}} LT_i$$

This is the **critical path** through the tree: the minimum time needed to build the product from scratch when no inventory exists.

**Example.** Suppose $LT_X = 1$ week, $LT_A = 2$, $LT_B = 1$, $LT_C = 3$ (purchased).

| Path | Cumulative lead time |
| --- | --- |
| X → A → C | $1 + 2 + 3 = 6$ weeks |
| X → B → C | $1 + 1 + 3 = 5$ weeks |

$CLT(X) = 6$ weeks. The path X → A → C is the critical path; a delay on A or C directly delays X.

### 9. MRP Netting Sequence Using Levels

```mermaid
flowchart TD
    S["Start: MPS gross requirements for Level 0 items"] --> L0["Process all Level 0 items: net, lot-size, offset"]
    L0 --> R0["Planned order releases at L0 explode into gross requirements at L1"]
    R0 --> L1["Process all Level 1 items (by LLC): net against on-hand and scheduled receipts"]
    L1 --> R1["Planned order releases at L1 explode into gross requirements at L2+"]
    R1 --> Ln["Continue level by level down to the maximum LLC"]
    Ln --> E["End: all planned orders generated"]
```

The **level-by-level netting loop** for each item at level $k$:

1. Accumulate gross requirements from all parents' planned order releases (plus independent demand).
2. Compute net requirements: $NR(t) = GR(t) - PAB(t-1) - SR(t) + SS$ when positive, where $PAB$ is projected available balance, $SR$ scheduled receipts, and $SS$ safety stock.
3. Apply the lot-sizing rule to form planned order receipts.
4. Offset by lead time to obtain planned order releases.
5. Explode the releases to the item's components.

Because items are processed strictly in ascending LLC order, step 1 is complete before step 2 begins for every item.

### 10. Structure Design Considerations

**Modular (planning) bills.** Where many end-item variants exist, a **planning BOM** or **modular BOM** groups options into modules. A "super bill" or "percentage bill" plans the mix of options by percentage, keeping the structure shallow at the top and reducing forecast error.

**Phantom items.** A **phantom (blow-through) assembly** is a subassembly that is built and consumed immediately, never stocked. MRP explodes *through* it: its components are treated as direct components of its parent, and it takes zero lead time. Phantoms therefore **do not consume a level for planning purposes** in the netting sequence (system behavior varies by ERP; verify handling of LLC for phantoms in your platform's documentation).

**Flat vs. deep structures.**

| Aspect | Flat (few levels) | Deep (many levels) |
| --- | --- | --- |
| Cumulative lead time | Shorter | Longer |
| Planning overhead | Lower | Higher (more netting passes) |
| Inventory visibility | Coarser | Finer (intermediate stock tracked) |
| Flexibility | Less modularity | More reuse of subassemblies |

Practitioners generally aim for the fewest levels that still reflect real stocking points and real production routings; every additional level adds lead time, transaction volume, and an inventory-record-accuracy burden.

**Stocking points and decoupling.** Levels should correspond to points where inventory is genuinely held, counted, or transacted. Levels that exist only for engineering documentation but are never stocked are candidates for phantom treatment.

### 11. Data Model Representation

A typical relational representation stores the BOM as an edge table and the LLC as an item attribute:

```sql
CREATE TABLE item (
    item_id      VARCHAR(30) PRIMARY KEY,
    description  VARCHAR(200),
    make_buy     CHAR(1),          -- 'M' make, 'B' buy
    lead_time_d  INT,
    low_level_code INT DEFAULT 0
);

CREATE TABLE bom_line (
    parent_id     VARCHAR(30) REFERENCES item(item_id),
    component_id  VARCHAR(30) REFERENCES item(item_id),
    qty_per       NUMERIC(12,4) NOT NULL,
    eff_from      DATE,
    eff_to        DATE,
    scrap_pct     NUMERIC(5,2) DEFAULT 0,
    PRIMARY KEY (parent_id, component_id, eff_from)
);
```

**Multi-level explosion with a recursive CTE:**

```sql
WITH RECURSIVE explosion AS (
    -- Anchor: direct components of the end item
    SELECT parent_id, component_id, qty_per, 1 AS lvl,
           qty_per AS extended_qty
    FROM bom_line
    WHERE parent_id = 'X'

    UNION ALL

    -- Recursive step: components of components
    SELECT b.parent_id, b.component_id, b.qty_per, e.lvl + 1,
           e.extended_qty * b.qty_per
    FROM bom_line b
    JOIN explosion e ON b.parent_id = e.component_id
)
SELECT component_id, MAX(lvl) AS low_level_code,
       SUM(extended_qty) AS total_qty_per_end_item
FROM explosion
GROUP BY component_id
ORDER BY low_level_code, component_id;
```

**Output (for the earlier product X)**

```plaintext
component_id | low_level_code | total_qty_per_end_item
-------------+----------------+------------------------
A            | 1              | 2
B            | 1              | 1
C            | 2              | 4
```

Note the `MAX(lvl)` for the LLC and `SUM(extended_qty)` for the summarized quantity, reproducing both concepts from a single query. This computes LLC relative to one end item; a database-wide LLC requires running the traversal from every end item and taking the global maximum per component.

### 12. Effectivity, Scrap, and Yield in the Tree

Real product structures are time- and quality-aware:

- **Effectivity dates or serial-number ranges** determine which BOM version is valid at a given point, so the tree is not static. LLC computations should consider all effective structures (behavior depends on ERP configuration).
- **Scrap/shrinkage factors** inflate component requirements at each level. With scrap rate $s$ (fraction lost), the gross quantity needed is:

$$Q_{\text{gross}} = \frac{Q_{c|p}}{1 - s}$$

- **Yield** compounds down the tree: if each of $n$ levels has yield $y_k$, the cumulative yield is $\prod_{k=1}^{n} y_k$, so deep structures amplify material overage.

**Example.** If component C has a usage quantity of 2 and a 10% scrap rate: $2 / (1 - 0.10) \approx 2.22$ units required per parent.

### 13. Common Pitfalls and Validation

- **Circular references**: A contains B contains A. Reject at BOM entry via cycle detection.
- **Stale LLCs**: After BOM edits, LLC not recomputed, causing premature netting and incorrect planned orders.
- **Orphan components**: Items with no parent and no independent demand appear in the item master but never in any plan.
- **Zero or negative quantities**: Invalid usage quantities corrupt explosion totals.
- **Unit-of-measure mismatches** between BOM line and item stocking unit: multiplies errors down the tree.
- **Over-deep structures**: Excess levels inflate cumulative lead time and planning runtime.
- **Inconsistent duplicates**: The same component recorded with conflicting quantities under the same parent.

**Validation checklist**

1. Acyclic: topological sort succeeds.
2. Every leaf is a purchased item or raw material (or explicitly flagged as a make item with no BOM, which is a data warning).
3. All quantities strictly positive with valid units of measure.
4. LLC equals the recomputed longest path for every item.
5. Every end item has at least one component, unless it is a purchased resale item.

### 14. Practical Scenario

**Scenario.** A furniture manufacturer produces a Desk (end item) and a Bookshelf (end item), both using the same Drawer Slide kit and Screw Pack.

```plaintext
Desk (L0)                         Bookshelf (L0)
 ├── Top Panel x1 (L1)             ├── Side Panel x2 (L1)
 ├── Leg Assembly x4 (L1)          ├── Shelf x4 (L1)
 │    └── Screw Pack x1 (L2)       └── Screw Pack x2 (L1)
 └── Drawer Unit x1 (L1)
      ├── Drawer Slide x2 (L2)
      └── Screw Pack x1 (L2)
```

Screw Pack appears at level 1 (under Bookshelf) and level 2 (under Leg Assembly and Drawer Unit). Its **LLC is 2**. If the system assigned LLC 1, MRP would net Screw Pack immediately after Level 0 and miss the Desk's requirements (which only materialize once Leg Assembly and Drawer Unit are planned at level 1), resulting in an understated purchase plan.

**Conclusion.** Correct level assignment is not cosmetic. It guarantees the completeness of dependent-demand aggregation, which is the property that makes the MRP netting sequence valid.

**Key Points**

- The product structure tree encodes parent-component relationships and usage quantities.
- Structural levels describe position in a path; the low-level code is the maximum depth per item and drives net-change sequencing.
- Explosion multiplies quantities along paths and sums across paths; cumulative lead time is the longest path.
- LLCs, cycle checks, and effectivity handling must be maintained as the BOM evolves.
- Phantoms, planning bills, and flat structures reduce planning burden and lead time.

**Related Topics**

- Single-Level vs. Multi-Level BOMs
- Where-Used and Implosion Reports
- Phantom Bills and Blow-Through Logic
- Modular, Planning, and Super Bills
- BOM Effectivity, Revisions, and Engineering Change Control
- Low-Level Code Recalculation and Net-Change MRP
- Lead-Time Offsetting and Cumulative Lead Time
- Lot-Sizing Techniques Across Levels
- Costed BOM and Cost Rollups
- Configurable Products and Variant BOMs