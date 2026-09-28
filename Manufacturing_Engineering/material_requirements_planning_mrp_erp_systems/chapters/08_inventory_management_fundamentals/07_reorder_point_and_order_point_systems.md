## Reorder Point and Order Point Systems

### Overview

The Reorder Point (ROP), also called the Order Point, is the inventory level at which a replenishment order must be triggered so that incoming stock arrives before existing inventory is depleted. Order Point Systems are a broader class of inventory control policies built around this trigger mechanism, encompassing continuous review (Q, R) systems, periodic review (s, S) systems, and hybrid variants. These systems form the operational backbone of independent-demand inventory replenishment in ERP systems, distinct from the time-phased dependent-demand logic used in MRP for manufactured components.

### Core Concept

The reorder point answers the question: "At what inventory level should we place a new order?" It must account for demand consumed during the replenishment lead time, plus a buffer against uncertainty:

$$ROP = d \times LT + SS$$

Where:

- $d$ = average demand rate (units per time period, e.g., units/day)
- $LT$ = replenishment lead time (same time unit as $d$)
- $SS$ = safety stock (buffer against demand and lead time variability)

The term $d \times LT$ is called **lead time demand**—the expected consumption during the vulnerable period between placing an order and receiving it.

### Deterministic Reorder Point (No Uncertainty)

Under the simplifying assumption of constant, known demand and constant, known lead time (as in the basic EOQ model), no safety stock is needed:

$$ROP = d \times LT$$

**Example:** Daily demand $d = 40$ units/day, lead time $LT = 5$ days.

$$ROP = 40 \times 5 = 200 \text{ units}$$

When on-hand inventory drops to 200 units, a new order is triggered; by the time the 5-day lead time elapses, inventory theoretically reaches exactly zero as the new order arrives.

### Probabilistic Reorder Point (With Safety Stock)

In practice, demand and/or lead time vary, creating risk of stockout during the replenishment window. The safety stock term absorbs this risk based on a target service level.

#### Case 1: Variable Demand, Constant Lead Time

$$SS = z \times \sigma_d \times \sqrt{LT}$$



$$ROP = d \times LT + z \times \sigma_d \times \sqrt{LT}$$

Where:

- $z$ = service level factor (standard normal z-score corresponding to desired cycle service level)
- $\sigma_d$ = standard deviation of demand per period

#### Case 2: Constant Demand, Variable Lead Time

$$SS = z \times d \times \sigma_{LT}$$



$$ROP = d \times LT + z \times d \times \sigma_{LT}$$

Where $\sigma_{LT}$ = standard deviation of lead time.

#### Case 3: Both Demand and Lead Time Variable

$$\sigma_{LT,demand} = \sqrt{LT \times \sigma_d^2 + d^2 \times \sigma_{LT}^2}$$



$$ROP = d \times LT + z \times \sqrt{LT \times \sigma_d^2 + d^2 \times \sigma_{LT}^2}$$

This combined-variance formula is the most general and most commonly implemented form in ERP safety stock calculation modules, since both demand and supplier lead time are typically uncertain in practice. [Inference — formula assumes demand and lead time variability are statistically independent]

#### Service Level Factor (z) Reference Table

| Cycle Service Level | z-value |
| --- | --- |
| 90% | 1.28 |
| 95% | 1.65 |
| 97.5% | 1.96 |
| 99% | 2.33 |
| 99.9% | 3.09 |

### Worked Example

An item has: average daily demand $d = 50$ units, demand standard deviation $\sigma_d = 8$ units/day, lead time $LT = 6$ days (constant), target service level = 95% ($z = 1.65$).

**Step 1: Lead time demand**

$$d \times LT = 50 \times 6 = 300 \text{ units}$$

**Step 2: Safety stock (Case 1 — variable demand, constant lead time)**

$$SS = 1.65 \times 8 \times \sqrt{6} = 1.65 \times 8 \times 2.449 = 32.33 \approx 32 \text{ units}$$

**Step 3: Reorder point**

$$ROP = 300 + 32 = 332 \text{ units}$$

**Interpretation:** When on-hand inventory (or on-hand plus on-order, depending on system configuration) reaches 332 units, a replenishment order is triggered, providing a 95% probability of not stocking out before the order arrives.

### Order Point System Types

#### 1. Continuous Review System (Q, R) — "Fixed Order Quantity System"

Inventory is monitored continuously (or perpetually, as in most modern ERP with real-time transaction posting). When inventory reaches the reorder point $R$ (=ROP), a fixed quantity $Q$ (typically EOQ) is ordered.

**Characteristics:**

- Order quantity is fixed; order timing varies based on actual demand
- Requires continuous/perpetual inventory tracking (standard in modern ERP/WMS)
- Safety stock protects only against variability during the lead time (since review is continuous, no additional exposure period exists between reviews)
- Generally requires less safety stock than periodic review for the same service level, because the vulnerable period is limited to lead time only [Inference]

#### 2. Periodic Review System (s, S) — "Fixed Order Interval System"

Inventory is reviewed only at fixed intervals (e.g., weekly). At each review, if inventory is at or below the reorder point $s$, an order is placed to bring inventory up to a target level $S$ (order-up-to level); the order quantity varies each cycle.

**Order-up-to level:**

$$S = d \times (LT + RP) + SS$$

Where $RP$ = review period length. Safety stock must now cover the **lead time plus the review period**, since a stockout risk exists throughout both:

$$SS = z \times \sigma_d \times \sqrt{LT + RP}$$

**Characteristics:**

- Order timing is fixed; order quantity varies
- Requires more safety stock than (Q,R) for equivalent service level, because the vulnerable window is longer ($LT + RP$ vs. just $LT$)
- Administratively simpler—useful for coordinating joint replenishment across multiple items from the same supplier, or for manual/visual inventory counts done on a schedule
- Common in retail replenishment and where physical counting cannot be continuous

#### 3. Optional Replenishment System (s, S) Hybrid — "Min-Max System"

Combines features of both: inventory is reviewed periodically, but an order is placed **only if** inventory has fallen to or below the reorder point $s$ (minimum); if so, order up to $S$ (maximum). If inventory is above $s$ at review time, no order is placed.

This avoids placing small, inefficient orders every review cycle (as pure periodic review might for slow-moving items) while retaining periodic review's administrative simplicity. Min-max systems are widely implemented in ERP systems as a straightforward, low-maintenance policy for B and C class items.

#### 4. Two-Bin System

A physical/visual implementation of the continuous review reorder point concept, common for low-value, high-volume C-class items: inventory is stored in two bins; when the first bin is empty, it signals the reorder point has been reached, and a replenishment order is triggered while the second bin is consumed during the lead time. Often implemented as kanban cards in lean environments.

### Comparison of Order Point System Types

| System | Order Quantity | Order Timing | Review Type | Safety Stock Covers | Typical Use Case |
| --- | --- | --- | --- | --- | --- |
| (Q,R) Continuous Review | Fixed | Variable | Continuous/perpetual | Lead time only | High-value, high-volume items with real-time tracking |
| (s,S) Periodic Review | Variable | Fixed | Periodic | Lead time + review period | Coordinated supplier orders, manual counts |
| Min-Max (Optional Replenishment) | Variable (up to max) | Conditional at fixed review | Periodic | Lead time + review period | B/C items, ERP-standard default policy |
| Two-Bin / Kanban | Fixed | Variable (visual trigger) | Continuous (visual) | Lead time only | Low-value, high-volume C-class items |

### Diagram: (Q,R) vs (s,S) Inventory Pattern

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440">
<title>Continuous Review vs Periodic Review Inventory Patterns (svg_diagram)</title>
<rect width="720" height="440" fill="#ffffff" />

<text x="180" y="25" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Continuous Review (Q,R)</text>

<line x1="50" y1="190" x2="340" y2="190" stroke="#333" stroke-width="1.5" />

<line x1="50" y1="190" x2="50" y2="40" stroke="#333" stroke-width="1.5" />

<polyline points="50,60 130,140 130,60 210,140 210,60 290,140" stroke="`#2980b9`" stroke-width="2" fill="none" />

<line x1="50" y1="120" x2="340" y2="120" stroke="`#c0392b`" stroke-dasharray="4,4" stroke-width="1.5" />

<text x="345" y="124" font-size="11" fill="`#c0392b`">ROP (R)</text>

<text x="60" y="205" font-size="10" fill="#333">Order triggered when</text>

<text x="60" y="218" font-size="10" fill="#333">stock hits R (variable timing)</text>

<text x="540" y="25" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Periodic Review (s,S)</text>

<line x1="410" y1="190" x2="700" y2="190" stroke="#333" stroke-width="1.5" />

<line x1="410" y1="190" x2="410" y2="40" stroke="#333" stroke-width="1.5" />

<polyline points="410,50 470,110 470,55 570,150 570,60 650,140" stroke="`#27ae60`" stroke-width="2" fill="none" />

<line x1="470" y1="40" x2="470" y2="190" stroke="#999" stroke-dasharray="2,2" />

<line x1="570" y1="40" x2="570" y2="190" stroke="#999" stroke-dasharray="2,2" />

<text x="420" y="205" font-size="10" fill="#333">Fixed review points (RP)</text>

<text x="420" y="218" font-size="10" fill="#333">order up to S each time</text>

<text x="360" y="280" font-size="12" text-anchor="middle" fill="#555">Key difference: (Q,R) has variable timing/fixed quantity;</text>

<text x="360" y="298" font-size="12" text-anchor="middle" fill="#555">(s,S) has fixed timing/variable quantity</text>

</svg>

### ROP in ERP/MRP System Implementation

#### System Configuration Parameters

Most ERP systems implement reorder point logic through material master or item master fields, commonly including:

- **Reorder point / minimum stock level**: The trigger threshold
- **Reorder quantity / lot size**: Fixed order quantity (often EOQ-derived) for (Q,R) systems, or maximum level ($S$) for min-max systems
- **Safety stock level**: Buffer stock parameter, either manually entered or system-calculated from historical demand/lead time variability
- **Planned/average lead time**: Used in ROP calculation; may be sourced from vendor master or historical receipt data
- **Reorder point method flag**: Indicates whether the item uses continuous (perpetual) or periodic reorder point checking

#### Interaction with MRP Logic

For independent-demand items (finished goods sold directly to customers, or items procured without a bill of materials link), ROP/min-max systems often operate **in parallel with or instead of** full MRP time-phased planning. For dependent-demand items (components consumed in production per a bill of materials), MRP's time-phased net requirements calculation typically supersedes simple ROP logic, since dependent demand is discrete and lumpy rather than continuous—making ROP's constant-demand assumption inappropriate. [Inference]

Many ERP systems allow a **hybrid configuration**: MRP-planned items can still carry a safety-stock/reorder-point floor that the system respects even when net requirements calculations would otherwise suggest ordering less, functioning as a protective buffer against forecast error or supply disruption.

#### Reorder Point on Hand vs. Available-to-Promise

A key implementation nuance: reorder point comparisons in ERP systems can be configured against different inventory position definitions:

$$\text{Inventory Position} = \text{On-Hand} + \text{On-Order} - \text{Backorders/Allocations}$$

Using **inventory position** (rather than raw on-hand quantity) prevents duplicate/excessive ordering, since it accounts for stock already in the replenishment pipeline. Systems that trigger reorders based on raw on-hand quantity alone risk over-ordering during the lead time window. [Inference — best practice, not universal implementation]

### Relationship to ABC/XYZ Classification

Reorder point system selection is commonly differentiated by item classification:

| Class | Typical Reorder System |
| --- | --- |
| AX (high value, stable) | Continuous review (Q,R) with tight safety stock |
| AZ (high value, erratic) | Continuous review with elevated safety stock, or safety-lead-time approach |
| CX (low value, stable) | Min-max or two-bin/kanban |
| CZ (low value, erratic) | Two-bin with generous buffer, or make-to-order |

### Diagram: Reorder Point Trigger Logic Flow

```mermaid
flowchart TD
    A[Inventory transaction posted] --> B[Update inventory position:
    on-hand + on-order - allocated]
    B --> C{Continuous or
    periodic review?}
    C -->|Continuous| D{Inventory position
    <= ROP?}
    C -->|Periodic| E{At scheduled
    review date?}
    E -->|Yes| F{Inventory position
    <= s minimum?}
    E -->|No| G[No action; wait for
    next review cycle]
    D -->|Yes| H[Trigger planned order
    for fixed quantity Q]
    D -->|No| I[No action]
    F -->|Yes| J[Trigger order up to
    maximum level S]
    F -->|No| I
```

### Limitations and Practical Considerations

- **Demand distribution assumption**: Safety stock formulas typically assume normally distributed demand; for highly erratic (Z-class) items, normal-distribution-based safety stock calculations may be inappropriate, and alternative approaches (e.g., empirical percentile methods, safety lead time) may be more suitable. [Inference]
- **Static lead time assumption**: Many implementations use average lead time; if lead time variability is high, ignoring $\sigma_{LT}$ in the ROP formula can materially understate required safety stock.
- **Correlated demand across items**: Standard formulas assume independent item demand; for substitutable or complementary products, portfolio-level effects are not captured by single-item ROP calculations.
- **Review frequency tradeoff**: Periodic review's administrative simplicity comes at the cost of higher required safety stock compared to continuous review, a tradeoff that should be evaluated explicitly rather than defaulted. [Inference]

### Related Topics

- Safety stock calculation methods and service level determination
- Economic Order Quantity (EOQ) and its extensions
- ABC Classification and XYZ Analysis
- Two-bin and kanban replenishment systems
- Demand forecasting and forecast error measurement (MAD, MAPE, bias)
- Vendor lead time management and supplier performance metrics
- Available-to-Promise (ATP) and inventory position calculations
- Min-Max inventory planning in ERP configuration