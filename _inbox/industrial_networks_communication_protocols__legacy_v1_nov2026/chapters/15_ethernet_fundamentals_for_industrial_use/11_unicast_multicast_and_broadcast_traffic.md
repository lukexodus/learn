## Unicast, Multicast, and Broadcast Traffic


### Overview

Ethernet delivers frames using three addressing modes: unicast (one destination), multicast (a group of destinations), and broadcast (all stations in a broadcast domain). The mode is determined by the destination MAC address in the frame header, and it governs how switches forward frames, how much load end devices carry, and how efficiently industrial protocols can distribute cyclic data.

Industrial networks use all three modes heavily:

- **Unicast:** controller-to-device parameterization, Modbus TCP, OPC UA client/server sessions, and explicit messaging.
- **Multicast:** cyclic I/O distribution (EtherNet/IP implicit messaging), IEC 61850 GOOSE and Sampled Values, PTP time synchronization, and discovery protocols.
- **Broadcast:** ARP, DHCP discovery, and device discovery (for example, some engineering-tool scans).

**Key Points**

- The least-significant bit of the first octet of the destination MAC (the Individual/Group, or I/G, bit) distinguishes unicast (0) from group addresses (1).
- Broadcast is the all-ones MAC address `ff:ff:ff:ff:ff:ff`. It is a special case of multicast that every station accepts.
- A switch floods broadcast frames, unknown-unicast frames, and (by default) multicast frames out of every port in the VLAN except the ingress port.
- Unmanaged multicast flooding is one of the most common causes of unexplained load and performance problems in industrial networks.
- Multicast filtering (IGMP snooping, MLD snooping, static MAC filters, or VLAN design) is required to contain multicast traffic.

### Ethernet Address Structure

A MAC address is 48 bits (6 octets). The first octet carries two flag bits in its two least-significant positions.

| Bit (first octet) | Name | Value 0 | Value 1 |
| --- | --- | --- | --- |
| Bit 0 (LSB, transmitted first) | I/G (Individual/Group) | Individual (unicast) | Group (multicast or broadcast) |
| Bit 1 | U/L (Universal/Local) | Universally administered (vendor OUI) | Locally administered |

Ethernet transmits each octet least-significant bit first, so the I/G bit is the first bit on the wire. This allows a receiver to identify group addresses almost immediately.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-labelledby="ma_t ma_d">
<title id="ma_t">Ethernet MAC Address Flag Bits (svg_diagram)</title>
<desc id="ma_d">The first octet of a MAC address with the I/G bit as bit 0 and the U/L bit as bit 1, followed by the remaining five octets.</desc>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ethernet MAC Address Flag Bits (svg_diagram)</text>
<text x="40" y="56" font-family="Arial, sans-serif" font-size="12" fill="#333333">First octet (bit 7 ... bit 0)</text>
<rect x="40" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="65" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b7</text>
<rect x="90" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="115" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b6</text>
<rect x="140" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="165" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b5</text>
<rect x="190" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="215" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b4</text>
<rect x="240" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="265" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b3</text>
<rect x="290" y="66" width="50" height="40" fill="#eeeeee" stroke="#555555" />
<text x="315" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b2</text>
<rect x="340" y="66" width="50" height="40" fill="#f6d7a7" stroke="#555555" />
<text x="365" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">U/L</text>
<rect x="390" y="66" width="50" height="40" fill="#bcd4f6" stroke="#555555" />
<text x="415" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/G</text>
<text x="365" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">b1: 0 = global, 1 = local</text>
<text x="415" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">b0: 0 = unicast, 1 = group</text>
<rect x="460" y="66" width="60" height="40" fill="#cfe8cf" stroke="#555555" />
<text x="490" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Octet 2</text>
<rect x="520" y="66" width="60" height="40" fill="#cfe8cf" stroke="#555555" />
<text x="550" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Octet 3</text>
<rect x="580" y="66" width="60" height="40" fill="#cfe8cf" stroke="#555555" />
<text x="610" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Octet 4</text>
<rect x="640" y="66" width="50" height="40" fill="#cfe8cf" stroke="#555555" />
<text x="665" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Oct 5</text>
<rect x="690" y="66" width="50" height="40" fill="#cfe8cf" stroke="#555555" />
<text x="715" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Oct 6</text>
<text x="40" y="186" font-family="Arial, sans-serif" font-size="12" fill="#333333">Examples: 00:1b:1b:aa:bb:01 (unicast, first octet 0x00) | 01:00:5e:00:00:fb (multicast, first octet 0x01)</text>
<text x="40" y="206" font-family="Arial, sans-serif" font-size="12" fill="#333333">ff:ff:ff:ff:ff:ff (broadcast, all bits set)</text>
<text x="40" y="226" font-family="Arial, sans-serif" font-size="12" fill="#333333">Rule: first octet is odd (LSB = 1) means group address</text>
</svg>

#### Quick Classification Rule

```text
First octet (hex), look at the last bit:
  even (0x00, 0x02, 0x0a, ...)  -> unicast
  odd  (0x01, 0x03, 0x33, ...)  -> multicast or broadcast
  full address ff:ff:ff:ff:ff:ff -> broadcast
```

### Unicast

#### Behavior

A unicast frame is addressed to a single station. A transparent bridge or switch learns each source MAC address in its Filtering Database (FDB) and forwards the frame only to the port where the destination was learned.

- **Known unicast:** the destination is in the FDB, so the frame is forwarded to one port only.
- **Unknown unicast:** the destination is not in the FDB (never seen, aged out, or flushed after a topology change). The switch floods the frame to all ports in the VLAN except the ingress port.
- **Filtered:** the destination is on the same port as the source, so the frame is discarded.

Unicast scales well because each frame consumes bandwidth only on the links along its path. The cost is replication at the source. To send the same data to $n$ receivers, the source must transmit $n$ copies.

#### Unicast in Industrial Protocols

| Protocol / Service | Unicast Role |
| --- | --- |
| Modbus TCP | Client-to-server TCP connections (port 502) |
| OPC UA client/server | TCP sessions (commonly port 4840) |
| EtherNet/IP explicit messaging | TCP port 44818 and UDP 44818 |
| EtherNet/IP implicit I/O (point-to-point mode) | UDP port 2222, unicast between scanner and adapter |
| PROFINET RT (acyclic, DCP responses) | Unicast for record data and DCP replies |
| S7comm, FINS, MELSEC, and other vendor protocols | Unicast TCP/UDP sessions |
| SNMP, SSH, HTTPS, FTP | Management and file transfer |

The destination MAC address of a unicast frame is resolved from the destination IP address using ARP in IPv4 (or Neighbor Discovery in IPv6).

### Multicast

#### Addressing

A multicast frame is addressed to a group address, and only stations that have joined the group should process it. IPv4 and IPv6 map their group addresses into reserved Ethernet multicast MAC ranges.

| Mapping | Ethernet Range | Rule |
| --- | --- | --- |
| IPv4 multicast (224.0.0.0/4) | `01:00:5e:00:00:00` to `01:00:5e:7f:ff:ff` | MAC = `01:00:5e` + lower 23 bits of the IPv4 group address |
| IPv6 multicast (`ff00::/8`) | `33:33:xx:xx:xx:xx` | MAC = `33:33` + lower 32 bits of the IPv6 group address |
| Link-layer reserved (bridge) | `01:80:c2:00:00:00` to `01:80:c2:00:00:0f` | Control protocols that bridges do not forward (STP, LACP, LLDP, and others) |
| PTP over Layer 2 | `01:1b:19:00:00:00` and `01:80:c2:00:00:0e` | IEEE 1588 and 802.1AS (gPTP) event and general messages |
| IEC 61850 GOOSE / Sampled Values | `01:0c:cd:01:00:00` to `01:0c:cd:01:01:ff` (GOOSE), `01:0c:cd:04:00:00` to `01:0c:cd:04:01:ff` (SV) | Defined in the IEC 61850 standard |
| PROFINET RT / DCP | `01:0e:cf:00:00:00` (DCP multicast hello and identify) | PROFINET-specific multicast |

**The 32-to-1 overlap.** Only 23 of the 28 variable bits of an IPv4 group address are copied into the MAC address, so 32 different IPv4 groups share each multicast MAC.

$$\text{overlap factor} = 2^{28-23} = 2^5 = 32$$

**Example**

Map the IPv4 group `239.129.1.5` to its Ethernet MAC address.

1. Write the lower 23 bits. The second octet is 129 = `1000 0001`. Dropping its top bit leaves `000 0001` = 1.
2. The remaining octets are 1 and 5.
3. MAC = `01:00:5e` + `01` + `01` + `05` = `01:00:5e:01:01:05`.

The group `239.1.1.5` (second octet 1 = `0000 0001`) maps to the same MAC `01:00:5e:01:01:05`. A switch that filters on MAC addresses cannot tell these two groups apart, so a receiver may see traffic for groups it did not join. The IP layer then discards it, but it still consumed link bandwidth and receiver CPU time.

[Inference] In practice, this ambiguity is also why group addressing plans for industrial multicast should avoid assigning groups that differ only in the upper bit of the second octet, and should avoid the `224.0.0.x` and `x.0.0.x` or `x.128.0.x` ranges that map onto link-local control addresses.

**Python verification**

```python
import ipaddress

def ipv4_group_to_mac(group: str) -> str:
    addr = ipaddress.IPv4Address(group)
    if not addr.is_multicast:
        raise ValueError("not an IPv4 multicast address")
    low23 = int(addr) & 0x7FFFFF
    mac = 0x01005E000000 | low23
    return ":".join(f"{(mac >> s) & 0xFF:02x}" for s in range(40, -8, -8))

for g in ("239.129.1.5", "239.1.1.5", "224.0.0.251", "239.192.0.1"):
    print(f"{g:<14} -> {ipv4_group_to_mac(g)}")
```

**Output**

```text
239.129.1.5    -> 01:00:5e:01:01:05
239.1.1.5      -> 01:00:5e:01:01:05
224.0.0.251    -> 01:00:5e:00:00:fb
239.192.0.1    -> 01:00:5e:40:00:01
```

#### Reserved and Administrative IPv4 Ranges

| Range | Purpose |
| --- | --- |
| `224.0.0.0/24` | Link-local control (never routed). `224.0.0.1` all hosts, `224.0.0.2` all routers, `224.0.0.22` IGMPv3 reports, `224.0.0.251` mDNS, `224.0.0.252` LLMNR |
| `224.0.1.0/24` | Internetwork control. `224.0.1.129` to `224.0.1.132` are used by PTP (IEEE 1588 over UDP/IPv4) |
| `232.0.0.0/8` | Source-Specific Multicast (SSM) |
| `239.0.0.0/8` | Administratively scoped (private use), the usual choice for plant-internal multicast |

Link-local ranges (`224.0.0.x`) are flooded by most switches regardless of IGMP snooping, because they carry control traffic that every host must see. Do not use them for application data.

#### Delivery Model

A multicast sender transmits one frame (the source cost is constant) and the network replicates it toward each interested receiver. For $n$ receivers, the aggregate load comparison on the sender's access link is:

$$B_{unicast} = n\,R_{stream}, \qquad B_{multicast} = R_{stream}$$

**Example**

A controller publishes a 2 Mb/s stream to 12 consumers.

- With unicast: $12 \times 2 = 24$ Mb/s leaves the controller.
- With multicast and proper filtering: 2 Mb/s leaves the controller, and each consumer link carries only 2 Mb/s.
- Without filtering: every switch port in the VLAN also carries 2 Mb/s, including ports with no consumer.

#### Multicast Handling in Switches

| Switch Behavior | Description | Result |
| --- | --- | --- |
| Flood (default for unregistered groups) | Treat the multicast like broadcast | Every port in the VLAN receives the stream |
| IGMP snooping | Switch inspects IGMP join/leave messages and builds a group-to-port table | Forwarding only to ports with members and to router ports |
| MLD snooping | The IPv6 equivalent of IGMP snooping | Same effect for IPv6 groups |
| Static multicast MAC entries | Administrator maps a multicast MAC to specific ports | Deterministic delivery, no protocol dependency |
| VLAN segmentation | Place producers and consumers in a dedicated VLAN | Limits the flooding domain |
| GMRP / MMRP (IEEE 802.1) | Layer 2 registration of group membership | Rarely deployed; [Unverified] support is limited and vendor-specific |
| Multicast pruning in TSN (IEEE 802.1Qav/Qcc management) | Stream reservation with defined paths | Used in TSN-based designs |

#### IGMP Operation

The Internet Group Management Protocol (IGMP) lets hosts report group membership to a multicast router or querier. IGMPv2 (RFC 2236) and IGMPv3 (RFC 3376) are the common versions.

1. **Join:** a host sends an IGMP membership report (to the group address in v2, to `224.0.0.22` in v3).
2. **Query:** the querier periodically sends General Queries (default every 125 s) to `224.0.0.1`. Hosts respond with reports.
3. **Leave:** in IGMPv2, a host sends a Leave message to `224.0.0.2`, and the querier sends a Group-Specific Query before removing the group. In IGMPv3, state changes are sent as reports.
4. **Snooping:** the switch listens to these messages and installs per-port group entries with a timeout (membership interval).

```mermaid
sequenceDiagram
    participant C as Consumer (host)
    participant S as Switch (IGMP snooping)
    participant Q as Querier (router or switch)
    participant P as Producer
    Q->>S: General Query to 224.0.0.1
    S->>C: Query flooded to access ports
    C->>S: Membership Report for 239.192.0.1
    S->>S: Install group entry for the consumer port
    S->>Q: Report forwarded to router port
    P->>S: Multicast stream to 239.192.0.1
    S->>C: Stream forwarded to member port only
    C->>S: Leave (IGMPv2) or state-change report (IGMPv3)
    S->>S: Remove entry after leave handling
```

**Critical requirement: the IGMP querier.** Snooping only works if some device on the VLAN sends queries. Without a querier, hosts do not refresh their reports, the switch's entries time out (commonly after a few minutes, typically 260 s with default timers), and multicast delivery either stops or reverts to flooding, depending on the switch. This produces a classic failure where I/O works after a restart and stops or floods several minutes later.

[Inference] In a purely Layer 2 industrial network with no multicast router, configure one switch per VLAN as the IGMP querier, and use a deterministic election (such as the lowest IP address), as most implementations do.

#### Industrial Multicast Protocols

| Protocol | Multicast Use | Notes |
| --- | --- | --- |
| EtherNet/IP (CIP) implicit I/O | Producer/consumer I/O data on UDP port 2222. The default multicast addresses are derived from the device IP address starting at `239.192.1.0` | A device can use point-to-point (unicast) or multicast connections. The scanner chooses the type per connection. Typical TTL is 1 unless raised by configuration |
| IEC 61850 GOOSE | Layer 2 multicast (EtherType `0x88B8`) with VLAN priority tag | Event-driven, and retransmitted with increasing intervals after a state change |
| IEC 61850 Sampled Values | Layer 2 multicast (EtherType `0x88BA`) | Continuous streams, which can be high bandwidth |
| PTP (IEEE 1588 / 802.1AS) | Layer 2 or UDP multicast for Sync, Announce, and delay messages | Peer delay messages use link-local addresses that bridges do not forward |
| PROFINET | DCP Identify uses multicast. Cyclic RT data uses Layer 2 unicast or multicast depending on the communication relation (for example, input CRs commonly use multicast MAC in IOCR configuration) | [Unverified] Exact configuration is determined by the engineering tool and GSD |
| OPC UA PubSub | UDP multicast or Ethernet-based (UADP) | Can also run over MQTT/AMQP brokers |
| mDNS / SSDP | Service discovery | Typically unwanted in OT segments and should be filtered |
| Ethernet POWERLINK | Multicast for PReq/SoC frames | Uses its own reserved MAC addresses |
| Vendor discovery tools | Often multicast or broadcast | Check the product manual |

### Broadcast

#### Addressing and Behavior

A Layer 2 broadcast uses the destination MAC `ff:ff:ff:ff:ff:ff`. Every station in the broadcast domain receives and must process it, and every switch floods it to all ports of the VLAN.

A broadcast domain is bounded by Layer 3 devices (routers) or by VLAN boundaries. IP broadcast addresses (for example `192.168.10.255` for `192.168.10.0/24`, or `255.255.255.255`) map to the MAC broadcast address.

| Broadcast Type | Description |
| --- | --- |
| Limited (`255.255.255.255`) | Delivered on the local segment only, never routed |
| Directed (subnet-specific, for example `192.168.10.255`) | Targets a specific subnet. Routers should not forward it by default |
| Layer 2 broadcast | MAC `ff:ff:ff:ff:ff:ff` regardless of upper-layer protocol |

IPv6 has no broadcast. It uses multicast groups such as `ff02::1` (all nodes) and solicited-node multicast addresses for address resolution.

#### Common Broadcast Sources in Industrial Networks

| Source | Purpose |
| --- | --- |
| ARP request | Resolve an IPv4 address to a MAC address |
| DHCP Discover | Obtain an IP address (client to `255.255.255.255`, UDP 67/68) |
| EtherNet/IP ListIdentity | Device discovery by engineering tools on UDP 44818 |
| BOOTP / DCP-set tools | Commissioning and IP assignment |
| NetBIOS / SMB / LLMNR | Windows name resolution, especially from PCs |
| Misconfigured or faulty devices | Continuous broadcasts (babbling nodes) |
| Layer 2 loops | Circulating broadcasts amplified until the network saturates |

#### Cost of Broadcast

Every host in the domain processes every broadcast. An efficient NIC filters unicast and unregistered multicast in hardware, but broadcasts always reach the host CPU. For $N$ hosts, a broadcast rate $\beta$ (frames/s) causes an aggregate processing load of $N\beta$ frame-handling events per second across the domain.

$$\text{host load} \propto \beta, \qquad \text{domain load} = N\beta$$

Low-power PLC or drive communication processors with limited CPU can be affected by broadcast rates that a PC would not notice. [Unverified] Tolerable rates are device-specific and are given in vendor documentation.

#### Broadcast Storms

A broadcast storm occurs when broadcast, multicast, or unknown-unicast traffic grows to consume most of the link bandwidth or the device CPU resources. The usual cause is a Layer 2 loop. Each switch repeatedly floods the same frame to all ports, so the frame count grows exponentially until links saturate.

```mermaid
flowchart LR
    A["Switch A"] -- "link 1" --> B["Switch B"]
    B -- "link 2" --> C["Switch C"]
    C -- "link 3 (loop closed by mistake)" --> A
    H["Host sends one broadcast"] --> A
    A -. "flood" .-> B
    A -. "flood" .-> C
    B -. "flood" .-> C
    C -. "flood" .-> A
```

Symptoms include link utilization near 100%, switch CPU saturation, FDB flapping (the same source MAC moving between ports), loss of controller connections, and I/O watchdog faults.

Typical protections:

- Rapid Spanning Tree (RSTP) or a ring protocol (MRP, DLR) to keep the topology loop-free
- BPDU guard on edge ports
- Storm control (rate limiting) per port
- Limiting the size of Layer 2 domains with VLANs

### Comparison of the Three Modes

| Attribute | Unicast | Multicast | Broadcast |
| --- | --- | --- | --- |
| Destination | One station | A group of stations | All stations in the broadcast domain |
| MAC pattern | I/G bit = 0 | I/G bit = 1 (for example `01:00:5e:...`) | `ff:ff:ff:ff:ff:ff` |
| Switch handling | Forward to learned port, or flood if unknown | Flood by default, or forward to members with snooping or static entries | Always flood within the VLAN |
| Host CPU impact | Only the target | Only members (with NIC filtering), or all if flooded and the NIC is in promiscuous or all-multicast mode | Every host |
| Bandwidth efficiency for $n$ receivers | Source sends $n$ copies | Source sends 1 copy | Source sends 1 copy |
| Routable | Yes | Yes, with multicast routing (PIM) | No (stops at the router) |
| Reliability | Reliable transport possible (TCP) | Unreliable (UDP, Layer 2); recovery handled by the application | Unreliable |
| Typical industrial use | Parameterization, SCADA polling, sessions | Cyclic I/O, GOOSE, PTP, PubSub | ARP, DHCP, discovery |

### Switch Forwarding Decision

```mermaid
flowchart TD
    A["Frame arrives, source MAC learned"] --> B{"Destination MAC"}
    B -->|"ff:ff:ff:ff:ff:ff"| C["Flood to all ports in VLAN except ingress"]
    B -->|"I/G bit = 1 (multicast)"| D{"Link-local control address 01:80:c2:00:00:0x?"}
    D -->|"Yes"| E["Consume or handle in the control plane; not forwarded by standard bridges"]
    D -->|"No"| F{"Group entry in FDB or snooping table?"}
    F -->|"Yes"| G["Forward only to member ports and router ports"]
    F -->|"No"| H["Flood in VLAN (or drop, depending on device and setting)"]
    B -->|"I/G bit = 0 (unicast)"| I{"Destination in FDB?"}
    I -->|"Yes, different port"| J["Forward to that port"]
    I -->|"Yes, same port"| K["Filter (discard)"]
    I -->|"No"| L["Unknown unicast: flood in VLAN"]
```

Behavior for unregistered multicast groups varies by product. Some switches flood them, some drop them, and some flood only to router or querier ports. Verify the configured behavior on each switch model.

### Design Considerations for Industrial Networks

#### Bandwidth Planning

For multicast streams, estimate the load on each link as the sum of all streams that traverse it. Without filtering, this is the sum of every stream in the VLAN on every link.

$$B_{link} = \sum_{g \in G_{link}} R_g$$

**Example**

An energy substation carries 8 Sampled Values streams, each about 5 Mb/s (for example, 4,000 samples/s at roughly 1,250 bits per frame; the exact size depends on the ASDU configuration). If a 100 Mb/s port belongs to a VLAN with all 8 streams and no filtering, it receives $8 \times 5 = 40$ Mb/s of traffic it may not need. Segmenting streams into per-bay VLANs or enabling multicast filtering reduces the load on that port to the one stream it actually consumes.

#### Segmentation

- Use VLANs to confine broadcast and multicast domains to a cell, line, or function.
- Keep engineering and office traffic (mDNS, SMB, and discovery protocols) out of control VLANs.
- Use Layer 3 boundaries with multicast routing only where streams must cross cells. Many industrial multicast streams are designed with TTL = 1 and do not cross routers.

#### Multicast Design Checklist

1. Choose group addresses from the administratively scoped range `239.0.0.0/8`. Avoid addresses whose lower 23 bits fall in `x.0.0.x` or `x.128.0.x`.
2. Avoid overlap, so that no two groups used on the same switch share a MAC address.
3. Enable IGMP snooping on every switch in the VLAN, and configure exactly one active querier per VLAN.
4. Handle unregistered multicast deliberately (drop or restrict flooding to router ports) where the switch supports it.
5. Check the IGMP version compatibility of all switches and end devices (v2 versus v3). Mixed versions can lead to dropped membership.
6. Consider the multicast table capacity of industrial switches, which is finite and often smaller than the unicast FDB.
7. Test join, leave, querier failover, and topology change behavior. After a ring reconfiguration, snooping tables need time to relearn, so check how quickly multicast delivery recovers. [Inference] Recovery may be slower than the redundancy protocol's recovery time unless the switch flushes or fast-learns group entries.
8. For redundant rings or meshes, verify that multicast follows the active spanning tree or ring path.

#### Broadcast Control Checklist

1. Keep VLAN and subnet sizes modest. Many designs target a few hundred devices at most per broadcast domain, but the right limit depends on the devices involved. [Unverified]
2. Configure storm control on edge ports (for example, a percentage or packets-per-second limit for broadcast and unknown multicast).
3. Use static ARP entries or static addressing where the protocol allows. Disable unneeded discovery services (NetBIOS, LLMNR, mDNS) on OT hosts.
4. Run a DHCP server for controlled commissioning, or use fixed addressing, and prevent rogue DHCP servers with DHCP snooping.
5. Monitor broadcast and multicast packet rates per port with SNMP counters.

#### Security Considerations

- **Multicast and broadcast are unauthenticated by default.** Any station in the broadcast domain can send GOOSE, SV, or discovery frames, and any station can join a multicast group by sending an IGMP report. Use VLANs, 802.1X, port security, and protocol-level security (for example, IEC 62351 for GOOSE/SV) where available.
- **ARP spoofing** and **MAC flooding** (filling the FDB to force flooding) are known Layer 2 attacks. Mitigations include Dynamic ARP Inspection, DHCP snooping, and port security limits.
- **Denial of service by flooding:** a single misbehaving device sending broadcast or multicast at line rate can saturate a segment. Storm control and rate limits contain this.
- Align segmentation with IEC 62443 zones and conduits, and limit which VLANs are trunked to which switches.

### Configuration Examples

#### Linux: Inspect and Join a Multicast Group

**Example**

```bash
# Show multicast group memberships per interface
ip maddr show dev eth0

# Show IGMP version and group state
cat /proc/net/igmp

# Force IGMPv2 on an interface if required for compatibility
sudo sysctl -w net.ipv4.conf.eth0.force_igmp_version=2

# Capture only IGMP and multicast traffic with tcpdump
sudo tcpdump -i eth0 -n -e 'igmp or ether multicast'
```

**Output**

Illustrative only; formats vary by kernel and tool version.

```text
2:      eth0
        link  01:00:5e:00:00:01
        link  01:00:5e:c0:00:01
        inet  224.0.0.1
        inet  239.192.0.1
```

#### Python: Multicast Sender and Receiver

This sample demonstrates a receiver joining a group (which triggers an IGMP report) and a sender publishing to it. Use an interface IP appropriate to your network.

```python
import socket
import struct

GROUP = "239.192.0.1"
PORT = 5007
IFACE_IP = "192.168.10.20"   # address of the local interface

def receiver():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(("", PORT))
    mreq = struct.pack("4s4s", socket.inet_aton(GROUP), socket.inet_aton(IFACE_IP))
    s.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)  # sends IGMP join
    data, addr = s.recvfrom(1500)
    print(f"received {data!r} from {addr}")

def sender():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
    s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 1)          # stay on the local segment
    s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton(IFACE_IP))
    s.sendto(b"cyclic-data-001", (GROUP, PORT))
```

Run `receiver()` first on one host and `sender()` on another host in the same VLAN. Set the TTL above 1 only if the stream must cross a multicast-routed boundary.

#### Managed Switch (Cisco IOS-style)

Command syntax is vendor- and platform-specific. Consult the platform's configuration guide.

```text
vlan 120
 name CELL3-IO
!
ip igmp snooping
ip igmp snooping vlan 120
ip igmp snooping vlan 120 querier
ip igmp snooping vlan 120 querier address 192.168.120.2
!
interface GigabitEthernet1/0/10
 description Remote-IO-Rack
 switchport mode access
 switchport access vlan 120
 storm-control broadcast level 1.00
 storm-control multicast level 5.00
 storm-control action trap
!
show ip igmp snooping groups vlan 120
show ip igmp snooping querier vlan 120
```

Illustrative output:

```text
Vlan      Group          Type        Version     Port List
120       239.192.1.10   igmp        v2          Gi1/0/10, Gi1/0/24
```

Storm-control thresholds are expressed relative to link capacity. Cyclic multicast I/O can legitimately use a large share of a port, so thresholds on multicast must be set above normal operating load, or storm control may disrupt production traffic.

### Observation and Analysis

#### Wireshark Display Filters

```text
eth.dst == ff:ff:ff:ff:ff:ff                 # Layer 2 broadcast
eth.ig == 1                                  # any group address (multicast or broadcast)
eth.dst[0] & 1 && !(eth.dst == ff:ff:ff:ff:ff:ff)   # multicast only
igmp                                         # IGMP messages
arp                                          # ARP (broadcast requests)
bootp                                        # DHCP / BOOTP
ptp                                          # PTP messages
goose || sv                                  # IEC 61850 frames
```

#### Useful Counters

Most managed switches provide per-port counters for unicast, multicast, and broadcast packets, in and out. Compare the ratios against a known-good baseline:

$$\text{multicast ratio} = \frac{\text{multicast frames}}{\text{total frames}}$$

A sudden rise in the broadcast or multicast ratio, or a rate that does not match the number of devices, points to a loop, a faulty device, or an unfiltered stream.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Multicast I/O works at first, then stops after several minutes | No IGMP querier, so snooping entries time out | Configure a querier on the VLAN and check the querier election |
| All ports show high traffic from a single producer | Multicast flooding because IGMP snooping is disabled or the group is unregistered | Enable snooping, or add static entries, or move streams to a dedicated VLAN |
| Receivers get streams they did not subscribe to | 32-to-1 MAC overlap, or flooding of unregistered groups | Review the group plan, and avoid MAC-overlapping addresses |
| Device receives no multicast on a particular port | Membership not learned (IGMP version mismatch, report suppression, or the host did not join) | Check `show ip igmp snooping groups`, capture IGMP, and match IGMP versions |
| Multicast stops after a ring failover | Group table not relearned after topology change | Check the switch's behavior on topology change, and enable fast leave or forced re-query where supported |
| Network slows suddenly, with all link LEDs flashing and a high FDB move count | Broadcast storm from a Layer 2 loop | Locate the loop (disconnect segments), enable RSTP/ring protocol and BPDU guard |
| High CPU on a PLC or drive while the network is lightly loaded | Excess broadcast or multicast reaching a low-power CPU | Segment VLANs, add filtering, and find noisy sources with a capture |
| Storm control disconnects devices during normal operation | Threshold set below legitimate multicast load | Raise the multicast threshold, or apply storm control only to broadcast and unknown unicast |
| Frequent ARP traffic | Short ARP cache timeout, or duplicate IP addresses | Review IP plans, and look for duplicates and misconfigured gateways |
| Unicast to a device floods to all ports | FDB entry aged out for a quiet device, or a MAC-table flush after topology change | Increase aging time, use static entries, or ensure the device sends periodic frames |

### Design Guidelines

1. Use unicast for configuration, diagnostics, and one-to-one sessions, and multicast only where one-to-many efficiency is required.
2. Never rely on default flooding for multicast in a control VLAN. Enable snooping with a querier, or use static MAC filters.
3. Plan a multicast address scheme from `239.0.0.0/8` that avoids MAC overlap and link-local collisions, and document it.
4. Keep broadcast domains small and purpose-built, and separate office and discovery traffic from control traffic.
5. Apply storm control carefully, with different thresholds for broadcast and multicast, and validate against peak operating load.
6. Test multicast behavior during failover, power-up, device replacement, and querier loss, not just during steady state.
7. Monitor per-port unicast, multicast, and broadcast counters, and keep a baseline for comparison.
8. Protect Layer 2 multicast protocols (GOOSE, SV, PTP) with segmentation and, where available, authentication per IEC 62351 and IEC 62443 zoning.
9. Verify vendor-specific behavior, because handling of unregistered multicast, IGMP versions, and table capacity varies by switch and firmware.

**Conclusion**

Unicast, multicast, and broadcast differ in how many receivers a frame reaches and in how switches treat it. Unicast is the most scalable to forward but duplicates data at the source. Multicast distributes one stream to many receivers efficiently, but only when the network filters it correctly with IGMP snooping and a querier, static entries, or segmentation. Broadcast reaches every host and must be kept in check with VLAN sizing, loop prevention, and storm control. Mastering these three modes is essential to predictable industrial network behavior, because most large-scale performance faults trace back to unfiltered multicast, broadcast storms, or missing querier configuration. Behavior varies by device and firmware, so verify each design on the actual hardware.

**Related Topics**

- IGMPv2/v3 and MLD, including querier election and fast-leave behavior
- Multicast routing (PIM-SM, PIM-SSM) for cross-subnet industrial streams
- VLAN design and inter-VLAN routing (IEEE 802.1Q)
- Layer 2 loop prevention (RSTP, MSTP, MRP, DLR)
- Storm control, rate limiting, and QoS (IEEE 802.1p, DSCP)
- ARP, Neighbor Discovery, and DHCP in industrial deployments
- IEC 61850 GOOSE/SV multicast filtering and IEC 62351 security
- EtherNet/IP implicit messaging and multicast configuration
- PROFINET DCP and cyclic communication relations
- PTP multicast addressing and transparent clocks
- OPC UA PubSub over UDP multicast and TSN
- Layer 2 security (port security, DAI, DHCP snooping, 802.1X)