## Address Clustering and Transaction Graph Analysis


### Scope and Forensic Relevance

**Address clustering** is the inference that two or more blockchain addresses are controlled by the same entity. **Transaction graph analysis** represents ledger activity as a graph, with addresses, transactions, or entities as nodes and value transfers as edges, so flows can be traced, measured, and classified. **Attribution** links a cluster to a real-world person or service. The first two are technical inferences from public data. Attribution always needs outside evidence such as exchange records, signed messages, device data, or public disclosures.

Blockchains are pseudonymous: addresses are not tied to names. They are also fully transparent, so every transfer is permanently visible. This is why graph methods work, and why they can produce confident-looking but wrong conclusions.

Forensic and financial accounting uses include:

1. **Completeness of holdings.** Starting from known addresses, clustering finds related addresses that may hold unreported assets.
2. **Source and application of funds.** Analysts reconstruct where funds originated and where they went, including intermediaries.
3. **Asset tracing and recovery.** Tracing identifies the regulated service (an exchange, OTC desk, or custodian) that holds identifying records and can freeze assets.
4. **Fraud pattern detection.** Ponzi schemes, round-tripping, wash trading, structuring, and layering each leave graph signatures.
5. **Reconciliation.** Entity-level flows are mapped to ledger entries, customer statements, and tax records.
6. **Sanctions and AML exposure.** Direct and indirect exposure to listed or high-risk entities is quantified.

**Key Points**

- Clustering heuristics are **probabilistic inferences**, not proof of common control. Each has known failure modes.
- A single false merge can combine thousands of unrelated addresses, so every merge should carry recorded evidence and be reversible.
- Graph tracing of pooled balances requires an explicit **tracing rule**. Different rules produce different, equally defensible numbers from identical on-chain facts.
- Exchange-internal trades, off-chain ledgers, mixers, and privacy-by-design chains create boundaries that graph analysis alone cannot cross.
- Findings should separate **observed facts** (a transaction spent these inputs), **inferences** (these inputs share an owner), and **external attributions** (this cluster belongs to a named service).

### Foundations: Ledger Models and Graph Representations

#### The UTXO Model

In a **UTXO (unspent transaction output) ledger** such as Bitcoin, Litecoin, or Dogecoin, a transaction consumes one or more previous outputs as **inputs** and creates new **outputs**. Each output locks value to a spending condition, usually an address derived from a public key or script. There are no balances, only a set of unspent outputs, and a wallet's balance is the sum of the outputs its keys can spend.

$$\text{fee} = \sum_{i \in \text{inputs}} v_i - \sum_{j \in \text{outputs}} u_j$$

A UTXO transaction has many inputs and many outputs, so it is a **hyperedge** rather than a simple link between two addresses. It does not state which input paid which output. That mapping must be assumed, which is why UTXO tracing needs an allocation rule.

Two structural facts drive UTXO clustering:

- To spend multiple outputs in one transaction, the spender must produce a valid signature for every input. In ordinary single-party wallets this implies one party controls all the input keys.
- Wallets usually return the difference between inputs and payment to a **change output** at an address the sender controls.

#### The Account Model

In an **account-based ledger** such as Ethereum and EVM chains or TRON, each account has a balance, and a transfer debits one account and credits another. Token balances (ERC-20, TRC-20) live in token contracts, and native-coin transfers made by contracts appear only in **execution traces** (internal transactions). Because balances are pooled, the ledger gives no unit-level provenance, so tracing through an account needs a pooled-balance rule such as FIFO, pro-rata, or lowest intermediate balance.

Other models:

| Ecosystem | Structure | Clustering Implication |
| --- | --- | --- |
| Solana | Wallet (signing key) owns separate **token accounts** per mint | Cluster at the owner level, and treat token accounts as sub-nodes |
| TRON | Account model, accounts must be activated by a funded account | Activation creates a creator-to-created link |
| XRP Ledger, Stellar | Shared deposit addresses with destination tags or memos | The tag or memo identifies the customer, so it must be preserved |
| Cosmos-family chains | Account model with memo fields | Same as above |

#### Graph Abstractions

| Abstraction | Nodes | Edges | Best For |
| --- | --- | --- | --- |
| Address graph | Addresses | Value transferred from one address to another | Fine-grained tracing, clustering |
| Transaction graph | Transactions | Output of one transaction spent by another | UTXO flow, peeling chains |
| Bipartite (address–transaction) | Addresses and transactions | Input and output memberships | Faithful representation of multi-input and multi-output transactions |
| Entity graph | Clusters or labeled entities | Aggregated flows between entities | Counterparty analysis, reporting |
| Temporal graph | Any of the above | Edges stamped with block time | Sequence, bursts, correlation |

An **entity graph** is built by contracting each cluster into a single node. The aggregated edge weight between entities $A$ and $B$ is:

$$W_{AB} = \sum_{a \in A} \sum_{b \in B} w_{ab}$$

Transfers where both endpoints lie in the same cluster become internal movements and are removed or recorded as self-loops. This shrinks the graph and exposes counterparties, but any clustering error is propagated into the contracted graph.

#### Allocating Value Across Inputs and Outputs

For a UTXO transaction with input values $v_i$, total input $V = \sum_i v_i$, and output values $u_j$, a common proportional allocation assigns the flow from input $i$ to output $j$ as:

$$f_{ij} = \frac{v_i \, u_j}{V}$$

The fee is treated as a separate sink. This is a modeling convention rather than an observed fact, because the protocol does not record which input funded which output. It is the basis for the haircut tracing method.

### Graph Construction Pipeline

A defensible graph is built through documented, repeatable steps:

1. **Acquire data** from a full node (an archive node with trace support for EVM chains) or a documented provider. Record the node software and version, block range, and retrieval time.
2. **Normalize** transactions into a canonical schema: transaction ID, block height and time, inputs (previous outpoint, address, value, script type), outputs, fee, and for EVM chains `from`, `to`, `value`, `status`, internal transfers, and token `Transfer` logs.
3. **Resolve addresses** from scripts where possible (some outputs, such as `OP_RETURN` or bare multisig, have no standard address).
4. **Filter** failed or reverted transactions (they transfer nothing), and treat dust and zero-value transfers separately.
5. **Create nodes and edges** with attributes: value in native units, value in fiat at transaction time (with a documented price source), timestamp, direction, asset, and transaction hash for traceability.
6. **Enrich** with labels, each carrying source, date, and confidence.
7. **Version and hash** the dataset and parameter set so results are reproducible.

**Example** (Python with `networkx`, building an entity-level graph from address transfers; input schema simplified):

```python
import networkx as nx

def build_entity_graph(transfers, cluster_of, label_of):
    """
    transfers : iterable of dicts {src, dst, value_usd, ts, txid}
    cluster_of: dict address -> cluster id (unclustered addresses map to themselves)
    label_of  : dict cluster id -> (category, confidence)
    """
    G = nx.DiGraph()
    for t in transfers:
        a = cluster_of.get(t["src"], t["src"])
        b = cluster_of.get(t["dst"], t["dst"])
        if a == b:
            continue                              # internal movement within one entity
        if G.has_edge(a, b):
            e = G[a][b]
            e["value_usd"] += t["value_usd"]
            e["n_tx"] += 1
            e["first_ts"] = min(e["first_ts"], t["ts"])
            e["last_ts"] = max(e["last_ts"], t["ts"])
            e["txids"].append(t["txid"])          # keep evidence for every aggregated edge
        else:
            G.add_edge(a, b, value_usd=t["value_usd"], n_tx=1,
                       first_ts=t["ts"], last_ts=t["ts"], txids=[t["txid"]])
    for n in G.nodes:
        cat, conf = label_of.get(n, ("unknown", None))
        G.nodes[n]["category"] = cat
        G.nodes[n]["confidence"] = conf
    return G
```

**Key Points**

- Keep transaction hashes on every aggregated edge so any conclusion can be traced back to primary ledger data.
- Convert to fiat at **transaction time**, not at analysis time, and document the price source.
- Record excluded data (failed transactions, dust, filtered hubs) and the reason for each exclusion.

### Clustering on UTXO Chains

#### Common-Input-Ownership Heuristic

The **common-input-ownership heuristic (CIOH)**, also called the multi-input heuristic, states that all input addresses of a transaction are controlled by the same entity. It is implemented with a **union-find (disjoint-set)** structure: for each transaction, union all input addresses, and the resulting connected components are clusters. It is the most widely used and most productive heuristic. Early academic work (Reid and Harrigan 2011, Ron and Shamir 2013, Meiklejohn et al. 2013) showed that it can collapse a large share of addresses into relatively few clusters. Later work (Harrigan and Fretter 2016) attributed much of its effectiveness to address reuse and wallet behavior.

**Failure modes (confounders):**

| Confounder | Why CIOH Fails |
| --- | --- |
| **CoinJoin** (Wasabi, Whirlpool, JoinMarket, and similar) | Many unrelated parties co-sign one transaction, deliberately breaking the assumption |
| **PayJoin / P2EP** | The receiver adds an input to the payer's transaction |
| **Collaborative or shared-wallet services** | Multiple users' funds may be co-spent by a service |
| **Custodial pooling** | Inputs belong to an operator, but the cluster represents customers' claims and operator holdings together |
| **Dust attacks** | An attacker sends tiny outputs hoping the victim co-spends them, falsely linking the attacker's and victim's addresses [the attacker benefits only if the victim later spends them together] |
| **Unusual script types** | Multisig and Taproot script-path spends may involve several signers |

**CoinJoin recognition** typically relies on structural signals: many inputs from different addresses, several outputs of identical value, and fixed-denomination or coordinated-round patterns. Newer coordinator protocols that use variable-amount credentials do not always produce equal outputs, so detection by equal-output counts alone is incomplete. [Inference: detection rates vary by protocol and should be validated against known examples.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 410" width="860" height="410" font-family="Arial, sans-serif" font-size="13">
<title>UTXO Clustering and Peeling Chain (svg_diagram)</title>
<rect x="0" y="0" width="860" height="410" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">UTXO Clustering and Peeling Chain (svg_diagram)</text>
<rect x="10" y="50" width="150" height="230" rx="10" fill="#f5f9ff" stroke="#1a4fa0" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="85" y="70" text-anchor="middle" font-size="11" fill="#111111">Cluster 1 (common input)</text>
<rect x="25" y="85" width="120" height="40" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.2" />
<text x="85" y="109" text-anchor="middle" fill="#111111">Input addr A1</text>
<rect x="25" y="145" width="120" height="40" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.2" />
<text x="85" y="169" text-anchor="middle" fill="#111111">Input addr A2</text>
<rect x="25" y="205" width="120" height="40" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.2" />
<text x="85" y="229" text-anchor="middle" fill="#111111">Input addr A3</text>
<line x1="145" y1="105" x2="228" y2="150" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="145" y1="165" x2="228" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="145" y1="225" x2="228" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="230" y="125" width="90" height="80" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="275" y="158" text-anchor="middle" fill="#111111" font-weight="bold">Tx 1</text>
<text x="275" y="176" text-anchor="middle" fill="#111111" font-size="11">3 inputs,</text>
<text x="275" y="191" text-anchor="middle" fill="#111111" font-size="11">2 outputs</text>
<rect x="380" y="75" width="140" height="44" rx="6" fill="#e6f4ea" stroke="#1e7e34" stroke-width="1.2" />
<text x="450" y="95" text-anchor="middle" fill="#111111">Output P</text>
<text x="450" y="111" text-anchor="middle" fill="#111111" font-size="11">payment</text>
<rect x="380" y="205" width="140" height="44" rx="6" fill="#fde8e8" stroke="#b00020" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="450" y="225" text-anchor="middle" fill="#111111">Output C</text>
<text x="450" y="241" text-anchor="middle" fill="#111111" font-size="11">likely change (inferred)</text>
<line x1="320" y1="150" x2="378" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="320" y1="180" x2="378" y2="225" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="690" y="75" width="150" height="44" rx="6" fill="#f3e8ff" stroke="#6a1b9a" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="765" y="95" text-anchor="middle" fill="#111111">Exchange X deposit</text>
<text x="765" y="111" text-anchor="middle" fill="#111111" font-size="11">label (inferred)</text>
<line x1="520" y1="97" x2="688" y2="97" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="580" y="90" fill="#111111" font-size="11">pays</text>
<rect x="570" y="205" width="70" height="44" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="605" y="232" text-anchor="middle" fill="#111111" font-weight="bold">Tx 2</text>
<line x1="520" y1="227" x2="568" y2="227" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="690" y="170" width="150" height="44" rx="6" fill="#f3e8ff" stroke="#6a1b9a" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="765" y="190" text-anchor="middle" fill="#111111">Exchange Y deposit</text>
<text x="765" y="206" text-anchor="middle" fill="#111111" font-size="11">label (inferred)</text>
<line x1="640" y1="215" x2="688" y2="195" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="690" y="255" width="150" height="44" rx="6" fill="#fde8e8" stroke="#b00020" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="765" y="275" text-anchor="middle" fill="#111111">Output C2</text>
<text x="765" y="291" text-anchor="middle" fill="#111111" font-size="11">change (inferred)</text>
<line x1="640" y1="240" x2="688" y2="272" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="765" y1="299" x2="765" y2="328" stroke="#333333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="765" y="345" text-anchor="middle" fill="#111111" font-size="11">next hop (peeling chain)</text>
<path d="M 380,240 C 320,340 150,340 85,282" fill="none" stroke="#b00020" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr2)" />
<text x="234" y="358" text-anchor="middle" fill="#b00020" font-size="11">change heuristic: attach C to Cluster 1 (inferred)</text>
<text x="20" y="385" fill="#111111" font-size="12">Solid arrows: observed value flow. Dashed outlines and arrows: inferred grouping, change, or label.</text>
<text x="20" y="402" fill="#111111" font-size="11">CIOH merges A1, A2, A3 because Tx 1 spent them together. Each inference needs its own evidence and error rate.</text>
</svg>

```mermaid
flowchart TD
    A["Transaction with 2 or more inputs"] --> B{"CoinJoin, PayJoin or collaborative pattern?"}
    B -- "Yes" --> B1["Skip merge and record as collaborative transaction"]
    B -- "No" --> C{"Suspected dust inputs from unknown sender?"}
    C -- "Yes" --> C1["Exclude dust inputs, then merge remaining inputs"]
    C -- "No" --> D["Merge all input addresses and store txid and rule"]
    C1 --> E["Run change heuristics on outputs"]
    D --> E
    E --> F{"Single output with score margin above threshold?"}
    F -- "Yes" --> G["Attach change address with probability and rule list"]
    F -- "No" --> H["Leave outputs unlinked"]
```

#### Change Identification

When a wallet pays an amount smaller than the value of the chosen inputs, it creates a change output back to the sender. If the change output can be identified, the receiving address joins the sender's cluster, and the chain of ownership can be followed across the transaction. Individual signals:

| Signal | Reasoning | Weakness |
| --- | --- | --- |
| **Fresh address** | The change address has no prior history, while the payment goes to an address that has history | Payees may also provide fresh addresses (modern merchants and exchanges often do) |
| **Script-type match** | The change output has the same address or script type as the inputs, and the payment has a different type | Many payees now use the same type as senders |
| **Non-round value** | Payment amounts are often round (in BTC or in fiat), change is arbitrary | Fiat-denominated payments can be non-round in BTC, and round-value change can occur |
| **Output smaller than all inputs** | A wallet that avoids unnecessary inputs would not include an input larger than the whole payment | Depends on the wallet's coin-selection algorithm |
| **Address reuse (same address on input and output)** | Self-change to the sending address | Rare in modern wallets but definitive when present |
| **Output position** | Older wallets placed change last, and some use deterministic ordering (BIP-69 lexicographic sorting) | Modern wallets randomize position |
| **Later co-spending** | The candidate output is later spent together with known cluster inputs | Can be coincidental or a result of collaborative spends |

A practical approach scores each candidate output and requires a margin before inferring change. Signals can be combined as a weighted sum:

$$\text{score}(o) = \sum_{k} w_k \, f_k(o)$$

where $f_k(o)$ indicates whether signal $k$ holds for output $o$ and $w_k$ is a weight, ideally calibrated on transactions with known ground truth. Weights are a modeling choice. A change inference should be made only if the top-scoring candidate exceeds the next by a threshold. Otherwise outputs remain unlinked.

#### Wallet Fingerprinting

Software leaves detectable regularities in transactions, which help decide whether a candidate change output matches the apparent wallet:

- Transaction `version`, `nLockTime` (some wallets set it to the current block height as an anti-fee-sniping measure), and `nSequence` values (including signaling for replace-by-fee).
- Input and output ordering (BIP-69 sorting or randomized).
- Signature length patterns (for example, "low-R" signature grinding, which varies by software version).
- Fee rate precision and rounding.
- Supported and default address types.

[Inference: fingerprints support wallet identification but are weak evidence of identity because many users share the same software.]

#### Additional UTXO Heuristics

| Heuristic | Description | Notes |
| --- | --- | --- |
| **Peeling chain** | A large balance is repeatedly split into a small payment and a large change output that is spent in the next transaction of the same shape | Strongly indicates a single owner draining a balance. Can also be benign batching or payroll-like behavior |
| **Consolidation** | Many small outputs merged into one | Common for wallets and services, and reveals the controlled set |
| **Sweeping** (service pattern) | Customer deposit addresses are swept into a hot wallet shortly after receipt | Identifies service wallets, and helps recognize exchange deposit addresses |
| **Mining pool payouts** | Coinbase transactions and payout batches | Identifies pools through coinbase tags and payout cadence |
| **Address reuse** | Repeated use of one address links all its transactions | Basic, definitive linkage |
| **Extended public key (xpub) exposure** | An xpub reveals all derived receiving addresses for an account | Leaks via portfolio or tax apps and cloud backups. An investigator who obtains one can enumerate and verify the whole address set |
| **Co-spending history** | Outputs spent together at any time link their owners | The same CIOH caveats apply |
| **Taproot considerations** | Key-path spends look alike regardless of underlying policy, so script structure is revealed only when script-path spends occur | Reduces some fingerprinting |

#### Cluster Collapse and Error Propagation

Union-find is transitive: one wrong merge joins entire clusters. If a cluster of size $a$ is falsely merged with a cluster of size $b$, the number of false address pairs created is:

$$\text{false pairs} = a \times b$$

For example, merging a 50-address cluster with a 5,000-address cluster creates 250,000 false pairs. If the false merge is a CoinJoin involving 100 independent participants, 100 unrelated entities are fused, and further collaborative transactions can cascade into a **giant component** that contains much of the chain's active addresses and is analytically useless.

Mitigations:

- Exclude suspected CoinJoin, PayJoin, and mixer transactions before merging.
- Maintain a **stop-list** of hub entities (exchanges, mixers, bridges, payment processors) that should not act as merge bridges.
- Store the transaction ID and rule behind each union, so a single bad edge can be removed and the clustering recomputed.
- Monitor cluster-size distributions and review any cluster that grows abnormally.
- Maintain separate tiers: high-confidence clusters (for example, address reuse and multi-input) versus lower-confidence extensions (change heuristics, timing).

**Example** (Python, union-find with evidence tracking and a configurable CoinJoin screen; the transaction schema is simplified and thresholds are illustrative):

```python
from collections import Counter, defaultdict

class DisjointSet:
    def __init__(self):
        self.parent, self.size = {}, {}
        self.evidence = defaultdict(list)          # root -> [(txid, rule), ...]

    def find(self, x):
        if x not in self.parent:
            self.parent[x], self.size[x] = x, 1
        root = x
        while self.parent[root] != root:
            root = self.parent[root]
        while self.parent[x] != root:              # path compression
            self.parent[x], x = root, self.parent[x]
        return root

    def union(self, a, b, txid, rule):
        ra, rb = self.find(a), self.find(b)
        if ra == rb:
            return False
        if self.size[ra] < self.size[rb]:
            ra, rb = rb, ra
        self.parent[rb] = ra
        self.size[ra] += self.size[rb]
        self.evidence[ra].extend(self.evidence.pop(rb, []))
        self.evidence[ra].append((txid, rule))     # keep the reason for every merge
        return True

def looks_collaborative(tx, min_equal_outputs=3, min_input_addrs=3):
    """Screen for CoinJoin-like structure. Not exhaustive: protocols without
    equal-value outputs will evade this test."""
    in_addrs = {i["address"] for i in tx["inputs"] if i.get("address")}
    if len(in_addrs) < min_input_addrs:
        return False
    counts = Counter(o["value"] for o in tx["outputs"])
    return max(counts.values()) >= min_equal_outputs

def cluster_by_common_input(transactions, hubs=frozenset()):
    ds = DisjointSet()
    skipped = []
    for tx in transactions:
        addrs = [i["address"] for i in tx["inputs"]
                 if i.get("address") and i["address"] not in hubs]
        if len(addrs) < 2:
            continue
        if looks_collaborative(tx):
            skipped.append(tx["txid"])             # record, do not merge
            continue
        for a in addrs[1:]:
            ds.union(addrs[0], a, tx["txid"], "CIOH")
    clusters = defaultdict(set)
    for a in list(ds.parent):
        clusters[ds.find(a)].add(a)
    return clusters, ds, skipped
```

**Example** (Python, scoring change-output candidates; weights are illustrative and should be calibrated on ground-truth data):

```python
def score_change_candidates(tx, seen_addresses, round_unit=100_000):
    """
    tx: {'inputs':  [{'address','value','type'}, ...],
         'outputs': [{'address','value','type'}, ...]}   values in satoshis
    seen_addresses: set of addresses with any earlier on-chain history
    Returns (best_address_or_None, scores_dict).
    """
    in_types = {i["type"] for i in tx["inputs"]}
    in_addrs = {i["address"] for i in tx["inputs"]}
    min_in = min(i["value"] for i in tx["inputs"])
    scores = {}
    for o in tx["outputs"]:
        s = 0
        if o["address"] in in_addrs:                       s += 5   # self-change by address reuse
        if len(in_types) == 1 and o["type"] in in_types:   s += 1   # same script type as inputs
        if o["address"] not in seen_addresses:             s += 2   # fresh address
        if len(tx["inputs"]) > 1 and o["value"] < min_in:  s += 1   # smaller than every input
        if o["value"] % round_unit != 0:                   s += 1   # non-round amount
        scores[o["address"]] = s
    ranked = sorted(scores.items(), key=lambda kv: kv[1], reverse=True)
    if len(ranked) >= 2 and ranked[0][1] - ranked[1][1] < 2:
        return None, scores                                # no clear margin: do not infer
    return ranked[0][0], scores
```

**Output** (illustrative): `(None, {...})` when two outputs score within the margin, or `("bc1q…change", {...})` when a single candidate stands out. A `None` result is a legitimate analytical outcome and should not be forced.

### Clustering on Account-Based Chains

Account-model chains lack the multi-input structure that makes CIOH possible, because every transaction has a single sender. Clustering therefore relies on **behavioral and structural links**, which are generally weaker than CIOH and need more corroboration.

| Heuristic | Logic | Failure Modes |
| --- | --- | --- |
| **First funder (gas funding)** | A new address needs native coin to pay fees, and the address that first funds many related addresses is likely their operator | Exchange withdrawals, faucets, bridges, and paymasters fund unrelated users |
| **Per-user deposit address reuse** | Several addresses that send to the same unique exchange deposit address belong to the same exchange customer | Does not apply to shared addresses (memo or tag systems) or to deposit contracts that serve many users |
| **Sweep convergence** | Many addresses forward funds to one collector shortly after receipt | Legitimate payment processors and aggregators |
| **Funding fan-out** | One address funds many new addresses with similar amounts in a short window | Airdrop distributors, payroll, and faucets |
| **Self-authorization (approvals)** | An address that approves another externally owned address to spend its tokens likely controls it | Delegation to third parties, OTC arrangements |
| **Airdrop multi-participation** | Addresses that each claim the same airdrop and then funnel the proceeds to a common destination are likely one actor (Sybil behavior) | Coincidental funneling into an exchange or DEX |
| **Shared operational fingerprint** | Same contract-call sequences, gas settings, timing, or bot infrastructure | Widely used public bots and scripts |
| **Contract deployment lineage** | A common deployer, or predictable `CREATE2` salts and factory patterns | Shared deployer services and public factories |
| **Same address across chains** | An externally owned account (EOA) address is derived from the key, so the same address on another EVM chain implies the same key | Contract wallets can differ across chains. Addresses can be pre-computed or squatted by deployed contracts on other chains |
| **Signed messages, ENS names, public disclosures** | Strong direct evidence of control | ENS names can be transferred or sold. A signature proves control only at the time and for the challenge presented |
| **TRON account activation** | An account is created through a transfer or activation by an existing account, creating a creator link | Exchanges and services activate accounts for customers |
| **Solana owner and fee payer** | Token accounts name an owner wallet, and one wallet may pay fees for many | Relayers and sponsored transactions |

**Hubs that must not be treated as clustering bridges:** exchange hot wallets, DEX routers and pool contracts, bridges, mixers and privacy pools, faucets, payment processors, airdrop distributors, ERC-4337 bundlers and paymasters, and Safe or other smart-contract wallet infrastructure. In particular, under ERC-4337 account abstraction the on-chain sender of an operation is the bundler, so the bundler cannot be used to cluster the users it serves.

**Address poisoning** (dust or zero-value transfers from look-alike addresses) creates apparent links that are not evidence of common control. These transfers are initiated by the attacker. The victim's address is only the target.

**Example** (SQL for Google BigQuery's public Ethereum dataset, finding addresses funded first by a common source; the table and column names are those of the public dataset, but confirm them against the current schema, and restrict by candidate list or time range to control cost):

```sql
-- @candidates : ARRAY<STRING> of lowercase addresses under investigation
-- @hubs       : ARRAY<STRING> of known hub addresses to exclude (exchanges, faucets, bridges)
WITH first_in AS (
  SELECT
    to_address AS address,
    ARRAY_AGG(STRUCT(from_address, value, block_timestamp, `hash`)
              ORDER BY block_number, transaction_index LIMIT 1)[OFFSET(0)] AS f
  FROM `bigquery-public-data.crypto_ethereum.transactions`
  WHERE to_address IN UNNEST(@candidates)
    AND value > 0
    AND receipt_status = 1
  GROUP BY to_address
)
SELECT
  f.from_address                      AS first_funder,
  COUNT(*)                            AS n_funded,
  ARRAY_AGG(address LIMIT 50)         AS sample_addresses,
  MIN(f.block_timestamp)              AS earliest,
  MAX(f.block_timestamp)              AS latest
FROM first_in
WHERE f.from_address NOT IN UNNEST(@hubs)
GROUP BY first_funder
HAVING n_funded >= 2
ORDER BY n_funded DESC;
```

This query sees only top-level transactions. Funding performed by a contract appears in the `traces` table, so a complete funding analysis must include internal transfers. The result is a set of leads. Each group should be corroborated with timing, amounts, shared counterparties, or approvals before being treated as a cluster.

### Entity Attribution and Labeling

Clusters become useful for investigations when they are linked to identifiable entities. Label sources, from strongest to weakest:

| Source | Example | Reliability |
| --- | --- | --- |
| **Records obtained through legal process** | Exchange KYC and deposit-address records | Highest, for the specific facts the records show |
| **Cryptographic proof** | Challenge-signed message from the address | High for control at signing time |
| **Self-disclosure or official publication** | Company-published wallets, court filings, seizure notices, sanctions lists | High, subject to date and provenance |
| **Direct interaction ("active probing")** | Depositing to or withdrawing from a service and observing the addresses it uses | Moderate to high for the service, and doesn't identify its customers |
| **Behavioral inference** | Sweep patterns, known multi-input and change behavior | Moderate, and should be corroborated |
| **OSINT** | Forum posts, social media, code repositories, ENS | Variable, and may be stale or spoofed |
| **Vendor or crowd-sourced labels** | Analytics platforms and explorer tags | Leads, since methodology is often opaque |

**Entity categories** commonly used: exchange (and hot, deposit, or cold sub-roles), custodian, mixer or privacy protocol, DeFi protocol, bridge, payment processor, mining pool, gambling, darknet market, ransomware, scam or fraud, sanctioned entity, and unidentified private wallet.

A labeling record should include the cluster or address, category, named entity, source, date obtained, method, and a confidence tier. Labels **decay** because services rotate wallets, addresses change hands, and clusters evolve, so labels should be tested against the transaction dates relevant to the investigation.

| Confidence Tier | Meaning | Minimum Evidence |
| --- | --- | --- |
| Confirmed | Established as a fact | Primary record or cryptographic proof |
| High | Strongly supported | At least two independent corroborating lines of evidence |
| Moderate | Reasonably supported | One heuristic plus one independent indicator |
| Low (lead) | Hypothesis only | Single heuristic or unverified third-party label |

### Graph Analysis Techniques

#### Path and Flow Tracing

**Forward tracing** follows funds from a source to destinations, and **backward tracing** follows funds from a destination to their sources. Both use breadth-first or depth-first traversal with practical limits:

- **Hop limit** to keep the search tractable, because exposure grows combinatorially.
- **Value threshold** to ignore dust and trivial flows.
- **Time window** consistent with plausible behavior.
- **Hub handling:** when a path reaches an exchange, mixer, or bridge, tracing generally stops (or switches method) because the next hop is hidden inside the service's internal ledger.

**Example** (Cypher for a Neo4j graph with `Address` nodes and `SENT` edges, listing paths from a seed to high-risk entities; the property names are an assumed schema, and variable-length patterns on dense graphs can be expensive, so keep the hop bound low and add filters):

```cypher
MATCH p = (s:Address {id: $start})-[:SENT*1..4]->(t:Address)
WHERE ALL(r IN relationships(p) WHERE r.value_usd >= $min_usd)
  AND t.entity_category IN ['exchange', 'mixer', 'sanctioned']
RETURN p,
       reduce(m = 1e18, r IN relationships(p) |
              CASE WHEN r.value_usd < m THEN r.value_usd ELSE m END) AS bottleneck_usd,
       length(p) AS hops
ORDER BY bottleneck_usd DESC
LIMIT 25;
```

The bottleneck value (the smallest edge on the path) is an upper bound on how much could have flowed along the whole path.

#### Taint and Tracing Rules

When a balance mixes tainted funds (for example, fraud proceeds) with other funds, a **tracing rule** determines how much of each outgoing amount is considered tainted. The rule is a modeling or legal convention. The ledger itself does not record which units moved.

| Rule | Description | Typical Use |
| --- | --- | --- |
| **Poison** | Any output of a transaction with any tainted input is entirely tainted | Conservative screening, but it overstates |
| **Haircut (pro-rata)** | Every output receives the same tainted fraction as the inputs | Quantification, UTXO and account pools |
| **FIFO** | The earliest funds in are the first out (this is the rule from *Clayton's Case*, England, 1816) | Account reconciliation where the legal rule applies |
| **LIFO** | The latest funds in are the first out | Alternative sensitivity test |
| **Lowest intermediate balance rule (LIBR)** | The owner is assumed to spend own funds first, so tainted funds leave only when the balance falls below the tainted amount (the principle associated with *Re Hallett's Estate*, England, 1880) | Tracing misappropriated trust or fraud funds in common-law jurisdictions |
| **TIHO / highest-in-highest-out** | Highest-value inputs are matched with highest-value outputs | Alternative allocation in UTXO transactions |

Which rule a court or regulator accepts depends on jurisdiction and facts. Report the chosen rule, the reasons, and results under alternatives. [Judgment-dependent; consult counsel.]

For a UTXO transaction with inputs $(v_i, \tau_i)$, where $\tau_i \in [0,1]$ is the tainted fraction of input $i$, the **haircut** output taint fraction is:

$$\tau_{out} = \frac{\sum_i \tau_i \, v_i}{\sum_i v_i}$$

and every output $j$ (and the fee) receives tainted value $\tau_{out} \cdot u_j$.

For an account holding balance $B$ of which $T$ is tainted, an outflow $w$ yields, under **LIBR**:

$$T' = \min(T,\; B - w)$$

so the tainted outflow is $T - T' = \max(0,\; w - (B - T))$. Under **pro-rata** the tainted outflow is $w \cdot T/B$.

**Example** (account holds 100 clean units, then receives 50 tainted units, then withdraws 120):

| Rule | Tainted portion of the 120 withdrawn | Tainted amount left in account (of 30) |
| --- | --- | --- |
| Poison | 120 (everything touched by a tainted balance) | 30 |
| Pro-rata (haircut) | $120 \times 50/150 = 40$ | 10 |
| FIFO (clean arrived first) | 20 | 30 − 20 = 10 |
| LIBR | $\max(0, 120 - 100) = 20$ | $\min(50, 30) = 30$ |

Here FIFO and LIBR differ in how much remains tainted in the account, and pro-rata produces a distinct result again. Each is defensible under its own premise, so the choice must be disclosed.

**Example** (Python haircut for a UTXO transaction, with integer satoshis to avoid floating-point drift in value inputs):

```python
def haircut(inputs, outputs):
    """
    inputs : list of (value_sats, taint_fraction)
    outputs: list of value_sats (fee is the remainder)
    Returns (list of (value, tainted_value) per output, tainted_fee)
    """
    total_in = sum(v for v, _ in inputs)
    tainted_in = sum(v * t for v, t in inputs)
    frac = tainted_in / total_in
    fee = total_in - sum(outputs)
    assert fee >= 0, "outputs exceed inputs"
    return [(u, u * frac) for u in outputs], fee * frac

# 6 BTC fully tainted + 4 BTC clean -> 7 BTC payment + 2.9 BTC change + 0.1 BTC fee
outs, fee_t = haircut([(600_000_000, 1.0), (400_000_000, 0.0)],
                      [700_000_000, 290_000_000])
print([(u, round(t)) for u, t in outs], round(fee_t))
```

**Output**:

```text
[(700000000, 420000000), (290000000, 174000000)] 6000000
```

That is 4.2 BTC and 1.74 BTC of tainted value in the outputs, and 0.06 BTC in the fee, which sums to the original 6 BTC of tainted input.

#### Exposure Analysis

**Exposure** measures how much of an address's funds relate to a risky source, either **directly** (a counterparty one hop away) or **indirectly** (through intermediaries). A simple decay model weights each risky source share $s_p$ by the number of hops $h_p$ on its path:

$$\text{Risk} = \min\Big(1,\ \sum_{p} s_p \, \delta^{\,h_p - 1}\Big), \qquad 0 < \delta \le 1$$

The decay $\delta$ and any thresholds are policy choices and should be calibrated and documented. Exposure scoring is used for screening, and is not on its own proof of wrongdoing, because honest recipients can have indirect exposure through no fault of their own.

#### Centrality and Community Structure

| Measure | Definition | Use |
| --- | --- | --- |
| In-degree and out-degree | Counts of incoming and outgoing edges | Detect collectors (high in-degree) and distributors (high out-degree) |
| Weighted degree | Sum of edge values | Prioritize large counterparties |
| PageRank | $PR(v)=\frac{1-d}{N}+d\sum_{u \in B_v}\frac{PR(u)}{L(u)}$ where $B_v$ are nodes linking to $v$ and $L(u)$ is $u$'s out-degree | Identify influential sinks and hubs |
| Betweenness | $C_B(v)=\sum_{s \ne v \ne t}\frac{\sigma_{st}(v)}{\sigma_{st}}$, the fraction of shortest paths through $v$ | Find intermediaries and chokepoints |
| Modularity (Louvain and similar) | $Q=\frac{1}{2m}\sum_{ij}\Big[A_{ij}-\frac{k_i k_j}{2m}\Big]\delta(c_i,c_j)$ | Partition the graph into densely connected communities |
| Connected components | Maximal sets of mutually reachable nodes | Separate unrelated activity, and expose giant components caused by clustering errors |

**Example** (Python with `networkx`; function availability depends on the library version, and betweenness on large graphs should be sampled):

```python
import networkx as nx

def analyze(G, top=10, seed=7):
    pr = nx.pagerank(G, weight="value_usd")
    btw = nx.betweenness_centrality(G, k=min(500, len(G)), seed=seed)  # sampled
    comms = nx.community.louvain_communities(G.to_undirected(), weight="value_usd", seed=seed)
    rank = lambda d: sorted(d.items(), key=lambda kv: kv[1], reverse=True)[:top]
    return {
        "top_pagerank": rank(pr),
        "top_betweenness": rank(btw),
        "n_communities": len(comms),
        "largest_community": max(len(c) for c in comms),
        "weak_components": nx.number_weakly_connected_components(G),
    }
```

Central nodes in a fraud network are often collection addresses, laundering intermediaries, or cash-out points. A node can also be central simply because it is a legitimate service, so labels should be applied before interpreting centrality.

#### Structural Motifs

| Motif | Description | Typical Interpretation |
| --- | --- | --- |
| **Fan-in (scatter-gather, gather phase)** | Many sources funnel into one address | Collection address, mixing entry, or an exchange deposit |
| **Fan-out** | One address distributes to many | Layering, distribution, payroll, or airdrop |
| **Peeling chain** | Repeated small payment plus large change, forming a long path | Draining a balance in small amounts, often toward cash-out |
| **Cycle (round-tripping)** | Funds return to or near the origin through intermediaries | Wash trading, circular transactions, or obscuring origin |
| **Layered bipartite flow** | Several parallel paths that split and rejoin | Layering to dilute traceability |
| **Dormancy then burst** | Long inactivity followed by sudden movement | Aged proceeds, or key recovery or compromise events |
| **Ponzi pattern** | Many small inflows from distinct addresses, outflows to earlier investors and to operator wallets | Payouts funded by new deposits rather than returns |

#### Temporal and Amount Correlation

- **Time-of-day histograms** of an entity's transaction timestamps can suggest activity patterns and a plausible time zone (for example, a recurring multi-hour overnight gap). Block timestamps are the time of inclusion, not user action, and automated systems produce flat patterns. [Inference: weak evidence by itself.]
- **Matching deposits to withdrawals** across an obfuscation boundary uses an amount tolerance and a time window. For a service charging fee $\phi$, a deposit $a_{in}$ plausibly matches a withdrawal $a_{out}$ when $a_{out} \approx a_{in}(1-\phi)$ within a tolerance and with $t_{out} \ge t_{in}$ inside the service's typical latency. Common round amounts produce many coincidental matches, so rare amounts and distinctive timing are more informative.
- **Burst analysis** identifies coordinated activity, such as many addresses acting within seconds of one another.

#### Machine Learning and Anomaly Detection

Supervised and graph-based models (random forests on engineered features, node embeddings such as node2vec, and graph neural networks) can classify nodes or transactions as illicit or licit. A widely used public example is the Elliptic dataset, a labeled Bitcoin transaction graph of roughly 200,000 transactions. Practical cautions:

- Labels are incomplete and biased toward known, previously discovered activity.
- Models often degrade when criminal behavior shifts (concept drift) or the chain's usage patterns change.
- Scores need explanation if used as evidence, and many models cannot offer one. Use ML to prioritize leads rather than as the sole basis of an attribution.
- Evaluate on time-split data, not random splits, to avoid leakage.

#### Scale and Performance

Full chain graphs are large (the Bitcoin ledger holds on the order of a billion transactions, and EVM chains have hundreds of millions of addresses). Approaches include columnar warehouses (SQL over public blockchain datasets), purpose-built analysis engines, graph databases for local neighborhoods of seed addresses, and distributed graph frameworks for chain-wide jobs. Handle **supernodes** (exchanges and routers with millions of edges) by capping expansion, aggregating edges, or stopping traversal at labeled hubs.

### Tracing Across Obfuscation Boundaries

| Boundary | Mechanism | Analytical Approach | Limits |
| --- | --- | --- | --- |
| **Centralized exchange** | Deposits credited to an internal database, withdrawals paid from a hot wallet | Identify deposit and withdrawal addresses, then use legal process for account records | On-chain data cannot link a specific deposit to a specific withdrawal |
| **CoinJoin** | Many users combine inputs and outputs in one transaction | Sub-set-sum analysis and round-structure analysis, with post-mix behavior (consolidating mixed outputs, reuse) | Well-run rounds with many equal outputs yield low link probability, and conclusions are probabilistic |
| **Fixed-denomination mixer pools (for example, Tornado Cash on Ethereum, with ETH pools of 0.1, 1, 10 and 100)** | Deposit, wait, withdraw from a different address with a zero-knowledge proof | Published research heuristics use address reuse, unique gas prices, timing, and linked addresses | Heuristics have false positives. Legal status has been contested, and sanctions designations have changed over time [verify current status for the relevant dates] |
| **Cross-chain bridges** | Lock-and-mint or burn-and-release across chains | Match source-chain deposit events to destination-chain mint events by message ID, nonce, amount, and time | Requires decoding each protocol's events. Aggregators and relayers complicate matching |
| **DEX swaps and instant swap services** | Value converted between assets, with the pool or service as counterparty | Decode swap events and traces, then match input and output assets and amounts, following the output asset | Chain hopping multiplies the search space |
| **Lightning Network** | Payments settle off-chain between channels | Only channel opens and closes are on-chain, and gossip data reveals the public channel graph | Individual payments are not recorded on-chain |
| **Privacy-by-default chains (Monero, Zcash shielded pools)** | Ring signatures, stealth addresses, shielded pools | Research has found weaknesses under specific conditions (Möser et al. 2018 for Monero, Kappos et al. 2018 for Zcash), but general tracing is not supported | Analysis typically stops at entry and exit points. [Unverified: current heuristics may be obsolete after protocol upgrades] |
| **Layer-2 rollups and sidechains** | Assets move through bridge contracts and sequencers | Trace deposit and withdrawal transactions on the base layer, then follow within the layer using its own data | Data availability and finality differ by design |

Where a boundary cannot be crossed with evidence, the report should say where evidence stops, which alternatives remain open, and what additional sources (for example, a service's records) could close the gap.

### Evaluating Accuracy and Confidence

**Ground truth sources** for evaluating clustering: addresses voluntarily published by services, seized-wallet datasets, addresses linked through signed messages, and controlled experiments in which the analyst transacts with services and records the addresses used.

Pairwise metrics treat every pair of addresses within a cluster as a claim of common control:

$$P_{pair}=\frac{\left|\{(a,b):\ \text{same predicted cluster and same true entity}\}\right|}{\left|\{(a,b):\ \text{same predicted cluster}\}\right|}$$



$$R_{pair}=\frac{\left|\{(a,b):\ \text{same predicted cluster and same true entity}\}\right|}{\left|\{(a,b):\ \text{same true entity}\}\right|}$$

High precision is the priority in evidentiary work, because a false link may implicate an innocent party. Recall matters for completeness and recovery. Report both, and report them for each heuristic separately.

**Principles for stating confidence:**

- Express conclusions with a defined scale (Confirmed, High, Moderate, Low) and list the independent evidence behind each.
- Test conclusions against **alternative explanations** (for example, a CoinJoin or a custodian batch instead of one owner).
- Run **sensitivity analysis**: how do totals change if a questionable merge or change inference is removed, or if a different tracing rule is applied?
- **Courts and regulators** may apply reliability tests to technical methods (for example, the *Daubert* factors in U.S. federal courts: testability, peer review, known error rate, and general acceptance, or equivalent standards elsewhere). Proprietary software outputs may be challenged when the methodology is undisclosed. An expert should be able to explain each heuristic, its error rate, and how conclusions were verified independently. [Varies by jurisdiction.]

### Worked Example: Scam Proceeds Traced to Exchanges

**Scenario (hypothetical, Bitcoin).** An investment-scam website gave each of 40 victims a unique deposit address (A1 through A40). Victims paid a total of 120 BTC. An examiner starts from victim-supplied transaction hashes.

**Step 1: Observe the consolidation.** On day 22, a single transaction (Tx-C) spends 41 inputs: the 40 victim-funded outputs (A1–A40, 120 BTC) and one 10 BTC output at address A41, which was funded earlier from a source not traced to victims. Tx-C creates two outputs: 100 BTC to S2 and 29.98 BTC to S3, with a 0.02 BTC fee.

$$130 - 100 - 29.98 - 0.02 = 0$$

**Step 2: Cluster.** CIOH links A1–A41 into one cluster, which shows that the operator controls the per-victim deposit addresses. The transaction shows no equal-value output structure, and the inputs are all single-signer outputs, so a collaborative (CoinJoin) explanation is unlikely. Inference confidence: Moderate to High.

**Step 3: Identify change.** S3 is a fresh address with the same script type as the inputs and a non-round value, while S2 has prior history and receives a round 100 BTC. S3 is scored as probable change, so it is attached to the cluster as a Moderate-confidence inference.

**Step 4: Follow the peeling chain.** From S2, twenty consecutive transactions each pay 5 BTC to an external address and return the remainder to a new change address, until the 20th payment drains the last 5 BTC. (Network fees in the peel are ignored for clarity.) Fourteen payments go to addresses that sweep into the cluster labeled as Exchange X's hot wallet, and six go to addresses sweeping into Exchange Y's.

**Step 5: Quantify with the haircut rule.** Victim-traced inputs were 120 of 130 BTC, so:

$$\tau_{out} = \frac{120}{130} \approx 0.9231$$

| Item | Amount (BTC) | Poison (tainted BTC) | Haircut (tainted BTC) |
| --- | --- | --- | --- |
| Output to S2 | 100.00 | 100.0000 | 92.3077 |
| Peeled to Exchange X (14 × 5) | 70.00 | 70.0000 | 64.6154 |
| Peeled to Exchange Y (6 × 5) | 30.00 | 30.0000 | 27.6923 |
| Change to S3 (still held) | 29.98 | 29.9800 | 27.6738 |
| Fee | 0.02 | 0.0200 | 0.0185 |

Haircut check: $92.3077 + 27.6738 + 0.0185 = 120.0000$ BTC, which equals the victim-traced input. At an illustrative single price of $60,000 per BTC (a real analysis would price each transaction at its own timestamp from a documented source), tainted amounts credited to exchanges are about $3,876,923 (Exchange X) and $1,661,539 (Exchange Y), and about $1,660,431 of victim-traced value remains at S3.

**Step 6: Classify each conclusion.**

| Statement | Type | Support |
| --- | --- | --- |
| Tx-C spent A1–A41 together and created S2 and S3 | Observed fact | Ledger data |
| A1–A41 share a controller | Inference (CIOH) | Single-signer structure, no collaborative pattern |
| S3 is the operator's change | Inference (Moderate) | Fresh address, script-type match, non-round amount |
| The 20 payment addresses belong to Exchange X (14) or Y (6) | Inference (Moderate to High) | Sweeps into labeled hot wallets, pending exchange confirmation |
| Account holders behind those addresses | Unknown | Requires exchange records |

**Step 7: Act and test sensitivity.** Send preservation and disclosure requests to Exchanges X and Y for the accounts credited by the 20 deposit addresses, and seek freezing of balances. Monitor S3 for movement. Re-run the totals without A41 (if A41 turns out to be a separate party's funds, the 10 BTC input is not victim-linked in any case, which the haircut already reflects) and under pro-rata versus FIFO sensitivity. If any step used a heuristic that fails in testing, state how the amounts change.

### Investigation Workflow

```mermaid
flowchart TD
    A["Define scope: seed addresses, period, chains, objective"] --> B["Collect and preserve data: node data, exports, hashes"]
    B --> C["Normalize and decode: transactions, traces, token events"]
    C --> D["Build graph: addresses, transactions, edges with value and time"]
    D --> E["Apply clustering rules with evidence stored per merge"]
    E --> F["Apply labels with source, date and confidence"]
    F --> G["Trace and analyze: taint, exposure, motifs, timing"]
    G --> H{"What boundary is reached?"}
    H -- "Regulated service with KYC" --> I["Prepare legal process, preservation and freeze requests"]
    H -- "Mixer, bridge or privacy tool" --> J["Apply boundary analysis and document alternatives"]
    H -- "Neither" --> G
    I --> K["Quantify, price, reconcile and report with confidence and limits"]
    J --> K
```

### Tools and Data Sources

| Category | Examples | Notes |
| --- | --- | --- |
| Node software and ETL | Bitcoin Core (RPC), Ethereum clients with trace support, `bitcoin-etl` and `ethereum-etl` exporters | A self-run node gives provenance control. Archive and trace support are needed for deep EVM history |
| Open-source analysis | BlockSci (blockchain analysis platform), GraphSense, `networkx`, `igraph`, Apache Spark GraphFrames | Suited to reproducible, inspectable methods |
| Graph databases | Neo4j and similar | Best for neighborhoods around seeds, less so for whole-chain jobs |
| Warehouses | Public blockchain datasets in Google BigQuery | Efficient SQL at scale, with cost controls and schema checks |
| Block explorers | Blockstream and mempool.space (Bitcoin), the Etherscan family (EVM), Tronscan, Solscan | Useful for verification and labels. Treat labels as leads |
| Commercial investigation platforms | Chainalysis, Elliptic, TRM Labs, Crystal, Arkham | Provide attribution datasets and visual graphs. Heuristics are often proprietary, so validate key conclusions independently. Features and availability change |

### Reporting, Evidence Handling, and Admissibility

- **Reproducibility.** Record data source and version, block ranges, query text, software and library versions, parameter values (hop limits, thresholds, decay factors), label set versions, and retrieval timestamps. Hash exported datasets.
- **Finality.** Use sufficiently confirmed or finalized blocks for reporting dates. Recent blocks can be reorganized on some chains, and finality rules differ across networks.
- **Exhibits.** Provide simplified graphs (a limited number of nodes) with a legend that differentiates observed edges from inferred links and labels. Provide a flow table with transaction hashes for every edge.
- **Separation of facts, inferences, and attributions.** Present each in distinct language with confidence tiers.
- **Alternative explanations and sensitivity.** Present at least one alternative tracing rule and the effect of removing the weakest inference.
- **Independent corroboration.** Cross-check critical addresses with a second node or provider, and verify exchange labels with account records where available.
- **Legal and privacy constraints.** Evidence collection from services crosses jurisdictions, and data protection and retention rules apply. Document authority for each data request. Sanctions status of addresses must be checked as of the transaction dates, because listings change.

### Limitations

- **Pseudonymity gaps.** Addresses carry no identity, so attribution depends on off-chain data.
- **Heuristic error.** Every clustering rule has false positives and false negatives, which vary with wallet software, user behavior, and time. Behavior changes as wallets and protocols evolve, so results should be validated on current data.
- **Obfuscation.** CoinJoin, mixers, privacy chains, layer-2 systems, and off-chain exchange ledgers create gaps that cannot be closed from the public ledger alone.
- **Label quality.** Stale, wrong, or spoofed labels propagate through the graph.
- **Pooled balances.** Tracing through pooled addresses requires a convention. Outcomes differ by rule.
- **Scale and sampling.** Sampling approximations (for example, sampled betweenness) can omit relevant structure.
- **Tool variance.** Different tools can produce different clusters from the same chain. Differences should be explained rather than ignored.

**Conclusion**

Address clustering and transaction graph analysis convert raw ledger data into entity-level flows an investigator can reason about. UTXO chains offer a strong structural signal in common-input ownership, tempered by change inference and by collaborative-transaction confounders, while account-based chains depend on weaker behavioral links such as first funders, deposit-address reuse, and approvals. Meaningful conclusions come from combining explicit heuristics with recorded evidence per merge, hub exclusion, confidence-rated labels, a stated tracing rule with sensitivity analysis, and legal process to the regulated services where identity records exist. Every inference should be reversible, reproducible, and presented separately from observed facts.

**Related Topics**

- CoinJoin and mixer deanonymization research and sub-set-sum analysis
- Cross-chain bridge tracing and message-level matching
- Exchange deposit-address identification and hot-wallet profiling
- Wallet fingerprinting and extended public key (xpub) forensics
- Sybil and airdrop-farming detection on EVM chains
- Graph neural networks and explainable machine learning for illicit-activity detection
- Tracing rules in insolvency and fraud litigation (FIFO, LIBR, pro-rata)
- Crypto AML transaction monitoring, exposure scoring, and sanctions screening
- Time-series and behavioral analysis of on-chain actors
- Expert reporting, admissibility, and quality assurance for blockchain analytics
- Privacy-chain analysis (Monero, Zcash) and its limits
- Lightning Network and layer-2 forensics