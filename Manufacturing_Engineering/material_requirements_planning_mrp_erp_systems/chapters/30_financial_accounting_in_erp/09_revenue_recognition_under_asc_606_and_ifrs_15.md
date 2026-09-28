## Revenue Recognition Under ASC 606 and IFRS 15

### Overview

ASC 606 (US GAAP) and IFRS 15 (International Financial Reporting Standards) are substantially converged accounting standards that establish a single, principles-based framework for recognizing revenue from contracts with customers. Both standards replaced prior industry-specific and rules-based revenue guidance with a unified **five-step model**. In ERP systems, revenue recognition logic must be embedded into the order-to-cash process, particularly where sales orders bundle multiple deliverables (hardware, software licenses, implementation services, maintenance/support), since each component may require separate recognition timing.

### The Five-Step Model

$$Step\ 1 \rightarrow Step\ 2 \rightarrow Step\ 3 \rightarrow Step\ 4 \rightarrow Step\ 5$$

1. **Identify the contract** with a customer.
2. **Identify the performance obligations** in the contract (distinct promises to transfer goods or services).
3. **Determine the transaction price** (total consideration expected).
4. **Allocate the transaction price** to each performance obligation based on relative standalone selling price.
5. **Recognize revenue** when (or as) each performance obligation is satisfied.

### Step 1 — Identify the Contract

A contract must meet specific criteria to fall under the standard: approval and commitment by both parties, identifiable rights regarding goods/services, identifiable payment terms, commercial substance, and probable collectibility. In ERP terms, this is typically the sales order or signed contract document that triggers the revenue recognition process once activated.

### Step 2 — Identify Performance Obligations

A performance obligation is **distinct** if the customer can benefit from the good or service on its own (or with readily available resources) AND the promise is separately identifiable from other promises in the contract.

$$Contract = \sum_{i=1}^{n} Performance\ Obligation_i$$

**Example bundle for an ERP-selling company itself**: Software license + implementation services + first-year support could be:

- **One performance obligation** if implementation services significantly customize/integrate the software such that it's not distinct (common for highly configured ERP deployments).
- **Three separate performance obligations** if the license is functional standalone, implementation could be performed by a third party, and support is a distinct renewable service.

This determination is a judgment call with significant timing impact and must be configured consistently in the ERP's contract/item setup — typically via an item attribute flagging revenue recognition method and standalone sellability.

### Step 3 — Determine the Transaction Price

Transaction price includes fixed consideration and must incorporate estimates of **variable consideration** (discounts, rebates, refunds, performance bonuses, penalties), constrained to the amount that is *highly probable* not to result in significant future reversal:

$$Transaction\ Price = Fixed\ Consideration + Variable\ Consideration_{constrained} - Financing\ Component\ Adjustment$$

Variable consideration is estimated using either:

- **Expected Value Method**: Probability-weighted sum of possible outcomes — used when there is a range of possible outcomes.
- **Most Likely Amount Method**: The single most likely outcome — used when the contract has only two possible outcomes (e.g., achieve a bonus or not).

$$Expected\ Value = \sum_{i=1}^{n} (Outcome_i \times Probability_i)$$

### Step 4 — Allocate Transaction Price

The transaction price is allocated across performance obligations in proportion to their **standalone selling price (SSP)**:

$$Allocated\ Price_i = Transaction\ Price \times \frac{SSP_i}{\sum_{j=1}^{n} SSP_j}$$

When SSP is not directly observable (common for bundled or newly launched offerings), it must be estimated using approaches such as adjusted market assessment, expected cost plus margin, or residual approach (only permissible in limited circumstances where price is highly variable or uncertain).

### Step 5 — Recognize Revenue

Revenue is recognized either **over time** or **at a point in time**, determined per performance obligation:

**Over time** recognition applies if one of these criteria is met:

- Customer simultaneously receives and consumes benefits as the entity performs.
- The entity's performance creates or enhances an asset the customer controls as it's created.
- The asset has no alternative use to the entity AND the entity has an enforceable right to payment for performance completed to date.

**Point in time** recognition applies otherwise, based on indicators of control transfer: physical possession, legal title, risks and rewards of ownership, customer acceptance.

For over-time recognition, progress is measured using either:

$$Percentage\ Complete\ (Output) = \frac{Units\ Delivered\ or\ Milestones\ Achieved}{Total\ Contract\ Units\ or\ Milestones}$$



$$Percentage\ Complete\ (Input) = \frac{Costs\ Incurred\ to\ Date}{Total\ Estimated\ Costs}$$

### Process Flow

```mermaid
flowchart TD
    A[Sales Order / Contract Created] --> B[Identify Performance Obligations]
    B --> C[Determine Total Transaction Price]
    C --> D[Estimate Variable Consideration]
    D --> E[Determine Standalone Selling Price per Obligation]
    E --> F[Allocate Transaction Price Across Obligations]
    F --> G{Recognition Pattern per Obligation}
    G -- Point in Time --> H[Recognize Revenue on Delivery/Acceptance]
    G -- Over Time --> I[Measure Progress: Input or Output Method]
    I --> J[Recognize Revenue Periodically per % Complete]
    H --> K[Post to Revenue Account]
    J --> K
    K --> L[Contract Asset / Unbilled Revenue if Recognized > Invoiced]
    K --> M[Contract Liability / Deferred Revenue if Invoiced > Recognized]
    L --> N[Financial Statement Reporting]
    M --> N
```

### Contract Assets vs. Contract Liabilities

A critical ERP posting distinction arises when revenue recognition timing diverges from invoicing timing:

$$\text{If } Revenue\ Recognized > Amount\ Invoiced \rightarrow Contract\ Asset\ (Unbilled\ Receivable)$$



$$\text{If } Amount\ Invoiced > Revenue\ Recognized \rightarrow Contract\ Liability\ (Deferred\ Revenue)$$

This requires the ERP's revenue recognition sub-ledger to track invoiced amounts and recognized amounts as separate balances per contract/performance obligation, reconciling to a single net contract asset or liability position on the balance sheet.

### Worked Example

**Scenario**: A manufacturer sells a piece of custom equipment for $120,000 total, bundled with 2 years of maintenance service valued separately. Standalone selling prices: Equipment = $100,000; Maintenance (2 years) = $24,000.

**Step 4 — Allocate transaction price:**

$$Total\ SSP = \$100{,}000 + \$24{,}000 = \$124{,}000$$



$$Allocated_{Equipment} = \$120{,}000 \times \frac{\$100{,}000}{\$124{,}000} = \$96{,}774$$



$$Allocated_{Maintenance} = \$120{,}000 \times \frac{\$24{,}000}{\$124{,}000} = \$23{,}226$$

**Step 5 — Recognition timing:**

- Equipment ($96,774): Point-in-time recognition upon delivery and customer acceptance, since control transfers at that moment.
- Maintenance ($23,226): Over-time recognition, straight-line over 24 months since the customer simultaneously receives and consumes the benefit:

$$Monthly\ Maintenance\ Revenue = \frac{\$23{,}226}{24} = \$967.75$$

If the customer is invoiced the full $120,000 upfront at delivery, the ERP posts $96,774 as recognized revenue and the remaining $23,226 as a **contract liability (deferred revenue)**, releasing $967.75 to revenue each month over the following 24 months.

### Module Implementation by ERP System

- **SAP S/4HANA**: Revenue Accounting and Reporting (RAR) module — dedicated sub-ledger for ASC 606/IFRS 15 compliance, handling performance obligation identification, SSP allocation, and fulfillment-based recognition, integrated with SD (Sales and Distribution) billing documents.
- **Oracle Fusion Cloud Financials**: Revenue Management Cloud Service — automates contract identification, performance obligation combination/splitting, SSP determination, and recognition schedule generation from source order/billing documents.
- **Microsoft Dynamics 365 Finance**: Native revenue recognition via deferral schedules on sales order lines/subscription billing; complex multi-element arrangements often require configuration extension or third-party add-ons for full standalone SSP allocation logic [Unverified — native depth of multi-element allocation varies by version; verify against current Microsoft documentation for specific capability].
- **NetSuite**: SuiteBilling and Advanced Revenue Management modules — native multi-element arrangement (MEA) support with automated revenue allocation and recognition schedules.

Configuration specifics, standard reports, and automation capability vary meaningfully by release and vertical-specific accelerators; validate against current vendor documentation before implementation design.

### Common Pitfalls

- **Incorrect Performance Obligation Bundling**: Treating distinct obligations as one (or vice versa), materially shifting recognition timing.
- **Static SSP Not Reassessed**: Standalone selling prices not updated as market pricing evolves, causing allocation distortion over time.
- **Ignoring Variable Consideration Constraints**: Recognizing the full variable amount without applying the "highly probable" constraint, risking future revenue reversal.
- **Contract Modifications Mishandled**: Not correctly determining whether a contract modification should be treated as a separate contract, a termination and new contract, or a cumulative catch-up adjustment.
- **Disconnected Billing and Recognition Sub-Ledgers**: Revenue recognition module not properly reconciled against the billing/AR sub-ledger, causing contract asset/liability balances to drift from actual cash and invoicing activity.

### Related Topics

- Deferred Revenue and Contract Liability Accounting
- Multi-Element Arrangements and Standalone Selling Price Estimation
- Subscription and Usage-Based Billing Models
- Financial Consolidation and Reporting
- Percentage-of-Completion Accounting for Long-Term Contracts
- Contract Modification Accounting Treatment
- Order-to-Cash Process Integration
- Cost Capitalization and Contract Fulfillment Costs