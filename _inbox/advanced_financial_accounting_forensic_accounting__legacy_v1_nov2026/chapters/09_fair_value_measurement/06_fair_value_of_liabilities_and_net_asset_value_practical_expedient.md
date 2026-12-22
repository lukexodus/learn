## Fair Value of Liabilities and Net Asset Value Practical Expedient


### Scope and Foundations

This topic combines two distinct areas of IFRS 13 *Fair Value Measurement* and ASC 820 *Fair Value Measurement*:

1. **Fair value of liabilities and an entity's own equity instruments:** IFRS 13, paragraphs 34–47 and B31–B33 (restrictions on transfer, demand features, non-performance risk); ASC 820-10-35-16 to 35-18B.
2. **The net asset value (NAV) practical expedient:** ASC 820-10-35-59 to 35-62 and 820-10-50-6A (US GAAP only). IFRS 13 has **no** equivalent expedient, so IFRS reporters measure interests in funds with a valuation technique and categorise the result in the hierarchy.

Both areas share one theme: the fair value objective is unchanged (an exit price in an orderly transaction between market participants), but the mechanics differ because liabilities are usually **transferred, not settled**, and fund interests are often **redeemable, not traded**.

**Key concepts refresher**

- **Fair value:** the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date.
- **Transfer assumption:** the liability remains outstanding and the market participant transferee is required to fulfil the obligation. It is not settled with the counterparty or extinguished.
- **Non-performance risk:** the risk that an obligation will not be fulfilled. It includes, but is not limited to, the entity's own credit risk, and is assumed to be the same before and after the transfer.
- **Fair value hierarchy:** Level 1 (unadjusted quoted prices, identical items, active market), Level 2 (other observable inputs), Level 3 (unobservable inputs). A measurement is categorised in its entirety at the level of the lowest-level input that is significant to it.
- **Net asset value (NAV) per share:** the amount per share (or unit) of an investee's net assets after deducting liabilities, as calculated by the investee, typically a fund.
- **Unit of account:** the level of aggregation set by the standard that requires fair value (for example, an individual bond issued, or an individual fund interest).

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 13, 34–36 | General principles for liabilities and own equity instruments |
| IFRS 13, 37–39 | Liabilities and equity held by other parties as assets |
| IFRS 13, 40–41 | Liabilities and equity not held by others as assets |
| IFRS 13, 42–44 | Non-performance risk |
| IFRS 13, 45–46 | Restrictions preventing transfer |
| IFRS 13, 47 | Financial liability with a demand feature |
| IFRS 13, B31–B33 | Restrictions on transfer, non-performance risk application guidance |
| IFRS 13, 93, 98 | Disclosures, including liabilities issued with inseparable third-party credit enhancement |
| IFRS 9, 4.2.2, 5.7.7–5.7.8 | Fair value option for liabilities and own credit presentation in OCI |
| ASC 820-10-35-16 to 35-18B | Liabilities and instruments classified in shareholders' equity |
| ASC 820-10-35-59 to 35-62 | NAV practical expedient |
| ASC 820-10-50-6A | NAV disclosures |
| ASC 825-10-45-5, 825-10-50-30 | Instrument-specific credit risk for fair value option liabilities |
| ASU 2015-07 | Removal of NAV-expedient investments from the hierarchy |
| ASU 2018-13 | Disclosure framework changes, including narrative on NAV uncertainty |
| IFRS 10, IAS 28, IFRS 9 / ASC 321, ASC 946 | Consolidation, equity method, and investment company context for fund interests |

[Unverified] Paragraph numbers are given from the general structure of the standards and codification and should be confirmed against current text before use in work papers. Requirements, effective dates, and interpretations vary by jurisdiction and version.

### Part 1: Fair Value of Liabilities and Own Equity Instruments

#### The Transfer Assumption

For a liability (or an entity's own equity instrument), fair value is the price **paid to transfer** it to a market participant at the measurement date, on these assumptions:

1. The liability remains outstanding, and the market participant transferee would be required to fulfil the obligation.
2. The own equity instrument remains outstanding, and the transferee would take on the rights and responsibilities associated with it.
3. The liability is not settled with the counterparty, so it is not extinguished.

Because many liabilities have no active transfer market, the measurement frequently relies on the **perspective of a market participant that holds the identical item as an asset**, and failing that, on a **technique from the perspective of a market participant that owes the liability**.

#### Measurement Hierarchy for Liabilities

```mermaid
flowchart TD
    A["Liability or own equity instrument to measure"] --> B{"Quoted price for identical or similar item traded as a liability?"}
    B -->|"Yes"| C["Use quoted price, adjust for factors not shared by the asset if needed"]
    B -->|"No"| D{"Identical item held by another party as an asset, quoted price available?"}
    D -->|"Yes"| E["Use quoted price for the asset, adjust for features not shared by the liability"]
    D -->|"No"| F{"Observable inputs for the item as an asset, for a valuation technique?"}
    F -->|"Yes"| G["Value from perspective of market participant holding the asset, for example PV of cash flows at an observable yield"]
    F -->|"No"| H["Value from perspective of market participant owing the liability, using expected present value or other technique"]
    C --> I["Include non-performance risk, avoid double counting"]
    E --> I
    G --> I
    H --> I
    I --> J["Classify in hierarchy by lowest-level significant input"]
```

| Step | Approach | Typical level |
| --- | --- | --- |
| 1 | Quoted price for the identical liability or equity instrument traded as an asset in an active market | Level 1 (if no adjustment needed) |
| 2 | Quoted price for the identical item as an asset, adjusted for features that the asset does not share with the liability | Level 2 (or 3 if adjustments are significant and unobservable) |
| 3 | Valuation technique from the perspective of a market participant holding the identical item as an asset (for example, present value at an observable yield) | Level 2 or 3 |
| 4 | Valuation technique from the perspective of a market participant that owes the liability (for example, cost to fulfil plus margin) | Level 3 usually |

#### Non-Performance Risk

Fair value of a liability reflects **non-performance risk**, which includes the entity's **own credit risk** and also other risks such as settlement risk or the risk of dispute. The standard assumes the non-performance risk is **the same before and after the transfer**.

- Own credit worsening decreases the fair value of the liability (a gain arises when remeasured).
- Own credit improving increases the fair value of the liability (a loss arises).
- The effect of credit risk is considered **once**. If it is already in the discount rate, it is not also deducted from cash flows.

For a discounted cash flow:

$$FV_L = \sum_{t=1}^{n} \frac{CF_t}{(1 + r_f + s_{own})^t}$$

where $r_f$ is a risk-free (or benchmark) rate and $s_{own}$ is the spread reflecting the entity's non-performance risk.

**Example A: Own credit effect on a bond liability**

An entity issued a 5-year bond with face value CU 100 million and a 6% annual coupon. At issuance, the market yield equals the coupon (par). At the measurement date, 3 years remain. The risk-free rate is 3.0% and the entity's credit spread is 3.0%, so the discount rate is 6.0%. Later the entity's spread widens to 5.0% (discount rate 8.0%) while the risk-free rate is unchanged.

| Discount rate | Calculation | Fair value (CU million) |
| --- | --- | --- |
| 6.0% | $6 \times 2.6730 + 100/1.191016$ = 16.04 + 83.96 | 100.00 |
| 8.0% | $6 \times 2.5771 + 100/1.259712$ = 15.46 + 79.38 | 94.85 |

$$\Delta FV = 94.85 - 100.00 = -5.15$$

```text
Dr Financial liability                  5,150,000
   Cr Gain on liability (profit or loss or OCI, see below)   5,150,000
```

**Output:** the liability falls by about CU 5.15 million because of the widened credit spread. Presentation depends on the framework and designation (see the own credit section below).

[Inference] The figures use rounded annuity factors, so the last digit may differ in work papers.

#### Presentation of Own Credit Changes

| Framework | Treatment |
| --- | --- |
| IFRS 9 (liabilities designated at fair value through profit or loss) | Changes in fair value attributable to own credit risk go to **OCI**, unless this creates or enlarges an accounting mismatch in profit or loss. The OCI amount is not later recycled to profit or loss, though the entity may transfer cumulative amounts within equity (IFRS 9, 5.7.7–5.7.9) |
| IFRS 9 (held for trading liabilities, derivatives) | Changes in fair value, including own credit (DVA), go to profit or loss |
| US GAAP (fair value option, ASC 825) | The portion attributable to **instrument-specific credit risk** goes to OCI. It is recycled to earnings if the liability is extinguished before maturity [Unverified exact recycling rule] |
| US GAAP (derivatives) | Debit valuation adjustment (DVA) is part of fair value and goes through earnings or the hedge accounting mechanics |

#### Liabilities Held by Others as Assets

When the identical liability is held by another party as an asset (for example, a bond traded in a market), the quoted price of the asset is used. Adjustments are needed where the factors affecting the asset price do not affect the liability.

| Factor | Typical treatment |
| --- | --- |
| Third-party credit enhancement (guarantee) included in the asset price but separate from the liability | Exclude the effect of the enhancement from the liability's fair value (the issuer's liability does not benefit from the guarantee). IFRS 13 requires disclosure of the existence of an inseparable third-party credit enhancement |
| Restrictions on the asset's transfer | Do not adjust the liability for a restriction on transfer. The effect is already reflected in the price of the asset or in the other inputs (IFRS 13, 45–46) |
| Liquidity and bid-ask differences | Adjust only to the extent market participants would for the liability |

**Example B: Inseparable credit enhancement**

An entity issues a bond that is guaranteed by its parent, and the guarantee is inseparable from the debt (the bond is traded with the guarantee). The issuer measures the bond liability using the quoted price of the guaranteed bond. IFRS 13 requires the issuer to **disclose** that the liability's fair value reflects an inseparable third-party credit enhancement and where the enhancement is reflected in the issuer's accounts (paragraph 98) [Unverified exact paragraph]. The issuer does not adjust for the guarantee in measuring its own liability if the enhancement is inseparable and accounted for separately.

#### Liabilities Not Held by Others as Assets

For liabilities with no observable asset-side counterpart (decommissioning, warranty, or contingent consideration), fair value is determined from the perspective of a market participant that owes the liability. The common techniques are:

1. **Expected present value:** probability-weighted cash flows, with a risk-adjusted rate or an adjustment to cash flows.
2. **Build-up of cost to fulfil:** the cost a market participant would incur (including its own labour, materials, overhead) plus a margin that a market participant would demand for bearing the risk and the effort.

$$FV_L = \frac{E[CF] \times (1 + m)}{(1 + r)^n}$$

where $m$ is the market participant margin and $r$ is a rate that includes non-performance risk (and excludes risk already in the cash flows).

**Example C: Decommissioning liability**

An entity expects to pay CU 2,000,000 (in future money) to restore a site in 6 years using its own labour and equipment. A market participant contractor would charge a 10% margin for performing the work. The credit-adjusted risk-free rate is 5%.

| Step | Calculation | CU |
| --- | --- | --- |
| Expected cost (market participant) |  | 2,000,000 |
| Add contractor margin at 10% | 2,000,000 × 1.10 | 2,200,000 |
| Discount factor | $1/1.05^6$ | 0.746215 |
| **Fair value** | 2,200,000 × 0.746215 | **1,641,673** |

$$FV = \frac{2{,}000{,}000 \times 1.10}{1.05^6} \approx 1{,}641{,}673$$

**Output:** fair value is about CU 1.64 million. Under IAS 37 and ASC 410, the measurement basis for a decommissioning provision may differ from fair value (for example, IAS 37 uses a best estimate and a discount rate that excludes the entity's own credit risk). IFRS 13 applies only where another standard requires or permits fair value, such as in a business combination. [Unverified] Confirm which measurement basis the applicable standard requires.

**Example D: Contingent consideration liability**

An acquirer will pay CU 5 million in 2 years if revenue targets are met. Probability of payment is 60% (unobservable), and the discount rate reflecting the acquirer's credit risk is 7%.

$$FV = \frac{0.60 \times 5{,}000{,}000}{1.07^2} = \frac{3{,}000{,}000}{1.1449} \approx 2{,}620{,}316$$

**Output:** fair value is about CU 2.62 million. The probability is a significant unobservable input, so the liability is **Level 3**.

#### Restrictions Preventing Transfer

A restriction on the transfer of a liability or own equity instrument is **not** a separate input or adjustment to fair value. The effect of the restriction is assumed to be reflected in the other inputs (for example, in the price at which the item is exchanged at the measurement date). The reason is that the restriction applies to both parties before and after the transaction, so market participants price the instrument with the restriction embedded.

[Inference] Preparers sometimes apply a separate discount for a transfer restriction on a liability. This is generally inconsistent with the guidance and should be challenged.

#### Financial Liabilities with a Demand Feature

The fair value of a financial liability with a demand feature (for example, a demand deposit) is **not less than the amount payable on demand**, discounted from the first date on which the amount could be required to be paid.

$$FV_{demand} \geq PV_{first\ demand\ date}(Amount\ payable)$$

**Example E: Demand deposit**

A bank holds a CU 10 million customer deposit, repayable on demand. The fair value is at least CU 10 million, because discounting from the first date the amount could be demanded (today) yields no discount. The bank cannot recognise a fair value below par because of the expected stable behavioural life of deposits.

**Output:** fair value is CU 10 million (a floor). Core deposit intangible effects are separate and are recognised under other standards (for example, in business combinations).

#### Own Equity Instruments

For an entity's own equity instruments (for example, shares issued as consideration in a business combination, or issued warrants), the same transfer-based approach applies:

- If a quoted price for an identical instrument held by another party as an asset is available, use it, adjusted for any features not shared.
- If not, use a technique from the perspective of a market participant holding the identical instrument as an asset (for example, an option model with market participant inputs).
- Only if neither is available, use the perspective of a market participant that has issued the equity.

#### Derivative Liabilities and DVA

For OTC derivative liabilities, fair value includes the **debit valuation adjustment (DVA)**, which reflects the entity's own non-performance risk on a net liability position. A single-period approximation:

$$DVA \approx LGD_{own} \times PD_{own} \times EN \times DF$$

where $EN$ is the expected negative exposure.

**Example F: DVA on a derivative liability**

Expected negative exposure CU 3,000,000, own PD 3%, LGD 60%, discount factor 0.97.

$$DVA \approx 0.60 \times 0.03 \times 3{,}000{,}000 \times 0.97 = 52{,}380$$

**Output:** the derivative liability's fair value is reduced by about CU 52,380 compared with a risk-free valuation. Where own credit inputs (PD) are not market-corroborated and the DVA is significant relative to the liability, the measurement may be Level 3.

#### Effect of Collateral and Netting

Collateral, close-out netting, and credit support annexes reduce non-performance risk. Including them in the valuation reflects the credit mitigation that market participants would consider. The unit of account and the portfolio exception for offsetting positions (IFRS 13, 48–56) determine whether counterparty credit adjustments are measured at the net exposure level.

#### Special Cases

| Situation | Considerations |
| --- | --- |
| Liability measured at fair value on acquisition (IFRS 3, ASC 805) | Own credit is that of the acquirer or assumed entity, as market participants would assess it |
| Liability for a loan commitment | Based on expected utilisation, fair value of the commitment and credit risk of the borrower |
| Guarantee liability issued | Fair value reflects premium a market participant would require, own credit of the guarantor |
| Pension plan liabilities | Out of scope for IFRS 13 fair value measurement of the obligation, but plan assets are in scope for disclosure exemptions |
| Share-based payment liabilities | Excluded from IFRS 13 (IFRS 2) and ASC 820 (ASC 718) |

### Part 2: Net Asset Value Practical Expedient (US GAAP)

#### Purpose and Scope

ASC 820-10-35-59 allows an entity to **estimate the fair value** of certain investments using **NAV per share (or its equivalent)** as a **practical expedient**. It applies to investments that:

1. Do **not** have a readily determinable fair value (no quoted price in an active market for identical items), **and**
2. Are in an entity that has the attributes of an **investment company** or prepares financial statements consistent with the measurement principles of an investment company (ASC 946), **and**
3. Have a NAV per share (or equivalent) calculated **as of the reporting entity's measurement date** in a manner consistent with ASC 946 (fair value of underlying investments).

Typical investees are hedge funds, private equity funds, real estate funds, funds of funds, and some collective investment trusts. [Unverified] Consider whether certain structures (for example, some real estate funds that do not follow investment company accounting) are in scope, as the criteria require careful reading.

#### Mechanics

$$FV_{investment} = NAV\ per\ share \times Shares\ held$$

| Step | Action |
| --- | --- |
| 1 | Confirm that the investee has the attributes of an investment company, or that its NAV is calculated consistent with ASC 946 |
| 2 | Confirm that the investment has no readily determinable fair value |
| 3 | Obtain the NAV as of the measurement date. If the fund's NAV is as of a different date, adjust (see below) |
| 4 | Assess whether it is **probable** that the entity will sell the investment at an amount different from NAV (if yes, the expedient cannot be used for that investment, or for the whole class of similar investments) |
| 5 | Measure at NAV times shares or the equivalent ownership interest |
| 6 | Exclude from the hierarchy table and make NAV-specific disclosures |

**Example G: Simple NAV calculation**

An entity holds 50,000 units in a private equity fund. The fund reports NAV per unit of CU 148.40 at the entity's reporting date, calculated using fair value of underlying investments consistent with ASC 946.

$$FV = 148.40 \times 50{,}000 = 7{,}420{,}000$$

**Output:** fair value is CU 7.42 million under the expedient. The investment is not categorised in the hierarchy.

#### Adjusting NAV for Different Dates

If the fund's NAV is not calculated as of the entity's measurement date (for example, NAV is quarterly and the entity reports at a different date), the entity adjusts the most recent NAV for known changes.

| Adjustment | Examples |
| --- | --- |
| Capital contributions and distributions after the NAV date | Add contributions, deduct distributions |
| Significant events or market movements | Reflect changes in value of underlying holdings that the entity can estimate |
| Fund-level factors | Reflect known valuation changes, fees, or expenses |

$$FV = NAV_{reported} + Contributions - Distributions \pm Other\ known\ adjustments$$

**Example H: Roll-forward of a lagged NAV**

The entity reports at 31 December. The fund's latest NAV (30 September) for the entity's interest is CU 5,000,000. In Q4 the entity contributed CU 400,000 and received a distribution of CU 250,000. A fund-level listed holding that represents 30% of the fund's value dropped 8% during the quarter after the NAV date (the entity can obtain the price).

| Item | Calculation | CU |
| --- | --- | --- |
| Reported NAV at 30 September |  | 5,000,000 |
| Add contributions |  | 400,000 |
| Less distributions |  | (250,000) |
| Adjustment for listed holding | 5,000,000 × 30% × (−8%) | (120,000) |
| **Estimated NAV at 31 December** |  | **5,030,000** |

$$5{,}000{,}000 + 400{,}000 - 250{,}000 - 120{,}000 = 5{,}030{,}000$$

**Output:** estimated fair value is about CU 5.03 million. [Inference] The adjustment for the listed holding is only one of several known factors. The entity must consider whether other significant changes (for example, valuation changes of unlisted holdings, fees, performance allocations) need adjustment.

#### When the Expedient Cannot Be Used

1. NAV is **not calculated consistent with ASC 946** (for example, it is based on cost, or on a non-fair-value basis).
2. It is **probable** that the entity will sell the investment (or a portion of a class) for an amount different from NAV. In that case, the entity measures **all** investments in that class using a market-based approach (a secondary market price or valuation technique).
3. A **readily determinable fair value** exists (for example, a listed fund). The quoted price is used and categorised in the hierarchy.
4. The investee does not have the attributes of an investment company and its NAV is not consistent with ASC 946.
5. The entity has a **plan or intent to sell** at an amount different from NAV. A binding offer or an agreed price at a discount, for example, signals that NAV is not fair value.

**Example I: Probable sale at a discount**

An entity holds interests in a private equity fund with a NAV of CU 10 million. At the reporting date, the board has approved the sale of the interests on the secondary market, and indicative bids are at 85% of NAV.

**Output:** the sale is probable at an amount different from NAV, so the practical expedient cannot be used. The entity measures the interests at the expected exit price, about CU 8.5 million, supported by the bids, and categorises the measurement in the hierarchy (likely Level 3 unless a secondary market provides observable prices).

[Inference] Practice varies on how the "probable sale" criterion applies to a class of similar investments. The assessment is usually made for the entire class if the entity has a plan to sell a portion of that class.

#### Hierarchy Treatment After ASU 2015-07

Investments measured at fair value using the NAV practical expedient are **removed from the fair value hierarchy** and are not categorised in Level 1, 2, or 3. They are disclosed separately so a user can reconcile the hierarchy total with the balance sheet line item.

| Item | Treatment |
| --- | --- |
| Hierarchy table (Levels 1, 2, 3) | Excludes investments measured using NAV as a practical expedient |
| Reconciliation line | Shows investments measured at NAV so that the total ties to the balance sheet |
| Level 3 roll-forward | Excludes NAV-expedient investments |
| Investments valued with NAV but without using the expedient (for example, categorised because NAV is only one input in a valuation technique) | Categorised in the hierarchy |

**Example J: Reconciling the hierarchy table**

| Item | CU thousand |
| --- | --- |
| Level 1 | 52,000 |
| Level 2 | 18,500 |
| Level 3 | 9,200 |
| Subtotal, categorised in the hierarchy | 79,700 |
| Investments measured at NAV (not categorised) | 14,800 |
| **Total investments at fair value** | **94,500** |

$$79{,}700 + 14{,}800 = 94{,}500$$

#### NAV Disclosures (ASC 820-10-50-6A)

For each class of investment measured using NAV as a practical expedient, disclose:

| Disclosure | Detail |
| --- | --- |
| Fair value | NAV-based fair value of the class |
| Unfunded commitments | Amount still to be contributed |
| Redemption terms | Redemption frequency (for example, monthly, quarterly, annually), notice period, any lock-up |
| Redemption restrictions | Gates, side pockets, suspension, and the circumstances in which they apply |
| Estimated period for liquidation | For investments not currently redeemable, the estimated period over which underlying assets will be liquidated (if the information is available) |
| Investment strategy | Nature and risks of the class (for example, equity long/short, buyout, real estate) |
| Plan to sell | The entity's intention to sell and the circumstances, when applicable |
| Measurement uncertainty (narrative) | Description of the uncertainty in the measurement from the use of NAV, including the effect of the entity's inability to redeem at the measurement date [Unverified exact scope after ASU 2018-13] |

**Example K: Illustrative NAV disclosure table**

| Class | Fair value (CU thousand) | Unfunded commitments (CU thousand) | Redemption frequency | Notice period | Restrictions |
| --- | --- | --- | --- | --- | --- |
| Equity long/short funds | 6,200 | none | Quarterly | 60 days | 25% gate |
| Private equity funds | 5,600 | 3,500 | Not redeemable | n/a | Fund term 8 more years |
| Real estate funds | 3,000 | 1,000 | Not redeemable | n/a | Distributions as underlying assets are sold |
| **Total** | **14,800** | **4,500** |  |  |  |

#### Consolidation and Equity Method Considerations

- The NAV practical expedient applies to investments **measured at fair value** under other standards (for example, ASC 321 equity securities without readily determinable fair values where the entity elects fair value, or ASC 946 investment company reporting).
- It does **not** apply to investments accounted for under the **equity method** or consolidated, because those are not measured at fair value.
- An investment company parent measures its investees at fair value, and the expedient may apply to fund interests.
- [Inference] The scope questions around whether an equity method investment elected at fair value (fair value option, ASC 825) qualifies for NAV should be confirmed from the codification.

### IFRS Treatment of Fund Interests

IFRS 13 contains no NAV practical expedient. An IFRS reporter holding a fund interest at fair value (usually FVTPL under IFRS 9) must:

1. Determine fair value using the principles in IFRS 13 (unit of account, principal market, market participants).
2. Use a valuation technique appropriate in the circumstances, which may start from NAV and adjust for liquidity, redemption restrictions, and other market participant considerations.
3. Categorise the measurement in the hierarchy, usually Level 2 or Level 3.

| NAV characteristic | Typical level under IFRS |
| --- | --- |
| Daily or frequent redemption at NAV, the fund publishes NAV and the entity can redeem at that price | Often Level 2 (NAV is an observable input, redemption terms corroborate), and Level 1 if the NAV is the price at which transactions regularly occur in an active market |
| Quarterly redemption with gates | Level 2 or 3, depending on significance of adjustments |
| No redemption right, long lock-up | Level 3 typically, because a discount to NAV may be required |
| NAV is stale or not on a fair value basis | Level 3, requiring adjustments |

**Example L: IFRS adjustment of NAV for illiquidity**

A fund interest has NAV of CU 6,000,000 and a 3-year lock-up with no secondary market. Market participants would require a 12% discount.

$$FV = 6{,}000{,}000 \times (1 - 0.12) = 5{,}280{,}000$$

**Output:** fair value is CU 5.28 million (Level 3, because the discount is a significant unobservable input). In US GAAP, the NAV expedient would permit CU 6.0 million without a discount if the criteria are met.

[Inference] This is one of the practical differences between the frameworks. The IFRS reporter must support the discount with market evidence, and the US GAAP reporter must support that sale at NAV is not probable at a different amount.

### Comparison of IFRS 13 and ASC 820

| Topic | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Liability fair value concept | Transfer to a market participant, non-performance risk included | Same, substantially converged |
| Hierarchy for liabilities | Quoted liability, then asset-held perspective, then owing perspective | Same |
| Restriction on transfer of a liability | Not a separate adjustment | Same |
| Demand feature | Not less than amount payable on demand, discounted from first date | Same |
| Own credit presentation, designated liabilities | OCI, with limited exceptions, no recycling | OCI for instrument-specific credit risk (fair value option), recycled on extinguishment in some cases |
| Inseparable credit enhancement | Disclosure required | Disclosure required |
| NAV practical expedient | Not available | Available (ASC 820-10-35-59) |
| Hierarchy categorisation of NAV-based investments | Categorised (Level 2 or 3, based on inputs) | Not categorised when the expedient is used |
| NAV-specific disclosures | Not applicable | Required (820-10-50-6A) |
| Probable sale at other than NAV | Considered as part of market participant assumptions | Expedient not available for the class |

[Unverified] Confirm current text after ASU 2015-07, ASU 2018-13, and any later changes before relying on the table.

### Forensic Accounting Perspective

Liabilities and fund interests share a forensic profile: both are measured with limited market evidence, rely on valuation reports prepared by or for the entity, and have an effect on earnings, capital, and covenants that is disproportionate to the amount of observable data.

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Large gains on own debt after credit deterioration, booked in profit or loss when OCI presentation applies | Misclassification to flatter earnings | Trace the own credit calculation, classification, and the accounting mismatch assessment |
| Own credit spread inputs that are internally derived and uncorroborated | Manipulated DVA or liability gain | Compare to CDS, bond spreads, and peer data. Re-perform with independent inputs |
| Own credit gain recognised on a liability the entity could not realistically transfer at that price | Phantom gain | Test consistency with the transfer assumption, market evidence, and recent issuances |
| Liability fair values that omit market participant margin or risk premium | Understated liabilities | Rebuild the measurement using market participant cost and margin evidence |
| Decommissioning or contingent consideration inputs that shift favourably near period ends | Earnings management through remeasurement | Compare probabilities and cost estimates with operating data, budgets, and engineering reports |
| Separate discount applied for a transfer restriction on a liability | Understated liability | Review valuation memos for adjustments that are inconsistent with IFRS 13.45–46 |
| Demand deposits or callable liabilities measured below the amount payable on demand | Understated liabilities | Recompute against the floor requirement |
| Credit enhancement effect included in the issuer's liability without disclosure | Non-compliance and distortion | Review terms, separability, and disclosure |
| NAV used without verifying the fund's valuation policy | Reliance on non-fair-value NAV | Obtain fund policies and audited financial statements and test ASC 946 consistency |
| Stale NAV not rolled forward despite known market declines | Overstated investments | Compare lagged NAV with subsequent market data, contributions, and distributions |
| NAV carried despite a board-approved sale at a discount | Failure to apply the probable-sale exception | Review board minutes, broker engagements, and secondary bids |
| Hierarchy table totals that do not reconcile with the balance sheet because NAV items are missing | Incomplete or concealing disclosure | Recompute the reconciliation and tie to the ledger |
| NAV investments consistently reported above subsequent realisation | Overvaluation by fund managers or the entity | Back-test NAV against redemptions, distributions, and secondary sales |
| Related-party fund managers who control both NAV and the entity's performance fees | Conflict of interest in NAV | Examine governance, independent valuation, and administrator reports |
| Unfunded commitments omitted from disclosures | Understated obligations | Reconcile with fund subscription agreements and capital call notices |
| Gates or side pockets not disclosed | Understated liquidity risk | Review fund documents and redemption correspondence |

**Forensic procedures (summary)**

1. Obtain the valuation policy for liabilities and fund investments, including the own credit methodology, the NAV expedient policy, and governance documents.
2. For each liability measured at fair value, identify the basis (quoted, asset-perspective, owing-perspective) and re-perform the calculation with independent inputs, including own credit spreads.
3. Test the presentation of own credit changes (profit or loss versus OCI) against the designation and the accounting mismatch assessment.
4. Review contingent consideration, decommissioning, and other Level 3 liabilities for probability, cost, margin, and discount rate support, and back-test against outcomes.
5. For each NAV investment, confirm the investee's investment company status or ASC 946 consistency, obtain audited fund financial statements, and compare NAV with the entity's records.
6. Test lagged NAVs against contributions, distributions, and known market movements, and verify the roll-forward.
7. Review minutes, correspondence, and broker communications for plans to sell NAV investments at other than NAV.
8. Back-test NAV against subsequent redemptions, distributions, and secondary sales to quantify bias.
9. Reconcile the hierarchy table and NAV reconciliation to the general ledger and balance sheet.
10. Check disclosures for unfunded commitments, redemption terms, gates, and measurement uncertainty.
11. Interview treasury, valuation, and fund relationship staff, and review compensation or fee arrangements that depend on reported values.

**Illustrative hypothetical:** an entity reports a CU 40 million gain on its own bonds because its credit spread widened, and books the gain in profit or loss. The bonds are not held for trading and are designated at fair value, with no accounting mismatch. A review shows the gain should have gone to OCI, and the credit spread input came from an internal model that was 150 basis points wider than traded CDS levels. Re-performing the calculation with market spreads reduces the gain by about 40%, and reclassifying it to OCI removes it from profit entirely. The combination inflated earnings in a year when a covenant test was close to its limit.

[Unverified] Own credit gains on liabilities during and after the 2007–2009 period attracted significant regulatory and standard-setter attention, and are widely discussed in the literature as a reason for the OCI presentation requirement. Details and magnitudes should be confirmed from primary sources before being cited.

### Common Pitfalls

- Measuring a liability on a settlement basis instead of a transfer basis.
- Ignoring own credit risk, or double counting it in both cash flows and the discount rate.
- Applying a separate discount for a restriction on transfer of a liability.
- Valuing a demand liability below the amount payable on demand.
- Including the benefit of an inseparable third-party guarantee in the issuer's liability without disclosure.
- Recording own credit changes for designated liabilities in profit or loss when OCI presentation is required.
- Using an internally derived own credit spread without market corroboration.
- Using the NAV expedient when NAV is not calculated consistently with ASC 946.
- Applying the expedient when a sale at an amount different from NAV is probable.
- Failing to adjust a lagged NAV for contributions, distributions, and known events.
- Including NAV-expedient investments in the hierarchy table, or omitting the reconciling line.
- Omitting unfunded commitments, redemption terms, and restrictions from NAV disclosures.
- Applying the NAV expedient under IFRS, where it does not exist.

**Key Points**

- Liabilities and own equity instruments are measured on a transfer basis, assuming the obligation stays outstanding, and fair value includes non-performance risk (including own credit).
- The preferred sources are, in order, a quoted price for the identical liability, a quoted price for the identical item held as an asset (adjusted), an asset-perspective technique, and an owing-perspective technique.
- A restriction on transfer of a liability does not produce a separate adjustment, and a demand liability has a floor at the amount payable on demand.
- Own credit changes for designated liabilities are presented in OCI under IFRS 9 and (for instrument-specific credit risk) under US GAAP, and DVA on derivatives goes through earnings.
- Inseparable third-party credit enhancement requires disclosure.
- The NAV practical expedient (US GAAP only) permits NAV per share as fair value for investments in investment-company-type entities, subject to consistency with ASC 946 and the probable-sale exception.
- NAV-expedient investments are excluded from the hierarchy table and require NAV-specific disclosures.
- IFRS reporters have no expedient, and must adjust NAV for market participant considerations and categorise the result.
- Forensic risk concentrates on own credit inputs, presentation of own credit gains, Level 3 liability inputs, stale or non-fair-value NAVs, probable discounted sales, and reconciliation of disclosures.

**Conclusion**

Fair value of liabilities asks what a market participant would charge to take over an obligation, and answers it by combining the transfer assumption with the entity's own non-performance risk. The NAV practical expedient, in contrast, replaces a measurement exercise with a reported number, which is efficient only if that number is itself a fair value and the entity has no plan to realise something different. Preparers should document the measurement basis for each liability, the support for own credit inputs, the presentation of own credit changes, and the evidence that NAV meets the expedient criteria. Forensic accountants should test the same chain, starting with own credit spreads, the P&L-versus-OCI classification, stale or non-fair-value NAVs, and any evidence of sale at a discount to NAV.

**Next Steps**

- Own credit risk, DVA, and CVA measurement for derivatives and designated liabilities
- IFRS 9 fair value option for financial liabilities and OCI presentation
- Fair value hierarchy classification and Level 3 disclosures
- Investment company accounting (ASC 946, IFRS 10 investment entity exception)
- Valuation of fund interests: secondary market pricing, liquidity discounts, and lock-ups
- Contingent consideration accounting in business combinations
- Liabilities in purchase price allocation: decommissioning, warranty, and assumed debt
- Forensic analytics for NAV back-testing and own credit input review

**Related Topics**

- Unobservable input measurements and sensitivity analysis
- Fair value hierarchy and input classification
- Unit of account, principal market, and highest and best use
- Earnings management through fair value estimates