## Security Awareness and Culture


### Overview

**Security awareness** is the degree to which people in and around an organization understand cyber and information risks and know what is expected of them. **Security culture** is the set of shared values, norms, and habits that determine how people actually behave around security when nobody is watching. Awareness is a *knowledge* outcome, behavior is an *action* outcome, and culture is the *collective, self-reinforcing default* that results when secure behavior is normal, easy, and rewarded.

The modern discipline is often called **human risk management (HRM)**: identifying where human behavior creates risk, applying targeted interventions (training, nudges, process and tooling changes), and measuring behavior rather than attendance. Awareness is one layer in a defense-in-depth strategy. It does not replace technical controls such as multi-factor authentication, email filtering, endpoint protection, least privilege, and monitoring. It reduces the number of incidents that reach those controls and improves detection and reporting when they do.

In a digital maturity context, security awareness evolves from an annual compliance video into a continuous, data-driven, behavior-focused capability that is integrated with onboarding, product design, leadership practice, and incident response.

### Awareness, Training and Education

| Level | Purpose | Typical audience | Typical formats | Success indicator |
| --- | --- | --- | --- | --- |
| Awareness | Attract attention; make people recognize threats and know the rules | All personnel, contractors | Posters, short videos, newsletters, simulations, campaigns | Recognition and reporting of threats |
| Training | Build specific skills for tasks | Role holders (developers, administrators, finance, HR, help desk) | Hands-on labs, workshops, role-based modules | Task performed securely |
| Education | Build deep, transferable expertise | Security professionals, architects | Degrees, certifications, apprenticeships, research | Ability to design and judge security solutions |

This three-tier distinction follows the long-standing learning-continuum model used in NIST guidance. Mature programs plan all three, with a clear progression path for people who move into more sensitive roles.

### Why the Human Layer Matters

- Industry breach studies consistently attribute a large share of breaches to the human element (error, misuse, stolen credentials, social engineering). Recent editions of widely cited breach reports put this at roughly 60 to 70 percent [Unverified: the figure and its definition change each year; confirm against the current edition of the source].
- Attackers choose the cheapest path. Persuading a person is often cheaper than exploiting software, so social engineering, business email compromise (BEC), credential phishing, and help-desk impersonation remain persistent.
- People are also a detection layer. A fast, confident report from a single employee can shorten attacker dwell time dramatically.
- "Users are the weakest link" is an unhelpful frame. Evidence from behavioral research suggests that blame-oriented programs reduce reporting and increase concealment. Mature organizations treat people as a defensive asset and treat repeated human failure as a design signal.

### Standards, Frameworks and Regulatory Drivers

| Source | Relevant provision | Notes |
| --- | --- | --- |
| ISO/IEC 27001:2022 | Clause 7.3 (Awareness); Annex A 6.3 (Information security awareness, education and training); Annex A 6.8 (Information security event reporting); Annex A 5.4 (Management responsibilities) | Certifiable; auditors expect evidence of awareness and role-appropriate training |
| NIST Cybersecurity Framework 2.0 | Protect function, PR.AT (Awareness and Training): personnel receive general awareness training (PR.AT-01) and individuals in specialized roles receive role-specific training (PR.AT-02) | Govern function adds leadership accountability for culture |
| NIST SP 800-50 (Rev. 1) | Building a cybersecurity and privacy learning program | Program lifecycle: plan, develop, implement, assess [verify current revision] |
| NIST SP 800-181 (NICE Framework) | Work roles, tasks, knowledge, and skills | Basis for role-based training design |
| CIS Controls v8 | Control 14: Security Awareness and Skills Training | Prescriptive safeguards for topics and cadence |
| PCI DSS v4.0 | Requirement 12.6: security awareness program | Includes phishing and social engineering topics for in-scope staff |
| EU NIS2 Directive (2022/2555) | Article 20 (management body must approve measures and undergo training); Article 21(2)(g) (basic cyber hygiene practices and cybersecurity training) | Personal accountability for management bodies |
| EU DORA (2022/2554) | ICT security awareness programs and digital operational resilience training for all staff and management (Article 13) | Applies to in-scope financial entities |
| EU GDPR | Article 39(1)(b): data protection officer tasks include awareness-raising and training of staff | Privacy awareness complements security awareness |
| ENISA guidance | Guidelines on cybersecurity culture and behavioral aspects; European Cybersecurity Month in October | Useful for culture and campaign planning [verify current publications] |

Applicability, scope, and enforcement vary by jurisdiction and sector. Confirm obligations with legal and compliance specialists.

### Security Culture Model

A useful lens is Edgar Schein's three-level model of organizational culture, applied to security:

1. **Artifacts:** visible things, such as policies, badges, the "report phish" button, posters, training completion dashboards.
2. **Espoused values:** what leaders and documents say matters, such as "security is everyone's responsibility."
3. **Underlying assumptions:** the unspoken beliefs that drive real behavior, such as "reporting a mistake gets you in trouble" or "security slows us down."

Culture changes when the underlying assumptions change, and assumptions change when people observe consistent, repeated experiences: leaders following the rules, mistakes handled fairly, secure options being the convenient ones.

A commonly used practitioner framework (the Security Culture Framework, associated with Kai Roer) measures seven dimensions: **Attitudes, Behaviors, Cognition, Communication, Compliance, Norms, and Responsibilities**. Treat it as one of several available instruments rather than a universal standard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">From Awareness to Culture (svg_diagram)</text>
<rect x="60" y="210" width="200" height="80" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="160" y="238" text-anchor="middle" font-weight="bold" fill="#0d2a4a">1. Awareness</text>
<text x="160" y="258" text-anchor="middle" fill="#0d2a4a">People know the threats</text>
<text x="160" y="276" text-anchor="middle" fill="#0d2a4a">and the rules</text>
<rect x="280" y="160" width="200" height="130" fill="#90caf9" stroke="#1565c0" stroke-width="1.5" />
<text x="380" y="198" text-anchor="middle" font-weight="bold" fill="#0d2a4a">2. Behavior</text>
<text x="380" y="220" text-anchor="middle" fill="#0d2a4a">People act securely and</text>
<text x="380" y="238" text-anchor="middle" fill="#0d2a4a">report problems quickly</text>
<rect x="500" y="110" width="200" height="180" fill="#1565c0" stroke="#0d47a1" stroke-width="1.5" />
<text x="600" y="156" text-anchor="middle" font-weight="bold" fill="#ffffff">3. Culture</text>
<text x="600" y="180" text-anchor="middle" fill="#ffffff">Secure action is the</text>
<text x="600" y="198" text-anchor="middle" fill="#ffffff">shared default norm,</text>
<text x="600" y="216" text-anchor="middle" fill="#ffffff">modeled by leaders</text>
<line x1="80" y1="170" x2="690" y2="60" stroke="#444444" stroke-width="2" />
<polygon points="690,60 676,56 679,70" fill="#444444" />
<text x="90" y="100" fill="#444444">Increasing maturity and resilience</text>
<text x="160" y="312" text-anchor="middle" fill="#222222">Knowledge</text>
<text x="380" y="312" text-anchor="middle" fill="#222222">Action</text>
<text x="600" y="312" text-anchor="middle" fill="#222222">Shared habit</text>
</svg>

### Behavior Science Foundations

Effective programs apply behavioral science rather than relying on information alone.

**Key Points**

- **Fogg Behavior Model:** behavior occurs when motivation, ability, and a prompt converge at the same moment:

$$B = f(M, A, P)$$

where $B$ is behavior, $M$ is motivation, $A$ is ability (how easy the action is), and $P$ is the prompt or trigger. If a secure action is hard (low $A$), more training will not reliably fix it. Make it easier, for example by providing a one-click report button.

- **COM-B model:** behavior results from Capability, Opportunity, and Motivation. It maps naturally to interventions: education (capability), environmental and tooling changes (opportunity), incentives and leadership (motivation).
- **Forgetting curve (Ebbinghaus):** retention decays over time without reinforcement. A common simplified form is:

$$R = e^{-t/S}$$

where $R$ is retention, $t$ is elapsed time, and $S$ is memory stability. Spaced repetition and microlearning increase $S$, which supports frequent short touchpoints over a single annual session.

- **Security fatigue:** research on end users has described weariness and resignation caused by constant security demands, leading to poor decisions. Reduce unnecessary demands (password rotation rules without cause, excessive pop-ups, alert noise) and prioritize a few high-impact behaviors.
- **Nudges and defaults:** small design changes (warning banners on external email, preselected secure options, friction before risky actions) shape behavior without relying on willpower.
- **Just culture and psychological safety:** people report mistakes only when they expect fair treatment. Distinguish honest error, at-risk behavior, and reckless behavior, and respond proportionately.
- **Social proof and norms:** people follow what peers and leaders do. Sharing that most colleagues report suspicious messages increases reporting more than threats do.

### Program Lifecycle

```mermaid
flowchart TD
    A["Assess baseline: risk, incident data, culture survey"] --> B["Define target behaviors and segment audiences"]
    B --> C["Design content, channels, nudges and tooling changes"]
    C --> D["Deliver: onboarding, microlearning, simulations, champions"]
    D --> E["Measure: behavior, reporting, culture index, incidents"]
    E --> F{"Targets met?"}
    F -->|"No"| G["Diagnose root causes: content, friction, leadership, tooling"]
    G --> B
    F -->|"Yes"| H["Sustain and raise the bar"]
    H --> A
```

**Program design principles**

1. Start from the **target behaviors** (for example, "report suspicious email within 15 minutes," "verify payment changes by callback"), not from a topic list.
2. Prioritize by **risk**: use incident data, threat intelligence, and role-based exposure.
3. Prefer **short, frequent, relevant** interventions over long, rare ones.
4. Fix the **environment** wherever behavior fails for reasons of difficulty.
5. Measure **outcomes**, not attendance.

### Governance and Roles

| Role | Responsibility |
| --- | --- |
| Executive sponsor / board | Approves the program, resources it, models behavior, receives metrics; some regulations require management-body training |
| CISO / security team | Owns strategy, content accuracy, threat-informed priorities, metrics |
| Human risk or awareness lead | Runs campaigns, simulations, segmentation, analytics |
| HR / people and culture | Onboarding, role changes, offboarding, performance and disciplinary policy alignment, works council engagement where applicable |
| Legal, privacy, compliance | Simulation ethics, monitoring and data protection, regulatory evidence |
| Internal communications | Tone, channels, storytelling, localization |
| Line managers | Reinforce expectations, give time for training, handle repeat issues supportively |
| Security champions | Peer ambassadors in business units who relay local context both ways |
| All personnel and third parties | Follow policy, report events, complete assigned learning |

### Audience Segmentation

| Audience | Elevated risks | Focus topics |
| --- | --- | --- |
| All employees | Phishing, weak authentication, data mishandling | Reporting, MFA and passkeys, data classification, device hygiene |
| Executives and board | Targeted spear-phishing, impersonation, high-value decisions | Cyber risk governance, crisis decisions, executive impersonation, travel security |
| Finance and procurement | Business email compromise, invoice fraud | Out-of-band payment verification, vendor change controls |
| HR and recruiting | Malicious attachments disguised as resumes, personal data exposure | Safe document handling, identity verification, privacy |
| Customer service and help desk | Social engineering, account takeover | Caller verification procedures, escalation, resisting urgency |
| Developers | Secrets in code, vulnerable dependencies, insecure design | Secure coding, secrets management, supply-chain hygiene |
| IT administrators | Privileged credential theft, misconfiguration | Privileged access practices, change control, logging |
| Operational technology and frontline staff | Removable media, shared accounts, limited email access | Physical security, safe device use, safety-security link, toolbox talks |
| Contractors and third parties | Inconsistent practices | Minimum baseline, contractual requirements, reporting |
| New joiners | Unfamiliar processes, eager to comply with requests | Onboarding module in the first week, who to contact |

### Content Domains and Technical Backstops

Awareness works best when each message is paired with a technical control that limits damage when a person errs.

| Threat | Human behavior exploited | Awareness message | Technical backstop |
| --- | --- | --- | --- |
| Phishing (email) | Urgency, authority, curiosity | Pause, inspect, report | Email filtering, link rewriting, attachment sandboxing, DMARC |
| Smishing and vishing | Trust in phone and text | Verify via a known channel | Caller verification workflows, SMS filtering |
| QR code phishing (quishing) | Scanning without inspection | Preview the URL; avoid unsolicited codes | Mobile threat defense, managed browsers |
| Business email compromise | Authority and process pressure | Verify changes out of band | Dual approval, payment controls |
| Credential reuse and weak passwords | Convenience | Use a password manager and passkeys | MFA, phishing-resistant authentication, breach-password screening |
| MFA fatigue (push bombing) | Annoyance, wanting prompts to stop | Never approve unexpected prompts; report them | Number matching, rate limits, phishing-resistant factors |
| Data leakage | Misdirected sharing, shadow tools | Classify, minimize, share deliberately | Data loss prevention, access controls, approved tools |
| Shadow IT and unapproved AI tools | Productivity pressure | Use approved tools; never paste confidential data into unapproved services | AI usage policy, approved enterprise tooling, egress controls |
| Physical intrusion (tailgating) | Politeness | Challenge and escort | Access control, visitor management |
| Insider risk | Grievance, negligence, coercion | Report concerns; treat access as a trust | Least privilege, monitoring aligned with privacy law |
| Remote and travel risk | Public networks, unattended devices | Lock devices, avoid untrusted networks | Full-disk encryption, VPN or zero trust access |
| Social media oversharing | Public details used for pretexting | Limit disclosure of roles, projects, and travel | Brand monitoring |
| Deepfake voice and video fraud | Trust in familiar faces and voices | Verify high-risk requests through a second channel | Verification protocols, dual authorization |

### Delivery Methods

- **Onboarding:** a brief, practical module in the first week plus a policy acknowledgment, because new staff are both receptive and vulnerable.
- **Microlearning:** two- to five-minute lessons tied to a single behavior, delivered at regular intervals.
- **Phishing and other simulations:** realistic, graded, and followed by immediate, supportive feedback.
- **Just-in-time coaching:** contextual prompts when risky actions occur (for example, a banner when an external sender uses an internal display name, or a short message when a sensitive file is shared externally).
- **Role-based labs:** capture-the-flag exercises and secure coding workshops for technical staff.
- **Tabletop exercises for leaders:** decision-focused scenarios that build crisis readiness.
- **Champion network:** peers who run local sessions and translate guidance into team practice.
- **Campaigns and events:** annual security month events (October is observed as a cyber awareness month in both the United States and Europe), storytelling, internal "wall of fame" for good reports.
- **Storytelling and real incidents:** anonymized lessons learned, with attention to emotional and relevant narratives.
- **Channels for people without desks:** shift briefings, posters, SMS or QR-based micro content, kiosks.
- **Accessibility and localization:** captions, translations, screen-reader compatibility, plain language, culturally appropriate examples.

### Phishing Simulation

Phishing simulations measure and train behavior in a safe environment. They are controversial when poorly run.

**Design guidance**

- **Calibrate difficulty.** NIST's Phish Scale (NISTIR 8374) rates how hard a simulated phish is to detect by counting observable cues and assessing premise alignment (how well the message fits the recipient's work context). Comparing click rates across campaigns is meaningless without accounting for difficulty.
- **Vary scenarios** (credential harvesting, attachments, QR codes, callback phishing) and include realistic threats seen against your sector.
- **Provide immediate feedback** at the moment of failure, and reward correct reports.
- **Prefer reporting metrics over click metrics** as the primary success signal, because click rate depends heavily on difficulty and timing.
- **Avoid manipulative themes** that exploit fear or hardship (fake layoffs, bonuses, health emergencies, personal tragedies), because they erode trust.
- **Protect privacy:** restrict individual-level results to those who need them, align with employee representation and local law, and do not use simulations as a hidden disciplinary tool.
- **Whitelist and tag** simulations technically so security tooling and the triage team can recognize them.
- **Evidence caution:** some large-scale studies have reported limited or no lasting effect from embedded "gotcha" training and have noted potential backfire effects [Unverified: results vary by study design and population]. Treat simulations as one measurement and coaching tool within a broader program.

**Formulas**

$$CR = \frac{N_{click}}{N_{delivered}} \times 100 \qquad RP = \frac{N_{report}}{N_{delivered}} \times 100 \qquad RR = \frac{N_{report}}{N_{click}}$$

where $CR$ is the click rate, $RP$ is the report rate, and $RR$ is the resilience ratio. A ratio above 1 means more people reported the message than clicked it.

A simplified expected-loss model for phishing exposure over a period is:

$$E[L_{phish}] = N \cdot p_{click} \cdot p_{compromise \mid click} \cdot L$$

where $N$ is the number of malicious messages reaching users, $p_{click}$ is the click probability, $p_{compromise \mid click}$ is the probability a click leads to compromise, and $L$ is the average loss per compromise. Fast reporting and containment lower the effective $p_{compromise \mid click}$, which is why reporting speed has direct financial value. This model is a simplification and ignores correlated and targeted attacks.

**Example: simulation metrics across three campaigns (Python)**

```python
from dataclasses import dataclass


@dataclass
class Campaign:
    label: str
    delivered: int
    clicked: int
    submitted: int
    reported: int
    median_report_min: float


campaigns = [
    Campaign("Q1", 1000, 180, 60, 90, 42),
    Campaign("Q2", 1000, 120, 35, 210, 25),
    Campaign("Q3", 1000, 85, 20, 340, 14),
]

print(f"{'Campaign':<8}{'Click%':>8}{'Submit%':>9}{'Report%':>9}{'Resilience':>12}{'MedRpt(min)':>13}")
for c in campaigns:
    click = 100 * c.clicked / c.delivered
    submit = 100 * c.submitted / c.delivered
    report = 100 * c.reported / c.delivered
    resilience = c.reported / c.clicked
    print(f"{c.label:<8}{click:>8.1f}{submit:>9.1f}{report:>9.1f}{resilience:>12.2f}{c.median_report_min:>13.0f}")
```

**Output**

```text
Campaign  Click%  Submit%  Report%  Resilience  MedRpt(min)
Q1          18.0      6.0      9.0        0.50           42
Q2          12.0      3.5     21.0        1.75           25
Q3           8.5      2.0     34.0        4.00           14
```

Whitespace in the output depends on the console font and formatting. The dataset is illustrative. A rising report rate with a shrinking time-to-report is commonly treated as a stronger maturity signal than a falling click rate alone, because the former reflects active participation in defense.

### Reporting Culture and Just Culture

The single most valuable behavior to cultivate is **fast, frictionless, blame-free reporting** of suspicious messages, lost devices, mistakes, and near misses.

**Reporting enablers**

- A one-click report button in the mail client and a memorable single channel (hotline, chat alias) for everything else.
- Rapid, personal acknowledgment and a visible outcome ("you caught a real attack").
- Explicit policy: reporting an honest mistake promptly will not result in punishment.
- Recognition for good catches, at team or company level.
- Escalation of repeated at-risk behavior through supportive coaching first, and through HR processes only for reckless or malicious conduct.

```mermaid
flowchart LR
    A["Employee sees suspicious message"] --> B["Clicks report button"]
    B --> C["Automatic acknowledgment"]
    C --> D{"Simulation tag present?"}
    D -->|"Yes"| E["Credit reporter and show teaching moment"]
    D -->|"No"| F["Analyst triage and enrichment"]
    F --> G{"Malicious?"}
    G -->|"Yes"| H["Purge mailboxes, block indicators, check for clicks"]
    G -->|"No"| I["Close as benign"]
    H --> J["Personal feedback and thanks"]
    I --> J
    E --> J
    J --> K["Metrics: time to report, time to triage, verdict"]
```

**Example: reported-message triage playbook (YAML, vendor-neutral sketch)**

```yaml
name: user-reported-phishing-triage
trigger:
  source: report-message-button
steps:
  - id: acknowledge
    action: send_auto_reply
    template: "Thank you for reporting. The security team is reviewing your message."
  - id: extract
    action: parse_message
    extract: [sender, reply_to, urls, attachments, headers]
  - id: classify_simulation
    action: decision
    if: "simulation_header_present"
    then: [credit_reporter, send_teaching_moment, end]
  - id: enrich
    action: lookup_reputation
    targets: [urls, attachments, sender_domain]
  - id: verdict
    action: decision
    rules:
      - if: "reputation == malicious or analyst_verdict == malicious"
        then: contain
      - else: close_benign
  - id: contain
    action: [purge_matching_messages, block_indicators, query_click_and_sign_in_logs]
  - id: close_loop
    action: send_feedback
    template: "Verdict: {{verdict}}. Thank you for helping protect us."
metrics:
  record: [time_to_report, time_to_triage, verdict, hashed_reporter_id]
```

Product capabilities and field names differ between platforms. Treat this as a design pattern rather than a deployable configuration.

### Security Champions Program

A security champion is a volunteer or nominated member of a business or engineering team who acts as a local advocate and liaison.

| Element | Guidance |
| --- | --- |
| Selection | Voluntary, credible within the team, with manager support |
| Time allocation | Explicit and protected (for example, a few hours per month) |
| Enablement | Extra training, early access to guidance, direct line to security |
| Activities | Run team briefings, triage local questions, give feedback on policy usability, help with threat modeling |
| Recognition | Visibility to leadership, career credit, community events |
| Measurement | Coverage (share of teams with a champion), engagement, local metrics improvement |

### Emerging Threats: Deepfakes and Generative AI

- **Voice and video impersonation** can imitate executives and colleagues. Awareness should emphasize **process over perception**: for any high-risk request (payment, credential reset, data export), require verification through a second, pre-established channel, regardless of how convincing the request looks or sounds.
- **AI-written phishing** removes many traditional cues (spelling errors, awkward grammar). Training should shift from "spot the typo" toward context checks: Is this request expected? Is the channel normal? Is there pressure to bypass process?
- **Shadow AI** creates data leakage risk when people paste confidential data into unapproved services. Provide an approved alternative, a short usable policy, and examples of acceptable and unacceptable use.
- **Prompt injection and AI agents:** staff who build or use AI agents should learn that untrusted content can contain instructions that manipulate the agent, and that agents with broad permissions amplify mistakes.

**Example: out-of-band verification rule for payment change requests**

1. Any request to change bank details is treated as high risk, regardless of sender.
2. The recipient does not reply to the message or use contact details in it.
3. The recipient calls a number from the vendor master record or contract.
4. A second person approves the change above a defined threshold.
5. The recipient records the verification in the ticket and reports any mismatch immediately.

### Designing the Secure Path

Culture follows experience. When the secure option is the slow option, people route around it.

- **Make the secure option the default:** single sign-on, phishing-resistant authentication such as passkeys or hardware security keys, managed password managers, pre-approved tools.
- **Reduce friction and noise:** remove unnecessary prompts and arbitrary rules, tune alerts, and simplify approval paths.
- **Place guidance at the point of action:** inline warnings and short explanations beat policy documents.
- **Co-design with users:** test security controls and training with real staff, and investigate workarounds as design feedback.
- **Align incentives:** include security behaviors in objectives for managers and teams, and avoid KPIs that reward speed while penalizing secure work.
- **Leadership behavior:** executives follow the same rules, take the same training, and speak openly about their own near misses.

### Measurement

**Metric categories**

| Category | Example metrics | Notes |
| --- | --- | --- |
| Participation (activity) | Completion rate, time to complete | Necessary for compliance; weak predictor of behavior |
| Knowledge | Assessment scores, pre/post tests | Short-term indicator only |
| Behavior (leading) | Phish report rate, time to report, repeat-failure rate, password manager and MFA adoption, sensitive data sharing incidents | Strongest operational signal |
| Outcomes (lagging) | Incidents attributable to human factors, severity, cost, dwell time | Noisy; interpret over longer periods |
| Culture | Culture survey index per dimension, champion coverage, willingness to report, perception of leadership commitment | Measure trend, segment by business unit |
| Experience | Learner feedback, accessibility, perceived relevance | Predicts engagement and fatigue |

**Kirkpatrick evaluation levels applied to security awareness**

| Level | Question | Example evidence |
| --- | --- | --- |
| 1. Reaction | Did people find it relevant and engaging? | Feedback scores |
| 2. Learning | Did knowledge or skill increase? | Assessment results |
| 3. Behavior | Did behavior change on the job? | Report rate, adoption metrics, simulation results |
| 4. Results | Did risk or outcomes improve? | Incident trends, reduced loss |

**Culture survey index**

For a five-point Likert scale from 1 (strongly disagree) to 5 (strongly agree), a dimension's mean score $\bar{x}$ converts to a 0 to 100 index:

$$Index = \frac{\bar{x} - 1}{4} \times 100$$

**Example: culture survey scoring (Python)**

```python
scores = {
    "Attitudes": 3.9,
    "Behaviors": 3.4,
    "Cognition": 3.7,
    "Communication": 3.1,
    "Compliance": 4.0,
    "Norms": 3.3,
    "Responsibilities": 3.6,
}


def index(mean: float) -> float:
    return (mean - 1) / 4 * 100


overall = sum(scores.values()) / len(scores)
for dim, m in sorted(scores.items(), key=lambda kv: kv[1]):
    flag = "PRIORITY" if index(m) < 60 else ""
    print(f"{dim:<17}{m:>5.2f}{index(m):>8.1f}  {flag}")
print(f"{'Overall':<17}{overall:>5.2f}{index(overall):>8.1f}")
```

**Output**

```text
Communication     3.10    52.5  PRIORITY
Norms             3.30    57.5  PRIORITY
Behaviors         3.40    60.0  
Responsibilities  3.60    65.0  
Cognition         3.70    67.5  
Attitudes         3.90    72.5  
Compliance        4.00    75.0  
Overall           3.57    64.3
```

The 60-point threshold is an arbitrary illustration. Real thresholds should come from baseline data and trend analysis. Survey results are most useful when segmented by business unit and role, with sufficient respondents to protect anonymity.

**Human risk index (optional, advanced)**

Some programs combine signals into a per-person or per-team risk score to target support:

$$HRI_i = w_1 B_i + w_2 A_i + w_3 P_i, \qquad \sum_j w_j = 1$$

where $B_i$ is a normalized risky-behavior signal, $A_i$ is a normalized privilege or data-access level, and $P_i$ is a normalized susceptibility signal. [Inference: weights are organization-specific and not standardized.] Use scores to offer extra coaching and to prioritize technical protections for high-exposure roles. Using them for punishment or public ranking undermines trust and reporting.

### Maturity Model

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | No program, or an annual compliance video; no measurement; blame-oriented responses |
| 2 | Compliance-focused | Mandatory annual training and policy acknowledgments; completion is the main metric |
| 3 | Behavior-focused | Risk-based segmentation, microlearning, simulations, reporting channel, basic behavior metrics |
| 4 | Culture-integrated | Champions network, leadership modeling, just culture, secure-by-default design, culture surveys, integration with HR and engineering processes |
| 5 | Data-driven and adaptive | Continuous personalized interventions, strong behavioral and outcome metrics tied to risk reduction, ongoing experimentation, resilient and sustainable operation |

This five-level structure is adapted from commonly used awareness maturity models and is illustrative.

### Sustainability Considerations

Awareness and culture programs have environmental, economic, and human sustainability dimensions that fit within a digital maturity strategy.

- **Human sustainability:** reduce security fatigue and burnout by prioritizing a small set of high-impact behaviors, removing unnecessary friction, and respecting people's time. Overloaded security teams and overloaded users both create risk.
- **Inclusive and accessible design:** captions, translations, plain language, and formats that work for frontline, shift-based, and neurodiverse staff increase effectiveness and reach.
- **Digital footprint of learning:** large video libraries, frequent high-resolution streaming, and redundant content copies consume storage and energy. Use compressed, reusable microcontent, consolidate duplicates, retire stale material, and prefer low-bandwidth formats where they suffice [Inference: the energy savings from these measures are usually small compared with other IT loads but are consistent with sustainable IT practice].
- **Data minimization culture:** teaching people to retain only necessary data, delete what is obsolete, and avoid duplicate copies supports privacy, reduces breach impact, and reduces storage and energy use, while respecting legal retention duties.
- **Responsible device lifecycle:** awareness of secure data wiping and approved reuse or refurbishment channels allows devices to be redeployed or recycled safely instead of destroyed or stockpiled. This supports circular-economy goals without exposing data.
- **Efficient simulation practices:** avoid unnecessary infrastructure for simulations, reuse templates, and decommission test environments promptly.
- **Sustainable program economics:** targeted, role-based interventions cost less per risk reduced than blanket, high-volume campaigns.
- **Remote and hybrid work:** guidance that allows secure remote work (rather than forcing travel to secure sites) can reduce commuting emissions if combined with strong technical controls.

### Common Pitfalls

- Treating annual compliance training as the whole program, and measuring completion instead of behavior.
- Blame, public shaming, or punishment for clicking, which suppresses reporting.
- Phishing simulations that are unrealistically hard, manipulative, or run without difficulty calibration, leading to misleading metrics and resentment.
- Telling people what not to do without giving an easy, approved alternative.
- Ignoring technical backstops, which leaves the organization dependent on perfect human behavior.
- Generic content for all audiences, rather than role-based, risk-based content.
- Leaders exempting themselves from rules or training.
- Overloading people with too many messages and rules, causing fatigue.
- No feedback loop: reports vanish without acknowledgment, so people stop reporting.
- Neglecting contractors, temporary staff, and third parties.
- Sending individual results broadly, or collecting data without regard to privacy and employee representation requirements.
- Launching a campaign without a baseline, so no improvement can be demonstrated.

### Implementation Plan

**First 30 days: baseline and foundations**

1. Secure an executive sponsor and define the program charter and governance.
2. Collect baseline data: incident history, reporting volume, simulation results, culture survey.
3. Define five to seven target behaviors tied to top risks.
4. Deploy or confirm a one-click reporting mechanism and a clear policy of blame-free reporting.

**Days 31 to 60: design and pilot**

1. Segment audiences and define role-based content for the highest-risk groups.
2. Launch an onboarding module and a microlearning cadence.
3. Pilot calibrated simulations with immediate feedback and legal and works-council alignment where required.
4. Recruit the first cohort of security champions.

**Days 61 to 90: scale and measure**

1. Roll out to all staff, with leadership participation in visible training.
2. Publish a metrics dashboard that emphasizes behavior and reporting.
3. Launch feedback loops (acknowledgments, recognition, "you caught a real one" stories).
4. Run a leadership tabletop and review friction points with IT and product owners.
5. Plan the next cycle from measured gaps.

**Conclusion**

Security awareness is the visible tip of a larger capability: a culture in which secure behavior is understood, easy, expected, and rewarded. Programs succeed when they target specific behaviors, apply behavioral science, remove friction through secure-by-default design, protect people from blame, and measure what people do rather than who attended. Technical controls remain essential, because humans will always make mistakes, and the combination of a supported, engaged workforce with resilient technology is far stronger than either alone. Managed with attention to fatigue, inclusion, and digital footprint, awareness and culture contribute to the people-centered and sustainable dimensions of digital maturity.

**Related Topics**

- Human risk management platforms and behavioral analytics
- Social engineering tactics and pretexting
- Phishing-resistant authentication and passkeys
- Insider risk management and ethical monitoring
- Just culture, psychological safety, and incident reporting
- Security champions and secure software development culture
- Data classification, privacy awareness, and data minimization
- Deepfake fraud defenses and verification protocols
- Responsible AI use policies and shadow AI governance
- Tabletop exercises and executive crisis training
- Security culture measurement instruments and survey design
- Green IT, sustainable learning design, and circular device lifecycle management