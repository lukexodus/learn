## Improper Capitalization of Costs

### Overview

**Capitalization** is the accounting treatment that records an expenditure as an asset on the balance sheet, to be depreciated or amortized over future periods. The alternative is **expensing**, which charges the cost to the income statement when incurred. **Improper capitalization** is the recording of costs as assets when they do not qualify as assets under the applicable framework (US GAAP or IFRS). The treatment is deliberate in a fraud scheme and may be an error or an aggressive judgment in other cases. It moves expense from the current period to future periods, which inflates current earnings, assets, and equity.

The scheme is attractive because:

- The cash was genuinely spent, so the transaction is real and the vendor, invoice, and payment all exist. Detection therefore cannot rely on finding fictitious documents.
- The distinction between a repair and a betterment, or between research and development, requires judgment that is hard to refute.
- Market valuation and loan covenants typically depend on **EBITDA** (earnings before interest, taxes, depreciation, and amortization). Capitalized costs are excluded from EBITDA permanently, because they reappear only as depreciation, which EBITDA ignores.
- Costs can be hidden in large asset pools such as construction in progress (CIP), capitalized software, or deferred charges.

**Key Points**

- Improper capitalization overstates pre-tax income by the capitalized amount less the depreciation recorded on it, and overstates assets and equity by the same net amount.
- It shifts cash outflows from operating activities to investing activities, so operating cash flow rises while free cash flow ($\text{FCF}=\text{CFO}-\text{Capex}$) stays unchanged. This divergence is a primary forensic signal.
- The scheme must grow every year to keep income inflated. Once it stops, accumulated depreciation produces a sharp earnings decline (the "treadmill" effect).
- Detection relies on ratio and trend analysis, journal entry testing, vouching capital additions to source documents, CIP aging review, and engineering or operational inspection.
- The standards in the table below define what qualifies. Paragraph references and effective dates change, so verify current text before citing.

---

### Conceptual Foundations

#### What Qualifies as an Asset

Under the IASB Conceptual Framework, an asset is a present economic resource controlled by the entity as a result of past events, where an economic resource has the potential to produce economic benefits. US GAAP (FASB Concepts Statement No. 8) uses similar language built on probable future economic benefits controlled by the entity. A cost is capitalizable only if:

1. It creates or enhances a resource the entity controls.
2. Future benefits are probable (and, for some categories, supported by specific criteria such as technological feasibility).
3. The cost is measurable reliably and relates directly to the asset.
4. No specific standard requires expensing (for example, research, start-up costs, training, and advertising).

#### Capitalize Versus Expense

| Concept | Capitalized cost | Expensed cost |
| --- | --- | --- |
| Statement location | Balance sheet (asset) | Income statement |
| Cash flow classification | Investing activities (typically) | Operating activities |
| Earnings timing | Spread over useful life via depreciation or amortization | Recognized immediately |
| EBITDA effect | Excluded entirely | Reduces EBITDA |
| Impairment exposure | Subject to impairment testing | Not applicable |

#### Fraud Triangle Refresher

The **fraud triangle** holds that fraud requires pressure, opportunity, and rationalization. For improper capitalization:

- **Pressure**: analyst earnings or EBITDA targets, EBITDA-linked bonuses, **debt covenants** (contractual limits such as maximum debt-to-EBITDA), pending equity offerings or sales, and credit rating maintenance.
- **Opportunity**: weak capitalization policies, management override of the accounting function, limited technical review of project costs, decentralized project coding, and auditor reliance on management's classification.
- **Rationalization**: "these costs extend the life of the network," "the benefit will arrive next year," or "this is industry practice."

#### Error, Aggressive Judgment, and Fraud

| Characteristic | Unintentional error | Aggressive judgment | Fraud |
| --- | --- | --- | --- |
| Intent | None | Biased toward desired outcome | Deliberate misstatement |
| Evidence | Misunderstanding of policy | Documented but weakly supported rationale | Concealment, backdating, override, instructions to reclassify |
| Pattern | Random, isolated | Consistently favorable direction | Systematic, growing, timed to targets |
| Legal consequence | Correction (restatement if material) | Possible enforcement for unsupported estimates | Civil and criminal exposure |

Distinguishing among them requires evidence of intent, which is why forensic work extends beyond recalculation to communications, approvals, and incentives.

---

### Accounting Mechanics and Statement Effects

#### Journal Entries

```text
Correct (routine repair, \$60,000):
    Dr  Repairs and maintenance expense    60,000
        Cr  Cash / Accounts payable                60,000

Improper:
    Dr  Property, plant and equipment (or CIP)   60,000
        Cr  Cash / Accounts payable                      60,000

Later reclassification entry (a common concealment step):
    Dr  PP&E / CIP                          60,000
        Cr  Repairs and maintenance expense        60,000
```

#### Accounting Equation Effect

The accounting equation is $A=L+E$. When a period cost is capitalized, assets are overstated and liabilities are unchanged, so equity must be overstated by the same net amount:

$$\Delta E=\Delta A-\Delta L=\Delta A$$

#### The Treadmill Effect

Let $X_k$ be the amount improperly capitalized in year $k$ and $n$ the useful life used for straight-line depreciation (full-year convention). The pre-tax income overstatement in year $t$ is:

$$\Delta PTI_t=X_t-\frac{1}{n}\sum_{k=t-n+1}^{t}X_k$$

The cumulative overstatement of assets and equity at the end of year $T$ (before tax) is:

$$\Delta E_T=\sum_{t=1}^{T}\Delta PTI_t=\sum_{t=1}^{T}X_t-\text{Accumulated Depreciation}_T$$

Two properties follow:

- Income stays inflated only while the current year's capitalized amount exceeds the average of the last $n$ years' amounts. With constant $X$, the overstatement falls to zero after $n$ years.
- If the scheme stops, the income statement carries depreciation on the improper assets with no offsetting deferral, so reported earnings fall below the true level.

**Example**

Assume $n=5$ and improperly capitalized amounts (in thousands) of 100, 120, 150, 180, and 220 in years 1 to 5, and zero in year 6.

| Year | Capitalized $X_t$ | Depreciation on improper assets | Pre-tax income overstatement | Cumulative asset/equity overstatement |
| --- | --- | --- | --- | --- |
| 1 | 100 | 20 | +80 | 80 |
| 2 | 120 | 44 | +76 | 156 |
| 3 | 150 | 74 | +76 | 232 |
| 4 | 180 | 110 | +70 | 302 |
| 5 | 220 | 154 | +66 | 368 |
| 6 | 0 | 134 | −134 | 234 |

The overstatement per year declines even though capitalization is growing, and income in year 6 is understated by 134 relative to the true level once the scheme stops. This pressure explains why such schemes escalate and why they tend to collapse.

**Output** (from the Python function below):

```text
year  capitalized  depreciation  delta_pretax  cumulative
1     100          20.0          80.0          80.0
2     120          44.0          76.0          156.0
3     150          74.0          76.0          232.0
4     180          110.0         70.0          302.0
5     220          154.0         66.0          368.0
6     0            134.0         -134.0        234.0
```

```python
def treadmill(capitalized, life):
    """Pre-tax effect of improper capitalization, straight-line, full-year convention."""
    rows, cum = [], 0.0
    for t in range(len(capitalized)):
        window = capitalized[max(0, t - life + 1): t + 1]
        dep = sum(window) / life
        delta = capitalized[t] - dep
        cum += delta
        rows.append((t + 1, capitalized[t], round(dep, 1), round(delta, 1), round(cum, 1)))
    return rows

for row in treadmill([100, 120, 150, 180, 220, 0], life=5):
    print(*row, sep="\t")
```

#### Cash Flow and Valuation Effects

- **Operating cash flow (CFO)** is overstated by $X_t$ and **investing cash outflow** is overstated by $X_t$.
- **Free cash flow** is unchanged because both effects offset:

$$\text{FCF}=\text{CFO}-\text{Capex}$$

- **EBITDA** is overstated by $X_t$ in every year the cost is capitalized.
- If the market values the firm at a multiple $m$ of EBITDA, the enterprise value impact is approximately:

$$\Delta EV\approx m\times X_t$$

This valuation leverage is a major motive.

---

### Where Improper Capitalization Occurs

#### Taxonomy by Cost Type

| Cost type | Capitalizable when | Generally expensed | Typical improper pattern |
| --- | --- | --- | --- |
| Repairs and maintenance | Betterment, restoration of a major component, extension of life or capacity | Routine upkeep, minor part replacement, day-to-day servicing | Booking recurring repairs to PP&E or CIP |
| Network or operating "line" costs | Direct cost of constructing network capacity | Access charges and usage fees paid for carrying traffic | Reclassifying usage-based fees as network assets |
| Internal-use software | Application development stage costs (US GAAP) | Preliminary project and post-implementation costs, training, data conversion (generally) | Capitalizing maintenance, training, or pre-approval planning |
| Software to be sold or licensed | After technological feasibility under ASC 985-20 | Costs before feasibility, after general release | Declaring feasibility early or extending the capitalization window |
| Research and development | IFRS: development phase only, when all six IAS 38 criteria are demonstrated | Research phase and, under US GAAP, nearly all R&D | Relabeling research as "development" or capitalizing as patents |
| Advertising, marketing, subscriber and customer acquisition | Narrow exceptions only | Generally as incurred or first time the advertising takes place | Deferring acquisition costs as "deferred membership costs" or prepaid assets |
| Start-up, pre-opening, training, relocation, reorganization | Rarely | As incurred | Deferring as "deferred charges" or "organization costs" |
| Interest | Qualifying assets only, avoidable interest, during construction | Interest on assets in use or not being prepared for use | Capitalizing interest on completed assets, or beyond the avoidable amount |
| Labor and overhead | Directly attributable to building a qualifying asset | General administration, idle time, abnormal costs | Allocating salaries of non-project staff to projects |
| Inventory | Costs of purchase and conversion to bring goods to present location and condition | Abnormal waste, storage not necessary to production, administrative overhead, selling costs, unallocated fixed overhead from idle capacity | Absorbing idle-capacity overhead or selling costs into inventory; overproduction to absorb fixed costs |
| Contract costs | Incremental costs of obtaining a contract; fulfillment costs that meet criteria | Costs incurred regardless of contract award; costs of wasted resources | Capitalizing non-incremental commissions; excessively long amortization periods |
| Business combination costs | Not applicable | Acquisition-related transaction costs expensed | Adding legal, advisory, and due diligence fees to the purchase price or goodwill |
| Cloud computing implementation | Implementation costs of a hosting service contract are capitalizable under US GAAP (ASU 2018-15) | Training, data conversion, ongoing fees | Capitalizing ongoing service or configuration beyond qualifying activities |
| Exploration and extraction | Depends on the method (successful efforts, full cost) and IFRS 6 | Geological and geophysical costs under successful efforts, dry-hole costs | Treating dry holes or abandoned projects as ongoing assets |
| Content and production | Costs of film, program, or performance production meeting criteria | Pre-production for abandoned projects | Leaving abandoned productions on the balance sheet |

#### Techniques

1. **Reclassification at period end**: manual journal entries move expense-account balances to PP&E, CIP, or other assets, often in round amounts and near quarter-end.
2. **Coding at the source**: invoices for operating services are coded to capital project numbers or asset accounts at entry.
3. **Project code abuse**: costs are charged to approved capital projects even when unrelated to the project.
4. **Labor and overhead allocation**: timesheets are altered or allocation rates inflated so that salaries move into projects.
5. **CIP parking**: costs sit in CIP indefinitely with no in-service date, so no depreciation starts.
6. **Extended useful lives or inflated salvage values**: depreciation is reduced to protect earnings from the capitalized base.
7. **Avoiding impairment**: assets that should be written off after abandonment or failure are left on the books.
8. **Capitalizing interest** beyond the qualifying amount or on non-qualifying assets.
9. **Inventory absorption**: overstating overhead absorption rates, overproducing, or excluding abnormal costs from period expense.
10. **Deferring costs in prepaid or "other" assets** with no identifiable future benefit.
11. **Intercompany or related-party structuring**: costs are billed to an affiliate that records them as assets, or vice versa.
12. **Concealment of the reversal**: costs are later written off in a single "special charge" or hidden in restructuring.

---

### Authoritative Guidance

Paragraph references and effective dates change, so verify the current text before relying on any of them.

| Area | US GAAP | IFRS |
| --- | --- | --- |
| Property, plant, and equipment recognition | ASC 360-10 | IAS 16 (day-to-day servicing expensed; replacement parts capitalized with derecognition of the replaced part) |
| Impairment of long-lived assets | ASC 360-10 (recoverability test using undiscounted cash flows, then fair value measurement) | IAS 36 (recoverable amount) |
| Internal-use software | ASC 350-40 (preliminary project, application development, and post-implementation stages); ASU 2025-06 revises the stage-based model and has a later effective date [verify effective dates] | IAS 38 |
| Software to be sold | ASC 985-20 (technological feasibility) | IAS 38 |
| Research and development | ASC 730 (expensed) | IAS 38 (research expensed; development capitalized only if technical feasibility, intention to complete, ability to use or sell, probable future benefits, adequate resources, and reliable measurement are all demonstrated) |
| Internally generated brands, customer lists, training, advertising | ASC 720-35 and ASC 350-30 | IAS 38 (not recognized as assets) |
| Start-up costs | ASC 720-15 (expensed) | IAS 38 |
| Interest capitalization | ASC 835-20 | IAS 23 |
| Inventory costing | ASC 330 | IAS 2 |
| Contract costs | ASC 340-40 | IFRS 15 |
| Business combination costs | ASC 805 | IFRS 3 |
| Cloud computing arrangements | ASC 350-40 | IFRIC agenda decisions (verify) |
| Extractive industries | ASC 930, 932 | IFRS 6 |
| Accounting changes and error correction | ASC 250 | IAS 8 |
| Materiality | SEC Staff Accounting Bulletin No. 99 | IAS 1 and IFRS Practice Statement 2 |

**Auditing, regulatory, and governance references (verify current numbering):**

- PCAOB AS 2401 (consideration of fraud), AS 2501 (auditing estimates), AS 2201 (internal control over financial reporting); ISA 240 and ISA 540.
- Sarbanes-Oxley Act Sections 302, 404, 906, and 304.
- SEC Rule 10D-1 and the related stock exchange listing standards on recovery of erroneously awarded incentive compensation after an accounting restatement (verify scope and effective dates).

#### Decision Logic for Capitalization

```mermaid
flowchart TD
    A["Cost incurred"] --> B{"Identifiable resource controlled by the entity with probable future benefit?"}
    B -- No --> X["Expense as incurred"]
    B -- Yes --> C{"Does a specific standard prescribe the treatment?"}
    C -- "Yes: software, R&D, interest, contract cost, inventory" --> D{"All stage and criteria conditions met and documented?"}
    C -- "No: general PP&E" --> E{"Betterment, replacement of a component, or new capacity rather than repair or maintenance?"}
    D -- No --> X
    D -- Yes --> F["Capitalize qualifying cost only"]
    E -- No --> X
    E -- Yes --> F
    F --> G["Depreciate or amortize from in-service date"]
    G --> H["Test for impairment and abandonment"]
```

---

### Worked Example

**Example**

Delta Logistics Inc. has the following true position for the year (in thousands):

- Revenue: 5,000
- Operating costs excluding depreciation and amortization (D&A): 3,900
- EBITDA: 1,100
- D&A: 500
- Interest expense: 150
- Pre-tax income: 450
- Capital expenditure: 600
- Total debt: 3,000
- Covenant: debt/EBITDA must not exceed 2.5x

Management capitalizes 240 of repairs and 60 of non-project internal labor (300 in total) into PP&E, with a 10-year life and a full year of depreciation (30).

| Metric | True | Reported | Distortion |
| --- | --- | --- | --- |
| Operating costs excluding D&A | 3,900 | 3,600 | −300 |
| EBITDA | 1,100 | 1,400 | +300 |
| D&A | 500 | 530 | +30 |
| Pre-tax income | 450 | 720 | +270 (60%) |
| EBITDA margin | 22.0% | 28.0% | +6.0 points |
| Pre-tax margin | 9.0% | 14.4% | +5.4 points |
| Debt/EBITDA | 2.73x | 2.14x | Breach converted to compliance |
| EBITDA/interest | 7.33x | 9.33x | Overstated coverage |
| Capex | 600 | 900 | +300 |
| Capex/D&A | 1.20x | 1.70x | Spike versus history |
| Capex/revenue | 12.0% | 18.0% | +6.0 points |
| Free cash flow | Unchanged | Unchanged | CFO +300 offsets capex +300 |
| Net assets and equity | Base | +270 | $\Delta E=\Delta A=300-30$ |

At an assumed 8x EV/EBITDA multiple, the EBITDA overstatement implies an enterprise value overstatement of about 2,400 (8 × 300). Taxes are ignored for simplicity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-label="True versus reported EBITDA, pre-tax income, and capex">
<title>True versus Reported Metrics after Improper Capitalization (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">True vs Reported Metrics, Delta Logistics (svg_diagram)</text>
<text x="360" y="44" text-anchor="middle" font-size="12" fill="currentColor">Amounts in thousands; bar height proportional to amount</text>
<rect x="470" y="54" width="14" height="14" fill="#4f81bd" fill-opacity="0.55" stroke="currentColor" />
<text x="490" y="66" font-size="12" fill="currentColor">True</text>
<rect x="540" y="54" width="14" height="14" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="560" y="66" font-size="12" fill="currentColor">Reported</text>
<line x1="30" y1="270" x2="690" y2="270" stroke="currentColor" stroke-width="1" />
<rect x="70" y="105" width="50" height="165" fill="#4f81bd" fill-opacity="0.55" stroke="currentColor" />
<text x="95" y="98" text-anchor="middle" font-size="12" fill="currentColor">1,100</text>
<rect x="130" y="60" width="50" height="210" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="155" y="53" text-anchor="middle" font-size="12" fill="currentColor">1,400</text>
<text x="125" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">EBITDA</text>
<rect x="270" y="202" width="50" height="68" fill="#4f81bd" fill-opacity="0.55" stroke="currentColor" />
<text x="295" y="195" text-anchor="middle" font-size="12" fill="currentColor">450</text>
<rect x="330" y="162" width="50" height="108" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="355" y="155" text-anchor="middle" font-size="12" fill="currentColor">720</text>
<text x="325" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Pre-tax income</text>
<rect x="470" y="180" width="50" height="90" fill="#4f81bd" fill-opacity="0.55" stroke="currentColor" />
<text x="495" y="173" text-anchor="middle" font-size="12" fill="currentColor">600</text>
<rect x="530" y="135" width="50" height="135" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="555" y="128" text-anchor="middle" font-size="12" fill="currentColor">900</text>
<text x="525" y="292" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Capex</text>
<text x="360" y="322" text-anchor="middle" font-size="12" fill="currentColor">Capitalizing 300 of operating costs lifts EBITDA by 300, pre-tax income by 270, and capex by 300</text>
</svg>

---

### Notable Cases

Figures are approximate and differ by source and by stage of the investigation.

| Entity (year exposed) | Mechanism | Approximate magnitude |
| --- | --- | --- |
| WorldCom (2002) | Line costs (access fees paid to other carriers) transferred to capital accounts | About $3.8 billion over five quarters; total restatements later grew far larger |
| Waste Management (1998 restatement; SEC action 2001) | Extended useful lives, inflated salvage values, improper capitalization (including capitalized interest and landfill-related costs), and other expense deferrals | Company restated roughly $1.4 billion of pre-tax income; SEC alleged about $1.7 billion overstatement across several years |
| America Online (2000 SEC action) | Subscriber acquisition marketing costs deferred as assets and amortized over an extended period | About $385 million (approximate) |
| Livent (1998) | Alleged shifting of pre-production costs between productions and into fixed asset accounts | Not quantified here |
| Penn West Petroleum (SEC action 2017) [Unverified details] | Alleged reclassification of operating expenses as capital expenditures | Not quantified here; verify against the SEC order |

**WorldCom** is the canonical illustration. Reported operating expenses ("line costs") as a share of revenue fell while competitors' ratios were flat or rising, and capital expenditure stayed high in a period when peers were cutting capex. An internal audit team identified the improper transfers by examining capital accounts and supporting documentation, and the cases show how analytics at the ratio level can precede document-level confirmation.

---

### Red Flags

#### Financial Statement and Ratio Red Flags

- Operating expenses or cost of sales falling as a percentage of revenue while peers are flat or rising.
- Capital expenditure, CIP, capitalized software, or deferred charges growing faster than revenue, capacity, or capital plans.
- Capex-to-depreciation ratio rising without a documented expansion.
- Operating cash flow growing materially faster than net income's underlying quality, or net income exceeding operating cash flow by a widening margin.
- EBITDA growing while free cash flow does not.
- Depreciation falling as a share of gross PP&E, or lengthened useful lives and raised salvage values without operational evidence.
- CIP balances that persist for years with no transfers to in-service assets.
- Capitalized interest approaching or exceeding total interest incurred.
- Growth in "other assets," "prepaid expenses," or "deferred charges" with no clear future benefit.
- Capitalized software growth disproportionate to total development spending, or capitalization of costs in periods when projects are being abandoned.
- Unusually high inventory absorption rates, rising inventory days while sales are flat, or fixed overhead in inventory growing faster than production volume.
- Tax return deductions for repairs that are capitalized on the books (book-tax differences, for example in the US Schedule M-3 reconciliation).
- Large, round, manual entries to asset accounts near quarter-end, particularly with descriptions such as "reclass" or "adjustment."

#### Behavioral and Organizational Red Flags

- Compensation or covenants tied to EBITDA or operating income.
- Management resisting documentation of project costs or capitalization decisions.
- Frequent changes to capitalization thresholds, useful lives, or policies that consistently improve results.
- Finance staff or project managers reporting pressure to "move" costs.
- Disputes with auditors over capitalization, with scope limitations or restricted access to project files.
- Turnover in plant accounting, controllership, or fixed asset accounting.
- Dominant executives personally directing accounting treatment of material projects.
- Whistleblower complaints alleging misclassification.

---

### Detection and Analytics

#### Key Ratios

Compare each over time, against peers, and against operational drivers:

$$\text{Capitalization Intensity}=\frac{\text{Capitalized Costs}}{\text{Capitalized Costs}+\text{Expensed Costs}}$$



$$\text{Capex to Depreciation}=\frac{\text{Capital Expenditure}}{\text{Depreciation and Amortization}}$$



$$\text{Implied Useful Life}=\frac{\text{Gross PPE}}{\text{Depreciation Expense}}$$



$$\text{Earnings Quality}=\frac{\text{CFO}}{\text{Net Income}}$$

For interest capitalization, the maximum amount capitalizable is bounded by avoidable interest and cannot exceed interest actually incurred:

$$\text{Max Capitalized Interest}\le\text{Avg Accumulated Expenditures}\times\text{Capitalization Rate}$$

Additional tests:

- Expense lines (repairs, utilities, professional fees, line costs) as a percentage of revenue, trended monthly or quarterly.
- Capitalized software or development costs divided by total development spending, compared to prior years and peers.
- CIP aging: share of projects without in-service dates, and the average time between project start and transfer to PP&E.
- Capital additions by vendor category: operating-type vendors appearing in capital accounts.
- Capital additions by approver and preparer, and the distribution of entries made after period end.

#### Beneish M-Score Components

The **Beneish M-score** (Beneish, 1999) is a probabilistic model combining eight indices to flag likely earnings manipulation. It is a screening heuristic calibrated on a historical sample, and its cutoff (a commonly cited value is $-1.78$ for the eight-variable model) and accuracy vary by sample and period. The two components most relevant to improper capitalization are:

$$AQI=\frac{1-\dfrac{CA_t+PPE_t+Sec_t}{TA_t}}{1-\dfrac{CA_{t-1}+PPE_{t-1}+Sec_{t-1}}{TA_{t-1}}}$$

The **asset quality index (AQI)** rises when non-current assets other than PP&E (such as deferred costs, capitalized software, and other assets) grow faster than total assets, which is consistent with cost deferral.

$$DEPI=\frac{Dep_{t-1}/(Dep_{t-1}+PPE_{t-1})}{Dep_t/(Dep_t+PPE_t)}$$

The **depreciation index (DEPI)** exceeds 1 when the depreciation rate slows, consistent with longer useful lives or inflated salvage values.

Limitations: the model flags aggregate patterns, not specific entries, and costs capitalized inside PP&E do not move AQI. Pair it with the PP&E-specific ratios above.

#### Peer-Relative Screening in Python

```python
import pandas as pd

# df columns (illustrative): firm, industry, year, capex, dep_amort, revenue,
# cfo, net_income, gross_ppe, cip, capitalized_sw, total_dev_spend, ebitda
df = df.sort_values(["firm", "year"])

df["capex_to_dep"] = df["capex"] / df["dep_amort"]
df["capex_to_rev"] = df["capex"] / df["revenue"]
df["implied_life"] = df["gross_ppe"] / df["dep_amort"]
df["cfo_to_ni"] = df["cfo"] / df["net_income"]
df["sw_cap_ratio"] = df["capitalized_sw"] / df["total_dev_spend"]
df["cip_share"] = df["cip"] / df["gross_ppe"]
df["ebitda_minus_capex_gap"] = (df["ebitda"] - df["capex"]) / df["revenue"]

metrics = ["capex_to_dep", "capex_to_rev", "implied_life", "cfo_to_ni",
           "sw_cap_ratio", "cip_share"]
for m in metrics:
    grp = df.groupby(["industry", "year"])[m]
    df[m + "_z"] = (df[m] - grp.transform("mean")) / grp.transform("std")
    df[m + "_chg"] = df.groupby("firm")[m].diff()

flagged = df[
    (df["capex_to_dep_z"] > 2)
| (df["implied_life_z"] > 2)
| (df["sw_cap_ratio_z"] > 2)
| (df["cip_share_z"] > 2)
]
```

Results depend on data quality, peer set construction, and industry capital intensity, so treat flags as leads for follow-up, not conclusions.

#### SQL Tests

Adapt table and column names to the ERP in use.

Manual entries to capital accounts that look like operating costs:

```sql
SELECT je.entry_id, je.posting_date, je.preparer_id, je.approver_id,
       je.description, jl.account_no, jl.debit_amount
FROM journal_lines jl
JOIN journal_entries je ON je.entry_id = jl.entry_id
JOIN coa a ON a.account_no = jl.account_no
WHERE a.category IN ('PPE', 'CIP', 'DEFERRED_COSTS', 'OTHER_ASSETS')
  AND je.source = 'MANUAL'
  AND jl.debit_amount > 0
  AND (LOWER(je.description) LIKE '%repair%'
    OR LOWER(je.description) LIKE '%maint%'
    OR LOWER(je.description) LIKE '%reclass%'
    OR LOWER(je.description) LIKE '%training%'
    OR LOWER(je.description) LIKE '%usage%')
ORDER BY jl.debit_amount DESC, je.posting_date DESC;
```

Capital additions from vendors whose normal activity is operating in nature:

```sql
SELECT v.vendor_id, v.vendor_name, v.vendor_category,
       COUNT(*) AS n_invoices, SUM(l.amount) AS capitalized_amount
FROM ap_invoice_lines l
JOIN ap_invoices i ON i.invoice_id = l.invoice_id
JOIN vendors v ON v.vendor_id = i.vendor_id
JOIN coa a ON a.account_no = l.gl_account
WHERE a.category IN ('PPE', 'CIP')
  AND v.vendor_category IN ('UTILITIES', 'TELECOM_CARRIER', 'JANITORIAL',
                            'STAFFING', 'REPAIR_SERVICES')
GROUP BY v.vendor_id, v.vendor_name, v.vendor_category
ORDER BY capitalized_amount DESC;
```

CIP aging with no recent activity or in-service date:

```sql
SELECT p.project_id, p.project_name, p.start_date, p.in_service_date,
       MAX(t.posting_date) AS last_activity,
       SUM(t.amount) AS cip_balance
FROM projects p
JOIN project_transactions t ON t.project_id = p.project_id
WHERE p.status = 'OPEN'
  AND p.in_service_date IS NULL
GROUP BY p.project_id, p.project_name, p.start_date, p.in_service_date
HAVING MAX(t.posting_date) < CURRENT_DATE - INTERVAL '180' DAY
    OR p.start_date < CURRENT_DATE - INTERVAL '730' DAY
ORDER BY cip_balance DESC;
```

#### Detection Workflow

```mermaid
flowchart TD
    A["Analytical screening: expense ratios, capex to depreciation, CFO vs net income, M-score components"] --> B{"Unexplained divergence?"}
    B -- No --> C["Document and continue standard procedures"]
    B -- Yes --> D["Journal entry and subledger testing of capital accounts"]
    D --> E["Vouch capital additions to invoices, work orders, approvals"]
    E --> F["Inspect assets, interview engineers and project managers"]
    F --> G{"Costs qualify under policy and standard?"}
    G -- Yes --> H["Document support and conclude"]
    G -- No --> I["Quantify misstatement by period, account, statement line"]
    I --> J["Assess materiality, intent, and covenant or compensation effects"]
    J --> K["Report, correct or restate, strengthen controls"]
```

---

### Substantive Forensic Procedures

| Objective | Procedure | Evidence |
| --- | --- | --- |
| Validity of capital additions | Vouch a risk-based sample to invoices, contracts, work orders, and capital authorization forms | Source documents |
| Nature of costs | Read invoice descriptions and statements of work to distinguish repairs, usage fees, and services from construction or betterment | Invoices, contracts |
| Existence and use | Physically inspect assets or project outputs, and confirm with engineers, operations, and maintenance staff | Site visits, interviews |
| Internal labor and overhead | Test timesheets, project assignments, and allocation rates; confirm that staff worked on the capital project | Time records, HR data |
| CIP completeness and aging | Analyze CIP by project, start date, last activity, and transfer history; test in-service dates | Project ledgers |
| Capitalized interest | Recompute qualifying assets, average accumulated expenditures, capitalization rate, and cap at interest incurred | Debt schedules |
| Software and development | Review project plans, feasibility documentation, stage gates, and approvals; test whether capitalized costs relate to application development rather than maintenance | Project records, code repositories |
| Inventory costing | Recompute standard costs, overhead absorption, and idle capacity; review abnormal costs and production volume vs capacity | Costing models |
| Contract costs | Test whether commissions are incremental to obtaining contracts and whether amortization periods reflect transfer of goods or services | Contract files, commission plans |
| Useful lives and impairment | Compare policies to asset history and peers; test abandonment and impairment indicators | Fixed asset registers, strategic plans |
| Tax comparison | Compare book capitalization to tax return deductions and repair elections | Tax return workpapers |
| Journal entry testing | Test manual, late, round-amount, and unusual-user entries to asset accounts | General ledger extracts |
| Communications | Search email and messaging for instructions to reclassify, "move costs," or "protect EBITDA" | Forensic images |
| Third-party corroboration | Confirm directly with vendors and contractors, and compare to the capitalized amounts | Confirmations |

---

### Investigation and Quantification

1. **Scope and preserve**: define periods, accounts, projects, and individuals, and preserve ERP data, project files, and communications using forensically sound methods.
2. **Reconstruct true classification**: classify each sampled or population item as qualifying capital, expense, or indeterminate using documented criteria, and where necessary extend results to the population statistically.
3. **Recompute effects** by period and statement line:

$$PTI^{corrected}_t=PTI^{reported}_t-X_t+D_t^{X}$$

where $X_t$ is the amount improperly capitalized in period $t$ and $D_t^{X}$ is the depreciation or amortization recorded on previously capitalized improper amounts. After-tax effects multiply the adjustment by $(1-\tau)$ for tax rate $\tau$, accounting for deferred tax consequences.

4. **Remeasure the balance sheet**: remove improperly capitalized costs and related accumulated depreciation, remove associated impairment reserves, and recompute assets, equity, and deferred taxes.
5. **Restate cash flow classification**: move the amounts from investing activities back to operating activities.
6. **Recompute ratios and covenants**: EBITDA, leverage, coverage, margins, and any compensation metrics, using the contractual definitions in each credit agreement or plan.
7. **Evaluate materiality** quantitatively and qualitatively (SAB 99 considerations): whether the misstatement masks a missed target, converts a loss to income, hides a covenant breach, or affects compensation.
8. **Determine intent and responsibility**: identify who initiated, approved, and knew of the entries, using approval trails, communications, and interviews.
9. **Remediate and report**: correct errors by restatement or revision under ASC 250 or IAS 8, inform the audit committee and auditors, and make required regulatory and lender disclosures.

An improperly capitalized cost is corrected by recognizing the expense in the period it was incurred, not by recognizing an impairment today. Impairment is a measurement response to a genuinely qualifying asset losing value.

**Interview considerations**: begin with open questions about process (who decides what is capitalized, how projects are approved, how labor is allocated), then move to specific transactions, and show contradictory documents only after obtaining initial explanations. Follow local law and counsel's direction, and document contemporaneously.

---

### Prevention and Controls

- **Written capitalization policy** with objective criteria, dollar thresholds, useful life tables, and examples distinguishing repairs from betterments, and development from research.
- **Capital project approval**: independent technical review of capex proposals, with budget-to-actual monitoring and variance explanations.
- **Project accounting controls**: restricted ability to charge costs to capital projects, review of vendor and cost category against project scope, and periodic physical verification.
- **Internal labor controls**: time tracking tied to projects, supervisor approval, and finance review of allocation bases.
- **CIP governance**: aging reviews, mandatory in-service dates, and abandonment assessments.
- **Estimate governance**: documented methodology for useful lives, salvage values, and impairment, with back-testing and independent review.
- **Journal entry controls**: restricted manual posting to asset accounts, approval workflow, and automated analytics on late, round, and reclassification entries.
- **Compensation design**: avoid reliance on a single metric such as EBITDA, and include clawback provisions.
- **Oversight**: audit committee review of significant capitalization judgments, internal audit testing of capitalized costs, and direct auditor access to the committee.
- **Culture and reporting**: independent whistleblower channels, with documented follow-up of complaints about misclassification.

---

### Legal and Regulatory Consequences

Exposure depends on jurisdiction and facts, and professional legal advice is required for any specific matter. Typical consequences include:

- **Securities enforcement** (in the US, the SEC under Securities Exchange Act Section 10(b), Rule 10b-5, and Section 13(a) and 13(b)(2) books-and-records and internal control provisions): disgorgement, civil penalties, officer and director bars, and compensation clawbacks under SOX Section 304 or exchange listing standards implementing Rule 10D-1.
- **Criminal liability**: securities fraud, false certifications under SOX Section 906, and obstruction.
- **Private litigation**: shareholder class actions, lender claims arising from false covenant compliance certificates, and claims against auditors.
- **Auditor consequences**: regulatory sanctions and litigation for failure to detect or report.
- **Contractual consequences**: covenant default, cross-default, acceleration, rating downgrades, and loss of financing.

---

**Conclusion**

Improper capitalization converts real period costs into assets, which raises reported earnings, EBITDA, and equity while leaving free cash flow unchanged. The scheme is hard to see in any single document because the spending is genuine, so effective detection layers three approaches. The first is analytical screening of expense ratios, capex-to-depreciation, implied useful lives, CIP aging, and the divergence between EBITDA and free cash flow. The second is substantive testing of capital additions through vouching, inspection, labor and interest recomputation, and journal entry analysis. The third is evidence of intent from communications, approvals, and incentives. A forensic accountant should quantify the effect on earnings, equity, cash flow classification, covenants, and valuation, and assess materiality both quantitatively and qualitatively before concluding.

**Related Topics**

- Concealed Liabilities and Expenses
- Improper Asset Valuations and Impairment Avoidance
- Useful Life, Salvage Value, and Depreciation Policy Manipulation
- Capitalized Software and Development Cost Accounting
- Capitalized Interest Testing
- Inventory Costing and Overhead Absorption Fraud
- Contract Cost Capitalization and Commission Deferral
- Non-GAAP Measures and Adjusted EBITDA Manipulation
- Debt Covenant Analysis and Compliance Certificate Fraud
- Journal Entry Testing and Data Analytics in Fraud Examination
- Beneish M-Score and Other Fraud Prediction Models
- SEC Enforcement Actions and Restatement Analysis
- Fraud Risk Assessment and Internal Control Design