## Wallets, Exchanges, and Custody Models


### Scope and Forensic Relevance

A **wallet** is software, hardware, or a smart contract that manages cryptographic keys and constructs and signs transactions. It does not "contain" coins, because assets exist only as entries on a distributed ledger, and the wallet holds the credentials that authorize spending them. A **cryptoasset exchange** is a platform that matches buyers and sellers or converts one asset into another. It is either **centralized** (operator-controlled accounts and order books) or **decentralized** (smart contract pools, with no operator holding customer assets). A **custody model** is the arrangement that determines who controls the private keys and who holds legal title and the beneficial interest in the assets.

For forensic and financial accountants, these three concepts determine the assertions an examiner can test:

1. **Existence and control.** Does the entity actually control the keys to the assets it reports?
2. **Rights and obligations.** Are the assets owned, held on behalf of customers, or pledged or lent out?
3. **Completeness.** Are all addresses, accounts, and venues identified?
4. **Valuation and cut-off.** Which price source, principal market, and block timestamp apply?
5. **Attribution.** Which person or entity stands behind an address, and how confident is the conclusion?

**Key Points**

- Control of a private key is the technical basis for control of an asset, but it is not the same as legal title. Terms of service, custody agreements, and insolvency law determine ownership.
- Trades on a centralized exchange occur in the operator's private database, not on the blockchain. On-chain data shows only deposits, sweeps, and withdrawals.
- An address on its own does not reveal whether it is a single-key wallet, a multisignature wallet, an MPC wallet, a smart contract wallet, or an exchange deposit address.
- Exchange failures (Mt. Gox, QuadrigaCX, FTX, Celsius) show that reported balances can diverge from reserves, and that customer ledgers must be reconciled independently to blockchain evidence.

### Cryptographic Foundations of Control

#### Keys, Addresses, and Signing

A **private key** is a secret number. The corresponding **public key** is derived by elliptic-curve multiplication, and an **address** is a hash-derived identifier of the public key (or of a spending script). A **digital signature** proves knowledge of the private key without revealing it.

| Ecosystem | Signature Scheme | Address Derivation |
| --- | --- | --- |
| Bitcoin (legacy and SegWit v0) | ECDSA on secp256k1 | Hash of public key (HASH160) or script, encoded in Base58Check or Bech32 |
| Bitcoin (Taproot) | Schnorr on secp256k1 | Tweaked x-only public key, Bech32m |
| Ethereum and EVM chains | ECDSA on secp256k1 | Last 20 bytes of keccak256 of the public key |
| Solana | Ed25519 | Address is the public key itself (Base58) |
| TRON | ECDSA on secp256k1 | EVM-style hash, prefixed and Base58Check-encoded (starting with `T`) |

$$\text{Addr}_{ETH} = \text{last}_{20\text{ bytes}}\big(\text{keccak256}(X \,\|\, Y)\big)$$

where $X$ and $Y$ are the 32-byte coordinates of the uncompressed public key. For legacy Bitcoin pay-to-public-key-hash addresses:

$$\text{P2PKH} = \text{Base58Check}\big(\text{0x00} \,\|\, \text{RIPEMD160}(\text{SHA256}(K_{pub}))\big)$$

Bitcoin address types and their visible prefixes:

| Type | Prefix | Notes |
| --- | --- | --- |
| P2PKH | `1…` | Legacy |
| P2SH | `3…` | Script hash, commonly used for multisig and wrapped SegWit |
| P2WPKH / P2WSH | `bc1q…` | Native SegWit (single-key / script) |
| P2TR | `bc1p…` | Taproot |

**Message signing** lets a holder prove control of an address without moving funds. Standards include BIP-137 and BIP-322 (Bitcoin) and EIP-191 `personal_sign` (Ethereum). The verifier supplies a unique challenge text and date so the signature cannot be a replay of an old one.

#### Hierarchical Deterministic Wallets

An **HD wallet** (BIP-32) derives an unlimited tree of key pairs from a single seed. BIP-39 encodes the seed as a mnemonic phrase, and the seed is derived with PBKDF2-HMAC-SHA512 (2048 iterations) from the mnemonic plus an optional **passphrase**. A different passphrase yields an entirely different, valid wallet, so a hidden wallet can exist behind a seemingly empty one.

$$\text{ENT} = \frac{32}{33} \times 11 \times n_{words}$$

For $n_{words}=12$ this gives 128 bits of entropy (plus a 4-bit checksum), and for $n_{words}=24$ it gives 256 bits (plus an 8-bit checksum).

BIP-44-style derivation paths follow `m / purpose' / coin_type' / account' / change / address_index`:

| Purpose | Meaning | Example Path |
| --- | --- | --- |
| 44' | Legacy P2PKH | `m/44'/0'/0'/0/0` (Bitcoin) |
| 49' | P2SH-wrapped SegWit | `m/49'/0'/0'/0/0` |
| 84' | Native SegWit | `m/84'/0'/0'/0/0` |
| 86' | Taproot | `m/86'/0'/0'/0/0` |
| 44' with coin type 60 | Ethereum | `m/44'/60'/0'/0/0` |
| 44' with coin type 501 | Solana (commonly all hardened) | `m/44'/501'/0'/0'` |

Forensic implications:

- An **extended public key** (xpub, ypub, zpub) lets anyone derive all receiving addresses of an account without being able to spend. Exposure of an xpub (for example, to a tax or portfolio app, or in a leaked backup) reveals the full address history of that account.
- Wallet software scans addresses until it finds a run of unused ones (default **gap limit** of 20 in BIP-44). Funds sent beyond the gap are not displayed by default, which can cause apparent "missing" balances.
- Possession of the seed, plus the passphrase if used, equals control of every derived address. Investigators should record exactly which derivation paths and script types were scanned.

#### Ledger Models and What "Balance" Means

| Model | Chains | Wallet Balance Is… |
| --- | --- | --- |
| UTXO | Bitcoin, Litecoin, Dogecoin, Cardano (eUTXO) | Sum of unspent transaction outputs the keys can spend |
| Account | Ethereum and EVM chains, TRON | Value of a single account record, plus token balances stored in token contracts |
| Account with token accounts | Solana | Native balance plus separate token accounts owned by the wallet |

On EVM chains, the call `eth_getCode(address)` distinguishes an externally owned account (empty code) from a contract account (non-empty code). An address that looks like a personal wallet may be a smart contract wallet, a multisig, or an exchange deposit proxy.

### Wallet Types

| Dimension | Categories | Forensic Significance |
| --- | --- | --- |
| Custody | Self-custody (non-custodial) vs. custodial | Determines whether evidence lives on a user device or in a provider's records |
| Connectivity | Hot (online) vs. cold (offline) | Hot wallets are exposed to remote compromise, cold wallets to physical loss and coercion |
| Form | Mobile, desktop, browser extension, hardware device, paper/metal backup, smart contract | Dictates what artifacts exist and how they can be acquired |
| Signing control | Single-key, multisig, MPC/threshold, smart contract wallet | Determines who must be identified as a signer and how control is evidenced |
| Visibility | Watch-only vs. signing | Watch-only wallets prove interest or knowledge, not control |

#### Hardware Wallets

A hardware wallet isolates keys in a secure element or dedicated chip. Transactions are built on a connected computer or phone, signed on the device, and returned. For Bitcoin, the interchange format is the **Partially Signed Bitcoin Transaction** (BIP-174, PSBT). Air-gapped variants exchange PSBTs via QR codes or SD cards.

Forensic points:

- Seizure of a device does not yield the keys unless the PIN is known or defeated. Some devices wipe after repeated wrong PINs, so acquisition should follow vendor-specific and counsel-approved procedures.
- The recovery seed may be stored separately on paper, on a metal plate, in a password manager, or in a photo. A **passphrase** (the so-called 25th word) may exist only in the user's memory.
- Purchase records, shipping data, and device serial numbers can corroborate ownership but do not prove control of a specific address.

#### Multisignature Wallets

An **m-of-n multisig** requires $m$ signatures out of $n$ authorized keys. On Bitcoin it is implemented in a script (P2SH, P2WSH, or Taproot variants). On Ethereum the common implementation is a **Safe** smart contract wallet (formerly Gnosis Safe), a proxy contract with an owner list and threshold.

Safe-related events useful for reconstructing governance: `SafeSetup`, `AddedOwner`, `RemovedOwner`, `ChangedThreshold`, `ExecutionSuccess`, and `ExecutionFailure`. The history of owner and threshold changes shows who could authorize transfers at any date.

#### MPC and Threshold-Signature Wallets

**Multi-party computation (MPC)** wallets split key material into shares held by separate parties or systems. A signature is computed jointly, so the complete private key is never assembled in one place. On-chain, the resulting transaction is typically indistinguishable from one signed by a single key. Evidence of who approved a transfer therefore resides in the provider's policy engine, approval logs, and authentication records rather than on the blockchain. [Implementation details vary by vendor.]

#### Smart Contract Wallets and Account Abstraction

- **ERC-4337** introduces account abstraction without protocol changes. Users submit **UserOperations**, which **bundlers** package and send to a canonical **EntryPoint** contract. A **paymaster** can sponsor gas. Investigators must therefore decode `handleOps` calls and `UserOperationEvent` logs, because the on-chain `from` address is the bundler rather than the user.
- **EIP-7702**, activated on Ethereum mainnet with the Pectra upgrade in 2025, lets an externally owned account authorize delegation to contract code via a new transaction type. This can change an apparently plain address into one with programmable behavior (batching, sponsored gas, spending limits). [Verify current adoption and client behavior.]
- Wallet contracts may have **social recovery** or guardian mechanisms, so control can change without a visible key transfer.

### Wallet Forensics: Artifacts and Acquisition

| Wallet Form | Typical Artifacts | Notes |
| --- | --- | --- |
| Bitcoin Core | `wallet.dat` or descriptor wallet files, debug logs | May be passphrase-encrypted |
| Ethereum keystore | UTC JSON keystore files (`UTC--…`) | Password-based key derivation function (KDF) protected |
| Browser extension | Local storage and IndexedDB vault data, extension settings | Vault encrypted with the user password |
| Mobile app | App sandbox databases, backups, screenshots, keychain items | Cloud backups may contain seeds or encrypted blobs |
| Hardware device | Device-held keys, companion-app logs, PSBT files | Seed on separate medium |
| Paper / metal backup | Physical documents, photos of documents | Often found at residences, safe-deposit boxes |
| Password manager / notes | Saved mnemonics, API keys, exchange credentials | Frequently the weak point in practice |
| Exchange account access | Email, 2FA devices, authenticator apps, API keys | Gives access to account, not to underlying keys |

**Handling practices** (subject to local law and counsel direction):

1. Obtain proper legal authority covering devices, backups, and the assets themselves before accessing or moving anything.
2. Preserve volatile and device state by imaging, and hash the images. Isolate devices from networks to prevent remote wipe or unauthorized transfers.
3. Record exactly which seed words, passphrases, derivation paths, and script types were tested.
4. Do not broadcast transactions from a seized wallet except under a documented seizure protocol. Move seized assets to an agency-controlled wallet under multi-person control.
5. Keep a log of each step, the tools and versions used, and the people present.

**Proof of control** can be established by (a) a message signed over a challenge unique to the engagement, (b) a small test transfer ("Satoshi test") from the claimed address to an examiner-controlled address, or (c) signing during a witnessed session. Merely displaying a balance in an app is not proof of control.

### Custody Models

| Model | Who Holds Keys | Legal Position of Customer (Typical) | Principal Risks |
| --- | --- | --- | --- |
| Self-custody | User | Direct holder | Key loss, theft, coercion, user error |
| Exchange omnibus custody | Exchange, pooled addresses | Depends on terms of service: may be an unsecured creditor with a claim for return | Commingling, rehypothecation, insolvency, internal fraud |
| Segregated qualified custody | Regulated custodian, per-client or per-fund addresses | Intended to be a bailor or beneficial owner, with assets outside the custodian's estate [jurisdiction-dependent] | Operational failure, weak segregation in practice |
| Sub-custody / delegated | Custodian relies on a third-party key manager | Chain of contracts | Opaque control, concentration risk |
| MPC custody | Distributed key shares | Per contract | Provider compromise, policy-engine manipulation |
| Multisig with institutional co-signer | Shared between client and provider | Per contract | Collusion, signer coercion, UI compromise |
| Smart contract custody (DeFi) | Protocol contract | Holder of a receipt token, share, or claim | Code bugs, admin keys, oracle failure |
| Bridge or wrapped asset | Federated signers, validators, or a contract | Holder of a wrapped token with a redemption claim | Validator key compromise, mint bugs |

#### Key Management Lifecycle

A defensible custody operation addresses each stage:

1. **Generation**: Sufficient entropy, ideally in an HSM or a documented key ceremony.
2. **Storage**: Offline, geographically distributed, tamper-evident.
3. **Usage**: Policy engine, quorum approvals, address whitelists, velocity limits, time-locks.
4. **Backup and recovery**: Shamir sharing or equivalent, tested restoration.
5. **Rotation and revocation**: Procedures after signer departure or suspected compromise.
6. **Destruction**: Verified retirement of obsolete material.

For audit and forensic review, **SOC 1 / SOC 2 reports**, penetration test reports, and key-ceremony documentation are evidence of design and operating effectiveness. They do not prove that a specific balance existed on a specific date.

#### Hot, Warm, and Cold Tiers

Exchanges and custodians typically hold a small proportion of assets in an online **hot wallet** for withdrawals, a **warm** tier with extra approval steps, and the majority in **cold storage**. The proportions are an operator choice, not a regulatory constant. Large, unexplained movements between tiers, or a hot wallet persistently larger than the stated policy, are indicators worth investigating.

#### Legal Characterization

Whether customer assets belong to the customer or to the platform's bankruptcy estate turns on contract terms, applicable property and commercial law, and the platform's actual practices. In the 2023 Celsius bankruptcy proceedings, the U.S. bankruptcy court held that assets in the "Earn" program were property of the estate based on the platform's terms of use, which left depositors as unsecured creditors for those assets. Other terms or jurisdictions can produce different outcomes. [Judgment-dependent; consult counsel.]

#### Accounting and Regulatory Treatment of Safeguarded Assets

| Topic | Position | Notes |
| --- | --- | --- |
| U.S. SEC Staff Accounting Bulletin 121 (2022) | Required SEC registrants safeguarding crypto assets for platform users to recognize a liability and a corresponding asset | Rescinded by SAB 122 in January 2025 |
| SAB 122 (2025) | Entities assess safeguarding obligations under loss contingency guidance (ASC 450-20) rather than automatically recording a liability and asset | Disclosure remains important [verify current SEC staff positions] |
| ASU 2023-08 (ASC 350-60) | Fair value measurement for in-scope crypto assets, with changes in net income; effective for fiscal years beginning after December 15, 2024 | Scope excludes non-fungible tokens, assets with enforceable redemption rights, and self-issued assets |
| IFRS | Holdings generally analyzed as intangible assets (IAS 38) or inventory (IAS 2); treatment of assets held for customers depends on control and contract terms | Based on the IFRS Interpretations Committee's 2019 agenda decision; practice varies |
| EU MiCA | Crypto-asset service providers providing custody must segregate client assets from their own and keep client holdings identifiable | Applied from late 2024, with transitional periods [verify current status] |
| FATF Recommendations 15 and 16 | Extend AML/CFT controls and the "travel rule" (originator and beneficiary information) to virtual asset service providers | Implementation differs by jurisdiction |

### Centralized Exchange Architecture

A centralized exchange (CEX) runs three loosely coupled systems: a **matching engine** that pairs orders, an **internal ledger** that records customer balances in a database, and a **wallet infrastructure** that holds the actual on-chain assets. Customer-to-customer trades change only the internal ledger. The blockchain sees only deposits, consolidation transfers, internal rebalancing, and withdrawals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 390" width="820" height="390" font-family="Arial, sans-serif" font-size="13">
<title>Centralized Exchange Custody Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="390" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Centralized Exchange Custody Architecture (svg_diagram)</text>
<rect x="20" y="85" width="160" height="90" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.5" />
<text x="100" y="115" text-anchor="middle" fill="#111111" font-weight="bold">Deposit Addresses</text>
<text x="100" y="135" text-anchor="middle" fill="#111111" font-size="11">unique per user and asset</text>
<text x="100" y="152" text-anchor="middle" fill="#111111" font-size="11">on-chain</text>
<rect x="240" y="60" width="170" height="70" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="325" y="90" text-anchor="middle" fill="#111111" font-weight="bold">Hot Wallet</text>
<text x="325" y="108" text-anchor="middle" fill="#111111" font-size="11">operational liquidity</text>
<rect x="240" y="160" width="170" height="70" rx="8" fill="#fff9d6" stroke="#8a7a00" stroke-width="1.5" />
<text x="325" y="190" text-anchor="middle" fill="#111111" font-weight="bold">Warm Wallet</text>
<text x="325" y="208" text-anchor="middle" fill="#111111" font-size="11">approval-gated buffer</text>
<rect x="240" y="260" width="170" height="70" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="1.5" />
<text x="325" y="290" text-anchor="middle" fill="#111111" font-weight="bold">Cold Storage</text>
<text x="325" y="308" text-anchor="middle" fill="#111111" font-size="11">offline / HSM / multisig</text>
<rect x="490" y="60" width="180" height="100" rx="8" fill="#f3e8ff" stroke="#6a1b9a" stroke-width="1.5" />
<text x="580" y="90" text-anchor="middle" fill="#111111" font-weight="bold">Internal Ledger</text>
<text x="580" y="108" text-anchor="middle" fill="#111111" font-size="11">customer balances, trades, fees</text>
<text x="580" y="125" text-anchor="middle" fill="#111111" font-size="11">off-chain database</text>
<text x="580" y="142" text-anchor="middle" fill="#111111" font-size="11">trades never touch the chain</text>
<rect x="490" y="215" width="180" height="70" rx="8" fill="#fde8e8" stroke="#b00020" stroke-width="1.5" />
<text x="580" y="243" text-anchor="middle" fill="#111111" font-weight="bold">Withdrawal Queue</text>
<text x="580" y="262" text-anchor="middle" fill="#111111" font-size="11">risk checks, whitelists, limits</text>
<rect x="705" y="215" width="100" height="70" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.5" />
<text x="755" y="245" text-anchor="middle" fill="#111111" font-weight="bold">External</text>
<text x="755" y="263" text-anchor="middle" fill="#111111" font-weight="bold">Wallets</text>
<line x1="180" y1="120" x2="238" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="188" y="98" fill="#111111" font-size="11">sweep</text>
<line x1="325" y1="130" x2="325" y2="158" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="333" y="148" fill="#111111" font-size="11">rebalance</text>
<line x1="325" y1="230" x2="325" y2="258" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="410" y1="95" x2="488" y2="95" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="418" y="86" fill="#111111" font-size="11">credit</text>
<line x1="580" y1="160" x2="580" y2="213" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="588" y="190" fill="#111111" font-size="11">debit</text>
<line x1="410" y1="125" x2="488" y2="240" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="420" y="196" fill="#111111" font-size="11">funds</text>
<line x1="670" y1="250" x2="703" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="20" y="360" fill="#111111" font-size="12">On-chain data shows deposits, sweeps, rebalancing and withdrawals. Customer trades exist only in the internal ledger.</text>
<text x="20" y="378" fill="#111111" font-size="11">Solid arrows: on-chain movements. Dashed arrows: database entries.</text>
</svg>

#### Deposit and Withdrawal Mechanics

- **Deposit addresses.** Exchanges commonly issue each customer a unique address per asset so that incoming funds can be credited automatically. After the required confirmations, the ledger is credited and a **sweep** transaction consolidates the funds into a hot wallet.
- **Gas funding on EVM chains.** To sweep ERC-20 tokens from a deposit address, the address must hold native coin for fees. Exchanges often send a small amount of native coin to the deposit address first, then sweep. This produces a recognizable "fund → sweep" signature. [Inference: patterns vary by operator.]
- **Withdrawals.** A customer request debits the internal ledger, passes risk checks, and is paid from the hot wallet, often in batches. Batched withdrawals create transactions with one input set and many outputs.
- **Memo / tag fields.** Some chains (XRP, Stellar, Cosmos-family chains) use shared deposit addresses plus a destination tag or memo to identify the customer. The tag is part of the evidence and must be preserved.

#### Internal Ledger Reconciliation

For each asset $a$ over a period, the customer-liability roll-forward should satisfy:

$$L_{a,t_1} = L_{a,t_0} + D_{a} - W_{a} - F_{a} \pm A_{a}$$

where $L$ is total customer liabilities, $D$ deposits credited, $W$ withdrawals debited, $F$ fees transferred from customers to the exchange, and $A$ other adjustments (airdrops, forks, corrections). Internal trades between customers net to zero within $L$.

The corresponding on-chain holdings change is:

$$\Delta R_{a} = D_{a} - W_{a} - N_{a} \pm T_{a}$$

where $R$ is exchange-controlled holdings, $N$ network fees paid by the exchange, and $T$ transfers to or from the exchange's own treasury or counterparties. A gap between $\Delta L$ and $\Delta R$ that is not explained by $F$, $N$, and documented $T$ is an exception requiring investigation.

**Example** (hypothetical, in BTC): An exchange's customer liabilities open at 5,000. During the day, 1,200 is deposited, 900 is withdrawn, and 15 of trading fees is retained by the exchange. The exchange pays 0.5 in network fees.

| Item | Liabilities (BTC) | On-chain holdings (BTC) |
| --- | --- | --- |
| Opening | 5,000.00 | 5,000.00 |
| Deposits | +1,200.00 | +1,200.00 |
| Withdrawals | −900.00 | −900.00 |
| Fees retained (customer → exchange equity) | −15.00 | 0.00 |
| Network fees on withdrawals | 0.00 | −0.50 |
| **Closing** | **5,285.00** | **5,299.50** |

On-chain holdings exceed customer liabilities by 14.50 BTC. This equals the 15.00 BTC of fees retained as exchange revenue less the 0.50 BTC of network fees, which is plausible. If instead holdings were below liabilities, the shortfall would need to be explained or reported.

#### Proof of Reserves and Its Limits

**Proof of reserves (PoR)** is a disclosure in which an exchange (a) demonstrates control of on-chain addresses and (b) commits to its customer liabilities, typically via a **Merkle sum tree**. Each leaf holds a hashed user identifier and a balance, and each parent node combines its children's hashes and sums their balances:

$$N_{parent} = \Big(H(h_L \,\|\, s_L \,\|\, h_R \,\|\, s_R),\; s_L + s_R\Big)$$

The root sum is the total liabilities claimed, and each user can verify that their own leaf is included. The solvency indicator is:

$$\rho = \frac{R_{verified}}{L_{claimed}}$$

with $\rho \ge 1$ necessary but not sufficient for solvency.

**Example** (Python verification of a Merkle sum tree inclusion proof; real implementations differ in hashing and encoding conventions):

```python
import hashlib

def h(data: bytes) -> bytes:
    return hashlib.sha256(data).digest()

def make_leaf(user_id_hash: bytes, balance: int):
    # Balances must be non-negative integers in the smallest unit
    assert balance >= 0
    return (h(user_id_hash + balance.to_bytes(16, "big")), balance)

def make_parent(left, right):
    (hl, sl), (hr, sr) = left, right
    return (h(hl + sl.to_bytes(16, "big") + hr + sr.to_bytes(16, "big")), sl + sr)

def verify_inclusion(my_leaf, proof, root):
    """proof is a list of (sibling_node, sibling_is_left) tuples."""
    node = my_leaf
    for sibling, is_left in proof:
        node = make_parent(sibling, node) if is_left else make_parent(node, sibling)
    return node == root
```

**Output** (illustrative): `True` if the leaf is correctly included under the published root, `False` otherwise.

**Limitations an examiner must state:**

- PoR is not an audit. It is generally a point-in-time snapshot and does not test completeness of liabilities (omitted or negative-balance accounts, off-platform obligations, loans, or derivatives).
- Control of addresses must be proven by signatures at the stated time. Assets can be temporarily borrowed to inflate balances around the snapshot ("window dressing").
- Encumbered assets (pledged, lent, staked, or locked) can be counted as reserves while unavailable to meet withdrawals.
- Customer-by-customer verification is rarely performed by more than a small fraction of customers, so errors can persist undetected.
- Asset mix and valuation matter. Reserves held in the exchange's own token are not equivalent to reserves in the asset owed.

#### Data Available from an Exchange via Legal Process

| Record Category | Evidential Use |
| --- | --- |
| KYC / onboarding documents | Identity, address, source-of-funds declarations |
| Account activity and login logs | IP addresses, device identifiers, session times, geolocation |
| Deposit and withdrawal history | Links on-chain addresses to specific accounts |
| Trade and order history | Conversions between assets, wash trading, layering |
| Fiat bank-link records | Counterparty bank accounts, cash-in and cash-out points |
| API key and 2FA records | Automated access, shared control |
| Support communications | Claims, admissions, disputes |
| Internal ledger and reserve reports | Reconciliation of liabilities to holdings |

Records may be held in multiple jurisdictions, so cross-border requests often use mutual legal assistance channels. Suspicious activity reports are generally confidential and are not a source of evidence for private parties. [Varies by jurisdiction.]

### Decentralized Exchanges and Non-Custodial Trading

A **decentralized exchange (DEX)** executes trades through smart contracts. The two main designs are **automated market makers** (AMMs), where liquidity pools price trades by formula, and on-chain **order books**. The user signs a swap transaction from their own wallet, so custody remains with the user until the swap, and the pool contract holds the pooled liquidity.

For a constant-product pool holding reserves $x$ and $y$ with invariant $x \cdot y = k$, a swap of $\Delta x$ with fee rate $\phi$ returns:

$$\Delta y = \frac{y \cdot \Delta x (1-\phi)}{x + \Delta x (1-\phi)}$$

| Forensic Consideration | Explanation |
| --- | --- |
| Pseudonymous counterparties | The pool, not another trader, is the counterparty, so there is no buyer-to-seller link |
| Router contracts | Users interact with a router. Transfers occur between router, pools, and the user across several internal calls, so traces and `Swap` logs are needed |
| Token approvals | The user must first approve the router (or an allowance manager) to spend tokens. Standing, unlimited approvals are an exposure |
| Front-ends vs. protocols | A web interface may apply screening or fees, but the underlying contracts can be used without it |
| MEV and sandwiching | Bots reorder transactions around a swap, creating adjacent buy/sell transactions that move value from the victim |
| Wash and manipulation | A single actor can trade against themselves across wallets. Indicators include common funding and circular flows |
| Cross-chain swaps | Bridges and swap protocols move value between chains, so a trace may need to follow message IDs or amounts and timing |

**Key Points**

- DEX activity is fully on-chain and therefore traceable, but attribution depends on linking addresses to people through off-chain events such as exchange deposits, ENS names, and device or IP data.
- AMM prices in shallow pools are manipulable and should not be relied on for valuation without depth and trade-history testing.

### Other Conversion and Off-Ramp Channels

| Channel | Mechanism | Evidence Sources |
| --- | --- | --- |
| Peer-to-peer marketplaces | Platform escrow holds crypto while fiat is sent bank-to-bank | Platform records, bank statements, chat logs |
| Over-the-counter (OTC) desks | Large bilateral trades settled on-chain and by wire | Desk KYC, trade confirmations, wire records |
| Crypto ATMs / kiosks | Cash converted to crypto sent to a customer-provided address, sometimes with weak identification | Operator transaction logs, camera footage, phone verification |
| Instant swap services | Non-custodial or lightly custodial swaps between assets and chains, often with minimal KYC | Service logs where available, on-chain deposit and payout addresses |
| Payment processors and merchants | Crypto converted to fiat for goods or payouts | Merchant and processor records |
| Gift cards and prepaid instruments | Crypto converted to stored value | Card issuer data |

Because most illicit and fraud proceeds must eventually be converted, **fiat on-ramps and off-ramps** (regulated exchanges, OTC desks, payment processors) are where identification data usually exists. Tracing therefore often aims to follow funds to the first service that performed KYC.

### Address Clustering and Attribution Heuristics

**Clustering** groups addresses believed to be controlled by one entity. **Attribution** links a cluster to a real-world identity or service. Both are inferences, and each heuristic has known failure modes.

| Heuristic | Logic | Main False-Positive Risk |
| --- | --- | --- |
| Common-input ownership (UTXO) | Inputs spent together in one transaction are controlled by the same party | CoinJoin, PayJoin, collaborative transactions, custodial batching |
| Change identification | Identify the output returning change to the sender (same script type, non-round value, fresh address, smaller than inputs) | Wallets with unusual change logic, payments to the same script type |
| Peeling chain | Large balance repeatedly split into small payment plus large change, forming a chain | Payroll-like or batching flows |
| Deposit consolidation / sweeping | Many small deposits swept to one hot wallet shortly after receipt | Legitimate payment aggregators |
| Gas-funding link (EVM) | A funding address supplies native coin to many addresses that then sweep tokens | Shared faucets or paymasters |
| Temporal and amount correlation | Matching amounts and timing across deposit and withdrawal | Coincidence, especially for common amounts |
| Address reuse and labeling | Public disclosures, ENS names, signed messages, vendor labels | Stale, wrong, or spoofed labels |
| Behavioral fingerprint | Fee habits, nonce patterns, wallet software signatures | Weak evidence on its own |

**Example** (Python union-find clustering using common-input ownership, excluding transactions that resemble CoinJoin; the transaction format is simplified):

```python
from collections import defaultdict

class UnionFind:
    def __init__(self):
        self.parent = {}
    def find(self, x):
        self.parent.setdefault(x, x)
        while self.parent[x] != x:
            self.parent[x] = self.parent[self.parent[x]]
            x = self.parent[x]
        return x
    def union(self, a, b):
        ra, rb = self.find(a), self.find(b)
        if ra != rb:
            self.parent[rb] = ra

def looks_like_coinjoin(tx, min_equal_outputs=3):
    values = [o["value"] for o in tx["outputs"]]
    if len(tx["inputs"]) < 3 or len(values) < 3:
        return False
    return max(values.count(v) for v in set(values)) >= min_equal_outputs

def cluster_addresses(transactions):
    uf = UnionFind()
    for tx in transactions:
        if looks_like_coinjoin(tx):
            continue  # common-input assumption is unreliable here
        addrs = [i["address"] for i in tx["inputs"] if i.get("address")]
        if not addrs:
            continue
        uf.find(addrs[0])
        for a in addrs[1:]:
            uf.union(addrs[0], a)
    groups = defaultdict(set)
    for a in list(uf.parent):
        groups[uf.find(a)].add(a)
    return list(groups.values())
```

**Output** (illustrative): a list of address sets, for example `[{"bc1q…a", "bc1q…b", "1…c"}, {"3…d"}]`. Each set is a hypothesis of common control, not a proven fact.

**Key Points**

- State a confidence level for each attribution, and list the independent corroborating facts (for example, an exchange record, a signed message, device evidence).
- Treat vendor labels as leads. Verify them against primary evidence before relying on them.
- Re-test clusters when new evidence (such as a CoinJoin discovery) invalidates an assumption.

### Typologies of Fund Movement Through Wallets and Exchanges

| Typology | Description | Red-Flag Indicators |
| --- | --- | --- |
| Structuring / smurfing | Splitting funds into many small deposits to stay below thresholds | Many similar-sized deposits, multiple accounts with shared devices |
| Peeling and layering | Sequential splits through many addresses | Long chains with a small payment and large change at each hop |
| Chain hopping | Converting between assets or chains to break the trail | Rapid swaps followed by bridge transfers |
| Exchange hopping | Moving through several platforms in quick succession | Deposit then near-immediate withdrawal to a new venue |
| Mixer and privacy-protocol use | Pooling with other users' funds | Deposits to known mixing contracts, withdrawals of fixed denominations |
| Nested services | A service operating through accounts at a larger exchange | High-volume account with many unrelated counterparties |
| Unhosted wallet withdrawals | Sending to self-custody addresses to avoid platform controls | Withdrawal immediately after account opening or restriction |
| Stablecoin movement on low-fee chains | Fast, cheap transfers with freezing risk reduced by quick conversion | Large stablecoin transfers across many fresh addresses |
| Account takeover | Compromised credentials used to drain accounts | New device or IP, withdrawal address change, drained balance |
| Exchange-internal self-dealing | Transfers or trades between related accounts to move value without on-chain footprint | Matching offsetting trades between linked accounts |

**Example** (hypothetical fraud flow): Victims send stablecoins to deposit addresses of a regulated exchange, believing they are funding an investment account. The funds are swept into the exchange's hot wallet, and the scammer's account is credited internally. The scammer then withdraws to a fresh self-custody address, consolidates many such withdrawals into one wallet, and sends the total to an OTC desk. Investigative leverage comes from the first deposit address (victim to exchange), the exchange's internal records for the scammer's account, and the OTC desk's KYC. The on-chain link between the victim's deposit and the scammer's withdrawal does not exist, because the exchange ledger breaks it. This is why legal process to the exchange is essential.

### Notable Failure and Compromise Patterns

The following summaries are simplified, and details are drawn from public court, regulatory, and investigative records that investigators should consult directly. [Verify figures and current status before citing.]

| Event | Pattern Relevant to Wallets and Custody |
| --- | --- |
| Mt. Gox (2014) | Collapse after loss of roughly 850,000 BTC attributed to long-running theft and weak controls. Creditor repayment proceeded over many years. Illustrates the gap between reported and actual holdings |
| Bitfinex hack (2016) | About 120,000 BTC stolen from a platform using a multisignature arrangement with a third-party co-signer. A portion was later seized by U.S. authorities in 2022. Illustrates the long tail of tracing and recovery |
| QuadrigaCX (2018 to 2019) | Founder's death exposed that customer funds were not accessible. Regulatory review found the wallets held little or nothing and customer assets had been misused. Illustrates key-person risk and false assurances |
| Ronin bridge (2022) | Compromise of a majority of validator keys on a bridge secured by few signers. Illustrates federated custody concentration |
| Celsius (2022) | Lending platform bankruptcy where terms of use determined that deposits were estate property. Illustrates contract-based legal characterization |
| FTX (2022) | Customer assets were commingled with an affiliated trading firm, and internal controls were inadequate according to bankruptcy and criminal proceedings. The founder was convicted in 2023. Illustrates the primacy of ledger-to-reserve reconciliation |
| Bybit (2025) | About $1.5 billion in assets moved out of an exchange cold wallet implemented as a Safe multisig after signers approved a manipulated transaction. U.S. authorities attributed the theft to North Korea-linked actors. Illustrates signing-interface compromise, where each signer approves what they see rather than what executes |

**Key Points**

- Multisignature and cold storage reduce key-theft risk but do not eliminate **signing-process risk**: attackers target the interface, the build pipeline, or the people.
- Reconciliation of customer liabilities to independently verified holdings is the most direct test for commingling and misappropriation.
- Insolvency treatment (property of the estate vs. customer property, and the valuation date used for claims) can dominate recoveries and varies by case and jurisdiction.

### Accounting, Audit, and Valuation Procedures

#### Procedures for Testing Existence, Control, and Completeness

1. **Obtain the address population.** Request all wallet addresses, derivation paths, multisig scripts or contract addresses, exchange accounts, and custodian statements. Test completeness against bank and exchange records, tax filings, and blockchain activity.
2. **Confirm balances on-chain.** Query an independent node (or two independent providers) at a specified finalized block corresponding to the reporting date. Record block height and time.
3. **Prove control.** Use challenge-signed messages, witnessed test transfers, or custodian confirmations. For MPC or multisig, obtain signer lists, policy configurations, and approval logs.
4. **Evaluate rights and obligations.** Review custody agreements, terms of service, lending or staking agreements, and any pledges or rehypothecation.
5. **Test valuation.** Identify the principal market and price source, and apply the fair-value hierarchy. Document why thinly traded assets use particular inputs.
6. **Review cut-off.** Map transactions to block timestamps, and handle time zones and pending or reorganized blocks consistently.
7. **Assess controls.** Review segregation of duties, key ceremony records, access reviews, and incident logs.

#### Worked Example: Reserve Shortfall

**Scenario** (hypothetical): An exchange states that it holds all customer BTC one-to-one. Its internal ledger shows 10,000 BTC of customer liabilities. An examiner verifies control of addresses holding 9,200 BTC at the snapshot block. The exchange also reports a 1,000 BTC "receivable" from an affiliate, with no on-chain counterpart.

$$\rho = \frac{9{,}200}{10{,}000} = 0.92 \qquad S = L - R = 10{,}000 - 9{,}200 = 800 \text{ BTC}$$

At an assumed price of $60,000 per BTC from a documented source at the snapshot time:

$$S_{USD} = 800 \times 60{,}000 = \$48{,}000{,}000$$

The affiliate receivable does not cure the shortfall for purposes of testing whether customer assets are held on a one-to-one basis, because it is a claim on another party and not an asset the exchange controls on-chain. The examiner should (a) quantify the shortfall per asset, (b) trace the movement of the missing 800 BTC and any related outflows to affiliates, and (c) obtain the loan documentation, board approvals, and any customer consent.

#### Presenting Customer-Held Assets

Whether safeguarded assets appear on the custodian's balance sheet, in disclosures only, or both depends on the applicable framework, the custody contract, and the degree of control. As an illustration of two approaches:

| Event: customer deposits 1 BTC (fair value $60,000) | Approach A: Recognize asset and liability | Approach B: Off-balance-sheet with disclosure and contingency assessment |
| --- | --- | --- |
| Entry | Dr Safeguarded crypto asset $60,000 / Cr Safeguarding obligation $60,000 | No entry for customer-owned assets, with disclosure of the arrangement and assessment of any loss contingency |
| Subsequent fair value change | Both sides re-measured, with equal and offsetting effect | Disclosure updated |

Which approach is appropriate depends on the framework in force and facts such as whether the custodian has legal title or only safekeeping duties. [Judgment-dependent; confirm with the applicable standards and the entity's auditors.]

#### Tracing and Basis Methods

Fungible assets in a pooled wallet or exchange account cannot be distinguished at the unit level, so conclusions about whose funds went where depend on the method used:

| Method | Description | Typical Use |
| --- | --- | --- |
| FIFO / LIFO / HIFO | Order in which acquired units are treated as disposed | Cost basis and gain computation |
| Specific identification | Selecting particular lots, where permitted and documented | Tax and financial reporting |
| Lowest intermediate balance rule | Assumes trace funds are spent only to the extent the commingled balance exceeds the tainted amount | Tracing of misappropriated funds in some jurisdictions |
| Pro-rata allocation | Mixed funds are attributed proportionally | Alternative tracing or loss allocation |

State the method, apply it consistently, and show sensitivity to alternatives. For tax, several jurisdictions now expect holdings and basis to be tracked per wallet or per account rather than across a single universal pool. For example, U.S. guidance for 2025 onward requires wallet-by-wallet tracking and introduced broker reporting on Form 1099-DA. [Verify current IRS and Treasury rules.]

### Regulatory and Legal Considerations

- **VASP regulation.** Exchanges and custodians are typically regulated as money services businesses, virtual asset service providers, or crypto-asset service providers, with KYC, sanctions screening, and transaction monitoring duties.
- **Travel rule.** Originator and beneficiary information must accompany transfers between regulated entities above thresholds. Transfers to **unhosted wallets** may trigger additional verification, such as proof of ownership.
- **Sanctions.** Authorities such as the U.S. Treasury's Office of Foreign Assets Control list specific digital-currency addresses. An investigator should screen addresses against current lists as of each relevant transaction date, because designations change.
- **Asset freezes and seizure.** Issuer freezes on stablecoins, exchange account holds, and court-ordered seizures operate through different legal bases. Whether and how each is available depends on jurisdiction and the asset's technical design.
- **Insolvency.** Courts determine whether customer holdings belong to the estate, which valuation date applies for claims (for example, the petition date), and whether distributions are in kind or in fiat. [Case-specific.]
- **Cross-border evidence.** Exchange records may reside outside the investigating jurisdiction. Plan for mutual legal assistance, data protection constraints, and retention limits.

### Investigation Workflow

```mermaid
flowchart TD
    A["Define scope: subjects, assets, period, chains"] --> B["Preserve evidence: devices, seeds, account records, hashes"]
    B --> C{"Custody model?"}
    C -- "Self-custody" --> D["Identify wallet software, derivation paths, xpubs, addresses"]
    C -- "Exchange or custodian" --> E["Legal process for KYC, ledger, logs, withdrawal history"]
    C -- "Smart contract or MPC" --> F["Identify signers, thresholds, policy logs, contract owners"]
    D --> G["Trace flows on-chain: clustering, labeling, traces"]
    E --> G
    F --> G
    G --> H["Reconcile on-chain flows to internal ledgers and statements"]
    H --> I["Prove control: signed messages, test transfers, custodian confirmations"]
    I --> J["Value at transaction dates; apply basis and tracing method"]
    J --> K["Document confidence, limitations and alternatives; issue report"]
```

### Evidence Standards and Limitations

- **Reproducibility.** Record the node or provider, block heights, query text, library and tool versions, and retrieval timestamps. Corroborate key facts with a second independent source.
- **Finality.** Use finalized blocks for reporting-date balances. Recent blocks can be reorganized on some chains, and the finality mechanics differ across networks.
- **Provenance of labels.** Treat third-party address labels as investigative leads. Verify them with primary evidence before reliance.
- **Confidence language.** Distinguish between established facts (a signed transaction exists), reasonable inferences (clustering by common input), and unverified claims (a vendor label).
- **Privacy tools and gaps.** CoinJoin, mixers, privacy chains, and off-chain exchange ledgers create gaps that the blockchain alone cannot close. Findings should state where evidence stops.
- **Tool and chain variance.** Transaction formats, event conventions, and wallet behaviors differ across chains and software versions, and behavior can change with protocol upgrades. Validate decoders against known transactions.
- **Legal and regulatory change.** Rules on custody accounting, stablecoins, sanctions, and tax reporting are evolving. Confirm the framework in effect at the relevant dates.

**Conclusion**

Wallets define who can authorize movement of assets, exchanges determine where value is recorded (on-chain or in a private ledger), and custody models allocate legal title and operational risk. A sound forensic or audit conclusion combines technical evidence of key control (signatures, derivation paths, signer lists, provider logs) with blockchain reconstruction and reconciliation to the operator's internal records. It then applies a documented valuation, basis, and tracing method, and interprets the result under the contract terms and law that govern ownership. Proof-of-reserves disclosures, address labels, and clustering results are useful leads, but each has limits that must be stated explicitly.

**Related Topics**

- Hierarchical deterministic wallet recovery and seed forensics
- Hardware wallet acquisition and device forensics
- Multisignature governance, MPC policy engines, and signer attribution
- Account abstraction (ERC-4337, EIP-7702) transaction analysis
- Exchange solvency analysis and proof-of-reserves methodology
- Address clustering, attribution confidence, and graph analytics
- Mixers, CoinJoin, and privacy protocol tracing
- Cross-chain bridges and chain-hopping investigations
- Crypto ATMs, P2P platforms, and fiat off-ramp investigation
- Crypto insolvency, asset recovery, and claim valuation
- Fair value measurement and audit procedures for digital assets
- AML/CFT compliance, the travel rule, and sanctions screening for virtual asset service providers