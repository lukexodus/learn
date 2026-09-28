## Core Terminology and Glossary


### Overview

This glossary consolidates the terminology used throughout TCO and Make-or-Buy analysis. Terms are grouped by functional category rather than alphabetically, to reinforce conceptual relationships. Cross-references to prior chapter items are included where relevant.

### Foundational Terms

**Total Cost of Ownership (TCO)**

The sum of all direct and indirect costs associated with acquiring, deploying, operating, maintaining, and disposing of an asset or system across a defined time horizon.

**Cost of Acquisition**

The initial cost required to obtain an asset or right to use a system, including purchase price, licensing fees, and initial hardware/software costs. Excludes costs incurred after the transaction.

**Direct Costs**

Costs explicitly and traceably attributable to the asset or system, such as license fees, hardware purchase price, and vendor support contracts.

**Indirect Costs**

Costs incurred as a consequence of the asset or system but not directly billed for it, such as internal staff time, productivity loss during transition, or opportunity cost.

**Hidden Costs**

A subset of indirect or deferred costs that are not apparent at the time of acquisition and are commonly omitted from initial cost comparisons (e.g., data migration effort, unplanned downtime, mandatory future upgrades).

**Lifecycle**

The full duration an asset or system is owned and used, from acquisition through operation to disposal or decommissioning. TCO models are scoped to a defined lifecycle or analysis horizon.

### Time-Value and Financial Terms

**Time Horizon**

The defined period over which a TCO analysis projects costs (e.g., 3 years, 5 years). Selection of horizon materially affects which cost categories dominate the comparison.

**Discount Rate**

The interest rate used to convert future costs into present-value terms, reflecting the time value of money and the opportunity cost of capital.

**Present Value (PV)**

The current-day value of a future cost or cash flow, calculated by discounting it back using the discount rate.

$$PV = \frac{FV}{(1 + r)^n}$$

Where $FV$ is future value, $r$ is the discount rate, and $n$ is the number of periods.

**Net Present Value (NPV)**

The sum of all discounted cash flows (costs and, where relevant, benefits) over the analysis horizon, expressed in present-day currency terms.

**Depreciation**

The systematic allocation of an asset's acquisition cost over its useful life, reflecting the decline in value due to usage, age, or obsolescence. Common methods include straight-line and declining-balance depreciation.

**Residual Value / Salvage Value**

The estimated value of an asset at the end of the analysis horizon, typically from resale, trade-in, or scrap value. Subtracted from total cost in TCO models where applicable.

### Cost Category Terms

**Capital Expenditure (CapEx)**

Upfront investment in long-term assets, typically capitalized on the balance sheet and depreciated over time (e.g., hardware purchase, infrastructure build-out).

**Operating Expenditure (OpEx)**

Ongoing costs incurred to operate an asset or system, typically expensed in the period incurred (e.g., subscription fees, utilities, support contracts).

**Implementation Cost**

Costs associated with deploying a system into production, including installation, configuration, data migration, and integration with existing systems.

**Maintenance Cost**

Ongoing costs to keep a system or asset functional and current, including patches, upgrades, repairs, and preventive maintenance.

**Support Cost**

Costs associated with vendor or internal technical support, often structured as tiered contracts (e.g., standard, premium, 24/7).

**Training Cost**

Costs associated with equipping personnel to use or maintain a new system or asset, including formal training programs and productivity loss during the learning curve.

**Decommissioning Cost / End-of-Life Cost**

Costs incurred when retiring an asset or system, including data migration out, secure data destruction, contract termination fees, and physical disposal.

**Contingency Cost**

A budgeted allowance for unplanned or risk-related costs (e.g., security incidents, compliance penalties, unplanned outages), typically estimated as a percentage of other cost categories.

### Decision-Framework Terms

**Make-or-Buy Analysis**

A decision framework comparing the cost, risk, and strategic implications of producing/building a capability internally ("make") versus procuring it from an external vendor ("buy").

**Switching Cost**

The cost incurred when moving from one system, vendor, or asset to another, including data migration, retraining, and contract exit penalties. High switching cost increases the stakes of an initial decision.

**Vendor Lock-In**

A condition where switching cost or technical dependency on a specific vendor becomes prohibitively high, reducing future negotiating leverage and flexibility.

**Materiality Threshold**

A defined cost or budget-percentage level above which a decision is considered significant enough to warrant formal analysis (e.g., full TCO modeling), as distinguished from Item "When TCO Analysis Is Worth the Effort."

**Sensitivity Analysis**

A technique for testing how changes in key assumptions (discount rate, cost growth, time horizon) affect the output ranking of a cost comparison, used to assess model robustness.

**Return on Investment (ROI)**

A ratio measuring the expected benefit of an investment relative to its cost, typically used alongside TCO when the decision also involves expected value or revenue impact, not cost alone.

$$ROI = \frac{\text{Net Benefit}}{\text{Cost of Investment}} \times 100\%$$

### Glossary Cross-Reference Table

| Term | Category | Related Term(s) |
| --- | --- | --- |
| TCO | Foundational | Lifecycle, Direct Costs, Indirect Costs |
| Hidden Costs | Foundational | Indirect Costs, Contingency Cost |
| Discount Rate | Time-Value | Present Value, NPV |
| NPV | Time-Value | Present Value, Discount Rate |
| CapEx / OpEx | Cost Category | Acquisition Cost, Maintenance Cost |
| Switching Cost | Decision-Framework | Vendor Lock-In, Make-or-Buy Analysis |
| Materiality Threshold | Decision-Framework | Sensitivity Analysis |
| ROI | Decision-Framework | TCO, NPV |

### Illustrative Diagram: Terminology Relationship Map (svg_diagram)

```mermaid
flowchart TD
    A[Total Cost of Ownership] --> B[Direct Costs]
    A --> C[Indirect Costs]
    C --> D[Hidden Costs]
    A --> E[Time Horizon]
    E --> F[Discount Rate]
    F --> G[Present Value]
    G --> H[Net Present Value]
    B --> I[CapEx]
    B --> J[OpEx]
    J --> K[Maintenance Cost]
    J --> L[Support Cost]
    A --> M[Make-or-Buy Analysis]
    M --> N[Switching Cost]
    N --> O[Vendor Lock-In]
    A --> P[Materiality Threshold]
    P --> Q[Sensitivity Analysis]
```

**Key Points**

- Foundational terms (TCO, direct/indirect/hidden costs, lifecycle) define the scope of analysis
- Time-value terms (discount rate, present value, NPV) govern how future costs are compared in present-day terms
- Cost category terms (CapEx, OpEx, maintenance, support, training, decommissioning) define the line items populating a TCO model
- Decision-framework terms (make-or-buy, switching cost, vendor lock-in, materiality threshold, sensitivity analysis, ROI) connect TCO output to organizational decisions

**Related Topics**

- Discount Rate Selection Methodology
- CapEx vs. OpEx Classification Rules in Accounting
- Sensitivity Analysis Techniques for Cost Models
- Make-or-Buy Decision Frameworks
- TCO vs. ROI vs. NPV: Distinctions and Complementary Use
- Depreciation Methods and Their Impact on TCO Modeling