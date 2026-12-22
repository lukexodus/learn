## Earnout Disputes and Representations and Warranties Claims


### Purpose and Scope

An **earnout** (also called contingent consideration) is a portion of the purchase price that is payable after completion only if the acquired business achieves defined performance targets, such as revenue, EBITDA, gross profit, regulatory milestones, or product launches. A **representation and warranty (R&W)** is a contractual statement of fact made by the seller about the business at signing and/or completion. A **breach of warranty claim** seeks compensation when a warranty proves untrue, and a **specific indemnity** shifts a known or identified risk to the seller regardless of warranty accuracy.

Both topics concern post-completion adjustments to value, but they operate differently:

| Dimension | Earnout | Representation and Warranty Claim |
| --- | --- | --- |
| Purpose | Bridge valuation gap and share forward risk | Allocate risk of inaccurate statements about the business |
| Trigger | Performance metric measured after completion | Breach of a warranty, or a matching indemnity event |
| Primary measure | Contractual formula applied to post-completion financials | Damages (or contractual loss) caused by the breach |
| Controlled by | Largely the buyer after completion | Facts existing at the warranty date |
| Typical disputes | Accounting of metrics, buyer operating conduct, acceleration | Breach, disclosure, knowledge, quantum, caps, time limits |
| Typical forum | Expert determination for calculation, court or arbitration for conduct | Court or arbitration |

Forensic accountants contribute by:

- Recalculating earnout metrics from source records on the contractual basis.
- Testing whether the buyer's post-completion conduct, allocations, or accounting changes depressed the metric.
- Assessing whether a financial statement warranty was untrue and quantifying the resulting loss.
- Valuing the claim, including valuation-multiple effects, mitigation, and double recovery.

**Key Points**

- Both earnouts and warranty claims are decided mainly on contract wording, so entitlement analysis comes before quantum.
- The same accounting fact pattern can give rise to an earnout deduction, a price adjustment, and a warranty claim. Overlap clauses, exclusivity of remedies, and double recovery limits determine which route applies.
- Legal doctrines (implied covenants, good faith, sandbagging, fraud carve-outs, damages measures) vary by jurisdiction and change over time. The material below describes common practice and is not legal advice. Case references should be confirmed with counsel.

### Earnout Structures

#### Common Metrics

| Metric | Advantages | Manipulation and Dispute Risks |
| --- | --- | --- |
| Revenue | Simple, harder to manipulate through costs | Revenue recognition timing, bundling, pricing, channel shifts, intercompany sales |
| Gross profit | Aligns with commercial performance | Cost of sales allocation, transfer pricing, inventory costing |
| EBITDA or operating profit | Reflects profitability | Cost allocations, integration costs, management fees, capitalization, accounting policy changes |
| Net income or net profit | Includes full cost base | Interest, tax, and one-off items beyond the seller's control |
| Cash flow or free cash flow | Hard to manipulate through accruals | Working capital timing, capex decisions |
| Non-financial milestones | Objective if clearly defined | Definition of achievement, regulatory timing, buyer control over submissions |
| Customer retention or bookings | Tied to value drivers | Definition of customer, renewals, contract modifications |

#### Payoff Structures

| Structure | Description |
| --- | --- |
| Binary (cliff) | Full payment if the target is met, nothing otherwise |
| Linear sliding scale | Payment scales between a floor and a cap |
| Tiered or stepped | Fixed payments at successive thresholds |
| Cumulative or catch-up | Shortfalls in early periods can be recovered in later periods |
| Multi-year with carry-forward and carry-back | Excess performance in one period offsets shortfall in another |
| Percentage of metric | Seller receives a share of revenue or profit above a baseline |

For a linear sliding scale with floor $F$, target $T$, cap payment $E_{max}$, and actual metric $M$:

$$E(M) = \begin{cases} 0 & M \le F \\ E_{max} \times \dfrac{M - F}{T - F} & F < M < T \\ E_{max} & M \ge T \end{cases}$$

**Example**

An earnout has a maximum payment of 20.0 million, a floor EBITDA of 8.0 million, and a target EBITDA of 12.0 million. Actual earnout-period EBITDA is 10.5 million.

$$E = 20.0 \times \frac{10.5 - 8.0}{12.0 - 8.0} = 20.0 \times 0.625 = 12.5$$

The earnout payable is 12.5 million. Each 1.0 million of EBITDA between the floor and target moves the payment by 5.0 million, so a disputed deduction of 0.4 million in EBITDA changes the payment by 2.0 million. This leverage explains why small accounting differences are litigated.

#### Sensitivity of Payment to Metric Adjustments

$$\frac{\partial E}{\partial M} = \frac{E_{max}}{T - F}$$

where the slope is constant within the sliding band. In the example, the slope is $20.0 / 4.0 = 5.0$.

For percentage-of-metric structures with share $s$ above baseline $B$:

$$E = s \times \max(0, M - B)$$

### Contractual Drivers of Earnout Disputes

| Drafting Element | Dispute Risk if Ambiguous |
| --- | --- |
| Metric definition and accounting policies | Which GAAP, which policies, whether consistency or specific policies govern |
| Treatment of integration costs and synergies | Whether post-completion costs and shared services reduce the metric |
| Cost allocations and management fees | Corporate charges imposed by the buyer group |
| Intercompany transactions | Pricing and attribution of revenue between the business and buyer affiliates |
| Business conduct covenants | Operating covenants, ordinary course obligations, and buyer discretion |
| Standard of efforts | Whether the buyer must use "commercially reasonable efforts," "good faith," or no obligation |
| Reorganization of the business | Merging the acquired business into others, loss of separate reporting |
| Acceleration events | Change of control, sale of the business, termination of key employees, insolvency |
| Set-off rights | Whether the buyer can deduct warranty or indemnity claims from earnout payments |
| Information rights | Access to books, monthly reports, and the right to audit |
| Dispute process | Expert determination for calculations, carve-outs for conduct claims |
| Continuing employment conditions | Whether payments depend on the seller remaining employed |

#### Accounting Principles for Earnouts

Contracts commonly apply the same hierarchy used in completion accounts disputes:

1. Specific policies set out in the agreement.
2. Consistency with the policies used in the reference or pre-acquisition accounts.
3. Applicable accounting standards, such as IFRS or US GAAP.

Typical disputes include whether purchase accounting adjustments (amortization of acquired intangibles, fair value adjustments, deferred revenue haircuts) are excluded from the metric, and whether the buyer's group-wide policy changes after completion are permitted.

### Typical Earnout Dispute Categories

| Category | Seller Claim | Buyer Defense |
| --- | --- | --- |
| Accounting methodology | Metric is understated by inconsistent or non-agreed policies | Policies comply with GAAP and the agreement |
| Cost allocations | Group charges and overheads are excessive or arbitrary | Allocations are reasonable and reflect actual services |
| Diversion of business | Revenue or customers moved to other buyer entities | Commercial decisions within buyer discretion |
| Underinvestment | Buyer starved the business of resources, staff, or marketing | Investment levels were reasonable and consistent with plan |
| Pricing and discounts | Buyer cut prices or bundled products to depress the metric | Pricing aligned with market conditions |
| Integration decisions | Integration costs or disruption reduced results | Integration was contemplated or necessary |
| Acceleration | Trigger event occurred and full payment is due | Trigger not satisfied or waived |
| Information rights | Buyer withheld data needed to verify the calculation | Information was supplied, or requests were excessive |
| Employment-linked payments | Termination was without cause, so earnout survives | Termination for cause or conditional entitlement |
| Set-off | Buyer deducted improperly | Contract allows set-off against indemnity claims |

#### Implied Covenants and Efforts Standards

Courts and tribunals differ on whether a buyer owes a duty beyond express covenants. Common formulations include an obligation not to act with the purpose of avoiding the earnout, an implied covenant of good faith, or an express standard such as commercially reasonable efforts. [Unverified] The strength and scope of implied duties vary by jurisdiction and contract, so counsel should confirm the applicable standard. Forensic accountants typically assist by quantifying what the metric would have been absent the challenged conduct.

### Forensic Analysis of Earnouts

#### Recalculation of the Metric

1. Obtain the agreement definitions, schedules, and any illustrative calculation.
2. Rebuild the earnout statement from ledgers, sub-ledgers, and management accounts.
3. Reconcile the buyer's earnout statement to the statutory or group accounts.
4. Identify every adjustment from reported results to the contractual metric.
5. Test each adjustment against the definitions and policies hierarchy.
6. Prepare a bridge from the buyer's calculation to the seller's, itemized by clause.

#### Counterfactual (But-For) Analysis

To assess whether buyer conduct reduced the metric, build a counterfactual:

$$\Delta M = M_{but\text{-}for} - M_{actual}$$



$$\Delta E = E(M_{but\text{-}for}) - E(M_{actual})$$

Inputs to the counterfactual typically include:

- Pre-acquisition trend and budget or business plan.
- Market growth and peer benchmarks.
- Customer-level and product-level analysis of lost or diverted revenue.
- Costs actually incurred versus costs attributable to the business under the agreement.
- Pricing and discount analytics.

[Inference] Counterfactual projections depend on assumptions and may be contested. Sensitivity ranges and cross-checks against independent benchmarks improve credibility.

**Example**

| Item | Buyer Statement | Seller Adjustment | Contractual Metric |
| --- | --- | --- | --- |
| Reported EBITDA | 9.20 |  | 9.20 |
| Group management fee charged |  | +1.10 (not permitted by agreement) | 10.30 |
| Integration costs |  | +0.60 (excluded by definition) | 10.90 |
| Revenue diverted to buyer affiliate |  | +0.50 (attributable margin) | 11.40 |
| Bonus accrual timing |  | (0.20) (buyer correction) | 11.20 |

Earnout under the previous sliding scale (floor 8.0, target 12.0, maximum 20.0):

- At buyer's metric (9.20): $20.0 \times (9.20 - 8.0)/4.0 = 6.00$
- At seller's metric (11.20): $20.0 \times (11.20 - 8.0)/4.0 = 16.00$

Dispute value is 10.00 million, driven by a metric difference of 2.00 million. Entitlement analysis determines which adjustments survive.

#### Reproducing the Calculation in Code

```python
from decimal import Decimal as D

def earnout(metric, floor, target, max_payment):
    if metric <= floor:
        return D("0")
    if metric >= target:
        return max_payment
    return max_payment * (metric - floor) / (target - floor)

floor, target, cap = D("8.0"), D("12.0"), D("20.0")

buyer_metric = D("9.20")
adjustments = {
    "management_fee": D("1.10"),
    "integration_costs": D("0.60"),
    "diverted_revenue_margin": D("0.50"),
    "bonus_timing": D("-0.20"),
}
seller_metric = buyer_metric + sum(adjustments.values())

buyer_pay = earnout(buyer_metric, floor, target, cap)
seller_pay = earnout(seller_metric, floor, target, cap)

print("Seller metric:", seller_metric)
print("Buyer earnout:", buyer_pay)
print("Seller earnout:", seller_pay)
print("Disputed:", seller_pay - buyer_pay)
```

**Output**

```text
Seller metric: 11.20
Buyer earnout: 6.00
Seller earnout: 16.00
Disputed: 10.00
```

Figures are illustrative.

#### Manipulation and Conduct Indicators

| Indicator | Possible Signal |
| --- | --- |
| Sudden change in cost allocation methodology after completion | Metric depression |
| Customer contracts moved to another buyer entity | Revenue diversion |
| Reduction of sales staff, marketing, or R&D relative to plan | Underinvestment |
| Price cuts or deep discounts concentrated in the earnout period | Metric suppression |
| Delay of revenue recognition or acceleration of costs near period end | Timing games |
| Termination or reassignment of key personnel | Capability impairment |
| Withheld information or restricted access to records | Obstruction |
| Conversely, seller-side pull-forward of sales or deferral of spend | Metric inflation, where the seller manages the business during the period |

Sellers who continue to manage the business may also have incentives to inflate the metric, such as pulling forward sales or deferring maintenance, so forensic work should examine both directions.

### Earnout Valuation and Accounting

#### Fair Value of Contingent Consideration

For purchase accounting under IFRS 3 and ASC 805, contingent consideration is generally recognized at acquisition-date fair value, with subsequent remeasurement through profit or loss for liability-classified arrangements. [Unverified] Confirm the current classification and remeasurement rules, including the treatment of arrangements linked to continuing employment, which are generally treated as compensation rather than consideration.

Probability-weighted expected value:

$$FV = \sum_{s=1}^{S} p_s \, \frac{E_s}{(1 + r)^{t_s}}$$

where $p_s$ is the probability of scenario $s$, $E_s$ the earnout payable in that scenario, $r$ the discount rate reflecting the risk of the payment, and $t_s$ the time to payment.

**Example**

| Scenario | Probability | Payment (USD m) | Timing (years) |
| --- | --- | --- | --- |
| Below floor | 0.25 | 0.0 | 2 |
| Mid band | 0.50 | 10.0 | 2 |
| Target or above | 0.25 | 20.0 | 2 |

With a discount rate of 8 percent:

$$FV = \frac{0.25 \times 0 + 0.50 \times 10.0 + 0.25 \times 20.0}{(1.08)^2} = \frac{10.0}{1.1664} = 8.57$$

The fair value of the contingent consideration is about 8.57 million. [Inference] Real valuations often use option-based or Monte Carlo methods for nonlinear payoffs, and discount rates for contingent payments are judgmental.

#### Earnout in Debt-Like Debates

Deferred or contingent consideration for earlier acquisitions can appear in the target's balance sheet. Whether it counts as a debt-like item in the current transaction depends on the Indebtedness definition and the amount (maximum, expected, or fair value). This item is separate from, but related to, the earnout mechanics of the present deal.

### Earnout Dispute Resolution

```mermaid
flowchart TD
    A[Buyer delivers earnout statement] --> B[Seller reviews and requests information]
    B --> C{Agreement on calculation?}
    C -- Yes --> D[Payment per statement]
    C -- No --> E[Notice of disagreement within time bar]
    E --> F[Negotiation and information exchange]
    F --> G{Resolved?}
    G -- Yes --> D
    G -- No --> H{Calculation or conduct dispute?}
    H -- Calculation --> I[Expert determination of accounting items]
    H -- Conduct --> J[Arbitration or court for covenant breach]
    I --> K[Determination and payment with interest]
    J --> L[Award or judgment on liability and damages]
    K --> M{Residual conduct claim?}
    M -- Yes --> J
    M -- No --> N[Closure]
```

**Key Points**

- Contracts often route calculation disagreements to an expert and conduct claims to a court or tribunal. Where the line falls is a frequent preliminary dispute.
- Strict time bars on notices of disagreement are common. Missing the window can extinguish the right to challenge.
- Information rights and audit access are practical prerequisites, so early formal requests should be made and documented.

### Representations and Warranties Claims

#### Types of Protection

| Protection | Description |
| --- | --- |
| Fundamental warranties | Title, capacity, authority, no insolvency. Usually longer survival and higher caps, often up to purchase price |
| Business warranties | Financial statements, material contracts, compliance, employees, IP, tax, litigation, assets |
| Financial statements warranty | Accounts prepared in accordance with GAAP and applicable policies and give a true and fair view (UK style) or fairly present (US style) |
| Specific indemnities | Identified risks, such as a known tax exposure or litigation, regardless of warranty accuracy |
| Tax covenant or indemnity | Pre-completion tax liabilities, typically on a pound-for-pound basis |
| Locked box leakage covenant | Recovery of value extracted between the locked box date and completion |
| Fraud | Typically outside caps and limitations, with narrow or contested definitions |

#### Limitations and Qualifications

| Limitation | Typical Features |
| --- | --- |
| De minimis | Minimum claim size below which no claim is made |
| Basket (threshold) | Aggregate loss threshold, either **tipping** (first dollar) or **deductible** |
| Cap | Maximum liability, often a percentage of price for general warranties |
| Survival period | Time limit for notifying claims, often 12 to 24 months for general warranties and longer for tax and fundamental |
| Disclosure | Matters fairly disclosed against warranties (data room, disclosure letter) |
| Knowledge qualifiers | Seller's awareness, with defined knowledge group |
| Materiality scrape | Whether materiality qualifiers are ignored for determining breach, loss, or both |
| Mitigation | Duty to mitigate loss under general law or contract |
| Exclusive remedy | Claims limited to the contract, with fraud carve-out |
| Buyer knowledge (sandbagging) | Whether buyer can recover for breaches it knew of before signing or completion |
| Set-off and escrow | Recovery routes and security |
| Insurance | Warranty and indemnity (W&I) policy, often with retention and exclusions |

[Inference] The ranges above reflect common market practice, which varies by jurisdiction, deal size, and period. Always confirm against the agreement.

#### Basket and Cap Mechanics

With basket $K$, cap $C$, and aggregate qualifying loss $L$:

$$\text{Recovery}_{tipping} = \min\left(C, \; L \cdot \mathbb{1}[L > K]\right)$$



$$\text{Recovery}_{deductible} = \min\left(C, \; \max(0, L - K)\right)$$

**Example**

Basket $K = 2.0$, cap $C = 15.0$, aggregate qualifying loss $L = 5.0$ (millions).

- Tipping: $\min(15.0, 5.0) = 5.0$.
- Deductible: $\min(15.0, 5.0 - 2.0) = 3.0$.

Where individual claims below a de minimis amount are excluded first, only the remaining claims count toward $L$.

### Elements of a Warranty Claim

| Element | Analysis |
| --- | --- |
| Warranty and its scope | Exact words, qualifiers, knowledge and materiality terms, time of warranty |
| Breach | Was the statement untrue or misleading when given (and repeated at completion if applicable)? |
| Disclosure | Was the matter fairly disclosed in the disclosure letter or data room, as the contract permits? |
| Notice | Was a claim notified in the required form and time, with sufficient detail? |
| Buyer knowledge | Does the contract allow or exclude recovery where the buyer knew? |
| Loss and causation | What loss resulted from the breach, and was it caused by the breach rather than other factors? |
| Measure | Contract-defined loss, or general damages principles |
| Mitigation and remoteness | Reasonable steps to limit loss. Whether loss was foreseeable or within the contract definition |
| Limitations | De minimis, basket, cap, time limit, exclusions |
| Double recovery | Whether the loss was already recovered through price adjustment, insurance, or tax relief |

### Quantifying Warranty Damages

#### Alternative Measures

| Measure | Description | Typical Use |
| --- | --- | --- |
| Diminution in value (difference in value) | Value of the shares as warranted minus the actual value at the relevant date | Financial statement and business warranty breaches |
| Pound-for-pound or dollar-for-dollar | Direct cost of the liability | Tax covenants, specific indemnities, and liabilities with defined amounts |
| Cost of cure or remediation | Cost of putting the business into the warranted state | Asset condition, compliance, or IT issues |
| Lost profits | Profits lost due to breach | Where causation and certainty can be shown |
| Reliance or out-of-pocket | Costs incurred in reliance, typically in tort or fraud | Misrepresentation claims |

$$\text{Damages}_{diminution} = V_{warranted} - V_{actual}$$

For a recurring earnings shortfall capitalized at the multiple the buyer paid:

$$\text{Damages} = \Delta EBITDA \times M$$

[Unverified] Whether and when courts allow recovery based on the multiple paid, rather than a more limited measure such as a one-off cost, varies by jurisdiction and contract wording, particularly where the shortfall is non-recurring or where the multiple was not shown to have been a basis of the bargain.

**Example**

A financial statement warranty is breached because revenue of 3.0 million was recognized prematurely, and the associated margin was 40 percent. The buyer paid 8 times EBITDA.

| Question | Analysis |
| --- | --- |
| Is the effect recurring? | Premature recognition shifts revenue between periods. It does not necessarily reduce run-rate EBITDA |
| One-off effect on the warranted accounts | 3.0 × 40% = 1.2 reduction in that year's profit |
| Multiple-based claim | 1.2 × 8 = 9.6 (aggressive if the effect is timing only) |
| Cash-based view | Timing difference of 1.2 reverses in the next period, so loss may be limited to time value and cost of financing |

The multiple-based figure of 9.6 million overstates loss if the error is a timing shift that reverses. The buyer's expert would need to show that the breach reveals lower sustainable earnings, for example because the revenue was fictitious or because the underlying contracts were not renewable.

#### Interaction with Price Adjustment

When a completion accounts mechanism has already corrected the item, a warranty claim for the same item risks double recovery. Where the adjustment mechanism is limited (for example, an NWC-only true-up) and the warranty covers the effect on earnings, claims may be complementary. Contracts usually include an anti-double-recovery clause.

#### Tax Effect and Gross-Up

Where damages are taxable in the buyer's hands, or where the underlying loss is tax deductible, parties may argue about gross-up or net-of-tax measures.

$$\text{Net loss} = \text{Gross loss} \times (1 - t)$$

for deductible losses. Contracts may deem payments as price adjustments for tax purposes. [Unverified] Tax treatment varies by jurisdiction, so tax advice is required.

### Forensic Techniques in Warranty Claims

| Technique | Application |
| --- | --- |
| Reconstruction of warranted accounts | Restate the accounts on the basis the warranty promised |
| Error and policy testing | Identify departures from GAAP or the agreed policies |
| Revenue and cut-off testing | Premature recognition, side letters, bill-and-hold |
| Provision and estimate testing | Under-provisioning of bad debt, inventory, warranty, or onerous contracts |
| Unrecorded liabilities search | Subsequent payments, legal letters, regulatory correspondence |
| Contract review | Undisclosed terms, change of control rights, MFN clauses |
| Compliance and regulatory review | Anticorruption, sanctions, data privacy, product safety |
| Data room and disclosure mapping | Whether and where the matter was disclosed |
| Run-rate and earnings quality analysis | Whether the breach affects sustainable earnings |
| Valuation re-performance | Value as warranted versus actual at the valuation date |
| Mitigation and causation analysis | Separate breach-driven loss from market or management-driven loss |
| Timeline reconstruction | When the buyer knew, and when the claim was notified |

**Example (illustrative SQL for revenue recognized before delivery)**

Table and column names are hypothetical and must be adapted to the actual ERP schema.

```sql
-- Revenue recorded in the last month before the warranty date, where
-- delivery or acceptance occurred after the warranty date.
SELECT r.contract_id,
       r.customer_id,
       r.recognition_date,
       d.delivery_date,
       d.acceptance_date,
       r.recognized_amount
FROM revenue_entries r
JOIN deliveries d ON d.contract_id = r.contract_id
WHERE r.recognition_date BETWEEN DATE '2026-09-01' AND DATE '2026-09-30'
  AND COALESCE(d.acceptance_date, d.delivery_date) > DATE '2026-09-30'
ORDER BY r.recognized_amount DESC;
```

### Disclosure, Knowledge, and Sandbagging

| Issue | Considerations |
| --- | --- |
| General vs specific disclosure | Whether a general data room disclosure qualifies warranties or only specific, fair disclosure does |
| Fair disclosure standard | Sufficient detail to identify the nature and scope of the matter |
| Buyer actual knowledge | Whether recovery is barred, preserved, or unspecified in the contract |
| Constructive knowledge | Whether information in the data room is deemed known |
| Pro-sandbagging and anti-sandbagging clauses | Express allocation of knowledge risk |
| Silent contracts | Default rules differ by jurisdiction. [Unverified] Confirm the governing law's default position |
| Diligence reports | Whether a buyer's forensic or financial diligence reports are evidence of knowledge or reliance |

Forensic reports prepared in diligence can become evidence in later disputes, so the scope, limitations, and findings should be recorded carefully.

### W&I Insurance Considerations

| Feature | Typical Practice |
| --- | --- |
| Policyholder | Usually the buyer, with subrogation against the seller limited to fraud |
| Retention | Initial portion of loss borne by the insured, often a small percentage of enterprise value, sometimes reducing over time. [Inference] Market levels vary by period and region |
| Limit | Often a percentage of enterprise value |
| Exclusions | Known matters, forward-looking statements, purchase price adjustments, underfunded pensions, certain regulatory areas, and often some or all anticorruption and sanctions matters unless specifically underwritten |
| Underwriting | Insurer reviews diligence reports, so diligence quality affects coverage |
| Claims process | Notification, proof of loss, and often insurer participation in dispute handling |
| Interaction with earnouts | Earnout shortfalls and forward-looking projections are generally not covered |

With W&I insurance, the seller's residual exposure is often limited to a small cap (sometimes nominal), so the forensic quantification is aimed at the insurer. Insurers typically do not cover loss arising from matters the buyer knew about before inception.

### Overlap Between Earnouts and Warranty Claims

#### Set-Off

Buyers often seek to set off warranty or indemnity claims against unpaid earnout amounts. Contracts differ on whether set-off requires:

- A finally determined or agreed claim, or merely a good-faith claimed amount.
- A deposit into escrow instead of withholding.
- Notice and a fixed timetable.

**Example**

| Item | Amount (USD m) |
| --- | --- |
| Earnout determined as payable | 12.5 |
| Buyer's notified warranty claim (contested) | 4.0 |
| Set-off permitted only for finally determined claims | Pay 12.5 and pursue the claim separately |
| Set-off permitted for good-faith claims into escrow | Pay 8.5, place 4.0 in escrow pending resolution |

#### Earnout Mispricing Through Misstated Baselines

If warranty breaches affect the baseline against which earnout targets were set, such as historical EBITDA being overstated, the buyer may argue the earnout target was too easy or the target price too high. The adjustment route (price, earnout reset, or warranty damages) depends on the contract. [Inference] Courts may be reluctant to rewrite negotiated earnout targets where the agreement is clear.

#### Consistency of Positions

A buyer who argues that historical profits were overstated (warranty claim) while also arguing that the business is performing as well as before (to resist the earnout) may face credibility issues. Likewise, a seller who argues the business was robust must reconcile that with post-completion results. Forensic reports should be internally consistent across proceedings.

### Procedure and Evidence in Warranty Claims

| Stage | Practical Points |
| --- | --- |
| Claim notification | Meet contractual form and deadline. Include sufficient description, and a good-faith estimate where required |
| Investigation and preservation | Issue document preservation notices. Secure data and former employee access |
| Pre-action correspondence | Exchange of positions and evidence, subject to privilege and without prejudice protection |
| Expert evidence | Expert reports on accounting issues, valuation, and loss. Independence and duty to the tribunal |
| Forum | Court or arbitration according to the agreement |
| Settlement | Without prejudice negotiation, mediation, or negotiated escrow release |
| Enforcement and recovery | Escrow release, insurer payment, or enforcement against seller |

### Worked Example: Combined Earnout and Warranty Dispute

**Example**

A buyer acquires Brightwave Software Ltd. for an enterprise value of 120.0 million, comprising 100.0 million at completion and an earnout of up to 20.0 million based on EBITDA in the first 12 months post-completion. The earnout scale is linear between a floor of 8.0 million and a target of 12.0 million. The agreement includes a financial statements warranty, a general warranty cap of 30.0 million, a deductible basket of 2.0 million, a 24-month survival period, and a clause permitting set-off against the earnout of amounts finally determined or agreed.

**Step 1. Earnout calculation dispute.**

| Item | Buyer | Seller |
| --- | --- | --- |
| Reported EBITDA | 9.00 | 9.00 |
| Group allocation | 0.00 | +1.40 (not permitted by agreement) |
| Integration costs | 0.00 | +0.80 (excluded by definition) |
| Cost of buyer-imposed rebranding | 0.00 | +0.30 (buyer discretionary) |
| **Contractual EBITDA** | **9.00** | **11.50** |

- Buyer earnout: $20.0 \times (9.00 - 8.0)/4.0 = 5.00$.
- Seller earnout: $20.0 \times (11.50 - 8.0)/4.0 = 17.50$.
- Dispute: 12.50 million.

**Step 2. Entitlement analysis.**

| Item | Clause Analysis | Assessed Outcome |
| --- | --- | --- |
| Group allocation | Agreement lists permitted deductions and excludes corporate charges | Seller succeeds (1.40) |
| Integration costs | Definition excludes costs incurred to integrate into the buyer group | Seller succeeds (0.80) |
| Rebranding cost | No express exclusion. Buyer exercised commercial discretion, and efforts covenant is "commercially reasonable" | Seller claim fails on the calculation route. May be pursued as a conduct claim |

Expert-determined contractual EBITDA: $9.00 + 1.40 + 0.80 = 11.20$.

$$E = 20.0 \times \frac{11.20 - 8.0}{4.0} = 16.00$$

**Step 3. Buyer's warranty claim.** The buyer finds that 2.5 million of annual recurring revenue was recognized under contracts that were cancellable without penalty and later cancelled, which the buyer argues breached the financial statements warranty. EBITDA effect is 1.0 million per year on a run-rate basis, and the buyer paid 10 times EBITDA.

| Measure | Calculation | Amount (USD m) |
| --- | --- | --- |
| Buyer's diminution claim | $1.0 \times 10$ | 10.0 |
| Seller's position (timing only, partially recovered through renewals) | Estimated 30 percent permanent | 3.0 |
| Basket (deductible) | 2.0 |  |
| Recoverable at buyer's number | $10.0 - 2.0$ | 8.0 |
| Recoverable at seller's number | $3.0 - 2.0$ | 1.0 |

**Step 4. Set-off and payment.** The agreement permits set-off only against amounts finally determined or agreed. At the buyer's claim the net outcome would be $16.00 - 8.00 = 8.00$ million. Because the warranty claim has not been determined, the buyer must pay 16.00 million and pursue the warranty claim in the contractual forum. If the parties settle the warranty claim at 4.0 million after basket treatment, the net outcome is $16.00 - 4.00 = 12.00$ million.

**Output**

| Item | Result |
| --- | --- |
| Earnout disputed amount | 12.50 million |
| Earnout determined | 16.00 million |
| Warranty claim range after basket | 1.0 to 8.0 million |
| Net cash range after both | 8.0 to 15.0 million |
| Notable issues | Overlap between earnout metric and warranty loss, set-off mechanics, run-rate versus timing |

The figures are illustrative and the determinations are hypothetical.

**Consistency check.** The buyer's warranty claim says run-rate EBITDA was overstated by 1.0 million. The seller's earnout case says EBITDA after adjustment was 11.20 million. The expert should test whether the cancelled contracts also affect the earnout-period EBITDA, to avoid the same loss reducing both the earnout and warranty damages twice.

### Strategy and Practical Considerations

```mermaid
flowchart LR
    A[Identify issue] --> B{Accounting calculation?}
    B -- Yes --> C[Earnout or price adjustment mechanism]
    B -- No --> D{Breach of statement of fact?}
    D -- Yes --> E[Warranty claim]
    D -- No --> F{Known identified risk?}
    F -- Yes --> G[Specific indemnity]
    F -- No --> H{Conduct after completion?}
    H -- Yes --> I[Covenant or good faith claim]
    H -- No --> J[Assess other remedies]
    C --> K[Check overlap, time bars, set-off]
    E --> K
    G --> K
    I --> K
    K --> L[Select forum and build evidence]
```

**Key Points**

- **Seller-side earnout planning.** Seek precise definitions, protective operating covenants, information rights, acceleration events, and a clear route to expert determination.
- **Buyer-side earnout planning.** Preserve operational flexibility, define permitted accounting and allocations, limit acceleration, and secure set-off rights.
- **Warranty claims.** Track survival and notice deadlines from completion. Preserve evidence early. Separate breach, causation, and quantum.
- **Avoid inconsistent narratives.** Positions in the earnout and warranty tracks should be reconcilable.
- **Quantify ranges.** Present low, central, and high cases with explicit assumptions.
- **Consider settlement structures.** Netting earnout and warranty positions, escrow release, deferred payments, or price reduction can resolve both disputes together.

### Common Pitfalls

- Missing notice or time-bar requirements for earnout statements and warranty claims.
- Disputing earnout metrics without tying each adjustment to a clause.
- Assuming implied good faith duties will fill gaps in the express covenants.
- Treating all accounting differences as errors when the agreement locks in consistent policies.
- Using a multiple-based damages measure for timing differences that reverse.
- Failing to test the disclosure letter and data room before concluding a warranty is breached.
- Ignoring buyer knowledge and sandbagging provisions.
- Double counting the same loss through price adjustment, earnout reduction, and warranty damages.
- Overlooking set-off wording, escrow mechanics, or insurance retention.
- Neglecting seller-side manipulation risk where the seller controls operations during the earnout period.
- Failing to preserve source data, communications, and personnel access after completion.
- Presenting a counterfactual without independent benchmarks or sensitivity ranges.
- Inconsistent expert positions between parallel proceedings.

**Conclusion**

Earnout disputes and warranty claims convert transaction promises into post-completion cash outcomes, and both are resolved primarily by contract wording. Earnout disputes center on how a performance metric is defined and measured, and whether the buyer's conduct distorted it. Warranty claims center on whether a statement of fact was untrue, what loss it caused, and which limitations apply. Forensic accountants add value by rebuilding the metric or warranted position from source data, building counterfactuals with explicit assumptions, separating timing differences from sustainable earnings effects, and ensuring that overlapping routes (price adjustment, earnout, warranty, indemnity, and insurance) do not lead to double recovery or inconsistent positions.

**Related Topics**

- Purchase Price Adjustment Disputes and Expert Determination
- Net Working Capital, Net Debt, and Debt-Like Items
- Contingent Consideration Accounting under IFRS 3 and ASC 805
- Damages Quantification and Valuation Date Selection
- Warranty and Indemnity Insurance Underwriting and Claims
- Implied Covenants, Good Faith, and Efforts Standards
- Fraud Carve-Outs and Fraudulent Misrepresentation Claims
- Disclosure Letters, Data Room Disclosure, and Knowledge Qualifiers
- Counterfactual and But-For Analysis in Commercial Disputes
- Expert Witness Reporting and Independence
- Escrow, Holdback, and Set-Off Mechanisms
- Revenue Recognition and Cut-Off Testing in Disputes