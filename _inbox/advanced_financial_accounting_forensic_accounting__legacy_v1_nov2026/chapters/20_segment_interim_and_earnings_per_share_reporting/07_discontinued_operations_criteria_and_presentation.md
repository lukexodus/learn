## Discontinued Operations Criteria and Presentation

### Overview and Scope

Discontinued operations reporting separates the results of a disposed business from the entity's ongoing results, so financial statement users can evaluate recurring performance. US GAAP governs it in FASB ASC 205-20 (*Presentation of Financial Statements, Discontinued Operations*), as amended by ASU 2014-08, together with ASC 360-10 (held-for-sale classification and measurement). IFRS governs it in IFRS 5 (*Non-current Assets Held for Sale and Discontinued Operations*).

**Key Points**

- Under US GAAP, a disposal qualifies only if it represents a **strategic shift that has, or will have, a major effect** on operations and financial results.
- Qualifying results are reported as a single separate component below income from continuing operations, net of tax, with prior periods recast.
- The classification is a presentation matter. Measurement of the disposal group follows held-for-sale rules: lower of carrying amount or fair value less cost to sell.
- The classification and the "major effect" judgment are common targets for earnings management, which makes this a core forensic accounting topic.
- Paragraph references are given to the extent they are well established. Verify them against the current Codification, because behavior and effective dates can vary by entity type and adoption status.

### Definitions Refresher

| Term | Meaning |
| --- | --- |
| Component of an entity | Operations and cash flows that can be clearly distinguished, operationally and for financial reporting purposes, from the rest of the entity. A component may be a reportable segment, operating segment, reporting unit, subsidiary, or asset group. |
| Disposal group | Assets to be disposed of together as a group in one transaction, with the liabilities directly associated with them that will be transferred in the same transaction. |
| Held for sale (HFS) | A classification for a disposal group that meets all six criteria in ASC 360-10-45-9 (listed below). |
| Cost to sell | Incremental direct costs of the transaction, such as broker commissions, legal fees, and transfer taxes. It excludes costs of the ongoing business, such as general overhead. |
| Intraperiod tax allocation | Allocation of total income tax expense among continuing operations, discontinued operations, and other items (ASC 740-20-45), so each component is presented net of its own tax effect. |

### Criteria for Discontinued Operations (US GAAP)

#### The Two-Part Test

A disposal of a component or a group of components is reported in discontinued operations if **both** conditions hold (ASC 205-20-45-1B):

1. The component (or group) **meets one of the disposal events**:
   - It meets the criteria to be classified as held for sale.
   - It is disposed of by sale.
   - It is disposed of other than by sale, for example by abandonment or by distribution to owners in a spinoff.
2. The disposal **represents a strategic shift** that has (or will have) a major effect on the entity's operations and financial results.

#### Strategic Shift Examples

ASC 205-20-45-1C lists the following as examples of a strategic shift:

- A major geographical area of operations
- A major line of business
- A major equity method investment
- Other major parts of an entity

There is no bright-line quantitative threshold. Entities weigh qualitative and quantitative factors, such as the share of consolidated revenue, operating income, assets, and cash flows, and whether management has described the action as a change in strategy. [Inference] In practice, some preparers use internal screens in the range of 10% to 20% of a key metric. These are not authoritative thresholds, and a smaller disposal can still qualify if it changes the entity's strategic direction.

#### Held-for-Sale Criteria

All six must be met at the same date (ASC 360-10-45-9):

1. Management with the authority to approve the action commits to a plan to sell.
2. The disposal group is available for immediate sale in its present condition, subject only to terms usual and customary for such sales.
3. An active program to locate a buyer and other actions required to complete the plan have been initiated.
4. The sale is probable, and transfer is expected to qualify as a completed sale within one year (with limited exceptions for delays beyond the entity's control).
5. The disposal group is actively marketed at a price reasonable in relation to its current fair value.
6. It is unlikely that significant changes to the plan will be made or that the plan will be withdrawn.

#### Disposals Other Than by Sale

- **Abandonment:** The component is not classified as HFS while it is still used. Depreciation continues until abandonment. It is reported in discontinued operations when actually abandoned, if the strategic shift test is met.
- **Spinoff or distribution to owners:** Reported when the distribution occurs.
- **Acquired businesses:** A business that meets the HFS criteria at its acquisition date is presented as a discontinued operation at acquisition, without needing to pass the strategic shift test.

#### Legacy Guidance Comparison

| Feature | Before ASU 2014-08 | After ASU 2014-08 |
| --- | --- | --- |
| Core test | Operations and cash flows eliminated from ongoing operations, and no significant continuing involvement | Strategic shift with major effect |
| Eligible units | Component of an entity (with limited exceptions) | Component or group of components |
| Continuing involvement | Could prevent discontinued operations classification | Does not preclude classification, but disclosure is required |
| Frequency of reporting | Relatively common, even for small disposals | Less common, because the threshold is higher |
| Effective date | Superseded | Public business entities: annual periods beginning after December 15, 2014, and interim periods within those years. Other entities: annual periods beginning after December 15, 2014, and interim periods beginning after December 15, 2015. |

### Decision Framework

```mermaid
flowchart TD
    A[Identify the component or group of components] --> B{Operations and cash flows clearly distinguishable?}
    B -- No --> C[Not a component: account for as asset disposal within continuing operations]
    B -- Yes --> D{Disposal event occurred?}
    D -- Held for sale criteria met --> E{Strategic shift with major effect?}
    D -- Disposed by sale --> E
    D -- Abandoned or spun off --> E
    D -- None of these --> F[Continue to report in continuing operations]
    E -- No --> G[Report in continuing operations. Disclose pretax profit or loss if individually significant]
    E -- Yes --> H[Report as discontinued operations]
    H --> I[Measure disposal group at lower of carrying amount or fair value less cost to sell]
    I --> J[Present results net of tax below continuing operations]
    J --> K[Recast prior periods and reclassify prior balance sheet]
    K --> L[Provide required disclosures]
```

### Measurement of the Disposal Group

While a disposal group is classified as HFS:

- It is measured at the **lower of its carrying amount or fair value less cost to sell**.
- Depreciation and amortization of long-lived assets cease.
- A loss is recognized for any initial or subsequent write-down to fair value less cost to sell.
- A gain for a subsequent increase in fair value less cost to sell is recognized, but only up to the cumulative loss previously recognized.

$$\text{Write-down} = \max\left(0,\; CA - (FV - CTS)\right)$$

Here $CA$ is the carrying amount of the disposal group, $FV$ is fair value, and $CTS$ is cost to sell.

**Additional measurement considerations**

- **Goodwill:** If the component is part of a reporting unit and constitutes a business, goodwill is allocated to the disposed component based on relative fair values (ASC 350-20-40-1 through 40-7).
- **Foreign entities:** When the sale is of a foreign entity, the cumulative translation adjustment is included in the carrying amount for the HFS impairment evaluation, and it is released into the gain or loss on disposal (ASC 830-30).
- **Deferred taxes:** Outside basis differences of a subsidiary classified as HFS may require recognition of deferred taxes once the sale becomes the expected manner of recovery. [Version-dependent] Confirm the facts under ASC 740-30.
- **Change of plan:** If the HFS criteria are no longer met, the group is reclassified as held and used. It is measured at the lower of (a) its carrying amount before HFS classification, adjusted for depreciation that would have been recognized, and (b) fair value at the date of the decision not to sell. Its results are reclassified to continuing operations for all periods presented.

### Income Statement Presentation

#### Required Structure

1. Income from continuing operations (before and after tax)
2. Discontinued operations, presented as a separate component:
   - Income (loss) from operations of the discontinued component, net of tax
   - Gain (loss) on disposal or on HFS write-down, net of tax (which may alternatively be shown in the notes)
3. Net income
4. Net income attributable to noncontrolling interests and to the parent, when applicable

Per-share amounts for income from continuing operations and net income are presented on the face of the income statement. Per-share amounts for discontinued operations may be on the face or in the notes (ASC 260-10-45-5).

#### Allocation of Interest and Overhead

- Interest on debt that will be **assumed by the buyer** or that is **required to be repaid** as a result of the disposal is allocated to discontinued operations (ASC 205-20-45-6).
- Allocation of other consolidated interest is permitted only if the debt is not directly attributable to other operations, and it should be applied consistently.
- **General corporate overhead is not allocated** to discontinued operations.

#### Intra-Entity Transactions

[Inference] When the continuing and discontinued operations will continue to transact after disposal, some entities present the discontinued component's results as if transactions with the continuing business were with a third party, rather than eliminating them. Practice varies, so confirm the policy against the Codification and authoritative firm guidance.

#### Subsequent Adjustments

Adjustments to amounts previously reported in discontinued operations that directly relate to the disposal are classified **separately in discontinued operations in the current period** (ASC 205-20-45-4 and 45-5). Typical sources are:

- Purchase price adjustments and indemnification obligations to the buyer
- Resolution of contingencies from pre-disposal operations, such as environmental, litigation, and warranty matters
- Settlement of employee benefit plan obligations retained by the seller

### Balance Sheet and Cash Flow Presentation

**Balance sheet**

- Assets and liabilities of the discontinued component are presented **separately** from other assets and liabilities, and are not offset.
- Prior-period balance sheets are **reclassified** to be consistent with the current presentation (ASC 205-20-45-10).
- Major classes of assets and liabilities are disclosed on the face or in the notes.

**Cash flows**

- The statement of cash flows is not required to show discontinued operations separately, but it may do so.
- The entity discloses either total operating and investing cash flows of the discontinued operation, or its depreciation, amortization, capital expenditures, and significant operating and investing noncash items (ASC 230-10-50-7).

### Disclosure Requirements

For each period in which a discontinued operation is reported (ASC 205-20-50):

| Disclosure | Detail |
| --- | --- |
| Facts and circumstances | Description of the disposal, the expected manner and timing, and the reasons |
| Gain or loss | Amount recognized on disposal or on HFS classification, and its caption |
| Segment | The reportable segment in which the component was reported |
| Major line items | Major classes of line items making up pretax profit or loss, such as revenue, cost of sales, operating expenses, and interest expense |
| Pretax amounts | Pretax profit or loss, and the amount attributable to the parent when noncontrolling interests exist |
| Cash flow and noncash items | Operating and investing cash flows, or depreciation, amortization, capital expenditures, and significant noncash items |
| Assets and liabilities | Carrying amounts of the major classes of assets and liabilities in the disposal group |
| Continuing involvement | Nature of activities, such as supply agreements, transition services, guarantees, or retained interests, and the revenues and expenses arising from them, after the disposal date |
| Individually significant components | For disposals of an individually significant component that do not qualify, the pretax profit or loss of the component (ASC 205-20-50-1B) |

### Worked Examples

#### Example 1: Classification as Held for Sale and Income Statement Presentation

On October 1, 2026, a company with a December 31 year end commits to a plan to sell Division Z, a major line of business, and all six HFS criteria are met. The strategic shift test is satisfied. Assume a 25% tax rate. Amounts are in thousands of dollars, except per-share data.

**Facts**

| Item | Amount |
| --- | --- |
| Carrying amount of the Division Z disposal group (net) | 30,000 |
| Fair value of the disposal group | 26,000 |
| Cost to sell | 1,000 |
| Fair value less cost to sell | 25,000 |
| Division Z full-year revenue | 20,000 |
| Division Z cost of goods sold | 12,000 |
| Division Z operating expenses | 5,500 |
| Interest allocated (debt required to be repaid on sale) | 500 |

**Computation**

$$\text{Write-down} = 30{,}000 - (26{,}000 - 1{,}000) = 5{,}000$$



$$\text{Pretax operating income of Division Z} = 20{,}000 - 12{,}000 - 5{,}500 - 500 = 2{,}000$$



$$\text{After-tax operating income} = 2{,}000 \times (1 - 0.25) = 1{,}500$$



$$\text{After-tax write-down} = 5{,}000 \times (1 - 0.25) = 3{,}750$$

Assume the write-down is tax deductible when recognized and that there are 1,500 thousand weighted-average shares outstanding.

**Output: Income Statement, Year Ended December 31, 2026**

| Line Item | Amount |
| --- | --- |
| Revenues (continuing) | 80,000 |
| Costs and expenses (continuing) | (70,000) |
| Income from continuing operations before income taxes | 10,000 |
| Income tax expense | (2,500) |
| **Income from continuing operations** | **7,500** |
| Income from operations of Division Z, net of tax of $500 | 1,500 |
| Loss on write-down to fair value less cost to sell, net of tax benefit of $1,250 | (3,750) |
| **Loss from discontinued operations** | **(2,250)** |
| **Net income** | **5,250** |

| EPS Presentation | Basic EPS |
| --- | --- |
| Income from continuing operations | $5.00 |
| Loss from discontinued operations | $(1.50) |
| Net income | $3.50 |

The 2025 comparative income statement is recast so that Division Z's results move out of continuing operations into discontinued operations.

**Output: Balance Sheet, December 31, 2026 (disposal group)**

| Item | Amount |
| --- | --- |
| Receivables | 7,000 |
| Inventory | 9,000 |
| Property, plant and equipment, net (after $5,000 write-down) | 24,000 |
| **Assets held for sale** | **40,000** |
| Accounts payable | (9,000) |
| Accrued liabilities | (6,000) |
| **Liabilities held for sale** | **(15,000)** |
| **Net disposal group** | **25,000** |

The net disposal group equals fair value less cost to sell. The December 31, 2025 balance sheet is also reclassified to show Division Z's assets and liabilities in the same held-for-sale captions.

#### Example 2: Gain on Sale in the Following Period

Division Z is sold on March 15, 2027, for $27,000 in cash. Selling costs actually incurred are $1,000.

$$\text{Net proceeds} = 27{,}000 - 1{,}000 = 26{,}000$$



$$\text{Pretax gain} = 26{,}000 - 25{,}000 = 1{,}000$$



$$\text{After-tax gain} = 1{,}000 \times (1 - 0.25) = 750$$

**Output**

A $750 gain on disposal, net of tax, is reported in discontinued operations in 2027, along with Division Z's results through the sale date. The gain is within the $5,000 cumulative loss previously recognized, so it is not limited by the cap on subsequent recoveries.

#### Example 3: Subsequent Adjustment in a Later Period

In 2028, the company pays the buyer $400 under a working capital true-up clause.

$$\text{After-tax adjustment} = 400 \times (1 - 0.25) = 300$$

**Output**

A loss of $300, net of tax, is reported in 2028 within discontinued operations as an adjustment to a prior-period disposal. It is shown separately from the 2028 results of continuing operations, and the nature of the adjustment is disclosed.

#### Example 4: Does the Disposal Qualify?

| Scenario | Likely Treatment | Rationale |
| --- | --- | --- |
| Sale of one store from a chain of 500 | Continuing operations | Not a strategic shift with a major effect |
| Exit of an entire European segment representing a significant share of revenue | Discontinued operations | Major geographical area, strategic shift |
| Sale of a minor product line representing a small percentage of revenue | [Inference] Continuing operations | Likely lacks a major effect unless it changes strategic direction |
| Sale of a major equity method investment | [Inference] Potentially discontinued operations | Listed as a strategic shift example, subject to magnitude |
| Abandonment of a single manufacturing plant that is not a component | Continuing operations | Does not meet the component definition |
| Spinoff of a major business to shareholders | Discontinued operations | Disposal other than by sale, strategic shift |

### IFRS 5 Comparison

| Topic | US GAAP (ASC 205-20 and ASC 360-10) | IFRS (IFRS 5) |
| --- | --- | --- |
| Definition | Strategic shift with a major effect | Component that is a separate major line of business or geographical area, part of a single coordinated plan to dispose of one, or a subsidiary acquired exclusively for resale |
| HFS probability threshold | Probable | Highly probable |
| One-year expectation | Required, with limited exceptions | Required, with extensions for delays beyond the entity's control |
| Income statement presentation | Separate component below continuing operations, net of tax, with detail on the face or in notes | Single amount on the face of the statement of comprehensive income, comprising post-tax profit or loss and post-tax gain or loss on remeasurement or disposal, with analysis on the face or in notes |
| Prior-period balance sheet | Reclassified (ASC 205-20-45-10) | Not reclassified (IFRS 5.40) |
| Financing cash flows disclosure | Not required | Net cash flows from operating, investing, and financing activities must be disclosed |
| Interest allocation | Specific guidance in ASC 205-20-45-6 | No specific allocation guidance |
| Depreciation after HFS classification | Ceases | Ceases |
| Abandonment | Reported when abandoned, if the strategic shift test is met | Presented as discontinued when it ceases to be used, if the component qualifies |

[Inference] Application can differ for entities with complex facts. Consult the standard text for specific transactions.

### Forensic Accounting Perspective

Because discontinued operations are presented below the line and are often viewed by users as nonrecurring, the classification creates opportunities to shape perceived core earnings.

**Common Manipulation Patterns**

| Red Flag | Possible Manipulation | Investigative Test |
| --- | --- | --- |
| Chronic underperforming units moved to discontinued operations | Boosting continuing margins and growth rates | Compare continuing results before and after recasting. Review segment history for the unit. |
| Overhead or shared costs allocated to discontinued operations | Inflating continuing operating income | Reconcile the allocation to cost drivers. Confirm that general corporate overhead was not shifted. |
| Excess interest allocated to discontinued operations | Reducing interest expense in continuing operations | Compare allocated interest to debt actually repaid or assumed. |
| Large write-downs or reserves at HFS classification (big bath) | Creating cookie-jar reserves that later reverse as gains | Recompute fair value less cost to sell. Trace subsequent reversals. |
| Serial or recurring discontinued operations | Using the line as a recurring dumping ground | Trend discontinued items over many years against net income. |
| HFS classification timed to fiscal period ends | Meeting or missing targets | Inspect board minutes, offers, and marketing activity against the six HFS criteria. |
| Delayed HFS classification or reclassification back to held and used | Avoiding losses, or restoring depreciation holidays | Review the documented plan of sale and changes in intent. |
| Related-party or management buyers, seller financing, or above-market supply agreements | Disguised continuing involvement or round-tripped revenue | Test pricing against arm's-length data. Review side agreements and guarantees. |
| Costs of continuing operations recorded in discontinued operations | Improving continuing earnings | Test expense classification and cutoff for the disposal group. |
| Subsequent adjustments buried in continuing operations | Concealing losses on earlier disposals | Trace post-disposal indemnification and true-up payments. |

**Audit and Investigation Procedures**

1. Obtain the board approvals, plan of sale, offers received, and marketing materials, and test each of the six HFS criteria at the stated classification date.
2. Evaluate the component definition and the quantitative and qualitative strategic shift analysis, including management's consistency with prior disposals.
3. Recompute the write-down using independent valuation evidence, and test the estimate of cost to sell.
4. Test whether depreciation ceased at the correct date.
5. Reconcile the recast prior-period income statements and balance sheets to the originally reported amounts.
6. Review allocation methods for interest and overhead, and confirm that they are applied consistently.
7. Examine continuing involvement arrangements, such as supply, transition services, guarantees, and retained interests, for pricing and disclosure.
8. Trace tax effects for intraperiod allocation, deferred taxes on outside basis differences, and cumulative translation adjustment release.
9. Analyze quality-of-earnings metrics, such as income from continuing operations versus net income, and the frequency and size of discontinued items relative to peers.

**Conclusion**

Discontinued operations reporting under ASC 205-20 requires two things: a qualifying disposal event and a strategic shift with a major effect. Measurement follows held-for-sale rules, and presentation isolates the component's results, net of tax, with recast comparatives and extensive disclosures. IFRS 5 reaches similar goals with different definitions, presentation, and comparative balance sheet treatment. Forensic examiners should test the timing, the strategic shift judgment, the cost and interest allocations, and any continuing involvement for signs of earnings management.

**Related Topics**

- Held-for-sale classification and impairment testing of long-lived assets (ASC 360-10)
- Intraperiod tax allocation (ASC 740-20)
- Goodwill allocation on disposal of a business (ASC 350-20)
- Deconsolidation of a subsidiary and retained noncontrolling investments (ASC 810)
- Cumulative translation adjustment and foreign entity disposals (ASC 830-30)
- Segment reporting and the interaction with disposed components (ASC 280)
- Earnings per share presentation for discontinued operations (ASC 260)
- Quality of earnings analysis and earnings management detection