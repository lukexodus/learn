## Purdue Model and Zone Segmentation


### Overview

The **Purdue Model** (formally the Purdue Enterprise Reference Architecture, PERA, developed at Purdue University in the early 1990s, with Theodore J. Williams as its principal author) is a reference model that divides an industrial enterprise into hierarchical functional levels. It was adopted into the ISA-95 functional hierarchy and is widely used as a logical map of where industrial assets sit and how they should communicate.

**Zone segmentation** is the security practice of grouping assets with similar function, criticality, and trust into **zones** and restricting traffic between them through controlled **conduits**. The terms "zone" and "conduit" come from ISA/IEC 62443. A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that executes control logic in a cyclic scan. It sits at Purdue Level 1 and is the asset that segmentation is ultimately meant to protect.

The two ideas are complementary. The Purdue Model supplies a vocabulary and a layering convention. Zone segmentation supplies the enforcement design: which assets share a boundary, which flows cross it, and which controls police it.

**Key Points**

- The Purdue Model is a logical reference, not a mandated network topology. Real plants map it onto VLANs, firewalls, and physical cabling in many ways.
- The Industrial Demilitarized Zone (IDMZ, commonly called "Level 3.5") was not in the original PERA. It is a security addition popularized by industry reference architectures and by ISA/IEC 62443-style designs.
- Segmentation limits the blast radius of compromise and reduces unauthorized access to controllers. It cannot compensate for weak controller configuration, unmanaged remote access, or unsafe process design.
- Behavior of specific firewalls, switches, and PLC network stacks varies by vendor and firmware. Validate designs in a lab or during a maintenance window.

### Purdue Levels in Detail

| Level | Name | Function | Typical assets | Timing character | Primary security concerns |
| --- | --- | --- | --- | --- | --- |
| 5 | Enterprise Network | Corporate IT, business planning | Email, internet gateways, corporate cloud | Seconds to hours | Phishing, ransomware, credential theft |
| 4 | Site Business Planning and Logistics | Production scheduling, ERP, MES interface | ERP, reporting, business analytics | Seconds to minutes | Pivot from IT toward OT |
| 3.5 | Industrial DMZ (IDMZ) | Brokered exchange between IT and OT | Jump host, patch relay, historian replica, remote-access gateway, application proxies | N/A | Boundary enforcement, no direct IT-to-OT sessions |
| 3 | Site Operations | Site-wide operations management | Historian, batch and recipe servers, OT directory services, patch and antivirus servers, monitoring | Seconds | Credential reuse, lateral movement into control |
| 2 | Area Supervisory Control | Operator supervision of areas or lines | HMI, SCADA clients, engineering workstations, alarm servers | Sub-second to seconds | Compromised workstations, malicious logic downloads |
| 1 | Basic Control | Real-time control | PLCs, RTUs, intelligent electronic devices, drive controllers, safety controllers | Milliseconds scan, deterministic | Unauthorized logic or firmware changes, protocol abuse |
| 0 | Process | Physical process | Sensors, actuators, valves, motors, field I/O | Real time | Physical tampering, signal manipulation |

Many organizations also define a **Safety zone** for the Safety Instrumented System (SIS), the independent protection layer that performs emergency shutdown. It is commonly placed alongside Level 1 and isolated from the basic control network.

### Core Zone and Conduit Concepts (ISA/IEC 62443)

- **Zone**: a logical or physical grouping of assets that share common security requirements. A zone has a boundary, and every asset in it is trusted at the same level.
- **Conduit**: a logical grouping of communication channels connecting two or more zones. A conduit has its own security requirements and must be explicitly permitted.
- **Security Level (SL)**: a measure of resistance to attack. ISA/IEC 62443-3-3 defines SL 1 to SL 4, ranging from protection against casual or coincidental violation (SL 1) to protection against intentional violation using sophisticated means with extended resources (SL 4). **SL-T** (target) is what the design requires, **SL-A** (achieved) is what the implementation actually provides, and **SL-C** (capability) is what a component can provide.
- **Foundational Requirements (FRs)**: Identification and Authentication Control (FR 1), Use Control (FR 2), System Integrity (FR 3), Data Confidentiality (FR 4), Restricted Data Flow (FR 5), Timely Response to Events (FR 6), and Resource Availability (FR 7). Zone segmentation primarily implements **FR 5, Restricted Data Flow**.
- ISA/IEC 62443-3-2 describes the risk assessment and zone and conduit partitioning methodology. ISA/IEC 62443-3-3 defines system security requirements by SL.

**Why a hierarchy reduces complexity.** If a network has $n$ zones and every pair could communicate, the number of potential bidirectional conduits is:

$$C_{\text{mesh}} = \frac{n(n-1)}{2}$$

A strict hierarchical layout, where each zone talks only to its adjacent layer, needs roughly:

$$C_{\text{hier}} = n - 1$$

For $n = 8$, a full mesh implies 28 potential conduits, while a hierarchy implies 7. Fewer conduits means a smaller rule set to design, audit, and defend. Directed rule pairs grow as $n(n-1)$, so the default-deny posture also keeps the policy reviewable.

### Reference Architecture

The following diagram shows a common Purdue-aligned layout with an IDMZ, enforcement points, area supervisory and cell zones, and a separate safety zone.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 510" width="800" height="510" role="img" aria-label="Purdue model zones and conduits">
<title>Purdue Model Zones and Conduits (svg_diagram)</title>
<text x="20" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Purdue Model Zones and Conduits (svg_diagram)</text>
<rect x="20" y="40" width="540" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="30" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 4-5: Enterprise Zone</text>
<text x="30" y="82" font-family="Arial, sans-serif" font-size="12" fill="#111111">ERP, email, internet access, corporate users</text>
<rect x="20" y="100" width="540" height="10" fill="#dc2626" />
<text x="30" y="108" font-family="Arial, sans-serif" font-size="9" fill="#ffffff">Conduit FW-1: enterprise to IDMZ (brokered services only)</text>
<rect x="20" y="114" width="540" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="30" y="136" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="30" y="156" font-family="Arial, sans-serif" font-size="12" fill="#111111">Jump host, historian replica, patch relay, remote access gateway</text>
<rect x="20" y="174" width="540" height="10" fill="#dc2626" />
<text x="30" y="182" font-family="Arial, sans-serif" font-size="9" fill="#ffffff">Conduit FW-2: IDMZ to site operations (inside-initiated where possible)</text>
<rect x="20" y="188" width="540" height="56" rx="6" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="30" y="210" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations Zone</text>
<text x="30" y="230" font-family="Arial, sans-serif" font-size="12" fill="#111111">Historian, OT directory services, monitoring, backup server</text>
<rect x="20" y="248" width="540" height="10" fill="#ea580c" />
<text x="30" y="256" font-family="Arial, sans-serif" font-size="9" fill="#ffffff">Conduit FW-3: site operations to area supervisory</text>
<rect x="20" y="262" width="540" height="56" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="30" y="284" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: Area Supervisory Zone</text>
<text x="30" y="304" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI, SCADA clients, engineering workstation, alarm server</text>
<rect x="20" y="322" width="540" height="10" fill="#ea580c" />
<text x="30" y="330" font-family="Arial, sans-serif" font-size="9" fill="#ffffff">Conduit FW-4: supervisory to cell zones (per-device allow rules)</text>
<rect x="20" y="336" width="540" height="90" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="30" y="354" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Basic Control (cell and area zones)</text>
<rect x="30" y="364" width="160" height="54" rx="4" fill="#ffffff" stroke="#991b1b" stroke-width="1" />
<text x="38" y="384" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell A zone</text>
<text x="38" y="402" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC-A1, drives, I/O</text>
<rect x="200" y="364" width="160" height="54" rx="4" fill="#ffffff" stroke="#991b1b" stroke-width="1" />
<text x="208" y="384" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell B zone</text>
<text x="208" y="402" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC-B1, remote I/O</text>
<rect x="380" y="364" width="170" height="54" rx="4" fill="#f5f3ff" stroke="#6d28d9" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="388" y="384" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety zone (SIS)</text>
<text x="388" y="402" font-family="Arial, sans-serif" font-size="11" fill="#111111">Isolated logic solver</text>
<rect x="20" y="432" width="540" height="50" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="30" y="454" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0: Physical Process</text>
<text x="30" y="472" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensors, actuators, valves, motors, mechanical protection</text>
<rect x="580" y="114" width="200" height="56" rx="6" fill="#ffffff" stroke="#92400e" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="588" y="134" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">IDMZ rules</text>
<text x="588" y="152" font-family="Arial, sans-serif" font-size="11" fill="#111111">No pass-through sessions</text>
<rect x="580" y="188" width="200" height="56" rx="6" fill="#ffffff" stroke="#9a3412" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="588" y="208" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Site operations</text>
<text x="588" y="226" font-family="Arial, sans-serif" font-size="11" fill="#111111">Central logs, OT identity</text>
<rect x="580" y="262" width="200" height="56" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="588" y="282" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Supervisory hosts</text>
<text x="588" y="300" font-family="Arial, sans-serif" font-size="11" fill="#111111">Allowlisting, USB control</text>
<rect x="580" y="336" width="200" height="90" rx="6" fill="#ffffff" stroke="#991b1b" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="588" y="356" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell zone rules</text>
<text x="588" y="374" font-family="Arial, sans-serif" font-size="11" fill="#111111">Per-PLC allow lists</text>
<text x="588" y="390" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mode switch in RUN</text>
<text x="588" y="406" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety zone: no inbound</text>
<rect x="580" y="432" width="200" height="50" rx="6" fill="#ffffff" stroke="#374151" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="588" y="452" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Engineering safeguards</text>
<text x="588" y="470" font-family="Arial, sans-serif" font-size="11" fill="#111111">Interlocks, relief devices</text>
<text x="20" y="502" font-family="Arial, sans-serif" font-size="11" fill="#111111">Colored bars are conduits with enforcement points. Placement of FW-3 and FW-4 varies by site criticality.</text>
</svg>

### Industrial DMZ (Level 3.5) Design

The IDMZ is the single most important segmentation control in the model. Its purpose is to ensure that **no session passes directly between IT and OT**. Each side communicates with a broker service in the DMZ instead.

**Design rules**

1. **Terminate and re-originate.** Enterprise users connect to DMZ services. Those services open separate, new sessions to OT hosts, or OT hosts push data into the DMZ.
2. **Prefer OT-initiated flows.** For data export (historian, production data), the Level 3 server initiates the connection to the DMZ replica. This avoids inbound firewall openings into OT.
3. **Use two enforcement points.** Place firewalls (or two interfaces with distinct policy sets) on the IT side and the OT side of the DMZ. Some organizations use different vendors to reduce common-mode vulnerability. This is a defense-in-depth choice, not a requirement.
4. **Deny by default** and write explicit, minimal rules by source, destination, protocol, and port.
5. **Harden DMZ hosts.** Apply patching, application allowlisting, logging, and strict administrative access. DMZ hosts are high-value targets.
6. **No file shares or domain trust** between IT and OT directories. Use separate OT identity services and brokered authentication.

**Typical DMZ services**

| Service | Role |
| --- | --- |
| Remote access gateway and jump host | Brokered, multi-factor, recorded access for employees and vendors |
| Historian replica | Receives data from the site historian, serves enterprise users |
| Patch and antivirus relay | Stages vetted updates for OT |
| Application proxy and protocol break | Terminates protocols and inspects content |
| Time and logging relay | Feeds central security monitoring |
| Data diode or unidirectional gateway | Hardware-enforced one-way transfer for high-consequence zones |

The sequence below shows how enterprise users get historian data without inbound access to the OT network.

```mermaid
sequenceDiagram
    participant EU as Enterprise User
    participant FW1 as FW-1 Enterprise to IDMZ
    participant DR as DMZ Historian Replica
    participant FW2 as FW-2 IDMZ to Site Ops
    participant SH as Site Historian Level 3
    SH->>FW2: Outbound push over TLS port 443
    FW2->>DR: Permit OT-initiated session
    DR-->>SH: Acknowledge
    EU->>FW1: HTTPS request for trend data
    FW1->>DR: Permit port 443 to replica only
    DR-->>EU: Return replicated data
    Note over EU,SH: No session ever spans enterprise and Level 3
```

### Segmentation Techniques

| Technique | Layer | Strength | Limitations in OT |
| --- | --- | --- | --- |
| Physical separation (air gap or dedicated cabling) | 1 | Strongest isolation | Costly, rarely complete in practice because of USB, laptops, and vendor access |
| VLANs | 2 | Cheap, flexible broadcast domain separation | Not a security boundary by itself. Misconfiguration (for example trunk or native VLAN errors) can allow hopping |
| Stateful firewall (zone-based) | 3-4 | Explicit allow lists between zones | Must handle OT protocols and latency; inline failure risk |
| Industrial firewall with deep packet inspection | 3-7 | Can filter by protocol function (for example block write or program-download commands) | Protocol parser coverage varies by vendor; requires testing against each controller family |
| Layer 2 transparent (bridge) firewall | 2-4 | Inserts enforcement without re-addressing | Fits brownfield plants; multicast behavior must be validated |
| Unidirectional gateway (data diode) | 1-7 | Hardware-enforced one-way flow | Application-level replication complexity; no return channel |
| Microsegmentation (host or switch-port ACLs) | 2-4 | Fine-grained per-device policy | Management overhead; policy drift without tooling |
| Port security and 802.1X | 2 | Prevents rogue devices | Legacy devices may not support 802.1X; use MAC-based controls as compensation |

**PLC-specific segmentation considerations**

- **Non-routable and Layer 2 protocols.** Some industrial protocols (for example PROFINET real-time communication) operate at Layer 2 and cannot cross routed boundaries. Such devices must stay in the same Layer 2 segment, which makes the cell zone the natural boundary.
- **Multicast.** Producer-consumer protocols such as EtherNet/IP implicit I/O use multicast or unicast UDP, which requires correct IGMP snooping and querier configuration. Overly aggressive filtering can break I/O connections and stop production.
- **Determinism.** Inline security devices add latency and jitter. Keep control traffic between a controller and its I/O inside the cell, and place enforcement at the cell edge, not between a PLC and its I/O.
- **Failure behavior.** Define whether an inline firewall fails open or fails closed. For OT, the decision is a safety and availability question that engineering must approve.
- **Ring topologies** (such as Device Level Ring or Media Redundancy Protocol) are intra-zone constructs. Do not let a ring span multiple security zones.

### Zone Design Method

```mermaid
flowchart TD
    A["Inventory assets and map communication flows"] --> B["Assess consequence and likelihood per asset group"]
    B --> C["Partition into zones by function, criticality, and trust"]
    C --> D["Assign target Security Level SL-T per zone"]
    D --> E["Define conduits and allowed flows - default deny"]
    E --> F["Select enforcement - firewall, VLAN, diode, 802.1X"]
    F --> G["Pilot in lab or maintenance window"]
    G --> H{"Process and safety impact acceptable?"}
    H -- No --> E
    H -- Yes --> I["Deploy and document"]
    I --> J["Monitor conduits and review rules periodically"]
    J --> B
```

**Criteria for grouping assets into a zone**

- Same function or process area (for example, a packaging line)
- Same criticality and consequence of compromise
- Same technology and protocols (for example, a vendor's controller family and its engineering tools)
- Same physical location or access control
- Same lifecycle and patching constraints (for example, unsupported legacy devices in a quarantine zone)
- Same required SL-T

**Example zone catalog**

| Zone | Purdue level | Assets | SL-T (example) | Allowed conduits |
| --- | --- | --- | --- | --- |
| Enterprise | 4-5 | Business IT | Defined by IT policy | To IDMZ only |
| IDMZ | 3.5 | Jump host, replica, patch relay | SL 3 | To Enterprise and Site Ops (brokered) |
| Site Operations | 3 | Historian, OT directory services | SL 2 | To IDMZ and Area Supervisory |
| Area Supervisory | 2 | HMI, SCADA client, engineering workstation | SL 2 | To Site Ops and cell zones |
| Cell A | 1 | PLC-A1, drives, I/O | SL 2-3 | From Area Supervisory (HMI), EWS (change window only) |
| Cell B | 1 | PLC-B1, remote I/O | SL 2-3 | From Area Supervisory |
| Safety (SIS) | 1 | Safety logic solver | SL 3 | No inbound from control network; read-only diagnostics if justified |
| Legacy quarantine | 1-2 | Unsupported devices | Compensating controls | Strictly limited, monitored |

The SL-T values are illustrative. Assign them from a documented risk assessment for each site.

### Conduit Policy Example

| # | Source zone | Destination zone | Protocol / port (typical) | Action | Condition |
| --- | --- | --- | --- | --- | --- |
| 1 | Enterprise | IDMZ | HTTPS 443 | Allow | To replica or gateway only |
| 2 | Site Operations | IDMZ | TLS 443 | Allow | Historian push, OT-initiated |
| 3 | IDMZ | Area Supervisory | RDP/SSH via broker | Allow | MFA, recorded session |
| 4 | Site Operations | Area Supervisory | OPC UA 4840 | Allow | Security mode sign and encrypt where supported |
| 5 | Area Supervisory (HMI) | Cell A | EtherNet/IP explicit TCP 44818 | Allow | Per-device |
| 6 | Area Supervisory (EWS) | Cell A | Vendor programming protocol | Allow | Approved change window only |
| 7 | Cell A | Cell B | Any | Deny | No lateral cell-to-cell traffic unless engineered |
| 8 | Any | Safety zone | Any | Deny | Maintenance through physically controlled path |
| 9 | Enterprise | Site Ops, Area, Cell | Any | Deny | Must traverse IDMZ |
| 10 | Any | Any | Any | Deny and log | Final rule |

Port numbers differ by vendor, product, and configuration. Confirm them from product documentation and observed traffic.

**Example: firewall policy between Area Supervisory and Cell A**

This `nftables` rule set illustrates a stateful zone firewall on a Linux-based enforcement device. Commercial industrial firewalls use different syntax, but the logic is the same.

```text
#!/usr/sbin/nft -f
flush ruleset

table inet ot_zone_fw {
    set hmi_hosts  { type ipv4_addr; elements = { 10.4.1.21, 10.4.1.22 } }
    set eng_ws     { type ipv4_addr; elements = { 10.4.1.50 } }
    set cell_a_plc { type ipv4_addr; elements = { 10.5.1.11, 10.5.1.12 } }

    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state invalid drop
        ct state established,related accept

        # HMI to PLC explicit messaging
        ip saddr @hmi_hosts ip daddr @cell_a_plc tcp dport 44818 accept

        # Engineering workstation: only inside the approved change window
        ip saddr @eng_ws ip daddr @cell_a_plc tcp dport 44818 meta hour "08:00"-"16:00" accept

        # Rate-limited logging of everything else, then default drop
        limit rate 10/minute log prefix "OT-ZONE-DROP "
    }
}
```

The time-window rule is a simple compensating control. In practice a change ticket system or a brokered remote access gateway should authorize EWS access dynamically. Behavior of `meta hour` depends on the device's time zone and clock synchronization.

### Validating Observed Traffic Against the Zone Model

This script classifies observed flows (for example, exported from a passive network monitor) into zones, checks them against the conduit policy, and flags flows that skip the IDMZ or the Purdue hierarchy.

```python
#!/usr/bin/env python3
"""Check observed flows against a Purdue-aligned zone and conduit policy."""
import csv
import ipaddress
import sys

ZONES = [
    ("10.1.0.0/16", "ENTERPRISE", 4.0),
    ("10.2.0.0/24", "DMZ", 3.5),
    ("10.3.0.0/24", "SITE_OPS", 3.0),
    ("10.4.1.0/24", "AREA_SUP", 2.0),
    ("10.5.1.0/24", "CELL_A", 1.0),
    ("10.5.2.0/24", "CELL_B", 1.0),
]
NETS = [(ipaddress.ip_network(cidr), zone, level) for cidr, zone, level in ZONES]

ALLOWED = {
    ("ENTERPRISE", "DMZ", "tcp", 443),
    ("SITE_OPS", "DMZ", "tcp", 443),
    ("DMZ", "SITE_OPS", "tcp", 443),
    ("SITE_OPS", "AREA_SUP", "tcp", 4840),
    ("AREA_SUP", "CELL_A", "tcp", 44818),
    ("AREA_SUP", "CELL_B", "tcp", 502),
}


def lookup(ip: str):
    addr = ipaddress.ip_address(ip)
    for net, zone, level in NETS:
        if addr in net:
            return zone, level
    return "UNMAPPED", None


def skips_boundary(l1: float, l2: float) -> bool:
    """True if a flow jumps more than one level or crosses the IDMZ boundary directly."""
    crosses_idmz = min(l1, l2) <= 3.0 and max(l1, l2) >= 4.0
    return abs(l1 - l2) > 1 or crosses_idmz


def evaluate(row: dict):
    sz, sl = lookup(row["src"])
    dz, dl = lookup(row["dst"])
    proto, port = row["proto"].lower(), int(row["port"])
    reasons = []
    if sz == "UNMAPPED" or dz == "UNMAPPED":
        reasons.append("unmapped address")
    else:
        if sz != dz and (sz, dz, proto, port) not in ALLOWED:
            reasons.append("not in conduit policy")
        if sz != dz and skips_boundary(sl, dl):
            reasons.append("skips IDMZ or level boundary")
    return sz, dz, proto, port, reasons


def main(path: str) -> int:
    total = bad = 0
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            total += 1
            sz, dz, proto, port, reasons = evaluate(row)
            status = "OK" if not reasons else "VIOLATION"
            bad += bool(reasons)
            line = f"{status:<10} {row['src']} -> {row['dst']} [{sz} -> {dz}] {proto}/{port}"
            if reasons:
                line += "  <- " + "; ".join(reasons)
            print(line)
    print(f"SUMMARY: {total - bad} of {total} flows compliant")
    return 1 if bad else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: zone_check.py <flows.csv>")
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
```

**Example**

Input `flows.csv`:

```text
src,dst,proto,port
10.1.5.20,10.2.0.10,tcp,443
10.4.1.21,10.5.1.11,tcp,44818
10.1.5.20,10.3.0.30,tcp,3389
10.1.7.8,10.5.2.12,tcp,502
10.5.1.11,10.5.2.12,tcp,502
10.9.9.9,10.5.1.11,tcp,44818
```

**Output**

```text
OK         10.1.5.20 -> 10.2.0.10 [ENTERPRISE -> DMZ] tcp/443
OK         10.4.1.21 -> 10.5.1.11 [AREA_SUP -> CELL_A] tcp/44818
VIOLATION  10.1.5.20 -> 10.3.0.30 [ENTERPRISE -> SITE_OPS] tcp/3389  <- not in conduit policy; skips IDMZ or level boundary
VIOLATION  10.1.7.8 -> 10.5.2.12 [ENTERPRISE -> CELL_B] tcp/502  <- not in conduit policy; skips IDMZ or level boundary
VIOLATION  10.5.1.11 -> 10.5.2.12 [CELL_A -> CELL_B] tcp/502  <- not in conduit policy
VIOLATION  10.9.9.9 -> 10.5.1.11 [UNMAPPED -> CELL_A] tcp/44818  <- unmapped address
SUMMARY: 2 of 6 flows compliant
```

Flows 3 and 4 show direct enterprise-to-OT paths, a classic ransomware pivot route. Flow 5 shows lateral movement between cells. Flow 6 shows a rogue or undocumented device.

### Remote Access, Wireless, and Vendor Connections

These are the most common ways segmentation is bypassed.

- **Remote access**: terminate in the IDMZ at a jump host or remote access gateway, require multi-factor authentication, issue time-bound vendor accounts, record sessions, and avoid always-on vendor VPNs that land directly in Level 2 or Level 1.
- **Cellular modems and routers**: unmanaged modems on PLC panels create hidden conduits to the internet. Inventory and prohibit them, or manage them as formal conduits.
- **Wireless**: treat Wi-Fi as a separate zone with strong authentication and no direct bridging into cell zones.
- **Dual-homed laptops and engineering workstations**: a workstation connected to both enterprise and control networks defeats segmentation. Use dedicated, hardened engineering workstations in Level 2 and controlled transfer for files.
- **Removable media**: use a scanning kiosk or transfer station and enforce USB policy on Level 2 and Level 3 hosts.

### The Safety Zone

A Safety Instrumented System (SIS) must remain able to bring the process to a safe state even if the basic control network is fully compromised. Common practices:

- Use a dedicated network or physically separate interface for the safety controller.
- Block all inbound traffic from the basic control network to the safety zone. If diagnostics are required, use a one-way or heavily restricted path.
- Keep the safety controller's programming mode locked (keyswitch in RUN) and restrict engineering access with physical and procedural controls.
- Maintain independent engineering workstations or strongly separated tooling for safety logic.
- Consider functional safety standards (for example IEC 61511) and cybersecurity together, because a design that is safe but exposed can still be defeated.

### Modern Challenges to the Purdue Model

| Challenge | Effect on the model | Practical response |
| --- | --- | --- |
| Industrial IoT and cloud analytics | Devices at Level 0-1 want direct cloud connectivity | Use an edge gateway or broker in the IDMZ, outbound-only TLS, and data diodes for high consequence |
| Converged plant Ethernet | Layers share infrastructure, so levels are logical rather than physical | Enforce with VLANs plus firewalls and ACLs, not VLANs alone |
| Smart sensors and embedded servers | Level 0 devices may have IP stacks and web services | Treat them as network assets: inventory, disable unused services, zone them |
| Remote operations and third-party monitoring | Strong pressure for inbound access | Brokered access, least privilege, session recording |
| Virtualization and shared infrastructure | Multiple levels may run on one hypervisor cluster | Separate clusters or strict hypervisor segmentation, hardened management plane |
| Zero trust adoption | Perimeter-only thinking is insufficient | Authenticate and authorize management planes and remote access per session; avoid adding latency to real-time control paths |

Critics note that real plants are not strictly layered, and that modern threats exploit trusted flows rather than just crossing boundaries. The model remains useful as a communication and design tool when combined with continuous monitoring and per-asset hardening.

### Monitoring and Operating Segmented Networks

- **Baseline** normal flows per conduit using passive monitoring, then alert on new talkers, new protocols, and new function codes.
- **Alert on boundary violations**, for example any traffic that crosses a conduit without matching a rule, or any direct enterprise-to-OT session.
- **Log and retain** firewall allow and deny events centrally with synchronized time.
- **Review rules** on a schedule and after every project, and remove unused rules.
- **Control changes** to firewall policy through the same change management process used for control logic. A bad rule can stop production.
- **Test failure modes**: simulate firewall failure, link loss, and recovery in a controlled window.
- **Test segmentation effectiveness** with authorized, non-intrusive validation (for example, rule-set audits, configuration review, and permitted connectivity tests from approved test hosts). Avoid active scanning of live controllers unless validated safe.

### Implementation Roadmap

| Phase | Actions |
| --- | --- |
| 1. Discover | Passive asset discovery, communication flow mapping, identify undocumented paths |
| 2. Design | Define zones and conduits, assign SL-T, design the IDMZ |
| 3. Quick wins | Remove direct IT-to-OT paths, consolidate and secure remote access, block internet from control networks |
| 4. Build | Deploy IDMZ, firewalls at Level 3 and Level 2 boundaries, port security |
| 5. Cell segmentation | Introduce cell-level enforcement during planned outages |
| 6. Detect | Deploy passive monitoring and flow baselining |
| 7. Operate | Change control for rules, periodic audits, incident exercises |

### Common Pitfalls

- Treating VLANs as security boundaries without firewall enforcement
- Allowing "any-any" rules to fix a commissioning problem and never removing them
- Placing a firewall inline between a PLC and its I/O without testing latency and multicast behavior
- A single IDMZ firewall with a rule that forwards sessions straight through
- Domain trust or shared credentials between IT and OT
- Always-on vendor tunnels landing directly in control zones
- Ignoring physical segmentation: unlocked panels and exposed switch ports
- Documenting the architecture once and never validating it against observed traffic
- Assuming the safety zone is isolated without verifying cabling and switch configuration

**Conclusion**

The Purdue Model provides a shared language for layering industrial networks, and zone segmentation turns that language into enforceable security boundaries. A sound design places a hardened Industrial DMZ between enterprise IT and the control network, groups assets into zones by function and criticality, restricts conduits with default-deny rules, isolates safety systems, and verifies the result with passive monitoring. Because modern plants include cloud connectivity, remote vendor access, and converged networks, the model should be treated as a starting framework to adapt, not a rigid prescription.

**Related Topics**

- ISA/IEC 62443-3-2 zone and conduit risk assessment methodology
- ISA/IEC 62443-3-3 security levels and system requirements
- Industrial DMZ reference architectures and remote access gateways
- Unidirectional gateways and data diodes
- Industrial firewalls and deep packet inspection of OT protocols
- Securing EtherNet/IP, PROFINET, Modbus/TCP, and OPC UA traffic
- Passive OT network monitoring and anomaly detection
- Zero trust principles for OT management planes
- IIoT edge gateways and secure cloud connectivity
- PLC hardening and controller access controls
- Functional safety and cybersecurity integration for SIS (IEC 61511)
- Firewall rule lifecycle management and change control in OT