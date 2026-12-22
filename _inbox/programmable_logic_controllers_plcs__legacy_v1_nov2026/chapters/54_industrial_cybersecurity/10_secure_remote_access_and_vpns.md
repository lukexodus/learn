## Secure Remote Access and VPNs


### Overview

**Remote access** is the ability for a person or system outside a facility's physical control network to view, operate, maintain, or program industrial equipment. A **Virtual Private Network (VPN)** is a technology that builds an encrypted, authenticated tunnel across an untrusted network such as the internet, so that traffic between two endpoints is protected from eavesdropping and tampering. A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that executes control logic in a deterministic scan cycle. PLCs and their supervisory systems are frequent remote-access targets because engineers, integrators, and equipment vendors need to support them from elsewhere.

Remote access is among the most heavily exploited paths into operational technology (OT). Stolen or reused credentials, internet-exposed remote desktop services, unpatched VPN appliances, and always-on vendor tunnels all give an adversary a way past perimeter defenses. A secure design therefore treats remote access as a **privileged, brokered, monitored, and time-bound service** rather than as a network extension into the control zone.

The core pattern recommended throughout industrial security guidance has four parts:

1. **Terminate** the remote connection in a controlled zone (typically an Industrial Demilitarized Zone, IDMZ), not inside the control network.
2. **Authenticate strongly** with multi-factor authentication and named accounts.
3. **Broker** access to specific targets through a jump host or remote access gateway that restricts protocols, records sessions, and enforces approval.
4. **Limit** access in time and scope, and be able to cut it off immediately.

**Key Points**

- A VPN protects the **transport**. It does not by itself restrict **what an authenticated user can do** once connected. Authorization, segmentation, and session control must be layered on top.
- Do not extend a VPN directly into the PLC network. Land remote users in the IDMZ and broker onward connections.
- Vendor and contractor access needs the strictest governance: disabled by default, enabled per session, approved, supervised or recorded, and removed afterward.
- Remote access must **never be required** for safe local operation. Local control and manual procedures must continue if remote access is cut.
- Product capabilities, supported cryptography, and failure behavior vary by vendor and version. Verify them against documentation and test before production use.

### Standards and Guidance Mapping

| Source | Relevant provisions (examples) |
| --- | --- |
| NIST SP 800-82 Rev. 3 | OT guidance on remote access, network architecture, and the OT overlay for SP 800-53 |
| NIST SP 800-53 Rev. 5 | AC-17 (remote access) and its enhancements for monitoring and control, encryption, managed access control points, and privileged commands; IA-2 (identification and authentication, including multi-factor for privileged access); MA-4 (nonlocal maintenance, including logging, approvals and notifications, and cryptographic protection); AU-2/AU-12 (audit events); AU-14 (session audit); SC-7 (boundary protection); SC-8 (transmission confidentiality and integrity); SC-12/SC-13 (key management and cryptography) |
| NIST SP 800-77 Rev. 1 | Guide to IPsec VPNs |
| NIST SP 800-52 Rev. 2 | Guidelines for TLS implementations |
| NIST SP 800-63B | Authentication and authenticator assurance levels |
| NIST SP 800-207 | Zero trust architecture concepts |
| ISA/IEC 62443-3-3 | System requirements, including access via untrusted networks (SR 1.13) and remote session termination (SR 2.6) |
| ISA/IEC 62443-2-4 | Security program requirements for industrial automation and control system service providers (relevant to vendor access) |
| FIPS 140-3 | Validation of cryptographic modules, required in some regulated environments |

Control identifiers are examples. Applicability depends on the system and the organization's obligations.

### Remote Access Use Cases

| Use case | Typical users | Typical targets | Risk level |
| --- | --- | --- | --- |
| Remote monitoring | Operations staff, management | Historian replica, dashboards in the DMZ | Lower (read-only, no control path) |
| On-call troubleshooting | Control engineers | HMI, SCADA client, engineering workstation | Medium to high |
| Remote engineering or programming | Control engineers, integrators | Engineering workstation, then PLC | High |
| Vendor support | Equipment vendors, OEMs | Specific vendor equipment or workstations | High (third-party identity, device, and conduct) |
| Site-to-site connectivity | Systems (SCADA master to remote RTUs or PLCs) | Distributed sites such as pump stations or substations | Medium to high (always-on, automated) |
| IIoT and cloud connectivity | Cloud services, edge gateways | Edge gateway or broker | Medium to high (outbound-only preferred) |
| Emergency access | Designated staff | Any approved target | High (break-glass) |

### Threats to Remote Access

| Threat | Description | Typical weakness |
| --- | --- | --- |
| Credential theft and reuse | Passwords phished, leaked, or guessed | Single-factor authentication, shared accounts |
| Exposed services | Remote desktop, web, or management interfaces reachable from the internet | Inbound port forwards, unmanaged routers |
| VPN or gateway vulnerabilities | Flaws in edge appliances allow takeover | Delayed patching, no monitoring |
| Compromised remote endpoint | Malware on a user's or vendor's laptop rides the tunnel into OT | Unmanaged or unpatched devices, split tunneling |
| Third-party compromise | Vendor environment breached | Always-on vendor connections, broad access |
| Session abuse | Valid session used for unauthorized changes | No recording, no approval, no scope limits |
| Bypass paths | Cellular modems or personal hotspots attached to control cabinets | Unmanaged devices, no inventory |
| Man-in-the-middle | Interception on weak or misconfigured tunnels | Weak cryptography, unverified certificates |
| Denial of service | Gateway or tunnel exhausted | No rate limiting or redundancy |
| Insider misuse | Legitimate user exceeds authority | Excessive privilege, no audit |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 400" width="940" height="400" role="img" aria-label="Secure remote access architecture">
<title>Secure Remote Access Architecture (svg_diagram)</title>
<text x="20" y="22" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Secure Remote Access Architecture (svg_diagram)</text>
<text x="30" y="48" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Encrypted tunnel (IPsec, TLS VPN, or WireGuard) with MFA</text>
<line x1="20" y1="54" x2="440" y2="54" stroke="#1e3a8a" stroke-width="2" stroke-dasharray="6,4" />
<rect x="20" y="70" width="130" height="90" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="85" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Remote engineer</text>
<text x="85" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">or vendor</text>
<text x="85" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Managed device</text>
<text x="85" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Named account</text>
<rect x="175" y="70" width="100" height="90" rx="30" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="225" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Internet</text>
<rect x="300" y="70" width="140" height="90" rx="6" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="370" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Perimeter</text>
<text x="370" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Firewall and VPN or</text>
<text x="370" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">ZTNA gateway</text>
<text x="370" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MFA, posture check</text>
<rect x="465" y="70" width="180" height="90" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="555" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Industrial DMZ</text>
<text x="555" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Remote access gateway</text>
<text x="555" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Jump host, approval</text>
<text x="555" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Recording, file scanning</text>
<rect x="655" y="70" width="16" height="90" fill="#dc2626" />
<text transform="translate(667,115) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#ffffff">FW</text>
<rect x="690" y="70" width="230" height="90" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="805" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">OT network</text>
<text x="805" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Engineering workstation, HMI</text>
<text x="805" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PLC cell zones</text>
<text x="805" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Per-target allow rules only</text>
<line x1="150" y1="115" x2="173" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="275" y1="115" x2="298" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="440" y1="115" x2="463" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="645" y1="115" x2="653" y2="115" stroke="#111111" stroke-width="1.5" />
<line x1="671" y1="115" x2="688" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr4)" />
<rect x="20" y="240" width="200" height="90" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="120" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Remote site</text>
<text x="120" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">RTU or PLC with local</text>
<text x="120" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">firewall and VPN endpoint</text>
<text x="120" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Site-to-site tunnel</text>
<polyline points="220,285 370,285 370,162" fill="none" stroke="#166534" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr4)" />
<text x="232" y="278" font-family="Arial, sans-serif" font-size="10" fill="#111111">Site-to-site VPN terminates at the perimeter</text>
<rect x="520" y="240" width="200" height="60" rx="6" fill="#ffffff" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="620" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Unmanaged cellular modem</text>
<text x="620" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">on a control panel</text>
<polyline points="720,270 805,270 805,162" fill="none" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr4r)" />
<line x1="770" y1="245" x2="790" y2="265" stroke="#b91c1c" stroke-width="3" />
<line x1="790" y1="245" x2="770" y2="265" stroke="#b91c1c" stroke-width="3" />
<text x="735" y="238" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#b91c1c">Bypass path: PROHIBITED</text>
<text x="20" y="362" font-family="Arial, sans-serif" font-size="11" fill="#111111">The tunnel ends at the perimeter. Users reach OT targets only through DMZ services that authenticate, approve, restrict, and record each session.</text>
<text x="20" y="380" font-family="Arial, sans-serif" font-size="11" fill="#111111">ZTNA = zero trust network access. FW = firewall. Unmanaged modems and personal hotspots create hidden conduits and must be inventoried and removed or managed.</text>
</svg>

### Architecture Patterns

| Pattern | Description | Strengths | Weaknesses | Use |
| --- | --- | --- | --- | --- |
| **VPN straight into OT network** | Remote client receives an address inside the control network | Simple | Remote endpoint becomes a trusted OT host; any compromise reaches PLCs | Avoid |
| **VPN to perimeter, then jump host in the IDMZ** | Tunnel ends in the DMZ; users open sessions to approved OT targets from a jump host | Clear choke point, restricted protocols, recording, no direct client-to-PLC path | Jump host must be hardened and monitored | Recommended baseline |
| **Privileged access management (PAM) or secure remote access platform** | Dedicated platform with approval workflows, credential vaulting, and session recording | Per-session approval, brokered credentials the user never sees, strong audit | Cost and operational integration | Recommended for vendor and high-risk access |
| **Zero trust network access (ZTNA) or clientless broker** | Identity-aware broker exposes individual applications; connectors make outbound-only connections from the site | No inbound firewall openings, per-application access, device posture checks | Dependence on a broker (often cloud); data residency and trust in the provider | Increasingly used; evaluate carefully for OT |
| **Site-to-site VPN** | Gateway-to-gateway tunnel between a central site and remote facilities | Always-on telemetry for geographically spread assets | Persistent trust path; remote site compromise reaches the center | Distributed SCADA, with tight firewalling at both ends |
| **Out-of-band cellular for emergencies** | Managed cellular path used only when primary links fail | Resilience | Often becomes a bypass if unmanaged | Allowed only as a managed, documented conduit |
| **Read-only monitoring via data diode** | One-way transfer to a replica | Strong assurance against inbound control | No remote operation | Monitoring-only use cases |

### VPN Technologies

| Technology | Characteristics | Authentication model | OT considerations |
| --- | --- | --- | --- |
| **IPsec with IKEv2** | Network-layer tunnels (ESP), widely supported by firewalls and routers | Certificates or pre-shared keys; can integrate with identity systems through extended authentication | Good for site-to-site; interoperability is mature; NAT traversal may be needed; overhead reduces MTU |
| **TLS VPN (SSL VPN, OpenVPN)** | Tunnels over TLS, often easy through firewalls | Certificates, username and password, MFA via gateway | Common for user remote access; gateway appliances are high-value targets and need prompt patching |
| **WireGuard** | Small, modern protocol using static public keys and modern primitives | Public-key peers; no built-in user identity or MFA | Efficient for site-to-site; user access requires an identity layer around it; key distribution and rotation must be managed |
| **SSH tunnels and bastion hosts** | Per-service forwarding over SSH | Keys, certificates, MFA through the bastion | Useful for administrators; unrestricted forwarding can bypass policy |
| **ZTNA connector** | Outbound-only application connectors with identity-aware policy | Identity provider with MFA and device posture | Reduces exposed inbound services; consider data paths and provider trust |

**Cryptographic guidance**

- Use current, well-reviewed protocols: IKEv2 for IPsec, TLS 1.2 or 1.3 for TLS-based VPNs. Disable obsolete versions and weak ciphers.
- Prefer authenticated encryption (for example AES-GCM or ChaCha20-Poly1305) and strong key exchange (elliptic-curve Diffie-Hellman or sufficiently large finite-field groups). Enable perfect forward secrecy.
- Validate certificates properly, and use a managed public key infrastructure with revocation for devices and users where feasible.
- Use FIPS 140-validated modules where regulation or policy requires them.
- Rotate keys and pre-shared secrets on a defined schedule and when staff or vendors change.
- [Inference] Cryptography that must stay confidential for many years may justify planning for post-quantum or hybrid key exchange as vendor support matures. Availability varies by product.

### Authentication, Authorization, and Session Control

**Authentication**

- Require **multi-factor authentication (MFA)** for every remote user. Prefer phishing-resistant factors (hardware security keys using FIDO2/WebAuthn, or certificate-based authentication) over SMS or one-time codes where possible.
- Use **named, individual accounts**. Avoid shared vendor logins.
- Authenticate the **device** as well as the user (device certificates, posture checks) so that an unmanaged laptop cannot connect with stolen credentials.
- Keep OT remote access identities **separate from corporate identities** where practical, so a compromise of the corporate directory does not automatically grant OT access.
- Maintain a documented **break-glass** procedure with sealed credentials, additional approval, and mandatory review after use.

**Authorization**

- Grant access to **specific targets and protocols**, for example RDP to one engineering workstation, not network-level access to a subnet.
- Apply **least privilege** and role-based access (read-only, operator, engineer).
- Use **time-bound access**: enable the account or session for a defined window and disable it afterward.
- Require **approval** linked to a change or work ticket. For high-risk systems, use two-person approval.
- For safety-relevant systems, require **on-site consent**: a local operator authorizes the connection and, for PLC changes, physically places the controller in the mode that permits changes (for example by turning a keyswitch) only for the approved window.

**Session controls at the gateway**

- Restrict permitted protocols (RDP, SSH, or approved web consoles) and disable risky features such as clipboard and drive redirection, unrestricted file transfer, and unauthenticated tunneling.
- Route file transfers through a **scanning and approval** step.
- Enforce session timeouts, idle limits, and concurrent session limits.
- **Record** sessions (video and, where supported, keystroke or command logs) and retain them according to policy.
- Provide the ability to **terminate** any session immediately.

### Endpoint and Network Hygiene

- Use **managed, patched, hardened** remote devices with endpoint protection and disk encryption. Prohibit personal devices for OT access.
- Disable **split tunneling** so remote clients cannot bridge the internet and the tunnel.
- Inspect vendor devices before first use, and prefer vendor use of provided virtual desktops or jump hosts instead of connecting their own laptops directly into OT.
- Keep VPN and gateway appliances **patched**, monitored, and managed from a protected management network. Edge devices are frequent targets and historically have had many vulnerabilities.
- Place gateways, jump hosts, and brokers in a dedicated zone with default-deny firewall rules in both directions.
- Remove or manage **cellular modems, hotspots, and "temporary" remote links** discovered on control panels.

### Engineering and PLC Programming Remotely

Remote programming deserves extra care because a logic download can change physical behavior.

- Run the engineering software **inside OT** on a hardened engineering workstation. Remote users connect to that workstation through the jump host. Do not tunnel the vendor programming protocol directly from a remote laptop to the PLC.
- Allow programming protocol traffic from the engineering workstation to the controller only during an approved change window.
- Keep the controller's **mode switch** in its most restrictive position (usually RUN) except during approved changes.
- Use an on-site observer for high-consequence changes.
- Compare running logic against an approved baseline before and after remote work, and restore the secure state when finished.
- Record the session and tie it to a change ticket.

### Vendor Access Governance

| Control | Practice |
| --- | --- |
| Contract and policy | Security requirements in contracts (MFA, device standards, incident notification, use of named staff) aligned with service provider security program expectations |
| Onboarding | Identity proofing, named accounts, training on site rules |
| Default state | Vendor accounts **disabled** until needed |
| Enablement | Per-session request, approval, defined target and time window |
| Supervision | On-site operator consent and, for critical systems, live supervision |
| Recording | All vendor sessions recorded and reviewable |
| Offboarding | Accounts removed at project end and on staff change; credentials rotated |
| Review | Periodic access reviews and audit of vendor activity |

**Exposure reduction from time-bounded access.** An always-on connection is exposed for the whole year, about 8,760 hours. If a vendor needs 24 sessions per year averaging 2 hours, the exposed time is $d_{\text{total}} = 24 \times 2 = 48$ hours:

$$\frac{d_{\text{total}}}{8760} = \frac{48}{8760} \approx 0.55\%$$

That is roughly 99% less time during which the remote path exists. [Inference] Exposure time is only one factor in risk, but shrinking the window reduces opportunities for credential misuse and unnoticed activity.

### Site-to-Site VPNs for Distributed Assets

Distributed SCADA systems often connect a control center to remote RTUs or PLCs over cellular, radio, or leased lines. Practical design points:

- Terminate site tunnels at the **perimeter or a dedicated VPN concentrator in the DMZ**, then forward only required flows through a firewall to the SCADA front end.
- Restrict each tunnel's **allowed networks** to the minimum (cryptographic routing lists and firewall rules).
- Treat each remote site as its own **zone** with a local firewall. Do not let one site reach another through the hub.
- Prefer **hub-and-spoke** topology with inspection at the hub over meshes between sites.
- Manage keys and certificates per site, and have a revocation and rotation procedure.
- Monitor tunnel state and alert on unexpected peers or traffic.

**Tunnel overhead and MTU.** Each tunnel adds header overhead $O_{\text{tunnel}}$, so the effective payload size is:

$$\text{MTU}_{\text{effective}} = \text{MTU}_{\text{link}} - O_{\text{tunnel}}$$

For a link MTU of 1500 bytes and a tunnel overhead of about 60 bytes (typical for WireGuard over IPv4; IPsec overhead depends on mode and algorithms), the effective MTU is about 1440 bytes. Set the tunnel MTU explicitly and test large frames, because fragmentation or blocked ICMP can silently break some industrial protocols.

**Polling latency budget.** If a SCADA master polls $N$ outstations sequentially, with round-trip time $RTT$ and processing time $t_{\text{proc}}$ per poll, the minimum poll cycle is:

$$T_{\text{poll}} \ge N \cdot (RTT + t_{\text{proc}})$$

For $N = 40$, $RTT = 300$ ms over cellular, and $t_{\text{proc}} = 50$ ms, $T_{\text{poll}} \ge 40 \times 0.35 = 14$ s. Added VPN latency lengthens this budget, so check it against process requirements, or poll in parallel.

**Example: WireGuard site-to-site configuration**

WireGuard authenticates peers by static public keys and has no built-in user identity or MFA. It suits fixed gateway-to-gateway links, not individual human users unless an identity-aware layer sits in front. Generate keys with `wg genkey` and `wg pubkey`, keep private keys out of repositories, and rotate them on a schedule.

Central concentrator in the DMZ (`wg0.conf`):

```text
[Interface]
Address    = 10.200.0.1/24
ListenPort = 51820
PrivateKey = <concentrator-private-key>

# Remote site: Pump Station 7 (RTU network 10.50.7.0/24)
[Peer]
PublicKey    = <site7-public-key>
PresharedKey = <site7-preshared-key>
AllowedIPs   = 10.200.0.7/32, 10.50.7.0/24
```

Remote site gateway:

```text
[Interface]
Address    = 10.200.0.7/24
PrivateKey = <site7-private-key>

[Peer]
PublicKey           = <concentrator-public-key>
PresharedKey        = <site7-preshared-key>
Endpoint            = vpn.example.com:51820
AllowedIPs          = 10.200.0.1/32, 10.2.0.40/32
PersistentKeepalive = 25
```

Here `AllowedIPs` on the site gateway lists only the concentrator and the SCADA front-end host, so the tunnel cannot be used to reach other networks. Firewall rules on the concentrator then enforce which flows are allowed through it.

```text
table inet vpn_fw {
    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state invalid drop
        ct state established,related accept

        # SCADA front end (DMZ) polls RTUs at the remote site: DNP3 as an example
        iifname "eth_dmz" oifname "wg0" ip saddr 10.2.0.40 ip daddr 10.50.7.0/24 tcp dport 20000 accept

        # Everything else: rate-limited log, then default drop
        limit rate 10/minute log prefix "VPN-DROP "
    }
}
```

Interface names, addresses, and the DNP3 port are placeholders. Adapt them to the environment and the protocol in use.

### Approval and Session Workflow

```mermaid
sequenceDiagram
    participant V as Vendor engineer
    participant G as Remote access gateway in IDMZ
    participant A as Site operations approver
    participant O as On-site operator
    participant T as Engineering workstation in OT
    V->>G: Authenticate with MFA from managed device
    V->>G: Request access to target with ticket and time window
    G->>A: Notify and request approval
    A-->>G: Approve for 2 hours
    G->>O: Request on-site consent for controller changes
    O-->>G: Consent and set controller mode for the window
    G->>T: Open recorded session from jump host
    T-->>V: Session proxied with restricted features
    Note over G,T: Session recorded and logged
    V->>G: End session or window expires
    G->>T: Terminate session
    O->>O: Restore controller to RUN and verify baseline
    G->>G: Disable access and archive recording
```

### Logging, Monitoring, and Response

**What to log**

| Source | Events |
| --- | --- |
| VPN or ZTNA gateway | Authentication success and failure, MFA events, source address, device posture result, tunnel up/down |
| Remote access gateway or PAM | Approval, session start and end, target, user, duration, recordings, file transfers |
| Firewalls | Allowed and denied flows through the DMZ boundaries, attempts to bypass the broker |
| Jump host and engineering workstation | Logons, process execution, software changes |
| Controllers and network monitoring | Mode changes, logic downloads, firmware changes |
| Physical access | Cabinet and room access, keyswitch events if monitored |

**Alerts to consider**

- Remote login outside approved hours or from unusual locations, or by an account that should be disabled.
- Failed MFA bursts, impossible travel, or simultaneous sessions for one user.
- Remote session without a matching ticket or approval.
- New tunnel peer or unexpected network in a tunnel.
- Programming or CPU-stop commands during a session not flagged as a change.
- Direct traffic between the internet or enterprise and OT that does not pass the DMZ.
- Appearance of a new cellular or unmanaged device on the control network.

**Emergency disconnect.** Maintain a tested way to cut all remote access quickly (disable the gateway, block the tunnel at the firewall, or physically disconnect the uplink), with defined authority for who may do it and an operations procedure to continue safely in local mode.

```mermaid
flowchart TD
    A["Alert: suspected remote access compromise"] --> B["Notify operations and security leads"]
    B --> C["Terminate active remote sessions and disable affected accounts"]
    C --> D{"Process stable in local mode?"}
    D -- No --> E["Switch to manual or safe operating procedure"]
    D -- Yes --> F["Preserve logs, recordings, and gateway state"]
    E --> F
    F --> G["Block suspect source addresses and revoke certificates or keys"]
    G --> H["Review controller logic and configuration against baseline"]
    H --> I{"Unauthorized change found?"}
    I -- Yes --> J["Restore verified logic from offline backup"]
    I -- No --> K["Continue investigation of lateral movement"]
    J --> K
    K --> L["Rotate credentials, patch gateway, and restore access in stages"]
```

### Practical Example: Auditing Remote Access Accounts and Sessions

This script reviews exported remote access accounts and session records for common weaknesses: accounts without MFA, external accounts without expiry, expired but enabled accounts, wildcard target access, long-inactive accounts, and sessions with no ticket, no recording, out-of-hours start, excessive duration, or an unauthorized target. Field names are placeholders for data exported from a gateway or PAM platform.

```python
#!/usr/bin/env python3
"""Audit remote access accounts and sessions from an exported JSON file."""
import json
import sys
from datetime import date, datetime

MAX_SESSION_HOURS = 4
INACTIVE_DAYS = 90
BUSINESS_HOURS = (6, 20)          # approved start hours: 06:00 to 19:59
SEV = {"HIGH": 0, "MED": 1, "LOW": 2}


def audit_accounts(accounts: list, today: date) -> list:
    results = []
    for a in accounts:
        if not a["enabled"]:
            continue
        findings = []
        if not a["mfa"]:
            findings.append(("HIGH", "MFA not enforced"))
        expires = a.get("expires")
        if expires is None and a["type"] in ("vendor", "contractor"):
            findings.append(("HIGH", "external account has no expiry"))
        if expires is not None and date.fromisoformat(expires) < today:
            findings.append(("HIGH", f"expired {expires} but still enabled"))
        if "*" in a["allowed_targets"]:
            findings.append(("HIGH", "wildcard target access"))
        idle = (today - date.fromisoformat(a["last_login"])).days
        if idle > INACTIVE_DAYS:
            findings.append(("MED", f"inactive {idle} days but still enabled"))
        results.append((a["user"], sorted(findings, key=lambda f: SEV[f[0]])))
    return results


def audit_sessions(sessions: list, accounts: list) -> list:
    by_user = {a["user"]: a for a in accounts}
    results = []
    for s in sessions:
        start = datetime.fromisoformat(s["start"])
        end = datetime.fromisoformat(s["end"])
        hours = (end - start).total_seconds() / 3600
        findings = []
        if not s.get("ticket"):
            findings.append(("HIGH", "no approved ticket"))
        acct = by_user.get(s["user"])
        permitted = acct and ("*" in acct["allowed_targets"] or s["target"] in acct["allowed_targets"])
        if not permitted:
            findings.append(("HIGH", f"target {s['target']} not permitted for user"))
        if not s.get("recorded"):
            findings.append(("MED", "session not recorded"))
        if hours > MAX_SESSION_HOURS:
            findings.append(("MED", f"duration {hours:.1f} h exceeds {MAX_SESSION_HOURS} h"))
        if not (BUSINESS_HOURS[0] <= start.hour < BUSINESS_HOURS[1]) and not s.get("emergency"):
            findings.append(("MED", "started outside approved hours"))
        label = f"{s['user']} -> {s['target']} ({s['start']})"
        results.append((label, sorted(findings, key=lambda f: SEV[f[0]])))
    return results


def report(title: str, results: list, totals: dict) -> None:
    print(title)
    for label, findings in results:
        if not findings:
            print(f"{label}: OK")
            continue
        print(f"{label}:")
        for sev, msg in findings:
            print(f"  {sev:<4} {msg}")
            totals[sev] += 1


def main(path: str, ref_date: str) -> int:
    with open(path) as f:
        data = json.load(f)
    today = date.fromisoformat(ref_date)
    totals = {"HIGH": 0, "MED": 0, "LOW": 0}
    report("ACCOUNTS", audit_accounts(data["accounts"], today), totals)
    report("SESSIONS", audit_sessions(data["sessions"], data["accounts"]), totals)
    print("SUMMARY: " + " ".join(f"{k}={v}" for k, v in totals.items()))
    return 1 if totals["HIGH"] else 0


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        print("usage: remote_access_audit.py <export.json> [YYYY-MM-DD]")
        sys.exit(2)
    sys.exit(main(sys.argv[1], sys.argv[2] if len(sys.argv) == 3 else date.today().isoformat()))
```

**Example**

Input `export.json`:

```text
{
 "accounts": [
  {"user":"jdoe","type":"employee","mfa":true,"enabled":true,"expires":null,
   "last_login":"2026-11-10","allowed_targets":["EWS-01","HMI-02"]},
  {"user":"vendorx","type":"vendor","mfa":true,"enabled":true,"expires":null,
   "last_login":"2026-10-02","allowed_targets":["EWS-01"]},
  {"user":"svc_legacy","type":"contractor","mfa":false,"enabled":true,"expires":"2026-06-30",
   "last_login":"2026-05-20","allowed_targets":["*"]}
 ],
 "sessions": [
  {"user":"jdoe","target":"EWS-01","start":"2026-11-17T09:05","end":"2026-11-17T10:20",
   "ticket":"CHG-1042","recorded":true},
  {"user":"vendorx","target":"EWS-01","start":"2026-11-16T23:10","end":"2026-11-17T04:30",
   "ticket":"","recorded":false},
  {"user":"jdoe","target":"PLC-A1","start":"2026-11-17T13:00","end":"2026-11-17T13:30",
   "ticket":"CHG-1050","recorded":true}
 ]
}
```

Run with reference date `2026-11-18`.

**Output**

```text
ACCOUNTS
jdoe: OK
vendorx:
  HIGH external account has no expiry
svc_legacy:
  HIGH MFA not enforced
  HIGH expired 2026-06-30 but still enabled
  HIGH wildcard target access
  MED  inactive 182 days but still enabled
SESSIONS
jdoe -> EWS-01 (2026-11-17T09:05): OK
vendorx -> EWS-01 (2026-11-16T23:10):
  HIGH no approved ticket
  MED  session not recorded
  MED  duration 5.3 h exceeds 4 h
  MED  started outside approved hours
jdoe -> PLC-A1 (2026-11-17T13:00):
  HIGH target PLC-A1 not permitted for user
SUMMARY: HIGH=6 MED=4 LOW=0
```

The last session is notable: a direct connection to a PLC outside the permitted target list suggests that either access was granted informally or the broker is not enforcing scope. The script reviews exported records only, so it depends on the completeness and accuracy of those logs.

### Security Requirements Checklist

| Area | Requirement |
| --- | --- |
| Architecture | Tunnels terminate in the DMZ or perimeter; no direct remote-to-PLC path; no inbound internet exposure of OT services |
| Authentication | MFA for all users; phishing-resistant factors where possible; named accounts; device authentication |
| Authorization | Per-target, per-protocol, role-based, time-bound access with ticket-linked approval |
| Session control | Recorded, restricted features, scanned file transfers, timeouts, instant termination |
| Cryptography | Current protocols and ciphers; managed certificates and keys; FIPS-validated modules where required |
| Endpoints | Managed, patched, hardened devices; no split tunneling; vendor device controls |
| Third parties | Contractual requirements, disabled by default, supervised sessions, offboarding |
| Monitoring | Central logs, alerts on anomalies and policy violations, correlation with change records |
| Resilience | Redundant gateways; local operation independent of remote access; tested emergency disconnect |
| Physical and safety | On-site consent and keyswitch discipline for controller changes; observer for high-risk work |
| Governance | Documented policy, periodic access reviews, exception tracking with owners and expiry |

### Testing and Validation

- Confirm from outside that **no OT service is reachable directly** from the internet or enterprise network (authorized tests only).
- Test that a remote user **cannot reach** targets outside the approved list and that blocked protocols stay blocked.
- Verify that session recordings and logs are complete and that time stamps are synchronized.
- Exercise **failover** of the gateway and the emergency disconnect during a maintenance window.
- Test with expired or revoked certificates, disabled accounts, and failed MFA to confirm that access is denied.
- Validate **MTU and polling behavior** over tunnels before go-live for site-to-site links.
- Review the gateway's patch status and exposed management interfaces regularly.
- Include remote access compromise scenarios in incident response tabletop exercises.

### Implementation Roadmap

| Phase | Actions |
| --- | --- |
| 1. Discover | Inventory all remote paths: VPNs, modems, vendor tunnels, remote desktop, cloud connectors |
| 2. Consolidate | Remove or consolidate paths onto a single managed gateway; close inbound exposures |
| 3. Strengthen identity | Enforce MFA, named accounts, device certificates, and separate OT identities |
| 4. Broker access | Deploy the jump host or PAM platform in the IDMZ, with recording and approval |
| 5. Govern vendors | Disable by default, session-based enablement, contractual requirements |
| 6. Harden site-to-site | Restrict tunnels, per-site zones, key management |
| 7. Monitor and drill | Centralize logs, tune alerts, test emergency disconnect and response |
| 8. Review | Periodic access reviews, exception review, technology refresh |

### Common Pitfalls

- A VPN that drops remote users onto the same network as PLCs, giving them broad reach.
- Single-factor authentication or shared vendor accounts.
- Always-on vendor tunnels that nobody reviews.
- Unpatched VPN appliances and exposed management interfaces.
- Split tunneling and unmanaged endpoints.
- Cellular routers and hotspots on panels that bypass the DMZ.
- No session recording, so incidents cannot be reconstructed.
- Remote access that is required to operate the process, leaving no local fallback.
- Weak cryptographic settings or unverified certificates left from initial setup.
- Using WireGuard or a similar peer-key tunnel for individual human users with no identity or MFA layer.
- Ignoring latency and MTU, causing intermittent protocol failures that tempt staff to weaken controls.
- Exceptions that never expire.

**Conclusion**

Secure remote access to industrial systems depends less on any one VPN product and more on architecture and governance: terminate tunnels in a controlled zone, authenticate users and devices strongly, broker each session to specific targets, limit access in time and scope, record activity, and keep the process able to run safely without remote access. Site-to-site links need the same discipline, with restricted tunnels and per-site zoning. Cryptographic choices, product features, and failure behavior vary, so designs should be validated in test environments and revisited as vulnerabilities and standards evolve.

**Related Topics**

- Industrial DMZ and firewall policy
- Purdue Model and zone segmentation
- Defense in depth for industrial control systems
- PLC hardening and access control
- Privileged access management and session recording for OT
- Zero trust network access in industrial environments
- IPsec, TLS, and WireGuard design for OT networks
- Multi-factor authentication and phishing-resistant authenticators
- Vendor and third-party risk management for industrial systems (ISA/IEC 62443-2-4)
- Securing cellular and radio links for SCADA
- OT incident response for remote access compromise
- Engineering workstation hardening and change windows for PLC programming