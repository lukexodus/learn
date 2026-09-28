## Subscription and Recurring Billing


### Overview

Subscription and Recurring Billing is an Order-to-Cash model where revenue is generated through repeated, scheduled charges over the life of a customer relationship rather than a single discrete transaction. This model underlies SaaS, media streaming, membership services, and equipment-as-a-service businesses, and introduces distinct billing mechanics — proration, mid-cycle plan changes, usage metering, and dunning for failed recurring payments — that differ substantially from traditional one-time sales billing.

### Key Points

- A **subscription** represents an ongoing commercial relationship with a defined billing cadence (monthly, annual, custom), rather than a single order fulfilled once.
- **Proration** calculates a partial charge or credit when a subscription starts, changes, or cancels mid-billing-cycle, ensuring the customer is charged only for the portion of the period actually used at each plan tier.
- **Usage-based (metered) billing** charges based on actual consumption (API calls, storage, transactions processed) rather than a fixed recurring fee, often combined with a base subscription fee in **hybrid billing models**.
- **Dunning management** is the automated process of retrying failed recurring payments and communicating with customers to recover revenue before involuntarily churning them due to payment failure alone.
- **Revenue recognition** for subscriptions typically spreads recognized revenue evenly (or based on delivery pattern) across the service period, regardless of whether billing occurs upfront (annual prepay) or incrementally (monthly), governed by standards such as ASC 606/IFRS 15.

### Subscription Billing Process Flow

```mermaid
flowchart TD
    A[Customer Subscribes to Plan] --> B[Subscription Record Created - Plan, Price, Billing Cycle, Start Date]
    B --> C[Initial Invoice Generated]
    C --> D[Payment Method Charged - Card/ACH on File]
    D --> E{Payment Successful?}
    E -->|Yes| F[Subscription Activated]
    E -->|No| G[Dunning Process Initiated]
    G --> H[Retry Schedule Executed]
    H -->|Recovered| F
    H -->|Exhausted Retries| I[Subscription Suspended/Cancelled]
    F --> J[Service Delivered Over Billing Period]
    J --> K{Billing Cycle Anniversary Reached}
    K --> L[Recurring Invoice Auto-Generated]
    L --> M{Mid-Cycle Change Occurred?}
    M -->|Plan Upgrade/Downgrade| N[Proration Calculated]
    M -->|Usage Charges Accrued| O[Metered Usage Aggregated and Rated]
    M -->|No Change| P[Standard Recurring Charge]
    N --> Q[Combined Invoice: Base + Proration + Usage]
    O --> Q
    P --> Q
    Q --> D
    F --> R{Cancellation Requested?}
    R -->|Yes, Mid-Cycle| S[Final Proration Credit/Charge Calculated]
    R -->|No| J
    S --> T[Subscription Ends - Revenue Recognition Stops]
```

### Proration Mechanics

**Mid-Cycle Plan Upgrade Proration**

$$\text{Credit for Unused Old Plan} = \text{Old Plan Price} \times \frac{\text{Remaining Days in Cycle}}{\text{Total Days in Cycle}}$$



$$\text{Charge for New Plan (Remaining Period)} = \text{New Plan Price} \times \frac{\text{Remaining Days in Cycle}}{\text{Total Days in Cycle}}$$



$$\text{Net Proration Adjustment} = \text{Charge for New Plan} - \text{Credit for Unused Old Plan}$$

### Example — Mid-Cycle Upgrade Proration

A customer is on a $50/month plan, billed on the 1st of each month (30-day cycle). On day 20 of the cycle (10 days remaining), they upgrade to a $120/month plan.

**Credit for unused portion of the old plan:**

$$\$50 \times \frac{10}{30} = \$16.67$$

**Charge for the new plan for the remaining period:**

$$\$120 \times \frac{10}{30} = \$40.00$$

**Net proration charge on the next invoice:**

$$\$40.00 - \$16.67 = \$23.33$$

The customer's next invoice includes this $23.33 proration adjustment in addition to the full $120 charge for the following complete billing cycle, ensuring they pay exactly for the days spent on each plan tier rather than being charged the full new-plan rate retroactively or the old rate for time already used at the higher tier.

### Usage-Based and Hybrid Billing Models

| Model | Structure | Example |
| --- | --- | --- |
| Pure subscription | Fixed recurring fee, no usage component | $29/month flat SaaS seat license |
| Pure usage-based | Charged only for actual consumption, no base fee | $0.002 per API call |
| Hybrid (base + overage) | Fixed base fee includes an allowance; usage beyond the allowance is billed additionally | $99/month includes 10,000 API calls; $0.01 per call beyond that |
| Tiered usage pricing | Per-unit usage rate decreases at higher volume tiers | $0.05/unit for first 1,000 units, $0.03/unit thereafter |
| Per-seat/per-user | Recurring fee scales with number of active users/licenses | $15/user/month |

**Usage Aggregation and Rating Formula:**

$$\text{Usage Charge} = \sum_{i=1}^{n} (\text{Usage in Tier}_i \times \text{Rate}_i)$$

This requires a **metering** infrastructure that captures raw usage events, aggregates them over the billing period, and applies the applicable rate structure before usage charges can be included on the recurring invoice — a materially more complex data pipeline than fixed-fee subscription billing alone.

### Dunning Management for Failed Payments

**Typical Dunning Retry Sequence:**

```mermaid
flowchart TD
    A[Recurring Payment Attempt Fails] --> B{Failure Reason}
    B -->|Insufficient Funds| C[Retry Scheduled - e.g., 3 Days Later]
    B -->|Expired Card| D[Customer Notified - Update Payment Method]
    B -->|Card Declined - Fraud Flag| E[Manual Review or Immediate Suspension]
    C --> F{Retry Successful?}
    F -->|Yes| G[Payment Recovered - Subscription Continues]
    F -->|No| H[Second Retry - e.g., 5 Days Later]
    H --> I{Retry Successful?}
    I -->|Yes| G
    I -->|No| J[Final Retry - e.g., 7 Days Later]
    J --> K{Retry Successful?}
    K -->|Yes| G
    K -->|No| L[Subscription Suspended/Downgraded]
    D --> M{Customer Updates Payment Method?}
    M -->|Yes| N[Immediate Retry Triggered]
    M -->|No| L
    N --> F
    L --> O[Grace Period Before Full Cancellation]
    O --> P{Payment Recovered During Grace Period?}
    P -->|Yes| G
    P -->|No| Q[Subscription Fully Cancelled - Involuntary Churn]
```

- **Smart retry logic**: more sophisticated dunning systems vary retry timing based on the specific decline reason and historical patterns (e.g., retrying insufficient-funds failures around typical payroll dates) rather than using a single fixed retry schedule for all failure types. [Inference: the effectiveness of timing-optimized retry strategies is commonly reported by payment/subscription billing vendors, though actual recovery rate improvements vary by customer base and payment method mix.]
- **Card account updater services**: many payment processors offer automatic card-on-file updating when a customer's card is reissued (e.g., due to expiration or a new card number from the same issuing bank), reducing involuntary churn from stale payment methods without requiring customer action.
- **Involuntary vs. voluntary churn distinction**: dunning management specifically targets *involuntary* churn (customer wants to stay but payment failed), which is distinct from voluntary cancellation and is generally considered the more recoverable and controllable churn category.

### Revenue Recognition for Subscriptions

Under accrual-basis subscription revenue recognition (e.g., ASC 606/IFRS 15 principles), revenue is generally recognized evenly over the service period regardless of billing/cash timing:

$$\text{Monthly Recognized Revenue} = \frac{\text{Total Contract Value}}{\text{Number of Months in Service Period}}$$

**Annual prepay example**: a customer pays $1,200 upfront for a 12-month subscription.

- **Cash received**: $1,200 at day 1 (recorded initially as deferred revenue, a liability, not immediately as revenue).
- **Monthly revenue recognized**: $1,200 / 12 = $100/month, recognized as the service is delivered each month.



```
At initial payment:
Dr. Cash                        $1,200
    Cr. Deferred Revenue             $1,200

Each subsequent month (revenue recognition, not additional billing):
Dr. Deferred Revenue             $100
    Cr. Revenue                      $100
```

This separation between **billing** (when cash is collected) and **revenue recognition** (when revenue is recorded on the income statement) is one of the more commonly misunderstood aspects of subscription accounting, since a company can be fully paid upfront while still carrying most of that amount as a liability (deferred revenue) rather than recognized revenue.

### Key Subscription Metrics

| Metric | Formula | Purpose |
| --- | --- | --- |
| Monthly Recurring Revenue (MRR) | Sum of all normalized monthly subscription values | Core recurring revenue health indicator |
| Annual Recurring Revenue (ARR) | MRR × 12 | Annualized view, common in SaaS reporting |
| Churn Rate | Customers/Revenue Lost in Period ÷ Starting Customers/Revenue | Measures customer or revenue attrition |
| Net Revenue Retention (NRR) | (Starting MRR + Expansion − Contraction − Churn) ÷ Starting MRR | Measures revenue growth/decline from the existing customer base alone |
| Customer Lifetime Value (LTV) | Average Revenue per Customer ÷ Churn Rate (simplified) | Estimates total expected revenue per customer relationship |

### Example — Combined Hybrid Billing Invoice

A customer subscribes to a plan with a $99/month base fee including 10,000 API calls, with overage billed at $0.01/call beyond that allowance. Mid-cycle (on day 15 of a 30-day cycle), they upgrade to a $199/month plan with a 25,000-call allowance. By cycle end, total usage for the month was 28,000 calls.

**Proration for the upgrade (15 days remaining at time of upgrade):**

$$\text{Credit (old plan)} = \$99 \times \frac{15}{30} = \$49.50$$



$$\text{Charge (new plan, remaining period)} = \$199 \times \frac{15}{30} = \$99.50$$



$$\text{Net proration} = \$99.50 - \$49.50 = \$50.00$$

**Usage allocation**: since the plan changed mid-cycle, usage is typically allocated proportionally or by actual timestamp against whichever allowance was active when each call occurred — assume, for simplicity, that combined allowances effectively cover 25,000 calls for the full month (a common simplified approach), leaving:

$$28,000 - 25,000 = 3,000 \text{ overage calls}$$



$$3,000 \times \$0.01 = \$30.00 \text{ overage charge}$$

**Total invoice for the cycle:**

$$\$99 \text{ (original base, already billed at cycle start)} + \$50.00 \text{ (proration)} + \$30.00 \text{ (overage)} = \$80.00 \text{ additional charge this cycle, plus the following cycle's full \$199 base}$$

[Inference: exact usage-allocation methodology during a mid-cycle plan change (proportional split vs. timestamp-based allocation vs. simplified full-month allowance) varies by billing platform configuration and is a policy choice rather than a universally standardized calculation.]

### Common Implementation Challenges

- **Proration edge cases**: leap years, varying month lengths (28–31 days), and time zone handling at cycle boundaries all introduce calculation complexity that a naive fixed-day-count proration formula can get subtly wrong.
- **Plan change timing ambiguity**: whether an upgrade takes effect immediately (with proration) or at the next billing cycle is a policy decision that must be clearly configured and communicated, since customer expectations often assume immediate access without necessarily expecting an immediate prorated charge.
- **Tax recalculation on proration/usage**: prorated and usage-based charges still require correct tax determination, which can be more complex than a simple flat recurring fee, particularly across multi-jurisdictional customer bases.
- **Involuntary churn underestimation**: businesses that don't distinguish involuntary (payment failure) from voluntary churn in their reporting can miss a significant, often more recoverable, revenue leakage source hiding within their overall churn metric.

### System Implementation Notes

- **Dedicated subscription billing platforms** (Zuora, Chargebee, Recurly, Stripe Billing): Purpose-built for proration, usage metering, dunning, and subscription lifecycle management, commonly integrated with a core ERP (for GL posting and financial consolidation) rather than replacing it entirely.
- **SAP**: Subscription billing capabilities are available through SAP Billing and Revenue Innovation Management (BRIM) / Subscription Order Management, designed for high-volume, usage-based billing scenarios (originally built for telecom, now broadly applicable).
- **Oracle Fusion**: Subscription Management module handles recurring billing, renewals, and usage-based charges, integrated with Receivables for invoicing and Revenue Management for ASC 606/IFRS 15 compliant recognition.
- **Native ERP recurring billing**: Many core ERPs (Dynamics 365, NetSuite) offer basic recurring billing/subscription functionality suitable for simpler flat-fee models, though organizations with complex usage-based or high-volume proration needs often layer a dedicated subscription billing platform on top for the specialized calculation and dunning logic. [Inference: this build-vs-buy pattern reflects common industry practice rather than a fixed technical requirement, and the right choice depends on billing complexity and transaction volume specific to each business.]

### Conclusion

Subscription and Recurring Billing introduces a fundamentally different billing rhythm than traditional one-time sales, requiring purpose-built handling for proration, usage metering, and payment failure recovery that standard order-based billing logic doesn't natively address. Because revenue recognition timing is deliberately decoupled from billing/cash timing under accrual accounting principles, and because dunning-recoverable involuntary churn represents a distinct and often undermanaged revenue leakage category, subscription businesses typically require both specialized billing infrastructure and metrics (MRR, NRR, churn) beyond what traditional Order-to-Cash reporting provides.

### Related Topics

- Revenue Recognition for Subscriptions (ASC 606/IFRS 15)
- Usage-Based Metering Infrastructure and Rating Engines
- Dunning Management and Involuntary Churn Recovery
- Monthly/Annual Recurring Revenue (MRR/ARR) Reporting
- Net Revenue Retention and Expansion/Contraction Tracking
- Card Account Updater Services and Payment Method Resilience
- Deferred Revenue Accounting and Waterfall Schedules
- Subscription Billing Platform Selection (Zuora, Chargebee, Stripe Billing)