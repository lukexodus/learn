## IFRS 18 Presentation and Disclosure in Financial Statements


### Overview and Scope

IFRS 18, *Presentation and Disclosure in Financial Statements*, was issued by the IASB in April 2024. It replaces IAS 1, *Presentation of Financial Statements*, and changes how entities structure the statement of profit or loss, report management's own performance measures, and group information in the primary financial statements and notes. It does not change recognition or measurement, so net profit, total equity, and total assets are unaffected by adoption. What changes is where amounts appear, which subtotals are reported, and what must be disclosed about them.

| Aspect | Detail |
| --- | --- |
| Effective date | Annual reporting periods beginning on or after 1 January 2027 (earlier application permitted if disclosed) |
| Transition | Retrospective application, with comparatives restated |
| Standard replaced | IAS 1 |
| Related amendments | IAS 7 (cash flows), IAS 8 (retitled *Basis of Preparation of Financial Statements*), IAS 33, IAS 34, IFRS 7, and others |
| Applies to | Entities preparing IFRS Accounting Standards financial statements. [Unverified] Jurisdictional adoption or endorsement status varies, so confirm with the local regulator or standard setter. |
| Does not change | Recognition, measurement, and the current and non-current classification of assets and liabilities |

**Key Points**

- The statement of profit or loss is divided into five categories: operating, investing, financing, income taxes, and discontinued operations.
- Two new mandatory subtotals are required: *operating profit or loss* and *profit or loss before financing and income taxes*.
- Management-defined performance measures (MPMs) must be reconciled in a single note inside the audited financial statements.
- Entities must apply stricter aggregation and disaggregation principles, including limits on opaque "other" line items.
- Entities presenting operating expenses by function must disclose specified nature-based amounts in a note.
- Unusual income and expenses must be disclosed in a note.
- Consequential amendments remove IAS 7's options for classifying interest and dividends and change the starting point of the indirect method.
- Paragraph-level details below reflect the standard as issued. Confirm against the current text, because behavior, effective dates, and later amendments can vary.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Primary financial statements | Statement of financial position, statement(s) of profit or loss and other comprehensive income (OCI), statement of changes in equity, and statement of cash flows |
| Operating category | The residual category: income and expenses not classified in any other category |
| Investing category | Income and expenses from assets that generate a return individually and largely independently of the entity's other resources |
| Financing category | Income and expenses from liabilities that raise finance, plus interest effects on certain other liabilities |
| MPM | A subtotal of income and expenses used in public communications outside the financial statements to communicate management's view of financial performance, and not specified by IFRS Accounting Standards |
| Specified main business activity | Investing in assets, or providing financing to customers, as a main business activity of the entity |
| Alternative performance measure (APM) | The securities-regulator term for a non-IFRS performance measure. MPMs are the IFRS-defined subset that must be disclosed and reconciled. |
| Unusual income or expenses | Income or expenses with limited predictive value, because similar items are not reasonably expected to recur for several future annual periods |

### Background: Why IFRS 18 Replaced IAS 1

IAS 1 listed minimum line items but did not define operating profit or require any common subtotal. Entities placed associates, interest income, foreign exchange gains, and investment property gains inside or outside "operating profit" inconsistently, so reported operating profit was hard to compare across entities. Meanwhile, entities communicated adjusted measures outside the financial statements (adjusted EBITDA, underlying profit) that were unaudited and often poorly reconciled.

IFRS 18 addresses three problems:

1. **Comparability of the income statement.** Defined categories and mandatory subtotals give users a common starting point.
2. **Transparency of performance measures.** MPMs are brought into the audited notes with reconciliations.
3. **Usefulness of grouped information.** Aggregation and disaggregation rules target uninformative "other" balances and mismatched primary statement and note detail.

### Structure of the Statement of Profit or Loss

#### Categories and Order

Income and expenses are classified into categories and presented in this order:

1. Operating
2. Investing
3. Financing
4. Income taxes
5. Discontinued operations

#### Mandatory Subtotals

$$\text{Operating profit} = \text{Revenue} - \text{Operating expenses} \pm \text{Other operating income and expenses}$$



$$\text{Profit before financing and income taxes} = \text{Operating profit} + \text{Investing category result}$$



$$\text{Profit or loss} = \text{Profit before financing and income taxes} + \text{Financing category result} - \text{Income taxes} + \text{Discontinued operations result}$$

A "profit or loss before income taxes" subtotal can be presented as an additional subtotal. It is not one of the mandated subtotals.

```mermaid
flowchart TD
    A[Revenue] --> B[Operating category]
    B --> C[Operating profit or loss - mandatory subtotal]
    C --> D[Investing category]
    D --> E[Profit or loss before financing and income taxes - mandatory subtotal]
    E --> F[Financing category]
    F --> G[Income taxes category]
    G --> H[Discontinued operations category]
    H --> I[Profit or loss - mandatory total]
    I --> J[Other comprehensive income]
    J --> K[Total comprehensive income]
```

### Classification into Categories

#### Operating Category

Operating is the residual category. It includes income and expenses that are not classified as investing, financing, income taxes, or discontinued operations. Typical items are revenue, cost of sales, selling and administrative expenses, research and development, impairment and gains or losses on assets used in operations (property, plant and equipment, intangibles, goodwill), and most remeasurement items tied to operating assets and liabilities.

#### Investing Category (Entities Without Specified Main Business Activities)

The investing category includes income and expenses from:

- Investments in associates, joint ventures, and unconsolidated subsidiaries
- Cash and cash equivalents
- Other assets that generate a return individually and largely independently of the entity's other resources, such as investment property and financial investments

It also includes incremental expenses directly attributable to acquiring or disposing of these assets (for example, transaction costs).

#### Financing Category

The financing category includes:

- All income and expenses from liabilities arising from transactions that involve only the raising of finance, such as bank borrowings and bonds, including interest and related foreign exchange effects
- Interest expense, and effects of changes in interest rates, on liabilities that do not involve only the raising of finance, such as unwinding of the discount on lease liabilities, provisions, and net defined benefit obligations, and the financing component of contract liabilities

#### Items That Require Specific Rules

| Item | Classification principle |
| --- | --- |
| Foreign exchange differences | Same category as the income and expenses from the item that gave rise to them. [Version-dependent] Operating if separating them would involve undue cost or effort. |
| Designated hedging instruments | Same category as the income and expenses from the hedged item, with gains and losses on the hedge following the hedged risk |
| Derivatives not designated as hedging instruments | Operating, unless used to manage identified risks, in which case they follow the category affected by that risk. [Version-dependent] Confirm the precise conditions. |
| Hybrid contracts with embedded derivatives | Component income and expenses follow the classification of the host and derivative as determined by the preceding principles |
| Investment property | Typically investing, because it generates returns largely independently of other resources |
| Lease interest | Financing |
| Interest income on cash and deposits | Investing |
| Share of profit of associates and joint ventures | Investing, and presented as a separate line item |
| Gains and losses on disposal of property, plant and equipment used in operations | Operating |

```mermaid
flowchart TD
    A[Income or expense item] --> B{Entity has a specified main business activity affecting this item?}
    B -- Yes --> C[Apply specified main business activity rules, generally operating]
    B -- No --> D{Discontinued operation or income tax?}
    D -- Yes --> E[Discontinued operations or income taxes category]
    D -- No --> F{Arises from associate, joint venture, cash, or asset returning independently?}
    F -- Yes --> G[Investing category]
    F -- No --> H{Arises from financing liability or interest on other liabilities?}
    H -- Yes --> I[Financing category]
    H -- No --> J[Operating category - residual]
```

### Entities with Specified Main Business Activities

Some entities invest in assets or provide financing to customers as a main business activity. For them, investing and financing income and expenses are part of the core business, so the standard routes more of them to the operating category.

| Main business activity | Effect on classification |
| --- | --- |
| Invests in particular types of assets (for example, investment entities, and some insurers and asset managers) | Income and expenses from those assets, made in the course of that main business activity, are classified in the operating category. Other investing items follow the standard rules. |
| Provides financing to customers (for example, banks and finance companies) | Income and expenses from financing activities, and from liabilities used to fund customer financing, are classified in the operating category. Cash and cash equivalent income may follow when related to customer financing. |

- The assessment is made at the level of the reporting entity, and is a matter of fact.
- A group's parent assesses at the group level. A subsidiary reporting separately assesses its own activities.
- [Version-dependent] Entities that classify financing income and expenses in the operating category may not present the second mandatory subtotal in the standard form. Confirm the presentation rule in the standard.

### Presenting Operating Expenses: Nature, Function, and the Expense Note

- An entity chooses how to present operating expense line items: by nature (for example, employee benefits, depreciation), by function (for example, cost of sales, distribution, administrative), or a combination. The choice must give the most useful structured summary of expenses. [Version-dependent] Confirm whether the standard restricts mixed presentation in specific cases.
- If any line item in the operating category is presented by function, the entity discloses in a **single note** the amounts of the following that are included in each functional line item: depreciation, amortisation, employee benefits, impairment losses and reversals, and write-downs of inventories and reversals.

This is more granular than the IAS 1 requirement to disclose totals by nature. The note must reconcile to the functional line items, so a preparer needs cost center and account-level mapping.

### Aggregation and Disaggregation

IFRS 18 sets out distinct roles for the primary financial statements and the notes:

- **Primary financial statements** provide a structured summary of recognised assets, liabilities, equity, income, expenses, and cash flows.
- **Notes** provide additional detail needed to understand the line items.

Principles:

1. Items are aggregated when they share characteristics and are separately presented when they do not. Aggregation must not obscure material information.
2. Line items must carry a meaningful label that faithfully describes the content.
3. An "other" label is used only when no more informative label can be found. If an "other" line item is material, the entity discloses information about the nature of the items within it.
4. No quantitative threshold is given for when "other" is too large. This requires judgment, and regulators have historically challenged large unexplained residuals. [Inference]

### Management-Defined Performance Measures (MPMs)

#### Definition

An MPM is a subtotal of income and expenses that meets all of the following:

- It is used in public communications outside the financial statements (for example, management commentary, press releases, investor presentations).
- It communicates management's view of an aspect of the financial performance of the entity as a whole.
- It is not a total or subtotal specified by IFRS Accounting Standards.

The following are not MPMs: ratios and non-income-statement measures (net debt, free cash flow, margins expressed as percentages), measures for individual segments, and subtotals the standard lists as common and not requiring MPM disclosure. [Version-dependent] The list includes subtotals such as gross profit or loss and profit or loss before income tax. Confirm the full list against the standard. Certain forms of communication, such as oral statements, are not treated as public communications.

#### Required Disclosures

For each MPM, the entity discloses in a **single note** within the financial statements:

1. A statement that the MPM provides management's view of performance and is not necessarily comparable with other entities' measures.
2. A description of the aspect of performance that the MPM communicates.
3. How the MPM is calculated.
4. How the MPM provides useful information.
5. A reconciliation to the most directly comparable total or subtotal specified by IFRS: operating profit or loss, profit or loss before financing and income taxes, or profit or loss. Each reconciling item is shown separately, with its income tax effect and the effect on noncontrolling interests (NCI), and an explanation of how the tax effect was determined.
6. If the MPM definition changes, or a new MPM is introduced, the entity explains the change and why, and restates comparatives.

Because the MPM note forms part of the audited financial statements, MPMs are subject to audit. This differs from US non-GAAP measures, which are outside the financial statements.

#### Labels and Faithful Representation

An MPM label must not mislead. For example, labeling a measure "underlying" or "recurring" while excluding recurring costs invites regulatory challenge.

### Unusual Income and Expenses

Unusual income and expenses are income and expenses with limited predictive value. Limited predictive value exists when it is reasonable to expect that income or expenses of a similar type and amount will not arise for several future annual reporting periods, and similar income or expenses did not arise in the preceding two annual periods. [Version-dependent] Confirm the exact test and look-back period in the standard.

The entity discloses in a single note:

- A narrative explanation of why each item is unusual
- The amount, by line item in the statement of profit or loss in which the item is included

Unusual items are not a separate category on the face of the statement, and they are not removed from operating profit.

### Other Changes: Cash Flows, EPS, Interim Reporting, and Basis of Preparation

| Area | Change |
| --- | --- |
| IAS 7, indirect method | The starting point becomes operating profit or loss, rather than profit or loss |
| IAS 7, interest and dividends | Policy choices are removed. For entities without specified main business activities: interest paid is financing, interest received is investing, dividends received are investing, dividends paid are financing. Entities with specified main business activities classify related interest and dividends in operating where the activity is part of the main business. [Version-dependent] Confirm the specific rules, including capitalised interest. |
| IAS 33, EPS | Additional per-share amounts may use totals or subtotals specified in IFRS 18. [Version-dependent] The treatment of per-share amounts based on MPMs follows the MPM requirements. Confirm against the amended IAS 33. |
| IAS 34, interim | Amendments align condensed interim statements with the new categories and subtotals and add MPM-related requirements. [Version-dependent] Confirm the exact interim disclosure requirements. |
| IAS 8 | Retitled *Basis of Preparation of Financial Statements*. IAS 1's general requirements (fair presentation, compliance statement, going concern, accrual basis) move to IAS 8, while other presentation requirements move to IFRS 18. [Version-dependent] Paragraph mapping should be confirmed. |
| IFRS 19 | Eligible subsidiaries applying the reduced-disclosure IFRS 19 apply IFRS 18's presentation requirements. [Version-dependent] Confirm current status. |

### What Carries Forward from IAS 1

- **Statement of financial position:** current and non-current classification (including the amendments on classification of liabilities and covenants) and minimum line items continue.
- **Statement of changes in equity:** the requirements continue with limited changes.
- **General features:** materiality-based aggregation, offsetting prohibition, comparative information, consistency, and frequency of reporting continue in IFRS 18 or IAS 8.
- **Notes:** the structure requirements carry forward, and material accounting policy information continues.

### Transition and Implementation

1. Apply IFRS 18 retrospectively. Restate comparatives for the statement of profit or loss, the statement of cash flows, and relevant notes.
2. In the first annual period, reconcile each line item presented for the preceding period between the amount originally reported and the restated amount.
3. For a calendar-year entity, the first annual financial statements under IFRS 18 are for the year ending 31 December 2027, with 2026 comparatives restated. The effective transition date is therefore 1 January 2026, and classification data must be available from that date.
4. A third statement of financial position is typically not required, because IFRS 18 does not alter recognised balances. [Inference] Confirm for each entity.

**Implementation Workstreams**

| Workstream | Activities |
| --- | --- |
| Chart of accounts mapping | Map each income and expense account to a category, and identify accounts that mix categories |
| Judgments | Document the assessment of specified main business activities, investing asset classification, and derivative and hedge classification |
| Systems | Support new subtotals, function-to-nature reporting for the expense note, and MPM data capture |
| Investor communications | Inventory all public measures, test them against the MPM definition, and prepare reconciliations |
| Covenants and compensation | Identify contracts referencing "operating profit" or "EBIT" and assess the effect of redefinition |
| Controls and audit | Add controls over classification, MPM completeness, and unusual item identification |

### Comparison: IAS 1, IFRS 18, and US GAAP

| Topic | IAS 1 | IFRS 18 | US GAAP |
| --- | --- | --- | --- |
| Operating profit | Not defined | Defined mandatory subtotal | Not defined |
| Income statement categories | None required | Five defined categories | None required. SEC Regulation S-X Rule 5-03 captions apply to registrants. |
| Performance measures | Regulator-driven APM rules outside the financial statements | MPM note inside audited financial statements | Non-GAAP measures under Regulation G and S-K Item 10(e), outside the financial statements |
| Expense analysis | Nature note required if presented by function | Specified nature amounts per functional line item | Disaggregation under ASU 2024-03 for public business entities |
| Unusual items | Material items disclosed separately | Dedicated note for unusual income and expenses | Unusual or infrequent items presented separately or disclosed |
| Cash flow interest and dividends | Policy choices | Fixed classification | Fixed classification |
| Aggregation guidance | General materiality principles | Explicit aggregation and disaggregation principles | Spread across topics |

### Worked Examples

All amounts are in thousands of currency units (CU). Assume a 25% tax rate where relevant.

#### Example 1: Classification into Categories and Subtotals

An entity with no specified main business activity reports the following for the year.

| Item | Amount |
| --- | --- |
| Revenue | 10,000 |
| Cost of sales | (6,000) |
| Selling and administrative expenses | (2,000) |
| Gain on disposal of production equipment | 90 |
| Share of profit of an associate | 150 |
| Interest income on cash deposits | 60 |
| Fair value gain on investment property | 70 |
| Interest expense on bank borrowings | (200) |
| Foreign exchange gain on the foreign-currency borrowings | 40 |
| Interest on lease liabilities | (80) |
| Net interest on defined benefit obligation | (30) |
| Loss on interest rate swap (not designated, used to manage interest rate risk on the borrowings) | (25) |
| Income tax expense | (500) |

**Computation**

$$\text{Operating profit} = 10{,}000 - 6{,}000 - 2{,}000 + 90 = 2{,}090$$



$$\text{Investing result} = 150 + 60 + 70 = 280$$



$$\text{Profit before financing and income taxes} = 2{,}090 + 280 = 2{,}370$$



$$\text{Financing result} = -200 + 40 - 80 - 30 - 25 = -295$$



$$\text{Profit before income taxes} = 2{,}370 - 295 = 2{,}075$$



$$\text{Profit} = 2{,}075 - 500 = 1{,}575$$

**Output**

| Statement of profit or loss | Amount |
| --- | --- |
| **Operating category** |  |
| Revenue | 10,000 |
| Cost of sales | (6,000) |
| Selling and administrative expenses | (2,000) |
| Gain on disposal of production equipment | 90 |
| **Operating profit** | **2,090** |
| **Investing category** |  |
| Share of profit of an associate | 150 |
| Interest income on cash deposits | 60 |
| Fair value gain on investment property | 70 |
| **Profit before financing and income taxes** | **2,370** |
| **Financing category** |  |
| Interest on borrowings, with related exchange and swap effects, net | (185) |
| Interest on lease liabilities | (80) |
| Net interest on defined benefit obligation | (30) |
| Profit before income taxes (optional subtotal) | 2,075 |
| **Income taxes** | (500) |
| **Profit** | **1,575** |

The net financing line for borrowings is $-200 + 40 - 25 = -185$. Under IAS 1, an entity could present "profit from operations" including the associate and the investment property gain, giving $2{,}090 + 150 + 70 = 2{,}310$. Under IFRS 18, operating profit is 2,090, which is 220 lower than that presentation, with no change in profit.

#### Example 2: Entity That Provides Financing to Customers

A finance company has financing to customers as a specified main business activity.

| Item | Amount |
| --- | --- |
| Interest income on customer loans | 900 |
| Interest expense on funding liabilities | (400) |
| Fee income | 100 |
| Staff and administrative expenses | (250) |
| Impairment losses on loans | (60) |

$$\text{Operating profit} = 900 - 400 + 100 - 250 - 60 = 290$$

**Output**

All five items are in the operating category because they arise in the course of providing financing to customers, so operating profit is 290. An entity without that main business activity would place the funding liability interest in the financing category and report a different operating profit. [Version-dependent] Confirm how the standard treats the second mandatory subtotal when financing is classified as operating.

#### Example 3: Expenses by Function with Required Nature Note

The entity presents operating expenses by function (CU thousands).

| Function line | Total | Depreciation and amortisation | Employee benefits | Impairment and write-downs |
| --- | --- | --- | --- | --- |
| Cost of sales | 6,000 | 450 | 1,500 | 80 |
| Distribution | 700 | 60 | 300 | 0 |
| Administrative | 1,300 | 190 | 900 | 20 |
| **Total** | **8,000** | **700** | **2,700** | **100** |

**Output**

The single note shows, for each functional line, the amounts of depreciation, amortisation, employee benefits, and impairment and inventory write-downs included. The column totals (700, 2,700, 100) must reconcile to the corresponding amounts in the financial statements, such as the depreciation charge in the property, plant and equipment note.

#### Example 4: MPM Reconciliation

Management publishes "Adjusted operating profit" in its earnings release. It starts from IFRS 18 operating profit of 2,090 and:

- Adds back restructuring costs of 120 (incurred in a subsidiary in which noncontrolling interests hold 20%)
- Adds back acquisition-related costs of 40
- Deducts the gain on disposal of production equipment of 90

**Output: MPM Note**

| Reconciling item | Before tax | Income tax effect | NCI effect | After tax and NCI |
| --- | --- | --- | --- | --- |
| Operating profit (IFRS 18 subtotal) | 2,090 |  |  |  |
| Add: restructuring costs | 120 | (30.0) | (18.0) | 72.0 |
| Add: acquisition-related costs | 40 | (10.0) | 0 | 30.0 |
| Less: gain on disposal of equipment | (90) | 22.5 | 0 | (67.5) |
| **Adjusted operating profit (MPM)** | **2,160** | **(17.5)** | **(18.0)** | **34.5** |

Check: $70 - 17.5 - 18.0 = 34.5$. The NCI effect on restructuring is $20\% \times (120 - 30) = 18.0$. The note must also state why the measure is useful, how it is calculated, and any change from the prior period. Removing the gain as well as the costs is a balanced adjustment. Adjusting only for costs would be a one-sided measure that invites challenge.

#### Example 5: Unusual Income and Expenses

The entity reports three candidate items in administrative expenses.

| Item | Amount | Assessment |
| --- | --- | --- |
| Litigation settlement from a one-off patent dispute | 120 | Likely unusual. No similar item in the past two years and none expected for several years. [Inference] |
| Restructuring costs | 120 | Likely not unusual if similar charges arose in each of the past three years. Recurring restructuring programs have predictive value. |
| Impairment of a single obsolete plant | 60 | Judgment required based on history and plans |

**Output**

The note discloses the litigation settlement as unusual, explains why, and states that the 120 is included in "Administrative expenses." The entity documents its reasoning for the restructuring and impairment items, because inconsistent treatment across periods is a red flag.

#### Example 6: Cash Flow Classification Change (IAS 7 Amendments)

Assume the entity previously classified interest paid, interest received, and dividends received as operating cash flows.

| Item | Amount |
| --- | --- |
| Cash generated from operations before tax and interest | 3,000 |
| Income taxes paid | (450) |
| Interest paid | (230) |
| Interest received | 55 |
| Dividends received from associate | 40 |

Under the previous policy:

$$\text{Operating cash flow} = 3{,}000 - 450 - 230 + 55 + 40 = 2{,}415$$

Under the amended IAS 7:

$$\text{Operating cash flow} = 3{,}000 - 450 = 2{,}550$$

**Output**

| Category | Previous policy | Amended IAS 7 | Change |
| --- | --- | --- | --- |
| Operating | 2,415 | 2,550 | +135 |
| Investing (interest and dividends received) | 0 | 95 | +95 |
| Financing (interest paid) | 0 | (230) | (230) |
| Net effect | 2,415 | 2,415 | 0 |

Operating cash flow rises by 135 ($230 - 95$) with no change in total cash. Metrics such as cash conversion, free cash flow, and covenant ratios built on operating cash flow need recalibration.

#### Example 7: Transition Restatement of the Comparative Period

The entity's 2026 originally reported profit and subtotals under IAS 1 are restated under IFRS 18 for its 2027 annual financial statements.

| Line | 2026 as originally reported | Reclassification | 2026 restated |
| --- | --- | --- | --- |
| Profit from operations (entity-defined) | 2,310 |  |  |
| Remove share of profit of an associate |  | (150) |  |
| Remove fair value gain on investment property |  | (70) |  |
| **Operating profit (IFRS 18)** |  |  | **2,090** |
| Profit for the year | 1,575 | 0 | 1,575 |

**Output**

The reconciliation required in the first IFRS 18 period shows that only classification changed. Profit for the year is identical, and the reconciliation provides an audit trail from the old subtotal to the new one.

### Forensic Accounting Perspective

Because IFRS 18 defines categories largely through judgment (what counts as a main business activity, whether an asset returns independently, which derivatives manage identified risks), classification itself becomes a manipulation vector.

**Common Manipulation Patterns**

| Red Flag | Possible Manipulation | Investigative Test |
| --- | --- | --- |
| Entity asserts a specified main business activity to move investing or financing items into operating | Inflating operating profit or smoothing it with investment gains | Compare the assertion to the business model, segment disclosures, revenue sources, and peers. Test consistency across periods and subsidiaries. |
| Gains classified as operating while losses sit in investing or financing | Asymmetric classification | Tabulate gains and losses by category over several years |
| Derivative gains placed in operating and losses in financing, or vice versa | Selective presentation | Review hedging documentation and risk management policies |
| Large or growing "other" line items | Obscuring material items | Request the breakdown, compare it to materiality, and test aggregation labels |
| Frequent "unusual" items or inconsistent unusual-item treatment | Portraying recurring costs as one-time | Trace the same cost type across a multi-year history |
| MPMs that exclude normal, recurring operating expenses | Overstating sustainable performance | Compare MPMs to IFRS subtotals, test consistency of adjustments, and review tax and NCI effects for reasonableness |
| MPM definitions that change when results deteriorate | Cherry-picking | Compare definitions across periods, and test restated comparatives |
| Reclassification of costs between functional lines | Inflating gross margin | Analyze the expense note, trend nature-based totals against revenue, and review allocation drivers |
| Operating cash flow improved by the new IAS 7 classification, and then used in compensation or covenant metrics | Metric inflation without economic change | Recompute under the old policy and compare, and review contract definitions |
| Weak restated comparatives or missing transition reconciliations | Masking the effects of reclassification | Re-perform the reconciliation from original to restated amounts |

**Audit and Investigation Procedures**

1. Obtain the account-to-category mapping and test a sample of accounts against the classification principles.
2. Evaluate documentation supporting any specified main business activity assertion, and test its consistency with strategy, board materials, and external descriptions.
3. Review hedge designation documents and risk management policies to verify the category of derivative and foreign exchange effects.
4. Inventory all public communications (earnings releases, investor decks, management commentary) and test every income-based subtotal for MPM status.
5. Recompute each MPM reconciliation, including the tax and NCI effects, and test whether adjustments are symmetric (gains and losses treated alike).
6. Test the unusual-items note against a multi-year history and board or management approvals of non-recurring programs.
7. Reconcile function-based line items to the expense note and the underlying fixed asset, payroll, and inventory records.
8. Rebuild the transition reconciliation for the comparative period.
9. Quantify sensitivity of key ratios (operating margin, EBIT-based leverage, cash conversion) to alternative classifications.

**Conclusion**

IFRS 18 leaves recognition and measurement unchanged but restructures the income statement into defined categories with mandatory operating and pre-financing subtotals, brings management performance measures into the audited notes, tightens aggregation, and adds expense and unusual-item disclosures. Related changes to IAS 7 fix the classification of interest and dividends. The benefit to users is comparability, but the framework depends on judgments about categories, main business activities, derivatives, and unusual items. Preparers need account-level mapping and strong controls, and auditors and forensic examiners should focus on consistency, symmetry, and the reconciliation trail from old to new presentation.

**Related Topics**

- Presentation of financial statements under IAS 1 and US GAAP
- Statement of cash flows classification and IAS 7 amendments
- Non-GAAP measures, APMs, and SEC Regulation G
- ASU 2024-03 expense disaggregation disclosures
- Segment reporting and the relationship to MPMs
- Hedge accounting and classification of derivative gains and losses
- Equity method accounting and associate income presentation
- Earnings per share and additional per-share amounts
- IFRS 19 reduced disclosures for eligible subsidiaries
- Forensic analysis of earnings quality and metric manipulation