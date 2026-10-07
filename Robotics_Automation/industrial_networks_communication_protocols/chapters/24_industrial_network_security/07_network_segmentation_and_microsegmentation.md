## Network Segmentation and Microsegmentation


### Overview

**Network segmentation** divides a network into separate parts, called **zones**, and controls the traffic that may pass between them. **Microsegmentation** applies the same idea at much finer granularity: policy is defined per device, per workload, or per application flow, rather than per broad subnet. In **operational technology (OT)** environments, which monitor and control physical processes using PLCs (Programmable Logic Controllers), RTUs, DCS and SCADA servers, HMIs, and safety systems, segmentation is one of the highest-value defensive measures because it:

- limits the **blast radius** of an intrusion, so malware or an attacker in one area cannot freely reach others;
- protects **legacy devices** that cannot be patched or run security agents by controlling who can talk to them;
- separates **safety**, **control**, and **business** functions with different risk profiles;
- creates **observable choke points** where traffic can be logged and inspected;
- supports regulatory and standards expectations, including NIST SP 800-82, NIST SP 800-53 boundary-protection controls, and ISA/IEC 62443.

**Key Points**

- Segmentation is a **design discipline** (what must talk to what), not just a product (a firewall or a VLAN).
- A zone is only as good as the **policy at its boundary** and the **visibility** into what crosses it.
- OT segmentation must respect **real-time behavior, multicast and Layer 2 protocols, redundancy, and safety**; a rule that breaks a control loop is a failure of the design.
- Microsegmentation in OT usually relies on **network-based enforcement** (switch ACLs, per-cell industrial firewalls, bump-in-the-wire devices), since controllers rarely host agents.
- Start with **observation and monitor-only enforcement**, then tighten.

### Terminology

| Term | Meaning |
| --- | --- |
| Zone | A group of assets that share common security requirements and are managed under one policy (ISA/IEC 62443 term) |
| Conduit | A defined communication path between zones, with explicit allowed flows and protections (ISA/IEC 62443 term) |
| Segmentation | Dividing a network into zones with controlled boundaries |
| Segregation | Stronger separation, often with no direct connectivity or only brokered, one-way, or application-layer exchange |
| Isolation | Complete disconnection from other networks (often called an air gap; in practice rarely absolute because of removable media, maintenance laptops, and hidden links) |
| Microsegmentation | Fine-grained policy at the device, workload, or flow level, typically using an allow-list |
| Purdue-style model | A widely used reference layering placing enterprise IT at the top, then an industrial DMZ, site operations, supervisory control, basic control (PLCs), and the physical process at the bottom |
| Industrial DMZ | A buffer network between IT and OT hosting brokered services (historian replicas, patch staging, remote-access gateways) so that sessions terminate there rather than crossing directly |
| Blast radius | The set of assets an attacker can reach from a given foothold |

### Segmentation Models for OT

Several models are used, often in combination:

1. **Purdue-style layering**: segments by position in the control hierarchy. Easy to explain and map, but modern architectures (cloud analytics, IIoT, wireless) strain the strict hierarchy.
2. **Zones and conduits (ISA/IEC 62443)**: groups assets by common risk and security requirement, then specifies conduits and the controls on them. This is risk-based rather than purely topological.
3. **Functional or area segmentation**: separates production lines, units, or cells so that a problem in one line cannot spread to another.
4. **Criticality-based segmentation**: places the highest-consequence systems (for example, safety instrumented systems) in the most restricted zones.
5. **Data-flow-based segmentation**: derives zones and conduits from observed communication patterns, so the policy reflects what the process actually needs.

The diagram below is an illustrative composite of these models and not a figure from any one standard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 430" width="680" height="430" role="img">
<title>Zone, Conduit, and Microsegment Layout (svg_diagram)</title>
<rect x="0" y="0" width="680" height="430" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Zone, Conduit, and Microsegment Layout (svg_diagram)</text>
<rect x="230" y="38" width="220" height="44" fill="#dbe9f6" stroke="#2b5d8a" />
<text x="340" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Enterprise IT zone</text>
<rect x="230" y="90" width="220" height="8" fill="#c0392b" />
<text x="458" y="98" font-family="sans-serif" font-size="11" fill="#c0392b">Firewall (IT / DMZ)</text>
<rect x="230" y="106" width="220" height="44" fill="#fdebd0" stroke="#b9770e" />
<text x="340" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Industrial DMZ</text>
<rect x="230" y="158" width="220" height="8" fill="#c0392b" />
<text x="458" y="166" font-family="sans-serif" font-size="11" fill="#c0392b">Firewall (DMZ / OT)</text>
<rect x="230" y="174" width="220" height="44" fill="#e8f5e9" stroke="#2e7d32" />
<text x="340" y="202" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Site operations zone</text>
<rect x="60" y="230" width="560" height="8" fill="#c0392b" />
<text x="60" y="254" font-family="sans-serif" font-size="11" fill="#c0392b">Zone firewalls / Layer 3 boundaries (allow-listed conduits only)</text>
<rect x="60" y="262" width="170" height="96" fill="#e8f5e9" stroke="#2e7d32" />
<text x="145" y="282" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cell A zone</text>
<rect x="70" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="92" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">PLC</text>
<rect x="120" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="142" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HMI</text>
<rect x="170" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="192" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">I/O</text>
<rect x="255" y="262" width="170" height="96" fill="#e8f5e9" stroke="#2e7d32" />
<text x="340" y="282" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cell B zone</text>
<rect x="265" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="287" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">PLC</text>
<rect x="315" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="337" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HMI</text>
<rect x="365" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="387" y="341" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">I/O</text>
<rect x="450" y="262" width="170" height="96" fill="#fdecea" stroke="#c0392b" />
<text x="535" y="282" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Safety zone</text>
<rect x="460" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="482" y="341" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">SIS-A</text>
<rect x="510" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="532" y="341" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">SIS-B</text>
<rect x="560" y="326" width="44" height="22" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="582" y="341" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">EWS</text>
<rect x="60" y="388" width="28" height="6" fill="#c0392b" />
<text x="96" y="394" font-family="sans-serif" font-size="11" fill="#1a1a1a">Enforcement point</text>
<rect x="230" y="383" width="28" height="14" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="4,2" />
<text x="266" y="394" font-family="sans-serif" font-size="11" fill="#1a1a1a">Microsegment (per-device policy)</text>
<text x="60" y="418" font-family="sans-serif" font-size="11" fill="#1a1a1a">Cells communicate only through approved conduits; default is deny.</text>
</svg>

### Segmentation Techniques and Their Trade-offs

| Technique | Strength | OT considerations |
| --- | --- | --- |
| Physical separation (separate switches, cabling) | Strongest and simplest to reason about | Cost and cabling; still needs controlled maintenance access |
| VLANs (Layer 2) | Inexpensive logical separation | Not a security boundary on its own; misconfiguration (native VLAN, trunk negotiation, double tagging) can allow VLAN hopping; needs inter-VLAN filtering |
| Layer 3 routing with ACLs | Simple filtering at routed boundaries | Stateless ACLs do not track sessions; return traffic needs explicit handling |
| VRFs (virtual routing and forwarding) | Separate routing tables on shared hardware | Adds separation of address space; still requires filtered leak points |
| Stateful firewalls | Session tracking and richer policy | Needs HA planning; can be a latency or single-point-of-failure risk on control paths |
| Industrial / protocol-aware firewalls | Deep packet inspection of OT protocols, function-code filtering | Protocol support varies by product and version; ruggedized DIN-rail forms exist |
| Transparent (bridge-mode) firewalls | Inserted without readdressing | Useful for brownfield cells; ensure bypass or fail behavior is defined |
| Private VLANs (PVLAN) | Isolates ports within one VLAN | Platform-dependent; good for device-level isolation in a shared subnet |
| Unidirectional gateways (data diodes) | Hardware-enforced one-way flow | Suits high-consequence boundaries; complicates protocols needing replies |
| Network access control (802.1X, MAC-based) | Authenticates devices before access | Many OT devices lack supplicants, so MAC-based methods are common but weaker |
| Hypervisor distributed firewalls | Per-VM policy in virtualized SCADA/HMI | Covers virtual workloads only, not physical controllers |

[Inference] In practice, most mature OT sites combine physical or VLAN separation for coarse zones, stateful or industrial firewalls at conduits, and switch-level or inline controls for microsegmentation inside cells.

### Microsegmentation in OT

Microsegmentation replaces the implicit trust that exists inside a flat zone ("everything in the cell can reach everything else") with an explicit **allow-list per asset or per role**: which peers may reach it, on which protocol and port, in which direction, and (where inspectable) with which application-layer commands.

**Enforcement approaches**

1. **Switch-based controls**: port ACLs, VLAN ACLs, private VLANs, and vendor-specific group-based policy.
2. **Per-cell or per-device industrial firewalls**: a small firewall in front of a cell or even a single critical controller (a "bump-in-the-wire").
3. **Host-based controls**: host firewalls or agent-based microsegmentation on Windows or Linux servers, HMIs, and engineering workstations; typically not possible on PLCs.
4. **Hypervisor-based controls**: distributed firewalls for virtualized control-system servers.
5. **Identity- and role-based policy**: policy keyed on device identity or role rather than IP address, using NAC to assign devices to groups.

**Why not agents everywhere?** PLCs, RTUs, drives, and many embedded devices cannot host agents. Agent-based tools in OT are limited to general-purpose hosts, so network-based enforcement carries most of the burden.

**Operational cautions**

- **Layer 2 and multicast traffic**: some industrial protocols do not traverse routed boundaries. Segmenting such traffic requires keeping the communicating devices in the same Layer 2 domain, or using protocol-aware gateways.
- **Redundancy protocols**: ring and parallel redundancy mechanisms must be tested with any inline device.
- **Latency and jitter**: inline inspection adds delay; check it against the timing tolerance of the control loop.
- **Address-only policies**: IP-based allow-lists can be defeated by spoofing, so pair them with port security and device authentication where available.

### Protocol Considerations for Segmentation

Policy design depends on how each protocol behaves on the wire. Common defaults are shown below; always confirm against the actual vendor configuration.

| Protocol | Typical transport | Segmentation consideration |
| --- | --- | --- |
| Modbus/TCP | TCP 502 | No built-in authentication; filter by source and, where supported, by function code (read versus write) |
| EtherNet/IP and CIP | TCP 44818 (explicit messaging), UDP 2222 (implicit I/O, often multicast) | Implicit I/O multicast needs IGMP snooping or careful domain design |
| PROFINET | Layer 2 Ethernet frames (real-time) plus IP for some services | Real-time frames are not routable; keep devices in one L2 domain |
| Siemens S7 communication | TCP 102 | Restrict to engineering and supervisory sources |
| OPC UA | TCP 4840 by default | Supports security modes; firewall-friendly single port |
| OPC Classic (DCOM-based) | TCP 135 plus dynamic RPC ports | Hard to firewall; consider tunneling or migration to OPC UA |
| DNP3 | TCP or UDP 20000 | Common in utilities; prefer secure authentication variants where deployed |
| IEC 60870-5-104 | TCP 2404 | Restrict by endpoint pair |
| IEC 61850 MMS | TCP 102 | Client/server over IP, routable |
| IEC 61850 GOOSE and Sampled Values | Layer 2 multicast | Not routable; confine to the substation segment |
| BACnet/IP | UDP 47808 | Building automation; broadcast-heavy |
| NTP, syslog, DNS | UDP 123, UDP/TCP 514, 53 | Provide controlled infrastructure services per zone rather than reaching across zones |

### Design Process

```mermaid
flowchart LR
    A["1 Discover assets and flows passively"] --> B["2 Classify by function, criticality, safety impact"]
    B --> C["3 Define zones"]
    C --> D["4 Define conduits and allow-listed flows"]
    D --> E["5 Select enforcement per boundary"]
    E --> F["6 Deploy in monitor-only mode"]
    F --> G["7 Validate with operations and tune"]
    G --> H["8 Enforce default-deny"]
    H --> I["9 Review, test, and govern"]
    I --> B
```

1. **Discover**: build an asset inventory and map communication flows using passive methods such as TAPs, SPAN ports, and flow logs; active scanning of live controllers can disrupt them.
2. **Classify**: group assets by function, owner, criticality, and consequence of failure, including safety and environmental impact.
3. **Define zones**: aim for zones that share security requirements and operational ownership; avoid mixing safety, control, and general-purpose IT assets.
4. **Define conduits**: for each pair of zones that must communicate, list the exact flows: source, destination, protocol, port, direction, and purpose.
5. **Select enforcement**: choose the technology per boundary (physical, firewall, one-way gateway, switch ACL) based on criticality and timing constraints.
6. **Monitor-only deployment**: log what the policy would block before blocking it.
7. **Validate**: review exceptions with operations and engineering; test during planned windows with a rollback plan.
8. **Enforce**: move to default-deny once flows are understood.
9. **Govern**: rule review cadence, change tickets, and re-segmentation when the process changes.

### Zone and Conduit Matrix

An illustrative conduit definition table (values are examples):

| Conduit | From | To | Allowed | Notes |
| --- | --- | --- | --- | --- |
| C1 | Enterprise IT | Industrial DMZ | HTTPS to historian replica; approved file-transfer broker | No direct sessions into OT |
| C2 | Industrial DMZ | Site operations | Brokered remote access via jump host with MFA; approved patch distribution | Sessions recorded |
| C3 | Site operations | Cell zones | SCADA polling of PLCs; time sync | Engineering downloads only from the engineering workstation |
| C4 | Cell zones | Safety zone | Typically none; read-only status through a one-way path | Safety network kept separate |
| C5 | Cell A | Cell B | Denied by default | Cross-cell needs documented exception |

**Example: machine-readable zone policy**

```yaml
zones:
  site_ops: {cidr: 10.20.2.0/24, criticality: high}
  cell_a:   {cidr: 10.20.1.0/24, criticality: high}
  cell_b:   {cidr: 10.20.3.0/24, criticality: high}
default: deny
flows:
  - {id: C3-1, src: 10.20.2.10/32, dst: 10.20.1.11/32, proto: tcp, dport: 502, note: SCADA polling of PLC-A1}
  - {id: C3-2, src: 10.20.1.0/24,  dst: 10.20.2.20/32, proto: udp, dport: 123, note: Time sync to site NTP}
  - {id: C3-3, src: 10.20.5.10/32, dst: 10.20.1.0/24,  proto: tcp, dport: 44818, note: Engineering workstation downloads}
```

### Enforcement Examples

**Example: stateless ACL on a routed cell interface (Cisco IOS-style; syntax varies by vendor and version)**

```text
ip access-list extended OPS-TO-CELL-A
 remark SCADA polling of PLC-A1
 permit tcp host 10.20.2.10 host 10.20.1.11 eq 502
 remark Engineering downloads only from the engineering workstation
 permit tcp host 10.20.5.10 10.20.1.0 0.0.0.255 eq 44818
 deny ip any any log
!
interface Vlan120
 description CELL-A gateway
 ip access-group OPS-TO-CELL-A out
```

Applied outbound on the cell gateway, this filters traffic entering the cell. A stateless ACL does not track sessions, so reply traffic needs a matching ACL in the opposite direction or, preferably, a stateful firewall.

**Example: intra-VLAN isolation with private VLANs (platform-dependent)**

```text
vlan 121
 private-vlan isolated
vlan 120
 private-vlan primary
 private-vlan association 121
!
interface GigabitEthernet1/0/5
 description PLC-A1
 switchport mode private-vlan host
 switchport private-vlan host-association 120 121
!
interface GigabitEthernet1/0/1
 description Cell gateway
 switchport mode private-vlan promiscuous
 switchport private-vlan mapping 120 121
```

Isolated ports can reach the promiscuous (gateway) port but not each other, so one compromised device cannot directly attack its neighbors in the same subnet. PVLAN support and exact commands depend on the switch platform.

**Example: validating observed flows against the allow-list**

This script compares exported flow records to an allow-list, which is useful during monitor-only deployment.

```python
import csv
import ipaddress

ALLOW = [
    ("10.20.2.10/32", "10.20.1.11/32", "tcp", 502),
    ("10.20.1.0/24",  "10.20.2.20/32", "udp", 123),
]
RULES = [(ipaddress.ip_network(s), ipaddress.ip_network(d), p, port)
         for s, d, p, port in ALLOW]

def permitted(src, dst, proto, dport):
    s, d = ipaddress.ip_address(src), ipaddress.ip_address(dst)
    return any(s in rs and d in rd and proto == rp and dport == rport
               for rs, rd, rp, rport in RULES)

violations = {}
with open("flows.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        key = (row["src"], row["dst"], row["proto"], int(row["dport"]))
        if not permitted(*key):
            violations[key] = violations.get(key, 0) + int(row["count"])

for (src, dst, proto, dport), n in sorted(violations.items(), key=lambda kv: -kv[1]):
    print(f"{src} -> {dst} {proto}/{dport}  x{n}")
```

With this `flows.csv`:

```text
src,dst,proto,dport,count
10.20.2.10,10.20.1.11,tcp,502,18204
10.20.1.11,10.20.2.20,udp,123,720
10.20.5.10,10.20.1.11,tcp,44818,35
10.20.1.12,10.20.3.14,tcp,502,12
```

**Output**

```text
10.20.5.10 -> 10.20.1.11 tcp/44818  x35
10.20.1.12 -> 10.20.3.14 tcp/502  x12
```

Each reported flow is either a missing legitimate rule (for example, the engineering download) or an unexpected cross-cell connection that deserves investigation.

### Quantifying the Benefit

For $N$ hosts on one flat network, the number of possible host pairs that could communicate is:

$$P_{flat} = \frac{N(N-1)}{2}$$

If the hosts are split into zones of sizes $n_i$ with no cross-zone communication, the intra-zone pair count is:

$$P_{zoned} = \sum_i \frac{n_i(n_i-1)}{2}$$

and the reduction in reachable pairs is:

$$\text{reduction} = 1 - \frac{P_{zoned}}{P_{flat}}$$

For $N = 200$ split into 10 zones of 20 hosts, $P_{flat} = 19900$ and $P_{zoned} = 1900$, a reduction of about 90.5%. With microsegmentation where each device talks to roughly $d = 3$ allowed peers, the allowed pair count is about $\frac{N \cdot d}{2} = 300$, a reduction of about 98.5%. Conduits add back some pairs, so these figures are idealized upper bounds. [Inference] Reachable-pair reduction is a useful comparative heuristic, but it does not capture the severity of individual paths or the strength of each control.

**Latency budget.** Inline inspection must fit within the loop's timing tolerance. If a control loop's total delay is:

$$T_{loop} = T_{sense} + T_{net} + T_{proc} + T_{act}$$

then any inline device adds $\Delta$ to $T_{net}$, and the design requirement is that $T_{loop} + \Delta$ remains below the process's allowed limit, including worst-case jitter.

### Special Cases and Design Patterns

- **Industrial DMZ**: place brokered services here (historian replicas, patch and antivirus staging, file-transfer brokers, remote-access gateways) so no direct IT-to-OT session exists.
- **Safety networks**: keep safety instrumented systems on a dedicated, tightly restricted segment, with engineering access limited and controlled. Independence reduces risk but does not make a safety system immune to cyber attack.
- **Engineering workstations**: a workstation with interfaces in multiple zones bridges them. Prefer a dedicated engineering zone with controlled conduits, or per-zone engineering stations.
- **Infrastructure services**: provide DNS, NTP, directory, and logging services per zone or through tightly defined conduits instead of opening broad paths to a central IT service.
- **Remote and vendor access**: terminate vendor sessions on a jump host in the DMZ, enforce MFA, time-limit access, and record sessions.
- **Wireless**: place wireless networks in their own zones with strong authentication and rogue-device detection.
- **IIoT and cloud connectivity**: prefer outbound, brokered, or one-way data paths from OT to cloud services over inbound connections.
- **Virtualized control systems**: use hypervisor-based distributed firewalls for east-west traffic between virtual machines, but remember the physical controllers remain outside that enforcement.
- **Private cellular and 5G**: treat as another zone with its own boundary controls.

### Resilience and Operations

- **Fail-open versus fail-closed**: decide per boundary, with operations and safety, what an inline device should do when it fails. Fail-closed protects against attack but can stop a process; fail-open keeps production running but removes protection.
- **Bypass and HA**: hardware bypass or redundant pairs prevent a security device from becoming a single point of failure.
- **Change management**: every rule change goes through a ticket with business justification; temporary rules get expiry dates.
- **Rule hygiene**: periodically remove unused rules using hit-count data, and eliminate any-any rules.
- **Testing**: validate segmentation using flow logs, firewall hit counts, and tests in a lab or maintenance window; avoid aggressive scanning of production controllers.
- **Documentation**: keep network diagrams, the zone and conduit register, and the allow-list consistent with what is deployed.

### Relation to Standards and Frameworks

- **NIST SP 800-82 Rev. 3** recommends segmentation and segregation of OT from IT and within OT, boundary firewalls, and DMZ architectures as core architectural practices.
- **NIST SP 800-53 Rev. 5** includes boundary protection (SC-7, including deny-by-default and isolation of system components enhancements), information flow enforcement (AC-4), and system partitioning (SC-32).
- **ISA/IEC 62443-3-2** defines the zone-and-conduit risk assessment approach; **62443-3-3** includes requirements on network segmentation and zone boundary protection within its restricted data flow foundational requirement.
- **NIST SP 800-207 (Zero Trust Architecture)** supplies principles (least privilege, explicit verification, assume breach) that microsegmentation operationalizes; [Inference] applying full zero trust to controllers is limited by what legacy OT devices can support.
- Government cybersecurity agencies, including CISA and the NSA, have published segmentation guidance emphasizing layered, application-aware boundaries.

### Common Pitfalls

- Treating VLANs as a complete security boundary without inter-VLAN filtering and hardened trunks.
- Leaving **any-any** or overly broad rules at conduits "temporarily".
- Dual-homed workstations or unmanaged modems that bypass the boundary.
- Enforcing a policy without a baseline, causing outages from unrecognized legitimate flows.
- Ignoring multicast and Layer 2 industrial protocols when splitting networks.
- Forgetting dynamic-port protocols such as OPC Classic when writing firewall rules.
- Inline devices without a defined failure mode or bypass.
- Relying solely on IP-address-based rules without port security or device authentication.
- A flat management network that gives administrators of every zone a common path.
- Letting rules drift away from the documented design.

**Conclusion**

Network segmentation and microsegmentation reduce the reach of any intrusion in OT environments by dividing assets into zones, restricting conduits to explicit allow-lists, and, where warranted, enforcing per-device or per-cell policy. Success depends on understanding actual communication flows, respecting real-time and Layer 2 protocol behavior, choosing enforcement that suits each boundary's criticality, and operating the policy through monitoring, testing, and disciplined change management.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels
- Industrial DMZ design and brokered services
- Unidirectional gateways and data diodes
- Industrial firewalls and OT protocol deep packet inspection
- Network access control for OT devices
- Passive OT asset discovery and flow monitoring
- Secure remote access and jump hosts for OT
- Layer 2 security hardening for industrial switches
- Zero trust principles in OT environments
- Safety instrumented system network isolation