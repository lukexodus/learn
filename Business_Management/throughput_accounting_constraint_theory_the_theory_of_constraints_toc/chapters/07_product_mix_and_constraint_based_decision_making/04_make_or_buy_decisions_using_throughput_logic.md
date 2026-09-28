## Make or Buy Decisions Using Throughput Logic

### Overview

Make-or-buy decisions — whether to manufacture a component or product internally versus purchasing it from an external supplier — are traditionally evaluated by comparing the fully absorbed internal production cost per unit against the external purchase price. Throughput Accounting rejects this comparison as decision-irrelevant in a constrained system, and instead evaluates make-or-buy decisions in terms of their effect on system Throughput relative to how much of the binding constraint's capacity each option consumes. The correct framework depends critically on whether the item in question, if made internally, would consume time on the system's constraint.

### Why Fully Absorbed Cost Comparison Is the Wrong Method

The traditional approach computes:

$$\text{Internal Unit Cost} = \text{Direct Material} + \text{Direct Labor} + \text{Allocated Overhead}$$

and compares this figure directly against the external purchase price, buying externally whenever the purchase price is lower than the fully absorbed internal cost. This method inherits the same structural flaw addressed under TOC critiques of cost driver allocation logic: allocated overhead reflects an average historical cost, not the marginal, decision-relevant cash consequence of the make-or-buy choice. If the resources generating that overhead (indirect labor, depreciation, facility costs) do not actually change in total when the item is bought instead of made, then including allocated overhead in the comparison systematically biases the decision toward buying, even when making the item is genuinely the more profitable system-level choice.

**Key Point**: The decision-relevant question is not "what does this item cost to make, fully allocated?" but "what happens to system Throughput and Operating Expense if we make this item versus if we buy it?"

### Case 1: The Item Does Not Consume the Constraint

If the component in question is produced on a resource with spare capacity (not the binding constraint), making it internally has **no opportunity cost** in terms of forgone Throughput elsewhere in the system, because no other product's production is displaced.

**Decision rule**: Compare the **cash outlay** of making versus buying directly:

$$\text{Make if: } TVC_{make} < \text{Purchase Price}$$

Where $TVC_{make}$ is the totally variable cost of making the item internally (materials and any other cost that genuinely varies with each unit produced) — explicitly *excluding* allocated fixed overhead, since that overhead does not change based on this decision. If direct labor and machine capacity are already paid for as fixed Operating Expense and have idle capacity, the marginal cost of making one more unit is close to just its material cost, which is almost always lower than an external supplier's price (since the supplier must recover their own overhead and margin).

**Worked Example**: A component costs $8 in direct material to make internally, on a machine with substantial idle capacity. Fully absorbed internal cost (including allocated overhead) is calculated at $22/unit. An external supplier offers the component at $15/unit.

Traditional fully-absorbed comparison: $15 (buy) < $22 (make) → **Buy** appears cheaper.

Throughput logic comparison: $8 (TVC to make) < $15 (buy) → **Make** is actually cheaper, because the $14 of allocated overhead in the $22 figure does not represent cash that would actually be saved by buying — that overhead (plant depreciation, indirect labor, etc.) continues to be paid regardless of this component's sourcing decision, assuming no resulting change in fixed capacity commitments.

$$\Delta \text{Cash Flow (Make vs. Buy)} = \text{Purchase Price} - TVC_{make} = \$15 - \$8 = \$7/\text{unit saved by making}$$

### Case 2: The Item Consumes the Constraint

If making the item internally requires time on the system's binding constraint, the calculation changes fundamentally: making the item now has a genuine **opportunity cost**, because every minute of constraint time devoted to this item is a minute not available to produce whatever else could have been produced on that constraint.

**Decision rule**: Compare the cost of buying against the **opportunity cost of the Throughput forgone** by using constraint time to make the item instead of producing the next-best-ranked product:

$$\text{Opportunity Cost of Making} = \text{Constraint Time Required} \times \left(\frac{T}{CU}\right)_{\text{next-best displaced product}}$$

**Buy if**: $\text{Purchase Price} - TVC_{make} < \text{Opportunity Cost of Making}$

In words: if the *cash premium* paid to an external supplier is *less than* the Throughput sacrificed by tying up the constraint making the item instead of the next-best product, buying is the more profitable system-level choice — even if the external price is nominally higher than the item's direct material cost.

**Worked Example**: Continuing the T/CU ranking example from Ranking and Selecting Product Mix Through a Bottleneck, where Machine X is the binding constraint and Product B was the lowest-ranked product at T/CU = $4.00/min (partially unfulfilled due to constraint scarcity). Suppose the component under consideration would require 5 minutes of Machine X time to make internally, at a material cost ($TVC_{make}$) of $8, versus an external purchase price of $15.

$$\text{Opportunity Cost of Making} = 5 \text{ min} \times \$4.00/\text{min} = \$20$$

(using $4.00/min as the T/CU of the next-best-displaced product, Product B, since Machine X capacity is fully subscribed and any use of it displaces Product B production)

$$\text{Cash premium to buy} = \$15 - \$8 = \$7$$

Since $7 (cash premium to buy) < $20 (opportunity cost of making), **buying is the correct decision** — even though buying costs $7 more per unit in cash terms than making, this is far less costly than the $20 of Throughput sacrificed by consuming 5 minutes of the scarce Machine X capacity that could otherwise generate $20 producing Product B.

**Key Point**: This result is the reverse of Case 1's typical conclusion, and the reversal is entirely explained by whether the item competes for constraint time. This is the central insight of applying Throughput logic to make-or-buy: the same nominal cash cost comparison can yield opposite correct decisions depending solely on constraint consumption.

### Decision Procedure

```mermaid
flowchart TD
    A[Component or product under make-or-buy evaluation] --> B{Does making it internally consume time on the system's binding constraint?}
    B -- No, uses only non-constrained resources with spare capacity --> C[Compare Totally Variable Cost of making vs Purchase Price directly]
    C --> D{TVC_make less than Purchase Price?}
    D -- Yes --> E[Make internally]
    D -- No --> F[Buy externally]
    B -- Yes, requires constraint time --> G[Identify next-best-ranked product displaced by using constraint time]
    G --> H[Compute Opportunity Cost = constraint time required times T/CU of displaced product]
    H --> I[Compute Cash Premium to Buy = Purchase Price minus TVC_make]
    I --> J{Cash Premium to Buy less than Opportunity Cost of Making?}
    J -- Yes --> K[Buy externally - frees constraint capacity for higher-value use]
    J -- No --> L[Make internally - opportunity cost of buying's alternative use is lower]
```

### Additional Considerations Beyond the Core Comparison

- **Fixed cost step-changes**: The Case 1 assumption that overhead "does not change" only holds if the decision does not trigger a step-change in fixed capacity (e.g., buying eliminates enough internal volume to justify closing a production line and reducing Operating Expense, or making requires purchasing new equipment). Where such step-changes are plausible, the incremental change in Operating Expense must be added explicitly to the comparison rather than assumed away.
- **Quality, reliability, and strategic factors**: The Throughput-based comparison addresses only the financial dimension of the decision. Supplier reliability, lead time variability, intellectual property exposure, and strategic sourcing considerations are outside the scope of this financial model and require separate qualitative evaluation. [Inference: the relative weight given to these qualitative factors versus the quantitative Throughput comparison is a management judgment call not prescribed by Throughput Accounting theory itself.]
- **Freeing constraint capacity has compounding value**: In Case 2, buying does more than avoid a nominal loss — it frees constraint time that can be redirected toward the highest-T/CU use identified in the current ranking, meaning the true benefit of buying should be evaluated against the *actual* next-best use available at decision time, which requires the ranking to be current (per the constraint migration caveat under Multiple Constraint and Combined Constraint Scenarios).
- **Re-evaluate if the constraint changes**: Because Case 2's opportunity cost figure depends entirely on which resource is currently binding and which product is currently displaced, a make-or-buy decision reached under one constraint configuration is not stable if the constraint subsequently migrates elsewhere; the comparison should be re-run rather than treated as permanent.

### Comparative Summary

| Scenario | Relevant Comparison | Overhead Treatment |
| --- | --- | --- |
| Item does not use the constraint | $TVC_{make}$ vs. Purchase Price | Excluded — irrelevant to the decision |
| Item uses the constraint | Cash premium to buy vs. Opportunity cost of constraint time (via T/CU of displaced product) | Excluded from both sides; opportunity cost replaces allocated cost |
| Traditional (fully absorbed) approach | Fully absorbed unit cost vs. Purchase Price | Included — source of decision distortion in both cases above |

**Related Topics**

- Opportunity cost as the decision-relevant substitute for allocated overhead
- Constraint migration's effect on the stability of make-or-buy conclusions
- Special order acceptance decisions under Throughput logic
- Capacity investment ("Elevate") decisions versus outsourcing as constraint-relief strategies
- Totally Variable Cost definition and its boundary cases (outsourced processing, commissions)