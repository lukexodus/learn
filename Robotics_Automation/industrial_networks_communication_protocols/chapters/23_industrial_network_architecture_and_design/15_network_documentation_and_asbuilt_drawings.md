## Network Documentation and As-Built Drawings


### Overview

Network documentation is the controlled set of records that describe what an industrial network is, how it was designed, how it was actually built, and how it has changed since commissioning. **As-built drawings** (also called *record drawings*) show the network as physically and logically installed, including every deviation from the design drawings made during construction. In industrial environments, documentation is an operational safety and availability control. It determines how fast a technician can isolate a failed ring segment, whether a cybersecurity team can scope an incident, and whether a plant can be restarted correctly after a disaster.

**Key Points**

- **Design drawings** show intent. **As-built drawings** show reality. They diverge on almost every project.
- Documentation must be maintained through the full lifecycle: design, procurement, installation, commissioning, operation, modification, and decommissioning.
- Good documentation is layered, covering physical, logical, and functional or security views, and cross-referenced by a consistent naming scheme.
- A single source of truth (a DCIM/IPAM or network source-of-truth tool) with version-controlled configurations scales better than scattered spreadsheets and drawings.
- Documentation without a change-management process decays quickly and becomes a liability, because it creates false confidence.

### Why Documentation Matters in Industrial Networks

| Driver | Consequence of poor documentation |
| --- | --- |
| Mean time to repair (MTTR) | Technicians trace cables by hand and guess at ring topology, extending outages on production lines |
| Safety | Unknown paths for safety protocols (for example, PROFIsafe or CIP Safety) may be broken by well-meant changes |
| Cybersecurity | Unknown assets and undocumented conduits cannot be segmented, monitored, or patched |
| Compliance | Standards and audit frameworks expect an asset inventory and network diagrams |
| Change impact | Engineers cannot predict which devices share a VLAN, uplink, or power source |
| Warranty and handover | Contractors cannot prove they built to specification, which leads to disputes |
| Brownfield expansion | New cells are bolted onto unknown infrastructure, causing IP conflicts and broadcast storms |

Relevant guidance includes the ISA/IEC 62443 series (asset inventory and zone/conduit documentation), NIST SP 800-82 (network architecture diagrams and inventory for OT security), and ANSI/TIA-606 and ISO/IEC 14763-1 (administration and labeling of cabling infrastructure). Clause numbering and revision requirements differ between editions, so verify against the current edition. [Unverified: exact clause references]

### Documentation Taxonomy

Network documentation is best organized by *view*, with each view answering a different question.

#### Physical Layer Documents

- **Site and plant layout plans**: Locations of control rooms, MCCs, field junction boxes, and network cabinets on the facility plan.
- **Cable routing and containment drawings**: Tray, conduit, and duct paths, including separation from power cabling for EMC reasons.
- **Rack elevations and cabinet layouts**: Front and rear views showing U-position, device model, power feed, and thermal considerations.
- **Cable schedule**: One row per cable, with both endpoints, cable type, length, and test result.
- **Patch panel and termination schedules**: Port-to-port mapping for copper and fiber panels.
- **Fiber records**: Strand assignments, splice enclosure drawings, OTDR traces, and insertion-loss test results.
- **Power distribution records**: Which supply (and which UPS or redundant feed A/B) powers each network device.

#### Logical Layer Documents

- **Logical topology diagrams**: Switches, routers, firewalls, and links, with redundancy mechanisms annotated (RSTP, MRP, DLR, PRP, HSR).
- **IP addressing plan**: Subnets, ranges, gateways, reserved ranges, and static assignments.
- **VLAN plan**: VLAN IDs, names, purpose, trunk membership, and associated subnets.
- **Routing and switching documentation**: OSPF areas, static routes, spanning-tree root placement, multicast (IGMP) configuration.
- **Switch port maps**: Per-port description, VLAN, speed/duplex, PoE, and port-security settings.

#### Functional and Security Documents

- **Zone and conduit diagram**: Security zones, the conduits between them, and the assets in each (IEC 62443-3-2 concept).
- **Firewall rule matrix**: Source, destination, protocol, port, justification, owner, and review date.
- **Data flow and protocol diagrams**: Who talks to whom using which industrial protocol (for example, EtherNet/IP implicit I/O on UDP 2222, PROFINET RT at Layer 2, Modbus/TCP on TCP 502, OPC UA on TCP 4840).
- **Remote access architecture**: VPN concentrators, jump hosts, vendor access paths.
- **Time synchronization design**: PTP or NTP hierarchy and grandmaster locations.

#### Configuration and Lifecycle Records

- **Device configuration backups**: Switch, firewall, router, and gateway configurations stored in version control.
- **PLC/drive network parameters**: Device names (PROFINET), IP addresses, node IDs (CANopen/DeviceNet), Modbus unit IDs.
- **Asset inventory**: Manufacturer, model, serial number, firmware version, location, owner, criticality, and support status.
- **Test and acceptance records**: FAT, SAT, cable certification, link-loss, redundancy failover, and latency or jitter results.
- **Change records**: Management-of-change (MOC) tickets linking to drawing revisions.
- **Operations and maintenance (O&M) manuals**: Spare parts lists, replacement procedures, and escalation contacts.

### Design Drawings vs. As-Built Drawings

| Aspect | Design / IFC drawings | As-built (record) drawings |
| --- | --- | --- |
| Purpose | Communicate intent for construction | Record what was actually installed |
| Author | Design engineer or consultant | Contractor, verified by the engineer or owner |
| Typical deviations | None (by definition) | Rerouted trays, substituted components, changed port assignments, added devices |
| Status marker | Issued for Construction (IFC) | As-Built, Record, or Issued as Built |
| Lifecycle | Frozen at issue | Updated through the handover and then continuously |
| Basis | Calculations and specifications | Field walkdown, test results, and redline markups |

**Redlines** are the markups made on printed or electronic drawings during construction that capture deviations. The as-built process incorporates redlines into clean, revised drawings. Redlines should be captured at the moment of change rather than reconstructed later, because reconstruction from memory is the most common source of as-built errors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-labelledby="t1">
<title id="t1">Documentation Lifecycle from Design to As-Built and Operations (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222">Documentation Lifecycle (svg_diagram)</text>
<rect x="20" y="50" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Design Basis</text>
<text x="85" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Requirements, IFC</text>
<rect x="190" y="50" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="255" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Construction</text>
<text x="255" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Install + Redlines</text>
<rect x="360" y="50" width="130" height="60" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="425" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Walkdown</text>
<text x="425" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Verify vs. Field</text>
<rect x="530" y="50" width="130" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">As-Built Issue</text>
<text x="595" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Record Drawings</text>
<line x1="150" y1="80" x2="188" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="320" y1="80" x2="358" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="80" x2="528" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="530" y="170" width="130" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Handover + SAT</text>
<text x="595" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Acceptance Records</text>
<line x1="595" y1="110" x2="595" y2="168" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="330" y="170" width="160" height="60" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="410" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Operations</text>
<text x="410" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Living Documentation</text>
<line x1="528" y1="200" x2="492" y2="200" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="130" y="170" width="150" height="60" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="205" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Change (MOC)</text>
<text x="205" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Modify / Expand</text>
<line x1="328" y1="200" x2="282" y2="200" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<path d="M205,170 C205,140 105,140 85,112" fill="none" stroke="#333" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="390" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Every approved change re-enters the cycle: update design, build, verify, reissue as-built.</text>
<text x="390" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Documentation is complete only when drawings, inventory, and configurations agree.</text>
</svg>

### Producing As-Built Documentation

#### Step-by-Step Process

1. **Baseline the design package.** Collect IFC drawings, the IP and VLAN plan, the cable schedule, and the bill of materials.
2. **Capture redlines during construction.** Require installers to mark deviations on a controlled set the same day, with initials and date.
3. **Label as you install.** Apply cable, port, panel, and device labels per the agreed naming convention before closing up cabinets or trays.
4. **Test and record.** Certify copper and fiber links, then store reports tied to the cable ID.
5. **Walk down the installation.** Verify the physical layout against the redlines and logical layout against live data (LLDP neighbors, MAC address tables, ARP tables).
6. **Reconcile discrepancies.** Resolve differences by correcting either the drawing or the installation, and document the decision.
7. **Issue clean as-built drawings.** Incorporate redlines, increment the revision, and mark the status as "As-Built".
8. **Back up configurations.** Export final device configurations and firmware versions into version control.
9. **Obtain sign-off.** The owner's engineer reviews and accepts the as-built package as part of the handover.
10. **Load into the source of truth.** Import the final data into the asset inventory, IPAM, DCIM, or equivalent system.

```mermaid
flowchart TD
    A[Issued for Construction Drawings] --> B[Installation with Redline Capture]
    B --> C[Labeling and Cable Certification]
    C --> D[Field Walkdown and Live Data Check]
    D --> E{Field matches drawings?}
    E -- No --> F[Reconcile: fix install or update drawing]
    F --> D
    E -- Yes --> G[Issue As-Built Revision]
    G --> H[Owner Review and Sign-Off]
    H --> I[Load into Source of Truth and Config Repo]
    I --> J[Handover to Operations]
```

### Naming and Labeling Conventions

A consistent convention lets any technician decode a label without a lookup table. The scheme must be documented, short enough to print legibly, and free of characters that cause problems in tools.

#### Example Device Naming Scheme

`<SITE>-<AREA>-<ROLE><NN>` for example `PLT1-PKG-SW01`

| Field | Meaning | Example values |
| --- | --- | --- |
| SITE | Plant or site code | PLT1, PLT2 |
| AREA | Process area or cell | PKG, MIX, UTL |
| ROLE | Device role | SW (switch), FW (firewall), RT (router), AP (wireless AP), GW (gateway) |
| NN | Two-digit sequence | 01, 02 |

#### Example Cable Identification

`<FROM>:<PORT>><TO>:<PORT>` or a unique cable number such as `C-PKG-0147`, referenced in the cable schedule.

Following ANSI/TIA-606 principles, label both ends of every cable, label each patch panel port, label each rack, and use a persistent identifier that survives a device replacement. The cable or port identifier is the stable key, and the device attached to it may change.

**Example**

Validate names with a regular expression in a documentation lint step:

```python
import re

DEVICE_RE = re.compile(r"^[A-Z0-9]{3,5}-[A-Z]{3}-(SW|FW|RT|AP|GW)\d{2}$")

names = ["PLT1-PKG-SW01", "plt1-pkg-sw01", "PLT1-PKG-SW1"]
for n in names:
    print(n, "OK" if DEVICE_RE.match(n) else "INVALID")
```

**Output**

```text
PLT1-PKG-SW01 OK
plt1-pkg-sw01 INVALID
PLT1-PKG-SW1 INVALID
```

### Core Document Templates

#### IP Address Plan

| Subnet | VLAN | Name | Gateway | Static range | DHCP range | Zone | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 10.10.10.0/24 | 10 | PKG-Control | 10.10.10.1 | .2 to .199 | None | Cell Zone A | PLC and I/O, no DHCP |
| 10.10.20.0/24 | 20 | PKG-HMI | 10.10.20.1 | .2 to .49 | .100 to .199 | Cell Zone A | HMI and engineering stations |
| 10.10.30.0/24 | 30 | PKG-Mgmt | 10.10.30.1 | .2 to .99 | None | Management | Switch and firewall management |
| 10.10.90.0/24 | 90 | DMZ-Hist | 10.10.90.1 | .2 to .49 | None | Industrial DMZ | Historian and patch relay |

Document reserved addresses explicitly, including addresses held for future expansion. Record the rationale for a subnet sizing choice. With $n$ host bits, a subnet provides $2^{n} - 2$ usable addresses, so a /24 offers $2^{8} - 2 = 254$ usable hosts.

#### Cable Schedule (CSV)

```csv
cable_id,from_device,from_port,to_device,to_port,media,length_m,route,test_result,test_date,status
C-PKG-0147,PLT1-PKG-SW01,Gi1/0/1,PLT1-PKG-SW02,Gi1/0/24,Cat6A S/FTP,42,TRAY-PKG-A,PASS,2026-03-14,In Service
C-PKG-0148,PLT1-PKG-SW02,Gi1/0/1,PLT1-PKG-PLC01,X1P1,Cat5e Industrial,18,CONDUIT-PKG-C2,PASS,2026-03-14,In Service
F-PKG-0003,PLT1-PKG-SW01,SFP1,PLT1-CTL-SW01,SFP2,OM3 LC-LC,210,DUCT-BACKBONE,PASS,2026-03-15,In Service
```

#### Switch Port Map

| Port | Description | Mode | VLAN(s) | Speed | PoE | Security |
| --- | --- | --- | --- | --- | --- | --- |
| Gi1/0/1 | Uplink to PLT1-PKG-SW02 | Trunk | 10,20,30 | 1G | Off | None |
| Gi1/0/5 | PLT1-PKG-PLC01 X1P1 | Access | 10 | 100M | Off | MAC lock, shutdown on violation |
| Gi1/0/9 | Camera CAM-PKG-03 | Access | 40 | 100M | On | Port-security 1 MAC |

#### Drawing Title Block and Revision History

Each drawing carries a title block and a revision table so any reader can tell its status.

| Field | Content |
| --- | --- |
| Drawing number | PLT1-NET-LTD-001 |
| Title | Packaging Area Logical Topology |
| Status | AS-BUILT |
| Revision | C |
| Date | 2026-03-20 |
| Drawn / Checked / Approved | Initials of each |
| Related documents | Cable schedule CS-PKG, IP plan IPP-PLT1 |

| Rev | Date | Description | By | Approved |
| --- | --- | --- | --- | --- |
| A | 2025-11-04 | Issued for review | AB | CD |
| B | 2026-01-12 | Issued for construction | AB | CD |
| C | 2026-03-20 | As-built, SW03 relocated, ring port changed | EF | CD |

### Topology Diagram Practices

Industrial topology diagrams follow principles that differ somewhat from enterprise ones.

- **Show redundancy explicitly.** Mark the ring manager, blocked or standby ports, and which links are primary or backup. Annotate the redundancy protocol (RSTP, MRP, DLR, PRP, HSR) and any convergence-time target.
- **Show the Purdue model or zone boundaries.** Group devices by functional level or security zone, and draw conduits, firewalls, and data diodes where traffic crosses them.
- **Include link attributes.** Annotate media type, speed, and cable or fiber ID on each link.
- **Show non-IP and fieldbus segments.** Include PROFIBUS, Modbus RTU, and DeviceNet segments where gateways convert to Ethernet, since they are part of the plant's communication path.
- **Layer the diagram.** Use separate sheets or layers for physical, Layer 2, Layer 3, and security views rather than one overloaded page.
- **Date and version every page.** An undated diagram has unknown reliability.
- **Use a legend.** Define every symbol, line style, and color. Do not rely on color alone, because drawings are often printed in monochrome.

**Example**

A plain-text logical view of a redundant ring in a packaging cell, using the distinct styles a drawing legend would define:

```text
                    [PLT1-CTL-FW01]  (Zone boundary: Cell/Area Zone <-> Industrial DMZ)
|
                    [PLT1-CTL-SW01]  Core, L3, VLAN 10/20/30/90
                       /         \
        (F-PKG-0003)  /           \  (F-PKG-0004)
                     /             \
          [PLT1-PKG-SW01]---------[PLT1-PKG-SW03]
                     \             /
        (C-PKG-0147)  \           /  (C-PKG-0150)
                       [PLT1-PKG-SW02]  <- MRP ring manager
|
                     [PLT1-PKG-PLC01]
 Ring: MRP, Standby port: SW02 Gi1/0/2 (logically blocked in normal state)
```

### Configuration Management and Version Control

Drawings only describe structure. Device configurations describe behavior, and a mismatch between them is a frequent cause of outages.

- **Store configurations in a version-controlled repository** (for example, Git), with commit messages that reference the change ticket.
- **Automate backups** on a schedule and after every approved change. Use vendor tools or network automation frameworks, and encrypt stored configurations because they contain credentials and keys.
- **Back up PLC and drive network parameters** alongside network equipment, because a replaced module with the wrong device name or IP can silently disrupt a control loop.
- **Record firmware versions** in the inventory and link to vendor advisories to support vulnerability management.
- **Detect drift.** Compare running configurations against the approved baseline and alert on unplanned differences.
- **Store secrets separately.** Passwords, SNMPv3 keys, and certificates belong in a secrets manager, with the documentation recording only where they are kept.

**Example**

A drift check that compares documented links against links discovered through LLDP:

```python
import csv
import json

def load_documented(path):
    links = set()
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            a = (row["from_device"], row["from_port"])
            b = (row["to_device"], row["to_port"])
            links.add(frozenset((a, b)))
    return links

def load_discovered(path):
    # JSON list of LLDP neighbor records collected from switches
    links = set()
    with open(path) as f:
        for n in json.load(f):
            a = (n["local_device"], n["local_port"])
            b = (n["remote_device"], n["remote_port"])
            links.add(frozenset((a, b)))
    return links

documented = load_documented("cable_schedule.csv")
discovered = load_discovered("lldp_neighbors.json")

for link in sorted(documented - discovered, key=str):
    print("DOCUMENTED, NOT SEEN:", sorted(link))
for link in sorted(discovered - documented, key=str):
    print("SEEN, NOT DOCUMENTED:", sorted(link))
```

**Output**

```text
DOCUMENTED, NOT SEEN: [('PLT1-PKG-SW01', 'Gi1/0/1'), ('PLT1-PKG-SW02', 'Gi1/0/24')]
SEEN, NOT DOCUMENTED: [('PLT1-PKG-SW01', 'Gi1/0/3'), ('PLT1-PKG-SW04', 'Gi1/0/1')]
```

Notes on this approach: only devices that run LLDP appear in the discovered set, so unmanaged switches, simple field devices, and some PLCs will not be represented. Hostnames reported through LLDP must match the documented naming scheme, and behavior varies by vendor and LLDP configuration. Treat the result as a prompt for investigation, not as proof that a link is absent.

### Asset Discovery and Inventory Maintenance

Manual inventories drift. Combine several sources and reconcile them.

| Method | Description | Industrial caution |
| --- | --- | --- |
| Walkdown | Physical inspection of cabinets and field devices | Most reliable for physical truth, labor intensive |
| Passive network monitoring | SPAN or TAP traffic analyzed by an OT monitoring platform to fingerprint devices and protocols | Safe for live control networks, sees only devices that communicate |
| Switch table harvesting | MAC address tables, ARP tables, LLDP and CDP neighbors from managed switches | Read-only, depends on management access |
| Protocol-native queries | Controller or vendor tools that read module and firmware data | Use read-only functions with approval |
| Active scanning | Port or service scans (for example, with nmap) | Can disrupt fragile legacy PLCs and serial gateways. Use only in agreed maintenance windows with throttled, tested profiles |
| Configuration and project files | Engineering project files and backups | May not match what is deployed |

A simple measure of inventory quality is documentation coverage:

$$C = \frac{N_{documented\ and\ verified}}{N_{discovered}} \times 100\%$$

where $N_{documented\ and\ verified}$ is the number of discovered assets that appear in the inventory with validated attributes, and $N_{discovered}$ is the total number of assets found by all discovery sources. A target of 100% is the goal, but the useful practice is tracking the trend and investigating each unexplained asset. [Inference: sites commonly set an internal target such as 95% or higher, but no universal threshold is mandated.]

**Example**

Minimum asset inventory record in YAML, suitable for loading into a source-of-truth tool:

```yaml
- asset_id: PLT1-PKG-SW01
  type: managed_switch
  vendor: ExampleVendor
  model: IE-4000-8T4G
  serial: FOC1234ABCD
  firmware: 15.2(7)E8
  location: PLT1/PKG/Cabinet-PC03/U12
  mgmt_ip: 10.10.30.11
  vlan_mgmt: 30
  zone: Cell-Zone-A
  criticality: high
  power_feed: UPS-A
  owner: OT-Network-Team
  support_status: supported
  config_repo_path: configs/PLT1-PKG-SW01.cfg
  last_verified: 2026-03-20
```

### Documenting Industrial Protocol Specifics

Industrial protocols impose addressing and behavior details that general IT documentation omits.

| Protocol | Details to record |
| --- | --- |
| PROFINET | Device name (station name), IP address, device role (IO-Controller, IO-Device, supervisor), update times, GSDML version, topology and neighborhood information |
| EtherNet/IP and CIP | IP address, EDS version, connection types, RPI (requested packet interval), multicast address ranges, CIP Safety network numbers |
| Modbus/TCP and RTU | Unit IDs, register maps, serial settings (baud, parity, stop bits), gateway mappings |
| OPC UA | Endpoint URLs, security policy and mode, certificate thumbprints and expiry dates, namespace descriptions |
| PROFIBUS and DeviceNet | Node addresses, baud rates, termination locations, repeater and gateway positions |
| PTP (IEEE 1588) | Grandmaster and boundary clock locations, profile used, domain number |
| Redundancy (MRP, DLR, PRP, HSR) | Ring manager or supervisor, ring ports, recovery time target, ring membership list |

Multicast deserves special attention. Documenting IGMP snooping, querier location, and multicast groups used by I/O connections prevents flooding that can saturate lower-speed links.

### Fiber Optic Documentation

Fiber backbones between buildings and control rooms require records that survive for the life of the cable plant.

- Strand assignment tables (which fiber carries which link, and which are spare).
- Splice enclosure drawings and splice loss records.
- Connector type and polish (for example, LC/UPC).
- OTDR traces stored in a vendor-neutral or native format, with the instrument settings used.
- Insertion-loss test results compared to the link loss budget.

The expected link loss budget is the sum of fiber attenuation, connector losses, and splice losses:

$$L_{total} = \alpha_f \cdot d + N_c \cdot \alpha_c + N_s \cdot \alpha_s$$

where $\alpha_f$ is fiber attenuation in dB/km, $d$ is length in km, $N_c$ and $\alpha_c$ are the number and per-connector loss of connector pairs, and $N_s$ and $\alpha_s$ are the number and per-splice loss of splices.

**Example**

A 2.1 km multimode link using $\alpha_f = 3.0$ dB/km at 850 nm, two connector pairs at $\alpha_c = 0.5$ dB, and one splice at $\alpha_s = 0.1$ dB:

$$L_{total} = 3.0 \times 2.1 + 2 \times 0.5 + 1 \times 0.1 = 7.4\ \text{dB}$$

The as-built record stores both this calculated budget and the measured value. Attenuation and connector figures come from the chosen cable and component datasheets and the applicable cabling standard, so use the values for your actual products.

### Copper and Industrial Ethernet Cabling Records

- Record category or class, shielding type, conductor construction (solid or stranded), jacket rating, and connector style (RJ45, M12 D-coded or X-coded, IP67 variants).
- Store certification test reports (wire map, length, insertion loss, NEXT, return loss, and propagation delay) per cable ID.
- Document grounding and shield termination practices, because shield bonding approaches directly affect noise immunity.
- Record separation distances from power cables and the containment type used.
- For links using 100 m channel limits, record the measured channel length rather than only the design length.

### Security-Oriented Documentation

Security zones and conduits must be documented with enough detail to support firewall rule reviews and incident response.

**Zone and Conduit Record**

| Item | Example |
| --- | --- |
| Zone ID | Z-CELL-A |
| Description | Packaging cell control network |
| Assets | PLT1-PKG-PLC01, PLT1-PKG-HMI01, PLT1-PKG-SW01 to SW03 |
| Target security level | Per the site risk assessment (for example, SL-T 2) |
| Conduits | C-A-DMZ (to Industrial DMZ), C-A-MGMT (management access) |
| Permitted protocols | EtherNet/IP, OPC UA, SNMPv3, syslog |
| Boundary devices | PLT1-CTL-FW01 |
| Owner and review date | OT Network Team, annual |

**Firewall Rule Matrix**

| Rule ID | Source | Destination | Protocol/Port | Action | Justification | Owner | Review |
| --- | --- | --- | --- | --- | --- | --- | --- |
| FW-101 | 10.10.20.0/24 | 10.10.90.10 | TCP 4840 | Allow | HMI to historian via OPC UA | Ops | 2026-09 |
| FW-102 | 10.10.30.5 | 10.10.30.0/24 | TCP 22, UDP 161 | Allow | Management station to switches | OT Net | 2026-09 |
| FW-999 | Any | Any | Any | Deny + log | Default deny | OT Net | 2026-09 |

Handle sensitive documents carefully. Complete network diagrams, credential locations, and vulnerability data are valuable to an attacker, so apply access control, classification markings, and secure storage, and distribute only the views each role needs.

### Tools and Formats

| Category | Examples | Typical use |
| --- | --- | --- |
| CAD and drawing | AutoCAD, MicroStation, Visio, draw.io (diagrams.net) | Topology, layout, and rack drawings |
| Electrical design | EPLAN, AutoCAD Electrical | Cabinet wiring and network cabling integrated with the control design |
| Source of truth | NetBox, other DCIM and IPAM platforms | Devices, racks, cables, IP and VLAN records |
| Config management | Git, network automation tools | Versioned configurations and drift detection |
| OT asset visibility | Passive OT monitoring platforms | Continuous discovery and inventory enrichment |
| Document control | EDMS or PLM systems, SharePoint-type repositories | Revision control and approval workflows |
| Test tools | Cable certifiers, OTDR, protocol analyzers | Evidence for as-built acceptance |

Prefer open or exportable formats where possible. Store a PDF snapshot with each issued revision for archival, and keep the editable source, since a proprietary-format drawing may become unreadable as software changes. Diagram-as-code approaches (for example, Mermaid or similar text-based formats kept in Git) make diffs and reviews practical, although they produce less polished output than CAD tools.

### Document Control and Governance

- **Single owner per document.** Every drawing and record has a named custodian.
- **Controlled issue.** Only approved revisions are distributed, and superseded copies are marked or withdrawn.
- **Revision discipline.** Use a defined scheme such as letters for issued revisions and numbers for drafts.
- **Change linkage.** Every revision references the change ticket that caused it.
- **Review cadence.** Schedule periodic verification (for example, annual walkdowns for critical areas). [Unverified: the appropriate interval depends on the site's change rate and risk assessment.]
- **Retention.** Retain as-built records for the life of the asset plus the period required by contract, regulation, or internal policy.
- **Access and classification.** Define who may view, edit, and approve, consistent with the site security policy.
- **Offline availability.** Keep protected copies of critical drawings accessible during a network outage, since the documentation system may itself depend on the network it describes.

### Acceptance Criteria for an As-Built Package

An as-built package is acceptable when the owner can answer yes to each of these:

- Does every installed cable, fiber, and network device appear in the drawings and schedules?
- Do drawings carry an "As-Built" status, current revision, and approval?
- Do labels in the field match identifiers in the documents?
- Are cable and fiber test reports present, passing, and traceable by ID?
- Do IP, VLAN, and device-name records match the live configuration?
- Are final device configurations and firmware versions archived?
- Are redundancy and failover tests documented, including measured recovery times?
- Is the zone and conduit information, including firewall rules, complete and approved?
- Has the asset inventory been loaded into the maintained source of truth?
- Have redlines been fully incorporated, with none left outstanding?

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Documenting from design instead of the field | Drawings show a network that does not exist | Mandatory walkdown and redline capture |
| Spreadsheet sprawl | Conflicting copies, no single truth | Source-of-truth tool with controlled exports |
| No change linkage | Documents silently become stale | Make drawing update a closing step of every MOC |
| Inconsistent naming | Misidentified ports and devices | Documented convention plus automated linting |
| Missing logical detail on redundancy | Ring faults take longer to diagnose and can be introduced by accident | Mark ring managers, blocked ports, and failover behavior |
| Ignoring serial and fieldbus segments | Gaps in the real communication path | Include gateways and non-Ethernet segments |
| Overexposed documentation | Provides an attack roadmap | Classification, access control, role-based views |
| Documentation hosted only on the plant network | Unavailable during an outage | Protected offline copies |
| Active scanning to build inventory | Can disrupt fragile devices | Prefer passive discovery and controlled windows |

### Practical Worked Scenario

A packaging line is extended with a third switch. The project team follows this sequence:

1. The design engineer updates the IP plan, VLAN plan, and logical topology, and issues them as IFC revision B.
2. The installer adds `PLT1-PKG-SW03` but, because of a cable tray obstruction, routes the uplink along a different tray and lands the ring on port Gi1/0/3 instead of the planned Gi1/0/2. The installer marks both changes on the redlines the same day.
3. Cables are labeled, certified, and test reports stored under their cable IDs.
4. During the walkdown, LLDP data shows the neighbor on Gi1/0/3, and the drift script flags the difference from the cable schedule.
5. The engineer corrects the cable schedule, switch port map, and topology drawing, then confirms the ring configuration still designates the intended ring ports.
6. A ring-break test is run and the measured recovery time is recorded against the target.
7. Revision C is issued as As-Built, configurations are committed to the repository, and NetBox is updated.
8. The owner approves the package, and the change ticket is closed only after the drawings, inventory, and configuration repository agree.

**Conclusion**

Network documentation and as-built drawings convert a built network into a maintainable asset. The essential practices are capturing deviations as they occur, verifying documents against both the physical installation and live network data, keeping a consistent naming and identification scheme, and tying every change to a documentation update. Combining layered drawings, a maintained source of truth, version-controlled configurations, and a disciplined change process keeps the records trustworthy for troubleshooting, security, compliance, and future expansion.

**Related Topics**

- Zones, Conduits, and the Purdue Reference Model
- Network Asset Inventory and Passive OT Discovery
- Industrial Network Change Management and MOC
- Network Redundancy Protocols (MRP, DLR, PRP, HSR, RSTP)
- Structured Cabling and Industrial Ethernet Installation Standards
- Factory and Site Acceptance Testing for Industrial Networks
- Network Source-of-Truth Tools and Configuration Management
- Disaster Recovery and Backup of OT Network Configurations
- Industrial Firewall Rule Management and Review