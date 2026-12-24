## WorldCom and Capitalization of Operating Expenses

### Overview

WorldCom, Inc. (later renamed MCI) was a major U.S. telecommunications company that collapsed in 2002 after disclosing that it had improperly treated billions of dollars of ordinary operating costs as capital assets. The central mechanism was the reclassification of **line costs**, the fees WorldCom paid other carriers to originate and terminate calls on their networks, from operating expenses on the income statement to capital expenditures on the balance sheet. The reclassification inflated reported earnings, preserved the company's profitability narrative, and kept a key analyst metric (the line-cost-to-revenue ratio) within a target range.

The case is a canonical example of the following:

- Earnings management through improper capitalization
- Top-side journal entry manipulation
- Pressure-driven rationalization by accounting staff
- Internal audit as the detection mechanism after external audit failed
- The legislative response that produced the Sarbanes-Oxley Act of 2002

[Unverified] Figures below come from public SEC filings, court records, and investigative reports. Amounts differ slightly across sources and should be checked against primary documents before formal citation.

**Key Points**

- Capitalizing a cost moves it from the income statement (immediate expense) to the balance sheet (asset), deferring its recognition through depreciation.
- Roughly $3.06 billion of line costs in 2001 and $797 million in Q1 2002 (about $3.85 billion in total) were improperly capitalized, per the SEC's initial allegations.
- Later investigation expanded total misstatements to approximately $11 billion, including reserve manipulation and revenue entries.
- Free cash flow was unaffected by the reclassification, but reported operating cash flow and earnings were inflated.

---

### Company Background and Pressure Environment

WorldCom grew through aggressive acquisitions under CEO Bernard Ebbers, culminating in the 1998 acquisition of MCI Communications (valued at roughly $37 billion). Growth relied on a rising stock price, which funded further acquisitions and supported executive wealth (Ebbers had large personal margin loans collateralized by WorldCom stock).

Several pressures converged by 2000–2001:

- **Industry downturn:** The telecom bubble burst, causing overcapacity, falling prices, and declining demand growth.
- **Blocked consolidation:** The proposed 2000 merger with Sprint was abandoned after regulatory opposition, removing a growth path.
- **Analyst expectations:** Investors tracked the ratio of line costs to revenue (often called the E/R ratio) as a measure of operating efficiency, and management had committed to keeping it near 42%.
- **Stock price dependence:** Declining earnings threatened the share price, margin-loan collateral, and acquisition currency.

---

### Timeline

| Period | Event |
| --- | --- |
| 1983–1995 | Company founded as Long Distance Discount Services (LDDS), later renamed WorldCom |
| 1998 | Acquisition of MCI Communications |
| 2000 | Sprint merger abandoned after regulatory opposition |
| 1999–2001 | Releases of accrued line-cost reserves used to reduce reported expenses (amounts vary by source) |
| Q1 2001 onward | Line costs reclassified into asset accounts via top-side entries |
| April 2002 | Ebbers resigns as CEO |
| May 2002 | Arthur Andersen dismissed as auditor; KPMG engaged |
| June 25, 2002 | WorldCom announces about $3.8 billion in improper capitalization; CFO Scott Sullivan terminated, Controller David Myers resigns |
| June 26, 2002 | SEC files civil fraud complaint in federal court (S.D.N.Y.) |
| July 21, 2002 | Chapter 11 filing, then the largest U.S. bankruptcy by assets |
| July 30, 2002 | Sarbanes-Oxley Act signed into law |
| 2003–2004 | Rebranded MCI; restated financials; emerged from bankruptcy in 2004 |
| March 2005 | Ebbers convicted; sentenced in July 2005 to 25 years |
| 2006 | MCI acquired by Verizon |

---

### Accounting Foundations: Capitalize or Expense

**Capitalization** is the recording of an expenditure as an asset (for example, property, plant, and equipment, or PP&E) rather than as an expense in the period incurred. The cost is then allocated to expense over the asset's useful life through depreciation or amortization. **Expensing** recognizes the full cost in the period it is incurred.

#### Governing principles

- **Asset definition:** Under the FASB conceptual framework, an asset is a probable future economic benefit obtained or controlled by an entity as a result of past transactions or events.
- **Matching principle:** Costs consumed in generating a period's revenue belong in that period's expense.
- **Recognition criteria for PP&E:** Costs to acquire, construct, or install an asset and prepare it for intended use may be capitalized (ASC 360-10 under U.S. GAAP; IAS 16 under IFRS). Routine repairs, maintenance, and operating costs are expensed.
- **Construction in progress (CWIP):** Costs of assets under construction are accumulated in this account and are not depreciated until the asset is placed in service.

#### Typical classification

| Capitalize | Expense |
| --- | --- |
| Purchase price of switching and transmission equipment | Per-minute carrier access fees for completed calls |
| Installation and construction labor directly attributable to an asset | Network maintenance and repairs |
| Capitalized interest during construction | Routine operating, selling, and administrative costs |
| Long-term purchased capacity rights (subject to specific criteria) | Costs of services already consumed |

#### Capitalization decision logic

```mermaid
flowchart TD
    A["Expenditure incurred"] --> B{"Does it provide a future economic benefit beyond the current period?"}
    B -- "No" --> C["Expense in current period: Dr Operating Expense"]
    B -- "Yes" --> D{"Is it an identifiable asset the entity controls, acquired or constructed?"}
    D -- "No" --> C
    D -- "Yes" --> E{"Is it an ordinary repair, maintenance, or service already consumed?"}
    E -- "Yes" --> C
    E -- "No" --> F["Capitalize: Dr PP&E or Construction in Progress"]
    F --> G["Depreciate over useful life once placed in service"]
```

---

### Nature of Line Costs

Line costs are payments to local and other carriers for access to their networks so that WorldCom could complete customer calls. They are variable costs that rise and fall with call volume and are consumed as traffic is carried. Therefore:

- They produce no separately identifiable asset owned by the company.
- They provide no benefit beyond the period in which the traffic was carried.
- They correspond directly to the revenue generated by that traffic, so matching requires expensing them in the same period.

WorldCom's rationale, as characterized in investigative reports, was that it had paid for network capacity exceeding current needs and that this excess capacity represented a future benefit. This argument fails under the asset definition because the costs reflected services already used for current traffic, and the entries lacked supporting documentation and authorization.

---

### Mechanics of the Scheme

#### Correct versus fraudulent entries

| Step | Correct treatment | Fraudulent treatment |
| --- | --- | --- |
| Recognize carrier charges | Dr Line Costs (expense) / Cr Accrued Line Costs or Accounts Payable | Same initial entry |
| Quarter-end adjustment | None | Dr Prepaid Capacity or Construction in Progress (asset) / Cr Line Costs (expense) |
| Subsequent step | None | Transfer from prepaid capacity to Construction in Progress and then to PP&E |

[Unverified] Public investigative reports describe the improper entries as routed through accounts such as prepaid capacity and construction in progress. The exact account path varied by period and source.

#### Flow of the manipulation

```mermaid
flowchart TD
    A["Quarter-end: line costs push E/R ratio above target"] --> B["Top-side entry: Cr Line Costs, Dr Prepaid Capacity"]
    B --> C["Transfer to Construction in Progress"]
    C --> D["Eventually classified as Transmission Equipment PP&E"]
    B --> E["Income statement: operating expenses understated, income overstated"]
    D --> F["Balance sheet: assets and equity overstated"]
    D --> G["Cash flow statement: operating cash flow overstated, capex overstated"]
```

#### Characteristics of the entries

- Made **top-side** by corporate accounting personnel, outside the normal subledger and operational flow.
- Large, round-number amounts at or near quarter-end.
- Lacked support from engineering, procurement, or project records.
- Executed at the direction of senior finance management, with junior staff pressured to book them.

#### Related reserve manipulation

Earlier and in parallel, accrued liabilities (reserves) for line costs were reduced without adequate basis, lowering reported expenses. When reserves ran short of what was needed to offset expenses, capitalization became the next lever. Together, these actions made reported results appear steadier and more profitable than operations warranted.

---

### Financial Statement Impact

#### Key formulas

The line-cost-to-revenue ratio:

$$E/R = \frac{\text{Line Costs}}{\text{Revenue}}$$

Straight-line depreciation of a capitalized cost $C$ with salvage value $S$ over life $n$ years:

$$D = \frac{C - S}{n}$$

Pre-tax income overstatement from improper capitalization (where $D_{\text{improper}}$ is any depreciation recorded on the improper asset):

$$\Delta \text{Pre-tax Income} = C_{\text{improper}} - D_{\text{improper}}$$

After-tax effect at tax rate $t$:

$$\Delta NI = (1 - t)\cdot(C_{\text{improper}} - D_{\text{improper}})$$

**Example**

The figures below are rounded and illustrative of the scale involved, not WorldCom's actual reported numbers (USD millions).

| Line item | As reported | Corrected |
| --- | --- | --- |
| Revenue | 35,000 | 35,000 |
| Line costs | 14,700 | 17,755 |
| Other operating expenses | 17,000 | 17,000 |
| Operating income | 3,300 | 245 |
| Interest expense | 1,400 | 1,400 |
| Pre-tax income | 1,900 | (1,155) |
| E/R ratio | 42.0% | 50.7% |

Here, 3,055 of line costs were capitalized. The ratio shifts as follows:

$$E/R_{\text{reported}} = \frac{14{,}700}{35{,}000} = 42.0\%$$



$$E/R_{\text{corrected}} = \frac{17{,}755}{35{,}000} \approx 50.7\%$$

**Output**

- A reported pre-tax profit of 1,900 becomes a pre-tax loss of 1,155 after correction.
- The E/R ratio moves from the 42% target to about 51%.
- If the improper asset were placed in service with a 10-year life, annual depreciation would be 3,055 / 10 = 305.5. Even then, the first-year overstatement would be about 2,749.5. Because the costs sat in CWIP, no depreciation was recorded at all.

#### Illustrative chart

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img" aria-labelledby="chartTitle">
<title id="chartTitle">Illustrative Pre-Tax Income, Reported vs Corrected (svg_diagram)</title>
<text x="300" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Illustrative Pre-Tax Income: Reported vs Corrected (svg_diagram)</text>
<line x1="60" y1="170" x2="560" y2="170" stroke="currentColor" stroke-width="1.5" />
<text x="56" y="174" text-anchor="end" font-size="12" fill="currentColor">0</text>
<rect x="140" y="56" width="120" height="114" fill="#2e7d32" />
<text x="200" y="48" text-anchor="middle" font-size="13" fill="currentColor">+1,900</text>
<text x="200" y="192" text-anchor="middle" font-size="13" fill="currentColor">As Reported</text>
<rect x="340" y="170" width="120" height="69" fill="#c62828" />
<text x="400" y="258" text-anchor="middle" font-size="13" fill="currentColor">(1,155)</text>
<text x="400" y="280" text-anchor="middle" font-size="13" fill="currentColor">Corrected</text>
<text x="300" y="320" text-anchor="middle" font-size="12" fill="currentColor">USD millions, rounded and illustrative</text>
</svg>

#### Effects across the three statements

| Statement | Effect of improper capitalization |
| --- | --- |
| Income statement | Operating expenses understated; operating income, pre-tax income, and net income overstated |
| Balance sheet | PP&E (or CWIP) overstated; retained earnings and equity overstated |
| Cash flow statement | Cash paid to carriers appears as investing outflow (capex) instead of operating outflow, so operating cash flow is overstated and investing outflow is overstated by the same amount |

Total cash and free cash flow ($\text{FCF} = \text{CFO} - \text{Capex}$) are unchanged, because the reclassification shifts the same cash between categories. This makes free cash flow a useful cross-check for forensic analysts.

---

### Fraud Triangle Analysis

| Element | WorldCom manifestation |
| --- | --- |
| **Pressure** | Declining industry fundamentals, stock-price dependence, E/R ratio commitments to analysts, executive margin loans secured by company stock |
| **Opportunity** | Executive override of controls, top-side entries outside subledgers, limited scrutiny of capital accounts, auditor reliance on management representations, a passive audit committee |
| **Rationalization** | Entries described as a temporary or one-time adjustment; staff told the entries were approved by senior management; belief that the business would recover and the entries could be reversed later |

Junior accountants reportedly voiced objections but ultimately booked the entries after repeated pressure. The case illustrates how a "slippery slope" develops: a first improper entry creates a baseline that must then be maintained or enlarged in later quarters.

---

### Detection: The Internal Audit Investigation

The fraud was uncovered not by the external auditor or regulators but by WorldCom's internal audit group, led by Vice President Cynthia Cooper, with team members including Gene Morse and Glyn Smith.

#### Sequence of detection

1. **Unusual capital spending:** The team noticed large capital expenditures that did not match approved project records and questioned the basis of the entries.
2. **Resistance:** Finance leadership gave explanations that did not withstand scrutiny and asked the team to delay its review of capital accounts.
3. **Independent data work:** The team continued to examine the ledger, partly after hours, tracing entries to their support and finding little or none.
4. **Escalation:** Findings were taken to the audit committee chairman and the new external auditor.
5. **Disclosure:** The company announced the improper capitalization on June 25, 2002.

Cooper was later recognized as one of *Time* magazine's 2002 Persons of the Year.

---

### Forensic Red Flags and Analytical Procedures

#### Trend and ratio analysis

- **E/R ratio versus peers:** WorldCom's ratio remained stable while competitors' costs rose in a downturn.
- **PP&E and capex growth versus revenue growth:** Capital spending grew while the industry contracted and revenue growth slowed.
- **Asset turnover:** Declining revenue per dollar of PP&E suggests inflated or non-productive assets.
- **Depreciation rate:** CWIP is not depreciated, so depreciation as a share of gross PP&E tends to fall as CWIP accumulates.
- **Cash flow comparison:** Compare CFO with net income and examine whether investing outflows contain operating-type costs.

#### Beneish M-Score considerations

The Beneish model includes the depreciation index (DEPI):

$$\text{DEPI} = \frac{\text{Dep}_{t-1}/(\text{Dep}_{t-1}+\text{PPE}_{t-1})}{\text{Dep}_{t}/(\text{Dep}_{t}+\text{PPE}_{t})}$$

[Inference] DEPI above 1 indicates a slowing depreciation rate, which could signal capitalized costs sitting in non-depreciating accounts. The asset quality index (AQI) may be less informative here because the improper costs were capitalized into PP&E-type accounts rather than "soft" non-current assets. Model sensitivity varies by data and period.

#### Journal entry testing

Pseudocode-style SQL for a generic ledger schema (table and column names are hypothetical):

```sql
SELECT je.entry_id, je.posting_date, je.preparer_id, je.amount, je.description
FROM journal_entries je
JOIN journal_lines cr ON cr.entry_id = je.entry_id AND cr.side = 'CREDIT'
JOIN journal_lines dr ON dr.entry_id = je.entry_id AND dr.side = 'DEBIT'
WHERE cr.account_group = 'LINE_COST_EXPENSE'
  AND dr.account_group IN ('CWIP', 'PREPAID_CAPACITY', 'PPE_TRANSMISSION')
  AND je.source = 'MANUAL'
  AND je.posting_date >= DATEADD(day, -5, je.period_end)
  AND je.amount % 1000000 = 0
ORDER BY je.amount DESC;
```

This query flags manual, period-end, round-amount entries that move costs from expense accounts into asset accounts.

#### Ratio recalculation script

```python
def adjusted_metrics(revenue, line_costs, other_opex, interest, capitalized):
    adj_line = line_costs + capitalized
    op_income_rep = revenue - line_costs - other_opex
    op_income_adj = revenue - adj_line - other_opex
    return {
        "er_reported": line_costs / revenue,
        "er_adjusted": adj_line / revenue,
        "pretax_reported": op_income_rep - interest,
        "pretax_adjusted": op_income_adj - interest,
    }

print(adjusted_metrics(35000, 14700, 17000, 1400, 3055))
```

#### Additional audit and forensic procedures

- Roll forward CWIP and PP&E, and tie every addition to purchase orders, invoices, and engineering project records.
- Trace capitalized amounts to vendor confirmations; carrier charges should trace to carrier invoices, not equipment vendors.
- Inspect assets physically or through network inventory records to confirm existence.
- Examine reclassification entries between expense and asset accounts for authorization and business rationale.
- Interview accounting staff independently of senior management.
- Recompute capitalization policy compliance against written accounting policies.

---

### Control and Audit Failures

- **Management override:** Senior finance executives directed entries that circumvented normal controls.
- **Inadequate support requirements:** Large top-side entries were posted without documentation.
- **Limited auditor testing of the affected accounts:** Per investigative reports, the external auditor relied heavily on management representations and did not adequately test the capital accounts or the reclassifications.
- **Audit committee engagement:** The board's oversight bodies were criticized for infrequent meetings and limited challenge of management.
- **Segregation of duties:** Those directing the entries also controlled the reporting of results.
- **Whistleblower channel:** No effective path existed for staff to escalate objections safely before the internal audit inquiry.

---

### Legal, Regulatory, and Financial Consequences

| Party | Outcome |
| --- | --- |
| Bernard Ebbers (CEO) | Convicted of securities fraud, conspiracy, and false filings; sentenced to 25 years; conviction upheld on appeal; later released on compassionate grounds |
| Scott Sullivan (CFO) | Pleaded guilty and cooperated; sentenced to 5 years |
| David Myers (Controller) | Pleaded guilty; sentenced to 1 year and 1 day |
| Buford Yates (Director of General Accounting) | Pleaded guilty; sentenced to 1 year and 1 day |
| Betty Vinson and Troy Normand (accounting managers) | Pleaded guilty; Vinson received prison and home confinement, Normand received probation with home detention |
| WorldCom/MCI | SEC civil penalty of $750 million (largely satisfied through investor distributions), bankruptcy, and restatement |
| Arthur Andersen | Dissolved in 2002 after Enron-related conviction; later settled WorldCom investor claims |
| Banks, underwriters, and directors | Paid several billion dollars in class action settlements; some former directors contributed personally |

Both the SEC's civil action and the criminal prosecutions turned on knowing misstatement of financial results, false SEC filings, and misleading statements to investors.

---

### Regulatory Reforms

The WorldCom disclosure arrived within months of the Enron collapse and accelerated passage of the Sarbanes-Oxley Act of 2002. Provisions most relevant to this case include:

- **Section 302:** CEO and CFO certification of the accuracy of periodic reports and responsibility for internal controls.
- **Section 404:** Management assessment of internal control over financial reporting, with auditor attestation for applicable issuers.
- **Section 906:** Criminal penalties for knowingly false certifications.
- **Section 301:** Audit committee independence and responsibility for auditor oversight and complaint procedures.
- **Section 806:** Protection for employees who report fraud.
- **Public Company Accounting Oversight Board (PCAOB):** Created to oversee auditors of public companies.
- **Auditing standards on fraud:** Auditors must consider fraud risk and test journal entries and management override (now codified in PCAOB AS 2401).

---

### Lessons for Forensic Practitioners

- Treat large manual reclassifications from expense accounts to asset accounts as high-risk transactions requiring independent substantiation.
- Evaluate whether the cost creates an identifiable, controlled future benefit before accepting capitalization.
- Use free cash flow and cash-based measures to see through classification shifts.
- Compare ratios such as E/R against industry peers and macro conditions; stable metrics during sector stress warrant inquiry.
- Corroborate management explanations with source documents, not only representations.
- Recognize that fraud frequently begins small and compounds across periods, with each quarter's entries requiring continued concealment.
- Establish independent escalation routes for staff and internal audit to the audit committee.

**Conclusion**

WorldCom demonstrates how a simple misclassification, treating consumed operating costs as capital assets, can conceal deteriorating performance at massive scale. The accounting principle violated is basic: costs that produce no future benefit and match current-period revenue must be expensed. The fraud persisted because of management override, weak documentation requirements, insufficient auditor skepticism, and passive oversight, and it was uncovered through persistent internal audit work on capital accounts. The case remains a core reference for capitalization testing, journal entry analytics, and control design.

**Related Topics**

- Fraud triangle and fraud diamond frameworks
- Journal entry testing and management override of controls
- Reserve manipulation and "cookie jar" accounting
- Capitalized interest, software development costs, and other capitalization judgment areas
- Beneish M-Score and other earnings manipulation models
- Cash flow statement classification manipulation
- Enron and off-balance-sheet structures
- Role and independence of audit committees
- Whistleblower protections and internal audit's role in fraud detection
- Sarbanes-Oxley Sections 302, 404, and 906 compliance
- SEC enforcement actions and civil penalties in accounting fraud cases
- Impairment testing for long-lived assets and goodwill