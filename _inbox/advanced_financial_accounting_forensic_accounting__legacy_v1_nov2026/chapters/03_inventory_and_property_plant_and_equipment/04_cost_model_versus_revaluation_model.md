## Cost Model versus Revaluation Model


The cost model and the revaluation model are the two permitted accounting policies under IAS 16 for measuring property, plant, and equipment (PP&E) after initial recognition. Under the cost model, an asset is carried at cost less accumulated depreciation and accumulated impairment losses. Under the revaluation model, an asset whose fair value can be measured reliably is carried at its revalued amount, which is its fair value at the revaluation date less subsequent accumulated depreciation and subsequent accumulated impairment losses. The same choice exists for intangible assets under IAS 38 (with a stricter active-market requirement) and, in a different form, for investment property under IAS 40 (cost model or fair value model through profit or loss). US GAAP (ASC 360) prohibits revaluation of PP&E upward and permits only the cost model, with write-downs for impairment.

### Conceptual Foundation

**Key Points**

- The policy is chosen by **class** of PP&E (for example land, buildings, machinery, vessels, aircraft, motor vehicles, office equipment). It cannot be chosen asset by asset within a class.
- If a class is revalued, all items in that class must be revalued at the same time, to prevent selective revaluation and the reporting of a mixture of costs and values at different dates. Revaluation of a class may be performed on a rolling basis if the revaluation is completed within a short period and the revaluations are kept up to date.
- Revaluation must be performed with sufficient regularity that the carrying amount does not differ materially from fair value at the end of the reporting period. Frequency depends on the volatility of the fair value of the items.
- Upward revaluations are generally recognized in other comprehensive income (OCI) and accumulated in equity as revaluation surplus. Downward revaluations are generally recognized in profit or loss, except to the extent they reverse an existing surplus on the same asset.
- Fair value is measured under IFRS 13, which is a market-participant, exit-price measure, and is distinct from entity-specific measures such as value in use.
- Revaluation affects reported equity, gearing ratios, return on assets, depreciation, and deferred tax, but does not create distributable cash.
- Adopting the revaluation model for the first time is treated as a revaluation under IAS 16 and not as a change in accounting policy under IAS 8, so it is applied prospectively.

### Governing Standards

| Dimension | IFRS (IAS 16, IAS 36, IFRS 13, IAS 12) | US GAAP (ASC 360, ASC 820, ASC 740) |
| --- | --- | --- |
| Permitted subsequent measurement for PP&E | Cost model or revaluation model, by class | Historical cost model only |
| Upward revaluation | Permitted; surplus in OCI (reversal of prior loss through profit or loss) | Prohibited |
| Downward revaluation | Permitted; through profit or loss unless it reverses an existing surplus | Not applicable, except through impairment |
| Impairment | IAS 36 recoverable amount test; reversal permitted (except goodwill) | ASC 360-10 recoverability then fair value test; reversal prohibited for held-and-used assets |
| Fair value hierarchy | IFRS 13 Levels 1, 2, and 3 | ASC 820 Levels 1, 2, and 3 |
| Revaluation frequency | Sufficiently regular to avoid material difference | Not applicable |
| Treatment of accumulated depreciation on revaluation | Eliminated against gross amount or proportionally restated | Not applicable |
| Transfer of surplus to retained earnings | Permitted on use, disposal, or derecognition; not through profit or loss | Not applicable |
| Investment property | IAS 40 permits cost or fair value through profit or loss | Generally cost model; fair value through earnings only for specified entity types |
| Intangible assets | Revaluation only with an active market (IAS 38) | Cost model only |
| Biological assets and agricultural produce | Fair value less costs to sell (IAS 41) | Generally cost, with industry exceptions |

Behavior may vary by standard version, jurisdiction, industry guidance, and entity-specific policy elections.

### Model Comparison

| Attribute | Cost Model | Revaluation Model |
| --- | --- | --- |
| Carrying amount | Cost less accumulated depreciation and impairment | Fair value at revaluation date less subsequent depreciation and impairment |
| Measurement effort | Low; no periodic valuation | High; periodic fair value measurement, often by external valuers |
| Balance sheet currency | Reflects historical prices, can understate assets in inflationary or rising-price environments | Reflects current values, closer to economic value |
| Depreciation charge | Based on historical cost | Based on revalued carrying amount, so it increases after an upward revaluation |
| Income volatility | Low; impairment is the main source of volatility | Higher where downward revaluations are charged to profit or loss |
| Equity volatility | Low | Higher because of revaluation surplus movements in OCI |
| Comparability across entities | Comparable within a framework but affected by asset age | Reduced where entities use different policies; improved where fair values are market-based |
| Susceptibility to estimation bias | Useful life, residual value, and impairment estimates | Valuation inputs, unobservable assumptions at Level 3, and selection of valuers |
| Disclosure burden | Moderate | Extended (valuation techniques, inputs, hierarchy level, surplus reconciliation, cost-model equivalent carrying amount) |
| Tax effect | Deferred tax usually from accelerated tax depreciation | Additional deferred tax on revaluation surplus, with the charge going to OCI |

### Decision Flow

```mermaid
flowchart TD
    A["Class of PP&E after initial recognition"] --> B{"Reporting framework"}
    B -->|"US GAAP"| C["Cost model only"]
    B -->|"IFRS"| D{"Policy choice for the class"}
    D -->|"Cost model"| E["Carry at cost less accumulated depreciation and impairment"]
    D -->|"Revaluation model"| F{"Can fair value be measured reliably?"}
    F -->|"No"| E
    F -->|"Yes"| G["Revalue entire class at same time or on rolling basis"]
    G --> H{"Fair value above carrying amount?"}
    H -->|"Yes"| I{"Prior loss on same asset in profit or loss?"}
    I -->|"Yes"| J["Credit profit or loss up to prior loss, remainder to OCI surplus"]
    I -->|"No"| K["Credit OCI revaluation surplus"]
    H -->|"No"| L{"Existing surplus on same asset?"}
    L -->|"Yes"| M["Debit OCI surplus first, remainder to profit or loss"]
    L -->|"No"| N["Debit profit or loss"]
    E --> O["Test for impairment under IAS 36 or ASC 360"]
    J --> P["Depreciate revalued amount over remaining life"]
    K --> P
    M --> P
    N --> P
    P --> Q["Reassess fair value each period; revalue when material difference arises"]
```

### Core Formulas

**Depreciable amount and straight-line depreciation (cost model)**

$$D_t = \frac{C - RV}{n}$$

where $C$ is cost, $RV$ is residual value, and $n$ is useful life.

**Carrying amount before revaluation**

$$CA_{pre} = C - AD$$

where $AD$ is accumulated depreciation at the revaluation date.

**Revaluation adjustment**

$$\Delta = FV - CA_{pre}$$

A positive $\Delta$ is an upward revaluation, and a negative $\Delta$ is a downward revaluation.

**Depreciation after revaluation (straight-line)**

$$D_{post} = \frac{FV - RV_{new}}{n_{remaining}}$$

**Revaluation surplus transfer to retained earnings (permitted, as the asset is used)**

$$Transfer = D_{revalued} - D_{historical\ cost}$$

where $D_{revalued}$ is depreciation based on the revalued carrying amount and $D_{historical\ cost}$ is depreciation that would have been charged on the original cost basis.

**Deferred tax on revaluation surplus**

$$DTL = \Delta \times t$$

where $t$ is the enacted tax rate expected to apply when the temporary difference reverses. The deferred tax charge follows the item that gave rise to it, so it is recognized in OCI against the surplus.

### Accounting Mechanics of Revaluation

**Treatment of accumulated depreciation on the revaluation date**

IAS 16.35 allows two approaches.

1. **Restate proportionately.** The gross carrying amount is adjusted in a manner consistent with the revaluation of the carrying amount, and accumulated depreciation is adjusted so that the net amount equals fair value. This approach is often used when assets are revalued by indexation.
2. **Eliminate against gross carrying amount.** Accumulated depreciation is netted against the gross carrying amount, and the net amount is restated to fair value. This approach is often used for buildings.

**Surplus and loss rules**

| Situation | Recognition |
| --- | --- |
| First upward revaluation of an asset | Credit OCI (revaluation surplus in equity) |
| Upward revaluation reversing a previous loss on the same asset taken to profit or loss | Credit profit or loss to the extent of the previous loss; any excess to OCI |
| First downward revaluation of an asset | Debit profit or loss |
| Downward revaluation of an asset with an existing surplus | Debit OCI to the extent of the existing surplus; any excess to profit or loss |
| Netting across assets | Not permitted; the surplus and loss are tracked asset by asset |

**Transfer of the surplus**

The revaluation surplus may be transferred directly to retained earnings when the asset is derecognized, or progressively as the asset is used. The transfer does not pass through profit or loss. The transfer on derecognition equals the whole surplus remaining on the asset, and the progressive transfer equals the difference between depreciation on the revalued carrying amount and depreciation on the original cost.

### Worked Examples

**Example 1: Cost Model Baseline**

All amounts are in USD. A building is acquired on 1 January Year 1 for 5,000,000. It has a 50-year life, no residual value, and straight-line depreciation.

$$D = \frac{5000000}{50} = 100000$$

At 31 December Year 3: accumulated depreciation is 300,000, so the carrying amount is 4,700,000.

**Example 2: Upward Revaluation with Elimination of Accumulated Depreciation**

Using Example 1, the entity adopts the revaluation model for buildings at 31 December Year 3. Fair value is determined by an independent valuer at 6,000,000. Remaining life is 47 years and residual value is zero.

$$\Delta = 6000000 - 4700000 = 1300000$$



```
Dr  Accumulated Depreciation - Building          300,000
    Cr  Building (gross)                                   300,000
    (elimination of accumulated depreciation against gross cost)

Dr  Building (gross)                           1,300,000
    Cr  Revaluation Surplus (OCI)                        1,300,000
    (restatement to fair value of 6,000,000)

Dr  Revaluation Surplus (OCI)                    260,000
    Cr  Deferred Tax Liability                             260,000
    (deferred tax at an assumed 20 percent rate: 1,300,000 x 20 percent)
```

Net surplus in equity after tax: 1,040,000.

Depreciation in Year 4:

$$D_{post} = \frac{6000000}{47} \approx 127660$$

**Output**

| Item | Before revaluation | After revaluation |
| --- | --- | --- |
| Carrying amount | 4,700,000 | 6,000,000 |
| Annual depreciation | 100,000 | 127,660 |
| Revaluation surplus in equity (net of tax) | 0 | 1,040,000 |

**Example 3: Transfer of Surplus to Retained Earnings**

Continuing Example 2, in Year 4 the entity elects the progressive transfer. Depreciation on the revalued amount is 127,660, and depreciation on the original cost would have been 100,000 (computed on the original basis, assuming the same remaining useful life and rounding for illustration).

$$Transfer = 127660 - 100000 = 27660$$



```
Dr  Revaluation Surplus (OCI)                     27,660
    Cr  Retained Earnings                                   27,660
```

A related transfer of the deferred tax portion also applies where deferred tax was recognized on the surplus. [Inference] The tax effect of the transfer is typically 20 percent of 27,660, which is 5,532, released from the deferred tax liability and reflected in equity. The precise mechanics depend on the jurisdiction's tax rules and the entity's tax base.

**Example 4: Downward Revaluation with Existing Surplus**

At 31 December Year 5, the building has a carrying amount of 5,745,000 (illustrative) and a remaining revaluation surplus of 1,250,000 (illustrative, gross). Fair value falls to 4,900,000.

$$\Delta = 4900000 - 5745000 = -845000$$

The decline is smaller than the surplus balance, so it is charged entirely to OCI.



```
Dr  Revaluation Surplus (OCI)                    845,000
    Cr  Building                                             845,000
```

If the fair value had instead fallen to 4,300,000 ($\Delta = -1445000$), the first 1,250,000 would be debited to OCI, and the remaining 195,000 to profit or loss.

**Example 5: Reversal of a Prior Loss Followed by a Surplus**

A machine has a carrying amount of 800,000. At the end of Year 1 it is revalued downward to 650,000 and the 150,000 loss goes to profit or loss because no surplus exists. At the end of Year 2 (ignoring depreciation for simplicity), fair value rises to 900,000.

$$\Delta_{Year 2} = 900000 - 650000 = 250000$$



```
Dr  Machine                                       250,000
    Cr  Revaluation Gain (profit or loss)                   150,000
    Cr  Revaluation Surplus (OCI)                           100,000
```

The first 150,000 reverses the previous loss through profit or loss, and the excess of 100,000 is credited to OCI.

**Example 6: Impairment of a Revalued Asset**

For a revalued asset, an impairment loss is treated as a revaluation decrease under IAS 16 and is first charged to the surplus relating to that asset. A building has a carrying amount of 6,000,000 and a revaluation surplus of 900,000. The recoverable amount is 5,400,000 (the higher of fair value less costs of disposal and value in use).

Impairment loss: $6000000 - 5400000 = 600000$, charged against the surplus (OCI), leaving a surplus of 300,000. Where fair value less costs of disposal is the recoverable amount and disposal costs are negligible, the revaluation model assumption is generally that the asset is not materially impaired, though behavior may vary with the size of disposal costs and whether value in use is lower than fair value.

**Example 7: Impact on Financial Ratios**

A comparative illustration of an entity's results under both policies for a single asset class.

| Metric | Cost model | Revaluation model |
| --- | --- | --- |
| Total assets | 40,000,000 | 41,300,000 |
| Total equity | 18,000,000 | 19,040,000 |
| Total liabilities | 22,000,000 | 22,260,000 |
| Debt-to-equity | 1.22 | 1.17 |
| Depreciation expense | 2,000,000 | 2,127,660 |
| Operating profit | 5,000,000 | 4,872,340 |

Revaluation increases assets, equity (net of deferred tax), and depreciation, and decreases operating profit and gearing. Entities with covenants tied to gearing or net worth may find the revaluation model attractive, while entities with profit-based covenants or bonuses may find it less attractive, which is one reason policy choice should be examined in a forensic review.

### Fair Value Measurement for Revaluation (IFRS 13)

**Valuation approaches**

| Approach | Application to PP&E |
| --- | --- |
| Market approach | Prices from comparable transactions; common for land and standard vehicles |
| Income approach | Discounted cash flows or capitalized income; used for income-producing properties |
| Cost approach (depreciated replacement cost) | Current cost to replace service capacity, adjusted for obsolescence; common for specialized plant and equipment with no active market |

**Fair value hierarchy**

| Level | Inputs | Typical PP&E example |
| --- | --- | --- |
| Level 1 | Quoted prices in active markets for identical items | Rare for PP&E |
| Level 2 | Observable inputs other than Level 1, such as prices for similar assets | Land or standard buildings with comparable transactions |
| Level 3 | Unobservable inputs, such as entity-specific assumptions | Specialized plant, industrial facilities, infrastructure assets |

IAS 16 notes that the fair value of land and buildings is usually determined from market-based evidence by professionally qualified valuers, and that the fair value of plant and equipment is usually its market value determined by appraisal. For specialized items without market evidence, depreciated replacement cost may be used.

**Highest and best use**

Fair value under IFRS 13 assumes the asset's highest and best use from the perspective of market participants. This can differ from the entity's current use. For example, a factory site in an area rezoned for residential use may have a higher fair value than the carrying amount based on its current industrial use. The entity must consider physically possible, legally permissible, and financially feasible uses.

### Presentation and Disclosure

**Revaluation model disclosures (IAS 16.77)**

- The effective date of the revaluation.
- Whether an independent valuer was involved.
- For each revalued class, the carrying amount that would have been recognized had the assets been carried under the cost model.
- The revaluation surplus, including the movement for the period and any restrictions on the distribution of the balance to shareholders.

**Fair value disclosures (IFRS 13)**

- The level in the fair value hierarchy.
- Valuation techniques and inputs for Level 2 and Level 3 measurements.
- Quantitative information on significant unobservable inputs for Level 3.
- A reconciliation of Level 3 opening to closing balances.
- Sensitivity of the measurement to changes in unobservable inputs.

**Presentation**

- Revaluation surplus is shown as a separate component of equity.
- Changes in the revaluation surplus are shown in OCI under items that will not be reclassified to profit or loss.
- Deferred tax relating to the surplus is shown in OCI or within the related OCI item.

### Tax and Distributable Reserve Considerations

- A revaluation surplus is usually not a realized profit, and in many jurisdictions it cannot be distributed as a dividend until realized. Rules depend on company law and vary by jurisdiction.
- Revaluation creates a taxable temporary difference where the tax base is not adjusted, giving rise to a deferred tax liability. The rate used depends on whether recovery of the carrying amount is expected through use (income tax) or sale (capital gains tax).
- Land is not depreciated, so recovery is generally presumed to be through sale and the capital gains rate applies, where one exists.
- Tax treatment should be confirmed against local law.

### Forensic Accounting Perspective

Revaluation involves management judgment, external valuer selection, and unobservable inputs, which makes it a focus of financial statement analysis. The cost model is also manipulable through depreciation and impairment estimates, but the revaluation model adds a distinct set of risks.

**Manipulation schemes**

| Scheme | Mechanism | Effect |
| --- | --- | --- |
| Selective revaluation | Revaluing only assets that have risen in value, or only classes with gains | Overstated equity and asset base |
| Valuer shopping | Engaging valuers who produce higher values, or instructing them with biased assumptions | Inflated carrying amounts |
| Aggressive Level 3 inputs | Optimistic capitalization rates, rent growth, or occupancy assumptions | Overstated fair value |
| Highest-and-best-use claims | Asserting a rezoning or redevelopment potential that is not realistic | Inflated land and building values |
| Timing of revaluation | Revaluing before covenant tests or capital raising and deferring downward revaluation | Improved leverage ratios and net worth |
| Related-party valuation | Valuation based on transactions between related parties | Overstated values not at arm's length |
| Circular transactions | Transfers of assets between related entities to set a higher "market" price | Artificial fair value evidence |
| Netting across assets | Offsetting downward revaluations against surplus on other assets in the same class | Understated losses in profit or loss |
| Delayed downward revaluation | Failing to update fair value after market decline | Overstated assets and equity |
| Misuse of surplus | Treating surplus as distributable or recycling it to profit or loss | Overstated earnings or improper dividends |
| Understated depreciation after revaluation | Failing to depreciate the revalued amount over the correct remaining life | Overstated operating profit |
| Gearing management | Switching policy to improve gearing without economic change | Misleading leverage metrics |

Widely reported failures that involved overvalued property, asset valuations, or related-party asset transfers include the Italian dairy group Parmalat and various real estate developers in emerging markets. Details should be verified against primary regulatory and court records before use.

**Red flags and analytics**

$$Revaluation\ Intensity = \frac{Revaluation\ Surplus}{Total\ Equity}$$



$$Surplus\ to\ Asset\ Ratio = \frac{Revaluation\ Surplus}{Revalued\ Gross\ Assets}$$



$$Value\text{-}to\text{-}Cost\ Gap = \frac{Revalued\ Carrying\ Amount - Cost\text{-}Model\ Carrying\ Amount}{Cost\text{-}Model\ Carrying\ Amount}$$

- Revaluation gains reported while operating cash flows and rental income are declining.
- Fair values rising faster than published market indices for the same asset type and location.
- Implied yields or capitalization rates well below those of comparable market evidence.
- A sudden policy change from cost to revaluation shortly before a financing event or covenant test.
- Revaluation limited to a subset of a class, or revaluation dates that differ across items in the same class.
- Valuer changes, or valuers with engagement terms that are contingent on outcomes or that have relationships with management.
- Large Level 3 balances with thin disclosure of inputs and sensitivities.
- Depreciation charge not increasing after a significant upward revaluation.
- Equity or net worth supported primarily by revaluation surplus.
- Frequent related-party transactions in the same asset class.

**Worked Example: Implied Yield Reasonableness Test**

A commercial property is revalued at 50,000,000 based on an income approach. Net operating income (NOI) is 2,500,000. The valuer applied a capitalization rate of 5.0 percent. Comparable market transactions in the same location and asset type indicate capitalization rates of 6.5 to 7.5 percent.

$$FV_{reported} = \frac{NOI}{Cap\ Rate} = \frac{2500000}{0.05} = 50000000$$

Indicative range using market rates:

$$FV_{high} = \frac{2500000}{0.065} \approx 38461538$$



$$FV_{low} = \frac{2500000}{0.075} \approx 33333333$$

**Output**

| Item | Value |
| --- | --- |
| Reported fair value | 50,000,000 |
| Indicative market-based range | 33,333,333 to 38,461,538 |
| Excess over the top of the range | approximately 11,538,462 |
| Excess as a share of reported fair value | approximately 23.1 percent |

[Inference] The result may indicate an aggressive capitalization rate, but a legitimate explanation could include superior tenant covenants, lease terms, or location, so the test should be corroborated with comparable transaction evidence and the valuer's workings.

**Worked Example: Depreciation Reasonableness After Revaluation**

An entity revalues a building from 4,700,000 to 6,000,000 with 47 years of remaining life, so expected depreciation is approximately 127,660. If the entity reports depreciation of 100,000 in the following year, the shortfall is:

$$127660 - 100000 = 27660$$

This understatement overstates operating profit by 27,660 before tax, and suggests depreciation was calculated on the pre-revaluation basis.

**Corroborating procedures**

1. Obtain the policy for each class of PP&E and confirm that the model is applied consistently to the whole class.
2. Verify the independence, competence, and qualifications of the valuer, and obtain engagement letters to identify any outcome-linked fees or scope limitations.
3. Review valuation reports for methodology, inputs, assumptions, and consistency with IFRS 13 and the asset's highest and best use.
4. Compare inputs to independent market data, such as transaction prices, yields, rental indices, and construction cost indices.
5. Recompute revaluation entries, including the treatment of accumulated depreciation, surplus, prior losses, and deferred tax.
6. Test that the surplus is attributed asset by asset and that no netting across assets occurred.
7. Recompute depreciation after revaluation using revised carrying amounts and remaining lives.
8. Verify the timing of revaluations relative to financing events, covenant tests, and management compensation periods.
9. Review related-party transactions and the support for any transaction-based fair value evidence.
10. Evaluate disclosures for completeness, including the cost-model equivalent carrying amount, Level 3 reconciliation, and sensitivities.
11. Perform sensitivity analysis on key assumptions to determine the effect on fair value and equity.
12. Perform a retrospective review comparing prior fair value estimates to actual disposal prices.

### Policy Selection Considerations

**Factors favoring the cost model**

- Low volatility of asset values, or limited reliable fair value evidence.
- Desire to avoid valuation cost and measurement uncertainty.
- Specialized assets without active markets, where Level 3 valuations are expensive and subjective.
- Need to maintain simplicity and comparability with US GAAP reporters.

**Factors favoring the revaluation model**

- Significant appreciation of land and buildings that makes cost carrying amounts unrepresentative.
- Industries where asset values are central to stakeholder decisions, such as real estate, hospitality, and infrastructure.
- Desire to strengthen the balance sheet for gearing or capital adequacy metrics.
- Availability of active markets and observable market evidence.

**Constraints on switching**

Switching from the cost model to the revaluation model is a prospective change applied under IAS 16, and switching from revaluation to cost is a change in accounting policy under IAS 8 that requires retrospective application and demonstration that the change results in reliable and more relevant information. [Inference] Because the reverse switch is difficult to justify, entities commonly treat the adoption of the revaluation model as effectively difficult to reverse.

### Common Application Errors

- Revaluing individual assets rather than the entire class.
- Failing to keep revaluations sufficiently current, so the carrying amount differs materially from fair value.
- Crediting upward revaluations to profit or loss when they should go to OCI, or failing to reverse previous profit or loss losses first.
- Netting revaluation surplus and losses across different assets.
- Not recalculating depreciation on the revalued amount and the remaining useful life.
- Ignoring deferred tax on the revaluation surplus.
- Treating the surplus as realized profit or distributing it contrary to local company law.
- Recycling the revaluation surplus to profit or loss on disposal, where IAS 16 allows only transfer to retained earnings.
- Using value in use instead of fair value for the revaluation measure.
- Applying the revaluation model to US GAAP reporting.
- Revaluing assets that have not been tested for impairment when indicators exist.

**Conclusion**

The cost model offers simplicity and objectivity but can leave balance sheets with outdated values, while the revaluation model offers more current information at the cost of complexity, estimation uncertainty, and exposure to manipulation. Only IFRS permits revaluation, so the choice of model is also a point of difference between frameworks, and it must be applied by class with consistent and sufficiently frequent revaluations. Because fair value inputs, valuer selection, and policy timing are discretionary, a forensic review should combine independent market evidence, recomputation of the accounting entries, and analysis of the motives for the policy choice.

**Related Topics**

- Initial recognition and measurement of PP&E
- Component depreciation and useful life estimation
- Impairment of assets and cash-generating unit testing under IAS 36
- Fair value measurement under IFRS 13 and ASC 820
- Investment property: cost model versus fair value model
- Intangible assets: revaluation criteria and active markets
- Deferred taxes on revaluation and PP&E temporary differences
- Distributable reserves and capital maintenance
- Valuation fraud, appraisal manipulation, and related-party asset transactions
- First-time adoption and deemed cost elections