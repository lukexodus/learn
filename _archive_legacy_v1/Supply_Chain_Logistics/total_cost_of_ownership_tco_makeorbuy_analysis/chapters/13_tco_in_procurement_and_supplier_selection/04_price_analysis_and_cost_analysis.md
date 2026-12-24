## Price Analysis and Cost Analysis


### Overview

Price Analysis and Cost Analysis are two distinct, complementary techniques used in procurement to evaluate whether a supplier's proposed price is fair and reasonable. Although often mentioned together, they rely on fundamentally different data sources and analytical logic: price analysis compares a proposed price against external market benchmarks, while cost analysis examines the individual cost elements that make up the proposed price. Understanding when to apply each — and how they integrate with broader Total Cost of Ownership (TCO) and supplier comparison frameworks — is foundational to sound procurement decision-making.

### Price Analysis

#### Definition

Price analysis is the process of examining and evaluating a proposed price without evaluating the separate cost elements and profit that make it up, relying instead on comparison against other pricing data points. It answers the question: "Is this price reasonable, based on what similar things sell for?"

#### When Price Analysis Is Appropriate

**Key Points**

- Commercial, off-the-shelf (COTS) items with established market prices
- Competitive bidding environments with multiple qualified bidders
- Items with a demonstrable price history from prior purchases
- Situations where cost breakdown data is unavailable or the supplier is unwilling to disclose it

#### Price Analysis Techniques

| Technique | Description |
| --- | --- |
| Competitive Price Comparison | Comparing prices received from multiple bidders responding to the same solicitation |
| Historical Price Comparison | Comparing the proposed price against prices previously paid for the same or similar item, adjusted for inflation/escalation |
| Published Price Lists/Catalog Comparison | Comparing against publicly available list prices or published market indices |
| Parametric/Rough Order of Magnitude Estimating | Using cost-estimating relationships (e.g., cost per square foot, cost per unit of capacity) to sanity-check a quoted price |
| Independent Government/Internal Cost Estimate | Comparing the quoted price against an internally developed estimate prepared before receiving bids |

#### Price Analysis Formula (Historical Comparison Example)

$$P_{adjusted} = P_{historical} \times (1 + i)^t$$

Where $P_{historical}$ is a previously paid price, $i$ is the applicable inflation or escalation rate, and $t$ is the number of periods elapsed since the historical price was recorded.

### Cost Analysis

#### Definition

Cost analysis is the review and evaluation of the individual cost elements and proposed profit that make up a supplier's price, typically requiring the supplier to submit a detailed cost breakdown. It answers a different question: "What does it actually cost this supplier to produce/deliver this, and is the resulting price — including profit margin — reasonable?"

#### When Cost Analysis Is Appropriate

**Key Points**

- Sole-source or limited-competition procurements where price analysis alone cannot establish reasonableness (no comparable market data exists)
- High-value, custom, or complex acquisitions (e.g., custom software development, specialized equipment)
- Contract modifications or change orders where the underlying cost structure needs re-validation
- Situations required by regulation or organizational policy (e.g., certain public-sector procurements above a defined dollar threshold)

#### Cost Analysis Components

A typical supplier cost breakdown examined during cost analysis includes:

1. **Direct Materials** — raw materials and components
2. **Direct Labor** — labor hours × labor rate for production/delivery
3. **Overhead/Indirect Costs** — allocated facility, equipment, and administrative overhead
4. **General and Administrative (G&A) Expenses** — corporate-level overhead allocation
5. **Profit/Fee** — the supplier's margin above cost

$$P_{proposed} = C_{materials} + C_{labor} + C_{overhead} + C_{G\&A} + \pi$$

Where $\pi$ represents the supplier's proposed profit or fee.

#### Cost Analysis Techniques

| Technique | Description |
| --- | --- |
| Cost Element Breakdown Review | Line-by-line evaluation of each proposed cost element for reasonableness |
| Should-Cost Analysis | Independently modeling what the item should cost to produce, used as a benchmark against the supplier's proposed cost breakdown |
| Labor Rate Verification | Comparing proposed labor rates against published wage data or labor market benchmarks |
| Overhead Rate Audit | Reviewing the supplier's overhead allocation methodology for reasonableness and consistency |
| Profit/Fee Reasonableness Analysis | Evaluating proposed profit margin against industry norms, risk level, and contract type |

### Comparative Summary: Price Analysis vs. Cost Analysis

| Dimension | Price Analysis | Cost Analysis |
| --- | --- | --- |
| Data Required | Market/comparable prices | Detailed supplier cost breakdown |
| Applicable When | Competitive market exists | Limited/no competition, sole-source, complex custom work |
| Analytical Focus | External comparison | Internal cost element validation |
| Supplier Disclosure Burden | Low | High (requires certified cost data in many contexts) |
| Typical Use Case | COTS goods, competitive bids | Custom development, sole-source contracts, high-value modifications |
| Regulatory Trigger | Rarely mandated | Often mandated above certain dollar thresholds in public procurement |

### Decision Framework: Choosing Between Price and Cost Analysis

```mermaid
flowchart TD
    A[Receive Proposed Price] --> B{Is there adequate price competition or reliable market comparables?}
    B -->|Yes| C[Perform Price Analysis]
    B -->|No| D{Is detailed cost breakdown data available or obtainable?}
    D -->|Yes| E[Perform Cost Analysis]
    D -->|No| F[Request Certified Cost/Pricing Data from Supplier]
    F --> E
    C --> G{Price Determined Reasonable?}
    E --> H{Cost Structure and Profit Determined Reasonable?}
    G -->|Yes| I[Proceed with Award]
    G -->|No| J[Negotiate or Re-solicit]
    H -->|Yes| I
    H -->|No| J
```

### Worked Example: Price Analysis via Competitive Comparison

**Example**

An organization solicits bids for 500 units of a standard office chair.

| Bidder | Quoted Unit Price |
| --- | --- |
| Supplier A | $85 |
| Supplier B | $92 |
| Supplier C | $78 |
| Supplier D | $140 |

**Output**

Three of four bids cluster between $78–$92, suggesting this range reflects the reasonable market price for this item. Supplier D's quote of $140 (roughly 51–79% above the other bids) would be flagged during price analysis as a potential outlier requiring clarification — either an error in the bid, a difference in specification/quality not apparent in the base comparison, or an unreasonably high price that should prompt negotiation or exclusion from further consideration.

### Worked Example: Cost Analysis via Element Breakdown

**Example**

A sole-source supplier proposes $240,000 for a custom software integration project, with the following cost breakdown submitted for review:

| Cost Element | Proposed Amount |
| --- | --- |
| Direct Labor (1,600 hours × $95/hr) | $152,000 |
| Direct Materials/Licensing | $18,000 |
| Overhead (35% of direct labor) | $53,200 |
| G&A (8% of subtotal) | $18,176 |
| Profit (10% of subtotal) | $24,138 |

Reviewing the labor rate: if published market data for comparable technical labor in this domain indicates a typical range of $75–$85/hour, the proposed $95/hour rate would be flagged during cost analysis as potentially above market, warranting negotiation or justification from the supplier (e.g., specialized expertise not reflected in general market rates).

[Inference] Whether a labor rate premium is ultimately justified depends on factors such as the specific technical specialization required and the supplier's demonstrated track record — cost analysis identifies the deviation from benchmark data but does not by itself determine whether the deviation is unreasonable; this typically requires additional negotiation or documentation from the supplier.

### Integration with TCO and Supplier Comparison

Both price analysis and cost analysis feed into the "Base Purchase Price" and related cost components used in broader Total Cost of Acquisition and Total Cost of Ownership models. Establishing that a quoted price or cost structure is reasonable is a prerequisite step before that price is used as a reliable input to a full TCO-based supplier comparison — a TCO model built on an unreasonably inflated or unvalidated base price will produce a misleading total cost conclusion regardless of how rigorously the remaining lifecycle cost components are modeled.

### Common Pitfalls

- **Applying price analysis where no true competition exists**: Comparing quotes from bidders who are not genuinely independent, or where only one realistic bidder exists, produces a false sense of market validation.
- **Treating cost analysis as purely mechanical**: Cost breakdown review requires judgment about reasonableness (e.g., is the proposed overhead rate consistent with the supplier's actual cost structure), not just verification that the arithmetic sums correctly.
- **Ignoring specification differences**: Price outliers may reflect genuine differences in quality, warranty terms, or specifications rather than unreasonable pricing — price analysis should account for like-for-like comparability before concluding a price is unreasonable.
- **Over-relying on historical price without escalation adjustment**: Comparing a current quote against an unadjusted historical price from several years prior, without applying an appropriate inflation/escalation factor, can produce a misleading reasonableness conclusion.
- **Skipping cost analysis when required by policy**: In regulated public-sector environments, failing to perform mandated cost analysis above applicable dollar thresholds can create compliance and audit risk independent of whether the price itself was reasonable.

**Conclusion**

Price Analysis and Cost Analysis represent two distinct but complementary approaches to establishing price reasonableness in procurement. Price analysis relies on external market comparison and is well-suited to competitive, standardized purchases, while cost analysis examines internal cost structure and is necessary when competition is limited or the acquisition is complex and custom. Both serve as a validation layer that precedes and supports the base cost inputs used in Total Cost of Acquisition and Total Cost of Ownership models, ensuring that downstream lifecycle cost comparisons are built on a foundation of reasonable, defensible pricing.

**Related Topics**

- Total Cost of Acquisition Components
- Total Cost Approach to Purchasing
- Should-Cost Modeling
- Supplier Comparison Using TCO
- Certified Cost or Pricing Data requirements in public procurement
- Negotiation techniques following cost/price analysis findings