## Emergency Access and Privileged User Management


### Overview

Privileged users in an ERP landscape (SAP S/4HANA, SAP ECC, Oracle E-Business Suite, Oracle Fusion, Microsoft Dynamics 365, Infor, NetSuite) hold access powerful enough to alter financial postings, change master data, modify system configuration, and bypass application-level controls. In an MRP context, a privileged user can change BOMs, routings, planning parameters, MRP controllers, safety stock, lot-size procedures, and inventory valuations. A single unauthorized change can cascade into incorrect planned orders, purchase requisitions, and production schedules.

**Emergency access** (often called *firefighter*, *break-glass*, or *elevated-access* management) is the controlled, time-boxed, fully logged process of granting a user temporary access beyond their normal role to resolve production incidents. **Privileged User Management (PUM)** is the broader discipline of identifying, restricting, monitoring, and periodically reviewing all accounts with elevated capability.

**Key Points**

- Privileged access is a *risk concentration*: it must be minimized, time-limited, monitored, and reviewed.
- Emergency access is an exception path, not a workaround for poor role design.
- Every emergency session must be attributable to a named individual, justified, approved, logged, and reviewed after the fact.
- Controls must satisfy regulatory frameworks (SOX, ISO 27001, SOC 1/2, GDPR, PCI DSS, and local equivalents); exact requirements vary by jurisdiction and auditor interpretation.

---

### Categories of Privileged Access in ERP

| Category | Examples (SAP-oriented) | Risk |
| --- | --- | --- |
| Superuser / all-authorization profiles | `SAP_ALL`, `SAP_NEW` | Full system control, bypasses segregation of duties (SoD) |
| Basis / system administration | `SM49`, `SM69`, `SE38`, `SE16N` edit, `SM59`, `STMS` | Code execution, data modification, transport manipulation |
| Security administration | `SU01`, `PFCG`, `SU10`, `SUIM` | Can grant any other access |
| Batch / background / RFC users | System-type and service-type users | Non-interactive, shared credentials, often over-privileged |
| Functional power users | MRP controllers with change access to planning file entries, finance period-close users | Business-process integrity risk |
| Database administrators | Direct DB access (HANA, Oracle, SQL Server) | Bypasses the application and its audit trail entirely |
| Default / vendor accounts | `SAP*`, `DDIC`, `EARLYWATCH`, `SAPCPIC`, Oracle `SYS`, `SYSTEM`, `SCOTT` | Well-known credentials, common attack targets |
| Cloud / OS-level | Cloud IAM administrators, OS `root`/`<sid>adm` | Infrastructure-level compromise |

---

### Core Principles

1. **Least privilege**: grant only the authorizations required for the task.
2. **Separation of duties (SoD)**: no single identity should both initiate and approve a sensitive transaction.
3. **Just-in-time (JIT) access**: elevate only when needed, revoke automatically.
4. **Accountability**: no shared privileged accounts; every action maps to an individual.
5. **Complete auditability**: session activity is captured in tamper-resistant logs.
6. **Defense in depth**: combine preventive (role design, approvals), detective (log review, alerts), and corrective (revocation, incident response) controls.

---

### Emergency Access Lifecycle

```mermaid
flowchart TD
    A[Production incident occurs] --> B[User submits emergency access request]
    B --> C{Request validated?<br/>Ticket ID, reason, duration}
    C -- No --> D[Request rejected and logged]
    C -- Yes --> E[Owner/Controller approval]
    E -- Rejected --> D
    E -- Approved --> F[Firefighter ID assigned<br/>time-boxed and scoped]
    F --> G[User logs on and performs work<br/>Session logging active]
    G --> H[Access expires or is manually closed]
    H --> I[Log collection and consolidation]
    I --> J[Controller reviews activity<br/>vs. stated purpose]
    J --> K{Anomalies found?}
    K -- Yes --> L[Escalate to security and audit<br/>Incident investigation]
    K -- No --> M[Review signed off and archived]
    L --> M
```

**Lifecycle Stages**

1. **Request**: requester supplies incident/ticket reference, business justification, target system and client, requested duration, and intended activity.
2. **Approval**: a designated *firefighter controller* (often the process owner or a delegate, never the requester) approves. Multi-level approval is common for high-risk access.
3. **Provisioning**: the user is either (a) granted the right to *assume* a pre-built firefighter ID, or (b) assigned a temporary role with an explicit validity window.
4. **Execution**: the session is logged (transactions executed, tables changed, before/after values, commands run).
5. **Termination**: access expires automatically; manual early closure is supported.
6. **Post-activity review**: the controller reviews the log against the stated purpose and records the outcome.
7. **Retention**: evidence is archived for the required retention period (commonly aligned to audit cycles, often 1 to 7 years depending on policy and regulation).

---

### Emergency Access Models

**1. Firefighter ID model (SAP GRC Access Control style)**

Pre-defined generic privileged IDs (e.g., `FF_FIN_01`, `FF_MRP_01`) hold broad authorizations but are *locked by default*. Users are *assigned* to a firefighter ID via a request workflow, then *check out* the ID for a defined period. All activity is attributed to the requesting individual through logon tracking.

**2. Temporary role assignment model**

A user's own ID receives an elevated role with a hard validity end date (`Valid To`). Simpler, but attribution is native and there is no separate ID to protect; however, session-level logging must be added separately.

**3. Privileged Access Management (PAM) vault model**

A dedicated PAM platform (CyberArk, BeyondTrust, Delinea/Thycotic, HashiCorp Vault, or cloud-native equivalents) stores credentials, performs check-out with rotation after use, brokers sessions through a jump host or proxy, and records sessions (keystrokes, video).

**4. Break-glass offline account model**

A small number of highly privileged accounts whose credentials are sealed (physically or in a vault with dual-control retrieval), used only when normal identity systems or approval workflows are unavailable. Use triggers an immediate high-severity alert.

| Model | Attribution | Logging depth | Operational overhead | Best for |
| --- | --- | --- | --- | --- |
| Firefighter ID | Via checkout mapping | High (transaction and change level) | Medium | SAP-centric environments |
| Temporary role | Native | Depends on system logging | Low | Lower-risk, routine elevation |
| PAM vault | Via check-out record | Very high (session recording) | Higher | Cross-platform, infrastructure access |
| Break-glass account | Manual and procedural | Alert-driven | Low volume, high scrutiny | Identity-provider outage scenarios |

---

### SAP-Oriented Implementation Detail

**Emergency access in SAP GRC Access Control (Emergency Access Management, EAM)**

Components and concepts (naming and configuration screens vary by GRC release):

- **Firefighter ID**: generic dialog-type user with a privileged role set.
- **Firefighter role**: the authorization content assigned to the firefighter ID.
- **Firefighter Owner**: accountable for the ID.
- **Firefighter Controller**: reviews and approves usage and reviews logs.
- **Reason codes**: standardized justifications selectable at request time.
- **Log reports**: transaction log, change document log, system log, OS command log, session summary.
- **Central vs. decentral firefighter**: a central GRC system manages requests and reviews while firefighter IDs live in each connected target system.

**Configuration checklist (illustrative)**

```plaintext
1. Define connectors from GRC to each target system (ECC, S/4HANA, etc.)
2. Create firefighter IDs in each target system (user type: dialog or reference)
3. Maintain firefighter roles (scoped by process area, e.g., MRP/Production, Finance, Basis)
4. Register firefighter IDs and assign owners and controllers in GRC
5. Configure reason codes and default validity periods
6. Schedule background jobs for log synchronization and notification
7. Configure workflows for request approval and log review
8. Enable email/alert notifications for checkout events
9. Test end-to-end: request, approve, checkout, execute, checkin, review
```

**Baseline system-level controls**

- Lock and change the default password of `SAP*` and `DDIC`; set profile parameter `login/no_automatic_user_sapstar = 1` so that the hard-coded `SAP*` fallback is disabled when the user master record is deleted.
- Set `auth/rfc_authority_check` to enforce authorization checks on RFC calls.
- Restrict `S_DEVELOP` (debug/replace), `S_TABU_DIS` (table maintenance), `S_TABU_NAM`, `S_RFC`, `S_USER_GRP`, `S_USER_AGR`, and `S_USER_PRO` authorizations.
- Enable the Security Audit Log (`SM19`/`SM20`, or `RSAU_CONFIG`/`RSAU_READ_LOG` in newer releases).
- Enable table logging for critical tables via profile parameter `rec/client` and table technical settings (`SE13`); review with `SCU3`.
- Use `SUIM` reports (users by critical authorization, `SAP_ALL` assignments) for periodic reviews.

**Example: detecting `SAP_ALL` assignment (SQL-style pseudocode against the assignment table)**

```sql
-- Illustrative only: table and field names differ by system and release.
SELECT bname, profile, from_dat, to_dat
FROM   ust04            -- user-to-profile assignments
WHERE  profile = 'SAP_ALL'
  AND  ( to_dat IS NULL OR to_dat >= CURRENT_DATE );
```

---

### Privileged User Management Program

**1. Inventory and classification**

- Enumerate all accounts with elevated capabilities across application, database, OS, network, and cloud layers.
- Classify by *privilege tier* (e.g., Tier 0: identity/security admins and root; Tier 1: application admins; Tier 2: functional power users).
- Distinguish human vs. non-human identities (service accounts, RFC users, integration users, API keys).

**2. Provisioning controls**

- Access requests via a ticketed workflow with business-owner and security approval.
- Automated SoD risk analysis at request time (preventive control).
- Mitigating controls documented and assigned when an SoD conflict is accepted.

**3. Credential management**

- No shared credentials for named-human privileged work.
- Vault non-human credentials; rotate on schedule and after each use for high-risk secrets.
- Enforce multi-factor authentication (MFA) for privileged logons; use SNC/SSO with strong authentication for SAP GUI and certificate-based or SAML-based flows where supported.
- Enforce strong password policy (length, history, lockout) via profile parameters such as `login/min_password_lng`, `login/fails_to_user_lock`, `login/password_expiration_time`.

**4. Monitoring and detection**

- Forward security audit logs, database audit logs, and OS logs to a SIEM.
- Alert on: firefighter checkout, `SAP_ALL` assignment, user master changes (`SU01` activity), critical table changes, debug-with-replace usage, new RFC destinations, after-hours privileged logons, repeated failed logons, and logons from unusual sources.

**5. Periodic review (recertification)**

- Quarterly or semiannual access reviews for privileged roles, with role owners attesting to each assignment.
- Review emergency access usage statistics: frequency by user, duration, and reasons, to identify roles that should be redesigned rather than repeatedly elevated.

**6. Deprovisioning**

- Automatic expiry on time-boxed access.
- Joiner-mover-leaver (JML) integration so that role changes and terminations trigger revocation.

---

### Example: MRP-Focused Emergency Scenario

**Scenario**: An MRP run fails during a month-end planning cycle. Planned orders are not generated, and a production shortage is imminent. The normal MRP controller role lacks authorization to correct a corrupted planning file entry or reset a blocked MRP lock.

**Process**

1. The MRP controller opens an incident (`INC-48213`) and requests firefighter access to `FF_MRP_01` with reason code `PRODUCTION_INCIDENT`, requested duration 2 hours.
2. The production planning process owner approves the request.
3. The controller checks out `FF_MRP_01`, diagnoses the lock, and executes corrective steps (for example, clearing a stuck planning-file lock and re-triggering the run for the affected plant).
4. The session is automatically closed at expiry; the firefighter ID is re-locked.
5. The controller's manager or a designated reviewer compares the log (transactions, table changes to planning file entries, and stock/requirements list changes) against the incident description and signs off.

**Example log review checklist**

```plaintext
[ ] Ticket reference valid and matches the incident
[ ] Session duration within approved window
[ ] Transactions executed are consistent with stated purpose
[ ] No changes to unrelated master data (materials, vendors, BOMs, pricing)
[ ] No user administration or role changes performed
[ ] No RFC/connectivity changes
[ ] No use of debugger with replace or direct table edit unless pre-approved
[ ] Changes made are reflected in an approved change record or retrospective ticket
```

---

### Detection Logic and Metrics

**Example correlation rule (pseudo-SIEM logic)**

```plaintext
RULE: Privileged logon without approved request
  WHEN  event.type = "LOGON"
  AND   user.id IN (firefighter_id_list)
  AND   NOT EXISTS (approved_request WHERE requester = event.actual_user
                    AND status = "APPROVED"
                    AND now BETWEEN valid_from AND valid_to)
  THEN  raise HIGH severity alert
        notify security_operations, notify firefighter_owner
```

**Key metrics**

| Metric | Purpose | Interpretation |
| --- | --- | --- |
| Emergency access requests per month | Trend of reliance on elevation | Rising counts suggest role design gaps |
| Mean duration of sessions | Efficiency and scope discipline | Persistently long sessions suggest scope creep |
| Percent of sessions reviewed within SLA | Control effectiveness | Target commonly near 100% (target set by policy) |
| Number of accounts with critical authorizations | Attack surface | Should trend down over time |
| Number of unresolved SoD conflicts | Residual risk | Track with documented mitigating controls |
| Dormant privileged accounts | Hygiene | Disable or delete per policy |

The probability that any given privileged session is reviewed can be framed as an audit sampling problem. If $N$ sessions occur and a reviewer samples $n$ of them, the probability that at least one anomalous session (out of $k$ anomalies) is included in the sample, sampling without replacement, is:

$$P = 1 - \frac{\binom{N-k}{n}}{\binom{N}{n}}$$

This is why full-population review is preferred for emergency access, where $N$ is small, rather than sample-based review.

---

### Compliance Mapping

| Framework | Relevant control themes (summary) |
| --- | --- |
| SOX (Section 404 / ITGC) | Logical access, change management, SoD, review of privileged activity |
| ISO/IEC 27001 (Annex A) | Access control, privileged access rights, logging and monitoring, secure authentication |
| SOC 1 / SOC 2 | Logical access, monitoring, change management criteria |
| PCI DSS | Restrict access by need to know, unique IDs, MFA for administrative access, log review |
| GDPR | Integrity and confidentiality, access limitation for personal data, breach detection |
| NIST SP 800-53 / 800-171 | AC (Access Control), AU (Audit), IA (Identification and Authentication) families |
| COBIT | DSS05 (manage security services) |

Control wording, applicability, and audit expectations vary by organization, jurisdiction, and auditor; confirm requirements with compliance and internal audit teams.

---

### Cloud ERP and Modern Considerations

- **SaaS ERP (S/4HANA Cloud, Oracle Fusion Cloud, Dynamics 365, NetSuite)**: the vendor manages infrastructure privileges; customer-side privileged management focuses on tenant administrators, integration users, and API credentials. Emergency access is often implemented via vendor-provided elevated roles plus identity-provider (IdP) conditional access.
- **Identity provider integration**: SSO via SAML/OIDC, with step-up MFA for privileged roles; use IdP groups mapped to ERP roles for automated provisioning (SCIM where supported).
- **Privileged Identity Management (PIM)**: cloud-native JIT elevation (for example, Microsoft Entra PIM-style eligible vs. active role assignments with approval and expiry).
- **API and integration credentials**: treat as privileged non-human identities; use short-lived tokens, secret vaulting, IP allow-listing, and scope minimization.
- **Zero Trust alignment**: continuous verification, device posture checks, and context-aware access for privileged sessions.

---

### Common Pitfalls

**Key Points**

- **Firefighter access as a permanent crutch**: users repeatedly checking out access because their normal role is inadequate. Remediation: redesign the role.
- **Rubber-stamp log reviews**: controllers approving reviews without reading them. Remediation: reviewer training, review evidence requirements, periodic quality checks by audit.
- **Shared privileged passwords**: destroys attribution. Remediation: vaulting and check-out with individual accountability.
- **Requester also acting as approver or reviewer**: violates SoD. Remediation: enforce distinct roles in workflow configuration.
- **Incomplete logging scope**: application logs are captured but database-level or OS-level actions are not. Remediation: layer database activity monitoring and OS auditing.
- **Unmanaged default accounts**: default credentials left unchanged or accounts left unlocked.
- **Overlong validity windows**: default 24-hour or multi-day access when 1 to 4 hours suffices.
- **No post-incident change record**: emergency changes not retroactively documented in change management, leaving gaps between production and source-controlled configuration.
- **Ignoring non-human identities**: service and RFC accounts often carry the broadest access with the weakest oversight.

---

### Implementation Roadmap

```plaintext
Phase 1 - Discover
  - Inventory privileged accounts across ERP, DB, OS, and cloud layers
  - Identify SAP_ALL / equivalent assignments and default accounts
  - Baseline current emergency access practices

Phase 2 - Contain
  - Remove permanent superuser access where possible
  - Lock and rotate default account credentials
  - Enable audit logging and centralize log collection

Phase 3 - Control
  - Implement request/approval workflow for emergency access
  - Deploy firefighter IDs or PAM vault check-out
  - Define reason codes, validity windows, and reviewer assignments

Phase 4 - Monitor
  - Integrate logs with SIEM and define correlation rules
  - Establish KPIs and reporting cadence

Phase 5 - Sustain
  - Periodic recertification of privileged roles
  - Continuous role rationalization to reduce emergency demand
  - Annual policy and control testing (internal audit)
```

---

### Conclusion

Emergency access and privileged user management balance operational continuity against control integrity. In ERP and MRP environments, where a small number of accounts can alter financial and supply-chain data at scale, the objective is not to eliminate emergency access but to make it rare, deliberate, time-bounded, attributable, and independently reviewed. Mature programs pair strong preventive design (least privilege, SoD analysis) with detective monitoring (session logs, SIEM alerts) and disciplined periodic review, then use usage data to continuously shrink the need for elevation.

**Next Steps**

- Segregation of Duties (SoD) analysis and rule-set design
- SAP GRC Access Control: Access Risk Analysis and Access Request Management
- Role design and role mining for ERP authorization concepts
- Privileged Access Management (PAM) platform integration with ERP
- Security Audit Log configuration and SIEM integration
- User access reviews and recertification campaigns
- Change management and emergency change control (ITGC)
- Database activity monitoring for ERP data stores
- Identity governance and administration (IGA) with joiner-mover-leaver automation
- Zero Trust architecture for ERP access

**Related Topics**

- Authorization concepts and authorization objects
- Audit trail and change document design
- Segregation of duties mitigating controls
- ITGC testing procedures for SOX
- Secure integration and RFC/API security
- Data privacy and GDPR in ERP