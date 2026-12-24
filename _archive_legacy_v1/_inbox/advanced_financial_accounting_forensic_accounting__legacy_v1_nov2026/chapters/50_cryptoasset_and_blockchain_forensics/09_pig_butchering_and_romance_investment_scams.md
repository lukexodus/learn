## Pig Butchering and Romance Investment Scams


### Definition and Scope

**Pig butchering** (from the Chinese *sha zhu pan*, 杀猪盘) is a long-con fraud typology. A perpetrator builds a relationship or trust over days to months, then steers the victim into funding a counterfeit investment platform, usually with cryptoassets. The "fattening" phase is the cultivation of trust and apparent profits. The "slaughter" is the extraction of as much capital as possible before the platform becomes inaccessible. Many practitioners now say **romance baiting** to avoid the victim-blaming connotation of the original term. Law enforcement frameworks generally file the activity under **cryptocurrency investment fraud**.

The typology sits at the intersection of four disciplines:

| Discipline | Relevance |
| --- | --- |
| Fraud examination | Social-engineering lifecycle, victim interviews, evidence preservation |
| Blockchain forensics | Address clustering, transaction tracing, entity attribution |
| Forensic accounting | Loss quantification, flow-of-funds reconstruction, restitution and recovery modeling |
| AML/financial-crime compliance | Mule-account detection, VASP controls, suspicious activity reporting |

**Distinguishing features versus related schemes**

| Scheme | Distinguishing feature |
| --- | --- |
| Classic romance scam | Emotional pretext for direct gifts or "emergency" payments; no investment product |
| Ponzi scheme | Returns paid from new investor capital; the operator is typically a real, identifiable entity soliciting many investors |
| Pump-and-dump | Real tradable asset whose price is manipulated |
| Advance-fee fraud | Victim pays fees to unlock a promised sum |
| **Pig butchering** | Relationship-led, victim-by-victim targeting; fabricated trading platform showing fake balances; funds are stolen on deposit rather than invested |

In the fabricated-platform model, the displayed balances are database entries, not assets. Forensic loss analysis therefore must not treat them as victim wealth.

### Scale and Recent Developments (as of November 2026)

Figures below come from different publishers using different methodologies and should not be summed. Behavior and figures may be revised in later reports.

- **FBI IC3 2025 report:** The FBI's Internet Crime Complaint Center logged 181,565 cryptocurrency-related complaints in 2025, with reported losses of $11.366 billion, a 22\% increase from 2024. Cryptocurrency investment fraud accounted for $7.2 billion of those losses, and crypto appeared in 72% of investment fraud transactions. [theblock](https://www.theblock.co/amp/post/397134/fbi-says-crypto-related-fraud-losses-hit-record-11-4-billion-in-2025-with-seniors-bearing-the-brunt)[crypto](https://crypto.jobs/news/fbi-reports-11-3-billion-in-crypto-fraud-losses-as-industry-faces-workforce-trust-challenge)
- **Average severity:** The average reported crypto-related loss was $62,604, and 18,589 victims lost more than $100,000. [whale-alert](https://whale-alert.io/stories/b1a2016f1ef697/FBI-Americans-lost-112B-to-crypto-fraud-in-2025-as-investment-scams-and-AI-enabled-schemes-surge)
- **Victim unawareness:** The FBI notified 3,780 victims of crypto investment fraud in 2025, and 78% of them did not realize they were being scammed. [fox6now](https://www.fox6now.com/news/crypto-fraud-tops-fbis-annual-crime-report-americans-lose-billions-scams)
- **Intervention:** Operation Level Up has notified over 8,000 victims and helped prevent more than $500 million in losses, including $225.9 million in 2025. The IC3 Recovery Asset Team initiated 3,900 Financial Fraud Kill Chain actions against $1.164 billion in attempted theft and froze $679 million, a 58% success rate. [decrypt](https://decrypt.co/?p=363486)[theblock](https://www.theblock.co/amp/post/397134/fbi-says-crypto-related-fraud-losses-hit-record-11-4-billion-in-2025-with-seniors-bearing-the-brunt)
- **Crypto ATMs:** The IC3 logged 13,460 complaints involving crypto ATMs and kiosks, with $389 million in losses. [theblock](https://www.theblock.co/amp/post/397134/fbi-says-crypto-related-fraud-losses-hit-record-11-4-billion-in-2025-with-seniors-bearing-the-brunt)
- **AI uplift:** Chainalysis reported that scams with on-chain links to AI vendors earned about $3.2 million per operation versus $719,000 for those without such links. [infosecurity-magazine](https://www.infosecurity-magazine.com/news/impersonation-fraud-record-17bn/)
- **Cumulative estimates:** University of Texas researchers estimated that pig butchering scams have netted at least $75.3 billion since January 2020. [Inference: such estimates carry wide uncertainty because they depend on address-attribution coverage.] [blockeden](https://blockeden.xyz/blog/2026/01/28/crypto-laundering-82-billion-chainalysis-huione-north-korea-crime)
- **Enforcement posture:** In November 2025 the U.S. government announced the Scam Center Strike Force to dismantle Southeast Asian networks behind crypto-related fraud and pig butchering. [thehackernews](https://thehackernews.com/2026/01/tudou-guarantee-marketplace-halts.html?m=0)

### Scheme Lifecycle

```mermaid
flowchart TD
    A["Initial contact: unsolicited message or social/dating platform"] --> B["Relationship cultivation over days to weeks"]
    B --> C["Investment topic introduced: claimed expertise or insider access"]
    C --> D["Onboarding to counterfeit trading platform"]
    D --> E["Small deposit and successful test withdrawal"]
    E --> F["Escalating deposits; fabricated gains displayed"]
    F --> G{"Victim attempts large withdrawal?"}
    G -->|No| F
    G -->|Yes| H["Obstruction: fees, taxes, verification deposits, account locks"]
    H --> I["Further extraction or abandonment"]
    I --> J["Secondary targeting: fake recovery services"]
```

| Phase | Typical objective | Forensic artifacts |
| --- | --- | --- |
| Contact | Open a channel on a platform the victim trusts | Message metadata, sender phone numbers, profile images (often stolen) |
| Cultivation | Build trust and emotional dependence | Chat logs on WhatsApp, Telegram, WeChat, LINE, or dating apps; timelines of contact |
| Pivot to investment | Present the "opportunity" as a shared or insider advantage | Messages referencing trading, platforms, or screenshots of profits |
| Onboarding | Move the victim onto the counterfeit platform | Domain, app package or profile, account registration data, wallet addresses |
| Seeding | Create false confidence | Small successful withdrawals (these are paid from other victims' deposits) |
| Escalation | Increase deposited capital | Bank wires, exchange purchases, loans, retirement-account liquidations |
| Obstruction | Prevent withdrawal while extracting more | Messages demanding "taxes," "deposits," or "credit score" fixes |
| Recovery fraud | Re-victimize | Contact from "lawyers," "blockchain recovery experts," or impersonated authorities |

Victims are rarely irrational. The scheme exploits sustained, personalized, multi-week social pressure, which is why reporting is often delayed and why trauma-informed interviewing matters.

### Platform Typologies and Technical Mechanisms

- **Counterfeit exchange or CFD/forex platform:** a web app or mobile front end that mimics a trading venue. It renders balances and P&L from a back-end database, and no real order routing occurs.
- **Fake "liquidity mining" or DeFi pools:** the victim is asked to connect a wallet and sign a token **approval** (an ERC-20 `approve` call granting a spender contract permission to move tokens). The spender contract then drains the stablecoin balance. Forensic indicator: `Approval` events to a contract address followed by `transferFrom` calls.
- **TRON permission manipulation:** on TRON, account **permission updates** (multi-signature configuration changes) can give a third party control of a victim's wallet. Forensic indicator: permission-update transactions preceding transfers.
- **Fake mining, AI "quant" trading, gold/commodity or pre-IPO platforms:** product variants over the same lifecycle.
- **Mobile distribution tricks:** apps distributed outside official stores (sideloaded APKs, enterprise-provisioned iOS builds, TestFlight-style links, web-app wrappers) to evade store review. Forensic indicator: installation source, provisioning profiles, and embedded API endpoints.
- **Deposit-address handling:** platforms may issue per-victim or rotating deposit addresses that feed a pool of collection wallets. Address pools can be enumerated by controlled test requests only under legal authority.
- **Infrastructure:** recently registered domains, content-delivery and hosting layers, and kits of shared front-end code. U.S. Treasury has sanctioned infrastructure providers such as Funnull for their role in supporting these operations.

### Industrial Operating Model

**Compounds and labor.** Many operations run from compounds in Southeast Asia, particularly Myanmar, Cambodia, and Laos, and have spread to other regions. Many workers are trafficking victims held under coercion. Investigators should treat them as potential victims of forced labor, which is relevant to the *Trafficking Victims Protection Act* and non-punishment principles, while still pursuing the organizers.

**Role specialization** (names vary by group):

- Operators and financiers (compound owners, "bosses")
- Chat operators who run scripted conversations, often with translators and AI assistance
- Technical teams for platforms, apps, and domains
- Money-laundering teams (colloquially "water rooms," 水房)
- Payment and mule-account managers
- Enforcers and recruiters

**Supply chain.** Scam operations buy leads, pre-aged social accounts, SIM cards, KYC-bypass identity packages, deepfake services, and laundering capacity as services. Telegram-based **guarantee marketplaces** brokered much of this trade with escrow:

- Huione Guarantee facilitated over $27 billion in goods and services sold through Telegram, primarily to perpetrators of online scams such as pig butchering. [elliptic](https://www.elliptic.co/blog/telegram-dark-markets-expand-to-fill-the-gap-left-by-huione-guarantee)
- Telegram removed channels linked to Huione Guarantee and to Xinbi Guarantee on May 13, 2025. [trmlabs](https://www.trmlabs.com/fr/resources/blog/how-telegrams-ban-on-huione-and-xinbi-has-reshaped-the-guarantee-services-landscape)
- Huione had acquired a 30% stake in Tudou Guarantee in December 2024, and merchants were directed to migrate there. [elliptic](https://www.elliptic.co/blog/telegram-dark-markets-expand-to-fill-the-gap-left-by-huione-guarantee)
- Tudou facilitated a further $14.6 billion before closing in early 2026 under pressure from Chinese law enforcement, and Xinbi had processed about $21 billion to date. [rusi](https://rusi.org/explore-our-research/publications/commentary/multi-billion-dollar-guarantee-marketplaces-exploit-stablecoins-scams)
- A September 9, 2026 report said the U.S. disrupted the Xinbi Guarantee marketplace. [Unverified: operational details beyond the headline were not reviewed.] [therecord](https://therecord.media/us-disrupts-xinbi-guarantee-marketplace-cybercrime)

Marketplace migration is an important forensic pattern. When a venue is disrupted, vendors often reappear on successors using the same or closely related wallet infrastructure, which makes historical address labels reusable.

### Flow of Funds Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 420" width="860" height="420" role="img" aria-labelledby="fof-title">
<title id="fof-title">Pig Butchering Flow of Funds (svg_diagram)</title>
<rect x="0" y="0" width="860" height="420" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Pig Butchering Flow of Funds (svg_diagram)</text>
<rect x="20" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="90" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Victim bank</text>
<text x="90" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">account</text>
<rect x="185" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="255" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Regulated fiat</text>
<text x="255" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">on-ramp exchange</text>
<rect x="350" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="420" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Victim</text>
<text x="420" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">wallet</text>
<rect x="515" y="60" width="140" height="64" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="585" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Scam platform</text>
<text x="585" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">deposit address</text>
<rect x="680" y="60" width="160" height="64" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="760" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Collection and</text>
<text x="760" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">consolidation wallets</text>
<line x1="160" y1="92" x2="183" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="325" y1="92" x2="348" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="92" x2="513" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="655" y1="92" x2="678" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />

<text x="255" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: KYC records</text>

<text x="420" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: victim TXIDs</text>

<text x="585" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: address clustering</text>

<text x="760" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: stablecoin freezes</text>

<line x1="760" y1="124" x2="760" y2="165" stroke="#374151" stroke-width="2" />
<line x1="145" y1="165" x2="760" y2="165" stroke="#374151" stroke-width="2" />
<line x1="145" y1="165" x2="145" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="165" x2="430" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="715" y1="165" x2="715" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="145" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Layering: peel chains,</text>
<text x="145" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">chain-hopping, bridges, swaps</text>
<rect x="305" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="430" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Laundering services: guarantee</text>
<text x="430" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">vendors, OTC desks, CMLNs</text>
<rect x="590" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="715" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Mule and shell-company</text>
<text x="715" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">accounts (fiat legs)</text>
<line x1="145" y1="270" x2="145" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="270" x2="430" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="715" y1="270" x2="715" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="320" width="820" height="64" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="430" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Integration and cash-out: offshore exchanges, OTC settlement, underground banking,</text>
<text x="430" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">real estate, mining operations, casinos, luxury goods</text>

<text x="430" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Blue: victim side | Red: scam infrastructure | Amber: layering | Purple: integration</text>

</svg>

**Stage explanation**

1. **Victim funding.** Funds typically originate from bank wires or card purchases at a regulated exchange, crypto ATMs, or direct peer-to-peer purchases. Source-of-funds analysis often reveals savings drawdowns, retirement-account liquidations, home-equity borrowing, or loans. The fiat leg is the best-documented evidence because regulated institutions hold KYC data.
2. **Deposit.** The victim sends a stablecoin or Bitcoin to an address supplied by the scam platform. **USDT** (Tether, a fiat-referenced stablecoin) on the **TRON** network is widely used because of low fees and high liquidity [Inference: based on common reporting by blockchain-analytics firms; shares vary by period].
3. **Aggregation.** Deposit addresses forward funds to collection wallets, which consolidate balances from many victims.
4. **Layering.** Funds are split, swapped between tokens and chains, routed through bridges, and passed through intermediaries, including vendors on guarantee marketplaces and **Chinese money laundering networks (CMLNs)**, which perform offsetting settlement. The chain of custody frequently leaves the blockchain at this stage, becoming off-chain debt netting.
5. **Integration.** Proceeds surface as real estate, businesses, mining operations, casinos, or luxury assets, often behind shell companies in multiple jurisdictions.

**Peel chain** is a layering pattern in which a large balance is moved through a sequence of addresses, each time "peeling" off a smaller payment and forwarding the remainder to a fresh address. For hop $n$ with input $x_n$, peeled payment $p_n$, and network fee $f_n$:

$$x_{n+1} = x_n - p_n - f_n$$

### Blockchain Forensic Methodology

```mermaid
flowchart LR
    A["Victim intake and evidence preservation"] --> B["Extract wallet addresses and TXIDs"]
    B --> C["Trace to first aggregation point"]
    C --> D["Cluster and label entities"]
    D --> E{"Reaches regulated VASP or stablecoin issuer?"}
    E -->|Yes| F["Freeze request, subpoena, MLAT"]
    E -->|No| G["Continue tracing and monitor addresses"]
    G --> D
    F --> H["Quantify loss and recovery; prepare report"]
```

#### Step 1: Intake and Preservation

- Collect chat exports, screenshots with timestamps, app installation files, URLs, wallet addresses, transaction hashes (TXIDs), bank and exchange statements, and any wire confirmations.
- Preserve originals and record cryptographic hashes (e.g., SHA-256) at acquisition to support chain of custody.
- Record time zones. Blockchain explorers display UTC, while bank statements use local time.

#### Step 2: Identify Victim Transfers

Reconcile every outbound crypto transfer from the victim's wallet or exchange account to a platform-provided address. Record the TXID, network, token contract, amount, and block timestamp.

#### Step 3: Clustering and Labeling

- **Common-input-ownership heuristic (UTXO chains):** addresses spent together as inputs to a single transaction are presumed controlled by the same entity. Exceptions include CoinJoin-style transactions, so false positives are possible.
- **Change-address heuristics:** identify the output returning change to the sender. Reliability varies with wallet software.
- **Account-model behavior (Ethereum/TRON):** shared funding of gas or energy, repeated sweeps to a common recipient, identical contract interactions, and synchronized timing.
- **Deposit-address sweeps:** an address that receives from many victims and forwards in similar-size batches to a common collector is likely a platform deposit address.
- **Labels:** commercial datasets tag exchanges, mixers, sanctioned entities, and scam clusters. Treat labels as investigative leads that need corroboration, and record confidence levels.

#### Step 4: Tracing Methods for Commingled Funds

When a victim's deposit is mixed with other funds in one wallet, a **tracing convention** attributes outflows to sources:

- **FIFO:** earliest funds in are the first out.
- **LIFO:** most recent funds in are the first out.
- **Haircut (pro rata):** every outflow carries a proportional share of every source.
- **Lowest Intermediate Balance Rule (LIBR):** the victim's claim cannot exceed the lowest balance in the account between deposit and the point being traced.

Choice of method is a judgment that courts and parties may contest. Disclose the method, justify it, and run a sensitivity analysis.

For a haircut method with pre-existing balance $B$, victim deposit $D_v$, and outflow $O$:

$$s_v = \frac{D_v}{B + D_v}, \qquad T_v = s_v \cdot O$$

**Example**

Wallet C1 holds a prior balance of 40,000 USDT from other victims. Victim V deposits 85,000 USDT. C1 then sends 100,000 USDT to wallet C2.

```python
from collections import deque
from decimal import Decimal as D

def allocate(lots, outflow, method="FIFO"):
    """lots: list of (source, amount) in arrival order.
    Returns (traced_out, remaining) dictionaries keyed by source."""
    outflow = D(outflow)
    total = sum(a for _, a in lots)
    if outflow > total:
        raise ValueError("Outflow exceeds balance")
    traced, remaining = {}, {}
    if method == "HAIRCUT":
        ratio = outflow / total
        for src, amt in lots:
            traced[src] = traced.get(src, D(0)) + amt * ratio
            remaining[src] = remaining.get(src, D(0)) + amt * (1 - ratio)
        return traced, remaining
    queue = deque(lots) if method == "FIFO" else deque(reversed(lots))
    need = outflow
    while queue:
        src, amt = queue.popleft()
        take = min(amt, need)
        if take:
            traced[src] = traced.get(src, D(0)) + take
        left = amt - take
        if left:
            remaining[src] = remaining.get(src, D(0)) + left
        need -= take
    return traced, remaining

lots = [("Other victims", D(40000)), ("Victim V", D(85000))]
for m in ("FIFO", "LIFO", "HAIRCUT"):
    t, r = allocate(lots, 100000, m)
    print(m, t.get("Victim V", D(0)), r.get("Victim V", D(0)))
```

**Output**

```text
FIFO 60000 25000
LIFO 85000 0
HAIRCUT 68000.0 17000.0
```

| Method | Victim V funds traced to C2 | Victim V funds remaining in C1 | Other victims' funds traced to C2 |
| --- | --- | --- | --- |
| FIFO | 60,000 | 25,000 | 40,000 |
| LIFO | 85,000 | 0 | 15,000 |
| Haircut | 68,000 | 17,000 | 32,000 |

The spread between 60,000 and 85,000 shows why the method must be stated. Behavior of real wallets with many concurrent inflows and outflows will be more complex than this two-source illustration.

#### Step 5: Attribution and Legal Process

Tracing to a **VASP** (virtual asset service provider, such as an exchange) allows account-holder identification through subpoena, search warrant, or mutual legal assistance treaty (MLAT) request. The **Travel Rule** (FATF Recommendation 16 and national implementations) requires VASPs to transmit originator and beneficiary information for qualifying transfers, which can aid identification where compliance is effective.

#### Step 6: Freeze and Seizure

Stablecoin issuers such as Tether and Circle can freeze balances at specific addresses on request from law enforcement. Speed matters, because funds typically move within hours to days. The IC3 Financial Fraud Kill Chain statistics in the Scale section reflect this time-sensitive mechanism.

#### Tooling Landscape

| Category | Examples |
| --- | --- |
| Commercial blockchain analytics | Chainalysis Reactor, TRM Forensics, Elliptic Investigator |
| Visualization and open exploration | Arkham, Breadcrumbs, MetaSleuth |
| Block explorers | Etherscan, Tronscan, Blockchair, mempool.space |
| Web and infrastructure OSINT | WHOIS, passive DNS, certificate transparency logs, urlscan |
| Mobile app analysis | Static APK analysis, embedded endpoint and wallet extraction |

### Forensic Accounting Quantification

#### Net Loss

A victim's **net out-of-pocket loss** counts only real funds transferred in and actual funds received back:

$$L_{net} = \sum_{i=1}^{m} D_i - \sum_{j=1}^{n} W_j$$

where $D_i$ are deposits (valued in fiat) and $W_j$ are withdrawals genuinely received. Displayed platform balances are excluded because they are fabricated. "Profit" withdrawals paid early in the scheme reduce the net loss but are funded by other victims, which can create clawback considerations in some legal contexts [Inference: depends on jurisdiction and forum].

**Total economic loss** may add consequential components:

$$L_{total} = L_{net} + C_{interest} + C_{tax} + C_{recovery}$$

where $C_{interest}$ is financing cost on borrowed deposits, $C_{tax}$ is penalties or taxes triggered by early retirement withdrawals, and $C_{recovery}$ is amounts lost to follow-on recovery fraud.

**Illustrative victim ledger (hypothetical)**

| Date | Event | Amount (USD) |
| --- | --- | --- |
| 2024-03-02 | Deposit D1 | 5,000 |
| 2024-03-12 | Withdrawal W1 | 1,500 |
| 2024-03-20 | Deposit D2 | 20,000 |
| 2024-04-02 | Withdrawal W2 | 6,000 |
| 2024-04-15 | Deposit D3 | 60,000 |
| 2024-05-10 | Deposit D4 (funded by home-equity loan) | 85,000 |

$$\sum D_i = 170{,}000, \qquad \sum W_j = 7{,}500, \qquad L_{net} = 162{,}500$$

A "platform balance" of, for example, 412,300 shown to the victim is not a loss component.

#### Valuation Rules

- Measure loss in the currency the victim actually surrendered. If the victim wired fiat to buy USDT and sent it onward, use the fiat outflow, not a later re-pricing, to avoid double counting.
- For volatile assets (BTC, ETH), document the pricing source, timestamp convention, and rate for each transfer: $L_{USD} = \sum_k q_k \cdot P(t_k)$ where $q_k$ is quantity and $P(t_k)$ the price at transfer time.
- Document FX conversions with source and date.

#### Recovery Modeling

Expected recoverable amount across traced endpoints $k$:

$$E[R] = \sum_{k} T_k \cdot p_k \cdot (1 - c_k)$$

where $T_k$ is the traced balance at endpoint $k$, $p_k$ the probability that the funds are frozen or seized (higher for regulated stablecoin addresses and regulated exchanges), and $c_k$ the cost or priority haircut. Probabilities are subjective estimates, so label them as such.

When a forfeiture or receivership fund is distributed pro rata among verified victims:

$$r_i = R \cdot \frac{L_i}{\sum_j L_j}$$

where $r_i$ is the payout to victim $i$, $R$ the distributable pool, and $L_i$ the verified loss. In U.S. federal prosecutions, restitution for fraud offenses generally rests on actual loss (18 U.S.C. § 3663A); the process for victims of forfeited assets is administrative and can be slow.

#### Tax Treatment (Victim Side)

Tax treatment of investment-scam losses is jurisdiction- and year-specific. In the U.S., IRS Chief Counsel Advice 202511015 addressed whether victims who intended an investment may claim a theft loss as a transaction entered into for profit. [Unverified: confirm current applicability and any subsequent legislation before relying on it.] Forensic accountants should document profit-motive evidence and refer tax conclusions to qualified tax advisors.

### Victim-Side and Infrastructure Evidence

- **Device forensics:** extract messaging databases, app installation records, browser history, and clipboard or screenshot artifacts. End-to-end encrypted apps require acquisition from the victim's device or account.
- **Platform front end:** archive the site and app with timestamps. Extract embedded API hostnames, wallet addresses, and analytics identifiers, which can link scam clusters.
- **Domain and hosting:** WHOIS history, passive DNS, TLS certificate reuse, and hosting-provider records support clustering of related platforms.
- **Admissibility:** in U.S. federal proceedings, Federal Rules of Evidence 902(13) and 902(14) allow certification of machine-generated records and hash-verified copies. Expert methodology for address clustering must be explainable and testable under reliability standards such as *Daubert*.
- **Interview practice:** victims often feel shame and may resist the conclusion that they were defrauded. Use non-judgmental language and avoid asking why they "believed" it.

### Attribution Pivot Points

| Indicator | Source | Investigative value | Limitation |
| --- | --- | --- | --- |
| Fiat on-ramp account | Bank and exchange KYC | Identifies victim funding path; may reveal mule accounts | Jurisdiction and legal process required |
| Shared collection wallet across many victims | On-chain graph | Establishes the scheme's scale and a single operator cluster | Heuristic error possible |
| Reused infrastructure (domains, certificates, app code) | OSINT | Links separate "platforms" to one actor | Shared hosting can create false links |
| Guarantee-marketplace vendor wallets | Analytics labels | Identifies laundering service providers | Marketplaces migrate; labels age |
| Exchange deposit addresses | Analytics labels | Identifies freezable endpoints | Cash-out may use unregulated or non-cooperating venues |
| Corporate and property records | Registries and leaks | Connects on-chain proceeds to beneficial owners | Nominee structures obscure ownership |

### Financial Institution Detection

The IC3 data show crypto ATMs and kiosks as a growing channel. FinCEN issued an alert on this scheme in September 2023 (FIN-2023-Alert005), which lists red flags and requests specific SAR key-term usage. [Unverified: confirm the exact key-term string in the alert text before filing.] [theblock](https://www.theblock.co/amp/post/397134/fbi-says-crypto-related-fraud-losses-hit-record-11-4-billion-in-2025-with-seniors-bearing-the-brunt)

| Red flag category | Examples |
| --- | --- |
| Customer profile | Customer with no prior crypto activity suddenly making large VASP transfers; older adult; recent romantic or online contact described as an "advisor" |
| Funding behavior | Home-equity loans, retirement liquidation, or large unsecured loans followed by crypto purchases |
| Transaction pattern | Escalating transfers to the same VASP or ATM; repeated purchases of stablecoins |
| Customer narrative | Customer describes taxes or fees needed to withdraw profits; customer is coached to mislead the bank |
| Mule-account indicators | Newly opened accounts with rapid pass-through, many unrelated depositors, rapid conversion to USDT or outbound wires |
| Counterparty risk | Transfers to VASPs with weak controls or addresses flagged by analytics |

**Controls:** transaction-monitoring scenarios tuned to these patterns, customer-friction interventions (warnings, delayed release, call-back verification), ATM transaction limits and scam warnings, and rapid contact channels with law enforcement and stablecoin issuers.

### Legal and Regulatory Framework

Details vary by jurisdiction and change over time.

**United States**

- Wire fraud (18 U.S.C. § 1343), conspiracy (§ 1349), money laundering (§§ 1956, 1957), unlicensed money transmitting (§ 1960), forced labor and trafficking offenses (e.g., § 1589)
- Civil and criminal forfeiture (18 U.S.C. §§ 981, 982)
- Bank Secrecy Act reporting and FinCEN authorities, including Section 311 special measures against foreign institutions of primary money-laundering concern
- OFAC sanctions on transnational criminal organizations and facilitators

**United Kingdom:** Fraud Act 2006, Proceeds of Crime Act 2002, and sanctions regimes. The UK became the first country to sanction Xinbi. [trmlabs](https://www.trmlabs.com/resources/blog/uk-becomes-first-country-to-sanction-xinbi-one-of-southeast-asias-largest-illicit-crypto-marketplaces)

**International:** FATF Recommendations 15 and 16 on VASPs and the Travel Rule; MLATs; Interpol and Europol coordination; and national actions in the source jurisdictions.

### Case Studies

#### Prince Group / Chen Zhi

- OFAC sanctioned 146 targets within what it called the Prince Group Transnational Criminal Organization. [elliptic](https://www.elliptic.co/insights/prince-group-targeted-with-crypto-sanctions-for-global-pig-butchering-operations/)
- Prosecutors in the Eastern District of New York charged Chen Zhi with wire fraud and money laundering conspiracy. [theblock](https://www.theblock.co/amp/post/374572/us-government-bitcoin-holdings-balloon-to-36-billion-following-record-breaking-doj-seizure)
- The government alleged he had accumulated 127,271 bitcoin held in 25 unhosted wallets, which were seized in what is the largest forfeiture action in Justice Department history. [therecord](https://therecord.media/feds-sanction-cambodian-conglomerate-scams-seize-15-billion)
- Chen Zhi was arrested in Cambodia and extradited to China on January 8, 2026. Cambodia's central bank subsequently ordered the liquidation of Prince Bank. [behindmlm](https://behindmlm.com/companies/click-a-button-app-ponzis/us-indicts-chinese-click-a-button-scammer-in-cambodia)[coin360](https://coin360.com/news/global-crypto-fraud-15b-bitcoin-seizure-prince-bank)
- Victim advocates have raised concerns about whether the seized funds will reach victims rather than a government bitcoin reserve. Disposition of the forfeited funds was unresolved in the sources reviewed. [google](https://groups.google.com/g/samrainsyparty/c/GCPcyr01y1M)

**Forensic significance:** the case illustrates large-scale self-custody accumulation, mining-company interfaces, forced-labor compounds, and how sanctions, indictment, and forfeiture can be coordinated.

#### Huione Group

- Treasury officials alleged that Huione Group processed more than $4 billion in illicit funds between August 2021 and January 2025, including $37 million tied to North Korean heists and $300 million from pig butchering and investment scams targeting Americans. [decrypt](https://decrypt.co/?p=320178)
- Huione chairman Li Xiong was extradited to China in April 2026. [rusi](https://rusi.org/explore-our-research/publications/commentary/multi-billion-dollar-guarantee-marketplaces-exploit-stablecoins-scams)
- Vendor migration to Tudou and Xinbi (see the Industrial Operating Model section) demonstrates marketplace resilience.

**Forensic significance:** payment infrastructure and marketplace escrow can be more traceable and more durable investigative targets than individual scam platforms.

### Challenges and Limitations

- **Speed:** funds can leave freezable addresses within hours, while legal process takes days or weeks.
- **Jurisdiction:** operators, compounds, wallets, and victims sit in different countries with uneven cooperation.
- **Off-chain settlement:** CMLN netting and underground banking break the on-chain trail.
- **Cross-chain movement:** bridges and swaps multiply the tracing surface and complicate attribution.
- **Heuristic error:** clustering can produce false links, so explain confidence and alternatives.
- **Underreporting:** shame, delayed discovery, and the victim's own belief in the relationship suppress reporting, so complaint data understate harm.
- **Evolving tactics:** AI-generated personas and voices, deepfake video, and new payment rails shift indicators over time.
- **Recovery gap:** a freeze success rate of 58% on attempted theft in the IC3 Kill Chain data covers only amounts reported quickly enough to act on, not total losses.

### Reporting and Testimony Standards

A defensible forensic report should include:

1. **Scope and assignment:** what was asked, by whom, and the period covered.
2. **Data sources:** bank and exchange records, chain data pulls with block heights, tool versions, and acquisition hashes.
3. **Methodology:** clustering heuristics, tracing convention, and justification.
4. **Assumptions and limitations:** price sources, time-zone conventions, attribution confidence levels.
5. **Exhibits:** flow-of-funds diagram, transaction schedule with TXIDs, ledger reconciliation, and sensitivity table for tracing methods.
6. **Reproducibility:** another qualified analyst should be able to repeat the trace from the stated inputs.
7. **Separation of fact and inference:** distinguish verified transfers from inferred ownership.

**Key Points**

- Pig butchering is a relationship-led investment fraud in which the "platform" is fabricated, so displayed balances are not assets and net loss is deposits minus real withdrawals.
- The 2025 FBI IC3 data put crypto-related losses above $11 billion, with crypto investment fraud near $7.2 billion, the largest single category.
- Operations are industrialized: compounds with coerced labor, role specialization, purchased tooling, and laundering via guarantee marketplaces and CMLNs.
- Forensic success depends on quick preservation, tracing to regulated chokepoints (VASPs, stablecoin issuers), and stating the tracing convention and its sensitivity.
- Infrastructure and laundering intermediaries (marketplaces, payment firms) are often more tractable targets than individual scam platforms.
- Financial institutions play a key preventive role through behavioral red flags and customer friction.
- Every statistic and attribution should carry its source and methodology, and heuristic outputs should be presented with confidence levels.

**Conclusion**

Pig butchering and romance investment scams have become one of the largest sources of consumer financial loss. They combine social engineering, fabricated financial platforms, stablecoin-based payment rails, and transnational laundering networks. For forensic accountants, the core tasks are rigorous loss quantification, defensible tracing of commingled funds, reconstruction of the flow of funds from fiat origin to cash-out, and clear communication of uncertainty. Enforcement actions against compound owners and laundering marketplaces show that attribution at the infrastructure level is feasible, while recovery for individual victims remains limited and slow.

**Related Topics**

- Stablecoin issuer freeze mechanics and legal basis
- Cross-chain bridge and chain-hopping tracing
- Mixers, privacy tools, and obfuscation analysis
- Crypto ATM fraud and kiosk regulation
- Money mule network detection
- Chinese money laundering networks and offsetting settlement
- FATF Travel Rule implementation and VASP due diligence
- Civil asset forfeiture and victim restoration procedures
- Expert witness practice for blockchain evidence
- AI-enabled fraud: deepfakes and synthetic personas
- Human trafficking financial indicators
- Sanctions designation and FinCEN Section 311 analysis