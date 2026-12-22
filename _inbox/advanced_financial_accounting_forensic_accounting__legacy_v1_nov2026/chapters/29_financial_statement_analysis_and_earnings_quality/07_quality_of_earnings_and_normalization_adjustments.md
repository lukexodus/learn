## Quality of Earnings and Normalization Adjustments


Quality of earnings (QoE) is an assessment of how well reported earnings reflect a firm's sustainable, cash-backed, economically real operating performance. Normalization adjustments are the specific changes an analyst makes to reported earnings, usually EBITDA, to remove non-recurring, non-operating, out-of-period, or non-arm's-length items and to correct accounting policy differences, so that the resulting figure approximates the earnings the business can repeat. QoE work is central to mergers and acquisitions (M&A) due diligence, lending, litigation damages analysis, and forensic investigations. Every normalization requires judgment, and each should be supported by documentary evidence. The adjusted figures are analyst estimates, not audited results.

### Prerequisites

| Prerequisite | One-sentence refresher |
| --- | --- |
| EBITDA | Earnings before interest, taxes, depreciation, and amortization, a proxy for operating profit before capital structure and non-cash charges. |
| Accrual accounting | Revenue and expense are recognized when earned or incurred, not when cash moves, so earnings and cash flow differ. |
| Recurring vs. non-recurring | A recurring item is expected to repeat in the normal course of business, while a non-recurring item is not expected to repeat. |
| Working capital | Current operating assets minus current operating liabilities, which affects the cash converted from earnings. |
| Related party | A person or entity with a relationship to the firm (owner, family member, affiliate) that may transact on non-arm's-length terms. |
| Valuation multiple | Enterprise value divided by a metric such as EBITDA, so each unit of adjusted EBITDA is worth the multiple in price. |
| Accrual quality | The degree to which accruals map into cash flows, so low-quality earnings rely heavily on estimates. |
| Pro forma | A presentation as if certain events occurred at a different time or under different conditions. |

**Checkpoint 0:** If a buyer pays 8 times adjusted EBITDA and an adjustment raises EBITDA by 2, how much does the implied price change? (Answer: $8 \times 2 = 16$.)

### Concrete Motivation Before Formulas

A seller reports EBITDA of 10 million (USD) and asks for a price of 8 times EBITDA, or 80 million. Diligence identifies the following:

| Finding | Effect on EBITDA | Nature |
| --- | --- | --- |
| A lawsuit settlement cost of 1.5 million was expensed this year | +1.5 | Likely non-recurring |
| The owner is paid 1.8 million, while a replacement manager would cost 0.9 million | +0.9 | Owner compensation above market |
| Revenue includes 2.0 million of a one-time bulk order that will not repeat | −2.0 | Non-recurring revenue (and its margin) |
| A customer prepayment was recognized as revenue early, 0.6 million | −0.6 | Revenue recognition timing |
| Rent paid to the owner's affiliate is 0.4 million below market | −0.4 | Related-party pricing |

Net effect: $+1.5 + 0.9 - 2.0 - 0.6 - 0.4 = -0.6$, giving adjusted EBITDA of 9.4 million. At 8 times, the implied price falls by 4.8 million. Note that the nature of each item is a judgment, and that adjustments cut both ways. Sellers tend to present add-backs, while buyers scrutinize them and look for deductions.

### Part 1: The Concept of Earnings Quality

#### Dimensions of Earnings Quality

| Dimension | Question | Typical indicators |
| --- | --- | --- |
| Sustainability | Will this level of earnings recur? | Share of recurring revenue, customer concentration, one-time items |
| Cash conversion | Does profit become cash? | CFO / net income, accrual ratio, change in working capital |
| Accounting transparency | Are policies conservative and consistently applied? | Policy changes, estimate revisions, reserve trends |
| Predictability and smoothness | Is performance stable relative to the business model? | Variance of earnings, smoothness relative to cash flow |
| Completeness | Are all costs and liabilities captured? | Unrecorded liabilities, deferred expenses, capitalized costs |
| Operating vs. non-operating mix | How much profit comes from core activity? | Gains, investment income, tax benefits in earnings |

#### Reported, Adjusted, and Pro Forma Earnings

| Measure | Definition | Who prepares it |
| --- | --- | --- |
| Reported (GAAP or IFRS) earnings | Per audited financial statements | Management and auditor |
| Management adjusted (non-GAAP) | Management's own add-backs, often to emphasize performance | Management |
| QoE adjusted (diligence-adjusted) EBITDA | Independent, evidence-based normalization | Diligence provider or analyst |
| Pro forma | Reflects acquisitions, disposals, or run-rate changes as if they occurred earlier or later | Management or advisor |

The gap between management-adjusted and QoE-adjusted EBITDA is itself a useful signal of how aggressive management's presentation is.

#### The Core Normalization Equation

$$EBITDA_{adj} = EBITDA_{reported} + \sum \text{Add-backs} - \sum \text{Deductions} \pm \text{Policy and period adjustments} \pm \text{Pro forma adjustments}$$

Each term should be supported by an invoice, contract, board minute, payroll record, or other evidence. An adjustment without support should be treated with skepticism.

### Part 2: Categories of Normalization Adjustments

#### Category 1: Non-Recurring, Unusual, or Infrequent Items

| Item | Typical direction | Evidence to obtain | Judgment issue |
| --- | --- | --- | --- |
| Litigation settlements and legal fees for a discrete matter | Add back | Settlement agreement, counsel letters | Companies in litigious industries may incur legal costs regularly |
| Restructuring and severance | Add back | Board approval, plan documents | "Recurring non-recurring" restructurings every year are operating costs in substance |
| Acquisition and transaction costs | Add back | Invoices, engagement letters | Integration costs may continue for years |
| Gain or loss on asset sales | Remove | Sale documents | Frequent asset sales may be part of the business model |
| Impairment charges | Add back (non-cash) | Impairment tests | Impairment may signal that prior earnings were overstated |
| Insurance recoveries and disaster losses | Remove or add back | Claims correspondence | Net effect should be matched in the same period |
| Government grants and pandemic-related relief | Remove | Grant documentation | Eligibility and repeatability |
| Foreign exchange gains and losses | Remove or reclassify | FX notes | Whether FX is operational for the business |

**Test for "non-recurring":** Ask whether a comparable item occurred in each of the last three to five years. If yes, it is likely a normal cost of doing business, and adding it back overstates sustainable earnings.

#### Category 2: Non-Operating and Non-Core Items

| Item | Treatment |
| --- | --- |
| Income from investments, interest, and dividends | Exclude from operating EBITDA if the assets will not transfer |
| Rental income from non-core property | Exclude if the property is outside the transaction perimeter |
| Discontinued or excluded business lines | Remove their revenue and costs (carve-out) |
| Costs of excluded entities or assets | Add back |

#### Category 3: Owner and Related-Party Adjustments

| Item | Adjustment logic |
| --- | --- |
| Owner compensation | Replace with market compensation for the role(s) the owner performs: $\text{Adjustment} = \text{Actual pay} - \text{Market pay}$ |
| Family members on payroll | Add back if there is no real work performed, or restate to market if work is performed |
| Personal expenses run through the business | Add back with documentary support |
| Related-party rent, management fees, and supplier pricing | Restate to arm's-length terms |
| Related-party revenue | Test whether the volume and pricing would persist post-transaction |

Market compensation should be benchmarked using salary surveys or comparable roles, and it should include benefits and employer taxes. An owner often performs multiple roles (CEO, sales lead, operations manager), so replacement cost may exceed a single executive salary.

#### Category 4: Out-of-Period and Cut-Off Adjustments

| Item | Example | Effect |
| --- | --- | --- |
| Revenue recognized early or late | Bill-and-hold sales, channel shipments, deferred revenue release | Shift EBITDA between periods |
| Expenses deferred or accelerated | Capitalized costs, unrecorded invoices, accrual releases | Shift EBITDA between periods |
| Prior-period corrections recorded in the current year | Reserve true-ups | Remove from the current period and assign to the proper period |
| Accrual and reserve changes | Bad debt, warranty, inventory, bonus accruals | Normalize to a consistent policy and historical experience |

#### Category 5: Accounting Policy and Methodology Adjustments

| Policy area | Adjustment |
| --- | --- |
| Revenue recognition (gross vs. net, timing, multiple elements) | Restate to a consistent policy, often to the standard the buyer applies |
| Capitalization of costs (software development, subscriber acquisition, repair costs) | Expense costs that are operating in nature to compare with peers |
| Inventory costing and reserves | Align cost-flow method and reserve methodology |
| Depreciation lives and methods | Normalize lives (affects EBIT and EBITDA-to-EBIT conversion) |
| Lease treatment | Normalize between frameworks (see lease adjustments) |
| Stock-based compensation | Decide whether to treat as an operating cost (usually yes, since it is compensation) |
| Pension expense assumptions | Normalize the expected return assumption |
| Cash vs. accrual basis of the target's books | Convert to accrual basis |

#### Category 6: Run-Rate and Pro Forma Adjustments

| Item | Logic | Caution |
| --- | --- | --- |
| Newly signed customer contracts | Annualize revenue that was only partly earned | Requires contract certainty and delivery capacity |
| Price increases implemented mid-year | Annualize the full-year effect | Account for volume loss from the increase |
| Cost savings already executed (headcount cuts, facility closures) | Reflect full-period savings | Include one-time costs to achieve and avoid double counting |
| Acquired businesses | Include the full-year contribution | Use the target's own quality-adjusted figures |
| Lost customers or discontinued products | Remove their contribution | Often omitted by sellers |
| Expected synergies | Generally excluded from QoE EBITDA | Treated separately in valuation |

Run-rate adjustments are the most contestable category because they are forward-looking. The more an adjustment relies on future events, the more it should be separated from historical QoE EBITDA and shown as a separate line.

#### Category 7: Quality-of-Revenue Adjustments

| Test | Concern |
| --- | --- |
| Customer concentration | Loss of one or two customers materially changes earnings |
| Contract terms | Termination rights, renewal dates, and pricing resets |
| Recurring vs. one-time revenue split | Valuation multiples differ for subscription and project revenue |
| Churn and retention | Declining retention erodes the run-rate |
| Revenue by cohort | Newer cohorts may behave differently |
| Pricing vs. volume growth | Growth from price may not persist |
| Returns, credits, and rebates after period end | Revenue recognized but later reversed |

### Part 3: Worked Example: Company Rho

Rho is a privately owned distribution business. All figures are in USD thousands, and the owner is the sole shareholder.

#### Step 1: Reported EBITDA

| Item | Amount |
| --- | --- |
| Net income | 2,800 |
| Income tax | 900 |
| Interest expense | 400 |
| Depreciation and amortization | 700 |
| **Reported EBITDA** | **4,800** |

Computation: $2,800 + 900 + 400 + 700 = 4,800$.

#### Step 2: Management Adjustments (as presented by the seller)

| Management add-back | Amount |
| --- | --- |
| Owner compensation above market | 600 |
| Litigation settlement | 450 |
| Restructuring and severance | 350 |
| Pandemic grant income (deduction) | (250) |
| Run-rate effect of new customer contract | 500 |
| Warehouse relocation cost | 300 |
| **Management-adjusted EBITDA** | **6,750** |

Computation: $4,800 + 600 + 450 + 350 - 250 + 500 + 300 = 6,750$.

#### Step 3: Diligence Review

| Adjustment | Management | Diligence | Reason |
| --- | --- | --- | --- |
| Owner compensation | +600 | +400 | Owner performs two roles, and replacing both costs more than assumed (market for roles is 550 versus actual 950) |
| Litigation settlement | +450 | +450 | Single matter confirmed by settlement agreement, with no similar item in prior four years |
| Restructuring and severance | +350 | +150 | Similar severance charges appeared in each of the last three years, so only the portion tied to a discrete plant closure (150) qualifies |
| Pandemic grant income | (250) | (250) | Accepted |
| Run-rate effect of new contract | +500 | 0 | Contract is signed but start date is after the period, and the buyer may price it separately. Presented as a separate pro forma item below |
| Warehouse relocation cost | +300 | +300 | One-time move supported by invoices |
| Revenue recognized in the last week of the year for shipments after year-end (cut-off error) | not identified | (380) | Cut-off testing found 380 of earnings pulled forward from the next period |
| Understated bad debt reserve (aging shows older balances with no reserve increase) | not identified | (220) | Reserve increased to historical loss experience |
| Related-party rent below market (owner's affiliate) | not identified | (180) | Restated to market rent |
| Capitalized repair costs expensed | not identified | (150) | Costs are routine maintenance |
| **Net diligence adjustments** | **1,950** | **+140** | n/a |

Compute the diligence net: $+400 + 450 + 150 - 250 + 0 + 300 - 380 - 220 - 180 - 150 = +120$. Rechecking: $400 + 450 = 850$. $850 + 150 = 1,000$. $1,000 - 250 = 750$. $750 + 0 = 750$. $750 + 300 = 1,050$. $1,050 - 380 = 670$. $670 - 220 = 450$. $450 - 180 = 270$. $270 - 150 = 120$.

The net diligence adjustment is therefore **+120**, and the table's "+140" total is incorrect. The corrected total is used below.

| Measure | Amount |
| --- | --- |
| Reported EBITDA | 4,800 |
| Net diligence adjustments | +120 |
| **QoE adjusted EBITDA** | **4,920** |
| Pro forma: new contract run-rate (shown separately, not in QoE EBITDA) | +500 (for discussion) |
| Pro forma view including the contract | 5,420 |

#### Step 4: Comparing the Results and Price Effect

| Measure | EBITDA | At 7x multiple |
| --- | --- | --- |
| Management-adjusted | 6,750 | 47,250 |
| QoE adjusted | 4,920 | 34,440 |
| Difference | 1,830 | 12,810 |

Management-adjusted EBITDA exceeds the diligence figure by 1,830, which is 37% of the QoE figure ($1,830 / 4,920 = 37.2\%$). At a 7x multiple, this implies a price difference of 12,810 thousand, or about 12.8 million.

**Reading the result**

1. Add-backs that fail the recurrence test or lack support are removed or reduced.
2. Several negative adjustments (cut-off, reserve, related-party rent, capitalized repairs) were not identified by management.
3. Forward-looking items are separated from historical earnings.

[Inference] A pattern in which management proposes only favorable adjustments and diligence identifies unfavorable ones is consistent with a seller presenting a biased picture. It is also consistent with a lack of rigor in the seller's own books, and the two cannot be separated from the numbers alone.

**Checkpoint 1:** Verify that management-adjusted EBITDA equals 6,750. (Answer: $4,800 + 600 + 450 + 350 - 250 + 500 + 300 = 6,750$.)

**Checkpoint 2:** Why does the diligence team show the new contract run-rate separately rather than within QoE EBITDA? (Answer: It is a forward-looking, uncertain item. Combining it with historical, evidence-based adjustments would blur the line between demonstrated and projected earnings.)

```mermaid
flowchart TD
    A["Start: reported EBITDA from audited or reviewed statements"] --> B["Collect management add-back schedule"]
    B --> C["Test each add-back: support, recurrence, nature"]
    C --> D{"Supported and non-recurring?"}
    D -->|Yes| E["Accept add-back"]
    D -->|Partly| F["Reduce to supported portion"]
    D -->|No| G["Reject add-back"]
    A --> H["Independent diligence procedures: cut-off, reserves, related parties, capitalization, policies"]
    H --> I["Identify unfavorable adjustments missed by management"]
    E --> J["QoE adjusted EBITDA"]
    F --> J
    G --> J
    I --> J
    J --> K["Separate pro forma and run-rate items"]
    K --> L["Reconcile to cash flow and net debt"]
```

### Part 4: Cash-Based and Balance Sheet Linkages

#### Proof of Cash and Cash Conversion

Earnings quality is supported when EBITDA converts to cash. A common test compares adjusted EBITDA to operating cash flow after working capital changes.

$$\text{Cash conversion} = \frac{EBITDA_{adj} - \text{Capex} - \Delta NWC}{EBITDA_{adj}}$$

where $\Delta NWC$ is the increase in net working capital.

**Rho:** Adjusted EBITDA 4,920, capex 600, increase in net working capital 350.

| Item | Amount |
| --- | --- |
| Adjusted EBITDA | 4,920 |
| Less capex | (600) |
| Less increase in net working capital | (350) |
| Cash available before tax and debt service | 3,970 |
| Cash conversion | $3,970 / 4,920 = 80.7\%$ |

A conversion rate that is persistently low relative to peers suggests earnings are consumed by working capital or investment.

#### Proof of Revenue and Proof of Cash

| Test | Procedure |
| --- | --- |
| Proof of cash | Reconcile bank deposits and disbursements to recorded receipts and payments, identifying unrecorded or misclassified items |
| Revenue to deposits | Compare recorded revenue (adjusted for receivable changes) with cash deposits |
| Sales tax and payroll tax filings versus recorded revenue and payroll | Independent corroboration of volume |
| Shipping and logistics records versus recorded sales | Test existence and timing |

#### Net Working Capital Normalization

Purchase agreements often include a working capital peg, a target level of net working capital that the seller must deliver. Normalized net working capital is typically a trailing average, such as twelve months, adjusted for seasonality and one-time items.

$$\text{Price adjustment} = \text{Actual closing NWC} - \text{Peg}$$

A seller who inflates year-end working capital quality (by delaying payables, accelerating collections, or understating reserves) distorts both earnings quality and the peg.

#### Net Debt and Debt-Like Items

A QoE review typically also lists debt-like items that reduce the equity price relative to enterprise value:

| Debt-like item | Examples |
| --- | --- |
| Financial debt | Loans, notes, overdrafts |
| Lease liabilities | Capitalized leases and operating leases (as defined by the agreement) |
| Unfunded pension and post-employment obligations | After-tax deficits |
| Deferred revenue and customer deposits | Obligations to deliver goods or services already paid for |
| Accrued but unpaid bonuses and deferred compensation | Earned but unpaid |
| Accrued income taxes and uncertain tax positions | Pre-closing taxes |
| Deferred purchase price and earn-outs | Prior acquisition obligations |
| Litigation and environmental liabilities | Probable amounts |
| Unrecorded liabilities | Found during diligence |
| Capex shortfall or deferred maintenance | Spending that should have occurred |

$$\text{Equity value} = \text{Enterprise value} - \text{Net debt} - \text{Debt-like items}$$

**Rho:** Enterprise value at 7 times QoE EBITDA is 34,440. Net financial debt is 6,000, and debt-like items identified are deferred revenue of 800 and unfunded bonuses of 400, so equity value is $34,440 - 6,000 - 800 - 400 = 27,240$.

**Checkpoint 3:** If Rho's enterprise value were based on management-adjusted EBITDA at 7x, what would equity value be with the same net debt and debt-like items? (Answer: $47,250 - 6,000 - 800 - 400 = 40,050$.)

### Part 5: Normalization in Forensic and Litigation Contexts

#### Purposes Beyond Transactions

| Context | Use of normalization |
| --- | --- |
| Lost profits and damages | Establish a but-for earnings baseline free of the wrongful act's distortions and free of unrelated one-offs |
| Business valuation in disputes (shareholder, divorce, partnership) | Establish sustainable earnings for a capitalization or multiple approach |
| Fraud investigations | Reconstruct what earnings would have been absent manipulation |
| Lender covenant review | Determine whether covenant EBITDA definitions were met |
| Earn-out disputes | Recompute performance metric using agreement definitions |
| Restatement analysis | Quantify the effect of corrections on historical earnings |

#### Reconstructing Earnings Absent Manipulation

In a fraud context the starting point is reported earnings and the adjustments undo identified manipulations.

| Manipulation | Reversal |
| --- | --- |
| Fictitious or premature revenue | Remove revenue and related cost of sales, and adjust related commissions and taxes |
| Expense capitalization | Expense the capitalized amounts in the period incurred and reverse related depreciation |
| Reserve release (cookie jar) | Remove the release from earnings in the period, and reflect it in the periods where the reserve was built |
| Channel stuffing | Reverse sales recorded in excess of end-customer demand, net of expected returns |
| Understated liabilities | Record the missing liabilities and the related expense in the proper period |
| Off-period cost deferral | Reallocate cost to the period it relates to |

The restated figures should be tracked at both the pre-tax and after-tax level, with attention to the associated tax effects and the timing of reversals, since many manipulations only shift earnings between periods and the cumulative effect nets to zero over time.

**Worked reversal (Company Sigma).** Sigma capitalized 900 of maintenance costs across three years and depreciates them over five years.

| Item | Y1 | Y2 | Y3 | Cumulative |
| --- | --- | --- | --- | --- |
| Costs capitalized | 300 | 300 | 300 | 900 |
| Depreciation on capitalized costs (5 years, full-year in year of addition) | 60 | 120 | 180 | 360 |
| Effect on reported pre-tax earnings (overstatement = capitalized minus depreciation) | +240 | +180 | +120 | +540 |

Computation: Y1 effect is $300 - 60 = 240$. Y2 depreciation is $60 + 60 = 120$, so effect is $300 - 120 = 180$. Y3 depreciation is $60 \times 3 = 180$, so effect is $300 - 180 = 120$. Cumulative overstatement is $240 + 180 + 120 = 540$, which equals $900 - 360$ and is the amount still sitting on the balance sheet as an asset (net book value).

EBITDA is overstated by the full amount capitalized in each year, since depreciation is excluded from EBITDA: +300 per year.

### Part 6: Red Flags in Management Adjustments

| Red flag | Possible benign explanation | Possible concern [Inference] |
| --- | --- | --- |
| "Non-recurring" items appear every year | Business with periodic events | Recurring costs presented as one-off |
| Add-backs grow faster than reported EBITDA | Genuine expansion of one-offs | Adjustment creep to hit a target |
| Only favorable adjustments proposed | Clean accounting | Selective presentation |
| Large unsupported "other" add-back category | Immaterial small items | Concealed aggregation |
| Frequent changes in the definition of adjusted EBITDA | Evolving business | Redefining metric to meet targets |
| Adjusted EBITDA diverges widely from cash flow | Timing effects | Earnings quality problem |
| Owner compensation add-back without a replacement cost analysis | Simple structure | Understated management cost |
| Run-rate adjustments dominate the bridge | Strong growth | Forward-looking optimism |
| Unusual quarter-end revenue spikes | Seasonality | Cut-off manipulation |
| Reserve levels falling relative to receivables or claims | Improved experience | Under-reserving |
| Stock-based compensation consistently excluded | Industry convention | Real cost of labor omitted |

### Part 7: Reporting Normalization Results

A QoE bridge presents the reconciliation clearly:

| Section | Content |
| --- | --- |
| Reported net income | Starting point with source |
| Reported EBITDA | Reconciliation of net income to EBITDA |
| Management adjustments | Itemized with amounts and descriptions |
| Diligence adjustments | Itemized with evidence and basis |
| QoE adjusted EBITDA | By period and trailing twelve months |
| Pro forma and run-rate items | Shown separately |
| Cash conversion analysis | Link to capex and working capital |
| Net working capital analysis | Trend, peg, and seasonality |
| Net debt and debt-like items | Schedule |
| Basis of preparation and limitations | Sources, assumptions, procedures performed, and scope limits |

**Documentation standards.** Each adjustment should state: the amount and period, the account affected, the nature and rationale, the evidence examined, whether it is recurring or non-recurring, and the confidence level. Where information is incomplete, the report should state this and avoid presenting estimates as verified.

### Implementation

```python
from dataclasses import dataclass

@dataclass
class Adjustment:
    name: str
    amount: float          # positive increases EBITDA, negative decreases
    category: str          # e.g., "non-recurring", "owner", "cut-off"
    supported: bool = True

def bridge(reported_ebitda, adjustments, include_unsupported=False):
    total = 0.0
    for a in adjustments:
        if a.supported or include_unsupported:
            total += a.amount
    return reported_ebitda + total

def equity_value(ev, net_debt, debt_like):
    return ev - net_debt - sum(debt_like)

def cash_conversion(adj_ebitda, capex, delta_nwc):
    return (adj_ebitda - capex - delta_nwc) / adj_ebitda

# Rho: reported EBITDA and diligence adjustments
reported = 2800 + 900 + 400 + 700
diligence = [
    Adjustment("Owner compensation", 400, "owner"),
    Adjustment("Litigation settlement", 450, "non-recurring"),
    Adjustment("Restructuring (discrete portion)", 150, "non-recurring"),
    Adjustment("Pandemic grant income", -250, "non-operating"),
    Adjustment("Warehouse relocation", 300, "non-recurring"),
    Adjustment("Cut-off error", -380, "cut-off"),
    Adjustment("Bad debt reserve", -220, "reserve"),
    Adjustment("Related-party rent", -180, "related-party"),
    Adjustment("Capitalized repairs", -150, "capitalization"),
]
qoe = bridge(reported, diligence)
print(f"Reported EBITDA: {reported:,}")
print(f"QoE adjusted EBITDA: {qoe:,.0f}")

mgmt = reported + 600 + 450 + 350 - 250 + 500 + 300
print(f"Management adjusted EBITDA: {mgmt:,}")
print(f"Gap: {mgmt - qoe:,.0f} ({(mgmt - qoe) / qoe:.1%} of QoE)")

ev = qoe * 7
print(f"EV at 7x: {ev:,.0f}")
print(f"Equity value: {equity_value(ev, 6000, [800, 400]):,.0f}")
print(f"Cash conversion: {cash_conversion(qoe, 600, 350):.1%}")
```

**Output**



```
Reported EBITDA: 4,800
QoE adjusted EBITDA: 4,920
Management adjusted EBITDA: 6,750
Gap: 1,830 (37.2% of QoE)
EV at 7x: 34,440
Equity value: 27,240
Cash conversion: 80.7%
```

(Outputs reflect standard Python formatting. Digits can differ slightly depending on interpreter and floating-point behavior.)

### Common Pitfalls

1. **Accepting "non-recurring" labels without testing recurrence.** Test multi-year history and industry norms.
2. **One-sided adjustments.** Normalization should look for both favorable and unfavorable items. A review that finds only add-backs is incomplete.
3. **Double counting.** An item added back as non-recurring should not also be adjusted in a policy or cut-off category.
4. **Mixing historical and forward-looking items.** Keep pro forma and run-rate adjustments visibly separate.
5. **Ignoring cash flow consistency.** An adjustment to EBITDA should be checked against its cash effect, since a non-cash adjustment (such as an impairment) differs from a cash cost removed from the run-rate.
6. **Unsupported owner compensation adjustments.** Use market evidence and account for all roles performed.
7. **Tax inconsistency.** EBITDA adjustments flow to taxable income differently, so tax-effect them when moving to net income or free cash flow.
8. **Failing to align policies with the buyer or peers.** Adjust to a consistent accounting basis.
9. **Ignoring seasonality.** Use trailing twelve months, not a single quarter annualized.
10. **Omitting the balance sheet.** Earnings quality and net debt, working capital, and debt-like items are linked. An analysis restricted to EBITDA can miss large price effects.
11. **Over-reliance on management representations.** Obtain documents and third-party evidence.
12. **Treating adjusted EBITDA as audited.** QoE reports are typically based on agreed-upon procedures or analysis under defined scope, and do not provide the assurance of an audit.
13. **Neglecting customer concentration and contract terms.** Normalized EBITDA may be sustainable only if specific contracts renew.
14. **Applying a single multiple to adjusted earnings of mixed quality.** Earnings with different recurrence characteristics may justify different multiples.

### Checkpoint Exercises

**Exercise 1.** Reported EBITDA is 3,000. Diligence adds back a supported one-time legal cost of 200, deducts 150 for an unrecorded liability expense, and removes 100 of non-operating income. Compute adjusted EBITDA. *Answer:* $3,000 + 200 - 150 - 100 = 2,950$.

**Exercise 2.** An owner is paid 1,200, and market compensation for the roles performed is 700. What is the adjustment, and what is its effect at a 6x multiple? *Answer:* Adjustment = $1,200 - 700 = +500$. Value effect = $500 \times 6 = 3,000$.

**Exercise 3.** A firm has had a "restructuring" charge of about 400 in each of the last four years. Management proposes adding back this year's 400. How should this be treated? *Answer:* The recurrence test suggests the charge is a normal cost of doing business. The add-back should be rejected or limited to any portion that is demonstrably tied to a discrete, non-repeating event.

**Exercise 4.** The target capitalized 250 of routine maintenance this year, with no depreciation yet. By how much is EBITDA overstated, and how would you adjust? *Answer:* EBITDA is overstated by 250. Deduct 250 from EBITDA, and if depreciation was charged on these costs, reverse it in EBIT-level analysis.

**Exercise 5.** Adjusted EBITDA is 2,000, capex is 300, and net working capital rose by 200. Compute cash conversion. *Answer:* $(2,000 - 300 - 200)/2,000 = 75\%$.

**Exercise 6.** EV is 10,000, net debt is 2,500, and debt-like items are 600. Compute equity value. *Answer:* $10,000 - 2,500 - 600 = 6,900$.

**Exercise 7.** Cut-off testing finds 120 of sales recorded in the last week of the year for goods shipped after year-end, with a gross margin of 40%. What is the EBITDA adjustment, and why? *Answer:* Adjustment is approximately $-120 \times 0.40 = -48$ at the gross margin level (assuming related variable costs also move). The revenue belongs to the next period, so the earnings are overstated in the current period.

**Exercise 8.** A seller adds back 500 of "new contract run-rate" into historical EBITDA. Explain two reasons to separate it. *Answer:* It is forward-looking and uncertain, so it is not demonstrated earnings. It also changes the character of the metric, so mixing it with historical items makes comparisons and covenant or price calculations unreliable.

**Exercise 9.** Compute the cumulative net book value remaining on Sigma's capitalized costs if costs are 300 per year for two years and straight-line depreciation is over five years with a full year in the year of addition. *Answer:* Y1 depreciation 60, Y2 depreciation 120. Cumulative depreciation = 180 and capitalized = 600, so net book value = 420.

### Conclusion

Quality of earnings analysis converts reported profit into an estimate of sustainable, supportable operating earnings. The method is a structured bridge: begin with reported EBITDA, test every management add-back for support and recurrence, search independently for unfavorable adjustments, align accounting policies, keep forward-looking items separate, and tie the result to cash conversion, working capital, and net debt. The same logic supports damages models, fraud reconstructions, and covenant tests. Each adjustment embeds judgment, so documentation, evidence, and clear separation of verified and projected items determine the credibility of the result. A large gap between management-adjusted and diligence-adjusted earnings identifies where to focus further testing, and it is not by itself proof of intent.

**Related Topics**

- Accrual quality and earnings persistence
- Cash flow analysis and free cash flow
- Analytical adjustments for leases, pensions, and off balance sheet items
- Revenue recognition manipulation under ASC 606 and IFRS 15
- Net working capital peg mechanics in purchase agreements
- Non-GAAP measures and regulatory reconciliation requirements
- Lost profits and damages quantification in litigation
- Earn-out structuring and dispute analysis
- Business valuation approaches and multiple selection
- Fraud reconstruction and restatement quantification