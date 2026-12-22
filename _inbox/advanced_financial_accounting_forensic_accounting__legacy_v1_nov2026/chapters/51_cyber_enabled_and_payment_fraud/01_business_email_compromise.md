## Business Email Compromise


### Definition and Scope

**Business Email Compromise (BEC)** is a fraud scheme in which a criminal uses email, by impersonation or by taking over a legitimate account, to trick a person or organization into sending money, changing payment details, or disclosing sensitive data. The attacker does not need to break into financial systems. The attack succeeds when an authorized employee executes a legitimate payment instruction that is actually fraudulent.

Related terms used by investigators and regulators:

- **Email Account Compromise (EAC):** the attacker controls a real mailbox, often of an executive, vendor, or professional adviser.
- **Vendor Email Compromise (VEC):** the attacker targets the supplier relationship, usually to redirect a legitimate invoice payment.
- **Payment diversion fraud:** the broader category covering any redirection of funds by false instructions.
- **CEO fraud and invoice fraud:** common labels for two of the best-known scenarios.

BEC sits at the intersection of cybercrime and payment fraud. The intrusion is technical, but the loss event is a payment, so investigations need both digital forensics and forensic accounting.

**Key Points**

- BEC is a social-engineering fraud. The control failure is usually procedural (payment verification) as much as technical (email security).
- Time is the dominant variable in recovery. Funds are typically moved through intermediary accounts within hours or days.
- Email authentication (SPF, DKIM, DMARC) blocks direct domain spoofing. It does not stop lookalike domains or compromised legitimate mailboxes.
- A sound investigation separates three questions: how the attacker gained access or credibility, how the payment decision was made, and where the money went.
- Legal conclusions below are illustrative and jurisdiction-dependent. Confirm with counsel.

### Threat Landscape

The FBI's Internet Crime Complaint Center (IC3) reported record internet-crime losses of about $20.9 billion for 2025, a 26\% increase over the prior year. For BEC specifically, IC3 received 24,768 complaints with losses of about $3.046 billion in 2025, compared with 21,442 complaints and about $2.77 billion in 2024. BEC ranked second among crime types by loss, behind investment fraud. Wire transfers accounted for the bulk of fraud losses in BEC cases, in contrast to cryptocurrency, which dominated investment and tech-support scams. [FBI Report: Online Scams Stole $20.9 Billion from Americans in 2025 +3](https://www.techlicious.com/blog/fbi-online-scam-losses-2025/)

**AI-enabled social engineering.** IC3's report isolated AI-related losses for the first time. It attributed about $30.3 million in losses to BEC schemes involving AI, noting that chat generators can produce official-sounding emails that mimic executives and that voice cloning can support the same fraud. The AI-attributed BEC figure is small relative to total BEC losses, and it depends on what victims self-report. [Inference: the true share of AI-assisted BEC is probably higher than self-reported complaints indicate.] [ppc](https://ppc.land/ai-linked-fraud-costs-americans-893-million-fbi-reports-for-2025/)

**Account takeover as an entry path.** The IC3 report notes that account takeover increasingly appears as the initiating mechanism for other fraud types, including BEC. [adamsandreese](https://www.adamsandreese.com/the-ledger/fbi-releases-2025-internet-crime-report-key-takeaways-for-the-payments-industry)

IC3 statistics reflect only complaints submitted to the FBI. They understate total losses and are not a random sample.

### Taxonomy of BEC Scenarios

| Scenario | Mechanism | Typical target | Typical red flags |
| --- | --- | --- | --- |
| CEO / executive impersonation | Fake or spoofed executive requests an urgent confidential transfer | Finance staff, controllers | Urgency, secrecy, unusual beneficiary, request outside normal approvals |
| Vendor / invoice redirection | Attacker supplies "updated" bank details for a real vendor | Accounts payable | Bank change by email, new country, new beneficiary name |
| Account compromise (EAC) | Real mailbox is taken over and used to send instructions | Customers, vendors, colleagues | Messages sent at odd hours, hidden inbox rules, changed signature |
| Attorney or professional impersonation | Attacker poses as counsel on a confidential deal or settlement | Executives, deal teams | Time-limited "confidential" payments |
| Real-estate / closing fraud | Fraudulent wire instructions are inserted into a transaction thread | Buyers, title and escrow agents | Instructions changed near closing, pressure to wire quickly |
| Payroll diversion | Attacker asks HR to change an employee's direct-deposit account | HR and payroll teams | Account change request from personal email or compromised mailbox |
| Data theft | Attacker requests tax forms, employee data, or client lists | HR and finance | Request for bulk sensitive data by email |
| Gift card / expense requests | Low-value but high-volume requests from an impersonated manager | Junior staff | Requests for secrecy and unusual payment methods |

### Attack Lifecycle

```mermaid
flowchart TD
    A["Reconnaissance: org charts, vendors, payment cycles, public filings"] --> B["Initial access or impersonation setup"]
    B --> B1["Credential phishing, adversary-in-the-middle, token theft"]
    B --> B2["Lookalike domain or display-name spoofing"]
    B1 --> C["Mailbox persistence: inbox rules, forwarding, OAuth app consent"]
    B2 --> D["Thread study or thread hijack"]
    C --> D
    D --> E["Payment instruction delivered: new bank details or urgent transfer"]
    E --> F["Victim executes payment through wire, ACH, or other rail"]
    F --> G["Funds land in first-hop account"]
    G --> H["Layering through mule accounts, shell companies, crypto"]
    H --> I["Cash-out and repatriation"]
    I --> J["Detection: vendor complaint, reconciliation, or bank alert"]
    J --> K["Recall request, bank freeze, law enforcement report"]
```

### Technical Mechanics

#### Email Authentication Outcomes by Scenario

SPF, DKIM, and DMARC verify that a message is authorized by the sending domain. They say nothing about whether the sender is who they claim to be.

| Scenario | SPF / DKIM / DMARC result | Why |
| --- | --- | --- |
| Direct spoof of the victim's own domain | Fails, and is blocked if DMARC policy is `reject` | Attacker is not authorized to send for that domain |
| Lookalike domain registered by attacker | Passes for the attacker's domain | Attacker legitimately controls the lookalike domain |
| Display-name spoof from free-mail address | Passes for the free-mail domain | Only the display name is forged |
| Compromised legitimate mailbox | Passes | Message is sent through authentic infrastructure |

This is why a passing authentication result must never be treated as proof of legitimacy.

#### Lookalike Domains

Common techniques include transposed or substituted characters, added hyphens, different top-level domains, and internationalized (Unicode) homoglyphs. Detection relies on string-distance measures. The Levenshtein distance $d_L(a,b)$ is the minimum number of single-character insertions, deletions, and substitutions needed to turn $a$ into $b$. Domains within a small distance of a trusted domain, such as $d_L \le 2$, deserve review.

```python
import unicodedata

CONFUSABLES = {"rn": "m", "vv": "w", "0": "o", "1": "l"}

def normalize(domain: str) -> str:
    d = unicodedata.normalize("NFKC", domain.lower())
    for src, dst in CONFUSABLES.items():
        d = d.replace(src, dst)
    return d

def levenshtein(a: str, b: str) -> int:
    prev = list(range(len(b) + 1))
    for i, ca in enumerate(a, 1):
        cur = [i]
        for j, cb in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (ca != cb)))
        prev = cur
    return prev[-1]

def is_lookalike(candidate: str, trusted: str, max_dist: int = 2) -> bool:
    if candidate.lower() == trusted.lower():
        return False
    return levenshtein(normalize(candidate), normalize(trusted)) <= max_dist
```

This is a screening heuristic. It will produce false positives and false negatives. Internationalized domain names should be decoded from punycode before comparison. Results depend on the confusables list used.

#### Mailbox Takeover and Persistence

Attackers who gain a mailbox typically:

- Create **inbox rules** that move, delete, or mark as read any messages containing words such as "invoice," "payment," or "wire," so the real user does not see replies.
- Set **forwarding** (mailbox-level or transport rules) to an external address.
- Add **delegate permissions** or consent to a malicious **OAuth application**, which can persist after a password reset.
- Steal **session tokens** through adversary-in-the-middle phishing, bypassing SMS or app-code MFA.
- Use the mailbox to read ongoing threads and send convincing replies inside real conversations (thread hijacking).

Representative MITRE ATT&CK techniques: Phishing (T1566), Valid Accounts (T1078), Email Forwarding Rule (T1114.003), Steal Web Session Cookie (T1539), Multi-Factor Authentication Request Generation (T1621), Internal Spearphishing (T1534), and Impersonation (T1656). Technique identifiers may be revised between ATT&CK versions.

### Money Movement and Laundering Patterns

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="100%" role="img" aria-label="Typical BEC money flow">
<title>Typical BEC Money Flow (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="currentColor">Typical BEC Money Flow (svg_diagram)</text>
<rect x="10" y="70" width="130" height="70" rx="8" fill="#1565c0" fill-opacity="0.22" stroke="currentColor" />
<text x="75" y="100" text-anchor="middle" font-size="13" fill="currentColor">Victim company</text>
<text x="75" y="118" text-anchor="middle" font-size="12" fill="currentColor">authorizes payment</text>
<rect x="165" y="70" width="130" height="70" rx="8" fill="#6a1b9a" fill-opacity="0.22" stroke="currentColor" />
<text x="230" y="100" text-anchor="middle" font-size="13" fill="currentColor">First-hop account</text>
<text x="230" y="118" text-anchor="middle" font-size="12" fill="currentColor">mule or shell entity</text>
<rect x="320" y="70" width="130" height="70" rx="8" fill="#f9a825" fill-opacity="0.25" stroke="currentColor" />
<text x="385" y="100" text-anchor="middle" font-size="13" fill="currentColor">Second-hop accounts</text>
<text x="385" y="118" text-anchor="middle" font-size="12" fill="currentColor">split and re-sent</text>
<rect x="475" y="70" width="130" height="70" rx="8" fill="#c62828" fill-opacity="0.22" stroke="currentColor" />
<text x="540" y="100" text-anchor="middle" font-size="13" fill="currentColor">Conversion</text>
<text x="540" y="118" text-anchor="middle" font-size="12" fill="currentColor">crypto, goods, cash</text>
<rect x="630" y="70" width="130" height="70" rx="8" fill="#2e7d32" fill-opacity="0.22" stroke="currentColor" />
<text x="695" y="100" text-anchor="middle" font-size="13" fill="currentColor">Offshore or</text>
<text x="695" y="118" text-anchor="middle" font-size="12" fill="currentColor">final beneficiary</text>
<line x1="140" y1="105" x2="163" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="295" y1="105" x2="318" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="450" y1="105" x2="473" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="605" y1="105" x2="628" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="152" y="62" text-anchor="middle" font-size="11" fill="currentColor">T+0</text>
<text x="307" y="62" text-anchor="middle" font-size="11" fill="currentColor">hours</text>
<text x="462" y="62" text-anchor="middle" font-size="11" fill="currentColor">1-3 days</text>
<text x="617" y="62" text-anchor="middle" font-size="11" fill="currentColor">days</text>
<rect x="10" y="180" width="750" height="50" rx="8" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="385" y="202" text-anchor="middle" font-size="13" fill="currentColor">Recovery window narrows with each hop. A freeze at the first-hop bank has the best odds.</text>
<text x="385" y="220" text-anchor="middle" font-size="12" fill="currentColor">Timings are illustrative and vary by case.</text>
</svg>

**Payment rails commonly involved.**

- Domestic wires and ACH credits.
- International wires, often to accounts in jurisdictions different from the vendor's.
- Real-time payment networks, where irrevocability shortens the recall window.
- Checks, which are slower and recoverable in some cases.
- Gift cards and cryptocurrency, used mainly in the cash-out stage.

**Mule typologies.** Beneficiary accounts are often held by witting or unwitting intermediaries, newly opened business accounts, or shell companies. Investigators look for rapid in-and-out movement, splitting into sub-threshold amounts, round-number transfers, and accounts with little prior activity receiving a large credit from an unrelated business.

### Forensic Investigation Methodology

#### Phase 1: Contain and Preserve

1. Preserve evidence before remediation changes the state of the environment: mailbox contents, message headers, rule definitions, sign-in logs, audit logs, and gateway or proxy logs.
2. Place the affected mailboxes under legal hold.
3. Contain the compromise: reset credentials, revoke active sessions and refresh tokens, remove malicious rules, forwarding, delegates, and OAuth grants, and review registered MFA methods.
4. Apply a handling standard for digital evidence, such as ISO/IEC 27037, and follow the incident response guidance in the current NIST SP 800-61 revision.

Log retention depends on licensing and configuration. In Microsoft 365, for example, unified audit log and sign-in log retention windows differ by plan, so early acquisition matters. Verify current retention against the vendor's documentation.

#### Phase 2: Determine the Attack Class

| Question | If yes | If no |
| --- | --- | --- |
| Did the fraudulent message originate from the genuine mailbox, as shown by sign-in logs and message trace? | Account compromise (EAC). Scope the intrusion. | Go to next question |
| Is the sender domain registered by a third party and similar to a trusted domain? | Lookalike impersonation. Investigate domain registration data and infrastructure. | Go to next question |
| Is only the display name forged on an unrelated address? | Display-name spoofing. | Check for internal process manipulation, or insider involvement |

An insider-assisted scheme is a possibility to rule in or out through payment-approval and vendor-master audit trails.

#### Phase 3: Header and Log Analysis

Key header fields: `Received` chain (hop order, from the bottom up), `Authentication-Results`, `Return-Path`, `From` versus `Reply-To`, `Message-ID` and `In-Reply-To` (thread continuity), and `Date` with time zone.

In Microsoft 365, relevant audit operations include inbox rule creation or modification, mailbox permission changes, forwarding configuration, application consent, and mailbox item access events. Sign-in analysis should look at IP addresses, user agents, geolocation, impossible-travel patterns, legacy authentication, and MFA events.

Attribution from IP addresses is weak evidence because attackers use VPNs, residential proxies, and compromised infrastructure. [Inference: geolocation of a sign-in IP should be reported as an indicator, not as proof of an actor's location.]

#### Phase 4: Reconstruct the Payment Decision

- Map the approval chain: who requested, reviewed, approved, and released the payment.
- Recover the vendor-master change record, including who changed the bank details, how the change was authorized, and any callback verification.
- Identify the control that should have stopped the payment and why it did not (bypassed, not performed, performed against attacker-supplied contact details).
- Preserve the payment instruction messages (for example, wire file or SWIFT message), including the unique end-to-end transaction reference (UETR) where applicable.

#### Phase 5: Trace and Recover Funds

Obtain the beneficiary bank, account number, and beneficiary name from the payment record. Request an immediate recall through the originating bank. Report to law enforcement. The IC3 Recovery Asset Team (RAT) was established in February 2018 to streamline communication with financial institutions, and its Financial Fraud Kill Chain process depends on a detailed complaint with the required banking data. [ic3](https://www.ic3.gov/Outreach/Brochures/IC3-FFKC_Domestic.pdf)

For January 1 to December 31, 2025, the domestic kill-chain process reported 3,574 incidents with losses of $832,965,941, of which $507,042,623 was frozen, a 61% recovery rate. A separate report of the broader RAT results cites 3,900 actions against $1.164 billion in attempted theft, with $679 million frozen, a 58% success rate. The two sets of figures differ in scope (domestic versus overall), so cite the specific program and period. In one case the RAT froze $1.3 million in fraudulent wire proceeds in a real-estate BEC and prevented an additional $6 million loss. Frozen funds are not the same as returned funds, and results depend on speed. [IC3 FFKC Domestic +2](https://www.ic3.gov/Outreach/Brochures/IC3-FFKC_Domestic.pdf)

International kill-chain requests commonly depend on criteria such as transfer size and recency. Confirm current eligibility thresholds with IC3 rather than relying on any published rule of thumb.

### Forensic Accounting Detection and Analytics

#### Vendor-Master and Payment Analytics

Detective tests that surface BEC-style payment diversion:

1. Bank-account changes followed within a short window by a payment.
2. A new beneficiary account receiving its first payment.
3. Payments significantly above a vendor's historical distribution.
4. Vendor contact email domain changed shortly before a bank change.
5. Beneficiary country differs from the vendor's registered country.
6. Duplicate bank accounts across different vendors, or between a vendor and an employee.
7. Off-cycle or manually released payments just below approval thresholds.
8. Beneficiary name on the payment differs from the vendor legal name.

```sql
-- Bank changes followed by payments within 7 days (adapt date functions to your SQL dialect)
WITH bank_changes AS (
  SELECT vendor_id, change_ts, old_bank_acct, new_bank_acct, changed_by
  FROM vendor_master_audit
  WHERE field_name = 'bank_account'
)
SELECT p.payment_id, p.vendor_id, p.amount, p.payment_ts,
       b.change_ts, b.changed_by,
       DATEDIFF(day, b.change_ts, p.payment_ts) AS days_since_change
FROM payments p
JOIN bank_changes b ON b.vendor_id = p.vendor_id
WHERE p.payment_ts >= b.change_ts
  AND DATEDIFF(day, b.change_ts, p.payment_ts) <= 7
  AND p.amount >= 10000;
```

Table and column names are placeholders. Behavior varies by database platform and ERP schema.

#### Suspicious Mailbox Rule Hunting

```kusto
// Microsoft Sentinel style query; schema and field names vary by connector and version
OfficeActivity
| where TimeGenerated > ago(30d)
| where OfficeWorkload == "Exchange"
| where Operation in ("New-InboxRule", "Set-InboxRule", "UpdateInboxRules")
| extend Params = tostring(Parameters)
| where Params has_any ("DeleteMessage", "MoveToFolder", "ForwardTo", "RedirectTo", "MarkAsRead")
| where Params has_any ("invoice", "payment", "wire", "bank", "remit")
| project TimeGenerated, UserId, ClientIP, Operation, Params
```

#### Composite Risk Scoring

A weighted score ranks payments for review:

$$R = \sum_{i=1}^{n} w_i f_i$$

where $f_i \in \{0,1\}$ indicates whether red-flag test $i$ fired and $w_i$ is its weight. A transaction that is an outlier relative to the vendor's history can be flagged with a standardized score:

$$z = \frac{x - \mu}{\sigma}$$

Weights are a design choice and should be calibrated against historical confirmed fraud and false-positive rates.

### Preventive and Detective Controls

| Layer | Control | Primary threat addressed | Residual weakness |
| --- | --- | --- | --- |
| Email | DMARC with `p=reject`, plus SPF and DKIM | Direct domain spoofing | Lookalike domains, compromised accounts |
| Email | External-sender tagging, lookalike-domain monitoring | Impersonation | Alert fatigue |
| Identity | Phishing-resistant MFA (FIDO2/passkeys), conditional access, disabling legacy authentication | Credential and token theft | Rollout gaps, helpdesk reset abuse |
| Identity | Restrict user OAuth consent, alert on new inbox rules and forwarding | Persistence after takeover | Detection depends on log coverage |
| Payment | Out-of-band callback to a **independently sourced** phone number before changing bank details | Vendor redirection | Callback to attacker-supplied number defeats it |
| Payment | Dual authorization and segregation of duties between vendor-master changes and payment release | Single-point manipulation | Collusion, compromised approvers |
| Payment | Payee name verification, positive pay for checks, holds on first payments to new accounts | Misdirected funds | Not available on every rail or country |
| Detective | Daily reconciliation, analytics on vendor changes, rapid reporting channel | Late detection | Depends on staff discipline |
| People | Targeted training for finance, HR, and executive assistants | Human error | Decays without reinforcement |

**Payee verification regimes.** Name-and-account verification services are expanding. In the euro area, the Instant Payments Regulation requires payment service providers to offer verification of payee, with obligations phased in around October 2025. In the UK, mandatory reimbursement for authorized push payment fraud (introduced in October 2024) applies mainly to consumers, microenterprises, and small charities, so larger businesses generally cannot rely on it. In the US, Nacha has adopted ACH fraud-monitoring rule changes with phased effective dates in 2026. Confirm the text and applicability of each regime before relying on it.

### Legal and Liability Framework

**Criminal exposure (US illustrations).** Wire fraud (18 U.S.C. § 1343), bank fraud (§ 1344), unauthorized access (the Computer Fraud and Abuse Act, § 1030), aggravated identity theft (§ 1028A), and money-laundering conspiracy (§ 1956(h)). Mule account holders can face liability based on knowledge or willful blindness. Other jurisdictions have equivalent fraud and laundering offenses.

**Allocation of loss between victim and bank.** In the US, funds transfers between businesses are generally governed by UCC Article 4A. A payment order the customer actually issued, even under deception, is typically treated as authorized, so the customer bears the loss unless the bank failed to follow an agreed, commercially reasonable security procedure or otherwise breached its duties. For payment orders that identify a beneficiary by both name and account number, Article 4A generally allows the beneficiary's bank to rely on the account number, which limits claims based on name mismatch absent knowledge of it. Time limits for notifying the bank of errors are short. These rules vary by state and contract, so counsel should assess the specific facts.

**Allocation of loss between payer and vendor.** Courts often look at which party was best positioned to prevent the fraud, including whose email system was compromised and whose controls failed. Outcomes are fact-specific and not uniform. [Inference: contract terms on payment-instruction changes and notice often influence allocation.]

**Insurance.** Coverage turns on the policy language. Crime policies may cover "funds transfer fraud" or "social engineering fraud" only through endorsements that often carry sublimits well below the main policy limits. Reports from law-firm commentary state that courts across multiple circuits have issued conflicting rulings on whether standard computer-fraud provisions cover BEC losses induced through social engineering. Give notice to carriers early, since notice and cooperation conditions can affect coverage. [daeryunlaw](https://www.daeryunlaw.com/zh/practices/detail/business-email-compromise)

**Civil recovery.** Depending on jurisdiction, options can include emergency injunctions and asset-freezing orders, claims against unknown defendants, constructive-trust and unjust-enrichment claims, and disclosure orders against banks to identify account holders. The availability and speed of each varies by jurisdiction.

**Regulatory reporting.** Financial institutions file suspicious activity reports and should check the current FinCEN advisories and key terms for email-compromise fraud. Organizations may also have data-breach notification duties if personal data was exposed in the mailbox.

### Response Timeline

| Window | Priority actions |
| --- | --- |
| First hour | Call the originating bank to request a recall and a freeze; gather the payment details (beneficiary bank, account, amount, reference); notify internal security and legal |
| Hours 1 to 24 | File a complaint with law enforcement (in the US, IC3 and the local FBI field office); preserve logs and mailboxes; contain the compromise; notify the insurer; alert the counterparty through a verified channel |
| Days 1 to 3 | Scope the intrusion (other mailboxes, other payments, other victims); begin trace of funds; evaluate regulatory or contractual notification duties |
| Weeks 1 to 4 | Complete forensic report; quantify loss; pursue insurance and civil remedies; remediate controls and test |

### Worked Examples

**Example 1: Lookalike-domain invoice redirect (header analysis)**

An accounts-payable clerk receives a reply in an existing invoice thread asking to use new remittance details. Sanitized headers:

```text
Received: from mail-out.vps-host.example (203.0.113.45) by mx.victim-corp.example
Authentication-Results: mx.victim-corp.example;
  spf=pass smtp.mailfrom=northwlnd-supply.example;
  dkim=pass header.d=northwlnd-supply.example;
  dmarc=pass header.from=northwlnd-supply.example
From: "Dana Whitfield" <ar@northwlnd-supply.example>
Reply-To: ar@northwlnd-supply.example
Subject: RE: Invoice 88214 - Updated Remittance Details
In-Reply-To: <CA+8f21@mail.northwind-supply.example>
Message-ID: <20261103T142201.4821@northwlnd-supply.example>
Date: Tue, 03 Nov 2026 14:22:01 +0000
```

**Output (analysis)**

- SPF, DKIM, and DMARC all pass, but for `northwlnd-supply.example`, which differs from the genuine `northwind-supply.example` by one character (`l` for `i`). Authentication confirms the sender controls that lookalike domain, not that it is the vendor.
- `In-Reply-To` points to a message ID on the genuine vendor's domain, which suggests the attacker had read access to the original thread. This indicates that the vendor's mailbox, or a mailbox on the buyer's side, may be compromised. [Inference: thread knowledge strongly suggests prior access, but alternative explanations such as a forwarded copy should be tested.]
- The sending IP resolves to a hosting provider, not to the vendor's mail infrastructure.
- Recommended steps: check domain registration date and registrar, search for other messages from the lookalike domain, notify the vendor through a known-good channel, and review all payments to the new beneficiary.

**Example 2: Account compromise with a hidden inbox rule**

A finance manager's mailbox sends payment instructions to customers, who later complain. Audit logs show:

```json
{
  "Operation": "New-InboxRule",
  "UserId": "finance.manager@victim-corp.example",
  "ClientIP": "198.51.100.77",
  "CreationTime": "2026-10-28T02:14:09Z",
  "Parameters": [
    {"Name": "SubjectOrBodyContainsWords", "Value": "invoice;payment;wire"},
    {"Name": "MarkAsRead", "Value": "True"},
    {"Name": "MoveToFolder", "Value": "RSS Subscriptions"}
  ]
}
```

**Output (analysis)**

- The rule fires on financial keywords, marks them as read, and moves them to an obscure folder, which hides customer replies from the mailbox owner.
- The rule was created at 02:14 UTC from an IP unrelated to the user's normal sign-in pattern. Compare the IP and user agent with the user's historical sign-ins.
- The scope must include everything the attacker could read, so review mailbox access events for the full window since the first anomalous sign-in, not only the date of the rule.
- Containment must remove the rule, revoke sessions and tokens, and check for forwarding, delegates, and OAuth grants.

**Example 3: Loss quantification and recovery**

A company wires $480,000 to a fraudulent account. The bank freezes $312,000. Forensic, legal, and remediation costs total $65,000. The company's social-engineering endorsement has a $100,000 sublimit and a $10,000 retention.

$$RR = \frac{F}{L} = \frac{312{,}000}{480{,}000} = 65\%$$

| Item | Amount |
| --- | --- |
| Gross fraudulent transfer | $480,000 |
| Less: funds frozen and returned | ($312,000) |
| Net direct loss | $168,000 |
| Add: forensic, legal, remediation costs | $65,000 |
| Total economic loss | $233,000 |

Insurance recovery under the endorsement is $\min(168{,}000 - 10{,}000,\ 100{,}000) = \$100{,}000$, assuming the policy treats the net direct loss as the covered loss and does not cover the other costs. The uninsured loss would be about $133,000. The actual treatment of costs and retention depends on the policy wording.

**Example 4: Risk-scoring a flagged payment**

A payment of $95,000 goes to a vendor whose historical payments average $18,000 with a standard deviation of $4,000.

$$z = \frac{95{,}000 - 18{,}000}{4{,}000} = 19.25$$

| Red flag | Weight $w_i$ | Fired $f_i$ | Contribution |
| --- | --- | --- | --- |
| Bank change within 7 days of payment | 30 | 1 | 30 |
| First payment to new account | 25 | 1 | 25 |
| Amount $z > 3$ | 20 | 1 | 20 |
| Vendor contact email domain changed | 15 | 1 | 15 |
| Beneficiary country differs from vendor country | 10 | 0 | 0 |

$$R = 30 + 25 + 20 + 15 + 0 = 90$$

If the review threshold is 60, this payment is held for out-of-band verification before release. The weights and threshold are illustrative.

### Evidence, Reporting, and Testimony

A defensible investigation report should include:

1. Scope, authority, and chain of custody for each evidence source.
2. A timeline in UTC with sources for each event.
3. Findings separated into facts, inferences, and unknowns.
4. The control analysis: what control existed, whether it operated, and why it failed.
5. Loss quantification with the basis for each component.
6. Trace results with documents obtained from banks or law enforcement.
7. Limitations, including log retention gaps and unverifiable assumptions.

Common pitfalls:

- Treating a passing DMARC result as proof of authenticity.
- Remediating (resetting passwords, deleting rules) before preserving evidence.
- Calling the vendor back on a number taken from the suspicious email.
- Assuming the first alert is the only affected payment.
- Overstating attribution from IP geolocation.
- Confusing "funds frozen" with "funds recovered."
- Neglecting the counterparty's mailbox, which may be the true point of compromise.

**Conclusion**

Business Email Compromise succeeds by exploiting trust in routine payment workflows rather than breaking technical defenses. Effective response combines rapid evidence preservation, a clear determination of whether the attack was impersonation or mailbox takeover, reconstruction of the payment decision, and fast engagement with banks and law enforcement while recovery is still possible. Effective prevention relies on independent verification of any change to payment details, layered identity controls, and analytics that surface anomalies in vendor-master and payment data.

**Related Topics**

- Vendor master data fraud and fictitious vendor schemes
- Account takeover and session-token theft investigation
- Payment rails and recall mechanics: wires, ACH, SWIFT, and real-time payments
- Money mule networks and layering typologies
- Deepfake and voice-clone fraud in payment authorization
- Cyber insurance and crime policy coverage disputes
- Email forensics and Microsoft 365 / Google Workspace log analysis
- Cryptocurrency tracing for cash-out stages of fraud