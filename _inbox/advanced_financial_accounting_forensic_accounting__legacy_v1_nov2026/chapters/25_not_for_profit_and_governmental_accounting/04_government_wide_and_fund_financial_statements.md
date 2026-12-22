## Government Wide and Fund Financial Statements


### Overview and Authoritative Framework

State and local governments report their finances from **two perspectives at the same time**:

1. **Government-wide financial statements** present the government as a whole. They use the economic resources measurement focus and full accrual accounting, and they report all long-lived assets and long-term liabilities. They answer the question, "Is the government better or worse off economically, and what did its programs cost?"
2. **Fund financial statements** present the government's self-balancing funds (a *fund* is a fiscal and accounting entity with its own set of accounts). They answer the question, "Were resources raised and spent in compliance with legal and budgetary limits, and what is available for near-term spending?"

Both sets are required components of the *basic financial statements* of the annual report. Reconciliations connect the two perspectives.

**Key Points**

- **Governing standard:** GASB Statement No. 34 (*Basic Financial Statements and Management's Discussion and Analysis for State and Local Governments*) created the dual-perspective model. It is codified in the GASB Codification (Sections 2200 and 1100 and related sections).
- **Who must follow it:** State and local governments, including public colleges and universities (as special-purpose governments), public hospitals, and public utilities, follow GASB standards. Private not-for-profit entities follow FASB ASC 958 instead, and federal agencies follow FASAB standards.
- **Net position and fund balance:** Government-wide, proprietary, and fiduciary statements report *net position*. Governmental funds report *fund balance*.
- **Verification note:** Standards, effective dates, and thresholds change. Statement numbers and requirements should be confirmed against the current GASB Codification and applicable state law. Presentation details may vary by jurisdiction and by auditor interpretation.

#### Key Standards and Their Effects

| Standard | Principal Effect on Statements |
| --- | --- |
| GASB Statement 34 | Dual-perspective model; MD&A; major fund reporting; budgetary comparison; reconciliations; capital asset depreciation in government-wide statements |
| GASB Statement 35 | Applied the Statement 34 model to public colleges and universities |
| GASB Statements 37, 38 | Clarifications and modifications of Statement 34 (for example, MD&A, disclosures, and classification of net position) |
| GASB Statements 14, 39, 61, 80, 90 | Define the reporting entity, including blended and discretely presented component units |
| GASB Statement 33 | Nonexchange transaction recognition (taxes, grants, donations), which drives revenue timing |
| GASB Statements 63, 65 | Deferred outflows and deferred inflows of resources; "net position" replaced "net assets" |
| GASB Statement 54 | Five fund balance classes (nonspendable, restricted, committed, assigned, unassigned) and governmental fund type definitions |
| GASB Statement 84 | Fiduciary activity criteria; fiduciary funds restructured into pension (and other employee benefit) trust, investment trust, private-purpose trust, and custodial funds |
| GASB Statements 68, 75 | Net pension and other postemployment benefit (OPEB) liabilities in government-wide and proprietary statements |
| GASB Statements 87, 96 | Leases and subscription-based information technology arrangements |
| GASB Statement 101 | Revised recognition of compensated absences |
| GASB Statement 103 | *Financial Reporting Model Improvements*: MD&A, unusual or infrequent items, proprietary fund operating and nonoperating categories, major component unit information, budgetary comparison; effective for fiscal years beginning after June 15, 2025 [Unverified: confirm exact provisions and effective date against the final Statement] |
| GASB Statement 104 | Separate disclosure of certain capital assets (for example, lease assets and intangible right-to-use assets); effective for fiscal years beginning after June 15, 2025 [Unverified: confirm] |

### Structure of the Basic Financial Statements

The **Annual Comprehensive Financial Report (ACFR)** is the full-disclosure report of a government. Its *financial section* contains the independent auditor's report, MD&A, basic financial statements, required supplementary information (RSI), and combining and individual fund statements and schedules. The ACFR also has an introductory section and a statistical section.

```mermaid
flowchart TD
    A["Annual Comprehensive Financial Report"] --> B["Introductory Section"]
    A --> C["Financial Section"]
    A --> D["Statistical Section"]
    C --> C1["Independent Auditor's Report"]
    C --> C2["MD&A<br/>(Required Supplementary Information)"]
    C --> C3["Basic Financial Statements"]
    C --> C4["Required Supplementary Information<br/>(budgetary comparison, pension and OPEB schedules)"]
    C --> C5["Combining and Individual Fund Statements"]
    C3 --> G["Government-Wide Statements<br/>Net Position; Activities"]
    C3 --> F["Fund Statements"]
    C3 --> N["Notes to the Financial Statements"]
    F --> F1["Governmental Funds<br/>Balance Sheet; Revenues, Expenditures, Changes in Fund Balances"]
    F --> F2["Proprietary Funds<br/>Net Position; Revenues, Expenses, Changes; Cash Flows"]
    F --> F3["Fiduciary Funds<br/>Fiduciary Net Position; Changes in Fiduciary Net Position"]
```

#### Required Basic Financial Statements

| Level | Statement | Fund Types Covered |
| --- | --- | --- |
| Government-wide | Statement of net position | Governmental and business-type activities (primary government), plus discretely presented component units |
| Government-wide | Statement of activities | Same |
| Fund | Balance sheet | Governmental funds |
| Fund | Statement of revenues, expenditures, and changes in fund balances | Governmental funds |
| Fund | Statement of net position (or balance sheet) | Proprietary funds |
| Fund | Statement of revenues, expenses, and changes in fund net position | Proprietary funds |
| Fund | Statement of cash flows | Proprietary funds |
| Fund | Statement of fiduciary net position | Fiduciary funds |
| Fund | Statement of changes in fiduciary net position | Fiduciary funds |
| Both | Notes to the financial statements | All |

The government-wide statements **exclude fiduciary funds and similar component units** because those resources cannot be used to support the government's own programs. Governmental funds have no cash flow statement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" role="img" aria-labelledby="gw_title">
<title id="gw_title">Dual-Perspective Reporting Model (svg_diagram)</title>
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Dual-Perspective Reporting Model (svg_diagram)</text>
<text x="145" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fund Financial Statements</text>
<text x="675" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Government-Wide Statements</text>
<rect x="20" y="70" width="250" height="90" rx="8" fill="#e8f1fb" stroke="#2b5c9e" stroke-width="2" />
<text x="145" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Governmental Funds</text>
<text x="145" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Current financial resources focus</text>
<text x="145" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modified accrual; reports fund balance</text>
<text x="145" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No cash flow statement</text>
<rect x="20" y="180" width="250" height="90" rx="8" fill="#fdf1e3" stroke="#b8691b" stroke-width="2" />
<text x="145" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Proprietary Funds</text>
<text x="145" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Enterprise and internal service</text>
<text x="145" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Economic resources; full accrual</text>
<text x="145" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Three statements incl. cash flows</text>
<rect x="20" y="290" width="250" height="80" rx="8" fill="#f4f4f4" stroke="#666666" stroke-width="2" />
<text x="145" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fiduciary Funds</text>
<text x="145" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Economic resources; full accrual</text>
<text x="145" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Held for others, not the government</text>
<rect x="550" y="70" width="250" height="90" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="675" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Governmental Activities</text>
<text x="675" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Economic resources; full accrual</text>
<text x="675" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capital assets and long-term debt reported</text>
<text x="675" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Includes most internal service funds</text>
<rect x="550" y="180" width="250" height="90" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="675" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Business-Type Activities</text>
<text x="675" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fee-supported services</text>
<text x="675" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Essentially the enterprise funds</text>
<text x="675" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Same basis as the fund statements</text>
<rect x="550" y="290" width="250" height="80" rx="8" fill="#ffffff" stroke="#666666" stroke-width="2" stroke-dasharray="6,4" />
<text x="675" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Excluded from</text>
<text x="675" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">government-wide statements</text>
<line x1="272" y1="115" x2="548" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#gw_arrow)" />
<text x="410" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Reconciliations</text>
<text x="410" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(modified to full accrual)</text>
<line x1="272" y1="225" x2="548" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#gw_arrow)" />
<text x="410" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Enterprise funds</text>
<text x="410" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(no change in basis)</text>
<line x1="272" y1="330" x2="548" y2="330" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#gw_arrow)" />
<text x="410" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Separate fiduciary statements only</text>
<text x="410" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fund statements show compliance and spending capacity; government-wide statements show total economic condition.</text>
<text x="410" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Component units appear as additional columns in the government-wide statements.</text>
</svg>

### The Reporting Entity

The financial statements cover the **reporting entity**: the *primary government* plus its *component units*.

| Component Unit Type | Criteria (summary) | Presentation |
| --- | --- | --- |
| **Blended** | Legally separate, but its governing body is substantively the same as the primary government's, or it provides services almost entirely to the primary government | Reported as if part of the primary government (as a fund or funds, or within activities) |
| **Discretely presented** | Legally separate; the primary government is financially accountable, or exclusion would make the statements misleading | Reported in separate column(s) in the government-wide statements, apart from the primary government |

**Financial accountability** exists when the primary government appoints a voting majority of the other entity's governing body *and* either (a) can impose its will on that entity, or (b) a financial benefit or burden relationship exists. A government should also consider whether exclusion would make the statements misleading, even if those tests are not met. Major component unit information is given on the face of the government-wide statements or in the notes. GASB Statement 103 revised the major component unit requirements [Unverified: confirm current text].

### Government-Wide Financial Statements

#### Measurement Focus and Basis

| Element | Treatment |
| --- | --- |
| Measurement focus | Economic resources: all assets, deferred outflows, liabilities, and deferred inflows are reported |
| Basis of accounting | Full accrual: revenues recognized when earned or when eligibility requirements are met (per GASB Statement 33 for nonexchange transactions); expenses recognized when incurred |
| Capital assets | Capitalized and depreciated; infrastructure included. Depreciation can be avoided for eligible infrastructure assets only under the *modified approach*, subject to asset management criteria |
| Long-term liabilities | Reported in full (bonds, leases, net pension and OPEB liabilities, compensated absences, claims) |
| Eliminations | Interfund balances and activity within the same type of activity are eliminated; internal balances between governmental and business-type activities are shown and offset in the total |

The basic equation is:

$$A + DO = L + DI + NP$$

where $A$ is assets, $DO$ is deferred outflows of resources, $L$ is liabilities, $DI$ is deferred inflows of resources, and $NP$ is net position.

#### Statement of Net Position

**Format:** The *net position format* (assets plus deferred outflows, less liabilities and deferred inflows, equals net position) is preferred. The *balance sheet format* is allowed. Assets and liabilities are typically presented in order of liquidity. A classified presentation is not required, but the statement should distinguish amounts due within one year from amounts due in more than one year for long-term liabilities.

**Columns:** Governmental activities, business-type activities, total primary government, and component units.

**Net position components:**

| Component | Definition |
| --- | --- |
| **Net investment in capital assets** | Capital assets, net of accumulated depreciation, reduced by capital-related debt (and adjusted for related deferred outflows and inflows). Debt attributable to unspent proceeds is generally excluded from this calculation |
| **Restricted** | Constraints externally imposed by creditors, grantors, contributors, other governments' laws or regulations, or imposed by law through constitutional provisions or enabling legislation. Major categories of restriction are shown separately, and nonexpendable endowment principal is distinguished |
| **Unrestricted** | All remaining net position. A negative balance can arise from large unfunded pension, OPEB, or other long-term obligations |

$$\text{Net Investment in Capital Assets} = \text{Capital Assets, Net} - \text{Capital-Related Debt}$$



$$\text{Unrestricted Net Position} = \text{Total Net Position} - \text{Net Investment in Capital Assets} - \text{Restricted}$$

#### Statement of Activities

**Format:** The *net (expense) revenue* format is required. It shows, function by function, how much of each program's cost is covered by the revenues the program itself generates, and how much must be financed by general revenues.

**Structure:**

1. **Expenses** by function or program. Direct expenses are reported by function. Allocation of indirect expenses (central services such as administration) to functions is permitted and, if done, is presented in a way that makes the allocation clear.
2. **Program revenues**, in three categories:
   - *Charges for services*: payments from those who purchase, use, or directly benefit from the program (fees, fines, licenses, permits).
   - *Operating grants and contributions*: restricted to the operating purposes of a specific program.
   - *Capital grants and contributions*: restricted to the capital purposes of a specific program.
3. **Net (expense) revenue** by function, in columns for governmental activities, business-type activities, the total, and component units.
4. **General revenues**: all revenues not required to be program revenues. *Taxes are always general revenues,* even if their use is restricted to a purpose. General revenues include unrestricted grants, investment earnings, and miscellaneous items.
5. **Contributions to permanent and term endowments**, **special items** (or **unusual or infrequent items** after GASB Statement 103 [Unverified]), and **transfers**.
6. **Change in net position**, then net position at the beginning and end of the period.

```mermaid
flowchart TD
    A["Revenue item"] --> B{"Is it a tax?"}
    B -->|Yes| G["GENERAL revenue<br/>(even if restricted for a purpose)"]
    B -->|No| C{"Derived from a specific program?<br/>(payer or grantor ties it to that program)"}
    C -->|No| G
    C -->|Yes| D{"Source of the program revenue"}
    D -->|"Customers who purchase, use or benefit; fines; permits"| E["Program revenue:<br/>Charges for services"]
    D -->|"Grant restricted to operating purposes"| F["Program revenue:<br/>Operating grants and contributions"]
    D -->|"Grant restricted to capital purposes"| H["Program revenue:<br/>Capital grants and contributions"]
```

**Depreciation and interest:**

- Depreciation on capital assets clearly identified with a function is included in that function's direct expenses. Depreciation on shared assets (for example, general government buildings used by many programs) may be allocated or shown on a separate line. Infrastructure depreciation is generally reported in the function that uses it (for example, public works).
- Interest on general long-term debt is generally reported as a separate line ("interest on long-term debt") unless the debt is essentially associated with a particular function.

#### Governmental Versus Business-Type Activities

| Feature | Governmental Activities | Business-Type Activities |
| --- | --- | --- |
| Funds included | General, special revenue, capital projects, debt service, permanent; most internal service funds | Enterprise funds; internal service funds that predominantly serve enterprise funds |
| Primary financing | Taxes, intergovernmental revenue | User fees and charges |
| Reporting basis difference from fund statements | Governmental funds use modified accrual, so reconciliation is required | Proprietary funds already use full accrual, so no basis conversion |

#### Special-Purpose Governments

A **special-purpose government** (such as a public college, a hospital district, or a utility authority) may present reduced statement sets depending on its activities:

| Special-Purpose Government Type | Permitted Statement Presentation |
| --- | --- |
| Engaged in multiple governmental programs or both governmental and business-type activities | Full government-wide and fund statements |
| Engaged in a single governmental program | May combine the fund and government-wide statements using a columnar reconciliation format |
| Engaged only in business-type activities | Proprietary fund statements only |
| Engaged only in fiduciary activities | Fiduciary fund statements only |

### Fund Financial Statements

#### Governmental Funds

**Measurement focus and basis:** Current financial resources focus and modified accrual. Under modified accrual, revenues are recognized when both *measurable* and *available* (collectible in the current period or soon enough afterward to pay current-period liabilities). Governments commonly use a policy-defined availability period, often 60 days, which is disclosed. Expenditures are generally recognized when the fund liability is incurred, with exceptions for unmatured debt service and long-term obligations payable from future resources.

**Balance sheet:**

- Columns: General Fund (always major), each other major governmental fund, and a combined column for nonmajor funds, with a total.
- Assets and deferred outflows; liabilities and deferred inflows; and fund balances classified as nonspendable, restricted, committed, assigned, and unassigned (GASB Statement 54).
- Capital assets and long-term liabilities do not appear in governmental funds.

**Statement of revenues, expenditures, and changes in fund balances:**

- *Revenues* by source (taxes, intergovernmental, charges for services, investment earnings).
- *Expenditures* by function, with character-based categories: current operating, capital outlay, debt service (principal and interest), and intergovernmental.
- *Excess (deficiency) of revenues over expenditures.*
- *Other financing sources and uses*: transfers, debt proceeds and premiums, lease-inception financing, and sales of capital assets.
- *Special items* (or unusual or infrequent items) are reported separately.
- *Net change in fund balance*, then beginning and ending fund balance.

**Fund balance classes:**

| Class | Meaning |
| --- | --- |
| Nonspendable | Not in spendable form, or required to be maintained intact (inventory, prepaids, permanent principal) |
| Restricted | Externally imposed or imposed by law |
| Committed | Constrained by formal action of the highest decision-making authority; the same type of action is needed to change it |
| Assigned | Intended for a purpose by the governing body or a delegated official, but neither restricted nor committed |
| Unassigned | Residual; only the General Fund reports a positive unassigned balance (other funds may report negative unassigned) |

#### Proprietary Funds

**Measurement focus and basis:** Economic resources and full accrual.

**Statement of net position (or balance sheet):** Assets and liabilities are classified into current and noncurrent. Net position is shown as net investment in capital assets, restricted, and unrestricted.

**Statement of revenues, expenses, and changes in fund net position:**

1. *Operating revenues and operating expenses*, culminating in operating income (loss).
2. *Nonoperating revenues and expenses* (for example, investment earnings, interest expense, and certain subsidies).
3. *Income before other items*, then capital contributions, contributions to permanent and term endowments, special items (or unusual or infrequent items), and transfers.
4. *Change in net position*, then beginning and ending net position.

GASB Statement 103 changed how operating and nonoperating items are defined and requires new subtotals (such as operating income (loss) and noncapital subsidies) [Unverified: confirm subtotal names and definitions in the final Statement].

**Statement of cash flows (direct method required):** Four categories:

| Category | Typical Items |
| --- | --- |
| Operating activities | Receipts from customers; payments to employees and suppliers |
| Noncapital financing activities | Transfers to or from other funds; operating subsidies and grants |
| Capital and related financing activities | Acquisition and construction of capital assets; capital debt proceeds, principal, and interest; capital grants |
| Investing activities | Purchases and sales of investments; interest and dividends received |

A reconciliation of operating income (loss) to net cash from operating activities is also presented. Noncash capital and financing activities are disclosed separately.

**Internal service funds:** Reported in a single combined column (not subject to the major fund test) on the proprietary fund statements. Their assets and liabilities generally appear within governmental activities in the government-wide statements.

#### Fiduciary Funds (GASB Statement 84)

Fiduciary funds report resources held for individuals, organizations, or other governments, which are not available to support the government's own programs.

| Fund Type | Typical Content |
| --- | --- |
| Pension (and other employee benefit) trust | Defined benefit and defined contribution plans |
| Investment trust | External portion of investment pools |
| Private-purpose trust | Escheat property or trusts for private beneficiaries |
| Custodial | Taxes collected for other governments; student activity funds; deposits held for others |

Two statements are required:

- **Statement of fiduciary net position:** assets, deferred outflows, liabilities, deferred inflows, and net position, typically labeled *restricted for* pension benefits, individuals, organizations, or other governments.
- **Statement of changes in fiduciary net position:** *additions* (for example, collections and contributions) and *deductions* (for example, benefits and distributions).

#### Major Fund Reporting

Major funds are reported in separate columns; nonmajor funds are combined in one "other" column, with combining statements in supplementary information. The General Fund is always major. Any other governmental or enterprise fund is major if **one element** meets both tests:

$$\frac{\text{Fund Element}}{\text{Element Total for the Fund Category}} \geq 10\% \quad \text{and} \quad \frac{\text{Same Fund Element}}{\text{Element Total for Governmental and Enterprise Funds Combined}} \geq 5\%$$

The elements are (1) total assets plus deferred outflows, (2) total liabilities plus deferred inflows, (3) total revenues, and (4) total expenditures or expenses. Management may also elect to report any fund as major if it believes the fund is particularly important to users. Internal service and fiduciary funds are not subject to the test.

#### Comparison of the Statement Models

| Feature | Government-Wide | Governmental Funds | Proprietary Funds | Fiduciary Funds |
| --- | --- | --- | --- | --- |
| Measurement focus | Economic resources | Current financial resources | Economic resources | Economic resources |
| Basis | Full accrual | Modified accrual | Full accrual | Full accrual |
| Capital assets | Reported, depreciated | Not reported; outlay is an expenditure | Reported, depreciated | Reported if held |
| Long-term debt | Reported | Not reported; proceeds are financing sources | Reported | Reported if applicable |
| Residual balance | Net position | Fund balance | Net position | Net position |
| Cash flow statement | No | No | Yes (direct method) | No |
| Budgetary comparison | No | Required for General Fund and major special revenue funds with legally adopted annual budgets | No | No |

### Reconciliations Between the Two Perspectives

GASB Statement 34 requires two reconciliations on the face of the governmental fund statements or in an accompanying schedule.

**Reconciliation 1: total governmental fund balances to net position of governmental activities**

| Item | Direction | Reason |
| --- | --- | --- |
| Capital assets, net of depreciation | Add | Not current financial resources; not in funds |
| Unavailable revenue reported as deferred inflows in funds | Add | Full accrual recognizes it as revenue when earned |
| Internal service fund net position | Add | Internal service funds are part of governmental activities |
| Long-term liabilities (bonds, leases, compensated absences, net pension and OPEB liabilities) | Subtract | Not due and payable from current resources |
| Accrued interest payable | Subtract | Funds recognize interest only when due |
| Deferred outflows and inflows related to long-term items (for example, pensions) | Add or subtract | Not reported in funds |

**Reconciliation 2: net change in fund balances to change in net position of governmental activities**

| Item | Direction | Reason |
| --- | --- | --- |
| Capital outlay capitalized | Add | An expenditure in funds, an asset in government-wide statements |
| Depreciation expense | Subtract | An expense only in government-wide statements |
| Debt proceeds | Subtract | A financing source in funds, a liability government-wide |
| Principal repayments | Add | An expenditure in funds, a reduction of liability government-wide |
| Premium and discount amortization | Add or subtract | Government-wide interest expense adjustment |
| Change in accrued interest, compensated absences, and pension and OPEB expense (net of deferred flows) | Add or subtract | Accrual-based expense differs from modified accrual expenditure |
| Change in unavailable revenue | Add or subtract | Full accrual revenue differs from availability-based revenue |
| Internal service fund net revenue (expense) | Add or subtract | Reallocated to functions government-wide |

### Budgetary Comparison and Required Supplementary Information

- **Budgetary comparison schedule:** For the General Fund and each major special revenue fund with a legally adopted annual budget. It shows original budget, final budget, and actual amounts (on the budgetary basis), with a variance column against the final budget. It may be presented as a basic statement or as RSI. If the budgetary basis differs from GAAP, a reconciliation to GAAP is required.
- GASB Statement 103 revised budgetary comparison information, including variances between original and final budgets and between final budget and actual, with explanations of significant variances [Unverified: confirm requirements and whether they apply as RSI].
- **Other RSI:** MD&A, schedules of pension and OPEB liabilities and contributions, and information on infrastructure assets under the modified approach if elected.

**MD&A elements (summary):** an overview of the financial statements; condensed comparative government-wide information; analysis of overall financial position and results of operations; analysis of individual fund balances and transactions; budget variances; capital asset and long-term debt activity; currently known facts, decisions, or conditions expected to affect finances; and contact information.

### Notes to the Financial Statements

Typical required notes:

- Summary of significant accounting policies: the reporting entity, basis of presentation, measurement focus, availability period, capital assets and depreciation lives, compensated absences, and fund balance policies.
- Deposits and investments (custodial credit, interest rate, and credit risk).
- Receivables, capital assets, and interfund balances and transfers.
- Long-term liabilities: debt, leases (GASB Statement 87), subscription-based IT arrangements (GASB Statement 96), and debt service requirements.
- Pensions and OPEB; risk management; commitments and contingencies; tax abatements.
- Component units, segment information for enterprise funds, and subsequent events.
- Certain risk disclosures (GASB Statement 102, concentrations and constraints) [Unverified: confirm scope].

### Integrated Worked Example

**Example**

*City of Ridgemont* is a hypothetical city with a December 31 year end. All amounts are in thousands of dollars. All figures are fictional.

**Facts:**

- Funds: General (major), Capital Projects (major), Debt Service (reported as major at management's election), Other Governmental (nonmajor special revenue), Water and Sewer Enterprise (major), an Internal Service (fleet) fund serving governmental funds only, and a Custodial fund for property taxes collected for other governments.
- Capital Projects Fund resources come from restricted capital grants, and no debt was issued during the year.
- The General Fund received a $100 transfer from the Water and Sewer Fund and made transfers of $400 to Capital Projects and $250 to Debt Service.

#### Governmental Funds Balance Sheet

|  | General | Capital Projects | Debt Service | Other Governmental | Total |
| --- | --- | --- | --- | --- | --- |
| **Assets** |  |  |  |  |  |
| Cash and investments | 3,200 | 2,400 | 350 | 650 | 6,600 |
| Property taxes receivable, net | 410 | — | — | — | 410 |
| Due from other governments | 300 | — | — | 150 | 450 |
| Prepaid items | 100 | — | — | — | 100 |
| **Total assets** | **4,010** | **2,400** | **350** | **800** | **7,560** |
| **Liabilities** |  |  |  |  |  |
| Accounts payable and accrued liabilities | 850 | 300 | — | 100 | 1,250 |
| **Deferred inflows of resources** |  |  |  |  |  |
| Unavailable property tax revenue | 60 | — | — | — | 60 |
| **Fund balances** |  |  |  |  |  |
| Nonspendable (prepaids) | 100 | — | — | — | 100 |
| Restricted | — | 2,100 | 350 | 700 | 3,150 |
| Committed (stabilization reserve) | 300 | — | — | — | 300 |
| Assigned (next year's budget) | 200 | — | — | — | 200 |
| Unassigned | 2,500 | — | — | — | 2,500 |
| **Total fund balances** | **3,100** | **2,100** | **350** | **700** | **6,250** |
| **Total liabilities, deferred inflows, and fund balances** | **4,010** | **2,400** | **350** | **800** | **7,560** |

#### Governmental Funds Statement of Revenues, Expenditures, and Changes in Fund Balances

|  | General | Capital Projects | Debt Service | Other Governmental | Total |
| --- | --- | --- | --- | --- | --- |
| **Revenues** |  |  |  |  |  |
| Property taxes | 5,400 | — | 600 | — | 6,000 |
| Sales taxes | 2,100 | — | — | — | 2,100 |
| Other taxes (hotel) | — | — | — | 100 | 100 |
| Licenses and permits | 400 | — | — | — | 400 |
| Intergovernmental | 700 | 1,600 | — | 800 | 3,100 |
| Charges for services | 900 | — | — | — | 900 |
| Investment earnings | 100 | 50 | — | — | 150 |
| **Total revenues** | **9,600** | **1,650** | **600** | **900** | **12,750** |
| **Expenditures** |  |  |  |  |  |
| General government | 1,600 | — | — | — | 1,600 |
| Public safety | 4,300 | — | — | — | 4,300 |
| Public works and streets | 1,500 | — | — | 700 | 2,200 |
| Culture and recreation | 900 | — | — | 100 | 1,000 |
| Capital outlay | — | 1,500 | — | — | 1,500 |
| Debt service: principal | — | — | 450 | — | 450 |
| Debt service: interest | — | — | 280 | — | 280 |
| **Total expenditures** | **8,300** | **1,500** | **730** | **800** | **11,330** |
| **Excess (deficiency) of revenues over expenditures** | **1,300** | **150** | **(130)** | **100** | **1,420** |
| **Other financing sources (uses)** |  |  |  |  |  |
| Transfers in | 100 | 400 | 250 | — | 750 |
| Transfers out | (650) | — | — | — | (650) |
| **Total other financing sources (uses)** | **(550)** | **400** | **250** | **—** | **100** |
| **Net change in fund balances** | **750** | **550** | **120** | **100** | **1,520** |
| Fund balances, beginning | 2,350 | 1,550 | 230 | 600 | 4,730 |
| **Fund balances, ending** | **3,100** | **2,100** | **350** | **700** | **6,250** |

#### General Fund Budgetary Comparison

|  | Original Budget | Final Budget | Actual | Variance with Final Budget (Favorable) |
| --- | --- | --- | --- | --- |
| Total revenues | 9,300 | 9,400 | 9,600 | 200 |
| Total expenditures | 8,500 | 8,450 | 8,300 | 150 |
| Excess of revenues over expenditures | 800 | 950 | 1,300 | 350 |
| Net transfers | (500) | (550) | (550) | — |
| **Net change in fund balance** | **300** | **400** | **750** | **350** |
| Fund balance, beginning | 2,350 | 2,350 | 2,350 | — |
| **Fund balance, ending** | **2,650** | **2,750** | **3,100** | **350** |

#### Major Fund Test Illustration (Revenue Element Only)

Enterprise fund revenues (operating revenues of 3,300 plus nonoperating investment earnings of 50) total 3,350. The combined governmental and enterprise revenue total is $12{,}750 + 3{,}350 = 16{,}100$. Real determinations test all four elements.

| Fund | Revenues | % of Category (10% test) | % of Combined (5% test) | Result on Revenue Element |
| --- | --- | --- | --- | --- |
| Capital Projects | 1,650 | 12.9% | 10.2% | Major |
| Debt Service | 600 | 4.7% | 3.7% | Fails; reported as major by management election |
| Other governmental (combined) | 900 | n/a | n/a | Combined nonmajor column |
| Water and Sewer | 3,350 | 100.0% | 20.8% | Major |

#### Reconciliation of Fund Balances to Net Position of Governmental Activities

| Item | Amount |
| --- | --- |
| Total fund balances, governmental funds | 6,250 |
| Capital assets used in governmental activities, net of depreciation | 15,500 |
| Unavailable property tax revenue (a deferred inflow in the funds) | 60 |
| Internal service fund net position (cash 150, inventory 100, less payables 30) | 220 |
| Bonds payable | (6,000) |
| Unamortized bond premium | (120) |
| Compensated absences | (310) |
| Net pension liability | (1,100) |
| Accrued interest payable | (90) |
| Deferred outflows of resources, pensions | 400 |
| Deferred inflows of resources, pensions | (150) |
| **Net position, governmental activities** | **14,660** |

#### Reconciliation of Net Change in Fund Balances to Change in Net Position

| Item | Amount |
| --- | --- |
| Net change in fund balances, governmental funds | 1,520 |
| Capital outlay capitalized | 1,500 |
| Depreciation expense | (900) |
| Principal repayments | 450 |
| Increase in unavailable property tax revenue recognized as revenue (60 less 40) | 20 |
| Amortization of bond premium (reduces interest expense) | 20 |
| Increase in accrued interest payable | (10) |
| Increase in compensated absences | (20) |
| Pension expense in excess of contributions, net of deferred flows | (160) |
| Internal service fund net revenue (reduces functional expenses) | 20 |
| **Change in net position, governmental activities** | **2,440** |

The pension adjustment of (160) equals the increase in the net pension liability (100), the decrease in deferred outflows (20), and the increase in deferred inflows (40).

#### Government-Wide Conversion Entries (Worksheet)

| Ref | Account | Debit | Credit |
| --- | --- | --- | --- |
| a | Capital assets | 1,500 |  |
|  | Capital outlay expenditures (eliminated) |  | 1,500 |
| b | Depreciation expense | 900 |  |
|  | Accumulated depreciation |  | 900 |
| c | Bonds payable | 450 |  |
|  | Debt service principal expenditures (eliminated) |  | 450 |
| d | Premium on bonds payable | 20 |  |
|  | Interest expense |  | 20 |
| e | Interest expense | 10 |  |
|  | Accrued interest payable |  | 10 |
| f | Compensated absences expense | 20 |  |
|  | Compensated absences liability |  | 20 |
| g | Pension expense | 160 |  |
|  | Net pension liability |  | 100 |
|  | Deferred outflows of resources |  | 20 |
|  | Deferred inflows of resources |  | 40 |
| h | Deferred inflows, unavailable revenue | 60 |  |
|  | Property tax revenue |  | 20 |
|  | Net position, beginning |  | 40 |

The internal service fund's assets (250) and liabilities (30) are added to governmental activities. Its net revenue of 20 reduces the expenses of the functions it served.

#### Government-Wide Statement of Net Position

|  | Governmental Activities | Business-Type Activities | Total |
| --- | --- | --- | --- |
| **Assets** |  |  |  |
| Cash and investments | 6,750 | 1,100 | 7,850 |
| Receivables, net | 860 | 380 | 1,240 |
| Inventories and prepaid items | 200 | — | 200 |
| Capital assets, not depreciated | 4,500 | 700 | 5,200 |
| Capital assets, net of depreciation | 11,000 | 7,500 | 18,500 |
| **Total assets** | **23,310** | **9,680** | **32,990** |
| **Deferred outflows of resources** |  |  |  |
| Pensions | 400 | 120 | 520 |
| **Liabilities** |  |  |  |
| Accounts payable and accrued liabilities | 1,280 | 210 | 1,490 |
| Accrued interest payable | 90 | — | 90 |
| Noncurrent liabilities due within one year | 650 | 300 | 950 |
| Noncurrent liabilities due in more than one year | 6,880 | 3,480 | 10,360 |
| **Total liabilities** | **8,900** | **3,990** | **12,890** |
| **Deferred inflows of resources** |  |  |  |
| Pensions | 150 | 40 | 190 |
| **Net position** |  |  |  |
| Net investment in capital assets | 9,380 | 4,700 | 14,080 |
| Restricted for capital projects | 2,100 | — | 2,100 |
| Restricted for debt service | 350 | — | 350 |
| Restricted for special revenue purposes | 700 | — | 700 |
| Unrestricted | 2,130 | 1,070 | 3,200 |
| **Total net position** | **14,660** | **5,770** | **20,430** |

Governmental noncurrent liabilities due within one year are bonds of 500 and compensated absences of 150. Amounts due in more than one year are bonds of 5,500, premium of 120, compensated absences of 160, and the net pension liability of 1,100. Business-type amounts are the current portion of bonds (300), and long-term bonds of 3,200 plus the net pension liability of 280.

#### Government-Wide Statement of Activities

| Function / Program | Expenses | Charges for Services | Operating Grants | Capital Grants | Governmental Activities | Business-Type Activities | Total |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Governmental activities** |  |  |  |  |  |  |  |
| General government | 1,720 | 150 | — | — | (1,570) |  | (1,570) |
| Public safety | 4,640 | 450 | 300 | — | (3,890) |  | (3,890) |
| Public works and streets | 2,680 | 300 | 1,000 | 1,600 | 220 |  | 220 |
| Culture and recreation | 1,120 | 400 | 200 | — | (520) |  | (520) |
| Interest on long-term debt | 270 | — | — | — | (270) |  | (270) |
| **Total governmental activities** | **10,430** | **1,300** | **1,500** | **1,600** | **(6,030)** |  | **(6,030)** |
| **Business-type activities** |  |  |  |  |  |  |  |
| Water and sewer | 2,950 | 3,300 | — | 150 |  | 500 | 500 |
| **Total primary government** | **13,380** | **4,600** | **1,500** | **1,750** | **(6,030)** | **500** | **(5,530)** |
| **General revenues and transfers** |  |  |  |  |  |  |  |
| Property taxes |  |  |  |  | 6,020 | — | 6,020 |
| Sales taxes |  |  |  |  | 2,100 | — | 2,100 |
| Hotel taxes |  |  |  |  | 100 | — | 100 |
| Investment earnings |  |  |  |  | 150 | 50 | 200 |
| Transfers |  |  |  |  | 100 | (100) | — |
| **Total general revenues and transfers** |  |  |  |  | **8,470** | **(50)** | **8,420** |
| **Change in net position** |  |  |  |  | **2,440** | **450** | **2,890** |
| Net position, beginning |  |  |  |  | 12,220 | 5,320 | 17,540 |
| **Net position, ending** |  |  |  |  | **14,660** | **5,770** | **20,430** |

Total governmental general expenses of 10,430 are built from fund expenditures of 11,330, less capital outlay of 1,500 and principal of 450, plus depreciation of 900, the interest adjustment of (10), the compensated absences increase of 20, the pension adjustment of 160, and the internal service reduction of (20).

#### Proprietary Fund Statements: Water and Sewer Fund

**Statement of Net Position**

|  | Amount |
| --- | --- |
| Cash | 1,100 |
| Receivables, net | 380 |
| **Total current assets** | **1,480** |
| Capital assets, not depreciated | 700 |
| Capital assets, net of depreciation | 7,500 |
| **Total assets** | **9,680** |
| Deferred outflows of resources, pensions | 120 |
| Accounts payable and accrued liabilities | 210 |
| Current portion of bonds payable | 300 |
| **Total current liabilities** | **510** |
| Bonds payable, noncurrent | 3,200 |
| Net pension liability | 280 |
| **Total liabilities** | **3,990** |
| Deferred inflows of resources, pensions | 40 |
| Net investment in capital assets (8,200 less 3,500) | 4,700 |
| Unrestricted | 1,070 |
| **Total net position** | **5,770** |

**Statement of Revenues, Expenses, and Changes in Fund Net Position**

|  | Amount |
| --- | --- |
| Operating revenues: charges for services | 3,300 |
| Personnel | (1,000) |
| Supplies and utilities | (700) |
| Contractual services | (450) |
| Depreciation | (600) |
| **Operating income** | **550** |
| Investment earnings | 50 |
| Interest expense | (200) |
| **Income before capital contributions and transfers** | **400** |
| Capital contributions | 150 |
| Transfers out | (100) |
| **Change in net position** | **450** |
| Net position, beginning | 5,320 |
| **Net position, ending** | **5,770** |

**Statement of Cash Flows (Direct Method)**

|  | Amount |
| --- | --- |
| Receipts from customers | 3,250 |
| Payments to suppliers | (1,150) |
| Payments to employees | (990) |
| **Net cash from operating activities** | **1,110** |
| Transfers to other funds | (100) |
| **Net cash from noncapital financing activities** | **(100)** |
| Capital contributions received | 150 |
| Acquisition of capital assets | (850) |
| Principal paid on bonds | (300) |
| Interest paid | (200) |
| **Net cash from capital and related financing activities** | **(1,200)** |
| Interest received | 50 |
| **Net cash from investing activities** | **50** |
| **Net decrease in cash** | **(140)** |
| Cash, beginning of year | 1,240 |
| **Cash, end of year** | **1,100** |

Reconciliation of operating income to operating cash flow: $550 + 600 - 50 + 10 = 1{,}110$, where 600 is depreciation, (50) is the increase in receivables, and 10 is the increase in payables and accruals.

#### Fiduciary Fund Statements: Property Tax Custodial Fund

| Statement of Fiduciary Net Position | Amount |
| --- | --- |
| Cash | 480 |
| Liabilities | 20 |
| **Net position restricted for individuals, organizations, and other governments** | **460** |

| Statement of Changes in Fiduciary Net Position | Amount |
| --- | --- |
| Additions: property taxes collected for other governments | 9,400 |
| Deductions: distributions to other governments | (9,350) |
| **Net increase in fiduciary net position** | **50** |
| Net position, beginning | 410 |
| **Net position, ending** | **460** |

**Output**

- **Fund balances versus net position:** Governmental fund balances total 6,250, but governmental activities net position is 14,660. The 8,410 difference is mainly capital assets (15,500) less long-term liabilities and related items (net of other adjustments).
- **Change measures differ:** Fund balances rose by 1,520, while net position of governmental activities rose by 2,440. Capital outlay of 1,500, less depreciation of 900, drives most of the difference.
- **Program revenue coverage (governmental activities):** $\frac{\text{Program Revenues}}{\text{Total Expenses}} = \frac{4{,}400}{10{,}430} \approx 42.2\%$, meaning general revenues financed about 57.8% of expenses and 6,030 of net program cost.
- **General Fund unassigned fund balance ratio:** Unassigned of 2,500 divided by expenditures plus transfers out of $8{,}300 + 650 = 8{,}950$ gives $\approx 27.9\%$, or about 3.4 months. Including committed and assigned amounts, $\frac{300 + 200 + 2{,}500}{8{,}950} \approx 33.5\%$, or about 4.0 months.
- **Debt service burden:** Debt service of 730 divided by noncapital expenditures of $11{,}330 - 1{,}500 = 9{,}830$ gives $\approx 7.4\%$.
- **Water and sewer cost coverage:** Operating revenues of 3,300 divided by operating expenses of 2,750 gives about 1.20 (120%).
- **Transfers net out:** Transfers within governmental funds (400 plus 250) equal the General Fund's transfers out to those funds. The remaining 100 is the transfer from the Water and Sewer Fund, shown as a transfer between governmental and business-type activities that nets to zero in the total column.

### Financial Analysis Using the Statements

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Unrestricted fund balance ratio | $\frac{\text{Committed} + \text{Assigned} + \text{Unassigned}}{\text{General Fund Expenditures} + \text{Transfers Out}}$ | Liquidity cushion. The Government Finance Officers Association recommends, as a best practice, no less than two months of operating revenues or expenditures; appropriate levels depend on each government's risk profile |
| Net position trend | Change in net position year over year | Whether the government is improving or deteriorating economically |
| Program revenue coverage | $\frac{\text{Program Revenues}}{\text{Expenses}}$ | Degree to which programs finance themselves |
| Debt service burden | $\frac{\text{Debt Service}}{\text{Noncapital Expenditures}}$ | Fixed-cost pressure from borrowing |
| Capital asset condition | $\frac{\text{Accumulated Depreciation}}{\text{Depreciable Capital Assets at Cost}}$ | Approximate age of the asset base [Inference: reflects accounting lives, not physical condition] |
| Enterprise cost recovery | $\frac{\text{Operating Revenues}}{\text{Operating Expenses}}$ | Whether fees cover operating costs |
| Pension funding ratio | $\frac{\text{Plan Fiduciary Net Position}}{\text{Total Pension Liability}}$ | Funded status of the plan |

These metrics are analytical conventions, not GAAP requirements. Interpretation depends on the government's size, revenue volatility, and legal context.

### Forensic Accounting Perspectives

The dual-perspective model creates natural cross-checks. A properly built set of statements must reconcile, and unexplained reconciling items are a primary forensic signal.

| Risk | Typical Scheme or Error | Forensic Test |
| --- | --- | --- |
| Reconciliation plugs | Large "other" items in the fund-to-government-wide reconciliations hide misstatements or unrecorded transactions | Rebuild each reconciling item from subledgers: capital asset rollforward, debt schedules, compensated absence and pension actuarial reports |
| Capital asset manipulation | Inflated costs, ghost assets, understated depreciation, assets bought for personal use | Physical verification of significant assets; test additions to invoices and approvals; compare depreciation lives to policy; scrutinize disposals |
| Misclassification of revenue | Reporting general revenue as program revenue (or the reverse) to make programs look more self-supporting | Trace revenue to grant agreements and fee ordinances; test program-specific restrictions |
| Expense shifting among functions | Moving costs between functions to meet grant match or maintenance-of-effort requirements, or to hide a program's true cost | Compare allocations to time records and prior years; test indirect cost methodology against the approved cost allocation plan |
| Fund balance classification | Reclassifying among committed, assigned, and unassigned to meet policy ratios or loan covenants | Inspect the governing body's formal action supporting each commitment and its timing |
| Unmatched interfund balances and transfers | One-sided or unauthorized transfers; loans never repaid; restricted cash used for operating deficits | Prove that transfers in equal transfers out; age due-to and due-from balances by fund pair; compare to authorizing ordinances |
| Pooled cash masking | Negative fund-level cash covered by other funds' resources | Review pooled cash allocation by fund; flag negative fund-level cash |
| Reporting entity manipulation | Excluding a financially accountable component unit to avoid reporting its debt or losses | Evaluate appointment authority, financial benefit or burden, and fiscal dependency; review board minutes and related-party contracts |
| Enterprise fund cross-subsidies | Enterprise fund transfers to the General Fund that exceed cost-based justification or violate bond covenants | Compare transfers to cost allocation studies and covenant limits; test rate-setting documentation |
| Unrecorded liabilities | Understated pension, OPEB, lease, claims, or compensated absence liabilities | Reconcile to actuarial reports; search for unrecorded liabilities after year end; review legal letters |
| Revenue timing games | Extending the availability period or accruing revenue that is not collected within it | Compare policy across years; test subsequent receipts for accrued revenue |
| Hidden accounts or funds | Bank accounts outside the general ledger | Confirm all bank accounts with institutions; compare to the ledger; review signatories and tax identification numbers |
| Budget manipulation | Amending the budget after overspending; backdated entries | Compare amendment dates to spending; test entries posted after close |

**Key Points**

- **Cross-statement consistency:** Net position components, fund balance classes, and restricted resources should align with restricted cash and investments. A restricted-coverage ratio below 1.0 suggests restricted resources may have been spent for other purposes. [Inference] Timing differences or uncollected receivables can also explain it, so investigate before concluding.

$$\text{Coverage Ratio} = \frac{\text{Cash and Investments Held for Restricted Purposes}}{\text{Restricted Net Position or Fund Balance}}$$

- **Red flags:** Growing fund balance without matching cash, large unexplained reconciling items, sudden changes in the availability period or capitalization threshold, persistent negative fund-level cash, year-end transfers without council action, and restricted balances growing while qualifying spending is absent.
- **Publicly reported cases:** The Dixon, Illinois comptroller embezzlement (more than $50 million over roughly two decades) involved a bank account outside normal oversight and one official controlling both accounting and banking. Consult court records for case specifics.
- **Federal awards:** Entities expending federal awards above the Single Audit threshold are subject to audit under 2 CFR 200. The threshold was raised from $750,000 to $1,000,000 for fiscal years beginning on or after October 1, 2024 [Unverified: confirm against current Uniform Guidance].

**Controls**

- Independent reconciliation of all bank accounts and of the general ledger to subledgers.
- Approval and documentation for interfund loans and transfers, with repayment terms.
- Restricted journal entry access by fund, with review of entries after period close.
- Segregation of custody, recording, and reconciliation duties.
- Audit committee review of reconciliations, fund balance policy compliance, and budget amendments.

### Common Pitfalls

- Applying modified accrual to proprietary or government-wide statements, or full accrual to governmental fund statements.
- Reporting capital assets or long-term debt on the governmental fund balance sheet.
- Classifying taxes as program revenue because their use is restricted. Taxes are general revenues.
- Reporting a grant restricted to multiple programs without a reasonable allocation.
- Applying the major fund percentage tests to the wrong totals, such as comparing a fund only to its own category and not to the combined governmental and enterprise total.
- Failing to eliminate internal balances and interfund activity in the government-wide statements, or eliminating balances between governmental and business-type activities instead of presenting them as internal balances.
- Omitting internal service funds from governmental activities, or applying the major fund test to them.
- Omitting the required reconciliations, or presenting reconciling items without supporting schedules.
- Reporting a positive unassigned fund balance in a fund other than the General Fund.
- Presenting a cash flow statement for governmental funds, or omitting one for proprietary funds.
- Including fiduciary funds in the government-wide statements.
- Treating encumbrances as GAAP expenditures or liabilities at year end.
- Overlooking deferred outflows and inflows in the net position equation.
- Mixing net position components, such as including unspent debt proceeds in net investment in capital assets.
- Overlooking component units that meet the financial accountability criteria.

**Conclusion**

Government-wide and fund financial statements give two answers to two questions. The fund statements show whether resources were raised and spent within legal and budgetary limits, and how much is available for near-term spending, using modified accrual for governmental funds. The government-wide statements show the full cost of services and the whole economic condition of the government, using full accrual with capital assets and long-term liabilities included. Reconciliations tie the two views together. For accountants and forensic examiners, the central tasks are to verify that each resource is in the proper fund, that reconciling items are supportable, that revenues and expenses are classified correctly, and that restricted resources remain intact.

**Related Topics**

- Modified Accrual Revenue and Expenditure Recognition
- Nonexchange Transactions and Grant Revenue Recognition (GASB Statement 33)
- Fund Balance Classification and Policy (GASB Statement 54)
- Fiduciary Activities and Custodial Funds (GASB Statement 84)
- Proprietary Fund Statement of Cash Flows
- Government Reporting Entity and Component Units
- Budgetary Accounting, Encumbrances, and Required Supplementary Information
- Pension and OPEB Reporting (GASB Statements 68 and 75)
- Leases and Subscription-Based Information Technology Arrangements (GASB Statements 87 and 96)
- Financial Reporting Model Improvements (GASB Statement 103)
- Federal Awards and the Uniform Guidance (2 CFR 200)
- Fraud Examination in Governmental Entities