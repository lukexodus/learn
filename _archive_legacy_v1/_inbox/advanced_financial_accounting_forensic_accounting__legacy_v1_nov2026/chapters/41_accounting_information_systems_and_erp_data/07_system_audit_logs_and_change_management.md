## System Audit Logs and Change Management


### Overview

A **system audit log** (audit trail) is a chronological, system-generated record of events that shows who did what, to which object, when, from where, and with what result. **Change management** is the controlled process by which modifications to applications, configurations, data structures, infrastructure, and master data are requested, assessed, approved, tested, implemented, and reviewed.

The two are linked. Change management defines which changes are *authorized*, and audit logs show which changes *actually occurred*. The gap between the two is where unauthorized changes, control overrides, and fraud concealment are found.

In an Accounting Information System (AIS) or Enterprise Resource Planning (ERP) platform, these controls belong to the **Information Technology General Controls (ITGC)** domains of program change, program development, computer operations, and access to programs and data. A weakness here can undermine every automated control and system-generated report that depends on the platform.

### Why It Matters

- **Reliance on automation:** Automated controls (three-way match, tolerance checks, approval workflows, interest and depreciation calculations) are reliable only if their configuration and code are protected from unauthorized change.
- **Fraud concealment:** Schemes frequently involve altering configuration (raising tolerances, closing or reopening periods), editing master data temporarily, or disabling and clearing logs.
- **Forensic reconstruction:** Logs are the primary source for establishing timeline, actor, and sequence in an investigation.
- **Evidence quality:** Logs that are incomplete, unprotected, or not time-synchronized weaken or invalidate conclusions.

**Frameworks and standards (verify the current version in scope):**

| Source | Relevant provisions |
| --- | --- |
| COSO Internal Control Framework (2013) | Principle 11 (technology general controls), Principle 12 (policies and procedures), Principle 16 (ongoing monitoring) |
| PCAOB AS 2201 and AICPA ITGC practice | Program change management is a core ITGC domain supporting reliance on IT-dependent controls |
| ISO/IEC 27001:2022 Annex A | 8.15 Logging, 8.16 Monitoring activities, 8.17 Clock synchronization, 8.31 Separation of development, test and production environments, 8.32 Change management |
| NIST SP 800-53 Rev. 5 | AU family (AU-2, AU-3, AU-6, AU-8, AU-9, AU-11, AU-12) and CM family (CM-2, CM-3, CM-5, CM-6) |
| NIST SP 800-92 | Guide to Computer Security Log Management |
| COBIT 2019 | BAI06 (Managed IT Changes), BAI07 (Managed IT Change Acceptance and Transitioning), DSS05 (Managed Security Services) |
| ITIL 4 | Change enablement practice (standard, normal, and emergency changes) |
| AICPA SOC 2 | Common criterion CC8.1 (change management) |
| ISO/IEC 27037 | Guidelines for identifying, collecting, acquiring, and preserving digital evidence |

[Inference] Regulatory log-retention periods vary by jurisdiction and industry, so confirm the applicable legal requirement before setting a retention policy.

### Foundational Concepts

#### Key Definitions

| Term | Definition |
| --- | --- |
| Event | A discrete occurrence recorded by a system (logon, posting, field change, job run) |
| Audit trail | The ordered set of records allowing reconstruction of a transaction or action from origin to result |
| Change document | An ERP-level record of before and after values for a business object field (for example, a vendor bank account) |
| Security log | Records of authentication, authorization, privilege use, and security configuration events |
| Configuration baseline | The approved, documented state of a system against which changes are measured |
| Transport / release package | A bundle of configuration or code objects moved between environments |
| Emergency change | An urgent change implemented with an expedited approval path, requiring retrospective review |
| Segregation of Duties (SoD) | The principle that no single person controls all stages of a transaction or change |

#### Anatomy of a Useful Log Record

A log record supports attribution only if it captures the following elements.

| Element | Question answered | Examples |
| --- | --- | --- |
| Who | Which identity acted | Unique user ID, service account, session ID |
| What | Which action and object | Create, change, delete, display; vendor record; field name |
| Before / after | What value changed | Old value, new value |
| When | Time of event | Timestamp with time zone, synchronized to a trusted source |
| Where | Origin | Terminal, IP address, application server, client |
| How | Path used | Transaction code, API, batch job, direct database session |
| Outcome | Success or failure | Return code, error message |
| Reference | Link to authorization | Change ticket number, transport ID |

If the "who" is a shared or generic ID, attribution to a person fails regardless of how detailed the other fields are.

### Categories of Logs

| Log category | Content | Forensic value |
| --- | --- | --- |
| Authentication logs | Logon success and failure, lockouts, MFA events | Impersonation, brute force, off-hours access |
| Application / business logs | Document creation, posting, approval, reversal | Transaction attribution and sequence |
| Master data change logs | Field-level before and after values for vendors, customers, employees, accounts | Fictitious entities, bank-detail diversion |
| Configuration change logs | Changes to tolerances, posting periods, workflow, number ranges, tax codes | Control override and concealment |
| Code and release logs | Source commits, build records, transport imports | Unauthorized or untested logic changes |
| Database logs | Transaction logs, native audit, privileged session activity | Changes made outside the application |
| Operating system logs | Logons, privilege escalation, file changes, audit-log clearing | Anti-forensic activity |
| Batch / job logs | Scheduled job definitions, executions, failures | Altered or unauthorized scheduled processing |
| Interface logs | File and message transfers between systems | Tampering with data in transit (payments, payroll files) |
| Cloud / SaaS logs | Admin console events, API calls, tenant configuration | Cloud-ERP configuration changes |

### Log Pipeline and Protection

A log is trustworthy only if every hand-off between generation and review is protected.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 320" width="830" height="320" role="img">
<title>Audit Log Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="830" height="320" fill="#ffffff" />
<text x="415" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Audit Log Pipeline (svg_diagram)</text>
<rect x="10" y="60" width="140" height="170" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="80" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">1. Sources</text>
<text x="80" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">ERP application</text>
<text x="80" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Database</text>
<text x="80" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Operating system</text>
<text x="80" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Identity / SSO</text>
<text x="80" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Cloud / network</text>
<rect x="175" y="60" width="140" height="170" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="245" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#78350f">2. Collection</text>
<text x="245" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Agents / forwarders</text>
<text x="245" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Time sync (NTP)</text>
<text x="245" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Parse / normalize</text>
<text x="245" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Completeness checks</text>
<rect x="340" y="60" width="140" height="170" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="410" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">3. Protected Store</text>
<text x="410" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Central repository</text>
<text x="410" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Write-once storage</text>
<text x="410" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Hash chaining</text>
<text x="410" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Restricted access</text>
<rect x="505" y="60" width="140" height="170" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="575" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#831843">4. Analytics</text>
<text x="575" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">SIEM correlation rules</text>
<text x="575" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">Change vs. ticket tests</text>
<text x="575" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">Exception reports</text>
<text x="575" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">Gap / anomaly tests</text>
<rect x="670" y="60" width="150" height="170" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="745" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">5. Review / Evidence</text>
<text x="745" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Reviewer sign-off</text>
<text x="745" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Ticket linkage</text>
<text x="745" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Retention schedule</text>
<text x="745" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Case file export</text>
<line x1="150" y1="145" x2="173" y2="145" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="315" y1="145" x2="338" y2="145" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="145" x2="503" y2="145" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="645" y1="145" x2="668" y2="145" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="10" y="255" width="810" height="45" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="415" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Any stage can be attacked by an insider with administrative rights</text>
<text x="415" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Protect each hand-off: separate log administrators from system administrators and monitor the pipeline itself</text>
</svg>

#### Integrity: Hash Chaining

A hash chain makes retroactive edits detectable. If $e_i$ is the $i$-th log entry, $H$ a cryptographic hash function (for example SHA-256), $\parallel$ concatenation, and $h_0$ a trusted anchor value:

$$h_i = H(h_{i-1} \parallel e_i)$$

Altering any entry $e_k$ changes $h_k$ and every subsequent $h_j$ for $j \ge k$. Periodically storing the latest $h_i$ in a separate system or custody makes tampering visible. Behavior depends on the implementation, so verify how the chosen logging product anchors and stores the chain.

#### Completeness: Sequence Gap Test

Document numbers from a single number range are normally sequential. For sorted numbers $n_1 < n_2 < \dots < n_m$, a gap exists where:

$$n_{i+1} - n_i > 1$$

The count of missing numbers is:

$$\text{missing} = (n_m - n_1 + 1) - m$$

Gaps are not proof of deletion. Legitimate causes include number buffering, rolled-back transactions, archiving, and intentionally skipped intervals. Gaps must be investigated and explained.

#### Backdating Metric

Let $d_{entry,i}$ be the system-recorded entry date and $d_{post,i}$ the posting date of journal entry $i$. The posting lag in days is:

$$\Delta_i = d_{entry,i} - d_{post,i}$$

Entries where $\Delta_i$ exceeds a policy threshold $\tau$ (for example, entered after period close) warrant review.

#### Retention Capacity Estimate

With $E$ events per day, $S$ average bytes per event, and $D$ retention days, raw storage is:

$$Storage = E \times S \times D$$

For $E = 50{,}000{,}000$, $S = 500$ bytes, $D = 365$:

$$50{,}000{,}000 \times 500 = 25 \text{ GB/day}, \quad 25 \times 365 = 9{,}125 \text{ GB} \approx 9.1 \text{ TB}$$

Indexing, replication, and compression change the real footprint. Volume figures should come from measurement, not this estimate.

### ERP and System-Specific Logging Constructs

Terminology and capability differ by vendor and release. Verify against the version in scope. [Inference] Some features may require configuration or additional licensing.

| Platform | Logging and change constructs |
| --- | --- |
| SAP ECC / S/4HANA | Change documents (`CDHDR` header, `CDPOS` items), Security Audit Log (`SM19`/`SM20`; newer releases use `RSAU_CONFIG`/`RSAU_READ_LOG`), table logging (profile parameter `rec/client`, table `DBTABLOG`, report `RSTBHIST`), `SE16N` change logging (`SE16N_CD_KEY`, `SE16N_CD_DATA`), transport tables (`E070`, `E071`) and Transport Management System (`STMS`), client settings (`SCC4`), system change option (`SE06`), system log (`SM21`) |
| Oracle E-Business Suite | AuditTrail on selected tables, Sign-On Audit, concurrent program logs |
| Oracle Fusion Cloud | Audit policies and audit reports; setup export/import of configuration |
| Microsoft Dynamics 365 Finance | Database logging, document change history, environment and deployment logs |
| NetSuite | System Notes on records and script deployment history |
| Workday | Audit trail on business process history and security configuration changes |

**SAP-specific points to understand:**

- Change documents record only fields flagged for change logging by the object's definition. A field absent from the log definition is not captured.
- Posted accounting documents are generally restricted from changing core fields, and permitted edits (such as text or reference fields) appear in change documents. Reversal, rather than deletion, is the standard correction path.
- Configuration that directly affects financial controls includes tolerance limits for invoice verification (`OMR6`), posting period variants (`OB52`), and payment and clearing tolerances. Changes to these deserve a dedicated monitoring report.
- The client role in `SCC4` (for example, Production) and the "changes allowed" settings control whether configuration can be changed directly in production. Open settings in production are a significant finding.
- Debugging with variable change, direct table edit authorizations, and operating-system or database-level access can bypass application logging.

[Inference] In S/4HANA the data model changed (for example, the Universal Journal and Business Partner concept), so table names and extraction logic from older releases must be revalidated.

### Limitations of Logs

| Limitation | Implication |
| --- | --- |
| Logging not enabled or scoped narrowly | Silent gaps; absence of a record is not evidence that nothing happened |
| Read access often not logged | Data viewing and exfiltration may be invisible |
| Privileged users can alter or disable logs | Log administrators must be independent of the people being monitored |
| Logs overwritten or rotated | Evidence lost unless centrally retained |
| Clock drift or mixed time zones | Timeline reconstruction errors; correlation across systems fails |
| Direct database or OS changes | Application-level logs do not capture them |
| Shared or generic accounts | Actions cannot be attributed to a person |
| Log volume | Important events are buried without filtering and alerting |

**Common security-log indicators (Windows examples, verify per version):**

| Event ID | Meaning |
| --- | --- |
| 4624 / 4625 | Successful / failed logon |
| 4672 | Special privileges assigned to a new logon |
| 4720 | User account created |
| 4732 | Member added to a local security group |
| 1102 | Security audit log cleared |

### Change Management Fundamentals

#### Types of Changes in an Accounting Context

| Change type | Examples | Financial reporting risk |
| --- | --- | --- |
| Application code | Custom reports, interfaces, calculation routines | Incorrect or manipulated computation |
| Configuration | Tolerances, posting periods, tax codes, approval workflows, number ranges | Weakened or bypassed automated controls |
| Master data | Vendor bank details, credit limits, chart of accounts | Fictitious or diverted transactions |
| Data fix / backend correction | Direct updates to production data | Unreviewed alteration of records |
| Infrastructure | Servers, databases, network, patches | Availability and security exposure |
| Vendor releases and upgrades | ERP patches, SaaS quarterly releases | Unvalidated logic or behavior change |
| End-user computing | Spreadsheets and macros used in financial close | Unversioned formulas and no audit trail |

#### Environment Separation

Changes should move through separate environments, commonly Development (DEV), Quality Assurance/Test (QA), and Production (PROD). The principle is that developers build in DEV, independent testers validate in QA, and only authorized release personnel migrate to PROD. A developer who can both write code and import it to production holds an SoD conflict.

#### Change Lifecycle

```mermaid
flowchart TD
    A[Change Request Logged] --> B[Impact and Risk Assessment]
    B --> C{Change Type}
    C -->|Standard| D[Pre-approved Template]
    C -->|Normal| E[Change Approval Board Review]
    C -->|Emergency| F[Expedited Approval]
    D --> G[Build or Configure in Development]
    E --> G
    F --> G2[Fix Applied with Minimum Testing]
    G --> H[Test in QA and UAT Sign-off]
    H --> I{Tests Passed}
    I -->|No| G
    I -->|Yes| J[Release Approval]
    J --> K[Migration to Production by Independent Party]
    G2 --> K
    K --> L[Post-Implementation Review]
    L --> M[Close Ticket and Update Baseline]
    F -.-> N[Retrospective Review within Set Deadline]
    N --> L
```

#### Key Change Controls

| Control | Purpose | Evidence |
| --- | --- | --- |
| Documented request with business justification | Establishes need and ownership | Ticket with requester and approver |
| Risk and impact assessment | Identifies financial reporting and control impact | Assessment record |
| Authorization before build and before release | Prevents unapproved work and unapproved deployment | Timestamped approvals |
| Independent testing and user acceptance | Verifies the change works and has no unintended effects | Test scripts, results, sign-off |
| Separate implementer | Prevents self-approval and self-deployment | Migration log showing the implementer differs from the developer |
| Production access restriction | Prevents direct edits | Closed client or system settings, access listing |
| Emergency change procedure | Allows urgent fixes with after-the-fact review | Emergency ticket and retrospective approval |
| Rollback plan | Allows restoration if failure occurs | Documented backout steps |
| Configuration baseline and drift detection | Detects unrecorded changes | Baseline compared to actual configuration |
| Post-implementation review | Confirms outcome and closes the loop | Review sign-off |

#### Cloud, SaaS, and DevOps Considerations

- **Vendor-managed releases:** In cloud ERP, the provider controls the code base and release schedule. The customer remains responsible for configuration changes, regression testing of key processes, and monitoring tenant admin activity.
- **Service organization reports:** A SOC 1 Type 2 report describes the provider's controls over its environment. It includes Complementary User Entity Controls (CUECs) that the customer must implement itself, and a gap in CUEC performance is the customer's deficiency.
- **CI/CD pipelines:** Evidence shifts to source control and pipeline records: commit history, pull request approvals, branch protection rules, signed commits, build logs, and deployment logs. Verify that the pipeline cannot be bypassed by direct production deployment.
- **Infrastructure as code:** Changes to infrastructure are code changes and should follow the same approval and testing path.

### Forensic Analytics

| Scheme or concern | Log or change evidence | Analytic test |
| --- | --- | --- |
| Control override via configuration | Configuration change log for tolerances, workflow, period settings | Change outside approved window; no matching ticket; change reverted shortly after |
| Vendor bank-account diversion | Master data change log | Bank detail changed, payment released, then value restored within hours or days |
| Backdated journal entries | Entry timestamp vs. posting date | $\Delta_i > \tau$; entries posted into closed periods |
| Reopened accounting period | Posting period configuration log | Period reopened outside the close calendar, followed by postings |
| Unauthorized production change | Transport or deployment import log | Import with no approved ticket; implementer equals developer |
| Direct data manipulation | Database audit; table edit logging | Table updates with no associated application document |
| Log tampering | OS, database, and log-platform events | Audit log cleared; logging disabled; gap in event volume during an incident window |
| Terminated or dormant user activity | Authentication and posting logs | Logons or postings after termination date or after long inactivity |
| Off-hours activity | Timestamps | Postings or master data edits on weekends, holidays, or overnight, filtered against normal patterns |
| Missing documents | Number sequences | Gaps in document number ranges without a documented cause |
| Shared credential use | Authentication logs | Same ID from multiple locations or overlapping sessions |
| Scheduled job abuse | Batch job definition and execution logs | New or modified job running with a privileged ID outside change records |

**Reconciliation metric for change governance:**

$$UCR = \frac{\text{production changes with no approved ticket}}{\text{total production changes}}$$

A non-zero $UCR$ on financially significant systems requires explanation, and the denominator must come from a system-generated population rather than a ticket list alone.

### Practical Examples

#### SQL: Production Imports with No Approved Ticket

Assumed schema: `prod_import_log(transport_id, released_by, imported_by, import_ts_prod)` and `change_ticket(ticket_id, transport_id, status, approved_at)`.

```sql
SELECT t.transport_id,
       t.released_by,
       t.imported_by,
       t.import_ts_prod
FROM prod_import_log t
LEFT JOIN change_ticket c
       ON c.transport_id = t.transport_id
      AND c.status = 'APPROVED'
      AND c.approved_at <= t.import_ts_prod
WHERE c.transport_id IS NULL
ORDER BY t.import_ts_prod;
```

Rows returned are imports with no approved ticket on record at the time of import, which are candidates for unauthorized change. The population starts from the system import log, not the ticket system, so unrecorded changes are not missed. Adjust syntax for the target database.

#### SQL: Document Number Gap Detection

```sql
SELECT prev_no + 1 AS gap_start,
       doc_no - 1  AS gap_end
FROM (
    SELECT doc_no,
           LAG(doc_no) OVER (ORDER BY doc_no) AS prev_no
    FROM fi_document
    WHERE company_code = '1000'
      AND fiscal_year  = 2026
) s
WHERE doc_no - prev_no > 1;
```

#### Python: Change-and-Revert Detection

```python
import pandas as pd

chg = pd.DataFrame({
    "object_id": ["V1001", "V1001", "V2002"],
    "field": ["BANK_ACCT", "BANK_ACCT", "BANK_ACCT"],
    "old_value": ["111", "999", "555"],
    "new_value": ["999", "111", "556"],
    "changed_by": ["JSMITH", "JSMITH", "AREYES"],
    "changed_at": pd.to_datetime([
        "2026-03-01 18:05", "2026-03-02 07:40", "2026-03-05 10:15"
    ]),
}).sort_values(["object_id", "field", "changed_at"])

grp = chg.groupby(["object_id", "field"])
chg["next_new"] = grp["new_value"].shift(-1)
chg["next_at"] = grp["changed_at"].shift(-1)
chg["hours_to_revert"] = (chg["next_at"] - chg["changed_at"]).dt.total_seconds() / 3600

flag = chg[(chg["next_new"] == chg["old_value"]) & (chg["hours_to_revert"] <= 24)]
print(flag[["object_id", "field", "changed_by", "hours_to_revert"]]
      .round(2).to_string(index=False))
```

**Output**

```plaintext
object_id      field  changed_by  hours_to_revert
    V1001  BANK_ACCT      JSMITH            13.58
```

Vendor `V1001`'s bank account was changed and restored about 13.58 hours later by the same user. The next step is to check whether any payment to this vendor was released inside that window. Exact column spacing varies with the pandas version.

### Example: Tolerance Override Concealed by Reversion

**Scenario:** An analyst with access to invoice tolerance configuration wants to pass inflated invoices from a related supplier. The configured price-variance tolerance is 5%, and invoices exceeding it are blocked for review.

**Evidence from logs:**

1. The configuration change log shows the price tolerance raised from 5% to 30% on 14 March 2026 at 22:10 by user `JSMITH`.
2. The same log shows the tolerance restored to 5% on 15 March 2026 at 06:05 by `JSMITH`.
3. The change ticket system holds no ticket referencing this change.
4. The invoice log shows 6 invoices posted for the supplier between those two timestamps, with no blocks triggered.

**Quantification:** The 6 related purchase orders total $200,000. The invoices were posted at 125% of order value.

$$200{,}000 \times 1.25 = 250{,}000$$



$$250{,}000 - 200{,}000 = 50{,}000$$

The excess billed over order value is $50,000. Each invoice's 25% variance exceeds the normal 5% tolerance, so under the original configuration all would have been blocked. The window of about 7 hours and 55 minutes also shows the pattern of a temporary override followed by cleanup.

$$\text{window} = 06{:}05 - 22{:}10 = 7\text{ h }55\text{ min}$$

**Interpretation:** [Inference] These facts are consistent with a deliberate control override, but they do not establish intent. Corroboration is needed, such as the supplier's relationship to employees, who received the goods, whether the goods were actually delivered, interview evidence, and session data (terminal, IP address) for the configuration change.

**Control failures revealed:** configuration changes possible in production without a ticket, no alert on tolerance change, and no review of configuration change logs.

### Audit and Testing Procedures

1. **Understand the environment.** Identify in-scope systems, environments, deployment mechanisms, and who holds release and production access.
2. **Obtain the population of production changes** from system-generated sources (transport or deployment logs, configuration change logs), not only from the ticket tool. Test completeness and accuracy of the extraction by reconciling counts or rerunning the query independently.
3. **Select a sample** according to the engagement methodology. Trace each change to its ticket, risk assessment, approval, test evidence, user acceptance, and release approval.
4. **Test independence.** Confirm the developer, approver, and implementer are different people, and confirm the approver had authority.
5. **Reverse-trace** from tickets to system records to confirm approved changes were implemented as approved and not altered afterward.
6. **Test emergency changes.** Confirm retrospective approval and review occurred within the defined deadline.
7. **Assess direct-change paths.** Inspect production client or system settings, direct table edit access, debugging authorizations, and database-level access.
8. **Test logging configuration.** Confirm logging is enabled for the intended events and tables, retention meets policy, and log content is protected from alteration.
9. **Test log integrity and monitoring.** Verify time synchronization, restricted log administration, alerts on log clearing or logging disablement, and evidence that someone reviews exceptions.
10. **Evaluate deficiencies.** Consider the likelihood and magnitude of potential misstatement and the presence of compensating controls. A deficiency may be a control deficiency, significant deficiency, or material weakness, depending on severity.

**Forensic evidence handling:**

- Preserve logs promptly before rotation and capture them in a forensically sound manner (for example, read-only export with hash values recorded).
- Document chain of custody for every extract.
- Record the source system, query, extraction date and time, and the person who ran it.
- [Inference] Admissibility rules for electronic records vary by jurisdiction. Some jurisdictions allow certification of business records generated by an electronic process, so confirm requirements with counsel.

### Common Pitfalls

- **Auditing from the ticket list:** A ticket-based population hides changes made with no ticket. Start from system-generated records.
- **Assuming logging is on:** Verify configuration. Absence of log entries may reflect disabled logging.
- **Ignoring configuration changes:** Teams often monitor code transports but not tolerances, workflow, and period settings, which are the most financially significant.
- **Unsynchronized clocks:** Cross-system timelines fail if time sources differ.
- **Same person administers the system and the logs:** The monitored party controls the evidence.
- **Overreliance on "emergency" labels:** A high share of emergency changes suggests the process is being used to bypass review.
- **Unvalidated extracts:** Conclusions from incomplete exports are not defensible.
- **Treating a gap or anomaly as proof:** Gaps, off-hours activity, and reversions are indicators requiring explanation, not conclusions of wrongdoing.
- **Cloud responsibility confusion:** Assuming the provider's SOC report covers customer configuration changes and CUECs.
- **End-user computing blind spot:** Spreadsheets feeding the financial close often lack change control and version history.

### Key Performance Indicators

| KPI | Purpose |
| --- | --- |
| Unauthorized change rate $UCR$ | Direct measure of change process failure |
| Percentage of emergency changes with timely retrospective review | Emergency process discipline |
| Number of direct production changes | Exposure to bypass paths |
| Log source coverage (sources sending logs to the central store ÷ in-scope sources) | Completeness of monitoring |
| Mean time from critical event to alert review | Detective control timeliness |
| Alerts on logging disablement or log clearing, and time to respond | Anti-tampering effectiveness |
| Percentage of configuration changes to key financial settings reviewed | Control override monitoring |

**Key Points**

- Audit logs show what happened, and change management shows what was authorized. Comparing the two exposes unauthorized and concealed changes.
- Useful logs capture who, what, before and after values, when, where, how, and outcome, with unique user IDs and synchronized time.
- Logs must be complete, protected, centrally retained, and monitored. Hash chaining, write-once storage, and independent log administration support integrity.
- Configuration and master data changes are as financially significant as code changes.
- Change populations must come from system-generated sources, and independence between developer, approver, and implementer must be tested.
- Cloud and DevOps environments shift evidence to provider reports, tenant admin logs, source control, and pipeline records.
- Anomalies are indicators requiring corroboration, and absence of a log entry is not proof of absence of an event.
- Evidence must be preserved with documented chain of custody. Behavior and table names vary by system and release.

**Conclusion**

Reliable financial information depends on a platform whose configuration and code cannot be altered without authorization and whose activity can be reconstructed afterward. Effective programs combine disciplined change management, broad and protected logging, independent monitoring, and periodic testing. For the forensic accountant, the same logs and change records establish timelines, attribute actions, quantify exposure, and detect concealment attempts such as temporary overrides and log tampering.

**Related Topics**

- Information Technology General Controls (ITGC) Testing
- Privileged Access Management and Emergency Access Logging
- Journal Entry Testing and Fraud Analytics
- Master Data Governance and Vendor Master Integrity
- Security Information and Event Management (SIEM) for Financial Systems
- Digital Evidence Preservation and Chain of Custody
- Configuration Management and Drift Detection
- SOC 1 Reports and Complementary User Entity Controls
- Continuous Controls Monitoring
- End-User Computing and Spreadsheet Controls