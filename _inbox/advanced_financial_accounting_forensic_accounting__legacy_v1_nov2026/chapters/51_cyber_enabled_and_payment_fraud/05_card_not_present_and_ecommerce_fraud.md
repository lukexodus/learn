## Card Not Present and Ecommerce Fraud


### Definition and Scope

**Card-not-present (CNP) fraud** is the unauthorized or deceptive use of payment card credentials (or credentials-on-file, tokens, or digital wallet credentials) in a transaction where neither the physical card nor the cardholder is present at the point of interaction. **Ecommerce fraud** is the broader category covering CNP payments plus abuse of online merchant processes: account takeover, refund abuse, promotion abuse, and merchant-side manipulation.

CNP channels include:

- Web checkout and mobile app in-app purchases
- Mail order/telephone order (MOTO)
- Subscription and recurring billing, including merchant-initiated transactions (MIT)
- Marketplace and platform payments
- Digital wallets used in remote contexts
- Buy-now-pay-later (BNPL) and pay-by-link flows

Three concepts anchor the topic:

| Concept | Meaning |
| --- | --- |
| **Third-party fraud** | A criminal uses stolen or fabricated credentials without the genuine cardholder's knowledge. |
| **First-party misuse ("friendly fraud")** | The genuine cardholder (or someone in their household) makes or benefits from a purchase and then disputes it as unauthorized or not received. |
| **Merchant-side fraud** | The merchant, or someone inside it, manipulates transactions, refunds, reserves, or reporting. |

### Why the Topic Matters for Accountants and Forensic Examiners

CNP fraud is simultaneously an operational risk, a financial reporting risk, and a fraud-examination topic:

- **Revenue and receivables:** Sales may later be reversed by chargebacks, so revenue, refund liabilities, and processor receivables carry estimation risk.
- **Loss recognition:** Fraud losses, chargeback fees, and processor reserves need an accounting policy, a classification, and in some cases disclosure.
- **Internal control over financial reporting:** Payment reconciliations, refund authority, and reliance on third-party processors are common control-deficiency areas.
- **Financial statement fraud:** The ecommerce channel offers opportunities to fabricate or accelerate revenue and to hide losses.
- **Litigation and damages:** Forensic accountants quantify losses from breaches, e-skimming incidents, processor failures, and merchant disputes.

### Industry Structure: Parties, Flows, and Data Elements

#### Parties

- **Cardholder:** the account holder.
- **Merchant:** the seller, which may use a hosted checkout or its own payment page.
- **Payment service provider (PSP) or gateway:** transmits transaction data and may aggregate merchants as a payment facilitator.
- **Acquirer:** the merchant's bank or processor. It guarantees settlement to the merchant and carries merchant default risk.
- **Card network (scheme):** Visa, Mastercard, American Express, Discover, JCB, UnionPay and others. It sets rules, routes messages, and arbitrates disputes.
- **Issuer:** the cardholder's bank. It authorizes transactions, bears issuer-side fraud liability where the rules assign it, and initiates chargebacks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 345" width="100%" role="img" aria-label="Card not present payment and dispute flow (svg_diagram)">
<title>Card Not Present Payment and Dispute Flow (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Card Not Present Payment and Dispute Flow (svg_diagram)</text>
<rect x="30" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="87" y="140" text-anchor="middle" font-size="13" fill="currentColor">Cardholder</text>
<text x="87" y="158" text-anchor="middle" font-size="13" fill="currentColor">or Fraudster</text>
<rect x="170" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="227" y="140" text-anchor="middle" font-size="13" fill="currentColor">Merchant</text>
<text x="227" y="158" text-anchor="middle" font-size="13" fill="currentColor">Storefront</text>
<rect x="310" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="367" y="140" text-anchor="middle" font-size="13" fill="currentColor">PSP or</text>
<text x="367" y="158" text-anchor="middle" font-size="13" fill="currentColor">Gateway</text>
<rect x="450" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="507" y="150" text-anchor="middle" font-size="13" fill="currentColor">Acquirer</text>
<rect x="590" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="647" y="140" text-anchor="middle" font-size="13" fill="currentColor">Card</text>
<text x="647" y="158" text-anchor="middle" font-size="13" fill="currentColor">Network</text>
<rect x="730" y="110" width="115" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="787" y="150" text-anchor="middle" font-size="13" fill="currentColor">Issuer</text>
<line x1="146" y1="145" x2="169" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="286" y1="145" x2="309" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="426" y1="145" x2="449" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="566" y1="145" x2="589" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="706" y1="145" x2="729" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="157" y="100" text-anchor="middle" font-size="13" fill="currentColor">1</text>
<text x="297" y="100" text-anchor="middle" font-size="13" fill="currentColor">2</text>
<text x="437" y="100" text-anchor="middle" font-size="13" fill="currentColor">3</text>
<text x="577" y="100" text-anchor="middle" font-size="13" fill="currentColor">4</text>
<text x="717" y="100" text-anchor="middle" font-size="13" fill="currentColor">5</text>
<path d="M787 182 V262 H227 V184" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowhead)" />
<text x="507" y="284" text-anchor="middle" font-size="13" fill="currentColor">Dispute and chargeback return path (typically 30 to 120+ days after sale)</text>
<text x="450" y="314" text-anchor="middle" font-size="12" fill="currentColor">1 Order and card data | 2 Authorization request | 3 Acquirer routing | 4 Network routing</text>
<text x="450" y="331" text-anchor="middle" font-size="12" fill="currentColor">5 Issuer decision (approve, decline, or 3-D Secure challenge if required)</text>
</svg>

#### Transaction Lifecycle

1. **Authorization:** a real-time message asks the issuer whether the credential is valid and funds or credit are available. An approval is not proof that the true cardholder is transacting.
2. **Clearing:** the merchant submits captured transactions in batch through the acquirer and network.
3. **Settlement:** the acquirer pays the merchant, net of fees, refunds, chargebacks, and any reserve holdback.
4. **Dispute (post-settlement):** the issuer may debit the acquirer, which recovers the amount from the merchant.

#### Data Elements Used in Authentication and Investigation

| Data element | Role | Note |
| --- | --- | --- |
| PAN, expiry | Credential identifiers | Store hashed or tokenized forms for analytics. Raw PAN storage triggers PCI DSS scope. |
| CVV2/CVC2 | Proves access to the card's security code | Sensitive authentication data may not be stored after authorization. |
| AVS result | Compares billing address digits with issuer records | Coverage is strongest in the US, UK, and Canada. Results are partial or unavailable elsewhere. |
| 3-D Secure data (ECI, authentication value, directory server transaction ID) | Evidence of issuer authentication | Used for liability shift and as dispute evidence. |
| IP address, geolocation, proxy/VPN flags | Contextual risk | Can be spoofed. Treat as a signal, not proof. |
| Device ID or fingerprint, browser attributes | Links sessions, accounts, and cards | Persistent device linkage is a strong investigative pivot. |
| Email, phone, account age, login history | Identity and tenure signals | Disposable domains and newly created accounts are higher risk. |
| Shipping address, delivery method | Cash-out indicator | Freight forwarders, vacant properties, and reshippers are common. |
| Order attributes (SKU, value, quantity) | Risk context | High-resale goods, gift cards, and unusual basket composition. |

### Regulatory, Scheme, and Standards Landscape

#### Liability Allocation

- **EMV liability shift (card-present):** Chip-and-PIN adoption (US liability shift in October 2015) made counterfeit card-present fraud harder. Criminals migrated toward CNP channels, which have no chip protection.
- **3-D Secure liability shift (CNP):** When a transaction is fully authenticated or authentication was attempted under the rules, the issuer typically bears liability for fraud-coded disputes. Exceptions exist by network, region, and merchant category, so verify against current scheme rules.
- **Default CNP rule:** Absent authentication, the merchant generally bears liability for a CNP transaction the cardholder denies.

#### Cardholder Protections (United States)

- **Credit cards (Regulation Z, 12 CFR 1026.12(b); 15 U.S.C. §1643):** The cardholder's liability for unauthorized use is capped at $50.
- **Debit cards (Regulation E, 12 CFR 1005.6):** Liability tiers depend on how quickly the consumer reports the loss ($50, $500, or potentially unlimited). Banks typically offer zero-liability policies on top of this.

These protections push loss recovery to the issuer. The issuer then uses scheme dispute rules to push it onward to acquirers and merchants.

#### Strong Customer Authentication (PSD2, EEA and UK)

The second Payment Services Directive requires **strong customer authentication (SCA)** for most remote electronic payments. SCA requires two of three independent factors: knowledge, possession, inherence. For remote payments it also requires dynamic linking of the authentication to the amount and payee. Phased enforcement completed in 2021–2022.

Common exemptions include:

- **Low value:** under €30, with cumulative limits of €100 or 5 consecutive transactions.
- **Transaction risk analysis (TRA):** thresholds of €100, €250, and €500 depending on the PSP's reference fraud rate (13, 6, and 1 basis points respectively).
- **Recurring and merchant-initiated transactions**, once the initial transaction is authenticated.
- **Trusted beneficiaries** and secure corporate payment processes.

Reform proposals (a third Payment Services Directive and a Payment Services Regulation) aim to strengthen fraud-related liability rules. [Unverified: confirm the current legislative status before relying on specifics.]

#### Payment Card Industry Data Security Standard (PCI DSS)

PCI DSS is a contractual standard (not a statute) governing the protection of cardholder data. Version 4.0.1 is the current iteration. Requirements newly introduced in v4.0 as "future-dated" became mandatory on 31 March 2025. Two are directly relevant to e-skimming:

- **Requirement 6.4.3:** management and authorization of scripts loaded on payment pages.
- **Requirement 11.6.1:** a change- and tamper-detection mechanism for payment pages.

Merchants reduce scope by using hosted payment pages or iframes (self-assessment questionnaire SAQ A) versus embedding payment forms that touch their own pages (SAQ A-EP) or handling card data directly (SAQ D).

#### Scheme Monitoring Programs

Card networks run merchant monitoring programs keyed to chargeback and fraud ratios (for example, Mastercard's Excessive Chargeback Program, and Visa's dispute and fraud monitoring programs, which have been restructured into combined acquirer-level monitoring). Exceeding thresholds can trigger fees, remediation plans, increased reserves, or termination and listing on the Mastercard MATCH file (Member Alert to Control High-risk merchants). Thresholds, calculation windows, and fee schedules change periodically. [Unverified: confirm current thresholds; historically a chargeback ratio near 1% has been a common trigger zone.]

**Key Points**

- CNP fraud grew as chip authentication hardened card-present channels, a displacement effect.
- Absent authentication, liability for denied CNP transactions generally falls on the merchant.
- Authentication (3-D Secure, SCA) shifts liability, but SCA exemptions and scheme exceptions limit the shift.
- PCI DSS compliance is contractual and scope-driven. Script control on payment pages addresses e-skimming.

### Fraud Typologies

| Typology | Mechanism | Forensic indicators |
| --- | --- | --- |
| **Card testing / enumeration (BIN attacks)** | Bots submit many small authorizations to validate stolen cards or guess PAN/expiry/CVV combinations from a BIN range. | Bursts of low-value attempts, high decline ratios, many distinct cards per IP or device, sequential or clustered PANs. |
| **Stolen credential use (carding)** | Credentials from breaches, phishing, infostealer malware, or e-skimming are used on merchants. | Billing/shipping mismatches, new accounts, high-resale goods, expedited shipping. |
| **Account takeover (ATO)** | Credential stuffing or phishing gives access to a genuine customer account with stored cards. | Login from new device then immediate address or email change, password reset followed by high-value order. |
| **Synthetic and new-account fraud** | Fabricated identities open accounts or credit lines. | Thin-file identities, shared phone/device across accounts, rapid credit-limit use ("bust-out"). |
| **Friendly fraud / first-party misuse** | The genuine cardholder disputes a legitimate purchase (unrecognized descriptor, buyer's remorse, household member use, or deliberate abuse). | Delivery to cardholder's own address, device and IP match prior undisputed orders, use of digital goods, repeat dispute history. |
| **Triangulation fraud** | A fake storefront sells discounted goods. The fraudster fills those orders by purchasing from a legitimate merchant with stolen cards and shipping to the victim buyer. | Many unrelated recipient names per card, first-time customers, gift-flagged orders, shipping and billing in different countries. |
| **Reshipping and mule networks** | Goods shipped to intermediaries who forward them abroad. | Reshipper addresses, repeated drop locations, multiple cards to one address. |
| **E-skimming (Magecart-style)** | Malicious JavaScript injected into a checkout page or a third-party script captures card data entered by customers. | Unexpected scripts, outbound calls to unfamiliar domains, a later spike in fraud among cards used at the merchant (common point of purchase analysis). |
| **Refund and return abuse** | Fraudulent refund claims, "item not received" falsehoods, return of empty boxes or counterfeit goods, refunds to different tenders. | Refund-to-different-card, serial returners, employee-approved outlier refunds. |
| **Promotion, coupon, loyalty, and free-trial abuse** | Automated or multi-account exploitation of incentives. | Multi-accounting, shared devices, disposable emails. |
| **Gift card and digital goods fraud** | Rapidly monetized, hard to claw back. | Short time from order to redemption, high concentration in digital SKUs. |
| **Transaction laundering** | An illegitimate or prohibited seller processes payments through a legitimate merchant's merchant ID (MID). | Website or product mismatch with merchant category code (MCC), unusual average ticket, unexplained descriptors. |
| **Credit card factoring/laundering** | A merchant processes sales for another business. | Sales inconsistent with the merchant's known customers or inventory. |
| **Bust-out merchants** | A merchant builds normal volume, then spikes and vanishes before chargebacks arrive. | Sudden volume spike, rapid MCC drift, delayed delivery, high chargeback lag exposure. |
| **Social engineering and OTP interception** | Victim tricked into sharing one-time passwords, or SIM-swap redirects them. | Authenticated (3-D Secure) transactions later disputed, complaints citing impersonation. |
| **Bot-driven scalping and inventory hoarding** | Automated purchasing of limited inventory using stolen or synthetic payment instruments. | Millisecond-level checkout times, headless-browser signatures. |

#### Fraud Lifecycle

```mermaid
flowchart LR
    A["Data acquisition: breaches, phishing, infostealers, e-skimming, dark-web card shops"] --> B["Validation: card testing and BIN attacks"]
    B --> C["Monetization: high-resale goods, gift cards, digital goods, travel"]
    C --> D["Cash-out: reshippers, drop addresses, resale, money mules"]
    D --> E["Detection: cardholder notices, issuer flags, common point of purchase analysis"]
    E --> F["Chargeback filed 30 to 120+ days after sale"]
    F --> G["Merchant loss: reversed revenue, lost goods, fees, ratio penalties"]
```

The time lag between steps C and F is a defining feature for accountants. Losses are economically incurred when goods ship but become visible in the ledger only as disputes arrive, so period-end estimation is unavoidable.

### Authentication and Prevention Technologies

#### Basic Verification Signals

- **Address Verification Service (AVS):** compares the numeric portions of the billing address with issuer records. Results are returned as codes, and merchants set accept/review/decline policies per code.
- **CVV2/CVC2:** shows possession of card data, but criminals who obtained the data through skimming or phishing often have it.
- **Neither** is authentication in the liability-shift sense.

#### 3-D Secure (EMV 3DS)

**3-D Secure** is a protocol that lets the issuer authenticate the cardholder during an online payment. The merchant or PSP's 3DS server sends data to the network's directory server, which routes it to the issuer's access control server (ACS). EMV 3DS (version 2.x) replaced the older 3DS 1.0 (sunset by the major networks in 2022) and passes substantially more contextual data (device, account history, shipping details). That enables **risk-based authentication**:

- **Frictionless flow:** the issuer approves authentication from the data alone, with no customer interaction.
- **Challenge flow:** the issuer requires an additional step (OTP, biometric, or app approval).

Network brands include Visa Secure, Mastercard Identity Check, and American Express SafeKey.

Typical **Electronic Commerce Indicator (ECI)** values recorded on authenticated transactions:

| Network | Fully authenticated | Authentication attempted | Not authenticated |
| --- | --- | --- | --- |
| Visa (and similar) | 05 | 06 | 07 |
| Mastercard | 02 | 01 | 00 |

Forensic note: ECI values are evidence in dispute representment and a data-quality test. Orders coded fully authenticated without a corresponding authentication record warrant investigation.

#### Tokenization

- **Network (payment) tokens** replace the PAN with a token usable only in a defined context (a specific merchant, device, or wallet). A stolen token has limited use elsewhere.
- **Gateway tokens** (PSP-vault tokens) reduce PCI scope but are usable only with that PSP.
- Network tokens also help recurring and card-on-file payments by supporting automatic credential updates.

#### Device, Behavioral, and Network Intelligence

- **Device fingerprinting** links sessions and detects emulators or spoofed environments.
- **Behavioral biometrics** examine typing cadence, mouse and touch patterns, and navigation behavior.
- **Bot management** uses rate limiting, challenge-response tests, and traffic anomaly detection.
- **Consortium and network data** share fraud signals across merchants and processors.
- **Passkeys (FIDO2/WebAuthn)** reduce credential-phishing and ATO exposure.

**Key Points**

- No single signal is decisive. Layered controls combine pre-authorization, authorization-time, and post-authorization checks.
- 3-D Secure data are both a prevention measure and the primary liability-shift evidence.
- Tokenization limits the value of stolen data, while hosted payment fields reduce PCI scope and e-skimming exposure.

### Detection Analytics and Decision Economics

#### Rules and Models

- **Rules:** velocity limits (attempts per card, device, IP, or email over a time window), geographic mismatches (IP versus billing country), shipping and billing mismatch, high-risk SKUs, and blocklists.
- **Machine learning:** gradient-boosted trees and similar supervised models score transactions. Unsupervised anomaly detection and graph analytics find rings sharing devices, addresses, or cards.
- **Manual review:** analysts handle the gray zone between auto-approve and auto-decline.
- **Labels:** chargebacks arrive months later, which creates label delay. Models trained only on chargebacks undercount fraud that was never disputed and mislabel unrecognized legitimate purchases.

#### Core Metrics

$$\text{Chargeback Ratio (count)} = \frac{\text{Chargebacks received in period}}{\text{Settled transactions in period}} \times 100\%$$

Some programs use the prior period's transactions in the denominator, so confirm the definition.

$$\text{Fraud Rate (bps)} = \frac{\text{Fraud Value}}{\text{Sales Value}} \times 10{,}000$$



$$\text{Precision} = \frac{TP}{TP + FP} \qquad \text{Recall} = \frac{TP}{TP + FN}$$

Other metrics: authorization (approval) rate, false-positive (false decline) ratio, manual review rate, dispute win rate, and fraud loss as a percentage of revenue.

The **total cost of fraud** exceeds the disputed amount. It includes:

- the lost goods and shipping
- chargeback and network fees
- manual review labor
- investigation and dispute handling
- penalties and elevated reserves
- the lost margin and lifetime value from false declines

Industry surveys commonly report a cost multiplier above 1 per dollar of fraud. [Unverified: the magnitude varies by study, year, and sector.]

#### Decision Threshold Economics

Let $p$ be the estimated fraud probability, $L$ the net loss if a fraudulent order is approved, and $m$ the margin (plus any lifetime value) lost if a legitimate order is declined.

- Expected cost of approving: $pL$
- Expected cost of declining: $(1-p)m$

Decline when $pL > (1-p)m$, which simplifies to:

$$p^{*} = \frac{m}{L + m}$$

**Example**

An order of $200 has cost of goods of $120, outbound shipping of $10, and a chargeback fee of $20.

- If approved and fraudulent, the $200 is charged back, so the net loss is goods plus shipping plus fee: $L = 120 + 10 + 20 = 150$.
- If declined but legitimate, the lost contribution margin is $m = 200 - 120 - 10 = 70$.

$$p^{*} = \frac{70}{150 + 70} = 0.318$$

**Output**

Decline above roughly 31.8% estimated fraud probability. If the customer's expected future value adds $30 to $m$ (so $m = 100$), the threshold rises to $p^{*} = 100/250 = 40\%$. This is why high-lifetime-value customers deserve a higher tolerance for risk, and why optimizing a fraud model purely for fraud rate harms revenue.

### Chargebacks and Dispute Management

#### Common Reason Codes (Illustrative)

| Category | Visa | Mastercard | Meaning |
| --- | --- | --- | --- |
| Fraud, card-absent | 10.4 Other Fraud – Card-Absent Environment | 4837 No Cardholder Authorization | Cardholder denies making the CNP transaction. |
| Cardholder does not recognize | (typically coded under fraud or consumer dispute categories) | 4863 Cardholder Does Not Recognize – Potential Fraud | Often a descriptor problem or friendly fraud. |
| Monitoring-program fraud | 10.5 Visa Fraud Monitoring Program | (program-specific) | Issuer-protection provision tied to monitored merchants. |
| Consumer disputes | 13.x series (e.g., not received, not as described, cancelled subscription) | 4853 / 4855 / 4841 etc. | Service and delivery disputes. These are not fraud, and 3-D Secure does not protect against them. |

Code numbering and rules change over time, so confirm against current network documentation. Amex and Discover use different code sets.

#### Dispute Lifecycle

```mermaid
flowchart TD
    A["Cardholder disputes charge with issuer"] --> B["Issuer assigns reason code and issues chargeback"]
    B --> C["Acquirer debits merchant and charges dispute fee"]
    C --> D{"Merchant response"}
    D -->|"Accept"| E["Loss recognized and fee expensed"]
    D -->|"Represent with evidence"| F["Representment submitted through acquirer"]
    F --> G{"Issuer review"}
    G -->|"Accepts evidence"| H["Funds returned to merchant"]
    G -->|"Rejects evidence"| I["Pre-arbitration"]
    I --> J{"Escalate"}
    J -->|"Yes"| K["Network arbitration with fees borne by the loser"]
    J -->|"No"| E
```

Filing windows are commonly up to 120 days from the transaction processing date or the expected delivery date, with some dispute categories allowing longer periods. This window drives the loss development pattern used for reserving.

#### Representment Evidence

Evidence packages for fraud disputes typically combine:

- AVS, CVV2, and 3-D Secure authentication data
- delivery proof (carrier tracking, signature, delivery photos)
- account history and login records
- device and IP logs
- customer communications
- proof of acceptance of terms
- usage logs for digital goods

**Visa Compelling Evidence 3.0 (CE 3.0)** lets a merchant defeat certain fraud disputes (code 10.4) by showing the cardholder previously made undisputed transactions with matching data elements (such as IP address, device ID or fingerprint, account ID, or shipping address). The prior transactions must fall within a defined look-back window (historically 120 to 365 days before the dispute). Requirements are detailed and change, so verify current conditions.

#### Pre-Dispute Tools

- **Order and transaction data sharing** (Visa Order Insight via Verifi, and Mastercard's Consumer Clarity via Ethoca) gives issuers purchase details at the point of inquiry to prevent disputes.
- **Alerts** (Ethoca Alerts, Verifi CDRN) notify merchants of confirmed fraud so they can refund and cancel shipment before a chargeback is filed.
- **Rapid Dispute Resolution** lets issuers and merchants auto-resolve disputes using merchant-defined rules.

#### Representment Economics

Contest a dispute when:

$$P_{win} \times A > C_{rep}$$

where $A$ is the recoverable amount (including fees if recoverable) and $C_{rep}$ is the cost to prepare and submit the case. Low-value disputes are often cheaper to accept, but accepted disputes still count toward monitoring-program ratios.

**Example (monitoring ratio)**

A merchant settles 100,000 transactions in a month and receives 1,200 chargebacks.

$$\text{Ratio} = \frac{1{,}200}{100{,}000} = 1.2\%$$

**Output**

A 1.2% count-based ratio would sit above a 1% reference point commonly associated with monitoring programs, which could trigger remediation obligations and higher fees. [Unverified: apply the current program thresholds and calculation method.]

**Key Points**

- Fraud-coded and consumer-dispute-coded chargebacks have different defenses, and 3-D Secure protects only against the former.
- Friendly fraud is mainly won or lost on evidence of the customer's identity linkage (CE 3.0, device and IP matches, delivery evidence).
- Accepting disputes keeps costs low per case but raises ratios, so cost-benefit analysis must include monitoring-program exposure.

### Accounting and Financial Reporting Treatment

#### Where CNP Fraud Appears in the Books

| Account area | Effect |
| --- | --- |
| Revenue and contract liabilities | Fraud-related reversals reduce revenue or are recorded as losses, depending on policy and facts. |
| Processor/PSP settlement receivable | Chargeback debits reduce amounts due from the acquirer. |
| Restricted cash or other receivables | Rolling reserves or holdbacks retained by the processor. |
| Inventory and cost of goods sold | Goods shipped on fraudulent orders are usually unrecoverable. |
| Operating expenses | Chargeback fees, network assessments, fraud tool costs, manual review labor. |
| Accrued liabilities | Estimated chargebacks not yet reported, assessments, and penalties. |
| Provision for contingencies | Regulatory fines and litigation tied to breaches. |

#### Revenue Versus Loss Classification

Accounting practice varies. Under ASC 606 and IFRS 15, revenue is recognized only when a valid contract exists with a customer, and consideration may be reduced for expected refunds (variable consideration, with refund liabilities).

- **Consumer-dispute chargebacks** (goods not received, defective, cancelled service) are generally treated as refunds, meaning a reduction of revenue.
- **Fraud chargebacks** (the genuine cardholder never contracted) are commonly recorded as operating loss expense because no enforceable contract with the cardholder existed. Some entities present them as contra-revenue. [Inference: classification is a policy and judgment area, so entities should document the policy, apply it consistently, and consider disclosure of significant amounts.]

#### Journal Entry Example

A merchant sells goods for $500 (cost $300) to a fraudster. A chargeback arrives later with a $25 network/acquirer fee.

**Example**

1. At sale (settlement receivable from the PSP):
   - Dr Settlement receivable (or Cash) 500
   - Cr Revenue 500
   - Dr Cost of goods sold 300
   - Cr Inventory 300
2. When the chargeback is debited, with the policy of recording fraud chargebacks as operating loss:
   - Dr Fraud loss expense 500
   - Dr Chargeback fee expense 25
   - Cr Settlement receivable (or Cash) 525
3. If goods are intercepted and returned to stock:
   - Dr Inventory 300
   - Cr Cost of goods sold (or fraud loss) 300

**Output**

The economic loss on this order is $325 (the $300 goods plus the $25 fee). Revenue of $500 and the $500 loss expense offset on a net basis, but gross presentation inflates both revenue and expenses. A forensic examiner testing gross revenue quality should look at this gross-up effect.

#### Estimating the Chargeback Liability

Because disputes arrive over a 30 to 120+ day window, period-end financial statements need an estimate of chargebacks not yet received. This resembles an insurance **loss development** problem. A common approach is the Bornhuetter-Ferguson (BF) method:

$$\text{Unreported} = S \times ELR \times (1 - \%\,\text{Reported})$$

where $S$ is the cohort's sales, $ELR$ is the expected chargeback (loss) ratio from history, and $\%\,\text{Reported}$ is the historical share of ultimate chargebacks already received at that cohort's age.

The accrual is then adjusted for the expected win rate on representment and for dispute fees:

$$\text{Accrual} = \text{Unreported} \times (1 - w) + \frac{\text{Unreported}}{\text{Avg. chargeback amount}} \times \text{Fee}$$

**Example**

As of November 30, assume the following. Expected chargeback ratio $ELR = 0.65\%$, expected representment win rate $w = 20\%$, average chargeback $100, and fee $25.

| Cohort | Sales | Age (months) | % reported (history) | Reported to date |
| --- | --- | --- | --- | --- |
| Aug | $1,800,000 | 3 | 92\% | $10,900 |
| Sep | $2,100,000 | 2 | 75\% | $10,400 |
| Oct | $2,000,000 | 1 | 45\% | $6,100 |
| Nov | $2,400,000 | 0 | 10\% | $1,700 |

```python
import pandas as pd

cohorts = pd.DataFrame({
    "cohort": ["Aug", "Sep", "Oct", "Nov"],
    "sales": [1_800_000, 2_100_000, 2_000_000, 2_400_000],
    "reported_cb": [10_900, 10_400, 6_100, 1_700],
    "pct_reported": [0.92, 0.75, 0.45, 0.10],
})

ELR = 0.0065      # expected chargeback ratio
WIN = 0.20        # expected representment win rate
FEE = 25          # fee per chargeback
AVG_CB = 100      # average chargeback amount

cohorts["expected_ultimate"] = cohorts["sales"] * ELR
cohorts["unreported"] = cohorts["expected_ultimate"] * (1 - cohorts["pct_reported"])
cohorts["bf_ultimate"] = cohorts["reported_cb"] + cohorts["unreported"]
cohorts["bf_rate_pct"] = cohorts["bf_ultimate"] / cohorts["sales"] * 100

unreported_total = cohorts["unreported"].sum()
accrual_principal = unreported_total * (1 - WIN)
accrual_fees = unreported_total / AVG_CB * FEE

print(cohorts[["cohort", "unreported", "bf_ultimate", "bf_rate_pct"]].round(2))
print("Total unreported:", round(unreported_total, 1))
print("Accrual (principal):", round(accrual_principal, 1))
print("Accrual (fees):", round(accrual_fees, 1))
print("Total accrual:", round(accrual_principal + accrual_fees, 1))
```

**Output**

```text
  cohort  unreported  bf_ultimate  bf_rate_pct
0    Aug       936.0      11836.0         0.66
1    Sep      3412.5      13812.5         0.66
2    Oct      7150.0      13250.0         0.66
3    Nov     14040.0      15740.0         0.66
Total unreported: 25538.5
Accrual (principal): 20430.8
Accrual (fees): 6384.6
Total accrual: 26815.4
```

The entry would be Dr Chargeback loss and fee expense (or contra-revenue, per policy) $26,815 and Cr Accrued chargeback liability $26,815. Chargebacks already received but unresolved (open disputes) require separate assessment. The code is illustrative, and the reporting pattern assumptions must be validated against the entity's own history.

#### Recognition Thresholds and Related Items

- **Loss contingencies:** US GAAP (ASC 450-20) requires accrual when a loss is *probable* and reasonably estimable. IFRS (IAS 37) uses *more likely than not*, a lower bar in practice. Estimates should be reassessed each period.
- **Processor reserves and holdbacks:** Record as a receivable or restricted cash, and assess recoverability if the processor's solvency or the merchant's dispute exposure is questionable.
- **Principal versus agent (marketplaces):** Gross merchandise value is not revenue if the entity acts as agent. Fraud on the platform changes who bears the loss, which bears on the principal-agent analysis.
- **Data breach costs:** Investigation and remediation costs are generally expensed as incurred. Regulatory fines and litigation settlements are accrued when probable and estimable. Insurance recoveries are recognized only when realization is probable and generally capped at the related loss recognized.
- **Issuers and acquirers:** Issuer fraud losses are typically presented as operational losses with reserves for unreported fraud. Acquirers recognize merchant-default losses where chargeback liability cannot be recovered. [Inference: classification varies by institution and jurisdiction.]

**Key Points**

- The 30 to 120+ day dispute lag makes the chargeback liability a recurring estimation problem, analogous to loss reserving.
- Classification of fraud chargebacks (revenue reduction versus expense) is a policy judgment and affects gross margin and gross revenue.
- Processor reserves and settlement receivables need recoverability analysis.

### Financial Statement Fraud and Misappropriation Using Ecommerce Channels

Online sales are attractive for manipulation because transactions are digital, high-volume, and partly dependent on third-party processor data.

| Scheme | Description | Red flags | Test |
| --- | --- | --- | --- |
| **Fictitious online sales** | Orders placed with company-controlled, prepaid, or shell-customer cards to inflate revenue (round-tripping). | Orders clustered near period end, few devices/IPs, shared shipping addresses, card BIN concentration, cash funding traced to related parties. | Cluster analysis by device, card, and address, tracing funding source of "customer" payments. |
| **Premature revenue recognition** | Revenue recorded before shipment or before the refund/dispute window supports collectibility. | Rising unfulfilled orders, shipping lag, revenue spike with reversal in the next period. | Cutoff testing against carrier data. |
| **Understated reserves / reserve releases** | Chargeback and refund liabilities understated or released to smooth earnings. | Reserve ratio falls while chargeback ratio rises, unexplained reserve releases. | Recompute reserve using loss development, compare to subsequent actual chargebacks (retrospective review). |
| **Misclassification** | Fraud losses recorded in marketing, COGS, or netted against revenue. | Unusual swings in gross margin, expense categories inconsistent with prior periods. | Account-level analytics, mapping of processor statement lines to ledger. |
| **Hidden processor holdbacks** | Reserves retained by the processor reported as cash. | Cash balance not supported by bank confirmations, "settlement" balances aging. | Confirmation with acquirer/PSP, aging of settlement receivable. |
| **Marketplace GMV inflation** | Gross volume reported as revenue or as key metric despite fraud-driven reversals or agent status. | Net revenue far below GMV with no explanation. | Review principal-agent analysis, reconcile GMV to settled funds. |
| **Employee refund misappropriation** | An insider issues refunds to personal cards or approves fictitious refunds. | Refund-to-different-tender, outlier approvers, refunds just under approval limits. | Refund tender match, approver concentration, threshold-proximity analysis. |
| **Diversion of settlement funds** | Merchant-account payouts redirected to unauthorized bank accounts. | Changes to payout bank details, deposits that do not reconcile. | Three-way reconciliation, access log review for payout setting changes. |

**Key Points**

- Revenue growth accompanied by rising chargebacks, refunds, or unexplained settlement variances warrants testing.
- Any scheme that uses third-party processor data should be corroborated with direct confirmation from the processor or acquirer.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Scope and objectives: loss quantification, scheme identification, or control assessment"] --> B["Preserve evidence: logs, databases, processor files, chain of custody"]
    B --> C["Acquire data: orders, authorizations, settlements, chargebacks, refunds, shipping, web and device logs"]
    C --> D["Reconcile: orders to authorizations to settlements to bank deposits"]
    D --> E["Analytics: velocity, duplicates, linkage, refund anomalies, cutoff"]
    E --> F["Link analysis: cards, devices, addresses, accounts, employees"]
    F --> G["Quantify: gross loss, recoveries, fees, reserves, damages"]
    G --> H["Report and testimony: findings, methods, limitations"]
```

#### Data Sources

- Order management and ecommerce platform database
- PSP/gateway transaction logs and acquirer settlement and chargeback files
- Bank statements and processor reserve statements
- Web server and application logs, WAF logs, script inventories
- Device intelligence and fraud tool decision logs
- Carrier tracking and delivery confirmation data
- Customer service records, emails, and refund approval logs
- Access control and change logs for payment and payout settings

Handle card data under PCI constraints. Use hashed or tokenized card identifiers for analytics, and avoid copying raw PANs into working files. A breach investigation of cardholder data may separately require a PCI Forensic Investigator (PFI), which is distinct from a financial forensic engagement.

#### Settlement Reconciliation

$$\text{Net Settlement} = \text{Gross Sales} - \text{Refunds} - \text{Chargebacks} - \text{Fees} - \text{Reserve Holdback} + \text{Reserve Release}$$

**Example**

Gross sales per the order system are $1,000,000. Refunds are $40,000, chargebacks $9,500, fees $29,000, reserve holdback $50,000, and reserve release $40,000.

$$\text{Net Settlement} = 1{,}000{,}000 - 40{,}000 - 9{,}500 - 29{,}000 - 50{,}000 + 40{,}000 = 911{,}500$$

**Output**

The expected deposit is $911,500. If bank statements show $905,200, the unexplained variance is $6,300, which requires investigation (timing differences, unrecorded fees, diverted payouts, or processor errors).

#### Analytical Tests

- **Velocity and burst detection:** attempts per card, IP, device, or email in short windows (card testing).
- **Linkage analysis:** devices with many cards, accounts, or addresses (fraud rings, multi-accounting).
- **Refund integrity:** refunds to a tender different from the original, refunds by outlier approvers, refund amounts just under approval limits.
- **Time-gap analysis:** short intervals between account creation and high-value orders, or between password reset and purchase (ATO).
- **Duplicate and sequence analysis:** repeated amounts, sequential card patterns, or order IDs.
- **Cutoff testing:** matching revenue recorded to shipment and delivery dates.
- **Common point of purchase analysis:** identifying a merchant shared by cards later reported compromised (breach or skimmer identification).
- **Digit-based tests (such as Benford's Law):** useful only on naturally occurring amounts. They are of limited value on fixed-price or pricing-tier transactions, so interpret with caution.

#### SQL Examples

Behavior varies by database dialect, so adapt syntax to your platform. `card_fingerprint` and `shipping_address_hash` represent hashed or tokenized identifiers.

```sql
-- 1. Card testing: bursts of low-value attempts, many cards per IP, high decline ratio
SELECT
    ip_address,
    DATE_TRUNC('hour', attempt_ts)                              AS hour_bucket,
    COUNT(*)                                                    AS attempts,
    COUNT(DISTINCT card_fingerprint)                            AS distinct_cards,
    SUM(CASE WHEN auth_status = 'DECLINED' THEN 1 ELSE 0 END)   AS declines,
    AVG(amount)                                                 AS avg_amount
FROM payment_attempts
WHERE attempt_ts >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY ip_address, DATE_TRUNC('hour', attempt_ts)
HAVING COUNT(DISTINCT card_fingerprint) >= 10
   AND AVG(amount) < 5
   AND SUM(CASE WHEN auth_status = 'DECLINED' THEN 1 ELSE 0 END) * 1.0 / COUNT(*) > 0.5
ORDER BY distinct_cards DESC;
```

```sql
-- 2. Device linkage: one device associated with many cards, accounts, and addresses
SELECT
    device_id,
    COUNT(DISTINCT account_id)            AS accounts,
    COUNT(DISTINCT card_fingerprint)      AS cards,
    COUNT(DISTINCT shipping_address_hash) AS addresses,
    SUM(amount)                           AS total_amount
FROM orders
WHERE order_ts >= CURRENT_DATE - INTERVAL '90 days'
GROUP BY device_id
HAVING COUNT(DISTINCT card_fingerprint) >= 5
ORDER BY cards DESC;
```

```sql
-- 3. Refund integrity: refunds issued to a different card than the original payment
SELECT
    r.refund_id,
    r.order_id,
    r.refund_amount,
    r.approved_by,
    r.refund_card_fingerprint,
    o.card_fingerprint AS original_card_fingerprint
FROM refunds r
JOIN orders  o ON o.order_id = r.order_id
WHERE r.refund_card_fingerprint <> o.card_fingerprint
ORDER BY r.refund_amount DESC;
```

```sql
-- 4. Refund approver concentration and proximity to an approval limit (limit assumed to be 500)
SELECT
    approved_by,
    COUNT(*)                                                   AS refunds,
    SUM(refund_amount)                                         AS total_refunded,
    SUM(CASE WHEN refund_amount BETWEEN 450 AND 499.99 THEN 1 ELSE 0 END) AS near_limit_refunds
FROM refunds
WHERE refund_ts >= CURRENT_DATE - INTERVAL '180 days'
GROUP BY approved_by
ORDER BY near_limit_refunds DESC, total_refunded DESC;
```

#### Quantifying Loss

Gross exposure includes chargebacks, goods and shipping cost, fees, assessments, investigation costs, and remediation costs. Recoveries include dispute wins, intercepted shipments, insurance, and restitution. The result is net loss, and damages calculations in litigation also consider lost profits and mitigation. Document assumptions, data limitations, and sampling methods so conclusions are reproducible.

#### Interviews and Evidence Handling

- Interview process owners (fraud operations, finance/treasury, customer service, IT) before confronting suspects.
- Preserve system logs promptly, since log retention is often short.
- Maintain chain of custody for digital evidence and document forensic tool use so findings are defensible.

### Internal Controls and Governance

| Control objective | Example controls |
| --- | --- |
| Prevent unauthorized or fraudulent orders | Layered fraud screening, 3-D Secure where appropriate, velocity limits, bot defenses, manual review queues. |
| Protect card data | Hosted payment fields, tokenization, PCI scope reduction, script inventory and tamper detection on payment pages. |
| Safeguard refunds | Refund to original tender by default, dual approval above thresholds, approver independence from fulfillment, periodic review of exceptions. |
| Maintain accurate revenue | Cutoff controls tied to shipment/delivery, reconciliation of orders to settlements. |
| Reconcile payments | Daily and monthly reconciliation to processor and bank data, with independent review and aging of reconciling items. |
| Estimate liabilities | Documented reserve methodology, retrospective comparison of estimates to actuals, management review. |
| Control privileged access | Role-based access to payout bank details, fraud rule changes, and refund configuration, with logging and review. |
| Manage third-party risk | Review of processor SOC 1 Type II reports and implementation of complementary user entity controls (CUECs), contract clauses on reserves and liability. |
| Monitor schemes and thresholds | Dashboards for chargeback and fraud ratios against monitoring-program triggers. |

Under internal control frameworks such as COSO, these map to the control environment, risk assessment, control activities, information and communication, and monitoring components. For public companies, payment-processing reconciliations and reserve estimation commonly feed ICFR (SOX 404) testing.

### Legal and Enforcement Considerations

- **United States:** Relevant statutes include access device fraud (18 U.S.C. §1029), aggravated identity theft (18 U.S.C. §1028A), wire fraud (18 U.S.C. §1343), bank fraud (18 U.S.C. §1344), and computer fraud (18 U.S.C. §1030). State breach-notification laws and the Gramm-Leach-Bliley Safeguards Rule may apply.
- **EU/UK:** PSD2 and UK payment services regulations govern authentication and liability. GDPR/UK GDPR governs data protection, including breach notification and penalties.
- **Cross-border enforcement:** Fraud rings are often transnational. Evidence preservation, mutual legal assistance, and processor cooperation matter for recoveries.
- **Evidence admissibility:** Digital evidence should have documented provenance, integrity verification, and a clear methodology.

This is general information, and legal conclusions depend on jurisdiction and facts, so engage qualified counsel.

### Case Patterns

- **British Airways e-skimming (2018):** Malicious script injected into the airline's website and mobile app payment flows captured customer card data for roughly 400,000 customers. The UK Information Commissioner's Office imposed a £20 million penalty in 2020 (reduced from the originally proposed amount). It illustrates both the e-skimming mechanism and the accounting consequence of regulatory penalties and remediation costs.
- **Wirecard (2020):** The payment processor collapsed after auditors could not confirm approximately €1.9 billion in cash balances said to be held in trustee accounts. Investigations and subsequent proceedings centered on allegations that revenue and cash from third-party acquiring partners were fabricated. It illustrates processor-side risk: reliance on processor data without direct confirmation is a control weakness.

### Common Pitfalls

- Treating AVS and CVV2 matches as proof of cardholder identity.
- Assuming 3-D Secure protects against consumer-dispute chargebacks (it generally does not).
- Ignoring the dispute lag when estimating period-end liabilities.
- Measuring fraud only by chargebacks, which misses undisputed fraud and mislabels friendly fraud.
- Over-blocking, where false declines cost more margin than fraud losses saved.
- Reconciling to processor reports without confirming the underlying bank deposits.
- Storing raw card data in investigation working files.
- Applying scheme thresholds or rules from memory without confirming current versions.

### Conclusion

Card-not-present and ecommerce fraud sits where payments, risk analytics, accounting estimation, internal control, and fraud examination meet. Liability rules mostly push unauthenticated CNP losses onto merchants, losses surface months after the economic event, and the same digital channels that enable fraud generate the data that investigators use to reconstruct it. A competent practitioner can map the transaction flow and data elements, classify the typology, quantify cost with the decision-threshold and reserve methods shown, test revenue and refund integrity through reconciliation and analytics, and evaluate the control environment around payments, processors, and reserve estimates.

**Related Topics**

- EMV 3-D Secure and Strong Customer Authentication design
- Network tokenization and card-on-file credential management
- Account takeover and credential stuffing defenses
- Synthetic identity fraud
- Authorized push payment and real-time payment fraud
- E-skimming and web supply-chain security
- Chargeback management operations and dispute automation
- Merchant underwriting and acquirer risk management
- Transaction laundering and payment facilitator oversight
- ASC 606/IFRS 15 refund liabilities and ASC 450/IAS 37 contingencies
- SOC 1 reports and third-party processor assurance
- Digital forensics and chain of custody for payment data
- Machine learning model governance in fraud detection