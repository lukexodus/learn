## Forensic Analysis of Trading Data


### Overview

Forensic analysis of trading data is the reconstruction, testing, and quantification of trading conduct from order, execution, market, position, and account records. The aim is to answer four questions in a way that holds up to challenge. What happened, and in what sequence? Who was responsible, and through which accounts? Was the pattern consistent with legitimate activity or with misconduct? What was the gain, loss, or distortion?

Trading data can show sequence, size, price, venue, and account linkage with precision. It cannot, on its own, prove intent, so the analyst pairs data evidence with communications, access logs, compensation records, and testimony.

| Forensic question | Primary analytic lens | Core data |
| --- | --- | --- |
| Did someone trade ahead of a client order or announcement? | Timestamp matching, event study, account linkage | Order access logs, personal account trades, news timestamps |
| Were orders placed without intent to execute? | Order lifecycle, cancel ratios, book-impact analysis | Order events, book snapshots, executions |
| Were trades arranged between related parties? | Beneficial ownership resolution, matched-order tests | Executions, account master, KYC records |
| Was a price or benchmark distorted? | Window volume and reversal analysis, but-for estimation | Tick data, order flow, fixing data |
| Were positions or losses concealed? | Independent reconciliation, cash and margin tracing | Clearing, custodian, bank, risk system data |
| Was an account traded excessively? | Turnover, cost-to-equity, in-and-out trade analysis | Statements, confirmations, commission schedules |

### Foundational Concepts

- **Order lifecycle.** An order is created, possibly routed or split into child orders, modified, partially or fully executed, cancelled, or expired. Each state change is an *event* with a timestamp, and forensic reconstruction is largely a matter of replaying these events in the correct order.
- **FIX protocol.** The Financial Information eXchange protocol is the dominant message standard for order flow. Common message types include New Order Single (`35=D`), Execution Report (`35=8`), Order Cancel Request (`35=F`), Order Cancel/Replace Request (`35=G`), and Order Cancel Reject (`35=9`). Key tags include ClOrdID (`11`), Symbol (`55`), Side (`54`, where 1 is buy and 2 is sell), OrderQty (`38`), Price (`44`), and TransactTime (`60`). Firms often store proprietary variants, so the data dictionary must be obtained and verified.
- **Market data depth.** Level 1 data has best bid, best offer, and last trade. Level 2 data has aggregated depth by price. Level 3 or message-level data has individual order adds, modifies, cancels, and executions. Detecting order-level manipulation such as spoofing generally requires message-level data.
- **NBBO and consolidated tape.** In U.S. equities, the National Best Bid and Offer and the consolidated trade tape provide the reference quotes and prints against which execution quality is measured.
- **Beneficial owner versus account.** Manipulation commonly involves several accounts under common control. Analysis should aggregate at the beneficial-owner or control-group level, not the account level.
- **Event time versus capture time.** The *event time* is when the exchange, broker, or employee action occurred. The *capture time* is when a logging system recorded it. Differences between them can reverse the apparent order of events.
- **Intent evidence.** Data patterns support an inference of intent when combined with communications, planning documents, and compensation incentives. A pattern such as a high cancel rate can be legitimate (market making) or improper (spoofing), depending on context.

**Principal data sources**

| Source | Content | Typical use |
| --- | --- | --- |
| OMS and EMS logs | Order receipt, amendments, allocations, user IDs, access events | Who knew what, and when |
| FIX message logs | Raw order and execution messages with sequence numbers | Message-level reconstruction |
| Exchange and venue feeds | Order book events, trades, auctions | Book reconstruction, price impact |
| Consolidated market data | NBBO, trade tape | Benchmarks, slippage, event windows |
| Regulatory audit trails (for example, the U.S. Consolidated Audit Trail) | Cross-market order lifecycle with customer identifiers | Cross-venue reconstruction by regulators |
| Clearing and custodian records | Positions, settlements, margin | Independent position verification |
| Broker statements and confirmations | Client-facing trade records | Churning, unauthorized trading |
| Personal account dealing records | Employee and related-party trades | Front running, insider trading |
| Electronic communications and voice | Chat, email, recorded lines | Intent, coordination, timing |
| Access, badge, VPN, and device logs | Physical and logical presence | Attribution |
| Bank and payment records | Funding and profit flows | Beneficiary identification |
| On-chain data | Blocks, transactions, token transfers, mempool where retained | Crypto-asset trading analysis |

### Evidence Integrity and Time Handling

#### Preservation and Chain of Custody

- Acquire data in read-only form and record the source system, extraction query, extraction time, and operator.
- Compute and store a cryptographic hash (for example SHA-256) of each extracted file at acquisition, and re-verify it before analysis and before reporting.
- Keep an immutable original copy and work only on derived copies.
- Document every transformation (filters, joins, deduplication, imputations) in version-controlled code so the analysis can be reproduced.

```bash
sha256sum orders_2026-03-02.csv > orders_2026-03-02.csv.sha256
sha256sum -c orders_2026-03-02.csv.sha256
```

#### Completeness and Sequence Checks

Message-based feeds carry sequence numbers. Gaps may indicate dropped messages, log truncation, or deliberate deletion.

**Example**

```python
import pandas as pd

seq = pd.Series([1, 2, 3, 5, 6, 9, 10])
full = set(range(seq.min(), seq.max() + 1))
missing = sorted(full - set(seq))
print("Missing sequence numbers:", missing)
```

**Output**

```text
Missing sequence numbers: [4, 7, 8]
```

Each gap should be explained from independent sources (the venue's own log, the counterparty's record, or a drop-copy) before the analyst relies on the affected period.

#### Clock and Timestamp Issues

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Unsynchronized clocks | Apparent order of events differs from true order | Obtain clock-sync records; compare with exchange timestamps; quantify offset |
| Time zone and daylight saving shifts | One-hour errors, duplicated or missing hours | Normalize all data to UTC at ingestion |
| Gateway versus exchange timestamps | Latency between decision, submission, and matching | Keep all timestamp fields; identify which is authoritative |
| Coarse granularity | Many events share one timestamp | Use sequence numbers as tie-breakers; avoid conclusions finer than the data supports |
| Batch or end-of-day logging | Records written later than events | Prefer event-time fields; treat capture time as a bound |
| Leap seconds and rollovers | Duplicate or skipped seconds | Check around known events |

Regulatory regimes set clock-synchronization standards for their reporting populations (for example, MiFID II RTS 25 requires traceability to UTC with accuracy tiers that depend on the activity type, and U.S. CAT rules set synchronization tolerances) [Unverified: confirm current tolerances and tiers]. An analyst should state the timestamp precision actually available and avoid drawing conclusions finer than that precision.

### Analytical Workflow

```mermaid
flowchart TD
    A[Define allegation or hypothesis] --> B[Preserve and collect data]
    B --> C[Validate integrity and completeness]
    C --> D[Normalize time, identifiers, and units]
    D --> E[Reconstruct orders, books, and positions]
    E --> F[Apply targeted analytics]
    F --> G{Pattern consistent with hypothesis?}
    G -->|Yes| H[Link to people, accounts, and communications]
    G -->|No| I[Document and test alternative explanations]
    H --> J[Quantify gain, loss, or distortion]
    I --> J
    J --> K[Report with exhibits and reproducible code]
```

### Data Preparation and Normalization

| Task | Detail |
| --- | --- |
| Instrument identification | Map tickers to stable identifiers (ISIN, FIGI, CUSIP, exchange symbol plus venue) because tickers are reused and change |
| Corporate actions | Adjust prices and quantities for splits, dividends, mergers, and symbol changes before computing returns or profits |
| Units and currency | Standardize price scale, lot sizes, contract multipliers, and currency conversion rates (with documented rate source and timing) |
| Side conventions | Normalize buy, sell, short sale, and cover codes across systems |
| Deduplication | Remove duplicate messages without removing legitimate repeated fills; use unique execution IDs |
| Account master joins | Attach beneficial owner, desk, trader, and employee identifiers; preserve effective dates because accounts change ownership |
| Bad-tick filtering | Flag, not silently delete, outliers in market data; record the rule applied |
| Corrections and cancels | Apply trade busts and corrections in sequence, and retain both the original and corrected records |

**Key Points**

- Never overwrite raw data. Add derived columns and keep a record of every transformation.
- Normalize to UTC and to stable instrument identifiers first, because errors here silently contaminate every later test.

### Order Lifecycle Reconstruction

Replaying events produces, for each order, a state history. From these histories one can compute order lifetimes, fill ratios, cancel ratios, and message rates.

The *order-to-trade ratio* (definitions vary by regulator and venue) is commonly written as:

$$OTR = \frac{N_{orders} + N_{modifications} + N_{cancellations}}{N_{trades}}$$

**Example**

Four orders arrive in sequence. Three are cancelled quickly and one is filled.

```python
import pandas as pd

events = pd.DataFrame({
    "order_id": ["A", "A", "B", "B", "C", "C", "D", "D"],
    "event":    ["NEW", "CANCEL", "NEW", "CANCEL", "NEW", "FILL", "NEW", "CANCEL"],
    "ts":       [0.000, 0.200, 1.000, 1.050, 2.000, 2.500, 3.000, 3.010],
})

new = events[events.event == "NEW"].set_index("order_id")["ts"]
end = events[events.event != "NEW"].set_index("order_id")[["ts", "event"]]
life = end.join(new.rename("ts_new"))
life["lifetime"] = life["ts"] - life["ts_new"]
cancelled = life[life.event == "CANCEL"]

print(f"Orders: {len(life)}")
print(f"Cancel ratio: {len(cancelled) / len(life):.0%}")
print(f"Median lifetime of cancelled orders (s): {cancelled['lifetime'].median():.3f}")
print(f"Orders per fill: {len(life) / (life.event == 'FILL').sum():.1f}")
```

**Output**

```text
Orders: 4
Cancel ratio: 75%
Median lifetime of cancelled orders (s): 0.050
Orders per fill: 4.0
```

These statistics are screens. Market makers legitimately show high cancel ratios and very short lifetimes, so interpretation must use the participant's role, the strategy, and the surrounding book.

### Market Microstructure Measures

#### Trade Classification

When the data does not identify the aggressor, the Lee-Ready algorithm classifies a trade as buyer- or seller-initiated by comparing the trade price with the prevailing quote midpoint (the quote test) and falling back to the previous price change (the tick test). Misclassification rates vary with data quality, timing alignment of quotes and trades, and trading speed, so classification error should be treated as a limitation in any estimate that depends on it.

#### Cost and Impact Measures

Let $D = +1$ for a buy and $D = -1$ for a sell, $P$ be the trade price, and $M$ be the prevailing quote midpoint.

$$ES = \frac{2D(P - M)}{M}$$



$$VWAP = \frac{\sum_i p_i q_i}{\sum_i q_i}$$



$$IS_{buy} = \frac{P_{exec} - P_{arrival}}{P_{arrival}} \times 10^4 \text{ bps}$$

where $ES$ is the effective spread, $p_i$ and $q_i$ are fill prices and quantities, and the arrival price is the market price when the order reached the trading desk.

**Example**

A client buy order is filled in three pieces. The arrival price is $50.00 and the market's interval VWAP over the execution period is $50.06.

```python
import numpy as np

q = np.array([1000, 2000, 1000])
p = np.array([50.00, 50.10, 50.20])
arrival, mkt_vwap = 50.00, 50.06

vwap = (p * q).sum() / q.sum()
is_bps = (vwap - arrival) / arrival * 1e4
slip_bps = (vwap - mkt_vwap) / mkt_vwap * 1e4

print(f"Execution VWAP:           {vwap:.4f}")
print(f"Implementation shortfall: {is_bps:.1f} bps")
print(f"Slippage vs market VWAP:  {slip_bps:.2f} bps")
```

**Output**

```text
Execution VWAP:           50.1000
Implementation shortfall: 20.0 bps
Slippage vs market VWAP:  7.99 bps
```

Shortfall relative to arrival price includes ordinary market impact and drift. Attributing part of it to misconduct requires a but-for execution estimate, typically from an event study, a peer comparison, or a market impact model, and that estimate is usually the most contested element of damages.

### Techniques by Misconduct Type

#### Front Running and Trading Ahead

The core test links three things: access to a pending order, a same-direction trade by the person or a related party shortly before the order, and an exit at a gain after the order moves the price.

**Example**

A client buy order for 100,000 shares of XYZ is received at 10:00:00. An employee's account buys 2,000 shares at $40.02 at 09:58:30 and sells them at $40.30 at 10:03:00.

```python
import pandas as pd

client = pd.DataFrame({
    "order_id": ["O1"], "symbol": ["XYZ"], "side": ["B"],
    "received": pd.to_datetime(["2026-03-02 10:00:00"]), "qty": [100000],
})
emp = pd.DataFrame({
    "trade_id": ["E1", "E2"], "symbol": ["XYZ", "XYZ"], "side": ["B", "S"],
    "ts": pd.to_datetime(["2026-03-02 09:58:30", "2026-03-02 10:03:00"]),
    "qty": [2000, 2000], "price": [40.02, 40.30],
})

m = client.merge(emp, on="symbol", suffixes=("_c", "_e"))
m["delta_s"] = (m["received"] - m["ts"]).dt.total_seconds()

ahead = m[(m.side_c == m.side_e) & (m.delta_s > 0) & (m.delta_s <= 1800)]
exits = m[(m.side_c != m.side_e) & (m.delta_s < 0) & (m.delta_s >= -1800)]

entry, exit_ = ahead.iloc[0], exits.iloc[0]
pnl = (exit_["price"] - entry["price"]) * entry["qty_e"]
print(f"Pre-order match:  {entry['trade_id']} ({entry['delta_s']:.0f} s ahead)")
print(f"Post-order exit:  {exit_['trade_id']} ({-exit_['delta_s']:.0f} s after)")
print(f"Round-trip gross profit: ${pnl:,.2f}")
```

**Output**

```text
Pre-order match:  E1 (90 s ahead)
Post-order exit:  E2 (180 s after)
Round-trip gross profit: $560.00
```

A single match proves little. The analyst tests whether matches recur across many orders by comparing observed matches with a baseline probability of coincidence for that account. For $n$ large orders with $k$ matches and a baseline match probability $p_0$:

$$P(X \ge k) = \sum_{i=k}^{n} \binom{n}{i} p_0^{\,i}(1-p_0)^{n-i}$$

The result depends on how the baseline is estimated, so sensitivity analysis is needed. The analyst should also extend the search to related instruments (options, ETFs, futures) and related accounts (family members, shared addresses, common IP addresses, shared funding sources).

#### Insider Trading Event Studies

An event study estimates whether returns before a public announcement were abnormally high or low compared with what a market model predicts. For stock $i$ on day $t$:

$$AR_{i,t} = R_{i,t} - (\hat\alpha_i + \hat\beta_i R_{m,t})$$



$$CAR_{i}(t_1,t_2) = \sum_{t=t_1}^{t_2} AR_{i,t}, \qquad t\text{-stat} = \frac{CAR}{\hat\sigma\sqrt{L}}$$

where $\hat\alpha_i$ and $\hat\beta_i$ are estimated over a clean estimation window that excludes the event period, $\hat\sigma$ is the residual standard deviation, and $L$ is the number of days in the event window. The statistic assumes independent, approximately normal daily abnormal returns, which fails for thinly traded or event-clustered stocks, so robust or non-parametric alternatives are often reported alongside.

**Example**

The estimated parameters are $\hat\alpha = 0.0002$, $\hat\beta = 1.1$, and $\hat\sigma = 0.012$. Over the five trading days before a takeover announcement, the stock and market returned the following.

```python
import numpy as np

alpha, beta, sigma = 0.0002, 1.1, 0.012
rm = np.array([0.002, -0.001, 0.003, 0.000, 0.004])
ri = np.array([0.004,  0.001, 0.010, 0.025, 0.080])

ar = ri - (alpha + beta * rm)
car = ar.cumsum()
t_stat = car[-1] / (sigma * np.sqrt(len(ar)))

print("AR (%):", np.round(ar * 100, 2))
print(f"CAR (%): {car[-1] * 100:.2f}")
print(f"t-statistic: {t_stat:.2f}")
```

**Output**

```text
AR (%): [0.16 0.19 0.65 2.48 7.54]
CAR (%): 11.02
t-statistic: 4.11
```

A pre-announcement run-up of this size is statistically unusual under the model. It does not identify who traded or whether they held non-public information. The trading records of specific accounts, their timing relative to the information flow, and communications are needed for attribution. For options, analysts also examine volume relative to open interest, strike and expiry concentration (for example, short-dated out-of-the-money calls before a takeover), and first-time or atypical trading by the account.

#### Spoofing and Layering

Spoofing is the entry of orders with the intent to cancel before execution in order to create a false impression of supply or demand. Intent cannot be read from the data, but the data can show a pattern consistent with that intent.

| Signal | What to measure |
| --- | --- |
| Asymmetric activity | Large resting orders on one side, with small executions on the other |
| Fast cancellation | Cancellation of the large side shortly after the opposite-side fill |
| Order size anomaly | Size of the layered orders relative to the account's typical size and to displayed depth |
| Book impact | Change in best quote, depth imbalance, or queue position while the layered orders rested |
| Recurrence | Repetition of the same sequence across days and instruments |
| Execution of the layered side | Fill rate on the large orders compared with the participant's baseline |

A common screening statistic is the cancelled-to-filled ratio around an opposite-side execution:

$$R = \frac{\text{cancelled quantity on side A within } \tau}{\text{executed quantity on side B}}$$

**Example** (illustrative SQL in PostgreSQL style; schema and dialect vary)

```sql
SELECT f.account_id, f.symbol, f.exec_id, f.exec_ts, f.side AS fill_side, f.qty AS fill_qty,
       SUM(c.qty)                AS opposite_cancelled_qty,
       COUNT(DISTINCT c.order_id) AS n_cancelled_orders
FROM executions f
JOIN order_events c
  ON c.account_id = f.account_id
 AND c.symbol     = f.symbol
 AND c.event      = 'CANCEL'
 AND c.side      <> f.side
 AND c.event_ts BETWEEN f.exec_ts AND f.exec_ts + INTERVAL '5 seconds'
GROUP BY f.account_id, f.symbol, f.exec_id, f.exec_ts, f.side, f.qty
HAVING SUM(c.qty) > 10 * f.qty
ORDER BY SUM(c.qty) / f.qty DESC;
```

The ratio threshold (10 here) is illustrative and must be calibrated to the instrument and participant type. Legitimate explanations include quote updates after a fill, inventory management, and hedging, so the analyst reviews each flagged episode against the book and the account's other activity.

#### Wash Trades, Matched Orders, and Cross Trades

A wash trade involves no change in beneficial ownership. Matched orders (prearranged trades) involve coordinated opposite orders entered by related parties at matching price and size. Both can create false volume or a false price.

**Example** (illustrative SQL)

```sql
SELECT b.exec_id AS buy_exec, s.exec_id AS sell_exec,
       b.symbol, b.price, b.qty, b.exec_ts,
       b.account_id AS buy_acct, s.account_id AS sell_acct
FROM executions b
JOIN executions s
  ON s.symbol = b.symbol
 AND s.price  = b.price
 AND s.qty    = b.qty
 AND b.side = 'B' AND s.side = 'S'
 AND ABS(EXTRACT(EPOCH FROM (s.exec_ts - b.exec_ts))) <= 1
JOIN account_owner ob ON ob.account_id = b.account_id
JOIN account_owner os ON os.account_id = s.account_id
WHERE ob.beneficial_owner_id = os.beneficial_owner_id;
```

Where beneficial ownership is hidden, the analyst widens the join to accounts linked by shared attributes (see the section on entity resolution) and tests whether the buy and sell orders were entered close together relative to the account's other order timing.

#### Marking the Close, Ramping, and Momentum Ignition

| Pattern | Indicator |
| --- | --- |
| Marking the close | Concentrated buying or selling in the last minutes or the closing auction, with price displacement that reverses at the next open |
| Ramping | Sequence of aggressive orders that push price up (or down) while the account holds an exposed position or a derivative that benefits |
| Momentum ignition | Rapid aggressive orders intended to trigger other participants' trading, followed by reversal |

A simple displacement measure compares the closing price with the volume-weighted price of a pre-close window:

$$D = \frac{P_{close} - VWAP_{pre}}{VWAP_{pre}} \times 10^4 \text{ bps}$$

The analyst pairs $D$ with the account's share of closing volume, the account's position or related derivative exposure, and the subsequent reversal. Index rebalancing days and genuine news can produce large close-related moves, so these cases are tested against alternative explanations.

#### Churning and Excessive Trading

For a customer account, the screening metrics are the turnover rate and the cost-to-equity ratio:

$$T = \frac{\text{Total annual purchases}}{\text{Average account equity}}, \qquad CE = \frac{\text{Commissions} + \text{Fees} + \text{Margin interest}}{\text{Average account equity}}$$

Where the review period is shorter than a year, both are annualized by multiplying by $12/m$, with $m$ the number of months. Commonly cited heuristics treat turnover above 6 and cost-to-equity above 20% as strong indicators, but they are not bright-line rules and tribunals weigh them against the customer's stated objectives. Additional trade-level analysis covers holding periods, in-and-out trades, concentration in high-commission products, and trades without an evident rationale. Documents on control of the account and the representative's incentives complete the picture.

#### Rogue Trading and Position Reconciliation

Concealed unauthorized positions are most reliably found by comparing the firm's internal records with independent external records (clearing firms, exchanges, custodians, counterparties, and bank accounts). The trader's own records are not independent.

**Example**

```python
import pandas as pd

internal = pd.Series({"XYZ": 1000, "ABC": 500, "DEF": 0}, name="internal")
clearing = pd.Series({"XYZ": 1000, "ABC": 800, "DEF": 200, "GHI": -150}, name="clearing")

rec = pd.concat([internal, clearing], axis=1).fillna(0).sort_index()
rec["break"] = rec["clearing"] - rec["internal"]
print(rec[rec["break"] != 0].astype(int))
```

**Output**

```text
     internal  clearing  break
ABC       500       800    300
DEF         0       200    200
GHI         0      -150   -150
```

The break in GHI is a position that exists at the clearing firm but is absent from the internal book, which is a classic indicator of a hidden or misbooked position. Whitespace in printed output may differ slightly by pandas version. Further tests include:

- Gross-to-net exposure analysis (large gross notional with small net suggests offsetting trades that may be fictitious)
- Cancellation, amendment, and late-booking rates by trader
- Internal or unconfirmed counterparties
- Margin and funding requests compared with reported profits
- Implausibly smooth profit-and-loss series

#### Benchmark and Fix Windows

For a calculation window such as a foreign exchange fixing, the analyst compares window volume with a rolling baseline, measures the price move into the window, and measures the reversal after it:

$$z = \frac{V_{window} - \mu_V}{\sigma_V}, \qquad \rho = \frac{P_{fix} - P_{post}}{P_{fix} - P_{pre}}$$

A high $z$ combined with a $\rho$ near 1 is consistent with a temporary distortion. Month-end rebalancing flows and news produce similar patterns, so these are screens that direct attention, and not conclusions.

#### Crypto-Asset and On-Chain Trading Data

| Topic | Technique |
| --- | --- |
| Wash trading on order-book exchanges | Self-match detection by account, API key, or funding source; circular transfers between related wallets |
| Address clustering | Heuristics such as common-input ownership and funding-source linkage; results are probabilistic and must be validated |
| Transaction ordering abuse (sandwiching) | Within one block, find a victim swap bracketed by buy and sell transactions from related addresses on the same pool, and compute the attacker's net profit after fees |
| Mempool analysis | Requires retained pending-transaction data; availability depends on the node or provider |
| Timestamps | Block times are discrete and approximate; use block numbers and transaction index for ordering |
| Off-chain data | Centralized exchange records usually require legal process or cooperation; on-chain analysis alone cannot see internal exchange matching |

Legal characterization of ordering-related conduct varies by jurisdiction and remains unsettled in some places.

### Entity Resolution and Network Analysis

Identifying related accounts is often the decisive step. Link accounts that share a phone number, address, email, IP address, device, bank account, or funding source, and then take connected components of the resulting graph.

**Example**

```python
from collections import defaultdict

links = [("A1", "phone:P1"), ("A2", "phone:P1"), ("A2", "addr:D1"), ("A3", "addr:D1"),
         ("A4", "bank:B7"),  ("A5", "bank:B7"),  ("A6", "phone:P6")]

parent = {}
def find(x):
    parent.setdefault(x, x)
    while parent[x] != x:
        parent[x] = parent[parent[x]]
        x = parent[x]
    return x

def union(a, b):
    ra, rb = find(a), find(b)
    if ra != rb:
        parent[rb] = ra

for acct, attr in links:
    union(acct, attr)

groups = defaultdict(set)
for acct, _ in links:
    groups[find(acct)].add(acct)

for i, g in enumerate(sorted(groups.values(), key=lambda s: sorted(s)), 1):
    print(f"Cluster {i}: {sorted(g)}")
```

**Output**

```text
Cluster 1: ['A1', 'A2', 'A3']
Cluster 2: ['A4', 'A5']
Cluster 3: ['A6']
```

Accounts A1, A2, and A3 form one control group through a shared phone number and a shared address, even though A1 and A3 share no attribute directly. Shared attributes can arise innocently (family members, shared offices, shared service providers), so each link is assigned a strength and validated with KYC records or testimony before attribution.

### Statistical and Machine Learning Methods

| Method | Typical use | Main limitation |
| --- | --- | --- |
| Robust z-scores (median and MAD) | Outlier detection in volumes, spreads, and returns | Assumes a stable baseline; sensitive to regime changes |
| Event studies | Abnormal returns around announcements | Model misspecification; thin trading; confounding news |
| Binomial and permutation tests | Whether matches or timing exceed chance | Baseline estimation; multiple testing |
| Unsupervised anomaly detection (isolation forest, clustering) | Finding unusual accounts or episodes without labels | Anomalous does not mean improper; hard to explain |
| Supervised classifiers | Ranking alerts using past confirmed cases | Few labels; labels reflect past detection biases |
| Sequence and time-series models | Recurring order patterns, bursts, regime breaks | Data hungry; sensitive to preprocessing |
| Graph analytics | Control groups, circular flows, collusion rings | Link quality; false linkage |

The robust z-score uses the median absolute deviation:

$$z = \frac{x - \tilde{x}}{1.4826 \cdot \mathrm{MAD}}$$

#### Base-Rate and False-Positive Management

Screening for rare misconduct produces mostly false positives even when the test looks accurate. With prevalence $\pi$, sensitivity $s$, and false-positive rate $f$, the share of alerts that are true cases is:

$$PPV = \frac{s\pi}{s\pi + f(1-\pi)}$$

For example, with $\pi = 0.001$, $s = 0.95$, and $f = 0.02$, the result is $PPV \approx 0.045$, so about 4.5% of alerts are genuine. This is why alert triage, tiered review, and tuning (including below-the-line testing of thresholds) are part of a defensible surveillance and investigation design. Precision, recall, and the F1 score ($F_1 = 2PR/(P+R)$) should be reported with their uncertainty and with the labeling method used.

#### Model Governance

- Keep a documented inventory of models and rules, with intended use, assumptions, and limitations.
- Validate independently, back-test against known cases, and review after market structure changes.
- Prefer explainable features for evidence that will be presented to a tribunal. A black-box score is rarely sufficient evidence on its own.

### Integrated Timeline Construction

A single, UTC-normalized timeline that places communications, orders, executions, and related-account trades side by side is usually the most persuasive and most checkable exhibit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-labelledby="tl-title">
<title id="tl-title">Integrated Forensic Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Integrated Forensic Timeline (svg_diagram)</text>
<line x1="120" y1="85" x2="720" y2="85" stroke="#cccccc" stroke-width="1" />
<line x1="120" y1="135" x2="720" y2="135" stroke="#cccccc" stroke-width="1" />
<line x1="120" y1="185" x2="720" y2="185" stroke="#cccccc" stroke-width="1" />
<line x1="120" y1="235" x2="720" y2="235" stroke="#cccccc" stroke-width="1" />
<text x="10" y="89" font-family="Arial, sans-serif" font-size="12" fill="#111111">Communications</text>
<text x="10" y="139" font-family="Arial, sans-serif" font-size="12" fill="#111111">Client order</text>
<text x="10" y="189" font-family="Arial, sans-serif" font-size="12" fill="#111111">Firm execution</text>
<text x="10" y="239" font-family="Arial, sans-serif" font-size="12" fill="#111111">Personal account</text>
<line x1="320" y1="58" x2="320" y2="262" stroke="#b03030" stroke-width="2" stroke-dasharray="6,4" />
<text x="320" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Order received 10:00:00</text>
<circle cx="153" cy="85" r="6" fill="#1f5fbf" />
<text x="140" y="106" font-family="Arial, sans-serif" font-size="11" fill="#111111">09:58:20 chat message</text>
<rect x="314" y="129" width="12" height="12" fill="#fff7e0" stroke="#333333" />
<text x="334" y="157" font-family="Arial, sans-serif" font-size="11" fill="#111111">100,000 shares received</text>
<rect x="328" y="179" width="192" height="12" fill="#eef3fb" stroke="#333333" />
<text x="334" y="207" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:00:05 to 10:02:00 fills</text>
<circle cx="170" cy="235" r="6" fill="#b03030" />
<text x="160" y="224" font-family="Arial, sans-serif" font-size="11" fill="#111111">09:58:30 buy 2,000 @ 40.02</text>
<circle cx="620" cy="235" r="6" fill="#b03030" />
<text x="620" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:03:00 sell 2,000 @ 40.30</text>
<line x1="120" y1="262" x2="720" y2="262" stroke="#333333" stroke-width="2" />
<text x="120" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">09:58</text>
<text x="220" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">09:59</text>
<text x="320" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:00</text>
<text x="420" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:01</text>
<text x="520" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:02</text>
<text x="620" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10:03</text>
<text x="380" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Illustrative data. All lanes are aligned on one UTC-normalized clock.</text>
</svg>

Good practice for timelines:

- State the clock source and precision for each lane.
- Show uncertainty ranges where timestamps are coarse or clocks may be offset.
- Cite the source record and row for every plotted event so a reviewer can trace it.
- Present the sequence first and the inference second.

### Evidence, Admissibility, and Reporting

| Topic | Considerations (U.S. federal practice shown; other jurisdictions differ) |
| --- | --- |
| Expert testimony | Federal Rule of Evidence 702 requires that the proponent show the opinion rests on sufficient facts or data, reliable methods, and a reliable application of the methods to the case. The *Daubert* line of cases guides the reliability analysis |
| Authentication | Rule 901 requires evidence that an item is what it is claimed to be. Rules 902(13) and 902(14) permit certification of records generated by an electronic process and of data copied from a device |
| Business records | Rule 803(6) can admit records kept in the ordinary course of business, with a custodian or certification |
| Summaries | Rule 1006 permits summaries of voluminous records if the underlying data is made available |
| Reproducibility | Provide code, parameters, data versions, and hashes so that another analyst can reproduce each exhibit |
| Competing hypotheses | Document the alternative explanations tested and why they were accepted or rejected |
| Limitations | State data gaps, timestamp precision, classification error, and model assumptions plainly |

**Cognitive-bias controls.** Fix the test design and thresholds before examining outcomes where possible, record every test run (not only those with significant results), and have a second reviewer attempt to refute the main findings.

**Reporting structure.** A defensible report normally covers the scope and questions, data sources and integrity checks, methodology, findings with exhibits, alternative explanations, quantification, and limitations. It separates facts from inferences and labels uncertain claims.

### Legal and Regulatory Data Frameworks

| Source | Relevance to trading data |
| --- | --- |
| SEC Rule 613 (Consolidated Audit Trail) | Regulatory audit trail of orders, modifications, cancellations, and executions across U.S. equity and options markets. Implementation, access, and funding have been phased and litigated [Unverified: confirm current status] |
| SEC Rules 17a-3 and 17a-4; FINRA Rule 4511 | Broker-dealer record creation and retention, including order tickets and communications |
| FINRA Rule 3110 | Supervisory systems, including review of trading activity |
| CFTC recordkeeping rules (for example 17 CFR 1.31 and 1.35) and exchange audit trails | Records of commodity interest transactions and order data |
| Commodity Exchange Act Section 4c(a)(5)(C) | Prohibits bidding or offering with the intent to cancel before execution (spoofing) |
| Securities Exchange Act Section 10(b) and Rule 10b-5 | Fraud, manipulation, and insider trading |
| MiFIR Articles 25 and 26 with RTS 22, 24, and 25 | Order record keeping (generally five years), transaction reporting, and clock synchronization |
| EU Market Abuse Regulation (Articles 12, 14, 15, 16) | Defines manipulation and insider dealing, and requires detection and reporting of suspicious orders and transactions |
| UK FCA SYSC and MAR rules | Record keeping, systems and controls, and market abuse |
| Data protection law (for example GDPR) | Limits on processing employee and customer data, and on cross-border transfers; legal review is needed before collection and sharing |

Applicable provisions, retention periods, and thresholds differ by jurisdiction and change over time, so current primary sources should be consulted.

### Common Pitfalls

| Pitfall | Consequence | Safeguard |
| --- | --- | --- |
| Unsynchronized or mixed time zones | False sequence conclusions | Normalize to UTC; test clock offsets |
| Ignoring corporate actions | Wrong prices, profits, and returns | Adjust before analysis |
| Look-ahead bias | Using information not available at the time | Build features strictly from prior data |
| Multiple testing | Spurious significant findings | Pre-specify tests; adjust for multiplicity |
| Treating high cancel rates as proof | Mislabeling legitimate market making | Compare with role, strategy, and peers |
| Missing venues or dark pools | Incomplete picture of executions | Map all venues and confirm coverage |
| Aggregation hiding sequence | Lost evidence of timing | Keep event-level data through the analysis |
| Bad ticks and data vendor errors | False price spikes | Cross-check across vendors; log filters |
| Selection of only flagged accounts | Biased baselines | Use matched control groups |
| Confusing correlation with intent | Overreaching conclusions | Corroborate with communications and context |
| Link over-reach in entity resolution | Wrongly attributing accounts | Grade link strength; validate with KYC |

### Surveillance Program Design

| Component | Design considerations |
| --- | --- |
| Scenario library | Rules for front running, spoofing, wash trades, marking the close, excessive trading, and position breaks, each with documented logic and rationale |
| Data coverage | Orders, executions, quotes, positions, communications, and account master data ingested and reconciled daily |
| Calibration | Thresholds tuned by product, venue, and participant type; below-the-line testing |
| Alert workflow | Tiered review, case management, evidence capture, and escalation criteria |
| Cross-product and cross-venue view | Detection of conduct spread across related instruments and accounts |
| Communications linkage | Lexicon and behavioral analytics tied to orders and trades |
| Independent validation | Periodic testing by a function independent of the developers |
| Metrics | Alert volumes, true-positive rates, time to disposition, and coverage gaps |
| Governance | Management reporting and documented responses to findings |

**Key Points**

- Trading data shows sequence, size, price, and linkage. It does not by itself prove intent.
- Integrity checks, time normalization, and stable identifiers come before any analytical test.
- Independent external records are required to detect concealed positions.
- Screening statistics generate leads. Conclusions require corroboration, tested alternatives, and stated limitations.
- A reproducible, well-documented method matters as much as the result when evidence is challenged.

**Conclusion**

Forensic analysis of trading data turns raw order, execution, market, and position records into a verified account of who did what and when, and what it was worth. The analyst preserves the data, validates completeness, normalizes time and identifiers, reconstructs order and position histories, and applies tests matched to the alleged conduct: timestamp matching and event studies for information misuse, order lifecycle and book analysis for order-based manipulation, ownership and network resolution for related-party trading, and independent reconciliation for concealed positions. Statistical screens direct attention, and communications, access records, and testimony supply the context for intent. Findings are quantified with defensible but-for methods, reported with their limitations, and supported by reproducible code so they can withstand cross-examination.

**Related Topics**

- Market manipulation: spoofing, layering, and pump-and-dump schemes
- Front running, churning, and rogue trading
- Insider trading and the misappropriation theory
- Benchmark and foreign exchange manipulation
- Electronic communications surveillance and lexicon analytics
- Trade surveillance system design and alert calibration
- Market microstructure and execution quality analysis
- Event study methodology and damages estimation
- Digital asset market abuse and blockchain forensics
- Entity resolution and graph analytics for financial crime
- Expert witness practice and evidentiary standards for data analysis