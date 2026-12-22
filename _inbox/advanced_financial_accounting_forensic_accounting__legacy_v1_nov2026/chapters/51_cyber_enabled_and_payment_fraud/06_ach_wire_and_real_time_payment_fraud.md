## ACH, Wire, and Real Time Payment Fraud


### Purpose and Forensic Relevance

Payment fraud is the unauthorized, or deceptively induced, movement of funds across electronic bank payment rails. The three rails covered here are **ACH** (batch, rules-based, reversible within defined windows), **wire** (real-time gross settlement, effectively final), and **real-time payments** (RTP, FedNow, and overlay services such as Zelle: instant, 24/7, irrevocable credit pushes). Forensic accountants work this area in several ways:

- Quantifying losses and allocating them among victim, bank, insurer, and counterparties.
- Tracing stolen funds through mule and shell accounts.
- Evaluating whether internal accounting controls were adequate.
- Supporting litigation and insurance claims.
- Determining the correct financial-statement and tax treatment.

**Core classification: unauthorized versus authorized-but-induced.** This split drives legal liability, detection design, and recovery odds.

| Dimension | Unauthorized | Authorized but induced (deception) |
| --- | --- | --- |
| Who initiates | Fraudster, using stolen credentials or access | Victim or an authorized employee |
| Typical schemes | Account takeover (ATO), stolen account numbers, malware, insider override | Business email compromise (BEC), vendor impersonation, authorized push payment (APP) scams, romance and investment scams |
| Primary legal regime | Regulation E (consumers), UCC Article 4A security-procedure rules (businesses), Nacha return rights | Largely the victim's loss under current U.S. law; recovery depends on voluntary cooperation and tracing |
| Main detection signal | Anomalous device, session, or behavior | Anomalous payee, amount, or context for a legitimate user |

The Federal Reserve's FraudClassifier and ScamClassifier models provide a standardized industry taxonomy along these lines. They are useful for consistent case coding and loss reporting.

---

### Payment Rail Fundamentals

#### ACH

The Automated Clearing House network is governed by the Nacha Operating Rules and processed through ACH Operators (FedACH and The Clearing House EPN).

- **Participants:** Originator (initiates the entry), ODFI (Originating Depository Financial Institution), ACH Operator, RDFI (Receiving Depository Financial Institution), and Receiver.
- **Credit (push):** The Originator sends funds to the Receiver. Examples are payroll and vendor payments.
- **Debit (pull):** The Originator collects funds from the Receiver's account under an authorization. Examples are bill payments and WEB debits.
- **Settlement:** Next-day or one of the Same Day ACH windows. The Same Day ACH per-entry limit was raised to $1 million in March 2022. [paymentsjournal](https://www.paymentsjournal.com/rtps-instant-payment-limit-to-jump-to-10-million-expanding-business-use-cases/)
- **Warranties:** The ODFI warrants that entries are authorized and meet Rules requirements. This warranty structure is why ODFIs push risk controls back onto Originators and Third-Party Senders.

| SEC Code | Name | Typical Use | Fraud Relevance |
| --- | --- | --- | --- |
| PPD | Prearranged Payment and Deposit | Consumer payroll, recurring debits | Payroll diversion, unauthorized debits |
| CCD | Corporate Credit or Debit | B2B payments | Corporate account takeover (CCD credits/debits) |
| CTX | Corporate Trade Exchange | B2B with rich remittance addenda | Vendor payment redirection |
| WEB | Internet-Initiated/Mobile Entry | Online consumer debits | Stolen bank details, account validation failures |
| TEL | Telephone-Initiated Entry | Phone-authorized debits | Weak authorization evidence |
| IAT | International ACH Transaction | Cross-border ACH | Sanctions and layering risk |
| ARC/BOC/POP | Check conversion | Check-to-ACH | Duplicate presentment, check fraud crossover |

**Selected ACH return reason codes relevant to fraud**

| Code | Meaning | Typical Return Window |
| --- | --- | --- |
| R01 | Insufficient funds | 2 banking days |
| R02/R03/R04 | Account closed / no account / invalid account number | 2 banking days |
| R05 | Unauthorized debit to consumer account using a corporate SEC code | 60 calendar days |
| R06 | Returned per ODFI's request | At the RDFI's discretion (see the Nacha response rule below) |
| R07 | Authorization revoked by consumer | 60 calendar days |
| R10 | Consumer advises not authorized, improper, or ineligible | 60 calendar days |
| R11 | Consumer advises entry not in accordance with authorization terms | 60 calendar days |
| R16 | Account frozen / returned per OFAC instruction | 2 banking days |
| R17 | Entry flagged as initiated under questionable circumstances | 2 banking days |
| R29 | Corporate customer advises not authorized | 2 banking days |
| R51 | RCK-related entry ineligible or improper | 60 calendar days |

The asymmetry between a 60-day consumer window and a 2-banking-day corporate window (R29) is a central design point. Businesses must reconcile accounts and review ACH activity daily, and they should use ACH debit blocks or filters.

**Nacha return-rate thresholds.** Nacha monitors Originator return rates against three thresholds.

- **Unauthorized returns** (R05, R07, R10, R11, R29, R51): 0.5%.
- **Administrative returns** (R02, R03, R04): 3%.
- **Overall returns:** 15%.

High return rates indicate unauthorized-debit abuse, poorly vetted Originators, or Third-Party Sender laundering. Exceeding a threshold triggers an inquiry process between Nacha and the ODFI.

#### Wire Transfers

- **Fedwire Funds Service:** Operated by the Federal Reserve Banks. It is real-time gross settlement (RTGS), where each payment settles individually and finally on Federal Reserve accounts. Operating hours span most of the business day (confirm the current schedule with the Federal Reserve). Fedwire migrated to ISO 20022 messaging in July 2025.
- **CHIPS:** Privately operated by The Clearing House. It uses prefunded, netted multilateral settlement for large-value (often cross-border) USD payments.
- **SWIFT:** A messaging network, not a settlement system. Legacy MT103 and MT202COV messages are being replaced by ISO 20022 pacs.008 and pacs.009 messages. The Unique End-to-End Transaction Reference (UETR) lets investigators track a payment across banks, and SWIFT gpi Stop and Recall supports recall requests.
- **Legal basis:** UCC Article 4A (adopted by the states) and Regulation J, Subpart B (12 CFR Part 210) for Fedwire.
- **Fraud implication:** A wire is final once the beneficiary's bank accepts the payment order. Recall requires beneficiary-bank consent, court order, or action under Article 4A cancellation provisions.

#### Real-Time Payment Rails

- **RTP (The Clearing House):** 24/7/365 credit-push network with immediate, irrevocable settlement.
- **FedNow (Federal Reserve):** Launched in 2023, with similar always-on, irrevocable credit-push characteristics.
- **Zelle (Early Warning Services):** A network and messaging overlay widely used for consumer P2P payments. Funds typically reach recipients within minutes, and its fraud profile is dominated by impersonation scams and account takeover.
- **Per-payment ceilings:** RTP's network limit is $10 million, raised from $1 million in February 2025, and FedNow's network limit is also $10 million, raised from $1 million in November 2025. Individual banks can impose lower limits on their customers, so actual capacity depends on the institution. [stripe](https://stripe.com/resources/more/fednow-vs-rtp)[stripe](https://stripe.com/resources/more/fednow-vs-rtp)
- **Messaging:** ISO 20022 throughout. Payments carry message IDs and end-to-end IDs that serve as forensic anchors.
- **Return of funds:** A "request for return" (camt.056) is a message the receiving institution may accept or decline. There is no rules-based return right comparable to ACH. [Inference] This voluntary character is a principal reason recovery rates on instant authorized scams are low.

#### Comparative Summary

| Attribute | ACH | Wire | RTP / FedNow |
| --- | --- | --- | --- |
| Settlement | Batch (next-day or same-day windows) | Real-time gross | Real-time, 24/7/365 |
| Direction | Push and pull | Push only | Push only (plus request-for-payment messages) |
| Finality | Conditional (return windows) | Final on acceptance | Final on acceptance |
| Typical users | Payroll, B2B, consumer billing | High-value commercial, real estate, cross-border | Retail, B2B, disbursements |
| Principal legal regime | Nacha Rules; Reg E (consumer) | UCC 4A / Reg J | Network rules; UCC 4A concepts; Reg E for consumer accounts |
| Recovery mechanism | Rules-based returns, ODFI request | Recall, consent, legal process | Voluntary return request, legal process |

(svg_diagram) of the same contrast, as raw SVG:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Rail Speed vs. Reversibility (svg_diagram)</text>
<rect x="20" y="45" width="720" height="78" rx="6" fill="#e8f1fb" stroke="#4a78a8" />
<text x="35" y="68" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">ACH</text>
<text x="35" y="88" font-family="Arial, sans-serif" font-size="12" fill="#222222">Batch settlement (next-day or same-day windows)</text>
<text x="35" y="104" font-family="Arial, sans-serif" font-size="12" fill="#222222">Returns: 2 banking days (most codes); up to 60 calendar days (consumer unauthorized)</text>
<text x="35" y="118" font-family="Arial, sans-serif" font-size="12" fill="#222222">Recourse: rules-based return rights and warranties</text>
<rect x="20" y="133" width="720" height="78" rx="6" fill="#fdf3e1" stroke="#b58a2a" />
<text x="35" y="156" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Wire (Fedwire / CHIPS)</text>
<text x="35" y="176" font-family="Arial, sans-serif" font-size="12" fill="#222222">Real-time gross settlement; final on acceptance by the beneficiary bank</text>
<text x="35" y="192" font-family="Arial, sans-serif" font-size="12" fill="#222222">No rules-based return right; recall depends on consent or legal process</text>
<text x="35" y="206" font-family="Arial, sans-serif" font-size="12" fill="#222222">Recourse: UCC Article 4A security-procedure disputes</text>
<rect x="20" y="221" width="720" height="78" rx="6" fill="#fbe9e9" stroke="#b04a4a" />
<text x="35" y="244" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">RTP / FedNow</text>
<text x="35" y="264" font-family="Arial, sans-serif" font-size="12" fill="#222222">Instant, 24/7/365 irrevocable credit push</text>
<text x="35" y="280" font-family="Arial, sans-serif" font-size="12" fill="#222222">Request for return is a message the receiving bank may decline</text>
<text x="35" y="294" font-family="Arial, sans-serif" font-size="12" fill="#222222">Recourse: network rules and bank-level fraud and scam policies</text>
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Faster finality means a shorter detection-and-recall window</text>
</svg>

---

### Legal and Regulatory Framework

#### Regulation E (Consumer Electronic Fund Transfers)

Regulation E (12 CFR Part 1005) covers consumer-account ACH debits, card transactions, and most consumer P2P transfers. Wire transfers are outside the EFT definition and fall under Article 4A.

- **Consumer liability for unauthorized EFTs** is tiered. It is capped at $50 if the consumer notifies the institution within two business days of learning of the loss or theft of an access device, and up to $500 if notice is later. It can be unlimited for transfers occurring after 60 days from the statement on which the unauthorized transfer first appeared, if the institution shows the loss would have been prevented by timely notice.
- **Error resolution:** Institutions generally have 10 business days to investigate (extended for certain cases), with provisional credit if the investigation runs longer, and up to 45 days (or 90 in specified cases) to conclude.
- **The "authorized" boundary:** Regulation E's official commentary treats a transfer initiated by a person who obtained the access device from the consumer through fraud or robbery as unauthorized. A consumer who is deceived into initiating the payment personally is generally treated as having authorized it, even if tricked. Regulatory and judicial interpretation of this boundary has been debated and may vary, so confirm the current position.

#### UCC Article 4A (Commercial Funds Transfers)

| Section | Principle | Forensic Significance |
| --- | --- | --- |
| 4A-202 | A payment order is authorized if the customer authorized it or is bound under agency law. It is also effective if verified under a commercially reasonable security procedure that the bank followed in good faith | BEC losses usually fall on the customer because an authorized employee sent the order |
| 4A-203 | Narrow circumstances in which a verified order is unenforceable against the customer | Rarely successful for customers |
| 4A-204 | Bank must refund unauthorized or unenforceable payments, with interest. The customer must notify within a reasonable time, not exceeding 90 days from notification of the debit, to preserve interest | Prompt notice protects remedies |
| 4A-205 | Allocation of loss for erroneous payment orders | Misdirected amounts and duplicate payments |
| 4A-207 | A beneficiary's bank may rely on the account number even if the name does not match, unless it knows of the mismatch | Name/number mismatch exploitation |
| 4A-211 | Cancellation or amendment after acceptance requires the receiving bank's consent (with limited exceptions) | Wire recall is not a right |
| 4A-505 | One-year preclusion for objecting to unauthorized or erroneous debits after notification | Hard limitations period |

Illustrative case law (verify citations before reliance):

- *Patco Construction Co. v. People's United Bank* (1st Cir. 2012). The bank's security procedures for ACH were found not commercially reasonable under the circumstances.
- *Choice Escrow & Land Title v. BancorpSouth Bank* (8th Cir. 2014). The bank prevailed where the customer had declined an offered dual-control feature.
- *Experi-Metal v. Comerica Bank* (E.D. Mich. 2011). The bank bore the loss from phishing-induced wires because it did not act in good faith.

These cases show that loss allocation turns on security-procedure design, customer-declined controls, and the bank's good-faith handling of anomalies.

#### Nacha Operating Rules: Recent Risk-Management Changes

Currency note: the following reflects Nacha rule schedules effective in 2025 and 2026. Verify current text before reliance.

- **Pre-2026 baseline:** Before the 2026 rules, Nacha required a commercially reasonable fraudulent-transaction detection system for WEB debits and fraud monitoring on Micro-Entries. [open-exam-prep](https://open-exam-prep.com/study-guides/aap-nacha/ach-risk-management-fraud/fraud-monitoring-rules-2026)
- **Phase 1 (March 20, 2026):** Phase 1 applies to all ODFIs and to those Originators, Third-Party Senders, and Third-Party Service Providers whose 2023 origination or transmission volume exceeded 6 million entries. It also covers RDFIs with 10 million or more receipts in 2023 for ACH credit monitoring. [nacha](https://www.nacha.org/rules/risk-management-topics-fraud-monitoring-phase-2)[defensestorm](https://defensestorm.com/blogs/everything-you-need-to-know-about-the-2026-nacha-operating-rules-and-regulations/)
- **Phase 2 (June 22, 2026 practical date):** Phase 2 completes coverage for all remaining non-consumer Originators, Third-Party Senders and Third-Party Service Providers, and RDFIs. Nacha's schedule lists June 19, 2026 as the effective date, and because June 19 is a federal holiday, the practical effective date is Monday, June 22, 2026. [defensestorm](https://defensestorm.com/blogs/everything-you-need-to-know-about-the-2026-nacha-operating-rules-and-regulations/)[nacha](https://www.nacha.org/rules/new)
- **Content of the monitoring duty:** Originators must apply risk-based fraud monitoring to originated debits and credits and keep written processes and procedures. Programs should be documented and reviewed annually. [s3](https://divcomevents2-static.s3.amazonaws.com/uploads/sites/4/2026/05/TUES-405-GC-2-NACHA-Nanci-McKenzie-1-1.pdf)[georgiabanking](https://georgiabanking.com/nacha-rule-changes)
- **Scope of "false pretenses":** The rule's fraud definition does not reach scams involving fake, non-existent, or poor-quality goods or services. The definition concerns inducement through misrepresentation of identity, account ownership, or authority to make a payment. [nacha](https://www.nacha.org/rules/risk-management-topics-fraud-monitoring-phase-2)
- **Standardized descriptions:** Two standardized Company Entry Descriptions, PAYROLL and PURCHASE, were introduced effective March 20, 2026, to improve fraud prevention and recovery. These support rules-based filtering of payroll-diversion and e-commerce fraud. [flushingbank](https://flushingbank.com/nacha-updates/)
- **Return requests:** Effective April 1, 2025, RDFIs must respond to an ODFI's Request for Return within 10 banking days. A response is required, but the RDFI is not obligated to return funds. [nacha](https://www.nacha.org/content/summary-upcoming-rule-changes)
- **Later 2026 and beyond:** A revised IAT definition and a 9:00 a.m. funds availability change take effect September 18, 2026. A new return reason code, R90, for sanctions compliance obligations takes effect March 17, 2028. [bottomline](https://www.bottomline.com/learning-center/2026-nacha-compliance-rules-risks-and-how-prepare)[open-exam-prep](https://open-exam-prep.com/study-guides/aap-nacha/compliance-audit-rules-enforcement/rules-change-calendar-2026-2028)

#### Other U.S. Regulatory Obligations

- **FFIEC Authentication Guidance (2021):** Risk-based authentication and layered security expectations for customers and employees.
- **BSA/AML:** Suspicious Activity Report (SAR) filing under 31 CFR 1020.320. Typical bank thresholds are $5,000 where a suspect can be identified, $25,000 regardless of suspect identification, and any amount for insider abuse. Thresholds are subject to change.
- **FinCEN and FBI recovery programs:** FinCEN's Rapid Response Program and the FBI's Financial Fraud Kill Chain coordinate recovery of fraudulently induced international wires. Eligibility criteria are commonly described as a minimum wire size (around $50,000) reported within a short window (around 72 hours). Verify current criteria.
- **SEC reporting (public companies):** The SEC's 2018 Report of Investigation under Section 21(a) concerning cyber-related frauds, including BEC, stated that Exchange Act internal accounting controls obligations must account for such schemes. Form 8-K Item 1.05 (material cybersecurity incidents) requires disclosure within four business days after a materiality determination. [Inference] A single BEC loss will often not be material, but the evaluation must still be documented.

#### International Reference Points

- **United Kingdom:** Since October 2024, mandatory APP-scam reimbursement applies to Faster Payments and CHAPS, with a per-claim cap (£85,000 at launch) and a 50/50 cost split between sending and receiving institutions. Confirm the current cap.
- **European Union:** The Instant Payments Regulation requires euro-area institutions to offer Verification of Payee, with phased deadlines. Confirm current dates.

**Key Points**

- Authorized-but-induced fraud on wires and instant payments is largely the victim's loss under current U.S. law. Prevention, speed, and documentation drive outcomes.
- The ACH 2-banking-day R29 window makes daily reconciliation a control, not a courtesy.
- Security-procedure design and customer-declined controls often decide Article 4A disputes.

---

### Fraud Taxonomy by Rail

#### ACH Fraud Schemes

| Scheme | Mechanism | Key Red Flags | Principal Evidence |
| --- | --- | --- | --- |
| Unauthorized debit using stolen account data | Fraudster originates or induces debits using harvested routing and account numbers | Elevated R10/R05/R07; mismatched names; new Originator with high volume | Authorization records, return files, originator onboarding file |
| Corporate account takeover (CATO) | Malware or credential theft; attacker creates or injects ACH credit batches from the victim's treasury portal | Off-hours batches; new payees; batches just under approval limits; new devices or IPs | Bank portal logs, device IDs, batch files with trace numbers |
| Payroll diversion | Employee account changed via spoofed email or compromised HR portal; PPD credits routed to a fraudster-controlled account | Bank change request close to payroll cut-off; changed account at a neobank or prepaid card issuer | HRIS change logs, email headers, payroll register |
| Vendor payment redirection | Bank details changed through spoofed vendor request; CCD/CTX credits redirected | Vendor master change followed by a payment; callback not performed | ERP audit trail, change tickets, callback logs |
| ACH kiting and return-window exploitation | Provisional credit on debit entries is withdrawn before the return is posted | Repeated deposits from accounts with R01/R02/R03 returns; rapid outbound wires | Account-level activity, return files |
| Third-Party Sender or merchant laundering | A high-risk Originator hides behind a Third-Party Sender to push debits | Return rates above thresholds; sudden volume spikes; inconsistent descriptions | ODFI monitoring, Nacha thresholds, sender agreements |
| Micro-deposit and account validation abuse | Fraudster validates mule or stolen accounts via micro-entries | Many micro-entries to new accounts; ACCTVERIFY descriptions to unrelated accounts | Batch-level analytics |
| Insider schemes | Fictitious vendors, ghost employees, split payments below approval thresholds | Vendor bank account matches employee account; PO Box addresses; sequential invoices | Vendor master, payroll master, approval logs |

#### Wire Fraud Schemes

| Scheme | Mechanism | Key Red Flags |
| --- | --- | --- |
| BEC / invoice redirection | Spoofed or compromised email requests a change of beneficiary account | New bank, new country, urgency, request not to call, lookalike domain |
| CEO or executive impersonation | Fraudster impersonates a senior executive to authorize a confidential wire | Off-cycle payment, secrecy, bypass of standard approval |
| Real estate closing fraud | Fraudster impersonates title or escrow agent and sends altered wire instructions | Instruction changes close to closing; unverified phone number |
| Customer ATO wire fraud | Stolen online-banking credentials used to initiate wires | New device, new beneficiary, atypical amount |
| Cross-border payment-system compromise | Attacker injects fraudulent SWIFT messages through compromised bank infrastructure | Messages outside normal hours, unusual beneficiaries, repeated near-limit amounts |
| Investment or romance scams | Victim is groomed over time and wires funds to mule or shell accounts | Large first-time international wires, unusual rationale |
| Layering through correspondent chains | Funds moved rapidly across multiple jurisdictions and accounts | Pass-through accounts, no business rationale, rapid in-and-out |

**Case study: 2016 Bangladesh Bank heist.** Attackers who compromised bank systems and credentials sent fraudulent SWIFT payment instructions seeking roughly $951 million from the central bank's account at the Federal Reserve Bank of New York. About $101 million was paid out, and roughly $81 million was laundered through Philippine casinos. A further $20 million transfer to Sri Lanka was recalled after a spelling error in the beneficiary name drew scrutiny. The case illustrates compromise of the messaging environment, off-hours timing, and the value of manual review of anomalous instructions.

#### Real-Time Payment Fraud Schemes

| Scheme | Mechanism | Key Red Flags |
| --- | --- | --- |
| APP / impersonation scams | Victim is manipulated into pushing funds (bank impersonation, tech support, government, investment) | Customer on the phone during the session; first-time payee; atypical high amount |
| ATO with instant drain | Credential theft or SIM swap; account emptied in seconds | New device, password reset, immediate high-value send |
| Mule account chains | Funds are pushed through several newly opened accounts within minutes | Rapid in-and-out, new accounts, no stable balance |
| Synthetic identity cash-out | Fabricated identities build limited history, then cash out | Thin files, shared attributes across accounts |
| Request-for-payment abuse | Fraudulent payment requests made to victims | Requests from unfamiliar entities, urgency, atypical memo text |
| Account opening and bust-out | Accounts opened to receive fraud proceeds or to exploit instant availability | Burst activity after dormancy |

---

### Fraud Lifecycle

```mermaid
flowchart TD
    A["Reconnaissance and social engineering"] --> B["Credential theft or payee manipulation"]
    B --> C{"Fraud vector"}
    C -->|"Account takeover"| D["Unauthorized payment initiation"]
    C -->|"BEC, impersonation, APP scam"| E["Victim-authorized payment"]
    D --> F["Mule or shell account receives funds"]
    E --> F
    F --> G["Rapid onward movement: cash-out, crypto, layering"]
    G --> H["Detection: customer, bank monitoring, vendor inquiry"]
    H --> I["Response: recall, return request, freeze"]
    I --> J["Recovery, SAR, law enforcement, loss accounting"]
```

Two timing principles govern results:

- **Detection latency versus movement speed.** Recovery odds fall as funds pass through additional accounts. [Inference] On instant rails, meaningful recovery usually depends on action within minutes to hours.
- **Hand-off breaks.** Recovery typically fails at transitions: from the customer to the bank, from the sending bank to the receiving bank, and from the receiving bank to law enforcement.

---

### Detection: Red Flags and Analytics

#### Behavioral and Contextual Red Flags

- Payment instructions changed shortly before a large payment, especially with urgency or secrecy.
- New beneficiary in a new country or at a bank type unusual for the vendor (for example, a neobank for a long-standing supplier).
- Payment amounts just under approval or dual-control thresholds.
- Payments initiated outside normal hours or from new devices, IPs, or geographies.
- Email indicators: lookalike domains, Reply-To differing from From, newly created domains, inbox rules forwarding mail to external addresses.
- Customer is on a phone call during an online-banking session (common in APP scams).
- Funds received into an account and moved out within minutes in nearly equal amounts.

#### Quantitative Concepts

**Routing number validity check** (catches fabricated or mistyped ABA numbers):

$$3(d_1+d_4+d_7)+7(d_2+d_5+d_8)+(d_3+d_6+d_9) \equiv 0 \pmod{10}$$

**Return rate** for an Originator over a period:

$$R = \frac{N_{returned}}{N_{originated}}$$

**Expected loss** for a portfolio of payments, with probability of fraud $p_j$, exposure $A_j$, and recovery rate $r$:

$$EL = \sum_j p_j \cdot A_j \cdot (1 - r)$$

**Alert quality:**

$$\text{Precision} = \frac{TP}{TP+FP} \qquad \text{Recall} = \frac{TP}{TP+FN}$$

**Logistic risk score** (illustrative model form):

$$P(\text{fraud}) = \frac{1}{1+e^{-(\beta_0+\sum_i \beta_i x_i)}}$$

Features $x_i$ commonly include payee age, device novelty, session anomalies, amount relative to history, and beneficiary-bank risk.

#### Return Rate Example

An Originator sends 120,000 ACH debits in a month.

- Unauthorized returns: 780, so $R_{unauth} = 780/120{,}000 = 0.65\%$, which **exceeds** the 0.5% threshold.
- Administrative returns: 2,900, so $R_{admin} = 2{,}900/120{,}000 \approx 2.42\%$, which is **below** the 3% threshold.
- All returns: 11,400, so $R_{all} = 11{,}400/120{,}000 = 9.5\%$, which is **below** the 15% threshold.

The unauthorized rate alone triggers scrutiny. A forensic reviewer would examine authorization records, Originator onboarding, and whether returns cluster by SEC code, company name, or description.

#### SQL Analytics (PostgreSQL syntax; adapt to your schema)

**Payments made shortly after a vendor bank change:**

```sql
SELECT p.payment_id, p.vendor_id, p.amount, p.payment_date,
       c.change_date, c.changed_by
FROM payments p
JOIN vendor_bank_changes c
  ON c.vendor_id = p.vendor_id
 AND p.payment_date BETWEEN c.change_date
                        AND c.change_date + INTERVAL '14 days'
WHERE p.rail IN ('WIRE', 'ACH')
ORDER BY p.amount DESC;
```

**Vendor bank accounts that match employee bank accounts:**

```sql
SELECT v.vendor_id, v.vendor_name, e.employee_id, e.employee_name
FROM vendor_bank_accounts v
JOIN employee_bank_accounts e
  ON v.routing_number = e.routing_number
 AND v.account_number = e.account_number;
```

**ACH Originator return rates by month:**

```sql
SELECT originator_id,
       DATE_TRUNC('month', settlement_date) AS month,
       COUNT(*) AS entries,
       SUM(CASE WHEN return_code IN ('R05','R07','R10','R11','R29','R51')
                THEN 1 ELSE 0 END)::numeric / COUNT(*) AS unauth_rate,
       SUM(CASE WHEN return_code IN ('R02','R03','R04')
                THEN 1 ELSE 0 END)::numeric / COUNT(*) AS admin_rate,
       SUM(CASE WHEN return_code IS NOT NULL
                THEN 1 ELSE 0 END)::numeric / COUNT(*) AS overall_rate
FROM ach_entries
GROUP BY originator_id, DATE_TRUNC('month', settlement_date)
HAVING SUM(CASE WHEN return_code IN ('R05','R07','R10','R11','R29','R51')
                THEN 1 ELSE 0 END)::numeric / COUNT(*) > 0.005;
```

**Pass-through (mule) behavior: credits followed by near-equal debits within 60 minutes:**

```sql
SELECT i.account_id, i.txn_time AS in_time, i.amount AS in_amount,
       o.txn_time AS out_time, o.amount AS out_amount
FROM transactions i
JOIN transactions o
  ON o.account_id = i.account_id
 AND o.direction = 'OUT'
 AND o.txn_time BETWEEN i.txn_time AND i.txn_time + INTERVAL '60 minutes'
 AND o.amount BETWEEN i.amount * 0.9 AND i.amount
WHERE i.direction = 'IN';
```

Behavior of these queries depends on schema, data quality, and database engine. Treat results as leads, not conclusions.

#### Parsing an ACH File

Nacha files are fixed-width, 94-character records. Record types are 1 (File Header), 5 (Batch Header), 6 (Entry Detail), 7 (Addenda), 8 (Batch Control), and 9 (File Control). Transaction codes include 22 (checking credit), 27 (checking debit), 32 (savings credit), and 37 (savings debit). The 15-digit trace number is the 8-digit ODFI identification followed by a 7-digit sequence.

```python
from dataclasses import dataclass

@dataclass
class AchEntry:
    transaction_code: str
    rdfi_routing: str
    account_number: str
    amount_usd: float
    individual_id: str
    receiver_name: str
    addenda_indicator: str
    trace_number: str
    sec_code: str
    entry_description: str

def parse_ach(path):
    entries = []
    sec_code = desc = ""
    with open(path, "r", encoding="ascii") as f:
        for raw in f:
            line = raw.rstrip("\r\n").ljust(94)
            rtype = line[0]
            if rtype == "5":                      # Batch Header
                sec_code = line[50:53]
                desc = line[53:63].strip()
            elif rtype == "6":                    # Entry Detail
                entries.append(AchEntry(
                    transaction_code=line[1:3],
                    rdfi_routing=line[3:12],      # 8-digit RDFI ID + check digit
                    account_number=line[12:29].strip(),
                    amount_usd=int(line[29:39]) / 100,
                    individual_id=line[39:54].strip(),
                    receiver_name=line[54:76].strip(),
                    addenda_indicator=line[78],
                    trace_number=line[79:94],
                    sec_code=sec_code,
                    entry_description=desc,
                ))
    return entries

def valid_aba(routing: str) -> bool:
    if len(routing) != 9 or not routing.isdigit():
        return False
    d = [int(c) for c in routing]
    return (3*(d[0]+d[3]+d[6]) + 7*(d[1]+d[4]+d[7]) + (d[2]+d[5]+d[8])) % 10 == 0

def screen(entries, known_accounts, round_threshold=10_000):
    flags = []
    for e in entries:
        reasons = []
        if not valid_aba(e.rdfi_routing):
            reasons.append("invalid ABA check digit")
        if e.amount_usd >= round_threshold and e.amount_usd % 1000 == 0:
            reasons.append("large round-dollar amount")
        if e.entry_description == "PAYROLL" and e.account_number not in known_accounts:
            reasons.append("PAYROLL credit to account not in HR master")
        if reasons:
            flags.append((e.trace_number, e.receiver_name, e.amount_usd, reasons))
    return flags
```

**Output** (illustrative):

```text
('091000010000123', 'J SMITH', 18000.0, ['large round-dollar amount', 'PAYROLL credit to account not in HR master'])
```

---

### Preventive Controls

#### Organizational Controls (Payers and Treasury)

- **Vendor master discipline:** Bank-detail changes handled by a team independent of AP processing. Verified by a callback to a phone number taken from the existing master record, never from the change request. Include a cooling-off period before first payment to new details.
- **Dual authorization:** Separate initiator and releaser, with different devices or tokens, for ACH and wire batches. Customers who decline bank-offered dual control assume a larger share of loss in disputes.
- **Out-of-band verification** for new beneficiaries and unusual amounts.
- **Limits and templates:** Per-transaction, daily, and beneficiary-level limits, and restricted-use wire templates.
- **ACH positive pay, debit blocks, and debit filters** restricting ACH debits to authorized Originators, Company IDs, and amounts.
- **Daily account monitoring and reconciliation** to catch unauthorized entries within the 2-banking-day R29 window.
- **Payment workstation hardening:** Dedicated, isolated devices, multifactor authentication, and conditional access.
- **Email security:** DMARC enforcement, external-sender banners, restrictions on auto-forwarding, and monitoring of mailbox rule creation.
- **Payee validation:** Account validation or verification-of-payee services where available.
- **Training and simulated attacks** tailored to AP, payroll, treasury, and executive assistants.
- **Insurance review:** Crime and cyber policies often contain social-engineering fraud sublimits, verification-procedure warranties, and notice conditions that determine recoverability.

#### Financial Institution Controls

- Risk-based monitoring across origination and receipt for ACH, wire, and instant payments, supported by written risk-based fraud-monitoring procedures required of Originators under the 2026 Nacha rules. [s3](https://divcomevents2-static.s3.amazonaws.com/uploads/sites/4/2026/05/TUES-405-GC-2-NACHA-Nanci-McKenzie-1-1.pdf)
- RDFI credit monitoring for suspicious inbound ACH credits, now a Nacha obligation in phases.
- Name-to-account matching, consortium data sharing, and mule-account detection (new accounts, shared attributes, pass-through behavior).
- Friction for risky instant payments: step-up authentication, warnings contextualized to scam type, and holds on first-time high-value payees.
- Device binding, behavioral biometrics, and SIM-swap indicators.
- Rail-level controls: configurable transaction limits, velocity checks, and negative lists. Verify the current feature set offered by each network.

**Key Points**

- Controls that are *independent* of the payment initiator are the most effective against BEC. The callback must use independently sourced contact data.
- A control that exists but is bypassed or declined is evidence against the customer in loss-allocation disputes.
- Daily reconciliation turns a 60-day exposure into a 2-day one for business accounts.

---

### Incident Response and Recovery

| Time | Action |
| --- | --- |
| First minutes to hours | Call the bank's fraud or treasury hotline. Request a wire recall or return request, or an ACH reversal or return request. Ask the bank to contact the beneficiary bank and to place holds. Provide UETR, Fedwire IMAD/OMAD, ACH trace numbers, or RTP/FedNow message IDs. |
| Same day | Preserve evidence: email, server and mailbox logs, bank-portal logs, workstation images. Disable compromised credentials and mailbox rules. Notify counsel and the insurer. |
| First 72 hours | File a complaint with the FBI's Internet Crime Complaint Center (IC3). For eligible international wires, ask the bank to engage FinCEN's Rapid Response Program or the FBI's Financial Fraud Kill Chain. File police reports as appropriate. |
| Days to weeks | Provide written notice to the bank (protecting 4A-204 interest and Regulation E rights). Follow up with the beneficiary bank. Consider emergency court relief such as a TRO against the beneficiary account holder or bank. |
| Ongoing | Insurance proof of loss, civil recovery, and tracing. Bank SAR filings run in parallel. |

Rail-specific recovery points:

- **ACH:** An ODFI can request that an RDFI return an entry. The RDFI must respond within 10 banking days, but the response is not necessarily a return. ACH reversals exist for erroneous entries (duplicates, wrong amount, wrong date) within short windows and are not a general fraud remedy.
- **Wire:** Recall requests proceed through the sending bank, via Fedwire messages or SWIFT gpi Stop and Recall for cross-border payments. Success depends on whether funds remain and on beneficiary-bank cooperation.
- **Instant payments:** A return request is sent through the network. The receiving institution may agree if funds remain and its policies allow.

[Inference] Recovery rates fall sharply with elapsed time and with the number of onward transfers, which is why the first hours matter most.

---

### Forensic Investigation Methodology

#### Step Sequence

1. **Scope and preserve.** Issue a legal hold. Image mailboxes, endpoints, and relevant servers. Secure bank and ERP logs.
2. **Establish the timeline.** Reconstruct events from first contact with the fraudster through discovery, including authorization steps and approvals.
3. **Authenticate evidence.** Validate email headers (Received chain, SPF/DKIM/DMARC results, Reply-To mismatch, lookalike domain registration data), and confirm which devices and IPs accessed which systems.
4. **Trace funds.** Follow the payment through each hop using bank records, message IDs, and subpoenaed or voluntarily provided statements.
5. **Assess controls.** Compare actual controls against policy and against what was reasonably available, including declined bank features.
6. **Quantify loss.** Compute gross and net loss, recoveries, and consequential costs.
7. **Report and testify.** Document findings under applicable professional standards, with sufficient detail to withstand cross-examination.

#### Evidence Sources

| Source | Key Fields | Use |
| --- | --- | --- |
| Bank statements and portals | Dates, amounts, user IDs, IPs, devices | Establish authorization and timeline |
| Fedwire message data | IMAD (sender-assigned), OMAD (Federal Reserve-assigned), amount, parties | Wire tracking and recall |
| SWIFT messages | UETR, MT103/pacs.008, intermediary banks | Cross-border tracing |
| ACH files | Trace number, SEC code, entry description, return codes | Entry-level tracing and return analysis |
| RTP/FedNow ISO 20022 messages | Message ID, end-to-end ID, UETR (where used) | Instant-payment tracing |
| Email and cloud logs | Headers, inbox rules, OAuth grants, sign-in logs | Compromise vector |
| ERP/HRIS audit trails | Vendor or payee change logs, approver identity | Control analysis |
| Phone and callback records | Numbers dialed, call duration | Verification evidence |
| Beneficiary account records (via legal process) | KYC, opening documents, outflows | Mule identification |

#### Tracing Funds in Commingled Accounts

Courts and practitioners use several tracing conventions. Which is permitted depends on jurisdiction and facts.

- **Lowest Intermediate Balance Rule (LIBR):** Traceable victim funds cannot exceed the lowest balance reached after the deposit. The wrongdoer is presumed to spend personal funds first.
- **FIFO / LIFO:** Withdrawals are matched to deposits in time order or reverse order.
- **Pro rata:** Withdrawals are apportioned across sources by share of the balance.

**Example (LIBR).** A mule account holds $8,000 of its owner's funds. It receives $100,000 of stolen funds (balance $108,000), then pays out $70,000 (balance $38,000), then pays out $30,000 (balance $8,000), then receives a legitimate $20,000 (balance $28,000).

- The lowest intermediate balance after the stolen deposit is $8,000.
- Under LIBR, the traceable stolen funds are limited to $8,000. The later $20,000 deposit does not restore traceability.
- A pro-rata approach would yield a different, typically larger traceable amount.

#### Loss Quantification

$$L_{net} = G - R_{bank} - R_{ins} - R_{other} + C_{cons}$$

where $G$ is the gross loss, $R_{bank}$ is funds recovered through bank recall or freeze, $R_{ins}$ is insurance recoveries, $R_{other}$ is other recoveries (civil judgment, restitution), and $C_{cons}$ is consequential costs (investigation fees, legal costs, late fees, interest on lost funds, remediation). Whether consequential costs are recoverable depends on the contract, the insurance policy, and the legal theory.

---

### Accounting, Reporting, and Tax Implications

- **Loss recognition.** Cash paid to a fraudster is a realized loss when discovered. Under ASC 450-20, a loss is accrued when it is probable and reasonably estimable. For a completed payment, the loss is typically recognized at discovery. If the payee's legitimate invoice remains owed, the payable is reinstated.
- **Recoveries.** Recovery from insurance is generally recognized when realization is probable, up to the amount of the loss recognized. Recoveries beyond recognized loss are gain contingencies, recognized only when realized (ASC 450-30). Amounts frozen at a beneficiary bank but not yet released are generally not recognized until recovery is probable.
- **Subsequent events (ASC 855).** Fraud discovered after the balance sheet date but before issuance may require adjustment (if it evidences a condition that existed at the balance sheet date) or disclosure.
- **ICFR evaluation.** Management evaluates whether the control failure is a deficiency, significant deficiency, or material weakness. The SEC's 2018 Section 21(a) report links cyber-related fraud to the internal accounting controls requirement.
- **Auditor responsibilities.** Fraud-risk procedures under AS 2401 (PCAOB) or AU-C 240 (AICPA). A known BEC event bears on risk assessment, journal entry testing, and vendor master testing.
- **Presentation.** Typically within operating expenses or other loss captions, consistent with entity policy, and disclosed if material.
- **Tax.** Business theft losses may be deductible under IRC §165 in the year of discovery, reduced by any claim for reimbursement with a reasonable prospect of recovery. Tax treatment depends on facts, jurisdiction, and the taxpayer's circumstances, so consult a tax advisor.
- **Bank perspective.** Customer reimbursements, unrecovered returns, and settlement losses are recorded as operational losses (commonly categorized as external fraud for Basel operational-risk purposes). Recoveries reduce the loss when probable or received.

---

### Worked Example: Wire BEC Loss

**Scenario.** A manufacturer owes a legitimate supplier $486,500. On Monday, the AP clerk receives an email that appears to come from the supplier's controller, using a lookalike domain, announcing new bank details "due to an audit." The clerk emails back to confirm, receives a reassuring reply, and does not call the supplier. On Tuesday at 2:10 p.m., treasury releases a wire under dual control: the initiator and approver both rely on the clerk's documentation. On Friday, the legitimate supplier chases payment. The company notifies its bank that afternoon.

```mermaid
sequenceDiagram
    participant F as Fraudster
    participant AP as Company AP Clerk
    participant T as Company Treasury
    participant B as Company Bank
    participant MB as Beneficiary (Mule) Bank
    participant V as Legitimate Supplier
    F->>AP: Spoofed email with new bank details
    AP->>F: Confirmation email (no phone callback)
    AP->>T: Payment request with altered details
    T->>B: Wire release 486,500 (dual approval)
    B->>MB: Fedwire payment order
    MB-->>F: Funds credited and moved onward
    V->>AP: Payment inquiry (Friday)
    AP->>B: Fraud notice and recall request
    B->>MB: Recall request
    MB-->>B: 212,300 frozen and returned
```

**Recovery results.**

- Frozen and returned by the beneficiary bank: $212,300.
- Crime/social-engineering insurance: sublimit $250,000, retention $25,000.

**Net loss before insurance:**

$$L = 486{,}500 - 212{,}300 = 274{,}200$$

**Insurance recovery:**

$$I = \min(L - 25{,}000,\ 250{,}000) = \min(249{,}200,\ 250{,}000) = 249{,}200$$

**Net unrecovered loss:**

$$274{,}200 - 249{,}200 = 25{,}000$$

(equal to the retention).

**Journal entries (illustrative; all amounts in USD):**

| # | Event | Debit | Credit | Amount |
| --- | --- | --- | --- | --- |
| 1 | Original payment to the fraudster | Accounts Payable | Cash | 486,500 |
| 2 | Discovery: reinstate the liability to the legitimate supplier and recognize loss | Loss from Payment Fraud | Accounts Payable | 486,500 |
| 3 | Frozen funds returned | Cash | Loss from Payment Fraud | 212,300 |
| 4 | Insurance recovery deemed probable | Insurance Recovery Receivable | Loss from Payment Fraud | 249,200 |
| 5 | Insurer pays | Cash | Insurance Recovery Receivable | 249,200 |
| 6 | Pay the legitimate supplier | Accounts Payable | Cash | 486,500 |

**Output** (ledger result): Loss from Payment Fraud closes at a net debit of $25,000 (486,500 − 212,300 − 249,200). Accounts Payable is cleared on payment of the legitimate invoice.

**Root-cause findings a forensic report would document:**

1. Bank-detail change accepted by email without callback to an independently sourced number.
2. Dual control existed, but both approvers relied on the same unverified documentation (a failure of independence).
3. Lookalike-domain indicators were not detected by email security.
4. No cooling-off or hold on first payment to new beneficiary details.
5. Fast detection (Friday) permitted partial recovery, but the first days were lost.

---

### Emerging Threats and Trends

- **Generative AI and deepfakes:** Voice cloning and video impersonation of executives to authorize payments. A widely reported 2024 case involved a multinational firm's employee transferring roughly US$25 million after a deepfake video conference. Controls must not rely on voice or video recognition as sole verification.
- **Scam industrialization:** Long-con investment scams ("pig butchering") and scam compounds feeding mule networks, with crypto off-ramps.
- **Mule recruitment through social media and job scams**, including unwitting "payment processing" roles.
- **ISO 20022 data richness:** Structured remittance data, legal entity identifiers, and UETRs enable better analytics and tracing, but only if institutions capture and retain them.
- **Network-level fraud data sharing:** Shared fraud flags, scam-classification reporting, and consortium models across rails. [Inference] These should improve mule detection over time.
- **Liability reform debates:** Proposals to shift some authorized-scam losses toward banks or platforms, modeled on the UK approach. [Unverified] The status of U.S. proposals may have changed, so check current developments.
- **Account validation and payee verification** becoming standard on instant rails.

---

### Common Pitfalls

- Treating "authorized" as "no one's problem." Induced authorization still produces a recoverable and accountable event, with documentation and control implications.
- Relying on dual control without independence of information sources.
- Assuming ACH is always reversible. Business unauthorized entries have a 2-banking-day window, and fraud reversals are not a general ACH right.
- Assuming wires and instant payments can be recalled on demand.
- Delaying bank notice. Notice timing affects Article 4A interest, Regulation E liability tiers, and recovery odds.
- Overlooking the ledger side: reinstating the payable, recognizing insurance recoveries only when probable, and evaluating ICFR consequences.

---

**Conclusion**

ACH, wire, and real-time payment fraud differ most in *finality*. ACH offers rules-based return rights with asymmetric windows, wires offer limited recall through cooperation and legal process, and instant payments offer almost none. Forensic accountants therefore concentrate on three things: classifying the event (unauthorized or induced), reconstructing and tracing it from message-level evidence, and allocating and accounting for the loss. The strongest defenses are independent verification of payee changes, daily reconciliation, risk-based monitoring (now mandated in phases under the Nacha Operating Rules), and immediate escalation when fraud is suspected.

**Related Topics**

- Business Email Compromise investigation techniques and email forensics
- UCC Article 4A case law and commercial reasonableness analysis
- Money mule networks and layering analytics (graph and link analysis)
- Check fraud, positive pay, and remote deposit capture fraud
- Card-not-present and chargeback fraud
- Synthetic identity fraud and account-opening controls
- Sanctions, AML, and SAR narrative drafting for payment fraud
- Insurance coverage analysis: crime, cyber, and social-engineering endorsements
- ICFR and SOX 404 deficiency evaluation for payment controls
- Asset tracing and recovery: tracing doctrines, TROs, and freezing orders
- ISO 20022 data fields for forensic tracing
- Cryptocurrency off-ramps and tracing