## Waste Management and Depreciation Estimate Manipulation

### Overview

Waste Management, Inc. (WMI) was the largest solid-waste company in the United States in the 1990s. In February 1998, it restated its financial statements for 1992 through the third quarter of 1997, then the largest restatement in U.S. history. The restatement followed years of earnings management in which management repeatedly lengthened the **useful lives** and raised the **salvage values** of its collection vehicles, containers, and equipment. This cut annual depreciation expense and lifted reported earnings. The same period also saw improper capitalization of interest, failure to write off impaired landfill development costs, understated environmental liabilities, and misuse of acquisition-related reserves.

The case is a standard example of the following:

- Abuse of accounting estimates, which are subjective and not independently verifiable at inception
- Top-down, target-driven earnings management
- Auditor acquiescence through netting and deferring known misstatements
- The "numbers game" practices that drove the SEC's late-1990s reform agenda
- The auditor-independence reforms of the Sarbanes-Oxley Act of 2002

[Unverified] Dollar figures and dates come from public SEC filings, court records, and secondary reporting, and differ across sources. Verify against primary documents (SEC Accounting and Auditing Enforcement Release No. 1532 and SEC v. Buntrock et al.) before formal citation.

**Key Points**

- Depreciation is an estimate-driven expense. Changing life or salvage assumptions changes earnings without any change in cash flows.
- Public sources cite a cumulative pre-tax overstatement for 1992–1997 of roughly $1.4 billion to $1.7 billion, depending on whether the 1998 company restatement or the SEC's later complaint is the measure [Unverified]. The SEC alleged that avoided depreciation expense was one of the largest components, on the order of $500 million [Unverified].
- Net income and operating cash flow behave differently here. Depreciation is a non-cash charge, so manipulating it inflates earnings without creating cash.
- The auditor, Arthur Andersen LLP, identified many misstatements but accepted a plan to defer correcting them rather than requiring correction.

---

### Company Background and Pressure Environment

WMI was founded in the late 1960s by Dean Buntrock and Wayne Huizenga and grew through hundreds of acquisitions, using its rising stock price as acquisition currency. By the early 1990s, several forces threatened its growth narrative:

- **Industry maturation:** Landfill capacity expanded, tipping fees came under pressure, and organic growth slowed.
- **Acquisition dependence:** Growth in earnings per share (EPS) required either new deals or accounting that smoothed results.
- **Capital intensity:** The business is asset-heavy (trucks, containers, landfills), so depreciation is among its largest expenses. Small changes in estimates therefore produce large earnings effects.
- **Earnings targets:** The SEC alleged that senior management set quarterly and annual earnings targets first, then directed operating and corporate accounting to make the results fit.
- **Incentives:** Executive compensation and stock-based wealth were tied to reported earnings and share price.

---

### Timeline

| Period | Event |
| --- | --- |
| Late 1960s–1971 | WMI founded; Arthur Andersen becomes the auditor, a relationship lasting decades |
| 1992–1997 | Period of alleged misstatement; useful lives and salvage values of vehicles, containers, and equipment repeatedly extended or increased |
| 1993–1996 | Auditors identify misstatements and propose adjusting entries; management and the auditors agree on a plan to address them over time instead of correcting immediately [Unverified on exact dates and amounts] |
| Sept. 1998 | SEC Chairman Arthur Levitt delivers "The Numbers Game" speech, citing cookie jar reserves, creative acquisition accounting, and immaterial misapplications of GAAP |
| Late 1997 | New senior management initiates a review of accounting practices |
| Feb. 1998 | WMI announces restatement of 1992 through Q3 1997 results |
| 1999 | Shareholder class action settles for approximately $457 million [Unverified] |
| June 2001 | SEC charges Arthur Andersen LLP and four partners; Andersen settles, including a $7 million civil penalty [Unverified] |
| Mar. 2002 | SEC charges six former WMI officers, including the founder and former CEO |
| July 2002 | Sarbanes-Oxley Act signed into law |

---

### Accounting Foundations: Depreciation and Estimates

**Depreciation** is the systematic and rational allocation of an asset's depreciable cost (cost less salvage value) over its estimated useful life (ASC 360-10-35 under U.S. GAAP; IAS 16 under IFRS). Three management estimates drive straight-line depreciation:

1. **Cost:** Observable and documented.
2. **Useful life ($n$):** The period over which the asset is expected to contribute to operations.
3. **Salvage (residual) value ($S$):** The amount expected to be recovered at the end of the useful life.

The annual straight-line charge is:

$$D = \frac{C - S}{n}$$

#### Changes in accounting estimates

A legitimate change in estimate, supported by new information such as a change in maintenance practices or technology, is applied **prospectively**: prior periods are not restated. The new annual charge uses the current net book value (NBV) spread over the remaining life under the revised estimate:

$$D_{\text{new}} = \frac{NBV_t - S_{\text{new}}}{n_{\text{new}} - t}$$

where $t$ is the number of years already elapsed and $n_{\text{new}}$ is the revised total life. U.S. GAAP treats changes in estimate prospectively under ASC 250-10-45-17 (originally APB Opinion 20), and IAS 8 does likewise.

An estimate that was never reasonable, or one revised without evidence to hit a target, is an **error**, not a good-faith change in estimate. Errors require restatement.

#### Why estimates are attractive to manipulate

- They need no external counterparty, invoice, or cash movement.
- Their effect compounds across thousands of assets.
- They are hard for auditors to challenge without operational evidence such as fleet maintenance records and disposal history.
- A prospective change appears in the financial statements as a footnote, not as a visible restatement.

#### Evaluating a proposed change in estimate

```mermaid
flowchart TD
    A["Proposed change to useful life or salvage value"] --> B{"Supported by new information or operational evidence?"}
    B -- "No" --> C["Indicator of earnings management: challenge and escalate"]
    B -- "Yes" --> D{"Consistent with maintenance history, disposal experience, and peer practice?"}
    D -- "No" --> C
    D -- "Yes" --> E{"Timing coincides with earnings shortfall or target pressure?"}
    E -- "Yes" --> F["Heightened scrutiny: corroborate with independent data"]
    E -- "No" --> G["Apply prospectively under ASC 250 / IAS 8 and disclose"]
    F --> G
```

---

### Mechanics of the Manipulation

#### Useful life extension and salvage inflation

WMI lengthened the lives of its trucks and other equipment. For example, vehicles that had been depreciated over about 8 years were moved to about 10 years or longer in various periods. It also raised assumed salvage values, which shrinks the depreciable base. The SEC alleged the changes were not supported by studies or operational data, and that they were timed to close shortfalls against predetermined earnings targets [Unverified on specific life and salvage figures].

**Example**

An illustrative fleet purchased for $100 million (USD millions, hypothetical):

| Item | Original estimate | Revised at start of Year 4 |
| --- | --- | --- |
| Cost | 100.00 | 100.00 |
| Total useful life | 8 years | 10 years |
| Salvage value | 10.00 | 20.00 |
| Annual depreciation | 11.25 | 6.61 |

The original annual charge is:

$$D = \frac{100 - 10}{8} = 11.25$$

After 3 years, accumulated depreciation is $3 \times 11.25 = 33.75$, so $NBV_3 = 66.25$. Applying the prospective formula with a revised 10-year life and $20 million salvage:

$$D_{\text{new}} = \frac{66.25 - 20}{10 - 3} = \frac{46.25}{7} \approx 6.61$$

**Output**

- Annual pre-tax income rises by $11.25 - 6.61 = 4.64$ million for each of Years 4 through 8, about a 41% reduction in the charge.
- At a 35% tax rate, annual net income rises by about $3.02 million.
- By the end of Year 8, the original schedule has the asset at its $10 million salvage value, while the revised schedule carries it at about $33.2 million. The assets and equity are overstated by about $23.2 million relative to the original schedule.
- The benefit is largely timing. The extra depreciation reappears in Years 9 and 10. However, if the salvage assumption is unrealistic, the shortfall surfaces later as a disposal loss.
- While the fleet keeps growing, newly acquired assets keep adding deferred expense, so the aggregate benefit persists as long as growth continues.

#### Illustrative annual depreciation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img" aria-labelledby="deprTitle">
<title id="deprTitle">Annual Depreciation: Original vs Revised Estimates (svg_diagram)</title>
<text x="300" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Annual Depreciation: Original vs Revised Estimates (svg_diagram)</text>
<line x1="50" y1="260" x2="570" y2="260" stroke="currentColor" stroke-width="1.5" />
<rect x="70" y="72.5" width="26" height="187.5" fill="#1565c0" />
<rect x="98" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="97" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 4</text>
<rect x="140" y="72.5" width="26" height="187.5" fill="#1565c0" />
<rect x="168" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="167" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 5</text>
<rect x="210" y="72.5" width="26" height="187.5" fill="#1565c0" />
<rect x="238" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="237" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 6</text>
<rect x="280" y="72.5" width="26" height="187.5" fill="#1565c0" />
<rect x="308" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="307" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 7</text>
<rect x="350" y="72.5" width="26" height="187.5" fill="#1565c0" />
<rect x="378" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="377" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 8</text>
<text x="433" y="254" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<rect x="448" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="447" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 9</text>
<text x="503" y="254" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<rect x="518" y="149.9" width="26" height="110.1" fill="#ef6c00" />
<text x="517" y="282" text-anchor="middle" font-size="12" fill="currentColor">Yr 10</text>
<rect x="150" y="300" width="14" height="14" fill="#1565c0" />
<text x="170" y="312" font-size="12" fill="currentColor">Original (11.25 per year)</text>
<rect x="340" y="300" width="14" height="14" fill="#ef6c00" />
<text x="360" y="312" font-size="12" fill="currentColor">Revised (6.61 per year)</text>
<text x="300" y="334" text-anchor="middle" font-size="11" fill="currentColor">USD millions, hypothetical fleet; depreciation moves later but total is not eliminated</text>
</svg>

#### Related techniques alleged in the scheme

Depreciation estimates were one part of a broader pattern. The SEC alleged these additional practices:

| Technique | Effect | Accounting issue |
| --- | --- | --- |
| Improper capitalization of interest | Interest that should be expensed was added to asset costs | Capitalized interest is permitted only for qualifying assets under construction |
| Failure to write off impaired landfill development costs | Costs of abandoned or unsuccessful projects stayed on the balance sheet | Impaired assets must be written down; a probable abandonment ends deferral |
| Understated environmental and landfill closure liabilities | Expenses avoided in current periods | Liabilities must be accrued when probable and estimable (ASC 450, ASC 410) |
| Cookie jar reserves from acquisitions | Excess reserves set up at acquisition were later released to offset operating costs | Reserves must reflect actual obligations at the acquisition date |
| Netting one-time gains against operating charges | Gains from asset sales absorbed recurring expenses | Gains and operating costs should not be netted to manage earnings |

#### Flow of the scheme

```mermaid
flowchart TD
    A["Slowing growth and Wall Street expectations"] --> B["Management sets earnings targets"]
    B --> C["Gap between operating results and targets"]
    C --> D["Estimate changes: longer lives, higher salvage values"]
    C --> E["Other levers: capitalized interest, reserves, gain netting"]
    D --> F["Depreciation expense falls, non-cash"]
    E --> G["Operating expenses understated"]
    F --> H["Reported EPS meets target"]
    G --> H
    H --> I["Auditor identifies misstatements"]
    I --> J["Agreement to defer correction, no restatement"]
    J --> K["Misstatements accumulate across periods"]
    K --> L["New management review, 1998 restatement"]
```

---

### Financial Statement Impact

| Statement | Effect of depreciation estimate manipulation |
| --- | --- |
| Income statement | Depreciation expense understated; operating income, pre-tax income, and EPS overstated |
| Balance sheet | Net PP&E overstated (accumulated depreciation understated); retained earnings and equity overstated |
| Cash flow statement | No change in total cash. Because depreciation is a non-cash add-back, operating cash flow is unchanged, so the gap between net income and operating cash flow widens |

The widening gap between earnings and cash flow is itself a diagnostic signal. Accrual ratios can capture it:

$$\text{Accrual ratio} = \frac{NI - CFO}{\text{Average total assets}}$$



---

### Fraud Triangle Analysis

| Element | Waste Management manifestation |
| --- | --- |
| **Pressure** | Slowing industry growth, acquisition strategy dependent on stock price, Wall Street EPS expectations, compensation tied to earnings |
| **Opportunity** | Subjective estimates not independently verifiable, senior management override of divisional accounting, an auditor willing to defer correction, close personal and employment ties between management and the audit firm |
| **Rationalization** | Estimate changes were presented as reasonable updates to economic realities, and misstatements were viewed as immaterial or as timing differences to be made up later |

The SEC alleged that several senior financial officers at WMI had previously worked at Andersen. Familiarity of this kind can weaken auditor skepticism. [Inference] Whether this relationship directly influenced audit judgments remains a matter of inference rather than established fact.

---

### Audit Failures

The SEC's actions against Andersen alleged that it issued unqualified audit opinions on WMI's financial statements for the 1993 through 1996 fiscal years despite knowing of, or recklessly disregarding, material misstatements. Key themes include:

- **Identification without correction:** Andersen's engagement team identified numerous misstatements and quantified proposed adjusting journal entries, but WMI management declined to book them.
- **Deferred correction plan:** Rather than requiring immediate adjustment, Andersen and management agreed to a plan to change the accounting practices going forward and to absorb past errors over time, which allowed the misstatements to continue.
- **Netting and aggregation:** Misstatements were evaluated in isolation or offset against other items. Current SEC guidance in Staff Accounting Bulletin No. 99 prohibits relying exclusively on quantitative thresholds and requires qualitative assessment, including whether a misstatement masks a change in earnings trend or hides a failure to meet analyst expectations.
- **Independence and conflicts:** Non-audit fees paid to Andersen were reportedly substantial, and former Andersen personnel held senior finance positions at WMI [Unverified on specific amounts].
- **Insufficient skepticism on estimates:** Auditors must evaluate whether management's estimates are reasonable and whether changes in estimates serve to meet targets (see PCAOB AS 2501 on auditing accounting estimates).

---

### Detection and Restatement

The scheme was not uncovered by external auditors. New senior management who joined in the late 1990s began reviewing accounting practices, and the review led to the February 1998 announcement that results for 1992 through the third quarter of 1997 would be restated. The key points were:

- Pre-tax earnings for the period were reduced by an amount in the range of $1.4 billion to $1.7 billion, depending on the measure [Unverified].
- The share price fell sharply following the disclosure [Unverified on the magnitude of the one-day decline].
- The restatement was accompanied by an SEC investigation that ultimately led to enforcement actions against the company, six former officers, and the auditor.

---

### Forensic Red Flags and Analytical Procedures

#### Ratio analysis

Three ratios help detect understated depreciation:

$$L_{\text{implied}} = \frac{\text{Gross depreciable PPE}}{\text{Depreciation expense}}$$



$$\text{Average age} = \frac{\text{Accumulated depreciation}}{\text{Depreciation expense}}$$



$$\text{Remaining life} = \frac{\text{Net PPE}}{\text{Depreciation expense}}$$

A rising implied useful life with no corresponding operational change, relative to prior years or to industry peers, is a red flag.

**Example**

Illustrative values in USD millions:

| Metric | Year 1 | Year 2 | Peer median |
| --- | --- | --- | --- |
| Gross PPE | 8,000 | 8,000 | n/a |
| Depreciation expense | 800 | 640 | n/a |
| Implied useful life | 10.0 years | 12.5 years | 9.5 years |

An implied life that stretches by 2.5 years in one period, while peers remain near 9.5, would prompt inquiry into the basis for the revised estimates.

#### Python sketch

The function names and thresholds below are illustrative. Real analysis requires asset-class-level data, and results vary with data quality and disclosure detail.

```python
def prospective_depreciation(cost, salvage_old, life_old, elapsed, salvage_new, life_new):
    annual_old = (cost - salvage_old) / life_old
    nbv = cost - annual_old * elapsed
    remaining_new = life_new - elapsed
    annual_new = (nbv - salvage_new) / remaining_new
    return annual_old, annual_new, nbv

old, new, nbv = prospective_depreciation(100, 10, 8, 3, 20, 10)
tax = 0.35
print(round(old, 2), round(new, 2), round(nbv, 2), round((old - new) * (1 - tax), 2))
# 11.25 6.61 66.25 3.02

def implied_metrics(gross_ppe, accum_dep, dep_expense):
    net_ppe = gross_ppe - accum_dep
    return {
        "implied_life": gross_ppe / dep_expense,
        "avg_age": accum_dep / dep_expense,
        "remaining_life": net_ppe / dep_expense,
    }

print(implied_metrics(8000, 3600, 800))
# {'implied_life': 10.0, 'avg_age': 4.5, 'remaining_life': 5.5}
```

#### SQL sketch: realized versus assumed salvage

The table and column names are hypothetical.

```sql
SELECT a.asset_class,
       AVG(a.assumed_salvage_pct)                      AS assumed_salvage_pct,
       AVG(d.proceeds / NULLIF(a.original_cost, 0))    AS realized_salvage_pct,
       AVG(a.assumed_life_years)                       AS assumed_life,
       AVG(d.disposal_age_years)                       AS actual_disposal_age
FROM fixed_assets a
JOIN asset_disposals d ON d.asset_id = a.asset_id
WHERE d.disposal_date >= DATE '2020-01-01'
GROUP BY a.asset_class
HAVING AVG(a.assumed_salvage_pct) > AVG(d.proceeds / NULLIF(a.original_cost, 0)) + 0.05;
```

This flags asset classes where assumed salvage exceeds realized proceeds, a sign that residual-value estimates may be inflated.

#### Beneish depreciation index

The Beneish M-Score includes the depreciation index (DEPI), the ratio of the prior-year depreciation rate to the current-year rate:

$$\text{DEPI} = \frac{\text{Dep}_{t-1}/(\text{Dep}_{t-1} + \text{PPE}_{t-1})}{\text{Dep}_{t}/(\text{Dep}_{t} + \text{PPE}_{t})}$$

A DEPI above 1 means the depreciation rate fell. [Inference] Sustained values above 1 in an asset-heavy firm suggest lengthened lives or raised salvage values, although legitimate changes in fleet composition can also produce the pattern.

#### Additional procedures

- Compare estimated lives and salvage values by asset class against industry peers and against the company's own prior policy.
- Recompute depreciation under prior-period assumptions to quantify the earnings effect of each change.
- Test supporting documentation for each change: engineering studies, maintenance cost trends, and manufacturer specifications.
- Compare timing of changes to quarterly earnings variances against budget and analyst consensus.
- Analyze gains and losses on asset disposals; persistent losses suggest overstated residual values, while persistent gains suggest conservative ones.
- Review management's and auditors' documentation of unadjusted differences and their cumulative effect over multiple periods.
- Interview divisional accountants separately from corporate finance on how targets were communicated.

---

### Legal, Regulatory, and Financial Consequences

| Party | Outcome |
| --- | --- |
| Waste Management, Inc. | Restated 1992–Q3 1997 results; settled shareholder class action for approximately $457 million [Unverified] |
| Arthur Andersen LLP | Charged by the SEC in 2001; agreed to a permanent injunction and a $7 million civil penalty, then the largest against an audit firm; four partners were also charged [Unverified on partner-level sanctions] |
| Six former WMI officers (founder and former CEO, former President and COO, former CFO, former Controller, former General Counsel, former VP of Finance) | Charged by the SEC in March 2002 with orchestrating the fraud; later settled for penalties, disgorgement, and officer-and-director bars totaling roughly $30 million [Unverified] |
| Andersen and investors | Andersen reportedly contributed additional funds to settle investor claims [Unverified on amount] |

The principal public enforcement was civil rather than criminal. Behavior and outcomes in litigation vary by jurisdiction and case.

---

### Regulatory and Standards Responses

- **"The Numbers Game" (1998):** The SEC Chairman publicly identified cookie jar reserves, big-bath charges, creative acquisition accounting, immaterial misapplications of GAAP, and premature revenue recognition as widespread earnings management techniques.
- **Staff Accounting Bulletin No. 99 (1999):** Materiality must be assessed both quantitatively and qualitatively. Intentional immaterial misstatements to manage earnings are not acceptable.
- **Staff Accounting Bulletin No. 108 (2006):** Requires evaluating misstatements using both the rollover (income statement) and iron-curtain (balance sheet) approaches.
- **Sarbanes-Oxley Act of 2002:**
  - **Section 201:** Prohibits auditors from providing certain non-audit services (such as bookkeeping and internal audit outsourcing) to audit clients.
  - **Section 203:** Requires rotation of lead and reviewing audit partners.
  - **Section 206:** Imposes a cooling-off period before audit personnel can take senior finance roles at a client.
  - **Section 302:** Requires CEO and CFO certification of financial reports and of internal controls.
  - **Section 404:** Requires management assessment and auditor attestation of internal control over financial reporting.
  - **Section 301:** Strengthens audit committee independence and responsibility for auditor oversight.
- **PCAOB standards:** AS 2401 (fraud consideration) and AS 2501 (auditing accounting estimates) require skepticism toward management estimates and testing for management bias.
- **Standards on estimates:** IAS 16 requires reviewing useful life and residual value at least at each financial year-end, and IAS 8 mandates prospective treatment of changes in estimate.

---

### Control Implications and Lessons

- Treat changes in depreciation lives and salvage values as high-risk, requiring documented evidence, approval from an independent body, and quantification of earnings impact before adoption.
- Require auditors to evaluate the cumulative effect of unadjusted differences and to refuse deferral arrangements that allow known misstatements to persist.
- Benchmark estimates against peers and against realized outcomes such as disposal proceeds and actual asset service lives.
- Review the timing of estimate changes relative to earnings targets; clustering around period-ends is a red flag.
- Limit non-audit services and employment ties between management and audit firms to protect independence.
- Establish channels for divisional accountants to escalate concerns about top-down adjustments to the audit committee.
- Monitor the gap between earnings and operating cash flow as a first-line analytical indicator.

**Conclusion**

Waste Management shows how routine accounting estimates, which require no transaction and leave no cash trail, can be used to manage reported earnings at scale. The central issue was not that depreciation estimates were changed, but that the changes were made to meet targets rather than to reflect economic reality, and that the auditor knew of the resulting misstatements and allowed them to continue. The case supports detection approaches built on peer-benchmarked depreciation ratios, comparisons of assumed and realized salvage, earnings-to-cash-flow analysis, and scrutiny of how and when estimates change.

**Related Topics**

- Cookie jar reserves and big-bath restructuring charges
- Changes in accounting estimate versus error correction (ASC 250, IAS 8)
- SAB 99 and qualitative materiality assessment
- Aggregation and netting of unadjusted audit differences
- Capitalized interest and landfill development cost impairment
- Environmental and asset retirement obligation accounting (ASC 410)
- Beneish M-Score and accrual-based earnings quality models
- Auditor independence and non-audit service restrictions
- Arthur Andersen and the Enron, WorldCom, and Waste Management audit failures
- Auditing accounting estimates (PCAOB AS 2501)
- Earnings management detection using discretionary accruals