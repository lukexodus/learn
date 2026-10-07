## Unmanaged versus Managed Industrial Switches


### Overview

An industrial Ethernet switch is a Layer 2 (and sometimes Layer 3) device that connects Ethernet devices (PLCs, drives, I/O modules, HMIs, cameras, engineering stations) using full-duplex, dedicated-bandwidth ports. Switches fall into two broad functional classes: **unmanaged** switches, which forward frames using fixed, built-in behavior with no user configuration interface, and **managed** switches, which expose a configuration and monitoring interface (CLI, web, SNMP, NETCONF/REST, industrial engineering tools) and support features such as VLANs, QoS, redundancy protocols, multicast control, security, and diagnostics. A third, intermediate class, often called **smart**, **lightly managed**, or **web-managed** switches, offers a limited subset of managed features.

Both classes use the same basic forwarding logic. A refresher: a switch **learns** the source MAC address of each received frame and records it in a MAC address table, **forwards** frames to the port associated with the destination MAC, and **floods** broadcast, unknown-unicast, and (without snooping) multicast frames to all other ports. The difference lies in how much of this behavior can be controlled, observed, and protected.

**Key Points**

- Unmanaged switches are plug-and-play, low-cost, and appropriate for small, simple, non-critical, isolated segments.
- Managed switches are the baseline for networks carrying real-time control traffic, requiring segmentation, redundancy, multicast control, security, and diagnostics.
- Industrial-grade hardware (wide temperature range, DIN-rail mounting, redundant 24 V DC inputs, EMC and vibration ratings) is a separate axis from management capability: both managed and unmanaged switches exist in industrial and commercial grades.
- The decision hinges on required determinism, availability, cybersecurity posture, network size, and maintenance model, not on port count alone.
- Feature sets, default behaviors, and specifications differ by vendor and firmware version; verify against datasheets and current standards.

### Two Independent Dimensions: Management and Hardware Grade

| Dimension | Options | Determines |
| --- | --- | --- |
| Management capability | Unmanaged, smart/web-managed, fully managed, Layer 3 managed | Features, visibility, security, redundancy |
| Hardware grade | Commercial (office), industrial (DIN-rail, extended temperature), hardened (substation, rail, hazardous area) | Environmental survivability, power, certifications |

An office-grade managed switch in a hot control cabinet can fail early, while an industrial-grade unmanaged switch may lack any means to prevent a loop or diagnose a fault. Selecting both dimensions explicitly avoids the common mistake of treating "industrial" and "managed" as synonyms.

### Unmanaged Switches

**Operating characteristics**

- Fixed behavior: auto-negotiation of speed and duplex, Auto MDI/MDI-X, MAC learning with a fixed aging time, store-and-forward (or sometimes cut-through) forwarding.
- No IP address, no management plane, and therefore no management-plane attack surface.
- Diagnostics limited to LEDs (link, activity, speed) and, on some industrial models, a **power-fail relay alarm contact**.
- Some models provide a small number of hardware DIP-switch or jumper options, for example enabling QoS prioritization, broadcast storm suppression, or port speed restriction [Inference: presence varies by vendor and model].
- Some unmanaged models include basic **802.1p priority queuing** with a fixed mapping, but no user-configurable classification.

**Advantages**

- Lowest cost per port and minimal engineering effort.
- Zero configuration: replacement is a cable swap, which suits maintenance staff without networking skills.
- No firmware to patch and no credentials to manage.
- Very low and stable forwarding latency, because there is no management CPU in the data path.

**Limitations**

- **No loop protection**: a single accidental cable loop can cause a broadcast storm that halts the network.
- **No VLANs**: a single broadcast domain, so every broadcast and unfiltered multicast frame reaches every port.
- **No IGMP snooping**: multicast traffic (for example, EtherNet/IP implicit I/O or PROFINET multicast) is flooded to all ports, which can overload low-speed device ports.
- **No redundancy**: no RSTP, MRP, DLR participation, or other ring protocols (an unmanaged switch cannot act as a ring manager, and in a ring it can form an unprotected loop).
- **No diagnostics**: no port counters, topology, or error statistics, which makes fault isolation slow.
- **No security controls**: no port security, 802.1X, ACLs, or port disabling; any device plugged into an open port joins the network.
- **No device-level integration**: no PROFINET/EtherNet/IP switch diagnostics through the controller [Inference: some "unmanaged" models with protocol awareness exist, but they are the exception].

**Typical appropriate uses**

- A small, isolated machine-level network with a handful of devices, such as a PLC and a few I/O modules inside one cabinet.
- Temporary commissioning networks and test benches.
- Non-critical peripheral connections (for example, a laptop service port on a separate, physically protected switch).
- Fan-out of devices that do not require segmentation or monitoring.

### Smart or Lightly Managed Switches

- Offer a web interface with a limited feature subset, for example port enable/disable, basic VLAN (port-based), simple QoS, port mirroring, and IGMP snooping.
- Typically lack a full CLI, advanced redundancy protocols, 802.1X, detailed SNMPv3 support, or industrial protocol integration.
- Serve as a cost-conscious middle ground for small to medium networks with modest segmentation and monitoring needs [Inference: the exact boundary between "smart" and "managed" is a marketing distinction and varies by vendor; compare actual feature lists].

### Managed Switches

**Management interfaces**

| Interface | Purpose | Security note |
| --- | --- | --- |
| CLI (serial console, SSH) | Full configuration, scripting | Disable Telnet; use SSH with key or strong credentials |
| Web GUI (HTTPS) | Interactive configuration and status | Disable HTTP; use HTTPS with valid certificates |
| SNMP (v1/v2c/v3) | Monitoring, counters, traps, sometimes configuration | Prefer SNMPv3 (authentication and encryption); v1/v2c use clear-text community strings |
| NETCONF / RESTCONF / REST API | Automation, configuration as code | Use authentication and TLS |
| Industrial engineering tools | PROFINET (GSDML and controller integration), EtherNet/IP (EDS, add-on profiles), vendor tools | Access controlled through the controller and engineering station |
| Syslog, NTP/PTP client | Logging and time synchronization | Use a trusted time source |

**Core feature categories**

1. **Segmentation**: IEEE 802.1Q VLANs, trunking, private VLANs or port isolation, and (on Layer 3 models) inter-VLAN routing.
2. **Traffic control**: 802.1p/DSCP classification, multiple egress queues (commonly 4 to 8), strict-priority or weighted scheduling, rate limiting, storm control.
3. **Multicast control**: IGMP snooping with querier, MLD snooping, static multicast entries.
4. **Loop prevention and redundancy**: RSTP (IEEE 802.1w), MSTP (802.1s), MRP (IEC 62439-2), DLR, HSR and PRP (IEC 62439-3) on capable models, link aggregation (IEEE 802.1AX, LACP).
5. **Security**: port security (MAC limits and binding), IEEE 802.1X, BPDU guard and root guard, DHCP snooping, dynamic ARP inspection, access control lists, management-plane hardening, role-based access.
6. **Diagnostics and monitoring**: per-port counters, LLDP neighbor information, topology view, port mirroring (SPAN), cable diagnostics, SFP digital optical monitoring (DOM), alarm relays, SNMP traps, syslog.
7. **Industrial protocol integration**: PROFINET conformance classes, PROFINET topology detection through LLDP, EtherNet/IP CIP objects for switch status, Modbus TCP or OPC UA diagnostics on some models [Inference: availability is product-specific].
8. **Time and determinism features**: PTP (IEEE 1588) transparent or boundary clock, and on advanced models TSN features (IEEE 802.1AS, 802.1Qbv, 802.1Qbu/802.3br) [Unverified: confirm support and profile per product].
9. **Lifecycle features**: configuration backup and restore, automatic configuration upload to a replacement unit (for example via removable storage or TFTP/SFTP server), firmware management, and logging.

```mermaid
flowchart TD
    A["Switch selection"] --> B{"Real-time control traffic or safety devices on the segment?"}
    B -- "Yes" --> M["Managed switch"]
    B -- "No" --> C{"More than one broadcast domain or segmentation needed?"}
    C -- "Yes" --> M
    C -- "No" --> D{"Redundant topology (ring / dual path) required?"}
    D -- "Yes" --> M
    D -- "No" --> E{"Multicast traffic present (EtherNet/IP I/O, PTP, video)?"}
    E -- "Yes" --> M
    E -- "No" --> F{"Remote diagnostics or security controls required?"}
    F -- "Yes" --> M
    F -- "No" --> G{"Small, isolated, non-critical network?"}
    G -- "Yes" --> U["Unmanaged industrial switch"]
    G -- "No" --> S["Smart / lightly managed switch or managed switch"]
```

### Detailed Comparison

| Aspect | Unmanaged | Smart / web-managed | Managed |
| --- | --- | --- | --- |
| Configuration | None (plug and play) | Web GUI, limited | CLI, web, SNMP, API |
| IP address on switch | None | Yes | Yes |
| VLANs (802.1Q) | No | Basic | Full (trunking, private VLANs, Layer 3 optional) |
| QoS | Fixed or none | Basic | Full classification, queues, scheduling |
| IGMP snooping | No | Often | Yes, with querier |
| Loop protection / RSTP | No | Sometimes (basic STP) | Yes (RSTP, MSTP) |
| Ring redundancy (MRP, DLR, HSR, PRP) | No | Rarely | Yes (model-dependent) |
| Port mirroring | No | Often | Yes |
| Port security / 802.1X | No | Rarely | Yes |
| SNMP / LLDP | No | Partial | Yes |
| Diagnostics | LEDs, alarm relay | Basic counters | Detailed counters, events, cable and optical diagnostics |
| Protocol integration (PROFINET, EtherNet/IP) | No | Limited | Yes |
| Management attack surface | None | Moderate | Larger (must be hardened) |
| Engineering effort | Minimal | Low | Moderate to high |
| Cost per port | Lowest | Low to medium | Medium to high |
| Replacement procedure | Swap | Reload configuration | Restore configuration (automatic on some models) |

### Consequences for Determinism and Availability

**Broadcast and multicast handling**

Without VLANs and IGMP snooping, every broadcast and multicast frame is delivered to every port. The aggregate multicast load $B_{\text{mc}}$ seen by a device port at rate $R_{\text{port}}$ gives a utilization:

$$U_{\text{port}} = \frac{B_{\text{mc}} + B_{\text{unicast}}}{R_{\text{port}}}$$

A 100 Mbit/s device port can be saturated by a few multicast streams that were intended for other nodes, which can degrade or disrupt cyclic I/O. IGMP snooping on a managed switch restricts each multicast stream to subscribed ports.

**Priority and blocking time**

A managed switch with strict-priority queuing ensures that real-time frames are dispatched before best-effort frames, although a real-time frame can still wait for a low-priority frame already in transmission (non-preemptive blocking):

$$T_{\text{block}} = \frac{8 \cdot L_{\max}}{R}$$

For $L_{\max} = 1538$ bytes (maximum frame including preamble and interframe gap) at 100 Mbit/s, $T_{\text{block}} \approx 123\ \mu\text{s}$ per hop. An unmanaged switch with a single FIFO queue adds full queuing delay behind any bulk traffic ahead of a real-time frame, so worst-case latency depends on all traffic in the network and is hard to bound [Inference: some unmanaged models offer fixed two-class priority, which improves but does not make the delay configurable].

**Availability with redundancy**

The steady-state availability of a link pair with independent failures and a failover mechanism can be approximated by:

$$A_{\text{sys}} \approx 1 - (1 - A_{\text{link}})^2 \cdot \left(1 - \frac{T_{\text{recover}}}{T_{\text{MTBF,eff}}}\right)$$

This is an illustrative planning relation only; real availability analysis must consider common-cause failures, switch failures, and the application's tolerance for interruption. The key point is that recovery time $T_{\text{recover}}$ must be shorter than the application watchdog, which requires a managed switch running a suitable redundancy protocol.

| Redundancy mechanism | Typical recovery (configurable / model-dependent) | Requires managed switch |
| --- | --- | --- |
| None (single path) | Not applicable (outage until repair) | No |
| STP (legacy) | 30 to 50 s | Yes |
| RSTP | Often under 1 s | Yes |
| MRP | Commonly 10 to 500 ms classes (profile-dependent) | Yes |
| DLR | Typically a few ms to tens of ms | Yes (DLR-capable) |
| HSR / PRP | Zero recovery time (seamless) | Yes (dedicated hardware) |

[Inference: recovery figures are typical and differ by topology, vendor, and profile; validate by test.]

### Cybersecurity Trade-offs

| Topic | Unmanaged | Managed |
| --- | --- | --- |
| Management-plane vulnerabilities | None (no management plane) | Present; requires patching and hardening |
| Port access control | None; any device can join | Port security, 802.1X, port disabling |
| Segmentation | None at Layer 2 | VLANs, ACLs, private VLANs |
| Attack detection | None | Logging, SNMP traps, MAC move alerts |
| Protection against MAC flooding | None; the MAC table overflows and traffic is flooded | Port security limits, storm control |
| Protection against rogue bridges | None | BPDU guard, root guard |

An unmanaged switch is not "secure by simplicity"; it merely has no management plane to attack. It also offers no means to restrict or observe what is connected to it, so physical port access effectively equals network access. Managed switches introduce credentials, firmware, and protocol exposure that must be managed, which aligns with IEC 62443 requirements for zones, conduits, and secure configuration. VLAN separation alone is not a security boundary against a determined attacker; firewalls and access control at Layer 3 complement it.

**Managed switch hardening checklist**

1. Change default credentials and enforce strong, role-based accounts.
2. Disable Telnet, HTTP, and unused services; use SSH, HTTPS, and SNMPv3.
3. Place management interfaces in a dedicated management VLAN with access control lists.
4. Disable unused ports or assign them to a quarantine VLAN.
5. Enable port security or 802.1X where devices support it.
6. Enable BPDU guard on edge ports and root guard on designated uplinks.
7. Keep firmware updated using signed images, and back up configurations.
8. Forward logs to a central server and synchronize time.

### Cost and Lifecycle Considerations

Total cost of ownership extends beyond the purchase price:

$$C_{\text{total}} = C_{\text{hardware}} + C_{\text{engineering}} + C_{\text{commissioning}} + C_{\text{maintenance}} + C_{\text{downtime}}$$

- $C_{\text{hardware}}$ is lowest for unmanaged switches.
- $C_{\text{engineering}}$ and $C_{\text{commissioning}}$ are higher for managed switches (configuration design, testing, documentation).
- $C_{\text{maintenance}}$ for managed switches includes firmware patching, configuration backup, and credential management.
- $C_{\text{downtime}}$ is often the dominant term: a single uncontrolled broadcast storm or an unidentified fault on an unmanaged network can cost more in lost production than the price difference across a whole installation.

**Example: break-even reasoning**

```plaintext
Given (illustrative):
  Production line downtime cost           : 5,000 per hour
  Expected outages avoided per year       : 2 (loop/storm or slow fault isolation)
  Average downtime per incident avoided   : 3 hours
  Annual avoided cost                     : 2 * 3 * 5,000 = 30,000
  Extra cost of managed switches (10 sw.) : 4,000 hardware + 2,500 engineering = 6,500
  Result                                  : managed switches justified if the assumptions hold
```

The numbers are illustrative assumptions and must be replaced with plant-specific data.

### Selection Criteria

| Criterion | Favors unmanaged | Favors managed |
| --- | --- | --- |
| Network size | Fewer than about 8 to 10 devices in one cabinet | Larger or multi-cabinet networks |
| Criticality | Non-critical, tolerant of interruption | Production-critical, safety-related traffic |
| Real-time traffic | Low-rate, non-deterministic | Cyclic I/O with cycle times in the low ms |
| Multicast | None or minimal | EtherNet/IP I/O, PTP, video, PROFINET multicast |
| Redundancy | Not required | Ring or dual-path required |
| Segmentation and security | Physically isolated network | Connected to plant or IT network, IEC 62443 zones |
| Diagnostics | LED checks acceptable | Remote, proactive diagnostics and alarms |
| Skills and processes | No network expertise available | Configuration and change management exist |
| Standards and conformance | Not required | PROFINET conformance class, vendor device integration |

### Device-Specific and Protocol-Specific Notes

- **PROFINET**: conformance class B and higher expects switches to support LLDP, SNMP, and PROFINET device diagnostics; class C adds IRT requirements. Unmanaged switches may forward PROFINET RT traffic but provide no topology detection and no diagnostics through the controller [Inference: behavior varies by vendor].
- **EtherNet/IP**: implicit I/O uses multicast by default, so IGMP snooping with a querier on managed switches is strongly recommended; unmanaged switches flood multicast to all ports. DLR rings require DLR-capable switches.
- **Modbus TCP**: unicast TCP traffic; generally tolerant of unmanaged switches in small networks, although segmentation and diagnostics still favor managed switches in larger installations.
- **EtherCAT**: is normally connected directly device to device without switches in the real-time segment; switches are used only for non-real-time branches or through EtherCAT-aware coupling devices [Inference: check vendor guidance].
- **Safety protocols (PROFIsafe, CIP Safety)**: use the black channel principle, so safety integrity does not depend on the switch, but availability and latency still do; managed, properly configured switches are the practical choice.
- **PTP / TSN**: time synchronization accuracy needs PTP-aware (transparent or boundary clock) switches; standard unmanaged switches add variable residence time that degrades synchronization.

### Example

**Example: Choosing switches for a packaging machine and a production hall**

Requirements:

```plaintext
Machine cabinet A (packaging machine):
  - 1 PLC, 12 I/O and drive devices, 1 HMI, all 100 Mbit/s
  - Isolated network, no plant connection, no redundancy required
  - PROFINET RT with 8 ms cycle, no multicast other than PROFINET DCP

Production hall backbone:
  - 6 cell switches in a ring, PROFINET RT (4 ms) and EtherNet/IP devices
  - Plant network uplink, engineering access, vision cameras
  - Recovery requirement: within application tolerance on single link failure
  - Cybersecurity zoning per IEC 62443
```

Proposed design:

```plaintext
Cabinet A    : one industrial unmanaged switch (DIN-rail, redundant 24 V inputs, alarm relay)
               - acceptable because the network is small, isolated, and non-critical to other cells
               - a PROFINET-capable managed switch is preferred if topology detection and
                 device diagnostics through the controller are needed

Hall network : six industrial managed switches in an MRP ring (or HSR if zero recovery is needed)
               - VLAN 10 control (PCP 6), VLAN 40 vision, VLAN 50 engineering, VLAN 99 management
               - IGMP snooping with querier for EtherNet/IP multicast
               - BPDU guard on edge ports, unused ports disabled, SNMPv3 and SSH only
               - firewall or Layer 3 switch at the plant boundary enforcing the conduit policy
```

Broadcast-domain reasoning for the hall:

$$N_{\text{domains}} = N_{\text{VLANs}} = 4 \quad \Rightarrow \quad \text{each broadcast reaches only the ports in its own VLAN}$$

**Output**

```plaintext
Verification summary (illustrative)
  Cabinet A      : single broadcast domain, 14 devices, no loop possible if cabling
                   is controlled                                         -> ACCEPTABLE
  Hall network   : ring recovery verified by pulling each link under load  -> must be < watchdog
  Multicast      : IGMP snooping table shows streams only on subscribed ports -> PASS
  Security       : management reachable only from VLAN 99 / jump host       -> PASS
  Residual risk  : Cabinet A has no diagnostics or port control            -> documented and accepted
```

### Configuration Example (Managed Switch, Conceptual)

```plaintext
hostname CELL-SW-01
!
spanning-tree mode rapid-pvst
spanning-tree portfast bpduguard default
!
vlan 10
 name CONTROL
vlan 50
 name ENGINEERING
vlan 99
 name MANAGEMENT
!
ip igmp snooping
ip igmp snooping querier
!
interface GigabitEthernet1/0/1
 description PLC-01
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
 storm-control broadcast level 5.00
 switchport port-security maximum 2
!
interface GigabitEthernet1/0/24
 description Uplink
 switchport mode trunk
 switchport trunk allowed vlan 10,50,99
!
ip ssh version 2
no ip http server
snmp-server group MONITOR v3 priv
```

Command syntax differs between vendors, and industrial switches often use vendor-specific web or CLI conventions; the listing illustrates the concepts only.

### Commissioning and Operation Workflow

**Unmanaged**

1. Verify cabling, speeds, and link LEDs.
2. Document the topology manually (no automatic discovery).
3. Label ports and cables, and control physical access to unused ports.
4. Ensure no cable loops exist (inspect wiring, since there is no protection).
5. Keep a spare switch of the same type; replacement is a cable swap.

**Managed**

1. Plan VLANs, IP addressing, redundancy, QoS, and management access.
2. Load a tested configuration template and set credentials and time source.
3. Validate VLANs, trunks, root or ring manager roles, and multicast tables.
4. Test redundancy by failing each link and switch under load, and measure interruption.
5. Baseline counters and LLDP topology, and back up configurations.
6. Set alarms (SNMP traps, syslog, relay contact) and monitoring dashboards.
7. Document the as-built configuration and change procedures.

### Design Guidelines

- Use managed switches wherever control traffic, redundancy, multicast, segmentation, or cybersecurity requirements exist.
- Reserve unmanaged switches for small, physically protected, non-critical segments, and document them as accepted risk.
- Specify industrial-grade hardware (temperature, vibration, EMC, redundant power, alarm relay) independently of management capability.
- Never connect an unmanaged switch into a ring or a meshed topology without explicit loop-free cabling.
- Standardize on a small number of switch families and firmware versions to simplify spares, training, and configuration templates.
- Choose switches with automatic configuration restore or removable configuration storage to shorten replacement time.
- Verify vendor conformance for the protocols in use (PROFINET class, DLR support, PTP capability) before purchase.
- Budget ports and bandwidth headroom (for example 20%) for expansion.
- Apply a change-management and firmware-patching process for managed switches, as they add a management attack surface.
- Validate timing, redundancy, and QoS behavior by measurement during commissioning, not only by datasheet.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using unmanaged switches in production networks with multicast I/O | Flooded device ports, packet loss | Use managed switches with IGMP snooping and a querier |
| Assuming "industrial" means "managed" | Missing segmentation and diagnostics | Specify management features explicitly |
| Daisy-chaining unmanaged switches with a redundant cable | Broadcast storm | Use RSTP/MRP on managed switches or remove the loop |
| Leaving managed switches with default credentials and open services | Unauthorized reconfiguration | Apply the hardening checklist |
| Mixing unmanaged switches in a managed ring | Breaks ring logic and hides failures | Use only ring-capable managed switches in the ring |
| Misconfigured VLAN or trunk lists | Devices isolated or traffic leaking | Validate and prune trunks, test each VLAN |
| No configuration backup | Long downtime on switch replacement | Automate backups and restore |
| Relying on VLANs as a security boundary | Lateral movement between zones | Add firewalls and ACLs per IEC 62443 |
| Recovery time longer than the application watchdog | Machine stops on failover | Align redundancy profile and timeouts, or use seamless redundancy |

### Limitations and Caveats

- Feature sets, default timers, table sizes, and recovery times vary by vendor, model, and firmware version; confirm by datasheet and testing.
- The boundary between "smart" and "managed" is not standardized; compare concrete feature lists.
- Cost and availability figures in this document are illustrative and must be replaced with plant-specific data.
- TSN, HSR/PRP, PTP accuracy, and protocol-conformance features depend on specific hardware and profile support, and some are still evolving [Unverified].
- Some vendors sell "unmanaged" switches with limited protocol awareness or hardware QoS options; their behavior does not generalize to the whole class.

**Key Points (Summary)**

- Unmanaged switches provide fixed, plug-and-play forwarding with no configuration, diagnostics, segmentation, or redundancy, suiting small, isolated, non-critical networks.
- Managed switches add VLANs, QoS, IGMP snooping, loop prevention, ring redundancy, security controls, and rich diagnostics, forming the baseline for production and real-time networks.
- Management capability and hardware grade (industrial versus commercial) are independent selection dimensions.
- Managed switches reduce availability and security risk but add engineering effort, patching, and a management attack surface that must be hardened.
- Selection should follow requirements for determinism, multicast, redundancy, cybersecurity, diagnostics, and total cost of ownership including downtime.
- Validate redundancy, QoS, and multicast behavior by measurement during commissioning.

**Conclusion**

Unmanaged industrial switches are an economical and simple choice for small, isolated, low-risk segments, while managed switches are required wherever control traffic demands segmentation, bounded latency, multicast control, redundancy, security, and diagnostics. The deciding factors are the consequences of failure, the complexity of the traffic, and the operational model; when in doubt for production networks, a managed industrial switch with hardened configuration and tested redundancy yields the most predictable and maintainable result.

**Related Topics**

- Hubs, Switches, and Bridging
- VLANs, trunking, and inter-VLAN routing with Layer 3 switches
- Spanning Tree (RSTP/MSTP) and industrial ring protocols (MRP, DLR, HSR, PRP)
- IGMP snooping and multicast management for EtherNet/IP and PROFINET
- Quality of Service and Time-Sensitive Networking in industrial switches
- Layer 2 security: port security, 802.1X, DHCP snooping, dynamic ARP inspection
- SNMP, LLDP, and network monitoring for industrial networks
- Switch configuration backup, replacement, and lifecycle management