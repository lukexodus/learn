## Multi-Factor Authentication in Legacy Environments


Multi-Factor Authentication (MFA) requires a user to present two or more independent categories of evidence before access is granted: something they know (a password or PIN), something they have (a hardware token, smart card, or phone), and something they are (a biometric). In enterprise IT, MFA is typically applied natively by the identity provider and the application. Legacy Operational Technology (OT) environments make this difficult: controllers and HMIs may run unsupported operating systems, speak protocols with no concept of user authentication, accept only a single shared password, or sit on networks with no route to a cloud identity provider. This topic covers how to deliver MFA's assurance in those constraints, primarily by moving the second factor to a broker in front of the legacy asset, and by combining it with compensating controls where the asset itself cannot participate.

The core design insight is that MFA is a property of the **access path**, not necessarily of the **target device**. If the only route to an unauthenticated PLC passes through a gateway or jump host that enforces MFA, then reaching that PLC requires MFA in practice, even though the PLC knows nothing about it. This is sometimes described as "MFA by proxy" or "MFA at the choke point."

Relevant references include ISA/IEC 62443-3-3 and 62443-4-2 (FR 1, Identification and Authentication Control, including requirements for multifactor authentication on untrusted-network access and for human users), NIST SP 800-63B (authenticator assurance levels), NIST SP 800-82 Rev. 3, NIST SP 800-53 (IA-2), and NERC CIP-005 (multi-factor authentication for interactive remote access). Specific requirement identifiers and applicability differ by edition and jurisdiction; confirm against current publications.

### Why Legacy OT Resists Conventional MFA

| Legacy Constraint | Effect on MFA |
| --- | --- |
| Protocols without authentication (Modbus/TCP, many fieldbus and serial protocols, unsecured legacy CIP/S7 configurations) | No place in the protocol to carry a second factor; identity is implied by network position |
| Single shared device password or no password | Cannot distinguish users or bind an MFA event to an individual |
| Unsupported or outdated operating systems (for example, older Windows releases) | Modern authenticator agents, credential providers, and browsers may not run |
| Air-gapped or isolated networks | No connectivity to cloud identity providers, push notification services, or SMS gateways |
| Real-time and availability requirements | Interactive prompts must not delay emergency response; lockouts can cause operational harm |
| Shared operator consoles and shift changes | Fast handover conflicts with per-user login friction |
| Gloves, PPE, hazardous or clean areas | Touchscreens, phones, and some token types are impractical or prohibited |
| Intrinsically safe (ATEX/IECEx) zones | Personal phones and many electronic devices may be forbidden |
| Vendor-managed and certified software | Modifying the login stack may void support or certification |
| Long asset lifecycles | Authentication libraries and cryptography cannot be updated on demand |
| Embedded controllers with limited compute | No capacity for TLS client authentication, certificate handling, or heavy crypto |
| Compliance and safety validation overhead | Changes require management of change and revalidation |

**Key Points**

- Retrofit MFA on the device itself is often impossible; enforce it at the access path (gateway, jump host, PAM, or network access layer).
- Emergency and protective actions must never depend on an interactive second factor; MFA belongs on engineering, remote, and administrative planes first.
- MFA reduces credential-theft risk but does not by itself validate that an authorized action is safe; it complements segmentation, least privilege, and monitoring.

### Authentication Factors and Their OT Suitability

| Factor / Authenticator | Category | Strengths | OT Considerations |
| --- | --- | --- | --- |
| Password / PIN | Knowledge | Universal; no hardware | Shared and reused in legacy OT; weak alone |
| FIDO2/WebAuthn security key | Possession (phishing-resistant) | Strong resistance to phishing and replay; offline-capable | Requires USB/NFC ports and compatible client; check host OS and browser support |
| Smart card / PIV / CAC | Possession + PIN | Strong; long history in regulated environments | Requires readers and middleware; works well on Windows-based consoles |
| Hardware OTP token (TOTP/HOTP) | Possession | Offline, no phone needed, works in isolated networks | Shared secrets must be protected; phishable if code is typed into a fake site |
| Software TOTP on phone | Possession | Inexpensive | Phones often prohibited in secure or hazardous areas; phishable |
| Push notification | Possession | User-friendly | Needs connectivity; prone to fatigue attacks ("MFA bombing"); often unsuitable for isolated networks |
| SMS / voice OTP | Possession (weak channel) | Ubiquitous | Weak (SIM swap, interception); poor coverage in plants; generally discouraged for privileged OT access |
| Proximity badge (RFID/NFC) + PIN | Possession + knowledge | Fast, glove-friendly, suits control rooms | Cloneable low-security badge technologies exist; use modern secure credentials |
| Biometric (fingerprint, facial) | Inherence | Fast, no token to carry | Gloves, contamination, and PPE can interfere; privacy and legal considerations; usually paired with another factor |
| Certificate-based (client certificate) | Possession | Strong, automatable for machines and users | Requires PKI, lifecycle management, and revocation strategy that works offline |
| Out-of-band phone call approval | Possession | Works without an app | Relies on telephony; weak and slow for OT |

NIST SP 800-63B distinguishes authenticator assurance levels and classifies certain methods (for example, SMS) as restricted. Phishing-resistant authenticators (FIDO2/WebAuthn, PIV/smart cards, certificate-based methods) are generally preferred for privileged and remote OT access, while hardware OTP tokens are a practical fallback where connectivity or client support is limited.

### Architectural Patterns for MFA in Legacy OT

#### Pattern 1: MFA at the Remote Access Gateway and Jump Host

The most common and effective pattern. Users authenticate with MFA to a gateway in the Industrial DMZ (Purdue Level 3.5), which brokers a separate session to the legacy asset. The legacy system needs no modification.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="900" height="540" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>MFA at the Access Path for Legacy Assets (svg_diagram)</title>
<rect width="900" height="540" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">MFA at the Access Path for Legacy Assets (svg_diagram)</text>
<rect x="20" y="45" width="860" height="90" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Users (Remote / Enterprise)</text>
<rect x="60" y="78" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="150" y="103" text-anchor="middle">Engineer + FIDO2 key</text>
<rect x="270" y="78" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="360" y="103" text-anchor="middle">Vendor + hardware OTP</text>
<rect x="480" y="78" width="180" height="42" fill="#fff" stroke="#374151" />
<text x="570" y="103" text-anchor="middle">Operator + badge + PIN</text>
<rect x="690" y="78" width="170" height="42" fill="#fff" stroke="#374151" />
<text x="775" y="103" text-anchor="middle">Auditor (read-only)</text>
<rect x="150" y="155" width="600" height="36" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="178" text-anchor="middle" font-weight="bold">Outer Firewall (only broker reachable)</text>
<rect x="20" y="210" width="860" height="140" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="30" y="230" font-weight="bold">Industrial DMZ: MFA enforced here (second factor verified before any inward hop)</text>
<rect x="50" y="245" width="190" height="70" fill="#fff" stroke="#374151" />
<text x="145" y="270" text-anchor="middle">Access Gateway</text>
<text x="145" y="290" text-anchor="middle" font-size="11">TLS, MFA challenge</text>
<rect x="270" y="245" width="190" height="70" fill="#fff" stroke="#374151" />
<text x="365" y="270" text-anchor="middle">MFA Server (on-prem)</text>
<text x="365" y="290" text-anchor="middle" font-size="11">RADIUS / SAML / OIDC / LDAP</text>
<rect x="490" y="245" width="190" height="70" fill="#fff" stroke="#374151" />
<text x="585" y="270" text-anchor="middle">PAM / Jump Host</text>
<text x="585" y="290" text-anchor="middle" font-size="11">Credential injection, recording</text>
<rect x="710" y="245" width="150" height="70" fill="#fff" stroke="#374151" />
<text x="785" y="270" text-anchor="middle">Log Collector</text>
<text x="785" y="290" text-anchor="middle" font-size="11">Auth + session events</text>
<rect x="150" y="370" width="600" height="36" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="393" text-anchor="middle" font-weight="bold">Inner Firewall (allow-list: broker to specific legacy assets)</text>
<rect x="20" y="425" width="860" height="105" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="445" font-weight="bold">Legacy OT Assets (no native MFA; protected by path)</text>
<rect x="50" y="460" width="190" height="55" fill="#fff" stroke="#374151" />
<text x="145" y="483" text-anchor="middle">Legacy HMI (old OS)</text>
<text x="145" y="501" text-anchor="middle" font-size="11">Shared local login</text>
<rect x="270" y="460" width="190" height="55" fill="#fff" stroke="#374151" />
<text x="365" y="483" text-anchor="middle">PLC (no user auth)</text>
<text x="365" y="501" text-anchor="middle" font-size="11">Source-address restricted</text>
<rect x="490" y="460" width="190" height="55" fill="#fff" stroke="#374151" />
<text x="585" y="483" text-anchor="middle">Serial RTU via terminal server</text>
<text x="585" y="501" text-anchor="middle" font-size="11">Access via broker only</text>
<rect x="710" y="460" width="150" height="55" fill="#fff" stroke="#374151" />
<text x="785" y="483" text-anchor="middle">Old Engineering PC</text>
<text x="785" y="501" text-anchor="middle" font-size="11">Isolated; brokered</text>
<line x1="450" y1="135" x2="450" y2="155" stroke="#111" stroke-width="2" />
<line x1="450" y1="191" x2="450" y2="210" stroke="#111" stroke-width="2" />
<line x1="450" y1="350" x2="450" y2="370" stroke="#111" stroke-width="2" />
<line x1="450" y1="406" x2="450" y2="425" stroke="#111" stroke-width="2" />
<line x1="240" y1="280" x2="270" y2="280" stroke="#111" stroke-width="2" />
<line x1="460" y1="280" x2="490" y2="280" stroke="#111" stroke-width="2" />
</svg>

**Characteristics:**

- MFA is verified before any session reaches the legacy asset; the asset is reachable only through the broker.
- The broker injects the legacy device credential (often a shared password) so the engineer never handles it, and rotates it afterward, restoring individual accountability even when the device has only one shared login.
- Sessions are recorded and tied to the MFA-verified individual.
- Requires firewall enforcement so the legacy asset accepts connections only from the broker; otherwise MFA can be bypassed.

#### Pattern 2: On-Premises MFA Service for Isolated Networks

Where cloud MFA services cannot be reached (air-gapped or highly restricted plants), deploy a local MFA server in the DMZ or OT identity zone, using authenticators that work offline:

- Hardware TOTP tokens with time synchronization, or event-based HOTP tokens where clock drift is a concern.
- FIDO2 keys and smart cards validated against an on-premises identity provider or certificate authority.
- A local RADIUS or SAML/OIDC service providing MFA to the gateway, jump host, and applications.
- No dependency on SMS, push services, or the public internet.

Time-based OTP (TOTP, RFC 6238) computes a code from a shared secret and the current time step:

$$\text{TOTP} = \text{Truncate}\big(\text{HMAC-SHA1}(K,\ \lfloor T / X \rfloor)\big) \bmod 10^{d}$$

where $K$ is the shared secret, $T$ is the current Unix time, $X$ is the time step (commonly 30 seconds), and $d$ is the number of digits (commonly 6). Clock accuracy on the MFA server and token matters; verification typically accepts a small window of adjacent time steps. Behavior of specific products (window size, resynchronization) varies by vendor.

#### Pattern 3: RADIUS Proxy for Applications That Only Speak RADIUS or Local Auth

Some legacy systems, network devices, and older applications can consult a RADIUS server for authentication. Placing a RADIUS-capable MFA service in front provides a second factor for such systems without changing them.

Conceptual flow:

```text
Legacy device / app  --(RADIUS Access-Request: username + password[+OTP])-->  MFA RADIUS server
MFA RADIUS server:
    1. Validate primary credential against OT directory (LDAP/AD)
    2. Validate second factor (OTP token, FIDO2 via broker, push where allowed)
    3. Return Access-Accept or Access-Reject (+ authorization attributes / role)
Legacy device enforces the returned result and role
```

Considerations:

- RADIUS itself has limited native protection of shared secrets and attribute confidentiality; run RADIUS over a protected network segment or use RadSec (RADIUS over TLS) where supported.
- Some devices support only PAP or CHAP, constraining how a challenge-response second factor can be presented; a common workaround is appending the OTP to the password field ("password+OTP"). Behavior depends on the device and server.
- Use TACACS+ for network device administration where available, since it separates authentication, authorization, and accounting and supports command-level authorization.

#### Pattern 4: Windows Logon MFA for Legacy Consoles

Older Windows-based HMIs and engineering stations can often support a credential provider or smart card logon even when the application itself cannot:

- Smart card or PIV logon enforced at the OS level (two factors: card and PIN).
- Third-party credential-provider agents that add OTP or hardware token prompts to Windows logon, subject to OS version support and vendor validation.
- Domain or local policy requiring smart card interactive logon for privileged accounts.

Limitations: Very old operating systems (for example, unsupported Windows versions) may lack support for modern credential providers or smart card middleware; in such cases prefer moving the console behind a brokered virtual desktop or isolating it tightly.

#### Pattern 5: Physical Presence and Proximity Authentication for Control Rooms

For operator consoles where speed and glove-friendliness matter:

- Secure proximity badge plus PIN to start or unlock an operator session.
- Tap-in/tap-out fast user switching with automatic lock on badge removal.
- Restrict command-capable sessions to the control room (physical location as a factor, enforced by network segment and physical access control).
- Keep read-only displays on separate sessions that do not require interactive login.

Use modern, cryptographically strong badge technologies; legacy low-frequency proximity cards without cryptographic protection are easily cloned and should not serve as a sole strong factor.

#### Pattern 6: Physical Controls as an Additional Factor

For assets that cannot support digital MFA at all, physical controls act as a factor of presence and possession:

- Hardware key-switches (RUN/PROG) that require someone to be physically present to permit logic changes.
- Locked cabinets with logged access.
- Two-person procedures for high-consequence changes.
- Permit-to-work systems that bind digital access to a physical authorization.

These do not constitute MFA in the technical sense, but they contribute layered assurance where digital options are absent.

### Compensating Controls When MFA Is Not Feasible

When neither the device nor the path can enforce a second factor (for example, a serial-connected legacy device reached only locally), apply compensating controls and document the residual risk:

| Compensating Control | Purpose |
| --- | --- |
| Network isolation and strict allow-listing | Limit which sources can reach the asset at all |
| Unidirectional gateways | Remove inbound paths for monitoring-only needs |
| Physical access control and tamper detection | Substitute for missing authentication with presence controls |
| Key-switch and mode protection | Require physical action for changes |
| Application allow-listing and read-only modes | Reduce what a compromised session can do |
| Logic and configuration integrity monitoring | Detect unauthorized change even when it cannot be prevented |
| Enhanced monitoring and alerting | Detect misuse quickly |
| Session recording via a brokered path | Attribute actions to individuals |
| Time-boxed access windows and approvals | Reduce standing exposure |
| Compensating procedural controls (two-person rule) | Add independent verification |
| Accelerated replacement roadmap | Retire the constraint over time |

The residual-risk decision should be formally accepted by the asset owner and reviewed periodically, aligned with ISA/IEC 62443 compensating-countermeasure guidance.

### Integrating MFA With Identity Architecture

| Design Choice | Guidance |
| --- | --- |
| Identity realm | Prefer a dedicated OT identity store or tightly controlled trust so enterprise directory compromise does not grant OT access |
| Primary authenticator for privileged OT access | Phishing-resistant (FIDO2, smart card, certificate) where feasible; hardware OTP as fallback |
| Enrollment | Verify identity in person or via strong process; record token serial numbers; protect the enrollment channel |
| Token lifecycle | Issue, rotate, revoke, and replace tokens under policy; immediate revocation on departure or loss |
| Step-up authentication | Require an additional or stronger factor for high-risk actions (logic download, SIS access, user administration) |
| Session policy | Short timeouts for command-capable sessions in exposed locations; longer or none for read-only displays |
| Machine-to-machine and service accounts | Use certificates or key-based authentication with vaulting; MFA is designed for humans, so protect service credentials through rotation, scoping, and monitoring |
| Directory availability | Design high availability; provide fallback (local break-glass) so an identity outage does not block emergency access |
| Single sign-on | Use where practical to reduce friction, while ensuring the SSO service itself is protected with MFA and resilient design |

### Handling Availability, Safety, and Emergency Access

MFA introduces dependency and delay, so OT design must bound both.

- **Never gate protective or emergency actions on interactive MFA.** Emergency stops, hardwired trips, and safety functions must operate without login.
- **Define failure behavior for the MFA service explicitly.** For remote and engineering planes, fail closed (deny new sessions) is typically acceptable. For control-room operation, provide a documented local fallback so operators are not locked out during an identity outage.
- **Break-glass procedure:** Sealed, offline credentials under physical control for emergency restoration, with mandatory post-use review and rotation. Test periodically, including with MFA infrastructure unavailable.
- **Avoid MFA fatigue exposure:** Where push is used, prefer number matching or context display, rate-limit prompts, and monitor repeated denials. In OT, favor methods that do not depend on push.
- **Lockout policy tuning:** Avoid thresholds that let an attacker lock out operators during an incident; consider progressive delays and supervisor unlock procedures.

```mermaid
flowchart TD
    A[Access request to legacy OT asset] --> B{Can the asset natively<br/>enforce MFA?}
    B -- Yes --> C[Enable native MFA;<br/>validate with vendor;<br/>keep protective paths independent of it]
    B -- No --> D{Can access be forced<br/>through a broker/gateway?}
    D -- Yes --> E[Enforce MFA at broker:<br/>FIDO2 / smart card / hardware OTP;<br/>inject and rotate device credential;<br/>record session]
    D -- No --> F[Apply compensating controls:<br/>isolation, physical controls,<br/>key-switch, monitoring,<br/>integrity baselines]
    E --> G{Emergency or protective<br/>action path?}
    C --> G
    F --> G
    G -- Yes --> H[Keep independent of interactive MFA:<br/>hardwired / local / break-glass]
    G -- No --> I[Deploy with defined failure behavior,<br/>fallback, and audit]
    H --> J[Document residual risk and test fallback]
    I --> J
```

### Worked Example: Adding MFA to a Legacy Water Plant SCADA

**Context:** A water treatment plant runs a SCADA server on an older Windows release, HMIs with a shared local operator login, PLCs that accept programming from any host on the control network, and a persistent vendor VPN. The plant is not internet-connected apart from the vendor VPN and has no cloud identity integration.

**Design decisions:**

| Element | Constraint | Chosen Approach |
| --- | --- | --- |
| Vendor remote support | Persistent VPN; shared vendor credentials | Retire the standing VPN. Provide brokered access via a gateway in the DMZ with hardware OTP tokens (offline-capable) and JIT accounts tied to tickets |
| Engineering access to PLCs | PLCs have no user authentication | Force all programming traffic from a hardened jump host; enforce MFA (FIDO2 key) at the jump host; restrict PLC source addresses by firewall and controller access lists; use key-switch for logic changes |
| Legacy HMIs | Old OS; shared local login | Keep HMIs in the control zone; restrict interactive access to the control room; proximity badge plus PIN for operator sessions where the OS supports it, otherwise brokered virtual desktop with MFA for remote users; read-only display sessions separate |
| SCADA server administration | Legacy OS | Administrative access only via jump host with smart card MFA; no direct RDP from other networks |
| MFA service | No cloud reachability | On-premises MFA server in the DMZ with RADIUS and hardware tokens, plus local certificate authority for smart cards |
| Emergency access | Must work if MFA infrastructure fails | Sealed break-glass credentials stored in a dual-control safe; hardwired trips and e-stops independent of login |
| Monitoring | Limited visibility | Forward gateway, MFA, and PAM logs to a SIEM; alert on sessions without tickets, repeated MFA failures, and use of break-glass |

**Output (illustrative authentication record):**

```text
TICKET-7310 approved (asset=PLC-CLARIFIER-2, window=08:00-10:00)
08:01 AUTH vendor.tnguyen factor1=password factor2=hw_otp(serial=HT-44821) result=success source=gateway
08:02 PAM  session start id=c14e target=jumphost-01 recorded=yes role=Vendor-Temp
08:03 PAM  inject credential for PLC-CLARIFIER-2 (shared device password, vaulted)
08:04 FW   allow jumphost-01 -> PLC-CLARIFIER-2 tcp/44818 (rule tied to ticket 7310)
09:41 PAM  session end id=c14e; credential rotated; entitlement revoked
```

**Analysis (conceptual):** The PLC never learns of MFA, yet the only path to it requires an MFA-verified, ticket-bound, recorded session; the shared device password is vaulted and rotated, restoring accountability. Protective functions (hardwired trips, mechanical relief) remain independent of the authentication infrastructure.

### Example Configuration Fragments

Conceptual TOTP verification service configuration (illustrative; product syntax varies):

```yaml
# On-premises MFA service (conceptual)
authentication:
  primary: ldap_ot_directory
  second_factor:
    allowed: [fido2, smartcard, totp_hardware]
    disallowed: [sms, voice]
    totp:
      algorithm: SHA1
      digits: 6
      period_seconds: 30
      window_steps: 1                 # accept +/- 1 step for clock drift
lockout:
  threshold: 5
  duration_minutes: 10
  supervisor_unlock: true
policy:
  privileged_roles: { require: [fido2, smartcard] }        # phishing-resistant only
  vendor_role: { require: [totp_hardware], ticket_bound: true, expiry_hours: 8 }
logging:
  destination: siem.ot.example
  events: [auth_success, auth_failure, enrollment, token_revoked, lockout, breakglass_use]
```

Conceptual firewall enforcement that makes the broker the only path:

```text
# Inner firewall: only the PAM broker may reach legacy assets
ALLOW  src=PAM-JUMP 10.20.30.10  dst=LEGACY-HMI-01 10.10.1.20   tcp/3389
ALLOW  src=PAM-JUMP 10.20.30.10  dst=PLC-CLARIFIER-2 10.10.1.41 tcp/44818   # example engineering port
DENY   src=ANY  dst=LEGACY-ASSETS   LOG+ALERT
```

### Monitoring and Detection

| Signal | Interpretation |
| --- | --- |
| Repeated MFA failures for a privileged account | Credential guessing, token loss, or attack |
| MFA success followed by access outside a ticketed window | Policy violation or misuse |
| New token enrollment for a privileged role | Possible unauthorized enrollment; verify with approver |
| Authentication from a new location or unusual time | Anomaly requiring review |
| Direct connection to a legacy asset not originating from the broker | Bypass of the MFA path |
| Break-glass credential use | Emergency or abuse; mandatory review |
| MFA service errors or degraded availability | Operational risk; verify fallback |

```text
RULE bypass_of_mfa_path
  WHEN  session.target IN (legacy_assets) AND session.source NOT IN (pam_broker_addresses)
  THEN  ALERT severity=critical

RULE vendor_auth_outside_window
  WHEN  auth.role = "Vendor-Temp" AND NOT within(approved_window)
  THEN  ALERT severity=high

RULE mfa_fatigue_pattern
  WHEN  count(mfa_denied_or_ignored, same_user) >= 5 WITHIN 10m
  THEN  ALERT severity=high  ACTION=lock_and_notify

RULE new_privileged_token_enrollment
  WHEN  enrollment.event AND user.role IN (privileged_roles)
  THEN  ALERT severity=medium  ACTION=require_out_of_band_verification
```

### Challenges and Limitations

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Shared device credentials persist behind the broker | MFA at the gate does not give per-user identity at the device | Vault, inject, and rotate; broker records individual identity; add network and physical restrictions |
| Path bypass | Users or malware reach the asset without the broker | Firewall allow-lists, remove dual-homing, monitor for direct connections |
| Unsupported operating systems | Cannot run modern MFA agents | Broker in front; isolate; plan replacement |
| Disconnected environments | No cloud MFA | On-premises MFA server; offline-capable authenticators |
| Token loss and enrollment abuse | Lockout or unauthorized enrollment | Strong enrollment and recovery processes; spare tokens; verification |
| Operational friction | Operators work around controls | Fast badge-and-PIN options; separate read-only sessions; thoughtful timeouts |
| Availability dependency on MFA service | Outage blocks access | High availability; documented fallback; break-glass; keep protective paths independent |
| Phishable second factors | OTP or push can be intercepted or fatigued | Phishing-resistant authenticators for privileged access; number matching; monitoring |
| Cost and logistics of tokens | Deployment overhead across shifts and contractors | Phase by risk; prioritize privileged and remote access first |
| Safety and hazardous-area constraints | Phones, tokens, or biometrics may be unsuitable | Choose approved hardware; use fixed-location authentication points; procedural controls |
| Vendor support | Vendors may resist brokered access or altered login stacks | Contract requirements; demonstrate workflow; phased adoption |
| Machine-to-machine access | MFA does not apply to services | Certificates, vaulting, rotation, scoping, monitoring |
| False sense of security | MFA present but weak elsewhere | Combine with segmentation, least privilege, monitoring, integrity checks |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| MFA on the VPN only, then flat access to OT | Compromised session reaches everything | Enforce MFA at broker plus segmentation and least privilege |
| SMS-based second factor for privileged OT access | Interception, SIM swap, weak coverage | Phishing-resistant or hardware OTP methods |
| Push approval with no context or rate limiting | MFA fatigue attacks | Number matching, rate limiting, alternative factors |
| Shared MFA tokens or accounts | No accountability | Individual tokens and named accounts |
| Broker deployed but assets still directly reachable | MFA bypass | Firewall enforcement and monitoring for direct access |
| MFA required for emergency or protective actions | Delayed or blocked response | Keep protective and emergency functions independent of login |
| No fallback for MFA outage | Operational lockout or improvised workarounds | HA design, documented fallback, tested break-glass |
| Using legacy proximity cards as a sole strong factor | Cloned credentials | Modern secure credentials plus PIN |
| Enterprise-directory-only identity for OT MFA | Enterprise compromise pivots to OT | Isolated OT identity realm |
| Ignoring service and machine accounts | Unprotected credentials remain | Vaulting, certificates, rotation, monitoring |
| Token secrets stored insecurely | Factor compromise | Protected seed storage; hardware-backed tokens |
| No enrollment governance | Unauthorized tokens registered | Verified enrollment and out-of-band approval |
| Treating compensating controls as permanent | Persistent weakness | Time-bound risk acceptance with replacement roadmap |

### Standards and Framework Alignment

- **ISA/IEC 62443-3-3 and 62443-4-2:** Foundational requirement FR 1 covers identification and authentication control, including multifactor authentication for human users accessing over untrusted networks; compensating countermeasures are recognized where a requirement cannot be met directly.
- **ISA/IEC 62443-2-1:** Program requirements for account and authenticator management.
- **NIST SP 800-63B:** Authenticator assurance levels and authenticator types, including guidance on restricted authenticators and phishing resistance.
- **NIST SP 800-82 Rev. 3 and NIST SP 800-53 (IA-2, IA-5, AC-17):** OT security guidance and controls for identification, authentication, and remote access.
- **NERC CIP-005 and CIP-004 (where applicable):** Multi-factor authentication for interactive remote access through intermediate systems, and personnel access management.
- **CISA guidance:** Phishing-resistant MFA recommendations and joint advisories on securing remote access to OT environments.
- **IEC 61511 and ISA-TR84.00.09:** Safety lifecycle considerations ensuring authentication controls do not compromise protective functions.
- **MITRE ATT&CK for ICS:** Techniques such as Valid Accounts and External Remote Services inform detection and control selection.

Requirement identifiers, clause text, and applicability differ across revisions and jurisdictions; consult current editions for design and compliance work.

### Implementation Checklist

1. Inventory access paths to legacy OT assets (local, remote, vendor, serial, wireless, modems) and identify which support native authentication and which do not.
2. Classify assets by consequence and connectivity; prioritize privileged, remote, and vendor access for MFA first.
3. Choose authenticators per context: phishing-resistant methods for privileged access, hardware OTP where connectivity or client support is limited, secure proximity plus PIN for control-room consoles; avoid SMS.
4. Deploy an on-premises MFA service (with RADIUS, SAML/OIDC, or LDAP integration as needed) in the DMZ or an isolated OT identity zone, with high availability.
5. Place a gateway, jump host, or PAM broker in front of legacy assets; enforce MFA there; inject and rotate device credentials; record sessions.
6. Enforce the path with firewall allow-lists and remove dual-homing so legacy assets accept connections only from the broker; monitor for bypass.
7. Where MFA is infeasible, document compensating controls (isolation, physical controls, key-switch, integrity monitoring, enhanced logging) and obtain formal risk acceptance with a review date.
8. Isolate OT identity from the enterprise directory; govern token enrollment, lifecycle, revocation, and recovery.
9. Define step-up authentication for high-risk actions and appropriate session timeouts per location and role.
10. Keep protective and emergency actions independent of interactive MFA; define failure behavior and local fallback for control-room operation.
11. Establish sealed break-glass credentials with mandatory post-use review; test the procedure with MFA infrastructure unavailable.
12. Protect service and machine credentials through vaulting, certificates, rotation, and scoping, since MFA does not apply to them.
13. Integrate authentication and session logs into the SIEM; build detections for MFA bypass, fatigue patterns, out-of-window access, and unauthorized enrollment.
14. Pilot with a limited user group and asset set; measure friction and reliability; iterate before broad rollout.
15. Review periodically: recertify access, retire legacy exceptions as assets are replaced, and update authenticator choices as threats and technology evolve.

### Conclusion

Multi-factor authentication in legacy OT environments is achieved less by modifying the legacy devices and more by controlling the paths that reach them. Placing MFA at a gateway, jump host, or PAM broker, and enforcing that path with firewall allow-lists, delivers strong assurance for assets that have no concept of a second factor, while credential vaulting and rotation restore individual accountability behind a shared device login. Authenticator choices must fit OT realities: offline-capable and phishing-resistant methods, on-premises MFA services for isolated networks, and fast, glove-friendly options in control rooms. Where MFA is truly infeasible, documented compensating controls and time-bound risk acceptance apply. Throughout, safety and availability take precedence: protective and emergency functions must never depend on an interactive factor, and MFA infrastructure needs defined failure behavior, tested fallbacks, and break-glass procedures.

**Related Topics**

- Phishing-resistant authentication: FIDO2/WebAuthn, smart cards, and certificate-based methods
- Privileged access management for engineering workstations
- Jump hosts and engineering access control
- RADIUS, RadSec, and TACACS+ for OT device authentication and authorization
- On-premises identity architecture and OT directory isolation
- TOTP/HOTP hardware tokens and offline authentication
- Break-glass and emergency access design
- Compensating countermeasures and risk acceptance under ISA/IEC 62443
- Control-room authentication: proximity badges, fast user switching, and session management
- Detecting Valid Accounts and External Remote Services abuse (MITRE ATT&CK for ICS)