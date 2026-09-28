## Relationship Between Make or Buy and TCO


### Definition and Scope

The Relationship Between Make or Buy and TCO addresses how Total Cost of Ownership methodology serves as the primary quantitative engine underlying make-or-buy decisions, while also clarifying the important respects in which the two frameworks are distinct rather than identical. TCO provides the disciplined cost-comparison mechanics that make a rigorous make-or-buy evaluation possible; make-or-buy provides the strategic decision context (core competency, capacity, supply risk, organizational boundary) that determines how TCO results should be interpreted and acted upon. Neither framework substitutes for the other, and conflating them — treating a favorable TCO comparison as automatically decisive, or invoking strategic considerations to avoid rigorous TCO analysis altogether — is a recurring source of poor make-or-buy decision quality.

### Why TCO Is Necessary But Not Sufficient for Make-or-Buy Decisions

**TCO Provides the Quantitative Foundation**

Every dimension of a make-or-buy comparison ultimately requires cost quantification, and TCO methodology is what makes that quantification rigorous rather than superficial. A naive make-or-buy comparison based on unit price or direct labor/material cost alone systematically misrepresents the true economics of internal production versus external purchase, since it typically excludes capital cost, overhead absorption, quality/risk cost, and opportunity cost that a properly constructed TCO model captures on both sides of the comparison.

$$TCO_{make} = C_{capital} + C_{direct\ labor} + C_{direct\ material} + C_{overhead\ absorption} + C_{quality/rework} + C_{opportunity\ of\ capital}$$



$$TCO_{buy} = Unit\ Price \times Volume + C_{transaction/procurement} + C_{quality\ inspection} + C_{logistics/freight} + C_{inventory\ carrying} + C_{supply\ risk\ premium}$$

**Make-or-Buy Determines What the TCO Comparison Should Even Include**

Conversely, the make-or-buy strategic context determines which cost elements are actually relevant to include in a given comparison and how those results should be weighted against non-cost factors. A component genuinely essential to core competency may warrant internal production even at a materially unfavorable TCO gap, since the make-or-buy analysis recognizes strategic value the TCO calculation itself does not capture in monetary terms. TCO tells you the cost difference; make-or-buy analysis tells you how much that cost difference should matter given the specific activity's strategic character.

### The Combined Analytical Sequence

```mermaid
flowchart TD
    A[Define decision unit:<br/>Product, Component, Process,<br/>Service, or Function] --> B[Apply core vs. non-core<br/>classification]
    B --> C[Build TCO model for<br/>Make alternative]
    B --> D[Build TCO model for<br/>Buy alternative]
    C --> E[Compare TCO_make<br/>vs. TCO_buy]
    D --> E
    E --> F{Does lower-TCO option<br/>align with core/non-core<br/>classification?}
    F -- Yes, aligned --> G[Proceed with<br/>TCO-favored option]
    F -- No, conflict --> H{Is the activity<br/>genuinely Core?}
    H -- Yes --> I[Accept TCO premium;<br/>proceed with Make<br/>as strategic investment]
    H -- No --> J[Re-examine whether<br/>TCO model omitted a<br/>real strategic cost/risk]
    J --> K{Does re-examination<br/>reveal a legitimate<br/>omitted factor?}
    K -- Yes --> L[Revise TCO model to<br/>include the factor;<br/>re-compare]
    K -- No --> G
    L --> E
```

### Structural Differences Between TCO Analysis and Make-or-Buy Analysis

| Dimension | TCO Analysis | Make-or-Buy Analysis |
| --- | --- | --- |
| Primary question | "What is the total lifecycle cost of this option?" | "Should this activity be performed internally or externally?" |
| Scope | Can apply to a single option in isolation (e.g., TCO of a single supplier's offer) | Inherently comparative — requires at least two alternatives (make vs. buy) |
| Output | A quantified cost figure or comparison | A directional decision, informed by but not limited to cost |
| Incorporates strategic factors | Only insofar as they can be monetized (e.g., a risk premium) | Explicitly incorporates non-monetized strategic factors (core competency, IP exposure) alongside cost |
| Time orientation | Typically full asset/product lifecycle | Often shorter-horizon for the specific comparison, though may extend to full lifecycle when capital assets are involved |

### Where TCO Modeling for Make-or-Buy Diverges from Generic TCO Modeling

While the underlying TCO discounted-cash-flow methodology is structurally identical, make-or-buy TCO comparisons require particular attention to several considerations that a single-option TCO exercise (e.g., comparing two supplier quotes) does not need to address:

**1. Capital Investment and Opportunity Cost of Capital (Make Side Only)**

The Make alternative typically requires capital investment not present in the Buy alternative, requiring explicit treatment of the time value and opportunity cost of that capital — capital committed to internal production capacity is capital unavailable for alternative uses, and this opportunity cost should be reflected via the discount rate or an explicit capital charge:

$$Opportunity\ Cost_{capital} = C_{capital} \times r_{hurdle}$$

Where $r_{hurdle}$ reflects the organization's cost of capital or minimum acceptable return threshold — omitting this charge systematically understates the true cost of the Make alternative relative to Buy.

**2. Overhead Absorption and Allocation Methodology (Make Side Only)**

Internal production cost estimates frequently rely on overhead allocation formulas (allocating a share of factory or corporate overhead to the specific product/component under evaluation) that can distort the true incremental cost of the make-or-buy decision if not handled carefully:

$$Incremental\ TCO_{make} \neq Fully\ Allocated\ TCO_{make}$$

A rigorous make-or-buy TCO comparison should distinguish between overhead that would genuinely be eliminated if the activity were bought externally (avoidable/incremental overhead) versus overhead that would persist regardless of the make-or-buy decision because it supports other activities (unavoidable/fixed overhead) — including unavoidable overhead in the make-side comparison as though it were eliminable overstates the true savings from a Buy decision.

**3. Capacity Utilization Sensitivity (Make Side Only)**

Because Make alternatives typically involve fixed capital costs spread across production volume, the make-side TCO is inherently more sensitive to volume/capacity utilization assumptions than the Buy alternative, whose unit price is typically less sensitive to the buying organization's own volume (though it may still benefit from volume-based pricing tiers as covered under purchasing leverage):

$$Unit\ Cost_{make}(V) = \frac{Fixed\ Cost}{V} + Variable\ Cost_{make}$$

This volume-sensitivity is precisely what underlies breakeven analysis in quantitative make-or-buy methodology, and is a structural feature of the Make-side TCO calculation specifically, not typically a comparably significant factor on the Buy side.

**4. Transaction and Relationship Cost (Buy Side Only)**

The Buy alternative's TCO must capture transaction costs largely absent from the Make alternative — supplier search and qualification cost, contract negotiation, ongoing supplier relationship management, quality audit and inspection cost, and the risk-adjusted cost of potential supply disruption — directly reflecting the transaction cost economics theoretical foundation underlying make-or-buy analysis generally.

### Worked Example: Isolating the Make-or-Buy-Specific TCO Adjustments

A company is evaluating whether to bring a currently-outsourced metal bracket component in-house, currently purchased at $4.10/unit, 180,000 units/year.

**Naive comparison (commonly the first estimate produced)**:

| Cost Element | Buy (current) | Make (naive estimate) |
| --- | --- | --- |
| Unit price/direct cost | $4.10 | $2.85 (direct labor + material only) |
| **Naive conclusion** | — | Make appears to save $1.25/unit |

**Rigorous make-or-buy TCO comparison, incorporating the adjustments above**:

| Cost Element | Buy | Make |
| --- | --- | --- |
| Unit price/direct cost | $4.10 | $2.85 |
| Capital investment ($1.4M equipment, 8-year life) amortized/unit at 180,000 units/year | — | $0.97 |
| Opportunity cost of capital (10% hurdle rate on unamortized capital) allocated/unit | — | $0.31 |
| Avoidable overhead (only overhead genuinely eliminated if bought) | — | $0.42 |
| Transaction/procurement cost (supplier management, quality audit) | $0.18 | — |
| Inventory carrying cost differential (Make requires larger safety stock buffer for internal production variability) | $0.05 | $0.14 |
| **Rigorous TCO total** | **$4.33** | **$4.69** |

$$Naive\ Conclusion: Make\ saves\ \$1.25/unit \quad \text{vs.} \quad Rigorous\ Conclusion: Buy\ saves\ \$0.36/unit$$

[Inference] This pattern — where a naive direct-cost-only comparison favors Make, but a rigorous TCO comparison incorporating capital cost, opportunity cost, and overhead reverses the conclusion toward Buy — is a commonly observed and frequently cited outcome in make-or-buy case analysis, precisely because direct labor and material costs are the most visible and easily estimated cost elements while capital opportunity cost and overhead absorption are less visible and more easily omitted from an initial, less rigorous estimate; the specific direction and magnitude of the naive-versus-rigorous gap is case-specific, however, and rigorous analysis sometimes confirms rather than reverses the naive conclusion.

### Relationship to Broader Make-or-Buy and TCO Framework

- **Definition and Scope of Make or Buy Decisions** establishes that Cost Comparison (necessarily TCO-based to be rigorous) is one of several core dimensions evaluated alongside strategic, capacity, and risk considerations — this discipline elaborates specifically on how that TCO comparison should be constructed for make-or-buy purposes
- **Core vs. Non-Core Activities** provides the framework for determining how much weight a TCO gap should carry relative to strategic considerations when the two point in different directions
- **Triggers for Make or Buy Reviews** frequently manifest as changes to specific TCO input assumptions (cost structure triggers, demand/volume triggers) that warrant rebuilding the TCO model with updated data
- **Quantitative Make-or-Buy Breakeven Analysis** (a related, more specialized topic) applies the volume-sensitivity property of make-side TCO discussed here to derive the specific volume threshold at which Make and Buy TCO are equal

### Common Pitfalls in Applying TCO to Make-or-Buy Decisions

- Comparing a Make alternative's direct cost only against a Buy alternative's full quoted unit price, omitting capital cost, opportunity cost, and overhead on the Make side — the single most common analytical error in make-or-buy TCO comparison
- Allocating unavoidable/fixed overhead to the Make-side comparison as though it would be eliminated by a Buy decision, overstating the apparent savings from outsourcing
- Failing to adjust the TCO comparison for capacity utilization sensitivity, presenting a single-point estimate that would change materially under different volume assumptions
- Treating a favorable TCO result as automatically decisive without considering whether the activity's core competency status or supply risk profile should override a marginal cost advantage
- Conversely, invoking strategic or core-competency arguments to avoid constructing a rigorous TCO model at all, when even strategic decisions benefit from understanding the magnitude of the cost premium being accepted
- Omitting Buy-side transaction and relationship management costs (procurement staff time, supplier audits, contract administration), understating the true cost of the Buy alternative and biasing the comparison toward Buy

### **Related Topics**

- Definition and Scope of Make or Buy Decisions
- Core vs. Non-Core Activities
- Quantitative Make-or-Buy Breakeven Analysis
- Triggers for Make or Buy Reviews
- Capital Budgeting and Opportunity Cost of Capital
- Overhead Allocation Methodology and Avoidable vs. Unavoidable Cost
- Transaction Cost Economics and Asset Specificity Theory
- Life Cycle Cost Optimization Tradeoffs