## Equity Method Mechanics and Basis Differences


### Overview and Purpose

The equity method is a one-line consolidation: the investor reports a single carrying amount for its investment and a single line for its share of the investee's results, instead of combining the investee's assets, liabilities, revenues, and expenses line by line. It applies to investments in associates and joint ventures (IAS 28) and to equity method investees (ASC 323) over which the investor has significant influence or joint control, but not control.

The mechanics look simple (cost, plus share of earnings, less distributions), but most errors and manipulation arise in the details:

- **Basis differences** between the price paid and the investor's share of the investee's book equity, and their subsequent amortization.
- **Intra-entity profit elimination** on transactions between investor and investee.
- **Loss absorption** limits and the treatment of long-term interests.
- **Other comprehensive income (OCI)**, dilution gains and losses, and changes in ownership.
- **Impairment** and the interaction with equity-method goodwill.
- **Differences in accounting policies and reporting dates.**

**Note on sources:** Requirements are amended over time and vary by fact pattern. Paragraph references should be verified against the current text of IAS 28, ASC 323, ASC 323-10-35, and related guidance. Examples are hypothetical, and amounts are in millions unless stated.

### Foundational Concepts

**Equity method:** The investment is initially recognized at cost and adjusted for the investor's share of the investee's post-acquisition profit or loss and OCI. Distributions received reduce the carrying amount.

**Investor's share:** The investor's ownership percentage (existing ownership interests) applied to the investee's reported results, adjusted for basis difference effects and intra-entity eliminations. Where the investee has preferred stock or other senior claims, the share of earnings is computed after the claims of those instruments. [Inference: for complex capital structures, many practitioners use a hypothetical liquidation at book value (HLBV) approach, which is accepted in some industries, such as renewable energy, but is not mandated by either framework.]

**Basis difference:** The difference between the cost of the investment and the investor's proportionate share of the carrying amount of the investee's net assets (book equity).

$$\text{Basis difference} = \text{Cost of investment} - s \times \text{Investee book equity}$$

where $s$ is the ownership share.

**Fair value step-up:** The portion of the basis difference attributable to identifiable assets and liabilities whose fair value differs from carrying amount. It is amortized, depreciated, or released as those items are consumed, sold, or settled.

**Equity-method goodwill:** The residual basis difference after allocation to identifiable assets and liabilities. It is embedded in the carrying amount, is not amortized, and is not separately tested for impairment.

**Bargain purchase (negative goodwill):** An excess of the investor's share of the fair value of identifiable net assets over cost. Under IAS 28.32 it is included in income in the period of acquisition as part of the share of profit or loss. Under US GAAP, the excess is allocated as a reduction of the basis differences attributed to non-current assets (other than certain exceptions) and any remainder is generally recognized as income. [Verify the allocation hierarchy against current ASC 323 guidance.]

**Downstream transaction:** A transaction in which the investor sells or contributes assets to the investee.

**Upstream transaction:** A transaction in which the investee sells assets to the investor.

**Net investment (IAS 28.38):** The carrying amount of the equity interest plus long-term interests that, in substance, form part of the investor's net investment (for example, items whose settlement is neither planned nor likely in the foreseeable future).

**Dilution gain or loss:** A change in the investor's ownership percentage caused by the investee issuing shares to third parties, without the investor transacting. The effect is typically treated as a deemed partial disposal.

### Process Overview

```mermaid
flowchart TD
    A["Initial recognition at cost"] --> B["Perform basis difference analysis: compare cost to share of book equity"]
    B --> C["Allocate to fair value differences on identifiable assets and liabilities"]
    C --> D["Residual equals equity-method goodwill (or bargain purchase gain)"]
    D --> E["Subsequent period: obtain investee financial statements"]
    E --> F["Align policies and reporting date where required"]
    F --> G["Compute share of profit or loss"]
    G --> H["Adjust for basis difference amortization"]
    H --> I["Eliminate unrealized intra-entity profits"]
    I --> J["Add share of OCI"]
    J --> K["Deduct distributions received"]
    K --> L["Apply loss absorption floor and long-term interests analysis"]
    L --> M["Test for impairment where indicators exist"]
    M --> N["Roll forward carrying amount and disclose"]
```

### Initial Measurement and Basis Difference Analysis

#### Step 1: Determine Cost

Cost includes cash paid, the fair value of other consideration, and directly attributable transaction costs. Under IFRS, transaction costs are generally included in the cost of an associate. Under US GAAP, they are included in the cost of the investment as well (ASC 323-10-30). Contingent consideration is addressed by policy: IFRS practice includes the fair value of contingent consideration in cost, with subsequent remeasurement per applicable standards. US GAAP practice often defers recognition until the contingency resolves. [Inference: practice differs; confirm against the applicable framework and the specific arrangement.]

#### Step 2: Identify the Investor's Share of Book Equity

Use the investee's financial statements at the acquisition date, adjusted for the investee's attributable preferred and non-controlling interests and any differences in reporting date.

#### Step 3: Allocate the Basis Difference

Allocate the difference to the investee's identifiable assets and liabilities using fair values (applying a business-combination-style fair value exercise, without recording them on the investor's balance sheet).

| Component | Treatment |
| --- | --- |
| Inventory step-up | Released through the share of earnings as the inventory is sold |
| Property, plant and equipment step-up | Depreciated over remaining useful life |
| Finite-lived intangibles (customer relationships, technology) | Amortized over useful life |
| Indefinite-lived intangibles | Not amortized; considered in the overall impairment test |
| Debt fair value adjustment | Accreted or amortized over remaining term to interest |
| In-process research and development | Treatment differs by framework and policy; [Verify] |
| Deferred tax on step-ups | Recognize a deferred tax effect as it would arise in a business combination (IAS 12 / ASC 740) |
| Residual | Equity-method goodwill, not amortized, not separately tested |

Under US GAAP, the practical-expedient convention is that the investor retains a memorandum record of basis differences, not carried on any balance sheet, and amortizes them through the share of earnings line.

#### Step 4: Record the Investment

$$\text{Carrying amount at date 0} = \text{Cost}$$

The basis differences are embedded in this number. They are not reported separately, but a schedule is required for each period to compute share of earnings.

### Subsequent Measurement Mechanics

#### Roll-Forward Formula

$$CA_t = CA_{t-1} + s\,(NI_t) - A_t - U_t + s \cdot OCI_t - s \cdot D_t - L_t - I_t$$

where:

- $CA_t$ is the carrying amount at the end of period $t$.
- $s$ is the ownership share.
- $NI_t$ is the investee's net income attributable to the class of equity held.
- $A_t$ is the investor's share of basis difference amortization (step-up releases).
- $U_t$ is net unrealized intra-entity profit eliminated (and reversed on realization).
- $OCI_t$ is the investee's OCI attributable to the investor's class.
- $D_t$ is dividends declared or received.
- $L_t$ is losses recognized beyond those above (for example, applied to long-term interests).
- $I_t$ is any impairment recognized.

In practice, the main sources of error are omitting $A_t$ and $U_t$, using the wrong share, and recognizing dividends as income.

#### Share of Profit or Loss

The investor's share of the investee's profit or loss is presented as a single line in the income statement (IAS 1 / IFRS 18 and ASC 323-10-45 presentation rules apply). Under IFRS 18 (effective for annual periods beginning on or after 1 January 2027), the presentation category for share of profit or loss of associates and joint ventures is affected by the new subtotals. [Verify classification requirements.]

#### Dividends and Distributions

Dividends reduce the carrying amount; they are not income. Under US GAAP, distributions in excess of the investor's share of earnings since acquisition may require evaluation. If the investor has not recognized losses (because carrying amount was zero), distributions received are recognized as income (to the extent not an obligation to refund). Cash flow classification: US GAAP generally uses the **cumulative earnings approach** or the **nature of distribution approach** for determining operating versus investing classification of distributions (ASC 230-10-45-21A to 45-21B). Under IFRS, classification is a policy choice for dividends received (operating or investing) applied consistently. [Verify details.]

#### OCI and Other Equity Movements

The investor recognizes its share of the investee's OCI (for example, foreign currency translation, cash flow hedge reserves, fair value changes through OCI). The share is adjusted for basis difference effects on the same items where relevant.

Other changes in the investee's equity that are not profit, loss, or OCI (for example, share-based payments, treasury share transactions, capital contributions) require judgement. Under IFRS, the treatment of changes in net assets not recognized in profit or loss or OCI is not specified; the IFRS Interpretations Committee has discussed an accounting policy choice (recognize in equity versus in profit or loss) and standard-setting work is ongoing. [Unverified: confirm the current status.] Under US GAAP, changes in an investee's equity are generally reflected in the investor's equity or earnings depending on the nature of the change.

### Intra-Entity Profit Elimination

Profits and losses resulting from transactions between the investor and the investee are recognized only to the extent of **unrelated investors' interests** (IAS 28.28; ASC 323-10-35-7). The elimination is limited to the investor's share.

| Type | Direction | Elimination mechanics |
| --- | --- | --- |
| Downstream sale of inventory | Investor to investee | Defer investor's profit proportionate to the share $s$ until the investee sells the goods to third parties |
| Upstream sale of inventory | Investee to investor | Reduce share of investee earnings by $s \times$ unrealized profit in the investor's ending inventory |
| Sale of depreciable asset (downstream or upstream) | Either | Defer unrealized profit and release over the remaining life of the asset |
| Contribution of a business or subsidiary to the investee | Investor to investee | IFRS: amendments to IFRS 10 and IAS 28 not yet effective (deferred indefinitely) leave current practice divergent, with partial gain recognition commonly applied to non-business assets and diverse practice for subsidiaries. US GAAP: ASC 610-20 and ASC 810-10-40 (deconsolidation) generally require full gain recognition at fair value on loss of control, with the retained interest measured at fair value, which is then reduced by the investor's share of the intra-entity profit where relevant [Verify] |
| Loss on transaction | Either | Not eliminated if the loss indicates an impairment of the transferred asset |

Elimination applies after the investee is accounted for under the equity method. Transactions prior to the acquisition of significant influence are not eliminated.

### Loss Absorption and Net Investment

When the investor's share of losses equals or exceeds its interest in the investee, it discontinues recognizing further losses (IAS 28.38; ASC 323-10-35-19), subject to:

- **IFRS:** The interest includes the carrying amount of the equity interest and long-term interests forming part of the net investment (for example, preference shares or long-term receivables whose settlement is not planned or likely in the foreseeable future). Further losses are recognized against these items to the extent of the net investment. The 2017 amendment to IAS 28 clarifies that IFRS 9 applies to long-term interests to which the equity method is not applied; the loss allocation sequence interacts with the expected credit loss model. If the investor has legal or constructive obligations, or has made payments on behalf of the investee, an additional liability is recognized (IAS 28.39).
- **US GAAP:** After the investment is reduced to zero, losses are applied to other investments in the investee (preferred stock, loans, advances) in order of **seniority**, and further losses are not recognized unless the investor has guaranteed obligations or is otherwise committed to provide further financial support, or imminent return to profitability is evident (ASC 323-10-35-19 to 35-24).

Once the investee returns to profitability, the investor resumes recognizing its share of profits only after its share of unrecognized losses has been recovered (IAS 28.39; ASC 323-10-35-21). Unrecognized losses must be tracked in a memorandum schedule.

### Ownership Changes

| Event | IFRS (IAS 28) | US GAAP (ASC 323) |
| --- | --- | --- |
| Increase in interest that retains significant influence | Add the cost of the additional interest; basis difference analysis performed for the incremental share | Same: incremental basis difference analysis for the additional interest |
| Increase that results in obtaining significant influence | Policy choice between cost accumulation and fair-value-as-deemed-cost [Inference, as no definitive guidance] | Cost-accumulation approach prospectively (no retroactive adjustment since ASU 2016-07) |
| Partial disposal retaining significant influence | Recognize gain or loss on the portion sold; reclassify a proportionate share of OCI (IAS 28.25) | Recognize gain or loss on the portion sold; proportionate share of accumulated OCI released as appropriate under ASC 323-10-40 and ASC 830 [Verify] |
| Dilution through investee issuing shares to third parties | Treated as a deemed partial disposal; gain or loss in profit or loss (IAS 28.25) | Generally a gain or loss in earnings (SAB Topic 5.H for SEC registrants addresses gain recognition on investee stock sales and contains conditions) [Verify] |
| Loss of significant influence | Retained interest measured at fair value; gain or loss in profit or loss; OCI reclassified as if directly disposed | Retained investment carried at its carrying amount as the new basis; no remeasurement |
| Move from associate to joint venture or vice versa | Continue the equity method; no remeasurement (IAS 28.24) | Continue the equity method |

### Impairment

| Aspect | IAS 28 | ASC 323 |
| --- | --- | --- |
| Trigger | Objective evidence of impairment from loss events (IAS 28.41A-41C; IFRS 9 indicators adapted) | Evidence of a loss in value that is other than temporary (ASC 323-10-35-31 to 35-32) |
| Unit of account | The entire carrying amount (including embedded goodwill) as one asset | The investment as a whole; goodwill is not separately tested |
| Measurement | Recoverable amount (higher of value in use and fair value less costs of disposal) under IAS 36 | Fair value; the loss is recognized if the decline is other than temporary |
| Reversal | Permitted if recoverable amount subsequently increases (IAS 28.42) | Not permitted; the written-down amount becomes the new cost basis |
| Goodwill | Not separately recognized or tested; reversal not allocated to goodwill | Same: not separately tested |
| Interaction with equity pickup | Impairment is recognized after the share of profit or loss | Same |

Quoted-price declines are evidence but not conclusive. The existence of embedded goodwill means that impairment can be masked: a decline in fair value of identifiable assets may be absorbed by headroom in embedded goodwill without a charge.

### Accounting Policies, Reporting Dates, and Currency

| Topic | IAS 28 | ASC 323 |
| --- | --- | --- |
| Uniform accounting policies | Required; adjust investee's financial statements (IAS 28.35–28.36) | Generally not required; conforming adjustments are made in some cases, particularly for non-GAAP investees of SEC registrants |
| Reporting date | Same date; up to three months of difference allowed with adjustments for significant events | Lag permitted if consistent; disclose; no stated maximum |
| Foreign investees | Translate the investee's financials into the investor's presentation currency using IAS 21; share of OCI includes translation differences | Translate under ASC 830; share of cumulative translation adjustment in OCI; released on disposal or loss of significant influence |
| Hyperinflation | Restate investee per IAS 29 before applying the equity method where the investee's functional currency is hyperinflationary | Remeasure per ASC 830 for highly inflationary economies |

### Worked Examples

#### Example 1: Initial Allocation of Basis Difference

**Example**

An investor acquires a 30% interest in an associate for USD 900 million cash. At the acquisition date:

| Item | Book value | Fair value | Remaining life |
| --- | --- | --- | --- |
| Inventory | 200 | 240 | Sold within 1 year |
| Property, plant and equipment | 800 | 1,000 | 10 years |
| Customer relationships (unrecognized by investee) | 0 | 300 | 6 years |
| Other net assets | 1,000 | 1,000 | n/a |
| **Net assets** | **2,000** | **2,540** |  |

For simplicity, deferred taxes are ignored. [Inference: in practice deferred tax on step-ups would be included.]

**Step 1: Share of book equity**

$$0.30 \times 2000 = 600$$

**Step 2: Total basis difference**

$$900 - 600 = 300$$

**Step 3: Allocation to identifiable items**

| Item | Fair value less book | Investor's share (30%) |
| --- | --- | --- |
| Inventory | 40 | 12 |
| PP&E | 200 | 60 |
| Customer relationships | 300 | 90 |
| **Total** | **540** | **162** |

**Step 4: Residual equity-method goodwill**

$$300 - 162 = 138$$

Check against share of fair value of net identifiable assets:

$$0.30 \times 2540 = 762 \quad\Rightarrow\quad 900 - 762 = 138$$

**Step 5: Annual amortization schedule (investor's share)**

| Year | Inventory | PP&E (60/10) | Customers (90/6) | Total reduction in share of earnings |
| --- | --- | --- | --- | --- |
| 1 | 12 | 6 | 15 | 33 |
| 2–6 | 0 | 6 | 15 | 21 per year |
| 7–10 | 0 | 6 | 0 | 6 per year |

Goodwill of 138 is not amortized and not separately tested.

#### Example 2: Multi-Year Roll-Forward

**Example**

Continuing from Example 1, the investee reports:

| Year | Net income | OCI | Dividends declared and paid |
| --- | --- | --- | --- |
| 1 | 250 | 30 | 100 |
| 2 | 280 | -20 | 120 |

**Year 1**

$$\text{Share of NI} = 0.30 \times 250 = 75$$



$$\text{Less basis amortization} = 33$$



$$\text{Equity pickup} = 75 - 33 = 42$$



$$\text{Share of OCI} = 0.30 \times 30 = 9$$



$$\text{Dividends} = 0.30 \times 100 = 30$$



$$CA_1 = 900 + 42 + 9 - 30 = 921$$

**Year 2**

$$\text{Share of NI} = 0.30 \times 280 = 84$$



$$\text{Less basis amortization} = 21$$



$$\text{Equity pickup} = 84 - 21 = 63$$



$$\text{Share of OCI} = 0.30 \times (-20) = -6$$



$$\text{Dividends} = 0.30 \times 120 = 36$$



$$CA_2 = 921 + 63 - 6 - 36 = 942$$

**Output**

| Year | Opening | Equity pickup | OCI | Dividends | Closing |
| --- | --- | --- | --- | --- | --- |
| 1 | 900 | 42 | 9 | (30) | 921 |
| 2 | 921 | 63 | (6) | (36) | 942 |

**Conclusion:** Reported equity pickup is lower than 30% of investee income because step-ups are amortized. Embedded goodwill of 138 is part of the carrying amount of 942 and stays constant.

#### Example 3: Downstream Inventory Sale

**Example**

The investor (30% holder) sells goods to the associate at USD 200 million. The cost to the investor was USD 140 million. At year-end the associate still holds 40% of those goods.

**Step 1: Total profit on the sale**

$$200 - 140 = 60$$

**Step 2: Unrealized profit remaining in the associate's inventory**

$$0.40 \times 60 = 24$$

**Step 3: Investor's share eliminated**

$$0.30 \times 24 = 7.2$$

The investor reduces its share of the associate's earnings by 7.2 (or, under practice often applied, reduces the investment and income by this amount). In the following year, as the associate sells the remaining goods externally, the 7.2 is released into the share of earnings.

**Upstream variant:** If the associate had sold goods to the investor with the same figures, the associate's profit would be 60, unrealized profit in the investor's inventory 24, and the investor's share eliminated would be 7.2, deducted from share of earnings and from the inventory balance (or the investment).

**Conclusion:** Only the investor's percentage is eliminated, since the remaining profit is realized relative to unrelated investors.

#### Example 4: Loss Absorption and Recovery

**Example**

An investor holds 40% of an investee with a carrying amount of 50 and a long-term loan to the investee of 20 that forms part of the net investment. There is no obligation to fund further losses.

| Year | Investee profit (loss) | Investor's share (40%) |
| --- | --- | --- |
| 1 | (100) | (40) |
| 2 | (80) | (32) |
| 3 | (50) | (20) |
| 4 | 60 | 24 |
| 5 | 90 | 36 |

**Year 1:** Carrying amount falls from 50 to 10.

**Year 2:** The share of loss of 32 reduces the equity interest to zero (10) and the long-term interest by the remaining 22. Because the long-term interest is only 20, the loan is reduced to zero and 2 is unrecognized.

**Year 3:** Share of loss of 20 is unrecognized. Cumulative unrecognized losses: $2 + 20 = 22$.

**Year 4:** Share of profit of 24 first recovers the unrecognized losses of 22, leaving 2 recognized (applied first to restore the long-term interest under the IFRS approach, then the equity interest).

**Year 5:** Share of profit of 36 is recognized in full.

**Conclusion:** A memorandum schedule of unrecognized losses is required. [Inference: the order of reinstatement among equity and long-term interests follows the order in which they were reduced, in reverse.]

#### Example 5: Dilution Gain

**Example**

The investor holds 30% of 1,000 shares (300 shares). The investee has net assets with carrying amount of 2,000 and issues 250 new shares to third parties for USD 1,000 million (above book value per share). The investor does not participate.

**Step 1: New ownership**

$$\frac{300}{1250} = 24\%$$

**Step 2: Share of net assets before and after (ignoring basis differences and goodwill)**

Net assets before: 2,000, investor's share $= 0.30 \times 2000 = 600$

Net assets after: $2000 + 1000 = 3000$, investor's share $= 0.24 \times 3000 = 720$

**Step 3: Deemed gain**

$$720 - 600 = 120$$

Under IFRS this gain (adjusted for the proportionate reclassification of OCI and the impact on embedded goodwill and basis differences) is recognized in profit or loss. Under US GAAP, the gain is generally recognized in earnings, subject to SEC SAB Topic 5.H conditions for registrants and any adjustments to basis differences. [Verify.]

**Conclusion:** Dilution can produce earnings without cash. A forensic reviewer should test whether the transaction was arranged to produce such a gain and whether the pricing was at fair value.

#### Example 6: Impairment Test with Embedded Goodwill

**Example**

An investor's carrying amount is 942 (from Example 2). The investee's share price falls and the investor's share of fair value of the holding is 860. Under IFRS, assume value in use is 880 and fair value less costs of disposal is 860.

**IFRS (IAS 28.40–42 and IAS 36)**

$$\text{Recoverable amount} = \max(880, 860) = 880$$



$$\text{Impairment} = 942 - 880 = 62$$

The impairment is recognized in profit or loss and is not allocated to goodwill. It may be reversed in future if the recoverable amount increases (subject to caps).

**US GAAP (ASC 323-10-35-31)**

If the decline from 942 to a fair value of 860 is judged other than temporary:

$$\text{Impairment} = 942 - 860 = 82$$

The new cost basis is 860, and any later recovery is not recognized as a reversal. If the decline is judged temporary, no charge is recognized, but evidence (duration, severity, financial condition, ability to hold) must support that conclusion.

**Conclusion:** Frameworks may produce different impairment amounts, timing, and reversal outcomes from identical facts.

#### Example 7: Impact of Policy Differences

**Example**

An IFRS investor holds 25% of an associate that expenses development costs as incurred, while the investor capitalizes qualifying development costs under IAS 38. The associate incurred qualifying costs of 40 in the year, and none had been capitalized earlier. Assume a 5-year amortization beginning in the year after incurred (so no amortization in the current year). Tax is ignored.

$$\text{Adjustment to associate profit} = +40$$



$$\text{Share of adjustment} = 0.25 \times 40 = 10$$

The investor increases its share of profit by 10 and reflects the capitalized amount in the carrying amount. In later years, amortization of the capitalized amount reduces the share of profit.

**Conclusion:** Under IAS 28, conforming adjustments are required and can materially change reported income. Under US GAAP, the investee's policies would generally not be conformed unless required.

### Presentation and Disclosure

| Source | Substance |
| --- | --- |
| IAS 1 / IFRS 18 | Share of profit or loss of associates and joint ventures accounted for using the equity method as a separate line item; share of OCI presented separately |
| IFRS 12.20–23 and B12–B16 | For each material associate and joint venture: summarized financial information, reconciliation to carrying amount (including goodwill, adjustments, and unrecognized losses), dividends received, fair value where quoted |
| IAS 28.37–39 | Unrecognized share of losses, both for the period and cumulatively |
| ASC 323-10-50 | Name and ownership percentage; accounting policies; difference between carrying amount and underlying equity and the accounting treatment of the difference; quoted market value; summarized information where material |
| ASC 230 | Classification of distributions: return on investment versus return of investment |
| SEC Regulation S-X Rules 3-09 and 4-08(g) | Separate financial statements or summarized information for significant investees; thresholds amended in 2020 [Verify current tests] |

### Forensic Perspective

#### Why the Equity Method Is a Risk Area

- The carrying amount can become an unmonitored accumulation of unamortized step-ups, embedded goodwill, and unrecognized losses.
- Income is recognized without cash; dividends may be far smaller than the equity pickup.
- Investors may influence the investee's reporting through related-party and round-trip transactions, inflating the pickup.
- Basis difference schedules are prepared by the investor outside the investee's accounting system, so they are easy to omit or understate.
- Impairment is hard to trigger because embedded goodwill absorbs declines and the unit of account is the investment as a whole.
- Dilution gains and deemed disposals are non-cash earnings events with discretionary timing.
- The one-line presentation hides the investee's leverage, which may be substantial.

#### Red Flags

| Indicator | Why it matters | Test |
| --- | --- | --- |
| Equity pickup consistently exceeds dividends and operating cash received | Earnings quality concern; trapped cash | Compute cash conversion: dividends divided by equity pickup over multiple periods |
| No basis difference amortization despite significant fair-value allocation at acquisition | Overstated pickup | Obtain the purchase price allocation and recompute the amortization schedule |
| Equity pickup rising while investee's cash flows or credit quality deteriorate | Aggressive investee accounting | Analyze the investee's statements, covenants, and auditor reports |
| Large intra-entity sales to or from the investee near period end | Profit inflation or deferral | Test elimination calculations and subsequent resale or settlement |
| Investee statements unaudited, late, or on a different basis of accounting | Unsupported income | Obtain audited financials directly from the investee or auditor |
| Increasing reporting lag or changes in lag | Delaying recognition of losses | Compare lagged results to subsequent events and later-period results |
| Carrying amount stable or rising despite a falling market capitalization of the investee | Impairment avoidance | Re-perform the impairment indicator assessment |
| Losses stopped at zero while investor continues funding via loans, guarantees, or purchases | Hidden exposure | Trace funding; examine net investment analysis and commitments |
| Dilution or deemed disposal gains clustered at period ends | Earnings management | Examine the transactions' pricing, counterparties, and business purpose |
| Investor's reported equity-method income is a large share of total pre-tax income | Concentration | Compare to peers; assess the investee's dependency on the investor |
| Cash flow statement classifies all distributions as operating | Cash flow presentation issue | Apply the cumulative earnings or nature-of-distribution approach |
| Investee loans from the investor not part of net investment analysis | Loss absorption avoided | Review repayment terms and expectations |
| Equity-method income from investees with related-party owners or undisclosed shareholders | Possible round-tripping | Map ownership and governance; confirm counterparties |

#### Case Pattern

- **Enron and Raptor/LJM vehicles (2001):** Entities in which Enron claimed a minority or joint position were kept off the consolidated balance sheet, with equity-method and fair-value earnings recognized from transactions with those vehicles. The restatement showed that the economic substance of funding and control, not the form of ownership, determined the accounting. [Verify details against the Powers Report and the 8 November 2001 Form 8-K.]
- **General pattern:** Enforcement matters and restatements involving equity-method investments commonly cite unrecorded or understated basis difference amortization, failure to eliminate intra-entity profit, continued recognition of losses or failure to stop recognizing them, and unsupported impairment conclusions. [Inference: summarized from common enforcement themes, not a single case.]

#### Forensic Procedures

1. **Reconstruct the acquisition-date allocation:** Obtain the purchase agreement, valuation reports, investee balance sheet at the acquisition date, and the investor's basis difference memo; recompute the allocation independently.
2. **Rebuild the roll-forward:** Recompute each year's share of net income, basis amortization, intra-entity elimination, OCI, and distributions; reconcile to the general ledger.
3. **Test the investee's financial statements:** Confirm audit status, accounting framework, policy differences, and reporting dates; obtain directly from the investee or its auditor where possible.
4. **Eliminate intra-entity profit:** Extract all transactions with the investee (sales, purchases, assets transfers, fees, financing), trace assets to period-end holdings, and test the elimination.
5. **Check loss absorption:** Prepare the net investment schedule including long-term loans, guarantees, and commitments; verify unrecognized losses and recovery tracking.
6. **Evaluate impairment:** Test indicators, discount rates, and cash flow assumptions; compare to market data; challenge the treatment of embedded goodwill.
7. **Review ownership changes:** Inspect share issuances by the investee, option exercises, and sale transactions; recompute dilution and disposal gains, including OCI reclassification.
8. **Confirm cash flow classification:** Verify the approach used for distributions and the consistency with ASC 230 or the IFRS policy.
9. **Verify disclosures:** Reconcile summarized financial information and the carrying-amount reconciliation to source records.

#### Illustrative Data Analytic: Equity Method Roll-Forward Recomputation

The following Python sketch recomputes an expected carrying amount from source inputs and flags differences against the booked balance. It is illustrative; column names and handling of eliminations must be adapted to the data available.

```python
import pandas as pd

# periods columns: period, ownership_pct (as decimal), investee_ni, investee_oci,
# dividends_total, basis_amortization (investor share, positive number),
# unrealized_profit_change (net increase in eliminated profit; negative if released),
# impairment, booked_carrying_amount
# opening_balance: float, the initial cost for the first period

df = periods.sort_values("period").reset_index(drop=True).copy()

expected = []
prior = opening_balance
for _, row in df.iterrows():
    pickup = row["ownership_pct"] * row["investee_ni"]
    oci = row["ownership_pct"] * row["investee_oci"]
    dividends = row["ownership_pct"] * row["dividends_total"]
    closing = (
        prior
        + pickup
        - row["basis_amortization"]
        - row["unrealized_profit_change"]
        + oci
        - dividends
        - row["impairment"]
    )
    expected.append(closing)
    prior = closing

df["expected_carrying_amount"] = expected
df["difference"] = df["booked_carrying_amount"] - df["expected_carrying_amount"]

materiality = 0.01 * df["expected_carrying_amount"].abs()
flags = df[df["difference"].abs() > materiality]

# Cash conversion ratio: dividends received relative to the booked equity pickup
df["pickup_gross"] = df["ownership_pct"] * df["investee_ni"]
df["cash_conversion"] = (df["ownership_pct"] * df["dividends_total"]) / df["pickup_gross"].where(df["pickup_gross"] != 0)

print(flags[["period", "booked_carrying_amount", "expected_carrying_amount", "difference"]])
print(df[["period", "cash_conversion"]])
```

**Output**

The result is a list of periods where the booked carrying amount deviates by more than 1% from the recomputed amount, plus a cash conversion series. Differences are leads for investigation (missing amortization, elimination errors, unrecorded OCI, or ledger misstatements), not conclusions. Behavior depends on how eliminations and impairments are encoded in the input data.

### Common Pitfalls

- Treating dividends as income instead of a reduction of the carrying amount.
- Failing to prepare or maintain the basis difference schedule, so step-ups are never amortized.
- Applying amortization to equity-method goodwill (not permitted) or testing it separately for impairment.
- Eliminating 100% of intra-entity profit instead of the investor's share, or failing to release deferred profit when the asset is sold or consumed.
- Ignoring the investee's preferred dividends and senior claims when computing the share of earnings.
- Computing the share on potential voting rights rather than existing ownership (IAS 28.12).
- Ignoring long-term interests, guarantees, and commitments when applying the loss absorption floor.
- Resuming recognition of profits before recovering unrecognized losses.
- Failing to conform the investee's accounting policies under IFRS, or using a reporting lag longer than three months.
- Reversing a US GAAP impairment, or failing to reverse (where warranted) an IFRS impairment.
- Overlooking dilution events and deemed disposals.
- Not reclassifying a proportionate share of accumulated OCI on partial disposals.
- Inconsistent classification of distributions in the cash flow statement.
- Ignoring deferred tax on basis differences and outside basis differences.

**Key Points**

- The equity method records the investment at cost and then adjusts for the investor's share of the investee's profit or loss and OCI, less distributions; dividends are not income.
- The basis difference between cost and the investor's share of book equity must be allocated to identifiable assets and liabilities at fair value, with the residual treated as equity-method goodwill that is neither amortized nor separately tested for impairment.
- Allocated step-ups are amortized, depreciated, or released through the share-of-earnings line, so reported pickup is typically lower than the ownership share times investee earnings.
- Intra-entity profit is eliminated to the extent of the investor's interest, for both upstream and downstream transactions, and released upon realization.
- Loss recognition stops at the net investment (IFRS) or at the investment and other seniority-ordered interests (US GAAP) unless the investor has commitments; unrecognized losses must be recovered before profits are recognized.
- IFRS requires uniform accounting policies and a maximum three-month reporting lag; US GAAP generally does not require conforming policies.
- Impairment models differ: IFRS tests the whole carrying amount under IAS 36 with reversals permitted; US GAAP recognizes other-than-temporary declines with no reversal.
- Ownership changes (dilution, partial disposals, loss of significant influence) can create non-cash earnings; treatment differs between frameworks.
- Forensic review should recompute the roll-forward, rebuild the allocation, test eliminations and impairment, and confirm the investee's financial information independently.

**Related Topics**

- Significant influence under IAS 28 and ASC 323
- Joint control and joint arrangements under IFRS 11 and joint ventures under ASC 323
- Business combination purchase price allocation and fair value measurement (IFRS 3, ASC 805, IFRS 13, ASC 820)
- Impairment of non-financial assets (IAS 36) and other-than-temporary impairment concepts
- Deconsolidation, loss of control, and retained interest remeasurement (IFRS 10, ASC 810)
- Foreign currency translation and hyperinflation effects on equity-method investees (IAS 21, IAS 29, ASC 830)
- Deferred taxes on investments in associates (IAS 12, ASC 740)
- Hypothetical liquidation at book value and complex capital structure allocation
- Cash flow statement classification of distributions (IAS 7, ASC 230)
- Data analytics for investment roll-forward testing and intra-entity transaction screening