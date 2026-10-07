## Industrial Demilitarized Zone Design


### Overview

The **Industrial Demilitarized Zone (IDMZ)** is a dedicated network segment placed between the enterprise (IT) network and the manufacturing or control (OT) network. In the Purdue-based reference architecture it is commonly drawn as **Level 3.5**, a layer added by industry practice and not part of the original Purdue Enterprise Reference Architecture. Its purpose is to ensure that **no traffic passes directly between IT and OT**. Every exchange terminates in the IDMZ, where a broker service, proxy, or replica handles it, and a separate session continues on the other side.

The IDMZ is both a network construct and a security construct. In ISA/IEC 62443 terms it is a **zone** with its own target Security Level (SL-T), connected to the enterprise zone and the site operations zone by **conduits**. Because it holds systems that are reachable from the less trusted side and that have a path to the more trusted side, it is a prime attack target and is normally assigned a higher SL-T than the zones it separates.

**Key Points**

- No protocol should traverse the IDMZ end to end. Sessions terminate in the DMZ and a new session is created on the other side.
- Both firewall boundaries are default-deny, with explicit allow-lists per source, destination, and service.
- Prefer sessions initiated from the more trusted (OT) side. Inbound connections into OT should be limited to brokered remote access.
- Services that IT needs (data, patches, remote support) are provided by replicas, proxies, and jump hosts inside the IDMZ rather than by opening paths to OT assets.
- Identity should be separated: OT systems should not depend on the corporate directory for authentication.
- The IDMZ must be monitored, logged, and recoverable. A DMZ outage must not stop the control process.
- A firewall alone is not a DMZ design. Services, identity, patching, logging, and operational procedures are part of it.
- Design for the failure of the IDMZ. The plant should keep running safely if the IDMZ is isolated or offline.

### Purpose and Threat Model

| Threat | How the IDMZ Helps |
| --- | --- |
| Ransomware or malware spreading from IT to OT | Removes direct routable paths and limits protocols crossing the boundary |
| Credential theft in the corporate domain | Separate OT identity stores and MFA on remote access reduce reuse of stolen credentials |
| Unauthorized remote access by vendors or staff | Central brokered access with approval, MFA, and recording |
| Direct attacks on controllers from the internet or IT | Controllers are never directly reachable from IT |
| Data exfiltration from OT | Controlled, logged, allow-listed outbound flows |
| Unpatched or unmanaged OT assets exposed to IT | Staging and scanning of updates in the DMZ, with OT-side pull or controlled push |
| Lateral movement through a compromised DMZ host | Inner firewall policy, host hardening, and per-service isolation limit blast radius |

[Inference] Real-world effectiveness depends on operational discipline. Many IT-to-OT incidents trace to exceptions added over time, such as rules that bypass the DMZ, rather than flaws in the original design.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="idmz-title">
<title id="idmz-title">Industrial DMZ Reference Architecture (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Industrial DMZ Reference Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="64" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise Zone (Levels 5 and 4)</text>
<text x="380" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP, corporate directory, email, internet edge</text>
<line x1="380" y1="108" x2="380" y2="132" stroke="#111111" stroke-width="2" />
<rect x="300" y="132" width="160" height="32" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="380" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Outer Firewall (IT-facing)</text>
<line x1="380" y1="164" x2="380" y2="182" stroke="#111111" stroke-width="2" />
<rect x="40" y="182" width="680" height="120" rx="8" fill="#fffbeb" stroke="#92400e" stroke-width="2" stroke-dasharray="6,4" />
<text x="56" y="202" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Industrial DMZ (Level 3.5)</text>
<rect x="60" y="216" width="120" height="60" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="120" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Jump Host /</text>
<text x="120" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote Gateway</text>
<rect x="200" y="216" width="120" height="60" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="260" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Historian</text>
<text x="260" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Replica</text>
<rect x="340" y="216" width="120" height="60" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="400" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Patch / AV</text>
<text x="400" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Staging</text>
<rect x="480" y="216" width="100" height="60" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="530" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Protocol</text>
<text x="530" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Broker</text>
<rect x="600" y="216" width="100" height="60" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="650" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Log / Time</text>
<text x="650" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Relay</text>
<line x1="380" y1="302" x2="380" y2="322" stroke="#111111" stroke-width="2" />
<rect x="300" y="322" width="160" height="32" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="380" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Inner Firewall (OT-facing)</text>
<line x1="380" y1="354" x2="380" y2="372" stroke="#111111" stroke-width="2" />
<rect x="40" y="372" width="680" height="56" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="380" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Site Operations and Control Zones (Levels 3 to 0)</text>
<text x="380" y="416" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Historian, engineering workstations, HMIs, PLCs</text>
</svg>

### Design Patterns

| Pattern | Description | Advantages | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Dual-firewall (two-tier) | Outer firewall to IT, inner firewall to OT, DMZ between, ideally different vendors or at least separate policy domains | Strongest segregation, no single device failure exposes both sides, supports defense in depth | Higher cost and management load | High-consequence sites, regulated sectors |
| Single firewall, multiple zones | One firewall (HA pair) with interfaces for IT, DMZ, and OT | Lower cost, one policy engine, simpler operations | Single policy plane and single vulnerability class affect both boundaries | Mid-sized sites with moderate risk |
| Firewall plus unidirectional gateway | Hardware-enforced one-way link (OT to IT) for data replication | Physically prevents inbound traffic on that path | Cannot carry requests or acknowledgments natively, so needs protocol-aware replication software | Critical infrastructure, high-consequence processes |
| Virtualized DMZ | DMZ services on a hypervisor cluster inside the DMZ | Efficient hosting, snapshot and recovery | Hypervisor and management plane become critical assets, need strict isolation | Sites with mature virtualization practice |
| Multiple DMZs | Separate DMZ segments by function (remote access, data, patching) | Smaller blast radius, per-function policy | More segments to manage | Large or multi-tenant sites |

```mermaid
flowchart TD
    A["Assess consequence of compromise and required SL-T"] --> B{"Is one-way data flow acceptable for the main use case?"}
    B -- "Yes, and consequence is severe" --> C["Unidirectional gateway plus brokered DMZ services"]
    B -- "No, bidirectional exchange is required" --> D{"High assurance or regulated environment?"}
    D -- "Yes" --> E["Dual-firewall DMZ, separate policy domains"]
    D -- "No" --> F["Single HA firewall with DMZ interface"]
    C --> G["Define services and conduits"]
    E --> G
    F --> G
    G --> H["Harden, monitor, test failure behavior"]
```

[Inference] The choice between single and dual firewalls is a risk and cost decision. A single firewall with disciplined policy can be adequate in lower-consequence environments, while dual-vendor separation mainly protects against a common vulnerability in the firewall platform.

### Services Hosted in the IDMZ

| Service | Function | Design Notes |
| --- | --- | --- |
| Remote access gateway / jump host | Brokered RDP, SSH, or web-based access to OT for staff and vendors | MFA, per-session approval, session recording, time-limited access, no direct tunnels into OT |
| Historian replica or mirror | Provides process data to IT and enterprise analytics | OT primary historian pushes to the replica; IT queries only the replica |
| Patch and software staging | Receives updates, scans them, and stages them for OT | Validate hashes and signatures, scan for malware, apply vendor compatibility approval before release into OT |
| Antivirus and allow-list update relay | Distributes signatures and policy updates | OT-side clients pull from the relay |
| Protocol broker / aggregator | Mediates data exchange (for example an MQTT broker or OPC UA aggregator) | Terminate TLS in the DMZ, use topic and node-level access control |
| File transfer service | Replaces ad hoc USB and laptop transfers | Malware scanning, content disarm, logging, approval workflow |
| Reverse proxy / web portal | Read-only dashboards for business users | Authenticate users, rate-limit, hide internal addresses |
| Time and DNS relay | Delivers time and name resolution to OT without direct IT dependency | Authenticated NTP or PTP relay, split-horizon DNS |
| Log forwarder / SIEM collector | Ships logs from OT to security monitoring | One-way or outbound-initiated, buffered for outages |
| Directory service (OT identity) | Separate authentication for OT users and services | Not joined to the corporate forest, or an isolated forest or realm with restricted trust |
| Network monitoring sensors | Passive OT-aware IDS and flow collection | TAP or SPAN feed, management on a separate network |

Do not place a service in the IDMZ merely because it is convenient. Each addition expands the attack surface.

### Traffic Flow Design

#### Flow Principles

1. **Terminate and re-originate.** A client in IT connects to a broker in the DMZ. A separate connection from the DMZ or from OT carries the data onward.
2. **Initiate from the trusted side.** The OT historian pushes data outward to the replica, so the inner firewall does not accept inbound connection setups from the DMZ for data flows.
3. **Narrow and specific rules.** Allow single hosts, single services, and defined directions.
4. **No shared control and management paths.** Management traffic uses a dedicated network, separate from user traffic.

#### Flow Matrix

| ID | Source | Destination | Service | Direction of Initiation | Purpose |
| --- | --- | --- | --- | --- | --- |
| F1 | Enterprise analytics server | Historian replica (DMZ) | HTTPS (TCP 443) | IT to DMZ | Read process data |
| F2 | Primary historian (OT) | Historian replica (DMZ) | Historian replication (vendor-specific port) | OT to DMZ | Push process data |
| F3 | Remote user | Remote access gateway (DMZ) | HTTPS (TCP 443) with MFA | IT or internet to DMZ | Request access |
| F4 | Remote access gateway (DMZ) | Engineering workstation (OT) | RDP (TCP 3389) | DMZ to OT | Brokered session |
| F5 | OT patch client | Patch staging (DMZ) | HTTPS (TCP 443) | OT to DMZ | Pull approved updates |
| F6 | OT log sources | Log forwarder (DMZ) | Syslog over TLS (TCP 6514) | OT to DMZ | Security logging |
| F7 | Log forwarder (DMZ) | Enterprise SIEM | Syslog over TLS or HTTPS | DMZ to IT | Forward logs |
| F8 | OT NTP client | Time relay (DMZ) | NTP (UDP 123) with authentication | OT to DMZ | Time distribution |
| F9 | OT OPC UA client | OPC UA aggregator (DMZ) | OPC UA (TCP 4840) | OT to DMZ | Publish or relay data |

F4 is the main exception to the "initiate from the trusted side" principle. It is acceptable because the jump host is a hardened, audited, MFA-protected broker, and it is limited to specific destinations and users.

### Firewall Policy Design

#### Policy Structure

- **Default deny** in all directions on both firewalls, with logging of denied traffic.
- **Zone-based rules.** Use named zones (ENTERPRISE, IDMZ, OT) and address objects for individual hosts rather than subnets.
- **Service objects** with exact ports. Where the firewall supports industrial protocol inspection, add application-level restrictions such as OPC UA or Modbus function-code limits. Capability varies by vendor and firmware.
- **Rule documentation.** Each rule should record the flow ID, owner, business justification, and review date.
- **Change control.** Rule changes follow a documented approval and testing process, with periodic recertification.

#### Illustrative Policy

The following nftables policy is an illustration with example interface names and addresses. A production IDMZ would use a dedicated, vendor-supported firewall platform and a full set of logging, high-availability, and inspection features.

```nft
table inet idmz {
  set enterprise_hosts { type ipv4_addr; elements = { 10.10.4.20 } }
  set remote_gw        { type ipv4_addr; elements = { 10.30.35.20 } }
  set hist_replica     { type ipv4_addr; elements = { 10.30.35.10 } }
  set hist_primary     { type ipv4_addr; elements = { 10.30.3.10 } }
  set eng_ws           { type ipv4_addr; elements = { 10.30.3.30 } }

  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state established,related accept
    ct state invalid drop

    # F1: Enterprise analytics -> historian replica, HTTPS only
    iifname "eth_ent" oifname "eth_dmz" ip saddr @enterprise_hosts ip daddr @hist_replica tcp dport 443 accept

    # F3: Remote users -> remote access gateway, HTTPS only (MFA enforced by the gateway)
    iifname "eth_ent" oifname "eth_dmz" ip daddr @remote_gw tcp dport 443 accept

    # F2: Primary historian -> replica, replication port initiated from OT
    iifname "eth_ops" oifname "eth_dmz" ip saddr @hist_primary ip daddr @hist_replica tcp dport 5450 accept

    # F4: Remote gateway -> engineering workstation, RDP only
    iifname "eth_dmz" oifname "eth_ops" ip saddr @remote_gw ip daddr @eng_ws tcp dport 3389 accept

    # Explicit block: no direct Enterprise <-> OT path, logged
    iifname "eth_ent" oifname "eth_ops" log prefix "IDMZ-DIRECT-BLOCK " limit rate 10/second drop
    iifname "eth_ops" oifname "eth_ent" log prefix "IDMZ-DIRECT-BLOCK " limit rate 10/second drop

    # Default: log and drop
    log prefix "IDMZ-DROP " limit rate 10/second
  }
}
```

The replication port (5450) is a placeholder, because historian products use vendor-specific ports. Confirm ports against product documentation.

### Remote Access Design

Remote access is the most common reason the IDMZ is breached or bypassed. A defensible design includes:

- **Single, brokered entry point.** All remote users, including vendors, connect to the gateway. No VPN concentrator, modem, or cellular router connects directly to OT.
- **Strong authentication.** Multi-factor authentication tied to a identity store with documented joiner, mover, and leaver processes.
- **Authorization per session.** Access is requested, approved, time-limited, and scoped to specific assets.
- **Session mediation.** The user sees a remote desktop or application session on the jump host, and no files or clipboard transfers cross unless explicitly permitted and scanned.
- **Recording and audit.** Keystroke or video recording and logs are retained for incident review.
- **Vendor access.** Vendors authenticate with unique accounts, use the same gateway, and have their access reviewed periodically.

```mermaid
sequenceDiagram
    participant U as Remote User
    participant G as Remote Access Gateway (IDMZ)
    participant A as Approver (Site Operations)
    participant E as Engineering Workstation (OT)
    U->>G: HTTPS login with MFA
    G->>A: Access request for asset and time window
    A-->>G: Approval
    G->>E: Brokered RDP session (new connection)
    G-->>U: Remote desktop stream (session recorded)
    U->>G: Disconnect
    G->>E: Terminate session
    G-->>A: Session record and audit log
```

### Identity and Directory Design

| Option | Description | Strengths | Risks |
| --- | --- | --- | --- |
| Separate OT directory | OT systems use an independent directory forest, not trusted by corporate IT | Corporate compromise does not directly yield OT credentials | Additional administration, separate lifecycle management |
| Read-only domain controller in OT | RODC replicating from corporate forest | Local authentication during link loss | Creates a trust path, so compromise of the corporate forest can affect OT |
| Local accounts only | Per-device accounts | No central dependency | Hard to audit, password sprawl, difficult to revoke |
| Federated identity at the gateway | The corporate identity provider authenticates users only at the gateway, which maps them to OT accounts | Single sign-on for users, OT accounts stay separate | Gateway becomes a critical trust point |

A common design is a **separate OT directory** for OT hosts and services, plus **gateway-level federation** for human remote access with MFA. [Inference] Which option is appropriate depends on the organization's operating model and tolerance for administrative overhead, so it should be decided in the risk assessment.

### Data Exchange Patterns

#### Historian Replication

The primary historian in OT pushes tag data to a replica in the IDMZ. Enterprise users and analytics query the replica only. This protects control-network performance and removes IT queries from OT.

#### MQTT and OPC UA Brokering

- **MQTT:** OT publishers connect outbound to a broker in the IDMZ over TLS with client certificates. IT subscribers connect to the same broker with their own credentials. The broker enforces topic-level access control. Sparkplug B adds a standard payload and state-management convention on top of MQTT.
- **OPC UA:** An OPC UA aggregating server or gateway in the IDMZ connects to OT servers and re-exposes a filtered address space to IT. Use signed and encrypted security modes, application instance certificates, and a certificate management process.

#### Unidirectional Gateways

A unidirectional gateway uses a hardware-enforced one-way link (for example a fiber transmit-only path) with software on each side to replicate servers or protocols. It suits outbound-only data movement where inbound traffic must be physically impossible. Limitations include no native acknowledgments, one-way-only support for some protocols, and the need to handle remote access and updates through separate, controlled procedures.

### Patch and Update Management

1. Obtain updates from the vendor, verifying digital signatures and hashes.
2. Stage the update in the IDMZ and scan it with multiple engines where available.
3. Test the update in a representative lab or test environment, and obtain the control system vendor's compatibility approval.
4. Release to OT by pull from OT-side clients, or by controlled push from an OT-side management server.
5. Record the change, including rollback steps and the maintenance window.

Untested patches can affect process behavior, so the IDMZ should stage and verify updates and should not automatically forward them into OT.

### Availability and Resilience

- **High availability:** Deploy firewalls in active/standby or active/active pairs, and duplicate critical DMZ services where loss would disrupt operations.
- **Fail-safe operations:** Design OT so that loss of the IDMZ does not stop control. Local historian buffering, local authentication, and local time sources keep the plant running during an outage.
- **Store and forward:** Data collectors buffer during link loss and backfill when the connection returns.
- **Isolation procedure:** Define a tested procedure to disconnect the IDMZ outer boundary quickly in a cyber incident, with agreed decision authority. This capability matters because isolating IT from OT may be the safest response to a corporate-side compromise.
- **Backup and recovery:** Back up DMZ configurations and images offline, test restoration, and keep recovery documentation available without depending on the systems being restored.
- **Capacity:** Size the DMZ for peak data and session loads.

For redundant, independent components with availability $a$, the combined availability is

$$A_{par} = 1 - (1 - a)^n$$

For a pair ($n = 2$) with $a = 0.995$, $A_{par} = 0.999975$. [Inference] This assumes independent failures. Shared power, a common firmware defect, or a shared management plane reduces the real benefit.

### Hardening

| Area | Practice |
| --- | --- |
| Hosts | Minimal OS installation, remove unused services, application allow-listing, secure configuration baselines |
| Accounts | Unique named accounts, least privilege, no shared administrator credentials, rotated service credentials |
| Management | Dedicated management network, bastion access, no administration from the enterprise side |
| Network devices | Disable unused interfaces and legacy protocols, encrypted management protocols, current firmware |
| Encryption | TLS for all brokered services, certificates from a controlled internal CA with documented renewal |
| Patching | Regular, risk-based patching of DMZ hosts, which are more exposed than OT assets and usually easier to update |
| Endpoint protection | EDR or antivirus with centrally managed policy where compatible |
| Logging | Forward all authentication, firewall, and administrative events to a central collector |
| Time | Authenticated time source, consistent time zone for log correlation |

DMZ hosts do not belong to the same patch cadence as OT controllers. They can and should be updated more frequently, because they sit closer to the threat.

### Monitoring and Detection

- **Firewall logs:** Alert on denied direct IT-to-OT attempts, new source-destination pairs, and changes to rules.
- **Jump host logs:** Alert on off-hours access, failed MFA, unusual target systems, and large data transfers.
- **Network monitoring:** Passive sensors with OT protocol awareness detect new devices, new conversations, and unusual commands. Baselines should be built from validated communication matrices.
- **Configuration drift:** Compare running configurations against approved baselines and alert on differences.
- **Integrity monitoring:** Detect changes to DMZ server binaries and configurations.
- **Incident response:** Maintain playbooks that cover DMZ compromise, credential theft, and isolation procedures, and rehearse them with both IT and OT staff.

### Quantitative Perspective

#### Attack Surface Reduction

Without segmentation, the number of possible IT-to-OT host pairs is $n_{IT} \times n_{OT}$. With an IDMZ that exposes only $s$ brokered services and a defined set of conduit flows, the reachable pairs are bounded by the allow-listed flows. For $n_{IT} = 2{,}000$ and $n_{OT} = 500$, a flat design permits up to $1{,}000{,}000$ host pairs, while a flow matrix of 9 flows exposes 9 explicitly managed paths. Conduit-permitted flows are what remain to be defended and audited.

#### Layered Defense

If an attacker must defeat $m$ barriers (outer firewall, DMZ host, inner firewall, OT host controls) with success probabilities $p_i$, the chance of passing all of them is

$$P = \prod_{i=1}^{m} p_i$$

For four barriers each at $p = 0.1$, $P = 10^{-4}$. [Inference] Barriers are rarely independent because shared credentials, common vulnerabilities, and misconfiguration correlate failures, so this figure is an idealized upper bound on benefit.

#### Rule Review Workload

If a firewall holds $R$ rules and each is reviewed once per year with $t_r$ hours per rule, annual review effort is $R \cdot t_r$. At 120 rules and 0.25 hours each, review takes 30 hours per year. Smaller rule sets are easier to review, which is one reason to use host-specific, flow-ID-linked rules rather than broad ranges.

### Compliance and Standards Mapping

| Standard / Guidance | Relevance to the IDMZ |
| --- | --- |
| ISA/IEC 62443-3-2 | Defines the zone and conduit partitioning process and security risk assessment for system design |
| ISA/IEC 62443-3-3 | System security requirements, including restricted data flow (FR 5), zone boundary protection (SR 5.2), and network segmentation (SR 5.1) |
| ISA/IEC 62443-2-1 | Security program requirements for asset owners |
| NIST SP 800-82 Rev. 3 | OT security guide, including network architecture and DMZ recommendations |
| NERC CIP-005 | Electronic security perimeters and interactive remote access requirements for the bulk electric system |
| NIS2 Directive and sector regulations | Risk management and incident handling obligations for essential entities in applicable regions |
| Vendor reference architectures | Cisco/Rockwell CPwE and similar documents give validated designs, with vendor-specific terminology |

Applicability varies by sector and jurisdiction, so confirm the controlling requirements for each site.

### Example Design: Mid-Sized Manufacturing Site

**Example**

A discrete manufacturing plant has a corporate ERP, an on-site historian and MES, around 40 PLCs, and vendor-supported equipment. The risk assessment sets SL-T 3 for the IDMZ, SL-T 2 for site operations, and SL-T 3 for basic control.

| Decision | Choice |
| --- | --- |
| Topology | Dual firewall, with outer and inner firewalls from different vendors |
| Services | Remote access gateway, historian replica, patch staging, OPC UA aggregator, log forwarder, time relay |
| Identity | Separate OT directory, MFA at the gateway, federated from the corporate identity provider |
| Data flow | Historian replication OT to DMZ, enterprise queries to the replica only |
| Remote access | Single gateway, approval workflow, session recording, vendor accounts reviewed quarterly |
| Updates | Staging and scanning in the DMZ, release to OT after compatibility testing |
| Monitoring | Passive OT-aware sensors on the DMZ and OT boundaries, firewall and gateway logs to the SIEM |
| Resilience | HA firewall pairs, local data buffering, tested IT isolation procedure |

```mermaid
flowchart LR
    subgraph ENT["Enterprise Zone"]
        ERP["ERP and Analytics"]
        IDP["Corporate Identity Provider"]
        SIEM["SIEM"]
    end
    subgraph DMZ["Industrial DMZ"]
        GW["Remote Access Gateway"]
        HR["Historian Replica"]
        PS["Patch Staging"]
        AGG["OPC UA Aggregator"]
        LF["Log Forwarder"]
    end
    subgraph OPS["Site Operations Zone"]
        HP["Primary Historian"]
        EW["Engineering Workstation"]
        OAD["OT Directory"]
    end
    ERP -- "F1 HTTPS" --> HR
    IDP -- "Federation" --> GW
    HP -- "F2 replication" --> HR
    GW -- "F4 brokered RDP" --> EW
    OPS -- "F5 pull updates" --> PS
    OPS -- "F6 logs" --> LF
    LF -- "F7 forward" --> SIEM
    OPS -- "F9 OPC UA" --> AGG
```

### Policy Validation Script

A flow matrix can be kept as structured data and checked automatically. The rules below, that no flow may connect IT to OT directly and that every flow must terminate in the DMZ, are a simplified policy for illustration.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Flow:
    fid: str
    src_zone: str
    dst_zone: str
    service: str
    initiator: str

flows = [
    Flow("F1", "ENTERPRISE", "IDMZ", "tcp/443", "ENTERPRISE"),
    Flow("F2", "OT", "IDMZ", "tcp/5450", "OT"),
    Flow("F3", "ENTERPRISE", "IDMZ", "tcp/443", "ENTERPRISE"),
    Flow("F4", "IDMZ", "OT", "tcp/3389", "IDMZ"),
    Flow("F5", "OT", "IDMZ", "tcp/443", "OT"),
    Flow("F9", "ENTERPRISE", "OT", "tcp/502", "ENTERPRISE"),   # deliberate violation
]

# DMZ-to-OT flows that are allowed to be initiated from the DMZ (brokered access only)
BROKERED_INBOUND = {("tcp/3389")}

def check(flows):
    findings = []
    for f in flows:
        pair = {f.src_zone, f.dst_zone}
        if pair == {"ENTERPRISE", "OT"}:
            findings.append(f"{f.fid}: direct ENTERPRISE-OT path ({f.service})")
        if f.src_zone == "IDMZ" and f.dst_zone == "OT" and f.service not in BROKERED_INBOUND:
            findings.append(f"{f.fid}: DMZ-initiated flow into OT not in brokered allow-list ({f.service})")
    return findings

for line in check(flows):
    print(line)
```

**Output**

```text
F9: direct ENTERPRISE-OT path (tcp/502)
```

Flow F9 connects the enterprise zone directly to OT and bypasses the DMZ. The remedy is to remove it and provide the required data through a broker or replica in the IDMZ.

### Commissioning and Validation

1. **Policy test:** Attempt each prohibited path (IT to OT, OT to IT, DMZ lateral) and verify it is blocked and logged.
2. **Flow test:** Confirm every flow in the matrix works end to end, and no extra flows exist.
3. **Failure test:** Fail firewalls, DMZ servers, and links, and verify plant operation continues and failover behaves as designed.
4. **Isolation drill:** Execute the IT isolation procedure and measure time to complete and process impact.
5. **Remote access test:** Verify MFA, approval workflow, session recording, and automatic expiry.
6. **Backup restoration:** Restore a DMZ host and firewall configuration from backup.
7. **Logging validation:** Confirm events arrive in the SIEM with correct timestamps.
8. **Vulnerability assessment:** Scan DMZ hosts using methods approved for the environment. Use passive or carefully scoped methods on OT-adjacent systems, because active scanning can disrupt fragile devices.
9. **Documentation:** Record as-built diagrams, flow matrix, rule justifications, and recovery procedures.

### Common Pitfalls

- Treating the DMZ as a pass-through, with firewall rules that allow a protocol from IT straight to OT through the DMZ interface.
- Temporary rules and "emergency" exceptions that become permanent.
- Joining DMZ or OT servers to the corporate directory, which creates a hidden conduit.
- Dual-homed hosts such as engineering laptops or historians connected to both IT and OT networks.
- Allowing vendor VPNs, cellular routers, or modems to terminate directly inside OT.
- Hosting too many services in the DMZ and enlarging the attack surface.
- Neglecting patching on DMZ hosts because they are viewed as part of OT.
- No logging or monitoring, so policy violations and compromises go unnoticed.
- No tested isolation or recovery procedure, so incident response is improvised.
- Designing the DMZ so that the plant cannot operate when the DMZ is offline.
- Management interfaces reachable from the enterprise network.
- Case lessons: the 2015 Ukrainian power-grid attack involved remote access to operator systems through the corporate-to-OT path, and the 2021 Colonial Pipeline incident began with ransomware on IT systems, after which the operator halted pipeline operations as a precaution. Both highlight the importance of boundary design and the ability to isolate IT from OT.

### Modern Adaptations

- **Cloud and IIoT:** Prefer outbound-only, TLS-protected publishing from the IDMZ (for example MQTT to a cloud broker) over direct device-to-cloud paths. The DMZ broker or edge gateway acts as the single egress point.
- **Edge computing:** Edge platforms deployed at or near the DMZ can pre-process data and reduce the volume and sensitivity of what leaves the plant.
- **Zero trust:** Per-session verification of user and device identity at the gateway and micro-segmentation inside the DMZ align well with the IDMZ model. Continuous verification is limited inside the control zones by device capability and determinism requirements.
- **Virtualization and software-defined networking:** Virtual firewalls and microsegmentation allow flexible DMZ deployment, with additional attention to hypervisor isolation and management-plane protection.
- **Managed and remote operations:** Outsourced monitoring and remote operations increase reliance on brokered access, so these paths should be designed as explicit conduits with contractual security requirements.
- **Multi-site designs:** Each site has its own IDMZ, with a central or regional enterprise DMZ for aggregated data. Site-to-site OT links, if unavoidable, are treated as conduits protected end to end.

### Standards and References

- ISA/IEC 62443-1-1, 62443-2-1, 62443-3-2, 62443-3-3, 62443-4-2
- ISA-95 / IEC 62264 (enterprise-control system integration)
- NIST SP 800-82 Rev. 3, *Guide to Operational Technology (OT) Security*
- NERC CIP-005 (electronic security perimeters)
- Cisco/Rockwell Converged Plantwide Ethernet (CPwE) Industrial DMZ design and implementation guides
- OPC Foundation OPC UA security specifications
- MQTT and Sparkplug B specifications (Eclipse Foundation)

**Conclusion**

The Industrial DMZ turns the principle of IT/OT separation into a concrete, auditable design. Its value comes from consistently applying a few rules: terminate sessions in the DMZ, default-deny at both boundaries, initiate from the trusted side, keep identity separate, and provide IT's needs through replicas, brokers, and a single hardened remote access path. The choice among single-firewall, dual-firewall, and unidirectional-gateway designs follows from the consequence of compromise and the target Security Level. The DMZ must also be operated well, with monitored logs, disciplined change control, tested failover, and a rehearsed isolation procedure, because most breaches of a DMZ arise from exceptions and neglect rather than from the original architecture.

**Related Topics**

- Purdue Model and Zone-and-Conduit Architecture
- Site Operations (Level 3) network design
- Cell/Area Zone design
- Secure remote access and jump host architecture for OT
- Unidirectional gateways and data diodes
- Industrial firewalls and protocol-aware deep packet inspection
- OPC UA security modes and certificate management
- MQTT and Sparkplug B for industrial data exchange
- OT patch management and vulnerability management
- OT network monitoring and anomaly detection
- IEC 62443 Security Levels and Foundational Requirements
- Incident response and IT/OT isolation procedures