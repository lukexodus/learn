## IFRS 13 and ASC 820 Principles


### Scope and Foundations

IFRS 13 *Fair Value Measurement* (effective 1 January 2013) and ASC 820 *Fair Value Measurement* (the codified successor to FAS 157, with later converging amendments such as ASU 2011-04) define fair value, set out one framework for measuring it, and prescribe related disclosures. They do **not** decide *when* fair value is required. Other standards (IFRS 9, IAS 40, IAS 16 revaluation, IFRS 3, ASC 815, ASC 805, ASC 321 and others) make that decision. IFRS 13 and ASC 820 govern *how* the measurement is done once it is required or permitted.

**Key concepts refresher**

- **Fair value:** the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date. This is an **exit price**, not an entry price.
- **Market participant:** a buyer or seller in the principal (or most advantageous) market who is independent, knowledgeable, able to transact, and willing to transact.
- **Unit of account:** the level at which an asset or liability is aggregated or disaggregated for recognition. It is set by the standard requiring the measurement, not by IFRS 13 or ASC 820.
- **Inputs:** the assumptions market participants would use in pricing. They are **observable** (from market data) or **unobservable** (from entity-developed assumptions).
- **Fair value hierarchy:** a three-level ranking of inputs (Level 1, 2, 3) used for disclosure.

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 13, 1–8 | Objective and scope, exceptions |
| IFRS 13, 9–35 | Definition, asset or liability, transaction, market participants, price, highest and best use |
| IFRS 13, 34–47 | Liabilities and an entity's own equity instruments |
| IFRS 13, 48–56 | Financial instruments with offsetting positions (portfolio exception) |
| IFRS 13, 57–60 | Initial recognition and transaction price |
| IFRS 13, 61–71 and B5–B33 | Valuation techniques and present value techniques |
| IFRS 13, 72–90 | Fair value hierarchy |
| IFRS 13, B37–B47 | Decrease in volume or level of activity |
| IFRS 13, 91–99 | Disclosures |
| IFRS 9, B5.1.2A | Day-one gains and losses |
| ASC 820-10-15 | Scope and exceptions |
| ASC 820-10-35 | Measurement: market, participants, valuation techniques, hierarchy |
| ASC 820-10-30 | Initial measurement |
| ASC 820-10-50 | Disclosures |
| ASC 820-10-35-59 | Net asset value (NAV) practical expedient |
| ASU 2018-13 | Disclosure framework changes for fair value |
| ASU 2022-03 | Contractual sale restrictions on equity securities |

[Unverified] Paragraph references are cited from the general structure of the standards and codification and should be confirmed against current text before use in work papers. Requirements, effective dates, and interpretations vary by jurisdiction and version.

#### Scope Exceptions

| Area | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Share-based payments | Excluded (IFRS 2) | Excluded (ASC 718) |
| Leases | Excluded (IFRS 16) | Excluded (ASC 842), with limited exceptions |
| Measures similar to but not fair value | Net realisable value (IAS 2), value in use (IAS 36) | Comparable exclusions, such as fair-value-like measures in other topics |
| Disclosure exemptions | Plan assets (IAS 19), retirement benefit plan investments (IAS 26), assets with recoverable amount at fair value less costs of disposal (IAS 36) | Plan assets and certain items under specific topics |

### The Fair Value Concept

#### Exit Price and Market-Based Measurement

1. **Exit price:** fair value reflects the price to *sell* the asset or *transfer* the liability. It is not what the entity paid.
2. **Market-based, not entity-specific:** assumptions are those of market participants acting in their economic best interest. The entity's intent to hold or use an item does not change fair value.
3. **Measurement date conditions:** fair value reflects market conditions at the measurement date, not later or earlier.
4. **Orderly transaction:** a transaction with exposure to the market before the measurement date (usual and customary marketing period). Forced liquidation or distressed sales are not orderly.
5. **Characteristics considered:** condition, location, and restrictions on sale or use, if market participants would consider them.

```mermaid
flowchart TD
    A["Standard requires or permits fair value"] --> B["Identify the asset or liability and unit of account"]
    B --> C["Identify principal market, otherwise most advantageous market"]
    C --> D["Identify market participants and their assumptions"]
    D --> E{"Nonfinancial asset?"}
    E -->|"Yes"| F["Determine highest and best use and valuation premise"]
    E -->|"No"| G{"Liability or own equity instrument?"}
    G -->|"Yes"| H["Apply transfer assumption and non-performance risk"]
    G -->|"No"| I["Financial asset: apply exit price"]
    F --> J["Select valuation techniques: market, income, cost"]
    H --> J
    I --> J
    J --> K["Maximise observable inputs and classify in hierarchy"]
    K --> L["Make required disclosures"]
```

#### Unit of Account and Blockage

- The unit of account comes from the standard that requires the measurement. For listed shares it is generally the individual share.
- **Level 1 prices are $P \times Q$:** the quoted price multiplied by the quantity held. A blockage factor (a discount because the holding is large relative to daily trading volume) is **prohibited** under both standards.
- Premiums and discounts that are characteristics of the asset or liability and consistent with the unit of account (for example, a control premium for a controlling stake) are permitted. Premiums and discounts that reflect size as a characteristic of the holding are not.

**Example A: Blockage prohibited**

An entity holds 1,000,000 shares of a listed company. The Level 1 quote is CU 12.50 per share, and average daily volume is 20,000 shares.

$$FV = P \times Q = 12.50 \times 1{,}000{,}000 = 12{,}500{,}000$$

**Output:** fair value is CU 12,500,000, even though selling the entire block would take about 50 trading days and likely depress the price. A blockage discount cannot be applied.

#### Principal Market and Most Advantageous Market

- The **principal market** is the market with the greatest volume and level of activity for the asset or liability. The entity must have access to it at the measurement date.
- Absent evidence to the contrary, the market in which the entity normally transacts is presumed to be the principal market.
- If there is no principal market, use the **most advantageous market**: the one that maximises the amount received (or minimises the amount paid) after transaction and transport costs.
- **Transaction costs** are not a characteristic of the asset and are **not deducted** from fair value. **Transport costs** are deducted if location is a characteristic of the asset.

**Example B: Principal versus most advantageous market**

An asset is sold in two markets. The entity has access to both.

|  | Market A | Market B |
| --- | --- | --- |
| Price | 26 | 25 |
| Transaction costs | (3) | (1) |
| Transport costs | (2) | (2) |
| Net proceeds | 21 | 22 |

| Scenario | Market used | Fair value |
| --- | --- | --- |
| Market A is the principal market | A | 26 − 2 = 24 |
| No principal market (most advantageous = B, net 22 > 21) | B | 25 − 2 = 23 |

**Output:** in both cases transaction costs are excluded from the fair value. In the second case, they are used only to *identify* the most advantageous market.

### Nonfinancial Assets: Highest and Best Use

Fair value of a nonfinancial asset reflects the **highest and best use** from a market participant's perspective. The use must be:

1. **Physically possible:** considers the asset's physical characteristics (location, size, condition).
2. **Legally permissible:** considers legal restrictions such as zoning.
3. **Financially feasible:** generates adequate income or cash flows (considering conversion costs) to produce an investment return market participants require.

The **valuation premise** is either:

- **In use:** the asset delivers maximum value through combination with other assets (value is determined as part of a group, for example machinery in a plant).
- **In exchange:** the asset delivers maximum value on a standalone basis.

The entity's current use is presumed to be highest and best use unless market or other factors suggest a different use would maximise value.

**Example C: Land with a different highest and best use**

An entity measures land currently used for light manufacturing. Market participants would develop it residentially.

| Item | CU thousand |
| --- | --- |
| Value as industrial site (current use) | 3,000 |
| Value for residential development (after demolition, rezoning costs, and developer profit) | 4,200 |

**Output:** fair value is CU 4,200 thousand because the residential use is physically possible, legally permissible (rezoning is reasonably obtainable, [Inference] assuming evidence supports this), and financially feasible. The entity's own plan to continue manufacturing does not matter.

IFRS 13 requires disclosure when the highest and best use of a nonfinancial asset differs from its current use, along with the reason.

### Liabilities and the Entity's Own Equity

#### Transfer Assumption

A liability is **transferred** to a market participant, who assumes the obligation. The liability remains outstanding. It is not settled with the counterparty. The fair value hierarchy for the entity's own liabilities and equity follows these steps:

1. If a **quoted price for the identical item held by another party as an asset** exists, use it, adjusted for features not shared by the asset.
2. If no such price is available, use a **valuation technique from the perspective of a market participant holding the identical item as an asset**.
3. If that is also unavailable, measure the liability from the perspective of a market participant that **owes the liability**.

#### Non-Performance Risk

Fair value of a liability reflects **non-performance risk**, which includes the entity's **own credit risk** and assumes the credit risk is the same before and after the transfer. This means a deterioration in the entity's credit worsens its liability's *reported* fair value in the opposite direction (the liability falls in fair value and a gain arises).

Other principles:

- A **restriction on transfer** of a liability or equity instrument is not a separate input. It is assumed to be reflected in the other inputs.
- A financial liability with a **demand feature** (for example a demand deposit) has fair value no less than the amount payable on demand, discounted from the first date payment could be required.

**Example D: Own credit effect on a liability**

A bond liability with face value and fair value of CU 100 million is measured at fair value. The entity's own credit spread widens by 100 bp, and modified duration is 4.5.

$$\Delta FV \approx -D_{mod} \times \Delta s \times FV = -4.5 \times 0.01 \times 100{,}000{,}000 = -4{,}500{,}000$$

```text
Dr Financial liability                 4,500,000
   Cr OCI - own credit reserve                   4,500,000
```

**Output:** the liability falls to about CU 95.5 million. Under IFRS 9 (fair value option liabilities) and under US GAAP (instrument-specific credit risk for fair value option liabilities), the own-credit component is generally presented in OCI. [Unverified paragraph references: IFRS 9, 5.7.7; ASC 825-10-45-5.]

**Example E: Decommissioning obligation using expected present value**

Expected cash outflow to restore a site in 5 years is CU 1,000,000 (inflation-adjusted). A market participant would require a margin of 8% for bearing the risk, and the credit-adjusted discount rate is 6%.

| Step | Calculation | CU |
| --- | --- | --- |
| Expected cash flow before margin |  | 1,000,000 |
| Add market participant margin | 1,000,000 × 1.08 | 1,080,000 |
| Discount factor | $1/1.06^5$ | 0.747258 |
| Fair value | 1,080,000 × 0.747258 | ≈ 807,039 |

$$FV = \frac{E[CF] \times (1 + m)}{(1 + r)^n} = \frac{1{,}000{,}000 \times 1.08}{1.06^5} \approx 807{,}039$$

**Output:** fair value of about CU 807,039. This illustration is simplified. Real measurements need cash flow probabilities, inflation assumptions, and a consistent treatment of credit risk, so that credit risk is not double-counted between cash flows and discount rate.

### Financial Instruments with Offsetting Positions

An entity that manages a group of financial assets and financial liabilities on the basis of its **net exposure** to market risks (or credit risk) may measure the group at the price that would be received to sell a net long position or paid to transfer a net short position. This is the **portfolio exception** (IFRS 13.48; ASC 820-10-35-18D). Conditions:

1. The entity manages the group on the basis of net exposure, per documented risk management or investment strategy.
2. It provides information on that basis to key management.
3. It is required or elects to measure the items at fair value.
4. For market risk, the exposure to market risk is substantially the same and the duration of exposures is approximately equal.

**Credit valuation adjustment (CVA)** and **debit valuation adjustment (DVA)** reflect counterparty and own non-performance risk in derivative measurements. A single-period approximation:

$$CVA \approx LGD \times PD \times EE \times DF$$

**Example F: CVA on a derivative asset**

Expected exposure (EE) is CU 2,000,000, probability of default (PD) is 2%, loss given default (LGD) is 60%, and discount factor (DF) is 0.97.

$$CVA \approx 0.60 \times 0.02 \times 2{,}000{,}000 \times 0.97 = 23{,}280$$

**Output:** the derivative asset is reduced by about CU 23,280 compared with a risk-free valuation. [Inference] Real CVA models integrate over a time profile of exposures and default probabilities, and may incorporate collateral and netting agreements.

### Valuation Techniques

An entity uses techniques appropriate to the circumstances, with sufficient data available, **maximising observable inputs and minimising unobservable inputs**. One technique may suffice, or several may be used and results weighted.

| Approach | Description | Typical applications |
| --- | --- | --- |
| Market approach | Uses prices and other information from market transactions for identical or comparable items | Listed prices, matrix pricing, EV/EBITDA multiples |
| Income approach | Converts future amounts (cash flows, earnings) to a single present amount | DCF, multi-period excess earnings method (MPEEM), option pricing models |
| Cost approach | Current replacement cost: the amount required to replace service capacity | Specialised property, plant, and equipment |

#### Present Value Techniques

| Technique | Cash flows | Discount rate |
| --- | --- | --- |
| Discount rate adjustment | Single most likely or contractual cash flows | Rate includes risk premium for uncertainty |
| Expected present value (Method 1) | Probability-weighted cash flows, adjusted for risk | Risk-free rate |
| Expected present value (Method 2) | Probability-weighted cash flows, unadjusted | Risk-free rate plus risk premium |

$$FV = \sum_{t=1}^{n} \frac{CF_t}{(1+r)^t}$$

Where the discount rate and cash flows must be internally consistent: if cash flows are post-tax, use a post-tax rate. If cash flows include inflation, use a nominal rate.

#### Option Pricing

For equity-linked instruments, a model such as Black–Scholes or a lattice is commonly used:

$$C = S\,N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

#### Other Principles on Techniques

- **Consistency:** techniques are applied consistently. A change in technique or its application is a change in accounting estimate (IAS 8 / ASC 250) and is disclosed.
- **Calibration:** if the transaction price at initial recognition is fair value and a Level 3 technique will be used later, the technique is calibrated so that at initial recognition it equals the transaction price. Calibration prevents unexplained gaps between model and market.
- **Bid-ask spread:** use the price within the spread most representative of fair value. Mid-market pricing and other conventions are permitted as a practical expedient but not required.
- **Avoid double counting:** an adjustment already reflected in an input (for example, a liquidity premium in a discount rate) must not be applied again.

### Fair Value Hierarchy

The hierarchy prioritises **inputs**, not techniques. A fair value measurement is categorised **in its entirety** at the level of the **lowest-level input that is significant** to the measurement. Assessing significance requires judgement and considers factors specific to the asset or liability.

| Level | Inputs | Examples |
| --- | --- | --- |
| 1 | Unadjusted quoted prices in active markets for identical assets or liabilities that the entity can access at the measurement date | Listed equities on a liquid exchange, exchange-traded futures |
| 2 | Observable inputs other than Level 1 | Quoted prices for similar items, prices in inactive markets, yield curves, implied volatilities, credit spreads, market-corroborated inputs |
| 3 | Unobservable inputs | Private equity valuations, long-dated illiquid derivatives, management cash flow projections |

(svg_diagram) The following figure shows the structure of the fair value hierarchy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 380" width="920" height="380" role="img" aria-labelledby="t d">
<title id="t">Fair Value Hierarchy (svg_diagram)</title>
<desc id="d">Pyramid of three levels of inputs with most reliable, observable inputs at the top and unobservable inputs at the base.</desc>
<rect x="0" y="0" width="920" height="380" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Fair Value Hierarchy (svg_diagram)</text>
<polygon points="360,50 443.6,140 276.4,140" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<polygon points="276.4,140 443.6,140 531.8,235 188.2,235" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<polygon points="188.2,235 531.8,235 620,330 100,330" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="360" y="118" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1</text>
<text x="360" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 2</text>
<text x="360" y="288" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Level 3</text>
<line x1="406" y1="100" x2="640" y2="100" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="488" y1="188" x2="640" y2="188" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="576" y1="283" x2="640" y2="283" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<text x="650" y="96" font-family="sans-serif" font-size="12" fill="#111111">Unadjusted quoted prices, identical items,</text>
<text x="650" y="112" font-family="sans-serif" font-size="12" fill="#111111">active market the entity can access</text>
<text x="650" y="184" font-family="sans-serif" font-size="12" fill="#111111">Observable inputs: similar items, inactive</text>
<text x="650" y="200" font-family="sans-serif" font-size="12" fill="#111111">markets, yield curves, spreads, volatilities</text>
<text x="650" y="279" font-family="sans-serif" font-size="12" fill="#111111">Unobservable inputs reflecting market</text>
<text x="650" y="295" font-family="sans-serif" font-size="12" fill="#111111">participant assumptions, entity data last</text>
<text x="60" y="355" font-family="sans-serif" font-size="12" fill="#333333">Highest priority and reliability at the top. Classification is by the lowest-level significant input.</text>
</svg>

#### Level 1 Adjustments

An adjustment to a Level 1 price generally moves the result into a lower level. Adjustments are permitted in limited cases, such as:

- a large number of similar items for which a quoted price is not readily available for each (alternative pricing method used),
- a quoted price that is not representative because of a significant event after market close, or
- use of a quoted price for the identical item held as an asset when measuring a liability or the entity's own equity.

#### Level 2 Inputs

Level 2 includes quoted prices for similar assets, quoted prices in inactive markets, and inputs other than quotes that are observable (interest rates, yield curves, implied volatilities, credit spreads) or **market-corroborated**. An adjustment based on an unobservable input that is significant moves the whole measurement to Level 3.

**Example G: Classifying a corporate bond**

An entity holds a corporate bond with fair value of about CU 48 million, duration 5. The valuation uses:

| Input | Source | Observable? |
| --- | --- | --- |
| Government yield curve | Market data provider | Yes |
| Credit spread from comparable listed bonds | Market data | Yes |
| Illiquidity adjustment of 40 bp | Management estimate | No |

$$\Delta FV \approx 0.0040 \times 5 \times 50{,}000{,}000 = 1{,}000{,}000 \quad (\approx 2\%\text{ of fair value})$$

**Output:** the unobservable adjustment moves the value by about CU 1.0 million. If management judges this *significant* to the measurement in its entirety, the bond is Level 3. If it is not significant, the bond remains Level 2. [Inference] Neither standard sets a numeric threshold for significance. Entities usually document an internal policy and apply it consistently.

#### Unobservable Inputs

Level 3 inputs reflect the assumptions market participants would use, including assumptions about risk. They are developed using the **best information available**, which may include the entity's own data, adjusted if reasonably available information indicates market participants would use different data. The entity need not undertake exhaustive efforts to obtain market participant information.

### Decrease in Volume or Level of Activity

A significant decrease in volume or activity relative to normal periods calls for further analysis. Indicators include:

- few recent transactions,
- price quotes not developed using current information,
- prices varying substantially over time or among market makers,
- indices previously highly correlated no longer correlated,
- a significant increase in implied liquidity risk premiums or in the bid-ask spread, or
- a significant decline in new issuance.

If the market is not active or a transaction is not orderly, the entity:

1. evaluates whether the transaction is orderly, giving little or no weight to transaction prices that are not,
2. may use multiple valuation techniques, weighting indications, and
3. adjusts quoted prices or applies a technique such as DCF, calibrated to market participant assumptions at the measurement date.

Even in disrupted markets, the objective stays an orderly-transaction exit price, not a distressed price.

### Initial Recognition and Day-One Gains or Losses

In many cases the **transaction price equals fair value**. It may not when the transaction is between related parties, occurs under duress, the unit of account differs, or occurs in a market that is not the principal market.

| Topic | IFRS 9 | US GAAP |
| --- | --- | --- |
| Default | Initial measurement at fair value. If the transaction price differs from fair value and fair value is not evidenced by a Level 1 price or a technique using only observable data, the difference is deferred | Difference between transaction price and fair value is generally recognised in earnings unless the relevant topic says otherwise |
| Recognition of deferred amount | Only to the extent it arises from a change in a factor, including time, that market participants would consider | No equivalent deferral rule for fair value |

[Inference] Where a Level 3 derivative is acquired at zero premium and the model shows a CU 500,000 gain, IFRS 9 reporters generally carry the instrument at the transaction-adjusted amount and release the difference over time. US GAAP reporters assess whether the difference is a day-one gain supported by the facts (for example, a dealer market versus principal market difference). The practice differs by entity and fact pattern.

### Disclosures

#### Core Requirements Under IFRS 13 (91–99)

| Requirement | Detail |
| --- | --- |
| Recurring and nonrecurring measurements | Fair value at the end of the period and, for nonrecurring, the reasons for measurement |
| Hierarchy level | Level for each class of assets and liabilities |
| Transfers between Level 1 and Level 2 | Amounts, reasons, and policy for determining when transfers occur |
| Techniques and inputs (Level 2 and 3) | Description of technique, inputs, and changes in technique with reasons |
| Quantitative information on significant unobservable inputs (Level 3) | Inputs and, where applicable, range |
| Level 3 reconciliation (recurring) | Opening to closing, including gains and losses (profit or loss and OCI), purchases, sales, issues, settlements, transfers into or out of Level 3 |
| Unrealised gains or losses in profit or loss | For Level 3 items held at the end of the period |
| Valuation processes (Level 3) | Policies and procedures used |
| Sensitivity (Level 3 recurring) | Narrative description of sensitivity. For financial instruments, the effect of reasonably possible alternative inputs if significant |
| Highest and best use | If different from current use, with reasons |
| Items not at fair value | Fair value disclosed with hierarchy for assets and liabilities measured at amortised cost (financial instruments) |
| Format | Tabular unless another format is more appropriate |

#### Core Requirements Under ASC 820-10-50

| Requirement | Detail |
| --- | --- |
| Fair value and level | By class, for recurring and nonrecurring |
| Techniques and inputs (Level 2 and 3) | Description and changes |
| Quantitative information on significant unobservable inputs (Level 3) | Range and weighted average (nonpublic entities are exempt from some items) |
| Level 3 reconciliation (recurring) | Opening to closing, including changes in unrealised gains and losses in OCI (added by ASU 2018-13) |
| Unrealised gains or losses | In earnings, for Level 3 items held at the reporting date |
| Narrative on measurement uncertainty | Describes uncertainty in measurement as of the reporting date |
| NAV expedient | Investments measured using NAV per share (or equivalent) are **not categorised** in the hierarchy but disclosed to permit reconciliation to the balance sheet |

#### Key Differences After ASU 2018-13

| Topic | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Transfers between Level 1 and Level 2 | Disclosed, including policy | Removed from required disclosures |
| Valuation processes (Level 3) | Required | Removed as a requirement |
| Sensitivity of Level 3 | Narrative plus quantitative effect for financial instruments if significant | Narrative on measurement uncertainty, not future sensitivity |
| Range and weighted average of unobservable inputs | Quantitative information required, with no mandatory weighted average | Range and weighted average required for public entities |
| NAV practical expedient | Not available | Available (ASC 820-10-35-59) |
| Contractual sale restrictions on equity securities | Considered under general principles of unit of account [Unverified] | ASU 2022-03: not part of the unit of account, so no discount for the restriction |

**Example H: Level 3 roll-forward**

| Item | CU thousand |
| --- | --- |
| Opening balance | 5,000 |
| Total gains in profit or loss | 300 |
| Total gains in OCI | 120 |
| Purchases | 800 |
| Sales | (400) |
| Settlements | (200) |
| Transfers into Level 3 | 150 |
| Transfers out of Level 3 | (250) |
| **Closing balance** | **5,520** |

$$Closing = Opening + Gains_{P\&L} + Gains_{OCI} + Purchases - Sales - Settlements + Transfers_{in} - Transfers_{out}$$



$$5{,}000 + 300 + 120 + 800 - 400 - 200 + 150 - 250 = 5{,}520$$

**Example I: Quantitative information on significant unobservable inputs**

| Class | Fair value (CU thousand) | Technique | Unobservable input | Range | Weighted average |
| --- | --- | --- | --- | --- | --- |
| Unlisted equity | 12,000 | DCF | Discount rate | 11% to 15% | 13% |
| Unlisted equity | 12,000 | DCF | Terminal growth rate | 1.5% to 3.0% | 2.2% |
| Illiquid corporate bonds | 4,500 | DCF | Credit spread (bp) | 250 to 600 | 410 |

**Example J: NAV expedient**

An entity holds a private fund interest with NAV of CU 8,000 thousand and measures it using the NAV practical expedient under US GAAP. The investment is excluded from the hierarchy table, and a separate line reconciles the hierarchy total to the balance sheet total. Under IFRS 13 no such expedient exists, so the entity measures fair value with a technique and categorises the result (often Level 3).

### IFRS 13 and ASC 820 Comparison

| Topic | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Definition | Exit price, orderly transaction, market participants | Substantially the same |
| Convergence | Issued 2011, converged with ASC 820 | Amended by ASU 2011-04 |
| Principal market and most advantageous market | Same approach | Same approach |
| Highest and best use | Same approach | Same approach |
| Blockage factors | Prohibited at Level 1 | Prohibited at Level 1 |
| Portfolio exception | Financial assets, liabilities, and other contracts in IFRS 9 scope | Financial instruments and derivatives |
| NAV practical expedient | None | Available for certain investments |
| Day-one gains and losses | Deferral under IFRS 9 when unobservable inputs are significant | Generally recognised in earnings |
| Level 3 disclosures | Valuation processes and sensitivity required | Range and weighted average required for public entities; valuation processes removed |
| Contractual restrictions on equity securities | No specific amendment | ASU 2022-03 prohibits a discount for contractual sale restrictions |
| Scope exclusions | IFRS 2, IFRS 16 | ASC 718, ASC 842 |

[Unverified] The IASB completed a post-implementation review of IFRS 13 and concluded the standard was generally working as intended, with some areas identified for improvement. Confirm current status and any amendments before relying on this point.

### Forensic Accounting Perspective

Fair value measurements, especially at Level 3, convert management judgement into reported earnings, regulatory capital, covenants, and compensation. They are therefore a primary target for both error and deliberate manipulation.

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Large Level 3 balances with unchanged valuation inputs period after period | Stale marks that conceal impairment | Compare inputs and model parameters across periods and against market data |
| Transfers from Level 2 to Level 3 (or out of Level 3) near period ends | Selective categorisation, or obscuring unobservable inputs | Analyse the timing and rationale of transfers and the significance assessments |
| Valuation results consistently fall at the favourable end of a range | Management bias in selecting inputs | Compare point estimates to independent range, back-test against subsequent sale prices |
| Single broker quote used without corroboration | Reliance on a quote from an interested counterparty | Obtain multiple quotes, test whether quotes are executable or indicative |
| Related-party transaction price used as fair value | Non-arm's-length price used to set marks | Test for orderly transaction and market participant characteristics |
| Day-one gains recognised on Level 3 instruments | Premature profit recognition | Compare to transaction price and calibration, review deferral requirements under IFRS 9 |
| Blockage discounts or premiums applied inconsistently with unit of account | Management adjustments prohibited at Level 1 | Review valuation policies and examine adjustments |
| Own credit improvement and deterioration recorded in P&L when OCI presentation is required | Misclassification of gains and losses | Trace own-credit calculations and classification |
| Changes in valuation technique without disclosure | Estimate changes that move earnings | Compare techniques year over year, test disclosure |
| Valuation specialist's report not consistent with booked values | Pressure to meet earnings targets | Reperform valuation, compare to the specialist's conclusions, review engagement terms |
| No disclosure of unobservable input ranges or sensitivities | Concealing valuation uncertainty | Compare disclosures against IFRS 13.93 or ASC 820-10-50 checklists |
| Level 3 roll-forward does not foot | Errors or hidden items | Recompute the reconciliation and tie to the ledger |

**Forensic procedures (summary)**

1. Obtain the valuation policy, model inventory, and governance framework, including who approves valuations and any link to compensation.
2. Extract the full population of fair value assets and liabilities and the level assigned, then reconcile to the general ledger and disclosures.
3. Independently re-perform a sample of valuations using external market data, and quantify the effect of alternative inputs.
4. Back-test fair values against subsequent transaction prices, settlements, and sales.
5. Test the significance assessment used to determine hierarchy level and its consistency.
6. Verify that inputs used (discount rates, volatilities, multiples) can be traced to market evidence.
7. Review transfers between levels and day-one gains and losses with supporting documentation.
8. Check disclosures for completeness, including Level 3 reconciliations, quantitative inputs, and sensitivity.
9. Interview valuation staff, finance management, and external specialists, and review communications about pricing pressure.

**Illustrative hypothetical:** a fund manager values illiquid private debt at amounts above recent secondary-market indications, using a discount rate toward the bottom of its own range. Management fees depend on reported net asset value. A forensic back-test against later sale prices shows consistent overvaluation, and the model's discount rate cannot be supported by observable comparable credit spreads.

[Unverified] Valuation failures involving Level 3 structured credit and complex derivatives around 2007–2009 are widely reported in enforcement actions and academic literature. Details and magnitudes should be confirmed from primary sources before being cited.

### Common Pitfalls

- Applying a blockage discount to a Level 1 holding.
- Deducting transaction costs from fair value.
- Using entity-specific assumptions rather than market participant assumptions.
- Ignoring the highest and best use of a nonfinancial asset because of the entity's current use.
- Failing to include non-performance risk (own credit) when measuring a liability.
- Double-counting risk in both cash flows and discount rates.
- Classifying the whole measurement by the technique used rather than by the lowest-level significant input.
- Using distressed transaction prices when the market is not orderly.
- Recognising day-one gains on Level 3 instruments without checking IFRS 9 deferral rules.
- Omitting or inconsistently presenting Level 3 reconciliations, ranges, and sensitivities.

**Key Points**

- Fair value is an exit price in an orderly transaction between market participants at the measurement date. It is market-based, not entity-specific.
- The unit of account is determined by the standard requiring the measurement. Blockage factors are prohibited at Level 1.
- Use the principal market, or the most advantageous market if none exists. Exclude transaction costs and include transport costs when location is a characteristic.
- Nonfinancial assets are measured at highest and best use (physically possible, legally permissible, financially feasible).
- Liabilities and own equity instruments are measured on a transfer basis and include non-performance risk.
- Valuation techniques maximise observable inputs. Hierarchy classification follows the lowest-level significant input.
- IFRS 13 and ASC 820 are substantially converged, with differences in the NAV practical expedient, day-one gains and losses, Level 3 disclosures, and contractual sale restrictions on equity securities.
- Forensic risk concentrates on Level 3 inputs, transfers between levels, day-one gains, and disclosure completeness.

**Conclusion**

IFRS 13 and ASC 820 give the same core answer to the question of what fair value means and how to measure it: a market-participant exit price built from the most observable inputs available. The principles on market selection, highest and best use, liabilities, and the hierarchy are where most practical judgement sits, and the residual differences between the frameworks matter mainly for NAV-based investments, day-one gains, and disclosure detail. Preparers should document the unit of account, market, technique, and significance assessment for each class. Forensic accountants should test those same judgements, starting with Level 3 inputs, transfers, and the consistency between valuation, classification, and disclosure.

**Next Steps**

- Valuation techniques in depth: discounted cash flow, multiples, and option pricing models
- Level 3 measurement: unobservable inputs, calibration, and sensitivity analysis
- Fair value of derivatives: CVA, DVA, funding valuation adjustment, and collateral
- Fair value in business combinations (IFRS 3 and ASC 805): intangible asset valuation and MPEEM
- Impairment testing and recoverable amount versus fair value less costs of disposal
- Fair value option and own-credit presentation
- Fair value of investment properties and revalued property, plant, and equipment
- Forensic analytics for valuation testing and back-testing

**Related Topics**

- Fair value hierarchy classification and transfers between levels
- Day-one gains and losses on financial instruments
- Net asset value practical expedient and investment fund valuation
- Earnings management through fair value estimates