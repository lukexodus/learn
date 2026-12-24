## Front Running, Churning, and Rogue Trading


### Overview

Front running, churning, and rogue trading are three distinct securities and investment fraud schemes. Each exploits a failure of agency, supervision, or internal control within a financial intermediary.

| Dimension | Front Running | Churning | Rogue Trading |
| --- | --- | --- | --- |
| Core abuse | Trading ahead of a known pending client order | Excessive trading to generate commissions | Unauthorized trading, usually concealed |
| Primary victim | Client | Client | Employer (and its shareholders, counterparties, and sometimes the financial system) |
| Perpetrator | Broker, trader, analyst, or other insider | Registered representative or adviser with control over the account | Trader, often with access to back-office functions |
| Typical motive | Personal profit from information advantage | Commission or fee income | Bonus, career preservation, loss concealment |
| Core legal theory | Breach of duty, misappropriation, Rule 10b-5 | Rule 10b-5 (scienter), Reg BI, suitability | Fraud, false accounting, internal control failures |
| Key forensic evidence | Timestamps, employee-account matching | Turnover, cost-to-equity, account control | Fictitious trades, reconciliation breaks, funding anomalies |

### Foundational Concepts

- **Rule 10b-5 and scienter.** Rule 10b-5 under the Securities Exchange Act of 1934 prohibits fraud, misstatements, and deceptive practices in connection with the purchase or sale of securities. Private and many enforcement claims require *scienter*, meaning intent to deceive, manipulate, or defraud, or reckless disregard for the truth.
- **Fiduciary and agency duty.** A broker or adviser who takes customer orders or manages customer assets owes duties of loyalty, care, and best execution. Using client order information for personal gain breaches the duty of loyalty.
- **Misappropriation theory.** Under *United States v. O'Hagan* (1997), trading on confidential information in breach of a duty owed to the *source* of the information is securities fraud. Client order flow can qualify as such information.
- **Fraud triangle (Cressey).** Occupational fraud requires pressure (motive), opportunity (control weakness), and rationalization. All three schemes map onto this model.
- **Front, middle, and back office.** The front office originates and executes trades. The middle office handles risk and P&L control. The back office handles confirmation, settlement, and reconciliation. Rogue trading typically exploits a breakdown in the independence of these functions.

---

### Front Running

#### Definition and Mechanics

Front running occurs when a person who has advance knowledge of a pending transaction that is likely to move the market trades for their own benefit (or for a favored party) before that transaction is executed. The classic setting is a broker or trader holding a large client order.

The scheme has three components:

1. **Informational advantage.** Knowledge of an imminent, price-moving order.
2. **Preemptive trade.** A proprietary, personal, nominee, or related-party trade in the same direction in the same or a related instrument.
3. **Price-impact capture.** The client order moves the price, and the front runner exits at a gain, often within minutes or hours.

```mermaid
sequenceDiagram
    participant C as Client
    participant B as Broker Trader
    participant N as Nominee Account
    participant M as Market
    C->>B: Large buy order, 500,000 shares
    B->>N: Tips or trades through nominee
    N->>M: Buys 20,000 shares first
    B->>M: Executes client order, price rises
    N->>M: Sells 20,000 shares at higher price
    M-->>N: Profit captured
    M-->>C: Client receives worse average price
```

#### Variants

| Variant | Description |
| --- | --- |
| Block front running | Trading ahead of a large institutional block order |
| Proprietary-desk front running | A firm's own desk trades ahead of its customers' orders |
| Analyst or research front running | Trading ahead of publication of a rating change or research report |
| Scalping | Buying before recommending a security to clients, then selling into the price rise |
| Related-instrument front running | Using options, futures, or ETFs correlated with the client's security |
| FX order front running | Trading ahead of a large currency order, including fixing-related orders |
| Crypto and MEV | Block builders, validators, or bots reordering or inserting transactions ahead of pending ones (for example, sandwich attacks) |
| Insider-of-venue front running | Exchange or platform employees exploiting non-public order or listing information |

In some contexts, order-anticipation strategies are lawful (for example, a trader inferring flow from public market data), so the legal boundary depends on whether the information was confidential and obtained in breach of a duty.

#### Legal and Regulatory Framework

- **FINRA Rule 5270 (Front Running of Block Transactions).** Prohibits a member, or persons associated with it, from trading ahead of customer block orders (generally at least 10,000 shares or $200,000 in value) while holding material non-public information about the order. It also covers related financial instruments.
- **FINRA Rule 5320 (Prohibition Against Trading Ahead of Customer Orders).** Restricts a member that accepts a customer order from trading for its own account at a price that would satisfy the customer order, unless the customer receives the benefit.
- **Rule 10b-5 and the misappropriation theory.** Applies where confidential order information is misused.
- **Commodity Exchange Act.** Section 4b and exchange rules prohibit trading ahead of customer orders in futures and options.
- **Federal criminal statutes.** Securities fraud (15 U.S.C. §78ff, up to 20 years) and 18 U.S.C. §1348 (up to 25 years), plus wire fraud (18 U.S.C. §1343).
- **EU and UK.** The EU Market Abuse Regulation (Regulation (EU) No 596/2014) treats trading on the basis of information about pending client orders as insider dealing. The UK has equivalent provisions in its onshored MAR, the FCA Handbook order-handling rules, the Criminal Justice Act 1993, and the Fraud Act 2006. Applicable provisions and thresholds vary by jurisdiction and have changed over time.

#### Worked Example: Profit and Client Harm

**Example**

A broker receives a market buy order for 500,000 shares of XYZ. XYZ trades at $40.00. The broker's spouse's account buys 20,000 shares at an average of $40.02 immediately before the client order. The client order executes at an average price of $40.35. The spouse's account then sells at an average of $40.30. The estimated counterfactual execution price (for example, interval VWAP or arrival-price-based benchmark) without the front-running activity is $40.20.

Illustrative profit calculation (before costs):

$$\pi = (P_{exit} - P_{entry}) \times Q = (40.30 - 40.02) \times 20{,}000$$

**Output**

| Item | Value |
| --- | --- |
| Front runner's gross profit | $5,600 |
| Client's excess execution cost | ($40.35 − $40.20) × 500,000 = $75,000 |
| Implementation shortfall vs. arrival price ($40.00) | $\frac{40.35-40.00}{40.00}\times 10^4 \approx 87.5$ bps |

Implementation shortfall for a buy order is computed as:

$$IS = \frac{P_{exec} - P_{arrival}}{P_{arrival}} \times 10^4 \text{ (bps)}$$

The client's loss may far exceed the front runner's profit, because the loss includes the market impact of the order and not just the front runner's own trades. The attribution of impact to front running versus normal market impact is a contested estimation issue that expert witnesses typically address.

#### Forensic Detection

**Data sources:**

- Order management system (OMS) and execution management system (EMS) logs, including order receipt, access, amendment, and routing timestamps
- Employee personal account statements and duplicate confirmations (brokerage, retirement, family, nominee)
- Personal account dealing (PAD) pre-clearance logs
- Electronic communications (email, chat, messaging apps) and recorded voice lines
- Building access, device, and VPN logs
- Market data (tick data, NBBO, consolidated audit trail records)

**Screening query (PostgreSQL-flavored illustration; syntax and functions vary by database):**

```sql
SELECT o.order_id,
       a.employee_id,
       e.account_id,
       e.symbol,
       e.side,
       e.qty AS employee_qty,
       o.qty AS client_qty,
       e.trade_ts,
       o.received_ts,
       EXTRACT(EPOCH FROM (o.received_ts - e.trade_ts)) AS seconds_ahead
FROM client_orders o
JOIN order_access_log a
  ON a.order_id = o.order_id
JOIN employee_trades e
  ON e.employee_id = a.employee_id
 AND e.symbol = o.symbol
 AND e.side = o.side
 AND e.trade_ts >= o.received_ts - INTERVAL '30 minutes'
 AND e.trade_ts <  o.received_ts
WHERE o.qty >= 10000 OR o.notional >= 200000
ORDER BY seconds_ahead;
```

Extend the join to related accounts (family members, shared addresses, shared bank accounts, common IP addresses) and related instruments (options, correlated ETFs, futures).

**Statistical test for pattern significance:**

For an employee whose account traded the same symbol and side shortly before $n$ large client orders in $k$ cases, estimate a baseline probability $p_0$ that an unrelated trade would coincide by chance (using the employee's general trading frequency, symbol universe, and time windows). The probability of observing $k$ or more matches by chance is:

$$P(X \ge k) = \sum_{i=k}^{n} \binom{n}{i} p_0^{\,i} (1-p_0)^{n-i}$$

A very small p-value supports (but does not prove) non-random behavior. The result is sensitive to the baseline assumptions and should be combined with documentary and testimonial evidence.

**Red flags:**

- Repeated profitable personal trades immediately preceding large client orders
- Use of accounts held by relatives, friends, or offshore entities
- Short holding periods with exits shortly after the client order prints
- Access to order details by employees who have no business reason
- Use of off-channel communications
- Unusually consistent profit on personal accounts

#### Cases and Illustrations

- **HSBC FX front running (2016).** A senior HSBC foreign-exchange trader was convicted in a U.S. federal court of front-running a very large sterling order tied to a client's corporate transaction. [Unverified] Subsequent appellate and post-trial history should be confirmed from primary court records before relying on it.
- **OpenSea NFT case (2022 charges).** A former product manager was prosecuted for allegedly trading digital collectibles ahead of featured listings using confidential information. The case is a notable test of wire-fraud theories for digital-asset front running. [Unverified] The current status of the conviction on appeal should be verified.
- **MEV and sandwich attacks.** In decentralized finance, transaction ordering power can be used to insert trades before and after a pending trade. The legal characterization varies by jurisdiction and is still developing. [Speculation] Future enforcement may extend traditional front-running doctrines to some of these practices.

#### Controls

- Information barriers and restricted access to block order details
- Order handling rules requiring time-priority and best execution
- Personal account dealing policies with pre-clearance, holding periods, and duplicate statements
- Surveillance of employee and related-party accounts matched to order access logs
- Communications surveillance, including lexicon and behavioral analytics
- Mandatory attestation, training, and whistleblower channels

**Key Points**

- Front running is a breach of duty to the client, enabled by confidential order information.
- Timestamps, access logs, and account-linkage analysis are the core forensic evidence.
- Client damages are measured by execution quality versus a counterfactual benchmark.

---

### Churning

#### Definition and Elements

Churning (also called *excessive trading*) is trading in a customer's account that is excessive in light of the customer's investment objectives, financial situation, and needs, undertaken primarily to generate commissions or fees for the broker rather than to benefit the customer.

Traditional elements in a Rule 10b-5 churning claim (reflected in cases such as *Mihara v. Dean Witter & Co.* (9th Cir. 1980), *Armstrong v. McAlpin* (2d Cir. 1980), and *Costello v. Oppenheimer & Co.* (7th Cir. 1983)):

1. **Control.** The broker exercised actual or de facto control over the account (formal discretion, or a customer who habitually defers to the broker's recommendations).
2. **Excessive trading.** The level of trading was excessive in light of the account's objectives.
3. **Scienter.** The broker acted with intent to defraud or with reckless disregard of the customer's interests.

Regulatory standards are less demanding than private fraud claims:

- **Regulation Best Interest (Reg BI).** For recommendations to retail customers (compliance date June 30, 2020), the Care Obligation requires a reasonable basis to believe that a series of recommended transactions is not excessive in light of the customer's investment profile.
- **FINRA Rule 2111 (Suitability).** Includes quantitative suitability, which addresses excessive trading in a series of recommended transactions. The rule was amended effective June 30, 2020, removing the control element from quantitative suitability. Reg BI governs retail recommendations that fall in its scope.
- **FINRA Rules 2010 and 2020.** Require just and equitable principles of trade and prohibit manipulative or deceptive devices.

#### Quantitative Indicators

**Turnover rate** measures how many times the account's average equity was reinvested annually:

$$T = \frac{\text{Total annual purchases}}{\text{Average account equity}}$$

**Cost-to-equity ratio** (also called the *break-even* or *commission-to-equity* ratio) measures the annualized return needed just to cover costs:

$$CE = \frac{\text{Commissions} + \text{Fees} + \text{Margin interest}}{\text{Average account equity}}$$

If the evaluation period is shorter than a year, annualize both measures by multiplying by $\frac{12}{m}$ where $m$ is the number of months in the period.

| Indicator | Commonly cited heuristic |
| --- | --- |
| Turnover below 2 | Generally not excessive |
| Turnover of 4 | May suggest excessive trading, depending on objectives |
| Turnover of 6 or more | Often treated as presumptively excessive |
| Cost-to-equity above 20% | Often treated as a strong indicator |

These thresholds are heuristics from case law and arbitration practice, not bright-line rules. Tribunals weigh them against the customer's stated objectives (for example, an active trader may have a higher acceptable turnover), the quality of recommendations, and whether the strategy was disclosed and understood.

#### Worked Example with Code

**Example**

A customer with a speculative-income profile has a margin account with an average equity of $200,000. Over 12 months, the representative's trades produce $1,400,000 in purchases, $36,000 in commissions, and $6,000 in margin interest. Gross trading gains before costs are $10,000.

```python
purchases = [120000, 100000, 130000, 110000, 140000, 90000,
             150000, 110000, 120000, 100000, 130000, 100000]
commissions = [3000, 2600, 3300, 2800, 3500, 2200,
               3700, 2800, 3000, 2500, 3300, 3300]
margin_interest = [500] * 12
equity = [205000, 203000, 200000, 198000, 202000, 199000,
          197000, 201000, 200000, 199000, 198000, 198000]
gross_trading_gain = 10000
benchmark_return = 0.08  # illustrative well-managed account return

avg_equity = sum(equity) / len(equity)
turnover = sum(purchases) / avg_equity
total_costs = sum(commissions) + sum(margin_interest)
cost_equity = total_costs / avg_equity
net_pnl = gross_trading_gain - total_costs
benchmark_gain = benchmark_return * avg_equity

print(f"Average equity:        ${avg_equity:,.0f}")
print(f"Turnover ratio:        {turnover:.1f}")
print(f"Total costs:           ${total_costs:,.0f}")
print(f"Cost-to-equity ratio:  {cost_equity:.1%}")
print(f"Net P&L after costs:   ${net_pnl:,.0f}")
print(f"Shortfall vs benchmark: ${benchmark_gain - net_pnl:,.0f}")
if turnover >= 6:
    print("Flag: turnover at or above 6 (presumptive indicator)")
if cost_equity >= 0.20:
    print("Flag: cost-to-equity at or above 20% (strong indicator)")
```

**Output**

```text
Average equity:        $200,000
Turnover ratio:        7.0
Total costs:           $42,000
Cost-to-equity ratio:  21.0%
Net P&L after costs:   $-32,000
Shortfall vs benchmark: $48,000
Flag: turnover at or above 6 (presumptive indicator)
Flag: cost-to-equity at or above 20% (strong indicator)
```

The account must earn a 21% gross return annually just to break even, which is implausible for the strategy described. Combined with evidence of control and scienter, these indicators support a churning claim.

#### Damages Measures

| Measure | Description |
| --- | --- |
| Out-of-pocket / commissions | Commissions, fees, and interest paid as a result of the excessive trading |
| Net out-of-pocket losses | Actual net losses in the account attributable to the churning |
| Well-managed account | Difference between actual performance and the performance of a reasonably managed account or benchmark |
| Disgorgement and penalties | Regulatory remedies against the representative and firm |

Which measure applies depends on the forum, jurisdiction, and facts, and tribunals often differ.

#### Related Abuses

- **Reverse churning.** Moving a customer to a fee-based (asset-based) account where little trading occurs, so the customer pays recurring fees without commensurate services.
- **Switching.** Recommending the sale of one product (for example, a mutual fund or variable annuity) and purchase of another to earn new commissions or sales charges, often incurring surrender charges.
- **In-and-out trading.** Short-term round trips that generate commissions without a coherent strategy.
- **Twisting.** The insurance analog, where policies are replaced to generate new commissions.

#### Forensic Procedure

1. Obtain account opening documents, investment objectives, risk tolerance, and suitability or Reg BI documentation.
2. Obtain complete monthly statements, trade blotters, confirmations, and commission schedules.
3. Determine control: discretionary authority, trade authorization patterns, customer sophistication, and communications.
4. Compute turnover, cost-to-equity, holding periods, in-and-out trade counts, and margin utilization.
5. Evaluate each trade's economic rationale against the account objectives.
6. Evaluate scienter evidence: compensation incentives, sales scripts, internal emails, and prior complaints.
7. Quantify damages under applicable measures.

**Red flags:**

- High commissions relative to account size, especially on small accounts
- Trading concentrated in high-commission products
- Customer complaints, unauthorized-trade disputes, or elderly or unsophisticated customers
- Representatives with a history of customer complaints or disclosures
- Sudden changes in trading velocity after incentive or contest announcements

**Controls:**

- Automated exception reports for turnover and cost-to-equity thresholds
- Heightened supervision of discretionary accounts and representatives with a complaint history
- Review of sales contests and compensation incentives for conflicts
- Customer outreach and confirmation of trading understanding

**Key Points**

- Churning requires evaluating control, excessiveness, and intent, though regulatory standards (Reg BI, FINRA Rule 2111) do not necessarily require proving scienter.
- Turnover and cost-to-equity are screening metrics, not conclusive proof.
- Damages methodology can drive the economic outcome of a dispute.

---

### Rogue Trading

#### Definition

Rogue trading is unauthorized trading by an employee that exceeds mandates, limits, or authority, typically accompanied by concealment of positions or losses through falsified records. It is distinct from legitimate trading losses, from authorized-but-poor risk management, and from supervisory failures where positions were visible and tolerated. [Inference] Some prominent "rogue" episodes in the public record involve a mix of individual wrongdoing and institutional failure, and attribution is often contested.

#### Typical Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-labelledby="rt-title">
<title id="rt-title">Rogue Trading Concealment Cycle (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Rogue Trading Concealment Cycle (svg_diagram)</text>
<rect x="15" y="70" width="125" height="70" rx="8" fill="#eef3fb" stroke="#333333" />
<text x="77" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1. Unauthorized</text>
<text x="77" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">position taken</text>
<rect x="160" y="70" width="125" height="70" rx="8" fill="#fdeeee" stroke="#333333" />
<text x="222" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2. Loss emerges</text>
<text x="222" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(pressure)</text>
<rect x="305" y="70" width="140" height="70" rx="8" fill="#fff7e0" stroke="#333333" />
<text x="375" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">3. Concealment</text>
<text x="375" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fictitious hedges,</text>
<text x="375" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">hidden accounts</text>
<rect x="465" y="70" width="140" height="70" rx="8" fill="#fdeeee" stroke="#333333" />
<text x="535" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4. Escalation</text>
<text x="535" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">larger bets to</text>
<text x="535" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">recover losses</text>
<rect x="625" y="70" width="120" height="70" rx="8" fill="#eef3fb" stroke="#333333" />
<text x="685" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">5. Discovery</text>
<text x="685" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">or collapse</text>
<line x1="140" y1="105" x2="158" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="285" y1="105" x2="303" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="445" y1="105" x2="463" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="605" y1="105" x2="623" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M535,140 L535,200 L222,200 L222,142" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="378" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loop: larger positions produce larger losses and more concealment</text>
</svg>

#### Concealment Techniques

| Technique | Description |
| --- | --- |
| Fictitious offsetting trades | Booking bogus hedge trades so net exposure appears small |
| Trades that cancel before confirmation | Booking trades with internal or unconfirmed counterparties that are cancelled or rolled before confirmations are chased |
| Forward-dated or back-dated trades | Manipulating value dates to delay settlement and cash-flow evidence |
| Hidden or error accounts | Routing losses to suspense, error, or unreported accounts |
| Misstated option parameters or valuations | Entering inflated option premiums or manipulated volatility inputs |
| Exploiting back-office knowledge | Using prior operations roles to anticipate and defeat controls |
| Falsified confirmations and reconciliations | Forged documents or manipulated reconciliation data |
| Manipulating limit and VaR reports | Concealing the true gross exposure from risk monitoring |

#### Landmark Cases

| Case | Year | Approximate loss | Key facts |
| --- | --- | --- | --- |
| Kidder Peabody (Joseph Jett) | 1994 | About $350m of fictitious profits | Exploited accounting for bond strip and reconstitution trades to book phantom gains |
| Barings Bank (Nick Leeson) | 1995 | About £827m | Held roles on both the trading and settlement side in Singapore and used error account 88888; the bank collapsed and was sold to ING |
| Daiwa Bank, New York (Toshihide Iguchi) | 1995 | About $1.1bn | Concealed bond trading losses over roughly 11 years; Daiwa was fined about $340m and expelled from U.S. operations |
| Sumitomo Corporation (Yasuo Hamanaka) | 1996 | About $2.6bn | Copper trading losses and market manipulation; sentenced to 8 years in Japan |
| Allfirst (John Rusnak) | 2002 | About $691m | Fictitious options used to appear to hedge foreign exchange positions; sentenced to 7.5 years |
| MF Global (Evan Dooley) | 2008 | About $141m | Unauthorized wheat futures positions in excess of limits |
| Société Générale (Jérôme Kerviel) | 2008 | About €4.9bn | Unauthorized positions with notional exposure reported at about €49.9bn; criminal conviction upheld, civil damages ultimately reduced substantially on later appeal |
| UBS (Kweku Adoboli) | 2011 | About $2.3bn | Delta One desk; fictitious hedges; sentenced to 7 years; UK regulator fined UBS £29.7m |

Figures are approximate and commonly reported in public sources; consult primary regulatory reports and court documents for precise values. The 2012 JPMorgan "London Whale" episode (losses exceeding $6bn) is often discussed alongside these cases but differs in character, since the positions were visible to management and the failures centered on risk governance and valuation.

#### Control Failures Common to the Cases

- Combined or poorly separated front- and back-office responsibilities
- Reliance on trader-provided information for reconciliation and confirmation
- Failure to investigate large unexplained funding requests (cash and margin drawn from the head office)
- Failure to challenge implausible, persistent, low-volatility profits
- Weak or non-existent confirmation of internal and exempt trades
- Inadequate mandatory leave and rotation policies
- Management reluctance to challenge profitable "star" traders
- Ignored red-flag reports from auditors, risk, and compliance

#### Detection Analytics

Screening dimensions:

- **Return profile.** Unusually smooth, high-Sharpe P&L is a classic warning sign.
- **Gross-to-net exposure.** Large gross notional relative to net exposure suggests offsetting positions that may be fictitious.
- **Cash versus P&L.** Reported profits not supported by cash flows, or unexplained funding demands.
- **Booking behavior.** High rates of cancellations, amendments, late bookings, or unconfirmed trades.
- **Counterparty patterns.** Internal or unusual counterparties; trades with unconfirmed or rarely contacted counterparties.
- **Behavioral indicators.** Refusal to take leave, control over reconciliations, resistance to oversight.

**Example** (illustrative screening code; thresholds are examples only and should be calibrated to the desk and product):

```python
import numpy as np
import pandas as pd

def screen_desks(df, sharpe_limit=3.0, gross_net_limit=10.0, cancel_limit=0.05):
    """df columns: desk, trader, date, pnl, gross_notional, net_notional,
    trades, cancelled_trades"""
    rows = []
    for (desk, trader), g in df.groupby(["desk", "trader"]):
        sharpe = np.sqrt(252) * g["pnl"].mean() / g["pnl"].std(ddof=1)
        gross_net = (g["gross_notional"] /
                     g["net_notional"].abs().clip(lower=1)).median()
        cancel_rate = g["cancelled_trades"].sum() / g["trades"].sum()
        flags = []
        if sharpe > sharpe_limit:
            flags.append("implausibly smooth P&L")
        if gross_net > gross_net_limit:
            flags.append("high gross-to-net exposure")
        if cancel_rate > cancel_limit:
            flags.append("elevated cancellation rate")
        rows.append({"desk": desk, "trader": trader, "sharpe": round(sharpe, 2),
                     "gross_net": round(gross_net, 1),
                     "cancel_rate": round(cancel_rate, 3), "flags": flags})
    return pd.DataFrame(rows)
```

Real-world behavior of such screens depends on data quality, product mix, and calibration, and false positives are common.

#### Accounting and Reporting Implications

**Example:** A trader takes an unauthorized long position of $100m notional. To disguise it, the trader books a fictitious short forward with an internal counterparty so reported net delta is approximately zero. If the market falls 5\%, the real unrecorded loss is about $5m, while the records show none.

**Illustrative entries for fictitious gain concealment:**

| Step | Journal entry | Effect |
| --- | --- | --- |
| Fictitious gain booked | Dr Receivable from counterparty (fictitious) $3,000,000 / Cr Trading revenue $3,000,000 | Inflates revenue, desk profit, and bonus basis |
| Discovery and reversal | Dr Trading losses $3,000,000 / Cr Receivable from counterparty $3,000,000 | Reverses the fictitious gain |
| Recognition of actual loss | Dr Trading losses (actual) / Cr Derivative liability or cash | Records the true economic loss |

Accounting and financial reporting considerations:

- **Fair value (ASC 820 / IFRS 13).** Positions must be measured using supportable inputs; manipulated valuations are misstatements.
- **Error correction (ASC 250 / IAS 8).** Material prior-period misstatements typically require restatement, and the issuer may need to determine that previously issued financial statements should no longer be relied upon (for U.S. issuers, disclosure on Form 8-K, Item 4.02).
- **Loss contingencies (ASC 450-20).** Litigation, regulatory fines, and counterparty claims may require accrual or disclosure.
- **Internal control over financial reporting.** SOX Sections 302 and 404 require management assessment and certification; unauthorized trading with concealment often indicates a material weakness. Exchange Act Section 13(b)(2)(B) requires issuers to maintain adequate internal accounting controls.
- **Regulatory capital and operational risk.** The Basel framework classifies unauthorized activity under the *Internal Fraud* operational risk event type.

#### Governance and Liability

- **Individual liability.** Criminal fraud, false accounting, and unauthorized use of computer systems, depending on jurisdiction.
- **Institutional liability.** Fines, restitution, business restrictions, and civil claims, as in the Daiwa and UBS matters.
- **Supervisory accountability.** In the UK, the Senior Managers and Certification Regime (SM&CR) assigns individual responsibility to senior managers for their areas. In the U.S., failure-to-supervise provisions (for example, Exchange Act Section 15(b)(4)(E)) and control-person liability (Section 20(a)) apply.

#### Forensic Investigation Workflow

1. **Preserve evidence.** Imaging of devices, preservation of trading, booking, and communication systems, and legal hold.
2. **Reconstruct true positions.** Use exchange, clearing, and counterparty statements (external sources, not the trader's records) to rebuild actual positions and P&L.
3. **Compare to books.** Identify discrepancies between actual and recorded positions, including fictitious trades, hidden accounts, and amended records.
4. **Trace cash and funding.** Map margin calls, collateral transfers, and internal funding requests to explain where cash went.
5. **Analyze concealment methods.** Identify how controls were bypassed, including credentials, approvals, and reconciliation breaks.
6. **Assess institutional control failures.** Review prior alerts, audit findings, and management responses.
7. **Quantify loss and restate.** Compute losses by period and support financial statement corrections.
8. **Report.** Maintain chain of custody, document methodology, and prepare for regulatory, criminal, and civil proceedings.

**Key Points**

- Rogue trading is defined by unauthorized activity plus concealment; the core forensic task is reconstructing true positions from external evidence.
- Control failure patterns recur: weak segregation of duties, unchallenged profits, and unexplained funding.
- Accounting consequences include restatement, ICFR weaknesses, and loss contingency analysis.

---

### Comparative Prevention and Control Framework

| Control area | Front running | Churning | Rogue trading |
| --- | --- | --- | --- |
| Segregation of duties | Information barriers; restricted order access | Independent supervision of discretionary accounts | Strict front, middle, and back office independence |
| Surveillance | Employee-account and order-access matching | Turnover and cost-to-equity exception reports | Cancel/amend, gross-net, and P&L analytics |
| Confirmation and reconciliation | Independent trade and execution review | Customer confirmations and statement review | Independent confirmation of all trades, including internal ones |
| Personnel controls | PAD pre-clearance, duplicate statements | Compensation structure review | Mandatory consecutive leave and rotation |
| Governance | Compliance testing and escalation | Supervisory review of at-risk representatives | Escalation of unexplained profits, funding, and limit breaches |
| Culture | Whistleblower channels | Customer-first incentives | Challenge of star traders |

### Regulatory and Enforcement Summary

| Jurisdiction or body | Relevant instruments |
| --- | --- |
| SEC | Exchange Act Section 10(b), Rule 10b-5, Reg BI, books-and-records and internal-controls provisions |
| FINRA | Rules 2010, 2020, 2111, 5270, 5320; sanction guidelines; arbitration |
| CFTC and exchanges | Commodity Exchange Act Section 4b, exchange rules on trading ahead and position limits |
| DOJ | Securities fraud, wire fraud, false statements, obstruction |
| UK (FCA and PRA) | MAR, Fraud Act 2006, SM&CR, systems and controls requirements |
| EU | Market Abuse Regulation and national criminal laws |
| Basel Committee | Operational risk principles and internal-fraud event categories |

Penalties and thresholds change over time and differ by jurisdiction; consult current primary sources.

**Conclusion**

Front running, churning, and rogue trading each exploit an information, authority, or control asymmetry inside a financial intermediary. Front running monetizes confidential client order information. Churning monetizes control over a client's account. Rogue trading exploits weak independence between those who take risk and those who record and verify it. A forensic accountant addresses each by reconstructing events from independent data (timestamps and access logs for front running, account statements and cost metrics for churning, and external position and cash evidence for rogue trading), quantifying damages or loss using defensible methodologies, and assessing the control environment that allowed the conduct.

**Related Topics**

- Insider trading and the misappropriation theory
- Market manipulation: spoofing, layering, wash trading, and pump-and-dump schemes
- Benchmark manipulation (LIBOR, FX fixing)
- Best execution and order-handling obligations
- Regulation Best Interest and fiduciary standards for advisers
- Valuation fraud and mismarking of derivatives positions
- Operational risk and internal fraud under the Basel framework
- Trade surveillance systems and communications analytics
- Expert witness methodology for damages in securities arbitration
- Whistleblower programs and anti-retaliation protections
- Digital asset market abuse and MEV