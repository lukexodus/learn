## Change Order and Contract Administration Abuse


### Learning Progression

We need the prerequisite vocabulary first, because every scheme, red flag, and test below depends on separating three things: the *baseline contract* (what the buyer agreed to buy, at what price), the *modifications to it* (what changed after signing), and the *administration of performance* (how work, quantity, quality, and payment are verified).

### Prerequisites

| Term | Concise definition |
| --- | --- |
| **Contract baseline** | The original scope, price, schedule, and terms agreed at award. All later changes are measured against it. |
| **Change order (CO)** | A formal, authorized modification to a contract's scope, price, schedule, or terms after award. Also called a contract modification, variation order (VO), or amendment, depending on jurisdiction and contract form. |
| **Contract administration** | The post-award activities of managing performance: monitoring work, approving changes, certifying progress, processing invoices, and closing out the contract. |
| **Contract types** | **Fixed-price (lump-sum)**: price fixed, contractor bears cost risk. **Unit-price**: payment per measured quantity. **Cost-plus**: buyer reimburses actual costs plus a fee or percentage. **Time-and-materials (T&M)**: payment for labor hours and materials at agreed rates. |
| **Progress (milestone) billing** | Periodic invoicing for the portion of work completed, usually certified by the buyer or its representative. |
| **Retainage (retention)** | A percentage of each progress payment withheld by the buyer until completion or acceptance, as security for performance. |
| **Unbalanced bid (front-loading)** | A bid in which unit prices are deliberately skewed: high on items expected to increase in quantity or be performed early, low on items expected to decrease. |
| **Claim** | A contractor's demand for additional payment or time, typically for delays, disruption, or unforeseen conditions. |
| **Kickback** | A payment to an insider in exchange for favorable treatment. |
| **Segregation of duties** | Dividing authorization, execution, recording, and custody among different people so that no single person controls a transaction end to end. |
| **Fraud triangle** | The model of fraud driven by pressure, opportunity, and rationalization. Change-order abuse exploits *opportunity* (post-award discretion with weaker scrutiny than the original tender) and *rationalization* ("conditions really did change"). |

### Core Concepts

#### Definition

**Change order and contract administration abuse** is the manipulation of the post-award phase of a contract so that the buyer pays more, receives less, or accepts lower quality than the original competitive process contemplated. It includes inflating or fabricating changes, approving unsupported claims, certifying work that was not performed, and overlooking breaches in return for personal benefit.

#### Why the Post-Award Phase Is Vulnerable

| Feature of the post-award phase | Resulting weakness |
| --- | --- |
| **Competition has ended.** The contractor is now a sole supplier of the added work. | Pricing for changes is often negotiated, not tendered, so there is no market test. |
| **Information asymmetry.** The contractor and the buyer's site staff know the true conditions, quantities, and progress. | Senior approvers and finance staff depend on the representations of those closest to the work. |
| **Delegated authority.** Project managers, engineers, and inspectors often hold discretion to approve changes and certify work. | One insider can control scope, quantity verification, and approval. |
| **Complexity.** Large projects generate many modifications, daily records, and technical disputes. | Fraudulent items hide among legitimate ones. |
| **Time pressure and sunk cost.** Stopping or re-tendering a partly completed project is costly. | The buyer is reluctant to challenge the contractor. |
| **Lower scrutiny.** Controls, audits, and public attention focus on the award, not on subsequent modifications. | A tender can be fair while the final contract cost is far above it. |

#### Position in the ACFE Fraud Tree

Within the Association of Certified Fraud Examiners (ACFE) occupational fraud classification, this topic sits under **Corruption** (bribery and invoice kickbacks, conflicts of interest) when an insider is compensated, and under **Asset Misappropriation → Fraudulent Disbursements → Billing Schemes** when a contractor submits inflated or false invoices without insider help. Many cases combine both: the contractor's false billing is made possible by the insider's approval.

#### Legitimate vs. Abusive Changes

Change orders are a normal and necessary part of contracting. The forensic task is to separate legitimate from abusive changes.

| Legitimate change | Abusive change |
| --- | --- |
| Driven by genuinely unforeseen conditions, owner-requested scope changes, regulatory changes, or design errors discovered in good faith | Driven by a scope gap the contractor knew about at bid time, or by deliberately incomplete specifications |
| Priced against contract rates or independently verified cost data | Priced at a negotiated markup with no cost support or benchmark |
| Authorized by someone with delegated authority who is independent of the contractor | Approved by a single insider with a conflict, or after the work has already been done |
| Documented before the work begins, with technical justification | Documented retroactively, with vague descriptions |
| Cumulative changes remain within a reasonable proportion of the contract | Cumulative changes materially exceed the original price, often in small increments |

**Key Points**

- A high volume of change orders is a **risk indicator**, not proof of fraud. Poor design, optimistic estimates, and unclear scope also cause overruns.
- The buyer's own errors (incomplete designs, late decisions) can create legitimate change-order entitlement, so investigators must distinguish contractor opportunism from buyer-caused change.
- The red flag is the **combination** of weak justification, favorable pricing for the contractor, and an insider with influence over approval.

### Concrete Example Before the Principles

**Example: The Hospital Wing Extension**

A public hospital awards a $20 million fixed-price contract for a new wing to Contractor X, the lowest of four bidders by a narrow margin. Over 24 months:

- Contract modifications total 31 change orders, with a combined value of $6.1 million (about 30% of the original price).
- Twenty-two of the 31 change orders are individually under $200,000, the project manager's approval limit.
- Many change orders describe the work as "additional site conditions" or "owner-requested revisions," with no supporting survey, drawing, or cost breakdown.
- Eleven of the change orders are dated after the work was completed.
- The project manager, Daniel, is the only employee who inspected the site, certified progress, and recommended each change.
- Contractor X's unit prices for earthworks and concrete were very low in the bid, and change orders later added large quantities of both items at much higher negotiated rates.
- A subcontractor named on the project is owned by Daniel's cousin, and the subcontractor's invoices rose in step with the change orders.

**Principles extracted from the example:**

1. **Pattern evidence** (many changes, splitting below an approval limit, retroactive dating) points to circumvention of authority controls.
2. **Pricing evidence** (low-ball bid followed by high-priced additions) suggests the original tender was used to win, and the changes to recover margin.
3. **Control evidence** (one person certifying, recommending, and inspecting) reveals missing segregation of duties.
4. **Relationship evidence** (the subcontractor linked to the approver) suggests personal benefit.
5. **The accountant's task** is to quantify what was not justified, trace payments to insiders, and assess the financial reporting consequences.

### Diagram: Contract Value Growth Through Change Orders

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" role="img" aria-label="Contract value growth through change orders against an approval limit">
<title>Contract Value Growth Through Change Orders (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Contract Value Growth Through Change Orders (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="300" stroke="#111111" stroke-width="2" />
<line x1="80" y1="300" x2="680" y2="300" stroke="#111111" stroke-width="2" />
<text x="30" y="185" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111" transform="rotate(-90 30 185)">Cumulative contract value (\$ millions)</text>
<text x="380" y="340" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Time (months from award)</text>
<line x1="75" y1="260" x2="80" y2="260" stroke="#111111" stroke-width="1" />
<text x="70" y="264" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">20</text>
<line x1="75" y1="200" x2="80" y2="200" stroke="#111111" stroke-width="1" />
<text x="70" y="204" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">23</text>
<line x1="75" y1="140" x2="80" y2="140" stroke="#111111" stroke-width="1" />
<text x="70" y="144" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">26</text>
<line x1="80" y1="260" x2="680" y2="260" stroke="#6b7280" stroke-width="1" stroke-dasharray="6,4" />
<text x="684" y="264" font-family="Arial, sans-serif" font-size="11" fill="#374151">Original price</text>
<polyline points="80,260 140,260 180,252 230,244 280,232 330,222 380,210 430,196 480,180 530,166 580,154 630,146 680,140" fill="none" stroke="#b91c1c" stroke-width="3" />
<circle cx="180" cy="252" r="4" fill="#b91c1c" />
<circle cx="230" cy="244" r="4" fill="#b91c1c" />
<circle cx="280" cy="232" r="4" fill="#b91c1c" />
<circle cx="330" cy="222" r="4" fill="#b91c1c" />
<circle cx="380" cy="210" r="4" fill="#b91c1c" />
<circle cx="430" cy="196" r="4" fill="#b91c1c" />
<circle cx="480" cy="180" r="4" fill="#b91c1c" />
<circle cx="530" cy="166" r="4" fill="#b91c1c" />
<circle cx="580" cy="154" r="4" fill="#b91c1c" />
<circle cx="630" cy="146" r="4" fill="#b91c1c" />
<text x="140" y="80" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">Each dot = one change order</text>
<text x="140" y="98" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">(each below the approver's \$200,000 limit)</text>
<rect x="140" y="110" width="14" height="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="1" />
<text x="160" y="119" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cumulative value after changes</text>
<text x="380" y="365" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#444444">Illustrative data: small, sub-threshold increments accumulate into a large overrun</text>
</svg>

### Taxonomy of Schemes

#### Change-Order Schemes

| Scheme | Mechanism | Typical observable pattern |
| --- | --- | --- |
| **Low-ball bid, then change orders** | The contractor bids below cost to win, then recovers margin and any kickback through approved changes. | Final cost far above the winning bid, sometimes above the losing bids. |
| **Scope-gap exploitation** | Specifications are left deliberately incomplete or ambiguous, so that necessary work becomes "extra." | Change orders for items that a competent estimate would have included. |
| **Fabricated or inflated change orders** | Changes are invented, or the price of real changes is padded. | No technical justification; price well above benchmark; vague descriptions. |
| **Duplicate scope** | Work already included in the base contract is re-billed as a change. | Change-order descriptions that overlap original specifications or bills of quantities. |
| **Change-order splitting** | Changes are divided into several smaller orders to stay under approval thresholds. | Clusters of change orders just below the delegated limit, dated closely together. |
| **Retroactive (after-the-fact) approval** | Work is done first and the change order is signed later. | Change-order date after the work completion date or after the invoice date. |
| **Unit-price and quantity manipulation** | Quantities of overpriced (unbalanced) items are increased and underpriced ones reduced. | Quantity growth concentrated in items with high bid unit rates. |
| **Excessive markup on changes** | Overhead and profit on change work is set above contract rates or industry norms. | Percentage markups above the contract's stated rates. |
| **Time-extension and delay-claim abuse** | Delays are claimed or created to justify extra time and compensation. | Claims for delay attributed to the buyer without contemporaneous records. |
| **Sole-source add-ons** | Large new scope is added to an existing contract instead of being competitively tendered. | New work unrelated to the original scope, awarded by modification. |
| **Use of allowances and contingencies** | Contractors or insiders draw down contingency or provisional sums on items that were not unforeseen. | Contingency fully consumed with weak documentation. |

#### Contract Administration Schemes

| Scheme | Mechanism | Typical observable pattern |
| --- | --- | --- |
| **Quantity or progress overstatement** | Inspectors certify more work than was done. | Billed quantities exceeding physical measurement. |
| **Substandard work or substituted materials** | Lower-grade materials or thinner work are accepted while billing at the specified grade. | Test failures; early deterioration; certificates of conformity with no testing. |
| **Premature or false certification** | Milestones, completion, or acceptance are certified before they are met. | Payments released ahead of site progress. |
| **Front-loaded payment schedules** | Payment milestones are set to deliver most of the money early. | Large early payments; little leverage left at close-out. |
| **Release of retainage or bonds** | Retainage or performance security is released without proper completion. | Retainage released before final acceptance. |
| **Waiver of penalties and liquidated damages** | Delays or defects are overlooked, or liquidated damages are waived without justification. | Late projects with no damages assessed. |
| **Ghost or inflated labor and equipment on T&M or cost-plus** | Hours, equipment time, or materials are overstated or fictitious. | Timesheets with round numbers; identical hours; equipment billed while idle. |
| **Related-party or shell subcontractors** | Subcontractors owned by insiders or the contractor bill for work not performed or at inflated prices. | Subcontractors without capacity or premises; sequential invoice numbers. |
| **Contractor-affiliate pricing** | Materials or services are purchased from the contractor's affiliate at inflated prices on cost-plus work. | Prices above market for related-party suppliers. |
| **Duplicate or inflated invoices** | The same work is billed twice or amounts are padded. | Repeated invoice amounts or descriptions across periods. |
| **Contract extensions and renewals without review** | Contracts are extended or renewed automatically to avoid re-tendering. | Repeated extensions; no price re-benchmark. |
| **Close-out manipulation** | Final accounts are settled with unsupported claims or hidden credits are omitted. | Large final account adjustments; missing credit for deleted work. |

#### Unbalanced Bidding and Quantity Manipulation

A contractor with inside knowledge (or good judgment) that the quantity of one item will rise can bid a very high unit price for that item and a very low price for items likely to fall. Under a unit-price contract, the total bid looks competitive, but the final cost is much higher once quantities change.

**Worked illustration**

| Item | Bid quantity | Bid unit price | Bid amount | Final quantity | Final amount |
| --- | --- | --- | --- | --- | --- |
| A (expected to increase) | 1,000 | $200 | $200,000 | 2,000 | $400,000 |
| B (expected to decrease) | 10,000 | $10 | $100,000 | 5,000 | $50,000 |
| **Total** |  |  | **$300,000** |  | **$450,000** |

An honest bidder with a flat pricing structure of, say, $30 per unit equivalent might have won at a slightly higher bid but ended up paying less overall. The actual loss depends on the benchmark price for each item and cannot be determined from the totals alone. Where a bid analysis shows that unit prices diverge widely from benchmarks in opposite directions, the unbalanced pattern is a lead to examine.

### Procurement-to-Closeout Lifecycle and Attack Surface

```mermaid
flowchart LR
    A["1. Award at competitive price"] --> B["2. Mobilization and baseline schedule"]
    B --> C["3. Performance and site supervision"]
    C --> D["4. Change identification and pricing"]
    D --> E["5. Change authorization"]
    E --> F["6. Progress certification and invoicing"]
    F --> G["7. Payment and retainage"]
    G --> H["8. Completion, acceptance, close-out"]

    A -.-> A1["Unbalanced or low-ball bid"]
    C -.-> C1["Inspector colluding; quality shortcuts"]
    D -.-> D1["Scope-gap exploitation; fabricated or inflated changes"]
    E -.-> E1["Splitting below limits; retroactive approval; single approver"]
    F -.-> F1["Overstated quantities; false certification"]
    G -.-> G1["Front-loaded payments; early retainage release"]
    H -.-> H1["Unsupported final account; waived damages"]
```

### Red Flags

**Change-order red flags**

- Total change orders substantially exceed what comparable projects experience. [Inference] There is no universal threshold, because acceptable change rates vary by project type, so the comparison should be to similar projects and to the organization's own history.
- Many change orders just under an approval limit, or several issued on the same day for related work.
- Change orders signed after the work was performed or invoiced.
- Vague descriptions ("miscellaneous," "additional work," "site conditions") without drawings, surveys, quantities, or cost build-up.
- Change-order prices with no independent estimate, no comparison to contract rates, or markups above the contract schedule.
- Change orders that introduce items not in the bid schedule, priced at much higher rates than similar bid items.
- A winning bid far below the engineer's estimate and below the competing bids, followed by a run of changes.
- New work of substantial value added to the contract rather than competitively tendered.
- Consistent approval of contractor-recommended changes with no rejection or negotiation.

**Contract administration red flags**

- One person selects, inspects, certifies, and recommends payment on the same contract.
- Progress payments that do not match physical progress or the baseline schedule.
- Quantity certificates that exactly match the contractor's claim every period.
- Missing, delayed, or boilerplate inspection reports and material test records.
- Payments released despite known defects, delays, or failed tests.
- Retainage or performance security released early.
- Waiver of liquidated damages or no assessment of damages on a late project.
- Repeated extensions of time with no evidence of buyer-caused delay.
- Time-and-materials or cost-plus billings with round-number hours, duplicate entries, or equipment charges on idle days.

**Behavioral red flags**

- The project manager or inspector resists rotation, leave, or oversight by others.
- Frequent, close, or social contact between site staff and contractor personnel.
- Lifestyle inconsistent with known income. This is an indicator only and not proof.
- A contractor who consistently "gets paid first," or who receives preferential responsiveness.
- Reluctance to provide documentation to auditors, or defensiveness about specific projects.

**Accounting and financial red flags**

- Payments to subcontractors, consultants, or intermediaries not clearly linked to deliverables.
- Costs capitalized into assets at inflated values with weak support.
- Large year-end change-order approvals that use up remaining budget.
- Journal entries reclassifying project costs or reversing accruals after approval.
- Subcontractor or supplier invoices with sequential numbers, no purchase orders, or no physical presence.

### Legal and Regulatory Framework

| Instrument | Core relevance (summary) |
| --- | --- |
| **US False Claims Act (31 U.S.C. §§3729-3733)** | Knowingly submitting false or inflated claims for payment on government contracts, including inflated change-order and progress billings, creates liability for treble damages and per-claim penalties. |
| **US Anti-Kickback Act (41 U.S.C. §§8701-8707)** | Prohibits kickbacks to prime contractors, subcontractors, and their employees to obtain favorable treatment on federal contracts. |
| **US Procurement Integrity Act (41 U.S.C. §§2101-2107)** | Restricts disclosure and use of contractor bid and source-selection information. |
| **18 U.S.C. §§201, 666 (bribery), §§1341/1343 (mail and wire fraud), §287 (false claims)** | Commonly charged with contract fraud. |
| **Truthful Cost or Pricing Data statute (formerly the Truth in Negotiations Act)** | In US federal contracting, contractors must submit and certify current, accurate, and complete cost or pricing data for covered modifications and contracts above prescribed thresholds. Defective data can lead to price reductions. |
| **Federal Acquisition Regulation (FAR) Part 43 (Contract Modifications) and Part 49 (Termination)** | Governs change orders and equitable adjustments in US federal contracting. Thresholds and clauses vary and should be checked in the current text. |
| **FAR Subpart 9.4 (Debarment and Suspension)** | Excludes contractors engaged in misconduct from public contracts. |
| **Foreign Corrupt Practices Act** | Applies where improper payments are made to foreign officials to obtain or retain business. The accounting provisions apply to issuers. |
| **UK Bribery Act 2010; UK Public Contracts Regulations 2015 (modification rules)** | Corporate offense of failing to prevent bribery. The procurement regulations limit substantial modifications of public contracts without a new procurement process. [Unverified] Procurement regimes in the UK have been revised in recent years, so the current framework should be confirmed. |
| **EU Public Procurement Directive 2014/24/EU, Article 72** | Limits the circumstances in which public contracts may be modified during their term without a new procurement procedure. |
| **FIDIC and similar standard construction contract forms** | Provide contractual mechanisms for variations, claims, and notice requirements. Entitlement depends on the specific contract wording and governing law. |
| **UN Convention against Corruption, Article 9** | Calls for transparent and objective public procurement and contract management. |
| **ISA 240 / ISA 250; PCAOB AS 2401 / AS 2405; AICPA AU-C 240 and AU-C 250** | Auditor responsibilities regarding fraud and non-compliance with laws and regulations. |
| **ASC 606 / IFRS 15** | Revenue recognition, including contract modifications and variable consideration (relevant to the contractor's accounting). |
| **ASC 450-20 / IAS 37** | Loss contingencies and provisions for claims, penalties, and settlements. |
| **ASC 360 / IAS 16** | Capitalization and impairment of assets, relevant to buyer-side cost inflation. |

Statutory sections, thresholds, and clause numbers differ by jurisdiction and change over time, so the current text of each instrument should be verified before reliance.

### Accounting Treatment of Contract Modifications

#### Contractor Side

Under ASC 606 and IFRS 15, a contract modification is a change in scope, price, or both that is approved by the parties. Under both frameworks, the entity determines whether the modification:

1. **Is accounted for as a separate contract**: where the added goods or services are distinct *and* the price increases by an amount reflecting their stand-alone selling prices.
2. **Is accounted for as a termination of the old contract and creation of a new one (prospective treatment)**: where the remaining goods or services are distinct from those already transferred.
3. **Is accounted for as part of the existing contract (cumulative catch-up)**: where the remaining goods or services are not distinct from those already transferred.

**Forensic relevance:** if a modification is not enforceable or approved (for example, an unapproved change order), revenue recognition may be inappropriate. Under ASC 606, a contract modification can exist only when it creates or changes enforceable rights and obligations. **Unapproved change orders and claims** are a recognized area where revenue may be recorded prematurely or in excess of what the contract supports. Variable consideration is generally constrained so that revenue is recognized only to the extent it is probable (US GAAP) or highly probable (IFRS) that a significant reversal will not occur.

#### Buyer Side

Costs incurred under inflated or fabricated change orders may be capitalized into property, plant, and equipment (or expensed) at amounts above fair value. Once the overcharge is identified, the buyer evaluates whether it must correct the error, assess impairment, and recognize any recovery only when the relevant gain-contingency or asset-recognition criteria are met (recoveries are generally recognized under US GAAP only when realized or realizable, and under IFRS when virtually certain).

### Detection Methodology

#### Workflow

```mermaid
flowchart TD
    A["Define scope: contracts, contractors, period, approvers"] --> B["Collect data: contract, bid schedule, all COs, claims, invoices, payment certificates, inspection reports, approval logs"]
    B --> C["Baseline analytics: cost growth, CO frequency and value, bid-to-final ratios"]
    C --> D["Control analytics: threshold clustering, retroactive dating, single-approver concentration"]
    D --> E["Pricing analytics: unit-rate variance, markup tests, unbalanced-bid analysis"]
    E --> F["Link analysis: insider-to-subcontractor ties, shared addresses and bank accounts"]
    F --> G{"Convergent indicators?"}
    G -- "No" --> H["Document results; refine analytics; monitor"]
    G -- "Yes" --> I["Preserve evidence; restrict information; consult counsel"]
    I --> J["Physical verification: site inspection, independent measurement, material testing"]
    J --> K["Targeted review: communications, interviews, financial tracing"]
    K --> L["Quantify unjustified cost and tainted payments"]
    L --> M["Report; recover; remediate controls; refer if warranted"]
```

#### Analytical Tests: Formulas

Let $C_0$ be the original contract price and $C_f$ the final contract cost.

**Cost growth ratio:**

$$G = \frac{C_f - C_0}{C_0}$$

**Change-order ratio**, where $\sum CO_i$ is the total value of all change orders:

$$R_{CO} = \frac{\sum_{i} CO_i}{C_0}$$

**Winning bid to engineer's estimate**, with $b_w$ the winning bid and $E$ the estimate:

$$\frac{b_w}{E}$$

**Threshold clustering ratio** for approval limit $T$, where $N_{[a,b)}$ is the count of change orders in the range:

$$R_T = \frac{N_{[0.9T,\,T)}}{N_{[0.8T,\,0.9T)} + N_{[0.9T,\,T)}}$$

A ratio materially above what comparable contracts or periods show warrants review. There is no universal cutoff.

**Retroactivity rate**, where $N_{retro}$ is the number of change orders dated after the work or invoice date:

$$R_{retro} = \frac{N_{retro}}{N_{total}}$$

**Unit-rate markup** against a benchmark rate $P_m$:

$$\text{Markup} = \frac{P_v - P_m}{P_m}$$

**Item-level quantity variance** for item $j$ with bid quantity $q_j^0$ and final quantity $q_j^f$:

$$V_j = \frac{q_j^f - q_j^0}{q_j^0}$$

**Unbalancing indicator**, comparing the unit price $p_j$ with the benchmark $p_j^m$ and flagging items where high unit-price premium coincides with high quantity growth:

$$U_j = \frac{p_j - p_j^m}{p_j^m} \quad \text{and} \quad V_j$$

An item with both high $U_j$ and high $V_j$ is a lead for review. Likewise, a negative $U_j$ paired with a negative $V_j$ is consistent with a low-priced item whose quantity was reduced.

**Approver concentration**, where $A_k$ is the value of change orders approved by person $k$:

$$s_k = \frac{A_k}{\sum_m A_m}, \qquad HHI = \sum_k s_k^2$$

**Cumulative approved vs. delegated authority**, which tests whether the sum of related change orders on one scope item exceeds the approver's limit $T$:

$$\sum_{i \in S} CO_i > T \;\Rightarrow\; \text{possible splitting}$$

#### Example: Python Screens for Change-Order Data

```python
import pandas as pd
import numpy as np

# Hypothetical change-order register
co = pd.DataFrame({
    "co_id":        ["CO1", "CO2", "CO3", "CO4", "CO5", "CO6"],
    "scope_group":  ["Earthworks", "Earthworks", "Earthworks", "Concrete", "Concrete", "HVAC"],
    "approver":     ["Daniel", "Daniel", "Daniel", "Daniel", "Daniel", "Lena"],
    "amount":       [190000, 185000, 195000, 192000, 188000, 60000],
    "co_date":      pd.to_datetime(["2025-03-01", "2025-03-02", "2025-03-04",
                                     "2025-04-10", "2025-04-12", "2025-05-02"]),
    "work_done":    pd.to_datetime(["2025-02-20", "2025-02-25", "2025-03-10",
                                     "2025-04-01", "2025-04-20", "2025-05-15"]),
})

T = 200_000          # approver's delegated limit
C0 = 20_000_000      # original contract price

# 1. Change-order ratio
r_co = co["amount"].sum() / C0

# 2. Threshold clustering ratio
upper = ((co["amount"] >= 0.9 * T) & (co["amount"] < T)).sum()
lower = ((co["amount"] >= 0.8 * T) & (co["amount"] < 0.9 * T)).sum()
r_T = upper / (upper + lower) if (upper + lower) else np.nan

# 3. Retroactive approvals (CO dated after the work was done)
co["retro"] = co["co_date"] > co["work_done"]
r_retro = co["retro"].mean()

# 4. Possible splitting: cumulative value per scope group vs. limit
group_totals = co.groupby("scope_group")["amount"].agg(["count", "sum"])
group_totals["exceeds_limit"] = group_totals["sum"] > T

# 5. Approver concentration (HHI of approved value)
shares = co.groupby("approver")["amount"].sum()
shares = shares / shares.sum()
hhi = (shares ** 2).sum()

print(f"Change-order ratio: {r_co:.4f}")
print(f"Threshold clustering ratio: {r_T:.2f}")
print(f"Retroactive rate: {r_retro:.2f}")
print(group_totals)
print(f"Approver HHI: {hhi:.3f}")
```

**Output** (hand-computed for this hypothetical data; formatting may differ by pandas version):



```
Change-order ratio: 0.0410
Threshold clustering ratio: 1.00
Retroactive rate: 0.50
            count     sum  exceeds_limit
scope_group
Concrete        2  380000           True
Earthworks      3  570000           True
HVAC            1   60000          False
Approver HHI: 0.7  (approximately 0.72 when computed precisely)
Interpretation: all five of Daniel's change orders sit between 90% and 100% of his limit
```

**Interpretation:** every one of Daniel's change orders is just below his $200,000 limit, related scope groups cumulatively exceed that limit, half the change orders are dated after the work was done, and one approver controls most of the value. These screens produce leads, not proof, and the thresholds must be calibrated against comparable contracts.

#### Example: SQL for Retroactive and Sub-Threshold Change Orders

```sql
-- Behavior may vary by database dialect.
SELECT
    c.contract_id,
    co.co_id,
    co.approver_id,
    co.amount,
    co.co_date,
    co.work_completion_date,
    CASE WHEN co.co_date > co.work_completion_date THEN 'RETROACTIVE' END AS retro_flag,
    CASE WHEN co.amount BETWEEN 0.9 * a.approval_limit AND a.approval_limit
         THEN 'NEAR_LIMIT' END AS threshold_flag
FROM change_orders co
JOIN contracts c           ON c.contract_id = co.contract_id
JOIN approval_authority a  ON a.approver_id = co.approver_id
WHERE co.co_date > co.work_completion_date
   OR co.amount BETWEEN 0.9 * a.approval_limit AND a.approval_limit;
```

#### Physical and Documentary Verification

Analytics identify where to look, while physical and documentary verification test whether the underlying events occurred.

| Procedure | What it tests |
| --- | --- |
| **Independent site inspection and measurement** | Whether quantities, dimensions, and completion match certified progress |
| **Material and workmanship testing** (cores, samples, certificates, lab results) | Whether specified grade and quality were delivered |
| **Review of daily site diaries, photos, and drone or survey data** | Contemporaneous evidence for claimed conditions and delays |
| **Comparison of change-order content with original specifications and bill of quantities** | Duplicate scope and scope-gap exploitation |
| **Benchmarking of change-order prices** against contract rates, published cost data, and independent estimates | Overpricing and excessive markup |
| **Timesheet, payroll, and equipment-log testing** (T&M and cost-plus) | Ghost hours, idle equipment, duplicate charges |
| **Confirmation with subcontractors and suppliers** | Whether the work was done, by whom, and at what price |
| **Review of approval metadata** (system logs, signature dates, document properties) | Retroactive approval and altered documents |
| **Analysis of the contractor's cost records** (where audit rights exist) | Actual cost against billed price on cost-plus and for pricing-data compliance |
| **Review of the original bid build-up** | Unbalanced bidding and low-ball pricing |

### Forensic Accounting Evidence: Following the Money

| Where to look | What to look for |
| --- | --- |
| **Contractor payments received** | Timing and size of payments relative to certified progress and change-order approval |
| **Subcontractor and supplier payments** | Payments to insider-linked entities, entities without capacity, or at above-market rates |
| **Payments to consultants, "agents," and intermediaries** | Fees without deliverables, often calculated as a percentage of change-order value |
| **Cash withdrawals and petty cash** | Cash used to fund kickbacks |
| **Insider's finances** | Deposits, asset purchases, property transfers, and loan repayments that the person's income cannot explain |
| **Gifts, hospitality, and travel** | Benefits provided by the contractor to site or approval staff |
| **Journal entries and accrual reversals** | Costs reclassified or hidden |
| **Capitalized cost accounts** | Inflated costs embedded in asset values |
| **Contractor's cost ledgers** (where accessible) | Difference between actual costs and billed change-order prices |
| **Close-out accounts** | Missing credits for deleted work; unsupported final settlements |

**Key Points**

- A payment from a contractor to a person or entity linked to an approver is not by itself unlawful. The test is whether the payment was for real value at market prices and independently arranged.
- Money trails often provide the bridge between a *pattern* of favorable approvals and proof of a *corrupt agreement*.

### Worked Example: Quantifying the Loss

**Facts:** A buyer awarded a $20.0 million fixed-price contract. Over the project, 31 change orders were approved, totaling $6.1 million. A forensic review of the change orders produced the following classification:

| Category | Amount ($ millions) |
| --- | --- |
| Legitimate, supported, and fairly priced | 3.0 |
| Legitimate scope but priced above benchmark | 1.8 |
| Duplicate of original scope or unsupported | 1.3 |
| **Total change orders** | **6.1** |

An independent benchmark indicates that the "overpriced" category should have cost $1.2 million. In addition, a forensic engineer found that certified quantities exceeded measured quantities by $0.4 million. A subcontractor linked to the project manager received $0.9 million, and an expert estimates the fair value of its work at $0.5 million.

**Step 1: Final contract cost**

$$C_f = 20.0 + 6.1 = 26.1 \text{ (millions)}$$

**Step 2: Cost growth ratio**

$$G = \frac{26.1 - 20.0}{20.0} = 0.305 \;(30.5\%)$$

**Step 3: Overpricing within legitimate changes**

$$1.8 - 1.2 = 0.6 \text{ (millions)}$$

**Step 4: Unsupported or duplicate changes**

$$1.3 \text{ (millions)}$$

**Step 5: Overstated quantities**

$$0.4 \text{ (millions)}$$

**Step 6: Estimated overpayment (before considering overlap)**

$$0.6 + 1.3 + 0.4 = 2.3 \text{ (millions)}$$

**Step 7: Overpayment as a share of total change orders and of final cost**

$$\frac{2.3}{6.1} \approx 0.377 \;(37.7\%) \qquad \frac{2.3}{26.1} \approx 0.088 \;(8.8\%)$$

**Step 8: Excess paid to the linked subcontractor (a lead, not additional loss)**

$$0.9 - 0.5 = 0.4 \text{ (millions)}$$

**Interpretation:**

- The **estimated overpayment ($2.3 million)** depends on the reliability of the benchmark and of the physical measurements, so the figure is an estimate with a stated basis and range. Adverse experts will challenge benchmarks, so adjustments for scope, timing, location, and conditions must be documented.
- The **$0.4 million subcontractor excess** overlaps with the other categories if the subcontractor's work is already inside the change-order or quantity amounts. Summing it with the other items would risk double counting, so it should be treated as evidence of a possible benefit flow, not as an additional loss, unless the analysis shows it is a separate overpayment.
- Real losses may also include **consequential costs** (rework of substandard work, delay damages, investigation costs), which are measured separately and only where supportable.
- If a statutory multiplier applies (for example, trebling of damages under the US False Claims Act), the illustrative exposure on $2.3 million would be $3 \times 2.3 = 6.9$ million, before penalties, offsets, and credits. Multipliers, offsets, and eligibility differ by claim and jurisdiction and must be confirmed with counsel.
- **Insider-assisted variant:** if a kickback of 5% of approved change orders was paid, the amount would be $0.05 \times 6.1 = 0.305$ million. Tracing that amount to the insider's accounts or assets is the key to proving the corrupt link.

### Financial Reporting and Audit Consequences

| Issue | Consequence |
| --- | --- |
| **Buyer: capitalized costs inflated by fraudulent changes** | Overstated asset cost and depreciation; possible impairment; potential restatement if material |
| **Buyer: recoveries** | Recognized only when the applicable criteria are met (generally realized or realizable under US GAAP for gain contingencies; virtually certain under IFRS) |
| **Buyer: undisclosed commitments from unapproved changes** | Understated liabilities or commitments |
| **Contractor: revenue on unapproved change orders and claims** | Revenue recognized without enforceable rights, or without constraining variable consideration; potential reversal |
| **Contractor: costs of kickbacks or improper payments** | Misclassified as subcontracting, consulting, or marketing; books-and-records exposure |
| **Contractor: false-claims exposure and penalties** | Provision or disclosure under ASC 450-20 or IAS 37 |
| **Debarment and loss of public-sector work** | Going-concern and disclosure implications for the contractor |
| **Internal control over financial reporting** | Possible significant deficiency or material weakness where management override or weak contract controls enabled the scheme |
| **Tax** | Bribes, kickbacks, fines, and illegal payments are non-deductible in many jurisdictions (verify local rules) |
| **Related parties** | If an approver or executive has an interest in a subcontractor, related-party disclosure may be required (IAS 24, ASC 850) |

**Auditor responsibilities (summary):**

- Under fraud standards (for example, ISA 240), consider contract administration and revenue recognition on long-term contracts in the fraud risk assessment, including the presumed risk related to revenue recognition.
- Under non-compliance standards (for example, ISA 250, PCAOB AS 2405, AU-C 250), if the auditor becomes aware of a possible illegal act, the auditor evaluates its effect on the financial statements, communicates with those charged with governance, and considers the implications for the audit.
- Governance communications should be documented, and legal counsel should be consulted regarding reporting obligations.

### Investigation and Evidence

**Evidence hierarchy for establishing abuse and corrupt intent**

1. **Direct evidence**: communications, recordings, or testimony in which the parties arrange inflated changes, certify non-existent work, or agree on payments.
2. **Financial tracing**: payments from the contractor or its related entities to the insider or the insider's related parties.
3. **Physical evidence**: independent measurement and testing contradicting certified quantities and quality.
4. **Control-override records**: system logs and metadata showing retroactive approval, altered dates or documents, and bypassed workflows.
5. **Pricing evidence**: benchmarks, cost data, and bid analysis showing unjustified markups and unbalanced pricing.
6. **Circumstantial pattern evidence**: threshold clustering, frequency, and concentration. This is supportive and rarely sufficient alone.

**Sequence of work (general principle):** secure and preserve data before any party is alerted, analyze data to develop leads, verify physically, trace money, and conduct interviews last, beginning with neutral process witnesses and ending with the subjects.

**Contractual and legal cautions:**

- Entitlement to change orders and claims depends on the specific contract wording, notice requirements, and governing law. A change that looks abusive may still be contractually valid, and a missing notice may defeat a legitimate claim.
- Audit rights and access to the contractor's cost records exist only if the contract provides for them or the law compels them.
- Employment, privacy, data-protection, and privilege rules vary by jurisdiction. Interview warnings (such as *Upjohn* warnings in the US) and the handling of personal data require legal advice.
- Evidence must be preserved with documented chain of custody.

### Prevention and Control Design

| Control | Purpose |
| --- | --- |
| **Complete, reviewed designs and specifications before tender** | Reduce scope gaps that create legitimate and abusive change opportunities |
| **Independent estimates and bid analysis for unbalanced pricing** | Detect front-loading and unit-price manipulation at award |
| **Tiered change-order authority** based on cumulative value per scope, not only per document | Defeat splitting below limits |
| **Prior written authorization** for changes, with a rule that unauthorized work is not payable except in documented emergencies | Prevent retroactive approval |
| **Independent technical review** of each material change (justification, quantity, price) by someone outside the project team | Add a second line of defense |
| **Pricing rules for changes**: contract rates first, then verified cost plus capped markup | Limit markup abuse |
| **Cost or pricing data and audit rights** in the contract | Allow verification of cost-based pricing |
| **Segregation of duties** across inspection, certification, change recommendation, approval, and payment | Prevent single-person control |
| **Independent quantity verification** (third-party surveyors, sampling) | Detect overstated quantities |
| **Material testing by independent laboratories** | Detect substandard work |
| **Rotation of project managers and inspectors**, mandatory leave | Surface hidden dependencies |
| **Contract-level cumulative reporting** to senior management and the audit committee, with change-order dashboards | Make growth visible |
| **Competitive tendering of large additions** rather than awarding them by modification | Preserve competition |
| **Subcontractor disclosure and approval; ownership checks** | Reveal related-party and shell subcontractors |
| **Conflict-of-interest declarations for project staff** | Create a baseline and deter concealment |
| **Documented close-out review** of final accounts, credits, retainage release, and damages | Prevent settlement abuse |
| **Data analytics on all contracts** (screens above) | Early detection and deterrence |
| **Whistleblower channels with anti-retaliation protection** | Tips are consistently a leading detection source in occupational fraud studies |
| **Training** for contract and project staff on indicators and reporting duties | Improve recognition and escalation |

### Case Illustrations

These cases are summarized at a high level to illustrate patterns. Specific facts, dates, and amounts should be confirmed against primary sources (court records, regulator decisions, audit reports) before being cited.

- **Boston Central Artery/Tunnel ("Big Dig," US):** The project experienced very large cost growth over its life, and later investigations and audits criticized aspects of contract oversight and quality, including defective materials and workmanship in some components. [Unverified] The precise breakdown between legitimate scope growth, estimating error, and misconduct is a matter of public reports that should be consulted directly. *Pattern: large cumulative cost growth and quality-oversight failures on a complex public project.*
- **Operation Car Wash and Petrobras (Brazil, from 2014):** Investigators alleged that contractors paid kickbacks to officials and intermediaries in connection with contracts and that cost overruns and contract modifications formed part of the mechanism. *Pattern: hybrid collusion and corruption, with contract values inflated and proceeds routed through intermediaries.*
- **Leonard "Fat Leonard" Francis and the US Navy ship-husbanding contracts (US, Asia-Pacific, from the 2000s):** A defense contractor was convicted of bribing naval officers in exchange for confidential information and favorable treatment, and of overbilling the Navy for port services. *Pattern: insiders compensated with bribes while the contractor overbilled under contract administration weaknesses.*
- **Contractor false-billing cases under the False Claims Act (US, various):** Government contractors have been pursued for inflated progress billings, defective pricing data, and false certifications related to contract performance. *Pattern: false statements within the billing and certification process, with civil liability and debarment risk.*

### Common Pitfalls

- **Treating all change orders as suspect.** Many are legitimate. The question is justification, pricing, authority, and timing.
- **Ignoring buyer-caused change.** Design errors and late owner decisions can create genuine entitlement, so the buyer's own conduct may explain part of an overrun.
- **Relying on one screen.** Each screen has false positives, so convergent indicators are needed.
- **Weak benchmarks.** Failing to adjust for scope, timing, location, and market conditions undermines the overpricing estimate.
- **Double counting.** Overlapping categories (overpriced changes, overstated quantities, and subcontractor excess) can inflate the loss if not reconciled.
- **Skipping physical verification.** Documents can be falsified. Independent measurement and testing are often decisive.
- **Missing the insider.** Focusing only on the contractor can overlook an inspector, project manager, or approver who made the scheme possible.
- **Ignoring contract terms.** Notice clauses, pricing mechanisms, and limitation provisions shape entitlement and recovery.
- **Tipping off.** Alerting site staff or the contractor before evidence is preserved can lead to document destruction.
- **Misapplying statutory multipliers.** Trebling, penalties, offsets, and eligibility rules vary, so exposure estimates need legal review.

### Checkpoints

Before advancing, test whether you can explain and apply each of the following.

1. **Distinguish:** What separates a legitimate change order from an abusive one, and why is a high change-order volume only a risk indicator?
2. **Explain:** Why does a low-ball bid followed by change orders defeat the purpose of competitive tendering?
3. **Compute:** A contract was awarded at $8.0 million and finished at $10.4 million, with $2.4 million of change orders. A review finds $0.9 million of the changes unsupported or duplicate and $0.3 million of overpricing. Calculate the cost growth ratio, the change-order ratio, the estimated overpayment, and the overpayment as a share of the change orders.
4. **Compute:** An approver's limit is $100,000. Eight change orders were approved at $91,000, $94,000, $95,000, $96,000, $97,000, $98,000, $99,000, and $60,000. Calculate the threshold clustering ratio using the ranges $[0.9T, T)$ and $[0.8T, 0.9T)$.
5. **Apply:** Name three procedures that would test whether certified quantities were overstated, and one contract clause that would help verify cost-based pricing.
6. **Link:** Under ASC 606 or IFRS 15, what conditions determine whether a contract modification is accounted for as a separate contract, and why does an unapproved change order raise a revenue recognition concern?

**Answer key (brief):**

1. A legitimate change is driven by genuine, documented need, priced against contract rates or verified cost, authorized by an independent person before the work. An abusive change is poorly justified, favorably priced for the contractor, and approved through a compromised or bypassed process. High volume can also come from design errors, optimistic estimates, or buyer-requested scope changes.
2. The contractor wins on a price it never intended to honor, and then recovers the margin (and any kickback) through changes negotiated without competition. Competing bidders lose to an artificially low price, and the buyer pays more than a fair tender would have produced.
3. Cost growth is $\frac{10.4 - 8.0}{8.0} = 0.30$ (30%). The change-order ratio is $\frac{2.4}{8.0} = 0.30$ (30%). The estimated overpayment is $0.9 + 0.3 = 1.2$ million. As a share of the change orders it is $\frac{1.2}{2.4} = 50\%$.
4. Upper range $[90{,}000, 100{,}000)$: 91,000, 94,000, 95,000, 96,000, 97,000, 98,000, and 99,000, a count of 7. Lower range $[80{,}000, 90{,}000)$: none, a count of 0. The ratio is $\frac{7}{0 + 7} = 1.0$. A ratio of 1.0 means that every change order in the combined band sits just below the limit, though the $60{,}000$ change order falls outside both bands, and the result should be compared with comparable approvers and periods.
5. Examples: independent site measurement or surveys, review of site diaries and photographic or drone data, and sampling or testing of completed work. A contract clause for verification: audit rights over the contractor's cost records, together with a requirement to submit certified cost or pricing data for changes.
6. A modification is a separate contract only when it adds distinct goods or services *and* the price increases by an amount reflecting their stand-alone selling prices. Otherwise it is combined with the existing contract (prospectively or by cumulative catch-up). An unapproved change order may not create enforceable rights and obligations, so recognizing revenue on it can be premature, and variable consideration must be constrained to avoid significant reversal.

### Related Topics

- Bid rigging schemes
- Conflicts of interest and undisclosed related parties
- Kickback schemes and bribery red flags in procurement
- Shell companies and phantom vendors
- Construction fraud and progress-billing schemes
- Unbalanced bidding analysis
- False Claims Act litigation and qui tam procedures
- Revenue recognition on long-term contracts and contract modifications
- Procurement data analytics and statistical screening
- Asset tracing and recovery from corrupt insiders