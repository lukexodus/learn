## Cumulative Translation Adjustment and Recycling

The **cumulative translation adjustment (CTA)** is the component of accumulated other comprehensive income (AOCI) that accumulates the exchange differences arising when a foreign operation's functional-currency financial statements are translated into the reporting currency using the **current rate method**. **Recycling** (also called *reclassification* or *release*) is the transfer of the accumulated CTA balance out of AOCI and into net income when the underlying foreign investment is sold, or completely or substantially completely liquidated. Some other qualifying events also trigger it. This reference covers US GAAP (ASC 830, with related ASC 810, 805, 323, 740, 815 and 220 guidance), the IFRS equivalent (IAS 21), and forensic risks.

### Overview and Definitions

| Term | Definition |
| --- | --- |
| **Functional currency** | The currency of the primary economic environment in which an entity operates, generally the one in which it generates and spends cash. |
| **Reporting (presentation) currency** | The currency in which consolidated financial statements are presented. |
| **Current rate method** | Translation approach in which assets and liabilities are converted at the closing rate, equity at historical rates, and revenues and expenses at transaction-date or weighted-average rates. |
| **Translation adjustment** | The balancing exchange difference produced by translating at several different rates. It is not a realized gain or loss. |
| **CTA** | The running total of translation adjustments in equity (AOCI). Called *foreign currency translation reserve* (FCTR) under IFRS. |
| **Recycling / reclassification adjustment** | Moving amounts previously recognized in OCI into profit or loss. |
| **Foreign entity** | An operation (subsidiary, division, branch, joint venture, or equity-method investee) whose financial statements are prepared in a currency other than the reporting currency of the reporting entity. |
| **Net investment** | The reporting entity's economic exposure in a foreign entity, which is its share of the entity's net assets. |

### Conceptual Origin of the CTA

Under the current rate method, a foreign operation's net assets are converted at the closing rate, but equity contributions and earnings enter equity at the historical or average rates in force when they arose. Because the closing rate differs from those earlier rates, the translated balance sheet does not balance without a plug. That plug is the translation adjustment. It reflects the change in value, measured in the reporting currency, of the parent's net investment, which is the net assets exposed to exchange movements.

The adjustment is held in equity rather than net income for three reasons:

- **No cash flow effect.** The adjustment arises from restating amounts, not from converting currency or settling a claim.
- **Reporting-currency perspective.** For a self-contained foreign operation, the operating results are economically denominated in the local currency. Showing the exchange effect in earnings would distort the operating performance of the entity.
- **Deferral until realization.** The accumulated amount is realized, from an accounting perspective, only when the investment is substantially disposed of, which is when recycling occurs.

### Authoritative Framework

**US GAAP**

- ASC 830-30 covers translation of financial statements. Subtopics 45 (presentation) and 40 (derecognition) are the CTA rules.
- ASC 830-20-35-3 sends gains and losses on net investment hedges and on certain intra-entity long-term-investment balances to CTA.
- ASC 810-10-40 and 810-10-45 cover deconsolidation and changes in ownership interest, including AOCI reattribution to noncontrolling interests.
- ASC 805-10-25-10 covers business combinations achieved in stages.
- ASC 323 governs equity-method investees.
- ASC 740-30-25 and ASC 740-20-45 cover income taxes on outside basis differences and the allocation of tax to OCI.
- ASC 815-35 covers net investment hedges.
- ASC 220-10-45 covers reclassification adjustment presentation and disclosure.

**IFRS**

- IAS 21.39 and IAS 21.41 cover translation and the reserve. IAS 21.48 to 48D cover reclassification on disposal.
- IAS 21.32 covers monetary items that form part of a net investment.
- IFRIC 16 and IFRS 9 6.5.13 to 6.5.14 cover net investment hedges.
- IFRS 1.D13 gives a first-time-adopter exemption.

Paragraph numbering is revised over time, so verify references against the current Codification and IFRS standards.

### Mechanics: Computing the Period Translation Adjustment

Let $S$ be the exchange rate in reporting currency per unit of functional currency. $S_{0}$ is the opening rate, $S_{1}$ the closing rate, $\bar{S}$ the average rate for the period, and $S_{d}$ the rate at the date of a dividend. $\text{NA}_{0}$ is opening net assets, $\text{NI}$ is net income, and $\text{Div}$ is dividends, all in functional currency.

The translation adjustment for a period equals closing translated net assets minus the amount obtained by rolling forward opening translated net assets with historical-rate flows:

$$\Delta\text{CTA} = \text{NA}_{1}\,S_{1} - \left(\text{NA}_{0}\,S_{0} + \text{NI}\,\bar{S} - \text{Div}\,S_{d}\right)$$

Since $\text{NA}_{1} = \text{NA}_{0} + \text{NI} - \text{Div}$ when there are no other equity movements, this simplifies to an independent proof formula:

$$\Delta\text{CTA} = \text{NA}_{0}\,(S_{1}-S_{0}) + \text{NI}\,(S_{1}-\bar{S}) - \text{Div}\,(S_{1}-S_{d})$$

Capital contributions during the period at rate $S_{c}$ add a term $\text{Contribution}\,(S_{1}-S_{c})$.

**Directional rules** for a foreign operation with positive net assets:

| Functional currency movement | Effect on translated net assets | CTA movement |
| --- | --- | --- |
| Functional currency **strengthens** against the reporting currency ($S_{1} > S_{0}$) | Increase | Credit (translation gain in OCI) |
| Functional currency **weakens** against the reporting currency ($S_{1} < S_{0}$) | Decrease | Debit (translation loss in OCI) |

The exposure is the **net asset position**, which differs from the net monetary position that drives gains and losses under remeasurement.

### Components Within the CTA Balance

The consolidated CTA balance is not a single number. It aggregates several streams, and each matters at recycling:

| Component | Origin | Treatment |
| --- | --- | --- |
| **Translation of net assets** | Current-rate translation of the subsidiary's statements | Core component, accumulated in AOCI |
| **Goodwill and fair value adjustments** | Acquisition accounting adjustments treated as assets and liabilities of the foreign entity and translated at the closing rate | Included in CTA, so it recycles with the investment |
| **Net investment hedge results** | Gains and losses on designated derivative or nonderivative hedging instruments (for example, foreign-currency debt) | Reported in CTA (offsetting the translation component) |
| **Intra-entity long-term-investment balances** | Foreign exchange gains and losses on intra-entity balances whose settlement is neither planned nor anticipated in the foreseeable future | Reported in CTA |
| **Income tax effects** | Deferred taxes on the outside basis difference, when recorded | Allocated to OCI and recycled with the related CTA |
| **Noncontrolling interest (NCI) share** | Portion of the translation adjustment attributable to minority holders | Reported in NCI's AOCI, not the parent's |
| **Equity-method investee share** | Investor's share of the investee's translation adjustments | Included in the investor's CTA |

**Key Points**

- The recycled amount is the total accumulated amount attributable to the foreign entity being disposed of, including hedge, goodwill, and intra-entity components.
- Tracking CTA by legal entity and by currency is required to support a reclassification amount.

### Worked Example: Building the CTA Rollforward

A US parent (reporting currency USD) establishes a wholly owned foreign subsidiary whose functional currency is the euro (EUR). The subsidiary is translated using the current rate method. All rates are USD per EUR. The case is simplified (no goodwill, no deferred taxes) for teaching.

**Facts**

| Item | Year 1 | Year 2 | Year 3 |
| --- | --- | --- | --- |
| Opening rate ($S_{0}$) | 1.10 | 1.15 | 1.02 |
| Average rate ($\bar{S}$) | 1.12 | 1.08 | 1.03 |
| Closing rate ($S_{1}$) | 1.15 | 1.02 | 1.05 |
| Net income (EUR) | 200,000 | 150,000 | 100,000 |
| Dividends (EUR), declared at 1.06 | 0 | 50,000 | 0 |

On January 1, Year 1, the subsidiary was capitalized with EUR 1,000,000 of net assets at 1.10, giving USD 1,100,000 of contributed capital.

**Year 1 computation**

Closing net assets: EUR 1,200,000 at 1.15 = USD 1,380,000.

Roll-forward: 1,100,000 + (200,000 × 1.12 = 224,000) = USD 1,324,000.

$$\Delta\text{CTA}_{1} = 1{,}380{,}000 - 1{,}324{,}000 = +56{,}000$$

Proof: $1{,}000{,}000(0.05) + 200{,}000(0.03) = 50{,}000 + 6{,}000 = 56{,}000$.

**Year 2 computation**

Closing net assets: EUR 1,300,000 at 1.02 = USD 1,326,000.

Roll-forward: 1,380,000 + (150,000 × 1.08 = 162,000) − (50,000 × 1.06 = 53,000) = USD 1,489,000.

$$\Delta\text{CTA}_{2} = 1{,}326{,}000 - 1{,}489{,}000 = -163{,}000$$

Proof: $1{,}200{,}000(-0.13) + 150{,}000(-0.06) - 50{,}000(-0.04) = -156{,}000 - 9{,}000 + 2{,}000 = -163{,}000$.

**Year 3 computation**

Closing net assets: EUR 1,400,000 at 1.05 = USD 1,470,000.

Roll-forward: 1,326,000 + (100,000 × 1.03 = 103,000) = USD 1,429,000.

$$\Delta\text{CTA}_{3} = 1{,}470{,}000 - 1{,}429{,}000 = +41{,}000$$

Proof: $1{,}300{,}000(0.03) + 100{,}000(0.02) = 39{,}000 + 2{,}000 = 41{,}000$.

**Output** (CTA rollforward, USD)

|  | Year 1 | Year 2 | Year 3 |
| --- | --- | --- | --- |
| Opening CTA | 0 | 56,000 | (107,000) |
| Translation adjustment for the year | 56,000 | (163,000) | 41,000 |
| **Closing CTA (cumulative)** | **56,000** | **(107,000)** | **(66,000)** |

**Output** (consolidation equity composition at end of Year 3, USD)

| Equity component | USD |
| --- | --- |
| Contributed capital (historical rate) | 1,100,000 |
| Retained earnings (224,000 + 109,000 + 103,000) | 436,000 |
| CTA (debit balance) | (66,000) |
| **Total equity = EUR 1,400,000 × 1.05** | **1,470,000** |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Cumulative CTA at Year-End (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#f7f7f7" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Cumulative CTA at Year-End, USD thousands (svg_diagram)</text>
<line x1="60" y1="150" x2="600" y2="150" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="280" stroke="#444444" stroke-width="1" />
<rect x="120" y="94" width="90" height="56" fill="#2f855a" />
<rect x="270" y="150" width="90" height="107" fill="#c53030" />
<rect x="420" y="150" width="90" height="66" fill="#c53030" />
<text x="165" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">+56</text>
<text x="315" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">(107)</text>
<text x="465" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">(66)</text>
<text x="165" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Year 1</text>
<text x="315" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Year 2</text>
<text x="465" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Year 3</text>
<text x="52" y="154" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">0</text>
<text x="320" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Euro strengthened in Year 1, weakened in Year 2, partly recovered in Year 3</text>
</svg>

**Conclusion**

At the end of Year 3, the CTA has a debit balance of USD 66,000. This is an unrealized accumulated translation loss held in AOCI, and it remains there until a recycling event occurs.

### Recycling Triggers

#### US GAAP event-by-event treatment

| Event | CTA recycled to net income? | Notes |
| --- | --- | --- |
| **Sale of an entire investment in a foreign entity** | Yes, in full | Recognized as part of the gain or loss on sale |
| **Complete or substantially complete liquidation** of a foreign entity | Yes, in full | Judgment is needed on "substantially complete" |
| **Loss of a controlling financial interest** in a foreign subsidiary (sale, deconsolidation), even if a minority interest is retained | Yes, in full (the parent's share) | The retained interest is remeasured to fair value and included in the gain or loss |
| **Sale of part of an ownership interest** with control retained | No | Proportionate share of CTA is reattributed to NCI through equity |
| **Partial sale of an equity-method investment** in a foreign entity | Yes, pro rata | Proportion of the CTA related to the portion sold |
| **Step acquisition** (previously held equity-method or other interest becomes a controlling interest) | Yes, in full | Previously held interest remeasured to fair value; CTA included in the acquisition-date gain or loss |
| **Sale of a subsidiary or group of assets within a foreign entity** | Only if the sale results in complete or substantially complete liquidation of the foreign entity in which they resided | Otherwise the CTA remains in AOCI |
| **Partial liquidation or return of capital** | Pro rata, based on practice [Unverified: confirm current guidance for the facts] | Distinguish from dividends of earnings |
| **Dividends from retained earnings** | No | Repatriation of earnings is not disposal |
| **Transfers within the consolidated group** | No | Not a sale of the investment to a third party |
| **Impairment of the investment (without disposal)** | No | CTA considered in assessing impairment but not released [Inference: confirm the facts] |
| **Change in functional currency** | No | CTA to date is retained and frozen |
| **Hyperinflation designation** | No | Pre-existing CTA is frozen and recycled only at disposal |

#### Decision logic

```mermaid
flowchart TD
    A["Event affecting a foreign entity"] --> B{"Is the event a sale, loss of control, or liquidation?"}
    B -- "No: dividend, impairment, intra-group transfer" --> Z["No recycling: CTA stays in AOCI"]
    B -- "Yes" --> C{"What is being disposed of?"}
    C -- "Investment in foreign entity: consolidated" --> D{"Is control lost?"}
    D -- "Yes" --> E["Release full CTA of parent into net income; remeasure retained interest at fair value"]
    D -- "No: control retained" --> F["No P&L release; reattribute proportionate CTA to NCI in equity"]
    C -- "Equity-method investment in foreign entity" --> G["Release pro rata CTA for portion sold"]
    C -- "Subsidiary or asset group within a foreign entity" --> H{"Complete or substantially complete liquidation of the foreign entity?"}
    H -- "Yes" --> I["Release CTA of the foreign entity"]
    H -- "No" --> Z
    C -- "Control obtained over former equity investee" --> J["Release CTA in acquisition-date remeasurement gain or loss"]
```

### Recycling Mechanics and Journal Entries

All scenarios use the end of Year 3 position from the worked example: net assets EUR 1,400,000 translated at 1.05 = USD 1,470,000; contributed capital USD 1,100,000; retained earnings USD 436,000; CTA debit USD 66,000.

#### Scenario A: Sale of 100% of the subsidiary

The subsidiary is sold for EUR 1,500,000 at 1.05, which is USD 1,575,000.

| Step | Entry |
| --- | --- |
| Record the sale | Dr Cash 1,575,000; Cr Net assets of subsidiary (derecognized) 1,470,000; Cr Gain on sale (before CTA) 105,000 |
| Recycle CTA | Dr Loss on reclassification of CTA (net income) 66,000; Cr CTA (AOCI) 66,000 |
| **Net gain in income** | **39,000** |

Cross-check: net gain equals proceeds less the historical-rate equity (1,575,000 − (1,100,000 + 436,000) = 39,000). The CTA reclassification effectively converts the net investment's carrying amount from closing-rate value back to historical-rate value.

#### Scenario B: Sale of 40% with control retained (60% retained)

Proceeds are EUR 600,000 at 1.05 = USD 630,000. Because control is retained, the transaction is an equity transaction under ASC 810 (no gain or loss in net income).

| Component | USD |
| --- | --- |
| NCI's share of contributed capital and retained earnings (40% × 1,536,000) | 614,400 |
| NCI's share of CTA (40% × (66,000)) | (26,400) |
| **NCI carrying amount (40% × 1,470,000)** | **588,000** |

| Entry | Debit | Credit |
| --- | --- | --- |
| Cash | 630,000 |  |
| NCI (capital and retained earnings) |  | 614,400 |
| NCI (CTA share) | 26,400 |  |
| Parent CTA (reduced from 66,000 debit to 39,600 debit) |  | 26,400 |
| Additional paid-in capital |  | 15,600 |

Net effect: no amount leaves AOCI for net income. USD 26,400 of CTA moves from the parent's AOCI to NCI, and APIC records the remaining difference. The parent's CTA balance stays at a debit of USD 39,600.

#### Scenario C: Sale of 60% with loss of control (40% retained)

Proceeds for the 60% sold are EUR 900,000 at 1.05 = USD 945,000. The retained 40% has a fair value of EUR 640,000 at 1.05 = USD 672,000 (assumed).

| Computation | USD |
| --- | --- |
| Proceeds | 945,000 |
| Fair value of retained interest | 672,000 |
| Less carrying amount of net assets deconsolidated | (1,470,000) |
| Gain before CTA | 147,000 |
| Less CTA reclassified (debit) | (66,000) |
| **Gain recognized in net income** | **81,000** |

The entire CTA of the former subsidiary is released even though 40% is retained, because control, and with it the consolidated foreign entity, has been lost. The retained interest is recorded at fair value as its new cost basis, and subsequent translation adjustments on an equity-method investee start from zero.

#### Scenario D: Partial sale of an equity-method investment in a foreign entity

An investor holds a 30% equity-method investment in a foreign entity. Its share of the investee's translation adjustments in the investor's CTA is a credit of USD 200,000. The investor sells one quarter of its investment and retains significant influence. A pro rata amount is released:

$$\text{Release} = 25\% \times 200{,}000 = 50{,}000 \text{ (credit, included in gain on sale)}$$

#### Hedge interplay illustration

Suppose the parent designated EUR 400,000 of EUR-denominated borrowings as a net investment hedge from the start of Year 2. The debt is remeasured each period, and effective hedge results are recorded in CTA.

| Year | Movement | Hedge effect in CTA |
| --- | --- | --- |
| Year 2 | Rate falls 1.15 to 1.02; liability decreases | 400,000 × 0.13 = 52,000 credit |
| Year 3 | Rate rises 1.02 to 1.05; liability increases | 400,000 × 0.03 = 12,000 debit |
| **Cumulative hedge result** |  | **40,000 credit** |

Combined CTA = (66,000) + 40,000 = USD (26,000) debit. On a full sale, USD 26,000 is recycled, which is the net of translation and hedge components. The hedge result is released in the same period and the same line item as the CTA it offsets.

### Special Topics

#### Complete or substantially complete liquidation

US GAAP does not provide a quantitative threshold for "substantially complete". Entities evaluate facts such as:

- Whether the remaining operations, assets, and liabilities are insignificant compared with the original investment.
- Whether the entity has ceased the activities that gave rise to the foreign operation.
- Whether remaining cash, receivables, or contingent claims are expected to be settled soon.
- Whether the entity has been, or is being, formally dissolved.

The conclusion is highly judgmental. Practice often looks to 90% or greater reduction as a reference point, but this is a convention and not a rule [Inference]. The conclusion should be documented and applied consistently.

#### Dividends, repatriation, and return of capital

A dividend paid from earnings does not trigger recycling, since the net investment continues. A distribution that is in substance a return of capital or partial liquidation of the foreign entity may require a pro rata release based on the proportion of the investment returned. Classification depends on the legal form, the source of distribution, and management's intent.

#### Impairment and held-for-sale classification

When testing a foreign investment or asset group for impairment, or when measuring a disposal group classified as held for sale, the CTA is included in the carrying amount, so accumulated translation losses can contribute to a loss. For a disposal group held for sale, the CTA remains in AOCI until the disposal occurs. A loss triggered by including CTA in the carrying amount does not, by itself, cause recycling [Inference: confirm for the specific facts and standard version].

#### Functional currency changes and hyperinflation

- If the functional currency of a foreign entity changes, the CTA accumulated to the date of change remains in equity and is not recycled. The translated amounts of nonmonetary assets at the date of change become their new accounting basis.
- If the economy becomes highly inflationary under US GAAP, the entity is remeasured as if the reporting currency were the functional currency. Prior CTA is frozen in AOCI and recycled only upon disposal or liquidation. The prior translation adjustments are not reversed.

#### Net investment hedges and intra-entity long-term balances

- Gains and losses on designated net investment hedges are recorded in CTA to the extent effective, and are recycled when the hedged net investment is sold or liquidated.
- Exchange gains and losses on intra-entity balances of a long-term-investment nature are recorded in CTA. If management later plans to settle such a balance, subsequent gains and losses go to net income. The previously accumulated amounts stay in CTA until the net investment is disposed of.

#### Income taxes

- A deferred tax liability on the outside basis difference, including the CTA effect, is recorded unless the indefinite reversal exception applies (the earnings are considered indefinitely reinvested).
- When tax is recorded on translation adjustments, it is allocated to OCI under intraperiod allocation rules. On recycling, the related tax effect is released with the CTA, and the net-of-tax amount enters income or tax expense according to the allocation rules.
- Changes in management's reinvestment assertions can produce large tax effects at the time of recycling. Behavior can vary by jurisdiction and facts.

#### Presentation, discontinued operations, and disclosure

- The reclassified CTA is part of the gain or loss on sale. If the disposal qualifies as a discontinued operation, the gain or loss, including the CTA reclassification, is presented within discontinued operations.
- Entities disclose the changes in AOCI by component and, for items reclassified out of AOCI, the amount and the affected net income line item (either on the face of the income statement or in the notes).
- Entities disclose an analysis of changes in the CTA for the period, including beginning and ending balances, aggregate translation adjustment, tax effects allocated, and amounts transferred out of CTA into net income.
- Where material, entities describe the nature of disposal transactions that gave rise to recycling and the judgment applied.

### IFRS Perspective

Under IAS 21, exchange differences on translating a foreign operation are recognized in OCI and accumulated in a separate component of equity (the foreign currency translation reserve).

| Topic | US GAAP | IFRS (IAS 21) |
| --- | --- | --- |
| **Name and location** | CTA within AOCI | Foreign currency translation reserve within equity |
| **Disposal of entire foreign operation** | Recycle to net income | Reclassify to profit or loss (IAS 21.48) |
| **Loss of control of a subsidiary** | Release the parent's CTA, remeasure retained interest | Reclassify the cumulative amount, with the retained interest at fair value (IAS 21.48A) |
| **Partial disposal without loss of control** | Reattribute proportionate CTA to NCI, no P&L | Same (IAS 21.48B) |
| **Partial disposal of associate or joint arrangement** | Pro rata release | Pro rata reclassification (IAS 21.48C) |
| **Subsidiary within a foreign entity** | Release only on complete or substantially complete liquidation of the foreign entity | Disposal of the foreign operation triggers release; the result for tiered structures depends on the consolidation method in use (direct or step-by-step) under IFRIC 16 [Inference: practical outcomes vary with structure] |
| **Dividends** | Not a disposal | Not a disposal (IAS 21.49) |
| **Write-down or impairment** | No recycling | No recycling |
| **Step acquisition** | Release in remeasurement gain or loss | Release in remeasurement gain or loss |
| **Net investment hedge reserve** | Part of CTA, released with it | Reclassified in the same manner (IFRS 9 6.5.14) |
| **Transition** | Not applicable | First-time adopters may reset cumulative translation differences to zero (IFRS 1.D13) |
| **Hyperinflation** | Remeasure into reporting currency, with CTA frozen | Restate with a price index, then translate at the closing rate |

### Forensic Accounting Perspective

CTA and its recycling offer management discretion over **when** and **whether** a large accumulated amount reaches earnings. A loss or gain that has been sitting in AOCI for years can be released into a single reporting period.

| Red flag | Why it matters | Forensic test |
| --- | --- | --- |
| Disposals structured to avoid release (for example, selling a subsidiary within a foreign entity instead of the foreign entity) | Keeps a large debit CTA out of earnings, or defers a credit | Review legal-entity chain and transaction documents; evaluate substance |
| Dormant foreign shells kept alive for years | Defers recycling of a large CTA debit | Inspect activity levels, intercompany balances, and liquidation plans |
| Inconsistent conclusions on "substantially complete liquidation" across periods or entities | Discretionary timing of gains and losses | Compare conclusions with documentation and with peers' practice |
| Timing of sale or liquidation near period ends in a pattern favorable to earnings | A release of a credit CTA can offset operating shortfalls | Review disposal timing relative to targets and covenant tests |
| Frequent switching of intra-entity loans between "long-term investment" and "settleable" | Moves exchange gains and losses between OCI and net income | Review loan agreements, repayment history, and management intent |
| CTA rollforward that does not reconcile to AOCI footnote | Possible plug or error | Rebuild the rollforward by entity and by currency using the proof formula |
| Reclassification amount inconsistent with the entity's CTA ledger | Overstated or understated gain or loss on disposal | Trace the released amount to the entity-level CTA schedule |
| Undocumented NCI attribution of CTA on partial sales | Misstated parent equity and earnings | Recompute the NCI share as ownership percentage times CTA |
| Changes in hedge designation or amounts | Alters the CTA recycled and the offset to translation losses | Review hedge documentation and effectiveness testing |
| Tax effects on CTA ignored or reversed without support | Hidden benefits at disposal | Examine indefinite reinvestment assertions and the reversal of related tax balances |
| Reclassification classified outside the line item of the disposal | Obscures the effect on operating results | Compare to the AOCI reclassification disclosures |

**Analytical procedures**

- Recompute each period's translation adjustment using $\text{NA}_{0}(S_{1}-S_{0}) + \text{NI}(S_{1}-\bar{S}) - \text{Div}(S_{1}-S_{d})$ and compare with the booked amount.
- Compare cumulative CTA to the cumulative rate path, to detect values inconsistent with exchange rate history.
- Tie closing and average rates to independent, authoritative sources.
- Check that AOCI by component in the notes equals the sum of entity-level CTA schedules, and that CTA released equals the entity-level balance at the date of disposal.

### Common Errors

- Reporting translation adjustments in net income instead of OCI.
- Recycling CTA on a dividend, an impairment, or an intra-group transfer.
- Releasing CTA on a partial sale with control retained, instead of reattributing it to NCI.
- Releasing only the proportionate CTA after losing control, instead of the entire amount.
- Omitting goodwill and fair value adjustment translation from the CTA of the foreign entity.
- Forgetting net investment hedge results and long-term intra-entity balances in the released amount.
- Computing the NCI share of CTA from the ownership at the sale date rather than the interest actually held while the CTA accumulated.
- Applying the pro rata rule to a consolidated subsidiary or the full-release rule to an equity-method partial sale.
- Releasing CTA of the foreign entity when only a subsidiary within it is sold, without a liquidation analysis.
- Ignoring the tax effect recorded on CTA when it is released.

### Practice Problems

1. **Period adjustment.** A subsidiary has opening net assets of EUR 2,000,000, no income, no dividends, and the rate moves from 0.50 to 0.55. Compute the translation adjustment.

   *Answer:* $2{,}000{,}000 \times 0.05 = 100{,}000$ credit.
2. **Full sale.** A parent sells 100% of a foreign subsidiary. The gain before CTA is USD 80,000 and CTA has a debit balance of USD 30,000. What is the net gain?

   *Answer:* 80,000 − 30,000 = USD 50,000.
3. **Partial sale, control retained.** A parent sells 25% of a wholly owned subsidiary and retains 75%. CTA is a credit of USD 120,000. What is released to net income?

   *Answer:* Nothing. USD 30,000 (25%) is reattributed to NCI, and the parent's CTA is USD 90,000 credit.
4. **Equity-method partial sale.** An investor holds an equity-method foreign investment with CTA credit of USD 60,000, sells one third, and retains significant influence. What is the release?

   *Answer:* USD 20,000 credit, included in the gain or loss on sale.
5. **Conceptual.** Explain why a dividend from a foreign subsidiary does not cause CTA to be recycled.

   *Answer:* A dividend of earnings is a distribution within an ongoing net investment, so the investment is not sold or liquidated. Recycling requires realization through disposal or liquidation.

**Key Points**

- The CTA is the cumulative balancing exchange difference from current rate translation, held in AOCI until the foreign investment is disposed of or liquidated.
- Translation adjustments are driven by the net asset position, and each period's amount can be proven with $\text{NA}_{0}(S_{1}-S_{0}) + \text{NI}(S_{1}-\bar{S}) - \text{Div}(S_{1}-S_{d})$.
- Recycling is triggered by sale, loss of control, complete or substantially complete liquidation, partial sale of an equity-method investment (pro rata), and step acquisitions.
- A partial sale that retains control reattributes CTA to NCI and does not touch net income.
- The recycled amount includes goodwill translation, net investment hedge results, long-term intra-entity balance effects, and related tax effects.
- US GAAP and IFRS are broadly aligned on disposal triggers, but differ for subsidiaries within a foreign entity, and in transition and hyperinflation.
- Forensic risk centers on structuring and timing of disposals, "substantially complete" conclusions, hedge and loan designations, and reconciliation of CTA rollforwards.

**Related Topics**

- Current Rate Method of Translation
- Functional Currency Assessment and Changes
- Net Investment Hedges and Foreign Currency Debt Designation
- Deconsolidation and Loss of Control (ASC 810)
- Business Combinations Achieved in Stages
- Income Taxes on Foreign Operations and Indefinite Reinvestment
- Discontinued Operations Presentation
- Forensic Review of AOCI Reclassifications and Foreign Currency Earnings Management