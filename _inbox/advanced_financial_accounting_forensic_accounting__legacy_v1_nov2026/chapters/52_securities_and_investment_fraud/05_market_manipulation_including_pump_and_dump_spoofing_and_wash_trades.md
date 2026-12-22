## Market Manipulation including Pump and Dump, Spoofing, and Wash Trades


### Scope and Definitions

**Market manipulation** is intentional conduct designed to mislead investors by controlling or artificially affecting the price, volume, or apparent liquidity of a security, commodity, derivative, or digital asset. The U.S. Supreme Court described the concept in *Santa Fe Industries v. Green* (1977) as intentional or willful conduct designed to deceive or defraud investors by controlling or artificially affecting prices. The law ties it to deception: in *Schreiber v. Burlington Northern* (1985), the Court read the Exchange Act's manipulation language to require misrepresentation or nondisclosure.

Three schemes anchor this topic:

- **Pump and dump**: promoters inflate the price of a thinly traded security with false or misleading promotion or coordinated buying, then sell their holdings into the demand they created.
- **Spoofing** (and its variant, **layering**): a trader places orders without intending to execute them, to create a false impression of supply or demand, and cancels them after benefiting from the induced price movement.
- **Wash trades**: transactions that involve no genuine change in beneficial ownership or market risk, such as a trader buying and selling to itself, used to create false volume or price signals.

Forensic accountants and investigators encounter these schemes in several settings. They reconstruct order and trade activity, identify who controlled which accounts, trace the proceeds, measure inflation and investor damages, and evaluate whether surveillance and supervisory controls worked.

**Key Points**

- Manipulation cases turn on **intent** (scienter) and on proof that the conduct sent a **false signal** to the market. A price movement alone proves nothing.
- Order-level data (timestamps, order lifecycles, account ownership) is usually the decisive evidence. Aggregated price and volume data are not enough for spoofing or wash trading.
- The same conduct can be pursued under securities law, commodities law, wire fraud, and (for digital assets) a mix of all three. Penalties, intent standards, and limitation periods differ by statute.
- Thresholds, penalty amounts, and enforcement priorities change. Verify current law and guidance before relying on any figure below.

---

### U.S. Legal Framework

#### Securities

| Provision | Core Prohibition | Notes |
| --- | --- | --- |
| **Exchange Act §10(b) and Rule 10b-5** | Fraud and manipulation in connection with the purchase or sale of a security | Requires scienter. Rule 10b-5(a) and (c) reach manipulative schemes, and *Lorenzo v. SEC* (2019) confirmed that disseminating false statements can create scheme liability. |
| **Exchange Act §9(a)(1)** | Wash sales and matched orders in exchange-listed securities: trades that involve no change in beneficial ownership, or orders entered knowing substantially identical opposite orders have been or will be entered, to create a false or misleading appearance of active trading | Purpose-based. Applies to securities registered on a national securities exchange. |
| **Exchange Act §9(a)(2)** | A series of transactions that creates actual or apparent active trading, or raises or depresses the price, to induce others to buy or sell | The primary hook for open-market manipulation, ramping, and layering in securities. |
| **Exchange Act §9(a)(3)–(4)** | Dissemination of price-rise information, and false or misleading statements, by persons with an interest in the market operations | Relevant to promoters and brokers. |
| **Securities Act §17(a)** | Fraud in the offer or sale of securities | Does not require scienter for subsections (a)(2) and (a)(3). |
| **Securities Act §17(b)** | Touting a security for compensation without disclosing the compensation | Targets paid promoters, newsletters, and social media influencers. |
| **Securities Act §5** | Offers and sales of unregistered securities | Frequently charged alongside pump and dump when affiliates dump unregistered shares. |
| **Regulation M** | Restricts bids and purchases during distributions to prevent manipulation of offering prices | Rules 101–105 cover distribution participants, issuers, stabilization, and short sales before offerings. |
| **Exchange Act §12(k)** | SEC authority to suspend trading for up to ten business days | Used against issuers when manipulation is suspected. |
| **FINRA rules** | Prohibitions on manipulative and deceptive devices and supervisory duties | Member firms must supervise for manipulation and maintain surveillance. |

#### Commodities and Derivatives

| Provision | Core Prohibition |
| --- | --- |
| **CEA §6(c)(1); CFTC Rule 180.1** | Fraud-based manipulation, covering use of any manipulative or deceptive device. Scienter includes recklessness. |
| **CEA §6(c)(3) and §9(a)(2)** | Price manipulation and attempted manipulation (civil and criminal) |
| **CEA §4c(a)(1)–(2)** | Wash sales, fictitious sales, and accommodation trades |
| **CEA §4c(a)(5)(A)** | Violating bids and offers |
| **CEA §4c(a)(5)(B)** | Intentional or reckless disregard for the orderly execution of transactions during the closing period (banging the close) |
| **CEA §4c(a)(5)(C)** | **Spoofing**: bidding or offering with the intent to cancel before execution. Added by the Dodd-Frank Act. |

CFTC interpretive guidance indicates that spoofing requires a showing of intent to cancel at the time the order is placed. Recklessness does not satisfy the anti-spoofing provision, though Rule 180.1 has its own scienter standard.

#### Criminal Statutes and Penalties

| Statute | Maximum Penalty (individuals; verify current law) |
| --- | --- |
| Exchange Act §32(a) (willful violations) | Up to $5 million and 20 years' imprisonment; entity fines up to $25 million |
| 18 U.S.C. §1348 (securities and commodities fraud) | Up to 25 years' imprisonment |
| CEA §9(a)(2) and (a)(5) (manipulation, willful violations) | Up to $1 million and 10 years' imprisonment |
| 18 U.S.C. §1343 (wire fraud) and §1349 (conspiracy) | Up to 20 years, or more for fraud affecting financial institutions |
| 18 U.S.C. §371 (conspiracy) | Up to five years |
| RICO (18 U.S.C. §1962) | Up to 20 years, with forfeiture |

#### Civil Remedies and Limits

- **SEC and CFTC:** injunctions, civil penalties (adjusted for inflation), disgorgement, officer-and-director bars, and penny stock bars. Under *Liu v. SEC* (2020), disgorgement is limited to net profits and must be awarded for victims. Statutory limits are generally five years for penalties and, for scienter-based violations, up to ten years for disgorgement.
- **Private actions:** Exchange Act §9(f) provides an express action for violations of §9. Rule 10b-5 class actions rely on the fraud-on-the-market presumption in *Basic v. Levinson* (1988). The Private Securities Litigation Reform Act limits damages by reference to the mean trading price during the 90 days after corrective information.

#### Open-Market Manipulation

Trading that is itself lawful (buying and selling on an exchange) can be manipulative if combined with manipulative intent and a false pricing signal. *ATSI Communications v. Shaar Fund* (2d Cir. 2007) held that a plaintiff must show that the trading activity sent a false pricing signal to the market, which comes from the conduct, not just the defendant's state of mind. *Set Capital v. Credit Suisse* (2d Cir. 2021) applied similar principles to an allegation involving derivative products. Because behavior of the rule varies across circuits, check controlling authority for the forum.

---

### Taxonomy of Manipulation

| Category | Technique | Mechanism |
| --- | --- | --- |
| **Information-based** | Pump and dump, ramp-and-dump, short-and-distort, false rumors, hijacked accounts | False or misleading communications, or coordinated promotion, move the price |
| **Order-based** | Spoofing, layering, quote stuffing, flipping, momentum ignition | Non-bona fide orders create false depth, or generate latency or reactions |
| **Trade-based** | Wash trades, matched orders, painting the tape, marking the close, ramping, prearranged trades | Actual trades create false volume or prices |
| **Position-based** | Cornering, squeezes, banging the close | Control of supply or a large position distorts price at a key time |
| **Benchmark-based** | Manipulating fixings or price-reporting windows | Influencing inputs to benchmarks that derivatives or contracts reference |
| **Cross-market** | Using a derivative to move the underlying (or the reverse) | Orders in one instrument profit a position in another |
| **Digital-asset-specific** | Wash trading by market-making services, pump groups, oracle manipulation, rug pulls | Often on venues with limited surveillance and pseudonymous accounts |

---

### Pump and Dump

#### Mechanics

**Lifecycle**

1. **Accumulation.** Insiders or affiliated nominees acquire a large position in a low-priced, thinly traded security, often through private placements, shell company reverse mergers, or Regulation S offerings.
2. **Pump.** Promoters generate demand using false or misleading claims (fake contracts, nonexistent products, undisclosed compensation), coordinated trading, spam, paid newsletters, chat groups, or social media campaigns.
3. **Price and volume surge.** Retail investors, algorithms, and momentum traders buy.
4. **Dump.** The insiders sell into the demand, often through multiple accounts and jurisdictions to hide their identity and avoid volume-based limits.
5. **Collapse.** The promotion stops, the price falls, and late buyers hold the loss.

**Variants**

- **Classic pump and dump:** relies on false or misleading statements to induce demand.
- **Ramp-and-dump:** a type of pump-and-dump scheme in which bad actors inflate the price of a security through trading activity, such as by encouraging victims to buy. In 2022 guidance, FINRA flagged foreign financial institutions liquidating large blocks of small-cap shares at the peak of suspected pump-and-dump price spikes, and stressed the role of member firms as gatekeepers. [mayerbrown](https://www.mayerbrown.com/zh-hans/insights/publications/2025/09/sec-announces-formation-of-cross-border-task-force-to-combat-fraud)[mayerbrown](https://www.mayerbrown.com/zh-hans/insights/publications/2025/09/sec-announces-formation-of-cross-border-task-force-to-combat-fraud)
- **Investment-club and messaging-app schemes:** victims are directed by unknown "advisors" through messaging apps to buy specific shares, with screenshots required as proof.
- **Hacked-account and fake-news schemes:** false press releases or compromised social accounts create a short-lived price move.
- **Short-and-distort:** the mirror image, in which a short seller spreads false negative information to drive the price down and cover at a profit.

#### Typical Red Flags

| Indicator | Why It Matters |
| --- | --- |
| Low-priced, thinly traded or newly listed security with a small float | Easier to move with limited capital |
| Concentrated ownership held by a few accounts | Insiders can control supply |
| Price surge unrelated to company-specific news | No fundamental explanation |
| Promotion by anonymous or newly created accounts | Possible coordination |
| Undisclosed compensation to promoters (§17(b)) | Concealed conflict of interest |
| Heavy insider or affiliate selling during the surge | Dump phase |
| Transfers of shares to multiple foreign accounts before the run | Staging to distribute shares |
| Sharp price reversal after promotion ends | Classic collapse |
| Trading volume spikes, wide spreads, and unusual order imbalance | Footprint of coordinated trading |

#### Legal Theories

- **Rule 10b-5 and §17(a):** false statements and scheme liability for promoters, issuers, and those who disseminate misrepresentations.
- **§9(a)(2):** a series of transactions to raise the price and induce purchases.
- **§17(b):** undisclosed paid promotion.
- **§5:** unregistered distributions of control-person or affiliate shares.
- **Aiding and abetting (§20(e)):** targeted at gatekeepers such as brokers, transfer agents, and lawyers who knowingly or recklessly provided substantial assistance.
- **Wire fraud and conspiracy:** used in criminal cases, particularly for cross-border schemes.

---

### Spoofing and Layering

#### Definitions

**Spoofing** is entering a bid or offer with the intent to cancel it before execution, to give a false impression of market depth or direction and to induce others to trade at prices that benefit the spoofer's genuine order. **Layering** is a spoofing variant that places multiple non-bona fide orders at several price levels on one side of the book. The trader benefits from a genuine order on the opposite side, then cancels the layered orders.

Related practices include:

| Practice | Description |
| --- | --- |
| **Quote stuffing** | Placing and cancelling very large numbers of orders to slow other participants' systems or obscure the book |
| **Flipping** | Entering a large aggressive order to move the market, then reversing the position quickly |
| **Momentum ignition** | Aggressive orders designed to trigger algorithmic or stop-order reactions that continue the price move |
| **Pinging and probing** | Small orders to detect hidden liquidity (not inherently manipulative, but can be part of a scheme) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Spoofing and Layering: Order Book Schematic (svg_diagram)</title>
<rect x="0" y="0" width="780" height="340" fill="#f8fafc" stroke="#cbd5e1" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Spoofing and Layering: Order Book Schematic (svg_diagram)</text>
<text x="30" y="58" font-size="13" font-weight="bold" fill="#0f172a">Order book (illustrative)</text>

<text x="30" y="94" font-size="12" fill="`#0f172a`">101.05</text>

<rect x="90" y="80" width="16" height="20" fill="`#fdba74`" stroke="`#c2410c`" />

<text x="112" y="94" font-size="11" fill="`#0f172a`">Ask 40</text>

<text x="30" y="124" font-size="12" fill="`#0f172a`">101.00</text>

<rect x="90" y="110" width="10" height="20" fill="`#86efac`" stroke="`#15803d`" />

<text x="106" y="124" font-size="11" fill="`#0f172a`">Trader's genuine sell, 25</text>

<text x="30" y="154" font-size="12" fill="`#0f172a`">100.95</text>

<rect x="90" y="140" width="12" height="20" fill="`#93c5fd`" stroke="`#1d4ed8`" />

<rect x="102" y="140" width="160" height="20" fill="`#fca5a5`" stroke="`#b91c1c`" />

<text x="108" y="154" font-size="11" fill="`#0f172a`">Spoof buy 400</text>

<text x="30" y="184" font-size="12" fill="`#0f172a`">100.90</text>

<rect x="90" y="170" width="8" height="20" fill="`#93c5fd`" stroke="`#1d4ed8`" />

<rect x="98" y="170" width="200" height="20" fill="`#fca5a5`" stroke="`#b91c1c`" />

<text x="104" y="184" font-size="11" fill="`#0f172a`">Spoof buy 500</text>

<text x="30" y="214" font-size="12" fill="`#0f172a`">100.85</text>

<rect x="90" y="200" width="10" height="20" fill="`#93c5fd`" stroke="`#1d4ed8`" />

<rect x="100" y="200" width="200" height="20" fill="`#fca5a5`" stroke="`#b91c1c`" />

<text x="106" y="214" font-size="11" fill="`#0f172a`">Spoof buy 500</text>

<text x="340" y="94" font-size="12" fill="`#0f172a`">1. Trader holds a genuine sell order of 25 lots.</text>

<text x="340" y="124" font-size="12" fill="`#0f172a`">2. Layers 1,400 lots of non-bona fide buy orders</text>

<text x="340" y="142" font-size="12" fill="`#0f172a`"> below the best offer.</text>

<text x="340" y="172" font-size="12" fill="`#0f172a`">3. Displayed depth suggests buying pressure; others</text>

<text x="340" y="190" font-size="12" fill="`#0f172a`"> lift offers and the genuine sell fills at a better price.</text>

<text x="340" y="220" font-size="12" fill="`#0f172a`">4. Spoof orders are cancelled within milliseconds,</text>

<text x="340" y="238" font-size="12" fill="`#0f172a`"> often just after the genuine fill.</text>

<rect x="30" y="268" width="14" height="14" fill="#fdba74" stroke="#c2410c" />
<text x="50" y="280" font-size="11" fill="#0f172a">Other asks</text>
<rect x="140" y="268" width="14" height="14" fill="#86efac" stroke="#15803d" />
<text x="160" y="280" font-size="11" fill="#0f172a">Genuine order</text>
<rect x="270" y="268" width="14" height="14" fill="#93c5fd" stroke="#1d4ed8" />
<text x="290" y="280" font-size="11" fill="#0f172a">Other bids</text>
<rect x="390" y="268" width="14" height="14" fill="#fca5a5" stroke="#b91c1c" />
<text x="410" y="280" font-size="11" fill="#0f172a">Spoof orders (intent to cancel)</text>
<text x="30" y="316" font-size="11" fill="#0f172a">Lots and prices are illustrative; real cases are proved from order-level data and evidence of intent.</text>
</svg>

#### Proving Intent

Cancelling orders is routine and lawful. Market makers, hedgers, and algorithms cancel and replace orders constantly. The central question is whether the person intended to cancel at the time of entry. Evidence investigators use includes:

| Evidence | What It Shows |
| --- | --- |
| **Order size asymmetry** | Large orders on one side with small genuine orders on the other |
| **Order lifetime** | Spoof orders cancelled in milliseconds or seconds, with very low fill rates |
| **Timing** | Cancellations immediately after the genuine opposite-side order executes |
| **Pattern repetition** | The same sequence repeated across many episodes, which is evidence against inadvertence |
| **Algorithm design and code** | Logic that places large orders and cancels them on a trigger |
| **Communications** | Messages, chats, and training materials describing the strategy |
| **Compliance warnings** | Prior alerts to the trader about cancellation patterns |
| **Profit linkage** | Gains concentrated in the episodes where the pattern occurred |
| **Departure from normal behavior** | Contrast with the trader's legitimate trading in the same product |

Legitimate explanations investigators must test include hedging, market making, partial fills followed by market-driven cancellation, iceberg orders, and risk-limit-driven cancellations.

#### Enforcement History

- **United States v. Coscia (7th Cir. 2017)** is a leading appellate decision affirming the conviction of a high-frequency trader under the anti-spoofing provision and commodities fraud statute. The case rejected a vagueness challenge to the statute.
- **The May 6, 2010 "Flash Crash"** led to charges against a London-based trader (Navinder Sarao) for using layered orders in E-mini S&P 500 futures. The conduct was alleged to be a contributing factor, and the case illustrates the market-wide effects that large spoofing programs can have.
- **Large corporate resolutions** followed, including a JPMorgan resolution with the DOJ, CFTC, and SEC reported at about $920 million in 2020 covering spoofing in precious metals and Treasury markets, and resolutions with Tower Research and other firms. Specific terms should be confirmed against primary documents.
- **Securities spoofing** is charged under §9(a)(2) and §10(b), because the anti-spoofing provision is a commodities-law provision. Recent matters involve thinly traded securities and cross-brokerage activity.

#### Cross-Market Spoofing

A trader may spoof in one instrument to benefit a position in a related one, for example placing non-bona fide orders in futures to move the related cash market, or the reverse. Reconstruction requires synchronized order data from both venues.

---

### Wash Trades and Matched Orders

#### Definitions and Variants

| Variant | Description |
| --- | --- |
| **Wash sale (trading sense)** | A trade with no genuine change in beneficial ownership or market risk, such as a buy and sell by the same beneficial owner |
| **Matched orders / prearranged trades** | Two or more parties coordinate to enter offsetting orders at the same price and time |
| **Cross-account wash** | Accounts under common control (different names, brokers, or venues) trade against each other |
| **Accommodation or fictitious trades** | Trades arranged to give the appearance of a bona fide transaction, sometimes for the benefit of a counterparty's tax or accounting position |
| **Money pass / round trip** | Value moves in a circle through related accounts, creating volume with no economic substance |
| **Painting the tape** | A series of trades or reported prints to give a misleading picture of activity |

*Terminology note:* the tax "wash sale" rule (IRC §1091), which defers losses on a repurchase within 30 days, is a different concept and is not about manipulation.

#### Motives

- Inflate reported volume to attract investors or meet listing criteria
- Create the appearance of liquidity or a price trend
- Support a price level, such as marking a closing price or defending a collateral value
- Earn exchange rebates or incentive payments tied to volume
- Move income or losses between related accounts (a tax motive)
- Show ranking or market capitalization on trading venues and data aggregators (common in digital assets)

#### Detection Indicators

| Indicator | Description |
| --- | --- |
| Self-trades | Buy and sell orders from the same beneficial owner, matched against each other |
| Reciprocal trading | Two accounts that trade mainly with each other in near-equal volumes |
| Same size, price, and time | Offsetting trades executed within milliseconds at identical price and quantity |
| No net position change | Account activity with large gross volume but flat net position |
| Shared identifiers | Common IP addresses, devices, wallet funding sources, or login patterns |
| Volume concentrated in a few accounts | Reported volume dominated by a small group |
| Price stability on volume | Heavy volume without price discovery or spread changes |

#### Digital Assets

Digital asset markets raise special issues: many venues have limited surveillance, accounts are pseudonymous, and market-making services may be paid in the project's own tokens. Wash trading by bots on centralized exchanges and decentralized exchanges can create false volume and price signals at low cost. Detection relies on on-chain analytics (wallet clustering, funding source tracing, transaction graph analysis) and venue records.

---

### Other Manipulation Techniques

| Technique | Mechanism | Indicators |
| --- | --- | --- |
| **Marking the close** | Orders or trades near the close push the closing price, which affects valuations, margin calls, derivatives settlement, or fund performance | Concentration of buying or selling in the final minutes; reversal at next open |
| **Ramping** | Aggressive buying to push the price up, often to lift collateral values or trigger option moneyness | Sustained one-sided pressure inconsistent with the account's normal pattern |
| **Banging the close** | Heavy trading in the settlement window of a futures contract to influence the settlement price | Position or volume spike in the closing period |
| **Corner or squeeze** | Control of deliverable supply, forcing shorts to cover or settle at distorted prices | Concentrated ownership of supply; sharp spread between spot and futures |
| **Benchmark manipulation** | Submitting false inputs or trading in a pricing window to move a published benchmark | Orders or submissions timed to the window; communications coordinating inputs |
| **Short-and-distort** | False negative statements combined with short positions | Short positions built before negative publications |
| **Churning and pools** | Coordinated trading among related accounts to create an appearance of activity | Group trading patterns with minimal external flow |

---

### Quantitative Detection and Damages

#### Order-Level Metrics

$$\text{Order-to-trade ratio (OTR)} = \frac{\text{Orders entered}}{\text{Trades executed}}$$



$$\text{Cancellation rate} = \frac{\text{Orders cancelled}}{\text{Orders entered}}$$



$$\text{Order book imbalance (OBI)} = \frac{V_{\text{bid}} - V_{\text{ask}}}{V_{\text{bid}} + V_{\text{ask}}}$$



$$\text{Wash ratio} = \frac{\text{Volume from self-trades and reciprocal trades}}{\text{Total reported volume}}$$

High OTR and cancellation rates are common for market makers, so these are screens and not proof. The most informative spoofing signal is the **sequence**: large opposite-side orders placed, genuine order filled, large orders cancelled quickly.

#### Event Study and Inflation

An event study estimates the abnormal return attributable to promotion or a manipulative event using a market model:

$$AR_t = R_t - (\alpha + \beta R_{m,t})$$



$$CAR_{[t_1,t_2]} = \sum_{t=t_1}^{t_2} AR_t$$

where $R_t$ is the security's return, $R_{m,t}$ the market return, and $\alpha$ and $\beta$ estimated over a clean pre-event window. For thinly traded securities, the model is less reliable, and analysts often supplement it with peer comparisons and intraday data.

**Example: Pump-and-Dump Economics and Damages**

| Item | Value |
| --- | --- |
| Pre-promotion price | $0.50 |
| Peak price after 20 trading days | $3.00 |
| Post-collapse price | $0.40 |
| Insider shares sold into the surge | 10,000,000 at an average of $2.10 |
| Insider cost basis | $0.02 per share |
| Investors who bought | 6,000,000 shares at an average of $2.40, still held after the collapse |

Insider proceeds and profit:

$$\text{Proceeds} = 10{,}000{,}000 \times 2.10 = 21{,}000{,}000$$



$$\text{Profit} = 21{,}000{,}000 - (10{,}000{,}000 \times 0.02) = 20{,}800{,}000$$

Abnormal return on a promotion day with a market return of 0.8%, $\alpha = 0.0002$, $\beta = 1.1$, and an actual return of 42%:

$$E[R] = 0.0002 + 1.1 \times 0.008 = 0.0090$$



$$AR = 0.42 - 0.0090 = 0.411$$

Out-of-pocket loss for the investors who held, measured against the post-collapse price:

$$\text{Loss} = (2.40 - 0.40) \times 6{,}000{,}000 = 12{,}000{,}000$$

The measure of damages depends on the claim and forum. A securities class action must apply the statutory 90-day lookback cap, and a regulator's disgorgement is based on the defendant's net profits, not investor losses. Disgorgement and damages are separate computations.

**Example: Spoofing Gain and Surveillance Screen**

A trader in a futures contract with a tick value of $12.50 repeats a layering pattern 20 times a day, each time selling 10 contracts one tick better than the pre-spoof price:

$$\text{Daily gain} = 20 \times 10 \times 12.50 = 2{,}500$$



$$\text{Annual gain (250 days)} = 2{,}500 \times 250 = 625{,}000$$

If the account entered 4,000 orders and had 32 executions in a day, then:

$$\text{OTR} = \frac{4{,}000}{32} = 125$$

An analyst would then test whether the large orders were on the opposite side of the executed orders, whether they were cancelled within a short window, and whether the pattern recurs. Gain is a component of disgorgement and may be relevant to criminal sentencing, but figures here are illustrative, not a legal test.

**Example: Wash Trading and Reported Volume**

A token reports 24-hour volume of $20,000,000. Analysis of wallet clusters and order matching attributes $17,000,000 to accounts under common control:

$$\text{Wash ratio} = \frac{17{,}000{,}000}{20{,}000{,}000} = 0.85$$



$$\text{Organic volume} = 20{,}000{,}000 - 17{,}000{,}000 = 3{,}000{,}000$$

Reported volume overstated organic activity by a factor of about 6.7. Rankings, listing decisions, and investor perceptions of liquidity based on the reported figure would be misleading.

---

### Forensic Accounting Methodology

#### Engagement Workflow

1. **Define scope and the legal theory.** Identify the statute, the instruments, the period, and the question (liability, intent, damages, tracing, or control).
2. **Preserve and collect data.** Collect order-book and trade data (including message-level data where available), broker records, exchange and venue records, account-opening documents, device and login logs, communications, and promotional materials.
3. **Establish beneficial ownership and control.** Link accounts to individuals and entities using KYC files, funding sources, IP addresses, device identifiers, powers of attorney, and nominee arrangements.
4. **Synchronize time.** Align timestamps across systems, accounting for clock offsets and time zones. Millisecond precision can matter in spoofing cases.
5. **Reconstruct the book and the trader's activity.** Rebuild the limit order book around each episode and map the trader's orders, modifications, cancellations, and fills.
6. **Identify episodes and test alternative explanations.** For each episode, test hedging, market making, and risk-limit explanations.
7. **Quantify price impact and benefit.** Estimate abnormal returns, spread and depth changes, and the trader's gain.
8. **Trace proceeds.** Follow sale proceeds from dumping accounts to banks, nominees, and offshore entities.
9. **Assess intent evidence.** Review code, communications, training, compliance alerts, and unusual patterns.
10. **Report.** Distinguish facts from inferences, state assumptions, and preserve the chain of custody.

#### Evidence Matrix

| Question | Primary Evidence |
| --- | --- |
| Who controlled the accounts? | KYC files, funding trails, IP and device data, communications |
| Were the orders bona fide? | Order lifecycle data, fill rates, cancellation timing, order sizes |
| Did the activity affect price or perception? | Book reconstruction, event study, peer comparison |
| Who promoted and who profited? | Promotional content, compensation records, wallet and bank flows |
| Were disclosures made? | Issuer filings, §17(b) disclosures, promoter statements |
| Did controls function? | Surveillance alerts, escalation records, supervisory procedures |

#### Detection Script

The sketch below flags candidate spoofing episodes and wash trading. Behavior will vary with data quality, field definitions, clock accuracy, and the thresholds chosen.

```python
import pandas as pd
import numpy as np

# orders.csv: ts, order_id, owner, symbol, side (B/S), price, qty,
#             event (NEW / CANCEL / FILL)
orders = pd.read_csv("orders.csv", parse_dates=["ts"]).sort_values("ts")

def spoof_candidates(df, size_mult=10, cancel_ms=1000, window_ms=1000):
    """Flag large orders cancelled quickly near an opposite-side fill by the same owner."""
    out = []
    med_qty = df.loc[df.event == "NEW", "qty"].median()
    for (owner, sym), g in df.groupby(["owner", "symbol"]):
        new = g[(g.event == "NEW") & (g.qty >= size_mult * med_qty)]
        canc = g[g.event == "CANCEL"].set_index("order_id")["ts"]
        fills = g[g.event == "FILL"]
        for _, r in new.iterrows():
            if r.order_id not in canc.index:
                continue
            life_ms = (canc[r.order_id] - r.ts).total_seconds() * 1000
            if life_ms > cancel_ms:
                continue
            lo = r.ts - pd.Timedelta(milliseconds=window_ms)
            hi = canc[r.order_id] + pd.Timedelta(milliseconds=window_ms)
            opp = fills[(fills.side != r.side) & fills.ts.between(lo, hi)]
            if len(opp):
                out.append((owner, sym, r.order_id, r.ts, r.qty, life_ms, opp.qty.sum()))
    return pd.DataFrame(out, columns=["owner", "symbol", "order_id", "ts",
                                      "qty", "life_ms", "opp_fill_qty"])

episodes = spoof_candidates(orders)
print(episodes.groupby(["owner", "symbol"]).size().sort_values(ascending=False).head(20))

# trades.csv: ts, symbol, price, qty, buy_owner, sell_owner
trades = pd.read_csv("trades.csv", parse_dates=["ts"])
trades["notional"] = trades["price"] * trades["qty"]

self_trades = trades[trades.buy_owner == trades.sell_owner]
print("Self-trade share of notional:",
      self_trades.notional.sum() / trades.notional.sum())

# Reciprocal flow between pairs of owners
pairs = trades.assign(a=lambda d: d[["buy_owner", "sell_owner"]].min(axis=1),
                      b=lambda d: d[["buy_owner", "sell_owner"]].max(axis=1))
flow = (pairs.assign(dir_ab=lambda d: np.where(d.buy_owner == d.a, d.notional, 0.0),
                     dir_ba=lambda d: np.where(d.buy_owner == d.b, d.notional, 0.0))
        .groupby(["symbol", "a", "b"])[["dir_ab", "dir_ba"]].sum())
flow["balance"] = flow.min(axis=1) / flow.max(axis=1).replace(0, np.nan)
print(flow[flow["balance"] > 0.8].sort_values("dir_ab", ascending=False).head(20))
```

**Key Points**

- A flagged episode is a lead. Confirm ownership, consider legitimate strategies, and review the complete order lifecycle before drawing conclusions.
- Owner-level aggregation depends on correct beneficial ownership resolution. Without it, wash trading across related accounts is invisible.
- Thresholds (size multiples, windows) should be calibrated to the instrument and the trader's baseline, and reported with sensitivity analysis.

---

### Investigation and Enforcement Process

```mermaid
flowchart TD
    A["Trigger: surveillance alert, exchange or SRO referral, tip, whistleblower, press"] --> B["Initial review by exchange, FINRA, or agency staff"]
    B --> C{"Immediate market risk?"}
    C -- "Yes" --> D["Trading suspension under Exchange Act section 12(k) or exchange halt"]
    C -- "No" --> E["Formal investigation"]
    D --> E
    E --> F["Subpoenas, blue sheets, audit trail data, bank and device records"]
    F --> G["Account ownership and funds tracing"]
    G --> H["Order reconstruction, event study, damages analysis"]
    H --> I{"Evidence of scienter?"}
    I -- "Insufficient" --> J["Closure or referral to supervisory action"]
    I -- "Sufficient" --> K["Wells notice and response"]
    K --> L{"Parallel criminal interest?"}
    L -- "No" --> M["Civil action or settled order"]
    L -- "Yes" --> N["DOJ referral and grand jury"]
    N --> O["Indictment, arrests, extradition if abroad"]
    O --> P["Plea or trial"]
    M --> Q["Penalties, disgorgement, bars"]
    P --> R["Sentencing, forfeiture, restitution"]
```

#### Authorities and Tools

- **SEC** (including its Market Abuse Unit), **CFTC**, **DOJ** (including the Fraud Section), **FINRA**, and **exchange regulatory staff** each have separate surveillance and investigation functions, and they coordinate.
- **Electronic blue sheets and consolidated audit trail data** let investigators identify the beneficial owners behind trades.
- **Trading suspensions** under Exchange Act §12(k) stop trading in an issuer for up to ten business days when manipulation is suspected.
- **Parallel proceedings** are common, with civil and criminal cases proceeding concurrently. This creates issues of privilege, Fifth Amendment assertions, and stays.
- **Cross-border cooperation** through mutual legal assistance, extradition, and information-sharing arrangements among securities regulators.

---

### Recent Developments

**Cross-border pump and dump and ramp-and-dump.**

- The SEC announced a Cross-Border Task Force on September 5, 2025 to combat fraud involving foreign-based companies, with an initial focus on foreign-based market manipulation such as pump-and-dump and ramp-and-dump schemes. The task force also scrutinizes gatekeepers that provide foreign entities access to U.S. markets, including auditors and underwriters. [jdsupra](https://www.jdsupra.com/legalnews/sec-forms-cross-border-task-force-with-7571728)[mayerbrown](https://www.mayerbrown.com/zh-hans/insights/publications/2025/09/sec-announces-formation-of-cross-border-task-force-to-combat-fraud)
- Between September 2025 and early 2026 the SEC announced 14 trading suspensions, all involving foreign issuers listed on Nasdaq or NYSE, in nearly identical orders citing potential manipulation through social media recommendations by unknown persons. One suspended issuer's shares had surged nearly 1,000% in under three weeks after social media promotion following a crypto strategy announcement. [securitieslawyer101](https://www.securitieslawyer101.com/2026/02/03/latest-sec-trading-suspensions-should-be-a-wake-up-call-for-foreign-issuers/)[bgov](https://news.bgov.com/bloomberg-government-news/sec-foreign-firm-suspension-blitz-spurs-monthslong-trading-halts)
- The Department of Justice announced charges on September 12, 2025 against the co-CEO of a Chinese company for operating a social-media-driven pump-and-dump scheme that allegedly generated over $100 million in profits. [jdsupra](https://www.jdsupra.com/legalnews/sec-forms-cross-border-task-force-with-7571728)
- FINRA announced a targeted examination of small-cap offerings involving foreign issuers, covering supervisory procedures, due diligence on issuers and affiliated individuals, compensation structures, and anti-money laundering documentation. One report states that foreign microcap IPOs on U.S. exchanges fell from 140 to 13 as enforcement and exchange listing changes took hold. [Unverified: counts and causation]. [foley](https://www.foley.com/insights/publications/2025/12/sec-and-finra-increase-oversight-of-cross-border-small-cap-offerings/)[cryptobriefing](https://cryptobriefing.com/foreign-company-us-ipos-sec-crackdown/)

**Spoofing.**

- In June 2026, the DOJ and SEC brought parallel spoofing actions against a fund founder and an investment manager, with the defendant consenting to a settled judgment in the SEC case. Commentary describes the matters as showing that spoofing remains an active enforcement priority, and as notable for their focus on thinly traded securities and cross-brokerage conduct. [sullcrom](https://www.sullcrom.com/insights/memo/2026/June/DOJ-SEC-Bring-Parallel-Spoofing-Actions)[columbia](https://clsbluesky.law.columbia.edu/2026/07/09/sullivan-cromwell-discusses-parallel-doj-and-sec-spoofing-actions-against-fund-founder-and-investment-manager/?amp=1)
- On June 24, 2026, the SEC filed settled charges against a California day trader for a years-long market manipulation scheme through which he obtained more than $1.3 million. [sec](https://www.sec.gov/enforcement-litigation/litigation-releases/lr-26574)
- On August 10, 2026, the SEC filed settled charges against a Nevada resident in an alleged manipulative spoofing scheme. The complaint describes quickly cancelling non-bona fide orders once the genuine orders executed. [sec](https://www.sec.gov/enforcement-litigation/litigation-releases/lr-26606)[sec](https://www.sec.gov/files/litigation/complaints/2026/comp26606.pdf)
- The CFTC issued an order on May 6, 2026 requiring a New York trader to pay a $200,000 civil penalty, with a one-month trading suspension and a permanent ban on spoofing, for about 50 spoof orders in Treasury futures between January and September 2019. The order described a cross-instrument pattern linking cash Treasury orders with opposite-side futures spoofing. [pulse](https://www.pulse.bot/legal/news/cftc-orders-new-york-based-trader-to-pay-200k-fine-for-spoofing-in-treasury-futures-market-76bb6b39-9907-4bea-a4fb-a5e57ef9fded/)[pulse](https://www.pulse.bot/legal/news/cftc-orders-new-york-based-trader-to-pay-200k-fine-for-spoofing-in-treasury-futures-market-76bb6b39-9907-4bea-a4fb-a5e57ef9fded/)

**Digital assets and wash trading.**

- The October 2024 charges, built on an FBI-created token, were described by prosecutors as the first criminal prosecution of financial services firms for market manipulation and sham trading in the crypto industry. [theblock](https://www.theblock.co/amp/post/320347/us-government-charges-four-crypto-companies-and-14-people-for-fraud-reuters)
- In March 2026, U.S. grand juries indicted ten executives and employees at the crypto market makers Gotbit, Vortex, Antier, and Contrarian for allegedly conducting wash trading, and the Gotbit founder had been sentenced to eight months in prison in June 2025. Three executives were extradited from Singapore, and another market-maker firm, CLS Global, agreed to plead guilty over the FBI-created token and to pay a $428,059 fine, forfeit funds, and accept a U.S. trading ban. [theblock](https://www.theblock.co/news/regulation/2026-04-01-us-indicts-crypto-wash-trading-395997)[Cointelegraph](https://cointelegraph.com/news/us-brings-10-alleged-crypto-market-manipulators-oakland-court)
- A separate prosecution of Avraham Eisenberg for rigging the Mango Markets platform resulted in a conviction in April 2024. [Unverified: later post-trial developments; confirm the current status of that conviction]. [Fortune](https://fortune.com/crypto/2024/10/09/fbi-doj-crypto-market-manipulation-fraud-charges/)
- Binance reportedly introduced stricter market maker disclosure rules and banned profit-sharing arrangements. [reportify](https://reportify.cn/news/1237357136842067968)

---

### International Perspectives

| Jurisdiction | Framework |
| --- | --- |
| **European Union** | Market Abuse Regulation (Regulation 596/2014): Article 12 defines market manipulation (including false or misleading signals and price positioning), Article 15 prohibits it, and Annex I lists indicators such as quote stuffing, layering, spoofing, and momentum ignition. Article 16 requires suspicious transaction and order reports. The Criminal Sanctions for Market Abuse Directive (2014/57/EU) requires criminal sanctions for serious cases. |
| **United Kingdom** | UK Market Abuse Regulation and the Financial Services Act 2012 (offences of misleading statements and impressions, and benchmark manipulation), enforced by the Financial Conduct Authority |
| **Singapore** | Securities and Futures Act: provisions on false trading and market rigging, securities market manipulation, and false or misleading statements |
| **Hong Kong** | Securities and Futures Ordinance, with civil market misconduct and criminal regimes |
| **Cross-border bodies** | IOSCO principles and multilateral memoranda of understanding for information sharing among securities regulators |

The common themes are conduct-based prohibitions (false signals, price positioning), reporting obligations on trading venues and intermediaries, and administrative as well as criminal sanctions.

---

### Surveillance, Controls, and Prevention

**For trading venues and brokers**

1. Deploy trade and order surveillance for spoofing, layering, wash trading, marking the close, and cross-market patterns, with alert calibration by instrument.
2. Resolve beneficial ownership across accounts and venues.
3. Implement self-trade prevention functions and order-to-trade monitoring or fee mechanisms.
4. Apply market access controls and pre-trade risk limits for clients and algorithms.
5. Maintain supervisory procedures, escalation paths, and records of alert dispositions.
6. File suspicious activity reports where required.
7. For small-cap and cross-border offerings, conduct enhanced due diligence on issuers, affiliates, and placement activity.

**For issuers and gatekeepers**

1. Monitor unusual trading and social media activity around the company's securities.
2. Review insider and affiliate holdings and sale activity.
3. Respond to promotion that misattributes statements to the company.
4. Auditors and underwriters should reassess relationships showing suspicious trading or promotion patterns.

**For investors**

1. Be skeptical of unsolicited tips, group chats, and sudden price surges in low-priced securities.
2. Check compensation disclosures for promotions and verify claims against the issuer's filings.

**For algorithmic traders**

1. Document the intent and design of order-placement and cancellation logic.
2. Test algorithms for patterns that resemble layering or quote stuffing.
3. Train staff on prohibited practices and retain communications about strategy design.

---

**Conclusion**

Market manipulation schemes rely on false signals: invented demand in a pump and dump, phantom depth in spoofing, and fabricated volume in wash trading. The legal tests focus on intent and deception, and the evidence is usually in order-level data, account ownership, communications, and fund flows. Forensic accountants reconstruct the market state around each episode, link accounts to controlling persons, measure inflation and gain, and trace proceeds. Enforcement is active across all three schemes, with recent attention on cross-border small-cap pump and dump, spoofing in thinly traded securities and Treasury futures, and wash trading by crypto market makers. Because rules, thresholds, and priorities change, each engagement should begin with a check of current law and the agency or court guidance that applies.

**Related Topics**

- Insider Trading and Material Nonpublic Information
- Benchmark and Rate Manipulation
- Short-Seller Fraud and Short-and-Distort Campaigns
- Market Abuse Surveillance Systems and Consolidated Audit Trail Analytics
- Event Study Methodology and Damages in Securities Litigation
- Digital Asset Fraud, Rug Pulls, and On-Chain Tracing
- Penny Stock and Microcap Fraud
- Broker-Dealer Supervision, Market Access, and Gatekeeper Liability
- Parallel Civil and Criminal Proceedings in Securities Cases
- Cross-Border Securities Enforcement and Information Sharing