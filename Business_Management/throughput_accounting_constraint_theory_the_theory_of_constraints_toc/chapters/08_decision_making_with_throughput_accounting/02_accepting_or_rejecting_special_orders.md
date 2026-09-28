## Accepting or Rejecting Special Orders

### Overview

A "special order" decision arises when a customer (often a one-time or non-recurring buyer) offers to purchase a batch of product at a price different from — typically lower than — the organization's normal selling price, frequently in excess of normal demand or outside standard channels (e.g., a private-label deal, an export order, or a bulk one-off purchase). Traditional cost accounting often rejects such orders reflexively if the offered price falls below fully absorbed unit cost. Throughput Accounting (TA) instead evaluates the decision based on its net effect on system Throughput, Investment, and Operating Expense — frequently reversing the traditional conclusion.

### Core Definitions (Throughput Accounting)

- **Throughput (T)**: $T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$ — TVC includes only costs that vary strictly with each additional unit (raw material, purchased components, sales commissions directly tied to the unit, outbound freight per unit, etc.).
- **Operating Expense (OE)**: money spent to convert Investment into Throughput — labor, overhead, rent, depreciation — treated as a largely fixed periodic sum, not allocated per unit.
- **Net Profit (NP)**: $NP = T - OE$

**Key Points**

- Under TA, a special order is evaluated by the **incremental Throughput** it generates minus any **incremental OE** it requires (e.g., overtime, additional shifts, expedited freight specific to the order) — not by comparing its price against a fully absorbed unit cost that includes allocated fixed overhead.
- Because most OE does not change with a single additional order (it is fixed in the relevant short-term horizon), a special order priced below normal price — even below traditional "full cost" — can still increase Net Profit, provided it generates positive incremental Throughput and does not require significant incremental OE.

### The Traditional Cost Accounting Pitfall

Traditional analysis often compares the special order's offered price against a fully absorbed unit cost:

$$\text{Fully Absorbed Cost} = \text{Direct Material} + \text{Direct Labor} + \text{Allocated Fixed Overhead}$$

If the offered price is below this figure, the order is rejected as "unprofitable."

**Key Points**

- This comparison assumes that rejecting the order avoids the allocated overhead — which it typically does not, since that overhead is a fixed periodic cost that is spent regardless of whether the special order is accepted.
- The result is a systematic bias toward rejecting orders that would, in reality, have contributed positive Net Profit — a well-documented distortion arising from absorption costing's per-unit allocation of costs that are not actually driven by individual units.

### The Throughput Accounting Decision Framework

**Step 1 — Determine whether the order requires constraint capacity.**

Examine the special order's production routing to determine whether it consumes time on the system's constraint (bottleneck) resource.

**Step 2 — Case A: Sufficient non-constraint and constraint capacity exists (no capacity conflict).**

If existing capacity — including constraint capacity — can absorb the special order without displacing any existing sales, the decision reduces to:

$$\text{Accept if: } \Delta T = (\text{Special Order Price} - \text{TVC per unit}) \times \text{Volume} > \Delta OE$$

Since $\Delta OE$ is frequently zero or minimal (no new hires, no overtime, no new equipment), nearly any order priced above its totally variable cost increases Net Profit.

**Step 3 — Case B: The order requires constraint capacity that is otherwise fully utilized.**

If accepting the order requires displacing existing constraint-consuming production, the relevant comparison includes opportunity cost:

$$\text{Effective Throughput of Special Order} = \left(\text{Price} - \text{TVC}\right) \text{ vs. displaced product's } T/CU \times \text{Constraint Time Required}$$

Where $T/CU$ (Throughput per Constraint-Unit, e.g., per constraint-minute) represents the throughput rate the constraint would otherwise generate on the displaced product.

**Decision rule:** Accept the special order only if its own $T/CU$ (throughput generated per unit of constraint time consumed) exceeds the $T/CU$ of the production it would displace; otherwise the order destroys more throughput than it creates, even at a seemingly attractive price.

### Worked Example — No Capacity Conflict

Assume:

- Normal selling price: $100/unit; TVC: $40/unit; normal $T$ = $60/unit.
- Special order: 500 units at $55/unit, using idle non-constraint and idle constraint capacity.
- No incremental OE required (existing staff and equipment absorb the order within normal working hours).

**Example**

- Incremental $T$ per unit = $55 − $40 = $15
- Total incremental $T$ = 500 × $15 = $7,500
- Incremental OE = $0
- Incremental Net Profit = $7,500

Even though $55 is well below the $100 normal price — and likely also below a fully absorbed unit cost that includes allocated overhead — the order is unambiguously profitable under TA, since it uses otherwise-idle capacity and generates positive Throughput with no added OE.

### Worked Example — Constraint Capacity Conflict

Assume:

- The constraint is fully utilized producing Product Y, generating $T/CU = \$5$/constraint-minute.
- A special order for Product Z requires 8 constraint-minutes per unit and is offered at a price yielding $T = \$32$/unit (i.e., $T/CU = \$4$/constraint-minute).

**Example**

- Product Y's $T/CU$ ($5/min) exceeds the special order's $T/CU$ ($4/min).
- Accepting the special order would displace Product Y production, destroying $5 of throughput per constraint-minute to gain only $4 — a net throughput loss of $1 per constraint-minute displaced.
- **Reject** the special order at this price, or negotiate a higher price sufficient to raise its $T/CU$ above $5/minute before accepting.

### Decision Flow

```mermaid
flowchart TD
    A["Special order received (svg_diagram)"] --> B{"Does fulfilling it require<br/>constraint capacity?"}
    B -->|No, uses only idle<br/>non-constraint capacity| C["Compare Price vs. TVC<br/>and any incremental OE"]
    B -->|Yes, constraint is involved| D{"Is constraint capacity<br/>currently idle/available?"}
    D -->|Yes, idle capacity exists| C
    D -->|No, fully utilized| E["Compute Special Order's T/CU"]
    E --> F{"Special Order T/CU vs.<br/>Displaced Product's T/CU"}
    F -->|Special Order Higher| G["ACCEPT<br/>(displace lower T/CU product)"]
    F -->|Displaced Product Higher| H["REJECT<br/>(or renegotiate price)"]
    C --> I{"ΔT > ΔOE?"}
    I -->|Yes| G
    I -->|No| H
```

### Additional Considerations

**Key Points**

- **Price erosion / market segmentation risk**: accepting a special order at a discounted price carries a qualitative risk that existing full-price customers become aware of the discount and demand similar pricing, or that the discounted price becomes the new expected baseline — this risk is not captured by the $T$, $I$, $OE$ calculation and must be assessed separately, often by ensuring the special order is genuinely segmented (different geography, different brand, different channel) from normal sales. [Inference: this qualitative caveat is a standard supplementary consideration raised alongside TA-based special order analysis in TOC literature, though its magnitude is context-specific and not part of the throughput calculation itself.]
- **Step-function OE changes**: if the special order's volume is large enough to require genuinely new fixed costs (e.g., an additional shift, new equipment, additional warehouse space), those step-increases in OE must be included in $\Delta OE$ and compared against the incremental $T$ generated — the order can still be accepted if $\Delta T > \Delta OE$, but the calculation must account for the real OE change rather than an allocated portion of existing OE.
- **Capacity signals for medium-term planning**: repeated special-order opportunities that are rejected due to constraint saturation may signal that elevating constraint capacity (TOC's Step 4, "Elevate the constraint") would unlock genuine profit growth — turning a one-off tactical rejection into an input for a longer-term capacity investment decision.
- **Interaction with the Five Focusing Steps**: special order evaluation is a direct application of Step 2 ("Exploit the constraint," ensuring the constraint's limited time is allocated to the highest-$T/CU$ use) and, when no constraint conflict exists, an application of Step 3 ("Subordinate everything else" — non-constraint resources should be used to generate any positive throughput available, since their idle time has no opportunity cost).

### Conclusion

Throughput Accounting evaluates special orders through their marginal effect on system Throughput and Operating Expense rather than through comparison against a fully absorbed unit cost. When idle capacity — particularly idle constraint capacity — exists, orders priced above totally variable cost are almost always profitable to accept, even well below normal pricing. When the order competes for scarce constraint capacity, the decision hinges on comparing the order's own throughput-per-constraint-unit against that of the production it would displace. This reframing frequently reverses conclusions reached under traditional absorption-costing analysis, which tends to systematically and incorrectly reject profitable special orders.

**Related Topics**

- Throughput per Constraint-Unit ($T/CU$) Ranking and Product Mix Optimization
- Make versus Buy Decisions under Throughput Accounting
- Opportunity Cost in Constraint-Based Decision Making
- The Five Focusing Steps: Exploit and Subordinate
- Relevant Costing vs. Full Absorption Costing
- Elevating the Constraint: When to Invest in Additional Capacity