## Insider Threat and Data Exfiltration


### Definition and Scope

An **insider** is a person with legitimate, trusted access to an organization's systems, data, facilities or authority. Employees, contractors, outsourced service staff, vendors, consultants, former employees whose access persists, and executives all qualify. An **insider threat** is the potential for that access to be used, intentionally or unintentionally, in ways that harm the organization. **Data exfiltration** is the unauthorized transfer of data out of the organization's control, by an insider or an outsider.

Two overlapping problem sets define the field:

- **Insider fraud and misappropriation:** theft of cash or assets, billing and payroll schemes, corruption and financial statement manipulation. This is the "occupational fraud" tradition of forensic accounting.
- **Insider data theft and sabotage:** exfiltration of trade secrets, customer records, financial data and credentials, and destruction or tampering with systems. This is the "insider risk" tradition of security.

They converge whenever stolen data is monetized through fraud, such as identity theft, account takeover, insider trading or extortion, and whenever fraud depends on abusing system access.

#### Insider Taxonomy

| Category | Description | Typical examples |
| --- | --- | --- |
| **Malicious insider** | Acts deliberately for gain, grievance, ideology or coercion. | Employee copies source code before joining a competitor, finance clerk creates a fictitious vendor. |
| **Negligent insider** | Causes harm through carelessness or policy violation, without intent. | Pastes confidential data into a public AI tool, emails a file to the wrong recipient, misconfigures cloud storage. |
| **Compromised insider (credential theft)** | A legitimate account is controlled by an outsider. | Phished or malware-stolen credentials, session hijacking, SIM swap, MFA fatigue approval. |
| **Collusive insider** | Cooperates with outside parties. | Support agent bribed to hand over customer data, an insider assisting a fraud ring. |
| **Third-party insider** | Contractor, vendor or outsourced staff with delegated access. | Outsourced call-center agent, managed service provider administrator. |
| **Fraudulent hire** | Obtains employment under a false identity or false pretenses to gain access. | Remote worker using a stolen identity to reach internal systems. |
| **Departing insider** | Employee leaving takes data, clients or intellectual property. | Salesperson exports a customer list before resignation. |

#### Data at Risk

- Customer personal and financial data (identifiers, account data, identity documents)
- Trade secrets, product designs, source code, models and algorithms
- Material non-public information (earnings, mergers and acquisitions, regulatory actions)
- Financial records, forecasts, pricing, vendor and bank details
- Authentication secrets (credentials, tokens, API keys, private keys)
- Legal and regulated information (privileged communications, health records)

**Key Points**

- Insider risk includes negligence and compromise, not only malice, and each needs different controls.
- Insiders already hold legitimate access, so perimeter controls alone are not enough. Detection depends on context, baselines and behavior.
- Exfiltration is often the middle step. The loss may arrive later as fraud, competitive harm, extortion or a trading profit.

### Why the Topic Matters for Accountants and Forensic Examiners

| Stakeholder | Exposure |
| --- | --- |
| **Finance and accounting functions** | Privileged access to ERP, treasury, payroll and vendor master data. Possession of material non-public information (MNPI). Most direct targets of insider fraud schemes. |
| **Auditors** | Assessing ITGCs (access to programs and data), management override, segregation of duties, completeness of fraud risk assessment. |
| **Forensic accountants and fraud examiners** | Reconstructing schemes, quantifying losses and trade-secret damages, tracing proceeds, supporting litigation and regulatory inquiries. |
| **Preparers of financial statements** | Loss contingencies, insurance recoveries, impairment of stolen intellectual property, disclosure of material cyber incidents. |
| **Compliance and legal** | Whistleblower protection, privacy law, breach notification, securities law, employment law. |
| **Audit committees and boards** | Oversight of the fraud risk program, investigations involving senior management, whistleblower channels. |

### Scale, Cost and Data Quality

Published statistics come from different populations and methods. Treat them as benchmarks, not forecasts.

**Occupational fraud (ACFE, Occupational Fraud 2026: A Report to the Nations).**

- The report analyzes cases from 143 countries, with a median loss per case of $104,000 and an average of $1,457,000, and estimates that organizations lose about 5% of revenue to fraud each year. The median fell from $145,000 in the 2024 edition. [acfe-mexico](https://www.acfe-mexico.com.mx/inicio/sitepad-data/uploads/2026/07/Reporte-a-las-Naciones-2026.pdf)[portebrown](https://blog.portebrown.com/new-report-sheds-light-on-recent-fraud-trends)
- The 2026 edition analyzes 2,402 cases investigated between January 2024 and September 2025, and tips detected 43% of frauds, nearly three times as many as the next method. [acfe](https://www.acfe.com/en-us/-/media/files/acfe/pdfs/rttn/2026/2026-report-to-the-nations.pdf)
- Asset misappropriation appeared in 90% of cases, and corruption appeared in 45% of cases with a median loss of $150,000. [it-online](https://it-online.co.za/?p=320501)
- Organizations with a formal reporting mechanism had a median loss of $100,000, versus $150,000 for those without one. Reporting has shifted from telephone hotlines toward email and web-based submissions. [whispli](https://www.whispli.com/blog/occupational-fraud-2026-acfe-report-to-the-nations-whistleblowing)[pulse](https://www.pulse.bot/finance/video/5-key-takeaways-from-occupational-fraud-2026-a-report-to-the-nations-82a00d29-879d-4a82-8e1a-fd382264bb8e/)
- The five controls associated with the largest reductions in median loss were management review (55%), proactive data monitoring and analysis (53%), a formal code of conduct (50%), surprise audits (50%) and one further control. [portebrown](https://blog.portebrown.com/new-report-sheds-light-on-recent-fraud-trends)
- The sample consists of cases investigated by Certified Fraud Examiners, so it reflects detected and investigated frauds only, and the figures are subject to selection bias.

**Insider risk cost (Ponemon Institute and DTEX, 2026 Cost of Insider Risks).**

- The average annual cost of insider risk reached $19.5 million in 2025, with 53% of incidents caused by negligent employees, 27% by malicious insiders and 20% by credential theft. [swif](https://www.swif.ai/blog/insider-threat-statistics)
- Per-incident costs were $747,107 for negligent events, $742,125 for malicious events and $842,462 for credential theft, and the average time to contain an incident fell to 67 days. [swif](https://www.swif.ai/blog/insider-threat-statistics)
- Incidents contained within 30 days cost an average of $14.2 million annually, compared with $21.9 million where containment took more than 90 days. [cfotech](https://cfotech.com.au/story/insider-risk-costs-soar-as-ai-reshapes-workplace-data)
- Shadow applications were the top driver of negligent incidents. [kiteworks](https://www.kiteworks.com/cybersecurity-risk-management/dtex-2026-insider-threat-report-data-security-compliance-findings/)
- The study is sponsored by a vendor of insider-risk software, and the sample consists of 354 organizations that had experienced material insider events. [Inference: vendor sponsorship and sample selection may bias estimates upward, and results do not generalize to all organizations.]

**Measurement problems common to both sources**

1. Many incidents are never detected, reported or labelled as insider-related.
2. Cost definitions vary (direct loss, investigation, legal, reputation, productivity).
3. Negligent and compromised events dominate frequency, while malicious events and executive-level fraud can dominate severity.
4. Survey respondents may not capture external fraud enabled by an insider.

### Conceptual Frameworks

#### Fraud Triangle, Fraud Diamond and MICE

- **Fraud triangle:** pressure (financial strain, performance targets), opportunity (weak controls, privileged access) and rationalization (self-justification, such as "I'm owed this").
- **Fraud diamond:** adds **capability**, meaning the position, skills and confidence needed to commit and conceal the act. Privileged IT and finance roles elevate capability.
- **MICE:** motivations for espionage-type insiders: money, ideology, coercion, ego.

#### Pathway Models

Insider-risk research describes a **pathway** from predisposition and stressors, through concerning behavior, to a precipitating event and then the act. Organizational responses to early signals (ignoring, escalating, supporting) influence whether the pathway continues. Programs therefore combine technical monitoring with HR, legal and employee-support processes.

#### Exfiltration Lifecycle

```mermaid
flowchart LR
    A["Motive and trigger: financial pressure, grievance, recruitment, job change, bribery"] --> B["Access and reconnaissance: legitimate permissions, privilege escalation, searching for valuable data"]
    B --> C["Collection and staging: bulk download, compress, rename, encrypt"]
    C --> D["Exfiltration: personal cloud, email, USB, print, repository push, network egress"]
    D --> E["Concealment: log deletion, timestamp changes, copying via notes or screenshots"]
    E --> F["Use or monetization: competitor, sale, extortion, insider trading, fraud"]
    F --> G["Detection: DLP alert, behavioral anomaly, tip, audit, third-party notice"]
```

### Insider Threat Typologies

| Typology | Mechanism | Forensic indicators |
| --- | --- | --- |
| **Trade-secret and IP theft** | Employee collects design documents, source code or models, often before resigning or while planning a competing venture. | Bulk access outside normal duties, uploads to personal cloud accounts, repeated copying across devices, communications with a competitor, resignation closely following activity. |
| **Customer data theft for sale or extortion** | Insider extracts customer records for criminals, who use them for social engineering or sell them. | Support-system lookups unrelated to tickets, high-volume record views, access from unusual locations, unexplained income. |
| **Bribed or recruited insiders** | Criminals pay staff, especially low-paid outsourced agents, to supply data or take actions. | Access patterns following a template across several agents, correlation of lookups with later account-takeover attempts. |
| **MNPI leakage and insider trading** | Finance or legal staff, or their tippees, trade ahead of announcements. | Access to draft earnings or deal files followed by trades in the same securities, connections between tipper and tippee. |
| **Vendor master and payment manipulation** | Insider with access creates fictitious vendors, changes bank details, or approves payments for personal benefit. | Vendor bank details matching employee data, sequential invoices below approval limits, payments to new vendors without purchase orders. |
| **Payroll and expense fraud** | Ghost employees, inflated expense claims, falsified receipts. | Employees without HR records, shared bank accounts, duplicate or altered receipts. |
| **Privileged IT abuse and sabotage** | Administrator copies data, creates backdoor accounts, or destroys data before or after departure. | Account creation outside change process, disabled logging, scheduled tasks with delayed execution. |
| **Compromised credentials** | Outsider uses valid credentials from phishing, infostealer malware or session theft. | Impossible travel, new device and location, atypical access hours, MFA reset followed by sensitive access. |
| **Negligent leakage and shadow IT or AI** | Employees move data into unsanctioned applications or public AI tools, or misdirect files. | Uploads of source code or customer data to public AI services, personal email forwarding, unmanaged file sharing. |
| **Third-party and outsourced access** | Contractor staff or vendors exceed scope, or are targeted by criminals. | Shared accounts, excessive entitlements, offshore access to production data. |
| **Fraudulent hire** | A worker with a false identity obtains access, sometimes through deepfake interviews. | Identity inconsistencies, laptop shipped to different address, remote-access tools. |
| **Departing-employee client or data diversion** | Sales or relationship staff export client lists and contacts before leaving. | CRM exports, forwarded emails, contact sync to personal devices. |

#### Exfiltration Channels

| Channel | Method | Typical telemetry |
| --- | --- | --- |
| **Email** | Send or auto-forward to personal addresses, attachments, encrypted archives | Mail gateway logs, mailbox rules, DLP |
| **Personal cloud storage and sync** | Upload to consumer storage, sync folders, personal cloud projects | Web proxy and CASB logs, endpoint events, cloud audit logs |
| **Removable media** | USB drives, external disks, phones as storage | Endpoint device-control logs, operating-system artifacts |
| **Printing, photographing, screenshots** | Physical copies or photographs of screens | Print logs, badge data, screen-capture detection |
| **Code repositories** | Pushing to a personal remote, cloning large repositories | Repository audit logs, network logs |
| **Bulk export from SaaS and databases** | Report exports, API calls, query dumps | Application audit logs, database activity monitoring |
| **Network protocols** | Encrypted web traffic, file transfer, DNS tunneling | Network monitoring, egress filtering |
| **Messaging and collaboration apps** | Personal messaging, screen sharing | Collaboration platform logs, endpoint events |
| **Generative AI tools** | Pasting or uploading sensitive content to public AI services | Proxy and CASB logs, browser extensions, AI usage policies |
| **Concealment techniques** | Renaming files, converting formats, copying content into note-taking apps, archiving with passwords | File-type mismatches, unusual application use |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img" aria-label="Data egress channels and control points (svg_diagram)">
<title>Data Egress Channels and Control Points (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Data Egress Channels and Control Points (svg_diagram)</text>
<rect x="20" y="150" width="150" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="188" text-anchor="middle" font-size="13" fill="currentColor">Sensitive data</text>
<text x="95" y="206" text-anchor="middle" font-size="11" fill="currentColor">ERP, CRM, repos,</text>
<text x="95" y="222" text-anchor="middle" font-size="11" fill="currentColor">file shares, SaaS</text>
<rect x="250" y="150" width="150" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="325" y="188" text-anchor="middle" font-size="13" fill="currentColor">User endpoint</text>
<text x="325" y="206" text-anchor="middle" font-size="11" fill="currentColor">and session with</text>
<text x="325" y="222" text-anchor="middle" font-size="11" fill="currentColor">legitimate access</text>
<line x1="171" y1="200" x2="249" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<rect x="520" y="40" width="150" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="595" y="64" text-anchor="middle" font-size="11" fill="currentColor">Email to personal account</text>
<rect x="520" y="100" width="150" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="595" y="124" text-anchor="middle" font-size="11" fill="currentColor">Personal cloud sync</text>
<rect x="520" y="160" width="150" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="595" y="184" text-anchor="middle" font-size="11" fill="currentColor">USB and external drives</text>
<rect x="520" y="220" width="150" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="595" y="244" text-anchor="middle" font-size="11" fill="currentColor">Print, photo, screenshot</text>
<rect x="520" y="280" width="150" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="595" y="304" text-anchor="middle" font-size="11" fill="currentColor">Repo push, tunneling</text>
<line x1="401" y1="200" x2="519" y2="60" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="401" y1="200" x2="519" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="401" y1="200" x2="519" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="401" y1="200" x2="519" y2="240" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="401" y1="200" x2="519" y2="300" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<rect x="720" y="40" width="160" height="280" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="800" y="165" text-anchor="middle" font-size="13" fill="currentColor">Outside the</text>
<text x="800" y="183" text-anchor="middle" font-size="13" fill="currentColor">organization</text>
<text x="800" y="208" text-anchor="middle" font-size="11" fill="currentColor">competitor, buyer,</text>
<text x="800" y="224" text-anchor="middle" font-size="11" fill="currentColor">personal account</text>
<line x1="671" y1="60" x2="719" y2="60" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="671" y1="120" x2="719" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="671" y1="180" x2="719" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="671" y1="240" x2="719" y2="240" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<line x1="671" y1="300" x2="719" y2="300" stroke="currentColor" stroke-width="2" marker-end="url(#ins-arrow)" />
<text x="95" y="275" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">1</text>
<text x="325" y="275" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">2</text>
<text x="595" y="345" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">3</text>
<text x="40" y="378" font-size="12" fill="currentColor">1 Access governance: classification, least privilege, privileged access management, application and database audit logs</text>
<text x="40" y="398" font-size="12" fill="currentColor">2 Endpoint controls: endpoint DLP, EDR, USB control, session and activity monitoring</text>
<text x="40" y="418" font-size="12" fill="currentColor">3 Egress controls: email DLP, CASB and web proxy, network monitoring, repository monitoring</text>
</svg>

### Case Patterns

- **Google AI trade secrets (Linwei Ding):** A federal jury convicted Ding on seven counts of economic espionage and seven counts of theft of trade secrets after an 11-day trial. Prosecutors said that between May 2022 and April 2023 he took more than two thousand pages of confidential information from Google's network and uploaded it to a personal cloud account, then downloaded the material to his own computer in December 2023, shortly before resigning. The case is described as the first conviction on AI-related economic espionage charges. Each economic espionage count carries up to 15 years in prison and a $5 million fine, and each trade-secret count up to 10 years. The case illustrates a departing-employee pattern: staged collection over months, cloud upload, outside business plans and a resignation that follows the copying. [Watch CBS News +3](https://www.cbsnews.com/sanfrancisco/news/former-google-engineer-linwei-ding-found-guilty-stealing-ai-secrets-chinese-firms/)
- **Coinbase insider-assisted data theft (2025):** In a May 2025 filing, Coinbase said criminals bribed offshore customer-service representatives to obtain user data, and estimated costs for remediation and voluntary customer reimbursements at between $180 million and $400 million. Stolen data included names, addresses, contact details, masked identifiers, government ID images and account data, and the company said it increased investment in insider-threat detection. Reporting linked the scheme to agents at an outsourcing firm earning low wages, and the stolen data was reportedly used to impersonate company staff. The case shows bribed third-party insiders, data exfiltration enabling downstream social-engineering fraud, and a loss estimated as a range because the final cost was uncertain. A later report said Coinbase confirmed a separate insider incident in which a contractor accessed data on roughly 30 customers without authorization. [Coinbase estimates $180M to $400M in costs tied to customer data breach: filing +3](https://www.theblock.co/amp/post/354479/coinbase-estimates-180m-to-400m-in-costs-tied-to-customer-data-breach-filing)
- **Block (Cash App) former employee (2022 disclosure):** The company disclosed that a former employee had downloaded internal reports containing information on millions of customers after their employment ended. The case highlights access that persisted or was misused around departure and the regulatory disclosure that followed.
- **Waymo v. Uber (2017 to 2018):** A former engineer downloaded thousands of files before leaving to found a self-driving venture that was later acquired. The civil case settled with an equity payment, and the engineer was later criminally convicted. It is a standard example of departing-employee IP theft and acquirer exposure through acquired talent.
- **Generative AI leakage (2023):** Reports described engineers at a large manufacturer pasting proprietary source code into a public AI chatbot, prompting restrictions on such tools. It illustrates negligent exfiltration through unsanctioned tools. [Unverified: the reported details come from media accounts.]
- **Fraudulent remote hiring:** US enforcement actions describe operatives who use false or stolen identities to obtain remote jobs, gain internal access and divert pay, sometimes with synthetic media in interviews. It is an insider-threat variant in which the "insider" is deceptive from the start.

### Behavioral and Financial Red Flags

Behavioral and financial indicators help prioritize reviews. They are not evidence of wrongdoing, and many have innocent explanations.

| Category | Examples |
| --- | --- |
| **Behavioral (fraud examiner view)** | Living beyond known means, personal financial difficulties, close association with a vendor or customer, control issues or reluctance to share duties, refusal to take leave, unusual irritability or defensiveness, a "wheeler-dealer" attitude. |
| **Workplace and HR** | Resignation or termination notice, performance disputes, disciplinary action, demotion, a known job offer from a competitor, policy violations. |
| **Access and technical** | Access to data outside role, off-hours bulk activity, new use of personal storage or devices, attempts to disable monitoring, use of anonymizing tools, repeated access-denied events followed by workarounds. |
| **Financial** | Unexplained wealth, large new debts or gambling losses, payments from unknown sources, vendor or customer payments tied to personal accounts. |
| **Relationship** | Contact with competitors, sharing credentials, unusual collaboration with external parties. |

Programs must apply these indicators fairly and consistently, avoid profiling on protected characteristics, comply with privacy and employment law, and use human review before any adverse action.

### Detection and Prevention Architecture

#### Control Layers

| Layer | Controls | What it counters | Limits |
| --- | --- | --- | --- |
| **Access governance** | Role-based access, least privilege, periodic access recertification, just-in-time privileged access, segregation of duties, timely revocation at transfer and exit. | Excess access, privilege abuse, fraud schemes needing conflicting roles. | Entitlements drift, and emergency access and shared accounts weaken enforcement. |
| **Data classification and inventory** | Labelling, discovery of sensitive data, data maps, retention limits. | Not knowing what was taken, uncontrolled copies. | Labeling is often incomplete. |
| **Endpoint DLP and EDR** | Monitor and block copying to removable media, uploads, printing, screen capture, unusual process behavior. | Endpoint-level exfiltration, malware-assisted theft. | Can be bypassed through unmanaged devices and photographs of screens. |
| **Network, web and cloud controls** | Secure web gateway, CASB, email DLP, egress filtering, DNS monitoring, controls on personal cloud accounts and public AI services. | Cloud and email exfiltration, shadow IT. | Encrypted traffic and sanctioned platforms with personal tenants complicate inspection. |
| **Application and database monitoring** | Audit logs for SaaS exports, database activity monitoring, repository monitoring, API rate limits. | Bulk export, data scraping by authorized users. | Log volume and baselining effort. |
| **User and entity behavior analytics (UEBA)** | Baselines and anomaly scoring across access, volume, time and peer behavior. | Behavior that is allowed individually but unusual in combination. | Base-rate problem and false positives (see below). |
| **Honeytokens and canaries** | Decoy files, records, credentials and database entries that trigger alerts when touched. | Reconnaissance and unauthorized browsing. | Only detect users who touch the decoys. |
| **Offboarding and transfer controls** | Same-day access revocation, device return and imaging, exit reminders of confidentiality duties, review of recent activity for leavers. | Departing-employee theft. | Requires timely HR and IT coordination. |
| **Financial controls** | Dual approval for vendor changes, vendor master change review, payment-run review, mandatory leave, job rotation, surprise audits, exception analytics, bank-detail verification. | Billing, payroll and payment fraud. | Collusion and management override can defeat segregation. |
| **Third-party controls** | Vendor access reviews, contractual security and monitoring terms, tiered access for outsourced agents, session recording, background checks. | Bribed or careless outsourced insiders. | Limited visibility into vendor workforce. |
| **Reporting channels** | Anonymous hotline and web portal, anti-retaliation policy, case management, awareness training. | Detects what technology misses. | Needs trust and visible follow-through. |
| **Insider risk program** | Cross-functional team (HR, legal, security, finance, compliance), documented triage and escalation, privacy review, metrics. | Fragmented ownership. | Needs sustained executive support. |

**Key Points**

- Tips are the most common detection channel for occupational fraud, so a trusted reporting channel is among the most cost-effective controls.
- Technical monitoring is more effective when tied to HR events (resignation, role change, disciplinary action) and to data classification.
- Segregation of duties and ERP access reviews are core financial-reporting controls and also fraud controls.

#### Anomaly Scoring

For a metric such as files downloaded per day, activity is often skewed, so robust statistics are used. The **modified z-score** uses the median $\tilde{x}$ and the median absolute deviation (MAD):

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$$

Values above about 3.5 are a common outlier threshold. [Inference: the right threshold depends on the metric and population.]

**Example**

A peer group downloads a median of 70 files per day with a MAD of 25. One user downloads 900 files.

$$M = \frac{0.6745 \times (900 - 70)}{25} = 22.4$$

**Output**

The score of 22.4 is far above the 3.5 threshold, so the activity is flagged for review. It is not proof of misconduct, since a legitimate migration, audit request or new role could explain it.

#### Risk Scoring with Time Decay

Combining weak signals into a composite score, with recent events weighted more heavily:

$$R = \sum_{i} w_i \, e^{-\lambda t_i}$$

where $w_i$ is the weight of event $i$, $t_i$ is its age in days, and $\lambda$ is the decay rate.

```python
import math

events = [
    ("resignation_submitted", 20, 5),
    ("after_hours_bulk_download", 30, 2),
    ("personal_cloud_upload", 40, 1),
    ("usb_copy", 25, 10),
]
lam = 0.1          # decay per day
threshold = 75     # illustrative escalation threshold

total = 0.0
for name, weight, age_days in events:
    score = weight * math.exp(-lam * age_days)
    total += score
    print(f"{name}: weight={weight} age_days={age_days} score={score:.2f}")

print(f"total={total:.2f} escalate={total >= threshold}")
```

**Output**

```text
resignation_submitted: weight=20 age_days=5 score=12.13
after_hours_bulk_download: weight=30 age_days=2 score=24.56
personal_cloud_upload: weight=40 age_days=1 score=36.19
usb_copy: weight=25 age_days=10 score=9.20
total=82.08 escalate=True
```

Weights, decay and thresholds must be calibrated on the organization's own data, validated against known cases, and used to prioritize human review and not to make decisions automatically.

#### The Base-Rate Problem

Because true malicious insiders are rare, even an accurate detector produces mostly false alerts. With prevalence $p$, sensitivity $s$ and false-positive rate $f$, the share of alerts that are real (positive predictive value) is:

$$\text{PPV} = \frac{s \cdot p}{s \cdot p + f \cdot (1-p)}$$

**Example**

Assume 0.1% of users are acting maliciously in a period ($p = 0.001$), the detector catches 80% of them ($s = 0.80$), and it falsely flags 2% of everyone else ($f = 0.02$).

$$\text{PPV} = \frac{0.80 \times 0.001}{0.80 \times 0.001 + 0.02 \times 0.999} = 0.0385$$

**Output**

Only about 3.85% of alerts are real. For 10,000 users, about 10 are malicious, the detector finds 8, and it also raises about 200 false alerts, so roughly 208 alerts yield 8 true positives. Triage must therefore use context (role, HR events, data sensitivity, corroborating signals) and a tiered workflow so analysts are not overwhelmed.

### Forensic Investigation Methodology

```mermaid
flowchart TD
    A["Trigger: alert, tip, audit finding, HR event, third-party notice"] --> B["Triage with counsel: scope, legal basis, privacy limits, need-to-know"]
    B --> C["Preserve: legal hold, forensic images, log exports, account controls without tipping off"]
    C --> D["Acquire data: endpoint, cloud and SaaS audit logs, email, network, DLP, HR, badge, financial records"]
    D --> E["Reconstruct timeline: access, collection, staging, exfiltration, concealment"]
    E --> F["Identify what was taken: hash matching, classification, trade-secret and regulated-data analysis"]
    F --> G["Follow the money: recipients, competitors, proceeds, lifestyle, related accounts"]
    G --> H["Interview witnesses, then subject, with counsel guidance"]
    H --> I["Quantify loss and damages, assess control failures"]
    I --> J["Remediate and pursue remedies: access removal, injunctions, referral, disclosure analysis, report"]
```

#### Governance, Privilege and Privacy

- **Counsel direction:** investigations that may lead to litigation are typically structured under counsel to protect privilege.
- **Legal basis and proportionality:** employee monitoring and device inspection are limited by privacy and employment law, works-council and consent requirements, and policy notice. Monitoring of personal devices is more restricted than monitoring of corporate systems.
- **Need-to-know:** restrict knowledge of the inquiry to avoid tipping off a suspect or damaging reputations.
- **Protected activity:** distinguish exfiltration from legally protected whistleblowing. Confidentiality agreements cannot lawfully block reports to regulators, and trade-secret law provides immunity for certain confidential disclosures to government officials or attorneys.
- **Consistency:** apply the same procedures to comparable cases to reduce discrimination and retaliation claims.

#### Evidence Sources

- Forensic images of laptops, desktops and mobile devices, and memory captures where relevant
- Cloud and SaaS audit logs (email, file storage, collaboration, CRM, ERP, source control)
- Identity provider logs (sign-ins, MFA events, device registrations)
- Endpoint detection, DLP and proxy logs, firewall and DNS logs
- Email content and metadata, mailbox rules and forwarding settings
- HR records (notice dates, role changes, disciplinary history), badge and physical access records, print logs
- Financial records (payments, vendor changes, expense reports) and, where lawful, personal financial information obtained through legal process
- Communications with outside parties, including competitors and recruiters

Log retention can be short, so collection must start early.

#### Endpoint Artifacts (Examples)

Artifacts vary by operating system and version, and examiners should validate with current tooling.

| Question | Example Windows artifacts |
| --- | --- |
| Was a USB device connected? | Registry USB device keys, setup logs, mounted-device records, shell and link-file traces |
| Which files were opened or copied? | Link (LNK) files, jump lists, ShellBags, recent-file lists, Master File Table and journal records |
| Which applications ran? | Prefetch, Amcache, process execution logs |
| Was data uploaded? | Browser history and cache, sync-client databases and logs, cloud audit logs |
| Was anything deleted or hidden? | Recycle Bin, journal records, volume shadow copies, secure-deletion tool traces |
| Was evidence tampered with? | Timestamp inconsistencies between standard-information and file-name attributes, security log clearing events |

macOS and mobile devices have their own artifact sets, such as filesystem event logs and unified logs.

#### Timeline and Data-at-Risk Analysis

Build a **super-timeline** that merges endpoint events, cloud audit logs, network flows, HR events and communications. Then answer:

1. **What was accessed or copied?** Match file hashes and names to the data inventory and classification labels.
2. **Where did it go?** Identify destinations (accounts, devices, recipients).
3. **Who had it afterwards?** Determine whether the material reached a competitor, buyer or other third party.
4. **What law applies?** Personal data (breach notification), trade secrets (secrecy measures, economic value), securities information (MNPI), or privileged material.

#### Analytics and SQL Examples

Table and column names are illustrative. Adapt syntax to your database platform.

```sql
-- 1. Segregation-of-duties conflict: active users who can both maintain vendors and approve payments
SELECT u.user_id, u.user_name
FROM users u
JOIN user_roles r1 ON r1.user_id = u.user_id AND r1.role_name = 'VENDOR_MASTER_MAINTAIN'
JOIN user_roles r2 ON r2.user_id = u.user_id AND r2.role_name = 'PAYMENT_APPROVE'
WHERE u.status = 'ACTIVE';
```

```sql
-- 2. Departing employees with sensitive-channel transfers in the 30 days before notice through exit
SELECT h.employee_id,
       h.notice_date,
       h.termination_date,
       COUNT(*)                        AS dlp_events,
       COUNT(DISTINCT d.channel)       AS channels,
       SUM(d.bytes_transferred)        AS total_bytes
FROM hr_departures h
JOIN dlp_events d
  ON d.employee_id = h.employee_id
 AND d.event_ts BETWEEN h.notice_date - INTERVAL '30 days' AND h.termination_date
WHERE d.channel IN ('PERSONAL_CLOUD', 'USB', 'PERSONAL_EMAIL', 'PRINT')
GROUP BY h.employee_id, h.notice_date, h.termination_date
HAVING SUM(d.bytes_transferred) > 500 * 1024 * 1024
ORDER BY total_bytes DESC;
```

```sql
-- 3. Recent SaaS exports far above each user's own median daily volume
WITH daily AS (
    SELECT user_id,
           CAST(export_ts AS DATE) AS export_date,
           SUM(record_count)       AS records
    FROM saas_export_log
    WHERE export_ts >= CURRENT_DATE - INTERVAL '90 days'
    GROUP BY user_id, CAST(export_ts AS DATE)
),
baseline AS (
    SELECT user_id,
           PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY records) AS median_records
    FROM daily
    WHERE export_date < CURRENT_DATE - INTERVAL '7 days'
    GROUP BY user_id
)
SELECT d.user_id,
       d.export_date,
       d.records,
       b.median_records,
       d.records / NULLIF(b.median_records, 0) AS ratio
FROM daily d
JOIN baseline b ON b.user_id = d.user_id
WHERE d.export_date >= CURRENT_DATE - INTERVAL '7 days'
  AND d.records >= 10 * b.median_records
  AND d.records >= 5000
ORDER BY ratio DESC;
```

The third query cannot score users who lack baseline history, so new accounts need a separate peer-based rule.

#### Following the Money

Insider data theft and insider fraud both produce financial traces:

- payments from competitors, buyers, recruiters or criminal intermediaries
- unexplained deposits, cash activity, cryptocurrency transfers and new accounts
- lifestyle and net-worth analysis comparing known income with spending and asset growth
- vendor or customer relationships linked to the employee (shared addresses, phone numbers, bank accounts, ownership)
- trading records that follow access to MNPI

#### Interviews

Interview witnesses and peers before the subject, document the sequence and avoid leading questions. Counsel should advise on corporate-representation warnings and on employee rights that vary by jurisdiction. Preserve notes, and avoid threats or inducements.

#### Remedies and Referral

Typical options include revoking access, demanding return and certification of deletion, forensic protocols with a neutral examiner for personal devices, temporary restraining orders or injunctions, civil claims, and referral to law enforcement. The choice depends on the evidence, the value of the data, jurisdiction and the risk of further disclosure.

### Financial Data and Material Non-Public Information

Finance and legal staff see earnings drafts, forecasts, merger plans and regulatory matters before the market does. Insider trading liability can arise for the insider and for tippees who trade on the information.

**Controls**

- restricted lists and pre-clearance of employee trades
- blackout windows around earnings and transactions
- access logging and need-to-know restriction on draft disclosures and deal rooms
- watermarking of drafts
- communications surveillance and trade surveillance

**Forensic analysis**

- correlate access logs for sensitive files with trading records, including accounts of relatives and associates
- test for abnormal trading ahead of announcements using event-study methods
- examine communications between tipper and tippee and the timing of contacts and trades

### Accounting and Financial Reporting Treatment

#### Loss from Insider Fraud and Misappropriation

When an employee steals cash or assets, the entity derecognizes the asset and records a loss. Costs of investigation, legal fees and remediation are expensed as incurred. Restitution from the perpetrator is a gain contingency and is recognized only when realization is assured (or virtually certain under IAS 37). Insurance recoveries follow the thresholds below. Management also evaluates whether the scheme indicates a deficiency in internal control over financial reporting, and fraud involving senior management triggers communication with the audit committee and the auditor.

#### Loss Contingencies from Insider-Enabled Data Breaches

A breach that follows exfiltration produces investigation, notification, customer reimbursement, regulatory and litigation costs. Under **US GAAP (ASC 450-20)** a loss is accrued when probable and reasonably estimable. If a range of loss is estimable and no amount in the range is a better estimate, the **minimum** is accrued and the range is disclosed. Under **IAS 37**, the provision is the best estimate, and where the range is continuous and each point is equally likely, the **midpoint** is used.

**Example**

An entity estimates the probable loss from an insider-enabled breach at between $40 million and $100 million with no best estimate. A cyber policy has a $1 million retention and a $25 million limit, and recovery is probable.

| Step | US GAAP | IFRS |
| --- | --- | --- |
| Liability recognized | $40 million (low end of range) | $70 million (midpoint of continuous range) |
| Additional disclosure | Reasonably possible additional loss up to $60 million | Range and uncertainties |
| Insurance recovery recognized | Lesser of loss recognized less retention and policy limit: $25 million (probable) | $25 million only if virtually certain |
| Net charge to P&L | $40 million − $25 million = $15 million | $70 million − $25 million = $45 million |

Entries (US GAAP):

1. Dr Loss from data breach 40,000,000; Cr Accrued liability 40,000,000
2. Dr Insurance receivable 25,000,000; Cr Loss from data breach 25,000,000

**Output**

The balance sheet shows a $40 million liability and a $25 million receivable. Netting is generally not permitted, so the receivable is not offset against the liability unless the offsetting criteria are met. A public company that discloses a range, as Coinbase did when it estimated $180 million to $400 million, signals that no best estimate exists and updates the range as facts develop.

#### Other Reporting Considerations

- **Material cyber incidents (US registrants):** Form 8-K Item 1.05 requires disclosure of a material cybersecurity incident within four business days after the registrant determines it is material, and annual reports must describe cybersecurity risk management and governance. An insider-enabled incident can qualify. Materiality is a judgment that considers quantitative and qualitative factors.
- **Impairment:** Theft of intellectual property may indicate impairment of related intangible assets, in-process research or goodwill if cash-flow expectations fall, so test under IAS 36 or ASC 350 and ASC 360.
- **Capital versus expense:** Costs to remediate and improve security are generally expensed unless they create or enhance a recognizable asset, and this is a policy judgment.
- **Subsequent events:** A discovered fraud or exfiltration after period end may be an adjusting event if it provides evidence of conditions at the balance sheet date.
- **ICFR:** Access controls over financial systems (ITGCs), segregation of duties, privileged-user monitoring and management review of journal entries are core to SOX 404. Weaknesses can be significant deficiencies or material weaknesses if there is a reasonable possibility of a material misstatement.
- **Auditor responsibilities:** Auditors consider fraud risk factors, test journal entries and management override, and communicate fraud involving management to those charged with governance.

#### Damages in Trade-Secret Matters

Under the US Defend Trade Secrets Act, remedies include damages for actual loss, damages for unjust enrichment not already captured in actual loss, or a reasonable royalty in lieu of those measures, with exemplary damages of up to two times the damages award for willful and malicious misappropriation and attorney's fees in some cases.

**Example**

A plaintiff lost $3.0 million of profit over two years from customers diverted by a competitor using stolen secrets. The competitor avoided $12.0 million of development cost by using the secrets.

| Component | Amount |
| --- | --- |
| Actual loss (lost profits) | $3.0 million |
| Unjust enrichment not already counted (avoided development cost) | $12.0 million |
| Compensatory subtotal | $15.0 million |
| Exemplary damages (up to 2× if willful and malicious) | up to $30.0 million |
| Maximum exposure before fees and interest | up to $45.0 million |

**Output**

The maximum is illustrative. Courts scrutinize double counting, causation, apportionment between the secret and the defendant's own contributions, and the head-start period, so an expert must support each component. Reasonable-royalty and avoided-cost methods are common where lost profits are hard to prove.

### Legal and Regulatory Landscape

#### United States

- **Economic Espionage Act (18 U.S.C. §§1831, 1832):** §1831 covers theft of trade secrets to benefit a foreign government, and §1832 covers commercial trade-secret theft. The Ding verdict was under both sections. [cybersecuritynews](https://cybersecuritynews.com/ex-google-engineer-convicted/)
- **Defend Trade Secrets Act (18 U.S.C. §1836):** civil action for trade-secret misappropriation, including seizure in extraordinary circumstances. Section 1833(b) grants immunity for certain confidential disclosures to government officials or attorneys, and employers must give notice of that immunity in agreements to claim exemplary damages and fees.
- **Computer Fraud and Abuse Act (18 U.S.C. §1030):** In *Van Buren v. United States* (2021) the Supreme Court read "exceeds authorized access" narrowly, so misusing data that the user is entitled to access for an improper purpose generally falls outside that clause. Insider cases with authorized access are therefore often charged under trade-secret, wire-fraud or other statutes.
- **Wire fraud and bank fraud (18 U.S.C. §§1343, 1344):** used where schemes use electronic communications or target financial institutions.
- **Securities law:** Section 10(b) and Rule 10b-5 (insider trading under classical and misappropriation theories), Regulation S-P for customer information, SOX (internal controls, whistleblower protection, document destruction).
- **Whistleblower rules:** SEC Rule 21F-17 prohibits actions that impede communications with the SEC, and confidentiality agreements must not do so. Dodd-Frank retaliation protection has conditions on reporting to the SEC.
- **Privacy and breach notification:** State breach-notification laws, Gramm-Leach-Bliley, HIPAA and sector rules.
- **Restrictive covenants:** Enforceability of non-competes and non-solicits is mainly a matter of state law. [Unverified: the federal non-compete rule was set aside by a court in 2024, so confirm its current status and applicable state law.]

#### European Union and United Kingdom

- **GDPR:** security of processing (Article 32), breach notification to the supervisory authority within 72 hours (Article 33) and to individuals where risk is high (Article 34). Employee monitoring must meet lawfulness, transparency and proportionality requirements, and may require a data protection impact assessment.
- **EU Trade Secrets Directive (2016/943)** and national implementations. In the UK, the Trade Secrets (Enforcement) Regulations 2018 and common-law confidentiality.
- **EU Whistleblower Directive (2019/1937):** protects reporting persons, which constrains retaliation after disclosures.
- **DORA and NIS2:** ICT risk management obligations for financial entities and essential services, including access control and incident reporting.
- **UK criminal law:** Computer Misuse Act 1990, Fraud Act 2006, Bribery Act 2010, and Data Protection Act 2018 section 170 (unlawfully obtaining personal data), which can apply to employees.

#### Employee Monitoring and Cross-Border Issues

Monitoring programs must address notice, consent, works-council consultation (where applicable), data minimization and retention. Transfers of employee data across borders for investigations may need transfer mechanisms. Local rules differ widely, so counsel should review the program in each jurisdiction. [Unverified: state-level US monitoring notice laws vary and change.]

This is general information, and legal conclusions depend on jurisdiction and facts, so engage qualified counsel.

**Key Points**

- Trade-secret and espionage statutes, securities law, privacy law and employment law all apply, and they pull in different directions on monitoring and disclosure.
- Whistleblower protections limit how confidentiality terms and investigations can treat employees who report to regulators.
- The CFAA's narrow reading of "exceeds authorized access" means insider theft by authorized users is often prosecuted on other theories.

### Internal Controls and Governance

| COSO component | Insider-risk examples |
| --- | --- |
| **Control environment** | Tone from the top on ethics, code of conduct, clear consequences, board and audit committee oversight of insider risk. |
| **Risk assessment** | Inventory of critical data and privileged roles, scenario analysis (departing employee, bribed agent, compromised administrator), fraud risk assessment, third-party risk. |
| **Control activities** | Access reviews, segregation of duties, dual approval for vendor and bank-detail changes, DLP, privileged-access management, offboarding procedures, change management. |
| **Information and communication** | Training, policy acknowledgment, reporting channels, escalation procedures, communication with HR and legal. |
| **Monitoring** | UEBA and log review, management review, surprise audits, internal audit testing, program metrics, post-incident lessons. |

**Program metrics:**

- time to detect and time to contain
- share of alerts that are true positives and analyst workload
- completion rate of access recertifications and offboarding checklists
- proportion of sensitive data classified and covered by DLP
- number of tips, time to triage them, and outcomes
- number of SoD conflicts open and age of exceptions
- results of simulated insider scenarios (red-team or tabletop exercises)

For third-party insiders, require contractual security obligations, background screening standards, least-privilege access, session recording for high-risk access, and the right to audit.

### Common Pitfalls

- Treating insider risk as only a malicious-employee problem and neglecting negligence and compromised credentials.
- Relying on technology without a reporting channel, even though tips are the most common way fraud is found.
- Deploying monitoring without privacy review, notice and proportionality assessments.
- Acting on raw alerts without context, which produces false accusations and wastes analyst time given the base-rate problem.
- Delaying evidence preservation until after the employee has left, when logs, devices and cloud data may be gone.
- Alerting the suspect through access changes, device recalls or HR actions before evidence is secured.
- Failing to distinguish protected whistleblowing from exfiltration.
- Overlooking contractors, outsourced agents and service-provider accounts.
- Granting excessive privileges through role creep and leaving access in place after transfers.
- Quantifying only direct loss and ignoring investigation costs, notification, reimbursement and impairment, or double counting damages components.
- Netting insurance receivables against liabilities or recognizing recoveries before the recognition threshold is met.
- Treating a data breach disclosure range as a precise estimate.

### Conclusion

Insider threats combine three problems: trusted access, human motivation and the speed of digital data movement. The cost data show that negligent and compromised insiders are the most frequent, while malicious insiders and senior perpetrators cause severe and sometimes strategic losses, and that faster containment lowers cost. Effective programs combine access governance, data classification, endpoint and cloud monitoring, financial controls such as segregation of duties and surprise audits, and a trusted reporting channel, all governed by privacy and employment law. For accountants, the topic joins fraud examination, ITGCs and ICFR, loss-contingency and insurance accounting, impairment, disclosure and damages measurement. For forensic examiners, it requires early preservation, counsel-directed investigations, timeline reconstruction across endpoint and cloud sources, identification of what was taken, tracing of proceeds, and defensible quantification. Sound practice treats alerts as leads that need context, applies consistent and lawful procedures, and documents methods so that findings withstand challenge.

**Related Topics**

- Occupational fraud schemes and the fraud tree
- Segregation of duties and ERP access governance
- Data loss prevention, CASB and user behavior analytics
- Privileged access management and just-in-time access
- Third-party and outsourced workforce risk
- Whistleblower programs, anti-retaliation and SEC Rule 21F-17
- Trade secret law, damages and the Defend Trade Secrets Act
- Insider trading, MNPI controls and trade surveillance
- Digital forensics for endpoints, cloud and SaaS logs
- Employee monitoring law and privacy impact assessments
- ASC 450 and IAS 37 loss contingencies, insurance recoveries
- SEC cybersecurity incident disclosure and materiality assessment
- Shadow IT, shadow AI and data governance
- Fraudulent hires and synthetic identity in remote workforces