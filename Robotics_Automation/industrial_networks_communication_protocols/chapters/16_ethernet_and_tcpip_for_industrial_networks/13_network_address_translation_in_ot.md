## Network Address Translation in OT


### Overview

Network Address Translation (NAT) rewrites IP address and, in some forms, transport port fields in packet headers as traffic crosses a boundary device such as a router or firewall. It was introduced (RFC 1631, later RFC 3022 and RFC 2663 for terminology) to conserve IPv4 address space by letting many hosts share a small number of public addresses. In Operational Technology (OT) networks, NAT has a different and arguably more important role. It lets identical machine or skid networks be replicated without re-addressing, integrates devices with fixed or legacy IP settings into a plant network, and forms one layer of segmentation between IT and OT zones.

**Key Points**

- NAT is an address-mapping mechanism, not a security control. It obscures topology but does not replace a firewall, and it must not be treated as a substitute for zone and conduit enforcement (IEC 62443).
- Industrial protocols that embed IP addresses in payloads (or that rely on multicast, broadcast, or Layer 2 discovery) frequently break under NAT.
- The most common OT use case is 1:1 NAT for replicating standardized machines (OEM skids and production cells) that ship with identical, unchangeable IP plans.
- Device-initiated versus controller-initiated connection direction determines which NAT type is workable.

---

### NAT Fundamentals

#### Terminology (RFC 2663)

| Term | Meaning |
| --- | --- |
| Inside local | Address of an inside host as seen on the inside network |
| Inside global | Address of an inside host as seen from the outside network after translation |
| Outside local | Address of an outside host as seen from the inside network |
| Outside global | Address of an outside host as seen on the outside network |
| Translation table (state table) | Mapping of original to translated tuples, kept by the NAT device |

#### NAT Types

| Type | Also Called | Rewrites | Ports Changed | Typical OT Use |
| --- | --- | --- | --- | --- |
| Static NAT (1:1) | Basic NAT, one-to-one | Source and/or destination IP | No | Machine replication, bidirectional access to specific PLCs |
| Dynamic NAT | Pooled NAT | Source IP from a pool | No | Rare in OT |
| PAT / NAPT | NAT overload, masquerade | Source IP and source port | Yes | Outbound-only access from OT to IT (historian, NTP, patch servers) |
| Port forwarding | Destination NAT (DNAT) | Destination IP and port | Possibly | Exposing a single service (for example a vendor remote-access session) |
| Source NAT (SNAT) |  | Source IP | Optional | Presenting a controlled source address to the peer |
| Twice NAT | Double NAT | Both source and destination | Optional | Overlapping address spaces on both sides |

#### Translation Example

A PLC at `192.168.1.10` (machine-internal address) is reached by a supervisory system through the address `10.20.5.10`:

| Direction | Original Tuple | Translated Tuple |
| --- | --- | --- |
| SCADA to PLC (DNAT) | `10.30.0.5:50000 -> 10.20.5.10:502` | `10.30.0.5:50000 -> 192.168.1.10:502` |
| PLC to SCADA (SNAT reply) | `192.168.1.10:502 -> 10.30.0.5:50000` | `10.20.5.10:502 -> 10.30.0.5:50000` |

The NAT device keeps this state so replies are mapped back to the original flow.

```mermaid
flowchart LR
    SCADA[SCADA 10.30.0.5] -->|dst 10.20.5.10:502| NAT{{NAT Gateway}}
    NAT -->|dst rewritten to 192.168.1.10:502| PLC[PLC 192.168.1.10]
    PLC -->|src 192.168.1.10| NAT
    NAT -->|src rewritten to 10.20.5.10| SCADA
```

---

### Why NAT Appears in OT

#### Replicated Machines and Skids

Machine builders (OEMs) often deliver equipment with a fixed internal IP plan, for example PLC `192.168.0.1`, HMI `192.168.0.2`, drive `192.168.0.3`. A plant buying twenty identical machines cannot place them on one routed network without address conflicts. Reconfiguring each machine's addressing is often prohibited by warranty or is operationally risky.

**Solution:** Place a NAT gateway at each machine boundary so the internal addresses stay identical, while each machine appears to the plant network under a unique external range.

#### Legacy and Fixed-Address Devices

Older devices may have hardcoded IP addresses, no gateway configuration, or subnet masks that conflict with the plant addressing plan. NAT adapts these to the plant scheme without touching the device.

#### Segmentation and Controlled Exposure

NAT gateways commonly combine with a firewall to form a Level 3 to Level 2 (Purdue model) or zone-to-zone conduit, exposing only the specific mapped addresses and ports that are needed.

#### Mergers, Acquisitions, and Overlapping Ranges

Merged organizations may run overlapping private ranges (`10.0.0.0/8`, `192.168.0.0/16`). NAT lets them interconnect before a re-addressing project completes.

#### Remote Vendor Access

A single controlled DNAT or SNAT rule can present a vendor jump host to one device rather than opening a routed path to a whole network.

---

### 1:1 NAT for Machine Replication

Static one-to-one NAT maps each internal address to a unique external address, preserving port numbers and bidirectional reachability. It is the most protocol-friendly NAT form for OT.

#### Address Mapping Table (Example)

| Machine | Internal (Machine Side) | External (Plant Side) |
| --- | --- | --- |
| Machine 1 | `192.168.0.0/24` | `10.10.1.0/24` |
| Machine 2 | `192.168.0.0/24` | `10.10.2.0/24` |
| Machine 3 | `192.168.0.0/24` | `10.10.3.0/24` |

With a prefix-preserving mapping, the host part is retained. Machine 2's PLC `192.168.0.1` is reached at `10.10.2.1`:

$$IP_{external} = (IP_{internal}\ \&\ \sim Mask) \mid ExternalNetwork$$

**Example:** Internal `192.168.0.1`, mask `/24`, external network `10.10.2.0`:

- Host portion: `0.0.0.1`
- External address: `10.10.2.0 | 0.0.0.1 = 10.10.2.1`

```mermaid
flowchart TD
    Plant[Plant Network Level 3] --> N1{{NAT 1: 10.10.1.0/24 to 192.168.0.0/24}}
    Plant --> N2{{NAT 2: 10.10.2.0/24 to 192.168.0.0/24}}
    Plant --> N3{{NAT 3: 10.10.3.0/24 to 192.168.0.0/24}}
    N1 --> M1[Machine 1: PLC 192.168.0.1]
    N2 --> M2[Machine 2: PLC 192.168.0.1]
    N3 --> M3[Machine 3: PLC 192.168.0.1]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="1:1 NAT for identical machines">
<title>1:1 NAT for Identical Machine Networks (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">1:1 NAT for Identical Machine Networks (svg_diagram)</text>
<rect x="230" y="40" width="180" height="40" fill="#d6eaf8" stroke="#1f618d" />
<text x="320" y="65" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Plant Network 10.10.0.0/16</text>
<line x1="270" y1="80" x2="110" y2="140" stroke="#333" stroke-width="2" />
<line x1="320" y1="80" x2="320" y2="140" stroke="#333" stroke-width="2" />
<line x1="370" y1="80" x2="530" y2="140" stroke="#333" stroke-width="2" />
<rect x="40" y="140" width="140" height="44" fill="#fdebd0" stroke="#b9770e" />
<text x="110" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">NAT 1</text>
<text x="110" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">10.10.1.x</text>
<rect x="250" y="140" width="140" height="44" fill="#fdebd0" stroke="#b9770e" />
<text x="320" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">NAT 2</text>
<text x="320" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">10.10.2.x</text>
<rect x="460" y="140" width="140" height="44" fill="#fdebd0" stroke="#b9770e" />
<text x="530" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">NAT 3</text>
<text x="530" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">10.10.3.x</text>
<line x1="110" y1="184" x2="110" y2="230" stroke="#333" stroke-width="2" />
<line x1="320" y1="184" x2="320" y2="230" stroke="#333" stroke-width="2" />
<line x1="530" y1="184" x2="530" y2="230" stroke="#333" stroke-width="2" />
<rect x="40" y="230" width="140" height="50" fill="#d5f5e3" stroke="#1e8449" />
<text x="110" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Machine 1</text>
<text x="110" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">192.168.0.0/24</text>
<rect x="250" y="230" width="140" height="50" fill="#d5f5e3" stroke="#1e8449" />
<text x="320" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Machine 2</text>
<text x="320" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">192.168.0.0/24</text>
<rect x="460" y="230" width="140" height="50" fill="#d5f5e3" stroke="#1e8449" />
<text x="530" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Machine 3</text>
<text x="530" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">192.168.0.0/24</text>
</svg>

#### Linux `nftables` 1:1 NAT Example

The following configures a Linux gateway that maps the plant-side range `10.10.2.0/24` onto the machine-internal `192.168.0.0/24`. The `netmap` statement performs prefix-preserving translation.

```bash
# Interfaces: eth0 = plant side (10.10.2.254), eth1 = machine side (192.168.0.254)
# Enable forwarding
sudo sysctl -w net.ipv4.ip_forward=1

# Give the gateway a plant-side address; the mapped range is answered via proxy ARP
sudo ip addr add 10.10.2.254/24 dev eth0
sudo sysctl -w net.ipv4.conf.eth0.proxy_arp=1
```



```
# /etc/nftables.conf
table ip ot_nat {
    chain prerouting {
        type nat hook prerouting priority dstnat; policy accept;
        # Plant -> machine: rewrite destination 10.10.2.x to 192.168.0.x
        iifname "eth0" ip daddr 10.10.2.0/24 dnat to ip daddr map { 10.10.2.0/24 : 192.168.0.0/24 }
    }
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        # Machine -> plant: rewrite source 192.168.0.x to 10.10.2.x
        oifname "eth0" ip saddr 192.168.0.0/24 snat to ip saddr map { 192.168.0.0/24 : 10.10.2.0/24 }
    }
}

table ip ot_filter {
    chain forward {
        type filter hook forward priority filter; policy drop;
        ct state established,related accept
        # Allow only Modbus TCP and CIP explicit messaging inbound to the machine
        iifname "eth0" oifname "eth1" tcp dport { 502, 44818 } accept
    }
}
```

**Note:** Exact `nftables` map-based NAT syntax and prefix-mapping support vary with the kernel and `nft` version. The `netmap` semantic is available in `iptables` (`-j NETMAP --to 10.10.2.0/24`) and is the more established option [Unverified: the inline map form depends on the nftables release]. Industrial NAT appliances (Siemens SCALANCE S, Cisco IE with NAT, Phoenix Contact FL MGUARD, Hirschmann EAGLE, Moxa NAT series) offer this as a documented "1:1 NAT" feature, configured in a GUI.

**Output:** From the plant network, a Modbus TCP client connecting to `10.10.2.1:502` reaches the machine PLC `192.168.0.1:502`. The PLC sees the client's real source address unless SNAT is also configured, in which case it sees the gateway address.

---

### PAT (NAPT) for Outbound OT Traffic

PAT maps many internal hosts to a single external address by differentiating flows through translated source ports.

| Internal Tuple | Translated Tuple |
| --- | --- |
| `192.168.0.1:49152 -> 10.30.0.20:123` | `10.10.2.254:61001 -> 10.30.0.20:123` |
| `192.168.0.2:49152 -> 10.30.0.20:123` | `10.10.2.254:61002 -> 10.30.0.20:123` |

**Typical OT uses:**

- Machine devices reaching an NTP server, syslog collector, or historian.
- PLC-initiated communication (for example a CIP message instruction or Modbus client function) toward a central system.
- Machine-side diagnostic clients reaching a vendor cloud service through a controlled proxy.

**Limitation:** PAT does not allow unsolicited inbound connections. A SCADA master cannot poll a PLC that sits behind PAT unless a port-forward or static mapping exists for that device and port.



```
# iptables masquerade for outbound-only access from the machine network
iptables -t nat -A POSTROUTING -s 192.168.0.0/24 -o eth0 -j MASQUERADE
iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
iptables -A FORWARD -i eth0 -o eth1 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
```

---

### Protocol Compatibility with NAT

NAT operates on IP and transport headers. A protocol works through NAT only if it does not depend on unmodified address information elsewhere in the packet or on Layer 2 reachability.

| Protocol | Typical Transport | NAT Compatibility | Notes |
| --- | --- | --- | --- |
| Modbus TCP | TCP 502 | Good | Addresses are not embedded in payload. Works with 1:1 NAT, PAT (outbound), and DNAT. |
| EtherNet/IP explicit messaging | TCP 44818 | Good | Registers session by TCP connection. |
| EtherNet/IP implicit I/O | UDP 2222, unicast or multicast | Limited | Unicast works with 1:1 NAT. Multicast is problematic because the multicast group is derived from and negotiated in CIP payloads and does not cross a NAT boundary as a translated group. |
| EtherNet/IP device discovery | UDP 44818 broadcast (ListIdentity) | Poor | Broadcast does not cross the router. Use static device paths. |
| PROFINET RT/IRT | Layer 2 (EtherType `0x8892`) | Not applicable | Layer 2 protocol, cannot be routed or NATed. PROFINET DCP is also Layer 2. PROFINET across routers requires a Layer 2 tunnel or a different architecture. |
| PROFINET RPC | UDP 34964 | Partial | Depends on whether IP is carried in the connection block; commonly used within a single subnet only. |
| OPC UA client/server | TCP 4840 | Conditional | The server returns endpoint URLs in `GetEndpoints`, which may contain the internal hostname or IP. The client then tries to reconnect to that unreachable address. Fix by configuring the server's advertised endpoint URL or using hostnames with DNS resolving correctly per zone. |
| OPC UA PubSub | UDP multicast or Layer 2 | Poor | Same multicast limitations. |
| IEC 60870-5-104 | TCP 2404 | Good | Address in payload is the ASDU common address, not IP. |
| DNP3 | TCP or UDP 20000 | Good | Link-layer addresses are DNP3 addresses, not IP. |
| IEC 61850 MMS | TCP 102 | Good |  |
| IEC 61850 GOOSE / SV | Layer 2 multicast | Not applicable | Not IP. |
| Siemens S7comm | TCP 102 | Good |  |
| SNMP | UDP 161/162 | Conditional | SNMP traps embedding agent addresses in the payload (SNMPv1 agent-addr field) show the internal address. |
| FTP (active mode) | TCP 21 plus data | Poor without ALG | Embeds IP and port in the control channel. Needs an Application Layer Gateway or passive mode. |
| SIP / H.323 | Various | Poor without ALG | Not typical of OT. |
| IPsec (ESP) | IP protocol 50 | Requires NAT-T | NAT Traversal (UDP 4500) is needed because ESP has no ports. AH is incompatible with NAT. |
| PTP (IEEE 1588) | UDP 319/320 multicast, or Layer 2 | Poor | NAT elements add variable delay and violate timestamp accuracy. Do not NAT PTP. |

#### Payload-Embedded Addresses

Some vendors' engineering and configuration protocols include IP addresses in the payload (for example connection paths or routing information). Address translation of the IP header alone leaves the payload unchanged, and the connection then fails or targets the wrong device. **Application Layer Gateways (ALGs)** rewrite specific payloads but are protocol-specific, and OT protocols rarely have ALG support.

#### Multicast and Broadcast

Standard NAT does not translate multicast groups, and IP broadcast does not cross routed boundaries. If a design requires multicast I/O across a NAT boundary, alternatives are:

- Convert to unicast connections (each consumer receives its own stream).
- Keep multicast consumers and producers inside the same NAT zone.
- Use multicast routing (PIM) without NAT across the boundary and address the two zones distinctly.

---

### NAT and Connection Direction

The direction of connection establishment decides which NAT configuration works.

```mermaid
flowchart TD
    A{Who initiates the connection?} -->|Inside device initiates, outbound only| B[PAT / masquerade]
    A -->|Outside client initiates to a specific device| C[1:1 static NAT or DNAT port forward]
    A -->|Both directions between identical networks| D[1:1 NAT with prefix mapping on each side]
    A -->|Overlapping address ranges on both sides| E[Twice NAT: translate source and destination]
    C --> F{Protocol uses multicast or Layer 2?}
    D --> F
    F -->|Yes| G[Redesign: unicast, same zone, or routing without NAT]
    F -->|No| H[Proceed, verify payload-embedded addresses]
```

**Example scenarios:**

1. **SCADA polls PLCs behind a machine gateway.** Use 1:1 NAT or DNAT, since the SCADA is the initiator.
2. **PLC pushes data to a historian.** PAT is sufficient, since the PLC is the initiator, and it needs only a route and a default gateway.
3. **PLC-to-PLC exchange between two identical machines.** Both endpoints have the same internal addresses, so twice NAT or a 1:1 mapping on each side is needed, with each PLC configured to address its peer through the peer's mapped address.

---

### Design and Operational Considerations

#### State Table and Timeouts

NAT devices track flows in a state (conntrack) table with idle timeouts. For long-lived, low-traffic connections (for example an infrequently polled Modbus session or a TCP keepalive-less channel), an entry can expire and the gateway then drops subsequent packets or the peer sees a reset.

- Typical established-TCP idle timeouts range from minutes to days depending on platform. Linux defaults to 5 days (`nf_conntrack_tcp_timeout_established = 432000`), while many appliances default to about one hour [Unverified: varies by product and version].
- Use TCP keepalives or protocol heartbeats shorter than the NAT timeout.
- UDP flow timeouts are commonly short (tens of seconds). Cyclic UDP I/O keeps the entry alive, but an interrupted stream may require the entry to be re-established from the correct side.

#### Performance and Determinism

- Software NAT adds per-packet processing and can add jitter. Hardware-accelerated NAT (ASIC or FPGA based) is preferable for tight cycle times.
- NAT is generally unsuitable inside a real-time control loop with cycle times in the low milliseconds or less. Keep cyclic I/O within a single L2 domain or use unicast paths with verified latency.
- Track conntrack table capacity to avoid exhaustion, which causes dropped connections.

#### Redundancy

- A single NAT gateway is a single point of failure. Use a gateway pair with state synchronization (for example VRRP with conntrack sync), or NAT within redundant firewalls.
- Without state sync, a failover breaks established sessions, and long-lived OT connections must re-establish.
- Verify failover time against the protocol connection timeouts (for example the EtherNet/IP RPI multiplied by the timeout multiplier).

#### Logging and Troubleshooting Visibility

NAT hides the true source address in logs. Central log analysis, intrusion detection, and asset inventory tools must capture data on the correct side of the NAT boundary or ingest the NAT translation logs, otherwise attribution of events to specific devices becomes unreliable. Passive OT monitoring tools should be placed with visibility of the pre-NAT addresses where possible.

#### Documentation

Maintain a translation matrix (internal address, external address, machine, ports allowed, owner). Undocumented NAT is a frequent cause of extended outages during troubleshooting.

---

### NAT and Security

**Facts:**

- NAT typically blocks unsolicited inbound connections in PAT configurations because no mapping exists, but this is a side effect of state tracking and not an intended security function.
- Static 1:1 NAT provides no inbound protection by itself, because every mapped address is reachable unless a firewall rule blocks it.
- NAT does not authenticate, encrypt, or inspect traffic.

**Recommended practice under IEC 62443 and the Purdue model:**

1. Treat NAT as an addressing tool and enforce security with stateful or deep-packet firewalls at zone boundaries, with explicit allow-lists of source, destination, protocol, and port.
2. Where supported, use OT-aware deep packet inspection (for example Modbus function-code filtering or CIP service filtering) on the same device that performs NAT.
3. Combine with VLAN segmentation, access control, and monitoring.
4. Avoid double NAT chains where possible, since they complicate diagnosis and asset tracking.
5. Do not rely on private address space as protection. Private addresses are routable on internal networks and are reachable if routes exist.

```mermaid
flowchart LR
    IT[IT Zone Level 4/5] --> FW1{{Firewall / DMZ Level 3.5}}
    FW1 --> Ops[Operations Zone Level 3]
    Ops --> NATFW{{NAT + Firewall Gateway}}
    NATFW --> Cell1[Cell/Machine Zone Level 1-2, 192.168.0.0/24]
    NATFW --> Cell2[Cell/Machine Zone Level 1-2, 192.168.0.0/24]
```

---

### IPv6 Considerations

IPv6 has enough address space that NAT is not needed for conservation, and RFC 4864 recommends achieving perimeter protection through stateful firewalling rather than translation. Types of IPv6 translation include:

| Mechanism | Purpose |
| --- | --- |
| NPTv6 (RFC 6296) | Stateless, prefix-to-prefix translation, preserves end-to-end reachability and is checksum-neutral |
| NAT64 / DNS64 | Lets IPv6-only clients reach IPv4-only servers |
| NAT66 (stateful) | Not standardized and generally discouraged |

Adoption of IPv6 in industrial devices remains limited [Inference: many field devices still support IPv4 only], so IPv4 NAT continues to dominate OT designs.

---

### Troubleshooting NAT in OT

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Client cannot reach mapped device | Missing static mapping, ARP not answered for mapped addresses, firewall rule missing | NAT table, proxy ARP or gateway ARP entries, firewall counters |
| Connection works then drops after idle time | NAT state timeout | Conntrack timeout, enable keepalives |
| OPC UA client connects, then fails on session creation | Endpoint URL returns unreachable internal address | Server endpoint configuration, `GetEndpoints` response in capture |
| PLC sees gateway IP instead of client IP | SNAT/masquerade is applied where source preservation is needed | Rule design, use DNAT only |
| Device discovery tools find nothing | Broadcast does not cross NAT/router | Use direct IP entry or a discovery proxy |
| EtherNet/IP I/O connection times out across NAT | Multicast producer, or connection path containing internal addresses | Switch to unicast, verify payload |
| Traffic works in one direction only | Asymmetric routing bypassing the NAT device, or missing return route | Routes on both sides, traceroute |
| Duplicate IP warnings | Identical internal ranges exposed without NAT on one path | Topology review, ensure only the NAT side is connected to the plant |

#### Useful Commands

```bash
# Linux: view active NAT translations
sudo conntrack -L
sudo conntrack -L -p tcp --dport 502

# View NAT rules
sudo nft list ruleset
sudo iptables -t nat -L -n -v

# Capture on both sides to compare pre- and post-translation headers
sudo tcpdump -i eth0 -n host 10.10.2.1 and port 502    # plant side
sudo tcpdump -i eth1 -n host 192.168.0.1 and port 502  # machine side
```

**Wireshark display filters:**

| Filter | Purpose |
| --- | --- |
| `ip.addr == 192.168.0.1` | All traffic to or from the internal address |
| `tcp.port == 502` | Modbus TCP |
| `cip` | EtherNet/IP CIP traffic |
| `tcp.analysis.retransmission` | Detect drops from missing return path or timeouts |
| `arp` | Check that the gateway answers ARP for the mapped addresses |

---

### Alternatives to NAT

| Alternative | Description | Trade-off |
| --- | --- | --- |
| Re-addressing devices | Assign unique addresses to all devices | Cleanest, but may be blocked by vendor constraints |
| Routed segments with unique subnets | Standardize an addressing plan for all machine builders | Requires procurement standards |
| VRF / VRF-lite routing | Separate routing instances allow overlapping addresses without translation, and traffic between them is controlled by route leaking or firewalls | Overlap still needs translation to interconnect |
| Layer 2 tunneling (VXLAN, L2TP) | Extends a Layer 2 domain across routed infrastructure | Larger failure domain, broadcast propagation |
| Proxy or gateway devices | Protocol-aware gateways (for example OPC UA aggregating servers) present a single unified address | Adds an application-layer component |
| Dual-homed controllers | Controller has one NIC for the machine network and one for the plant network | Requires device support and does not translate for other machine devices |

---

### Best Practices Summary

1. Prefer a unique enterprise-wide addressing plan and use NAT only where fixed or overlapping addresses cannot be changed.
2. Choose 1:1 static NAT for bidirectional OT access and PAT only for outbound-only flows.
3. Verify each protocol for embedded addresses, multicast, and broadcast dependencies before deploying NAT.
4. Configure OPC UA endpoint URLs, and use DNS names where possible.
5. Combine NAT with a stateful firewall and explicit allow-lists. NAT alone is not a security boundary.
6. Set keepalives shorter than NAT idle timeouts for long-lived connections.
7. Keep NAT out of hard real-time loops.
8. Deploy redundant NAT gateways with state synchronization when availability requires it.
9. Document the translation matrix, and log translations for asset and incident correlation.
10. Test protocol behavior end to end, including failover, before commissioning.

**Conclusion**

Network Address Translation in OT is primarily a pragmatic integration tool. It resolves overlapping address plans, isolates fixed-address machines, and controls the exposure of individual devices. Static 1:1 NAT is the best fit for TCP-based, initiator-driven industrial protocols, whereas PAT suits outbound-only flows. NAT is a poor fit for Layer 2 protocols (PROFINET RT, GOOSE), multicast-based implicit I/O, and time-sensitive synchronization. It also does not serve as a security control, so it must be paired with zone-and-conduit firewalling. Behavior details such as timeouts, protocol payload handling, and configuration syntax vary by vendor and firmware and should be validated on the target equipment.

**Related Topics**

- Zone and Conduit Model (IEC 62443) and Purdue Model Segmentation
- Industrial Firewalls and Deep Packet Inspection for OT Protocols
- VLAN Design and Inter-VLAN Routing for Industrial Networks
- VRF and Overlapping Address Space Design
- OPC UA Endpoint Configuration and Discovery
- EtherNet/IP Connection Paths and Multicast Configuration
- IPsec and VPN Remote Access with NAT Traversal
- High-Availability Gateways (VRRP, HSRP, Stateful Failover)
- IPv6 Addressing and Transition in Industrial Networks
- Passive Network Monitoring and Asset Discovery in OT