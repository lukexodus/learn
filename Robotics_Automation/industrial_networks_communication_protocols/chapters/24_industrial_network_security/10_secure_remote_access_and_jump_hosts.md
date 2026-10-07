## Secure Remote Access and Jump Hosts


### Overview

**Remote access** in an industrial context means reaching **operational technology (OT)** assets (PLCs, HMIs, SCADA servers, engineering workstations, network devices) from outside the local OT network: from corporate IT, from home, from a vendor's site, or from a cloud service. It is operationally valuable, since it supports on-call engineers, 24/7 plants, unmanned sites, and vendor troubleshooting. It is also one of the most frequently exploited entry points into industrial networks.

A **jump host** (also called a jump server, bastion host, or secure access gateway) is a hardened intermediary system that users must pass through to reach protected targets. It creates a single, controlled, well-monitored choke point where authentication, authorization, session control, and logging are enforced, instead of allowing direct connections from many places to many OT devices.

**Key Points**

- Remote access should **never expose OT devices directly** to the Internet or to the corporate network; sessions terminate in an **industrial DMZ** (a buffer network between IT and OT) and continue to OT only from a controlled jump host.
- A secure design combines **strong authentication (MFA), least privilege, time-limited approved sessions, protocol break, session recording, and a means for on-site staff to terminate access**.
- OT adds requirements that IT remote access rarely has: **safety, availability, real-time constraints, and coordination with plant operations**.
- Vendor and third-party access deserves its own controls: named accounts, just-in-time enablement, supervision, and no permanent always-on tunnels.
- A jump host is itself a high-value target; it must be hardened, monitored, and isolated from general-purpose IT services.

### Why Remote Access Is a Prime Attack Path

Typical weaknesses seen in OT remote access:

- Remote desktop or VNC services reachable from the Internet.
- Shared, long-lived, or default credentials, including vendor accounts reused across customers.
- VPN accounts without multifactor authentication, or VPN appliances with unpatched vulnerabilities.
- Split tunneling or dual-homed laptops that bridge an untrusted network and the OT network.
- Persistent vendor tunnels, modems, or cellular routers that bypass the corporate perimeter.
- Third-party remote-support tools installed on operator stations and left running.
- No recording or review of what remote users did.
- Remote users with more access than they need ("flat" access to the whole OT network).

Publicly reported incidents illustrate the pattern: a 2021 intrusion at a small water treatment facility involved remote-access software and an attempt to change chemical dosing levels, and the 2021 pipeline ransomware incident was reportedly initiated through a legacy VPN account without multifactor authentication. The 2015 Ukrainian grid attack reportedly involved attackers operating HMIs through remote-access tools. Details of such incidents vary by source, so treat them as examples of the class of risk rather than precise case studies.

### Design Principles

| Principle | Application to OT remote access |
| --- | --- |
| No direct inbound access | Internet and corporate users never connect straight to OT devices; they reach a DMZ-resident broker |
| Protocol break | The user's native session ends at the gateway; a new, controlled session connects onward to the target |
| Strong, phishing-resistant authentication | MFA on the VPN or access gateway and at the jump host; prefer hardware-backed or certificate-based methods |
| Least privilege and least functionality | Per-user, per-asset, per-protocol authorization; read-only access by default |
| Just-in-time, time-boxed access | Sessions are requested, approved, and expire automatically |
| Individual accountability | Unique identities; shared device accounts hidden behind individual sessions |
| Complete visibility | Recording, logging, and alerting on every session |
| Operator control | On-site staff approve control-capable sessions and can terminate any session immediately |
| Safe by design | Process safety does not depend on a remote connection staying up |
| Defense in depth | Network segmentation, host hardening, and monitoring around the jump host |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Secure Remote Access Path (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Secure Remote Access Path (svg_diagram)</text>
<rect x="20" y="110" width="110" height="80" fill="#dbe9f6" stroke="#2b5d8a" />
<text x="75" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Remote user</text>
<text x="75" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">or vendor</text>
<text x="75" y="178" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">managed device or VDI</text>
<line x1="130" y1="150" x2="170" y2="150" stroke="#555555" stroke-width="2" />
<polygon points="170,150 162,146 162,154" fill="#555555" />
<rect x="170" y="110" width="120" height="80" fill="#dbe9f6" stroke="#2b5d8a" />
<text x="230" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">VPN or ZTNA</text>
<text x="230" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">gateway</text>
<text x="230" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">MFA, posture check</text>
<rect x="300" y="90" width="10" height="120" fill="#c0392b" />
<text x="305" y="226" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#c0392b">IT-DMZ FW</text>
<rect x="325" y="60" width="170" height="180" fill="#fdebd0" stroke="#b9770e" stroke-dasharray="5,3" />
<text x="410" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Industrial DMZ</text>
<rect x="340" y="100" width="140" height="60" fill="#fff8e1" stroke="#b9770e" />
<text x="410" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Jump host / broker</text>
<text x="410" y="142" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">vault, approval, recording</text>
<rect x="340" y="176" width="140" height="44" fill="#fff8e1" stroke="#b9770e" />
<text x="410" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Log relay</text>
<text x="410" y="211" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">to SIEM</text>
<line x1="290" y1="130" x2="340" y2="130" stroke="#555555" stroke-width="2" />
<polygon points="340,130 332,126 332,134" fill="#555555" />
<line x1="480" y1="130" x2="550" y2="130" stroke="#555555" stroke-width="2" />
<polygon points="550,130 542,126 542,134" fill="#555555" />
<rect x="512" y="90" width="10" height="120" fill="#c0392b" />
<text x="517" y="226" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#c0392b">OT FW</text>
<rect x="550" y="80" width="150" height="160" fill="#e8f5e9" stroke="#2e7d32" />
<text x="625" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">OT zone</text>
<rect x="565" y="115" width="120" height="26" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Engineering WS</text>
<rect x="565" y="150" width="120" height="26" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="167" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HMI</text>
<rect x="565" y="185" width="120" height="26" fill="#ffffff" stroke="#2e7d32" />
<text x="625" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Network devices</text>
<text x="20" y="266" font-family="sans-serif" font-size="11" fill="#1a1a1a">Native protocols from the user's device end at the jump host (protocol break).</text>
<text x="20" y="282" font-family="sans-serif" font-size="11" fill="#1a1a1a">The jump host reaches only allow-listed OT targets and ports, and nothing in OT initiates sessions outward.</text>
<text x="20" y="298" font-family="sans-serif" font-size="11" fill="#1a1a1a">Sessions are approved, time-boxed, recorded, and can be terminated by the on-site operator.</text>
</svg>

**Common architecture patterns**

| Pattern | Description | Typical use |
| --- | --- | --- |
| VPN or zero-trust network access (ZTNA) to DMZ jump host | User authenticates to a gateway, then reaches a jump host in the industrial DMZ, which connects to OT targets | Employee and contractor access |
| Privileged access management (PAM) broker | A platform brokers sessions, injects vaulted credentials, enforces approval workflow, and records sessions | Organizations needing strong accountability and credential control |
| Vendor access enclave | Dedicated virtual desktop (VDI) or segment where vendors work, with just-in-time enablement and supervision | Third-party support |
| Two-tier jump (double jump) | An IT-side access gateway and a separate OT-side jump host with different credentials and identity domains | High-consequence sites that want an extra boundary |
| Out-of-band cellular with private connectivity | Remote sites use private cellular networks and tunnels that terminate at a hub in the DMZ | Unmanned or distant assets |
| Data-only (no remote access) | Monitoring data leaves through a one-way gateway, so remote viewers never touch control networks | When remote visibility, not remote control, is the need |

### Jump Host Design and Hardening

**Placement and isolation**

- Place the jump host in the **industrial DMZ** (or a dedicated OT-side access zone) with a firewall on each side.
- Keep it **out of the general corporate domain**, or use a separate, dedicated identity domain for OT administration, so that a compromise of corporate IT credentials does not directly grant access.
- Administer the jump host itself through a **separate management path**.

**Operating system and software**

- Minimal installation, a hardened configuration baseline, and application allow-listing.
- No email, no web browsing, and **no outbound Internet access**; patch from an internal staging server.
- Disk encryption, secure boot where available, and a time source shared with the logging infrastructure.
- Prefer **non-persistent or reverted sessions** (golden image) so malware does not persist between users.
- Endpoint protection compatible with the environment, plus host firewall rules restricting both inbound and outbound traffic.

**Session controls**

| Control | Purpose |
| --- | --- |
| Idle timeout and maximum session duration | Limit exposure from unattended or hijacked sessions |
| Concurrent session limits | Prevent credential sharing and abuse |
| View-only versus control mode | Default to observation; control requires explicit approval |
| Clipboard, drive, and printer redirection disabled by default | Prevent data and malware transfer through the remote desktop channel |
| Controlled file transfer through a scanned staging area | Allow necessary transfers without an open channel |
| Command or protocol restrictions | Allow-list commands for network devices or protocol functions where the broker supports it |
| Session recording (video and command or keystroke logs) | Accountability and investigation |
| Live shadowing and termination | Let on-site staff watch and stop sessions |

**Protocol choices**

- **RDP** with network-level authentication and TLS, restricted to the jump host and brokered onward.
- **SSH** with key or short-lived certificate authentication, ideally with MFA, for network devices and Linux systems.
- **VNC** is weak on its own; use only inside an authenticated, encrypted tunnel from the broker.
- **Clientless HTML5 gateways** keep native protocols off the user's device and allow centralized control.
- Avoid remote-support tools that initiate outbound connections to vendor clouds from OT hosts without governance.

**Credentials**

- Store device and service credentials in a **vault**; inject them into sessions so users never see or reuse them.
- Rotate credentials after each use or on a short schedule, especially for shared and default accounts.
- Where a device only supports a shared local account, wrap it behind individual identities at the broker.

**Network policy around the jump host**

| Flow | Policy |
| --- | --- |
| Remote users to VPN or ZTNA gateway | Allowed after authentication, with MFA |
| Gateway to jump host | Allowed on the specific session protocol only |
| Jump host to OT targets | Allow-list of specific targets and ports (for example RDP to engineering workstations, SSH to switches, HTTPS to device web interfaces) |
| OT to jump host or outward | Denied, except return traffic for established sessions |
| Jump host to Internet | Denied |
| Jump host to logging infrastructure | Allowed, outbound syslog or API |
| Corporate IT to OT directly | Denied |

### Authentication and Authorization

- **Multifactor authentication**: apply at the remote-access gateway and again at the jump host or broker where practical. Prefer phishing-resistant methods (FIDO2/WebAuthn hardware keys, smart cards with PKI certificates) over SMS codes; protect against "MFA fatigue" attacks by using number matching or hardware tokens rather than simple approve prompts.
- **Device posture**: allow only managed, patched devices, or provide a managed virtual desktop so unmanaged vendor laptops never touch the OT-facing path.
- **Role- and attribute-based access**: specify who may reach which assets, with which protocol, in which mode, and during which time.
- **Approval workflow**: tie each session to a change ticket and an approver (often an operations supervisor), and require explicit approval for control-capable sessions.
- **Just-in-time access**: grant access when needed and revoke it automatically; avoid standing privileges.
- **Break-glass procedures**: documented emergency access with after-the-fact review, kept separate from routine paths.

**Exposure window.** Standing access is a risk multiplier. If credential-compromise attempts arrive at an average rate of $\lambda$ per hour of exposure, the probability of at least one success over an exposure of $T$ hours can be modeled as:

$$P = 1 - e^{-\lambda T}$$

With an assumed $\lambda = 10^{-4}$ per hour, an always-on account ($T = 8760$ hours per year) gives $P \approx 58\%$, while access enabled for 40 hours per year gives $P \approx 0.4\%$. The numbers are illustrative assumptions, not measurements, but they show why just-in-time enablement sharply reduces exposure.

**Example: access-request decision logic**

```python
from datetime import datetime, timezone

POLICY = {
    "vendor-support": {"assets": {"hmi-01", "eng-ws-02"},
                       "max_minutes": 120, "mode": "view-only"},
    "ot-engineer":    {"assets": {"hmi-01", "eng-ws-02", "plc-gw-03"},
                       "max_minutes": 240, "mode": "control"},
}

def authorize(req, now):
    pol = POLICY.get(req["role"])
    if pol is None:
        return False, ["unknown role"]
    reasons = []
    if not req["mfa_ok"]:
        reasons.append("MFA not satisfied")
    if req["asset"] not in pol["assets"]:
        reasons.append("asset not permitted for role")
    if not req.get("ticket"):
        reasons.append("no change ticket")
    if not req["approved_by"]:
        reasons.append("no operator approval")
    if req["minutes"] > pol["max_minutes"]:
        reasons.append("duration exceeds limit")
    if req["mode"] == "control" and pol["mode"] != "control":
        reasons.append("control mode not permitted")
    if not (req["window_start"] <= now <= req["window_end"]):
        reasons.append("outside approved window")
    return (not reasons), reasons

now = datetime(2026, 10, 3, 10, 0, tzinfo=timezone.utc)
window = (datetime(2026, 10, 3, 9, 0, tzinfo=timezone.utc),
          datetime(2026, 10, 3, 11, 0, tzinfo=timezone.utc))

r1 = {"role": "vendor-support", "asset": "hmi-01", "mfa_ok": True,
      "ticket": "CHG-1042", "approved_by": "shift-supervisor",
      "minutes": 60, "mode": "view-only",
      "window_start": window[0], "window_end": window[1]}
r2 = {**r1, "asset": "plc-gw-03", "ticket": "", "approved_by": None,
      "minutes": 180, "mode": "control"}

print("r1", authorize(r1, now))
print("r2", authorize(r2, now))
```

**Output**

```text
r1 (True, [])
r2 (False, ['asset not permitted for role', 'no change ticket', 'no operator approval', 'duration exceeds limit', 'control mode not permitted'])
```

In practice, such decisions are made by the PAM platform or access broker, and the decision itself should be logged.

### Session Lifecycle

```mermaid
sequenceDiagram
    participant U as Remote user
    participant G as Access gateway
    participant B as Jump host or broker
    participant O as On-site operator
    participant T as OT target
    U->>G: Authenticate with MFA from managed device
    U->>B: Request session for asset, mode, and duration with ticket
    B->>O: Approval request
    O-->>B: Approve, view-only or control
    B->>T: Open brokered session with vaulted credentials
    B-->>U: Session starts and recording begins
    O->>B: Monitor live and terminate if needed
    B->>T: Close session at expiry or termination
    B->>B: Rotate credentials, archive recording, send logs to SIEM
```

### Secure Configuration Examples

**Example: SSH client configuration using a jump host**

```text
Host ot-jump
  HostName jump.dmz.example.net
  User jdoe
  IdentityFile ~/.ssh/id_ed25519
  CertificateFile ~/.ssh/id_ed25519-cert.pub
  IdentitiesOnly yes

Host switch-a1
  HostName 10.20.0.5
  User netadmin
  ProxyJump ot-jump
```

**Example: short-lived SSH certificate issuance by a certificate authority**

```text
ssh-keygen -s /secure/ca_key -I jdoe-20261003 -n jdoe -V +8h ~/.ssh/id_ed25519.pub
```

The certificate carries the user's principal name and expires in eight hours, so a stolen key is useful only briefly.

**Example: jump host `sshd_config` excerpt (OpenSSH; behavior depends on version and PAM setup)**

```text
PasswordAuthentication no
PubkeyAuthentication yes
AuthenticationMethods publickey,keyboard-interactive
PermitRootLogin no
TrustedUserCAKeys /etc/ssh/user_ca.pub
MaxAuthTries 3
LoginGraceTime 30
ClientAliveInterval 300
ClientAliveCountMax 2
AllowAgentForwarding no
X11Forwarding no
PermitTunnel no
LogLevel VERBOSE

Match Group ot-remote-admins
    AllowTcpForwarding yes
    PermitOpen 10.20.0.5:22 10.20.5.10:22
```

`AuthenticationMethods publickey,keyboard-interactive` requires a second factor to be configured through PAM. `PermitOpen` restricts which internal destinations the jump host will forward to, so a user cannot pivot to arbitrary OT addresses.

### Vendor and Third-Party Access

- **Contractual requirements**: security obligations for service providers (ISA/IEC 62443-2-4 describes requirements for industrial automation service providers), incident notification, and the right to audit.
- **Named individuals**: no shared vendor accounts; each engineer has an identity tied to a person and company.
- **Just-in-time enablement**: the vendor account or path is disabled by default and enabled per approved request.
- **Supervised sessions**: an internal employee observes, can terminate, and keeps the session within the approved scope.
- **Vendor devices**: provide a managed VDI or require scanned, managed endpoints; never connect vendor laptops directly to OT networks.
- **No standing tunnels**: remove permanent vendor VPNs, modems, and cellular routers, or place them under the same broker and approval model.
- **File exchange**: through a staging area with malware scanning and hash checks.
- **Offboarding**: revoke access when contracts end or personnel change, and review vendor access logs periodically.

### Remote Sites and Cellular Connectivity

- Use **outbound-initiated, authenticated, encrypted tunnels** (for example IPsec with certificate-based device authentication) from remote sites to a hub in the DMZ; avoid public IP addresses on site equipment.
- Prefer **private cellular connectivity** over public Internet exposure.
- Place a **site firewall** in front of controllers and disable unused services on routers and gateways.
- Inventory and eliminate **legacy dial-up modems** or place them behind an authenticated gateway with callback or equivalent controls.
- Keep remote-management interfaces of routers, RTUs, and gateways off the Internet and reachable only through the broker.

### Technology Options and Trade-offs

| Option | Strengths | OT considerations |
| --- | --- | --- |
| IPsec or SSL VPN | Mature, widely supported | VPN appliances have a history of vulnerabilities; keep patched; avoid split tunneling; terminate in the DMZ, not inside OT |
| Zero-trust network access (ZTNA) | Per-application access, identity and posture aware | Confirm support for OT protocols and on-premises brokering |
| RDP or SSH gateway | Simple, familiar | Needs hardening and per-session control; limited approval workflow by itself |
| PAM platform | Vaulting, approval, recording, rotation | Integration effort; ensure it supports required OT protocols and offline operation |
| VDI or virtual desktops | Isolates user devices, easy non-persistence | Resource planning and licensing; clipboard and file controls |
| Clientless HTML5 gateway | Keeps native protocols off user devices | Latency and feature limits for engineering tools |
| Vendor-supplied OT remote-access products | OT-aware features, sometimes integrated with plant systems | Evaluate their own security, update model, and cloud dependencies |
| Cloud-relayed remote-support tools | Easy to deploy | High risk if installed ad hoc on OT hosts; require governance and approvals |

### Safety and Operational Considerations

- **Remote control is a safety decision.** Require on-site operator awareness and approval for any session that can change process state, and coordinate over a separate communication channel such as a phone call.
- **Controller mode protection**: where PLCs offer RUN/PROGRAM/REMOTE modes or similar, use the REMOTE or PROGRAM settings only during approved maintenance, and keep devices in RUN otherwise.
- **Safety systems**: restrict remote access to safety instrumented systems far more tightly than to basic control, typically requiring on-site presence or a special procedure.
- **Session-loss behavior**: design so that the process stays safe if a remote session drops in the middle of a change; avoid remote tasks that leave equipment in an intermediate state.
- **Maintenance windows and change control**: schedule remote engineering work, record intent, and retain rollback options.
- **Emergency disconnect**: provide a clearly documented, easily operated method for on-site staff to cut remote access immediately, such as disabling the gateway interface or revoking the session in the broker.
- **Latency and usability**: remote HMIs over slow links can mislead operators; define which tasks are allowed remotely.

### Monitoring and Incident Response

**Detection ideas**

- Logins from new locations or at unusual hours.
- Repeated failed MFA attempts or unexpected push approvals.
- Sessions without a matching ticket or approval record.
- Access to assets outside a user's normal scope.
- Large file transfers or unusual command patterns.
- Concurrent sessions for the same identity.
- Jump host changes (new software, services, or accounts).

**Operational practices**

- Forward authentication, firewall, broker, and session logs to a SIEM, with accurate time synchronization.
- Store session recordings in tamper-resistant storage with retention aligned to policy.
- Review access periodically (who has it, who used it, who no longer needs it).
- Maintain an **incident playbook**: terminate sessions, revoke credentials, isolate the jump host, preserve recordings, and decide whether to sever the IT/OT conduit.
- Test the emergency disconnect and recovery steps in exercises.

### Standards and Guidance

- **NIST SP 800-82 Rev. 3** discusses remote access considerations for OT, including authentication, encryption, and DMZ-based architectures.
- **NIST SP 800-53 Rev. 5** includes remote access (AC-17), nonlocal maintenance (MA-4), multifactor authentication (IA-2 enhancements), and session audit (AU-14) controls.
- **NIST SP 800-46 Rev. 2** gives guidance on telework and remote access security; **NIST SP 800-63B** covers authenticator assurance.
- **ISA/IEC 62443-3-3** addresses access via untrusted networks (for example requirement SR 1.13) and related identification and authentication requirements; **62443-2-4** addresses service providers.
- National cybersecurity agencies have published guidance on securing remote access software and on VPN risks; consult current publications for your jurisdiction and sector.

### Worked Example: Vendor Troubleshooting of an HMI

**Scenario.** A packaging plant's HMI vendor needs to diagnose a display fault on a line HMI. Historically the vendor used a permanent VPN and a shared admin account.

**Redesign**

1. Remove the permanent VPN and shared account; disable the vendor's access path by default.
2. The vendor engineer logs a request with a ticket ID, requesting **view-only** access to `hmi-01` for 60 minutes.
3. The shift supervisor approves; the broker enables the session window.
4. The engineer authenticates with a hardware security key to the access gateway, enters the VDI, and is brokered to `hmi-01` using a vaulted credential they never see.
5. Clipboard and drive redirection are off; a diagnostic log file is requested through the scanned staging area.
6. The supervisor shadows the session on screen; the session ends automatically at 60 minutes, credentials rotate, and the recording is archived.
7. A follow-up change that requires a configuration write goes through a separate control-mode request with a maintenance window.

**Output**

| Aspect | Before | After |
| --- | --- | --- |
| Vendor entry path | Permanent VPN into OT | Brokered, time-boxed session through the DMZ |
| Credentials | Shared admin password | Individual identity, vaulted target credential, rotation after use |
| Visibility | None | Recorded, shadowed, logged to SIEM |
| Standing exposure | Always on | Roughly one hour per request |
| Operator control | None | Approval required, termination possible at any time |

### Common Pitfalls

- Leaving legacy VPNs, modems, or vendor tunnels in place "just in case."
- Terminating VPN users directly inside the OT network rather than in the DMZ.
- Joining the jump host to the corporate domain so that corporate credential theft equals OT access.
- Allowing clipboard, drive, and printer redirection by default, creating a covert data and malware channel.
- Treating MFA as sufficient while leaving broad, flat access behind it.
- Using SMS codes or simple push approvals that are vulnerable to interception or fatigue attacks.
- Giving the jump host internet access or general-purpose software.
- No procedure or practiced ability to cut remote access immediately.
- Unpatched VPN or gateway appliances exposed to the Internet.
- Skipping recording or never reviewing recordings and logs.
- Granting control-capable access when view-only would meet the need.
- Allowing remote users unrestricted forwarding through the jump host to any OT address.

**Conclusion**

Secure remote access to OT combines architecture (no direct exposure, a DMZ-resident jump host, protocol break), identity (MFA, individual accountability, vaulted credentials), least privilege (per-asset, time-boxed, view-only by default), operational control (operator approval and the ability to terminate), and thorough monitoring. Because the jump host concentrates access, it must be hardened and watched as closely as the systems behind it. Done well, remote access delivers its operational benefits without becoming the easiest path into the plant.

**Related Topics**

- Industrial DMZ architecture
- Network segmentation and zones and conduits
- Privileged access management for OT
- Multifactor authentication and phishing-resistant authenticators
- Vendor and supply-chain risk management for OT
- Industrial firewalls and deep packet inspection
- Unidirectional gateways and data diodes
- Certificate-based authentication and short-lived SSH certificates
- OT logging, SIEM integration, and session recording
- Incident response and emergency disconnect procedures for OT