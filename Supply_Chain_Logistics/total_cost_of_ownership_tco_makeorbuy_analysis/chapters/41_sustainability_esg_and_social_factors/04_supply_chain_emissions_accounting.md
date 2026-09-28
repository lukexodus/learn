## Supply Chain Emissions Accounting


### Overview

Supply Chain Emissions Accounting is the measurement and attribution of greenhouse gas emissions occurring across an organization's upstream and downstream value chain, rather than solely within its own operational boundary. For Total Cost of Ownership (TCO) and Make-or-Buy analysis, this discipline is what makes the emissions consequence of outsourcing visible: emissions that disappear from an organization's direct operational footprint under a "Buy" decision typically reappear as supply chain emissions rather than being eliminated.

### The GHG Protocol Scope Framework (Refresher)

A brief refresher, since supply chain emissions accounting is built directly on this framework: the GHG Protocol Corporate Standard divides emissions into three scopes.

- **Scope 1**: direct emissions from sources owned or controlled by the organization (e.g., on-site fuel combustion).
- **Scope 2**: indirect emissions from purchased electricity, steam, heating, or cooling.
- **Scope 3**: all other indirect emissions occurring in the organization's value chain — both upstream (purchased goods and services, capital goods, transportation) and downstream (use of sold products, end-of-life treatment).

Supply chain emissions accounting is primarily concerned with **Scope 3**, which for most organizations — particularly those procuring services rather than manufacturing physical goods — represents the largest and least directly controllable share of total emissions.

### Scope 3 Categories Relevant to Make-or-Buy

The GHG Protocol defines 15 Scope 3 categories; the following are most directly relevant to outsourcing and Make-or-Buy decisions:

- **Category 1 – Purchased Goods and Services**: emissions embedded in the goods or services procured from vendors, directly capturing the emissions consequence of a "Buy" decision.
- **Category 2 – Capital Goods**: emissions embedded in purchased equipment or infrastructure, relevant when comparing capital-intensive "Make" alternatives against service-based "Buy" alternatives.
- **Category 4 – Upstream Transportation and Distribution**: relevant when offshoring shifts production or processing to more distant locations, increasing logistics-related emissions.
- **Category 11 – Use of Sold Products**: relevant for organizations whose Make-or-Buy decision affects a product ultimately sold to end customers, where the emissions from *using* that product occur downstream.

### Calculation Approaches

**Spend-Based Method**

- Emissions estimated by multiplying the monetary value of a purchase by an industry-average emissions factor (e.g., kg $CO_2e$ per dollar spent in a given sector). Lowest data burden, but also lowest precision — two vendors selling functionally identical services can receive the same estimated emissions purely because they fall under the same spend category, regardless of actual efficiency differences.

**Average-Data Method**

- Uses activity data (e.g., kWh consumed, units produced) combined with secondary industry-average emissions factors rather than pure spend, improving precision over the spend-based method while still not requiring vendor-specific primary data.

**Supplier-Specific Method**

- Uses primary emissions data disclosed directly by the vendor for the specific goods or services procured — highest precision, but dependent on vendor transparency and data quality, which vary substantially across the market.

$$E_{supply\ chain} = \sum_{i} A_i \cdot EF_i$$

Where $A_i$ is the activity data for supply chain component $i$ (spend amount, physical quantity, or energy use, depending on method) and $EF_i$ is the corresponding emissions factor. The method used for $EF_i$ determines the accuracy tier of the resulting estimate, and mixing methods across different vendors in the same comparison should be disclosed explicitly since it introduces inconsistent precision into the comparison.

### Supply Chain Emissions Accounting Workflow

```mermaid
flowchart TD
    A[Define Value Chain Boundary] --> B[Identify Relevant Scope 3 Categories]
    B --> C[Category 1: Purchased Goods/Services]
    B --> D[Category 2: Capital Goods]
    B --> E[Category 4: Upstream Transport]
    B --> F[Other Applicable Categories]
    C --> G{Data Availability}
    D --> G
    E --> G
    F --> G
    G -->|Vendor Primary Data| H[Supplier-Specific Method]
    G -->|Activity Data Only| I[Average-Data Method]
    G -->|Spend Data Only| J[Spend-Based Method]
    H --> K[Aggregate Emissions Estimate]
    I --> K
    J --> K
    K --> L[Feed into Carbon-Adjusted TCO Model]
```

### Make-or-Buy Implications

A defining characteristic of supply chain emissions accounting in the Make-or-Buy context is that outsourcing does not reduce total emissions by default — it reclassifies them from the procuring organization's Scope 1/2 into its Scope 3, and simultaneously makes them the vendor's Scope 1/2. Whether total value-chain emissions increase, decrease, or stay flat under a Buy decision depends entirely on the relative efficiency of the vendor's operations compared to the organization's own, which must be assessed empirically rather than assumed.

[Inference: Because Scope 3 data is harder to verify and frequently estimated via spend-based methods, organizations comparing Make versus Buy alternatives often have asymmetric confidence in their emissions estimates — higher confidence in a Make alternative's Scope 1/2 data than in a Buy alternative's Scope 3-derived estimate — which should be treated as a stated limitation of the comparison rather than resolved by assuming the less-certain estimate is accurate.]

### Key Points

- Supply chain emissions accounting is the direct technical mechanism connecting outsourcing decisions to an organization's broader emissions disclosure obligations (e.g., under CSRD, CDP reporting, or science-based target commitments).
- The **spend-based method**, while common due to low data requirements, can materially misrepresent the actual emissions difference between vendors and should be treated as a screening-level estimate rather than a decision-grade figure for close Make-or-Buy comparisons.
- Double-counting risk exists across organizational boundaries: a vendor's Scope 1 emissions become the client's Scope 3 emissions, meaning value-chain-wide emissions totals should not be summed across independent organizations' disclosures without adjusting for this overlap.
- Data quality hierarchies (supplier-specific > average-data > spend-based) should be documented alongside any Make-or-Buy recommendation, since the confidence level of the emissions comparison affects how much weight it should carry relative to financial TCO factors.
- Emerging mandatory disclosure regimes are increasing pressure on vendors to provide supplier-specific emissions data, which is expected to improve the precision of Buy-side estimates in supply chain emissions accounting over time, though the pace and consistency of this improvement varies by sector and jurisdiction.

### Example

An organization evaluating whether to build a document scanning and archival capability in-house ("Make") or outsource it to a third-party document processing vendor ("Buy") accounts for supply chain emissions by: (1) calculating Scope 1/2 emissions directly for the Make alternative using metered energy data, and (2) estimating Category 1 (Purchased Goods and Services) Scope 3 emissions for the Buy alternative, first using a spend-based estimate as a screening step, then requesting supplier-specific data from the shortlisted vendor to refine the estimate. If the vendor cannot provide supplier-specific data, the organization documents that the Buy-side emissions figure carries lower confidence than the Make-side figure, and reflects this uncertainty in the final carbon-adjusted TCO comparison rather than treating both estimates as equally reliable.

### Related Topics

- GHG Protocol Scope 1/2/3 Accounting Standards
- Carbon Pricing and Internal Carbon Prices
- Life Cycle Assessment Integration Methodology
- Corporate Sustainability Reporting Directive (CSRD) and Mandatory Scope 3 Disclosure
- Vendor Emissions Data Verification and Third-Party Assurance