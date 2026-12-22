## Segment Aggregation, Thresholds, and Expense Disclosures


### Prerequisites

Six concepts are needed first. Each is refreshed briefly so the later material can build on it.

| Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- |
| Management approach | Aggregation, thresholds, and disclosures all operate on segments defined by internal reporting. | IFRS 8 *Operating Segments* and ASC 280 *Segment Reporting* require segment information to be presented the way the entity's chief operating decision maker (CODM) reviews the business. |
| Chief operating decision maker (CODM) | The CODM determines which measures are "regularly provided" and therefore which disclosures are triggered. | A function, not a title, that allocates resources to operating segments and assesses their performance. |
| Operating segment | Only operating segments are aggregated and tested against thresholds. | A component that may earn revenues and incur expenses, whose results the CODM regularly reviews, and for which discrete financial information exists. |
| Intersegment revenue | The revenue threshold counts it, while consolidated revenue excludes it. | Revenue from transactions between components of the same entity, eliminated on consolidation. |
| Reportable segment | The output of aggregation and threshold testing. | An operating segment, or an aggregation of operating segments, for which separate disclosures are required. |
| Reconciliation to consolidated amounts | Segment measures may differ from GAAP or IFRS measures, so segment totals must be tied back. | A schedule bridging segment totals (revenue, profit or loss, assets) to the consolidated financial statements. |

**Key Points**

- Aggregation, thresholds, and expense disclosures are three sequential gates after segments are identified.
- Aggregation is optional and judgment-based.
- Thresholds are mechanical, with one quantitative judgment overlay (the 75% coverage test).
- Expense disclosures determine how much of the segment profit measure the user can see inside.

### The Process at a Glance

```mermaid
flowchart TD
    A["Operating segments identified using the CODM review"] --> B{"Aggregate? criteria met and management elects"}
    B -- "Yes" --> C["Combine into one operating segment"]
    B -- "No" --> D["Keep segments separate"]
    C --> E["Apply 10 percent tests: revenue, profit or loss, assets"]
    D --> E
    E --> F{"Meets at least one test?"}
    F -- "Yes" --> G["Reportable segment"]
    F -- "No" --> H{"Eligible to combine with other small segments?"}
    H -- "Yes" --> I["Combine and retest"]
    H -- "No" --> J["All other segments"]
    I --> E
    G --> K{"Reportable external revenue at least 75 percent of entity revenue?"}
    J --> K
    K -- "No" --> L["Add further segments until 75 percent met"]
    K -- "Yes" --> M["Apply continuity and practical limit checks"]
    L --> M
    M --> N["Disclose profit or loss, assets, specified items, significant expenses"]
    N --> O["Reconcile to consolidated amounts"]
```

### Part 1: Segment Aggregation

#### Concept

Aggregation means presenting two or more operating segments as a single reportable segment. It reduces the number of reported segments, so it reduces the granularity users see. For that reason both standards allow it only when the segments are economically alike.

#### The Rule (IFRS 8.12; ASC 280-10-50-11)

Two or more operating segments **may** be aggregated into a single operating segment if all three of the following hold:

1. Aggregation is consistent with the core principle of the standard, which is to let users evaluate the nature and financial effects of the entity's business activities and the economic environments in which it operates.
2. The segments have **similar economic characteristics**.
3. The segments are **similar in each** of the following five areas:
   - The nature of the products and services.
   - The nature of the production processes.
   - The type or class of customer for their products and services.
   - The methods used to distribute products or provide services.
   - The nature of the regulatory environment, if applicable (for example, banking, insurance, or public utilities).

**Key Points**

- Aggregation is a **permission**, never an obligation.
- All five similarity areas must be satisfied (the area on regulation applies only where relevant), and so must the economic-characteristics condition.
- Aggregation applies to segments that already exist as operating segments, after the CODM-based identification.
- Aggregation is distinct from the separate permission to combine below-threshold segments (see Part 2).

#### Assessing "Similar Economic Characteristics"

Neither standard prescribes a numerical test. Practice commonly evaluates indicators of long-term financial performance. [Inference] These indicators are commonly used in practice and in regulatory discussion, but no bright-line percentage appears in either standard.

| Indicator | What it captures | Typical analysis |
| --- | --- | --- |
| Long-term average gross margin | Pricing power and cost structure | Multi-year average, not a single year |
| Revenue growth | Maturity and market dynamics | Multi-year average and trajectory |
| Capital intensity | Investment needs | Capital expenditure or assets relative to revenue |
| Operating margin stability | Risk and volatility | Variance across periods |
| Expected future performance | Whether similarity is likely to persist | Budgets, forecasts, and strategic plans |

Both standards frame the test as similarity of **expected** long-term performance. Historical convergence is evidence, but a segment expected to diverge is not similar.

#### Worked Example: Aggregation Analysis

A retailer has three operating segments reviewed by its CODM. Assume all three sell consumer goods to retail shoppers, use comparable store-based or shipment-based distribution, and face the same regulation. The remaining question is economic similarity.

| Indicator (5-year, illustrative assumptions) | X: Mall Retail | Y: Street Retail | Z: E-commerce |
| --- | --- | --- | --- |
| Gross margin, Year 1 to Year 5 | 38, 37, 39, 38, 36 | 36, 38, 37, 39, 37 | 22, 25, 19, 24, 20 |
| Average gross margin | 37.6% | 37.4% | 22.0% |
| Average revenue growth | 4.1% | 3.9% | 11.2% |
| Capital expenditure as % of revenue | 3.0% | 3.2% | 7.5% |

The averages are computed as follows.

$$\bar{m}_X = \frac{38+37+39+38+36}{5} = 37.6, \quad \bar{m}_Y = \frac{36+38+37+39+37}{5} = 37.4, \quad \bar{m}_Z = \frac{22+25+19+24+20}{5} = 22.0$$

**Output**

- The gap between X and Y is $37.6 - 37.4 = 0.2$ percentage points, with similar growth and capital intensity. This supports aggregation of X and Y.
- The gap between X and Z is $37.6 - 22.0 = 15.6$ percentage points, with materially different growth and capital intensity. Aggregating Z with X or Y would be hard to defend.

**Conclusion:** X and Y may be aggregated if the five similarity areas are also met. Z should remain a separate operating segment.

#### Required Disclosures About Aggregation

- Whether operating segments have been aggregated (IFRS 8.22; ASC 280-10-50-21).
- Under IFRS 8.22(aa), the judgments management made in applying the aggregation criteria. This includes a brief description of the segments aggregated and the economic indicators assessed in concluding they are similar.
- ASC 280 requires disclosure that segments were aggregated. [Unverified] The ASC does not contain the same express requirement to describe the economic indicators assessed. Confirm against the codification text.

#### Judgment and Documentation Practice

- Keep a memo with the indicators, the period analyzed, the forecasts used, and the conclusion for each pair of segments.
- Reassess at each reporting date, because diverging performance can invalidate an earlier aggregation.
- Be consistent with other external communications. Investor presentations that describe the two segments as having different growth profiles weaken an assertion of similarity.

### Part 2: Quantitative Thresholds

#### Concept

After segments are identified and any optional aggregation is done, each operating segment is tested to determine whether it is large enough to require separate reporting. Both standards use three 10% tests and a 75% coverage test.

#### The Three 10% Tests (IFRS 8.13; ASC 280-10-50-12)

An operating segment is reportable if **any one** of the following is met.

**Revenue test.** Its reported revenue, including both external sales and intersegment sales or transfers, is at least 10% of the combined revenue, internal and external, of all operating segments:

$$R_i \ge 0.10 \times \sum_{j} R_j$$

**Profit or loss test.** The absolute amount of its reported profit or loss is at least 10% of the greater of (a) the combined reported profit of all operating segments that did not report a loss, and (b) the absolute value of the combined reported loss of all operating segments that reported a loss:

$$\lvert P_i \rvert \ge 0.10 \times \max\left(\sum_{P_j > 0} P_j,\ \left\lvert \sum_{P_j < 0} P_j \right\rvert\right)$$

**Asset test.** Its assets are at least 10% of the combined assets of all operating segments:

$$A_i \ge 0.10 \times \sum_{j} A_j$$

**Key Points**

- The profit test uses the **absolute** value of a segment's profit or loss, so a large loss can make a segment reportable.
- The profit test denominator is **not** consolidated net income. It is the greater of the combined profits and the combined losses.
- The revenue test includes intersegment revenue. This differs from the 75% test, which uses external revenue.
- The amounts tested are the segment measures reviewed by the CODM, not necessarily GAAP or IFRS amounts.
- The asset test applies on the basis of the segment asset measure available, even if the entity ultimately does not disclose segment assets under IFRS 8. [Inference] In practice, entities that do not receive segment assets internally typically rely on the revenue and profit tests, since no asset measure exists to test.

#### The 75% Coverage Test (IFRS 8.15; ASC 280-10-50-14)

After the 10% tests, the **external** revenue attributable to reportable segments must be at least 75% of the entity's consolidated revenue:

$$\sum_{i \in \text{reportable}} E_i \ge 0.75 \times R_{\text{consolidated}}$$

If the test fails, additional operating segments must be identified as reportable, even though they fall below the 10% thresholds, until at least 75% is reached. The entity chooses which segments to add.

#### Additional Rules

| Rule | IFRS 8 | ASC 280 |
| --- | --- | --- |
| Combining below-threshold segments | Allowed to produce a reportable segment only if they have similar economic characteristics and share a majority of the aggregation criteria (8.14) | Equivalent permission in the quantitative threshold paragraphs |
| Voluntary separate reporting | A below-threshold segment may be reported if management judges it of continuing significance (8.17) | ASC 280 expressly permits management to report a below-threshold segment if the information would be useful |
| "All other segments" | Remaining segments and other business activities are combined, with the sources of their revenue described (8.16) | Same approach |
| Newly reportable segment | Restate prior-period information unless unavailable and excessively costly to develop (8.18) | Same approach |
| Practical limit | Consider whether a practical limit has been reached if reportable segments exceed ten (8.19) | Equivalent practical limit guidance |

#### Worked Example: Full Threshold Testing

Meridian Corp. has seven operating segments (amounts in $ millions). Assume no revenue arises outside the operating segments, so consolidated revenue equals total external revenue.

| Segment | External revenue | Intersegment revenue | Total revenue | Profit (loss) | Assets |
| --- | --- | --- | --- | --- | --- |
| S1 | 520 | 80 | 600 | 120 | 900 |
| S2 | 300 | 20 | 320 | 54 | 500 |
| S3 | 140 | 10 | 150 | (35) | 260 |
| S4 | 90 | 0 | 90 | 12 | 120 |
| S5 | 60 | 10 | 70 | 9 | 110 |
| S6 | 40 | 0 | 40 | 4 | 50 |
| S7 | 30 | 0 | 30 | (6) | 60 |
| **Total** | **1,180** | **120** | **1,300** |  | **2,000** |

**Step 1: Compute the thresholds.**

- Revenue threshold: $0.10 \times 1{,}300 = 130$.
- Profit denominator. Combined profit of profitable segments is $120 + 54 + 12 + 9 + 4 = 199$. Combined loss of loss-making segments is $35 + 6 = 41$. The greater is 199, so the threshold is $0.10 \times 199 = 19.9$.
- Asset threshold: $0.10 \times 2{,}000 = 200$.

**Step 2: Test each segment.**

| Segment | Revenue ≥ 130? | Absolute profit or loss ≥ 19.9? | Assets ≥ 200? | Reportable? |
| --- | --- | --- | --- | --- |
| S1 | Yes (600) | Yes (120) | Yes (900) | Yes |
| S2 | Yes (320) | Yes (54) | Yes (500) | Yes |
| S3 | Yes (150) | Yes (35) | Yes (260) | Yes |
| S4 | No (90) | No (12) | No (120) | No |
| S5 | No (70) | No (9) | No (110) | No |
| S6 | No (40) | No (4) | No (50) | No |
| S7 | No (30) | No (6) | No (60) | No |

Segment S3 shows why the absolute value matters. Its loss of 35 exceeds 19.9, so it is reportable on the profit test even though it is loss-making.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 345" role="img" aria-label="Revenue test bar chart">
<text x="300" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Revenue Test: Total Segment Revenue vs 10% Threshold (svg_diagram)</text>
<line x1="50" y1="290" x2="560" y2="290" stroke="currentColor" stroke-width="1" />
<rect x="70" y="50" width="50" height="240" fill="#4a90d9" />
<rect x="140" y="162" width="50" height="128" fill="#4a90d9" />
<rect x="210" y="230" width="50" height="60" fill="#4a90d9" />
<rect x="280" y="254" width="50" height="36" fill="#999999" />
<rect x="350" y="262" width="50" height="28" fill="#999999" />
<rect x="420" y="274" width="50" height="16" fill="#999999" />
<rect x="490" y="278" width="50" height="12" fill="#999999" />
<line x1="50" y1="238" x2="560" y2="238" stroke="#d94a4a" stroke-width="2" stroke-dasharray="6,4" />
<text x="556" y="232" text-anchor="end" font-size="11" fill="#d94a4a">Threshold = 130</text>
<text x="95" y="44" text-anchor="middle" font-size="11" fill="currentColor">600</text>
<text x="165" y="156" text-anchor="middle" font-size="11" fill="currentColor">320</text>
<text x="235" y="224" text-anchor="middle" font-size="11" fill="currentColor">150</text>
<text x="305" y="248" text-anchor="middle" font-size="11" fill="currentColor">90</text>
<text x="375" y="256" text-anchor="middle" font-size="11" fill="currentColor">70</text>
<text x="445" y="268" text-anchor="middle" font-size="11" fill="currentColor">40</text>
<text x="515" y="272" text-anchor="middle" font-size="11" fill="currentColor">30</text>
<text x="95" y="310" text-anchor="middle" font-size="12" fill="currentColor">S1</text>
<text x="165" y="310" text-anchor="middle" font-size="12" fill="currentColor">S2</text>
<text x="235" y="310" text-anchor="middle" font-size="12" fill="currentColor">S3</text>
<text x="305" y="310" text-anchor="middle" font-size="12" fill="currentColor">S4</text>
<text x="375" y="310" text-anchor="middle" font-size="12" fill="currentColor">S5</text>
<text x="445" y="310" text-anchor="middle" font-size="12" fill="currentColor">S6</text>
<text x="515" y="310" text-anchor="middle" font-size="12" fill="currentColor">S7</text>
<text x="300" y="334" text-anchor="middle" font-size="11" fill="currentColor">Blue = passes revenue test; gray = below threshold ($ millions)</text>
</svg>

**Step 3: Apply the 75% test.**

External revenue of S1, S2, and S3 is $520 + 300 + 140 = 960$. As a share of consolidated revenue of 1,180:

$$\frac{960}{1{,}180} = 81.4\% \ge 75\%$$

The test is met. S4 through S7 are reported in "all other segments," with their revenue sources described.

**Step 4: Variation where the 75% test fails.**

Suppose Meridian also earns $200 million of revenue from activities outside any operating segment, so consolidated revenue is $1,380 million.

- Required external revenue is $0.75 \times 1{,}380 = 1{,}035$.
- S1 to S3 provide 960, which is below 1,035, so the test fails.
- Adding S4 gives $960 + 90 = 1{,}050 \ge 1{,}035$, so the test is met.
- The 10% thresholds are unchanged, because their denominators come from the operating segments only (revenue 1,300, positive profit 199, assets 2,000).
- Management may instead choose to add S5 and S6 together ($960 + 60 + 40 = 1{,}060$), or another combination. The standards leave the selection to judgment.

**Step 5: Variation using combination of small segments.**

If S4, S5, and S6 have similar economic characteristics and share a majority of the aggregation criteria, they may be combined.

| Combined S4 + S5 + S6 | Amount | Threshold | Passes? |
| --- | --- | --- | --- |
| Total revenue | $90 + 70 + 40 = 200$ | 130 | Yes |
| Profit | $12 + 9 + 4 = 25$ | 19.9 | Yes |
| Assets | $120 + 110 + 50 = 280$ | 200 | Yes |

**Conclusion:** the combined segment would be reportable even though none of its components is. This is why the combination permission is closely scrutinized, since it can be used to convert small segments into a reportable one.

#### Edge Cases

- **All segments profitable.** The loss component of the denominator is zero, so the denominator is the combined profit.
- **All segments loss-making.** The denominator is the absolute combined loss.
- **Segment measure differs from GAAP.** The test uses the measure the CODM reviews, not the consolidated accounting basis.
- **Changing segment structure.** The tests are reapplied to the new structure, and prior periods are restated under the new structure where practicable.
- **A segment that falls below the thresholds.** Management may keep reporting it separately if it judges the segment to be of continuing significance.

### Part 3: Expense Disclosures

#### Concept

Expense disclosures show what is inside the segment profit or loss measure. Before the 2023 US amendment described below, both standards required only a limited list of specified items. The amended US standard now requires the significant expense categories that the CODM sees.

#### Specified Amounts Under IFRS 8.23

For each reportable segment, an entity discloses a measure of profit or loss. It also discloses total assets and total liabilities if those amounts are regularly provided to the CODM.

The following amounts are also disclosed if they are included in the segment profit or loss measure reviewed by the CODM, or are otherwise regularly provided to the CODM even if not included in that measure:

| Item | Notes |
| --- | --- |
| Revenues from external customers | Reported separately from intersegment revenue |
| Revenues from transactions with other operating segments | Intersegment revenue |
| Interest revenue | Reported separately from interest expense, unless net reporting applies |
| Interest expense | See above |
| Depreciation and amortization | Includes impairment-related items depending on how the measure is built |
| Material items of income and expense | Cross-references the general presentation standard's requirement to disclose material items |
| Share of profit or loss of associates and joint ventures accounted for by the equity method |  |
| Income tax expense or income |  |
| Material non-cash items other than depreciation and amortization |  |

Interest revenue and interest expense may be reported net if the majority of segment revenues arise from interest and the CODM relies primarily on net interest revenue to assess performance.

IFRS 8.24 adds, if the amounts are in the segment asset measure or regularly provided to the CODM: the amount of investment in associates and joint ventures accounted for by the equity method, and the amounts of additions to non-current assets, excluding financial instruments, deferred tax assets, post-employment benefit assets, and rights arising under insurance contracts.

#### Specified Amounts Under ASC 280-10-50-22 and 50-25 (before ASU 2023-07 additions)

The US list is similar. It covers revenues from external customers, intersegment revenues, interest revenue, interest expense, depreciation, depletion and amortization, unusual items, equity in net income of equity method investees, income tax expense or benefit, and significant non-cash items other than depreciation, depletion, and amortization. The same condition applies. The amount is disclosed if it is included in the segment profit or loss measure reviewed by the CODM or otherwise regularly provided to it.

ASC 280 also requires total segment assets to be disclosed for each reportable segment, whereas IFRS 8 requires them only if regularly provided to the CODM. ASC 280 does not require segment liabilities.

#### ASU 2023-07: Significant Segment Expenses

ASU 2023-07 amended ASC 280 to expand the expense disclosures. It is effective for fiscal years beginning after December 15, 2023, and for interim periods within fiscal years beginning after December 15, 2024. It applies retrospectively to all periods presented, and early adoption is permitted.

| Requirement | Detail |
| --- | --- |
| Significant segment expenses | Disclose, for each reportable segment, significant segment expense categories and amounts that are regularly provided to the CODM and included within each reported measure of segment profit or loss |
| "Other segment items" | Disclose the amount and a description of its composition. It is the difference between segment revenue less the disclosed significant expenses and the reported measure of segment profit or loss |
| Interim disclosures | All annual segment profit or loss and asset disclosures are also required in interim periods |
| Multiple profit measures | The entity may report additional measures of segment profit or loss that the CODM uses, provided at least one reported measure uses the measurement principles most consistent with the consolidated financial statements |
| CODM disclosure | Disclose the title and position of the individual or the name of the group identified as the CODM, and explain how the CODM uses the reported measure(s) to assess performance and allocate resources |
| Single reportable segment | An entity with one reportable segment must provide all ASC 280 segment disclosures, including the new ones |
| Scope of change | The ASU does not change how operating segments are identified or aggregated, or the quantitative thresholds |

**Key Points**

- The "regularly provided to the CODM" qualifier is the gate. If the CODM does not receive an expense category, the ASU does not require it.
- The ASU does not define "significant" quantitatively. [Inference] Entities therefore apply judgment, usually anchoring on the expense categories in the CODM package and on materiality.
- "Other segment items" is a residual, so its size and description are a key indicator of how complete the disclosure is.

#### Worked Example: Significant Expense Disclosure

Segment A reports the following to the CODM (amounts in $ millions).

| Segment A | Year 2 |
| --- | --- |
| Revenue | 800 |
| Cost of materials | (420) |
| Personnel costs | (160) |
| Marketing | (60) |
| Other segment items (description required) | (40) |
| **Segment profit** | **120** |

**Output check:** $800 - 420 - 160 - 60 - 40 = 120$.

The "other segment items" line must carry a description of its composition, for example "primarily facility costs, professional fees, and allocated shared services."

#### Segment Expense Reconciliation

Segment expenses should reconcile to consolidated expenses:

$$\text{Consolidated expenses} = \sum_{i} \text{Segment expenses}_i + \text{Unallocated corporate costs} + \text{Eliminations}$$

The reconciliation uses the CODM-based segment amounts, so differences between segment and consolidated measurement (such as allocation methods and accounting policy differences) appear as reconciling items.

#### Interim Reporting

- IAS 34.16A(g) requires an interim segment note that includes revenue from external customers, intersegment revenue if reviewed by the CODM, a segment profit or loss measure, changes in total assets or liabilities if material and regularly provided, a description of measurement differences from the last annual statements, and a reconciliation of segment profit or loss.
- ASC 280-10-50-32 requires comparable interim disclosures, and ASU 2023-07 extends the annual segment profit or loss and expense disclosures to interim periods.

#### IFRS Comparison and Pending Changes

| Topic | IFRS 8 | ASC 280 after ASU 2023-07 |
| --- | --- | --- |
| Significant expense categories | Only the specified amounts, if included in the CODM measure or regularly provided | Significant expense categories regularly provided to the CODM, plus "other segment items" |
| CODM title and use of measure | Identification of the CODM function is part of the general information, with no express requirement for title and use of the measure | Required: title and position, and how the measure is used |
| Segment assets | If regularly provided to the CODM | Required |
| Segment liabilities | If regularly provided to the CODM | Not required |

IFRS 18 *Presentation and Disclosure in Financial Statements* and its consequential amendments are effective for periods beginning on or after 1 January 2027 and apply fully retrospectively. IFRS 8.28 currently requires a reconciliation of total reportable segment profit or loss to the entity's profit or loss before tax expense (tax income) and discontinued operations. The IASB staff also discussed a consequential amendment to IFRS 8.23(f). [Unverified] The final wording of consequential amendments to IFRS 8 (including the reconciliation starting point and the reference in 8.23(f)) should be confirmed against the issued IFRS 18 text before being relied upon. [ey](https://www.ey.com/content/dam/ey-unified-site/ey-com/en-gl/technical/ifrs-technical-resources/documents/ey-gl-ifrs-apply-ifrs-18-updated-v2-04-2026.pdf)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2023/may/iasb/ap21b-management-performance-measures.pdf)

### Forensic Accounting Perspective

These three areas are where judgment can be used to shape how performance appears. The indicators below are analytical heuristics. [Inference] They are based on commonly discussed patterns and do not by themselves prove misreporting.

#### Red Flags and Procedures

| Area | Indicator | What it may signal | Forensic procedure |
| --- | --- | --- | --- |
| Aggregation | Segments with persistently different margins are aggregated | A weak segment is hidden inside a stronger one | Recompute multi-year gross margin, growth, and capital intensity for each component using CODM packages |
| Aggregation | Aggregation conclusion changes without a change in the business | Presentation driven by results | Compare memos across periods and tie changes to reported performance |
| Thresholds | A segment sits just below 10% on every test | Deliberate sizing, transfer pricing, or cost allocation to avoid separate disclosure | Recompute all three tests and test the sensitivity of intersegment pricing and allocations |
| Thresholds | Combination of small segments into a reportable one, or a large "all other" category | Hiding a significant but unreportable activity | Examine the composition and revenue sources of "all other" |
| Thresholds | 75% test met only by a narrow margin | Aggressive classification of revenue as external or segment-attributed | Recompute external revenue by segment and trace to consolidated revenue |
| Expense disclosure | Growing "other segment items" | Costs moved out of named categories | Compute the ratio below and compare to prior periods and peers |
| Expense disclosure | Expense categories renamed or regrouped between periods | Obscuring cost trends | Request prior-period category definitions and the underlying CODM packages |
| Expense disclosure | Disclosed expense categories differ from those in investor presentations | Inconsistent definition of the CODM measure | Compare note disclosures to earnings call slides and board packs |
| Reconciliation | Large unexplained reconciling items or rising unallocated costs | Costs parked outside segment results | Trace each item to ledgers and allocation policies |

#### Analytical Ratios

For segment $i$:

$$\text{Other-items ratio}_i = \frac{\text{Other segment items}_i}{R_i}, \qquad \text{Segment margin}_i = \frac{P_i}{R_i}$$

#### Worked Example: Other Segment Items Analysis

Segment X (amounts in $ millions).

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| Revenue | 760 | 800 |
| Cost of materials | (400) | (420) |
| Personnel | (150) | (160) |
| Marketing | (55) | (60) |
| Other segment items | (15) | (40) |
| **Segment profit** | **140** | **120** |

**Output**

- Year 1 other-items ratio: $15 / 760 = 1.97\%$. Year 2: $40 / 800 = 5.00\%$.
- Year 1 segment margin: $140 / 760 = 18.42\%$. Year 2: $120 / 800 = 15.00\%$.
- Named categories grew roughly in line with revenue, but the residual rose from 15 to 40, which is a 167% increase against 5.3% revenue growth.

**Conclusion:** the growth of the residual is the first item to investigate. Obtain its composition, determine whether costs previously in named categories were reclassified, and test whether any allocated amounts changed in basis.

#### Evidence Sources for CODM Identification and Measures

- Board and executive committee minutes.
- Monthly management reporting packages, the document that defines what is "regularly provided."
- Budget approval records and segment manager reporting lines.
- Compensation plans tied to segment results.
- Investor day and earnings call materials.

[Inference] Securities regulators' staff comment letters commonly raise questions about CODM identification, aggregation judgments, and segment measures. The specific letters and current themes should be checked in the regulator's public comment letter database.

### Common Errors

- Aggregating segments because they are in the same industry, without testing economic similarity and all five similarity areas.
- Treating aggregation as mandatory.
- Excluding intersegment revenue from the 10% revenue test.
- Using consolidated net income, instead of the greater of combined profits and combined losses, as the profit test denominator.
- Testing a loss-making segment on its signed amount instead of its absolute amount.
- Failing to run the 75% test, or running it with total revenue instead of external revenue.
- Combining small segments without checking the majority-of-criteria condition.
- Omitting the description of "other segment items," or leaving it as an unexplained plug.
- Disclosing expense categories that differ from those the CODM actually receives.
- Not restating prior periods when a segment newly becomes reportable.

### Checkpoints

**Checkpoint 1.** Two segments sell the same product class to the same customers through the same channels under the same regulation, but one has an average gross margin of 40% and the other 15%. May they be aggregated?

*Answer:* Probably not. The similarity areas are satisfied, but the economic characteristics are not similar, and all conditions must be met.

**Checkpoint 2.** Combined revenue of all operating segments is $2,000 million. Segment K has external revenue of $150 million and intersegment revenue of $60 million. Does K pass the revenue test?

*Answer:* The threshold is $200 million. K's total revenue is $150 + 60 = 210$, so it passes.

**Checkpoint 3.** Profitable segments earn $90 million and $60 million combined, and one segment loses $170 million. What is the base for the profit test, and does a segment with a $16 million loss pass?

*Answer:* The combined profit is $150 million and the absolute combined loss is $170 million. The greater is $170 million, so the threshold is $17 million. A $16 million loss fails this test.

**Checkpoint 4.** Reportable segments have external revenue of $680 million and consolidated revenue is $950 million. Is the 75% test met?

*Answer:* $680 / 950 = 71.6\%$, which is below 75%. Additional segments must be identified as reportable until the coverage reaches at least $712.5 million.

**Checkpoint 5.** A segment's revenue less disclosed significant expenses is $310 million and its reported profit is $270 million. What must be disclosed?

*Answer:* The $40 million difference is "other segment items," and its amount and the composition must be disclosed.

**Checkpoint 6.** Under ASC 280 after ASU 2023-07, must an entity disclose an expense category that the CODM does not receive?

*Answer:* No. The requirement applies to significant expenses regularly provided to the CODM and included in the reported measure of segment profit or loss.

### Next Steps

Apply the three gates to a set of real filings.

1. Identify the CODM and segment structure from the notes and management discussion.
2. Rebuild the three threshold tests and the 75% test from the segment table, and compare the result with the reported structure.
3. Evaluate any aggregation against multi-year margin, growth, and capital intensity.
4. Compute the other-items ratio and segment margins across periods, and reconcile segment expenses to consolidated expenses.

**Related Topics**

- Entity-wide disclosures (products and services, geographic areas, major customers)
- Identification of the CODM and matrix organizations
- Segment reconciliations and unallocated corporate costs
- Goodwill allocation to reporting units and cash-generating units
- Transfer pricing and intersegment eliminations
- Interim segment disclosures under IAS 34 and ASC 270
- Non-GAAP measures and alternative segment profit measures
- IFRS 18 consequential amendments to IFRS 8
- SEC staff comment letter themes on segment reporting
- Forensic analysis of "other segment items" and reclassified expense categories