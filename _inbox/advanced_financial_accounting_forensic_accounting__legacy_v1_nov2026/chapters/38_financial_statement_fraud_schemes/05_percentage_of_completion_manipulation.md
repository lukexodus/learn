## Percentage of Completion Manipulation


### Scope and Definitions

**Percentage of completion (POC) accounting** is a method of recognizing revenue and profit on long-term contracts progressively as work is performed, rather than at delivery or completion. Under ASC 606 and IFRS 15 (PFRS 15 in the Philippines) it is called **recognition of revenue over time using a measure of progress**. **POC manipulation** is the deliberate distortion of the inputs to that measure (costs incurred, estimated total costs, estimated progress, or transaction price) to accelerate revenue and profit, defer losses, or smooth earnings.

POC is especially vulnerable to fraud because it depends on **management estimates that are difficult for outsiders to verify**: total estimated cost at completion, stage of completion, recoverability of change orders and claims, and expected losses. A single changed estimate can move cumulative revenue by millions with no change in cash and no external transaction.

| Category | Core feature | Typical example |
| --- | --- | --- |
| **Understating estimated cost to complete** | Total estimated cost is reduced, so percent complete rises | Engineering estimate cut without supporting design changes |
| **Deferring or capitalizing costs** | Incurred costs are kept out of the contract cost pool | Subcontractor invoices held unrecorded at period end |
| **Inflating costs incurred (input distortion)** | Costs that do not reflect progress are included | Stockpiling materials not yet installed, or shifting costs from other contracts |
| **Overstating the transaction price** | Unapproved change orders, claims, or incentives included in price | Disputed claims recorded as certain revenue |
| **Deferring anticipated losses** | Onerous contract provision omitted or delayed | Loss contract continues to show profit |
| **Misallocating costs across contracts** | Costs moved from loss or fixed-price contracts to profitable or cost-plus contracts | Labor charged to the wrong job number |
| **Overstating physical progress** | Output-method milestones, surveys, or certifications inflated | Engineer's certificate backdated or unsupported |
| **Cookie-jar and smoothing adjustments** | Cumulative catch-up adjustments timed to hit targets | Upward revision in a weak quarter, downward in a strong one |
| **Fabricated contracts or segments** | Fictitious projects or inflated contract values | Contract value overstated in the project ledger |

**Key Points**

- Revenue recognized over time is a **cumulative catch-up** method: each period's revenue equals cumulative revenue to date minus revenue previously recognized, so a single estimate change flows entirely into the current period.
- The most common technique is manipulating the **estimate at completion (EAC)**, because it is a judgment rather than a transaction.
- Cost-to-cost progress has a built-in weakness: if costs incurred are manipulated, both the numerator and the progress measure are distorted.
- A manipulated estimate is hard to sustain on long contracts because the contract eventually completes. The accumulated overstatement then reverses as a loss, often in a **large "profit fade" or sudden write-down** in later periods.
- Revenue is a presumed fraud risk under auditing standards (for example, ISA 240 and PCAOB AS 2110), and accounting estimates receive specific attention (ISA 540; PCAOB AS 2501).
- Management intent, materiality, and legal conclusions belong to counsel and the courts. Forensic accountants establish facts and quantify effects.
- Accounting guidance, paragraph references, and enforcement practice change. Verify current requirements before relying on any statement here.

### Conceptual Foundations

**Fraud triangle (refresher):** fraud occurs when pressure (earnings targets, bonus plans, covenants, bidding on future work), opportunity (estimate discretion, project manager authority, weak independent review), and rationalization ("the cost savings are coming," "we will recover it through a claim") converge. Project-based businesses add a bidding dynamic: a loss on one contract can be hidden to protect credibility with customers, lenders, and sureties.

**Over-time recognition criteria (ASC 606-10-25-27; IFRS 15.35):** revenue is recognized over time if at least one of these holds:

1. The customer simultaneously receives and consumes the benefits of the entity's performance.
2. The entity's performance creates or enhances an asset that the customer controls as it is created.
3. The entity's performance creates an asset with no alternative use to the entity, **and** the entity has an enforceable right to payment for performance completed to date.

If none applies, revenue is recognized at a point in time. Wrongly claiming over-time treatment for a contract that qualifies only at a point in time is itself a form of acceleration.

**Measuring progress (ASC 606-10-25-31 to 25-37; IFRS 15.39 to 15.45):** the entity selects a method that depicts transfer of control.

| Method type | Examples | Typical vulnerability |
| --- | --- | --- |
| **Input methods** | Cost-to-cost, labor hours, machine hours | Estimated total input; inclusion of costs not reflecting progress |
| **Output methods** | Units delivered, milestones reached, surveys of work performed, appraisals | Subjective certification of results; milestone definition |

**Cost-to-cost mechanics:**

$$\text{Percent complete}_t = \frac{C_t}{EAC_t}$$



$$\text{Cumulative revenue}_t = \text{Percent complete}_t \times P$$



$$\text{Revenue}_t = \text{Cumulative revenue}_t - \text{Cumulative revenue}_{t-1}$$

where $C_t$ is cumulative cost incurred to date, $EAC_t$ is the estimate at completion (cumulative cost incurred plus estimated cost to complete), and $P$ is the transaction price. Gross profit recognized to date is:

$$GP_t = \text{Cumulative revenue}_t - C_t$$

**Adjustment for uninstalled materials and inefficiencies (ASC 606-10-55-21; IFRS 15.B19):** costs that do not contribute to progress, such as significant wasted materials, labor, or other inefficiencies not reflected in the price, are excluded from the progress measure. Uninstalled materials are generally included in progress only when specific conditions are met (the good is distinct, the customer is expected to obtain control well before receiving services related to the good, the cost is significant relative to total expected cost, and the entity procures the good from a third party without significant involvement in design and manufacture). In that case revenue is recognized at an amount equal to cost, with zero margin.

**Loss contracts:** when the estimate shows that total costs will exceed the transaction price, the entire expected loss is recognized immediately, not as the contract progresses. Under US GAAP this derives from the loss provisions in ASC 605-35 and ASC 340-40, and under IFRS from IAS 37 (onerous contracts) [Inference: verify the current codification references and scope for the applicable framework]. Deferring that provision is a core manipulation.

**Variable consideration and claims (ASC 606-10-32-5 to 32-14; IFRS 15.50 to 15.58):** unapproved change orders, claims, incentive fees, and penalties are variable consideration. They are included in the transaction price only to the extent it is probable that a significant revenue reversal will not occur. Contract modifications that are unapproved require an assessment of whether enforceable rights exist (ASC 606-10-25-10; IFRS 15.18).

**Contract combination and segmentation:** contracts entered at or near the same time with the same customer may need to be combined (ASC 606-10-25-9; IFRS 15.17), and a single contract can contain multiple performance obligations with different timing of recognition.

### The Cumulative Catch-Up Effect

Because a changed EAC alters the percent complete on all work done to date, revenue and profit move by the entire cumulative effect in the period of the change.

**Example**

A contract has a price of $50,000,000. Costs incurred to date are $24,000,000. The true EAC is $48,000,000, but management reports $40,000,000.

| Measure | True | Reported |
| --- | --- | --- |
| EAC | $48,000,000 | $40,000,000 |
| Percent complete | $24 / 48 = 50\%$ | $24 / 40 = 60\%$ |
| Cumulative revenue | $25,000,000 | $30,000,000 |
| Cumulative gross profit | $25,000,000 − $24,000,000 = $1,000,000 | $30,000,000 − $24,000,000 = $6,000,000 |
| Expected total margin | $50,000,000 − $48,000,000 = $2,000,000 | $50,000,000 − $40,000,000 = $10,000,000 |

**Output:** cumulative revenue is overstated by $5,000,000, and cumulative gross profit by $5,000,000, while the reported expected total margin of $10,000,000 is $8,000,000 higher than the true $2,000,000. The $5,000,000 profit overstatement exists now but will reverse as costs are actually incurred and the estimate must eventually rise to $48,000,000. If the true EAC rises above $50,000,000, the contract becomes a loss contract and the entire expected loss must be recorded.

**Sensitivity of progress to the estimate:** the effect on cumulative revenue of an understatement $\Delta EAC$ is:

$$\Delta Rev \approx P \cdot C \cdot \left(\frac{1}{EAC - \Delta EAC} - \frac{1}{EAC}\right)$$

so the same percentage estimate error produces a larger revenue distortion on large contracts and later in the contract's life, when $C$ is large.

### Manipulation Techniques and Accounting Mechanics

#### Technique 1: Understating Estimated Cost to Complete

Management reduces the cost-to-complete estimate without a supportable basis. Common supports used to justify it are unsupported productivity improvements, assumed supplier discounts not yet negotiated, omitted contingencies, ignored scope growth, and optimistic weather or schedule assumptions.

**Illustrative adjustment entry (cumulative catch-up):** if the revised percent complete raises cumulative revenue by $5,000,000 and costs incurred are unchanged:

| Account | Debit | Credit |
| --- | --- | --- |
| Contract asset (or unbilled receivable) | $5,000,000 |  |
| Revenue |  | $5,000,000 |

**Output:** revenue and income increase by $5,000,000 with no billing, cash, or new cost. The contract asset grows, so contract assets rising faster than billings is a key footprint.

#### Technique 2: Deferring or Excluding Costs Incurred

If costs incurred are understated in the current period, percent complete falls, which would reduce revenue. Manipulators therefore usually **defer costs to inflate margin** where revenue is driven by physical progress or a fixed percentage, or **shift costs between contracts** to protect margins on profitable ones. The effect on cost-to-cost contracts depends on direction:

| Direction | Effect on reported results |
| --- | --- |
| Costs omitted from a cost-to-cost contract | Percent complete falls, revenue falls, but margin (revenue less cost) can still rise if expected total cost estimate is held fixed |
| Costs capitalized to inventory or prepaid | Expense deferred, margin overstated |
| Costs shifted from a fixed-price to a cost-plus or time-and-materials contract | Fixed-price margin rises, and cost-plus billings overstated |
| Costs shifted to a later period (unrecorded liabilities) | Current-period margin overstated |

#### Technique 3: Inflating Costs Incurred to Accelerate Progress

If progress is measured on cost incurred, charging costs to the contract accelerates revenue. Methods include loading early purchases of materials not yet installed (when the uninstalled materials conditions are not met), charging unrelated overhead or inefficiency to the contract, and prepaying subcontractors.

**Example**

A contract has price $20,000,000 and EAC $16,000,000. Management purchases $2,000,000 of materials early, stores them off-site, and includes them in costs incurred. Actual costs incurred on installed work are $6,000,000.

- True percent complete: $6 / 16 = 37.5\%$, cumulative revenue $7,500,000.
- Reported percent complete: $8 / 16 = 50\%$, cumulative revenue $10,000,000.

**Output:** revenue is overstated by $2,500,000. If the uninstalled-materials conditions are not met, the $2,000,000 should be excluded from the progress measure. Even if they are met, revenue on those materials is recognized only at cost with zero margin, so the margin overstatement is still material.

#### Technique 4: Overstating Transaction Price

Unapproved change orders, claims, and incentives are recorded as certain.

**Example**

A contract has a base price of $30,000,000. The contractor has submitted a $4,000,000 claim for customer-caused delays, which the customer disputes, and records it as part of the price. The percent complete is 60%.

- Revenue effect in the period: $60\% \times 4{,}000{,}000 = \$2{,}400{,}000$ of cumulative revenue (with no additional cost, so profit moves by the same amount).

**Output:** if the constraint on variable consideration is not satisfied (it is not probable that a significant reversal will not occur), the $2,400,000 should not be recognized, and a reversal in a later period is likely if the claim is settled at a lower amount.

#### Technique 5: Deferring Anticipated Losses

Management keeps the contract on a "profit" basis despite evidence that costs will exceed price.

**Example**

A contract has price $40,000,000. Costs incurred are $30,000,000. The reported EAC is $38,000,000, but the realistic EAC is $46,000,000.

- True expected loss: $40,000,000 − $46,000,000 = −$6,000,000, which must be recognized in full now.
- Reported: percent complete $30 / 38 = 78.9\%$, cumulative revenue $31,578,947, cumulative gross profit $1,578,947.
- Correct: true cumulative gross profit should be −$6,000,000 (the entire expected loss recognized immediately), a swing of $7,578,947.

**Output:** the correction requires a provision for the foreseeable loss (the portion not already reflected in recognized cumulative results). Here the cumulative revenue at the true percent complete $30 / 46 = 65.2\%$ is $26,086,957, so cumulative gross profit is −$3,913,043, and an additional provision of about $2,086,957 is recorded to bring cumulative loss to −$6,000,000.

#### Technique 6: Cookie-Jar and Smoothing Adjustments

Management holds back favorable estimate changes in strong periods (creating a reserve of hidden margin) and releases them in weak periods. Recurrent small upward revisions in weak quarters and few downward revisions across many contracts is a pattern.

### Concealment Techniques

| Technique | Description | Forensic footprint |
| --- | --- | --- |
| **Unsupported engineering estimates** | EAC revised without documented basis | No updated bills of quantities, schedules, or subcontractor quotes |
| **Withheld subcontractor and supplier invoices** | Invoices received but not recorded or held in drawers | Subsequent-period invoices dated within the reporting period, unrecorded liabilities search |
| **Cost shifting between job numbers** | Labor or materials transferred between contracts | Timesheet and job-code anomalies, reclassification entries |
| **Optimistic claims and change orders** | Unapproved changes treated as certain | No customer approval, disputed correspondence |
| **Backdated certifications** | Engineer or customer certificates created after the fact | Metadata, signature dates, absence of customer systems evidence |
| **Segregated project reporting** | Project managers report differently to finance and to operations | Different EACs in operations dashboards and in the accounting system |
| **Misclassified contract assets** | Overbilling and underbilling positions netted across contracts | Aggregated contract asset and liability balances hiding deteriorating jobs |
| **Delayed loss provisions** | Loss contracts shown as marginally profitable | Gross margin fade ignored |
| **Suppressed forecast changes** | EAC unchanged for multiple periods despite known problems | EAC stays flat while schedule slips and cost incurred accelerates |
| **Vendor pressure** | Suppliers asked to delay invoicing | Vendor communications, aged payables spikes after period end |

### Process and Control Flow

```mermaid
flowchart TD
    A["Contract awarded: price P and initial EAC"] --> B["Period close: costs incurred C and updated EAC"]
    B --> C["Percent complete = C / EAC"]
    C --> D["Cumulative revenue = percent complete x P"]
    D --> E["Current revenue = cumulative minus prior cumulative"]
    M1["Understate EAC or omit costs"] -.-> B
    M2["Include uninstalled materials or shifted costs"] -.-> B
    M3["Include unapproved claims in P"] -.-> D
    M4["Defer loss provision"] -.-> E
    E --> F["Contract assets, billings, margin reported"]
    F --> G["Later periods: EAC rises, margin fades, write-down"]
```

### Profit Fade and Misstatement Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Reported versus True Cumulative Gross Profit on a Contract (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Reported versus True Cumulative Gross Profit on a Contract (svg_diagram)</text>
<line x1="70" y1="40" x2="70" y2="270" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="270" x2="680" y2="270" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="190" x2="680" y2="190" stroke="#999999" stroke-width="1" stroke-dasharray="4 4" />
<text x="62" y="194" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">0</text>
<text x="62" y="124" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">+8</text>
<text x="62" y="264" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">-8</text>
<text x="30" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111" transform="rotate(-90 30 160)">Cumulative gross profit ($ millions)</text>
<polyline points="110,175 220,150 330,130 440,125 550,140 650,190" fill="none" stroke="#b00020" stroke-width="2.5" />
<polyline points="110,180 220,185 330,190 440,215 550,240 650,255" fill="none" stroke="#4a7fc1" stroke-width="2.5" />
<circle cx="110" cy="175" r="3" fill="#b00020" /><circle cx="220" cy="150" r="3" fill="#b00020" /><circle cx="330" cy="130" r="3" fill="#b00020" /><circle cx="440" cy="125" r="3" fill="#b00020" /><circle cx="550" cy="140" r="3" fill="#b00020" /><circle cx="650" cy="190" r="3" fill="#b00020" />
<circle cx="110" cy="180" r="3" fill="#4a7fc1" /><circle cx="220" cy="185" r="3" fill="#4a7fc1" /><circle cx="330" cy="190" r="3" fill="#4a7fc1" /><circle cx="440" cy="215" r="3" fill="#4a7fc1" /><circle cx="550" cy="240" r="3" fill="#4a7fc1" /><circle cx="650" cy="255" r="3" fill="#4a7fc1" />
<text x="110" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P1</text>
<text x="220" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P2</text>
<text x="330" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P3</text>
<text x="440" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P4</text>
<text x="550" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P5</text>
<text x="650" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P6</text>
<line x1="470" y1="48" x2="494" y2="48" stroke="#b00020" stroke-width="2.5" />
<text x="500" y="52" font-family="sans-serif" font-size="11" fill="#111111">Reported (manipulated EAC)</text>
<line x1="470" y1="68" x2="494" y2="68" stroke="#4a7fc1" stroke-width="2.5" />
<text x="500" y="72" font-family="sans-serif" font-size="11" fill="#111111">True (supportable EAC)</text>
<text x="360" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Illustrative: reported profit rises early, then fades to a write-down as the true cost emerges</text>
</svg>

### Red Flags and Risk Indicators

| Category | Representative indicators |
| --- | --- |
| **Management and pressure** | Aggressive margin targets, bonus tied to project profit or backlog, covenant or surety bonding pressure, dominant executive or project director who overrides finance, history of restatements or comment letters on revenue, strong bidding culture with thin margins |
| **Estimate behavior** | EAC unchanged across periods despite delays, favorable revisions concentrated at quarter ends, few downward revisions across a portfolio, revisions without supporting engineering documentation, estimate changes just after audit fieldwork or before earnings release |
| **Contract performance** | Schedule slippage with stable EAC, rising rework, rising change-order volume, disputes with customers or subcontractors, liquidated damages exposure ignored, delays attributed to the customer without documentation |
| **Contract asset and billing patterns** | Contract assets (underbillings) rising faster than revenue, billings lagging revenue, overbillings falling, unapproved claims growing as a share of price, aged unbilled balances |
| **Margin and profit patterns** | Margins that are unusually stable or rising despite cost pressure, profit fade on completed contracts compared with prior estimates, large late-stage write-downs, final margins systematically below margins reported at 50% complete |
| **Cost records** | Costs incurred below budget burn rates, job-code reclassifications, unusually high materials purchases not installed, vendor invoices dated before period end but recorded after, spikes in accounts payable after period end |
| **Operational versus accounting data** | Project manager dashboards showing different cost forecasts than the accounting system, internal emails describing overruns not reflected in reported EAC |
| **Accounting entries** | Manual top-side revenue or contract asset entries, entries by senior personnel, large cumulative catch-up adjustments, late reopening of closed periods |
| **Governance** | Weak independent review of EACs, project controllers reporting to project directors, absent technical review, limited audit committee challenge of estimates |
| **Behavior** | Resistance to providing engineering support, delay in supplying subcontractor files, pressure on engineers to "find savings," and sales or operations staff overruling cost estimators |

Red flags are indicators, not proof. Legitimate productivity gains, genuine scope reductions, and favorable procurement can explain a lower EAC.

### Analytical Screening

#### EAC and Margin Trend Tests

For each contract $j$ and period $t$, track the reported EAC and the implied margin:

$$m_{j,t} = \frac{P_j - EAC_{j,t}}{P_j}$$

Screen for contracts with $m_{j,t}$ stable or rising while schedule or cost-burn metrics deteriorate.

**Profit fade:**

$$\text{Fade}_j = m_{j,\text{reported at 50\% complete}} - m_{j,\text{final}}$$

A persistently positive average fade across the portfolio indicates systematic optimism. A fade concentrated in contracts overseen by particular managers or periods points to targeted manipulation.

#### Cost-Burn versus Progress

Compare reported percent complete against independent progress measures (schedule, quantities installed, labor hours, milestone certificates).

$$\text{Progress gap}_{j,t} = \frac{C_{j,t}}{EAC_{j,t}} - \text{Independent progress}_{j,t}$$

A positive gap indicates revenue ahead of verifiable physical progress.

#### Independent Estimate at Completion

A standard project management benchmark, based on earned value, provides an independent EAC. With budget at completion $BAC$, earned value $EV$, actual cost $AC$, and cost performance index $CPI = EV / AC$:

$$EAC_{\text{indep}} = \frac{BAC}{CPI} \qquad \text{or} \qquad EAC_{\text{indep}} = AC + (BAC - EV)$$

The first assumes the cost efficiency to date continues, and the second assumes remaining work proceeds at budget. The gap between reported EAC and these independent values is a screen, not a conclusion [Inference: earned value inputs require reliable physical progress data, and results vary with project type].

#### Portfolio and Financial Statement Screens

- **Contract assets to revenue:** a rising ratio suggests revenue running ahead of billing and collection.
- **Billings in excess of costs and earnings (overbillings) versus underbillings:** a decline in overbillings may signal a weakening position being masked.
- **Operating cash flow versus net income:** persistent shortfalls indicate earnings not supported by collections.
- **Distribution of revisions:** the share of upward versus downward EAC revisions, their timing within the quarter, and their size relative to the earnings target.
- **Gross margin versus peers and backlog quality:** margins above peers with thin bid margins are suspicious.
- **Benford's Law caution:** first-digit tests on costs are weak for contract data because amounts are often bounded or clustered, so interpret cautiously.

**Example**

```python
import pandas as pd

contracts = pd.DataFrame({
    "contract": ["A", "B", "C"],
    "price": [50_000_000, 30_000_000, 20_000_000],
    "cost_to_date": [24_000_000, 18_000_000, 8_000_000],
    "reported_eac": [40_000_000, 27_000_000, 16_000_000],
    "budget_at_completion": [42_000_000, 26_000_000, 16_000_000],
    "earned_value": [21_000_000, 13_000_000, 6_000_000],
})

contracts["reported_pct"] = contracts["cost_to_date"] / contracts["reported_eac"]
contracts["cpi"] = contracts["earned_value"] / contracts["cost_to_date"]
contracts["indep_eac"] = contracts["budget_at_completion"] / contracts["cpi"]
contracts["indep_pct"] = contracts["cost_to_date"] / contracts["indep_eac"]
contracts["rev_reported"] = contracts["reported_pct"] * contracts["price"]
contracts["rev_indep"] = contracts["indep_pct"] * contracts["price"]
contracts["rev_gap"] = contracts["rev_reported"] - contracts["rev_indep"]

print(contracts[["contract", "reported_pct", "cpi", "indep_eac",
                 "rev_reported", "rev_indep", "rev_gap"]].round(3))
print("Total revenue gap:", round(contracts["rev_gap"].sum()))
```

**Output** (formatting may vary by pandas version):



```
  contract  reported_pct    cpi   indep_eac  rev_reported    rev_indep     rev_gap
0        A         0.600  0.875  48000000.0    30000000.0   25000000.0   5000000.0
1        B         0.667  0.722  36000000.0    20000000.0   15000000.0   5000000.0
2        C         0.500  0.750  21333333.3    10000000.0    7500000.0   2500000.0
Total revenue gap: 12500000
```

Contract A's independent EAC ($48,000,000) is well above the reported $40,000,000. Contract B's independent EAC ($36,000,000) exceeds the price of $30,000,000, which points to a loss contract whose full loss may not be recorded. The gap of $12,500,000 in cumulative revenue is an analytical screen, not a measure of misstatement, and it must be tested against engineering evidence, schedules, and supplier data.

### Forensic Investigation Methodology

#### Phase Model

1. **Predication:** document the facts or analytics (profit fade, EAC anomalies, late write-downs, auditor estimate exceptions, whistleblower tip, short-seller report) that justify an inquiry.
2. **Planning and legal structure:** define scope (contracts, periods, projects, individuals), engage counsel, and address privilege, employment law, data protection, and regulatory reporting duties.
3. **Evidence preservation:** legal hold, imaging of mailboxes and devices (including project managers' devices), preservation of ERP, project management, scheduling, and timekeeping systems and their audit logs.
4. **Data acquisition:** collect job cost ledgers, EAC history by period, change orders and claims, subcontractor and supplier files, timesheets, schedules, engineering estimates, and journal entries in native format with metadata.
5. **Estimate and substance testing:** reconstruct a supportable EAC for each in-scope contract and test progress, costs, price, and loss positions.
6. **Independent verification:** physical inspection, third-party engineer review, customer and subcontractor confirmations, quantity surveys.
7. **Interviews:** sequence from cost estimators, schedulers, project controllers, and subcontract administrators to project managers, divisional leadership, and finance management.
8. **Quantification and reporting:** reconstruct revenue, cost, contract assets and liabilities, and income by period.
9. **Remediation and referral:** control redesign, personnel actions, recovery, restatement support, and disclosure or referral decisions with counsel.

#### Testing the Estimate at Completion

| Component | Procedure | Corroboration |
| --- | --- | --- |
| **Costs incurred** | Trace to invoices, timesheets, and receiving records. Test cutoff on subcontractor and supplier invoices, search for unrecorded liabilities after period end | Vendor statements, confirmations, subsequent payments |
| **Cost to complete** | Rebuild from quantities remaining, current prices, productivity rates, and approved subcontract values | Updated engineering estimates, quotes, schedule |
| **Contingency and risk** | Test whether risk reserves reflect known issues, such as design changes and delays | Risk registers, project review minutes |
| **Schedule** | Compare planned and forecast completion dates to cost assumptions, and consider liquidated damages and extended overhead | Schedule files, delay notices, customer correspondence |
| **Change orders and claims** | Verify approval, enforceability, and customer acknowledgment, and apply the constraint on variable consideration | Customer-signed change orders, legal advice on claim strength |
| **Progress** | Compare percent complete to physical quantities, milestones, and independent surveys | Site inspection, quantity surveyor reports |
| **Uninstalled materials** | Test whether the conditions for including them are met and whether margin is excluded | Delivery receipts, storage records, contracts |
| **Loss position** | Compute expected loss from a supportable EAC and test provision completeness | Contract terms, bid documents |
| **Cost allocation** | Test timesheets and job-code charges for transfers between contracts | Labor distribution analysis, project manager approvals |

#### Evidence Sources

- **Company side:** bid files, original cost estimates, monthly EAC reviews and supporting packages, project manager reports, schedules, job cost ledgers, change order logs, claims files, subcontracts, purchase orders, timesheets, contract asset and liability schedules, email and chat.
- **Customer and counterparty side (with legal authority or cooperation):** change order approvals, progress certifications, payment applications, correspondence about delays, owner's engineer reports.
- **Third party:** independent engineers and quantity surveyors, bank and surety reports, subcontractor and supplier statements, public project records for government contracts, site photographs and satellite or drone imagery.

#### Interview Considerations

Questions should cover who prepared and approved each EAC, what changed between periods and why, whether project staff disagreed with the estimate, whether any instruction was given to reduce or hold the estimate, how costs were allocated between jobs, and how compensation was affected. Interviews are conducted with counsel and in accordance with local employment and privacy rules.

### Quantification and Damages

#### Restatement by Contract and Period

For each contract $j$ and period $p$, compute revenue and gross profit under the supportable EAC and compare with reported amounts:

$$\Delta Rev_{j,p} = Rev^{rep}_{j,p} - Rev^{supp}_{j,p}$$



$$\Delta GP_{j,p} = GP^{rep}_{j,p} - GP^{supp}_{j,p}$$

Include the full loss provision on any contract whose supportable EAC exceeds the supportable transaction price. Roll the corrections through contract assets and liabilities, accrued costs, inventory (for uninstalled materials), deferred taxes, and equity. Because misstated estimates reverse as the contract completes, the cumulative effect over the whole contract life is zero, but interim periods can be materially misstated. Materiality includes qualitative factors such as masking a change in trend, turning a loss into a profit, or affecting covenants and compensation (SEC Staff Accounting Bulletin No. 99).

**Example**

Using the contract from the cumulative catch-up illustration (price $50,000,000), the true EAC is $48,000,000 and the reported EAC is $40,000,000. Costs incurred at the end of the period are $24,000,000. The tax rate is 25%, and 10,000,000 shares are outstanding.

- Revenue overstatement: $30,000,000 − $25,000,000 = $5,000,000.
- Cost of revenue is the same ($24,000,000), so pre-tax income is overstated by $5,000,000.
- After-tax income overstated: $5,000,000 × 0.75 = $3,750,000.
- $\Delta EPS = 3{,}750{,}000 / 10{,}000{,}000 = \$0.375$.

**Output:** period income is overstated by $3,750,000 after tax, or $0.375 per share, and the contract asset is overstated by $5,000,000. If the next period's true EAC is $48,000,000 and costs incurred rise to $36,000,000 (75\% complete, cumulative revenue $37,500,000, cumulative profit $1,500,000), the reported figures continue to diverge until the contract completes with a total margin of $2,000,000. The reported $10,000,000 expected margin ends up as $2,000,000, which is the profit fade.

#### Quantifying Loss Contract Provisions

For a contract with supportable price $P$ and EAC $E > P$, the total loss is $E - P$. The provision at any date is:

$$\text{Provision} = (E - P) - \left(\text{cumulative loss already recognized through progress}\right)$$

Since under proper over-time accounting cumulative gross profit on the contract at percent complete $k$ is $k(P - E) < 0$, the provision equals $(1 - k)(E - P)$ for the unperformed share, so the full loss is in the books.

#### Securities Litigation Context

Damages in securities class actions are typically assessed using event studies around corrective disclosures, such as an estimate revision, project write-down, or restatement. Forensic accountants support the analysis by establishing what was misstated, how reported metrics changed, and when the market learned the truth. Legal causation and damages methodology are matters for counsel and economists.

### Standards, Regulation, and Enforcement

| Framework | Relevance |
| --- | --- |
| **ASC 606 / IFRS 15 / PFRS 15** | Over-time criteria, measuring progress, variable consideration and constraint, contract modifications, contract combination, uninstalled materials |
| **ASC 605-35 (legacy construction-type contracts) and ASC 340-40 / IAS 37** | Provisions for anticipated losses on contracts, with scope and codification references to be verified for the applicable framework |
| **ASC 250 / IAS 8** | Error corrections, and changes in accounting estimates recognized prospectively (an estimate change is a change in estimate, not an error, unless it reflects a misuse of facts or bad faith) |
| **ASC 450 / IAS 37** | Contingencies, liquidated damages, claims |
| **SEC Staff Accounting Bulletin No. 99** | Materiality including qualitative factors |
| **SEC antifraud and reporting provisions (Exchange Act Section 10(b), Rule 10b-5, Section 13(a), Section 13(b)(2)(A)-(B), Rule 13b2-1)** | False financial statements, books and records, internal accounting controls |
| **Sarbanes-Oxley Act (Sections 302, 304, 404, 906)** | Officer certifications, clawbacks, internal control over financial reporting, criminal penalties |
| **Exchange Act Rule 10D-1 and listing standards** | Clawback of erroneously awarded incentive compensation after restatements (verify current details) |
| **Auditing standards (ISA 240, ISA 540, ISA 330; PCAOB AS 2110, AS 2501, AS 2301)** | Presumed revenue fraud risk, auditing accounting estimates including management bias, responses to risks |
| **US criminal statutes (for example, 18 U.S.C. §§ 1343, 1348, 1350, 371)** | Wire fraud, securities fraud, false certification, conspiracy |
| **Government contract rules (for example, the False Claims Act and FAR cost principles)** | Progress payments and billings based on overstated progress or costs on government contracts can create separate civil and criminal exposure [Inference: depends on contract type and jurisdiction] |
| **Philippines (jurisdictional example)** | The Securities Regulation Code (RA 8799), SEC disclosure rules, and PFRS 15 apply to issuers, and the Revised Penal Code addresses falsification [Inference: verify current provisions and enforcement practice] |

**Estimate change versus error:** a revision of the EAC based on new information is accounted for prospectively as a change in estimate. The line to an error or fraud is crossed when the original or revised estimate ignores information that existed and was available, uses unsupportable assumptions, or reflects intentional bias. Determining which applies requires facts about what management knew and when, and legal conclusions on intent belong to counsel.

Enforcement outcomes can include restatements, civil penalties, officer and director bars, disgorgement, auditor sanctions, criminal prosecution, delisting, and private litigation. Cooperation, remediation, and self-reporting often influence outcomes, but practices differ by authority and change over time.

### Case Illustrations

- **Toshiba (Japan, 2015):** an independent investigation reported that pressure to meet profit targets led to improper accounting, including percentage-of-completion estimates and cost allocations on long-term contracts, with profit overstated over multiple years. The case is frequently used to illustrate how top-down pressure shapes estimates, subject to confirmation of figures against the published investigation report.
- **Hertz and other long-term contract cases are not representative here.** For POC specifically, commonly cited US matters include **Sirena Apparel is not a POC case** and should be disregarded. The cases below are better established.
- **Cendant and CUC (US, 1998):** the restatement involved long-running improper accounting practices, though it is more commonly taught for membership and reserve manipulation than for POC specifically [Unverified: confirm relevance before citing].
- **Raytheon (US, 1990s):** the SEC alleged that the company's Engineers and Constructors unit improperly recognized revenue and profit on long-term construction contracts using unsupportable estimates, and failed to record losses on contracts, with results reported as a profit when losses were occurring [Unverified: confirm specifics against SEC releases].
- **Fluor (US, 2020 to 2021):** the company restated results after problems with project cost estimates and forecasts on certain long-term projects, and it became the subject of litigation and regulatory scrutiny [Unverified: confirm specifics against company and regulatory filings].
- **Carillion (UK, 2018):** after the group's collapse, regulatory and parliamentary reviews examined aggressive revenue and margin assumptions on construction contracts, including optimistic estimates and unagreed claims treated as revenue. The case is widely discussed for the risk of treating unapproved variations as probable revenue [Unverified: confirm specifics against the Financial Reporting Council and parliamentary reports].
- **Hill International and similar engineering firms:** matters involving project revenue and estimate practices have been reported, and are often used to teach the risk of unsupported change orders and claims [Unverified: confirm specifics before citing].

These summaries are high level, and several are flagged because details should be verified against official findings, court records, and regulatory releases for precise facts, amounts, and outcomes.

### Integrated Worked Example

**Fact pattern:** A listed engineering and construction company reports a portfolio gross margin of 14% for the year, unchanged from the prior year despite supply cost inflation. Three fixed-price contracts account for 70% of revenue. Contract assets rose from $38,000,000 to $91,000,000 while billings rose modestly. For Contract X (price $80,000,000), the EAC has been unchanged at $68,000,000 for four consecutive quarters while the schedule has slipped by seven months. A whistleblower reports that the project controller was told "not to touch the EAC until after the audit." Tax rate is 25% and weighted shares are 25,000,000.

**Analysis steps:**

1. **Isolate the population:** the three large contracts, with EAC history, job cost ledgers, schedules, change orders, claims, subcontract files, and communications.
2. **Estimate reconstruction for Contract X:** costs incurred to date are $51,000,000. An independent estimator, using current quantities remaining, current subcontract prices, and the extended schedule (including extended site overhead and liquidated damages exposure of $2,500,000), supports an EAC of $84,000,000.
3. **Cost cutoff:** a search for unrecorded liabilities finds $3,200,000 of subcontractor invoices dated before year end but recorded after, so costs incurred should be $54,200,000.
4. **Claims review:** $6,000,000 of unapproved change orders were included in the price at 100\%, with no customer acknowledgment. Counsel assesses that only $1,500,000 is probable of not reversing.
5. **Supportable price:** $80,000,000 − $6,000,000 + $1,500,000 = $75,500,000.
6. **Progress and loss test:** supportable EAC $84,000,000 exceeds supportable price $75,500,000, so Contract X is a loss contract with expected loss $8,500,000.
7. **Cash and payment trace:** compare billings and collections, and test the contract asset for collectibility.
8. **Journal entry testing:** review top-side contract asset entries and EAC change approvals.
9. **Interviews:** speak with the project controller, scheduler, and subcontract administrator, then the project director and divisional finance leadership, with counsel.

**Quantification for Contract X:**

| Measure | Reported | Supportable |
| --- | --- | --- |
| Price | $80,000,000 | $75,500,000 |
| EAC | $68,000,000 | $84,000,000 |
| Costs incurred | $51,000,000 | $54,200,000 |
| Percent complete | $51 / 68 = 75.0\%$ | $54.2 / 84 = 64.52\%$ |
| Cumulative revenue | $60,000,000 | $48,709,677 |
| Cumulative cost | $51,000,000 | $54,200,000 |
| Cumulative gross profit before loss provision | $9,000,000 | −$5,490,323 |
| Loss provision for the unperformed share ($(1 - 0.6452) \times 8{,}500{,}000$) | $0 | $3,009,677 |
| Cumulative gross profit after full loss provision | $9,000,000 | −$8,500,000 |

- Cumulative gross profit overstated: $9,000,000 − (−$8,500,000) = **$17,500,000**.
- If the prior year's reported cumulative gross profit on Contract X was $4,500,000 and the supportable amount was $1,000,000, the current-year effect is $17{,}500{,}000 - (4{,}500{,}000 - 1{,}000{,}000) = \$14{,}000{,}000$ of the current-year pre-tax overstatement and $3,500,000 was already embedded in the prior year [Inference: illustrative prior-year figures].
- Current-year after-tax income overstated: $14,000,000 × 0.75 = **$10,500,000**.
- $\Delta EPS = 10{,}500{,}000 / 25{,}000{,}000 = \$0.42$.

**Balance sheet effects:** contract assets fall by about $11,290,323 (cumulative revenue overstatement $60,000,000 − $48,709,677) before considering billings, accrued costs rise by $3,200,000 for the unrecorded invoices, and a loss provision of $3,009,677 is recorded as a liability.

**Output:** the restatement removes about $11,290,000 of cumulative revenue on Contract X, adds $3,200,000 of accrued costs, and records a provision for the foreseeable loss, reducing current-year after-tax income by about $10,500,000 ($0.42 per share) on this contract alone. The finding raises questions about the other two large contracts, so the investigation extends to them. Overstatement of the contract asset also raises recoverability and impairment questions. The matter would be escalated to the audit committee, with counsel evaluating restatement, disclosure, and regulatory reporting duties, and an assessment of whether the "after the audit" instruction supports a finding of intent.

### Prevention and Control Design

| Control | Purpose |
| --- | --- |
| **Independent EAC review** | Project controllers report to finance, not to project management, and EACs are reviewed by technical and finance reviewers independent of the project |
| **Documented EAC methodology** | Required support for each estimate change (quantities, prices, productivity, risk register), with sign-off and retention |
| **Periodic estimate-to-actual lookback** | Compare prior EACs and margins to final outcomes by project, manager, and period, with profit fade tracked and reported |
| **Cost cutoff and unrecorded liability procedures** | Quarter-end search for unrecorded subcontractor and supplier invoices, with vendor statement reconciliation |
| **Change order and claim governance** | Customer approval required before inclusion in price, legal and finance review of claims, and documented application of the variable consideration constraint |
| **Uninstalled materials policy** | Defined criteria and zero-margin treatment, with approval before materials affect the progress measure |
| **Job cost integrity controls** | Segregation of duties for job code setup, controls over cost transfers between jobs, and timesheet verification |
| **Loss contract review** | Systematic test of each contract for expected losses at every close, with senior finance approval of any contract excluded |
| **Reconciliation of operational and accounting forecasts** | Compare project-management forecasts with accounting EACs and investigate differences |
| **Independent progress verification** | Surveyors, third-party engineers, or customer-certified progress for material contracts |
| **Journal entry controls** | Restrict manual contract asset and revenue entries, require approval and support, and monitor large catch-up adjustments |
| **Analytics and portfolio review** | Monitor EAC revision patterns, contract assets to revenue, margin versus peers, and cost-burn versus progress |
| **Whistleblower channel and non-retaliation** | Safe reporting for engineers and controllers who are pressured to hold or reduce estimates |
| **Board and audit committee oversight** | Challenge of significant estimates, review of profit fade, discussion of major contracts with management and auditors |
| **Compensation design** | Avoid incentives that reward reported project margin without lookback, include holdbacks and clawbacks until contract completion |

### Limitations and Professional Judgment

- EAC screens, earned-value comparisons, and margin trend tests are heuristics. Genuine productivity gains, procurement savings, and scope changes can produce similar patterns, so screens direct testing and do not conclude it.
- Estimating cost to complete involves legitimate judgment, and reasonable estimators can differ. A change in estimate is not itself evidence of fraud. Distinguishing a good-faith estimate from a biased or knowingly unsupported one requires evidence of what was known and when, and legal conclusions on intent belong to counsel and the courts.
- Earned-value-based independent estimates depend on reliable physical progress data and assumptions about future performance, and results vary by project type.
- Accounting guidance, paragraph references (including legacy construction-contract guidance), and enforcement practice change. Verify citations against current authoritative sources.
- Illustrative numbers in this material are teaching examples and not benchmarks. System behavior and fraud patterns vary by industry, geography, and company size.
- Investigations of suspected management fraud involve privilege, employment, data privacy, cross-border, and personal safety risks that require legal guidance.

**Conclusion**

Percentage of completion manipulation exploits the estimates that drive over-time revenue recognition: the estimate at completion, the measure of progress, the transaction price including claims and change orders, and the recognition of expected losses. Because revenue is a cumulative catch-up, a single unsupported estimate can move large amounts of revenue and profit in one period without any cash or external transaction. The footprints are consistent: stable EACs despite schedule slippage, rising contract assets relative to billings, margins that hold up under cost pressure, unapproved claims treated as revenue, unrecorded subcontractor invoices, and late-stage profit fade and write-downs. Effective forensic work rebuilds a supportable EAC from engineering and cost evidence, tests cutoff and cost allocation, verifies progress independently, assesses claims under the variable consideration constraint, tests every contract for expected losses, and quantifies the correction by contract and period, including effects on targets and compensation. Prevention rests on independent estimate review, documented methodology, lookback analysis, cutoff and job cost controls, governed change orders and claims, independent progress verification, thoughtful incentives, and a culture where engineers and controllers can challenge unsupported estimates safely.

**Related Topics**

- Over-Time Revenue Recognition and Measuring Progress under ASC 606 and IFRS 15
- Onerous Contracts and Loss Provision Accounting
- Variable Consideration, Claims, and Unapproved Change Orders
- Accounting Estimates, Management Bias, and Changes in Estimate versus Errors
- Earned Value Management as an Independent Benchmark
- Premature Revenue Recognition and Cutoff Manipulation
- Unrecorded Liabilities and Expense Deferral Schemes
- Cookie-Jar Reserves and Earnings Smoothing
- Journal Entry Testing and Management Override of Controls
- Government Contract Billing Fraud and Progress Payments
- Restatement Accounting and Materiality under SAB 99
- Securities Fraud Damages and Event Study Analysis