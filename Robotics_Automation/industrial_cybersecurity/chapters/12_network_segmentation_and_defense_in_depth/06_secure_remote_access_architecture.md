## Secure Remote Access Architecture


Secure remote access architecture defines how operators, engineers, vendors, and integrators reach Industrial Control System (ICS) and Operational Technology (OT) assets from outside the plant network without creating an uncontrolled path into the control zone. It combines network segmentation, strong authentication, brokered sessions, monitoring, and policy so that every remote connection is authenticated, authorized, time-bound, and auditable.

### Why Remote Access Is a Primary ICS Attack Vector

Remote access paths bypass the physical perimeter of a plant. Historically, they have been exploited in real incidents:

- Compromised VPN credentials or exposed remote desktop services provide direct entry into OT networks.
- Third-party vendor connections (always-on modems, persistent site-to-site VPNs, remote support tools) frequently lack the same controls as employee access.
- Flat networks let a single compromised jump point reach PLCs, HMIs, and engineering workstations.
- Internet-exposed OT protocols (Modbus/TCP, EtherNet/IP, S7comm, DNP3) have no native authentication or encryption in their basic forms.

**Key Points**

- Remote access must never terminate directly inside the Control Zone (Purdue Level 0-3).
- Every session should pass through a controlled intermediary in a DMZ.
- Vendor and employee access should follow different policy tiers.
- Session recording, MFA, and least privilege are baseline expectations, not optional add-ons.

### Foundational Reference Models

#### Purdue Model and ISA/IEC 62443 Zones and Conduits

The Purdue Enterprise Reference Architecture partitions an industrial environment into levels:

| Level | Name | Typical Assets |
| --- | --- | --- |
| 0 | Physical Process | Sensors, actuators, drives |
| 1 | Basic Control | PLCs, RTUs, SIS controllers |
| 2 | Area Supervisory Control | HMIs, local SCADA clients |
| 3 | Site Operations | Historians, engineering workstations, patch servers |
| 3.5 | Industrial DMZ (IDMZ) | Jump hosts, remote access gateways, replicated historians |
| 4 | Site Business Planning | ERP, corporate services |
| 5 | Enterprise / Internet | Corporate WAN, cloud |

ISA/IEC 62443 formalizes this as **zones** (groups of assets with shared security requirements) and **conduits** (controlled communication paths between zones). Remote access is modeled as a conduit with a required Security Level target (SL-T). IEC 62443-3-3 system requirements (for example, SR 1.1 human user identification and authentication, SR 1.13 access via untrusted networks, and SR 2.1 authorization enforcement) directly apply to remote access design.

#### Defense in Depth Applied to Remote Access

Defense in depth places independent controls at each layer so that a single failure does not yield control-zone access:

1. **Perimeter layer:** Internet-facing firewalls, geo/IP restrictions, DDoS protection.
2. **Identity layer:** Federated identity, MFA, privileged access management (PAM).
3. **Network layer:** IDMZ, segmentation, protocol breaks, allow-list firewall rules.
4. **Host layer:** Hardened jump hosts, application allow-listing, EDR appropriate for OT.
5. **Session layer:** Brokered, recorded, time-limited sessions with approval workflows.
6. **Monitoring layer:** OT-aware IDS, log forwarding to SIEM, alerting on anomalous remote activity.

### Reference Architecture

The recommended pattern is a **brokered access model** terminating in the Industrial DMZ (Level 3.5). Remote users never connect directly to control-zone assets. They authenticate to a gateway in the IDMZ, which then originates a separate, policy-controlled session inward.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Secure Remote Access Reference Architecture (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Secure Remote Access Reference Architecture (svg_diagram)</text>
<rect x="20" y="50" width="860" height="90" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="30" y="70" font-weight="bold">Untrusted / Enterprise (Level 4-5)</text>
<rect x="50" y="85" width="150" height="40" fill="#fff" stroke="#374151" />
<text x="125" y="110" text-anchor="middle">Remote Engineer</text>
<rect x="260" y="85" width="150" height="40" fill="#fff" stroke="#374151" />
<text x="335" y="110" text-anchor="middle">Vendor Support</text>
<rect x="470" y="85" width="170" height="40" fill="#fff" stroke="#374151" />
<text x="555" y="110" text-anchor="middle">Corporate IdP + MFA</text>
<rect x="690" y="85" width="170" height="40" fill="#fff" stroke="#374151" />
<text x="775" y="110" text-anchor="middle">Enterprise SIEM</text>
<rect x="150" y="170" width="600" height="40" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="195" text-anchor="middle" font-weight="bold">Outer Firewall (Zero inbound to OT, TLS/IPsec terminated here)</text>
<rect x="20" y="230" width="860" height="140" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="30" y="250" font-weight="bold">Industrial DMZ (Level 3.5)</text>
<rect x="50" y="265" width="180" height="50" fill="#fff" stroke="#374151" />
<text x="140" y="287" text-anchor="middle">Remote Access Gateway</text>
<text x="140" y="304" text-anchor="middle" font-size="11">VPN / ZTNA broker</text>
<rect x="260" y="265" width="180" height="50" fill="#fff" stroke="#374151" />
<text x="350" y="287" text-anchor="middle">Jump Host / PAM</text>
<text x="350" y="304" text-anchor="middle" font-size="11">Session recording</text>
<rect x="470" y="265" width="180" height="50" fill="#fff" stroke="#374151" />
<text x="560" y="287" text-anchor="middle">File Transfer Broker</text>
<text x="560" y="304" text-anchor="middle" font-size="11">AV scan + hash check</text>
<rect x="680" y="265" width="180" height="50" fill="#fff" stroke="#374151" />
<text x="770" y="287" text-anchor="middle">Log / Syslog Collector</text>
<text x="770" y="304" text-anchor="middle" font-size="11">One-way to SIEM</text>
<text x="450" y="350" text-anchor="middle" font-size="12">Approval workflow + time-boxed access tokens issued here</text>
<rect x="150" y="390" width="600" height="40" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="415" text-anchor="middle" font-weight="bold">Inner Firewall (Allow-list: jump host to specific assets and ports only)</text>
<rect x="20" y="450" width="860" height="90" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="470" font-weight="bold">Control Zone (Levels 0-3)</text>
<rect x="50" y="485" width="180" height="40" fill="#fff" stroke="#374151" />
<text x="140" y="510" text-anchor="middle">Engineering Workstation</text>
<rect x="260" y="485" width="180" height="40" fill="#fff" stroke="#374151" />
<text x="350" y="510" text-anchor="middle">HMI / SCADA Server</text>
<rect x="470" y="485" width="180" height="40" fill="#fff" stroke="#374151" />
<text x="560" y="510" text-anchor="middle">PLC / RTU</text>
<rect x="680" y="485" width="180" height="40" fill="#fff" stroke="#374151" />
<text x="770" y="510" text-anchor="middle">Safety System (SIS)</text>
<line x1="125" y1="125" x2="125" y2="170" stroke="#111" stroke-width="2" />
<line x1="335" y1="125" x2="335" y2="170" stroke="#111" stroke-width="2" />
<line x1="450" y1="210" x2="140" y2="265" stroke="#111" stroke-width="2" />
<line x1="230" y1="290" x2="260" y2="290" stroke="#111" stroke-width="2" />
<line x1="350" y1="315" x2="350" y2="390" stroke="#111" stroke-width="2" />
<line x1="350" y1="430" x2="350" y2="485" stroke="#111" stroke-width="2" />
</svg>

### Core Architectural Components

#### Industrial DMZ (IDMZ)

The IDMZ is a dedicated network segment between the enterprise and control zones, bounded by two firewall policies (or a single firewall with three distinct interfaces). Design rules:

- **No direct traffic** passes between Level 4 and Levels 0-3; all flows terminate in the DMZ and are re-originated.
- Services in the DMZ (gateways, jump hosts, replication servers, patch staging) are hardened and monitored as high-value assets.
- Replicated data (for example, historian mirrors) flows outward so that business users never need inbound access to Level 3.

#### Remote Access Gateway

The gateway terminates the external connection and enforces first-line authentication. Common implementations:

- **IPsec or TLS VPN concentrator** for user-to-site access.
- **Zero Trust Network Access (ZTNA)** brokers using per-application, identity- and posture-aware tunnels.
- **Clientless HTML5 gateways** (for example, Apache Guacamole-style RDP/SSH/VNC proxies) that expose only rendered screens, not network reachability.

**Key Points**

- Prefer application-level access over network-level access. A VPN that drops a user onto a routable OT subnet grants far more than is needed.
- Gateways must be patched aggressively; VPN appliances are a recurring source of critical vulnerabilities.
- Disable split tunneling for administrative clients where feasible.

#### Jump Host (Bastion) and Privileged Access Management

The jump host is the single, monitored hop into the Control Zone. Hardening measures:

- Dedicated, non-domain-joined or tightly scoped OT-domain hosts.
- Application allow-listing; no email, browsing, or general-purpose software.
- Credential vaulting: users never see or type the target system passwords. The PAM platform injects credentials and rotates them after use.
- Just-in-time (JIT) account provisioning with automatic expiry.
- Full session recording (video and keystroke or command logging) with tamper-resistant storage.

#### Multi-Factor Authentication and Identity

- Require MFA at both the gateway and the PAM layer (for critical actions, step-up authentication).
- Prefer phishing-resistant factors such as FIDO2/WebAuthn hardware keys or certificate-based authentication over SMS or push-only approval.
- Use separate OT identity stores or realms; avoid reusing enterprise domain credentials directly on control-zone assets, so that an enterprise Active Directory compromise does not immediately translate into OT compromise.
- Apply role-based access control (RBAC) mapped to job function (operator view-only, engineer read/write, vendor scoped to a specific asset).

#### Secure File Transfer

Files (firmware, project files, patches) are a classic malware delivery path. Use a **broker in the DMZ**:

1. Upload lands in the DMZ staging area, not the control zone.
2. Multi-engine antimalware scan and hash verification against vendor-published values.
3. Human or workflow approval before promotion inward.
4. Logged transfer into the control zone via the inner firewall allow-list.

Removable media should be prohibited or routed through a dedicated scanning kiosk.

#### Unidirectional and Protocol-Break Techniques

- **Data diodes / unidirectional gateways** enforce outbound-only flow (for example, historian replication) and are appropriate for the highest-consequence zones. They cannot serve interactive remote access but protect the data-export path.
- **Protocol breaks** (RDP/SSH terminated at the jump host, then re-originated with a different protocol or session) prevent direct tunneling of attacker traffic through to control assets.

### Access Models Compared

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Direct VPN to OT | User tunnel lands on OT subnet | Simple | Broad reachability; lateral movement risk |
| VPN to IDMZ + jump host | Tunnel ends in DMZ; jump host reaches OT | Strong choke point | Requires jump host hardening and PAM |
| Clientless brokered access | Browser-based RDP/SSH proxy | No client footprint; no network-level access | Feature limits for some engineering tools |
| ZTNA / per-app access | Identity- and posture-based application tunnels | Fine-grained, least privilege | Vendor and OT-protocol support varies |
| Vendor persistent site-to-site | Always-on tunnel | Convenient | High risk; hard to audit; generally discouraged |
| Cellular/modem backdoors | Out-of-band direct dial | Sometimes needed for legacy | Bypasses all controls; must be inventoried and controlled |

### Vendor and Third-Party Access Governance

Third-party access deserves stricter policy than internal access:

- **Default deny, on-demand allow:** Vendor accounts are disabled until a ticketed, approved maintenance window opens.
- **Escorted or observed sessions:** Site staff can shadow or terminate sessions in real time.
- **Asset-scoped authorization:** A vendor supporting one PLC family should not see the entire network.
- **Contractual security requirements:** MFA, endpoint hygiene, notification obligations, and audit rights.
- **Session evidence:** Recordings retained per regulatory and incident-response requirements.

### Firewall Policy Design

Firewall rules at the inner boundary follow explicit allow-listing tied to specific source, destination, and port tuples. Example conceptual policy (values are illustrative):

```text
# Inner firewall: IDMZ -> Control Zone (default action: DENY + LOG)

ALLOW  src=JUMPHOST-01 (10.20.30.10)  dst=EWS-01   (10.10.10.21)  tcp/3389  # RDP to engineering WS
ALLOW  src=JUMPHOST-01 (10.20.30.10)  dst=HMI-01   (10.10.10.31)  tcp/3389
ALLOW  src=FTBROKER-01 (10.20.30.20)  dst=FILESRV  (10.10.10.50)  tcp/445   # Approved, scanned transfers only
ALLOW  src=SYSLOG-FWD  (10.20.30.30)  dst=OT-SYSLOG(10.10.10.60)  udp/514   # If logging inward-collected
DENY   any -> any  LOG                                         # Explicit final deny

# Outer firewall: Enterprise -> IDMZ
ALLOW  src=VPN-POOL (172.16.50.0/24)  dst=GATEWAY (10.20.30.5)   tcp/443
DENY   any -> any  LOG
```

**Key Points**

- Never allow direct enterprise-to-control-zone rules.
- Restrict administrative protocols (RDP, SSH, VNC) so that only the jump host can originate them inward.
- Log all denies and review them; denied connection attempts are early indicators of reconnaissance.

### Example: Hardened SSH Jump Host Configuration

The following illustrates a minimal, hardened bastion configuration using OpenSSH. Option availability and defaults can vary by OpenSSH version, so validate against the version deployed.

```bash
# /etc/ssh/sshd_config (jump host in IDMZ)
Protocol 2
Port 22
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AuthenticationMethods publickey,keyboard-interactive   # Key + MFA (PAM-backed TOTP or similar)
ChallengeResponseAuthentication yes
UsePAM yes
AllowGroups ot-remote-admins
MaxAuthTries 3
LoginGraceTime 30
ClientAliveInterval 300
ClientAliveCountMax 0
AllowAgentForwarding no
AllowTcpForwarding no          # Prevent using bastion as an arbitrary pivot
X11Forwarding no
PermitTunnel no
LogLevel VERBOSE
# Force command-audited sessions where appropriate:
# ForceCommand /usr/local/bin/audited-shell
```

Clients reach OT targets with `ProxyJump` so that the bastion is the only hop:

```bash
# ~/.ssh/config (client side)
Host ot-target-*
    ProxyJump jumphost.idmz.example
    User engineer01
    IdentityFile ~/.ssh/id_ed25519_sk    # FIDO2-resident key
```

**Output**

```text
$ ssh ot-target-plc-gw
Authenticated with publickey; verification code required:
Verification code: ******
[jumphost] Session 7f3a recorded -> /var/log/pam-sessions/2025-.../7f3a.rec
engineer01@plc-gw:~$
```

### Example: Just-in-Time Access Workflow

A typical JIT flow for vendor maintenance:

```
1. Vendor submits maintenance request (ticket) with asset list, window, and justification.
2. Plant OT owner reviews and approves; change record is linked.
3. PAM provisions a temporary account and grants scoped access at window start.
4. Vendor authenticates (MFA) to the gateway, then is brokered to the jump host.
5. Site staff optionally shadow the live session.
6. At window end (or on manual revoke), the account is disabled and credentials rotated.
7. Session recording and logs are archived and linked to the ticket.
```

Sequence representation:

```mermaid
sequenceDiagram
    participant V as Vendor
    participant T as Ticketing/Approval
    participant G as Remote Access Gateway
    participant P as PAM / Jump Host
    participant A as OT Asset
    participant S as SIEM

    V->>T: Submit maintenance request (assets, window)
    T->>T: OT owner approves, links change record
    T->>P: Provision JIT account (time-boxed)
    V->>G: Connect + MFA
    G->>P: Brokered session
    P->>A: Credential-injected session (allow-listed port)
    P->>S: Stream session logs and recording metadata
    Note over P,A: Site staff may shadow / terminate
    T->>P: Window expires -> revoke and rotate credentials
```

### Monitoring, Logging, and Detection

Effective remote-access security depends on visibility:

- **Authentication logs:** Gateway, IdP, and PAM events (successes, failures, MFA challenges, geolocation anomalies).
- **Session telemetry:** Start/stop times, source identity, target asset, commands or clipboard/file transfer events.
- **Network monitoring:** OT-aware IDS/NDR deployed at the IDMZ and control-zone boundary to detect unexpected protocol use, new device communication, and engineering-command activity (for example, unauthorized PLC program downloads).
- **Correlation rules (examples):**
  - Remote session outside an approved maintenance window.
  - Remote session that begins without a matching change ticket.
  - Multiple jump host sessions from a single identity to unrelated assets.
  - Firmware or logic download commands originating from a remote session.
- **Log integrity:** Forward logs off-host to write-once or restricted storage so that a compromised jump host cannot erase evidence.

### Endpoint Posture and Remote Client Requirements

Remote client devices are part of the attack surface:

- Enforce managed, patched, encrypted endpoints for administrative access.
- Use posture checks (OS patch level, EDR presence, disk encryption) before granting sessions; block or downgrade non-compliant devices.
- Avoid personal (BYOD) devices for privileged OT access.
- Consider dedicated privileged access workstations (PAWs) for engineers with write access.

### Resilience, Safety, and Operational Considerations

Industrial environments differ from IT environments in ways that shape remote access design:

- **Availability and safety first:** Security controls must not introduce latency or failure modes that impact real-time control. Remote access should generally be to supervisory and engineering layers, not in the real-time control loop.
- **Safety systems:** Safety Instrumented Systems (SIS) are typically kept on isolated networks, and remote write access to them should be prohibited or subject to the strictest procedural controls (often requiring physical key-switch or on-site presence).
- **Loss of connectivity:** Plants must operate safely without remote access; remote access is an enhancement, never a dependency for safe operation.
- **Emergency (break-glass) access:** Define a documented, audited emergency procedure, with credentials stored offline and every use triggering review.
- **Change management:** Remote engineering changes should follow the same management-of-change (MOC) process as on-site changes.
- **Legacy equipment:** Older assets may lack authentication or encryption; compensate with the jump host, protocol break, and firewall allow-listing rather than exposing them to remote sessions directly.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Remediation |
| --- | --- | --- |
| Internet-exposed RDP/VNC on HMIs | Direct compromise, brute force, exploitation | Remove exposure; require brokered access |
| Shared vendor accounts | No accountability | Named, per-person accounts with MFA |
| Always-on vendor tunnels | Persistent unmonitored path | JIT, on-demand enablement |
| Jump host joined to corporate AD with broad admin rights | Enterprise compromise pivots to OT | Separate OT identity realm, tiered admin |
| Dual-homed engineering workstations bridging IT and OT | Bypasses segmentation | Eliminate dual-homing; enforce via IDMZ |
| Unmonitored cellular routers/modems | Shadow backdoors | Asset discovery; policy and physical audits |
| Flat allow rules ("any" from jump host) | Lateral movement | Per-asset, per-port allow-lists |
| No session recording | No forensics, no deterrence | Mandatory PAM recording |

### Standards and Framework Alignment

- **IEC 62443-3-3 / 62443-2-1 / 62443-3-2:** System security requirements, security program requirements, and zone/conduit risk assessment.
- **NIST SP 800-82 Rev. 3:** Guide to OT Security, including remote access guidance and network architecture.
- **NIST SP 800-207:** Zero Trust Architecture principles applicable to ZTNA-based remote access.
- **NERC CIP-005:** Electronic security perimeters and interactive remote access requirements for the North American bulk electric system (for example, intermediate systems and multi-factor authentication for interactive remote access).
- **MITRE ATT&CK for ICS:** Techniques such as External Remote Services and Valid Accounts inform detection engineering and threat modeling for remote access.
- **CISA guidance:** Joint advisories on securing remote access and hardening OT environments.

Specific control numbering and requirement text vary by standard revision; consult the current published edition when mapping controls for compliance purposes.

### Implementation Checklist

1. Inventory all existing remote access paths (VPNs, modems, vendor tools, cloud connectors).
2. Define zones and conduits; designate remote access as a controlled conduit with a target Security Level.
3. Build or validate the IDMZ with dual-firewall (or equivalent) separation.
4. Deploy a gateway with MFA and, preferably, application-level (not network-level) access.
5. Deploy hardened jump hosts with PAM, credential vaulting, and session recording.
6. Implement the file transfer broker with malware scanning and approval gates.
7. Establish vendor governance: JIT access, scoped authorization, contractual requirements.
8. Enforce allow-list firewall policies at both boundaries; log all denies.
9. Integrate logs into the SIEM and add OT-aware detection rules.
10. Document emergency access and test failover; ensure safe operation without remote connectivity.
11. Conduct periodic access reviews, penetration tests, and tabletop exercises.

### Conclusion

A secure remote access architecture concentrates risk into a small number of hardened, monitored choke points in the Industrial DMZ rather than scattering access paths across the plant. Combining brokered sessions, strong multi-factor identity, just-in-time and least-privilege authorization, allow-listed firewalling, protocol breaks, and comprehensive session monitoring yields defense in depth aligned with IEC 62443 zone and conduit principles. Effectiveness ultimately depends on disciplined operations: keeping gateways patched, enforcing vendor governance, reviewing logs, and preserving the ability to run the process safely when remote access is unavailable.

**Related Topics**

- Industrial DMZ design patterns and firewall rule lifecycle management
- IEC 62443 zone and conduit risk assessment methodology
- Privileged Access Management (PAM) for OT environments
- Zero Trust Network Access (ZTNA) for industrial environments
- Data diodes and unidirectional security gateways
- OT network monitoring and anomaly detection (NDR/IDS)
- Vendor risk management and third-party access governance
- Secure file transfer and removable media control in OT
- NERC CIP-005 interactive remote access requirements
- Incident response for compromised remote access credentials