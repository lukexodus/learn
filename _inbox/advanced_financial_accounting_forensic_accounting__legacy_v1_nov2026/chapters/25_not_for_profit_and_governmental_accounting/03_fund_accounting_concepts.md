## Fund Accounting Concepts


### Overview and Authoritative Framework

A **fund** is a fiscal and accounting entity with a self-balancing set of accounts. It records cash and other resources, the related liabilities and residual balances, and the changes in them. Resources are segregated for specific activities or objectives under laws, regulations, donor or grantor restrictions, or other limitations. Fund accounting is the default system for U.S. state and local governments. Private not-for-profit entities (NFPs) use it voluntarily, mainly for internal control and compliance tracking.

Fund accounting answers a different question from for-profit accounting. A business asks "Did the entity earn a profit?" A fund-based entity asks "Were resources used for the purposes and within the limits for which they were provided?"

Under GASB Codification Section 1100, the accounting system must do two things:

1. Present the funds and activities fairly under generally accepted accounting principles (GAAP).
2. Demonstrate compliance with finance-related legal and contractual provisions.

**Key Points**

- **Self-balancing:** Each fund has its own balanced equation. Debits equal credits within every fund.
- **Minimum-number principle:** Governments should maintain only the funds required by law and sound financial administration, because unnecessary funds add complexity and inflexibility.
- **Fund type versus restriction:** A fund type describes the *nature of the activity* (for example, general operations or capital construction). A restriction describes *who limited the resources* (for example, a grantor or a bond covenant).
- **Verification note:** Standards, effective dates, and thresholds change. Confirm against the current GASB Codification, FASB Accounting Standards Codification (ASC), and applicable state law. Statement numbers and section references should be checked against the current edition.

#### Authoritative Sources by Entity Type

| Entity | Standard Setter | Principal Guidance | Role of Funds |
| --- | --- | --- | --- |
| State and local governments | GASB | GASB Codification; Statements 34, 54, 84, 33 | Required fund financial statements, alongside government-wide statements |
| Public colleges and universities | GASB | Statements 34 and 35 (as amended) | Commonly reported as special-purpose governments engaged in business-type activities, using enterprise-fund-style statements |
| Private NFPs | FASB | ASC 958 | Reported by net asset class; fund accounting is optional and used internally |
| Health care NFPs | FASB | ASC 954 with ASC 958 | Fund reporting optional |
| Federal government | FASAB | Statements of Federal Financial Accounting Standards (SFFAS) | Budgetary fund types (general, special, revolving, trust, deposit) [verify against current federal guidance] |

#### Key Standards and Their Effects

| Standard | Principal Contribution |
| --- | --- |
| NCGA Statement 1 (as incorporated in the GASB Codification) | Defined the fund, the fund-type taxonomy, and the minimum-number principle |
| GASB Statement 34 | Created the dual-perspective model (government-wide plus fund statements), required Management's Discussion and Analysis (MD&A), introduced major fund reporting, required budgetary comparison as Required Supplementary Information (RSI) |
| GASB Statement 33 | Set recognition rules for nonexchange transactions (derived taxes, imposed nonexchange revenues, government-mandated and voluntary nonexchange transactions) |
| GASB Statement 54 | Defined five fund balance classes and clarified governmental fund type definitions |
| GASB Statement 84 | Set criteria for fiduciary activities and created custodial funds |
| GASB Statements 63 and 65 | Introduced deferred outflows and deferred inflows of resources |
| GASB Statements 87 and 96 | Leases and subscription-based information technology arrangements |
| GASB Statement 101 | Revised compensated absences recognition |
| GASB Statement 103 | Financial reporting model improvements (MD&A, unusual or infrequent items, proprietary fund operating and nonoperating categories, budgetary comparison information); effective for fiscal years beginning after June 15, 2025 [confirm scope and effective dates] |
| GASB Statements 14, 39, 61, 80, 90 | Define the reporting entity, including blended and discretely presented component units |

### Core Concepts

#### The Fund Accounting Equations

For governmental funds, the balance sheet equation is:

$$A + DO = L + DI + FB$$

where $A$ is assets, $DO$ is deferred outflows of resources, $L$ is liabilities, $DI$ is deferred inflows of resources, and $FB$ is fund balance. For proprietary and fiduciary funds, and for government-wide statements, fund balance is replaced by net position:

$$A + DO = L + DI + NP$$

#### Fund Accounting Versus Entity (Business) Accounting

| Dimension | Business Accounting | Fund Accounting |
| --- | --- | --- |
| Primary objective | Measure profit and return to owners | Demonstrate stewardship and legal compliance |
| Unit of accounting | One entity | Multiple self-balancing funds within one reporting entity |
| Residual equity | Owners' equity | Fund balance or net position (no owners) |
| Budget | Management planning tool | Legally binding spending authority for many governmental funds |
| Capital assets in operating funds | Capitalized and depreciated | Governmental funds expense capital outlay when acquired; capital assets are reported only in government-wide and proprietary statements |
| Revenue recognition | Revenue recognition standards (ASC 606) | Nonexchange and exchange guidance; availability test in governmental funds |
| Internal transactions | Eliminated in consolidation | Classified (loans, services, transfers, reimbursements) and eliminated or reclassified in government-wide statements |

#### Dimensions of Classification

A single transaction is coded along several independent dimensions. Confusing them is a frequent source of misclassification.

| Dimension | Question Answered | Examples |
| --- | --- | --- |
| Fund | Which self-balancing entity holds the resources? | General Fund, Water Enterprise Fund |
| Organization or department | Who is responsible? | Police Department |
| Function or program | What was the purpose? | Public safety, parks and recreation |
| Object or natural classification | What was bought or earned? | Salaries, supplies, property tax |
| Project or grant | Which specific award or capital project? | Bridge Replacement Project, a federal grant number |

**Historical note:** Before GASB Statement 34, governments used *account groups* (a General Fixed Assets Account Group and a General Long-Term Debt Account Group) to track capital assets and long-term debt outside the funds. Account groups were eliminated. Capital assets and long-term debt now appear in government-wide statements and proprietary fund statements.

### Fund Taxonomy

The three fund categories are governmental, proprietary, and fiduciary.

```mermaid
flowchart TD
    A["Reporting Entity<br/>(Primary Government)"] --> B["Governmental Funds<br/>(modified accrual)"]
    A --> C["Proprietary Funds<br/>(full accrual)"]
    A --> D["Fiduciary Funds<br/>(full accrual)"]
    B --> B1["General Fund"]
    B --> B2["Special Revenue"]
    B --> B3["Capital Projects"]
    B --> B4["Debt Service"]
    B --> B5["Permanent"]
    C --> C1["Enterprise"]
    C --> C2["Internal Service"]
    D --> D1["Pension and Other<br/>Employee Benefit Trust"]
    D --> D2["Investment Trust"]
    D --> D3["Private-Purpose Trust"]
    D --> D4["Custodial"]
```

#### Governmental Funds

| Fund Type | Purpose (GASB Statement 54) | Typical Examples |
| --- | --- | --- |
| **General Fund** | Accounts for all financial resources not accounted for in another fund; always a major fund | Property and sales taxes funding police, administration, public works |
| **Special Revenue** | Accounts for proceeds of specific revenue sources that are restricted or committed to specified purposes other than debt service or capital projects; those sources should be a substantial portion of the fund's inflows | Gas tax fund, grant programs, hotel-tax tourism fund, 911 surcharge fund |
| **Capital Projects** | Accounts for resources restricted, committed, or assigned for capital outlays (acquisition or construction of capital facilities and assets) | Bond-financed road, school, or building construction |
| **Debt Service** | Accounts for resources restricted, committed, or assigned for principal and interest; required when legally mandated or when resources accumulate for payments maturing in future years | General obligation bond sinking fund |
| **Permanent** | Reports resources legally restricted so that only earnings, not principal, may be spent for purposes supporting the government's programs | Cemetery perpetual care fund; donated endowment for a public library |

#### Proprietary Funds

| Fund Type | Use | Criteria |
| --- | --- | --- |
| **Enterprise** | Activities financed by fees charged to external users | Required if any of these hold: debt is backed solely by fees and charges; a legal requirement to recover costs through fees; a policy decision to recover costs through fees |
| **Internal Service** | Activities providing goods or services to other departments or governments on a cost-reimbursement basis | Use is generally limited to cases where the primary government is the predominant participant |

Examples include water and sewer utilities, airports, transit systems, and parking (enterprise), and fleet management, central printing, and self-insurance (internal service). Proprietary funds use a statement of net position, a statement of revenues, expenses, and changes in fund net position, and a statement of cash flows (direct method). The cash flow statement has four categories: operating, noncapital financing, capital and related financing, and investing.

#### Fiduciary Funds (GASB Statement 84)

Fiduciary activities are those where the government controls assets that are held for individuals, organizations, or other governments, and the assets are not for the government's own programs. They are excluded from government-wide statements and reported in a statement of fiduciary net position and a statement of changes in fiduciary net position.

| Fiduciary Fund | Description |
| --- | --- |
| Pension (and other employee benefit) trust | Holds assets for retirement and other employee benefit plans |
| Investment trust | Holds the external portion of investment pools |
| Private-purpose trust | Holds assets for the benefit of individuals, private organizations, or other governments under a trust |
| Custodial | Residual fiduciary activities not held in a trust, such as taxes collected for other governments, student activity funds, or deposits held for others |

#### Major Fund Determination

Governmental and enterprise funds are reported in separate columns when they are *major*. Internal service funds and fiduciary funds are not subject to this test. The General Fund is always major. Any other fund may also be reported as major if management considers it particularly important.

A fund is major when **one element** passes both tests:

$$\frac{\text{Fund Element}}{\text{Element Total for Fund Category}} \geq 10\% \quad \text{and} \quad \frac{\text{Same Fund Element}}{\text{Element Total for Governmental and Enterprise Funds Combined}} \geq 5\%$$

The elements are total assets plus deferred outflows, total liabilities plus deferred inflows, total revenues, and total expenditures or expenses. The same element must satisfy both thresholds.

**Example**

Governmental funds have total revenues of 20,000. Enterprise funds have total revenues of 8,000. The combined total is 28,000. All figures are in thousands of dollars, and only the revenue element is tested here. Real determinations test all four elements.

| Fund | Category | Revenues | % of Category (10% test) | % of Combined (5% test) | Revenue Element |
| --- | --- | --- | --- | --- | --- |
| Fund A | Special revenue | 2,100 | 10.5% | 7.5% | Major |
| Fund B | Special revenue | 1,900 | 9.5% | 6.8% | Fails the 10% test |
| Fund C | Enterprise (airport) | 700 | 8.75% | 2.5% | Fails both tests |
| Fund D | Enterprise (water) | 5,600 | 70.0% | 20.0% | Major |

Fund B and Fund C could still be major on another element or by management's discretion. Nonmajor funds are combined into a single "other" column, with combining statements available in supplementary information.

### Measurement Focus and Basis of Accounting

The **measurement focus** states *what* is measured. The **basis of accounting** states *when* transactions are recognized.

| Reporting Context | Measurement Focus | Basis of Accounting |
| --- | --- | --- |
| Government-wide statements | Economic resources | Full accrual |
| Proprietary funds | Economic resources | Full accrual |
| Fiduciary funds | Economic resources | Full accrual |
| Governmental funds | Current financial resources | Modified accrual |

#### Modified Accrual Rules

**Revenues** are recognized when they are both *measurable* and *available*. Available means collectible within the current period or soon enough afterward to pay current-period liabilities. Many governments use 60 days as their availability period, though this is a policy that must be disclosed and applied consistently. Revenue that is earned but not available is reported as a **deferred inflow of resources (unavailable revenue)**. Resources received before eligibility requirements are met are reported as an **unearned revenue liability**.

**Expenditures** are generally recognized when the fund liability is incurred. The main exceptions are:

- Unmatured principal and interest on long-term debt are recognized when due.
- Compensated absences, claims and judgments, pensions, and similar long-term obligations are recognized only to the extent they are payable from currently available resources.

**Other financing sources and uses** are items that change fund balance but are not revenues or expenditures. Examples are bond proceeds, premiums, transfers, lease inception, and proceeds from the sale of capital assets.

**Example**

Sales tax for December totaling 320 (in thousands) is remitted by the state on February 14. The government's fiscal year ends December 31 and its availability period is 60 days. February 14 is about 45 days after year end, so the amount is *available* and is recognized as revenue in the current fiscal year in the governmental funds.

#### Common Transactions Under Both Bases

| Transaction | Governmental Fund (Modified Accrual) | Government-Wide or Proprietary (Full Accrual) |
| --- | --- | --- |
| Capital asset purchase | Capital outlay expenditure | Capitalized, then depreciated |
| Bond issuance | Other financing source (par plus premium) | Liability; premium amortized |
| Principal payment | Debt service expenditure | Reduces the liability |
| Interest | Expenditure when due; unmatured interest not accrued | Expense as incurred, accrued at year end |
| Property tax levy | Revenue to the extent available; remainder is a deferred inflow | Revenue in the period the levy is intended to finance, net of estimated uncollectible amounts |
| Cost-reimbursement grant | Revenue when eligible costs are incurred and the amount is available | Revenue when eligibility requirements are met |
| Compensated absences | Expenditure only for amounts due and payable from available resources | Liability recognized as employees earn leave, under GASB Statement 101 criteria |
| Pensions and other postemployment benefits | Expenditure for amounts contributed or currently due | Net liability, deferred outflows and inflows, and expense |
| Inventories and prepaids | Purchases or consumption method | Asset, expensed as consumed |
| Lessee leases (GASB Statement 87) | Expenditure and other financing source at lease inception for the liability; payments are debt-service-type expenditures | Right-of-use asset and lease liability; amortization and interest |

**Key Points**

- **Governmental fund revenue is not accrual revenue.** Revenue can differ from the government-wide measure because of the availability test.
- **Grant recognition:** GASB Statement 33 distinguishes *eligibility requirements* (which must be met before revenue is recognized) from *purpose restrictions* and *time requirements*. A cost-reimbursement grant typically has an eligibility requirement to incur allowable costs.
- **Recognition versus restriction:** A purpose restriction affects fund balance classification (restricted), not whether revenue is recognized.

### Fund Balance and Net Position

#### Fund Balance Classes (GASB Statement 54)

Governmental fund balance is classified by the strength of the constraints on spending.

| Class | Definition | Authority | Examples |
| --- | --- | --- | --- |
| **Nonspendable** | Not in spendable form, or legally or contractually required to be maintained intact | Nature of the asset or legal terms | Inventory, prepaid items, permanent fund principal, long-term receivables |
| **Restricted** | Externally imposed by creditors, grantors, contributors, laws or regulations of other governments, or imposed by law through constitutional provisions or enabling legislation | External party or law | Unspent bond proceeds, grant funds, debt service reserves |
| **Committed** | Constrained by formal action of the government's highest level of decision-making authority; the same action is needed to modify or remove it | Ordinance or resolution adopted by the governing body, no later than year end | Council-adopted stabilization reserve |
| **Assigned** | Intended for a specific purpose, but not restricted or committed | Governing body or an official it delegates | Appropriation of existing fund balance to the next year's budget |
| **Unassigned** | Residual of the General Fund that is not otherwise classified | None | General Fund unrestricted reserves |

Several rules apply to these classes:

- The General Fund is the only fund that reports a positive unassigned balance. Other governmental funds report assigned as their residual positive balance. A deficit in another fund is reported as negative unassigned.
- When both restricted and unrestricted resources are available for an expenditure, a government is generally considered to spend restricted amounts first, unless its policy states otherwise. When multiple unrestricted classes are available, the order is generally committed, then assigned, then unassigned.
- Stabilization arrangements and minimum fund balance policies are disclosed in the notes.

#### Net Position Components

Net position in government-wide, proprietary, and fiduciary statements has three components in government-wide and proprietary reporting:

$$\text{Net Investment in Capital Assets} = \text{Capital Assets, Net} - \text{Related Debt (and adjust for related deferred flows)}$$

| Component | Description |
| --- | --- |
| Net investment in capital assets | Capital assets less accumulated depreciation, less debt attributable to acquiring them |
| Restricted | Constraints imposed externally or by law |
| Unrestricted | All remaining net position |

#### Fund Balance Adequacy Measures

These ratios are not GAAP requirements but are widely used by analysts, rating agencies, and auditors:

$$\text{Unrestricted Fund Balance Ratio} = \frac{\text{Committed} + \text{Assigned} + \text{Unassigned}}{\text{General Fund Expenditures} + \text{Transfers Out}}$$



$$\text{Months of Reserves} = \text{Ratio} \times 12$$

The Government Finance Officers Association (GFOA) recommends, as a best practice, that governments maintain unrestricted budgetary fund balance of no less than two months of regular general fund operating revenues or expenditures. Appropriate levels depend on each government's revenue volatility and risk profile.

### Interfund Activity

Interfund activity falls into four categories. Each is presented differently.

| Category | Nature | Presentation in Fund Statements |
| --- | --- | --- |
| **Interfund loans** | Reciprocal; repayment expected | Due to and due from other funds (noncurrent loans are advances) |
| **Interfund services provided and used** | Reciprocal; sales and purchases at approximate fair value | Revenue in the providing fund; expenditure or expense in the using fund |
| **Interfund transfers** | Nonreciprocal; flow of assets without equivalent return | Other financing sources and uses in governmental funds; reported after nonoperating items in proprietary funds |
| **Interfund reimbursements** | Nonreciprocal; repayment of an expenditure made from the wrong fund | Not reported as revenue or expense of the reimbursed fund; recorded as an expenditure in the fund that should bear the cost |

```mermaid
flowchart TD
    A["Interfund activity"] --> B{"Reciprocal?<br/>(value exchanged both ways)"}
    B -->|Yes| C{"Repayment expected?"}
    C -->|Yes| D["Interfund loan<br/>Due to / due from"]
    C -->|No| E["Interfund services provided and used<br/>Revenue and expenditure or expense"]
    B -->|No| F{"Reimbursement of an expenditure<br/>properly made from another fund?"}
    F -->|Yes| G["Interfund reimbursement<br/>Recorded as expenditure in the fund that bears the cost"]
    F -->|No| H["Interfund transfer<br/>Other financing source or use"]
```

**Example**

| Scenario | Fund | Debit | Credit |
| --- | --- | --- | --- |
| **Transfer** of 200 (thousands) from the General Fund to the Debt Service Fund | General Fund: Transfers out | 200 |  |
|  | General Fund: Cash |  | 200 |
|  | Debt Service Fund: Cash | 200 |  |
|  | Debt Service Fund: Transfers in |  | 200 |
| **Loan** of 100 from the General Fund to the Water Fund | General Fund: Due from Water Fund | 100 |  |
|  | General Fund: Cash |  | 100 |
|  | Water Fund: Cash | 100 |  |
|  | Water Fund: Due to General Fund |  | 100 |
| **Services:** Fleet Fund charges the General Fund 90 | General Fund: Expenditures, public works | 90 |  |
|  | General Fund: Due to Fleet Fund |  | 90 |
|  | Fleet Fund: Due from General Fund | 90 |  |
|  | Fleet Fund: Charges for services (operating revenue) |  | 90 |
| **Reimbursement:** General Fund paid 30 on behalf of a special revenue fund | Special revenue fund: Expenditures | 30 |  |
|  | Special revenue fund: Due to General Fund |  | 30 |
|  | General Fund: Due from special revenue fund | 30 |  |
|  | General Fund: Expenditures (reduction) |  | 30 |

**Government-wide treatment:** Internal balances and transfers within governmental activities, or within business-type activities, are eliminated. Balances and transfers between governmental and business-type activities are presented as internal balances and transfers, and they offset each other in the total column. Internal service fund activity is generally eliminated, and any residual is allocated to the participating functions.

### Budgetary Accounting and Control

Most governments adopt a legally enforceable annual budget for the General Fund and many special revenue funds. Spending beyond appropriations may be unlawful, so budgetary accounts are often recorded in the ledger.

#### Budgetary Entries

| Event | Debit | Credit |
| --- | --- | --- |
| Budget adopted | Estimated revenues | Appropriations |
|  |  | Estimated other financing uses |
|  |  | Budgetary fund balance (the balancing amount, if revenues exceed appropriations and uses) |
| Purchase order or contract issued (encumbrance) | Encumbrances | Budgetary fund balance reserved for encumbrances |
| Goods received, encumbrance relieved | Budgetary fund balance reserved for encumbrances | Encumbrances |
| Goods received, expenditure recorded at actual cost | Expenditures | Vouchers payable |
| Year-end closing | Appropriations; Budgetary fund balance | Estimated revenues; Encumbrances |

**Example**

A police department orders vehicles with an estimated cost of $150,000. The vehicles are delivered at an actual cost of $148,000.

| Step | Account | Debit | Credit |
| --- | --- | --- | --- |
| Order placed | Encumbrances | $150,000 |  |
|  | Budgetary fund balance reserved for encumbrances |  | $150,000 |
| Delivery | Budgetary fund balance reserved for encumbrances | $150,000 |  |
|  | Encumbrances |  | $150,000 |
| Delivery (expenditure) | Expenditures, capital outlay | $148,000 |  |
|  | Vouchers payable |  | $148,000 |

Encumbrances outstanding at year end are not GAAP expenditures or liabilities. They are disclosed as commitments. In the fund balance classification, an outstanding encumbrance is included in restricted or committed fund balance if it meets those definitions. Otherwise, it is assigned (in the General Fund).

#### Budgetary Comparison

Governments present a **budgetary comparison schedule** for the General Fund and each major special revenue fund that has a legally adopted annual budget. It shows original budget, final budget, and actual amounts (on the budgetary basis), with variances, as RSI. GASB Statement 103 modifies the budgetary information required [confirm current requirements].

Differences between the budgetary basis and GAAP fall into four categories:

| Difference | Description | Example |
| --- | --- | --- |
| Basis | Budget uses a different basis of accounting | Cash-basis budget versus modified accrual statements |
| Timing | Budget period differs from the fiscal year | Multiyear project budgets |
| Perspective | Budget structure differs from fund structure | Budget organized by department while GAAP reports by fund |
| Entity | Budgeted entity differs from the reporting entity | Budget excludes certain component units |

### Fund Accounting in Not-for-Profit Entities

#### External Reporting Versus Internal Fund Accounting

External GAAP reporting for private NFPs under ASC 958 classifies net assets into two classes. **Net assets without donor restrictions** are not limited by donor-imposed stipulations. **Net assets with donor restrictions** are limited by donors as to purpose, time, or perpetual holding. U.S. GAAP does not require NFPs to present fund-level statements. Many NFPs still keep a fund ledger because donors, grantors, and boards expect resource-level accountability.

**Traditional fund groups** (common for colleges and universities historically, and still used internally):

| Traditional Fund Group | Typical Content | Usual Net Asset Class |
| --- | --- | --- |
| Operating (current unrestricted) | General operations | Without donor restrictions |
| Board-designated | Board-set reserves, quasi-endowments | Without donor restrictions |
| Current restricted | Gifts and grants for specific purposes | With donor restrictions |
| Plant | Land, buildings, equipment, related debt | Without donor restrictions (net investment in plant) or with donor restrictions until assets are placed in service |
| Endowment (true) | Donor-restricted principal | With donor restrictions |
| Annuity and life income | Split-interest agreements | Liabilities and, for the NFP's residual interest, with donor restrictions |
| Agency | Assets held for others | Liability, not net assets |

The mapping above shows typical outcomes. Actual classification depends on gift terms and facts.

#### Chart of Accounts Design for Fund Tracking

| Segment | Purpose | Illustrative Code |
| --- | --- | --- |
| Fund | Self-balancing entity | 100 General Operating |
| Restriction attribute | Maps each fund to a net asset class | WO (without), WR (with) |
| Program or function | Program, management and general, fundraising | PRG-10 |
| Natural account | Salaries, supplies, occupancy | 6100 |
| Project or grant | Award or project tracking | G-2026-07 |

**Example**

A fund ledger for a hypothetical NFP at year end (amounts in thousands of dollars):

| Fund | Balance | Net Asset Class |
| --- | --- | --- |
| General operating | 1,200 | Without donor restrictions |
| Board-designated reserve | 500 | Without donor restrictions |
| Plant (net investment in property) | 600 | Without donor restrictions |
| Restricted program fund | 350 | With donor restrictions |
| Donor-restricted endowment | 800 | With donor restrictions |
| **Total net assets** | **3,450** |  |

Net assets without donor restrictions: $1{,}200 + 500 + 600 = 2{,}300$. Net assets with donor restrictions: $350 + 800 = 1{,}150$. Total: $2{,}300 + 1{,}150 = 3{,}450$.

### Converting Fund Statements to Government-Wide Statements

Governmental funds report on the current financial resources focus, and government-wide statements report on the economic resources focus. The reconciliations required by GASB Statement 34 explain the differences. They reconcile fund balance to net position and the change in fund balances to the change in net position.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" aria-labelledby="fs_title">
<title id="fs_title">Governmental Fund Statements to Government-Wide Statements (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Governmental Fund Statements to Government-Wide Statements (svg_diagram)</text>
<rect x="20" y="60" width="230" height="170" rx="8" fill="#e8f1fb" stroke="#2b5c9e" stroke-width="2" />
<text x="135" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Governmental Funds</text>
<text x="32" y="118" font-family="Arial, sans-serif" font-size="12" fill="#111111">Current financial resources focus</text>
<text x="32" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">Modified accrual basis</text>
<text x="32" y="166" font-family="Arial, sans-serif" font-size="12" fill="#111111">Reports fund balance</text>
<text x="32" y="190" font-family="Arial, sans-serif" font-size="12" fill="#111111">Capital outlay = expenditure</text>
<text x="32" y="214" font-family="Arial, sans-serif" font-size="12" fill="#111111">Debt proceeds = financing source</text>
<rect x="275" y="60" width="230" height="170" rx="8" fill="#fdf1e3" stroke="#b8691b" stroke-width="2" />
<text x="390" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Reconciling Adjustments</text>
<text x="287" y="118" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ Capitalize capital outlay</text>
<text x="287" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Depreciation expense</text>
<text x="287" y="166" font-family="Arial, sans-serif" font-size="12" fill="#111111">+/- Long-term debt effects</text>
<text x="287" y="190" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ Unavailable revenue recognized</text>
<text x="287" y="214" font-family="Arial, sans-serif" font-size="12" fill="#111111">+/- Accrued interest and leave</text>
<rect x="530" y="60" width="230" height="170" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="645" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Governmental Activities</text>
<text x="542" y="118" font-family="Arial, sans-serif" font-size="12" fill="#111111">Economic resources focus</text>
<text x="542" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">Full accrual basis</text>
<text x="542" y="166" font-family="Arial, sans-serif" font-size="12" fill="#111111">Reports net position</text>
<text x="542" y="190" font-family="Arial, sans-serif" font-size="12" fill="#111111">Capital assets and debt reported</text>
<text x="542" y="214" font-family="Arial, sans-serif" font-size="12" fill="#111111">Depreciation is an expense</text>
<line x1="252" y1="145" x2="273" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#fs_arrow)" />
<line x1="507" y1="145" x2="528" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#fs_arrow)" />
<rect x="20" y="255" width="740" height="85" rx="8" fill="#f4f4f4" stroke="#666666" stroke-width="1.5" />
<text x="32" y="280" font-family="Arial, sans-serif" font-size="12" fill="#111111">Proprietary funds already use economic resources and full accrual: reported as business-type activities.</text>
<text x="32" y="302" font-family="Arial, sans-serif" font-size="12" fill="#111111">Internal service funds are generally combined with governmental activities after eliminations.</text>
<text x="32" y="324" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fiduciary funds are excluded from government-wide statements and reported in separate fiduciary statements.</text>
<text x="390" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Two reconciliations connect the models: fund balance to net position, and change in fund balances to change in net position.</text>
</svg>

### Integrated Worked Example

**Example**

*City of Brookfield* is a hypothetical city with a December 31 year end. All amounts are in thousands of dollars unless otherwise stated. All figures are fictional.

**Transactions during the year**

1. **Budget adoption (General Fund):** Estimated revenues 9,000; appropriations 8,700; estimated transfers out 200.
2. **Property tax levy:** 6,000 levied, with 60 estimated uncollectible. Of the 5,940 expected to be collected, 5,700 was collected during the year and 150 will be collected within the 60-day availability period. The remaining 90 is not expected to be collected within the availability period.
3. **Other General Fund revenue:** Sales taxes 1,900; intergovernmental 600; charges for services 700.
4. **General Fund expenditures:** General government 1,500; public safety 4,200; public works 1,900; parks and recreation 700.
5. **Bond issuance (Capital Projects Fund):** Par 3,000 plus premium 60.
6. **Construction (Capital Projects Fund):** 1,800 of capital outlay.
7. **Transfer:** 200 from the General Fund to the Debt Service Fund.
8. **Debt service on previously issued bonds:** Principal 120; interest 80.
9. **Housing Grants Fund (special revenue):** Cost-reimbursement federal grant revenue of 400 recognized as 400 of allowable costs are incurred.

#### Journal Entries (Fund Level)

| # | Fund | Account | Debit | Credit |
| --- | --- | --- | --- | --- |
| 1 | General | Estimated revenues | 9,000 |  |
|  |  | Appropriations |  | 8,700 |
|  |  | Estimated other financing uses |  | 200 |
|  |  | Budgetary fund balance |  | 100 |
| 2 | General | Property taxes receivable | 6,000 |  |
|  |  | Allowance for uncollectible property taxes |  | 60 |
|  |  | Revenues, property taxes |  | 5,850 |
|  |  | Deferred inflows, unavailable property tax revenue |  | 90 |
| 2a | General | Cash | 5,700 |  |
|  |  | Property taxes receivable |  | 5,700 |
| 5 | Capital Projects | Cash | 3,060 |  |
|  |  | Other financing source, bond proceeds |  | 3,000 |
|  |  | Other financing source, premium on bonds |  | 60 |
| 6 | Capital Projects | Expenditures, capital outlay | 1,800 |  |
|  |  | Cash |  | 1,800 |
| 7 | General | Transfers out | 200 |  |
|  |  | Cash |  | 200 |
| 7 | Debt Service | Cash | 200 |  |
|  |  | Transfers in |  | 200 |
| 8 | Debt Service | Expenditures, principal | 120 |  |
|  |  | Expenditures, interest | 80 |  |
|  |  | Cash |  | 200 |

Revenue check for entry 2: $60 + 5{,}850 + 90 = 6{,}000$. Revenue recognized is the 5,700 collected plus the 150 available, which equals 5,850.

#### Statement of Revenues, Expenditures, and Changes in Fund Balances

|  | General | Capital Projects | Debt Service | Housing Grants | Total |
| --- | --- | --- | --- | --- | --- |
| **Revenues** |  |  |  |  |  |
| Property taxes | 5,850 | — | — | — | 5,850 |
| Sales taxes | 1,900 | — | — | — | 1,900 |
| Intergovernmental | 600 | — | — | 400 | 1,000 |
| Charges for services | 700 | — | — | — | 700 |
| **Total revenues** | **9,050** | **—** | **—** | **400** | **9,450** |
| **Expenditures** |  |  |  |  |  |
| Current operations | 8,300 | — | — | 400 | 8,700 |
| Capital outlay | — | 1,800 | — | — | 1,800 |
| Debt service, principal | — | — | 120 | — | 120 |
| Debt service, interest | — | — | 80 | — | 80 |
| **Total expenditures** | **8,300** | **1,800** | **200** | **400** | **10,700** |
| **Excess (deficiency) of revenues over expenditures** | **750** | **(1,800)** | **(200)** | **—** | **(1,250)** |
| **Other financing sources (uses)** |  |  |  |  |  |
| Bond proceeds | — | 3,000 | — | — | 3,000 |
| Premium on bonds | — | 60 | — | — | 60 |
| Transfers in | — | — | 200 | — | 200 |
| Transfers out | (200) | — | — | — | (200) |
| **Total other financing sources (uses)** | **(200)** | **3,060** | **200** | **—** | **3,060** |
| **Net change in fund balances** | **550** | **1,260** | **—** | **—** | **1,810** |
| Fund balances, beginning | 2,000 | — | 50 | — | 2,050 |
| **Fund balances, ending** | **2,550** | **1,260** | **50** | **—** | **3,860** |

#### General Fund Budgetary Comparison

|  | Budget | Actual | Variance (Favorable) |
| --- | --- | --- | --- |
| Revenues | 9,000 | 9,050 | 50 |
| Expenditures | 8,700 | 8,300 | 400 |
| Transfers out | 200 | 200 | — |
| **Net change in fund balance** | **100** | **550** | **450** |

#### General Fund Ending Balance by Class

| Class | Amount | Basis |
| --- | --- | --- |
| Nonspendable | 100 | Prepaid items |
| Committed | 400 | Stabilization reserve adopted by council ordinance |
| Assigned | 250 | Appropriated for next year's budget |
| Unassigned | 1,800 | Residual |
| **Total** | **2,550** |  |

Capital Projects Fund ending balance of 1,260 is restricted to capital projects. Debt Service Fund ending balance of 50 is restricted for debt service.

#### Reconciliation to Government-Wide Statements

The reconciliation below assumes no beginning balances for the unavailable revenue, accrued interest, or compensated absences items.

| Item | Amount |
| --- | --- |
| Net change in fund balances, total governmental funds | 1,810 |
| Add: capital outlay capitalized as capital assets | 1,800 |
| Less: depreciation expense | (700) |
| Less: bond proceeds, par and premium, reported as financing sources in the funds (reported as liabilities in government-wide statements) | (3,060) |
| Add: principal repaid (reduces the liability; an expenditure in the funds) | 120 |
| Add: amortization of bond premium (reduces interest expense) | 6 |
| Less: increase in accrued interest payable | (15) |
| Add: unavailable property tax revenue recognized under full accrual | 90 |
| Less: increase in compensated absences liability | (40) |
| **Change in net position, governmental activities** | **11** |

#### Government-Wide Conversion Entries (Worksheet)

| Reference | Account | Debit | Credit |
| --- | --- | --- | --- |
| a | Capital assets | 1,800 |  |
|  | Capital outlay expenditure (eliminated) |  | 1,800 |
| b | Depreciation expense | 700 |  |
|  | Accumulated depreciation |  | 700 |
| c | Bond proceeds (financing source, eliminated) | 3,060 |  |
|  | Bonds payable |  | 3,000 |
|  | Premium on bonds payable |  | 60 |
| d | Bonds payable | 120 |  |
|  | Debt principal expenditure (eliminated) |  | 120 |
| e | Premium on bonds payable | 6 |  |
|  | Interest expense |  | 6 |
| f | Interest expense | 15 |  |
|  | Accrued interest payable |  | 15 |
| g | Deferred inflows, unavailable revenue | 90 |  |
|  | Property tax revenue |  | 90 |
| h | Expense, compensated absences | 40 |  |
|  | Compensated absences liability |  | 40 |

**Output**

- Total governmental fund balances rose from 2,050 to 3,860, an increase of 1,810.
- Under full accrual, the net position of governmental activities rose by only 11. The gap is driven mainly by bond proceeds that created a liability (a financing source in funds, but not revenue under accrual) and by depreciation.
- Unrestricted fund balance ratio (General Fund): $\frac{400 + 250 + 1{,}800}{8{,}300 + 200} = \frac{2{,}450}{8{,}500} \approx 28.8\%$, or about 3.5 months of expenditures and transfers out.
- Using unassigned balance alone: $\frac{1{,}800}{8{,}500} \approx 21.2\%$, or about 2.5 months.
- The transfer out of 200 from the General Fund equals the transfer in of 200 to the Debt Service Fund, so transfers net to zero across the reporting entity.

### Forensic Accounting Perspectives

Funds create both protection and opportunity. Restrictions protect donors and taxpayers, but multiple funds also enable concealment through interfund activity, misclassification, and pooled cash.

| Risk | Typical Scheme or Error | Forensic Test |
| --- | --- | --- |
| Interfund borrowing without authority | Restricted or enterprise fund cash used to cover General Fund deficits, with loans never repaid | Aging of due-to and due-from balances; compare to authorizing ordinances; check whether loans carry repayment terms |
| Unmatched transfers | Transfers recorded on one side only, or classified as revenue or expense instead of transfers | Prove that transfers in equal transfers out within the reporting entity; reconcile due-to and due-from balances by fund pair |
| Pooled cash deficits | Negative cash in a fund masks the use of another fund's resources | Review the pooled cash allocation by fund; flag negative fund-level cash; test interest allocation |
| Restricted fund diversion | Gas tax, grant, bond, or donor-restricted resources spent for unauthorized purposes | Trace restricted expenditures to allowable-cost criteria; compare restricted cash and investments to restricted fund balance |
| Enterprise fund overcharges | Transfers or payments-in-lieu-of-taxes from utilities to the General Fund exceed justified levels, or violate bond covenants | Compare transfers to cost-allocation studies and bond covenant limits |
| Revenue timing manipulation | Changing the availability period or accruing revenue that is not available to boost fund balance | Compare availability-period policy across years; test subsequent receipts for accrued revenue |
| Budget and encumbrance manipulation | Amending the budget after overspending; backdating or splitting purchase orders to avoid approval thresholds | Compare budget amendment dates to the spending they cover; test purchase order dates against invoices; analyze purchases just below thresholds |
| Fund balance classification games | Reclassifying amounts among assigned, committed, and unassigned to meet policy ratios | Inspect council action supporting each commitment; compare the classification trend to policy minimums |
| Off-book or unreported funds | Bank accounts or "special" funds outside the general ledger and oversight | Bank account confirmations to all institutions; compare confirmed accounts to the general ledger; review tax identification numbers and signatory lists |
| Custodial fund theft | Embezzlement from collections held for others, such as student activity or tax collection accounts | Compare collections to deposits and to remittances; independent counts; confirm balances with the parties owed |
| Grant noncompliance | Charging unallowable costs; supplanting; failing to return unused conditional funds | Test charges against allowable-cost rules (for federal awards, 2 CFR 200 Uniform Guidance); review refundable and unearned revenue aging |
| Improper manual entries | Late journal entries (including "period 13" entries) to restricted funds | Review entries after period close; test user access by fund; trace to supporting documents |

**Key Points**

- **Coverage test:** A coverage ratio below 1.0 suggests restricted resources may have been spent for other purposes. [Inference] Timing differences, uncollected receivables, or pooled investment valuation can also explain it, so investigate before concluding.

$$\text{Coverage Ratio} = \frac{\text{Cash and Investments Held for Restricted Funds}}{\text{Restricted Fund Balances or Net Assets}}$$

- **Publicly reported municipal embezzlement:** Cases such as the Dixon, Illinois comptroller matter (more than $50 million over roughly two decades) involved a secondary bank account outside normal oversight, fabricated supporting documents, and one official controlling both accounting and banking. Consult court records for case specifics.
- **Red flags:** Fund balance growing without matching cash, large unexplained interfund balances, persistent negative fund-level cash, year-end transfers without council action, frequent budget amendments late in the year, restricted fund balances growing while qualifying spending is absent, and accounts not tracked in the ledger.
- **Single audit:** U.S. federal award recipients are subject to the Single Audit when federal expenditures exceed a threshold. The threshold was $750,000 and was raised to $1,000,000 for fiscal years beginning on or after October 1, 2024 [verify against current Uniform Guidance].

**Controls**

- Segregation of duties among custody, recording, and reconciliation, and independent bank reconciliation of every account.
- Formal approval for interfund loans and transfers, with documented repayment terms.
- Restricting journal entry access by fund and requiring review of entries posted after close.
- Reconciling the general ledger to subledgers and to all confirmed bank accounts.
- Board or audit committee review of fund balance policy compliance and of budget amendments.

### Common Pitfalls

- Applying the full accrual standard to governmental fund statements, or the modified accrual standard to proprietary funds.
- Recording a transfer as revenue or expense instead of as an other financing source or use.
- Recording a reimbursement as a transfer, which overstates both funds' activity.
- Recording capital outlay as an asset in governmental fund statements instead of as an expenditure.
- Treating principal on debt as an expense in governmental funds instead of an expenditure.
- Recognizing unavailable revenue in governmental funds instead of deferring it.
- Treating encumbrances as GAAP expenditures or liabilities at year end.
- Reporting a positive unassigned balance in a fund other than the General Fund.
- Classifying fund balance as committed without formal action by the highest decision-making authority.
- Creating more funds than law and sound administration require.
- Confusing a restriction with a recognition condition, so that a restricted gift is deferred or a conditional grant is recognized immediately.
- Applying the major fund tests to the wrong totals (for example, comparing a fund to the combined total only).
- Failing to eliminate internal balances and transfers in the government-wide statements.
- In NFPs, treating board designations as donor restrictions, or equating each internal fund with a net asset class without mapping.

**Conclusion**

Fund accounting divides a reporting entity into self-balancing units so that resources can be tracked against legal, contractual, and donor-imposed limits. Governmental funds focus on near-term spending capacity using modified accrual. Proprietary and fiduciary funds, and the government-wide statements, use full accrual. The reconciliations between these views show exactly why they differ. For accountants and forensic examiners, the core tasks are to verify that each resource is in the proper fund, that interfund activity is authorized and nets out, that restricted resources are intact, and that classification and recognition decisions follow the governing documents.

**Related Topics**

- Governmental Fund Financial Statements and Reconciliations (GASB Statement 34)
- Nonexchange Transactions and Grant Revenue Recognition (GASB Statement 33)
- Fund Balance Classification and Policy (GASB Statement 54)
- Fiduciary Activities and Custodial Funds (GASB Statement 84)
- Proprietary Fund Accounting and Cash Flow Reporting
- Government Reporting Entity and Component Units
- Budgetary Accounting, Encumbrances, and RSI
- Net Asset Classes and Donor Restrictions
- Federal Awards and the Uniform Guidance (2 CFR 200)
- Fraud Examination in Governmental and Not-for-Profit Entities
- Leases and Subscription-Based Information Technology Arrangements in Governmental Funds