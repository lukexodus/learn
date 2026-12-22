## Goodwill Accounting and Private Company Alternatives


### Scope and Authority Framework

Goodwill accounting sits at the intersection of business combination accounting, fair value measurement, impairment testing, income taxes, and financial statement fraud risk. This reference covers:

- Initial recognition under ASC 805 and IFRS 3
- The U.S. GAAP default (impairment-only) model under ASC 350-20
- The IFRS model under IAS 36
- The private company accounting alternatives (the goodwill amortization alternative, the triggering-event alternative, and the identifiable-intangibles recognition alternative)
- Forensic techniques for evaluating goodwill
- The status of standard-setting projects as of November 2026

Authoritative guidance changes. Application depends on facts, jurisdiction, entity status, and the current text of the Codification or IFRS Accounting Standards, so verify specifics against the current authoritative source before relying on them.

### Conceptual Foundations of Goodwill

Goodwill is an asset representing the future economic benefits arising from other assets acquired in a business combination that are not individually identified and separately recognized. It is a residual, not a directly measured asset.

**Components of goodwill (conceptual decomposition):**

$$G = C_1 + C_2 + C_3 + C_4 + C_5 + C_6$$

| Component | Description |
| --- | --- |
| $C_1$ | Excess of fair values of acquired net assets over their book values (a measurement artifact, largely captured by step-ups in modern purchase accounting) |
| $C_2$ | Fair value of unrecognized or non-recognizable assets of the acquiree (assembled workforce, going-concern element) |
| $C_3$ | Fair value of going-concern element of the acquiree's existing business |
| $C_4$ | Fair value of synergies expected from combining the acquirer's and acquiree's net assets |
| $C_5$ | Overvaluation of consideration paid (for example, overvalued acquirer shares) |
| $C_6$ | Overpayment or underpayment by the acquirer (winner's curse, errors, or management hubris) |

Components $C_3$ and $C_4$ are generally regarded as "core goodwill" with genuine economic substance. Components $C_5$ and $C_6$ are the ones with the greatest forensic relevance. They are economically value-destroying at inception, but are capitalized as part of goodwill and may persist on the balance sheet until impairment is recognized.

**Key characteristics:**

- Goodwill cannot be sold or separated independently of the business.
- It is not an identifiable asset, so it fails the separability and contractual-legal criteria.
- Internally generated goodwill is never recognized. Only acquired goodwill appears on the balance sheet.
- The amount is residual, so errors in valuing any identifiable asset or liability directly shift the goodwill amount.

### Initial Recognition and Measurement

#### The Acquisition-Method Goodwill Formula

Under ASC 805-30 and IFRS 3, goodwill is measured at the acquisition date as:

$$G = (CT + FV_{NCI} + FV_{PHI}) - FV_{INA}$$

Where:

- $CT$ is the consideration transferred, measured at acquisition-date fair value
- $FV_{NCI}$ is the noncontrolling interest, measured at fair value (U.S. GAAP) or, under IFRS, at fair value or at the proportionate share of identifiable net assets
- $FV_{PHI}$ is the acquisition-date fair value of any previously held equity interest in the acquiree
- $FV_{INA}$ is the fair value of identifiable net assets acquired (identifiable assets less liabilities assumed)

**Components of consideration transferred:**

- Cash and other assets transferred
- Equity instruments issued (measured at acquisition-date fair value)
- Liabilities incurred, including contingent consideration (earn-outs) at acquisition-date fair value
- Excluded: acquisition-related costs (expensed as incurred), costs of issuing debt or equity (accounted for under the relevant financing guidance), and payments for post-combination services or settlement of pre-existing relationships

#### Full Goodwill versus Partial Goodwill

- **U.S. GAAP (ASC 805):** The NCI is always measured at fair value, producing "full goodwill," in which goodwill attributable to the NCI is also recognized.
- **IFRS 3:** The acquirer chooses, transaction by transaction, between full goodwill (NCI at fair value) and partial goodwill (NCI at its proportionate share of the acquiree's identifiable net assets).

#### Step Acquisitions

When control is obtained in stages, the previously held equity interest is remeasured to fair value at the acquisition date and the difference is recognized in earnings:

$$\text{Gain or loss} = FV_{PHI} - \text{Carrying amount of previously held interest}$$

Any amounts previously recognized in other comprehensive income related to the prior interest are reclassified as if the interest had been disposed of.

#### Bargain Purchases

If the formula yields a negative amount, the acquirer must first reassess the identification and measurement of all acquired assets, assumed liabilities, NCI, and the consideration transferred. If a negative amount remains, it is recognized as a gain in earnings on the acquisition date, attributed to the acquirer. No negative goodwill is carried on the balance sheet.

#### Measurement Period

The acquirer has up to one year from the acquisition date to finalize provisional amounts. Adjustments to provisional amounts are recognized in the reporting period in which they are determined, with the effect on earnings of any change in depreciation, amortization, or other income effects calculated as if the accounting had been completed at the acquisition date. This is the treatment under current U.S. GAAP (ASU 2015-16), and IFRS 3 retains retrospective adjustment of comparatives, so the two frameworks differ here.

#### Contract Liabilities Acquired

ASU 2021-08 requires an acquirer to recognize and measure acquired contract assets and contract liabilities (such as deferred revenue) in accordance with ASC 606 as if it had originated the contracts. This reduces the historical practice of writing deferred revenue down to fair value, which previously shifted amounts into goodwill and understated post-combination revenue.

#### Deferred Taxes at Acquisition

Goodwill and deferred taxes are interdependent because deferred tax balances recorded on acquired assets and liabilities change the residual.

- **Non-deductible goodwill:** No deferred tax is recognized on goodwill at initial recognition.
- **Tax-deductible goodwill, where tax-deductible goodwill ($T$) is less than book goodwill:** Excess book goodwill carries no deferred tax at initial recognition.
- **Tax-deductible goodwill, where $T$ exceeds book goodwill before deferred taxes ($G_0$):** A deferred tax asset (DTA) is recognized, and the DTA itself reduces goodwill, creating a simultaneous equation:

$$DTA = t\,(T - G)
\quad\text{where}\quad G = G_0 - DTA$$

Solving gives:

$$DTA = \frac{t\,(T - G_0)}{1 - t}$$

**Example: Simultaneous Deferred Tax Calculation**

An acquirer records pre-tax-effect book goodwill $G_0$ of $100 million. The tax-deductible goodwill $T$ is $130 million. The tax rate $t$ is 25%.

$$DTA = \frac{0.25 \times (130 - 100)}{1 - 0.25} = \frac{7.5}{0.75} = 10$$

**Output**

| Item | Amount ($ millions) |
| --- | --- |
| Pre-tax-effect goodwill | 100.0 |
| DTA recognized | 10.0 |
| Final book goodwill | 90.0 |
| Check: $0.25 \times (130 - 90)$ | 10.0 |

#### Illustrative Initial Recognition

**Example: Acquisition of 80% of a Target**

Acquirer purchases 80% of Target for $800 million cash. The fair value of the 20% NCI is $180 million (below a pro rata $200 million because of a lack-of-control discount). The fair value of identifiable net assets is $700 million.

- Full goodwill (U.S. GAAP; IFRS fair value option): $800 + 180 - 700 = 280$
- Partial goodwill (IFRS option, NCI at $20\% \times 700 = 140$): $800 + 140 - 700 = 240$

**Output**

| Measure | Full goodwill ($ millions) | Partial goodwill ($ millions) |
| --- | --- | --- |
| Consideration transferred | 800 | 800 |
| NCI | 180 | 140 |
| Less identifiable net assets | (700) | (700) |
| **Goodwill** | **280** | **240** |

Acquisition entry (full goodwill):

| Account | Debit ($m) | Credit ($m) |
| --- | --- | --- |
| Identifiable assets (net of liabilities assumed, at fair value) | 700 |  |
| Goodwill | 280 |  |
| Cash |  | 800 |
| Noncontrolling interest |  | 180 |

### Subsequent Measurement Under the U.S. GAAP Default Model

The default model under ASC 350-20 applies to public business entities (PBEs) and to any other entity that has not elected the private company alternative. Goodwill is not amortized. It is tested for impairment at the reporting unit level at least annually, and between annual tests when events indicate possible impairment.

#### Reporting Units

A reporting unit is an operating segment or one level below an operating segment (a component). A component is a reporting unit when all of the following hold:

- It is a business (or constitutes a business) for which discrete financial information is available.
- Segment management regularly reviews its operating results.
- It has economic characteristics different from other components of the segment.

Components of an operating segment with similar economic characteristics are aggregated into a single reporting unit.

**Assignment of goodwill to reporting units.** Goodwill acquired in a business combination is assigned to reporting units expected to benefit from the synergies of the combination, whether or not other acquired assets and liabilities are assigned to that unit. Assets and liabilities are assigned to a reporting unit if they are employed in its operations and are considered in determining its fair value.

**Reorganizations.** When the reporting structure changes, goodwill is reassigned to the affected reporting units using a relative fair value approach, and the goodwill is tested before and after the change.

#### Timing of Tests

- **Annual test:** Performed at the same time every year. Different reporting units may be tested at different dates, provided each is tested consistently year to year.
- **Interim test:** Required if an event or circumstance makes it more likely than not (greater than 50%) that the fair value of a reporting unit is below its carrying amount.

**Examples of triggering events and circumstances:**

- Adverse macroeconomic conditions
- Industry or market deterioration
- Increased cost factors that erode margins
- Declining financial performance relative to forecasts
- Entity-specific events (key personnel turnover, litigation, loss of a major customer, change in strategy)
- Events affecting a reporting unit (expected sale or disposal of a significant portion, regulatory changes)
- A sustained decrease in share price

#### Qualitative Assessment (Step 0)

Under ASU 2011-08, an entity may first assess qualitative factors to determine whether it is more likely than not that the fair value of a reporting unit is below its carrying amount.

- If not more likely than not, no quantitative test is required for that reporting unit.
- The entity may bypass the qualitative assessment for any reporting unit in any period and proceed directly to the quantitative test, and may resume the qualitative assessment in later periods.

#### Quantitative Test (Single-Step Model)

Since ASU 2017-04, the quantitative test is a single comparison and no longer includes the hypothetical purchase price allocation:

$$\text{Impairment loss} = \min\big(G_{RU},\; \max(0,\; CA_{RU} - FV_{RU})\big)$$

Where:

- $CA_{RU}$ is the carrying amount of the reporting unit including goodwill
- $FV_{RU}$ is the fair value of the reporting unit
- $G_{RU}$ is the goodwill assigned to the reporting unit

The loss is capped at the goodwill balance. If the shortfall exceeds goodwill, the excess is not recognized under the goodwill guidance, although it may signal impairment of other assets that should be considered under the applicable standards.

**Order of testing.** Before testing goodwill, the entity tests other assets and asset groups in the reporting unit for impairment, in this order:

1. Assets accounted for under other guidance, such as receivables and inventory
2. Indefinite-lived intangible assets (ASC 350-30)
3. Long-lived assets to be held and used (ASC 360-10)
4. Goodwill

This avoids double-counting and ensures that goodwill is tested against carrying amounts that are already properly stated.

**Zero or negative carrying amount.** A reporting unit with a zero or negative carrying amount does not fail the test, but the entity must disclose the reporting units with zero or negative carrying amounts and the amount of goodwill allocated to them.

#### Income Tax Effects in the Impairment Test

Entities consider the income tax effect of tax-deductible goodwill on the carrying amount of the reporting unit when measuring the loss. The impairment loss and the change in deferred taxes are interdependent, which produces a circular calculation. Using the simplified assumption that a goodwill write-down reduces a related deferred tax liability by $t \times L$:

$$L = \frac{CA_{RU} - FV_{RU}}{1 - t}\quad\text{(capped at } G_{RU}\text{)}$$

This is a simplification. The actual result depends on the tax basis of the goodwill and the pattern of deferred tax balances, and may vary by facts.

#### Fair Value Estimation

Fair value follows ASC 820 (an exit price among market participants). Common techniques:

| Approach | Technique | Forensic sensitivity |
| --- | --- | --- |
| Income | Discounted cash flow (DCF) using projected free cash flows and a market-participant discount rate | Highly sensitive to the discount rate, terminal growth rate, and margin assumptions |
| Market | Guideline public company multiples, guideline transaction multiples | Peer set selection and multiple adjustments |
| Reconciliation | Sum of reporting unit fair values compared to market capitalization | Implied control premium reasonableness |

Valuations of reporting units typically rely on significant unobservable inputs (Level 3).

**Implied control premium:**

$$\text{Implied premium} = \frac{\sum FV_{RU} - \text{Net debt (and other adjustments)}}{\text{Market capitalization}} - 1$$

A premium that is implausibly high, or a reconciliation that is not performed at all, is a standard red flag.

#### Disposals

When a reporting unit or a portion of one is disposed of, goodwill is included in the carrying amount of the business sold when computing the gain or loss. If the business sold is part of a reporting unit, goodwill is allocated using the relative fair value of the business disposed of to the portion of the reporting unit retained. The retained reporting unit is tested for impairment after the allocation.

#### Presentation and Disclosure

- Goodwill is presented as a separate line item on the balance sheet.
- The aggregate impairment loss is presented as a separate line item within operating income, unless the loss relates to a discontinued operation.
- Disclosures include a reconciliation of the goodwill carrying amount by reportable segment (gross amount and accumulated impairment), the facts and circumstances of any impairment, the method for determining fair value, and the amount of the loss.
- For SEC registrants, critical accounting estimate disclosures commonly address reporting units at risk of failing, the key assumptions, and sensitivity. The SEC staff regularly comments on the sufficiency of this disclosure.

**Impairment test flow (U.S. GAAP default model):**

```mermaid
flowchart TD
    A["Annual test date or potential triggering event"] --> B{"Elect qualitative assessment?"}
    B -->|Yes| C{"More likely than not that fair value is below carrying amount?"}
    C -->|No| D["No further testing. Document conclusion."]
    C -->|Yes| E["Perform quantitative test"]
    B -->|No| E
    E --> F["Test other assets first: other GAAP, ASC 350-30, ASC 360"]
    F --> G["Estimate reporting unit fair value under ASC 820"]
    G --> H{"Fair value at or above carrying amount?"}
    H -->|Yes| I["No impairment"]
    H -->|No| J["Loss is the lesser of the shortfall and goodwill assigned to the unit"]
    J --> K["Consider tax effects of deductible goodwill"]
    K --> L["Recognize loss in operating income and disclose"]
```

### Subsequent Measurement Under IFRS

IAS 36 requires an impairment-only model with several structural differences from U.S. GAAP.

- **Allocation unit:** Goodwill is allocated to cash-generating units (CGUs) or groups of CGUs expected to benefit from the synergies, at the lowest level at which goodwill is monitored for internal management purposes, and not larger than an operating segment before aggregation (IAS 36.80).
- **Frequency:** Goodwill must be tested for impairment annually, and whenever there is an indication of impairment. There is no qualitative screen that allows skipping the annual test (IAS 36.90).
- **Measurement:** The carrying amount of the CGU or group (including goodwill) is compared to its recoverable amount, which is the higher of fair value less costs of disposal (FVLCD) and value in use (VIU).
- **Allocation of loss:** An impairment loss is allocated first to reduce goodwill, then pro rata to the other assets of the unit based on their carrying amounts, without reducing any asset below the highest of its FVLCD, its VIU, or zero (IAS 36.104).
- **Reversal:** An impairment loss on goodwill is never reversed (IAS 36.124). Losses on other assets may be reversed, subject to limits.
- **Partial goodwill:** If NCI was measured at its proportionate share, the carrying amount of the CGU is notionally grossed up for the goodwill attributable to the NCI before comparing to recoverable amount. Any loss is then allocated between the parent and the NCI.

**Example: IAS 36 Impairment Allocation**

A CGU has a carrying amount of 1,000 including goodwill of 100. VIU is 880 and FVLCD is 850.

- Recoverable amount: $\max(880, 850) = 880$
- Impairment loss: $1{,}000 - 880 = 120$
- Allocation: 100 to goodwill, remaining 20 pro rata to the other assets of the CGU, subject to floor limits.

**Equity method investments.** Under both frameworks, goodwill embedded in an equity method investment is not separately recognized, is not amortized, and is not separately tested. It is considered as part of the investment's overall impairment assessment.

### Private Company Alternatives

#### Origin and Scope

The Private Company Council (PCC), established in 2012, works with the FASB to identify where U.S. GAAP can be modified for private companies in a way that is cost-beneficial to users of private company financial statements. The goodwill-related outputs of this process are:

| Guidance | Accounting alternative | Eligible entities |
| --- | --- | --- |
| ASU 2014-02 | Amortize goodwill (10 years or less) with simplified impairment testing | Entities that are not PBEs (extended to not-for-profits by ASU 2019-06) |
| ASU 2014-18 | Do not separately recognize certain intangible assets from goodwill in a business combination | Entities that are not PBEs, and only if the entity adopts the goodwill amortization alternative |
| ASU 2021-03 | Evaluate goodwill triggering events only at the end of the reporting period | Entities that are not PBEs |

A public business entity under the Master Glossary generally includes entities required to file with the SEC, conduit bond obligors, entities whose securities trade on an exchange or over-the-counter market, and entities whose financial statements are included in filings with a regulator in preparation for sale of securities in a market. An entity that meets any of the criteria is a PBE and cannot use these alternatives in financial statements that are subject to PBE requirements. Verify the precise definition and any wrinkles for subsidiaries or components against the Master Glossary.

#### The Goodwill Amortization Alternative (ASU 2014-02)

**Core requirements:**

1. **Amortization.** Goodwill is amortized on a straight-line basis over 10 years, or over a shorter useful life if the entity demonstrates that another useful life is more appropriate. The useful life cannot exceed 10 years. The entity may revise the useful life prospectively, but only to a shorter period.
2. **Election scope.** The election applies to all existing goodwill and to all new goodwill recognized in future business combinations and equity-method acquisitions (within the scope of the guidance).
3. **Test level.** The entity makes a policy election to test goodwill for impairment at either the entity level or the reporting unit level, and that election applies consistently.
4. **Test timing.** Goodwill is tested for impairment only when a triggering event occurs that indicates the fair value of the entity (or reporting unit) may be below its carrying amount. No annual test is required.
5. **Qualitative option.** An entity may first assess qualitative factors. If it concludes it is not more likely than not that fair value is below carrying amount, no quantitative test is needed.
6. **Quantitative test.** The entity compares the fair value of the entity (or reporting unit) to its carrying amount, including goodwill. If carrying amount exceeds fair value, the loss is the lesser of the excess and the goodwill carrying amount (the same single-step measurement as the default model after ASU 2017-04).
7. **Post-impairment accounting.** The goodwill balance after an impairment (the new carrying amount) is amortized prospectively over the remaining useful life. No reversal of impairment losses is permitted.
8. **Presentation.** Amortization and impairment of goodwill are recognized as expenses within continuing operations (generally in operating income), and goodwill is presented net of accumulated amortization and impairment.
9. **Disclosures.** Typically include the gross carrying amount, accumulated amortization, aggregate amortization expense, the weighted-average amortization period, and a reconciliation of the changes in the carrying amount.

**Transition.** On adoption, the entity applies the alternative prospectively to existing goodwill, amortizing the existing carrying amount over the remaining useful life, not to exceed 10 years from the adoption date.

#### The Triggering-Event Alternative (ASU 2021-03)

ASU 2021-03 permits an entity that is not a PBE to evaluate goodwill triggering events only as of the end of the reporting period, rather than continuously throughout the period.

- If financial statements are issued for interim periods, the evaluation is performed at the end of each interim reporting period (with the interim evaluation applying where interim statements are issued).
- The alternative can be elected whether or not the entity has elected the goodwill amortization alternative.
- The entity must apply the alternative to existing goodwill and to goodwill recognized in the future, and the election must be disclosed as an accounting policy.

The relief reduces the burden of monitoring for events that occurred and reversed within a reporting period, but it does not remove the obligation to test when conditions at period-end indicate impairment.

#### The Identifiable-Intangibles Recognition Alternative (ASU 2014-18)

An entity that elects the goodwill amortization alternative may elect not to separately recognize the following intangible assets in a business combination (and in the acquisition of an equity-method investment), subsuming them into goodwill:

- **Noncompetition agreements.**
- **Customer-related intangible assets that are not capable of being sold or licensed independently from other assets of a business.** Examples include customer lists and customer relationships that cannot be separated. Assets that can be sold or licensed independently (such as mortgage servicing rights, commodity supply contracts, core deposit intangibles, and credit card holder relationships) must still be recognized separately.

The practical effect is that more of the purchase price is allocated to goodwill, which is then amortized over the elected goodwill life (10 years or less) rather than over each intangible's own estimated life. The election is made at the entity level for all future qualifying transactions, and the entity can't elect it without also electing the goodwill amortization alternative.

#### Election Mechanics and Consistency

- Elections are accounting policy choices, and reversing an election is a change in accounting principle requiring preferability justification under ASC 250.
- An entity may elect the goodwill amortization alternative without electing the intangibles alternative, but not the reverse.
- If an entity that has elected an alternative later becomes a PBE, it can no longer apply the alternative in PBE-prepared statements. SEC registration statements generally require financial statements presented under the default model, and practice commonly involves reversing historical amortization in the presented periods [Inference: confirm against current SEC staff guidance for a specific IPO or registration].

**Private company alternative decision flow:**

```mermaid
flowchart TD
    A["Is the entity a public business entity?"] -->|Yes| B["Default impairment-only model required"]
    A -->|No| C{"Elect goodwill amortization alternative?"}
    C -->|No| D["Default model. May still elect the triggering-event alternative."]
    C -->|Yes| E["Select useful life: 10 years or less"]
    E --> F["Select test level: entity or reporting unit"]
    F --> G{"Elect separate-recognition relief for noncompetes and non-separable customer intangibles?"}
    G -->|Yes| H["Subsume those intangibles into goodwill"]
    G -->|No| I["Recognize all identifiable intangibles separately"]
    H --> J["Amortize straight-line. Test only when a triggering event exists."]
    I --> J
    J --> K["If impaired: loss is lesser of shortfall and goodwill. New basis amortized over remaining life."]
```

#### Financial Statement and Business Effects of the Alternatives

| Dimension | Effect of electing the amortization alternative |
| --- | --- |
| Net income and EBIT | Reduced by annual amortization; EBITDA is unchanged |
| Balance sheet | Goodwill declines steadily, producing lower reported equity and total assets over time |
| Debt covenants | Covenants based on net income, EBIT, tangible net worth, or equity may be affected; most leverage covenants use EBITDA |
| Impairment risk | Lower carrying amount reduces headroom risk, but impairments are still possible |
| Deferred taxes | Book amortization reduces the growing taxable temporary difference ("naked credit") that arises under the default model when tax goodwill is amortized over 15 years and book goodwill is not amortized at all |
| Cost | No annual test, no mandatory annual valuation, and the triggering-event evaluation can be limited to period-end |
| Comparability | Reduced comparability with PBEs and with private entities that did not elect |

The "naked credit" effect deserves emphasis. Under the default model, tax-deductible goodwill generates tax deductions over a statutory period (15 years for U.S. federal tax purposes under Section 197) while book goodwill is not amortized. This creates a growing deferred tax liability that will not reverse until impairment or disposal. Book amortization over 10 years or less narrows or eliminates this difference.

#### Other Frameworks (Brief Comparison)

| Framework | Goodwill treatment |
| --- | --- |
| IFRS for SMEs | Goodwill is amortized over its useful life, and if the useful life cannot be reliably established, over 10 years. [Unverified: confirm whether the 2025 third edition retains the 10-year presumption and its effective date.] |
| UK FRS 102 | Amortized over its useful life, with a maximum of 10 years if the useful life cannot be reliably estimated |
| Japanese GAAP | Amortized over a period not exceeding 20 years, with impairment testing when indicators exist |

### Comparative Model Summary

| Feature | U.S. GAAP default | U.S. GAAP private alternative | IFRS (IAS 36) |
| --- | --- | --- | --- |
| Subsequent measurement | Cost less impairment | Cost less amortization and impairment | Cost less impairment |
| Amortization | None | Straight-line, 10 years or less | None |
| Allocation level | Reporting unit | Entity or reporting unit (election) | CGU or group of CGUs, not larger than an operating segment |
| Test frequency | Annual plus triggering events | Triggering events only | Annual plus indicators |
| Qualitative screen | Optional | Optional | Not permitted to skip the annual test |
| Measurement basis | Fair value of reporting unit vs. carrying amount | Fair value of entity or reporting unit vs. carrying amount | Recoverable amount (higher of FVLCD and VIU) vs. carrying amount |
| Loss cap | Goodwill assigned | Goodwill carrying amount | Allocated first to goodwill, then pro rata to other assets |
| Reversal | Prohibited | Prohibited | Prohibited for goodwill |
| NCI treatment | Full goodwill | Full goodwill | Full or partial goodwill (choice) |

### Worked Numerical Examples

**Example 1: Default-Model Impairment**

Reporting unit "Division X" has a carrying amount of $850 million including $200 million of goodwill. A quantitative test is required.

Scenario A: Fair value is $780 million.

$$L = \min(200,\; 850 - 780) = 70$$

Scenario B: Fair value is $600 million.

$$L = \min(200,\; 850 - 600) = \min(200,\; 250) = 200$$

Scenario C: Same as Scenario A, with a related deferred tax liability that unwinds as goodwill is written down, and $t = 25\%$.

$$L = \frac{850 - 780}{1 - 0.25} = \frac{70}{0.75} \approx 93.3$$

**Output**

| Scenario | Shortfall ($m) | Loss recognized ($m) | Goodwill remaining ($m) |
| --- | --- | --- | --- |
| A | 70 | 70.0 | 130.0 |
| B | 250 | 200.0 (capped) | 0.0 |
| C | 70 | 93.3 (tax-effected, simplified) | 106.7 |

Impairment entry for Scenario A:

| Account | Debit ($m) | Credit ($m) |
| --- | --- | --- |
| Goodwill impairment loss (operating expense) | 70 |  |
| Goodwill |  | 70 |

**Example 2: Private Company Amortization Alternative**

A private company acquires a business on 1 January 20X1, recognizing $3,000,000 of goodwill. It elected a 10-year life, entity-level testing, and the triggering-event alternative.

- Annual amortization: $3{,}000{,}000 / 10 = 300{,}000$
- Carrying amount at the end of 20X4 before any impairment: $3{,}000{,}000 - 4 \times 300{,}000 = 1{,}800{,}000$

At the end of 20X4, a major customer is lost, which is a triggering event. The entity's carrying amount including goodwill is $14.0 million and its fair value is $13.1 million.

$$L = \min(1{,}800{,}000,\; 14{,}000{,}000 - 13{,}100{,}000) = 900{,}000$$

The new goodwill balance is $900,000, amortized over the remaining 6 years of the original 10-year life, so amortization becomes $150,000 per year.

**Output**

| Year | Beginning goodwill ($) | Amortization ($) | Impairment ($) | Ending goodwill ($) |
| --- | --- | --- | --- | --- |
| 20X1 | 3,000,000 | 300,000 | 0 | 2,700,000 |
| 20X2 | 2,700,000 | 300,000 | 0 | 2,400,000 |
| 20X3 | 2,400,000 | 300,000 | 0 | 2,100,000 |
| 20X4 | 2,100,000 | 300,000 | 900,000 | 900,000 |
| 20X5 | 900,000 | 150,000 | 0 | 750,000 |

**Example 3: Five-Year Earnings Comparison**

Goodwill of $5.0 million, no impairments in the period, comparing the default model with the alternative at different elected lives.

| Year-end | Default model carrying amount ($m) | 10-year alternative: expense / carrying ($m) | 5-year alternative: expense / carrying ($m) |
| --- | --- | --- | --- |
| 1 | 5.0 | 0.5 / 4.5 | 1.0 / 4.0 |
| 2 | 5.0 | 0.5 / 4.0 | 1.0 / 3.0 |
| 3 | 5.0 | 0.5 / 3.5 | 1.0 / 2.0 |
| 4 | 5.0 | 0.5 / 3.0 | 1.0 / 1.0 |
| 5 | 5.0 | 0.5 / 2.5 | 1.0 / 0.0 |

The default model reports no goodwill expense in these years, but carries $5.0 million of exposure to a future, possibly lumpy, impairment.

### Journal Entry Summary

| Event | Entry |
| --- | --- |
| Acquisition recognition | Dr Identifiable net assets, Dr Goodwill; Cr Consideration, Cr NCI |
| Bargain purchase | Dr Identifiable net assets; Cr Consideration, Cr Gain on bargain purchase |
| Impairment (default or alternative) | Dr Goodwill impairment loss; Cr Goodwill |
| Amortization (alternative) | Dr Goodwill amortization expense; Cr Goodwill (or accumulated amortization) |
| Measurement-period adjustment | Dr or Cr Goodwill; Cr or Dr the adjusted asset or liability (with income effects recognized in the current period) |
| Disposal of a business | Dr Cash; Cr Net assets sold (including allocated goodwill); Dr or Cr Gain or loss |

### Forensic Accounting Perspective

Goodwill is a high-risk account for a forensic examiner. It is large, residual, driven by management judgment, dependent on Level 3 inputs, and lacks an independently observable price.

#### Scheme and Red Flag Catalog

| Red flag or scheme | Mechanism | Illustrative forensic procedure |
| --- | --- | --- |
| Overpayment and insider-related acquisitions | Acquisitions priced above fair value because of management hubris, bonus-driven growth targets, or related-party interests; the excess is capitalized as goodwill | Review board approvals, fairness opinions, valuation reports; identify related-party links to sellers; compare price to market multiples |
| Purchase accounting manipulation | Understating fair values of acquired assets or overstating assumed liabilities to inflate goodwill, which is not amortized under the default model; later releases of liabilities boost earnings | Recompute fair values; test post-acquisition reversals of acquired liabilities and reserves |
| Contingent consideration manipulation | Mismeasuring earn-out fair value; later remeasurement gains flow through earnings | Trace earn-out projections to budgets; test remeasurement assumptions |
| Delayed or avoided impairment | Overly optimistic projections, understated discount rates, and aggressive terminal growth | Back-test prior forecasts against actual results; perform sensitivity analysis |
| "Big bath" timing | Large impairments recorded in a year of poor results, leadership change, or restructuring, depressing the base and flattering later periods | Compare the timing of impairments to CEO or CFO turnover and to earnings trajectory |
| Reporting unit structuring | Combining a weak unit with a high-headroom unit, or assigning goodwill to units with excess headroom | Review reporting unit identification, segment reporting, and changes in structure around test dates |
| Ignoring market capitalization | Reporting unit fair values that sum to far more than market capitalization with no credible control premium | Perform an implied control premium reconciliation |
| Inconsistent forecasts | Higher projections used for impairment testing than for budgets, covenant compliance, or incentive compensation | Compare forecast sets used across purposes |
| Inadequate disclosure | Omitting headroom, sensitivity, or at-risk reporting units | Review critical accounting estimates; compare disclosures to peers |
| Fictitious or inflated acquisitions | Sham acquisitions or round-tripped consideration used to create assets | Trace cash flows; confirm seller existence and independence; confirm legal ownership |

#### Analytic Metrics

$$\text{Goodwill intensity} = \frac{\text{Goodwill}}{\text{Total assets}}
\qquad
\text{Headroom} = \frac{FV_{RU} - CA_{RU}}{CA_{RU}}$$

Other useful metrics are goodwill to equity, the ratio of cumulative impairments to goodwill acquired, and the ratio of market capitalization to book equity (a ratio below 1.0 with unimpaired goodwill is a classic warning sign).

#### Sensitivity Illustration Using a Perpetuity Model

Using a simplified Gordon growth value for a reporting unit with first-year free cash flow $FCF_1$:

$$FV = \frac{FCF_1}{r - g}$$

**Example: Discount Rate and Growth Sensitivity**

A reporting unit has a carrying amount of $600 million and $FCF_1 = \$40$ million.

| Scenario | Discount rate $r$ | Growth $g$ | Fair value ($m) | Headroom or loss |
| --- | --- | --- | --- | --- |
| Base | 9.0% | 3.0% | 666.7 | +11.1% headroom |
| Higher discount rate | 10.0% | 3.0% | 571.4 | Shortfall of 28.6 (impairment) |
| Aggressive assumptions | 8.5% | 4.0% | 888.9 | +48.1% headroom |

The break-even discount rate (where fair value equals carrying amount) at $g = 3\%$ is:

$$r^* = g + \frac{FCF_1}{CA_{RU}} = 0.03 + \frac{40}{600} \approx 9.67\%$$

A move of roughly one percentage point in the discount rate, or a similar change in terminal growth, converts a comfortable pass into an impairment. For the examiner, the aggressive scenario shows how modest shifts in two assumptions can inflate fair value by about a third.

#### Corroborating Evidence

- Reconcile the WACC to market-observable inputs (risk-free rate, equity risk premium, beta, size premium, cost of debt). Note that a company-specific risk premium used inconsistently is a known manipulation lever.
- Compare terminal growth rates to long-term nominal economic growth expectations.
- Check consistency of tax rates, capital expenditure, and working capital assumptions with history.
- Evaluate the independence and competence of valuation specialists.
- Evaluate subsequent events and post-test information, including actual results shortly after the test date.
- Consider the standards for auditing accounting estimates and fair value measurements, such as PCAOB AS 2501 for U.S. issuer audits.

**Notable cases (illustrative).** AOL Time Warner recorded goodwill write-downs of roughly $99 billion in 2002, a combination of a cumulative-effect charge on adopting the impairment-only standard and a further impairment charge, which became the canonical example of overpayment capitalized as goodwill. Hewlett-Packard's 2012 write-down of about $8.8 billion on its Autonomy acquisition, with HP attributing a large portion to alleged accounting improprieties at the target, illustrates the interplay between purchase accounting and fraud allegations. Litigation outcomes and characterizations differ by proceeding, so consult primary sources for the details of any specific matter.

### Current Standard-Setting Developments (as of November 2026)

**FASB.** The FASB removed its project on subsequent accounting for goodwill from its technical agenda in June 2022, after adding it in October 2018. In January 2025 the Board issued an agenda consultation that asked stakeholders what goodwill improvements, if any, would be cost-beneficial relative to the current impairment model. The 31 respondents who commented on goodwill held mixed views on both whether to act and how. Suggestions included requiring or permitting amortization, extending the private company alternative to all companies, immediately expensing goodwill, changing testing requirements, and improving disclosures. The Board directed its staff to perform additional research aimed at simplifying subsequent goodwill accounting by requiring impairment testing only upon a triggering event and by allowing testing at the operating segment level. That research had not yet been brought back to the Board as of the cited June 2026 staff materials, and no change to the default model had been issued. [Speculation: any resulting amendment could resemble elements of the existing private company alternatives, but the outcome is unknown.] [fasb removes project on subsequent accounting for goodwill from technical agenda +3](https://global-www.bdo.global/en-gb/news/ifrs-news/fasb-removes-project-on-subsequent-accounting-for-goodwill-from-technical-agenda)

**IASB.** The IASB published the Exposure Draft Business Combinations—Disclosures, Goodwill and Impairment in March 2024, proposing amendments to IFRS 3 and IAS 36. As of its July 2026 meeting the IASB was still redeliberating the proposals. Staff project plans have targeted finalization around the fourth quarter of 2026. Proposed IAS 36 changes include revising the wording that describes the level at which goodwill is monitored so that it refers to the business associated with goodwill, and clarifying that the operating-segment limit is a ceiling rather than a required allocation level. The Exposure Draft also proposed, per documented summaries, allowing certain future restructuring and enhancement cash flows and the use of post-tax inputs in value in use, and a package of disclosures on the performance of strategic acquisitions. [Unverified: the final content and timing remain subject to IASB decisions, and the proposals on disclosures about expected synergies and performance were under renewed discussion.] The IASB retains the impairment-only model and has not proposed reintroducing amortization. [goodwill and impairment +3](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment.html)

### Common Pitfalls

- **Treating the private alternative as optional by period.** It is an accounting policy election, and reversing it requires preferability justification.
- **Electing the intangibles alternative without the goodwill alternative.** This combination is not permitted.
- **Applying the alternative in PBE financial statements.** The alternatives are unavailable to PBEs.
- **Assuming the goodwill loss cap applies to other assets.** Impairment of other assets in a reporting unit must be assessed under their own guidance before goodwill.
- **Ignoring the order of testing.** Testing goodwill before long-lived assets can misstate both.
- **Using the IFRS recoverable-amount test logic under U.S. GAAP.** U.S. GAAP compares fair value to carrying amount directly, with no value-in-use measure.
- **Reversing an impairment.** Goodwill impairment losses are never reversed under either framework.
- **Failing to reassess reporting units after reorganization.** Goodwill must be reassigned on a relative fair value basis and tested.
- **Overlooking the tax interplay.** Deferred taxes on tax-deductible goodwill affect both initial recognition and impairment measurement.
- **Skipping the market capitalization reconciliation.** A sum of reporting unit fair values that cannot be reconciled to market value is an unresolved estimate risk.

**Key Points**

- Goodwill is a residual measured as consideration transferred plus NCI plus any previously held interest, minus the fair value of identifiable net assets.
- The U.S. GAAP default model and IFRS are impairment-only. Neither permits reversal of goodwill impairment.
- U.S. GAAP tests at the reporting unit level with an optional qualitative screen and a single-step quantitative test capped at the goodwill balance. IFRS tests CGUs annually against recoverable amount, with no qualitative bypass of the annual test.
- Private companies (non-PBEs) may elect to amortize goodwill over 10 years or less, test only on triggering events at the entity or reporting unit level, and (with the amortization election) subsume certain intangibles into goodwill.
- The triggering-event alternative of ASU 2021-03 lets non-PBEs evaluate triggering events only at the end of the reporting period.
- Goodwill is a primary locus of estimation risk and potential manipulation: overpayment, purchase price allocation, projections, discount rates, reporting unit structure, and the timing of impairments are the main vulnerabilities.
- Standard setters continue to debate whether amortization, simplified testing, or enhanced disclosures would be more cost-beneficial, and no change to the U.S. default model has been adopted.

**Conclusion**

Goodwill accounting balances decision-useful information against the cost and subjectivity of impairment testing. The impairment-only model carries high estimation risk and permits delayed recognition of value loss, while the private company alternatives trade some theoretical precision for lower cost and steady expense recognition. Practitioners need to understand the mechanics of each model, the eligibility rules and election consequences of the alternatives, and the forensic indicators that distinguish good-faith judgment from manipulation.

**Related Topics**

- Purchase price allocation and valuation of identifiable intangible assets
- Fair value measurement hierarchy and Level 3 valuation techniques under ASC 820
- Impairment of indefinite-lived and finite-lived intangibles and long-lived assets
- Contingent consideration, earn-outs, and bargain purchase accounting
- Income tax accounting for business combinations (ASC 805-740)
- Reporting unit identification, segment reporting, and goodwill assignment
- Pushdown accounting
- Earnings management through acquisition accounting and big-bath impairments
- SEC enforcement and comment-letter themes on impairment disclosures
- Audit of accounting estimates and use of valuation specialists
- Cost-benefit evaluation of the amortization alternative for lenders and covenants