## Account Takeover and SIM Swap Fraud


### Definitions and Scope

**Account takeover (ATO)** is the unauthorized acquisition of control over an existing, legitimate account. Targets include bank and brokerage accounts, payment apps, email, payroll and benefits portals, cryptocurrency exchanges, e-commerce and loyalty accounts, mobile carrier accounts, and business software accounts. The attacker then uses the account's legitimate standing to move money, change payee or contact details, extract data, or launch further fraud.

**SIM swap fraud** is a specific ATO enabler. The attacker persuades or bypasses a mobile carrier so that the victim's phone number is moved to a SIM or eSIM profile the attacker controls. Calls and text messages, including SMS one-time passcodes (OTPs) and account-recovery codes, then go to the attacker. A **port-out** variant moves the number to a different carrier under the attacker's control.

Distinctions that matter for investigations:

| Concept | Key difference |
| --- | --- |
| ATO versus new-account fraud | ATO exploits an existing account's history and trust. New-account fraud opens an account with a stolen or synthetic identity |
| ATO versus authorized push payment fraud | In ATO the attacker initiates the transaction. In authorized push payment fraud the victim initiates it under deception |
| SIM swap versus SS7 or signaling interception | SIM swap hijacks the subscriber identity at the carrier's account layer. Signaling attacks intercept messages at the network layer without moving the number |
| SIM swap versus malware on the phone | A swapped SIM leaves the victim's handset intact but without service. Malware compromises the device itself |

**Key Points**

- ATO is often the mechanism behind other fraud categories, so complaint statistics under-count it.
- SMS OTPs and SMS-based account recovery are the weak link that SIM swapping exploits. Removing the phone number from the authentication and recovery chain removes the attack's value.
- The central forensic question is who initiated each transaction, and by what means authentication was passed. That answer drives liability.
- Carrier, financial institution, email provider, and device evidence must be correlated on a single UTC timeline.
- Time between a SIM change and the first fraudulent transaction is often measured in minutes. Rapid preservation and holds matter.
- Legal and regulatory positions are jurisdiction-dependent and should be confirmed with counsel.

### Threat Landscape

The FBI's 2025 Internet Crime Report called out account takeover as a distinct growing threat for the first time, with about 4,700 complaints and $359.7 million in reported losses. The same coverage describes ATO as criminals gaining unauthorized access to existing bank, brokerage, email, or other accounts, typically through stolen credentials, SIM swapping, or social engineering of customer service representatives, and notes that it can drain accounts without the victim sending money. IC3 also flagged that some ATO cases involved more than 50 simultaneous ACH transactions across multiple banks. [fbi internet crime report 2025 +2](https://spycloud.com/blog/fbi-internet-crime-report-2025/)

In a public service announcement dated November 25, 2025, the FBI reported more than $262 million stolen through account takeover fraud that year. That alert cited more than 5,100 complaints since January 2025, in schemes where attackers impersonated financial institution support. The $262 million alert figure and the $359.7 million annual report figure cover different periods and complaint sets, so cite each with its source and date. [expertinsights](https://expertinsights.com/news/262-million-lost-to-account-takeover-fraud-in-2025)[attackcost](https://attackcost.com/en/glossary/account-takeover)

**SIM swap specifically.** IC3 recorded 971 SIM swap complaints and about $17.4 million in U.S. losses in 2025. Victims aged 60 and over filed 222 of those complaints and reported $6.7 million in losses, the highest of any age group. SIM swap complaints with a cryptocurrency connection totaled 121 complaints and $4.4 million. SIM swapping accounted for about 10% of the cyber-threat complaints IC3 categorized in 2025. Commentators note that SIM swap figures likely understate the problem because victims tend to report the downstream fraud rather than the number takeover. The direct SIM swap loss total is small next to ATO overall. The number is best read as a measure of one enabling technique, not the full harm it causes. [sim swap scam statistics 2025 +3](https://deepstrike.io/blog/sim-swap-scam-statistics-2025)

### Attack Vector Taxonomy

| Vector | Mechanism | Typical forensic indicators |
| --- | --- | --- |
| Credential stuffing | Automated login attempts using username and password pairs from prior breaches | Many failed logins across many usernames, distributed IPs, low per-account success rate |
| Password spraying | A few common passwords tried across many accounts | Many accounts, few attempts each, steady cadence |
| Phishing and adversary-in-the-middle | Victim enters credentials and codes on an attacker-controlled page | Successful login after a victim click, new device, hosting-provider IP |
| Infostealer malware | Credentials and session cookies exfiltrated from the victim's device | Session replay with no password login, device fingerprint mismatch |
| Customer-service social engineering | Attacker passes weak identity checks at a call center or chat | Call-center contact before credential or contact-detail change |
| SIM swap and port-out | Phone number moved to attacker SIM to receive SMS OTPs | Carrier SIM-change event preceding OTP deliveries and logins |
| Email account compromise | Takeover of the recovery email to reset other accounts | Password reset emails, new inbox rules, forwarding |
| OTP interception or relay | Victim persuaded to read out a code, or a bot prompts for it | Valid OTP entered from the legitimate flow, call or chat preceding |
| Fatigue and push abuse | Repeated authentication prompts until approval | Burst of prompts followed by approval |
| Institution-support impersonation | Caller or message poses as bank support and walks the victim through credential or code disclosure | Customer reports a "security" call, credentials reset soon after |
| Insider or collusive access | Carrier or institution employee performs the swap or reset | Employee user ID on the change event, access outside role |
| Mobile overlay and accessibility abuse malware | Malicious apps capture credentials or approve prompts | Device compromise artifacts, unusual accessibility permissions |

### SIM Swap Mechanics

**Carrier processes the attacker targets.**

- SIM change (new physical SIM) and eSIM profile transfer or reissue.
- Port-out to another carrier, usually requiring an account number and a transfer PIN.
- Call forwarding and message forwarding settings.
- Account changes in the carrier app or portal after the attacker has partial access.

**Typical sequence.**

1. The attacker gathers personal data about the victim (name, address, date of birth, partial SSN or national ID numbers, account details) from breaches, data brokers, and social media.
2. The attacker contacts the carrier by phone, chat, or in a retail store, using the collected data or a forged ID, or uses an insider.
3. The carrier moves the number. The victim's phone loses service, and "no service" or "SOS only" may be the first sign.
4. The attacker starts password resets and recovery flows on email, banking, and exchange accounts. The carrier delivers the SMS codes to the attacker.
5. Accounts are accessed. New payees or withdrawal addresses are added. Funds are moved, often to cryptocurrency or through mule accounts.
6. The victim notices the outage, contacts the carrier, and then discovers the losses.

```mermaid
flowchart TD
    A["Reconnaissance: breach data, social media, data brokers"] --> B["Pretext at carrier: store with forged ID, call center, chat, or insider"]
    B --> C["Number moved to attacker SIM or eSIM"]
    C --> D["Victim phone loses service"]
    C --> E["Attacker triggers password resets and SMS OTPs"]
    E --> F["Email account access"]
    E --> G["Bank, brokerage, wallet, or exchange access"]
    F --> G
    G --> H["Change payee, withdrawal address, or contact details"]
    H --> I["Transfers, wires, ACH, crypto withdrawals"]
    I --> J["Layering through mule accounts and exchanges"]
    D --> K["Victim contacts carrier"]
    K --> L["Restore number, notify banks, preserve evidence"]
```

**Carrier-side signals that can reach relying parties.** Some mobile operators and network-API programs expose a "recent SIM change" or "device change" signal that banks and other relying parties can query before sending an OTP. Availability, coverage, and consent models vary by carrier and region. [Unverified: confirm current availability for a specific carrier or jurisdiction.]

### Timeline of a Representative SIM Swap Account Takeover

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="100%" role="img" aria-label="Representative SIM swap account takeover timeline">
<title>SIM Swap Account Takeover Timeline (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="currentColor">SIM Swap Account Takeover Timeline (svg_diagram)</text>
<rect x="60" y="100" width="77" height="20" fill="#c62828" fill-opacity="0.45" stroke="currentColor" />
<rect x="137" y="100" width="99" height="20" fill="#f9a825" fill-opacity="0.45" stroke="currentColor" />
<rect x="236" y="100" width="482" height="20" fill="#1565c0" fill-opacity="0.35" stroke="currentColor" />
<line x1="60" y1="130" x2="60" y2="136" stroke="currentColor" />
<line x1="268" y1="130" x2="268" y2="136" stroke="currentColor" />
<line x1="477" y1="130" x2="477" y2="136" stroke="currentColor" />
<line x1="685" y1="130" x2="685" y2="136" stroke="currentColor" />
<text x="60" y="150" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="268" y="150" text-anchor="middle" font-size="11" fill="currentColor">30 min</text>
<text x="477" y="150" text-anchor="middle" font-size="11" fill="currentColor">60 min</text>
<text x="685" y="150" text-anchor="middle" font-size="11" fill="currentColor">90 min</text>
<line x1="60" y1="86" x2="60" y2="100" stroke="currentColor" />
<circle cx="60" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="60" y="80" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<line x1="83" y1="86" x2="83" y2="100" stroke="currentColor" />
<circle cx="83" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="83" y="80" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<line x1="111" y1="86" x2="111" y2="100" stroke="currentColor" />
<circle cx="111" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="111" y="80" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<line x1="137" y1="86" x2="137" y2="100" stroke="currentColor" />
<circle cx="137" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="137" y="80" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<line x1="236" y1="86" x2="236" y2="100" stroke="currentColor" />
<circle cx="236" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="236" y="80" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<line x1="576" y1="86" x2="576" y2="100" stroke="currentColor" />
<circle cx="576" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="576" y="80" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<line x1="718" y1="86" x2="718" y2="100" stroke="currentColor" />
<circle cx="718" cy="76" r="10" fill="none" stroke="currentColor" />
<text x="718" y="80" text-anchor="middle" font-size="11" fill="currentColor">7</text>
<rect x="60" y="172" width="14" height="12" fill="#c62828" fill-opacity="0.45" stroke="currentColor" />
<text x="80" y="182" font-size="12" fill="currentColor">Attacker active (0 to 11 min)</text>
<rect x="290" y="172" width="14" height="12" fill="#f9a825" fill-opacity="0.45" stroke="currentColor" />
<text x="310" y="182" font-size="12" fill="currentColor">Not yet detected (11 to 25 min)</text>
<rect x="540" y="172" width="14" height="12" fill="#1565c0" fill-opacity="0.35" stroke="currentColor" />
<text x="560" y="182" font-size="12" fill="currentColor">Victim aware to bank notified</text>
<text x="60" y="214" font-size="12" fill="currentColor">1 SIM activated, old SIM deactivated (T+0)</text>
<text x="60" y="234" font-size="12" fill="currentColor">2 Email password reset via SMS code (T+1m)</text>
<text x="60" y="254" font-size="12" fill="currentColor">3 Bank login via SMS OTP (T+7m)</text>
<text x="60" y="274" font-size="12" fill="currentColor">4 Wire initiated with step-up SMS OTP (T+11m)</text>
<text x="420" y="214" font-size="12" fill="currentColor">5 Victim notices no service (T+25m)</text>
<text x="420" y="234" font-size="12" fill="currentColor">6 Victim calls carrier (T+74m)</text>
<text x="420" y="254" font-size="12" fill="currentColor">7 Bank notified (T+95m)</text>
<text x="60" y="302" font-size="11" fill="currentColor">Times are illustrative and correspond to the worked timeline in Example 1.</text>
</svg>

### Forensic Investigation Methodology

#### Phase 1: Preserve Evidence and Contain

1. **Contain** the account: freeze or hold pending transactions where possible, revoke sessions and tokens, reset credentials from a clean device, remove attacker-added payees, devices, and forwarding, and restore the phone number with the carrier.
2. **Preserve** before remediation alters state. Send preservation requests or letters to the carrier, financial institutions, email providers, and exchanges. In US criminal investigations, government preservation requests to providers are available under 18 U.S.C. § 2703(f). Civil matters rely on preservation letters and subpoenas. Retention periods for call and message metadata vary and can be short.
3. Capture the victim's handset state: "no service" screenshots, carrier notification messages, call logs, and any security alerts received before and after.
4. Place the account and related communications under legal hold if the matter may reach litigation.

#### Phase 2: Collect Evidence by Source

| Source | Key records |
| --- | --- |
| Mobile carrier | SIM or eSIM change events (identifiers before and after, timestamp, channel), port-out requests, authentication method used and presented ID, employee identifier, account access logs, call-forwarding changes, device identifiers (IMEI) of the attacker's handset, location data where lawful process permits |
| Financial institution | Login events (IP, device identifier, user agent, session ID, authentication method), OTP delivery and verification logs, credential and contact-detail changes, payee additions, transaction records, call-center recordings and authentication steps, fraud-score outputs, device fingerprint history |
| Email provider | Sign-in logs, password reset events, recovery contact changes, inbox rules, forwarding settings |
| Cryptocurrency exchange | Login and 2FA reset events, withdrawal address changes, KYC re-verification, withdrawal records, destination addresses |
| Victim and employer | Devices, notifications, emails, and any recorded calls. Passwords exposure history and breach-notification records |
| Threat intelligence | Credential dump or infostealer log presence, phishing infrastructure indicators |

#### Phase 3: Reconstruct a Unified Timeline

Normalize all timestamps to UTC and note each source's clock reliability and logging granularity. Key intervals:

- **SIM change to first account-recovery attempt.**
- **SIM change to first fraudulent transaction.**
- **First fraud to victim awareness, and to institutional notification.**

Carrier logs establish when the number moved. Bank OTP delivery logs establish whether codes were sent to the swapped number. Together they link the carrier event to the financial authentication.

#### Phase 4: Classify the Takeover Method

Distinguishing methods affects remediation and liability. A summary decision frame:

| Observed pattern | Likely method | What to confirm |
| --- | --- | --- |
| Carrier SIM-change event shortly before OTP logins; no password-guessing noise | SIM swap | Carrier authentication method used and the channel |
| Many distinct usernames from one infrastructure with high failure ratio, then a success | Credential stuffing | Reuse of the victim's password in a known breach |
| Login success with valid MFA from hosting-provider IP shortly after victim clicked a link | Phishing or AiTM | Email and click evidence, session token use |
| Authenticated session with no password or OTP event | Session theft or infostealer | Endpoint artifacts, cookie replay indicators |
| Call-center contact, then credential or contact change | Customer-service social engineering | Recording and authentication steps |
| Employee identifier on the change event outside normal role | Insider | Access logs and HR context |

Multiple methods can combine. For instance, a phished password plus a SIM swap to defeat SMS OTP.

#### Phase 5: Establish Authorization

Determine whether each transaction was **initiated by the attacker** (unauthorized from the customer's standpoint) or **initiated by the customer under deception**. Evidence includes the session and device used, the authentication method and who could satisfy it, whether the customer participated in the call or chat, and what the customer said they did. This classification determines which liability rules apply.

#### Phase 6: Trace the Funds

Identify beneficiary accounts, wire destinations, ACH receiving banks, and cryptocurrency addresses. Coordinate promptly with the receiving institutions and law enforcement, since recall windows close quickly. For cryptocurrency, use blockchain tracing to follow funds to exchanges or services that can freeze them.

#### Attribution Cautions

IP addresses are frequently proxies, VPNs, or compromised hosts. Device fingerprints can be spoofed. Carrier retail or call-center evidence can implicate insiders as well as outsiders. [Inference: report indicators as indicators, and avoid asserting identity or location without corroborating records.]

### Analytics and Detection

#### Rule-Based Signals

Useful signals include:

- Credential reset, new device binding, or phone or email change followed by a high-value outbound transfer within hours.
- A recent SIM-change signal (where available) before an OTP request.
- A new payee or withdrawal address followed by an immediate large transfer.
- Login from a device or network unlike the customer's history.
- Multiple simultaneous ACH or transfer initiations to different destinations.
- Failed-authentication bursts across many accounts from related infrastructure.
- Long inbound customer-service call before a credential reset.

```sql
-- Contact or credential change followed by large outbound transfer within 24 hours
-- (adapt date functions to your SQL dialect)
SELECT t.account_id, t.txn_id, t.amount, t.txn_ts,
       c.change_type, c.change_ts,
       DATEDIFF(minute, c.change_ts, t.txn_ts) AS minutes_after_change
FROM transactions t
JOIN account_change_log c ON c.account_id = t.account_id
WHERE c.change_type IN ('PHONE_CHANGED', 'EMAIL_CHANGED',
                        'PASSWORD_RESET', 'NEW_DEVICE_BOUND')
  AND t.txn_ts BETWEEN c.change_ts AND DATEADD(hour, 24, c.change_ts)
  AND t.direction = 'OUT'
  AND t.amount >= 5000;
```

```sql
-- Source IPs touching many usernames with a high failure ratio (credential stuffing screen)
SELECT src_ip,
       COUNT(*) AS attempts,
       COUNT(DISTINCT username) AS distinct_users,
       SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS fail_ratio,
       SUM(CASE WHEN result = 'SUCCESS' THEN 1 ELSE 0 END) AS successes
FROM auth_events
WHERE event_ts >= DATEADD(hour, -1, CURRENT_TIMESTAMP)
GROUP BY src_ip
HAVING COUNT(DISTINCT username) >= 50
   AND SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) * 1.0 / COUNT(*) >= 0.9;
```

Per-IP thresholds miss distributed attacks. Cluster by autonomous system, device fingerprint, user agent, and timing patterns as well. Table and column names are placeholders. Behavior varies by platform.

#### SIM-Change Recency as an OTP Policy Input

```python
from datetime import datetime, timedelta, timezone

def otp_channel_decision(last_sim_change: datetime | None,
                         now: datetime | None = None,
                         window_hours: int = 72) -> str:
    """Return an authentication decision based on SIM-change recency (policy sketch)."""
    now = now or datetime.now(timezone.utc)
    if last_sim_change is None:
        return "sms_otp_allowed_with_monitoring"   # signal unavailable
    if now - last_sim_change < timedelta(hours=window_hours):
        return "block_sms_otp_require_strong_step_up"
    return "sms_otp_allowed"
```

The window length and the handling of missing signals are policy choices that balance fraud loss against customer friction.

#### Statistical Scoring

A logistic model can combine signals:

$$P(\text{fraud}) = \frac{1}{1 + e^{-z}}, \quad z = \beta_0 + \sum_i \beta_i x_i$$

Where $x_i$ are indicator or numeric features and the coefficients $\beta_i$ are estimated from labeled historical cases. Calibrate against false-positive cost and review capacity.

### Controls

| Layer | Control | Threat addressed | Residual weakness |
| --- | --- | --- | --- |
| Authentication | Passkeys and FIDO2 hardware security keys | Phishing, SIM swap, SMS interception | Enrollment gaps, recovery paths that fall back to SMS |
| Authentication | Authenticator-app or push with number matching instead of SMS | SIM swap | Still phishable by real-time relay |
| Recovery | No SMS-only recovery for high-value accounts, recovery via verified in-app approval or strong identity proofing | SIM swap and help-desk fraud | Usability and lockout risk |
| Account hygiene | Unique passwords with a password manager, breached-password screening | Credential stuffing | Users who reuse passwords |
| Risk-based | Step-up authentication, new-device holds, cooling-off period before high-risk actions after credential or contact changes | Fast cash-out after takeover | Customer friction, sophisticated attackers who wait |
| Notification | Out-of-band alerts to existing contact points before changes take effect | Silent takeover | Alerts delivered over a hijacked channel |
| Carrier | Secure authentication for SIM changes and port-outs, customer notification, port-out and SIM-change locks, hardened retail ID verification, insider monitoring | SIM swap | Insider collusion, forged documents |
| Call center | Callback to the number on file, no knowledge-based answers alone, verified in-app request | Customer-service social engineering | Process drift and staff pressure |
| Bot defense | Rate limiting, device and behavioral signals, credential-stuffing detection | Automated attacks | Low-and-slow distributed attacks |
| Payments | Limits on new payees, confirmation steps, anomaly monitoring across rails | Rapid fund movement | Legitimate high-value use cases |
| Customer | Carrier account PIN and port-out lock, minimal public personal data | SIM swap | Depends on customer action |

**Standards and guidance.** NIST SP 800-63B treats SMS and voice out-of-band authenticators as restricted, and the 2025 revision (SP 800-63B-4) is described by commentators as formally keeping SMS OTP in a restricted authenticator category because of SIM swap and interception risk. CISA guidance recommends phishing-resistant MFA, the FFIEC authentication and access guidance applies to US financial institutions, and PCI DSS has MFA requirements for in-scope environments. Confirm current versions. [spark](https://www.spark.money/glossary/sim-swap-attack)

### Legal and Regulatory Considerations

**Carrier obligations (US).** The FCC adopted a Report and Order on November 15, 2023, to protect consumers from SIM swap and port-out fraud. The rules require wireless providers to use secure methods to authenticate customers before SIM changes and port-outs, adopt procedures for failed authentication attempts, train employees, and limit employee access to customer proprietary network information until the customer is authenticated. Providers must also notify customers immediately when a SIM change or port-out request is made. They must maintain a clear process for customers to report suspected fraud. The FCC deliberately avoided prescribing particular security methods, leaving providers flexibility to tailor their measures. The initial compliance date was July 8, 2024, or later if Office of Management and Budget approval was pending. Some information-collection provisions were delayed separately. Confirm the current status of each provision. [www.fcc.gov +5](https://www.fcc.gov/node/262577)

**Carrier liability.** Claims against carriers can rest on negligence, breach of contract, consumer-protection statutes, and statutory customer-data duties. Outcomes are fact-specific. Service agreements frequently include arbitration clauses and limitation-of-liability terms. [Inference: causation, meaning proof that the swap caused the specific downstream loss, is a frequent point of contest.]

**Banking liability (US consumer accounts).** Under Regulation E (12 CFR Part 1005), an electronic fund transfer is "unauthorized" if initiated by someone without actual authority who receives no benefit, and the official commentary treats a transfer initiated by a person who obtained the access device from the consumer through fraud as unauthorized. Consumer liability is generally tiered by how quickly the consumer reports (for example, a lower cap if reported within two business days, a higher cap thereafter, and potentially more for losses after a 60-day statement window). Many institutions apply more generous internal policies. Whether a transfer the customer personally authorized under deception is covered is a separate and contested question. Confirm current rules and commentary.

**Business accounts (US).** Payment orders between businesses are generally governed by UCC Article 4A and the account agreement. The customer is typically bound by an order verified under a commercially reasonable security procedure that the customer agreed to. Whether a procedure was commercially reasonable, and whether the bank acted in good faith, is the usual dispute.

**Other jurisdictions.** In the EU and UK, payment services rules generally place a stronger burden on the provider for unauthorized transactions, subject to exceptions such as customer fraud or gross negligence, and require strong customer authentication for many payments. Reimbursement regimes aimed at authorized push payment fraud are separate from unauthorized-transaction refunds. Confirm current law.

**Criminal law (US illustrations).** Wire fraud (18 U.S.C. § 1343), computer fraud and unauthorized access (18 U.S.C. § 1030), access device fraud (18 U.S.C. § 1029), and aggravated identity theft (18 U.S.C. § 1028A). Carrier or institution insiders can face additional charges. Other jurisdictions have equivalent offenses.

**Breach and notification.** Account takeover that exposes personal data can trigger breach-notification duties under state law and, where applicable, GDPR. Financial institutions may have suspicious-activity reporting obligations.

### Worked Examples

**Example 1: SIM swap ATO timeline reconstruction**

Records from the carrier, an email provider, a bank, and the victim are normalized to UTC.

| Time (UTC) | Source | Event |
| --- | --- | --- |
| 14:02:11 | Carrier | SIM change requested by phone, authenticated using last four digits of national ID |
| 14:05:40 | Carrier | New SIM activated, old SIM deactivated |
| 14:07:03 | Email provider | Password reset requested, SMS code sent to the swapped number |
| 14:08:55 | Email provider | Sign-in from new device and unfamiliar IP |
| 14:13:02 | Bank | Forgot-password flow completed, SMS OTP verified |
| 14:14:20 | Bank | New payee added |
| 14:16:45 | Bank | Wire of $48,000 initiated, step-up SMS OTP verified |
| 14:31:00 | Victim | Notices phone has no service |
| 15:20:00 | Victim | Calls carrier |
| 15:40:00 | Victim | Notifies bank |

**Output**

| Interval | Duration |
| --- | --- |
| SIM activation to first recovery request | 1 min 23 s |
| SIM activation to first fraudulent wire | 11 min 5 s |
| SIM activation to bank notification | 1 h 34 min 20 s |

**Analysis.**

- The carrier's authentication used knowledge that is widely available from breached data, which is a control weakness at the carrier.
- Every authentication step at the bank and the email provider relied on SMS, so the swapped number defeated all of them.
- The attacker moved funds before the victim noticed the service loss. A hold on high-risk actions after a recent SIM change, or a delay after a new payee addition, would have interrupted the sequence.
- Evidence requests: carrier SIM-change record with channel, authentication method, and employee identifier; SMS gateway delivery logs; bank session and device records; the wire instruction and beneficiary details.

**Example 2: Credential stuffing exposure**

An attacker runs 2,000,000 login attempts across a retailer's accounts with a 0.4% success rate.

$$\text{Compromised accounts} = 2{,}000{,}000 \times 0.004 = 8{,}000$$

If the average stored value is $1,200 and 3% of compromised accounts are drained:

$$8{,}000 \times 0.03 \times 1{,}200 = 288{,}000$$

Estimated direct loss is about $288,000. The success and drain rates are illustrative. Real values depend on breach-list quality, password reuse, and the attacker's actions, and should be estimated from the entity's own logs.

**Example 3: Risk score with and without a SIM-change signal**

Model coefficients (illustrative): $\beta_0 = -6.0$, new device $= 2.1$, SIM change within 24 hours $= 2.8$, contact-detail change within the last hour $= 1.9$, new payee $= 1.2$. A transaction presents all four signals:

$$z = -6.0 + 2.1 + 2.8 + 1.9 + 1.2 = 2.0, \quad P = \frac{1}{1+e^{-2.0}} \approx 0.88$$

Without the SIM-change signal:

$$z = -0.8, \quad P = \frac{1}{1+e^{0.8}} \approx 0.31$$

**Output**

| Scenario | Estimated fraud probability |
| --- | --- |
| All four signals present | about 88% |
| SIM-change signal absent | about 31% |

The SIM-change signal alone moves the score from a borderline case to a likely block-and-review case, which shows the value of carrier signals if they are available and reliable.

**Example 4: Consumer liability tiers (illustrative)**

A consumer loses $12,000 in unauthorized transfers following a SIM swap.

- Reported within two business days of learning of the loss: consumer liability is generally capped at $50 under the baseline Regulation E tier.
- Reported after two business days but within 60 days of the statement: the cap is generally $500.
- Many institutions offer zero-liability policies that exceed these floors.

Actual outcomes depend on the timing and content of the report, the account terms, the institution's investigation, and whether the transfers qualify as unauthorized. This example is a simplification and not a statement of how a specific case would be decided.

### Common Pitfalls and Red Flags

- Treating the SMS OTP as proof of customer identity when the number may have been swapped.
- Remediating accounts before requesting preservation from the carrier and institutions.
- Relying on a single source's timestamps without normalizing time zones and checking clock accuracy.
- Assuming that a successful MFA event means the legitimate customer was present.
- Classifying a case as authorized because the transaction passed step-up authentication, without testing who could satisfy that step-up.
- Overlooking the recovery email or other linked accounts that the attacker used to chain takeovers.
- Missing eSIM transfers and call-forwarding changes that persist after a SIM is restored.
- Ignoring insider involvement at the carrier or the financial institution.
- Under-scoping: attackers often access multiple accounts, including those the victim has forgotten.
- Over-attributing identity or location from IP addresses and device fingerprints.

### Documentation Checklist for the Investigation File

1. Scope, authority, and chain-of-custody records for every source.
2. Preservation requests and responses, with dates.
3. Unified UTC timeline with source references for each event.
4. Method classification with supporting indicators and alternatives considered.
5. Authorization analysis for each transaction.
6. Control analysis: which control failed at the carrier, the institution, or the customer, and why.
7. Loss quantification, recovery actions, and fund tracing results.
8. Limitations, unavailable records, and assumptions.

**Conclusion**

Account takeover and SIM swap fraud succeed by turning a weak identity-verification step into control over an account. The attacker either defeats the account holder's credentials or hijacks the channel (the phone number) that those credentials rely on. Effective prevention removes SMS from authentication and recovery for high-value accounts, hardens carrier and call-center identity proofing, and introduces friction after high-risk changes. Effective investigation correlates carrier, institutional, and device evidence on one timeline, classifies the takeover method, determines who initiated each transaction, and traces the funds quickly, since recovery windows are short.

**Related Topics**

- Credential stuffing, password spraying, and infostealer log investigations
- Phishing-resistant authentication: FIDO2, WebAuthn, and passkeys
- Call-center and help-desk social engineering controls
- Carrier CPNI obligations and telecom regulatory enforcement
- Regulation E, UCC Article 4A, and loss allocation in unauthorized transfers
- Mule account networks and ACH or wire recall mechanics
- Cryptocurrency exchange account takeover and blockchain tracing
- Behavioral biometrics and device intelligence for fraud detection