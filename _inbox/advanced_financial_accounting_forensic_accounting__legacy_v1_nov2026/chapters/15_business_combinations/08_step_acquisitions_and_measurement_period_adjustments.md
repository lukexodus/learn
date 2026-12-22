## Step Acquisitions and Measurement Period Adjustments


### Scope and Conceptual Foundation

A **step acquisition** (also called a *business combination achieved in stages*) occurs when an acquirer holds an equity interest in an entity before the date it obtains control and then obtains control through one or more additional purchases or other events. The accounting is governed by IFRS 3 (*Business Combinations*) and ASC 805 (*Business Combinations*), with consolidation and ownership-change guidance in IFRS 10 and ASC 810.

The central principle is the **single-event view of control**. Obtaining control is a significant economic event that changes the nature of the investment, from a financial asset or equity-method investment to a controlled business. The acquirer therefore:

1. Remeasures its previously held equity interest (PHI) to acquisition-date fair value.
2. Recognizes the resulting gain or loss in earnings.
3. Includes the fair value of the PHI in the goodwill (or bargain purchase) computation.
4. Consolidates 100% of the identifiable assets and liabilities at fair value.

A **measurement period** is the window, not exceeding one year from the acquisition date, in which the acquirer may adjust *provisional amounts* recognized at the acquisition date for new information about facts and circumstances that existed at that date. Step acquisitions are a common setting for measurement-period adjustments because valuing the PHI and the identifiable net assets often requires specialist work that is incomplete at the first reporting date.

> Standards are amended periodically. Paragraph references, thresholds, and application can vary by jurisdiction and fact pattern, so verify against current authoritative text.

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Business combination recognition and measurement | IFRS 3 | ASC 805 |
| Consolidation, ownership changes | IFRS 10 | ASC 810 |
| Equity method (pre-control investment) | IAS 28 | ASC 323 |
| Financial instruments (pre-control investment) | IFRS 9 | ASC 321 |
| Fair value measurement | IFRS 13 | ASC 820 |
| Correction of errors | IAS 8 | ASC 250 |
| Income taxes | IAS 12 | ASC 740 |

### Part One: Step Acquisitions

#### Classification of the Pre-Control Interest

The accounting for the PHI before control depends on the level of influence:

| Prior interest | Typical accounting before control | Typical range [varies by facts] |
| --- | --- | --- |
| Financial asset (no significant influence) | IFRS 9: fair value through profit or loss (or FVOCI election for equity). US GAAP: ASC 321 fair value through net income, or measurement alternative for non-marketable equity. | Below about 20% |
| Associate or equity-method investee (significant influence) | IAS 28 / ASC 323 equity method | About 20% to 50% |
| Joint venture | IAS 28 / ASC 323 equity method | Joint control |
| Joint operation (IFRS 11) | Proportionate share of assets, liabilities, revenue, and expenses | Joint control of operation |

The percentage ranges are rebuttable presumptions, not rules. Significant influence and control are determined by facts, including voting rights, board representation, potential voting rights, and contractual arrangements.

#### Core Accounting Steps

**Step 1: Identify the acquisition date.** The acquisition date is the date the acquirer obtains control. It may differ from the closing date if control passes earlier or later by agreement.

**Step 2: Measure consideration transferred ($C$)** for the incremental interest at acquisition-date fair value. Acquisition-related costs are expensed.

**Step 3: Remeasure the PHI to fair value ($FV_{PHI}$)** at the acquisition date. The remeasurement gain or loss is recognized in earnings:

$$Gain_{PHI} = FV_{PHI} - CA_{PHI}$$

where $CA_{PHI}$ is the carrying amount of the PHI immediately before the acquisition date, including any equity-method adjustments up to that date.

**Step 4: Reclassify OCI.** Amounts previously recognized in other comprehensive income related to the PHI are accounted for as if the acquirer had disposed of the PHI directly:

- Items that would be reclassified to profit or loss on disposal (for example, foreign currency translation reserves, cash flow hedge reserves, and under IFRS, FVOCI debt instrument reserves) are recycled to earnings.
- Items that would not be reclassified on disposal (for example, IFRS 9 FVOCI equity-instrument gains, or revaluation surplus under IAS 16) are transferred within equity, not to profit or loss.

**Step 5: Measure NCI** (if the acquirer's total interest is below 100%) under the applicable policy: fair value (IFRS and US GAAP) or, under IFRS only, proportionate share of identifiable net assets for qualifying components.

**Step 6: Measure identifiable assets and liabilities** at acquisition-date fair value (or under the applicable exception).

**Step 7: Compute goodwill or bargain purchase gain.**

$$G = (C + FV_{NCI} + FV_{PHI}) - N$$

If $G < 0$ after mandatory reassessment, the acquirer recognizes a bargain purchase gain in earnings.

#### Fair Value of the Previously Held Interest

The PHI is measured as a **noncontrolling (minority) interest**, not as a pro rata share of a controlling-block price. Considerations:

- **Quoted shares.** If the investee is listed, the quoted price (Level 1) for the shares held is typically the best indicator. The price paid for the incremental controlling stake usually includes a control premium that does not apply to the PHI.
- **Unquoted shares.** A valuation technique is applied (market approach, income approach, or an implied value from the controlling-stake price adjusted for a discount for lack of control, DLOC).
- **Implied pro rata value.** Applying the price per share of the control transaction to the PHI overstates $FV_{PHI}$ whenever the price includes a control premium. Whether and how much to adjust is a fact-specific judgment, and practice varies.

$$FV_{PHI} \approx \frac{P_{control}}{1+CP} \times n_{PHI}$$

where $CP$ is the control premium and $n_{PHI}$ is the number of shares held. The formula is a simplified illustration, and the appropriate adjustment depends on the facts and market evidence.

#### Worked Example 1: Equity-Method Investment to Control (IFRS, Full Goodwill)

Acquirer holds 30% of Target, accounted for under the equity method, with a carrying amount of 300 (USD millions) at 1 April 20X7. On that date it buys a further 40% for cash of 480, obtaining control (total 70%). Facts:

| Item | Amount |
| --- | --- |
| Fair value of 30% PHI | 330 |
| Fair value of 30% NCI | 315 |
| Net identifiable assets at fair value | 1,000 |
| FX translation reserve (cumulative, related to the equity-method investee, will recycle) | 20 (credit) |

**Step 1: Remeasurement of the PHI**

$$Gain_{PHI} = 330 - 300 = 30$$

Plus recycling of the translation reserve of 20 to profit or loss. Total gain in earnings: **50**.

**Step 2: Goodwill**

$$G = (480 + 315 + 330) - 1{,}000 = 125$$

**Consolidation entry (USD millions)**

| Account | Debit | Credit |
| --- | --- | --- |
| Identifiable assets (fair value) | A |  |
| Goodwill | 125.0 |  |
| Identifiable liabilities (fair value, including deferred taxes) |  | L |
| Cash paid for 40% |  | 480.0 |
| Investment in associate (carrying amount) |  | 300.0 |
| Noncontrolling interest |  | 315.0 |
| Gain on remeasurement of PHI |  | 30.0 |

Here $A - L = 1{,}000$. Check: debits are $A + 125$ and credits are $L + 480 + 300 + 315 + 30 = L + 1{,}125$, so $A - L = 1{,}000$ holds.

Separately: Dr FX translation reserve (equity) 20.0, Cr Reclassification gain (profit or loss) 20.0.

**Result.** Total pre-tax earnings effect on the acquisition date is 50 (30 remeasurement plus 20 recycled), before any tax.

#### Worked Example 2: Financial Asset to Control (US GAAP)

Acquirer holds a 15% marketable equity interest in Target, previously measured at fair value through net income (carrying amount equals fair value of 150 at the prior reporting date). Immediately before obtaining control, its fair value is 165. The acquirer buys 55% for 660 (total 70%). NCI (30%) fair value is 310. Net identifiable assets are 1,050.

| Item | Amount |
| --- | --- |
| Consideration | 660 |
| Fair value of PHI | 165 |
| NCI at fair value | 310 |
| Total | 1,135 |
| Net identifiable assets | (1,050) |
| **Goodwill** | **85** |

Because the investment was already carried at fair value through net income, the pre-acquisition fair value change (165 less 150 = 15) is recognized in earnings in the ordinary course. No additional remeasurement gain arises on the acquisition date itself beyond updating to the acquisition-date fair value.

#### Worked Example 3: Bargain Purchase in a Step Acquisition

Acquirer holds 25% (carrying amount 100, fair value 110) and buys 45% for 190 (total 70%). NCI fair value is 75. Net identifiable assets are 420.

$$C + FV_{NCI} + FV_{PHI} = 190 + 75 + 110 = 375$$



$$BPG = 420 - 375 = 45$$

After documented reassessment, the acquirer recognizes the gain of 45 in earnings, attributed to the acquirer. It also recognizes the PHI remeasurement gain of $110 - 100 = 10$ separately. Total acquisition-date earnings effect: 55.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-label="Step acquisition timeline">
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Step Acquisition Timeline and Accounting Switch (svg_diagram)</text>
<line x1="50" y1="200" x2="730" y2="200" stroke="#444444" stroke-width="2" />
<rect x="60" y="120" width="200" height="60" fill="#9dc3e6" stroke="#1f4e79" stroke-width="1.5" />
<text x="160" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Pre-control stake: 30%</text>
<text x="160" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Equity method, carrying 300</text>
<line x1="330" y1="130" x2="330" y2="270" stroke="#c00000" stroke-width="2" stroke-dasharray="6 4" />
<text x="330" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c00000">Acquisition date: control obtained</text>
<rect x="260" y="215" width="140" height="48" fill="#ffd966" stroke="#7f6000" stroke-width="1.5" />
<text x="330" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Remeasure PHI to FV 330</text>
<text x="330" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Gain 30 + recycle OCI 20</text>
<rect x="400" y="120" width="320" height="60" fill="#a9d18e" stroke="#375623" stroke-width="1.5" />
<text x="560" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Consolidation at 70% ownership</text>
<text x="560" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">100% of net assets at FV, NCI 30%</text>
<rect x="400" y="215" width="320" height="48" fill="#f4b183" stroke="#7f4a1e" stroke-width="1.5" />
<text x="560" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Measurement period: up to 12 months</text>
<text x="560" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Provisional amounts adjusted for acquisition-date facts</text>
<line x1="60" y1="300" x2="720" y2="300" stroke="#888888" stroke-width="1" />
<text x="160" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Before control</text>
<text x="330" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Day 0</text>
<text x="560" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">After control (up to 12 months for adjustments)</text>
<text x="390" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">G = (480 + 315 + 330) − 1,000 = 125</text>
<text x="390" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">All amounts in USD millions</text>
</svg>

#### Special Considerations in Step Acquisitions

**Contingent payments tied to the PHI.** Contingent consideration for the incremental purchase is measured at acquisition-date fair value and forms part of $C$.

**Pre-existing relationships.** If the acquirer and target had contracts (supply, license, loans) before the combination, any settlement is a separate transaction. Settlement gains or losses are recognized in earnings and excluded from the goodwill computation.

**Remeasurement of previously recognized equity-method basis differences.** The equity-method carrying amount on the date before control includes the acquirer's share of results and any basis differences and equity-method goodwill. These carrying amounts are derecognized and replaced by the fair value of PHI.

**Foreign operations.** If the PHI is in a foreign operation, the cumulative translation reserve recycles on obtaining control (as if disposed of), as noted above.

**Equity-method losses and impairment.** If the equity-method investment carried a loss-absorbing basis or was previously impaired, the carrying amount at the acquisition date reflects it. The remeasurement gain or loss is computed against that carrying amount.

**Deferred taxes.** A deferred tax liability may arise on the remeasurement gain if the tax basis of the PHI is not stepped up. The deferred tax effect on the gain is recognized in earnings, not in goodwill, when it arises from the acquirer's PHI. Deferred taxes on the target's identifiable net assets belong in $N$. Application depends on tax law, including outside-basis-difference rules [varies by jurisdiction].

**Joint operations (IFRS 11).** Under IFRS, when a party obtains control of a joint operation that meets the definition of a business, it **remeasures** its previously held interests in the assets and liabilities (IFRS 3.42A). By contrast, when a party that participates in a joint operation (without joint control) later obtains joint control, it does **not** remeasure previously held interests. This is a notable IFRS-specific rule that has no direct equivalent in US GAAP.

**Reverse treatment of a step-up in joint venture classification.** Going from a joint venture or associate to a joint operation, or the reverse, requires reassessment of classification and has its own accounting.

#### Step Acquisitions Compared to Related Transactions

| Transaction | Accounting |
| --- | --- |
| Associate or financial asset to control | Remeasure PHI to fair value through earnings. Apply acquisition method. |
| Control to more control (for example, 60% to 80%) | **Equity transaction.** No remeasurement. NCI adjusted. Difference to parent equity. |
| Associate to larger associate (still no control) | Equity method continues. Increment is accounted for at cost with a basis difference computed for the increment. [IFRS and US GAAP differ in detail on incremental-step treatment] |
| Control to loss of control, retaining interest | Derecognize subsidiary. Remeasure retained interest to fair value. Gain or loss in earnings. |
| Control to loss of control to associate | Same as above, with the retained interest then equity-accounted at fair value as its initial cost. |

**Illustration: Equity Transaction After Control Obtained**

Parent owns 70% of Sub with NCI carrying amount of 300. It buys 10 percentage points for 120 (one-third of NCI).

| Account | Debit | Credit |
| --- | --- | --- |
| NCI (one-third of 300) | 100.0 |  |
| Equity attributable to parent | 20.0 |  |
| Cash |  | 120.0 |

No goodwill adjustment and no earnings effect arise because control did not change.

#### Comparison: Step Acquisition Treatment (Present Rule vs. Superseded Rule)

Before the 2008 revisions to IFRS 3 and SFAS 141, accounting for a business combination achieved in stages was a **cost-accumulation** approach: each step was accounted for separately with its own goodwill computation, and no remeasurement of the previously held interest occurred. The current single-event approach produces a gain or loss on remeasurement and a single goodwill figure at the date control is obtained.

### Part Two: Measurement Period Adjustments

#### Definition and Purpose

If the initial accounting for a business combination is incomplete by the end of the reporting period in which the combination occurs, the acquirer reports **provisional amounts** for the items for which accounting is incomplete. During the **measurement period**, the acquirer retrospectively (IFRS) or prospectively with immediate recognition (US GAAP, after ASU 2015-16) adjusts the provisional amounts to reflect new information obtained about facts and circumstances that existed as of the acquisition date and that, if known, would have affected the measurement of amounts recognized at that date.

#### Duration

The measurement period:

- Begins on the acquisition date.
- Ends as soon as the acquirer receives the information it was seeking about facts and circumstances that existed at the acquisition date, or learns that more information is not obtainable.
- Cannot exceed **one year** from the acquisition date.

The one-year limit is firm. Information obtained after that date can correct an *error* (IAS 8 / ASC 250) but cannot be accounted for as a measurement-period adjustment.

#### Items That May Be Provisional

| Item | Examples of why provisional |
| --- | --- |
| Identifiable intangible assets | Valuation not complete, customer data under review |
| Property, plant, and equipment | Appraisals pending |
| Inventory | Costing or valuation study pending |
| Contingent liabilities | Legal opinions pending |
| Deferred taxes | Tax basis information not final |
| Consideration | Working-capital true-up not settled, contingent consideration valuation |
| NCI | Valuation of unquoted shares pending |
| Previously held interest (step acquisitions) | Fair value of unquoted PHI pending |
| Bargain purchase | Reassessment not complete |

#### What Qualifies as a Measurement-Period Adjustment

**Qualifies:**

- New information about conditions that existed at the acquisition date, such as an appraisal completed after year-end that values a building as of the acquisition date.
- Receipt of an acquisition-date balance sheet true-up under the purchase agreement that reflects acquisition-date conditions.
- Discovery of a pre-existing lawsuit or environmental exposure that existed on the acquisition date.
- Refined cash flow forecasts or discount rates that market participants would have used on the acquisition date, supported by data that existed then.

**Does not qualify (post-acquisition events):**

- A change in value because the acquirer or target met or missed an earnings target after the acquisition date.
- Changes in a quoted share price after the acquisition date (for example, for equity-classified contingent consideration or shares issued).
- A change in estimate of an earn-out due to post-acquisition performance (a remeasurement through earnings for liability-classified contingent consideration).
- A new lawsuit arising from events after the acquisition date.
- Changes in the acquirer's plans (a restructuring decision made after the acquisition date).

The key test is: **Would the information have affected the acquisition-date measurement if it had been available then, and does it relate to conditions existing then?** If yes, it is a measurement-period adjustment. If it reflects later events, it is not.

#### Mechanics of the Adjustment

The adjustment to a provisional amount typically changes goodwill (or the bargain purchase gain) as the offsetting entry.

$$\Delta G = -\Delta N + \Delta C + \Delta FV_{NCI} + \Delta FV_{PHI}$$

An increase in the fair value of an identifiable asset (or decrease in a liability) at the acquisition date decreases goodwill. An increase in assumed liabilities increases goodwill. Changes in consideration, NCI, or PHI fair value are measured against acquisition-date facts.

**Depreciation and amortization effects.** An adjustment to an asset's acquisition-date fair value also changes the depreciation or amortization that would have been recognized since the acquisition date. The treatment of this "catch-up" differs between IFRS and US GAAP, discussed next.

#### Retrospective (IFRS) versus Current-Period Recognition (US GAAP)

| Aspect | IFRS 3 | US GAAP (ASC 805, ASU 2015-16) |
| --- | --- | --- |
| Method | **Retrospective:** provisional amounts are adjusted as if the accounting had been completed at the acquisition date. Comparative information for prior periods is revised. | **Current period:** adjustments are recognized in the reporting period in which the adjustment amounts are determined. Prior period financial statements are not revised. |
| Depreciation and amortization catch-up | Included in the restated comparative periods | Recognized in the current period, including the cumulative effect on earnings from the acquisition date |
| Disclosure | Nature and amount of any measurement-period adjustment | Nature and amount, plus the amount recorded in current-period income that would have been recorded in previous periods if the adjustment had been recognized at the acquisition date, and the line items affected |
| Adjustments after the period ends but before issuance | Evaluated under subsequent-event rules (adjusting event if related to acquisition-date conditions) | Evaluated under subsequent-event rules (ASC 855) |

**Effect on interim reporting.** Under IFRS, previously issued interim periods within the measurement period may be revised. Under US GAAP, adjustments are reflected in the interim period in which they are determined, with disclosure of the effect on earlier periods.

#### Worked Example 4: Measurement-Period Adjustment (Property Appraisal)

Acquisition date: 1 October 20X7. Year-end: 31 December 20X7. At year-end, buildings are recorded at a provisional fair value of 400 (USD millions), useful life 20 years remaining, straight-line. Goodwill is provisionally 125. In April 20X8, the appraiser delivers a completed report valuing the buildings at 450 as of 1 October 20X7, based on information existing at that date. Tax rate is 25%, and deferred tax is recognized on the step-up.

**Adjustment at acquisition date:**

| Item | Amount |
| --- | --- |
| Increase in building fair value | +50.0 |
| Deferred tax liability on increase ($50 \times 25\%$) | +12.5 |
| Net increase in identifiable net assets | +37.5 |
| Decrease in goodwill | −37.5 (125 → 87.5) |

**Depreciation catch-up for the three months to 31 December 20X7:**

$$\Delta Dep = \frac{50}{20} \times \frac{3}{12} = 0.625$$

After-tax effect: $0.625 \times 0.75 = 0.469$ (deferred tax release of 0.156).

**IFRS (retrospective).** The 31 December 20X7 comparative balance sheet is revised: buildings 450 less 0.625 of additional depreciation... that is, the revised comparative shows additional depreciation of 0.625 in the 20X7 comparative profit or loss, goodwill of 87.5, and a deferred tax liability increased by 12.5 less the 0.156 release. Comparative figures are restated.

**US GAAP (current period).** The 20X7 financial statements are not revised. In the quarter ended 30 June 20X8 (or the period in which the report is received), the acquirer records the asset increase of 50, the DTL increase of 12.5, the goodwill decrease of 37.5, and recognizes the cumulative depreciation catch-up of 0.625 (for the period from 1 October to 31 December 20X7) plus the current period's regular depreciation on the adjusted amount in current earnings. The notes disclose the portion of the current-period charge attributable to prior periods.

#### Worked Example 5: Measurement-Period Adjustment to a Step Acquisition PHI

In the earlier Example 1, the PHI was provisionally valued at 330 with a remeasurement gain of 30. Within the measurement period, a completed valuation of the unquoted Target shows that the acquisition-date fair value of the 30% was 315, based on information (a competing bid received on the acquisition date) that existed then.

$$\Delta FV_{PHI} = 315 - 330 = -15$$

| Effect | Amount |
| --- | --- |
| Goodwill | Decreases by 15 (from 125 to 110) |
| Remeasurement gain on PHI | Decreases by 15 (from 30 to 15) |

The reduction in $FV_{PHI}$ lowers the total on the left side of the goodwill equation, decreasing goodwill. The remeasurement gain, recognized in earnings at the acquisition date, is also reduced. Under IFRS, comparative earnings are revised. Under US GAAP, the gain reduction is recognized in the period of adjustment, with disclosure of the effect that relates to earlier periods.

> The treatment of the PHI remeasurement gain as a measurement-period item reflects that the gain is determined by acquisition-date fair value and is therefore itself provisional. Practice and disclosure of this effect may vary.

#### Interaction With Contingent Consideration

| Event | Treatment |
| --- | --- |
| New information on acquisition-date facts affecting the fair value of contingent consideration at the acquisition date | Measurement-period adjustment, adjusting goodwill |
| Post-acquisition changes (meeting or missing earn-out targets, changes in forecasts caused by later events) | For liability-classified contingent consideration: remeasure to fair value through earnings. For equity-classified: no remeasurement. |

The distinction is a common source of misstatement because moving amounts between goodwill (balance sheet) and earnings (income statement) is a direct earnings lever.

#### Interaction With Deferred Taxes and the Acquirer's Own Tax Assets

- Adjustments to acquired deferred tax balances that arise from new information about acquisition-date facts and occur within the measurement period adjust goodwill (subject to the limits below).
- Changes in the **acquirer's** valuation allowance caused by the combination are recognized outside acquisition accounting (in income tax expense or in equity), not in goodwill.
- Under US GAAP, changes in the acquiree's valuation allowance after the measurement period go through income tax expense. Under IFRS, recognition of acquired deferred tax benefits after the measurement period (IAS 12.68) is recognized in profit or loss (or in equity if required by IAS 12).
- IAS 12.68 provides that acquired deferred tax benefits recognized within the measurement period that result from new information about acquisition-date facts reduce goodwill, but if goodwill is reduced to zero, the remainder is recognized in profit or loss.

#### Interaction With Bargain Purchases

If a measurement-period adjustment changes the residual so that a gain arises or increases (or changes sign), the acquirer recalculates the bargain purchase gain, repeats the reassessment, and recognizes the effect according to the applicable framework (retrospectively under IFRS, in the current period under US GAAP). Where a provisional goodwill converts to a gain, the amount is recognized in earnings. This is a high-risk area for manipulation.

#### Measurement Period versus Errors versus Changes in Estimate

| Category | Definition | Accounting |
| --- | --- | --- |
| **Measurement-period adjustment** | New information about acquisition-date facts, obtained within one year | Adjust provisional amounts and goodwill. IFRS: retrospective. US GAAP: current period with disclosure. |
| **Error correction** | Omission or misstatement from failing to use reliable information that was available, or could reasonably have been expected to be obtained, when the statements were issued | IAS 8 retrospective restatement; ASC 250 (restatement or revision depending on materiality) |
| **Change in estimate** | Revision from new information or developments that is not a correction of an error and relates to post-acquisition events | Prospective in earnings |
| **Post-measurement-period information** | Information obtained after the measurement period | Not a measurement-period adjustment. Generally error or change in estimate. |

The classification determines whether goodwill changes, whether comparatives are restated, and whether earnings are affected. Management may prefer a measurement-period label when it can shift amounts into goodwill rather than earnings. A forensic reviewer therefore tests whether new information truly pertains to acquisition-date facts.

#### Decision Flow

```mermaid
flowchart TD
    A["Acquirer holds interest in target and obtains control"] --> B["Acquisition date: control obtained"]
    B --> C["Remeasure previously held interest to fair value"]
    C --> D["Recognize gain or loss in earnings and recycle eligible OCI"]
    D --> E["Compute goodwill: consideration plus NCI plus PHI fair value minus net identifiable assets"]
    E --> F{"Accounting complete at reporting date?"}
    F -- Yes --> G["Final amounts"]
    F -- No --> H["Report provisional amounts and disclose incomplete items"]
    H --> I{"New information obtained within 12 months?"}
    I -- No --> J["Finalize at end of measurement period"]
    I -- Yes --> K{"Relates to facts existing at acquisition date?"}
    K -- Yes --> L["Measurement period adjustment: adjust goodwill or gain"]
    K -- No --> M["Post-acquisition event: change in estimate or remeasurement in earnings"]
    L --> N{"Framework"}
    N -- "IFRS" --> O["Retrospective: revise comparatives"]
    N -- "US GAAP" --> P["Current period: recognize in period determined, disclose prior-period effect"]
    J --> Q["After 12 months: only error corrections permitted"]
    O --> Q
    P --> Q
```

### IFRS and US GAAP Comparison

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Business combination achieved in stages | Remeasure PHI to fair value through profit or loss | Remeasure PHI to fair value through earnings |
| OCI related to PHI | Recycle if reclassifiable on disposal. Otherwise transfer within equity. | Recycle as if disposed of |
| Joint operation: obtaining control | Remeasure previously held interests (IFRS 3.42A) | Not applicable (no equivalent joint operation model) |
| Joint operation: obtaining joint control | No remeasurement | Not applicable |
| Additional interest after control | Equity transaction | Equity transaction |
| NCI measurement | Choice: fair value or proportionate share | Fair value only |
| Measurement-period maximum | 12 months | 12 months |
| Measurement-period adjustment method | Retrospective with restated comparatives | Current-period recognition with disclosure of prior-period effect |
| Deferred tax benefits recognized after the measurement period | Profit or loss (IAS 12.68) | Income tax expense (ASC 805-740-45-2) |
| Contingent consideration changes after acquisition date | Liability: profit or loss. Equity: not remeasured. | Liability: earnings. Equity: not remeasured. |
| Acquisition-related costs | Expensed | Expensed |

### Disclosure Requirements

For step acquisitions:

- The acquisition-date fair value of the previously held equity interest in the acquiree.
- The amount of any gain or loss recognized as a result of remeasuring the PHI, and the line item in which it is recognized.
- A description of the valuation technique used to measure the PHI fair value (US GAAP requires the valuation technique and inputs).
- The percentage of voting equity interests acquired in total, and the percentage held before.

For measurement-period adjustments:

- Which assets, liabilities, equity interests, or items of consideration are provisional, and the reasons why the initial accounting is incomplete.
- The nature and amount of any measurement-period adjustments recognized in the reporting period.
- **US GAAP:** the amount of the current-period adjustment attributable to prior periods (for example, additional depreciation, amortization, or other income effects) and the line items in which they are recorded.
- **IFRS:** the revised comparative information, as applicable.
- Pro forma revenue and profit for the combined entity as though the acquisition date were the beginning of the annual period, and the actual revenue and earnings of the acquiree since the acquisition date.

### Forensic Accounting Perspective

#### Why These Areas Are High Risk

Step acquisitions generate an immediate, discretionary **non-cash gain** in earnings from remeasuring a PHI whose fair value is often a Level 3 estimate. Measurement-period adjustments create a second opportunity: shifting amounts between goodwill (no immediate earnings effect) and earnings, or between periods. Together they allow management to time gains, defer expenses, and smooth results.

#### Common Manipulation and Error Patterns

| Pattern | Mechanism | Effect | Detection approach |
| --- | --- | --- | --- |
| **Inflated PHI fair value** | Apply the controlling-stake price per share to the PHI without a minority discount, or use optimistic projections for an unquoted investee | Overstated remeasurement gain, and overstated goodwill | Compare the implied PHI per-share value with the price paid, test control premium and DLOC assumptions, and compare with the quoted price |
| **Engineered step timing** | Time the final increment to cross the control threshold in a quarter when a gain is needed | Earnings boost on demand | Review board minutes, negotiation chronology, and whether the final purchase could have occurred earlier or later |
| **Control threshold avoidance or manufacture** | Structure agreements (voting arrangements, options, board rights) to assert or avoid control | Gain recognition or deconsolidation as desired | Re-perform the control assessment, including potential voting rights and de facto control |
| **Understated pre-control carrying amount** | Understate or write down the equity-method investment before the step | Larger remeasurement gain | Review equity-method impairments and the investee's financials in the periods before the acquisition |
| **Selective OCI recycling** | Recycle gains but fail to recycle losses (or vice versa) | Misstated earnings on acquisition | Reconcile the OCI reserve to its components |
| **Late or repeated measurement-period adjustments** | Revise provisional amounts near the end of the 12-month window to shift amounts into goodwill | Defers or avoids earnings charges | Track each adjustment and its support, test for "new information" about acquisition-date facts |
| **Mislabeling post-acquisition events as measurement-period items** | Treat later events (performance changes, new claims) as acquisition-date facts | Moves losses into goodwill | Compare dates of the information, the event, and the underlying cause |
| **Mislabeling measurement-period items as changes in estimate** | Push favorable adjustments through earnings, unfavorable ones through goodwill | Biased earnings | Test for symmetry across favorable and unfavorable adjustments |
| **Goodwill ballooning, then impairment** | Keep adjustments flowing to goodwill, then recognize a "big bath" impairment | Smoothing, reset of future earnings | Compare goodwill drift during the measurement period with later impairment timing |
| **Contingent consideration reclassification** | Use measurement-period language to book earn-out fair value changes against goodwill rather than earnings | Avoids earnings charge | Verify that the information relates to acquisition-date conditions |
| **Deferred tax adjustments** | Adjust acquired deferred tax balances late with weak support | Misstated goodwill and tax expense | Reconcile to tax filings and tax basis studies |
| **Delayed completion** | Leave amounts provisional for the full year to retain flexibility | Retained discretion | Examine reasons for incompleteness, specialist engagement dates, and the pace of work |

Enforcement and litigation history involving acquisition accounting includes matters on improper purchase accounting and acquisition reserves, and disputes over fair values of acquired businesses. Specific cases and facts should be confirmed from primary regulatory and court documents.

#### Analytical Procedures

1. **Rebuild the step acquisition.** From the share purchase agreement, funds flow, equity-method ledgers, and valuation reports, independently recompute $C$, $FV_{PHI}$, $FV_{NCI}$, $N$, goodwill or gain, and the remeasurement gain.

$$Gain_{PHI} = FV_{PHI} - CA_{PHI} + OCI_{recycled}$$

2. **Test the implied control premium and the PHI per-share value.**

$$CP = \frac{P_{acq}}{P_{PHI}} - 1$$

A PHI valued at the same per-share price as the controlling block (a premium near zero) deserves challenge unless there is evidence that the PHI shares also carried control rights.

3. **Test the control date.** Confirm the acquisition date against the contract, the transfer of voting rights, regulatory approvals, and board changes.
4. **Track the goodwill roll-forward during the measurement period.**

| Metric | Formula | What it can reveal |
| --- | --- | --- |
| Measurement-period drift | $(G_{final} - G_{initial}) / G_{initial}$ | Late shifting of amounts into or out of goodwill |
| Adjustment asymmetry | Count of increases in goodwill versus decreases | Biased use of the measurement period |
| Late-adjustment share | Adjustments made in months 10 to 12 / total adjustments | Timing games near the window end |
| Gain share of pre-tax income | $Gain_{PHI} / \text{Pre-tax income}$ | Earnings dependence on remeasurement |
| Prior-period catch-up | Catch-up depreciation or amortization recognized in current earnings (US GAAP) | Earnings shifted across periods |

**Example: Measurement-Period Drift.** Initial goodwill was 125. Final goodwill after adjustments is 160. Drift is $(160 - 125)/125 = 28\%$. If the increases arose from newly discovered liabilities and lower asset fair values in months 10 to 12, the pattern may suggest that expenses and losses were moved into goodwill to protect near-term earnings. A forensic examiner would trace each adjustment to dated evidence about acquisition-date conditions.

5. **Perform a symmetry test.** Over a population of acquisitions by the same acquirer, tally measurement-period adjustments that increase and decrease earnings. Genuine new information should show roughly random direction. Persistent one-way bias is a warning sign.
6. **Review the one-year boundary.** Identify adjustments recorded after the first anniversary of the acquisition date and test whether they were reported as errors or estimate changes, as appropriate.
7. **Back-test the valuation.** Compare the PHI and net asset valuations to subsequent realized results, asset sales, and impairments within two years.
8. **Assess the specialist.** Evaluate the independence, scope, management-provided inputs, and the dates on which draft and final reports were delivered relative to the reporting dates.

#### Red Flags Checklist

- A large remeasurement gain from a PHI valued at or near the control-transaction price per share
- Control obtained in the final days of a reporting period with a material resulting gain
- Provisional amounts left open for the full 12 months without clear explanation
- Several measurement-period adjustments clustered at the end of the window, all moving amounts to goodwill
- Information described as "new" that reflects post-acquisition events
- Adjustments that consistently favor current-period earnings
- Goodwill impairments soon after the measurement period ends
- Missing or thin documentation linking each adjustment to acquisition-date facts
- OCI amounts recycled inconsistently with the standard
- Equity-method carrying amounts that do not reconcile to the investee's financial statements
- Executive compensation tied to earnings that include remeasurement gains
- Disclosure that omits the prior-period effect (US GAAP) or fails to restate comparatives (IFRS)

### Common Errors and Practical Pitfalls

- Accounting for each step as a separate acquisition with separate goodwill (the superseded approach)
- Failing to remeasure the PHI to fair value at the acquisition date
- Using the controlling-block price per share for the PHI without considering control premium
- Failing to recycle (or incorrectly recycling) OCI related to the PHI
- Recognizing the remeasurement gain in OCI or equity instead of earnings
- Including acquisition-related costs in consideration
- Treating purchases of additional interests after control as new business combinations (they are equity transactions)
- Misapplying IFRS 3.42A to joint operations, including remeasuring when only joint control is obtained
- Recording deferred taxes on the PHI remeasurement inconsistently with tax law
- Treating post-acquisition events as measurement-period adjustments
- Continuing to adjust provisional amounts beyond 12 months
- Applying IFRS retrospective adjustment under US GAAP, or the reverse
- Failing to disclose the prior-period effect of measurement-period adjustments (US GAAP)
- Recognizing changes in the acquirer's own tax valuation allowance as part of goodwill
- Omitting the remeasurement gain from pro forma and segment disclosures

**Key Points**

- Obtaining control in stages is a single remeasurement event: the previously held interest is remeasured to acquisition-date fair value, with the gain or loss recognized in earnings.
- The fair value of the previously held interest enters the goodwill residual together with consideration transferred and NCI.
- OCI related to the previously held interest is recycled if it would be reclassified on disposal. Non-recyclable amounts are transferred within equity.
- The previously held interest should be valued as a minority position, without assuming it carries the control premium paid for the incremental stake.
- Purchases of additional interests after control is obtained are equity transactions with no goodwill or earnings effect.
- The measurement period lasts up to 12 months and permits adjustment only for new information about facts that existed at the acquisition date.
- IFRS applies measurement-period adjustments retrospectively. US GAAP recognizes them in the period determined, with disclosure of the prior-period effect.
- Distinguishing measurement-period adjustments from post-acquisition events, errors, and changes in estimate determines whether the effect lands in goodwill or earnings.
- Forensic review focuses on PHI valuation, control-date integrity, adjustment timing and direction, and the support for each "new information" claim.

**Conclusion**

Step acquisitions convert a minority or equity-method position into a controlling relationship, and the acquisition method treats that change as a revaluation event: the earlier investment is brought to fair value, any gain or loss reaches earnings, and the goodwill residual reflects the full fair value of everything the acquirer then owns or controls. Measurement-period adjustments recognize that the opening balance sheet of an acquired business often cannot be completed on day one, and they provide a limited, one-year window to refine provisional amounts for acquisition-date facts. Both areas depend on Level 3 estimates and professional judgment, and both allow amounts to move between earnings and goodwill. Accountants must therefore apply the control assessment, valuation, recycling, and adjustment rules consistently. Forensic professionals should independently rebuild the transaction, test the valuation of the previously held interest, and examine the content, timing, and direction of every adjustment for evidence of bias.

**Related Topics**

- Recognition and measurement of identifiable assets and liabilities
- Goodwill, bargain purchases, and noncontrolling interest measurement
- Contingent consideration and earn-out accounting
- Equity method accounting and basis differences
- Loss of control and deconsolidation
- Changes in ownership interests without loss of control
- Joint arrangements and the accounting for joint operations
- Reclassification of OCI and cumulative translation adjustments
- Deferred tax accounting in business combinations
- Correction of errors, changes in estimate, and subsequent events
- Fair value measurement of unquoted equity interests and control premiums
- Earnings management through acquisition accounting