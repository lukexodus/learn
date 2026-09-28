## Secure Remote Access to Industrial Control Systems


### Overview

Secure remote access to industrial control systems addresses the specific architecture, controls, and operational practices required to safely allow engineers, operators, and third-party vendors to connect to OT systems from outside the plant network. Remote access is one of the most common and consequential attack vectors into OT environments, since it is deliberately designed to bridge the segmentation boundary that otherwise separates trusted internal control networks from external, less-trusted networks. Properly architected remote access reconciles a genuine and growing operational need—remote troubleshooting, vendor support, distributed engineering teams—with the security discipline required to avoid turning that convenience into an open door.

### Why Remote Access Is High-Risk

**Key Points**

- Remote access inherently creates a path from an external, less-trusted network (the internet, a vendor's corporate network) toward the OT environment, directly opposing the segmentation principle that otherwise minimizes such paths.
- Compromised remote access credentials, unpatched remote access software vulnerabilities, and persistently available (rather than on-demand) remote connections are consistently cited among the most common initial access vectors in documented OT security incidents.
- Vendor remote support connections are a particular concern because they involve credentials and access paths controlled partly by an external organization, whose own security practices may not align with the asset owner's standards, and whose access needs (troubleshooting, firmware updates) can require elevated privileges.

### Core Architectural Principle: Broker Through the IDMZ

**Key Points**

- Consistent with Industrial DMZ architecture, remote access connections should terminate at a jump host or remote access broker positioned within the IDMZ, rather than tunneling (via VPN or otherwise) directly into the OT network itself.
- This preserves the fundamental IDMZ principle that no direct network path exists between an external/enterprise network and the OT environment—remote access sessions are proxied through a controlled, monitored intermediary rather than granted direct network-layer connectivity into OT.
- The jump host itself becomes a natural point for session recording, multi-factor authentication enforcement, and centralized access logging, since all remote sessions must pass through this single controlled point rather than being distributed across many potential entry points.

```mermaid
flowchart LR
    EXT[Remote User / Vendor] -->|VPN + MFA| IDMZ[Jump Host in IDMZ]
    IDMZ -->|Brokered, Recorded Session| OT[OT Network / Target Device]
    EXT -.->|No Direct Path| OT
```

### Key Controls for Remote Access

**Key Points**

- **Multi-factor authentication (MFA)**: requiring a second authentication factor beyond a password substantially reduces the risk of compromised-credential-based access, and is broadly considered a baseline expectation for any remote access path into OT given the consequence of unauthorized access.
- **On-demand/time-limited access provisioning**: rather than leaving remote access persistently enabled, access is granted only for a specific, requested window of time (e.g., a maintenance activity or support ticket), and automatically revoked or expired afterward—this substantially reduces the window during which compromised or misused credentials could be exploited compared to always-available access.
- **Session recording and monitoring**: recording remote sessions (screen capture, command logging, or both) provides both a deterrent against misuse and a forensic record for investigation if an incident occurs, and allows real-time or after-the-fact review of exactly what actions were taken during a remote session.
- **Least-privilege access scoping**: remote users and vendors should be granted access only to the specific systems and functions required for their task, rather than broad network-level access to the entire OT environment—application-layer or jump-host-enforced scoping (limiting which target systems a given remote session can reach) is generally preferable to network-layer access alone.
- **Approval workflows**: significant remote access requests (particularly for vendor support or access to highly critical systems) often route through a documented approval process, ensuring accountability for who authorized a given access grant and why.

### Vendor and Third-Party Remote Access Considerations

**Key Points**

- Vendor remote access introduces additional considerations beyond internal employee remote access: the asset owner typically has less visibility into and control over the vendor's own endpoint security posture, meaning controls at the asset owner's boundary (jump host, MFA, session recording) become even more important as compensating measures.
- **Vendor-specific accounts, not shared credentials**: each vendor or vendor technician should ideally have distinct, individually attributable credentials rather than a shared generic vendor account, preserving accountability and enabling credentials to be revoked for a specific individual without affecting other legitimate vendor access.
- **Scheduled/pre-arranged access over persistent connections**: many organizations require vendor remote access to be scheduled and explicitly enabled for a specific support window, rather than maintaining an always-on VPN tunnel or remote access client permanently available to the vendor.
- **Contractual and policy alignment**: security requirements for vendor remote access (MFA support, logging capability, prohibited practices such as credential sharing) are increasingly formalized in vendor contracts and service agreements, reflecting that remote access security is as much a governance and procurement matter as a technical one.

### Technology Options for Remote Access

**Key Points**

| Technology | Description | Consideration |
| --- | --- | --- |
| Site-to-site IPsec VPN | Persistent encrypted tunnel between two networks | Suited to connecting a remote facility's network, not individual ad-hoc user sessions |
| SSL/TLS VPN (client-based) | Individual user tunnel, often with granular per-application access | Common for individual remote engineer/vendor access |
| Remote access broker/PAM platforms | Purpose-built platforms managing credential vaulting, session brokering, recording, and time-limited access | Increasingly preferred for OT given built-in session recording and least-privilege scoping features |
| Jump host / bastion host | A hardened intermediary server through which all remote sessions are proxied | Core architectural pattern regardless of which underlying connection technology is used |

**Key Points**

- **Privileged Access Management (PAM) platforms** adapted for OT use are increasingly deployed specifically to manage the credential vaulting, session brokering, approval workflow, and recording functions described above in an integrated platform, rather than assembling these capabilities from separate point tools.
- Regardless of the specific technology chosen, the underlying architectural principles (broker through the IDMZ, MFA, least privilege, session recording, on-demand provisioning) remain consistent and are more important than the specific product selected to implement them.

### Remote Access and Incident Response

**Key Points**

- Because remote access is a common initial access vector, incident response plans should specifically address remote-access-related scenarios (e.g., a compromised vendor credential, an unauthorized remote session detected), including the ability to rapidly disable specific remote access accounts or sessions without necessarily disrupting all remote access or the broader OT network.
- Remote access logs and session recordings are frequently among the first data sources reviewed during an OT security investigation, underscoring the value of maintaining comprehensive and readily accessible logging for this pathway specifically.

### Common Pitfalls

- Allowing VPN or remote access connections to tunnel directly into the OT network rather than terminating at an IDMZ jump host, undermining segmentation even when the connection itself is encrypted and authenticated.
- Leaving vendor or engineer remote access persistently enabled rather than provisioned on-demand, extending the exposure window well beyond actual operational need.
- Using shared generic credentials for vendor access, eliminating individual accountability and complicating credential revocation when a specific technician's access should end.
- Omitting multi-factor authentication on remote access paths, leaving password-only access as the sole barrier against a common and well-understood attack vector.
- Failing to record or log remote sessions in sufficient detail, leaving investigators without the forensic data needed to determine what actions were taken during a remote session after an incident occurs.

**Related Topics**

- Network Segmentation and Demilitarized Zone Architecture
- Industrial Firewalls, VPNs, and Unidirectional Gateways
- Threat Landscape for Operational Technology Networks
- Intrusion Detection and Anomaly Detection for OT Networks
- Vendor and Supply Chain Risk Management for Industrial Systems
- Incident Response Planning for Industrial Control Systems