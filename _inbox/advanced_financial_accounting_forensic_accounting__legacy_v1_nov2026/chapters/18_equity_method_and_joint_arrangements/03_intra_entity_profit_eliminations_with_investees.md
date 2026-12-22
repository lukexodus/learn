## Intra Entity Profit Eliminations with Investees


### Overview and Purpose

When an investor and an equity-method investee (an associate or joint venture) transact with each other, profit recognized on those transactions is not fully realized from the perspective of the investor's economic interest. The investor owns part of the investee, so part of the profit is effectively earned from itself. Until the asset is sold or consumed outside the investor-investee relationship, that portion of the profit is **unrealized** and must be deferred.

The equity method is a one-line consolidation, and intra-entity elimination is one of its most error-prone and manipulable elements. Elimination:

- Prevents the investor from inflating income by transacting with entities it influences.
- Aligns profit recognition with transactions involving unrelated parties.
- Interacts with basis difference amortization, loss absorption, impairment, and tax.

From a forensic perspective, transactions with investees are a classic channel for round-tripping, channel stuffing, parked inventory, transfer-pricing manipulation, and artificial gains. Elimination schedules are prepared by the investor outside the investee's accounting system, which makes them easy to omit or understate.

**Note on sources:** Requirements are amended over time and vary by fact pattern. Paragraph references should be verified against the current text of IAS 28, IFRS 10, ASC 323, ASC 810, and ASC 610-20. Examples are hypothetical, and amounts are in millions unless stated.

### Foundational Concepts

**Intra-entity transaction:** A transaction between the investor (or its consolidated group) and the investee, such as sales of inventory, transfers of property, plant and equipment, provision of services, licensing, lending, or management fees.

**Downstream transaction:** The investor (or a subsidiary) sells or contributes assets to the investee.

**Upstream transaction:** The investee sells assets to the investor (or a subsidiary).

**Unrealized profit:** Profit on an intra-entity transaction that remains within the investor-investee relationship because the asset has not been sold to a third party, consumed, or depreciated.

**Realization:** The point at which the asset is sold to an unrelated party, consumed in production, or used up through depreciation or amortization.

**Investor's interest:** The investor's ownership share ($s$) in the investee, based on existing ownership interests. Elimination is limited to the investor's interest, not 100%, because the remainder is held by unrelated investors.

**Unrelated investors' interest:** The portion of the investee not owned by the investor. Profit or loss on intra-entity transactions is recognized only to the extent of this interest (IAS 28.28; ASC 323-10-35-7).

**Net investment:** The equity interest plus long-term interests that in substance form part of the investor's net investment in the investee (IAS 28.38).

**Parked inventory:** Goods sold to a related entity near period end with the expectation or side agreement that they will be repurchased or resold, so that profit is recognized without a true external sale.

### Standards Landscape

| Framework | Source | Requirement |
| --- | --- | --- |
| IFRS | IAS 28.28 | Gains and losses from upstream and downstream transactions are recognized in the investor's financial statements only to the extent of unrelated investors' interests in the associate or joint venture |
| IFRS | IAS 28.29 | If the transaction provides evidence of a reduction in net realizable value or an impairment loss of the assets, the loss is recognized in full |
| IFRS | IAS 28.30–31 | Contributions of non-monetary assets in exchange for an equity interest follow IAS 28.28 and the guidance on commercial substance (see below) |
| IFRS | Amendments to IFRS 10 and IAS 28 (2014) | Would require full gain or loss recognition when assets sold or contributed constitute a business, and partial recognition otherwise; effective date deferred indefinitely, so current practice differs by entity [Verify current status] |
| US GAAP | ASC 323-10-35-7 | Intra-entity profits and losses are eliminated until realized, as if the investee were consolidated, with elimination limited to the investor's ownership share for a non-controlled investee |
| US GAAP | ASC 323-10-35-8 | Treatment of intra-entity losses when the loss indicates impairment of the asset |
| US GAAP | ASC 810-10-40 and ASC 610-20 | Loss of control of a subsidiary or sale of nonfinancial assets, including transfer to an equity-method investee, generally results in full gain recognition at fair value, with the retained interest measured at fair value [Verify scope and interaction with ASC 323] |
| US GAAP | ASC 323-10-35-7 and ASC 810-10-45 | Tax effects of eliminated profit are recognized under ASC 740 |

[Inference: the IFRS 10/IAS 28 deferral means that downstream transfers of subsidiaries or businesses to associates are accounted for with diverse practice under IFRS, while US GAAP is more prescriptive through ASC 610-20 and ASC 810.]

### Core Elimination Principles

1. **Eliminate to the extent of the investor's interest.** Only the investor's percentage share of unrealized profit is eliminated. The remainder is considered realized with respect to unrelated investors.
2. **Eliminate until realized.** The deferral reverses when the asset is sold externally, consumed, or depreciated.
3. **Eliminate only post-significant-influence transactions.** Transactions before the investee became an associate are not eliminated.
4. **Losses are not eliminated if they indicate impairment.** A loss that reflects a decline in the asset's recoverable amount is recognized in full.
5. **Tax follows the deferral.** Deferred tax is recognized on the temporary difference created by eliminating profit.
6. **Elimination is presented within the equity method line.** The adjustment reduces the share of the investee's profit (upstream) or the investor's gain on the transaction (downstream), and the corresponding balance sheet adjustment reduces the carrying amount of the investment (or the related asset where the asset is held by the investor).

### Direction of the Transaction and Where the Adjustment Lands

| Direction | Where the unrealized profit sits | Income statement adjustment | Balance sheet adjustment |
| --- | --- | --- | --- |
| Downstream (investor sells to investee) | In the investee's asset (inventory, PP&E) | Reduce investor's gain or profit on the sale by the investor's share of unrealized profit (commonly shown within share of profit of the investee) | Reduce the carrying amount of the investment in the investee |
| Upstream (investee sells to investor) | In the investor's asset (inventory, PP&E) | Reduce the share of the investee's profit by the investor's share of unrealized profit | Reduce the asset on the investor's balance sheet (inventory or PP&E) |

**Practice note:** For downstream transactions, entities commonly adjust the investment account and the equity pickup. For upstream transactions, entities adjust the asset held. Both approaches achieve the same net income effect. The key is consistency and disclosure of the policy. [Inference: presentation varies in practice and is not always prescribed.]

### Elimination Workflow

```mermaid
flowchart TD
    A["Identify all transactions with the investee after significant influence began"] --> B{"Direction of transaction"}
    B -- "Downstream" --> C["Investor sold asset to investee"]
    B -- "Upstream" --> D["Investee sold asset to investor"]
    C --> E["Compute total profit or loss on transaction"]
    D --> E
    E --> F{"Asset still held at period end by the counterparty?"}
    F -- "No: sold externally or consumed" --> G["Profit realized: no elimination; reverse prior deferral"]
    F -- "Yes, fully or partly" --> H["Compute unrealized portion of profit"]
    H --> I{"Is the transaction a loss?"}
    I -- "Loss indicating impairment" --> J["Recognize loss in full"]
    I -- "Profit or loss without impairment indication" --> K["Eliminate investor's share s times unrealized profit"]
    K --> L["Adjust share of profit and carrying amount or related asset"]
    L --> M["Recognize deferred tax on the eliminated profit"]
    M --> N["Release elimination as asset is sold or depreciated"]
    J --> N
    G --> N
    N --> O["Document schedule and disclose policy and amounts where material"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" role="img" aria-labelledby="direction-title">
<title id="direction-title">Downstream versus Upstream Transactions (svg_diagram)</title>
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Downstream versus Upstream Transactions (svg_diagram)</text>
<rect x="40" y="90" width="180" height="90" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Investor</text>
<text x="130" y="147" text-anchor="middle" font-size="12" fill="currentColor">Owns share s</text>
<rect x="560" y="90" width="180" height="90" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="650" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Investee</text>
<text x="650" y="147" text-anchor="middle" font-size="12" fill="currentColor">Associate or joint venture</text>
<line x1="220" y1="115" x2="555" y2="115" stroke="currentColor" stroke-width="2" />
<polygon points="560,115 548,109 548,121" fill="currentColor" />
<text x="390" y="105" text-anchor="middle" font-size="12" fill="currentColor">Downstream: investor sells asset</text>
<line x1="560" y1="160" x2="225" y2="160" stroke="currentColor" stroke-width="2" />
<polygon points="220,160 232,154 232,166" fill="currentColor" />
<text x="390" y="182" text-anchor="middle" font-size="12" fill="currentColor">Upstream: investee sells asset</text>
<text x="390" y="225" text-anchor="middle" font-size="12" fill="currentColor">Downstream: unrealized profit sits in the investee's asset; adjust the investment and gain</text>
<text x="390" y="247" text-anchor="middle" font-size="12" fill="currentColor">Upstream: unrealized profit sits in the investor's asset; adjust the asset and share of profit</text>
<text x="390" y="285" text-anchor="middle" font-size="12" fill="currentColor">Amount eliminated in both cases = s x unrealized profit</text>
</svg>

### Elimination Mechanics by Asset Type

#### Inventory

Unrealized profit equals the profit margin on the intra-entity sale multiplied by the portion of the goods still held by the purchaser at period end.

$$\text{Unrealized profit} = \left(P_{sale} - C_{seller}\right) \times \frac{\text{Units remaining}}{\text{Units sold}}$$



$$\text{Elimination} = s \times \text{Unrealized profit}$$

The elimination reverses in the period in which the goods are sold to third parties. Cost flow assumptions (FIFO, weighted average) determine which goods remain. Where inventory is pooled, an estimate based on the average margin and the remaining intra-entity inventory is used. Opening unrealized profit is released first under FIFO.

#### Depreciable Property, Plant and Equipment

Unrealized profit is the gain on transfer. It is released over the remaining useful life of the asset as depreciation is charged.

$$\text{Annual release} = s \times \frac{\text{Gain on transfer}}{\text{Remaining useful life}}$$

#### Land and Non-Depreciable Assets

No release until sold externally. If the investee holds land bought from the investor, the elimination persists for years. Where the asset is held for a long period, a forensic reviewer should evaluate whether the transfer was a disguised financing or earnings event.

#### Intangibles, Licenses, and Services

Profit on the sale of licenses or capitalized services is eliminated to the extent the purchaser capitalizes them, and released through amortization. Services expensed by the purchaser immediately (for example, management fees) generally generate no unrealized profit because the benefit is consumed. [Inference: some arrangements, such as software development fees capitalized by the investee, do create unrealized profit.]

#### Interest, Fees, and Financing

Interest income on loans to the investee is not eliminated against the investee's interest expense for an equity-method investee, except where interest is capitalized by the investee into an asset (then the profit element is deferred through the asset's depreciation). [Verify treatment of capitalized interest under the applicable framework.] Where loans are part of the net investment and the investor stops recognizing losses, interest income recognition should be assessed for collectibility.

#### Intra-Entity Losses

A loss on an intra-entity sale is not eliminated if it reflects impairment of the asset transferred (IAS 28.29; ASC 323-10-35-8). Otherwise the loss is deferred in the same way as a profit.

### Contribution of Assets for an Equity Interest

When an investor contributes a non-monetary asset to an associate or joint venture in exchange for an equity interest, the framework matters.

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Contributed item is a business or subsidiary | Practice diverse because the 2014 amendments are deferred indefinitely. Common approaches: full gain recognition on loss of control (IFRS 10.25 and 10.B98), with the retained interest at fair value, or partial gain recognition limited to unrelated investors' interests (IAS 28.28) | ASC 810-10-40 deconsolidation: full gain or loss recognition, retained interest at fair value, when control is lost [Verify for each case] |
| Contributed item is non-business assets | Gain recognized to the extent of unrelated investors' interests (IAS 28.28); the investor's share of the gain is eliminated | ASC 610-20: nonfinancial asset derecognition with gain or loss recognized in full at fair value when control transfers, including the retained interest at fair value [Verify scope conditions] |
| Lack of commercial substance | Gain or loss not recognized (IAS 28.30), or recognized only partially | ASC 845-10 nonmonetary exchanges may apply where relevant [Verify] |
| Cash received along with equity interest | Cash is realized; only the part attributable to the investor's retained share is deferred | Same logic under the applicable guidance |

[Inference: the divergence in downstream business contributions is a recognized area of difference between IFRS and US GAAP; the specific accounting policy should be disclosed and applied consistently.]

### Interaction with Other Equity Method Mechanics

| Mechanic | Interaction |
| --- | --- |
| Basis difference amortization | Step-up amortization and intra-entity elimination are separate adjustments; both reduce or defer the share of earnings. A forensic reviewer should verify that neither is netted or double counted. |
| Loss absorption | If the investment is reduced to zero, elimination of downstream profit may exceed the carrying amount. The excess is generally presented as a deferral against the long-term interest or other related balance, or as a liability, depending on policy. [Inference: practice varies.] |
| Impairment | An intra-entity loss that signals impairment is recognized in full and may also trigger an impairment test of the investment. |
| Deferred tax | Eliminated profit creates a deductible temporary difference at the investor level. The tax effect should be computed at the tax rate of the jurisdiction in which the asset is held. |
| Dilution or disposal | On change in ownership, previously deferred amounts are adjusted for the new share; on loss of significant influence, remaining deferrals are released or adjusted as part of the disposal calculation. [Verify framework-specific treatment.] |
| Reporting lag | If the investee reports on a lagged basis, transactions in the gap period require adjustments so that eliminations match the period in which the investor recognizes the share of results. |
| Cash flow statement | Elimination is a non-cash adjustment. The cash flow statement reflects actual cash exchanged with the investee, and the classification of related receivables or payables should reflect the nature of the balance. |

### Worked Examples

#### Example 1: Downstream Inventory Sale

**Example**

An investor owns 30% of an associate. During the year, the investor sells goods to the associate for USD 500 million. The cost of those goods to the investor was USD 350 million. At year end, the associate still holds 40% of the goods (measured by sales value). Tax is ignored.

**Step 1: Total profit on the intra-entity sale**

$$500 - 350 = 150$$

**Step 2: Unrealized profit remaining in the associate's inventory**

$$0.40 \times 150 = 60$$

**Step 3: Elimination limited to the investor's share**

$$0.30 \times 60 = 18$$

**Step 4: Journal entry (illustrative)**

| Account | Debit | Credit |
| --- | --- | --- |
| Share of profit of associate (or gain on sale to associate) | 18 |  |
| Investment in associate |  | 18 |

**Step 5: Following year.** Assume the associate sells all remaining goods externally. The deferral reverses:

| Account | Debit | Credit |
| --- | --- | --- |
| Investment in associate | 18 |  |
| Share of profit of associate |  | 18 |

**Conclusion:** Of the total profit of 150, the investor recognizes 132 in the first year (150 less 18), and 18 in the second year. The remaining 70% of the unrealized amount (42 of 60) corresponds to unrelated investors and is treated as realized.

#### Example 2: Upstream Inventory Sale with Tax

**Example**

An associate in which the investor holds 25% sells goods to the investor for USD 800 million. The associate's cost was USD 560 million. The investor still holds 50% of the goods at year end. The tax rate is 20%.

**Step 1: Total profit**

$$800 - 560 = 240$$

**Step 2: Unrealized profit in the investor's inventory**

$$0.50 \times 240 = 120$$

**Step 3: Investor's share of unrealized profit**

$$0.25 \times 120 = 30$$

**Step 4: Deferred tax on the eliminated profit**

$$0.20 \times 30 = 6$$

**Step 5: Net effect on share of profit**

$$30 - 6 = 24$$

| Account | Debit | Credit |
| --- | --- | --- |
| Share of profit of associate | 30 |  |
| Inventory |  | 30 |
| Deferred tax asset | 6 |  |
| Share of profit of associate (tax effect) |  | 6 |

[Inference: the tax effect is commonly presented within the share-of-profit line when the investee reports net of tax, or in income tax expense; presentation depends on policy and framework.]

**Conclusion:** The investor's inventory is carried at 30 less than the invoice amount attributable to its interest, and the tax effect partially offsets the reduction in earnings.

#### Example 3: Depreciable Asset Transferred Downstream

**Example**

At the start of Year 1, an investor sells equipment to a 40% associate for USD 300 million. The investor's carrying amount was USD 220 million. The associate depreciates the equipment straight-line over 8 years with no residual value. Tax is ignored.

**Step 1: Gain on transfer**

$$300 - 220 = 80$$

**Step 2: Investor's share of the gain eliminated at transfer**

$$0.40 \times 80 = 32$$

**Step 3: Annual release**

$$\frac{32}{8} = 4 \text{ per year}$$

**Step 4: Year-by-year effect**

| Year | Gain recognized on sale (net) | Release of deferral | Total effect on investor's income |
| --- | --- | --- | --- |
| 1 | 80 - 32 = 48 | 4 | 52 |
| 2–8 | 0 | 4 per year | 4 per year |

**Step 5: Check**

$$48 + 4 + (7 \times 4) = 80$$

**Conclusion:** The deferred 32 is released over the equipment's life, and the investor eventually recognizes the entire gain of 80 once the asset is fully depreciated in the associate.

#### Example 4: Cumulative Inventory with Opening Deferral

**Example**

An investor owns 35% of an associate and sells goods downstream every year. Opening unrealized profit in the associate's inventory at the start of Year 2 is USD 40 million (total, not the investor's share). During Year 2, intra-entity sales generate additional profit of USD 90 million, and the associate's closing inventory contains unrealized profit of USD 50 million. Tax is ignored.

**Step 1: Elimination at the start of Year 2 (opening balance)**

$$0.35 \times 40 = 14$$

**Step 2: Elimination required at the end of Year 2**

$$0.35 \times 50 = 17.5$$

**Step 3: Net change in the elimination for Year 2**

$$17.5 - 14 = 3.5$$

**Step 4: Effect on Year 2 income**

The investor reduces income by a net 3.5. Mechanically, it reverses the opening deferral of 14 (increasing income) and defers 17.5 at the closing position (reducing income).

**Conclusion:** In a steady-state business with a stable intra-entity inventory balance, the annual elimination approximates the change in unrealized profit, which can be small even when the cumulative deferral on the balance sheet is large. A forensic reviewer should test the closing balance, not only the annual movement.

#### Example 5: Elimination When the Investment Is Reduced to Zero

**Example**

An investor owns 30% of an associate with a carrying amount of USD 10 million. The investor sold goods downstream with an unrealized profit share (investor's 30%) of USD 25 million. The associate's loss in the year was USD 20 million (investor's share USD 6 million).

**Step 1: Share of loss**

The share of loss of 6 reduces the carrying amount from 10 to 4.

**Step 2: Elimination of unrealized downstream profit**

The elimination of 25 exceeds the remaining carrying amount of 4.

**Step 3: Treatment of the excess**

| Presentation alternative | Effect |
| --- | --- |
| Reduce investment to zero and recognize a deferred credit or liability for the excess of 21 | Full deferral is preserved on the balance sheet |
| Reduce the investment to zero and defer the remainder against other net investment balances (for example, a long-term loan to the associate) | Loan carrying amount adjusted, subject to impairment and expected credit loss analysis |
| Limit the elimination to the carrying amount | Not supportable where the profit remains unrealized [Inference] |

**Conclusion:** The mechanics of elimination do not stop at zero. The unrealized profit stays deferred until realization, and policy on presentation (contra-asset, liability, or against long-term interests) must be disclosed. [Inference: practice varies and should be assessed against framework-specific guidance.]

#### Example 6: Intra-Entity Loss and Impairment

**Example**

An investor sells equipment with a carrying amount of USD 90 million to its 30% associate for USD 60 million. An independent appraisal at the date of sale values the equipment at USD 60 million.

**Step 1: Loss on transfer**

$$60 - 90 = -30$$

**Step 2: Assess whether the loss indicates impairment**

The appraisal confirms that the recoverable amount is lower than the carrying amount. The loss reflects a genuine decline in value and is **not** eliminated (IAS 28.29; ASC 323-10-35-8).

**Step 3: Alternative scenario.** The appraisal values the equipment at USD 90 million, and the associate acquires it at USD 60 million because the investor needs to dispose of the asset quickly or for non-arm's-length reasons.

$$\text{Deferred loss attributable to investor's share} = 0.30 \times 30 = 9$$

The loss does not reflect impairment, so 9 is deferred and recognized as the associate depreciates the asset or sells it externally.

**Conclusion:** The same reported loss produces different accounting outcomes depending on whether it signals a decline in value. Forensic reviewers should obtain the evidence used to support the conclusion.

#### Example 7: Non-Monetary Contribution of Non-Business Assets (IFRS Policy Illustration)

**Example**

An investor contributes a building with carrying amount USD 400 million and fair value USD 700 million to a newly formed associate and receives a 40% interest. The other 60% is contributed by unrelated parties in cash. The transaction has commercial substance.

**Step 1: Total gain**

$$700 - 400 = 300$$

**Step 2: Gain attributable to unrelated investors' interests (IAS 28.28)**

$$(1 - 0.40) \times 300 = 180$$

**Step 3: Portion eliminated (investor's own interest)**

$$0.40 \times 300 = 120$$

**Step 4: Subsequent release**

If the associate depreciates the building over 20 years:

$$\frac{120}{20} = 6 \text{ per year}$$

**Under a US GAAP approach (ASC 610-20, simplified):** If the transfer meets derecognition criteria for a nonfinancial asset, the investor generally recognizes the full gain of 300 at fair value, with the retained 40% interest measured at fair value, and no deferral of the investor's share. [Verify scope conditions and whether the transaction qualifies as a sale of a nonfinancial asset or a business, since a different standard may apply.]

**Comparison**

| Item | IFRS (IAS 28.28 approach) | US GAAP (ASC 610-20 approach) |
| --- | --- | --- |
| Gain recognized at transfer | 180 | 300 |
| Deferred (eliminated) amount | 120 | 0 |
| Retained interest basis | Reduced by deferred gain (effectively 700 x 40% = 280 minus 120 = 160, or presented on a policy basis) | Fair value of 40% interest |

[Inference: computation of the retained interest carrying amount varies with policy; the key point is the difference in timing of gain recognition.]

**Conclusion:** The framework and the nature of the item contributed (business versus non-business assets) drive the amount and timing of gain recognition on contributions to equity-method investees.

### Presentation and Disclosure

| Requirement | Substance |
| --- | --- |
| IAS 28.28–31 and IAS 1 / IFRS 18 | Eliminations are part of the share of profit or loss of associates and joint ventures, presented in a single line |
| IAS 24 and ASC 850 | Related party transactions with the investee (sales, purchases, balances, terms, commitments) |
| IFRS 12.21–23 and B12–B16 | Summarized financial information of material associates and joint ventures, reconciliation to carrying amount (adjustments including unrealized profits may appear) |
| ASC 323-10-50 | Policies, difference between carrying amount and underlying equity and its treatment, summarized information where material |
| ASC 850-10-50 | Nature of relationships, descriptions of transactions, dollar amounts, and amounts due |
| Regulation S-X Rules 3-09 and 4-08(g) | Separate financial statements or summarized information for significant investees [Verify current significance tests] |

### Forensic Perspective

#### Why Intra-Entity Transactions Are a Risk Area

- The investor can control the **timing**, **volume**, and **pricing** of sales to an entity it influences.
- Transactions near period end can inflate revenue and profit with little external substance.
- The investor can hide unrealized profit by omitting it from the elimination schedule.
- Cash used by the investee to pay the investor may have been funded by the investor itself (loans, capital contributions, guarantees), producing circular flows.
- Transfer prices may be set to move profits into the reporting entity or into a tax-favorable jurisdiction.
- Contributions of assets at inflated appraised values can generate gains and a stepped-up retained interest.
- Investee inventory build-ups financed by investor-guaranteed borrowings can disguise channel stuffing as legitimate sales.

#### Red Flags

| Indicator | Why it matters | Test |
| --- | --- | --- |
| Large or growing sales to an equity-method investee near quarter or year end | Possible parked inventory or channel stuffing | Compare sales cut-off to investee receipt; examine post-period returns, credits, and repurchases |
| Investee inventory increasing sharply relative to its sales | Goods not moving externally | Obtain the investee's inventory aging and sell-through data |
| Investee receivable from investor-funded sources | Circular cash flow | Trace the investee's payments to the investor back to their source |
| No elimination schedule, or schedule limited to annual movements without a roll-forward | Understatement of deferral | Request closing unrealized profit by asset class and reconcile to the ledger |
| Eliminations applied at the wrong percentage (for example 100% or ignoring dilution) | Error or manipulation | Recompute using the correct ownership share at each date |
| Pricing to the investee differs from pricing to unrelated customers | Transfer pricing manipulation | Compare margins, discounts, and payment terms |
| Repurchase options, return rights, or side letters with the investee | Sale not substantive | Review contracts, emails, and board minutes |
| Assets contributed at appraisals far above book value | Inflated gain | Reperform valuation; assess independence of the appraiser |
| Investee unable to pay without investor funding or guarantees | Collectibility doubt; consider deferral of the profit and credit loss | Evaluate investee liquidity and credit support |
| Equity-method income dominated by profits on sales to the investor's own customers | Round-tripping | Map flows among investor, investee, and common counterparties |
| Elimination released faster than the underlying asset is consumed | Premature profit recognition | Test the release pattern against depreciation or external sales |
| Elimination ignores unrealized profit in other asset classes (PP&E, intangibles, capitalized services) | Incomplete schedule | Review the investee's capitalized additions from investor-related vendors |
| Related-party disclosures lack volume, margin, or balance detail | Obscured activity | Compare disclosures to the general ledger by counterparty |
| Elimination reduces carrying amount to a negative position without disclosure | Presentation concern | Review the net investment and unrecognized losses schedule |

#### Case Patterns

- **Enron-style related-party vehicles (2001):** Assets were sold to entities in which Enron had an interest, with gains recognized and with informal assurances that undermined the sale. The pattern illustrates why profit on transactions with controlled or influenced entities requires evidence of risk transfer and independent substance. [Verify details against the Powers Report.]
- **Channel stuffing to affiliates (general):** Enforcement matters have involved sales to distributors or affiliates with return rights or side agreements, where revenue was recognized without genuine external demand. [Inference: summarized from common enforcement themes rather than a single case; verify against specific SEC releases.]
- **Parked inventory (general pattern):** Goods transferred to related or friendly entities before period end and repurchased afterward, producing temporary profit recognition. [Inference.]

#### Forensic Procedures

1. **Identify the population of investees and related entities:** Use the legal entity register, shareholder registers, vendor and customer master data, and ownership percentages with effective dates.
2. **Extract all intra-entity transactions:** Pull sales, purchases, asset transfers, license fees, services, financing, and guarantees by counterparty and period, including those recorded through intermediaries.
3. **Perform cut-off and substance tests:** Examine delivery evidence, acceptance, return rights, repurchase options, and post-period reversals.
4. **Establish the status of goods or assets:** Obtain the investee's inventory listings, fixed asset registers, and capitalization records; trace transferred items to external sale, consumption, or depreciation.
5. **Recompute the elimination:** Use the correct share and margin for each period; build a roll-forward of opening deferral, additions, releases, and closing deferral by asset class.
6. **Test the release pattern:** Compare the pattern of release to external sales, depreciation schedules, and asset disposals.
7. **Assess pricing and terms:** Compare to sales to unrelated customers, including payment terms and credit support.
8. **Trace cash:** Confirm that the investee paid the investor from independent sources.
9. **Evaluate the net investment and loss absorption:** Prepare an integrated schedule linking equity pickup, basis difference amortization, elimination balances, long-term interests, and unrecognized losses.
10. **Review tax effects:** Confirm deferred tax recognition on eliminated profits and the applicable rate.
11. **Check disclosures:** Reconcile related-party disclosures and summarized information to source records.

#### Illustrative Data Analytic: Elimination Roll-Forward Recomputation

The following Python sketch recomputes the investor's required elimination from transaction-level data and compares it to the booked balance. It is illustrative; input structure and the realization logic must be adapted to the data available.

```python
import pandas as pd

# transactions columns: period, investee, direction ("down" or "up"),
# sale_value, seller_cost, share_remaining_unsold (0 to 1 at period end),
# ownership_pct (decimal, at period end), asset_class
# booked columns: period, investee, booked_elimination_balance

tx = transactions.copy()
tx["profit"] = tx["sale_value"] - tx["seller_cost"]
tx["unrealized_profit"] = tx["profit"] * tx["share_remaining_unsold"]

# Do not eliminate losses that indicate impairment (flagged separately for review)
tx["is_loss"] = tx["profit"] < 0
tx["required_elimination"] = tx["ownership_pct"] * tx["unrealized_profit"].where(~tx["is_loss"], 0)

required = (
    tx.groupby(["period", "investee"], as_index=False)
    .agg(required_elimination=("required_elimination", "sum"),
         loss_items=("is_loss", "sum"))
)

check = required.merge(booked, on=["period", "investee"], how="outer").fillna(0)
check["difference"] = check["booked_elimination_balance"] - check["required_elimination"]

materiality = 0.01 * check["required_elimination"].abs().clip(lower=1)
flags = check[check["difference"].abs() > materiality].sort_values("difference")

# Quarter-end concentration screen: sales to investees in the last 10 days of a period
tx["period_end_flag"] = tx.get("days_to_period_end", pd.Series(999, index=tx.index)) <= 10
concentration = (
    tx.groupby(["period", "investee"])
    .apply(lambda g: g.loc[g["period_end_flag"], "sale_value"].sum() / g["sale_value"].sum()
           if g["sale_value"].sum() else 0)
    .reset_index(name="share_of_sales_in_last_10_days")
)

print(flags[["period", "investee", "required_elimination", "booked_elimination_balance", "difference"]])
print(concentration.sort_values("share_of_sales_in_last_10_days", ascending=False).head(20))
```

**Output**

The first result lists investee-periods where the booked elimination balance deviates from the recomputed requirement by more than 1%. The second ranks investee-periods by the share of sales concentrated in the last ten days of the period. Both are leads for investigation, not conclusions. Results depend on the accuracy of the sell-through data (`share_remaining_unsold`) and on how asset classes with long realization periods are encoded.

### Evaluation Questions for Any Investee Transaction

1. Did the transaction occur after significant influence or joint control began?
2. Which direction does it run, and where does the unrealized profit sit?
3. What portion of the goods or assets remains within the investor-investee relationship at the reporting date?
4. What is the investor's ownership share at the date of the transaction and at each subsequent date?
5. Is the transaction priced consistently with transactions with unrelated parties?
6. Are there return rights, repurchase options, guarantees, or side agreements that undermine the sale?
7. Does a reported loss indicate impairment of the asset transferred?
8. How is the deferral released: by external sale, depreciation, or consumption, and is the pattern supported?
9. What is the tax effect of the elimination?
10. How does the elimination interact with the investment's carrying amount, long-term interests, and loss absorption?

### Common Pitfalls

- Eliminating 100% of the unrealized profit instead of the investor's share, or eliminating nothing for upstream transactions because the investee's books show a normal sale.
- Failing to release deferred profit when the asset is sold externally or depreciated, so income is permanently understated.
- Ignoring transactions executed through subsidiaries or intermediaries of the investor.
- Computing the elimination on the sale price rather than the margin.
- Eliminating profit on transactions that pre-date significant influence.
- Eliminating losses that reflect impairment (or failing to eliminate losses that do not).
- Overlooking eliminations on capitalized services, licenses, and construction margins.
- Not adjusting the elimination for changes in the ownership percentage over time.
- Confusing basis difference amortization with intra-entity elimination, or netting them in a way that hides each balance.
- Allowing the elimination to stop at a zero carrying amount instead of tracking it against other net investment components.
- Omitting deferred tax on eliminated profit.
- Applying the IFRS 10/IAS 28 amendments before they are effective, or assuming US GAAP and IFRS give the same outcome for downstream business contributions.
- Relying on management's schedule without reconciling to inventory and fixed asset records at the investee.

**Key Points**

- Profit on transactions between an investor and its equity-method investee is recognized only to the extent of unrelated investors' interests, so the investor eliminates its own percentage share of unrealized profit.
- Downstream transactions adjust the investment and the investor's gain; upstream transactions adjust the investor's asset and its share of the investee's profit. The income effect is the same.
- The deferral is released as the asset is sold externally, consumed, or depreciated; closing deferral balances, not just annual movements, must be tested.
- Losses on intra-entity transactions are not eliminated if they indicate impairment of the asset.
- IFRS applies IAS 28.28 and has an indefinitely deferred amendment on business contributions, while US GAAP generally recognizes full gains on contributions of businesses and nonfinancial assets under ASC 810 and ASC 610-20, producing timing differences between frameworks.
- Eliminations interact with basis differences, loss absorption, impairment, deferred tax, and ownership changes, and should be modeled in an integrated schedule.
- Forensic review should focus on period-end sales, pricing, side agreements, circular cash flows, release patterns, and the completeness of the elimination schedule.

**Related Topics**

- Equity method mechanics and basis differences
- Significant influence under IAS 28 and ASC 323
- Joint control and joint arrangements under IFRS 11
- Deconsolidation and loss of control (IFRS 10, ASC 810)
- Sales of nonfinancial assets (ASC 610-20) and contributions to joint ventures
- Related party disclosures (IAS 24, ASC 850)
- Revenue recognition, bill-and-hold, consignment, and channel stuffing (IFRS 15, ASC 606)
- Transfer pricing and tax effects of intra-group transactions (IAS 12, ASC 740)
- Impairment of equity method investments (IAS 28, IAS 36, ASC 323)
- Data analytics for related-party transaction screening and period-end cut-off testing