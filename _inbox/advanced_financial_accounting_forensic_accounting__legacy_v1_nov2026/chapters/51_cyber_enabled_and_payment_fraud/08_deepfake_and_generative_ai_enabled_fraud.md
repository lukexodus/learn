## Deepfake and Generative AI Enabled Fraud


### Definition and Scope

**Generative AI (GenAI) enabled fraud** is fraud in which models that generate text, audio, images, video, documents or code are used to deceive victims, defeat identity and authentication controls, or fabricate evidence. A **deepfake** is synthetic or manipulated media, such as a face-swapped video, a cloned voice or a fabricated image, designed to make a person appear to say or do something they did not.

In most cases GenAI **accelerates existing fraud typologies** (impersonation, business email compromise, account takeover, synthetic identity, investment scams) rather than creating wholly new ones. It lowers the cost of personalization, language fluency, volume and realism. Fraud examiners should therefore ask two questions of every case: what is the underlying scheme, and where did GenAI change the cost, scale or credibility of the deception?

| Modality | Typical fraud use |
| --- | --- |
| **Text (LLMs)** | Fluent phishing and business email compromise (BEC), scripts for romance and investment scams, multilingual targeting, fake customer-service chat, fabricated narratives in claims. |
| **Voice (cloning, voice conversion)** | Executive and family impersonation calls, bypass of voice authentication, help-desk and contact-center social engineering. |
| **Image** | AI-generated faces for synthetic identities, fake identity documents, fabricated receipts, damage photos and bank statements. |
| **Video (face swap, avatars, lip-sync)** | Live video-call impersonation, bypass of remote identity verification, romance and sextortion scams, endorsement ads. |
| **Documents** | Invoices, payslips, contracts, medical and insurance records, audit evidence. |
| **Code and agents** | Automated credential stuffing, card testing, scam orchestration and interaction with customer-service channels at scale. |

**Key Points**

- GenAI is mostly an accelerant. Classify the scheme first, then document the GenAI component.
- Seeing or hearing a person is no longer reliable evidence of identity. Controls must authenticate the instruction through independent channels.
- Attribution is difficult, and losses are frequently recorded under other labels (authorized push payment fraud, BEC, account takeover, credit loss).

### Why the Topic Matters for Accountants and Forensic Examiners

| Stakeholder | Exposure |
| --- | --- |
| **Corporate finance and treasury** | Payment release on spoofed voice or video instructions, vendor bank-detail changes, payroll diversion, fabricated supporting documents. |
| **Financial institutions** | Onboarding fraud, mule account creation, account takeover through voice and help-desk channels, customer-authorized scam payments, misclassified credit losses. |
| **Auditors** | Authenticity of documents and confirmations, management override, internal control over financial reporting (ICFR) design for payment authorization. |
| **Forensic accountants and fraud examiners** | Evidence authentication, funds tracing, timeline reconstruction, loss quantification, testimony on contested media. |
| **Insurers and risk managers** | Coverage for social-engineering losses, policy wording disputes, tail-risk quantification. |
| **Investors and issuers** | "AI-washing" (misrepresenting AI capability), market-moving synthetic content. |

### Technology Primer

#### How the Content Is Produced

- **Large language models** generate fluent, context-aware text, translate it and adapt tone and style.
- **Text-to-speech and voice conversion** models can imitate a speaker from limited audio samples. The required sample length and the resulting quality vary by tool.
- **Face-swap and reenactment models** (autoencoder, GAN and diffusion-based) map one person's face onto another's in recorded or real-time video. Real-time pipelines feed output into a "virtual camera" that video-conferencing software treats as a physical webcam.
- **Image and document generators** produce faces that do not belong to any real person, plus plausible ID templates, receipts and statements.
- **Agentic systems** chain models with tools (browsers, email, calling APIs) to run many interactions in parallel. [Inference: criminal use of agentic automation is growing, but published measurement is limited.]

Open-source and commercial tools have lowered skill and cost barriers. Source material (voice and video of executives from earnings calls, conference talks and social media; staff names from professional networks) is often public.

#### Presentation Attacks Versus Injection Attacks

Remote identity verification and authentication systems face two different attack families:

- **Presentation attack:** the attacker shows something false to the sensor. Examples are a replayed video on a screen, a printed photo or a mask.
- **Injection attack:** the attacker bypasses the sensor and feeds synthetic data directly into the pipeline, using a virtual camera, an emulator, a hooked software development kit (SDK) or tampering with an application programming interface (API).

Liveness detection that was designed for presentation attacks may not detect injection. Controls for injection include device and application integrity checks, secure capture channels, virtual-camera and emulator detection, and server-side signal analysis. The relevant standards are ISO/IEC 30107 (presentation attack detection testing) and CEN/TS 18099 (biometric injection attack detection).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-label="Remote identity verification attack points (svg_diagram)">
<title>Remote Identity Verification Attack Points (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Remote Identity Verification Attack Points (svg_diagram)</text>
<rect x="20" y="140" width="120" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="170" text-anchor="middle" font-size="13" fill="currentColor">Fraudster</text>
<text x="80" y="188" text-anchor="middle" font-size="11" fill="currentColor">synthetic media</text>
<rect x="190" y="140" width="120" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="250" y="170" text-anchor="middle" font-size="13" fill="currentColor">Camera and</text>
<text x="250" y="188" text-anchor="middle" font-size="13" fill="currentColor">Microphone</text>
<rect x="360" y="140" width="120" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="420" y="170" text-anchor="middle" font-size="13" fill="currentColor">Device and</text>
<text x="420" y="188" text-anchor="middle" font-size="13" fill="currentColor">App SDK</text>
<rect x="530" y="140" width="120" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="590" y="170" text-anchor="middle" font-size="13" fill="currentColor">Transport</text>
<text x="590" y="188" text-anchor="middle" font-size="13" fill="currentColor">and API</text>
<rect x="700" y="140" width="140" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="770" y="165" text-anchor="middle" font-size="13" fill="currentColor">Verification</text>
<text x="770" y="183" text-anchor="middle" font-size="13" fill="currentColor">Service</text>
<text x="770" y="200" text-anchor="middle" font-size="10" fill="currentColor">liveness, face match, document check</text>
<line x1="141" y1="175" x2="189" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#gen-arrow)" />
<line x1="311" y1="175" x2="359" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#gen-arrow)" />
<line x1="481" y1="175" x2="529" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#gen-arrow)" />
<line x1="651" y1="175" x2="699" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#gen-arrow)" />
<path d="M80 138 V90 H420 V138" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#gen-arrow)" />
<text x="250" y="82" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">B</text>
<text x="250" y="232" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">A</text>
<text x="770" y="232" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">C</text>
<text x="40" y="285" font-size="12" fill="currentColor">A Presentation attack: replayed video, screen display, printed photo, mask held to the sensor</text>
<text x="40" y="308" font-size="12" fill="currentColor">B Injection attack: virtual camera, emulator, hooked SDK or tampered API feeds synthetic data past the sensor</text>
<text x="40" y="331" font-size="12" fill="currentColor">C Synthetic submission: AI-generated face or forged document presented as a genuine customer identity</text>
</svg>

### Fraud Typologies

| Typology | Mechanism | Forensic and control indicators |
| --- | --- | --- |
| **Executive or CFO deepfake video conference** | Attackers stage a call with synthetic versions of senior executives to instruct payments to employees. | Meeting arranged by a message from a "senior" sender, unusual secrecy, multiple urgent transfers to new accounts, no independent callback. |
| **Voice-clone vishing of executives** | A cloned voice phones a finance employee and requests an urgent transfer or credential. | Inbound call from unfamiliar number, urgency, accent or cadence slightly off, refusal of callback. |
| **Family emergency (voice-clone) scams** | A cloned relative's voice claims arrest, accident or kidnapping and requests an immediate payment. | Payment demanded by gift card, crypto or instant transfer, caller discourages contacting others. |
| **Contact-center and help-desk social engineering** | Voice clone or scripted LLM-assisted callers pass knowledge checks or voice authentication to reset credentials or redirect payments. | Failed knowledge-based questions followed by success, contact-detail change then high-value activity, calls from spoofed numbers. |
| **KYC and onboarding bypass** | Deepfake selfies, injected video streams and AI-generated documents open accounts for mules or credit abuse. | Same device or face cluster across multiple identities, injection indicators, low-variance liveness responses, document template reuse. |
| **Synthetic identity fraud** | Real and fabricated attributes combined with an AI-generated face and documents to build a credit profile before a "bust-out". | Thin-file identities sharing phone, address or device, rapid limit utilization. |
| **Deepfake investment scams** | Fabricated endorsements by celebrities, officials or executives drive victims to fake trading platforms, often via paid ads. | Victim cites an endorsement video, repeated escalating payments to new payees or crypto exchanges. |
| **Romance and sextortion with face-swap** | Live face-swap in video chats sustains fake personas and extorts victims. | Reluctance to meet in person, video quality excuses, repeated payment requests. |
| **LLM-enhanced phishing and BEC** | Fluent, personalized, multilingual messages with no spelling errors, often continuing real email threads. | Lookalike domains, reply-to mismatch, bank-detail change request, first-time use of a new channel. |
| **Fraudulent hiring and insider access** | Candidates use deepfake video, borrowed or synthetic identities and AI-written materials to get hired and gain system access or payroll. | Interview-camera anomalies, identity inconsistencies, remote-access tool use, shipping addresses for laptops that differ from the stated location. |
| **Synthetic documents and evidence** | AI-generated invoices, receipts, payslips, bank statements and claim photos support expense, loan and insurance fraud. | Template reuse, impossible metadata, perfect formatting inconsistent with the issuer, arithmetic and typography anomalies. |
| **Fake storefronts and reviews at scale** | Generated websites, product images and reviews support non-delivery and purchase scams. | Newly registered domains, uniform review style, cloned content. |
| **Market manipulation and disinformation** | Synthetic audio, video or images of executives or events aimed at moving prices or reputations. | Unverified media spreading rapidly from new accounts, no corroboration from primary sources. |
| **"AI-washing"** | Issuers or founders misrepresent the use or capability of AI to investors. | Claims of AI functions performed manually, undisclosed human intervention, unsupported performance metrics. |
| **Evidence fabrication and the "liar's dividend"** | Synthetic evidence is introduced in disputes, or genuine evidence is dismissed as fake. | Metadata inconsistencies, absence of provenance, selective challenge to inconvenient recordings. |

#### Human Indicators and Their Limits

Detection cues sometimes appear in imperfect deepfakes: lip-sync lag, unnatural blinking, edge artifacts around the hair or face, inconsistent lighting, a refusal to turn the head or perform requested gestures, flat emotion or missing breaths in audio, and connection-quality excuses. These cues are fragile, because artifacts shrink as models improve, and studies report that people perform poorly on high-quality samples. [Inference: results vary by study, content and viewer.] Training should therefore emphasize **process** (verify through an independent channel) rather than teaching staff to spot flaws.

Contextual red flags remain reliable: urgency, secrecy, authority pressure, a request to change channels (for example, to a personal messaging app), off-hours contact, a new beneficiary account and a payment that bypasses normal workflow.

### Scale, Measurement and Data Quality

Published figures are incomplete, vendor-compiled and defined differently, so treat them as order-of-magnitude indicators.

- The FBI's 2025 Internet Crime Report tracked AI-related fraud as its own category for the first time, logging 22,364 complaints and $893 million in losses, and the report flags that figure as an undercount. The figure is descriptor-based: a complaint is counted when it references AI in any form. It is not a deepfake total and does not confirm that AI caused the loss. AI-involved BEC complaints totaled just over $30 million. [veriff](https://www.veriff.com/fraud/deepfake-fraud-cost-2026)[vorplabs](https://vorplabs.com/ai-threat-monitoring/deepfake-business-fraud)
- One compilation (Surfshark, drawing on the AI Incident Database and Resemble) estimated more than $1.5 billion in reported deepfake-related losses worldwide in the first nine months of 2025, driven by investment scams, fraudulent hires and executive impersonation. The same source estimated cumulative losses of $2.19 billion, more than half from investment scams using deepfakes of prominent figures, and about a quarter from corporate impersonation attacks. [veriff](https://www.veriff.com/fraud/deepfake-fraud-cost-2026)[knowbe4](https://blog.knowbe4.com/report-deepfake-fraud-causes-billions-in-losses)
- Deloitte projected that GenAI could push US fraud losses to $40 billion by 2027, up from $12.3 billion in 2023. This is a scenario projection and not a measured loss series. [Inference: the projection depends on adoption and detection assumptions.] [trusona](https://trusona.com/blog/deepfake-fraud-statistics-2026)
- The UK Fraud Report 2026 reported authorised push payment losses rising 19% to £576.4 million in 2025 and stated that advances in generative AI are enabling more convincing impersonation attempts. [ibtimes](https://www.ibtimes.co.uk/ai-driven-fraud-costs-uk-1-28-billion-1808188)
- FinCEN reported an increase since 2023 in suspicious activity reports describing suspected deepfake media in fraud schemes targeting financial institutions and their customers. [nascus](https://www.nascus.org/summaries/2024-fincen-summaries/nascus-summary-fincen-alert-on-fraud-schemes-involving-deepfake-media-targeting-financial-institutions/)
- Mandiant's M-Trends 2026 ranked voice phishing as the second most common initial intrusion vector in 2025, at 11% of intrusions. [trusona](https://trusona.com/blog/deepfake-fraud-statistics-2026)

**Measurement problems**

1. **Attribution:** confirming that media was synthetic often requires forensic analysis that victims and institutions do not perform.
2. **Misclassification:** deepfake-enabled fraud rarely carries a deepfake label in financial reporting, and the losses are absorbed in categories such as authorized push payment fraud, account takeover and credit defaults. [oscilar](https://oscilar.com/blog/deepfakes)
3. **Underreporting:** corporate victims may not report because of reputational concerns.
4. **Vendor incentives:** commercial threat reports have an interest in emphasizing growth.

### Case Patterns

- **UK energy company (2019):** A managing director reportedly transferred approximately €220,000 after a call in which software imitated the voice of the parent company's chief executive and demanded an urgent payment to a supplier. It is an early widely reported voice-clone case.
- **Arup (2024):** A single real-time multi-person video conference deepfake took about $25.6 million from a multinational corporation. Reporting indicates an employee in Hong Kong was invited to a video call featuring synthetic versions of senior colleagues and made multiple transfers to several accounts, and the fraud was discovered after contact with the head office. It shows that live multi-participant video is no longer proof of identity. [voxbooster](https://voxbooster.com/blog/ai-deepfake-fraud-statistics-2026)
- **Ferrari and WPP (2024):** Attempts using a cloned executive voice (Ferrari) and a fake video meeting (WPP) were reported as foiled. In the Ferrari case the target reportedly asked a question only the real executive could answer. These cases illustrate the value of challenge questions and escalation habits.
- **Hong Kong romance-scam syndicate (2024):** Police reported dismantling a ring that used face-swap video to run romance and investment scams. [Unverified: confirm arrest numbers and loss totals against official sources.]
- **Fraudulent remote hiring (2024 to 2025):** US enforcement actions described schemes in which operatives, including state-linked IT workers, used false or stolen identities to obtain remote jobs, gain access and divert pay. GenAI tools make resumes, interview responses and video presence easier to fabricate.
- **AI-washing enforcement (2024 to 2025):** US securities and criminal authorities brought actions against advisers and founders who overstated AI capabilities, including a case in which an app marketed as automated allegedly relied on human workers. It shows GenAI-related misstatement as a financial-reporting and investor-fraud risk.
- **Insurance coverage litigation:** US courts reached different outcomes on whether crime and computer-fraud policies covered spoofing losses (for example, *Medidata Solutions v. Federal Insurance Co.* (2d Cir. 2018), where coverage was upheld, versus *Apache Corp. v. Great American Insurance Co.* (5th Cir. 2016), where it was denied). The outcomes turn on policy wording, so social-engineering endorsements need close review.

### Detection and Prevention Architecture

```mermaid
flowchart TD
    A["Payment or credential request arrives by voice, video or message"] --> B{"High-risk? New beneficiary, changed bank details, urgency, secrecy, above threshold"}
    B -->|"No"| C["Process through the standard workflow"]
    B -->|"Yes"| D["Pause: no action on the requesting channel alone"]
    D --> E["Call back using independently sourced contact details"]
    E --> F{"Identity and instruction confirmed?"}
    F -->|"No or unreachable"| G["Escalate to security and fraud team, preserve evidence"]
    F -->|"Yes"| H["Second approver validates beneficiary and business rationale"]
    H --> I["Release with limits or hold controls, log verification evidence"]
```

#### Control Layers

| Layer | Controls | What it counters | Limits |
| --- | --- | --- | --- |
| **Process and authorization** | Out-of-band callback to independently sourced numbers, dual authorization, payment holds for new beneficiaries and changed bank details, pre-agreed challenge phrases, policy that voice or video alone never authorizes a payment. | Executive impersonation, BEC, vendor redirection. | Depends on staff following procedure under pressure. Controls must be easy to apply and supported by management. |
| **Remote identity verification** | Passive and active liveness (ISO/IEC 30107-based testing), injection attack detection, device integrity checks (emulator, virtual camera, rooted device), NFC reading of chip-based identity documents with cryptographic verification, document forensics, repeated-face and device-linkage analysis. | Deepfake selfies, injected streams, forged documents, synthetic identity farms. | Detection must keep pace with new generators, and chip reading is available only for supported documents and devices. |
| **Voice channel** | Do not rely on voice biometrics alone, add synthetic-voice detection, caller-ID authentication where available (such as STIR/SHAKEN in North America), step-up authentication for high-risk changes. | Voice-clone vishing, help-desk takeover. | Detection error rates vary with audio quality and codecs. |
| **Media provenance and detection** | Content provenance standards (such as C2PA content credentials), generator watermarking where supported, detection classifiers as screening signals. | Distribution of synthetic media on platforms. | Criminals will not mark their content, classifiers may generalize poorly to unseen generators, and provenance proves origin, not truth. |
| **Behavioral and transaction analytics** | Device and session signals, behavioral biometrics, velocity and anomaly models, payee risk scoring, delayed release for risky instant payments. | Account takeover, scam payments, mule activity. | Needs timely labels and tuning. Social engineering can pass behavioral checks when the genuine customer is the one acting. |
| **Email and messaging security** | Domain authentication (DMARC, SPF, DKIM), lookalike-domain monitoring, external-sender warnings, mailbox-rule monitoring. | Spoofing and compromised mailboxes. | Fluent AI-written text cannot be detected by writing-quality cues. |
| **Hiring and workforce** | Identity verification at hiring, live interview checks, device and location verification, access least-privilege, monitoring of remote-access tools. | Fraudulent hires and insider access. | Adds friction to recruiting. |
| **Training and culture** | Simulated deepfake scenarios, a "pause and verify" norm, a no-blame reporting channel. | Human-factor exploitation. | Effects decay without reinforcement. |
| **Governance** | AI and fraud risk register, incident response playbook, vendor due diligence for detection tools, model risk management, privacy review for biometric processing. | Gaps in oversight. | Requires ownership across fraud, security, legal and finance. |

**Key Points**

- The strongest control is procedural: verify the instruction through a channel the attacker does not control.
- Detection tools are probabilistic and adversarially pressured, so use them as one signal among several.
- Biometric systems need both presentation-attack and injection-attack testing.
- No single control is sufficient. Design layered controls with explicit escalation paths.

### Risk Quantification and Economics

#### Expected Loss

For scenario analysis, expected annual loss from an attack class can be modeled as:

$$\text{EAL} = \lambda \times s \times S$$

where $\lambda$ is the number of attempts per year, $s$ is the probability that an attempt succeeds, and $S$ is the average severity. Severity distributions are heavy-tailed (a few events are very large), so average-based estimates understate tail risk, and loss-distribution or scenario-based capital methods are more appropriate for single large events.

**Example**

An organization expects 20 executive-impersonation attempts per year. Without a mandatory callback, 3% succeed. With a callback control, 0.3% succeed. The average payment at risk is $400,000. The callback control costs $50,000 per year to operate.

$$\text{EAL}_{\text{before}} = 20 \times 0.03 \times 400{,}000 = 240{,}000$$

$$\text{EAL}_{\text{after}} = 20 \times 0.003 \times 400{,}000 = 24{,}000$$

**Output**

Expected loss falls by $216,000. After the $50,000 operating cost, the expected net benefit is $166,000 per year. The calculation excludes tail events and reputational effects.

#### Biometric Error Rates and Operating Point

For presentation-attack detection, ISO/IEC 30107-3 defines two error rates:

$$\text{APCER} = \frac{\text{Attack presentations classified as genuine}}{\text{Total attack presentations}}$$

$$\text{BPCER} = \frac{\text{Genuine presentations classified as attacks}}{\text{Total genuine presentations}}$$

The operating point trades fraud losses against false rejection of genuine customers. Expected monthly cost is:

$$C = N_{a} \times \text{APCER} \times L + N_{g} \times \text{BPCER} \times c$$

where $N_{a}$ is the number of attacks, $N_{g}$ the number of genuine applicants, $L$ the loss per accepted fraudulent account, and $c$ the cost of rejecting a genuine customer.

**Example**

A bank receives 200,000 applications a month. Attack prevalence is 0.5% ($N_{a} = 1{,}000$, $N_{g} = 199{,}000$). The loss per accepted fraudulent account is $5,000 (including downstream use), and a false rejection costs $15 in lost margin and support.

```python
attacks, genuine = 1000, 199000
L, c = 5000, 15

configs = {"A": (0.038, 0.03), "B": (0.01, 0.06), "C": (0.08, 0.015)}

for name, (apcer, bpcer) in configs.items():
    loss = attacks * apcer * L
    friction = genuine * bpcer * c
    print(f"{name}: APCER={apcer:.1%} BPCER={bpcer:.1%} "
          f"fraud_loss={loss:,.0f} reject_cost={friction:,.0f} total={loss + friction:,.0f}")
```

**Output**

```text
A: APCER=3.8% BPCER=3.0% fraud_loss=190,000 reject_cost=89,550 total=279,550
B: APCER=1.0% BPCER=6.0% fraud_loss=50,000 reject_cost=179,100 total=229,100
C: APCER=8.0% BPCER=1.5% fraud_loss=400,000 reject_cost=44,775 total=444,775
```

Configuration B, the strictest, has the lowest total cost under these assumptions, but the ranking reverses if $L$ is much smaller or if rejected customers can be rerouted to a low-cost manual review. The point of the exercise is to show that the cost-optimal threshold depends on prevalence and loss severity, so these inputs should be measured and refreshed.

### Accounting and Financial Reporting Treatment

#### Loss Recognition for Victim Entities

A payment induced by a deepfake is a loss when the funds are not recoverable. The accounting depends on whether a real obligation remains.

**Example**

A company is deceived by a deepfake video conference into transferring $2,000,000 to criminals. There is no underlying supplier obligation. The crime and social-engineering policy has a $500,000 sublimit and a $50,000 retention. A bank freezes and later returns $300,000.

1. On discovery:
   - Dr Fraud loss 2,000,000
   - Cr Cash 2,000,000
2. Insurance recovery assessed as probable (sublimit less retention, limited to the loss recognized):
   - Dr Insurance receivable 450,000
   - Cr Fraud loss 450,000
3. When the frozen funds are returned:
   - Dr Cash 300,000
   - Cr Fraud loss 300,000

**Output**

Net loss recognized is $2,000,000 − $450,000 − $300,000 = $1,250,000. Where the transfer was instead a payment to a spoofed bank account for a genuine supplier invoice, the supplier is still owed, so the company also reinstates the payable (Dr Fraud loss, Cr Accounts payable) rather than leaving the invoice settled.

Recognition thresholds:

- Under **IAS 37**, a reimbursement (such as an insurance recovery) is recognized only when it is virtually certain. Under **US GAAP (ASC 450)**, a loss recovery is recognized when probable, up to the loss recognized. Recoveries from criminals, banks or courts are treated as contingent until realization meets the applicable threshold.
- Provisions or accruals for regulatory penalties and claims follow the loss-contingency rules (probable and estimable under US GAAP; more likely than not under IAS 37).
- A fraud discovered after period end may be an adjusting event if it provides evidence of conditions existing at the balance sheet date. Judgment is required.

#### Internal Control Over Financial Reporting

Voice and video instructions are weak evidence of authority. A control that treats a call or meeting as authorization has a design deficiency. For public companies, the US Securities and Exchange Commission's 2018 report on cyber-enabled frauds (BEC) concluded that internal accounting controls should consider these threats, and payment-authorization controls feed ICFR assessments under SOX 404. If a deepfake-enabled payment fraud is also a cybersecurity incident that management determines to be material, US registrants must assess disclosure on Form 8-K (Item 1.05) and in annual risk and governance disclosures. Whether a given social-engineering loss is a "cybersecurity incident" is a judgment area, so document the analysis.

#### Financial Institution Considerations

- Losses from fraudulently opened accounts, synthetic identities and customer-authorized scam payments should be classified consistently. The Federal Reserve's synthetic identity materials note that these losses are often classified as credit losses instead of fraud losses, which hides the scale of the problem. Correct classification matters for loss data, provisioning and risk reporting. [oscilar](https://oscilar.com/blog/deepfakes)
- In the UK, mandatory reimbursement for authorised push payments applies to eligible consumers, microenterprises and eligible charities, up to £85,000 per claim with cost shared between sending and receiving firms. A customer who authorizes a payment after a deepfake call may therefore fall within the regime if the payment is in scope. The requirement makes sending and receiving payment service providers share liability equally for reimbursing eligible victims, up to £85,000 per claim. Larger corporates fall outside it. [bratby](https://bratby.law/app-fraud-reimbursement-evaluation/)
- The EU's provisional agreement on a new payment services framework would require refunds where a fraudster impersonates the customer's bank, subject to police reporting and notice conditions and to a gross negligence exception. Final scope and dates should be verified against the published text. [pwc](https://www.pwc.com/cz/cs/blog/rizeni-rizik/psd-3-the-psr-payments-reform.html)

#### Audit Evidence and Fabricated Documents

GenAI makes fabricated invoices, bank statements, contracts and confirmations cheaper to produce. Auditors and examiners should:

- obtain external confirmations directly from the third party and not through client-supplied contacts
- compare document metadata, template and numbering against the issuer's known patterns
- test totals, tax calculations and dates
- trace supporting documents to independent data (bank feeds, carrier logs, public registries)
- treat unusual perfection or uniformity in formatting as a prompt for further work

Where management override or collusion is possible, authentic-looking documents are not sufficient evidence on their own.

#### AI-Washing

Issuers that overstate AI capabilities create misstatement and disclosure risk. Examiners should compare marketing and investor claims with technical documentation, actual system architecture, human-in-the-loop dependencies, and revenue attributable to AI-labelled products.

**Key Points**

- Recognize the loss when the funds are unrecoverable, reinstate any payable that the criminal payment did not discharge, and recognize insurance and other recoveries only when the applicable threshold is met.
- Coverage depends on policy wording, so review social-engineering and voluntary-parting provisions.
- Classification of deepfake-enabled losses affects loss data, provisioning and disclosure decisions.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Scope: loss recovery, scheme identification, dispute, control review"] --> B["Preserve evidence: original media, meeting and call logs, device images, chain of custody"]
    B --> C["Acquire data: payment messages, approval workflow, email headers, vendor master changes, telecom records"]
    C --> D["Reconstruct timeline: reconnaissance, contact, instruction, approval, payment, onward movement"]
    D --> E["Authenticate media: metadata, provenance, signal analysis, expert comparison"]
    E --> F["Trace funds and link accounts, devices, numbers and identities"]
    F --> G["Quantify loss and recoveries, assess control failures"]
    G --> H["Recovery actions: recall request, freeze, insurance notice, law enforcement referral"]
    H --> I["Report findings with limitations, support testimony"]
```

#### Evidence Sources

- Original recordings and files (not screen recordings or forwarded copies), with hash values recorded at acquisition
- Meeting platform logs: invitations, participant lists, join and leave times, IP addresses, client versions
- Call detail records, voicemail, telephony system logs, caller-ID metadata
- Email headers, mailbox rules, authentication results (SPF, DKIM, DMARC), message trace logs
- Payment instruction records, approval workflow logs, vendor master and bank-detail change history, ISO 20022 payment messages including the unique end-to-end transaction reference
- Endpoint images from affected employees: installed software, virtual camera or voice-changer drivers, remote-access tools
- Open-source intelligence on what audio and video of the impersonated person was publicly available
- Onboarding logs for identity fraud: device attributes, liveness scores, face match results, session metadata

#### Media Authentication Techniques

| Technique | Purpose | Caution |
| --- | --- | --- |
| Metadata and container analysis | Identify creation tools, timestamps, re-encoding history. | Metadata is easy to strip or alter, and its absence is not proof of manipulation. |
| Provenance verification | Check for content credentials or signed capture. | Provenance shows origin only where present. |
| Sensor-noise and compression analysis | Look for camera fingerprint inconsistencies and double-compression traces. | Social-media recompression degrades signals. |
| Frequency and spectral analysis | Detect synthesis artifacts in images and audio. | Artifacts vary by model and may be absent in new generators. |
| Physiological and lip-sync consistency | Check blinking, pulse signals, audio-visual alignment. | Not decisive for high-quality synthesis. |
| Forensic voice comparison | Compare questioned audio with known samples using a likelihood-ratio framework. | Needs adequate, comparable reference audio, and cloned voices can score highly. |
| Reverse image and source search | Identify reused or generated faces and stock content. | Limited for novel synthetic faces. |
| Automated detectors | Screening and triage. | May fail on unseen generators and can produce false positives, so use multiple methods and disclose error rates. |

Evidence rules vary by jurisdiction. Authentication of recordings and the admissibility of expert opinion on synthetic media are evolving, and examiners should document methods, tool versions and error rates so that conclusions are reproducible and defensible. The "liar's dividend" works in the opposite direction: a party may allege that genuine evidence is fake, so authentication work should support both positive and negative conclusions.

#### Analytics and SQL Examples

Table and column names are illustrative, so adapt syntax to your platform. `face_cluster_id` is an identifier produced by a face-matching or deduplication system.

```sql
-- 1. Devices linked to many identities in onboarding (possible farm or injection)
SELECT device_id,
       COUNT(DISTINCT customer_id)      AS identities,
       COUNT(DISTINCT face_cluster_id)  AS face_clusters,
       MIN(application_ts)              AS first_seen,
       MAX(application_ts)              AS last_seen,
       AVG(liveness_score)              AS avg_liveness
FROM onboarding_events
WHERE application_ts >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY device_id
HAVING COUNT(DISTINCT customer_id) >= 4
ORDER BY identities DESC;
```

```sql
-- 2. One face associated with several different identity documents
SELECT face_cluster_id,
       COUNT(DISTINCT document_number)         AS documents,
       COUNT(DISTINCT full_name_normalized)    AS names
FROM onboarding_events
WHERE application_ts >= CURRENT_DATE - INTERVAL '90 days'
GROUP BY face_cluster_id
HAVING COUNT(DISTINCT document_number) >= 2
ORDER BY documents DESC;
```

```sql
-- 3. Large manual-instruction payments shortly after a vendor bank-detail change
SELECT p.payment_id,
       p.amount,
       p.beneficiary_account,
       p.created_by,
       p.approved_by,
       v.change_ts AS bank_change_ts
FROM payments p
JOIN vendor_bank_changes v
  ON v.vendor_id = p.vendor_id
 AND v.new_account = p.beneficiary_account
WHERE p.created_ts BETWEEN v.change_ts AND v.change_ts + INTERVAL '7 days'
  AND p.channel = 'manual_instruction'
  AND p.amount >= 50000
ORDER BY p.amount DESC;
```

#### Loss Quantification and Recovery

Quantify gross loss (transfers, fees), recoveries (frozen funds, insurance, restitution) and net loss. Where funds were moved quickly, **notify the sending bank immediately** and use available recall channels, because recovery odds fall sharply with time. Trace onward movement through mule accounts and exchanges, and document gaps where evidence is held offshore or by third parties. Where a customer-authorized payment is in scope of a reimbursement regime, preserve the evidence that supports the claim assessment.

#### Interviews and Evidence Handling

- Interview the targeted employees early and non-judgmentally, because shame and fear of discipline reduce disclosure.
- Record exactly what the employee saw and heard, which channel carried the instruction, and which checks were performed or skipped.
- Preserve devices and logs before remediation, and keep a documented chain of custody.
- Use qualified digital-media examiners for authentication opinions that may be tested in proceedings.

### Legal and Regulatory Landscape

#### United States

- **FinCEN Alert FIN-2024-Alert004 (13 November 2024):** FinCEN provided nine red flag indicators for detecting, preventing and reporting suspicious activity involving GenAI tools, and asked institutions to include the key term "FIN-2024-DEEPFAKEFRAUD" in the SAR field for notes to FinCEN and in the narrative. Red flags include media flagged by deepfake detection software, inconsistencies in geographic or device data, suspicious transaction patterns and use of third-party webcam plugins. The alert names multifactor authentication and live verification checks among mitigations. [FinCEN Alert on Fraud Schemes Involving Deepfake Media Targeting Financial Institutions +2](https://www.nascus.org/summaries/2024-fincen-summaries/nascus-summary-fincen-alert-on-fraud-schemes-involving-deepfake-media-targeting-financial-institutions/)
- **FBI advisory (3 December 2024, I-120324-PSA):** The FBI's public service announcement describes criminal use of generative AI for financial fraud across text, images, audio and video. [vorplabs](https://vorplabs.com/ai-threat-monitoring/deepfake-business-fraud)
- **Telephone and consumer rules:** The Federal Communications Commission ruled in 2024 that AI-generated voices in robocalls are "artificial" under the Telephone Consumer Protection Act. The FTC's Impersonation Rule covers impersonation of government and businesses. [Unverified: confirm any extensions to individual impersonation.]
- **Intimate-image deepfakes:** The TAKE IT DOWN Act (2025) criminalizes publication of non-consensual intimate imagery, including AI-generated imagery, and requires covered platforms to provide a removal process. This is relevant to sextortion typologies.
- **Likeness and state laws:** Several states have enacted voice and likeness protections and deepfake provisions. [Unverified: state coverage varies and changes frequently.]
- **Criminal statutes:** Wire fraud (18 U.S.C. §1343), bank fraud (§1344), identity theft and aggravated identity theft (§§1028, 1028A), and money laundering (§§1956, 1957) are commonly applied. Computer fraud (§1030) may apply where systems are accessed.
- **Biometric privacy:** Illinois' Biometric Information Privacy Act and similar laws constrain how institutions collect and retain face and voice templates used in verification.
- **Banking law:** Regulation E covers unauthorized electronic transfers. A transfer a customer initiates after deception is generally not "unauthorized", while a transfer by a criminal using stolen credentials is. Which category applies to a deepfake case depends on who initiated the transaction.

#### European Union and United Kingdom

- **EU AI Act, Article 50:** On 2 August 2026 the transparency and information obligations in Article 50 became generally applicable and enforceable by national authorities. Providers must make people aware when they interact with AI systems, providers of generative systems must mark outputs in machine-readable form, and deployers must disclose deepfakes. The marking obligation for generative systems already on the market was given a four-month transition to 2 December 2026, while the other Article 50 obligations were not delayed. Non-compliance with transparency obligations can attract fines of up to €15 million or 3% of worldwide annual turnover, whichever is higher. The European Commission adopted final guidelines on Article 50 on 20 July 2026. These rules bind legitimate providers and deployers and are unlikely to be followed by criminals, so their fraud-prevention value is indirect, through provenance signals, platform enforcement and detector support. [Inference] [Not Delayed, Not Deferred: EU AI Act Transparency Obligations Are Now in Force +3](https://www.goodwinlaw.com/en/insights/publications/2026/08/alerts-technology-dpc-eu-ai-act-transparency-obligations-now-in-force)
- **GDPR:** Face and voice data used for unique identification are special-category biometric data requiring a lawful basis and safeguards.
- **UK:** The UK Fraud Strategy 2026 to 2029 identifies generative AI as an emerging challenge that lowers barriers to credible scams at scale, and it argues that financial institutions alone cannot keep pace. The mandatory reimbursement regime and the online safety framework for platforms complement the AI-specific rules. [ibtimes](https://www.ibtimes.co.uk/ai-driven-fraud-costs-uk-1-28-billion-1808188)

#### Cross-Border Considerations

Fraud rings and infrastructure are transnational. Evidence preservation, mutual legal assistance, platform cooperation and prompt freezing requests determine recovery. Laws differ on whether creating or using a deepfake is itself an offense, so charging often rests on the underlying fraud, identity or money laundering offense.

This is general information, and legal conclusions depend on jurisdiction and facts, so engage qualified counsel.

**Key Points**

- Regulators treat GenAI-enabled fraud as an extension of existing suspicious-activity, consumer-protection and payment-fraud frameworks.
- EU transparency duties target providers and deployers of AI systems, and they do not stop criminals from creating synthetic media.
- Liability for the victim's payment depends on the payment rail, the customer type and whether the transaction was authorized under local law.

### Common Pitfalls

- Treating detection software as authoritative. Detector outputs are probabilistic and degrade against new generators.
- Teaching staff to "spot the deepfake" instead of requiring independent verification.
- Relying on voice or face as the only factor for authentication or authorization.
- Testing liveness only against presentation attacks and ignoring injection attacks.
- Accepting documents, recordings or confirmations at face value in audits and investigations.
- Recording deepfake-enabled losses as credit losses or generic fraud without a flag, which hides trend data.
- Recognizing insurance or recovery receipts before the threshold is met, or ignoring voluntary-parting exclusions.
- Focusing on the media artifact and neglecting the payment trail, which is usually the best evidence and the best recovery lever.
- Collecting biometric data for verification without addressing privacy law and retention limits.
- Using vendor-reported statistics without checking methodology and definitions.

### Conclusion

Generative AI changes the economics of fraud by making convincing impersonation, fluent persuasion and fabricated evidence cheap, fast and scalable. Most schemes are familiar frauds delivered with a more credible face, voice or document, so the strongest defenses are procedural: independent verification of instructions, separation of duties, layered identity proofing that tests both presentation and injection attacks, and transaction controls that create time to catch errors. For accountants, the topic combines loss recognition and recovery accounting, classification and disclosure judgments, ICFR design for payment authorization, and skepticism about the authenticity of digital evidence. For forensic examiners, it requires preserving original media, authenticating content with multiple methods and disclosed error rates, reconstructing the instruction and payment timeline, and tracing funds quickly enough to support recovery. Reliable practice combines technical authentication with process controls and does not depend on any single detector or on human perception.

**Related Topics**

- Business email compromise and vendor impersonation controls
- Authorized push payment fraud and mule account networks
- Synthetic identity fraud and remote onboarding controls
- Biometric presentation attack detection and injection attack detection standards
- Content provenance, watermarking and digital media forensics
- Voice biometrics, contact-center fraud and caller authentication
- Fraudulent hiring, insider threat and remote-workforce identity assurance
- Social-engineering insurance coverage and policy wording
- Digital evidence authentication, admissibility and the liar's dividend
- Cryptocurrency tracing for investment and romance scams
- AI-washing and disclosure fraud
- Model risk management for fraud detection and identity verification models
- Biometric privacy and data protection compliance
- Suspicious activity reporting for AI-enabled typologies