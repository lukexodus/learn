## Replenishment Frequency and Order Quantity Logic

### Overview

Replenishment frequency and order quantity logic addresses how often replenishment orders should be placed and how large each order should be within a TOC-aligned, pull-based distribution system. This decision sits downstream of the broader pull-versus-push philosophy and stock buffer design already established in TOC distribution management, and it directly challenges another widely held conventional inventory practice: the Economic Order Quantity (EOQ) model, which optimizes order size by balancing ordering costs against carrying costs, typically producing relatively large, infrequent orders. TOC's approach instead favors small, frequent replenishment orders wherever feasible, reasoning that frequency and responsiveness — not batch-size cost optimization — are the primary levers for simultaneously protecting availability and minimizing inventory investment.

### The Conventional EOQ Logic and Its TOC Critique

The classic Economic Order Quantity formula calculates an order size that minimizes the sum of ordering costs (which decrease as order size increases, since fewer orders are placed) and carrying costs (which increase as order size increases, since more average inventory is held).

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where $D$ is annual demand, $S$ is the fixed cost per order, and $H$ is the annual holding cost per unit.

**Key Points**

- The EOQ model treats the fixed cost per order ($S$) as a largely immutable input to be optimized against, rather than as a variable that could itself be actively reduced — TOC's critique centers on this framing, arguing that many components of per-order cost (setup time, administrative processing, minimum shipment thresholds) are the product of current process design rather than genuine, unchangeable constraints.
- This mirrors the same reasoning pattern applied to the classic batch-size Evaporating Cloud discussed elsewhere in this curriculum: the assumption that per-order cost is fixed is precisely the kind of assumption TOC methodology treats as a candidate for invalidation through a targeted injection (such as setup-time or administrative-cost reduction), rather than accepted as a parameter to optimize around.
- Because EOQ-driven ordering produces larger, less frequent orders, it structurally increases average buffer size and lengthens the effective interval between opportunities to react to actual demand — directly working against the pull-based, buffer-penetration-responsive replenishment logic favored throughout TOC distribution management.

### The TOC Alternative: Frequency as the Primary Lever

**Key Points**

- Rather than optimizing order quantity against a fixed per-order cost, the TOC approach seeks to reduce per-order cost and lead time directly (through process improvement, administrative simplification, or logistics redesign), enabling smaller, more frequent orders without the cost penalty the EOQ model assumes is unavoidable.
- Smaller, more frequent replenishment orders keep the quantity of inventory in transit and in the buffer closely aligned with actual, current consumption, reducing the risk that a single large order becomes miscalibrated relative to demand that shifts between the (infrequent) ordering decision points.
- This logic parallels the changeover-time-reduction argument used in production batch-sizing: just as reducing changeover time allows smaller production batches without a corresponding cost penalty, reducing per-order administrative and logistics cost allows smaller, more frequent replenishment orders without a corresponding cost penalty.

$$\text{Conventional EOQ logic: optimize order size against fixed per-order cost}$$



$$\text{TOC logic: reduce per-order cost, enabling smaller, more frequent orders}$$

### Relationship Between Order Frequency and Stock Buffer Size

**Key Points**

- Order frequency and required stock buffer size are directly linked: a shorter interval between replenishment orders (higher frequency) reduces the maximum quantity that must be held to cover the gap until the next replenishment opportunity, directly shrinking the stock buffer sizing formula's lead-time-driven component.
- This connection means that pursuing higher replenishment frequency is not merely a logistics preference but a direct mechanism for achieving the broader TOC distribution objective of reducing system-wide inventory while improving availability, since it operates on the same lead-time lever that drives stock buffer sizing.
- [Inference] Because replenishment frequency and stock buffer size are so directly linked, organizations transitioning from EOQ-driven to frequency-driven replenishment logic often find that buffer-sizing benefits and ordering-frequency benefits compound together rather than needing to be pursued as separate initiatives.

```mermaid
flowchart TD
    A[Reduce per-order fixed cost via process improvement] --> B[Smaller order quantities become economical]
    B --> C[Higher replenishment frequency becomes feasible]
    C --> D[Shorter effective lead time between replenishment opportunities]
    D --> E[Smaller stock buffer required for same service level]
    E --> F[Lower system-wide inventory investment]
    C --> G[Faster reaction to actual demand shifts]
    G --> H[Improved availability]
    F --> I[Both outcomes achieved together]
    H --> I
```

### Comparing Order Quantity Philosophies

| Dimension | EOQ-Driven (Conventional) | TOC Frequency-Driven |
| --- | --- | --- |
| Primary optimization target | Balance ordering cost against carrying cost | Minimize per-order cost itself, enabling smaller batches |
| Typical order size | Larger, calculated to minimize total annual cost | Small, sized closer to actual near-term consumption |
| Typical order frequency | Lower, driven by the EOQ calculation | Higher, limited primarily by logistics feasibility |
| Treatment of per-order cost | Fixed input parameter to optimize around | Variable target for active reduction |
| Responsiveness to demand shifts | Delayed until the next scheduled order point | Faster, since more frequent orders offer more reaction opportunities |
| Effect on required buffer size | Larger buffer needed to cover longer inter-order gap | Smaller buffer sufficient given shorter inter-order gap |

### Practical Constraints on Replenishment Frequency

**Key Points**

- While the TOC preference favors higher frequency, practical constraints — minimum shipment quantities imposed by carriers, supplier minimum order requirements, or genuine fixed transportation costs that do not scale down proportionally with shipment size — can limit how far replenishment frequency can be increased without incurring meaningfully higher total logistics cost.
- The correct application of TOC logic is not to increase frequency without regard to cost, but to first examine which specific components of per-order cost are genuinely fixed (a carrier's minimum truckload requirement, for example) versus which are artifacts of current process design (unnecessarily complex purchase-order approval workflows, for example) and pursue reduction specifically of the latter.
- [Unverified] The specific point at which further frequency increases stop yielding net benefit — where genuine fixed transportation or logistics costs begin to dominate — varies substantially by industry, product characteristics, and specific supplier and carrier arrangements, and is not governed by a fixed rule in TOC literature.

### Order Quantity Logic Within an Established Stock Buffer

**Key Points**

- Within a Dynamic Buffer Management system, replenishment order quantity is typically not calculated using an EOQ-style formula at all, but is instead determined directly by actual consumption since the last replenishment cycle — the order quantity simply replaces what was consumed, keeping the buffer topped up to its target level.
- This approach means order quantity naturally scales with the replenishment frequency chosen: more frequent replenishment cycles produce smaller individual order quantities (since less consumption accumulates between cycles), while less frequent cycles produce larger individual order quantities — the frequency decision effectively determines the order quantity, rather than the two being independently optimized as in the EOQ framework.
- Because order quantity under this approach tracks actual, recent consumption rather than a calculated economic optimum, it inherently adapts to genuine demand shifts without requiring a formal recalculation of an EOQ-style formula each time underlying demand parameters change.

### Illustrative Example

A distributor currently orders a fast-moving SKU from its supplier monthly, using an EOQ calculation that balances a $150 administrative processing cost per order against the SKU's carrying cost, producing a monthly order quantity covering roughly 30 days of average demand.

- Investigating the $150 per-order cost reveals that the majority of it stems from a manual, multi-step purchase-order approval process rather than any genuine fixed cost imposed by the supplier or carrier, since the supplier already accepts smaller, more frequent electronic orders at no additional per-order charge.
- The distributor redesigns its internal purchase-order approval workflow, automating routine reorder approvals below a certain value threshold, reducing the effective administrative cost per order to a small fraction of its original level.
- With per-order cost no longer a meaningful constraint, the distributor shifts to weekly, buffer-triggered replenishment for this SKU, with each order quantity simply replacing the prior week's actual consumption rather than being calculated from an EOQ formula.
- The resulting stock buffer, now sized against a one-week replenishment interval rather than a one-month interval, is substantially smaller than the previous EOQ-driven inventory level, while the SKU's fill rate improves, since the distributor can now react to demand shifts within a week rather than waiting up to a month for the next scheduled reorder point.

### Common Pitfalls

- **Applying EOQ logic unmodified within an otherwise pull-based buffer system:** Calculating order quantities from a fixed-cost-optimizing formula while simultaneously claiming to operate a Dynamic Buffer Management system creates an internal inconsistency, since EOQ's larger, less-frequent orders work against the buffer system's intended responsiveness.
- **Increasing replenishment frequency without first investigating genuine fixed-cost constraints:** Pursuing frequency increases without distinguishing genuinely fixed logistics costs from artifacts of internal process design can produce a net increase in total cost if genuine per-shipment minimums or fixed carrier charges are ignored.
- **Treating per-order cost as permanently fixed rather than a candidate for reduction:** Accepting a high per-order administrative or processing cost as an unchangeable given, rather than investigating whether it stems from correctable process inefficiency, forecloses the frequency-increasing benefits TOC logic is designed to unlock.
- **Failing to link frequency decisions to buffer resizing:** Increasing replenishment frequency without correspondingly reducing the associated stock buffer size leaves inventory unnecessarily high, since the buffer-sizing benefit of higher frequency is only realized if the buffer is actually resized to reflect the shorter effective lead time.
- **Assuming maximum frequency is always optimal regardless of context:** Pushing replenishment frequency indefinitely upward without regard for genuine fixed transportation or logistics costs can, past a certain point, increase total system cost without a proportional service-level benefit; the goal is appropriately high frequency given genuine constraints, not frequency maximization for its own sake.

**Next Steps**

- Pull-based replenishment versus forecast-based push
- Stock buffers and dynamic buffer management
- Dynamic buffer sizing over time
- Reducing system-wide inventory while improving availability
- Vendor-managed inventory in a TOC framework
- Injections as Conflict-Breaking Solutions
- Common Generic Business Conflict Clouds