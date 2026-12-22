## Smart Contracts and Automated Settlement


A smart contract is software that encodes the terms of an agreement as executable rules. On a distributed ledger, every party can verify that it ran as written. Automated settlement is the machine-triggered discharge of a payment obligation, and where relevant the transfer of title or entitlement, once agreed conditions are met, with no manual approval step between the condition and the payment. A tiered supply structure arranges suppliers by their distance from the brand owner or OEM: Tier-1 suppliers sell directly to the OEM, Tier-2 suppliers sell to Tier-1, Tier-3 suppliers sell to Tier-2, and so on back to raw materials. Payment obligations cascade along these links, and each firm pays its own supplier while waiting to be paid by its customer. Smart contracts target three frictions in that cascade:

- Slow, disputed invoice matching.
- Long, opaque payment delays that fall hardest on the smallest and most distant suppliers.
- The difficulty of proving which event entitled whom to payment.

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| Smart contract | A program stored and executed on a ledger or other deterministic runtime that enforces rules on state changes |
| Smart legal contract | A legally binding agreement in which some or all terms are expressed or performed by code |
| Ricardian contract | Human-readable legal text cryptographically linked (by hash) to the code that performs it |
| Clearing | Matching, validating, and netting obligations before they are settled |
| Settlement | Discharge of an obligation by a final transfer of value (and of an asset, if one is involved) |
| Finality | The point at which a settled transfer can no longer be reversed |
| Straight-through processing (STP) | Processing from trigger to accounting entry without manual intervention |
| Programmable payment | A payment whose release conditions or routing are defined by rules |
| Escrow | Funds held by a neutral party or mechanism until conditions are satisfied |
| Oracle | A service that supplies external (off-ledger) facts to a contract |
| Delivery versus payment (DvP) | Settlement arrangement in which delivery of an asset occurs if and only if payment occurs |

**Key Points**

- A smart contract is code, not a legal contract by itself. Legal obligations come from the underlying agreement, so the agreement should say whether code, prose, or an arbiter prevails in a conflict.
- Code enforces only what it can observe. Physical performance (goods arrived, quality met) must reach the contract through oracles.
- A contract can record and authorize payment. Moving bank money still depends on a payment rail, unless the money itself is represented on the same ledger.

### Settlement Fundamentals

#### Procure-to-pay stages and automation points

| Stage | Typical document or event | What can be automated |
| --- | --- | --- |
| Order | Purchase order (PO), order acknowledgment | Terms, price, quantity, and payment conditions recorded as contract parameters |
| Dispatch | Advance ship notice (ASN), shipping label (for example SSCC) | Expected-delivery record; trigger for the receiving window |
| Receipt | Goods receipt, scan or sensor event, inspection result | Delivery attestation; quality and quantity evidence |
| Invoice | Invoice (or none, in evaluated receipt settlement) | Automatic matching against order and receipt |
| Approval | Match result, tolerance check, exceptions | Auto-approval within tolerance; exception routing |
| Payment | Payment instruction, remittance advice | Scheduled or conditional release; split payments |
| Reconciliation | Bank statement, ledger entry | Automatic matching of payment confirmations to obligations |

**Refresher: SSCC.** The Serial Shipping Container Code is a GS1 identifier for a logistic unit such as a pallet. A receiving scan of the SSCC can serve as machine-readable proof that a specific unit arrived at a specific place.

#### Settlement risk

| Risk | Meaning | Supply network example |
| --- | --- | --- |
| Principal risk | Pay without receiving, or deliver without being paid | Prepaying a Tier-2 supplier that never ships |
| Replacement risk | Counterparty defaults before settlement and the deal must be replaced at a worse price | Supplier insolvency after the buyer committed to a delivery date |
| Credit risk | Counterparty cannot pay when due | An OEM or Tier-1 buyer delaying or defaulting on invoices |
| Liquidity risk | Funds are not available when the obligation falls due | Funding gaps between paying suppliers and being paid |
| Operational and legal risk | Failure of processes, systems, or enforceability | Wrong bank details, duplicate payments, disputed code behavior |

#### Delivery versus payment for physical goods

For tokenized assets and tokenized money on one ledger, DvP can be **atomic**: one transaction either moves both legs or neither. For physical goods, atomicity is impossible, because the contract cannot move the pallet. Contracts therefore use proxies:

- **Escrow** holds the money before delivery, which removes the seller's credit risk.
- **Attested receipt** is the condition that releases the money.
- An **inspection window** lets the buyer dispute before release.

The residual risk is the accuracy of the attestation, not the settlement mechanism.

**Key Points**

- Escrow trades the supplier's credit risk on the buyer for risk in the escrow mechanism (custodian, smart contract, oracle). It does not remove risk.
- Tolerance rules, dispute windows, and exception queues are part of the settlement design, not afterthoughts.

### Settlement Across Tiers

Payment terms stack up along a chain. Each firm may pay its supplier before it is paid by its customer. The gap between paying out and receiving payment is the **funding gap**, and financing it costs money:

$$G_i = t_i^{receive} - t_i^{pay}, \qquad C_i = A_i \cdot r_i \cdot \frac{G_i}{365}$$

Here $A_i$ is the amount financed, $r_i$ the firm's annual cost of funds, and $G_i$ the gap in days.

**Example**

Tier-3 ships raw material to Tier-2 on day 0 (Net 30). Tier-2 ships components to Tier-1 on day 10 (Net 45, so payment on day 55). Tier-1 ships modules to the OEM on day 25 (Net 60, so payment on day 85). Tier-3 is assumed to pay for its own inputs on day 0.

| Firm | Pays its supplier (day) | Is paid by its customer (day) | Funding gap $G$ | Cost of funds $r$ | Cost on 100,000 USD |
| --- | --- | --- | --- | --- | --- |
| Tier-3 | 0 | 30 | 30 | 14% | $1,150.68 |
| Tier-2 | 30 | 55 | 25 | 11% | $753.42 |
| Tier-1 | 55 | 85 | 30 | 7% | $575.34 |

The same 100,000 USD of value costs $2,479.44 in total to finance across the chain, and the highest rates fall on the firms furthest from the OEM. The rates are hypothetical.

**What automation changes**

- **Condition-based release:** payment is triggered by verified receipt, not by an invoice date that depends on manual processing.
- **Visibility of approved payables:** once the buyer has approved an invoice, financiers can lend against it at the buyer's credit rate instead of the sub-tier supplier's.
- **Split payments:** a settlement contract can pay sub-tier suppliers directly from the buyer's payment, shortening the cascade.
- **Auditable status:** every tier can see whether a payment is waiting on a receipt, a dispute, or the buyer's approval.

**Key Points**

- Automating settlement does not by itself shorten payment terms. Terms are a commercial decision, and a contract can enforce either long or short ones.
- Late-payment law and prompt-payment rules set limits on terms in many jurisdictions. Contract parameters must respect them.

### Programmable Payments and Smart Contracts

Not every automated settlement needs a blockchain. The choice depends on who must share the logic and what money is used.

| Approach | Where logic runs | Money | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| ERP rules and payment runs (for example evaluated receipt settlement) | One enterprise | Bank rails | Mature; no new infrastructure | Logic and data stay inside one company |
| Bank or fintech conditional-payment APIs, virtual accounts, bank escrow | Bank or provider | Bank money | Regulated custody; familiar to auditors | Provider lock-in; limited multi-party logic |
| Shared-ledger smart contract plus off-chain payment instruction | Consortium ledger | Bank rails | Shared rules and audit trail; money unchanged | Not atomic with money; reconciliation required |
| Smart contract plus on-ledger money (tokenized deposits, regulated stablecoins, wholesale central bank money) | Ledger | Tokens | Atomic conditional settlement; programmable routing | Regulatory, liquidity, and on/off-ramp complexity |

**Key Points**

- If one trusted operator can run the logic, a conventional workflow or API is simpler and cheaper.
- A shared ledger adds value when several parties who do not fully trust each other must rely on one record of the conditions and the outcome.
- Many designs are hybrid: the ledger holds rules, evidence hashes, and status, and the payment moves on existing bank rails.

### Execution Model

**Refresher: distributed ledger.** A distributed ledger is a shared, append-only record replicated across nodes run by different parties and kept consistent by a consensus protocol. Smart contracts run on that infrastructure, so all participants see the same rules and the same outcomes.

**Properties of contract execution**

- **Determinism:** the same inputs must produce the same outputs on every node. Contracts avoid local clocks, random numbers, and external calls.
- **Atomicity:** a transaction either applies all its state changes or none.
- **Reactivity, not autonomy:** a contract does not run by itself. Something must submit a transaction to trigger it: a party, an oracle, or a scheduler (a "keeper" bot). A rule such as "pay on day 30" needs a trigger or a time check at the next call.
- **Immutability of history:** executed transactions cannot be edited. Corrections are new transactions, so a reversal path must be designed in.

**Trigger types**

| Trigger | Example | Design note |
| --- | --- | --- |
| Event-driven | Receipt attestation reaches quorum | Needs an authenticated data source |
| Time-driven | Inspection window elapses, payment due date reached | Needs a caller or scheduler; timestamps are validator-set and coarse |
| Condition-driven | Invoice matches PO and receipt within tolerance | Tolerance rules must be explicit parameters |
| Threshold or aggregate | Quarterly volume crosses a rebate tier | Needs reliable aggregation of events |
| Human approval | Dual approval for exceptions | Use multi-signature or role-based approval |

**Platform landscape** (status and features change, so confirm in current documentation)

| Platform family | Contract form | Notes for settlement use |
| --- | --- | --- |
| EVM networks (public or permissioned) | Solidity or Vyper contracts; execution metered by gas on public networks | Mature tooling and token standards; public chains expose data unless extra privacy techniques are used |
| Hyperledger Fabric | Chaincode (Go, Java, JavaScript or TypeScript) with endorsement policies, channels, private data collections | Natural fit for consortia that need confidentiality between sub-groups |
| R3 Corda | Contract code that verifies state transitions; flows for point-to-point negotiation; notaries prevent double spends | Only counterparties see a transaction |
| Daml | Contract language with built-in authorization (signatories, observers, controllers) | Authorization is part of the language model |
| Non-ledger rule engines | Workflow (BPMN), ERP rules, API orchestration | Often enough when one party runs the process |

**Cost illustration (hypothetical)**

A settlement transaction using 180,000 gas at a gas price of 10 gwei costs $180{,}000 \times 10 = 1{,}800{,}000$ gwei $= 0.0018$ ETH, about $5.40 at $3,000 per ETH. Permissioned networks have no per-transaction fee but have infrastructure and governance costs. Layer-2 networks reduce public-chain fees. Fee markets fluctuate.

### Reference Architecture

```mermaid
flowchart TB
    subgraph SRC["Business Event Sources"]
        S1["ERP and WMS: PO, goods receipt"]
        S2["AIDC and IoT: barcode, RFID, sensors"]
        S3["Telematics and EPCIS events"]
        S4["E-invoice and ASN feeds"]
    end
    subgraph INT["Integration and Oracle Layer"]
        I1["Event normalization and signing"]
        I2["Attestor quorum and evidence hashing"]
    end
    subgraph CON["Contract Layer"]
        C1["Order and settlement state machine"]
        C2["Rules: match tolerances, retention, split, penalties"]
        C3[("Ledger state and audit trail")]
    end
    subgraph PAY["Settlement Layer"]
        P1["On-ledger tokens: atomic transfer"]
        P2["Payment adapter: ISO 20022 or bank API"]
    end
    subgraph BACK["Back Office"]
        B1["ERP posting: AP and GR/IR"]
        B2["Bank reconciliation: camt.053"]
        B3["Exception queue and dispute handling"]
    end
    S1 --> I1
    S2 --> I1
    S3 --> I1
    S4 --> I1
    I1 --> I2
    I2 --> C1
    C1 --> C2
    C2 --> C3
    C2 --> P1
    C2 --> P2
    P1 --> B1
    P2 --> B2
    B2 --> B1
    C1 --> B3
```

**Layer responsibilities**

- **Event sources:** the operational systems that observe the physical and commercial world.
- **Integration and oracle layer:** normalizes events, signs them, and assembles multi-party attestations before the contract sees them.
- **Contract layer:** holds the order's state machine, the tolerance and split rules, and the audit trail.
- **Settlement layer:** moves value, either as an atomic on-ledger transfer or as an instruction through a payment adapter to a bank rail.
- **Back office:** posts accounting entries, reconciles bank confirmations against contract status, and handles exceptions and disputes.

### Contract Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Agreed: both parties sign
    Agreed --> Funded: escrow funded or payable approved
    Funded --> Delivered: attestation quorum reached
    Funded --> Cancelled: delivery deadline passed
    Delivered --> Releasable: inspection window elapsed
    Delivered --> Disputed: buyer raises dispute
    Disputed --> Releasable: resolved for supplier
    Disputed --> Refunded: resolved for buyer
    Releasable --> PaymentPending: payment instruction issued
    PaymentPending --> Paid: confirmation received
    PaymentPending --> Releasable: payment rejected, retry
    Paid --> [*]
    Refunded --> [*]
    Cancelled --> [*]
```

**Transition rules**

| From | Event | Guard | To |
| --- | --- | --- | --- |
| Draft | Both parties sign terms | Signatures from the buyer and supplier identities | Agreed |
| Agreed | Funding or payable approval | Amount equals order value; funds or approval verified | Funded |
| Funded | Attestations | At least $m$ distinct authorized attestors | Delivered |
| Funded | Deadline passes | No quorum before deadline | Cancelled (refund) |
| Delivered | Window ends | No dispute raised | Releasable |
| Delivered | Dispute | Raised by the buyer inside the window | Disputed |
| Disputed | Arbiter decision | Authorized arbiter | Releasable or Refunded |
| Releasable | Payment instruction | Idempotency key issued | PaymentPending |
| PaymentPending | Confirmation | Matching bank or token confirmation | Paid |

The `PaymentPending` state exists because off-ledger payment is not atomic with the contract. The contract must represent "instructed but not yet confirmed".

### Settlement Sequence

```mermaid
sequenceDiagram
    participant B as Buyer ERP (Tier-1)
    participant K as Settlement Contract
    participant D as Dock Scanner and Attestors
    participant A as Payment Adapter
    participant R as Bank or Token Rail
    participant S as Supplier (Tier-2)
    B->>K: Create order, terms, split table (signed)
    S->>K: Accept terms (signed)
    B->>K: Fund escrow or approve payable
    S->>D: Ship goods with SSCC label
    D->>K: Attest goods receipt (signed, evidence hash)
    K->>K: Quorum reached, start inspection window
    alt No dispute before window ends
        K->>A: Payment instruction with idempotency key
        A->>R: Submit transfer (pain.001 or token transfer)
        R-->>A: Status and confirmation (pain.002, camt.054)
        A->>K: Record payment confirmation
        K-->>B: Event Paid, trigger ERP posting
        K-->>S: Event Paid, remittance data
    else Buyer raises dispute
        B->>K: Dispute with evidence
        K->>K: Freeze release, notify arbiter
    end
```

### Trigger Data and Oracles

**Refresher: oracle problem.** A ledger can guarantee that a record has not changed since it was written, but not that it matches physical reality. A forged certificate or a miscalibrated sensor produces a valid, permanent entry. Payment automation makes this problem financial: a false trigger moves money.

**Common triggers and sources**

| Trigger | Source | Manipulation risk | Typical mitigation |
| --- | --- | --- | --- |
| Goods received | Barcode or RFID scan at the dock, receiving clerk entry | Scan without goods; goods without scan | Two independent sources (scan plus weight or carrier proof of delivery) |
| Shipment arrival | Telematics geofence event | GPS spoofing; arrival without handover | Combine with receipt scan |
| Quality pass or fail | Inspection record, lab certificate | Falsified results; conflicts of interest | Third-party inspectors; signed results; sampling audits |
| Temperature compliance | Logger or tag sensor | Sensor tampering or miscalibration | Calibration records; dual loggers |
| Quantity and weight | Scales, counters | Miscalibration | Periodic calibration; tolerance bands |
| Invoice data | E-invoice, EDI | Fraudulent or duplicate invoice | Match to PO and receipt; unique invoice ID registry |
| Index price | Commodity or energy index publisher | Publisher error or manipulation | Named index, fallback rule, multiple sources |
| Customs clearance | Customs authority message | Document forgery | Direct feed from authority where available |

**Refresher: EPCIS.** EPCIS (Electronic Product Code Information Services) is a GS1 standard for capturing and sharing supply chain events: what happened, when, where, and why. A receiving event can be normalized into a signed trigger for the contract.

```json
{
  "orderId": "PO-2026-004512",
  "event": "GOODS_RECEIVED",
  "readPoint": "urn:epc:id:sgln:0614141.07346.1234",
  "logisticUnit": "urn:epc:id:sscc:0614141.1234567890",
  "receivedQty": 980,
  "uom": "EA",
  "eventTime": "2026-11-08T08:14:52Z",
  "evidenceHash": "sha256:<digest of scan and photo evidence bundle>",
  "attestor": "did:web:tier1-plant.example.com",
  "signature": "<attestor signature over the canonical event>"
}
```

**Design rules**

- **Sign every trigger** and verify the signer's authority in the contract.
- **Use $m$-of-$n$ attestation** from independent parties (for example receiver, carrier, and a third-party inspector).
- **Hash evidence** (images, scan logs, certificates) and store the files off-ledger with a hash on the ledger.
- **Fail safe:** if the trigger is missing or ambiguous, do not pay automatically. Route to an exception queue.
- **Use a dispute window** so that a false attestation can be challenged before release.

**Quorum security**

If each of $n$ attestors is compromised independently with probability $p$, the probability that a forger controls at least $m$ of them is:

$$P_{forge} = \sum_{k=m}^{n}\binom{n}{k}p^{k}(1-p)^{n-k}$$

**Example**

With $n=5$, $m=3$, $p=0.05$:

- $k=3$: $10 \times 0.05^3 \times 0.95^2 \approx 0.001128$
- $k=4$: $5 \times 0.05^4 \times 0.95 \approx 0.0000297$
- $k=5$: $0.05^5 \approx 0.0000003$

The total is $P_{forge} \approx 0.00116$, about 0.12%. A single attestor ($n=m=1$) would have a 5% forgery probability. Raising $m$ lowers forgery risk but raises the chance that a legitimate delivery cannot reach quorum. Independence is an assumption: attestors who share software, a network, or an owner are correlated.

### Contract Pattern Catalog

| Pattern | Trigger | Settlement action | Typical use |
| --- | --- | --- | --- |
| Escrow with acceptance | Attested receipt plus inspection window | Release escrow to supplier | Spot purchases, new supplier relationships |
| Milestone payments | Milestone evidence (tooling approval, first article) | Release a defined share | Tooling, capital equipment, long-lead items |
| Automated three-way match | Order, receipt, and invoice agree within tolerance | Approve and schedule payment | Routine replenishment |
| Evaluated receipt settlement (pay on receipt) | Receipt event only, no invoice | Pay quantity received at order price | High-volume, stable-price parts |
| Consignment and vendor-managed inventory | Consumption event | Pay for units consumed | Line-side stock owned by the supplier until use |
| Payment waterfall | Settlement of a payable | Split to tiers by share table | Direct payment to sub-tier suppliers |
| Retention and warranty release | Warranty period ends without claim | Release held amount | Capital goods, construction, quality-critical parts |
| SLA penalties | Delay or defect beyond tolerance | Deduct liquidated damages | Delivery and quality commitments |
| Quality-based price adjustment | Measured defect rate or grade | Adjust price by formula | Materials with graded quality |
| Index-linked pricing | Published index value | Recompute price | Steel, resin, energy, freight |
| Multilateral netting | Period end | Settle net positions only | Companies trading in many directions |
| Early payment (dynamic discounting) | Payment before due date | Pay discounted amount | Buyers with surplus cash |
| Reverse factoring (approved payable finance) | Buyer-approved invoice | Pay supplier early from a financier; buyer pays financier at due date | Sub-tier suppliers needing cheap liquidity |
| Delivery-secret release | Receiver presents secret | Release on hash match | Last-mile and handover proof |

#### Automated three-way match

**Refresher.** Three-way matching compares the purchase order, the goods receipt, and the invoice before payment is approved. A contract can apply tolerances automatically.

With order quantity $q_{po}$ and price $p_{po}$, received quantity $q_{rec}$, and invoiced quantity $q_{inv}$ and price $p_{inv}$:

$$\frac{q_{inv}-q_{rec}}{q_{rec}} \le \tau_q, \qquad \frac{\lvert p_{inv}-p_{po}\rvert}{p_{po}} \le \tau_p, \qquad q_{inv} \le q_{po}$$

If all three conditions hold, the payable amount is:

$$A = \min(q_{inv}, q_{rec}) \cdot p_{po}$$

The buyer never pays for undelivered goods or for an unapproved price.

**Example**

The order is 1,000 units at $12.50, 980 units were received, and the invoice is for 1,000 units at $12.50. With $\tau_q = 3\%$, the quantity variance is $20/980 = 2.04\% \le 3\%$. The match passes and the payable is $980 \times 12.50 = \$12{,}250.00$. At $\tau_q = 2\%$ the invoice would be held for review.

#### Payment waterfall to sub-tiers

A settlement contract can divide an approved payment among several payees by a share table in basis points (1 bp = 0.01%), with retention held back:

$$R = A\,\rho_{ret}, \qquad N = A - R, \qquad P_i = \left\lfloor \frac{N\, s_i}{10{,}000} \right\rfloor, \qquad \sum_i s_i = 10{,}000$$

Flooring leaves a remainder $N - \sum_i P_i$ of a few minor units, which a stated rule assigns to a named payee. Amounts are held in integer minor units (cents) so no rounding drift accumulates.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-label="Automated settlement waterfall across tiers (svg_diagram)">
<title>Automated Settlement Waterfall Across Tiers (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<g font-family="Arial, Helvetica, sans-serif" text-anchor="middle">
<text x="450" y="26" font-size="16" font-weight="bold" fill="#111111">Automated Settlement Waterfall Across Tiers (svg_diagram)</text>
<rect x="30" y="60" width="190" height="80" rx="6" fill="#355c9a" />
<text x="125" y="88" font-size="14" font-weight="bold" fill="#ffffff">OEM (buyer)</text>
<text x="125" y="108" font-size="12" fill="#ffffff">Approves invoice</text>
<text x="125" y="126" font-size="12" fill="#ffffff">Gross: 1,000,000 USD</text>
<line x1="222" y1="100" x2="298" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<rect x="30" y="190" width="190" height="70" rx="6" fill="#eef3fa" stroke="#355c9a" />
<text x="125" y="216" font-size="12" font-weight="bold" fill="#111111">Receipt attestations</text>
<text x="125" y="236" font-size="12" fill="#111111">2 of 3 signed</text>
<line x1="222" y1="225" x2="298" y2="200" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<rect x="300" y="50" width="260" height="190" rx="8" fill="#2e8b57" />
<text x="430" y="76" font-size="13" font-weight="bold" fill="#ffffff">Settlement contract (svg_diagram)</text>
<text x="430" y="106" font-size="12" fill="#ffffff">1. Check attestation quorum</text>
<text x="430" y="126" font-size="12" fill="#ffffff">2. Withhold retention (5%)</text>
<text x="430" y="146" font-size="12" fill="#ffffff">3. Apply share table</text>
<text x="430" y="166" font-size="12" fill="#ffffff">4. Issue payment instructions</text>
<text x="430" y="204" font-size="13" font-weight="bold" fill="#ffffff">Net payable: 950,000 USD</text>
<text x="430" y="224" font-size="11" fill="#ffffff">Rounding remainder to first payee</text>
<line x1="562" y1="90" x2="678" y2="80" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<line x1="562" y1="145" x2="678" y2="160" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<line x1="562" y1="200" x2="678" y2="240" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<rect x="680" y="50" width="190" height="60" rx="6" fill="#eef3fa" stroke="#355c9a" />
<text x="775" y="76" font-size="13" font-weight="bold" fill="#111111">Tier-1 (40%)</text>
<text x="775" y="96" font-size="12" fill="#111111">380,000 USD</text>
<rect x="680" y="130" width="190" height="60" rx="6" fill="#eef3fa" stroke="#355c9a" />
<text x="775" y="156" font-size="13" font-weight="bold" fill="#111111">Tier-2 (35%)</text>
<text x="775" y="176" font-size="12" fill="#111111">332,500 USD</text>
<rect x="680" y="210" width="190" height="60" rx="6" fill="#eef3fa" stroke="#355c9a" />
<text x="775" y="236" font-size="13" font-weight="bold" fill="#111111">Tier-3 (25%)</text>
<text x="775" y="256" font-size="12" fill="#111111">237,500 USD</text>
<line x1="430" y1="242" x2="430" y2="288" stroke="#444444" stroke-width="2" marker-end="url(#arrC)" />
<rect x="300" y="290" width="260" height="60" rx="6" fill="#fff8e6" stroke="#b8860b" stroke-dasharray="6,4" />
<text x="430" y="316" font-size="12" font-weight="bold" fill="#111111">Retention held in contract</text>
<text x="430" y="336" font-size="12" fill="#111111">50,000 USD until warranty ends</text>
<text x="450" y="378" font-size="11" font-style="italic" fill="#333333">Gross 1,000,000 = retention 50,000 + 380,000 + 332,500 + 237,500. Direct sub-tier payment needs a legal basis (svg_diagram)</text>
</g>
</svg>

**Example**

A 1,000,000 USD approved invoice has 5% retention ($R = 50{,}000$), leaving $N = 950{,}000$. With shares of 4,000, 3,500, and 2,500 bp, the payments are 380,000, 332,500, and 237,500 USD, as in the diagram. Direct payment to sub-tier suppliers usually depends on a contractual basis such as a payment-direction clause or an assignment of receivables. The legal effect varies by jurisdiction.

#### Liquidated damages for late delivery

$$D = \min\!\Big(D_{max},\ \delta \cdot \max(0,\, t_{act}-t_{due}-g) \cdot V\Big)$$

where $\delta$ is the daily rate, $g$ the grace period in days, $V$ the order value, and $D_{max}$ the cap.

**Example**

With $V = \$200{,}000$, $\delta = 0.5\%$ per day, $g = 1$ day, a 7-day delay, and a cap of 10\%: $D = \min(\$20{,}000,\ 0.005 \times 6 \times \$200{,}000) = \$6{,}000$. Whether a clause counts as enforceable liquidated damages or an unenforceable penalty varies by jurisdiction, so counsel should review it.

#### Quality-based price adjustment

$$P = P_0\left[1 - \beta\,\max(0,\, d - d_0)\right]$$

where $d$ is the measured defect rate, $d_0$ the contractual threshold, and $\beta$ the price sensitivity.

**Example**

With $P_0 = \$100{,}000$, $d_0 = 1\%$, $d = 3\%$, and $\beta = 2$: $P = 100{,}000\,[1 - 2 \times 0.02] = \$96{,}000$. Contracts often add a floor and a rejection threshold above which the lot is returned instead of repriced.

#### Index-linked pricing

$$P_t = P_0\left[(1-w) + w\,\frac{I_t}{I_0}\right]$$

where $w$ is the share of the price tied to the index, $I_0$ the base index value, and $I_t$ the value at pricing time.

**Example**

For $P_0 = \$100$, $w = 0.4$, $I_0 = 800$, and $I_t = 880$: $P_t = 100\,[0.6 + 0.4 \times 1.1] = \$104.00$. The contract must name the index, the publication date used, a fallback if the index is unavailable, and the rounding rule.

#### Multilateral netting

When firms owe each other in several directions, settling only net positions cuts the number and size of payments:

$$\text{net}_i = \sum_j (o_{ji} - o_{ij}), \qquad \text{net settlement volume} = \tfrac{1}{2}\sum_i \lvert \text{net}_i \rvert$$

Here $o_{ij}$ is the amount firm $i$ owes firm $j$.

**Example**

Firm A owes B 100, B owes C 80, and C owes A 60. Gross obligations total 240. The net positions are A: −40, B: +20, C: +20, so the net settlement volume is $(40+20+20)/2 = 40$. A pays 20 to B and 20 to C, a compression of $1 - 40/240 \approx 83\%$. Netting requires legal certainty that set-off is enforceable, including in insolvency.

#### Early payment and supplier finance

**Dynamic discounting.** The buyer pays early from its own cash in exchange for a discount. A term of 2/10 net 30 (2% discount if paid within 10 days, otherwise due in 30) has an implied annualized return of:

$$r = \frac{d}{1-d}\cdot\frac{365}{N_{full}-N_{disc}} = \frac{0.02}{0.98}\cdot\frac{365}{20} \approx 37.2\%$$

A supplier with cheaper credit available would not choose to forgo that discount unless it has to. A buyer that imposes it on a financially stretched supplier is effectively lending at a high rate.

**Reverse factoring (approved payable finance).** The buyer approves an invoice, a financier pays the supplier early at a discount priced on the buyer's credit, and the buyer pays the financier at the original due date.

**Example**

A $200,000 invoice approved by the buyer is due in 90 days. The supplier asks for payment on day 10, so the financing period is 80 days. Using an actual/360 convention:

- Financier price at 6% (buyer-based): $200{,}000 \times 0.06 \times 80/360 = \$2{,}666.67$. The supplier receives $197,333.33.
- Supplier's own borrowing at 14%: $200{,}000 \times 0.14 \times 80/360 = \$6{,}222.22$.
- Saving for the supplier: $3,555.56.

A shared ledger can register each approved invoice once, which prevents the same receivable from being financed twice. Supplier finance programs have accounting and disclosure implications, covered in the accounting section below.

#### Delivery-secret release

A hash-time-locked pattern gives proof of handover:

1. At dispatch, the contract stores $h = H(s)$ for a random secret $s$, and $s$ is delivered only to the intended receiver (for example as a QR code).
2. At handover, the receiver (or the carrier's app) presents $s$.
3. The contract checks $H(s) = h$ and releases payment, provided the timeout has not expired.

The pattern proves that someone with access to the secret was present at handover. It does not prove the condition of the goods, and a leaked secret defeats it. Pair it with inspection and a dispute window.

### Payment Rails and Money Representation

| Option | Finality and speed | Programmability | Considerations |
| --- | --- | --- | --- |
| Batch bank transfers (ACH, SEPA credit transfer) | Hours to days; reversible in some schemes | Instruction through bank API or file | Cheap, universal; slow reconciliation |
| High-value real-time gross settlement (RTGS) and wires | Final on settlement, same day | Instruction through bank channels | Higher fees; cut-off times |
| Instant payment schemes (for example FedNow, SEPA Instant, Pix, UPI, Faster Payments) | Seconds; irrevocable once accepted | Instruction through API | Coverage and limits vary by country; weak cross-border support |
| Cross-border correspondent banking | Hours to days | Message-based (ISO 20022) | Fees, FX, intermediary delays |
| Virtual cards and commercial cards | Card network rules | Single-use or merchant-locked numbers | Interchange cost; supplier acceptance |
| Tokenized bank deposits | Depends on bank and network | Programmable on a ledger | Bank liability; interoperability between banks is still developing |
| Regulated stablecoins | Ledger finality | Fully programmable | Issuer, reserve, and regulatory risk; on/off-ramp; freeze capability |
| Wholesale central bank money on a ledger | Final in central bank money | Programmable in pilots | Mostly institutional; availability varies [verify current status] |

**Payment messaging.** ISO 20022 defines the dominant structured payment message family:

| Message | Purpose |
| --- | --- |
| pain.001 | Customer credit transfer initiation (company to bank) |
| pain.002 | Customer payment status report |
| pacs.008 | Financial-institution credit transfer (bank to bank) |
| camt.053 | End-of-day bank statement |
| camt.054 | Debit/credit notification |
| remt.001 | Remittance advice |

Structured remittance data (invoice numbers, order references) enables automatic reconciliation.

**Atomic versus two-phase settlement**

- **On-ledger money:** one transaction can check the trigger, debit the payer, and credit the payees. If any step fails, nothing happens.
- **Off-ledger money:** the contract emits a payment instruction, the adapter submits it, and a confirmation returns later. Failure cases are:
  - The contract marks paid but the bank rejects the transfer.
  - The bank pays but the contract is not updated.
  - A retry produces a duplicate payment.The standard controls are an **idempotency key** per instruction, an explicit `PaymentPending` state, reconciliation of bank confirmations against contract events, and a retry and escalation procedure.

**Stablecoin and tokenized-money considerations**

- Reserve quality, redemption rights, and issuer solvency determine whether a token is worth par in all conditions.
- Some issuers can freeze or blacklist addresses. A frozen escrow blocks settlement, so contracts should allow an alternative payout route.
- Legal status of the payment (whether it discharges the debt) must be agreed in the contract.
- Regulation is evolving. The EU Markets in Crypto-Assets Regulation (MiCA) sets rules for fiat-referenced tokens, and the United States enacted stablecoin legislation in 2025 [verify implementation rules and effective dates]. Other jurisdictions differ.
- Cross-border tiers face foreign exchange risk. Payment-versus-payment (PvP) arrangements settle both currency legs together, avoiding the time-zone exposure known as Herstatt risk.

**Sub-tier access to payments.** A Tier-3 supplier need not hold tokens or run a node. A payment adapter can convert contract instructions into a local bank transfer to a verified account of record.

### Enterprise Integration and Accounting

**Document mapping**

| Business document | ANSI X12 | UN/EDIFACT | Other | Role in settlement |
| --- | --- | --- | --- | --- |
| Purchase order | 850 | ORDERS | API / JSON | Defines price, quantity, terms |
| Advance ship notice | 856 | DESADV | EPCIS event | Announces expected delivery |
| Receiving advice | 861 | RECADV | Scan or sensor event | Goods-receipt trigger |
| Invoice | 810 | INVOIC | Peppol BIS (UBL), EN 16931 e-invoice | Matching and payment demand |
| Payment order and remittance advice | 820 | REMADV | ISO 20022 pain.001, remt.001 | Instruction and explanation of payment |
| Shipment status | 214 | IFTSTA | Telematics API | Transit milestones |

**Accounting entries for a matched purchase** (GR/IR = goods received, invoice received clearing account)

| Event | Debit | Credit |
| --- | --- | --- |
| Goods receipt | Inventory | GR/IR clearing |
| Invoice matched | GR/IR clearing | Accounts payable |
| Price within tolerance but different from PO | Purchase price variance | Accounts payable (or GR/IR) |
| Payment confirmed | Accounts payable | Bank |

A settlement contract generates the business events, and the ERP posts the entries. A mismatch between the contract's "Paid" status and the bank statement is a reconciliation break that must be worked.

**Master data and identity**

- GS1 keys give stable identifiers: the GLN (Global Location Number) identifies parties and locations, the GTIN identifies trade items, and the SSCC identifies logistic units.
- Supplier bank details are a fraud target (business email compromise). Bind the payment destination to a verified account, require multi-party approval and a cooling-off period for changes, and alert on changes.
- A unique invoice-ID registry and duplicate detection prevent paying or financing the same invoice twice.

### Implementation Example: Three-Way Match and Payment Waterfall

The following Python module implements a three-way match with tolerances, a retention hold, a basis-point waterfall, and idempotent settlement. All amounts are integers in cents.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class OrderLine:
    qty: int
    unit_price: int  # cents


def three_way_match(po, received_qty, inv, qty_tol_pct=3.0, price_tol_pct=1.0):
    """Return (decision, payable_cents, reasons)."""
    if received_qty == 0:
        return "HOLD", 0, ["no goods receipt"]
    reasons = []
    price_dev = abs(inv.unit_price - po.unit_price) * 100 / po.unit_price
    if price_dev > price_tol_pct:
        reasons.append(f"price deviation {price_dev:.2f}% exceeds {price_tol_pct}%")
    if inv.qty > po.qty:
        reasons.append("invoiced quantity exceeds PO quantity")
    if inv.qty > received_qty:
        over = (inv.qty - received_qty) * 100 / received_qty
        if over > qty_tol_pct:
            reasons.append(
                f"invoiced quantity exceeds receipt by {over:.2f}% (limit {qty_tol_pct}%)"
            )
    if reasons:
        return "HOLD", 0, reasons
    payable_qty = min(inv.qty, received_qty)
    return "APPROVE", payable_qty * po.unit_price, []


def waterfall(net_cents, shares_bp):
    """Split by basis-point shares (sum 10_000). Remainder goes to the first payee."""
    assert sum(shares_bp.values()) == 10_000
    out = {k: net_cents * bp // 10_000 for k, bp in shares_bp.items()}
    remainder = net_cents - sum(out.values())
    out[next(iter(out))] += remainder
    return out


class SettlementEngine:
    def __init__(self, retention_bp=500):
        self.retention_bp = retention_bp
        self.paid = {}      # invoice_id -> payouts (idempotency record)
        self.retained = 0

    def settle(self, invoice_id, payable, shares_bp):
        if invoice_id in self.paid:
            return "DUPLICATE", self.paid[invoice_id]
        retention = payable * self.retention_bp // 10_000
        payouts = waterfall(payable - retention, shares_bp)
        self.retained += retention
        self.paid[invoice_id] = payouts
        return "SETTLED", payouts


if __name__ == "__main__":
    po = OrderLine(qty=1000, unit_price=1250)
    shares = {"Tier-1": 4000, "Tier-2": 3500, "Tier-3": 2500}
    engine = SettlementEngine()
    cases = [
        ("INV-A", 1000, OrderLine(1000, 1250)),
        ("INV-B", 980, OrderLine(1000, 1250)),
        ("INV-C", 950, OrderLine(1000, 1250)),
        ("INV-D", 1000, OrderLine(1000, 1290)),
    ]
    for inv_id, received, inv in cases:
        decision, payable, reasons = three_way_match(po, received, inv)
        print(f"{inv_id}: {decision}  payable={payable / 100:,.2f}")
        for r in reasons:
            print("   reason:", r)
        if decision == "APPROVE":
            status, payouts = engine.settle(inv_id, payable, shares)
            print("   ", status, {k: f"{v / 100:,.2f}" for k, v in payouts.items()})
    status, _ = engine.settle("INV-B", 1_225_000, shares)
    print("Replay INV-B:", status)
    print(f"Retention held: {engine.retained / 100:,.2f}")
```

**Output**



```
INV-A: APPROVE  payable=12,500.00
    SETTLED {'Tier-1': '4,750.00', 'Tier-2': '4,156.25', 'Tier-3': '2,968.75'}
INV-B: APPROVE  payable=12,250.00
    SETTLED {'Tier-1': '4,655.01', 'Tier-2': '4,073.12', 'Tier-3': '2,909.37'}
INV-C: HOLD  payable=0.00
   reason: invoiced quantity exceeds receipt by 5.26% (limit 3.0%)
INV-D: HOLD  payable=0.00
   reason: price deviation 3.20% exceeds 1.0%
Replay INV-B: DUPLICATE
Retention held: 1,237.50
```

Notes on the result:

- INV-B was invoiced for 1,000 units but only 980 arrived. The variance is within tolerance, so the engine pays for 980 units, not 1,000.
- For INV-B the net after 5% retention is 1,163,750 cents. Flooring gives 465,500, 407,312, and 290,937 cents, a remainder of 1 cent that goes to Tier-1 (465,501).
- The replay of INV-B is rejected, which is the idempotency control that prevents duplicate payment.
- A production engine would add currency handling, tax lines, partial releases, persistence, and signed, audited approvals.

### Implementation Example: Escrow Contract

The following Solidity contract implements an escrow with quorum-attested delivery, an inspection window, a dispute path, a deadline refund, and a split payout using pull payments. It is illustrative, unaudited, and not production-ready.

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transfer(address to, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

contract SupplyEscrow {
    enum Status { None, Funded, Delivered, Disputed, Settled, Refunded }

    struct Order {
        address buyer;
        uint128 amount;
        uint64  deadline;
        uint64  inspectionEnds;
        uint8   attestations;
        Status  status;
        address[] payees;
        uint16[]  sharesBp; // must sum to 10_000
    }

    IERC20  public immutable token;
    address public immutable arbiter;
    uint8   public immutable quorum;
    uint64  public immutable inspectionWindow;

    mapping(address => bool) public isAttestor;
    mapping(bytes32 => Order) private orders;
    mapping(bytes32 => mapping(address => bool)) private hasAttested;
    mapping(address => uint256) public claimable;

    event Funded(bytes32 indexed id, address indexed buyer, uint256 amount);
    event Delivered(bytes32 indexed id, uint64 inspectionEnds);
    event Disputed(bytes32 indexed id);
    event Settled(bytes32 indexed id);
    event Refunded(bytes32 indexed id);

    constructor(
        IERC20 _token,
        address _arbiter,
        address[] memory attestors,
        uint8 _quorum,
        uint64 _window
    ) {
        require(_quorum > 0 && _quorum <= attestors.length, "bad quorum");
        token = _token;
        arbiter = _arbiter;
        quorum = _quorum;
        inspectionWindow = _window;
        for (uint256 i = 0; i < attestors.length; ++i) isAttestor[attestors[i]] = true;
    }

    function fund(
        bytes32 id,
        uint128 amount,
        uint64 deadline,
        address[] calldata payees,
        uint16[] calldata sharesBp
    ) external {
        require(orders[id].status == Status.None, "exists");
        require(amount > 0 && deadline > block.timestamp, "bad terms");
        require(payees.length > 0 && payees.length <= 10, "bad payees");
        require(payees.length == sharesBp.length, "length mismatch");
        require(_sum(sharesBp) == 10_000, "shares != 100%");
        require(token.transferFrom(msg.sender, address(this), amount), "transfer failed");

        Order storage o = orders[id];
        o.buyer = msg.sender;
        o.amount = amount;
        o.deadline = deadline;
        o.status = Status.Funded;
        o.payees = payees;
        o.sharesBp = sharesBp;
        emit Funded(id, msg.sender, amount);
    }

    function attestDelivery(bytes32 id) external {
        Order storage o = orders[id];
        require(isAttestor[msg.sender], "not attestor");
        require(o.status == Status.Funded, "bad state");
        require(!hasAttested[id][msg.sender], "already attested");
        hasAttested[id][msg.sender] = true;
        if (++o.attestations >= quorum) {
            o.status = Status.Delivered;
            o.inspectionEnds = uint64(block.timestamp) + inspectionWindow;
            emit Delivered(id, o.inspectionEnds);
        }
    }

    function dispute(bytes32 id) external {
        Order storage o = orders[id];
        require(msg.sender == o.buyer, "only buyer");
        require(o.status == Status.Delivered && block.timestamp < o.inspectionEnds, "not disputable");
        o.status = Status.Disputed;
        emit Disputed(id);
    }

    function release(bytes32 id) external {
        Order storage o = orders[id];
        require(o.status == Status.Delivered, "bad state");
        require(block.timestamp >= o.inspectionEnds, "inspection open");
        o.status = Status.Settled;      // effects before any credit
        _credit(o);
        emit Settled(id);
    }

    function resolve(bytes32 id, bool refundBuyer) external {
        require(msg.sender == arbiter, "only arbiter");
        Order storage o = orders[id];
        require(o.status == Status.Disputed, "bad state");
        if (refundBuyer) {
            o.status = Status.Refunded;
            claimable[o.buyer] += o.amount;
            emit Refunded(id);
        } else {
            o.status = Status.Settled;
            _credit(o);
            emit Settled(id);
        }
    }

    function cancelAfterDeadline(bytes32 id) external {
        Order storage o = orders[id];
        require(o.status == Status.Funded && block.timestamp > o.deadline, "not cancellable");
        o.status = Status.Refunded;
        claimable[o.buyer] += o.amount;
        emit Refunded(id);
    }

    function withdraw() external {
        uint256 amt = claimable[msg.sender];
        require(amt > 0, "nothing to withdraw");
        claimable[msg.sender] = 0;      // zero before transfer
        require(token.transfer(msg.sender, amt), "transfer failed");
    }

    function statusOf(bytes32 id) external view returns (Status) {
        return orders[id].status;
    }

    function _credit(Order storage o) private {
        uint256 paid;
        for (uint256 i = 1; i < o.payees.length; ++i) {
            uint256 part = uint256(o.amount) * o.sharesBp[i] / 10_000;
            claimable[o.payees[i]] += part;
            paid += part;
        }
        claimable[o.payees[0]] += uint256(o.amount) - paid; // remainder to first payee
    }

    function _sum(uint16[] calldata xs) private pure returns (uint256 total) {
        for (uint256 i = 0; i < xs.length; ++i) total += xs[i];
    }
}
```

**Design notes**

- **Pull payments:** payees call `withdraw()`. One payee whose address reverts on receipt cannot block the others.
- **Checks-effects-interactions:** state changes happen before any token transfer, and the claimable balance is zeroed before it is sent.
- **Arbiter and attestors are trust points.** The arbiter is a single address with no timeout. In production, use a multi-party arbiter, a fallback if the arbiter is unresponsive, and an on-chain governance path for changing attestors.
- **Token assumptions:** the code assumes a standard ERC-20 that returns `true`. Some tokens return nothing, charge a fee on transfer, or can freeze addresses. Use a vetted safe-transfer library and test with the exact token.
- **Not covered:** retention, partial deliveries, price adjustments, penalties, signature-based attestations (for example EIP-712), and upgrade control. The constructor also does not check that the attestor list has no duplicates.
- **Block timestamps** are validator-set. Do not rely on them for tight timing.
- Behavior may vary by compiler version and network. Test with a framework, review, and audit before use.

### Legal and Regulatory Considerations

Rules vary by jurisdiction and change over time, so verify them with counsel before design decisions.

| Area | Consideration |
| --- | --- |
| Contract formation and electronic signature | Many jurisdictions recognize electronic contracts and signatures (for example the US E-SIGN Act and UETA, which also addresses automated transactions; the EU eIDAS framework). The UK Law Commission concluded in 2021 that existing English law can generally accommodate smart legal contracts [verify current position]. |
| Code versus prose | State which prevails in a conflict. Ricardian linkage (a hash of the legal text stored with the code) and an arbitration clause for code errors help. |
| Late-payment rules | The EU Late Payment Directive (2011/7/EU) sets a default 30-day term for business payments, with up to 60 days by express agreement unless grossly unfair. A proposal to tighten it has been in progress [verify status]. US federal and many state prompt-payment laws also apply. |
| Payment services and money transmission | Moving customer funds can require licenses. Using a regulated bank or payment institution as the settlement agent avoids holding client money directly. |
| Stablecoins and tokenized money | Subject to evolving regimes, including MiCA in the EU and US stablecoin legislation enacted in 2025 [verify details]. |
| AML, sanctions, KYC | All payees must be screened. Automated payment cannot bypass screening. |
| Tax | VAT or GST, withholding, and invoicing rules must be reflected in the amounts and records. E-invoicing mandates are expanding in many countries. |
| Data protection | Do not place personal data on a shared ledger. Store references or salted hashes. |
| Insolvency and mandatory law | Automatic execution may conflict with insolvency stays, set-off limits, or consumer protection law. Contracts need a legal override ("break-glass") path. |
| EU Data Act | Article 36 sets requirements (robustness, safe termination, access control, archiving) for smart contracts used to execute data-sharing agreements, applicable from September 2025 [verify scope]. |
| Evidence | Retain evidence packages (signed events, hashes, source documents) in a form acceptable to courts and auditors. |

**Accounting and disclosure.** Supplier finance arrangements carry disclosure requirements: amendments to IAS 7 and IFRS 7 on supplier finance arrangements have applied since 2024, with corresponding US requirements (FASB ASU 2022-04) [verify current text]. Buyers should also consider whether extended terms through a finance program change the classification of payables. Revenue and expense recognition follows the contract's substance, not the settlement mechanism.

**Standards**

| Standard | Relevance |
| --- | --- |
| ISO 20022 | Payment messaging and structured remittance data |
| EN 16931 and Peppol BIS | Structured e-invoicing |
| GS1 identification keys and EPCIS | Identifiers and event data for triggers |
| ISO/TC 307 (including ISO 22739 terminology) | Blockchain and DLT vocabulary |
| W3C Verifiable Credentials | Signed attestations such as certifications and inspection results |

### Security and Exception Handling

**Threats and mitigations**

| Threat | Description | Mitigation |
| --- | --- | --- |
| Reentrancy | An external call lets a callee re-enter before state is updated | Checks-effects-interactions; reentrancy guards; pull payments |
| Access-control flaws | Unauthorized caller triggers settlement or changes parties | Role checks; multi-signature for sensitive functions; tests for every privileged function |
| Rounding and arithmetic errors | Lost or created value in splits | Integer minor units; explicit remainder rule; invariant tests that payouts sum to the total |
| Oracle or attestor compromise | False delivery or quality events | Signed data; $m$-of-$n$ quorum; independent sources; dispute window |
| Key compromise | Stolen signing keys act as an organization | Hardware security modules; key rotation; revocation procedure |
| Signature replay | A valid signed message is reused | Nonces; domain separation (chain ID, contract address); expiry |
| Front-running (public chains) | Observers reorder or copy pending transactions | Commit-reveal; private transaction pools; permissioned networks |
| Token behavior | Fee-on-transfer, rebasing, non-standard returns, address freezing | Vetted token allowlist; safe-transfer wrappers; alternative payout route |
| Payment diversion | Fraudulent change of bank details or payee | Verified payee registry; change approval and cooling-off; alerts |
| Upgrade abuse | One party changes rules after signing | Timelocks; multi-party approval; versioned contracts; disclosure to counterparties |
| Denial of service | A reverting payee or flooded queue blocks settlement | Pull payments; bounded loops; rate limits |
| Duplicate payment | A retry or replay pays twice | Idempotency keys; invoice-ID registry; reconciliation |

**Exception handling**

- **Partial delivery:** pay received quantity only; keep the remainder open until the deadline.
- **Returns and rejections:** a rejection path with a reason code, evidence, and an automatic or arbitrated outcome.
- **Substitutions and change orders:** require both parties' signatures on an amended order before the contract accepts a new price or quantity.
- **Force majeure and disruptions:** allow a documented, multi-party pause or extension.
- **Disputes:** freeze the disputed amount only, and release undisputed items where the contract allows partial settlement.
- **Break-glass:** a multi-party, logged override for legal or safety events, defined in advance.
- **Audit trail:** record who triggered each transition, on what evidence, and under which rule version.

### Governance and Sub-Tier Participation

- **Who writes and changes the rules:** changes to tolerance, split, or payment-term parameters need the agreement of every affected party. Small suppliers should not have terms changed unilaterally by a dominant buyer.
- **Privacy of terms:** share tables and prices are commercially sensitive. Use private channels or private data so that a Tier-3 supplier does not see the OEM's margin, and keep evidence hashes visible to those who need them.
- **Participation:** sub-tier suppliers can interact through a web portal, an ERP or EDI adapter, or a managed service. Pure delegation of keys to a platform weakens non-repudiation unless the supplier keeps approval authority.
- **Dispute resolution:** name the arbiter, the evidence rules, the time limits, and the cost allocation before the first transaction.
- **Exit:** define how a member leaves and how open contracts are completed or transferred.
- **Competition law:** sharing price or volume data across competitors can raise antitrust concerns. Obtain advice.

### Deployment Methodology

1. **Define the decision and the pain point:** for example, invoice dispute time, sub-tier payment delays, or retention release.
2. **Test the need for shared logic:** use a conventional ERP or bank API if one party can run the process.
3. **Agree commercial and legal terms first:** payment terms, tolerance, penalties, governing law, which source prevails (code or prose).
4. **Choose identifiers and event standards:** GS1 keys, EPCIS events, ISO 20022 messages, e-invoicing format.
5. **Design triggers and attestation:** sources, quorum, evidence, windows, fail-safe behavior.
6. **Select the settlement route:** on-ledger tokens, bank API, or a payment institution as agent; define reconciliation.
7. **Build and test:** unit tests, property tests (payouts always sum to the total), simulated failures (rejected payment, duplicate trigger, oracle outage), independent security review.
8. **Pilot with a limited supplier set:** parallel-run against the existing process and compare outcomes.
9. **Integrate with finance:** posting rules, payment approvals, treasury cash forecasts, audit access.
10. **Operate:** monitor exceptions, attestor health, reconciliation breaks, and key and certificate lifecycle.
11. **Review value regularly:** retire or simplify parts that do not pay for themselves.

### KPIs and ROI

| KPI | Definition |
| --- | --- |
| STP rate | Invoices settled with no manual touch divided by total invoices |
| Invoice-to-payment cycle time | Days from goods receipt to payment confirmation |
| On-time payment rate | Payments made on or before the due date divided by total payments |
| Dispute rate and resolution time | Disputed settlements as a share of total, and average days to resolve |
| Exception rate by cause | Holds by reason: price, quantity, missing receipt, bank rejection |
| Reconciliation break rate | Payments whose contract status and bank record disagree |
| Duplicate-payment incidents | Count and value |
| Early-payment adoption | Share of eligible invoices paid early, and average days accelerated |
| Sub-tier funding gap | Average $G$ for suppliers in each tier |
| Cost per invoice | Process cost divided by invoices settled |
| Attestation latency | Time from physical receipt to quorum |
| Platform availability | Uptime of ledger, oracle, and payment adapter |

**STP example.** In a month with 12,000 invoices, 9,000 are settled automatically, so $STP = 9{,}000/12{,}000 = 75\%$. The other 3,000 need a person to resolve a mismatch.

**Working-capital value.** Extending buyer payment days from 60 to 75 on $500 million of annual spend releases $\frac{500{,}000{,}000}{365} \times 15 \approx \$20.5$ million of working capital. At an 8% cost of funds the annual value is about $1.64 million. The benefit comes from shifting funding costs onto suppliers, and in practice suppliers may price it into their quotes or resist it. Settlement automation is more defensible when it shortens payment time or lowers supplier financing cost.

**ROI example (hypothetical figures)**

An OEM-led network automates settlement for 40,000 invoices per year:

- Build and integration: $350,000 one-time.
- Annual run cost (platform, support, governance): $120,000.
- Processing savings: 40,000 invoices × ($10.00 − $3.50) = $260,000.
- Fewer disputes and write-offs: $80,000.
- Lower supplier financing cost, shared with the buyer: $90,000.
- Annual benefit: $430,000. Net annual benefit: $430{,}000 - 120{,}000 = \$310{,}000$.

$$\text{Payback} = \frac{350{,}000}{310{,}000} \approx 1.13\ \text{years} \approx 13.5\ \text{months}$$

These figures are illustrative. A real case should add supplier onboarding costs, change management, and the sensitivity of benefits to participation and to the fraction of invoices that can be settled automatically.

### Troubleshooting and Failure Modes

| Symptom | Likely causes | Remedies |
| --- | --- | --- |
| High share of invoices on hold | Tolerances too tight; master-data mismatch; missing receipts | Tune tolerances using historical variance; align units of measure and part numbers; enforce receipt capture |
| Contract shows Paid but bank has no payment | Adapter failure after state update; bank rejection not processed | Use PaymentPending until confirmation; reconcile on camt.053 and camt.054; alert on unconfirmed instructions |
| Bank paid but contract shows Pending | Confirmation lost or delayed | Idempotent confirmation handling; periodic statement matching |
| Duplicate payment | Retry without idempotency; duplicate invoice | Idempotency keys; invoice-ID registry; duplicate detection before approval |
| Payment stuck in dispute | Arbiter unavailable; unclear evidence rules | Arbiter fallback and timeouts; evidence standards; partial release of undisputed amounts |
| Attestation never reaches quorum | Attestor offline; scanner not integrated; wrong identifiers | Redundant attestors; operational runbook; manual override with dual approval |
| False or disputed receipt | Mis-scan, wrong SSCC, collusion | Cross-check carrier and weight data; audits; penalties for false attestations |
| Rounding differences in splits | Float arithmetic; no remainder rule | Integer minor units; documented remainder assignment; invariant tests |
| Index-based price disputes | Wrong index date; unavailable publication | Name the index and fix the date convention; fallback rule |
| Sub-tier supplier is not paid | Missing bank details or verification; sanctions screening hold | Onboarding checklist; visible payment status; escalation path |
| Gas or fee spikes (public chains) | Fee market congestion | Batch settlements; use a permissioned or layer-2 network; fee caps |
| Token transfer fails | Frozen address; fee-on-transfer token; insufficient allowance | Alternative payout route; token allowlist; allowance checks |
| Ledger and ERP out of sync | Missed events; failed posting | Event replay with idempotent posting; daily reconciliation report |

**Key Points**

- Most settlement failures happen at boundaries: oracles, bank interfaces, master data, and governance, not in the contract logic.
- Design every transition for retry and replay, and test failures before go-live.
- Monitor exceptions as first-class KPIs. A growing exception queue means the automation is not delivering.

### Best Practices and Common Pitfalls

- Agree the legal and commercial terms first, then encode them. Code cannot repair an unclear agreement.
- Keep contracts small and auditable. Store hashes and status on the ledger, and keep documents and personal data off it.
- Use standard identifiers and message formats (GS1 keys, EPCIS, ISO 20022, structured e-invoices) so the design survives platform changes.
- Pay only on verified, signed, independently attested events, and define the fail-safe path for missing or conflicting data.
- Separate duties so that no single party controls triggers, rules, keys, and payment.
- Make every payment instruction idempotent and reconcile against the bank record daily.
- Include a dispute window, an arbiter, and a documented override path from the start.
- Design onboarding for small suppliers, and give them visibility of payment status.
- Common pitfalls: using a ledger where an ERP rule would do, treating attestations as truth, paying on a trigger from a single unverified source, ignoring bank-side failure modes, hard-coding tolerances that need tuning, letting a dominant buyer change terms unilaterally, and leaving upgrade keys with one party.

**Conclusion**

Smart contracts and automated settlement convert agreed commercial conditions into rules that run when verified events occur. In a tiered supply structure the value comes mainly from shorter and more transparent payment cascades, conditional release based on attested receipt, split payments that reach sub-tier suppliers, and auditable evidence of why each payment was made. The mechanism is only as reliable as its inputs and its legal and operational wrapper: independent attestation, explicit tolerances, idempotent payment and reconciliation, clear governance of rule changes, and enforceable underlying agreements. Where a single operator can run the logic, a conventional workflow or bank API is simpler. A shared contract layer becomes worthwhile when several firms need one trusted record of conditions and outcomes.

**Related Topics**

- Supply chain finance, reverse factoring, and dynamic discounting
- ISO 20022 payment messaging and structured remittance
- Tokenized deposits, stablecoins, and wholesale central bank money
- Oracle design and multi-party attestation
- EPCIS 2.0 events as settlement triggers
- Verifiable credentials for inspection and certification evidence
- Electronic bills of lading and transferable trade documents
- Smart contract security, testing, and formal verification
- E-invoicing standards (EN 16931, Peppol) and tax automation
- Late-payment regulation and fair payment practices
- Multilateral netting and treasury automation
- Dispute resolution and arbitration for automated agreements