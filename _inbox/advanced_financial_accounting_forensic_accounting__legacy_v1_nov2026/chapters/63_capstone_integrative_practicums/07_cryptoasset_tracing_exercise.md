## Cryptoasset Tracing Exercise


### Purpose and Learning Objectives

This capstone practicum integrates blockchain analytics, forensic accounting methodology, valuation, evidence handling and expert reporting into one end-to-end engagement. Students trace the movement of stolen or misappropriated cryptoassets from a known "seed" transaction to identifiable endpoints (exchanges, unspent balances, obfuscation services) and quantify the result in accounting terms.

After completing the exercise, a student can:

- Preserve and document on-chain evidence so it is reproducible and defensible.
- Apply address-clustering heuristics for UTXO chains (Bitcoin-like) and account-based chains (Ethereum-like), and state the confidence of each.
- Apply and compare tracing methodologies for commingled funds: FIFO, LIFO, Poison, Haircut (proportional) and the Lowest Intermediate Balance Rule (LIBR).
- Reconcile traced amounts to the original loss with no unexplained residual.
- Value assets at defined timestamps with a disclosed price methodology.
- Write a forensic report that separates facts, inferences and limitations.

**Key Points**

- Tracing shows movement of value. It does not by itself prove who controls an address; attribution normally requires off-chain evidence such as exchange KYC records obtained through legal process.
- The choice of tracing methodology can change the quantified result materially, so it must be disclosed and tested through sensitivity analysis.
- Every figure in the report must reconcile to the seed amount.

---

### Prerequisite Concepts (Concise Refresher)

- **UTXO model:** Value is held as discrete unspent transaction outputs. A transaction consumes inputs and creates outputs. Fees are the input total minus the output total.
- **Account model:** Balances are stored per address, and transfers adjust balances. Token transfers on Ethereum-style chains are recorded as contract event logs (for example, ERC-20 `Transfer` events), and native ETH movements inside contracts appear as internal transactions or traces.
- **Address clustering:** Grouping addresses likely controlled by one entity, using behavioral heuristics (probabilistic, not proof).
- **Commingling:** Mixing funds from different sources in one address or wallet, which forces a rule for deciding which units "left."
- **Chain-hopping and bridges:** Moving value between blockchains through swap services or bridge contracts, which breaks a single-chain graph.

---

### Exercise Scenario (Synthetic)

**Client:** Harborview Capital LLC, a fictional asset manager.

**Incident:** On the reporting date, 12.0 BTC left a custody wallet (`VICTIM`) to an attacker-controlled address (`A1`) after a credential-phishing compromise.

**Engagement:** Counsel retains the forensic accountant to (1) trace the funds, (2) identify exchange endpoints for freeze and subpoena requests, (3) quantify loss and potential recovery, and (4) prepare an expert report.

The synthetic transfer set used for the worked example (no real addresses, fees ignored for clarity):

| TxID | From | To | Amount (BTC) | Note |
| --- | --- | --- | --- | --- |
| T1 | VICTIM | A1 | 12.0 | Seed: stolen funds |
| T2 | A1 | A2 | 8.0 | Split |
| T3 | A1 | A3 | 4.0 | Split |
| T4 | CLEAN1 | A2 | 5.0 | Unrelated third-party funds (commingling) |
| T5 | A2 | EXCH_DEP | 6.0 | Deposit address at an exchange |
| T6 | A2 | A4 | 4.0 | Onward transfer |
| T7 | A3 | MIXER | 4.0 | Obfuscation service |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" role="img" aria-labelledby="t1">
<title id="t1">Synthetic Funds Flow (svg_diagram)</title>
<rect width="700" height="270" fill="#ffffff" />
<text x="10" y="18" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Synthetic Funds Flow (svg_diagram)</text>
<rect x="10" y="120" width="90" height="40" rx="6" fill="#fde2e2" stroke="#b42318" />
<text x="55" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">VICTIM</text>
<rect x="150" y="120" width="80" height="40" rx="6" fill="#fff1d6" stroke="#b54708" />
<text x="190" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A1</text>
<rect x="150" y="30" width="90" height="36" rx="6" fill="#e6f4ea" stroke="#1e7b34" />
<text x="195" y="53" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CLEAN1</text>
<rect x="330" y="60" width="80" height="40" rx="6" fill="#fff1d6" stroke="#b54708" />
<text x="370" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A2</text>
<rect x="330" y="190" width="80" height="40" rx="6" fill="#fff1d6" stroke="#b54708" />
<text x="370" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A3</text>
<rect x="540" y="30" width="120" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="600" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EXCH_DEP</text>
<rect x="540" y="100" width="120" height="40" rx="6" fill="#fff1d6" stroke="#b54708" />
<text x="600" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A4</text>
<rect x="540" y="190" width="120" height="40" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="600" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MIXER</text>
<line x1="100" y1="140" x2="150" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="125" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T1 12.0</text>
<line x1="230" y1="130" x2="330" y2="88" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="268" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T2 8.0</text>
<line x1="230" y1="150" x2="330" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="268" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T3 4.0</text>
<line x1="240" y1="55" x2="330" y2="72" stroke="#1e7b34" stroke-width="1.5" marker-end="url(#arr)" />
<text x="283" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T4 5.0 (clean)</text>
<line x1="410" y1="72" x2="540" y2="50" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="478" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T5 6.0</text>
<line x1="410" y1="90" x2="540" y2="118" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="478" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T6 4.0</text>
<line x1="410" y1="210" x2="540" y2="210" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="475" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">T7 4.0</text>
<text x="370" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">residual 3.0</text>
</svg>

---

### Engagement Workflow

```mermaid
flowchart TD
    A["Phase 0: Intake and Scoping"] --> B["Phase 1: Evidence Preservation"]
    B --> C["Phase 2: Seed Identification"]
    C --> D["Phase 3: Graph Expansion"]
    D --> E["Phase 4: Clustering and Attribution"]
    E --> F["Phase 5: Obfuscation and Cross-Chain Handling"]
    F --> G["Phase 6: Method Selection and Quantification"]
    G --> H["Phase 7: Valuation and Reconciliation"]
    H --> I["Phase 8: Report and Testimony Preparation"]
    D -->|"New branch found"| D
    F -->|"Bridge or swap detected"| D
    G -->|"Sensitivity analysis"| G
```

---

### Phase-by-Phase Procedure

#### Phase 0: Intake and Scoping

Document the following before touching any data:

- The engagement letter and scope: who instructed you, for what purpose (civil recovery, criminal referral, insurance claim, audit), and under what standards.
- Seed facts: victim addresses, transaction hashes, UTC timestamps, assets, and amounts as reported by the client.
- Conflict checks and independence confirmations.
- The hypothesis set, including the possibility that the "theft" was an insider transfer or a legitimate movement.

#### Phase 1: Evidence Preservation

- Capture transactions from at least two independent sources (for example, your own full node plus one public explorer) and compare them.
- For each transaction record: hash, block height, block timestamp (UTC), sender(s), recipient(s), amount, fee, confirmations at retrieval, source, retrieval time, and tool version.
- Export raw data (JSON or CSV) and seal it with a cryptographic hash so later changes are detectable.

**Example**

```python
import hashlib
import json
import datetime

def seal(records, path):
    """Write records as canonical JSON and return a custody entry with a SHA-256 digest."""
    payload = json.dumps(records, sort_keys=True, separators=(",", ":")).encode()
    digest = hashlib.sha256(payload).hexdigest()
    with open(path, "wb") as f:
        f.write(payload)
    return {
        "file": path,
        "sha256": digest,
        "sealed_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    }
```

#### Phase 2: Seed Identification

Confirm that the seed transaction is final (sufficient confirmations, not reorganized) and that the amount matches the client's records. Identify the exact outputs or token transfers that constitute the stolen asset. On UTXO chains, tag the specific outputs; on account chains, tag the transfer event and amount.

#### Phase 3: Graph Expansion

Build a directed graph where nodes are addresses (or clusters) and edges are transfers with amount, time, and transaction hash. Expand breadth-first from the seed, applying stopping rules:

- Stop at a **service endpoint** (exchange deposit, custodian, payment processor) identified with sufficient confidence.
- Stop at an **obfuscation boundary** (mixer, privacy protocol, off-chain network) and record it as a boundary rather than guessing across it.
- Stop at **unspent** balances and report them as current holdings.
- Stop when remaining value per branch falls below a pre-agreed materiality threshold, and document the threshold.

#### Phase 4: Clustering and Attribution

**UTXO heuristics**

| Heuristic | Logic | Main failure mode |
| --- | --- | --- |
| Common-input-ownership | Inputs spent together in one transaction are likely controlled by one entity | CoinJoin and collaborative transactions |
| Change detection | The output that is a first-use address, has the same script type as the inputs, or has a non-round amount is likely change | Wallets that randomize or mimic payment patterns |
| Peel chain | A repeating pattern of a small payment plus a large change output moving forward | Legitimate payroll or batching patterns |
| Address reuse | Reused addresses link activity | Shared or custodial addresses |

**Example (change detection and common-input-ownership)**

A transaction spends inputs from `X1` (1.2), `X2` (0.9) and `X3` (0.5), total 2.6 BTC, and creates outputs of 2.0 BTC to `Y1` and 0.599 BTC to `Y2`, with a 0.001 BTC fee. `X1`, `X2` and `X3` are clustered under common-input-ownership. If `Y2` is a first-use address with the same script type as the inputs and `Y1` is a round amount, `Y2` is the probable change output and joins the cluster. Each step is a probabilistic inference, and each should carry a confidence label.

A peel chain, in numbers: a 50 BTC input yields 1.5 BTC to a recipient, 48.49 BTC change and a 0.01 BTC fee. The next hop spends the 48.49 BTC into 1.5 BTC, 46.98 BTC and a 0.01 BTC fee. Following the larger output at each hop is the standard tracing path.

**Account-model heuristics**

- **Gas funding source:** The address that first funded a wallet's gas often links related wallets.
- **Deposit-address sweeping:** Exchanges typically sweep many deposit addresses into hot wallets, so a deposit address can be linked to an exchange by its sweep behavior.
- **Nonce and timing patterns:** Automated scripts leave regular signatures.
- **Contract interactions:** DEX swaps, bridges, and mixers are identified from router and contract addresses and from event logs.

Attribution of a cluster to a real-world entity needs corroboration (labeled data sets, open-source intelligence, or legal-process responses). Label unlabelled clusters as such.

#### Phase 5: Obfuscation and Cross-Chain Handling

- **DEX swaps:** Follow the swap event to the output token and recipient. Amounts change, so record the exchange rate and trace the output asset.
- **Bridges:** Match the source-chain lock or burn event to the destination-chain mint or release, using amount, timing, and bridge identifiers.
- **Mixers and CoinJoin:** Fixed-denomination mixers and CoinJoin rounds create many plausible outputs. Heuristic de-mixing is probabilistic; report such links as [Inference] with the criteria used, or stop at the boundary.
- **Privacy coins:** On-chain analysis alone generally cannot follow value through Monero-style privacy; report as a boundary and look for off-chain pivots (exchange on/off ramps).
- **Off-chain networks and custodial layers:** Report as boundaries.
- **Stablecoin issuers:** Some issuers can freeze balances at specific addresses on request, which makes stablecoin endpoints time-critical for recovery. Availability and policy vary by issuer.

#### Phase 6: Method Selection and Quantification

When stolen and clean funds are commingled, a rule is needed to decide which units were moved.

- **FIFO:** The earliest funds received are deemed spent first.
- **LIFO:** The latest funds received are deemed spent first.
- **Poison:** Any output of an address holding tainted funds is fully tainted. This is a screening and upper-bound view, not a measure of recoverable value.
- **Haircut (proportional):** Each outflow carries the same tainted fraction as the address's pooled balance:

$$\tau_{out} = w \cdot \frac{T}{B}$$

where $w$ is the withdrawal amount, $T$ the tainted balance, and $B$ the total balance before the withdrawal.

- **Lowest Intermediate Balance Rule (LIBR):** Withdrawals are deemed to come from clean funds first, so the tainted balance after a withdrawal is:

$$T' = \min(T,\; B - w)$$

and the tainted amount carried out is $T - T'$.

Legal tracing doctrines differ by jurisdiction. English-law authorities include *Clayton's Case* (FIFO), *Re Hallett's Case* (the trustee is deemed to spend its own funds first) and *Barlow Clowes v Vaughan* (pro-rata where appropriate); US courts commonly apply LIBR in equitable tracing. Confirm the applicable rule with counsel rather than choosing it on arithmetic grounds.

**Example**

The following program uses only the Python standard library and runs offline on the synthetic data above.

```python
from collections import defaultdict
from dataclasses import dataclass

@dataclass(frozen=True)
class Transfer:
    txid: str
    src: str
    dst: str
    amount: float

TRANSFERS = [
    Transfer("T1", "VICTIM", "A1", 12.0),
    Transfer("T2", "A1", "A2", 8.0),
    Transfer("T3", "A1", "A3", 4.0),
    Transfer("T4", "CLEAN1", "A2", 5.0),
    Transfer("T5", "A2", "EXCH_DEP", 6.0),
    Transfer("T6", "A2", "A4", 4.0),
    Transfer("T7", "A3", "MIXER", 4.0),
]

METHODS = ["FIFO", "LIFO", "HAIRCUT", "LIBR", "POISON"]

def withdraw(lots, amount, method):
    """Remove `amount` from `lots` (list of (amount, tainted) tuples).
    Returns the pieces taken as a list of (amount, tainted)."""
    if method in ("FIFO", "LIFO"):
        taken, remaining = [], amount
        while remaining > 1e-12:
            idx = 0 if method == "FIFO" else -1
            lot_amt, lot_taint = lots[idx]
            use = min(remaining, lot_amt)
            share = lot_taint * (use / lot_amt)
            taken.append((use, share))
            if use >= lot_amt - 1e-12:
                lots.pop(idx)
            else:
                lots[idx] = (lot_amt - use, lot_taint - share)
            remaining -= use
        return taken

    total = sum(a for a, _ in lots)
    taint = sum(t for _, t in lots)
    new_total = total - amount
    if method == "HAIRCUT":
        taken_taint = amount * taint / total
        new_taint = taint - taken_taint
    elif method == "LIBR":
        new_taint = min(taint, new_total)
        taken_taint = taint - new_taint
    else:  # POISON
        taken_taint = amount if taint > 0 else 0.0
        new_taint = new_total if taint > 0 else 0.0
    lots[:] = [(new_total, new_taint)] if new_total > 1e-12 else []
    return [(amount, taken_taint)]

def trace(transfers, method):
    ledger = defaultdict(list)
    for tx in transfers:
        if tx.src == "VICTIM":
            pieces = [(tx.amount, tx.amount)]      # stolen funds
        elif tx.src.startswith("CLEAN"):
            pieces = [(tx.amount, 0.0)]            # unrelated funds
        else:
            pieces = withdraw(ledger[tx.src], tx.amount, method)
        ledger[tx.dst].extend(pieces)
    return ledger

ADDRS = ["EXCH_DEP", "A4", "A2", "MIXER"]
for m in METHODS:
    led = trace(TRANSFERS, m)
    parts = []
    for a in ADDRS:
        bal = sum(x for x, _ in led[a])
        tnt = sum(t for _, t in led[a])
        parts.append(f"{a} {tnt:.4f}/{bal:.4f}")
    print(f"{m:<8}| " + " | ".join(parts))
```

**Output**

Each cell shows tainted BTC / total BTC held at the endpoint.

```text
FIFO    | EXCH_DEP 6.0000/6.0000 | A4 2.0000/4.0000 | A2 0.0000/3.0000 | MIXER 4.0000/4.0000
LIFO    | EXCH_DEP 1.0000/6.0000 | A4 4.0000/4.0000 | A2 3.0000/3.0000 | MIXER 4.0000/4.0000
HAIRCUT | EXCH_DEP 3.6923/6.0000 | A4 2.4615/4.0000 | A2 1.8462/3.0000 | MIXER 4.0000/4.0000
LIBR    | EXCH_DEP 1.0000/6.0000 | A4 4.0000/4.0000 | A2 3.0000/3.0000 | MIXER 4.0000/4.0000
POISON  | EXCH_DEP 6.0000/6.0000 | A4 4.0000/4.0000 | A2 3.0000/3.0000 | MIXER 4.0000/4.0000
```

In this dataset LIFO and LIBR coincide because the clean deposit arrived last. In general they differ. Poison flags 13.0 BTC of "exposure" against only 12.0 BTC stolen, which is why it is a screening upper bound rather than a recovery measure.

#### Phase 7: Valuation and Reconciliation

**Reconciliation identity.** Every unit of the seed amount $S$ must land in exactly one bucket:

$$S = R_{exch} + R_{unspent} + R_{obf} + R_{onward}$$

where $R_{exch}$ is value at identified service endpoints, $R_{unspent}$ is value still sitting in tracked addresses, $R_{obf}$ is value that entered obfuscation boundaries, and $R_{onward}$ is value moved to addresses not yet resolved.

| Bucket | FIFO | LIBR | Haircut |
| --- | --- | --- | --- |
| Exchange deposit (`EXCH_DEP`) | 6.0000 | 1.0000 | 3.6923 |
| Onward, unresolved (`A4`) | 2.0000 | 4.0000 | 2.4615 |
| Unspent at `A2` | 0.0000 | 3.0000 | 1.8462 |
| Obfuscation (`MIXER`) | 4.0000 | 4.0000 | 4.0000 |
| **Total** | **12.0000** | **12.0000** | **12.0000** |

**Valuation.** Loss in reporting currency is:

$$L = \sum_i q_i \cdot P_i$$

where $q_i$ is the quantity of asset $i$ and $P_i$ is its fair-market price at the specified timestamp. Specify and disclose the price source (for example, a volume-weighted average across named venues at a stated UTC time, or a daily close), keep the same source throughout, and present network fees separately.

Illustration with assumed prices: at an assumed $60,000 per BTC on the theft date, the loss is $12.0 \times 60{,}000 = \$720{,}000$. At an assumed $70,000 per BTC on the freeze-request date, the quantity attributed to the exchange endpoint is worth $420,000 under FIFO (6.0 BTC) or $70,000 under LIBR (1.0 BTC). The price levels are illustrative, not market data.

Recognition and measurement of the loss and any expected recovery in the client's financial statements follow the applicable framework. Under US GAAP, ASU 2023-08 requires in-scope crypto assets to be measured at fair value with changes in net income; under IFRS, the classification question depends on the entity's holding purpose. Coordinate with the client's auditors; the forensic report quantifies, it does not set accounting policy.

#### Phase 8: Report and Testimony Preparation

Recommended expert report structure:

1. Engagement, scope, and instructions received.
2. Qualifications and standards followed.
3. Materials relied upon and evidence-handling log (with digests).
4. Methodology, including heuristics used and the tracing rule applied.
5. Findings by branch, each with a confidence level.
6. Sensitivity analysis showing results under alternative tracing rules.
7. Quantification and reconciliation.
8. Assumptions, limitations, and items not examined.
9. Appendices: transaction tables, graph exhibits, tool versions.

**Confidence taxonomy (recommended convention):**

| Level | Meaning | Typical basis |
| --- | --- | --- |
| Confirmed | Directly evidenced | On-chain fact or legal-process response |
| High | Multiple independent heuristics agree | Common-input-ownership plus change detection plus timing |
| Moderate | One strong heuristic | Single behavioral link |
| Low | Weak or conflicting signals | Amount or timing correlation only |

---

### Tooling Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Explorers | Etherscan-family explorers, mempool.space, Blockstream explorer | Good for verification; verify against a second source |
| Commercial analytics | Chainalysis Reactor, TRM Labs, Elliptic, Crystal Intelligence | Entity labels and cross-chain coverage vary by vendor |
| Investigative graph tools | Arkham Intelligence, MetaSleuth, Breadcrumbs | Labels are a mix of curated and crowd-sourced data |
| Open source | Bitcoin Core RPC, BlockSci, GraphSense, pandas, networkx, Neo4j | More effort required; fully inspectable methodology |

Features, data coverage, and pricing change, so verify current capabilities before relying on any tool. When using vendor labels or risk scores as evidence, document the vendor, label date, and any limitations, since methodology is typically proprietary.

---

### Legal, Ethical, and Compliance Boundaries

- Work only within the engagement scope and applicable law; do not attempt to access or interfere with third-party wallets or services.
- Identity attribution through exchanges requires legal process (subpoena, court order, or mutual legal assistance), or voluntary disclosure by the service within its policies. Report the on-chain facts that support such requests.
- Sanctions designations of addresses and services change over time, and court rulings have affected specific designations. Check current official lists on the date of the work.
- Obligations under the FATF Travel Rule (Recommendation 16) and VASP guidance (Recommendation 15) shape what data exchanges hold and share; practices vary by jurisdiction.
- Admissibility standards vary (for example, Daubert and Federal Rule of Evidence 702 in US federal courts); document reproducibility so a different examiner can replicate your result from the same inputs.
- Treat personal data minimally, and protect privileged materials.

---

### Common Pitfalls

- Reporting heuristic clusters as established fact without a confidence label.
- Treating Poison-method exposure as recoverable value.
- Forgetting that clean funds were commingled, which overstates the tainted amount at endpoints.
- Mixing price sources or timestamps across the report.
- Omitting the network fee, or double counting it in the loss.
- Following a CoinJoin output as if it were a normal change output.
- Ignoring token-level traces: on account chains, native-asset transfers and token transfers are recorded separately.
- Stopping at a labeled exchange cluster without identifying whether the deposit address is shared among customers.
- Failing to reconcile branches back to the seed amount.

---

### Student Deliverables and Assessment

Deliverables: (1) evidence log with sealed exports, (2) transaction graph exhibit, (3) clustering and attribution memo with confidence levels, (4) method-comparison sensitivity table, (5) valuation workpaper, (6) reconciliation schedule, (7) draft expert report of at least 8 pages, (8) a one-page summary suitable for counsel and freeze-request drafting.

| Criterion | Weight |
| --- | --- |
| Evidence preservation and chain of custody | 15 |
| Correctness of graph expansion and stopping rules | 15 |
| Clustering and attribution with calibrated confidence | 15 |
| Tracing method application and sensitivity analysis | 20 |
| Valuation and reconciliation accuracy | 15 |
| Report quality (clarity, limitations, separation of fact from inference) | 15 |
| Professional and ethical judgment | 5 |

**Instructor variants:** (a) an Ethereum and ERC-20 stablecoin case with a DEX swap, (b) a cross-chain bridge case, (c) a ransomware payment case with peel chains and a mixer, (d) an embezzlement case where the client's own treasury wallet is the origin, (e) a sanctions-evasion screening case.

**Conclusion**

A defensible cryptoasset tracing engagement depends on disciplined evidence handling, transparent heuristics, explicit commingling rules, and a reconciliation that accounts for every unit of the seed amount. The worked example shows the exchange-attributed amount ranging from 1.0 to 6.0 BTC depending solely on the tracing rule, so the report should present the range, the rule selected, and the reason.

**Next Steps**

- Re-run the exercise on a live public-chain dataset using a full node and at least one open-source graph tool.
- Extend the Python engine to read UTXO-level data and to handle swaps and bridges.
- Draft a mock freeze request and a mock subpoena schedule based on the traced endpoints.

**Related Topics**

- Blockchain Forensics Fundamentals (UTXO and account models)
- Address Clustering Heuristics and Error Rates
- Legal Tracing Rules for Commingled Funds
- Cross-Chain Bridge and DEX Forensics
- Mixer, CoinJoin, and Privacy Protocol Analysis
- Crypto Asset Valuation and Fair Value Accounting
- Digital Evidence Handling and Chain of Custody
- Expert Report Writing and Testimony
- Sanctions Screening and AML Controls for VASPs
- Ransomware Payment Tracing