## Converged IT/OT Networks


### Overview

Converged IT/OT networking joins two historically separate domains:

- **Information Technology (IT):** enterprise systems such as ERP, email, analytics, cloud services, and identity management.
- **Operational Technology (OT):** the systems that monitor and control physical processes, such as PLCs, DCS controllers, SCADA, HMIs, drives, safety systems, and instruments.

Historically these ran on isolated networks, with OT often relying on proprietary fieldbuses and "air-gapped" assumptions. Convergence replaces that isolation with a shared Ethernet/IP infrastructure and standardized protocols. Business systems can then consume plant data in near real time, and plants gain remote support, analytics, and flexible reconfiguration.

Convergence does not mean one flat network. A well-designed converged architecture runs a common technology base (Ethernet, IP, standard switching and routing, shared tooling) while keeping explicit security zones, controlled conduits, and different service levels for IT and OT traffic.

**Key Points**

- Convergence is a technology and operating-model change. It unifies protocols and tooling, not the trust boundaries.
- OT priorities (availability, safety, determinism) differ from IT priorities (confidentiality, integrity, availability), so design rules cannot be copied across unchanged.
- The standard reference models are the Purdue Model / ISA-95 levels and the IEC 62443 zones-and-conduits model.
- An Industrial DMZ (IDMZ) brokers all IT/OT data exchange so that no session crosses directly from IT to OT.
- Time-Sensitive Networking (TSN), OPC UA, MQTT/Sparkplug, private wireless (5G), and single-pair Ethernet extend convergence toward the field level.
- Governance (shared ownership, change control, maintenance windows) matters as much as architecture.

### Drivers and Risks

| Driver | Benefit | Associated Risk |
| --- | --- | --- |
| Data-driven operations (OEE, predictive maintenance) | Real-time plant data in analytics platforms | Larger attack surface, data exposure |
| Remote operation and vendor support | Faster response, lower travel cost | Remote access becomes an intrusion path |
| Standard Ethernet/IP infrastructure | Lower cost, shared skills, off-the-shelf tooling | IT-style outages or scans disrupt fragile OT devices |
| Digital transformation (digital twins, AI) | Better planning and quality | Integrity of data feeding decisions |
| Regulatory and customer pressure | Auditable cybersecurity posture | Compliance effort across both domains |

The central tension is that the same flexibility that makes convergence valuable also removes the physical separation that once protected control systems.

### IT and OT Characteristics Compared

| Attribute | Typical IT | Typical OT |
| --- | --- | --- |
| Primary security goal order | Confidentiality, Integrity, Availability (CIA) | Availability, Integrity, Confidentiality (AIC), plus safety |
| Asset lifecycle | 3–5 years | 15–25 years, sometimes longer |
| Patching | Frequent, automated, reboot tolerated | Rare, scheduled with plant outages, vendor-validated |
| Latency and jitter | Best effort, tolerant | Bounded, from milliseconds to microseconds for motion control |
| Traffic profile | Large, bursty, client-server | Small frames, periodic, deterministic, often multicast or Layer 2 |
| Protocols | HTTP(S), SMB, SQL, SSH | PROFINET, EtherNet/IP (CIP), Modbus TCP, OPC UA, DNP3, IEC 60870-5-104, BACnet |
| Endpoint security | Agents, EDR, frequent scans | Often no agent possible, passive monitoring preferred |
| Failure consequence | Data loss, downtime | Equipment damage, safety incident, environmental release |
| Ownership | IT department | Operations, engineering, maintenance |

Active vulnerability scanners and aggressive discovery tools can crash legacy PLCs or industrial devices, which is why OT monitoring favors passive techniques.

### Reference Architectures

#### Purdue Model and ISA-95 Levels

The Purdue Enterprise Reference Architecture, adopted in the ISA-95 functional hierarchy, organizes industrial systems into levels:

| Level | Name | Typical Systems |
| --- | --- | --- |
| 5 | Enterprise network | Corporate IT, cloud services, enterprise identity |
| 4 | Site business planning | ERP, scheduling, business intelligence |
| 3.5 | Industrial DMZ | Brokers, historian replicas, jump hosts, patch staging |
| 3 | Site operations | Plant historian, MES, engineering workstations |
| 2 | Area supervisory control | SCADA servers, HMIs, batch servers |
| 1 | Basic control | PLCs, DCS controllers, RTUs, safety controllers |
| 0 | Process | Sensors, actuators, drives, instruments |

The Purdue Model is a logical segmentation guide, not a mandate for one physical layout. Modern designs with cloud services, IIoT sensors, and edge computing often bend the strict layering, but the principle of controlled, hierarchical trust still applies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 440" width="940" height="440" font-family="Arial, sans-serif" font-size="13">
<title>Converged IT/OT Purdue Zone Architecture (svg_diagram)</title>
<rect width="940" height="440" fill="#ffffff" />
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Converged IT/OT Purdue Zone Architecture (svg_diagram)</text>
<rect x="20" y="48" width="640" height="48" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="34" y="68" font-weight="bold" fill="#0d2a4d">Level 5 – Enterprise network</text>
<text x="34" y="86" font-size="12" fill="#263238">Corporate IT, cloud services, enterprise identity</text>
<rect x="20" y="100" width="640" height="48" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="34" y="120" font-weight="bold" fill="#0d2a4d">Level 4 – Site business planning</text>
<text x="34" y="138" font-size="12" fill="#263238">ERP, scheduling, business intelligence</text>
<rect x="20" y="152" width="640" height="48" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<text x="34" y="172" font-weight="bold" fill="#5d4300">Level 3.5 – Industrial DMZ</text>
<text x="34" y="190" font-size="12" fill="#263238">Brokers, historian replica, jump host with MFA, patch staging</text>
<rect x="20" y="204" width="640" height="48" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="34" y="224" font-weight="bold" fill="#1b5e20">Level 3 – Site operations</text>
<text x="34" y="242" font-size="12" fill="#263238">Plant historian, MES, engineering workstations</text>
<rect x="20" y="256" width="640" height="48" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="34" y="276" font-weight="bold" fill="#1b5e20">Level 2 – Area supervisory control</text>
<text x="34" y="294" font-size="12" fill="#263238">SCADA servers, HMIs, batch servers</text>
<rect x="20" y="308" width="640" height="48" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="34" y="328" font-weight="bold" fill="#1b5e20">Level 1 – Basic control</text>
<text x="34" y="346" font-size="12" fill="#263238">PLCs, DCS controllers, RTUs, safety controllers</text>
<rect x="20" y="360" width="640" height="48" fill="#efebe9" stroke="#5d4037" stroke-width="2" />
<text x="34" y="380" font-weight="bold" fill="#3e2723">Level 0 – Process</text>
<text x="34" y="398" font-size="12" fill="#263238">Sensors, actuators, drives, instruments</text>
<line x1="20" y1="152" x2="660" y2="152" stroke="#b71c1c" stroke-width="4" />
<line x1="20" y1="200" x2="660" y2="200" stroke="#b71c1c" stroke-width="4" />
<text x="650" y="146" text-anchor="end" font-size="11" font-weight="bold" fill="#b71c1c">firewall conduit (IT side)</text>
<text x="650" y="216" text-anchor="end" font-size="11" font-weight="bold" fill="#b71c1c">firewall conduit (OT side)</text>
<rect x="680" y="48" width="245" height="100" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="692" y="70" font-weight="bold" fill="#0d2a4d">IT domain</text>
<text x="692" y="90" font-size="12" fill="#263238">Confidentiality first</text>
<text x="692" y="108" font-size="12" fill="#263238">Frequent patching, 3–5 yr cycle</text>
<text x="692" y="126" font-size="12" fill="#263238">Agents and active scanning ok</text>
<rect x="680" y="152" width="245" height="48" rx="6" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<text x="692" y="172" font-weight="bold" fill="#5d4300">Brokered exchange only</text>
<text x="692" y="190" font-size="12" fill="#263238">No direct IT-to-OT sessions</text>
<rect x="680" y="204" width="245" height="204" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="692" y="228" font-weight="bold" fill="#1b5e20">OT domain</text>
<text x="692" y="250" font-size="12" fill="#263238">Availability, safety, determinism</text>
<text x="692" y="270" font-size="12" fill="#263238">15–25 yr lifecycle, rare patching</text>
<text x="692" y="290" font-size="12" fill="#263238">Passive monitoring preferred</text>
<text x="692" y="310" font-size="12" fill="#263238">Zones and conduits per IEC 62443</text>
<text x="692" y="330" font-size="12" fill="#263238">Segment by function and risk</text>
<text x="470" y="430" text-anchor="middle" font-size="12" fill="#37474f">All IT/OT data exchange terminates in the DMZ and is brokered, not routed through.</text>
</svg>

#### IEC 62443 Zones and Conduits

IEC 62443 is the main international family of industrial automation and control system (IACS) security standards. Its structure is:

| Part | Focus |
| --- | --- |
| 62443-1-x | General concepts, terminology, models |
| 62443-2-x | Security program requirements for asset owners (2-1) and service providers (2-4) |
| 62443-3-2 | Security risk assessment and system design, including zone and conduit partitioning |
| 62443-3-3 | System security requirements and security levels |
| 62443-4-1 | Secure product development lifecycle |
| 62443-4-2 | Technical security requirements for components |

Core concepts:

- **Zone:** a grouping of assets that share common security requirements.
- **Conduit:** the communication path between zones, with defined controls (firewall rules, protocol inspection, encryption).
- **Security Level (SL 1–4):** target (SL-T), capability (SL-C), and achieved (SL-A) levels for a zone or component. SL describes resistance to increasingly capable attackers.
- **Foundational Requirements (FR 1–7):** identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability.

Zones should be defined by function, criticality, and communication needs, for example a safety instrumented system zone, a batch control zone per process unit, or a utility zone.

### Enabling Technologies

#### Ethernet and Time-Sensitive Networking

Standard Ethernet is best-effort. TSN adds mechanisms for bounded latency and high reliability on standard Ethernet hardware:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS (gPTP) | Time synchronization |
| IEEE 802.1Qbv | Time-aware shaper (scheduled transmission windows) |
| IEEE 802.1Qbu / 802.3br | Frame preemption |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1CB | Frame replication and elimination for reliability (FRER) |
| IEEE 802.1Qcc | Stream reservation and network configuration |

The IEC/IEEE 60802 TSN profile for industrial automation targets an interoperable TSN subset. Its publication status should be checked against current releases [Unverified]. Deployment depth varies by vendor, so confirm that switches and end devices support the same TSN feature set.

#### Industrial Application Protocols and Data Models

| Protocol | Role in convergence |
| --- | --- |
| OPC UA (Client/Server and PubSub) | Vendor-neutral information model, secure by design, spans field to cloud |
| OPC UA FX (Field eXchange) | Controller-to-controller and controller-to-device exchange on the OPC UA model |
| MQTT with Sparkplug B | Lightweight publish/subscribe, widely used for a Unified Namespace |
| PROFINET, EtherNet/IP, Modbus TCP | Established real-time I/O and device protocols |
| HART-IP, FDI | Device configuration and asset management |

MQTT Sparkplug (version 3.0, published as ISO/IEC 20237:2023 to the best of my knowledge) defines topic structure, payload encoding, and state management over MQTT. Its topic format is:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

Message types include NBIRTH, NDEATH, DBIRTH, DDEATH, NDATA, DDATA, NCMD, DCMD, and STATE.

A **Unified Namespace (UNS)** is an architectural pattern. A central broker holds the current state of the enterprise organized by an ISA-95-style hierarchy such as `enterprise/site/area/line/cell`. Producers publish, consumers subscribe, and point-to-point integrations are reduced. A broker in the DMZ with outbound-initiated OT connections fits the converged model well, but the broker becomes critical infrastructure and needs redundancy, access control, and monitoring.

#### Field-Level Convergence

At the instrument level, Ethernet-APL (Advanced Physical Layer) is a single-pair 10BASE-T1L Ethernet profile with long-reach power and optional intrinsic safety for process instruments. It lets IP reach devices that previously used analog 4–20 mA and HART. Single-pair Ethernet more broadly (Ethernet-SPE) extends the same idea to factory and building automation. Both bring field devices into the IP address plan, so they become IT/OT convergence endpoints that need segmentation and monitoring like any other node.

#### Wireless and Edge

- **Private 5G and Wi-Fi:** mobile assets, AGVs, and flexible cells without cabling. These need their own zone, strong authentication, and QoS planning.
- **Edge compute and virtualization:** virtual PLCs, containerized applications, and edge gateways move IT-style infrastructure onto the plant floor. Hypervisor and orchestrator security, resource isolation, and real-time performance must be validated.
- **Software-defined networking (SDN):** centralized policy and automated segmentation. Control-plane failure behavior must be understood for availability-critical plants.

### Network Design

#### Segmentation

| Technique | Description | Typical use |
| --- | --- | --- |
| VLANs | Layer 2 broadcast domain separation | Per function or cell, with ACLs at the Layer 3 boundary |
| VRFs | Separate routing tables | Isolating OT, DMZ, and IT routing |
| Firewalls (stateful/NGFW) | Policy enforcement between zones | Conduits between Purdue levels |
| Industrial DPI firewalls | Protocol-aware inspection (Modbus, CIP, S7, OPC UA function codes) | Restricting writes or specific services |
| Microsegmentation | Policy per device or small group | Critical cells, safety zones |
| Unidirectional gateways | Hardware-enforced one-way transfer | Highest-consequence zones |

Segment by function and risk, not simply by building or VLAN convenience.

#### Topology and Resiliency

| Mechanism | Typical recovery | Notes |
| --- | --- | --- |
| RSTP | About one second or more, topology-dependent | General purpose, often too slow for cyclic I/O |
| MRP (IEC 62439-2) | 500, 200, 30, or 10 ms profiles | Ring topologies, common with PROFINET |
| DLR (EtherNet/IP) | Single-digit to tens of ms, device-dependent | Device-level rings |
| PRP / HSR (IEC 62439-3) | Zero recovery time | Duplicated networks or rings, higher cost |
| LACP / MLAG | Sub-second, vendor-specific | Uplink redundancy |

Recovery must be shorter than the application's tolerance. For cyclic I/O the hold time is approximately:

$$t_{\text{hold}} = t_{\text{cycle}} \times N_{\text{watchdog}}$$

If the network takes longer than $t_{\text{hold}}$ to reconverge, connections drop and the process may trip.

#### Bandwidth and Latency Budgeting

Utilization of a link with capacity $C$ carrying flows with wire size $B_i$ bytes at rate $f_i$ per second is:

$$U = \frac{\sum_i 8 B_i f_i}{C}$$

End-to-end latency is the sum of serialization, propagation, processing, and queuing delay across every hop:

$$t_{e2e} = \sum_{h} \left( t_{\text{ser},h} + t_{\text{prop},h} + t_{\text{proc},h} + t_{\text{queue},h} \right)$$

**Example: bandwidth, availability, and ring recovery calculation**

```python
def wire_bits(payload, vlan=True):
    frame = 14 + (4 if vlan else 0) + payload + 4   # header, VLAN tag, payload, FCS
    frame = max(frame, 64)                           # minimum Ethernet frame
    return 8 * (frame + 20)                          # + preamble/SFD (8) + IFG (12)

cells = [  # name, devices, payload bytes, cycle ms
    ("Line A I/O", 120, 80, 4.0),
    ("Line B I/O", 200, 100, 8.0),
    ("Drives",      40, 60, 2.0),
]
LINK = 1e9
total = 0.0
for name, n, payload, cycle in cells:
    bps = n * 2 * wire_bits(payload) * (1000.0 / cycle)  # 2 frames/device/cycle
    total += bps
    print(f"{name:11s} {n:4d} devices, {payload:3d} B, {cycle:4.1f} ms -> {bps/1e6:7.2f} Mbit/s")
print(f"Total cyclic load: {total/1e6:.2f} Mbit/s = {100*total/LINK:.1f} % of 1 Gbit/s uplink")

def avail(mtbf, mttr): return mtbf / (mtbf + mttr)
def series(*a):
    p = 1.0
    for x in a: p *= x
    return p
def parallel(*a):
    q = 1.0
    for x in a: q *= (1 - x)
    return 1 - q

sw, fw = avail(300_000, 4), avail(150_000, 8)
single = series(sw, sw, sw, fw)
redundant = series(sw, parallel(sw, sw), parallel(sw, sw), parallel(fw, fw))
print(f"Single path    A={single:.7f}  ~{(1-single)*525600:.2f} min/yr")
print(f"Redundant path A={redundant:.9f}  ~{(1-redundant)*525600:.4f} min/yr")

hold = 4.0 * 3
for name, ms in (("RSTP (typical ~1 s)", 1000), ("MRP 200 ms profile", 200),
                 ("MRP 10 ms profile", 10), ("PRP/HSR", 0)):
    print(f"{name:22s} {ms:5d} ms -> {'survives' if ms < hold else 'connection loss'}")
```

**Output**

```text
Line A I/O   120 devices,  80 B,  4.0 ms ->   58.56 Mbit/s
Line B I/O   200 devices, 100 B,  8.0 ms ->   56.80 Mbit/s
Drives        40 devices,  60 B,  2.0 ms ->   32.64 Mbit/s
Total cyclic load: 148.00 Mbit/s = 14.8 % of 1 Gbit/s uplink

Switch A=0.9999867  Firewall A=0.9999467
Single path   A=0.9999067  downtime ~ 49.05 min/yr
Redundant path A=0.999986664  downtime ~ 7.0096 min/yr

Cycle 4.0 ms x watchdog factor 3 = 12 ms tolerance
RSTP (typical ~1 s)        recovery  1000 ms -> connection loss
MRP 500 ms profile         recovery   500 ms -> connection loss
MRP 200 ms profile         recovery   200 ms -> connection loss
MRP 30 ms profile          recovery    30 ms -> connection loss
MRP 10 ms profile          recovery    10 ms -> survives
PRP/HSR (zero recovery)    recovery     0 ms -> survives
```

What the results show:

- Cyclic I/O alone loads the 1 Gbit/s uplink to about 15 %, so bandwidth is rarely the constraint. Recovery time and latency jitter are.
- The availability model uses assumed MTBF/MTTR values (switch 300,000 h / 4 h, firewall 150,000 h / 8 h), so the absolute minutes per year are illustrative, not predictions.
- In the redundant case, downtime is dominated by the one non-redundant access switch. Redundancy only helps where it actually covers the series chain.
- A 4 ms cycle with a watchdog factor of 3 gives only 12 ms of tolerance, so ring protocols with 30 ms or longer recovery would drop connections. Recovery values for RSTP depend heavily on topology and configuration [Inference].

#### Services and Addressing

- **IP plan:** allocate address blocks per zone, reserve ranges for device classes, and avoid overlapping private ranges across sites. If overlap exists after mergers, use NAT at conduits, but document it carefully.
- **DNS and DHCP:** keep OT-local DNS/DHCP inside the OT zone so the plant can start without IT services. Use reservations or static assignments for control devices.
- **Time:** NTP for general synchronization, gPTP/PTP where microsecond accuracy is needed. Run authoritative time sources inside OT.
- **Identity:** use a read-only or separate directory replica in the DMZ or OT zone, so a plant can authenticate locally if the enterprise link fails.
- **Multicast:** many industrial protocols use multicast. Configure IGMP snooping and a querier per VLAN, and keep multicast scopes contained.

#### QoS Marking

An illustrative mapping (align exact values with the vendor's reference design and the switch's queue model):

| Traffic class | Example marking | Treatment |
| --- | --- | --- |
| Time synchronization (PTP) | CS6 / high priority | Strict priority, small buffer |
| Real-time cyclic I/O, motion | EF or CS5 | Priority queue, rate-limited |
| Alarms and safety-related messaging | AF41 | Guaranteed bandwidth |
| Supervisory and HMI | AF21 | Weighted fair queuing |
| Engineering, diagnostics | AF11 | Bandwidth limited |
| Bulk transfer, backups | CS1 | Scavenger |
| Default | BE | Best effort |

#### Common Industrial Ports and Protocols

| Protocol | Typical port or identifier |
| --- | --- |
| Modbus TCP | TCP 502 |
| EtherNet/IP (explicit / implicit I/O) | TCP 44818 / UDP 2222 |
| PROFINET RT | Layer 2 EtherType 0x8892 (with DCP, plus UDP 34964 for RPC) |
| OPC UA | TCP 4840 (default) |
| MQTT / MQTT over TLS | TCP 1883 / 8883 |
| Siemens S7comm | TCP 102 |
| DNP3 | TCP/UDP 20000 |
| IEC 60870-5-104 | TCP 2404 |
| BACnet/IP | UDP 47808 |
| PTP (L3 / L2) | UDP 319, 320 / EtherType 0x88F7 |
| NTP | UDP 123 |

Ports can be reconfigured, so confirm real flows through passive discovery before writing firewall rules.

### Security Architecture

#### Principles

1. **Defense in depth:** multiple independent controls (segmentation, access control, monitoring, hardening, backup).
2. **Least privilege and least function:** deny by default, allow only documented flows.
3. **No direct IT-to-OT sessions:** all exchange passes through the Industrial DMZ, and connections are initiated from the more trusted side where possible.
4. **Visibility:** passive network monitoring and asset inventory across OT.
5. **Safe operation first:** security tooling must not endanger availability or safety.

#### Conduit Policy Example

| Source zone | Destination zone | Allowed | Direction notes |
| --- | --- | --- | --- |
| L3 site operations | DMZ broker | MQTT over TLS (TCP 8883) | OT initiates outbound |
| L3 site operations | DMZ historian replica | Historian replication (vendor port) | OT pushes to DMZ |
| IT (L4/5) | DMZ reporting portal | HTTPS (TCP 443) | IT pulls from DMZ |
| IT admin / vendor | DMZ jump host | HTTPS or SSH with MFA | Session recorded, time-boxed |
| DMZ jump host | L3 engineering workstations | RDP or SSH, specific hosts | Only from the jump host |
| DMZ patch server | L3 | HTTPS to update agents | OT initiates pull |
| IT ↔ L2/L1/L0 | — | Denied | No direct path |

**Example: Linux nftables firewall between OT, DMZ, and IT**

Interface names and addresses are illustrative. Syntax and behavior can vary by nftables version, so test before use.

```text
table inet icsfw {
    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state established,related accept
        ct state invalid drop

        # OT site operations (10.10.30.0/24) pushes data to the DMZ broker
        iifname "ot3" oifname "dmz" ip saddr 10.10.30.0/24 ip daddr 10.10.35.10 tcp dport 8883 accept

        # IT reads reports from the DMZ portal
        iifname "it" oifname "dmz" ip saddr 10.20.0.0/16 ip daddr 10.10.35.20 tcp dport 443 accept

        # Jump host reaches engineering workstations only
        iifname "dmz" oifname "ot3" ip saddr 10.10.35.30 ip daddr 10.10.30.50-10.10.30.59 tcp dport { 22, 3389 } accept

        # Log and drop everything else, including any direct IT-to-OT attempt
        limit rate 5/second burst 10 packets log prefix "ICSFW-DROP "
        counter drop
    }
}
```

**Example: access-layer switch hardening and QoS (IOS-style, illustrative)**

```text
vlan 10
 name OT-CELL-A
vlan 20
 name OT-CELL-B
!
ip igmp snooping
ip igmp snooping vlan 10 querier
!
interface GigabitEthernet1/0/1
 description PLC cell A
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 storm-control multicast level 10.00
 switchport port-security maximum 2
 mls qos trust dscp
!
interface GigabitEthernet1/0/48
 description Uplink to distribution
 switchport mode trunk
 switchport trunk allowed vlan 10,20
```

Command names and defaults differ between vendors and software releases, so verify against the platform documentation.

#### Monitoring and Detection

- **Passive OT network detection and response (NDR):** tools that mirror traffic via SPAN/TAP, parse industrial protocols, build an asset inventory, and flag anomalies. Open-source components such as Zeek and Suricata (with industrial protocol parsers) and commercial platforms are used.
- **Baselining:** the highly regular nature of OT traffic makes behavioral baselines effective. New talkers, new function codes, and configuration writes outside maintenance windows are strong signals.
- **Log collection:** forward firewall, switch, and server logs to a SIEM, with a collector in the DMZ so OT logs leave the plant through a controlled path.
- **Incident response:** extend playbooks to OT, with clear authority to isolate segments and defined safe-state procedures. Practice joint IT/OT exercises.

#### Secure Remote Access

- Terminate vendor and employee sessions on a DMZ jump host with multi-factor authentication.
- Use time-limited, approved sessions with recording and no persistent tunnels into OT.
- Prefer brokered application access to full network VPNs.
- Restrict by destination and protocol, and revoke accounts when work ends.

#### Zero Trust in OT

Zero trust principles (NIST SP 800-207) such as explicit verification, least privilege, and assuming breach apply to OT, but legacy devices often cannot run agents, authenticate per session, or support modern cryptography. Practical OT adaptations place enforcement at network chokepoints and gateways, use identity-aware access for humans and services, and microsegment where devices and policy engines allow.

#### Patching, Hardening, and Supply Chain

- Maintain an authoritative asset inventory including firmware versions.
- Follow vendor-validated patch cycles during planned outages, with compensating controls (segmentation, virtual patching through DPI) for unpatched assets.
- Disable unused ports and services, remove default credentials, and protect engineering workstations and project files.
- Use secure product lifecycle evidence (IEC 62443-4-1/4-2 certifications) and software bills of materials (SBOMs) in procurement.

#### Regulatory and Standards Context

| Framework | Relevance |
| --- | --- |
| IEC 62443 | Core IACS security standard, widely used for contractual and certification requirements |
| NIST SP 800-82 (Rev. 3) | Guide to OT security |
| NIST Cybersecurity Framework | Risk and program structure |
| EU NIS2 Directive | Security obligations for essential and important entities |
| EU Cyber Resilience Act | Cybersecurity requirements for products with digital elements, with phased application dates [verify current dates] |
| NERC CIP | Mandatory standards for the North American bulk electric system |

Applicability depends on sector and jurisdiction, so consult legal and compliance specialists.

### Data Flow Architecture

```mermaid
flowchart TB
    subgraph IT["IT Zone (Levels 4-5)"]
        ERP["ERP / BI / Cloud analytics"]
        IAM["Enterprise identity"]
    end
    FWIT["Firewall pair - IT side"]
    subgraph DMZ["Industrial DMZ (Level 3.5)"]
        BRK["MQTT / OPC UA broker"]
        HIST["Historian replica"]
        JMP["Jump host with MFA"]
        PATCH["Patch and AV staging"]
    end
    FWOT["Firewall pair - OT side"]
    subgraph OT["OT Zones (Levels 0-3)"]
        OPS["Site operations: historian, MES"]
        SCADA["SCADA / HMI"]
        PLC["PLC / DCS controllers"]
        FIELD["Field devices, sensors, actuators"]
    end
    FIELD --> PLC
    PLC --> SCADA
    SCADA --> OPS
    OPS -->|"outbound publish only"| FWOT
    FWOT --> BRK
    FWOT --> HIST
    BRK --> FWIT
    HIST --> FWIT
    FWIT --> ERP
    IAM -.->|"directory sync via replica"| JMP
    JMP -->|"approved sessions only"| FWOT
    PATCH -->|"OT pulls approved patches"| FWOT
```

A typical secure pattern is that OT systems publish data outward, and IT consumes it from the DMZ without initiating sessions into OT. Where analytics results must flow back to control (for example setpoint recommendations), put an explicit validation and approval step between the analytic output and any write path.

### Implementation Roadmap

1. **Assess:** build an asset inventory using passive discovery, map data flows and dependencies, and identify crown-jewel processes and safety systems.
2. **Define governance:** form a joint IT/OT team with clear roles, such as who approves firewall rules, who owns patch decisions, and who responds to incidents. Agree on change windows and escalation paths.
3. **Risk assess and zone:** per IEC 62443-3-2, partition into zones and conduits and set target security levels.
4. **Design the foundation:** IP plan, VLAN/VRF structure, redundancy choice, time distribution, QoS, and the Industrial DMZ.
5. **Pilot:** implement in one line or unit, validating protocol behavior, failover times, and monitoring.
6. **Roll out in stages:** migrate cell by cell, keep rollback plans, and document as-built configurations.
7. **Operate and improve:** continuous monitoring, periodic rule reviews, backup and restore tests, exercises, and metrics such as mean time to detect and recover.

### Common Pitfalls

- Treating convergence as flattening: one big network with VLAN labels but no enforcement between them.
- Allowing IT-style active scans or patch pushes into fragile OT devices.
- Direct firewall holes from IT to PLCs "temporarily" for a vendor, and never removing them.
- Leaving a single point of failure inside a redundant design, such as the one access switch in the example above.
- Ring or spanning-tree recovery slower than the application watchdog.
- Unmanaged multicast flooding the OT VLAN.
- Shadow connections: cellular routers, USB modems, or unmanaged switches that bypass the architecture.
- No agreed ownership between IT and OT, so incidents stall on who is responsible.
- Dependence on enterprise services (DNS, identity, time) that the plant cannot run without.
- Over-trusting vendor remote access without session controls.

### Future Directions

- **TSN with OPC UA FX:** a common deterministic Ethernet base with a vendor-neutral data model could reduce protocol fragmentation at the field level. Timelines and interoperability depth remain vendor- and profile-dependent [Speculation].
- **Software-defined automation:** virtualized controllers and containerized control functions on edge infrastructure bring IT operations practices (orchestration, CI/CD) into OT, raising new real-time and security requirements [Inference].
- **Private 5G and URLLC:** deterministic wireless for mobile and flexible production, subject to ongoing standards and deployment maturity [Inference].
- **Single-pair Ethernet to the sensor:** Ethernet-APL and Ethernet-SPE extend IP to devices that were once analog, increasing node counts that need inventory, segmentation, and monitoring.
- **AI-assisted detection and operations:** machine-learning analytics on network and process data, with the need to validate models against safety and false-positive tolerance [Inference].
- **Post-quantum and crypto-agility:** long OT lifecycles mean cryptographic choices made now must be upgradable [Inference].
- **Regulatory tightening:** growing product and operator obligations (for example NIS2 and the Cyber Resilience Act in the EU) push procurement toward certified components and demonstrable security programs.

**Conclusion**

Converged IT/OT networks combine the economies of standard Ethernet/IP with the strict requirements of industrial control. Success rests on a shared technology base but separate, enforced trust zones: Purdue-style layering, an Industrial DMZ, and IEC 62443 zones and conduits. Network design must meet OT timing and availability demands, including recovery times shorter than application watchdogs, bounded latency, contained multicast, and redundancy that actually covers every series element. Security relies on deny-by-default conduits, passive OT-aware monitoring, controlled remote access, and disciplined asset and patch management. The organizational side, which includes joint ownership, change control, and rehearsed incident response, is as decisive as the technology. Emerging capabilities such as TSN, OPC UA FX, private 5G, and single-pair Ethernet will extend convergence deeper into the plant, but they raise the same core requirement: every new connection must be inventoried, segmented, and monitored.

**Related Topics**

- Purdue Model and ISA-95 in cloud and IIoT architectures
- IEC 62443-3-2 risk assessment and zone/conduit design
- Industrial DMZ design patterns and unidirectional gateways
- Time-Sensitive Networking profiles (IEEE 802.1AS, Qbv, Qci, CB)
- OPC UA PubSub, OPC UA FX, and information modeling
- MQTT Sparkplug and Unified Namespace implementation
- Passive OT network monitoring and anomaly detection
- Redundancy protocols: MRP, DLR, PRP, HSR
- Secure remote access and privileged access management for OT
- Private 5G and industrial wireless design
- Ethernet-APL and single-pair Ethernet for field-level convergence
- OT patch management, SBOMs, and secure procurement
- NIS2, Cyber Resilience Act, and NERC CIP compliance for industrial networks