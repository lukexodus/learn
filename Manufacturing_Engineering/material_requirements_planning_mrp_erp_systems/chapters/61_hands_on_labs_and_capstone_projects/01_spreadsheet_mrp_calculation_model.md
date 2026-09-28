## Spreadsheet MRP Calculation Model


### Purpose and Scope

A spreadsheet MRP (Material Requirements Planning) calculation model is a self-contained, formula-driven implementation of the MRP explosion logic — gross-to-net requirements calculation, lot sizing, and time-phasing — built in a tool such as Excel or Google Sheets rather than a dedicated ERP module. It serves three practical purposes: (1) a teaching artifact that makes the mechanics of MRP fully transparent and auditable, (2) a low-cost planning tool for small manufacturers or job shops without ERP budgets, and (3) a validation harness used to sanity-check the output of a production ERP system by reproducing its logic independently.

The model is bounded to single-level or multi-level (indented) bill of materials (BOM) explosion, inventory netting, lead-time offsetting, and lot-sizing rule application. It does not attempt capacity-constrained scheduling (that is the domain of capacity requirements planning, CRP, or finite scheduling tools) — the spreadsheet model is, by construction, an infinite-capacity planning tool.

### Core Data Structure

A working spreadsheet MRP model requires four linked tables, typically as separate sheets or named ranges within one workbook.

**Item Master**

| Field | Description |
| --- | --- |
| Item ID | Unique part number |
| Description | Item name |
| Item Type | Make / Buy |
| Lead Time (periods) | Fixed or planned lead time |
| Lot Sizing Rule | Lot-for-Lot (L4L), Fixed Order Quantity (FOQ), Economic Order Quantity (EOQ), Period Order Quantity (POQ) |
| Lot Size / Multiple | Order quantity or rounding multiple |
| Safety Stock | Buffer quantity held below net requirements |
| On-Hand Quantity | Current inventory balance |
| Scheduled Receipts | Open orders already in the pipeline, by due period |

**Bill of Materials (BOM)**

| Field | Description |
| --- | --- |
| Parent Item ID | The assembly consuming the component |
| Component Item ID | The child item |
| Quantity Per | Units of component consumed per unit of parent |
| Level | BOM level for low-level-code sequencing |

**Master Production Schedule (MPS)**

Time-phased independent demand (customer orders and/or forecast) for top-level (Level 0) items, laid out across a planning horizon of discrete periods (weeks are standard).

**MRP Grid (per item, one row-block per time bucket)**

This is the calculation engine itself.

### The MRP Logic Table

For each item, across each time period, the model computes six rows in sequence:

| Row | Formula Logic |
| --- | --- |
| Gross Requirements (GR) | From MPS (Level 0) or from Planned Order Releases of parent items exploded through the BOM quantity-per |
| Scheduled Receipts (SR) | Open orders due in that period (input, not calculated) |
| Projected On-Hand (POH) | $POH_t = POH_{t-1} + SR_t - GR_t$ |
| Net Requirements (NR) | $NR_t = \max(0,\ (SS + GR_t) - (POH_{t-1} + SR_t))$ |
| Planned Order Receipt (POR) | NR adjusted upward to the nearest valid lot size per the lot-sizing rule |
| Planned Order Release (POL) | $POL_t = POR_{t + LT}$, i.e., POR shifted backward by the item's lead time |

The **low-level code (LLC)** of each item — the lowest level at which that item appears anywhere in any BOM — determines the row processing order. Items must be netted in ascending LLC order (Level 0 first) so that a component's Gross Requirements, which depend on the parent's Planned Order Releases, are always calculated after the parent.

### Spreadsheet Implementation Pattern

**Layout convention:** rows = calculation type (GR, SR, POH, NR, POR, POL); columns = time buckets (Period 1 through Period N); one block per item, stacked vertically or on separate tabs, ordered by low-level code.

**Core formulas** (assuming row 3 = GR, row 4 = SR, row 5 = POH, row 6 = NR, row 7 = POR, row 8 = POL; columns C onward = periods; column B = on-hand/safety stock inputs):



```
POH (row 5, period t):
=B5 + C4 - C3          ' for period 1: prior POH = on-hand
=D5_prev + D4 - D3      ' for period t>1: prior period's POH + this period's SR - GR

NR (row 6, period t):
=MAX(0, (SafetyStock + C3) - (PriorPOH + C4))

POR (row 7, period t), Lot-for-Lot:
=C6

POR (row 7, period t), Fixed Order Quantity:
=IF(C6=0, 0, CEILING(C6, LotSize))

POL (row 8, period t):
=OFFSET(C7, 0, LeadTime)   ' pulls POR from LeadTime periods later, shifted into this period
```

**Component GR via SUMPRODUCT:** a component's Gross Requirements in period $t$ is the sum, across all parent items using that component, of the parent's Planned Order Release in period $t$ multiplied by the BOM quantity-per:



```
=SUMPRODUCT((BOM_ComponentID=ThisItemID) * BOM_QtyPer * INDEX(ParentPOL_Range, MATCH(BOM_ParentID, ParentID_Range, 0), MatchingPeriodColumn))
```

In practice this is often simplified using helper columns per parent-component pair rather than one monolithic array formula, since nested INDEX/MATCH across dynamic period columns becomes fragile to maintain.

**Circular reference risk:** because POH in period $t$ depends on POH in period $t-1$, and NR depends on POH, a naive left-to-right formula chain is safe (no circularity) as long as period columns strictly reference only prior columns. The common implementation error is referencing the current period's POH before NR is resolved for the same period — this must be sequenced GR → SR → POH(using prior POH) → NR → POR → POL, left to right, never right to left.

### Lot-Sizing Rule Implementation

**Lot-for-Lot (L4L):** `POR = NR`. No formula complexity; minimizes inventory, maximizes order frequency.

**Fixed Order Quantity (FOQ):** `POR = CEILING(NR, FixedLotSize)` when `NR > 0`, else 0.

**Period Order Quantity (POQ):** groups net requirements across a fixed number of future periods into a single order, computed via a rolling-sum lookahead formula:



```
=IF(C6=0, 0, SUM(C6:INDEX($C6:$Z6, MATCH(1,1,0)... ))  ' simplified: sum NR over the POQ period-count window
```

POQ is the hardest rule to implement robustly in a flat spreadsheet because it requires variable-width lookahead windows; it is commonly implemented with a helper "period grouping" row computed manually or via VBA/Apps Script rather than pure formulas.

**Economic Order Quantity (EOQ):** computed once (static) from the classic formula

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ = annual demand, $S$ = setup/order cost, $H$ = annual holding cost per unit — then applied as a fixed lot multiple, structurally identical to FOQ in the grid.

### Worked Example

**Item A** (Level 0, MPS-driven): Lead Time = 2 weeks, Lot-for-Lot, On-hand = 20, Safety Stock = 0.

| Period | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Gross Req. | 0 | 0 | 50 | 0 |
| Sched. Receipts | 0 | 0 | 0 | 0 |
| Proj. On-Hand | 20 | 20 | -30→0* | 0 |
| Net Req. | 0 | 0 | 30 | 0 |
| Planned Order Receipt | 0 | 0 | 30 | 0 |
| Planned Order Release | 0 | 30 | 0 | 0 |

*Projected On-Hand is floored at the post-order level once the Planned Order Receipt covers the shortfall; the raw pre-order balance (-30) is the trigger for Net Requirements, not the displayed carry-forward value.

**Item B** (component of A, Level 1): Quantity Per = 3, Lead Time = 1 week, FOQ = 100.

Item B's Gross Requirement in Period 2 = Item A's Planned Order Release in Period 2 (30) × Quantity Per (3) = 90 units.

| Period | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Gross Req. | 0 | 90 | 0 | 0 |
| Proj. On-Hand (start 0) | 0 | 10* | 10 | 10 |
| Net Req. | 0 | 90 | 0 | 0 |
| Planned Order Receipt | 0 | 100 | 0 | 0 |
| Planned Order Release | 100 | 0 | 0 | 0 |

*FOQ rounds the 90-unit net requirement up to the 100-unit fixed lot, leaving 10 units of residual on-hand inventory carried forward.

This example demonstrates BOM explosion (A's release drives B's gross requirement), lead-time offsetting (B's release is 1 period before its receipt), and lot-size rounding (FOQ leaves excess inventory that L4L would not).

### Structural Diagram

```mermaid
flowchart TD
    MPS["Master Production Schedule (svg_diagram)"] --> GR0["Level 0 Gross Requirements"]
    GR0 --> NET0["Netting: POH, Safety Stock"]
    NET0 --> POR0["Planned Order Receipt (lot-sized)"]
    POR0 --> POL0["Planned Order Release (lead-time offset)"]
    POL0 -->|"BOM explosion x Qty Per"| GR1["Level 1 Component Gross Requirements"]
    GR1 --> NET1["Netting: POH, Safety Stock"]
    NET1 --> POR1["Planned Order Receipt"]
    POR1 --> POL1["Planned Order Release"]
    POL1 -->|"BOM explosion"| GR2["Level 2 Gross Requirements"]
```

### Validation and Common Errors

**Key Points**

- **Low-level code errors**: if an item appears at multiple BOM levels (e.g., a fastener used both directly in a top assembly and inside a sub-assembly), it must be processed at its *lowest* level only, once, with all gross requirements from every parent consolidated first. Processing it twice, or at the wrong level, double-counts or under-counts demand.
- **Negative on-hand leakage**: a formula bug that lets Projected On-Hand carry a negative balance forward (instead of the post-order-receipt balance) silently inflates all downstream Net Requirements.
- **Off-by-one lead time offset**: `OFFSET` or `INDEX/MATCH` formulas that shift by the wrong number of columns produce Planned Order Releases in the wrong period — this is the single most common spreadsheet MRP defect and should be checked against a manual trace on at least one item.
- **Scheduled Receipts not decremented**: once a scheduled receipt period has passed, failing to zero it out in subsequent re-plans causes phantom supply.
- [Inference] For spreadsheet-based models beyond roughly 3–4 BOM levels or a few hundred SKUs, formula recalculation time and audit complexity typically make a database-backed or dedicated MRP tool preferable; this threshold varies by spreadsheet engine and hardware.

### Extending the Model

- **Pegging**: adding a "traced to parent order" column enables full pegging (identifying which specific parent demand generated a given component requirement), useful for expediting.
- **Exception messages**: conditional formatting or a helper column flagging orders that fall inside the lead time fence (i.e., a Planned Order Release due in the past or current period) surfaces "release now" or "expedite" exceptions automatically.
- **What-if scenarios**: duplicating the MPS input tab allows side-by-side comparison of alternate demand scenarios without altering the base model.
- **Automation**: VBA (Excel) or Apps Script (Google Sheets) can encapsulate the POQ lookahead and multi-level explosion loop, replacing fragile array formulas with a proper iterative netting routine that mirrors how production MRP engines execute the low-level-code pass.

**Next Steps**

- Multi-Level BOM Explosion Logic and Low-Level Coding
- Lot-Sizing Rule Comparison (L4L, EOQ, FOQ, POQ) — Cost Trade-offs
- Capacity Requirements Planning (CRP) as the Infinite-Capacity Assumption's Complement
- Pegging and Exception Message Design
- Building the Same Model in a Relational Database (Normalized MRP Schema)
- Safety Stock and Safety Lead Time Policy Design