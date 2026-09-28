## Special Order and Discount Pricing Analysis

### Overview

Special order decisions — evaluating whether to accept a one-time order at a price below normal list price, often from a customer outside the regular customer base — and discount pricing decisions more generally are among the clearest applications of Throughput Accounting's departure from fully absorbed costing. Traditional practice sets a pricing floor at, or safely above, fully absorbed unit cost, rejecting any order priced below it as unprofitable. Throughput Accounting instead evaluates a special order strictly by its effect on system Throughput relative to Operating Expense, which produces a different, and often more permissive, floor — modulated critically by whether the order consumes capacity on the system's binding constraint.

### The Traditional Floor and Its Problem

Conventional practice computes a fully absorbed unit cost (direct material, direct labor, allocated overhead) and treats this as the minimum acceptable price, on the reasoning that any price below full cost causes a "loss" on the order. This inherits the same critique developed under TOC critiques of cost driver allocation logic: allocated overhead represents an average historical cost, not the marginal cash and opportunity-cost consequence of accepting one additional order. If the order uses resources that already have idle capacity and does not require any increase in fixed Operating Expense, allocated overhead is not a real cash consequence of the decision and should not set the pricing floor.

### Case 1: Special Order Does Not Consume the Constraint

If the order can be fulfilled using resources with available spare capacity — the binding constraint is not touched, and no other production is displaced — then any price above the order's Totally Variable Cost adds positive Throughput to the system with no offsetting loss elsewhere.

**Decision rule**:

$$\text{Accept if: } \text{Special Order Price} > TVC_{order}$$



$$\Delta T = (\text{Special Order Price} - TVC_{order}) \times \text{Order Quantity}$$

Because this added Throughput flows directly to Net Profit (per $\text{Net Profit} = T - OE$) without requiring any increase in Operating Expense, accepting such an order is profitable even at prices well below normal list price and below fully absorbed unit cost — subject to the qualifications on regular-market pricing integrity discussed below.

**Worked Example**: Normal price for a product is $60/unit; fully absorbed cost is $45/unit (including $20 allocated overhead); TVC (direct material only) is $25/unit. A special order arrives for 500 units at $38/unit, to be produced on a machine with ample idle capacity.

Traditional evaluation: $38 (offer) < $45 (fully absorbed cost) → **Reject**, order appears to generate a $7/unit loss.

Throughput evaluation: $38 (offer) > $25 (TVC) → **Accept**, order generates:

$$\Delta T = (\$38 - \$25) \times 500 = \$13 \times 500 = \$6{,}500 \text{ additional Throughput}$$

Since no Operating Expense increase is required (idle capacity absorbs the order) and no existing production is displaced, this $6,500 flows directly to Net Profit — a result the traditional fully-absorbed evaluation would have foregone entirely by rejecting the order.

### Case 2: Special Order Consumes the Constraint

If fulfilling the order requires time on the binding constraint, accepting it necessarily displaces some quantity of regular production, creating a genuine opportunity cost — the same logic developed under Make or Buy Decisions Using Throughput Logic for constraint-consuming items.

**Decision rule**:

$$\text{Accept if: } \left(\frac{\text{Special Order Price} - TVC_{order}}{\text{Constraint Time per Unit}}\right) > \left(\frac{T}{CU}\right)_{\text{displaced regular product}}$$

In words: the special order's own T/CU must exceed the T/CU of whatever regular production it would displace. If it does not clear this bar, accepting the order destroys more Throughput (by displacing higher-value regular production) than it adds.

**Worked Example**: Continuing the constraint scenario where Machine Z is fully subscribed and the lowest-ranked regular product currently being displaced (at the margin) has T/CU = $5.00/min. A special order offers $70/unit for a product requiring 10 minutes of Machine Z time, with TVC of $30/unit.

$$\text{Special Order T/CU} = \frac{\$70 - \$30}{10} = \frac{\$40}{10} = \$4.00/\text{min}$$

Since $4.00/min (special order) < $5.00/min (displaced regular product), **reject the order** — even though $70 exceeds the order's TVC and might appear profitable on a simple contribution-margin basis, accepting it would displace regular production worth $5.00/min, resulting in a net Throughput loss of $1.00/min × 10 min = $10 per unit accepted.

### Decision Procedure

```mermaid
flowchart TD
    A[Special order or discount price offer received] --> B{Does fulfilling the order require time on the binding constraint?}
    B -- No, spare capacity available --> C[Compute Special Order Price minus TVC of the order]
    C --> D{Result positive?}
    D -- Yes --> E[Accept - adds Throughput with no offsetting displacement]
    D -- No --> F[Reject - price below variable cost, destroys value]
    B -- Yes, uses constraint time --> G[Compute Special Order T/CU = Price minus TVC, divided by constraint minutes per unit]
    G --> H[Identify T/CU of the regular product currently displaced at the margin]
    H --> I{Special Order T/CU greater than displaced product's T/CU?}
    I -- Yes --> J[Accept - order generates more Throughput per constraint-minute than what it displaces]
    I -- No --> K[Reject - order destroys more Throughput than it creates]
```

### Critical Qualifications and Risk Factors

Throughput logic's permissive pricing floor in Case 1 is powerful but carries real risks that must be actively managed, not ignored:

- **Market segmentation and price integrity**: Accepting a below-list-price special order from a customer or channel that overlaps with the regular customer base risks **price erosion** — regular customers learning of or demanding the discounted price, undermining the entire pricing structure. The Throughput calculation assumes the special order is genuinely incremental and does not cannibalize regular-price sales; this assumption requires active market segmentation (different geography, different brand, different customer segment, different order characteristics) to hold. [Inference: the practical safeguards required to maintain this segmentation are a matter of commercial judgment and market structure, not prescribed by the Throughput Accounting calculation itself.]
- **Capacity assumed idle may not remain idle**: The Case 1 calculation assumes the resource used has genuine excess capacity for the relevant period. If demand for regular products subsequently rises, or if the special order recurs and becomes ongoing rather than one-time, the resource may itself become constrained, converting what was a Case 1 decision into a Case 2 decision after the fact.
- **Below-TVC prices are never justified by this framework**: Regardless of idle capacity, an order priced below Totally Variable Cost destroys value on every unit and should be rejected outright; Throughput Accounting's permissiveness applies only to prices between TVC and fully absorbed cost, not below TVC.
- **Precedent and negotiating dynamics**: Repeated below-list pricing to the same customer can establish an expectation of continued discounting, a strategic/behavioral consideration outside the scope of the single-order financial calculation and requiring separate commercial judgment.
- **Fixed cost step-changes**: As in the make-or-buy analysis, if accepting the order requires overtime, additional shifts, temporary labor, or any other increase in Operating Expense, that incremental OE must be subtracted from the Throughput gain before determining whether the order remains profitable:

$$\text{Net Profit Impact} = \Delta T - \Delta OE$$

### Discount Pricing as a General Case

Discount pricing decisions on regular (non-special-order) volume follow the identical logic, distinguished only by scope: a blanket discount applied to ongoing regular volume affects the *entire* Throughput stream for that product rather than an incremental order, and should be evaluated by comparing total Throughput at the discounted price and expected resulting volume against total Throughput at the current price and current volume — accounting for whether the discount is expected to expand volume (and if so, whether that expansion consumes constraint capacity) or merely reduce margin on existing volume.

$$\Delta T_{discount} = \left[(\text{New Price} - TVC) \times \text{New Volume}\right] - \left[(\text{Old Price} - TVC) \times \text{Old Volume}\right]$$

If the constraint is binding and the discount is expected to increase volume beyond current constraint-allocated capacity, the incremental volume must be evaluated against its T/CU relative to whatever it would displace, exactly as in Case 2 above.

### Comparative Summary

| Scenario | Traditional Floor | Throughput Accounting Floor | Risk if Traditional Floor Used |
| --- | --- | --- | --- |
| Order uses idle (non-constrained) capacity | Fully absorbed unit cost | Totally Variable Cost | Profitable orders rejected — foregone Throughput |
| Order uses constrained capacity | Fully absorbed unit cost | Opportunity cost of displaced regular production (via T/CU comparison) | Orders accepted that destroy more Throughput than they add |
| Order priced below TVC | N/A — already rejected under any method | Reject | N/A — both methods agree |

**Related Topics**

- Market segmentation and price erosion risk in incremental pricing decisions
- Opportunity cost of constraint time as applied to make-or-buy decisions
- Fixed cost step-changes and their effect on incremental order evaluation
- Long-run pricing strategy versus short-run special order evaluation
- Capacity Constrained Resources and their role in determining which case applies