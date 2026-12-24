## Over Time versus Point in Time Recognition


### Foundations and Scope

Under IFRS 15 and ASC 606 (the converged revenue standards), an entity recognizes revenue when (or as) it satisfies a **performance obligation (PO)** by transferring control of a promised good or service to the customer. A PO is a promise in a contract to transfer a distinct good or service (or a distinct series of goods or services that are substantially the same and have the same pattern of transfer). Each PO is assessed separately, once, to decide whether it is satisfied **over time** or at a **point in time**. The **transaction price** is the consideration the entity expects to be entitled to, and it is allocated to each PO.

**Control** is the ability to direct the use of, and obtain substantially all the remaining benefits from, the asset. It includes the ability to prevent others from directing the use of the asset and obtaining its benefits (IFRS 15.33; ASC 606-10-25-25). Control can be transferred continuously (over time) or at a single moment (point in time).

**Key Points**

- The determination is made for each PO, at contract inception, and is not a free accounting policy choice.
- The default is point in time. A PO is satisfied over time only if at least one of three criteria is met.
- If over time, the entity must select a single method of measuring progress that faithfully depicts the transfer of control.
- If point in time, the entity evaluates indicators of control transfer, and none of them is individually determinative.
- Both standards are substantially converged on this topic. Differences are concentrated in licensing guidance, loss-provision guidance, the probability threshold, and some policy elections.
- Paragraph references below are at section level. Specific wording and application behavior may vary by standard version, jurisdiction, and entity facts, so confirm against the current text.

### The Decision Framework

#### Step 1: Test the Three Over-Time Criteria

A PO is satisfied over time if **any one** of the following is met (IFRS 15.35; ASC 606-10-25-27):

| Criterion | Question | Typical fact patterns |
| --- | --- | --- |
| (a) Simultaneous receipt and consumption | Does the customer receive and consume the benefits as the entity performs? | Cleaning, payroll processing, logistics, SaaS, routine recurring services |
| (b) Customer controls the asset as it is created or enhanced | Is the work in progress an asset the customer controls (for example, on the customer's land or premises)? | Building on customer-owned land, renovation of customer property |
| (c) No alternative use plus enforceable right to payment | Does the entity create an asset with no alternative use to it, **and** does it have an enforceable right to payment for performance completed to date? | Custom-engineered equipment, bespoke vessels, tailored software builds, specialized aircraft components |

Criterion (c) has two cumulative conditions, and **both** must hold.

##### Criterion (a): Simultaneous Receipt and Consumption

The test asks whether another entity would need to substantially re-perform the work completed to date if it took over the remaining obligation (IFRS 15.B4; ASC 606-10-55-5). If not, the customer is consuming the benefit as performance occurs. In applying this hypothetical, the entity disregards contractual and practical limitations that would otherwise prevent transfer of the remaining obligation to another entity. A freight-forwarding service from City A to City B is a classic case, because a replacement carrier would not re-perform the segment already completed.

##### Criterion (b): Customer Controls the Asset During Construction

Control of the work in progress is evaluated using the general control principle. If the customer owns the land and the entity builds on it, the customer typically controls the asset as it is enhanced. Legal title alone is not conclusive, and the substance of who directs use and obtains benefits matters.

##### Criterion (c): Alternative Use and Enforceable Right to Payment

**Alternative use.** An asset has no alternative use if the entity is either:

1. Contractually restricted from readily directing it to another customer, **and** the restriction is substantive (the customer could enforce its rights to the promised asset), or
2. Practically limited from readily directing it to another customer, for example because redirecting would require significant rework or cause a significant economic loss.

The assessment is made at **contract inception** and is not updated unless the parties approve a modification that substantively changes the PO (IFRS 15.36; ASC 606-10-25-28). It considers the characteristics of the asset in its completed state.

**Enforceable right to payment for performance completed to date.** The entity must be entitled to an amount that at least compensates it for performance to date if the customer terminates for reasons other than the entity's failure to perform. That amount approximates the selling price of the goods or services transferred to date. In practice this means cost plus a reasonable profit margin, or a reasonable proportion of the expected margin, and not merely reimbursement of costs or compensation for lost profit (IFRS 15.B9–B13; ASC 606-10-55-11 to 55-15). Key considerations:

- The right need not be a present unconditional right to payment, but the entity must be entitled to demand or retain payment if the contract is terminated before completion.
- Contract terms, legislation, and legal precedent all bear on enforceability. Where a contract is silent, the legal environment can still create the right, or can override it.
- A payment schedule (milestones, deposits) does not by itself establish the right.
- A refundable or insufficient deposit generally fails the test.

#### Step 2: If No Over-Time Criterion Is Met, Recognize at a Point in Time

The entity evaluates indicators of control transfer (IFRS 15.38; ASC 606-10-25-30). The list is non-exhaustive and not a checklist:

1. The entity has a present right to payment for the asset.
2. The customer has legal title.
3. The customer has physical possession.
4. The customer has the significant risks and rewards of ownership.
5. The customer has accepted the asset.

Revenue is recognized at the moment control transfers, which can be earlier or later than shipment, invoice, or cash receipt.

```mermaid
flowchart TD
    A[Identify performance obligation] --> B{Customer receives and consumes benefits as entity performs?}
    B -- Yes --> OT[Satisfied over time]
    B -- No --> C{Entity performance creates or enhances asset the customer controls?}
    C -- Yes --> OT
    C -- No --> D{No alternative use AND enforceable right to payment for performance to date?}
    D -- Yes --> OT
    D -- No --> PT[Satisfied at a point in time]
    OT --> M[Select output or input method of measuring progress]
    M --> U[Update progress each period as a change in estimate]
    PT --> I[Assess indicators of control transfer]
    I --> R[Recognize revenue when control transfers]
```

### Recognition Pattern Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Cumulative Revenue: Over Time versus Point in Time (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cumulative Revenue Pattern (svg_diagram)</text>
<line x1="80" y1="260" x2="580" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="260" x2="80" y2="40" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="40" x2="580" y2="40" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />
<text x="70" y="264" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="70" y="44" text-anchor="end" font-size="11" fill="currentColor">10</text>
<text x="40" y="150" font-size="11" fill="currentColor" transform="rotate(-90 40 150)">Cumulative revenue (USD millions)</text>
<text x="230" y="280" text-anchor="middle" font-size="11" fill="currentColor">End Year 1</text>
<text x="380" y="280" text-anchor="middle" font-size="11" fill="currentColor">End Year 2</text>
<text x="530" y="280" text-anchor="middle" font-size="11" fill="currentColor">End Year 3</text>
<polyline points="80,260 230,205 380,128 530,40" fill="none" stroke="#2b6cb0" stroke-width="3" />
<circle cx="230" cy="205" r="4" fill="#2b6cb0" />
<circle cx="380" cy="128" r="4" fill="#2b6cb0" />
<circle cx="530" cy="40" r="4" fill="#2b6cb0" />
<polyline points="80,260 530,260 530,40" fill="none" stroke="#dd6b20" stroke-width="3" stroke-dasharray="8 4" />
<text x="240" y="196" font-size="11" fill="currentColor">2.5</text>
<text x="390" y="119" font-size="11" fill="currentColor">6.0</text>
<line x1="100" y1="305" x2="130" y2="305" stroke="#2b6cb0" stroke-width="3" />
<text x="138" y="309" font-size="12" fill="currentColor">Over time (cost-to-cost)</text>
<line x1="330" y1="305" x2="360" y2="305" stroke="#dd6b20" stroke-width="3" stroke-dasharray="8 4" />
<text x="368" y="309" font-size="12" fill="currentColor">Point in time (completion)</text>
</svg>

### Measuring Progress for Over-Time Obligations

The objective is to depict the entity's performance in transferring control. The method is applied consistently to similar POs and circumstances, and progress is updated each reporting period (IFRS 15.39–45, B14–B19; ASC 606-10-25-31 to 25-37, 55-16 to 55-21).

#### Output Methods

Output methods recognize revenue based on direct measurement of value transferred. Examples are surveys of performance completed, appraisals of results achieved, milestones reached, time elapsed, and units produced or delivered.

- They are the most direct depiction of value transferred, but the output must be observable and reliable.
- Units produced or delivered may not faithfully depict progress if significant work in progress exists that is not reflected in the units.
- **Right-to-invoice practical expedient:** if the entity has a right to consideration from the customer in an amount that corresponds directly with the value to the customer of performance completed to date (for example, $150 per hour of service), it may recognize revenue in the amount it has the right to invoice (IFRS 15.B16; ASC 606-10-55-18).

#### Input Methods

Input methods recognize revenue based on the entity's efforts relative to total expected inputs. Examples are resources consumed, labor hours, costs incurred, time elapsed, and machine hours.

- They require a direct relationship between inputs and the transfer of control. If inputs are incurred unevenly, the method may need adjustment.
- Adjustments are required for **inefficiencies** such as abnormal waste, rework, or cost overruns not reflecting progress.
- **Uninstalled materials:** costs of goods that are not distinct and are procured well ahead of installation can distort a cost-based measure. The entity adjusts so that revenue for those goods is recognized at **zero margin** (at cost) when all of the following hold (IFRS 15.B19; ASC 606-10-55-21):
  1. The good is not distinct.
  2. The customer is expected to obtain control of the good significantly before receiving services related to it.
  3. The cost of the transferred good is significant relative to total expected costs.
  4. The entity procures the good from a third party and is not significantly involved in designing and manufacturing it.

#### Cost-to-Cost Formula

For a cost-to-cost input method, with $EAC_t$ the estimated total cost at completion as of period $t$:

$$P_t = \frac{\text{Cumulative cost incurred}_t}{EAC_t}$$



$$\text{Cumulative revenue}_t = P_t \times TP$$



$$\text{Revenue}_t = \text{Cumulative revenue}_t - \text{Cumulative revenue}_{t-1}$$

where $TP$ is the transaction price allocated to the PO. Revisions to $EAC$ or to the transaction price are handled through a **cumulative catch-up adjustment** as a change in estimate (IAS 8; ASC 250), not through restatement of prior periods.

#### Reasonable Measurement of Outcome

If the entity cannot reasonably measure the outcome of the PO but expects to recover the costs incurred, it recognizes revenue only to the extent of costs incurred (a **zero-margin** approach) until it can reasonably measure the outcome (IFRS 15.45; ASC 606-10-25-35 to 25-37).

### Worked Example: Long-Term Construction Contract (Over Time)

**Example**

An entity builds a specialized processing facility on land owned by the customer. Criterion (b) is met (the customer controls the asset as it is built), so revenue is recognized over time using cost-to-cost.

- Transaction price: $10,000,000
- Initial estimated total cost: $8,000,000
- Year 1 cost incurred: $2,000,000
- Year 2 cost incurred: $3,400,000 (cumulative $5,400,000). Estimate revised to $9,000,000 due to cost escalation.
- Year 3 cost incurred: $3,600,000 (cumulative $9,000,000). Project complete.
- Billings: Year 1 $3,000,000, Year 2 $3,000,000, Year 3 $4,000,000

**Output**

| Year | Cumulative cost | EAC | Progress | Cumulative revenue | Year revenue | Year cost | Year gross profit |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | $2,000,000 | $8,000,000 | 25.0% | $2,500,000 | $2,500,000 | $2,000,000 | $500,000 |
| 2 | $5,400,000 | $9,000,000 | 60.0% | $6,000,000 | $3,500,000 | $3,400,000 | $100,000 |
| 3 | $9,000,000 | $9,000,000 | 100.0% | $10,000,000 | $4,000,000 | $3,600,000 | $400,000 |
| Total |  |  |  |  | $10,000,000 | $9,000,000 | $1,000,000 |

Year 2 absorbs the cumulative catch-up from the estimate revision. Applying 60% to $10,000,000 gives $6,000,000 cumulative revenue, so Year 2 revenue is the difference from the prior cumulative figure.

Year 1 contract position: cumulative revenue ($2,500,000) is below cumulative billings ($3,000,000), producing a **contract liability** of $500,000 (assuming the contract is presented net). By the end of Year 2 the position is nil, because cumulative revenue and billings are both $6,000,000.

Illustrative Year 1 entries:

```text
Dr Contract costs / Cost of revenue      2,000,000
   Cr Cash / Payables                               2,000,000

Dr Accounts receivable                   3,000,000
   Cr Contract liability                            3,000,000   (billings)

Dr Contract liability                    2,500,000
   Cr Revenue                                       2,500,000   (revenue recognized)
```

**Loss contracts:** if the revised estimate had exceeded the transaction price (for example, an $EAC$ of $10,500,000 against a price of $10,000,000), an expected loss would arise. Under IFRS this is evaluated under the onerous-contract provisions of IAS 37. Under US GAAP, loss-provision guidance for certain long-term contracts (ASC 605-35) was retained. The full expected loss is generally recognized immediately and not spread over the remaining term, although the exact scope and mechanics differ between frameworks.

### Worked Example: Point in Time Recognition

**Example**

A manufacturer sells standard catalog equipment for $500,000 with FOB destination terms and a 10-day customer inspection period tied to objective specifications that the manufacturer verified before shipment.

- Criterion (a) fails: the customer does not consume benefits as the manufacturer performs.
- Criterion (b) fails: the manufacturer builds in its own plant, and the customer does not control work in progress.
- Criterion (c) fails: the equipment is standard and can be redirected to other customers, so it has an alternative use.

The PO is therefore satisfied at a point in time. Under FOB destination, title and risks and rewards pass on delivery. Because acceptance is a formality verified against objective specifications, the inspection period does not delay control transfer (IFRS 15.B83–B86; ASC 606-10-55-85 to 55-88). Revenue of $500,000 is recognized on delivery.

If acceptance depended on subjective customer approval, or the equipment were a new design where the entity cannot objectively determine that specifications are met, control would generally not transfer until acceptance.

### Common Specialized Fact Patterns

#### Bill-and-Hold Arrangements

The entity bills but retains physical possession. Control may still transfer if **all** of the following are met (IFRS 15.B79–B82; ASC 606-10-55-81 to 55-84):

1. The reason for the arrangement is substantive (typically requested by the customer).
2. The product is identified separately as belonging to the customer.
3. The product is ready for physical transfer to the customer.
4. The entity cannot use the product or direct it to another customer.

If revenue is recognized, the entity also assesses whether it has a separate PO for custodial services.

#### Consignment Arrangements

Goods delivered to a dealer or distributor on consignment generally do not transfer control upon delivery. Indicators of consignment are that the product is controlled by the entity until a specified event, the entity can require return or transfer to a third party, and the dealer has no unconditional obligation to pay (IFRS 15.B77–B78). Revenue is recognized at sell-through or when the specified event occurs.

#### Repurchase Agreements

If the entity has an obligation or right to repurchase the asset (forward, call option, put option), control transfer and accounting depend on the type of arrangement and the repurchase price relative to the original selling price. These arrangements are generally leases or financing arrangements rather than sales (IFRS 15.B64–B76).

#### Licenses of Intellectual Property

Licenses are a recurring source of over-time versus point-in-time judgment:

- A **right to access** IP as it exists throughout the license period is satisfied **over time**.
- A **right to use** IP as it exists at the point in time the license is granted is satisfied at a **point in time**, but no earlier than the start of the period during which the customer can use and benefit from the license.
- Under IFRS 15.B58, the license is a right to access if the entity's activities significantly affect the IP to which the customer has rights, the customer is exposed to the effects of those activities, and the activities do not result in transfer of a good or service. US GAAP frames the analysis through **functional IP** (generally point in time) versus **symbolic IP** (generally over time), and the classification mechanics differ from the IFRS formulation (ASC 606-10-55-58 to 55-65).
- The **sales-based or usage-based royalty exception** constrains recognition of royalty revenue until the later of the subsequent sale or usage and satisfaction of the related PO.

#### Software and Cloud Arrangements

- Hosted SaaS access is generally a stand-ready service satisfied over time, often recognized ratably.
- On-premise licenses that the customer can run on its own hardware are typically point in time, with separate treatment for implementation, customization, and support.
- Significant customization that is not distinct may cause the combined PO to be satisfied over time under criterion (b) or (c).

#### Services and Stand-Ready Obligations

Many service POs satisfy criterion (a). Where the promise is a distinct series (for example, daily hotel management services), the entity treats it as a single PO, and revenue is recognized over time using a measure that reflects the entity's pattern of performance, such as time elapsed.

#### Customized Goods Manufactured to Order

This is the classic criterion (c) situation. The two conditions interact: even if the asset has no alternative use, the enforceable right to payment can fail (for example, if the customer can cancel and pay only a small deposit), in which case revenue is recognized at the point in time of transfer.

### IFRS 15 versus ASC 606

| Area | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Three over-time criteria | Identical in substance | Identical in substance |
| Point-in-time indicators | Five indicators | Five indicators |
| Licensing | Access versus right-to-use via significant-effect activities | Functional versus symbolic IP framing |
| Loss provision on contracts | IAS 37 onerous contract rules | ASC 605-35 retained for certain contracts |
| Collectibility threshold for contract existence | "Probable" generally means more likely than not | "Probable" generally means likely to occur, a higher bar |
| Policy elections | Fewer entity-specific elections | Elections for sales taxes, shipping and handling after control transfer, immaterial promised goods |
| Disclosure | Required, with some wording differences | Required, with some wording differences |

### Disclosure Requirements

Entities provide disclosures that explain the timing of revenue (IFRS 15.110–129; ASC 606-10-50):

- **Disaggregation of revenue**, including by timing of transfer (point in time versus over time).
- **Contract balances**: opening and closing receivables, contract assets, and contract liabilities, and revenue recognized from opening contract liabilities.
- **Performance obligations**: when satisfied, significant payment terms, and the nature of promised goods or services.
- **Significant judgments**: for over-time POs, the method used to measure progress and why it provides a faithful depiction; for point-in-time POs, the significant judgments in determining when control transfers.
- **Remaining performance obligations**: transaction price allocated to unsatisfied POs and when expected to be recognized, subject to practical expedients.

### Forensic Accounting Perspective

The over-time versus point-in-time classification creates distinct manipulation opportunities. Over-time recognition depends on **estimates**. Point-in-time recognition depends on **cutoff and control evidence**.

#### Manipulation Schemes

**Over-time schemes**

- **Understating the estimate at completion** to inflate $P_t$ and accelerate revenue and profit.
- **Deferring or misclassifying costs** (for example, capitalizing period costs to the contract or deferring costs to future periods) to depress cost incurred or inflate margin.
- **Front-loading inputs** (early purchase of materials or stockpiling) so that cost-based progress outruns actual performance.
- **Unsupported change orders and claims** included in the transaction price (constraint on variable consideration ignored).
- **Contract classification manipulation**: asserting criterion (c) based on weak or unenforceable termination clauses, or changing contract terms near period end.
- **Failure to record expected losses** on loss-making contracts.

**Point-in-time schemes**

- **Premature recognition**: recognizing revenue before control transfers (shipments before the sale date, bill-and-hold abuse, goods on consignment recorded as sales).
- **Cutoff manipulation**: holding the books open after period end. Publicly reported cases include a software vendor that treated contracts signed shortly after quarter end as if signed within the quarter.
- **Channel stuffing and side agreements** with return rights, extended payment terms, or buyback commitments, so that control has not transferred.
- **Sales of future streams as upfront sales**: accelerating the equipment portion of bundled lease and service arrangements, as in publicly reported financial reporting cases involving a large office equipment manufacturer.
- **Sham bill-and-hold transactions**: a publicly reported case in which a consumer appliance manufacturer recorded bill-and-hold sales without meeting the substantive criteria.

These matters are documented in SEC enforcement releases. Verify details against the primary releases before relying on them.

#### Worked Forensic Example: Understated EAC

**Example**

Using the construction contract above, assume management continues to report an $EAC$ of $8,000,000 at the end of Year 2 although project engineers' internal forecasts show $9,000,000.

- Management's reported progress: $5{,}400{,}000 / 8{,}000{,}000 = 67.5\%$
- Management's cumulative revenue: $0.675 \times 10{,}000{,}000 = \$6{,}750{,}000$
- Supportable cumulative revenue (at $EAC$ of $9,000,000): $6,000,000
- Revenue overstated by $750,000. Reported Year 2 gross profit is $850,000 (revenue $4,250,000 less cost $3,400,000) versus a supportable $100,000.

**Output**

Overstated revenue and profit, an overstated contract asset (or understated contract liability), and a deferred loss of margin that reverses in Year 3 in the form of a disappointing result or write-down.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| Rising contract assets or unbilled receivables relative to revenue | Revenue recognized ahead of billing and cash |
| Receivables or days sales outstanding growing faster than revenue | Aggressive or premature recognition |
| Operating cash flow diverging from revenue and earnings | Accrual-driven earnings |
| Frequent upward cumulative catch-up adjustments near quarter end | Estimate management |
| Margins that rise through the project and then collapse near completion | Understated EAC followed by correction |
| Backlog converting to revenue faster than comparable projects | Aggressive progress measurement |
| Large period-end shipments followed by early-period returns or credit memos | Cutoff or channel stuffing |
| Revenue concentrated in the last days of the quarter | Cutoff manipulation |
| Contracts amended near period end, or side letters | Control or enforceability altered after the fact |

The **Days Sales in Receivables Index** from the Beneish M-Score model gives a quantitative lens:

$$DSRI = \frac{\text{Receivables}_t / \text{Sales}_t}{\text{Receivables}_{t-1} / \text{Sales}_{t-1}}$$

A value materially above 1 indicates receivables growing faster than sales. It is a screening indicator and not proof of manipulation.

#### Audit and Investigation Procedures

1. **Contract review**: read termination, cancellation, and payment clauses to test the enforceable right to payment and alternative use. Obtain legal counsel's interpretation where enforceability is in question.
2. **Recompute progress**: independently recompute $P_t$ using supportable $EAC$ figures from project controls, engineering, and procurement data.
3. **Hindsight testing**: compare prior-period $EAC$ forecasts to actual outcomes to assess management bias.
4. **Cost testing**: vouch costs to invoices and timesheets, test cost cutoff, and identify uninstalled or prepurchased materials.
5. **Physical verification**: site visits and independent engineering assessments of percent complete.
6. **Cutoff testing**: match shipping documents, bills of lading, delivery confirmations, and customer acceptance to the revenue date.
7. **Subsequent events**: examine returns, credit memos, and cancellations after period end.
8. **Confirmations and inquiries**: confirm contract terms, side agreements, and return rights with customers, and interview sales and project staff.
9. **Communications review**: search email and messaging for terms such as "pull in," "bill and hold," "side letter," and "push to next quarter."

#### Data Analytics Illustration

The following Python sketch recomputes cost-to-cost revenue under management's and an independent estimate at completion, and flags variances. Behavior depends on the data structure and should be adapted to the engagement's data.

```python
import pandas as pd

def recompute_poc(df: pd.DataFrame, tolerance: float = 0.02) -> pd.DataFrame:
    """
    Expected columns:
      period, cum_cost, mgmt_eac, indep_eac, price, reported_cum_rev
    """
    df = df.sort_values("period").copy()

    df["mgmt_progress"] = (df["cum_cost"] / df["mgmt_eac"]).clip(upper=1.0)
    df["indep_progress"] = (df["cum_cost"] / df["indep_eac"]).clip(upper=1.0)

    df["indep_cum_rev"] = df["indep_progress"] * df["price"]
    df["indep_period_rev"] = df["indep_cum_rev"].diff().fillna(df["indep_cum_rev"])

    df["variance"] = df["reported_cum_rev"] - df["indep_cum_rev"]
    df["variance_pct"] = df["variance"] / df["price"]
    df["flag"] = df["variance_pct"].abs() > tolerance
    return df

data = pd.DataFrame({
    "period": [1, 2, 3],
    "cum_cost": [2_000_000, 5_400_000, 9_000_000],
    "mgmt_eac": [8_000_000, 8_000_000, 9_000_000],
    "indep_eac": [8_000_000, 9_000_000, 9_000_000],
    "price": [10_000_000] * 3,
    "reported_cum_rev": [2_500_000, 6_750_000, 10_000_000],
})

print(recompute_poc(data)[["period", "indep_cum_rev", "reported_cum_rev", "variance", "flag"]])
```

**Output** (illustrative): period 2 shows a variance of $750,000 (7.5% of price), which exceeds the 2% tolerance and is flagged for follow-up.

### Practical Expedients and Policy Elections

- **Right-to-invoice expedient** for output-method recognition where invoicing corresponds directly with value transferred.
- **Remaining performance obligation disclosure expedients** for contracts with an original expected duration of one year or less, and for variable consideration allocated entirely to a wholly unsatisfied PO or a wholly unsatisfied distinct service in a series.
- **Significant financing component expedient** when the period between transfer and payment is expected to be one year or less.
- **Incremental contract cost expedient** to expense costs of obtaining a contract when the amortization period would be one year or less.
- **US GAAP-only elections** for sales taxes, shipping and handling after control transfer, and immaterial promised goods or services.

### Contract Costs and Interactions

Costs to fulfill a contract that are not within the scope of another standard are capitalized when they relate directly to the contract, generate or enhance resources to be used in satisfying future POs, and are expected to be recovered. Amortization is **systematic and consistent with the transfer pattern** of the related goods or services, which links directly to the over-time versus point-in-time determination. Contract modifications can change the PO, the transaction price, or the measure of progress, and require assessment of whether the modification is a separate contract, a termination and new contract, or part of the existing contract.

**Conclusion**

The over-time versus point-in-time determination is a PO-level, inception-date judgment grounded in the transfer of control. It rests on three over-time criteria, of which criterion (c) (no alternative use plus an enforceable right to payment) is the most contract-dependent. Over-time POs require a justified, consistently applied measure of progress and rigorous estimation, while point-in-time POs require disciplined cutoff and control evidence. From a forensic standpoint, over-time arrangements concentrate risk in **estimates** (EAC, progress, variable consideration), and point-in-time arrangements concentrate risk in **cutoff, side terms, and control evidence**. Effective analysis combines contract-level legal reading, independent recomputation, analytic red flags, and corroborating evidence outside the accounting records.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Principal versus agent considerations
- Variable consideration and the constraint
- Allocation of transaction price and standalone selling prices
- Contract modifications and combinations
- Contract assets, contract liabilities, and receivables presentation
- Costs to obtain and fulfill a contract
- Licensing of intellectual property and royalties
- Bill-and-hold, consignment, and repurchase agreements
- Beneish M-Score and other earnings-quality models
- SEC enforcement patterns in revenue recognition fraud
- Forensic data analytics for revenue cutoff and percentage-of-completion testing