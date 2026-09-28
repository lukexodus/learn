## Min Max and Two Bin Replenishment

### Overview

Min-Max and Two-Bin replenishment systems are simplified, low-administrative-overhead inventory control methods derived from the general reorder point framework. Both are widely deployed for high-volume, low-value (typically C-class) items where the cost of sophisticated statistical planning exceeds its benefit. Min-Max systems operate as a threshold-based order-up-to policy within ERP systems, while Two-Bin systems provide a physical/visual implementation of the same underlying logic, often without requiring formal system transactions at the point of trigger. Both trace their conceptual roots to lean manufacturing and kanban principles.

### Min-Max Replenishment System

#### Definition

A Min-Max system defines two inventory thresholds per item:

- **Minimum level (Min)**: Functions as the reorder point—when inventory position falls to or below this level, replenishment is triggered
- **Maximum level (Max)**: The target order-up-to level—when an order is placed, it is sized to bring inventory position up to this ceiling

**Decision rule:** IF inventory position $\leq$ Min, THEN order quantity $= \text{Max} - \text{Inventory Position}$

This is functionally an **Optional Replenishment System**—a hybrid of periodic review (fixed review timing) and reorder-point logic (conditional trigger)—as distinguished from pure periodic review where an order is placed at every review regardless of level.

#### Formulas

**Minimum level** (equivalent to the reorder point):

$$Min = d \times LT + SS$$

**Maximum level:**

$$Max = Min + Q$$

Where $Q$ is the target order quantity, often EOQ-derived or set as a fixed lot multiple:

$$Q = \sqrt{\frac{2DS}{H}}$$

Alternatively, when min-max is reviewed periodically:

$$Max = d \times (LT + RP) + SS$$

Where $RP$ is the review period, making Max the order-up-to level that must cover consumption through the next review plus lead time.

**Order quantity when triggered:**

$$Q_{order} = Max - \text{Inventory Position}$$

#### Worked Example

An item has: average daily demand $d = 20$ units, demand std dev $\sigma_d = 4$ units/day, lead time $LT = 4$ days, review period $RP = 7$ days, target service level 90% ($z = 1.28$), EOQ-derived order quantity $Q = 300$ units.

**Step 1: Calculate safety stock**

$$SS = z \times \sigma_d \times \sqrt{LT} = 1.28 \times 4 \times \sqrt{4} = 1.28 \times 4 \times 2 = 10.24 \approx 10 \text{ units}$$

**Step 2: Calculate Min**

$$Min = (20 \times 4) + 10 = 80 + 10 = 90 \text{ units}$$

**Step 3: Calculate Max**

$$Max = 90 + 300 = 390 \text{ units}$$

**Operation:** At each review, if inventory position is at or below 90 units, an order is placed to bring the position up to 390 units. If inventory position is 60 units at review time, the order quantity is $390 - 60 = 330$ units.

#### Characteristics

- Simple to configure and understand—only two parameters per item (Min, Max)
- Naturally avoids placing tiny, inefficient orders for slow-moving items, since ordering occurs only when the trigger condition (at/below Min) is met
- Order quantity varies by cycle, unlike a pure fixed-quantity (Q,R) system
- Commonly the **default replenishment method** in ERP systems for B and C class inventory, due to low setup and maintenance burden
- Min and Max values may be static (manually set, periodically reviewed) or system-calculated from historical demand and lead time data, depending on ERP configuration sophistication

### Two-Bin Replenishment System

#### Definition

The Two-Bin system is a physical (and often visual/kanban-style) implementation of reorder-point logic, designed for simplicity and minimal transactional overhead. Inventory for an item is physically divided into two containers ("bins"):

1. **Bin 1 (active bin)**: Used first; consumption draws from this bin
2. **Bin 2 (reserve bin)**: Held in reserve, sized to cover demand during the replenishment lead time (plus safety stock)

**Operating logic:** When Bin 1 is emptied, this physically signals that the reorder point has been reached—a replenishment order is triggered (often via a kanban card, barcode scan, or simple visual signal) while Bin 2 is consumed during the lead time. When the replenishment order arrives, it refills Bin 1 (or is used to replace the now-empty Bin 2), and the cycle restarts.

#### Sizing Formula

Each bin (specifically Bin 2, the reserve) must be sized to cover lead time demand plus safety stock, matching the reorder point:

$$\text{Bin 2 Size} = d \times LT + SS$$

**Bin 1 size** is typically set to the remainder of the order quantity or a convenient standard container/package size:

$$\text{Bin 1 Size} = Q - \text{Bin 2 Size}$$

Where $Q$ is the total replenishment order quantity (often a standard pack size, pallet quantity, or EOQ-derived value).

#### Worked Example

An item has: daily demand $d = 15$ units, lead time $LT = 3$ days, safety stock $SS = 10$ units, standard order quantity $Q = 100$ units (one case pack).

**Bin 2 (reserve bin) size:**

$$\text{Bin 2} = (15 \times 3) + 10 = 45 + 10 = 55 \text{ units}$$

**Bin 1 (active bin) size:**

$$\text{Bin 1} = 100 - 55 = 45 \text{ units}$$

**Operation:** Workers draw from Bin 1 (45 units) first. When Bin 1 is empty, a reorder is triggered (e.g., a kanban card is pulled and sent to the supplier or planning desk). Bin 2 (55 units) covers consumption during the 3-day lead time plus a safety buffer. When the new 100-unit order arrives, bins are refilled/re-divided into a fresh Bin 1 (45) and Bin 2 (55).

#### Characteristics

- Extremely low administrative burden—often requires no computer transaction at the trigger point, only at order placement/receipt
- Highly visual and intuitive for warehouse/shop floor personnel; minimal training required
- Self-regulating: consumption naturally paces the reorder signal without requiring perpetual system tracking of exact quantities
- Vulnerable to inaccuracy if bins are not physically separated correctly, mixed, or if consumption bypasses the intended bin sequence
- Traditionally a manual/physical system, though modern implementations increasingly use electronic kanban (e-kanban) with barcode/RFID triggers feeding directly into ERP replenishment queues

### Min-Max vs. Two-Bin Comparison

| Dimension | Min-Max | Two-Bin |
| --- | --- | --- |
| Trigger mechanism | System-calculated inventory position vs. Min threshold | Physical bin depletion (visual) |
| Transaction requirement | Requires inventory position tracking (perpetual or periodic) | Minimal to none at trigger point |
| Order quantity | Variable (Max minus current position) | Typically fixed (standard pack/order size) |
| Review cadence | Periodic (system review) or continuous | Continuous (physical, real-time by nature) |
| Precision | Higher (exact quantities tracked) | Lower (approximate, bin-based) |
| Best suited for | ERP-managed B/C items with system integration | Shop-floor consumables, high-volume low-value C-class items |
| Implementation cost | Low-moderate (system configuration) | Very low (physical bins/cards) |
| Typical industry context | General ERP/MRP inventory management | Lean manufacturing, kanban environments, MRO supplies |

### Diagram: Two-Bin System Operation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<title>Two-Bin Replenishment Cycle (svg_diagram)</title>
<rect width="700" height="380" fill="#ffffff" />
<rect x="60" y="60" width="120" height="180" fill="#3498db" opacity="0.3" stroke="#2980b9" stroke-width="2" />
<text x="120" y="45" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Bin 1 (Active)</text>
<text x="120" y="150" font-size="12" text-anchor="middle" fill="#2980b9">In use</text>
<text x="120" y="170" font-size="12" text-anchor="middle" fill="#2980b9">(45 units)</text>
<rect x="260" y="60" width="120" height="180" fill="#27ae60" opacity="0.3" stroke="#1e8449" stroke-width="2" />
<text x="320" y="45" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Bin 2 (Reserve)</text>
<text x="320" y="150" font-size="12" text-anchor="middle" fill="#1e8449">Sealed reserve</text>
<text x="320" y="170" font-size="12" text-anchor="middle" fill="#1e8449">(55 units)</text>
<path d="M 190 150 L 250 150" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="220" y="140" font-size="10" text-anchor="middle" fill="#333">Bin 1 empty</text>
<rect x="480" y="90" width="160" height="100" fill="#f39c12" opacity="0.2" stroke="#e67e22" stroke-width="2" />
<text x="560" y="115" font-size="12" text-anchor="middle" fill="#333" font-weight="bold">Reorder Signal</text>
<text x="560" y="135" font-size="11" text-anchor="middle" fill="#333">Kanban card pulled /</text>
<text x="560" y="150" font-size="11" text-anchor="middle" fill="#333">order triggered</text>
<text x="560" y="170" font-size="11" text-anchor="middle" fill="#333">Q = 100 units ordered</text>
<path d="M 380 150 L 470 150" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />

<text x="360" y="290" font-size="12" text-anchor="middle" fill="#555">Bin 2 covers demand during lead time (LT) while replenishment arrives</text>

<text x="360" y="310" font-size="12" text-anchor="middle" fill="#555">New order refills bins upon receipt; cycle restarts</text>

</svg>

### Setting Min and Max Levels: Practical Methods

#### Method 1: Statistical Calculation (Formula-Based)

As shown in the worked example above—derives Min from lead time demand plus safety stock, and Max from Min plus an EOQ-based or otherwise calculated order quantity. Most defensible analytically but requires reliable demand and lead time variability data. [Inference]

#### Method 2: Judgment/Experience-Based Setting

For items lacking sufficient demand history (new items, highly erratic Z-class items), planners often set Min/Max based on experience, supplier minimum order quantities, or simple rules of thumb (e.g., "Min = 2 weeks of average usage, Max = 6 weeks of average usage"). This is common in practice but introduces subjectivity and potential over/under-stocking risk. [Inference]

#### Method 3: Standard Pack/Container-Based Sizing

Min and Max (or Bin sizes in a two-bin system) are rounded to align with supplier packaging (case packs, pallet quantities) or storage container standards (bin sizes, shelf capacity), trading theoretical optimality for operational practicality and reduced handling complexity.

### Implementation in ERP/MRP Systems

#### Configuration Fields

Most ERP systems support Min-Max as a standard reorder procedure at the item/material master level, typically including:

- **Minimum stock level field**: Directly maps to the reorder trigger
- **Maximum stock level field**: Order-up-to target
- **Reorder procedure/method indicator**: Flags the item as using min-max logic rather than MRP time-phased planning or forecast-based planning
- **Rounding value/lot size multiple**: Ensures calculated order quantities align with case pack or pallet quantities

#### Two-Bin/Kanban Integration

Modern ERP and Manufacturing Execution System (MES) integrations increasingly support **electronic kanban (e-kanban)**, where physical bin depletion is captured via barcode scan, RFID tag, or simple button-press signal, automatically generating a purchase requisition or production order in the ERP system without manual data entry. This bridges the traditional low-tech two-bin approach with system-level visibility and automated documentation. [Unverified — specific implementation varies significantly by vendor and industry]

#### Typical Application Scope

| Item Category | Typical Method |
| --- | --- |
| MRO (maintenance, repair, operations) supplies | Two-bin / kanban |
| Fasteners, small hardware, C-class consumables | Two-bin or Min-Max |
| Packaging materials | Min-Max or Two-bin |
| B-class purchased components | Min-Max (system-calculated) |
| A-class or dependent-demand manufactured items | Typically MRP time-phased planning, not Min-Max/Two-bin |

### Diagram: Min-Max Decision and Trigger Flow

```mermaid
flowchart TD
    A[Item configured for
    Min-Max replenishment] --> B[Determine Min = LT demand + SS]
    B --> C[Determine Max = Min + Q]
    C --> D{Review inventory
    position at cycle}
    D -->|Position > Min| E[No action taken]
    D -->|Position <= Min| F[Calculate order quantity
    = Max - Position]
    F --> G[Generate purchase
    requisition / planned order]
    G --> H[Order received;
    inventory replenished to Max]
    H --> D
```

### Limitations and Practical Considerations

- **Static parameter risk**: Min/Max levels, once set, are often not revisited frequently; if demand patterns shift, stale thresholds can lead to excess stock or stockouts until manually updated. [Inference]
- **No explicit service-level control in judgment-based settings**: Unlike formula-derived ROP/safety stock, experience-based Min/Max settings may not correspond to any quantifiable service level, making performance auditing difficult.
- **Two-bin physical discipline dependency**: Effectiveness depends on strict adherence to bin sequencing (always draw from Bin 1 first); mixed or disorganized bins undermine the reorder signal's reliability.
- **Not suited for highly erratic demand**: Both methods assume reasonably stable, forecastable consumption; extremely lumpy (Z-class) demand may cause frequent stockouts or excess buildup under static Min/Max thresholds, favoring alternative approaches (safety lead time, make-to-order).
- **Coordination limits**: Unlike periodic review systems explicitly designed for joint replenishment, independently triggered Min-Max/Two-Bin systems do not naturally coordinate order timing across multiple items from the same supplier.

### Related Topics

- Reorder Point and Order Point Systems
- Periodic Review vs. Continuous Review Policies
- Safety stock calculation methods
- ABC Classification and XYZ Analysis
- Kanban systems in lean manufacturing and pull-based production
- Economic Order Quantity (EOQ) and its extensions
- MRO inventory management practices
- Cycle counting and inventory record accuracy