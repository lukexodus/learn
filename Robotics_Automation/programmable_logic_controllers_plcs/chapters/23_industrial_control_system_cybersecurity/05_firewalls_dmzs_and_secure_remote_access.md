## Firewalls, DMZs, and Secure Remote Access


### Overview

A **firewall** is a network security device or software function that permits or denies traffic between network segments according to a defined policy. A **Demilitarized Zone (DMZ)** is an intermediate network segment placed between a trusted and a less-trusted network so that services shared across the boundary can be brokered rather than reached directly. In industrial environments, the boundary between corporate IT and the control network is implemented as an **Industrial DMZ (IDMZ)**, positioned at Level 3.5 of the Purdue Model. **Secure remote access** is the set of architectural and procedural controls that allow employees, vendors, and integrators to reach control assets without creating an uncontrolled path into the process network.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, logic, and outputs. PLCs typically lack strong authentication and cannot host security agents, so the network devices around them (firewalls, IDMZ brokers, remote access gateways) carry much of the protection burden.

The **Purdue Model** is a hierarchical reference architecture: Level 0 (process), Level 1 (basic control), Level 2 (area supervisory), Level 3 (site operations), Level 3.5 (IDMZ), Levels 4-5 (business and enterprise). **ISA/IEC 62443** describes segmentation through **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths between zones). Firewalls and IDMZ brokers are the primary enforcement points of conduits.

**Key Points**

- Firewalls enforce conduit policy; the IDMZ ensures that no session runs directly between IT and OT.
- Remote access is one of the most common intrusion paths into industrial networks, so it deserves dedicated architecture: brokered sessions, multi-factor authentication (MFA), least privilege, time limits, and recording.
- Industrial firewalls should respect determinism, availability, and safety: a security device must not become a single point of failure for the process.
- Product features, protocol support, and failure behavior vary by vendor and firmware; validate designs against product documentation and site safety requirements.

### Firewall Fundamentals

#### Firewall Types

| Type | Operation | OT Relevance |
| --- | --- | --- |
| Packet filter / ACL | Stateless filtering on source/destination address, port, protocol | Fast and simple; suitable for coarse control on Layer 3 switches inside a cell |
| Stateful firewall | Tracks connection state; allows return traffic for permitted sessions | Baseline for inter-zone conduits |
| Application-layer / proxy | Terminates and re-originates sessions; inspects application content | Useful in the IDMZ for HTTP(S), RDP, file transfer |
| Next-generation firewall (NGFW) | Adds application identification, intrusion prevention, user identity, TLS inspection | Common at the IT/IDMZ boundary; less suited to real-time control paths |
| Industrial firewall with deep packet inspection (DPI) | Understands protocols such as Modbus, EtherNet/IP (CIP), S7comm, DNP3, OPC, and filters by function code or object | Can block unsafe commands (CPU stop, program download, write to protected registers) |
| Host firewall | Software firewall on a workstation or server | Applies to Level 2-3 hosts; typically unavailable on controllers |
| Unidirectional gateway (data diode) | Hardware-enforced one-way transfer | Suits one-way data export from high-consequence zones |

#### Deployment Modes

| Mode | Description | Consideration |
| --- | --- | --- |
| Routed (Layer 3) | Firewall sits between subnets and routes traffic | Requires IP changes; clear zone boundaries |
| Transparent (bridged, Layer 2) | Firewall inserts inline without readdressing | Useful for retrofitting existing flat networks; still enforces policy |
| Virtual / per-port zone | Firewall built into an industrial switch or PLC-adjacent appliance | Cell-level protection with low footprint |
| Passive (TAP/SPAN) | Not a firewall; monitoring only | Complements enforcement without adding latency |

#### Rule Design Principles

1. **Default deny:** Everything not explicitly allowed is blocked and logged.
2. **Specific rules:** Name source host, destination host, protocol, port, and direction; avoid subnet-wide or "any" rules.
3. **Directionality:** Prefer OT-initiated (outbound) sessions toward the IDMZ over inbound sessions into OT.
4. **Function-code awareness:** Where DPI is available, allow read operations broadly and restrict write, download, and mode-change functions to named engineering hosts and maintenance windows.
5. **Documentation:** Each rule carries an owner, purpose, and review date.
6. **Order and shadowing:** Review rule order so that broad rules do not hide specific ones.
7. **Logging:** Log denies and log allows for sensitive conduits, and forward logs centrally.

#### Sample Conduit Rule Set

```plaintext
Conduit C1: Enterprise (L4-5) -> IDMZ (L3.5)
  ALLOW  ERP-Server           -> Historian-Replica   TCP/443            HTTPS
  ALLOW  Admin-Group          -> Jump-Server         TCP/443 (gateway)  MFA required
  DENY   ANY                  -> L3, L2, L1, L0      direct access      log and alert

Conduit C2: IDMZ (L3.5) -> Site Operations (L3)
  ALLOW  Jump-Server          -> EWS-01              TCP/3389 (RDP)     session recorded
  ALLOW  Patch-Relay          -> OT-Servers          TCP/443            scheduled window
  DENY   ANY                  -> ANY                 log and alert

Conduit C3: Site Operations (L3) -> Cell (L1-2)
  ALLOW  EWS-01               -> PLC-L1              TCP/44818 (EtherNet/IP)  time-restricted, logged
  ALLOW  Historian            -> PLC-L1              TCP/4840 (OPC UA, signed and encrypted)
  DENY   ANY                  -> PLC-L1              log and alert

OT-initiated replication:
  ALLOW  Historian (L3)       -> Historian-Replica (IDMZ)   vendor replication port
```

Port numbers are common defaults (EtherNet/IP explicit messaging 44818, OPC UA 4840, Modbus/TCP 502, S7comm 102, RDP 3389, HTTPS 443) and depend on configuration.

#### Protocol Considerations

| Protocol | Typical Ports | Firewall Note |
| --- | --- | --- |
| Modbus/TCP | TCP 502 | No authentication; filter function codes where possible (for example allow 03 read, restrict 05/06/15/16 writes) |
| EtherNet/IP (CIP) | TCP 44818, UDP 2222 | Implicit I/O uses multicast/UDP and is usually kept within a cell; CIP Security adds authentication and encryption on supported devices |
| PROFINET | Layer 2 real-time (RT/IRT), UDP 34962-34964 | Real-time traffic is Layer 2 and generally not routed or inspected; keep inside the cell |
| S7comm | TCP 102 | Program download and CPU control functions are inspection targets |
| OPC UA | TCP 4840 (configurable) | Single-port and firewall-friendly; use SignAndEncrypt security mode |
| OPC Classic (DCOM) | TCP 135 plus dynamic ports | Difficult to firewall; use OPC tunnelers or migrate to OPC UA |
| DNP3 | TCP/UDP 20000 | Secure Authentication variants exist |
| IEC 60870-5-104 | TCP 2404 | Filter by type identifiers where supported |

### The Industrial DMZ (IDMZ)

#### Purpose

The IDMZ terminates sessions from IT so that no direct path exists between corporate systems and control networks. It hosts brokered services, and any compromise of an IDMZ host must still face a second firewall before reaching Level 3.

#### Typical IDMZ Services

| Service | Function |
| --- | --- |
| Jump server / remote access gateway | Authenticated, recorded entry point for remote and vendor sessions |
| Historian replica / data broker | Business users query replicated data instead of the production historian |
| Patch relay (WSUS or equivalent mirror) | Stages tested updates for OT hosts |
| Antivirus / allowlist update mirror | Signature or policy distribution without direct internet access from OT |
| File transfer / malware scanning station | Controlled ingress of files and vendor deliverables |
| MQTT / OPC UA broker | Publish-subscribe data exchange for IIoT and analytics |
| Directory services (read-only replica or separate OT directory) | Authentication support without extending the corporate domain into OT |
| Time source relay | Synchronized time for logging |
| Logging collector / SIEM forwarder | Central log aggregation |

#### IDMZ Topologies

| Topology | Description | Trade-off |
| --- | --- | --- |
| Dual firewall (two vendors or two units) | Outer firewall (IT side) and inner firewall (OT side) with the IDMZ between them | Strong separation; higher cost |
| Single firewall, three-legged | One firewall with interfaces for IT, IDMZ, and OT | Lower cost; the firewall is a single point of failure and a single policy plane |
| Redundant pair | Active/standby or active/active firewalls in each position | Resilience for the boundary |

```mermaid
flowchart TD
    E[Enterprise, Levels 4-5] --> FW1[Outer firewall]
    FW1 --> DMZ[IDMZ Level 3.5: jump server, historian replica, patch relay, broker]
    DMZ --> FW2[Inner firewall]
    FW2 --> L3[Site Operations Level 3]
    L3 --> L12[Cells Levels 1-2]
    E -. no direct path .-x L3
    E -. no direct path .-x L12
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="monospace" font-size="12">
<title>(svg_diagram) Industrial DMZ with Dual Firewalls and Remote Access Broker</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" stroke="#999999" />
<text x="390" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) Industrial DMZ with Dual Firewalls and Remote Access Broker</text>
<rect x="30" y="40" width="720" height="60" fill="#e8f0ff" stroke="#000000" />
<text x="45" y="62" font-weight="bold">Enterprise (Levels 4-5)</text>
<text x="45" y="82">ERP, business users, VPN / ZTNA entry with MFA</text>
<rect x="250" y="115" width="280" height="26" fill="#fde8e8" stroke="#000000" />
<text x="390" y="133" text-anchor="middle">Outer firewall</text>
<rect x="30" y="155" width="720" height="100" fill="#fff3cd" stroke="#000000" stroke-dasharray="6,3" />
<text x="45" y="177" font-weight="bold">IDMZ (Level 3.5)</text>
<rect x="50" y="190" width="150" height="50" fill="#ffffff" stroke="#000000" />
<text x="125" y="210" text-anchor="middle">Jump server</text>
<text x="125" y="228" text-anchor="middle">MFA, recording</text>
<rect x="220" y="190" width="150" height="50" fill="#ffffff" stroke="#000000" />
<text x="295" y="210" text-anchor="middle">Historian replica</text>
<rect x="390" y="190" width="150" height="50" fill="#ffffff" stroke="#000000" />
<text x="465" y="210" text-anchor="middle">Patch relay</text>
<rect x="560" y="190" width="170" height="50" fill="#ffffff" stroke="#000000" />
<text x="645" y="210" text-anchor="middle">Data broker</text>
<text x="645" y="228" text-anchor="middle">(MQTT / OPC UA)</text>
<rect x="250" y="270" width="280" height="26" fill="#fde8e8" stroke="#000000" />
<text x="390" y="288" text-anchor="middle">Inner firewall</text>
<rect x="30" y="310" width="720" height="55" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="332" font-weight="bold">Site Operations (Level 3)</text>
<text x="45" y="352">Historian, MES, engineering workstation</text>
<rect x="30" y="380" width="720" height="50" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="402" font-weight="bold">Cells (Levels 1-2)</text>
<text x="45" y="420">PLCs, HMIs, drives, safety controllers in separate zones</text>

<text x="390" y="455" text-anchor="middle">All IT-to-OT sessions terminate in the IDMZ</text>

</svg>

#### IDMZ Hardening

- Hosts in the IDMZ are hardened, minimal, and patched on a defined cadence; no general-purpose browsing or email.
- Management interfaces sit on a separate management network with MFA.
- Separate credentials from the corporate directory to avoid a single credential compromise spanning IT and OT.
- Files entering OT pass through a scanning station or staged repository.
- Log everything crossing the IDMZ and forward logs to a central collector outside the IDMZ.

### Secure Remote Access

#### Threat Context

Remote access paths (vendor VPNs, remote desktop exposed to the internet, persistent modem or cellular links, shared credentials) are among the most common initial access routes into industrial networks. Design goals are to eliminate uncontrolled paths and ensure every session is authenticated, authorized, limited, and auditable.

#### Architecture Elements

| Element | Purpose |
| --- | --- |
| MFA on every remote entry | Prevents credential-only compromise |
| VPN or Zero Trust Network Access (ZTNA) gateway at the IT edge | Encrypted, authenticated entry; ZTNA grants per-application access instead of network-wide access |
| Jump server in the IDMZ | Single controlled hop; no direct connection from the remote endpoint to OT |
| Session brokering and recording | Video or keystroke recording of privileged sessions; supports audit and incident investigation |
| Privileged access management (PAM) | Credential vaulting, checkout, rotation; vendors never hold long-lived OT passwords |
| Role-based and time-boxed access | Access limited to specific assets and time windows, approved per session or work order |
| Just-in-time enablement | Remote path is disabled by default and enabled only for approved work |
| Endpoint posture checks | Verify remote device patch level, antivirus, and disk encryption where feasible |
| Protocol restriction | Only the minimum protocol (for example RDP or SSH to a specific engineering workstation) crosses the conduit |
| Local approval | Operations personnel approve or witness sessions that can affect the process |
| Monitoring and alerting | Alerts on out-of-hours sessions, unusual targets, or program downloads |

```mermaid
flowchart LR
    V[Remote engineer or vendor] --> G[MFA VPN or ZTNA gateway]
    G --> JS[IDMZ jump server, PAM, session recording]
    JS -->|Approved, time-boxed, RDP or SSH only| EWS[Engineering workstation, Level 3]
    EWS -->|Engineering protocol from named host| PLC[PLC, Level 1]
    JS -.-> LOG[Central logging and alerting]
    EWS -.-> LOG
    OP[Operations approval] -.-> JS
```

#### Remote Access Approaches Compared

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| Direct VPN into the control network | Simple to deploy | Broad network reach; a compromised endpoint exposes the whole OT network; not recommended |
| VPN to IT, then jump server in IDMZ | Session terminates at the boundary; recordable | Requires jump host maintenance |
| ZTNA / per-application access | Least privilege by design; identity-aware | Depends on vendor support for industrial protocols and on cloud availability |
| Vendor-managed remote access platforms | Built for OT workflows, approvals, recording | Third-party trust; requires contractual and technical review |
| Cellular or modem links maintained by vendors | Convenient for vendors | Bypass the IDMZ entirely; should be eliminated or brought under the same controls |
| Data diode with a separate return process | Prevents inbound attack paths | Suitable for monitoring, not for interactive engineering |

#### Remote Session Procedure

**Example**

1. The vendor submits a request referencing a work order, target asset (PLC-L1), and time window.
2. Operations and the OT security owner approve; the vendor account is enabled for the window only.
3. The vendor connects to the MFA gateway, then to the jump server, and is granted access only to EWS-01.
4. From EWS-01, the vendor uses engineering software to connect to PLC-L1 over the permitted conduit rule.
5. The session is recorded; a plant engineer observes or is on call.
6. Before any program download, the current PLC program is backed up, and the change follows management of change (MOC).
7. At the end of the window, the account and firewall rule are disabled automatically, and session logs are archived.

**Output**

- A complete audit trail: who connected, when, to which asset, what changed, and who approved.
- No standing inbound path into the control network between sessions.

### Firewall Placement Within the Plant

| Location | Purpose | Notes |
| --- | --- | --- |
| IT/IDMZ boundary | Blocks direct enterprise access | NGFW features acceptable; TLS inspection as policy allows |
| IDMZ/Level 3 boundary | Second layer; limits impact of IDMZ compromise | Prefer a different vendor or policy plane where practical |
| Level 3/cell boundary | Restricts engineering and supervisory access to control zones | Industrial DPI firewall for function-code filtering |
| Cell perimeter (per line or machine) | Protects packaged machines and skids | Compact industrial firewalls; useful for vendor-supplied equipment |
| Safety zone boundary | Tightly limits any path to safety controllers | Programming access by dedicated, controlled path only |
| Within a cell | Rarely a firewall; use port security, private VLANs, and monitoring | Preserves determinism for real-time traffic |

### Operational and Engineering Considerations

- **Determinism and latency:** Inspection adds latency and jitter. Keep real-time traffic (PROFINET IRT, motion control, implicit I/O) inside a cell and do not route it through firewalls; measure the effect of any inline device before deployment.
- **Fail behavior:** Decide whether a firewall fails open or fails closed and confirm that the process remains safe under either. Basic control and safety must not depend on Levels 3-5 or on the firewall being available.
- **Redundancy:** Use redundant firewall pairs and resilient topologies (for example MRP, PRP/HSR, RSTP) so the security device is not a single point of failure.
- **Multicast:** Configure IGMP snooping and a querier so industrial multicast does not flood zones; verify that firewalls handle required multicast or keep it within cells.
- **Environmental rating:** Field-mounted firewalls need suitable temperature, vibration, DIN-rail mounting, and redundant 24 V DC power.
- **Management plane:** Separate, hardened management network, MFA for administrators, role-based accounts, and configuration backup with version control.
- **Change management:** Rule changes follow MOC with operations sign-off and are tested offline or in a maintenance window where feasible.
- **Learning and test modes:** Some industrial firewalls offer a learning mode that observes traffic to propose rules; review and tighten proposals before enforcement. [Inference] Feature availability and quality vary by vendor.

### Monitoring, Logging, and Validation

- Forward firewall, jump server, and PAM logs to a central platform with retention aligned to policy.
- Use **passive** OT network monitoring (SPAN or TAP) to baseline communications and alert on new hosts, unexpected function codes, or program downloads.
- Alert on out-of-hours remote sessions, repeated denied connections toward controllers, and rule changes.
- Review firewall rule sets periodically; remove unused rules and verify expiry of temporary rules.
- Test that blocked paths are actually blocked using coordinated tests; avoid aggressive active scanning of live controllers, since some older devices can fault under unexpected traffic. [Inference] Behavior varies by device and firmware.
- Include boundary failure scenarios in incident exercises, such as disconnecting IT from OT while confirming the process runs autonomously.

### Alignment with Standards

| Standard / Guidance | Relevance |
| --- | --- |
| ISA/IEC 62443-3-2 | Zone and conduit partitioning and risk assessment |
| ISA/IEC 62443-3-3 | System requirements, notably FR 5 (Restricted Data Flow), FR 1 (Identification and Authentication Control), FR 6 (Timely Response to Events) |
| ISA/IEC 62443-2-4 | Service provider requirements, including secure remote access practices |
| ISA/IEC 62443-4-2 | Component requirements for network devices |
| NIST SP 800-82 | OT security guidance, including firewall and DMZ architectures |
| NERC CIP-005 | Electronic security perimeters and interactive remote access requirements for the North American bulk electric system |
| NIS2 and national OT guidance (for example CISA and NCSC) | Regulatory and advisory expectations on segmentation and remote access; applicability varies by sector and jurisdiction |

### Common Mistakes

- Permitting direct routes from corporate IT or the internet to Level 1-2, bypassing the IDMZ.
- Using "allow any" rules or subnet-wide permits that defeat zone separation.
- Building an IDMZ on a single flat rule set that provides no real inspection or second layer.
- Granting vendors standing VPN access with shared or long-lived credentials.
- Leaving cellular modems, vendor routers, or exposed remote desktop services outside the architecture.
- Enabling TLS inspection or intrusion prevention on real-time control paths without testing latency and failure behavior.
- Neglecting management-plane security: default credentials, management interfaces on production VLANs.
- Relying on a single firewall without redundancy for a process that cannot tolerate boundary loss.
- Not backing up PLC programs and firewall configurations before remote changes.
- Treating firewall deployment as complete once installed, without rule reviews, log monitoring, or periodic testing.
- Placing engineering workstations with internet or email access in Level 3.

**Conclusion**

Firewalls enforce conduit policy between zones, the IDMZ provides a brokered boundary in which all IT-to-OT sessions terminate, and secure remote access combines MFA, jump servers, privileged access management, time-boxed approval, and session recording so that external users never hold a direct path to controllers. Effective designs use default-deny specific rules, protocol-aware inspection where it is safe for timing, layered firewalls, hardened IDMZ hosts, and centrally monitored logs, while preserving determinism, redundancy, and fail-safe process behavior. Specifics vary by vendor, industry, and jurisdiction, so validate implementations against product documentation, site safety requirements, and applicable standards such as ISA/IEC 62443, NIST SP 800-82, and NERC CIP.

**Related Topics**

- Industrial DMZ reference architectures (Converged Plantwide Ethernet)
- Deep packet inspection and function-code filtering for Modbus, CIP, S7comm, and DNP3
- Data diodes and unidirectional gateways
- Privileged access management and vendor access governance
- Zero Trust Network Access for OT
- Passive OT network monitoring and anomaly detection
- OPC UA and CIP Security for authenticated, encrypted industrial communication
- Redundant network topologies (MRP, PRP, HSR, RSTP) for security devices
- Cybersecurity for Safety Instrumented Systems
- OT incident response for boundary and remote access compromise