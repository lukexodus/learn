## Impairment of Long Lived Assets and Goodwill under US GAAP


### Scope and Authority Framework

U.S. GAAP addresses impairment through several Codification Topics, each with its own trigger, test, and measurement model:

| Asset category | Primary guidance | Model |
| --- | --- | --- |
| Long-lived assets held and used (property, plant and equipment, finite-lived intangibles, right-of-use assets, capitalized internal-use software, and similar) | ASC 360-10 | Two-step: undiscounted recoverability test, then fair value measurement |
| Long-lived assets held for sale or disposal | ASC 360-10 | Lower of carrying amount or fair value less costs to sell |
| Indefinite-lived intangible assets | ASC 350-30 | Annual and event-driven test: carrying amount versus fair value |
| Goodwill | ASC 350-20 | Annual and event-driven test at the reporting unit level: carrying amount versus fair value |
| Fair value measurement | ASC 820 | Exit price among market participants |

This reference covers each model, the required order of testing, income tax interactions, private company alternatives, disclosures, comparison with IFRS, forensic indicators, and the status of standard-setting as of November 2026. Application depends on facts, entity status, and the current Codification text, so verify specifics against the authoritative source.

### Foundational Concepts

**Carrying amount.** The amount at which an asset is recorded after depreciation, amortization, and prior impairment, before the current test.

**Fair value.** Under ASC 820, the price that would be received to sell an asset (or paid to transfer a liability) in an orderly transaction between market participants at the measurement date, determined from the market participant's perspective and not from the entity's intended use.

**Asset group.** The unit of account for long-lived asset impairment: the lowest level for which identifiable cash flows are largely independent of the cash flows of other assets and liabilities.

**Reporting unit.** The unit of account for goodwill: an operating segment or one level below (a component), as described in the goodwill section.

**Impairment loss.** A non-cash charge recognized in earnings when the carrying amount exceeds the amount supported by the applicable test. The adjusted carrying amount becomes the new accounting basis, and U.S. GAAP prohibits reversing the loss for assets held and used.

**Order of testing within a reporting unit.** When more than one asset category is tested at the same time, the tests are performed in this order, and each loss is recognized before the next test:

1. Assets and liabilities accounted for under other Topics (for example, inventory under ASC 330 and receivables), which follow their own measurement guidance
2. Indefinite-lived intangible assets (ASC 350-30)
3. Long-lived assets held and used (ASC 360-10), including finite-lived intangibles
4. Goodwill (ASC 350-20)

This sequence ensures that goodwill is compared against carrying amounts that already reflect any other impairments.

```mermaid
flowchart TD
    A["Annual date or triggering event"] --> B["Step 1: Test assets under other Topics and adjust"]
    B --> C["Step 2: Test indefinite-lived intangibles under ASC 350-30"]
    C --> D["Step 3: Test long-lived asset groups under ASC 360-10"]
    D --> E["Step 4: Test goodwill of the reporting unit under ASC 350-20"]
    E --> F["Recognize each loss before performing the next test"]
    F --> G["Revise carrying amounts, depreciation, and amortization prospectively"]
```

### Impairment of Long-Lived Assets Held and Used (ASC 360-10)

#### Scope

ASC 360-10 applies to long-lived assets to be held and used, including property, plant and equipment, finite-lived intangible assets, capitalized software costs, and right-of-use assets under ASC 842. It does not apply to goodwill, intangible assets that are not amortized, financial instruments, deferred tax assets, and certain other assets covered by specialized guidance (for example, deferred policy acquisition costs and certain oil and gas properties under their industry Topics).

#### Grouping: The Asset Group

An impairment test is performed at the asset group level, the lowest level for which identifiable cash flows are largely independent of the cash flows of other assets and liabilities. Judgment elements:

- The **primary asset** of the group is the principal long-lived asset from which the group derives its cash-flow-generating capacity. Its remaining useful life drives the cash flow projection period.
- Asset group boundaries follow how the entity operates (for example, a plant, a store, a product line, or a contract), not accounting convenience.
- Groups are identified consistently across periods unless a change in how cash flows are generated justifies a change.
- Liabilities may be included in the group where the associated cash outflows are reflected in the cash flows or the liability would be transferred in a sale. The carrying amount and the cash flows must be treated consistently [Inference: practice varies, for example for lease liabilities and asset retirement obligations, so document the policy].

#### Triggering Events (ASC 360-10-35-21)

Assets are tested for recoverability whenever events or changes in circumstances indicate that the carrying amount of an asset or asset group may not be recoverable. There is no required annual test. Examples:

- A significant decrease in the market price of the asset group
- A significant adverse change in the extent or manner in which it is used, or in its physical condition
- A significant adverse change in legal factors or the business climate, including an adverse action or assessment by a regulator
- An accumulation of costs significantly in excess of the amount originally expected to acquire or construct the asset
- A current-period operating or cash flow loss combined with a history of losses or a projection of continuing losses associated with the use of the asset group
- A current expectation that, more likely than not, the asset group will be sold or otherwise disposed of significantly before the end of its previously estimated useful life

When a triggering event exists, the entity reviews depreciation estimates and methods (remaining useful life, salvage value) before testing, because revised estimates affect the cash flows and the carrying amount.

#### Step 1: Recoverability Test

The asset group is recoverable if the sum of the undiscounted future cash flows expected from its use and eventual disposition is at least equal to its carrying amount:

$$\sum_{t=1}^{n} CF_t + CF_{disposal} \;\ge\; CA$$

Where $CF_t$ are net cash flows (inflows less directly associated outflows) in year $t$ over the remaining useful life of the primary asset, $CF_{disposal}$ is the expected disposal proceeds net of disposal costs at the end of that life, and $CA$ is the carrying amount of the asset group.

**Rules for the cash flow estimate (ASC 360-10-35-29 through 35-33):**

| Rule | Application |
| --- | --- |
| Entity-specific assumptions | Use the entity's own assumptions about its use of the asset group, considering all available evidence, and not market participant assumptions |
| Directly associated flows | Include only cash flows directly associated with and arising as a direct result of the use and eventual disposition of the asset group |
| Exclude interest | Exclude interest charges |
| Existing service potential | Base estimates on the service potential of the asset group in its existing condition at the date tested, which excludes cash flows from future capital expenditure that would increase the group's service potential |
| Primary asset life | The projection period equals the remaining useful life of the primary asset. If the primary asset is not the one with the shortest life, the cash flows assume sale of the group at the end of the primary asset's life |
| Probability weighting | When alternative courses of action are under consideration, or when a range of possible outcomes exists, use a probability-weighted approach |
| Consistency | Assumptions should be consistent with those in budgets, forecasts, and other internal planning, and with the estimates used for depreciation |

The test is deliberately lenient because it is undiscounted. An asset group can have a fair value far below carrying amount and still pass.

#### Step 2: Measurement

If the asset group is not recoverable, an impairment loss is recognized equal to the excess of carrying amount over fair value:

$$\text{Loss} = CA - FV \qquad (\text{only if } \textstyle\sum UCF < CA)$$

- Fair value is measured under ASC 820, using market, income, or cost approaches as appropriate, from a market participant's perspective.
- The loss is allocated to the long-lived assets of the group pro rata on the basis of their relative carrying amounts, but the carrying amount of an individual asset is not reduced below its fair value when that fair value is determinable without undue cost and effort (ASC 360-10-35-28).
- Goodwill is not allocated any portion of an asset group impairment loss, because it is tested under ASC 350-20 after the long-lived assets.
- The adjusted carrying amount is the new cost basis, depreciated or amortized over the remaining useful life. Reversal of a previously recognized loss is prohibited (ASC 360-10-35-20).

**Example 1: Recoverability Fails and a Loss Is Allocated**

A manufacturing asset group (a plant) has the following carrying amounts (in $ millions):

| Asset | Carrying amount | Individual fair value (if determinable) |
| --- | --- | --- |
| Building | 400 | 380 |
| Equipment (primary asset, 6 years remaining) | 450 | not readily determinable |
| Customer relationships (finite-lived) | 150 | not readily determinable |
| **Group** | **1,000** |  |

Expected net cash flows are $150 million per year for six years, plus $50 million from disposal at the end, so undiscounted cash flows are $6 \times 150 + 50 = 950$. Because $950 < 1{,}000$, the group is not recoverable. The fair value of the group under ASC 820 is $700 million, so the loss is $300 million.

Allocation:

1. Pro rata allocation would assign the building $300 \times 400/1{,}000 = 120$, but the building cannot be reduced below its fair value of 380, so its loss is capped at 20.
2. The remaining 280 is allocated to the equipment and customer relationships in the ratio 450:150, which is 210 and 70.

**Output**

| Asset | Carrying amount ($m) | Loss ($m) | New carrying amount ($m) |
| --- | --- | --- | --- |
| Building | 400 | 20 | 380 |
| Equipment | 450 | 210 | 240 |
| Customer relationships | 150 | 70 | 80 |
| **Total** | **1,000** | **300** | **700** |

Journal entry:

| Account | Debit ($m) | Credit ($m) |
| --- | --- | --- |
| Impairment loss (operating expense) | 300 |  |
| Accumulated impairment, building |  | 20 |
| Accumulated impairment, equipment |  | 210 |
| Accumulated impairment, customer relationships |  | 70 |

**Example 2: The Cliff Effect of the Undiscounted Test**

Using the same group (carrying amount $1,000 million, fair value $700 million):

| Undiscounted cash flows ($m) | Recoverable? | Loss ($m) |
| --- | --- | --- |
| 1,001 | Yes | 0 |
| 999 | No | 300 |

A difference of $2 million in the estimate changes the outcome from no loss to a loss of $300 million. The test is therefore highly sensitive to assumptions about the primary asset's life, growth, margins, and terminal cash flows around the threshold. The same sensitivity makes the test a forensic focal point.

#### Assets Held for Sale and Disposal (ASC 360-10-45 and 35)

A long-lived asset or disposal group is classified as held for sale when all of the following criteria are met:

- Management with the appropriate authority commits to a plan to sell.
- The asset is available for immediate sale in its present condition, subject only to terms that are usual and customary.
- An active program to locate a buyer and other actions required to complete the plan have been initiated.
- The sale is probable, and transfer is expected to qualify for recognition as a completed sale within one year (with limited exceptions).
- The asset is being actively marketed at a price reasonable in relation to its current fair value.
- It is unlikely that significant changes to the plan will be made or that it will be withdrawn.

Measurement and consequences:

- The asset (or disposal group) is measured at the lower of its carrying amount and fair value less costs to sell, and a loss is recognized for any write-down.
- Depreciation and amortization cease while the asset is held for sale.
- Subsequent increases in fair value less costs to sell are recognized as gains, but only up to the cumulative loss previously recognized (ASC 360-10-35-40). This differs from assets held and used, where restoration is prohibited.
- Long-lived assets to be abandoned continue to be classified as held and used until disposed of, with depreciation estimates revised to reflect the shortened life.
- Whether the disposal qualifies as discontinued operations is determined under ASC 205-20 (a disposal representing a strategic shift with a major effect on operations and financial results).

**Example 3: Held-for-Sale Measurement and Recovery**

An asset group has a carrying amount of $500 million when classified as held for sale. Costs to sell are $30 million.

| Scenario | Fair value ($m) | Fair value less costs to sell ($m) | Measurement |
| --- | --- | --- | --- |
| Classification date | 540 | 510 | Lower of 500 and 510 = **500**, no loss |
| Later decline | 480 | 450 | Write down to 450, loss of 50 |
| Partial recovery | 510 | 480 | Gain of 30 (up to cumulative loss of 50), carrying amount 480 |
| Full recovery | 560 | 530 | Gain of 20 more, limited so cumulative gain does not exceed the 50 loss, carrying amount 500 |

#### Presentation and Disclosure (ASC 360-10-45 and 50)

- An impairment loss on assets held and used is included in income from continuing operations before income taxes, normally as a component of operating income.
- Disclosures for each period in which a loss is recognized include a description of the impaired asset and the facts and circumstances, the amount of the loss and the caption in which it is aggregated, the method(s) used to determine fair value, and the segment affected (where applicable).

### Impairment of Intangible Assets (ASC 350-30)

#### Finite-Lived Intangible Assets

Finite-lived intangibles are amortized over their useful lives and are tested for impairment under the ASC 360-10 model (triggering events, undiscounted recoverability, then fair value), together with the other assets in their asset group. The useful life and amortization pattern are reassessed each period.

#### Indefinite-Lived Intangible Assets

Indefinite-lived intangibles (for example, certain trade names, acquired in-process research and development before completion or abandonment) are not amortized. They are tested for impairment annually, and between annual tests when events or circumstances indicate it is more likely than not (greater than 50 percent) that the asset is impaired.

- **Qualitative option.** An entity may first assess qualitative factors to determine whether it is more likely than not that the asset is impaired. If not, no quantitative test is required.
- **Quantitative test.** The carrying amount is compared to the fair value. If the carrying amount exceeds fair value, the loss equals the excess.
- No reversal of the loss is permitted.
- An asset whose useful life is reassessed as finite begins to be amortized and is tested under ASC 360-10 thereafter.

**Example 4: Indefinite-Lived Trade Name**

A trade name has a carrying amount of $200 million and a fair value of $160 million. The loss is $40 million, the new carrying amount is $160 million, and the asset is not amortized. The loss is recognized before long-lived assets and goodwill in the same reporting unit are tested.

### Goodwill Impairment (ASC 350-20)

#### Basic Model

Goodwill is not amortized under the default model. It is tested for impairment at the reporting unit level annually and between annual tests when events indicate possible impairment.

#### Reporting Units

A reporting unit is an operating segment or one level below an operating segment (a component). A component is a reporting unit if it is a business for which discrete financial information is available, segment management regularly reviews its operating results, and it has economic characteristics different from other components of the segment. Components with similar economic characteristics may be aggregated.

**Assignment of goodwill.** Acquired goodwill is assigned to the reporting units expected to benefit from the synergies of the business combination, whether or not other acquired assets and liabilities are assigned to them. Assets and liabilities are assigned to a reporting unit if they are employed in its operations and are considered in determining its fair value.

**Reorganizations.** If the composition of reporting units changes, goodwill is reassigned to the affected units using a relative fair value approach, and goodwill is tested before and after the change.

#### Timing of Tests

- **Annual test:** Performed at the same time every year. Different reporting units may be tested at different dates, provided each is tested consistently.
- **Interim test:** Required if an event or circumstance makes it more likely than not that the fair value of a reporting unit is below its carrying amount.

**Qualitative factors (ASC 350-20-35-3C) include:**

- Macroeconomic conditions (deterioration in general economic conditions, limited access to capital, exchange rate effects)
- Industry and market considerations (a deterioration in the environment, increased competition, regulatory or political developments)
- Cost factors that have a negative effect on earnings
- Overall financial performance (negative or declining cash flows, declining revenue or earnings compared with prior periods and projections)
- Entity-specific events (changes in management, key personnel, strategy, customers, or litigation)
- Events affecting a reporting unit (a change in composition or carrying amount of net assets, an expected sale, or a loss of a significant portion)
- A sustained decrease in share price, considered both in absolute terms and relative to peers

#### Qualitative Assessment (Step 0)

An entity may first assess qualitative factors to determine whether it is more likely than not that the fair value of a reporting unit is below its carrying amount.

- If not more likely than not, no quantitative test is needed for that unit.
- An entity may bypass the qualitative assessment for any reporting unit in any period and proceed directly to the quantitative test, and may resume it in a later period.

The qualitative assessment requires evidence and weighting of positive and negative factors, plus consideration of the most recent quantitative test headroom. An unsupported conclusion built on stale headroom is a common weakness.

#### Quantitative Test (Single Step, ASU 2017-04)

$$\text{Loss} = \min\big(G_{RU},\; \max(0,\; CA_{RU} - FV_{RU})\big)$$

Where $G_{RU}$ is the goodwill assigned to the reporting unit, $CA_{RU}$ is its carrying amount (including goodwill), and $FV_{RU}$ is its fair value.

- The loss is limited to the goodwill balance. If the shortfall exceeds goodwill, the excess is not a goodwill impairment, though it should prompt reconsideration of whether other assets are impaired.
- The hypothetical purchase price allocation that previously formed the second step is eliminated.
- A reporting unit with a zero or negative carrying amount does not fail the test, but the entity discloses the reporting units with zero or negative carrying amounts and the goodwill assigned to them.

#### Income Tax Effects (ASC 350-20-35-8B)

An entity considers income tax effects from any tax-deductible goodwill on the carrying amount of the reporting unit when measuring the loss, if applicable. A goodwill write-down reduces a related deferred tax liability, which increases the net carrying amount, so the impairment and the deferred tax change are interdependent. Under a simplified assumption that the deferred tax liability falls by $t \times L$ when goodwill is written down by $L$, the loss satisfies:

$$L = \frac{CA_{RU} - FV_{RU}}{1 - t}\quad\text{(capped at } G_{RU}\text{)}$$

The result depends on the tax basis of the goodwill and the pattern of deferred tax balances, so the actual computation may vary.

**Example 5: Quantitative Test, Loss Cap, and Tax Effect**

A reporting unit has a carrying amount of $850 million, including $200 million of goodwill.

| Scenario | Fair value ($m) | Shortfall ($m) | Loss recognized ($m) | Goodwill remaining ($m) |
| --- | --- | --- | --- | --- |
| A | 780 | 70 | 70 | 130 |
| B | 600 | 250 | 200 (capped at goodwill) | 0 |
| C (tax effect, $t = 25\%$, simplified) | 780 | 70 | $70 / 0.75 \approx 93.3$ | 106.7 |

**Example 6: Why the Order of Testing Matters**

A reporting unit has a carrying amount of $1,200 million, comprising $900 million of other net assets and $300 million of goodwill. A long-lived asset group within the unit fails its recoverability test and is written down by $50 million. The fair value of the reporting unit is $1,000 million.

| Sequence | Long-lived asset loss ($m) | Carrying amount tested ($m) | Goodwill loss ($m) | Total losses ($m) |
| --- | --- | --- | --- | --- |
| Required order (long-lived assets first) | 50 | 1,150 | $\min(300,\;150) = 150$ | **200** |
| Incorrect order (goodwill first) | 50 | 1,200 | $\min(300,\;200) = 200$ | 250 |

The total economic shortfall is $200 million (carrying amount of 1,200 versus fair value of 1,000). Testing goodwill first would overstate total losses by the amount of the long-lived asset loss.

#### Estimating Fair Value of a Reporting Unit

Fair value follows ASC 820. Techniques:

| Approach | Technique | Forensic sensitivity |
| --- | --- | --- |
| Income | Discounted cash flow using market-participant assumptions, projected cash flows, and a discount rate reflecting the risk of the unit | Discount rate, terminal growth, margins, working capital, and capital expenditure assumptions |
| Market | Guideline public company multiples, guideline transactions | Peer selection, multiple adjustments, and control premium |
| Reconciliation | Sum of reporting unit fair values compared with market capitalization | Implied control premium reasonableness |

Reporting unit fair values typically include significant unobservable (Level 3) inputs. Many entities weight income and market approaches.

$$\text{Implied control premium} = \frac{\sum FV_{RU} - \text{Net debt and other adjustments}}{\text{Market capitalization}} - 1$$

**Example 7: Sensitivity of Fair Value to the Discount Rate**

Using a simplified perpetuity model $FV = FCF_1 / (r - g)$ for a reporting unit with a carrying amount of $600 million and $FCF_1 = \$40$ million:

| Scenario | Discount rate | Growth | Fair value ($m) | Headroom or loss |
| --- | --- | --- | --- | --- |
| Base | 9.0% | 3.0% | 666.7 | 11.1% headroom |
| Higher rate | 10.0% | 3.0% | 571.4 | Loss of 28.6 |
| Aggressive | 8.5% | 4.0% | 888.9 | 48.1% headroom |

The break-even discount rate at 3% growth is $r^* = g + FCF_1/CA = 0.03 + 40/600 \approx 9.67\%$. Roughly a one-percentage-point change flips the result.

#### Disposals and Held for Sale

- When a reporting unit or a portion of one is disposed of, goodwill is included in the carrying amount of the business when determining the gain or loss on disposal. If the business is part of a reporting unit, goodwill is allocated on the basis of the relative fair values of the business disposed of and the portion of the reporting unit retained. The retained unit is tested for impairment after the allocation.
- Goodwill assigned to a disposal group classified as held for sale is included in the carrying amount of the disposal group when applying the lower-of measurement.

#### Interim Reporting

Impairment charges are recognized in the interim period in which they are identified. Goodwill and long-lived asset impairments recognized in an interim period are not reversed in later periods.

#### Equity Method Investments (Contrast)

The basis difference attributable to goodwill in an equity method investment is not amortized and is not tested separately for impairment. Instead, the investment as a whole is tested under ASC 323-10 for a decline in value that is other than temporary.

#### Presentation and Disclosure

- Goodwill is presented as a separate line item on the balance sheet, and the aggregate impairment loss is presented as a separate line item within operating income (unless related to a discontinued operation).
- Disclosures include a reconciliation of changes in the carrying amount of goodwill by reportable segment (gross amount and accumulated impairment losses), and, for each impairment, a description of the facts and circumstances, the amount of the loss, and the method of determining fair value.
- For SEC registrants, the critical accounting estimates discussion in Management's Discussion and Analysis commonly addresses reporting units at risk of failing, the key assumptions, and sensitivity. The SEC staff frequently comments on the sufficiency of these disclosures.

### Private Company and Not-for-Profit Alternatives

Entities that are not public business entities may elect accounting alternatives developed through the Private Company Council process. These alternatives affect goodwill testing, not the ASC 360 long-lived asset model.

| Guidance | Alternative | Key terms |
| --- | --- | --- |
| ASU 2014-02 | Amortize goodwill | Straight-line over 10 years or less (shorter if demonstrated); test only on triggering events, at the entity or reporting unit level (election); loss is the lesser of the excess of carrying amount over fair value and the goodwill balance |
| ASU 2014-18 | Separate recognition of intangibles | Do not separately recognize noncompetition agreements and customer-related intangibles that cannot be sold or licensed independently from other assets; requires adopting the goodwill amortization alternative |
| ASU 2021-03 | Triggering event evaluation | Evaluate goodwill triggering events only at the end of the reporting period (including interim period ends where interim statements are issued) |

Elections are accounting policies, and reversing one is a change in accounting principle requiring preferability. An entity that becomes a public business entity cannot apply the alternatives in financial statements subject to public business entity requirements.

### Comparison with IFRS (IAS 36)

| Feature | U.S. GAAP | IFRS (IAS 36) |
| --- | --- | --- |
| Long-lived assets: test | Two steps: undiscounted recoverability, then fair value | One step: carrying amount versus recoverable amount |
| Long-lived assets: measurement basis | Fair value (market participant) | Higher of fair value less costs of disposal and value in use (entity-specific) |
| Goodwill unit | Reporting unit | Cash-generating unit or group, not larger than an operating segment |
| Goodwill annual test | Annual, with optional qualitative assessment | Annual, with no qualitative bypass |
| Loss allocation | Pro rata to long-lived assets (goodwill tested separately afterward) | Goodwill first, then pro rata to other assets |
| Reversal of losses | Prohibited (assets held and used and goodwill) | Permitted for assets other than goodwill, up to the cap; prohibited for goodwill |
| Held for sale | Lower of carrying amount and fair value less costs to sell; gains up to cumulative losses | Lower of carrying amount and fair value less costs of disposal (IFRS 5) |
| Discount rate in value in use | Not applicable (fair value) | Pre-tax rate |
| Non-controlling interest in goodwill | Full goodwill only | Full or partial goodwill |

### Forensic Accounting Perspective

Impairment accounting under U.S. GAAP creates distinctive manipulation opportunities because of the lenient recoverability screen, judgment-heavy grouping, and fair value inputs.

#### Red Flags and Procedures

| Red flag | Mechanism | Forensic procedure |
| --- | --- | --- |
| Aggressive asset grouping | Profitable assets grouped with loss-making ones so the aggregate passes recoverability | Compare asset group boundaries to how cash flows are generated, internal reporting, and prior-period groups |
| Overstated undiscounted cash flows | Optimistic projections, an inflated primary asset life, or inclusion of capital-expenditure-enhanced cash flows | Back-test forecasts against actuals; compare the primary asset life to the depreciation policy; confirm exclusion of service-potential-enhancing spend |
| Avoided triggering events | Continued operating losses, closures, or idle capacity without testing | Mine internal data for losses, utilization, litigation, regulatory actions, and board discussions |
| Qualitative assessment as a shield | Reliance on headroom from an old test with no updated support | Compare qualitative conclusions to current performance and market data; recompute quantitative results |
| Reporting unit structuring | Goodwill assigned to units with high headroom, or weak units combined with strong ones | Review reporting unit identification, segment alignment, and changes around test dates |
| Discount rate and growth manipulation | Understated discount rates or high terminal growth to prop up fair value | Rebuild the discount rate, compare to peers and market conditions, and run sensitivity and break-even analysis |
| Fair value inconsistent with market | Sum of reporting unit values far exceeds market capitalization | Perform the implied control premium reconciliation |
| Big bath | Large write-offs timed with management changes, restructurings, or poor years | Compare impairment timing to leadership turnover, guidance changes, and earnings trends |
| Post-impairment earnings benefit | A write-down lowers future depreciation and amortization, improving later earnings | Compare post-impairment margins to pre-impairment trends; examine the use of the new cost basis |
| Inconsistent assumptions | The impairment forecasts exceed the budgets used for covenants, incentives, or guidance | Compare forecast sets across purposes |
| Disclosure gaps | Omitted headroom, key assumptions, or at-risk reporting units | Compare disclosures to SEC staff expectations and to peers |

**Analytic metrics.**

$$\text{Goodwill intensity} = \frac{\text{Goodwill}}{\text{Total assets}}
\qquad
\text{Headroom} = \frac{FV_{RU} - CA_{RU}}{CA_{RU}}
\qquad
\text{Recoverability margin} = \frac{\sum UCF}{CA} - 1$$

A recoverability margin near zero, or a market-to-book ratio below 1.0 with unimpaired goodwill, warrants deeper investigation.

**Illustrative cases.** AOL Time Warner recorded goodwill write-downs of roughly $99 billion in 2002 in connection with adopting the impairment-only goodwill model, an example of acquisition overpayment capitalized as goodwill. Hewlett-Packard's 2012 write-down of about $8.8 billion on its Autonomy acquisition, with the company attributing a large portion to alleged accounting improprieties at the target, illustrates the link between purchase accounting and fraud allegations. Outcomes and characterizations differ by proceeding, so consult primary sources for any specific matter.

**Auditing context.** Standards governing the audit of accounting estimates and fair value measurements, such as PCAOB AS 2501 for audits of issuers, require the auditor to evaluate management's methods, significant assumptions, and data. Forensic reviewers frequently reuse the same framework to challenge the reasonableness of impairment assumptions.

### Current Standard-Setting Developments (as of November 2026)

**Goodwill.** The FASB added a project on the subsequent accounting for goodwill to its technical agenda in October 2018 and removed it in June 2022. In January 2025 the Board issued an agenda consultation asking what cost-beneficial improvements to goodwill accounting should be considered. Thirty-one respondents commented on goodwill and held mixed views. Suggestions included requiring or permitting amortization, extending the private company alternative to all companies, immediately expensing goodwill, changing testing requirements, and improving disclosures. The Board directed its staff to perform additional research on simplifying goodwill accounting by requiring impairment testing only upon a triggering event and by allowing goodwill to be tested at the operating segment level. That research had not been brought back to the Board as of the cited June 2026 staff materials, and the default impairment-only model remained unchanged. [Speculation: an eventual amendment could resemble elements of the existing private company alternatives, but the outcome is unknown.] [fasb removes project on subsequent accounting for goodwill from technical agenda +2](https://global-www.bdo.global/en-gb/news/ifrs-news/fasb-removes-project-on-subsequent-accounting-for-goodwill-from-technical-agenda)

**Internal-use software (long-lived asset interaction).** ASU 2025-06 removes all references to software development stages in ASC 350-40 and replaces them with a capitalization threshold based on management authorization and funding and whether it is probable that the project will be completed and used as intended, considering significant development uncertainty. It is effective for all entities, public and private, for annual reporting periods beginning after December 15, 2027, and interim periods within those years. Entities may adopt using prospective, modified, or retrospective methods, and the ASU directs capitalized internal-use software to the property, plant and equipment disclosure requirements. Because capitalized software is a long-lived asset tested under ASC 360-10, changes to what is capitalized change the carrying amount of the asset groups to which the software belongs, and therefore the recoverability and impairment outcomes. [What ASU 2025-06 Changes for Internal-Use Software Accounting +2](https://www.claconnect.com/en/resources/articles/26/internal-use-software)

### Documentation Checklist

- Asset group identification memoranda, with the primary asset and rationale
- Indicator assessment each reporting period, with evidence for each ASC 360-10-35-21 category
- Cash flow projections, supporting budgets, the primary asset life, and the exclusion of enhancement spend
- Fair value valuation reports, assumptions, and specialist qualifications
- Reporting unit identification, goodwill assignment, and reorganization reallocations
- Qualitative assessment memoranda, with evidence supporting each factor
- Quantitative goodwill test, with discount rate build-up, terminal growth support, and sensitivity
- Market capitalization reconciliation and the implied control premium
- Order-of-testing documentation, including losses recognized before the goodwill test
- Tax effects of deductible goodwill
- Disclosure drafting, including critical accounting estimates for SEC registrants

### Common Pitfalls

- Assuming a low fair value alone requires an impairment, when the undiscounted recoverability test may pass
- Discounting cash flows in the recoverability step
- Using market participant assumptions in the recoverability step, where entity-specific assumptions apply
- Including cash flows from enhancements that increase the service potential of the asset group
- Allocating an asset group loss to goodwill or reducing an asset below its determinable fair value
- Testing goodwill before long-lived assets and indefinite-lived intangibles
- Reversing an impairment loss on an asset held and used or on goodwill
- Overlooking the held-for-sale exception, which permits gains up to the cumulative loss
- Ignoring the tax effect of tax-deductible goodwill in the loss measurement
- Failing to disclose reporting units with zero or negative carrying amounts
- Applying a private company alternative in a public business entity's financial statements
- Skipping a goodwill interim test after an event, relying only on the annual test

**Key Points**

- U.S. GAAP uses a two-step model for long-lived assets held and used: an undiscounted recoverability test followed by a fair value measurement of the loss. Goodwill and indefinite-lived intangibles use a fair-value-based comparison.
- The recoverability test is lenient and produces a cliff effect: small changes in cash flow estimates can switch the outcome from no loss to a large loss.
- Long-lived asset groups are tested only when triggering events exist, while goodwill and indefinite-lived intangibles are tested at least annually.
- Within a reporting unit, assets are tested in order: other-Topic assets, indefinite-lived intangibles, long-lived assets, and goodwill.
- The goodwill loss is the excess of the reporting unit's carrying amount over fair value, capped at the goodwill assigned, with tax effects considered.
- Impairment losses on assets held and used and on goodwill are never reversed, while held-for-sale assets may be written back up to the cumulative loss.
- Private companies may elect goodwill amortization, relief from recognizing certain intangibles, and period-end triggering event evaluation.
- Forensic risk concentrates in asset grouping, reporting unit design, forecast and discount rate assumptions, qualitative assessments, and the timing of write-offs.
- The FASB has not changed the default goodwill model, and its research was directed toward triggering-event-only testing and operating-segment-level testing.

**Conclusion**

U.S. GAAP impairment accounting is a layered system in which the unit of account, the order of testing, and the choice of test (undiscounted recoverability versus fair value) determine whether and when a loss is recognized. Because the models depend on forecasts, grouping decisions, and Level 3 fair values, they reward careful documentation and invite manipulation. Practitioners and forensic examiners need to understand the mechanics, the cliff effects, and the interplay between tests so that they can distinguish sound judgment from bias.

**Related Topics**

- Fair value measurement under ASC 820 and valuation of reporting units
- Business combinations under ASC 805 and the assignment of goodwill
- Segment reporting under ASC 280 and reporting unit identification
- Impairment testing under IAS 36 and cash-generating units
- Right-of-use asset impairment and asset groups containing lease liabilities (ASC 842)
- Accounting for internal-use software and the probable-to-complete threshold
- Disposal groups, held-for-sale classification, and discontinued operations (ASC 205-20)
- Income tax accounting for deductible goodwill (ASC 740)
- Equity method investments and other-than-temporary impairment (ASC 323)
- Earnings management through restructuring charges and big-bath impairments
- SEC comment letters and enforcement themes on impairment disclosures
- The FASB agenda on subsequent accounting for goodwill