## Pricing, Discounts, and Condition Techniques


### Overview

Pricing, Discounts, and Condition Techniques form the rules engine that determines what a customer is actually charged on a sales document. Rather than storing a single fixed price per item, modern ERP systems use a **condition technique** — a layered, rule-based framework that combines base prices, surcharges, discounts, freight, and taxes into a final net price, automatically selecting which rules apply based on the specific customer, material, quantity, and date of the transaction.

### Key Points

- The **condition technique** is a generalized rule-processing framework (not exclusive to pricing — also used for output determination, account determination, etc.) that determines *which* condition records apply to a given transaction and in *what sequence*.
- A **pricing procedure** defines the ordered sequence of condition types (base price, discounts, surcharges, freight, tax) that get calculated and accumulated to arrive at the final net price for a document.
- **Condition records** are the actual master data entries storing specific price/discount values (e.g., "Customer X gets 5% off Material Y when ordering 100+ units, effective Jan 1–Jun 30").
- **Access sequences** define the search strategy the system uses to find the most specific applicable condition record when multiple could theoretically apply (e.g., customer-specific price takes priority over a general price list).
- Discounts and surcharges can be calculated as a **percentage**, a **fixed amount per unit**, or a **fixed amount per document**, and can be scaled (tiered) based on quantity or value thresholds.

### Condition Technique Components

```mermaid
flowchart TD
    A[Sales Order Line Item Entered] --> B[Pricing Procedure Determined]
    B --> C[Pricing Procedure Defines Condition Type Sequence]
    C --> D[Condition Type 1: Base Price PR00]
    C --> E[Condition Type 2: Customer Discount K004]
    C --> F[Condition Type 3: Material Discount K005]
    C --> G[Condition Type 4: Freight KF00]
    C --> H[Condition Type 5: Tax MWST]
    D --> I{Access Sequence: Find Matching Condition Record}
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J[Search Most Specific Table First]
    J --> K[Customer + Material + Date Range]
    K -->|Found| L[Use This Condition Record]
    K -->|Not Found| M[Fall Back to Next Access: Material + Price List]
    M -->|Found| L
    M -->|Not Found| N[Fall Back to General/Standard Price]
    L --> O[Value Applied at Sequence Step]
    N --> O
    O --> P[Cumulative Net Price Calculated Down Procedure]
    P --> Q[Final Net Price on Order Line]
```

### Pricing Procedure Structure

A pricing procedure is essentially an ordered calculation table, where each step (condition type) can reference the result of a prior step as its calculation base:

| Step | Condition Type | Description | Calculation Base | Example Value |
| --- | --- | --- | --- | --- |
| 10 | PR00 | Base (list) price | Per unit | $100.00/unit |
| 20 | K004 | Customer-specific discount | % of Step 10 | −5% |
| 30 | K005 | Material group discount | % of Step 10 | −2% |
| 40 | K007 | Volume/quantity discount (scaled) | % of Step 10, tiered | −3% (at 500+ units) |
| 50 | — | Subtotal (net price before freight/tax) | Sum of Steps 10–40 | $90.00/unit |
| 60 | KF00 | Freight surcharge | Fixed per document | +$150.00 |
| 70 | MWST | Output tax | % of Step 50 subtotal | +12% (VAT example) |
| 80 | — | Final price | Sum of all steps | Final invoiced amount |

### Condition Record Access Sequence Logic

An access sequence defines a prioritized list of condition tables to search, from most specific to most general:

$$\text{Access Priority: } \text{Customer + Material + Date} \rightarrow \text{Customer Group + Material} \rightarrow \text{Price List + Material} \rightarrow \text{Material Only (Standard Price)}$$

The system searches each access in order and stops at the **first match found**, meaning a highly specific customer-negotiated price will always override a general price list, without requiring the general price list entry to be deleted or modified.

### Discount and Surcharge Calculation Types

| Calculation Type | Description | Example |
| --- | --- | --- |
| Percentage | Discount/surcharge as % of a base amount | 5% off base price |
| Fixed Amount per Unit | Flat amount applied per unit sold | −$2.00/unit |
| Fixed Amount per Document | Flat amount applied once regardless of quantity | +$25.00 handling fee |
| Scaled/Tiered | Rate changes based on quantity or value breakpoints | 2% at 100 units, 4% at 500 units, 6% at 1000 units |
| Formula-Based | Calculated via custom logic/routine rather than a stored rate | Weight-based freight calculation |

### Example

A customer orders 600 units of a product with a base list price of $50.00/unit. The pricing procedure applies the following condition records in sequence:

**Step 1 — Base Price (PR00):**

$$600 \times \$50.00 = \$30,000.00$$

**Step 2 — Customer-specific discount (K004), 4% off base:**

$$\$30,000.00 \times 0.04 = -\$1,200.00$$

**Step 3 — Volume discount (K007), scaled tier for 500+ units at 3%:**

$$\$30,000.00 \times 0.03 = -\$900.00$$

**Subtotal after discounts:**

$$\$30,000.00 - \$1,200.00 - \$900.00 = \$27,900.00$$

**Step 4 — Freight surcharge (KF00), flat per-document fee:**

$$\$27,900.00 + \$200.00 = \$28,100.00$$

**Step 5 — Tax (MWST), 12% VAT on the taxable subtotal (assuming freight is taxable):**

$$\$28,100.00 \times 0.12 = \$3,372.00$$

**Final invoiced amount:**

$$\$28,100.00 + \$3,372.00 = \$31,472.00$$

This layered calculation is fully auditable at the line-item condition level — each step's contribution to the final price remains visible and traceable, rather than the order simply showing one blended net figure.

### Condition Record Validity and Maintenance

- **Validity periods**: every condition record carries a "valid from" and "valid to" date, allowing time-bound pricing (e.g., a promotional discount active only during a specific campaign window) without manual activation/deactivation.
- **Condition record hierarchy/exclusion groups**: organizations often configure exclusion logic so that certain discounts cannot be combined (e.g., a promotional discount and a loyalty discount might be mutually exclusive, with the system automatically applying whichever is more favorable or per a defined priority rule).
- **Mass maintenance/condition record uploads**: large catalogs with thousands of customer/material price combinations are typically maintained via bulk upload rather than manual entry, given the combinatorial scale of condition records in a large business.
- **Approval workflows for manual pricing overrides**: many organizations require a sales manager approval step when a sales rep manually overrides system-determined pricing at the order line level, since uncontrolled manual overrides undermine the integrity of the condition technique entirely.

### Rebates and Retroactive Pricing

- **Rebate agreements**: a specialized condition-technique application where a discount is not deducted at the time of sale but accrued and settled periodically (e.g., quarterly) based on cumulative purchase volume — functioning as a retroactive rather than point-of-sale discount.
- **Retroactive price changes**: some pricing scenarios require recalculating already-invoiced documents against updated condition records (e.g., a contract price correction applied backward), which most ERP systems handle through a dedicated repricing/reprocessing transaction rather than simply editing historical documents directly.

### Common Configuration Pitfalls

- **Overlapping access sequences causing unexpected price determination**: if multiple condition tables in an access sequence could technically match, poor sequencing (most general placed before most specific) causes the system to apply an unintended, less-specific price.
- **Missing condition records defaulting to zero price**: if no condition record exists at any access step and no fallback/default is configured, some systems will process the order at a $0.00 price rather than blocking it — a significant revenue-leakage risk that requires deliberate configuration (e.g., mandatory pricing condition flags) to prevent.
- **Currency/unit-of-measure mismatches**: condition records maintained in one currency or UOM not automatically converting correctly for an order placed in a different currency/UOM, requiring explicit conversion factor maintenance.
- **Tax condition sequencing errors**: incorrectly calculating tax on a pre-discount base rather than the post-discount subtotal (or vice versa, depending on jurisdiction rules), producing systematically incorrect tax amounts across many transactions if undetected.

### System Implementation Notes

- **SAP SD**: The condition technique is a core, generalized framework; pricing procedures are configured via `V/08`, condition types via `V/06`, and access sequences via `V/07`, with condition records maintained through transactions like `VK11`/`VK12`.
- **Oracle Fusion**: Pricing is managed through Oracle Pricing (part of Order Management Cloud), using pricing strategies, price lists, and modifier lists (functionally equivalent to discount/surcharge condition types) with their own rule-based qualification logic.
- **Microsoft Dynamics 365**: Trade agreements and price/discount groups serve the condition-record role, with price and discount hierarchies applied based on customer, item, and date range qualifiers.
- **CPQ (Configure-Price-Quote) platforms** (e.g., Salesforce CPQ, Oracle CPQ): Often layer more sophisticated guided pricing and approval logic on top of or upstream from the core ERP's condition technique, particularly for complex, configurable products with interdependent pricing rules.

### Conclusion

Pricing, Discounts, and Condition Techniques provide the rule-driven infrastructure that lets an organization maintain thousands of customer- and material-specific pricing agreements without manual price entry on every transaction, while preserving full auditability of how each final invoiced amount was derived. The reliability of this system depends heavily on disciplined access sequence design and condition record maintenance — since the framework's flexibility is also its primary risk surface, with misconfigured sequencing or missing records translating directly into pricing errors and revenue leakage.

### Related Topics

- Rebate Agreements and Retroactive Settlement
- Access Sequences and Condition Table Design
- Tax Determination and Jurisdiction-Based Tax Conditions
- Configure-Price-Quote (CPQ) Systems
- Freight and Shipping Cost Determination
- Manual Pricing Override Approval Workflows
- Condition Record Mass Maintenance and Data Governance
- Currency Conversion in Multi-Currency Pricing