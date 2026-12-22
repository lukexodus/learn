## Predication, Allegation Intake, and Hotline Triage


### 1. Scope and Purpose

Every fraud examination starts with a decision: is there enough credible information to justify examining a person, a transaction, or a process? That decision, called **predication**, depends on how well the organization receives allegations (**intake**) and sorts them (**triage**). Poor intake loses credible tips. Poor triage wastes investigative resources, exposes the organization to defamation and employment claims, and delays response to serious schemes.

This reference covers:

- The concept, standard, and documentation of predication
- Legal and professional frameworks that shape intake and hotline operations
- Hotline and channel design, including anonymous two-way communication
- Intake interviewing and data capture
- Triage classification, scoring, routing, and service levels
- Preliminary inquiry methods that bridge intake and a full examination
- Case management metrics, a worked example, pitfalls, and a checklist

**Note:** This is an educational technical reference, not legal advice. Statutes, agency policies, and benchmark statistics change, and behavior varies by jurisdiction and organization. Items tagged [Unverified] should be confirmed against current primary sources before reliance. Scores, weights, and thresholds shown here are illustrative heuristics, not prescribed standards.

---

### 2. Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Predication** | The totality of circumstances that would lead a reasonable, professionally trained, and prudent individual to believe that a fraud has occurred, is occurring, or will occur. It is the professional basis for starting a fraud examination. |
| **Allegation** | A claim, from any source, that improper conduct has occurred. An allegation is not evidence and not a finding. |
| **Tip** | An allegation received from an individual, whether employee, vendor, customer, or anonymous source. |
| **Red flag** | An anomaly, indicator, or circumstance associated with fraud risk. A red flag alone may or may not establish predication. |
| **Intake** | The receipt, recording, acknowledgment, and initial handling of an allegation. |
| **Triage** | Structured sorting of allegations by category, severity, credibility, and urgency to decide routing and response. |
| **Preliminary inquiry (initial assessment)** | A limited, confidential, time-boxed fact-gathering step that tests whether an allegation has enough substance to justify a full examination. |
| **Fraud examination** | A methodology for resolving fraud allegations from inception to disposition, including evidence gathering, interviews, analysis, and reporting. |
| **Whistleblower / reporter** | A person who reports suspected wrongdoing. Legal protections often depend on the channel used and the subject matter. |
| **Retaliation** | An adverse action taken because a person reported, or participated in an inquiry. |
| **Substantiated / unsubstantiated** | Case dispositions. "Unsubstantiated" means the evidence did not establish the allegation, not that the reporter was dishonest. |

#### Occupational fraud classification as a triage taxonomy

The ACFE Fraud Tree classifies occupational fraud into three branches, which makes a practical first-level taxonomy for allegations:

1. **Asset misappropriation** (cash, inventory, billing, payroll, expense reimbursement, check tampering)
2. **Corruption** (bribery, kickbacks, conflicts of interest, bid rigging, illegal gratuities, economic extortion)
3. **Financial statement fraud** (overstated or understated assets, revenue, liabilities, and expenses)

#### Fraud triangle context

Cressey's fraud triangle (pressure, opportunity, rationalization) helps interpret allegations. Pressure and rationalization are usually observed indirectly through behavior. Opportunity is observable in control design, which is why triage often tests whether a control weakness makes the alleged scheme feasible.

---

### 3. Lifecycle Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Allegation Intake to Disposition Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="100" y="87" text-anchor="middle" fill="#111111">Hotline (phone)</text>
<rect x="20" y="116" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="100" y="143" text-anchor="middle" fill="#111111">Web / mobile portal</text>
<rect x="20" y="172" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="100" y="199" text-anchor="middle" fill="#111111">Email / mail / in person</text>
<rect x="20" y="228" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="100" y="255" text-anchor="middle" fill="#111111">Manager / open door</text>
<rect x="20" y="284" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="100" y="311" text-anchor="middle" fill="#111111">Audit / analytics / external</text>
<rect x="225" y="110" width="160" height="190" rx="8" fill="#eef7ee" stroke="#2d7a2d" stroke-width="2" />
<text x="305" y="136" text-anchor="middle" font-weight="bold" fill="#111111">Intake and logging</text>
<text x="305" y="166" text-anchor="middle" fill="#111111">Case ID and PIN</text>
<text x="305" y="190" text-anchor="middle" fill="#111111">Verbatim capture</text>
<text x="305" y="214" text-anchor="middle" fill="#111111">Conflict check</text>
<text x="305" y="238" text-anchor="middle" fill="#111111">Acknowledge receipt</text>
<text x="305" y="262" text-anchor="middle" fill="#111111">Preserve evidence</text>
<rect x="430" y="110" width="170" height="190" rx="8" fill="#fff4e0" stroke="#bb7700" stroke-width="2" />
<text x="515" y="136" text-anchor="middle" font-weight="bold" fill="#111111">Triage</text>
<text x="515" y="166" text-anchor="middle" fill="#111111">Classify by category</text>
<text x="515" y="190" text-anchor="middle" fill="#111111">Score severity and credibility</text>
<text x="515" y="214" text-anchor="middle" fill="#111111">Assess predication</text>
<text x="515" y="238" text-anchor="middle" fill="#111111">Route independently if needed</text>
<text x="515" y="262" text-anchor="middle" fill="#111111">Set service level</text>
<rect x="650" y="60" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#6633aa" />
<text x="725" y="93" text-anchor="middle" fill="#111111">Close with rationale</text>
<rect x="650" y="136" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#6633aa" />
<text x="725" y="162" text-anchor="middle" fill="#111111">Refer to HR, Security,</text>
<text x="725" y="180" text-anchor="middle" fill="#111111">Legal, or Compliance</text>
<rect x="650" y="212" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#6633aa" />
<text x="725" y="245" text-anchor="middle" fill="#111111">Preliminary inquiry</text>
<rect x="650" y="288" width="150" height="56" rx="6" fill="#f3e8fd" stroke="#6633aa" />
<text x="725" y="321" text-anchor="middle" fill="#111111">Full examination</text>
<line x1="180" y1="82" x2="223" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="138" x2="223" y2="195" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="194" x2="223" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="250" x2="223" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="180" y1="306" x2="223" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="385" y1="205" x2="428" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="170" x2="648" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="190" x2="648" y2="164" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="215" x2="648" y2="240" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="240" x2="648" y2="316" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="725" y1="344" x2="725" y2="392" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="725" y1="392" x2="100" y2="392" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="410" y="414" text-anchor="middle" font-size="11" fill="#333333">Feedback loop: closure notice to reporter, metrics, control remediation, channel trust</text>
</svg>

---

### 4. Predication

#### 4.1 Definition and Function

Predication is the professional threshold between routine monitoring and fraud examination. It answers one question: do the available facts justify examining this matter further? It is not proof of fraud, and it does not require certainty. It requires a documented, reasonable basis rather than a hunch, a rumor, or a bias.

**Key Points**

- Fraud examinations should not be started without predication.
- Predication should be based on facts and circumstances, not on personal dislike, protected characteristics, or stereotype-based profiling.
- The more intrusive or costly the step (forensic imaging, interviews, surveillance, third-party contact), the stronger the justification should be.
- Predication can build progressively. A preliminary inquiry may supply the facts that establish it.

#### 4.2 Predication Compared with Related Thresholds

Thresholds differ by institution and jurisdiction. This table compares them conceptually.

| Concept | Context | Level of certainty | Consequence |
| --- | --- | --- | --- |
| **Professional skepticism** | Auditors and examiners generally | Questioning mindset, no specific belief | Heightened attention and corroboration of evidence |
| **Red flag / anomaly** | Monitoring and analytics | Indicator only | Inquiry or follow-up testing |
| **Predication** | Fraud examination | Reasonable belief based on totality of circumstances | Authorizes starting an examination |
| **Reasonable suspicion** | Law enforcement stops, some workplace standards | Articulable facts suggesting wrongdoing | Limited investigative steps |
| **Probable cause** | Criminal procedure | Fair probability that evidence or crime will be found | Warrants and arrests |
| **Preponderance of the evidence** | Civil and administrative findings | More likely than not | Civil liability and internal findings |
| **Beyond a reasonable doubt** | Criminal conviction | Very high | Conviction |

An internal disciplinary finding commonly uses a preponderance-type standard, but organizations should define their own findings standards in policy and apply them consistently.

#### 4.3 Sources of Predication

| Source | Examples | Typical strength |
| --- | --- | --- |
| **Tips** | Hotline reports, manager complaints, vendor or customer reports | Varies with specificity and basis of knowledge |
| **Audit and review findings** | Reconciliation breaks, unsupported journal entries, inventory shrinkage | Often strong when tied to specific transactions |
| **Analytics and monitoring** | Duplicate payments, split invoices just below approval limits, vendor and employee master data matches | Strong when anomalies are specific and unexplained |
| **Control overrides** | Management override of approvals, backdated entries, unusual access activity | Moderate to strong |
| **Regulatory or law enforcement contact** | Subpoena, inquiry letter, examination finding | Treated as a trigger for urgent escalation |
| **Litigation and claims** | Customer complaints, counterclaims, discovery findings | Varies |
| **Media and third-party reports** | News reporting, short-seller reports, social media posts | Usually low until corroborated |
| **Behavioral observations** | Lifestyle inconsistent with income, secrecy over records | Low alone, meaningful with other facts |

#### 4.4 Evaluating the Sufficiency of Predication

Evaluators commonly weigh these factors:

1. **Specificity**: names, dates, amounts, systems, transaction identifiers
2. **Basis of knowledge**: firsthand observation versus hearsay or speculation
3. **Source reliability**: track record and motive, without assuming that motive defeats a valid allegation
4. **Plausibility**: whether the scheme is feasible given controls and access
5. **Corroboration**: independent data or documents that support the claim
6. **Materiality and exposure**: monetary, regulatory, reputational, and safety implications
7. **Pattern**: prior complaints, similar anomalies, other custodians or locations
8. **Verifiability**: whether records exist to test the claim quickly

An anonymous tip can establish predication if it is specific and verifiable. A named tip can fail to establish it if it is vague or speculative.

##### Probabilistic illustration

Evaluators sometimes reason informally in Bayesian terms. Let $F$ be the event that the alleged fraud occurred, and let $E_i$ be independent items of evidence with likelihood ratios $LR_i = P(E_i \mid F) / P(E_i \mid \neg F)$. Posterior odds are:

$$\frac{P(F \mid E)}{1 - P(F \mid E)} = \frac{P(F)}{1 - P(F)} \times \prod_i LR_i$$

**Example:** An organization's history suggests about 30 percent of comparable hotline reports are substantiated, so the prior is $P(F) = 0.30$ and the prior odds are $0.30 / 0.70 \approx 0.4286$. The tip cites specific invoice numbers that can be verified ($LR_1 = 4$ by judgment), and a data test finds a corroborating anomaly ($LR_2 = 3$ by judgment).

$$\text{Posterior odds} = 0.4286 \times 4 \times 3 \approx 5.143$$



$$P(F \mid E) = \frac{5.143}{1 + 5.143} \approx 0.837$$

**Interpretation [Inference]:** The calculation shows how corroboration compounds, but the likelihood ratios are judgmental and the independence assumption rarely holds exactly. Predication is a professional judgment standard, not a numeric cutoff, so this model supports reasoning and does not replace it.

#### 4.5 Red Flags as Components of Predication

**Behavioral red flags** (observed in many occupational fraud cases) include:

- Living beyond apparent means
- Unexplained financial difficulties
- Unusually close association with a vendor or customer
- Reluctance to share duties or take leave
- Control issues, such as refusing delegation or audit access
- Defensiveness or irritability when asked about records
- Wheeler-dealer attitude, or a history of legal or employment problems

**Organizational and transactional red flags** include:

- Missing, altered, or photocopied documents
- Round-dollar or just-below-threshold transactions
- Duplicate payees, shared addresses, or bank accounts across vendors and employees
- Sequential invoice numbers from a vendor, or invoices with no purchase order
- Unreconciled or aging reconciling items
- Journal entries posted at unusual times, by unusual users, or with vague descriptions
- Excessive voids, credits, or adjustments by one user
- Ghost employees or unusual payroll changes
- Tone-at-the-top weaknesses or management override

Behavioral red flags are frequently reported in cases that are later proven. They are not evidence of guilt, and many employees show them with no wrongdoing. They are best used to prioritize and corroborate, not to accuse.

#### 4.6 Documenting Predication

A predication memo records what was known, when, and why the decision was taken. It protects the examiner and the organization if the decision is later challenged.

**Example**

```yaml
predication_memo:
  case_id: "HL-2026-0187"
  prepared_by: "Fraud Examiner (Compliance)"
  date: "2026-11-12"
  directed_by_counsel: true          # privilege posture documented
  allegation_summary: >
    Anonymous report alleges a procurement manager splits invoices from a
    facilities vendor to stay below a second-approver limit and that the
    vendor has a personal connection to the manager.
  source_and_basis_of_knowledge:
    channel: "third-party hotline web portal"
    reporter_status: "anonymous, PIN issued"
    basis: "claims firsthand review of approval queue"
  facts_known_at_decision:
    - "Tip names the vendor, the approver, and the approval threshold"
    - "Vendor master remittance address matches employee master file address"
    - "14 invoices in 6 months, each between 9,400 and 9,950 against a 10,000 limit"
  facts_not_yet_known:
    - "Whether services were delivered"
    - "Pricing relative to market"
    - "Nature of any relationship between vendor and employee"
  fraud_theories_considered:
    - "Fictitious vendor or shell company"
    - "Kickback arrangement with a real vendor"
    - "Legitimate small recurring work with benign remittance address overlap"
  predication_decision: "Sufficient for full examination"
  rationale: "Specific, verifiable allegation corroborated by independent data"
  approvals:
    - role: "General Counsel"
    - role: "Audit Committee Chair notified"
  next_steps:
    - "Legal hold and access preservation"
    - "Limited-circle, need-to-know team"
    - "Forensic data analysis before any interview"
```

#### 4.7 Consequences of Getting Predication Wrong

| Failure | Risk |
| --- | --- |
| **Starting without predication** | Defamation, invasion of privacy, wrongful accusation, labor and employment claims, hostile work environment claims, and diversion of resources. |
| **Delaying or failing to act on predication** | Continued loss, spoliation of evidence, regulatory penalties, loss of self-reporting credit, and director oversight liability. |
| **Inconsistent application** | Discrimination claims where similar allegations are treated differently depending on who is accused. |

Delaware's *Caremark* line of decisions, including *Marchand v. Barnhill* (Del. 2019), holds that directors can face oversight liability when they fail in good faith to implement and monitor a reporting system for mission-critical compliance risks. A functioning intake and triage system is part of the evidence that the board met this duty.

---

### 5. Legal and Standards Framework

| Source | Relevance to intake and triage |
| --- | --- |
| **Sarbanes-Oxley Act Section 301** (Exchange Act Section 10A(m)(4), Rule 10A-3(b)(3)) | Audit committees of US-listed issuers must establish procedures for receiving, retaining, and treating complaints about accounting, internal controls, and auditing matters, including confidential and anonymous employee submissions. |
| **SOX Section 806** (18 U.S.C. 1514A) | Anti-retaliation protection for employees of covered companies who report certain fraud and securities violations. Complaints go to OSHA within 180 days. |
| **SOX Section 1107** (18 U.S.C. 1513(e)) | Criminal penalty for retaliating against a person who provides truthful information to law enforcement about a federal offense. |
| **SOX Section 802** (18 U.S.C. 1519) | Criminalizes altering or destroying records to impede an investigation. Preservation should begin when an inquiry is reasonably anticipated. |
| **Dodd-Frank Section 21F and SEC Rule 21F-17** | SEC whistleblower program with awards of 10 to 30 percent of sanctions exceeding $1 million. Rule 21F-17 prohibits actions, including confidentiality language, that impede communication with the SEC. The Supreme Court held in *Digital Realty Trust v. Somers* (2018) that Dodd-Frank anti-retaliation protection requires reporting to the SEC. |
| **US Sentencing Guidelines Section 8B2.1** | An effective compliance program includes a publicized system, which may allow anonymity or confidentiality, for reporting potential misconduct without fear of retaliation. |
| **DOJ Evaluation of Corporate Compliance Programs** | Prosecutors assess whether a reporting mechanism is well publicized, trusted, and tested, and whether investigations are timely, properly scoped, and independent. Updated periodically. |
| **DOJ corporate whistleblower programs and enforcement policy** | Recent DOJ policy has linked voluntary self-disclosure credit to speed after receiving an internal report, including a window of roughly 120 days if a whistleblower also reports to DOJ. Current terms [Unverified]. |
| **EU Whistleblower Directive 2019/1937** | Requires internal reporting channels for most private entities with 50 or more workers and for public bodies. Acknowledgment within 7 days, diligent follow-up, and feedback within 3 months. Reporter identity confidentiality (Art. 16) and protection against retaliation. Details vary by national transposition. |
| **UK Public Interest Disclosure Act 1998** | Protection for workers making qualifying disclosures. |
| **UK Economic Crime and Corporate Transparency Act 2023** | Introduced a corporate offence of failing to prevent fraud for large organizations, effective September 2025. Reasonable prevention procedures can include reporting channels and response processes. |
| **ISO 37002:2021** | Guidance for whistleblowing management systems (receiving, assessing, addressing, concluding). |
| **ISO 37001:2016** | Anti-bribery management systems, including reporting concerns. |
| **Auditing standards (for example AU-C 240, PCAOB AS 2401, ISA 240)** and **Exchange Act Section 10A** | Auditors who learn of fraud allegations, including from whistleblowers, must inquire and evaluate the effect on the audit. Section 10A addresses illegal acts. |
| **Data protection law (for example GDPR)** | Reports and investigations involve personal data of reporters, accused persons, and witnesses. Requires a lawful basis, minimization, access controls, retention limits, and, subject to exceptions that protect the investigation, notice to the accused. Cross-border sharing of case data needs a transfer mechanism. |

**Key Points**

- Intake design is a legal and governance requirement for many organizations, not only an operational choice.
- Confidentiality language in policies and separation agreements must not suppress reporting to regulators.
- Counsel should be involved early where privilege, regulatory self-disclosure, or employment law issues arise.

---

### 6. Allegation Intake

#### 6.1 Channels

Multiple channels increase the chance that people report. Common channels include:

- **Telephone hotline** (toll-free, multilingual, operated 24 hours a day)
- **Web portal and mobile app**
- **Email and postal mail** addressed to compliance, internal audit, or the audit committee chair
- **Open door** and direct reports to managers, HR, or legal
- **Findings from audit, monitoring, and analytics**
- **External sources**: regulators, customers, vendors, media, and litigation

Allegations received through managers and HR need an obligation to forward promptly to the case management system. Managers who receive complaints and fail to forward them are a frequent source of missed predication.

ACFE occupational fraud research has consistently found tips to be the most common initial detection method for fraud, with roughly 40 percent of detected cases in recent editions (for example, about 43 percent in the 2024 edition). The same research reports that organizations with hotlines tend to detect fraud faster and suffer lower median losses. Exact figures change between editions [verify the current edition].

#### 6.2 Hotline Design Principles

| Principle | Practice |
| --- | --- |
| **Independence** | Third-party operation or an operator separated from management, with direct escalation to the audit committee for sensitive matters. |
| **Accessibility** | Toll-free numbers by country, web portal, local languages, accessibility accommodations, and availability at all hours. |
| **Anonymity option** | Permit anonymous reporting where local law allows, with a case number and PIN for follow-up. |
| **Two-way communication** | Allow the investigator to ask follow-up questions of an anonymous reporter through the platform. |
| **Scope clarity** | State what to report (fraud, bribery, accounting and control concerns, harassment, safety) and what to take to other channels. |
| **Awareness** | Publicize in onboarding, training, intranet pages, posters, and vendor and customer communications, including vendors and other third parties. |
| **Non-retaliation** | A clear, enforced policy with a route to report retaliation. |
| **Quality control** | Trained intake specialists, call scripts, and periodic test reports to confirm routing and timing. |
| **Records** | Secure case platform, access controls, audit logs, and retention rules. |

#### 6.3 Intake Interview Technique and Data Capture

The intake specialist is not the investigator. The role is to listen, capture facts neutrally, and keep the reporter engaged for follow-up.

**Do:**

- Use an open-ended opening, then structured follow-up
- Capture who, what, when, where, how, and how the reporter knows
- Record the reporter's words verbatim where practical, and label opinions or speculation as such
- Ask where records or witnesses are, and whether anyone else knows
- Ask whether the matter has been reported elsewhere, and whether the reporter fears retaliation
- Explain what will happen next and give a case number and follow-up date

**Do not:**

- Promise absolute confidentiality or an outcome
- Offer legal conclusions ("that is fraud")
- Challenge the reporter's credibility
- Pressure an anonymous reporter to identify themselves
- Ask the reporter to investigate or collect evidence independently, which can create legal and safety risks

#### 6.4 Intake Record Schema

| Field group | Elements |
| --- | --- |
| **Administrative** | Case ID, date and time received, channel, language, intake specialist ID |
| **Reporter** | Anonymous or named, relationship to the organization, preferred contact method, PIN issued |
| **Subjects** | Names, titles, departments, locations, role in alleged conduct (subject, witness, victim) |
| **Allegation** | Narrative, category, time period, systems and records involved, estimated amount, whether ongoing |
| **Basis of knowledge** | Firsthand, secondhand, document-based, speculation |
| **Evidence** | Documents described or offered, locations, known witnesses |
| **Risk flags** | Executive involved, safety concern, imminent evidence loss, regulatory contact, retaliation concern, media interest |
| **Handling** | Conflict check results, privilege designation, routing, tier, due dates |
| **Disposition** | Outcome, rationale, closure date, notice to reporter, remediation referral |

#### 6.5 Anonymous Two-Way Communication

```mermaid
sequenceDiagram
    participant R as Reporter (anonymous)
    participant H as Hotline Platform
    participant I as Intake Specialist
    participant C as Case Manager
    R->>H: Submit report
    H->>R: Case number and PIN
    H->>I: New report logged
    I->>C: Routed after conflict check
    C->>H: Follow-up questions
    R->>H: Log in with case number and PIN
    H->>R: Display questions
    R->>H: Provide details or evidence location
    H->>C: Notify of response
    C->>H: Status update or closure notice
    R->>H: Check status
```

Investigators should not try to unmask an anonymous reporter through metadata, writing-style analysis, or access logs. Doing so can breach policy, damage trust, and violate law in some jurisdictions.

#### 6.6 Confidentiality, Anonymity, and Privacy at Intake

- **Confidentiality** means the identity of the reporter is known to a limited group and protected. **Anonymity** means the identity is not known at all. Neither can be promised in absolute terms, because legal process, safety concerns, or the content of the report can reveal identity.
- Limit access to the case on a need-to-know basis, with logging.
- Designate privilege status where counsel directs the work, for example "prepared at the direction of counsel," while recognizing that labels do not themselves create privilege.
- Under data protection law, the accused person is generally entitled to information about processing at a time that does not jeopardize the investigation. The EU Directive also protects the rights of persons concerned. Document the reasoning for any delay.
- Retain case records according to schedule. Retention must reconcile storage-limitation rules with legal hold obligations.

---

### 7. Triage

#### 7.1 Objectives

Triage answers five questions quickly and consistently:

1. **What is this?** (category and scope)
2. **How serious is it?** (exposure and risk)
3. **How credible and verifiable is it?** (predication)
4. **Who should handle it, and who must not?** (routing and independence)
5. **How fast must we act?** (service level)

#### 7.2 Classification

| Category | Examples | Typical owner |
| --- | --- | --- |
| **Financial reporting and accounting** | Revenue manipulation, improper journal entries, reserves, auditor pressure | Audit committee, internal audit, legal |
| **Bribery and corruption** | Payments to officials, kickbacks, gifts, conflicts of interest | Legal, compliance, forensic team |
| **Asset misappropriation** | Cash theft, inventory theft, billing and payroll fraud, expense abuse | Internal audit, security, forensic team |
| **Procurement and vendor** | Bid rigging, shell vendors, invoice splitting | Compliance, internal audit |
| **Cyber and data** | Unauthorized access, data theft, insider misuse | Information security, legal |
| **HR and conduct** | Harassment, discrimination, workplace violence | HR, employee relations |
| **Safety, quality, and environmental** | Unsafe conditions, falsified test results | EHS, quality, legal |
| **Retaliation** | Adverse action against a reporter | Legal, HR, compliance (independent) |
| **Out of scope or customer service** | Product complaints, general grievances | Appropriate business function |

Many allegations are mixed. Triage should assign a primary category and tag secondary categories so that no part is dropped.

#### 7.3 Independence and Conflict Routing

Route away from conflicted parties. Examples:

| Subject of allegation | Recommended routing |
| --- | --- |
| Executive officer or board member | Audit committee chair or independent directors, with independent counsel and outside forensic support |
| General counsel or chief compliance officer | Audit committee chair, outside counsel |
| Chief financial officer or finance leadership | Audit committee, outside counsel |
| Internal audit leadership | Audit committee |
| Hotline or compliance staff | Independent reviewer |
| Anyone with close ties to the intended investigator | Reassign after conflict check |

Where management is implicated, informing management before the audit committee can compromise the matter and may create obstruction or retaliation risk.

#### 7.4 Severity Scoring Model

Scoring gives consistent, auditable prioritization. It supports judgment and does not replace it.

Define five factors on a 1 to 5 scale: severity ($S$), seniority of the subject ($N$), specificity ($P$), corroboration ($C$), and urgency ($U$). Each is normalized as $\hat{x} = (x - 1)/4$.

$$\text{Score} = 100 \times \left(0.30\,\hat{S} + 0.20\,\hat{N} + 0.20\,\hat{P} + 0.15\,\hat{C} + 0.15\,\hat{U}\right)$$

| Score | Tier | Description |
| --- | --- | --- |
| 75 to 100 | Tier 1 (Critical) | Immediate senior and independent escalation |
| 50 to under 75 | Tier 2 (High) | Priority examination or inquiry |
| 25 to under 50 | Tier 3 (Medium) | Preliminary inquiry or targeted referral |
| 0 to under 25 | Tier 4 (Low) | Standard handling, refer, or close with rationale |

**Override rules:** An allegation involving an executive or board member, imminent loss or destruction of evidence, a safety threat, or regulatory contact is placed in Tier 1 regardless of score.

**Example**

```python
from dataclasses import dataclass
from datetime import datetime, timedelta

WEIGHTS = {
    "severity": 0.30,
    "seniority": 0.20,
    "specificity": 0.20,
    "corroboration": 0.15,
    "urgency": 0.15,
}

# Calendar hours to complete the triage decision, by tier
TRIAGE_SLA_HOURS = {1: 72, 2: 120, 3: 240, 4: 336}


@dataclass
class Allegation:
    case_id: str
    severity: int
    seniority: int
    specificity: int
    corroboration: int
    urgency: int
    involves_executive_or_board: bool = False
    imminent_evidence_loss: bool = False


def normalise(value: int) -> float:
    """Map a 1-5 rating to the 0-1 range."""
    if not 1 <= value <= 5:
        raise ValueError("ratings must be between 1 and 5")
    return (value - 1) / 4


def score(a: Allegation) -> float:
    return 100 * sum(WEIGHTS[k] * normalise(getattr(a, k)) for k in WEIGHTS)


def assign_tier(a: Allegation, s: float) -> int:
    if a.involves_executive_or_board or a.imminent_evidence_loss:
        return 1  # override rule
    if s >= 75:
        return 1
    if s >= 50:
        return 2
    if s >= 25:
        return 3
    return 4


if __name__ == "__main__":
    received = datetime(2026, 11, 9, 9, 0)
    cases = [
        Allegation("A", 5, 5, 4, 3, 5, involves_executive_or_board=True),
        Allegation("B", 2, 1, 2, 1, 1),
        Allegation("C", 4, 2, 5, 4, 3),
    ]
    for a in cases:
        s = score(a)
        t = assign_tier(a, s)
        override = a.involves_executive_or_board or a.imminent_evidence_loss
        due = received + timedelta(hours=TRIAGE_SLA_HOURS[t])
        print(
            f"case={a.case_id} score={s:.2f} tier={t} "
            f"override={'yes' if override else 'no'} "
            f"triage_due={due:%Y-%m-%d %H:%M}"
        )
```

**Output**



```
case=A score=87.50 tier=1 override=yes triage_due=2026-11-12 09:00
case=B score=12.50 tier=4 override=no triage_due=2026-11-23 09:00
case=C score=66.25 tier=2 override=no triage_due=2026-11-14 09:00
```

**Design notes:**

- Weights and tier cutoffs should be calibrated against the organization's history and approved by the compliance function and audit committee. They are [Inference]-level illustrations here.
- Re-score when new facts arrive. A tip that starts at Tier 3 can move to Tier 2 after corroboration.
- Log the inputs and rationale for each rating so the score is auditable.
- Acknowledgment and feedback clocks under external rules (for example, the EU Directive's 7-day acknowledgment) are separate from internal triage clocks and should be tracked independently.

#### 7.5 Triage Outcomes and Service Levels

| Outcome | When used | Required documentation |
| --- | --- | --- |
| **Close, no predication or out of scope** | Allegation is non-specific, non-verifiable, or outside mandate and not otherwise risky | Rationale and approver, retained |
| **Refer** | Matter belongs to HR, security, legal, EHS, or business management | Referral note and tracking of outcome |
| **Preliminary inquiry** | Allegation has some substance but predication is not yet sufficient | Scope, time box, and approver |
| **Full examination** | Predication established | Predication memo, plan, and authorization |
| **Immediate escalation** | Executive involvement, safety, regulatory contact, or imminent evidence loss | Notification record and preservation steps |

| Tier | Acknowledge reporter | Initial triage decision | Senior notification |
| --- | --- | --- | --- |
| 1 | Within 1 business day | Within 3 days | Same day to general counsel and audit committee chair as applicable |
| 2 | Within 2 business days | Within 5 days | Within 2 business days to compliance leadership |
| 3 | Within 2 business days | Within 10 days | Periodic reporting |
| 4 | Within 2 business days | Within 14 days | Periodic reporting |

These targets are illustrative internal service levels, and legal minimums may be stricter in some jurisdictions.

#### 7.6 Triage Decision Flow

```mermaid
flowchart TD
    A["Allegation received"] --> B["Log, assign case ID, acknowledge, check for conflicts"]
    B --> C{"Imminent risk: safety, evidence loss, regulator contact?"}
    C -- Yes --> D["Immediate escalation and preservation"]
    C -- No --> E{"Subject is executive, board member, or controls the process?"}
    E -- Yes --> F["Route to audit committee chair and independent counsel"]
    E -- No --> G["Classify and score"]
    D --> G
    F --> G
    G --> H{"Predication sufficient?"}
    H -- Yes --> I["Authorize full examination with predication memo"]
    H -- Partly --> J["Time-boxed preliminary inquiry"]
    H -- No --> K{"Belongs to another function?"}
    K -- Yes --> L["Refer and track outcome"]
    K -- No --> M["Close with documented rationale"]
    J --> N{"New facts establish predication?"}
    N -- Yes --> I
    N -- No --> M
    I --> O["Notify reporter of status where appropriate and update metrics"]
    L --> O
    M --> O
```

---

### 8. Preliminary Inquiry

A preliminary inquiry gathers enough facts, quietly and cheaply, to decide whether predication exists. It is narrower than a full examination.

#### 8.1 The Fraud Theory Approach

The fraud theory approach is a structured method for investigating allegations from limited facts:

1. **Analyze available data** (the allegation, records, and context).
2. **Create a hypothesis** (a plausible scheme and who benefits).
3. **Test the hypothesis** (documents, data, interviews, analytics).
4. **Refine and amend** (revise or discard hypotheses as results arrive).

Always form competing hypotheses, including benign explanations, to avoid confirmation bias. Document each theory and the facts that support or contradict it.

#### 8.2 Typical Preliminary Steps

1. Confirm scope and limit the circle of knowledge to a need-to-know team
2. Run conflict checks on every team member
3. Issue legal hold or targeted preservation where records are at risk, without alerting the subject
4. Pull key records quietly through IT or finance, for example vendor master, payment history, approval logs, and access logs
5. Run targeted analytics (duplicates, thresholds, Benford-type tests where volume permits, master data matching, gap analysis)
6. Review public records and open-source information within legal and policy limits
7. Check for prior complaints, audit findings, and related cases
8. Assess control environment and opportunity for the alleged scheme
9. Decide: escalate to full examination, refer, or close

#### 8.3 Limits and Cautions

- **Time-box** the inquiry, for example to 10 business days [heuristic], and re-approve extensions.
- **Avoid tipping off.** Do not confront the subject or request explanations from the subject's peers early on.
- **Do not conduct invasive steps** (forensic imaging of personal devices, covert monitoring, interviews) until predication and legal review support them.
- **Respect employment and privacy law.** Monitoring and mailbox review rules vary widely by jurisdiction.
- **Take exigent protective steps when needed**, such as suspending system access, securing physical records, or freezing payments, in coordination with legal and HR.
- **Document** methods, queries, and results so that work can be reproduced.

---

### 9. Case Management, Metrics, and Quality Assurance

#### 9.1 Hotline and Triage Metrics

| Metric | Formula |
| --- | --- |
| **Report rate** | $\text{Reports per 100 employees} = (R / H) \times 100$ where $R$ = reports, $H$ = headcount |
| **Anonymous rate** | $A / R$ where $A$ = anonymous reports |
| **Substantiation rate** | $S / K$ where $S$ = substantiated and $K$ = closed investigated cases |
| **Time to acknowledge, triage, and close** | Median and 90th percentile |
| **Retaliation reports** | Count and percentage with outcomes |
| **Mix by category and location** | Distribution across fraud tree branches and sites |

**Example:** A company with $H = 4{,}200$ employees receives $R = 63$ reports in a year, of which $A = 21$ are anonymous. It closes $K = 48$ investigated cases, of which $S = 19$ are substantiated.

$$\text{Report rate} = \frac{63}{4200} \times 100 = 1.5 \text{ per 100 employees}$$



$$\text{Anonymous rate} = \frac{21}{63} \approx 33.3\%$$



$$\text{Substantiation rate} = \frac{19}{48} \approx 39.6\%$$

**Interpretation:** External benchmark reports commonly show report rates in the low single digits per 100 employees, but benchmarks vary by industry and edition [Unverified; verify current benchmarks]. A very low report rate can indicate low awareness or low trust rather than low misconduct. A very high anonymous share can indicate fear of retaliation.

#### 9.2 Quality Assurance

- Test the hotline periodically with controlled test reports to verify routing, timing, and intake quality.
- Review a sample of closed cases for predication logic, documentation, and consistency.
- Track repeat subjects and repeat locations across cases.
- Survey employees on awareness and trust in the reporting process.
- Report summarized results to the audit committee on a regular schedule.
- Feed root causes into control remediation, and notify the reporter of closure where policy permits.

---

### 10. Worked Example

**Scenario:** A manufacturer receives an anonymous web portal report. It alleges that a procurement manager approves invoices from a facilities vendor, "Apex Facilities," in amounts just under the $10,000 limit that requires a second approver, and that the vendor is connected to the manager personally.

**Step 1: Intake.** The platform issues a case number and PIN. The intake record captures the vendor name, the approval limit, a six-month period, and the reporter's statement that they saw the approval queue directly. The conflict check confirms no investigator has ties to the subject or the vendor. The report is acknowledged within one business day.

**Step 2: Initial triage.** Ratings: severity 3, seniority 2 (manager level), specificity 4, corroboration 1 (nothing independent yet), urgency 3.

$$\text{Score} = 100 \times (0.30 \times 0.50 + 0.20 \times 0.25 + 0.20 \times 0.75 + 0.15 \times 0 + 0.15 \times 0.50) = 42.5$$

The score of 42.5 places the case in Tier 3. No override applies, so the decision is a time-boxed preliminary inquiry.

**Step 3: Preliminary inquiry (quiet analytics and records).**

| Test | Result |
| --- | --- |
| Invoice count and amounts | 14 invoices in 6 months, total $137,200, average $9,800, each between $9,400 and $9,950 |
| Share of vendor invoices below the $10,000 limit | 14 of 14 (100 percent), compared with 22 percent for peer vendors in the same category |
| Master data match | The vendor's remittance address matches an address in the employee master file |
| Purchase order and receiving evidence | Receiving records exist for only 5 of the 14 invoices |
| Approval pattern | The same manager approved all 14 invoices as sole approver |

**Probability check [illustrative, assumes independence]:** If each invoice independently had a 22 percent chance of falling below the limit, the probability that all 14 do is:

$$0.22^{14} \approx 6.2 \times 10^{-10}$$

The pattern is very unlikely to arise by chance, though invoice amounts are not truly independent (recurring services can have stable prices), so this supports but does not prove a scheme.

**Step 4: Re-score.** Corroboration is re-rated from 1 to 4.

$$\text{Score} = 100 \times (0.30 \times 0.50 + 0.20 \times 0.25 + 0.20 \times 0.75 + 0.15 \times 0.75 + 0.15 \times 0.50) = 53.75$$

The score of 53.75 moves the case to Tier 2.

**Step 5: Predication decision.** The tip was specific, the data independently corroborates it, and competing hypotheses remain open: a shell vendor, a kickback arrangement, or legitimate recurring work with a benign address overlap. Predication is judged sufficient for a full examination. General counsel directs the work, a legal hold is issued, access logs are preserved, and the audit committee chair is notified given the control override indicators.

**Step 6: Next actions.** Before any interview, the team analyzes vendor bank details, pricing against market, services delivered, and related-party disclosures. The $137,200 is treated as **amount at risk**, not as a loss, until services and pricing are tested. The reporter is informed through the portal that the report has been reviewed and is being addressed, without disclosing details.

---

### 11. Common Pitfalls

- Starting an examination on rumor, bias, or a single behavioral red flag
- Failing to document why predication did or did not exist
- Treating anonymous tips as automatically unreliable, or named tips as automatically reliable
- Routing allegations about executives through management
- Asking intake staff to judge guilt or promising absolute confidentiality
- Letting managers sit on complaints instead of forwarding them to case management
- Confronting the subject or alerting peers before records are preserved
- Failing to preserve records promptly once an inquiry is anticipated
- Attempting to unmask anonymous reporters
- Closing cases without rationale or reporter notification
- Using confidentiality or separation agreements that discourage reporting to regulators
- Not re-scoring when new facts arrive
- Ignoring low-volume reporting as if it signals low risk
- Skipping periodic testing of hotline and triage processes

---

### 12. Checklist

1. Maintain multiple intake channels, including a third-party operated hotline with anonymity options and two-way communication.
2. Publicize the channels and the non-retaliation policy to employees and third parties.
3. Use scripted intake that captures facts neutrally, without promises or conclusions.
4. Log every allegation with a unique ID, and run conflict checks before assignment.
5. Acknowledge receipt within defined service levels, tracking legal minimums separately.
6. Classify by category, score severity and credibility, and apply override rules.
7. Route independently when executives, finance leadership, or control owners are implicated.
8. Preserve evidence early and limit the circle of knowledge.
9. Run time-boxed preliminary inquiries with competing hypotheses before invasive steps.
10. Document predication decisions, rationale, and approvals.
11. Involve counsel for privilege, employment, privacy, and self-disclosure questions.
12. Track metrics, test the channel, and report to the audit committee regularly.
13. Close cases with documented dispositions, notify reporters where appropriate, and feed lessons into control improvements.

---

**Conclusion**

Predication, allegation intake, and hotline triage form the front end of every defensible fraud examination. Intake channels must be trusted, accessible, and independent, so that allegations arrive at all. Triage must be structured, auditable, and independence-aware, so that serious matters are escalated and weak ones are handled proportionately. Predication, documented as a reasoned judgment from the totality of circumstances, is the gate between monitoring and examination. Handled well, these processes protect reporters and the accused, preserve evidence, support legal and regulatory expectations, and give the board and management confidence that allegations are taken seriously and handled fairly.

**Related Topics**

- Fraud examination planning and the fraud theory approach
- Evidence preservation, legal hold, and chain of custody
- Interviewing techniques and Upjohn warnings
- Whistleblower protection laws and anti-retaliation programs
- Audit committee oversight and board reporting
- Data analytics for fraud detection (duplicate payments, threshold testing, master data matching)
- Privilege in internal investigations
- Fraud risk assessment and the fraud tree
- Voluntary self-disclosure and cooperation with regulators
- Control remediation and root cause analysis after substantiated cases
- Cross-border data privacy considerations in investigations
- Corporate compliance program evaluation