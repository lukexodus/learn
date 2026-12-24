## COSO and ACFE Fraud Risk Management Guide


### Scope and Learning Objectives

This topic covers the *Fraud Risk Management Guide* (2016), jointly published by the Committee of Sponsoring Organizations of the Treadway Commission (COSO) and the Association of Certified Fraud Examiners (ACFE). The guide is a practical companion to the COSO *Internal Control, Integrated Framework* (2013). That framework is a principles-based standard of five components and seventeen principles for designing and evaluating internal control, and its Principle 8 requires management to consider the potential for fraud. The guide expands Principle 8 into a complete fraud risk management program with its own five principles, points of focus, and illustrative tools.

The guide is voluntary and non-prescriptive. It does not mandate specific controls, and its application varies by entity size, industry, and legal environment. It was published in 2016 and aligned to the 2013 internal control framework. COSO and the ACFE may issue updates or supplementary materials, so verify the current edition and any related publications on the official COSO and ACFE sites before citing it.

**Key Points**

- The guide defines **five fraud risk management principles**, each aligned to a component of the COSO 2013 internal control framework.
- It treats fraud risk management as a **program** with governance, assessment, control activities, investigation and corrective action, and monitoring, and not as a one-time assessment.
- It covers fraudulent financial reporting, misappropriation of assets, corruption, and related misconduct, including management override of controls.
- The **fraud risk assessment** is the analytical core: identify inherent fraud risks, assess likelihood and significance, respond, and evaluate residual risk.
- The guide emphasizes **proactive data analytics**, a **speak-up culture**, a defined **investigation protocol**, and **continuous monitoring**.
- A fraud risk management program provides reasonable assurance and not a guarantee. Collusion and management override can defeat well-designed controls.

---

### Background and Positioning

#### Relationship to Other Publications

| Publication | Focus | Relationship to the Guide |
| --- | --- | --- |
| COSO *Internal Control, Integrated Framework* (2013) | Internal control over operations, reporting, and compliance | The guide operationalizes Principle 8 (consider the potential for fraud) |
| COSO *Enterprise Risk Management: Integrating with Strategy and Performance* (2017) | Enterprise risk, strategy, and performance | Fraud risk is one risk category within the enterprise risk portfolio |
| ACFE *Report to the Nations* | Biennial global occupational fraud study | Empirical source for scheme prevalence, detection methods, and perpetrator characteristics |
| COSO *Fraudulent Financial Reporting 1998–2007* | Analysis of SEC enforcement actions | Evidence on financial statement fraud perpetrators and schemes |
| AICPA AU-C 240, PCAOB AS 2401, IAASB ISA 240 | Auditor responsibilities regarding fraud | Auditor standards, distinct from management's program but informed by it |
| Sarbanes-Oxley Act (Sections 301, 302, 404) | Complaint procedures, certifications, ICFR reporting | Legal drivers for several program elements |
| U.S. DOJ guidance on evaluating corporate compliance programs | Compliance program effectiveness | Overlaps with governance, risk assessment, and investigation principles |

#### Why a Dedicated Guide

Principle 8 is a single statement within seventeen principles. Organizations that treated it as a checkbox often produced generic fraud risk assessments that omitted scheme-level analysis and had no defined response to allegations. The guide provides the structure for a standing program with defined ownership, documentation, and feedback loops.

---

### Definitions and Fundamental Concepts

| Term | Meaning (paraphrased) |
| --- | --- |
| **Fraud** | An intentional act involving deception to obtain an unjust or illegal advantage |
| **Fraud risk** | The possibility that fraud will occur and affect the achievement of objectives |
| **Fraud risk factor** | A condition or event indicating an incentive or pressure, an opportunity, or an attitude or rationalization associated with fraud |
| **Inherent fraud risk** | Fraud risk before considering controls and other responses |
| **Residual fraud risk** | Fraud risk remaining after controls and other responses |
| **Fraud risk tolerance** | The level of fraud risk the organization is willing to accept, informed by its risk appetite |
| **Preventive control** | A control designed to stop fraud before it occurs |
| **Detective control** | A control designed to discover fraud that has occurred |
| **Corrective action** | Steps taken after fraud is identified to remediate harm and prevent recurrence |
| **Management override** | Management's ability to circumvent controls, which is a fraud risk in every organization |

#### Categories of Fraud Considered

The guide aligns with the three categories commonly used in practice (consistent with the ACFE Occupational Fraud and Abuse Classification System, or "fraud tree"):

| Category | Description | Examples |
| --- | --- | --- |
| **Fraudulent financial reporting** | Intentional misstatement or omission in financial statements | Premature revenue recognition, concealed liabilities, improper asset valuation |
| **Misappropriation of assets** | Theft or misuse of organizational assets | Skimming, check tampering, payroll fraud, inventory theft |
| **Corruption** | Misuse of position for personal gain | Bribery, kickbacks, conflicts of interest, bid rigging |
| **Other misconduct and fraud-related risks** | Violations affecting integrity and compliance | Illegal acts, cyber-enabled fraud, data manipulation, non-financial reporting misstatement |

#### Fraud Triangle Refresher

The **Fraud Triangle** (Cressey, 1953) holds that fraud tends to occur when three conditions coexist: perceived non-shareable pressure (incentive), perceived opportunity, and rationalization. The guide's fraud risk assessment uses these dimensions to structure risk factors. Extensions such as the Fraud Diamond (adding capability) and the Fraud Pentagon (adding competence and arrogance) can supplement the assessment.

---

### The Five Fraud Risk Management Principles

```mermaid
flowchart TD
    P1["Principle 1: Fraud Risk Governance"] --> P2["Principle 2: Fraud Risk Assessment"]
    P2 --> P3["Principle 3: Fraud Control Activities"]
    P3 --> P4["Principle 4: Fraud Investigation and Corrective Action"]
    P4 --> P5["Principle 5: Fraud Risk Management Monitoring"]
    P5 -. "findings and feedback" .-> P1
    P5 -. "updated risks" .-> P2
    P4 -. "lessons learned" .-> P3
```

The guide presents the principles as interrelated. A weakness in one weakens the others, and monitoring results feed back into governance and assessment.

#### Alignment With COSO 2013 Components

| Fraud Risk Management Principle | COSO 2013 Component | Related COSO 2013 Principles |
| --- | --- | --- |
| 1. Fraud risk governance | Control Environment | 1, 2, 3, 4, 5 |
| 2. Fraud risk assessment | Risk Assessment | 6, 7, 8, 9 |
| 3. Fraud control activities | Control Activities | 10, 11, 12 |
| 4. Fraud investigation and corrective action | Information and Communication (with links to Monitoring) | 13, 14, 15, 17 |
| 5. Fraud risk management monitoring | Monitoring Activities | 16, 17 |

The mapping above is an interpretive summary. Confirm the precise alignment in the published guide.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-labelledby="frm-title">
<title id="frm-title">Fraud Risk Management Program Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Fraud Risk Management Program Lifecycle (svg_diagram)</text>
<rect x="270" y="50" width="220" height="50" rx="8" fill="#e0f7fa" stroke="#00838f" />
<text x="380" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">1. Governance</text>
<text x="380" y="89" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Policy, roles, tone, accountability</text>
<rect x="530" y="130" width="200" height="50" rx="8" fill="#f3e8fd" stroke="#6a1b9a" />
<text x="630" y="152" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">2. Risk Assessment</text>
<text x="630" y="169" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Identify, rate, respond</text>
<rect x="470" y="260" width="220" height="50" rx="8" fill="#e6f4ea" stroke="#1e7e34" />
<text x="580" y="282" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">3. Control Activities</text>
<text x="580" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Preventive and detective</text>
<rect x="70" y="260" width="220" height="50" rx="8" fill="#fde8e8" stroke="#b00020" />
<text x="180" y="282" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">4. Investigation</text>
<text x="180" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Response and corrective action</text>
<rect x="30" y="130" width="200" height="50" rx="8" fill="#fff4e5" stroke="#b36b00" />
<text x="130" y="152" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">5. Monitoring</text>
<text x="130" y="169" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Evaluate and report</text>
<line x1="490" y1="75" x2="600" y2="128" stroke="#555555" stroke-width="1.5" />
<line x1="630" y1="182" x2="600" y2="258" stroke="#555555" stroke-width="1.5" />
<line x1="468" y1="285" x2="292" y2="285" stroke="#555555" stroke-width="1.5" />
<line x1="160" y1="258" x2="140" y2="182" stroke="#555555" stroke-width="1.5" />
<line x1="150" y1="128" x2="268" y2="75" stroke="#555555" stroke-width="1.5" />
<text x="380" y="365" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Results feed back: monitoring and investigation lessons update governance and the assessment</text>
</svg>

---

### Principle 1: Fraud Risk Governance

**Statement (paraphrased):** The organization establishes and communicates a fraud risk management program that demonstrates the expectations of the board and senior management and their commitment to high integrity and ethical values regarding managing fraud risk.

#### Program Elements

| Element | Description |
| --- | --- |
| Fraud risk management policy | Documents the organization's stance, definitions, scope, roles, and consequences |
| Board and audit committee oversight | Approves the program, receives reports, and challenges management |
| Senior management ownership | An accountable executive (for example, CFO, chief compliance officer, or chief risk officer) manages the program |
| Defined roles across three lines | Management owns risk; compliance and risk functions provide expertise and challenge; internal audit provides independent assurance |
| Code of conduct and ethics standards | Specific, communicated, and acknowledged by employees and relevant third parties |
| Tone at the top and middle | Leaders model behavior and reinforce expectations through actions and communications |
| Training and awareness | Role-based training for all staff, managers, and high-risk functions |
| Conflict-of-interest and disclosure processes | Annual and event-driven disclosures, verified by data matching |
| Incentive and compensation alignment | Metrics balanced against integrity, with clawback provisions where permitted |
| Resources | Adequate budget, tools, and authority |
| Accountability | Consistent discipline regardless of seniority |

#### Governance Documentation

A fraud risk management policy typically includes: purpose and scope, definitions, roles and responsibilities, reporting channels, non-retaliation commitment, investigation principles, disciplinary and referral approach, and review cycle. Requirements vary by jurisdiction, and counsel should review the policy.

#### Responsibilities Matrix

| Role | Fraud Risk Management Responsibility |
| --- | --- |
| Board of directors | Oversight; approves tolerance and program; receives escalation of significant matters |
| Audit committee | Oversees assessment, program effectiveness, whistleblower process, and management override safeguards |
| CEO and senior executives | Set culture; provide resources; own program outcomes |
| Fraud risk management lead | Coordinates assessment, training, reporting, and program documentation |
| Business unit and process owners | Identify risks and operate controls in their areas |
| Compliance and legal | Policies, regulatory obligations, investigation oversight, and privilege management |
| Human resources | Background checks within legal limits, discipline, exit interviews, and training |
| Internal audit | Independent evaluation of program design and operation; may advise but should preserve independence |
| IT and data analytics | Access controls, data availability, and monitoring tools |
| All employees | Comply with policies and report concerns |

---

### Principle 2: Fraud Risk Assessment

**Statement (paraphrased):** The organization performs comprehensive fraud risk assessments to identify specific fraud schemes and risks, assess their likelihood and significance, evaluate existing fraud control activities, and implement actions to mitigate residual fraud risks.

The assessment is the central analytical activity and links to COSO 2013 Principle 8. It should be performed periodically and when significant change occurs.

#### Assessment Process

```mermaid
flowchart TD
    A["Plan: scope, team, methodology, documentation standards"] --> B["Gather information: business, processes, loss history, industry data"]
    B --> C["Identify inherent fraud risks and schemes by process and entity"]
    C --> D["Assess likelihood and significance"]
    D --> E["Map existing controls and evaluate design and operation"]
    E --> F["Determine residual risk"]
    F --> G{"Within fraud risk tolerance?"}
    G -- "No" --> H["Design and implement responses; assign owners and dates"]
    G -- "Yes" --> I["Accept and document rationale"]
    H --> J["Report to management and audit committee"]
    I --> J
    J --> K["Update on change and at defined intervals"]
    K --> B
```

#### Step 1: Plan the Assessment

| Planning Item | Considerations |
| --- | --- |
| Scope | Entities, business units, processes, geographies, third parties |
| Team | Cross-functional: finance, operations, compliance, legal, HR, IT, internal audit, and fraud specialists |
| Methodology | Common taxonomy, rating scales, documentation templates |
| Independence | Process owners participate, and internal audit or an independent facilitator supports objectivity |
| Cadence | Periodic (often annual) and event-driven |

#### Step 2: Identify Inherent Fraud Risks

The guide recommends considering a broad range of **schemes** and **fraud risk factors**, organized by business process and by who might commit them (employees, management, vendors, customers, and other third parties).

**Risk factor categories (Fraud Triangle)**

| Dimension | Examples |
| --- | --- |
| Incentive or pressure | Aggressive targets, compensation tied to short-term results, personal financial stress, covenant pressure, market expectations |
| Opportunity | Weak controls, complex transactions, significant estimates, dominant management, decentralized operations, reliance on third parties |
| Attitude or rationalization | Poor tone, history of violations, tolerance of rule bending, perceived unfairness |

**Information sources for identification**

| Source | Use |
| --- | --- |
| Brainstorming workshops | Surface scheme ideas from people close to processes |
| Interviews and surveys | Understand pressures, culture, and control weaknesses |
| Process walkthroughs and flowcharts | Locate points of concentrated authority or weak review |
| Prior incidents, hotline reports, audit findings | Internal loss history |
| External data | ACFE *Report to the Nations*, regulatory enforcement actions, industry fraud cases |
| Data analytics | Anomaly detection to test whether suspected schemes show signs |
| Management override scenarios | Journal entries, estimates, unusual transactions |

#### Step 3: Assess Likelihood and Significance

Each identified risk is rated on both dimensions. The guide notes that significance includes quantitative impact and also qualitative factors such as reputational, legal, and regulatory consequences.

**Illustrative rating scales** (calibrate to the organization, because these are not COSO standards)

| Rating | Likelihood (annual) | Significance (financial and qualitative) |
| --- | --- | --- |
| 1 Remote | Under 5% | Immaterial; no external exposure |
| 2 Unlikely | 5% to 20% | Minor; internal consequences |
| 3 Possible | 20% to 50% | Moderate; potential regulatory attention |
| 4 Likely | 50% to 80% | Major; likely regulatory or reputational damage |
| 5 Almost certain | Over 80% | Severe; threatens viability or triggers major sanctions |

A simple combined score is:

$$\text{Risk Score}=\text{Likelihood Rating}\times\text{Significance Rating}$$

Multiplying ordinal ratings is a convenience and has known weaknesses: it treats ordinal ranks as cardinal numbers and can rank very different risks equally. Use it for sorting and supplement it with judgment.

#### Step 4: Map and Evaluate Existing Controls

For each risk, document the preventive and detective controls that address the specific scheme, their owners, and their evaluated design and operating effectiveness. Controls should map to **schemes**, not just to processes. A generic "approval of payments" control does not address a fictitious vendor scheme unless vendor setup and verification are covered.

#### Step 5: Determine Residual Risk

Residual risk reflects how much inherent risk remains after considering the effectiveness of controls:

$$\text{Residual Risk}=\text{Inherent Risk}\times(1-e)$$

where $e\in[0,1]$ is the judged effectiveness of the controls. Effectiveness is a judgment, so apply conservatively where collusion or override can defeat the control.

#### Step 6: Respond to Residual Risk

| Response | Description | Example |
| --- | --- | --- |
| Avoid | Cease the activity | Exit a market that requires paying agents in a high-corruption setting |
| Reduce | Add or strengthen controls | Independent vendor validation, data analytics, mandatory leave |
| Share | Transfer part of the risk | Crime or fidelity insurance, contract indemnities |
| Accept | Tolerate within appetite | Low-value petty cash risk, documented and monitored |

#### Fraud Risk Register Example

All values are **illustrative assumptions**.

| ID | Process | Scheme | Perpetrator | Inherent L | Inherent S | Inherent Score | Key Controls | Effectiveness (e) | Residual Score | Response |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-01 | Procure-to-pay | Fictitious vendor | Employee | 3 | 4 | 12 | Vendor onboarding verification; segregated vendor master and payment | 0.6 | 4.8 | Add vendor-employee data matching |
| FR-02 | Procure-to-pay | Kickbacks from vendors | Employee and vendor | 3 | 4 | 12 | Competitive bidding; conflict disclosures | 0.4 | 7.2 | Rotation; price benchmarking; hotline promotion |
| FR-03 | Financial close | Management override of journal entries | Management | 2 | 5 | 10 | Manual JE approval; JE analytics | 0.5 | 5.0 | Independent JE testing; restrict posting access |
| FR-04 | Order-to-cash | Premature revenue recognition | Management and sales | 3 | 5 | 15 | Contract review; cutoff testing | 0.4 | 9.0 | Side-letter attestation; independent revenue review |
| FR-05 | Payroll | Ghost employees | Employee | 2 | 3 | 6 | HR-payroll reconciliation | 0.8 | 1.2 | Accept and monitor |
| FR-06 | Expenses | Inflated reimbursements | Employee | 4 | 2 | 8 | Receipt requirements; manager approval | 0.6 | 3.2 | Automated policy checks |

**Output (ranked by residual score)**

| Rank | Risk | Residual Score |
| --- | --- | --- |
| 1 | FR-04 Premature revenue recognition | 9.0 |
| 2 | FR-02 Kickbacks | 7.2 |
| 3 | FR-03 Management override | 5.0 |
| 4 | FR-01 Fictitious vendor | 4.8 |
| 5 | FR-06 Inflated reimbursements | 3.2 |
| 6 | FR-05 Ghost employees | 1.2 |

**Conclusion:** Management-involved schemes dominate residual risk because controls designed for employees are least effective against people who can override them. The effectiveness figures are judgments, and sensitivity testing (for example, reducing $e$ by 0.2 for each override-prone control) shows whether the ranking is stable.

**Example: Residual score computation in Python**

```python
import pandas as pd

register = pd.DataFrame({
    "id": ["FR-01","FR-02","FR-03","FR-04","FR-05","FR-06"],
    "likelihood": [3,3,2,3,2,4],
    "significance": [4,4,5,5,3,2],
    "effectiveness": [0.6,0.4,0.5,0.4,0.8,0.6],
})

register["inherent"] = register["likelihood"] * register["significance"]
register["residual"] = register["inherent"] * (1 - register["effectiveness"])

# Sensitivity: reduce effectiveness by 0.2 where override or collusion can defeat the control
override_prone = ["FR-02", "FR-03", "FR-04"]
adj = register.copy()
mask = adj["id"].isin(override_prone)
adj.loc[mask, "effectiveness"] = (adj.loc[mask, "effectiveness"] - 0.2).clip(lower=0)
adj["residual_stressed"] = adj["inherent"] * (1 - adj["effectiveness"])

print(adj[["id","inherent","residual","residual_stressed"]]
      .sort_values("residual_stressed", ascending=False))
```

**Output**

```text
      id  inherent  residual  residual_stressed
3  FR-04        15       9.0               10.5
1  FR-02        12       7.2                9.6
2  FR-03        10       5.0                6.0
0  FR-01        12       4.8                4.8
5  FR-06         8       3.2                3.2
4  FR-05         6       1.2                1.2
```

The stressed ranking has the same order but a wider gap between management-involved schemes and employee-level schemes. Because the order is unchanged, the prioritization is robust to this particular stress. A different stress could change it.

#### Fraud Risk Heat Map

```mermaid
quadrantChart
    title Illustrative Residual Fraud Risk Prioritization
    x-axis Low Likelihood --> High Likelihood
    y-axis Low Significance --> High Significance
    quadrant-1 Escalate and respond
    quadrant-2 Prepare and monitor
    quadrant-3 Accept and automate
    quadrant-4 Reduce routinely
    "Premature revenue recognition": [0.60, 0.95]
    "Kickbacks": [0.60, 0.80]
    "Management override": [0.40, 0.95]
    "Fictitious vendor": [0.60, 0.80]
    "Inflated reimbursements": [0.80, 0.40]
    "Ghost employees": [0.40, 0.60]
```

Quadrant placement here is illustrative and is based on the inherent ratings in the register above.

#### Risk Assessment Documentation

Documentation commonly includes: assessment methodology and scales, participants and dates, scheme-level risk register, control mapping and evaluation, residual risk conclusions, response plans with owners and dates, approval by management, and reporting to the audit committee. Retained documentation helps support management's assertions, external auditor reliance, and regulatory inquiries.

---

### Principle 3: Fraud Control Activities

**Statement (paraphrased):** The organization selects, develops, and deploys preventive and detective fraud control activities to mitigate the risk of fraud events occurring or not being detected in a timely manner.

#### Preventive and Detective Balance

| Type | Purpose | Examples |
| --- | --- | --- |
| Preventive | Reduce likelihood of fraud | Segregation of duties, access restrictions, authorization limits, vendor onboarding checks, background screening within legal limits, training, conflict-of-interest declarations |
| Detective | Reduce time to discovery and signal consequence | Data analytics, reconciliations, surprise audits, exception reports, hotline, forced leave review, continuous monitoring |

Prevention alone is insufficient because determined perpetrators, especially managers or colluding parties, can defeat it. Detection also deters through perceived probability of detection.

#### Controls Mapped to Common Schemes

| Scheme | Preventive Controls | Detective Controls |
| --- | --- | --- |
| Fictitious vendors | Independent vendor verification (tax ID, address, bank account); segregation of vendor master and payment | Vendor-employee data matching; analysis of vendors with only one invoice or sequential invoices; bank account duplicates |
| Kickbacks and bid rigging | Competitive tendering; independent evaluation panels; conflict disclosures; rotation of buyers | Price benchmarking; win-rate analysis; vendor concentration analytics; hotline |
| Payroll fraud | HR-payroll segregation; approval of changes; timekeeping controls | Payroll-to-HR reconciliation; terminated-employee payment checks; duplicate bank account analysis |
| Cash skimming and lapping | Segregation of cash handling, recording, and reconciliation; deposits intact and prompt | Surprise cash counts; delayed deposit analytics; mandatory consecutive leave |
| Expense fraud | Receipt requirements; policy-based automated checks | Duplicate receipt detection; round-amount and weekend patterns; approver-requester concentration |
| Financial statement manipulation | Independent review of significant estimates; related-party controls; sub-certifications | Journal entry testing; analytical review; whistleblower channels; audit committee inquiry |
| Management override | Restrict journal entry posting rights; independent approval of unusual transactions | Late and manual JE analytics; review of estimates for bias; direct audit committee access for internal audit |
| Cyber-enabled fraud (for example, business email compromise) | Call-back verification of changed payment instructions; multi-factor authentication | Anomaly detection on payment changes; monitoring of privileged access |

#### Data Analytics as a Fraud Control

The guide encourages proactive analytics as a detective control. Syntax below is generic SQL and varies by database engine. Adapt table and column names.

**Example: Payments clustered just below an approval threshold**

```sql
SELECT approver_id,
       COUNT(*)                       AS n_payments,
       SUM(amount)                    AS total_amount
FROM   ap_payments
WHERE  amount BETWEEN 0.90 * 10000 AND 9999.99
  AND  payment_date >= CURRENT_DATE - INTERVAL '12 months'
GROUP  BY approver_id
HAVING COUNT(*) >= 10
ORDER  BY n_payments DESC;
```

**Example: Duplicate payment screen**

```sql
SELECT vendor_id, invoice_number, amount, COUNT(*) AS n
FROM   ap_payments
GROUP  BY vendor_id, invoice_number, amount
HAVING COUNT(*) > 1;
```

Analytic hits are leads, not conclusions. Many have legitimate explanations, so each requires follow-up.

#### Detection Evidence and the Hotline

The ACFE *Report to the Nations* has consistently found that tips are the most common initial detection method, and that a substantial share of tips come from employees. Figures vary by edition, so verify before citing. Hotlines, case management, and non-retaliation protections therefore serve as central detective controls.

**Hotline program characteristics**

| Characteristic | Rationale |
| --- | --- |
| Multiple channels (phone, web, email, in-person) | Accessibility |
| Anonymous and confidential options | Reduces fear of retaliation |
| Independent operation, with direct audit committee access for matters involving senior management | Avoids conflicts of interest |
| Triage criteria and timelines | Consistent and prompt handling |
| Non-retaliation policy, enforced | Sustains trust |
| Communication to employees, vendors, and customers | Awareness and use |
| Metrics tracked | Volume, category, substantiation rate, time to close, retaliation complaints |

#### Control Selection Considerations

- **Cost versus benefit.** Controls should be proportionate to the risk.
- **Fit with the scheme.** Match controls to specific schemes identified in the assessment.
- **Collusion and override.** Include controls that do not depend on a single independent actor, such as analytics, rotation, and external confirmation.
- **Automation.** Automated controls reduce human error but depend on IT general controls.
- **Deterrence.** Visible detection capability affects perceived opportunity.

#### Fraud Deterrence Probability Illustration

If a scheme faces $m$ independent detection mechanisms with annual detection probabilities $p_i$, the probability that at least one detects it is:

$$P(\text{detect})=1-\prod_{i=1}^{m}(1-p_i)$$

**Example (illustrative):** Hotline $p_1=0.15$, analytics $p_2=0.20$, surprise audit $p_3=0.10$:

$$P(\text{detect})=1-(0.85)(0.80)(0.90)=1-0.612=0.388$$

**Output**

| Layers | Probability of Detection (Annual) |
| --- | --- |
| Hotline only | 15.0% |
| Hotline and analytics | 32.0% |
| Hotline, analytics, and surprise audit | 38.8% |

**Conclusion:** Layered controls improve detection odds. Independence of layers is rarely complete, because colluding or senior participants can influence several layers at once, so the multiplied value likely overstates actual detection [Inference].

---

### Principle 4: Fraud Investigation and Corrective Action

**Statement (paraphrased):** The organization establishes a communication process to obtain information about potential fraud and deploys a coordinated approach to investigation and corrective action to address fraud appropriately and in a timely manner.

#### Elements of a Response Protocol

| Element | Description |
| --- | --- |
| Intake and triage | Receive allegations from the hotline, management, audit, analytics, or external parties; classify by severity and subject |
| Conflict screening | Exclude anyone implicated or conflicted from the process; route allegations about senior management to the audit committee or board |
| Investigation plan | Define scope, hypotheses, evidence sources, team, and timeline |
| Legal oversight | Counsel directs or advises to manage privilege, employment, privacy, and regulatory issues |
| Evidence preservation | Legal hold, forensic imaging, chain of custody, and log retention |
| Investigation conduct | Objective, documented, proportionate, and consistent across cases |
| Interviews | Planned, sequenced, and conducted by trained personnel under legal and HR protocols |
| Reporting | Factual findings, root causes, and recommendations delivered to appropriate parties |
| Corrective action | Disciplinary action, recovery efforts, control remediation, and process fixes |
| Referral | Decisions on reporting to regulators or law enforcement, made with counsel |
| Disclosure and remediation | Evaluate obligations to auditors, regulators, insurers, and other stakeholders |
| Lessons learned | Feed findings into risk assessment and control design |

```mermaid
flowchart TD
    A["Allegation or detection"] --> B["Intake and logging"]
    B --> C["Triage: severity, subject, conflicts"]
    C --> D{"Involves senior management or material issue?"}
    D -- "Yes" --> E["Escalate to audit committee and outside counsel"]
    D -- "No" --> F["Investigation lead assigned with legal oversight"]
    E --> G["Plan: scope, hypotheses, preservation"]
    F --> G
    G --> H["Collect evidence and analyze data"]
    H --> I["Interviews in planned sequence"]
    I --> J["Findings and root cause analysis"]
    J --> K["Corrective action: discipline, recovery, control fixes, referral decisions"]
    K --> L["Report and lessons learned to risk assessment"]
```

#### Investigation Principles

1. **Objectivity.** Test competing hypotheses and document exculpatory evidence. Investigators should guard against confirmation bias and tunnel vision.
2. **Confidentiality.** Restrict information to those who need it, because premature disclosure can compromise the investigation and create defamation or retaliation risk.
3. **Proportionality and consistency.** Similar matters receive similar treatment regardless of the position of the subject.
4. **Legal compliance.** Employment, privacy, data protection, and evidence rules vary by jurisdiction.
5. **Independence.** Investigators should be free from conflicts, and matters implicating management should not be handled by that management.
6. **Documentation.** Preserve facts, sources, and methods, and separate facts from inferences.

#### Corrective Action Types

| Type | Examples |
| --- | --- |
| Personnel | Discipline up to termination, with HR and legal input |
| Recovery | Restitution, civil action, insurance claims, asset tracing |
| Control remediation | Close the gap exploited, with owner, date, and retesting |
| Process | Revise policies, approval flows, or system configurations |
| Cultural | Communicate (appropriately anonymized) outcomes to reinforce norms |
| External | Notifications to regulators, law enforcement, auditors, or insurers where required |

#### Investigation Metrics

| Metric | Purpose |
| --- | --- |
| Time from allegation to triage | Responsiveness |
| Time to close by severity | Efficiency and timeliness |
| Substantiation rate | Quality of intake and investigation |
| Recovery as a share of loss | Effectiveness of recovery |
| Recurrence rate | Whether remediation works |
| Discipline consistency across levels | Fairness and credibility |

---

### Principle 5: Fraud Risk Management Monitoring

**Statement (paraphrased):** The organization selects, develops, and performs ongoing evaluations to ascertain whether each of the five principles of fraud risk management is present and functioning, and communicates program deficiencies in a timely manner to parties responsible for taking corrective action, including senior management and the board.

#### Ongoing and Separate Evaluations

| Type | Description | Examples |
| --- | --- | --- |
| Ongoing | Embedded in operations | Continuous monitoring of KRIs, automated exception alerts, supervisory review |
| Separate | Periodic and scoped | Internal audit reviews of the program, external assessments, control self-assessments, post-investigation reviews |

#### Program Evaluation Questions

| Principle | Illustrative Evaluation Question |
| --- | --- |
| 1. Governance | Is there a current approved policy, an accountable owner, and regular board reporting? |
| 2. Assessment | Was the assessment performed at the required frequency, scheme-specific, and updated for change? |
| 3. Control activities | Do controls map to identified schemes, and have they been tested for design and operation? |
| 4. Investigation | Are allegations triaged and resolved within target times, and are matters involving management routed independently? |
| 5. Monitoring | Are deficiencies tracked to closure and reported to the audit committee? |

#### Key Fraud Indicators and Metrics

| Metric | Interpretation |
| --- | --- |
| Hotline reports per 100 employees | Persistently very low volume can indicate distrust or unawareness |
| Substantiation rate of reports | Very low may signal poor intake or frivolous use; very high may signal underreporting of minor issues |
| Percentage of employees completing training | Coverage of awareness |
| Survey results on willingness to report and perceived fairness | Cultural indicator |
| Analytics alert volume and true-positive rate | Quality of detective analytics |
| Number of control overrides and exceptions | Strength of control environment |
| Open remediation items past due | Follow-through |
| Fraud loss and recovery trends | Outcome indicator, noting that detection changes reported loss |

Trend analysis of a metric can use a standardized deviation:

$$z_t=\frac{x_t-\bar{x}}{s}$$

where $x_t$ is the current value, $\bar{x}$ the historical mean, and $s$ the historical standard deviation. Large $|z_t|$ signals unusual movement. The approach assumes reasonably stable data, so validate thresholds against actual patterns.

#### Reporting to the Board and Audit Committee

| Content | Purpose |
| --- | --- |
| Fraud risk profile and top residual risks | Informed oversight |
| Significant incidents and investigations (subject to privilege and confidentiality) | Accountability |
| Program metrics and culture indicators | Effectiveness evidence |
| Control deficiencies and remediation status | Follow-up |
| Emerging fraud risks | Forward-looking awareness |
| Resource and capability assessment | Adequacy of program |

---

### Points of Focus and Implementation Approach

The guide presents points of focus under each principle, which are illustrative considerations that help management judge whether the principle is present and functioning. They are not a checklist. Management may adopt different approaches suited to its context.

#### Phased Implementation

| Phase | Activities | Deliverables |
| --- | --- | --- |
| 1. Foundation | Secure board and executive sponsorship; designate program owner; draft policy | Policy, charter, responsibility matrix |
| 2. Baseline assessment | Perform the first comprehensive fraud risk assessment | Scheme-level risk register |
| 3. Control design | Close gaps for priority risks; select preventive and detective controls | Control enhancements, analytics use cases |
| 4. Response capability | Build investigation protocol, hotline, case management | Response plan, hotline procedures |
| 5. Monitoring | Define metrics, reporting, and evaluation cadence | Dashboard, internal audit plan |
| 6. Continuous improvement | Update on change, learn from incidents, benchmark | Annual program review |

#### Scaling for Entity Size

| Context | Considerations |
| --- | --- |
| Small entities | Limited segregation of duties makes owner or board involvement, bank statement review, rotation, and external services such as an outsourced hotline more important; documentation can be simpler |
| Large or multinational entities | Formal governance, process-level assessments across entities, centralized analytics, localized hotline and legal compliance |
| Public companies | Align with SOX 302 and 404 processes, audit committee complaint procedures, and external auditor expectations |
| Not-for-profit and public sector | Grants and donor restrictions, public accountability, and applicable oversight rules |
| Highly regulated industries | Integrate with sector compliance requirements, such as anti-money-laundering programs |

---

### Linkage to the COSO ERM Framework and Other Standards

| Standard | How the Guide Connects |
| --- | --- |
| COSO ERM (2017) | Fraud risk is identified, assessed, prioritized, and responded to within the enterprise risk portfolio, and fraud scenarios contribute to the portfolio view |
| COSO Internal Control (2013) | Provides the component structure; Principle 8 is the anchor |
| ISO 37001 (anti-bribery management systems) | Overlaps on governance, risk assessment, due diligence, and investigation for bribery |
| IIA Three Lines Model | Clarifies roles of management, risk and compliance functions, and internal audit |
| Auditing standards (AU-C 240, AS 2401, ISA 240) | External auditors assess fraud risk and management override independently, and may consider the entity's program in their risk assessment |
| U.S. Sentencing Guidelines and DOJ compliance guidance | Effective compliance and ethics program expectations parallel the governance, assessment, controls, and response elements |
| UK Bribery Act and Economic Crime and Corporate Transparency Act | Corporate offense and "adequate procedures" or "reasonable procedures" concepts relate to program design; scope and defenses vary |

Legal frameworks change and differ by jurisdiction. Confirm current applicability with counsel.

---

### Using the Guide in Forensic and Audit Contexts

| Use Case | Application |
| --- | --- |
| Program design and gap assessment | Benchmark the organization's program against the five principles and points of focus |
| Fraud risk assessment facilitation | Run scheme-level workshops, build the register, and test with analytics |
| Post-incident root cause analysis | Map failures to principles (for example, assessment omitted the scheme, controls missing, intake failed to escalate) |
| Expert analysis in disputes | Evaluate whether a program was reasonably designed and operating, noting that no program guarantees prevention |
| Internal audit program reviews | Use the principles as evaluation criteria |
| Remediation planning | Map corrective actions to principles and track to closure |

**Example: Root cause mapping**

A procurement manager steers contracts to a related vendor for three years.

| Observation | Principle Affected | Remediation |
| --- | --- | --- |
| Conflict-of-interest disclosures were collected but never compared with vendor data | 1, 3 | Annual disclosure with automated vendor-employee matching |
| The fraud risk assessment listed "procurement fraud" generically with no kickback or related-party scheme | 2 | Scheme-level assessment of procure-to-pay |
| Single-source awards had no independent review | 3 | Independent approval for sole-source awards; benchmarking |
| Two prior hotline tips were closed without investigation | 4 | Triage standards; independent review of closed tips |
| No metrics on single-source share reached the audit committee | 5 | Add procurement KRIs to board reporting |

---

### Common Pitfalls

| Pitfall | Description | Remedy |
| --- | --- | --- |
| Generic assessment | "Procurement fraud" without schemes, perpetrators, or control mapping | Require scheme-level entries and control tests |
| Annual paper exercise | Assessment disconnected from monitoring and change | Update on significant change; use KRIs |
| No program owner | Fraud treated as everyone's and no one's job | Name an accountable executive and committee |
| Weak intake and triage | Tips are lost or mishandled | Case management, timelines, independent review |
| Investigation conflicts | Implicated management oversees the inquiry | Route to audit committee and counsel |
| Over-reliance on preventive controls | No detection capability | Add analytics, surprise audits, and hotline |
| Ignoring management override | Assessment excludes senior management scenarios | Include override and independent oversight |
| Cultural neglect | Policies without culture measurement | Survey, hotline metrics, and consistent discipline |
| False precision in scoring | Numeric scores treated as exact | Document assumptions; use sensitivity analysis |
| No closure on remediation | Findings repeat | Track owners and dates; report overdue items |
| Privacy and employment law oversights | Monitoring or investigations breach rules | Legal review before analytics and interviews |

---

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "The guide is a mandatory standard." | It is voluntary guidance. Legal obligations come from statutes and regulations. |
| "A fraud risk assessment is the whole program." | It is Principle 2 of five. Governance, controls, investigation, and monitoring are also required. |
| "An effective program eliminates fraud." | It provides reasonable assurance, and collusion and override can defeat it. |
| "Fraud risk management belongs only to internal audit." | Management owns it. Internal audit provides independent assurance. |
| "A code of conduct and training satisfy governance." | Governance requires ownership, oversight, enforcement, and reporting. |
| "The hotline alone detects fraud." | Tips are the leading detection method, yet analytics, audits, and reviews are also needed. |
| "Only employees commit fraud." | Management, vendors, customers, and other third parties are all considered. |
| "No incidents means low risk." | Low detection can look identical to low incidence. Consider detection capability. |

---

### Review Questions

1. Name the five fraud risk management principles in the guide and the COSO 2013 component each aligns with.
   - *Answer:* Fraud risk governance (Control Environment), fraud risk assessment (Risk Assessment), fraud control activities (Control Activities), fraud investigation and corrective action (Information and Communication, with links to Monitoring), and fraud risk management monitoring (Monitoring Activities).
2. How does the guide relate to COSO 2013 Principle 8?
   - *Answer:* Principle 8 requires consideration of fraud potential in risk assessment. The guide expands it into a full program with governance, assessment, controls, investigation, and monitoring.
3. List the steps of a fraud risk assessment.
   - *Answer:* Plan; gather information; identify inherent fraud risks and schemes; assess likelihood and significance; map and evaluate existing controls; determine residual risk; respond; report and update.
4. Why should controls map to specific fraud schemes instead of only to processes?
   - *Answer:* A generic process control may not address a particular scheme, such as fictitious vendors or kickbacks, so scheme-level mapping reveals real coverage gaps.
5. In the illustrative register, why do management-involved schemes dominate residual risk?
   - *Answer:* Controls that rely on independent employees are least effective against people who can override them or collude, so judged effectiveness is lower and residual risk higher.
6. Why must allegations involving senior management be routed outside that management?
   - *Answer:* The implicated management has a conflict of interest and could influence the inquiry. The audit committee or board and independent counsel should oversee.
7. Which monitoring indicators might reveal a weak speak-up culture?
   - *Answer:* Persistently low hotline volume, poor survey results on willingness to report, retaliation complaints, low substantiation rates with slow closure, and turnover among those who raise concerns.

---

### Conclusion

The COSO and ACFE *Fraud Risk Management Guide* converts a single internal control principle into a structured, ongoing program built on five principles: governance, assessment, control activities, investigation and corrective action, and monitoring. Its core contribution is the discipline of scheme-level fraud risk assessment connected to specific preventive and detective controls, a defined response protocol that protects independence, and feedback from monitoring into governance and assessment. For forensic accountants and auditors, the guide offers criteria for evaluating whether a program existed, was reasonably designed, and operated, and a vocabulary for root cause analysis after an incident. Effective application depends on real ownership, honest treatment of management override and collusion, measurable indicators, credible reporting channels, and consistent accountability, with the understanding that no program removes fraud risk entirely.

**Next Steps**

- Build a scheme-level fraud risk register for one process (for example, procure-to-pay) and map each scheme to preventive and detective controls.
- Draft a fraud investigation protocol with intake criteria, conflict screening, escalation to the audit committee, and evidence preservation steps.
- Design a program dashboard combining hotline, analytics, culture, and remediation metrics for the audit committee.
- Perform a gap assessment of a sample organization against the five principles and prioritize remediation.

**Related Topics**

- COSO Internal Control Integrated Framework
- COSO Enterprise Risk Management Framework
- Fraud Risk Assessment Methodology
- Whistleblower Programs and Hotline Design
- Management Override of Controls
- Forensic Data Analytics for Fraud Detection
- Fraud Investigation Protocols and Evidence Preservation
- Internal Audit and the Three Lines Model
- Key Risk Indicators and Continuous Monitoring
- Anti-Bribery and Corruption Compliance Programs