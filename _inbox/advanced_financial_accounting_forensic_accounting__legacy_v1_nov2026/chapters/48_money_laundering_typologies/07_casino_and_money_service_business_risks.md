## Casino and Money Service Business Risks


### Overview and Scope

**Casinos** (land-based, cruise-ship, card-club and online gaming operators) and **Money Service Businesses (MSBs)** are both cash-intensive, high-velocity businesses that convert, move or store value for walk-in and occasional customers. The Financial Action Task Force (FATF), the intergovernmental AML standard-setter, treats the two differently:

- **Casinos** are Designated Non-Financial Businesses and Professions (DNFBPs). FATF Recommendations 22 and 23 apply customer due diligence (CDD) and related duties to them, and Recommendation 28 requires that casinos be licensed and supervised. Several jurisdictions, including the United States, classify casinos as financial institutions for AML purposes.
- **MSBs** are generally financial institutions. FATF calls the core category **Money or Value Transfer Services (MVTS)**. Recommendation 14 requires licensing or registration and monitoring, and Recommendation 16 imposes wire transfer (the "travel rule") information requirements. In US usage, MSBs include money transmitters, currency dealers and exchangers, check cashers, issuers and sellers of money orders and traveler's checks, and providers or sellers of prepaid access.

Definitions used throughout this reference:

- **Structuring (smurfing):** breaking a transaction into smaller pieces, or using multiple people, to stay below reporting or identification thresholds.
- **Currency Transaction Report (CTR):** a US report of cash transactions above $10,000 in a day (a "gaming day" for casinos).
- **Suspicious Activity Report (SAR) or Suspicious Transaction Report (STR):** a report filed with the national financial intelligence unit (FIU) when activity appears suspicious.
- **Informal Value Transfer System (IVTS):** a network that moves value without a conventional regulated payment channel. Hawala is the best-known example.
- **Junket:** an arrangement in which an operator recruits high-stakes gamblers, often extends credit, and arranges travel and play at a casino.

**Key Points**

- Both sectors give launderers a quick, plausible explanation for large cash flows ("gaming winnings," "remittances," "currency exchange") and a means of changing the form, currency or location of value.
- Casino laundering usually involves buying chips or credits with illicit cash, minimal or offsetting play, and redeeming through a casino cheque, wire or "winnings" document.
- MSB laundering usually involves structured remittances, agent complicity, unlicensed or informal operators, and settlement through netting and trade rather than wires.
- Both sectors depend on front-line staff, agents and third-party intermediaries whose compliance varies widely.
- Detection combines transaction analytics, KYC and source-of-funds verification, surveillance and accounting reconciliation.

### Why These Sectors Attract Launderers

| Factor | Casinos | MSBs |
| --- | --- | --- |
| Cash intensity | Very high; cash buy-ins, slot bill acceptors, cage activity | Very high at retail locations and agents |
| Speed and portability | Chips, vouchers and credits move value instantly within and between properties | Remittances can be delivered in minutes across borders |
| Customer relationship | Often occasional or anonymous at low thresholds | Frequently walk-in, one-off customers with no ongoing relationship |
| Plausible explanation | "Winnings" and gambling losses | "Family support," "payroll," "trade payment" |
| Cost of laundering | A predictable percentage of play (the house edge) | Fees and exchange spreads |
| Intermediaries | Junket operators, agents, VIP hosts, payment processors | Sub-agents, distributors, partner MSBs, banks |
| Cross-border reach | International casino groups, junkets, online operators | Core business model |
| Supervisory model | Gaming regulator, often separate from the AML supervisor | Financial or payments regulator, or tax or customs authority |
| Banking relationship risk | Accounts used for deposits, wires and cheque clearing | Heavy bank dependence; exposed to de-risking |

### Mapping to the Money Laundering Stages

| Stage | Casinos | MSBs |
| --- | --- | --- |
| Placement | Cash buy-ins for chips or tickets; cash deposits to front money accounts; structured purchases | Cash paid in for remittances, exchange, money orders or prepaid loading |
| Layering | Minimal or hedged play; chip transfers; cross-property or junket transfers; wire in and out | Multiple senders to one receiver; split transactions across agents; pass-through accounts; netting between operators |
| Integration | Casino cheques or wires bearing apparent gaming proceeds; winnings documentation | Remittance receipts presented as family income; business payments; asset purchases from received funds |

### Casino Laundering

#### Operating Model and Risk Exposure

A casino offers several channels through which funds enter and leave:

- **Cage:** the casino's cash and instrument handling area. It handles chip purchases and redemptions, foreign exchange, cheque cashing, deposits and withdrawals.
- **Table games and slots:** chips, tickets and bill acceptors. **Ticket-in, ticket-out (TITO)** slot vouchers can be redeemed for cash without meaningful play.
- **Player accounts:** front money (a customer's deposited funds), safekeeping deposits, and credit lines issued through **markers** (signed credit instruments).
- **Wire and cheque services:** inbound deposits and outbound payments, sometimes to third parties.
- **VIP rooms and junkets:** high-limit play, bespoke credit and often a separate management structure.
- **Online and mobile gaming:** player wallets, deposits through cards, e-wallets and virtual assets, and withdrawals.

A casino converts funds through a legitimate-looking process: money goes in as a buy-in and comes out as a casino-issued instrument or bank transfer from a regulated business.

#### Core Techniques

**1. Minimal-play cash-in and cash-out.** The launderer buys chips with illicit cash, plays little or not at all, and redeems the chips for a casino cheque, wire or cash. The casino cheque is then deposited as a "gaming" source.

**2. Hedged or offsetting play.** Opposing bets on the same game, or coordinated play with an associate, reduce the net loss while creating a record of wagering activity.

**3. Structuring of buy-ins.** Buy-ins are split across visits, cashiers, tables or accomplices so that no single transaction triggers a CTR or enhanced scrutiny.

**4. Use of casino accounts as a bank.** Funds are deposited (often by wire or in cash), held with little play, and withdrawn to a third party or another jurisdiction. This turns the casino into an informal bank.

**5. Chip and voucher transfers.** Chips, tickets or credits are passed between patrons, or purchased from other patrons (including "buying" winning tickets at a premium to acquire a gambling-source document).

**6. Chip dumping and peer-to-peer value transfer.** In peer-to-peer games such as poker, one player deliberately loses to an accomplice to move value without any external transfer.

**7. Marker and credit manipulation.** A marker is repaid with illicit cash, often by a third party, or credit is extended against assets the patron cannot plausibly own.

**8. Foreign exchange without play.** Currency is exchanged at the cage, or large notes are acquired, with no gaming activity.

**9. Cross-property and international transfers.** Casino groups transfer credit between properties in different countries, so cash deposited in one jurisdiction can be paid out in another without a bank wire.

**10. Casino as a front or insider complicity.** Criminals own or control a gaming business and mix illicit cash with revenue, or employees (dealers, hosts, cage staff) knowingly facilitate transactions or tolerate suspicious activity.

**11. Online gaming abuse.** Mule accounts, stolen payment instruments, account takeover and virtual assets are used to fund accounts, with later withdrawals to different instruments. Bonus abuse and collusion between accounts move value.

```mermaid
flowchart TD
    A["Illicit cash or foreign funds"] --> B{"Entry method"}
    B -->|"Structured buy-ins"| C["Cage or table: chips, TITO tickets, front money"]
    B -->|"Wire or junket credit"| C
    C --> D{"Activity"}
    D -->|"Minimal or hedged play"| E["Chips or credits retained"]
    D -->|"Transfer to associate or chip dumping"| E
    E --> F["Redemption: casino cheque, wire or winnings document"]
    F --> G["Bank deposit with apparent gaming source"]
    G --> H["Integration into assets and legitimate business"]
```

#### The Economics of Casino Laundering

The cost of laundering through play is set by the house edge. If $T$ is total turnover (the sum of all amounts wagered), $h$ is the average house edge and $B$ is the buy-in:

$$E[L] = h \cdot T$$

The expected laundering cost as a share of the amount laundered is therefore:

$$\frac{E[L]}{B} = h \cdot \pi, \quad \pi = \frac{T}{B}$$

where $\pi$ is the **play-through ratio** (turnover divided by buy-in). The expected cash-out ratio is $\kappa = 1 - h\pi$. A launderer wants $\pi$ as low as plausible and $\kappa$ as high as possible. A recreational gambler typically wagers the same bankroll many times, so $\pi$ is much larger.

Theoretical loss for a rated patron is estimated from observed play:

$$\text{Theo} = \sum_{g} N_g \cdot \bar{b}_g \cdot h_g$$

where, for each game $g$, $N_g$ is the number of bets (hands or spins), $\bar{b}_g$ the average bet and $h_g$ the house edge.

**Example: Minimal play.** A patron buys $200,000 of chips with cash across three days, wagers a total of $400,000 on near-even-money bets, and redeems $194,000 by casino cheque. With $h = 0.015$, $E[L] = 0.015 \times 400{,}000 = \$6{,}000$, and $\pi = 2.0$, so the expected cost is $h\pi = 3\%$ of the amount laundered. The patron now holds a casino cheque for $194,000 that appears to be gaming-related. Indicators include the size of the buy-in relative to the patron's profile, the low play-through, the pattern of cash in and cheque out, and a request to name a third party on the cheque.

**Example: Python screening for low play-through redemptions** (synthetic data; library output may vary by version).

```python
import pandas as pd

patrons = pd.DataFrame({
    "patron_id": ["A", "B", "C"],
    "buy_in": [90_000, 40_000, 120_000],
    "turnover": [110_000, 600_000, 150_000],
    "cash_out": [86_000, 31_000, 112_000],
    "house_edge": [0.015, 0.015, 0.012],
})

patrons["play_through"] = patrons["turnover"] / patrons["buy_in"]
patrons["theo_loss"] = patrons["turnover"] * patrons["house_edge"]
patrons["actual_loss"] = patrons["buy_in"] - patrons["cash_out"]
patrons["cash_out_ratio"] = patrons["cash_out"] / patrons["buy_in"]

patrons["flag"] = (
    (patrons["buy_in"] >= 50_000)
    & (patrons["play_through"] < 2.0)
    & (patrons["cash_out_ratio"] > 0.8)
)

cols = ["patron_id", "play_through", "theo_loss", "actual_loss", "cash_out_ratio", "flag"]
print(patrons[cols].round(3).to_string(index=False))
```

**Output** (illustrative; whitespace may vary by pandas version)



```
patron_id  play_through  theo_loss  actual_loss  cash_out_ratio  flag
        A         1.222     1650.0         4000           0.956  True
        B        15.000     9000.0         9000           0.775 False
        C         1.250     1800.0         8000           0.933  True
```

Patrons A and C bought in with large sums, played through their buy-in roughly once, and left with most of it. Patron B played extensively and lost a typical amount. The buy-in floor of $50,000, the play-through limit of 2.0 and the cash-out limit of 0.8 are arbitrary parameters for this example, not regulatory standards. A flag requires review of the patron's profile and source of funds, and is not proof of laundering.

#### Junkets and VIP Gaming

Junket operators recruit high-value players, extend credit and arrange travel, accommodation and play, often in a private VIP room. The model creates specific risks:

- The casino may know little about the underlying patrons, because it deals mainly with the junket operator.
- Credit is extended and repaid outside the casino through **offset or netting arrangements**, which let a patron's funds in one country be credited to a gaming position in another without a cross-border transfer. This resembles the settlement structure of informal value transfer systems.
- Commingled **junket accounts** and the use of bank accounts that do not disclose a gaming connection can obscure the source of funds.
- Commission-based incentives can discourage rigorous scrutiny.

Regulatory responses have included stricter licensing, due diligence on junket operators and their principals, and in some jurisdictions restrictions on or the end of the junket model [Unverified, varies by jurisdiction and date].

#### Online Gambling and Virtual Assets

- Account funding by third-party cards, e-wallets or virtual assets, and withdrawal to a different method or account holder.
- Multiple accounts controlled by one party, collusion between players, and chip dumping.
- Rapid deposit-and-withdraw patterns with minimal wagering.
- Use of unlicensed operators (including crypto-native sites) that lack CDD. Treatment of such operators under AML law varies by jurisdiction.
- Reliance on payment service providers and processors, who may mask the gaming context or have weaker transaction monitoring.

#### Casino Red Flags

| Category | Indicator |
| --- | --- |
| Buy-in | Large or repeated cash buy-ins inconsistent with the patron's profile |
| Buy-in | Buy-ins just below reporting or ID thresholds, or split across cashiers or accomplices |
| Play | Little or no play, or opposing bets with an associate |
| Play | Patron indifferent to losses or odds |
| Redemption | Request to redeem chips or tickets for a cheque or wire soon after buy-in |
| Redemption | Request to name a third party, or to receive funds in a different jurisdiction |
| Accounts | Deposits and withdrawals through casino accounts with little gaming |
| Accounts | Wires from unrelated third parties or high-risk jurisdictions |
| Credit | Marker repaid by a third party or in cash that does not match the patron's profile |
| Behavior | Reluctance to provide ID or source of funds, or use of multiple names |
| Behavior | Frequent exchange of small bills for large ones, or foreign currency exchange without play |
| Staff | Employee waives procedures, tips off patrons or has unexplained links to customers |

Each indicator is a prompt for review, not proof.

#### Casino Accounting and Forensic Concepts

| Term | Meaning |
| --- | --- |
| Drop | Cash and instruments collected from a table's drop box (or slot cash box) |
| Handle | Total amount wagered |
| Win | Casino revenue after payouts (drop less fills and plus credits, with adjustments) |
| Hold | Win expressed as a share of drop (or of handle, depending on convention) |
| Fill and credit | Chips moved to or from a table's tray |
| Marker | Signed credit instrument for gaming credit |
| Front money | Funds deposited by a customer to be used for gaming |
| Cage | The casino's central cashier area |

$$\text{Hold \%} = \frac{\text{Win}}{\text{Drop}} \times 100$$

Forensic accountants compare actual hold with theoretical hold, peer venues and historical trends. Where a casino is a front for laundering, illicit cash can be added to drop or reported revenue without matching play, which may inflate recorded win or distort the ratio of revenue to patron count, table hours or slot meters [Inference, as the signal depends on how the commingling is conducted]. Useful tests include:

- Slot meter reads against cash counted, and bill acceptor totals against reported revenue.
- Table drop and fill and credit slips against the rated play of the patrons at that table.
- Cage reconciliation of cash in and out, chip inventories and cheque registers.
- Unexplained spikes in revenue per day, per table or per machine compared with attendance and rated play.
- Gaming revenue against bank deposits and tax returns.

### Money Service Business Laundering

#### Product Types and Risk Profile

| Product or service | Typical use | Principal laundering risk |
| --- | --- | --- |
| Money transmission (remittances) | Cross-border or domestic transfers, often cash in and cash out | Structuring, fan-in and fan-out patterns, agent complicity, funnel and pass-through accounts |
| Currency exchange | Exchange of notes, sometimes bulk | Conversion of small to large denominations, foreign currency conversion, bulk cash movement |
| Check cashing | Cashing payroll and third-party checks for a fee | Third-party and shell-company checks, structuring, payroll and invoice fraud |
| Money orders and traveler's checks | Payment instruments | Structured purchases, bulk negotiation, sequential serial numbers |
| Prepaid access and stored value | Cards and mobile wallets | Cash loading, cross-border carriage, reloads from many sources |
| Mobile money and e-wallets | Digital value storage and transfer | Mule accounts, rapid cash-in and cash-out, weak ID in some markets |
| Virtual asset services | Exchange or transfer of virtual assets | Pseudonymity, rapid cross-border movement, mixing; regulated as MSBs in some jurisdictions and as VASPs under FATF Recommendation 15 |
| Informal value transfer systems (hawala and similar) | Trust-based remittance | Opaque records, settlement outside the banking system |

#### Core Techniques

**1. Structured remittances.** Many small transfers, below thresholds that trigger ID checks or reports, are sent through multiple agents, by multiple senders, or in several days. The pattern is often a **fan-in** (many senders to one receiver) or a **fan-out** (one sender to many receivers).

**2. Agent complicity and rogue agents.** MSBs rely on agent networks. A corrupt or negligent agent may accept false ID, split transactions, ignore red flags or collude with fraudsters.

**3. Unlicensed or unregistered operators.** Operators run outside the regulatory perimeter, avoiding KYC, reporting and recordkeeping.

**4. Informal value transfer settlement.** Hawala and similar systems move instructions rather than money. The operators later settle by netting reverse flows, trade (for example, over- and under-invoicing), cash couriers or bank transfers. The settlement leg is often the point at which a bank or trade record appears.

```mermaid
flowchart LR
    S["Sender in Country A"] -->|"1. Pays cash plus fee"| HA["Operator A"]
    HA -->|"2. Sends payment instruction or code"| HB["Operator B in Country B"]
    HB -->|"3. Pays local cash"| R["Recipient in Country B"]
    HA -.->|"4. Later settlement by netting, trade, couriers or bank transfers"| HB
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-label="Informal value transfer settlement">
<rect x="0" y="0" width="900" height="380" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Informal Value Transfer and Settlement (svg_diagram)</text>
<rect x="20" y="80" width="170" height="70" fill="#e8f0fe" stroke="#333333" />
<text x="105" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Sender</text>
<text x="105" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Country A</text>
<rect x="250" y="80" width="170" height="70" fill="#fff8e1" stroke="#333333" />
<text x="335" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Operator A</text>
<text x="335" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Collects cash</text>
<rect x="480" y="80" width="170" height="70" fill="#fff8e1" stroke="#333333" />
<text x="565" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Operator B</text>
<text x="565" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pays out cash</text>
<rect x="710" y="80" width="170" height="70" fill="#e6f4ea" stroke="#333333" />
<text x="795" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Recipient</text>
<text x="795" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Country B</text>
<line x1="190" y1="115" x2="248" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arrh)" />
<text x="219" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1. Cash</text>
<line x1="420" y1="115" x2="478" y2="115" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrh)" />
<text x="449" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2. Code</text>
<line x1="650" y1="115" x2="708" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arrh)" />
<text x="679" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3. Cash</text>
<polyline points="335,150 335,250 565,250 565,152" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrh)" />
<text x="450" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4. Periodic settlement of the net balance</text>
<rect x="150" y="285" width="600" height="70" fill="#fdecea" stroke="#333333" />
<text x="450" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Settlement channels: reverse remittances, trade invoice manipulation,</text>
<text x="450" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">cash couriers, bank wires, gold or other goods</text>
</svg>

**5. Currency exchange and bulk cash.** Small notes are exchanged for larger notes, or cash from one currency is exchanged into another, before or after cross-border movement. Exchange houses may also serve as settlement points for trade-based or bulk-cash laundering.

**6. Check cashing abuse.** Third-party checks, checks issued by shell or front companies, or payroll checks for non-existent employees are cashed, converting a bank instrument into untraceable cash.

**7. Money order and prepaid card abuse.** Instruments are bought with cash in amounts that stay under recordkeeping thresholds, then deposited or negotiated in bulk. Prepaid cards are loaded with cash and carried or sent across borders.

**8. Pass-through and funnel patterns.** Funds are deposited by many unrelated depositors into accounts in one place and withdrawn in another, with the MSB as a link in the chain.

**9. Complicit MSB owners.** The MSB itself is controlled by or aligned with criminals and provides laundering as a service, for example by processing flows for professional money launderers.

**Example: Structured remittance with fan-in.** Four unrelated senders each send between $2,400 and $2,700 in cash through different agents on the same day to one receiver. A fifth person sends three transfers of just under $3,000 each through three agents in one day. Individually, none of these transfers looks large. Together they show structuring and a fan-in pattern of the kind that remittance monitoring is designed to detect.

**Example: Python screening for same-day sender aggregation and receiver fan-in** (synthetic data; library behavior may vary by version).

```python
import pandas as pd

THRESH = 3_000
tx = pd.DataFrame({
    "sender":   ["S1", "S1", "S1", "S2", "S3", "S4", "S5", "S6"],
    "receiver": ["R1", "R1", "R1", "R9", "R2", "R2", "R2", "R2"],
    "agent":    ["AG1", "AG2", "AG3", "AG1", "AG1", "AG2", "AG3", "AG1"],
    "amount":   [2_900, 2_800, 2_950, 1_200, 2_500, 2_600, 2_400, 2_700],
    "timestamp": ["2026-03-02 09:10", "2026-03-02 11:45", "2026-03-02 15:20",
                  "2026-03-02 10:00", "2026-03-03 09:30", "2026-03-03 10:15",
                  "2026-03-03 12:00", "2026-03-03 14:40"],
})
tx["date"] = pd.to_datetime(tx["timestamp"]).dt.date

by_sender = (
    tx.groupby(["sender", "date"])
      .agg(n_txn=("amount", "size"), total=("amount", "sum"),
           max_amount=("amount", "max"), agents=("agent", "nunique"))
      .reset_index()
)
by_sender["flag"] = (
    (by_sender["n_txn"] >= 2)
    & (by_sender["total"] >= THRESH)
    & (by_sender["max_amount"] < THRESH)
)

by_receiver = (
    tx.groupby("receiver")
      .agg(unique_senders=("sender", "nunique"), total=("amount", "sum"))
      .reset_index()
)
by_receiver["flag"] = by_receiver["unique_senders"] >= 4

print("Sender aggregation (flagged):")
print(by_sender.loc[by_sender["flag"]].to_string(index=False))
print("Receiver fan-in (flagged):")
print(by_receiver.loc[by_receiver["flag"]].to_string(index=False))
```

**Output** (illustrative; whitespace may vary by pandas version)



```
Sender aggregation (flagged):
sender       date  n_txn  total  max_amount  agents  flag
    S1 2026-03-02      3   8650        2950       3  True
Receiver fan-in (flagged):
receiver  unique_senders  total  flag
      R2               4  10200  True
```

The $3,000 threshold, the two-transaction minimum and the four-sender fan-in limit are arbitrary parameters for this example. Real programs calibrate them to local reporting thresholds, product mix and false-positive tolerance.

#### Agent Network Risk

| Risk | Description | Control |
| --- | --- | --- |
| Agent selection | Agent has weak controls, criminal links or poor business rationale | Due diligence on agents and their owners; fit-and-proper review |
| Agent complicity | Agent accepts false ID, splits transactions or ignores alerts | Training, contractual AML obligations, mystery shopping, audits |
| Concentration | A few agents generate a disproportionate share of volume or alerts | Agent-level risk scoring and volume-to-capacity analysis |
| Sub-agent opacity | Agents appoint sub-agents without the principal's knowledge | Register of all agents and sub-agents; contractual prohibitions |
| Inconsistent data | Agents capture incomplete customer data | System-enforced mandatory fields; data quality monitoring |

#### MSB Red Flags

| Category | Indicator |
| --- | --- |
| Customer | Customer uses false, altered or inconsistent ID, or declines to provide it |
| Customer | Customer unfamiliar with the recipient, or sends funds with no apparent relationship |
| Pattern | Many transfers just below thresholds, or across multiple agents or locations in a short period |
| Pattern | Many senders to one receiver, or one sender to many receivers, without an evident purpose |
| Pattern | Transfers sized or timed inconsistently with the customer's apparent income |
| Geography | Transfers to or from high-risk jurisdictions, or via unusual transit countries |
| Instruments | Bulk purchase or negotiation of sequentially numbered money orders |
| Instruments | Check cashing for numerous third-party or corporate checks |
| Agent | Agent with transaction volumes beyond what its premises and hours could plausibly support |
| Agent | Agent with unusually high share of transactions just below thresholds |
| Business | MSB customer with unclear licensing, unexplained volumes or settlement through third-party accounts |

#### MSB Forensic Accounting Concepts

An MSB holds customer funds, pays out against instructions, and earns fees and spreads. The key reconciliation identity for a period is:

$$U = R - P - F - \Delta Fl$$

where $R$ is customer funds received, $P$ is payouts, $F$ is fees and spread retained, $\Delta Fl$ is the change in outstanding obligations (float) and $U$ is the unexplained residual, which should be close to zero. A material, persistent $U$ points to unrecorded flows, diverted funds or misposting.

A fee-yield check compares the implied fee rate with the published tariff:

$$\hat{r} = \frac{F}{R}$$

An implied rate well below the tariff can indicate unrecorded transactions or discounted laundering services, and a rate well above can indicate undisclosed charges.

Further tests include:

- Transaction volumes against bank deposits, settlement account movements and correspondent statements.
- Volume per agent and per location against staffing, opening hours and local market size.
- Customer-level cash intake against payouts to unrelated third parties.
- Foreign exchange conversion rates against market rates, to identify hidden spreads or off-market conversions.
- Commission payments to agents against recorded volume.

### Convergence and Interaction Between Casinos and MSBs

The two sectors interact with each other and with banks:

- Patrons fund casino accounts through MSBs, and casinos offer MSB-like services (currency exchange, cheque cashing, wires, safekeeping accounts). A casino performing these activities inherits MSB-type risks.
- Underground banking and hawala networks can fund casino play in one country and recover value in another, with settlement through trade or netting.
- Junket operators and money transmitters can overlap, with junket credit settled by transfers or offsets.
- Both sectors depend on bank accounts. Banks may impose enhanced due diligence, restrict or close accounts, and in some cases exit entire categories of customers. This practice, called **de-risking**, can push activity toward unregulated channels. FATF has issued statements recommending a risk-based approach rather than blanket exits, and US regulators have issued guidance on providing banking services to MSBs.

### Risk Assessment Methodology

An institution assesses inherent risk across customers, products and services, delivery channels and geographies. A simplified weighted model is:

$$IR = \sum_{j=1}^{m} w_j \, s_j$$

where $s_j$ is the risk score for factor $j$ and $w_j$ its weight. Residual risk after controls is commonly modeled as:

$$RR = IR \times (1 - CE)$$

where $CE \in [0,1]$ is the assessed control effectiveness. Institutions use various scoring approaches, and this simplified formulation is one common representation [Inference].

| Risk factor | Casino examples | MSB examples |
| --- | --- | --- |
| Customers | High-rollers, PEPs, junket principals, anonymous patrons | Occasional customers, cash-intensive businesses, PEPs |
| Products and services | Front money, markers, TITO, wires, cheques | Cash remittances, bulk exchange, money orders, prepaid access |
| Channels | VIP rooms, online accounts, junkets | Agents, sub-agents, online and mobile platforms |
| Geography | Patron origin, junket source markets, transfer destinations | Corridor risk, high-risk or sanctioned jurisdictions |
| Controls | Floor monitoring, cage controls, surveillance, KYC at entry | Agent oversight, transaction monitoring, ID verification |

### Investigation Workflow

```mermaid
flowchart TD
    A["Alert, referral or internal report"] --> B["Define scope: subjects, accounts, period, locations or agents"]
    B --> C["Collect records: player ratings, cage logs, CTRs, remittance data, ID, surveillance"]
    C --> D["Profile subject: occupation, income, source of funds and source of wealth"]
    D --> E["Analyze activity: play-through, structuring, fan-in or fan-out, agent patterns"]
    E --> F["Trace flows: buy-ins, redemptions, wires, settlements and counterparties"]
    F --> G["Reconcile accounting: hold, drop, float, fees, bank deposits"]
    G --> H{"Reasonable suspicion?"}
    H -->|"Yes"| I["File SAR or STR, preserve evidence, consider restricting the relationship"]
    H -->|"No"| J["Document rationale and continue monitoring"]
```

**Evidence to collect**

| Evidence | Purpose |
| --- | --- |
| Player rating and tracking records | Establish buy-ins, average bet, time played and theoretical loss |
| Cage and cashier records | Show chip purchases, redemptions, cheques, wires and exchange |
| Surveillance footage | Confirm actual play, associates and handling of chips or cash |
| CTRs, SARs and internal reports | Establish prior reporting and patterns |
| Account and wire records | Trace third-party funding and payment destinations |
| Remittance records and agent logs | Reconstruct senders, receivers, agents, times and amounts |
| ID documents and KYC files | Test identity consistency and prior verification |
| Bank statements and settlement records | Link customer activity to settlement flows and reconcile revenue |
| Communications and host or agent notes | Show knowledge, instructions and possible complicity |

### Regulatory and Standards Landscape

- **FATF Recommendations.** Recommendations 10 (CDD), 11 (record keeping), 12 (PEPs), 14 (MVTS), 15 (new technologies and virtual assets), 16 (wire transfers), 20 (suspicious transaction reporting), 22 and 23 (DNFBP measures, including casinos) and 28 (casino and DNFBP regulation and supervision) apply. FATF has published a typology report on the casino and gaming sector (2009), a typology on money remittance and currency exchange providers (2010), and risk-based approach guidance for casinos and for MVTS [Unverified regarding the latest revisions].
- **United States.** Casinos with gross annual gaming revenue above $1 million are treated as financial institutions under the Bank Secrecy Act. They must maintain AML programs, file CTRs on cash transactions above $10,000 in a gaming day, and file SARs for suspicious transactions of $5,000 or more. MSBs must register with FinCEN (subject to exceptions), maintain AML programs, keep agent lists, and file SARs at $2,000 or more. Funds transfer recordkeeping and travel-rule obligations apply from $3,000. FinCEN has used Geographic Targeting Orders to lower reporting thresholds for MSBs in specified areas, including along the southwest border [Unverified, scope and status may have changed]. Thresholds and rules change, so confirm against current regulations.
- **European Union.** AML directives cover gambling service providers and, for casinos, apply CDD at entry or above a transaction threshold. Payment institutions and e-money institutions are regulated under payment services law. The EU AML package adopted in 2024 introduces a single rulebook and a new AML authority, and some provisions apply from later dates [Unverified regarding exact application dates and thresholds].
- **United Kingdom.** Casinos fall under the Money Laundering Regulations and gambling licensing conditions supervised by the Gambling Commission. MSBs are supervised by HMRC or the FCA depending on the business.
- **Australia and Canada.** AUSTRAC and FINTRAC supervise casinos and remittance providers, with reporting for threshold and suspicious transactions.
- **Philippines.** Casinos became covered persons under the Anti-Money Laundering Act through Republic Act No. 10927 (2017), with a cash transaction reporting threshold of PHP 5 million per banking day for casinos. Subsequent amendments extended coverage to additional sectors, including offshore gaming operators. Remittance and exchange businesses are supervised by the Bangko Sentral ng Pilipinas. Confirm current thresholds against primary sources [Unverified].
- **Industry practices.** Gaming regulators typically impose minimum internal control standards covering the cage, count room, surveillance, slot systems and player tracking.

### Controls and Practical Limitations

**Controls for casinos**

- Risk-based CDD at entry, at account opening and at transaction thresholds, with enhanced due diligence for VIPs, PEPs and junket participants.
- Source-of-funds and source-of-wealth verification proportionate to stakes.
- Restrictions on cheque and wire issuance (for example, payment only to the original source or in the patron's own name).
- Player tracking and play-through monitoring, aggregation of linked transactions and multi-property data sharing.
- Rules on third-party deposits, cash-in and cash-out matching, TITO redemption limits and voucher controls.
- Due diligence, licensing and monitoring of junket operators and agents.
- Staff training and a culture that supports escalation, with separation between revenue incentives and compliance decisions.
- Surveillance integrated with transaction data, independent testing and audit.

**Controls for MSBs**

- Risk-based CDD, ID verification and recordkeeping, with enhanced measures for higher-risk corridors and products.
- Agent due diligence, training, monitoring, performance-based audit and the ability to terminate.
- Transaction monitoring tuned to structuring, fan-in and fan-out, velocity and corridor-specific patterns.
- Sanctions and PEP screening, travel-rule compliance and beneficiary information checks.
- Reconciliation of volumes, float, fees and bank flows, and independent review.
- Clear escalation, SAR processes and board-level oversight.

**Limitations**

- Cash buy-ins and anonymous low-value play leave limited data, and customers can split activity across venues and operators.
- Play-through and structuring analytics produce false positives, because legitimate customers can have unusual behavior. Models need calibration and review [Inference regarding rates, which vary by portfolio].
- MSB customers are often occasional, so little history exists for baselines.
- Informal and unlicensed operators fall outside supervisory reach, and settlement flows can be difficult to link to individual transfers.
- Agent networks create scale and supervision challenges.
- Regulatory coverage and enforcement differ widely across jurisdictions, which allows operators and customers to seek the weakest points.
- De-risking can displace activity into less transparent channels.

### Documented Cases and Illustrative Typologies

**Bangladesh Bank cyber heist and Philippine casinos (2016).** Fraudulent payment instructions were sent from Bangladesh Bank's account at the Federal Reserve Bank of New York, and about US$81 million reached accounts at a Philippine bank. The funds were then moved to casinos and junket-related accounts, converted to chips, and partly withdrawn or transferred onward. At that time, Philippine casinos were not covered persons under the Anti-Money Laundering Act, and the episode is widely credited with prompting the 2017 law extending coverage to casinos. The case shows how casinos can serve as a layering point when gaps in coverage exist.

**Crown Resorts and AUSTRAC (Australia).** The 2021 Bergin Inquiry in New South Wales found Crown Resorts unsuitable to hold a Sydney casino licence, citing among other issues exposure to money laundering risks through patron accounts and junket-related arrangements. AUSTRAC's civil proceedings against Crown Melbourne and Crown Perth over AML/CTF program failures ended in an agreed penalty of A$450 million approved by the Federal Court in 2023. The case illustrates how weaknesses in due diligence and account structures at large operators can attract significant enforcement.

**The "Vancouver model" and the Cullen Commission (Canada).** Reviews of British Columbia's gaming sector, and the Commission of Inquiry into Money Laundering in British Columbia (final report in 2022), examined how large volumes of unexplained cash, linked to underground banking and informal lending, entered high-limit casino play. A common pattern was that patrons received cash loans in Canada, repaid through offsetting transfers abroad, and used casino play and cheques to give the funds a gaming source. The case is a reference for linking informal banking to casino activity.

**Macau junkets.** Junket operators were a major channel for high-stakes play in Macau, and regulatory and criminal actions have followed. Suncity Group founder Alvin Chau was convicted in Macau in 2023 of offenses including illegal gambling and criminal association, and received a lengthy prison sentence. The case is often cited to illustrate risks from junket credit, offset settlement and weak transparency over underlying patrons.

**Las Vegas Sands (United States, 2013).** The company agreed to pay US$47.4 million to resolve a federal investigation concerning its acceptance of large funds from a customer later linked to alleged narcotics proceeds. The case is frequently cited on the need for scrutiny of large wire deposits and source of funds.

**US casino enforcement.** FinCEN has assessed civil money penalties against casinos for BSA failures, including Trump Taj Mahal Associates (US$10 million, 2015) and Tinian Dynasty Hotel & Casino (US$75 million, 2015). These matters typically involved deficiencies in AML programs, reporting and monitoring.

**Western Union (United States, 2017).** The company agreed to forfeit US$586 million in a settlement with the Department of Justice and the Federal Trade Commission, acknowledging failures in its AML program and related agent oversight, and its processing of fraud-induced transfers. The case is a core reference on agent oversight.

**MoneyGram (United States, 2012 and 2018).** MoneyGram entered a deferred prosecution agreement in 2012 with a US$100 million forfeiture, relating to fraud-induced transfers and AML program deficiencies. In 2018 it agreed to pay US$125 million to resolve alleged violations of that agreement. These cases illustrate remedial obligations and the consequences of failing to improve controls.

**Wachovia and Mexican exchange houses (2010).** Wachovia Bank reached a deferred prosecution agreement of approximately US$160 million in connection with failures to monitor transactions from Mexican currency exchange houses (casas de cambio) that were linked to narcotics proceeds. The case shows how MSB-type counterparties create risk for the banks that serve them.

**Al-Barakaat (2001).** The United States and the United Nations designated the Al-Barakaat network, a Somali money transfer and telecommunications business, over allegations of terrorist financing. It is a common reference for the misuse of remittance networks.

**Global estimates.** Published estimates of the volume of illicit funds moving through gaming or informal remittance channels vary widely and rest on contested methods. Treat any single figure as indicative [Unverified].

**Conclusion**

Casinos and money service businesses give launderers what they need: a cash-friendly front end, fast conversion of value, a plausible explanation and a documented instrument at the end. In casinos, the principal techniques are minimal or hedged play, structured buy-ins, account-based banking, chip and voucher transfers, junket credit and online account abuse. In MSBs, they are structured remittances, agent complicity, unlicensed operators, informal settlement, and bulk exchange and instrument abuse. Detection draws on both customer-level analytics (play-through ratios, structuring windows, fan-in and fan-out) and accounting-level reconciliation (hold, drop, float, fees and bank flows), supported by source-of-funds verification, agent and junket oversight, and surveillance. Because many indicators have legitimate explanations and thresholds are parameters rather than proof, investigators should document their assumptions, corroborate across data sources, and escalate through the proper reporting channels.

**Related Topics**

- Junket operators, VIP gaming and offset settlement
- Hawala, hundi and informal value transfer systems
- Online gambling, iGaming platforms and crypto-casino laundering
- Virtual asset service providers and the travel rule
- Agent network oversight and rogue agent detection
- Structuring, smurfing and threshold-avoidance analytics
- Bulk cash smuggling and currency exchange abuse
- De-risking and correspondent banking for MSBs
- Prepaid cards, stored value and mobile money
- Gaming accounting controls: drop, win, hold and cage reconciliation
- Professional money laundering organizations
- Suspicious activity reporting and FIU intelligence cycles