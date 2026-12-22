## Consolidation Procedures and Uniform Accounting Policies


### Scope and Purpose

Consolidated financial statements present a parent and its subsidiaries as a single economic entity. A **subsidiary** is an entity the parent controls. In short, control means the investor has power over the investee, exposure to its variable returns, and the ability to use that power to affect those returns. The parent combines its own financial information with that of each subsidiary and then removes the effects of internal dealings. A **noncontrolling interest (NCI)** is the equity in a subsidiary not attributable, directly or indirectly, to the parent.

This topic covers the mechanics (aggregation, eliminations, NCI attribution, reporting-date alignment) and the requirement that like transactions be accounted for consistently across the group. The main sources are IFRS 10 (paragraphs 19–22 and Appendix B86–B99) and ASC 810-10 (Subsections 25 and 45).

**Key Points**

- Consolidation is a **line-by-line aggregation at 100%** of subsidiary assets, liabilities, income and expenses, followed by adjustments and eliminations. NCI is shown separately.
- **IFRS 10 requires uniform accounting policies** for like transactions and events in similar circumstances (IFRS 10.19 and B87). US GAAP has no single equivalent paragraph. In practice, groups still apply consistent policies, and specialized industry principles are retained in consolidation under ASC 810-10-25-15.
- Intragroup balances and transactions are eliminated in full, including **unrealized profit** in assets such as inventory and property, plant and equipment.
- Subsidiary and parent statements should have the same reporting date. A gap of up to three months is tolerated under both frameworks, with adjustments or disclosure for significant events in the gap.
- Procedures generate many manual and "top-side" journal entries, which makes them a high-risk area for errors and manipulation.
- Details depend on facts, the reporting framework, and the version of each standard. Verify paragraph references against the current text.

### Consolidation Workflow

```mermaid
flowchart TD
    A["1. Confirm scope: identify subsidiaries under control analysis"] --> B["2. Align reporting dates and periods"]
    B --> C["3. Conform subsidiary accounting policies to group policies"]
    C --> D["4. Translate foreign operations to presentation currency"]
    D --> E["5. Aggregate parent and subsidiary items line by line"]
    E --> F["6. Eliminate parent investment against parent share of subsidiary equity at acquisition"]
    F --> G["7. Recognize fair value adjustments and goodwill, and measure NCI"]
    G --> H["8. Eliminate intragroup balances, transactions, dividends and unrealized profit"]
    H --> I["9. Recognize deferred tax on consolidation adjustments"]
    I --> J["10. Attribute profit or loss and OCI to owners of parent and NCI"]
    J --> K["11. Prepare consolidated statements and disclosures"]
```

The order is logical rather than rigidly sequential. In practice, steps run in parallel inside a consolidation system, with a controlled set of adjustments.

### Uniform Accounting Policies

#### The IFRS Requirement

IFRS 10.19 requires a parent to prepare consolidated financial statements using **uniform accounting policies for like transactions and other events in similar circumstances**. IFRS 10.B87 adds that if a group member uses accounting policies other than those adopted in the consolidated financial statements for like transactions and events in similar circumstances, appropriate adjustments are made to that member's financial statements in preparing the consolidated financial statements.

Related requirements:

- **Acquisition accounting.** At the acquisition date, the acquirer classifies and designates identifiable assets and liabilities (for example, financial instruments, leases, hedging relationships) based on contractual terms, economic conditions, and its operating or accounting policies at that date (IFRS 3.15, with exceptions for leases and insurance contracts).
- **Associates and joint ventures.** IAS 28.35–36 requires the investor's policies to be applied to the equity-accounted investee for like transactions, with adjustments made where the investee uses different policies.

#### Policies vs. Estimates

Uniform policies do not require uniform estimates. Policies are the specific principles, bases, conventions, rules and practices an entity applies. Estimates are judgments about uncertain amounts. Where facts differ between subsidiaries, different estimates can be appropriate even with identical policies.

| Area | Policy (must be uniform) | Estimate (may differ where facts differ) |
| --- | --- | --- |
| Inventory | Cost formula (FIFO or weighted average) | Net realizable value allowance |
| Property, plant and equipment | Cost model vs. revaluation model, depreciation method | Useful lives and residual values |
| Receivables | Impairment model (expected credit loss approach) | Loss rates for a local customer base |
| Development costs | Capitalization criteria | Whether criteria are met for a specific project |
| Revenue | Approach to identifying performance obligations and timing | Standalone selling prices, variable consideration estimates |
| Leases | Recognition exemptions elected | Lease term, incremental borrowing rate |

#### Typical Sources of Differences

- **Local GAAP statutory accounts.** Subsidiaries in many jurisdictions keep ledgers under local GAAP for tax and statutory purposes. A "GAAP bridge" or conversion schedule adjusts to group GAAP for consolidation.
- **Industry practice.** Inventory costing, revenue recognition for long-term contracts, and provisioning conventions vary by country and sector.
- **Acquired subsidiaries.** Newly acquired entities need a transition plan to convert their policies from the acquisition date.
- **Policy options within a standard.** IFRS allows choices (for example, cost vs. fair value for investment property, interest paid classification in cash flows). The group must choose and apply one.

#### US GAAP Treatment

US GAAP does not contain a paragraph equivalent to IFRS 10.B87. The following principles apply.

- The overall objective of consolidated statements is to present the group as a single economic entity. [Inference] Consistent application of accounting policies is therefore the practical standard, supported by the general consistency principle (ASC 250 on accounting changes).
- **Specialized industry principles are retained.** ASC 810-10-25-15 states that the specialized accounting principles of a subsidiary are generally retained in consolidation. Examples are an insurance or broker-dealer subsidiary within an industrial group.
- **LIFO.** US GAAP permits LIFO for some inventories. IFRS prohibits it. A US-based subsidiary using LIFO within an IFRS-reporting group must convert to an IFRS-acceptable cost formula for consolidation.
- Under the equity method (ASC 323), the investor is generally not required to conform the investee's policies, which contrasts with IAS 28.

#### Changing Policies

- A voluntary change in the group's accounting policy follows IAS 8 (retrospective application, with exceptions) or ASC 250 (retrospective application to prior periods, if the change is to a preferable principle).
- A subsidiary's policy change made only to align with the group is applied as part of the consolidation adjustment. [Inference] It is typically not a change in the group's policy.

### Reporting Dates and Periods

**IFRS (IFRS 10.B92–B93).**

- The financial statements used for consolidation have the same reporting date.
- If the dates differ, the subsidiary prepares additional financial information as of the parent's date, unless impracticable.
- If impracticable, the parent uses the subsidiary's most recent financial statements, adjusted for significant transactions or events between the two dates. The difference between the subsidiary's date and the parent's date must not be more than three months, and the length of the reporting periods and the difference in dates must be the same from period to period.

**US GAAP (ASC 810-10-45-12).** A subsidiary's fiscal period ending up to roughly three months from the parent's may be used. Recognition should be given, by disclosure or otherwise, to the effect of intervening events that materially affect financial position or results of operations. [Inference] SEC registrants should also check Regulation S-X requirements on fiscal period differences.

**Example: Different Reporting Dates**

Parent P has a 31 December year-end. Subsidiary S has a 30 September year-end. S's 30 September statements show net assets of 600 CU. In October, S sold a building (carrying amount 100 CU) for 140 CU in cash.

- The gap is three months, within the permitted limit.
- Under IFRS, P adjusts S's statements for the significant transaction: recognize a gain of 40 CU (before tax) in the consolidated results for the year ended 31 December, together with the cash and derecognized building. If practicable, S would instead prepare statements as of 31 December.
- Under US GAAP, the effect of the sale is recognized or disclosed. [Inference] Many groups choose recognition so that consolidated amounts reflect the transaction.

**Output:** The consolidated statements reflect the building sale in the period it occurred, preventing a mismatch between subsidiary and group performance.

### Aggregation and Acquisition-Date Eliminations

#### Elimination of the Investment

At the acquisition date, the parent's investment in the subsidiary is eliminated against the parent's share of the subsidiary's equity. The difference, after recognizing fair value adjustments and NCI, is goodwill (or a gain on bargain purchase).

$$\text{Goodwill} = \text{Consideration} + \text{NCI} + \text{Fair value of previously held interest} - \text{Fair value of identifiable net assets}$$

NCI at the acquisition date is measured:

- **IFRS 3:** at fair value (full goodwill method) or at the NCI's proportionate share of the acquiree's identifiable net assets, chosen transaction by transaction for NCI that are present ownership interests
- **ASC 805:** at fair value

The subsidiary's income and expenses are included in the consolidated statements from the acquisition date, based on the fair values of assets and liabilities recognized at that date (IFRS 10.20 and B88). Post-acquisition depreciation and amortization therefore reflect the fair value adjustments.

#### Summary Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320" width="600" height="320" role="img">
<title>Goodwill Computation at Acquisition: Proportionate NCI Method (svg_diagram)</title>
<text x="300" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Goodwill Computation at Acquisition: Proportionate NCI Method (svg_diagram)</text>
<line x1="60" y1="250" x2="540" y2="250" stroke="currentColor" stroke-width="1" />
<rect x="110" y="90" width="120" height="160" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="170" y="175" text-anchor="middle" font-size="12" fill="#1a1a1a">Consideration</text>
<text x="170" y="192" text-anchor="middle" font-size="12" fill="#1a1a1a">800</text>
<rect x="110" y="56" width="120" height="34" fill="#ffd9b3" stroke="#1a1a1a" />
<text x="170" y="78" text-anchor="middle" font-size="12" fill="#1a1a1a">NCI 170</text>
<rect x="340" y="80" width="120" height="170" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="400" y="160" text-anchor="middle" font-size="12" fill="#1a1a1a">Fair value of net</text>
<text x="400" y="177" text-anchor="middle" font-size="12" fill="#1a1a1a">identifiable assets</text>
<text x="400" y="194" text-anchor="middle" font-size="12" fill="#1a1a1a">850</text>
<rect x="340" y="56" width="120" height="24" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="400" y="73" text-anchor="middle" font-size="12" fill="#1a1a1a">Goodwill 120</text>
<text x="170" y="272" text-anchor="middle" font-size="12" fill="currentColor">Consideration + NCI = 970</text>
<text x="400" y="272" text-anchor="middle" font-size="12" fill="currentColor">Net assets + goodwill = 970</text>
<text x="300" y="302" text-anchor="middle" font-size="11" fill="currentColor">Amounts in currency units (CU)</text>
</svg>

### Elimination of Intragroup Items

IFRS 10.B86(c) and ASC 810-10-45-1 require elimination in full of intragroup assets and liabilities, equity, income, expenses and cash flows relating to transactions between group entities. Profits or losses from intragroup transactions recognized in assets, such as inventory and property, plant and equipment, are also eliminated in full.

#### Categories

| Category | Typical items | Consolidation treatment |
| --- | --- | --- |
| Balances | Intragroup receivables and payables, loans, accrued interest | Offset and remove. |
| Income and expenses | Sales and purchases, management fees, interest income and expense, rent, royalties | Remove both sides. |
| Dividends | Dividends paid by subsidiary to parent | Eliminate dividend income against subsidiary's dividends declared. NCI share stays in equity attribution. |
| Unrealized profit in inventory | Goods sold within the group and still held at period end | Remove the profit from closing inventory and cost of sales. |
| Unrealized profit in non-current assets | Equipment, property, intangible assets sold within the group | Remove the gain and adjust depreciation. |
| Cash flows | Intragroup loans, dividends, purchases | Remove from the consolidated cash flow statement. |
| Foreign currency | Exchange differences on intragroup monetary items | Generally remain in profit or loss, except where the item forms part of the net investment in a foreign operation (IAS 21.45, ASC 830-20-35-3). |

#### Unrealized Profit in Inventory

$$\text{Unrealized profit} = \text{Closing intragroup inventory at transfer price} \times \text{Gross margin on transfer price}$$

The profit is removed from consolidated closing inventory and cost of sales. The tax effect is addressed below.

#### Downstream vs. Upstream Transactions

- **Downstream** (parent sells to subsidiary): the unrealized profit belongs to the parent. The full elimination is borne by the owners of the parent.
- **Upstream** (subsidiary sells to parent): the profit was recorded by a subsidiary with NCI. The full elimination is made, and practice generally attributes the eliminated profit between the parent and NCI in proportion to ownership. ASC 810-10-45-18 states that elimination of intra-entity profit or loss may be allocated between the parent and NCI. IFRS 10 does not specify the allocation, so practice follows the same approach. [Inference] Disclose the policy if material.

#### Unrealized Profit in Non-Current Assets

**Example**

Parent P sells equipment to subsidiary S on 1 January for 100 CU. The carrying amount in P's books was 80 CU. S depreciates the equipment straight-line over five years with no residual value.

- Unrealized gain: 100 − 80 = 20 CU
- Annual depreciation excess in S: (100 − 80) ÷ 5 = 4 CU

**Consolidation entries at 31 December of Year 1**



```
Dr Gain on sale of equipment (P)      20
   Cr Property, plant and equipment         20

Dr Accumulated depreciation            4
   Cr Depreciation expense                   4
```

**Output:** Consolidated property, plant and equipment is carried at the group's original cost basis, less depreciation on that basis (80 CU less 16 CU, equal to 64 CU, at the end of Year 1: net amount of 100 − 20 = 80 less depreciation of 16). The unrealized gain of 20 CU is realized gradually through depreciation of 4 CU a year over five years, so the profit effect is nil on a cumulative basis. Because the transaction is downstream, the full adjustment is borne by the owners of the parent.

#### Deferred Tax on Eliminations

- **IFRS (IAS 12).** Eliminating unrealized profit creates a difference between the carrying amount in the consolidated statements and the tax base held by the buying entity. A deferred tax asset is recognized, measured at the buyer's tax rate, subject to recoverability.
- **US GAAP.** For inventory, ASC 740-10-25-3(e) defers the income tax effects of intra-entity transfers. The seller's tax already paid is treated as a prepaid tax, measured at the seller's rate. For intra-entity transfers of assets other than inventory, ASU 2016-16 requires recognition of the income tax consequences when the transfer occurs.

### Noncontrolling Interest

**Attribution.** Profit or loss and each component of other comprehensive income are attributed to the owners of the parent and to the NCI (IFRS 10.B94, ASC 810-10-45-20). Total comprehensive income is attributed to NCI even if this results in a deficit balance (IFRS 10.B94, ASC 810-10-45-21).

**Presentation.** NCI is presented within equity, separately from the equity attributable to owners of the parent (IFRS 10.22, ASC 810-10-45-16).

**Changes in ownership without loss of control.** These are equity transactions. The carrying amount of NCI is adjusted to reflect the change, and the difference between the adjustment and the fair value of consideration paid or received is recognized in equity attributable to the parent (IFRS 10.B96, ASC 810-10-45-23).

**Other points.**

- NCI proportions are based on present ownership interests. Potential voting rights are generally not reflected unless the instruments give present access to returns (IFRS 10.B89–B91).
- Cumulative preference shares classified as equity and held by NCI: the parent computes its share of profit after adjusting for preference dividends, whether or not declared (IFRS 10.B95).

$$\text{NCI}_{\text{closing}} = \text{NCI}_{\text{acquisition}} + \text{NCI share of adjusted profit} - \text{NCI share of dividends}$$

### Comprehensive Worked Example

#### Facts

On 1 January 20X1, Parent P acquires 80% of Subsidiary S for 800 CU in cash. At that date:

| Item | Amount (CU) |
| --- | --- |
| S share capital | 300 |
| S retained earnings | 400 |
| **S book net assets** | **700** |
| Fair value step-up of equipment (10-year remaining life) | 200 |
| Deferred tax liability on the step-up (25%) | (50) |
| **Fair value of identifiable net assets** | **850** |

P measures NCI at its proportionate share of identifiable net assets (IFRS 3 option). The tax rate for both entities is 25%.

**Goodwill:**

- NCI = 20% × 850 = 170
- Goodwill = 800 + 170 − 850 = **120**

**Year 20X1 information (own books of S)**

- Net income: 120 CU. Dividends paid: 40 CU (32 CU to P, 8 CU to NCI).
- **Policy difference.** S uses FIFO for inventory, whereas the group uses weighted average cost. Under the group policy, S's closing inventory is 20 CU lower.
- **Intragroup sale (upstream).** S sold goods to P for 300 CU. These goods cost S 240 CU, which is a margin of 20% on the transfer price. At year-end, P still holds goods bought for 100 CU. P owes S 50 CU at year-end.

#### Step 1: Acquisition-Date Elimination



```
Dr Share capital (S)                   300
Dr Retained earnings (S)               400
Dr Property, plant and equipment       200
Dr Goodwill                            120
   Cr Investment in S (P)                    800
   Cr Deferred tax liability                  50
   Cr Noncontrolling interest                170
```

The debits total 1,020 CU and the credits total 1,020 CU.

#### Step 2: Year-End Consolidation Adjustments



```
(1) Align inventory policy to group weighted average cost
Dr Cost of sales                        20
   Cr Inventory                               20
Dr Deferred tax liability (or asset)     5
   Cr Income tax expense                       5

(2) Depreciation of the fair value step-up (200 / 10 years)
Dr Depreciation expense                 20
   Cr Accumulated depreciation                20
Dr Deferred tax liability                5
   Cr Income tax expense                       5

(3) Eliminate intragroup sales and purchases
Dr Revenue (S)                         300
   Cr Cost of sales (P)                       300

(4) Eliminate unrealized profit: 100 x 20%
Dr Cost of sales                        20
   Cr Inventory                               20
Dr Deferred tax asset                    5
   Cr Income tax expense                       5

(5) Eliminate intragroup balance
Dr Payable to S (P)                     50
   Cr Receivable from P (S)                   50

(6) Eliminate dividend income (80% x 40)
Dr Dividend income (P)                  32
   Cr Dividends declared (S equity)           32
```

#### Step 3: Profit Attribution

| Item | CU |
| --- | --- |
| S profit per own books | 120 |
| Policy alignment (20 less tax 5) | (15) |
| Fair value depreciation (20 less tax 5) | (15) |
| Upstream unrealized profit (20 less tax 5) | (15) |
| **S adjusted profit for attribution** | **75** |
| NCI share (20%) | **15** |
| Parent share of S profit (80%) | 60 |

If P's own profit excluding dividends from S is 300 CU, consolidated profit is 300 + 75 = **375 CU**, of which 360 CU is attributable to owners of the parent and 15 CU to NCI.

#### Step 4: NCI Check

NCI at year-end = 170 (acquisition) + 15 (profit) − 8 (dividend) = **177 CU**.

Cross-check using adjusted net assets of S at year-end: own books 780 (300 + 400 + 120 − 40), less inventory policy adjustment of 15, plus net fair value step-up of 135 (200 − 20 less deferred tax of 45), less net unrealized profit of 15 = 885. Then 20% × 885 = **177 CU**, which agrees.

**Output:** The consolidated statements show goodwill of 120 CU, NCI of 177 CU, and a profit split that reflects policy alignment, post-acquisition fair value depreciation, and removal of unrealized profit in full.

**US GAAP differences.** Under ASC 805 and ASC 810, NCI is measured at fair value at acquisition, so goodwill would include the NCI's share (a full goodwill result). If the fair value of the 20% NCI were 200 CU, goodwill would be 800 + 200 − 850 = 150 CU. The elimination mechanics are otherwise the same. The LIFO or specialized-principle choices would be analyzed separately.

### Comparison of IFRS and US GAAP

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Uniform accounting policies | Required (IFRS 10.19, B87) | No direct equivalent. Consistency applied in practice. Specialized industry principles retained (ASC 810-10-25-15). |
| Policy alignment for equity-accounted investees | Required (IAS 28.35) | Generally not required (ASC 323) |
| Reporting date difference | Same date. If impracticable, up to three months, with adjustments for significant events (IFRS 10.B92–B93). | Up to about three months. Recognize or disclose intervening events (ASC 810-10-45-12). |
| Elimination of intragroup items | In full (B86) | In full (ASC 810-10-45-1) |
| Allocation of upstream unrealized profit elimination | Not specified. Practice allocates to NCI. | May be allocated between parent and NCI (ASC 810-10-45-18) |
| NCI at acquisition | Fair value or proportionate share | Fair value |
| Deferred tax on unrealized inventory profit | Buyer's tax rate and tax base | Seller's tax rate, prepaid tax (ASC 740-10-25-3(e)) |
| LIFO | Prohibited | Permitted |
| NCI deficit balance | Total comprehensive income attributed to NCI even if deficit | Same (ASC 810-10-45-21) |

### Foreign Subsidiaries in Consolidation

A foreign subsidiary whose functional currency differs from the group's presentation currency is translated before consolidation (IAS 21, ASC 830):

- Assets and liabilities are translated at the closing rate.
- Income and expenses are translated at transaction-date rates or an appropriate average.
- Exchange differences go to other comprehensive income and accumulate in a separate component of equity, with the NCI share allocated to NCI.
- Goodwill and fair value adjustments arising on acquisition of a foreign operation are treated as assets and liabilities of that operation and are translated at the closing rate (IAS 21.47).

Policy alignment happens in the subsidiary's functional currency before translation. Intragroup balances must be translated consistently so that the elimination balances to zero. Any remaining difference needs investigation.

### Forensic Accounting Perspective

Consolidation sits at the end of the reporting chain and uses many manual, top-side entries. That makes it a recurring location for misstatement and for concealing fraud at subsidiary level.

**Common manipulation patterns**

- **Intragroup transactions left in.** Failure to eliminate intragroup sales inflates revenue and receivables. Mismatched amounts can hide round-tripping or fictitious sales.
- **Unrealized profit ignored.** Transfer pricing with high margins and year-end inventory build-up can inflate consolidated profit.
- **Selective policy application.** Using different capitalization, provisioning or revenue timing policies across subsidiaries to shift profit between periods or to hide weakness in a unit.
- **Unreconciled intercompany accounts.** Suspense or "plug" accounts balance the books but conceal missing documentation or fictitious transactions.
- **Reporting-date games.** Exploiting a lag in a subsidiary's reporting period to leave out losses or transactions at the group reporting date.
- **NCI manipulation.** Misallocation of profits or losses, or misreporting NCI balances, to flatter the parent's share of earnings.
- **Top-side entries.** Large manual adjustments posted at corporate level with weak support. These are widely reported in major fraud cases such as WorldCom.
- **Translation and goodwill.** Wrong exchange rates for foreign goodwill or fair value adjustments, hiding impairment risk.

**Forensic procedures**

1. Obtain group accounting manuals and compare them with the policies actually used in each subsidiary's ledgers. Re-perform the GAAP bridge for a sample of components.
2. Build an intercompany matrix of balances and transactions by counterparty and reconcile both sides. Investigate any unreconciled difference, suspense balance, or repeated write-off.
3. Use data analytics to match intragroup invoices, payments and inventory movements. Analyze margins on intragroup sales against third-party margins.
4. Test journal entries: manual top-side entries, entries posted near period-end, round amounts, unusual users, and entries without supporting documents (consistent with ISA 240 and PCAOB AS 2401).
5. Recompute unrealized profit, deferred tax effects, and NCI. Reconcile NCI roll-forwards to subsidiary equity.
6. Check cut-off between subsidiary and group reporting dates and review subsequent events in the gap period.
7. Review audit group instructions and component auditor work (ISA 600, PCAOB AS 2101) for scoping gaps.
8. Evaluate segment and related-party disclosures for consistency with consolidation adjustments.

### Control and Documentation Checklist

- Group accounting policy manual, with approved options and exceptions
- Subsidiary reporting packages and templates with standardized chart of accounts
- GAAP conversion schedules and documented sign-off
- Intercompany reconciliation process with confirmation of balances and agreed timetable
- Documented fair value adjustment schedules and depreciation workings
- Elimination journal library with preparer and reviewer sign-off
- Roll-forward of NCI and goodwill
- Review of topside entries by someone independent of the preparer
- Evidence of internal control over financial reporting for the consolidation process (for example, controls assessed under SOX 404 for US registrants)

### Common Pitfalls

- Failing to align policies at acquisition and carrying forward the subsidiary's local GAAP numbers
- Treating a difference in estimates as a policy difference (or the reverse)
- Eliminating intragroup sales but not unrealized profit in closing inventory
- Ignoring depreciation realization on intragroup transfers of non-current assets
- Forgetting deferred tax on consolidation adjustments, or using the wrong tax rate
- Attributing downstream eliminations to NCI
- Using a subsidiary reporting date more than three months from the parent's, or failing to adjust for significant events
- Leaving intercompany differences unexplained in suspense accounts
- Ignoring NCI deficit attribution rules

### Recent Developments

- **IFRS 18 *Presentation and Disclosure in Financial Statements*** replaces IAS 1 for annual periods beginning on or after 1 January 2027. It changes the structure of the consolidated income statement (operating, investing and financing categories, new subtotals) and requires disclosure of management-defined performance measures.
- **IFRS 19 *Subsidiaries without Public Accountability: Disclosures*** is effective for annual periods beginning on or after 1 January 2027. It allows eligible subsidiaries to apply reduced disclosures while still using IFRS recognition and measurement. This affects subsidiary reporting packages that feed group consolidation.
- Standard-setters continue to examine the consolidation models. [Unverified] Check current IASB and FASB work plans, since projects and effective dates may have changed.

**Conclusion**

Consolidation procedures turn separate entity ledgers into a single set of group statements by aligning dates and policies, aggregating at 100%, eliminating all internal effects, and attributing results between the parent and NCI. Uniform policies are an explicit requirement under IFRS and an expected practice under US GAAP, with an exception for specialized industry principles. The areas that most often go wrong are intercompany mismatches, unrealized profit, deferred tax on adjustments, and unsupported top-side entries, so forensic review concentrates there.

**Related Topics**

- Control assessment under IFRS 10 and the voting interest and VIE models under ASC 810
- Acquisition method accounting, goodwill, and bargain purchase gains
- Changes in ownership interest, loss of control and deconsolidation
- Foreign currency translation of foreign operations (IAS 21, ASC 830)
- Deferred taxes on consolidation adjustments (IAS 12, ASC 740)
- Equity method accounting for associates and joint ventures (IAS 28, ASC 323)
- Consolidated statement of cash flows
- Intercompany reconciliation processes and transfer pricing risk
- Journal entry testing and fraud detection in the financial close (ISA 240, PCAOB AS 2401)
- Group audit considerations (ISA 600, PCAOB AS 2101)