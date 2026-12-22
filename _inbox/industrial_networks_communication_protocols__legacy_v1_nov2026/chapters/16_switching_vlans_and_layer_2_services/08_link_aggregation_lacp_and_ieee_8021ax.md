## Link Aggregation: LACP and IEEE 802.1AX

### Overview

**Link Aggregation** combines multiple physical Ethernet links between two systems into a single logical link called a **Link Aggregation Group (LAG)**. The LAG presents one logical interface to the MAC client (a bridge relay, a VLAN interface, or an IP stack), which provides:

- **Increased aggregate bandwidth**, because traffic is spread across the member links.
- **Link redundancy**, because the failure of one member removes only that member's capacity and the LAG stays up.
- **Simplified topology**, because spanning tree sees one logical link instead of several parallel links that it would otherwise block.

**IEEE 802.1AX** is the standard that defines link aggregation. It supersedes the original IEEE 802.3ad clause (Clause 43 of IEEE 802.3-2000 to 802.3-2005), which was moved to the 802.1 working group. The current revision is IEEE 802.1AX-2020, which also incorporates the former 802.1AXbk (Distributed Resilient Network Interconnect, DRNI) amendment content. Earlier revisions include 802.1AX-2008 and 802.1AX-2014. "802.3ad" remains a common informal name for LACP, and many vendors use it in their command syntax.

The **Link Aggregation Control Protocol (LACP)** is the standardized protocol that dynamically negotiates and monitors the membership of a LAG between two directly connected systems. LACP frames are called **LACPDUs**.

**Key Points**

- A LAG does not increase the speed of a single flow. Each flow is carried by one member link, so a single TCP session on a 4 × 1 Gbit/s LAG is still limited to about 1 Gbit/s.
- LACP is optional. Static (manual) aggregation is possible but provides no negotiation or misconfiguration detection.
- Members of one LAG must run at the same speed and in full-duplex mode. Mixed-speed membership is not supported by the standard.
- In industrial networks, link aggregation is used on backbone uplinks, between core switches, and to servers (historians, SCADA servers, virtualization hosts). It is generally not used between PLCs and I/O devices running real-time protocols, where ring or seamless redundancy protocols are more common.

### Architecture

#### Sublayer Placement

The Link Aggregation sublayer sits between the MAC client and the individual MAC instances:

```mermaid
flowchart TB
    A["MAC Client (bridge relay, IP, VLAN interface)"]
    B["Aggregator (logical MAC, single MAC address)"]
    C["Frame Distributor / Frame Collector"]
    D["Aggregator Parser / Multiplexer"]
    E["Link Aggregation Control (LACP state machines)"]
    F1["MAC 1 / PHY 1"]
    F2["MAC 2 / PHY 2"]
    F3["MAC 3 / PHY 3"]
    A --> B
    B --> C
    C --> D
    D --> F1
    D --> F2
    D --> F3
    E -.controls.-> D
    E -.exchanges LACPDUs.-> F1
    E -.exchanges LACPDUs.-> F2
    E -.exchanges LACPDUs.-> F3
```

| Component | Function |
| --- | --- |
| **Aggregator** | The logical interface presented to the MAC client. It has one MAC address and one aggregator identifier |
| **Frame Distributor** | Selects an egress member link for each transmitted frame |
| **Frame Collector** | Receives frames from all member links and passes them to the MAC client in order within each conversation |
| **Aggregator Parser/Multiplexer** | Routes LACPDUs and Marker PDUs to the control entity and data frames to the collector |
| **Control entity (LACP)** | Runs the protocol state machines, negotiates membership, and enables or disables collecting and distributing per port |

#### Key Identifiers

| Identifier | Description |
| --- | --- |
| **System ID** | System Priority (16 bits, default 32768) plus the system MAC address (48 bits). The lower value wins when two systems must decide who controls selection |
| **Port ID** | Port Priority (16 bits, default 32768) plus the port number (16 bits) |
| **Operational Key** | A 16-bit value. Only ports that share the same key (and operate at the same speed and duplex) on a system can be aggregated together |
| **Actor / Partner** | In LACP terminology, the *actor* is the local system and the *partner* is the remote system |

The **System ID** is composed as:

$$\text{System ID} = (\text{System Priority} \ll 48) + \text{System MAC}$$

The key is locally significant. Two directly connected systems do not need to use the same key number, but all ports on one system that should join one LAG must use the same key.

### Frame Distribution

#### Conversation Preservation

The standard requires that **frame ordering is preserved within a conversation**, where a conversation is a set of frames that must not be reordered. The distributor therefore applies a deterministic function to header fields so that every frame of one flow is sent over the same member link. Frames of different flows may use different links.

#### Common Hash Inputs

| Hash Method | Header Fields Used | Typical Use |
| --- | --- | --- |
| Source MAC | Source MAC | Many different senders behind a switch |
| Destination MAC | Destination MAC | Many different receivers |
| Source and destination MAC | Both MAC addresses | Layer 2 only networks |
| Source and destination IP | IPv4/IPv6 addresses | Routed or server traffic |
| Layer 4 | IP addresses plus TCP/UDP ports | Best flow-level spread for IP traffic |
| VLAN ID / I-SID / Priority | Tag fields | Distribution by VLAN or service |

A simplified representation of the distribution decision for $N$ active links is:

$$\text{Link Index} = H(\text{fields}) \bmod N$$

where $H$ is a hash function. The standard does not mandate a specific algorithm, so the exact function, the default hash inputs, and available options are vendor-specific.

**Key Points**

- A hash can produce **uneven distribution**. With a few flows (for example one SCADA server talking to one historian), most or all traffic may land on a single member link.
- The hash in each direction is chosen independently by each system. Traffic from A to B and from B to A can use different member links.
- When $N$ changes (a member fails or joins), the modulo result changes, which can move many flows to different links. Some vendors use resilient or consistent hashing to limit this. [Inference: availability and behavior depend on the platform.]
- Unicast, multicast, and broadcast frames are all sent on one member link each, so broadcast and multicast traffic is not duplicated across the LAG.

#### Throughput Reasoning

For $n$ active members, each with rate $R$, the **maximum aggregate** capacity is:

$$C_{LAG} = n \times R$$

The **maximum for one flow** remains:

$$C_{flow} \le R$$

For example, a LAG of $4 \times 1\ \text{Gbit/s}$ offers up to $4\ \text{Gbit/s}$ in aggregate, but a single flow cannot exceed $1\ \text{Gbit/s}$. If one member fails, the capacity becomes $3\ \text{Gbit/s}$, and any flow previously on the failed link is redistributed.

### LACP Protocol Details

#### LACPDU Transport

| Property | Value |
| --- | --- |
| Destination MAC | `01:80:C2:00:00:02` (Slow Protocols multicast address, not forwarded by bridges) |
| EtherType | `0x8809` (Slow Protocols) |
| Subtype | `0x01` for LACP (`0x02` for Marker protocol) |
| Frame is untagged | LACPDUs are sent without a VLAN tag on the member link |

#### LACPDU Contents

| Field | Description |
| --- | --- |
| Actor information | Actor system priority and ID, key, port priority and number, and state flags |
| Partner information | The actor's current view of the partner's same fields |
| Collector information | Maximum delay for the collector |
| Terminator | End of PDU marker |

The **Actor State** is an 8-bit field:

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | LACP_Activity | 1 = Active mode, 0 = Passive mode |
| 1 | LACP_Timeout | 1 = Short timeout, 0 = Long timeout |
| 2 | Aggregation | 1 = port is potentially aggregatable, 0 = individual link |
| 3 | Synchronization | 1 = port is in sync with the partner and attached to the right aggregator |
| 4 | Collecting | 1 = port is accepting frames from the link |
| 5 | Distributing | 1 = port is sending frames on the link |
| 6 | Default | 1 = actor is using default partner information (no LACPDU received) |
| 7 | Expired | 1 = receive machine is in the expired state |

#### Modes

| Mode | Behavior |
| --- | --- |
| **Active** | The port sends LACPDUs periodically, whether or not the partner is sending them |
| **Passive** | The port sends LACPDUs only after it receives one from the partner |

At least one side must be **Active** for a LAG to form. Two **Passive** ends never begin negotiation. Using Active on both ends is the common recommendation.

#### Timers

| Timer | Fast (Short) | Slow (Long) |
| --- | --- | --- |
| Transmission interval | 1 s | 30 s |
| Timeout (3 × interval) | 3 s | 90 s |

The timeout is:

$$T_{timeout} = 3 \times T_{interval}$$

Short timeouts detect a failed partner or a unidirectional link faster, which matters when link failure is not visible at the physical layer (for example media converters or intermediate devices). Short timeouts increase protocol load slightly, and some platforms limit the number of fast-timer ports.

#### Port State Machines

The standard defines several cooperating state machines per port:

| State Machine | Role |
| --- | --- |
| **Receive machine** | Processes incoming LACPDUs, tracks the partner state, and handles timeouts (states such as Initialize, Port Disabled, Expired, Lacp Disabled, Defaulted, Current) |
| **Periodic Transmission machine** | Schedules LACPDUs at the fast or slow rate |
| **Selection logic** | Chooses the aggregator for a port based on key, speed, duplex, and partner identity |
| **Mux machine** | Controls attachment to the aggregator and enabling of collecting and distributing (states Detached, Waiting, Attached, Collecting/Distributing, or Collecting and Distributing separately in coupled/independent control) |
| **Transmit machine** | Builds and sends LACPDUs, rate-limited to a maximum number per second |

```mermaid
stateDiagram-v2
    [*] --> Detached
    Detached --> Waiting: Port selected for an aggregator
    Waiting --> Attached: Wait-while timer expires and Ready
    Attached --> CollectingDistributing: Partner in sync, Collecting and Distributing enabled
    CollectingDistributing --> Attached: Partner out of sync
    Attached --> Detached: Selection changes or port disabled
    Waiting --> Detached: Not selected
    CollectingDistributing --> Detached: Port disabled or partner lost
```

#### Negotiation Sequence

```mermaid
sequenceDiagram
    participant A as Switch A (Active)
    participant B as Switch B (Active)
    A->>B: LACPDU (actor info, partner unknown)
    B->>A: LACPDU (actor info, partner = A)
    Note over A,B: Each side verifies partner info matches and keys are compatible
    A->>B: LACPDU (Synchronization set)
    B->>A: LACPDU (Synchronization set)
    Note over A,B: Collecting and Distributing enabled on both ends
    A-->>B: Periodic LACPDUs (1 s or 30 s)
    B-->>A: Periodic LACPDUs (1 s or 30 s)
```

#### Which Links Are Active: Selection and Standby

A LAG can have more candidate links than the system can use at once (for example, hardware limits the LAG to 8 active members, or the administrator sets a maximum). The system with the **lower System ID** (higher priority) decides which links are active, and it compares **Port IDs** to rank links. Links not selected are placed in a **standby** state. The system can promote a standby link when an active link fails.

| Parameter | Effect |
| --- | --- |
| System Priority | Determines which system makes the selection decisions (lower value wins) |
| Port Priority | Ranks links within the system, with a lower value meaning more preferred |
| Max active links / min active links | Vendor-specific limits. A minimum can force the LAG down if too few links remain, so that traffic fails over to a different path |

#### Marker Protocol and Conversation Handling

The original standard included a **Marker protocol** (subtype `0x02`) to let a distributor confirm that all frames of a conversation sent on one link have been delivered before moving the conversation to another link. IEEE 802.1AX-2014 introduced the **conversation-sensitive collection and distribution (CSCD)** mechanism, which maps conversations (for example by VLAN or service ID) to links via a conversation-to-link map exchanged between partners. Implementation of these options varies, and many devices implement only the basic hash-based distribution.

### Static Aggregation vs. LACP

| Aspect | Static (Manual / "on") | LACP (Dynamic) |
| --- | --- | --- |
| Negotiation | None | Dynamic negotiation through LACPDUs |
| Misconfiguration detection | None. Mismatched ends can create loops or blackholes | Mismatched parameters keep ports out of the LAG |
| Detection of failures not visible at the physical layer | No | Yes, through LACPDU timeout |
| Interoperability | Requires identical settings on both ends | Standardized |
| Use cases | Devices that do not support LACP | Default recommendation between managed switches and servers |

**Key Points**

- A static LAG on one side and an LACP LAG on the other does not form a working aggregation. The LACP side treats the ports as individual links, which can result in loops or inconsistent forwarding.
- A static LAG can mask a unidirectional failure. A link that receives but does not transmit remains in the group until the physical layer fails, and frames sent on it are lost.

### Multi-Chassis Link Aggregation (MLAG / DRNI)

Standard link aggregation connects **two** systems. To protect against failure of an entire switch, many vendors implement **multi-chassis link aggregation**, where one end of the LAG is split across two physical switches that appear as one logical system to the partner.

IEEE 802.1AX-2014 and later define this as **Distributed Resilient Network Interconnect (DRNI)**, built around:

| Element | Description |
| --- | --- |
| **Portal** | The set of systems (up to three in the standard) that appear as one logical system |
| **Intra-Portal Link (IPL)** | The link between portal systems that carries synchronization traffic and data frames |
| **Distributed Relay** | Function that distributes and collects frames across portal systems |
| **Gateway and aggregator ports** | Logical ports that tie the portal into the network and into the LAG |

```mermaid
flowchart TB
    subgraph Portal["Portal (appears as one system)"]
        S1["Switch 1"]
        S2["Switch 2"]
        S1 ---|"Intra-Portal Link"| S2
    end
    Access["Access Switch or Server (standard LACP LAG)"]
    Access ---|"LAG member 1"| S1
    Access ---|"LAG member 2"| S2
```

Vendor implementations use names such as MLAG, vPC (Cisco Virtual Port Channel), VLT (Dell), MC-LAG, SMLT (Avaya/Extreme), and Virtual Chassis. They are **proprietary or partially standardized**, and protocol details, failure behavior, and interoperability between vendors differ. Do not assume that two vendors' multi-chassis implementations can form a portal with each other.

**Key Points**

- The partner device (server, access switch) sees a normal LACP LAG and needs no special support.
- The portal must handle split-brain conditions (loss of the IPL while both switches are alive) using a vendor-specific mechanism such as a keepalive link or dual-active detection.
- Industrial backbones with two redundant cores often use multi-chassis aggregation to remove spanning tree blocked links from the data path, but spanning tree is typically still left enabled as a safety net.

### Interaction with Other Layer 2 Features

| Feature | Interaction |
| --- | --- |
| **Spanning tree (STP/RSTP/MSTP)** | The LAG is treated as a single port with a single path cost (often derived from the aggregate speed or the member speed, depending on vendor and cost method). A member failure may change the cost and trigger a topology change on some platforms. |
| **VLANs and trunking** | Trunk and access settings apply to the logical interface. All members inherit the same VLAN configuration. |
| **Quality of Service (PCP/DSCP)** | Queueing and scheduling are applied per physical member port. A LAG does not provide a single shared queue across members. |
| **Port security / 802.1X** | Typically configured on the logical interface, though behavior varies by platform. |
| **Storm control** | Commonly applied per physical port, so effective limits per LAG depend on the platform. |
| **Jumbo frames / MTU** | MTU must match across all members and on the partner. |
| **Energy Efficient Ethernet and other PHY features** | Should be consistent across members. |

### Configuration Examples

Syntax differs by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Linux Bonding (802.3ad Mode)

```bash
# Create an LACP bond with a layer3+4 transmit hash and fast LACP rate
ip link add bond0 type bond mode 802.3ad \
    miimon 100 lacp_rate fast xmit_hash_policy layer3+4
ip link set eth0 down
ip link set eth1 down
ip link set eth0 master bond0
ip link set eth1 master bond0
ip link set bond0 up
ip addr add 192.168.10.5/24 dev bond0
```

```bash
# Inspect LACP status, partner information, and aggregator IDs
cat /proc/net/bonding/bond0
```

**Output** (illustrative, abbreviated):

```text
Bonding Mode: IEEE 802.3ad Dynamic link aggregation
Transmit Hash Policy: layer3+4 (1)
MII Status: up
LACP active: on
LACP rate: fast

802.3ad info
Active Aggregator Info:
        Aggregator ID: 1
        Number of ports: 2
        Actor Key: 9
        Partner Key: 1001
        Partner Mac Address: 00:11:22:33:44:00

Slave Interface: eth0
MII Status: up
Speed: 1000 Mbps
Duplex: full
```

#### Linux Bridge Equivalent with systemd-networkd

```ini
# /etc/systemd/network/10-bond0.netdev
[NetDev]
Name=bond0
Kind=bond

[Bond]
Mode=802.3ad
LACPTransmitRate=fast
TransmitHashPolicy=layer3+4
MIIMonitorSec=0.1s
```

#### Cisco-Style CLI Illustration

```text
! Define the logical interface and add members with LACP active
interface range GigabitEthernet1/0/1 - 2
 channel-group 1 mode active
 ! 'passive' = respond only; 'on' = static, no LACP

interface Port-channel1
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30

! Global load-balance method (platform-specific options)
port-channel load-balance src-dst-ip

! Optional per-port parameters
interface GigabitEthernet1/0/1
 lacp port-priority 100
 lacp rate fast
```

```text
show etherchannel summary
show lacp neighbor
show lacp counters
show interfaces port-channel 1
```

**Output** (illustrative, abbreviated):

```text
Group  Port-channel  Protocol    Ports
------+-------------+-----------+-----------------------------------------------
1      Po1(SU)         LACP      Gi1/0/1(P)   Gi1/0/2(P)

Flags: S - Layer2, U - in use, P - bundled in port-channel
```

#### Generic Industrial Managed Switch Parameters

```text
trunk id 1: type = LACP
trunk id 1: members = port 1/1, port 1/2
trunk id 1: LACP mode = active
trunk id 1: LACP timeout = short
trunk id 1: hash = src-dst-ip + L4 ports
trunk id 1: VLANs = tagged 10, 20, 30
```

### Design Considerations for Industrial Networks

#### Sizing and Redundancy

- Compute expected peak flow-level demand and compare it with a single member speed, since one flow cannot exceed one link's rate.
- Provision enough members so that the LAG can still carry peak traffic after the loss of one link ($N+1$ sizing). The capacity after one failure is:

$$C_{degraded} = (n - 1) \times R$$

- Use **diverse physical paths** (different cable routes, line cards, and ideally different switches with multi-chassis aggregation) so that one fault does not remove all members.

#### Consistent Settings

All members of a LAG, and both ends of it, should have matching speed, duplex, MTU, flow control settings, VLAN configuration, and LACP parameters (mode, timer). Mismatches commonly cause members to stay out of the bundle or create asymmetric behavior.

#### Fast Failure Detection

- Rely on physical-layer link-down detection where possible. For paths with media converters, wireless bridges, or intermediate devices that hide a failure, use LACP **fast timers** (3 s detection) or an additional mechanism such as Bidirectional Forwarding Detection or Ethernet OAM (IEEE 802.3ah / 802.1ag), when supported.
- Recovery time after a member failure is typically short for link-down events (tens of milliseconds to a few hundred milliseconds), but it depends on the platform, hash re-computation, and MAC table behavior. [Inference: exact figures vary by vendor and are not guaranteed.]
- LAG failover is typically not deterministic enough for hard real-time cyclic traffic with tight update times. Use ring protocols (MRP, DLR) or seamless redundancy (PRP, HSR) at the device level, and reserve LAG for backbone and server connections.

#### Hash and Traffic Pattern Planning

- Select hash inputs that match the traffic mix. Layer 2 only hashing on a LAG between two routers or two servers sends all traffic on one link because the MAC pair is constant.
- Industrial traffic often has few, long-lived, high-rate flows (for example video, historian replication). Test the real distribution, and consider adding more flows (multiple connections, multi-path protocols) if utilization is uneven.
- Monitor per-member counters to detect imbalance.

#### Protection and Hygiene

- Do not connect members to different, unrelated systems unless a multi-chassis mechanism joins them. Otherwise LACP system IDs differ and the ports will not aggregate (or a static LAG may loop).
- Keep spanning tree enabled. A misconfigured LAG or a looped patch cable can still create a loop that LACP does not prevent.
- Apply storm control and BPDU-related protections on the logical interface and member ports as supported.
- Limit LACP to trusted, inter-switch or server-facing ports. Disable LACP on ports facing untrusted devices to avoid unexpected aggregation attempts.

### Verification and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| LAG does not form | Both ends Passive, mode mismatch (static vs LACP), mismatched keys, different partner systems, speed or duplex mismatch | Set Active on at least one (preferably both) ends, verify the mode, and compare speed and duplex |
| One member stays out of the bundle | Different speed, duplex, VLAN configuration, or MTU from the other members, or the member connects to a different partner | Compare per-port settings and confirm cabling to the same partner |
| Traffic uses only one link | Hash inputs identical across flows (for example a single MAC or IP pair) | Change the hash method, increase flow diversity, or verify counters per member |
| Intermittent loss after failover | Hash redistribution, MAC table not yet relearned, or a partner that does not detect the failure | Use fast timers, verify partner behavior, and check topology change handling |
| MAC flapping on the network | A static LAG on one end and individual links on the other, or a loop through inconsistent aggregation | Make both ends use the same type of aggregation, and inspect MAC move logs |
| Ports show "suspended" or "individual" | LACPDUs not received (partner not running LACP, LACPDUs filtered, or an intermediate device blocking Slow Protocol frames) | Verify that the partner runs LACP and that no device in the path drops frames to `01:80:C2:00:00:02` |
| LACPDUs not seen in a capture | Capture point is behind a NIC offload, or an intermediate bridge does not forward the Slow Protocols address (expected behavior) | Capture directly on the member port with a Slow Protocols filter |
| LAG flaps repeatedly | Marginal cable or optics, short timer on a congested or busy CPU, or LACPDU loss | Check physical layer errors and consider the long timer if the CPU is overloaded |

#### Capture Filters

```bash
# tcpdump: capture LACP frames (EtherType 0x8809, Slow Protocols)
sudo tcpdump -nn -e -i eth0 ether proto 0x8809
```

In Wireshark, use the display filter `lacp` to show LACPDUs and `slow` to show all Slow Protocols traffic.

### Standards and References

| Standard | Content |
| --- | --- |
| IEEE 802.3ad (Clause 43 of IEEE 802.3-2000 to 2005) | Original link aggregation and LACP |
| IEEE 802.1AX-2008 | Link aggregation moved to the 802.1 working group |
| IEEE 802.1AX-2014 | Adds conversation-sensitive collection and distribution and DRNI |
| IEEE 802.1AX-2020 | Current revision, consolidated and maintained (also incorporating errata and updates) |
| IEEE 802.3 Slow Protocols | Defines the `01:80:C2:00:00:02` address and EtherType `0x8809` |
| IEEE 802.1Q | Bridges and VLANs, which use LAG as a bridge port |

**Conclusion**

Link aggregation with LACP provides standardized bundling of parallel Ethernet links into one logical interface, delivering higher aggregate capacity, link-level redundancy, and a simpler spanning tree topology. Its limits matter in design: a single flow uses only one member, distribution depends on the hash function and traffic mix, and failover is fast but not deterministic enough for tight real-time control cycles. In industrial networks it fits best on backbone links, between core switches, and on server connections, using active LACP on both ends, consistent member settings, fast timers where physical-layer detection is unreliable, and multi-chassis aggregation where switch-level redundancy is needed. Behavior details such as hash defaults, failover timing, and multi-chassis implementation vary by vendor, so validate them during commissioning.

**Related Topics**

- IEEE 802.3 Slow Protocols and Ethernet OAM (IEEE 802.3ah, IEEE 802.1ag)
- Multi-chassis link aggregation: MLAG, vPC, VLT, and DRNI
- Spanning Tree Protocol family: STP, RSTP, MSTP, and path cost handling on LAGs
- Equal-Cost Multi-Path (ECMP) routing as the Layer 3 counterpart
- Load balancing hash design and flow polarization
- Linux bonding and team drivers, and server NIC teaming modes
- Ring redundancy: MRP, DLR, and seamless redundancy (PRP/HSR)
- Bidirectional Forwarding Detection (BFD) and fast failure detection
- Quality of Service on LAG member ports
- Network resilience testing and failover time measurement