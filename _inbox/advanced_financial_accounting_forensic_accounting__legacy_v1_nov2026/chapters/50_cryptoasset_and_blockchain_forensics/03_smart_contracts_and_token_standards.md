## Smart Contracts and Token Standards


### Scope and Forensic Relevance

A **smart contract** is program code deployed to a blockchain address. It executes deterministically when triggered by a transaction or by another contract, and it maintains persistent state. A **token standard** is a published interface specification (for Ethereum, an ERC, or Ethereum Request for Comments) that defines the functions and events a token contract must expose so wallets, exchanges, and analytics tools can handle it uniformly.

For forensic accountants, smart contracts are central for four reasons:

1. **Most value movement is contract-mediated.** Stablecoins, wrapped assets, NFTs, DEX swaps, lending positions, and bridges are all contract state changes rather than native-coin transfers.
2. **Ledger entries must be reconstructed from events and state.** A balance, a mint, or a burn is a contract-defined concept, not a protocol-level one.
3. **Contracts embed control.** Owner privileges, blacklists, upgrade keys, and fee switches determine who can legitimately or illegitimately alter value.
4. **Contracts enable fraud schemes.** These include rug pulls, honeypots, approval drainers, wash trading, and oracle manipulation, each of which leaves distinct on-chain evidence.

**Key Points**

- Native-coin transfers and token transfers are recorded differently. Tokens exist only as numbers inside a contract's storage.
- Event logs are convenient evidence but can be forged by malicious contracts. Contract state is authoritative.
- Standards define interfaces, not behavior. Non-compliant or hostile implementations are common.
- Accounting treatment depends on the token's legal and economic characteristics, not just its technical standard.

### Smart Contract Fundamentals

#### Accounts, Transactions, and the EVM

The **Ethereum Virtual Machine (EVM)** is the deterministic runtime that executes contract bytecode on Ethereum and EVM-compatible chains (Polygon, BNB Chain, Arbitrum, Optimism, Base, Avalanche C-Chain, and others). Ethereum has two account types:

| Account Type | Controlled By | Has Code | Has Storage | Can Initiate Transactions |
| --- | --- | --- | --- | --- |
| Externally Owned Account (EOA) | Private key | No | No | Yes |
| Contract Account | Its own code | Yes | Yes | No (only responds to calls) |

Every transaction originates from an EOA. A single top-level transaction can trigger a chain of internal calls across many contracts. Key transaction fields of forensic value are `from`, `to` (null for contract creation), `value`, `input` (calldata), `nonce`, `gasUsed`, `effectiveGasPrice`, `status` (1 success, 0 revert), and `logs`.

Transaction fee in an EIP-1559 environment:

$$\text{Fee}_{wei} = \text{gasUsed} \times \text{effectiveGasPrice}, \quad \text{effectiveGasPrice} = \text{baseFee} + \text{priorityFee}$$

Reverted transactions still consume gas and are recorded, but their logs and state changes are discarded. A failed transaction therefore evidences intent or attempt, never a completed transfer.

#### Contract Lifecycle and Deployment

- **CREATE**: The contract address is derived from the deployer address and its nonce.
- **CREATE2**: The address is derived from deployer, a salt, and the init-code hash. This allows pre-computed ("counterfactual") addresses and is used by factories and by actors who want predictable addresses.
- **Self-destruction**: Since the Cancun upgrade (EIP-6780), `SELFDESTRUCT` no longer deletes code and storage except when executed in the same transaction as creation. Older chain history may still contain fully destroyed contracts. [Behavior can vary by chain and fork.]
- **Creation transaction**: The `to` field is empty and the receipt contains `contractAddress`. This transaction identifies the deployer, which is often the first attribution anchor.

#### Calldata, ABI, and Function Selectors

The **Application Binary Interface (ABI)** describes how to encode function calls and decode results. The first four bytes of calldata are the **function selector**, the first four bytes of `keccak256` of the canonical signature. Selectors let an investigator interpret a transaction even when the contract source is unverified.

| Signature | Selector | Forensic Meaning |
| --- | --- | --- |
| `transfer(address,uint256)` | `0xa9059cbb` | Direct token transfer |
| `approve(address,uint256)` | `0x095ea7b3` | Grants spending allowance |
| `transferFrom(address,address,uint256)` | `0x23b872dd` | Spender moves tokens on holder's behalf |
| `balanceOf(address)` | `0x70a08231` | Balance query (read-only) |
| `totalSupply()` | `0x18160ddd` | Supply query |
| `mint(address,uint256)` | `0x40c10f19` | Creates new tokens (common signature) |
| `setApprovalForAll(address,bool)` | `0xa22cb465` | NFT blanket operator approval |
| `safeTransferFrom(address,address,uint256)` | `0x42842e0e` | ERC-721 transfer |
| `permit(address,address,uint256,uint256,uint8,bytes32,bytes32)` | `0xd505accf` | Gasless allowance via signature |

#### Events and Logs

**Events** are structured log entries written to the transaction receipt. Each log contains the emitting contract address, up to four **topics** (topic 0 is the keccak256 hash of the event signature, remaining topics are `indexed` parameters), and a `data` field for non-indexed parameters.

| Event | Topic 0 |
| --- | --- |
| `Transfer(address,address,uint256)` | `0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef` |
| `Approval(address,address,uint256)` | `0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925` |
| `TransferSingle(address,address,address,uint256,uint256)` (ERC-1155) | `0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62` |
| `TransferBatch(address,address,address,uint256[],uint256[])` (ERC-1155) | `0x4a39dc06d4c0dbc64b70af90fd698a233a518aa5d07e595d983b8c0526c8f7fb` |

ERC-20 and ERC-721 share the same `Transfer` signature. They are distinguished by topic count: ERC-20 has 3 topics (value in `data`), while ERC-721 has 4 topics (`tokenId` indexed, empty `data`). Misclassifying these in a data pipeline can corrupt balances.

**Mint and burn conventions**: A mint is conventionally a `Transfer` from the zero address (`0x000…000`). A burn is a `Transfer` to the zero address or to a "dead" address such as `0x000…dEaD`. Burned-to-dead-address tokens remain in circulating `totalSupply` unless the contract decrements supply, which matters for supply reconciliation.

#### Storage and State

Contract state lives in 32-byte storage slots. Solidity stores a `mapping` value at:

$$\text{slot}(k) = \text{keccak256}\big(\text{pad}_{32}(k) \,\|\, \text{pad}_{32}(p)\big)$$

where $k$ is the key (for example, a holder address) and $p$ is the mapping's declared slot position. For an ERC-20 `balances` mapping at slot $p$, the holder's raw balance can be read directly with `eth_getStorageAt` at a historical block. This is useful when events are suspect or incomplete, though slot layouts differ between implementations.

#### Internal Transactions and Traces

Native-currency transfers made by contracts (for example, a DEX paying ETH out to a user) do not appear as top-level transactions. They appear only in **execution traces** (`debug_traceTransaction`, `trace_transaction`, or provider "internal transactions" tables). Any ETH-flow analysis that ignores traces will understate or miss flows. Trace availability depends on node type and provider, and archive nodes are generally needed for deep history.

#### Proxy Patterns and Upgradeability

A **proxy contract** stores state and forwards calls via `delegatecall` to a separate **implementation** contract that holds the logic. `delegatecall` runs the implementation's code in the proxy's storage context. Consequently:

- The token's address and holder balances stay constant while behavior can be changed by repointing the proxy to a new implementation.
- Whoever holds the **admin** or **upgrade** role can change token behavior, including adding minting or transfer restrictions.

Standard storage locations (EIP-1967):

| Slot Purpose | Slot |
| --- | --- |
| Implementation address | `0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc` |
| Admin address | `0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103` |
| Beacon address | `0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50` |

Related patterns include the minimal proxy / clone (ERC-1167, common for factory-deployed wallets and tokens), Transparent and UUPS proxies, and the Diamond pattern (ERC-2535, multiple implementation "facets").

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="13">
<title>Upgradeable Proxy Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Upgradeable Proxy Architecture (svg_diagram)</text>
<rect x="25" y="140" width="130" height="64" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.5" />
<text x="90" y="168" text-anchor="middle" fill="#111111">User / EOA</text>
<text x="90" y="187" text-anchor="middle" fill="#111111" font-size="11">calls token address</text>
<line x1="155" y1="172" x2="225" y2="172" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="228" y="85" width="240" height="175" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="348" y="108" text-anchor="middle" font-weight="bold" fill="#111111">Proxy Contract (holds state)</text>
<text x="244" y="135" fill="#111111" font-size="12">balances[holder] = raw amount</text>
<text x="244" y="157" fill="#111111" font-size="12">totalSupply, allowances</text>
<text x="244" y="179" fill="#111111" font-size="12">EIP-1967 implementation slot</text>
<text x="244" y="201" fill="#111111" font-size="12">EIP-1967 admin slot</text>
<text x="244" y="235" fill="#111111" font-size="11">Token address and balances persist</text>
<text x="244" y="250" fill="#111111" font-size="11">across logic upgrades</text>
<rect x="560" y="60" width="175" height="72" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="1.5" />
<text x="647" y="88" text-anchor="middle" fill="#111111" font-weight="bold">Implementation V1</text>
<text x="647" y="108" text-anchor="middle" fill="#111111" font-size="11">original transfer / mint logic</text>
<rect x="560" y="200" width="175" height="72" rx="8" fill="#fde8e8" stroke="#b00020" stroke-width="1.5" />
<text x="647" y="228" text-anchor="middle" fill="#111111" font-weight="bold">Implementation V2</text>
<text x="647" y="248" text-anchor="middle" fill="#111111" font-size="11">changed logic (e.g., new mint role)</text>
<line x1="468" y1="120" x2="556" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="500" y="98" fill="#111111" font-size="11">delegatecall</text>
<line x1="468" y1="215" x2="556" y2="232" stroke="#b00020" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="470" y="258" fill="#b00020" font-size="11">after upgradeTo()</text>
<rect x="228" y="296" width="240" height="44" rx="8" fill="#f3e8ff" stroke="#6a1b9a" stroke-width="1.5" />
<text x="348" y="323" text-anchor="middle" fill="#111111" font-size="12">Admin / Multisig / Timelock</text>
<line x1="348" y1="296" x2="348" y2="263" stroke="#6a1b9a" stroke-width="1.5" marker-end="url(#arr)" />
<text x="356" y="282" fill="#111111" font-size="11">Upgraded event</text>
</svg>

**Key Points**

- Always check whether a token address is a proxy before analyzing its source code. The verified code at the proxy address may be only the proxy shell.
- Reconstruct the upgrade history from `Upgraded(address)` and `AdminChanged(address,address)` events.
- An upgrade is a point-in-time change in a token's controls and should be documented as a material event in an investigation timeline.

### Token Standards

#### Fungible Tokens: ERC-20

**ERC-20** is the dominant fungible token interface. Each unit is interchangeable, and the contract keeps a `balances` mapping and an `allowances` mapping.

| Element | Signature | Notes |
| --- | --- | --- |
| Function | `totalSupply() → uint256` | Total units, raw integer |
| Function | `balanceOf(address) → uint256` | Holder balance |
| Function | `transfer(address,uint256) → bool` | Sender moves own tokens |
| Function | `approve(address,uint256) → bool` | Sets spender allowance |
| Function | `allowance(address,address) → uint256` | Reads allowance |
| Function | `transferFrom(address,address,uint256) → bool` | Spender moves holder's tokens |
| Event | `Transfer(address indexed,address indexed,uint256)` | Emitted on transfers, mints, burns |
| Event | `Approval(address indexed,address indexed,uint256)` | Emitted on allowance changes |
| Optional | `name()`, `symbol()`, `decimals()` | Display metadata |

**Decimals.** Balances are stored as integers. The human-readable amount is:

$$\text{Amount}_{human} = \frac{\text{Amount}_{raw}}{10^{\text{decimals}}}$$

Example: USDC uses 6 decimals, so a raw value of `1250000000` equals 1,250.000000 USDC. Most tokens use 18 decimals, while USDT and USDC use 6. Applying the wrong decimals produces order-of-magnitude valuation errors.

**Known non-conformities and quirks that affect evidence:**

- **Missing return value**: Some early tokens (notably USDT on Ethereum) do not return a boolean from `transfer`. Strictly typed decoders may fail.
- **Fee-on-transfer (tax) tokens**: The recipient receives less than the `value` in calldata. If $f$ is the fee rate, received amount $= \text{sent} \times (1 - f)$. Event values may reflect the gross or net amount depending on implementation.
- **Rebasing tokens**: Holder balances change without `Transfer` events, because balances are derived from an internal shares value and an index. Event-only reconstruction fails and must use `balanceOf` at specific blocks.
- **Allowance race and unlimited approvals**: `approve(spender, 2^256 - 1)` is a common pattern that gives indefinite spending power and is a key exposure vector in drainer schemes.
- **Forged events**: A hostile contract can emit `Transfer` events without altering any balance, so a token appearing in a wallet's event history is not proof of ownership.
- **Pausable and blacklist hooks**: Transfers can revert or be selectively blocked.

#### Gasless Approvals: ERC-2612 Permit

**ERC-2612** adds `permit`, which sets an allowance from an off-chain EIP-712 signed message. The signer does not send an on-chain approval transaction. The spender (or anyone) submits the signature. Forensically, a drained wallet may show no `approve` transaction from the victim, only a `permit` call in a transaction sent by the attacker, followed by `transferFrom`. Investigators must therefore search for `permit` calls and `Approval` events, not just victim-originated transactions.

#### ERC-777 and Hooks

**ERC-777** introduces sender and recipient hooks (`tokensToSend`, `tokensReceived`) that execute arbitrary code during transfers. This has enabled reentrancy exploits. It remains backward compatible with ERC-20 and emits `Sent`, `Minted`, and `Burned` events in addition to `Transfer`. Adoption has been limited, but legacy tokens may still use it.

#### Non-Fungible Tokens: ERC-721 and ERC-1155

| Feature | ERC-721 | ERC-1155 |
| --- | --- | --- |
| Token model | One unique `tokenId` per token | Multiple IDs, each with a quantity (fungible, semi-fungible, or unique) |
| Ownership query | `ownerOf(tokenId)` | `balanceOf(account, id)` |
| Approvals | Per-token `approve` and operator `setApprovalForAll` | Operator `setApprovalForAll` only |
| Transfer events | `Transfer` (4 topics) | `TransferSingle`, `TransferBatch` |
| Batch transfers | Not native | Native |
| Interface ID (ERC-165) | `0x80ac58cd` | `0xd9b67a26` |

Related standards: **ERC-165** (interface detection, ID `0x01ffc9a7`), **ERC-2981** (royalty information, ID `0x2a55205a`; royalties are advisory and not enforced at protocol level), **ERC-4907** (rentable NFTs with a `user` role distinct from owner), and **ERC-6551** (token-bound accounts, which let an NFT own assets via an associated smart account).

NFT-specific forensic issues:

- **Metadata is off-chain or mutable**: `tokenURI` may point to IPFS or an HTTP server. Changed metadata changes what a token "is" without any on-chain transfer.
- **Wash trading**: Repeated sales between controlled wallets inflate price history. Indicators include circular transfers, funding of buyer wallets by the seller, and sale prices unrelated to prior comparable trades.
- **Blanket approvals**: A single `setApprovalForAll(operator, true)` lets the operator move every NFT in the collection, which is the main phishing exposure.
- **Marketplace settlement**: Sales are executed by marketplace contracts. Price paid, royalty, and marketplace fee appear as separate transfers or internal calls and must be reconciled to the sale record.

#### Vault and Yield-Bearing Standards

**ERC-4626** standardizes tokenized vaults. Depositors receive **shares** representing a pro-rata claim on underlying assets:

$$\text{Assets}_{claim} = \text{Shares} \times \frac{\text{totalAssets}}{\text{totalSupply}}$$

The share price is $\text{totalAssets}/\text{totalSupply}$. It rises as yield accrues, so a holder's share count may remain constant while their claim grows, with no transfer events marking the accrual. Lending receipt tokens follow related models: some protocols use rebasing receipt tokens whose balances grow, while others use exchange-rate receipt tokens whose balances are fixed and whose redemption value rises.

#### Permissioned and Security Token Standards

Security-token standards add compliance controls to ERC-20-like behavior:

- **ERC-1400 family** (partitioned balances, document management, controller operations).
- **ERC-3643 (T-REX)**: transfers succeed only if an on-chain identity registry confirms recipient eligibility.
- **ERC-1404**: simple transfer-restriction codes.

These matter because transfer restrictions, forced transfers by a controller role, and recovery functions are legitimate in regulated tokens but are red flags in a token marketed as unrestricted.

#### Non-EVM and Bitcoin-Layer Token Models

| Ecosystem | Token Mechanism | Forensic Note |
| --- | --- | --- |
| TRON | TRC-20 (ERC-20-like), heavy USDT usage | Events and traces differ in tooling; TRON is a major chain for stablecoin transfers in illicit-finance reporting [verify current figures per source] |
| BNB Chain | BEP-20 (ERC-20-compatible) | Same decoding as ERC-20; DEX tax tokens are common |
| Solana | SPL Token and Token-2022 programs | Balances live in separate **token accounts** (often associated token accounts) owned by wallets; Token-2022 extensions include transfer fees, confidential transfers, and permanent delegate |
| Bitcoin | Ordinals (inscriptions), BRC-20, Runes | Token state is derived by off-chain indexer rules over transactions, so different indexers may disagree [Inference: reconciliation between indexers is needed in evidence work] |

#### Identifying a Token Standard

| Observation | Likely Standard |
| --- | --- |
| `Transfer` log with 3 topics, value in data | ERC-20 |
| `Transfer` log with 4 topics | ERC-721 |
| `TransferSingle` / `TransferBatch` logs | ERC-1155 |
| `supportsInterface(0x80ac58cd)` returns true | ERC-721 |
| `deposit`/`withdraw`/`convertToShares` functions | ERC-4626 |
| `permit` + `nonces` + `DOMAIN_SEPARATOR` | ERC-2612 |
| `Sent`/`Minted` events | ERC-777 |

### Stablecoins and Issuer Controls

Fiat-backed stablecoins on EVM chains are generally ERC-20 contracts with issuer-controlled privileges, typically including a **blacklist/freeze** function, **pause**, **mint/burn** restricted to authorized roles, and sometimes the ability to **destroy blacklisted funds**. Their transaction logs therefore carry evidence of issuer actions (for example, blacklist events) that can be correlated with law-enforcement requests or sanctions designations. Issuer freezing capability is a practical asset-recovery lever. Whether and how it is exercised depends on the issuer's policies and legal process.

Regulatory framing varies by jurisdiction. Examples include the EU's Markets in Crypto-Assets Regulation (MiCA), which distinguishes asset-referenced tokens, e-money tokens, and other crypto-assets, and U.S. stablecoin legislation enacted in 2025 [verify current status and implementing rules]. FATF recommendations extend AML/CFT obligations, including the "travel rule," to virtual asset service providers.

### Reading and Reconstructing Evidence

#### Extracting ERC-20 Transfers

**Example** (Python, `web3.py`; API details such as hex formatting differ across library versions):

```python
from web3 import Web3

w3 = Web3(Web3.HTTPProvider(RPC_URL))  # use an archive-capable provider for deep history

TRANSFER_TOPIC = "0x" + Web3.keccak(text="Transfer(address,address,uint256)").hex().removeprefix("0x")
TOKEN = Web3.to_checksum_address("0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48")  # USDC (mainnet)
DECIMALS = 6

logs = w3.eth.get_logs({
    "fromBlock": 19_000_000,
    "toBlock":   19_000_100,      # providers cap block ranges; chunk large queries
    "address":   TOKEN,
    "topics":    [TRANSFER_TOPIC],
})

for lg in logs:
    if len(lg["topics"]) != 3:     # skip ERC-721-style Transfer logs
        continue
    sender   = Web3.to_checksum_address(lg["topics"][1][-20:])
    receiver = Web3.to_checksum_address(lg["topics"][2][-20:])
    raw      = int.from_bytes(lg["data"], "big")
    print(lg["blockNumber"], lg["transactionHash"].hex(), sender, receiver, raw / 10**DECIMALS)
```

**Output** (illustrative format, not actual data):

```text
19000012 0x8f3c…a1 0xAbc…111 0xDef…222 250000.0
19000047 0x21be…9d 0xDef…222 0x123…333 249750.0
```

#### Reconstructing a Wallet's Token Balance (SQL)

**Example** (Google BigQuery public Ethereum dataset; column types and addresses in lowercase):

```sql
WITH flows AS (
  SELECT
    block_number, log_index, block_timestamp, transaction_hash,
    (CASE WHEN to_address   = @wallet THEN SAFE_CAST(value AS BIGNUMERIC) ELSE 0 END)
  - (CASE WHEN from_address = @wallet THEN SAFE_CAST(value AS BIGNUMERIC) ELSE 0 END) AS delta_raw
  FROM `bigquery-public-data.crypto_ethereum.token_transfers`
  WHERE token_address = @token
    AND (to_address = @wallet OR from_address = @wallet)
)
SELECT *,
  SUM(delta_raw) OVER (ORDER BY block_number, log_index) / POW(10, @decimals) AS running_balance
FROM flows
ORDER BY block_number, log_index;
```

The two-term `delta_raw` handles self-transfers correctly, since a self-transfer nets to zero. Ordering by `block_number` then `log_index` preserves intra-block sequence.

#### Supply and Balance Integrity Checks

For a well-behaved fixed-decimal token, supply reconciles as:

$$\text{totalSupply}_t = \sum_{\text{mints}\le t} v - \sum_{\text{burns}\le t} v \quad\text{and}\quad \sum_{a} B_{a,t} = \text{totalSupply}_t$$

A mismatch between event-derived supply and on-chain `totalSupply()` at the same block indicates rebasing, hidden minting without events, fee mechanics, forged events, or decoding errors. Each possibility should be investigated.

#### Verifying State Directly

1. Call `balanceOf(holder)` and `totalSupply()` at the specific historical block (`eth_call` with a block parameter).
2. Read proxy slots with `eth_getStorageAt` to confirm the active implementation at that block.
3. Compare verified source code, constructor arguments, and compiler metadata against the deployed bytecode.

### Fraud and Abuse Patterns

| Pattern | Contract Mechanism | Evidence to Collect |
| --- | --- | --- |
| **Rug pull (liquidity removal)** | Deployer removes liquidity from DEX pool, or holds LP tokens unlocked | `Burn`/`Remove Liquidity` events, LP token holder and lock status, deployer funding trail |
| **Hidden mint / supply inflation** | Owner-only `mint` or upgrade adds mint; minted tokens dumped | `Transfer` from zero address, selectors, supply vs. disclosed cap |
| **Honeypot** | Sell path reverts or taxes near 100%, whitelist-only selling | Reverted sell transactions by non-insiders, tax setter calls, blacklist events |
| **Approval drainer** | Victim signs `approve`, `setApprovalForAll`, or `permit` for attacker contract | Allowance events, `permit` calls, sweep transactions, drainer contract reuse |
| **Address poisoning** | Zero-value or dust `transferFrom` creates lookalike addresses in history | Zero-value `Transfer` events, vanity-matching addresses |
| **NFT wash trading** | Self-dealing sales to inflate prices or farm rewards | Circular trades, common funding source, price/volume anomalies |
| **Oracle / flash-loan manipulation** | Borrow large liquidity in one transaction to distort price, extract value | Single-transaction trace with flash loan, swap, and repayment |
| **Reentrancy** | External call before state update lets attacker re-enter | Repeated nested calls in trace, balance drained in one transaction |
| **Malicious upgrade** | Admin key repoints proxy to new logic | `Upgraded` event, admin key custody, timelock absence |
| **Mixer or bridge layering** | Value passes through privacy contracts or cross-chain bridges | Deposit/withdraw events, bridge message IDs, timing and amount correlation |

#### Recognizable Privileged Functions

The following snippets show patterns a reviewer should flag. Their presence is not proof of fraud, since legitimate projects use some of them. The risk depends on who controls the key and what disclosures were made.

```solidity
function mint(address to, uint256 amount) external onlyOwner { _mint(to, amount); }

function setTaxes(uint256 buyTax, uint256 sellTax) external onlyOwner {
    // no upper bound check -> sellTax can be set to 100%
    _buyTax = buyTax; _sellTax = sellTax;
}

function _update(address from, address to, uint256 value) internal override {
    require(!_blacklist[from] && !_blacklist[to], "blocked");
    super._update(from, to, value);
}
```

| Control | Questions for the Investigator |
| --- | --- |
| Owner / admin role | Is it an EOA, multisig, or timelock? Was ownership renounced (`OwnershipTransferred` to zero address)? |
| Mint authority | Is there a documented cap? Did supply exceed the stated cap? |
| Fee / tax setters | Are limits enforced in code? Were rates changed after liquidity was added? |
| Blacklist / pause | Who used it, against whom, and when relative to insider sales? |
| Upgrade authority | Is there a timelock? Did the implementation change near liquidity events? |
| LP token custody | Locked in a time-lock contract or held by deployer? |

#### Constant-Product DEX Pricing

Many pools follow the constant-product invariant $x \cdot y = k$. For a swap of $\Delta x$ units of token X into the pool with fee rate $\phi$, the output of token Y is:

$$\Delta y = \frac{y \cdot \Delta x (1-\phi)}{x + \Delta x (1-\phi)}$$

This formula is needed to reconstruct realizable prices, estimate price impact, and test whether a claimed sale price was plausible given pool depth.

### Accounting and Valuation Considerations

#### Recognition and Measurement Frameworks

| Framework | Relevant Guidance | Practical Effect |
| --- | --- | --- |
| U.S. GAAP | ASU 2023-08 (ASC 350-60), fair value measurement for in-scope crypto assets; effective for fiscal years beginning after December 15, 2024, early adoption permitted | In-scope assets measured at fair value each reporting date with changes in net income |
| U.S. GAAP (out of scope assets) | ASC 350-30 intangible asset model | Cost less impairment; no upward revaluation |
| IFRS | IAS 38 (intangible assets) or IAS 2 (inventory) per the IFRS Interpretations Committee's 2019 agenda decision on cryptocurrencies | Cost model or revaluation model (revaluation requires an active market); inventory at lower of cost and net realizable value for ordinary-course dealers |

ASU 2023-08 scope requires that the asset meets the intangible-asset definition; does not give the holder enforceable rights to underlying goods, services, or other assets; resides on a distributed ledger secured by cryptography; is fungible; and is not created or issued by the reporting entity or its related parties. Consequences:

- **NFTs** (non-fungible) generally fall outside the fair value model.
- **Stablecoins and tokens with redemption claims** may fall outside it because holders may have enforceable claims. [Judgment-dependent; confirm against the specific contract terms and issuer documentation.]
- **Receipt tokens** (vault shares, LP tokens, liquid staking tokens) require case-by-case analysis of the rights they convey.
- **Self-issued tokens** are excluded and follow other guidance.

Fair value follows the ASC 820 hierarchy. Quoted prices in an active principal market are Level 1. Thinly traded tokens often require Level 2 or Level 3 inputs, and a blockage discount for large positions is not permitted. Pool-derived prices from shallow AMM liquidity are highly sensitive to manipulation, so a forensic valuation should test depth and trade history before relying on a quoted price.

#### Fee Treatment

Gas fees are paid in the native coin. Whether they are capitalized into the cost of the acquired token or expensed is a policy and jurisdiction question, and treatment can vary. Forensic reconstructions should compute fees per transaction from `gasUsed × effectiveGasPrice`, convert at the block-time rate, and disclose the method.

#### Receipt-Token Accounting Example

**Example**: An entity deposits 1,000,000 USDC into an ERC-4626 vault when the share price is 1.02 USDC.

$$\text{Shares} = \frac{1{,}000{,}000}{1.02} \approx 980{,}392.16$$

At the next reporting date the share price is 1.05:

$$\text{Claim} = 980{,}392.16 \times 1.05 \approx 1{,}029{,}411.76 \text{ USDC}$$

The $29,411.76 increase is an unrealized gain only if the vault shares are measured at fair value (or if the arrangement is accounted for as a financial instrument under other guidance). No `Transfer` event records this accrual, because it arises from the share-price formula and would be missed by an event-only ledger.

#### Basis Tracking for Fungible Tokens

Fungible tokens in a pooled address cannot be distinguished at the unit level on-chain, so cost-basis and tracing conclusions depend on a chosen method: FIFO, LIFO, HIFO, specific identification (where permitted), or, for tracing mixed funds, rules such as lowest intermediate balance or pro-rata allocation. The method must be stated, applied consistently, and disclosed, because different methods yield different results from identical on-chain facts.

### Worked Example: Liquidity-Removal Scheme

**Scenario (hypothetical)**: A deployer creates token MOONX (18 decimals, 1,000,000,000 supply) and seeds a constant-product pool with 400,000,000 MOONX and 50 ETH, giving $k = 2 \times 10^{10}$ in whole units. The deployer holds the remaining 600,000,000 MOONX. Fees are ignored for clarity.

**Step 1: Investors buy.** Investors in aggregate swap 150 ETH into the pool. The pool's ETH reserve becomes 200, so the MOONX reserve is:

$$x = \frac{2\times10^{10}}{200} = 100{,}000{,}000$$

Investors received $400{,}000{,}000 - 100{,}000{,}000 = 300{,}000{,}000$ MOONX.

**Step 2: Deployer sells.** The deployer swaps 600,000,000 MOONX into the pool. The MOONX reserve becomes 700,000,000 and the ETH reserve becomes:

$$y = \frac{2\times10^{10}}{700{,}000{,}000} \approx 28.571$$

ETH received by deployer: $200 - 28.571 = 171.429$ ETH.

**Step 3: Quantify.**

| Item | ETH |
| --- | --- |
| Investor purchases (inflow to pool) | 150.000 |
| Deployer seed capital | 50.000 |
| Deployer extraction | 171.429 |
| Deployer net gain (171.429 − 50.000) | 121.429 |
| Remaining pool ETH | 28.571 |

If investors then sold all 300,000,000 MOONX into the pool (reserves 700,000,000 / 28.571), the MOONX reserve becomes 1,000,000,000 and ETH reserve 20, so they recover 8.571 ETH. Their loss is $150 - 8.571 = 141.429$ ETH. This equals the deployer's net gain (121.429) plus 20 ETH stranded in the pool, which reconciles the flows.

At an assumed ETH price of $3,000 on the extraction date, the deployer's net gain is about $364,286. This figure is illustrative and requires a sourced price at the relevant timestamp in a real engagement.

**Evidence to collect**: contract creation transaction and deployer; initial liquidity transaction; swap logs from the pool; the deployer's sell transaction and its trace; ETH movement from the deployer to downstream wallets or exchange deposit addresses; funding sources of the deployer wallet; any social or marketing statements regarding liquidity locks or ownership renunciation.

### Forensic Workflow

```mermaid
flowchart TD
    A["Identify token contract address and chain"] --> B["Verify source code, ABI and deployer"]
    B --> C{"Proxy contract?"}
    C -- "Yes" --> D["Read EIP-1967 slots and Upgraded events"]
    C -- "No" --> E["Review privileged functions and roles"]
    D --> E
    E --> F["Extract Transfer, Mint, Burn, Approval logs"]
    F --> G["Rebuild balances and supply; compare with balanceOf and totalSupply"]
    G --> H["Add traces for internal ETH flows and DEX swaps"]
    H --> I["Attribute addresses and map to entities"]
    I --> J["Value at transaction dates with documented sources"]
    J --> K["Hash datasets, record queries, report with limitations"]
```

### Evidence Standards and Limitations

- **Finality**: On Ethereum proof-of-stake, a block is typically considered finalized after about two epochs (roughly 12.8 minutes). Pre-finality data can be reorganized, so evidence should be pulled from finalized blocks. [Behavior may vary on other chains.]
- **Reproducibility**: Record node/provider, block numbers, query text, library versions, and retrieval timestamps. Cross-check critical data with a second independent provider.
- **Attribution is probabilistic**: Heuristics such as common funding source or timing correlation support but do not prove common control. [Inference: confidence levels should be stated explicitly.]
- **Labeling data**: Third-party address labels can be wrong or stale and should be treated as leads, not conclusions.
- **Legal developments**: Sanctions and enforcement involving smart contracts have been contested. For example, U.S. Treasury sanctioned the Tornado Cash contracts in 2022, a federal appeals court later held that certain immutable contracts did not qualify as sanctionable "property," and the designation was subsequently removed in 2025 [verify current status]. Investigators should confirm the legal status of any contract or address at the relevant date.
- **Chain and tool variance**: Event semantics, trace formats, and standard adoption differ across chains and clients, so behavior may vary and decoders should be validated against known transactions.

**Conclusion**

Smart contracts define what a token is, who can change it, and how its balances move. Token standards give investigators a common decoding vocabulary, but non-conforming implementations, forged events, proxies, and privileged functions mean the contract's actual code and state must be verified rather than assumed. A defensible reconstruction combines event logs, traces, direct state reads, and DEX mechanics, then applies a documented valuation and accounting method suited to the asset's legal and economic characteristics.

**Related Topics**

- Execution trace analysis and internal transaction reconstruction
- Address clustering and attribution heuristics
- DeFi protocol forensics (AMMs, lending markets, flash loans, oracle manipulation)
- Cross-chain bridge tracing and message verification
- Mixers, privacy protocols, and chain-hopping analysis
- NFT market integrity and wash-trade detection
- Smart contract code review and audit report interpretation
- Fair value measurement and valuation of illiquid tokens
- Tracing methodologies for commingled funds (FIFO, LIFO, lowest intermediate balance)
- Blockchain evidence handling, chain of custody, and expert reporting