## Should Cost Modeling

### Overview

Should-Cost Modeling (also called Should-Cost Analysis) is a procurement technique in which the buying organization independently constructs an estimate of what a product, service, or project *should* cost to produce, based on a ground-up analysis of materials, labor, overhead, and reasonable profit — rather than relying solely on the supplier's quoted price. This independently derived benchmark is then used to evaluate supplier proposals, identify pricing gaps, and inform negotiation strategy. Should-Cost Modeling is a foundational technique referenced throughout cost analysis, price reasonableness determination, and Total Cost of Ownership (TCO) validation.

### Purpose and Positioning

**Key Points**

- Provides an independent, defensible benchmark against which supplier-quoted prices can be evaluated, rather than relying purely on competitive bidding or historical price comparison.
- Particularly valuable in sole-source, limited-competition, or highly customized procurements where traditional price analysis (market comparison) is not feasible.
- Serves as the analytical foundation for Cost Analysis, providing the buyer's own cost-element estimate to compare against the supplier's submitted cost breakdown.
- Can reveal not just whether a price is "fair" relative to the market, but whether it reflects genuine cost efficiency or contains embedded inefficiency, excess margin, or scope misalignment.
- [Confirmed] Should-Cost Modeling is a recognized technique in strategic sourcing, defense/aerospace procurement, and complex capital equipment acquisition, where sole-source conditions are common.

### Should-Cost Modeling vs. Related Techniques

| Technique | Basis | Key Question |
| --- | --- | --- |
| Price Analysis | External market comparison | "What do others charge for this?" |
| Cost Analysis | Supplier's submitted cost breakdown | "What does the supplier say it costs them?" |
| Should-Cost Modeling | Buyer's independent ground-up estimate | "What *should* this reasonably cost to produce?" |
| Total Cost of Ownership | Full lifecycle cost (acquisition + ownership) | "What is the total economic impact over the item's life?" |

Should-Cost Modeling typically feeds into Cost Analysis as the independent benchmark against which the supplier's own cost breakdown is compared, and its output can also serve as a validated input to a broader TCO model.

### Core Components of a Should-Cost Model

#### 1. Direct Material Cost Estimation

- Bill of materials (BOM) decomposition into individual components
- Market pricing for raw materials and standard components
- Material yield/waste factor assumptions

#### 2. Direct Labor Cost Estimation

- Process/task breakdown (time-and-motion or engineering-based labor hour estimates)
- Applicable labor rates by skill category and geography
- Learning curve adjustments for production efficiency gains over volume

#### 3. Manufacturing/Delivery Overhead

- Facility and equipment allocation
- Indirect labor supporting production (supervision, quality control)
- Utilities and consumables

#### 4. General and Administrative (G&A) Allocation

- Corporate overhead allocated on a reasonable basis (e.g., percentage of direct cost)

#### 5. Reasonable Profit/Margin

- Industry-typical profit margin benchmarks
- Risk-adjusted margin (higher risk/complexity may justify higher margin)

### Should-Cost Model Formula

$$C_{should} = \sum_{i=1}^{m} (Q_i \times P_i) + \sum_{j=1}^{k} (H_j \times R_j) + OH + GA + \pi_{reasonable}$$

Where:

- $Q_i$ = quantity of material component $i$, $P_i$ = market price of component $i$
- $H_j$ = estimated labor hours for task $j$, $R_j$ = applicable labor rate for task $j$
- $OH$ = allocated manufacturing/delivery overhead
- $GA$ = allocated general and administrative expense
- $\pi_{reasonable}$ = benchmark-justified profit/margin

### Should-Cost Modeling Process

```mermaid
flowchart TD
    A[Define Scope of Product/Service] --> B[Decompose into Bill of Materials / Task Breakdown]
    B --> C[Estimate Material Costs from Market Pricing]
    B --> D[Estimate Labor Hours per Task]
    D --> E[Apply Market-Based Labor Rates]
    C --> F[Aggregate Direct Cost Estimate]
    E --> F
    F --> G[Apply Overhead Allocation]
    G --> H[Apply G&A Allocation]
    H --> I[Apply Reasonable Profit Margin Benchmark]
    I --> J[Derive Independent Should-Cost Estimate]
    J --> K{Compare Against Supplier Quoted Price}
    K -->|Quote Aligns Within Reasonable Range| L[Proceed with Price/Cost Acceptance]
    K -->|Quote Exceeds Should-Cost Significantly| M[Initiate Negotiation with Gap Analysis]
    M --> N[Request Supplier Cost Breakdown for Reconciliation]
    N --> O[Negotiate to Close Gap or Document Justified Variance]
```

### Worked Example: Should-Cost Model for a Manufactured Component

**Example**

A buyer needs to should-cost a custom metal bracket component, quoted by the sole-source supplier at $42.00 per unit for a 5,000-unit order.

**Material Cost Estimate**

| Material | Quantity per Unit | Market Price | Cost |
| --- | --- | --- | --- |
| Steel stock | 0.8 kg | $3.20/kg | $2.56 |
| Fasteners | 4 units | $0.15/unit | $0.60 |
| Coating/finish | 1 application | $1.10 | $1.10 |
| **Material Subtotal** |  |  | **$4.26** |

**Labor Cost Estimate**

| Process Step | Time (minutes) | Labor Rate | Cost |
| --- | --- | --- | --- |
| Cutting/forming | 6 min | $28/hr | $2.80 |
| Welding | 8 min | $32/hr | $4.27 |
| Finishing/inspection | 4 min | $26/hr | $1.73 |
| **Labor Subtotal** | 18 min |  | **$8.80** |

**Overhead and Profit**

$$C_{direct} = \$4.26 + \$8.80 = \$13.06$$



$$OH = 0.45 \times C_{direct} = 0.45 \times \$13.06 = \$5.88$$



$$GA = 0.08 \times (C_{direct} + OH) = 0.08 \times \$18.94 = \$1.52$$



$$\pi_{reasonable} = 0.12 \times (C_{direct} + OH + GA) = 0.12 \times \$20.46 = \$2.46$$



$$C_{should} = \$13.06 + \$5.88 + \$1.52 + \$2.46 = \$22.92$$

**Output**

The should-cost estimate of $22.92 per unit is substantially below the supplier's quoted price of $42.00 — a gap of $19.08, or approximately 45% above the should-cost benchmark. This gap does not automatically prove the price is unreasonable, but it identifies a specific, quantified target for negotiation and a basis for requesting the supplier's detailed cost breakdown to reconcile the difference (e.g., higher actual labor rates, additional overhead categories not modeled, tooling amortization, or excess margin).

[Inference] A should-cost gap of this magnitude would typically warrant a structured negotiation conversation rather than an assumption of bad faith on the supplier's part — legitimate factors such as proprietary tooling investment, quality certifications, or capacity constraints can justify part of the gap, and this determination requires supplier engagement rather than the should-cost model alone.

### Data Sources for Should-Cost Modeling

| Data Category | Typical Sources |
| --- | --- |
| Material pricing | Commodity indices, supplier catalogs, historical purchase data |
| Labor rates | Bureau of labor statistics equivalents, industry wage surveys, internal benchmarking |
| Process times | Engineering time studies, standard process libraries, historical production data |
| Overhead rates | Industry benchmark studies, published financial ratios for comparable manufacturers |
| Profit margin benchmarks | Industry financial reports, publicly disclosed margins of comparable companies |

### Applying Should-Cost Modeling to Services and Software (Not Just Manufactured Goods)

While should-cost modeling originated heavily in manufacturing and defense procurement, the same decomposition logic applies to services and software:

- **Services**: Decompose into labor hours by role/skill level, applicable market labor rates, and reasonable overhead/margin — directly analogous to the labor cost analysis technique described in Price Analysis and Cost Analysis.
- **Software Development**: Decompose into estimated engineering hours (using function point analysis, story point estimation, or comparable effort-estimation techniques), applicable developer/architect labor rates, and reasonable margin — used to should-cost custom software development quotes in the same manner as the IT acquisition example under Total Cost of Acquisition Components.

### Common Pitfalls

- **Outdated market pricing data**: Using stale commodity or labor rate benchmarks produces a should-cost estimate that misrepresents current market conditions, leading to unrealistic negotiation targets.
- **Ignoring legitimate cost drivers**: Failing to account for factors such as tooling amortization, minimum order quantities, or supplier-specific quality certifications can make a should-cost estimate unrealistically low.
- **Treating should-cost as a hard ceiling**: A should-cost estimate is a benchmark and negotiation tool, not necessarily the price a supplier can or should ultimately accept — over-reliance on it as an absolute target can damage supplier relationships or result in unrealistic negotiation positions.
- **Insufficient process granularity**: A should-cost model built on overly coarse task breakdowns (e.g., "assembly: 1 hour" without sub-task detail) reduces the credibility and negotiating power of the resulting estimate.
- **Static one-time use**: Building a should-cost model once and never updating it as market conditions, labor rates, or material prices shift reduces its ongoing value as a benchmarking tool, particularly for long-term or recurring procurement categories.

**Conclusion**

Should-Cost Modeling provides procurement organizations with an independent, ground-up cost benchmark that strengthens negotiation position and price reasonableness determination, particularly in sole-source or limited-competition scenarios where market-based price analysis is not feasible. By decomposing a product or service into its constituent material, labor, overhead, and margin components, buyers can identify and quantify pricing gaps, engage suppliers in structured cost reconciliation conversations, and validate cost inputs that ultimately feed into broader Total Cost of Acquisition and Total Cost of Ownership models.

**Related Topics**

- Price Analysis and Cost Analysis
- Total Cost of Acquisition Components
- Total Cost Approach to Purchasing
- Supplier Comparison Using TCO
- Learning Curve Theory in Cost Estimation
- Negotiation Strategy Following Cost/Price Analysis Findings