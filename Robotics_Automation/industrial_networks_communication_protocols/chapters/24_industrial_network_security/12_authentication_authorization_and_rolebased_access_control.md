## Authentication, Authorization, and Role-Based Access Control


### Overview

Industrial control systems (ICS) were historically designed for isolated networks where physical access implied trust. Protocols such as Modbus/TCP, classic DNP3, PROFIBUS, and early EtherNet/IP carry no identity, no credentials, and no per-operation permission checks. Anyone who can reach the device can usually read and write process values, download logic, or change configuration.

Modern industrial network security rebuilds this trust model with three tightly related disciplines:

- **Authentication (AuthN):** proving that a user, device, or software process is who or what it claims to be.
- **Authorization (AuthZ):** deciding what an authenticated identity may do, on which resource, and under what conditions.
- **Role-Based Access Control (RBAC):** a model that assigns permissions to roles, and roles to identities. It is the dominant authorization approach in IEC 62443, IEC 62351-8, OPC UA, and most PLC, SCADA, and network-device platforms.

Together with **Accounting** (auditing), these form the **AAA** framework.

**Key Points**

- Authentication answers "who are you?" and authorization answers "what may you do?". Neither implies the other.
- OT adds constraints that IT does not have: real-time determinism, 24/7 availability, long lifecycles (15 to 30 years), legacy devices, and safety consequences.
- Protocol-level security (application-layer authentication) is the long-term goal, but most plants rely on layered compensating controls in the interim: network segmentation, jump hosts, centralized AAA on infrastructure, and device-level role separation.
- RBAC reduces administrative effort and supports least privilege and separation of duties, but it needs deliberate role engineering to avoid role explosion and privilege creep.

---

### Core Concepts

| Term | Definition | Industrial Example |
| --- | --- | --- |
| **Identification** | Claiming an identity | Entering username `op_jsmith` on an HMI |
| **Authentication** | Verifying the claimed identity | Password plus smartcard, X.509 client certificate |
| **Authorization** | Granting or denying specific actions | Operator may acknowledge alarms but not edit setpoint limits |
| **Accounting / Auditing** | Recording who did what and when | Syslog entry for a PLC program download |
| **Non-repudiation** | Preventing denial of an action | Digitally signed command or audit record |
| **Least privilege** | Minimum rights needed for a task | Maintenance contractor gets read-only access to one cell |
| **Separation of duties (SoD)** | No single identity controls a critical process end to end | Engineer can modify logic, but a different role approves and deploys it |
| **Principal** | Any authenticated entity (human, device, service) | Engineer, PLC, historian service account |

#### Identity Classes in OT

1. **Human users:** operators, engineers, maintenance staff, vendors, security administrators.
2. **Devices:** PLCs, RTUs, IEDs, drives, gateways, HMIs. These need device identity, typically X.509 certificates or pre-shared keys.
3. **Software processes:** OPC UA clients, historians, MES connectors, patch agents. These typically use service accounts or application instance certificates.

IEC 62443-3-3 treats these as separate requirements: SR 1.1 covers human user identification and authentication, and SR 1.2 covers software process and device identification and authentication.

---

### Authentication Mechanisms

#### Authentication Factors

| Factor | Examples | OT Considerations |
| --- | --- | --- |
| **Knowledge** (something you know) | Passwords, PINs | Weak when shared on control-room consoles; often unchangeable on legacy devices |
| **Possession** (something you have) | Smartcard, hardware token, X.509 certificate, key fob | Strong for engineering workstations and remote access; physical key switches on PLCs are a possession factor |
| **Inherence** (something you are) | Fingerprint, face | Gloves, PPE, and contaminated environments limit use |
| **Location / context** | Source IP, VLAN, physical presence | Weak alone; useful as an ABAC condition |

Multi-factor authentication (MFA) combines two or more independent factor types. IEC 62443-3-3 SR 1.1 defines enhancements: RE (1) unique identification and authentication, RE (2) multifactor authentication for untrusted networks, RE (3) multifactor authentication for all networks (higher security levels).

#### Password Strength

Entropy of a randomly generated password with length $L$ drawn from an alphabet of size $N$:

$$H = L \log_2 N$$

For example, a 12-character password from a 94-symbol printable ASCII set has $H = 12 \times \log_2 94 \approx 78.7$ bits. User-chosen passwords have far lower effective entropy, so length and breach-list screening matter more than complexity rules. NIST SP 800-63B guidance favors long passphrases and blocklist checks over forced periodic rotation.

#### Challenge-Response and HMAC

Many industrial protocols avoid sending secrets on the wire and use a keyed hash instead. Given a shared key $K$, a challenge nonce $C$, and message $M$:

$$\text{tag} = \text{HMAC}(K, C \,\|\, M)$$

The verifier recomputes the tag and compares in constant time. The nonce $C$ prevents replay. DNP3 Secure Authentication (SAv5) is built on this principle.

#### Time-Based One-Time Passwords (TOTP)

$$T = \left\lfloor \frac{t - T_0}{X} \right\rfloor, \quad \text{OTP} = \text{Truncate}\left(\text{HMAC}(K, T)\right) \bmod 10^d$$

where $t$ is current Unix time, $T_0$ the epoch start, $X$ the time step (commonly 30 s), and $d$ the number of digits. This requires reasonably accurate clocks on both sides, which matters in OT enclaves without NTP.

---

### Centralized AAA Infrastructure

#### RADIUS vs. TACACS+

| Feature | RADIUS | TACACS+ |
| --- | --- | --- |
| Transport | UDP (1812/1813) | TCP (49) |
| Encryption | Only the password attribute (obfuscated) in classic RADIUS; RadSec (RADIUS over TLS) encrypts all | Entire packet body (obfuscated with shared key) |
| AuthN/AuthZ separation | Combined | Separate, enabling per-command authorization |
| Typical OT use | Network access (802.1X, Wi-Fi, VPN) | Administrative access to switches, routers, firewalls |
| Per-command authorization | Limited | Native |

**Guidance:** use RADIUS (preferably RadSec) for network access control and TACACS+ for device administration. Behavior and attribute support vary by vendor.

#### Directory Services (LDAP / Active Directory) and Kerberos

- **LDAP / AD** stores user identities, group memberships, and policies. Groups such as `OT-Operators` and `OT-Engineers` map to roles.
- **Kerberos** provides ticket-based single sign-on. It requires clock synchronization (commonly within 5 minutes by default) and reachability to a Key Distribution Center (KDC).
- A common OT pattern is a **dedicated OT Active Directory** (separate forest or domain, not shared with enterprise IT), or Read-Only Domain Controllers in the OT zone, to avoid dependence on the enterprise network for local logins.

#### 802.1X and MAC Authentication Bypass (MAB)

- **IEEE 802.1X** authenticates devices at the switch port using EAP (EAP-TLS with certificates is preferred).
- **MAB** falls back to the device MAC address for endpoints that cannot run a supplicant (legacy PLCs, drives). MAC addresses are spoofable, so MAB should be paired with restrictive VLAN/ACL assignment and profiling.

#### Public Key Infrastructure (PKI)

Certificate-based device and application authentication needs a lifecycle process:

1. **Enrollment:** EST (RFC 7030), SCEP, or CMP for automated issuance. Manual provisioning is common for constrained devices.
2. **Distribution of trust anchors:** installing CA certificates in a device trust list.
3. **Renewal and revocation:** CRL or OCSP, which is often impractical in air-gapped zones. Short-lived certificates or explicit trust-list updates are common alternatives.
4. **Key protection:** private keys in a TPM, secure element, or HSM where the platform supports it.

IEC 62443-3-3 SR 1.8 (PKI certificates) and SR 1.9 (strength of public key authentication) set the requirements.

---

### Protocol-Level Authentication and Authorization

| Protocol | Native Security | Mechanism | Notes |
| --- | --- | --- | --- |
| **Modbus/TCP** | None | None | Any reachable client can read and write coils and registers |
| **Modbus/TCP Security** | Yes | TLS with mutual X.509 authentication, TCP port 802; a role is carried in an X.509 certificate extension | Role used for authorization at the server |
| **DNP3** (classic) | None | None |  |
| **DNP3 Secure Authentication v5** (IEEE 1815-2012) | Yes | Challenge-response using HMAC; session keys updated using update keys; supports "aggressive mode" | Critical-function authentication |
| **IEC 60870-5-104** | Via IEC 62351 | IEC 62351-3 (TLS) and IEC 62351-5 (application-layer authentication) | Deployment varies by vendor |
| **IEC 61850 MMS** | Via IEC 62351 | IEC 62351-4 (MMS profiles, TLS) |  |
| **IEC 61850 GOOSE / SV** | Via IEC 62351 | IEC 62351-6 (message authentication) | Multicast, latency-critical |
| **OPC UA** | Built in | Application instance certificates; user identity tokens (Anonymous, UserName, X.509, IssuedToken); SecurityPolicy and message security mode | Role-based permissions on nodes |
| **EtherNet/IP (CIP Security)** | Yes | TLS (TCP) / DTLS (UDP), port 2221; certificates or pre-shared keys; user authentication via CIP Security profiles | Device-level and user-level controls |
| **PROFINET** | Security Classes (PI) | Security features aligned with IEC 62443; scope depends on class and specification version | Check vendor support |
| **BACnet/SC** | Yes | Mutual TLS 1.3 over WebSockets with X.509 | Building automation |
| **MQTT** | Optional | TLS, username/password, client certificates; broker ACLs on topics | Often used for IIoT |

#### OPC UA Security Model

OPC UA separates three trust layers:

1. **Application authentication:** both client and server present **application instance certificates** during secure channel establishment.
2. **Secure channel:** a **SecurityPolicy** (for example `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss`) and a **MessageSecurityMode** (`None`, `Sign`, `SignAndEncrypt`). `None` should be disabled in production.
3. **User authentication:** a **UserIdentityToken** is presented when a session is activated: `AnonymousIdentityToken`, `UserNameIdentityToken`, `X509IdentityToken`, or `IssuedIdentityToken` (for example Kerberos or JWT).

Authorization follows in the **role-based security model** (OPC UA Part 3 and Part 18). Well-known roles include `Anonymous`, `AuthenticatedUser`, `Observer`, `Operator`, `Engineer`, `Supervisor`, `ConfigureAdmin`, and `SecurityAdmin`. Nodes carry `RolePermissions` (for example Browse, Read, Write, Call), which are evaluated against roles mapped from the session identity.

#### DNP3 Secure Authentication Flow (Conceptual)

```mermaid
sequenceDiagram
    participant M as Master (SCADA)
    participant O as Outstation (RTU)
    M->>O: Critical request (e.g., Direct Operate)
    O->>M: Authentication Challenge (nonce C, MAC algorithm, user number)
    M->>O: Authentication Reply (HMAC(K_session, C || request))
    O->>O: Verify HMAC with session key
    alt Valid
        O->>M: Response (operation executed)
    else Invalid
        O->>M: Authentication Error
    end
```

SAv5 designates certain function codes as **critical** (for example control operations and configuration changes), which require authentication. Non-critical reads typically do not.

---

### Authorization Models

| Model | Description | Strengths | Weaknesses | Typical OT Use |
| --- | --- | --- | --- | --- |
| **DAC** (Discretionary) | Owners set permissions | Simple | Easy to misconfigure; poor central control | File shares on engineering servers |
| **MAC** (Mandatory) | Central policy with labels/clearances | Strong enforcement | Rigid, complex | High-assurance/military systems |
| **ACL-based** | Per-resource lists of permitted identities | Granular | Does not scale | Firewall rules, switch ACLs, topic ACLs |
| **RBAC** | Permissions bundled into roles | Scalable, auditable | Role explosion; coarse context | PLC/HMI/SCADA, OPC UA, IEC 62351-8 |
| **ABAC** (Attribute-based) | Decisions from attributes of subject, resource, action, environment | Highly flexible, context-aware | Policy complexity; needs attribute sources | Remote vendor access with time/location conditions |
| **PBAC / Zero Trust policy** | Continuous, policy-driven evaluation | Dynamic | Needs mature infrastructure | Emerging OT remote-access gateways |

In practice, hybrid models dominate: RBAC provides the baseline, and ABAC-style conditions (time window, source zone, device state, approval status) narrow it.

---

### Role-Based Access Control in Depth

#### The NIST/ANSI RBAC Reference Model

ANSI/INCITS 359-2004 (derived from the NIST RBAC model) defines four levels:

1. **Core RBAC:** users, roles, permissions, sessions.
2. **Hierarchical RBAC:** role inheritance (senior roles inherit permissions of junior roles).
3. **Static Separation of Duty (SSD):** constraints on role assignment (a user cannot hold two conflicting roles at all).
4. **Dynamic Separation of Duty (DSD):** constraints on roles activated simultaneously within a session.

#### Formal Definition

Let $U$ be users, $R$ roles, $P$ permissions, and $S$ sessions. Core RBAC defines:

$$UA \subseteq U \times R, \qquad PA \subseteq P \times R$$

The permissions available to user $u$ are:

$$\text{perms}(u) = \{\, p \in P \mid \exists r \in R : (u, r) \in UA \wedge (p, r) \in PA \,\}$$

With a role hierarchy $\succeq$ (where $r_1 \succeq r_2$ means $r_1$ inherits $r_2$), effective permissions extend to:

$$\text{authorized\_perms}(r) = \{\, p \mid \exists r' : r \succeq r' \wedge (p, r') \in PA \,\}$$

A static separation-of-duty constraint is a pair $(RS, n)$, where $RS$ is a set of roles and $n \geq 2$, such that no user may be assigned $n$ or more roles from $RS$:

$$\forall u \in U: \; |\{\, r \in RS \mid (u, r) \in UA \,\}| < n$$

#### RBAC Model Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">RBAC Core Model with Hierarchy and SoD (svg_diagram)</text>
<rect x="20" y="110" width="140" height="90" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="90" y="138" text-anchor="middle" font-weight="bold" fill="#111">Users (U)</text>
<text x="90" y="160" text-anchor="middle" fill="#111">alice, bob, vendor1</text>
<text x="90" y="180" text-anchor="middle" fill="#111">svc_historian</text>
<rect x="230" y="50" width="150" height="60" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="305" y="76" text-anchor="middle" font-weight="bold" fill="#111">Engineer</text>
<text x="305" y="96" text-anchor="middle" fill="#111">inherits Operator</text>
<rect x="230" y="140" width="150" height="60" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="305" y="166" text-anchor="middle" font-weight="bold" fill="#111">Operator</text>
<text x="305" y="186" text-anchor="middle" fill="#111">inherits Viewer</text>
<rect x="230" y="230" width="150" height="60" rx="8" fill="#fef3e0" stroke="#c77700" />
<text x="305" y="256" text-anchor="middle" font-weight="bold" fill="#111">Viewer</text>
<text x="305" y="276" text-anchor="middle" fill="#111">read-only</text>
<rect x="450" y="110" width="150" height="90" rx="8" fill="#e9f7ec" stroke="#2f855a" />
<text x="525" y="138" text-anchor="middle" font-weight="bold" fill="#111">Permissions (P)</text>
<text x="525" y="160" text-anchor="middle" fill="#111">read_tag, write_tag,</text>
<text x="525" y="180" text-anchor="middle" fill="#111">ack_alarm, download_logic</text>
<rect x="650" y="110" width="110" height="90" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="705" y="138" text-anchor="middle" font-weight="bold" fill="#111">Objects</text>
<text x="705" y="160" text-anchor="middle" fill="#111">PLC, HMI tag,</text>
<text x="705" y="180" text-anchor="middle" fill="#111">recipe, config</text>
<line x1="160" y1="140" x2="228" y2="85" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="155" x2="228" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="175" x2="228" y2="255" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="85" x2="448" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="170" x2="448" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="255" x2="448" y2="185" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="155" x2="648" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />

<text x="195" y="120" fill="#111" font-size="11">UA</text>

<text x="415" y="120" fill="#111" font-size="11">PA</text>

<text x="615" y="148" fill="#111" font-size="11">acts on</text>

<path d="M 230 80 Q 205 110 230 170" fill="none" stroke="#c53030" stroke-dasharray="5,4" stroke-width="1.5" />
<text x="20" y="300" fill="#c53030" font-size="12">Dashed red: hierarchy / SoD constraint (e.g., Engineer ≠ Security Auditor)</text>
</svg>

#### Role Engineering for Industrial Environments

Role engineering is the discipline of deriving roles from real duties. A practical approach:

1. **Inventory assets and functions:** map zones and conduits (per IEC 62443) to the functions performed (monitor, operate, tune, program, maintain, administer).
2. **Define job-function roles** rather than person-specific ones. Use the OT-specific set below, aligned with IEC 62351-8 where possible.
3. **Scope roles by zone or asset group.** For example, `Operator-Packaging` and `Operator-Utilities` instead of one global `Operator`.
4. **Assign the minimum permission set** and validate it with operations staff.
5. **Add constraints:** SoD pairs, maximum session duration, approval workflows for sensitive roles.
6. **Review periodically:** quarterly recertification of role membership and permissions.

#### Typical Industrial Role Set

| Role | Typical Permissions | Typical Restrictions |
| --- | --- | --- |
| **Viewer / Observer** | Read process values, view alarms and trends | No writes |
| **Operator** | Viewer rights plus acknowledge alarms, change setpoints within limits, start/stop equipment | No logic changes, no limit editing |
| **Supervisor** | Operator rights plus change alarm limits, override interlocks (with logging) | No security administration |
| **Engineer** | Modify programs/configurations, download logic, tune loops | Often limited to maintenance windows; no user administration |
| **Installer / Commissioning** | Commission and configure devices | Time-bound |
| **Maintenance (internal)** | Diagnostics, firmware updates, forcing I/O under permit | Under change control |
| **Vendor / Contractor** | Scoped, time-limited, supervised access | Just-in-time, recorded sessions |
| **Security Administrator** | Manage accounts, roles, certificates, security policy | Cannot alter process logic |
| **Security Auditor** | Read audit logs and security configuration | Read-only; cannot administer |
| **RBAC Maintainer** | Manage role definitions | Separate from user assignment where feasible |

IEC 62351-8 predefines the roles `VIEWER`, `OPERATOR`, `ENGINEER`, `INSTALLER`, `SECADM`, `SECAUD`, and `RBACMNT`, along with a mechanism for carrying role information in access tokens or X.509 attribute certificates and for authorizing individual operations.

#### Role Explosion and Privilege Creep

- **Role explosion:** hundreds of narrow roles become unmanageable. Mitigate with hierarchy, parameterized roles (role plus zone attribute), and periodic role mining.
- **Privilege creep:** users accumulate roles as they change jobs. Mitigate with recertification and automatic expiry.
- **Shared accounts:** a single `operator` login on a shared console destroys accountability. Where unavoidable for operational reasons, combine physical access control, shift-based sign-in, and session accounting (for example badge-tap login).

---

### Standards and Framework Mapping

| Standard | Relevant Content |
| --- | --- |
| **IEC 62443-3-3** | Foundational Requirement FR 1 (Identification and Authentication Control): SR 1.1 to 1.13; FR 2 (Use Control): SR 2.1 authorization enforcement, SR 2.5 session lock, SR 2.6 remote session termination, SR 2.7 concurrent session control, SR 2.8 auditable events |
| **IEC 62443-4-2** | Technical requirements for components (CR 1.x, CR 2.x), covering embedded devices, network devices, host devices, and software applications |
| **IEC 62443-2-1 / 2-4** | Asset owner and service provider policies, including account and access management processes |
| **IEC 62351-8** | Role-based access control for power-system management and associated information exchange |
| **IEC 62351-3 / -4 / -5 / -6** | TLS profiles, MMS security, 60870-5 security, GOOSE/SV security |
| **NIST SP 800-82 Rev. 3** | Guide to OT security, including access control guidance |
| **NIST SP 800-53 Rev. 5** | AC (Access Control) and IA (Identification and Authentication) control families |
| **NIST SP 800-63 series** | Digital identity guidelines, including authenticator assurance levels |
| **NERC CIP** (power sector) | CIP-004 (personnel and access management), CIP-005 (electronic security perimeters, including interactive remote access with MFA), CIP-007 (system security management) |

#### Security Levels and Authentication Strength

IEC 62443 defines Security Levels (SL 1 to SL 4). A target security level (SL-T) for a zone drives how strong the authentication controls must be. Roughly, higher levels require unique identification, MFA across more network types, stronger cryptographic authentication, and tighter authorization enforcement. Consult the standard's requirement tables for exact enhancement-to-SL mappings.

---

### Architecture Patterns

#### Layered Identity Architecture (Purdue-Aligned)

```mermaid
flowchart TB
    subgraph L5["Enterprise Zone (Levels 4-5)"]
        EIAM["Enterprise IAM / IdP"]
    end
    subgraph DMZ["Industrial DMZ (Level 3.5)"]
        JH["Jump Host / PAM Gateway + MFA"]
        PROXY["Remote Access Broker"]
        OTAD["OT Identity Replica (RODC / RADIUS / TACACS+)"]
    end
    subgraph L3["Operations (Level 3)"]
        OTDS["OT Active Directory / AAA Servers"]
        PKI["OT PKI / Certificate Authority"]
        LOG["SIEM / Log Collector"]
    end
    subgraph L2["Supervisory (Level 2)"]
        HMI["HMI / SCADA Server"]
        EWS["Engineering Workstation"]
    end
    subgraph L1["Control (Levels 0-1)"]
        PLC["PLC / RTU / IED"]
        SW["Managed Switches"]
    end
    EIAM -- "federation (limited)" --> PROXY
    PROXY --> JH
    JH --> HMI
    JH --> EWS
    OTAD <--> OTDS
    HMI --> OTDS
    EWS --> PLC
    SW -- "802.1X / RADIUS" --> OTDS
    PLC -. "Syslog / events" .-> LOG
    OTDS --> PKI
    LOG --> EIAM
```

**Key design principles**

- **Local survivability:** OT authentication must keep working if the enterprise network or WAN link is down. Use OT-resident AAA servers and local fallback accounts for emergencies.
- **No direct enterprise credential reuse in the control zone:** a compromised IT identity should not automatically grant OT access. Use a separate OT directory or constrained trust.
- **Remote access via brokered sessions:** vendors and remote staff connect through a DMZ jump host or privileged access management (PAM) gateway with MFA, approval workflow, time limits, and session recording.
- **Segmentation as an authorization layer:** firewalls enforcing zone-and-conduit rules limit which identities and devices can reach which assets at all.

#### Privileged Access Management (PAM) for OT

- Credential vaulting and rotation for shared device accounts (where the device supports remote credential changes).
- Just-in-time (JIT) elevation with approvals for engineering or vendor tasks.
- Session recording and keystroke/command logging.
- Break-glass accounts: sealed, rarely used, alerting on any use.

---

### Practical Examples

#### Example 1: TACACS+ Administration on an Industrial Switch (Cisco IOS-Style)

This configuration authenticates administrators against redundant TACACS+ servers, authorizes commands per privilege level, records accounting, and keeps a local fallback account.

```text
aaa new-model

tacacs server OT-TACACS-1
 address ipv4 10.10.50.10
 key <shared-secret-1>
 timeout 3
tacacs server OT-TACACS-2
 address ipv4 10.10.50.11
 key <shared-secret-2>
 timeout 3

aaa group server tacacs+ OT-TACACS
 server name OT-TACACS-1
 server name OT-TACACS-2

aaa authentication login default group OT-TACACS local
aaa authorization exec default group OT-TACACS local if-authenticated
aaa authorization commands 15 default group OT-TACACS local
aaa accounting exec default start-stop group OT-TACACS
aaa accounting commands 15 default start-stop group OT-TACACS

username breakglass privilege 15 algorithm-type scrypt secret <strong-random-secret>

line vty 0 15
 transport input ssh
 login authentication default
 authorization exec default
```

**Output**

- Admin logs in over SSH and is authenticated by TACACS+.
- The TACACS+ server returns a privilege level (for example 1 for read-only, 15 for full) mapped from the user's directory group.
- Each privileged command is checked against the TACACS+ command-authorization policy and logged by accounting.
- If both TACACS+ servers are unreachable, the `local` method allows the `breakglass` account.

Exact command syntax, hash algorithm options, and fallback behavior vary by platform and software version.

#### Example 2: 802.1X with MAB Fallback for a Cell/Area Zone Port

```text
dot1x system-auth-control

interface GigabitEthernet1/0/12
 description PLC-Cell-3
 switchport mode access
 switchport access vlan 30
 authentication order dot1x mab
 authentication priority dot1x mab
 authentication port-control auto
 authentication host-mode single-host
 authentication event fail action authorize vlan 999
 mab
 dot1x pae authenticator
 spanning-tree portfast
```

**Explanation**

- Devices with an 802.1X supplicant authenticate using EAP-TLS.
- Legacy PLCs fall back to MAB and are placed into a restricted VLAN or ACL profile based on the RADIUS server's authorization response.
- Failed authentication drops the device into an isolated VLAN (999) rather than silently granting access.

[Inference] Fail-open behavior on authentication-server loss is sometimes preferred for availability-critical ports. It reduces security, and the tradeoff should be a deliberate, documented decision.

#### Example 3: OPC UA Server with Username Authentication and Role Mapping (Python, asyncua)

API names and server-construction options differ between asyncua versions; adapt to the installed release.

```python
import asyncio
from asyncua import Server, ua
from asyncua.server.users import User, UserRole


class OTUserManager:
    """Map OPC UA username/password sessions to coarse roles."""

    # Demo only: in production use salted password hashes
    # or delegate to LDAP/RADIUS/IdP.
    USERS = {
        "operator1": ("S3cure-Op-Pass!", UserRole.User),
        "engineer1": ("S3cure-Eng-Pass!", UserRole.Admin),
    }

    def get_user(self, iserver, username=None, password=None, certificate=None):
        entry = self.USERS.get(username)
        if entry and entry[0] == password:
            return User(role=entry[1], name=username)
        return None  # authentication failure -> access denied


async def main():
    server = Server(user_manager=OTUserManager())
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plant/")

    # Require signed + encrypted channels; do not offer SecurityPolicy None
    server.set_security_policy([
        ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt,
    ])
    server.set_security_IDs(["Username"])  # disallow anonymous identity tokens

    # Server application instance certificate and private key
    await server.load_certificate("server_cert.der")
    await server.load_private_key("server_key.pem")

    idx = await server.register_namespace("urn:plant:line1")
    obj = await server.nodes.objects.add_object(idx, "Line1")
    setpoint = await obj.add_variable(idx, "TempSetpoint", 70.0)
    await setpoint.set_writable()

    async with server:
        await asyncio.sleep(3600)


asyncio.run(main())
```

**Key Points**

- Anonymous tokens are disabled, and a `None` security mode is not offered.
- Both the application (certificate) and the user (username/password) are authenticated.
- Fine-grained write permission per node requires configuring role permissions on nodes, or an application-level check bound to the session's role. A production server should also enforce certificate trust lists.

#### Example 4: Role-Permission Matrix with SoD Check (Python)

```python
from itertools import combinations

ROLE_PERMS = {
    "viewer":   {"read_tag"},
    "operator": {"read_tag", "ack_alarm", "write_setpoint"},
    "engineer": {"read_tag", "write_setpoint", "download_logic", "edit_alarm_limits"},
    "secadm":   {"manage_users", "manage_roles", "read_audit"},
    "secaud":   {"read_audit"},
}

# Role hierarchy: senior -> juniors it inherits
HIERARCHY = {"engineer": ["operator"], "operator": ["viewer"]}

# Static SoD: no user may hold both roles in a set
SSD = [{"engineer", "secadm"}, {"secadm", "secaud"}]

USER_ROLES = {
    "alice": {"engineer"},
    "bob": {"secadm", "secaud"},   # violates SSD on purpose
}


def effective_roles(role):
    seen, stack = set(), [role]
    while stack:
        r = stack.pop()
        if r not in seen:
            seen.add(r)
            stack.extend(HIERARCHY.get(r, []))
    return seen


def permissions(user):
    perms = set()
    for r in USER_ROLES.get(user, set()):
        for er in effective_roles(r):
            perms |= ROLE_PERMS.get(er, set())
    return perms


def check_ssd():
    violations = []
    for user, roles in USER_ROLES.items():
        for a, b in combinations(roles, 2):
            if {a, b} in SSD:
                violations.append((user, a, b))
    return violations


def authorize(user, permission):
    return permission in permissions(user)


print("alice can download_logic:", authorize("alice", "download_logic"))
print("alice can manage_users:  ", authorize("alice", "manage_users"))
print("SSD violations:", check_ssd())
```

**Output**

```text
alice can download_logic: True
alice can manage_users:   False
SSD violations: [('bob', 'secadm', 'secaud')]
```

(The ordering inside the violation tuple may differ because role sets are unordered.)

#### Example 5: Tabular Authorization Matrix for a Water Treatment Plant (Illustrative)

| Resource / Action | Viewer | Operator | Supervisor | Engineer | SecAdm |
| --- | --- | --- | --- | --- | --- |
| View SCADA overview | ✔ | ✔ | ✔ | ✔ | ✘ |
| Acknowledge alarms | ✘ | ✔ | ✔ | ✔ | ✘ |
| Change pump setpoint (within limits) | ✘ | ✔ | ✔ | ✔ | ✘ |
| Change alarm limits | ✘ | ✘ | ✔ | ✔ | ✘ |
| Bypass interlock | ✘ | ✘ | ✔ (logged, dual approval) | ✘ | ✘ |
| Download PLC logic | ✘ | ✘ | ✘ | ✔ (maintenance window) | ✘ |
| Create/disable accounts | ✘ | ✘ | ✘ | ✘ | ✔ |

---

### Operational Design Considerations

#### Availability and Safety Impact

- Authentication must never block an operator from responding to an emergency. Typical mitigations are local operator stations with always-available limited roles, hardwired emergency stops independent of software authorization, and tested break-glass procedures.
- Account lockout (IEC 62443-3-3 SR 1.11) can become a denial-of-service vector. Tune thresholds and use lockout durations that do not strand operators, and consider alerting rather than hard lockout on critical consoles.
- Authentication latency must not disturb real-time control loops. Authenticate sessions rather than every cyclic packet. For cyclic traffic, use lightweight message authentication at the protocol level where available.

#### Legacy Devices

- Many devices support only a shared password, a single admin account, or no authentication at all.
- Compensating controls include network segmentation, protocol-aware firewalls or gateways that apply authorization policy in front of the device, and secure remote-access brokers.
- Document unmitigated devices as accepted risks with scheduled replacement.

#### Credential and Secret Management

- Change vendor default credentials at commissioning. Default passwords are a leading cause of ICS compromise.
- Store secrets in a vault. Avoid credentials embedded in project files, scripts, or HMI configurations.
- Rotate keys and passwords on defined triggers (personnel change, compromise suspicion, vendor engagement end) and at a risk-based interval.

#### Time and Clock Dependencies

Kerberos tickets, TOTP codes, certificate validity checks, and audit correlation all require synchronized time. Provide authenticated NTP or PTP within OT zones, and monitor drift.

#### Auditing and Accounting

Log at minimum:

- Successful and failed logins, logouts, lockouts
- Privilege and role changes
- Configuration and logic downloads, firmware updates
- Safety-related overrides and setpoint changes outside normal ranges
- Authorization denials

Forward logs to a central collector. Protect integrity with write-once storage or signing where feasible (IEC 62443-3-3 SR 2.8, SR 3.x).

---

### Threats and Attack Scenarios

| Threat | Description | Mitigations |
| --- | --- | --- |
| **Credential theft / reuse** | Stolen or shared passwords used on HMIs, VPNs, or jump hosts | MFA, unique accounts, PAM, rotation |
| **Default credentials** | Unchanged factory passwords on PLCs, switches, cameras | Commissioning checklists, scanning for defaults |
| **Replay attacks** | Capturing a valid command and re-sending it | Nonces, sequence numbers, session keys (SAv5, TLS) |
| **Man-in-the-middle** | Intercepting or modifying unauthenticated traffic | Mutual TLS, message signing, authenticated switching |
| **Privilege escalation** | Exploiting weak role boundaries or software flaws | Least privilege, patching, hardened roles, monitoring |
| **Lateral movement from IT** | Compromised enterprise identity used to pivot into OT | Separate OT identity, DMZ brokers, no credential reuse |
| **Insider misuse** | Authorized user performs harmful actions | SoD, dual approval, logging, anomaly detection |
| **Unauthorized logic download** | Malicious program change on a PLC | Role restriction, key switch in RUN position, program integrity checks, change control |
| **Rogue device connection** | Unknown device plugged into a switch port | 802.1X, port security, NAC, asset inventory |
| **Authentication server DoS** | Bringing down AAA to cause lockout or force fail-open | Redundant AAA, local fallback, rate limiting |

Real-world incidents involving stolen remote-access credentials and unauthenticated control protocols illustrate why identity controls are foundational.

---

### Implementation Roadmap

1. **Discover and classify:** inventory assets, identities, accounts, shared logins, and each device's authentication capabilities.
2. **Define policy:** adopt an access-control policy aligned with IEC 62443-2-1, including role definitions, SoD pairs, and account lifecycle.
3. **Segment first:** zones and conduits create the enforcement points where identity-aware controls apply.
4. **Centralize where possible:** deploy OT-resident AAA (TACACS+/RADIUS), directory, and PKI with redundancy.
5. **Secure remote access:** introduce a DMZ jump host or PAM with MFA and session recording.
6. **Harden endpoints and devices:** change defaults, enable device-level roles and protocol security (OPC UA, CIP Security, Modbus/TCP Security, SAv5) where supported.
7. **Introduce RBAC iteratively:** start with a small, validated role set per area, then refine.
8. **Monitor and audit:** centralize logs, alert on anomalies, and run periodic access recertification.
9. **Test failure modes:** simulate AAA outage, certificate expiry, and break-glass use during planned outages.
10. **Review and improve:** update roles, review exceptions, and track decommissioning of legacy exposures.

---

### Common Pitfalls

- Treating enterprise SSO as sufficient for OT without considering availability and blast radius.
- Enabling security features but leaving `Anonymous` or `SecurityPolicy None` endpoints active on OPC UA servers.
- Over-broad roles (everyone is an "Engineer") because role engineering was skipped.
- Shared operator accounts with no per-person accountability.
- Certificates expiring unnoticed and halting communications. Track expirations and automate renewal where possible.
- Account lockout policies that create operational outages.
- Ignoring service and machine accounts, which are often over-privileged and never rotated.
- Assuming network segmentation alone replaces authentication. Segmentation limits reach, but it does not identify who is acting.

---

### Quick Reference Checklist

- [ ] Unique identity per person, device, and service
- [ ] MFA for remote and privileged access
- [ ] OT-resident, redundant AAA with tested local fallback
- [ ] Vendor default credentials removed
- [ ] Roles defined per job function and zone, least privilege applied
- [ ] SoD constraints documented and enforced
- [ ] Protocol-level authentication enabled where supported
- [ ] PKI lifecycle and certificate expiry monitoring in place
- [ ] Time synchronization secured within OT zones
- [ ] Centralized logging of authentication and authorization events
- [ ] Periodic access recertification
- [ ] Break-glass procedure documented, sealed, alerting, and tested

---

**Conclusion**

Authentication establishes trust in identities, authorization limits what those identities can do, and RBAC makes that authorization scalable and auditable. In industrial networks, these controls must be implemented with attention to availability, safety, legacy constraints, and the layered nature of the Purdue architecture. Standards such as IEC 62443 (requirements and security levels), IEC 62351-8 (role definitions for power systems), and protocol-native mechanisms (OPC UA, CIP Security, Modbus/TCP Security, DNP3 SAv5) provide the building blocks. Success depends on pairing the technology with sound role engineering, resilient AAA architecture, strong credential management, and continuous auditing.

**Related Topics**

- IEC 62443 Zones, Conduits, and Security Levels
- Network Segmentation and the Industrial DMZ
- OPC UA Security: Certificates, Trust Lists, and Role Permissions
- CIP Security and EtherNet/IP Secure Communications
- DNP3 Secure Authentication (SAv5) Key Management
- Modbus/TCP Security and TLS Role Extensions
- Public Key Infrastructure for OT Environments (EST, SCEP, CMP)
- 802.1X, MAB, and Network Access Control in OT
- Privileged Access Management and Secure Remote Access for Vendors
- Attribute-Based Access Control and Zero Trust for Industrial Networks
- Security Logging, SIEM, and Anomaly Detection in OT
- Incident Response and Break-Glass Procedures for Control Systems