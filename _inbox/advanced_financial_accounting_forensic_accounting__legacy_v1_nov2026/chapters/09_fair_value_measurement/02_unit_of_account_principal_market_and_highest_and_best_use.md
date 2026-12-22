## Unit of Account, Principal Market, and Highest and Best Use


### Scope and Foundations

Three framing concepts decide *what* is being measured and *from whose perspective* before any valuation technique is chosen under IFRS 13 *Fair Value Measurement* and ASC 820 *Fair Value Measurement*:

1. **Unit of account:** the level at which an asset or liability is aggregated or disaggregated for measurement.
2. **Principal market (or most advantageous market):** the market whose prices anchor the exit price.
3. **Highest and best use (HBU):** for nonfinancial assets, the use by market participants that maximises value.

Errors here propagate into every later step (technique, inputs, hierarchy level, disclosures), which makes this area important for both preparers and forensic reviewers.

**Key concepts refresher**

- **Fair value:** the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date. It is an exit price and is market-based, not entity-specific.
- **Market participants:** independent, knowledgeable, able, and willing buyers and sellers in the relevant market, acting in their economic best interest.
- **Orderly transaction:** one exposed to the market for a usual and customary period before the measurement date, not a forced or distressed sale.
- **Transaction costs:** incremental costs directly attributable to selling or transferring (for example, brokerage commissions). They are not a characteristic of the asset or liability.
- **Transport costs:** costs to move an asset from its current location to its principal market. They are deducted when location is a characteristic of the asset.

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 13, 11–14 | Asset or liability, unit of account, characteristics |
| IFRS 13, 15–21 | Transaction, principal and most advantageous market, market participants |
| IFRS 13, 22–30 | Market participant assumptions, price, transaction and transport costs |
| IFRS 13, 27–33 | Highest and best use and valuation premise for nonfinancial assets |
| IFRS 13, 31–33 | In-use and in-exchange valuation premises, and use of the asset in combination with other assets |
| IFRS 13, 34–47 | Liabilities and own equity instruments |
| IFRS 13, 48–56 | Portfolio exception for offsetting financial positions |
| IFRS 13, 69, 80 | Premiums and discounts, blockage factor |
| IFRS 13, 93(i) | Disclosure when HBU differs from current use |
| ASC 820-10-35-2 to 35-4 | Asset or liability, unit of account |
| ASC 820-10-35-5 to 35-6 | Principal or most advantageous market |
| ASC 820-10-35-9 to 35-10 | Market participants and price |
| ASC 820-10-35-10B and 35-24B to 35-24C | Transaction and transport costs, premiums and discounts [Unverified exact paragraph] |
| ASC 820-10-35-10A to 35-10E and 35-10 | HBU and valuation premise |
| ASC 820-10-35-36B, 35-44 | Blockage and sale restrictions, including ASU 2022-03 |
| ASC 820-10-50-2(a) | Disclosure of HBU |

[Unverified] Paragraph numbers are given from the general structure of the standards and codification and should be confirmed against current text before use in work papers. Requirements and interpretations vary by jurisdiction and version.

### Unit of Account

#### Concept

The **unit of account** is the level at which an item is aggregated or disaggregated *for the purposes of applying the standard that requires or permits the fair value measurement*. IFRS 13 and ASC 820 do not set the unit of account. The standard requiring the measurement does.

| Standard requiring fair value | Typical unit of account |
| --- | --- |
| IFRS 9 / ASC 321 (equity securities) | Individual share |
| IFRS 9 / ASC 815 (derivatives) | Individual derivative contract (portfolio exception may alter measurement basis) |
| IAS 40 (investment property) | Individual property |
| IAS 16 (revaluation model) | Class of property, plant, and equipment, with measurement per asset |
| IFRS 3 / ASC 805 (acquired assets) | Individual identifiable asset or liability, though valuation premise may consider complementary assets |
| IAS 36 / ASC 350, 360 | Cash-generating unit, reporting unit, or asset group (for fair value less costs of disposal or reporting unit fair value) |
| IAS 41 | Biological asset or group, as per IAS 41 requirements |

#### Why It Matters

1. **Quoted price times quantity:** for Level 1 items, fair value is $P \times Q$ where $P$ is the quoted price for one unit and $Q$ is the number of units held (IFRS 13.80, ASC 820-10-35-44).
2. **Blockage factors are prohibited:** a discount reflecting that the holding is large relative to trading volume is a characteristic of the *holder's position*, not of the asset, so it cannot be applied.
3. **Premiums and discounts:** a premium or discount is allowed only if it reflects a characteristic of the asset or liability *and* is consistent with the unit of account. Examples are a control premium for a controlling interest when the unit of account is the controlling interest, or a discount for lack of marketability that market participants would apply.
4. **Aggregation and disaggregation:** a large portfolio may be one unit of account if the requiring standard says so (as with the CGU), or many units of account if each item is separately recognised.

#### Premiums and Discounts Decision Table

| Adjustment | Permitted? | Reason |
| --- | --- | --- |
| Blockage discount for a large block of listed shares | No | Relates to the size of the holding, not a characteristic of the share |
| Control premium for a controlling interest in a private company | Yes, if market participants would pay it and unit of account is the controlling interest | Characteristic of the unit of account |
| Minority discount applied to a single share of a listed company priced on an active exchange | No | Already reflected in the Level 1 price |
| Discount for lack of marketability on an unlisted share | Yes, if market participants would require it | Characteristic of the asset |
| Discount for contractual restriction on sale of a listed equity security | IFRS 13: judgement based on whether the restriction is a characteristic of the holder or the asset. US GAAP (ASU 2022-03): not permitted if the restriction is a contractual sale restriction that is a characteristic of the holder | Differing treatment, see below |

[Unverified] ASU 2022-03 (effective for public business entities for fiscal years beginning after 15 December 2023) clarifies that a contractual restriction prohibiting the sale of an equity security is not part of the unit of account and is not considered in measuring fair value. IFRS 13 has no equivalent amendment, and practice depends on whether the restriction is viewed as attaching to the security or to the holder. Confirm the current text and any IASB activity.

**Example A: Block of listed shares with a blockage discount proposal**

An entity holds 5,000,000 shares of an actively traded listed company. The closing price on the measurement date is CU 8.40. Average daily trading volume is 100,000 shares. Management proposes a 12% blockage discount because liquidating the position would take about 50 trading days.

$$FV = P \times Q = 8.40 \times 5{,}000{,}000 = 42{,}000{,}000$$

Management's proposed figure would be:

$$42{,}000{,}000 \times (1 - 0.12) = 36{,}960{,}000$$

**Output:** fair value is CU 42,000,000. The proposed adjustment of CU 5,040,000 is a blockage factor and is prohibited. The measurement stays at Level 1.

**Example B: Control premium consistent with unit of account**

An entity acquires a 60% controlling interest in a private company. Listed peer equity multiples imply a value of CU 100 million for 100% of the equity on a minority, marketable basis. Market participants would pay a control premium of 20% and would apply a lack-of-marketability discount of 10% to a private holding. [Inference] The premium and discount are applied sequentially for illustration. In practice, valuers compute these together with consideration of the control and marketability evidence.

| Step | Calculation | CU million |
| --- | --- | --- |
| Peer-based value, 100% minority marketable |  | 100.0 |
| Add control premium | 100.0 × 1.20 | 120.0 |
| Less lack of marketability discount | 120.0 × 0.90 | 108.0 |
| Fair value of 60% controlling interest | 108.0 × 0.60 | 64.8 |

**Output:** fair value of the 60% interest is CU 64.8 million, assuming the unit of account is the controlling interest and the adjustments are supported by market evidence.

**Example C: Unit of account in a bundle of assets**

An entity acquires a factory with equipment bolted to the floor. The standard requiring the measurement (IFRS 3 or ASC 805) requires each identifiable asset to be measured. The valuation premise for the equipment considers whether it is used in combination with the building, but the unit of account remains the individual asset, so fair values of land, buildings, and equipment must be separately determined and must sum to the total allocated.

#### Unit of Account for Liabilities and Own Equity

- The unit of account for a financial liability is generally the individual instrument (for example, a bond).
- Fair value of a liability reflects **transfer** to a market participant with the obligation remaining outstanding, including non-performance risk.
- For decommissioning or warranty obligations, the unit of account is defined by IAS 37 or ASC 410 and ASC 460 and related guidance.

### Principal Market and Most Advantageous Market

#### Principal Market

The **principal market** is the market with the **greatest volume and level of activity** for the asset or liability. Key points:

1. The entity must have **access** to the principal market at the measurement date. The market is assessed *from the perspective of the entity*, so different entities may have different principal markets for the same item.
2. Unless there is evidence to the contrary, the market in which the entity **normally enters into transactions** is assumed to be the principal market.
3. An entity need not conduct an exhaustive search of all markets, but it must consider all information reasonably available.
4. The principal market is determined by the **asset or liability**, not the particular transaction. A one-off transaction in another market does not change it.

#### Most Advantageous Market

If there is no principal market, the entity uses the **most advantageous market**: the market that **maximises the amount received** to sell the asset or **minimises the amount paid** to transfer the liability, *after taking into account transaction costs and transport costs*.

#### Treatment of Costs

| Cost type | Used to identify the most advantageous market? | Deducted from fair value? |
| --- | --- | --- |
| Transaction costs | Yes | No |
| Transport costs (location is a characteristic) | Yes | Yes |
| Transport costs (location is not a characteristic) | Not applicable | No |

$$FV = P_{market} - TC_{transport}$$



$$\text{Net proceeds (for market selection only)} = P_{market} - TC_{transport} - TC_{transaction}$$

**Example D: Principal market differs between two entities**

An entity A and an entity B both hold the same commodity. Two markets exist.

|  | Market X (global exchange) | Market Y (regional wholesale) |
| --- | --- | --- |
| Volume traded in the period | 900,000 units | 300,000 units |
| Price per unit | CU 100 | CU 104 |
| Transaction cost per unit | CU 3 | CU 1 |
| Transport cost per unit | CU 2 | CU 2 |
| Access: Entity A | Yes | Yes |
| Access: Entity B | No | Yes |

- **Entity A:** Market X has the greatest volume and A has access, so X is the principal market. Fair value = 100 − 2 = CU 98 per unit. The higher net proceeds in Market Y (104 − 2 − 1 = 101, versus 100 − 2 − 3 = 95 in X) do not matter because a principal market exists.
- **Entity B:** B cannot access X, so Y is its principal market. Fair value = 104 − 2 = CU 102 per unit.

**Output:** the same asset has different fair values (CU 98 and CU 102 per unit) for two entities because their principal markets differ.

**Example E: Most advantageous market when there is no principal market**

An entity has access to two markets with similar low volumes, with no market clearly dominant.

|  | Market P | Market Q |
| --- | --- | --- |
| Price | 58 | 56 |
| Transaction costs | (4) | (1) |
| Transport costs | (3) | (3) |
| Net proceeds | 51 | 52 |

Market Q gives the higher net proceeds (52 versus 51), so Q is the most advantageous market.

$$FV = 56 - 3 = 53$$

**Output:** fair value is CU 53. Transaction costs of CU 1 were used to choose the market but not deducted.

#### Entity's Normal Market

If the entity usually sells in Market Z but another market has higher volume, the presumption that Z is the principal market may be rebutted by evidence of higher activity elsewhere, provided the entity can access that market. Documentation should show the volume evidence and access conditions.

```mermaid
flowchart TD
    A["Identify asset or liability and unit of account"] --> B{"Principal market exists and accessible?"}
    B -->|"Yes"| C["Use principal market price"]
    B -->|"No"| D["Identify most advantageous market using price, transaction costs, transport costs"]
    C --> E{"Location a characteristic?"}
    D --> E
    E -->|"Yes"| F["Deduct transport costs from price"]
    E -->|"No"| G["No transport adjustment"]
    F --> H["Do not deduct transaction costs"]
    G --> H
    H --> I["Fair value"]
```

#### Special Cases

- **Dealer versus retail markets:** for an asset acquired in a retail market but principally sold in a dealer market, fair value uses the dealer market price (exit), which may produce a day-one difference.
- **Liabilities:** the principal market for a liability is the market with the greatest activity for *transferring* the liability, which is often different from the market for the corresponding asset.
- **Inactive markets:** an entity may still have a principal market even when volume is low. The principal market is the one with the greatest relative activity, not necessarily an *active* market in the hierarchy sense.

### Highest and Best Use

#### Concept

For **nonfinancial assets**, fair value reflects the **highest and best use** of the asset *by market participants*, even if the entity intends a different use. HBU considers uses that are:

1. **Physically possible:** reflects characteristics such as location, size, topography, and condition.
2. **Legally permissible:** reflects legal restrictions such as zoning, environmental regulation, and contractual restrictions. A change in legal permission, such as rezoning, is considered if market participants would consider it reasonably possible.
3. **Financially feasible:** generates adequate income or cash flows (after conversion costs) to produce an investment return that market participants require.

The analysis proceeds in this order, because a use that is not physically possible need not be tested for legality or feasibility.

#### Presumption and Defensive Use

- The entity's **current use** is presumed to be HBU, unless market or other factors suggest that a different use by market participants would maximise value.
- **Defensive use:** if the entity intends *not* to use an asset (for example, a competitor's brand acquired to prevent its use), fair value still reflects HBU by market participants, so the defensive intent does not reduce fair value. [Inference] This commonly arises in business combinations measuring acquired brands and technology.

#### Valuation Premise

| Premise | Description | Fair value determination |
| --- | --- | --- |
| In use | Asset provides maximum value through use with other assets as a group | Price market participants would pay assuming they use the asset with complementary assets and liabilities |
| In exchange | Asset provides maximum value on a standalone basis | Price market participants would pay for the asset alone |

For an in-use premise, the standalone fair value of the asset is based on the contribution it makes to the group, assuming market participants have the complementary assets and associated liabilities available. Fair value of the group is not allocated arbitrarily. Instead, each asset's value reflects its contribution.

$$FV_{asset} = V_{group} - \sum_{j \neq asset} FV_{complementary,\,j}$$

[Inference] This subtraction approach is one of several methods. It is common for excess-earnings style valuations of intangibles, where contributory asset charges serve the same purpose.

#### Highest and Best Use Decision Logic

```mermaid
flowchart TD
    A["Nonfinancial asset"] --> B["Start with current use as presumption"]
    B --> C{"Could another use by market participants increase value?"}
    C -->|"No"| D["Current use is HBU"]
    C -->|"Yes"| E{"Physically possible?"}
    E -->|"No"| D
    E -->|"Yes"| F{"Legally permissible or reasonably possible?"}
    F -->|"No"| D
    F -->|"Yes"| G{"Financially feasible after conversion costs?"}
    G -->|"No"| D
    G -->|"Yes"| H["Alternative use is candidate HBU"]
    H --> I{"Maximises value among feasible uses?"}
    I -->|"Yes"| J["Alternative use is HBU"]
    I -->|"No"| D
    D --> K["Determine valuation premise: in use or in exchange"]
    J --> K
```

**Example F: Land with an alternative highest and best use**

An entity owns a parcel zoned for light industrial use, currently used as a warehouse. Market participants (developers) would demolish the warehouse and build apartments. Rezoning is reasonably obtainable, and the following estimates apply (in CU thousand).

| Item | Industrial (current use) | Residential (alternative) |
| --- | --- | --- |
| Value of completed use | 5,000 | 11,000 |
| Less demolition and site preparation | n/a | (600) |
| Less construction costs | n/a | (4,200) |
| Less rezoning, fees, and permitting | n/a | (300) |
| Less developer profit required by market participants | n/a | (1,400) |
| **Residual land value** | **5,000** | **4,500** |

Hmm, both measures must be on the same basis. Since 5,000 for the industrial use already represents the value of the existing improved property, the comparable figure for the residential use is the residual land value of 4,500, which is *lower* than 5,000.

$$\text{Residual} = 11{,}000 - 600 - 4{,}200 - 300 - 1{,}400 = 4{,}500$$

**Output:** the residential redevelopment produces CU 4,500 thousand, which is below the CU 5,000 thousand value in current use. The alternative is physically possible and arguably legally permissible, but it is **not financially superior**, so HBU remains the current industrial use and fair value is CU 5,000 thousand. This illustrates the rule that a use must maximise value, not merely be possible.

If developer profit were CU 800 thousand instead, the residual would be CU 5,100 thousand, exceeding CU 5,000 thousand, and the residential use would become HBU with fair value of CU 5,100 thousand.

**Example G: Defensive acquisition of a trademark**

In a business combination, the acquirer obtains a competitor's trademark and plans to retire it. Market participants would continue to use the brand and generate royalty-equivalent cash flows with a present value of CU 6,000 thousand.

| Item | CU thousand |
| --- | --- |
| Value based on market participant use (royalty relief) | 6,000 |
| Value based on acquirer's intent to discontinue | 0 |

**Output:** fair value is CU 6,000 thousand. The intangible is recognised at this value, and the acquirer typically amortises it over the period of expected defensive benefit [Unverified: amortisation policy depends on the applicable standard and facts, such as IAS 38 and ASC 350-30].

**Example H: In-use premise and complementary assets**

A production line is valued at CU 20 million assuming a market participant would operate it as part of an integrated plant. The building is worth CU 12 million, and the installed machinery group is worth CU 8 million. If the machinery were sold individually (in exchange), it would fetch CU 4.5 million after removal and decommissioning.

| Premise | Fair value of machinery (CU million) |
| --- | --- |
| In use (installed, as part of the plant) | 8.0 |
| In exchange (removed and sold separately) | 4.5 |

**Output:** the machinery's fair value is CU 8.0 million because the in-use premise maximises value and a market participant would acquire it in place. If the plant were uneconomic and the best option were to scrap the equipment, the in-exchange premise would apply with a lower value.

#### Interaction with Other Standards

| Context | Role of HBU |
| --- | --- |
| IAS 40 (investment property at fair value) | HBU applies. Fair value is based on market participant use, not the owner's plans |
| IAS 16 revaluation | HBU applies. Fair value is based on market participant use for the asset measured |
| IFRS 3 / ASC 805 | HBU applies to acquired identifiable nonfinancial assets, including defensive intangibles |
| IAS 36 | HBU does not apply to *value in use*, which is entity-specific. It applies to fair value less costs of disposal |
| ASC 360 impairment | Uses undiscounted cash flows for recoverability test (entity-specific), with fair value (HBU) used to measure the loss |
| IFRS 13 / ASC 820 disclosure | Disclose when HBU differs from current use, with the reason |

### Interaction of the Three Concepts

The three concepts work in sequence for any given measurement:

| Step | Question | Outcome |
| --- | --- | --- |
| 1 | What is being measured (unit of account)? | Defines the item and aggregation level |
| 2 | In which market would it be sold or transferred (principal or most advantageous)? | Defines the price source and the market participants |
| 3 | For nonfinancial assets, what use by those participants maximises value (HBU and premise)? | Defines the assumptions used in the valuation technique |
| 4 | Which techniques and inputs are appropriate, and what level is the result? | Defines the measurement and hierarchy level |

**Worked integration example (CU thousand):** an entity holds an unlisted 30% stake in a mining company with a mine site. The entity believes a market participant would be a strategic buyer that also operates adjacent sites.

| Question | Conclusion |
| --- | --- |
| Unit of account | The 30% equity interest (from IFRS 9 or ASC 321) |
| Principal market | Private-sale market for mining stakes among strategic and financial investors, based on the entity's access and previous deal flow |
| Market participants | Strategic buyers with synergies and financial buyers without synergies |
| Premium and discount | Discount for lack of marketability, control premium not applicable to a minority stake [Inference] |
| HBU of underlying mine assets | Operating mine (in use), supported by reserves and permits |
| Resulting level | Level 3 because significant inputs (discount rate, commodity price deck, reserve estimates) are unobservable |

### Disclosure

| Requirement | IFRS 13 | ASC 820 |
| --- | --- | --- |
| HBU differs from current use | Disclose fact and reasons (93(i)) | Disclose fact and reasons (820-10-50-2(a)) |
| Valuation technique and inputs (Level 2 and 3) | Required, including changes in technique | Required |
| Principal market | No specific disclosure required, but judgement may be disclosed under IAS 1 | No specific disclosure required, but accounting policy may include it |
| Unit of account | No specific disclosure, but class of assets and liabilities must reflect nature, characteristics, and risks | Same approach |
| Level 3 quantitative inputs | Required | Required, with range and weighted average for public entities |

### Forensic Accounting Perspective

Choices of unit of account, market, and HBU are attractive levers because they change value without changing any quoted data point, and they are often documented only lightly.

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Blockage or size discounts applied to Level 1 holdings | Understating assets to create a reserve (cookie jar) or lowering a gain | Recompute $P \times Q$ from quoted prices and compare to booked values |
| Premium or discount inconsistent with unit of account | Premium applied to a minority holding, or discount applied to a quoted share | Trace adjustments to valuation memos and test against market evidence |
| Principal market selected for higher price without access evidence | Cherry-picking a market that produces favourable marks | Obtain evidence of the entity's actual transactions and market access, and volume data by market |
| Transaction costs deducted from fair value | Understated values (or, for liabilities, overstated) | Review valuation workbooks for deduction of selling costs |
| Transport costs omitted when location is a characteristic | Overstated commodity or inventory fair values | Reconcile prices to delivery location and test cost data |
| HBU assumed to be an unsupported alternative use | Inflating land, property, or intangible values | Test zoning, permitting evidence, feasibility computations, and compare to comparable transactions |
| HBU ignored in a business combination (defensive assets valued at zero or at entity-specific value) | Shifting value from identifiable assets to goodwill or vice versa | Compare PPA to market participant assumptions and review valuation specialist reports |
| Entity-specific synergies embedded in fair value | Overstating acquired asset values | Separate synergies available only to the acquirer from those available to market participants |
| Different principal markets assumed for similar assets within the group | Inconsistent measurement across subsidiaries | Compare valuation policies and market selections across entities |
| Restrictions on sale discounted under US GAAP after ASU 2022-03 | Noncompliant discount | Review equity security valuation policy and contractual terms |

**Forensic procedures (summary)**

1. Obtain the valuation policy and identify the unit of account assumed for each class of fair-valued item, then tie it to the requiring standard.
2. For each class, document the principal market, the evidence of access, and volume data supporting the conclusion.
3. Recompute Level 1 items as quoted price multiplied by quantity and test for any adjustments.
4. Re-perform a sample of valuations using the stated market and the stated costs, and confirm transaction costs are excluded and transport costs are treated consistently.
5. For nonfinancial assets, review the HBU analysis for physical, legal, and financial tests, and test supporting documents (zoning, permits, feasibility studies, comparable transactions).
6. Compare valuations of identical or similar assets across group entities for consistency.
7. Review purchase price allocations for treatment of defensive assets and synergies.
8. Check disclosures for HBU differences and for consistency with the valuation work.

**Illustrative hypothetical:** a property company values a site at its redevelopment value for residential use, citing HBU. Rezoning has not been applied for, local plans designate the area as industrial, and the feasibility study uses a developer profit margin well below market. A forensic review recomputes the residual value with a market-supported margin and finds that the redevelopment case is lower than the current-use value, so the fair value of the site was overstated by a material amount.

[Unverified] Real-world enforcement and academic discussions of aggressive fair value assumptions in property, mining, and purchase price allocation exist. Confirm specific cases and magnitudes from primary sources before citing them.

### Common Pitfalls

- Treating the unit of account as a choice made under IFRS 13 or ASC 820 instead of taking it from the requiring standard.
- Applying blockage discounts to Level 1 holdings.
- Mixing a minority discount into a quoted price that already reflects it.
- Choosing a principal market on the basis of the highest price rather than the greatest volume and level of activity.
- Deducting transaction costs from fair value, or ignoring transport costs when location matters.
- Assuming all entities in a group share the same principal market without checking access.
- Using the entity's intended use rather than market participant HBU.
- Assuming a more valuable use is HBU without testing physical, legal, and financial feasibility, and without netting conversion costs and required developer profit.
- Applying an in-use premise without valuing complementary assets and liabilities consistently.
- Failing to disclose HBU when it differs from current use.

**Key Points**

- Unit of account comes from the standard requiring fair value. Level 1 fair value is $P \times Q$, and blockage factors are prohibited.
- Premiums and discounts are permitted only if they reflect characteristics of the asset or liability and are consistent with the unit of account.
- The principal market has the greatest volume and level of activity and must be accessible to the entity. If none exists, use the most advantageous market.
- Transaction costs are not deducted from fair value but are used to identify the most advantageous market. Transport costs are deducted if location is a characteristic.
- HBU for nonfinancial assets is the market participant use that is physically possible, legally permissible, and financially feasible and that maximises value. The current use is presumed to be HBU.
- Valuation premise is in use or in exchange, and affects how complementary assets are treated.
- Defensive intent does not reduce fair value.
- Forensic risk concentrates on unsupported market selection, inconsistent adjustments, and unsupported HBU claims.

**Conclusion**

Unit of account, principal market, and highest and best use define the measurement problem before any model is run. Getting them right requires that the item being measured is defined by the standard requiring fair value, that the price comes from the market the entity can actually access with the greatest activity, and that nonfinancial assets are valued as market participants would use them rather than as the entity plans to. Preparers should document each judgement and apply it consistently across periods and entities. Forensic accountants should test those same three judgements first, because adjustments that quietly move one of them can change reported value without touching any observable data.

**Next Steps**

- IFRS 13 and ASC 820 valuation techniques: market, income, and cost approaches
- Fair value hierarchy classification and transfers between levels
- Premiums and discounts: control premiums, marketability discounts, and sale restrictions
- Purchase price allocation: market participant synergies and contributory asset charges
- Fair value of liabilities, own credit risk, and the transfer assumption
- Fair value of investment property and revalued property, plant, and equipment
- Portfolio exception for offsetting financial positions
- Forensic analytics for fair value testing and back-testing

**Related Topics**

- IFRS 13 and ASC 820 principles
- Level 3 measurements, calibration, and sensitivity disclosures
- Day-one gains and losses on financial instruments
- Earnings management through fair value estimates