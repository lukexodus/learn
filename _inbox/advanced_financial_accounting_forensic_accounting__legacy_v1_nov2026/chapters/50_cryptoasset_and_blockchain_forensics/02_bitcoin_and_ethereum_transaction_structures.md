## Bitcoin and Ethereum Transaction Structures


### Purpose and Forensic Relevance

A blockchain transaction is the atomic unit of evidence in cryptoasset investigations. Every tracing conclusion, whether an attribution, a fund flow reconstruction, a loss quantification, or a valuation, rests on correctly reading the fields of individual transactions. Bitcoin and Ethereum are the two most heavily investigated networks, and they use fundamentally different accounting models. This leads to different data structures, different heuristics, and different failure modes for investigators.

Protocol details below reflect public information through late 2026. Client behavior, fee markets, and network parameters can change, so verify against current specifications before relying on them in a matter.

**Core refreshers** used throughout:

- **Public-key signature:** A transaction is authorized by a digital signature produced with a private key. Both networks use the secp256k1 elliptic curve. Bitcoin uses ECDSA and, since Taproot, also Schnorr signatures. Ethereum uses ECDSA over secp256k1.
- **Hash function:** A one-way function mapping data to a fixed-length digest. Bitcoin uses SHA-256 (often applied twice) and RIPEMD-160. Ethereum uses Keccak-256.
- **Mempool:** The set of valid, unconfirmed transactions held by a node before inclusion in a block. Mempool contents differ between nodes.
- **Confirmation:** The number of blocks built on top of the block containing a transaction. Confirmation depth measures the practical difficulty of reversing it.

| Dimension | Bitcoin | Ethereum |
| --- | --- | --- |
| Accounting model | UTXO (unspent transaction outputs) | Account/balance (state of accounts) |
| Unit of value | Satoshi (1 BTC = 100,000,000 sat) | Wei (1 ETH = 10^18 wei; 1 gwei = 10^9 wei) |
| Sender identity in a transaction | Implicit, via the spent outputs and signature data | Explicit, recovered from the signature |
| Fee | Implicit: sum of inputs minus sum of outputs | Explicit: gas used multiplied by effective gas price |
| Programmability | Limited Script language | General-purpose EVM (smart contracts) |
| Replay and ordering | Spending a UTXO once | Per-account nonce |
| Typical forensic clustering basis | Co-spending of inputs, change detection | Funding sources, contract interactions, behavioral fingerprints |

---

### Bitcoin Transaction Structure

#### The UTXO Model

Bitcoin does not store account balances. The ledger is a set of **unspent transaction outputs (UTXOs)**. Each output carries a value and a locking condition (the scriptPubKey). A transaction:

1. Consumes one or more existing UTXOs as **inputs**, each pointing to a previous output by transaction ID (txid) and output index (vout).
2. Creates one or more new **outputs**, each with a value and a locking script.
3. Leaves any difference between input and output totals as the **miner fee**, which is never written as a field.

The consequences for investigators are significant. A transaction's inputs always identify previously created outputs. Spending is all-or-nothing, so a payment of less than the input value typically creates a **change output** returning the remainder to the sender, usually to a new address. Coinbase transactions, which create new coins, have a single input with no previous output. Since the April 2024 halving the block subsidy is 3.125 BTC plus collected fees.

(svg_diagram) of a simple payment, as raw SVG:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Bitcoin UTXO Transaction Flow (svg_diagram)</text>
<rect x="30" y="80" width="200" height="90" rx="6" fill="#e8f1fb" stroke="#4a78a8" />
<text x="130" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Input 0</text>
<text x="130" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Spends prev txid : vout 1</text>
<text x="130" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Value 0.80000000 BTC</text>
<text x="130" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Witness: signature + pubkey</text>
<rect x="300" y="80" width="160" height="90" rx="6" fill="#fdf3e1" stroke="#b58a2a" />
<text x="380" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Transaction</text>
<text x="380" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">version 2, locktime 0</text>
<text x="380" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">141 vB (SegWit)</text>
<text x="380" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">txid = hash of non-witness data</text>
<rect x="530" y="50" width="200" height="75" rx="6" fill="#eaf6ea" stroke="#4a8a4a" />
<text x="630" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output 0 (payment)</text>
<text x="630" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">0.50000000 BTC to payee</text>
<text x="630" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">scriptPubKey: P2WPKH</text>
<rect x="530" y="140" width="200" height="75" rx="6" fill="#eaf6ea" stroke="#4a8a4a" />
<text x="630" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output 1 (change)</text>
<text x="630" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">0.29998590 BTC to sender's new address</text>
<text x="630" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">scriptPubKey: P2WPKH</text>
<line x1="230" y1="125" x2="296" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="460" y1="110" x2="526" y2="88" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="460" y1="140" x2="526" y2="172" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<rect x="150" y="245" width="460" height="55" rx="6" fill="#fbe9e9" stroke="#b04a4a" />
<text x="380" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fee (implicit) = 0.80000000 - 0.79998590 = 0.00001410 BTC = 1,410 sat</text>
<text x="380" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1,410 sat / 141 vB = 10 sat/vB</text>
</svg>

#### Raw Serialization

Bitcoin transactions are serialized as a byte stream. Multi-byte integers are little-endian unless noted.

| Field | Size | Description |
| --- | --- | --- |
| Version | 4 bytes | Transaction version (commonly 1 or 2). Version 2 enables relative timelocks (BIP68) |
| Marker and flag (SegWit only) | 1 byte each (0x00, 0x01) | Signals that witness data follows |
| Input count | CompactSize | Number of inputs |
| For each input: previous txid | 32 bytes | Stored in internal byte order, displayed reversed |
| For each input: previous vout | 4 bytes | Index of the output being spent |
| For each input: scriptSig length and script | CompactSize + bytes | Unlocking data (empty for native SegWit spends) |
| For each input: sequence | 4 bytes | Signals replace-by-fee and relative timelocks |
| Output count | CompactSize | Number of outputs |
| For each output: value | 8 bytes | Amount in satoshis |
| For each output: scriptPubKey length and script | CompactSize + bytes | Locking script |
| Witness data (SegWit only) | Per input: item count + items | Signatures and public keys or scripts |
| Locktime | 4 bytes | Earliest block height or Unix time at which the transaction is valid |

**CompactSize (varint) encoding:** a value below 0xfd is one byte. The prefix 0xfd is followed by a 2-byte value, 0xfe by a 4-byte value, and 0xff by an 8-byte value.

**Identifiers.**

- The **txid** is the double SHA-256 of the transaction serialized *without* witness data, displayed in reversed byte order.
- The **wtxid** is the double SHA-256 of the full serialization including witness data.
- Before SegWit (BIP141), signature data was part of the txid and could be altered by third parties without invalidating the signature, a problem known as transaction malleability. SegWit removed signatures from the txid computation for SegWit spends, so older evidence that references txids of legacy transactions must account for this.

**Locktime and sequence.** Locktime values below 500,000,000 are interpreted as block heights, and values at or above as Unix timestamps. A sequence value below 0xfffffffe signals replace-by-fee (RBF, BIP125), meaning the sender may rebroadcast a higher-fee version while the transaction is unconfirmed. Investigators must therefore treat an unconfirmed txid as potentially transient.

#### Output Types and Scripts

| Type | scriptPubKey pattern | Typical address form | Spend data |
| --- | --- | --- | --- |
| P2PK | `<pubkey> OP_CHECKSIG` | None (raw public key) | Signature in scriptSig |
| P2PKH | `OP_DUP OP_HASH160 <20-byte hash> OP_EQUALVERIFY OP_CHECKSIG` | Base58Check, starts with 1 | Signature and public key in scriptSig |
| P2SH | `OP_HASH160 <20-byte script hash> OP_EQUAL` | Base58Check, starts with 3 | Signatures plus the redeem script in scriptSig (multisig scripts are revealed at spend) |
| P2WPKH | `OP_0 <20-byte key hash>` | Bech32, starts with bc1q (42 characters) | Signature and public key in witness |
| P2WSH | `OP_0 <32-byte script hash>` | Bech32, starts with bc1q (62 characters) | Witness script and stack items in witness |
| P2TR (Taproot) | `OP_1 <32-byte output key>` | Bech32m, starts with bc1p | Key-path: a single Schnorr signature. Script-path: script, control block, and data |
| OP_RETURN | `OP_RETURN <data>` | None | Provably unspendable, carries arbitrary data |

**Address encodings.**

- **Base58Check:** version byte plus a 20-byte hash, followed by a 4-byte checksum taken from the first bytes of a double SHA-256. Mainnet P2PKH uses version 0x00 and P2SH uses 0x05.
- **Bech32 (BIP173)** for SegWit version 0, and **Bech32m (BIP350)** for version 1 and later (Taproot). The human-readable prefix on mainnet is "bc".

An address is a *presentation* of a locking script, not an account. The same public key can be represented by multiple output types, and addresses are not identities.

**Forensic implications of script types.**

- A P2SH or P2WSH multisig arrangement is only visible when spent, because the script is revealed at that point.
- Taproot key-path spends look identical regardless of whether the output key was a single key or an aggregated multi-party key (for example through MuSig2), reducing on-chain distinguishability.
- Lightning Network channels appear on-chain as funding outputs (a 2-of-2 multisignature construction) and closing transactions. Payments inside the channel are off-chain and leave no on-chain trace.

#### Weight, Virtual Size, and Fees

SegWit introduced **weight units (WU)**. Non-witness bytes count 4 WU each, and witness bytes count 1 WU each. The consensus block limit is 4,000,000 WU.

$$\text{weight} = 3 \times \text{base size} + \text{total size}$$



$$\text{vsize} = \left\lceil \frac{\text{weight}}{4} \right\rceil \qquad \text{fee rate} = \frac{\text{fee (sat)}}{\text{vsize (vB)}}$$

Approximate sizes of a one-input, two-output transaction:

| Input type | Approximate vsize |
| --- | --- |
| P2PKH (legacy) | ~226 vB |
| P2SH-P2WPKH (wrapped SegWit) | ~166 vB |
| P2WPKH (native SegWit) | ~141 vB |
| P2TR key-path | ~154 vB |

**Example (fee derivation).** Input value 0.80000000 BTC. Outputs 0.50000000 BTC and 0.29998590 BTC.

- Output total: 0.79998590 BTC.
- Fee: $0.80000000 - 0.79998590 = 0.00001410$ BTC $= 1{,}410$ sat.
- At 141 vB: $1{,}410 / 141 = 10$ sat/vB.
- At a hypothetical price of $100,000 per BTC, the fee is $0.0000141 \times 100{,}000 = \$1.41$.

Because the fee is derived, a forensic accountant must retrieve the values of the *previous* outputs being spent to compute it. The raw transaction alone does not contain input values.

**Standardness versus consensus.** Nodes apply relay and mining *policy* on top of consensus rules. Examples include dust thresholds and limits on data-carrying outputs. A transaction that violates policy but meets consensus rules can still be mined if submitted to a willing miner. Recent policy change: Bitcoin Core 30.0 raised the default data-carrier limit to 100,000 bytes and permits multiple OP_RETURN outputs in a single transaction, with operators able to restore the earlier limit using the -datacarriersize=83 option, and the aggregate limit applies across all OP_RETURN outputs in a transaction. The practical ceiling is set by the standard transaction size limit of roughly 400 KB. This is a relay policy change, not a consensus change, and sources differ in how they describe the effective maximums. For evidence, expect more embedded data in OP_RETURN outputs from this period onward. Also expect node operators running alternative policy to see different mempool contents. [bitcoinist](https://bitcoinist.com/bitcoin-core-v30-goes-live-op_return-debate/)[allmind](https://allmind.ai/news/5ed414bdcbb72e5eb40432bc2949c86302b029f8c3e8100761c840c5f1a87c4e)

#### Coinbase Transactions

The first transaction in each block has a single input with an all-zero previous txid and a vout of 0xffffffff. Its scriptSig carries the block height (BIP34) and arbitrary miner data, often a pool tag. One output usually carries the witness commitment, an OP_RETURN with a recognizable prefix. Coinbase outputs cannot be spent until 100 blocks after creation.

#### Bitcoin Tracing Heuristics

| Heuristic | Logic | Reliability and Counter-measures |
| --- | --- | --- |
| Common-input-ownership | Inputs spent together in one transaction are likely controlled by one entity | Strong in ordinary transactions. Broken by CoinJoin, PayJoin, and collaborative transactions |
| Change identification | The output returning to the sender is distinguished by address type matching the inputs, a non-round amount, a previously unused address, or output position | Probabilistic. Wallet software varies, and users can deliberately defeat it |
| Peeling chain | A large UTXO repeatedly splits into a small payment and a large change output | Common in cash-out flows and automated payout systems |
| CoinJoin detection | Many inputs, many equal-valued outputs | Equal-output patterns are recognizable. Sub-structures complicate tracing |
| Address reuse | The same address receives or spends repeatedly | Effective when present. Increasingly avoided by modern wallets |
| Timing and fee fingerprints | Fee rate selection, RBF signaling, and transaction version reflect wallet software | Weak individually. Useful for corroboration |

All heuristics are probabilistic. Document the assumptions, the confidence level, and any contradictory evidence. Pre-trial disclosure and cross-examination routinely target heuristic assumptions.

---

### Ethereum Transaction Structure

#### The Account Model

Ethereum maintains a **world state** mapping addresses to accounts. There are two account types:

- **Externally owned accounts (EOAs):** Controlled by a private key. EOAs initiate transactions.
- **Contract accounts:** Controlled by deployed code. Contracts execute only when called, either by a transaction or by another contract.

Each account has a **nonce**, a **balance**, a **code hash**, and a **storage root**. For an EOA the nonce counts transactions sent. For a contract it counts contracts created. The nonce enforces ordering and prevents replay of the same transaction.

An address is the last 20 bytes of the Keccak-256 hash of the uncompressed public key (the 64 bytes without the leading prefix). EIP-55 mixed-case checksumming encodes an error check in capitalization, but the underlying address is case-insensitive.

#### Transaction Types

Ethereum uses a typed transaction envelope (EIP-2718). For typed transactions the serialized form is the type byte followed by the RLP-encoded payload. RLP (recursive length prefix) is Ethereum's byte-oriented serialization scheme for nested lists. The transaction hash is the Keccak-256 of the complete serialized envelope, and the signing hash is the Keccak-256 of the type byte plus the RLP of the unsigned fields.

| Type | Name | Distinguishing Fields |
| --- | --- | --- |
| 0x00 (legacy) | Legacy | nonce, gasPrice, gasLimit, to, value, data, and signature (v, r, s). With EIP-155, v encodes the chain ID for replay protection |
| 0x01 | Access list (EIP-2930) | Adds chainId and accessList, uses gasPrice |
| 0x02 | Dynamic fee (EIP-1559) | chainId, nonce, maxPriorityFeePerGas, maxFeePerGas, gasLimit, destination, value, data, accessList, signature |
| 0x03 | Blob (EIP-4844) | Adds maxFeePerBlobGas and blobVersionedHashes. The destination cannot be empty. Blob data travels outside the execution payload |
| 0x04 | Set code (EIP-7702) | Adds an authorization list. Lets an EOA point to existing contract code |

**Type 0x04 (EIP-7702), a recent structural change.** Pectra activated on mainnet on May 7, 2025, introducing a transaction type 0x04 containing an authorization_list field. Each authorization is a signed tuple of chain ID, delegate address, nonce, and signature components. When processed, the protocol writes a delegation indicator to the EOA's code field, consisting of the bytes 0xef0100 followed by the delegate address, and sending another such transaction with the zero address clears it. Forensic consequences: [blockeden](https://blockeden.xyz/blog/tags/pectra/)[blockeden](https://blockeden.xyz/blog/tags/pectra/)

- A formerly "plain" EOA can acquire contract behavior. An address that has code starting with the delegation prefix is not a normal EOA.
- The sender of the type-4 transaction (who pays gas) can differ from the **authority** (the EOA whose code is set), which is recovered from the authorization signature. A sponsoring relayer can submit authorizations on behalf of others.
- An authorization may specify a chain ID of 0, in which case it is valid on any chain, which creates cross-chain replay considerations.
- Security researchers reported that more than 97% of delegations on mainnet within the first weeks pointed to copied sweeper contracts, and drainer kits began packaging delegation payloads into phishing flows. Treat a delegation to an unrecognized contract as a high-priority indicator in victim-side investigations, and verify the delegate's code before drawing conclusions. [zealynx](https://www.zealynx.io/research/smart-contracts/eip-7702-wallet-security)
- [Inference] Delegation persists until replaced or cleared, so historic state inspection (at specific block heights) is necessary to determine what code an address pointed to at the time of a given transaction.

**Type 0x03 (blobs).** Blob-carrying transactions support rollup data availability. The execution layer sees blob hashes, while the blob contents are held by the consensus layer for a limited retention window (on the order of 18 days). Evidence relying on blob contents must be preserved promptly. Pectra raised the blob target from 3 to 6 per block. Fusaka activated on December 3, 2025. PeerDAS, introduced in Fusaka, allows still higher blob counts. [what pectra upgrade changed +2](https://www.growthepie.com/answers/what-pectra-upgrade-changed)

#### Gas and Fee Mechanics

**Gas** measures computational work. A simple ETH transfer between EOAs uses an intrinsic 21,000 gas. Contract calls add costs for each operation and for calldata (4 gas per zero byte and 16 per non-zero byte under EIP-2028, with Pectra adding a calldata floor for data-heavy transactions under EIP-7623). The block gas limit was raised from 30 million to 60 million during 2025, and Fusaka's EIP-7935 standardized 60 million as the new default. [ethereum](https://ethereum.org/latest/building-on-ethereum-in-2026/)

Under EIP-1559:

$$\text{effective gas price} = \min(\text{maxFeePerGas},\ \text{baseFee} + \text{maxPriorityFeePerGas})$$



$$\text{total fee} = \text{gasUsed} \times \text{effective gas price}$$



$$\text{burned} = \text{gasUsed} \times \text{baseFee} \qquad \text{validator tip} = \text{gasUsed} \times (\text{effective gas price} - \text{baseFee})$$

The base fee is set by the protocol and adjusts by up to 12.5% per block toward a target of half the block gas limit. The burned portion is destroyed, which matters when reconciling total ETH issuance, and only the tip goes to the block proposer.

**Example.** An ETH transfer uses 21,000 gas. Base fee is 20 gwei, the priority fee is 2 gwei, and maxFeePerGas is 50 gwei.

- Effective gas price: $\min(50,\ 20+2) = 22$ gwei.
- Total fee: $21{,}000 \times 22 = 462{,}000$ gwei $= 0.000462$ ETH.
- Burned: $21{,}000 \times 20 = 420{,}000$ gwei $= 0.00042$ ETH.
- Tip: $42{,}000$ gwei $= 0.000042$ ETH.

Unused gas headroom is refunded. A failed (reverted) transaction still consumes the gas used up to the point of failure, so failed transactions are not free and still change the sender's balance and nonce.

#### Lifecycle, Receipts, and Finality

```mermaid
flowchart TD
    A["Wallet builds transaction: nonce, gas fields, to, value, data"] --> B["Sign: secp256k1 over keccak256 of typed payload"]
    B --> C["Broadcast to execution-layer mempool"]
    C --> D{"Included in a block by a validator?"}
    D -->|"no: fee too low or nonce gap"| C
    D -->|"yes"| E["EVM executes: top-level call plus internal calls"]
    E --> F{"Execution result"}
    F -->|"success"| G["State committed; logs emitted; receipt status 1"]
    F -->|"revert or out of gas"| H["State changes undone; gas still charged; receipt status 0"]
    G --> I["Justified then finalized after two epochs"]
    H --> I
```

A **receipt** records for each transaction: status (success or failure), cumulative gas used, the effective gas price, the created contract address (for deployments), a Bloom filter, and the **event logs** emitted. Logs are the primary on-chain record of token transfers and other contract events.

Under proof of stake, slots are 12 seconds and epochs are 32 slots. Blocks are considered finalized after about two epochs (roughly 13 minutes). Short reorganizations before finality are possible, so cite block hash and height together with the transaction hash, and note whether the block was finalized at the time of acquisition.

#### Transaction Categories

| Category | How to recognize | Forensic notes |
| --- | --- | --- |
| Plain ETH transfer | Destination is an EOA, value greater than zero, empty data | Visible directly as the transaction's value field |
| Contract deployment | Destination is empty. Data holds initialization code | Deployed address is derived from the sender and nonce: the last 20 bytes of Keccak-256 of the RLP of [sender, nonce]. CREATE2 deployments derive from deployer, salt, and init code hash |
| Contract call | Destination is a contract. Data begins with a 4-byte function selector | Decode with the contract ABI. Value may be zero even for large token movements |
| Token transfer (ERC-20) | Call to the token contract with selector `0xa9059cbb` (`transfer`), or `0x23b872dd` (`transferFrom`) | Amount is in the token's smallest unit and must be scaled by the token's decimals |
| Approval | Selector `0x095ea7b3` (`approve`), or off-chain permit signatures | Approvals and signed permits can enable later draining without further victim transactions |
| Internal (message) call | A contract calling another contract or sending ETH during execution | Not a separate transaction and not in the block's transaction list. Recover from execution traces |
| Batch and smart-account calls | Multicall contracts, ERC-4337 UserOperations through an EntryPoint, EIP-7702 delegated accounts | The top-level sender may be a bundler or relayer, not the economic actor |

**ERC-20 calldata layout.** After the 4-byte selector come 32-byte words. For `transfer(address,uint256)`: word one is the recipient address left-padded to 32 bytes, and word two is the amount as a 256-bit integer. Token Transfer events are identified by the first log topic `0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef`, the Keccak-256 hash of `Transfer(address,address,uint256)`.

**Proxy contracts.** A proxy forwards calls using `delegatecall`, so the logic executes in the proxy's storage context and events are emitted from the proxy's address. The implementation address can change over time, so trace analysis must resolve the implementation at the relevant block.

#### Ethereum Tracing Considerations

- There is **no common-input-ownership heuristic**, because each transaction has a single explicit sender. Clustering relies on indirect signals: first funding source of an address, repeated deposit-address reuse at exchanges, nonce and timing patterns, shared contract interaction sequences, gas price habits, and ENS or off-chain labels.
- ETH and token movements appear in three places: transaction values, internal calls, and event logs. A complete reconstruction requires all three.
- Layer 2 rollup transactions have their own structures and are posted to Ethereum as batches or blobs. The mainnet transaction records the batch, not individual user transfers, and bridges link the two domains.
- **Address poisoning** is a recurring deception: an attacker sends zero-value or dust token transfers from an address resembling a victim's frequent counterparty, hoping the victim copies the wrong address from history. Transfer events alone do not prove a genuine relationship.
- Mixers and privacy tools complicate tracing. Sanctions status of such tools has changed over time (for example, Tornado Cash designation in 2022, followed by litigation and later removal from the sanctions list in 2025), so verify current legal status before describing a counterparty's compliance posture.

---

### Practical Extraction and Decoding

#### Node Queries

Retrieve evidence directly from a node you control where possible, and record the node software and version.

```bash
# Bitcoin Core: verbose decoded transaction (requires txindex=1 for arbitrary txids)
bitcoin-cli getrawtransaction <txid> 2

# Ethereum JSON-RPC: transaction, receipt, and call trace
curl -s -X POST -H "Content-Type: application/json" $ETH_RPC --data \
 '{"jsonrpc":"2.0","id":1,"method":"eth_getTransactionByHash","params":["<txhash>"]}'
curl -s -X POST -H "Content-Type: application/json" $ETH_RPC --data \
 '{"jsonrpc":"2.0","id":2,"method":"eth_getTransactionReceipt","params":["<txhash>"]}'
curl -s -X POST -H "Content-Type: application/json" $ETH_RPC --data \
 '{"jsonrpc":"2.0","id":3,"method":"debug_traceTransaction","params":["<txhash>",{"tracer":"callTracer"}]}'
```

The availability of trace methods depends on the node client and configuration, and not all providers expose them.

#### Parsing a Raw Bitcoin Transaction (Python)

```python
import hashlib, math

def dsha256(data: bytes) -> bytes:
    return hashlib.sha256(hashlib.sha256(data).digest()).digest()

def read_varint(b: bytes, i: int):
    n = b[i]
    if n < 0xfd:
        return n, i + 1
    if n == 0xfd:
        return int.from_bytes(b[i+1:i+3], "little"), i + 3
    if n == 0xfe:
        return int.from_bytes(b[i+1:i+5], "little"), i + 5
    return int.from_bytes(b[i+1:i+9], "little"), i + 9

def classify(spk: bytes) -> str:
    n = len(spk)
    if n == 25 and spk[:3] == b"\x76\xa9\x14" and spk[-2:] == b"\x88\xac":
        return "P2PKH"
    if n == 23 and spk[0] == 0xa9 and spk[1] == 0x14 and spk[-1] == 0x87:
        return "P2SH"
    if n == 22 and spk[:2] == b"\x00\x14":
        return "P2WPKH"
    if n == 34 and spk[:2] == b"\x00\x20":
        return "P2WSH"
    if n == 34 and spk[:2] == b"\x51\x20":
        return "P2TR"
    if n > 0 and spk[0] == 0x6a:
        return "OP_RETURN"
    if n in (35, 67) and spk[-1] == 0xac:
        return "P2PK"
    return "OTHER"

def parse_tx(raw_hex: str) -> dict:
    b = bytes.fromhex(raw_hex)
    i = 0
    version = int.from_bytes(b[i:i+4], "little", signed=True); i += 4
    segwit = b[i] == 0x00 and b[i+1] == 0x01
    if segwit:
        i += 2
    n_in, i = read_varint(b, i)
    inputs = []
    for _ in range(n_in):
        prev_txid = b[i:i+32][::-1].hex(); i += 32
        vout = int.from_bytes(b[i:i+4], "little"); i += 4
        slen, i = read_varint(b, i)
        i += slen                      # skip scriptSig bytes
        seq = int.from_bytes(b[i:i+4], "little"); i += 4
        inputs.append({
            "prev_txid": prev_txid, "vout": vout, "sequence": hex(seq),
            "rbf_signaled": seq < 0xfffffffe,
            "coinbase": prev_txid == "00" * 32 and vout == 0xffffffff,
        })
    n_out, i = read_varint(b, i)
    outputs = []
    for _ in range(n_out):
        value = int.from_bytes(b[i:i+8], "little"); i += 8
        slen, i = read_varint(b, i)
        spk = b[i:i+slen]; i += slen
        outputs.append({"value_sat": value, "type": classify(spk), "script": spk.hex()})
    body_end = i
    witness = []
    if segwit:
        for _ in range(n_in):
            n_items, i = read_varint(b, i)
            items = []
            for _ in range(n_items):
                length, i = read_varint(b, i)
                items.append(b[i:i+length].hex()); i += length
            witness.append(items)
    locktime = int.from_bytes(b[i:i+4], "little")
    stripped = b[:4] + (b[6:body_end] if segwit else b[4:body_end]) + b[-4:]
    weight = len(stripped) * 3 + len(b)
    return {
        "version": version, "segwit": segwit, "locktime": locktime,
        "txid": dsha256(stripped)[::-1].hex(),
        "wtxid": dsha256(b)[::-1].hex(),
        "weight": weight, "vsize": math.ceil(weight / 4),
        "inputs": inputs, "outputs": outputs, "witness": witness,
    }

# Fee requires previous output values obtained separately:
def fee_sat(tx: dict, prev_values_sat: list) -> int:
    return sum(prev_values_sat) - sum(o["value_sat"] for o in tx["outputs"])
```

**Output** (illustrative structure, not a real transaction):

```text
{'version': 2, 'segwit': True, 'locktime': 0, 'txid': '<64 hex>', 'wtxid': '<64 hex>',
 'weight': 561, 'vsize': 141,
 'inputs': [{'prev_txid': '<64 hex>', 'vout': 1, 'sequence': '0xfffffffd', 'rbf_signaled': True, 'coinbase': False}],
 'outputs': [{'value_sat': 50000000, 'type': 'P2WPKH', ...}, {'value_sat': 29998590, 'type': 'P2WPKH', ...}], ...}
```

#### Decoding Ethereum Token Transfers and Fees (Python)

```python
TRANSFER_TOPIC = "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"

def decode_erc20_transfer(data_hex: str, decimals: int = 6):
    d = data_hex.removeprefix("0x")
    if d[:8] != "a9059cbb":
        raise ValueError("not an ERC-20 transfer(address,uint256) call")
    recipient = "0x" + d[8:72][-40:]          # last 20 bytes of the first word
    raw_amount = int(d[72:136], 16)           # second 32-byte word
    return recipient, raw_amount, raw_amount / 10**decimals

def fee_breakdown(gas_used, base_fee_gwei, max_fee_gwei, max_priority_gwei):
    effective = min(max_fee_gwei, base_fee_gwei + max_priority_gwei)
    total_gwei = gas_used * effective
    burned_gwei = gas_used * base_fee_gwei
    tip_gwei = total_gwei - burned_gwei
    to_eth = lambda g: f"{g / 1e9:.9f}"
    return {"effective_gwei": effective, "total_eth": to_eth(total_gwei),
            "burned_eth": to_eth(burned_gwei), "tip_eth": to_eth(tip_gwei)}

calldata = ("0x" + "a9059cbb" + "0" * 24
            + "1234567890abcdef1234567890abcdef12345678"
            + format(1_000_000, "064x"))
print(decode_erc20_transfer(calldata, decimals=6))
print(fee_breakdown(21_000, 20, 50, 2))
```

**Output:**

```text
('0x1234567890abcdef1234567890abcdef12345678', 1000000, 1.0)
{'effective_gwei': 22, 'total_eth': '0.000462000', 'burned_eth': '0.000420000', 'tip_eth': '0.000042000'}
```

The raw amount 1,000,000 with six decimals equals 1.0 token unit. Token decimals vary by contract (six for some stablecoins, eighteen for many others), so always read the decimals value from the token contract at the relevant block rather than assuming.

---

### Evidence Handling and Valuation

**Acquisition and documentation.**

- Record the data source (own node or third-party provider), client version, retrieval time in UTC, block height, block hash, transaction hash, and the raw serialized transaction.
- Cross-check key facts against at least one independent source, and re-verify block hash and confirmation status after any period during which a reorganization could occur.
- For Ethereum, preserve receipts, logs, and traces. For blob-related evidence, collect it before the retention window expires.
- Hash and store exported data sets, and keep a chain-of-custody log, because block explorers and analytics tools change labels and may remove or alter displayed data.

**Valuation and accounting.**

- Convert crypto amounts to fiat using a documented price source at the block timestamp, or at the relevant measurement date. State the source, the time convention, and the method (for example volume-weighted average price). Block timestamps are approximate and are not exact transaction creation times.
- Network fees are real costs. Bitcoin fees are the difference between input and output totals, and Ethereum fees are gas multiplied by effective gas price, including failed transactions. Reconstructions that ignore fees will not reconcile to wallet balances.
- Reporting frameworks differ. Under US GAAP, ASU 2023-08 requires fair value measurement for in-scope crypto assets for fiscal years beginning after December 15, 2024. Under IFRS, holdings are generally treated under IAS 38 (intangibles) or IAS 2 (inventory) depending on the holder's activities. Treatment of transaction fees (expense versus inclusion in cost) depends on the framework and the measurement model, so confirm with the applicable standard.

---

### Common Pitfalls

- Treating an address as an identity, or a cluster as a proven single owner. Clustering is inference and must be presented with its assumptions.
- Reading the Bitcoin txid in the wrong byte order, or comparing a wtxid to a txid.
- Assuming the largest or last Bitcoin output is the payment. Change detection is probabilistic.
- Computing a Bitcoin fee without retrieving the values of the spent outputs.
- Reading an Ethereum transaction's `value` field as the amount moved. Token transfers have zero ETH value, and internal calls move ETH without appearing as transactions.
- Ignoring failed Ethereum transactions, which cost gas and advance the nonce.
- Misreading token amounts because of decimals, or overlooking proxy contracts and upgradeable implementations.
- Assuming a plain-looking Ethereum EOA is still only an EOA after the introduction of delegation in type-4 transactions.
- Relying on unconfirmed or unfinalized transactions, which can be replaced (Bitcoin RBF) or reorganized away.
- Taking spoofed or zero-value transfer events as evidence of a genuine relationship between two addresses.

**Key Points**

- Bitcoin is a UTXO system: inputs reference prior outputs, change outputs are common, and the fee is implicit. Ethereum is an account system: transactions have an explicit sender, a nonce, and an explicit gas-based fee, and much value movement happens inside contract execution.
- Bitcoin output types (P2PKH, P2SH, P2WPKH, P2WSH, P2TR, OP_RETURN) differ in what they reveal and when, and Taproot reduces on-chain distinguishability.
- Ethereum has several transaction types. Type 4 (EIP-7702, live since May 2025) lets EOAs adopt contract code and complicates attribution, while type 3 supports blob data that expires.
- Sound conclusions require reconstructing all value-moving layers: transaction fields, internal calls, and event logs for Ethereum, and the full input and output context for Bitcoin.
- Every heuristic is probabilistic. Document assumptions, sources, block references, and the valuation method.

**Conclusion**

Bitcoin and Ethereum record value movement in different forms: Bitcoin as a graph of spent and created outputs, and Ethereum as a sequence of state changes triggered by signed messages and executed by smart contracts. Investigators and forensic accountants who can parse raw transactions, interpret script and calldata, compute fees and burn exactly, and distinguish what is proven by the protocol from what is inferred by heuristics can produce analyses that withstand scrutiny. Both networks continue to evolve through protocol upgrades and client policy changes, so analysis should always state the date, software, and block context in which the evidence was gathered.

**Related Topics**

- Blockchain address clustering and entity attribution methodology
- CoinJoin, mixers, and privacy-preserving transaction analysis
- Lightning Network and off-chain payment forensics
- Smart contract execution traces and event log analysis
- ERC-4337 account abstraction and EIP-7702 delegation forensics
- Layer 2 rollups, bridges, and cross-chain tracing
- Stablecoin issuer controls and freeze mechanisms
- Exchange deposit-address analysis and Travel Rule data
- Blockchain analytics tools and evidentiary standards
- Cryptoasset valuation, cost basis, and financial reporting standards
- Seizure, custody, and chain-of-custody practices for digital assets