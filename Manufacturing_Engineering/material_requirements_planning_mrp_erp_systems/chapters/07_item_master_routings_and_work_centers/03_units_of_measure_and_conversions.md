## Units of Measure and Conversions

### Overview

Units of Measure (UOM) define the quantitative basis on which an item is counted, stocked, purchased, sold, and consumed within an ERP system. Because a single item frequently needs to be expressed differently across functional contexts — purchased by the pallet, stocked by the each, consumed on a BOM by the gram, and sold by the case — accurate UOM conversion logic is one of the most quietly critical elements of master data configuration. A UOM conversion error is often a multiplicative error (off by a factor of 10, 12, or 1000), making it one of the most damaging categories of data error in MRP and costing calculations.

### Why UOM Management Matters

- **MRP calculation accuracy**: Net requirements, planned orders, and BOM explosion quantities all depend on correct conversion between the UOM used in demand signals and the UOM used in supply transactions.
- **Costing accuracy**: Standard cost roll-up multiplies component cost by quantity-per; a UOM mismatch produces costs that are wrong by orders of magnitude (see Standard Cost Roll-Up from the BOM).
- **Purchasing efficiency**: Ordering in the wrong UOM can result in receiving a fraction or a multiple of the intended quantity.
- **Inventory accuracy**: Physical counts and system records must agree on the UOM basis, or cycle count variances become meaningless.
- **Cross-functional communication**: Sales, purchasing, planning, and warehouse staff often naturally think in different UOMs for the same item; the system must reconcile these transparently.

### Categories of Units of Measure in the Item Master

| UOM Type | Definition | Example |
| --- | --- | --- |
| Base/Stocking UOM | The primary UOM in which inventory quantities are recorded in the system | Each (EA), Kilogram (KG) |
| Purchasing UOM | The UOM in which the item is procured from suppliers | Case of 24, Pallet, Drum (200L) |
| Sales UOM | The UOM in which the item is sold to customers | Box of 12, Roll, Each |
| BOM/Production UOM | The UOM in which the item is consumed on a Bill of Materials | Gram, Liter, Meter |
| Inventory/Alternate UOM | Additional UOMs used for specific transactions (receiving, picking, cycle counting) | Box, Layer, Pallet |

### Types of UOM Conversions

```mermaid
flowchart TD
    A[UOM Conversion Types] --> B[Fixed/Standard Conversion]
    A --> C[Dimensional Conversion]
    A --> D[Variable/Weight-Based Conversion]
    B --> B1["1 Case = 24 Each (constant ratio)"]
    C --> C1["1 Sheet = Length x Width x Thickness"]
    D --> D1["1 Roll = Variable weight per roll, requires actual weigh-in"]
```

#### 1. Fixed/Standard Conversion

**Key Points**

- A constant, unchanging ratio between two UOMs, defined once in the item master and applied consistently across all transactions.
- The most common conversion type; suitable for discrete, uniformly packaged items.

**Formula**

$$Q_{base} = Q_{alt} \times CF_{alt \to base}$$

Where $CF$ is the conversion factor from the alternate UOM to the base UOM.

**Example**

| Conversion | Factor |
| --- | --- |
| 1 Case = 24 Each | $CF = 24$ |
| 1 Pallet = 40 Cases = 960 Each | $CF = 960$ |

If a purchase order is issued for 5 cases, the system converts to base UOM for inventory posting:

$$Q_{base} = 5 \times 24 = 120 \text{ Each}$$

#### 2. Dimensional Conversion

**Key Points**

- Used for items where quantity is derived from physical dimensions rather than a simple count ratio — common in metals, textiles, lumber, and sheet materials.
- Requires the item master (or a dimensional attribute table) to store length, width, thickness/gauge, and density where applicable.

**Formula (example: sheet material, area-to-weight conversion)**

$$Weight = Length \times Width \times Thickness \times Density$$

**Example**

A steel sheet item is stocked in square meters (base UOM) but purchased by weight (kg). Given thickness $= 0.002\text{m}$, density $= 7850 \text{ kg/m}^3$:

$$Weight\ per\ m^2 = 1 \times 1 \times 0.002 \times 7850 = 15.7 \text{ kg/m}^2$$

This conversion factor must be maintained per material/thickness combination — a change in gauge or material grade invalidates the previously stored factor.

#### 3. Variable/Weight-Based Conversion

**Key Points**

- Used when the conversion ratio is not constant across units — e.g., agricultural products, textile rolls, or hides, where each unit (roll, animal hide, batch) has a naturally variable actual weight or yield.
- Requires **catch weight** functionality: the system records a nominal/standard conversion for planning purposes but captures the *actual* measured quantity at the point of transaction (receiving, shipping) for accurate inventory and costing.
- MRP typically plans against the standard/average conversion factor, while actual transactions use captured real values, creating a planned-vs-actual reconciliation need.

### UOM Conversion in the MRP/BOM Context

**Key Points**

- BOM quantity-per values are expressed in the component's BOM/production UOM, which may differ from that component's stocking UOM in inventory.
- When MRP explodes a BOM level, it must convert the gross requirement from BOM UOM into base/stocking UOM to correctly net against on-hand inventory and to generate a planned order in the appropriate UOM for that item's replenishment method (e.g., planned purchase order in purchasing UOM).

**Example — Multi-UOM Chain Through One Item**

| Function | UOM Used | Conversion to Base (Each) |
| --- | --- | --- |
| Base/Stocking UOM | Each (EA) | 1:1 |
| BOM Consumption | Grams (item is a bulk chemical, consumed by weight per unit) | 1 EA = 500g |
| Purchasing UOM | Drum (200 kg) | 1 Drum = 400 EA (200,000g ÷ 500g) |
| Sales UOM | Not sold directly (raw material only) | N/A |

If a work order requires 40 finished units, each consuming 500g of this raw material:

$$Gross\ Requirement = 40 \times 500g = 20{,}000g = 20\ kg$$

Converted to purchasing UOM for a planned purchase order:

$$20\ kg \div 200\ kg/drum = 0.1\ drum \rightarrow \text{rounds to } 1\ drum\ (\text{minimum order/lot sizing applied})$$

This example illustrates how UOM conversion interacts directly with lot sizing rules (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy) — the raw net requirement in one UOM often does not align neatly with the purchasing UOM, requiring rounding logic on top of the conversion.

### Rounding and Conversion Precision

**Key Points**

- Conversion factors that are not whole-number-friendly (e.g., 1 meter = 3.2808 feet) introduce rounding decisions that must be standardized to avoid inventory drift over many transactions.
- ERP systems typically allow configuration of **rounding rules** (round up, round down, round to nearest) and **rounding thresholds** (decimal precision) per UOM pair.
- Repeated small rounding errors across high-transaction-volume items can accumulate into material inventory variances over time if not periodically reconciled — a subtle but real source of cycle count discrepancies.

### UOM Configuration Data Structure (Typical)

| Field | Description |
| --- | --- |
| From UOM | Source unit of the conversion |
| To UOM | Target unit of the conversion (often the base UOM) |
| Conversion Factor / Ratio | Numeric multiplier or divisor relationship |
| Conversion Type | Fixed, dimensional, variable/catch-weight |
| Effective Date Range | Some systems support time-bound conversions (e.g., packaging size change) |
| Rounding Rule | How fractional results are handled |

### Common Pitfalls

- **Purchasing UOM and BOM UOM conversion mismatch**: The most damaging and common UOM error — ordering "1 box" when the BOM assumes "1 each," producing an order that is a full order-of-magnitude off from actual need.
- **Conversion factor not updated after a packaging change**: Supplier changes case pack quantity (e.g., 24 to 20 per case) but the item master conversion factor is not updated, causing silent over- or under-ordering.
- **Dimensional/variable conversions treated as fixed**: Applying a single static conversion factor to inherently variable materials (catch-weight items) without capturing actual receipt weights, causing systematic inventory value drift.
- **Rounding inconsistency across modules**: Different rounding rules applied in purchasing versus planning versus costing calculations for the same conversion, producing reconciliation discrepancies between reports.
- **Base UOM changed after transaction history exists**: Changing an item's base UOM retroactively can corrupt historical transaction quantity interpretation; most ERP systems restrict or heavily control this change for items with existing history.
- **Undocumented "unofficial" conversions used informally on the shop floor**: Operators or planners using an informal conversion understanding that differs from what's configured in the system, creating a gap between system-planned quantities and actual practice — this is functionally similar to the shop-floor substitution risk described under BOM Accuracy Auditing.

### Related Topics

- Item Master Data Structure and Views
- BOM Accuracy Auditing
- Standard Cost Roll-Up from the BOM
- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy
- Catch Weight and Variable Quantity Inventory Management
- Cycle Counting and Inventory Record Accuracy
- Purchasing UOM Management and Supplier Packaging Coordination