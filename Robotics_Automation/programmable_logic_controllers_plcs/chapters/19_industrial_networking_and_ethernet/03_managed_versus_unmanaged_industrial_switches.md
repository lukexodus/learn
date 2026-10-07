## Managed Versus Unmanaged Industrial Switches


### Overview

An **industrial Ethernet switch** is a Layer 2 (or Layer 3) network device that forwards Ethernet frames between ports using MAC address learning, built for control cabinets and field environments: wide temperature range, 24 V DC supply (often redundant), DIN-rail or panel mounting, EMC immunity, and long lifecycles.

Industrial switches fall into two broad classes:

| Class | Definition |
| --- | --- |
| **Unmanaged switch** | Plug-and-play device with fixed behavior. It learns MAC addresses and forwards frames, with no user configuration interface (some offer DIP switches for a few options). |
| **Managed switch** | Device with a management plane (CLI, web GUI, SNMP, engineering-tool integration) that lets an engineer configure, monitor, and secure the network. |
| **Smart / lightly managed switch** | Intermediate class with a limited web interface offering a subset of features (basic VLAN, QoS, port mirroring, some diagnostics). Feature sets vary widely by vendor. |

**Key Points**

- Both types forward frames using the same core switching function; the difference lies in **control, visibility, redundancy, segmentation, and security**.
- Unmanaged switches suit small, isolated, non-critical networks; managed switches suit real-time control, redundant, segmented, or security-sensitive networks.
- Real-time protocols relying on multicast (for example EtherNet/IP I/O) or on topology detection and redundancy (for example PROFINET with LLDP and MRP) generally call for managed switches.
- An unmanaged switch used inside a managed network can silently undermine VLAN, QoS, and multicast design.

### Core Switching Function (Common to Both)

Both types perform these basic operations:

1. **Learning:** Record the source MAC address of each received frame against the ingress port in the MAC address table (CAM table).
2. **Forwarding:** Send a frame with a known destination MAC only to the matching port.
3. **Flooding:** Send frames with unknown-unicast, broadcast, or multicast destinations out of all other ports (unless multicast filtering is configured, which only managed devices support).
4. **Filtering:** Drop frames whose destination lies on the ingress port's segment.
5. **Auto-negotiation:** Agree on speed and duplex with the link partner (10/100/1000 Mbit/s, full or half duplex).
6. **Auto-MDI/MDI-X:** Automatically adapt to straight-through or crossover cables in most modern devices.

```mermaid
flowchart TD
    A[Frame arrives on ingress port] --> B[Learn source MAC and port]
    B --> C{Destination MAC known?}
    C -- Yes --> D[Forward to single egress port]
    C -- No / broadcast / multicast --> E{Managed switch with multicast filtering or VLANs?}
    E -- Yes --> F[Forward only to permitted ports or VLAN members]
    E -- No --> G[Flood to all other ports]
```

Store-and-forward operation is the norm: the switch receives the whole frame, checks the FCS, then forwards it. Some switches offer cut-through mode, which reduces latency but may pass corrupted frames.

$$T_{hop} \approx T_{frame} + T_{proc} + T_{queue}, \qquad T_{frame} = \frac{N_{bytes} \times 8}{R_{link}}$$

For a 1518-byte frame at 100 Mbit/s, $T_{frame} \approx 121\ \mu s$, so each store-and-forward hop can add on the order of 100 µs or more for large frames (small cyclic I/O frames add much less).

### Unmanaged Industrial Switches

#### Characteristics

| Aspect | Unmanaged Switch |
| --- | --- |
| Configuration | None (plug and play); some models have DIP switches for options such as alarm relay or port disable |
| Management interface | None |
| VLAN support | Not configurable (a few pass VLAN-tagged frames transparently) |
| QoS | Fixed, typically a simple priority scheme using 802.1p or none [Inference: varies by model] |
| Multicast handling | Usually floods multicast to all ports |
| Redundancy protocols | Not supported (no RSTP, MRP, or DLR participation) |
| Diagnostics | Link/activity LEDs, sometimes a relay alarm output for power or link failure |
| Security features | None (no port security, no ACLs, no authentication) |
| Cost | Lowest |
| Typical port count | 5 to 16 ports |

#### Advantages

- Lowest cost and no engineering effort.
- Fast deployment and easy replacement: swap and go, with no configuration to restore.
- No configuration errors or configuration drift.
- No management interface to attack.

#### Limitations

- No visibility: faults such as CRC errors, duplex mismatch, or excessive broadcasts are hard to diagnose.
- Multicast flooding can saturate low-speed ports and overload end devices.
- No traffic prioritization control beyond fixed behavior, so bursts of non-critical traffic can delay real-time frames.
- No redundancy, and a physical loop causes a broadcast storm because there is no loop protection.
- No segmentation or access control between devices.
- Cannot support LLDP-based topology detection, SNMP monitoring, or port mirroring for analysis (some models forward LLDP frames transparently, others may not).

#### Typical Appropriate Uses

- Small machine or cabinet networks with a handful of devices and a single PLC.
- Non-critical, non-real-time connections (test benches, temporary setups).
- Point-to-point media conversion or port expansion where no management need exists.
- Networks running protocols that tolerate best-effort delivery (for example basic Modbus TCP polling at modest rates).

### Managed Industrial Switches

#### Characteristics

| Aspect | Managed Switch |
| --- | --- |
| Configuration | CLI (SSH/serial), web GUI (HTTPS), SNMP, and often engineering-tool integration (for example PROFINET GSDML-based configuration or EtherNet/IP Add-On Profiles) |
| VLAN support | IEEE 802.1Q tagging, access and trunk ports, multiple VLANs |
| QoS | 802.1p and DSCP classification, multiple queues, strict-priority or weighted scheduling, rate limiting |
| Multicast handling | IGMP snooping and querier, static multicast filtering |
| Redundancy protocols | RSTP/MSTP, MRP, DLR, link aggregation (802.1AX), and in some models HSR/PRP (model-dependent) |
| Diagnostics | Per-port statistics, SNMP, syslog, port mirroring, cable diagnostics, alarm relay, LLDP |
| Security features | Port security, ACLs, 802.1X, disabling unused ports, role-based access, secure management protocols |
| Time synchronization | NTP, and in some models IEEE 1588/gPTP (transparent or boundary clock) |
| Cost | Higher, plus engineering and lifecycle effort |
| Typical port count | 5 to 52 ports, with optional fiber (SFP) uplinks |

#### Functional Groups

**1. Segmentation and Traffic Control**

- **VLANs (IEEE 802.1Q):** Isolate control, safety, vision, engineering, and IT traffic into separate broadcast domains.
- **Access vs. trunk ports:** Access ports carry one VLAN to end devices, and trunk ports carry tagged multiple VLANs between switches.
- **Storm control:** Rate limits broadcast, multicast, and unknown-unicast traffic per port.
- **Rate limiting / traffic shaping:** Caps bandwidth per port or per traffic class.

**2. Quality of Service**

| Marking | Layer | Field |
| --- | --- | --- |
| 802.1p PCP | 2 | 3 bits in the VLAN tag (0-7) |
| DSCP | 3 | 6 bits in the IP header (0-63) |

A managed switch maps markings to egress queues. Strict-priority scheduling serves the highest queue first (lowest latency but possible starvation of lower queues), whereas weighted round robin allocates bandwidth shares. Follow the protocol vendor's QoS recommendation (for example, PROFINET RT commonly uses priority 6).

**3. Multicast Management**

Protocols such as EtherNet/IP use multicast for producer/consumer I/O. Without control, an unmanaged switch floods that traffic to every port.

| Mechanism | Function |
| --- | --- |
| **IGMP snooping** | The switch inspects IGMP membership messages and forwards multicast only to ports with subscribers |
| **IGMP querier** | Periodically polls for group membership; one querier per VLAN is needed for snooping tables to age correctly |
| **Static multicast entries** | Manual filtering for known groups |

**4. Redundancy**

| Protocol | Standard | Typical Recovery |
| --- | --- | --- |
| **RSTP** | IEEE 802.1w | Sub-second to seconds (size and configuration dependent) |
| **MRP** | IEC 62439-2 | About 200 ms typical profile |
| **DLR** | ODVA | Low milliseconds for small rings |
| **Link aggregation (LACP)** | IEEE 802.1AX | Sub-second failover, plus added bandwidth |
| **HSR / PRP** | IEC 62439-3 | Zero recovery time (specialized hardware) |

Recovery times are typical and depend on ring size and hardware.

**5. Monitoring and Diagnostics**

- **SNMP (v3 preferred):** Poll port state, counters, and alarms from a network management system.
- **LLDP (IEEE 802.1AB):** Neighbor discovery; used by PROFINET for topology detection and automatic device replacement.
- **Port mirroring (SPAN):** Copy traffic to an analyzer port for Wireshark capture.
- **Syslog and event logs:** Centralized alarms and change tracking.
- **Alarm relay and PLC integration:** Some switches expose diagnostics to the PLC (for example via PROFINET, EtherNet/IP, or Modbus TCP), letting the control program alarm on link failures.
- **Cable/SFP diagnostics:** Length estimation, fault detection, and optical power readings on fiber transceivers (model dependent).

**6. Security**

| Feature | Purpose |
| --- | --- |
| **Port security (MAC limiting/sticky MAC)** | Restrict which devices can use a port |
| **Disable unused ports** | Reduce the physical attack surface |
| **IEEE 802.1X** | Port-based authentication |
| **ACLs** | Permit or deny traffic by MAC, IP, or protocol port |
| **Secure management** | SSH, HTTPS, SNMPv3; disable Telnet and HTTP |
| **DHCP snooping / dynamic ARP inspection** | Protect against rogue DHCP servers and spoofing (model dependent) |
| **Role-based access and logging** | Control and audit configuration changes |

Managed switches align with IEC 62443 guidance for zones and conduits, since they enforce segmentation and access control.

#### Advantages

- Deterministic behavior can be engineered through QoS, VLANs, and multicast control.
- Redundant topologies (rings, dual uplinks) are possible.
- Extensive diagnostics shorten troubleshooting time.
- Security controls support defense in depth.
- Integration with PLC and SCADA monitoring.

#### Limitations

- Higher purchase price and lifecycle cost (engineering time, backups, firmware updates).
- Misconfiguration risk: an incorrect VLAN, QoS, or spanning-tree setting can cause outages.
- Replacement requires restoring configuration (backup files, or automatic configuration restore if the model supports it).
- Management interfaces themselves need hardening and patching.
- Requires skilled personnel.

### Side-by-Side Comparison

| Criterion | Unmanaged | Managed |
| --- | --- | --- |
| Configuration effort | None | Moderate to high |
| Cost | Low | Higher |
| VLAN segmentation | No (or transparent only) | Yes (802.1Q) |
| QoS control | Fixed or none | Configurable queues, DSCP/PCP mapping |
| Multicast (IGMP snooping) | Usually no, so multicast is flooded | Yes |
| Redundancy (RSTP, MRP, DLR) | No | Yes |
| Loop protection | None | Yes (spanning tree, ring protocols) |
| Diagnostics | LEDs (some with relay alarm) | Port statistics, SNMP, syslog, mirroring |
| Topology detection (LLDP) | Usually not supported | Supported |
| Security features | None | Port security, ACLs, 802.1X, secure management |
| Time synchronization (PTP) | Generally none (adds unmanaged delay) | Optional transparent or boundary clock |
| Scalability | Small networks | Small to plant-wide |
| Failure visibility | Low | High |
| Suitability for real-time control | Limited | Recommended |
| Suitability for cybersecurity zones | Poor | Good |

### Decision Guidance

```mermaid
flowchart TD
    A[Start: network requirement] --> B{Real-time or multicast I/O traffic?}
    B -- Yes --> M1[Managed switch]
    B -- No --> C{Redundancy or ring topology needed?}
    C -- Yes --> M1
    C -- No --> D{VLAN segmentation or security controls required?}
    D -- Yes --> M1
    D -- No --> E{Need diagnostics, SNMP, or topology detection?}
    E -- Yes --> M1
    E -- No --> F{Small isolated non-critical network?}
    F -- Yes --> U[Unmanaged switch acceptable]
    F -- No --> M1
```

**Choose managed switches when:**

- The network carries PROFINET, EtherNet/IP, EtherCAT-adjacent, or other real-time or multicast traffic at scale.
- Ring or other redundant topologies are used.
- Traffic must be segmented (control, safety, vision, IT, engineering).
- The plant follows IEC 62443 or has cybersecurity requirements.
- Fast troubleshooting and remote visibility matter (downtime is costly).
- The switch connects to plant or IT networks.

**Unmanaged switches may be acceptable when:**

- A small, isolated network has only a few devices and a single controller.
- Traffic is light, non-critical, and unicast.
- There is no need for redundancy, security segmentation, or monitoring.
- Cost and simplicity dominate, and the vendor's protocol documentation permits unmanaged switching.

Always check the protocol vendor's guidance: for example, PROFINET recommends switches that support the required real-time and LLDP features, and for CC-B and above, SNMP and LLDP are required, which unmanaged switches generally cannot provide. Some vendors explicitly state that unmanaged switches are not supported for certain classes or IRT.

### Mixing Managed and Unmanaged Switches

Mixed designs occur, especially in retrofits. Risks and mitigations:

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Unmanaged switch downstream of a managed switch | Multicast and broadcast flood across the unmanaged segment; VLAN tags may be mishandled | Keep the unmanaged segment small and single-VLAN; place it on an access port with the correct VLAN |
| Unmanaged switch inside a ring | Cannot participate in MRP/DLR/RSTP, so a loop or broken redundancy results | Never place unmanaged switches inside a redundant ring |
| Accidental loop through an unmanaged switch | Broadcast storm | Enable loop protection or BPDU guard on managed access ports (model dependent), and label cabling |
| Loss of diagnostics visibility beyond the unmanaged switch | Faults appear as vague device dropouts | Document and limit use; add per-device diagnostics |
| PTP/IRT timing degradation | Extra unmeasured delay and jitter | Do not put unmanaged switches in timing-critical paths |
| Security gap | Unauthenticated physical access to the segment | Restrict physical access, and use port security on the upstream managed port |

### Selection Criteria for Industrial Switches

| Category | Considerations |
| --- | --- |
| **Ports and speed** | Number of copper ports, 10/100/1000 Mbit/s, SFP or fiber uplinks, PoE if needed |
| **Environmental** | Operating temperature (for example -40 to +75 °C variants), humidity, vibration and shock, conformal coating, hazardous-area approvals (ATEX, IECEx, UL Class I Div 2) |
| **Protection and mounting** | IP20 DIN-rail in cabinets; IP65/67 with M12 connectors for field mounting |
| **Power** | 24 V DC nominal (commonly wide range, for example 9.6-60 V DC), redundant inputs, reverse-polarity protection, and alarm relay |
| **Protocol support** | PROFINET conformance class, EtherNet/IP support (IGMP, DLR), MRP manager/client, RSTP, HSR/PRP |
| **Real-time features** | QoS queues, low latency, IEEE 1588 transparent clock, TSN capabilities (802.1AS, 802.1Qbv, 802.1CB) where needed [Inference: TSN feature availability varies widely by model] |
| **Management** | Web, CLI, SNMP, engineering-tool profiles, configuration backup and restore, zero-touch replacement (for example configuration on a removable memory card) |
| **Security** | Secure boot, signed firmware, hardened management, role-based access, IEC 62443-4-2 certification for components |
| **Certifications** | CE, UL, marine or railway approvals where applicable, protocol conformance certificates (PI, ODVA) |
| **Lifecycle and support** | Vendor firmware update policy, spare part availability, product lifecycle notices |
| **MAC table size and switching capacity** | Adequate for the number of devices and aggregate bandwidth (non-blocking backplane) |

### Configuration Examples

#### Example 1: Basic Managed Switch Hardening and VLAN Setup (Generic Syntax)

```text
! Illustrative, vendor-neutral syntax; commands differ per manufacturer
hostname CELL1-SW01

! Management security
ip ssh enable
ip http disable
snmp-server version 3
snmp-server user monitor auth sha priv aes

! VLANs
vlan 10  name CONTROL
vlan 20  name VISION
vlan 99  name MANAGEMENT

! Access ports
interface port1        ! PLC
  switchport mode access
  switchport access vlan 10
interface port2        ! Camera
  switchport mode access
  switchport access vlan 20

! Trunk uplink
interface uplink1
  switchport mode trunk
  switchport trunk allowed vlan 10,20,99

! Multicast
igmp snooping enable
igmp snooping vlan 10 querier enable

! Unused ports
interface range port6-port8
  shutdown
```

The syntax above is illustrative only. Use the manufacturer's tool or manual, and consider PROFINET, EtherNet/IP, or vendor-supplied profiles for standardized parameters.

#### Example 2: QoS Mapping (Conceptual)

| Traffic Class | PCP Value | Egress Queue | Scheduling |
| --- | --- | --- | --- |
| PTP / time sync | 7 | Queue 7 | Strict priority |
| PROFINET RT | 6 | Queue 6 | Strict priority |
| EtherNet/IP scheduled I/O (DSCP high) | 4-5 | Queue 4-5 | Weighted |
| SCADA, explicit messaging | 3 | Queue 3 | Weighted |
| Engineering, HTTP, file transfers | 0-1 | Queue 0-1 | Best effort |

Values are illustrative; apply the protocol vendor's recommended mapping.

### Worked Example: Sizing and Choosing

**Situation:** A packaging machine has 1 PLC, 10 PROFINET remote I/O blocks with embedded 2-port switches, 3 drives, 1 HMI, and a vision camera (100 Mbit/s stream). A plant network connection is required, and the machine must survive a single cable break.

**Analysis:**

1. **Redundancy needed** (single-fault tolerance) leads to a ring with MRP, and unmanaged switches cannot participate in the ring.
2. **Vision camera bandwidth** would compete with control traffic, so put it in a separate VLAN, ideally on a separate port with rate limiting.
3. **Plant network link** requires segmentation and access control, which calls for a managed switch or firewall at the boundary.
4. **PROFINET topology detection** (LLDP) supports automatic device replacement, which needs LLDP-capable devices.

**Bandwidth check** for the camera uplink share: with the camera streaming about 80 Mbit/s on a 100 Mbit/s link, utilization is

$$U = \frac{80}{100} \times 100\% = 80\%$$

which exceeds typical design targets for sustained load (commonly 30-50 percent on shared links [Inference: guideline, not a fixed limit]). Options are to move the camera to a dedicated gigabit uplink or to reduce the stream bitrate.

**Result:** A managed switch at the PLC end acting as the ring boundary and VLAN separator, gigabit uplinks for the vision VLAN, and an MRP ring closed through the PLC's ring ports or the managed switch. An unmanaged switch is not used inside the machine network.

### Commissioning and Lifecycle Practices

For managed switches:

1. **Baseline configuration:** Apply a standard template (hostname, management VLAN, secure protocols, NTP, syslog, SNMPv3, disabled unused ports).
2. **Change default credentials** and disable unused services before connecting to the network.
3. **Back up the configuration** off-device, and record firmware versions.
4. **Verify redundancy behavior:** Pull cables and power down nodes to measure recovery time, and compare with connection watchdog times.
5. **Test multicast behavior:** Confirm IGMP snooping and querier operation with a capture.
6. **Enable monitoring:** Configure SNMP traps or polling and alarm relay wiring.
7. **Document** IP addresses, VLANs, port assignments, and ring roles.
8. **Plan updates:** Apply firmware updates through a controlled, tested process.

For unmanaged switches:

1. Label ports and record which devices they connect.
2. Provide reliable 24 V DC supply and consider the alarm relay if available.
3. Keep them out of redundant rings, timing-critical paths, and segments that need segmentation.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Network slow or unstable after adding an unmanaged switch | Multicast flooding or a loop | Replace with managed switch or isolate; check for loops |
| Broadcast storm | Physical loop with no loop protection | Remove the redundant cable, then configure RSTP/MRP correctly |
| Devices lose real-time connection during ring reconfiguration | Watchdog shorter than recovery time | Increase watchdog time or use a faster redundancy protocol |
| Multicast I/O lost after switch replacement | IGMP snooping or querier missing | Enable snooping and configure one querier per VLAN |
| Device unreachable through a trunk | VLAN not allowed on trunk or wrong native VLAN | Verify VLAN membership on both ends |
| Intermittent errors on one port | Cable fault, EMI, speed/duplex mismatch | Read port error counters (CRC, alignment), check cable, use auto-negotiation on both sides |
| Cannot access switch management | Wrong management VLAN, ACL, or credentials | Use the serial console or factory-reset procedure per vendor guidance |
| PROFINET topology shows mismatch | LLDP disabled or not forwarded | Enable LLDP, and avoid unmanaged devices between neighbors |
| Configuration lost after replacement | No backup or restore process | Use configuration backup, removable memory, or auto-restore features |

**Diagnostic checks:**

- Link LEDs and negotiated speed and duplex.
- Port counters: CRC errors point to cable or EMI problems, and dropped frames indicate congestion.
- MAC address table to locate a device physically.
- Port mirroring plus Wireshark to inspect traffic.
- Ring manager status (closed or open) to detect a first fault.

Behavior varies by vendor, firmware, and installation; consult manufacturer documentation.

### Cost and Total Cost of Ownership

| Cost Element | Unmanaged | Managed |
| --- | --- | --- |
| Purchase price | Low | Higher |
| Engineering and configuration | Negligible | Ongoing |
| Commissioning time | Short | Longer |
| Troubleshooting time | Longer (low visibility) | Shorter |
| Downtime risk | Higher for critical systems | Lower with redundancy and monitoring |
| Cybersecurity risk mitigation | Minimal | Substantial |
| Firmware/patch management | Not applicable | Required |
| Training | Minimal | Required |

Over the plant's lifetime, avoided downtime and faster diagnostics usually outweigh the higher purchase price for critical applications, though for small non-critical machines the unmanaged option can be the rational choice.

### Best Practices Summary

- Default to **managed** switches for control networks carrying real-time or multicast traffic, and for anything connected to plant or IT networks.
- Never place **unmanaged** switches in redundant rings or timing-critical paths.
- Use **VLANs** to separate control, vision, engineering, and IT traffic.
- Enable **IGMP snooping with a querier** wherever multicast I/O is used.
- Apply **QoS** according to the protocol vendor's recommendation.
- **Harden management**: change default credentials, use SSH/HTTPS/SNMPv3, disable unused ports and services.
- **Back up configurations** and document topology and roles.
- **Monitor** switch status (SNMP, syslog, or PLC diagnostics) to detect first faults promptly.
- **Test failure scenarios** before production start.
- Choose **industrial-grade** hardware rated for the environment and certified for the protocols used.

### Conclusion

Unmanaged and managed industrial switches share the same basic forwarding function, but managed switches add the control plane needed for segmentation, prioritization, multicast handling, redundancy, diagnostics, and security. Unmanaged switches remain a valid choice for small, isolated, non-critical networks where simplicity and cost matter most. For PLC networks with real-time traffic, ring redundancy, cybersecurity requirements, or plant connectivity, managed switches are the standard choice, and mixing in unmanaged devices should be limited and deliberate. Final selection should follow the protocol vendor's requirements, be validated by testing, and be documented for maintenance.

**Related Topics**

- VLAN configuration and 802.1Q trunking
- IGMP snooping and multicast management for EtherNet/IP
- Redundancy protocols (RSTP, MRP, DLR, HSR, PRP)
- Quality of Service (802.1p, DSCP) for industrial traffic
- Port security, 802.1X, and ACLs in OT networks
- SNMP, LLDP, and network monitoring for automation
- IEC 62443 zones and conduits, and industrial DMZ design
- Time synchronization (IEEE 1588 PTP) and transparent clocks
- Industrial firewalls and routers
- Wireshark analysis with port mirroring