## Identity and Access Management


### Overview and Purpose

**Identity and Access Management (IAM)** is the set of policies, processes, and technologies that ensure the right identities (people, services, devices, and software agents) have the right access to the right resources, at the right time, for the right reasons, and that this access is provable and revocable. IAM is the enforcement foundation for confidentiality and integrity controls, and it is the control plane through which most cloud, SaaS, and remote-work access flows.

IAM covers several related disciplines:

| Discipline | Scope |
| --- | --- |
| Directory and identity stores | Authoritative records of identities and attributes (HR system, directories, identity providers) |
| Authentication (AuthN) | Establishing confidence that an identity claim is genuine |
| Authorization (AuthZ) | Deciding what an authenticated identity may do |
| Access Management (AM) | Single sign-on, federation, session and policy enforcement |
| Identity Governance and Administration (IGA) | Lifecycle, access requests, certification, segregation of duties |
| Privileged Access Management (PAM) | Control of high-risk administrative and secret-bearing access |
| Customer IAM (CIAM) | Identity for external consumers and partners at scale, with consent and privacy |
| Machine and workload identity | Identities for services, APIs, containers, devices, and automation |
| Identity threat detection and response (ITDR) | Detecting and responding to identity-based attacks |

**Key Points**

- Identity has become the primary security perimeter. Most breaches involve compromised credentials or excessive access.
- Strong IAM combines assurance (who is it), governance (should they have it), and enforcement (is access decided correctly at each request).
- Phishing-resistant authentication, least privilege, and timely deprovisioning provide the largest risk reduction.
- Non-human identities (service accounts, tokens, keys, certificates) require the same rigor as human accounts.
- Standards matter: NIST SP 800-63, OAuth 2.0 and OpenID Connect, SAML, SCIM, and FIDO2/WebAuthn underpin interoperable implementations.

### Foundational Concepts

| Concept | Definition |
| --- | --- |
| Identity | A set of attributes that represent an entity in a given context |
| Credential / authenticator | Something an entity possesses or knows used to prove identity (password, key, token, certificate) |
| Identification | Claiming an identity |
| Authentication | Verifying the claim |
| Authorization | Granting permissions based on identity, attributes, and policy |
| Accountability | Attributing actions to identities through logging |
| Entitlement | A permission or privilege assigned to an identity |
| Least privilege | Grant only the access required for a task, for the time required |
| Segregation of duties (SoD) | Prevent one identity from holding conflicting permissions (for example, create and approve payments) |
| Need to know | Access restricted to what is necessary for a role or task |
| Identity proofing | Verifying a real-world identity before issuing a credential |
| Federation | Trust between organizations or domains allowing identity assertions to be reused |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="IAM reference architecture">
<title>IAM Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="320" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">IAM Reference Architecture (svg_diagram)</text>
<rect x="30" y="50" width="150" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">Authoritative Sources</text>
<text x="105" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">HR, contractor system,</text>
<text x="105" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">partner registry</text>
<rect x="210" y="50" width="150" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="285" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">IGA</text>
<text x="285" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Joiner-mover-leaver,</text>
<text x="285" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">requests, certification, SoD</text>
<rect x="390" y="50" width="150" height="80" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="465" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#713f12">Identity Provider / AM</text>
<text x="465" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">SSO, MFA, passkeys,</text>
<text x="465" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">conditional access</text>
<rect x="570" y="50" width="160" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="650" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7f1d1d">Applications and Data</text>
<text x="650" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">SaaS, cloud, APIs,</text>
<text x="650" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">on-premises systems</text>
<line x1="180" y1="90" x2="208" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="90" x2="388" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="540" y1="90" x2="568" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="210" y="160" width="520" height="46" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="470" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#581c87">Privileged Access Management</text>
<text x="470" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#581c87">Vaulting, just-in-time elevation, session recording, secrets management</text>
<rect x="30" y="226" width="700" height="46" rx="8" fill="#e5e7eb" stroke="#4b5563" />
<text x="380" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Telemetry, Audit, and Identity Threat Detection and Response</text>
<text x="380" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Authentication logs, entitlement changes, risk signals, automated response</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Provisioning flows left to right (SCIM, connectors); authentication and authorization decisions at the identity provider and enforcement points</text>
</svg>

### Identity Lifecycle (Joiner, Mover, Leaver)

| Stage | Trigger | IAM actions | Common failure |
| --- | --- | --- | --- |
| Joiner | Hire, contract start, partner onboarding | Identity proofing, account creation from authoritative source, birthright access by role, credential issuance, MFA enrollment | Manual account creation, shared accounts |
| Mover | Role or department change | Add new role access, remove prior access, re-certify exceptions | Privilege creep: access accumulates across roles |
| Leaver | Termination, contract end | Immediate disable, session and token revocation, credential and key rotation, ownership transfer, deprovision downstream | Orphaned accounts and long-lived tokens |
| Dormant | Inactivity | Detect, disable, and review | Forgotten service and guest accounts |

Automated provisioning from an authoritative source using **SCIM 2.0** (RFC 7643 and 7644) or native connectors reduces delay and error. Leaver revocation should be measured in minutes for privileged access and hours at most for others.

### Authentication

#### Factors and Methods

| Factor type | Examples | Notes |
| --- | --- | --- |
| Knowledge | Passwords, PINs | Susceptible to phishing, reuse, and credential stuffing |
| Possession | Hardware key, smartphone, smart card, OTP generator | Strength varies widely by implementation |
| Inherence | Fingerprint, face, voice | Used locally to unlock a device-held key; biometric templates need protection and accessible alternatives |
| Context | Location, device posture, behavior | Signal for risk-based decisions, not a standalone factor |

**MFA strength ranking (generally from weakest to strongest):** SMS or voice codes, email codes, time-based one-time passwords, push approval (vulnerable to fatigue unless number matching is used), then **phishing-resistant** methods: FIDO2/WebAuthn passkeys and PKI-based smart cards.

#### Passkeys and FIDO2/WebAuthn

Passkeys use public-key cryptography. The authenticator holds a private key and the relying party stores the public key. Each credential is scoped to the relying party's origin, so a credential cannot be replayed on a look-alike phishing site, which makes it phishing-resistant. **Device-bound** passkeys live on a specific authenticator (for example, a security key), while **synced** passkeys are backed up across a user's devices through a platform or password manager, trading some assurance for recoverability and usability.

#### NIST SP 800-63

NIST SP 800-63 Revision 4 was finalized in July 2025 and supersedes Revision 3. It covers identity proofing (63A), authentication and authenticator management (63B), and federation (63C). Its main changes include integrating syncable authenticators such as synced passkeys, adding subscriber-controlled wallets to the federation model, expanding fraud requirements for identity proofing, and adding controls against injection attacks and forged media such as deepfakes. NIST also emphasizes alternatives to face biometrics so that identity verification does not exclude people.

| Assurance dimension | Levels | Meaning |
| --- | --- | --- |
| Identity Assurance Level (IAL) | IAL1 to IAL3 | Confidence in proofing a real-world identity |
| Authenticator Assurance Level (AAL) | AAL1 to AAL3 | Strength of authentication (AAL3 requires hardware-based, phishing-resistant authentication) |
| Federation Assurance Level (FAL) | FAL1 to FAL3 | Strength of the federated assertion |

Password guidance in SP 800-63B favors length and screening over complexity rules: verifiers should reject known-compromised passwords, support long passphrases, avoid arbitrary composition rules and forced periodic rotation, never store passwords in plaintext, and use salted, slow hashing. Rely on the current text of the publication for exact length thresholds.

#### Password Entropy and Attack Cost

For a password chosen uniformly at random from an alphabet of size $N$ with length $L$:

$$H = L \log_2 N$$

An attacker guessing at rate $g$ guesses per second needs on average:

$$t_{avg} = \frac{2^{H-1}}{g}$$

**Example:** an 8-character random password over 94 printable characters has $H = 8\log_2 94 \approx 52.4$ bits. Against a leaked fast-hash database attacked at $g = 10^{10}$ guesses per second, $t_{avg} \approx 2.97\times10^{5}$ seconds, about 3.4 days. A 15-character random lowercase password has $H = 15\log_2 26 \approx 70.5$ bits and $t_{avg}\approx 2.6\times10^{3}$ years at the same rate. Human-chosen passwords have far less entropy than random ones, and a slow, memory-hard hash lowers $g$ substantially. Neither raises protection against phishing or credential reuse, which is why phishing-resistant authentication matters more than password strength alone.

### Federation and Protocols

| Protocol | Purpose | Notes |
| --- | --- | --- |
| SAML 2.0 | Browser-based SSO with XML assertions | Common for enterprise SaaS |
| OAuth 2.0 (RFC 6749) | Delegated authorization with access tokens | Not an authentication protocol by itself |
| OpenID Connect | Authentication layer on OAuth 2.0 using ID tokens (JWT) | Standard for modern web and mobile SSO |
| SCIM 2.0 | Provisioning and deprovisioning across systems | Automates lifecycle |
| LDAP / Kerberos | Directory access and ticket-based network authentication | Prevalent in on-premises environments |
| RADIUS / TACACS+ | Network device authentication and authorization | Used for VPN, Wi-Fi, device administration |
| FIDO2 / WebAuthn | Phishing-resistant authentication | Public-key based |
| mTLS / SPIFFE | Workload-to-workload identity | Short-lived X.509 or JWT identities |
| OpenID Shared Signals / CAEP | Sharing security events to revoke sessions in near real time | Enables continuous access evaluation |

```mermaid
sequenceDiagram
    participant U as User browser
    participant C as Client application
    participant A as Authorization server (IdP)
    participant R as Resource API
    U->>C: Open application
    C->>C: Create code_verifier, code_challenge, state, nonce
    C->>U: Redirect to authorize endpoint with code_challenge, state, nonce
    U->>A: Authenticate with passkey or MFA
    A->>U: Redirect back with authorization code and state
    U->>C: Deliver code and state
    C->>A: Token request with code and code_verifier
    A->>C: ID token, access token, refresh token
    C->>R: API call with access token
    R->>C: Protected response
```

**OAuth and OIDC hardening**

- Use the authorization code flow with PKCE (RFC 7636) for all clients. Avoid the implicit flow.
- Require exact-match redirect URIs, and validate `state`, `nonce`, issuer, audience, signature, and expiry.
- Issue short-lived access tokens with narrow scopes and audiences, and rotate refresh tokens.
- Bind tokens to the client where feasible (mutual TLS or DPoP, RFC 9449) to limit replay after theft.
- Treat consent screens and app registrations as governed assets to counter consent-phishing.

### Authorization Models

| Model | Basis | Strengths | Weaknesses |
| --- | --- | --- | --- |
| DAC | Resource owner grants access | Flexible | Weak central control |
| MAC | System-enforced labels and clearances | Strong for classified data | Rigid |
| RBAC | Permissions assigned to roles, roles to users | Understandable, auditable, supports SoD | Role explosion, coarse context |
| ABAC | Policy over subject, resource, action, environment attributes (NIST SP 800-162) | Fine-grained, dynamic | Policy complexity, attribute quality |
| ReBAC | Relationships in a graph (for example, owner, member, viewer of a folder) | Natural for collaboration and sharing | Needs graph storage and consistency |
| PBAC / policy as code | Central declarative policies evaluated by an engine | Versionable, testable | Requires engineering discipline |

#### Role Explosion

If roles are defined for every combination of $k$ independent dimensions with $n_i$ values each:

$$R_{RBAC} = \prod_{i=1}^{k} n_i$$

For 12 departments, 8 locations, and 5 data sensitivity tiers, $R_{RBAC} = 12\times8\times5 = 480$ roles, whereas an ABAC approach can express the same constraints with a few rules over attributes. Hybrid designs use a modest set of coarse roles for stable job functions and attributes or relationships for context.

#### Policy as Code Example

```rego
package authz

default allow := false

allow if {
    input.user.department == "finance"
    input.action == "read"
    input.resource.classification != "restricted"
    input.device.managed
    input.auth.method == "phishing_resistant_mfa"
}
```

#### Cloud IAM Example

Cloud platforms evaluate requests with default deny, and an explicit deny overrides any allow.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ReadReportsWithMFA",
      "Effect": "Allow",
      "Action": ["s3:GetObject"],
      "Resource": "arn:aws:s3:::example-reports/*",
      "Condition": { "Bool": { "aws:MultiFactorAuthPresent": "true" } }
    }
  ]
}
```

### Identity Governance and Administration

- **Access requests and approvals** with business justification, owner approval, and automated risk checks.
- **Role engineering** (top-down from job functions and bottom-up role mining), reviewed for SoD conflicts.
- **Access certification campaigns**: managers and resource owners periodically confirm access. High-risk entitlements are reviewed more often than low-risk ones.
- **Segregation of duties** rules, preventive at request time and detective in reviews.
- **Orphan and dormant account detection** by reconciling accounts against authoritative sources.
- **Evidence and audit trails** supporting regulatory and financial control requirements.

Certification quality can be monitored with a revocation rate:

$$\rho = \frac{N_{revoked}}{N_{reviewed}}$$

A persistently near-zero $\rho$ across large campaigns suggests rubber-stamping or excessive access that reviewers cannot evaluate, and should prompt redesign (smaller scopes, risk-ranked items, usage data shown to reviewers) [Inference: a low rate is a prompt for investigation, not proof of poor review].

### Privileged Access Management

Privileged accounts (domain and cloud administrators, root, database administrators, break-glass accounts) and secrets (keys, tokens, certificates) enable the most damaging compromises.

| Control | Description |
| --- | --- |
| Vaulting and rotation | Store privileged credentials centrally, rotate after use or on schedule |
| Just-in-time elevation | Time-bound, approved privilege rather than standing admin rights |
| Zero standing privilege | Default of no privilege, with elevation on demand |
| Session brokering and recording | Mediated sessions, monitoring, and audit |
| Tiered administration | Separate accounts and workstations for different trust tiers to limit credential exposure |
| Privileged workstations | Hardened devices for administrative tasks |
| Break-glass | Tightly controlled emergency accounts with alarms and post-use review |
| Secrets management | Central storage, short-lived dynamic secrets, no secrets in code or images |

### Machine and Workload Identity

Service accounts, API keys, certificates, CI/CD credentials, containers, and AI agents are identities that act without a human present. They are often over-privileged, long-lived, and unowned. Recommended practices:

- Maintain an inventory with a named owner for every non-human identity.
- Prefer **short-lived, automatically issued credentials** (cloud workload identity federation, SPIFFE/SPIRE, token exchange) over static keys.
- Scope permissions tightly and monitor usage for anomalies.
- Rotate and expire secrets, and detect secrets in source code and logs.
- Apply the same lifecycle (create, review, retire) as for human accounts.

### Customer Identity (CIAM)

CIAM balances security, conversion, and privacy at consumer scale: low-friction registration, social and passkey login, progressive profiling, consent and preference management, account recovery, and bot and fraud defenses. Account recovery and help-desk processes are frequent weak links because attackers use them to bypass strong authentication. Privacy law (for example, GDPR) requires lawful basis, data minimization, and rights handling for the identity data collected.

### Digital Identity Wallets and Verifiable Credentials

Wallet-based models let individuals hold cryptographically verifiable credentials issued by authorities and present only the needed attributes ("verify once, reuse often"). Relevant specifications include W3C Verifiable Credentials and Decentralized Identifiers, ISO/IEC 18013-5 mobile documents, and OpenID for Verifiable Credentials. NIST SP 800-63-4 now includes subscriber-controlled wallets in its federation model. Under the EU's revised eIDAS framework, every Member State must make at least one EU Digital Identity Wallet available by the end of 2026, and readiness varies, with Germany stating that its state wallet will launch on 2 January 2027. Acceptance duties for certain relying parties follow later, with wallet acceptance obligations commonly stated as end of 2027. Organizations that authenticate EU residents or verify identities should plan for wallet acceptance.

### Threats and Defensive Controls

| Threat | How it manifests | Defensive controls |
| --- | --- | --- |
| Credential stuffing and password spraying | Automated login attempts using leaked or common passwords | Breached-password screening, rate limiting, bot defense, MFA, passkeys |
| Phishing and adversary-in-the-middle | Fake sites relay credentials and session cookies | Phishing-resistant MFA, origin binding, user reporting, conditional access |
| MFA fatigue and social engineering | Repeated prompts or help-desk impersonation | Number matching, rate limits, strong help-desk verification procedures |
| SIM swap | Hijacking phone numbers to intercept codes | Avoid SMS as a factor, carrier protections, stronger authenticators |
| Token and session theft | Stolen cookies or tokens replayed | Short lifetimes, token binding, device-bound sessions, continuous evaluation |
| Directory and ticket attacks | Abuse of Kerberos or directory weaknesses | Tiered administration, strong service account passwords or managed identities, monitoring |
| OAuth consent phishing | Malicious apps granted excessive scopes | Admin consent controls, app governance, least-privilege scopes |
| Privilege escalation and misconfiguration | Excess permissions, permissive cloud policies | Least privilege, policy analysis tools, IaC review, permission boundaries |
| Orphaned and shared accounts | Unmonitored access paths | Lifecycle automation, reconciliation, individual accountability |
| Secret leakage | Keys in code repositories or logs | Secret scanning, vaulting, short-lived credentials |

### Standards, Frameworks, and Regulation

| Source | Relevance |
| --- | --- |
| NIST SP 800-63-4 | Identity proofing, authentication, federation assurance |
| NIST SP 800-53 (AC and IA families) | Access control and identification and authentication controls |
| NIST SP 800-162 | ABAC guide |
| NIST CSF 2.0 (PR.AA) | Identity management, authentication, and access control outcomes |
| ISO/IEC 27001 Annex A | Controls for access control, identity management, authentication information, access rights, privileged access rights, and secure authentication |
| PCI DSS | Requirements for restricting access and strong authentication for cardholder environments |
| SOX IT general controls | Access provisioning, review, and SoD for financial systems |
| GDPR | Data minimization and security of identity data |
| NIS2 and DORA | Access control and MFA expectations within risk management measures |
| eIDAS 2.0 | EU legal framework for digital identity wallets and trust services |

### Metrics

| Metric | Definition | Target direction |
| --- | --- | --- |
| Phishing-resistant MFA coverage | % users (and % admins) enrolled and enforced | Toward 100% |
| Standing privileged accounts | Count of permanently privileged identities | Decrease |
| Time to deprovision | Hours from termination to full revocation | Minutes to hours |
| Orphaned or dormant accounts | Count and age | Decrease |
| Access review completion and revocation rate $\rho$ | Completion % and revoked share | High completion, meaningful $\rho$ |
| SoD violations | Open conflicts | Decrease |
| Non-human identities with owner | % owned and reviewed | Toward 100% |
| Secret age | Median and maximum credential age | Decrease |
| Identity incident detection and containment time | Mean time to detect and revoke | Decrease |
| Help-desk authentication resets | Volume and per-user rate | Decrease with passwordless |

### Implementation Roadmap

| Phase | Priorities |
| --- | --- |
| 1. Foundation | Authoritative identity source, single identity provider with SSO, inventory of accounts including non-human, MFA for all and for admins first, logging |
| 2. Strengthen | Phishing-resistant MFA for privileged and high-risk users, JML automation via SCIM, remove shared and dormant accounts, breached-password screening |
| 3. Govern | Access certification, SoD rules, role model, PAM with just-in-time elevation, secrets management |
| 4. Adapt | Conditional and risk-based access, continuous evaluation, workload identity federation, ITDR, passkeys at scale |
| 5. Optimize | Policy as code, ReBAC or ABAC for fine-grained authorization, wallet and verifiable-credential acceptance, continuous metrics |

### Digital Maturity and Sustainability Linkages

- **Zero trust alignment**: the identity pillar of zero trust (a model that verifies every access request against identity, device, and context instead of trusting network location) depends on the capabilities above, particularly phishing-resistant authentication, least privilege, and continuous evaluation.
- **Resource efficiency**: timely deprovisioning supports license and cloud resource reclamation, and linking resources to owner identities helps retire unused workloads that consume energy and cost [Inference: the size of the benefit depends on how well resources are tagged and owned].
- **Inclusion and accessibility**: identity proofing and authentication should offer alternatives (for example, non-biometric options) so that essential services remain available to everyone.
- **Privacy and data minimization**: wallet-based, selective-disclosure credentials reduce repeated collection and duplication of identity documents.
- **Operational efficiency**: passwordless authentication and automation reduce reset volume and manual provisioning effort.
- **Hardware lifecycle**: if hardware security keys are issued, plan for replacement, recycling, and recovery without defeating assurance [Inference: balance device-bound assurance against e-waste through durable devices and reuse programs].
- **Resilience**: identity services are critical infrastructure. Redundancy, tested break-glass access, and recovery plans for the identity provider are part of operational resilience.

### Common Pitfalls

- Treating MFA as binary and accepting SMS or push approval everywhere, leaving phishing and fatigue attacks viable.
- Ignoring non-human identities, which often hold broad, long-lived access.
- Access reviews that are compliance theater: too large, no context, no revocation.
- Standing administrator privileges and shared admin accounts.
- Weak account recovery and help-desk procedures that bypass strong authentication.
- Role explosion or ad hoc exceptions that make entitlements unmanageable.
- Token lifetimes too long and no session revocation on leaver events.
- Single points of failure in the identity provider without tested fallback.
- Fragmented identity silos (many directories, local accounts) that prevent consistent policy.
- Collecting identity data without minimization or lawful basis, increasing privacy risk.

**Conclusion**

Identity and Access Management determines who and what can reach systems and data, and under what conditions. Effective programs combine assured identities (proofing and phishing-resistant authentication), governed access (lifecycle automation, least privilege, certification, SoD), disciplined privileged and workload identity management, and runtime enforcement informed by context and telemetry. Standards such as NIST SP 800-63-4, OAuth 2.0 and OpenID Connect, SCIM, and FIDO2/WebAuthn enable interoperable designs, while emerging wallet-based identity and continuous access evaluation extend the model. Regulatory timelines and product capabilities change, so verify current requirements and specification versions when designing and auditing implementations.

**Related Topics**

- Privileged Access Management and Secrets Management
- Identity Governance and Administration Design
- Passkeys, FIDO2, and Passwordless Rollout
- OAuth 2.0, OpenID Connect, and Token Security
- SAML Federation and Single Sign-On
- Workload Identity and SPIFFE
- Customer Identity and Access Management and Consent
- Identity Proofing and Fraud Prevention
- Identity Threat Detection and Response
- Digital Identity Wallets and Verifiable Credentials (eIDAS 2.0)
- Attribute-Based and Relationship-Based Access Control
- Cloud IAM Policy Design and Least Privilege Analysis