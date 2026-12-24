## Zero Trust Principles Applied to OT


Zero Trust is a security model that removes implicit trust based on network location and requires every access request to be authenticated, authorized, and continuously evaluated against policy, using the best available context about identity, device, and behavior. Applied to Operational Technology (OT), the model must be adapted to constraints that IT-centric implementations often ignore: deterministic real-time protocols, safety-critical processes, decades-long asset lifecycles, unpatchable legacy controllers, and a strict priority on availability and human safety over confidentiality.

The foundational reference is NIST SP 800-207 (Zero Trust Architecture), which defines the model in terms of a Policy Decision Point (PDP), a Policy Enforcement Point (PEP), and supporting data sources. NIST SP 800-82 Rev. 3 (Guide to OT Security), ISA/IEC 62443 (zones, conduits, and foundational requirements), and CISA's Zero Trust Maturity Model provide the OT-relevant context. Zero Trust in OT is best understood as an evolution of defense in depth: it keeps the Purdue-style zone and conduit segmentation, then adds identity-centric, policy-driven, per-session control on top of it.

### Why Traditional OT Trust Models Fail

Legacy industrial networks were designed around a "trusted interior" assumption. Several properties of that design create risk:

- **Flat or weakly segmented networks:** Once an attacker reaches Level 2 or Level 3, protocols such as Modbus/TCP, EtherNet/IP (CIP), PROFINET, S7comm, and DNP3 typically accept commands from any reachable peer.
- **Protocols without authentication or encryption:** Many industrial protocols in their basic forms have no native authentication, integrity protection, or confidentiality, so network position effectively equals authority.
- **Implicit trust in the perimeter:** A single VPN or firewall boundary is treated as sufficient, so a compromised credential or vendor tunnel inherits broad reach.
- **Shared and static credentials:** Default or shared passwords on HMIs, engineering workstations, and controllers persist for years.
- **Long asset lifecycles:** Controllers and drives in service for 15 to 30 years cannot always run agents, support modern cryptography, or be patched on IT timelines.
- **Blind spots:** Lack of asset inventory and passive visibility means unmanaged devices and undocumented connections go unnoticed.

**Key Points**

- Zero Trust replaces "trust because you are inside" with "trust only what is verified for this specific request."
- In OT, the goal is to reduce blast radius and make unauthorized lateral movement and unauthorized commands detectable and blockable, without disrupting the process.
- Safety and availability constraints mean enforcement must often be network-based and compensating rather than agent-based on the asset itself.

### Core Zero Trust Tenets Mapped to OT

NIST SP 800-207 lists seven tenets. Each has a distinct OT interpretation.

| NIST 800-207 Tenet | Generic Meaning | OT Interpretation |
| --- | --- | --- |
| All data sources and computing services are resources | Treat every asset as a resource to protect | PLCs, RTUs, HMIs, historians, safety controllers, network gear, and engineering laptops are all resources with defined owners and policies |
| All communication is secured regardless of network location | No implicit trust from location | Authenticate and, where feasible, encrypt conduits; use protocol-aware allow-listing where the protocol itself is unauthenticated |
| Access is granted per session | No standing broad access | Just-in-time, ticket-bound engineering and vendor sessions; per-connection re-evaluation |
| Access is determined by dynamic policy | Identity, device state, behavior, environment | Include operational context such as maintenance window, plant mode (running vs. shutdown), and change-ticket validity |
| Integrity and security posture of assets is monitored | Continuous diagnostics | Passive asset discovery, firmware and configuration baselining, logic-integrity checks |
| Authentication and authorization are dynamic and strictly enforced before access | Verify before allowing | MFA for humans; certificate or allow-list identity for machines; step-up for high-risk actions such as logic download |
| Collect as much information as possible to improve posture | Telemetry-driven improvement | OT-aware network detection, protocol-level logging, and SIEM correlation to refine policy |

### Guiding Principles Adapted for Industrial Environments

#### Never Trust, Always Verify (Within Safety Limits)

Every access decision is evaluated, but verification must never introduce latency or failure modes into real-time control loops. Verification is therefore concentrated at conduits and management planes (engineering access, remote access, cross-zone flows) rather than inline on deterministic control traffic between a PLC and its I/O.

#### Assume Breach

Design as if an adversary already holds a foothold in the enterprise network or on a vendor laptop. Consequences for OT design:

- Limit what any single compromised identity or host can reach.
- Detect anomalous protocol behavior (for example, a new source issuing a program-download command).
- Preserve the ability to isolate a zone quickly and to operate safely in a degraded, disconnected state.

#### Least Privilege

Grant the minimum access, for the minimum time, to the minimum assets. In OT this includes controller-level privileges (read-only versus program-download), network reachability (specific source, destination, and port tuples), and physical mode controls (RUN/PROG key-switch positions).

#### Microsegmentation

Extend zone-and-conduit segmentation down to the cell, line, or even device-group level so that a compromise in one cell cannot traverse to another. Microsegmentation in OT is usually implemented with industrial firewalls, VLANs with access control lists, private VLANs, and protocol-aware inspection rather than host agents.

#### Continuous Monitoring and Validation

Trust decisions are revisited throughout a session and across time, using telemetry from identity systems, network sensors, and configuration integrity checks.

#### Safety and Availability Take Precedence

A Zero Trust control that could halt a process, block a safety function, or delay a time-critical message is unacceptable. Policy failure modes must be defined explicitly (for example, fail-open for certain safety-related paths with compensating monitoring, versus fail-closed for remote engineering sessions).

**Key Points**

- Prioritize identity and policy at the management and remote-access planes first; these carry the highest risk and the lowest safety impact from added controls.
- Keep real-time control traffic on deterministic paths, and protect it through segmentation and monitoring rather than inline cryptographic processing where the device cannot support it.

### Zero Trust Architecture Components in an OT Context

NIST 800-207 describes logical components. Their OT realizations are as follows.

| Logical Component | Role | Typical OT Implementation |
| --- | --- | --- |
| Policy Engine (PE) | Decides whether to grant access | Central policy service in the enterprise or Industrial DMZ, fed by identity, ticketing, and threat data |
| Policy Administrator (PA) | Establishes or tears down the session path | PAM broker, ZTNA controller, or gateway orchestrator |
| Policy Enforcement Point (PEP) | Enforces the decision at the resource | Industrial firewall, jump host, application proxy, or unidirectional gateway at a conduit |
| Identity provider / directory | Authenticates users and services | Federated IdP with MFA; separate OT identity realm where practical |
| Device / asset inventory | Knows what exists and its posture | Passive OT discovery tool plus CMDB |
| Data and telemetry sources | Feed dynamic policy | SIEM, OT NDR, vulnerability data, change-management system, threat intelligence |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Zero Trust Architecture for OT (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Zero Trust Architecture for OT (svg_diagram)</text>
<rect x="20" y="45" width="860" height="120" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Control Plane (Policy Decision)</text>
<rect x="50" y="80" width="170" height="70" fill="#fff" stroke="#374151" />
<text x="135" y="105" text-anchor="middle">Policy Engine</text>
<text x="135" y="124" text-anchor="middle" font-size="11">Risk-based decision</text>
<rect x="250" y="80" width="170" height="70" fill="#fff" stroke="#374151" />
<text x="335" y="105" text-anchor="middle">Policy Administrator</text>
<text x="335" y="124" text-anchor="middle" font-size="11">Session broker / PAM</text>
<rect x="450" y="80" width="200" height="70" fill="#fff" stroke="#374151" />
<text x="550" y="105" text-anchor="middle">Identity + MFA</text>
<text x="550" y="124" text-anchor="middle" font-size="11">Users, vendors, services</text>
<rect x="680" y="80" width="180" height="70" fill="#fff" stroke="#374151" />
<text x="770" y="105" text-anchor="middle">Context Sources</text>
<text x="770" y="124" text-anchor="middle" font-size="11">Ticket, inventory, SIEM, NDR</text>
<rect x="20" y="190" width="860" height="70" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="30" y="210" font-weight="bold">Subjects</text>
<rect x="60" y="222" width="180" height="30" fill="#fff" stroke="#374151" />
<text x="150" y="242" text-anchor="middle">Engineer (managed PAW)</text>
<rect x="270" y="222" width="180" height="30" fill="#fff" stroke="#374151" />
<text x="360" y="242" text-anchor="middle">Vendor (JIT, scoped)</text>
<rect x="480" y="222" width="180" height="30" fill="#fff" stroke="#374151" />
<text x="570" y="242" text-anchor="middle">Enterprise application</text>
<rect x="690" y="222" width="170" height="30" fill="#fff" stroke="#374151" />
<text x="775" y="242" text-anchor="middle">Automated service</text>
<rect x="150" y="285" width="600" height="40" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="310" text-anchor="middle" font-weight="bold">Policy Enforcement Points (firewall, jump host, proxy, unidirectional gateway)</text>
<rect x="20" y="350" width="860" height="190" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="370" font-weight="bold">Protected Resources (microsegmented cells and zones)</text>
<rect x="50" y="385" width="250" height="140" fill="#fff" stroke="#374151" />
<text x="175" y="405" text-anchor="middle" font-weight="bold">Cell A</text>
<text x="175" y="430" text-anchor="middle" font-size="12">PLC, HMI, drives</text>
<text x="175" y="450" text-anchor="middle" font-size="11">Allow-listed conduits only</text>
<rect x="325" y="385" width="250" height="140" fill="#fff" stroke="#374151" />
<text x="450" y="405" text-anchor="middle" font-weight="bold">Cell B</text>
<text x="450" y="430" text-anchor="middle" font-size="12">PLC, HMI, drives</text>
<text x="450" y="450" text-anchor="middle" font-size="11">No lateral path to Cell A</text>
<rect x="600" y="385" width="260" height="140" fill="#fff" stroke="#374151" stroke-dasharray="5,3" />
<text x="730" y="405" text-anchor="middle" font-weight="bold">Safety Zone (SIS)</text>
<text x="730" y="430" text-anchor="middle" font-size="12">Isolated; strictest policy</text>
<text x="730" y="450" text-anchor="middle" font-size="11">Procedural and physical controls</text>
<line x1="450" y1="150" x2="450" y2="190" stroke="#111" stroke-width="2" />
<line x1="450" y1="260" x2="450" y2="285" stroke="#111" stroke-width="2" />
<line x1="300" y1="325" x2="175" y2="385" stroke="#111" stroke-width="2" />
<line x1="450" y1="325" x2="450" y2="385" stroke="#111" stroke-width="2" />
<line x1="600" y1="325" x2="730" y2="385" stroke="#111" stroke-width="2" />
<line x1="220" y1="115" x2="250" y2="115" stroke="#111" stroke-width="2" />
<line x1="420" y1="115" x2="450" y2="115" stroke="#111" stroke-width="2" />
</svg>

### The Five Pillars Applied to OT

CISA's Zero Trust Maturity Model organizes capabilities into identity, devices, networks, applications and workloads, and data, supported by cross-cutting visibility, automation, and governance. The OT translation follows.

#### Identity

- **Human users:** Named accounts with MFA. Prefer phishing-resistant authenticators (FIDO2/WebAuthn, certificates) for privileged OT access. Eliminate shared operator and vendor accounts wherever the platform allows.
- **Machine and service identities:** Where protocols support it, use certificates (for example, OPC UA application instance certificates, or 802.1X/MAB for network admission). For protocols lacking identity, treat the source IP, MAC, and role as a weak identity and compensate with strict allow-listing and behavioral monitoring.
- **Separation of identity realms:** Isolate OT identity from enterprise identity so that a compromise of the corporate directory does not automatically grant OT authority.
- **Authorization tied to role and context:** Role-based access aligned with job function, combined with context such as an active change ticket.

#### Devices

- **Asset inventory and classification:** Passive discovery (for example, span/TAP-based protocol dissection) builds an authoritative inventory without active scanning that could disturb fragile devices.
- **Posture for managed endpoints:** Engineering workstations and jump hosts can support posture checks (patch level, EDR, disk encryption, application allow-listing).
- **Posture for unmanaged or legacy OT devices:** These cannot host agents. Enforce controls externally through network segmentation, allow-listed conduits, and configuration-integrity monitoring.
- **Network admission control:** 802.1X where supported; MAC-based authentication or port security for devices that lack supplicants, with the understanding that MAC-based methods are weaker and spoofable.

#### Networks

- **Zone-and-conduit segmentation (ISA/IEC 62443):** The structural foundation. Each conduit has a defined Security Level target and explicit allow-list.
- **Microsegmentation:** Cell-level or function-level isolation using industrial firewalls, VLAN ACLs, and protocol-aware rules.
- **Industrial DMZ:** No direct traffic between enterprise and control zones; sessions terminate and are re-originated.
- **Encrypted conduits where feasible:** IPsec or TLS between sites and enclaves; secure variants of protocols (for example, OPC UA with security modes, or vendor secure-communication options) where the device generation supports them.
- **Unidirectional gateways:** For one-way data export from high-consequence zones.
- **Deny by default:** Explicit, minimal allow rules; log and review denies.

#### Applications and Workloads

- **Engineering and management applications:** Reached only through brokered sessions (jump hosts, PAM, ZTNA-style per-application access) rather than network-level tunnels.
- **Application allow-listing:** On HMIs, engineering workstations, and jump hosts, permit only approved executables.
- **Protocol-aware control:** Use deep packet inspection to permit specific function codes and block dangerous ones (for example, allow Modbus read functions while blocking write or program-download functions from unauthorized sources).
- **Secure software supply chain:** Verify hashes and signatures for firmware and project files; stage through a scanning broker.

#### Data

- **Classification and flow control:** Identify which data must leave control zones (for example, historian replication) and constrain flows to defined conduits.
- **Integrity first:** In OT, integrity and availability of process data and control logic usually outweigh confidentiality. Protect controller logic, setpoints, and configuration baselines against unauthorized modification.
- **Backup and recovery:** Maintain tested, offline copies of controller projects and configurations.

#### Cross-Cutting: Visibility, Automation, and Governance

- **Visibility:** OT-aware NDR, protocol logging, and SIEM correlation of identity, network, and change events.
- **Automation:** Automated session expiry, credential rotation, and quarantine actions, applied carefully so that automation never actuates a process-affecting change.
- **Governance:** Policies aligned with management of change, risk assessment, and regulatory requirements.

### Dynamic Policy with Operational Context

A distinguishing feature of Zero Trust in OT is that policy inputs include operational state, not just IT signals. Example decision logic (conceptual):

```text
POLICY remote_logic_download

  SUBJECT   : user.role = "control_engineer"
  ACTION    : plc.program_download
  RESOURCE  : plc.cell = "Line-A"

  REQUIRE   :
    - user.mfa = phishing_resistant
    - device.posture = compliant (managed PAW)
    - ticket.status = approved AND ticket.assets CONTAINS resource
    - now WITHIN ticket.maintenance_window
    - plant.mode IN ("planned_shutdown", "maintenance")     # not "running production"
    - session.origin = brokered_jump_host
    - step_up_auth = completed
  ON_DENY   : log + alert + notify OT owner
  ON_ALLOW  : record session; enforce read-back verification after download
```

**Key Points**

- Including plant mode and change-ticket validity in the policy blocks high-risk actions during production even for otherwise-authorized identities.
- Behavior of these integrations depends on the specific products and their APIs; validate that each data source (ticketing, plant-mode signal) can be consumed reliably before relying on it for enforcement.

### Enforcing Zero Trust for Unauthenticated Industrial Protocols

Many legacy protocols carry no identity. Compensating enforcement techniques include:

1. **Source-based allow-listing:** Only designated engineering stations, HMIs, or servers may communicate with a controller.
2. **Function-code filtering:** Deep packet inspection permits reads and blocks writes, downloads, or firmware operations except from approved sources and windows.
3. **Conduit termination and re-origination:** Break the session at a proxy or broker so an attacker cannot tunnel raw protocol traffic through.
4. **Behavioral baselining:** Learn normal communication pairs, frequencies, and commands, then alert on deviations.
5. **Secure protocol migration:** Where devices allow, move to authenticated and encrypted variants (for example, OPC UA with signing and encryption). Support varies by vendor and firmware generation.

Example industrial firewall rule expressed conceptually (syntax varies by product):

```text
# Cell A firewall
RULE 10  ALLOW  src=HMI-A1   (10.10.1.20)  dst=PLC-A1 (10.10.1.11)  proto=modbus_tcp  func=READ_*          # Runtime monitoring
RULE 20  ALLOW  src=EWS-A1   (10.10.1.30)  dst=PLC-A1 (10.10.1.11)  proto=cip         func=ANY   window=maintenance  ticket=required
RULE 30  DENY   src=ANY      dst=PLC-A1                              proto=ANY         func=WRITE|DOWNLOAD|FIRMWARE   LOG+ALERT
RULE 99  DENY   ANY -> ANY   LOG
```

### Implementation Approach: A Phased Roadmap

Zero Trust in OT is a multi-year journey. A pragmatic sequence reduces risk while delivering value early.

```mermaid
flowchart TD
    A[Phase 0: Discover and Assess<br/>Passive asset inventory, data-flow mapping,<br/>risk assessment, define crown-jewel processes] --> B[Phase 1: Secure Access Planes<br/>MFA, jump hosts, PAM, vendor JIT access,<br/>Industrial DMZ, remove direct paths]
    B --> C[Phase 2: Segment and Contain<br/>Zones and conduits, allow-list firewalls,<br/>cell-level microsegmentation]
    C --> D[Phase 3: Protocol-Aware Enforcement<br/>Function-code filtering, behavioral baselines,<br/>configuration and logic integrity monitoring]
    D --> E[Phase 4: Dynamic Policy and Automation<br/>Context-aware decisions: tickets, plant mode,<br/>automated session expiry and rotation]
    E --> F[Phase 5: Continuous Improvement<br/>Metrics, red/purple teaming, tabletop exercises,<br/>policy refinement, lifecycle modernization]
    F -.feedback.-> A
```

#### Phase Details

1. **Discover and assess:** Build the asset inventory and communication map before writing policy. Enforcing on an unknown baseline risks breaking legitimate flows.
2. **Secure access planes:** Address remote and engineering access first. These are the highest-risk paths and the least likely to affect real-time control.
3. **Segment and contain:** Introduce zones and conduits, then progressively narrow allow-lists. Use monitor-only (alert) mode before enforcement to validate that rules do not block legitimate traffic.
4. **Protocol-aware enforcement:** Add function-code controls and behavioral detection once flows are understood.
5. **Dynamic policy:** Integrate ticketing, plant-mode, and threat signals into decisions.
6. **Continuous improvement:** Measure, test, and iterate.

### Illustrative Scenario: Vendor Maintenance Under Zero Trust

Consider a vendor updating controller firmware.

**Traditional model:** The vendor has a standing VPN into the plant network, uses a shared account, and connects directly to the PLC from a laptop. A compromised vendor laptop provides broad reach and no attribution.

**Zero Trust model:**

1. The vendor submits a ticket naming the specific PLC, window, and justification. The plant OT owner approves it.
2. The Policy Administrator provisions a time-boxed, scoped entitlement.
3. The vendor authenticates with phishing-resistant MFA to a gateway in the Industrial DMZ.
4. The session is brokered to a hardened jump host; the vendor never receives a routable path to the OT network.
5. Firmware is uploaded to a staging area, scanned, hash-verified, and approved before promotion inward.
6. The firewall permits the engineering protocol only from the jump host to that one PLC during the window.
7. Site staff shadow the live session and may terminate it. Everything is recorded.
8. At window end, access and credentials are revoked. Configuration integrity is verified against the baseline.

**Output (illustrative audit trail):**

```text
2025-.. 09:58:12  TICKET-4821 approved (asset=PLC-A1, window=10:00-12:00, approver=ot.owner)
2025-.. 10:01:07  AUTH vendor.jdoe MFA=fido2 result=success source=gateway
2025-.. 10:01:44  SESSION start id=7f3a broker=jumphost-01 target=PLC-A1 recorded=yes
2025-.. 10:14:30  FILE firmware_v2.3.bin sha256=<verified vs vendor manifest> scan=clean promoted
2025-.. 10:16:02  ENFORCE fw-A allow cip src=jumphost-01 dst=PLC-A1 (rule 20, ticket=4821)
2025-.. 11:20:55  SESSION end id=7f3a duration=79m
2025-.. 11:21:10  REVOKE entitlement vendor.jdoe; credentials rotated
2025-.. 11:22:30  INTEGRITY plc-a1 config hash matches approved baseline (post-change)
```

### Challenges and Limitations Specific to OT

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Legacy devices lack authentication, encryption, and agents | Cannot enforce identity at the device | Network-based enforcement, protocol filtering, isolation, compensating monitoring |
| Real-time and latency sensitivity | Inline inspection may violate timing | Enforce at conduits and management planes; avoid inline processing on deterministic loops |
| Safety certification and vendor support | Changes may invalidate certifications or warranties | Coordinate with vendors; validate in test environments; follow management of change |
| Patching constraints | Vulnerabilities persist | Virtual patching via network controls; compensating segmentation |
| Limited maintenance windows | Slow rollout | Phase changes to planned outages; use monitor-only mode before enforcing |
| Skills gap between IT and OT teams | Misconfiguration risk | Joint governance; OT-aware tooling; cross-training |
| Availability over confidentiality | Standard IT trade-offs invert | Prioritize integrity and availability; define explicit fail-open/fail-closed behavior |
| Vendor-managed and third-party systems | Opaque, hard-to-control paths | Contractual requirements; brokered, recorded, time-boxed vendor access |
| Cost and asset lifecycle mismatch | Full modernization impractical | Risk-prioritized, incremental adoption; align with capital refresh cycles |

**Key Points**

- Zero Trust in OT is a strategy and a set of principles, not a single product. Vendors marketing "Zero Trust" solutions should be evaluated against the specific protocols, safety constraints, and asset generations in the environment.
- Fail-safe behavior must be designed and tested deliberately: define what happens when the policy engine, identity provider, or broker is unreachable, and confirm the process remains safe.

### Monitoring, Metrics, and Validation

Effective programs measure whether Zero Trust controls are working.

- **Coverage metrics:** Percentage of assets inventoried, percentage of conduits with allow-list policy, percentage of privileged sessions brokered and recorded.
- **Exposure metrics:** Number of direct, unbrokered paths into control zones; count of standing vendor accounts; number of shared credentials remaining.
- **Detection metrics:** Time to detect unauthorized engineering commands; alert fidelity for protocol-anomaly rules.
- **Integrity metrics:** Frequency and results of controller logic and configuration baseline comparisons.
- **Validation activities:** Purpose-built red-team or purple-team exercises in test environments, tabletop incident scenarios, and periodic access recertification.

Example detection logic (conceptual):

```text
RULE unauthorized_engineering_command
  WHEN  ot_ndr.event IN ("program_download", "firmware_update", "mode_change")
  AND   source_ip NOT IN (approved_jumphost_list)
  THEN  ALERT severity=critical  ACTION=notify + capture

RULE session_without_ticket
  WHEN  session.target.zone = "control"
  AND   NOT EXISTS(ticket WHERE window CONTAINS session.start AND assets CONTAINS session.target)
  THEN  ALERT severity=high

RULE new_communication_pair
  WHEN  flow.src, flow.dst NOT IN baseline_pairs AND flow.dst.zone = "control"
  THEN  ALERT severity=medium
```

### Standards and Framework Alignment

- **NIST SP 800-207:** Zero Trust Architecture; defines tenets, PDP/PEP model, and deployment variations.
- **NIST SP 800-82 Rev. 3:** OT security guidance that maps zero-trust-style controls (segmentation, least privilege, monitoring) to industrial environments.
- **ISA/IEC 62443 series:** Zones, conduits, Security Levels, and foundational requirements (identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, resource availability). These provide the structural backbone for OT zero trust.
- **CISA Zero Trust Maturity Model:** Pillars and maturity stages (traditional, initial, advanced, optimal) adaptable to OT programs.
- **MITRE ATT&CK for ICS:** Techniques such as Valid Accounts, External Remote Services, and Unauthorized Command Message inform threat modeling and detection use cases.
- **NERC CIP (where applicable):** Electronic security perimeter, interactive remote access, and access management requirements for the North American bulk electric system.

Requirement identifiers, control numbering, and maturity criteria vary across standard and framework revisions; consult the currently published editions when mapping controls for compliance or audit.

### Implementation Checklist

1. Establish governance: joint IT/OT ownership, safety-first principles, and defined failure modes.
2. Build an authoritative asset inventory and communication map using passive techniques.
3. Identify crown-jewel processes and assets; perform an ISA/IEC 62443-style zone and conduit risk assessment.
4. Secure access planes first: MFA, jump hosts, PAM, vendor just-in-time access, and an Industrial DMZ.
5. Segment into zones and cells; implement deny-by-default, allow-listed conduits (monitor-only first, then enforce).
6. Add protocol-aware controls and behavioral baselining for unauthenticated industrial protocols.
7. Establish configuration and logic integrity baselines with periodic verification and tested backups.
8. Integrate context (tickets, plant mode, posture, threat data) into dynamic policy decisions.
9. Deploy OT-aware monitoring and SIEM correlation; define detection use cases and response playbooks.
10. Plan for degraded operation: verify the process runs safely if policy infrastructure is unavailable.
11. Measure coverage, exposure, and detection; run periodic exercises and access recertification.
12. Align asset lifecycle and procurement to require modern security capabilities (authentication, encryption, logging) in new equipment.

### Conclusion

Zero Trust applied to OT retains the structural discipline of zones, conduits, and defense in depth, then removes implicit trust by requiring per-session verification, least privilege, and continuous monitoring, concentrated at conduits and management planes where enforcement is safe and effective. Because much of the installed base cannot authenticate or encrypt, network-based and protocol-aware compensating controls carry much of the load, while safety and availability constraints shape every design choice, including explicit failure modes. Success comes from a phased, risk-prioritized program: discover assets, secure access paths, segment and contain, add protocol-level enforcement, and mature toward context-aware dynamic policy, validated continuously through metrics and exercises.

**Related Topics**

- ISA/IEC 62443 zone and conduit risk assessment and Security Level targeting
- Microsegmentation techniques and industrial firewall policy for OT
- Privileged Access Management and just-in-time access for OT
- Passive OT asset discovery and network detection and response (NDR)
- Secure by Design principles and secure product development lifecycle for industrial equipment
- OPC UA security modes, certificates, and secure protocol migration
- Zero Trust Network Access (ZTNA) for industrial remote access
- Controller logic integrity monitoring and configuration baselining
- Vendor and supply chain risk management in OT
- Incident response and safe isolation procedures for industrial environments