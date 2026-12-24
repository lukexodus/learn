## Standard Costing and Variance Analysis

### Overview

Standard costing establishes predetermined cost benchmarks against which actual costs are measured, providing the mechanism by which a TCO model's forecasted assumptions — many of which were introduced as estimation techniques earlier in this curriculum (cost drivers, escalation rates, learning curves) — can be validated against reality over time. Variance analysis is the diagnostic process that decomposes the gap between forecast and actual into specific, actionable causes.

### Definitions

**Standard Cost**: A predetermined, budgeted cost per unit of output or activity, established in advance based on expected efficient operating conditions, engineering estimates, or historical data, against which actual performance is subsequently measured.

**Variance**: The difference between standard (expected) cost and actual cost, decomposed into specific components to identify the underlying cause of the deviation.

$$\text{Total Variance} = \text{Actual Cost} - \text{Standard Cost}$$

A **favorable variance** occurs when actual cost is lower than standard (or actual revenue/output exceeds standard); an **unfavorable variance** occurs when actual cost exceeds standard.

### Components of Variance: Price and Quantity/Efficiency

Total variance for any cost category can generally be decomposed into two independent components, isolating whether a deviation was caused by paying a different rate than expected or by using a different quantity than expected:

**Price (Rate) Variance**: The portion of variance attributable to paying a different price per unit of input than the standard rate assumed.

$$\text{Price Variance} = (\text{Actual Price} - \text{Standard Price}) \times \text{Actual Quantity}$$

**Quantity (Efficiency) Variance**: The portion of variance attributable to using a different quantity of input than the standard quantity assumed, holding price constant.

$$\text{Quantity Variance} = (\text{Actual Quantity} - \text{Standard Quantity}) \times \text{Standard Price}$$



$$\text{Total Variance} = \text{Price Variance} + \text{Quantity Variance}$$

### Application to Technology TCO Contexts

While standard costing originated in manufacturing, the same decomposition applies directly to TCO cost categories once framed appropriately:

| TCO Cost Category | "Price" Component | "Quantity" Component |
| --- | --- | --- |
| Cloud compute cost | Per-unit rate charged by provider | Compute hours/units actually consumed |
| Support staffing cost | Hourly or salaried rate per support staff-hour | Number of staff-hours actually required |
| Software licensing | Per-seat license price | Number of seats actually needed/purchased |
| Development labor | Developer hourly/blended rate | Developer hours actually required to complete work |

### Worked Example

A TCO model for an in-house system's Year 1 cloud hosting standard cost was set at $0.10 per compute-hour, with a standard estimate of 100,000 compute-hours for the year, giving a standard total cost of $10,000.

Actual results: the cloud provider's effective rate came in at $0.12 per compute-hour (due to a pricing tier change), and actual consumption was 90,000 compute-hours (lower than expected due to better-than-anticipated efficiency).

$$\text{Actual Total Cost} = \$0.12 \times 90{,}000 = \$10{,}800$$



$$\text{Price Variance} = (\$0.12 - \$0.10) \times 90{,}000 = \$1{,}800 \text{ (unfavorable — paid more per unit than planned)}$$



$$\text{Quantity Variance} = (90{,}000 - 100{,}000) \times \$0.10 = -\$1{,}000 \text{ (favorable — used less than planned)}$$



$$\text{Total Variance} = \$1{,}800 - \$1{,}000 = \$800 \text{ (net unfavorable)}$$

This decomposition reveals a specific, actionable insight that the raw $800 total variance alone would not: the cost overrun was driven entirely by a rate increase, not by inefficient usage — the organization actually consumed capacity efficiently, and the corrective action should target the pricing tier or vendor negotiation, not usage discipline.

### Why Variance Decomposition Matters for TCO Model Maintenance

A TCO model is a forward-looking estimate built on assumptions (Item "Limitations and Common Misconceptions of TCO" identified assumption sensitivity as a core structural limitation). Standard costing and variance analysis provide the feedback loop that allows those assumptions to be validated and refined over the life of the model:

1. **Distinguishing rate risk from volume risk**: A large unfavorable variance could stem from an incorrect price/rate assumption (relevant to the escalation modeling in Item "Cost Inflation, Escalation, and Deflation") or an incorrect volume/driver assumption (relevant to Item "Cost Drivers and Cost Objects") — variance decomposition tells the analyst which assumption needs correction
2. **Updating future-period standards**: Persistent variances in one direction signal that the standard itself, not just a one-time deviation, needs revision for future forecasting periods
3. **Distinguishing controllable from uncontrollable variance**: A price variance driven by a vendor-wide rate increase is generally outside the organization's control, while a quantity variance driven by internal process inefficiency may be addressable through operational changes

### Illustrative Diagram: Variance Decomposition Flow (svg_diagram)

```mermaid
flowchart TD
    A[Actual Cost vs Standard Cost] --> B[Calculate Total Variance]
    B --> C[Decompose into Price Variance]
    B --> D[Decompose into Quantity/Efficiency Variance]
    C --> E{Price Variance Favorable or Unfavorable?}
    D --> F{Quantity Variance Favorable or Unfavorable?}
    E -->|Unfavorable| G[Investigate: rate increase, vendor pricing change, tier shift]
    E -->|Favorable| H[Confirm: negotiated rate improvement or lower-than-expected pricing]
    F -->|Unfavorable| I[Investigate: inefficiency, unexpected volume growth, process issue]
    F -->|Favorable| J[Confirm: efficiency gain or lower-than-expected demand]
    G --> K[Update Standard Cost Assumptions for Future Periods]
    H --> K
    I --> K
    J --> K
```

### Setting Standards: Common Approaches

| Approach | Method |
| --- | --- |
| Engineering estimate | Derived from technical specifications, vendor documentation, or capacity planning calculations |
| Historical average | Based on prior-period actual costs, adjusted for known changes |
| Benchmark/industry standard | Derived from external industry data where organization-specific history is unavailable |
| Negotiated/contractual | Directly set by a signed vendor contract rate, providing a highly reliable price standard (though quantity remains variable) |

**Key Points**

- Standard costing establishes a predetermined benchmark cost against which actual costs are measured; variance is the difference between the two
- Variance decomposes into a price (rate) component and a quantity (efficiency) component, which can move in opposite directions and require different corrective actions
- Variance analysis provides the feedback mechanism that validates or corrects the forecasting assumptions embedded in a TCO model, connecting directly to escalation-rate and cost-driver assumptions made earlier in the model
- Distinguishing controllable variance (addressable through internal action) from uncontrollable variance (external market/vendor factors) determines what corrective response, if any, is appropriate

**Related Topics**

- Cost Inflation, Escalation, and Deflation
- Cost Drivers and Cost Objects
- Limitations and Common Misconceptions of TCO
- Sensitivity Analysis Techniques for Cost Models
- Vendor Contract Rate Negotiation and Rate-Lock Provisions
- Rolling Forecast Techniques for Multi-Year TCO Models