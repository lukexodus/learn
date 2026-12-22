## Losses in Excess of Investment and Impairment


### Overview and Purpose

Two mechanisms limit how far the equity method can push an investment's carrying amount down:

1. **Loss absorption (the zero floor):** Once the investor's share of the investee's losses reduces the investment to zero, recognition of further losses generally stops, subject to specific extensions for long-term interests, guarantees, and funding commitments.
2. **Impairment:** Independently of the equity pickup, the carrying amount must be written down when the investment's recoverable amount (IFRS) or fair value (US GAAP) has fallen below it in a way the framework recognizes.

The two mechanisms interact. Share of losses reduces the carrying amount first; impairment is then tested on what remains. Unrecognized losses accumulate off balance sheet and must be recovered by later profits before the investor resumes recognizing income. Embedded equity-method goodwill complicates impairment because it is neither amortized nor separately tested, so declines can be masked.

From a forensic perspective, this area is a classic channel for hidden exposure: an investor can stop recognizing losses at zero while continuing to fund the investee through loans, guarantees, and purchases, so that the true economic loss never reaches earnings.

**Note on sources:** Requirements are amended over time and vary by fact pattern. Paragraph references should be verified against the current text of IAS 28, IAS 36, IFRS 9, ASC 323, ASC 321, and ASC 326. Examples are hypothetical, and amounts are in millions unless stated.

### Foundational Concepts

**Zero floor:** The principle that the equity-method carrying amount is not reduced below zero by the investor's share of losses, unless the investor has obligations or commitments beyond its equity interest.

**Net investment (IAS 28.38):** The carrying amount of the equity interest under the equity method plus long-term interests that, in substance, form part of the investor's net investment in the associate or joint venture. Examples are preference shares and long-term receivables or loans for which settlement is neither planned nor likely to occur in the foreseeable future. Trade receivables and trade payables, or any long-term receivables for which adequate collateral exists, are not part of the net investment.

**Long-term interests:** Financial interests in the investee other than the equity interest accounted for under the equity method, such as loans, advances, and preferred stock.

**Unrecognized (suspended) losses:** The cumulative share of losses not recognized because the investment and related interests have been reduced to zero. They are tracked in a memorandum schedule and recovered against later profits.

**Equity-method goodwill:** The residual of the basis difference after allocating cost to identifiable assets and liabilities. It is included in the carrying amount, is not amortized, and is not separately tested for impairment.

**Recoverable amount (IAS 36):** The higher of fair value less costs of disposal and value in use.

**Other-than-temporary impairment, OTTI (ASC 323-10-35-31):** A decline in the value of an equity-method investment below its carrying amount that is not expected to be temporary and is therefore recognized as a loss. Note that the OTTI label is no longer used for debt securities after ASC 326, but it remains the term of art for equity-method investments.

**Imminent return to profitability (ASC 323-10-35-21):** An exception under US GAAP permitting continued recognition of losses beyond the zero floor when, for an investee with a deficit, there is evidence that a return to profitability is assured, for example when the losses are clearly temporary and one-off.

### Process Overview

```mermaid
flowchart TD
    A["Compute share of investee loss for the period, after basis difference amortization and intra-entity eliminations"] --> B{"Is carrying amount of equity interest sufficient to absorb the loss?"}
    B -- "Yes" --> C["Reduce carrying amount of the equity interest"]
    B -- "No" --> D["Reduce equity interest to zero"]
    D --> E{"Other net investment components exist? IFRS: long-term interests. US GAAP: other investments by seniority"}
    E -- "Yes" --> F["Apply excess loss to those components in the prescribed order, subject to credit loss accounting"]
    E -- "No" --> G{"Obligations, guarantees, or commitments to fund the investee?"}
    F --> G
    G -- "Yes" --> H["Recognize liability or provision for the obligation (IAS 28.39 / ASC 323-10-35-19)"]
    G -- "No" --> I["Stop recognizing losses; record in memorandum schedule"]
    H --> J["Track any residual unrecognized losses"]
    I --> J
    C --> K{"Indicators of impairment?"}
    J --> K
    K -- "Yes: IFRS" --> L["Test entire carrying amount under IAS 36; recognize loss; reversal allowed"]
    K -- "Yes: US GAAP" --> M["Fair value test; if OTTI, write down to new cost basis; no reversal"]
    K -- "No" --> N["Continue equity method"]
    N --> O{"Investee returns to profit?"}
    L --> O
    M --> O
    O -- "Yes" --> P["Recognize share of profit only after unrecognized losses are recovered"]
```

### Loss Absorption Under IFRS (IAS 28.38–39)

#### Rules

1. **Reduce the equity interest.** The investor's share of losses reduces the carrying amount of the equity-method interest.
2. **Extend to long-term interests.** If the share of losses exceeds the equity interest, the excess reduces the other components of the net investment, in reverse order of their seniority (liquidation priority) [Verify the sequencing language against the current text].
3. **Stop at the net investment.** Once the net investment is reduced to zero, additional losses are provided for, and a liability recognized, only to the extent the investor has incurred legal or constructive obligations or made payments on behalf of the associate (IAS 28.39).
4. **Resume only after recovery.** If the investee later reports profits, the investor resumes recognizing its share only after its share of profits equals its share of losses not recognized.

#### 2017 Amendment: Long-Term Interests and IFRS 9

The amendment to IAS 28 (effective for annual periods beginning on or after 1 January 2019) clarified that:

- IFRS 9, including its expected credit loss (ECL) model, applies to long-term interests that form part of the net investment but to which the equity method is not applied.
- IFRS 9 is applied **before** the loss allocation and impairment requirements of IAS 28. In other words, the long-term interest is first measured under IFRS 9 (including ECL), and the carrying amount that results is then subject to allocation of equity-method losses.
- In applying IFRS 9, the investor does not take account of adjustments to the carrying amount of the long-term interest that arise from applying IAS 28 (such as allocation of losses or impairment recognized under IAS 28).

[Inference: this sequencing can create interaction effects in practice, since the long-term interest may be reduced by both ECL and allocated equity-method losses; entities should document how double counting is avoided, and diversity in practice has been observed.]

#### Practical Points

- Preference shares classified as equity-method long-term interests are classified by substance, not only by legal form.
- Intra-entity eliminations of downstream profit that exceed the remaining carrying amount remain deferred and are presented per accounting policy (liability, contra-asset, or against long-term interests). [Inference: practice varies.]
- Unrecognized losses and their cumulative amount must be disclosed (IAS 28.37 and IFRS 12.22(c)).

### Loss Absorption Under US GAAP (ASC 323-10-35-19 to 35-24)

#### Rules

1. **Reduce the investment to zero.** The investor recognizes equity-method losses until the investment (including the effect of basis differences) is reduced to zero.
2. **Apply excess losses to other investments in the investee** (for example, preferred stock, loans, advances, or other securities) **in order of seniority**, i.e. the lowest seniority first, as the standard directs, provided the other investments are within the equity-method loss-absorption framework. [Verify which instruments are within scope; instruments accounted for under other guidance, such as loans under ASC 326, are considered together with their own measurement requirements.]
3. **Stop at zero** (including other investments) unless:
   - the investor has guaranteed obligations of the investee,
   - the investor is otherwise committed to provide further financial support, or
   - the investee is imminently expected to return to profitability.
4. **Resume only after recovery.** When the investee later reports net income, the investor resumes applying the equity method only after its share of net income equals its share of net losses not recognized during the suspension period (ASC 323-10-35-21).

[Inference: where the investor has an advance or loan with its own collectibility questions, ASC 326 expected credit loss accounting applies to the instrument in its own right, and the equity-method loss allocation interacts with it in a manner that requires judgement.]

#### Commitments and Guarantees

If the investor is committed to provide additional financial support, it continues to recognize losses up to the amount of the commitment. A **commitment** may be explicit (a funding agreement) or implicit (a pattern of support, a stated intention, or an economic compulsion such as keeping a strategic supplier alive). Implicit commitments are judgemental and a frequent area of regulator challenge. [Inference.]

### Comparison of Loss Absorption Frameworks

| Topic | IAS 28 | ASC 323 |
| --- | --- | --- |
| Zero floor | Yes, applied to net investment | Yes, applied to investment and then other investments |
| Components beyond the equity interest | Long-term interests forming part of the net investment | Other investments in the investee (preferred stock, loans, advances), by seniority |
| Order of allocation | Reverse order of seniority | Seniority order as specified in ASC 323-10-35-24 |
| Interaction with credit losses | IFRS 9 ECL applied first to long-term interests | ASC 326 applied to loans and similar instruments; interaction requires judgement |
| Obligations beyond the investment | Liability if legal or constructive obligation or payments made | Continue losses if guarantee or commitment exists or return to profitability is imminent |
| Imminent return to profitability exception | No explicit exception | Explicit exception |
| Recovery before resuming income | Required | Required |
| Disclosure of unrecognized losses | Required (period and cumulative) | Disclose in accordance with ASC 323-10-50 and SEC rules where applicable [Verify] |

### Impairment of Equity-Method Investments

#### IFRS: IAS 28.40–43 with IAS 36

1. **Indicators.** After applying the equity method (including loss allocation), the investor determines whether there is **objective evidence** that the net investment is impaired as a result of one or more **loss events** occurring after initial recognition (IAS 28.41A–41C). Examples include significant financial difficulty of the investee, breach of contract, concessions granted by lenders, probable bankruptcy, and the disappearance of an active market. A decline in the investee's fair value below cost is not by itself evidence, though a significant or prolonged decline in the fair value of an investment in an equity instrument below its cost is also objective evidence (IAS 28.41C). [Verify wording.]
2. **Test.** If evidence exists, the **entire carrying amount** of the investment (including embedded goodwill) is tested as a single asset under IAS 36 by comparing the recoverable amount with the carrying amount.
3. **Recognition.** The impairment loss is recognized in profit or loss. It is **not allocated** to goodwill or any particular asset within the investment (IAS 28.42).
4. **Reversal.** Reversal is recognized in accordance with IAS 36 to the extent that the recoverable amount subsequently increases (IAS 28.42). Because the loss was not allocated to goodwill, reversal is permitted without the goodwill prohibition that applies to consolidated goodwill.
5. **Recoverable amount.** For an associate, value in use may be estimated as the investor's share of the present value of the estimated future cash flows expected to be generated by the associate (including the cash flows from the operations and proceeds on ultimate disposal), or the present value of the estimated future cash flows expected from dividends and from ultimate disposal (IAS 28.42, referencing IAS 36). The results should be similar.
6. **Quoted prices.** If the associate has a quoted price, fair value less costs of disposal is typically determined by that price, adjusted for control premium or blockage where appropriate. [Inference.]

**Interaction with long-term interests:** Because the net investment includes long-term interests, impairment can be assessed after the application of IFRS 9 ECL to those interests and the allocation of equity-method losses.

#### US GAAP: ASC 323-10-35-31 to 35-32

1. **Trigger.** A loss in value of an investment that is **other than a temporary decline** must be recognized.
2. **Evidence.** Indicators include the absence of an ability to recover the carrying amount, inability of the investee to sustain an earnings capacity that would justify the carrying amount, and the length of time and extent to which fair value has been below cost. Evidence also includes the investee's financial condition, near-term prospects, and the investor's intent and ability to hold. [Verify, since the ASC 321 changes removed the "intent and ability" framing for other equity securities, but ASC 323 retains an other-than-temporary standard.]
3. **Measurement.** The investment is written down to **fair value**, and the loss is recognized in earnings.
4. **New basis.** The written-down amount becomes the **new cost basis** of the investment; there is no reversal of impairment for subsequent recoveries (ASC 323-10-35-32).
5. **No separate goodwill test.** Equity-method goodwill is not separately tested; it is part of the whole investment.
6. **Interaction with loss recognition.** An impairment can occur even while equity pickup losses are being recognized. Importantly, the share of losses is a measure of operating performance and does not automatically satisfy the impairment test; a separate fair value assessment is required.

#### Impairment Comparison

| Aspect | IAS 28 / IAS 36 | ASC 323 |
| --- | --- | --- |
| Trigger | Objective evidence from loss events | Loss in value that is other than temporary |
| Unit of account | Whole carrying amount (investment as a single asset) | Investment as a whole |
| Measurement | Recoverable amount (higher of VIU and FVLCD) | Fair value |
| Resulting basis | Reduced carrying amount; original cost not reset | New cost basis |
| Reversal | Permitted | Prohibited |
| Goodwill | Not separately tested; loss not allocated to goodwill | Not separately tested |
| Net investment scope | Includes long-term interests (after IFRS 9) | Other investments assessed under their own guidance |
| Consistency with share of losses | Impairment follows equity pickup; separate test | Impairment follows equity pickup; separate test |

### Interaction of Loss Absorption, Impairment, and Eliminations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" role="img" aria-labelledby="stack-title">
<title id="stack-title">Order of Adjustments to Carrying Amount (svg_diagram)</title>
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Order of Adjustments to Carrying Amount (svg_diagram)</text>
<rect x="200" y="50" width="380" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">1. Opening carrying amount</text>
<line x1="390" y1="92" x2="390" y2="108" stroke="currentColor" stroke-width="1.5" />
<rect x="200" y="108" width="380" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="134" text-anchor="middle" font-size="12" fill="currentColor">2. Share of profit or loss, less basis difference amortization</text>
<line x1="390" y1="150" x2="390" y2="166" stroke="currentColor" stroke-width="1.5" />
<rect x="200" y="166" width="380" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="192" text-anchor="middle" font-size="12" fill="currentColor">3. Intra-entity profit elimination, OCI, distributions</text>
<line x1="390" y1="208" x2="390" y2="224" stroke="currentColor" stroke-width="1.5" />
<rect x="200" y="224" width="380" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="250" text-anchor="middle" font-size="12" fill="currentColor">4. Zero floor: excess losses to long-term interests, then suspended</text>
<line x1="390" y1="266" x2="390" y2="282" stroke="currentColor" stroke-width="1.5" />
<rect x="200" y="282" width="380" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="308" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">5. Impairment test on the remaining net investment</text>
<text x="390" y="348" text-anchor="middle" font-size="12" fill="currentColor">Share of losses is recognized first; impairment is assessed on what remains</text>
</svg>

| Mechanic | Interaction with loss absorption and impairment |
| --- | --- |
| Basis difference amortization | Increases the share of loss and accelerates arrival at the zero floor; amortization continues in a memorandum schedule while losses are suspended [Inference: practice varies on whether amortization is tracked during suspension] |
| Intra-entity profit elimination | Downstream profit deferrals that exceed the remaining carrying amount stay deferred and must be presented under a stated policy |
| Dividends received while losses are suspended | Generally recognized as income (US GAAP) or as a reduction of the net investment or income depending on policy and obligations (IFRS) to the extent they exceed the investor's net investment of zero [Verify] |
| Foreign currency translation | Share of the investee's cumulative translation adjustment continues to accumulate in OCI where the investment has a carrying amount; behavior at zero requires policy [Inference] |
| Deferred tax | Unrecognized losses may carry deferred tax effects at the outside basis level; recognition depends on IAS 12 or ASC 740 criteria |
| Fair value option (ASC 825) | If elected, equity-method loss absorption and OTTI do not apply; the investment is measured at fair value through earnings |

### Worked Examples

#### Example 1: Basic Zero Floor and Recovery

**Example**

An investor holds 40% of an associate. The carrying amount is 60. There are no long-term interests, guarantees, or commitments.

| Year | Associate profit (loss) | Investor's share (40%) |
| --- | --- | --- |
| 1 | (100) | (40) |
| 2 | (90) | (36) |
| 3 | (60) | (24) |
| 4 | 50 | 20 |
| 5 | 100 | 40 |

**Year 1:** Carrying amount falls from 60 to 20.

**Year 2:** Share of loss is 36. Recognize 20, reducing the carrying amount to zero. Unrecognized loss: $36 - 20 = 16$.

**Year 3:** Share of loss of 24 is unrecognized. Cumulative unrecognized loss: $16 + 24 = 40$.

**Year 4:** Share of profit of 20 is applied against unrecognized losses. Recognized income: 0. Remaining unrecognized loss: $40 - 20 = 20$.

**Year 5:** Share of profit of 40. First 20 recovers the remaining unrecognized loss. The remaining 20 is recognized, increasing the carrying amount to 20.

**Output**

| Year | Share of result | Recognized | Unrecognized (cumulative) | Closing carrying amount |
| --- | --- | --- | --- | --- |
| 1 | (40) | (40) | 0 | 20 |
| 2 | (36) | (20) | 16 | 0 |
| 3 | (24) | 0 | 40 | 0 |
| 4 | 20 | 0 | 20 | 0 |
| 5 | 40 | 20 | 0 | 20 |

**Conclusion:** The investor recognizes only 60 of the cumulative 100 of share of losses, and only 20 of the 60 of share of profits in the recovery years. A memorandum schedule is essential.

#### Example 2: Long-Term Interests Under IFRS

**Example**

An IFRS investor holds 30% of a joint venture with a carrying amount of 50. It also holds a long-term loan to the joint venture with a carrying amount of 30 (after IFRS 9 ECL) for which repayment is not planned in the foreseeable future, so it forms part of the net investment. The investor has no obligations to fund the joint venture. The joint venture reports a loss of 300.

**Step 1: Share of loss**

$$0.30 \times 300 = 90$$

**Step 2: Allocation**

- Reduce the equity interest from 50 to 0: 50 applied.
- Remaining loss: $90 - 50 = 40$.
- Apply to the long-term loan: 30 applied, reducing the loan's carrying amount to 0.
- Remaining loss: $40 - 30 = 10$ is unrecognized.

| Component | Opening | Loss applied | Closing |
| --- | --- | --- | --- |
| Equity interest | 50 | 50 | 0 |
| Long-term loan | 30 | 30 | 0 |
| Unrecognized |  | 10 |  |

**Conclusion:** The loss recognized in profit or loss is 80. The investor discloses unrecognized losses of 10 for the period and cumulatively. If the loan is subsequently repaid in cash, the cash received is assessed against the allocated loss; practice on the accounting for such recoveries should be documented. [Inference.]

#### Example 3: US GAAP Seniority and Commitment

**Example**

A US GAAP investor holds 35% of the common stock of an investee (carrying amount 40) and also holds preferred stock of the investee (carrying amount 25) that is senior to the common stock. The investor has also guaranteed 15 of the investee's bank debt. The investee reports a loss of 250.

**Step 1: Share of loss**

$$0.35 \times 250 = 87.5$$

**Step 2: Application**

- Common stock investment: 40 reduced to 0.
- Remaining: $87.5 - 40 = 47.5$.
- Preferred stock: apply 25, reducing to 0. [Verify whether preferred stock accounted for under the equity-method loss-absorption framework is subject to the seniority ordering and its own measurement standard.]
- Remaining: $47.5 - 25 = 22.5$.
- Guarantee of 15: because the investor has guaranteed obligations, it continues recognizing losses up to the exposure, recording a liability of 15 (subject to ASC 460 considerations and the exposure assessment).
- Residual unrecognized: $22.5 - 15 = 7.5$.

| Component | Opening | Loss applied | Closing |
| --- | --- | --- | --- |
| Common stock investment | 40 | 40 | 0 |
| Preferred stock | 25 | 25 | 0 |
| Guarantee liability | 0 | 15 | 15 |
| Unrecognized |  | 7.5 |  |

**Conclusion:** The commitment extends recognized losses beyond the investment. A forensic reviewer should evaluate whether other guarantees, comfort letters, or funding practices were excluded from the net exposure analysis.

#### Example 4: Basis Difference Amortization Accelerating the Zero Floor

**Example**

An investor acquires 30% of an associate for 300. Share of book equity is 240, and the basis difference of 60 consists of 36 attributable to equipment (6-year life) and 24 of embedded goodwill. The associate reports a loss of 120 in Year 1 and 100 in Year 2.

**Step 1: Annual basis difference amortization**

$$\frac{36}{6} = 6 \text{ per year}$$

**Step 2: Year 1**

$$\text{Share of loss} = 0.30 \times 120 = 36$$



$$\text{Total reduction} = 36 + 6 = 42$$



$$CA_1 = 300 - 42 = 258$$

**Step 3: Year 2**

$$\text{Share of loss} = 0.30 \times 100 = 30$$



$$\text{Total reduction} = 30 + 6 = 36$$



$$CA_2 = 258 - 36 = 222$$

**Conclusion:** Step-up amortization increases the equity pickup loss beyond the simple ownership share, which brings the investment toward zero faster. When losses are suspended, the amortization schedule for the step-up should still be maintained for use on recovery. [Inference: practice on recording amortization during suspension varies; the schedule should be consistent with the policy for unrecognized losses.]

#### Example 5: IFRS Impairment With Reversal

**Example**

An investor's carrying amount in an associate is 500 at the end of Year 3 after equity pickup. A loss event (a covenant breach and loss of a major customer) indicates impairment. Value in use is 420 and fair value less costs of disposal is 400.

**Step 1: Recoverable amount**

$$\max(420, 400) = 420$$

**Step 2: Impairment loss**

$$500 - 420 = 80$$

The loss is recognized in profit or loss and is not allocated to goodwill. Carrying amount after impairment: 420.

**Year 4:** The associate refinances debt and wins replacement contracts. The recoverable amount rises to 530. Ignoring equity pickup movements for simplicity, the maximum reversal is limited to the carrying amount that would have been determined had no impairment been recognized (IAS 36 cap, conceptually 500 here, adjusted for subsequent equity pickup).

$$\text{Reversal} = \min(530, 500) - 420 = 80$$

**Conclusion:** IFRS permits reversal up to the cap, whereas US GAAP does not. A forensic reviewer should test whether reversals occur at convenient times and whether the recoverable amount assumptions are supportable.

#### Example 6: US GAAP OTTI and New Cost Basis

**Example**

A US GAAP investor holds an equity-method investment with a carrying amount of 500. Fair value declines to 380 and remains below carrying amount for more than two years, while the investee has lost two major customers and its earnings capacity is impaired. Management concludes the decline is other than temporary.

**Step 1: Impairment**

$$500 - 380 = 120$$

The loss is recognized in earnings, and the new cost basis is 380.

**Step 2: Subsequent recovery**

Assume fair value subsequently recovers to 450. No reversal is recorded. The carrying amount continues to be adjusted for the equity pickup from the new basis.

**Step 3: Interaction with embedded goodwill**

If the investment's carrying amount included 120 of equity-method goodwill, the write-down of 120 may absorb the goodwill economically, but the framework does not require separate identification. The reviewer should consider whether the basis difference schedule needs to be updated for the new basis. [Inference: practice varies on how the impairment is allocated across the memorandum basis difference components for subsequent amortization.]

**Conclusion:** The loss is permanent in the accounts. Judgement on whether a decline is "other than temporary" is the key control point, and delayed recognition is a common enforcement theme.

#### Example 7: Impairment Masked by Embedded Goodwill

**Example**

An investor paid 900 for 30% of an associate, of which 138 is equity-method goodwill (see the basis difference analysis in the standard allocation process). After three years, the carrying amount is 940. Following the loss of a key licence, the fair value of the investor's share of identifiable net assets is estimated at 760 (a 140 decline from the assumed carrying value of identifiable net assets 802), while the estimated fair value of the entire interest is 900.

**Step 1: Identifiable net assets versus goodwill**

Carrying amount 940 comprises identifiable net assets of 802 and embedded goodwill of 138.

**Step 2: Fair value of whole interest versus carrying amount**

$$940 - 900 = 40$$

**Step 3: Outcome**

Only a 40 shortfall appears at the level of the whole investment, despite a 42 decline in identifiable net assets plus any erosion of goodwill value itself. Because the test is performed on the whole investment, the impairment is measured against the entire carrying amount, and embedded goodwill supplies headroom only if the fair value of the whole interest supports it.

**Conclusion:** The headroom is not unlimited: the test compares whole-investment value to whole-investment carrying amount. The risk lies in using aggressive fair value or value-in-use assumptions that sustain the goodwill element. [Inference: numbers are illustrative of the masking effect, not of a mandated allocation.]

#### Example 8: Dividends Received While Losses Are Suspended

**Example**

A US GAAP investor holds an equity-method investment with a carrying amount of zero and cumulative unrecognized losses of 30. The investee, which had a loss this year, pays an unexpected special distribution, and the investor receives 12. The investor has no obligation to refund the distribution and no commitment to fund the investee.

**Step 1: Recognize the distribution**

The 12 is recognized as income (or, under the cumulative earnings approach for cash flow classification, may be classified as a return on investment) because the investment is at zero and no obligation exists. [Verify the income versus reduction-of-basis treatment under the applicable framework.]

**Step 2: Unrecognized losses**

The cumulative unrecognized losses remain 30 and are not reduced by the distribution, since they relate to losses and not to cash.

**Conclusion:** The investor may receive cash income while holding unrecognized losses, a signal for forensic review: distributions in excess of cumulative earnings may indicate a return of capital or a funding circularity. [Inference.]

### Presentation and Disclosure

| Source | Substance |
| --- | --- |
| IAS 28.37–39 | Share of profit or loss; unrecognized share of losses for the period and cumulatively |
| IFRS 12.22(c) | Unrecognized share of losses of a joint venture or associate, both for the reporting period and cumulatively |
| IFRS 12.21–23 and B12–B16 | Summarized financial information, reconciliation to carrying amount, commitments and contingent liabilities relating to joint ventures and associates |
| IAS 36.126–130 | Impairment loss recognized or reversed, events leading to it, and the recoverable amount basis |
| IFRS 7 | Credit risk and ECL disclosures for long-term loans and other financial interests |
| ASC 323-10-50 | Investee name, ownership percentage, policies, difference between carrying amount and underlying equity, and summarized information when material |
| ASC 323-10-50 and SEC practice | Disclosure of losses not recognized and the basis for continued or suspended recognition where material [Verify the specific paragraph] |
| ASC 460 | Guarantees of investee obligations |
| SEC Regulation S-X Rules 3-09 and 4-08(g) | Separate financial statements or summarized financial information for significant investees [Verify current tests] |
| Related party disclosures (IAS 24, ASC 850) | Loans, guarantees, and funding to investees |

### Forensic Perspective

#### Why This Area Is Risky

- **Hidden exposure:** The zero floor removes losses from earnings while the investor may continue to lend, guarantee, or purchase from the investee, concentrating real exposure outside the reported carrying amount.
- **Management of the net investment boundary:** Classifying a long-term loan as "not part of the net investment" (for example by asserting repayment is planned) keeps losses from being applied to it.
- **Understated unrecognized losses:** Memorandum schedules are maintained outside the ledger and may be incomplete or inconsistent with the investee's results.
- **Impairment avoidance:** Embedded goodwill, quoted price volatility arguments, and optimistic discounted cash flow models allow management to defer recognition.
- **Strategic reversals (IFRS):** Reversals of impairment can be timed to smooth earnings.
- **Funding circularity:** The investor lends to the investee, which uses the proceeds to purchase from or pay the investor, supporting both the investee's viability and the investor's revenue.
- **Window dressing at the boundary:** Capital injections just before period end to avoid crossing the zero floor, or to qualify for the continued-recognition exceptions.
- **Recovery gaming:** Resuming equity income recognition before unrecognized losses are fully recovered.

#### Red Flags

| Indicator | Why it matters | Test |
| --- | --- | --- |
| Carrying amount at or near zero while the investor continues to fund the investee | Exposure outside the carrying amount | Prepare an integrated schedule of loans, guarantees, purchases, and commitments |
| Long-term loans to the investee excluded from the net investment analysis despite repeated rollovers | Avoidance of loss allocation | Review repayment history, maturity extensions, and stated intentions |
| Unrecognized losses not disclosed, or disclosure differs from recomputation | Incomplete disclosure | Recompute the share of losses from the investee's statements |
| Resumption of profit recognition immediately after a single profitable period | Recovery requirement not applied | Rebuild the suspension and recovery schedule |
| Quoted price far below carrying amount with no impairment, citing "temporary" decline or "strategic value" | Impairment avoidance | Assess duration, severity, investee condition, and valuation assumptions |
| Value in use model with growth assumptions above peers or history | Overstated recoverable amount | Back-test projections to actual performance; benchmark assumptions |
| Impairment reversal (IFRS) concentrated in periods of weak operating results | Earnings smoothing | Review the evidence for improved conditions and the cap calculation |
| Guarantees or comfort letters to the investee not in related-party notes | Omitted exposure | Search legal files, bank confirmations, and board minutes |
| Investee unaudited or financial statements delayed | Loss measurement uncertainty | Obtain statements directly; consider subsequent events |
| Capital contributions or loan conversions timed at period end | Zero-floor or exception management | Examine business purpose and subsequent flows |
| Dividends or distributions from an investee reporting losses | Round-tripping or return of capital | Trace the investee's source of cash |
| Basis difference amortization stopped when losses are suspended without policy support | Understated future charges | Compare to the amortization schedule |
| Investee's debt covenants in breach with parent comfort | Potential constructive obligation | Review communications with lenders |
| Related-party customers or suppliers dominate the investee's revenue | Dependency and circularity | Map flows between investor, investee, and counterparties |

#### Case Patterns

- **Enron (2001):** Entities in which Enron held interests were kept outside consolidation while Enron continued to provide support through guarantees, derivatives, and stock-funded arrangements. The pattern illustrates why exposure beyond the carrying amount needs to be assessed in substance. [Verify details against the Powers Report.]
- **Funding of failing investees (general pattern):** Enforcement matters and restatements have involved investors that stopped recognizing losses at zero while continuing to advance funds, and cases in which impairment was recognized late after prolonged declines. [Inference: summarized from common themes rather than a single case; verify against specific SEC or regulator releases.]

#### Forensic Procedures

1. **Rebuild the roll-forward:** Recompute equity pickup, basis difference amortization, eliminations, OCI, and distributions from the investee's statements and the acquisition-date allocation; reconcile to the ledger.
2. **Reconstruct the net investment:** List all equity, preferred, loan, advance, receivable, guarantee, and commitment exposures to the investee, with maturity, repayment history, and intentions.
3. **Test the classification of long-term interests:** Challenge whether settlement is "neither planned nor likely"; review rollovers, subordination, and covenant waivers.
4. **Prepare the suspension schedule:** Compute cumulative unrecognized losses, amortization during suspension, and the recovery path; compare to the booked records and disclosures.
5. **Evaluate commitments:** Inspect agreements, board minutes, and correspondence for explicit and implicit support; consider the investor's pattern of funding.
6. **Re-perform the impairment assessment:** Identify indicators, rebuild the recoverable amount or fair value, challenge assumptions, and back-test prior forecasts.
7. **Test reversals (IFRS):** Verify that the reversal is supported by changes in estimates and does not exceed the cap.
8. **Review credit loss accounting:** Confirm ECL (IFRS 9) or ASC 326 treatment on loans to the investee, and the sequencing relative to loss allocation.
9. **Trace cash flows:** Confirm that distributions and repayments came from independent resources, not investor funding.
10. **Verify disclosure:** Compare the disclosed unrecognized losses, commitments, and impairment narrative to source records.

#### Illustrative Data Analytic: Suspension and Recovery Schedule

The following Python sketch recomputes the equity-method loss absorption for a single investee, including a long-term interest, a suspension memo, and recovery logic, and compares the result with booked balances. It is illustrative; it assumes no guarantees or commitments and must be adapted for those features and for framework-specific sequencing.

```python
import pandas as pd

# periods columns: period, share_of_result (investor's share after amortization/eliminations;
#                  negative for loss), booked_equity_ca, booked_ltl_ca, booked_unrecognized
# opening_equity: float, opening carrying amount of the equity interest
# opening_ltl: float, opening carrying amount of long-term interest forming part of net investment

df = periods.sort_values("period").reset_index(drop=True).copy()

equity = opening_equity
ltl = opening_ltl
unrecognized = 0.0
rows = []

for _, r in df.iterrows():
    result = r["share_of_result"]
    recognized = 0.0
    if result < 0:
        loss = -result
        # 1) absorb in equity interest
        a = min(equity, loss); equity -= a; loss -= a; recognized -= a
        # 2) absorb in long-term interest
        b = min(ltl, loss); ltl -= b; loss -= b; recognized -= b
        # 3) remainder suspended
        unrecognized += loss
    else:
        profit = result
        # recover unrecognized losses first
        rec = min(unrecognized, profit); unrecognized -= rec; profit -= rec
        # then restore long-term interest, then equity (reverse order of reduction)
        # Restoration limited to previously absorbed amounts; simplified here to equity only
        equity += profit; recognized += profit
    rows.append((r["period"], recognized, equity, ltl, unrecognized))

calc = pd.DataFrame(rows, columns=["period", "recognized", "equity_ca", "ltl_ca", "unrecognized"])
check = df.merge(calc, on="period")
check["equity_diff"] = check["booked_equity_ca"] - check["equity_ca"]
check["ltl_diff"] = check["booked_ltl_ca"] - check["ltl_ca"]
check["unrec_diff"] = check["booked_unrecognized"] - check["unrecognized"]

flags = check[(check[["equity_diff", "ltl_diff", "unrec_diff"]].abs() > 0.5).any(axis=1)]
print(flags[["period", "equity_diff", "ltl_diff", "unrec_diff"]])
```

**Output**

The result lists periods where booked balances deviate from the recomputed equity interest, long-term interest, or unrecognized loss balance by more than 0.5 currency units. Differences are leads for investigation, not conclusions. The sketch simplifies restoration of previously absorbed long-term interest amounts and ignores guarantees; the policy for reinstatement ordering must be applied to the actual facts.

### Evaluation Questions for Any Equity-Method Investment Near or Below Zero

1. What is the full net investment, including equity, preferred, loans, advances, and other long-term interests?
2. Is settlement of any long-term balance genuinely neither planned nor likely, or is that classification convenient?
3. What guarantees, funding agreements, or implicit commitments exist, and are they reflected?
4. What are the cumulative unrecognized losses, and has amortization of basis differences been tracked during suspension?
5. When profits resume, has the recovery requirement been applied before recognizing income?
6. Have impairment indicators been assessed independently of the equity pickup?
7. Are the recoverable amount or fair value assumptions consistent with the investee's actual performance and market evidence?
8. Does the investee depend on the investor for revenue, funding, or technology, undermining the stand-alone cash flow projections?
9. Do distributions and repayments come from independent sources?
10. Do the disclosures show unrecognized losses, commitments, and impairment judgements with entity-specific facts?

### Common Pitfalls

- Reducing the carrying amount below zero without an obligation or commitment, or stopping at zero while ignoring a guarantee or implicit support.
- Applying excess losses only to the equity interest and ignoring long-term interests that form part of the net investment (IFRS) or other investments by seniority (US GAAP).
- Applying IFRS 9 ECL and IAS 28 loss allocation in the wrong order, or double counting losses on long-term interests.
- Failing to maintain a memorandum schedule of unrecognized losses, so profits are recognized before recovery.
- Treating trade receivables or collateralized long-term receivables as part of the net investment, or excluding non-trade long-term loans improperly.
- Dropping basis difference amortization during suspension without policy support, or amortizing equity-method goodwill.
- Allocating impairment to goodwill under IAS 28, or reversing impairment under US GAAP.
- Testing identifiable assets and goodwill separately instead of the whole investment.
- Treating the equity pickup of a loss as satisfying the impairment test (or assuming that no impairment exists because losses are being recognized).
- Relying on quoted price declines as conclusive evidence or ignoring them altogether.
- Using value-in-use projections inconsistent with the investee's budget history or with the investor's own commitments.
- Overlooking the "imminent return to profitability" exception conditions under US GAAP, or applying it without evidence.
- Not disclosing unrecognized losses (period and cumulative) under IFRS 12.
- Ignoring the tax effects of unrecognized losses and impairment.

**Key Points**

- The equity method recognizes an investor's share of losses only until the net investment is reduced to zero, unless the investor has guarantees, commitments, or obligations (and, under US GAAP, if a return to profitability is imminent).
- Under IFRS, the net investment includes long-term interests, measured first under IFRS 9 (including ECL); under US GAAP, excess losses are applied to other investments in the investee in order of seniority.
- Suspended losses are tracked in a memorandum schedule, and profits are recognized only after cumulative unrecognized losses have been recovered.
- Impairment is assessed independently of the equity pickup: IFRS tests the whole carrying amount under IAS 36 using recoverable amount and permits reversal, whereas US GAAP recognizes other-than-temporary declines to fair value, sets a new cost basis, and prohibits reversal.
- Equity-method goodwill is neither amortized nor separately tested, which can mask declines in the value of the identifiable assets.
- Unrecognized losses, commitments, and impairment judgements require disclosure.
- Forensic review should reconstruct the net investment, recompute the suspension and recovery schedule, test the classification of long-term interests, challenge impairment assumptions, and trace funding flows between investor and investee.

**Related Topics**

- Equity method mechanics and basis differences
- Intra-entity profit eliminations with investees
- Significant influence under IAS 28 and ASC 323
- Impairment of non-financial assets (IAS 36) and recoverable amount estimation
- Expected credit losses on loans to investees (IFRS 9, ASC 326)
- Guarantees and commitments (ASC 460, IAS 37)
- Deconsolidation, loss of significant influence, and retained interest accounting
- Fair value option for equity-method investments (ASC 825)
- Related party disclosures (IAS 24, ASC 850)
- Data analytics for investment roll-forward testing and impairment indicator monitoring