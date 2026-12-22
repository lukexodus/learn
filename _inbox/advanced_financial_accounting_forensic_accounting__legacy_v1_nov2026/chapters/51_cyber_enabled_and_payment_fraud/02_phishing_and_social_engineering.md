## Phishing and Social Engineering


### Definition and Scope

**Social engineering** is the manipulation of people, rather than systems, into taking actions that benefit an attacker. The target may be asked to disclose information, approve a login, run code, change a payment instruction, or release funds. **Phishing** is the most common form. It uses deceptive electronic messages that impersonate a trusted party to obtain credentials, deliver malware, or prompt a harmful action. Phishing variants are named by channel and target:

| Term | Channel or target |
| --- | --- |
| Mass phishing | Broad email campaigns with generic lures |
| Spear phishing | Tailored to a specific person or role |
| Whaling | Spear phishing aimed at senior executives |
| Clone phishing | A legitimate message is copied and re-sent with a malicious link or attachment |
| Smishing | SMS or messaging apps |
| Vishing | Voice calls, including AI voice cloning |
| Quishing | QR codes embedded in emails, documents, or physical media |
| Callback phishing (TOAD) | Email lures the victim into phoning an attacker-run number |
| Collaboration-tool phishing | Teams, Slack, and similar platforms |
| Pretexting | A fabricated scenario, often by phone or chat, to extract information or actions |

In forensic accounting, phishing and social engineering matter because they are the **initial access and authorization mechanism** for many financial frauds: payment diversion, account takeover, payroll fraud, vendor impersonation, investment and romance scams, and fraudulent funds transfers. The investigator must establish what the deception was, how the victim's authority or credentials were exploited, and how that translated into a financial loss.

**Key Points**

- Social engineering attacks the human decision and the business process, not only the technology.
- A low individual success rate still produces compromise at scale, because the attacker needs only one success among many targets.
- Phishing-resistant authentication and out-of-band payment verification are the controls that most directly break the attack chain. Awareness training alone has limits.
- Investigations should reconstruct the **funnel**: who received the lure, who interacted, what was disclosed, what the attacker did next, and what money moved.
- Legal standards and regulatory duties are jurisdiction-dependent and should be confirmed with counsel.

### Threat Landscape

Phishing and spoofing was again the most reported crime type to the FBI's Internet Crime Complaint Center (IC3) in 2025, at 191,561 complaints. That represents nearly 20% of all complaints received that year. The loss picture differs sharply from the volume picture. Reported phishing losses rose from about $70 million in 2024 to about $215.8 million in 2025, even though the complaint count dipped slightly. Direct-reported phishing losses understate the true cost, because phishing is often the first step of other crime categories (business email compromise, investment fraud, account takeover) that are counted under those categories. Among people aged 60 and over, phishing and spoofing was also the most reported crime type, with 48,064 complaints. [FBI Report: Online Scams Stole $20.9 Billion from Americans in 2025 +4](https://www.techlicious.com/blog/fbi-online-scam-losses-2025/)

**Breach data.** The 2026 Verizon Data Breach Investigations Report (DBIR) listed vulnerability exploitation as the leading initial access vector at 31%, with credential abuse at 13%, phishing at 16%, and pretexting (newly tracked) at 6%. A third-party analysis argues that the DBIR's categories obscure how much compromise ultimately begins with social engineering, because stolen credentials are frequently obtained through phishing or pretexting. [Inference: that regrouping is an interpretation of the data, not a DBIR finding.] The report found a human element in 62% of breaches. It also reported that mobile-centered social engineering, such as voice calls and text messages, achieved a median success rate about 40% higher than conventional email phishing. Verizon described the trend as moving toward voice phishing, mobile-centric attacks, and real-time impersonation that use AI. The DBIR covered incidents from November 1, 2024, to October 31, 2025. [social engineering dbir silent ransom group ai lures +5](https://www.optery.com/social-engineering-dbir-silent-ransom-group-ai-lures/)

Complaint-based statistics (IC3) and incident-based statistics (DBIR) measure different populations and should not be combined or compared directly.

### Psychological Levers

Social engineers exploit predictable cognitive shortcuts. Cialdini's influence principles and related heuristics map directly to common pretexts.

| Lever | Typical pretext | Process countermeasure |
| --- | --- | --- |
| Authority | "This is the CFO; wire this now" | Payment authority does not transfer by email; require dual authorization |
| Urgency and scarcity | "Account will be locked in 30 minutes" | Mandatory cooling-off or verification step for unusual requests |
| Reciprocity | "I helped fix your ticket; now I need a quick favor" | Help desk and IT requests follow ticketed workflows |
| Social proof | "Everyone on the team has already completed this" | Verify through an independent channel |
| Liking and rapport | Friendly, well-informed impersonator | Rapport does not substitute for identity verification |
| Fear | "Suspicious activity on your account" | Staff call the institution on a known number |
| Curiosity and greed | Prize, bonus, shared document | Treat unsolicited incentives as untrusted |
| Commitment and consistency | Small initial request escalates | Re-verify when requests escalate in value or sensitivity |

### Attack Lifecycle

```mermaid
flowchart TD
    A["Reconnaissance: public profiles, org charts, vendor lists, breached data"] --> B["Pretext and lure design"]
    B --> C["Delivery: email, SMS, voice call, QR code, collaboration tool"]
    C --> D{"Victim interaction"}
    D -->|"Ignores or reports"| R["Detection and response"]
    D -->|"Clicks link or opens file"| E1["Credential or session token capture"]
    D -->|"Runs pasted command or installs tool"| E2["Malware or remote access"]
    D -->|"Follows instruction directly"| E3["Payment, data release, or account change"]
    E1 --> F["Account takeover and persistence"]
    E2 --> F
    F --> G["Monetization: payment diversion, data theft, ransomware, fraudulent transfers"]
    E3 --> G
    G --> H["Laundering through mule accounts, exchanges, gift cards"]
    H --> R
```

### Technical Mechanics

#### Email Authentication Does Not Prove Legitimacy

SPF, DKIM, and DMARC confirm that a message is authorized by the sending domain. A phishing message from an attacker-registered lookalike domain passes all three for the attacker's own domain. Only direct spoofing of a protected domain, with a DMARC policy of `reject`, is reliably blocked. Display-name spoofing from free-mail accounts and messages sent from compromised legitimate mailboxes also pass.

#### Adversary-in-the-Middle (AiTM) Phishing

AiTM kits place a reverse proxy between the victim and the genuine login service. The victim sees the real site's content and completes a real login, including a one-time code or push approval, while the proxy captures the resulting **session token**. The attacker replays the token and bypasses the MFA that was just completed.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="100%" role="img" aria-label="Adversary-in-the-middle phishing flow">
<title>Adversary-in-the-Middle Phishing Flow (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="currentColor">Adversary-in-the-Middle Phishing Flow (svg_diagram)</text>
<rect x="40" y="40" width="140" height="34" rx="6" fill="#1565c0" fill-opacity="0.25" stroke="currentColor" />
<text x="110" y="62" text-anchor="middle" font-size="13" fill="currentColor">Victim browser</text>
<rect x="310" y="40" width="140" height="34" rx="6" fill="#c62828" fill-opacity="0.25" stroke="currentColor" />
<text x="380" y="62" text-anchor="middle" font-size="13" fill="currentColor">Attacker proxy</text>
<rect x="580" y="40" width="140" height="34" rx="6" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" />
<text x="650" y="62" text-anchor="middle" font-size="13" fill="currentColor">Genuine identity provider</text>
<line x1="110" y1="74" x2="110" y2="330" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="380" y1="74" x2="380" y2="330" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="650" y1="74" x2="650" y2="330" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="110" y1="105" x2="378" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#aitm)" />
<text x="245" y="98" text-anchor="middle" font-size="12" fill="currentColor">1. Clicks lure link</text>
<line x1="380" y1="140" x2="648" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#aitm)" />
<text x="515" y="133" text-anchor="middle" font-size="12" fill="currentColor">2. Relays login page request</text>
<line x1="110" y1="175" x2="378" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#aitm)" />
<text x="245" y="168" text-anchor="middle" font-size="12" fill="currentColor">3. Enters password and MFA code</text>
<line x1="380" y1="210" x2="648" y2="210" stroke="currentColor" stroke-width="2" marker-end="url(#aitm)" />
<text x="515" y="203" text-anchor="middle" font-size="12" fill="currentColor">4. Replays credentials live</text>
<line x1="648" y1="245" x2="382" y2="245" stroke="currentColor" stroke-width="2" marker-end="url(#aitm)" />
<text x="515" y="238" text-anchor="middle" font-size="12" fill="currentColor">5. Issues session token</text>
<rect x="250" y="270" width="260" height="44" rx="6" fill="#f9a825" fill-opacity="0.25" stroke="currentColor" />
<text x="380" y="289" text-anchor="middle" font-size="12" fill="currentColor">6. Attacker replays stolen token</text>
<text x="380" y="305" text-anchor="middle" font-size="12" fill="currentColor">from separate infrastructure</text>
</svg>

**Why phishing-resistant authentication helps.** FIDO2/WebAuthn credentials (passkeys and hardware security keys) are bound to the genuine site's origin, so a credential used on a proxy domain does not validate. One-time codes, SMS codes, and simple push approvals can be relayed in real time. Token-binding and device-bound session protections add further resistance, though availability varies by platform. [Inference: no single control eliminates token theft. Endpoint compromise can still steal tokens after a legitimate login.]

#### Other Common Techniques

- **MFA fatigue (push bombing):** repeated approval prompts until the user accepts. Mitigated by number matching and limits on prompts.
- **OAuth consent phishing:** a malicious application requests permissions to the user's mailbox or files. The grant persists after a password reset.
- **Device-code phishing:** the victim is persuaded to enter a code on a legitimate verification page, authorizing the attacker's device.
- **ClickFix-style lures:** a fake error or verification prompt instructs the victim to paste and run a command, which runs under the user's own privileges.
- **Callback phishing:** the email contains no link or attachment, only a phone number, which evades content filters.
- **Help-desk social engineering:** the attacker impersonates an employee to obtain a password or MFA reset. Weak identity proofing at the help desk is a recurring root cause.
- **SIM swapping and number porting:** the attacker takes over a phone number to intercept SMS codes and reset account passwords.
- **Deepfake voice and video:** cloned executive voice or live video impersonation used to authorize payments.
- **Search and ad poisoning:** malicious sponsored results or fake support pages that lead to credential theft or remote-access tools.

Representative MITRE ATT&CK references: Phishing (T1566, with sub-techniques for attachment, link, service, and voice), Phishing for Information (T1598), User Execution (T1204), Multi-Factor Authentication Interception (T1111), Multi-Factor Authentication Request Generation (T1621), Steal Web Session Cookie (T1539), Steal Application Access Token (T1528), Impersonation (T1656), and SIM Card Swap (T1451). Technique identifiers and sub-techniques are revised between ATT&CK versions.

### Forensic Investigation Methodology

#### Phase 1: Preserve and Triage

1. Preserve the original messages in native format with full headers. Forwarded copies and screenshots lose evidence.
2. Capture mailbox audit logs, identity-provider sign-in logs, web proxy and DNS logs, endpoint telemetry, and email gateway logs before retention windows expire. Retention varies by vendor and license tier.
3. For voice or SMS incidents, collect call detail records, device call logs, voicemail, and messages. Carrier records may require a legal request.
4. Do not open suspect attachments or visit suspect URLs outside an isolated analysis environment. Record file hashes and use defanged indicators in reports.

```python
import re

URL_RE = re.compile(r"https?://[^\s<>\"']+", re.IGNORECASE)

def defang(url: str) -> str:
    return url.replace("http", "hxxp", 1).replace(".", "[.]")

def extract_and_defang(text: str) -> list[str]:
    return [defang(u) for u in URL_RE.findall(text)]
```

#### Phase 2: Reconstruct the Funnel

Track the progression for each campaign:

| Stage | Evidence source |
| --- | --- |
| Delivered | Gateway and mail-flow logs |
| Opened | Mailbox audit and mail client telemetry (limited reliability) |
| Clicked | URL-rewrite or click-tracking logs, proxy and DNS logs |
| Credentials or code submitted | Phishing-site telemetry (if obtained), identity logs showing sign-in from attacker infrastructure |
| Account compromised | Sign-in anomalies, token use, new devices, MFA changes, inbox rules, OAuth grants |
| Fraudulent action taken | Payment, vendor-master, payroll, and approval logs |

The distinction between "received," "clicked," and "compromised" is essential for scoping and for damages.

```kusto
// Defender XDR advanced hunting style; table and column names vary by product and version
UrlClickEvents
| where Timestamp > ago(7d)
| where ActionType in ("ClickAllowed", "UrlScanInProgress")
| join kind=inner (
    EmailEvents
| project NetworkMessageId, SenderFromAddress, Subject
  ) on NetworkMessageId
| summarize Clicks = count(), Users = dcount(AccountUpn)
    by SenderFromAddress, Subject, Url
| order by Users desc
```

#### Phase 3: Identify Account Takeover Indicators

Look for sign-ins that succeed with MFA but show differences from the user's baseline: new autonomous system or hosting provider, mismatched user agent or device identifier, unusual application, rapid creation of inbox rules, new MFA method registration, and OAuth consent events shortly after the sign-in. A successful MFA event does not rule out compromise. It may show that the token was captured after a legitimate-looking authentication.

#### Phase 4: Victim Interviews

Conduct interviews in a non-punitive way, which improves accuracy and future reporting. Establish what the person saw, what they did and in what order, what devices and channels were used, what they disclosed, and what verification they attempted. Obtain consent and preserve the device where relevant.

#### Phase 5: Trace the Money

Link the account compromise or authorization event to the financial transaction: payee changes, payment instructions, approvals, and the destination accounts. For payment fraud, treat the fund-tracing and recovery steps as time-critical, and coordinate with banks and law enforcement promptly.

### Financial Fraud Pathways from Social Engineering

| Pathway | How social engineering is used | Forensic indicators |
| --- | --- | --- |
| Payment diversion | Fake or compromised email requests changed bank details | Vendor bank change followed by payment, callback bypassed |
| Payroll diversion | Impersonation of an employee requests direct-deposit change | Banking change from a new device or email, then payroll cycle |
| Consumer account takeover | Phished credentials and one-time codes | New device login, password reset, immediate transfer out |
| Authorized push payment fraud | Victim is persuaded to send funds to a "safe account" or "investigation" | Victim-initiated transfer, long phone call, coaching language |
| Card and wallet fraud | Credentials or one-time passcodes obtained by smishing or vishing | Token provisioning to a new device, high-velocity purchases |
| Investment and romance fraud | Long-term persuasion in chat | Escalating transfers to cryptocurrency exchanges |
| Ransomware and data theft | Phishing or help-desk deception provides first access | Credential use, remote-access tools, lateral movement |

**Detection analytics for payment contexts.** Useful signals include a new beneficiary combined with a high amount, a recent credential reset or new device before a transfer, unusual time or velocity, a long inbound call preceding a transfer, and changes in contact data (email, phone) immediately before a payment change. Combine risk scores across signals, and calibrate against confirmed fraud and false positives.

### Controls

| Layer | Control | Threat addressed | Residual weakness |
| --- | --- | --- | --- |
| Email | DMARC `reject`, SPF, DKIM, anti-spoofing policies | Direct domain spoofing | Lookalike domains, compromised senders |
| Email | URL rewriting and detonation, attachment sandboxing, external-sender banners | Link and file delivery | Delayed weaponization, QR codes, callback lures |
| Identity | Phishing-resistant MFA (FIDO2/WebAuthn), conditional access, device compliance | Credential theft, AiTM | Enrollment gaps, recovery workflows |
| Identity | Restrict OAuth consent, alert on new rules, forwarding, delegates, and MFA method changes | Persistence | Log coverage and alert triage |
| Help desk | Strong identity verification for resets, callbacks to a directory number, manager approval for high-risk resets | Pretexting and reset abuse | Process drift, staff turnover |
| Endpoint | EDR, restrictions on pasting and running scripts, application control | ClickFix, malware | Unmanaged or personal devices |
| Mobile | Mobile threat defense, guidance on SMS and messaging lures | Smishing and vishing | Personal devices and channels |
| Telecom | Carrier SIM-swap and port-out protections, port-out PINs | SIM swapping | Carrier-side social engineering |
| Payments | Independent callback verification, dual control, payee verification, first-payment holds | Payment diversion | Collusion, compromised approvers |
| People | Role-based training, easy report button, no-blame reporting | Human error | Decay over time, fatigue |
| Governance | Tabletop exercises, metrics, vendor risk review | Slow response | Requires sponsorship |

Relevant frameworks include NIST SP 800-63B (authenticator assurance levels, with phishing-resistant authenticators at the higher levels), NIST SP 800-61 (incident handling), ISO/IEC 27002 (awareness and authentication controls), and sector rules such as FFIEC authentication guidance and PCI DSS awareness requirements. Confirm current versions.

### Legal and Regulatory Considerations

- **Criminal law (US illustrations):** wire fraud (18 U.S.C. § 1343), unauthorized access (the Computer Fraud and Abuse Act, § 1030), and aggravated identity theft (§ 1028A). Other jurisdictions have equivalents.
- **Consumer funds transfers:** under US Regulation E, liability rules for unauthorized electronic fund transfers differ from the treatment of transfers the consumer was tricked into initiating. How credential-theft and deception cases are classified is contested and fact-specific. In the UK, mandatory reimbursement for authorized push payment fraud applies to defined customer categories.
- **Impersonation:** the FTC's impersonation rule, in effect since 2024, targets impersonation of government and business entities. Brand owners may also use trademark and domain-dispute remedies against phishing infrastructure.
- **Breach notification and disclosure:** credential theft that exposes personal data can trigger state breach-notification laws, GDPR supervisory notification (generally within 72 hours of awareness where applicable), and, for US public companies, assessment of materiality for securities disclosure.
- **Telecom:** caller-ID authentication (STIR/SHAKEN) reduces but does not eliminate spoofed calls, and its attestation level is not proof of identity. Rules on SIM-swap and port-out authentication apply to carriers in some jurisdictions.

Statutory details, thresholds, and deadlines change. Confirm with counsel for the relevant jurisdiction.

### Worked Examples

**Example 1: Probability that at least one recipient is fooled**

If each of $n$ recipients independently falls for a lure with probability $p$, the probability that at least one does is:

$$P(\ge 1) = 1 - (1-p)^n$$

For $p = 0.03$:

- $n = 20$: $1 - 0.97^{20} \approx 1 - 0.544 = 45.6\%$
- $n = 500$: $1 - 0.97^{500} \approx 1 - 2.4 \times 10^{-7} \approx 100\%$

**Output**

| Recipients | Probability of at least one success (p = 3%) |
| --- | --- |
| 20 | about 46% |
| 500 | effectively 100% |

The independence assumption is a simplification. Recipients in the same team or workflow influence each other, and the real $p$ varies by lure quality and role.

**Example 2: Campaign funnel quantification**

A phishing campaign is investigated. Gateway logs show 1,200 delivered messages. Click logs show 96 clicks. Identity logs show 41 users submitted credentials to the phishing page, of whom 17 had successful attacker sign-ins. Two of those accounts were used to authorize fraudulent payments.

| Stage | Count | Conversion from prior stage |
| --- | --- | --- |
| Delivered | 1,200 | n/a |
| Clicked | 96 | 8.0% |
| Credentials submitted | 41 | 42.7% |
| Attacker sign-in succeeded | 17 | 41.5% |
| Fraudulent payment authorized | 2 | 11.8% |

Overall compromise rate from delivery to attacker sign-in is $17/1{,}200 \approx 1.4\%$. The funnel shows where controls bit. The gap between 41 credential submissions and 17 successful sign-ins suggests conditional access or MFA blocked some attempts, which should be verified in the logs.

**Example 3: AiTM indicators in sign-in data**

A finance user reports nothing unusual, but identity logs show:

```json
{
  "UserPrincipalName": "ap.lead@victim-corp.example",
  "SignInTime": "2026-11-05T09:41:12Z",
  "IPAddress": "198.51.100.23",
  "AuthenticationRequirement": "multiFactorAuthentication",
  "Result": "Success",
  "UserAgent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)",
  "NetworkHosting": "cloud-hosting-provider"
}
{
  "Operation": "New-InboxRule",
  "UserId": "ap.lead@victim-corp.example",
  "CreationTime": "2026-11-05T09:44:50Z",
  "ClientIP": "198.51.100.23"
}
```

**Output (analysis)**

- The sign-in succeeded with MFA, yet comes from a cloud-hosting network not used by the employee. This pattern is consistent with token replay after an AiTM capture. [Inference: it is also consistent with other explanations, such as a VPN, so correlate with the click and device history.]
- An inbox rule created about three minutes later from the same IP suggests the attacker moved to persistence and concealment.
- Next steps: revoke sessions and tokens, remove the rule, check OAuth grants and MFA methods, trace the original lure, and review every payment and vendor change authorized from this account since the first anomalous sign-in.

**Example 4: Help-desk pretexting timeline**

An attacker calls the IT help desk, impersonates an employee using details from social media and a prior breach, claims a lost phone, and asks for an MFA reset. The agent verifies the caller with date of birth and employee ID, then resets MFA and issues a temporary password. The attacker logs in, reads email, and sends a payment-change request to a vendor.

Control failures to document:

1. Identity proofing relied on knowledge that is widely available (knowledge-based verification).
2. The reset was completed in a single call without a callback to a directory number or manager approval.
3. The vendor-master change was accepted without independent verification.

The investigator's report should map each failure to a specific control and show the timeline from the call record to the loss event.

**Example 5: Expected loss and control value**

Single-loss expectancy (SLE) is $250,000 and the annualized rate of occurrence (ARO) is 0.4. A control package costs $30,000 per year and is expected to reduce the ARO to 0.15.

$$ALE = SLE \times ARO$$

- Before: $250{,}000 \times 0.40 = \$100{,}000$
- After: $250{,}000 \times 0.15 = \$37{,}500$
- Risk reduction: $62,500
- Net benefit: $62{,}500 - 30{,}000 = \$32{,}500$, a return of about 108% on the control cost

The SLE and ARO figures are estimates. Their uncertainty should be shown through ranges or scenarios.

### Metrics for Program Effectiveness

- **Report rate:** share of recipients who report a simulated or real lure. A rising report rate is often a better health indicator than a falling click rate.
- **Time to report and time to contain:** median minutes from delivery to first report and to removal of the message and sessions.
- **Click-to-credential ratio:** the share of clickers who submit credentials, an indicator of lure realism and page-level defenses.
- **Phishing-resistant MFA coverage:** percentage of accounts, especially privileged and finance accounts, enrolled and enforced.
- **Verification compliance:** share of payment-detail changes completed with independent callback.

Simulated phishing results depend heavily on lure design and should be used for trend measurement, not for punishing staff. [Inference: punitive programs can reduce reporting and increase concealment.]

### Common Pitfalls and Red Flags

- Treating a passing SPF, DKIM, or DMARC result as proof the sender is genuine.
- Remediating the account before preserving logs and mailbox state.
- Equating "clicked" with "compromised," or "MFA passed" with "not compromised."
- Verifying a payment change using contact details supplied in the suspicious message.
- Relying on knowledge-based identity questions at the help desk.
- Ignoring non-email channels such as SMS, calls, and collaboration tools.
- Missing OAuth grants, forwarding rules, and delegates that survive a password reset.
- Blaming the individual in a way that suppresses future reporting.
- Reporting IP geolocation as proof of attacker identity.

**Conclusion**

Phishing and social engineering convert human trust into access and authorization. Effective defense layers technical controls (phishing-resistant authentication, email and endpoint protection, token and consent governance) with process controls (independent verification of payment and identity changes, hardened help-desk procedures) and a reporting culture. Effective investigation reconstructs the full chain from lure to loss, preserves evidence before remediation, and separates facts from inference at every step.

**Related Topics**

- Business email compromise and payment diversion
- Account takeover and session-token theft investigation
- Help-desk and identity-recovery fraud
- Deepfake and voice-clone fraud in payment authorization
- SIM swapping and mobile-channel fraud
- Authorized push payment fraud and consumer reimbursement regimes
- Email header analysis and Microsoft 365 / Google Workspace forensics
- Security awareness program design and measurement