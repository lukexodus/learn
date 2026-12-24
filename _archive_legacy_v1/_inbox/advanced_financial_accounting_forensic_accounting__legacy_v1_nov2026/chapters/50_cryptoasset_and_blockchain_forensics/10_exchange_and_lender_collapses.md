## Exchange and Lender Collapses


### Overview and Scope

A **centralized exchange (CEX)** is a company that holds customer cryptoassets and fiat balances, matches trades, and often offers margin, derivatives, and custody. A **centralized lender (CeFi lender)** takes customer deposits or "earn" balances and lends them to borrowers or deploys them in trading and yield strategies. Both are **intermediaries with unaudited discretion over customer assets**. Customers see balances in an internal database, while the actual assets sit in wallets and bank accounts the firm controls.

When these firms fail, the key questions for a forensic accountant are:

1. **What did customers actually own?** Property held in trust, or an unsecured claim against the firm?
2. **Where is the money?** Assets that exist on-chain, assets that exist only as related-party receivables, and assets that were spent.
3. **When did insolvency begin, and who knew?**
4. **What can be recovered, and how should claims be valued?**

The topic sits at the intersection of fraud examination, blockchain tracing, insolvency accounting, and litigation support. Legal conclusions vary by jurisdiction and facts, and the descriptions below are general.

### Taxonomy of Failure Modes

| Failure mode | Mechanism | Forensic signature | Examples |
| --- | --- | --- | --- |
| External theft (hack) | Key or infrastructure compromise drains hot or cold wallets | Sudden on-chain outflows to attacker-controlled addresses; laundering patterns | Mt. Gox (2014, with disputed internal causes), WazirX (2024) |
| Misappropriation and commingling | Customer funds diverted to affiliates, insiders, or proprietary trading | Internal ledger shows customer balances while wallets and banks show less; related-party transfers; falsified or missing records | FTX/Alameda, QuadrigaCX |
| Asset-liability mismatch (run) | Short-term customer liabilities backed by illiquid or lent-out assets | Withdrawal queues, gating, rising loan book relative to liquid reserves | Celsius, BlockFi |
| Counterparty contagion | A major borrower or trading partner defaults | Large uncollateralized or under-collateralized exposures to a single entity | Voyager and Three Arrows Capital |
| Reflexive collateral | Balance sheet depends on the firm's own token or a correlated asset | Native-token holdings dominate reported equity; price collapse erases equity | FTT at FTX, CEL at Celsius |
| Key loss or custody failure | Private keys inaccessible or never controlled | Wallets with minimal balances relative to claims; missing cold-storage evidence | QuadrigaCX (alleged) |
| Exit scam | Operators disappear with funds | Last-minute address changes, cloned sites, cash-out to mixers or OTC | Thodex (Turkey, 2021) |
| Regulatory shutdown | Licensing loss or enforcement | Orderly or disorderly wind-down; notice periods | See 2026 closures below |

### Collapse Lifecycle

```mermaid
flowchart TD
    T["Trigger: hack, token price shock, counterparty default, rumor"] --> R["Withdrawal surge"]
    R --> L{"Liquid reserves cover requests?"}
    L -->|Yes| S["Stabilize or recover"]
    L -->|No| H["Withdrawal halt or gating"]
    H --> F["Insolvency filing or administration"]
    F --> I["Forensic investigation: records, wallets, insiders"]
    I --> C["Claims process and avoidance actions"]
    C --> D["Distributions to creditors"]
    D --> P["Prosecution and civil enforcement"]
```

**First-mover advantage.** In a run, customers who withdraw first are paid in full while later claimants face a frozen balance. If liquid reserves are a fraction $\rho$ of customer liabilities, then under first-come-first-served processing roughly the first $\rho$ of withdrawals by value are paid in full before the firm halts. This creates (a) rational incentives to run and (b) later **preference litigation** against those who withdrew shortly before the halt.

### Business Model and Balance Sheet Mechanics

#### Exchanges

- **Internal ledger:** Customer "balances" are database entries. Deposits and withdrawals are the only events that touch the blockchain, so on-chain data alone cannot reconstruct customer positions.
- **Wallet tiers:** A **hot wallet** is an internet-connected wallet for routine withdrawals, a **warm wallet** is an intermediate tier, and a **cold wallet** is offline or hardware-secured storage. The size and movement of each tier is a basic indicator of reserves and operational controls.
- **Omnibus custody:** Customer assets are typically pooled rather than segregated per customer, so attributing specific assets to specific customers is an accounting construction.
- **Margin, lending, and market-making:** Customer assets may be lent or used as collateral unless terms and controls prohibit it.
- **House token:** Many platforms issue a native token. Holding it as a balance-sheet asset is circular because its value depends on the platform's own health.

#### Lenders

- **Rehypothecation:** Deposited assets are lent onward or re-pledged, so a customer's "earn" balance is really a claim on the lender's loan book.
- **Term and credit mismatch:** Deposits are redeemable on demand while loans may be term, undercollateralized, or concentrated.
- **Yield sourcing:** Advertised yields must be funded by borrower interest, trading returns, or new deposits. A yield not explained by identifiable income is a red flag.

#### Reserve and Solvency Measures

$$\rho_{liquid} = \frac{A_{unencumbered\ liquid}}{L_{customer}}, \qquad \rho_{realizable} = \frac{\sum_k A_k \cdot r_k}{L_{customer}}$$

where $A_k$ is the book value of asset class $k$, $r_k$ is its realization rate, and $L_{customer}$ is the amount owed to customers. The shortfall is:

$$S = \max\left(0,\ L_{customer} - \sum_k A_k \cdot r_k\right)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 430" width="860" height="430" role="img" aria-labelledby="bs-title">
<title id="bs-title">Reported Versus Realizable Balance Sheet (svg_diagram)</title>
<rect x="0" y="0" width="860" height="430" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Reported Versus Realizable Balance Sheet (svg_diagram)</text>
<rect x="80" y="170" width="160" height="200" fill="#fee2e2" stroke="#b91c1c" />
<text x="160" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Customer</text>
<text x="160" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">liabilities 1,000</text>
<rect x="330" y="292" width="160" height="78" fill="#bbf7d0" stroke="#15803d" />
<text x="410" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Liquid 390</text>
<rect x="330" y="212" width="160" height="80" fill="#fde68a" stroke="#b45309" />
<text x="410" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Affiliate receivables 400</text>
<rect x="330" y="92" width="160" height="120" fill="#fed7aa" stroke="#c2410c" />
<text x="410" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Native token 600</text>
<rect x="330" y="52" width="160" height="40" fill="#e9d5ff" stroke="#6d28d9" />
<text x="410" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Illiquid investments 200</text>
<rect x="580" y="292" width="160" height="78" fill="#bbf7d0" stroke="#15803d" />
<rect x="580" y="276" width="160" height="16" fill="#fde68a" stroke="#b45309" />
<rect x="580" y="264" width="160" height="12" fill="#fed7aa" stroke="#c2410c" />
<rect x="580" y="248" width="160" height="16" fill="#e9d5ff" stroke="#6d28d9" />
<text x="746" y="336" font-family="Arial, sans-serif" font-size="11" fill="#111827">Liquid 390</text>
<text x="746" y="288" font-family="Arial, sans-serif" font-size="11" fill="#111827">Affiliate 80</text>
<text x="746" y="274" font-family="Arial, sans-serif" font-size="11" fill="#111827">Token 60</text>
<text x="746" y="260" font-family="Arial, sans-serif" font-size="11" fill="#111827">Illiquid 80</text>
<line x1="60" y1="170" x2="745" y2="170" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="660" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b91c1c">Liability level 1,000</text>
<text x="660" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Shortfall 390</text>
<line x1="60" y1="370" x2="800" y2="370" stroke="#374151" stroke-width="1.5" />
<text x="160" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Liabilities</text>
<text x="410" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Reported assets 1,590</text>
<text x="660" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Realizable assets 610</text>
<text x="430" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Hypothetical illustration, USD millions</text>
</svg>

### Customer Property Versus Creditor Claims

Whether customers are owners or unsecured creditors drives recovery. The answer depends on contract terms, applicable property law, and the court.

| Matter | Outcome (summary) | Effect |
| --- | --- | --- |
| Mt. Gox (Japan) | A 2015 Tokyo District Court decision held bitcoin was not an object of ownership under Japanese law, so customers were general creditors rather than owners of specific coins | Customers' claims were handled in a civil rehabilitation process, later with in-kind repayment under the plan |
| Cryptopia (New Zealand) | *Ruscoe v Cryptopia* (2020) held cryptoassets are property and were held on trust for account holders | Account holders had a proprietary claim to the assets rather than only an unsecured claim |
| Celsius (U.S.) | In January 2023 the bankruptcy court held that assets in Earn accounts were property of the estate, based on the platform's terms of use | Earn customers were unsecured creditors |
| FTX (U.S.) | Claims were administered under the Chapter 11 plan using petition-date valuation | See the dollarization discussion below |

**Disclaimer:** these are summaries of general outcomes. The reasoning is fact- and jurisdiction-specific, and later decisions may differ.

#### Accounting Framework Context

- **U.S. GAAP:** ASU 2023-08 requires fair-value measurement for in-scope crypto assets for fiscal years beginning after December 15, 2024.
- **Custodian obligations:** SEC Staff Accounting Bulletin 121 required platforms that safeguard crypto to record a liability and matching asset; SAB 122 rescinded it in January 2025. After rescission, custodians apply general loss-contingency guidance. Disclosure of segregation and rehypothecation practices remains forensically important.
- **IFRS:** Crypto assets are generally accounted for under IAS 38 (intangibles) or IAS 2 (inventory held for sale), per IFRIC guidance. IFRS has no crypto-specific custody standard, so treatment of customer assets depends on contractual and control analysis.

### Forensic Investigation Methodology

#### Step 1: Secure Records and Systems

- Preserve the internal customer ledger, order books, wallet-management systems, bank statements, messaging platforms, and accounting files.
- Capture database snapshots with hashes and document acquisition time and method.
- Identify who held keys and administrative privileges. Collapses commonly reveal missing or informal books, spreadsheets used in lieu of accounting systems, and control gaps.

#### Step 2: Establish Sources of Truth

| Source | Establishes | Limitation |
| --- | --- | --- |
| Internal ledger | What customers were told they owned | Can be altered, may allow privileged negative balances |
| On-chain data | What wallets actually held and moved | Requires address attribution; off-chain activity invisible |
| Bank records | Fiat inflows and outflows | Account nominees, third-party payment processors |
| Counterparty confirmations | Loans and collateral | Disputed or undocumented terms |
| Communications | Intent, knowledge, instructions | Authentication and context |

#### Step 3: Reconstruct the Balance Sheet at Key Dates

Prepare point-in-time balance sheets at several dates (e.g., month-ends, the dates of major withdrawals, the date withdrawals halted, the petition date). For each date:

- Assets: attributed wallets by tier, bank balances, receivables from affiliates and customers, token and equity holdings, derivatives positions.
- Liabilities: customer balances by asset, borrowings, accrued obligations.
- Adjustments: haircuts for concentration, illiquidity, related-party status, and self-issued token exposure.

#### Step 4: Map Related-Party and Insider Flows

Identify transfers between the platform and affiliated entities, officers, and family; transfers that coincide with customer deposits; loans without documentation or collateral; and spending on political donations, real estate, and venture investments. Use graph analysis to map clusters of wallets linked by shared funding or signing patterns.

```mermaid
flowchart LR
    C["Customer deposits"] --> E["Exchange-controlled accounts"]
    E --> A["Affiliated trading firm"]
    A --> I["Illiquid investments, token holdings, insider spending"]
    A -.->|"collateral valued at inflated token price"| K["Platform balance sheet"]
    K --> W["Customer withdrawals"]
    I -.->|"losses"| X["Shortfall"]
```

#### Step 5: Trace Outflows

Trace outbound transfers from attributed wallets to identify:

- Withdrawals to insiders and affiliates.
- Large last-minute withdrawals (preference and fraudulent-transfer candidates).
- Fund movements to other exchanges, OTC desks, and mixers.

Use block timestamps (UTC) and align them to the petition date and to the 90-day and one-year lookback windows used in avoidance analysis.

#### Step 6: Quantify and Report

Compute shortfall, recovery scenarios, and avoidance-action potential, with sensitivity analysis on valuation inputs.

### Proof of Reserves and Proof of Liabilities

A **proof of reserves (PoR)** shows that a firm controls wallets holding at least some amount of assets, typically by signing a message from each wallet address. A **proof of liabilities** shows the total amount owed to customers, typically through a **Merkle tree**, a hash tree in which each leaf commits to a customer's identifier and balance and each parent node commits to its children:

$$h_{parent} = H(h_{left} \parallel h_{right})$$

In a **sum Merkle tree**, each node also carries the sum of its children's balances, so the root commits to total liabilities and each customer can verify that their balance was included.

**Limitations that matter for forensic work**

- **Point-in-time:** Assets can be borrowed for the snapshot and returned afterward.
- **Encumbrance:** PoR generally does not show whether wallet assets are pledged, borrowed, or owed elsewhere.
- **Incomplete liabilities:** Omitting off-ledger liabilities (loans, derivatives) understates obligations. A negative-balance leaf can offset real balances if the tree does not enforce non-negative values.
- **Attestation is not audit:** Agreed-upon-procedures or attestation reports do not provide the assurance of a full audit.

**Meaningful reserve evidence** combines (a) cryptographic proof of wallet control, (b) a complete liabilities proof, (c) evidence of no encumbrance, and (d) repetition at unannounced dates.

### Quantification: Shortfall, Claims Valuation, and Recovery

#### Worked Example (Hypothetical)

An exchange owes customers 1,000 (USD millions at the petition date). Management's books show:

| Asset class | Book value | Realization rate | Realizable |
| --- | --- | --- | --- |
| Liquid (cold, hot, fiat) | 390 | 100% | 390 |
| Affiliate receivables | 400 | 20% | 80 |
| Native token holdings | 600 | 10% | 60 |
| Illiquid investments | 200 | 40% | 80 |
| **Total** | **1,590** |  | **610** |

Reported equity looks like 590, but realizable assets are 610 against 1,000 of liabilities. Reserve measures: $\rho_{liquid} = 390/1000 = 0.39$ and $\rho_{realizable} = 610/1000 = 0.61$.

Further assumptions: net preference-action recoveries of 75, insider recoveries of 40, and administrative costs of 60.

```python
def recovery(assets, liabilities, admin_costs, clawbacks):
    """assets: dict name -> (book_value, realization_rate)."""
    realizable = sum(v * r for v, r in assets.values())
    pool = realizable + sum(clawbacks.values()) - admin_costs
    return realizable, pool, pool / liabilities

assets = {
    "Liquid (cold, hot, fiat)": (390, 1.00),
    "Affiliate receivables":   (400, 0.20),
    "Native token holdings":   (600, 0.10),
    "Illiquid investments":    (200, 0.40),
}
clawbacks = {"Preference actions (net)": 75, "Insider recoveries": 40}

realizable, pool, rate = recovery(assets, 1000, 60, clawbacks)
print(f"Realizable assets: {realizable:.0f}")
print(f"Distributable pool: {pool:.0f}")
print(f"Recovery rate: {rate:.1%}")
```

**Output**

```text
Realizable assets: 610
Distributable pool: 665
Recovery rate: 66.5%
```

#### Claims Valuation and "Dollarization"

In U.S. bankruptcy, claims are generally determined as of the petition date (11 U.S.C. § 502(b)), so a customer's crypto claim is converted to U.S. dollars at petition-date prices. If prices later rise, creditors may receive 100% or more of dollar claims yet far fewer units than they held.

For a claim of quantity $Q$ units, petition-date price $P_{petition}$, recovery rate $r$ (as a fraction of the dollar claim), and distribution-date price $P_{dist}$:

$$R_{units} = \frac{r \cdot Q \cdot P_{petition}}{P_{dist}}$$

**Example:** $Q = 100$ units, $P_{petition} = 16{,}000$, $P_{dist} = 60{,}000$, $r = 1.20$:

$$R_{units} = \frac{1.20 \times 100 \times 16{,}000}{60{,}000} = 32 \text{ units}$$

The creditor receives 120% of the dollar claim but 32% of the units, which is why recovery headlines can mislead without stating the valuation basis.

By contrast, **in-kind repayment** (as in the Mt. Gox rehabilitation plan) returns assets rather than petition-date dollar equivalents, which changes both creditor outcomes and market-supply effects.

### Early-Warning Indicators

| Indicator | Why it matters | Data source |
| --- | --- | --- |
| Delays or "maintenance" around withdrawals | Liquidity strain | Customer reports, status pages |
| Yields not explained by identifiable income | Funding from new deposits or high-risk strategies | Product terms, loan-book disclosures |
| Balance sheet dominated by native token | Reflexive solvency | Financial statements, PoR |
| Large related-party exposures | Concentration and diversion risk | Disclosures, on-chain links |
| Unusual cold-to-hot wallet movements | Preparing for withdrawals or concealing shortfall | On-chain monitoring |
| Evasive or absent audit | Governance weakness | Public statements |
| Sudden exchange net outflows | Run dynamics | On-chain flows |

An illustrative detection function for net-outflow anomalies across attributed exchange wallets:

```python
import pandas as pd

def run_signal(df, window_hours=168, z_thresh=3.0):
    """df: hourly rows with columns ['ts', 'inflow_usd', 'outflow_usd'].
    Flags hours where net outflow is unusually high versus a rolling baseline."""
    df = df.sort_values("ts").copy()
    df["net_outflow"] = df["outflow_usd"] - df["inflow_usd"]
    roll = df["net_outflow"].rolling(window_hours, min_periods=24)
    df["z"] = (df["net_outflow"] - roll.mean()) / roll.std()
    df["alert"] = df["z"] > z_thresh
    return df[["ts", "net_outflow", "z", "alert"]]
```

This depends on attribution coverage. Off-chain withdrawals, internal transfers, and mislabeled addresses affect sensitivity, and the threshold is a tuning choice [Inference].

### Avoidance Actions and Asset Recovery

In U.S. bankruptcy, the estate may recover value transferred before filing:

- **Preferences (§ 547):** transfers on account of an existing debt within 90 days before filing (one year for insiders) that let the recipient receive more than they would in liquidation. Defenses include the ordinary-course and new-value defenses.
- **Fraudulent transfers (§ 548, § 544(b)):** transfers made with actual intent to hinder creditors, or for less than reasonably equivalent value while insolvent, within two years (longer under applicable state law). Recovery from transferees is under § 550.
- **Safe-harbor arguments (§ 546(e)):** defendants may assert settlement-payment or similar protections, and application to crypto transactions is litigated.

Forensic inputs include insolvency date analysis, transfer-by-transfer timestamps, and counterparty tracing. A reported example of outcomes: Bybit settled its FTX case by paying $228 million in October 2024. Results of avoidance litigation vary and depend on facts and jurisdiction. [Wikipedia](https://en.wikipedia.org/wiki/Bybit)

### Case Studies

#### Mt. Gox (Japan, 2014)

- Mt. Gox once handled as much as 70% of global Bitcoin trading before collapsing in 2014 after losing an estimated 850,000 BTC. About 200,000 BTC were later recovered, leaving 650,000 BTC missing. [brainsum](https://san-1510.aid.brainsum.com/news/top-news/mt-gox-payout-delay-extends-cryptos-longest-wait)[Cointelegraph](https://cointelegraph.com/news/mt-gox-pushes-repayments-to-2026-as-decade-long-saga-drags-on)
- The trustee's plan involved repaying creditors from recovered assets of about 142,000 BTC, 143,000 BCH, and 69 billion yen. [coinmarketcap](https://coinmarketcap.com/academy/article/mt-gox-extends-creditor-repayment-deadline-to-2026)
- **Current status:** The Tokyo District Court approved moving the base, early lump-sum, and intermediate repayment deadline from October 31, 2026 to October 31, 2027, the sixth extension since 2023. Wallets attributed to Mt. Gox held about 34,400 BTC (roughly $2.8 billion) at the time of reporting, and the trustee cited incomplete creditor procedures and payment-processing issues. [Cointelegraph](https://cointelegraph.com/news/mt-gox-creditor-repayment-deadline-extended-2027?rand=50490)[Cointelegraph](https://cointelegraph.com/news/mt-gox-creditor-repayment-deadline-extended-2027)
- U.S. prosecutors charged Alexey Bilyuchenko and Aleksandr Verner in June 2024 in connection with the hack. [blockworks](https://www.blockworks.co/news/mt-gox-repayment-deadline-postponed-hacks-bitcoins)

**Forensic significance:** a decade-long case showing long-tail estate administration, in-kind repayment, and the interaction between held assets and market supply.

#### QuadrigaCX (Canada, 2019)

The CEO's death left the platform unable to produce customer assets, and creditor-protection proceedings followed. Court-appointed monitor reviews and a securities regulator report described large shortfalls and the use of customer funds in trading and for personal purposes; reports cited roughly C$215 million owed to about 76,000 users. [Inference: specific figures vary across sources and reports.]

**Forensic significance:** key-person risk, empty or inaccessible wallets, and the difficulty of verifying custody without independent controls.

#### Contagion Chain of 2022 (Terra, Three Arrows Capital, Voyager, Celsius, BlockFi)

The collapse of the Terra algorithmic stablecoin in May 2022 led to the insolvency of Three Arrows Capital, a fund that had borrowed heavily from lenders. Voyager, which had made a large loan to the fund, and Celsius, which paused withdrawals in June 2022, filed for Chapter 11 in July 2022. BlockFi followed in November 2022 after the FTX failure.

- **Celsius:** Prosecutors said Mashinsky misled customers about the platform's security and inflated the value of the CEL token. He was sentenced to 12 years in federal prison, ordered to forfeit more than $48 million, and fined $50,000. Celsius creditors have received more than $3.4 billion through bankruptcy proceedings. [founder of the celsius network crypto platform alex mashynskyi was sentenced to 12 years in prison +2](https://itc.ua/en/news/founder-of-the-celsius-network-crypto-platform-alex-mashynskyi-was-sentenced-to-12-years-in-prison)

**Forensic significance:** counterparty concentration, token support, and the property-of-estate ruling for Earn accounts.

#### FTX and Alameda Research (2022)

FTX halted withdrawals in November 2022 after a run triggered by concerns about the balance sheet, including the reliance on its FTT token as collateral, and filed for Chapter 11 in Delaware. Investigation found that customer funds had been transferred to the affiliated trading firm Alameda and used for investments, loans, and spending.

- **Criminal outcome:** The Second Circuit affirmed Bankman-Fried's seven-count conviction, 25-year sentence, and roughly $11 billion forfeiture order on June 12, 2026. The court rejected his argument that customers could eventually have been repaid if Alameda's investments had kept appreciating. The appellate mandate followed in August 2026. [U.S. Appeals Court Upholds SBF's Fraud Conviction, Rejects Repayment Argument +2](https://www.kucoin.com/news/flash/u-s-appeals-court-upholds-sbf-s-fraud-conviction-rejects-repayment-argument)
- **Distributions:** The FTX Recovery Trust made a fourth distribution of approximately $2.2 billion on March 31, 2026. A fifth distribution of roughly $900 million was scheduled for July 31, 2026, taking Dotcom and U.S. customer classes to 105% cumulative recovery, general unsecured and digital asset loan classes to 103%, and convenience claims to 120%. The estate had recovered over $14 billion, enough to repay base claims plus 9% annual interest. [ftx recovery trust to distribute 22 billion to creditors in fourth payout on march 31 2026 03 18 2026 +2](https://www.roic.ai/news/ftx-recovery-trust-to-distribute-22-billion-to-creditors-in-fourth-payout-on-march-31-2026-03-18-2026)
- **Valuation dispute:** Creditors argue they remain undercompensated because distributions use 2022 crypto valuations rather than current prices. [circlo](https://circlo.io/?p=90656)

**Forensic significance:** commingling at scale, related-party credit privileges, reflexive token collateral, and the contrast between dollar-claim recovery and unit-based recovery.

#### Cryptopia (New Zealand, 2019)

A hack of the exchange led to liquidation, and the court's trust analysis for account holders (see the property section) set a notable precedent.

#### 2026 Closures and Stress Events

Treat the following as **secondary-source reporting** that should be verified against primary notices and filings before reliance. [Unverified]

- AscendEX reportedly ceased operations on July 1, 2026 after losing its MiCA authorisation, and BitMEX announced an orderly phased wind-down on July 23. [financefeeds](https://financefeeds.com/could-a-top-crypto-exchange-collapse/)
- BitMart was reported to have discovered a balance-sheet hole in April, restricted large withdrawals while funding smaller ones from new deposits, and later announced a shutdown. If accurate, that pattern (paying earlier withdrawals from later deposits) is a classic forensic indicator. [financefeeds](https://financefeeds.com/could-a-top-crypto-exchange-collapse/)
- The Dutch exchange Knaken reportedly filed for bankruptcy in mid-July 2026 with a client-fund shortfall of roughly €7 million. [tangem](https://tangem.com/en/learning-hub/post/crypto-exchanges-shut-down-2026/)
- **Binance security incident (October 29, 2026), a stress event rather than a collapse:** Binance reported a $6.3 billion theft, said it had suspended deposits and withdrawals, and said about $3 billion had been frozen. Binance attributed the breach to a compromised laptop that gave an attacker access to a service container used to submit unauthorized withdrawals. Circle and Tether froze stablecoins associated with the incident. Binance said it would cover all losses and resumed withdrawals on November 1. The attribution to a North Korea-linked group has been reported by secondary sources and denied by North Korean officials. [Unverified] [Binance targeted in $6.3 billion crypto heist, the largest ever +3](https://www.nbcnews.com/business/markets/binance-hack-tether-circle-stablecoins-rcna606445)

**Forensic significance:** the event shows that stablecoin issuer freezes can immobilize a large share of stolen assets, while non-freezable assets such as bitcoin remain exposed, and that a well-capitalized platform can absorb a loss that would be fatal to a weaker one.

### Legal and Regulatory Landscape

Details vary by jurisdiction and change over time.

- **United States:** Chapter 11 and Chapter 7 under the Bankruptcy Code; Chapter 15 for foreign proceedings; SEC and CFTC enforcement; wire fraud and securities and commodities fraud prosecutions; state regulators (e.g., New York).
- **Japan:** Civil Rehabilitation Act (Mt. Gox).
- **Canada:** Companies' Creditors Arrangement Act (QuadrigaCX).
- **New Zealand:** Companies Act liquidation (Cryptopia).
- **European Union:** MiCA authorization for crypto-asset service providers, including safeguarding of client assets and rules on segregation. Secondary reports tie the end of MiCA's transitional period on July 1, 2026 to the AscendEX closure.
- **Standards and guidance:** FATF Recommendations on virtual asset service providers; accounting guidance noted above.

### Reporting and Expert-Witness Considerations

A defensible forensic report on a collapse should:

1. State scope, dates, and the legal question being addressed (solvency, tracing, avoidance, damages).
2. Document data sources, acquisition methods, hashes, and tool versions.
3. Show the balance-sheet reconstruction at each date, with the evidence behind each asset and liability.
4. State valuation methods, price sources, time zones, and realization-rate assumptions, with a sensitivity table.
5. Separate verified facts from inference, particularly for address attribution and intent.
6. Present reproducible tracing exhibits (transaction schedules with TXIDs, flow-of-funds charts).
7. Disclose limitations: missing records, off-chain activity, contested legal characterization.

### Challenges and Limitations

- **Missing or manipulated books:** reconstructing from raw sources is slow and may be incomplete.
- **Attribution gaps:** unlabeled wallets and off-chain transfers limit tracing.
- **Valuation volatility:** asset prices move between collapse and distribution, so the choice of valuation date can swing outcomes by multiples.
- **Illiquid or thin-market assets:** native tokens and venture positions may not be realizable at book value.
- **Cross-border proceedings:** differing property, insolvency, and evidence rules complicate recovery.
- **Time and cost:** estates may run for many years, and administrative costs reduce recoveries.
- **Statistics:** estimates of losses and recoveries differ by source and date, so cite the source and date for each figure.

**Key Points**

- Exchange and lender failures usually result from a combination of asset-liability mismatch, related-party diversion, reflexive collateral, and loss of confidence.
- Customer balances are internal ledger entries, so reconstruction requires reconciling the ledger, on-chain wallets, and bank records at specific dates.
- Customer property rights depend on contract terms and jurisdiction, and outcomes ranged from unsecured creditor status (Mt. Gox, Celsius) to trust-based proprietary claims (Cryptopia).
- Reserve measures should distinguish liquid, realizable, and book values, and proof of reserves is only meaningful when paired with a complete liabilities proof and evidence of non-encumbrance.
- Petition-date dollarization can produce recoveries above 100% of dollar claims while returning a small share of original units.
- Avoidance actions against pre-filing withdrawals and insider transfers are a major recovery source but are contested and fact-dependent.
- Appellate affirmation of the FTX convictions confirms that the potential for eventual repayment does not negate fraud.
- Recent 2026 closures and the Binance incident show ongoing custody and liquidity risk, and secondary-source claims should be verified.

**Conclusion**

Exchange and lender collapses combine fraud examination, insolvency accounting, and blockchain forensics. The core analytical work is rebuilding what customers were owed, what the firm actually held, and where the difference went, then expressing that gap with transparent assumptions about valuation and recoverability. The long tail of estates such as Mt. Gox and the active distribution programs at FTX and Celsius show that outcomes depend as much on legal characterization and claim valuation as on asset tracing. Forensic practitioners should document sources, test heuristics, and present uncertainty clearly.

**Related Topics**

- Proof-of-reserves protocols and Merkle-tree implementations
- Custody models, segregation, and bankruptcy remoteness
- Avoidance actions and clawback litigation in crypto estates
- Stablecoin issuer freezes and the limits of on-chain recovery
- DeFi protocol failures versus centralized-platform failures
- Native-token reflexivity and collateral valuation
- Related-party transaction analysis and consolidation
- Claims valuation: petition-date versus in-kind approaches
- Cross-border insolvency (Chapter 15, CCAA, civil rehabilitation)
- MiCA safeguarding requirements and national regimes
- Expert-witness practice for blockchain-based damages
- Hot-wallet security and key-management controls