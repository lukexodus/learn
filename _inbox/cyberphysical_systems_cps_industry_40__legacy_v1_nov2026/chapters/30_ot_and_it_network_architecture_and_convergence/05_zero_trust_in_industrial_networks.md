## Zero Trust in Industrial Networks


### Introduction and Motivation

Traditional industrial network security assumed that the network location of a device implied its trustworthiness. A host inside the plant firewall, on the control VLAN, or behind the Industrial DMZ was treated as friendly. Industry 4.0 weakens that assumption. Remote vendor support, cloud analytics, IIoT edge gateways, contractor laptops, wireless access, and IT/OT convergence all create paths that cross the perimeter. Once an attacker has any foothold, flat or lightly segmented networks let them move laterally to controllers with little resistance.

**Zero Trust** replaces implicit location-based trust with explicit, continuously evaluated, per-request trust decisions. The guiding rule is "never trust, always verify": every access request from a user, device, or workload is authenticated, authorized against policy, and monitored, regardless of where it originates.

Applying this to Operational Technology (OT) is harder than in enterprise IT:

- **Safety and availability outrank confidentiality.** A blocked or delayed command can stop a process or defeat a protection function.
- **Many assets cannot participate.** PLCs, RTUs, drives, and protective relays often cannot run agents, hold certificates, or perform multi-factor authentication. Many of their protocols (classic Modbus/TCP, S7comm, DNP3 without Secure Authentication, classic EtherNet/IP) have no authentication or encryption.
- **Long lifecycles.** Equipment stays in service for 15 to 30 years, and patching depends on maintenance windows.
- **Determinism.** Cyclic I/O traffic tolerates only milliseconds of interruption and cannot wait for an authorization service.
- **Operators need fast access.** During an upset, an operator must reach the HMI immediately.

Zero Trust for OT is therefore an adaptation: it applies the principles where assets can support them, wraps legacy assets with compensating enforcement, and engineers the control plane so that it never becomes a safety or availability hazard.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Zero Trust (ZT)** | A security paradigm that removes implicit trust based on network location and requires per-request authentication, authorization, and continuous evaluation. |
| **Zero Trust Architecture (ZTA)** | The enterprise or plant architecture (components, workflows, and relationships) built on ZT principles. |
| **Policy Engine (PE)** | The component that decides whether to grant access to a resource, using policy and signals from other sources (the "trust algorithm"). |
| **Policy Administrator (PA)** | The component that executes the PE decision by establishing or tearing down the session, for example by issuing tokens or instructing enforcement points. |
| **Policy Decision Point (PDP)** | The logical combination of PE and PA, forming the control plane. |
| **Policy Enforcement Point (PEP)** | The component in the data path that enables, monitors, and terminates connections according to PDP decisions, such as a firewall, access broker, or 802.1X-enabled switch port. |
| **Trust algorithm** | The logic (rules, scores, or both) that turns identity, device, context, and behavioral signals into an allow, step-up, or deny decision. |
| **Protect surface** | The small set of critical assets, data, applications, and services (for example safety controllers, recipes, and PLC logic) that policy is built around. |
| **Microsegmentation** | Fine-grained enforcement at the level of individual assets, groups, or workloads, rather than broad subnets. |
| **ZTNA / Software-Defined Perimeter** | Identity-aware access brokering in which resources are hidden from the network until a user and device are verified. |
| **Least privilege** | Granting only the access and actions needed for a specific task, for a limited duration. |
| **Just-in-time (JIT) access** | Access that is issued for a bounded time window, typically tied to an approved work request, and expires automatically. |
| **Purdue Model** | A hierarchical reference architecture that arranges systems from the physical process (Level 0) through basic control (Level 1), area supervisory control (Level 2), site operations (Level 3), and business systems (Levels 4 and 5). |
| **Industrial DMZ (IDMZ)** | A buffer network, commonly Purdue Level 3.5, where IT/OT data exchange is brokered so that no session passes directly between IT and OT. |
| **Zone / Conduit (IEC 62443)** | A zone is a grouping of assets with common security requirements. A conduit is a defined communication path between zones, with its own security controls. |
| **Security Level – Target (SL-T)** | The desired IEC 62443 security level (1 to 4) assigned to a zone or conduit. |
| **Bump-in-the-wire** | A small security appliance placed directly in front of one legacy device to enforce policy on its behalf. |
| **Break-glass access** | A pre-approved emergency access path that bypasses normal approval, with heavy logging and after-the-fact review. |

### Foundational Frameworks and Standards

#### NIST SP 800-207 Tenets and Their OT Interpretation

NIST SP 800-207 defines the logical ZTA and a set of tenets. They are paraphrased below, with an OT interpretation of each.

| Tenet (paraphrased) | OT Interpretation |
| --- | --- |
| Every data source and computing service is a resource | PLCs, HMIs, historians, engineering workstations, brokers, and gateways are all protected resources, including field devices. |
| All communication is secured regardless of network location | Use authenticated and encrypted protocols where devices support them. Wrap legacy protocols with tunnels or enforcement appliances. Do not trust a flow because it is "inside" the cell. |
| Access is granted per session | Each engineering session, vendor session, or machine-to-machine connection is evaluated individually and time-bound. |
| Access is governed by dynamic policy using observable state | Policy uses identity, device posture, change-window state, and behavior, not only source IP. |
| The organization monitors the integrity and posture of all assets | Passive monitoring, firmware and configuration integrity checks, and asset inventory replace agent-based posture where agents are impossible. |
| Authentication and authorization are dynamic and strictly enforced before access | Enforced at PEPs that are placed so they do not interrupt cyclic real-time traffic. |
| Collect as much state as possible to improve posture | Feed network telemetry, controller change events, and logs back into the trust algorithm, with OT-aware parsing. |

NIST SP 800-207 describes deployment approaches built around enhanced identity governance, microsegmentation, and software-defined perimeters. In OT, a hybrid of all three is typical, with the mix depending on the Purdue level.

#### CISA Zero Trust Maturity Model

The CISA Zero Trust Maturity Model (version 2.0) organizes progress into five pillars (Identity, Devices, Networks, Applications and Workloads, Data) and three cross-cutting capabilities (Visibility and Analytics, Automation and Orchestration, Governance). It defines four maturity stages: Traditional, Initial, Advanced, and Optimal. It was written for enterprise IT, so OT adopters usually interpret the pillars through the Purdue Model and IEC 62443.

#### IEC 62443 Alignment

IEC 62443 provides the zone-and-conduit structure and security levels, and Zero Trust adds per-request, identity-driven, continuously evaluated enforcement on top. The two are complementary.

| IEC 62443-3-3 Requirement | Zero Trust Contribution |
| --- | --- |
| SR 1.1 Human user identification and authentication | Strong, per-person identity with MFA for remote and privileged access |
| SR 1.2 Software process and device identification and authentication | Device certificates, 802.1X, mutual TLS, OPC UA application certificates |
| SR 1.3 / 1.5 Account and authenticator management | Central identity governance, short-lived credentials, removal of shared accounts |
| SR 1.13 Access via untrusted networks | Brokered, MFA-protected, recorded access terminating in the IDMZ |
| SR 2.1 Authorization enforcement | Role- and attribute-based decisions at PEPs |
| SR 5.1 Network segmentation / SR 5.2 Zone boundary protection | Default-deny conduits and microsegmentation |
| SR 6.x Timely response to events | Telemetry feeding the trust algorithm and incident response |

The SL-T of a zone or conduit can set how strict the trust algorithm is: higher SL-T means higher thresholds, shorter sessions, mandatory recording, and fewer standing privileges.

#### Related Guidance

- **NIST SP 800-82 Rev. 3** (Guide to OT Security) for OT architecture and segmentation guidance.
- **NIST SP 1800-35** (Implementing a Zero Trust Architecture) for example implementations, built from multiple vendor products [Unverified: confirm the current revision and its OT relevance before citing it for a specific design].
- **NIST SP 800-207A** for ZT in cloud-native, multi-cloud environments, relevant to cloud analytics connections.
- **U.S. Department of Defense and other national authorities** have published or are publishing ZT guidance that addresses OT specifically [Unverified: titles, versions, and activity lists change, so consult the current publications].

### Why Enterprise Zero Trust Does Not Transfer Directly

| Enterprise ZT Assumption | OT Reality | Adaptation |
| --- | --- | --- |
| Every endpoint runs an agent | PLCs, RTUs, drives, and relays cannot run agents | Enforce at the network with PEPs and bump-in-the-wire appliances |
| Users authenticate interactively with MFA | Operators need immediate HMI access, and shared console accounts are common | Use role-based local access with physical controls and fast user switching. Apply MFA at remote and engineering boundaries. Maintain break-glass paths. |
| Deny by default if the PDP is unreachable | A PDP outage must not halt a production line | Local PDP replicas, cached decisions with TTLs, and a documented fail behavior per asset class |
| Short-lived sessions with frequent re-authentication | Long-running control sessions and cyclic connections break if interrupted | Re-evaluate continuously without tearing down established control sessions unless risk crosses a threshold. Apply expiry to human and administrative sessions. |
| Cloud-hosted PDP | Plants may be isolated or must run during WAN loss | Site-local policy enforcement with cloud or enterprise PDP as management plane only |
| Posture from device agents | No agent, firmware is opaque | Passive discovery, firmware and configuration integrity monitoring, allow-listed network behavior |
| Automatic quarantine on anomaly | Isolating a controller can cause a process upset or safety event | Tiered response. Automatic containment for non-critical assets, human approval for controllers, and never auto-isolate safety systems |

Four design rules follow:

1. **Keep the PDP out of the real-time data path.** Authorization decisions happen at session establishment and at defined re-evaluation points, not per packet and never per cyclic I/O frame.
2. **Never make a safety function depend on the PDP.** Safety Instrumented Systems keep their independence. Zero Trust controls around them are subject to functional safety review.
3. **Design for survivability.** The plant must keep running if the enterprise, the IDMZ, or the identity provider is unavailable.
4. **Treat Purdue levels as policy tiers, not trust tiers.** Levels still group assets logically, but no level is trusted merely for being "lower" or "inside."

### Reference Architecture

#### Illustration: Zero Trust Control Plane and Enforcement Points

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img">
<title>Zero Trust Control Plane and Enforcement Points (svg_diagram)</title>
<rect width="760" height="520" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Zero Trust Control Plane and Enforcement Points (svg_diagram)</text>
<rect x="20" y="44" width="240" height="118" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="140" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Subjects (untrusted until verified)</text>
<text x="140" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engineers, operators, vendors</text>
<text x="140" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Services and applications</text>
<text x="140" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Devices: laptops, gateways, PLCs</text>
<rect x="290" y="44" width="450" height="118" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="515" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Policy Decision Point (control plane)</text>
<rect x="304" y="76" width="205" height="72" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="406" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Policy Engine</text>
<text x="406" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">trust algorithm</text>
<rect x="521" y="76" width="205" height="72" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="623" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Policy Administrator</text>
<text x="623" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">session and credential control</text>
<rect x="290" y="172" width="450" height="44" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="515" y="191" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Signal sources: IdP and MFA, PKI, asset inventory,</text>
<text x="515" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">passive OT monitoring, SIEM, threat intelligence</text>
<rect x="20" y="240" width="720" height="50" rx="6" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Policy Enforcement Points (data plane)</text>
<text x="380" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Access broker in IDMZ | industrial firewalls | 802.1X ports | bump-in-the-wire | MQTT and OPC UA brokers</text>
<line x1="140" y1="162" x2="140" y2="238" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<line x1="515" y1="216" x2="515" y2="238" stroke="#111111" stroke-width="1.5" marker-start="url(#zt_arr)" marker-end="url(#zt_arr)" />
<rect x="20" y="316" width="136" height="84" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="88" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">IDMZ</text>
<text x="88" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 3.5</text>
<text x="88" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">brokers, jump host</text>
<rect x="166" y="316" width="136" height="84" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="234" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Site Operations</text>
<text x="234" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Level 3</text>
<text x="234" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">historian, MES, EWS</text>
<rect x="312" y="316" width="136" height="84" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell A</text>
<text x="380" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Levels 0 to 2</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLCs, HMI, drives</text>
<rect x="458" y="316" width="136" height="84" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="526" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell B (legacy)</text>
<text x="526" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Levels 0 to 2</text>
<text x="526" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC behind appliance</text>
<rect x="604" y="316" width="136" height="84" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="672" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety zone</text>
<text x="672" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SIS</text>
<text x="672" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">highest SL-T</text>
<line x1="88" y1="290" x2="88" y2="314" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<line x1="234" y1="290" x2="234" y2="314" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<line x1="380" y1="290" x2="380" y2="314" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<line x1="526" y1="290" x2="526" y2="314" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<line x1="672" y1="290" x2="672" y2="314" stroke="#111111" stroke-width="1.5" marker-end="url(#zt_arr)" />
<rect x="20" y="420" width="720" height="40" rx="6" fill="#ffffff" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="380" y="444" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Feedback loop: PEP logs and passive sensors feed the signal sources, so trust is re-evaluated continuously</text>
<text x="380" y="486" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Real-time cyclic I/O stays inside the cell Layer 2 domain and never waits on a PDP decision.</text>
<text x="380" y="504" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PEP placement and fail behavior vary by site risk assessment and product capability.</text>
</svg>

#### Enforcement Strategy by Purdue Level

| Level | Typical Assets | Primary Zero Trust Mechanism | Constraints |
| --- | --- | --- | --- |
| 4 / 5 | Enterprise users, cloud services | Identity-aware ZTNA, conditional access, device compliance | Standard enterprise controls apply. Their output feeds OT policy only via the IDMZ. |
| 3.5 | Brokers, jump hosts, replicas | Access broker with MFA, JIT approval, session recording. Brokered, OT-initiated data flows. | High-value target, so it needs its own internal segmentation and hardening. |
| 3 | Historians, MES, engineering workstations (EWS), domain services | Host agents where supported, application allow-listing, strong identity, privileged access management | Engineering workstations hold project files and credentials for controllers, making them prime pivot points. |
| 2 | HMIs, SCADA servers | 802.1X or MAC authentication with profiling, application control, role-based operator access with break-glass | Operators need fast access, and many HMIs run legacy operating systems. |
| 1 | PLCs, RTUs, DCS controllers | Network PEPs (cell firewalls, bump-in-the-wire), protocol-native security where available, command-level filtering | No agents. Many devices lack authentication. |
| 0 | Sensors, actuators | Physical protection, isolation, integrity-protected fieldbus where available | Mostly outside IP-based policy. |
| Safety | SIS logic solvers and engineering stations | Strictest conduits, dedicated engineering path, change control with two-person approval | Independence requirements under functional safety standards apply. |

### Zero Trust Pillars Applied to OT

#### Identity

Identities in industrial networks include humans, devices, applications, and services.

- **Human identities:** Use per-person accounts with role-based access. Remove shared and default accounts (shared vendor logins and shared "operator" accounts are common weaknesses). Federate through an OT-appropriate identity provider, often a separate directory or forest with limited or no trust to the enterprise, so that OT does not depend on IT availability.
- **Privileged access:** Use a privileged access management (PAM) system with credential vaulting, session brokering, session recording, and time-bound elevation.
- **Machine identities:** Issue X.509 certificates to servers, gateways, and capable controllers. Use a plant-appropriate PKI hierarchy with documented issuance, renewal, and revocation, including offline root material.
- **Operator realities:** Where interactive MFA at the HMI would delay emergency response, rely on physical access control, role-limited HMI sessions, network-level restrictions, and strong controls on everything that can change process logic. Apply MFA to engineering, remote, and administrative paths.
- **Break-glass:** Pre-define emergency accounts or procedures, vault the credentials, alert on use, and review every use.

#### Devices

- **Inventory first:** Build and maintain an asset inventory with passive discovery (network taps, SPAN, protocol-aware monitoring). Active scanning of fragile controllers requires approval and testing, because some legacy devices fault under unexpected traffic.
- **Posture without agents:** Track firmware version, configuration hash, logic checksum, open services, and communication partners via passive monitoring or vendor APIs. Where devices support secure boot or attestation, use them.
- **Admission control:** Use 802.1X (EAP-TLS) for capable devices and MAC Authentication Bypass (MAB) with profiling for those that cannot. MAB identifies a device by a spoofable MAC address, so pair it with port-level restrictions and a bump-in-the-wire policy.
- **Third-party devices:** Contractor laptops and vendor tools should connect only through a quarantined network or through the brokered access path, never directly to cell networks.

#### Networks

- **Default deny between and within zones.** Allow only flows derived from the documented communication matrix.
- **Microsegment critical assets.** Place PEPs at cell uplinks and bump-in-the-wire appliances in front of high-value legacy controllers.
- **Preserve real-time domains.** Keep Layer 2 real-time and multicast traffic (PROFINET RT, GOOSE, PTP) inside its domain, and put enforcement at routed uplinks.
- **Prefer OT-initiated connections.** Outbound-only flows from OT to brokers avoid opening inbound paths.
- **Separate the management plane.** PEPs and PDP components are administered over a dedicated network with MFA.

#### Applications and Workloads

- **Application-layer authentication:** Prefer protocol stacks with built-in security, such as OPC UA with Sign and Encrypt modes, MQTT over TLS with client certificates, and secured variants of industrial protocols.
- **Command-level authorization:** Use DPI-capable PEPs to allow reads while blocking writes, program downloads, or CPU stop commands except in approved sessions.
- **Application allow-listing:** Allow only approved executables and engineering tools on Level 2 and Level 3 hosts.
- **Edge workloads:** For containerized edge applications, use workload identity and mutual TLS between services, and restrict each container's network reach.

#### Data

- **Classify OT data:** Recipes, PLC logic, process setpoints, safety configurations, and intellectual property carry different integrity and confidentiality needs.
- **Integrity first:** In OT the highest-value property is usually integrity (a falsified setpoint or logic block is worse than a leaked reading). Use signed firmware and project files, hash-checked logic, and tamper-evident logging.
- **Replicate rather than expose:** Serve enterprise consumers from replicas in the IDMZ, using brokered or one-way flows, instead of giving them access to production data stores.

#### Visibility and Analytics

- Collect network telemetry, firewall and broker logs, controller change events, and authentication events into a SIEM or OT-aware monitoring platform.
- Baseline normal communication (OT traffic is usually periodic and stable) and treat new talkers, new function codes, and new engineering-session patterns as signals.
- Use these signals as inputs to the trust algorithm, with human review for any automated action touching controllers.

#### Automation and Orchestration

- Express policy as code, with peer review, versioning, and automated testing before deployment.
- Automate low-risk responses (revoke a vendor session, disable a contractor account, quarantine an IT-side host) and require human approval for actions affecting controllers.
- Tie access grants to change-management systems, so a work order opens and closes the access window.

#### Governance

- Define ownership of each zone, conduit, rule, and identity class.
- Recertify access and rules on a schedule, and track exceptions with expiry dates.
- Align with functional safety, so that every ZT control around the safety zone passes the same management-of-change review as any other safety-related modification.

### Policy Decision Logic

#### Trust Algorithm Design

A trust algorithm can combine hard rules, which always apply, with a weighted score. For a set of present signals $P$, each signal $s_i \in [0,1]$ with weight $w_i$, the trust score is:

$$T = \frac{\sum_{i \in P} w_i s_i}{\sum_{i \in P} w_i}$$

Normalizing over the present signals lets a request that has no applicable change-approval signal (for example, a read) be scored fairly. The decision compares $T$ with a threshold $\theta(a)$ that depends on the risk class of the requested action $a$:

- $T \ge \theta(a)$: allow with least privilege and a bounded session.
- $\theta(a) - m \le T < \theta(a)$: step-up (re-authenticate, require approval, or require a second person), where $m$ is a margin.
- $T < \theta(a) - m$: deny.

Illustrative action risk classes (values are examples and need calibration through risk assessment):

| Action Class | Examples | Threshold $\theta$ |
| --- | --- | --- |
| `read` | Read tags, view HMI screens | 0.50 |
| `write_setpoint` | Change a setpoint or command within operating limits | 0.70 |
| `program_download` | Download PLC logic or configuration | 0.85 |
| `firmware_update` | Update controller or network device firmware | 0.90 |

Illustrative signal weights: identity 0.30, device posture 0.25, context (location, time, network path) 0.15, change approval 0.15, behavioral anomaly 0.15.

A weighted score is compensatory, meaning a strong signal can offset a weak one. That is unacceptable for some conditions, so authentication and certain hard rules must act as gates before scoring. Examples are "no write-class action into the safety zone from this PDP" and "no remote session without MFA."

#### Illustration: Decision Flow

```mermaid
flowchart TD
    R["Access request: subject, device, target, action"] --> A{"Subject authenticated with MFA or certificate?"}
    A -- "No" --> D1["Deny and log"]
    A -- "Yes" --> B{"Hard rule violated, for example write into safety zone?"}
    B -- "Yes" --> D2["Deny, alert, route to change process"]
    B -- "No" --> C["Collect signals: device posture, context, change approval, behavior"]
    C --> E["Compute trust score T"]
    E --> F{"Compare T with threshold for the action risk class"}
    F -- "T at or above threshold" --> G["Allow with least privilege and time-bound session"]
    F -- "T within step-up margin" --> H["Step-up: re-authenticate or require approval"]
    F -- "T below margin" --> D3["Deny and log"]
    H --> I{"Step-up satisfied?"}
    I -- "Yes" --> G
    I -- "No" --> D3
    G --> J["Continuous monitoring: re-evaluate on signal change"]
    J --> K{"Risk rises or session expires?"}
    K -- "Yes" --> L["Revoke or re-authenticate"]
    K -- "No" --> J
```

#### Example: Policy Engine Sketch

This Python sketch shows the scoring, thresholds, step-up band, and a hard rule. It omits the authentication gate and all transport concerns for brevity. A production PDP must authenticate subjects before scoring, sign its decisions, and log every decision.

```python
WEIGHTS = {"identity": 0.30, "device": 0.25, "context": 0.15,
           "change": 0.15, "behavior": 0.15}

THRESHOLDS = {"read": 0.50, "write_setpoint": 0.70,
              "program_download": 0.85, "firmware_update": 0.90}

WRITE_CLASS = {"write_setpoint", "program_download", "firmware_update"}
STEP_UP_MARGIN = 0.15


def trust_score(signals):
    wsum = sum(WEIGHTS[k] for k in signals)
    return sum(WEIGHTS[k] * v for k, v in signals.items()) / wsum


def decide(action, zone, signals):
    t = trust_score(signals)
    theta = THRESHOLDS[action]
    if zone == "safety" and action in WRITE_CLASS:
        return t, "DENY", "hard rule: write-class action into safety zone"
    if t >= theta:
        return t, "ALLOW", f"T >= {theta:.2f}"
    lower = theta - STEP_UP_MARGIN
    if t >= lower:
        return t, "STEP_UP", f"{lower:.2f} <= T < {theta:.2f}"
    return t, "DENY", f"T < {lower:.2f}"


CASES = [
    ("Operator HMI read", "read", "control",
     {"identity": 1.0, "device": 1.0, "context": 0.8, "behavior": 0.9}),
    ("Maintenance setpoint change", "write_setpoint", "control",
     {"identity": 1.0, "device": 1.0, "context": 0.6, "change": 1.0, "behavior": 0.8}),
    ("Vendor PLC download, unmanaged laptop", "program_download", "control",
     {"identity": 1.0, "device": 0.4, "context": 0.5, "change": 1.0, "behavior": 0.9}),
    ("Setpoint write into safety zone", "write_setpoint", "safety",
     {"identity": 1.0, "device": 1.0, "context": 1.0, "change": 1.0, "behavior": 1.0}),
    ("Firmware update, password only, no ticket", "firmware_update", "control",
     {"identity": 0.5, "device": 0.3, "context": 0.2, "change": 0.0, "behavior": 0.5}),
    ("Unknown IT host reads controller", "read", "control",
     {"identity": 0.2, "device": 0.0, "context": 0.3, "behavior": 0.5}),
]

for name, action, zone, sig in CASES:
    t, verdict, reason = decide(action, zone, sig)
    print(f"{name} | {action} -> {zone} | T={t:.2f} | {verdict} | {reason}")
```

**Output**

```text
Operator HMI read | read -> control | T=0.95 | ALLOW | T >= 0.50
Maintenance setpoint change | write_setpoint -> control | T=0.91 | ALLOW | T >= 0.70
Vendor PLC download, unmanaged laptop | program_download -> control | T=0.76 | STEP_UP | 0.70 <= T < 0.85
Setpoint write into safety zone | write_setpoint -> safety | T=1.00 | DENY | hard rule: write-class action into safety zone
Firmware update, password only, no ticket | firmware_update -> control | T=0.33 | DENY | T < 0.75
Unknown IT host reads controller | read -> control | T=0.21 | DENY | T < 0.35
```

The fourth case shows why hard rules sit outside the score: even a perfect score cannot authorize a write into the safety zone through this path.

### Device and Machine Identity

#### Network Admission with 802.1X and MAB

Staged deployment matters in OT. Start in an "open" or monitor mode that authenticates and logs but does not block, compare results against the asset inventory, and only then enforce.

**Example:** Generic Cisco IOS-style access-port configuration with 802.1X and MAB fallback. Syntax and available keywords vary by vendor and software version, so verify against your platform documentation.

```text
aaa new-model
aaa authentication dot1x default group radius
aaa authorization network default group radius
dot1x system-auth-control

interface GigabitEthernet1/0/10
 description Cell A device port
 switchport mode access
 switchport access vlan 110
 switchport nonegotiate
 ! Monitor mode: authenticate and log, but do not block traffic
 authentication open
 authentication order dot1x mab
 authentication priority dot1x mab
 authentication port-control auto
 authentication host-mode single-host
 dot1x pae authenticator
 mab
 spanning-tree portfast
 spanning-tree bpduguard enable
```

After the observation period confirms that every legitimate device authenticates or is profiled correctly, remove `authentication open` to enforce, and assign unauthenticated devices to a restricted VLAN.

#### Protocol-Native Security Options

Where devices and firmware support them, protocol-native security gives end-to-end authentication and integrity that network PEPs cannot provide.

| Protocol | Security Option | Notes |
| --- | --- | --- |
| OPC UA | Security modes None, Sign, SignAndEncrypt. Application instance certificates. User tokens (username, certificate, token). | Disable the `None` mode in production. Manage certificate trust lists deliberately. |
| EtherNet/IP | CIP Security (TLS/DTLS, device certificates, authorization) | Requires device and firmware support. Verify product capability. |
| PROFINET | Security classes defined by PI | Product availability varies [Unverified: confirm current specification status and vendor support]. |
| Modbus/TCP | Modbus/TCP Security (TLS) | Adoption is limited, and many devices only support the unsecured variant. |
| DNP3 | Secure Authentication (SAv5) | Common in utilities. Challenge-response authentication of critical commands. |
| IEC 61850 / IEC 60870-5-104 | IEC 62351 security extensions | Requires support in IEDs and gateways. Latency constraints apply to GOOSE. |
| MQTT | TLS with client certificates, broker ACLs | Authorization is enforced at the broker. |

Where a device lacks native security, enforce at a PEP in front of it and document the compensating control.

### Brokered Remote and Third-Party Access

Remote and vendor access is a leading intrusion path, so it gets the strictest Zero Trust treatment. The pattern is an identity-aware broker in the IDMZ, with separate sessions on each side so that no connection passes directly from IT or the Internet to OT.

```mermaid
sequenceDiagram
    participant V as Vendor Engineer
    participant IdP as Identity Provider
    participant B as Access Broker (IDMZ)
    participant PDP as Policy Decision Point
    participant CM as Change Management
    participant OFW as OT Firewall (PEP)
    participant EWS as Engineering Workstation
    V->>B: Request session to named EWS
    B->>IdP: Authenticate user with MFA
    IdP-->>B: Identity assertion and roles
    B->>PDP: Evaluate identity, device posture, target, action class
    PDP->>CM: Check approved work order and active window
    CM-->>PDP: Approved, window active, 2 hours
    PDP-->>B: Allow, time-bound, recording required
    B->>OFW: Open narrow rule: broker to EWS, RDP only, expires at window end
    B->>EWS: Start proxied session
    EWS-->>B: Session established
    B-->>V: Recorded, proxied session
    Note over V,EWS: Two separate sessions. Rule and credentials expire automatically.
    PDP->>B: Revoke on anomaly or window end
    B->>OFW: Remove rule and terminate session
```

Design requirements:

- **No standing vendor access.** Accounts are disabled by default and enabled per approved work order.
- **Per-user identity,** with no shared vendor logins.
- **Target and protocol restriction:** the vendor reaches only the named host over the named protocol.
- **Device posture:** vendors connect from managed endpoints, or through a brokered virtual desktop so that files and tools stay inside the controlled environment.
- **Session recording and command logging,** with tamper-resistant storage.
- **Controlled file transfer:** files pass through a staging area in the IDMZ with malware scanning. Direct drive mapping is disabled.
- **Treat the broker as high-risk infrastructure:** Internet-facing remote access appliances are repeatedly targeted, so patch promptly and restrict management interfaces.
- **Find and remove side doors:** unmanaged cellular routers and vendor-installed VPN boxes bypass all of the above.

### Machine-to-Machine and IIoT Trust

Edge gateways, brokers, historians, and analytics services exchange data continuously, and compromise of a gateway is a common pivot. Each machine identity should be unique, certificate-based, and limited to the minimum namespace and direction needed.

**Example:** Eclipse Mosquitto broker configuration that requires client certificates and limits each gateway to its own topic tree. Option names and ACL behavior can differ between broker versions, so verify against the documentation of the installed release.

```text
# /etc/mosquitto/conf.d/ot.conf
listener 8883
cafile   /etc/mosquitto/certs/plant-ca.crt
certfile /etc/mosquitto/certs/broker.crt
keyfile  /etc/mosquitto/certs/broker.key
tls_version tlsv1.2
require_certificate true
use_identity_as_username true
allow_anonymous false
acl_file /etc/mosquitto/acl
```

```text
# /etc/mosquitto/acl
# Each edge gateway (certificate CN) may publish only to its own namespace
pattern write plant1/line1/%u/#

# Command topics are not granted: write-back to OT is disabled by default

# Analytics service may read telemetry but not publish
user analytics-svc
topic read plant1/#
```

Additional controls:

- **Outbound-only connectivity** from OT edge gateways to the broker, so no inbound rule is required.
- **Short-lived certificates or automated renewal** where feasible, with a revocation process for lost or compromised devices.
- **Read-only service accounts** toward controllers, with write-back separately authorized and logged.
- **OPC UA:** pin application certificates, restrict endpoints and security policies, and prefer Reverse Connect (server-initiated connection) when the client sits in a less trusted zone [Inference: support varies by OPC UA stack and product, so verify both endpoints].
- **Edge containers:** use workload identity frameworks and mutual TLS between services, restrict container egress, and sign images.

### Microsegmentation Approaches

| Approach | Mechanism | Strengths | Limitations in OT |
| --- | --- | --- | --- |
| **Network-based (firewalls, ACLs)** | PEPs at cell uplinks and zone boundaries | No endpoint changes, mature, auditable | Coarse inside a cell unless PEPs are deployed per asset group |
| **Bump-in-the-wire appliances** | Transparent firewall or gateway in front of one device | Protects legacy controllers, enables DPI and logging | Cost and operations grow with device count |
| **Identity-based (802.1X plus dynamic policy)** | Authentication result assigns VLAN, ACL, or group tag | Policy follows the device | Needs switch support, and MAB for non-capable devices is weaker |
| **Host-based (agent firewall)** | Local firewall policy on servers, HMIs, EWS | Fine-grained, process-aware | Not possible on PLCs. Legacy operating systems limit support. |
| **Overlay or software-defined perimeter** | Encrypted, identity-gated tunnels between endpoints | Hides resources, strong cryptographic identity | Latency, agent or gateway needs, and integration with legacy protocols |
| **SDN-controlled switching** | Controller programs flow rules | Dynamic policy | Maturity in OT varies, and controller dependence is a risk |

Most plants use several in combination: host-based controls on Level 2 and Level 3 servers, network PEPs at cell uplinks, bump-in-the-wire appliances for critical legacy assets, and brokered overlays for remote access.

A simple measure of the attack surface reduction is the fraction of permitted device pairs. For $n$ devices that could in principle all communicate, the number of unordered pairs is:

$$P_{flat} = \frac{n(n-1)}{2}$$

If an allow-list built from the communication matrix permits $F$ flows, the permitted fraction is $F / P_{flat}$. For $n = 400$ devices, $P_{flat} = 79{,}800$. With $F = 1{,}200$ allowed flows, the fraction is $1200 / 79800 \approx 1.5\%$. This is an idealized count of reachability, since it ignores that allowed flows still carry risk and that management paths add exposure.

### Intent-Based Policy Example

Expressing policy in terms of groups, services, actions, and conditions, rather than raw addresses, makes it reviewable and testable.

**Example:** Illustrative, vendor-neutral policy schema (not tied to a specific product).

```yaml
groups:
  scada_servers:    { selector: "role=scada" }
  cell_a_plcs:      { selector: "zone=cell_a, type=plc" }
  eng_workstations: { selector: "role=ews, posture=managed" }
  safety_zone:      { selector: "zone=safety" }

policies:
  - name: scada-read-cell-a
    from: scada_servers
    to: cell_a_plcs
    service: cip-explicit
    allow_actions: [read_tag]
    deny_actions:  [write_tag, program_download, firmware_update]
    session: { max_duration: 8h, reauth: 1h }
    log: all

  - name: eng-download-cell-a
    from: eng_workstations
    to: cell_a_plcs
    service: cip-explicit
    allow_actions: [read_tag, write_tag, program_download]
    conditions:
      identity:      { mfa: true, role: controls_engineer }
      change_ticket: { required: true, state: approved, window: active }
      device:        { posture: compliant, firmware_signed: true }
    session: { max_duration: 2h, record: true }

  - name: safety-isolation
    from: any
    to: safety_zone
    action: deny
    alert: true

  - name: default
    action: deny
    log: rate_limited
```

Such files can live in version control, pass peer review and automated checks (for example, "no rule may use `from: any` except a deny"), and then be compiled into PEP configurations. Compiling policy into device-specific rules depends on the PEP's capabilities, so test compiled output before deployment.

### Resilience and Availability Engineering

#### Control-Plane Availability

If every session requires an online decision, the PDP and PEP act in series, and the availability of the path is:

$$A_{path} = A_{PDP} \times A_{PEP}$$

For $A_{PDP} = 0.999$ and $A_{PEP} = 0.9995$:

$$A_{path} = 0.999 \times 0.9995 \approx 0.9985$$

This corresponds to about $(1 - 0.9985) \times 8760 \approx 13$ hours of unavailability per year for new decisions. Replicating the PDP locally with two independent replicas gives:

$$A_{PDP,rep} = 1 - (1 - A_{PDP})^2 = 1 - 0.001^2 = 0.999999$$

so the path becomes $0.999999 \times 0.9995 \approx 0.999499$, about 4.4 hours per year, now dominated by the PEP. The independence assumption rarely holds fully (shared power, shared software, shared network), so treat these figures as optimistic bounds. Redundancy of PEPs matters at least as much as redundancy of the PDP.

#### Decision Load and Revocation Delay

If a PDP re-evaluates each active session every $\tau$ seconds, the decision rate for $N$ concurrent sessions is:

$$\lambda = \frac{N}{\tau}$$

For $N = 500$ and $\tau = 300$ s, $\lambda \approx 1.7$ decisions per second, which is modest. The same interval bounds how long access persists after a compromise is detected if enforcement relies on periodic re-evaluation, so high-risk sessions (vendor, privileged) need shorter intervals or push-based revocation.

#### Fail Behavior by Asset Class

| Asset Class | PEP or PDP Failure Behavior | Rationale |
| --- | --- | --- |
| Established control sessions between controllers and servers | Continue on existing sessions using cached decisions until TTL, then follow the site's documented fallback | Interrupting running control sessions can cause process upsets |
| New engineering or vendor sessions | Fail closed | Not time-critical, and the highest-risk activity |
| Operator HMI access | Local role-based access continues, with alerts | Operator response must not depend on remote services |
| Safety zone | Isolated by design, with no dependency on the PDP | Independence of safety functions |
| Telemetry export | Buffer at the edge and resume | Loss of IT connectivity should not stop production |

Document each choice in the zone-and-conduit design and test it by simulating PDP, identity provider, firewall, and WAN failures in a lab or during a planned test.

### Monitoring, Analytics, and Automated Response

- **Passive detection:** Place OT-aware sensors on conduits and cell uplinks to detect new talkers, unusual function codes, controller program changes, and engineering sessions outside approved windows.
- **Signals into policy:** Anomaly scores and integrity alerts become the `behavior` signal in the trust algorithm, and failed integrity checks can become hard denials.
- **Tiered response:**

| Tier | Example Action | Authorization |
| --- | --- | --- |
| 1 | Revoke a vendor session, disable a compromised IT-side account, block an unknown IT host at the IDMZ | Automatic |
| 2 | Restrict an HMI or EWS to read-only paths, tighten rules for a cell | Automatic with notification, or one-click approval |
| 3 | Isolate a controller, cut a cell uplink | Human approval with process engineering input |
| 4 | Any action affecting the safety zone | Safety procedures only. No automated network isolation. |

- **Pre-staged containment:** Keep disabled "quarantine" rule sets and tested playbooks ready so that isolation of a cell takes minutes.
- **Integrity monitoring:** Compare controller logic hashes and configurations against known-good baselines, and alert on drift.

### Threat Scenarios and Control Mapping

| Threat Scenario | Zero Trust Controls | Residual Risk |
| --- | --- | --- |
| Stolen remote-access credentials | MFA, per-session approval, device posture, recording, short-lived access | Compromised managed endpoint with an active session |
| Ransomware spreading from IT | Default-deny IDMZ, no direct IT-to-OT sessions, separate identity domains, host allow-listing | Misconfigured exception or dual-homed host |
| Compromised engineering workstation pushing malicious logic | Strong EWS identity, application allow-listing, change-window gating, logic hash monitoring, command-level filtering at cell PEP | Insider or a compromised approved process |
| Rogue device plugged into a switch | 802.1X, port security, profiling, unused ports disabled | MAC spoofing against MAB-only ports |
| Compromised IIoT gateway as a pivot | Unique certificates, outbound-only flows, broker ACLs, read-only controller access, egress restriction | Valid but abused credentials within the gateway's namespace |
| Malicious or mistaken vendor action | JIT access, restricted targets, session recording, dual approval for high-risk actions | Authorized actions with harmful intent |
| Eavesdropping or tampering on a cleartext protocol | Native security where available, tunnels or appliances, integrity monitoring | Devices that cannot be wrapped |
| Compromise of the PDP or identity provider | Hardened and segmented control plane, separate admin credentials, local survivability, audit | The PDP remains a high-value target |

No control set removes all risk. The aim is to raise the cost of attack, shrink the blast radius, and make misuse visible.

### Adoption Roadmap

A practical sequence follows a protect-surface-first approach:

```mermaid
flowchart LR
    S1["1. Define protect surface: safety, controllers, recipes, EWS"] --> S2["2. Discover assets and map communication flows passively"]
    S2 --> S3["3. Design zones, conduits, PEP placement, and control plane"]
    S3 --> S4["4. Write policy: default deny, least privilege, change-gated access"]
    S4 --> S5["5. Prototype in lab or digital twin and test failure modes"]
    S5 --> S6["6. Deploy in monitor mode, compare to flow matrix"]
    S6 --> S7["7. Enforce progressively by criticality and exposure"]
    S7 --> S8["8. Monitor, recertify, measure, and iterate"]
    S8 --> S2
```

| Stage | Identity | Devices | Networks | Visibility |
| --- | --- | --- | --- | --- |
| **Traditional** | Shared accounts, static credentials | Spreadsheet inventory | Flat or lightly segmented | Minimal logging |
| **Initial** | Per-person accounts, MFA on remote access | Passive discovery, partial inventory | IDMZ, cell firewalls, default deny at main boundaries | Central logs, basic OT monitoring |
| **Advanced** | PAM, JIT vendor access, OT identity domain, certificates for servers and gateways | 802.1X or profiling, integrity baselines | Microsegmentation of critical assets, command-level filtering | Baselined analytics feeding policy |
| **Optimal** | Continuous, risk-adaptive authorization | Attestation and automated posture where supported | Policy-as-code with automated enforcement and validated failover | Closed-loop, tiered automated response with safety guardrails |

Prioritize by consequence and exposure: first remote access and the IDMZ, then the engineering workstations and the safety boundary, then cell-level microsegmentation of high-value assets. Brownfield retrofits often start with transparent PEPs, because they avoid re-addressing.

### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Identity coverage | Share of human and machine identities that are individually attributable and use strong authentication | Tracks removal of shared and default accounts |
| Asset visibility | Inventoried assets divided by assets estimated to exist | Tracks the foundation for posture decisions |
| Flow coverage | $C = F_{enforced} / F_{total}$, enforced flows divided by observed flows | Tracks how much traffic is under explicit policy |
| Standing privilege count | Accounts with permanent elevated or vendor access | Should trend toward zero |
| Time to revoke | Time from decision to effective loss of access | Measures enforcement latency and session TTL design |
| Rule hygiene | Share of rules with owner, justification, and review date | Tracks policy decay |
| Denied-flow review rate | Reviewed denials divided by total denials | Shows whether telemetry is used |
| Failover validation | Date and result of last control-plane failure test | Tracks survivability |

### Common Pitfalls

- **Treating Zero Trust as a product purchase** instead of an architecture and operating model.
- **Putting the PDP in the real-time path,** or making controllers depend on an online decision for cyclic communication.
- **Cloud-only PDPs** that leave a plant without policy services during WAN loss.
- **Imposing interactive MFA on operators in emergency workflows** without a tested break-glass design.
- **Automatic isolation of controllers or safety systems** triggered by an anomaly score.
- **Assuming MAB is strong identity.** MAC addresses are spoofable, so pair MAB with port limits and PEPs.
- **Compensatory scoring without gates,** letting a strong device score offset failed authentication.
- **Ignoring Layer 2 and multicast behavior** when inserting PEPs, causing cell outages.
- **Leaving side doors:** unmanaged cellular routers, dual-homed engineering laptops, and vendor-installed VPN boxes.
- **Shared credentials and shared management planes** between IT and OT infrastructure.
- **Overlooking the engineering workstation,** which holds credentials and project files for many controllers.
- **Certificate sprawl:** unmanaged expiry and trust lists that cause outages or silent trust of unknown parties.
- **Stale policy:** rules and exceptions without owners or expiry dates.
- **Skipping safety review** for controls that touch the safety zone.

**Key Points**

- Zero Trust removes implicit trust based on network location and requires per-request authentication, authorization, and continuous evaluation, with a PDP (Policy Engine plus Policy Administrator) steering PEPs in the data path.
- In OT, the principles hold but the implementation must adapt: agentless assets are protected by network PEPs and bump-in-the-wire appliances, and protocol-native security is used wherever devices support it.
- IEC 62443 zones, conduits, and security levels give the structure, and Zero Trust adds identity-driven, dynamic enforcement on conduits. Higher SL-T implies stricter thresholds and shorter sessions.
- Safety and availability take precedence. Keep the PDP out of real-time data paths, make safety functions independent of it, and define fail behavior per asset class.
- A trust algorithm combines hard gates (authentication, safety-zone rules) with a weighted score and action-based thresholds, using a step-up band for borderline cases.
- Remote and vendor access is the highest-priority use case: brokered through the IDMZ, JIT, MFA-protected, recorded, and tied to change management.
- Machine identities (certificates, mutual TLS, broker ACLs, OPC UA trust lists) are as important as human identities, and edge gateways are common pivot points.
- Automated response must be tiered, with human approval for controller-affecting actions and no automated isolation of safety systems.
- Adoption is incremental: protect surface first, passive discovery, lab validation, monitor mode, then progressive enforcement, with metrics and recertification to prevent policy decay.
- Behavior of PEPs, protocol parsers, and failover varies by product and configuration, so test in representative conditions before enforcement.

**Conclusion**

Zero Trust in industrial networks is the move from "inside the perimeter means trusted" to "every request is verified, scoped, and observed," while respecting that a plant exists to run safely and continuously. It combines strong identity for people and machines, enforcement at the boundaries of cells and zones, command-level control for legacy protocols, brokered and time-bound third-party access, and telemetry-driven policy. Its success depends on engineering decisions peculiar to OT: keeping decisions out of cyclic traffic paths, designing for survivability, preserving safety independence, protecting legacy assets through compensating controls, and rolling out enforcement gradually from observation to blocking. Organizations that align it with IEC 62443 zones and conduits, validate it in a lab, and sustain it through monitoring and governance gain a durable reduction in attack surface and blast radius without trading away availability.

**Related Topics**

- IEC 62443-3-2 zone and conduit risk assessment and security level assignment
- Industrial DMZ architecture and brokered data exchange patterns
- Industrial firewall deep packet inspection and command-level filtering
- OPC UA security model: certificates, trust lists, and Reverse Connect
- CIP Security, Modbus/TCP Security, DNP3 Secure Authentication, and IEC 62351
- Privileged access management and session recording for OT
- PKI design and certificate lifecycle management for industrial devices
- 802.1X, MAB, and device profiling in OT networks
- Passive OT asset discovery and anomaly detection
- Software-defined perimeters and ZTNA for industrial remote access
- Policy-as-code and configuration management for OT security controls
- Incident response and tiered containment playbooks for OT
- Functional safety (IEC 61511 and IEC 61508) and cybersecurity interaction