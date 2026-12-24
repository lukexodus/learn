## Hedge Ratio, Rebalancing, and Discontinuation

### Overview

Three connected mechanics govern how a hedging relationship is sized, maintained, and ended:

- **Hedge ratio** is the relationship between the quantity of the hedging instrument and the quantity of the hedged item, in terms of their relative weighting. It determines how many units of derivative are designated against each unit of exposure.
- **Rebalancing** (IFRS 9) is the adjustment of the designated quantities of the hedged item or the hedging instrument in an existing relationship, so that the hedge ratio again satisfies the effectiveness requirements while the risk management objective stays the same.
- **Discontinuation** is the prospective end of hedge accounting for all or part of a relationship, because the relationship no longer meets the qualifying criteria, the instrument expires or is terminated, or (under US GAAP) the entity removes the designation.

Together they answer three questions: *how much* is hedged, *what happens when the relationship drifts*, and *what happens to amounts already recognized when the relationship ends*. The ratio determines how much ineffectiveness arises. Rebalancing and discontinuation determine whether ineffectiveness and deferred amounts are recognized in earnings, held in equity, or amortized, which makes them focal points in earnings management and restatement analysis.

Two terms used throughout:

- **Lower-of test (IFRS 9 cash flow hedges):** the cash flow hedge reserve holds the lower, in absolute amount, of the cumulative gain or loss on the hedging instrument and the cumulative change in the hedged expected cash flows (typically measured with a hypothetical derivative, a notional perfect hedge with terms that mirror the hedged item). Any excess instrument movement goes to profit or loss.
- **Basis adjustment (fair value hedges):** the cumulative adjustment to the carrying amount of the hedged item for the change in fair value attributable to the hedged risk.

### Standards Landscape

| Framework | Primary guidance | Hedge ratio | Rebalancing | Discontinuation |
| --- | --- | --- | --- | --- |
| IFRS 9 | Paragraphs 6.4.1(c)(iii), 6.5.5–6.5.7, 6.5.10–6.5.14; B6.4.9–B6.4.11; B6.5.7–B6.5.28 | An explicit qualifying criterion. It must reflect the quantities actually hedged and used. | Required when the ratio criterion fails and the objective is unchanged | Only when criteria cease to be met, including instrument expiry, sale, or termination. **Voluntary de-designation is not permitted.** |
| US GAAP | ASC 815-20 (criteria and de-designation), ASC 815-25 (fair value hedges), ASC 815-30 (cash flow hedges), ASC 815-35 (net investment hedges), ASU 2016-05 (novations), ASU 2017-12 | No stand-alone criterion. Determined by the notional designated and the effectiveness assessment. | No equivalent concept. Entities adjust by partial de-designation and redesignation. | Required when criteria fail or the instrument ends. **Voluntary de-designation is permitted.** |
| IAS 39 (legacy) | Paragraphs 91–101, AG113 | Implicit in the 80–125% test | None | Voluntary revocation permitted |

Paragraph references and effective dates may vary by jurisdiction and amendment. Verify against the version in force for the reporting period.

### Part A: Hedge Ratio

#### Definition and Role

$$HR=\frac{Q_{HI}}{Q_{HD}}$$

where $Q_{HI}$ is the quantity (notional, units, or volume) of the hedging instrument designated and $Q_{HD}$ is the quantity of the hedged item designated.

A ratio of 1:1 is common when the instrument and item match in underlying and terms. A ratio other than 1 arises when:

- The underlying of the instrument differs from the hedged item (cross-hedges, proxy currencies, different commodity grades).
- The price sensitivities differ (duration and DV01 mismatches, option deltas, equity betas).
- The entity deliberately hedges only part of an exposure, for example 85% of forecast purchases.

#### IFRS 9 Requirements

IFRS 9 6.4.1(c)(iii) requires that the hedge ratio of the relationship be the same as the ratio that results from the quantity of the hedged item the entity actually hedges and the quantity of the hedging instrument the entity actually uses to hedge it. The designation must **not reflect an imbalance** between the weightings of the hedged item and the hedging instrument that would create hedge ineffectiveness (whether or not recognized) resulting in an accounting outcome inconsistent with the purpose of hedge accounting.

Consequences:

- **Actual quantities govern.** An entity that hedges 85% of an exposure designates the relationship at the ratio resulting from 85% of the exposure and the instrument actually used. It cannot designate a different ratio because it produces a better accounting result.
- **Intentional imbalance is prohibited.** Deliberately under-hedging to avoid recognizing ineffectiveness, or over-hedging to generate it, would be inconsistent with the purpose of hedge accounting [illustrative of the standard's application guidance].
- **The ratio is reviewed over time.** The entity assesses the ratio at inception and on an ongoing basis. If it no longer satisfies the requirement and the objective is unchanged, rebalancing applies.
- **The ratio need not be 1:1.** A ratio supported by risk management analysis, such as a regression-based or DV01-based ratio, is acceptable if it reflects actual practice.

#### US GAAP Treatment

US GAAP does not set a hedge ratio criterion in those terms. The equivalent decisions are:

- **Notional or quantity designated.** A hedged item may be a percentage of an exposure. A derivative may be designated in proportion (for example, 60% of its notional), but not for only part of its term [verify against ASC 815-20-25].
- **Hedged amount cannot exceed the exposure.** For forecast transactions, the designated volume must be probable. If probable volume falls below the designated volume, the excess is over-designated.
- **Effectiveness assessment.** Regression or dollar-offset results, or a critical terms match, support the designated quantities. In regression, a slope close to the expected ratio and a high $R^2$ are typical support. The specific thresholds are practice conventions and are not specified in the Codification [Inference].

#### Determining the Hedge Ratio

| Method | Formula or approach | Typical use |
| --- | --- | --- |
| **Contractual 1:1** | $Q_{HI}=Q_{HD}$ when critical terms match | Interest rate swaps against debt, forwards against forecast foreign currency flows |
| **Minimum variance (regression)** | $h^*=\operatorname{Cov}(\Delta P_{HD},\Delta P_{HI})/\operatorname{Var}(\Delta P_{HI})$ | Cross-hedges with basis risk (commodity grades, proxy currencies) |
| **DV01 or duration matching** | $N_{HI}=N_{HD}\times DV01_{HD}/DV01_{HI}$ | Hedging fixed-rate bonds or loans with swaps of different coupon or term |
| **Delta-adjusted** | $Q_{HI}=Q_{HD}\times 1/\Delta$ for an option in a delta hedge | Option-based hedges (a notional equal to the exposure is more common when the entire option is designated) |
| **Beta-adjusted** | $N_{HI}=\beta\times V_{HD}/F$ | Hedging equity portfolios with index derivatives |
| **Exposure percentage** | Notional equals the hedged percentage of the exposure | Policy-driven partial hedges (for example 80% of forecast purchases) |

**Minimum-variance derivation.** For a long exposure hedged with a short position in a related instrument, the change in value of the hedged position per unit of exposure is $\Delta P_{HD}-h\,\Delta P_{HI}$. Minimizing its variance gives:

$$h^{*}=\frac{\operatorname{Cov}(\Delta P_{HD},\Delta P_{HI})}{\operatorname{Var}(\Delta P_{HI})}=\rho\,\frac{\sigma_{HD}}{\sigma_{HI}}$$

which is the slope $\beta$ from regressing the hedged item's changes on the hedging instrument's changes:

$$\Delta P_{HD,i}=\alpha+\beta\,\Delta P_{HI,i}+\varepsilon_i$$

The variance reduction achieved at the optimal ratio equals the coefficient of determination:

$$VR=1-\frac{\operatorname{Var}(\Delta P_{HD}-h\,\Delta P_{HI})}{\operatorname{Var}(\Delta P_{HD})}\;\;\Rightarrow\;\;VR(h^*)=\rho^{2}=R^{2}$$

**Orientation matters.** If the regression is run the other way, with the instrument's changes regressed on the hedged item's changes, the slope is $\rho\,\sigma_{HI}/\sigma_{HD}$. Its negative equals the minimum-variance ratio only when $|\rho|=1$. Hedge documentation should state which variable is on which side, and the ratio should be the one that minimizes the variance of the hedged position.

**Estimation risk.** A sample estimate of $\beta$ carries a standard error. Documentation should state the observation window, the data frequency, and how often the ratio is re-estimated, so that ratio changes can be distinguished from sampling noise.

#### Hedge Ratio and the Size of Ineffectiveness

The ratio determines which direction ineffectiveness runs and whether it reaches earnings.

| Situation | IFRS 9 cash flow hedge | IFRS 9 fair value hedge | US GAAP |
| --- | --- | --- | --- |
| **Over-hedged** (instrument moves more than the hedged item) | Excess instrument gain or loss goes to profit or loss through the lower-of test | Net of the instrument change and the basis adjustment goes to profit or loss | Excess notional is not part of a qualifying hedge. The designation is reduced, or the relationship may fail the assessment. |
| **Under-hedged** (instrument moves less than the hedged item) | All instrument movement goes to OCI. No ineffectiveness is recognized for the shortfall. | Net of the two goes to profit or loss | All designated change goes to OCI or earnings as the model requires. The residual exposure appears when the hedged item is recognized. |
| **Ratio drifts, objective unchanged** | Rebalance | Rebalance | De-designate and redesignate at a new notional, or amend within documented provisions |

An over-hedge in a cash flow hedge can create a *gain* in profit or loss from the excess, so the ratio is a point where designation choices can influence earnings.

#### Ratio Zones (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img">
<title>Hedge Ratio Zones and Accounting Consequences (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" stroke="#999999" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hedge Ratio Zones and Accounting Consequences (svg_diagram)</text>
<rect x="30" y="60" width="240" height="70" rx="8" fill="#dbeafe" stroke="#1e3a8a" />
<text x="150" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Under-hedged</text>
<text x="150" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ratio below the optimal ratio</text>
<rect x="290" y="60" width="240" height="70" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="410" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Aligned</text>
<text x="410" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ratio equals actual quantities and objective</text>
<rect x="550" y="60" width="240" height="70" rx="8" fill="#fecaca" stroke="#991b1b" />
<text x="670" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Over-hedged</text>
<text x="670" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ratio above the optimal ratio</text>
<rect x="30" y="170" width="240" height="110" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="150" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cash flow hedge (IFRS 9)</text>
<text x="150" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">All instrument change to OCI</text>
<text x="150" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Unhedged residual exposure remains</text>
<text x="150" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No P&amp;L ineffectiveness for shortfall</text>
<rect x="290" y="170" width="240" height="110" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="410" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Either hedge type</text>
<text x="410" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Residual ineffectiveness only from</text>
<text x="410" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">timing, basis, credit, and curve</text>
<text x="410" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">differences</text>
<rect x="550" y="170" width="240" height="110" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="670" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cash flow hedge (IFRS 9)</text>
<text x="670" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Excess instrument change to</text>
<text x="670" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">profit or loss (lower-of test)</text>
<text x="670" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rebalance the ratio</text>
<line x1="150" y1="130" x2="150" y2="170" stroke="#1e3a8a" stroke-width="2" />
<line x1="410" y1="130" x2="410" y2="170" stroke="#166534" stroke-width="2" />
<line x1="670" y1="130" x2="670" y2="170" stroke="#991b1b" stroke-width="2" />
<text x="410" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">The ratio must reflect quantities actually hedged, not a quantity chosen for its accounting result</text>
</svg>

### Part B: Rebalancing

#### Definition, Purpose, and Trigger

IFRS 9 6.5.5 requires that if a hedging relationship ceases to meet the hedge effectiveness requirement relating to the hedge ratio, but the risk management objective for that relationship remains the same, the entity **adjusts the hedge ratio** so that the qualifying criteria are met again. This is rebalancing.

Rebalancing responds to changes in the relationship between the hedging instrument and the hedged item arising from their underlyings or risk variables, for example a change in correlation, a change in a supplier's pricing formula, or a shift in a basis spread. The adjustment is made by changing the designated quantity of the hedged item or of the hedging instrument.

**Rebalancing is a continuation, not a discontinuation.** The relationship stays in place, the cumulative amounts continue to be tracked, and hedge accounting is not interrupted. Hedge ineffectiveness is determined and recognized in profit or loss **immediately before** the ratio is adjusted.

#### Mechanics by Type of Adjustment

| Adjustment | Effect on the relationship | Accounting consequences |
| --- | --- | --- |
| **Increase the volume of the hedged item** | More of the exposure is designated | The added volume is included in the hedge from the rebalancing date |
| **Decrease the volume of the hedged item** | Part of the exposure leaves the relationship | That part is treated as discontinued. For a cash flow hedge, amounts in the reserve relating to it stay in the reserve while the forecast remains expected, and are reclassified immediately if it is no longer expected. |
| **Increase the volume of the hedging instrument** | More derivative is designated | The added volume is designated from the rebalancing date. A derivative with a non-zero fair value at designation introduces ineffectiveness. |
| **Decrease the volume of the hedging instrument** | Part of the derivative leaves the relationship | That part is discontinued. If the derivative remains outstanding, the removed portion is measured at fair value through profit or loss from that date. |

Specific treatment of cumulative amounts for each adjustment depends on the hedge type and facts [verify against IFRS 9 B6.5.7–B6.5.21].

#### What Counts as Rebalancing

| Event | Rebalancing? | Treatment |
| --- | --- | --- |
| Ratio no longer meets the effectiveness requirement, objective unchanged | Yes (required) | Recognize ineffectiveness, then adjust quantities and update documentation |
| Entity changes designated quantities for a purpose other than maintaining a compliant ratio | No | IFRS 9 does not treat such changes as rebalancing. They may constitute discontinuation of part of the relationship. |
| Risk management objective for the relationship changes | No | Discontinue hedge accounting prospectively for the relationship |
| Instrument replaced or rolled over as part of, and consistent with, the documented risk management objective | Not a rebalancing and not a discontinuation | The relationship continues with the replacement instrument |
| Ratio can be adjusted but the relationship fails another criterion (for example credit risk dominates) | No | Discontinue |

Whether entities may also adjust ratios proactively, before the criterion fails, and treat the change as rebalancing, is a matter of practice and policy [Inference].

#### Documentation Update

On rebalancing the entity updates its documentation of the analysis of the sources of hedge ineffectiveness and of how it determines the hedge ratio. The updated documentation should record the date, the reason for the change, the old and new ratios, the quantities changed, and the ineffectiveness recognized before adjusting.

#### US GAAP Counterpart

US GAAP has no rebalancing mechanism. An entity that needs to resize a relationship may:

- **Partially de-designate** the derivative or the hedged item, and continue with the remainder.
- **De-designate and redesignate** the relationship with a new notional or terms, which resets the hedge date and may introduce a non-zero initial fair value on the redesignated derivative.
- Amend hedge documentation where the original documentation contemplated the change [verify].

| Feature | IFRS 9 rebalancing | US GAAP |
| --- | --- | --- |
| Continuity | The relationship continues. Amounts carry forward. | De-designation ends the relationship. Redesignation starts a new one. |
| Ineffectiveness before the adjustment | Recognized immediately before | Not separately measured for relationships that remain highly effective |
| Voluntary adjustment | Limited to what the rebalancing guidance supports | Permitted through de-designation and redesignation |
| Effect on cumulative amounts | Preserved in the cash flow hedge reserve or basis adjustment | Retained according to the discontinuation rules (AOCI stays if the forecast remains probable) |

### Part C: Discontinuation

#### Triggers

| Trigger | IFRS 9 | US GAAP |
| --- | --- | --- |
| Hedging instrument expires, is sold, terminated, or exercised | Discontinue (for the affected portion), prospectively | Discontinue prospectively |
| Hedged item ceases to qualify (for example forecast is no longer highly probable or probable) | Discontinue prospectively | Discontinue prospectively |
| Hedge no longer meets effectiveness criteria and cannot be fixed by rebalancing | Discontinue | Discontinue |
| Risk management objective changes | Discontinue | Not a defined trigger. The entity may de-designate. |
| Hedged item sold, settled, or derecognized | Discontinue and release remaining adjustments | Discontinue and release remaining adjustments |
| Entity chooses to end the relationship | **Not permitted** while the criteria are met and the objective is unchanged | **Permitted** at any time |

IFRS 9 6.5.6 allows discontinuation only when the relationship (or a part) ceases to meet the qualifying criteria after any rebalancing. Discontinuation is not an accounting policy choice.

**Effective date of discontinuation.** Discontinuation is prospective from the date of the event. Under US GAAP, when a relationship fails the effectiveness assessment, the entity generally discontinues from the date of the event that caused the failure or, if the cause cannot be identified, from the last date on which the relationship was demonstrated to be highly effective [verify against ASC 815-20 guidance].

#### What Does Not Trigger Discontinuation

| Event | Treatment |
| --- | --- |
| **Replacement or rollover** of the hedging instrument into another instrument, where it is part of and consistent with the entity's documented risk management objective for the relationship (IFRS 9 6.5.6) | Not an expiry or termination. The relationship continues. |
| **Novation to a central counterparty** due to laws or regulations, with other changes limited to those necessary to effect the replacement (IFRS 9 6.5.6) | Not an expiry or termination |
| **Novation under US GAAP** where the terms of the derivative are otherwise unchanged (ASU 2016-05) | The change in counterparty does not by itself require de-designation |
| **Changes required by interest rate benchmark reform** | Temporary reliefs under IFRS 9 reform amendments and ASC 848 maintain the relationship, subject to conditions |
| **Rebalancing** | A continuation, not a discontinuation |

Rollover and replacement provisions should be applied only when the replacement is anticipated in the documented objective. Frequent rollovers that were not documented from the start can mask the fact that earlier hedge relationships ended.

#### Accounting on Discontinuation

| Hedge type | IFRS 9 | US GAAP |
| --- | --- | --- |
| **Fair value hedge** | The hedged item is no longer adjusted for hedging gains and losses. If the hedged item is a financial instrument measured at amortized cost, or a debt instrument at fair value through OCI, the cumulative basis adjustment is amortized to profit or loss using a **recalculated effective interest rate**, starting no later than when the item stops being adjusted (IFRS 9 6.5.10). On derecognition of the item, any remaining adjustment goes to profit or loss. For non-financial items (for example inventory), the adjustment remains in the carrying amount until sale or impairment. | Same pattern. The hedged item is no longer adjusted. For interest-bearing items, the basis adjustment is amortized on an effective-yield basis, beginning no later than when adjustment ceases (ASC 815-25-35 and 815-25-40). |
| **Cash flow hedge: forecast still expected** | Amount in the reserve stays until the hedged cash flows occur, then is basis-adjusted or reclassified as normal (IFRS 9 6.5.12) | Amount stays in AOCI until the forecast transaction affects earnings (ASC 815-30-40) |
| **Cash flow hedge: forecast no longer expected** | Amount reclassified to profit or loss **immediately** | Reclassified immediately when it is probable that the forecast will not occur by the end of the originally specified period or within an additional two-month period. Extenuating circumstances beyond the entity's control can justify a longer period. |
| **Cash flow hedge: loss not expected to be recovered** | Reclassify immediately the portion of a loss that will not be recovered in one or more future periods (IFRS 9 6.5.11(d)(iii)) | Not a separate rule. Other GAAP, such as impairment, may apply. |
| **Net investment hedge** | Cumulative effective amount stays in the foreign currency translation reserve until disposal of the foreign operation (IFRS 9 6.5.14) | Cumulative amount stays in the cumulative translation adjustment until sale or substantially complete liquidation |
| **Hedging instrument still outstanding** | Measured at fair value through profit or loss from the discontinuation date | Same |

#### Partial Discontinuation

Discontinuation can apply to a relationship in its entirety or only to a part, in which case hedge accounting continues for the remainder (IFRS 9 6.5.7). Examples include:

- A portion of the hedged volume no longer expected to occur.
- A portion of the derivative terminated or sold.
- Rebalancing that reduces the quantity of the instrument or of the hedged item.

For a cash flow hedge, the part of the reserve relating to the discontinued portion follows the rule for the forecast: it remains if the cash flows are still expected, and is reclassified immediately if they are not.

#### Redesignation

After discontinuation, an entity may designate a new relationship using the same instrument, if the criteria are met at the new designation date. Points to consider:

- The new relationship begins prospectively. A derivative with a significant non-zero fair value at redesignation produces ineffectiveness, and under US GAAP may impair eligibility for the shortcut method.
- Amounts remaining from the earlier relationship (the reserve, AOCI, or a basis adjustment) continue to follow the discontinuation rules.
- Frequent de-designation and redesignation, while permitted under US GAAP, requires a documented risk management rationale to avoid the appearance of earnings management.

#### Decision Workflow

```mermaid
flowchart TD
    A["Reporting date or trigger event"] --> B{"Instrument still outstanding and hedged item still exists?"}
    B -- "No" --> D["Discontinue (all or affected part), prospectively"]
    B -- "Yes" --> C{"Qualifying criteria still met?"}
    C -- "Yes" --> K["Continue; measure and record ineffectiveness"]
    C -- "No" --> E{"Framework"}
    E -- "IFRS 9" --> F{"Only the hedge ratio criterion fails and objective unchanged?"}
    F -- "Yes" --> G["Recognize ineffectiveness, then rebalance and update documentation"]
    F -- "No" --> D
    E -- "US GAAP" --> H["De-designate; optionally redesignate at new notional or terms"]
    G --> K
    H --> D
    D --> I{"Hedge type"}
    I -- "Fair value" --> J1["Stop adjusting hedged item; amortize basis adjustment (recalculated EIR)"]
    I -- "Cash flow" --> L{"Forecast still expected (IFRS) / not probable of not occurring (US GAAP)?"}
    L -- "Yes" --> M["Hold in reserve or AOCI until hedged cash flows occur"]
    L -- "No" --> N["Reclassify to profit or loss immediately"]
    I -- "Net investment" --> O["Hold in translation reserve until disposal"]
```

### Worked Examples

**Example 1: Minimum-Variance Hedge Ratio by Regression**

**Facts**

- An entity forecasts purchases of an industrial metal using a supplier's pricing index. It hedges with exchange-traded futures on a related reference metal, so the two prices move together imperfectly (basis risk).
- Management collects 26 weekly observations of price changes ($ per tonne) for the index (hedged item) and the futures (hedging instrument), and regresses the hedged item's changes on the futures' changes.

**Output**

| Statistic | Result |
| --- | --- |
| Slope $\beta$ (hedged item on futures) | 0.7614 |
| Correlation $\rho$ | 0.8978 |
| $R^2$ | 0.8061 |
| Minimum-variance hedge ratio $h^*$ | 0.76 (cross-check: $\rho\,\sigma_{HD}/\sigma_{HI}=0.7614$) |

| Ratio used | Variance reduction versus unhedged |
| --- | --- |
| 0.00 (unhedged) | 0.00% |
| 0.76 (minimum variance) | 80.61% |
| 0.82 | 80.13% |
| 1.00 (matched quantities) | 72.69% |

**Interpretation.** A ratio of 1.00 is well above the estimated optimal ratio and reduces risk less than 0.76. The relationship between variance reduction and the ratio is flat near the optimum (0.76 and 0.82 differ by under one percentage point), so a rounded policy ratio such as 0.80 is defensible. The documentation should record the estimate, its observation window, and the re-estimation policy. The estimate has sampling error, so small changes between re-estimations should not by themselves trigger rebalancing.

**Example 2: Rebalancing a Cash Flow Hedge**

**Facts**

- The entity designates futures on **5,000 tonnes** (ratio 1.00) against forecast purchases of 5,000 tonnes. The forecast purchases remain highly probable.
- A re-estimate supports a hedge ratio of **0.76**, so the 1.00 ratio no longer meets the ratio requirement while the risk management objective is unchanged.
- Since designation, the futures have gained **$250 per tonne**, and the hypothetical derivative for the hedged purchases has gained **$190 per tonne** (0.76 × $250).

**Calculations before rebalancing**

| Item | Calculation | Amount ($) |
| --- | --- | --- |
| Cumulative gain on the futures | 5,000 × 250 | 1,250,000 |
| Cumulative change in the hypothetical derivative | 5,000 × 190 | 950,000 |
| Amount in OCI (lower of the two) |  | 950,000 |
| Ineffectiveness in profit or loss (over-hedge) | 1,250,000 − 950,000 | 300,000 |

**Entry immediately before rebalancing**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Futures contract asset | 1,250,000 |  |
| OCI: cash flow hedge reserve |  | 950,000 |
| Gain on derivative (ineffectiveness) |  | 300,000 |

**Rebalancing.** The entity reduces the designated futures to **3,800 tonnes** (0.76 × 5,000). The 1,200 tonnes of futures leave the relationship. Because the lower-of test already put the gain on the excess into profit or loss, no reserve amount relates to the removed volume. From the rebalancing date, the 1,200 tonnes are measured at fair value through profit or loss if still outstanding. The documentation is updated with the new ratio, the reason, and the ineffectiveness recognized.

**Output**

| Measure | Before rebalancing | After rebalancing |
| --- | --- | --- |
| Designated futures | 5,000 tonnes | 3,800 tonnes |
| Expected offset on the same price moves | 1,250,000 vs. 950,000 | 950,000 vs. 950,000 |
| Reserve balance | 950,000 | 950,000 (continues) |

**Example 3: Discontinuation of a Fair Value Hedge and Amortization of the Basis Adjustment**

**Facts**

- An entity issued $10,000,000 of 5.00\% annual-coupon notes with 5 years to maturity and hedged benchmark interest rate risk with a receive-fixed swap. After one year, the notes carry a cumulative basis adjustment of **$412,000** (carrying amount $10,412,000), and the swap has a fair value of $400,000.
- At that date the swap is terminated and settled in cash at fair value. Hedge accounting is discontinued. Four years remain on the notes.
- The basis adjustment is amortized using an effective interest rate recalculated so that the present value of the remaining cash flows equals the $10,412,000 carrying amount.

**Entry on termination of the swap**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Cash | 400,000 |  |
| Swap derivative asset |  | 400,000 |

**Calculation.** The recalculated effective interest rate $r'$ solves:

$$10{,}412{,}000=\sum_{t=1}^{4}\frac{500{,}000}{(1+r')^{t}}+\frac{10{,}000{,}000}{(1+r')^{4}}$$

which gives $r'\approx 3.8685\%$.

**Output: Amortization Schedule**

| Year | Coupon paid ($) | Interest expense ($) | Basis adjustment amortized ($) | Closing carrying amount ($) |
| --- | --- | --- | --- | --- |
| 1 | 500,000 | 402,788 | 97,212 | 10,314,788 |
| 2 | 500,000 | 399,027 | 100,973 | 10,213,815 |
| 3 | 500,000 | 395,121 | 104,879 | 10,108,936 |
| 4 | 500,000 | 391,064 | 108,936 | 10,000,000 |
| Total |  |  | 412,000 |  |

**Year 1 entry after discontinuation**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Interest expense | 402,788 |  |
| Notes payable (amortization of basis adjustment) | 97,212 |  |
| Cash (coupon) |  | 500,000 |

The interest expense is lower than the coupon because the liability is carried above face value. The full $412,000 is amortized by maturity, so the carrying amount returns to $10,000,000.

**Example 4: Discontinuation of a Cash Flow Hedge When the Forecast Fails**

**Facts**

- An entity hedges forecast sales of €10,000,000 expected on **30 September** with forward contracts. The cumulative gain in the cash flow hedge reserve (AOCI) is **$600,000**.
- Three scenarios are considered. Tax is ignored.

| Scenario | IFRS 9 | US GAAP |
| --- | --- | --- |
| **A.** The sale occurs on 20 October, still expected throughout | The hedge continues or the reserve stays until the sale occurs. The $600,000 is then reclassified to profit or loss as the sale is recognized. | AOCI stays until the sale occurs, within the original period plus two months (to 30 November), then is reclassified into revenue |
| **B.** On 15 August the sale is cancelled and no longer expected | Reclassify $600,000 to profit or loss **immediately** on 15 August | Probable that the forecast will not occur: reclassify $600,000 **immediately** on 15 August |
| **C.** On 15 August the sale is delayed to the following February, but still expected | Hedge accounting is discontinued because the hedge criteria are no longer met. The $600,000 stays in the reserve until the February sale occurs, provided the sale is still expected. | The sale will not occur by 30 November (original period plus two months). Reclassify $600,000 **immediately** once that is probable, unless extenuating circumstances apply. |

**Entry in scenario B (IFRS 9 and US GAAP)**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| OCI / AOCI: cash flow hedge reserve | 600,000 |  |
| Profit or loss (reclassification adjustment; line item per policy) |  | 600,000 |

**Output**

Scenario C illustrates the main difference between the frameworks. IFRS 9 keeps the amount in the reserve as long as the forecast is still expected. US GAAP reclassifies it once the forecast is probable not to occur within the original period plus two months. From the discontinuation date, subsequent fair value changes on the forwards go to profit or loss under both frameworks.

### Practical Example: Ratio Estimation and Basis Adjustment Schedule in Python

The following snippet reproduces the calculations in Examples 1 and 3. The synthetic data, the thresholds, and the output are illustrative, and the output depends on the data and the random seed.

```python
import numpy as np, pandas as pd
from scipy import stats, optimize

# ---- Part 1: minimum-variance hedge ratio via regression (USD per tonne weekly changes)
rng = np.random.default_rng(11)
n = 26
d_fut = rng.normal(0, 30, n)
d_item = 0.82*d_fut + rng.normal(0, 12, n)

res = stats.linregress(d_fut, d_item)       # hedged item regressed on hedging instrument
rho = np.corrcoef(d_item, d_fut)[0,1]
h_star = rho*d_item.std(ddof=1)/d_fut.std(ddof=1)
print("beta (item on futures):", round(res.slope,4), " h* check:", round(h_star,4))
print("R2:", round(res.rvalue**2,4), " rho:", round(rho,4))

def var_reduction(h):
    hedged = d_item - h*d_fut
    return 1 - hedged.var(ddof=1)/d_item.var(ddof=1)
for h in (0.0, 0.82, round(res.slope,2), 1.00):
    print("h =", h, " variance reduction:", round(var_reduction(h),4))

# ---- Part 2: amortization of fair value hedge basis adjustment after discontinuation
carry = 10_412_000; face = 10_000_000; cpn = 500_000; n_years = 4
f = lambda r: sum(cpn/(1+r)**t for t in range(1,n_years+1)) + face/(1+r)**n_years - carry
r = optimize.brentq(f, 0.0001, 0.2)
print("\nrecalculated EIR:", round(r*100,4), "%")
rows=[]
cc = carry
for y in range(1, n_years+1):
    interest = cc*r
    amort = cpn - interest       # reduction of liability carrying amount
    cc = cc - amort
    rows.append((y, round(cpn), round(interest), round(amort), round(cc)))
print(pd.DataFrame(rows, columns=["year","coupon_paid","interest_expense","basis_adj_amortized","closing_carrying"]).to_string(index=False))
print("total amortized:", sum(x[3] for x in rows))
```

**Output**



```
beta (item on futures): 0.7614  h* check: 0.7614
R2: 0.8061  rho: 0.8978
h = 0.0  variance reduction: 0.0
h = 0.82  variance reduction: 0.8013
h = 0.76  variance reduction: 0.8061
h = 1.0  variance reduction: 0.7269

recalculated EIR: 3.8685 %
 year  coupon_paid  interest_expense  basis_adj_amortized  closing_carrying
    1       500000            402788                97212          10314788
    2       500000            399027               100973          10213815
    3       500000            395121               104879          10108936
    4       500000            391064               108936          10000000
total amortized: 412000
```

### Disclosure Requirements

**IFRS 7 (paragraphs 21A–24G)** requires, among other items:

- The entity's risk management strategy and how it determines the economic relationship and the hedge ratio.
- The sources of hedge ineffectiveness that are expected to affect the relationship over its term (IFRS 7 paragraph 23F), including changes in the hedge ratio.
- The nominal amount, carrying amount, and line item of hedging instruments, and the timing profile of nominal amounts.
- The ineffectiveness recognized in profit or loss and the line item in which it appears.
- The balance in the cash flow hedge reserve and cost of hedging reserve, separately for continuing hedges and for hedges for which hedge accounting is no longer applied.
- A reconciliation of equity components, including amounts reclassified because the hedged future cash flows are no longer expected to occur, and amounts transferred as basis adjustments.
- For fair value hedges, the accumulated hedge adjustment in the carrying amount of hedged items, including adjustments remaining for items no longer adjusted.

**US GAAP (ASC 815-10-50)** requires, among other items:

- A description of derivative objectives and strategies, and the location and amounts of gains and losses by income statement line.
- For fair value hedges, the carrying amount of hedged items and the cumulative fair value hedging adjustments, including those relating to discontinued hedges.
- For cash flow hedges, the amounts recognized in OCI and reclassified into earnings, the amount expected to be reclassified in the next 12 months, and the maximum period over which cash flows are hedged.
- The reasons for reclassifying amounts when forecast transactions are probable not to occur.

### Forensic Accounting Perspective

Hedge ratio, rebalancing, and discontinuation decisions determine when deferred gains and losses and basis adjustments reach profit or loss. Each decision rests on management's documentation and judgment, and each can be steered toward an earnings objective while staying within the wording of the standards. Late or inconsistent hedge records, selective de-designation, and unreclassified balances are recurring features in restatements of hedge accounting. Regulatory findings on SFAS 133 hedge accounting at Fannie Mae from 2004 onward remain a frequently cited reference case.

#### Common Schemes and Red Flags

| Scheme | Description | Red flags | Forensic procedures |
| --- | --- | --- | --- |
| **Intentional imbalance** | Setting the ratio to create or avoid recognized ineffectiveness: under-hedging to keep a cash flow hedge's ineffectiveness at zero, or over-hedging to recognize a gain in profit or loss | Designated ratio unrelated to the exposure or the risk analysis; ratios that change when results are favorable | Compare the documented ratio with the quantities traded and with the exposure. Back-test the ratio with regression. |
| **Documented ratio differs from actual quantities** | The memo states one ratio while the trade quantities imply another | Memo notional does not agree to trade tickets or exposure schedules | Reconcile the memo, the treasury system, and the ledger for each relationship |
| **Rebalancing used to disguise discontinuation** | Calling a change of objective or an unsupported volume change a "rebalancing" so that reserve balances are not reclassified | No change in the risk analysis; rebalancing after market moves; ratios that move without evidence | Test the stated reason against the market and exposure data. Check that ineffectiveness was recognized first. |
| **Skipped ineffectiveness before rebalancing** | Adjusting the ratio without recognizing ineffectiveness determined under the old ratio | No profit or loss entry around the rebalancing date | Recompute ineffectiveness at each rebalancing date |
| **Delayed discontinuation** | Continuing hedge accounting after the instrument terminated, the forecast was cancelled, or criteria failed | Reserve balances for hedges with no outstanding instrument; forecasts repeatedly rolled forward | Trace each reserve balance to a live instrument and a supported forecast. Compare forecast and actual volumes. |
| **Retaining losses in the reserve** | Asserting that a failed forecast "is still expected" to avoid reclassifying a loss | Forecast dates repeatedly extended; no operational support | Examine orders, capacity, and contracts. Apply the original period plus two-month test (US GAAP). |
| **Gain harvesting through de-designation** | De-designating hedges with accumulated gains and recycling them in weak quarters, or redesignating off-market derivatives | Terminations or de-designations clustered near period ends or around target shortfalls | Analyze designation history against earnings and covenant dates |
| **Rollover and replacement abuse** | Treating undocumented replacements as continuation of the same relationship to defer losses | Chains of short-dated hedges without a documented rollover strategy; replacement terms differing from the original | Compare the documented objective with the trade history. Test each replacement for consistency. |
| **Basis adjustment amortization manipulation** | Failing to start amortization after discontinuation, or using a rate other than the recalculated effective rate | Basis adjustment balances that do not change; interest expense inconsistent with the carrying amount and rate | Recompute the effective interest rate and the schedule from the discontinuation date |
| **Novation misuse** | Using a novation or restructuring to avoid discontinuation when terms changed beyond the counterparty | Novation accompanied by changed notional, rate, or maturity | Compare pre- and post-novation terms with the conditions in the standard |
| **Disclosure gaps** | Omitting sources of ineffectiveness, ratio changes, or reserve balances for discontinued hedges | Disclosures that do not reconcile to ledgers | Tie disclosures to workpapers and balances |

#### Forensic Analytical Tests

1. **Ratio reconciliation.** For every relationship, reconcile the documented ratio, the traded quantities, and the exposure schedule at each reporting date.
2. **Independent ratio estimation.** Re-estimate the minimum-variance ratio with market data over several windows. Test how far the designated ratio differs from the estimate, and whether changes follow market results.
3. **Rebalancing log review.** For each rebalancing, confirm the trigger, the old and new ratios, the ineffectiveness recognized immediately before the adjustment, and the documentation update.
4. **Reserve and basis adjustment roll-forward.** Opening balance + amounts recognized − reclassifications − basis adjustments − amortization = closing balance. Tie to the disclosed components.
5. **Instrument-to-hedge mapping.** List every live derivative designated in a hedge, and every hedge relationship with an expired, terminated, or sold instrument.
6. **Forecast accuracy back-test.** Compare designated forecasts to actual transactions, volumes, and timing. Examine repeated extensions.
7. **Designation history analytics.** Tabulate designations, de-designations, redesignations, and terminations by date, and test their correlation with earnings targets and covenants.
8. **Amortization reperformance.** Recompute the recalculated effective interest rate and amortization for each discontinued fair value hedge.
9. **Rollover and novation trace.** Compare each replacement or novation with the documented risk management objective and the contractual terms.
10. **Counterparty confirmation.** Confirm notional, terms, termination dates, and valuations directly with counterparties.

### Common Pitfalls

- Designating a ratio because it produces a preferred accounting result, instead of the quantities actually used.
- Regressing in the wrong direction and treating the negative of the resulting slope as the minimum-variance ratio.
- Re-estimating the ratio frequently without a policy on sampling error, producing unnecessary rebalancing.
- Adjusting the ratio without first recognizing ineffectiveness measured under the old ratio.
- Describing a change of risk management objective as rebalancing.
- Treating the voluntary removal of a hedge designation as available under IFRS 9.
- Continuing to apply hedge accounting after the hedging instrument has expired or been terminated.
- Leaving losses in the reserve when the forecast is no longer expected (IFRS 9) or probable not to occur within the original period plus two months (US GAAP).
- Not starting amortization of a fair value hedge basis adjustment when hedge accounting ends, or amortizing it with the original effective interest rate.
- Treating undocumented replacements of hedging instruments as a continuation of the relationship.
- Failing to update documentation of the hedge ratio and sources of ineffectiveness when rebalancing.
- Overlooking that a derivative redesignated with a large non-zero fair value introduces ineffectiveness and may disqualify shortcut treatment.

**Key Points**

- The hedge ratio is the relative weighting of the hedging instrument and the hedged item. IFRS 9 requires it to reflect the quantities actually hedged and used, without an intentional imbalance.
- The minimum-variance ratio is the slope from regressing the hedged item's changes on the hedging instrument's changes. At that ratio, variance reduction equals $R^2$.
- Rebalancing (IFRS 9) adjusts the designated quantities when the ratio criterion fails and the objective is unchanged. It is a continuation of the relationship, with ineffectiveness recognized immediately before the adjustment.
- Discontinuation under IFRS 9 occurs only when the qualifying criteria cease to be met (including instrument expiry, sale, or termination). Voluntary de-designation is not allowed. US GAAP permits voluntary de-designation.
- Replacement or rollover within the documented objective, central counterparty novations, and (in US GAAP) novations under ASU 2016-05 do not by themselves trigger discontinuation.
- On discontinuation, fair value hedge basis adjustments are amortized (recalculated effective interest rate under IFRS 9). Cash flow hedge amounts stay in the reserve or AOCI if the forecast is still expected or probable, and are reclassified immediately if not.
- Forensic work concentrates on the match between documented and actual ratios, the timing and support for rebalancing and discontinuation, and reserve and basis adjustment roll-forwards.

**Conclusion**

The hedge ratio sets how closely the hedging instrument tracks the hedged item. Rebalancing keeps an IFRS 9 relationship aligned when the market relationship moves, and discontinuation ends hedge accounting when the relationship no longer qualifies. The outcomes determine when ineffectiveness, deferred reserve balances, and basis adjustments reach earnings. For forensic accountants, each of these is a place where the timing of profit or loss recognition depends on management's records and judgment. Reconciling documented ratios to traded quantities, re-estimating ratios independently, tracing every reserve and basis adjustment balance to a live relationship, and testing forecast support are the primary detection tools.

**Related Topics**

- Hedge Documentation and Effectiveness Assessment
- Fair Value Hedges
- Cash Flow Hedges and Reclassification from Other Comprehensive Income
- Net Investment Hedges
- Hypothetical Derivative Method
- Minimum-Variance Hedging and Regression Analysis
- Basis Adjustment Amortization and Effective Interest Rate Recalculation
- Novation and Replacement of Hedging Instruments
- Interest Rate Benchmark Reform and Hedge Accounting
- Dynamic Risk Management and Macro Hedging
- Earnings Management Through Hedge Accounting
- Restatements Arising from Hedge Accounting Errors
- Forensic Data Analytics for Derivative Portfolios