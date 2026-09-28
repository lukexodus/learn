## Purchase Price Variance

### Overview

Purchase Price Variance (PPV) is the difference between the standard (or budgeted) cost assigned to an item and the actual price paid to acquire it. PPV is a core standard-costing metric used to isolate procurement-driven cost fluctuations from other variances (usage, efficiency, overhead), giving finance and procurement teams visibility into whether purchasing decisions are helping or hurting margin against plan.

### Key Points

- PPV is calculated at the point of goods receipt or invoice posting by comparing actual purchase price against the item's standard cost stored in the material master.
- A **favorable (positive) PPV** means the actual price paid was lower than standard — procurement beat the budgeted cost.
- An **unfavorable (negative) PPV** means the actual price paid was higher than standard — procurement paid more than planned.
- PPV is most relevant in **standard costing** environments; companies using **moving average/actual costing** do not typically report PPV in the same way, since the average cost itself absorbs price fluctuations directly.
- PPV variances post to a dedicated GL variance account rather than adjusting inventory value directly, keeping inventory carried at standard cost for consistent margin reporting.

### Formula

$$\text{PPV} = (\text{Standard Price} - \text{Actual Price}) \times \text{Quantity Received}$$

A positive result indicates a favorable variance (cost savings); a negative result indicates an unfavorable variance (cost overrun).

**Percentage form:**

$$\text{PPV \%} = \frac{\text{Standard Price} - \text{Actual Price}}{\text{Standard Price}} \times 100$$

### Standard Costing vs. Actual/Moving Average Costing

| Costing Method | PPV Treatment |
| --- | --- |
| Standard Costing | Inventory recorded at standard cost; variance posted separately to a PPV GL account at receipt |
| Moving Average Costing | Inventory cost recalculated as a weighted average with each receipt; no separate PPV account — price differences are absorbed directly into inventory valuation |
| Actual/FIFO/LIFO Costing | Cost layers track actual purchase prices; variance is implicit in layer costs rather than a discrete PPV line |

[Inference: the specific GL posting behavior for PPV in moving-average environments can differ by ERP configuration, but the general principle — that moving average absorbs price variance into inventory value rather than isolating it — holds across standard costing methodology.]

### Accounting Entries (Standard Costing)

**At Goods Receipt, with unfavorable variance (actual price > standard):**



```
Dr. Inventory (at Standard Cost)         $X
Dr. Purchase Price Variance (Unfavorable) $Y
    Cr. GR/IR Clearing (at Actual Price)      $(X+Y)
```

**At Goods Receipt, with favorable variance (actual price < standard):**



```
Dr. Inventory (at Standard Cost)         $X
    Cr. Purchase Price Variance (Favorable)   $Y
    Cr. GR/IR Clearing (at Actual Price)      $(X−Y)
```

The inventory account is always debited at standard cost regardless of what was actually paid, isolating the price difference cleanly into the PPV account for management reporting.

### Process Flow

```mermaid
flowchart TD
    A[Material Master: Standard Cost Set] --> B[Purchase Order Created at Negotiated/Actual Price]
    B --> C[Goods Receipt Posted]
    C --> D{Actual Price vs Standard Price}
    D -->|Actual < Standard| E[Favorable PPV Posted]
    D -->|Actual > Standard| F[Unfavorable PPV Posted]
    D -->|Actual = Standard| G[No Variance - Direct Match]
    E --> H[Credit to PPV GL Account]
    F --> I[Debit to PPV GL Account]
    H --> J[Inventory Recorded at Standard Cost]
    I --> J
    G --> J
    J --> K[Period-End: PPV Account Analyzed by Buyer/Category/Vendor]
    K --> L[Standard Cost Review for Next Costing Cycle]
```

### Example

A material has a standard cost of $25.00/unit set at the start of the fiscal year. A purchase order is issued and 200 units are received at an actual negotiated price of $23.50/unit.

$$\text{PPV} = (\$25.00 - \$23.50) \times 200 = \$1.50 \times 200 = \$300 \text{ (Favorable)}$$

Journal entry at receipt:



```
Dr. Inventory (200 × $25.00)        $5,000
    Cr. Purchase Price Variance          $300
    Cr. GR/IR Clearing (200 × $23.50)    $4,700
```

If instead the actual price had been $27.00/unit:

$$\text{PPV} = (\$25.00 - \$27.00) \times 200 = -\$2.00 \times 200 = -\$400 \text{ (Unfavorable)}$$



```
Dr. Inventory (200 × $25.00)        $5,000
Dr. Purchase Price Variance          $400
    Cr. GR/IR Clearing (200 × $27.00)    $5,400
```

### Causes of PPV

**Favorable variance drivers:**

- Successful vendor negotiation or volume discount achieved after standard was set
- Currency exchange rate movement in the buyer's favor
- Switch to a lower-cost alternative supplier or material substitute
- Bulk purchasing beyond originally planned order quantities

**Unfavorable variance drivers:**

- Vendor price increases not yet reflected in updated standard costs
- Rush/expedite orders incurring premium pricing
- Small-quantity orders losing volume discount tiers
- Raw material market price inflation (commodities particularly exposed)
- Currency exchange rate movement against the buyer
- Tariffs, freight surcharges, or new regulatory costs added post-standard-setting

### PPV Analysis and Reporting

Organizations typically analyze PPV along several dimensions to drive corrective action:

- **By buyer/purchasing agent**: identifies negotiation performance across the procurement team.
- **By vendor**: flags suppliers with systematic price creep versus contracted rates.
- **By material category**: highlights commodity-driven variance (e.g., steel, semiconductors) versus vendor-specific issues.
- **By time period (trend)**: distinguishes one-off spikes (e.g., a single rush order) from sustained cost drift requiring a standard cost update.

A large or persistent unfavorable PPV trend is typically a signal that the standard cost itself is stale and due for revision at the next standard cost roll (commonly annual or semi-annual), rather than solely a procurement performance issue.

### Standard Cost Setting and Its Relationship to PPV

Standard costs are usually set during an annual (or periodic) costing cycle based on expected purchase prices, historical averages, or negotiated contract rates for the coming period. Because PPV measures deviation from this fixed benchmark:

- Setting standards too conservatively (high) creates a bias toward chronic favorable variances that overstate procurement performance.
- Setting standards too aggressively (low) creates chronic unfavorable variances that may unfairly penalize procurement for market conditions outside their control.
- Best practice typically involves setting standards based on realistic, achievable market pricing at the time of the costing cycle, then treating PPV during the year as a genuine performance and market-movement indicator rather than a artifact of poor standard-setting. [Inference: what counts as "best practice" here reflects common management accounting guidance rather than a universal, codified rule.]

### System Implementation Notes

- **SAP MM/CO**: PPV posts automatically to a designated Price Difference account (transaction key `PRD`) during goods receipt and invoice verification when standard costing (price control "S") is used on the material master.
- **Oracle Fusion**: Standard cost items generate a "Purchase Price Variance" account distribution automatically at receipt accounting, configurable per cost organization.
- **Microsoft Dynamics 365**: Standard cost items post to a "Purchase Price Variance" main account during product receipt, with variance visible in inventory value reports.

### Conclusion

Purchase Price Variance isolates the financial impact of procurement pricing decisions from other cost variances by comparing actual purchase price against a fixed standard, giving organizations a clear, auditable signal of buying performance, vendor pricing trends, and market cost movement. Its usefulness depends on disciplined standard cost maintenance — stale standards produce misleading variance signals regardless of how well procurement is actually performing.

### Related Topics

- Standard Costing vs. Actual Costing Methodologies
- Material Master Price Control Settings
- Cost Roll and Annual Standard Cost Revision Cycles
- Usage Variance and Efficiency Variance (Manufacturing)
- Vendor Price Negotiation and Contract Compliance Tracking
- Landed Cost and Freight Variance
- Commodity Price Risk and Hedging in Procurement
- Standard Costing GL Variance Accounts (SAP PRD, PRA, PRF Keys)