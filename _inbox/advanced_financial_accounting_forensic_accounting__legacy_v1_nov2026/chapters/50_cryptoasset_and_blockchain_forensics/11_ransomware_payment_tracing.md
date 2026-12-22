## Ransomware Payment Tracing


### Overview and Scope

**Ransomware** is malware-enabled extortion. Attackers encrypt systems, steal data, or both, and demand payment, almost always in cryptoassets. **Ransomware payment tracing** is the discipline of following those payments across blockchains and, through legal process, into banks and exchanges. It has several purposes:

- **Attribution:** linking payments to a ransomware family, affiliate, or laundering service.
- **Sanctions and AML compliance:** screening payees and wallet addresses before payment, and reporting afterward.
- **Recovery and disruption:** identifying freezable or seizable assets and mapping laundering infrastructure.
- **Victim-side accounting:** documenting the ransom, associated costs, and insurance recoveries.

**Actors in the money flow**

| Actor | Role | Financial footprint |
| --- | --- | --- |
| Ransomware developer/operator | Builds malware, runs leak site and negotiation portal, often provides RaaS (ransomware-as-a-service) | Receives a share of each ransom |
| Affiliate | Conducts intrusions and deployment under a RaaS arrangement | Receives the majority share |
| Initial access broker (IAB) | Sells network access | Paid before the attack, which can be a leading indicator |
| Negotiator/payment facilitator | Negotiates and may purchase crypto on the victim's behalf | Fees and crypto purchases |
| Money launderer/cash-out service | Obfuscates and converts proceeds | Commissions and exchange flows |
| Victim and insurer | Pay the ransom and bear related costs | Fiat outflows, insurance claims |

This reference focuses on investigator, compliance, and forensic-accounting methods. Specific techniques and findings depend on the chains, tools, and jurisdictions involved, and behavior may vary.

### Market Context and Recent Developments (as of November 2026)

Figures differ by publisher and methodology and should not be combined.

- **On-chain payments (Chainalysis):** Total on-chain ransomware payments fell about 8% in 2025, to over $820 million, the second consecutive annual decline from a revised 2024 figure of $892 million. Chainalysis noted the 2025 total may approach or exceed $900 million as more events are attributed, as happened when the initial 2024 estimate of $813 million was later revised upward. Totals are therefore lower bounds that rise as attribution improves. [todayonchain](https://todayonchain.com/news/article/01KJD37Z7T2V1QBSD4K27WT10A/)[beincrypto](https://beincrypto.com/ransomware-crypto-payments-decline-bitcoin-2025)
- **Attack volume versus revenue:** Nearly 8,000 leak events were recorded in 2025, a 50% increase, while payments fell. The share of victims paying on-chain fell to 28.8%. The median payment rose 368%, from $12,738 in 2024 to $59,556. [ransomware attacks rose 50 in 2025 chainalysis +2](https://regional-front.cointelegraph.com/news/ransomware-attacks-rose-50-in-2025-chainalysis)
- **Leading indicator:** Chainalysis found spikes in IAB payments often precede increases in ransomware payments and U.S. victim leak posts by roughly 30 days. [lavx](https://news.lavx.hu/article/ransomware-payments-drop-but-attacks-surge-in-2025-new-report-shows)
- **Incident-response data (Coveware):** Coveware measured 19% of cases paying in Q2 2026, the lowest in a series that began at 85% in Q1 2019. Q2 2026 averaged $1,880,612 (up 176\% from Q1) while the median fell 50\% to $150,000. In Q3 2026 the median rose to $400,000 and the average fell 45\% to $1,025,278. The divergence between average and median shows that a few large payments drive totals. [main logo icon +2](https://www.stingrai.io/blog/ransomware-statistics-2026)

**Why numbers differ**

| Source type | Population | Typical bias |
| --- | --- | --- |
| Blockchain analytics | All attributable on-chain payments | Undercount of unattributed wallets; no visibility into off-chain or unreported payments |
| Incident-response firm | Firm's own cases | Skews to clients that retain that firm |
| Survey | Self-reported by respondents | Recall and selection bias |
| Regulatory filings | Reported by institutions | Reporting thresholds and definitions |

**Enforcement and policy developments**

- **Sanctioned exchanges:** On August 14, 2025, the U.S. Treasury re-designated Garantex, its successor Grinex, executives, and related firms. OFAC said Garantex processed more than $100 million in transactions tied to illegal activities since 2019. Treasury said Grinex was created by Garantex employees to avoid the sanctions placed on Garantex. [OFAC Sanctions Crypto Network Behind Ruble-Backed Stablecoin and Shuttered Exchange Garantex +2](https://ground.news/article/us-widens-sanctions-on-russian-crypto-exchange-garantex-its-successor-and-affiliate-firms)
- **Laundering-service takedown:** In a June 10, 2026 operation, authorities dismantled AudiA6, which Europol said laundered more than €336 million for ransomware groups and other cybercriminals, arresting two alleged administrators in Georgia. The Justice Department said about 10,333 bitcoin were deposited to the service's wallets, and about 393.39 BTC came directly from darknet markets, ransomware organizations, cybercrime services, and other illicit sources. [helpnetsecurity](https://www.helpnetsecurity.com/2026/06/12/europol-audia6-crypto-laundering-service-ransomware-groups/)[Bleeping Computer](https://www.bleepingcomputer.com/news/legal/authorities-dismantle-audia6-ransomware-crypto-laundering-service/)
- **Group takedown:** Operation KillSwitch took over the KillSec leak site in October 2026, and investigators said they were tracing the group's proceeds, including cryptocurrency. [securityweek](https://www.securityweek.com/police-shut-down-killsec-ransomware-identify-alleged-teen-leader/)
- **U.S. reporting rule:** The final CIRCIA rule was received by the White House regulatory office on October 1, 2026. The proposed rule requires reporting a ransom payment within 24 hours, including payment amount, currency, and wallet addresses, and preserving relevant records for at least two years. The rule is not in effect until finalized, and its scope may change. [paubox](https://www.paubox.com/blog/cyber-incident-reporting-rule-reaches-final-white-house-review)[compliancehub](https://compliancehub.wiki/cisa-circia-final-rule-september-2026-incident-reporting-readiness/)
- **UK policy:** The UK said it will move forward with a ban on ransomware payments by public sector bodies and critical national infrastructure, with a 72-hour reporting mandate. [Unverified: enactment status and effective dates as of November 2026.] [techrepublic](https://www.techrepublic.com/fr/article/news-uk-ban-ransomware-move-forward/)

### Payment Architecture and Money Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 430" width="860" height="430" role="img" aria-labelledby="rp-title">
<title id="rp-title">Ransom Payment Flow (svg_diagram)</title>
<rect x="0" y="0" width="860" height="430" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Ransom Payment Flow (svg_diagram)</text>
<rect x="20" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="90" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Victim</text>
<text x="90" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">organization</text>
<rect x="185" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="255" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Negotiator or</text>
<text x="255" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">payment facilitator</text>
<rect x="350" y="60" width="140" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="420" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Crypto purchase</text>
<text x="420" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">(exchange or OTC)</text>
<rect x="515" y="60" width="140" height="64" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="585" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ransom address</text>
<text x="585" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">(often per victim)</text>
<rect x="680" y="60" width="160" height="64" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="760" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Consolidation</text>
<text x="760" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">wallets</text>
<line x1="160" y1="92" x2="183" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="325" y1="92" x2="348" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="490" y1="92" x2="513" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="655" y1="92" x2="678" y2="92" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />

<text x="255" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: payment records</text>

<text x="420" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: purchase KYC</text>

<text x="585" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: ransom note address</text>

<text x="760" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#065f46`">Pivot: sweep patterns</text>

<line x1="760" y1="124" x2="760" y2="165" stroke="#374151" stroke-width="2" />
<line x1="145" y1="165" x2="760" y2="165" stroke="#374151" stroke-width="2" />
<line x1="145" y1="165" x2="145" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="430" y1="165" x2="430" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="715" y1="165" x2="715" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<rect x="20" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="145" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Developer or operator share</text>
<text x="145" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">(minority percentage, varies)</text>
<rect x="305" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="430" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Affiliate share</text>
<text x="430" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">(majority percentage, varies)</text>
<rect x="590" y="200" width="250" height="70" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="715" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Layering and laundering</text>
<text x="715" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">services (swaps, bridges, mixers)</text>
<line x1="145" y1="270" x2="145" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="430" y1="270" x2="430" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<line x1="715" y1="270" x2="715" y2="318" stroke="#374151" stroke-width="2" marker-end="url(#rarr)" />
<rect x="20" y="320" width="820" height="64" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="430" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Cash-out: exchanges (including high-risk or sanctioned venues), OTC brokers,</text>
<text x="430" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">stablecoin conversion, peer-to-peer trades, off-chain settlement</text>

<text x="430" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Blue: victim side | Red: extortion wallets | Amber: shares and layering | Purple: cash-out</text>

</svg>

**Stage notes**

1. **Acquisition.** Victims rarely hold crypto, so a negotiator, broker, or exchange account supplies it. The fiat leg and the purchase records are the best-documented part of the trail, because regulated entities hold KYC and bank data.
2. **Ransom address.** Groups commonly present the victim with a payment address, often unique to that victim. Per-victim addresses reduce ambiguity for attribution, since any funds arriving at the address are linked to one incident.
3. **Consolidation.** Payments are swept from many victim-specific addresses into larger wallets. Sweep transactions that combine many inputs are a primary clustering signal.
4. **Splitting.** Under RaaS arrangements, proceeds are split between developer and affiliate. On-chain, this can appear as one transaction with two outputs of consistent ratio or a sequence of separate transfers. Ratios vary by group and period [Inference].
5. **Layering and cash-out.** Funds are moved through swaps, cross-chain bridges, mixers, and laundering services, then converted at exchanges or OTC desks. See the methodology section for analytical responses.

### Evidence Sources and Seed Data

Tracing needs a reliable **seed**, a payment or address known to belong to an incident.

| Seed source | What it provides | Reliability notes |
| --- | --- | --- |
| Ransom note and negotiation portal | Ransom address, amount, currency | Strong for the incident, but notes can be edited or spoofed; preserve originals |
| Victim payment records | TXID, amount, timestamp, sender | Strong; verify against the chain |
| Incident-response and insurer data | Payment confirmation, negotiation timeline | Subject to confidentiality and privilege |
| Malware configuration | Embedded wallet addresses | Extracted by malware analysts; may be shared across victims |
| Leak-site and negotiation-chat content | Linking claims to groups | Treat as claims; corroborate |
| Law enforcement and sanctions lists | Designated addresses and entities | Authoritative for compliance screening |
| Crowdsourced datasets and analytics labels | Known ransomware clusters | Useful leads; confirm independently |

**Preservation:** capture original files, screenshots with timestamps, and hashes; record chain of custody; and record time zones. Blockchain explorers display UTC, while bank and exchange records may use local time.

### Tracing Methodology

```mermaid
flowchart TD
    A["Seed: ransom address or payment TXID"] --> B["Verify transaction and confirmations"]
    B --> C["Cluster addresses: common inputs, change, sweeps"]
    C --> D["Identify consolidation hubs and split patterns"]
    D --> E["Follow layering: peel chains, swaps, bridges, mixers"]
    E --> F{"Reaches identifiable service?"}
    F -->|Exchange or OTC| G["Legal process, freeze request, sanctions check"]
    F -->|Mixer or privacy asset| H["Probabilistic analysis and continued monitoring"]
    F -->|Unknown| E
    G --> I["Attribute to family or affiliate with confidence level"]
    H --> I
    I --> J["Quantify, report, and monitor addresses"]
```

#### Step 1: Verify the Payment

Confirm the TXID, network, amount, fee, block height, and timestamp. Reconcile it to the victim's records. If the payment was routed through a facilitator, identify the facilitator's wallet and the exact hand-off to the ransom address.

#### Step 2: Cluster Addresses

- **Common-input-ownership heuristic (UTXO chains such as Bitcoin):** addresses spent together as inputs to one transaction are presumed controlled by the same entity. CoinJoin-style transactions break this assumption.
- **Change-address heuristics:** identify the output that returns change to the sender, using script type, amount patterns, and address freshness. Reliability depends on wallet software.
- **Sweep patterns:** many fresh addresses that each receive one payment and then forward the balance to a common recipient suggest a per-victim address scheme feeding a consolidation wallet.
- **Account-model chains (Ethereum, TRON):** shared funding of gas, repeated sweeps to one recipient, and synchronized timing.

#### Step 3: Identify Splits and Hubs

Look for transactions with two outputs whose ratio is consistent across incidents. Repeated ratios across unrelated victims support the inference that the outputs go to developer and affiliate wallets. Evaluate alternatives, since similar ratios can arise from fees or payment-processing.

#### Step 4: Follow Layering

| Pattern | Description | Analytical response |
| --- | --- | --- |
| Peel chain | A balance moves through successive addresses, peeling off smaller payments | Follow the larger output; classify peeled outputs by destination |
| Fan-out/fan-in | Funds split across many addresses, then recombine | Track amount conservation and timing |
| Chain-hopping | Swap between assets or chains through services or bridges | Use bridge and swap-service transaction data and timestamps |
| Mixers/CoinJoin | Pooled transactions obscure linkage | Use amount and timing correlation; results are probabilistic [Inference] |
| Privacy coins | Monero or similar assets obscure amounts and senders | Focus on entry and exit points and off-chain evidence |
| Stablecoin conversion | Swap into stablecoins such as USDT | Identify issuer freeze options and exchange endpoints |

Mixers and privacy assets limit certainty but rarely eliminate leads. Entry and exit transactions, service logs obtained through legal process, and operational mistakes remain investigative paths.

#### Step 5: Identify Off-Ramps

Match destination addresses to exchange deposit clusters, OTC desks, and laundering services. Evaluate:

- **Regulated venues:** subpoena or MLAT for KYC and bank records.
- **High-risk or sanctioned venues:** sanctions screening and intelligence sharing. Garantex and Grinex illustrate how a sanctioned venue can reappear under a new name, so successor and rebrand analysis matters.
- **Laundering services:** AudiA6 relied on thousands of fraudulent exchange accounts opened using stolen or purchased identities. Account-opening patterns, shared domains, and registration data can link such accounts. [thehackernews](https://thehackernews.com/2026/06/europol-disrupts-audia6-crypto.html)

#### Step 6: Attribute with Confidence Levels

Combine on-chain linkage with off-chain evidence (malware configuration, infrastructure overlap, negotiation records). State the confidence level and the alternatives considered.

### Worked Example (Hypothetical)

A victim pays 10.0 BTC to ransom address R1. The funds are then split and moved through a series of addresses. The script applies a common-input clustering heuristic and walks a suspected peel chain.

```python
from collections import defaultdict

txs = {
    "T1": {"in": ["V1"], "out": [("R1", 10.0)]},
    "T2": {"in": ["R1"], "out": [("A1", 8.5), ("O1", 1.5)]},
    "T3": {"in": ["A1"], "out": [("A2", 7.9), ("X1", 0.6)]},
    "T4": {"in": ["A2"], "out": [("A3", 7.4), ("X2", 0.5)]},
    "T5": {"in": ["A3", "A9"], "out": [("EX1", 9.0)]},
}

# 1) Common-input-ownership clustering (union-find)
parent = {}
def find(x):
    parent.setdefault(x, x)
    while parent[x] != x:
        parent[x] = parent[parent[x]]
        x = parent[x]
    return x
def union(a, b):
    parent[find(a)] = find(b)

for tx in txs.values():
    ins = tx["in"]
    for a in ins[1:]:
        union(ins[0], a)
    for a in ins:
        find(a)

clusters = defaultdict(set)
for a in list(parent):
    clusters[find(a)].add(a)
multi = [sorted(c) for c in clusters.values() if len(c) > 1]
print("Multi-address clusters:", multi)

# 2) Peel-chain walk: follow the larger output while the smaller is a small share
spent_by = {addr: tid for tid, tx in txs.items() for addr in tx["in"]}

def walk(tid, max_share=0.25):
    hops = []
    while tid:
        outs = sorted(txs[tid]["out"], key=lambda o: -o[1])
        if len(outs) != 2:
            break
        (main_addr, main_amt), (peel_addr, peel_amt) = outs
        share = peel_amt / (main_amt + peel_amt)
        if share > max_share:
            break
        hops.append((tid, peel_addr, peel_amt, round(share * 100, 1)))
        tid = spent_by.get(main_addr)
    return hops

for hop in walk("T2"):
    print("hop", hop)
```

**Output**

```text
Multi-address clusters: [['A3', 'A9']]
hop ('T2', 'O1', 1.5, 15.0)
hop ('T3', 'X1', 0.6, 7.1)
hop ('T4', 'X2', 0.5, 6.3)
```

**Interpretation**

- **Cluster:** the transaction T5 co-spends A3 and A9, so the heuristic groups them as one controlling entity, which also reveals that A9 belongs to the same actor. This is an inference that CoinJoin-style spending could invalidate.
- **First hop (15.0%):** the output O1 could be an operator share rather than a peel. Distinguish by comparing the ratio with other incidents attributed to the same group.
- **Later hops (about 7% and 6%):** smaller, declining peels are consistent with a peel chain.
- **Pivot:** T5 sends 9.0 BTC to EX1. If EX1 is a labeled exchange deposit address, legal process and a freeze request follow.

The script is simplified. Real tracing handles fees, many inputs and outputs, multiple chains, and ambiguous heuristics, and requires validation against independent evidence.

### Attribution and Confidence Assessment

A transparent scoring framework helps communicate uncertainty. [Inference: illustrative, not a standard.] For indicators $i$ with weights $w_i$ (summing to 1) and evidence strength $e_i \in [0,1]$:

$$S = \sum_i w_i \cdot e_i$$

| Indicator | Weight $w_i$ | Evidence strength $e_i$ (example) |
| --- | --- | --- |
| Ransom address from note and victim payment | 0.25 | 1.0 |
| Analytics label for cluster | 0.20 | 0.6 |
| Shared consolidation wallet across incidents | 0.20 | 0.8 |
| Malware configuration or infrastructure overlap | 0.20 | 0.5 |
| Negotiation or leak-site linkage | 0.15 | 0.0 |

$$S = 0.25(1.0) + 0.20(0.6) + 0.20(0.8) + 0.20(0.5) + 0.15(0) = 0.63$$

A score of 0.63 might be reported as "moderate confidence" with stated gaps. Thresholds must be defined in advance and disclosed.

**Attribution cautions**

- **Rebrands and splintering:** groups dissolve and reappear under new names, and affiliates move between programs, so shared wallets may reflect shared people rather than shared brands.
- **Shared services:** laundering services serve many groups, so a link to a service is not a link to a group.
- **False flags and reuse:** actors may impersonate other groups or reuse leaked code.

### Forensic Accounting of a Ransom Event

#### Cost Quantification

For a victim organization, the total net cost of an event is:

$$C_{event} = R_{USD} + F_{fac} + C_{IR} + C_{legal} + C_{down} + C_{notif} - I_{recov}$$

where $R_{USD}$ is the ransom in dollars, $F_{fac}$ is facilitator and negotiator fees, $C_{IR}$ is incident-response cost, $C_{legal}$ is legal cost, $C_{down}$ is lost revenue and recovery cost from downtime, $C_{notif}$ is notification and monitoring cost, and $I_{recov}$ is insurance recovery.

Ransom value is $R_{USD} = q \cdot P(t)$, where $q$ is the quantity of the asset and $P(t)$ the price at payment time. The cash actually spent to acquire the crypto, including spread and fees, is generally the better measure of cost, with payment-date fair value as a cross-check.

**Illustrative example (hypothetical)**

| Component | Amount (USD) |
| --- | --- |
| Ransom: 25 BTC at $60,000 | 1,500,000 |
| Facilitator fee (5%) | 75,000 |
| Incident response | 420,000 |
| Legal | 180,000 |
| Downtime and recovery | 900,000 |
| Notification and monitoring | 150,000 |
| **Gross event cost** | **3,225,000** |
| Insurance recovery | (1,200,000) |
| **Net event cost** | **2,025,000** |

#### Documentation Standards

- Keep contemporaneous records of the payment decision, approvals, sanctions screening, and law enforcement contact.
- Record the wallet addresses, TXIDs, exchange rates, and sources.
- Separate the ransom from other costs for insurance, regulatory, and tax purposes.
- Tax and accounting treatment varies by jurisdiction and facts, so refer conclusions to qualified advisors. [Unverified: treatment of ransom payments for tax and insurance purposes.]

#### Intermediary Risk

Payment facilitators can add cost and compliance risk. Review engagement terms, what screening they performed, whether they commingled funds, and whether the amount sent to the actor matches what the victim was charged. Discrepancies are a forensic accounting finding in their own right.

### Sanctions, AML and Reporting

- **Sanctions exposure:** in the U.S., OFAC applies sanctions on a strict-liability basis, so paying an SDN-designated actor or address can create liability even if the payer did not know. OFAC advisories treat prompt reporting to law enforcement, cooperation, and self-disclosure as mitigating factors. Screen ransom addresses and known affiliates before any payment. Designated entities include exchanges such as Garantex, whose address lists change over time.
- **AML:** FinCEN has issued advisories on ransomware and the financial system, including red flags for financial institutions and for entities that facilitate payments. Payment facilitators may qualify as money services businesses in some circumstances [Inference: depends on facts and jurisdiction].
- **Reporting duties:** CIRCIA (U.S., pending final rule), UK proposals, and sector or state rules may impose reporting and record-retention requirements. Track each regime's trigger, deadline, and content.
- **Ransom payment is not itself illegal in many jurisdictions**, but bans and restrictions are emerging. Verify current law before advising.

### Case Studies

#### DarkSide and the Colonial Pipeline Payment (2021)

In 2021 the victim paid a ransom of 75 BTC. The U.S. Justice Department later reported seizing about 63.7 BTC, which corresponds to the affiliate's share after a developer share of roughly 15% had been paid out (as reported in the public seizure affidavit). The case showed how a known ransom address and a split pattern allow investigators to separate shares, how funds held in a controlled wallet can be seized, and how recovered value can differ from the amount paid because of price changes. [Inference: figures and mechanics as widely reported; confirm against primary documents.]

#### Garantex and Grinex

The exchange operated as a cash-out point for ransomware actors and was sanctioned twice. Treasury identified Ryuk-linked activity, and a launderer who exchanged over $2 million in Bitcoin for USDT via the exchange. OFAC also sanctioned related entities including A7, A7 Agent, Old Vector, InDeFi Bank, and Exved. **Forensic significance:** sanctioned venues can migrate customers and funds to successors, so tracing must include successor and rebrand analysis and address-list updates. [treasury](https://home.treasury.gov/news/press-releases/sb0225)[cyberscoop](https://cyberscoop.com/garantex-grinex-russian-crypto-exchange-sanctions/)

#### AudiA6 Laundering Service

The takedown showed how tracing and legal process can expose a laundering intermediary. The investigation combined blockchain analysis of deposits with device forensics from arrests, which was used to identify additional participants. **Forensic significance:** targeting the shared laundering layer can affect many ransomware groups at once.

### Detection and Controls for Financial Institutions and Exchanges

| Indicator | Why it matters |
| --- | --- |
| First-time crypto purchase by a business customer immediately before an incident | Possible ransom payment |
| Transfers to addresses flagged as ransomware or sanctioned | Direct exposure |
| Rapid in-and-out flows with no trading rationale | Pass-through behavior |
| Many accounts opened with similar patterns or shared infrastructure | Mule or identity-fraud networks |
| Deposits from consolidation wallets of known clusters | Receiving ransomware proceeds |
| Conversion to stablecoins followed by rapid withdrawal to high-risk venues | Layering and cash-out |

**Controls:** blockchain-analytics screening at deposit and withdrawal, sanctions-list integration, account-opening anti-fraud checks (device, domain, identity), rapid freeze procedures, law-enforcement liaison, and suspicious activity reporting. Stablecoin issuers can freeze addresses on request, so speed of reporting affects recoveries.

### Challenges and Limitations

- **Unreported payments:** many payments never appear in complaint or filing data, so published totals are lower bounds.
- **Attribution lag:** wallets are attributed after the fact, so totals and shares are revised upward over time.
- **Off-chain handling:** payments through brokers, cash, or non-custodial peer-to-peer trades leave less on-chain evidence.
- **Privacy tools:** mixers and privacy coins reduce certainty and require probabilistic reasoning.
- **Jurisdiction:** cooperation from cash-out venues and launderers varies.
- **Heuristic error:** clustering can produce false links, so disclose assumptions and alternatives.
- **Confidentiality:** victim, insurer, and facilitator data are often privileged or contractually restricted, which can limit analysis.
- **Evolving tactics:** groups shift between encryption and data-theft-only extortion, which changes payment patterns and rates.

### Reporting and Testimony Standards

A defensible report should include:

1. Scope, assignment, and period.
2. Seed evidence and its provenance, with hashes and chain of custody.
3. Chain data sources, block heights, tool versions, and time-zone conventions.
4. Methodology for clustering, tracing, and attribution, with assumptions and limitations.
5. A flow-of-funds exhibit and a transaction schedule with TXIDs.
6. Valuation sources and rates for each conversion.
7. Confidence levels and the alternatives considered.
8. A separation of verified facts from inference.

**Key Points**

- Ransomware payment tracing starts with a verified seed, such as the ransom address and the victim's payment TXID, and expands through clustering, split detection, and off-ramp identification.
- On-chain totals are lower bounds that are revised as attribution improves, and different publishers use different populations, so cite the source and date for each figure.
- Payment rates have fallen to record lows while median payments and attack counts have risen, so volume and revenue have decoupled.
- Per-victim addresses, consolidation sweeps, and consistent split ratios are the main structural signals in tracing.
- Mixers, privacy coins, and chain-hopping reduce certainty, but entry and exit points and off-chain evidence still provide leads.
- Sanctions are strict-liability in the U.S., so address screening, successor-entity analysis, and prompt law-enforcement engagement are central compliance steps.
- Victim-side accounting should separate ransom, facilitator fees, response costs, downtime, and insurance recoveries, and should document valuation sources.
- Reporting regimes (CIRCIA, UK proposals) are changing, so check current status before advising.

**Conclusion**

Ransomware payment tracing combines blockchain analytics, fraud examination, sanctions compliance, and forensic accounting. Its core output is a documented, reproducible account of where a ransom went, how confident the analyst is, and what actions are available, whether freezing funds, supporting prosecution, or fulfilling reporting duties. As extortion groups fragment and laundering services professionalize, the most durable investigative leverage tends to sit at shared infrastructure such as exchanges, laundering services, and stablecoin issuers, and enforcement actions against laundering services and sanctioned venues show that this leverage can be applied. Practitioners should state assumptions, disclose limitations, and keep legal and regulatory references current.

**Related Topics**

- Ransomware-as-a-service structures and affiliate economics
- Initial access broker payment analysis
- Mixer, CoinJoin, and privacy-coin tracing
- Cross-chain bridge and swap-service analysis
- Stablecoin issuer freezes and recovery
- OFAC sanctions compliance and designated-address screening
- Negotiator and payment-facilitator due diligence
- Cyber insurance claims and ransom reimbursement accounting
- Mandatory incident and ransom-payment reporting regimes
- Laundering services and money-mule account networks
- Malware configuration extraction for wallet seeding
- Expert-witness practice for blockchain evidence