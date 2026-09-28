## Effectivity Control by Date, Serial Number, and Lot

### Definition and Purpose

Effectivity control is the mechanism by which an MRP/ERP system governs *when* and *for which units* a specific Bill of Materials (BOM) component, routing operation, or engineering change applies. Rather than a BOM being a single static list of components, an effective BOM is time-boxed or unit-boxed: each component record carries a validity window defined by a date range, a serial number range, or a lot/batch identifier.

Effectivity control exists to solve a core manufacturing problem: engineering changes (ECs), component substitutions, and configuration variants do not apply retroactively to the entire production history of an item. A system must know precisely which BOM revision applied to unit #4500 versus unit #4501, or which revision applied to product built before versus after a component obsolescence date.

### Core Concept: The Effective BOM

Every BOM component line in the system carries at least one pair of attributes:

- **Effective From** — the point at which the component becomes valid for use
- **Effective To** — the point at which the component is no longer valid (often defaulted to an open-ended "9999-12-31" or null, meaning "still active")

When MRP explodes a BOM for a given order, it does not simply read "the BOM" — it reads the BOM **as effective on/for** a specific reference point: an order date, a promised ship date, a serial number, or a lot number. This produces what is often called a **point-in-time BOM** or **as-built BOM**.

### The Three Effectivity Modes

#### 1. Date-Based Effectivity

The component's validity is bound to a calendar date range, typically tied to:

- Order entry date
- Planned/actual start date of the production order
- Required ship date

**Example:**

| Component | Effective From | Effective To | Qty per |
| --- | --- | --- | --- |
| Bracket-A (Rev 1) | 2024-01-01 | 2026-06-30 | 2 |
| Bracket-B (Rev 2) | 2026-07-01 | open | 2 |

An order scheduled to start production on 2026-08-01 explodes to Bracket-B automatically; an order dated 2026-05-15 explodes to Bracket-A. No manual BOM selection is required — the system resolves it during MRP explosion or order-entry BOM copy.

Date effectivity is the most common mode because it aligns naturally with engineering change orders (ECOs), which typically specify a "cut-in date."

#### 2. Serial-Number Effectivity

Used heavily in discrete, serialized manufacturing (aerospace, defense, heavy equipment, automotive) where regulatory traceability requires knowing the *exact* configuration of a specific unit, independent of when it was built (units can be built out of strict date sequence due to rework, holds, or parallel lines).

Each BOM component line carries a **From Serial** and **To Serial** (or "and beyond") range tied to the parent item's serial number sequence.

**Example:**

| Component | Effective Serial Range | Qty per |
| --- | --- | --- |
| Pump-A | 1000–1249 | 1 |
| Pump-B (upgraded seal) | 1250–and beyond | 1 |

When a work order is created for serialized unit #1300, the system resolves the applicable BOM line by comparing the unit's assigned serial number against each component's range, not by date. This decouples configuration control from the production calendar entirely — critical when a unit is built late (rework) but must still reflect the serial-defined configuration baseline, e.g., for FAA/AS9100 conformance.

Serial effectivity often requires:

- A serial number **mask/sequence generator** at the parent item level
- Enforcement that serials are assigned and immutable once allocated
- As-built configuration records (a snapshot of the resolved BOM) retained permanently against the serial for warranty and recall traceability

#### 3. Lot-Based Effectivity

Used where the effectivity driver is a **lot or batch**, common in process manufacturing (chemicals, pharma, food) and in discrete manufacturing where components are consumed by lot rather than individually serialized.

Effectivity is tied to the **lot number of the parent item being produced** or to the **incoming lot of a component** (e.g., "Formula B applies starting Lot 20260301-01").

**Example (process industry):**

| Component | Effective Lot Range | Qty per |
| --- | --- | --- |
| Stabilizer-X | Lots up to L2026-089 | 0.5% |
| Stabilizer-Y (reformulated) | Lots L2026-090 and beyond | 0.4% |

Lot effectivity is frequently combined with **lot genealogy** — tracking which input lots went into which output lot — which is a regulatory requirement under FDA 21 CFR Part 11, GMP, and similar frameworks. This differs from serial effectivity in that a lot represents a batch of many units sharing one configuration, not a single traceable unit.

### How the System Resolves Effectivity During MRP

1. MRP explosion begins at the top-level item for a planned or firm order.
2. The system determines the **effectivity reference key** for that order: a date (order due date, start date), a serial number (if the parent is serial-controlled), or a lot number (if lot-controlled).
3. For each BOM component line, the system evaluates: does the reference key fall within [Effective From, Effective To)?
4. Only components satisfying the condition are included in the exploded requirement; superseded or not-yet-effective components are excluded.
5. This resolved, point-in-time component list becomes the **as-planned BOM**, which is later reconciled against the **as-built BOM** (what was actually consumed, captured via backflush or transaction history) for audit and cost variance purposes.

$$\text{Included}(c) = \begin{cases} \text{true} & \text{if } \text{EffFrom}(c) \le k < \text{EffTo}(c) \\ \text{false} & \text{otherwise} \end{cases}$$

where $k$ is the resolved effectivity key (date, serial, or lot) for the order.

### Mermaid Diagram: Effectivity Resolution Flow

```mermaid
flowchart TD
    A["Production/Planned Order Created"] --> B{"Parent Item Control Type?"}
    B -->|Date-controlled| C["Resolve key = Order Start/Due Date"]
    B -->|Serial-controlled| D["Resolve key = Assigned Serial Number"]
    B -->|Lot-controlled| E["Resolve key = Assigned Lot Number"]
    C --> F["Scan BOM Component Lines"]
    D --> F
    E --> F
    F --> G{"Key within Effective From/To range?"}
    G -->|Yes| H["Include Component in Exploded BOM"]
    G -->|No| I["Exclude Component"]
    H --> J["As-Planned BOM Snapshot"]
    I --> J
    J --> K["Order Release / Material Requirements"]
```

### SVG Diagram: Overlapping Date Effectivity Windows (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 220" font-family="Helvetica, Arial, sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Component Effectivity Timeline (svg_diagram)</text>
<line x1="60" y1="190" x2="680" y2="190" stroke="#333" stroke-width="2" />
<text x="60" y="210" font-size="11">2025-01</text>
<text x="260" y="210" font-size="11">2026-01</text>
<text x="460" y="210" font-size="11">2026-07</text>
<text x="640" y="210" font-size="11">2027-01</text>
<rect x="60" y="70" width="400" height="30" fill="#a8d5ba" stroke="#2e7d4f" stroke-width="1" />
<text x="80" y="90" font-size="12">Bracket-A (Rev 1)</text>
<rect x="460" y="70" width="220" height="30" fill="#a8c5e8" stroke="#2e5c9e" stroke-width="1" />
<text x="475" y="90" font-size="12">Bracket-B (Rev 2)</text>
<line x1="460" y1="60" x2="460" y2="190" stroke="#d9534f" stroke-width="2" stroke-dasharray="4,3" />
<text x="465" y="55" font-size="11" fill="#d9534f">Cut-in date: 2026-07-01</text>
<rect x="60" y="120" width="620" height="30" fill="#f5deb3" stroke="#b8860b" stroke-width="1" />
<text x="80" y="140" font-size="12">Housing-01 (unaffected, spans full range)</text>
</svg>

### Effectivity vs. Engineering Change Orders (ECOs)

Effectivity dates/ranges are almost always **set by an ECO**, not entered directly on the BOM line by a planner. The typical workflow:

1. Engineering issues an ECO documenting the change (new part, revised quantity, substitute component).
2. The ECO specifies a **disposition**: immediate cut-in, date-based cut-in, serial-based cut-in ("effective at unit 1250"), or "use up existing stock first" (soft cut-in).
3. Upon ECO approval, the system writes new Effective From/To values on the affected BOM component lines, closing out the prior line's Effective To and opening the new line's Effective From.
4. Open orders already released *may or may not* be affected, depending on system configuration ("mass replace" vs. "new orders only").

### Effectivity and Costing

Because effectivity changes the components consumed, it directly affects **standard cost rolls** and **cost variance analysis**. A cost roll performed *as of* a given date must resolve the same effectivity logic as MRP explosion, or the resulting standard cost will not match what production actually consumes. Most systems require an explicit "cost effective date" parameter on the cost roll utility for this reason.

### Effectivity and Where-Used / Impact Analysis

Effectivity ranges are essential for **where-used** and **impact analysis** queries — e.g., "which open orders, by serial number, still contain the obsolete Pump-A?" This is a standard query pattern:

```mermaid
flowchart LR
    A["Component: Pump-A"] --> B["Where-Used Query"]
    B --> C["Filter: EffTo <= today OR serial < 1250"]
    C --> D["List of Affected Open Orders"]
    D --> E["Engineering Disposition: Rework / Use-as-is / Scrap"]
```

### Handling Overlaps and Gaps

**Key Points**

- **Overlapping ranges** (two component lines both valid for the same key value) are a data integrity error most systems reject at entry time, since MRP explosion would be ambiguous.
- **Gaps** (a key range with no valid component line) are equally dangerous — an order falling in the gap explodes with a missing component, silently understating requirements. Systems typically run a **BOM integrity/effectivity gap report** as a standard audit tool.
- **Soft vs. hard cut-in**: a *hard* cut-in enforces the new component from the effective date regardless of remaining old-component inventory; a *soft* cut-in allows continued consumption of old stock until depleted, with the new component effective only for orders created after stock reaches zero — this typically requires manual monitoring since it isn't purely date-driven. [Inference — soft cut-in implementation details vary significantly by ERP vendor and may require custom logic rather than being a standard system feature.]

### Practical Example: Multi-Mode Effectivity in One BOM

**Example**

Parent item: Industrial Pump Assembly (serial-controlled, serials 5000+)

| Line | Component | Effectivity Type | Range | Qty |
| --- | --- | --- | --- | --- |
| 10 | Housing Casting | Date | 2024-01-01 → open | 1 |
| 20 | Impeller-Std | Serial | 5000 → 5499 | 1 |
| 20 | Impeller-HD | Serial | 5500 → open | 1 |
| 30 | Seal Kit (Lot A) | Lot | Lots ≤ L089 | 1 |
| 30 | Seal Kit (Lot B) | Lot | Lots ≥ L090 | 1 |

This mixes date, serial, and lot effectivity within a single BOM — each line resolves independently against its own reference key type, which most enterprise-grade MRP/ERP systems support natively, though some mid-market systems restrict effectivity mode to one type per parent item. [Unverified — support for mixed effectivity types per BOM varies by ERP platform and version; verify against target system documentation.]

### Data Model Implications

A properly normalized effectivity-enabled BOM table requires, at minimum:

```plaintext
BOM_COMPONENT (
    parent_item_id,
    component_item_id,
    sequence_no,
    qty_per,
    effectivity_type   -- DATE | SERIAL | LOT
    eff_from,           -- date OR serial OR lot, typed per effectivity_type
    eff_to,
    eco_reference,
    created_by,
    created_date
)
```

Systems that support **all three modes simultaneously** typically implement `eff_from`/`eff_to` as polymorphic or use three parallel nullable column sets, with a discriminator column controlling which set is authoritative for explosion logic.

### Common Pitfalls

- Confusing **order date** with **build/completion date** as the resolution key — a long lead-time item ordered before a cut-in but built after can explode incorrectly if the wrong date field drives resolution.
- Failing to reconcile **as-planned vs. as-built** BOMs after floor-level substitutions, breaking traceability for serial/lot-controlled industries.
- Not updating **open (already released) orders** when an ECO cuts in, leading to a mismatch between what MRP planned and what the shop floor actually pulls.
- Ignoring **service/spares BOM effectivity** — a unit built under an old effective BOM still needs its *original* configuration documented for future spare parts ordering, not the current one.

### Related Topics

- Engineering Change Order (ECO) Management and Disposition
- As-Built vs. As-Planned BOM Reconciliation
- Serial Number and Lot Traceability / Genealogy
- BOM Where-Used and Impact Analysis
- Phantom Assemblies and Configure-to-Order BOMs
- Standard Cost Rolls and Effective-Date Costing
- Backflushing and Point-of-Use Component Consumption
- Regulatory Compliance (FDA 21 CFR Part 11, AS9100, IATF 16949) and Configuration Control