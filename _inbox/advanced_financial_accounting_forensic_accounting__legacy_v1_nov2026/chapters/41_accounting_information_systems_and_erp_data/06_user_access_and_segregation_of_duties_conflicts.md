## User Access and Segregation of Duties Conflicts

### Overview

**User access** is the set of rights an identity (a person, service account, or interface account) holds inside an Accounting Information System (AIS) or Enterprise Resource Planning (ERP) platform. **Segregation of Duties (SoD)** is the control principle that no single individual should be able to initiate, approve, record, and conceal a transaction without a second independent person being involved. A **SoD conflict** exists when one user's combined access allows them to complete such an incompatible sequence alone.

In forensic accounting, access data answers two questions:

1. **Could** this person have committed the irregularity? (opportunity, one side of the fraud triangle)
2. **Did** this person exercise the access in a way that matches the anomaly? (evidence)

### Why It Matters

- **Fraud opportunity:** Most occupational fraud schemes (fictitious vendors, ghost employees, unauthorized journal entries, skimming) depend on one person holding incompatible access.
- **Financial reporting integrity:** Access to post, change, or delete records directly affects assertions such as occurrence, completeness, accuracy, and cutoff.
- **Regulatory and framework expectations:**
  - COSO 2013 Internal Control Framework: Principle 10 (control activities, including segregation of duties) and Principle 11 (general controls over technology).
  - SOX Section 404 and PCAOB AS 2201: ITGCs over logical access feed the assessment of automated and IT-dependent controls.
  - ISO/IEC 27001:2022 Annex A: 5.3 (Segregation of duties), 5.15 (Access control), 5.18 (Access rights), 8.2 (Privileged access rights).
  - NIST SP 800-53: AC-2 (Account Management), AC-5 (Separation of Duties), AC-6 (Least Privilege).
  - COBIT 2019: DSS05 (Managed Security Services), which covers user identity and logical access.

### Foundational Concepts

#### The Four Incompatible Duty Categories

Traditional internal control theory groups the duties of a transaction cycle into four categories. A single user should not hold more than one for the same cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>Four Incompatible Duty Categories (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Four Incompatible Duty Categories (svg_diagram)</text>
<rect x="15" y="50" width="170" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="100" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Authorization</text>
<text x="100" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e3a8a">Initiate / approve</text>
<text x="100" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e3a8a">Approve PO, approve JE</text>
<rect x="205" y="50" width="170" height="90" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="290" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#78350f">Custody</text>
<text x="290" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#78350f">Handle assets</text>
<text x="290" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#78350f">Release payment, receive goods</text>
<rect x="395" y="50" width="170" height="90" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="480" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">Recording</text>
<text x="480" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#14532d">Post / maintain records</text>
<text x="480" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#14532d">Enter invoice, edit master data</text>
<rect x="585" y="50" width="180" height="90" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="675" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#831843">Reconciliation</text>
<text x="675" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#831843">Review / monitor</text>
<text x="675" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#831843">Bank rec, exception review</text>
<line x1="100" y1="140" x2="100" y2="185" stroke="#6b7280" stroke-width="2" />
<line x1="290" y1="140" x2="290" y2="185" stroke="#6b7280" stroke-width="2" />
<line x1="480" y1="140" x2="480" y2="185" stroke="#6b7280" stroke-width="2" />
<line x1="675" y1="140" x2="675" y2="185" stroke="#6b7280" stroke-width="2" />
<line x1="100" y1="185" x2="675" y2="185" stroke="#6b7280" stroke-width="2" />
<line x1="390" y1="185" x2="390" y2="210" stroke="#6b7280" stroke-width="2" />
<rect x="190" y="210" width="400" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="390" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">One user holding two or more categories</text>
<text x="390" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">for the same transaction cycle = SoD conflict</text>
<text x="390" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">(requires redesign or a mitigating control)</text>
</svg>

#### Access Control Fundamentals

| Concept | Definition | Accounting relevance |
| --- | --- | --- |
| Identification | Claiming an identity (user ID) | Unique IDs make actions attributable; shared IDs break accountability |
| Authentication | Proving the identity (password, MFA, SSO) | Weak authentication allows impersonation of approvers |
| Authorization | Rights granted to the identity | The source of SoD conflicts |
| Accountability | Logging and tracing actions to a person | Foundation for forensic reconstruction |
| Least privilege | Grant only the minimum rights needed for the job | Reduces conflict surface |
| Need-to-know | Restrict data visibility to what the role requires | Protects master data and sensitive financial data |

#### Access Control Models

- **Role-Based Access Control (RBAC):** Permissions attach to roles, and users receive roles. This is the dominant model in ERP systems.
- **Attribute-Based Access Control (ABAC):** Decisions use attributes such as company code, amount limit, or cost center.
- **Discretionary Access Control (DAC):** Resource owners grant access at their discretion (common for file shares and spreadsheets used in financial close).
- **Mandatory Access Control (MAC):** Central policy enforces labels or classifications.

#### Formal Model of a Conflict

Using the NIST/ANSI RBAC reference model, let $U$ be users, $R$ roles, $P$ permissions, $UA \subseteq U \times R$ the user-role assignments, and $PA \subseteq R \times P$ the role-permission assignments. The effective permission set of a user is:

$$Perm(u)=\bigcup_{r \in Roles(u)} PA(r)$$

A **static SoD rule** $C_k=\{p_a, p_b\}$ is violated by user $u$ when:

$$C_k \subseteq Perm(u)$$

A **dynamic SoD** rule permits holding both permissions but forbids exercising both in one session or on one transaction (for example, a user may create or approve purchase orders but not approve one they created).

For a system with $n$ sensitive permissions, the number of pairwise combinations to evaluate is:

$$\binom{n}{2}=\frac{n(n-1)}{2}$$

so 40 sensitive permissions yield 780 pairs. This is why curated rulesets (functions mapped to risks) are used instead of exhaustive pairing.

### Types of Access Conflicts

| Type | Description | Detection difficulty |
| --- | --- | --- |
| Intra-role conflict | A single role contains incompatible permissions | Low |
| Inter-role conflict | Two or more assigned roles combine to create a conflict | Medium |
| Derived or composite role conflict | Child roles inherit permissions from parent roles or bundles | Medium to high |
| Cross-system conflict | Create a vendor in the ERP, release payment in the banking portal | High |
| Privileged or technical bypass | Database, OS, or table-level access that skips application controls | High |
| Master data and transaction conflict | Ability to change vendor or customer data and also transact against it | Medium |
| Temporary or emergency access conflict | Elevated access not revoked or not reviewed | Medium |
| Non-human account conflict | Service, batch, or interface IDs with broad rights | High |

### Common SoD Conflict Matrix by Cycle

| Cycle | Function A | Function B | Risk if combined |
| --- | --- | --- | --- |
| Procure-to-Pay | Maintain vendor master (including bank details) | Enter or post vendor invoice | Fictitious vendor invoicing |
| Procure-to-Pay | Maintain vendor master | Execute payment run | Payment diversion |
| Procure-to-Pay | Create purchase order | Approve purchase order | Self-approved purchasing |
| Procure-to-Pay | Goods receipt | Invoice verification | Bypass of three-way match |
| Procure-to-Pay | Enter invoice | Release payment | Unauthorized disbursement |
| Order-to-Cash | Maintain customer master or credit limit | Create sales order or release credit hold | Fictitious or over-limit sales |
| Order-to-Cash | Issue credit memo | Cash application | Lapping and skimming concealment |
| Order-to-Cash | Cash receipt handling | Accounts receivable adjustments or write-off | Cash theft concealment |
| Record-to-Report | Create journal entry | Approve or post journal entry | Manipulated earnings or concealment |
| Record-to-Report | Post journal entry | Open or close accounting periods | Backdated or out-of-period entries |
| Record-to-Report | Maintain chart of accounts or posting rules | Post journal entries | Misclassification |
| Treasury | Initiate bank transfer | Approve bank transfer | Unauthorized wires |
| Treasury | Cash posting | Bank reconciliation | Concealed cash misappropriation |
| Payroll | Maintain employee master | Process payroll | Ghost employees |
| Payroll | Change salary or bank data | Approve payroll results | Overpayment or diversion |
| Fixed assets | Create or acquire asset | Dispose or retire asset | Asset misappropriation |
| IT and security | User administration | Business transaction posting | Self-provisioned fraud capability |
| IT and security | Developer or configuration change | Production transaction or data access | Unreviewed logic changes |

### ERP Platform Constructs

Terminology and tooling differ by vendor and release. Confirm against the version in scope. [Inference] Some features may require separate licensing.

| Platform | Access constructs | Typical SoD and access tooling |
| --- | --- | --- |
| SAP ECC / S/4HANA | Users, single/composite/derived roles, authorization objects (for example `S_TCODE`, `F_BKPF_BUK`) with field values (activity `ACTVT`, company code) | SAP GRC Access Control (Access Risk Analysis, Access Request Management, Emergency Access Management, Business Role Management), `SUIM` reporting, `SU53` authorization trace |
| Oracle E-Business Suite | Users, responsibilities, menus, function security | Oracle Advanced Access Controls (formerly Application Access Controls Governor) |
| Oracle Fusion Cloud | Job roles, duty roles, privileges | Advanced Access Controls within Oracle Risk Management |
| Microsoft Dynamics 365 Finance | Security roles, duties, privileges | Built-in SoD rules defined between duties |
| Workday | Security groups, domain and business process security policies | Configurable SoD conflict reporting |

**SAP-specific access risks to know:**

- Broad profiles such as `SAP_ALL` and `SAP_NEW`, and powerful IDs such as `SAP*` and `DDIC`.
- Debug-and-replace and direct table maintenance authorizations (for example `SE16N` with edit capability) that bypass application logic.
- Fiori apps and OData services use service-level authorization (`S_SERVICE`) in addition to transaction authorizations, so transaction-code-only analysis may miss exposure.
- Firefighter (emergency) IDs that must be logged and reviewed after use.

### User Access Lifecycle

```mermaid
flowchart TD
    A[Access Request Submitted] --> B{Business Owner Approves}
    B -->|No| X[Request Closed]
    B -->|Yes| C[Automated SoD Risk Analysis]
    C --> D{Conflicts Found}
    D -->|No| E[Provision Access]
    D -->|Yes| F{Can Request Be Adjusted}
    F -->|Yes| A
    F -->|No| G[Risk Owner Assigns Mitigating Control]
    G --> H{Control Documented and Operating}
    H -->|Yes| E
    H -->|No| X
    E --> I[Periodic Access Review]
    I --> J{Still Needed and Appropriate}
    J -->|Yes| I
    J -->|No| K[Revoke Access and Log]
    L[Mover or Leaver Event] --> M[Reassess or Remove Access]
    M --> K
```

**Joiner-Mover-Leaver (JML) controls:**

- **Joiner:** Provision through a standard job-based role, not by copying another user's access.
- **Mover:** Remove prior-role access when the user changes departments. Failure to do so causes *access accumulation* ("role creep"), the most common source of inter-role conflicts.
- **Leaver:** Disable the account on or before the termination date, and review any activity after that date.

### Detecting Conflicts with Data

#### Data Sources

| Evidence need | Generic source | SAP examples [verify per version] |
| --- | --- | --- |
| User master and status | User table | `USR02` (logon data, lock status, last logon), `USR21` |
| User-role assignments | Role assignment table | `AGR_USERS` |
| Role-permission content | Role authorization table | `AGR_1251`, `AGR_TCODES` |
| Master data changes | Change log | `CDHDR`, `CDPOS` |
| Document creator and poster | Document header | `BKPF` (`USNAM`), `EKKO` (`ERNAM`), `RBKP` (`USNAM`) |
| Vendor master | Vendor tables | `LFA1`, `LFB1`, `LFBK` |
| Security events | Audit log | Security Audit Log (`SM20`) |

[Inference] In S/4HANA the accounting data model differs (for example, the Universal Journal table `ACDOCA` and Business Partner replacing separate vendor/customer creation), so table names and extraction logic must be validated per release.

#### Static Conflict Query (Generic SQL)

Assumed schema: `user_role(user_id, role_id, valid_from, valid_to)`, `role_permission(role_id, permission_code)`, `sod_rule(rule_id, perm_a, perm_b, risk_level, description)`.

```sql
WITH active_user_perm AS (
    SELECT DISTINCT ur.user_id, rp.permission_code
    FROM user_role ur
    JOIN role_permission rp ON rp.role_id = ur.role_id
    WHERE CURRENT_DATE BETWEEN ur.valid_from AND ur.valid_to
)
SELECT up1.user_id,
       r.rule_id,
       r.risk_level,
       r.description
FROM sod_rule r
JOIN active_user_perm up1 ON up1.permission_code = r.perm_a
JOIN active_user_perm up2 ON up2.user_id = up1.user_id
                         AND up2.permission_code = r.perm_b
ORDER BY r.risk_level, up1.user_id;
```

SQL dialects differ in date handling. Adjust for the target database.

#### Static Conflict Detection (Python)

```python
import pandas as pd

user_roles = pd.DataFrame({
    "user_id": ["JSMITH", "JSMITH", "AREYES", "MCRUZ"],
    "role_id": ["AP_CLERK", "VENDOR_MAINT", "AP_CLERK", "TREASURY_APPROVER"],
})

role_perms = pd.DataFrame({
    "role_id": ["AP_CLERK", "VENDOR_MAINT", "TREASURY_APPROVER"],
    "permission": ["POST_VENDOR_INVOICE", "MAINTAIN_VENDOR_MASTER", "RELEASE_PAYMENT"],
})

rules = pd.DataFrame({
    "rule_id": ["P2P-01", "P2P-02"],
    "perm_a": ["MAINTAIN_VENDOR_MASTER", "POST_VENDOR_INVOICE"],
    "perm_b": ["POST_VENDOR_INVOICE", "RELEASE_PAYMENT"],
    "risk": ["High", "High"],
})

user_perm = (user_roles.merge(role_perms, on="role_id")
             [["user_id", "permission"]].drop_duplicates())

a = rules.merge(user_perm, left_on="perm_a", right_on="permission") \
         .rename(columns={"user_id": "user_a"})[["rule_id", "risk", "perm_b", "user_a"]]
conflicts = a.merge(user_perm, left_on=["user_a", "perm_b"],
                    right_on=["user_id", "permission"])
print(conflicts[["user_id", "rule_id", "risk"]])
```

**Output**

```plaintext
  user_id rule_id  risk
0  JSMITH  P2P-01  High
```

`JSMITH` holds both vendor master maintenance and invoice posting through two separately assigned roles, which is an inter-role conflict that neither role would show on its own.

### Potential Versus Actual Conflicts

Having a conflicting combination of rights (**potential**) is different from having used it on the same transaction chain (**actual**).

- **Potential conflict:** Detected from access configuration. It indicates control design risk.
- **Actual conflict:** Detected from transaction logs, for example the same user ID as creator and approver on one document. It indicates a control failure or possible fraud.

An illustrative exercise-rate metric:

$$ER=\frac{\text{conflicts exercised in period}}{\text{conflicts available in period}}$$

A high $ER$ on a sensitive rule is a forensic priority. A low $ER$ still leaves a latent design deficiency.

#### Forensic Detective Analytics

| Scheme | Access combination | Analytic test |
| --- | --- | --- |
| Fictitious vendor | Vendor maintenance + invoice entry | Vendor created and first invoice entered by same user; vendor address/bank matches an employee record |
| Vendor bank-account diversion | Bank detail change + payment release | Bank detail change shortly before a payment, then reversal afterward |
| Approval threshold evasion | Purchase or invoice creation + approval | Clusters of amounts just under the approval limit; split invoices to the same vendor |
| Ghost employee | Payroll master + payroll processing | Employees with no leave, tax, or benefits activity; bank accounts shared across employees |
| Journal entry manipulation | Journal create + post | Manual entries by users with no accounting role; weekend or after-hours postings; entries posted at period end and reversed |
| Lapping | Cash receipt + AR adjustment | Late application of customer payments; credit memos following payment postings |
| Terminated-user activity | Leaver not disabled | Transactions dated after termination date |
| Shared credential misuse | Shared or generic IDs | Same user ID logged on from multiple locations or overlapping sessions |
| Dormant account misuse | Unused active accounts | Logon or posting by account with long inactivity |
| Privilege abuse | Admin or emergency access | Firefighter sessions without a linked ticket; direct table changes |

### Example: Shell Vendor Scheme Through a Conflict

**Scenario:** An accounts payable (AP) clerk, `JSMITH`, holds vendor master maintenance (inherited from a prior role) and invoice entry. The organization's invoice approval threshold is $10,000, and payment runs execute automatically for approved invoices.

**Detection steps:**

1. Run the static analysis (above) and identify `JSMITH` with rule `P2P-01`.
2. Extract vendors created by `JSMITH` in the last 24 months.
3. Join to invoices for those vendors where the invoice creator is also `JSMITH`.
4. Compare vendor bank accounts and addresses to the employee master.
5. Test invoice amounts against the approval threshold.

**Illustrative result:** 8 invoices at $9,800 each were paid to one vendor created by `JSMITH`.

$$8 \times 9{,}800 = 78{,}400$$

The exposure is $78,400. Each invoice sat $200 under the approval limit, a classic threshold-evasion pattern. The vendor's bank account number matched an employee bank record. [Inference] These facts are consistent with a fictitious vendor scheme but are not proof of intent. Interviews and corroborating evidence are required before any conclusion is reached.

### Remediation and Mitigating Controls

#### Order of Preference

1. **Eliminate the conflict:** Redesign roles or remove one function from the user (preferred).
2. **Preventive control:** Enforce SoD checks at provisioning (access request workflow with automated risk analysis).
3. **Mitigating (compensating) control:** If the conflict is operationally unavoidable, assign a documented control and an accountable risk owner.

#### Mitigating Control Examples

| Conflict | Mitigating control | Characteristics |
| --- | --- | --- |
| Vendor maintenance + invoice entry | Independent monthly review of vendor changes and first-time-vendor payments | Detective, performed by someone with no AP access, evidence retained |
| Journal create + post | Review of all manual journal entries over a threshold by the controller | Detective, uses a system-generated report with completeness checks |
| Cash receipt + AR adjustment | Independent review of credit memos and write-offs, plus customer statement confirmations | Detective, third-party corroboration |
| Payroll master + payroll processing | Comparison of payroll register to HR-approved change report | Detective |
| Small-entity limited staff | Owner reviews bank statements and cancelled checks; mandatory vacation; job rotation | Compensating, depends on owner independence |

A mitigating control only reduces risk if it is **documented, independent, performed timely, uses reliable data, and is evidenced**. A control that exists on paper but is not performed does not mitigate the conflict. An illustrative residual risk model, not a standard:

$$R_u=\sum_{k \in V(u)} w_k \cdot (1-m_k)$$

where $V(u)$ is the set of violated rules for user $u$, $w_k$ is the inherent risk weight of rule $k$, and $m_k \in [0,1]$ is the tested effectiveness of its mitigating control.

### User Access Review (Recertification)

| Step | Description |
| --- | --- |
| Define scope | All users, roles, privileged accounts, and service accounts for in-scope applications |
| Obtain listing | System-generated user and role listing (information produced by the entity, so completeness and accuracy must be validated) |
| Assign reviewers | Business owners who understand job duties, not IT only |
| Review | Reviewer confirms each user's access remains appropriate and flags conflicts |
| Remediate | Removal tickets raised and closed within a defined time |
| Evidence | Retain listings, sign-off, exceptions, and proof of removal |
| Escalate | Unreviewed or unremediated items go to management |

**Frequency:** Commonly quarterly or semi-annual for financially significant applications and privileged access, and annual for lower-risk systems. [Inference] Frequency should reflect risk, not a fixed rule.

### Audit and Testing Procedures

1. Obtain the SoD policy and ruleset. Test that it covers the significant cycles and is approved and maintained.
2. Obtain the full user, role, and permission population and test its completeness and accuracy (for example, reconcile user counts to system reports, rerun the extraction independently).
3. Run the SoD analysis. Document potential conflicts by user and rule.
4. For each conflict, examine the documented mitigating control and test its operation (reperform, inspect evidence).
5. Perform usage analysis to determine whether conflicts were exercised.
6. Test the joiner-mover-leaver process: select terminated users and verify timely disablement, and select movers and verify removal of prior access.
7. Test privileged and emergency access: review logs and approvals for a sample.
8. Test user access reviews: confirm completeness, timeliness, independence of the reviewer, and follow-through on removals.
9. Evaluate deficiencies by considering the likelihood and magnitude of potential misstatement and whether compensating controls exist. A deficiency may be a control deficiency, a significant deficiency, or a material weakness depending on severity.

### Common Pitfalls

- **Role names mislead:** A role called "AP Display" may include change permissions. Test actual permissions, not titles.
- **Ignoring non-production and technical routes:** Direct database, operating system, or table-edit access can bypass application-level SoD.
- **Cross-system blind spots:** Conflicts that span the ERP, banking portal, and procurement platform are missed by single-system tools.
- **Excess mitigation reliance:** Large numbers of conflicts "mitigated" by the same overburdened reviewer is a design signal, not a solution.
- **Stale rulesets:** New modules, Fiori apps, or custom transactions may not be mapped to functions.
- **Shared and generic IDs:** Prevent attribution and invalidate usage analysis.
- **Unvalidated reports:** Using extracts without testing completeness weakens audit and forensic conclusions.
- **Treating potential as proof:** A conflict is an opportunity indicator, not evidence of wrongdoing. Behavior may vary by system configuration and release.

### Key Performance Indicators

| KPI | Purpose |
| --- | --- |
| Count of unmitigated high-risk conflicts | Direct measure of exposure |
| Percentage of conflicts with tested mitigating controls | Control coverage |
| Time to disable leaver accounts | JML effectiveness |
| Access review completion rate and remediation time | Governance health |
| Number of privileged and emergency access sessions without ticket | Privileged access discipline |
| Actual conflict exercise rate $ER$ | Forensic prioritization |

**Key Points**

- SoD separates authorization, custody, recording, and reconciliation so that fraud or error requires collusion.
- Conflicts arise within a role, across assigned roles, across systems, and through technical bypass paths.
- Preferred remediation is to remove the conflict. Mitigating controls are a fallback and must be tested.
- Distinguish **potential** conflicts (access design) from **actual** conflicts (exercised in transactions).
- Access and log data must be validated for completeness and accuracy before it supports audit or forensic conclusions.
- Detection of a conflict indicates opportunity, not guilt. Corroborating evidence is required before attributing intent.

**Conclusion**

Effective user access governance combines preventive design (role architecture and provisioning checks), detective monitoring (SoD analysis and transaction analytics), and periodic review. For forensic accountants, the same access data reconstructs who could and did act, which narrows suspects, supports scheme identification, and quantifies exposure.

**Related Topics**

- Privileged Access Management and Emergency Access Logging
- Role Engineering and Business Role Design
- Information Technology General Controls (ITGC) Testing
- Master Data Governance and Vendor Master Integrity
- Journal Entry Testing and Fraud Analytics
- Continuous Controls Monitoring
- Fraud Risk Assessment and the Fraud Triangle
- Identity Governance and Administration (IGA)
- Audit Log Analysis and Digital Evidence Preservation
- Cross-System SoD in Cloud and Multi-ERP Environments