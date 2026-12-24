## Link Aggregation and Port Mirroring


### Overview

Link aggregation combines several physical Ethernet links between two devices into one logical link, increasing bandwidth and providing link-level redundancy. It is standardized in IEEE 802.1AX (formerly IEEE 802.3ad, Clause 43 of 802.3) as Link Aggregation Control Protocol (LACP). Port mirroring (also called SPAN, Switched Port Analyzer) copies frames from one or more source ports or VLANs to a monitor port so that a protocol analyzer, intrusion detection system, or passive OT monitoring sensor can observe traffic without sitting inline.

Both functions appear frequently in industrial networks. Aggregation is used on uplinks between cell switches and distribution or core switches, and toward servers such as historians and SCADA servers. Mirroring is the primary method for network diagnostics and for feeding passive OT asset discovery and anomaly detection tools.

**Key Points**

- A link aggregation group (LAG) increases aggregate capacity, but a single conversation (one flow) is normally limited to the speed of one member link, because frames of a flow are kept on one link to preserve ordering.
- LAG provides fast link-failure recovery (typically well below a second, and often tens of milliseconds with link-down detection), but it is not a replacement for ring redundancy or loop-free topology protocols.
- Mirroring is a diagnostic copy. It can be oversubscribed and drop frames, and it is a security-sensitive feature because it exposes traffic content.
- Neither mechanism guarantees determinism. Cyclic real-time traffic should be validated on the actual hashing and mirroring configuration.

---

### Link Aggregation Fundamentals

#### Purpose

| Goal | How LAG Helps |
| --- | --- |
| More bandwidth | Traffic is distributed across member links, so aggregate throughput approaches the sum of the members for many flows |
| Redundancy | If a member link fails, traffic is redistributed to remaining members |
| Simplified topology | Spanning tree sees one logical link, so parallel links are not blocked |
| Incremental scaling | Members can be added without re-addressing or changing topology |

#### Constraints on Member Ports

Member ports in one LAG normally must share:

- The same speed and duplex.
- The same VLAN configuration (access VLAN or trunk allowed VLANs and native VLAN).
- The same layer 2 settings such as MTU and spanning tree role settings.
- Membership in a single switch (a standard LAG terminates on one device on each side, unless multi-chassis techniques are used).

#### Logical Structure

```mermaid
flowchart LR
    subgraph SwitchA[Switch A]
        A1[Port 1]
        A2[Port 2]
        A3[Port 3]
        AL[Aggregator / LAG 1]
        A1 --- AL
        A2 --- AL
        A3 --- AL
    end
    subgraph SwitchB[Switch B]
        B1[Port 1]
        B2[Port 2]
        B3[Port 3]
        BL[Aggregator / LAG 1]
        B1 --- BL
        B2 --- BL
        B3 --- BL
    end
    A1 === B1
    A2 === B2
    A3 === B3
```

Higher layers (spanning tree, VLAN, routing, IP addressing) treat the LAG as one interface.

---

### LACP (IEEE 802.1AX)

#### Aggregation Modes

| Mode | Protocol | Behavior |
| --- | --- | --- |
| Static (manual, "on") | None | Ports are bundled by configuration. No negotiation, so a miswired or mismatched port is not detected. |
| LACP active | IEEE 802.1AX | Port sends LACPDUs and initiates negotiation. |
| LACP passive | IEEE 802.1AX | Port sends LACPDUs only in response to received LACPDUs. Two passive ends never form a LAG. |
| PAgP | Cisco proprietary | Older Cisco alternative. Not interoperable with LACP. |

**Recommendation:** Use LACP (at least one side active) instead of static mode, because LACPDU exchange verifies that both ends agree on the bundle and detects some miswiring and one-way failures.

#### LACPDU Exchange

LACPDUs are sent to the slow-protocols multicast MAC address `01:80:C2:00:00:02` (EtherType `0x8809`, subtype 1). They are not forwarded by bridges. Each LACPDU carries:

| Field | Description |
| --- | --- |
| Actor system ID | System priority (2 bytes) and MAC address of the sending device |
| Actor key | Administrative value grouping ports that can aggregate |
| Actor port and port priority | Port identifier and priority |
| Actor state | Flags: Activity, Timeout, Aggregation, Synchronization, Collecting, Distributing, Defaulted, Expired |
| Partner information | The actor's view of the remote device |

#### Timers

| Setting | Transmission Interval | Timeout (3 missed) |
| --- | --- | --- |
| Fast | 1 s | 3 s |
| Slow | 30 s | 90 s |

Fast LACP shortens failure detection when a failure does not produce a link-down event (for example, a fault inside a media converter or a unidirectional fiber failure). Physical link-down still triggers immediate removal on most platforms.

#### Port States and Selection

Ports are selected into an aggregator when their actor and partner keys and system IDs match. The device with the lower system priority (numerically lower value, tiebreak on MAC address) controls the port selection when more members are configured than the maximum active. Standby members can be held in reserve, with a limit typically of 8 active ports per LAG on many platforms (the standard permits up to 16 candidate links, with 8 active, and vendor implementations vary).

```mermaid
stateDiagram-v2
    [*] --> Detached
    Detached --> Waiting: LACPDU partner info received
    Waiting --> Attached: keys match, selected
    Attached --> Collecting: sync flag set
    Collecting --> CollectingDistributing: partner collecting
    CollectingDistributing --> Detached: link down or LACPDU timeout
    Attached --> Detached: partner mismatch
```

This simplified diagram is not the full mux state machine defined in 802.1AX.

---

### Traffic Distribution (Hashing)

A LAG does not spread individual frames evenly. It applies a hash function to fields of each frame and maps the result to one member link, so that all frames of a given flow use the same link and stay in order.

#### Common Hash Inputs

| Hash Mode | Fields Used | Suited To |
| --- | --- | --- |
| src-mac | Source MAC | Many different senders on a segment |
| dst-mac | Destination MAC | Many receivers |
| src-dst-mac | Source and destination MAC | General layer 2 traffic |
| src-dst-ip | Source and destination IP | Routed or IP-heavy traffic |
| src-dst-ip + L4 ports | IP addresses and TCP/UDP ports | Best flow granularity |

The link selection is commonly:

$$Link_{index} = Hash(fields)\ \bmod\ N_{active}$$

where $N_{active}$ is the number of active member links. When a member fails, $N_{active}$ changes and many flows are remapped to different links.

#### Consequences for Industrial Traffic

- **Few flows, poor balance.** A single SCADA server polling one PLC uses one flow, which occupies one member link. Adding links does not raise the throughput of that flow.
- **Polarization.** Traffic between few MAC pairs can hash onto the same link, leaving other members idle.
- **Layer 2 industrial protocols.** PROFINET RT, EtherCAT, and GOOSE frames carry no IP addresses, so hashing depends on MAC addresses. Multicast and broadcast frames typically hash on the destination MAC to a single member, which limits the balance.
- **Ordering.** Keeping a flow on one link preserves frame order, which real-time protocols depend on.

**Example:** A LAG has 4 members of 1 Gbit/s. Twenty flows of equal 100 Mbit/s hash across the members. A perfectly even hash gives 5 flows per link, or 500 Mbit/s per link. A single 1.5 Gbit/s flow cannot exceed 1 Gbit/s, because it stays on one member.

$$Throughput_{single\ flow} \le R_{member}$$



$$Throughput_{aggregate} \le N \times R_{member}$$

The aggregate limit is reached only with enough evenly hashed flows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Hash-based flow distribution across LAG members">
<title>Hash-Based Flow Distribution in a LAG (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">Hash-Based Flow Distribution in a LAG (svg_diagram)</text>
<rect x="30" y="60" width="90" height="30" fill="#fdebd0" stroke="#b9770e" />
<text x="75" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Flow A</text>
<rect x="30" y="110" width="90" height="30" fill="#d5f5e3" stroke="#1e8449" />
<text x="75" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Flow B</text>
<rect x="30" y="160" width="90" height="30" fill="#d6eaf8" stroke="#1f618d" />
<text x="75" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Flow C</text>
<rect x="30" y="210" width="90" height="30" fill="#fadbd8" stroke="#c0392b" />
<text x="75" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Flow D</text>
<rect x="220" y="100" width="110" height="80" fill="#e8daef" stroke="#6c3483" />
<text x="275" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Hash function</text>
<text x="275" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">mod N active links</text>
<line x1="120" y1="75" x2="220" y2="120" stroke="#333" stroke-width="1.5" />
<line x1="120" y1="125" x2="220" y2="130" stroke="#333" stroke-width="1.5" />
<line x1="120" y1="175" x2="220" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="120" y1="225" x2="220" y2="160" stroke="#333" stroke-width="1.5" />
<rect x="440" y="60" width="150" height="36" fill="#fdebd0" stroke="#b9770e" />
<text x="515" y="83" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Member 1: Flow A, Flow D</text>
<rect x="440" y="120" width="150" height="36" fill="#d5f5e3" stroke="#1e8449" />
<text x="515" y="143" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Member 2: Flow B</text>
<rect x="440" y="180" width="150" height="36" fill="#d6eaf8" stroke="#1f618d" />
<text x="515" y="203" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Member 3: Flow C</text>
<line x1="330" y1="125" x2="440" y2="78" stroke="#333" stroke-width="1.5" />
<line x1="330" y1="140" x2="440" y2="138" stroke="#333" stroke-width="1.5" />
<line x1="330" y1="155" x2="440" y2="198" stroke="#333" stroke-width="1.5" />
<text x="320" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Each flow stays on one member. Uneven hashing can leave a member idle.</text>
</svg>

---

### Failure Behavior and Convergence

| Event | Behavior |
| --- | --- |
| Member link down (physical) | Port removed from the aggregator immediately. Flows on that link are rehashed to the remaining members. Typical recovery is in the range of milliseconds to a few hundred milliseconds, and it varies by platform [Unverified: vendor and hardware dependent]. |
| Member fails without link-down (for example in a media converter) | Detected by LACPDU timeout: about 3 s with fast timers, or up to 90 s with slow timers. |
| All members fail | LAG goes down, and spanning tree or routing reconverges through alternate paths. |
| Member restored | With LACP, it rejoins after negotiation. Some traffic is rehashed and can be reordered briefly. |
| Mismatched configuration | Ports are held out of the LAG (LACP), or a static LAG can cause loops or black-holing. |

**Industrial note:** Failover of a LAG changes the path of some flows. Cyclic protocols with tight watchdogs (for example an EtherNet/IP connection with an RPI of 2 ms and a timeout multiplier of 4) can lose a connection during a LAG rebalance that takes longer than the watchdog. Validate the failover time against the shortest watchdog in the system.

#### Comparison with Industrial Redundancy Protocols

| Property | LAG (LACP) | RSTP | MRP / HSR / PRP |
| --- | --- | --- | --- |
| Topology | Parallel links between two devices | General mesh or ring | Ring (MRP), ring or connected rings (HSR), dual parallel networks (PRP) |
| Purpose | Bandwidth and link redundancy | Loop prevention with path redundancy | Fast ring recovery or zero-time recovery |
| Recovery | ms to hundreds of ms for link loss | Typically seconds (RSTP), faster with tuning | MRP: 200 ms or 500 ms profiles. HSR and PRP: zero recovery time |
| Protects against switch failure | No (single device at each end) | Yes | Yes |

LAG protects against link and port failure, not device failure. Combining LAG with device-level redundancy requires multi-chassis link aggregation.

---

### Multi-Chassis Link Aggregation

Multi-chassis LAG (MLAG, also vPC on Cisco Nexus, VSS or StackWise Virtual on Catalyst, MC-LAG, and Distributed Trunking on HPE) allows the members of one LAG to terminate on two different physical switches that present themselves as a single LACP partner.

- Removes the single switch as a point of failure.
- Requires a peer link between the two switches and a consistent configuration.
- Implementation is proprietary and varies by vendor.
- Industrial-grade switches often support MLAG only on higher-end models.

```mermaid
flowchart TD
    S1[Server / Historian] -->|LAG member 1| C1{{Core Switch 1}}
    S1 -->|LAG member 2| C2{{Core Switch 2}}
    C1 <-->|Peer link| C2
    C1 --> D1[Distribution]
    C2 --> D1
```

---

### Configuration Examples

#### Cisco IOS-Style LACP Port Channel



```
! Create an LACP port-channel from two interfaces
interface range GigabitEthernet1/0/23 - 24
 channel-group 1 mode active
 channel-protocol lacp

interface Port-channel1
 description Uplink to Distribution
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30

! Hash on source and destination IP and L4 ports where the platform supports it
port-channel load-balance src-dst-ip

! Fast LACP timers (per interface, platform dependent)
interface range GigabitEthernet1/0/23 - 24
 lacp rate fast

! Verification
show etherchannel summary
show lacp neighbor
show etherchannel load-balance
```

Syntax and available hash options vary by platform and software version. Industrial switches from Hirschmann, Moxa, Siemens SCALANCE, and others use different command-line or web-interface terms, commonly "Link Aggregation," "Trunk," or "Port Channel."

#### Linux Bonding (802.3ad Mode)

```bash
# Create an LACP bond with fast timers and layer 3+4 hashing
sudo ip link add bond0 type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer3+4

# Members must be down before being enslaved
sudo ip link set eth1 down
sudo ip link set eth2 down
sudo ip link set eth1 master bond0
sudo ip link set eth2 master bond0

sudo ip addr add 192.168.10.5/24 dev bond0
sudo ip link set bond0 up

# Verification
cat /proc/net/bonding/bond0
```

**Output:** `/proc/net/bonding/bond0` lists the bonding mode (`IEEE 802.3ad Dynamic link aggregation`), the aggregator ID, each member's link status, and LACP partner information. `miimon 100` polls link state every 100 ms.

#### Linux Bonding Mode Selection

| Mode | Name | Switch Support Needed | Note |
| --- | --- | --- | --- |
| 0 | balance-rr | Static LAG | Round-robin per packet. Can reorder frames, so it is unsuitable for real-time protocols. |
| 1 | active-backup | None | Simple failover with no bandwidth gain. Often preferred for controllers and gateways. |
| 2 | balance-xor | Static LAG | Hash-based |
| 4 | 802.3ad | LACP | Standard aggregation |
| 5 | balance-tlb | None | Adaptive transmit balancing |
| 6 | balance-alb | None | Adaptive transmit and receive balancing |

For industrial hosts (gateways, edge servers), `active-backup` is common when the switch does not support LACP or when predictable behavior matters more than bandwidth.

---

### Design Guidance for Link Aggregation

1. Use LACP rather than static mode, and configure fast timers where failure detection without a link-down event matters.
2. Select a hash mode that matches the traffic: layer 3 and 4 hashing for IP-based supervisory traffic, and MAC-based hashing for layer 2 protocols.
3. Aggregate links of the same speed and media type. Mixed speeds are generally not supported.
4. Keep the number of members to what the traffic requires. Powers of two (2, 4, 8) tend to distribute hash results more evenly on some hardware [Inference: depends on the hash implementation].
5. Route members over diverse physical paths (separate cables, conduits, and line cards) so one physical event does not remove the entire LAG.
6. Include LAG failover time in the timing budget for cyclic connections.
7. Do not use LAG to bypass spanning tree or ring protocols. Loops formed by mismatched or misconfigured LAGs cause broadcast storms.
8. Use MLAG or device-level redundancy protocols when switch failure must be tolerated.
9. Monitor per-member utilization, LACP state, and error counters.

---

### Port Mirroring Fundamentals

Port mirroring duplicates traffic from a source to a destination (monitor) port, where a sniffer, IDS, or OT monitoring sensor is attached.

#### Mirroring Types

| Type | Also Called | Source | Destination | Notes |
| --- | --- | --- | --- | --- |
| Local SPAN | Port mirroring | Ports or VLANs on the same switch | A port on the same switch | Most common |
| VLAN-based SPAN (VSPAN) |  | All ports in a VLAN | Local port | Captures all traffic of a VLAN, and can double-count frames that traverse more than one port |
| RSPAN | Remote SPAN | Ports on one switch | Reflected through a dedicated VLAN to a destination port on another switch | Uses a special RSPAN VLAN across trunks |
| ERSPAN | Encapsulated Remote SPAN | Ports on one device | Encapsulated in GRE and routed to a remote collector | Crosses layer 3 boundaries, and platform support varies |
| Network TAP | Test Access Point | Physical link | Monitor port(s) | Hardware device, not a switch feature |

#### Direction

| Direction | Captured Frames |
| --- | --- |
| Ingress (RX) | Frames received on the source port |
| Egress (TX) | Frames transmitted on the source port |
| Both | Frames in both directions |

```mermaid
flowchart LR
    PLC[PLC] -->|Port 1 - source| SW{{Managed Switch}}
    HMI[HMI] -->|Port 2 - source| SW
    SW -->|Port 3 - uplink| Core[Core Network]
    SW -.->|Copy of traffic from ports 1 and 2| Mon[Port 8 - Monitor: Sensor / Wireshark]
```

#### Mirroring Behavior and Limits

- The mirrored copy is best effort. If the monitor port is oversubscribed, the switch drops mirrored frames, but it does not drop the production frames.
- **Oversubscription example:** Mirroring two 1 Gbit/s ports in both directions can generate up to 4 Gbit/s of copied traffic in the worst case, toward a 1 Gbit/s monitor port.

$$Load_{mirror,max} = N_{sources} \times R \times 2_{(RX+TX)}$$

For 2 sources at 1 Gbit/s duplex, $2 \times 1 \times 2 = 4$ Gbit/s. The monitor port can carry at most 1 Gbit/s per direction, and mirrored traffic uses only the transmit direction of the monitor port, so overflow is discarded.

- **Frame alterations:** Mirrored frames may lose or gain VLAN tags depending on configuration. Errored frames (bad CRC, runts, giants) are usually not mirrored.
- **Timing:** Mirroring adds variable delay and can reorder frames relative to the original. Timestamps taken at the monitor port are not accurate for microsecond-level measurements (use a hardware timestamping TAP or capture card).
- **Control frames:** Some platforms do not mirror frames such as LLDP, STP BPDUs, LACPDUs, or PTP unless explicitly configured [Unverified: varies by vendor].
- **Impact on switch load:** On most modern ASIC-based switches, mirroring is done in hardware with negligible effect on forwarding. On some platforms with limited resources, a large mirror session can consume CPU or reduce throughput.
- **Session limits:** Switches support a limited number of concurrent sessions, often two to four.

#### Mirroring a LAG

Mirroring a LAG requires care:

- Mirror each member port, or the port-channel interface if the platform supports it.
- Traffic in a flow uses a single member, but different flows are spread across members. Capturing only one member yields a partial view.
- Because the monitor port receives frames from several members, its capacity must handle the combined rate.

---

### Configuration Examples for Port Mirroring

#### Cisco IOS-Style



```
! Mirror ports 1 and 2 (both directions) to port 8
monitor session 1 source interface GigabitEthernet1/0/1 - 2 both
monitor session 1 destination interface GigabitEthernet1/0/8

! VLAN-based session (ingress only to avoid duplication)
monitor session 2 source vlan 10 rx
monitor session 2 destination interface GigabitEthernet1/0/9

! Verification
show monitor session all
```

#### Linux Software Mirroring with `tc`

Software mirroring is useful on a Linux bridge or gateway that lacks a hardware mirror feature.

```bash
# Mirror ingress traffic of eth1 to eth3
sudo tc qdisc add dev eth1 handle ffff: ingress
sudo tc filter add dev eth1 parent ffff: protocol all u32 match u32 0 0 \
     action mirred egress mirror dev eth3

# Mirror egress traffic of eth1 to eth3
sudo tc qdisc add dev eth1 handle 1: root prio
sudo tc filter add dev eth1 parent 1: protocol all u32 match u32 0 0 \
     action mirred egress mirror dev eth3
```

**Output:** After the commands, frames entering and leaving `eth1` are duplicated to `eth3`, where a capture tool sees both directions. Software mirroring consumes host CPU and is affected by offloads, so it is not suitable for line-rate capture at high speeds.

#### Capture on the Monitor Port

```bash
# The monitor NIC should not have an IP address or send traffic
sudo ip link set eth3 promisc on
sudo ethtool -K eth3 gro off lro off       # avoid merged frames that hide the true wire packets
sudo tcpdump -i eth3 -n -w capture.pcap -s 0

# Filter examples
sudo tcpdump -i eth3 -n 'tcp port 502'      # Modbus TCP
sudo tcpdump -i eth3 -n 'ether proto 0x8892' # PROFINET
sudo tcpdump -i eth3 -n 'udp port 2222'     # EtherNet/IP implicit I/O
```

**Wireshark display filters for OT captures:**

| Filter | Purpose |
| --- | --- |
| `modbus` | Modbus TCP |
| `cip` or `enip` | EtherNet/IP and CIP |
| `pn_rt` | PROFINET real-time |
| `goose` | IEC 61850 GOOSE |
| `s7comm` | Siemens S7 communication |
| `lacp` | LACP frames |
| `tcp.analysis.retransmission` | Retransmissions (can also be artifacts of mirroring duplication) |

---

### Network TAPs Compared with Port Mirroring

| Property | SPAN / Mirror Port | Passive TAP (Copper or Fiber) | Aggregating / Active TAP |
| --- | --- | --- | --- |
| Cost | No extra hardware | Additional device | Additional device |
| Frame fidelity | May drop frames, may omit errored frames | Full copy including errors | Full copy, may buffer |
| Timing accuracy | Variable | High (especially with hardware timestamps) | Depends on device |
| Inline risk | None | Fail-open design available | Requires power, and fail-open is typical |
| Impact on switch | Uses a switch port and session | None | None |
| Sessions limit | Limited by switch | Not limited | Not limited |
| Best use | Ad hoc troubleshooting, monitoring for asset discovery | Forensics, compliance, tight timing analysis | Combining both directions into one monitor port |

A TAP is preferable where traffic must be captured without loss on critical links. A mirror port suits quick diagnostics and continuous passive monitoring of moderate loads.

---

### Passive OT Monitoring Architecture

Industrial security and asset-visibility tools (for example Claroty, Nozomi Networks, Dragos, Microsoft Defender for IoT, and open-source tools such as Zeek and Suricata) rely on mirrored traffic.

```mermaid
flowchart TD
    C1[Cell Switch 1] -->|SPAN / RSPAN| Agg{{Aggregation Switch}}
    C2[Cell Switch 2] -->|SPAN / RSPAN| Agg
    C3[Cell Switch 3] -->|SPAN / RSPAN| Agg
    Agg -->|Monitor port| Sensor[Passive OT Sensor]
    Sensor -->|Management network, separate port| Console[Central Console / SIEM]
```

**Design points:**

- Place sensors at aggregation or choke points (for example the Level 2 to Level 3 boundary in the Purdue model) to see north-south traffic, and at cell switches to see east-west traffic.
- Use a dedicated management interface for the sensor, separate from the capture interface, so the capture port carries no outgoing traffic.
- Mirror only what the tool needs (relevant VLANs and ports) to reduce oversubscription.
- Where mirrored traffic must reach a remote sensor, use RSPAN or ERSPAN, and budget the bandwidth on the trunks it crosses. Mirrored traffic competes with production traffic on those links, so give it a low QoS class.
- Deduplicate: in VSPAN or multi-point mirroring, a frame crossing several switches appears several times, and the analysis tool must handle duplicates.

---

### Security Considerations

| Concern | Detail | Mitigation |
| --- | --- | --- |
| Traffic exposure | The monitor port carries a full copy of the mirrored traffic, including unencrypted credentials and process data | Physically secure the monitor port, disable unused ports, and use dedicated sensor hardware |
| Unauthorized mirror sessions | An attacker with switch management access can enable mirroring to sniff traffic | Restrict management access (AAA, role-based access, management VLAN), and log configuration changes |
| Injection through the monitor port | On some switches the monitor port still accepts inbound frames | Configure the destination to ignore inbound traffic where supported, or use a data diode or receive-only TAP |
| LACP spoofing | A rogue device sending LACPDUs may try to form a bundle | Disable LACP on access ports, use port security, and shut down unused ports |
| Loops from misconfigured LAG | Static LAG on one side and independent ports on the other creates a loop | Use LACP, and verify configuration on both ends before connecting cables |
| Mirror bandwidth abuse | Large mirror sessions can consume uplink capacity | Apply QoS to RSPAN and ERSPAN traffic |

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| LAG does not form | Mode mismatch (both passive, or static versus LACP), differing speed, duplex, VLAN, or key | `show etherchannel summary`, `show lacp neighbor` |
| LAG member stays in standby or "suspended" | Configuration mismatch with other members, or partner not sending LACPDUs | Compare member settings and partner state |
| One member carries most traffic | Poor hash distribution, or a few large flows | Change the hash mode, add flow diversity, review the hash inputs |
| Throughput of one transfer does not increase after adding links | A single flow maps to one member | Use multiple parallel flows, or a faster physical link |
| Brief outages during LAG member changes | Rehashing and rebalancing | Measure failover time, and adjust timers and watchdogs |
| Broadcast storm after connecting LAG | Static LAG on one side, loop through an unbundled peer | Disconnect, correct configuration, use LACP |
| Mirror port shows no traffic | Wrong source or direction, session not enabled, or the destination port is down | `show monitor session`, link state |
| Mirror capture missing frames | Monitor port oversubscribed, frames with errors not mirrored, or a session limit | Port counters, reduce sources, switch to a TAP |
| Duplicate packets in the capture | VSPAN or both directions on multiple ports in the same path | Mirror ingress only, or deduplicate in the analysis tool |
| VLAN tags missing in the capture | Mirror or capture NIC strips tags | Enable tag retention in the mirror session, and disable VLAN offload on the NIC |
| Inaccurate timing in captures | Mirroring introduces variable delay | Use a hardware timestamping TAP |

---

### Best Practices Summary

1. Use LACP instead of static aggregation, with fast timers where failure detection needs it.
2. Match the hash mode to the traffic type, and remember that a single flow is limited to one member link.
3. Do not use LAG as a substitute for ring or mesh redundancy protocols. Combine them deliberately, and test failover.
4. Verify that LAG failover time fits inside the shortest connection watchdog in the plant.
5. Use MLAG or comparable technology when device redundancy is required, accepting vendor-specific behavior.
6. Mirror only the necessary ports and VLANs, and check the oversubscription ratio before enabling sessions.
7. Use TAPs for lossless or timing-critical captures, and mirror ports for routine monitoring.
8. Protect switch management and monitor ports, because both can expose or alter traffic.
9. Keep sensor capture interfaces receive-only, with separate management interfaces.
10. Document every LAG and mirror session, including members, hash mode, sources, and destinations.

**Conclusion**

Link aggregation increases uplink capacity and protects against link failure by combining parallel links into one logical interface, with LACP providing negotiation and failure detection. Its flow-based hashing preserves frame order but limits a single flow to one member, so it helps most where many flows share an uplink. Port mirroring gives non-intrusive visibility into industrial traffic for diagnostics and passive security monitoring, but it is best effort and can drop frames under oversubscription, whereas TAPs give full-fidelity capture. Both features can affect determinism and security if applied carelessly, so designs should account for failover timing, hash behavior, capture capacity, and access control. Feature availability, limits, defaults, and syntax vary by vendor and firmware and should be verified on the deployed equipment.

**Related Topics**

- Multi-Chassis Link Aggregation (MLAG, vPC) Design
- Spanning Tree Protocols (RSTP, MSTP) in Industrial Networks
- Ring Redundancy: MRP, HSR, and PRP
- Passive OT Network Monitoring and Asset Discovery
- Network TAPs and Packet Capture Architecture
- VLAN Trunking and Inter-VLAN Design
- Quality of Service and Traffic Prioritization
- Storm Control and Broadcast Domain Design
- Industrial Switch Management Security (AAA, SNMPv3, Port Security)
- Zeek and Suricata for OT Protocol Analysis