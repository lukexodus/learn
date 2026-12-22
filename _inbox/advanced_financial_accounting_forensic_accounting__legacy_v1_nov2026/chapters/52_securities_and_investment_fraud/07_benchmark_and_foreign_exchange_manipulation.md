## Benchmark and Foreign Exchange Manipulation


### Overview

A financial benchmark is a reference price, rate, or index used to determine payments under financial contracts, to value instruments, or to measure fund performance. Foreign exchange (FX) "fixes" are benchmark rates calculated from trading in a short window. Benchmark manipulation is the intentional distortion of the inputs, calculation, or timing of such a reference so that it moves in a direction that benefits the manipulator. Because large volumes of contracts reference a single published number, even a very small distortion can produce large cash transfers.

| Dimension | Interbank Rate Manipulation (LIBOR, EURIBOR, TIBOR) | FX Fix and Order Manipulation |
| --- | --- | --- |
| Input type | Judgment-based submissions from panel banks | Executed trades and executable orders in a calculation window |
| Mechanism | Biased or coordinated submissions | Concentrated trading in the window, front running, information sharing |
| Typical beneficiary | Bank derivatives books, or the bank's reputation during stress | Dealer's own trading book, collusive group of dealers |
| Typical victims | Counterparties to rate-linked loans, swaps, and futures | Fixing clients, pension funds, asset managers, other market participants |
| Key evidence | Submission logs, chats requesting "high" or "low" rates, trader exposures | Chat rooms, order records, tick data, volume and price patterns in the window |
| Main legal theories | Fraud, benchmark-specific offences, antitrust, CEA manipulation | Fraud, antitrust or cartel, conduct failures, front running |
| Principal reform | Transition to near risk-free, transaction-based rates | Wider fix window, FX Global Code, surveillance and conduct controls |

### Foundational Concepts

- **Benchmark.** Under the EU Benchmarks Regulation (Regulation (EU) 2016/1011), a benchmark is an index by reference to which the amount payable under a financial instrument or contract is determined, or which measures investment fund performance. The definition is broadly similar in other regimes.
- **Benchmark administrator, contributor, and user.** The *administrator* controls the methodology and publication. *Contributors* (for example panel banks) supply input data. *Users* are the counterparties and investors whose contracts reference the output.
- **Trimmed (interquartile) mean.** A trimmed mean discards a fixed share of the highest and lowest observations and averages the rest. It was designed to limit the influence of outlier submissions, but it does not remove the incentive for coordinated or inside-the-range distortion.
- **Fixing order.** A client instruction to buy or sell currency at the published fix rate, commonly used by asset managers to rebalance currency exposures at month end. The dealer promises the fix rate to the client and then hedges in the market.
- **Pre-hedging.** A dealer's trading in anticipation of a client order it has been asked to execute. Pre-hedging can be legitimate risk management when it is disclosed and handled in line with applicable conduct standards. It becomes misconduct when it exploits client information at the client's expense or is used to move the benchmark.
- **Conflict of interest.** Manipulation arises where those who contribute to or influence the benchmark also hold economic exposure to its value, or where contributors share incentives to coordinate.
- **Fraud triangle (Cressey).** *Pressure* (bonus or desk P&L tied to the fix), *opportunity* (discretionary submissions, unmonitored chat, no separation of submitters and traders), and *rationalization* ("everyone does it," "a small tweak harms no one").

**Key Points**

- Both areas feature a thin or discretionary calculation step feeding a widely used number.
- Conduct frequently surfaces through electronic communications rather than through trading data alone.
- The legal boundary depends on intent, deceit, collusion, and disclosure, not on trading in a fixing window itself, which is lawful in many circumstances.

---

### Benchmark Architecture and Vulnerabilities

| Design type | Description | Main vulnerability |
| --- | --- | --- |
| Submission-based | Panel members submit estimates of their funding cost or a rate | Subjective inputs; contributors with positions; weak verification |
| Transaction-based | Derived from observed transactions | Thin or concentrated markets; trading near calculation time |
| Hybrid or waterfall | Prioritizes transactions, then adjusted historical data, then expert judgment | Residual discretion in lower levels |
| Window or fix-based | Calculated from trades and orders in a short window | Concentrated trading and information leakage around the window |
| Auction or committee | Rate set by a small number of participants | Collusion; information sharing |

**Vulnerability drivers:** low volumes at the calculation time, concentrated participation, high notional exposure referencing the benchmark, discretion in inputs, lack of independent validation, and lax separation between contributors and traders. Concentrated incentives are often decisive in practice.

---

### Interbank Offered Rate Manipulation

#### LIBOR Mechanics

The London Interbank Offered Rate (LIBOR) was a panel-based benchmark. Panel banks submitted daily the rate at which they believed they could borrow unsecured funds in the interbank market, using a standard question along these lines: at what rate could you borrow funds in reasonable market size just prior to 11 a.m. London time? The administrator then discarded the highest and lowest quartiles of submissions and averaged the remainder. The British Bankers' Association administered LIBOR until ICE Benchmark Administration took over in February 2014. Before the 2013-2014 reforms, LIBOR was published for ten currencies and fifteen maturities; the reduced set later covered five currencies (USD, GBP, EUR, JPY, CHF) and seven tenors.

For $n$ submissions, trimming a share of $k = \lfloor n/4 \rfloor$ from each tail, the published rate is:

$$r_{fix} = \frac{1}{n-2k}\sum_{i=k+1}^{n-k} s_{(i)}$$

where $s_{(i)}$ denotes the $i$-th ordered submission.

Trimming bounds the influence of any single bank. If one bank moves a submission that stays inside the retained set, the fix moves by only $\Delta/(n-2k)$. The effect is small per bank, but it multiplies when several banks coordinate, and it is economically meaningful when applied to very large notional exposures.

```mermaid
flowchart LR
    D[Derivatives trader exposed to the fixing] -->|request by chat or voice| S[Rate submitter]
    M[Senior management concerned about reputation] -->|instruction to lower submissions| S
    S -->|biased submission| P[Panel of submissions]
    P --> T[Trimmed mean calculation]
    T --> F[Published fix]
    F --> X[Settlement of loans and derivatives]
    X -->|gain or loss| D
    X -->|mispricing| C[Counterparties and borrowers]
```

#### Two Distinct Manipulation Motives

1. **Profit-motivated manipulation.** Derivatives traders asked submitters, or brokers who influenced submitters, to move a submission up or down to benefit positions tied to a particular fixing date. Some schemes spanned several banks, with traders and brokers coordinating requests.
2. **Reputation-motivated manipulation ("low-balling").** During the 2007-2009 financial crisis, some submissions were reported to be lower than actual borrowing costs to avoid signalling funding stress. Regulatory findings against Barclays, for example, included submissions made at the direction of management to avoid negative media attention.

#### Worked Example: Effect of One Submission on the Fix

**Example**

A panel of 16 banks submits 3-month USD rates (in percent). The fix is the average of the middle 8 submissions after trimming the lowest 4 and the highest 4. One bank, whose honest submission is 0.322%, raises it to 0.330% at the request of a trader holding a position that benefits from a higher fix. The trader's book has $20 billion notional resetting on this fixing for a 90-day period.

The value impact for a floating-rate position is:

$$\Delta V = N \times \Delta r \times \tau$$

where $N$ is notional, $\Delta r$ is the change in the rate, and $\tau = 90/360$ is the accrual fraction.

```python
import numpy as np

def libor_fix(submissions_pct, trim=0.25):
    """Interquartile (trimmed) mean of panel submissions, in percent."""
    s = np.sort(np.asarray(submissions_pct, dtype=float))
    k = int(len(s) * trim)
    return s[k:len(s) - k].mean()

honest = [0.300, 0.305, 0.310, 0.312, 0.315, 0.318, 0.320, 0.322,
          0.325, 0.327, 0.330, 0.332, 0.335, 0.338, 0.340, 0.345]

manipulated = honest.copy()
manipulated[7] = 0.330          # the bank that submitted 0.322 raises to 0.330

base = libor_fix(honest)
shifted = libor_fix(manipulated)
delta_bp = (shifted - base) * 100          # percent to basis points

notional = 20_000_000_000
tau = 90 / 360
pnl = notional * (delta_bp / 10_000) * tau

print(f"Honest fix:               {base:.6f}%")
print(f"Manipulated fix:          {shifted:.6f}%")
print(f"Shift in fix:             {delta_bp:.2f} bp")
print(f"Share of change passed on: {(shifted - base) / (0.330 - 0.322):.1%}")
print(f"Gain on one reset:        ${pnl:,.0f}")
```

**Output**

```text
Honest fix:               0.323625%
Manipulated fix:          0.324625%
Shift in fix:             0.10 bp
Share of change passed on: 12.5%
Gain on one reset:        $50,000
```

An 0.8 basis point change in one submission moves the fix by 0.1 basis point, one-eighth of the change, because eight observations are averaged. On a very large notional the gain is still material, and repeated across many fixings, tenors, and cooperating banks it becomes significant.

#### Enforcement Chronology

| Date | Event |
| --- | --- |
| May 2008 | Press analysis compared LIBOR to credit default swap spreads and questioned whether submissions reflected true funding costs |
| June 2012 | Barclays settled with the FSA (£59.5m), CFTC ($200m), and DOJ ($160m), for roughly $450m in total; senior leadership departed |
| September 2012 | UK Wheatley Review recommended statutory regulation of benchmark administration and submission, and criminal liability for manipulation |
| December 2012 | UBS settled for approximately $1.5bn across US, UK, and Swiss authorities, with a Japanese subsidiary pleading guilty to wire fraud |
| February 2013 | RBS settled for approximately $612m |
| April 2013 | UK regime extended to benchmark administration and submission as regulated activities |
| October 2013 | Rabobank settled for roughly $1bn |
| December 2013 | European Commission fined several banks approximately €1.7bn in total across Euro and Yen interest rate derivative cartels (settlement procedure) |
| April 2015 | Deutsche Bank agreed to approximately $2.5bn with US and UK authorities |
| August 2015 | UK trader Tom Hayes convicted of conspiracy to defraud and sentenced to 14 years, reduced to 11 on appeal |
| July 2017 | UK regulator announced it would stop compelling panel banks to submit after end-2021 |
| 2021 to 2024 | Staged cessation of LIBOR settings, with synthetic rates for some legacy contracts |
| July 2025 | UK Supreme Court reportedly quashed the convictions of Tom Hayes and Carlo Palombo [Unverified: confirm the reasoning and disposition from the judgment] |

Penalty amounts are approximate public figures and are rounded. Aggregate fines and settlements across LIBOR, EURIBOR, and related benchmark matters have been reported in the many billions of dollars.

**Legal developments that complicated prosecution of individuals:**

- A US appeals court vacated the convictions of two former Rabobank traders (United States v. Allen, 2d Cir. 2017) because prosecutors' exposure to compelled UK testimony tainted the case.
- Whether a LIBOR submission can be proven "false" when the submission question allows room for judgment has been litigated in US and UK courts (for example, United States v. Connolly, 2d Cir. 2022; and the UK Hayes and Palombo appeals) [Unverified: confirm holdings and dispositions before relying on them].
- Prosecutors in some jurisdictions relied on conspiracy to defraud. The reliance on dishonesty, the meaning of a "genuine" submission, and the role of commercial interest in submissions have all been contested.

#### Detection Analytics

**Screening approaches:**

- **Cross-sectional deviation.** Compare each bank's submission with the panel median, scaled by dispersion, using a robust z-score:

$$z_{b,t} = \frac{s_{b,t} - \tilde{s}_t}{1.4826 \cdot \mathrm{MAD}_t}$$

where $\tilde{s}_t$ is the panel median on date $t$ and $\mathrm{MAD}_t$ is the median absolute deviation. Persistent extreme values, or deviations that line up with the bank's own derivative exposure, merit review.

- **Comparison with independent funding indicators.** Compare submissions with credit default swap spreads, commercial paper rates, and observable interbank trades.
- **Digit-frequency tests.** Under Benford's law, the first-digit frequency is $P(d) = \log_{10}(1 + 1/d)$. Researchers have applied digit tests to rate data. Tests on rates and rate changes are sensitive to rounding conventions and data construction, so they screen but do not prove.
- **Event-day clustering.** Test whether submission deviations cluster on dates when specific traders had large fixing-linked exposures.
- **Communications linkage.** Tag chats and emails containing requests for higher or lower submissions, then match them to the date, currency, tenor, and submission.

**Illustrative linkage query (table and column names are hypothetical; SQL dialect varies):**

```sql
SELECT r.request_ts,
       r.requester_id,
       r.submitter_id,
       r.currency,
       r.tenor,
       r.direction,                          -- 'HIGH' or 'LOW'
       s.submission_pct,
       s.panel_median_pct,
       (s.submission_pct - s.panel_median_pct) * 100 AS dev_bp,
       p.net_fixing_exposure
FROM benchmark_requests r                    -- populated from reviewed communications
JOIN submissions s
  ON s.submitter_id = r.submitter_id
 AND s.fix_date     = r.fix_date
 AND s.currency     = r.currency
 AND s.tenor        = r.tenor
LEFT JOIN desk_positions p
  ON p.trader_id = r.requester_id
 AND p.fix_date  = r.fix_date
ORDER BY ABS(p.net_fixing_exposure) DESC NULLS LAST;
```

**Red flags:**

- Submitters sitting near or reporting to the derivatives desk
- Submission changes that coincide with desk exposure or with requests from traders
- Frequent extreme submissions that remain just inside the retained range
- Submissions that diverge from observable funding indicators without a documented rationale
- Absence of supporting records for how each submission was derived
- Cross-bank contacts among traders, brokers, and submitters about fixings

#### Other Interbank and Reference Rates

| Benchmark | Manipulation theme | Notes |
| --- | --- | --- |
| EURIBOR | Trader requests, cross-bank coordination | The European Commission found cartel conduct in Euro interest rate derivatives (2013). Administered by EMMI; a hybrid methodology prioritizing transactions was introduced in 2019. |
| Yen LIBOR and TIBOR | Coordinated submission requests | Yen LIBOR was included in the 2013 EC decisions and in US and UK matters. |
| SIBOR and SOR (Singapore) | Submission and FX-linked conduct | Singapore's regulator imposed capital surcharges on a group of banks in 2016 after benchmark and FX reviews. |
| BBSW (Australia) | Trading in the rate-setting window to move the benchmark | Australia's securities regulator pursued several major banks; outcomes and penalties vary by case. |
| ISDAfix (swap rates) | Trading around the fix window and submissions | Multiple dealers were investigated and settled with US regulators [Unverified: confirm settlement amounts per bank]. |
| London gold and silver fixes | Price-setting by a small group in an auction | The FCA fined Barclays £26m in 2014 regarding gold fixing conduct. The gold fix was replaced by the LBMA Gold Price in 2015. |
| Oil price assessments | Trading in the assessment window and submissions to price reporting agencies | The European Commission opened an investigation in 2013 [Unverified: confirm outcome]. |

---

### Foreign Exchange Manipulation

#### Market Structure

The FX market is global, decentralized, and dominated by a small number of dealers. A large share of spot volume is traded over the counter, with much of the price discovery occurring in electronic venues and bilateral dealer relationships. Spot FX itself is largely unregulated as a securities-style market in the United States and several other jurisdictions, which is why enforcement has relied heavily on antitrust, fraud, conduct, and prudential theories.

The best-known fix is the WM/Refinitiv (now operated within LSEG) 4 p.m. London rate. It is calculated from trades and executable orders in a window around 4 p.m. using a median-based approach. Before February 2015 the window was one minute (30 seconds either side). Since then it has been five minutes (2.5 minutes either side). Methodology details have been revised more than once, so check the provider's current documentation.

#### Fix Window and Manipulation Pattern

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-labelledby="fx-title">
<title id="fx-title">4pm London Fix Window and Spike-and-Reversal Pattern (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">4pm London Fix Window and Spike-and-Reversal Pattern (svg_diagram)</text>
<rect x="40" y="40" width="210" height="46" rx="6" fill="#eef3fb" stroke="#333333" />
<text x="145" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pre-window: accumulate position</text>
<text x="145" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(pre-hedging or front running)</text>
<rect x="260" y="40" width="240" height="46" rx="6" fill="#fff7e0" stroke="#333333" />
<text x="380" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Window: concentrated trading</text>
<text x="380" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">pushes the median up</text>
<rect x="510" y="40" width="210" height="46" rx="6" fill="#fdeeee" stroke="#333333" />
<text x="615" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Post-window: price reverts</text>
<text x="615" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">client has paid the elevated fix</text>
<rect x="260" y="95" width="240" height="85" fill="#fff7e0" fill-opacity="0.6" stroke="none" />
<polyline points="40,160 150,158 260,150 320,125 380,108 440,104 500,106 560,140 640,156 720,160" fill="none" stroke="#1f5fbf" stroke-width="3" />
<line x1="40" y1="190" x2="720" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#fxarr)" />
<line x1="260" y1="184" x2="260" y2="196" stroke="#333333" stroke-width="2" />
<line x1="380" y1="184" x2="380" y2="196" stroke="#333333" stroke-width="2" />
<line x1="500" y1="184" x2="500" y2="196" stroke="#333333" stroke-width="2" />
<text x="260" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">15:57:30</text>
<text x="380" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">16:00:00</text>
<text x="500" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">16:02:30</text>
<text x="380" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Blue line: illustrative mid price. Shaded zone: five-minute calculation window (London time).</text>
<text x="380" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Before February 2015 the window was one minute, 15:59:30 to 16:00:30.</text>
</svg>

#### Manipulation Schemes

| Scheme | Description |
| --- | --- |
| Fix manipulation ("banging the close") | Trading aggressively inside the window, or just before it, to push the median or the fix in a direction favorable to the dealer's net position |
| Front running of client orders | Trading ahead of a known large client order, including fixing orders, using information about its size and timing |
| Information sharing among dealers | Chat-room exchanges of client order flow, positions, and intended trading, enabling coordination such as netting orders or timing trades to avoid moving the market against each other |
| Stop-loss triggering | Pushing the price to levels where client stop-loss orders are known to rest, then profiting from the triggered execution |
| Last look abuse | Using the hold time between a client's trade request and the dealer's accept or reject decision to trade on the client's information or to reject unprofitable trades |
| Hidden mark-ups | Charging clients an undisclosed spread over the actual interbank rate, especially in custody and standing-instruction FX |
| Spoofing or layering in FX | Placing non-bona fide orders to move displayed prices, where the venue and law apply |

Many of these behaviors have legitimate counterparts: dealers manage risk, net opposing orders, hedge, and adjust prices to market conditions. The legal and conduct question turns on disclosure, the capacity in which the dealer acts, whether the conduct deceives the client, whether the dealer shares confidential information, and whether the conduct is coordinated with competitors.

#### Worked Example: Fix Manipulation Profit and Client Harm

**Example**

A client has placed an order to buy EUR 500 million at the fix. The dealer will deliver at the fix rate, so it must buy EUR in the market. The dealer buys EUR 300 million before the window at an average of 1.08500 USD per EUR. It buys EUR 200 million inside the window at an average of 1.08560, which helps push the fix to 1.08570. Without the dealer's pressure, the estimated but-for fix would have been 1.08510.

The dealer's profit on the client fill is:

$$\pi = \sum_i q_i\,(F - p_i)$$

where $q_i$ is the quantity of each hedge tranche, $p_i$ its purchase price, and $F$ the fix.

**Output**

| Item | Calculation | Result |
| --- | --- | --- |
| Revenue from client at fix | 500,000,000 × 1.08570 | $542,850,000 |
| Cost: pre-window purchases | 300,000,000 × 1.08500 | $325,500,000 |
| Cost: in-window purchases | 200,000,000 × 1.08560 | $217,120,000 |
| Dealer's gross profit | 542,850,000 − 542,620,000 | $230,000 |
| Client's excess cost versus but-for fix | 500,000,000 × (1.08570 − 1.08510) | $300,000 |

The client's loss is a function of the distortion in the fix itself and not just of the dealer's profit. The distortion also affects other participants who transact at or reference the same fix. Estimating the but-for fix is the key contested step and typically requires tick data and an expert model.

#### Hidden Mark-up Example

**Example**

A pension fund instructs its custodian to repatriate EUR 100 million at the custodian's standing-instruction rate of 1.0800 USD per EUR. The interbank mid-rate at execution time was 1.0830.

$$\text{Markup}_{bp} = \frac{|P_{mid} - P_{client}|}{P_{mid}} \times 10^4 = \frac{0.0030}{1.0830} \times 10^4 \approx 27.7 \text{ bp}$$

**Output**

The cost to the client is 100,000,000 × 0.0030 = $300,000. Whether this is wrongful depends on the contract terms, the disclosures made, and the representations about the pricing basis. Custodians have settled FX mark-up cases with US authorities (BNY Mellon in 2015 and State Street in 2017, each in the hundreds of millions of dollars) [Unverified: confirm precise amounts and the authorities involved].

#### Detection Analytics

**Indicators in tick data around the fix:**

- Abnormal volume in the window compared with the same window on prior days
- A price move into the fix followed by a reversal afterwards (spike and reversal)
- Concentration of the trading in one or a few dealers
- Order flow or quote behavior that changes only when a specific trader is on the desk

A simple reversal measure compares the fix to the price before and after the window:

$$\rho = \frac{P_{fix} - P_{post}}{P_{fix} - P_{pre}}$$

A value near 1 means the price returned to its pre-window level, consistent with a temporary distortion. This is a screening statistic. Genuine news and normal fixing flows can also produce spikes and reversals.

```python
import numpy as np
import pandas as pd

WINDOW = ("15:57:30", "16:02:30")      # London time, five-minute window
PRE    = ("15:27:30", "15:57:29")
POST   = ("16:02:31", "16:32:30")

def fix_screen(ticks, baseline_days=20, vol_z_limit=3.0,
               move_bp_limit=2.0, reversal_limit=0.7):
    """ticks: DataFrame with a tz-aware DatetimeIndex and columns mid, volume.
    Returns one row per day with screening statistics and a flag."""
    df = ticks.tz_convert("Europe/London").copy()
    df["d"] = df.index.date

    win_vol = df.between_time(*WINDOW).groupby("d")["volume"].sum()
    mu = win_vol.shift(1).rolling(baseline_days).mean()
    sd = win_vol.shift(1).rolling(baseline_days).std()
    vol_z = ((win_vol - mu) / sd).rename("vol_z")

    rows = []
    for d, day in df.groupby("d"):
        win = day.between_time(*WINDOW)["mid"]
        pre = day.between_time(*PRE)["mid"]
        post = day.between_time(*POST)["mid"]
        if min(len(win), len(pre), len(post)) == 0:
            continue
        p_fix, p_pre, p_post = win.median(), pre.iloc[0], post.iloc[-1]
        move = p_fix - p_pre
        rho = (p_fix - p_post) / move if move != 0 else np.nan
        rows.append({"date": d,
                     "move_bp": 1e4 * move / p_pre,
                     "reversal": rho})

    res = pd.DataFrame(rows).set_index("date").join(vol_z)
    res["flag"] = ((res["vol_z"] > vol_z_limit)
                   & (res["move_bp"].abs() > move_bp_limit)
                   & (res["reversal"] > reversal_limit))
    return res
```

Thresholds here are examples. Behavior depends on data quality, currency pair, time of month (month-end fixing flows are naturally larger), and calibration. False positives are common.

**Red flags:**

- Dealer positions or hedges built in a rigid pattern before fixing windows
- Chat rooms or messaging groups with competitors that discuss orders, positions, or intended trading
- Use of coded language for fix orders, netting, or "standing down"
- Trader pay or desk P&L unusually reliant on fixing revenue
- Mark-up levels that differ systematically between client types or channels
- Client complaints about slippage at the fix or at stop-loss levels

#### Enforcement History

| Date | Event |
| --- | --- |
| November 2014 | The FCA fined five banks (Citi, HSBC, JPMorgan, RBS, UBS) approximately £1.1bn for failures to control G10 spot FX trading. The CFTC ordered about $1.4bn from the same banks. The OCC imposed about $950m on three US banks. Swiss FINMA also acted against UBS. |
| May 2015 | US authorities announced approximately $5.7bn in total penalties across Barclays, Citi, JPMorgan, RBS, and UBS, with several banks pleading guilty to antitrust conspiracy charges. The "cartel" chat rooms were publicly reported (names such as "The Cartel" and "The Bandits' Club" appeared in public documents and reporting). |
| 2015 | Custodian FX mark-up settlements, including BNY Mellon. |
| 2016 | Singapore's regulator imposed capital surcharges on a group of banks after benchmark and FX reviews. A former HSBC executive was convicted in a US federal court for front running a client's large sterling order [Unverified: confirm later appellate history]. |
| 2017 | State Street FX mark-up settlement. The FX Global Code was published. |
| 2019 | The European Commission fined Barclays, RBS, Citigroup, JPMorgan, and MUFG approximately €1.07bn in total for two FX cartels (informally known as "Three Way Banana Split" and "Essex Express") through settlement. |
| Various | Private class actions in the United States produced settlements in the aggregate of more than $2bn [Unverified: confirm total]. |

All figures are approximate and rounded. Use primary regulatory orders and court records for precise amounts.

---

### Legal and Regulatory Frameworks

| Jurisdiction | Instruments and theories |
| --- | --- |
| United States | Sherman Act Section 1 (price-fixing and information-exchange conspiracies); Commodity Exchange Act anti-manipulation provisions and CFTC Rule 180.1; wire fraud (18 U.S.C. §1343), bank fraud (18 U.S.C. §1344), and conspiracy (18 U.S.C. §371); Exchange Act Section 10(b) when securities are involved; state banking and financial services law (for example, New York DFS) |
| United Kingdom | Financial Services Act 2012 (sections 89 to 91, including misleading statements and impressions relating to benchmarks); regulated activities of administering and contributing to specified benchmarks; Fraud Act 2006 and common-law conspiracy to defraud; FCA Principles for Businesses and conduct rules; Senior Managers and Certification Regime |
| European Union | Benchmarks Regulation (EU) 2016/1011; Market Abuse Regulation (EU) 596/2014, including benchmark manipulation under its Article 12; Articles 101 and 102 of the Treaty on the Functioning of the European Union for cartel conduct |
| International standards | IOSCO Principles for Financial Benchmarks (July 2013); FSB benchmark reform work; FX Global Code (voluntary, published 2017 and subsequently updated) |
| Other | Singapore Securities and Futures Act and MAS capital surcharges; Australian market manipulation and misleading conduct provisions enforced by ASIC; Swiss FINMA supervisory action |

Applicable provisions, thresholds, and penalties differ by jurisdiction and have changed over time.

#### Defenses and Contested Issues

- **Genuineness of the submission.** Whether a submission within a range of plausible rates can be "false."
- **Commercial interest.** Whether a submitter's consideration of the bank's commercial interests is inherently dishonest or is a matter for the fact-finder.
- **Materiality and reliance.** Whether counterparties relied on a specific fix, and whether the effect was material.
- **Causation and damages.** Isolating the manipulation effect from market moves.
- **Compelled testimony.** Use of statements compelled by foreign regulators in later prosecutions.
- **Jurisdiction and extraterritoriality.** Conduct in one country affecting contracts in many.
- **Antitrust standing.** Private litigants have faced mixed results on antitrust injury and standing in benchmark cases [Unverified: outcomes depend on the benchmark and court].

---

### Accounting and Financial Reporting Implications

- **Loss contingencies (ASC 450-20 or IAS 37).** Regulatory investigations, fines, restitution, and private litigation may require accrual when probable and estimable, or disclosure when reasonably possible.
- **Fair value (ASC 820 or IFRS 13).** Where a benchmark is unreliable or discontinued, valuation inputs may move between observable and unobservable levels, and valuation adjustments may be needed.
- **Internal control over financial reporting.** Under SOX Sections 302 and 404, benchmark-related misconduct can indicate control deficiencies in surveillance, segregation of duties, and communications monitoring. Exchange Act Section 13(b)(2)(B) requires adequate internal accounting controls at issuers.
- **Error correction and restatement (ASC 250 or IAS 8).** Required where prior financial statements were materially misstated because of manipulated valuations or revenues.
- **Hedge accounting and benchmark transition.** Contracts referencing discontinued rates required modification. US GAAP relief under ASC 848 sunset on December 31, 2024. IFRS 9 and IAS 39 provided temporary reform-related relief for hedge accounting.
- **Tax.** Fines and penalties paid to governments are generally non-deductible in many jurisdictions (for example, under U.S. Internal Revenue Code Section 162(f)) [Unverified: confirm treatment of restitution and remediation amounts].
- **Regulatory capital and operational risk.** Basel operational risk categories treat benchmark manipulation as internal fraud or as clients, products, and business practices events. Supervisors have also imposed capital add-ons.
- **Contract remediation.** Counterparties may claim damages, rescission, or restitution, which affects provisions and receivable valuation.

**Illustrative entries for a probable, estimable benchmark-related penalty and customer restitution:**

| Step | Journal entry |
| --- | --- |
| Accrual of regulatory penalty | Dr Legal and regulatory expense / Cr Provision for litigation and regulatory matters |
| Accrual of customer restitution | Dr Conduct expense / Cr Provision for customer redress |
| Payment | Dr Provision / Cr Cash |
| Disclosure only (reasonably possible, not estimable) | No entry; disclose nature and range, or state that an estimate cannot be made |

---

### Forensic Investigation Workflow

1. **Preserve and scope.** Issue legal holds. Identify the benchmarks, currencies, tenors, desks, submitters, traders, brokers, and the review period.
2. **Collect data.** Gather submission logs and supporting records, trade and order records, desk positions, risk reports, and market data. Collect electronic communications (email, chat, voice recordings), personal device records where lawful, compensation and bonus files, and training and policy records.
3. **Reconstruct exposures.** Rebuild each trader's or desk's net exposure to each fixing date, using independent trade and clearing records rather than internal summaries alone.
4. **Analyze communications.** Apply lexicon and behavioral analytics for terms such as requests to move a rate "higher" or "lower," references to fixes, windows, netting, standing down, or favors. Build a network graph of who communicates with whom around fixing dates, and review whether the external group included competitors.
5. **Link conduct to data.** Match each suspicious communication to the date, currency, tenor, submission, order, or trade it affected.
6. **Quantify effects.** Estimate the but-for benchmark and the economic impact on the manipulator, on counterparties, and on other participants.
7. **Assess controls.** Review separation of submitters and traders, supervision, surveillance, escalation of prior red flags, and management's response.
8. **Report and support proceedings.** Document methodology, assumptions, and limitations. Maintain chain of custody for use in regulatory, criminal, or civil matters.

#### Quantifying Damages

For rate-linked contracts, a general framework for the loss to a counterparty is:

$$D = \sum_t N_t \,\left(r_t^{actual} - r_t^{but\text{-}for}\right) \tau_t \, DF_t$$

where $N_t$ is the exposed notional at reset $t$, $r_t^{actual}$ is the published rate, $r_t^{but\text{-}for}$ is the estimated undistorted rate, $\tau_t$ is the accrual fraction, and $DF_t$ is a discount factor. The sign depends on whether the party was a payer or receiver.

| Issue | Consideration |
| --- | --- |
| But-for benchmark | Event-study methods, peer comparison, funding indicators, or transaction data |
| Pass-through | Whether the distortion reached the contract, taking into account fallbacks and averaging |
| Offsetting positions | Whether the claimant held both sides of the exposure |
| Class definition | Which instruments and date ranges are affected |
| Overlap | Avoiding double counting across defendants and matters |

For FX, damages for fixing clients use the same logic with the fix versus a but-for fix (see the worked example above), and execution cost analysis (for example, arrival-price slippage) for front running.

---

### Controls and Governance

| Control area | Benchmark submission | FX trading |
| --- | --- | --- |
| Segregation | Separate submitters from traders; independent oversight | Information barriers between sales, trading, and client order handling |
| Documentation | Written methodology and evidence for each submission | Clear order-handling and pre-hedging policy with client disclosure |
| Surveillance | Statistical monitoring of submissions against peers and indicators | Monitoring of volume, price, and positions around fixing windows |
| Communications | Restrict and record contacts with traders, brokers, and other banks | Prohibit multi-dealer chat rooms for client information; record and monitor |
| Validation | Internal audit and external assurance of submissions | Mark-up and execution quality testing |
| Incentives | Pay not linked to benchmark outcomes for submitters | Review of fixing revenue and pay structures |
| Escalation | Hotline for requests to move submissions | Whistleblower and escalation channels |
| Governance | Senior-manager accountability; oversight committee | Adoption of the FX Global Code and periodic attestation |

---

### Benchmark Reform and Transition

- **IOSCO Principles (July 2013).** Cover governance, benchmark design, data sufficiency, submission quality, and accountability.
- **Statutory regimes.** The EU Benchmarks Regulation (applicable from 2018) and the UK's regime require authorization of administrators, governance, input controls, and codes of conduct for contributors.
- **WM/R reforms.** The calculation window was widened from one minute to five minutes in 2015, and methodology and monitoring have been revised since.
- **FX Global Code.** A voluntary code of principles for FX market conduct covering ethics, governance, information sharing, execution, risk management, confirmation and settlement. It addresses last look, pre-hedging, and mark-ups.
- **LIBOR cessation.** Most LIBOR settings ceased at end-2021. The remaining USD LIBOR settings ceased on June 30, 2023, with a limited-purpose synthetic rate for some legacy contracts that ended in September 2024 [Unverified: confirm exact dates per currency and tenor].
- **Risk-free rates.** SOFR (USD), SONIA (GBP), €STR (EUR), TONA (JPY), and SARON (CHF) are based on actual overnight transactions. Term rates and compounded averages are derived from them.
- **ISDA fallbacks.** The ISDA IBOR Fallbacks Protocol (effective January 2020) uses compounded overnight rates plus a fixed spread adjustment based on a historical median difference. The commonly cited adjustment for 3-month USD LIBOR is approximately 26.161 basis points.
- **Residual risk.** Transaction-based benchmarks reduce discretion, but thin or concentrated underlying markets, or large trading near calculation times, can still create distortion incentives [Inference].

**Key Points**

- Reducing discretion and verifying inputs from actual transactions lowers, but does not remove, the incentive to manipulate.
- Misconduct was repeatedly facilitated by informal communication channels and weak separation of incentives from inputs.
- Conduct codes, surveillance of communications, and accountability regimes address the human factors that statistical design alone cannot fix.

**Conclusion**

Benchmark and FX manipulation exploit the gap between a benchmark's role as a neutral reference and the economic interests of those who contribute to it or trade around it. Interbank rate cases centered on biased submissions driven by derivatives exposure or by reputational concerns. FX cases centered on trading and information sharing around short calculation windows and on pricing practices toward clients. Forensic accountants reconstruct true exposures from independent records, link communications to specific fixings, quantify distortion against a but-for benchmark, estimate transfer of value to the manipulator and loss to counterparties, and assess the control environment that allowed the conduct. The outcomes of individual prosecutions have varied, so careful attention to intent, the benchmark's definition, and causation is essential.

**Related Topics**

- Spoofing, layering, and market manipulation
- Cartel conduct and information exchange under competition law
- Front running, churning, and rogue trading
- Electronic communications surveillance and lexicon analytics
- Trade surveillance and market abuse detection systems
- Risk-free rate transition and fallback provisions
- Best execution, last look, and pre-hedging standards
- Derivative valuation and mismarking
- Expert witness methodology for damages in antitrust and fraud actions
- Whistleblower programs and leniency regimes
- Operational risk and internal fraud under the Basel framework