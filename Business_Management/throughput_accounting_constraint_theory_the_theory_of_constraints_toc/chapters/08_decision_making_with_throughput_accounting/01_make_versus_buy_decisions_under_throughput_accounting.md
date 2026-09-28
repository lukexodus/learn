## Make versus Buy Decisions under Throughput Accounting

### Overview

Make-versus-buy (also "make-or-buy") is a recurring operational decision: whether a component, subassembly, or service should be produced internally using the organization's own resources, or purchased externally from a supplier. Traditional cost accounting evaluates this decision using **full absorption costing** — comparing the external purchase price to an internally calculated "cost" per unit that includes allocated overhead. Throughput Accounting (TA) rejects this allocation-based approach and instead evaluates the decision through its impact on system-level **Throughput (T)**, particularly in relation to the system's constraint.

### Core Definitions (Throughput Accounting)

- **Throughput (T)**: $T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$, where TVC is cost that varies strictly with each unit sold (typically raw materials and purchased components — not labor, not overhead).
- **Investment/Inventory (I)**: Money tied up in inventory, equipment, and other assets the organization owns.
- **Operating Expense (OE)**: All money spent to turn Investment into Throughput — labor, rent, utilities, depreciation — treated as a fixed periodic sum rather than allocated per unit.
- **Net Profit (NP)**: $NP = T - OE$
- **Return on Investment (ROI)**: $ROI = NP / I$

**Key Points**

- Under TA, direct labor and overhead are treated as OE — largely fixed in the short term — not as per-unit variable costs. This is the central departure from traditional cost accounting, which allocates labor and overhead per unit and can therefore make an internally-made part appear more or less "expensive" than it truly is at the margin.
- The make-versus-buy decision under TA is fundamentally a question of: *does making this component in-house consume constraint capacity that could otherwise generate more throughput elsewhere?*

### The Traditional Cost Accounting Approach (and Its Flaw)

Traditional approaches typically compute a **fully absorbed unit cost** for the in-house-made item:

$$\text{Unit Cost} = \text{Direct Material} + \text{Direct Labor} + \text{Allocated Overhead}$$

This is then compared directly to the supplier's quoted price. If the supplier's price is lower than the fully absorbed cost, the traditional conclusion is "buy."

**Key Points**

- This comparison implicitly assumes that overhead and labor costs will actually disappear if the part is outsourced — which is rarely true in the short-to-medium term, since most labor and overhead are fixed or step-fixed, not per-unit variable.
- Allocated overhead is a bookkeeping artifact (spread via a chosen allocation base, e.g., machine-hours or labor-hours) and does not necessarily represent cash that would be saved by buying externally.
- This mismatch between accounting cost and actual cash-flow/capacity impact is the primary criticism TOC practitioners raise against using absorption costing for make-versus-buy decisions.

### The Throughput Accounting Approach

TA reframes the decision around two questions:

1. **Does the constraint (the bottleneck) sit on the routing of the part in question?**
2. **What is the opportunity cost of using constraint time to make the part in-house, versus freeing that time for other constraint-consuming products?**

**Decision Rule — Part does NOT require constraint capacity:**

If the in-house manufacturing route for the component does not consume time on the system's constraint (bottleneck) resource, then the relevant comparison is simply:

$$\text{Make if: } \text{Purchase Price} > \text{Totally Variable Cost of Making In-House}$$

Since OE does not change materially either way (no constraint capacity is freed for alternative use), the decision reduces to a straightforward cash-cost comparison, excluding allocated overhead.

**Decision Rule — Part DOES require constraint capacity:**

If manufacturing the part in-house consumes time on the constraint, the calculation must include the **opportunity cost of lost throughput** from other products that could have used that same constraint time.

$$\text{Effective Cost of Making} = \text{TVC}_{\text{make}} + \left(\text{Constraint Time Used} \times T/CU_{\text{best alternative}}\right)$$

Where $T/CU$ (Throughput per Constraint-Unit, e.g., throughput per constraint-minute) represents the throughput rate of the best-forgone alternative use of that constraint time — typically the product with the highest $T/CU$ that would otherwise run on the constraint.

**Key Points**

- If $\text{Purchase Price} < \text{Effective Cost of Making}$ (TVC of making plus the opportunity cost of constraint time), buying is favored — because using the constraint to make this part sacrifices more throughput elsewhere than the cash saved by not paying the purchase price.
- Conversely, if the constraint has idle/excess capacity available for this component's routing, opportunity cost is effectively zero, and the decision again reduces to comparing purchase price against totally variable cost only.
- This means the *same* make-or-buy question can have opposite correct answers depending on the current utilization state of the constraint — a decision that traditional fixed unit-cost accounting cannot capture, since it does not distinguish constraint from non-constraint resources.

### Worked Example

Assume:

- Component X can be purchased externally for $50/unit.
- Making Component X in-house has a totally variable cost (raw material only) of $20/unit.
- Manufacturing Component X in-house requires 10 minutes of time on the system's constraint resource.
- The constraint is currently fully utilized producing Product Y, which generates $T/CU = \$4$ per constraint-minute (i.e., $40 of throughput per 10 minutes).

**Example**

- Effective cost of making in-house $= \$20 + (10 \text{ min} \times \$4/\text{min}) = \$20 + \$40 = \$60$
- Compare to purchase price: $50
- Since $50 (buy) < $60 (effective cost of make), **buy is the correct decision** — even though the naive material-cost comparison ($20 make vs. $50 buy) would have suggested making it in-house is far cheaper.

This result is often counterintuitive to managers trained in traditional costing, and is one of the most commonly cited illustrations of Throughput Accounting's practical value.

### Decision Flow

```mermaid
flowchart TD
    A["Component requires make/buy decision (svg_diagram)"] --> B{"Does making it in-house<br/>consume constraint time?"}
    B -->|No| C["Compare Purchase Price<br/>vs. Totally Variable Cost only"]
    B -->|Yes| D{"Is constraint fully utilized<br/>by higher-priority products?"}
    D -->|No, idle capacity exists| C
    D -->|Yes| E["Compute Effective Cost =<br/>TVC + (Constraint Time × Best-Alternative T/CU)"]
    E --> F{"Purchase Price vs.<br/>Effective Cost"}
    F -->|Purchase Price Lower| G["BUY"]
    F -->|Effective Cost Lower| H["MAKE"]
    C --> I{"Purchase Price vs. TVC"}
    I -->|Purchase Price Lower| G
    I -->|TVC Lower| H
```

### Additional Considerations

**Key Points**

- **Capacity elasticity of OE**: If outsourcing a large enough volume of work would allow the organization to actually eliminate a shift, a machine, or a labor contract (a genuine step-reduction in OE), that OE change must be included in the analysis — TA does not ignore OE, it simply refuses to *allocate* it per unit artificially; real changes in OE remain fully relevant.
- **Quality, lead time, and supplier reliability**: TA's calculation addresses the financial dimension of the decision; qualitative constraints (supplier dependability, IP protection, quality control, lead-time variability feeding into buffer sizing) remain necessary complementary factors and are not captured by the $T$, $I$, $OE$ formulas alone. [Inference: these qualitative factors are widely cited in TOC literature as necessary supplements to the financial calculation, though they fall outside the strict throughput accounting formalism itself.]
- **Non-constraint capacity is not "free" in an unlimited sense**: even though idle non-constraint time carries no opportunity cost in the current period, sustained increases in volume can shift which resource is the constraint (a phenomenon TOC calls a "moving constraint" or "wandering bottleneck"), so make-or-buy decisions should be periodically re-evaluated rather than treated as permanent.
- **Interaction with the Five Focusing Steps**: the make-versus-buy decision is a direct application of Step 2 ("Exploit the constraint") — since buying frees constraint time for the exploitation of higher-$T/CU$ products, and Step 3 ("Subordinate everything else") — since non-constraint make/buy decisions should be subordinated to whatever policy maximizes throughput at the constraint.

### Conclusion

Throughput Accounting reframes make-versus-buy from a static, allocation-driven unit-cost comparison into a dynamic, capacity-aware decision centered on the constraint. The correct decision depends not on an isolated "cost per unit" figure but on whether the constraint resource is involved in production and, if so, what alternative throughput that constraint time is capable of generating. This often reverses conclusions reached under traditional absorption costing, particularly for components whose manufacture consumes scarce constraint capacity.

**Related Topics**

- Throughput per Constraint-Unit ($T/CU$) Ranking and Product Mix Optimization
- The Five Focusing Steps applied to Capacity Decisions
- Opportunity Cost in Constraint-Based Decision Making
- Moving/Wandering Constraints and Re-evaluation Cadence
- Traditional Cost Accounting vs. Throughput Accounting: A Comparative Framework
- Outsourcing Strategy and Strategic vs. Tactical Constraint Management