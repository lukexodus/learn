## Physical Access Control Integration


### Purpose and Scope

Physical access control integration (PACS integration) is the practice of connecting the systems that govern **physical entry** (badge readers, controllers, locks, turnstiles, biometric terminals, visitor management) with the systems that govern **logical identity and access** (directory services, identity governance, privileged access management, OT network access controls, and security monitoring). In industrial environments, this convergence closes a gap where an individual may be authorized in one domain (for example, a badge granting entry to a control room) yet unmanaged or over-privileged in another (for example, a stale Active Directory account or a shared HMI login).

Key drivers in Industrial Cybersecurity:

- **Safety and process integrity:** Unauthorized physical presence near PLCs, RTUs, safety instrumented systems (SIS), and engineering workstations can bypass every network control. Physical access to a controller's mode switch, serial console, or USB port is often equivalent to full compromise.
- **Regulatory alignment:** IEC 62443-2-1 (security program requirements) and IEC 62443-3-3 (system requirements, including physical and environmental security foundations), NERC CIP-006 (Physical Security of BES Cyber Systems), NIST SP 800-82 Rev. 3 (physical access controls for OT), and NIST SP 800-53 (PE control family) all mandate documented, auditable physical access.
- **Identity lifecycle consistency:** Joiner-mover-leaver events must revoke badge, network, and application access in a coordinated way.
- **Contractor and vendor volume:** OT sites host many transient personnel (maintenance contractors, OEM field engineers, integrators) who need time-bound, escorted, area-specific access.

**Key Points**

- Physical access is a **security boundary** in the Purdue-model sense: it protects Levels 0 to 3 assets that often lack strong authentication themselves.
- Integration is about **shared identity, shared policy, and shared telemetry**, not simply sharing a badge.
- OT-specific constraints (availability, safety, legacy hardware, air-gapped or intermittently connected sites, fail-safe vs. fail-secure life-safety requirements) shape every design decision.

### Core Components

| Component | Function | OT Relevance |
| --- | --- | --- |
| Credential (card, mobile credential, biometric, PIN) | Proves identity at the door | Multi-factor at high-criticality areas (control room, SIS cabinets) |
| Reader | Reads credential, forwards data to controller | Wiegand (legacy, unencrypted), OSDP v2 (encrypted, supervised) |
| Access controller (panel) | Makes local allow/deny decisions using cached rules | Must keep operating during WAN or IT-network loss |
| PACS server / management software | Enrolls credentials, defines access levels, stores audit logs | Should be segmented and hardened like any Level 3/3.5 or IT-DMZ server |
| Electrified locking hardware | Strike, maglock, electrified handle | Fail-safe/fail-secure selection driven by life-safety and process needs |
| Door position and request-to-exit sensors | Detect forced or held-open doors | Feed alarms to SIEM/SOC |
| Visitor management system | Pre-registration, badge issuance, escort tracking | Contractor onboarding workflows |
| Video surveillance (VMS) | Visual verification and forensics | Correlated with badge events |
| Identity provider / directory | Authoritative identity store (e.g., AD, Entra ID) | Source of truth for joiner-mover-leaver |
| Identity governance and administration (IGA) | Automates access provisioning and certification | Drives PACS access-level assignment |
| SIEM / SOC tooling | Correlates physical and cyber events | Detects converged-threat patterns |

### Integration Architecture

Physical access control integration typically follows a layered pattern in which the PACS lives in a dedicated security zone and exchanges data with IT identity systems through controlled conduits (IEC 62443 terminology for zones and conduits).

===

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PACS and OT Identity Integration Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="560" fill="#ffffff" stroke="#333333" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold">PACS and OT Identity Integration Architecture (svg_diagram)</text>
<rect x="20" y="45" width="860" height="110" fill="#eef4fb" stroke="#4a6fa5" stroke-dasharray="6,3" />
<text x="30" y="62" font-weight="bold" fill="#2c4a75">Enterprise IT Zone</text>
<rect x="40" y="75" width="170" height="60" fill="#ffffff" stroke="#2c4a75" />
<text x="125" y="100" text-anchor="middle">HR System</text>
<text x="125" y="118" text-anchor="middle">(Authoritative Source)</text>
<rect x="250" y="75" width="170" height="60" fill="#ffffff" stroke="#2c4a75" />
<text x="335" y="100" text-anchor="middle">Directory / IdP</text>
<text x="335" y="118" text-anchor="middle">(AD / Entra ID)</text>
<rect x="460" y="75" width="170" height="60" fill="#ffffff" stroke="#2c4a75" />
<text x="545" y="100" text-anchor="middle">IGA Platform</text>
<text x="545" y="118" text-anchor="middle">(Joiner/Mover/Leaver)</text>
<rect x="670" y="75" width="190" height="60" fill="#ffffff" stroke="#2c4a75" />
<text x="765" y="100" text-anchor="middle">SIEM / SOC</text>
<text x="765" y="118" text-anchor="middle">(Converged Correlation)</text>
<rect x="20" y="185" width="860" height="110" fill="#fff6e5" stroke="#b7791f" stroke-dasharray="6,3" />
<text x="30" y="202" font-weight="bold" fill="#8a5a0a">Industrial DMZ (Level 3.5)</text>
<rect x="40" y="215" width="190" height="60" fill="#ffffff" stroke="#8a5a0a" />
<text x="135" y="240" text-anchor="middle">PACS Server</text>
<text x="135" y="258" text-anchor="middle">(Policy + Audit Log)</text>
<rect x="270" y="215" width="190" height="60" fill="#ffffff" stroke="#8a5a0a" />
<text x="365" y="240" text-anchor="middle">Visitor Mgmt</text>
<text x="365" y="258" text-anchor="middle">(Contractor Onboarding)</text>
<rect x="500" y="215" width="170" height="60" fill="#ffffff" stroke="#8a5a0a" />
<text x="585" y="240" text-anchor="middle">PAM / Jump Host</text>
<text x="585" y="258" text-anchor="middle">(Remote OT Access)</text>
<rect x="700" y="215" width="160" height="60" fill="#ffffff" stroke="#8a5a0a" />
<text x="780" y="240" text-anchor="middle">VMS</text>
<text x="780" y="258" text-anchor="middle">(Video Correlation)</text>
<rect x="20" y="325" width="860" height="110" fill="#eaf7ee" stroke="#2f855a" stroke-dasharray="6,3" />
<text x="30" y="342" font-weight="bold" fill="#22643f">Site / Plant Physical Security Zone</text>
<rect x="40" y="355" width="190" height="60" fill="#ffffff" stroke="#22643f" />
<text x="135" y="380" text-anchor="middle">Access Controllers</text>
<text x="135" y="398" text-anchor="middle">(Local Decision Cache)</text>
<rect x="270" y="355" width="190" height="60" fill="#ffffff" stroke="#22643f" />
<text x="365" y="380" text-anchor="middle">OSDP v2 Readers</text>
<text x="365" y="398" text-anchor="middle">(Encrypted, Supervised)</text>
<rect x="500" y="355" width="170" height="60" fill="#ffffff" stroke="#22643f" />
<text x="585" y="380" text-anchor="middle">Locks / DPS / REX</text>
<text x="585" y="398" text-anchor="middle">(Door Hardware)</text>
<rect x="700" y="355" width="160" height="60" fill="#ffffff" stroke="#22643f" />
<text x="780" y="380" text-anchor="middle">Biometric Terminals</text>
<text x="780" y="398" text-anchor="middle">(High-Criticality Areas)</text>
<rect x="20" y="465" width="860" height="80" fill="#fdeeee" stroke="#c53030" stroke-dasharray="6,3" />
<text x="30" y="482" font-weight="bold" fill="#8b1f1f">Protected OT Areas (Levels 0 to 3)</text>
<text x="450" y="515" text-anchor="middle">Control Room | PLC/DCS Cabinets | SIS Enclosures | Engineering Workstations | Substations</text>
<line x1="125" y1="135" x2="335" y2="75" stroke="#555" marker-end="url(#a)" />
<line x1="335" y1="135" x2="135" y2="215" stroke="#555" />
<line x1="545" y1="135" x2="135" y2="215" stroke="#555" />
<line x1="135" y1="275" x2="135" y2="355" stroke="#555" />
<line x1="365" y1="275" x2="365" y2="355" stroke="#555" />
<line x1="135" y1="415" x2="135" y2="465" stroke="#555" />
<line x1="135" y1="215" x2="765" y2="135" stroke="#555" />
</svg>

===

The diagram shows the identity flow (HR to directory to IGA to PACS), the telemetry flow (PACS and VMS to SIEM), and the enforcement flow (PACS server to controllers to readers and locks protecting OT areas).

### Integration Patterns

#### 1. Identity Lifecycle Integration (Joiner-Mover-Leaver)

The most valuable integration is automated lifecycle management driven from an authoritative source (typically HR or a contractor management system).

- **Joiner:** IGA creates the directory account and, based on role, assigns PACS **access levels** (door groups plus schedules). Contractors receive time-boxed access with an automatic expiry.
- **Mover:** A role or site change triggers recertification; old access levels are removed and new ones granted, preventing privilege accumulation ("badge creep").
- **Leaver:** Termination disables the directory account and the badge in one workflow. Target latency for high-criticality areas is minutes, not the next business day.

Common integration mechanisms:

- **SCIM 2.0** or vendor REST APIs for PACS user provisioning (support varies by vendor).
- **LDAP/LDAPS or AD sync** connectors built into many PACS platforms.
- **CSV or database staging** for legacy PACS (higher latency and more error-prone; treat as a transitional pattern).
- **Message-bus or webhook events** from IGA to the PACS API.

Example pseudo-workflow for automated revocation:

```python
# Illustrative leaver workflow (vendor APIs differ; treat as a pattern, not a drop-in)
import requests

IGA_EVENT = {"employee_id": "E10482", "event": "terminated", "effective": "2026-09-28T17:00:00Z"}

def revoke_physical_and_logical(event, pacs_base, pacs_token, directory_client):
    # 1. Disable directory account (logical access)
    directory_client.disable_user(event["employee_id"])

    # 2. Look up PACS cardholder and deactivate all credentials
    r = requests.get(f"{pacs_base}/cardholders",
                     params={"externalId": event["employee_id"]},
                     headers={"Authorization": f"Bearer {pacs_token}"},
                     timeout=10)
    r.raise_for_status()
    for holder in r.json().get("items", []):
        for cred in holder.get("credentials", []):
            requests.patch(f"{pacs_base}/credentials/{cred['id']}",
                           json={"status": "inactive"},
                           headers={"Authorization": f"Bearer {pacs_token}"},
                           timeout=10).raise_for_status()

    # 3. Emit an audit record for the SIEM
    return {"employee_id": event["employee_id"], "action": "physical_and_logical_revoked"}
```

#### 2. Policy-Driven Access Level Design

Design physical access levels around **zones and conduits**, mirroring the network segmentation model:

| Physical Zone | Example Criticality | Typical Controls |
| --- | --- | --- |
| Site perimeter / gatehouse | Low | Badge + visitor check-in, vehicle screening |
| Administrative building | Low | Badge only |
| Operations / control room | High | Badge + PIN or biometric, anti-passback, video verification |
| Controller / I/O cabinet rooms | High | Badge + PIN, dual-authorization for after-hours |
| SIS / safety system enclosures | Critical | Two-person rule, biometric, cabinet-level electronic locks with audit |
| Remote substations and unmanned sites | Variable | Mobile or offline-capable locks, tamper alarms, cellular-backhauled events |

Role-based access control (RBAC) applies naturally: define roles (Operator, Maintenance Technician, Control Systems Engineer, Contractor-Escorted, Contractor-Unescorted, Security Officer) and map each role to a set of door groups and schedules. Attribute-based rules (ABAC) add conditions such as certification status, completed safety training, or an approved work permit.

#### 3. Prerequisite Gating (Training, Background, and Work Permits)

A mature integration refuses badge activation for sensitive zones unless prerequisites are satisfied:

- Completed OT security awareness and site safety induction (from an LMS).
- Background screening status (NERC CIP-004 personnel risk assessment where applicable).
- Active work order or permit-to-work in the CMMS/EAM system for the maintenance window.

Implementation typically uses IGA policy rules or PACS "conditional access" features that query an external system before granting an access level.

#### 4. Converged Logical-Physical Access Decisions

Cross-domain policy examples:

- **Physical-presence-required logical access:** An engineering workstation login or PLC download is permitted only if the user has badged into the corresponding room within a defined time window. This pattern reduces the risk of credential misuse from a remote location.
- **Impossible-presence detection:** Alert when a user badges into a plant while their VPN or remote-access session is simultaneously active from another location.
- **Anti-tailgating correlation:** A door opens, but only one badge event occurs while video analytics count two people.
- **Badge-out enforcement:** Remote access sessions for a vendor terminate when the vendor badges out of the site or the work-order window closes.

[Inference] Physical-presence-required logical access is effective for high-criticality workstations but can conflict with availability and emergency-response requirements; most sites implement a documented break-glass override.

#### 5. Telemetry Integration with SIEM/SOC

Forward PACS events to the SIEM using syslog, CEF/LEEF, REST APIs, or vendor connectors. High-value events include:

- Door forced open, door held open beyond threshold.
- Repeated denied access attempts (possible credential guessing or cloned badge).
- Access after hours or outside the assigned schedule.
- Credential enrollment, modification, and deletion (administrative audit trail).
- Controller offline, tamper, or communication-loss events.
- Anti-passback violations.

Example correlation logic (pseudo-SIGMA style):

```yaml
title: Physical Badge Denied Followed By Successful Controller Engineering Login
logsource:
  product: converged_pacs_and_windows
detection:
  denied_badge:
    event_type: pacs_access_denied
    door_group: "PLC_Cabinet_Room"
  eng_login:
    event_type: windows_logon
    host_role: "engineering_workstation"
    result: success
  timeframe: 15m
  condition: denied_badge and eng_login by user
level: high
description: Correlates a denied entry to a controller room with a successful engineering workstation logon by the same identity.
```

### Protocol and Hardware Security Considerations

**Reader-to-controller communication**

- **Wiegand:** Legacy, unidirectional, unencrypted, and unsupervised. Vulnerable to eavesdropping, replay, and physical tap devices. Should be phased out in critical zones.
- **OSDP v2 (Open Supervised Device Protocol, SIA/IEC 60839-11-5):** Bidirectional RS-485 with Secure Channel (AES-128 encryption and message authentication) and supervision. Preferred for new deployments. Secure Channel must actually be **enabled and keyed with non-default keys**; many deployments run OSDP in plaintext mode.

**Credential technology**

- **125 kHz proximity cards:** Trivially cloneable; not appropriate for critical OT areas.
- **13.56 MHz smart cards (e.g., DESFire EV2/EV3, iCLASS SE/Seos, PIV/PIV-I):** Support mutual authentication and diversified keys; select platforms without known broken cryptography.
- **Mobile credentials (BLE/NFC):** Reduce card-loss risk and enable remote revocation; require mobile device management (MDM) alignment and consideration of OT-area restrictions on personal devices.
- **Biometrics:** Add a second factor for critical zones; must handle glove, dust, and PPE conditions and protect templates (store on-device or encrypted, per privacy law).

**Controller and network security**

- Place PACS controllers and servers on **dedicated VLANs** with firewall rules limiting communication to the PACS server, time source, and log collector.
- Use TLS for controller-to-server links where supported; disable unused services and default credentials.
- Apply firmware patching under change management; test against door-operation behavior because controllers are life-safety adjacent.
- Keep **local decision-making** on controllers so doors continue to operate under documented rules during server or WAN outages.
- Synchronize time (NTP with authentication where feasible) so badge events correlate accurately with network and historian logs.

**Life-safety constraints**

- **Fail-safe** (unlocks on power loss) is typically required on egress paths; **fail-secure** (locks on power loss) may be used for high-security rooms only if code-compliant egress (e.g., mechanical free egress) exists.
- Fire alarm integration must release locks per local code (NFPA 101, local fire authority requirements). Any integration or automation must never override life-safety release.
- **Safety-instrumented and hazardous areas:** Confirm electrical classification (e.g., ATEX/IECEx, NEC Class/Division) for readers and locks installed in hazardous locations.

### Contractor and Vendor Access Workflow

Contractor access is the most frequent integration weak point in OT environments.

1. **Pre-registration:** Sponsor submits contractor details, work scope, target areas, and dates through the visitor management or IGA portal.
2. **Vetting and prerequisites:** Identity verification, background check where required, safety and OT security induction completed.
3. **Credential issuance:** Time-boxed badge (auto-expiring), limited door groups, escort requirement flag where applicable.
4. **Work-order binding:** Access window matches the approved permit-to-work and change window.
5. **Logical access coordination:** Vendor remote or on-site engineering access is granted through PAM with session recording, tied to the same time window.
6. **On-site controls:** Escort verification, tool and media inspection (removable media scanning), and badge-out at completion.
7. **Automatic deprovisioning:** Badge and PAM access expire at window end; unreturned credentials are flagged.

### Air-Gapped and Remote Site Considerations

- **Offline-capable readers and locks:** Battery-powered, standalone locks with periodically synchronized credential lists; audit logs are retrieved by handheld or on reconnection.
- **Store-and-forward events:** Controllers buffer events and transmit when links restore; design SIEM ingestion to tolerate late-arriving timestamps.
- **Revocation latency:** For sites with intermittent connectivity, define a maximum revocation delay in policy and compensate with short credential validity periods.
- **Cellular/satellite backhaul:** Use VPN or private APN with certificate-based authentication for PACS traffic.

### Compliance Mapping

| Framework | Relevant Requirements (High Level) |
| --- | --- |
| IEC 62443-2-1 | Physical security policies, personnel access management, visitor procedures |
| IEC 62443-3-3 | Foundational requirements on identification and authentication control, use control, and audit log accessibility, supported by physical protections |
| NERC CIP-006 | Physical Security Plan, defined Physical Security Perimeters (PSPs), logging of entry, visitor escort and logging, retention of logs (retention period requirements specified in the standard) |
| NERC CIP-004 | Personnel risk assessment, training, access authorization and revocation timelines |
| NIST SP 800-82 Rev. 3 | Physical access controls and environmental protections for OT |
| NIST SP 800-53 (PE family) | PE-2 (authorizations), PE-3 (physical access control), PE-6 (monitoring), PE-8 (visitor records) |
| ISO/IEC 27001 Annex A | Physical entry controls and secure areas |

**Note:** Consult the current text of each standard and applicable local regulation; requirements, retention periods, and timelines are revised periodically.

### Common Threats and Mitigations

| Threat | Description | Mitigation |
| --- | --- | --- |
| Badge cloning | Copying low-frequency or weakly encrypted cards | Migrate to mutual-authentication smart cards; add PIN or biometric in critical areas |
| Reader tampering / Wiegand tap | Interception between reader and controller | OSDP v2 Secure Channel; tamper switches; tamper-resistant mounting; controllers inside secure side of the wall |
| Tailgating / piggybacking | Unauthorized person follows an authorized person | Turnstiles, mantraps, video analytics, anti-passback, security awareness |
| Stale access ("badge creep") | Accumulated privileges after role changes | Automated mover workflows, periodic access recertification |
| Compromised PACS server | Attacker grants themselves access or erases logs | Network segmentation, MFA for admins, immutable log forwarding to SIEM, privileged access controls |
| Insider abuse | Legitimate user misuses access | Dual authorization, video review, behavioral correlation between physical and logical events |
| Default credentials on controllers | Factory passwords left in place | Configuration baselines, credential rotation, vulnerability scanning of PACS assets |
| Cabinet-level bypass | Unmonitored access to field panels and junction boxes | Cabinet sensors, electronic cabinet locks, tamper alarms feeding the SIEM |
| Emergency release abuse | Abuse of break-glass or fire release | Alarmed emergency-exit devices, post-event review, video correlation |

### Implementation Roadmap

===

```mermaid
flowchart TD
    A[Assess physical zones and OT asset criticality] --> B[Define zone-to-access-level model and roles]
    B --> C[Select PACS and credential technology with OSDP v2 and strong credentials]
    C --> D[Segment PACS network and harden servers and controllers]
    D --> E[Integrate authoritative identity source HR to IGA to PACS]
    E --> F[Add prerequisite gating: training, screening, work permit]
    F --> G[Forward PACS and VMS events to SIEM]
    G --> H[Build converged correlation rules and playbooks]
    H --> I[Test failure modes: WAN loss, power loss, fire release]
    I --> J[Operate: recertify access, audit logs, review incidents]
    J --> B
```

===

**Phase guidance**

1. **Discovery:** Inventory doors, readers, controllers, cabinets, and their protocols; map to Purdue levels and process criticality.
2. **Design:** Document zones and conduits, roles, fail-safe/fail-secure decisions, and the identity data flow.
3. **Pilot:** Start with one high-criticality area (for example, a control room) before scaling.
4. **Integrate:** Enable lifecycle automation, then telemetry forwarding, then converged policies.
5. **Validate:** Conduct red-team style physical tests (tailgating, cloned credentials), and tabletop exercises for converged incidents.
6. **Operate:** Quarterly (or as policy dictates) access recertification, log review, firmware maintenance, and metrics tracking.

### Testing and Validation Checklist

- Revoke a test identity in the directory and measure time until badge deactivation on the controller.
- Simulate WAN and PACS-server outage; confirm controllers enforce cached rules and buffer events.
- Verify fire alarm signal releases fail-safe locks without relying on the PACS server.
- Confirm OSDP Secure Channel is active (protocol capture shows encrypted payloads) and keys are not vendor defaults.
- Confirm all administrative actions in the PACS generate immutable audit events in the SIEM.
- Attempt tailgating and badge-sharing scenarios; confirm detection or prevention controls trigger.
- Validate time synchronization between PACS, VMS, directory, and historian systems.
- Verify contractor credentials expire automatically at the end of the approved window.
- Test break-glass procedures for physical-presence-required logical access and confirm they generate high-priority alerts.

### Key Metrics

- **Revocation latency:** Time between HR termination and physical plus logical access removal.
- **Orphaned credential rate:** Active badges with no matching active identity.
- **Access recertification completion:** Percentage of critical-zone access reviewed on schedule.
- **Forced/held door alarm response time.**
- **Tailgating detection rate** during exercises.
- **PACS patch currency** and configuration baseline compliance.
- **Contractor credential expiry compliance.**

### Common Pitfalls

- Treating PACS as a facilities-only system outside the OT security program and asset inventory.
- Leaving the PACS server on the flat corporate network with weak administrative authentication.
- Deploying OSDP hardware but running it without Secure Channel.
- Overriding life-safety egress for security convenience, creating code violations and safety hazards.
- Ignoring cabinet-level and remote-site physical access while securing only the front door.
- Building real-time revocation for employees but relying on manual processes for contractors.
- Failing to define behavior during outages, leading to either lockouts that impede safe operations or open doors that defeat security.
- Assuming every PACS vendor exposes modern APIs; legacy systems may require staged file-based synchronization with higher latency.

**Conclusion**

Physical access control integration turns badge and door data from an isolated facilities function into a core component of the industrial identity fabric. By unifying lifecycle management, aligning access levels with zones and conduits, hardening the PACS and its reader protocols, and correlating physical events with logical activity in the SOC, organizations reduce the risk that a single unmanaged door, stale credential, or unmonitored cabinet undermines otherwise strong OT network defenses. Behavior and API capabilities vary by vendor and product version, so validate every integration and failure mode in the specific site environment.

**Related Topics**

- OSDP v2 Secure Channel deployment and key management
- Identity governance and administration for OT contractors and vendors
- Privileged access management and remote vendor access for ICS
- Zones and conduits modeling under IEC 62443-3-2
- NERC CIP-006 Physical Security Perimeter design and evidence collection
- Converged security operations (physical and cyber SOC integration)
- Video analytics for tailgating and intrusion detection
- Mobile credential and MDM policy in OT facilities
- Cabinet-level electronic locking and tamper monitoring
- Emergency access and break-glass procedures for safety-critical areas