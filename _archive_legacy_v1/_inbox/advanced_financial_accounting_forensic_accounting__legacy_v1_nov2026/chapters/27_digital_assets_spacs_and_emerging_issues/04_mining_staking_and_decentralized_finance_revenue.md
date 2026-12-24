## Mining, Staking, and Decentralized Finance Revenue


### Overview

Blockchain networks pay participants in native tokens for securing the network (**mining** on proof-of-work chains, **staking** and validation on proof-of-stake chains). **Decentralized finance (DeFi)** protocols pay participants for supplying liquidity, lending, and other services through smart contracts. These receipts are noncash, denominated in volatile tokens, and recorded on public ledgers. They sit at the intersection of revenue recognition, intangible asset and fair value accounting, tax, and fraud risk.

Accounting for them is unsettled. US GAAP has no revenue standard written for mining or staking. Entities rely on ASC 606, analogies, and policy elections, and then measure the resulting tokens under ASC 350-60 (crypto assets at fair value) or other guidance. IFRS has no crypto-specific standard, and practice is more diverse.

**Key Points**

- Under ASU 2023-08 (ASC 350-60), in-scope crypto assets are measured at fair value with changes in net income. The earlier impairment-only intangible model produced one-way losses and is superseded for adopters.
- Mining revenue is commonly recognized under ASC 606, with the mining pool operator as the customer. Consideration is noncash, measured at fair value at contract inception. A 24-hour contract term is common because either party can terminate without compensation. Policy alternatives exist.
- Staking rewards have no authoritative revenue model. Common policies are ASC 606 (service to the network or delegators), ASC 606 by analogy, or other income. Timing, gross versus net presentation, and the treatment of staked principal and slashing are the main judgments.
- DeFi positions often involve receipt tokens (LP tokens, aTokens, liquid staking tokens). Whether these fall inside or outside ASC 350-60 is a scoping judgment, and the answer drives measurement and income classification.
- Forensic risk concentrates in unverifiable wallet ownership, inflated or circular "revenue," token incentives presented as earnings, related-party tokens used as collateral, valuation date and price-source choices, and Level 3-style judgments applied to receipt tokens.
- Guidance, regulation, and tax rules in this area change often. Behavior may vary by period, entity facts, and jurisdiction, and fast-moving items below carry [Verify] tags.

---

### Technical Foundations

#### Consensus Mechanisms and Sources of Return

| Feature | Proof of work (PoW), e.g., Bitcoin | Proof of stake (PoS), e.g., Ethereum |
| --- | --- | --- |
| Scarce resource | Computation (hash power) and electricity | Locked tokens (stake) |
| Participant | Miner | Validator, with delegators in some networks |
| Block reward | Block subsidy (3.125 BTC per block after the April 2024 halving, halving again at roughly four-year intervals) plus transaction fees | Protocol issuance for attesting and proposing, plus execution-layer priority fees and MEV |
| Fee burn | None for Bitcoin | Ethereum burns the base fee under EIP-1559. Validators keep priority fees and MEV |
| Cost structure | Hardware depreciation, power, hosting, pool fees | Capital locked (opportunity cost), infrastructure, commissions |
| Loss events | Stale or orphaned blocks, downtime | Slashing, inactivity penalties, forced exit |
| Liquidity | Mined coins are immediately transferable | Unbonding or exit queues delay access to staked principal |

#### Mining Pool Payout Models

| Model | Mechanics | Variability for the miner |
| --- | --- | --- |
| PPS (pay per share) | Fixed payment per valid share, with the pool bearing luck risk | Low. Fees often excluded from payout |
| FPPS (full pay per share) | PPS plus a share of expected transaction fees | Low |
| PPLNS (pay per last N shares) | Payout only when the pool finds a block, proportional to recent shares | High. Depends on pool luck |
| Solo mining | The miner keeps the whole block reward if it wins a block | Very high. No pool operator |

The payout model matters for the revenue recognition analysis. Fixed-rate models support a cleaner day-by-day measurement, and block-contingent models strengthen the case for applying a variable consideration constraint.

#### Staking Models

| Model | Description | Accounting and control questions |
| --- | --- | --- |
| Solo validator | The entity runs validators and holds keys | Entity controls principal and rewards. Slashing risk sits with the entity |
| Delegated staking | Tokens are delegated to a validator while the delegator keeps ownership | Delegator typically earns rewards net of validator commission. Control of principal usually stays with the delegator |
| Custodial or exchange staking | A custodian stakes customer tokens | Principal versus agent. Safeguarding obligations. Customer versus entity ownership |
| Staking-as-a-service | The provider operates validators for clients for a fee or commission | Revenue is the fee (net) or gross rewards (principal). Contract terms decide |
| Liquid staking | Depositor receives a receipt token (e.g., a rebasing or value-accruing token) representing staked tokens plus rewards | Derecognition of the original token. Classification of the receipt token |
| Restaking | Staked assets or receipt tokens are re-used to secure additional services | Layered slashing risk and reward streams |

#### DeFi Primitives and Revenue Sources

| Primitive | How a participant earns | Typical receipt or position |
| --- | --- | --- |
| Automated market maker (AMM) liquidity provision | Share of trading fees, plus incentive tokens | LP token or NFT position |
| Lending protocols | Interest from borrowers | Interest-bearing receipt token (e.g., rebasing balance) |
| Yield farming or liquidity mining | Governance or reward tokens emitted by the protocol | Reward token, claimable or auto-distributed |
| Liquid staking | Staking rewards embedded in the receipt token | Liquid staking token |
| Stablecoin yield and savings modules | Protocol-set savings rates | Savings receipt token |
| Protocol operation (front-end operators, foundations, DAOs) | Protocol fees, treasury yield | Fee revenue and treasury tokens |
| Airdrops | Free distribution of tokens to qualifying wallets | New tokens received |
| Bridges and wrapped tokens | Fees for cross-chain transfers | Wrapped token claims |

**Constant-product AMM math.** For a pool with reserves $x$ and $y$ and invariant $k$:

$$x \cdot y = k$$

If the price of asset $x$ in terms of $y$ changes by a factor $r$ relative to deposit time, the value of an LP position relative to simply holding the two assets (before fees) is:

$$\frac{V_{LP}}{V_{HODL}} = \frac{2\sqrt{r}}{1+r}$$

The shortfall relative to holding is called **impermanent loss**. It is a loss relative to holding, not a separate accounting event.

---

### Accounting Framework for Crypto Assets

#### ASU 2023-08: Crypto Assets at Fair Value (ASC 350-60)

**Scope.** An asset is in scope only if all of the following are met:

1. It meets the definition of an intangible asset in the Codification glossary.
2. It does not provide enforceable rights to, or claims on, underlying goods, services, or other assets.
3. It is created or resides on a distributed ledger based on blockchain or similar technology.
4. It is secured through cryptography.
5. It is fungible.
6. It was not created or issued by the reporting entity or its related parties.

**Measurement and presentation.**

- Initial recognition follows the source transaction (mining or staking receipts are measured under the revenue or other guidance applied).
- Subsequent measurement is at fair value under ASC 820 each reporting period, with remeasurement gains and losses in net income.
- Crypto assets at fair value are presented separately from other intangible assets on the balance sheet. Remeasurement gains and losses are presented separately from changes in the carrying amount of other intangibles in the income statement.
- Cash flow presentation depends on purpose. Crypto assets received as noncash consideration and converted nearly immediately into cash generally flow through operating activities. Crypto assets held for investment are generally investing. Noncash receipts are disclosed as supplemental noncash information.
- Fair value normally uses quoted prices in the principal market (the market with the greatest volume and level of activity), typically Level 1 for actively traded tokens. A principal market must be identified and applied consistently, including the time-of-day and time-zone convention for cut-off.
- Contractual restrictions on sale are considered in fair value only when they are a characteristic of the asset rather than of the holder (ASC 820-10-35-2B). Protocol lock-ups and unbonding periods require judgment on that point.

**Disclosures.** For significant holdings, the entity discloses name, cost basis, fair value, and number of units. It also discloses restrictions (including pledged collateral and contractual sale restrictions) and, annually, a roll-forward of activity in the period. Disclosures also cover the method used to determine cost basis (such as specific identification, FIFO, or average cost) and gains and losses on dispositions.

**Transition and effective date.** Effective for fiscal years beginning after December 15, 2024, with early adoption permitted. Adopters record a cumulative-effect adjustment to opening retained earnings at the start of the year of adoption. Most calendar-year entities adopted in fiscal 2025.

#### Contrast with the Pre-Adoption Model

| Topic | Before ASU 2023-08 (indefinite-lived intangible, ASC 350-30) | After ASU 2023-08 |
| --- | --- | --- |
| Carrying amount | Cost less impairment | Fair value |
| Price increases | Not recognized until sale | Recognized in net income as they occur |
| Price decreases | Impairment at the lowest observable price during the period, with no reversal | Recognized in net income, and reversed through later gains |
| Earnings volatility | Asymmetric (losses only until sale) | Symmetric |
| Balance sheet | Often far below fair value | Fair value |

#### IFRS Treatment

IFRS has no crypto-specific standard. The IFRS Interpretations Committee's June 2019 agenda decision concluded that holdings of cryptocurrencies that meet the definition of an intangible asset (not cash or a financial asset) are generally accounted for under **IAS 38** (cost less impairment, or revaluation through OCI only where an active market exists) or, for holders who sell them in the ordinary course of business, **IAS 2** (inventory, with commodity broker-traders measuring at fair value less costs to sell through profit or loss). Mining and staking income recognition under IFRS is more varied (IFRS 15, IAS 20 by analogy, or other income), and entities must disclose their policy and judgments. Monitor IASB activity on crypto-related projects [Verify current status].

#### Custody and SAB 122

SEC Staff Accounting Bulletin 121 required entities safeguarding crypto assets for others to record a liability and a matching asset at fair value. SAB 122, issued January 23, 2025, rescinded SAB 121. Entities now consider loss contingency guidance (ASC 450-20, or IAS 37 for IFRS reporters) for safeguarding obligations and continue to provide disclosures about custody arrangements and risks. Custodial staking by an exchange or custodian should be analyzed for who controls the assets and bears slashing risk.

#### Classification Framework

```mermaid
flowchart TD
    A["Tokens received from mining, staking, or DeFi activity"] --> B{"Does the entity provide a service to an identifiable customer in exchange for the tokens?"}
    B -- "Yes: hash power to a pool operator, hosting, staking as a service" --> C["ASC 606: noncash consideration measured at fair value at contract inception"]
    B -- "No or no clear customer: solo mining, protocol issuance, airdrops, incentive emissions" --> D{"Policy election"}
    D --> E["ASC 606 by analogy, recognizing revenue when control is obtained"]
    D --> F["Other income or gain at fair value when control is obtained"]
    C --> G{"Is the received token in scope of ASC 350-60?"}
    E --> G
    F --> G
    G -- "Yes: no enforceable claim on an underlying asset, not issued by the entity or related parties" --> H["Crypto asset at fair value with remeasurement in net income"]
    G -- "No: receipt token, wrapped token, stablecoin with redemption rights, or entity-issued token" --> I["Evaluate other GAAP: financial asset, derivative under ASC 815, ASC 310, equity method or other"]
```

---

### Mining

#### Revenue Recognition

**Common ASC 606 analysis for pool mining.**

1. **Contract.** The miner and the pool operator have an enforceable arrangement under the pool's terms of service. Either party can usually terminate at any time without compensation, so the contract term is often assessed as a single day (24 hours), renewing continuously.
2. **Customer.** The pool operator is the customer. The miner is providing computing power as an output of its ordinary activities.
3. **Performance obligation.** Providing hash computation to the pool. This is typically a single performance obligation satisfied over time, with each day's service being distinct.
4. **Transaction price.** Consideration is crypto, a noncash form. It is measured at fair value at contract inception (ASC 606-10-32-21). The amount depends on the payout formula, pool fees, and the block reward and transaction fees earned by the pool. Under block-contingent payout formulas, variable consideration constraints (ASC 606-10-32-11) are assessed.
5. **Timing.** Revenue is recognized as the computing power is provided, which is the day the service is delivered, not when coins are withdrawn from the pool.
6. **Pool fees.** Fees retained by the pool operator generally reduce the transaction price. Some entities present them as a cost of revenue instead. Disclose the policy and apply it consistently.

**Alternative policies.**

- **Solo mining.** No customer exists. Entities may apply ASC 606 by analogy or recognize other income when a block is won and the reward is controlled.
- **Hosting.** If the entity hosts third-party machines, hosting fees are ASC 606 revenue, usually recognized over time. Power pass-through arrangements raise principal versus agent questions.
- **Power sales and demand response credits.** Where a miner curtails power or sells excess energy, the income is typically revenue or other income depending on whether it is an ordinary output of the business.
- **Orphaned or stale blocks.** Rewards that are later invalidated by the network are not earned and should be reversed or never recognized.

#### Costs, Assets, and Related Instruments

- **Mining machines** are PP&E under ASC 360, depreciated over estimated useful lives (often two to five years), with impairment tested when indicators arise (e.g., sharp price declines, hashprice compression after a halving, rising network difficulty).
- **Prepayments and deposits** for machines not yet delivered are assessed for recoverability, particularly with unfavorable supplier credit.
- **Power contracts** may contain embedded derivatives. The normal purchases and normal sales scope exception under ASC 815 may apply.
- **Forward sales, hedges, and bitcoin-collateralized borrowings** need ASC 815, ASC 470, and disclosure review. Pledged crypto remains on balance sheet with restrictions disclosed.
- **Cost-flow assumption** for dispositions (specific identification, FIFO, or average cost) must be consistent and supported by tax-lot records.

#### Expected-Revenue Model

Reasonableness of reported mining revenue can be tested against network data.

$$R_{exp} = \frac{H_m \cdot U}{H_n} \times B \times (S + F) \times (1 - f_{pool}) \times P$$

Here $H_m$ is miner hash rate, $U$ is uptime fraction, $H_n$ is network hash rate, $B$ is blocks per day (about 144 for Bitcoin), $S$ is block subsidy, $F$ is average fees per block, $f_{pool}$ is the pool fee rate, and $P$ is the token price used for measurement.

Power consumption can be tested against hash rate and efficiency:

$$E_{MWh/day} = \frac{H_m \cdot \eta \cdot U \cdot 24}{10^{6}}$$

with $H_m$ in TH/s and $\eta$ the fleet efficiency in J/TH.

#### Worked Example: Daily Mining Economics

**Example**

Assume the following for one day:

- Network hash rate is 800 EH/s. The miner operates 8 EH/s at full uptime (a 1% network share).
- Bitcoin produces 144 blocks per day. Each block pays a 3.125 BTC subsidy plus an average of 0.25 BTC in fees (3.375 BTC per block).
- The pool charges a 2% fee, deducted from the payout. The BTC price at contract inception is $100,000 for the whole day.
- Fleet efficiency is 20 J/TH. Power costs $40 per MWh.
- Fleet cost is $120,000,000 (8,000,000 TH at $15 per TH), depreciated straight-line over four years.

**Step 1. Production.**

Network daily issuance is $144 \times 3.375 = 486$ BTC. The miner's gross share is $486 \times 1\% = 4.86$ BTC. The pool fee is $4.86 \times 2\% = 0.0972$ BTC, leaving 4.7628 BTC received.

**Step 2. Revenue.**

| Item | BTC | USD |
| --- | --- | --- |
| Gross share of block rewards and fees | 4.8600 | $486,000 |
| Pool fee (2%) | (0.0972) | ($9,720) |
| **Net revenue** | **4.7628** | **$476,280** |

**Step 3. Costs.**

Fleet power draw is $8{,}000{,}000 \text{ TH/s} \times 20 \text{ J/TH} = 160{,}000{,}000$ W, or 160 MW. Daily energy is $160 \times 24 = 3{,}840$ MWh, so power cost is $3{,}840 \times 40 = \$153{,}600$. Daily depreciation is $\$120{,}000{,}000 / 4 / 365 \approx \$82{,}192$.

**Output**

| Line | USD |
| --- | --- |
| Net mining revenue | $476,280 |
| Electricity | ($153,600) |
| Depreciation | ($82,192) |
| **Operating margin** | **$240,488** |
| Power-only cost per BTC | about $32,250 |
| Fully loaded cost per BTC (power plus depreciation) | about $49,500 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-labelledby="mine-title">
<title id="mine-title">Daily Mining Economics for an 8 EH/s Fleet (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a202c">Daily Mining Economics for an 8 EH/s Fleet (svg_diagram)</text>
<text x="20" y="68" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Gross revenue</text>
<rect x="200" y="50" width="480" height="26" fill="#2b6cb0" />
<text x="688" y="68" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 486,000</text>
<text x="20" y="108" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Pool fee (2%)</text>
<rect x="200" y="90" width="9.6" height="26" fill="#dd6b20" />
<text x="218" y="108" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 9,720</text>
<text x="20" y="148" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Net revenue</text>
<rect x="200" y="130" width="470.4" height="26" fill="#4299e1" />
<text x="678" y="148" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 476,280</text>
<text x="20" y="188" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Electricity</text>
<rect x="200" y="170" width="151.7" height="26" fill="#dd6b20" />
<text x="360" y="188" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 153,600</text>
<text x="20" y="228" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Depreciation</text>
<rect x="200" y="210" width="81.2" height="26" fill="#dd6b20" />
<text x="290" y="228" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 82,192</text>
<text x="20" y="268" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Operating margin</text>
<rect x="200" y="250" width="237.5" height="26" fill="#38a169" />
<text x="446" y="268" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">USD 240,488</text>
<text x="20" y="293" font-family="Arial, sans-serif" font-size="11" fill="#4a5568">Assumes 800 EH/s network, 3.375 BTC per block, BTC at USD 100,000, 20 J/TH, USD 40 per MWh.</text>
</svg>

**Journal entry and remeasurement (ASU 2023-08 adopter).**

| Date and event | Debit | Credit |
| --- | --- | --- |
| Day 1: record net revenue at inception-date fair value | Crypto assets $476,280 | Mining revenue $476,280 |
| Month-end: BTC price is $110,000, so the 4.7628 BTC is worth $523,908 | Crypto assets $47,628 | Remeasurement gain on crypto assets $47,628 |

**Contrast under the pre-adoption impairment model.** If the lowest BTC price while the coins were held was $90,000, the entity would record an impairment of $4.7628 \times (100{,}000 - 90{,}000) = \$47{,}628$. A later recovery to $110,000 would not reverse the impairment, and the gain would be recognized only on sale.

**Halving sensitivity.** The subsidy-based portion of revenue falls by 50% at each halving (expected next around 2028, with the date depending on actual block times [Inference]), while hashprice, fees, price, and efficiency determine whether margins hold. Impairment indicators and useful-life estimates for machines should be refreshed around halvings.

---

### Staking

#### Recognition and Measurement Issues

**Revenue or other income.** No authoritative model exists. Common policies:

- **ASC 606 service model.** The validator provides validation services, with the network (or delegators) as the customer and rewards as noncash consideration at fair value when earned.
- **ASC 606 by analogy or other income.** Rewards are recognized at fair value when the entity obtains control, with no customer identified.
- **Staking-as-a-service providers** recognize fees or commissions under ASC 606 and consider principal versus agent.

**Timing.** Consensus-layer rewards accrue on the validator balance and, after the Shapella upgrade (April 2023), are periodically swept to a withdrawal address. Execution-layer rewards (priority fees and MEV) are paid to a fee recipient address at block production. A common policy is to recognize rewards when earned and controlled, valuing them at fair value on the date control is obtained. Whether control exists at accrual or at sweep is a judgment, and the policy must be consistent [Inference: practice varies].

**Staked principal.** Entities that stake their own tokens generally continue to recognize them as crypto assets measured at fair value, with disclosures about restrictions. Remeasurement gains and losses on principal are not revenue and should be presented separately from staking rewards. If the staked tokens are transferred to a smart contract in a way that surrenders control, derecognition is assessed.

**Lock-ups.** Unbonding periods and exit queues restrict access to principal. Disclose them. Evaluate under ASC 820 whether the restriction is a characteristic of the asset. Balance sheet classification (current versus noncurrent) follows the entity's intent and ability to realize the asset within the operating cycle or twelve months.

**Slashing and penalties.** Slashing events and inactivity penalties reduce the validator balance. The loss is recognized in earnings when incurred. The magnitude depends on the protocol version and network conditions [Verify for the network and period]. Contractual indemnities to clients are separate contingencies under ASC 450.

**Principal versus agent for custodial and service providers.** The entity is a principal if it controls the rewards before they are transferred to the client. It is an agent, recording only its commission, if it arranges for another party to earn them. Indicators include which party bears slashing risk, who sets reward terms, and who controls the keys.

**Liquid staking.** The depositor gives up tokens and receives a receipt token. Competing views exist:

- The receipt token is a continuation of the original asset (in scope of ASC 350-60 at fair value).
- It is a separate asset whose claim on underlying staked tokens takes it outside ASC 350-60 scope, so other GAAP (such as financial asset or derivative guidance) must be considered.
- Rewards embedded in a value-accruing token are recognized through fair value changes, while rebasing tokens increase the unit count.

[Inference: practice is not settled. Document the policy, scoping rationale, and the fair value source.]

#### Worked Example: Staking Rewards, Slashing, and Service Fees

**Example**

An entity operates 1,000 validators with 32 ETH each, so 32,000 ETH is staked. Assume (for illustration) a 3.0% annual reward rate, an average ETH price of $3,000 at receipt, a month-start price of $3,000, and a month-end price of $3,300.

- Annual rewards: $32{,}000 \times 3.0\% = 960$ ETH, or 80 ETH per month.
- Monthly reward revenue: $80 \times \$3{,}000 = \$240{,}000$.

| Item | Amount |
| --- | --- |
| Staking revenue (80 ETH at receipt-date fair value) | $240,000 |
| Remeasurement gain on reward ETH held at month-end ($80 \times \$300$) | $24,000 |
| Remeasurement gain on staked principal ($32{,}000 \times \$300$) | $9,600,000 |

Revenue is $240,000, and the remaining items are remeasurement gains presented separately from revenue.

**Slashing.** Suppose protocol penalties destroy 1.5 ETH of one validator's balance when the price is $3,000.

| Entry | Debit | Credit |
| --- | --- | --- |
| Record the slashing loss | Loss on slashing and penalties $4,500 | Crypto assets (staked ETH) $4,500 |

**Staking-as-a-service.** A client's validators earn 100 ETH in a month. The provider charges a 10% commission, and the price at receipt is $3,000.

| Conclusion | Revenue presentation |
| --- | --- |
| Agent (client controls rewards) | Commission revenue 10 ETH, or $30,000 |
| Principal (provider controls rewards before transfer) | Gross revenue 100 ETH, or $300,000, with 90 ETH, or $270,000, in cost of revenue |

---

### Decentralized Finance Revenue

#### Core Accounting Questions

1. **Control and derecognition.** When tokens are deposited into a smart contract, does the entity retain control (continue to recognize them), or does it exchange them for a receipt token or claim?
2. **Classification of receipt tokens.** LP tokens, interest-bearing receipt tokens, and wrapped tokens provide a claim on underlying assets, so they may fall outside ASC 350-60. Alternatives include financial assets under other GAAP, investments, or derivatives. The classification decides whether fair value changes reach net income and where income is presented.
3. **Income classification.** Fees, interest-like yield, and incentive tokens may be recorded as revenue (if ordinary output), interest income (if loan-like), or other income or gains.
4. **Timing.** Yield accrues continuously in rebasing and auto-compounding designs. Claim-based designs (such as separately claimable fee accrual or reward tokens) raise the question of when control exists.
5. **Gross versus net.** Trading fees embedded in pool reserves, protocol fees, and gas costs must be presented consistently.
6. **Stablecoins.** Stablecoins with enforceable redemption rights against an issuer may be outside ASC 350-60. Their classification (financial asset, cash equivalent, or other) is a judgment, and regulatory developments such as the US GENIUS Act on payment stablecoins (signed July 2025) may affect analysis [Verify implementation timing].
7. **Own-issued tokens.** Tokens created or issued by the reporting entity or its related parties are excluded from ASC 350-60. Entities holding their own protocol or governance tokens in treasury need a separate policy, and the tokens may carry no recognized cost basis.
8. **Consolidation.** Foundations, development companies, and DAOs may be variable interest entities, and consolidation analysis under ASC 810 can bring protocol treasuries onto an entity's books.

#### Worked Example: Liquidity Provision

**Example**

An entity deposits 10 ETH and 30,000 USDC into a constant-product pool when ETH is $3,000 (position value $60,000, with $k = 10 \times 30{,}000 = 300{,}000$). ETH later rises to $4,500 (so $r = 1.5$), and the position has earned a $1,200 fee share that is separately claimable.

**Step 1. Pool rebalancing.**

New reserves satisfy $y/x = 4{,}500$ and $xy = 300{,}000$:

$$x = \sqrt{\frac{300{,}000}{4{,}500}} \approx 8.165 \text{ ETH}, \qquad y = \frac{300{,}000}{8.165} \approx 36{,}742$$

Position value is $8.165 \times 4{,}500 + 36{,}742 \approx \$73{,}485$.

**Step 2. Compare with holding.**

Holding the original 10 ETH and 30,000 USDC would be worth $10 \times 4{,}500 + 30{,}000 = \$75{,}000$. Impermanent loss is:

$$\frac{2\sqrt{1.5}}{1+1.5} - 1 \approx -2.02\%$$

**Output**

| Component | Amount |
| --- | --- |
| Price effect on the ETH leg ($10 \times \$1{,}500$) | +$15,000 |
| Impermanent loss | ($1,515) |
| Fee share earned | +$1,200 |
| **Total change versus the $60,000 deposit** | **+$14,685** |
| Net result versus simply holding | ($315) |

**Journal entries (illustrative, assuming the LP position is measured at fair value through net income).**

| Event | Debit | Credit |
| --- | --- | --- |
| Deposit: exchange assets for the LP position | LP position $60,000 | ETH $30,000; USDC $30,000 |
| Period-end: remeasure position to $73,485 | LP position $13,485 | Gain on LP position $13,485 |
| Period-end: record claimable fees | Fees receivable (or crypto asset) $1,200 | Fee income $1,200 |

If the position is instead treated as a financial instrument carried at amortized cost or under another model, the entries and the volatility of earnings differ. Document the scoping conclusion.

#### Lending Example

An entity supplies 100,000 USDC to a lending protocol at an assumed 4% annual rate and receives an interest-bearing receipt token whose balance increases over time. Monthly yield is $100{,}000 \times 4\% / 12 \approx \$333$.

| Entry | Debit | Credit |
| --- | --- | --- |
| Accrue monthly yield | Receipt token (or loan receivable) $333 | Interest or yield income $333 |

Whether the arrangement is a loan (ASC 310 and ASC 835-30 interest recognition), a deposit, or a crypto asset position depends on legal rights and the protocol's terms. The borrower side involves collateral rules, overcollateralization, and liquidation risk, and liquidation events create realized losses.

#### Incentive Tokens and Airdrops

- Protocols often emit governance tokens to liquidity providers. If a provider claims 1,000 tokens in a month when each is worth $2.00, it records $2,000 of income at fair value when control is obtained, and the tokens are then measured under the applicable crypto asset model.
- Airdrops are generally recognized when the entity obtains control, at fair value, as other income or revenue depending on policy. Tokens received with vesting or claim restrictions need a control and valuation analysis.
- Incentive tokens received in an arm's-length exchange for providing services may qualify as ASC 606 noncash consideration.

#### Protocol-Side Revenue

Entities that operate protocol front ends or services record fee revenue under ASC 606 where they provide a service. For protocols and DAOs, analysts distinguish:

$$\text{Net protocol revenue} = \text{Gross fees} - \text{Fees paid to liquidity providers} - \text{Incentive emissions at fair value}$$

Reported "revenue" that ignores emissions can overstate the sustainable economics (a distinction sometimes described as "real yield" versus subsidized yield).

---

### Presentation, Disclosure, and Metrics

| Area | Typical content |
| --- | --- |
| Income statement | Mining, staking, or fee revenue separated from remeasurement gains and losses, impairment (for pre-adoption periods), and slashing losses |
| Balance sheet | Crypto assets at fair value separate from other intangibles. Restricted or pledged holdings disclosed. Safeguarding obligations if applicable |
| Cash flows | Noncash receipts as supplemental noncash information. Operating versus investing classification by purpose |
| Key judgments | Customer identification, principal-agent conclusions, timing of control, scoping of receipt tokens, principal market selection |
| Non-GAAP | Adjusted EBITDA that excludes fair value changes must follow SEC non-GAAP rules and reconcile to GAAP |
| Operating metrics | Hash rate, uptime, coins produced, coins held, cash cost per coin, staked balance, average reward rate, share of rewards from execution versus consensus layer |
| Risk disclosures | Protocol and smart contract risk, slashing, custody and key management, regulatory change, concentration in one network |

---

### Tax Considerations

- **Mining.** Coins received are gross income at fair market value when dominion and control are obtained (IRS Notice 2014-21). Self-employment tax may apply if the activity is a trade or business. Basis equals the amount included in income.
- **Staking.** IRS Revenue Ruling 2023-14 treats staking rewards as gross income in the year the taxpayer gains dominion and control, at fair market value then. Subsequent sales create capital gain or loss. Recent IRS guidance addresses staking by certain trusts holding crypto [Verify current guidance].
- **Airdrops and forks.** Revenue Ruling 2019-24 treats received tokens as ordinary income when dominion and control are obtained.
- **DeFi.** Tax treatment of liquidity provision, wrapped tokens, and liquid staking tokens is unsettled. Deposits may be taxable exchanges or non-taxable contributions depending on analysis, so facts and counsel input matter.
- **Reporting.** Broker reporting on Form 1099-DA applies to sales beginning with the 2025 tax year, with cost basis reporting phased in afterward. The rule extending broker reporting to DeFi was repealed by Congress in April 2025 [Verify scope and dates].
- **Book-tax differences.** Fair value remeasurement under ASU 2023-08 creates differences between book income and taxable income. Deferred taxes arise on unrealized gains and losses. Corporate alternative minimum tax rules interact with financial statement income [Verify current guidance].

---

### Regulatory and Enforcement Landscape

- **SEC Division of Corporation Finance staff statements** in 2025 stated that certain proof-of-work mining activities, certain protocol staking activities, and certain liquid staking activities do not involve the offer and sale of securities under the described facts. Staff statements are not rules and are not binding on the SEC, courts, or other agencies [Verify current status and any later rulemaking].
- **Enforcement trends.** The SEC's 2023 settlement with Kraken over a staking program was followed by dismissal of several crypto enforcement actions in 2025 [Verify]. Fraud, misrepresentation, and unregistered offering theories continue to be pursued alongside criminal cases.
- **Stablecoin and market structure legislation** is evolving, which affects classification of stablecoin positions and DeFi front-end operators [Verify].
- **Sanctions and AML.** DeFi interfaces, mixers, and bridges raise OFAC and AML considerations. Obligations vary by role and jurisdiction.
- **Securities law for token incentives.** Distributions of tokens by an issuer can raise securities law questions independent of accounting treatment.

---

### Forensic Accounting Perspective

#### Why This Area Is High Risk

- **Self-custody and key control.** Ownership of assets depends on keys. Reported balances can be fictitious, double-counted, or controlled by a third party.
- **Pseudonymity.** On-chain addresses do not name owners, so ownership must be established by signed messages, custodian confirmations, or exchange records.
- **Noncash valuation.** Revenue and gains depend on price source, timing convention, and principal market choice.
- **Complex receipt tokens.** Scoping and valuation judgments allow aggressive classification.
- **Circular value.** Related-party tokens used as collateral, liquidity, or treasury assets can inflate balance sheets and revenue.
- **Incentive-driven reporting.** Management compensation tied to coins produced, assets under management, or protocol metrics invites manipulation.

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Mining revenue | Reported coins exceed what hash rate, uptime, and network share can produce | Overstated revenue or unrecorded purchases presented as production |
| Power and hosting | Electricity consumption inconsistent with claimed hash rate (too low or too high) | Fictitious production or hidden capacity |
| Cloud mining and "guaranteed returns" | Fixed returns, referral rewards, and payouts funded by new deposits | Ponzi structure |
| Staking yield | Reported rewards divided by staked balance far above network rates | Unrecorded principal, misreported rewards, or fabricated income |
| Stake ownership | Validator keys or withdrawal addresses controlled by third parties | Assets not owned or encumbered |
| Custodial staking | Customer and entity assets commingled. Rehypothecation of customer tokens | Misappropriation, restatement of liabilities |
| Slashing and penalties | Slashing events not reflected in earnings | Understated losses |
| DeFi yields | Yield sourced from token emissions presented as organic revenue | Quality of earnings overstated |
| TVL or volume | Recursive deposits and wash trading inflate protocol metrics | Misleading disclosures, inflated token price |
| Related-party tokens | Own-issued or affiliated tokens held as principal assets or collateral | Circularity and valuation risk |
| Pricing | Valuation based on a thinly traded venue, shifting sources, or timestamps that favor gains | Earnings management |
| Receipt token scoping | Aggressive classification that avoids fair value losses or accelerates gains | Biased earnings |
| Smart contract and oracle risk | No reserve for exploits, depegs, or oracle manipulation | Unrecognized losses |
| Proof of reserves | Reserve attestations without liability data or independent verification | False assurance |
| Controls | Single-person key control, no multi-signature or segregation | Theft and fraud exposure |

#### Quantitative Tests

**Staking yield reasonableness.**

$$\text{Implied APR} = \frac{\text{Rewards earned}}{\text{Average staked balance}} \times \frac{365}{\text{days in period}}$$

Compare to the network's observable reward rate for the period. For the worked staking example, $960/32{,}000 = 3.0\%$ matches the assumed rate, and a result far above it would require an explanation.

**Mining production reasonableness.** Recompute $R_{exp}$ from the formula above using on-chain network data, pool statements, and uptime logs. In the worked mining example, the expected net production of 4.7628 BTC per day is compared with coins received in pool payout reports and on-chain deposits.

**Net protocol revenue** (formula above) separates fee income from subsidized emissions.

**Cost per coin.**

$$\text{Cash cost per coin} = \frac{\text{Power} + \text{Hosting} + \text{Pool fees} + \text{Other cash costs}}{\text{Coins produced}}$$

Compare to peers and to the entity's own disclosures.

#### Forensic Procedures

1. **Establish wallet ownership.** Obtain signed-message proofs or custodian confirmations for each address. Reconcile the wallet inventory to the general ledger at period-end, including addresses added or retired during the period.
2. **Reconcile on-chain activity.** Trace inflows and outflows of rewards, pool payouts, and transfers using block explorers and blockchain analytics. Identify transfers to affiliates, exchanges, and mixers.
3. **Mining revenue testing.** Recompute daily revenue from pool statements, payout formulas, hash rate logs, and price data. Test cut-off around the contract inception convention and handling of orphaned blocks.
4. **Power and capacity corroboration.** Compare utility invoices, metering data, and hosting contracts to claimed fleet size. Physically observe or independently confirm machine counts where practical.
5. **Validator inventory.** Obtain validator indices and public keys. Confirm balances, withdrawal credentials, reward history, and slashing events from beacon chain data.
6. **Staking cut-off and timing.** Test when rewards were recognized relative to accrual, sweep, and fee recipient receipts. Confirm the policy was applied consistently.
7. **Principal versus agent review.** Read client agreements and test control of rewards, slashing responsibility, and fee mechanics.
8. **Pricing audit.** Identify the principal market, the price source and timestamp policy, and test a sample of valuation dates. Compare against alternative sources and check for outliers.
9. **Receipt token scoping.** Read protocol documentation and smart contract terms. Test whether the classification and measurement policy is supported and consistently applied.
10. **DeFi position testing.** Reconstruct deposits, withdrawals, fee accrual, and impermanent loss for sampled positions. Verify income cut-off and realized versus unrealized classification.
11. **Related-party and collateral analysis.** Identify tokens issued by affiliates, loans collateralized by such tokens, and circular flows between affiliated wallets and exchanges.
12. **Controls review.** Evaluate key management (multi-signature, hardware security, custody providers), access controls, change management for smart contracts, and third-party SOC reports.
13. **Subsequent events and disclosures.** Review post-period price moves, exploits, depegs, and withdrawal suspensions. Compare disclosures to the ASC 350-60 requirements.
14. **Tax lot and cost basis.** Reconcile the cost-flow method to disposals and the roll-forward disclosure.

#### Enforcement and Litigation Context

The following matters are widely reported and illustrate recurring themes. Verify details against primary sources.

- **Terraform Labs and Terra/Luna.** A stablecoin yield program (Anchor) offered rates near 20% that depended on subsidies and new deposits, and the SEC pursued claims of misrepresentation. A reported settlement in 2024 exceeded $4 billion.
- **Celsius Network.** A crypto lender offering yield on customer deposits collapsed in 2022. Its former chief executive pleaded guilty to fraud charges in 2023.
- **FTX and Alameda Research.** Customer assets were allegedly misappropriated, and an affiliated exchange token was used as collateral and as a balance sheet asset. The founder was convicted in 2023.
- **Kraken staking program.** The SEC's 2023 settlement over a staking service, followed by later dismissal of other crypto enforcement matters in 2025, shows how enforcement positions on staking changed.

---

### Common Pitfalls

- Treating remeasurement gains on staked principal or mined coins as operating revenue.
- Recognizing mining revenue at withdrawal from the pool rather than as computing power is provided.
- Measuring noncash consideration at a price other than the contract-inception fair value without a documented policy.
- Using different price sources or time-of-day conventions across periods.
- Recognizing staking rewards at inconsistent points (accrual in some periods, sweep in others).
- Presenting gross rewards for custodial or service arrangements where the entity is an agent.
- Omitting slashing, penalties, and protocol losses from earnings.
- Assuming receipt tokens, wrapped tokens, and stablecoins fall inside ASC 350-60 without a documented scoping analysis.
- Treating incentive-token emissions as sustainable revenue in analytical comparisons.
- Ignoring depreciation and impairment of mining machines around halving events.
- Relying on proof-of-reserves reports that exclude liabilities.
- Overlooking related-party tokens, collateral loops, and consolidation of DAO or foundation treasuries.
- Applying pre-adoption guidance to periods after adoption, or mixing cost-flow methods.

---

**Conclusion**

Mining, staking, and DeFi revenue share a common structure: a participant provides computation, capital, or liquidity and receives volatile noncash tokens. US GAAP measures in-scope tokens at fair value under ASC 350-60, while revenue recognition for the receipt itself relies on ASC 606 where a customer exists and on policy elections where it does not. Mining is the most developed (pool operator as customer, daily contracts, noncash consideration at inception-date fair value). Staking and DeFi require more judgment on timing, control, principal versus agent, and scoping of receipt tokens. For forensic work, the priorities are proving ownership and control of wallets and keys, recomputing production and yield from on-chain and operational data, challenging price sources and classification choices, separating fee income from subsidized emissions, and tracing related-party and circular token flows. Standards, regulation, and tax guidance continue to change, so confirm current requirements for any specific engagement.

**Related Topics**

- ASC 350-60 crypto asset scope, fair value measurement, and disclosure roll-forwards
- ASC 606 noncash consideration and variable consideration constraints
- Principal versus agent analysis for custodial and staking services
- ASC 815 and ASC 820 for DeFi receipt tokens and embedded derivatives
- Consolidation of DAOs, foundations, and protocol treasuries under ASC 810
- Stablecoin accounting, reserves, and redemption rights
- Mining asset impairment (ASC 360) and halving analysis
- Blockchain analytics, address attribution, and on-chain tracing
- Proof-of-reserves and attestation limitations
- Crypto custody controls, SOC reporting, and key management
- Tax treatment of mining, staking, airdrops, and DeFi (including Form 1099-DA reporting)
- Fraud schemes in crypto lending, yield products, and cloud mining