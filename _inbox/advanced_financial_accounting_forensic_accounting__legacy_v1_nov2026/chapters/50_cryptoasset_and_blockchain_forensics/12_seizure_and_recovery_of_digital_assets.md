## Seizure and Recovery of Digital Assets


### Overview and Scope

**Seizure** is the lawful taking or restraint of cryptoassets by a court, agency, or custodian acting under legal authority. **Recovery** is the process of turning restrained assets into value returned to victims, creditors, or the state. The two are distinct. An asset can be frozen quickly, but years may pass before a court decides who owns it, and the recoverable value may differ from the original loss because of price movement, costs, competing claims, and tracing limits.

Practitioners work across four disciplines:

| Discipline | Contribution |
| --- | --- |
| Blockchain forensics | Locating assets, tracing proceeds, identifying controlling entities |
| Digital forensics | Acquiring keys, devices, and platform records without altering evidence |
| Law | Authority to freeze, seize, forfeit, and distribute; claimant rights |
| Forensic accounting | Valuation, tracing of commingled funds, loss verification, distribution modeling |

Legal conclusions vary by jurisdiction and facts. The material below describes general mechanisms and recent developments, and behavior may vary.

### Recent Developments (as of November 2026)

Figures come from different publishers and agencies and should not be combined.

**Record forfeiture and its claimants**

- On September 25, 2026, a ruling in the 127,271 BTC Prince Group forfeiture case rejected nine claims to the seized bitcoin because the claimants failed to plausibly trace their funds into the seized wallets, treating them at most as general unsecured creditors. The ruling did not finalize forfeiture or transfer the assets. Two timely claims were struck, seven late requests were denied, and any remission is discretionary after a successful forfeiture. [us court blocks victims from 127000 seized bitcoin and petition rules are blamed +2](https://cryptoslate.com/us-court-blocks-victims-from-127000-seized-bitcoin-and-petition-rules-are-blamed/)
- **Forensic significance:** tracing evidence can decide whether a victim has standing to contest forfeiture at all.

**Government holdings policy**

- Executive Order 14233 of March 6, 2025 created the Strategic Bitcoin Reserve, initially capitalized with bitcoin finally forfeited in criminal or civil proceedings or in satisfaction of civil money penalties. Government holdings were reported at about 328,372 BTC, largely from forfeiture actions, and some of that bitcoin remains subject to forfeiture proceedings or victim claims before it can receive permanent reserve treatment. Accounting for held assets must therefore distinguish finally forfeited property from property under claim. [bitcoinist](https://bitcoinist.com/?p=606229)[hackernoon](https://hackernoon.com/bitcoins-next-big-catalyst-might-come-from-washington)

**Restitution in kind**

- In January 2025 the court concluded that Bitfinex and its users did not qualify as "victims" under the Mandatory Victims Restitution Act, but approved voluntary restitution to the exchange through plea agreements. The order covered 94,643 BTC recovered from the 2016 hack. Reporting in February 2026 indicated these coins were still counted among U.S. holdings. [Unverified: confirm current transfer status.] [Powered by +2](https://news.bitcoin.com/court-orders-9-billion-bitcoin-restitution-in-bitfinex-hack-case/)

**Cross-border dispute over recovered bitcoin**

- British authorities seized more than 61,000 BTC in a 2018 raid on a London property linked to Jian Wen, who was later convicted of money laundering, and to Zhimin Qian. Qian was sentenced to 11 years and eight months in November 2025. The Crown Prosecution Service proposed a victim compensation scheme while pursuing civil recovery, and Chinese investors asserted proprietary claims under section 281 of the Proceeds of Crime Act. In October 2026 the High Court ruled that Chinese law governs the victims' claims, a decision that does not determine ultimate ownership, and the case stays in London. Victims argue the proposed scheme could leave British authorities with much of the gain from bitcoin's appreciation. [victims challenge uk plan for billions in bitcoin seized in chinese fraud case ft +4](https://cointelegraph.com/news/victims-challenge-uk-plan-for-billions-in-bitcoin-seized-in-chinese-fraud-case-ft)

**Scam-proceeds seizures**

- The U.S. Attorney's Office for D.C. reported that its Scam Center Strike Force froze or seized more than $580 million in cryptocurrency from Chinese transnational criminal organizations in about three months. By April 2026 the figure was more than $701 million, along with 503 fake investment websites taken down. A program page reported a different measure, $832.8 million restrained, and what remains unresolved is whether courts grant forfeiture and how much reaches victims. [US strike force freezes and seizes over $580 million in crypto tied to Chinese crime networks +2](https://www.theblock.co/post/391576/us-strike-force-freezes-and-seizes-over-580-million-in-crypto)

**Stablecoin enforcement**

- The T3 Financial Crime Unit, backed by Tether, Tron, and TRM Labs, reported freezing over $450 million in assets tied to suspected criminal activity since 2024. The unit said it could execute freezes within 24 hours of law-enforcement requests. Bloomberg reported on November 4, 2026 that T3 disbanded in late August, and Tron and Tether brought in Chainalysis for a successor effort. [Unverified: details of the successor arrangement.] [tethers t3 crime unit frozen 450m in suspected illicit crypto +2](https://cointelegraph.com/news/tethers-t3-crime-unit-frozen-450m-in-suspected-illicit-crypto)
- A joint FinCEN and OFAC proposed rule under the GENIUS Act would classify permitted payment stablecoin issuers as financial institutions under the Bank Secrecy Act and treat the ability to freeze and seize as a technical requirement. The rule is a proposal, and final terms may differ. [trmlabs](https://www.trmlabs.com/resources/blog/what-the-genius-act-ppsi-rule-means-for-stablecoin-issuers)

**Exchange hack response**

- After Binance reported a $6.3 billion theft on October 29, 2026, it said about $3 billion had been identified and frozen. Circle said it froze more than $800 million in USDC and Tether more than $1.5 billion in USDT. The Justice Department then obtained court authorization to seize or restrain more than $1.2 billion of the stolen cryptocurrency. [Binance targeted in $6.3 billion crypto heist, the largest ever +2](https://www.nbcnews.com/business/markets/binance-hack-tether-circle-stablecoins-rcna606445)

**Federal victim-notification and freeze data**

- The FBI's IC3 Recovery Asset Team initiated 3,900 Financial Fraud Kill Chain actions in 2025 against $1.164 billion in attempted theft and froze $679 million, a 58% success rate. [theblock](https://www.theblock.co/amp/post/397134/fbi-says-crypto-related-fraud-losses-hit-record-11-4-billion-in-2025-with-seniors-bearing-the-brunt)

### Asset Control Models and Their Implications

The first question for any seizure is **who can move the asset**. That determines which mechanism can work and how fast.

| Control model | Examples | Seizure/freeze mechanism | Typical constraint |
| --- | --- | --- | --- |
| Custodial account at a regulated platform (VASP) | Exchange or broker accounts | Preservation letter, account hold, seizure warrant served on the platform | Platform jurisdiction and responsiveness |
| Issuer-controlled token | USDT, USDC | Issuer blacklists the address, then seizure with burn and reissue | Issuer policy, speed, token on supported chains |
| Self-hosted wallet | Hardware or software wallet | Obtain keys or devices under warrant, then transfer | Passphrases, duplicate key holders, compelled-disclosure law |
| Multisignature or smart-contract wallet | Treasury or custody contracts | Control of enough signers, or protocol and custodian cooperation | Signer identification and timing |
| DeFi position | Lending, liquidity, staking positions | Control of the position's keys; protocol-level options are limited | Liquidation risk and lack of an administrator |
| Privacy-focused asset or mixed funds | Monero, mixer outputs | Entry and exit analysis, platform records, off-chain evidence | Reduced traceability |

```mermaid
flowchart TD
    A["Identify asset location and chain"] --> B{"Who controls the asset?"}
    B -->|"Regulated exchange or custodian"| C["Preservation letter, hold, or warrant served on platform"]
    B -->|"Issuer can freeze the token"| D["Issuer freeze request, then seizure and burn or reissue"]
    B -->|"Self-hosted wallet, keys unknown"| E["Device or key acquisition under warrant; monitor address"]
    B -->|"Smart contract or DeFi position"| F["Assess admin controls, liquidation risk, protocol cooperation"]
    B -->|"Privacy asset or mixer"| G["Entry and exit analysis; off-chain evidence"]
    C --> H["Forfeiture or restitution process"]
    D --> H
    E --> H
    F --> H
    G --> H
```

### Seizure and Recovery Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-labelledby="pipe-title">
<title id="pipe-title">Seizure and Recovery Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="860" height="400" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Seizure and Recovery Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="125" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="82" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">1. Identify</text>
<text x="82" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">and trace</text>
<rect x="160" y="50" width="125" height="64" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="222" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">2. Preserve</text>
<text x="222" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">and freeze</text>
<rect x="300" y="50" width="125" height="64" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="362" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">3. Seize</text>
<text x="362" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">and secure</text>
<rect x="440" y="50" width="125" height="64" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="502" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">4. Custody</text>
<text x="502" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">and valuation</text>
<rect x="580" y="50" width="125" height="64" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="642" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">5. Forfeiture</text>
<text x="642" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">or judgment</text>
<rect x="720" y="50" width="125" height="64" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="782" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">6. Distribution</text>
<text x="782" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">to claimants</text>
<line x1="145" y1="82" x2="158" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#parr)" />
<line x1="285" y1="82" x2="298" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#parr)" />
<line x1="425" y1="82" x2="438" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#parr)" />
<line x1="565" y1="82" x2="578" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#parr)" />
<line x1="705" y1="82" x2="718" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#parr)" />
<rect x="20" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="82" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Seed TXIDs</text>
<text x="82" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Address clustering</text>
<text x="82" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">VASP and issuer ID</text>
<text x="82" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Control model</text>
<rect x="160" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="222" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Issuer blacklist</text>
<text x="222" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Exchange hold</text>
<text x="222" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Preservation letter</text>
<text x="222" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Restraining order</text>
<rect x="300" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="362" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Warrant or order</text>
<text x="362" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Key control proof</text>
<text x="362" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Transfer to gov wallet</text>
<text x="362" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Burn and reissue</text>
<rect x="440" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="502" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Custodian selection</text>
<text x="502" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Price source, VWAP</text>
<text x="502" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Forks and airdrops</text>
<text x="502" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Interlocutory sale</text>
<rect x="580" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="642" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Criminal or civil</text>
<text x="642" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Notice and claims</text>
<text x="642" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Standing, tracing</text>
<text x="642" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Innocent owner</text>
<rect x="720" y="135" width="125" height="120" rx="6" fill="#f9fafb" stroke="#9ca3af" />
<text x="782" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Restitution</text>
<text x="782" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Remission</text>
<text x="782" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Pro rata sharing</text>
<text x="782" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">USD or in-kind</text>
<rect x="20" y="285" width="825" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="432" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Cross-cutting constraints: speed of movement, jurisdiction and cooperation, privacy tools,</text>
<text x="432" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">evidence standards, price volatility, competing claimants</text>

<text x="430" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Stage contents are illustrative and vary by jurisdiction and case</text>

</svg>

### Technical Seizure Procedures

#### Identification and Verification Before Action

1. **Establish the asset inventory.** List addresses, chains, tokens, platform accounts, and known keys, and record each with the date and source of identification.
2. **Verify control and current balance.** Query the chain at the time of action, because balances and positions change.
3. **Choose the legal instrument.** The warrant, restraining order, or request must describe the property with enough specificity (addresses, platform accounts, tokens) to be executable.
4. **Plan timing.** Funds can move within minutes. Coordinate execution so that platform holds, issuer freezes, and any key-based transfer occur together where possible.

#### Executing Against Devices and Keys

Where assets sit in self-hosted wallets, execution typically occurs during a premises or device search under a warrant.

- **Isolate and image devices** using forensic procedures that avoid altering data, and document each step.
- **Identify key material.** Possibilities include seed phrases, hardware wallets with PIN, written backups, password managers, and passphrases that add a further secret to a seed.
- **Verify control without exposing keys** by deriving the corresponding addresses offline and comparing them to the target addresses, or by signing a message to prove control.
- **Transfer promptly.** Move assets to a wallet controlled by the agency or its custodian, using a fresh address, a fee level appropriate to the network state, and confirmation tracking. Duplicate keys or co-conspirators may be able to move funds first, so the sequence of action matters.
- **Preserve evidentiary copies** of key material under controlled access, hash them, and log access.
- **Compelled-disclosure issues:** whether a person can be required to provide a passphrase or decrypt a device depends on local law. In the U.S., courts have analyzed this under the Fifth Amendment's act-of-production doctrine, and results vary by circuit and facts. UK law provides separate statutory notice powers. [Inference: summary only; consult current authority.]

#### Platform-Held Assets

For assets at a VASP (virtual asset service provider, such as an exchange):

- Send a **preservation request** early. It is not binding in many jurisdictions but prompts voluntary holds.
- Serve a **seizure warrant or restraining order** on the platform or its registered agent. Where the platform is foreign, use an MLAT request or the platform's law-enforcement portal.
- Request **account records** (KYC, login IP, funding sources, withdrawal history), which are usually the strongest attribution evidence.

#### Stablecoin Freezes, Burns, and Reissuance

A **stablecoin** is a token designed to track a fiat currency. Several major issuers can **blacklist** an address so tokens at that address cannot move.

- Freezing preserves value in place. A subsequent court order can authorize **burning** the frozen tokens and **reissuing** an equal amount to a law-enforcement wallet or to victims.
- Reported totals for Tether freezes run in the billions of dollars across thousands of cases, and figures differ by source and date. [spark](https://www.spark.money/glossary/usdt)
- Critics note that issuer freezes are discretionary private actions with limited appeal processes, and that errors or abuse are possible. Statutory regimes such as the GENIUS Act proposals would formalize obligations to comply with lawful orders.
- Freezing works only for tokens with issuer controls. Native assets such as bitcoin and ether have no equivalent.

#### DeFi Positions and Smart Contracts

Lending, liquidity, and staking positions can lose value or liquidate while restrained. Evaluate:

- Whether the position's keys are accessible, and whether it can be unwound before liquidation thresholds are reached.
- Lock-up and withdrawal delays, and whether unwinding triggers taxable or evidentiary consequences.
- Whether protocol administrators have pause or recovery functions and will cooperate. Most protocols have no obligation to.

#### Forks, Airdrops, Staking Rewards, and Other Accruals

Seizure inventories should record asset-specific events that arise after seizure, such as chain forks and staking rewards. The legal treatment of accruals (whether they belong to the forfeited property) varies and should be addressed in orders and stipulations.

#### Evidence Handling

- Log every action with date, time (UTC), personnel, tools, and hash values.
- Keep a written record of price sources and block heights used for valuation.
- Separate the evidentiary copy of data from the operational wallet material.
- Use independent verification where feasible, such as a second examiner reproducing the address derivation and balance check.

### Legal Pathways to Recovery

#### United States (summary)

- **Criminal forfeiture and restitution:** forfeiture of proceeds and property involved in offenses is imposed on conviction. Restitution under the Mandatory Victims Restitution Act (18 U.S.C. § 3663A) is based on actual loss to victims.
- **Civil forfeiture:** an *in rem* action against the property under statutes such as 18 U.S.C. § 981, governed by Supplemental Rule G for notice and claims. Direct notice and publication start claim deadlines, and a claimant must have a qualifying interest and standing. Innocent-owner defenses exist under 18 U.S.C. § 983(d).
- **Remission and restoration:** after forfeiture, eligible victims can petition the Justice Department (28 C.F.R. Part 9) for return of forfeited property based on documented pecuniary loss. When property cannot cover all petitions, victims may receive proportionate shares, and decisions are discretionary.
- **Interlocutory sale:** Supplemental Rule G(7)(b) allows sale of property during litigation in limited circumstances, such as declining value or excessive custody costs, with proceeds substituting for the asset.
- **Administrative forfeiture:** for uncontested cases, the agency can forfeit without a court judgment if no claim is filed.
- **Private remedies:** victims can sue for fraud, seek constructive trusts, or participate in receiverships and bankruptcies.

```mermaid
flowchart LR
    A["Seizure warrant or restraint"] --> B["Direct notice and publication"]
    B --> C{"Claim filed?"}
    C -->|"No"| D["Default or administrative forfeiture"]
    C -->|"Yes"| E["Standing, tracing, and merits"]
    E --> F["Judgment or settlement"]
    D --> G["Remission petitions"]
    F --> G
    G --> H["Distribution to eligible victims"]
```

#### United Kingdom (summary)

- The Proceeds of Crime Act 2002 provides confiscation after conviction and civil recovery. Amendments introduced by the Economic Crime and Corporate Transparency Act 2023 added cryptoasset-specific powers to seize, detain, and forfeit cryptoassets. [Inference: summary; confirm commencement details.]
- Victims may assert proprietary claims in recovery proceedings (see the section 281 matter above).
- English courts have recognized cryptoassets as property capable of supporting proprietary injunctions and have ordered third-party disclosure from exchanges in private fraud claims (for example, *AA v Persons Unknown* [2019] EWHC 3556 (Comm)). The Property (Digital Assets etc) Act 2025 addresses the property status of digital assets. [Unverified: confirm commencement and scope.]

#### European Union (summary)

- Directive (EU) 2024/1260 on asset recovery and confiscation applies to crypto-assets and sets national transposition obligations, with a deadline falling in late November 2026. [Unverified: confirm the transposition deadline and national status.]
- The Transfer of Funds Regulation extends the Travel Rule to crypto-asset transfers, which improves originator and beneficiary data for tracing.

#### International Cooperation

- **MLATs and letters rogatory** for evidence and restraint requests.
- **FIU-to-FIU channels** (Egmont Group) for rapid information exchange that can support freezes.
- **Asset-recovery networks** such as CARIN and Interpol tools for informal cooperation.
- **FATF Recommendations** 4 and 38 on confiscation, provisional measures, and mutual legal assistance, and 15 and 16 on virtual-asset service providers and the Travel Rule.
- **Practical limit:** cooperation varies by country, and requests to some jurisdictions take months.

### Tracing Rules for Commingled Funds

When a victim's funds are mixed with other funds in one account or wallet, courts and receivers rely on **tracing rules** to decide how much of the remaining balance belongs to the victim. The chosen rule can change the result materially, so state and justify it.

| Rule | Principle |
| --- | --- |
| FIFO ("Clayton's Case") | Earliest deposits are treated as withdrawn first |
| Lowest Intermediate Balance Rule (LIBR) | The victim's claim cannot exceed the lowest balance between deposit and the tracing date, and later deposits by the wrongdoer do not replenish it |
| Pro rata (rateable proportion) | Each contributor shares in the remaining balance in proportion to contributions at the time of commingling |

**Example (hypothetical, USD).** An account holds 50,000 of other people's funds. The victim deposits 100,000, making 150,000. The wrongdoer withdraws 120,000, leaving 30,000. Later the wrongdoer deposits 40,000 of their own money, making 70,000.

| Method | Victim's traceable balance | Reasoning |
| --- | --- | --- |
| FIFO | 30,000 | The 50,000 of earlier funds is treated as withdrawn first, then 70,000 of the victim's 100,000 |
| LIBR | 30,000 | The lowest intermediate balance after the deposit was 30,000, and the later 40,000 does not increase it |
| Pro rata | 20,000 | Victim share after deposit is 100,000 / 150,000 = 66.7%, applied to the 30,000 remaining |

The 10,000 gap between pro rata and the other methods illustrates why methods must be disclosed. When funds of several victims are commingled, courts often favor pro rata sharing among them. Choice of method is a legal judgment and varies by jurisdiction and facts.

### Valuation, Custody Accounting, and Distribution

#### Valuation at Seizure

- **Record the price source, time, and rate for each asset.** For liquid assets, a volume-weighted average price across venues is a common measure:

$$P_{VWAP} = \frac{\sum_i p_i v_i}{\sum_i v_i}$$

- **Large positions are not liquid at the quoted price.** Selling a large quantity $q$ moves the market, so a realizable value can be modeled as $V = q \cdot P \cdot (1 - d(q))$, where $d(q)$ is a size-dependent discount. The function $d(q)$ is an estimate and should be labeled as such.
- **Document dispositions of forks, airdrops, and rewards** and whether they are included in the inventory.
- **Valuation date matters.** The date of seizure, judgment, and distribution can each yield a different dollar value, and the choice affects victims, claimants, and the government differently.

#### Costs and Net Distributable Pool

$$R_{net} = V_{realized} - C_{custody} - C_{admin} - C_{senior}$$

where $C_{custody}$ is custodian and security cost, $C_{admin}$ is administration and notice cost, and $C_{senior}$ is any senior or lien claims.

#### Pro Rata Remission with a Cap

If documented losses $L_i$ exceed the pool, victims receive a proportional share. If the pool exceeds total losses, each victim is capped at their loss. With $\lambda = \min\left(1, \frac{R_{net}}{\sum_j L_j}\right)$:

$$r_i = \lambda \cdot L_i$$

```python
from decimal import Decimal as D, ROUND_HALF_UP

def remit(pool, losses):
    pool = D(pool)
    total = sum(D(v) for v in losses.values())
    ratio = min(D(1), pool / total)
    pay = {k: (D(v) * ratio).quantize(D("0.01"), ROUND_HALF_UP)
           for k, v in losses.items()}
    surplus = pool - sum(pay.values())
    return ratio, pay, surplus

losses = {"A": 500000, "B": 300000, "C": 100000}
for pool in (700000, 1200000):
    ratio, pay, surplus = remit(pool, losses)
    print(f"Pool {pool}: ratio {ratio:.4f}, "
          f"A {pay['A']}, B {pay['B']}, C {pay['C']}, surplus {surplus}")
```

**Output**

```text
Pool 700000: ratio 0.7778, A 388888.89, B 233333.33, C 77777.78, surplus 0.00
Pool 1200000: ratio 1.0000, A 500000.00, B 300000.00, C 100000.00, surplus 300000.00
```

#### Dollar Versus In-Kind Recovery

Remission is typically measured in dollars of documented loss at the time of the offense. If seized crypto appreciates, the surplus beyond victims' dollar losses can accrue to the government unless an order directs otherwise. In-kind restitution, as in the Bitfinex order, returns the assets themselves. This allocation is the core of the 61,000 BTC dispute, where victims contend that a dollar-loss framework would deprive them of appreciation.

**Illustration (hypothetical).** 1,000 BTC are seized when BTC trades at $30,000, worth $30 million. Documented victim losses total $24 million. Later BTC trades at $60,000, so the holding is worth $60 million. Under a dollar-loss framework, victims receive up to $24 million (40% of current value) and $36 million of surplus remains for other uses. Under an in-kind or gain-sharing framework, victims would receive a larger share. The choice is legal and policy-driven, and forensic accountants should present results under each framework when asked.

#### Recovery Metrics

- **Freeze ratio:** $\eta = A_{frozen} / L_{reported}$. For the IC3 Kill Chain data, $679 / 1{,}164 \approx 58.3\%$, which matches the reported 58%.
- **Recovery gap in a laundering case:** In the AudiA6 laundering-service takedown, about €692,000 in cryptocurrency was frozen and over €86,000 seized, against more than €336 million processed. That is about €778,000 of €336 million, or roughly 0.23%, which shows that disrupting a service does not automatically recover proportional value. [helpnetsecurity](https://www.helpnetsecurity.com/2026/06/12/europol-audia6-crypto-laundering-service-ransomware-groups/)
- **Timeliness metric:** time from victim report to freeze. Longer delays correlate with lower recoveries because funds move [Inference].

### Evidence and Documentation Standards

A recovery file should let an independent reviewer reproduce the tracing and valuation:

1. The legal authority for each action, with dates.
2. The seed evidence and its provenance.
3. Chain data pulls with block heights, tool versions, and hashes.
4. Address-control verification records and access logs for key material.
5. Platform records obtained and the legal process used.
6. Valuation sources and rates, with the time zone convention (UTC for chain data).
7. The tracing method used and the sensitivity to alternatives.
8. The inventory of assets seized and later accruals, reconciled to custodian statements.
9. Victim-loss verification records for remission or restitution.

### Challenges, Risks, and Controls

- **Speed:** funds can be moved or laundered within hours. Pre-arranged contacts at issuers and exchanges shorten response time.
- **Non-freezable assets:** bitcoin, ether, and privacy assets cannot be frozen on-chain, so control depends on keys or custodians.
- **Cross-border limits:** platform location and cooperation vary, and legal process can take months.
- **Standing and tracing burdens on victims:** as the Prince Group order shows, claimants who cannot trace their funds into seized wallets may be treated as general creditors. Victim-assistance programs should help victims document tracing early.
- **Competing priorities:** policies on holding forfeited assets, such as a reserve, can interact with victim restitution, and the timing and sequencing of claims matter.
- **Wrongful or overbroad freezes:** innocent parties can be affected by address-based freezes, so use narrow targeting, document the basis, and provide a challenge route.
- **Custody risk:** government custody concentrates assets and keys, creating a security target that needs institutional-grade controls.
- **Valuation volatility:** the dollar outcome for victims, claimants, and the government depends on the dates chosen.
- **Scale of victim identification:** large cases may involve tens of thousands of victims in many countries, which stresses verification and distribution systems.
- **Statistics:** totals "frozen," "restrained," "seized," and "forfeited" mean different things, so use the source's term and date.

### Reporting Standards for Practitioners

A defensible report should:

- Define terms (frozen, restrained, seized, forfeited, distributed) and use them consistently.
- State the control model for each asset and the mechanism used.
- Disclose the tracing method, the alternatives, and the effect of each on the result.
- Provide valuation under each relevant date and framework when the choice is contested.
- Separate verified facts from inference, particularly for attribution and ownership.
- List limitations, including data gaps, unresolved legal questions, and assumptions about price and liquidity.

**Key Points**

- Seizure depends on who controls the asset, and the mechanisms differ for custodial accounts, issuer-controlled stablecoins, self-hosted wallets, smart contracts, and privacy assets.
- Freezing is fast but temporary, and it must be followed by a legal process that decides ownership. Stablecoin issuers can freeze and reissue tokens, but native assets such as bitcoin require keys or custodian cooperation.
- Tracing evidence is also legal evidence. In the Prince Group matter, claimants who could not plausibly trace their funds into the seized wallets lost standing.
- Tracing rules for commingled funds (FIFO, LIBR, pro rata) can yield different results, so disclose and justify the method.
- Remission and restitution are usually measured in dollars of documented loss, so appreciation of seized assets can leave a surplus that courts and policymakers must allocate.
- Published totals use different definitions and dates, so cite the source and the term it uses.
- Cooperation among agencies, issuers, exchanges, and foreign authorities determines how much is recovered, and a single laundering-service takedown can recover well under 1% of the value processed.
- Policy developments, including holding of forfeited bitcoin and stablecoin freeze obligations, are changing, so verify current status before relying on them.

**Conclusion**

Seizing and recovering digital assets requires technical control of the asset, legal authority to restrain and forfeit it, and accounting discipline to value it and divide it among claimants. Success depends on moving quickly to freeze assets at chokepoints such as issuers and exchanges, preserving evidence that supports tracing, and choosing legal pathways that connect seized assets to victims. Recent matters show that recovery is rarely proportional to losses, that tracing and standing can decide who gets heard, and that the treatment of appreciation and of government holding policy are open questions. Practitioners should state assumptions, disclose limitations, and keep legal and policy references current.

**Related Topics**

- Stablecoin issuer compliance and freeze governance
- Civil and criminal forfeiture procedure for digital assets
- Remission, restoration, and victim-compensation program design
- Equitable tracing doctrine and commingled-fund analysis
- Cryptoasset custody for government agencies
- Interlocutory sale and valuation of seized crypto
- Mutual legal assistance and cross-border freezing orders
- Compelled disclosure of keys and passphrases
- Insolvency receiverships and recovery in crypto cases
- Travel Rule implementation and VASP cooperation
- Government cryptoasset reserve policy and accounting
- Expert-witness practice for blockchain tracing and valuation