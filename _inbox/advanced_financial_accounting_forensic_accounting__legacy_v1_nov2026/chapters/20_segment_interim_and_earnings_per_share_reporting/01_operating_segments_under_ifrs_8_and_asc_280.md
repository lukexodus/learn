## Operating Segments under IFRS 8 and ASC 280


### Prerequisites

Four concepts are needed first. Each is defined briefly here.

| Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- |
| Consolidated financial statements | Segment data is a disaggregation of consolidated totals, and every segment disclosure must reconcile back to them. | The combined statements of a parent and its controlled subsidiaries, with intragroup balances and transactions eliminated. |
| Intersegment (intragroup) transactions | The revenue thresholds include intersegment revenue, while consolidated revenue excludes it. | Sales or transfers between parts of the same reporting entity, eliminated on consolidation. |
| Management accounting vs. financial accounting measures | Segment measures follow internal reporting, not necessarily GAAP or IFRS. | Internal reports may use different cost allocations, currencies, or accounting policies from the external statements. |
| Public reporting entity | Both standards apply only to entities with publicly traded securities (or in the process of issuing them). | Entities whose debt or equity instruments trade in a public market. |

### Purpose and the Management Approach

IFRS 8 *Operating Segments* (IASB) and ASC 280 *Segment Reporting* (FASB) share one core idea, the **management approach**. Segment information is reported the way the entity's chief operating decision maker (CODM) organizes and reviews the business.

**Key Points**

- Users of financial statements see the business through management's eyes, which improves the predictive value of the disclosures.
- Segments are not defined by the standard-setter's industry taxonomy. They follow internal reporting lines.
- Segment measures need not conform to IFRS or US GAAP. The measure disclosed is the one the CODM actually uses.
- Because segments follow internal structure, a change in internal organization changes the segments.
- Reconciliations to consolidated amounts keep the internally derived numbers connected to audited totals.

**Concrete Example**

A diversified company reports internally to its CEO in three divisions: Consumer Foods, Industrial Packaging, and Logistics. The CEO reviews monthly division results and decides on capital allocation by division. Those three divisions are candidates for operating segments, even if the external statements are also organized by legal entity or geography.

### Scope

| Aspect | IFRS 8 | ASC 280 |
| --- | --- | --- |
| Entities covered | Entities whose debt or equity instruments are traded in a public market, or that file (or are in the process of filing) financial statements with a securities commission or regulator to issue instruments in a public market | Public entities, meaning those with publicly traded securities or that file financial statements with a regulator for public issuance |
| Nonpublic entities | Not required to apply | Not required to apply |
| Voluntary disclosure | An entity that voluntarily provides segment information that does not comply with IFRS 8 must not describe it as segment information | ASC 280 does not provide an equivalent labeling restriction |
| Level of statements | Consolidated statements where the parent presents them; separate statements of the parent are covered when they are the ones filed | Consolidated statements of the public entity |

### Step 1: Identify Operating Segments

#### Definition

An **operating segment** is a component of an entity that meets all three of the following (IFRS 8.5; ASC 280-10-50-1):

1. It engages in business activities from which it may earn revenues and incur expenses. This includes revenues and expenses from transactions with other components of the same entity.
2. Its operating results are regularly reviewed by the CODM to make decisions about resources to allocate to the segment and to assess its performance.
3. Discrete financial information is available for it.

#### The CODM

The CODM is a **function**, not a job title (IFRS 8.7; ASC 280-10-50-5). It is the person or group that allocates resources to, and assesses the performance of, the operating segments.

- It is often the CEO or COO, an executive committee, or occasionally the board.
- Identification depends on facts. Who approves the budget? To whom do segment managers report? Which forum reviews performance packages?
- A **segment manager** is typically accountable to the CODM for the segment's results and maintains regular contact with the CODM.

#### Inclusions and Exclusions

| Component | Operating segment? | Reasoning |
| --- | --- | --- |
| Division reviewed monthly by the CODM with discrete P&L | Yes | Meets all three criteria |
| Start-up unit with no revenue yet | Yes, if reviewed and managed as a unit | The standards require only that it *may* earn revenues |
| Vertically integrated unit selling mainly to other segments | Yes, if managed that way | Intersegment revenue counts (IFRS 8.9) |
| Corporate headquarters | Generally no | Earns no revenues, or only incidental revenues |
| Post-employment benefit plans (IFRS 8.5) | No | Not an operating segment by definition |

#### Matrix Organizations

When the CODM reviews results by both product and geography, the entity must decide which dimension defines the segments.

- **IFRS 8.10** applies the *core principle*. Segments are determined so that users can evaluate the nature and financial effects of the entity's business activities and economic environments.
- **ASC 280-10-50-9** is more prescriptive. If the CODM uses a matrix and the segment managers are responsible for products and services, the product and service components are the operating segments.

### Step 2: Aggregate Operating Segments (Optional)

Two or more operating segments **may** be aggregated into one if aggregation is consistent with the core principle and the segments share similar economic characteristics. They must also be similar in **each** of the following (IFRS 8.12; ASC 280-10-50-11):

1. The nature of the products and services.
2. The nature of the production processes.
3. The type or class of customer.
4. The methods used to distribute products or provide services.
5. The nature of the regulatory environment, if applicable.

**Key Points**

- Aggregation is permitted, not required.
- "Similar economic characteristics" is typically evaluated using long-term average gross margins, sales growth, and capital intensity. Segments whose margins diverge persistently are difficult to aggregate.
- Aggregation is a judgment area that regulators and auditors scrutinize closely.

**Example**

Two retail divisions, a mall-based chain and a street-front chain, show long-term gross margins of 38% and 37%. Both sell the same product class to the same customer type, use similar distribution, and face the same regulation. They may be aggregated. If one division's margin were 38% and the other's were 12%, aggregation would be hard to defend.

### Step 3: Apply Quantitative Thresholds

#### The Three 10% Tests

An operating segment (or aggregated segment) is **reportable** if it meets at least one of the following (IFRS 8.13; ASC 280-10-50-12):

**Revenue test**, with revenue including intersegment sales:

$$R_i \ge 0.10 \times \sum_{j} R_j$$

**Profit or loss test**, in absolute value:

$$|P_i| \ge 0.10 \times \max\left(\sum_{P_j > 0} P_j,\ \left|\sum_{P_j < 0} P_j\right|\right)$$

The denominator is the greater of the combined profit of all profitable segments and the absolute combined loss of all loss-making segments.

**Asset test**:

$$A_i \ge 0.10 \times \sum_{j} A_j$$

#### The 75% Coverage Test

After the 10% tests, the **external revenue** of reportable segments must be at least 75% of consolidated revenue (IFRS 8.15; ASC 280-10-50-14):

$$\sum_{i \in \text{reportable}} E_i \ge 0.75 \times R_{\text{consolidated}}$$

If it is not, additional operating segments must be identified as reportable, even if they fall below the 10% thresholds, until the 75% level is reached.

#### Other Rules

- **Combining small segments.** Segments below all thresholds may be combined if they share a majority of the aggregation criteria and have similar economic characteristics.
- **"All other segments."** Remaining segments and other business activities are grouped in an "all other" category with the sources of revenue described.
- **Continuity.** A segment reportable in the prior period may continue to be reported if management judges it to be of continuing significance (IFRS 8.17).
- **Newly reportable segment.** Prior-period data is restated to reflect it, unless the information is unavailable and the cost to develop it would be excessive (IFRS 8.18).
- **Practical limit.** If reportable segments exceed about ten, the entity should consider whether a practical limit has been reached (IFRS 8.19; the ASC 280 guidance is analogous).

#### Process Flow

```mermaid
flowchart TD
    A[Identify components reviewed by CODM] --> B{Meets operating segment definition?}
    B -- No --> B1[Not a segment: corporate HQ, pension plans]
    B -- Yes --> C{Aggregation criteria met and elected?}
    C -- Yes --> C1[Combine into one operating segment]
    C -- No --> D
    C1 --> D[Apply 10 percent thresholds]
    D --> E{Revenue, profit or loss, or assets at least 10 percent?}
    E -- Yes --> F[Reportable segment]
    E -- No --> G[Candidate for All Other or voluntary reporting]
    F --> H{Reportable external revenue at least 75 percent of consolidated?}
    G --> H
    H -- No --> I[Add more segments until 75 percent met]
    H -- Yes --> J{More than about ten reportable segments?}
    I --> J
    J -- Yes --> K[Consider practical limit and detail level]
    J -- No --> L[Prepare segment, reconciliation, and entity-wide disclosures]
    K --> L
```

#### Worked Example: Threshold Testing

A public company has six operating segments (amounts in $ millions). Consolidated revenue is $1,000 million.

| Segment | External revenue | Intersegment revenue | Total revenue | Profit (loss) | Assets |
| --- | --- | --- | --- | --- | --- |
| A | 400 | 50 | 450 | 90 | 600 |
| B | 300 | 20 | 320 | 60 | 450 |
| C | 150 | 0 | 150 | (30) | 200 |
| D | 60 | 10 | 70 | 8 | 90 |
| E | 40 | 0 | 40 | 5 | 60 |
| F | 50 | 20 | 70 | (10) | 100 |
| **Total** | **1,000** | **100** | **1,100** |  | **1,500** |

**Revenue test.** The threshold is $0.10 \times 1{,}100 = 110$. A (450), B (320), and C (150) pass. D, E, and F (70, 40, 70) fail.

**Profit test.**

- Combined profit of profitable segments: $90 + 60 + 8 + 5 = 163$.
- Combined loss of loss-making segments: $30 + 10 = 40$.
- The greater is 163, so the threshold is $0.10 \times 163 = 16.3$.
- A (90), B (60), and C (|−30| = 30) pass. D (8), E (5), and F (10) fail.

**Asset test.** The threshold is $0.10 \times 1{,}500 = 150$. A (600), B (450), and C (200) pass. D, E, and F (90, 60, 100) fail.

**Result.** A, B, and C are reportable.

**75% test.** External revenue of A, B, and C is $400 + 300 + 150 = 850$, which is 85% of $1,000 million. The test is met, and D, E, and F fall into "all other."

**Variation.** Suppose consolidated revenue were $1,200 million because $200 million arises from activities outside any operating segment. Then 75% is $900 million, and $850 million fails the test.

- Segment D must be added as reportable, giving $850 + 60 = 910 \ge 900$.
- The entity chooses which additional segment(s) to add, based on judgment.

### Step 4: Segment Disclosures

#### General Information (IFRS 8.22; ASC 280-10-50-21)

- Factors used to identify reportable segments, such as products, geography, regulatory environment, or a combination.
- Whether operating segments have been aggregated.
- The types of products and services from which each reportable segment derives revenues.

#### Profit or Loss, Assets, and Liabilities

| Item | IFRS 8 (para. 23–24) | ASC 280 (50-22 and 50-25) |
| --- | --- | --- |
| Measure of profit or loss | Required for each reportable segment | Required for each reportable segment |
| Total assets | Only if regularly provided to the CODM | Required for each reportable segment |
| Total liabilities | Only if regularly provided to the CODM | Not required |
| Specified amounts (external revenue, intersegment revenue, interest revenue and expense, depreciation and amortization, income tax, equity-method income, material non-cash items) | Disclosed if included in the measure of segment profit or loss reviewed by the CODM, or otherwise regularly provided to it | Same conditions |
| Equity-method investments and additions to non-current (long-lived) assets | Disclosed if included in the segment asset measure or regularly provided | Same conditions |

Interest revenue and interest expense may be reported net if most segment revenues are interest and the CODM relies primarily on net interest revenue.

#### Measurement (IFRS 8.25–27; ASC 280-10-50-28 and 50-29)

- Each item is reported at the amount used by the CODM, regardless of GAAP or IFRS conformity.
- If the CODM uses more than one measure of segment profit or loss, the reported measure is the one determined using principles most consistent with the consolidated financial statements.

The entity must explain:

- The basis of accounting for intersegment transactions.
- The nature of differences between segment measures and consolidated amounts.
- Changes in measurement methods from prior periods.
- The nature and effect of asymmetrical allocations, for example allocating depreciation to a segment without allocating the related asset.

#### Reconciliations (IFRS 8.28; ASC 280-10-50-30)

Totals of the following must be reconciled to the corresponding consolidated amounts:

- Segment revenues.
- Segment profit or loss, to income before income taxes and discontinued operations (or to after-tax income if tax is allocated).
- Segment assets.
- Segment liabilities (IFRS, where disclosed).
- Any other material disclosed item.

All material reconciling items are separately identified and described.

#### Worked Example: Reconciliations

Using the earlier data, with A, B, and C reportable, "all other" combining D, E, and F, and additional assumptions:

| Revenue reconciliation | $ millions |
| --- | --- |
| Total revenue of reportable segments (450 + 320 + 150) | 920 |
| Revenue of "all other" (70 + 40 + 70) | 180 |
| Elimination of intersegment revenue | (100) |
| **Consolidated revenue** | **1,000** |

| Profit reconciliation | $ millions |
| --- | --- |
| Profit of reportable segments (90 + 60 − 30) | 120 |
| Profit of "all other" (8 + 5 − 10) | 3 |
| Unallocated corporate expenses (assumed) | (40) |
| Interest expense not allocated (assumed) | (25) |
| Elimination of intersegment profit in inventory (assumed) | (5) |
| **Consolidated income before income taxes** | **53** |

| Asset reconciliation | $ millions |
| --- | --- |
| Assets of reportable segments (600 + 450 + 200) | 1,250 |
| Assets of "all other" (90 + 60 + 100) | 250 |
| Corporate assets such as cash and deferred tax assets (assumed) | 180 |
| Elimination of intersegment receivables (assumed) | (60) |
| **Consolidated total assets** | **1,620** |

#### Changes in Segment Structure (IFRS 8.29–30; ASC 280-10-50-34 and 50-35)

- When the internal organization changes so that reportable segments change, prior-period information is **restated** to the new structure, unless it is impracticable.
- If restatement is impracticable, the entity discloses current-period segment information under both the old and new structures, unless that is also impracticable.
- Goodwill reallocation from a structural change interacts with impairment accounting. See Related Topics.

### Step 5: Interim Reporting of Segment Information

- **IAS 34.16A(g)** requires, in interim financial reports, revenue from external customers and intersegment revenue (if reviewed by the CODM), a measure of segment profit or loss, total assets and liabilities if materially changed and regularly provided, a description of measurement differences from the last annual statements, and a reconciliation of segment profit or loss to the entity's pre-tax result.
- **ASC 280-10-50-32** requires comparable interim disclosures, plus a description of changes in segment basis or measurement.
- Since ASU 2023-07, US GAAP interim reports must also include the new annual segment disclosures described below.

### ASU 2023-07: Improvements to Reportable Segment Disclosures

ASU 2023-07 amended ASC 280. It is effective for fiscal years beginning after December 15, 2023, and for interim periods within fiscal years beginning after December 15, 2024. It is applied retrospectively to all periods presented, and early adoption is permitted.

| Requirement | Detail |
| --- | --- |
| Significant segment expenses | Disclose, for each reportable segment, significant expense categories that are regularly provided to the CODM and included in the reported measure of segment profit or loss |
| "Other segment items" | Disclose the amount and a description of the composition of the difference between segment revenue less significant expenses and the reported segment profit or loss |
| Interim periods | All annual segment profit or loss and asset disclosures also required in interim periods |
| Multiple profit measures | The entity may report additional measures of segment profit or loss that the CODM uses, but at least one reported measure must be consistent with the principles most consistent with the consolidated financial statements |
| CODM identification | Disclose the title and position of the CODM, and explain how the CODM uses the reported segment profit or loss measure(s) in assessing performance and allocating resources |
| Single reportable segment | An entity with a single reportable segment must provide all disclosures required by ASC 280, including the new ones |

**Illustration: Significant Expenses for Segment A**

| Segment A | $ millions |
| --- | --- |
| Revenue | 450 |
| Cost of materials | (200) |
| Personnel costs | (80) |
| Freight and distribution | (40) |
| Other segment items (description required) | (40) |
| **Segment profit** | **90** |

**Output check:** $450 - 200 - 80 - 40 - 40 = 90$.

**IFRS note.** IFRS 8 already requires disclosure of specified expense and income amounts included in the CODM's measure of profit or loss. IFRS 18 *Presentation and Disclosure in Financial Statements*, effective for annual periods beginning on or after 1 January 2027, makes consequential amendments to IFRS 8. [Unverified] The precise wording of those IFRS 8 amendments, and any further IASB changes to IFRS 8 since then, should be confirmed against the current standard text.

### Step 6: Entity-Wide Disclosures

These apply to **all** entities within scope, including those with a single reportable segment (IFRS 8.31–34; ASC 280-10-50-38 to 50-42), unless the information is already given in the segment disclosures.

| Disclosure | Requirement |
| --- | --- |
| Products and services | External revenues from each product or service, or group of similar ones, unless impracticable |
| Geographic areas | External revenues attributed to the entity's country of domicile and to all foreign countries in total, and to individual material countries |
| Non-current assets | Non-current assets by domicile and foreign countries. They exclude financial instruments, deferred tax assets, post-employment benefit assets, and rights under insurance contracts (IFRS) or the equivalent long-lived asset exclusions (ASC) |
| Major customers | If revenue from a single customer is 10% or more of entity revenue, disclose that fact, the total revenue from each such customer, and the segment(s) reporting it. The customer's identity need not be disclosed |

**Customer aggregation rule.** A group of entities known to the reporting entity to be under common control is a single customer. Government bodies (including agencies under the same government) are treated as a single customer.

**Example**

Consolidated revenue is $1,000 million, and Customer X purchases $140 million from segments A and B. Since 14% exceeds 10%, the entity discloses the fact of the concentration, the $140 million, and that the revenue is reported in segments A and B.

### IFRS 8 vs. ASC 280: Summary of Differences

| Topic | IFRS 8 | ASC 280 |
| --- | --- | --- |
| Segment assets | Only if regularly provided to the CODM | Required |
| Segment liabilities | Only if regularly provided to the CODM | Not required |
| Matrix structures | Core principle with judgment | Prescriptive: product/service components are segments |
| Long-lived asset geography | Non-current assets with specified exclusions | Long-lived assets with specified exclusions |
| Significant segment expenses | Specified items if in the CODM's measure or regularly provided | Required under ASU 2023-07 for expenses regularly provided to the CODM |
| Multiple profit measures | The measure most consistent with the entity's financial statements | Additional measures permitted (ASU 2023-07), subject to the consistency requirement |
| Goodwill link | Cash-generating units not larger than an operating segment (IAS 36.80) | Reporting units at, or one level below, an operating segment (ASC 350-20-35-33) |
| Interim disclosures | IAS 34.16A(g) | ASC 280-10-50-32, expanded by ASU 2023-07 |

**Conclusion on convergence.** The two standards are broadly converged on the management approach, definition, and thresholds. They differ mainly in assets and liabilities, matrix guidance, and the recent US GAAP expense disclosures.

### Forensic Accounting Perspective

Segment reporting is a recurring area of scrutiny because it depends on management judgment about internal structure, aggregation, and measurement.

#### Red Flags and Procedures

The indicators below are analytical heuristics. [Inference] They are based on commonly discussed patterns and do not prove misreporting on their own.

| Indicator | What it may signal | Forensic procedure |
| --- | --- | --- |
| Frequent re-segmentation | Obscuring adverse trends or poor performers | Compare restated and original segment figures; examine the timing against poor results |
| Aggregation of segments with divergent margins | Masking weak segments inside a profitable one | Test long-term margin, growth, and capital intensity of the aggregated components |
| Large or growing "all other" category | Hiding unreportable but significant activity | Examine composition and the revenue sources described |
| Large unexplained reconciling items | Costs or gains parked outside segment results | Trace each reconciling item to ledgers and board packages |
| Unallocated corporate costs rising | Cost shifting to flatter segment margins | Compute $\text{Unallocated ratio} = \dfrac{\text{Unallocated costs}}{\text{Consolidated revenue}}$ across periods |
| Intersegment pricing changes | Shifting profit between segments or tax jurisdictions | Compare transfer prices with arm's-length benchmarks and elimination entries |
| Disclosed segment measure differs from investor presentations | Inconsistent identification of the CODM's measure | Compare 10-K or annual report notes with earnings call slides and the CODM package |
| Non-GAAP-style segment measures | Inflated segment profit | Check consistency with the information actually provided to the CODM |
| Segments inconsistent with goodwill reporting units or cash-generating units | Impairment testing at a level that avoids losses | Map goodwill allocation to segment structure |

#### Analytical Ratios

For segment $i$:

$$\text{Segment margin}_i = \frac{P_i}{R_i}, \qquad \text{Segment asset turnover}_i = \frac{E_i}{A_i}$$

Review trends in each, and compare the sum of segment results to consolidated results. A widening gap with no corresponding corporate or elimination explanation warrants investigation.

#### Evidence Sources for CODM Identification

- Board and executive committee minutes.
- Monthly management reporting packages.
- Budget approval documents.
- Organization charts and compensation plans tied to segment results.
- Investor day and earnings call materials.

[Inference] Staff comment letters from securities regulators have commonly raised questions about CODM identification, aggregation judgments, and multiple profit measures. The specific letters and current themes should be checked directly in the regulator's public comment letter database.

### Common Errors

- Treating geographic regions as segments when the CODM reviews results by product.
- Counting only external revenue in the 10% revenue test. The test uses total revenue including intersegment sales.
- Applying the profit test against net consolidated profit rather than the greater of combined profits and combined losses.
- Failing to apply the 75% test after the 10% tests.
- Omitting the explanation of measurement differences and asymmetrical allocations.
- Forgetting entity-wide disclosures when there is only one segment.
- Not restating prior periods after a structure change.

### Checkpoints

**Checkpoint 1.** Why is corporate headquarters usually not an operating segment?

*Answer:* It generally earns no revenues, or only incidental revenues, so it fails the first criterion of the definition.

**Checkpoint 2.** Segment G has revenue of $80 million (including $30 million intersegment). Combined segment revenue is $900 million. Does G pass the revenue test?

*Answer:* The threshold is $90 million. G's total revenue of $80 million is below it, so G fails that test. It must be tested against the profit and asset tests.

**Checkpoint 3.** Segments earn profits of $70 million and $50 million, and one segment loses $100 million. What is the base for the 10% profit test?

*Answer:* The combined profit is $120 million and the absolute combined loss is $100 million. The greater is $120 million, so the threshold is $12 million.

**Checkpoint 4.** What are two ASU 2023-07 disclosures that did not previously exist in ASC 280?

*Answer:* Examples are significant segment expenses with "other segment items," and the title and position of the CODM with an explanation of how its measure is used.

**Checkpoint 5.** Under what condition must IFRS 8 segment liabilities be disclosed?

*Answer:* When such amounts are regularly provided to the CODM.

### Next Steps

Apply the process to a set of real filings:

1. Identify the CODM and the segment structure from the notes and MD&A.
2. Rebuild the thresholds from the segment table.
3. Reconcile segment totals to consolidated amounts.
4. Compare the segment structure with goodwill allocation and investor materials.

**Related Topics**

- Interim financial reporting under IAS 34 and ASC 270
- Goodwill allocation to reporting units and cash-generating units
- Transfer pricing and intersegment eliminations
- Non-GAAP measures and segment profit measures
- Earnings per share reporting
- Disaggregation of revenue under IFRS 15 and ASC 606
- IFRS 18 consequential amendments to IFRS 8
- SEC staff comment letter themes on segment reporting
- Forensic analysis of reconciling items and unallocated corporate costs