## Construction Contracts and Long Term Projects


### Scope and Purpose

This reference covers the accounting for construction contracts and other long-term projects (buildings, infrastructure, shipbuilding, engineering, procurement and construction (EPC), defense and aerospace programs, large software and systems integration, and capital equipment). It addresses US GAAP and IFRS, then treats the forensic accounting view: how misstatement and fraud arise in long-duration contracting and how they are detected.

**Key Points**

- Long-term contracts are exposed to a recurring set of judgments: identifying the contract and its performance obligations, estimating total cost at completion, measuring progress, estimating variable consideration, and recognizing losses.
- Because revenue depends on estimates that management controls, these contracts are among the highest-risk areas for earnings management and financial statement fraud.
- Paragraph citations, relief provisions, and local adaptations differ by jurisdiction and standard version. Outcomes depend on contract terms and local law. Verify against current authoritative text before relying on any conclusion.

### Governing Standards

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Revenue from contracts | ASC 606 (five-step model) | IFRS 15 |
| Contract costs (obtaining, fulfilling) | ASC 340-40 | IFRS 15.91 to 15.104 |
| Loss provisions on contracts | ASC 605-35 (loss provision guidance retained for construction-type and production-type contracts) | IAS 37 (onerous contracts), IFRS 15 |
| Borrowing costs | ASC 835-20 | IAS 23 |
| Claims and unapproved change orders | ASC 606 (contract modifications, variable consideration) | IFRS 15 (contract modifications, variable consideration) |
| Government contract costs | ASC 912 (contractors, federal government), FAR / CAS cost principles | Jurisdiction-specific |
| Warranties | ASC 460, ASC 606-10-55-30 to 55-35 | IAS 37, IFRS 15.B28 to B33 |
| Joint arrangements | ASC 323, ASC 810, ASC 808 | IFRS 11, IFRS 10, IAS 28 |
| Foreign currency | ASC 830 | IAS 21 |
| Leases (equipment, site) | ASC 842 | IFRS 16 |
| Legacy long-term contract methods | ASC 605-35 percentage-of-completion and completed-contract (largely superseded for revenue) | IAS 11, IFRIC 15 (replaced by IFRS 15) |

### Contract Types and Risk Allocation

| Contract type | Pricing mechanism | Cost risk bearer | Accounting and forensic emphasis |
| --- | --- | --- | --- |
| Fixed-price (lump-sum) | Fixed total price | Contractor | EAC accuracy, loss provisions, change orders |
| Cost-plus (fixed fee, percentage fee, award fee) | Reimbursed costs plus fee | Customer (subject to caps and allowability) | Allowable cost testing, fee variability, overhead allocation |
| Time-and-materials | Hourly rates plus materials | Shared | Rate support, timekeeping, markup validity |
| Unit-price | Price per quantity installed | Shared (quantity risk with owner) | Quantity measurement, survey disputes |
| Guaranteed maximum price (GMP) | Cost-plus with ceiling | Contractor above ceiling | Savings sharing, contingency use |
| Design-build / EPC / turnkey | Often fixed price covering design and construction | Contractor | Single or multiple performance obligations, liquidated damages |
| Public-private partnership (PPP) / concession | Construction plus operation | Varies | Service concession accounting (IFRIC 12 or ASC 853) |

### Five-Step Model Applied to Construction Contracts

```mermaid
flowchart TD
    A["Step 1: Identify the contract"] --> B["Step 2: Identify performance obligations"]
    B --> C["Step 3: Determine transaction price"]
    C --> D["Step 4: Allocate price to obligations"]
    D --> E["Step 5: Recognize revenue"]
    E --> F["Over time: measure progress"]
    E --> G["Point in time: control transfers"]
    A -.-> A1["Combination, modifications, collectibility"]
    B -.-> B1["Distinct versus highly interrelated promises"]
    C -.-> C1["Variable consideration, claims, financing, noncash"]
    D -.-> D1["Relative stand-alone selling price"]
    F -.-> F1["Input or output method, catch-up adjustments"]
```

#### Step 1: Identify the Contract

- A contract exists when it is approved, rights and payment terms are identifiable, it has commercial substance, and collection of consideration is probable.
- Contracts entered at or near the same time with the same customer (or related parties) are combined if negotiated as a package, if the price of one depends on the other, or if the goods or services are a single performance obligation.
- Unpriced change orders, letters of intent, and work performed before signing require judgment. Revenue is generally not recognized for work performed without an enforceable contract, although the contract may be considered to exist once enforceability is established, with a cumulative catch-up.

#### Step 2: Identify Performance Obligations

A promised good or service is distinct if the customer can benefit from it on its own or with readily available resources and it is separately identifiable in the context of the contract.

Many construction promises (design, procurement, site preparation, construction, commissioning) are significantly integrated, producing a combined output. In that case they are generally a single performance obligation. A contractor can have multiple performance obligations when it builds separate units, provides distinct services, or sells extended warranties or operations and maintenance.

| Indicator | Points to single obligation | Points to multiple obligations |
| --- | --- | --- |
| Integration | Contractor provides a significant integration service | Components are independent |
| Customization | One element significantly modifies another | No modification |
| Interdependence | Elements are highly interrelated | Elements could be purchased separately |

#### Step 3: Transaction Price

Transaction price is the amount of consideration the entity expects to be entitled to, including:

- *Variable consideration:* incentive fees, award fees, early-completion bonuses, liquidated damages (reductions), penalties, price escalation, volume tiers, and claims. Estimated using the expected value or most likely amount method and constrained so that a significant reversal of cumulative revenue is not probable (US GAAP) or highly probable (IFRS wording of the constraint) [terminology differs between frameworks, but the constraint is intended to be equivalent in effect].
- *Significant financing component:* advance payments or retention held long after performance may embed financing. A practical expedient applies when the period between payment and transfer is one year or less.
- *Noncash consideration:* measured at fair value (for example, receipt of land or equity in an owner entity).
- *Consideration payable to a customer:* generally reduces the transaction price.
- *Retention (retainage):* typically a receivable or contract asset, depending on whether the right is conditional only on the passage of time.

#### Step 4: Allocation

If there are multiple performance obligations, allocate the transaction price on the basis of relative stand-alone selling prices. Discounts and variable amounts are allocated to specific obligations only when the criteria for doing so are met.

#### Step 5: Over Time or Point in Time

Revenue is recognized over time if any one of three criteria is met (IFRS 15.35; ASC 606-10-25-27):

1. The customer simultaneously receives and consumes the benefits as the entity performs.
2. The entity's performance creates or enhances an asset that the customer controls as it is created.
3. The entity's performance does not create an asset with an alternative use to the entity, and the entity has an enforceable right to payment for performance completed to date.

Most construction on the customer's land satisfies criterion 2, because the customer controls the work in progress. Contracts for assets built in the contractor's facility, such as ships, aircraft, and modular units, often rely on criterion 3 and require analysis of alternative use and enforceable right to payment. The enforceable right to payment must cover cost plus a reasonable margin (or a reasonable proportion of the expected margin) through the term of the contract. Termination clauses, local law, and payment schedules can be decisive [legal analysis is required].

If none of the criteria is met, revenue is recognized at the point in time when control transfers. Under this outcome, contract costs are generally carried in inventory or contract fulfillment costs until revenue recognition.

### Measuring Progress

#### Input Methods

Cost-to-cost, labor hours, machine hours. These are most common because they rely on data in the accounting system.

$$P_t=\frac{C_t}{EAC_t}$$



$$R_t=P_t\times TP$$



$$\text{Period revenue}=R_t-R_{t-1}$$

where $C_t$ is cumulative cost incurred (adjusted as described below), $EAC_t$ is the estimate at completion of total cost, and $TP$ is the transaction price (updated for variable consideration and modifications).

Adjustments to the cost-to-cost measure:

- Exclude costs that do not depict transfer of control, for example wasted materials, labor inefficiencies not reflected in the price, and costs of design errors or rework.
- *Uninstalled materials:* if the cost is not proportionate to progress, the cost of materials is recognized at cost with no margin (zero margin) until installed, provided the criteria in ASC 606-10-55-21 / IFRS 15.B19 are satisfied: the good is distinct, the customer is expected to obtain control well before receiving services related to it, the cost is significant relative to total expected cost, and the entity procures the good from a third party without significant involvement in design and manufacture.
- Intercompany or related-party profit embedded in costs is eliminated.
- Costs of uninstalled customized materials that are not distinct remain in the measure only if consistent with progress.

#### Output Methods

Surveys of work performed, appraisals of results achieved, milestones reached, units produced or delivered, and time elapsed. Output methods can better reflect progress, but need reliable information and can penalize contractors if value is not directly observable.

The practical expedient "right to invoice" (ASC 606-10-55-18; IFRS 15.B16) permits revenue recognition in the amount invoiced when the invoiced amount corresponds directly to the value transferred to the customer.

#### Changes in Estimates

Changes in the measure of progress, EAC, or transaction price are changes in estimate accounted for prospectively through cumulative catch-up: revenue is adjusted in the period the estimate changes, so that cumulative revenue reflects the revised progress and price.

$$\text{Catch-up adjustment}=\left(P_{new}\times TP_{new}\right)-R_{prior\ cumulative}$$

#### Worked Example: Cost-to-Cost with Estimate Revision

A contractor has a fixed-price contract with a transaction price of $20,000,000. Initial EAC is $16,000,000.

| Year | Cumulative cost | EAC | Progress | Cumulative revenue | Period revenue | Period cost | Period gross profit |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | $4,000,000 | $16,000,000 | 25.0% | $5,000,000 | $5,000,000 | $4,000,000 | $1,000,000 |
| 2 | $11,200,000 | $17,500,000 | 64.0% | $12,800,000 | $7,800,000 | $7,200,000 | $600,000 |
| 3 | $17,500,000 | $17,500,000 | 100.0% | $20,000,000 | $7,200,000 | $6,300,000 | $900,000 |

Total gross profit is $2,500,000 ($20,000,000 less $17,500,000). In Year 2, the increase in EAC reduces the margin on the portion already completed through a cumulative catch-up.

Journal entries (Year 2):

| Account | Debit | Credit |
| --- | --- | --- |
| Contract costs (or direct expenses) | $7,200,000 |  |
| Cash, payables, and others |  | $7,200,000 |
| Contract asset (or receivable) | $7,800,000 |  |
| Revenue |  | $7,800,000 |

```python
tp = 20_000_000
data = [(4_000_000, 16_000_000), (11_200_000, 17_500_000), (17_500_000, 17_500_000)]
prev_rev = 0
prev_cost = 0
for year, (cum_cost, eac) in enumerate(data, 1):
    progress = cum_cost / eac
    cum_rev = progress * tp
    period_rev = cum_rev - prev_rev
    period_cost = cum_cost - prev_cost
    print(year, round(progress * 100, 1), cum_rev, period_rev, period_cost, period_rev - period_cost)
    prev_rev, prev_cost = cum_rev, cum_cost
```

**Output**

```plaintext
1 25.0 5000000.0 5000000.0 4000000 1000000.0
2 64.0 12800000.0 7800000.0 7200000 600000.0
3 100.0 20000000.0 7200000.0 6300000 900000.0
```

(Floating-point display may vary slightly by environment.)

#### Worked Example: Uninstalled Materials

A contract has a transaction price of $30,000,000 and EAC of $24,000,000. Cumulative costs include $3,000,000 of specialized equipment procured from a third party, delivered to the site and not yet installed. Total costs incurred to date are $12,000,000, and the contractor concludes the uninstalled-materials criteria are met.

- Costs for progress measurement: $12,000,000 − $3,000,000 = $9,000,000
- Progress, excluding the equipment from both numerator and the EAC denominator adjustment: $9/(24-3)=42.86\%$
- Revenue on work other than equipment: $0.4286\times(\$30{,}000{,}000-\$3{,}000{,}000)=\$11{,}571{,}429$
- Revenue for equipment recognized at cost (zero margin): $3,000,000
- Cumulative revenue: $14,571,429

Ignoring the adjustment gives progress of $12/24=50\%$ and revenue of $15,000,000, which overstates revenue by approximately $428,571 in this simplified illustration.

### Contract Modifications, Change Orders, and Claims

#### Modifications (ASC 606-10-25-10 to 25-13; IFRS 15.18 to 15.21)

A modification is a change in scope, price, or both that is approved by the parties (approval can be written, oral, or implied by customary business practice).

| Scenario | Condition | Accounting |
| --- | --- | --- |
| Separate contract | Added distinct goods or services priced at stand-alone selling price | Account for as a new contract |
| Termination of old and creation of new | Remaining goods or services are distinct from those already provided | Prospective |
| Part of the existing contract | Remaining goods or services are not distinct from the original, as is typical for single-obligation construction | Cumulative catch-up adjustment to revenue |

**Unpriced change orders and unapproved scope:** if the scope has been approved but price has not, estimate the change in transaction price as variable consideration subject to the constraint. If the scope is not approved, the modification does not exist for accounting purposes until approved.

#### Claims and Disputes

Claims against the customer for additional compensation (delay, disruption, acceleration, differing site conditions) are variable consideration or modifications, depending on the facts. Revenue is recognized only to the extent it is probable (US GAAP) or highly probable (IFRS) that a significant reversal will not occur. Evidence includes:

- Contractual basis or legal precedent supporting entitlement.
- Additional costs being caused by customer actions, not contractor performance.
- Costs identifiable and reasonable.
- Objective evidence that substantiates the claim (contemporaneous logs, schedules, expert opinion).

Claims **against** the contractor (liquidated damages, defects, third party) are accrued under ASC 450 or IAS 37 or recognized as a reduction of transaction price when they are penalties under the contract.

**Example: Unpriced Change Order**

An approved scope change adds work estimated to cost $1,000,000. The customer has verbally agreed to reimburse cost with a margin, but the amount is not documented. The contractor estimates the most likely price at $1,250,000. Because past experience with this customer shows frequent disputes about margin, management constrains the estimate to $1,100,000. This amount is added to the transaction price, and cumulative catch-up is recorded when the modification is approved. If the dispute is later resolved at $1,250,000, the incremental $150,000 is recognized as the constraint is resolved.

### Loss-Making and Onerous Contracts

#### US GAAP (ASC 605-35-25-45 and following)

Provisions for losses on construction-type and production-type contracts are recognized in full in the period when the loss becomes evident. A loss is evident when the estimated total costs exceed the estimated total revenue. The loss is recognized in full, regardless of the stage of completion. These provisions are applied at the level of the contract, or a combined or segmented contract unit.

#### IFRS (IAS 37.66 to 69, IFRS 15 context)

A contract is onerous when unavoidable costs of meeting its obligations exceed the economic benefits expected to be received. Under IAS 37 as amended (effective for annual periods beginning on or after 1 January 2022), unavoidable costs comprise incremental costs of fulfilling the contract and an allocation of other costs directly related to contract activities. A provision is recognized for the present obligation.

**Example: Loss Provision**

A contract has a transaction price of $8,000,000 and EAC of $9,500,000. At the end of Year 1, 30% progress is achieved ($2.85M cumulative costs / $9.5M).

| Item | Amount |
| --- | --- |
| Revenue recognized (30% × $8,000,000) | $2,400,000 |
| Costs recognized | $2,850,000 |
| Gross loss on work done | $450,000 |
| Total expected loss | $1,500,000 |
| Additional provision required | $1,050,000 ($1,500,000 − $450,000) |

Entry: Dr Provision for contract loss (cost of sales) $1,050,000; Cr Accrued contract loss liability $1,050,000. In subsequent periods, the provision is applied against costs so that the remaining periods report zero margin.

### Contract Costs

#### Costs to Obtain (ASC 340-40-25-1; IFRS 15.91)

Incremental costs of obtaining a contract, such as sales commissions payable only if the contract is won, are capitalized and amortized if the amortization period exceeds one year (a practical expedient allows expensing if one year or less). Bid and proposal costs, legal fees, and travel are expensed as incurred when they would be incurred regardless of whether the contract is obtained, unless explicitly chargeable to the customer.

#### Costs to Fulfill (ASC 340-40-25-5; IFRS 15.95)

Costs that are not within the scope of another standard (inventory, PP&E, intangibles) are capitalized when they:

1. Relate directly to a contract or anticipated contract.
2. Generate or enhance resources that will be used to satisfy future performance obligations.
3. Are expected to be recovered.

Examples include mobilization, set-up, and design costs on contracts. Costs expensed as incurred include general administration, wasted costs, and costs relating to satisfied performance obligations.

Contract fulfillment costs are amortized consistent with the pattern of transfer of goods or services, and are tested for impairment (carrying amount exceeds the remaining consideration expected less costs directly related to providing the goods or services).

**Pre-contract costs on over-time contracts:** many costs incurred before award (for example mobilization) are capitalized as fulfillment costs if they meet the criteria, but this should not be used to disguise unrecoverable bid costs.

### Contract Balances and Presentation

| Balance | Definition | Presentation |
| --- | --- | --- |
| Contract asset | Right to consideration for work done, conditional on something other than the passage of time | Separate line, net per contract |
| Receivable | Unconditional right to consideration | Receivable |
| Contract liability | Obligation to transfer goods or services for consideration already received or due | Separate line, net per contract |
| Retainage receivable | Amount withheld by the customer until completion or acceptance | Receivable or contract asset, depending on conditions |

Contract assets and liabilities are presented on a net basis at the contract level, not across contracts. Terms commonly seen in construction practice are "costs and estimated earnings in excess of billings" (underbillings) and "billings in excess of costs and estimated earnings" (overbillings).

**Example: Contract Balance Computation**

| Item | Amount |
| --- | --- |
| Cumulative revenue recognized | $12,800,000 |
| Cumulative billings | $10,500,000 |
| Net position | $2,300,000 contract asset (underbilling) |

If cumulative billings were $14,000,000, the net position would be a contract liability (overbilling) of $1,200,000.

#### Required Disclosures

- Disaggregation of revenue (by contract type, customer, geography, timing).
- Opening and closing balances of contract assets and liabilities, and revenue recognized from opening contract liabilities.
- Remaining performance obligations (backlog) and when they are expected to be recognized (with permitted exemptions).
- Significant judgments: method and inputs for measuring progress, variable consideration constraint, and determination of timing.
- Changes in estimates affecting current and future periods, including material cumulative catch-ups, and aggregate loss provisions.
- Assets recognized from contract costs and their amortization.
- Claims, litigation, guarantees, and commitments.

### Segmenting, Combining, and Joint Arrangements

- *Joint ventures and consortia:* a contractor may account for its share of a joint operation (assets, liabilities, revenue, expenses) or use equity accounting for a joint venture, depending on rights and obligations (IFRS 11, ASC 810, ASC 323, ASC 808). Joint and several liability for the whole project can require recognition of obligations of partners that default.
- *Subcontractors:* gross or net presentation depends on whether the contractor is principal (controls the services before transfer) or agent. Pass-through costs where the contractor does not control the work may be presented net, though in most general contracting arrangements the contractor acts as principal.
- *Service concession arrangements:* operators who build public infrastructure and operate it for a period follow IFRIC 12 (intangible asset model, financial asset model, or both) or ASC 853 (operators generally do not recognize the infrastructure as PP&E and apply ASC 606 to construction and operation).

### Government and Cost-Reimbursable Contracts

- Cost-plus contracts with governments follow allowable cost rules (for example, Federal Acquisition Regulation Part 31 and Cost Accounting Standards in the US) that govern what may be reimbursed. Unallowable costs (entertainment, certain lobbying, fines) must be excluded from billings.
- Provisional billing rates for indirect costs (fringe, overhead, G&A) are adjusted when final rates are approved after audit. Revenue should reflect expected final rates, with variable consideration constraints.
- Contingent fee, award fee, and incentive fee structures are variable consideration.
- Termination for convenience clauses can create enforceable right to payment for costs incurred plus profit, which affects over-time analysis.

### Foreign Currency, Escalation, and Other Specialized Issues

- *Foreign currency contracts:* revenue is translated at the spot rate when control transfers (over time, at rates approximating average rates for the period). Contract assets and liabilities are nonmonetary or monetary according to their nature, and the classification affects remeasurement [judgment required]. Embedded foreign currency derivatives may require separate recognition.
- *Price escalation clauses and indexed contracts:* variable consideration.
- *Hyperinflation:* IAS 29 can affect contract measurement for entities in hyperinflationary economies.
- *Warranties and defect liability periods:* assurance-type warranties are accrued, and service-type warranties are separate performance obligations.
- *Capitalized borrowing costs:* IFRS and US GAAP treat construction in the contractor's own account (spec building, own-use assets) differently from construction for others. Where revenue is recognized over time, the work in progress is generally not a qualifying asset for IAS 23 purposes under a 2019 IFRS Interpretations Committee agenda decision, although jurisdictional practice varies.
- *Completed-contract method:* no longer permitted as a revenue policy under ASC 606 and IFRS 15 where over-time criteria are met. It remains used in tax in certain circumstances (see below).

### Legacy Methods

The legacy percentage-of-completion and completed-contract methods under ASC 605-35 and IAS 11 remain useful for analyzing older financial statements and for forensic work on historical periods.

| Method | Legacy condition | Result |
| --- | --- | --- |
| Percentage-of-completion | Reasonably dependable estimates of revenue, cost, and progress | Revenue recognized as work progresses |
| Completed-contract | Estimates not reasonably dependable, or short-duration contracts | Revenue and costs deferred until completion |
| Combined and segmented contracts | Contracts with related negotiation, execution, or pricing | Treated as single or separate profit centers |

Cost-to-cost and efforts-expended methods under legacy guidance have a close analog in the input methods under current standards. Differences arise in the identification of obligations, constraint on variable consideration, and treatment of uninstalled materials.

### Income Tax and Indirect Tax Considerations

This summary is general and not tax advice. Tax rules differ by jurisdiction.

- In the US, IRC §460 requires percentage-of-completion for many long-term contracts, with exceptions for small contractors (gross receipts test) and home construction contracts. The completed-contract method for tax is available only within those exceptions. Tax and book methods generally differ, creating deferred taxes under ASC 740 or IAS 12.
- Retainage, progress billings, and advance payments may be taxed at different times from financial reporting recognition.
- Indirect taxes (VAT, GST, sales and use taxes, withholding) affect contract pricing and cash flow.

### Forensic Accounting Perspective

Long-term contracts give management discretion over estimates, and the margin is often assessed only at completion. These conditions create fraud risk. Typical drivers are covenant pressure, bonus targets, bidding underpricing (the "winner's curse"), competition for new contracts, and a culture that discourages bad news on project status.

#### Fraud and Misstatement Taxonomy

| Scheme | Mechanism | Principal red flags | Key procedures |
| --- | --- | --- | --- |
| Understated EAC | Underestimating costs to complete to accelerate revenue and defer losses | EAC unchanged for long periods; sudden large EAC increases in late stages; margin fade at completion | Compare EAC to actual burn rates; engineer's independent estimate; review subcontractor commitments |
| Overstated progress | Overstating costs incurred, prepaying vendors, or recording uninstalled materials | Progress exceeds physical progress; unusual year-end vendor payments; materials not on site | Site inspection; quantity surveyor certification; vendor confirmations |
| Overbilling and front-loading | Billing ahead of progress to accelerate cash, or inflating schedule of values for early items | Large and growing overbillings; early items with disproportionate values | Review schedule of values; compare to progress certification |
| Unapproved change orders and claims booked as revenue | Recognizing unapproved or unsupported claims | Claims revenue accumulating without approval; disputes with customers not disclosed | Review correspondence; legal letter; customer confirmations |
| Loss deferral | Delaying loss provisions on unprofitable contracts | Contracts with negative or zero estimated margin that show reported profit; shrinking contingency | Contract-level margin analysis; backlog profitability review |
| Cost shifting between contracts | Moving costs from fixed-price (loss) to cost-plus (reimbursed) or from current to future jobs | Cost anomalies by contract; unusual journal entries and reclassifications | Cost transfer analysis; timesheet and invoice matching |
| Contingency and reserve manipulation | Releasing contingency, warranty, or loss reserves to inflate margin | Contingency released near period end without risk-based support | Rollforward analysis; project risk registers |
| Fictitious or inflated costs | Phantom vendors, inflated invoices, kickbacks, collusion with subcontractors | Round-number invoices; vendors with no physical presence; duplicate payments | Vendor master analysis; invoice-to-site matching; Benford-type testing [Inference: tests are screening aids, not proof] |
| Cost-plus billing fraud (government) | Billing unallowable costs, mischarging labor between contracts, inflating indirect rates | Labor charges inconsistent with work site records; unusual timekeeping changes | Time and attendance testing; allowability review; indirect rate reconciliation |
| Bid rigging and bribery | Collusive bidding, bribes to secure awards | Repeated award patterns; unusual consultancy or agent fees; bids clustering | Vendor and agent due diligence; payment tracing; compliance review (for example, anti-corruption laws) |
| Change-order abuse | Inflated, backdated, or duplicated change orders | Change orders approved after work completion; margin higher than base contract | Approval trail; field records; comparison to market rates |
| Percentage-of-completion switching | Changing the progress method or estimating approach to hit targets | Frequent policy changes; method inconsistent with similar contracts | Policy review; sensitivity re-performance under alternative methods |
| Related-party subcontracting | Subcontracting to affiliates at inflated prices | Subcontractors with shared addresses or officers; unusual pricing | Ownership searches; benchmark pricing |
| Retainage and holdback manipulation | Timing of release to shift costs or revenue across periods | Large release near period end; disputed holdbacks | Contract term review; lien waiver and confirmation procedures |
| Customer deposit and advance misuse | Using advances from new contracts to fund older contracts (Ponzi-like pattern) | Rising overbillings with deteriorating cash; delays on earliest projects | Project-level cash flow tracing; bank account reconciliation |

#### Margin Fade and Estimate Behavior

A hallmark of manipulated estimates is a pattern in which reported margin remains stable or rises until late in the project and then collapses.

```mermaid
flowchart TD
    A["Aggressive bid or cost pressure"] --> B["Actual cost trends exceed budget"]
    B --> C{"Management response"}
    C -->|"Revise EAC upward"| D["Loss or margin reduction recognized promptly"]
    C -->|"Hold EAC flat"| E["Overstated progress and revenue"]
    E --> F["Growing underbilling or deferred cost"]
    F --> G["Late-stage EAC jump"]
    G --> H["Cumulative catch-up: large loss in final periods"]
    C -->|"Shift costs"| I["Cost moved to other contracts or periods"]
    I --> J["Distorted margins across portfolio"]
```

Forensic indicators of this behavior:

- Gross margin by contract is flat for most of the life and then declines abruptly.
- Cost-to-complete estimates are not updated despite change orders and schedule slippage.
- Large cumulative catch-up adjustments (positive or negative) occur in single periods.
- Management reports "no changes in estimates" for several consecutive quarters on troubled projects.
- Overbillings or underbillings grow without a clear commercial reason.
- Backlog margin quality declines while reported margins are stable.

#### Analytical Procedures

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Estimate drift | (EAC at date − Initial EAC) ÷ Initial EAC | Flat drift in complex projects suggests understatement |
| Progress gap | Reported % complete − Independent certified % | Positive gap implies overstatement of revenue |
| Underbilling ratio | Contract assets ÷ Revenue | Rising trend suggests aggressive recognition or weak collection [Inference] |
| Margin fade | Initial margin − Final margin | Large fade indicates that estimates were not realistic |
| Cumulative catch-up ratio | Catch-up adjustment ÷ Period revenue | Large ratios suggest unreliable estimates |
| Cost burn versus progress | Cost % − Physical % complete | Cost running ahead of progress is a warning of inflated costs or prepayments |
| Revenue-to-cash conversion | Cash collected ÷ Revenue | Persistent shortfall suggests unsupported revenue |
| Change order intensity | Approved change orders ÷ Original contract value | High intensity with low claim recognition can indicate suppressed costs |
| Contingency utilization | Contingency released ÷ Initial contingency | Early release suggests earnings management |
| Backlog coverage | Backlog ÷ Annual revenue | Overstated backlog can mask deteriorating pipeline |

Progress overstatement exposure:

$$\text{Overstatement}=(P_{reported}-P_{certified})\times TP$$

Impact of understated EAC on cumulative revenue:

$$\Delta R=TP\times\left(\frac{C}{EAC_{understated}}-\frac{C}{EAC_{true}}\right)$$

General models such as the Beneish M-score may be used as a screen, although percentage-of-completion contractors with large contract assets can produce false positives [Inference]:

$$M=-4.84+0.920\,DSRI+0.528\,GMI+0.404\,AQI+0.892\,SGI+0.115\,DEPI-0.172\,SGAI+4.679\,TATA-0.327\,LVGI$$

#### Worked Forensic Example: Understated EAC

A contractor has a fixed-price contract with a transaction price of $50,000,000. Reported EAC is $40,000,000 (expected margin 20%). Costs incurred to date are $30,000,000. An independent engineer estimates that the true cost at completion is $52,000,000, so the contract is loss-making.

| Item | Reported | Independent view |
| --- | --- | --- |
| EAC | $40,000,000 | $52,000,000 |
| Progress | $30/40=75.0\%$ | $30/52=57.7\%$ |
| Cumulative revenue | $37,500,000 | $28,846,154 |
| Cumulative cost | $30,000,000 | $30,000,000 |
| Cumulative gross profit (loss) before provision | $7,500,000 | ($1,153,846) |
| Total expected loss to be provided | None | $2,000,000 ($50,000,000 − $52,000,000) |

- Revenue overstated by approximately $8,653,846 ($37{,}500{,}000-28{,}846{,}154$).
- Cumulative profit overstated by approximately $9,000,000 once the full expected loss of $2,000,000 is recognized against the reported $7,500,000 profit ($7,500,000 + $2,000,000 = $9,500,000; the $500,000 difference arises because the independent view still shows a cumulative loss of $1,153,846 on work done, plus the remaining $846,154 of loss recorded as a provision).

Correct total reported result under the independent view equals a loss of $2,000,000: $1,153,846 on work done plus $846,154 provision. The overstatement of cumulative profit is therefore $7{,}500{,}000-(-2{,}000{,}000)=\$9{,}500{,}000$.

#### Evidence Sources and Testing Procedures

- Contract documents: base contract, amendments, change orders, claims correspondence, notices, and liquidated damages provisions.
- Project controls: baseline and updated schedules, cost reports, budget revisions, risk registers, earned value reports, and progress certificates.
- Independent verification: engineer or quantity surveyor reports, site inspections, drone or satellite imagery, and equipment delivery logs.
- Subcontractor and vendor documents: commitments, invoices, lien waivers, confirmations, and retention schedules.
- Billing and cash evidence: pay applications, owner certifications, bank statements, and lender draw reports.
- Payroll and time records: timesheets, badge or site access data, and labor allocation by job.
- ERP and journal data: manual entries near period end, entries by senior personnel, cost transfers between jobs, and EAC revision history.
- Legal and regulatory sources: litigation dockets, arbitration filings, audit reports (for government contracts), and whistleblower complaints.

#### Data Analytics: Cost Transfer Detection

The schema below is hypothetical, and date and aggregate function syntax varies by database system.

```sql
SELECT
    t.transfer_id,
    t.transfer_date,
    t.from_job_id,
    t.to_job_id,
    t.amount,
    fj.contract_type AS from_type,
    tj.contract_type AS to_type,
    t.posted_by
FROM job_cost_transfers t
JOIN jobs fj ON fj.job_id = t.from_job_id
JOIN jobs tj ON tj.job_id = t.to_job_id
WHERE fj.contract_type = 'FIXED_PRICE'
  AND tj.contract_type = 'COST_PLUS'
  AND t.amount > 25000
ORDER BY t.amount DESC;
```

**Output** (illustrative only)

| transfer_id | transfer_date | from_job_id | to_job_id | amount | from_type | to_type | posted_by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 88214 | 2025-12-30 | J-1042 | J-2210 | $410,000 | FIXED_PRICE | COST_PLUS | CFO_DELEGATE |
| 88190 | 2025-12-28 | J-1042 | J-2210 | $185,000 | FIXED_PRICE | COST_PLUS | PM_0071 |

Transfers from fixed-price to cost-plus contracts near period end, particularly when posted by senior personnel, warrant investigation of the supporting documentation and the business purpose.

#### Government Contract Fraud

- *Mischarging:* labor charged to cost-reimbursable contracts that was performed on fixed-price work.
- *Defective pricing:* submitting cost or pricing data that is not current, accurate, or complete where certification is required.
- *Unallowable cost billing:* including costs prohibited by cost principles.
- *Product substitution and false certification:* delivering non-conforming materials.
- *Indirect rate manipulation:* allocation base distortions that shift costs to reimbursable contracts.

In the US, these schemes can result in liability under the False Claims Act, with potential treble damages and penalties [verify the current statutory framework with counsel].

```mermaid
flowchart TD
    A["Allegation or analytic indicator"] --> B["Scope, legal hold, privilege"]
    B --> C["Data acquisition: ERP, project controls, billing, bank, payroll"]
    C --> D["Independent progress and EAC verification"]
    D --> E["Contract-level re-performance of revenue and loss provisions"]
    E --> F["Cost transfer and vendor testing"]
    F --> G["Related-party and flow-of-funds analysis"]
    G --> H["Quantify misstatement and damages"]
    H --> I["Report, remediation, and control recommendations"]
```

#### Public Enforcement Illustrations

Publicly reported enforcement actions have involved percentage-of-completion contractors and engineering firms, including cases alleging understated cost estimates on loss-making projects and delayed recognition of cost overruns [Unverified: confirm entity names, periods, amounts, and outcomes against primary SEC or regulator documents before citing]. These patterns are consistent with the understated-EAC and loss-deferral schemes described above.

#### Internal Controls and Prevention

- Formal, documented EAC review at each reporting date with independent project controls and finance sign-off.
- Separation between project management incentives and estimate approval.
- Independent engineering verification on high-value or high-risk contracts.
- Contract-level review of change orders and claims with legal participation before revenue is recognized.
- Restrictions and approvals over cost transfers between jobs, especially across contract types.
- Vendor master controls, three-way matching, and lien waiver requirements.
- Whistleblower channels and project audit rotation.
- Periodic look-back analysis comparing prior estimates with final outcomes to evaluate estimator bias.

### Comparative Summary of Key Judgments

| Judgment | Preparer consideration | Forensic test |
| --- | --- | --- |
| Single versus multiple performance obligations | Integration, customization, interdependence | Compare treatment across similar contracts; look for segmentation that accelerates margin |
| Over time versus point in time | Customer control, alternative use, enforceable right to payment | Legal review of termination and payment rights |
| Progress measure | Faithful depiction of transfer of control | Re-perform with alternative method; compare to physical progress |
| EAC | Current, supportable, risk-adjusted | Compare to actual burn rates and independent estimate |
| Variable consideration and claims | Constraint on reversal | Review entitlement evidence and customer history |
| Loss recognition | Full provision when loss is evident | Contract-level margin and backlog profitability analysis |
| Capitalized contract costs | Directly related, recoverable | Test for disguised bid costs or inflated recovery assumptions |

**Key Points**

- Construction revenue is typically recognized over time, and the quality of reported results depends on the quality of EAC and progress measurement.
- Uninstalled materials, unapproved change orders, and claims are recurring areas of overstatement.
- Losses on contracts must be recognized when evident. Deferral of loss recognition is a principal fraud pattern.
- Contract balances (contract assets and liabilities) reveal whether billing and revenue are aligned with performance.
- Forensic work should triangulate accounting records against independent evidence: engineering certification, site records, vendor confirmations, and bank data.

**Conclusion**

Construction contract accounting is built on estimates, and the reliability of reported revenue and profit depends on the discipline applied to cost forecasting, progress measurement, and contract-level judgments. The same features that make the accounting meaningful, namely long durations, customization, and reliance on forecasts, make it vulnerable to manipulation. Sound reporting requires contract-level analysis grounded in the specific terms and legal enforceability of each arrangement, and forensic examination should test management's estimates against independently verifiable operational facts.

**Related Topics**

- Real estate development and sales accounting
- ASC 606 and IFRS 15 principal-versus-agent analysis
- Contract modifications and variable consideration constraint analysis
- Service concession arrangements (IFRIC 12 and ASC 853)
- Earned value management and project controls for forensic analysis
- Government contract cost accounting (FAR and Cost Accounting Standards)
- False Claims Act investigations and quantification of damages
- Fraud detection analytics and Benford's Law testing
- Construction claims analysis (delay, disruption, and acceleration)
- Income tax accounting for long-term contracts (IRC §460)