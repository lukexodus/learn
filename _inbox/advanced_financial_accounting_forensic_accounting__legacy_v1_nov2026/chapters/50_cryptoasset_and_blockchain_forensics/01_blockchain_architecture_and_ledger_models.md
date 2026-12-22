## Blockchain Architecture and Ledger Models


### Overview

A **blockchain** is an append-only, hash-linked data structure replicated across many independent computers (**nodes**) that agree on its contents through a **consensus protocol**. A **distributed ledger** is the broader category: any shared record maintained by multiple parties without a single controlling database. Not every distributed ledger uses blocks or a chain.

Architecture matters to a forensic accountant because it determines:

- **What evidence exists** (transactions, state, logs, off-chain data) and how long it remains available.
- **How value is represented**, and therefore how it can be traced and attributed.
- **When a record is final** and can no longer be reorganized.
- **What is hidden** by design (privacy layers, off-chain channels, rollups).
- **Which heuristics are valid** for clustering addresses and linking activity.

**Key Points**

- Blockchains are *pseudonymous* and publicly verifiable, not anonymous. Identity attribution requires linking addresses to real-world entities with off-chain evidence.
- The two dominant ledger models, **UTXO** and **account/balance**, behave differently for tracing, commingling, and balance reconstruction.
- Consensus design determines finality and reorganization risk, which sets the point at which a transaction can be treated as settled for evidence purposes.
- Scaling layers (rollups, state channels, sidechains), privacy technologies, and bridges move activity away from the base chain and complicate tracing.
- Protocols change. Client releases and hard forks alter data formats, fees, and what nodes retain, so analysts must record the software and chain state they relied on.

---

### Foundational Building Blocks

#### Cryptographic Hash Functions

A hash function maps input of any size to a fixed-size output. Properties that blockchains rely on are **pre-image resistance** (hard to find an input for a given output), **second pre-image resistance**, **collision resistance**, and the **avalanche effect** (a one-bit input change alters roughly half the output bits).

| Chain family | Typical hash use |
| --- | --- |
| Bitcoin | SHA-256 applied twice (SHA-256d) for block headers and transaction IDs; RIPEMD-160 after SHA-256 for classic address hashes |
| Ethereum | Keccak-256 for addresses, function selectors, and trie hashing |

#### Digital Signatures and Keys

- A **private key** is a secret number. A **public key** is derived from it. The signature proves control of the private key without revealing it.
- Bitcoin and Ethereum use ECDSA over the secp256k1 curve. Bitcoin also supports Schnorr signatures (Taproot). Solana uses Ed25519.
- An **address** is a compact identifier derived from a public key (or script). Ethereum addresses are the last 20 bytes of the Keccak-256 hash of the public key. Bitcoin addresses encode a hash of the public key or script, with a format-specific prefix and checksum.
- **Hierarchical deterministic (HD) wallets** (BIP-32, BIP-39, BIP-44) derive many keys from a single seed phrase. Investigators therefore see many addresses that may be controlled by one seed.

**Key Points**

- Whoever holds the private key (or seed phrase) controls the assets. The ledger records *keys and scripts*, not identities.
- Address reuse, funding patterns, and shared signing behavior are the main sources of linkage.

#### Hash-Linked Blocks

Each block header commits to the previous block's hash, so changing any earlier block changes every later hash.

$$H_n = \text{SHA256d}(\text{header}_n), \qquad \text{header}_n \ni H_{n-1}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" role="img" aria-label="Hash-linked blocks">
<title>Hash-Linked Blocks (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Hash-Linked Blocks (svg_diagram)</text>
<rect x="20" y="50" width="200" height="140" fill="none" stroke="currentColor" stroke-width="2" />
<text x="120" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Block N-1</text>
<text x="120" y="96" text-anchor="middle" font-size="11" fill="currentColor">prev hash: H(N-2)</text>
<text x="120" y="116" text-anchor="middle" font-size="11" fill="currentColor">Merkle root of txs</text>
<text x="120" y="136" text-anchor="middle" font-size="11" fill="currentColor">timestamp, nonce</text>
<text x="120" y="164" text-anchor="middle" font-size="11" fill="currentColor">body: transactions</text>
<rect x="280" y="50" width="200" height="140" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Block N</text>
<text x="380" y="96" text-anchor="middle" font-size="11" fill="currentColor">prev hash: H(N-1)</text>
<text x="380" y="116" text-anchor="middle" font-size="11" fill="currentColor">Merkle root of txs</text>
<text x="380" y="136" text-anchor="middle" font-size="11" fill="currentColor">timestamp, nonce</text>
<text x="380" y="164" text-anchor="middle" font-size="11" fill="currentColor">body: transactions</text>
<rect x="540" y="50" width="200" height="140" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Block N+1</text>
<text x="640" y="96" text-anchor="middle" font-size="11" fill="currentColor">prev hash: H(N)</text>
<text x="640" y="116" text-anchor="middle" font-size="11" fill="currentColor">Merkle root of txs</text>
<text x="640" y="136" text-anchor="middle" font-size="11" fill="currentColor">timestamp, nonce</text>
<text x="640" y="164" text-anchor="middle" font-size="11" fill="currentColor">body: transactions</text>
<line x1="280" y1="100" x2="222" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#hl)" />
<line x1="540" y1="100" x2="482" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#hl)" />
<text x="380" y="214" text-anchor="middle" font-size="11" fill="currentColor">Altering a past block changes its hash and invalidates every later link</text>
</svg>

#### Merkle Trees

Transactions in a block are hashed in pairs, repeatedly, until a single **Merkle root** remains. The root sits in the block header, so one 32-byte value commits to every transaction. A **Merkle proof** shows that a transaction is in a block using only $\lceil \log_2 n \rceil$ sibling hashes for $n$ transactions.

#### Verifying Raw Data Locally

Forensic work should rely on data that can be re-derived, not only on screenshots from block explorers. The sketch below recomputes the hash of Bitcoin's genesis block header, checks it against the difficulty target, and verifies a Merkle inclusion proof. Behavior depends on the data supplied.

**Example**

```python
import hashlib, struct, math

def sha256d(b):
    return hashlib.sha256(hashlib.sha256(b).digest()).digest()

# Bitcoin genesis block header (80 bytes)
version, prev = 1, bytes(32)
merkle_display = "4a5e1e4baab89f3a32518a88c31bc87f618f76673e2cc77ab2127b7afdeda33b"
merkle = bytes.fromhex(merkle_display)[::-1]          # internal byte order
ts, bits, nonce = 1231006505, 0x1d00ffff, 2083236893
header = (struct.pack("<I", version) + prev + merkle +
          struct.pack("<III", ts, bits, nonce))
h = sha256d(header)[::-1].hex()                       # display byte order
print(len(header), h)

# Decode the compact "bits" field into the full target and test the hash
exp, coef = bits >> 24, bits & 0xffffff
target = coef * 2 ** (8 * (exp - 3))
print(int(h, 16) < target)

# Merkle inclusion proof for leaf index 2 of 4 leaves
leaves = [sha256d(f"tx{i}".encode()) for i in range(4)]
l1 = [sha256d(leaves[0] + leaves[1]), sha256d(leaves[2] + leaves[3])]
root = sha256d(l1[0] + l1[1])
proof = [("R", leaves[3]), ("L", l1[0])]              # siblings and their sides
node = leaves[2]
for side, sib in proof:
    node = sha256d(sib + node) if side == "L" else sha256d(node + sib)
print(node == root, math.ceil(math.log2(4)))
```

**Output**



```
80 000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f
True
True 2
```

The header is 80 bytes, the recomputed hash has the expected leading zeros, it is below the target, and the proof of two sibling hashes reconstructs the Merkle root.

---

### Layered Architecture

```mermaid
flowchart TD
    A["Application layer: wallets, dApps, exchanges, custodians"] --> B["Smart contract layer: programs and token standards"]
    B --> C["Scaling layer: rollups, state channels, sidechains"]
    C --> D["Base protocol layer: consensus, execution, state, data availability"]
    D --> E["Network layer: peer-to-peer gossip, mempool, node software"]
    E --> F["Infrastructure: internet, hardware, cloud hosting"]
    A -. "off-chain records" .-> G["Exchange KYC, custodian logs, bank statements"]
```

#### Inside a Node

| Component | Function | Forensic relevance |
| --- | --- | --- |
| Networking and gossip | Discovers peers, propagates transactions and blocks | Mempool visibility differs between nodes |
| Mempool | Holds unconfirmed transactions | Not canonical, and transactions can be replaced or dropped |
| Consensus engine | Validates blocks and chooses the canonical chain | Defines finality and reorganization risk |
| Execution engine | Runs transactions or smart contracts, updates state | Source of traces, logs, and internal calls |
| State and block storage | Stores current state and history | Determines what history a node can supply |
| RPC and API layer | Exposes data to wallets, explorers, and analysts | Quality and completeness vary by provider |

Since Ethereum's move to proof of stake, a node runs an **execution client** and a **consensus client**, which communicate through an engine interface. Evidence for a transaction may sit in either layer: the execution layer holds transactions and state, and the consensus layer holds attestations, validator data, and blob sidecars.

#### Node Types

| Node type | What it stores | Typical use |
| --- | --- | --- |
| Full node | All blocks (or recent blocks plus current state) and validates rules | Verification |
| Archive node | Full node data plus historical state at every block | Historical balance queries, tracing |
| Pruned node | Discards older block data after validation | Lower storage cost, limited history |
| Light client | Headers and proofs only | Mobile and constrained wallets |
| Validator, miner, or staking node | Participates in block production | Consensus |

An investigator who needs historical contract storage or full transaction traces typically needs an archive node or a provider that offers one.

---

### Ledger Data Models

#### Model 1: UTXO (Unspent Transaction Output)

Used by Bitcoin, Litecoin, Dogecoin, Bitcoin Cash, the transparent pool of Zcash, and (in extended form) Cardano.

**How it works.** A transaction **consumes** one or more existing unspent outputs (its inputs) and **creates** new outputs. Each output is locked by a script (for example, "payable to the holder of key X"). The sum of inputs must be at least the sum of outputs. The difference is the **fee**.

$$\text{Fee} = \sum \text{inputs} - \sum \text{outputs}$$

A wallet's "balance" is the sum of the unspent outputs that its keys can unlock. There is no stored account balance on the ledger.

**Bitcoin address and script types**

| Type | Typical prefix | Notes |
| --- | --- | --- |
| P2PKH | 1... | Legacy pay-to-public-key-hash |
| P2SH | 3... | Pay-to-script-hash (multisig, wrapped SegWit) |
| P2WPKH / P2WSH | bc1q... | Native SegWit (Bech32) |
| P2TR | bc1p... | Taproot (Bech32m), Schnorr signatures |

Segregated Witness (SegWit) separates signature data from the transaction body, which creates a distinction between the transaction ID (txid) and the witness transaction ID (wtxid).

**Example (UTXO transaction)**

| Item | Amount |
| --- | --- |
| Input 1 | 0.80000000 BTC |
| Input 2 | 0.50000000 BTC |
| **Total inputs** | **1.30000000 BTC** |
| Output A (payee) | 1.00000000 BTC |
| Output B (change) | 0.29995000 BTC |
| **Total outputs** | **1.29995000 BTC** |
| **Fee** | **0.00005000 BTC (5,000 satoshis)** |

If the transaction is 250 virtual bytes (vB), the fee rate is $5{,}000 / 250 = 20$ satoshis per vB.

**Forensic implications**

- **Common-input-ownership heuristic**: inputs spent together in one transaction are often controlled by the same party. This breaks down for CoinJoin and other collaborative transactions, so it yields a *probable* link, not proof.
- **Change detection**: the change output usually returns to the sender. Clues include non-round amounts, address-type consistency with the inputs, and whether an output is later spent with the inputs' wallet pattern. These are heuristics.
- **Provenance**: every output descends from a specific prior output, so lineage can be followed precisely (subject to mixing).
- **Dust and consolidation**: many small outputs combined into one transaction reveal wallet structure.

#### Model 2: Account/Balance

Used by Ethereum and EVM-compatible chains (BNB Chain, Polygon, Arbitrum, Base), Tron, the XRP Ledger, Stellar, and Cosmos-based chains.

**How it works.** The ledger maintains a **global state**: a mapping from each address to its account data. On Ethereum, an account has a **nonce** (transaction counter), a **balance**, and, for contracts, **code** and **storage**. A transaction changes balances and contract storage. The nonce prevents replay and sets the order of an account's transactions.

| Account type | Controlled by | Can initiate transactions? |
| --- | --- | --- |
| Externally owned account (EOA) | A private key | Yes |
| Contract account | Its code | No (only in response to a call) |

Ethereum transactions also come in several types, including legacy, access-list, fee-market (EIP-1559), blob-carrying (EIP-4844), and set-code (EIP-7702) transactions. Since the Pectra upgrade in May 2025, an EOA can delegate to contract code, which blurs the line between EOAs and smart accounts.

**Forensic implications**

- **No change addresses**: funds are not split into separate lots on the ledger, so **commingling** is built in. The same address can hold funds from many sources.
- **Internal transactions**: contract-to-contract calls and value transfers made inside a transaction do not appear as separate on-chain transactions. They appear in **execution traces**. Analysts who rely only on the transaction list miss them.
- **Token transfers are contract events**: ERC-20 transfers appear as **logs** emitted by the token contract, and balances sit in the token contract's storage. The base-asset transaction list alone does not show them.
- **Approvals**: a user can authorize a contract to move tokens on their behalf (an allowance), so the party that moves funds is not necessarily the owner.
- **Address clustering** relies on different signals: shared funding sources, deposit-address and sweep patterns, gas funding, contract interactions, and timing.

#### Model 3: Object and Account-with-Programs Models

- **Solana** uses accounts that hold data and lamports, and *stateless programs* that operate on those accounts. A transaction contains one or more **instructions**. Token balances live in separate **token accounts** associated with a wallet, so an analyst must map token accounts to their owner wallets. Addresses of **program-derived accounts** have no private key and are controlled by programs.
- **Sui and Aptos** (Move language) use typed **objects** with ownership and resource semantics.
- **Cardano's extended UTXO (eUTXO)** attaches data (datums) and scripts to UTXOs, combining UTXO tracing with contract logic.
- **Cosmos chains** use an account model with inter-blockchain communication (IBC) for cross-chain transfers.

#### Model 4: DAG and Other Structures

Some ledgers do not form a single chain. **Hedera Hashgraph** uses a directed acyclic graph of events with a governing council. **IOTA** moved from its Tangle design to a different architecture. The key point for investigators is that terminology (block, confirmation, finality) and available tooling differ by platform.

#### Model 5: Permissioned and Enterprise Ledgers

| Platform | Key design features |
| --- | --- |
| Hyperledger Fabric | Execute-order-validate flow; endorsement policies; **channels** that limit data visibility; world state plus ledger |
| R3 Corda | State objects shared only between involved parties; **notaries** prevent double spends; no global broadcast |
| Hyperledger Besu and Quorum | Ethereum-based permissioned networks with private transactions |

Evidence in permissioned systems depends on access: investigators typically need operator cooperation, node access, and an understanding of who held administrative keys.

#### UTXO versus Account Model

| Dimension | UTXO | Account/balance |
| --- | --- | --- |
| State | Set of unspent outputs | Mapping of address to balance and storage |
| Balance | Derived by summing outputs | Stored directly |
| Replay protection | Each output can be spent once | Nonce per account |
| Parallelism | Easier (independent outputs) | Harder (shared state) |
| Smart contract richness | Limited (Bitcoin Script) or extended (eUTXO) | Rich (EVM, other VMs) |
| Provenance tracing | Precise lineage per output | Requires a tracing *convention* because funds commingle |
| Privacy | Clustering via co-spends and change | Clustering via funding, sweeps, and interactions |
| Typical chains | Bitcoin, Litecoin, Cardano | Ethereum, Tron, Solana (accounts), XRP Ledger |

#### Tracing Conventions and the Ledger Model

In a UTXO ledger, lineage is direct. In an account ledger, once tainted and clean funds are in one address, the ledger does not say which funds left. Analysts use **allocation conventions**. Their legal acceptability varies by jurisdiction and court, so the choice is a matter for counsel and should be stated explicitly in any report.

| Convention | Logic |
| --- | --- |
| FIFO | Earliest funds in are treated as the first funds out |
| LIFO | Latest funds in are treated as the first funds out |
| Haircut (pro rata) | Each outflow is proportionally allocated across all inflows |
| Poison (taint) | Any outflow from a wallet holding tainted funds is wholly tainted |
| Lowest intermediate balance rule (LIBR) | Tainted funds remain traceable up to the lowest balance the account reaches after the deposit |

**Example**

A wallet receives 10 ETH of illicit funds and then 20 ETH of clean funds, and later sends 15 ETH out.

```python
def allocate(lots, out_amt, method):
    alloc = {}
    if method in ("FIFO", "LIFO"):
        order = lots if method == "FIFO" else list(reversed(lots))
        remaining = out_amt
        for lbl, amt in order:
            take = min(amt, remaining)
            if take > 0:
                alloc[lbl] = alloc.get(lbl, 0) + take
                remaining -= take
    elif method == "HAIRCUT":
        total = sum(a for _, a in lots)
        for lbl, amt in lots:
            alloc[lbl] = out_amt * amt / total
    elif method == "POISON":
        alloc = ({"illicit": out_amt}
                 if any(l == "illicit" for l, _ in lots) else {"clean": out_amt})
    return alloc

def libr_claim(events):
    balance, claim, low = 0, 0, None
    for kind, lbl, amt in events:
        if kind == "in":
            balance += amt
            if lbl == "illicit":
                claim += amt
                low = balance if low is None else min(low, balance)
        else:
            balance -= amt
            if low is not None:
                low = min(low, balance)
    return min(claim, low if low is not None else 0)

lots = [("illicit", 10), ("clean", 20)]
for m in ("FIFO", "LIFO", "HAIRCUT", "POISON"):
    print(m, allocate(lots, 15, m))
print("LIBR", libr_claim([("in", "illicit", 10), ("in", "clean", 20), ("out", None, 15)]))
```

**Output**



```
FIFO {'illicit': 10, 'clean': 5}
LIFO {'clean': 15}
HAIRCUT {'illicit': 5.0, 'clean': 10.0}
POISON {'illicit': 15}
LIBR 10
```

The same 15 ETH outflow is attributed as 10 illicit under FIFO, none under LIFO, 5 under haircut, and all 15 under poison. Under LIBR, 10 ETH of the claim remains traceable in the wallet because the balance never fell below 10 ETH. This is why the convention must be disclosed and defended.

---

### Consensus Mechanisms

#### The Problem Consensus Solves

Nodes must agree on one ordered history even when some nodes fail or behave maliciously (the **Byzantine fault** problem). A protocol is judged on **safety** (honest nodes never accept conflicting histories) and **liveness** (the system keeps making progress).

For classic Byzantine-fault-tolerant (BFT) protocols with $n$ validators tolerating $f$ faulty ones:

$$n \geq 3f + 1$$

#### Proof of Work (PoW): Bitcoin

Miners search for a **nonce** so that the double SHA-256 hash of the block header is below a **target** $T$:

$$\text{SHA256d}(\text{header}) < T$$

- The network retargets **difficulty** every 2,016 blocks to keep the average block interval near ten minutes.
- The canonical chain is the valid chain with the most cumulative work, not simply the one with the most blocks.
- **Block subsidy** halves every 210,000 blocks:

$$R(h) = 50 \cdot 2^{-\lfloor h / 210{,}000 \rfloor} \text{ BTC}$$

The subsidy was 3.125 BTC after the April 2024 halving, and total supply approaches 21 million BTC.

- Miners may set block timestamps within bounds (later than the median of the previous 11 blocks and not more than two hours ahead of network time), so block timestamps are approximate, not precise clocks.

**Expected work.** Expected hashes per block are about $2^{256}/T$, or about $D \times 2^{32}$ for difficulty $D$.

**Example**

For an illustrative difficulty of $D = 100 \times 10^{12}$, expected hashes per block are about $4.3 \times 10^{23}$. With a 600-second block interval, that implies a network rate of about $7.2 \times 10^{20}$ hashes per second (roughly 716 exahashes per second).

**Probabilistic finality.** A transaction is never absolutely final, but the chance of reversal falls rapidly with confirmations. For an attacker with a fraction $q$ of hash power (and honest fraction $p = 1 - q > q$), a simplified catch-up probability from $z$ blocks behind is:

$$P_z \approx \left(\frac{q}{p}\right)^z$$

For $q = 0.10$ and $z = 6$: $P_6 \approx (0.1/0.9)^6 \approx 1.9 \times 10^{-6}$. This simplified formula omits the Poisson modeling in the original analysis, and real-world risk depends on the attacker's resources and the value at stake.

#### Proof of Stake (PoS): Ethereum

Ethereum validators stake ETH (32 ETH per validator as the standard deposit unit) and are selected to propose and attest to blocks.

- **Slots** last 12 seconds. An **epoch** is 32 slots (6.4 minutes).
- **Casper FFG** provides economic finality, typically after about two epochs (about 13 minutes). **LMD-GHOST** is the fork-choice rule for the head of the chain.
- **Slashing** penalizes provably contradictory behavior.
- Block building is largely outsourced to specialized **builders** through proposer-builder separation, which affects transaction ordering and visibility.

Ethereum's planned Glamsterdam upgrade was expected to center on enshrined proposer-builder separation and block-level access lists. As of early November 2026 reporting, Glamsterdam had run on the Sepolia test network, its Hoodi test-network fork was postponed on 22 October, and no mainnet date existed. Plan evidence procedures around the software versions actually in production at the relevant time. [tradingview](https://tr.tradingview.com/news/cointelegraph%3A3f90403a9094b%3A0-how-the-fusaka-upgrade-fits-into-ethereum-s-long-term-roadmap)[coinpaprika](https://coinpaprika.com/zh/education/ethereum-roadmap)

#### BFT-Style PoS and Fast-Finality Chains

- **Tendermint/CometBFT** (Cosmos) requires more than two-thirds of voting power to commit each block, giving *instant finality* with no ordinary reorganizations, but halting if more than one-third is unavailable.
- **Solana** historically combined Proof of History timing with Tower BFT voting. Alpenglow went live on Solana mainnet on 21 October 2026, retiring TowerBFT, the voting system in use since the network's 2020 launch. Anza's stated finality figure is 150 milliseconds, and the source noted that a measured mainnet figure was still to come. The design tolerates up to 20% malicious stake plus a further 20% offline stake at the same time. On-chain vote transactions, which had made up roughly three-quarters of Solana's transaction volume, disappear under the new design. The Solana Foundation lists indexing changes as required, so data pipelines built for the earlier format must be updated. Analysts working with Solana data from before and after the cutover should treat them as different regimes. [Solana Alpenglow Is Live on Mainnet as Anza Retires TowerBFT at Slot 459,653,000 +4](https://solanacompass.com/news/solana-alpenglow-is-live-on-mainnet-as-anza-retires-towerbft-at-slot-459653000)

#### Other Designs

| Mechanism | Description | Examples |
| --- | --- | --- |
| Delegated PoS | Token holders vote for a limited set of block producers | Tron (27 Super Representatives), EOS |
| Proof of Authority / PoSA | Approved validators sign blocks | Some enterprise and sidechain networks, BNB Chain (staked authority) |
| Federated agreement | Trusted validator lists reach agreement | XRP Ledger (consensus protocol), Stellar |
| PBFT variants | Rounds of voting among known validators | Permissioned networks such as Hyperledger Besu variants |

#### Comparison for Investigators

| Mechanism | Finality | Reorganization risk | Evidence timing consideration |
| --- | --- | --- | --- |
| PoW (Bitcoin) | Probabilistic | Falls with each confirmation | Choose a confirmation depth and state it |
| Ethereum PoS | Probabilistic, then economic (about 13 minutes) | Low once finalized | Use finalized blocks for cut-off dates |
| BFT-style chains | Immediate or near-immediate | Very low unless the chain halts or forks by governance | Check for halts and rollbacks |
| DPoS and PoA | Fast, but with concentrated trust | Depends on the validator set | Consider centralization risk |

---

### Transaction Lifecycle

```mermaid
flowchart TD
    A["User creates transaction: inputs or nonce, amount, fee"] --> B["Wallet signs with private key"]
    B --> C["Broadcast to peers via gossip"]
    C --> D["Enters mempool of receiving nodes"]
    D --> E{"Fee competitive and valid?"}
    E -- "No" --> F["Delayed, replaced, or dropped"]
    E -- "Yes" --> G["Included in a block by miner or validator"]
    G --> H["Propagated, confirmations accumulate"]
    H --> I{"Finality reached?"}
    I -- "Probabilistic or economic" --> J["Treated as settled for practical purposes"]
    I -- "Reorg occurs" --> K["Transaction returns to mempool or is replaced"]
```

Points that matter in practice:

- **Mempools are local.** Each node has its own view. A transaction may never reach a particular observer's mempool, and **private order flow** (transactions sent directly to builders) bypasses the public mempool entirely.
- **Replace-by-fee** (Bitcoin) and **nonce replacement** (Ethereum) let a sender supersede a pending transaction. A broadcast transaction is not necessarily the one that confirms.
- **Ethereum fee mechanics (EIP-1559).** The sender pays a **base fee** (burned) plus a **priority tip** (to the block proposer or builder):

$$\text{Fee} = \text{gasUsed} \times (\text{baseFee} + \text{priorityFee})$$

**Example**

A simple transfer uses 21,000 gas, with a base fee of 20 gwei and a tip of 2 gwei:

$$21{,}000 \times 22 = 462{,}000 \text{ gwei} = 0.000462 \text{ ETH}$$

Of this, $21{,}000 \times 20 = 420{,}000$ gwei is burned and $21{,}000 \times 2 = 42{,}000$ gwei goes to the block proposer or builder.

- **Maximal extractable value (MEV)** strategies (front-running, sandwiching, arbitrage) can reorder transactions within a block. A suspicious-looking sequence may be an automated MEV pattern rather than evidence of a coordinated scheme.

---

### Smart Contracts and Virtual Machines

#### The Ethereum Virtual Machine (EVM)

The EVM is a stack-based machine with 256-bit words, a gas meter that charges for each operation, and three data areas: **storage** (persistent), **memory** (temporary), and **calldata** (input). Key opcodes for investigators include `CALL`, `DELEGATECALL` (executes another contract's code in the caller's context, used by proxies), `CREATE` and `CREATE2` (deploy contracts; `CREATE2` allows predictable addresses), and `SELFDESTRUCT`. Since the 2024 Dencun upgrade, `SELFDESTRUCT` only deletes a contract when called in the same transaction that created it.

#### Decoding Contract Calls and Events

- The **function selector** is the first four bytes of the Keccak-256 hash of the function signature. For `transfer(address,uint256)` the selector is `0xa9059cbb`.
- The first topic of a standard ERC-20 `Transfer` event is the hash of `Transfer(address,address,uint256)`, which begins `0xddf252ad...`. Analysts filter logs by this topic to find token transfers.

**Example (decoding an ERC-20 transfer)**

```python
calldata = ("a9059cbb"
            "0000000000000000000000001111111111111111111111111111111111111111"
            "00000000000000000000000000000000000000000000000000000000000f4240")
sel = calldata[:8]
to = "0x" + calldata[8 + 24: 8 + 64]
amt = int(calldata[8 + 64:], 16)
print(sel, to, amt, amt / 10 ** 6)
```

**Output**



```
a9059cbb 0x1111111111111111111111111111111111111111 1000000 1.0
```

The call is a `transfer` to the address shown, for 1,000,000 base units. For a token with 6 decimals, that is 1.0 token. The decimals value comes from the token contract and must not be assumed.

#### Contract Patterns That Affect Attribution

| Pattern | Description | Forensic issue |
| --- | --- | --- |
| Proxy / upgradeable contracts | A proxy delegates calls to an implementation that can be changed (for example EIP-1967 storage slots) | The code at a given date must be identified, and upgrades can alter behavior |
| Multisignature wallets | Require several signers to approve | Attribution involves several keys and an execution transaction that hides individual approvals |
| Account abstraction (ERC-4337, EIP-7702) | Smart accounts, bundlers, and paymasters | The transaction sender may be a bundler, not the user |
| Token approvals and permits | Off-chain signatures authorize spending | The spender and the signer may differ |
| Factory contracts | Deploy many child contracts | Many addresses may share one controller |

#### Scripting and Virtual Machines on Other Chains

- **Bitcoin Script** is a limited stack language without loops. Taproot and Tapscript extend flexibility. **OP_RETURN** outputs carry arbitrary data and are provably unspendable. Bitcoin Core v30 raised the default data-carrier size limit to 100,000 bytes and allows multiple data-carrier outputs in one transaction, with node operators able to restore the earlier 83-byte limit through a setting. The change is a relay and mempool policy adjustment, not a consensus rule change, so blocks that were valid before remain valid. Because node policies diverge, a transaction's relay path may differ from its eventual inclusion, and embedded data can include text, hashes, or files. [bitcoinist](https://bitcoinist.com/bitcoin-core-v30-goes-live-op_return-debate/amp)[theblock](https://www.theblock.co/amp/post/357594/bitcoin-core-devs-merge-controversial-op_return-policy-change-into-planned-october-release)
- **Solana** runs compiled programs (typically written in Rust) over accounts.
- **Move VM** (Sui, Aptos) enforces resource ownership.
- **WebAssembly** is used by CosmWasm and Polkadot ecosystems.
- **Tron's virtual machine** is EVM-compatible, and Tron carries a large share of stablecoin transfers.

#### Cross-Chain Bridges

Bridges move value between chains. Common designs include **lock-and-mint** (assets locked on the source chain, a representation minted on the destination), **burn-and-mint**, **liquidity pools**, and **light-client or validator-signed** messaging. A traced transfer across a bridge appears as two or more unrelated-looking transactions on different chains. Linking them requires matching deposit events, message identifiers, amounts, and timestamps, and bridge exploits are a recurring source of stolen funds.

---

### State, Storage, and Data Availability

#### How Chains Store State

| Chain | State structure | Notes |
| --- | --- | --- |
| Bitcoin | UTXO set (chainstate), block files, undo data, optional transaction index | Pruning discards old block data but keeps the UTXO set |
| Ethereum | Modified Merkle Patricia Trie for accounts and storage; separate tries for transactions and receipts; state root in each header | Archive nodes keep historical state |
| Solana | Account database, ledger, and periodic snapshots | RPC history depth varies by provider |
| Hyperledger Fabric | World state database plus an append-only ledger | Per-channel data |

Ethereum's roadmap includes changes to state structure (such as Verkle trees) and proposals to expire old history from nodes. Timing is uncertain, and sources disagree on schedules, but the direction matters: **history may become harder to obtain from ordinary nodes**, which raises the importance of independent archival.

#### Blob Data and Rollup Evidence

Rollups post compressed transaction data to Ethereum. Since the Dencun upgrade (March 2024) they use **blobs**, which are temporary data objects.

- Consensus nodes typically retain blobs for about 4,096 epochs, which is roughly 18.2 days ($4{,}096 \times 6.4 \text{ minutes}$). Retention is a protocol parameter and should be verified for the relevant period.
- The Fusaka hard fork activated on Ethereum mainnet in early December 2025 and focused on data availability, including Peer Data Availability Sampling, which lets validators verify small samples of data. Reporting indicated blob capacity increased to a target of 14 and a maximum of 21 in January 2026. [decrypt](https://decrypt.co/362597/whats-on-ethereum-roadmap-glamsterdam-hegota-beyond?amp=1)[coinpaprika](https://coinpaprika.com/ja/education/ethereum-roadmap)

**Forensic implication.** Raw rollup batch data can disappear from ordinary nodes after the retention window. If a case depends on it, preserve it early or use a data-archival provider, and document the source.

---

### Scaling and Off-Chain Architectures

```mermaid
flowchart TD
    A["User transaction on Layer 2"] --> B["Sequencer orders and executes"]
    B --> C["Batch compressed and posted to Layer 1 as blob or calldata"]
    C --> D["State root committed on Layer 1"]
    D --> E{"Rollup type"}
    E -- "Optimistic" --> F["Challenge window: fraud proofs can contest"]
    E -- "Zero-knowledge" --> G["Validity proof verified on Layer 1"]
    F --> H["Withdrawal to Layer 1 after window"]
    G --> H
```

| Architecture | Idea | Forensic considerations |
| --- | --- | --- |
| **Optimistic rollups** (OP Mainnet, Arbitrum, Base) | Assume validity, allow fraud proofs during a challenge period (commonly about seven days) | Native withdrawals are delayed; third-party liquidity providers can speed exits |
| **ZK rollups** (zkSync, Starknet, Scroll, Linea) | Post validity proofs | Faster finality on Layer 1; different data formats |
| **Sidechains** (Polygon PoS, Gnosis) | Independent chains with their own validators, bridged to a main chain | Security depends on the sidechain's validators |
| **State channels / Lightning Network** | Payments are exchanged off-chain between channel partners, with only opening and closing on-chain | Funding and closing transactions are visible; individual payments are not |
| **Validiums and appchains** | Data held off the main chain or in a dedicated chain | Data availability depends on a committee or operator |

On the Lightning Network, a channel is funded by an on-chain multisignature output, payments are routed with hash time-locked contracts and onion-routed messages, and the public channel graph shows capacity but not payment flows. Analysts can see that channels exist and when they closed, but not the payments between them.

Sequencers on most rollups are operated by a single entity, which orders transactions and can censor them in the short term. Rollups provide forced-inclusion mechanisms through Layer 1 as a safeguard. Timestamps on a rollup reflect the sequencer's ordering and are later anchored to Layer 1.

---

### Privacy Technologies

| Technology | Mechanism | Effect on tracing |
| --- | --- | --- |
| CoinJoin (for example Wasabi, Whirlpool) | Multiple users combine inputs and outputs in one transaction | Breaks the common-input heuristic; amounts and structure may still leak information |
| Mixers and smart-contract pools (for example the Tornado Cash design) | Deposits and withdrawals are unlinked using zero-knowledge proofs | Deposit-to-withdrawal link is hidden; timing and amount patterns are used for analysis |
| Monero | Ring signatures, stealth addresses, confidential amounts | Sender, receiver, and amount hidden by default |
| Zcash shielded pools | zk-SNARK proofs | Shielded transactions hide details; transparent addresses remain traceable |
| Mimblewimble | Confidential transactions without addresses | Limited public data |
| Cross-chain swaps and chain-hopping | Convert assets across chains | Breaks lineage unless bridge and exchange records are obtained |

Regulatory treatment of privacy tools differs by jurisdiction and has changed over time (for example, sanctions designations involving mixers have been imposed and later modified), so verify current status before relying on any classification.

Even with privacy tools, analysts use **off-chain evidence** (exchange records, IP logs, bank records), behavioral patterns, and timing analysis. All results from privacy-chain analysis should be described as probabilistic.

---

### Governance, Upgrades, and Forks

- A **soft fork** tightens rules so old nodes still accept new blocks. A **hard fork** loosens or changes rules so old nodes reject new blocks. Chain splits create two chains with identical history up to the fork and separate histories afterwards.
- **Consensus rules** decide block validity. **Policy rules** (such as relay limits) decide what a node forwards. Confusing the two is a common mistake. The Bitcoin OP_RETURN change above is a policy change, not a consensus change.
- **Fork accounting.** After a split, the same address and private key exist on both chains. Holders may receive "airdropped" assets, and a transaction can potentially be replayed on both chains unless replay protection exists. The tax and accounting treatment depends on jurisdiction.
- **Client diversity.** Several independent software implementations (for example Bitcoin Core and Bitcoin Knots, or multiple Ethereum clients) reduce single-bug risk but can also create policy divergence.

#### Recent Architecture Changes That Affect Forensic Practice

| Change | Effect |
| --- | --- |
| Ethereum Dencun (March 2024) | Introduced blobs; made rollup data temporary on consensus nodes |
| Ethereum Pectra (May 2025) | Account delegation for EOAs (EIP-7702); higher maximum validator balance |
| Ethereum Fusaka (December 2025), the 17th major upgrade, activated roughly seven months after Pectra | Data availability sampling and blob capacity changes |
| Bitcoin Core v30 (October 2025) | Larger default OP_RETURN data allowance, policy only |
| Solana Alpenglow (October 2026) | New consensus, no on-chain vote transactions, changed indexing requirements |
| Ethereum Glamsterdam | Pending; no mainnet date in the sources reviewed [theblock](https://www.theblock.co/news/ecosystems/2025-12-03-fusaka-rollout-ethereum-twice-year-hard-fork-schedule-381285) |

Always verify the status of any upgrade against primary sources (client release notes and the project's official channels) for the period under investigation.

---

### Forensic Implications of Architecture

| Architectural feature | What it means for an investigation | Practical step |
| --- | --- | --- |
| HD wallets and address derivation | One owner may control many addresses | Look for shared funding and sweeping; request seed-derived address sets in legal process where available |
| UTXO co-spending | Inputs in one transaction suggest common control | Apply the heuristic with caution and test for CoinJoin patterns |
| Account-model commingling | Funds merge in one address | Choose and disclose a tracing convention; run sensitivity analysis across conventions |
| Internal transactions | Value moves inside contract calls | Use execution traces, not just transaction lists |
| Token events and approvals | Token transfers and spending rights sit in contract logs and storage | Query event logs and allowance state |
| Proxies, multisigs, account abstraction | Signer, sender, and beneficiary can differ | Identify the actual controlling keys and the contract version at the time |
| Bridges and Layer 2 | Value crosses chains and layers | Match deposit and withdrawal events, retain both-side data |
| Privacy tools | Links between addresses are intentionally broken | Combine on-chain analysis with off-chain records; report confidence levels |
| Probabilistic finality and reorganizations | Recent blocks can change | Use finalized or deeply confirmed blocks for cut-off statements |
| Timestamps | Block timestamps are approximate, especially on PoW chains | Cite block height and hash alongside time |
| Pruning and blob expiry | Older data may be unavailable from ordinary nodes | Preserve raw data early, use archive sources |
| Forks and upgrades | Rules and formats change over time | Record client versions and chain parameters used |

#### Evidence Handling Practices

1. **Record the source**: node software and version, provider, query method, and date and time of retrieval.
2. **Capture raw data**: store raw block, transaction, and trace data (for example JSON-RPC responses) and hash the files.
3. **Re-derive, do not just screenshot**: recompute transaction hashes, Merkle roots, and balances where feasible.
4. **Use more than one independent source** for critical facts, and reconcile any differences.
5. **Identify block height and hash** for every cited transaction, not only the transaction hash.
6. **State heuristics and confidence**: distinguish facts that are directly on-chain (a transfer occurred) from inferences (an address belongs to a particular person or group).
7. **Maintain chain of custody** and a reproducible workflow so that another analyst can replicate results.
8. **Treat commercial attribution labels as leads**, and corroborate them with independent evidence before reaching conclusions.

---

### Worked Scenario: Reading the Architecture in an Investigation

A fraud victim reports sending funds to an address on an account-based chain, which then moved funds through a decentralized exchange and a bridge to a second chain, followed by deposits to an exchange.

1. **Confirm the transaction.** Identify the block height and hash. Check that the block is finalized. Retrieve the raw receipt and logs.
2. **Check the asset type.** If the funds are a token, decode the `Transfer` event from the token contract, not just the native-asset transfer list.
3. **Expand with traces.** Pull execution traces to see internal calls, such as router and pool interactions in the exchange swap.
4. **Handle commingling.** If the receiving address held other funds, apply and disclose several tracing conventions, and report where results converge.
5. **Cross the bridge.** Find the bridge deposit event on the source chain, and match it to the destination-chain mint or release by message identifier, amount, and time.
6. **Identify the endpoint.** Cluster the destination deposit addresses, check for exchange labels, and prepare a legal request for the exchange's records.
7. **Document limits.** Note any privacy tools used, data not available, and assumptions.

**Conclusion**

Blockchain architecture is the foundation of every inference in cryptoasset forensics. The ledger model (UTXO or account) sets how value is represented and which tracing conventions are needed. The consensus design sets when records are final. Smart-contract, rollup, bridge, and privacy layers determine what is visible on the base chain and what must be reconstructed from traces, logs, and off-chain records. Because protocols change, careful practitioners record the chain state, software versions, and data sources behind every conclusion, and separate on-chain facts from heuristic inferences.

**Related Topics**

- Address Clustering and Attribution Heuristics
- Transaction Tracing Methodologies and Tracing Conventions
- Smart Contract Forensics and Decoding Events and Traces
- Decentralized Finance Protocols and Exploit Analysis
- Cross-Chain Bridges and Layer 2 Investigations
- Privacy Coins, Mixers, and Chain-Hopping
- Stablecoins and Issuer Freeze Capabilities
- Blockchain Analytics Platforms and Evidence Standards
- Exchange, Custodian, and Virtual Asset Service Provider Records
- Cryptoasset Accounting, Valuation, and Cost Basis