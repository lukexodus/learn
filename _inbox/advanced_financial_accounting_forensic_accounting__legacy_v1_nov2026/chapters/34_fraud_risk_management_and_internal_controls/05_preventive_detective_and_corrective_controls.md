## Preventive, Detective, and Corrective Controls


### Purpose and Scope

Internal controls are the policies, procedures, and system configurations that give reasonable assurance an entity will achieve its objectives. In forensic accounting they are classified by when they act relative to a fraudulent or erroneous event: before it (preventive), after it occurs but before it becomes catastrophic (detective), and after discovery (corrective). A mature fraud risk management program layers all three. No single category is sufficient, because every control can fail, be bypassed, or be overridden.

This reference covers definitions, theoretical grounding, control catalogs, design and cost-benefit analysis, testing, accounting consequences, and limitations.

### Core Definitions

| Attribute | Preventive | Detective | Corrective |
| --- | --- | --- | --- |
| **Primary objective** | Stop an error or fraud from occurring | Identify an error or fraud that has already occurred | Limit damage, recover losses, and restore or strengthen the control environment |
| **Timing** | Before or during transaction processing | After processing, periodic or continuous | After a detective control or other source reveals an issue |
| **Fraud triangle element targeted** | Opportunity (primarily), plus Pressure and Rationalization through culture | Opportunity (reducing concealment time) and deterrence through perceived detection | Rationalization (consistent consequences) and Opportunity (closing the exploited gap) |
| **Effect on loss** | Reduces likelihood | Reduces duration and impact | Reduces net loss and recurrence |
| **Typical cost profile** | Higher design cost, lower per-transaction cost | Moderate and recurring | Incurred only when an incident occurs, plus remediation |
| **Examples** | Segregation of duties, authorization limits, access controls | Bank reconciliations, exception reports, surprise audits, hotline | Investigation, disciplinary action, restitution, control redesign |

Two further categories are often discussed alongside these three:

- **Directive controls** are policies, codes of conduct, and training that tell people what is expected.
- **Compensating controls** are alternative controls that mitigate a risk when the ideal control (for example, full segregation of duties in a small entity) is impractical.

**Key Points**

- Classification is by *function and timing*, not by whether the control is manual or automated. Both manual and automated controls can fall into any of the three categories.
- Some controls have **dual effect**. A hotline is detective, but its visible existence also deters (a preventive effect). Surprise audits detect, but the perceived likelihood of being caught deters.
- Preventive controls reduce the *probability* of loss. Detective and corrective controls reduce the *magnitude* of loss.

### Framework and Regulatory Context

- **COSO Internal Control – Integrated Framework (2013):** Five components (Control Environment, Risk Assessment, Control Activities, Information and Communication, Monitoring Activities) and 17 principles. Principle 8 requires the organization to consider fraud potential when assessing risks. Principles 10 to 12 address selecting and deploying control activities, and Principles 16 and 17 address ongoing evaluations and the communication of deficiencies, which supports corrective action.
- **COSO/ACFE Fraud Risk Management Guide** (original 2016; a second edition was issued in 2023): Five principles: fraud risk governance, fraud risk assessment, fraud control activities (preventive and detective), fraud investigation and corrective action, and fraud risk management monitoring activities. The guide's structure maps directly onto the three control types.
- **Sarbanes-Oxley Act (US):** Section 302 (certifications, including disclosure to auditors and the audit committee of any fraud involving management or employees with a significant role in internal control), Section 404 (management's assessment of internal control over financial reporting, ICFR, and auditor attestation for applicable issuers), Section 301 (audit committee complaint procedures), and Section 806 (whistleblower anti-retaliation).
- **PCAOB AS 2201 and AS 2401:** AS 2201 governs the audit of ICFR, including evaluating anti-fraud programs and controls over management override. AS 2401 addresses the consideration of fraud in a financial statement audit.
- **ISA 240 and ISA 315 (Revised 2019):** Auditor responsibilities regarding fraud and the understanding of the entity's internal control system.

### Theoretical Grounding

**The Fraud Triangle** (Cressey) says fraud is most likely when three conditions converge: *perceived pressure* (financial or performance), *perceived opportunity* (weak controls and trusted position), and *rationalization* (self-justification). Controls act mainly on opportunity.

**The Fraud Tree** (ACFE) classifies occupational fraud into three branches:

1. **Asset misappropriation:** cash larceny, skimming, billing schemes, payroll schemes, expense reimbursement schemes, check and payment tampering, inventory theft.
2. **Corruption:** conflicts of interest, bribery, kickbacks, bid rigging, illegal gratuities, economic extortion.
3. **Financial statement fraud:** fictitious revenues, timing differences, concealed liabilities and expenses, improper asset valuation, improper disclosures.

Effective control selection starts with the specific scheme being addressed, not generic control lists.

### Preventive Controls

Preventive controls are designed to make the fraudulent act impossible, difficult, or visibly risky before it occurs.

#### Categories and Examples

| Category | Mechanism | Example |
| --- | --- | --- |
| **Segregation of duties (SoD)** | Separate authorization, custody, recordkeeping, and reconciliation | The person who approves vendors cannot process payments or reconcile the bank account |
| **Authorization and approval limits** | Tiered approval by transaction value and type | Payments above a defined threshold require a second approver |
| **Access controls (logical)** | Role-based access, least privilege, multi-factor authentication, sensitive access conflict rules | ERP roles prevent a user from both creating a vendor and releasing a payment |
| **Access controls (physical)** | Restricted areas, safes, inventory cages, key control | Dual custody of cash and locked storerooms |
| **Documentation controls** | Pre-numbered, sequenced documents and forms | Sequential purchase orders and receiving reports |
| **Matching and validation** | System enforced three-way match (PO, receipt, invoice) | Invoice cannot be paid unless quantity and price match within tolerance |
| **Master data controls** | Independent verification before creating or changing vendor, customer, employee, or bank data | Call-back verification of changed vendor bank details to a known contact |
| **Personnel controls** | Background checks, mandatory vacation or job rotation, clear role definitions | Mandatory consecutive leave for cash-handling roles so that others perform their tasks |
| **Culture and directive controls** | Code of conduct, conflict of interest declarations, anti-fraud training, tone at the top | Annual attestation and scenario-based fraud awareness training |
| **Application (input) controls** | Edit checks, field validation, hard stops | Blocking duplicate invoice numbers per vendor |
| **IT general controls (ITGC)** | Change management, access provisioning, program development, operations | Restricting developer access to production financial systems |
| **Journal entry controls** | Restrictions on who can post manual entries, mandatory review and support | Entries to revenue and reserve accounts require documented approval before posting |

#### Design Principles

- **Least privilege:** Users receive only the access required for their duties.
- **Defense in depth:** Multiple independent preventive layers for high-risk processes.
- **Fail-safe defaults:** Transactions are rejected unless affirmatively approved.
- **Automation preference:** System enforced controls (hard stops) are generally more consistent than manual controls, though they depend on the integrity of the underlying ITGC.

### Detective Controls

Detective controls identify irregularities that preventive controls failed to stop. Their value is measured by **speed and reliability of detection**, since every additional month of undetected fraud typically increases loss.

#### Categories and Examples

| Category | Mechanism | Example |
| --- | --- | --- |
| **Reconciliations** | Independent comparison of two sources | Monthly bank reconciliation by someone with no cash handling or posting rights |
| **Exception and variance reports** | Systematic review of deviations | Flagging payments just below approval thresholds, voids, and manual overrides |
| **Management review** | Analytical review of results against budgets, prior periods, and benchmarks | Gross margin and days sales outstanding trend review |
| **Physical counts and surprise audits** | Independent verification of assets | Unannounced cash counts and inventory observations |
| **Data analytics** | Rules based tests and statistical tests over full populations | Duplicate payment tests, Benford's Law analysis, vendor-to-employee matching |
| **Continuous controls monitoring** | Automated, near real-time testing of control operation | Automated alerts for segregation-of-duties conflicts |
| **Whistleblower hotline** | Confidential reporting channel | Anonymous web and phone reporting managed by an independent party |
| **Internal audit** | Independent assurance and targeted fraud audits | Periodic procurement and payroll audits |
| **Supervisory review of journal entries** | Review of unusual, late, round-sum, or top-side entries | Reviewing entries posted by senior management near period end |
| **Third-party confirmations** | External verification | Customer and bank confirmations |

**Key Points**

- Per the ACFE *Report to the Nations* (2024 edition), tips were the most common initial detection method for occupational fraud (roughly 43% of cases), ahead of internal audit and management review. Figures change with each edition, so cite the current edition when reporting statistics.
- Detective controls are only as good as the **follow-up**. An exception report nobody reviews is a control failure, not a control.
- Independence matters. Reviewers must not have the ability or incentive to conceal the exceptions they are reviewing.

#### Benford's Law Test

Benford's Law states that in many naturally occurring financial datasets, the probability that the leading digit is $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

| Leading digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Expected frequency | 30.1% | 17.6% | 12.5% | 9.7% | 7.9% | 6.7% | 5.8% | 5.1% | 4.6% |

The mean absolute deviation (MAD) summarizes conformity:

$$MAD = \frac{1}{9}\sum_{d=1}^{9}\left|O_d - E_d\right|$$

where $O_d$ is the observed proportion and $E_d$ the Benford proportion for digit $d$. Nigrini's commonly cited first-digit guidance treats MAD below about 0.006 as close conformity and above about 0.015 as nonconformity. Treat these thresholds as heuristics.

```python
import math
from collections import Counter

def leading_digit(amount):
    s = f"{abs(amount):.2f}".lstrip("0.").replace(".", "")
    return int(s[0]) if s else None

def benford_report(amounts):
    digits = [d for a in amounts if (d := leading_digit(a)) is not None]
    n = len(digits)
    counts = Counter(digits)
    rows, total_dev = [], 0.0
    for d in range(1, 10):
        expected = math.log10(1 + 1 / d)
        observed = counts.get(d, 0) / n
        total_dev += abs(observed - expected)
        rows.append((d, round(observed, 4), round(expected, 4)))
    return rows, total_dev / 9

# Usage: rows, mad = benford_report(payment_amounts)
```

A nonconforming result is an **indicator** that warrants investigation, not proof of fraud. Datasets with assigned, bounded, or rounded values (for example, fixed fees) legitimately depart from the pattern.

#### Example Detective Queries

Vendor and employee bank account match:

```sql
SELECT e.employee_id, e.full_name, v.vendor_id, v.vendor_name, v.bank_account_no
FROM hr.employee_master e
JOIN ap.vendor_master v
  ON REPLACE(e.bank_account_no, ' ', '') = REPLACE(v.bank_account_no, ' ', '')
WHERE v.status = 'ACTIVE';
```

Payments clustering just below an approval threshold (assuming a 5,000 limit):

```sql
SELECT vendor_id, COUNT(*) AS payment_count, SUM(amount) AS total_paid
FROM ap.payments
WHERE amount BETWEEN 4500 AND 4999.99
  AND payment_date >= DATE '2026-01-01'
GROUP BY vendor_id
HAVING COUNT(*) >= 3
ORDER BY total_paid DESC;
```

Both queries are illustrative. Table names, column names, and SQL dialect syntax will vary by system.

### Corrective Controls

Corrective controls activate once an error, control failure, or fraud is identified. They address three questions: how to stop the loss, how to recover and respond, and how to prevent recurrence.

#### Components

| Component | Description | Example |
| --- | --- | --- |
| **Containment** | Immediately halt ongoing harm | Suspend the user account, freeze vendor payments, secure evidence |
| **Investigation** | Structured fact-finding under appropriate legal oversight | Forensic imaging, document review, interviews, transaction tracing |
| **Evidence preservation** | Maintain chain of custody and integrity | Legal hold notices, forensic copies of mailboxes and ledgers |
| **Disciplinary and legal action** | Consistent, documented consequences | Termination, civil recovery, referral to law enforcement |
| **Loss recovery** | Restitution, insurance claims, bond claims, clawbacks | Crime or fidelity insurance claim, repayment agreements |
| **Reporting and disclosure** | Escalation to governance and external parties | Audit committee reporting, notifying external auditors and, where required, regulators |
| **Root-cause analysis** | Determine which controls failed and why | Was the control missing, poorly designed, not operating, or overridden? |
| **Control remediation** | Redesign, implement, and retest | Adding system-enforced SoD rules and retesting for a sustained period |
| **Financial reporting remediation** | Correct misstatements | Error correction and, if material, restatement |
| **Communication and learning** | Share lessons learned appropriately | Updated training based on the incident |

**Key Points**

- Inconsistent discipline damages the control environment and can foster rationalization. Consequences should be applied consistently regardless of seniority.
- Remediation is not complete until the corrected control has been **retested** over a sufficient period to demonstrate operating effectiveness.
- Investigations should involve legal counsel early to protect privilege and ensure compliance with employment and privacy law. Requirements vary by jurisdiction.

### Control Timeline Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Control Timeline Across the Fraud Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Control Timeline Across the Fraud Lifecycle (svg_diagram)</text>
<rect x="20" y="60" width="170" height="120" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="105" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">PREVENTIVE</text>
<text x="105" y="108" text-anchor="middle" font-size="11" fill="#111111">Stops fraud before</text>
<text x="105" y="124" text-anchor="middle" font-size="11" fill="#111111">it occurs</text>
<text x="105" y="148" text-anchor="middle" font-size="11" fill="#111111">SoD, approvals, access</text>
<rect x="225" y="60" width="170" height="120" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="310" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">FRAUD EVENT</text>
<text x="310" y="108" text-anchor="middle" font-size="11" fill="#111111">Pressure + Opportunity +</text>
<text x="310" y="124" text-anchor="middle" font-size="11" fill="#111111">Rationalization align</text>
<text x="310" y="148" text-anchor="middle" font-size="11" fill="#111111">Control bypassed or failed</text>
<rect x="430" y="60" width="170" height="120" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="515" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">DETECTIVE</text>
<text x="515" y="108" text-anchor="middle" font-size="11" fill="#111111">Identifies fraud after</text>
<text x="515" y="124" text-anchor="middle" font-size="11" fill="#111111">it occurs</text>
<text x="515" y="148" text-anchor="middle" font-size="11" fill="#111111">Reconciliations, tips</text>
<rect x="635" y="60" width="165" height="120" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="717" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">CORRECTIVE</text>
<text x="717" y="108" text-anchor="middle" font-size="11" fill="#111111">Contains, recovers,</text>
<text x="717" y="124" text-anchor="middle" font-size="11" fill="#111111">and repairs controls</text>
<text x="717" y="148" text-anchor="middle" font-size="11" fill="#111111">Investigation, remediation</text>
<line x1="190" y1="120" x2="225" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="395" y1="120" x2="430" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="600" y1="120" x2="635" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 717 180 L 717 245 L 105 245 L 105 180" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrow)" />
<text x="410" y="270" text-anchor="middle" font-size="12" fill="#111111">Feedback loop: root-cause analysis redesigns preventive controls</text>
</svg>

### Control Matrix by Fraud Scheme

| Scheme | Preventive | Detective | Corrective |
| --- | --- | --- | --- |
| **Fictitious vendor (billing scheme)** | Independent vendor onboarding verification, SoD between vendor creation and payment, three-way match | Vendor-to-employee address and bank match, duplicate and threshold-clustering analytics, vendor master change logs | Freeze vendor, recover payments, discipline, redesign onboarding |
| **Skimming (unrecorded sales)** | Pre-numbered receipts, dual custody of cash, point-of-sale access limits | Sales-to-inventory reconciliation, gross margin analytics, surprise counts, customer complaints | Investigate, restitution, strengthen cash handling |
| **Payroll (ghost employee)** | HR and payroll SoD, new-hire authorization, access limits | Payroll-to-HR reconciliation, bank account duplicates, no-leave or no-tax-record flags | Remove record, recover wages, review the process |
| **Expense reimbursement** | Policy with receipt requirements, manager approval, system caps | Duplicate receipt detection, weekend and holiday analysis, round-number testing | Repayment, discipline, tighten policy |
| **Check or payment tampering** | Positive pay, secure check stock, dual signatories, bank payee controls | Daily bank reconciliation by independent staff, review of cleared items | Bank claim, report, increase bank controls |
| **Inventory theft** | Physical security, receiving controls, restricted system adjustments | Cycle counts, shrinkage analysis, adjustment reports | Loss recognition, process redesign |
| **Bribery and kickbacks** | Conflict of interest declarations, competitive bidding rules, vendor due diligence | Price variance analysis, hotline, single-source concentration analysis | Contract termination, legal action, disclosure |
| **Fictitious revenue** | Contract approval workflow, revenue policy, cut-off controls, credit approval | Unusual period-end sales analysis, confirmations, credit note and return trend analysis | Restatement if material, discipline, revenue process redesign |
| **Concealed liabilities and expenses** | Accrual policies, cut-off procedures, independent review of unrecorded liabilities | Subsequent disbursement testing, analytical review, search for unrecorded liabilities | Correct books, revisit estimates, strengthen close process |
| **Management override** | Board and audit committee oversight, limits on manual journal entries, independent challenge | Journal entry testing (period-end, unusual accounts, round amounts), whistleblower channel | Governance action, remove the individual from duties, assess ICFR implications |

### Layered Defense and Cost-Benefit Analysis

Control investments should be proportional to risk. A basic model:

$$E[L] = P \times I$$

where $E[L]$ is expected loss, $P$ the annual likelihood of the event, and $I$ the impact if it occurs. Residual risk after controls can be approximated as:

$$\text{Residual Risk} = \text{Inherent Risk} \times (1 - \text{Control Effectiveness})$$

For a fraud scheme that continues until detected at a steady monthly rate $r$ over $t$ months:

$$L = r \times t$$

Detective controls reduce $t$, which linearly reduces $L$ in this simple model.

**Example: Layered Expected-Loss Model**

Illustrative assumptions: inherent likelihood of 0.20 per year and impact of $500,000. Preventive controls reduce likelihood by 60\%. Detective controls reduce impact by 50\% through earlier detection. Corrective controls recover 30\% of the remaining loss. Total annual control cost is $25,000. The reductions are treated as independent and multiplicative, which is a simplifying assumption [Inference] that may not hold in practice.

| Layer | Likelihood | Impact | Expected Loss |
| --- | --- | --- | --- |
| Inherent | 0.20 | $500,000 | $100,000 |
| After preventive | 0.08 | $500,000 | $40,000 |
| After detective | 0.08 | $250,000 | $20,000 |
| After corrective (30% recovery) | 0.08 | $175,000 | $14,000 |

$$\text{Net Benefit} = (\$100{,}000 - \$14{,}000) - \$25{,}000 = \$61{,}000$$

#### Compensating Controls

When full segregation of duties is impractical (for example, in a small entity), compensating controls may include increased owner or management review, independent reconciliations performed by an outsider, more frequent surprise counts, and enhanced analytics. A compensating control must operate at a level of precision sufficient to address the same risk. Evidence of regular, documented operation is needed.

### Worked Example: Fictitious Vendor Scheme

**Scenario:** An accounts payable clerk with access to the vendor master file creates a shell vendor, "Apex Advisory Ltd.," and submits monthly invoices of $4,800 for consulting services never rendered. The approval threshold requiring second-level review is $5,000.

**Control Failure Analysis**

- The clerk could both create vendors and prepare payments (SoD failure).
- Invoices were kept below the $5,000 threshold (threshold circumvention).
- No independent vendor validation occurred at onboarding.

**Loss Impact by Detection Timing**

| Detection time | Calculation | Loss |
| --- | --- | --- |
| 12 months | 12 × $4,800 | $57,600 |
| 2 months (monthly analytics) | 2 × $4,800 | $9,600 |
| **Loss avoided** | $57,600 − $9,600 | **$48,000** |

**Control Responses**

1. **Preventive:** Separate vendor creation from payment processing. Require independent verification (registration documents, physical address, call-back) before activation. Add system rules that aggregate invoices per vendor per period against the approval limit.
2. **Detective:** Run the vendor-to-employee match and threshold-clustering queries monthly. Review vendor master change logs. Maintain a hotline.
3. **Corrective:** Block the vendor, secure evidence, investigate under counsel direction, pursue restitution and the insurance claim, discipline the employee, and report to the audit committee. Retest the redesigned controls.

### Accounting Consequences of Corrective Action

When fraud is discovered, the accounting team must evaluate the impact on financial reporting.

**Illustrative entry:** Reclassify the previously expensed fictitious payments as a fraud loss (amounts from the example above):

| Account | Debit | Credit |
| --- | --- | --- |
| Loss from Fraud | $57,600 |  |
| Consulting Expense |  | $57,600 |

**Insurance recovery:** Assume a crime policy with a $10,000 deductible, resulting in an expected recovery of $47,600.

| Framework | Recognition threshold for the recovery |
| --- | --- |
| **US GAAP** | Recovery of a recognized loss is recorded when realization is probable, up to the amount of the loss recognized |
| **IFRS (IAS 37)** | A reimbursement is recognized only when it is virtually certain |

| Account | Debit | Credit |
| --- | --- | --- |
| Insurance Recovery Receivable | $47,600 |  |
| Fraud Loss Recovery (contra-loss) |  | $47,600 |

**Additional considerations:**

- **Prior-period errors:** If amounts relate to earlier periods, evaluate under error-correction guidance (ASC 250 for US GAAP, IAS 8 for IFRS), including whether restatement is required.
- **Materiality:** SEC Staff Accounting Bulletin No. 99 emphasizes qualitative factors. A quantitatively small fraud can be material if, for example, it involves management or conceals a trend.
- **Disclosure:** Consider contingencies, subsequent events, and required communications to auditors and the audit committee.
- **Restitution from the perpetrator:** Recognition of amounts expected from the individual follows the applicable recovery thresholds and collectability assessment. Uncertain recoveries are generally not recognized prematurely.

Treatment depends on jurisdiction, applicable framework, and facts. Professional judgment is required.

### Evaluating Control Effectiveness

Controls are assessed on two dimensions:

| Dimension | Question | Typical procedures |
| --- | --- | --- |
| **Design effectiveness** | If operated as intended, would the control prevent or detect the relevant misstatement or fraud? | Walkthroughs, inquiry, inspection of control documentation, risk-to-control mapping |
| **Operating effectiveness** | Did the control actually operate as designed, consistently, by a competent and independent person, throughout the period? | Reperformance, inspection of evidence, observation, sampling, data analytics |

**Deficiency classification (PCAOB AS 2201 terminology):**

- **Control deficiency:** The design or operation does not allow personnel to prevent or detect misstatements on a timely basis.
- **Significant deficiency:** Less severe than a material weakness but important enough to merit attention by those overseeing financial reporting.
- **Material weakness:** A deficiency, or combination, such that there is a reasonable possibility that a material misstatement will not be prevented or detected on a timely basis.

AS 2201 lists fraud by senior management, whether or not material, as an indicator of a material weakness. Preventive and detective controls over management override are therefore central to ICFR evaluation.

**Metrics for Monitoring the Program**

| Metric | Formula or description |
| --- | --- |
| Mean time to detect | Average elapsed time from incident start to detection |
| Recovery ratio | $\frac{\text{Recoveries}}{\text{Losses}}$ |
| Exception follow-up rate | Exceptions investigated and closed ÷ exceptions raised |
| Control failure rate | Failed tests ÷ tests performed |
| Hotline substantiation rate | Substantiated reports ÷ reports received |
| Remediation cycle time | Average time from deficiency identification to retested closure |

### Limitations of Internal Controls

Controls provide **reasonable**, not absolute, assurance. Principal limitations:

- **Collusion:** Segregation of duties generally fails when two or more individuals cooperate.
- **Management override:** Senior personnel can bypass controls they are responsible for operating.
- **Human error and judgment:** Misunderstanding, fatigue, or flawed assumptions.
- **Cost-benefit constraints:** Controls cost more than some risks justify.
- **Obsolescence:** Controls decay as processes, systems, and personnel change.
- **Abuse of access:** Trusted insiders know where controls are weakest.
- **Alert fatigue:** Excess false positives cause real exceptions to be overlooked.

### Common Pitfalls and Good Practices

| Pitfall | Better Practice |
| --- | --- |
| Relying on one control type | Layer preventive, detective, and corrective controls for each high-risk scheme |
| Detective controls without follow-up ownership | Assign documented owners, deadlines, and escalation paths for exceptions |
| Reconciliations performed by the person who handles the asset | Ensure independence of the reviewer |
| Static controls | Reassess controls on a regular cycle and after process, system, or organizational change |
| Inconsistent discipline | Apply documented, uniform consequences |
| Remediation without retesting | Retest over a sufficient period and document the results |
| Ignoring analytics scope | Test full populations rather than only samples where feasible |
| Treating the hotline as a formality | Ensure anonymity, independence, triage procedures, and anti-retaliation protection |

### Control Lifecycle Flow

```mermaid
flowchart TD
    A["Fraud risk assessment: identify schemes and risk owners"] --> B["Design and implement preventive controls"]
    B --> C{"Transaction attempted"}
    C -->|"Passes preventive checks"| D["Transaction processed"]
    C -->|"Blocked or rejected"| E["Exception logged"]
    D --> F["Detective controls: reconciliations, analytics, audits, hotline"]
    E --> F
    F --> G{"Anomaly or red flag?"}
    G -->|"No"| H["Continue monitoring"]
    G -->|"Yes"| I["Triage and preliminary assessment"]
    I --> J{"Substantiated?"}
    J -->|"No"| H
    J -->|"Yes"| K["Corrective actions: contain, investigate, discipline, recover, report"]
    K --> L["Root-cause analysis"]
    L --> M["Remediate and retest controls"]
    M --> A
    H --> F
```

**Conclusion**

Preventive, detective, and corrective controls form a continuous cycle rather than three isolated toolsets. Preventive controls reduce the likelihood of fraud, detective controls shorten the time it remains hidden, and corrective controls limit net loss and feed lessons back into control design. Effective programs tie each control to a specific fraud scheme, weigh cost against expected loss, test both design and operation, and plan explicitly for the limits created by collusion and management override.

**Related Topics**

- Fraud risk assessment and fraud risk registers
- Segregation of duties conflict matrices and ERP role design
- Whistleblower program design and anti-retaliation protections
- Continuous controls monitoring and forensic data analytics
- Management override of controls and journal entry testing
- Anti-fraud program evaluation under PCAOB AS 2201 and ISA 240
- Forensic investigation methodology and evidence handling
- Insurance, fidelity bonds, and loss recovery accounting
- Error correction, restatement, and SAB 99 materiality assessment
- Information technology general controls (ITGC) and application controls
- Remediation planning and control retesting