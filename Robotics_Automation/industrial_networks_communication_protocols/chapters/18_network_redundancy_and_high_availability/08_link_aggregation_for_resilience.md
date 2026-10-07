## Link Aggregation for Resilience


### Overview

**Link aggregation** combines multiple parallel physical Ethernet links between two devices into a single logical link, called a **Link Aggregation Group (LAG)**. It is standardized in **IEEE 802.1AX** (which superseded the original **IEEE 802.3ad** clause, formerly Clause 43 of 802.3). From a resilience standpoint, the key property is that the failure of one member link removes only that member's capacity: traffic is redistributed across the surviving members, typically in a few milliseconds to tens of milliseconds, without any spanning tree or ring protocol reconvergence, because the logical link never goes down while at least one member remains.

In industrial networks, link aggregation is used on uplinks between ring or star access switches and the distribution or core layer, between switches and servers such as historians and SCADA servers, and between redundant controllers and their network. It complements, and does not replace, topology-level redundancy protocols such as MRP, RSTP, PRP, and HSR.

**Key Points**

- Standard: IEEE 802.1AX (Link Aggregation), with the Link Aggregation Control Protocol (**LACP**) as the dynamic negotiation mechanism.
- Benefit: incremental bandwidth and **link-level** redundancy; the LAG appears to spanning tree and upper layers as one link.
- Failure of a member link causes traffic on that member to be rehashed onto the remaining members. Sessions carried on the failed member may see brief loss or retransmission.
- Protects against cable, transceiver, and port failures. It does **not** protect against failure of the device at either end unless combined with multi-chassis techniques.
- Load distribution is per-flow, not per-frame, so a single flow never exceeds the speed of one member link.
- Behavior, hashing options, and multi-chassis features vary by vendor and firmware.

### Core Concepts

| Concept | Description |
| --- | --- |
| **LAG (Link Aggregation Group)** | The logical bundle of member links treated as one interface. |
| **Member / bundle port** | A physical port that belongs to a LAG. |
| **Aggregator** | The logical entity that presents the LAG to the MAC client, per 802.1AX. |
| **LACP** | Protocol that negotiates and monitors membership, exchanging LACPDUs. |
| **Actor / Partner** | The local system and its remote peer in LACP terminology. |
| **System ID** | System priority plus system MAC; the device with the numerically lower value controls port selection decisions. |
| **Distribution algorithm** | Hash function that maps each flow to one member link. |
| **Collecting / distributing** | LACP port states indicating a member may receive and transmit frames in the LAG. |

```mermaid
flowchart LR
    subgraph SWA["Switch A"]
        A1["Port 1"]
        A2["Port 2"]
        A3["Port 3"]
    end
    subgraph SWB["Switch B"]
        B1["Port 1"]
        B2["Port 2"]
        B3["Port 3"]
    end
    A1 --- B1
    A2 --- B2
    A3 --- B3
    LAG["Logical LAG (Aggregator)"]
    SWA -.-> LAG
    LAG -.-> SWB
```

### Requirements for Forming a LAG

Members of a single LAG must generally share the following attributes, or the aggregator may reject the port:

- Same **speed** and **duplex** (full duplex is required by 802.1AX).
- Same VLAN membership, trunking mode, and native VLAN configuration.
- Same layer 2 settings (for example, spanning tree cost, port security, and storm control settings, depending on the vendor).
- Point-to-point connection between the **same two systems** (in the standard single-chassis case).

Mixing speeds inside one LAG is not supported by standard LACP. Some vendors offer non-standard mixed-speed bundles [Unverified]; avoid them for predictable behavior.

### LACP Operation

LACP exchanges **LACPDUs** using the Slow Protocols EtherType `0x8809` with subtype `0x01`, sent to the reserved multicast address `01-80-C2-00-00-02`.

#### Modes

| Mode | Behavior |
| --- | --- |
| **Active** | Sends LACPDUs regardless of the partner and initiates negotiation. |
| **Passive** | Sends LACPDUs only after receiving them from the partner. |
| **Static / "on"** | No LACP; the ports are forced into the bundle. Not a standard-negotiated mode and it gives no protection against misconfiguration or unidirectional failures. |

At least one end must be Active for a dynamic LAG to form. Active on both ends is the common recommendation because it also allows either side to detect a failing peer.

#### Timers

| Timer | Interval | Timeout (3× interval) |
| --- | --- | --- |
| **Fast** | 1 second | 3 seconds |
| **Slow** (default) | 30 seconds | 90 seconds |

Timeouts matter for resilience because LACP is the mechanism that detects failures that do **not** drop the physical link, such as a unidirectional fiber fault, a hung software process on the peer, or a media converter that keeps the link up. With slow timers, such a fault can persist for up to about 90 seconds before the member is removed. Fast timers shorten this to about 3 seconds. Physical link loss, by contrast, is detected by the PHY within milliseconds and does not depend on LACP timers.

#### Port Selection and Standby

A LAG can include more members than the maximum number of **active** links. The system with the lower System ID decides which ports are active, based on **port priority**, and the remaining members become **hot-standby**.

$$N_{active} = \min(N_{members},\, N_{max\_active})$$

Hot-standby members take over when an active member fails, which keeps the bundle's active count constant. This is useful when a fixed capacity must be guaranteed after a fault.

```mermaid
stateDiagram-v2
    [*] --> Detached
    Detached --> Waiting: Port enabled, LACPDU received
    Waiting --> Attached: Aggregator selected
    Attached --> Collecting: Partner in sync
    Collecting --> Distributing: Collecting and distributing enabled
    Distributing --> Attached: Member fault or LACPDU timeout
    Attached --> Detached: Link down or LACP disabled
```

The state names above are a simplified rendering of the 802.1AX mux machine; the standard's exact state variables and transitions are more detailed.

### Load Distribution and Failure Redistribution

The transmitter selects a member link with a hash over selected header fields, so that all frames of a flow take the same link and stay in order.

$$i = h(\text{fields}) \bmod N_{active}$$

where $h$ is the hash function and $N_{active}$ is the number of active members. Common hash inputs:

| Hash input | Notes |
| --- | --- |
| Source and destination MAC | Weak spread when few endpoints exist (for example, a router as the only peer) |
| Source and destination IP | Better spread across many hosts |
| Layer 4 ports | Best spread for many flows between the same host pair |
| VLAN ID, ingress port | Available on some platforms |

When a member fails, $N_{active}$ changes, and flows are remapped. Depending on the hash implementation, this can move flows that were **not** on the failed link (a plain modulo operation redistributes most flows), while resilient or consistent hashing, where supported, moves only the affected flows. Support depends on the platform.

**Key Points**

- A single TCP session or a single high-rate stream (for example, one Sampled Values or video stream) rides one member link and will not exceed its speed.
- Unbalanced hash inputs produce **polarization**, where one member is saturated while others idle; choose hash fields that suit the traffic mix.
- Because the hash differs per direction, traffic from A to B and B to A can use different member links, and the two devices' hash settings need not match.

### Failure Scenarios and Behavior

| Failure | Detection | Result |
| --- | --- | --- |
| Member cable or transceiver failure | PHY link-down, milliseconds | Member removed; flows rehashed; LAG stays up at reduced capacity |
| Unidirectional fiber fault, link still up | LACP timeout (3 s fast, 90 s slow) | Member removed after timeout; frames sent on the failed path are lost until then |
| Peer software hang, link up | LACP timeout | Same as above |
| All members fail | Link-down on all members | LAG goes down; upper-layer redundancy (RSTP, ring, routing) must take over |
| Remote **device** failure | Link-down or LACP timeout on all members | LAG down; single-chassis LAG gives no device redundancy |
| Misconfigured static LAG (one end not aggregated) | None (no LACP) | Loops or MAC flapping possible, so avoid static mode where LACP is available |

Sub-second recovery for physical failures is common, but published figures are vendor-specific and depend on platform and hardware [Unverified]. Applications with very tight timing should measure recovery under load.

### Multi-Chassis Link Aggregation

Standard 802.1AX aggregates links between exactly **two systems**. To protect against the failure of an entire switch, vendors implement **multi-chassis link aggregation (MC-LAG)**, where the two switches on one side present themselves as a single LACP system to the partner.

| Technology | Vendor or standard | Notes |
| --- | --- | --- |
| **vPC (virtual PortChannel)** | Cisco Nexus | Peer link and keepalive between two switches |
| **MLAG** | Arista, Cumulus, and others | Peer link, shared system ID |
| **VSS / StackWise Virtual** | Cisco Catalyst | Two chassis form one logical switch |
| **Stacking** | Many vendors | Physical stack with cross-member LAG |
| **DRNI (Distributed Resilient Network Interconnect)** | IEEE 802.1AX-2014 | Standardized multi-chassis model, with limited vendor adoption compared with proprietary variants [Inference] |

```mermaid
flowchart TB
    subgraph PAIR["MC-LAG pair (appears as one LACP system)"]
        C1["Core Switch 1"] --- PL["Peer link"] --- C2["Core Switch 2"]
    end
    ACC["Access Switch"]
    ACC -- "LAG member 1" --- C1
    ACC -- "LAG member 2" --- C2
```

With MC-LAG, the access switch sees one partner, so it runs a plain LACP LAG, and a failure of either core switch leaves the other member active. The peer link and keepalive are critical; a failure of the peer link can trigger split-brain handling in which one peer suspends its member ports [Inference: exact behavior is vendor specific].

### Interaction with Other Redundancy Protocols

| Protocol | Interaction |
| --- | --- |
| **STP / RSTP** | The LAG is treated as one logical port, so no loop is seen across the bundle; path cost is often derived from aggregate bandwidth, and a member failure can change the cost and trigger a topology recalculation on some platforms. |
| **MRP / DLR / ring protocols** | Ring ports are normally individual physical ports. Do not include ring ports in a LAG unless the vendor explicitly supports it. |
| **PRP** | The two PRP LANs must remain independent; do not aggregate links across LAN A and LAN B. Each LAN may internally use LAGs on its uplinks. |
| **HSR** | Ring ports are HSR-specific and are not aggregated. |
| **Routing (ECMP)** | Layer 3 equal-cost multipath is an alternative to layer 2 aggregation and does not require LACP. |
| **Flex Links / backup interfaces** | Primary/backup pairs are simpler, but they use one link at a time with no bandwidth sharing. |

### Configuration

Syntax differs per vendor. The following is generic pseudocode and not any specific vendor's command set.

**Example (generic LACP configuration)**

```plaintext
interface port-channel 1
  description Uplink to distribution switch
  switchport mode trunk
  switchport trunk allowed vlan 10,20,30
  lacp mode active
  lacp timer fast
  lacp max-active 2
!
interface ethernet 1/1
  channel-group 1
  lacp port-priority 100
!
interface ethernet 1/2
  channel-group 1
  lacp port-priority 100
!
interface ethernet 1/3
  channel-group 1
  lacp port-priority 200   ; hot-standby candidate
!
hash-algorithm src-dst-ip-l4port
```

**Example (Linux bonding, 802.3ad mode)**

```plaintext
ip link add bond0 type bond mode 802.3ad miimon 100 lacp_rate fast xmit_hash_policy layer3+4
ip link set eth0 down
ip link set eth0 master bond0
ip link set eth1 down
ip link set eth1 master bond0
ip link set bond0 up
```

Here `miimon 100` polls link state every 100 ms, `lacp_rate fast` sends LACPDUs every second, and `xmit_hash_policy layer3+4` hashes on IP addresses and ports. Verify option names and behavior against the kernel version in use.

Linux bonding also offers non-LACP modes such as `active-backup` (mode 1), which needs no switch support and gives simple failover for server NICs, and `balance-alb`/`balance-tlb`. These give resilience without switch cooperation, but they do not provide 802.1AX negotiation.

### Design Guidelines

1. **Use LACP (active/active) instead of static bundles** so mismatched or unidirectional links are detected and removed.
2. **Use fast LACP timers** where the peer supports them and the CPU load is acceptable, to bound detection time for non-physical faults.
3. **Size for the failure case:** plan capacity so that the LAG can carry peak traffic with one member failed.

$$C_{after\ failure} = (N_{active} - 1) \times C_{link} \geq B_{peak}$$

4. **Choose hash fields matching the traffic**, and test distribution with realistic flow counts, since few flows or few endpoints yield poor balance.
5. **Use members on different line cards or ASICs** where possible so a single module failure does not remove the entire bundle.
6. **Route members over diverse physical paths** (separate conduits and cable trays) so one cable cut does not remove all members.
7. **Use hot-standby members** when the application requires guaranteed capacity after a fault, and set port priorities deliberately.
8. **Match configuration on all members and both ends**, including speed, duplex, VLANs, and MTU, before enabling the LAG.
9. **Combine with device-level redundancy:** use MC-LAG or dual homing to distinct switches for protection against switch failure.
10. **Do not aggregate ring or PRP/HSR ports** unless the vendor documents support for that combination.
11. **Keep the LAG out of the time-critical path where determinism matters:** because flow-to-link mapping can change after a fault, latency and reordering behavior can shift briefly. Time-critical layer 2 traffic such as GOOSE or PROFINET RT is usually better served by ring or PRP/HSR redundancy [Inference].
12. **Monitor** member state, LACPDU counters, and per-member utilization through SNMP (IEEE 802.1AX MIB) or streaming telemetry.

### Comparison with Other Resilience Mechanisms

| Feature | LAG (LACP) | MC-LAG | RSTP | MRP / ring | PRP / HSR |
| --- | --- | --- | --- | --- | --- |
| Protects against | Link and port failure | Link, port, and switch failure | Link and switch failure | Link and node failure in a ring | Link and node/LAN failure |
| Bandwidth gain | Yes, per flow | Yes | No (blocked ports) | No | No (duplicated traffic) |
| Typical recovery | Milliseconds for link loss; seconds for LACP-detected faults | Similar; peer-link dependent | Hundreds of ms to seconds [Inference] | 10-500 ms profiles (MRP) | Zero |
| Topology | Parallel links between two systems (or a pair) | Dual-homed | Any mesh | Ring | Two LANs / ring |
| Standard | IEEE 802.1AX | Vendor/DRNI | IEEE 802.1w | IEC 62439-2 | IEC 62439-3 |
| Bumpless | No | No | No | No | Yes |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| LAG does not form | Both ends Passive, speed/duplex mismatch, or different VLAN or trunk settings | Set at least one end Active; make member attributes identical |
| Member stuck in standby or suspended | LACP partner mismatch (different System ID seen), exceeded max-active, or split-brain protection | Check LACP neighbor details and port priorities |
| One member saturated while others idle | Poor hash distribution (few flows or MAC-only hash) | Change hash to include IP and L4 ports |
| Intermittent loss after a fault, link still up | Unidirectional failure with slow LACP timers | Use fast timers; investigate optics and fiber |
| MAC flapping or loop symptoms | Static LAG on one side only | Use LACP, or verify both ends are configured identically |
| Traffic interruption during member failure larger than expected | Hash redistributes many flows; platform reconvergence delay | Test with the platform's resilient hashing, if available |
| Split-brain in MC-LAG | Peer link and keepalive both lost | Provide diverse peer-link paths and an independent keepalive path |
| Server NIC bond flapping | miimon or carrier detection too aggressive, or bad cable | Inspect the physical layer and adjust monitoring intervals |

**Diagnostic Steps**

1. Display the LAG summary and LACP neighbor state on both ends and confirm matching System IDs and operational keys.
2. Check member states (bundled, standby, suspended, individual) and LACPDU send/receive counters.
3. Inspect per-member traffic and error counters to verify balancing and detect a degrading link.
4. Capture Slow Protocols frames and confirm both ends are exchanging LACPDUs.

**Example (Wireshark display filters)**

```plaintext
lacp
```

or by EtherType:

```plaintext
eth.type == 0x8809
```

5. Test recovery by disconnecting members one at a time under representative traffic and measure the loss.

### Limitations

- Protects link-level faults only; a single-chassis LAG does not protect against failure of either device.
- A single flow is limited to one member link's speed, and it may be reordered or interrupted during rehashing after a failure.
- LACP-detected faults are bounded by LACP timers, which are far slower than PHY link-down detection.
- Members must be homogeneous in speed and duplex, and they connect to one system (or one MC-LAG pair).
- Not bumpless: frames in flight on a failed member are lost.
- MC-LAG is typically vendor-specific, and its failure modes (peer link loss, split-brain) require careful design.
- Behavior, hashing options, timers, and limits (maximum members, maximum active) vary by vendor and firmware version.

**Conclusion**

Link aggregation gives industrial networks link-level resilience together with incremental bandwidth by presenting several parallel links as one logical link that survives the loss of individual members. Using LACP with fast timers detects failures that leave the physical link up, hash configuration determines whether load spreads evenly and how traffic is redistributed after a fault, and MC-LAG extends protection to whole-switch failures. It remains a complement to topology-level protocols such as RSTP, MRP, PRP, and HSR, and a sound design sizes capacity for the post-failure state, uses diverse physical paths, keeps ring and PRP/HSR ports out of the bundle, and confirms recovery behavior through fault-injection testing under load.

**Related Topics**

- IEEE 802.1AX LACP state machines and the 802.1AX MIB
- Multi-chassis LAG designs (vPC, MLAG, VSS) and split-brain handling
- Hash algorithms, polarization, and resilient hashing
- Rapid Spanning Tree Protocol (RSTP) and LAG path cost
- Media Redundancy Protocol (MRP) and ring coupling
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Linux bonding and NIC teaming for servers and controllers
- Fault-injection testing and recovery time measurement