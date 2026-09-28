## Encryption, Network Security, and Identity Management


### Overview

ERP systems concentrate an organization's most sensitive operational data: general ledger balances, supplier pricing, bills of materials (BOMs), routings, customer records, payroll, and production schedules. In an MRP context, the confidentiality and integrity of planning parameters, demand forecasts, and BOM structures are competitive assets, and their tampering can silently distort planned orders, purchase requisitions, and inventory valuations.

Three control domains protect this landscape:

- **Encryption** protects data *at rest*, *in transit*, and increasingly *in use*, so that interception or theft of media, backups, or traffic does not reveal usable information.
- **Network security** limits who and what can reach ERP components at all, and constrains lateral movement if a perimeter is breached.
- **Identity management** (Identity and Access Management, IAM) establishes who a user or system is, what they may do, and how that is proven and governed over time.

**Key Points**

- The three domains are complementary: encryption assumes an attacker may reach the data, network security assumes an attacker may obtain a credential, and identity management assumes an attacker may reach the network.
- ERP landscapes are multi-tier (presentation, application, database, integration, and often cloud/SaaS extensions), and each tier and each hop between tiers needs an explicit protection decision.
- Controls must be mapped to compliance obligations (SOX ITGC, ISO/IEC 27001, SOC 1/2, PCI DSS, GDPR, NIST frameworks); exact obligations vary by jurisdiction, industry, and auditor interpretation.
- Security parameters, cipher support, and feature names differ by ERP product and release; verify against the vendor's current documentation before implementation.

---

### Reference Architecture

The diagram below shows a typical layered ERP deployment and the protection points discussed in this section.

```mermaid
flowchart LR
    U[Users and Devices] -->|TLS 1.2+ / MFA| WAF[Reverse Proxy / WAF / Web Dispatcher]
    IDP[Identity Provider<br/>SAML / OIDC / Kerberos] -.->|Assertions / Tokens| WAF
    WAF -->|TLS| APP[ERP Application Servers<br/>DMZ-internal segment]
    APP -->|TLS / native encryption| DB[(ERP Database<br/>TDE enabled)]
    APP -->|mTLS / Signed messages| INT[Integration Layer<br/>API Gateway / Middleware]
    INT -->|mTLS / OAuth2| EXT[Partners / Cloud Services / EDI]
    APP --> KMS[Key Management<br/>HSM / KMS]
    DB --> KMS
    BK[(Encrypted Backups)] --- DB
    APP --> LOG[SIEM / Log Pipeline]
    WAF --> LOG
    DB --> LOG
```

---

### Part 1: Encryption

#### 1.1 Encryption States and Where They Apply

| State | Scope in ERP | Typical Mechanisms |
| --- | --- | --- |
| Data in transit | Browser to web tier, GUI to application server, app to database, server to server, integrations, batch file transfers | TLS 1.2/1.3, SNC (SAP Secure Network Communications), IPsec, SSH/SFTP, mTLS, VPN |
| Data at rest | Database files, tablespaces, backups, exports, file shares, archives, logs | Transparent Data Encryption (TDE), volume/disk encryption, application-level field encryption, encrypted backups |
| Data in use | Sensitive fields during processing, analytics on protected data | Field-level encryption, tokenization, data masking, confidential computing (hardware enclaves) |

#### 1.2 Cryptographic Primitives (Foundations)

- **Symmetric encryption** (AES-128/256 in GCM or CTR-with-MAC modes) encrypts bulk data efficiently. The same key encrypts and decrypts.
- **Asymmetric encryption** (RSA, ECC) enables key exchange, digital signatures, and certificates without pre-shared secrets.
- **Hash functions** (SHA-256, SHA-384, SHA-512) provide integrity fingerprints; **HMAC** adds a secret key for message authentication.
- **Password hashing** uses deliberately slow, salted algorithms (bcrypt, scrypt, Argon2, PBKDF2) rather than plain hashes.
- **Envelope encryption** encrypts data with a Data Encryption Key (DEK), and encrypts the DEK with a Key Encryption Key (KEK) held in a KMS or HSM, enabling cheap key rotation.

Illustrative sizing of brute-force effort for a $k$-bit symmetric key:

$$\text{Expected trials} = 2^{k-1}$$

so a 256-bit key requires on the order of $2^{255}$ trials, which is why key length is rarely the weak point; key handling and implementation are.

Envelope encryption can be expressed as:

$$C = E_{DEK}(P), \qquad W = E_{KEK}(DEK)$$

where the ciphertext $C$ and wrapped key $W$ are stored together, and only the KEK holder can unwrap $DEK$.

#### 1.3 Encryption in Transit

**TLS configuration guidance (general practice)**

- Permit TLS 1.2 and 1.3; disable SSL 2/3 and TLS 1.0/1.1.
- Prefer AEAD cipher suites (AES-GCM, ChaCha20-Poly1305) with forward secrecy (ECDHE).
- Use certificates from a trusted internal or public CA; enforce hostname validation and certificate chain verification.
- Automate certificate renewal and inventory expiry dates to avoid outages.
- Enable HSTS on browser-facing endpoints.

**Example: TLS settings for a reverse proxy in front of an ERP web tier (nginx-style)**

```nginx
server {
    listen 443 ssl http2;
    server_name erp.example.com;

    ssl_certificate     /etc/pki/erp/erp.example.com.crt;
    ssl_certificate_key /etc/pki/erp/erp.example.com.key;

    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers   ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-RSA-CHACHA20-POLY1305;
    ssl_prefer_server_ciphers on;
    ssl_session_timeout 10m;
    ssl_session_tickets off;

    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;

    location / {
        proxy_pass https://erp-app-internal:44300;
        proxy_ssl_verify on;
        proxy_ssl_trusted_certificate /etc/pki/erp/internal-ca.crt;
    }
}
```

**ERP-specific in-transit protections**

- **SAP**: SNC secures SAP GUI and RFC traffic using Kerberos or X.509; the ICM/Web Dispatcher terminates HTTPS using profile parameters such as `icm/server_port_<xx>` with protocol `HTTPS`, and cipher control through `ssl/ciphersuites` and `ssl/client_ciphersuites` (parameter behavior varies by kernel release).
- **Oracle E-Business Suite / Fusion**: TLS at the web tier (Oracle HTTP Server), Oracle Net native encryption or TLS for database connections.
- **Microsoft Dynamics 365**: TLS enforced by the platform; customer responsibility centers on client endpoints, integrations, and Azure network paths.
- **Database links and replication**: encrypt with native network encryption or TLS; avoid clear-text listeners.

**Mutual TLS (mTLS)** is appropriate for system-to-system integrations (for example, ERP to a warehouse management system or supplier portal), where both sides present certificates so that each authenticates the other.

#### 1.4 Encryption at Rest

**Layers of at-rest protection**

1. **Storage/disk-level encryption** (LUKS, BitLocker, SAN/array encryption, cloud volume encryption): protects against physical media loss, but not against a logged-in administrator or application-level compromise.
2. **Database Transparent Data Encryption (TDE)**: encrypts tablespaces/data files and typically backups; transparent to the application. Protects against file theft, not against authorized SQL access.
3. **Application-level / field-level encryption**: encrypts specific columns (for example, bank account numbers, national IDs, salary) so that even DBAs cannot read plaintext; costs include search/indexing limitations and key-access design.
4. **Tokenization and masking**: replace sensitive values with surrogates for non-production or analytic use.

**Example: enabling TDE (illustrative SQL Server-style syntax)**

```sql
-- Illustrative only; syntax and prerequisites differ by database product and version.
CREATE MASTER KEY ENCRYPTION BY PASSWORD = '<strong-passphrase-from-vault>';

CREATE CERTIFICATE ErpTdeCert WITH SUBJECT = 'ERP TDE Certificate';

USE ErpProdDb;
CREATE DATABASE ENCRYPTION KEY
    WITH ALGORITHM = AES_256
    ENCRYPTION BY SERVER CERTIFICATE ErpTdeCert;

ALTER DATABASE ErpProdDb SET ENCRYPTION ON;

-- Back up the certificate and private key immediately and store them separately;
-- without them, encrypted backups cannot be restored.
```

**Non-production environments**: copying production into test or training systems frequently exposes real personal and financial data. Apply data masking, scrambling, or synthetic data generation during the refresh, and apply the same access and encryption controls when masking is not possible.

**Example: field-level encryption of a sensitive column using envelope encryption (Python-style pseudocode)**

```python
# Illustrative pseudocode; use a vetted crypto library and a managed KMS in production.
import os
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

def encrypt_field(plaintext: bytes, kms_client, key_id: str, context: dict) -> dict:
    dek = AESGCM.generate_key(bit_length=256)            # per-record or per-batch data key
    nonce = os.urandom(12)                               # unique per encryption operation
    aad = repr(sorted(context.items())).encode()         # bind ciphertext to context (e.g., table, row key)
    ciphertext = AESGCM(dek).encrypt(nonce, plaintext, aad)
    wrapped_dek = kms_client.encrypt(key_id, dek, context)   # KEK never leaves the KMS/HSM
    return {"ct": ciphertext, "nonce": nonce, "wrapped_dek": wrapped_dek, "ctx": context}

def decrypt_field(record: dict, kms_client, key_id: str) -> bytes:
    dek = kms_client.decrypt(key_id, record["wrapped_dek"], record["ctx"])
    aad = repr(sorted(record["ctx"].items())).encode()
    return AESGCM(dek).decrypt(record["nonce"], record["ct"], aad)
```

Reusing a nonce with the same key in AES-GCM is catastrophic to confidentiality and authenticity; nonce uniqueness must be guaranteed by design.

#### 1.5 Key Management

Key management is usually the decisive factor in whether encryption provides real protection.

| Practice | Description |
| --- | --- |
| Central KMS / HSM | Generate and store master keys in a hardware security module or managed key service; keys used through API, not exported |
| Separation of duties | Key custodians differ from DBAs and application administrators |
| Rotation | Rotate KEKs on a defined schedule and upon suspected compromise; DEK rewrap is cheap under envelope encryption |
| Key hierarchy | Root key protects intermediate keys, which protect data keys |
| Backup and escrow | Securely back up keys with dual control; test recovery |
| Lifecycle | Generation, activation, usage, suspension, expiry, destruction, all logged |
| Access policy | Restrict key usage by identity, purpose (encrypt vs. decrypt), and context |
| Cryptographic agility | Design so algorithms and key sizes can be upgraded without a rebuild |

**SAP-oriented note**: SAP provides secure storage (SSFS) for database and system credentials, and the Personal Security Environment (PSE) for certificates and private keys used by SNC and TLS. Protecting PSE files and SSFS keys with strict OS permissions and rotating their contents are standard hardening activities (verify against the current SAP Security Guide for your release).

#### 1.6 Encryption Pitfalls

- Encrypting data but storing the key in the same database, file share, or script repository.
- Leaving backups, exports, spool files, and reports unencrypted.
- Assuming TDE prevents a privileged DBA or application user from reading data; it does not.
- Expired or self-signed certificates that users are trained to click through.
- Hard-coded credentials and secrets in job definitions, RFC destinations, or integration scripts.
- Weak legacy protocols retained for old interfaces without compensating controls.
- No tested key recovery procedure, creating an availability risk that mirrors the confidentiality benefit.

---

### Part 2: Network Security

#### 2.1 Design Principles

- **Segmentation**: separate user, DMZ, application, database, integration, management, and backup networks.
- **Least-privilege connectivity**: default-deny, allow only required source, destination, and port combinations.
- **Defense in depth**: layered controls at edge, internal, host, and application levels.
- **Zero Trust alignment**: do not treat internal network location as proof of trust; authenticate and authorize each request with context (identity, device posture, sensitivity).
- **Minimize exposure**: publish only what is required to the internet, preferably through a reverse proxy or a zero-trust access broker.

#### 2.2 Zoning Model

| Zone | Contents | Typical Inbound Rules |
| --- | --- | --- |
| Internet / Partner edge | External users, suppliers, EDI partners | Only to DMZ on 443 (and specific partner protocols) |
| DMZ | Reverse proxy, WAF, web dispatcher, API gateway, SFTP gateway | From edge on 443; to app zone on specific ports |
| Application zone | ERP application servers, integration middleware | From DMZ and user zone on required service ports only |
| Database zone | ERP database servers | Only from application zone on database listener ports; admin access via bastion |
| Management zone | Bastion/jump hosts, PAM, monitoring, patch servers | From admin workstations with MFA |
| Backup / DR zone | Backup servers, replicas | Restricted, unidirectional where feasible |
| Non-production zone | Dev, QA, sandbox | Isolated from production; no direct data path except controlled refresh |

**Example: default-deny firewall policy sketch (nftables-style)**

```plaintext
# Illustrative rule intent, not a complete ruleset.
table inet erp_filter {
  chain forward {
    type filter hook forward priority 0; policy drop;

    ct state established,related accept

    # DMZ reverse proxy -> ERP app tier (HTTPS only)
    ip saddr 10.10.1.0/24 ip daddr 10.20.1.0/24 tcp dport 44300 accept

    # ERP app tier -> DB tier (database listener only)
    ip saddr 10.20.1.0/24 ip daddr 10.30.1.0/24 tcp dport 30015 accept

    # Bastion -> DB admin ports (MFA-gated jump host only)
    ip saddr 10.40.1.10 ip daddr 10.30.1.0/24 tcp dport { 22, 30015 } accept

    # Log and drop everything else
    log prefix "ERP-DROP " drop
  }
}
```

Port numbers vary by product, instance number, and configuration; the values above are placeholders.

#### 2.3 Perimeter and Application Protections

- **Web Application Firewall (WAF)**: mitigates injection, cross-site scripting, and malformed request attacks against ERP web interfaces (for example, Fiori/UI5-style front ends, self-service portals, supplier portals).
- **Reverse proxy / web dispatcher**: terminates TLS, filters URL paths (allow-list only required services), and hides internal topology.
- **API gateway**: enforces authentication, rate limiting, schema validation, and quotas for ERP APIs (OData, REST, SOAP).
- **DDoS protection**: rate limiting and upstream scrubbing for internet-facing portals.
- **Intrusion detection/prevention (IDS/IPS)** and **network detection and response (NDR)**: inspect traffic for known attack patterns and anomalies.
- **DNS security**: DNSSEC where applicable, DNS filtering, and protection against exfiltration via DNS tunneling.

#### 2.4 Remote Access and Administration

- Prefer identity-aware access proxies or ZTNA over broad network-level VPNs.
- If a VPN is used, require MFA, device posture checks, split-tunnel policy decisions, and per-application authorization.
- Route all privileged administration through a bastion host or PAM broker with session recording.
- Disable direct administrative protocols (SSH, RDP, database admin ports) from general user networks.

#### 2.5 Integration and Interface Security

ERP landscapes typically expose many interfaces: EDI, IDoc/BAPI/RFC-style calls, web services, file drops, database links, and cloud connectors.

- Maintain an **interface inventory** with owner, data classification, protocol, authentication method, and encryption status.
- Use **allow-listed destinations** and remove unused destinations and trusted-system relationships.
- Authenticate service-to-service calls with certificates or short-lived tokens rather than shared static passwords.
- Validate and sanitize all inbound payloads; apply schema validation and size limits.
- Secure file-based exchanges with SFTP or managed file transfer, with integrity checks (hashes, signatures) and encrypted payloads.
- Protect **trusted RFC / system trust** relationships: compromise of a lower-trust system can otherwise provide access to production.

#### 2.6 Monitoring and Detection

- Forward firewall, WAF, proxy, DNS, ERP audit, database audit, and OS logs to a SIEM.
- Alert on: new outbound connections from ERP servers to unusual destinations, database access from unexpected hosts, protocol downgrade attempts, certificate errors, mass data exports, and administrative logons outside change windows.
- Perform periodic vulnerability scans and penetration tests against ERP components, including authenticated scanning of the application layer.
- Apply vendor security patches on a defined cadence; for ERP vendors that publish periodic security notes or patch days, align patch windows accordingly.

#### 2.7 Network Security Pitfalls

- Flat networks where a compromised workstation can reach database listeners directly.
- ERP administration ports exposed to broad internal or internet ranges.
- Test and development systems connected to production with production credentials.
- Legacy interfaces using clear-text protocols "because they are internal."
- Firewall rules that accumulate over time without owner attestation or expiry.
- Missing egress filtering, enabling data exfiltration and command-and-control channels.

---

### Part 3: Identity Management

#### 3.1 IAM Building Blocks

| Function | Purpose |
| --- | --- |
| Identity lifecycle (Joiner-Mover-Leaver) | Create, change, and remove identities in step with HR events |
| Authentication | Prove identity (passwords, MFA, certificates, biometrics, passkeys, Kerberos) |
| Authorization | Decide what an authenticated identity may do (roles, attributes, policies) |
| Federation and SSO | Trust an identity provider so users authenticate once across systems |
| Provisioning | Automated creation of accounts and role assignments in target systems |
| Access governance | Requests, approvals, SoD analysis, certification campaigns |
| Privileged access management | Control, vault, and monitor high-risk accounts |
| Audit and reporting | Evidence for who had what access, when, and why |

#### 3.2 Authentication

**Multi-factor authentication (MFA)** should be required for administrators, remote access, access to sensitive financial or master-data functions, and ideally all users. Preferred factors, roughly from stronger to weaker: phishing-resistant authenticators (FIDO2/WebAuthn passkeys, smart cards) over app-based one-time codes, over SMS or voice codes.

**Common federation protocols**

| Protocol | Typical ERP Use | Notes |
| --- | --- | --- |
| SAML 2.0 | Browser SSO to web-based ERP front ends | Assertion signed by IdP; validate audience, issuer, timestamps |
| OpenID Connect (OIDC) | Modern web and mobile SSO | Built on OAuth 2.0; ID tokens (JWT) |
| OAuth 2.0 | API authorization (delegated access, client credentials) | Use short-lived access tokens and least-privilege scopes |
| Kerberos / SPNEGO | Intranet SSO in Windows domains | Often paired with SNC for thick clients |
| X.509 client certificates | Strong system-to-system and privileged auth | Requires PKI lifecycle management |
| SCIM | Automated user and group provisioning | Standardized REST schema for identity sync |
| LDAP / LDAPS | Directory lookups and legacy authentication | Prefer LDAPS/StartTLS; avoid anonymous binds |

```mermaid
sequenceDiagram
    participant U as User
    participant B as Browser
    participant SP as ERP Web (Service Provider)
    participant IDP as Identity Provider
    U->>B: Open ERP URL
    B->>SP: GET /erp
    SP-->>B: Redirect with SAML AuthnRequest
    B->>IDP: AuthnRequest
    IDP->>U: Prompt for credentials + MFA
    U-->>IDP: Credentials and second factor
    IDP-->>B: Signed SAML Assertion (POST)
    B->>SP: Assertion
    SP->>SP: Validate signature, audience, expiry, replay
    SP-->>B: Session established, roles mapped
```

**Password and session policy (where passwords remain)**

- Favor length over complexity; screen against known-breached password lists.
- Enforce lockout or throttling on repeated failures with alerting.
- Set idle timeout and absolute session lifetime appropriate to data sensitivity.
- Invalidate sessions on logoff, password change, and role change.

#### 3.3 Authorization Models

| Model | Description | ERP Fit |
| --- | --- | --- |
| RBAC (Role-Based) | Permissions grouped into roles assigned to users | Dominant model in ERP (for example, MRP Controller, Buyer, Warehouse Clerk) |
| ABAC (Attribute-Based) | Decisions based on user, resource, and context attributes | Useful for org-level restrictions (plant, company code, purchasing org) |
| PBAC / Policy-based | Centrally authored policies evaluated at request time | Cloud ERP and API gateways |
| Rule-based / Temporal | Time- or condition-limited access | Emergency access, contractor access |

**Role design principles**

- Build **task-based (single) roles** for narrow job functions, and combine them into **composite/business roles** aligned to positions.
- Restrict by **organizational values** (plant, storage location, company code, MRP area) rather than duplicating roles per unit.
- Design roles with **SoD in mind** so that conflicting duties do not land in one role.
- Maintain a role owner and documented purpose for every role.
- Regularly prune unused authorizations using usage data (for example, roles or transactions not exercised in a defined period).

**MRP-relevant SoD conflict examples**

| Duty A | Duty B | Risk |
| --- | --- | --- |
| Maintain BOM / routing | Approve engineering change | Unapproved product structure changes |
| Maintain MRP parameters (lot size, safety stock) | Release production orders | Manipulated planning outcomes feeding execution |
| Create purchase requisition from MRP | Approve purchase order | Fictitious or inflated procurement |
| Post inventory adjustments | Perform physical inventory count | Concealment of stock shrinkage |
| Maintain vendor master | Process vendor payments | Fictitious vendor fraud |

A simple quantitative framing for role-conflict exposure across $R$ roles, each with $p_i$ permissions, counts potential pairwise conflicts against a rule set $C$ of forbidden permission pairs:

$$\text{Conflicts}(u) = \left|\{(a,b) \in C : a \in P(u),\; b \in P(u)\}\right|$$

where $P(u)$ is the union of permissions across all roles assigned to user $u$. Access-risk analysis tools compute this against a maintained rule set.

#### 3.4 Identity Lifecycle (Joiner-Mover-Leaver)

```mermaid
flowchart TD
    HR[HR System of Record] -->|Hire event| J[Joiner: create identity + birthright access]
    HR -->|Transfer / promotion| M[Mover: recalculate roles, remove old access]
    HR -->|Termination| L[Leaver: disable immediately, revoke, archive]
    J --> IGA[Identity Governance Platform]
    M --> IGA
    L --> IGA
    IGA -->|SCIM / connectors| ERP[ERP Systems]
    IGA -->|SCIM / connectors| DIR[Directory / IdP]
    IGA --> AUD[Audit Evidence and Certification Campaigns]
```

**Key lifecycle controls**

- **Authoritative source**: HR drives identity creation and termination; avoid manual, unlinked account creation.
- **Mover control**: remove prior-role access when a user changes function, preventing accumulation of authorizations ("privilege creep").
- **Leaver control**: disable within a defined SLA (commonly same day, immediate for high-risk terminations); reassign owned artifacts, jobs, and workflows.
- **Contractor and third-party identities**: enforce sponsors, expiry dates, and periodic re-validation.
- **Dormant accounts**: automatically lock after a defined inactivity threshold and delete after a further retention period.

**Example: SCIM user provisioning payload (illustrative)**

```json
{
  "schemas": ["urn:ietf:params:scim:schemas:core:2.0:User"],
  "userName": "jdelacruz",
  "name": { "givenName": "Juan", "familyName": "Dela Cruz" },
  "emails": [{ "value": "jdelacruz@example.com", "primary": true }],
  "active": true,
  "groups": [
    { "display": "ERP_MRP_Controller_Plant1000" }
  ]
}
```

Group-to-role mapping on the ERP side then translates `ERP_MRP_Controller_Plant1000` into the corresponding role and organizational-value assignments.

#### 3.5 Access Governance

- **Access request workflow**: requester, manager, role owner, and security approvals, with automatic SoD risk simulation before approval.
- **Certification (recertification) campaigns**: periodic attestation by managers and role owners; higher frequency (for example, quarterly) for privileged or high-risk access, lower (for example, annual) for low-risk roles. Frequencies are policy-defined.
- **Mitigating controls**: when a conflict is accepted for business reasons, document a compensating control (for example, independent review of specific reports) with an accountable owner and expiry.
- **Access analytics**: usage-based recommendations to remove unused access.

#### 3.5.1 Privileged and Non-Human Identities

- Vault and rotate credentials for service, batch, RFC, and integration accounts; prohibit interactive logon for system-type accounts.
- Assign every non-human identity a named owner and documented purpose.
- Use short-lived tokens and workload identity where the platform supports it, replacing long-lived static secrets.
- For detailed emergency access and privileged-user lifecycle practices, see the dedicated privileged-access topic (referenced under Next Steps).

#### 3.6 ERP-Specific Identity Considerations

**SAP-oriented**

- **User types** (dialog, system, communication, service, reference) determine allowable logon behavior; misuse of dialog users for background work is a common finding.
- **Central User Administration (CUA)** or **SAP Identity Management / cloud identity services** can centralize user provisioning across systems.
- **Authorization objects and profiles** (for example, `S_TCODE`, `S_TABU_DIS`, `S_RFC`) govern function access; organizational levels are set through PFCG-maintained values.
- **SSO** via SNC, SAML 2.0, or X.509; SAP Fiori commonly uses SAML/OIDC through the Web Dispatcher and identity provider integration.
- Review periodically with standard user-information reports (for example, users by critical authorization or by last logon) and Security Audit Log evidence.

**Oracle / Dynamics / NetSuite**

- Federate through the enterprise IdP and map IdP groups or claims to ERP roles; restrict local (non-federated) admin accounts to a small, vaulted break-glass set.
- Use conditional access policies (device compliance, location, risk score) to gate access to sensitive functions.
- Restrict API access with scoped OAuth clients and IP allow-listing.

**Data privacy intersections**

- Identity data itself is personal data; apply minimization, retention limits, and access controls to IAM stores.
- Support data subject requests and purpose limitation through role design that separates access to HR, payroll, and customer personal data from general operational access.

#### 3.7 Identity Pitfalls

- Orphaned accounts of departed employees or contractors persisting in ERP after directory deactivation.
- Copy-user or copy-role practices that propagate excessive access.
- Shared or generic dialog accounts used by multiple individuals.
- `SAP_ALL`-style or equivalent superuser profiles assigned for convenience.
- SSO deployed for the front door while local password logon remains enabled as a bypass.
- Certification campaigns completed by rubber-stamping, with no evidence of actual review.
- Role explosion (hundreds of overlapping roles) that makes SoD analysis and reviews impractical.

---

### Cross-Cutting Control Mapping

| Control Objective | Encryption | Network Security | Identity Management |
| --- | --- | --- | --- |
| Confidentiality of financial and BOM data | TDE, TLS, field-level encryption | Segmentation, WAF, default-deny | Least privilege, MFA |
| Integrity of planning parameters and postings | Signed messages, hashes | Restricted admin paths, change-window firewall policies | SoD, change approval roles, privileged monitoring |
| Availability | Key backup and recovery | Redundant paths, DDoS protection | Break-glass access, resilient IdP |
| Accountability | Key-usage logs | Flow logs, proxy logs | Unique IDs, session attribution, audit trails |
| Regulatory evidence (SOX, ISO 27001, GDPR, PCI DSS) | Encryption inventory, key custody records | Network diagrams, rule attestations | Access reviews, JML records, SoD reports |

---

### Worked Example: Securing an MRP Planning Integration

**Scenario**: A demand-planning service in a separate cloud environment sends forecast data to the ERP to drive MRP, and reads back planned orders.

**Design decisions**

1. **Network**: the service reaches the ERP only through the API gateway in the DMZ; the ERP application tier accepts connections solely from the gateway's address range on the required port.
2. **Encryption in transit**: mTLS between the planning service and the gateway; TLS between the gateway and the ERP application tier with internal CA validation.
3. **Identity**: the planning service uses an OAuth 2.0 client-credentials grant with scopes limited to `forecast:write` and `plannedorders:read`; tokens have short lifetimes (for example, 10 to 15 minutes).
4. **Authorization inside ERP**: the token maps to a dedicated communication/service user whose role permits only forecast maintenance and planned-order display for the relevant plants, with no dialog logon.
5. **Payload protection**: message-level signing of forecast payloads so that tampering between systems is detectable.
6. **Secrets**: client secret or private key stored in the vault, rotated on schedule, never embedded in code or job definitions.
7. **Monitoring**: gateway logs, ERP audit entries for the service user, and an alert on forecast volume or value deviating sharply from historical patterns (an integrity control aimed at both attack and error).
8. **Data at rest**: forecast history tables covered by database TDE, and exports of forecast data to analytic stores masked or encrypted.

**Verification checklist**

```plaintext
[ ] Service user cannot log on interactively
[ ] Token scopes match documented least-privilege matrix
[ ] Gateway rejects requests without valid client certificate
[ ] Direct network path from the internet to the ERP application tier is blocked
[ ] Secrets rotation date recorded and tested
[ ] Alert fires in test when forecast payload exceeds deviation threshold
[ ] Interface entered in inventory with owner and data classification
```

---

### Implementation Roadmap

```plaintext
Phase 1 - Assess
  - Classify data (financial, personal, IP such as BOMs and routings)
  - Inventory interfaces, certificates, keys, service accounts, and admin paths
  - Map current state to compliance requirements

Phase 2 - Foundation
  - Establish PKI / certificate lifecycle and KMS/HSM
  - Segment networks and implement default-deny between zones
  - Integrate ERP with enterprise IdP; enforce MFA for privileged and remote access

Phase 3 - Protect
  - Enable TLS everywhere, TDE for databases and backups
  - Field-level protection for highest-sensitivity attributes
  - Automate JML provisioning and remove orphaned/generic accounts

Phase 4 - Govern and Monitor
  - Deploy access-risk analysis and certification campaigns
  - Centralize logs in SIEM with ERP-specific detections
  - Vault non-human credentials and instrument rotation

Phase 5 - Sustain
  - Scheduled patching, vulnerability scanning, and penetration testing
  - Annual control testing and tabletop exercises (key compromise, IdP outage, ransomware)
  - Track metrics and retire legacy protocols and interfaces
```

**Suggested metrics**

| Metric | Why It Matters |
| --- | --- |
| Percentage of ERP traffic using TLS 1.2+ | Encryption coverage in transit |
| Percentage of databases and backups encrypted | Encryption coverage at rest |
| Certificates expiring within 30 days | Availability and hygiene |
| Mean time to disable leavers | Identity lifecycle effectiveness |
| Users with critical authorizations or unresolved SoD conflicts | Residual access risk |
| Percentage of privileged accounts under vault control | PAM coverage |
| Certification campaign completion and revocation rate | Review quality (near-zero revocations may indicate rubber-stamping) |
| Number of firewall rules without an owner or expiry | Network policy drift |

---

### Conclusion

Encryption, network security, and identity management form a mutually reinforcing control set for ERP and MRP environments. Encryption limits the value of stolen or intercepted data, network segmentation limits reach and lateral movement, and identity management ensures that every action is attributable to an authenticated, authorized, and governed identity. Effective programs treat these as an engineered system: consistent cryptographic standards backed by disciplined key management, a zoned default-deny network with inventoried interfaces, and an automated identity lifecycle tied to access governance and monitoring. Because product features, cipher support, parameter names, and regulatory interpretations evolve, implementation details should be validated against current vendor documentation and organizational compliance guidance.

**Next Steps**

- Emergency Access and Privileged User Management (deep dive)
- Segregation of Duties rule design and mitigating controls
- Public Key Infrastructure (PKI) and certificate lifecycle automation
- Hardware Security Modules and cloud KMS integration patterns
- Zero Trust architecture for ERP access
- ERP database activity monitoring and audit configuration
- Secure API design and OAuth 2.0 scope modeling for ERP integrations
- Data masking and test-data management for ERP refreshes
- Secrets management for batch jobs and integration users
- Incident response and key-compromise playbooks for ERP

**Related Topics**

- Security Audit Log configuration and SIEM integration
- Authorization concept design and role mining
- Data classification and retention policies
- GDPR and data-subject-rights handling in ERP
- ITGC testing for SOX
- Cloud ERP shared-responsibility models
- Secure SDLC and transport/change security for ERP customizations