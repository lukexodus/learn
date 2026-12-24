## Derivative Definitions, Instruments, and Valuation


### Overview and Purpose

Derivatives are contracts whose value depends on an underlying variable such as an interest rate, exchange rate, commodity price, equity price, credit event or index. They are used to hedge risk, to gain or adjust exposure, to speculate and to arbitrage. Accounting for them rests on three questions:

1. **Is the contract a derivative, or does it contain one?** This depends on the definitions and scope exceptions in IFRS 9 *Financial Instruments* and ASC 815 *Derivatives and Hedging*.
2. **What kind of instrument is it, and what are its economics?** This covers forwards, futures, swaps, options and credit derivatives.
3. **What is its fair value?** Derivatives are generally measured at fair value under IFRS 13 *Fair Value Measurement* and ASC 820 *Fair Value Measurement*, with valuation models, market inputs and valuation adjustments.

Refresher: **fair value** is the price that would be received to sell an asset, or paid to transfer a liability, in an orderly transaction between market participants at the measurement date (an exit price). **Notional amount** is the reference quantity used to compute payments and does not usually represent the amount at risk. **Hedge accounting** is an optional regime that aligns the timing of gain or loss recognition on a hedging instrument with the hedged item. It is separate from the definition and valuation topics covered here.

**Key Points**

- IFRS 9 defines a derivative by three characteristics: a value that changes with an underlying, no (or a small) initial net investment, and settlement at a future date. ASC 815 requires an underlying and a notional amount (or payment provision), no or small initial net investment, and net settlement (explicit, by market mechanism, or by delivery of an asset readily convertible to cash).
- Scope exceptions matter as much as the definition. Own-use or normal purchase and sale contracts, insurance contracts, loan commitments, own-equity contracts and share-based payments can fall outside derivative accounting.
- **Embedded derivatives** can sit inside host contracts and must be assessed. Failing to identify them is a common source of misstatement.
- Derivatives are initially recognised at fair value and, unless designated in a qualifying hedge, subsequently measured at fair value through profit or loss.
- Valuation relies on **no-arbitrage relationships**, **discounted cash flow** (DCF) and **option pricing models**, along with valuation adjustments such as **credit valuation adjustment (CVA)** and **debit valuation adjustment (DVA)**.
- The **fair value hierarchy** (Levels 1, 2 and 3) governs disclosure and the recognition of day-one gains. Level 3 derivatives are a recurring forensic focus because they depend on unobservable inputs.
- Notional amounts are poor indicators of risk. Fair value, collateral and netting arrangements are more informative.
- Recent standard-setting has changed the scope boundaries. ASU 2025-07 adds a US GAAP scope exception for certain contracts based on operations or activities specific to a party, and IFRS 9 has been amended for contracts referencing nature-dependent electricity.

### Definition of a Derivative

#### IFRS 9 Definition

IFRS 9 (Appendix A) defines a derivative as a financial instrument or other contract within its scope with all three of the following characteristics:

1. Its **value changes in response to a change in a specified underlying**, such as an interest rate, financial instrument price, commodity price, foreign exchange rate, index of prices or rates, credit rating or credit index, or other variable. For a non-financial variable, the variable must **not be specific to a party to the contract**.
2. It requires **no initial net investment**, or an initial net investment smaller than would be required for other types of contracts expected to have a similar response to changes in market factors.
3. It is **settled at a future date**.

#### ASC 815 Definition

ASC 815-10-15-83 defines a derivative instrument as a financial instrument or other contract with all of the following characteristics:

1. It has **one or more underlyings and one or more notional amounts or payment provisions or both**, which determine the amount of the settlement and, in some cases, whether settlement is required.
2. It requires **no initial net investment**, or a smaller net investment than would be required for other contracts with a similar response to market changes.
3. Its terms **require or permit net settlement**, it can readily be settled net by a means outside the contract, or it provides for delivery of an asset that puts the recipient in a position not substantially different from net settlement.

#### Comparison

| Feature | IFRS 9 | ASC 815 |
| --- | --- | --- |
| Underlying | Required, with non-financial variables not specific to a party | Required, with scope exceptions for certain underlyings, including (from ASU 2025-07) those based on operations or activities specific to a party |
| Notional or payment provision | Not an explicit characteristic | Explicit characteristic |
| Initial net investment | None or smaller than comparable contracts | None or smaller than comparable contracts |
| Net settlement | Not an explicit characteristic of the definition (relevant to the own-use scope test for non-financial items) | Explicit characteristic, including by means outside the contract and by asset delivery |
| Settlement at a future date | Explicit | Implicit in settlement mechanics |
| Treatment of own-use contracts | Excluded if entered and held for own-use requirements, unless designated at fair value through profit or loss | Normal purchases and normal sales exception, which requires documentation |

#### Key Concepts

**Underlying and notional.** The underlying determines the contract's value, and the notional or payment provision converts changes in the underlying into cash flows. In an interest rate swap on $10,000,000 notional, the notional is usually not exchanged, so the exposure is far smaller than the notional.

**Initial net investment.** A derivative requires little or no initial net investment relative to the exposure obtained. Premiums on options and upfront payments on off-market swaps are small relative to the exposure, so they do not preclude a derivative. A contract that requires a full upfront payment equal to the exposure, such as an outright share purchase, fails this test.

**Net settlement (ASC 815).** A contract meets the net settlement criterion where:

- Its terms explicitly permit net settlement.
- It can readily be settled net by a means outside the contract, for example through an exchange or an established market mechanism.
- It provides for delivery of an asset that is readily convertible to cash, for example a commodity or a share traded in a deep market.

**Future settlement.** Settlement at a future date distinguishes derivatives from spot contracts. Regular-way purchases and sales of financial assets within conventional settlement periods are treated as spot transactions and not as derivatives.

```mermaid
flowchart TD
    A["Contract or instrument"] --> B{"Scope exclusion applies? Own use, insurance, loan commitment, own equity, share-based payment"}
    B -- "Yes" --> X["Outside derivative accounting: apply other guidance"]
    B -- "No" --> C{"Value responds to an underlying that is not specific to a party?"}
    C -- "No" --> X
    C -- "Yes" --> D{"No initial net investment, or smaller than a comparable contract?"}
    D -- "No" --> X
    D -- "Yes" --> E{"IFRS: settled at a future date. US GAAP: notional or payment provision and net settlement?"}
    E -- "No" --> X
    E -- "Yes" --> F["Derivative: measure at fair value; hedge accounting only if designated and qualifying"]
```

### Scope Exceptions and Special Cases

#### IFRS 9 Scope Exclusions (Selected)

| Item | Treatment |
| --- | --- |
| Interests in subsidiaries, associates and joint ventures | Governed by IFRS 10, IAS 27, IAS 28 and IFRS 11, with limited exceptions |
| Insurance contracts | Governed by IFRS 17, except financial guarantees and certain derivatives embedded in insurance contracts |
| Share-based payment | Governed by IFRS 2, with exceptions for certain contracts to buy or sell non-financial items |
| Contingent consideration in a business combination (acquirer) | IFRS 3; measured at fair value through profit or loss when classified as a liability |
| Forward contract between acquirer and seller to buy or sell an acquiree in a business combination | Excluded if the term does not exceed a reasonable period to complete the transaction |
| Loan commitments | Generally outside IFRS 9 derivative treatment, except those designated at fair value through profit or loss, settled net, or at below-market interest rate |
| Rights and obligations within IFRS 16 | Governed by IFRS 16, with derecognition and impairment exceptions |
| Own equity instruments | IAS 32 classification, with some exceptions |

#### Own-use Contracts for Non-financial Items (IFRS 9)

A contract to buy or sell a non-financial item that can be settled net in cash, or by exchanging financial instruments, is treated as a financial instrument. The exception is a contract entered into and held for the purpose of receipt or delivery of a non-financial item in accordance with the entity's expected purchase, sale or usage requirements (**own use**).

A contract can be settled net where any of the following applies:

- The contract terms permit net settlement.
- The ability to settle net is not explicit, but the entity has a **practice of settling similar contracts net**.
- For similar contracts, the entity has a practice of **taking delivery and selling shortly after delivery** to generate a profit from short-term price fluctuations or dealer's margin.
- The non-financial item is **readily convertible to cash**.

Written options on non-financial items that can be settled net are always within scope as derivatives and cannot qualify for own use. An entity may irrevocably designate an own-use contract at fair value through profit or loss at inception if doing so eliminates or significantly reduces an accounting mismatch.

The IASB has amended IFRS 9 and IFRS 7 for contracts referencing nature-dependent electricity (for example certain renewable power purchase agreements), clarifying how the own-use requirements apply and extending hedge accounting and disclosure provisions for such contracts. The amendments take effect for annual periods beginning on or after 1 January 2026, with early application permitted, and the precise wording should be confirmed against the IFRS Foundation text.

#### ASC 815 Scope Exceptions (Selected)

| Exception | Summary |
| --- | --- |
| Normal purchases and normal sales (NPNS) | Contracts that provide for purchase or sale of something other than a financial instrument or derivative, in quantities expected to be used or sold in the normal course of business, with probable physical delivery; requires documentation of the election |
| Certain insurance contracts | Contracts that provide for payment only on a specified insurable event |
| Certain financial guarantee contracts | Guarantees payable only on credit failure of the guaranteed party, and not on market changes |
| Certain contracts not traded on an exchange | Underlyings such as climatic or geological variables, or the price or value of a non-financial asset of one party that is not readily convertible to cash |
| Contracts indexed to own stock | Governed by ASC 815-40 where classified in equity |
| Regular-way security trades | Settlement within the time period customary in the market |
| Certain loan commitments | Loan commitments excluded from derivative treatment for holders and certain issuers (for example, those not held for sale) |
| Share-based payment arrangements | ASC 718 |
| Contracts with underlyings based on operations or activities specific to a party (new) | Added by ASU 2025-07 |

**ASU 2025-07.** The FASB issued ASU 2025-07 on 29 September 2025, refining the scope of ASC 815 and clarifying the guidance on share-based noncash consideration from a customer. The ASU introduces a new scope exception in ASC 815-10-15-59(e) for contracts whose underlying is based on operations or activities specific to one of the parties. The exception applies to non-exchange-traded contracts, and it responds to concerns that the derivative definition was being applied too broadly to contracts tied to a party's own performance. Illustrations include underlyings such as regulatory approval, gross profit and the outcome of litigation in which the entity is engaged. In assessing whether an underlying is specific to a party, the entity need not consider whether the outcome is within its control. The Board also decided that the exception should capture the activities of the entity's parent, subsidiaries and affiliates, not just those of the contracting legal entity. The amendments are effective for fiscal years beginning after 15 December 2026, including interim periods, and an entity that adopts early must apply both parts of the ASU concurrently. Under modified retrospective transition, an entity may elect, instrument by instrument, to measure contracts that are no longer derivatives in their entirety at fair value through earnings, and to stop applying the fair value option to contracts whose embedded features are no longer bifurcated. Contracts that leave derivative accounting need to be accounted for under other applicable guidance, so entities should reassess affected contracts (for example R&D funding, litigation funding and certain milestone-based arrangements) at adoption. [9334b914 0629 4cd5 a924 1aa521b2f300 +7](https://iasplus.com/content/9334b914-0629-4cd5-a924-1aa521b2f300)

### Embedded Derivatives

An **embedded derivative** is a component of a hybrid contract that includes a non-derivative host, with the effect that some of the hybrid's cash flows vary similarly to a stand-alone derivative. Examples include an equity-index return in a note, a commodity price escalator in a lease or supply contract, a foreign currency feature in a purchase contract and a call or put option in a debt instrument.

**IFRS 9 approach.**

- If the host is a **financial asset within the scope of IFRS 9**, the entire hybrid is classified and measured as a single instrument by applying the contractual cash flow characteristics test. No bifurcation takes place.
- If the host is not an IFRS 9 financial asset (for example a financial liability, a lease or a sales contract), the embedded derivative is **separated** when (a) its economic characteristics and risks are not closely related to those of the host, (b) a separate instrument with the same terms would meet the derivative definition and (c) the hybrid is not measured entirely at fair value through profit or loss.
- The entity may instead designate the whole hybrid contract at fair value through profit or loss (the fair value option), subject to conditions.

**ASC 815-15 approach.** An embedded feature is separated from its host when (a) it is not clearly and closely related to the host, (b) the hybrid is not remeasured at fair value through earnings, and (c) a separate instrument with the same terms would be a derivative. The test applies to financial and non-financial hosts alike. An election to measure the entire hybrid at fair value is available for qualifying financial instruments.

```mermaid
flowchart TD
    A["Hybrid contract with a possible embedded feature"] --> B{"IFRS 9: host is a financial asset within scope?"}
    B -- "Yes" --> C["Classify and measure the whole hybrid; no separation"]
    B -- "No" --> D{"Feature closely related to host?"}
    D -- "Yes" --> E["No separation"]
    D -- "No" --> F{"Separate instrument with same terms would be a derivative?"}
    F -- "No" --> E
    F -- "Yes" --> G{"Whole hybrid measured at fair value through profit or loss?"}
    G -- "Yes" --> H["No separation; whole contract at fair value"]
    G -- "No" --> I["Separate: embedded derivative at fair value through profit or loss, host under applicable standard"]
```

| Feature | Typical assessment |
| --- | --- |
| Interest rate floor or cap in a loan where the strike is at or out-of-the-money at inception and not leveraged | Generally closely related |
| Prepayment option on debt with exercise price approximately equal to amortised cost on each exercise date | Generally closely related |
| Equity-index-linked return on a debt host | Not closely related; separate |
| Commodity-price-linked payments in a debt host | Not closely related; separate |
| Inflation-indexed rent in a lease where the index relates to the economic environment of the lessee | Generally closely related |
| Foreign currency feature in a contract not denominated in the functional currency of either party, a currency commonly used in the area or the currency in which the related good or service is routinely denominated | Not closely related; separate |
| Credit-linked feature that transfers credit risk of an unrelated third party | Not closely related; separate |
| Conversion option in debt convertible into the issuer's own shares | Depends on equity classification (IAS 32, ASC 815-40) |

Entities typically screen purchase, sales, lease, debt, licensing and joint venture contracts for embedded features, since feature identification depends on reading contract terms and not on contract labels. [Inference] Contracts denominated in a foreign currency and long-term commodity contracts with price formulas are the most common sources of undetected embedded derivatives.

### Derivative Instruments

#### Classification of Derivatives

| Dimension | Categories |
| --- | --- |
| By payoff structure | Forwards and futures (linear), swaps (series of forwards), options (non-linear), credit derivatives (event-driven) |
| By underlying | Interest rate, foreign exchange, equity, commodity, credit, inflation, weather, emissions, volatility |
| By trading venue | Exchange-traded (standardised, centrally cleared) and over-the-counter (OTC; bespoke, bilateral or cleared) |
| By settlement | Physical delivery or cash (net) settlement |
| By complexity | Plain vanilla and exotic (barrier, Asian, lookback, digital, basket) |

#### Core Instruments

| Instrument | Description | Payoff at maturity | Typical use |
| --- | --- | --- | --- |
| Forward | OTC agreement to buy or sell an asset at a fixed price at a future date | $S_T - K$ for the buyer | Hedge FX, commodity or interest rate exposure |
| Futures | Exchange-traded standardised forward with daily settlement (mark-to-market) | $S_T - K$, settled daily | Hedge or gain exposure with low credit risk |
| Interest rate swap | Exchange of fixed and floating interest payments on a notional | Fixed leg minus floating leg | Convert fixed to floating debt or the reverse |
| Cross-currency swap | Exchange of principal and interest in two currencies | Net of both legs | Hedge foreign-currency debt or investments |
| Forward rate agreement (FRA) | OTC contract fixing a future interest rate on a notional for a period | Difference between market and fixed rate, discounted | Hedge a single future rate reset |
| Call option | Right, not obligation, to buy at strike price | $\max(S_T - K, 0)$ for the holder | Gain upside or hedge short exposure |
| Put option | Right, not obligation, to sell at strike price | $\max(K - S_T, 0)$ for the holder | Downside protection |
| Cap and floor | Series of call (cap) or put (floor) options on interest rates | Strip of caplets or floorlets | Limit floating-rate exposure |
| Collar | Long cap plus short floor, or long put plus short call | Bounded exposure | Reduce premium cost for protection |
| Swaption | Option to enter into a swap | Option on swap value | Hedge contingent rate exposure |
| Credit default swap (CDS) | Buyer pays periodic spread and receives protection payment on a credit event | $(1-R)\times N$ on default | Hedge or take credit exposure |
| Total return swap (TRS) | One party pays the total return of an asset and receives a funding rate | Asset return minus funding rate | Synthetic exposure, financing |
| Commodity swap | Exchange of fixed and floating commodity prices | Fixed price minus market average | Hedge commodity cost or revenue |
| Equity swap or forward | Exchange of equity return for interest or another return | Equity return minus funding | Synthetic equity exposure |
| Inflation swap | Exchange of fixed rate for realised inflation | Realised inflation minus fixed | Hedge inflation-linked liabilities |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" aria-label="Option payoffs at expiry">
<title>Long Call and Long Put Payoffs at Expiry (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Long Call and Long Put Payoffs at Expiry (svg_diagram)</text>
<rect x="30" y="45" width="340" height="205" fill="#e8f0fe" stroke="none" />
<rect x="410" y="45" width="340" height="205" fill="#fff4e0" stroke="none" />
<line x1="40" y1="200" x2="360" y2="200" stroke="#333333" stroke-width="1.5" />
<line x1="40" y1="60" x2="40" y2="200" stroke="#333333" stroke-width="1.5" />
<polyline points="40,200 200,200 360,80" fill="none" stroke="#1a56b0" stroke-width="3" />
<line x1="200" y1="195" x2="200" y2="205" stroke="#333333" stroke-width="1.5" />
<text x="200" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Strike K</text>
<text x="200" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Long call payoff</text>
<text x="200" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Underlying price at expiry</text>
<text x="48" y="76" font-family="Arial, sans-serif" font-size="11" fill="#111111">Payoff</text>
<line x1="420" y1="200" x2="740" y2="200" stroke="#333333" stroke-width="1.5" />
<line x1="420" y1="60" x2="420" y2="200" stroke="#333333" stroke-width="1.5" />
<polyline points="420,80 580,200 740,200" fill="none" stroke="#c62828" stroke-width="3" />
<line x1="580" y1="195" x2="580" y2="205" stroke="#333333" stroke-width="1.5" />
<text x="580" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Strike K</text>
<text x="580" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Long put payoff</text>
<text x="580" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Underlying price at expiry</text>
<text x="428" y="76" font-family="Arial, sans-serif" font-size="11" fill="#111111">Payoff</text>
<text x="390" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Payoffs shown before premium: the holder's maximum loss is the premium paid, while the writer's loss is potentially large</text>
</svg>

#### Market Structure and Credit Risk

| Feature | Exchange-traded | OTC bilateral | OTC centrally cleared |
| --- | --- | --- | --- |
| Standardisation | High | Bespoke | Standardised cleared products |
| Counterparty | Clearing house | Direct counterparty | Central counterparty (CCP) |
| Margining | Initial and variation margin | Per credit support annex (CSA); regulatory margin for some participants | Initial and variation margin |
| Price transparency | High | Low | Moderate |
| Valuation level (typical) | Level 1 | Level 2 or 3 | Level 2 |
| Credit exposure | Low | Counterparty-specific | Low, with CCP risk |

**Margin and settlement.** Variation margin on some cleared derivatives is legally structured as settlement of the derivative's exposure and not as collateral. Where so structured, the derivative's carrying amount is reduced by the margin paid or received. Where it is collateral, the margin is recorded separately. The accounting depends on the legal terms of the clearing arrangement and must be assessed contract by contract. [Inference]

**Notional versus exposure.** Gross notional is a measure of activity and not risk. Fair value, potential future exposure, collateral and netting determine credit exposure.

### Fair Value Measurement of Derivatives

#### Principles (IFRS 13 and ASC 820)

| Principle | Application to derivatives |
| --- | --- |
| Exit price | Price to sell an asset or transfer a liability in an orderly transaction, not the entity's entry price |
| Principal or most advantageous market | Market with the greatest volume and activity; for OTC derivatives, the dealer market in which the entity transacts |
| Market participant assumptions | Assumptions market participants would use, including for risk |
| Unit of account | Usually the individual contract, though a portfolio measurement exception applies for groups of financial instruments with offsetting market risks |
| Non-performance risk | Fair value of a liability reflects the entity's own credit risk, and fair value of an asset reflects the counterparty's credit risk |
| Bid-ask spread | Use the price within the bid-ask spread most representative of fair value; mid-market pricing is permitted as a practical expedient where applicable |
| Valuation techniques | Market approach, income approach (present value, option models) and cost approach; maximise observable inputs |

**Portfolio exception.** An entity that manages a group of financial assets and liabilities on the basis of its net exposure to market risks or counterparty credit risk may measure fair value on a net basis, provided specific conditions are met (IFRS 13 paragraphs 48 to 51; ASC 820-10-35-18D).

#### Fair Value Hierarchy

| Level | Inputs | Derivative examples |
| --- | --- | --- |
| Level 1 | Quoted prices in active markets for identical items | Exchange-traded futures and listed options |
| Level 2 | Observable inputs other than Level 1 prices | Vanilla interest rate swaps, FX forwards and swaps, plain options valued with observable volatility surfaces |
| Level 3 | Unobservable inputs | Long-dated or illiquid options, exotic structures, complex embedded derivatives, correlation-dependent products, thinly traded commodity or credit contracts |

The level of a fair value measurement is determined by the **lowest-level input significant to the measurement** as a whole. Transfers between levels and the reasons for them need disclosure.

```mermaid
flowchart TD
    A["Derivative to be measured"] --> B{"Quoted price in an active market for the identical contract?"}
    B -- "Yes" --> C["Level 1"]
    B -- "No" --> D["Select valuation technique and inputs"]
    D --> E{"Are all significant inputs observable directly or indirectly?"}
    E -- "Yes" --> F["Level 2"]
    E -- "No" --> G["Level 3: develop unobservable inputs from market participant assumptions"]
    G --> H["Apply valuation controls, sensitivity analysis and Level 3 disclosures"]
```

#### Day-one Gains and Losses

If the transaction price differs from the fair value at initial recognition:

- **IFRS 9 (paragraph B5.1.2A).** The difference is recognised in profit or loss only if the fair value is evidenced by a quoted price in an active market for an identical item (Level 1) or is based on a valuation technique that uses only observable market data. In other cases, the difference is **deferred** and recognised afterwards only to the extent it arises from a change in a factor, including time, that market participants would consider in pricing.
- **US GAAP.** Fair value at initial recognition may differ from the transaction price, and the difference is generally recognised in earnings unless the Codification specifies otherwise. [Inference] Practice should be confirmed for specific instruments and contexts.

### Valuation Techniques and Models

#### Forwards and Futures

**Cost-of-carry forward price** for an asset with continuous dividend or yield $q$:

$$F_0 = S_0\, e^{(r-q)T}$$

For an asset with known discrete income whose present value is $I$:

$$F_0 = (S_0 - I)\, e^{rT}$$

For a commodity with storage cost rate $u$ and convenience yield $y$:

$$F_0 = S_0\, e^{(r + u - y)T}$$

**Value of an existing long forward** with delivery price $K$ and remaining life $T-t$:

$$V_t = S_t\, e^{-q(T-t)} - K\, e^{-r(T-t)}$$

**FX forward (covered interest parity)** with simple rates over a period $\tau$, spot $S$ (domestic per unit of foreign currency), domestic rate $r_d$ and foreign rate $r_f$:

$$F = S \times \frac{1 + r_d\,\tau}{1 + r_f\,\tau}$$

Futures are marked to market daily, so their value after settlement is approximately zero. Forward and futures prices are similar when interest rates are not strongly correlated with the underlying. [Inference] The difference can matter for long-dated contracts or where rates are highly correlated with the underlying.

#### Interest Rate Swaps and Discounting

The value of a swap equals the present value of the expected floating leg minus the present value of the fixed leg (for the fixed-rate payer). At a reset date with unit discount factors $DF_i$ for payment dates $i = 1, \ldots, n$, accrual fractions $\tau_i$, notional $N$ and fixed rate $K$:

$$V_{payer} = N\left(1 - DF_n\right) - N K \sum_{i=1}^{n} \tau_i\, DF_i$$

The **par swap rate** is the fixed rate that makes the swap value zero:

$$S_{par} = \frac{1 - DF_n}{\sum_{i=1}^{n} \tau_i\, DF_i}$$

**Multi-curve framework.** Modern valuation uses separate curves for **discounting** and for **projecting** floating-rate cash flows. For collateralised derivatives, discounting uses the curve consistent with the collateral remuneration rate, typically an overnight index swap (OIS) curve such as the secured overnight financing rate (SOFR) for USD, the euro short-term rate for EUR and the sterling overnight index average for GBP. Following the cessation of LIBOR panels, derivative valuation uses risk-free-rate-based curves, with fallback spread adjustments in legacy contracts governed by ISDA protocols or contract-specific fallbacks. [Inference] Entities should confirm which discount curve and fallback provisions apply to each contract.

#### Options

**Black–Scholes–Merton (European option on an asset with continuous yield $q$):**

$$C = S\, e^{-qT} N(d_1) - K\, e^{-rT} N(d_2)$$



$$P = K\, e^{-rT} N(-d_2) - S\, e^{-qT} N(-d_1)$$



$$d_1 = \frac{\ln(S/K) + \left(r - q + \tfrac{1}{2}\sigma^{2}\right)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

**Put–call parity** (European options, same strike and expiry):

$$C - P = S\, e^{-qT} - K\, e^{-rT}$$

**Black-76** for options on forwards and futures (with forward price $F$):

$$C = e^{-rT}\left[F\, N(d_1) - K\, N(d_2)\right], \quad d_1 = \frac{\ln(F/K) + \tfrac{1}{2}\sigma^{2}T}{\sigma\sqrt{T}}$$

**Binomial (Cox–Ross–Rubinstein) tree** with time step $\Delta t$:

$$u = e^{\sigma\sqrt{\Delta t}}, \quad d = \frac{1}{u}, \quad p = \frac{e^{(r-q)\Delta t} - d}{u - d}$$

Value at each node is the discounted risk-neutral expectation of the next-step values. For American options, the value at each node is the maximum of the continuation value and the immediate exercise value.

**Greeks.** Sensitivities of option value used for risk management and valuation analytics:

| Greek | Definition | European call (no dividend) |
| --- | --- | --- |
| Delta | $\partial V/\partial S$ | $N(d_1)$ |
| Gamma | $\partial^{2} V/\partial S^{2}$ | $\dfrac{\phi(d_1)}{S\sigma\sqrt{T}}$ |
| Vega | $\partial V/\partial \sigma$ | $S\,\phi(d_1)\sqrt{T}$ |
| Theta | $\partial V/\partial t$ | Time decay; sign depends on the position |
| Rho | $\partial V/\partial r$ | $K T e^{-rT} N(d_2)$ |

**Model inputs and limitations.** The main inputs are spot, strike, time, risk-free rate, dividend or carry, and volatility. Volatility is the key unobservable for many options. Implied volatility varies with strike and expiry (the **volatility surface**, with smile and skew), so a single constant volatility is only a simplification. Models assume frictionless markets and specific price dynamics that may not hold, and exotic structures require simulation or numerical methods, with greater model risk. [Inference]

#### Credit Derivatives

For a CDS with a flat hazard rate $\lambda$ and recovery rate $R$, the "credit triangle" approximation is:

$$s \approx \lambda\,(1 - R)$$

Survival probability to time $t$ is $Q(t) = e^{-\lambda t}$. More generally, with discount factors $DF(t_i)$ and accrual fractions $\tau_i$:

$$PV_{protection} = (1-R)\sum_{i}DF(t_i)\left[Q(t_{i-1}) - Q(t_i)\right]$$



$$PV_{premium} = s\sum_{i}\tau_i\, DF(t_i)\, Q(t_i)$$

The par spread equates the two legs. The value of an existing CDS is the difference between the two legs using current market-implied survival probabilities.

#### Valuation Adjustments

Derivative fair values include adjustments for credit and funding effects not captured by a risk-free valuation.

| Adjustment | Meaning |
| --- | --- |
| CVA | Expected loss from counterparty default on a positive exposure |
| DVA | Benefit from the entity's own default on a negative exposure (reflects own non-performance risk) |
| FVA | Cost or benefit of funding uncollateralised positions |
| MVA | Cost of funding initial margin |
| KVA | Cost of regulatory capital held against the position (practice varies) |

**Unilateral CVA** with expected exposure $EE(t_i)$, marginal default probability $PD_i$, loss given default $LGD$ and discount factor $DF_i$:

$$CVA = LGD \sum_{i} EE(t_i)\, PD_i\, DF_i$$

**Bilateral fair value** adjusts the risk-free value $V_0$:

$$V_{adj} = V_0 - CVA + DVA$$

IFRS 13 and ASC 820 require fair value to reflect non-performance risk, including the entity's own credit risk for liabilities. Practice on FVA, MVA and KVA varies, so entities should disclose the methodology. [Inference] Netting agreements and collateral reduce expected exposure and are reflected in the CVA calculation.

#### Valuation Governance

| Component | Content |
| --- | --- |
| Independent price verification (IPV) | Independent challenge of front-office marks against market data, broker quotes and consensus services |
| Model validation | Independent review of models, calibration and limitations |
| Valuation committee | Approval of methodologies, adjustments and Level 3 classification |
| Valuation reserves | Adjustments for model uncertainty, bid-ask, illiquidity and concentration, where market participants would reflect them |
| Market data controls | Documented sources, timestamps and consistency checks |
| P&L attribution | Explanation of daily P&L through market moves, new trades and unexplained residuals |
| Change control | Governance over model or parameter changes, with impact analysis and disclosure |

### Accounting Mechanics

#### Recognition and Measurement

| Stage | Treatment |
| --- | --- |
| Initial recognition | When the entity becomes party to the contract, at fair value (transaction costs expensed for fair value through profit or loss items) |
| Subsequent measurement | Fair value, with changes in profit or loss, unless the derivative is designated and qualifies as a hedging instrument |
| Presentation | Derivative assets and liabilities, current or non-current by expected settlement or realisation |
| Derecognition | On expiry, settlement or transfer of the contractual rights |
| Embedded derivatives | Separated and measured at fair value through profit or loss where required |

Journal entries for an unhedged derivative:

- On a gain in fair value: Dr Derivative asset / Cr Gain on derivative (profit or loss)
- On a loss in fair value: Dr Loss on derivative (profit or loss) / Cr Derivative liability
- On cash settlement: Dr Cash / Cr Derivative asset (or Dr Derivative liability / Cr Cash)

#### Offsetting

| Framework | Criteria |
| --- | --- |
| IFRS (IAS 32 paragraph 42) | Offset only if the entity currently has a **legally enforceable right** to set off and **intends** to settle net or realise the asset and settle the liability simultaneously. Master netting alone does not satisfy the criteria unless these conditions are met |
| US GAAP (ASC 210-20 and ASC 815-10-45) | Offset permitted where the right of setoff criteria are met. An entity may elect, as an accounting policy, to offset fair value amounts of derivatives with the same counterparty under a master netting arrangement, and to offset receivables or payables for cash collateral against the net derivative position |

Both frameworks require disclosure of gross and net amounts and amounts subject to enforceable master netting arrangements that were not offset (IFRS 7 paragraphs 13A–13F; ASC 210-20-50).

#### Cash Flow Classification

Under IFRS (IAS 7), cash flows from derivatives are generally investing activities unless the contracts are held for dealing or trading (operating), or the cash flows are classified as financing. Where a derivative is an identified hedge, the cash flows are classified in the same way as those of the hedged position. US GAAP (ASC 230) requires the cash flows of qualifying hedges to be classified consistently with the hedged item, and classifies other derivative cash flows as investing activities, unless the instrument contains an other-than-insignificant financing element at inception, in which case the cash flows are financing. [Inference] Classification details should be confirmed in the applicable standard.

#### Disclosures

| Area | IFRS | US GAAP |
| --- | --- | --- |
| Risk disclosures | IFRS 7 paragraphs 31–42: credit, liquidity and market risk, including sensitivity analysis | ASC 815-10-50 and SEC market risk disclosures |
| Derivative objectives and strategies | IFRS 7 risk management and hedging disclosures | ASC 815-10-50: objectives, context and strategies by type of exposure |
| Fair value | IFRS 7 and IFRS 13 | ASC 820-10-50 |
| Fair value hierarchy and Level 3 reconciliation | IFRS 13 paragraphs 91–99: reconciliation, valuation techniques, unobservable inputs, sensitivity | ASC 820-10-50: reconciliation, quantitative information about significant unobservable inputs |
| Gains and losses by line item and contract type | IFRS 7 | ASC 815-10-50: tabular disclosure by primary underlying risk |
| Offsetting | IFRS 7 paragraphs 13A–13F | ASC 210-20-50 |
| Credit-risk-related contingent features | IFRS 7 liquidity and collateral disclosures | ASC 815-10-50: features requiring collateral or termination upon rating downgrade |
| Day-one deferred differences | IFRS 7 paragraph 28: aggregate difference yet to be recognised and reconciliation | Not applicable in the same form |

Paragraph references should be confirmed against the current standards text.

### Worked Examples

#### Example 1: Testing Whether a Contract Is a Derivative

**Example**

| Contract | Underlying | Initial net investment | Settlement | Net settlement | Outcome |
| --- | --- | --- | --- | --- | --- |
| A: Forward to buy 100,000 barrels of crude oil in 6 months at a fixed price; entity is a trader that routinely settles net | Oil price | None | 6 months | Yes (practice and market) | Derivative |
| B: Fixed-price contract for natural gas for a manufacturer's own plant with physical delivery, quantities in line with usage, no history of net settlement | Gas price | None | Future | No | Own use (IFRS) or NPNS if documented (US GAAP); not accounted for as a derivative |
| C: Purchase of 1,000 listed shares for cash at market | Share price | Full price | Spot | Not applicable | Not a derivative |
| D: Contract paying $5,000,000 if a specified regulator approves the entity's new product | Regulatory approval specific to the entity | None | Future | Cash | IFRS: variable specific to a party, not a derivative. US GAAP: potentially within the ASU 2025-07 exception for periods in which it applies |
| E: Written option on a non-financial item that can be settled net | Item price | Premium received | Future | Yes | Derivative; own-use exception unavailable under IFRS |

**Output**

Contracts A and E are derivatives. B is outside derivative accounting under own-use or normal purchase and sale rules. C fails the initial net investment test. D depends on the framework and the effective date of ASU 2025-07.

#### Example 2: Valuing an FX Forward

**Example**

An entity enters into a 6-month forward contract to buy EUR 1,000,000 at a contractual rate of USD 1.0907 per EUR. At inception, spot is 1.0800, the 6-month USD rate is 4.5% and the 6-month EUR rate is 2.5% (simple annual rates).

$$F_0 = 1.0800 \times \frac{1 + 0.045 \times 0.5}{1 + 0.025 \times 0.5} = 1.0800 \times \frac{1.0225}{1.0125} \approx 1.0907$$

The contract rate equals the market forward rate (rounded), so the initial fair value is treated as nil. Three months later, spot is 1.1000, the remaining 3-month USD rate is 4.4% and the EUR rate is 2.6%.

$$F_t = 1.1000 \times \frac{1 + 0.044 \times 0.25}{1 + 0.026 \times 0.25} = 1.1000 \times \frac{1.0110}{1.0065} \approx 1.1049$$



$$V_t = \frac{(1.1049 - 1.0907) \times 1{,}000{,}000}{1.0110} \approx \frac{14{,}218}{1.0110} \approx 14{,}063$$

**Output**

The forward has a fair value of about $14,063, recorded as Dr Derivative asset $14,063 / Cr Gain on derivative $14,063 if it is not designated in a hedge relationship. The valuation uses the contract-to-market forward difference discounted at the USD rate.

#### Example 3: Valuing an Interest Rate Swap

**Example**

An entity pays fixed at 3.50% annually on a notional of $10,000,000 and receives floating. Three annual payments remain and the valuation date is a reset date. Discount factors are: $DF_1 = 0.9615$, $DF_2 = 0.9246$ and $DF_3 = 0.8890$, so $\sum DF_i = 2.7751$.

$$S_{par} = \frac{1 - 0.8890}{2.7751} \approx 3.9999\%$$



$$PV_{floating} = 10{,}000{,}000 \times (1 - 0.8890) = 1{,}110{,}000$$



$$PV_{fixed} = 10{,}000{,}000 \times 0.035 \times 2.7751 = 971{,}285$$



$$V_{payer} = 1{,}110{,}000 - 971{,}285 = 138{,}715$$

**Output**

The swap has a positive fair value of $138,715 to the fixed-rate payer (the current market fixed rate of about 4.00\% exceeds the 3.50\% paid). The counterparty records an equal liability before valuation adjustments. Journal entry: Dr Derivative asset $138,715 / Cr Gain on derivative (or other comprehensive income if a qualifying cash flow hedge) $138,715. Fair value would then be adjusted for CVA and DVA.

#### Example 4: Black–Scholes–Merton Option Value and Greeks

**Example**

A European call and put on a share with $S = 100$, $K = 105$, $r = 4\%$, $q = 1\%$, $\sigma = 25\%$ and $T = 0.5$ years.

$$d_1 = \frac{\ln(100/105) + (0.04 - 0.01 + 0.5 \times 0.0625) \times 0.5}{0.25\sqrt{0.5}} \approx -0.1028$$



$$d_2 = d_1 - 0.25\sqrt{0.5} \approx -0.2795$$

With $N(d_1) \approx 0.4591$ and $N(d_2) \approx 0.3899$:

$$C \approx 100\, e^{-0.005}(0.4591) - 105\, e^{-0.02}(0.3899) \approx 45.68 - 40.13 \approx 5.55$$

Using put–call parity:

$$P = C - S\, e^{-qT} + K\, e^{-rT} \approx 5.55 - 99.50 + 102.92 \approx 8.97$$

Approximate Greeks for the call: delta $\approx 0.457$, gamma $\approx 0.0223$, vega $\approx 0.279$ per one volatility point.

**Output**

The call is worth about 5.55 per share and the put about 8.97. A holder of 100,000 calls would have a fair value of about $555,000, reported as a derivative asset. A one-point rise in volatility raises the position value by about 100,000 × 0.279 ≈ $27,900. Results are approximate because of rounding, and normal distribution values should be taken from a calculator or software for production use.

#### Example 5: One-step Binomial Valuation and Replication

**Example**

A share is 100 today and moves to 110 or 90 after one period. The one-period gross risk-free return is 1.05. A call with strike 100 is to be valued.

$$p = \frac{1.05 - 0.90}{1.10 - 0.90} = 0.75$$



$$C = \frac{0.75 \times 10 + 0.25 \times 0}{1.05} \approx 7.1429$$

Replication: delta $= (10 - 0)/(110 - 90) = 0.5$ shares, and the borrowing needed is $0.5 \times 100 - 7.1429 = 42.857$.

**Output**

The call is worth about 7.14. The same payoff is replicated by holding 0.5 shares financed by borrowing about 42.86, which shows the no-arbitrage logic behind risk-neutral valuation. If the market price differed, an arbitrage would exist.

#### Example 6: CDS and the Credit Triangle

**Example**

A 5-year CDS trades at a spread of 200 basis points, with an assumed recovery rate of 40%.

$$\lambda \approx \frac{0.02}{1 - 0.40} \approx 3.33\%$$



$$Q(5) = e^{-0.0333 \times 5} \approx 0.8465$$

**Output**

The implied 5-year cumulative default probability is about 15.35%. This is a risk-neutral probability, which generally exceeds the real-world probability of default because spreads include a risk premium and liquidity components. [Inference] It should not be used directly as a real-world default probability without calibration.

#### Example 7: CVA and DVA Adjustment

**Example**

A derivative has a risk-free fair value of $900,000 (asset). Expected positive exposures, counterparty marginal default probabilities and discount factors are:

| Year | $EE$ | Marginal $PD$ | $DF$ | $EE \times PD \times DF$ |
| --- | --- | --- | --- | --- |
| 1 | $2,000,000 | 1.5\% | 0.96 | $28,800 |
| 2 | $2,500,000 | 1.8\% | 0.92 | $41,400 |
| 3 | $1,800,000 | 2.0\% | 0.88 | $31,680 |
| **Total** |  |  |  | **$101,880** |

With $LGD = 60\%$:

$$CVA = 0.60 \times 101{,}880 = 61{,}128$$

The entity's own DVA on expected negative exposure is estimated at $20,000.

$$V_{adj} = 900{,}000 - 61{,}128 + 20{,}000 = 858{,}872$$

**Output**

The derivative is reported at $858,872. The CVA of $61,128 reduces the asset, and the DVA of $20,000 reflects the entity's own credit risk. Changes in CVA and DVA are recognised in profit or loss for derivatives not in a hedge relationship. For liabilities designated at fair value through profit or loss, own-credit changes are presented in other comprehensive income under IFRS 9, whereas this presentation option does not apply to standalone derivatives.

#### Example 8: Day-one Difference on a Level 3 Derivative (IFRS 9)

**Example**

An entity pays $1,000,000 for an exotic OTC option whose valuation, using a model with significant unobservable inputs (Level 3), gives $1,150,000 at inception. The difference of $150,000 is deferred and recognised straight-line over the 5-year term. At the end of year 1, the model value is $1,180,000.

| Item | Amount |
| --- | --- |
| Fair value at inception (model) | $1,150,000 |
| Deferred day-one difference | ($150,000) |
| Initial carrying amount | $1,000,000 |
| Amortisation of deferred difference, year 1 | $30,000 |
| Fair value at end of year 1 | $1,180,000 |
| Remaining deferred difference | ($120,000) |
| Carrying amount at end of year 1 | $1,060,000 |
| Profit or loss, year 1 | $60,000 |

**Output**

Year-1 profit of $60,000 consists of $30,000 amortisation of the deferred difference and a $30,000 change in fair value ($1{,}180{,}000 - 1{,}150{,}000$). Disclosure of the aggregate deferred difference and its movement is required under IFRS 7. Amortisation method (straight-line, or as inputs become observable) is a judgement that should be applied consistently.

#### Example 9: Bifurcating an Equity-linked Note (Issuer)

**Example**

An entity issues a 5-year note for $10,000,000 paying a 2\% annual coupon ($200,000) and, at maturity, the principal plus 50% of the appreciation of an equity index. The embedded index option has a fair value of $1,200,000 at issue. The embedded feature is not closely related to the debt host, the hybrid is not at fair value through profit or loss, and a separate option would be a derivative, so bifurcation is required.

| Component | Amount at issue |
| --- | --- |
| Proceeds | $10,000,000 |
| Embedded derivative (liability at fair value) | $1,200,000 |
| Host debt (residual) | $8,800,000 |

The effective interest rate on the host solves:

$$8{,}800{,}000 = \sum_{t=1}^{5}\frac{200{,}000}{(1+r)^{t}} + \frac{10{,}000{,}000}{(1+r)^{5}}, \quad r \approx 4.75\%$$

**Output**

Year-1 interest expense on the host is about $418,000 ($8{,}800{,}000 \times 4.75\%$), of which $200,000 is the cash coupon and about $218,000 is accretion of the discount. The embedded derivative is remeasured to fair value through profit or loss each period. If its fair value rises to $1,500,000 at the end of year 1, the entity records Dr Loss on embedded derivative $300,000 / Cr Embedded derivative liability $300,000.

#### Example 10: Offsetting and Collateral

**Example**

An entity has derivative assets of $5,000,000 and derivative liabilities of $3,200,000 with the same bank under one master netting agreement, and holds cash collateral of $1,000,000 from the bank.

| Presentation | Derivative assets | Derivative liabilities | Collateral |
| --- | --- | --- | --- |
| Gross (no offset) | $5,000,000 | $3,200,000 | $1,000,000 payable shown as a liability |
| Offset where criteria are met (IFRS or US GAAP) | $1,800,000 net | None | $1,000,000 payable (IFRS, unless separately offset criteria are met) |
| US GAAP, policy election to net collateral against the net position | $800,000 net | None | Included in net |

**Output**

Gross presentation shows total assets of $5,000,000, whereas the net US GAAP election shows $800,000. Both frameworks require disclosure of gross amounts, amounts offset, and amounts subject to enforceable netting arrangements not offset.

### Forensic Accounting Considerations

Derivatives combine complexity, leverage, bespoke terms and model-dependent valuation. These features can hide losses, inflate profits or avoid recognition altogether. [Inference] Exposure typically builds off balance sheet or in Level 3 balances, which are harder for outsiders to verify.

#### Typical Manipulation Schemes

| Scheme | Mechanism | Red flags |
| --- | --- | --- |
| Unrecognised embedded derivatives | Failing to separate embedded features in supply, lease, debt or customer contracts | Foreign-currency or commodity-indexed terms, formula pricing and options in contracts with no related derivative balance |
| Mischaracterising contracts as own use or normal purchases | Claiming a scope exception for contracts that are settled net or traded for profit | History of net settlement, resale shortly after delivery, trading desks or traders involved in "own use" contracts |
| Level 3 valuation inflation | Choosing favourable unobservable inputs, volatility, correlation or discount rates | Unobservable inputs that move favourably each period, mark-to-model gains without matching market evidence, Level 3 share of equity rising |
| Day-one profit recognition | Using models to create immediate profit, or classifying Level 3 contracts as Level 2 to avoid deferral | Large day-one gains on new structured trades, transfers from Level 3 to Level 2 near period end |
| Stale or cherry-picked marks | Using old prices, single-dealer quotes or selected market data | Prices unchanged over several periods, marks that differ from independent consensus |
| Omitting valuation adjustments | Ignoring CVA, DVA, bid-ask or model reserves | No valuation reserves despite illiquid positions, no CVA on large uncollateralised exposures |
| Mark-to-model revenue recognition | Booking long-dated contract profits upfront based on projected prices | Revenue dominated by unrealised gains, cash flows lagging earnings |
| Fictitious or offsetting trades | Entering trades with sham counterparties or booking offsetting trades to conceal losses | Trades without confirmation, unmatched or cancelled trades, unusual counterparties |
| Concealing unauthorised trading | Off-system trades, manipulated risk reports, misuse of settlement or margin processes | Weak segregation of duties, trader controlling confirmations, sudden cash or margin movements |
| Backdating or amending trades | Altering inception dates or terms after market moves | Trade timestamps inconsistent with confirmations, frequent amendments |
| Netting abuse | Offsetting positions without legal right or intent to settle net | Master netting claims without legal opinions, large gross-to-net reductions |
| Hedge designation convenience | Designating or de-designating relationships to manage earnings | Retrospective designations, frequent hedge terminations |
| Disclosure obscuring | Reporting only notional amounts, omitting sensitivities or Level 3 detail | Sparse disclosures relative to the scale of derivative activity |
| Margin and collateral concealment | Understating margin calls, rehypothecated collateral or contingent features | Collateral movements unexplained by exposure, unreported rating triggers |

#### Forensic Analytical Procedures

1. **Counterparty and clearing confirmations.** Obtain direct confirmations of trades, notionals, terms and fair values from counterparties, clearing brokers and custodians, and reconcile them to the trade ledger.
2. **Front-to-back reconciliation.** Reconcile front-office trade capture, risk systems, confirmations, settlement records and the general ledger, and investigate breaks and manual adjustments.
3. **Independent revaluation.** Revalue a sample using independent models and market data, with sourcing and timestamps verified, and compare with reported marks.
4. **Unobservable input testing.** Compare volatility, correlation and discount rate inputs with market evidence, peers and historical ranges, and test the consistency of inputs across similar contracts.
5. **Back-testing of marks.** Compare marks with subsequent settlement values, unwind prices and executed trades.
6. **P&L attribution analysis.** Explain daily or monthly profit and loss through market moves, carry, new trades and residuals:

$$UnexplainedP\&L = ActualP\&L - \sum \left(Delta\ effect + Gamma\ effect + Vega\ effect + Theta\ effect + Other\right)$$

A persistently large or one-directional unexplained component is a warning sign.

7. **Day-one profit review.** Analyse day-one gains by trade, desk and model, and compare them with deferral policies and hierarchy classification.
8. **Level 3 analytics.** Track the following, together with transfers into and out of Level 3:

$$Level3Ratio = \frac{Level\ 3\ net\ assets}{Total\ equity}$$

9. **Contract review for embedded derivatives and scope exceptions.** Review procurement, sales, lease, financing and licensing contracts for embedded features, own-use and normal purchase assertions, and contingent or milestone payments (including those affected by ASU 2025-07).
10. **Documentation review.** Examine ISDA master agreements, credit support annexes, clearing agreements and legal netting opinions for offsetting and collateral treatment.
11. **Collateral and margin reconciliation.** Reconcile margin calls, collateral balances and bank statements to derivative exposures.
12. **Cut-off and amendment testing.** Test trade dates, cancellations, amendments and early terminations near period end.
13. **Exposure-to-capital analysis.** Compare notional amounts, fair value and potential exposure with equity and liquidity, and test whether the scale of activity matches the stated risk management objective.
14. **Segregation of duties and access review.** Test the independence of trading, confirmation, valuation and settlement functions, and review system access logs and override rights.
15. **Journal entry and data analytics.** Review manual derivative-related entries, round-sum trades and unusual patterns using first-digit analysis:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, 2, \ldots, 9\}$$

16. **Disclosure reconciliation.** Tie derivative disclosures (fair value, notional, hierarchy, sensitivity, offsetting) to the ledger and internal risk reports, and compare them with investor presentations and regulatory filings.

Indicator behaviour varies by instrument, institution and market conditions. These procedures produce screening signals that require corroboration, and they do not by themselves establish misstatement or intent.

### Governance and Controls Summary

| Control area | Expected practice |
| --- | --- |
| Trade lifecycle | Independent confirmation, timely settlement, prompt capture, restricted amendments |
| Valuation | IPV, validated models, valuation committee approval, documented Level 3 inputs and reserves |
| Classification | Documented scope assessments, embedded derivative reviews and own-use or NPNS elections |
| Legal and netting | Legal opinions on enforceability, review of master agreements and collateral terms |
| Limits and risk | Notional, exposure and loss limits, with escalation for breaches |
| Accounting and disclosure | Policy for day-one differences, offsetting, hedge designation and disclosure reconciliation |
| Segregation of duties | Separation of front office, risk, valuation, settlement and accounting |
| Audit and oversight | Internal audit coverage and audit committee review of significant derivative exposures and judgements |

### Common Pitfalls

- Treating the notional amount as the amount at risk or as the fair value.
- Overlooking embedded derivatives in non-financial contracts, particularly foreign-currency and commodity-indexed terms.
- Applying own-use or normal purchase and sale exceptions to contracts that are settled net or traded for profit.
- Forgetting that written options on non-financial items cannot qualify for own use under IFRS 9.
- Assuming IFRS and US GAAP definitions are identical, when ASC 815 requires net settlement and a notional or payment provision, and IFRS 9 does not.
- Failing to reassess scope when new guidance, such as ASU 2025-07, takes effect.
- Using a single discount curve without regard to collateral terms and index transition.
- Using constant volatility for options whose value depends on the volatility smile.
- Omitting CVA, DVA and other valuation adjustments, or applying them inconsistently.
- Recognising day-one gains on Level 3 contracts under IFRS 9 without meeting the observable-data condition.
- Classifying a measurement as Level 2 when a significant input is unobservable.
- Offsetting derivative balances without a legally enforceable right and the required intention or policy election.
- Mismatching the treatment of cash collateral and variation margin legally structured as settlement.
- Disclosing derivatives by notional only, without fair value, hierarchy and sensitivity information.

**Conclusion**

Derivative accounting starts with correct identification. The IFRS 9 and ASC 815 definitions differ in important ways, scope exceptions can remove contracts from fair value accounting, and embedded derivatives can hide inside ordinary contracts. Once identified, derivatives are measured at fair value using no-arbitrage relationships, discounted cash flow and option models, with adjustments for credit and funding effects and with classification in the fair value hierarchy. The reliability of the reported number depends on market data, model validation, independent price verification and consistent policies for day-one differences, netting and collateral. Because derivatives are complex, leveraged and often valued with unobservable inputs, they are a central concern for audit, supervisory and forensic review, and forensic work centres on completeness of recognition, independence of valuation and transparency of disclosure.

**Related Topics**

- Hedge accounting models: fair value, cash flow and net investment hedges
- Hedge effectiveness, hedge ratios and discontinuation
- Embedded derivatives and hybrid instrument accounting in depth
- Fair value hierarchy, Level 3 measurements and valuation governance
- Option pricing models, volatility surfaces and Greeks
- Interest rate benchmark reform and risk-free-rate curve construction
- Credit valuation adjustment and funding valuation adjustments
- Commodity contracts, own-use exceptions and nature-dependent electricity contracts
- Offsetting financial instruments and collateral accounting
- Derivative disclosures under IFRS 7, IFRS 13, ASC 815 and ASC 820
- Rogue trading, derivative fraud and valuation manipulation
- Audit of derivatives and accounting estimates