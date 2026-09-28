## Replenishment Planning and Stock Balancing


### Overview

Replenishment planning determines when and how much inventory to order or transfer to restore stock levels at a given location, while stock balancing redistributes existing inventory across a network of locations to align supply with demand without necessarily generating new procurement or production orders. Together they form the operational layer of distribution and supply network planning, sitting between strategic network design and day-to-day order execution.

### Core Objectives

- Maintain target service levels while minimizing total inventory investment
- Avoid stockouts at demand-facing locations
- Prevent overstock and obsolescence at slow-moving locations
- Balance inventory across a network rather than optimizing each location in isolation
- Reduce unnecessary transportation and handling costs from reactive emergency shipments

### Replenishment Planning Methods

**1. Reorder Point (ROP) / Fixed Order Quantity**

Replenishment is triggered when on-hand inventory (plus scheduled receipts) falls below a calculated reorder point.

$$ROP = (D_{avg} \times LT) + SS$$

Where $D_{avg}$ is average daily demand, $LT$ is replenishment lead time in days, and $SS$ is safety stock.

Order quantity is typically fixed at an Economic Order Quantity (EOQ):

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where $D$ is annual demand, $S$ is fixed ordering cost per order, and $H$ is annual holding cost per unit.

**2. Periodic Review (Fixed Order Interval)**

Inventory is reviewed at fixed intervals (e.g., weekly), and an order is placed to bring stock up to a target level $T$:

$$Q = T - (OH + SR - BO)$$

Where $OH$ is on-hand, $SR$ is scheduled receipts, $BO$ is backorders, and:

$$T = D_{avg} \times (LT + R) + SS$$

Here $R$ is the review period length. Periodic review consolidates ordering across multiple items sourced from the same supplier or location, reducing transportation frequency at the cost of carrying slightly more safety stock (since the review interval adds to the exposure period).

**3. Min-Max Planning**

A simplified variant combining reorder point and order-up-to logic: when inventory falls to or below the min, an order is placed to bring inventory up to the max. Common in ERP systems as a lightweight, easily maintained replenishment method for lower-value or C-class items.

**4. Distribution Requirements Planning (DRP)-Driven Replenishment**

Time-phased, demand-driven replenishment where forecasted or actual downstream demand at each location generates planned order releases up the distribution hierarchy (see DRP and MRP Integration). Unlike static ROP/min-max methods, DRP anticipates future requirements period-by-period rather than reacting to a single trigger point.

**5. Vendor-Managed Inventory (VMI) / Continuous Replenishment**

The supplier (internal DC or external vendor) monitors downstream consumption data directly and initiates replenishment, often using the same reorder point or DRP logic but executed by the upstream party rather than the receiving location.

### Comparison of Replenishment Methods

| Method | Trigger | Best Fit | Inventory Impact |
| --- | --- | --- | --- |
| Reorder Point | Continuous, when stock hits ROP | High-volume, stable-demand items | Moderate safety stock |
| Periodic Review | Fixed calendar interval | Multi-item consolidated ordering | Higher safety stock (covers review period) |
| Min-Max | Stock at/below min | Low-complexity, C-class items | Variable, less precise |
| DRP-Driven | Time-phased forecast/demand | Multi-echelon networks, seasonal demand | Lower safety stock, better anticipation |
| VMI | Supplier-monitored consumption | Strategic supplier partnerships | Shifts carrying burden/responsibility |

### Stock Balancing

Stock balancing (also called inventory rebalancing or lateral transshipment) redistributes existing inventory across peer locations in a network — typically DC-to-DC or store-to-store — rather than generating new replenishment from a source/plant. It is used when:

- One location has excess or slow-moving stock while a peer location faces an imminent stockout
- Lead time from the central source is too long to react to a short-term demand spike
- Total network inventory is sufficient, but its distribution across locations is misaligned with current demand

**Stock balancing logic (simplified):**

1. Identify locations with projected surplus: $OH_i - (D_i \times LT_i) - SS_i > \text{threshold}$
2. Identify locations with projected shortage: $OH_j - (D_j \times LT_j) - SS_j < 0$
3. Evaluate transfer feasibility: transfer lead time, transfer cost, and minimum shipment quantity
4. Net transfer benefit must exceed the cost of an emergency replenishment or lost sale at the shortage location

### Stock Balancing vs. Replenishment Planning

```mermaid
flowchart TD
    A[Network Inventory Position] --> B{Is Total Network Supply Sufficient?}
    B -- No, need more supply --> C[Replenishment Planning]
    C --> C1[Reorder Point / Periodic Review / DRP]
    C1 --> C2[New Purchase or Production Order]
    B -- Yes, but misallocated --> D[Stock Balancing]
    D --> D1[Identify Surplus Locations]
    D --> D2[Identify Shortage Locations]
    D1 --> D3[Lateral Transfer Order]
    D2 --> D3
```

### Worked Example: Reorder Point Calculation

An item at a regional DC has:

- Average daily demand: 40 units
- Replenishment lead time: 7 days
- Desired service level: 95% (Z = 1.65)
- Demand standard deviation: 8 units/day

Safety stock:

$$SS = Z \times \sigma_d \times \sqrt{LT} = 1.65 \times 8 \times \sqrt{7} \approx 34.9 \approx 35 \text{ units}$$

Reorder point:

$$ROP = (40 \times 7) + 35 = 315 \text{ units}$$

When projected on-hand (current stock plus any scheduled receipts) falls to 315 units, a new replenishment order is triggered.

### Worked Example: Stock Balancing Decision

Two peer DCs stock the same item:

| DC | On-Hand | Daily Demand | Days of Supply | Status |
| --- | --- | --- | --- | --- |
| DC-North | 800 | 20 | 40 days | Surplus |
| DC-South | 60 | 30 | 2 days | Shortage |

DC-South's central replenishment lead time is 10 days, meaning a stockout is imminent before a normal replenishment order can arrive. Because DC-North holds substantial surplus and a lateral transfer between DCs typically has a shorter lead time (e.g., 2 days) than replenishment from the source plant, a stock balancing transfer of, for example, 200 units from DC-North to DC-South resolves the imminent shortage without waiting on new production or procurement.

### Safety Stock Considerations in Balancing Decisions

Stock balancing must not reduce the surplus location below its own safety stock threshold, or the shortage risk is merely relocated rather than resolved. ERP systems typically enforce a **balancing floor**:

$$\text{Transferable Quantity} = \max(0, \, OH_{surplus} - SS_{surplus} - \text{buffer})$$

### System Implementation in ERP

Most ERP and supply chain planning systems (SAP IBP, Oracle Fusion SCP, Infor SCP, Kinaxis RapidResponse, Blue Yonder) implement replenishment planning and stock balancing as distinct but linked processes:

- **Replenishment engine**: runs the chosen policy (ROP, periodic review, min-max, or DRP) per item/location combination, typically as a scheduled batch job (e.g., nightly or several times daily).
- **Stock balancing / redistribution engine**: runs on a separate or complementary cadence, often triggered by exception thresholds (e.g., projected stockout within X days) rather than a fixed schedule.
- **Alerts/exception management**: both processes generate exception messages (e.g., "reorder now," "transfer recommended," "excess inventory") that planners review and release or override.
- **Parameter governance**: safety stock, ROP, min/max, and service level targets are typically maintained centrally and recalculated periodically (e.g., via forecast error and lead time variability updates) rather than set once and left static.

[Inference: exact batch cadence, exception thresholds, and default parameter recalculation frequency vary by ERP vendor and configuration, so behavior should be verified against the specific system in use.]

### Common Pitfalls

- **Static parameters in dynamic demand environments:** ROP and min-max values calculated once and never revisited become inaccurate as demand patterns shift seasonally.
- **Ignoring transfer costs in stock balancing:** A lateral transfer may resolve a shortage but cost more than an expedited replenishment order; balancing logic must compare total cost, not just service-level impact.
- **Balancing without visibility to safety stock:** Draining a surplus location below its own safety stock threshold to fix another location's shortage.
- **Overlapping replenishment and balancing triggers:** If both processes run without coordination, a location can receive both a new replenishment order and an inbound lateral transfer simultaneously, causing overstock.
- **Neglecting minimum order/transfer quantities:** Calculated replenishment or transfer quantities that fall below a carrier's or supplier's minimum shipment size are often not economically executable.

### Key Points

- Replenishment planning generates new supply (purchase or production orders); stock balancing redistributes existing network inventory.
- Reorder point, periodic review, min-max, and DRP-driven planning represent a spectrum from simple/reactive to sophisticated/anticipatory replenishment.
- Stock balancing is appropriate when total network supply is adequate but misallocated across locations.
- Safety stock thresholds must be protected at surplus locations during balancing to avoid merely relocating the shortage risk.
- Parameters (ROP, safety stock, min/max) require periodic recalculation to remain effective as demand and lead times change.

### Related Topics

- DRP and MRP Integration
- Safety stock calculation methods and service level targets
- Economic Order Quantity (EOQ) and lot-sizing techniques
- Multi-echelon inventory optimization (MEIO)
- Demand forecasting and forecast error measurement (MAD, MAPE, bias)
- Lateral transshipment network design
- Vendor-Managed Inventory (VMI) and Collaborative Planning, Forecasting, and Replenishment (CPFR)
- ABC/XYZ inventory classification and differentiated policy assignment
- Exception-based planning and alert management in ERP systems
- Sales and Operations Planning (S&OP) alignment with replenishment policy