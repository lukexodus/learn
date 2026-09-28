## Security and Authorization Testing


### Overview

Security and authorization testing validates that an MRP/ERP system correctly enforces access controls, protects sensitive data, and resists both external attacks and internal misuse. Given that ERP systems centralize financial data, customer/vendor information, intellectual property (BOMs, routings), and payment processes, security testing is a critical, non-negotiable component of the overall test strategy rather than an optional add-on.

### Scope of Security and Authorization Testing

```mermaid
flowchart TB
    A[Security & Authorization<br/>Testing Scope] --> B[Authentication<br/>Validation]
    A --> C[Authorization &<br/>Role-Based Access Control]
    A --> D[Segregation of Duties<br/>Enforcement]
    A --> E[Data Protection &<br/>Encryption]
    A --> F[Integration/API<br/>Security]
    A --> G[Audit Trail &<br/>Logging Integrity]
    A --> H[Vulnerability &<br/>Penetration Testing]
```

### Authentication Testing

**Key Points**

- Validates that user identity verification mechanisms function correctly: password policy enforcement (complexity, expiration, history), multi-factor authentication (MFA) enforcement, and account lockout behavior after repeated failed attempts
- For SSO-integrated environments (per Integration Security: OAuth, SAML, and Certificates), authentication testing should confirm the SAML assertion validation, session timeout behavior, and proper handling of expired or revoked identity provider sessions
- **Session management testing**: confirming sessions expire appropriately after inactivity, session tokens are not predictable or reusable after logout, and concurrent session handling behaves per policy (e.g., whether multiple simultaneous logins for the same user are permitted or blocked)

### Authorization and Role-Based Access Control (RBAC) Testing

#### Purpose

Authorization testing validates that users can access only the functionality and data explicitly granted to their assigned role(s) — no more, no less. This is typically the most extensive component of ERP security testing given the granularity and complexity of role definitions in a typical implementation.

```mermaid
flowchart LR
    A[User Assigned Role] --> B[Role Grants Specific<br/>Permissions/Transactions]
    B --> C{Test: Can User Access<br/>Only Granted Functions?}
    C -->|Positive Test| D[Confirm Authorized<br/>Access Succeeds]
    C -->|Negative Test| E[Confirm Unauthorized<br/>Access is Blocked]
```

**Key Points**

- **Positive authorization testing**: confirming users with a given role *can* successfully perform the transactions and access the data their role is intended to grant
- **Negative authorization testing**: confirming users *cannot* access functionality or data outside their assigned role — this is often under-tested relative to positive testing, despite being equally (or more) important from a risk perspective
- **Role combination testing**: many users hold multiple roles simultaneously; testing should validate that combined role permissions behave as intended, since role combination logic can produce unintended access (either overly permissive or overly restrictive) that isn't apparent when testing each role in isolation
- **Field-level and record-level security**: beyond transaction-level access (can a user open this screen), many ERP systems support finer-grained restrictions (can this user view cost data on this screen, can this user access records for only their assigned plant/organization) — these more granular controls require explicit, deliberate test coverage since they are easy to overlook relative to coarser transaction-level access

#### Common Authorization Test Scenarios

| Scenario Type | Example |
| --- | --- |
| Direct access attempt | User attempts to open a transaction/screen not granted by their role |
| URL/API manipulation | User attempts to access a restricted API endpoint directly, bypassing UI-level restrictions |
| Data scope boundary | User attempts to view/edit records outside their assigned organizational scope (plant, cost center, region) |
| Privilege escalation | User attempts to perform an action requiring higher privilege than their assigned role (e.g., approve their own submitted request) |
| Field-level restriction | User attempts to view or edit a specific field (e.g., cost data) restricted from their role |

### Segregation of Duties (SoD) Testing

**Key Points**

- Segregation of Duties testing validates that no single user holds a **combination of roles/permissions that creates unacceptable fraud or error risk** — e.g., the ability to both create a vendor and approve payments to that vendor, or both create a purchase order and approve it
- SoD violations are typically defined through a **conflict matrix**: a predefined list of permission combinations considered incompatible, against which actual role assignments are tested
- Testing should validate both that the **SoD conflict detection mechanism** itself functions correctly (flagging genuine conflicts) and that **actual role assignments** in the system are free of unaddressed conflicts — these are related but distinct validation activities
- This is a particularly high-priority area given its direct relevance to financial controls, internal audit requirements, and (for public companies) regulatory compliance frameworks such as Sarbanes-Oxley (SOX)

```mermaid
flowchart TD
    A[Define SoD Conflict Matrix<br/>e.g., Create Vendor + Approve Payment] --> B[Run SoD Analysis<br/>Against Actual Role Assignments]
    B --> C{Conflicts<br/>Detected?}
    C -->|Yes| D[Flag for Remediation:<br/>Role Redesign or<br/>Compensating Control]
    C -->|No| E[Confirmed Clean]
    D --> F[Retest After<br/>Remediation]
```

### Data Protection and Encryption Testing

**Key Points**

- Validates that sensitive data (customer PII, payment information, employee data, proprietary product/BOM data) is appropriately encrypted **at rest** (database-level encryption) and **in transit** (TLS for all network communication, per Integration Security)
- **Data masking testing**: for non-production environments using copies of production data, testing should confirm masking/anonymization is correctly and completely applied — an incompletely masked field is a common and serious data protection gap
- Payment card data handling (if applicable) should be tested against PCI-DSS requirements specifically, confirming no raw card data is stored in ERP systems and tokenization (per Bank and Payment Integration) functions correctly

### Integration and API Security Testing

**Key Points**

- Validates that API endpoints correctly enforce authentication (OAuth token validation) and authorization (scope enforcement) as designed, rejecting requests with missing, expired, or insufficiently-scoped credentials
- **Injection testing**: validating that interfaces properly sanitize and validate input data, resisting injection attacks (SQL injection, XML external entity/XXE attacks for XML-based interfaces, command injection) that could otherwise compromise the underlying system
- **Rate limiting and abuse testing**: confirming API gateways correctly enforce rate limits, preventing both intentional abuse and unintentional overload from a misconfigured or malfunctioning integration
- **Certificate validation testing**: for mTLS-secured integrations, confirming the system correctly rejects connections presenting invalid, expired, or untrusted certificates rather than failing open

### Audit Trail and Logging Testing

**Key Points**

- Validates that security-relevant events (login attempts, authorization failures, sensitive data access, configuration changes) are correctly logged with sufficient detail (who, what, when) to support security investigations and compliance audits
- **Log integrity testing**: confirming audit logs cannot be modified or deleted by users, including those with elevated system privileges, without leaving evidence of tampering — critical for maintaining audit trail trustworthiness
- **Log completeness testing**: verifying that logging genuinely captures all intended event types, since gaps in logging coverage may not be apparent until an actual investigation reveals missing evidence

### Vulnerability and Penetration Testing

**Key Points**

- **Vulnerability scanning**: automated tools scan the system and infrastructure for known vulnerabilities (unpatched software, misconfigured services, weak cipher suites) — typically run on a recurring schedule as an ongoing operational practice, not just a pre-go-live activity
- **Penetration testing**: manual, expert-driven testing simulating real-world attack techniques, going beyond automated scanning to identify complex, context-specific vulnerabilities (business logic flaws, chained exploits) that automated tools typically cannot detect
- Given the specialized skill set required, penetration testing is frequently performed by dedicated security specialists or third-party firms rather than the general functional/QA testing team, and often follows a defined scope and rules-of-engagement agreement to avoid unintended production impact
- Findings should be risk-rated (using standard frameworks such as CVSS) and tracked through remediation with the same rigor as functional defects, prioritized by severity and exploitability

### Security Testing in the Overall Test Lifecycle

```mermaid
flowchart LR
    A[Unit/Configuration<br/>Testing] --> B[Role/Authorization<br/>Testing]
    B --> C[System Integration<br/>Testing - Includes API Security]
    C --> D[Dedicated Security/<br/>Penetration Testing Cycle]
    D --> E[UAT<br/>Includes SoD Validation]
    E --> F[Ongoing: Recurring<br/>Vulnerability Scanning]
```

**Key Points**

- Authorization/RBAC testing is typically integrated throughout functional test phases (each functional test scenario executed under the appropriate role, not just an administrative "superuser" account that would mask authorization gaps)
- Dedicated penetration testing is often scheduled as a **discrete cycle** closer to go-live, once the system configuration is largely stable, since earlier penetration testing against a still-changing configuration produces findings that may already be obsolete by go-live
- Security testing does not conclude at go-live: **recurring vulnerability scanning and periodic penetration testing** should continue throughout the system's operational life, particularly following major patches or upgrades that could introduce new vulnerabilities

### Common Pitfalls

- **Testing functional scenarios only with administrative/superuser accounts**: this approach validates functional correctness but completely fails to validate authorization enforcement, since a superuser account bypasses the very restrictions that need testing
- **Insufficient negative authorization testing**: focusing testing effort on confirming authorized access works while under-testing that unauthorized access is correctly blocked leaves a significant class of security defects undetected
- **Treating SoD testing as a one-time exercise**: role assignments and business processes evolve over time; SoD conflict analysis should be re-run periodically and after significant role or process changes, not only during initial implementation
- **Incomplete data masking in non-production environments**: partially masked sensitive data in test/UAT environments creates a data protection gap that is often overlooked since it doesn't manifest as an obvious functional defect
- **Deferring security testing entirely to a late, isolated phase**: while dedicated penetration testing is appropriately scheduled later, authorization and access control validation should be integrated throughout functional testing from early phases, not treated as an entirely separate, siloed activity
- **No ongoing post-go-live security testing cadence**: treating security testing as concluded at go-live, rather than an ongoing discipline with recurring scanning and periodic reassessment, leaves the system increasingly exposed as new vulnerabilities are discovered over time

**Related Topics**

- Integration Security: OAuth, SAML, and Certificates
- Segregation of Duties (SoD) Conflict Matrix Design
- Role-Based Access Control (RBAC) Design Principles
- Bank and Payment Integration Security Requirements
- Audit Logging and SIEM Integration
- Vulnerability Management and Patch Cadence
- Data Masking and Anonymization Techniques for Test Environments