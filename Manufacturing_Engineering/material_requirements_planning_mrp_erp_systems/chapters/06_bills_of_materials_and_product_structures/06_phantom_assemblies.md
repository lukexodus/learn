## Phantom Assemblies


A **phantom assembly** (also called a **phantom bill**, **blow-through item**, or **transient subassembly**) is a subassembly that physically comes into existence during production but is consumed almost immediately by the next-higher assembly, so it is never stocked, never separately planned, and never separately ordered. In the BOM it is retained as a structural node, because engineers, cost accountants, and shop-floor documentation need to see it, but MRP **"blows through"** it: the phantom's components are treated as if they were direct components of the phantom's parent. The phantom has no lead time of its own, no planned orders, no lot sizing, and no inventory record that MRP nets against (subject to the exceptions in Section 9).

### 1. Core Concepts and Terminology

**Key Points**

- **Phantom assembly**: a make item flagged so that MRP explodes through it without generating planned or firm orders for the phantom itself.
- **Blow-through (explode-through)**: MRP logic that replaces the phantom with its components in the parent's requirements calculation.
- **Special procurement type / item type**: the master-data setting that flags an item as a phantom (for example, a "phantom" special procurement key or a "phantom/blow-through" supply type; terminology varies by ERP).
- **Transient subassembly**: a subassembly that exists only momentarily between two consecutive operations (for example, a sub-weldment that is welded into the frame within the same shift).
- **Parent**: the assembly that consumes the phantom.
- **Regular (stocked) subassembly**: a subassembly that is planned, produced under its own order, stocked, and issued to the parent. Contrast with a phantom.
- **Phantom lead time**: effectively zero for planning purposes; the phantom does not contribute to cumulative lead time as its own step.
- **Engineering / configuration grouping**: use of a phantom to group components logically (for example, a common hardware kit or a modular option) without creating a stocking point.
- **Non-stock indicator**: an attribute stating that the item never carries on-hand balance (typically implied by the phantom flag).

### 2. Why Phantoms Exist

Phantoms solve several distinct problems:

| Purpose | Explanation |
| --- | --- |
| **Model transient builds** | A subassembly is built and consumed in one continuous process; creating separate work orders, receipts, and issues would add pure transaction overhead. |
| **Simplify BOM maintenance** | A common group of components used in many parents can be defined once (as a phantom) and referenced everywhere; changing the group updates every parent. |
| **Group components logically** | Engineering can preserve a functional or modular grouping in the BOM without imposing a stocking point. |
| **Reduce lead time and planning noise** | Removing a level of planning eliminates a lead-time offset and an entire layer of planned orders. |
| **Reduce transactions** | No receipt into stock and no issue out of stock for the phantom. |
| **Support options and kits** | Option bundles can be modeled as phantoms so the configurator or planning BOM deals with one line per option. |
| **Cost visibility** | Costing can still roll costs through the phantom level even though inventory does not. |

### 3. Phantom vs. Stocked Subassembly

| Dimension | Phantom Assembly | Stocked Subassembly |
| --- | --- | --- |
| Separate planned orders | No | Yes |
| Separate work order / production order | No (components issued to the parent's order) | Yes |
| Inventory balance | Normally none | Maintained |
| Lead time in planning | Zero (blown through) | Own lead time offsets the parent |
| Lot sizing | Not applied to the phantom | Applied per item planning parameters |
| Safety stock | Not applicable | Possible |
| Netting against on-hand | No (by default) | Yes |
| Appears in MRP output | Not as an item with orders | As an item with planned orders |
| Appears in BOM explosion display | Yes (structural node) | Yes |
| Cost roll-up | Yes (component costs pass through) | Yes |
| Typical use | Transient or grouped builds | Buffered, shared, or independently demanded builds |

```mermaid
flowchart TD
    subgraph Stocked["Stocked Subassembly: two planning levels"]
        P1["Parent P"] --> S1["Subassembly S (planned, stocked, lead time 2 wk)"]
        S1 --> C1["Component C1"]
        S1 --> C2["Component C2"]
    end
    subgraph Phantom["Phantom Subassembly: one planning level"]
        P2["Parent P"] --> PH["Phantom S (blow-through, no orders)"]
        PH -.->|"MRP treats as direct"| C3["Component C1"]
        PH -.->|"MRP treats as direct"| C4["Component C2"]
    end
```

In the phantom case, MRP behaves as if C1 and C2 hung directly under P, while the BOM display still shows S for engineering and costing.

### 4. MRP Blow-Through Logic

When MRP encounters a phantom during explosion, it does **not** net or plan the phantom. Instead, it multiplies the phantom's usage quantity by each of its component quantities and adds the result to the parent's direct component requirements. The phantom's requirements are dated at the **parent's** required date, not offset by a phantom lead time.

**Effective quantity relationship.** For a component $c$ under phantom $h$ under parent $p$:

$$Q^{\text{eff}}_{c|p} = Q_{h|p} \times Q_{c|h}$$

**Effective dating:**

$$\text{Due}_c = \text{Release}_p \qquad (\text{no additional offset for } h)$$

If the phantom has multiple parents or the component also appears directly under the parent, the requirements are summed:

$$GR_c(t) = \sum_{p} \left[ Q_{c|p} + \sum_{h \in \text{Phantoms}(p)} Q_{h|p} \, Q_{c|h} \right] \times PlannedOrderRelease_p(t)$$

**Worked example.** Product P uses 2 units of phantom H. H is built from 3 units of component C1 and 4 units of component C2. P also uses 1 unit of C1 directly. A planned order release of 50 units of P is due in week 5.

| Component | Direct qty per P | Via phantom H | Effective qty per P | Gross requirement (50 P) |
| --- | --- | --- | --- | --- |
| C1 | 1 | $2 \times 3 = 6$ | 7 | $50 \times 7 = 350$ |
| C2 | 0 | $2 \times 4 = 8$ | 8 | $50 \times 8 = 400$ |

Both requirements are dated in week 5 (P's release date). If H were stocked with a two-week lead time, C1 and C2 would instead be required in week 3, and H itself would appear as a planned order.

### 5. Effect on Levels and Low-Level Codes

Phantoms alter how MRP levels behave:

- The phantom is **transparent** to netting order. Components beneath a phantom are treated as if one level higher when assigning the effective level used by MRP (implementation varies by ERP; some systems compute the low-level code on the exploded structure, others retain the phantom's structural level for display only).
- The phantom itself is **not processed** as a netting step, so it contributes no planning level.
- Cumulative lead time excludes the phantom's own lead time.

Recall the low-level code definition:

$$LLC(i) = \max_{p \in Parents(i)} \left( LLC(p) + 1 \right)$$

With phantom blow-through applied, an equivalent effective form treats the phantom's children as children of the phantom's parent:

$$LLC^{\text{eff}}(c) = \max_{p \in EffParents(c)} \left( LLC^{\text{eff}}(p) + 1 \right)$$

where $EffParents(c)$ replaces each phantom parent with that phantom's own parents (recursively). **Verify how your ERP computes LLC for phantoms**, since some platforms store the structural level and rely on blow-through at explosion time.

**Example.**

```plaintext
Structural view              Effective MRP view
P (L0)                       P (L0)
 ├── H (phantom, L1)          ├── C1 (L1)
 │    ├── C1 (L2)             ├── C2 (L1)
 │    └── C2 (L2)             └── ... (other direct components)
 └── D (L1)
```

Structurally C1 sits at level 2; in the effective view it behaves as level 1, and no netting step or lead time is inserted for H.

### 6. Explosion Algorithm with Phantom Handling

```python
def explode(bom, item, qty, is_phantom, out=None, mult=1):
    """
    Explode 'item' for 'qty' units, blowing through phantoms.
    Returns dict of non-phantom component requirements.
    bom: parent -> list of (component, qty_per)
    is_phantom: set of phantom item ids
    """
    if out is None:
        out = {}
    for comp, qty_per in bom.get(item, []):
        ext = qty * qty_per
        if comp in is_phantom:
            # Blow through: recurse without emitting the phantom
            explode(bom, comp, ext, is_phantom, out)
        else:
            out[comp] = out.get(comp, 0) + ext
    return out

bom = {
    "P":  [("H", 2), ("C1", 1), ("D", 1)],
    "H":  [("C1", 3), ("C2", 4)],
    "D":  [],
    "C1": [], "C2": [],
}
phantoms = {"H"}

print(explode(bom, "P", 50, phantoms))
```

**Output**

```plaintext
{'C1': 350, 'C2': 400, 'D': 50}
```

The output matches the manual calculation in Section 4: 350 units of C1 (50 direct plus 300 via the phantom), 400 units of C2, and 50 units of D. The phantom H does not appear in the result.

**Recursive SQL with blow-through (illustrative)**

```sql
WITH RECURSIVE explosion AS (
    SELECT b.parent_id, b.component_id, b.qty_per AS ext_qty,
           i.phantom_flag
    FROM bom_line b
    JOIN item i ON i.item_id = b.component_id
    WHERE b.parent_id = 'P'

    UNION ALL

    SELECT b.parent_id, b.component_id, e.ext_qty * b.qty_per,
           i.phantom_flag
    FROM explosion e
    JOIN bom_line b ON b.parent_id = e.component_id
    JOIN item i ON i.item_id = b.component_id
    WHERE e.phantom_flag = TRUE          -- continue only through phantoms
)
SELECT component_id, SUM(ext_qty) AS total_qty
FROM explosion
WHERE phantom_flag = FALSE               -- emit only real components
GROUP BY component_id;
```

The recursion continues only when the current component is a phantom, so real (stocked) subassemblies are emitted as requirements and then exploded on their own planning level by MRP.

### 7. Costing and Inventory Treatment

**Costing.** Although the phantom carries no inventory, cost roll-up still passes through it. The phantom's cost is the sum of its components' extended costs (and any associated labor or overhead assigned to a phantom routing, where the ERP supports it).

$$Cost(h) = \sum_{c \in Components(h)} Q_{c|h} \times Cost(c)$$



$$Cost(p) \mathrel{+}= Q_{h|p} \times Cost(h)$$

**Inventory and transactions.**

- No receipt of the phantom into inventory and no issue of the phantom from inventory.
- Components of the phantom are **issued (or backflushed) directly to the parent's work order**.
- Component reservations and material availability checks on the parent's order reflect the exploded phantom components.

**Work-order explosion.** When a production order for the parent is created, the order's component list either (a) displays the phantom's components flattened directly onto the parent order, or (b) preserves the phantom as a non-issuable header line with its components indented beneath it. Both approaches issue only the physical components (behavior varies by ERP).

### 8. Routing, Operations, and Capacity

Phantom builds still consume labor and machine time in practice, so the routing treatment matters:

- **Operations belong to the parent's routing.** The work required to assemble the phantom is typically modeled as operations on the parent's routing, with components assigned to the appropriate operation.
- **Lead time and capacity** are calculated from the parent's routing, so the phantom's work is captured indirectly.
- If the phantom has its own routing, some ERP systems merge the phantom's operations into the parent's routing during order creation, while others ignore the phantom routing (verify platform behavior).

**Example.** A door assembly D contains a phantom hinge kit K (hinges plus screws).

```plaintext
Routing for D
Op 10  Cut and drill door blank
Op 20  Install hinge kit K       -- components of K assigned here (hinges, screws)
Op 30  Paint and inspect
```

The hinges and screws are issued at Operation 20, so material timing and backflush points remain precise even though K never becomes an inventory item.

### 9. Special Cases and Configuration Options

**Phantoms with independent demand.** If a phantom subassembly is also sold or used as a service part, it must be treated as a real item for that demand. Many ERP systems allow a phantom flag that applies only when the item is exploded as a component; when the item receives independent demand (a direct sales order or a service order), it is planned as a regular stocked item (a "planning-time-only" phantom behavior). Verify this switch in your system to avoid planned orders that are never generated.

**Phantom with on-hand stock.** If stock of a phantom item accidentally exists (for example, a leftover from a cancelled build), two behaviors are common:

1. The system ignores the balance during blow-through, leaving stranded inventory.
2. The system nets the on-hand against the requirement before blowing through the remainder (configurable in some systems).

Companies typically resolve this by scrapping or disassembling stray phantom stock; policy depends on the platform.

**Nested phantoms.** A phantom can contain another phantom. MRP blows through every consecutive phantom level until it reaches a non-phantom component. The quantity multipliers compound:

$$Q^{\text{eff}}_{c|p} = Q_{h_1|p} \times Q_{h_2|h_1} \times \cdots \times Q_{c|h_n}$$

**Phantom in the eBOM/mBOM context.** Phantoms are a **manufacturing BOM** construct. The engineering BOM normally does not contain them; the eBOM-to-mBOM transformation introduces them when manufacturing engineering determines a build grouping does not warrant a stocking point.

**Phantoms and alternates.** An alternate BOM for the phantom changes the components blown through. The alternate selection rules (by plant, date, or lot size) apply to the phantom in the same way they apply to a regular subassembly.

**Phantoms and effectivity.** Effectivity dates on the phantom's own BOM apply during explosion; a phantom BOM that is not yet effective or is expired may cause explosion errors (missing components) if not maintained.

**Phantoms in modular/planning BOMs.** Planning bills often use phantom-like constructs: a module is exploded for forecast consumption without being built as an item. Distinguish these from true manufacturing phantoms; a planning-bill module may be non-buildable, whereas a phantom assembly is physically built.

### 10. Decision Framework: Phantom or Stocked?

Use a structured set of questions when deciding whether a subassembly should be a phantom:

| Question | If Yes | If No |
| --- | --- | --- |
| Is the subassembly consumed immediately (same shift, same line) after being built? | Phantom candidate | Lean stocked |
| Is it ever stocked, counted, or moved to another location? | Stocked | Phantom candidate |
| Is it sold or ordered independently (spare part, direct sale)? | Stocked (or dual-mode) | Phantom candidate |
| Is it purchased or built by a separate supplier or work center with a separate order? | Stocked | Phantom candidate |
| Does it require its own quality inspection, serialization, or lot traceability record? | Stocked | Phantom candidate |
| Is it produced in batches larger than the immediate parent's need (lot sizing benefits)? | Stocked | Phantom candidate |
| Does it need its own lead-time buffer or safety stock? | Stocked | Phantom candidate |
| Is it used only to group components for BOM maintenance convenience? | Phantom | Stocked |

```mermaid
flowchart TD
    Q1{"Built and consumed immediately, no stocking?"} -->|No| STK["Model as stocked subassembly"]
    Q1 -->|Yes| Q2{"Independent demand, serialization, or separate inspection?"}
    Q2 -->|Yes| STK
    Q2 -->|No| Q3{"Separate work order or separate supplier needed?"}
    Q3 -->|Yes| STK
    Q3 -->|No| PHA["Model as phantom (blow-through)"]
```

### 11. Practical Scenario: Kitchen Cabinet Manufacturer

**Situation.** A cabinet maker assembles a base cabinet (BC-100) from a carcass, two doors, and a hardware kit. The hardware kit (HK-10) contains 4 hinges, 12 screws, and 2 handles. The kit is assembled by the line operator at the door-mounting station and installed immediately. It is never stocked or sold separately.

**Structure (mBOM).**

```plaintext
Level  Item     Description        Type      Qty/Parent
0      BC-100   Base Cabinet       Make      1
.1     CAR-20   Carcass            Make      1
.1     DOR-30   Door               Make      2
.1     HK-10    Hardware Kit       PHANTOM   1
..2    HNG-01   Hinge              Buy       4
..2    SCR-02   Screw              Buy       12
..2    HDL-03   Handle             Buy       2
```

**MRP result for a planned order release of 200 cabinets in week 8:**

| Requirement | Computation | Quantity | Due |
| --- | --- | --- | --- |
| Carcass CAR-20 | $200 \times 1$ | 200 | Week 8 (offset by its own lead time for its planned orders) |
| Door DOR-30 | $200 \times 2$ | 400 | Week 8 (as gross requirement) |
| Hinge HNG-01 | $200 \times 1 \times 4$ | 800 | Week 8 |
| Screw SCR-02 | $200 \times 1 \times 12$ | 2,400 | Week 8 |
| Handle HDL-03 | $200 \times 1 \times 2$ | 400 | Week 8 |

No planned orders are created for HK-10. Purchasing sees hinge, screw, and handle requirements dated at the cabinet's release date, and the shop-floor order for BC-100 lists the kit's components (hinges, screws, handles) at the door-mounting operation.

**Change management benefit.** When engineering replaces the handle with a new model, only the HK-10 BOM is edited; every cabinet variant that uses HK-10 (base, wall, and corner cabinets) picks up the change automatically at the next MRP run, subject to effectivity.

**Conclusion.** Modeling HK-10 as a phantom removes one planning level, one lead-time offset, and one set of work-order transactions, while preserving a single point of maintenance for the shared hardware group.

### 12. Benefits and Trade-Offs

| Benefit | Trade-Off / Risk |
| --- | --- |
| Fewer planned orders and transactions | No inventory buffer: any shortage of a phantom component stops the parent immediately |
| Shorter planned lead time | No visibility of the phantom as its own WIP or stock position |
| Simplified BOM maintenance for shared groupings | Misuse can hide genuine stocking points, causing hidden inventory and untracked WIP |
| Accurate cost roll-up without inventory overhead | Costing granularity for the phantom's labor may be lost if routing is not merged |
| Reduced MRP processing load | Independent demand for the phantom requires special handling |
| Logical grouping preserved for engineering and documentation | Reports that list "all subassemblies" may omit phantoms unless configured to show them |

### 13. Common Pitfalls

- **Stocking a phantom by accident**: receiving or producing a phantom item into inventory, creating stranded balances that MRP ignores.
- **Flagging a real stocking point as a phantom**, which removes planning buffers, hides WIP, and forces every parent order to wait for all sub-components at once.
- **Applying lot sizing expectations to phantoms**: because the phantom has no orders, lot-size rules have no effect on it; the parent's lot size drives component quantities.
- **Forgetting independent demand**: spare-part orders for a phantom item generate no supply plan unless the system supports dual behavior.
- **Ignoring phantom routing time**: labor and machine time for building the phantom is omitted from capacity planning if not merged into the parent's routing.
- **Circular structures** involving phantoms: a phantom that (indirectly) contains its own parent breaks blow-through recursion. Cycle checks must include phantom levels.
- **Inconsistent phantom flags across plants**: the same item is a phantom in one plant and stocked in another without the intent being documented.
- **Overly deep phantom nesting**: numerous nested phantoms make the BOM difficult to read and troubleshoot even though MRP handles them mechanically.
- **Unrecorded traceability needs**: lot or serial traceability of the phantom's components must still be captured through the parent's genealogy, since the phantom itself has no lot record.
- **Reporting confusion**: pegging and where-used reports may show or hide the phantom depending on configuration, causing analyst mistakes.

**Validation checklist**

1. Every phantom is flagged consistently in the item master and in each plant where it is used.
2. No on-hand balance exists for phantom items (or a documented disposition rule applies).
3. Every phantom has an effective, complete BOM in every plant and date range where its parents are produced.
4. Components of phantoms are assigned to the correct routing operation for issue and backflush.
5. Costing runs include the phantom's component costs (and any assigned labor or overhead) in the parent's roll-up.
6. Phantoms with independent demand (spare parts, direct sales) have a documented planning treatment.
7. The BOM structure passes cycle detection when phantoms are expanded.

**Key Points**

- A phantom assembly is a real but transient subassembly that MRP explodes through, planning its components as if they belonged directly to the phantom's parent.
- Phantoms have no planned orders, no lot sizing, no separate lead time, and normally no inventory record.
- Effective component quantities multiply through phantom levels, and requirement dates align with the parent's release date.
- Costing and structural documentation still pass through the phantom, preserving engineering and cost visibility.
- Use phantoms for transient builds and shared component groupings; use stocked subassemblies where buffering, independent demand, inspection, or separate production is required.
- Verify platform-specific behavior for low-level codes, phantom routings, independent demand, and stray on-hand balances.

**Related Topics**

- Product Structure Trees and Low-Level Codes
- Engineering, Manufacturing, Sales, and Service BOMs
- Modular, Planning, and Super Bills
- Kit BOMs and Pick-to-Order Structures
- Backflushing and Component Issue Strategies
- Routing Operations and Component-to-Operation Assignment
- Lead-Time Offsetting and Cumulative Lead Time
- Cost Roll-Up and Standard Costing
- Alternate BOMs and Effectivity
- Where-Used Reports and Pegging