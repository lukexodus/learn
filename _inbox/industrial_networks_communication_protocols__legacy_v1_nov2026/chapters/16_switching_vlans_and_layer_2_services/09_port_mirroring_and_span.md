## Port Mirroring and SPAN

### Overview

**Port mirroring** is a switch feature that copies frames seen on one or more **source** ports, VLANs, or interfaces to a **destination** (monitor) port, where a network analyzer, intrusion detection system (IDS), or recording device receives the copies. The original traffic is forwarded normally. The mirrored copy is an extra, best-effort duplicate.

**SPAN (Switched Port Analyzer)** is Cisco's name for port mirroring. Other vendors use different names for the same concept: **Port Mirroring** (HPE/Aruba, Juniper, Huawei, many industrial vendors), **Monitor Session** (Cisco IOS and others), **Mirror Port**, or **Roving Analysis Port** (older 3Com/HP). Variants include **RSPAN** (Remote SPAN, which carries mirrored traffic across a dedicated VLAN) and **ERSPAN** (Encapsulated Remote SPAN, which carries mirrored traffic inside GRE tunnels over routed IP).

Port mirroring is needed because a modern switch forwards unicast frames only to the port where the destination MAC address was learned. A device plugged into an unused switch port therefore sees only broadcast, multicast, and unknown unicast traffic, not the conversation between a PLC and an HMI. Mirroring (or a physical network tap) is how engineers observe that conversation.

**Key Points**

- Mirroring is a diagnostic and monitoring tool for commissioning, troubleshooting, protocol analysis, and passive security monitoring.
- The mirror is **best effort**. If the destination port is oversubscribed, the switch drops mirrored copies, and the production traffic is generally not affected (behavior varies by platform).
- Mirrored traffic is **not** guaranteed to be a lossless or timing-accurate copy, so mirroring is unsuitable for precise latency measurement. Hardware taps or timestamping NICs are preferred for that purpose.
- Terminology, defaults, and command syntax are vendor-specific. The behavior is not defined by an IEEE standard for general bridges.

### Why Port Mirroring Matters in Industrial Networks

| Use Case | Description |
| --- | --- |
| **Protocol troubleshooting** | Capture PROFINET, EtherNet/IP, Modbus TCP, or OPC UA exchanges to find connection failures, retries, and malformed frames |
| **Commissioning** | Verify that devices send expected frames, VLAN tags, and priority values (PCP/DSCP) |
| **Industrial IDS / OT monitoring** | Feed passive monitoring platforms (such as asset-discovery and anomaly-detection systems) without placing them in the control path |
| **Forensics and recording** | Record traffic around a fault to analyze it after the event |
| **Performance baselining** | Measure bandwidth use, multicast load, and top talkers |
| **Validation of segmentation** | Confirm that traffic does not cross a VLAN or zone boundary unexpectedly |

Passive monitoring through mirror ports fits OT environments well, because the monitoring device never injects traffic into the control network, which reduces the risk of disturbing real-time communication.

### Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Source port (monitored port)** | A port whose traffic is copied |
| **Source VLAN** | A VLAN whose traffic, across all ports in it, is copied (support varies) |
| **Destination port (monitor port)** | The port that receives the copies and is attached to the analyzer |
| **Ingress / RX** | Frames received by the switch on the source port |
| **Egress / TX** | Frames transmitted by the switch out of the source port |
| **Both** | Ingress and egress copied |
| **Session** | A configured mapping of sources to a destination. Platforms support a limited number of sessions |
| **Reflector port** | A port used internally by some RSPAN implementations to loop the mirrored traffic into the RSPAN VLAN |
| **Mirror to CPU** | A feature on some switches that mirrors traffic to the control CPU or to a local capture buffer |

### How Mirroring Works

```mermaid
flowchart LR
    PLC["PLC (source port 1)"] -->|"Production traffic"| SW["Managed Switch"]
    SW -->|"Normal forwarding"| HMI["HMI (port 2)"]
    SW -.->|"Mirrored copy (RX and TX of port 1)"| ANA["Analyzer / IDS (destination port 8)"]
```

1. The switch is configured with a mirror session that lists the source(s) and the destination.
2. For each frame that matches the session (by direction, port, or VLAN), the forwarding hardware creates a copy.
3. The copy is queued on the destination port. The original frame continues through normal forwarding.
4. The analyzer receives the copy. Depending on configuration, the destination port may stop participating in normal switching (it becomes a monitor-only port).

The mirroring decision is made in the switch ASIC on most managed hardware, so it typically runs at line rate without CPU involvement. Software-based mirroring (on low-end or virtual switches) can consume CPU. [Inference: the impact depends on the implementation and load.]

### Oversubscription

The destination port has a finite rate. If the sum of mirrored traffic exceeds that rate, frames are dropped from the mirror.

Let $R_{dest}$ be the destination port rate and $R_{i}$ the traffic rate of each mirrored source direction. The mirror is lossless only while:

$$\sum_{i} R_i \le R_{dest}$$

For example, mirroring both directions of a fully loaded 1 Gbit/s full-duplex port generates up to $2 \times 1\ \text{Gbit/s} = 2\ \text{Gbit/s}$ of copies. That cannot fit a 1 Gbit/s destination port, so the analyzer will miss frames during peak load.

| Source Configuration | Worst-Case Mirrored Rate | Minimum Destination |
| --- | --- | --- |
| One 100 Mbit/s port, RX only | 100 Mbit/s | 100 Mbit/s |
| One 100 Mbit/s port, RX and TX | 200 Mbit/s | 1 Gbit/s |
| Four 100 Mbit/s ports, RX and TX | 800 Mbit/s | 1 Gbit/s |
| One 1 Gbit/s port, RX and TX | 2 Gbit/s | 10 Gbit/s (or accept loss) |
| Entire VLAN with many ports | Sum of all member traffic | Depends on actual load |

**Key Points**

- Use a destination port at least as fast as the aggregate mirrored traffic, or accept that bursts will be dropped.
- Apply filters (by VLAN, by direction, or by ACL where supported) to reduce the mirrored volume.
- Mirror only the traffic that is actually needed. Mirroring a core uplink in both directions often exceeds the destination capacity.

### Types of Mirroring

#### Local SPAN (Port-to-Port)

The source and destination ports are on the **same switch**. This is the most common form and is supported by almost all managed switches, including most industrial models.

#### VLAN-Based Mirroring

All traffic in one or more VLANs is mirrored. This is useful for monitoring a whole production cell, but the copied volume can be large, and the same frame may be copied once per ingress and egress port it crosses (platform-dependent).

#### Flow-Based or ACL-Based Mirroring

Only traffic that matches an access control list (by MAC, IP, protocol, or TCP/UDP port) is mirrored. This reduces load on the analyzer and is useful for focusing on a single protocol such as PROFINET (EtherType `0x8892`) or Modbus TCP (TCP port 502). Support varies by platform.

#### Remote SPAN (RSPAN)

Mirrored frames from source ports on one switch are placed into a dedicated **RSPAN VLAN** and carried across trunk links to another switch, where a destination port delivers them to the analyzer.

```mermaid
flowchart LR
    SRC["Source Switch (source ports)"] -->|"Mirrored frames in RSPAN VLAN 999 over trunk"| MID["Intermediate Switch (trunk carries VLAN 999)"]
    MID --> DST["Destination Switch (RSPAN destination port)"]
    DST --> ANA["Analyzer"]
```

| RSPAN Consideration | Detail |
| --- | --- |
| RSPAN VLAN | A dedicated VLAN with MAC learning disabled (on supporting platforms), used only for mirrored traffic |
| Trunk bandwidth | Mirrored traffic competes with production traffic on inter-switch trunks. Heavy mirroring can congest the trunk |
| Intermediate switches | Must carry the RSPAN VLAN on trunks and support RSPAN |
| Interoperability | RSPAN is largely Cisco-specific, and other vendors have similar but not always compatible mechanisms |

#### Encapsulated Remote SPAN (ERSPAN)

ERSPAN wraps mirrored frames in **GRE** and sends them over IP to a remote collector, which allows mirroring across routed networks. Platform support is mainly in higher-end Cisco, Arista, and similar switches and routers. It is rarely available on industrial-grade Layer 2 switches. ERSPAN adds header overhead and traffic that crosses the routed network, so the IP path must have capacity for it.

#### Other Remote Forms

| Mechanism | Description |
| --- | --- |
| **Remote port mirroring with VLAN tag (vendor-specific)** | Mirrored frames sent to a remote device on a designated VLAN, similar to RSPAN |
| **Mirror to a tunnel or sFlow/IPFIX** | Sampling-based export (sFlow, IPFIX/NetFlow) provides statistics rather than full copies, and scales better for large networks |
| **Virtual switch mirroring** | Hypervisor switches (for example Open vSwitch, VMware vDS) support mirroring of virtual ports to a monitoring VM |

### What Gets Mirrored: Direction and Frame Content

| Aspect | Typical Behavior (platform-dependent) |
| --- | --- |
| **Ingress (RX)** | Frame as received, including the VLAN tag as it arrived. Errored frames (CRC errors, runts, oversize) are normally dropped by the switch before mirroring, so they are not seen |
| **Egress (TX)** | Frame as transmitted on the source port, which may differ from the ingress frame. For example, the VLAN tag may be added or removed depending on the port's tagging configuration |
| **Layer 2 control frames** | BPDUs, LLDP, and LACPDUs may or may not be mirrored, depending on the platform and configuration. Some platforms exclude them by default |
| **VLAN tags on destination** | The destination port may send mirrored frames tagged or untagged. Some platforms offer an option to retain the original tag or to encapsulate with a specific tag |
| **Frame ordering and timing** | The relative timing of mirrored frames can differ from the original, and egress and ingress copies from different ports may be interleaved in an order that differs from wire order |
| **Duplicates** | A frame may appear twice when mirroring both the ingress port and the egress port of the same flow (for example, a frame entering on port 1 and leaving on port 2 when both are sources) |

**Key Points**

- Physical-layer errors are generally not mirrored. If the goal is to investigate CRC errors, runts, or jabber, use a hardware network tap or an analyzer attached directly to the link.
- A mirrored capture is a view from the **switch's** perspective. It may not show exactly what is on the wire at the source device.
- When capturing, enable options on the analyzer NIC to accept all frames (promiscuous mode) and disable VLAN tag stripping offload if tags need to be preserved.

### Destination Port Behavior

| Behavior | Detail |
| --- | --- |
| **Monitor-only** | On most platforms, the destination port stops participating in normal switching. It does not forward received frames and generally does not learn MAC addresses |
| **Ingress on the destination port** | Many platforms discard frames received on the destination port. Some allow ingress forwarding as an option (useful for IDS appliances that need to send reset packets or for a single-cable management and capture setup, with risk of loops) |
| **No spanning tree** | The destination port usually does not take part in spanning tree. Connecting it to another switch can create a loop if ingress forwarding is enabled |
| **Link settings** | Speed and duplex should be set explicitly if autonegotiation causes problems on the analyzer link |
| **Rate** | The destination port cannot exceed its link rate. See the oversubscription discussion |

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Cisco-Style CLI Illustration (Local SPAN)

```text
! Mirror both directions of Gi1/0/1 to Gi1/0/8
monitor session 1 source interface GigabitEthernet1/0/1 both
monitor session 1 destination interface GigabitEthernet1/0/8

! Mirror only received traffic from several ports
monitor session 2 source interface GigabitEthernet1/0/2 - 4 rx
monitor session 2 destination interface GigabitEthernet1/0/9

! Mirror a VLAN
monitor session 3 source vlan 10 rx
monitor session 3 destination interface GigabitEthernet1/0/10

! Filter the session to specific VLANs on a trunk source
monitor session 1 filter vlan 10,20

! Verify
show monitor session 1
show monitor session all
```

**Output** (illustrative, abbreviated):

```text
Session 1
---------
Type                   : Local Session
Source Ports           :
    Both               : Gi1/0/1
Destination Ports      : Gi1/0/8
    Encapsulation      : Native
          Ingress      : Disabled
```

#### Cisco-Style CLI Illustration (RSPAN)

```text
! On all switches in the path
vlan 999
 remote-span

! On the source switch
monitor session 1 source interface GigabitEthernet1/0/1 both
monitor session 1 destination remote vlan 999

! On the destination switch
monitor session 1 source remote vlan 999
monitor session 1 destination interface GigabitEthernet1/0/8
```

#### Other Vendor Styles (Illustration of Intent)

```text
! HPE/Aruba-style
mirror-port 8
interface 1 monitor all

! Juniper-style (analyzer)
set forwarding-options analyzer ANALYZER1 input ingress interface ge-0/0/1
set forwarding-options analyzer ANALYZER1 input egress interface ge-0/0/1
set forwarding-options analyzer ANALYZER1 output interface ge-0/0/8

! Generic industrial managed switch (web or CLI parameters)
port mirroring: enabled
source ports:   1/1, 1/2
direction:      both
destination:    1/8
```

#### Linux Bridge: Mirroring with `tc`

A Linux bridge or host with multiple interfaces can mirror traffic using traffic control (`tc`) with the `mirred` action.

```bash
# Mirror ingress traffic on eth0 to eth2 (the monitor interface)
tc qdisc add dev eth0 handle ffff: ingress
tc filter add dev eth0 parent ffff: protocol all u32 match u32 0 0 \
    action mirred egress mirror dev eth2

# Mirror egress traffic on eth0 to eth2
tc qdisc add dev eth0 handle 1: root prio
tc filter add dev eth0 parent 1: protocol all u32 match u32 0 0 \
    action mirred egress mirror dev eth2

# Inspect and remove
tc filter show dev eth0 parent ffff:
tc qdisc del dev eth0 ingress
tc qdisc del dev eth0 root
```

#### Open vSwitch Mirroring

```bash
# Mirror all traffic on ports eth0 and eth1 to port eth2
ovs-vsctl -- set bridge br0 mirrors=@m \
  -- --id=@src0 get Port eth0 \
  -- --id=@src1 get Port eth1 \
  -- --id=@dst  get Port eth2 \
  -- --id=@m create Mirror name=mirror0 \
       select-src-port=@src0,@src1 select-dst-port=@src0,@src1 output-port=@dst

# Remove
ovs-vsctl clear Bridge br0 mirrors
```

### Capturing Mirrored Traffic

#### tcpdump

```bash
# Capture on the analyzer interface, include link-layer headers and VLAN tags
sudo tcpdump -nn -e -i eth1 -w capture.pcap

# Capture only PROFINET frames (EtherType 0x8892)
sudo tcpdump -nn -e -i eth1 ether proto 0x8892

# Capture Modbus TCP
sudo tcpdump -nn -i eth1 tcp port 502

# Capture EtherNet/IP explicit (TCP 44818) and implicit I/O (UDP 2222)
sudo tcpdump -nn -i eth1 'tcp port 44818 or udp port 2222'
```

#### Wireshark and tshark Filters

| Goal | Display Filter |
| --- | --- |
| PROFINET | `pn_rt` or `eth.type == 0x8892` |
| EtherNet/IP | `enip` or `cip` |
| Modbus TCP | `mbtcp` |
| VLAN 10 only | `vlan.id == 10` |
| PCP value 6 | `vlan.priority == 6` |
| Retransmissions | `tcp.analysis.retransmission` |

#### Analyzer Host Preparation

```bash
# Put the capture NIC into promiscuous mode
sudo ip link set eth1 promisc on

# Disable offloads that can alter captured frames (support depends on the driver)
sudo ethtool -K eth1 rxvlan off gro off lro off

# Increase the receive ring buffer to reduce drops during bursts
sudo ethtool -G eth1 rx 4096

# Check for drops at the NIC and kernel level
ip -s link show eth1
```

**Key Points**

- Receive offloads (GRO/LRO) merge frames, so a capture may show frames larger than the link MTU. Disable them for accurate analysis.
- Disable VLAN tag stripping (`rxvlan off`) when the VLAN or PCP information must appear in the capture.
- Prefer a dedicated capture NIC with no IP address and no other services, to avoid the host responding to or generating traffic on the monitor segment.

### Mirroring Versus Network Taps

| Aspect | Port Mirroring (SPAN) | Network TAP |
| --- | --- | --- |
| Hardware | Switch feature, no additional device | Dedicated inline device (passive optical or active copper) |
| Cost | No extra cost | Extra hardware cost |
| Physical errors | Not visible (switch discards bad frames) | Visible, because the tap copies the wire signal |
| Timing accuracy | Low, since the copy is queued and may be delayed or reordered | High, near wire-accurate |
| Packet loss under load | Possible when the destination is oversubscribed | Low, depending on the monitor ports and aggregation |
| Impact on production link | None to minimal, but adds load on the switch | A powered copper tap requires a bypass mechanism, and installation interrupts the link briefly |
| Flexibility | Reconfigurable remotely | Fixed at the point of installation |
| Use case | General troubleshooting, IDS, commissioning | Forensic-grade capture, latency measurement, error analysis |

In industrial networks, a hybrid approach is common: SPAN for convenience and flexibility, and taps at critical links (such as between controller and I/O network, or at plant-to-enterprise boundaries) where accurate, permanent visibility is required.

### Industrial Protocol Considerations

| Protocol | Mirroring Consideration |
| --- | --- |
| **PROFINET RT / IRT** | RT frames are Layer 2 (EtherType `0x8892`) with cyclic transmission, often at 1 ms or less. Mirroring a busy controller port can produce high rates. IRT (Isochronous RT) uses scheduled time slots that a standard mirror will not preserve |
| **EtherNet/IP (CIP)** | Implicit I/O is UDP multicast (port 2222) and can generate large multicast volumes. Without IGMP snooping, mirrored multicast can overwhelm the destination |
| **Modbus TCP** | Low volume and easy to capture, TCP port 502 |
| **EtherCAT** | Frames pass through devices in a ring or line with on-the-fly processing. A switch mirror generally does not apply, so a dedicated EtherCAT-capable tap or specialized hardware is used |
| **OPC UA / MQTT** | Often encrypted (TLS). Mirrored traffic shows metadata and sizes but not the payload |
| **PTP (IEEE 1588 / 802.1AS)** | Timing frames captured through a mirror lose their wire-accurate timing, so a mirror cannot validate PTP accuracy. Use hardware timestamping |
| **TSN streams** | Mirroring adds load to queues and can interact with scheduled traffic. Check whether the platform treats mirrored traffic outside the scheduled windows |

### Operational and Security Considerations

#### Impact on the Switch

- Mirroring consumes switch resources (ASIC replication, buffer memory, and sometimes CPU). On heavily loaded switches, extensive mirroring can influence performance. [Inference: the degree of impact depends on the platform and traffic.]
- Platforms limit the number of concurrent sessions, number of sources, and which directions or types are supported. Check the datasheet.
- Mirrored traffic placed on a trunk (RSPAN) adds load to inter-switch links and can compete with production traffic.

#### Security Risks

| Risk | Mitigation |
| --- | --- |
| **Unauthorized monitoring** | Restrict management access, use role-based access control, and log configuration changes |
| **Exposure of sensitive data** | Mirrored traffic can contain credentials and process data. Protect the capture host and stored captures |
| **Rogue destination port** | A mirror session pointing at an unexpected port exposes traffic. Audit sessions regularly |
| **Loop via destination port** | A destination port connected to another switch with ingress enabled can cause loops. Keep monitor ports on dedicated analyzers and consider BPDU Guard-style protection where available |
| **Analyzer host compromise** | Isolate the analyzer, keep it patched, and avoid giving it routable access to the control network |
| **Persistent forgotten sessions** | Remove mirror sessions after troubleshooting, because they quietly consume resources and broaden exposure |

#### Operational Practices

1. **Document every mirror session** with its purpose, owner, source, destination, and planned removal date.
2. **Use the narrowest scope** that answers the question (single port, specific direction, filtered VLAN or ACL).
3. **Reserve a labeled monitor port** on critical switches so that engineers do not need to reconfigure production ports during an incident.
4. **Verify capture integrity** by checking the analyzer interface drop counters and, where available, the switch's mirror drop statistics.
5. **Time-synchronize the analyzer** (NTP or PTP) so captures can be correlated with logs and other devices.
6. **Handle captures as sensitive data** with controlled storage, retention rules, and secure deletion.
7. **Test in a maintenance window** where possible, particularly when RSPAN or ERSPAN adds load to production trunks.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Analyzer sees no frames | Session not active, wrong source or destination, source port has no traffic, or destination port is down | Check `show monitor session`, link status of the destination port, and traffic counters on the source |
| Only broadcast and multicast frames appear | Analyzer connected to a normal access port instead of a mirror destination | Reconfigure the port as a mirror destination |
| Missing frames in capture | Destination oversubscribed, analyzer NIC or kernel dropping, or capture filter too narrow | Use a faster destination, reduce the sources, check NIC and kernel drop counters, and adjust filters |
| Duplicate frames | Both ingress and egress ports of the same flow are mirrored, or both directions of a trunk are mirrored | Mirror only one direction or deduplicate in the analyzer (for example Wireshark's `editcap -d`) |
| VLAN tags missing in capture | NIC stripped tags, or the destination port sends untagged frames | Disable `rxvlan` offload and configure the destination port to retain tags if supported |
| Frames larger than MTU in capture | GRO/LRO or other receive offloads | Disable offloads on the capture interface |
| CRC errors not visible | Switch drops errored frames before mirroring | Use a hardware tap or capture at the endpoint |
| Network instability after enabling mirroring | Destination port connected to another switch with ingress enabled (loop), or RSPAN VLAN not isolated | Disable ingress on the destination, connect only to an analyzer, and verify the RSPAN VLAN configuration |
| Cannot configure a mirror session | Platform limit on sessions, or a port already used in another session or in a LAG | Check platform limits and remove conflicting sessions |
| Mirrored LAG traffic incomplete | Mirror source set to one member of a LAG, which carries only part of the flows | Mirror all members of the LAG or mirror the logical interface where supported |

### Design Checklist

1. Define the monitoring goal before choosing between SPAN, RSTP-aware taps, flow export, or endpoint capture.
2. Choose the narrowest source scope (port, direction, VLAN, or ACL) that satisfies the goal.
3. Size the destination port for the worst-case mirrored rate, or accept and monitor drops.
4. Dedicate and label a monitor port, and keep it administratively disabled when not in use.
5. Prefer hardware taps for timing-sensitive, error-sensitive, or permanent monitoring.
6. Account for LAG members, VLAN tagging, and the egress frame format when interpreting captures.
7. Avoid RSPAN or ERSPAN over congested links, and size the transport for the mirrored traffic.
8. Protect the analyzer, the capture files, and the management access that configures sessions.
9. Remove temporary sessions after use and audit active sessions periodically.
10. Validate behavior on the actual hardware and firmware, since details differ across vendors and models.

**Conclusion**

Port mirroring provides non-intrusive visibility into switched industrial networks by copying selected traffic to an analyzer port. Its strengths are flexibility, zero additional hardware, and passive operation suited to OT monitoring. Its limits shape correct use: copies are best effort, oversubscription causes loss, physical-layer errors and precise timing are not preserved, and remote forms such as RSPAN and ERSPAN add load to production links. Effective deployments combine narrowly scoped sessions, properly sized destination ports, careful analyzer preparation, documented and audited configurations, and hardware taps where accuracy matters. Because implementation details vary by vendor, model, and firmware, validate behavior during commissioning.

**Related Topics**

- Network TAPs: passive optical, active copper, and aggregation taps
- RSPAN and ERSPAN configuration and design
- sFlow, NetFlow, and IPFIX for sampled traffic visibility
- Industrial IDS and passive OT asset discovery
- Wireshark dissectors for PROFINET, EtherNet/IP, Modbus TCP, and OPC UA
- Hardware timestamping and PTP-based capture synchronization
- IGMP snooping and multicast traffic control for EtherNet/IP and PROFINET
- Link aggregation and its effect on mirroring and monitoring
- Layer 2 security hardening: port security, BPDU Guard, and management access control
- Network baselining and long-term traffic recording