## Modified Accrual Basis and Measurement Focus

### Overview

State and local governments in the United States report under standards set by the Governmental Accounting Standards Board (GASB). Because governments are accountable for how they spend public resources and whether they comply with legally adopted budgets, GASB requires **two sets of financial statements** prepared on different accounting foundations:

- **Fund financial statements** for governmental funds, which focus on near-term spendable resources. They use the **current financial resources measurement focus** and the **modified accrual basis of accounting**.
- **Government-wide financial statements** (plus proprietary and fiduciary fund statements), which focus on the full cost and total resources of the government. They use the **economic resources measurement focus** and the **full accrual basis**.

This reference covers the technical rules, journal entries, reconciliation mechanics, disclosure requirements, and forensic risk indicators for the modified accrual framework. Standards cited include GASB Codification Sec. 1600 and GASB Statements No. 33, 34, 54, 63, 65, 68, 75, 84, 87, 96, and 101. Treatment can vary by standard version, jurisdiction, and fiscal year, so verify against the current GASB Codification.

**Key Points**

- **Measurement focus** answers *what* is being measured (which resources and claims are reported).
- **Basis of accounting** answers *when* transactions are recognized (timing of recognition).
- Governmental funds measure **current financial resources**, meaning cash, near-cash items, and claims on them, along with current obligations.
- Revenues are recognized when **measurable and available**. Expenditures are generally recognized when the **fund liability is incurred**, with important exceptions.
- Modified accrual produces **expenditures**, not expenses, and records no depreciation or long-term debt in the fund statements.

### Core Definitions

| Term | Definition |
| --- | --- |
| Measurement focus | The nature of the items being measured and reported, which determines what appears on the balance sheet and operating statement |
| Basis of accounting | The timing rule for recognizing transactions and events (cash, modified accrual, full accrual) |
| Current financial resources | Cash and other assets that can reasonably be expected to be converted to cash or used to pay current liabilities, net of claims against them |
| Economic resources | All assets and liabilities (financial and capital, short-term and long-term), including deferred outflows and inflows |
| Expenditure | A decrease in net current financial resources from spending or incurring a fund liability |
| Expense | A decrease in net economic resources (includes depreciation, accrued long-term obligations, and interest) |
| Available | Collectible within the current period or soon enough afterward to pay current-period liabilities |
| Measurable | The amount can be reasonably estimated |

### Measurement Focus and Basis by Reporting Level

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="t1">
<title id="t1">Measurement Focus and Basis by Reporting Level (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Measurement Focus and Basis by Reporting Level (svg_diagram)</text>
<rect x="30" y="55" width="320" height="250" rx="8" fill="#eef3fb" stroke="#3a5fa0" stroke-width="2" />
<text x="190" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Current Financial Resources</text>
<text x="190" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">+ Modified Accrual</text>
<rect x="55" y="125" width="270" height="60" rx="6" fill="#ffffff" stroke="#3a5fa0" />
<text x="190" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Governmental Funds</text>
<text x="190" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">General, Special Revenue, Capital Projects,</text>
<text x="190" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Debt Service, Permanent</text>
<text x="190" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Reports: revenues, expenditures,</text>
<text x="190" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">other financing sources/uses,</text>
<text x="190" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">fund balance</text>
<rect x="410" y="55" width="320" height="250" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="570" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Economic Resources</text>
<text x="570" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">+ Full Accrual</text>
<rect x="435" y="120" width="270" height="48" rx="6" fill="#ffffff" stroke="#2e7d46" />
<text x="570" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Government-Wide Statements</text>
<rect x="435" y="178" width="270" height="48" rx="6" fill="#ffffff" stroke="#2e7d46" />
<text x="570" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Proprietary Funds (Enterprise, Internal Service)</text>
<rect x="435" y="236" width="270" height="48" rx="6" fill="#ffffff" stroke="#2e7d46" />
<text x="570" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Fiduciary Funds (Pension, Custodial, etc.)</text>
</svg>

### Current Financial Resources Measurement Focus

The governmental fund balance sheet reports only:

- **Financial assets**: cash, investments, receivables, due from other funds or governments.
- **Liabilities that are fund liabilities**: obligations that will be liquidated with expendable available financial resources (accounts payable, accrued wages, matured debt).
- **Deferred inflows and outflows of resources** that meet GASB definitions.
- **Fund balance**, the residual, classified under GASB Statement No. 54.

The fund balance sheet does not report:

- Capital assets, such as land, buildings, and infrastructure. They are expended when acquired.
- General long-term debt, including bonds, long-term leases, net pension liabilities, and long-term compensated absences, which are reported only in the government-wide statements.

The fundamental flow equation of the governmental fund operating statement is:

$$\Delta FB = R + OFS - E - OFU$$

where $\Delta FB$ is the net change in fund balance, $R$ is revenues, $OFS$ is other financing sources, $E$ is expenditures, and $OFU$ is other financing uses.

### Modified Accrual: Revenue Recognition

Revenue is recognized when it is **both measurable and available**. Two supplementary tests apply: the underlying event must have occurred, and any eligibility requirements imposed by the provider must have been met.

#### The Availability Criterion

"Available" means collectible within the current period or soon enough after year-end to pay current-period liabilities. GASB does not prescribe one universal window. The longstanding NCGA Interpretation 3 reference point is **60 days after fiscal year-end**, which is the most common practice. Some governments use other windows (for example, 30, 90, or 120 days for certain items) as long as the policy is applied consistently. The period used **must be disclosed** in the notes to the financial statements.

For a receivable and an availability window $A$ days after year-end:

$$R_{\text{fund}} = C_{\text{cur}} + C_{A}$$



$$DI = AR_{\text{net}} - C_{A}$$

where $C_{\text{cur}}$ is cash collected during the year, $C_{A}$ is receivables collected within the window, $AR_{\text{net}}$ is the net receivable at year-end, and $DI$ is the deferred inflow of resources for amounts not available.

#### Revenue Classes and Timing

| Revenue class | Modified accrual recognition |
| --- | --- |
| Property taxes (imposed nonexchange) | When the enforceable legal claim exists (levy or lien date, per the legal framework) **and** the amount is available. Amounts not collected within the window are deferred inflows. Taxes levied for a *future* period are deferred inflows even if collected early |
| Sales, income, and other derived tax revenues | When the underlying exchange occurs (for example, the retail sale) **and** the amount is available. Taxes held by the state at year-end and remitted shortly after are generally accrued |
| Government-mandated and voluntary nonexchange (grants, entitlements) | When all eligibility requirements (including time requirements) are met **and** the amount is available. Reimbursement grants are recognized as qualifying expenditures are incurred and reimbursement is collectible within the window |
| Fines, forfeits, licenses, permits, parking tickets | Generally recognized when cash is received, because the amounts are not reasonably measurable beforehand |
| Investment earnings | Accrued when earned and available |
| Charges for services | Accrued when the service is rendered and collection is probable within the window |
| Resources received in advance of meeting eligibility requirements | **Unearned revenue (a liability)**, not a deferred inflow |

#### Deferred Inflows Versus Unearned Revenue

- **Deferred inflow of resources (unavailable revenue)**: a receivable exists, but the resources are not yet available. It is reported as a deferred inflow of resources on the governmental fund balance sheet.
- **Unearned revenue (liability)**: cash was received before the government met the requirements to earn it.

### Modified Accrual: Expenditure Recognition

The general rule is that expenditures are recognized in the period the **fund liability is incurred**, typically when goods or services are received, if the obligation will be liquidated with expendable available financial resources.

#### Expenditure Classifications

- **Current operating** (salaries, supplies, utilities).
- **Capital outlay** (acquisition of capital assets, expended entirely when incurred).
- **Debt service** (principal, interest, and fiscal agent fees).
- **Intergovernmental** (payments to other governments).

#### Principal Exceptions to the General Rule

| Item | Governmental fund treatment |
| --- | --- |
| Debt principal and interest | Recognized when **due** (matured). An exception allows accrual if resources have been transferred to a debt service fund for payment shortly after year-end |
| Compensated absences | Only the **matured/payable** portion (for example, leave owed to employees who already separated and not yet paid). The remainder is a government-wide liability only. GASB Statement No. 101 revised the recognition model for leave liabilities in the government-wide statements; confirm the current fund-level application against the Codification |
| Claims and judgments | Only the portion expected to be paid with expendable available resources |
| Net pension liability (GASB 68) and net OPEB liability (GASB 75) | Only contractually required contributions that are **due and unpaid** |
| Capital assets | Expenditure at acquisition; **no depreciation** |
| Inventories and prepaids | **Purchases method** (expenditure when bought) or **consumption method** (asset recorded, expenditure when consumed, with nonspendable fund balance for the asset) |
| Leases (GASB 87) and SBITAs (GASB 96), lessee | Recognizes an expenditure and an equal other financing source at inception for the present value of the liability, then debt-service-type expenditures for payments |
| Leases (GASB 87), lessor | Lease receivable and an offsetting deferred inflow of resources; the deferred inflow is recognized as revenue over the lease term |
| Debt issuance costs | Expenditure when incurred |
| Bond premium/discount | Premium on issue is reported as an other financing source (discount as a financing use) in the fund statements |

#### Encumbrances

An encumbrance is a **commitment** (for example, a purchase order), not an expenditure. Encumbrances outstanding at year-end are reported within committed or assigned fund balance, depending on the authority, but never as liabilities or expenditures.

### Other Financing Sources and Uses; Interfund Activity

- **Proceeds of long-term debt**, **transfers in/out**, and **proceeds from sale of capital assets** are reported as other financing sources/uses, not revenues or expenditures.
- **Interfund transfers** are one-way, non-reciprocal movements of resources between funds. They are not revenues or expenditures, and are eliminated in the government-wide statements.
- **Interfund loans** create due to/from balances, not revenues.
- **Reimbursements** are recorded as a reduction of the expenditure in the reimbursed fund.
- **Quasi-external transactions** (for example, one fund billing another for utility service at normal rates) are reported as revenues and expenditures.

### Decision Flow for Governmental Fund Recognition

```mermaid
flowchart TD
    A["Transaction or event in a governmental fund"] --> B{"Revenue or expenditure?"}
    B -->|Revenue| C{"Underlying event occurred and eligibility requirements met?"}
    C -->|No| D["No revenue yet; cash received early is unearned revenue (liability)"]
    C -->|Yes| E{"Measurable?"}
    E -->|No| F["Recognize when cash is received"]
    E -->|Yes| G{"Available within the availability period?"}
    G -->|Yes| H["Recognize revenue"]
    G -->|No| I["Record receivable and deferred inflow of resources"]
    B -->|Expenditure| J{"Fund liability incurred?"}
    J -->|No| K["No expenditure yet; record encumbrance if a commitment exists"]
    J -->|Yes| L{"Exception applies: debt service, compensated absences, claims, pensions?"}
    L -->|Yes| M["Recognize when due and payable from current resources"]
    L -->|No| N["Recognize expenditure when goods or services are received"]
```

### Fund Balance Classification (GASB 54)

The residual of a governmental fund is **fund balance**, presented in five classifications ordered by the strength of constraints:

| Classification | Meaning |
| --- | --- |
| Nonspendable | Not in spendable form (inventory, prepaids) or legally required to remain intact (permanent fund principal) |
| Restricted | Externally imposed constraints (creditors, grantors, laws) |
| Committed | Self-imposed by the highest decision-making authority through formal action |
| Assigned | Intended for a purpose by the governing body or a delegated official |
| Unassigned | Residual; only the General Fund can report a positive unassigned balance |

A common analytical benchmark is the ratio of unassigned fund balance to general fund expenditures. The GFOA recommends maintaining at least two months of regular operating revenues or expenditures:

$$\text{Reserve ratio} = \frac{\text{Unassigned FB}}{\text{General Fund Expenditures}} \geq \frac{2}{12} \approx 16.7\%$$

### Reconciliation to Government-Wide Statements

GASB Statement No. 34 requires reconciliations because the two sets of statements use different foundations. The usual adjustment categories are:

| Adjustment | Effect on moving from fund basis to government-wide basis |
| --- | --- |
| Capital outlay | Remove the expenditure and capitalize the asset |
| Depreciation | Add expense |
| Debt proceeds | Remove the other financing source and add the liability |
| Principal payments | Remove the expenditure and reduce the liability |
| Unavailable revenue | Recognize revenue previously deferred |
| Accrued interest | Add interest expense |
| Compensated absences, pensions, OPEB, claims | Add expense for the long-term portion |
| Internal service funds | Include net position of the internal service fund in governmental activities |

Two reconciliations are required: governmental fund balance sheet to Statement of Net Position, and governmental fund operating statement to Statement of Activities.

### Worked Example

**Example**

The City of Riverton has a fiscal year ending June 30, 2026. It uses a 60-day availability period. Assume no prior-period balances for simplicity.

| # | Event |
| --- | --- |
| 1 | Property tax levy of $5,000,000 with a 2\% allowance for uncollectibles; $4,500,000 collected during the year; $300,000 of the remaining net receivable collected within 60 days after year-end |
| 2 | June sales tax of $200,000 held by the state and remitted in August |
| 3 | Fines and license fees collected in cash: $150,000 |
| 4 | Police vehicles purchased for $250,000 cash (5-year life, straight-line, no salvage; assume depreciation begins at purchase) |
| 5 | General obligation bonds issued at par for $2,000,000; proceeds unspent at year-end |
| 6 | Debt service paid: $300,000 principal and $90,000 interest (resources previously transferred to the debt service fund) |
| 7 | Accrued interest on bonds, not yet due: $30,000 |
| 8 | Increase in long-term compensated absences liability: $120,000, none matured |
| 9 | Accrued payroll of $80,000, paid in early July from available resources |

#### Fund-Level Journal Entries (Modified Accrual)

```text
GENERAL FUND
1a. Dr Taxes Receivable                          5,000,000
       Cr Allowance for Uncollectibles                       100,000
       Cr Revenues - Property Taxes                        4,900,000
1b. Dr Cash                                      4,500,000
       Cr Taxes Receivable                                 4,500,000
1c. Year-end: net receivable 400,000; collected within 60 days 300,000
    Dr Revenues - Property Taxes                   100,000
       Cr Deferred Inflows - Unavailable Property Taxes      100,000
2.  Dr Due from State (Sales Tax)                  200,000
       Cr Revenues - Sales Taxes                             200,000
3.  Dr Cash                                        150,000
       Cr Revenues - Fines and Licenses                      150,000
4.  Dr Expenditures - Capital Outlay               250,000
       Cr Cash                                               250,000
9.  Dr Expenditures - Salaries                      80,000
       Cr Salaries Payable                                    80,000

CAPITAL PROJECTS FUND
5.  Dr Cash                                      2,000,000
       Cr Other Financing Sources - Bond Proceeds          2,000,000

DEBT SERVICE FUND
6.  Dr Expenditures - Debt Service Principal       300,000
    Dr Expenditures - Debt Service Interest         90,000
       Cr Cash                                               390,000

ENCUMBRANCE ILLUSTRATION (purchase order of 60,000 issued before year-end)
    Dr Encumbrances                                 60,000
       Cr Budgetary Fund Balance - Encumbered                 60,000
    (Reversed when goods are received and the expenditure is recorded)

Items 7 and 8: no fund-level entry (not due and payable from current resources)
```

**Output**

| # | Fund statements (modified accrual) | Government-wide (full accrual) |
| --- | --- | --- |
| 1 | Revenue $4,800,000; deferred inflow $100,000 | Revenue $4,900,000 |
| 2 | Revenue $200,000 | Revenue $200,000 |
| 3 | Revenue $150,000 | Revenue $150,000 |
| 4 | Expenditure $250,000 | Capital asset $250,000; depreciation expense $50,000 |
| 5 | Other financing source $2,000,000 | Liability $2,000,000; no revenue |
| 6 | Expenditures $390,000 | Liability reduced $300,000; interest expense $90,000 |
| 7 | No entry | Interest expense $30,000 |
| 8 | No entry | Expense $120,000 |
| 9 | Expenditure $80,000 | Expense $80,000 |

#### Reconciliation: Net Change in Fund Balances to Change in Net Position

| Reconciling item | Amount |
| --- | --- |
| Capital outlay reported as expenditure, capitalized in government-wide | +$250,000 |
| Depreciation expense | ($50,000) |
| Bond proceeds reported as a financing source, recorded as a liability | ($2,000,000) |
| Principal repayment reported as expenditure, reduces liability | +$300,000 |
| Unavailable property tax revenue recognized under full accrual | +$100,000 |
| Accrued interest | ($30,000) |
| Increase in compensated absences | ($120,000) |
| **Net adjustment** | **($1,550,000)** |

$$\Delta NP = \Delta FB + (250{,}000 - 50{,}000 - 2{,}000{,}000 + 300{,}000 + 100{,}000 - 30{,}000 - 120{,}000) = \Delta FB - 1{,}550{,}000$$

The government-wide change in net position is lower than the net change in fund balance by $1,550,000. The largest driver is that bond proceeds are an inflow in the fund statements but only a liability increase in the government-wide statements.

### Required Disclosures and Presentation

- The **measurement focus and basis of accounting** used for each statement type, in the summary of significant accounting policies.
- The **availability period** used for revenue recognition.
- The policy for **capitalizing and depreciating** capital assets (government-wide only).
- The **fund balance classification policies** and the nature of commitments and assignments.
- Presentation in the fund statements of **major funds** (general fund plus others meeting the 10% and 5% quantitative tests, and any fund deemed particularly important) and aggregation of nonmajor funds.
- **Budgetary comparison**: the general fund and major special revenue funds present budget-to-actual comparisons. The legally adopted budget basis may differ from GAAP (for example, cash basis or inclusion of encumbrances), so a reconciliation of budgetary to GAAP amounts is required when they differ.

### Comparison: Modified Accrual vs. Full Accrual vs. Cash

| Dimension | Cash basis | Modified accrual | Full accrual |
| --- | --- | --- | --- |
| Recognition trigger | Cash received/paid | Revenue: measurable + available; expenditure: fund liability incurred | Event occurs, regardless of cash |
| Measurement focus | Cash | Current financial resources | Economic resources |
| Long-term debt on balance sheet | No | No (fund level) | Yes |
| Capital assets / depreciation | No | No | Yes |
| Operating statement terms | Receipts/disbursements | Revenues/expenditures | Revenues/expenses |
| Primary purpose | Simplicity | Short-term accountability and budget compliance | Total cost of services, interperiod equity |

### Forensic Accounting Considerations

The modified accrual framework involves judgments (availability, measurability, and the line between fund and government-wide liabilities) that create opportunities for manipulation. Fraud examiners and auditors consider the following.

| Risk or scheme | Mechanism | Red flags and procedures |
| --- | --- | --- |
| Stretching the availability window | Extending the period beyond the stated policy to pull receivables into current revenue | Compare disclosed window to actual practice; test subsequent receipts for items accrued; look for changes in policy without disclosure |
| Revenue acceleration | Recording grants before eligibility is met or recording advance receipts as revenue | Inspect grant agreements for eligibility and time requirements; vouch to qualifying expenditures |
| Cutoff manipulation of expenditures | Holding invoices or delaying receiving reports to defer expenditures into the next period | Search for unrecorded liabilities; test subsequent disbursements; compare payable aging year over year |
| Misclassifying operating spending as capital or vice versa | Shifting expenses into capital outlay or capital projects fund to flatter the operating result | Review capitalization thresholds and sample capital outlay for nature |
| Interfund transfers and loans | Using transfers or loans to mask a general fund deficit or avoid reporting reduced fund balance | Trace transfers to authorizing ordinances; test interfund loan repayment feasibility |
| Fund balance management | Altering classifications (committed vs. assigned vs. unassigned) to meet reserve policy targets | Obtain formal committing actions; verify the authority level per policy |
| Off-balance-sheet obligations | Structuring arrangements to avoid recording long-term liabilities | Review lease, SBITA, and public-private partnership contracts for GASB 87, 96, and 94 treatment |
| Fictitious or inflated receivables | Recording tax or fee receivables not supported by billing records | Confirm with taxpayers or counterparties; reconcile to tax rolls |
| Misappropriation hidden by estimates | Using allowance or accrual estimates to conceal shortages | Analytical review of collection rates; reperform allowance computations |

Useful analytical indicators include year-over-year changes in the ratio of unavailable revenue to total revenue, the days-to-collect pattern on year-end receivables, sudden growth in capital outlay as a share of expenditures, unusual year-end transfers, and unexplained reductions in unassigned fund balance versus the budget.

### Common Errors

- Recording depreciation or long-term debt in governmental funds.
- Treating bond proceeds as revenue.
- Recognizing the full compensated absences or net pension liability in the fund statements instead of only the matured or due-and-payable amount.
- Confusing **deferred inflows** (not yet available) with **unearned revenue** (cash received before eligibility).
- Treating encumbrances as expenditures or liabilities.
- Recognizing debt interest as an expenditure when accrued instead of when due.
- Omitting the availability period disclosure.
- Failing to reconcile fund statements to government-wide statements.

**Conclusion**

Modified accrual and the current financial resources measurement focus support the accountability of governmental funds: how much spendable resource came in, how it was spent, and what remains for the next period, in a form that matches the legally adopted budget. The government-wide statements complement this view with the total cost of services and the full set of long-term assets and obligations. Mastery requires fluency in both frameworks and in the reconciling items between them, along with recognition of the judgment areas where misstatement and manipulation are most likely.

**Related Topics**

- Full accrual and economic resources reporting in proprietary and fiduciary funds
- GASB Statement No. 34 financial reporting model and the Annual Comprehensive Financial Report (ACFR) structure
- Nonexchange transaction classes under GASB Statement No. 33
- Fund balance classification under GASB Statement No. 54
- Budgetary accounting and encumbrance accounting
- Lease and SBITA accounting under GASB Statements No. 87 and 96
- Pension and OPEB reporting under GASB Statements No. 68 and 75
- Single Audit requirements and the Uniform Guidance for federal awards
- Fraud risk assessment and analytics in governmental audits
- Financial condition analysis of governments (liquidity, solvency, and fiscal stress indicators)