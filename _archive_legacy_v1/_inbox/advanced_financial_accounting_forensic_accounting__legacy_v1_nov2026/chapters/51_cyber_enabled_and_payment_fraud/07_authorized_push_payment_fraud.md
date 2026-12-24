## Authorized Push Payment Fraud


### Definition and Scope

**Authorized push payment (APP) fraud** occurs when a payer is deceived or manipulated into initiating a payment to an account controlled by a criminal. The payer personally instructs the transfer, so the payment is "authorized" in the legal sense of consent. It is still fraud, because that consent was induced by deception. UK regulators and practitioners use the spelling "authorised" and often say "APP scam" for the same phenomenon.

A **push payment** is a credit transfer in which the payer's bank sends funds to the payee's bank. Examples are Faster Payments, CHAPS, SEPA credit transfers (including SEPA Instant), US ACH credits, Fedwire, FedNow, RTP and Zelle. In a **pull payment** (card payment, direct debit) the payee or its provider initiates collection under a mandate, which gives the payer dispute rights.

| Dimension | Unauthorized push fraud (e.g., account takeover) | APP fraud | Card-not-present fraud | First-party misuse |
| --- | --- | --- | --- | --- |
| Who initiates | Criminal, using stolen credentials | Genuine customer, deceived | Criminal, using card data | Genuine customer |
| Customer consent | None | Given, but induced by deception | None | Given (later denied) |
| Traditional liability (pre-reform) | Payer's bank, under unauthorized-transaction rules | Largely the victim | Merchant or issuer, per scheme rules | Merchant |
| Typical control | Authentication, behavioral analytics | Payee verification, scam-specific friction, mule detection | 3-D Secure, scoring | Evidence, dispute representment |

**Key Points**

- "Authorized" means the payer gave the instruction. It does not mean the payer understood who they were paying or why.
- Authentication controls (passwords, biometrics, one-time codes) do not stop APP fraud, because the genuine customer passes every check.
- The payee account, usually a mule account, is as central to APP fraud as the victim's account.
- Liability regimes now differ sharply by jurisdiction (see the regulatory section).

### Why the Topic Matters for Accountants and Forensic Examiners

| Stakeholder | Exposure |
| --- | --- |
| **Banks and payment service providers (PSPs)** | Reimbursement liabilities, provisions for claims not yet reported, recoveries from counterparties, operational loss reporting, regulatory capital inputs, conduct risk. |
| **Corporates (treasury, accounts payable)** | Misdirected vendor payments, executive impersonation, payroll diversion, loss recognition, insurance recoveries, internal control over financial reporting (ICFR) deficiencies. |
| **Individuals and families** | Savings loss, estate disputes, elder financial exploitation. |
| **Forensic accountants** | Funds tracing, mule network reconstruction, loss quantification, litigation support, expert testimony, asset recovery. |
| **Auditors** | Assessing whether controls over vendor master data, payment release and bank-detail changes are adequate, and whether reimbursement provisions are complete. |

### Payment Rails and Why Push Payments Are Exposed

Three properties make push payments attractive to criminals:

1. **Speed.** Funds arrive within seconds and can be moved on before the victim realizes what happened.
2. **Finality.** There is no card-style chargeback right. Recovery depends on the cooperation of the receiving PSP and on funds still being in the account.
3. **Payee-identity gap.** Many rails route on account numbers or IBANs, and the payer's typed name is not verified. This gap is exploited by invoice redirection and impersonation.

| Rail | Settlement character | Recall or reversal | Payee name verification |
| --- | --- | --- | --- |
| UK Faster Payments | Near real-time | No scheme-level reversal for scams. Recall relies on firm-to-firm cooperation and funds remaining. | Confirmation of Payee (CoP) |
| UK CHAPS | Same-day, high value | Recall request by bank. Covered by the UK reimbursement regime. | CoP for supporting firms |
| SEPA Instant (euro area) | Under 10 seconds | Limited | Verification of Payee became mandatory for SEPA Instant from 9 October 2025 under the Instant Payments Regulation. |
| US ACH credit | Next-day or same-day batch | Return rights are narrow and generally tied to unauthorized or erroneous entries. | None at rail level |
| Fedwire / SWIFT wires | Real-time gross or same-day | Voluntary recall by the receiving bank. SWIFT gpi supports tracking via the UETR. | None at rail level |
| FedNow, RTP, Zelle | Instant | Effectively irrevocable once accepted | Varies by provider |
| UPI (India), PIX (Brazil) | Instant | Dispute or return mechanisms vary and are generally not automatic. | Name shown to payer in many flows [crassula](https://crassula.io/guides/licenses/psd3-psr/) |

The ISO 20022 credit transfer message (`pacs.008`) carries the debtor and creditor names, account identifiers, remittance information and a **Unique End-to-end Transaction Reference (UETR)**. Investigators use the UETR to follow a payment across intermediaries.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-label="APP fraud money flow (svg_diagram)">
<title>APP Fraud Money Flow (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">APP Fraud Money Flow (svg_diagram)</text>
<rect x="320" y="45" width="130" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="385" y="68" text-anchor="middle" font-size="13" fill="currentColor">Fraudster</text>
<text x="385" y="85" text-anchor="middle" font-size="11" fill="currentColor">call, SMS, platform</text>
<rect x="20" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="190" text-anchor="middle" font-size="13" fill="currentColor">Victim</text>
<text x="75" y="208" text-anchor="middle" font-size="11" fill="currentColor">authorizes</text>
<rect x="170" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="225" y="190" text-anchor="middle" font-size="13" fill="currentColor">Sending</text>
<text x="225" y="208" text-anchor="middle" font-size="13" fill="currentColor">PSP</text>
<rect x="320" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="375" y="190" text-anchor="middle" font-size="13" fill="currentColor">Payment</text>
<text x="375" y="208" text-anchor="middle" font-size="13" fill="currentColor">Rail</text>
<rect x="470" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="525" y="190" text-anchor="middle" font-size="13" fill="currentColor">Receiving PSP</text>
<text x="525" y="208" text-anchor="middle" font-size="11" fill="currentColor">mule account 1</text>
<rect x="620" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="675" y="190" text-anchor="middle" font-size="13" fill="currentColor">Onward PSP</text>
<text x="675" y="208" text-anchor="middle" font-size="11" fill="currentColor">mule account 2</text>
<rect x="770" y="160" width="110" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="825" y="190" text-anchor="middle" font-size="13" fill="currentColor">Cash-out</text>
<text x="825" y="208" text-anchor="middle" font-size="11" fill="currentColor">crypto, ATM, abroad</text>
<line x1="131" y1="195" x2="169" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#app-arrow)" />
<line x1="281" y1="195" x2="319" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#app-arrow)" />
<line x1="431" y1="195" x2="469" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#app-arrow)" />
<line x1="581" y1="195" x2="619" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#app-arrow)" />
<line x1="731" y1="195" x2="769" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#app-arrow)" />
<line x1="320" y1="75" x2="85" y2="158" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#app-arrow)" />
<text x="130" y="105" text-anchor="middle" font-size="11" fill="currentColor">social engineering</text>
<line x1="451" y1="75" x2="520" y2="158" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#app-arrow)" />
<text x="570" y="108" text-anchor="middle" font-size="11" fill="currentColor">controls mule accounts</text>
<path d="M225 232 V300 H75 V232" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#app-arrow)" />
<text x="150" y="322" text-anchor="middle" font-size="11" fill="currentColor">reimbursement (where regime applies)</text>
<path d="M525 232 V300 H225" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#app-arrow)" />
<text x="375" y="340" text-anchor="middle" font-size="11" fill="currentColor">receiving PSP share and recoveries</text>
</svg>

### Fraud Typologies

| Typology | Mechanism | Forensic and control indicators |
| --- | --- | --- |
| **Bank or police impersonation ("safe account")** | A caller, often with a spoofed number, claims the victim's account is compromised and instructs a transfer to a "safe" account. | Customer on a live call during the payment, high-value first-time payee, victim coached to give a false payment purpose. |
| **Investment and crypto scams (including "pig butchering")** | Long-running relationship-building leads to fake trading platforms or crypto purchases. Early small "withdrawals" build trust. | Escalating payments to crypto exchanges, repeated payments to new payees over weeks, funds sent via the victim's own exchange account. |
| **Romance scams** | A fabricated persona builds emotional dependence and requests money for emergencies. | Repeated transfers to individuals, often international, with changing stories. |
| **Purchase scams** | Fake listings on marketplaces or social platforms for goods that never arrive. | Smaller values, high volume, payee accounts newly opened, payment reference mentions an item. |
| **Invoice and mandate redirection (BEC)** | A criminal poses as a supplier, or compromises a mailbox, and "updates" bank details on a genuine invoice. | Change in beneficiary account for an existing vendor, request arrives by email only, payee name mismatch. |
| **CEO and executive impersonation** | Urgent instruction to a finance employee to pay a confidential acquisition or supplier. | Off-cycle payment, bypassed approval workflow, spoofed or lookalike domain. |
| **Deepfake-enabled impersonation** | Synthetic voice or video of an executive or relative authorizes a transfer. | Unusual instruction channel, urgency, and secrecy. |
| **Advance-fee and recovery scams** | Victim pays "fees" to release winnings or to recover earlier losses. | Targets previous victims, repeated small payments. |
| **Remote-access and tech-support scams** | Victim installs a remote tool and is guided through payments. | Remote-access software on device, unusual session behavior. |
| **Property, rental and conveyancing diversion** | Completion funds or deposits redirected through a spoofed solicitor or landlord email. | Last-minute change of account details, large single payment. |
| **Payroll diversion** | Fake employee request to change salary account. | HR or payroll change by email, salary to unfamiliar bank. |

**Social engineering levers:** authority (bank, police, tax agency), urgency (account under attack), fear, trust built over time, secrecy instructions ("do not tell the bank"), and coaching to bypass warnings. Intervention scripts therefore need to withstand a victim who has been told to lie.

#### Fraud Lifecycle

```mermaid
flowchart LR
    A["Targeting: data leaks, lead lists, social media, spoofed numbers"] --> B["Contact and manipulation: call, SMS, email, platform messages"]
    B --> C["Victim authorizes push payment"]
    C --> D["Mule account receives funds"]
    D --> E["Layering: rapid onward transfers across mule accounts"]
    E --> F["Cash-out: crypto exchange, ATM, cash, overseas account"]
    C --> G["Victim realizes and reports to bank"]
    G --> H["Claim assessment, recall request, reimbursement decision"]
    D --> H
```

The gap between step C and step G is measured in minutes to months, while onward movement of funds from the mule account typically occurs within minutes to hours. Recovery rates therefore depend heavily on how quickly the sending PSP triggers a recall.

### Money Mules and Receiving-Side Risk

A **money mule** is a person whose account is used to receive and move criminal proceeds.

| Mule type | Description |
| --- | --- |
| **Unwitting** | Deceived by a fake job offer ("payment processing agent"), a romance contact or a marketplace buyer. |
| **Witting** | Knows funds are suspicious but accepts a fee, often a student or a person in financial need. |
| **Complicit** | Operates accounts deliberately as part of an organized network. |
| **Synthetic or opened-for-purpose accounts** | Accounts opened with stolen or fabricated identities, or accounts bought from account holders. |

Receiving-side indicators include:

- a newly opened account quickly receiving payments from several unrelated payers (**fan-in**)
- inbound funds forwarded within minutes or hours (**pass-through**), with a balance that stays near zero
- sudden activation of a dormant account
- payments consistent with neither the declared occupation nor the expected account activity
- device, address, phone or identity attributes shared across accounts
- inbound payment references that mention unrelated goods or investments

#### Pass-Through Ratio

$$\text{Pass-through ratio} = \frac{\text{Outbound value in window}}{\text{Inbound value in window}}$$

A sustained ratio near 1 in a short window, combined with fan-in, is a standard mule indicator. It is a risk signal and not proof of wrongdoing, because legitimate pooled-payment businesses can show the same pattern.

**Example**

An account receives £5,000, £3,000 and £2,000 from three different payers within 24 hours, then sends £9,500 to a single payee.

$$\text{Pass-through ratio} = \frac{9{,}500}{10{,}000} = 0.95$$

**Output**

The account shows fan-in (three distinct payers), a ratio of 0.95 and a residual balance of £500. This should prompt receiving-side review and potential holds, consistent with the PSP's legal powers and its obligations on suspicious activity reporting.

```sql
-- Mule indicators: new accounts with high fan-in and high pass-through in 24 hours
-- (adapt syntax to your database platform)
WITH inbound AS (
    SELECT beneficiary_account            AS account_id,
           COUNT(DISTINCT debtor_account) AS distinct_payers,
           SUM(amount)                    AS in_value
    FROM payments
    WHERE value_ts >= CURRENT_TIMESTAMP - INTERVAL '24 hours'
    GROUP BY beneficiary_account
),
outbound AS (
    SELECT debtor_account AS account_id,
           SUM(amount)    AS out_value
    FROM payments
    WHERE value_ts >= CURRENT_TIMESTAMP - INTERVAL '24 hours'
    GROUP BY debtor_account
)
SELECT i.account_id,
       i.distinct_payers,
       i.in_value,
       COALESCE(o.out_value, 0)                          AS out_value,
       COALESCE(o.out_value, 0) * 1.0 / i.in_value       AS pass_through_ratio,
       a.opened_date
FROM inbound i
LEFT JOIN outbound o ON o.account_id = i.account_id
JOIN accounts a      ON a.account_id = i.account_id
WHERE i.distinct_payers >= 3
  AND i.in_value >= 5000
  AND COALESCE(o.out_value, 0) * 1.0 / i.in_value >= 0.9
  AND a.opened_date >= CURRENT_DATE - INTERVAL '90 days'
ORDER BY i.in_value DESC;
```

```python
import networkx as nx

edges = [
    ("V1", "M1", 5000), ("V2", "M1", 3000), ("V3", "M1", 2000),
    ("M1", "M2", 9500), ("M2", "M3", 4700), ("M2", "M4", 4700),
]

G = nx.DiGraph()
for src, dst, amt in edges:
    G.add_edge(src, dst, amount=amt)

for n in G.nodes:
    in_val = sum(d["amount"] for _, _, d in G.in_edges(n, data=True))
    out_val = sum(d["amount"] for _, _, d in G.out_edges(n, data=True))
    if in_val == 0:
        continue                      # skip pure originators (victims)
    pt = out_val / in_val
    flag = in_val >= 5000 and pt >= 0.9
    print(f"{n} in={in_val} out={out_val} in_deg={G.in_degree(n)} pass_through={pt:.2f} flag={flag}")
```

**Output**

```text
M1 in=10000 out=9500 in_deg=3 pass_through=0.95 flag=True
M2 in=9500 out=9400 in_deg=1 pass_through=0.99 flag=True
M3 in=4700 out=0 in_deg=1 pass_through=0.00 flag=False
M4 in=4700 out=0 in_deg=1 pass_through=0.00 flag=False
```

M1 is the first-layer mule (fan-in plus pass-through), M2 is a second-layer relay, and M3 and M4 are terminal accounts where the funds exit or remain.

### Detection and Prevention

#### Layered Controls

| Layer | Controls |
| --- | --- |
| **Payee verification** | Confirmation of Payee (UK) and Verification of Payee (euro area) return match, close match, no match or unavailable. A no-match result should trigger strong warnings or blocking. These checks catch misdirected payments and some invoice fraud, but they do not stop a victim who is paying a genuinely named mule account. |
| **Sending-side risk scoring** | New payee, payment size versus history, payee account age (where shared), time of day, payment purpose, first-time use of the payment channel. |
| **Session and device signals** | Remote-access tools, active phone call during payment, screen-sharing, device change, behavioral biometrics (hesitation, unusual navigation, copy-paste of account details). |
| **Friction ladder** | Dynamic warning tailored to the scam type, confirmation questions, cooling-off delay, call-back to the customer, hold for investigation, decline. |
| **Receiving-side monitoring** | Inbound payment scoring, mule account detection, onboarding controls, rapid-freeze procedures, consortium alerts. |
| **Network and consortium intelligence** | Industry-shared mule account data (in the UK, for example, the Pay.UK Mule Insights Tactical Solution), shared payee reputation, confirmed-fraud feeds. |
| **Customer education and vulnerable-customer support** | Targeted education, trusted-contact options, specialist support lines. |
| **Outside the PSP** | Telecom call blocking, number-spoofing controls, platform advertising verification, takedown of scam sites. These sit outside the payment leg, and some regulators have no power to compel them. |

Industry experience suggests generic warnings are less effective than warnings that match the specific scam in progress. [Inference: effectiveness varies by customer segment and scam type, and published evidence is mixed.]

Some jurisdictions have given PSPs the legal ability to delay outbound payments they suspect to be fraudulent. [Unverified: in the UK, recent amendments to the payment services regulations allow a limited extension of the execution time for suspected APP fraud. Confirm the current effective date and maximum delay.]

#### Intervention Economics

Let $p$ be the estimated probability that a flagged payment is a scam, $L$ the expected loss the PSP bears if the payment is released and turns out to be a scam, $e$ the probability that an intervention prevents the scam, and $c$ the average cost of an intervention (operational handling plus customer friction and lost payments). Intervening is worthwhile when the expected loss avoided exceeds its cost:

$$p \cdot e \cdot L > c \quad\Longrightarrow\quad p^{*} = \frac{c}{e \cdot L}$$

**Example**

The average reimbursable scam payment is £8,000, and the sending PSP bears 50% of it, so $L = 4{,}000$. A call-back intervention prevents 35% of scams it addresses ($e = 0.35$) and costs £12 per case ($c = 12$).

$$p^{*} = \frac{12}{0.35 \times 4{,}000} = 0.00857$$

**Output**

Intervene when the scam probability exceeds about 0.86%. If the PSP bore the full £8,000 (for example, because the receiving firm is outside the sharing arrangement), $p^{*}$ falls to about 0.43%. Cost-sharing rules therefore change the optimal intervention threshold, which is one reason reimbursement regimes alter firm behavior.

#### Performance Metrics

$$\text{Reimbursement rate (by value)} = \frac{\text{Value reimbursed}}{\text{Total APP scam value reported}} \times 100\%$$



$$\text{Scam rate} = \frac{\text{APP scam value}}{\text{Value of payments sent}} \times 10{,}000 \ \text{(basis points)}$$

Receiving-side comparisons commonly normalize by value received. Other metrics are intervention rate, intervention success rate, false-positive rate, time-to-freeze, funds recovered as a share of losses, and the proportion of claims rejected on exception grounds.

### Regulatory and Legal Landscape

#### Historical Baseline: Customer Bears the Loss

For years, the legal position in the UK and most other jurisdictions was that a payment authorized by the customer was the customer's responsibility. The bank's **Quincecare duty** (a duty to refrain from executing an order if put on inquiry that it is an attempt to misappropriate funds) was held not to apply where the customer personally gives a valid instruction while being defrauded: *Philipp v Barclays Bank UK plc* [2023] UKSC 25. Victim recovery therefore depended on voluntary industry schemes, such as the UK **Contingent Reimbursement Model Code** (2019 to 2024), or on regulation.

#### United Kingdom: Mandatory Reimbursement

The UK reimbursement requirement makes the sending and receiving PSPs share liability equally for reimbursing eligible victims of authorised push payment scams, up to £85,000 per claim, with payment generally due within five business days. It rests on a statutory duty in section 72 of the Financial Services and Markets Act 2023, and it took effect on 7 October 2024. The Bank of England set a parallel requirement for CHAPS. [bratby](https://bratby.law/app-fraud-reimbursement-evaluation/)[bratby](https://bratby.law/app-fraud-reimbursement-evaluation/)

Key features:

| Feature | Summary |
| --- | --- |
| **Cap** | The maximum per claim was revised from £415,000 to £85,000, aligning it with existing protections such as the Financial Services Compensation Scheme. That deposit limit has since been raised to £120,000. |
| **Excess** | Firms may apply an excess of up to £100. The excess does not apply to vulnerable customers. |
| **Cost split** | The cost is split 50:50 between the sending and receiving PSP. |
| **Scope** | International transfers, BACS credit, SWIFT, card-not-present and on-us payments are outside the mandatory regime. |
| **Eligible claimants** | Individuals, microenterprises and eligible charities. |
| **Exceptions** | First-party fraud (the claimant is complicit), civil disputes (a dispute about goods or services, which is not an APP scam), and gross negligence under the Consumer Standard of Caution. Vulnerable customers are generally protected from the caution exception. |
| **Timing** | Reimbursement generally within five business days, with a "stop the clock" mechanism for gathering information. Claims must be raised within a defined period after the last payment (13 months). [Unverified: confirm current time limits in the PSR policy statements.] [APP fraud reimbursement requirement: were industry's concerns justified? +4](https://www.grantthornton.co.uk/insights/app-fraud-reimbursement-requirement-were-industrys-concerns-justified/) |

```mermaid
flowchart TD
    A["Claim received from consumer"] --> B{"In scope? Faster Payments or CHAPS, eligible consumer, relevant accounts"}
    B -->|"No"| C["Outside regime: ordinary complaint process"]
    B -->|"Yes"| D{"Civil dispute or first-party fraud?"}
    D -->|"Yes"| E["Not reimbursable under the requirement"]
    D -->|"No"| F{"Gross negligence under Consumer Standard of Caution?"}
    F -->|"Yes and customer not vulnerable"| G["Reimbursement may be refused"]
    F -->|"No, or customer vulnerable"| H["Sending PSP reimburses within five business days, less optional excess"]
    H --> I["Receiving PSP reimburses 50 percent to sending PSP"]
    I --> J["Recovery efforts and sharing of any recovered funds"]
```

Current data points and evaluation findings:

- The PSR commissioned an independent evaluation, published in July 2026. [grantthornton](https://www.grantthornton.co.uk/insights/app-fraud-reimbursement-requirement-were-industrys-concerns-justified/)
- The PSR reports that reimbursement climbed from 61% in 2024 to 88% in the first 18 months of the scheme, while reported APP losses remained high at £576.4 million. Loss series differ by source and reporting population, so compare like with like. [which](https://www.which.co.uk/news/article/are-new-fraud-refund-rules-working-aazXh3x5rNAZ)
- The independent evaluation attributes a large part of an estimated £73 million a year fall in in-scope Faster Payments scam losses in the first year to the policy. It also notes that outcomes still vary between firms and that some fraud appears to have moved to channels the requirement does not reach. [bratby](https://bratby.law/app-fraud-reimbursement-evaluation/)
- The PSR will consult on changes in December 2026. [bratby](https://bratby.law/app-fraud-reimbursement-evaluation/)
- The requirement reaches only the payment leg of the fraud chain, and the PSR has called on technology, telecom and social media firms to help but has no power to compel them. [grantthornton](https://www.grantthornton.co.uk/insights/app-fraud-reimbursement-requirement-were-industrys-concerns-justified/)
- [Unverified: the PSR's functions are expected to be consolidated into the Financial Conduct Authority. Confirm the current institutional arrangements.]

#### European Union: PSD3 and the Payment Services Regulation

The EU framework is moving from refunds for unauthorized transactions only toward partial protection for authorized-but-induced payments. Legislators reached a provisional political agreement on PSD3 and the Payment Services Regulation in late November 2025. Reported elements include: [pwc](https://www.pwc.com/cz/cs/blog/rizeni-rizik/psd-3-the-psr-payments-reform.html)

- Mandatory matching of the payee's name against the IBAN before a transfer is executed. [digiteal](https://www.digiteal.eu/?p=26957)
- Refunds where a fraudster impersonates the customer's bank, provided the consumer reports to the police and notifies the PSP without undue delay, unless the PSP can show the customer acted with gross negligence. PSP liability can also arise where failures in the name-verification service contribute to the loss. [pwc](https://www.pwc.com/cz/cs/blog/rizeni-rizik/psd-3-the-psr-payments-reform.html)
- Anti-fraud obligations for telecom companies and large online platforms, including a requirement that large platforms show financial-services advertising only from authorized or registered providers. [lovguiden](https://www.lovguiden.dk/en/det-offentlige/eur-lex-kommissionsforslag/2026-11-03-eu-payment-services-regulation-banks-must-prevent-fraud-and-pay-compensation)
- Shorter refund deadlines for unauthorized transactions and a 15-business-day investigation window where fraud is suspected. [Unverified: confirm in the final published text.]

The Council's first-reading position was reported in November 2026. Final adoption, publication and application dates should be verified before relying on them. Unlike the UK, the reported EU model does not mandate a 50:50 split and is narrower in coverage (impersonation of the PSP). [lovguiden](https://www.lovguiden.dk/en/det-offentlige/eur-lex-kommissionsforslag/2026-11-03-eu-payment-services-regulation-banks-must-prevent-fraud-and-pay-compensation)

#### Australia and Singapore: Prevention-Led Frameworks

- **Australia:** The Scams Prevention Framework Act 2025 introduced a principles-based framework. On 28 May 2026 the government formally designated parts of the banking, telecommunications and digital platform sectors as regulated. Most obligations commence on 31 March 2027. The framework has six principles (governance, prevention, detection, disruption, response, reporting), and its emphasis is prevention rather than compensation. It does not impose mandatory reimbursement. [- within Wealth Management, Employment and HR and Technology topic(s) +3](https://www.mondaq.com/australia/financial-services/1799874/stage-1-of-the-scams-prevention-framework)
- **Singapore:** The Shared Responsibility Framework took effect in December 2024, covers a defined phishing scam type with a Singapore nexus, and does not mandate repayment or set a compensation cap. [mondaq](https://www.mondaq.com/australia/consumer-law/1633218/the-new-scams-prevention-framework-insights-from-abroad)

#### United States

- **Regulation E** (consumer electronic fund transfers) protects against *unauthorized* transfers. Transfers a consumer initiates after being deceived are generally outside the "unauthorized" definition, so there is no federal reimbursement right comparable to the UK regime. [Unverified: legislative proposals and state-level initiatives have been discussed. Confirm the current status.]
- **Wire transfers** are governed mainly by UCC Article 4A. A payment order is "authorized" if the customer or its agent issued it, or if a commercially reasonable security procedure was used and followed. Section 4A-207 addresses beneficiary misdescription where the name and account number do not match. Litigation over business email compromise often turns on the security procedure and on the receiving bank's knowledge.
- **ACH**: [Unverified: NACHA rules phased in during 2026 require fraud-monitoring processes for originators, originating banks and receiving banks. Confirm applicability and dates.]
- **FinCEN** and the FBI's Internet Crime Complaint Center (IC3) run a Financial Fraud Kill Chain process for rapid recall of international wires after BEC.
- Criminal statutes commonly applied include wire fraud (18 U.S.C. §1343), bank fraud (§1344) and money laundering (§§1956, 1957).

#### Reporting and Supervisory Data

UK firms report APP fraud and reimbursement data to the regulator under a prescribed reporting standard, and the PSR publishes firm-level performance data, including receiving-firm comparisons. PSPs must also consider suspicious activity reporting obligations (in the UK, reports to the National Crime Agency under the Proceeds of Crime Act 2002).

**Key Points**

- The UK is the clearest example of mandatory, cost-shared reimbursement for authorized payments. Reported coverage of other regimes is narrower or prevention-led.
- Every regime defines scope narrowly. Cards, international payments, civil disputes and first-party fraud are typically excluded.
- Liability allocation changes firms' economic incentives and therefore their controls.
- Regulatory details are changing in 2026 and 2027. Confirm the current text before relying on any threshold or deadline.

### Accounting and Financial Reporting Treatment

#### Sending and Receiving PSPs

**Recognition.** An obligation to reimburse arises when a claim is assessed as meeting the criteria. Claims received but not yet assessed, and claims not yet reported, require an estimate:

- Under **IAS 37**, a provision is recognized when an outflow is probable (more likely than not) and reliably estimable.
- Under **US GAAP ASC 450-20**, a loss is accrued when probable and reasonably estimable.
- A reimbursement receivable from the counterparty PSP (the 50% share) is recognized only when realization is sufficiently assured. IAS 37 requires "virtually certain" for reimbursements of provisions. ASC 450 permits recognition of loss recoveries when probable, capped at the loss recognized.

**Classification.** APP reimbursements are typically presented as operational losses (external fraud) within operating expenses or credit losses, depending on the institution's policy. They are not contra-revenue. [Inference: classification varies by institution, and entities should document and apply the policy consistently.] Operational loss data feed Basel operational risk frameworks. [Unverified: how loss history enters capital calculations depends on jurisdiction and approach.]

**Estimation challenge.** Because claims can be raised long after the payment (up to 13 months in the UK regime), the unreported tail is longer than for card chargebacks. Loss-development methods that use historical reporting patterns are appropriate.

**Example**

A sending PSP has 400 claims received but not yet assessed at period end. The average claim is £3,500, 85% are expected to be assessed as reimbursable, a £100 excess is applied to each reimbursable claim, and 50% of the reimbursable amount is recoverable from receiving PSPs.

| Step | Calculation | Amount |
| --- | --- | --- |
| Gross claimed | 400 × £3,500 | £1,400,000 |
| Expected reimbursable (85%) | £1,400,000 × 0.85 | £1,190,000 |
| Less excess | 400 × 0.85 × £100 | (£34,000) |
| Expected gross reimbursement |  | £1,156,000 |
| Expected receiving-PSP share (50%) | £1,156,000 × 0.5 | £578,000 |
| **Net exposure before other recoveries** | £1,156,000 − £578,000 | **£578,000** |

**Output**

Provision for gross reimbursement of £1,156,000, with a separate receivable of £578,000 recognized only if the recognition threshold for the counterparty recovery is met. If collectability is uncertain, the net charge is higher. Additional estimates for unreported claims are layered on top, using the entity's historical reporting lag.

#### Single-Claim Worked Example

A customer loses £12,000 to a safe-account scam. The sending PSP applies a £100 excess, pays £11,900, and recovers £2,000 from the mule account. Reimbursement is split 50:50 with the receiving PSP, and the recovery is shared equally.

| Party | Calculation | Net cost |
| --- | --- | --- |
| Customer | Excess | £100 |
| Sending PSP | £11,900 − £5,950 (receiving share) − £1,000 (recovery share) | £4,950 |
| Receiving PSP | £5,950 − £1,000 (recovery share) | £4,950 |

Check: £100 + £4,950 + £4,950 = £10,000 = £12,000 loss − £2,000 recovered.

Sending PSP journal entries (illustrative):

1. On assessing the claim as reimbursable:
   - Dr APP fraud loss 11,900
   - Cr Customer account 11,900
2. On recognizing the receiving PSP's share (when the recovery threshold is met):
   - Dr Receivable from receiving PSP 5,950
   - Cr APP fraud loss 5,950
3. On receiving the sending PSP's share of recovered funds:
   - Dr Cash 1,000
   - Cr APP fraud loss 1,000

The receiving PSP records the mirror-image charge and derecognizes the frozen mule-account balance when funds are repatriated. Share-of-recovery mechanics follow the applicable scheme rules, so confirm them before applying this example.

#### Corporate Victims

A fraudulent payment to a criminal does not discharge the real liability to the genuine supplier or employee. The vendor payable remains owing.

**Example**

A company pays a £250,000 invoice to a bank account supplied in a spoofed email. The original payment entry is Dr Accounts payable 250,000, Cr Cash 250,000. On discovery:

- Dr Fraud loss 250,000
- Cr Accounts payable 250,000 (reinstates the liability to the genuine vendor)

If an insurance recovery is later assessed as probable, the entity recognizes Dr Insurance receivable, Cr Fraud loss, but only up to the loss recognized. Under IAS 37 the standard for recognizing a reimbursement is "virtually certain". Recoveries from a bank, an exchange or a court are contingent assets until realization is virtually certain (IAS 37) or realized or realizable (ASC 450-30). [Inference: the specific thresholds depend on the nature of the recovery and applicable guidance.]

**Output**

The company's P&L bears £250,000 of loss, and the balance sheet still shows the £250,000 payable. A reviewer should confirm that the payable was reinstated and that the loss was not recorded against the vendor expense account, which would understate gross payables and distort gross margin.

Other considerations for corporates:

- **ICFR and SOX 404:** Payment authorization, vendor master data changes and bank-detail verification are common deficiency areas. For public companies, a large BEC loss may indicate a significant deficiency or material weakness.
- **Disclosure:** Material losses, subsequent events and legal contingencies may require disclosure.
- **Subsequent events:** A fraud discovered after period end may be an adjusting event if it provides evidence of conditions existing at the balance sheet date.

**Key Points**

- Reimbursement obligations are estimation-driven. A long reporting tail demands loss-development techniques and retrospective review of prior estimates.
- Recoveries from counterparty PSPs and mule accounts follow separate recognition thresholds from the underlying loss.
- For corporates, the vendor payable survives the fraud, so the correct entry reinstates the liability.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Scope: victim recovery, scheme analysis, dispute resolution, or control review"] --> B["Preserve evidence: payment messages, call logs, emails, device images, chain of custody"]
    B --> C["Acquire data: bank statements, ISO 20022 messages, CoP results, session logs, payee data"]
    C --> D["Reconstruct timeline: contact, instruction, payment, onward movement"]
    D --> E["Trace funds: mule accounts, exchanges, cash withdrawals, intermediaries"]
    E --> F["Link analysis: accounts, devices, phones, addresses, identities"]
    F --> G["Quantify: gross loss, recoveries, fees, interest, consequential loss"]
    G --> H["Recovery actions: recall, freeze, civil claim, restitution, law enforcement referral"]
    H --> I["Report and testimony"]
```

#### Data Sources

- Victim's bank statements and payment instruction records
- ISO 20022 messages (`pacs.008`), including debtor and creditor names, remittance information and UETR
- Payee verification results and the warnings displayed to the customer
- Call recordings, SMS, email headers and messaging app content
- Device and session logs, including remote-access tool indicators
- Receiving PSP account opening files (KYC records), transaction histories and suspicious activity assessments
- Cryptocurrency exchange records and blockchain analytics
- Telecom records (subject to legal process)
- For corporates: ERP vendor master change logs, approval workflows, mailbox rules, and email gateway logs

#### Funds Tracing

When criminal funds mingle with other money in a mule account, tracing method affects how much a given victim can claim. Common allocation conventions include:

- **First-in, first-out (FIFO):** withdrawals consume the earliest deposits first.
- **Pro-rata (rateable):** each withdrawal reduces every source in proportion to its share of the balance at that moment.
- **Lowest intermediate balance rule (LIBR):** a claimant's traceable interest cannot exceed the lowest balance between the deposit and the date of claim.

Which method a court applies depends on jurisdiction and the nature of the claim, so counsel should advise.

**Example**

A mule account starts with £1,000 of the mule's own funds. Victim A pays in £10,000, then £6,000 is withdrawn, then Victim B pays in £4,000, then £8,000 is withdrawn. The closing balance is £1,000.

| Step | Event | Balance |
| --- | --- | --- |
| 0 | Opening (mule's own funds) | £1,000 |
| 1 | Victim A deposit | £11,000 |
| 2 | Withdrawal £6,000 | £5,000 |
| 3 | Victim B deposit | £9,000 |
| 4 | Withdrawal £8,000 | £1,000 |

**Output**

| Method | Mule's funds | Victim A | Victim B |
| --- | --- | --- | --- |
| FIFO | £0 | £0 | £1,000 |
| Pro-rata (dynamic, per transaction) | £50.51 | £505.05 | £444.44 |

Under the dynamic pro-rata method, after step 2 the balance of £5,000 consists of £454.55 mule funds and £4,545.45 from Victim A. After step 3 the balance of £9,000 adds £4,000 from Victim B. The final £8,000 withdrawal removes 8/9 of each component, leaving one-ninth of each: £50.51, £505.05 and £444.44. Under LIBR, the lowest balance after Victim A's deposit is £1,000, which caps the traceable amount at £1,000 in aggregate. Because victims A and B compete for that single residual, the allocation among them follows the court's chosen rule, and pooling and priority questions are for legal advice.

#### Loss Quantification

Gross loss includes the transferred amount, any fees and, in litigation, interest and consequential losses. Net loss deducts reimbursements, recoveries and insurance receipts. Present the assumptions behind any recovery estimate and distinguish amounts frozen from amounts actually returned.

#### Investigative Pitfalls

- **Victim interviews:** victims are often ashamed and may have been coached to mislead their bank. Interview with care, and record what warnings were seen and why they were overridden.
- **Evidence loss:** call logs, messaging content and session data have short retention periods. Preserve early.
- **Attribution risk:** a mule may be a victim themselves. Distinguish witting from unwitting roles before making allegations.
- **Cross-border limits:** onward transfers to overseas accounts or exchanges often require mutual legal assistance or voluntary cooperation.

### Internal Controls and Governance

#### For Payment Service Providers

| Control objective | Examples |
| --- | --- |
| Prevent scam payments | Scam-specific scoring, tailored warnings, friction ladder, payee verification, delay powers where legally available. |
| Disrupt mule accounts | Onboarding checks, inbound monitoring, rapid freeze, consortium data, offboarding of confirmed mules. |
| Handle claims accurately | Documented assessment criteria, consistency testing across assessors, vulnerable-customer procedures, quality assurance on exception decisions. |
| Reconcile inter-PSP settlements | Independent reconciliation of sending and receiving shares, aging of receivables, dispute resolution with counterparties. |
| Estimate liabilities | Documented provisioning methodology, back-testing against actual claims, management review. |
| Report to regulators | Data lineage and sign-off for regulatory returns. |

#### For Corporates

| Control | Purpose |
| --- | --- |
| Call-back verification of bank-detail changes using independently sourced contact details | Defeats mailbox compromise and spoofed domains. |
| Dual authorization and segregation of duties for payment release | Prevents a single employee from acting on a spoofed instruction. |
| Vendor master data change controls with independent review | Prevents unauthorized redirection. |
| Payee name verification at payment release | Detects name and account mismatches. |
| Payment holds and extra review for first payments to new beneficiaries or changed accounts | Creates time to detect fraud. |
| Email security (domain authentication, external-sender banners, mailbox rule monitoring) | Reduces impersonation and compromise. |
| Fraud-response playbook with bank hotline and recall procedures | Speeds recall, which is time-critical. |
| Staff training that includes deepfake and urgency scenarios | Addresses social engineering. |

Recall speed matters. Immediate notification to the sending bank, and where applicable to law enforcement recall processes, improves the chance that funds are still in the beneficiary account.

### Case Patterns

- **Facebook and Google invoice fraud (2013 to 2015):** A fraudster impersonated a hardware supplier and issued fake invoices to two large US technology companies, collecting over $100 million in total. Most funds were later recovered. The case shows how legitimate-looking invoices and vendor impersonation defeat payment controls that check only authorization.
- **Ubiquiti Networks (2015):** The company disclosed a business email compromise that diverted approximately $46.7 million to overseas accounts, with partial recovery. It illustrates both the loss recognition issue and the role of recovery.
- **SEC Report of Investigation (October 2018):** The US Securities and Exchange Commission examined nine public companies that lost money to business email compromise, with individual losses from about $1 million to $30 million. It concluded that internal accounting controls should account for these threats, and it made clear that issuers' control obligations extend to payment authorization procedures. No enforcement action was taken in that report.
- **Arup (2024):** A Hong Kong employee of the engineering firm was reported to have been deceived by a video conference featuring synthetic versions of senior executives, resulting in about HK$200 million (roughly US$25 million) transferred in multiple payments to several accounts. It illustrates deepfake-enabled impersonation and the importance of out-of-band verification.
- **Philipp v Barclays (UK Supreme Court, 2023):** Established that the Quincecare duty did not extend to an APP victim's own valid instruction. It is the legal backdrop to the shift toward statutory reimbursement.
- **UK mandatory reimbursement (2024 to 2026):** Evidence from the first evaluation shows lower in-scope losses, higher reimbursement rates and possible displacement to channels outside the regime, as described in the UK section.
- **IC3 annual reports:** The FBI IC3 reports continue to show investment fraud and BEC among the highest-loss complaint categories. [Unverified: confirm current-year figures against the latest annual report.]

### Common Pitfalls

- Treating APP fraud as an authentication problem. The victim passes authentication, so controls must target intent and context.
- Assuming payee name verification stops impersonation scams. It catches mismatches, not genuinely named mule accounts.
- Measuring only the sending side. Receiving-side mule detection is where much of the recovery and liability sit under cost-sharing regimes.
- Ignoring the long claim window when estimating liabilities.
- Recognizing counterparty or insurance recoveries too early.
- Applying a jurisdiction's liability rules to a payment outside its scope. Rails, payment types and claimant types are carved out differently across regimes.
- Failing to reinstate the vendor payable in a corporate BEC loss.
- Mistaking a civil dispute (goods not as described) for an APP scam, or the reverse.
- Over-reliance on generic warnings and on customer self-reporting of the payment purpose.

### Conclusion

APP fraud exploits the one thing authentication cannot verify: the intent and understanding of the genuine customer. Fast, final push payments give criminals a short window, and mule accounts give them somewhere to land and launder the proceeds. Regulatory responses are diverging. The UK mandates cost-shared reimbursement, the EU is moving toward partial protection tied to impersonation and payee verification, and Australia and Singapore emphasize prevention and shared responsibility. For accountants, the topic combines liability estimation (provisions, receivables from counterparty PSPs, long reporting tails), loss recognition and recovery accounting, and control evaluation. For forensic examiners, it requires payment-message analysis, mule-network and funds tracing, loss quantification and an understanding of the legal basis for recovery. A competent practitioner can distinguish APP fraud from unauthorized and first-party fraud, map the payment and recovery path, estimate and account for the resulting liabilities, test the preventive controls on both the sending and receiving side, and reconstruct the flow of funds for recovery or litigation.

**Related Topics**

- Business email compromise and vendor impersonation controls
- Money mule networks and receiving-side monitoring
- Confirmation of Payee and Verification of Payee design
- Instant payments risk management (Faster Payments, SEPA Instant, FedNow, RTP, UPI, PIX)
- Social engineering, deepfakes and synthetic media fraud
- Investment fraud, romance fraud and "pig butchering" schemes
- Cryptocurrency tracing and blockchain analytics
- ISO 20022 data for investigations
- Funds tracing doctrines and asset recovery
- IAS 37 and ASC 450 provisions, contingent assets and insurance recoveries
- Operational risk loss data and Basel external-fraud event types
- Suspicious activity reporting and anti-money laundering obligations
- Scam victim vulnerability assessment and trauma-informed interviewing
- Platform and telecom accountability for scam prevention