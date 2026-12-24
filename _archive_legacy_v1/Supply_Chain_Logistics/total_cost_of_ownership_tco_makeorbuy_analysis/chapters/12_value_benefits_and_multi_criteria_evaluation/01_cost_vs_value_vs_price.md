## Cost vs Value vs Price

### Overview

Cost, value, and price are three distinct economic constructs that are frequently conflated in casual business discussion but must be rigorously separated in Total Cost of Ownership (TCO) and Make-or-Buy analysis. Conflating them leads to systematic analytical errors — most commonly, comparing a vendor's *price* against internal *cost* as if they were equivalent measures, or selecting the lowest-*price* option while ignoring differences in *value* delivered. A disciplined make-or-buy evaluation requires tracking all three constructs separately and understanding the relationships and gaps between them.

### Core Definitions

| Construct | Definition | Perspective |
| --- | --- | --- |
| **Cost** | The total resources consumed (monetary and otherwise) to produce, acquire, and operate something over its lifecycle | Producer/acquirer-internal, objective, accounting-based |
| **Price** | The amount charged by a seller/vendor in exchange for a good or service | Market-facing, transactional, set by the seller |
| **Value** | The worth or benefit derived by the buyer/user, relative to their needs, net of what they give up to obtain it | Buyer-subjective, benefit-based, context-dependent |

$$\text{Value} = \text{Perceived Benefit} - \text{Price Paid}$$



$$\text{Vendor Margin} = \text{Price} - \text{Vendor's Cost}$$

These are related but structurally independent quantities: price is not cost plus a fixed markup in any simple universal sense, and value is not simply the inverse of price — two buyers can derive very different value from the identical price and identical underlying cost structure, depending on their specific needs and alternatives.

---

### Cost: The Producer/Acquirer-Side Construct

Cost in a TCO context is comprehensive and lifecycle-oriented, encompassing:

$$TCO = C_{acquisition} + C_{operating} + C_{maintenance} + C_{disposal} - V_{residual}$$

**Key Points**

- Cost is what the *organization* actually expends — for the "Make" option, this includes direct labor, materials, overhead allocation, capital depreciation, and internal opportunity cost; for the "Buy" option, cost includes the vendor's price plus all internal costs of managing, integrating, and supporting the vendor relationship (switching costs, contract administration, vendor management overhead).
- A critical distinction in make-or-buy analysis: for the "Buy" option, **price is a major cost component but is not the entire cost** — the full "Buy" cost also includes internal costs (procurement, integration, ongoing vendor management) that a price-only comparison omits entirely.

---

### Price: The Market/Transactional Construct

Price is set by the seller and reflects the seller's own cost structure, desired margin, competitive positioning, and perceived customer willingness to pay — not necessarily any direct relationship to the buyer's internal cost of the alternative.

#### Price-Setting Methods (Vendor Side)

| Method | Basis |
| --- | --- |
| Cost-plus pricing | Vendor's cost + target margin |
| Value-based pricing | Vendor prices according to buyer's perceived value, not vendor's cost |
| Competitive/market pricing | Benchmarked against competitor pricing |
| Dynamic/usage-based pricing | Varies with volume, timing, or consumption |

**Key Points**

- Because vendors frequently use value-based pricing, a vendor's price can be *higher* than their own cost by a wide margin when the buyer's alternative (in-house build) is expensive or slow — meaning price is not a reliable proxy for the vendor's underlying cost structure, and cannot be reverse-engineered into vendor cost without additional information.
- In make-or-buy negotiations, understanding that vendor price may be value-based (anchored to what the buyer would otherwise pay to "Make") rather than cost-plus is important context — it explains why vendor price does not fall proportionally even when the vendor's own costs decline.

---

### Value: The Buyer-Side Construct

Value is inherently perspective-dependent and reflects the net benefit the acquiring organization receives, which extends beyond the financial cost/price comparison to include:

- **Functional value**: does the solution meet technical/operational requirements
- **Strategic value**: does the solution preserve or build strategic capability, competitive differentiation, or core competency
- **Risk-adjusted value**: value net of the risk exposure the option introduces (see risk-adjusted discount rates and contingency reserve concepts)
- **Time value**: value of faster time-to-capability (a "Buy" option is frequently faster to deploy than "Make")
- **Optionality value**: value of retained flexibility (see real options analysis) — a vendor contract with an exit clause carries more value than an otherwise identical contract without one, even at the same price

$$\text{Net Value} = \sum(\text{Functional} + \text{Strategic} + \text{Risk-Adjusted} + \text{Time} + \text{Optionality Value}) - TCO$$



---

### The Relationship Triangle

```mermaid
flowchart TD
    A[Vendor Cost] -->|Vendor Margin| B[Price]
    B -->|Buyer Pays Price, Incurs Additional Internal Costs| C[Buyer's Total Cost of Ownership]
    D[Buyer's Perceived Benefit] -->|Net of TCO| E[Value to Buyer]
    C --> E
    F[Internal Make Cost] -->|Direct, No Margin Layer| C
    E --> G{Make-or-Buy Decision}
    C --> G
```

**Key Points**

- The "Make" option skips the vendor margin layer entirely — internal cost is not marked up — but this does not automatically make "Make" cheaper, since internal costs frequently carry hidden inefficiencies, lower scale economics, and opportunity costs that an efficient vendor's price may not include despite their margin.
- The central analytical task of make-or-buy TCO analysis is comparing **Buyer's TCO for "Buy" (price + internal management cost)** against **Buyer's TCO for "Make" (fully-loaded internal cost)** — never comparing raw vendor price against internal cost directly, since this omits the internal cost components on the "Buy" side.

---

### Worked Example: Why Price-Only Comparison Misleads

**Scenario:** A firm compares outsourcing IT helpdesk support (vendor price: $300,000/year) versus running it in-house ($280,000/year in direct staff cost).

**Naive price-only comparison:** In-house appears cheaper by $20,000/year.

**Full TCO comparison, correctly separating cost, price, and value:**

| Component | Buy (Vendor) | Make (In-house) |
| --- | --- | --- |
| Vendor price / direct labor cost | $300,000 | $280,000 |
| Internal vendor management overhead | $25,000 | — |
| Recruitment/training/turnover cost | — | $35,000 |
| Management/supervisory overhead | $10,000 | $40,000 |
| Software/tooling licenses | Included in price | $18,000 |
| **Total TCO** | **$335,000** | **$373,000** |

Once internal cost components on both sides are correctly included, "Buy" is actually cheaper by $38,000/year — the naive price-only comparison reversed the correct conclusion.

**Value dimension:** Beyond the corrected TCO comparison, the firm should separately assess value factors — e.g., does the vendor offer 24/7 coverage (functional value) that in-house staffing cannot match at the same cost, or does in-house support preserve institutional knowledge (strategic value) that a vendor relationship risks eroding? These value dimensions are not captured in either TCO figure and require separate qualitative or multi-criteria evaluation.

---

### Distinguishing the Three Constructs in Practice

| Question | Construct Being Assessed |
| --- | --- |
| "What does the vendor charge us?" | Price |
| "What does it actually cost us, all-in, to use this vendor?" | Cost (Buyer's TCO for Buy) |
| "What does it cost us to build and run this ourselves?" | Cost (Buyer's TCO for Make) |
| "Is what we get worth what we give up, given our specific needs?" | Value |
| "Could we negotiate a better price for the same underlying vendor cost structure?" | Price (relative to vendor's cost/margin) |

**Key Points**

- A common negotiation insight: understanding the *gap* between vendor price and vendor's underlying cost (i.e., vendor margin) is useful leverage in price negotiations, but is analytically separate from the buyer's own TCO comparison — a buyer can negotiate price down without ever knowing the vendor's true cost structure, using competitive benchmarking or value-based counter-arguments instead.
- Value assessment often requires multi-criteria evaluation frameworks (weighted scoring models, MCDA) rather than a single dollar figure, since strategic and risk-adjusted value dimensions frequently resist direct monetization.

### Common Pitfalls

- **Comparing vendor price directly against internal cost** without adding the "Buy" option's internal management/integration costs — this is the single most common analytical error in make-or-buy price comparisons.
- **Treating price as a proxy for vendor cost** and assuming price reductions are only possible if vendor costs fall, when value-based pricing means significant negotiation room may exist independent of vendor cost.
- **Selecting the lowest-price option without a corresponding value assessment**, particularly when functional, strategic, or risk-adjusted value differs materially between alternatives.
- **Ignoring that "value" is buyer-specific and non-transferable** — a vendor's marketing claims about "value delivered" reflect an average or idealized customer, not necessarily this specific buyer's actual needs and alternatives.
- **Omitting internal cost components on the "Make" side** (management overhead, opportunity cost of capital, hidden inefficiencies) while fully costing the "Buy" side, producing an artificially favorable comparison for "Make."

---

**Related Topics**

- Total Cost of Ownership Component Breakdown
- Multi-Criteria Decision Analysis (MCDA) for Sourcing Decisions
- Weighted Scoring Models for Vendor Evaluation
- Vendor Pricing Strategy and Margin Analysis
- Opportunity Cost in Make-or-Buy Decisions
- Real Options Analysis
- Strategic vs. Financial Evaluation Criteria in Sourcing Decisions
- Willingness-to-Pay and Value-Based Pricing Frameworks