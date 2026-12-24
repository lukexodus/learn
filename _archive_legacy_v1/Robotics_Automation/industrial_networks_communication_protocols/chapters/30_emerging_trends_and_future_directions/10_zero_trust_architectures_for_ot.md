## Zero Trust Architectures for OT


### Scope and Definitions

**Zero Trust (ZT)** is a security strategy built on three working assumptions: no network location is implicitly trusted, a breach has already occurred or will occur, and every access request must be verified explicitly and as narrowly as possible. NIST SP 800-207 describes **Zero Trust Architecture (ZTA)** as an enterprise design that applies these ideas to components, data flows, and access policy.

**Operational Technology (OT)** is the hardware and software that monitors or controls physical processes, including PLCs, RTUs, DCS controllers, HMIs, historians, safety systems, drives, and the industrial networks that connect them. Applying ZT to OT is not a copy of enterprise IT practice. OT has hard availability and safety requirements, decades-long asset lifecycles, legacy protocols with no authentication, and devices that cannot run security agents.

**Terminology**

| Term | Meaning |
| --- | --- |
| **PDP (Policy Decision Point)** | Decides whether access is allowed. It consists of a Policy Engine and a Policy Administrator (NIST SP 800-207). |
| **PEP (Policy Enforcement Point)** | Enforces the decision by enabling, monitoring, or terminating a connection (firewall, broker, gateway, switch port). |
| **Zone** | A grouping of assets with common security requirements (IEC 62443). |
| **Conduit** | A controlled communication path between zones (IEC 62443). |
| **Micro-segmentation** | Dividing a network into small zones with enforced allow-lists between them. |
| **ZTNA** | Zero Trust Network Access, a broker-mediated, per-session access model that replaces broad VPN access. |
| **Purdue Model** | A reference model that organizes industrial systems into levels, from Level 0 (sensors and actuators) through Level 3 (site operations) to Levels 4 and 5 (enterprise), with a DMZ (often called Level 3.5) between operations and enterprise. |
| **SIS** | Safety Instrumented System, an independent system that brings a process to a safe state (IEC 61511 for the process industry). |

---

### Recent Federal Guidance

The Cybersecurity and Infrastructure Security Agency (CISA), together with the Department of War, the Department of Energy, the FBI, and the Department of State, published a joint guide titled "Adapting Zero Trust Principles to Operational Technology." The publication date is reported as April 29, 2026. The guide stresses comprehensive asset visibility, stronger identity and access controls, and more secure supply chains, and it addresses constraints such as legacy systems, limited visibility, and uptime requirements. It is organized around the six functions of NIST Cybersecurity Framework 2.0 (Govern, Identify, Protect, Detect, Respond, Recover) and states that applying IT-focused zero trust capabilities to OT wholesale is neither reasonable nor feasible. It also stresses that security changes must be made carefully in OT because they can affect physical processes and mission-critical operations. [CISA and U.S. Government Partners Unveil Guide to Accelerate Zero Trust Adoption in Operational Technology +3](https://www.hstoday.us/?p=219404)

Document structure and alignment details beyond these points were not verified against the primary document, so treat them as [Unverified] and consult CISA's publication directly.

---

### Zero Trust Foundations

#### NIST SP 800-207 Tenets (paraphrased)

1. All data sources and computing services are treated as resources, including OT devices.
2. All communication is secured regardless of network location.
3. Access to a resource is granted per session.
4. Access is determined by dynamic policy that considers identity, device state, and behavioral and environmental attributes.
5. The enterprise monitors and measures the integrity and security posture of all owned and associated assets.
6. Authentication and authorization are dynamic and strictly enforced before access is allowed.
7. The enterprise collects information on asset, network, and communication state and uses it to improve its security posture.

#### Pillars

ZT maturity models organize capabilities into pillars. The DoD model uses seven; CISA's Zero Trust Maturity Model groups them somewhat differently, with cross-cutting capabilities. The mapping below uses the seven-pillar view.

| Pillar | Enterprise IT meaning | OT adaptation |
| --- | --- | --- |
| **User** | Workforce identity, MFA | Operators, engineers, vendors, shared console accounts, role-based and time-bound access |
| **Device** | Endpoint posture | PLCs, RTUs, HMIs, drives, with passive posture assessment since agents are rarely possible |
| **Network and Environment** | Micro-segmentation, SDN | Zones and conduits, protocol-aware filtering, unidirectional gateways |
| **Application and Workload** | App-level access control | Engineering software, OPC UA servers, historians, controller programs |
| **Data** | Classification, encryption | Integrity of commands and setpoints, protection of process data and recipes |
| **Visibility and Analytics** | SIEM, UEBA | Passive protocol monitoring, process-aware anomaly detection |
| **Automation and Orchestration** | SOAR | Safe automated actions that never sit inline with control traffic |

---

### Why OT Changes the Zero Trust Model

| OT constraint | Consequence for ZT design |
| --- | --- |
| **Availability and safety first** | A false denial can stop a process or create a hazard. Default behavior on failure must be defined per flow (fail-open versus fail-closed). |
| **Deterministic timing** | Inline inspection adds delay and jitter. Hard real-time flows cannot tolerate per-packet decisions from a remote PDP. |
| **Legacy protocols** | Modbus/TCP, DNP3, PROFIBUS gateways, and older EtherNet/IP have no native authentication or encryption. |
| **No agent support** | Posture must be inferred passively from traffic, configuration, and firmware. |
| **Long lifecycles and slow patching** | Compensating controls (segmentation, allow-listing) replace patching for years. |
| **Flat, shared-account practices** | Shared engineering logins and default credentials must be replaced or wrapped by a broker. |
| **Third-party and vendor access** | Remote maintenance is a major entry path and needs brokered, recorded, time-bound sessions. |
| **Change control** | Security changes follow management of change (MOC). Policy rollout needs testing and rollback. |

The practical result is a design that favors **static, locally cached enforcement** on the control network and **dynamic, per-session decisions** for human, remote, and cross-zone access.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" width="860" height="360" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="860" height="360" fill="#ffffff" />
<text x="430" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) Zero Trust Architecture for an Industrial Site</text>
<rect x="20" y="38" width="230" height="62" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="135" y="60" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Context Sources</text>
<text x="135" y="76" text-anchor="middle" font-size="10" fill="#111111">IdP / PAM, asset inventory,</text>
<text x="135" y="90" text-anchor="middle" font-size="10" fill="#111111">SIEM, passive sensors</text>
<rect x="290" y="38" width="280" height="62" rx="6" fill="#fde2e2" stroke="#b91c1c" />
<text x="430" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Policy Decision Point (PDP)</text>
<text x="430" y="76" text-anchor="middle" font-size="10" fill="#111111">Policy Engine + Policy Administrator</text>
<text x="430" y="90" text-anchor="middle" font-size="10" fill="#111111">out-of-band, not in the control path</text>
<rect x="610" y="38" width="230" height="62" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="725" y="60" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Governance</text>
<text x="725" y="76" text-anchor="middle" font-size="10" fill="#111111">Risk assessment, zone/conduit</text>
<text x="725" y="90" text-anchor="middle" font-size="10" fill="#111111">policy, change approval (MOC)</text>
<line x1="250" y1="69" x2="288" y2="69" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="610" y1="69" x2="572" y2="69" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<rect x="20" y="130" width="190" height="44" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="115" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Access Broker (DMZ)</text>
<text x="115" y="165" text-anchor="middle" font-size="10" fill="#111111">MFA, JIT sessions, recording</text>
<rect x="230" y="130" width="190" height="44" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="325" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Conduit Firewall</text>
<text x="325" y="165" text-anchor="middle" font-size="10" fill="#111111">allow-list, protocol DPI</text>
<rect x="440" y="130" width="190" height="44" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="535" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Cell Enforcement</text>
<text x="535" y="165" text-anchor="middle" font-size="10" fill="#111111">L2/L3 ACL, 802.1X, VLAN</text>
<rect x="650" y="130" width="190" height="44" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="745" y="150" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Unidirectional Gateway</text>
<text x="745" y="165" text-anchor="middle" font-size="10" fill="#111111">hardware-enforced one-way</text>
<path d="M430,100 L115,128" fill="none" stroke="#444444" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr4)" />
<path d="M430,100 L325,128" fill="none" stroke="#444444" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr4)" />
<path d="M430,100 L535,128" fill="none" stroke="#444444" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr4)" />
<path d="M430,100 L745,128" fill="none" stroke="#444444" stroke-width="1.2" stroke-dasharray="5,4" marker-end="url(#arr4)" />
<text x="430" y="122" text-anchor="middle" font-size="9" fill="#444444">policy push (asynchronous)</text>
<rect x="20" y="210" width="190" height="84" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="234" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Site Operations Zone</text>
<text x="115" y="252" text-anchor="middle" font-size="10" fill="#111111">Level 3: historian,</text>
<text x="115" y="266" text-anchor="middle" font-size="10" fill="#111111">engineering workstation,</text>
<text x="115" y="280" text-anchor="middle" font-size="10" fill="#111111">OPC UA aggregator</text>
<rect x="230" y="210" width="190" height="84" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="325" y="234" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Supervisory Zone</text>
<text x="325" y="252" text-anchor="middle" font-size="10" fill="#111111">Level 2: HMI, SCADA</text>
<text x="325" y="266" text-anchor="middle" font-size="10" fill="#111111">servers, alarm</text>
<text x="325" y="280" text-anchor="middle" font-size="10" fill="#111111">management</text>
<rect x="440" y="210" width="190" height="84" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="535" y="234" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Cell / Area Zone</text>
<text x="535" y="252" text-anchor="middle" font-size="10" fill="#111111">Levels 1-0: PLCs, I/O,</text>
<text x="535" y="266" text-anchor="middle" font-size="10" fill="#111111">drives, instruments</text>
<text x="535" y="280" text-anchor="middle" font-size="10" fill="#111111">(real-time traffic)</text>
<rect x="650" y="210" width="190" height="84" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="745" y="234" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Safety Zone (SIS)</text>
<text x="745" y="252" text-anchor="middle" font-size="10" fill="#111111">independent safety</text>
<text x="745" y="266" text-anchor="middle" font-size="10" fill="#111111">logic solvers, isolated</text>
<text x="745" y="280" text-anchor="middle" font-size="10" fill="#111111">from the open layer</text>
<line x1="115" y1="174" x2="115" y2="208" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="325" y1="174" x2="325" y2="208" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="535" y1="174" x2="535" y2="208" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="745" y1="174" x2="745" y2="208" stroke="#444444" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="430" y="326" text-anchor="middle" font-size="10" fill="#444444">PEPs hold locally cached policy, so enforcement continues if the PDP is unreachable</text>
<text x="430" y="344" text-anchor="middle" font-size="10" fill="#444444">Simplified conceptual view; real deployments vary by site, vendor, and risk assessment</text>
</svg>

#### Design Principles for the OT Adaptation

1. **Separate the policy plane from the control plane.** The PDP, identity systems, and analytics stay out-of-band. PEPs enforce compiled, locally cached policy.
2. **Segment first.** Zone and conduit segmentation, with default-deny conduits, delivers most of the practical benefit and is achievable on legacy assets.
3. **Protect the human and remote access path with full ZT controls.** Brokered sessions, MFA, just-in-time access, and recording fit people and vendors well.
4. **Treat machine-to-machine control traffic as allow-listed, not scored.** Cyclic flows between a PLC and its I/O are deterministic. A static allow-list is more predictable than a per-request trust score.
5. **Keep safety systems independent.** The ZT stack must not become a dependency of the SIS.
6. **Define failure behavior explicitly.** Decide per conduit what happens if a PEP or PDP fails, and document it.
7. **Monitor passively first.** Gain visibility, build baselines, and run enforcement in monitor-only mode before switching to blocking.

---

### Pillar-by-Pillar Implementation

#### User and Identity

| Control | Detail |
| --- | --- |
| **Individual accounts** | Replace shared operator, engineer, and vendor logins with named identities where the platform allows. |
| **MFA at the boundary** | Enforce MFA at the access broker, jump host, or privileged access management (PAM) system, since many OT endpoints cannot do MFA natively. |
| **Role-based and attribute-based access** | Map roles (operator, engineer, maintenance, vendor) to allowed actions per zone. |
| **Just-in-time (JIT) access** | Grant vendor and privileged access for a defined window tied to a work order. |
| **Session recording** | Record and review privileged and remote sessions. |
| **Break-glass access** | Provide a documented, audited emergency path that works when identity infrastructure is down, because operators must never be locked out during an incident. |
| **Service and machine identities** | Use certificates (for example OPC UA application instance certificates) and rotate them. |

[Inference] Break-glass design is where many OT ZT programs succeed or fail, because over-strict controls that block an operator during an emergency are a safety risk.

#### Device

| Control | Detail |
| --- | --- |
| **Asset inventory** | Maintain a continuously updated inventory built from passive discovery, configuration backups, and engineering records. It is the foundation for every other policy. |
| **Device identity** | Use IEEE 802.1AR secure device identifiers (DevIDs) and certificate-based identity where supported. Use MAC-based allow-listing with 802.1X MAC Authentication Bypass (MAB) as a weaker fallback for legacy devices, since MAC addresses can be spoofed. |
| **Port security** | Disable unused ports, bind ports to expected devices, and alert on new devices. |
| **Firmware and configuration integrity** | Track versions, compare running configuration against approved baselines, and verify firmware images (signatures where available). |
| **Posture without agents** | Infer posture passively: firmware version, open services, unexpected protocol behavior. |
| **Supply chain** | Require software bills of materials (SBOMs) and IEC 62443-4-1 and 62443-4-2 evidence from suppliers where possible. |

#### Network and Environment

| Control | Detail |
| --- | --- |
| **Zones and conduits** | Define zones from risk assessment (IEC 62443-3-2) and enforce conduits with default-deny. |
| **Industrial firewall with DPI** | Filter at the protocol function level (allow Modbus reads, deny writes from non-engineering sources) where latency permits. |
| **Layer 2 control** | VLANs, private VLANs, port ACLs, and 802.1X inside cells where real-time traffic cannot cross a firewall. |
| **Unidirectional gateways** | Use hardware-enforced one-way data flow from sensitive zones to the DMZ or enterprise, for historian replication and monitoring feeds. |
| **MACsec (IEEE 802.1AE)** | Provide link-layer encryption and integrity where switches and devices support it, with attention to timing impact. |
| **Remote access** | Terminate external connections in the DMZ and broker them to specific targets, replacing flat VPN access. |
| **Egress control** | Deny direct internet access from OT zones. Route updates through controlled staging. |

#### Application and Workload

- Application allow-listing on Windows and Linux servers and engineering workstations (hosts that can run it).
- Restrict **engineering software** (controller programming and download tools) to hardened workstations in controlled zones.
- Use **OPC UA security policies** with certificates, signing, and encryption, and disable anonymous access.
- Place **protocol brokers or aggregators** (OPC UA servers, MQTT brokers) at zone edges, so peers talk to the broker and not directly to controllers.
- Require MOC and approvals for controller program changes.

#### Data

- Prioritize **integrity and authenticity** of commands and setpoints over confidentiality. A tampered setpoint is usually worse than a leaked one.
- Classify process data, recipes, and logic, and restrict their movement.
- Encrypt data in transit where protocols and timing permit. Use TLS-capable replacements or tunnels for legacy protocols at conduits.
- Keep authoritative backups of controller programs and configurations, stored offline or immutably, to support recovery.

#### Visibility and Analytics

- Deploy **passive** network monitoring (TAP or SPAN) to discover assets, build communication baselines, and detect deviations.
- Feed telemetry from firewalls, brokers, identity systems, and monitoring into a SIEM.
- Correlate IT and OT events, for example a vendor login followed by an engineering download.
- Use process-aware detection where available (sensor value anomalies as well as network anomalies).

#### Automation and Orchestration

- Automate low-risk actions: ticket creation, account suspension on the IT side, evidence collection, policy drift reports.
- **Do not auto-block control traffic.** Require human approval for any change that could affect a running process.
- Test playbooks in a simulated or twin environment before enabling them in production.

---

### Access Decision Flow

```mermaid
flowchart TD
    A[Access request: user, device, target asset, action] --> B{Authenticated with MFA at broker?}
    B -->|no| X[Deny and log]
    B -->|yes| C{Role permits this action on this zone?}
    C -->|no| X
    C -->|yes| D{Device posture and identity acceptable?}
    D -->|no| X
    D -->|yes| E{Plant state allows action? e.g. maintenance mode, approved work order}
    E -->|no| X
    E -->|yes| F{Action criticality}
    F -->|read-only| G[Grant time-limited session]
    F -->|setpoint or parameter write| H{Trust score above write threshold?}
    F -->|logic download or firmware| I{Trust score above critical threshold AND change ticket approved?}
    H -->|yes| G
    H -->|no| X
    I -->|yes| G
    I -->|no| X
    G --> J[Session recorded and monitored]
    J --> K{Anomaly or posture change during session?}
    K -->|yes| L[Step-up authentication or terminate session, alert operator]
    K -->|no| J
```

---

### Trust Scoring

A common pattern combines normalized signals into an access score and compares it with a threshold that rises with action criticality:

$$T = \sum_{i} w_i\, s_i, \qquad \sum_i w_i = 1, \quad s_i \in [0,1]$$

Hard rules (role not permitted, no approved work order, wrong plant mode) are evaluated first and always deny. The score applies only after they pass.

**Example**

Signals: identity $s_1 = 0.9$, device $s_2 = 0.8$, behavior $s_3 = 0.7$, context $s_4 = 0.6$, with weights $0.30, 0.30, 0.20, 0.20$.

$$T = 0.30(0.9) + 0.30(0.8) + 0.20(0.7) + 0.20(0.6) = 0.27 + 0.24 + 0.14 + 0.12 = 0.77$$

With thresholds of 0.50 for reads, 0.75 for setpoint writes, and 0.90 for logic downloads, this session may read and write setpoints but cannot download logic. Weights and thresholds are organization-specific [Inference] and should be calibrated against real incident and false-denial data.

---

### Example: Policy Decision Function (Python)

This is a minimal, illustrative PDP for human and remote access to OT assets. It is not a production design.

```python
from dataclasses import dataclass

ACTIONS = {
    "read_tag":       {"min_trust": 0.50, "needs_mfa": False, "needs_ticket": False},
    "write_setpoint": {"min_trust": 0.75, "needs_mfa": True,  "needs_ticket": False},
    "download_logic": {"min_trust": 0.90, "needs_mfa": True,  "needs_ticket": True},
}
ROLE_PERMISSIONS = {
    "analyst":  {"read_tag"},
    "operator": {"read_tag", "write_setpoint"},
    "engineer": {"read_tag", "write_setpoint", "download_logic"},
}
WEIGHTS = {"identity": 0.30, "device": 0.30, "behavior": 0.20, "context": 0.20}

@dataclass
class Request:
    role: str
    action: str
    mfa_passed: bool
    plant_mode: str                 # "production" or "maintenance"
    ticket_approved: bool
    identity: float                 # each signal normalized to 0..1
    device: float
    behavior: float
    context: float

def decide(req: Request) -> dict:
    rule = ACTIONS.get(req.action)
    if rule is None:
        return {"allow": False, "reason": "unknown action"}
    if req.action not in ROLE_PERMISSIONS.get(req.role, set()):
        return {"allow": False, "reason": "role not permitted"}
    if rule["needs_mfa"] and not req.mfa_passed:
        return {"allow": False, "reason": "MFA required"}
    if req.action == "download_logic" and req.plant_mode != "maintenance":
        return {"allow": False, "reason": "logic download only in maintenance mode"}
    if rule["needs_ticket"] and not req.ticket_approved:
        return {"allow": False, "reason": "no approved change ticket"}

    trust = sum(WEIGHTS[k] * getattr(req, k) for k in WEIGHTS)
    if trust < rule["min_trust"]:
        return {"allow": False, "reason": f"trust {trust:.2f} < {rule['min_trust']:.2f}"}
    return {"allow": True, "reason": f"trust {trust:.2f}", "session_ttl_min": 30}

base = dict(identity=0.9, device=0.8, behavior=0.7, context=0.6)

print(decide(Request("operator", "read_tag",       True, "production",  False, **base)))
print(decide(Request("operator", "write_setpoint", True, "production",  False, **base)))
print(decide(Request("engineer", "download_logic", True, "production",  True,  **base)))
print(decide(Request("engineer", "download_logic", True, "maintenance", True,  **base)))
```

**Output**

```text
{'allow': True, 'reason': 'trust 0.77', 'session_ttl_min': 30}
{'allow': True, 'reason': 'trust 0.77', 'session_ttl_min': 30}
{'allow': False, 'reason': 'logic download only in maintenance mode'}
{'allow': False, 'reason': 'trust 0.77 < 0.90'}
```

A real PDP also needs authenticated inputs, tamper-resistant policy storage, audit logging, and a defined fallback when its data sources are unavailable.

---

### Example: Conduit Default-Deny Rule Set (nftables)

This illustrative Linux firewall sits on a conduit between a supervisory zone and a cell zone. It permits only HMI hosts to open TCP/502 sessions to a specific PLC and drops everything else. Addresses are placeholders in documentation-style ranges, adapted for a lab.

```nft
table inet ot_conduit {
    set hmi_hosts { type ipv4_addr; elements = { 10.20.1.10, 10.20.1.11 } }
    set plc_hosts { type ipv4_addr; elements = { 10.20.2.21 } }

    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state established,related accept
        ip saddr @hmi_hosts ip daddr @plc_hosts tcp dport 502 ct state new accept

        limit rate 10/minute log prefix "OT-CONDUIT-DROP "
    }
}
```

Validate syntax with `nft -c -f file.nft` before loading. This rule set enforces **who can talk to whom on which port**. It cannot tell a Modbus read from a Modbus write. Function-code-level control requires a protocol-aware industrial firewall or DPI engine.

---

### Example: Protocol-Aware Allow-List Policy (Illustrative YAML)

The schema below is invented to show the structure of function-level policy. Real products use vendor-specific formats.

```yaml
conduit: supervisory-to-cell1
default_action: deny
rules:
  - name: hmi-reads
    src: [hmi-01, hmi-02]
    dst: [plc-cell1-01]
    protocol: modbus_tcp
    allow_function_codes: [1, 2, 3, 4]        # read coils/inputs/registers
    action: allow
  - name: operator-setpoint-writes
    src: [hmi-01]
    dst: [plc-cell1-01]
    protocol: modbus_tcp
    allow_function_codes: [6, 16]             # write single / multiple registers
    allowed_register_ranges: ["40001-40050"]  # setpoints only
    require_session: operator-role
    action: allow
  - name: engineering-download
    src: [eng-ws-01]
    dst: [plc-cell1-01]
    protocol: vendor_engineering_protocol
    require_plant_mode: maintenance
    require_change_ticket: true
    action: allow
logging:
  deny: always
  allow_writes: always
mode: monitor_only        # promote to enforce after baseline review
```

---

### Example: Deriving a Baseline Allow-List from Capture Data

Start from observed behavior, then review it manually before enforcing. This reuses a capture exported from `tshark` as CSV.

```python
import pandas as pd

# columns: frame.time_epoch, ip.src, ip.dst, modbus.func_code
df = pd.read_csv("modbus_events.csv").dropna(subset=["modbus.func_code"])

flows = (
    df.groupby(["ip.src", "ip.dst", "modbus.func_code"])
      .size()
      .reset_index(name="count")
)

stable = flows[flows["count"] >= 10]      # frequent, likely legitimate
rare   = flows[flows["count"] < 10]       # review manually, may be maintenance or attack

print(stable.to_string(index=False))
print(f"{len(rare)} rare flows need engineering review")
```

**Caution:** A baseline captured while an attacker is present will whitelist the attack. Capture across shifts, production modes, and maintenance windows, and validate each candidate rule with the process owner. Run in monitor-only mode first.

---

### Remote and Vendor Access

Remote access is a leading entry path for OT incidents, so it is the highest-value place to apply ZT controls.

| Legacy pattern | Zero trust pattern |
| --- | --- |
| Always-on site-to-site VPN with broad network reach | Per-session, per-target access through a broker in the DMZ |
| Shared vendor account | Named vendor identity, MFA, JIT window tied to a work order |
| Direct RDP or VNC to controllers | Brokered session to a jump host, with protocol and clipboard controls |
| Unrecorded sessions | Recorded and reviewable sessions with live supervision for critical work |
| Vendor laptop on the OT network | Vendor works from a managed jump host and files move through a staging area |
| Standing access | Access expires automatically |

---

### Latency and Availability Considerations

#### Inline Inspection Delay

Each inline inspection point adds delay. For $n$ inline enforcement points, each adding $t_{inspect}$:

$$t_{added} = n \cdot t_{inspect}$$

**Example**

Assume three inline protocol-inspecting enforcement points at 150 µs each (illustrative, since real values depend on device, rules, and load):

$$t_{added} = 3 \times 150\ \mu s = 450\ \mu s$$

- Against a 10 ms control cycle, this is 4.5% of the cycle, which is often acceptable.
- Against a 1 ms cycle, it is 45% of the cycle, which is not acceptable.

Hard real-time flows (for example PROFINET IRT or EtherCAT inside a cell) should stay inside a protected Layer 2 cell zone, with enforcement at the cell boundary and not between each pair of devices.

#### PDP Availability

If every flow required a live PDP decision, the path availability would be the product of component availabilities:

$$A_{path} = A_{PEP} \times A_{PDP}$$

A PDP with 99.9% availability allows about $0.001 \times 8760\ \text{h} \approx 8.76$ hours of unavailability per year, and a control path should not depend on that. The mitigation is architectural: PEPs hold locally cached, pre-compiled policy and keep enforcing during a PDP outage. Fresh PDP decisions are required only for new human or remote sessions, and those can fall back to break-glass procedures.

#### Fail-Open Versus Fail-Closed

| Flow type | Typical failure behavior | Rationale |
| --- | --- | --- |
| Remote and vendor access | Fail-closed | Loss of access is acceptable, an uncontrolled path is not |
| Enterprise to OT conduits | Fail-closed | Protects the process from the enterprise |
| Cyclic control traffic inside a cell | Fail-operational (static local policy persists) | Process continuity and safety |
| Safety system communication | Not dependent on the ZT stack | Safety integrity must be independent |

These are common starting points and the correct choice for a given plant is the output of a risk assessment.

---

### Threat Mapping

The table maps selected MITRE ATT&CK for ICS techniques to ZT controls. Technique identifiers should be checked against the current ATT&CK for ICS release.

| Technique (ID) | Description | ZT controls that reduce risk |
| --- | --- | --- |
| Valid Accounts (T0859) | Abuse of legitimate credentials | MFA at broker, individual accounts, JIT access, session monitoring |
| Remote Services (T0886) | Abuse of remote access mechanisms | Brokered access, default-deny conduits, no direct RDP to controllers |
| Default Credentials (T0812) | Use of vendor defaults | Credential management, asset hardening checks |
| Remote System Discovery (T0846) | Network scanning for targets | Segmentation, monitoring for new talkers, restricted discovery protocols |
| Unauthorized Command Message (T0855) | Injecting control commands | Function-code allow-lists, source allow-lists, command integrity monitoring |
| Modify Parameter (T0836) | Changing controller parameters | Register-range restrictions, role-based write control, alerting on writes |
| Program Download (T0843) | Pushing logic to a controller | Maintenance-mode gating, approved change ticket, hardened engineering workstation |

---

### Governance and Standards Alignment

| Source | Role |
| --- | --- |
| **NIST SP 800-207** | Core ZT architecture definition: tenets, PDP/PEP model, deployment variations |
| **NIST SP 800-82 Rev. 3** | Guide to OT security: OT-specific risks, architecture, and control guidance |
| **IEC 62443-3-2** | Risk assessment and zone/conduit partitioning |
| **IEC 62443-3-3** | System security requirements and security levels |
| **IEC 62443-4-1 / 4-2** | Secure product development lifecycle and component security requirements |
| **CISA Zero Trust Maturity Model** | Maturity stages across pillars |
| **NIST Cybersecurity Framework 2.0** | Govern, Identify, Protect, Detect, Respond, Recover functions |
| **NIST SP 1800-35** | Example ZTA implementations (primarily enterprise, useful for patterns) |
| **MITRE ATT&CK for ICS** | Adversary technique knowledge base for threat-informed design |

IEC 62443 and ZT are complementary. Zones and conduits give the segmentation structure, and ZT adds continuous verification, least privilege, and dynamic policy on top.

---

### Implementation Roadmap

```mermaid
flowchart LR
    P0[Phase 0: Govern and scope] --> P1[Phase 1: Discover and inventory]
    P1 --> P2[Phase 2: Segment]
    P2 --> P3[Phase 3: Secure access]
    P3 --> P4[Phase 4: Monitor and detect]
    P4 --> P5[Phase 5: Fine-grained policy]
    P5 --> P6[Phase 6: Automate and improve]
    P6 -.->|continuous| P1
```

| Phase | Activities | Exit criteria |
| --- | --- | --- |
| **0. Govern and scope** | Assign ownership (OT and IT), define safety constraints, set risk tolerance, choose a pilot area | Charter, pilot scope, and failure-mode requirements approved |
| **1. Discover and inventory** | Passive discovery, configuration backups, communication matrix, vendor and remote-access inventory | Inventory covers the pilot area, with owners per asset |
| **2. Segment** | Define zones and conduits, deploy default-deny conduits in monitor-only mode, then enforce | Conduits enforced, exceptions documented |
| **3. Secure access** | Deploy access broker, MFA, individual accounts, JIT vendor access, recording; define break-glass | All remote and privileged access is brokered |
| **4. Monitor and detect** | Passive monitoring, SIEM integration, baselines, alert triage runbooks | Alerts reviewed, baseline validated |
| **5. Fine-grained policy** | Function-code allow-lists, application allow-listing, device authentication where supported | Writes and downloads gated by role, mode, and ticket |
| **6. Automate and improve** | Policy-as-code, drift detection, safe automation, periodic review | Changes tested in a twin or lab before production |

Each phase should end with a staged rollout, an operator review, and a tested rollback plan. Start in a low-risk area (a non-critical unit or a lab) and expand.

---

### Benefits and Challenges

| Benefits | Challenges |
| --- | --- |
| Limits lateral movement from IT into OT and between cells | Legacy devices cannot authenticate or run agents |
| Reduces risk from stolen credentials and vendor access | False denials can disrupt operations or safety |
| Improves asset visibility and change accountability | Timing constraints limit inline inspection |
| Provides evidence for regulators and insurers | OT and IT teams have different priorities, skills, and vocabulary |
| Supports phased adoption on brownfield plants | Policy maintenance effort grows with the number of rules |
| Complements IEC 62443 programs | Product maturity for OT-native ZT varies [Inference] |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Copying enterprise ZT products into OT unchanged | Outages, unsupported devices, agent failures | Select OT-aware tools, pilot, and respect protocol and timing constraints |
| Per-request PDP dependency in the control path | PDP failure stops production | Cached local policy, out-of-band PDP |
| Enforcing before baselining | False denials | Monitor-only mode, validated baselines, operator review |
| No break-glass design | Operators locked out in an emergency | Documented, tested, audited emergency access |
| Blocking only at the perimeter | Lateral movement inside zones goes unseen | Internal conduits and cell-level controls |
| Contaminated baseline | Attack traffic is permitted | Capture across modes, verify with process owners |
| Ignoring safety systems | Safety integrity compromised | Keep the SIS independent, document interfaces |
| Treating ZT as a product purchase | Gaps in governance and process | Program with ownership, metrics, and MOC integration |
| Unreviewed vendor remote access | Persistent uncontrolled paths | Inventory vendor paths, broker everything, expire access |
| Stale policy | Drift between rules and reality | Periodic review, drift detection, policy-as-code |

---

### Key Points

- Zero trust in OT applies "never trust, always verify, assume breach" while giving priority to safety and availability, so IT practices must be adapted, not copied.
- Separate the policy plane from the control plane: dynamic PDP decisions for people and remote sessions, locally cached static policy for machine-to-machine control traffic.
- Segmentation with IEC 62443 zones and conduits, enforced default-deny, is usually the highest-value first step on legacy assets.
- Asset inventory and passive visibility come first, because policy cannot be written for devices nobody knows about.
- Protect remote and vendor access with brokered, MFA-protected, time-limited, recorded sessions.
- Gate high-impact actions (logic downloads, parameter changes) by role, plant mode, and approved change ticket.
- Define fail-open and fail-closed behavior per flow type, design break-glass access, and keep safety systems independent.
- Run new controls in monitor-only mode, validate baselines with process owners, and roll out in stages with a tested rollback.

### Conclusion

Zero trust for OT is an incremental program of segmentation, identity-centric access control, device visibility, and continuous monitoring, built around the physical process and not around the IT network. The strongest designs keep decision logic out of the control path, enforce narrow allow-lists close to the assets, apply full ZT rigor to human and remote access, and treat safety and availability as non-negotiable constraints. Because OT environments, protocols, and guidance continue to evolve, teams should confirm current standards and publications, pilot in low-risk areas, and expand only as monitoring and operational feedback justify it.

**References**

- [CISA and U.S. Government Partners Unveil Guide to Accelerate Zero Trust Adoption in Operational Technology (DoW CIO announcement)](https://dodcio.defense.gov/In-the-News/Article/4473613/cisa-and-us-government-partners-unveil-guide-to-accelerate-zero-trust-adoption/)
- [CSA Research Note: CISA Zero Trust for Operational Technology](https://labs.cloudsecurityalliance.org/research/csa-research-note-cisa-zero-trust-operational-technology-202/)

### Related Topics

- IEC 62443 zones, conduits, and security levels in practice
- NIST SP 800-207 deployment variations and PDP/PEP design
- Micro-segmentation with industrial firewalls and protocol DPI
- Unidirectional gateways and data diodes
- Privileged access management and secure remote access for vendors
- OPC UA security policies, certificate management, and Global Discovery Server
- IEEE 802.1X, 802.1AR (DevID), and MACsec (802.1AE) for device authentication and link protection
- MITRE ATT&CK for ICS and threat-informed segmentation
- Passive OT monitoring and AI-driven anomaly detection
- Digital twins for validating policy and segmentation changes
- Functional safety and cybersecurity interaction (IEC 61511, IEC 61508, IEC 62443)
- SBOMs and supply chain security for OT components