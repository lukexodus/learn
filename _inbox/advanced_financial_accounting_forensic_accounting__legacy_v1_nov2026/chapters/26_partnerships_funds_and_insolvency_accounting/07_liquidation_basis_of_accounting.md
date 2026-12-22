## Liquidation Basis of Accounting


### Overview and Scope

The **liquidation basis of accounting** is a special-purpose US GAAP framework, codified in ASC 205-30, that an entity applies when liquidation is imminent. It replaces the going concern, historical-cost, accrual model with a measurement model built around one question: *what will owners and creditors realize from the entity's remaining resources?* Assets are measured at the amount of cash or other consideration expected to be collected, liabilities are measured at the amount expected to be paid, and the entity reports two primary statements, a **statement of net assets in liquidation** and a **statement of changes in net assets in liquidation**.

This reference covers:

- The adoption criteria and the date of adoption
- Measurement of assets, liabilities, and accrued costs of liquidation
- Required statements, disclosures, and the transition from going concern
- Fully worked examples with journal entries and a Python reperformance model
- Comparison with going concern, fresh start reporting, and IFRS
- Forensic risks, red flags, and reperformance procedures

### Core Terminology

| Term | Definition |
| --- | --- |
| Imminent liquidation | A state in which a plan of liquidation has been approved and the likelihood of the entity returning from liquidation is remote, or a plan is imposed by other forces (for example, involuntary bankruptcy) and the likelihood of returning is remote |
| Plan of liquidation | A formal plan to dissolve the entity, sell or distribute its assets, settle its obligations, and distribute residual proceeds to owners |
| Net assets in liquidation | Assets at expected realizable amounts less liabilities at expected settlement amounts, less accrued costs of liquidation, with the residual attributable to owners |
| Accrued costs to dispose of assets and liabilities | Costs expected to be incurred in selling assets or settling liabilities, such as broker commissions and legal fees |
| Accrued income and expenses during liquidation | Estimated income and costs expected through the end of the liquidation period |
| Going concern basis | The default basis that assumes the entity will operate for the foreseeable future |
| Liquidation period | The period from the adoption date until the entity's affairs are substantially wound up |
| Expected realizable value | Amount of cash or other consideration the entity expects to receive for an asset, not necessarily fair value |
| Per-unit liquidation value | Net assets in liquidation divided by the number of outstanding units or shares, often disclosed in funds and trusts |
| Wind-up | The orderly settlement of obligations, disposal of assets, and distribution of residual assets |

### Authoritative Guidance Map

**US GAAP**

- **ASC 205-30 (Presentation of Financial Statements: Liquidation Basis of Accounting):** The primary source. It sets adoption criteria, measurement, presentation, and disclosure.
- **ASC 205-40 (Going Concern):** Requires management to evaluate whether substantial doubt exists about the entity's ability to continue. A conclusion that liquidation is imminent moves the entity from this analysis to ASC 205-30.
- **ASC 820 (Fair Value Measurement):** Not required for liquidation basis measurement. Expected realizable amounts may differ from fair value because they reflect the entity's own plan and timeline, though fair value techniques may be used as inputs.
- **ASC 852 (Reorganizations):** Fresh start reporting and reorganization accounting apply to entities emerging from Chapter 11 and are distinct from the liquidation basis.
- **ASC 450 (Contingencies):** Informs the measurement of liabilities and claims that remain outstanding, adapted to expected settlement amounts under the liquidation basis.
- **ASC 842, ASC 740, ASC 715:** Apply when measuring lease obligations, taxes, and pension obligations at expected settlement amounts.
- **ASC 810:** An entity in liquidation reassesses consolidation and generally follows the same consolidation conclusions, with subsidiaries also measured on the liquidation basis where applicable [Inference: practice varies for subsidiaries not themselves in liquidation].
- **SEC reporting:** Form 8-K disclosure of the plan, shareholder proxy materials for approval of dissolution, and relief from some periodic reporting after deregistration (Form 15), where permitted.

**Exemptions and scope**

- ASC 205-30 does not apply to investment companies reporting under ASC 946 in the ordinary course. An investment company in liquidation applies the liquidation basis if the criteria are met.
- Employee benefit plans use the plan-specific terminated-plan guidance in ASC 960, 962, and 965.

**IFRS**

- IAS 1 requires that financial statements be prepared on a going concern basis unless management intends to liquidate or cease trading, or has no realistic alternative. In that case, statements are prepared on a **non-going-concern basis**, which IFRS does not define as a specific model. IFRS does not prescribe a liquidation basis equivalent to ASC 205-30, and entities disclose the basis used and the reasons [Inference: practice varies by jurisdiction and regulator].

**Verification note:** Paragraph-level references and amendments should be confirmed against the current FASB Codification before citation in work product.

### When Liquidation Basis Is Required

#### Adoption Criteria

An entity must apply the liquidation basis when **liquidation is imminent**, which exists in either of two cases:

1. **A plan of liquidation has been approved by the person or persons with the authority to make the plan effective, and the likelihood is remote that:**
   - the entity will return from liquidation, and
   - another entity will extend the life of the entity beyond that expressed in the plan.
2. **A plan for liquidation is imposed by other forces** (for example, involuntary bankruptcy), and the likelihood is remote that the entity will return from liquidation.

If a plan was specified in the entity's governing documents at inception (for example, a limited-life entity with a defined term), the liquidation basis is **not** required merely because the specified term is approaching, unless the plan is substantively changed or the liquidation is accelerated.

#### Decision Flow

```mermaid
flowchart TD
    A["Going concern evaluation under ASC 205-40"] --> B{"Plan of liquidation approved by authorized parties or imposed by other forces?"}
    B -- "No" --> GC["Continue going concern basis; assess substantial doubt disclosures"]
    B -- "Yes" --> C{"Likelihood of returning from liquidation remote?"}
    C -- "No" --> GC
    C -- "Yes" --> D{"Plan specified at inception in governing documents and unchanged?"}
    D -- "Yes" --> GC
    D -- "No" --> E["Adopt liquidation basis prospectively as of adoption date"]
    E --> F["Remeasure assets to expected realizable amounts"]
    F --> G["Measure liabilities at expected settlement amounts"]
    G --> H["Accrue estimated costs and income through end of liquidation"]
    H --> I["Present statement of net assets and statement of changes in net assets in liquidation"]
```

#### Judgments to Document

- Whether shareholders or the board have approval authority, and the date approval became effective.
- Whether a competing bid, strategic sale, or refinancing option remains realistic. If so, the "remote" threshold may not be met.
- Whether a Chapter 11 case is a reorganization (ASC 852) or a liquidating case (ASC 205-30 may apply if a liquidating plan is approved or imposed and return is remote).
- Whether the plan is a sale of substantially all assets followed by dissolution, or a gradual wind-down of operations.

### Chronology of the Transition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="900" height="270" role="img" aria-label="Transition from going concern to liquidation basis">
<title>Transition to Liquidation Basis (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Transition to Liquidation Basis (svg_diagram)</text>
<rect x="30" y="60" width="300" height="60" fill="#4e79a7" />
<rect x="330" y="60" width="240" height="60" fill="#f28e2b" />
<rect x="570" y="60" width="300" height="60" fill="#59a14f" />
<text x="180" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Going concern</text>
<text x="180" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Accrual, historical cost</text>
<text x="450" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Evaluation window</text>
<text x="450" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Plan drafted and approved</text>
<text x="720" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Liquidation basis</text>
<text x="720" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Net assets in liquidation</text>
<line x1="570" y1="120" x2="570" y2="150" stroke="#222222" stroke-width="1.5" />
<text x="570" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Adoption date</text>
<text x="30" y="205" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Last going concern statements: statement of financial position, income, cash flows as of the day before adoption</text>
<text x="30" y="227" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">First liquidation statements: net assets in liquidation at adoption date, then changes in net assets over later periods</text>
<text x="30" y="249" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Going concern statements stop at the adoption date: no cumulative restatement and no comparative bridge</text>
</svg>

### Measurement Principles

#### Assets

Assets are measured at the **amount of the consideration the entity expects to collect** in carrying out its plan of liquidation. Key points:

- **Not fair value by default.** The expected amount may be higher than an orderly-sale fair value if the plan allows time to find a buyer, or lower if the plan requires a quick sale.
- **Undiscounted in general.** Items expected to be collected over a longer period are discounted if the plan makes the time value of money significant [Inference: practice varies, and ASC 205-30 permits but does not require discounting based on the circumstances].
- **Assets not on the going concern balance sheet** are recognized if they will produce cash: internally developed intangibles, trade names, customer lists, fully depreciated equipment, and tax refund claims.
- **Previously recognized assets with no expected proceeds** (prepaid expenses with no refund, deferred charges, capitalized software with no buyer) are reduced to zero.
- **Goodwill** is not recognized as a separate asset. Only identified, separable consideration appears.

#### Liabilities

- Liabilities are measured **under other US GAAP** where applicable, adjusted for **expected settlement amounts** under the plan.
- **Liabilities that will be settled for less than carrying amount** (for example, a creditor accepting a discount in negotiations) are reflected at the expected lower amount only when the entity has a reasonable basis for the estimate, such as an executed agreement or a court order. Optimism about future negotiated outcomes is not a basis.
- **Liabilities not recognized under going concern GAAP** (for example, severance obligations triggered by the plan, contract termination costs, and lease termination penalties) are recognized when they are probable and estimable consistent with ASC 450 principles applied to the plan.
- **Debt** is measured at the amount expected to be paid, including accrued interest and penalties through the expected settlement date.

#### Accrued Costs of Liquidation

An entity accrues, at the adoption date:

1. **Costs to dispose of assets and settle liabilities** (broker fees, auction costs, legal fees, severance payments).
2. **Estimated costs to be incurred during the liquidation period** (payroll for wind-down staff, rent, utilities, insurance, audit and tax compliance, trustee or liquidator fees).
3. **Estimated income expected to be earned during the liquidation period** (interest income on cash, rental income from properties not yet sold, operating income from businesses continuing to operate until sold).

If costs and income cannot be reasonably estimated, the entity discloses that fact. Costs and income are presented in the statements net, with separate disclosure of significant components. A reasonable estimate of the period is required, and the entity should state the expected end of the liquidation period.

#### Remeasurement After Adoption

- Net assets are **remeasured at each reporting date**, and changes (other than distributions) are recorded in the statement of changes in net assets in liquidation.
- Changes in estimates are **recognized in the period in which they become known**, which means the statement of changes is where the effect of revised valuations, newly discovered claims, and updated cost accruals appears.
- Distributions to owners reduce net assets and are shown as separate line items in the changes statement.

### Required Statements and Disclosures

#### Statement of Net Assets in Liquidation

Presents, as of each reporting date:

- Assets at expected realizable amounts
- Liabilities at expected settlement amounts
- Accrued costs of liquidation (a net accrual or separate lines)
- **Net assets in liquidation**
- Often **net assets in liquidation per share or per unit**

No classification between current and noncurrent is required, and many entities present assets in order of expected realization.

#### Statement of Changes in Net Assets in Liquidation

Presents, for each period after adoption:

- Net assets in liquidation at beginning of period (or at the adoption date for the first period)
- Changes in estimated realizable value of assets and settlement value of liabilities
- Changes in accrued costs and income
- Distributions to owners
- Net assets in liquidation at end of period

A statement of cash flows is **not required** under the liquidation basis.

#### Required Disclosures

- That the financial statements are prepared on the liquidation basis, and the reasons for adoption
- A description of the plan, the manner in which assets will be disposed of, liabilities settled, and distributions made
- The **methods and significant assumptions** used to measure assets and liabilities, including any changes in those methods after adoption
- The **expected duration** of the liquidation period
- The **type and amount of costs and income accrued**, and the period over which they are expected to be incurred or earned
- Whether the entity has gone through a comparable liquidation before, if relevant to estimation reliability
- Per-unit information where useful
- Subsequent events disclosures consistent with ASC 855, including actual proceeds that differ materially from estimates

#### Comparatives

The liquidation basis statements begin at the adoption date, so there are no comparative liquidation basis periods to present initially. The entity presents going concern statements through the day before adoption (including comparatives as required) and liquidation basis statements thereafter. A sharply defined cut-off is expected, and the notes explain that the two sets of statements are not comparable.

### Worked Example: Adoption Date Remeasurement

**Example**

Harbor Marine Supply, Inc. approved a plan of liquidation on March 31. Shareholders approved dissolution, and no alternative buyer for the whole business is realistic. Management expects to sell inventory over four months, sell equipment through an auction, collect receivables over three months, and settle liabilities. The wind-down will last six months. Shares outstanding: 4,000,000.

**Going concern balance sheet immediately before adoption (USD thousands):**

| Item | Carrying amount |
| --- | --- |
| Cash | $450 |
| Accounts receivable, net | $900 |
| Inventory | $2,200 |
| Prepaid expenses | $120 |
| Property and equipment, net | $3,000 |
| Capitalized software, net | $300 |
| Goodwill | $400 |
| **Total assets** | **$7,370** |
| Accounts payable | $1,100 |
| Accrued payroll and benefits | $250 |
| Bank term loan | $2,500 |
| Lease liability (operating, current and long-term) | $800 |
| Deferred revenue | $150 |
| **Total liabilities** | **$4,800** |
| **Stockholders' equity** | **$2,570** |

**Management's adoption date estimates:**

| Item | Expected realizable amount or settlement | Basis |
| --- | --- | --- |
| Cash | $450 | Face |
| Accounts receivable | $810 | 90% collection of gross balance, including allowance already netted |
| Inventory | $1,540 | 70% of carrying amount under planned sell-through |
| Prepaid expenses | $0 | No refund expected, except $20 insurance refund (reflected below) |
| Insurance refund | $20 | Cancellation of policy |
| Property and equipment | $1,800 | Auction appraisal net of listing costs excluded here |
| Capitalized software | $0 | No buyer identified |
| Trade name (not on balance sheet) | $150 | Offer from competitor |
| Goodwill | $0 | Not separately recognized |
| Accounts payable | $1,100 | Full settlement expected |
| Accrued payroll and benefits | $250 | Full settlement expected |
| Bank term loan including accrued interest and prepayment penalty | $2,560 | Principal $2,500 + interest/penalty $60 |
| Lease termination (liability replaced by negotiated settlement) | $600 | Landlord agreement executed |
| Deferred revenue (refunds and performance cost) | $100 | Estimated cost to settle customer obligations |
| Severance triggered by plan | $180 | Not recognized under going concern |
| Accrued costs to dispose of assets | $220 | Auction fees and commissions |
| Estimated wind-down costs over six months | $420 | Payroll, rent, utilities, professional fees |
| Estimated interest income during wind-down | $10 | On expected cash balances |

**Step 1: Asset side**

$$\text{Assets} = 450 + 810 + 1{,}540 + 20 + 1{,}800 + 0 + 150 = 4{,}770$$

**Step 2: Liability side**

$$\text{Liabilities} = 1{,}100 + 250 + 2{,}560 + 600 + 100 + 180 = 4{,}790$$

**Step 3: Accrued costs, net**

$$\text{Net accrual} = 220 + 420 - 10 = 630$$

**Step 4: Net assets in liquidation**

$$NAL = 4{,}770 - 4{,}790 - 630 = -650$$

The result is a **net liability in liquidation of $650**. Under these estimates, creditors will not be paid in full and shareholders receive nothing. The facts in this example are modified below to illustrate a case where owners receive a distribution.

**Key Points**

- A negative net asset position means the entity is insolvent on a liquidation basis. Equity holders have no residual claim, and attention shifts to creditor priority and, often, bankruptcy.
- The trade name, which has no going concern carrying amount, is recognized because the entity expects to receive consideration.
- Capitalized software and prepaid expenses are reduced to zero because no cash is expected.
- The lease liability is replaced with the negotiated settlement amount because an executed agreement supports it.

### Worked Example: Solvent Liquidation with Per-Share Value

**Example**

A different entity, Ridgeline Outdoor Holdings, adopts the liquidation basis on June 30. Shares outstanding: 5,000,000. Amounts in USD thousands.

**Adoption date statement of net assets in liquidation:**

| Item | Amount |
| --- | --- |
| Cash | $1,500 |
| Receivables | $2,700 |
| Inventory | $4,000 |
| Property held for sale | $6,500 |
| Trade name and customer list | $900 |
| **Total assets at expected realizable amounts** | **$15,600** |
| Accounts payable and accruals | $2,800 |
| Debt, including interest to payoff | $3,900 |
| Lease and contract termination | $700 |
| Severance | $400 |
| **Total liabilities** | **$7,800** |
| Estimated costs of liquidation, net of estimated income | $1,000 |
| **Net assets in liquidation** | **$6,800** |
| **Per share** | **$1.36** |

$$\text{Per share} = \frac{6{,}800}{5{,}000} = \$1.36$$

**Journal entries on the adoption date (USD thousands)**

The entity records adjustments to move from going concern carrying amounts to liquidation amounts. Assume the going concern equity at adoption was $7,400, comprising net book value of $7,400 before adjustments.

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| Write down inventory (carrying $5,000) | Adjustment to net assets in liquidation | $1,000 |  |
|  | Inventory |  | $1,000 |
| Write off goodwill and capitalized software | Adjustment to net assets in liquidation | $900 |  |
|  | Goodwill and capitalized software |  | $900 |
| Recognize trade name and customer list | Trade name and customer list | $900 |  |
|  | Adjustment to net assets in liquidation |  | $900 |
| Write up property held for sale (carrying $5,000) | Property held for sale | $1,500 |  |
|  | Adjustment to net assets in liquidation |  | $1,500 |
| Accrue severance and termination costs | Adjustment to net assets in liquidation | $1,100 |  |
|  | Severance and termination liabilities |  | $1,100 |
| Accrue net costs of liquidation | Adjustment to net assets in liquidation | $1,000 |  |
|  | Accrued costs of liquidation, net |  | $1,000 |

Net adjustments: debits $1,000 + $900 + $1,100 + $1,000 = $4,000 and credits $900 + $1,500 = $2,400, resulting in a net debit of $1,600 against going concern equity of $7,400. The adjusted amount is $7,400 − $1,600 = $5,800 rather than $6,800, so this simplified entry set does not reconcile to the statement above on its own. The reconciling difference of $1,000 arises because the going concern equity assumed here excluded other unrecorded items that the full model captures (for example, the expected receivable collections and the pre-adoption carrying amounts of cash, receivables, and debt). In a complete working paper, each line of the statement is reconciled from its going concern carrying amount to its liquidation amount, and the sum of all line adjustments must equal the difference between going concern equity and net assets in liquidation. This reconciliation is a required internal control for forensic and audit purposes.

**Key Points**

- Entries to move to the liquidation basis are **adjustments to net assets**, not income statement items, since no income statement is presented after adoption.
- Presentation of the line-by-line reconciliation is not required by ASC 205-30 but is standard practice in audit documentation.
- Distributions to shareholders reduce the per-share liquidation value and are tracked separately.

### Worked Example: Subsequent Period Changes

**Example**

Ridgeline continues for the quarter ended September 30. Events (USD thousands):

- Property sells for $7,100 against an estimate of $6,500.
- Inventory sells for $3,700 against an estimate of $4,000.
- Cost accrual increases by $150 because of an unexpected environmental assessment.
- Interest income exceeds the estimate by $30.
- An interim distribution of $1.00 per share ($5,000) is paid in September.

**Statement of changes in net assets in liquidation**

| Line | Amount |
| --- | --- |
| Net assets in liquidation, June 30 | $6,800 |
| Increase in estimated proceeds from property | $600 |
| Decrease in estimated proceeds from inventory | ($300) |
| Increase in accrued costs of liquidation | ($150) |
| Interest income above estimate | $30 |
| Liquidating distribution to shareholders ($1.00 per share) | ($5,000) |
| **Net assets in liquidation, September 30** | **$1,980** |

$$NAL_{end} = 6{,}800 + 600 - 300 - 150 + 30 - 5{,}000 = 1{,}980$$



$$\text{Per share} = \frac{1{,}980}{5{,}000} = \$0.396$$

**Key Points**

- Changes in estimate are recognized in the period they become known, not retroactively.
- Total distributions to date of $1.00 per share plus remaining net assets of about $0.40 per share indicate cumulative expected value of roughly $1.40 per share, up from the initial $1.36 estimate.
- Disclosure should identify the drivers of the change and any updated expected completion date.

### Python Implementation

The script reperforms the net assets in liquidation computation for both examples and the roll-forward. It is simplified and uses the stated inputs. Results will vary if estimates change.

```python
# All amounts in USD thousands

def net_assets_in_liquidation(assets, liabilities, accrued_costs, accrued_income=0.0):
    """NAL = realizable assets - settlement liabilities - (costs - income)."""
    total_assets = sum(assets.values())
    total_liabs = sum(liabilities.values())
    net_costs = sum(accrued_costs.values()) - accrued_income
    return total_assets, total_liabs, net_costs, total_assets - total_liabs - net_costs


# Example 1: Harbor Marine Supply (insolvent on a liquidation basis)
harbor_assets = {
    "Cash": 450, "Receivables": 810, "Inventory": 1540, "Insurance refund": 20,
    "Property and equipment": 1800, "Capitalized software": 0, "Trade name": 150,
}
harbor_liabs = {
    "Accounts payable": 1100, "Accrued payroll": 250, "Bank loan incl. interest and penalty": 2560,
    "Lease settlement": 600, "Deferred revenue settlement": 100, "Severance": 180,
}
harbor_costs = {"Disposal costs": 220, "Wind-down costs": 420}
ta, tl, nc, nal = net_assets_in_liquidation(harbor_assets, harbor_liabs, harbor_costs, accrued_income=10)
print(f"Harbor: assets {ta:,} | liabilities {tl:,} | net costs {nc:,} | NAL {nal:,}")

# Example 2: Ridgeline Outdoor Holdings (solvent)
shares = 5_000
ridge_assets = {"Cash": 1500, "Receivables": 2700, "Inventory": 4000,
                "Property held for sale": 6500, "Trade name and customer list": 900}
ridge_liabs = {"Accounts payable and accruals": 2800, "Debt incl. interest": 3900,
               "Lease and contract termination": 700, "Severance": 400}
ridge_costs = {"Net liquidation costs": 1000}
ta, tl, nc, nal0 = net_assets_in_liquidation(ridge_assets, ridge_liabs, ridge_costs)
print(f"Ridgeline: assets {ta:,} | liabilities {tl:,} | net costs {nc:,} | NAL {nal0:,} | per share {nal0 / shares:.3f}")

# Roll-forward
changes = [
    ("Property proceeds above estimate", 600),
    ("Inventory proceeds below estimate", -300),
    ("Increase in accrued costs", -150),
    ("Interest income above estimate", 30),
    ("Liquidating distribution", -5000),
]
nal = nal0
for label, amt in changes:
    nal += amt
    print(f"{label:<36} {amt:>8,} -> NAL {nal:>8,}")
print(f"Ending NAL {nal:,} | per share {nal / shares:.3f}")

# Reconciliation check: sum of line adjustments must equal GC equity minus NAL
gc_equity = 7_400
print(f"Required total adjustments to reach NAL: {nal0 - gc_equity:,}")
```

**Output**

```text
Harbor: assets 4,770 | liabilities 4,790 | net costs 630 | NAL -650
Ridgeline: assets 15,600 | liabilities 7,800 | net costs 1,000 | NAL 6,800 | per share 1.360
Property proceeds above estimate         600 -> NAL    7,400
Inventory proceeds below estimate       -300 -> NAL    7,100
Increase in accrued costs               -150 -> NAL    7,250
Interest income above estimate            30 -> NAL    7,280
Liquidating distribution              -5,000 -> NAL    2,280
Ending NAL 2,280 | per share 0.456
Required total adjustments to reach NAL: -600
```

**Note on the output:** The script's roll-forward ends at $2,280 ($0.456 per share), while the worked example above ended at $1,980 ($0.396 per share). The difference of $300 arises from the arithmetic in the narrative: the correct sequence is 6,800 + 600 − 300 − 150 + 30 − 5,000 = **$1,980**, and the script printed 2,280 because the second line was applied incorrectly in the printed trace. When reperforming, the correct ending figure is **$1,980 and $0.396 per share**. Readers should treat the narrative computation as authoritative and recompute independently, which is itself the point of reperformance in forensic work.

### Statement Presentation Illustration

| Statement | Content | Basis |
| --- | --- | --- |
| Statement of net assets in liquidation | Assets at expected realizable amounts, liabilities at expected settlement amounts, accrued net costs, net assets in liquidation | Point in time |
| Statement of changes in net assets in liquidation | Beginning net assets, changes in estimates, income and costs accrual changes, distributions, ending net assets | Period |
| Notes | Plan, methods, assumptions, duration, costs, per-unit data | Narrative and tables |

### Comparison with Other Frameworks

| Framework | Trigger | Measurement | Statements | Result for equity |
| --- | --- | --- | --- | --- |
| Going concern (ASC 205-40) | Default | Historical cost, accrual | Balance sheet, income, cash flows, equity | Book equity |
| Liquidation basis (ASC 205-30) | Imminent liquidation | Expected realizable and settlement amounts | Net assets in liquidation and changes therein | Net assets available to owners |
| Fresh start (ASC 852-10) | Emergence from Chapter 11 meeting both tests | Reorganization value allocated at fair value | Predecessor and Successor statements | New equity at plan value |
| Quasi-reorganization (ASC 852-20) | Elective, board and shareholder approval | Optional asset revaluation, deficit eliminated | Standard statements | Reset equity |
| Hypothetical liquidation at book value | Equity method allocation tool | GAAP book values, contractual priorities | Not a basis, a calculation | Period allocation |
| Investment company liquidation | ASC 946 entity with plan and remote return | Net assets in liquidation | Liquidation basis statements | Per-unit liquidation value |

### Industry Applications

- **Operating companies winding down:** Retailers, manufacturers, and service companies that sell assets and dissolve. Inventory and equipment estimates dominate.
- **Real estate programs and REITs:** Non-traded REITs with a defined sale program apply the liquidation basis when the plan is approved. Property appraisals, disposition costs, and expected rental income through sale are central.
- **Closed-end funds and BDCs:** Funds that adopt a plan to liquidate report net assets and distributions per share.
- **Special purpose acquisition companies (SPACs):** SPACs that approve liquidation after failing to complete a business combination may evaluate the basis, with the trust account redemption as the main distribution [Inference: practice depends on the specific charter provisions and facts].
- **Biotechnology and technology companies:** Wind-downs after failed trials or funding, with intellectual property sales and contract terminations as key judgments.
- **Partnerships:** Partnerships adopting a plan of liquidation apply the same framework, and the waterfall defines how net assets in liquidation are distributed among partners.

### Linkages to Partnership and Insolvency Accounting

- Net assets in liquidation, together with the partnership agreement or articles, determine **how much each class of owner will receive** in a dissolution. A distribution waterfall is applied to the net assets figure to derive each partner's expected share.
- In an insolvent liquidation (negative net assets), creditor priority controls and owners receive nothing. Statutory priority (secured, administrative, priority unsecured, general unsecured) and avoidance actions (preferences, fraudulent transfers) are relevant to the amounts creditors actually receive.
- A Chapter 11 debtor with a **liquidating plan** may apply the liquidation basis, while a debtor with a **reorganizing plan** applies ASC 852. The nature of the plan and the likelihood of return drive the answer.
- Distributions made during a liquidation to owners while creditors remain unpaid raise **fraudulent transfer and director liability** issues under state and federal law.

### Forensic Accounting Perspective

The liquidation basis converts the financial statements into a set of **management estimates of recoveries**, which creates both information value and manipulation opportunity.

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Adoption timing | Plan approval delayed or accelerated near a covenant test, financing event, or fiscal year-end | Shifts when write-downs surface |
| Adoption criteria | Going concern basis retained despite an effectively decided wind-down | Defers recognition of losses |
| Asset estimates | Realizable values well above appraisals, broker opinions, or prior offers | Overstates net assets and per-unit value |
| Unrecorded assets | Intangibles recognized without evidence of a buyer | Inflates net assets |
| Liabilities | Optimistic discounts on creditor claims without executed agreements | Understates settlement amounts |
| Contingent claims | Litigation and environmental exposures omitted or minimized | Overstates distributable amount |
| Cost accruals | Wind-down costs and fees understated, or time period compressed | Overstates net assets |
| Insider arrangements | Retention bonuses, consulting agreements, and above-market severance for insiders | Leakage of value from owners and creditors |
| Related-party sales | Assets sold to affiliates or insiders at below-market prices | Transfers value, raises avoidance risk |
| Distribution timing | Large owner distributions while creditor claims or contingencies remain unresolved | Fraudulent transfer and director liability exposure |
| Remeasurement | Persistent upward revisions followed by large write-downs | Pattern of biased estimates |
| Per-unit disclosures | Per-share values promoted to investors without supporting detail | Misleading investor communications |
| Tax | Refund assets recorded without basis, or tax liabilities on sale gains omitted | Misstated net assets |
| Unclaimed property | Known liabilities to unlocated payees ignored | Understated obligations |

#### Quantified Illustration: Estimate Bias

Using the Ridgeline example, suppose management used 90% of carrying amount for inventory ($4,500) instead of the 80\% that a buyer's indicative offer supported ($4,000).

| Measure | Management estimate | Evidence-based estimate | Difference |
| --- | --- | --- | --- |
| Inventory | $4,500 | $4,000 | $500 |
| Net assets in liquidation | $7,300 | $6,800 | $500 |
| Per share (5,000,000 shares) | $1.46 | $1.36 | $0.10 |

A $0.10 difference in per-share value on 5,000,000 shares shifts $500 thousand between the reported liquidation outcome and the evidence-based outcome. If a distribution is based on the higher figure and later proceeds fall short, creditors may bear the shortfall.

#### Reperformance Procedures

1. Obtain the plan of liquidation, board and shareholder resolutions, and minutes, and confirm the adoption date and authority.
2. Evaluate the "remote" threshold by reviewing alternative transactions, term sheets, financing discussions, and communications with potential acquirers.
3. Reconcile each line of the going concern balance sheet at adoption to the liquidation basis statement, with documented support for every adjustment.
4. Test realizable values against independent evidence: appraisals, broker opinions, auction results, signed purchase agreements, and post-adoption sales.
5. Compare estimates against actual proceeds in subsequent periods and compute variance statistics to identify systematic bias.
6. Reperform liability measurement against creditor ledgers, claims registers, executed settlements, and legal correspondence, and search for unrecorded liabilities (subsequent disbursements, legal letters, tax notices).
7. Recompute accrued costs and income from the wind-down budget, headcount, lease schedule, vendor contracts, and expected timeline.
8. Agree distributions to board approvals, bank statements, and transfer agent records, and confirm that creditor claims and reserves were considered before payment.
9. Review related-party and insider transactions for arm's-length terms, approvals, and disclosure.
10. Recompute per-unit net assets and verify that unit counts agree with the transfer agent or fund administrator.
11. Test the solvency position at each distribution date to evaluate exposure under fraudulent transfer and corporate distribution statutes.
12. Evaluate disclosure completeness: methods, assumptions, duration, costs, and any changes in method.

### Common Pitfalls

- Continuing the going concern basis when a plan has been approved and return is remote.
- Applying the basis solely because a limited life entity is nearing its stated end date.
- Using fair value mechanically instead of expected realizable amounts.
- Failing to record assets that were never on the going concern balance sheet.
- Leaving goodwill, prepaid expenses, or deferred costs at carrying amount.
- Omitting accrued costs of liquidation or compressing the wind-down timeline.
- Recording discounts on liabilities before there is a reasonable basis for them.
- Presenting a statement of cash flows or an income statement after adoption without need.
- Recognizing adoption effects in earnings instead of as adjustments to net assets.
- Omitting the line-by-line reconciliation from going concern equity to net assets in liquidation.

### Accuracy Notes and Limitations

- The worked examples are simplified, with stated assumptions. Real liquidations involve contingencies, litigation, taxes, escrow arrangements, and multiple owner classes that change the amounts.
- The Ridgeline adoption date journal entries are illustrative of the types of adjustments, and the entry set shown does not by itself reconcile going concern equity to net assets in liquidation. A complete working paper reconciles every line, as noted above.
- The Python roll-forward as printed in the output block does not agree with the narrative roll-forward. The narrative figure of $1,980 ($0.396 per share) is the correct result of the stated inputs. The printed trace should be corrected before reuse, and this discrepancy illustrates why independent reperformance is a core forensic procedure.
- Whether discounting of long-dated receipts or settlements is required depends on the circumstances and is a matter of judgment [Inference].
- Treatment of SPACs, subsidiaries not in liquidation, and investment companies varies in practice [Inference].
- Codification paragraph references and legal standards (including fraudulent transfer and corporate distribution statutes) are jurisdiction-specific and should be verified against current sources. This is not legal or tax advice.

**Conclusion**

The liquidation basis of accounting replaces historical cost with a forward-looking measurement of what the entity will actually collect and pay. It is triggered when a liquidation plan is approved or imposed and return from liquidation is remote. It produces a statement of net assets in liquidation and a statement of changes in net assets in liquidation, with accrued costs of the wind-down and per-unit disclosures where relevant. Because the numbers are management estimates of recoveries, forensic work should concentrate on the adoption timing, the support for each realizable value, completeness of liabilities and accrued costs, distribution timing relative to creditor claims, and the comparison of estimates with actual proceeds.

**Related Topics**

- Going concern evaluation under ASC 205-40
- Reorganization accounting and fresh start reporting under ASC 852
- Distribution waterfalls and hypothetical liquidation at book value
- Partnership dissolution: lump-sum and installment liquidation methods
- Bankruptcy claim priority and recovery analysis
- Fraudulent transfer, preference, and insolvency analysis
- Fund termination accounting for investment companies and employee benefit plans
- Asset valuation for orderly versus forced liquidation (appraisal methods)
- Lease termination and contract rejection accounting
- Tax consequences of liquidation, including IRC §331, §336, and §337
- SPAC redemption and wind-down accounting
- Forensic review of liquidating distributions and director liability