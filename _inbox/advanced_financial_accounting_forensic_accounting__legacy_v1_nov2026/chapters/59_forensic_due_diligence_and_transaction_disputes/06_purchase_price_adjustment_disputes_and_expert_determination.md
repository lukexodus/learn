## Purchase Price Adjustment Disputes and Expert Determination


### Purpose and Scope

A **purchase price adjustment (PPA)** is a contractual mechanism that adjusts the headline price of a business sale for differences between the financial position assumed at signing and the position actually delivered at completion. A **PPA dispute** arises when buyer and seller disagree on the calculation of the adjustment, typically on a **completion statement** (also called closing statement or closing accounts). **Expert determination** is the contractual process by which an independent accountant or other expert resolves defined accounting disagreements, usually on a fast, final, and limited-scope basis.

Forensic accountants act in several roles in this setting:

- **Party-appointed advisers** who prepare or challenge the completion statement and build the claimed adjustment.
- **Party-appointed expert witnesses or consultants** who support submissions to the determining expert or tribunal.
- **Independent experts** who determine the disputed items under the contract.
- **Neutral accountants or tribunal-appointed experts** who assist an arbitral tribunal or court.

**Key Points**

- PPA disputes are dollar-for-dollar: a classification, cut-off, or measurement difference moves the price directly.
- Outcomes depend more on contract wording and the accounting principles hierarchy than on abstract accounting theory.
- The dividing line between a **price adjustment claim** (accounting mechanism) and a **breach of warranty claim** (damages) is a central source of litigation.
- Jurisdictional rules on expert determination differ significantly. The material below describes common practice and is not legal advice. Case references should be confirmed with counsel.

### Price Adjustment Mechanisms

#### Core Formula

In a cash-free, debt-free transaction on a completion accounts basis:

$$\text{Equity Price} = EV - \text{Net Debt} - \text{Debt-Like Items} + \left(NWC_{closing} - NWC_{target}\right)$$

where $EV$ is enterprise value, $NWC_{closing}$ is net working capital at completion, and $NWC_{target}$ is the agreed peg. Some agreements instead use a net asset or equity-based adjustment, or a single "net debt and working capital" formula.

#### Completion Accounts vs Locked Box

| Feature | Completion Accounts | Locked Box |
| --- | --- | --- |
| Price determined by | Closing balance sheet, adjusted after completion | Balance sheet at an earlier locked box date |
| Typical dispute focus | Accounting policies, measurement, classification, cut-off | Leakage definition, permitted leakage, warranty claims |
| Mechanism | Estimated payment at completion, then true-up | Fixed price, ticker or interest accrual, leakage recovery |
| Dispute resolution | Expert determination for accounting items | Court or arbitration, since there is no accounting true-up |

#### Estimate and True-Up Cycle

```mermaid
sequenceDiagram
    participant S as Seller
    participant B as Buyer
    participant E as Expert
    S->>B: Estimated completion statement (pre-completion)
    B->>S: Comments on estimate (if permitted)
    Note over S,B: Completion. Price paid on estimates
    B->>S: Draft completion statement (within agreed period)
    S->>B: Notice of disagreement with specified items and amounts
    Note over S,B: Negotiation period
    S->>E: Referral of unresolved items
    B->>E: Referral of unresolved items
    E->>S: Written determination
    E->>B: Written determination
    Note over S,B: True-up payment with interest
```

### Contractual Architecture

Most PPA disputes are decided by reading the definitions, the accounting principles clause, and the procedure clause. The following elements drive outcomes.

#### Accounting Principles Hierarchy

A common structure ranks the standards applied to the completion statement:

1. **Specific policies** expressly set out in the agreement (highest priority).
2. **Consistency** with the accounting policies, practices, and estimation methods used in a reference set of accounts.
3. **Applicable GAAP** (IFRS, US GAAP, or local GAAP) to the extent not covered by 1 and 2.

Some contracts reverse the order of 2 and 3 or require GAAP compliance to override consistency. Disputes frequently ask:

- Does consistency override GAAP when historical practice was itself non-compliant?
- Is a change in estimate a legitimate update or a disguised policy change?
- Is an item an **error** (correctable) or a **judgment** (not reopened)?

#### Illustrative Statement and Definitions

| Drafting Element | Dispute Risk if Ambiguous |
| --- | --- |
| Definition of Indebtedness, including catch-alls | Scope of items counted as debt-like |
| NWC definition and illustrative NWC statement | Line-by-line inclusion, and whether the illustration prevails over the text |
| Cut-off time of completion | Treatment of transactions on the completion date, cash sweeps, and payments made at completion |
| Look-back or hindsight window | Whether information arriving after completion is usable |
| Materiality or collar | Whether small variances trigger adjustment, and whether it is a tipping or deductible basket |
| "No double counting" clause | Whether the same economic item may reduce price twice |
| Treatment of tax, deferred tax, and transaction costs | Classification and measurement |
| Reference accounts and policy schedule | What "consistent" means in practice |

#### Collar Mechanics

With peg $P$, closing NWC $N_C$, and collar $c$:

$$\Delta_{\text{tipping}} = \begin{cases} 0 & \text{if } |N_C - P| \le c \\ N_C - P & \text{if } |N_C - P| > c \end{cases}$$



$$\Delta_{\text{deductible}} = \begin{cases} 0 & \text{if } |N_C - P| \le c \\ \text{sign}(N_C - P)\left(|N_C - P| - c\right) & \text{if } |N_C - P| > c \end{cases}$$

**Example**

Peg $P = 14.83$, closing NWC $N_C = 16.43$, collar $c = 1.00$ (amounts in millions).

- Variance: $16.43 - 14.83 = 1.60$, which exceeds the collar.
- Tipping basket: adjustment is $1.60$.
- Deductible basket: adjustment is $1.60 - 1.00 = 0.60$.

The same facts yield different payments depending on drafting, so the collar type is itself a dispute trigger.

### Procedural Timeline and Mechanics

| Stage | Typical Features | Practical Risks |
| --- | --- | --- |
| Completion statement preparation | Buyer (or seller) prepares within 45 to 90 days. Reasonable access to books and personnel for the other side | Late delivery, inadequate support, restricted access |
| Review period | 30 to 60 days to review and respond | Short windows for complex data |
| Notice of disagreement | Must identify specific items, amounts, and grounds | Unspecified or late items may be treated as accepted, depending on wording |
| Negotiation period | 15 to 30 days of good faith discussion | Positions harden, and settlement offers may or may not be protected |
| Referral to expert | Joint instruction letter and agreed terms of reference | Disputes about scope and jurisdiction |
| Submissions and responses | Written submissions with exhibits, sometimes one reply round | Limited ability to test evidence |
| Determination | Typically 30 to 90 days after referral | Compressed timetable |
| Payment | Within days, plus interest | Set-off and enforcement |

[Inference] Timelines and periods vary widely by agreement and jurisdiction. The ranges shown reflect common practice and are not standards.

**Key Points**

- Strict time bars in notice of disagreement clauses can extinguish a party's challenge, so tracking the clock from the day the draft statement arrives is critical.
- Specificity of the notice matters. A general reservation of rights may not preserve individual items if the contract requires itemization.

### Common Dispute Categories

| Category | Typical Issue | Evidence and Analysis |
| --- | --- | --- |
| Classification | Item in NWC, net debt, or debt-like, or in none | Contract definitions, illustrative statement, peg composition |
| Cut-off | Revenue, purchases, receipts, and payments around completion | Shipping documents, GRNIs, bank clearing, subsequent invoices |
| Provisions and estimates | Bad debt, inventory obsolescence, warranty, onerous contracts | Ageing, subsequent write-offs, sell-through data, policy history |
| Accounting policy | Consistency vs GAAP, change in estimate vs policy | Reference accounts, policy schedules, audit working papers |
| Revenue and deferred revenue | Recognition timing, cost to serve | Contracts, delivery evidence, stage of completion |
| Debt-like items | Pensions, bonuses, tax, litigation, deferred consideration | Valuation basis, tax effect, probability, contract wording |
| Cash | Restricted, trapped, or uncleared cash | Bank confirmations, reconciliations, outstanding items |
| Hindsight | Use of post-completion information | Look-back clause, accounting standard on events after the reporting period |
| Double counting | Same item in NWC and debt-like, or in price and peg | Peg history, EBITDA basis, clause |
| Manipulation | Window dressing, accelerated collections, delayed payments | Trend and daily data, journal analytics |
| Foreign currency | Rate used, date, hedges | Contract and policy wording |
| Tax | Current and deferred tax, tax refunds, tax indemnity overlap | Tax computations, indemnity scope |

#### Estimates vs Errors

A recurring analytical question is whether a challenge is an application of the agreed policy to facts at the pricing date, or a re-exercise of judgment.

| Characterization | Typical Treatment |
| --- | --- |
| **Error** (misapplication of agreed policy, arithmetic mistake, omitted item) | Correctable in the completion statement |
| **Judgment within policy** (a reasonable estimate under the agreed method) | Often not reopened if consistently applied |
| **Change of policy** (different method or basis) | Prohibited where consistency is required |
| **Change in estimate** (updated inputs under the same method) | Permitted, if supported by evidence at the pricing date |

Contracts and courts differ on how these lines are drawn, so the analysis should follow the agreement's wording.

### Price Adjustment Claims vs Warranty Claims

| Feature | Price Adjustment Claim | Warranty or Indemnity Claim |
| --- | --- | --- |
| Nature | Accounting true-up under agreed mechanism | Damages for breach of contract |
| Standard | Agreed accounting principles | Breach, causation, and loss |
| Forum | Expert determination (typically) | Court or arbitration |
| Proof | Accounts and evidence at the pricing date | Breach elements and quantification of loss |
| Limits | Collar and timing provisions | Caps, baskets, disclosure, knowledge, time limits |
| Mitigation and remoteness | Not applicable | Applicable under general law |
| Overlap risk | Interaction with warranty claims and double recovery | Interaction with adjustments |

The boundary is contested. Some jurisdictions and contracts treat the completion accounts process as unable to correct historical errors in accounting practice that would otherwise breach a warranty, and vice versa. Buyers sometimes seek to recover through the warranty route when the adjustment deadline has passed, and sellers invoke the exclusive remedy clause. [Unverified] How particular courts have drawn these boundaries should be confirmed with counsel.

### Expert Determination

#### Nature and Characteristics

| Characteristic | Typical Position |
| --- | --- |
| Source of authority | The contract and the expert's terms of appointment |
| Scope | Limited to items referred, and to the questions of accounting the contract assigns |
| Role | Expert, not arbitrator, so the expert applies specialist knowledge and may be entitled to form their own view of the evidence |
| Procedure | Flexible, often documents-only, with limited or no hearing |
| Finality | Binding absent fraud, manifest error, or departure from instructions, depending on law and contract |
| Reasoning | May be brief or reasoned, depending on instructions |
| Costs | Allocated by the contract, often proportionally to success |
| Speed | Faster and cheaper than court, but not always |

#### Expert vs Arbitrator

| Aspect | Expert Determination | Arbitration |
| --- | --- | --- |
| Legal framework | Contract law | Arbitration statutes and institutional rules |
| Procedural fairness | Minimal obligations unless the contract adds them | Due process and equality of arms expected |
| Discovery and disclosure | Limited | Available to a degree |
| Right to challenge | Narrow | Limited but statutory grounds exist |
| Enforcement | Typically by contract action | New York Convention enables cross-border enforcement of awards. [Unverified] Enforcement route for expert determinations varies |
| Interpretive authority | Often limited to accounting, with legal questions carved out | Full power to decide contract interpretation |

Drafters therefore specify whether the expert may decide **legal questions of contract interpretation** that are bound up with the accounting dispute. Where the expert lacks that power, the parties may need a split process or a court declaration on interpretation first.

#### Reference Authorities Commonly Cited

Practitioner literature commonly cites decisions addressing the nature and scope of PPA expert processes. Examples include:

- Delaware decisions on the distinction between expert determination and arbitration in purchase price disputes, such as *Chicago Bridge & Iron Co. N.V. v. Westinghouse Electric Co. LLC* (Del. 2017) on the scope of a purchase price adjustment and consistency with GAAP and past practice.
- Delaware decisions on the limits of what an accounting expert may decide, such as *Penton Business Media Holdings v. Informa* (Del. Ch. 2018).
- English authorities on the limits of challenging an expert's determination, including *Jones v Sherwood Computer Services plc* on departure from instructions and *Barclays Bank plc v Nylon Capital LLP* on the expert's role on interpretation.

[Unverified] The characterizations above are summaries from practitioner literature and should be confirmed with counsel against the cases themselves. Legal principles may vary by jurisdiction and have evolved since these decisions.

### Preparing the Case

#### Evidence Framework

| Evidence Type | Use |
| --- | --- |
| Agreement, schedules, and illustrative statements | Entitlement and definitions |
| Reference accounts and audit files | Policy consistency and estimates |
| General ledger and sub-ledgers | Balance and transaction detail |
| Bank statements and reconciliations | Cash and cut-off |
| Subsequent events data | Recoverability and unrecorded liabilities (subject to the look-back window) |
| Board minutes and management accounts | Knowledge, policies, historical treatment |
| Correspondence and negotiation drafts | Background to wording (admissibility varies) |
| Counterparty and third-party confirmations | Existence and amounts |
| Management representations and interviews | Context, with caution regarding self-interest |

#### Separating Entitlement from Quantum

Each disputed item should be analyzed in two steps:

1. **Entitlement:** Does the contract and the principles hierarchy support including or excluding the item in the way proposed?
2. **Quantum:** If yes, how much?

Presenting quantum without addressing entitlement weakens the submission, since the expert may decline to reach quantum if entitlement fails.

#### Building the Walk

A **bridge or walk** from one party's equity price to the other's, itemized by contract clause, shows the expert the full dispute at a glance.

**Example**

| Item | Clause | Seller Position | Buyer Position | Difference |
| --- | --- | --- | --- | --- |
| Receivables provision | NWC definition, policy 3.2 | 0.00 | (0.60) | 0.60 |
| Inventory obsolescence | Policy 3.5 | 0.00 | (0.45) | 0.45 |
| GRNI cut-off | Cut-off clause 4.1 | 0.00 | (0.35) | 0.35 |
| Pension deficit measurement | Indebtedness definition | (3.15) | (4.20) | 1.05 |
| Accrued bonuses | Indebtedness catch-all | 0.00 | (1.10) | 1.10 |
| Restricted cash | Cash definition | 0.00 | (0.90) | 0.90 |
| **Total difference** |  |  |  | **4.45** |

#### Sensitivity and Range Analysis

For judgment-based items, present ranges:

$$\text{Adjustment}_{item} \in \left[A_{low}, A_{high}\right]$$

An expert generally determines a figure within the range of the parties' positions. Sellers and buyers therefore tend to anchor aggressively, but credibility loss from overreach is a practical cost.

**Key Points**

- The expert typically cannot award more than the buyer claims or less than the seller concedes for an item. Verify the contract wording on whether this "within the range" limit applies.
- Concessions made in the negotiation period may bind a party in the expert phase depending on the wording.

### Quantification Examples

#### Interest on True-Up

Many agreements provide interest on the final adjustment from completion to payment.

$$I = A \times r \times \frac{d}{365}$$

where $A$ is the adjustment, $r$ is the contractual annual rate, and $d$ is the number of days.

**Example**

An adjustment of 2.40 million is payable. Interest at 5 percent applies from completion to payment over 150 days.

$$I = 2.40 \times 0.05 \times \frac{150}{365} = 0.0493$$

Interest is about 0.049 million, or approximately 49,300.

#### Outcome Allocation and Costs

Where the contract allocates expert fees in proportion to success:

$$\text{Seller share of costs} = \frac{\sum |\text{Amount lost by seller}|}{\sum |\text{Amount in dispute}|}$$

**Example**

The total amount in dispute across all items is 7.00 million. The expert awards the buyer 4.20 million of its claims and the seller 2.80 million.

- Buyer success rate: $4.20 / 7.00 = 60\%$.
- Seller success rate: $2.80 / 7.00 = 40\%$.
- If expert fees are 100,000, the seller bears 60,000 and the buyer bears 40,000 under proportional allocation.

Whether costs follow the event, are split equally, or are allocated proportionally is a contract term.

#### Reproducing a Dispute Walk in Code

```python
from decimal import Decimal as D

items = [
    # (label, seller_amount, buyer_amount)
    ("Receivables provision", D("0.00"), D("-0.60")),
    ("Inventory obsolescence", D("0.00"), D("-0.45")),
    ("GRNI cut-off", D("0.00"), D("-0.35")),
    ("Pension deficit", D("-3.15"), D("-4.20")),
    ("Accrued bonuses", D("0.00"), D("-1.10")),
    ("Restricted cash", D("0.00"), D("-0.90")),
]

total_dispute = sum(abs(b - s) for _, s, b in items)

# Illustrative determination: amount awarded per item (within party range)
awards = {
    "Receivables provision": D("-0.40"),
    "Inventory obsolescence": D("-0.45"),
    "GRNI cut-off": D("-0.35"),
    "Pension deficit": D("-3.60"),
    "Accrued bonuses": D("0.00"),
    "Restricted cash": D("-0.90"),
}

buyer_gain = D("0")
for label, s, b in items:
    a = awards[label]
    assert min(s, b) <= a <= max(s, b), f"{label} outside range"
    buyer_gain += abs(a - s)

buyer_success = buyer_gain / total_dispute
seller_success = 1 - buyer_success
fees = D("0.10")

print("Total in dispute:", total_dispute)
print("Awarded to buyer:", buyer_gain)
print("Buyer success:", round(buyer_success, 4))
print("Seller bears fees:", round(fees * buyer_success, 4))
print("Buyer bears fees:", round(fees * seller_success, 4))
```

**Output**

```text
Total in dispute: 4.45
Awarded to buyer: 3.30
Buyer success: 0.7416
Seller bears fees: 0.0742
Buyer bears fees: 0.0258
```

Figures are illustrative. Production tools should use decimal arithmetic and the exact cost allocation formula in the agreement.

### Worked Example: Completion Statement Dispute

**Example**

A buyer acquires Orion Components Ltd. on a cash-free, debt-free basis. Headline EV is 150.00 million. The agreement uses completion accounts and expert determination, a tipping collar of 0.50 million on NWC, and an accounting hierarchy of specific policies, then consistency, then IFRS.

**Step 1. Peg.** The peg is 21.00 million, based on a trailing 12-month average of adjusted NWC.

**Step 2. Positions.**

| Component | Seller | Buyer |
| --- | --- | --- |
| Closing NWC | 22.30 | 20.10 |
| Net debt | 38.00 | 39.20 |
| Debt-like items | 6.50 | 11.80 |

NWC variance: seller $22.30 - 21.00 = +1.30$ (exceeds collar, so full adjustment), buyer $20.10 - 21.00 = -0.90$ (exceeds collar, so full adjustment).

$$\text{Equity}_{seller} = 150.00 - 38.00 - 6.50 + 1.30 = 106.80$$



$$\text{Equity}_{buyer} = 150.00 - 39.20 - 11.80 - 0.90 = 98.10$$

Total gap: $106.80 - 98.10 = 8.70$ million.

**Step 3. Walk by source.**

| Source | Amount |
| --- | --- |
| NWC ($1.30 - (-0.90)$) | 2.20 |
| Net debt ($39.20 - 38.00$) | 1.20 |
| Debt-like ($11.80 - 6.50$) | 5.30 |
| **Total** | **8.70** |

**Step 4. Key contested items.**

| Item | Issue | Hierarchy Analysis |
| --- | --- | --- |
| Receivables provision of 1.10 | Buyer applies stricter ageing percentages than historical practice | Policy schedule is silent. Consistency governs. If reference accounts used a 90-day trigger, applying a 60-day trigger is a change of policy |
| Customer rebates accrual of 0.60 | Rebates earned pre-completion but invoiced after | Cut-off clause and GAAP. Likely an accrual at the pricing date |
| Bonus accrual of 2.20 | Seller includes in NWC at a pro-rata amount. Buyer treats the full annual bonus as debt-like | Double counting risk. Result depends on definitions and the peg composition |
| Deferred tax of 1.80 | Buyer claims as debt-like | Indebtedness definition excludes deferred tax in schedule |
| Cash trapped in a subsidiary of 1.20 | Seller counts as cash | Cash definition requires free availability |

**Step 5. Illustrative determination.** The expert finds:

- Receivables provision: the historical 90-day policy is binding, so the buyer's stricter approach is rejected (seller wins 1.10).
- Customer rebates accrual: accrual required (buyer wins 0.60).
- Bonus accrual: the pro-rata accrual stays in NWC consistent with the peg, so the buyer's debt-like claim is rejected for 2.20, since it would double count (seller wins 2.20).
- Deferred tax: excluded by the schedule (seller wins 1.80).
- Trapped cash: excluded from cash because the definition requires freedom of use (buyer wins 1.20).

**Step 4 and 5 scorecard**

| Item | Amount in Dispute | Buyer Awarded | Seller Awarded |
| --- | --- | --- | --- |
| Receivables provision | 1.10 | 0.00 | 1.10 |
| Rebates accrual | 0.60 | 0.60 | 0.00 |
| Bonus | 2.20 | 0.00 | 2.20 |
| Deferred tax | 1.80 | 0.00 | 1.80 |
| Trapped cash | 1.20 | 1.20 | 0.00 |
| **Total** | **6.90** | **1.80** | **5.10** |

The remaining 1.80 of the 8.70 gap relates to other items settled or conceded before referral and is not part of the expert's scope.

$$\text{Buyer success rate} = \frac{1.80}{6.90} = 26.1\%$$

**Output**

| Item | Result |
| --- | --- |
| Referred amount | 6.90 million |
| Awarded to buyer | 1.80 million |
| Awarded to seller | 5.10 million |
| Cost allocation | Seller bears 26.1%, buyer bears 73.9% of expert fees (proportional to success) |

The figures are illustrative and the determinations are hypothetical.

### Forensic Techniques in PPA Disputes

| Technique | Application |
| --- | --- |
| Reconciliation of completion statement to ledgers and bank | Confirm balances and identify unreconciled differences |
| Cut-off testing | Sales, purchases, receipts, and payments for several days around completion |
| Subsequent receipts and payments analysis | Test recoverability of receivables and search for unrecorded liabilities |
| Ageing and credit note analysis | Support or refute provisions |
| Inventory roll-forward and obsolescence analysis | Reconstruct balances and test net realizable value |
| Policy archaeology | Compile historical application of policies from audit files and prior accounts |
| Trend and daily balance analytics | Detect window dressing around completion |
| Journal entry testing | Identify unusual or late adjustments |
| Peg reconstruction | Rebuild the peg on the same definition as the closing statement |
| Sensitivity analysis | Quantify the effect of alternative treatments |

**Example (illustrative SQL for cut-off testing)**

Table and column names are hypothetical and must be adapted to the actual ERP schema.

```sql
-- Sales invoices dated on or before the completion date whose shipment
-- occurred after completion, indicating possible premature recognition.
SELECT i.invoice_no,
       i.customer_id,
       i.invoice_date,
       s.ship_date,
       i.net_amount
FROM sales_invoices i
JOIN shipments s ON s.invoice_no = i.invoice_no
WHERE i.invoice_date <= DATE '2026-09-30'
  AND s.ship_date    >  DATE '2026-09-30'
ORDER BY i.net_amount DESC;
```

#### Window Dressing Indicators

| Indicator | Measure |
| --- | --- |
| Collection acceleration | $DSO_{completion}$ materially below historical average |
| Payment delay | $DPO_{completion}$ materially above historical average |
| Cash spike | Daily cash balance spike near completion, reversed afterward |
| Post-completion reversals | Credit notes, returns, and write-offs after the pricing date |

$$DSO = \frac{AR}{\text{Revenue}} \times 365, \qquad DPO = \frac{AP}{COGS} \times 365$$

Deviation is a prompt for investigation, not proof of manipulation, and seasonality and genuine business change should be considered.

### Strategy and Negotiation Considerations

```mermaid
flowchart TD
    A[Receive draft completion statement] --> B[Triage items by value and strength]
    B --> C[Identify time bars and procedural requirements]
    C --> D[Serve specific notice of disagreement]
    D --> E[Negotiate and narrow issues]
    E --> F{Residual dispute?}
    F -- No --> G[Agree final statement and pay]
    F -- Yes --> H[Agree expert scope and terms of reference]
    H --> I[Submissions and evidence]
    I --> J[Determination]
    J --> K[True-up payment, interest, and costs]
```

**Key Points**

- **Triage by value and strength.** Pursue high-value, high-merit items and concede weak ones early to preserve credibility.
- **Frame as contract application.** Experts respond to arguments anchored in clauses and policy evidence rather than general accounting preference.
- **Anticipate the counter-position.** Check for double counting, peg inconsistency, and hindsight objections.
- **Preserve evidence early.** Bank data, post-completion payments, and email correspondence may be lost or overwritten.
- **Evaluate warranty route in parallel.** Where adjustment rights may lapse or are narrow, assess time limits and exclusive remedy language for any warranty claim.
- **Consider mediation or without-prejudice settlement.** Settlement is common given cost and uncertainty.

### Challenging or Defending a Determination

| Ground | Typical Position |
| --- | --- |
| Fraud or collusion | Generally recognized as vitiating a determination |
| Manifest error | Narrowly construed. Usually requires an obvious error rather than a disputed judgment |
| Departure from instructions or exceeding mandate | Recognized in many jurisdictions if the departure is material, for example deciding an item outside the referral or applying an incorrect principle contrary to the contract |
| Breach of natural justice or procedural fairness | Depends on the contract and law. More limited for expert determination than arbitration |
| Lack of reasons | Depends on whether reasons were required |

[Unverified] The scope of review varies by jurisdiction and contract. In some systems courts are reluctant to interfere unless the expert has failed to do what the contract required. Counsel should be consulted on the governing law.

### Governance of the Expert Engagement

| Element | Recommended Practice |
| --- | --- |
| Independence and conflicts | Disclosures and confirmation of no prior relationship with the parties or advisers |
| Terms of appointment | Defined scope, powers, timetable, fees, immunity, confidentiality |
| Information exchange | Simultaneous submissions, shared access to data room, copies of all communications |
| Ex parte contact | Prohibited unless both parties are present or copied |
| Interpretation questions | Clear provision whether the expert decides them or defers to a court |
| Form of determination | Reasoned and itemized by disputed line |
| Costs | Clear allocation rule and payment mechanism |

### Common Pitfalls

- Missing time bars or serving a non-specific notice of disagreement.
- Relying on reported rather than adjusted NWC when reconstructing the peg.
- Treating consistency and GAAP as interchangeable when the contract ranks them.
- Claiming the same item in both NWC and debt-like.
- Using hindsight information not permitted by the look-back clause.
- Disputing judgments as errors without evidence of misapplication of the policy.
- Overreaching on weak items and losing credibility on strong ones.
- Neglecting to instruct the expert on the interaction with the warranty regime.
- Failing to preserve and organize source evidence before the referral deadline.
- Submitting quantum without entitlement analysis tied to specific clauses.
- Ignoring the cost allocation rule when deciding which items to refer.
- Assuming expert determination offers the same procedural protections as arbitration.

**Conclusion**

Purchase price adjustment disputes turn on the precise language of definitions, the ranking of accounting principles, and the procedure and time limits of the mechanism. Forensic accountants add value by building evidence-backed bridges between the parties' positions, separating entitlement from quantum, testing cut-off and provisioning, and reconstructing the policy history that determines what "consistent" means. Expert determination offers speed and specialist judgment, but its narrow scope, limited review, and contractual character mean that the drafting and the quality of the submission largely decide the outcome.

**Related Topics**

- Net Working Capital, Net Debt, and Debt-Like Items
- Locked Box Mechanisms, Leakage, and Ticker Calculations
- Accounting Principles Hierarchy: Specific Policies, Consistency, and GAAP
- Warranty and Indemnity Claims in Transaction Disputes
- Expert Witness Reporting and Independence
- Arbitration of Transaction Disputes
- Earn-Out Disputes and Contingent Consideration
- Quality of Earnings and Adjusted EBITDA Normalization
- Window Dressing and Period-End Manipulation
- Hindsight, Subsequent Events, and Look-Back Provisions
- Mediation and Settlement Strategy in M&A Disputes
- Interest, Costs, and Enforcement of Determinations