## Valuation of Crypto Assets in Disputes


### Purpose and Scope

Valuing a crypto asset in a dispute means assigning a defensible monetary value to a digital asset as of a specific date and time. The value must satisfy a legal standard (for example, a statutory claim value or damages measure), an accounting standard, or both. The task differs from routine financial reporting in four ways:

- **Adversarial scrutiny.** Opposing experts will test every price source, timestamp, and adjustment.
- **Legal date selection.** Courts, statutes, and contracts often fix the valuation date. The forensic accountant does not choose it freely.
- **Market structure.** Crypto trades continuously across fragmented, partly unregulated venues, so there is no single official closing price.
- **Asset heterogeneity.** The category spans Bitcoin (a deep, liquid market), thinly traded governance tokens, locked or vested allocations, stablecoins, liquidity-pool receipts, and non-fungible tokens (NFTs).

**Key Points**

- Always specify four things first: the **standard of value**, the **premise of value**, the **valuation date and timestamp (with time zone)**, and the **unit of account**.
- A quoted price is evidence of value. It is not automatically the value of a specific holding in a specific dispute.
- Legal standards vary by jurisdiction and court. The legal positions below are illustrative and should be confirmed with counsel.

### Dispute Contexts Where Crypto Valuation Arises

| Context | Typical valuation question |
| --- | --- |
| Bankruptcy and insolvency | Dollar value of customer or creditor claims; estimation of token claims; avoidance and recovery amounts |
| Fraud, Ponzi schemes, theft | Loss amount, victim restitution, tracing of proceeds, forfeiture value of seized assets |
| Matrimonial and estate disputes | Marital estate value, dissipation, equitable distribution |
| Commercial and contract disputes | Damages for breach, conversion, token-denominated payments, earn-outs, or warranties |
| Shareholder and M&A disputes | Treatment of crypto treasury holdings and token consideration in business valuation |
| Securities and consumer litigation | Damages for token purchasers, rescissory damages, event-study loss causation |
| Tax controversies | Fair market value at receipt, disposal, staking, airdrop, or fork |
| Lending and margin disputes | Whether a liquidation price or oracle price was commercially reasonable |
| Insurance claims | Value at date of loss for stolen or inaccessible assets |

### Standards and Premises of Value

The word "value" means different things under different frameworks. A report must state which one applies.

| Standard | Core concept | Typical use |
| --- | --- | --- |
| Fair value (ASC 820 / IFRS 13) | Exit price in an orderly transaction between market participants at the measurement date | Financial reporting, some statutory valuations |
| Fair market value (tax) | Price between a willing buyer and willing seller, both with reasonable knowledge of the facts | Tax controversies, estate and gift matters |
| Fair value (statutory) | Jurisdiction-specific, often excludes marketability or minority discounts | Appraisal and dissenters' rights |
| Investment value | Value to a specific investor | Negotiated disputes, damages tied to a party's plans |
| Liquidation value | Net proceeds from sale, orderly or forced | Insolvency |

**Premise of value** also matters. A going-concern premise can support a quoted price. An orderly-liquidation or forced-sale premise requires explicit market-impact and time-to-sell assumptions.

### Accounting Frameworks That Anchor Valuation Evidence

**US GAAP: ASC 350-60 (ASU 2023-08).** The FASB issued ASU 2023-08 on December 13, 2023, to improve accounting for and disclosure of certain crypto assets. It requires in-scope crypto assets to be measured at fair value each reporting period, with remeasurement gains and losses recognized in net income, and with fair value determined under ASC 820. [mondaq](https://www.mondaq.com/unitedstates/accounting-standards/1405226/fasb-issues-significant-update-on-accounting-for-crypto-assets)[deloitte](https://dart.deloitte.com/USDART/home/codification/assets/asc350-60/roadmap-digital-assets/chapter-4-subsequent-measurement/4-2-crypto-assets-that-are)

An asset is in scope only if it meets all of these criteria:

1. It meets the definition of an intangible asset (not a financial asset).
2. It does not provide the holder with enforceable rights to, or claims on, underlying goods, services, or other assets.
3. It is created or resides on a distributed ledger based on blockchain or similar technology.
4. It is secured through cryptography.
5. It is fungible.
6. It was not created or issued by the reporting entity or its related parties.

Many items fall outside this scope, including some stablecoins with redemption rights, tokens that carry enforceable claims, and unique NFTs. Their measurement follows other guidance, and the scoping judgment itself can be contested in a dispute.

Entities typically adopt the standard through a cumulative-effect adjustment to opening retained earnings, effective for fiscal years beginning after December 15, 2024, with early adoption permitted. Confirm exact transition facts for the entity and period at issue.

**Recent standard-setting activity.** The FASB has since issued an August 2026 exposure draft on when certain digital assets such as stablecoins might qualify as cash equivalents, and has voted to issue a proposed update on accounting for transfers and loans of crypto assets, including derecognition and presentation guidance. These are proposals, and their final form may differ. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/october/asaf/ap7b-cryptoassets-fasb.pdf)

**IFRS.** Under IFRS, crypto assets are still generally accounted for under IAS 38, with the cost model unable to recognize increases above cost. The IASB has placed a crypto-asset project in its research pipeline, scoped to include fair value measurement and stablecoin cash-equivalent questions. The cited source reported no exposure draft as of early 2026. The IFRS Interpretations Committee's 2019 agenda decision concluded that crypto assets held for investment generally fall under IAS 38. Those held for sale in the ordinary course of business fall under IAS 2 (inventory). The revaluation model under IAS 38 requires an active market. Verify current IASB status before relying on it. [pages](https://ciferi.pages.dev/glossary/crypto-asset-accounting)

**Custody.** For entities holding crypto for others, the SEC staff's SAB 122 (January 2025) replaced the earlier SAB 121 approach to safeguarding obligations. Confirm current applicability.

### ASC 820 Fair Value Concepts Applied to Crypto

- **Unit of account.** This is usually a single unit of the specific token (for example, one ETH). Fungibility makes this straightforward for fungible tokens and difficult for NFTs.
- **Principal market.** The principal market is the market with the greatest volume and level of activity for the asset that the entity can access. If none can be identified, use the most advantageous market. In crypto, the principal market may differ by entity because of access, jurisdiction, and custody, so the principal market determination needs documentation.
- **Market participant assumptions.** Inputs reflect assumptions market participants would use, not the holder's intent.
- **Blockage.** For Level 1 inputs, a blockage factor (a discount because a large position would depress the quoted price) is prohibited under ASC 820. Tax and legal valuation frameworks may treat large blocks differently.
- **Restrictions.** A contractual or protocol-level restriction is considered in fair value only if it is a characteristic of the asset that market participants would price. An entity-specific restriction is not.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="100%" role="img" aria-label="Fair value hierarchy for crypto assets">
<title>Fair Value Hierarchy for Crypto Assets (svg_diagram)</title>
<text x="360" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Fair Value Hierarchy for Crypto Assets (svg_diagram)</text>
<rect x="40" y="50" width="560" height="80" rx="8" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" />
<text x="56" y="78" font-size="15" font-weight="bold" fill="currentColor">Level 1: Quoted price, active market, identical asset</text>
<text x="56" y="102" font-size="13" fill="currentColor">Example: BTC or ETH priced on the principal market at the measurement timestamp</text>
<text x="56" y="120" font-size="13" fill="currentColor">No blockage adjustment permitted</text>
<rect x="40" y="145" width="560" height="80" rx="8" fill="#f9a825" fill-opacity="0.25" stroke="currentColor" />
<text x="56" y="173" font-size="15" font-weight="bold" fill="currentColor">Level 2: Other observable inputs</text>
<text x="56" y="197" font-size="13" fill="currentColor">Example: wrapped or derivative-linked tokens, prices from less active markets</text>
<text x="56" y="215" font-size="13" fill="currentColor">Adjusted for differences from the identical asset</text>
<rect x="40" y="240" width="560" height="80" rx="8" fill="#c62828" fill-opacity="0.25" stroke="currentColor" />
<text x="56" y="268" font-size="15" font-weight="bold" fill="currentColor">Level 3: Unobservable inputs</text>
<text x="56" y="292" font-size="13" fill="currentColor">Example: illiquid or locked tokens, NFTs, protocol cash-flow models, DLOM</text>
<text x="56" y="310" font-size="13" fill="currentColor">Highest judgment and greatest dispute risk</text>
<line x1="640" y1="60" x2="640" y2="310" stroke="currentColor" stroke-width="2" />
<polygon points="640,318 632,304 648,304" fill="currentColor" />
<text x="660" y="190" font-size="12" fill="currentColor" transform="rotate(90 660 190)" text-anchor="middle">Increasing judgment</text>
</svg>

### Valuation Workflow

```mermaid
flowchart TD
    A["Define standard of value, premise, valuation date and timestamp in UTC"] --> B["Identify asset: chain, contract address, custody, encumbrances"]
    B --> C{"Active market for identical asset?"}
    C -->|Yes| D["Level 1: principal market price at timestamp"]
    C -->|No| E{"Observable inputs available?"}
    E -->|Yes| F["Level 2: adjusted comparable or derivative-linked prices"]
    E -->|No| G["Level 3: income, market-multiple or option-based models"]
    D --> H["Assess restrictions, concentration, counterparty risk"]
    F --> H
    G --> H
    H --> I["Sensitivity analysis and reconciliation to alternative sources"]
    I --> J["Documented expert conclusion and audit trail"]
```

### Step 1: Establish Existence, Ownership, and Quantity

Valuation depends on knowing what is held. Quantity errors are a more common source of material misstatement than price errors.

- **Asset identification.** Record the blockchain, the token contract address, and the decimals. Spoofed or look-alike tokens with the same ticker are common. Price data for a ticker does not prove the right token was priced.
- **Ownership and control.** Evidence includes wallet attribution (on-chain analytics), cryptographic message signing from the relevant address, exchange account statements, and custodian confirmations. A visible on-chain balance proves an address holds assets. It does not prove who controls the private keys.
- **Balance as of a block height.** Reconstruct the balance at the specific block or timestamp, including pending transactions and the difference between UTXO-based chains (such as Bitcoin) and account-based chains (such as Ethereum).
- **Encumbrances.** Staked, lent, pledged, or bridged assets may not be freely transferable at the valuation date.
- **Rebasing and forks.** Rebasing tokens change balances without transfers. Chain forks and airdrops create new assets whose recognition date and value need separate support.
- **Exchange-held assets.** Customer balances on an exchange are an internal ledger claim against the exchange, not necessarily on-chain assets. Valuation must consider counterparty solvency.

### Step 2: Select Price Sources and Timestamps

**Sources.**

- Direct exchange feeds (order book and trade data).
- Aggregated indices and reference rates from commercial data vendors.
- Aggregator sites (convenient, but with variable methodology).
- On-chain decentralized exchange (DEX) pool prices and price oracles.

**Methodology choices to document.**

| Choice | Considerations |
| --- | --- |
| Single venue versus volume-weighted multi-venue | Principal market logic favors the highest-activity accessible venue |
| Last trade, mid-quote, VWAP, or TWAP | VWAP and TWAP reduce single-print noise |
| Timestamp | Fix the time zone, usually UTC. A "midnight" price differs by hours across time zones, and daily volatility can be material |
| Quote currency | Convert through a stable intermediary only if the conversion is itself sourced and documented |
| Data quality filters | Exclude suspected wash-traded volume, outlier prints, and unregulated venues with unreliable data |

**Volume-weighted average price over interval** $[t_0, t_1]$:

$$\text{VWAP} = \frac{\sum_{i} p_i q_i}{\sum_{i} q_i}$$

where $p_i$ is the price and $q_i$ is the quantity of trade $i$.

Academic studies have documented substantial reported-volume inflation on some venues. Reported volume is therefore a screened input, not an assumed fact. [Inference: the degree of contamination for a specific venue and period must be tested case by case.]

### Step 3: Select the Valuation Approach by Asset Type

#### Liquid Native Coins and Major Tokens

Use Level 1 principal market pricing at the fixed timestamp. Document the principal market determination, the alternative sources used for reasonableness, and any divergence between sources.

#### Stablecoins

A stablecoin's value is not necessarily its $1.00 peg. Consider:

- Reserve composition and attestation quality.
- Redemption rights, thresholds, and fees.
- Observed market price relative to par, especially near stress events.
- Issuer and custodian counterparty risk.

Algorithmic or undercollateralized designs can fail abruptly, so par should not be assumed for them. [Inference: classification between "redeemable claim" and "intangible crypto asset" can change the applicable accounting standard and therefore the expert's framework.]

#### Locked, Vested, or Restricted Tokens

A holder of a locked token cannot sell at the quoted price until the lock expires. Common approaches adjust the quoted price by a **discount for lack of marketability (DLOM)** using option-based models.

*Chaffe protective-put model.* Value an at-the-money European put with maturity equal to the lock period:

$$P = K e^{-rT} N(-d_2) - S e^{-qT} N(-d_1)$$



$$d_1 = \frac{\ln(S/K) + (r - q + \sigma^2/2)T}{\sigma\sqrt{T}}, \quad d_2 = d_1 - \sigma\sqrt{T}$$

with $K = S$, and $\text{DLOM} = P/S$.

*Finnerty average-strike put model.*

$$\text{DLOM} = e^{-qT}\left[N\left(\tfrac{v\sqrt{T}}{2}\right) - N\left(-\tfrac{v\sqrt{T}}{2}\right)\right]$$



$$v^2 T = \sigma^2 T + \ln\!\left[2\left(e^{\sigma^2 T} - \sigma^2 T - 1\right)\right] - 2\ln\!\left(e^{\sigma^2 T} - 1\right)$$

These models were developed for equity restricted stock. Applying them to tokens, and choosing volatility inputs for highly volatile or illiquid assets, is a professional judgment. [Inference: courts and opposing experts may challenge model selection, particularly where realized volatility is unstable or the token has no continuous market.]

#### Concentrated or Insider-Controlled Tokens

When a small number of holders control most of the supply, observed prices can overstate what an orderly sale could achieve. Evaluate free float, holder concentration, vesting schedules, and the ability of the holder to sell without moving the market.

A widely cited illustration is the FTX Chapter 11 case. The bankruptcy court estimated crypto-based claims and applied a discount to petition-date market prices for certain tokens, which the court described as the first estimation of crypto claims of its kind. The court took into account that the debtor held over 95% of the supply of the relevant tokens, and it rejected a "limited valuation" approach that would have ignored the debtor's holdings. The ruling shows that a positive quoted price may not equal realizable value for illiquid, concentrated tokens. It is a case-specific decision, and its precedential reach depends on the forum. [www.abi.org +2](https://www.abi.org/node/445184)

#### Liquidity-Adjusted (Market Impact) Valuation

For orderly or forced-liquidation premises, estimate the price concession from selling a position of size $Q$ against average daily volume $V$ with daily volatility $\sigma_d$ using a square-root impact heuristic:

$$\frac{\Delta P}{P} \approx Y \,\sigma_d \sqrt{\frac{Q}{V}}$$

where $Y$ is an empirically calibrated coefficient, often near 1 in equity literature. [Inference: calibration for individual crypto assets and venues is uncertain and should be tested on that asset's order-book depth.]

#### Income Approach for Protocol Tokens

Where a token entitles the holder to fees, staking rewards, or buyback value, a discounted cash flow can be built:

$$V_0 = \sum_{t=1}^{N} \frac{CF_t}{(1+r)^t} + \frac{TV}{(1+r)^N}$$

Key challenges are forecasting protocol usage, estimating the discount rate for a high-risk early-stage network, and establishing which cash flows legally or technically accrue to token holders. Many tokens confer no cash-flow rights, which limits this approach.

Related heuristics include the equation of exchange $MV = PQ$ (money supply times velocity equals price level times transaction volume) and network-value-to-transactions ratios. These are usually corroborative indicators, not primary valuation methods. [Speculation: their predictive reliability for individual tokens is not well established.]

#### Market Approach for Non-Traded Tokens

Use prior financing rounds (such as simple agreements for future tokens), secondary trades, and comparable protocol multiples (for example, market capitalization relative to fee revenue or total value locked). Adjust for differences in maturity, regulatory status, supply schedule, and liquidity.

#### Liquidity Pool Tokens, Wrapped Tokens, and Staking Receipts

Value the underlying claim and then adjust for smart-contract, bridge, custody, and redemption risk. For a constant-product automated market maker (AMM) with reserves $x$ and $y$ and invariant $xy = k$, the pool value in units of the quote asset when the price of $x$ is $p$ is:

$$V_{pool} = 2\sqrt{k\,p}$$

Relative to simply holding the original assets, the **impermanent loss** for a price-ratio change $r$ is:

$$IL = \frac{2\sqrt{r}}{1+r} - 1$$

A holder's claim also includes accrued trading fees, which should be added separately.

#### NFTs

Each token is unique, so there is no quoted price for the identical asset. Evidence includes comparable sales, floor prices for the collection, rarity attributes, royalty terms, and appraisals. Wash trading and thin volume are common, so screen sales for related-party transfers and circular flows. Most NFT valuations are Level 3 and sensitive to the comparable selection.

### Valuation Date Selection by Dispute Type

The date drives the answer more than any methodology choice. Typical positions follow. Always confirm the governing statute, contract, or court order.

| Dispute type | Common valuation date | Notes |
| --- | --- | --- |
| Bankruptcy claim allowance | Petition date (11 U.S.C. § 502(b)) | Claims are valued as of the filing date as if the bankruptcy had not occurred |
| Bankruptcy avoidance actions | Transfer date, with recovery rules varying | Depends on whether the property or its value is recovered |
| Criminal loss and restitution | Time of offense or loss, though some courts consider other dates | [Inference: date choice is jurisdiction and statute dependent] |
| Conversion damages | Date of conversion, or a highest-intermediate-value rule in some jurisdictions | Jurisdiction-dependent |
| Matrimonial equitable distribution | Date of separation, filing, or trial, depending on the jurisdiction | Volatility makes date selection decisive |
| Tax | Date and time of receipt or disposal | Fair market value in USD |
| Breach of contract | Date of breach, or date of performance due | Per contract terms and applicable rules |
| Appraisal and dissenters' rights | Statutory valuation date | Usually the transaction date |

**Dollarization in insolvency.** In the FTX case, the debtors' plan valued digital asset claims at petition-date prices, and the court held that using the petition date for valuing digital asset claims was appropriate. The USD calculation date was set as November 11, 2022, when one Bitcoin was priced at $16,871. Creditors who argued for current market value instead, citing the exchange's terms of service, had not prevailed in the bankruptcy court at the time of the source. The consequence is stark: claimants did not participate in post-petition price appreciation. Appeal and plan-administration developments may have changed since the source dates. [FTX customers to be repaid at $16,871 bitcoin prices +2](https://protos.com/ftx-customers-to-be-repaid-at-16871-bitcoin-prices)

### Tax-Related Valuation Anchors

Tax disputes about crypto often turn on USD fair market value at a specific moment:

- IRS Notice 2014-21 treats virtual currency as property. Where a currency is listed on an exchange and its rate is determined by market supply and demand, the exchange rate is generally accepted as fair market value.
- Revenue Ruling 2019-24 addresses hard forks and airdrops, with income recognized when the taxpayer gains dominion and control.
- Revenue Ruling 2023-14 addresses staking rewards, with income at the time dominion and control is established.
- Broker reporting on Form 1099-DA began with gross proceeds for 2025 transactions, with basis reporting phasing in for later acquisitions. Wallet-by-wallet basis tracking replaced universal pooling under IRS guidance effective in 2025.

Confirm the current text, effective dates, and any later legislative or regulatory changes before relying on these points.

### Damages and Event-Study Considerations

In securities and consumer claims on tokens, an event study may isolate abnormal returns:

$$AR_{i,t} = R_{i,t} - (\alpha_i + \beta_i R_{m,t})$$

The market index $R_{m,t}$ is hard to define for tokens. Candidates include Bitcoin, Ethereum, or a broad crypto index, and each introduces its own bias. Market efficiency, a prerequisite for classical event-study damages, is contestable for thinly traded tokens. [Inference: expert disagreement on benchmark choice and efficiency is likely.]

### Expert Admissibility and Reporting Standards

- **Federal Rule of Evidence 702** (as amended effective December 1, 2023) emphasizes that the proponent must show it is more likely than not that the opinion meets the reliability requirements. Equivalent standards apply in many jurisdictions.
- Professional frameworks include the AICPA Statement on Standards for Valuation Services (VS Section 100), International Valuation Standards, and the AICPA practice aid on accounting for and auditing digital assets.
- A defensible report documents data provenance (API queries, timestamps, retrieval dates), model inputs, alternative sources, and sensitivity ranges. It stores raw data so a competing expert can reproduce the numbers.

### Worked Examples

**Example 1: Petition-date dollarization versus later value**

A claimant held 10 BTC on an insolvent exchange. The claim is dollarized at the petition-date price of $16,871 per BTC.

$$\text{Allowed claim} = 10 \times 16{,}871 = 168{,}710 \text{ USD}$$

If the same 10 BTC were hypothetically worth $100,000 each on a later date, the in-kind value would be $1,000,000. The difference of $831,290 is the claimant's lost post-petition appreciation. This is why the choice of valuation date is the central contested question in such cases. The $100,000 figure is hypothetical and used only for arithmetic.

**Example 2: DLOM for a locked token**

Assumptions (illustrative): quoted price $S = \$2.00$, lock-up $T = 1$ year, volatility $\sigma = 90\%$, risk-free rate $r = 4\%$, dividend yield $q = 0$.

*Chaffe (at-the-money put, $K = S$):*

- $d_1 = (0.04 + 0.405)/0.90 \approx 0.494$ and $d_2 \approx -0.406$
- $N(-d_1) \approx 0.3105$ and $N(-d_2) \approx 0.6575$
- $P = 2.00 \times e^{-0.04} \times 0.6575 - 2.00 \times 0.3105 \approx 0.642$
- $\text{DLOM} \approx 0.642/2.00 \approx 32\%$, implying a value near $1.36

*Finnerty:*

- $\sigma^2 T = 0.81$, so $v^2 T \approx 0.2346$ and $v\sqrt{T} \approx 0.484$
- $\text{DLOM} = N(0.242) - N(-0.242) \approx 19\%$, implying a value near $1.62

**Output**

| Model | DLOM | Implied value per token |
| --- | --- | --- |
| Chaffe | about 32% | about $1.36 |
| Finnerty | about 19% | about $1.62 |

The spread of roughly $0.26 per token illustrates why model choice and volatility inputs need to be justified and stress-tested.

**Example 3: Impermanent loss in a constant-product pool**

A pool holds 100 ETH and 300,000 USDC, so $k = 100 \times 300{,}000 = 3 \times 10^7$ and the ETH price is $3,000. ETH rises to $4,500, so $r = 1.5$.

- New ETH reserve: $\sqrt{k/4500} \approx 81.65$ ETH. New USDC reserve: $81.65 \times 4500 \approx 367{,}423$.
- Pool value: $2 \times 367{,}423 \approx 734{,}847$.
- Holding the original assets: $100 \times 4{,}500 + 300{,}000 = 750{,}000$.
- Ratio: $734{,}847 / 750{,}000 \approx 0.9798$, matching $IL = 2\sqrt{1.5}/2.5 - 1 \approx -2.02\%$.

Accrued fees are excluded and would reduce or offset this difference.

**Example 4: Market-impact adjustment for a block sale**

A holder must sell 5,000 tokens. Average daily volume is 50,000 tokens and daily volatility is 8%. With $Y \approx 1$:

$$\frac{\Delta P}{P} \approx 1 \times 0.08 \times \sqrt{0.1} \approx 2.5\%$$

Under a liquidation premise, the value of the block would be reduced by roughly 2.5% relative to the pre-sale price. Under an ASC 820 Level 1 measurement, no such blockage reduction is permitted.

### Common Pitfalls and Red Flags

- Pricing the wrong token because of a duplicate ticker or look-alike contract address.
- Mixing time zones, or using a daily close for an intraday event.
- Relying on a single illiquid venue, or on reported volume that includes wash trades.
- Ignoring transaction fees, network (gas) costs, and tax effects in net-proceeds scenarios.
- Treating exchange-ledger balances as on-chain holdings, and ignoring counterparty solvency.
- Overlooking rebasing mechanics, forks, airdrops, or staking and lending encumbrances.
- Circular collateral: valuing a balance sheet heavily weighted in the issuer's own token at its quoted price.
- Applying equity-derived discounts without testing whether their assumptions hold for tokens.
- Failing to reconcile the expert's price to at least one independent source.
- Not documenting the principal-market determination.

### Documentation Checklist for the Expert File

1. Engagement terms: standard, premise, valuation date, timestamp, currency.
2. Asset inventory: chain, contract address, wallet addresses, block heights, custody evidence.
3. Data log: sources, queries, retrieval times, filters, and raw exports.
4. Methodology memo with alternatives considered and rejected.
5. Sensitivity table covering price source, timestamp, discount, and volatility.
6. Reconciliation to client records, bank or exchange statements, and tax filings.
7. Limitations and assumptions, including any unverified data.

**Conclusion**

Crypto valuation in disputes combines three disciplines: legal date-and-standard selection, rigorous asset and quantity verification, and a price or model estimate that holds up under opposing-expert challenge. For liquid assets the central dispute is usually the principal market and the timestamp. For illiquid, locked, concentrated, or non-fungible assets the central dispute is the adjustment (discount, impact, or model). In bankruptcy, the date the court fixes can matter more than any price source.

**Related Topics**

- On-chain tracing and wallet attribution in forensic investigations
- Fair value measurement under ASC 820 and IFRS 13
- Accounting for stablecoins, tokenized real-world assets, and cash-equivalent proposals
- Discounts for lack of marketability and the option-pricing approach
- Crypto asset forfeiture, seizure, and restitution valuation
- Tax reporting of staking, airdrops, forks, and DeFi activity
- Daubert and Rule 702 challenges to digital asset valuation experts
- Auditing digital assets: existence, rights and obligations, and completeness