## Redundancy Design Patterns by Topology


### Overview

**Redundancy Design Patterns by Topology** describes how the physical and logical arrangement of an industrial network (line, star, tree, ring, mesh, dual-star, parallel LANs) determines which redundancy mechanisms are applicable, what failures they tolerate, how fast they recover, and what they cost. A topology is not neutral: each one has intrinsic single points of failure (SPOFs) and a natural pairing with specific protocols such as RSTP, MRP, DLR, PRP, HSR, LACP, and VRRP.

The design task is to select a topology and a redundancy mechanism together, so that the combination meets the recovery time, availability, cost, and maintainability requirements of the application.

**Key Points**

- A topology defines the **set of alternative paths**; a protocol defines **which path is used and how quickly failover happens**.
- Redundancy is only real if paths are physically and electrically independent (separate switches, power feeds, cable routes).
- Line and star topologies contain inherent SPOFs, ring topologies tolerate a single fault, and dual-network topologies (PRP) or dual-attached rings (HSR) can tolerate a single fault with zero recovery time.
- Hierarchical designs typically combine several patterns: for example, rings at the cell level, a redundant core at the plant level, and dual-homing at critical endpoints.
- Redundancy adds complexity, and complexity adds its own failure modes (misconfiguration, loops, protocol interaction). The simplest pattern that meets the requirement is usually best.

### Topology Fundamentals and Single Points of Failure

| Topology | Structure | Inherent SPOFs | Tolerated Faults (no added redundancy) |
| --- | --- | --- | --- |
| Line / Daisy chain | Devices in series | Every cable and every device upstream of a node | None (a break isolates all downstream nodes) |
| Star | All nodes to one central switch | Central switch, each access link | Failure of a single edge node only |
| Tree / Hierarchical | Star of stars | Each switch is a SPOF for its subtree | Leaf failures |
| Bus (fieldbus, e.g., PROFIBUS DP, Modbus RTU) | Shared medium | Trunk cable, terminators, master | Drop/spur failures only |
| Ring (single) | Closed loop | None for a single fault; a second fault partitions the ring | One cable or one node |
| Dual ring / coupled rings | Rings joined by coupling | Coupling point (unless redundant) | One fault per ring |
| Partial / full mesh | Multiple interconnections | Depends on degree of connectivity | Multiple faults, depending on the cut set |
| Dual star (dual-homed) | Each node attached to two switches | None for a single switch or link fault | One switch or link |
| Parallel LANs (PRP) | Two independent networks | None for one network failure | One complete LAN |

**Cut-set concept**

A **cut set** is a set of components whose simultaneous failure disconnects a source from a destination. The **minimum cut** size indicates the number of simultaneous failures the topology can tolerate:

- Minimum cut size 1 means there is at least one SPOF.
- Minimum cut size 2 means the topology tolerates any single fault.
- Larger minimum cuts tolerate multiple faults but cost more.

For a design review, enumerate the components (switch, port, cable, connector, power supply) along each path and verify that no single component appears in every path.

### Pattern 1: Line Topology (Daisy Chain)

**Description.** Devices with integrated two-port switches are connected in a chain. Common in machine-level networks (PROFINET, EtherNet/IP, EtherCAT) because it minimizes cabling.

**Redundancy properties.**

- Any cable or node break splits the chain; everything downstream loses connectivity.
- Power loss to an integrated switch stops forwarding to downstream devices, unless the device has a bypass relay (a few products do).

**When acceptable.** Non-critical machines, short chains, or where the process safely stops on communication loss.

**Improvement path.** Close the line into a ring (Pattern 3), or add a second homing at the far end (dual-homed line).

### Pattern 2: Star and Hierarchical Tree

**Description.** Nodes connect to a central (or aggregation) switch. Hierarchical designs (access, distribution, core) scale to plant size.

**Redundancy properties.**

- Central switch failure disconnects everything connected to it.
- Each access link is a SPOF for its endpoint.
- Access-layer redundancy protects against link/switch failure by dual-homing endpoints or uplinks.

**Redundant star patterns.**

1. **Dual-homed access switch**: two uplinks from each access switch to two aggregation switches. Loop-free operation is achieved with RSTP/MSTP, or with link aggregation to a switch pair that presents itself as one logical device (vendor-specific multi-chassis link aggregation, such as MLAG/vPC/stacking).
2. **Redundant core pair**: two core switches interconnected with an inter-switch link, each aggregation switch attached to both.
3. **Dual-NIC endpoints**: servers and controllers attach to two access switches using NIC teaming (active-backup) or protocol-level redundancy (PRP).

```mermaid
flowchart TB
    subgraph CORE[Redundant Core]
        C1[Core Switch 1]
        C2[Core Switch 2]
        C1 --- C2
    end
    subgraph DIST[Distribution / Aggregation]
        D1[Aggregation A]
        D2[Aggregation B]
    end
    subgraph ACC[Access]
        A1[Access Switch 1]
        A2[Access Switch 2]
    end
    C1 --- D1
    C1 --- D2
    C2 --- D1
    C2 --- D2
    D1 --- A1
    D2 --- A1
    D1 --- A2
    D2 --- A2
    A1 --- EP1[Dual-homed Server]
    A2 --- EP1
```

**Trade-offs.**

| Aspect | Assessment |
| --- | --- |
| Scalability | High |
| Predictability | Good with well-defined tiers |
| Cost | Higher (duplicate switches and uplinks) |
| Recovery time | Depends on protocol: RSTP (tens of ms to seconds), MLAG/aggregation (typically faster) [Unverified, product-dependent] |
| Complexity | Moderate to high (spanning tree design, root placement) |

**Design rules for RSTP in redundant stars.**

- Explicitly set the **root bridge** and a **secondary root** on the core switches. Do not leave root election to defaults.
- Configure end-device ports as **edge ports** and enable **BPDU guard** to protect against accidental loops.
- Keep the spanning tree diameter small. Excessive diameter lengthens convergence.
- Use **root guard** on ports facing untrusted or lower-tier switches.

### Pattern 3: Single Ring

**Description.** Switches connect in a closed loop. Each node has two paths to any other node. One link is logically blocked (or the topology is managed) to prevent an Ethernet loop.

**Common ring protocols.**

| Protocol | Standard / Origin | Mechanism | Typical Recovery |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1w | Spanning tree blocks one port | Tens of ms to seconds, size-dependent |
| MRP | IEC 62439-2 | Ring manager blocks a port, test frames detect faults | Configurable profiles (commonly 10, 30, 200, 500 ms classes) |
| DLR | ODVA | Ring supervisor with beacons | Typically tens of ms |
| Vendor rings (e.g., proprietary fast rings) | Vendor | Various | Vendor-specific, often 20 to 50 ms |
| HSR | IEC 62439-3 | Frames sent both directions, duplicates discarded | Zero |

**Operation of a managed ring (MRP/DLR style).**

1. In normal operation, the ring manager/supervisor blocks one of its two ring ports for data traffic but continues to send test frames or beacons around the ring.
2. If a link or node fails, test frames stop arriving. The manager detects the failure after a configured interval and multiplier.
3. The manager unblocks the port and signals the topology change so switches flush their MAC tables.
4. Traffic flows over the remaining path. After repair, the manager detects restoration, re-blocks the port, and signals another topology change.

```mermaid
stateDiagram-v2
    [*] --> RingClosed
    RingClosed --> RingOpen: Test frames lost (fault detected)
    RingOpen --> RingOpen: Traffic flows via unblocked port
    RingOpen --> RingClosed: Test frames return (repair) and port re-blocked
    note right of RingClosed
        Manager blocks one ring port
        Test frames circulate
    end note
    note right of RingOpen
        Manager unblocks port
        MAC tables flushed
    end note
```

**Ring sizing and recovery time.**

Recovery time grows with detection interval and ring size because each hop adds forwarding and processing delay:

$$T_{recovery} \approx T_{detect} + N_{hops} \cdot T_{hop} + T_{flush}$$

Where $T_{detect} \approx T_{test} \times N_{miss}$ for the test frame interval and miss count, $T_{hop}$ is per-hop propagation/processing time for the topology change notification, and $T_{flush}$ is MAC table flushing and relearning time. Protocol specifications place limits on the maximum number of nodes per ring to keep recovery within the chosen profile [check the relevant standard and vendor documentation].

**Example**

A ring with test interval 3.5 ms, 3 misses tolerated, and negligible per-hop and flush contributions gives:

$$T_{detect} \approx 3.5 \times 3 = 10.5\ \text{ms}$$

This is consistent with a nominal "10 ms class" profile only when the whole recovery chain stays within the limit, which requires hardware support and small ring sizes [Unverified for specific products].

**Inherent limitations.**

- **Single-fault tolerance**: a second fault in a different segment partitions the ring into isolated islands.
- **Ring manager dependency**: MRP supports manager redundancy (Media Redundancy Manager with auto-manager election); DLR supports backup supervisors.
- **Bandwidth**: in an open ring, traffic concentrates on the remaining path, so capacity planning must include the failure state.
- **Physical routing**: if both ring directions leave a cabinet in the same conduit, one cut can open the ring at two places (see the next section).

**Ring capacity in the failure state**

Traffic that normally flows across both ring directions must fit on the surviving path. For a ring link with capacity $C$ and worst-case loaded flows $F_i$ after failure:

$$\sum_i F_i \le \alpha \cdot C$$

where $\alpha$ is a planning utilization limit (for example 0.5 to 0.7, an engineering convention rather than a fixed standard).

**Physical path diversity for rings.** Route the closing segment of the ring through a physically separate path from the rest of the ring. A ring installed in one tray is logically a ring but physically a line.

### Pattern 4: Coupled Rings and Ring-of-Rings

**Description.** Multiple rings (for example one per production cell) are connected to a higher-level ring or redundant backbone, typically through **ring coupling** (redundant coupling of two rings using two switch pairs) or through a dual-homed connection to the backbone.

**Coupling approaches.**

1. **Redundant coupling with protocol support**: MRP interconnection (MIM/MIC roles in IEC 62439-2), DLR redundant gateways, or vendor ring-coupling features.
2. **Spanning-tree coupling**: each ring attaches to the backbone with two uplinks under RSTP.
3. **Router/Layer 3 boundary**: rings are separate Layer 2 domains joined by redundant routers (VRRP or routed uplinks), reducing failure-domain size.

```mermaid
flowchart LR
    subgraph RA[Cell Ring A - MRP]
        A1((SW A1)) --- A2((SW A2)) --- A3((SW A3)) --- A4((SW A4)) --- A1
    end
    subgraph RB[Cell Ring B - MRP]
        B1((SW B1)) --- B2((SW B2)) --- B3((SW B3)) --- B4((SW B4)) --- B1
    end
    subgraph BB[Backbone Ring]
        K1((Core 1)) --- K2((Core 2)) --- K3((Core 3)) --- K1
    end
    A1 --- K1
    A3 --- K2
    B1 --- K2
    B3 --- K3
```

**Benefits.**

- Failure domains are limited: a fault in Ring A does not reconfigure Ring B.
- Smaller rings recover faster and remain within protocol size limits.
- Maintenance in one cell does not affect others.

**Risks.**

- Coupling points become critical: each ring should attach to the backbone via two independent coupling links.
- Interaction of independent redundancy protocols (for example MRP inside, RSTP outside) can create unexpected reconvergence or loops if not carefully designed. Define the **protocol boundary** explicitly and test it.
- Topology change notifications can propagate between domains, causing unnecessary MAC flushes. Limit propagation where the protocol supports it.

### Pattern 5: Dual-Homed Endpoints and Dual Star

**Description.** Each critical endpoint (controller, server, gateway) has two network interfaces connected to two different switches. This removes the endpoint's access switch and access link as SPOFs.

**Endpoint attachment options.**

| Method | Mechanism | Recovery | Notes |
| --- | --- | --- | --- |
| NIC teaming / bonding (active-backup) | OS-level failover between NICs | Tens of ms to seconds (link detection dependent) | Simple; both NICs typically share one IP/MAC |
| LACP (802.3ad) to a switch pair (MLAG) | Aggregated links | Fast; depends on LACP timers | Requires multi-chassis support |
| Two independent IP interfaces (separate subnets) with application-level failover | Application or protocol selects path | Depends on application | Common in SCADA/OPC clients, Modbus TCP gateways |
| PRP (dual attached node, DAN-P) | Frame duplication across two LANs | Zero | Endpoint and switches must support or be attached appropriately |
| Protocol-native dual ports (e.g., PROFINET S2, dual ARs) | Two application relations | Fast, protocol-managed | Requires device support |

**Design considerations.**

- The two switches should be on **independent power feeds** and, where the risk justifies it, in separate cabinets.
- Ensure the inter-switch link (if any) does not create an unintended loop or a hidden dependency.
- Verify that both paths are actually used or at least regularly tested. A standby link that has never carried traffic may hide faults (a latent failure).
- Configure **gratuitous ARP** or equivalent on failover so neighbors update their address tables.

### Pattern 6: Parallel Redundancy Protocol (PRP) Dual LANs

**Description.** Two completely independent LANs (LAN A and LAN B) with identical or compatible topology. Dual attached nodes (DAN-P) transmit each frame on both LANs, and the receiver accepts the first copy and discards the duplicate using a **Redundancy Control Trailer (RCT)** appended to each frame. Single attached nodes (SAN) connect to one LAN only, or via a **RedBox** which converts a SAN into a dual-attached node.

```mermaid
flowchart TB
    subgraph NA[LAN A]
        SA1[Switch A1] --- SA2[Switch A2]
    end
    subgraph NB[LAN B]
        SB1[Switch B1] --- SB2[Switch B2]
    end
    DAN1[DAN-P Controller] --- SA1
    DAN1 --- SB1
    DAN2[DAN-P Server] --- SA2
    DAN2 --- SB2
    SAN[Single-attached Device] --- SA2
    RB[RedBox] --- SA1
    RB --- SB1
    LEG[Legacy Device] --- RB
```

**Properties.**

| Property | PRP |
| --- | --- |
| Recovery time after single fault | Zero (no reconfiguration) |
| Topology freedom | Each LAN may use any topology (star, tree, ring with its own protocol) |
| Independence requirement | LANs must not be interconnected (except through DANs/RedBoxes) |
| Cost | Roughly double the network infrastructure |
| Supervision | Periodic supervision frames from each DAN allow detection of a failed LAN |
| Latency | Effective latency is that of the faster path, and duplicate discard adds small processing |

**Design rules.**

- Keep LAN A and LAN B **physically, electrically, and administratively independent**: separate switches, cable routes, power feeds, and preferably separate management paths.
- Do not bridge the LANs. Accidental cross-connection breaks the guarantee and can create loops.
- Use the supervision frames and counters to detect a **silent degraded LAN**; otherwise the redundancy is lost without notice, and the next fault becomes an outage.
- Ensure SAN devices are understood as SPOFs unless attached through a RedBox.
- Keep the two LANs similar in latency to keep duplicate discard within the configured window (the duplicate discard time window has limits set by the standard and implementation).

### Pattern 7: High-availability Seamless Redundancy (HSR) Ring

**Description.** A ring of dual attached nodes (DANH) where each node sends each frame in both ring directions. Each node forwards frames not addressed to it and removes duplicates it has already seen. A single link or node failure does not cause frame loss because the copy travelling the other direction still arrives.

**Properties.**

- **Zero recovery time** for a single fault, with no manager or reconfiguration.
- Requires HSR-capable devices in the ring (or RedBoxes for non-HSR devices).
- Loading: unicast traffic effectively consumes capacity on both directions of the ring, and multicast/broadcast frames circulate the full ring until removed, so bandwidth planning is important.
- Ring size is limited by the accumulated forwarding latency of the nodes and the traffic load.
- Interconnection of HSR rings to other networks uses **QuadBoxes** (HSR-HSR coupling) or RedBoxes (HSR to PRP or to standard Ethernet).

**Comparison of PRP and HSR.**

| Aspect | PRP | HSR |
| --- | --- | --- |
| Structure | Two independent LANs (any topology) | Ring of dual-attached nodes |
| Infrastructure | Duplicated switches | No dedicated switches; devices forward |
| Recovery | Zero | Zero |
| Latency | Path-dependent | Grows with the number of hops in the ring |
| Bandwidth impact | Each LAN carries full load | Ring carries duplicated traffic in both directions |
| Scalability | Flexible, large | Limited ring size |
| Typical use | Substation and plant backbones | Substation process bus, small to medium cells |

### Pattern 8: Mesh and Partial Mesh

**Description.** Multiple interconnections between switches create many alternative paths. Full mesh is rare because link count grows quadratically: for $n$ nodes the full mesh needs

$$L = \frac{n(n-1)}{2}$$

links. For $n = 6$ nodes:

$$L = \frac{6 \times 5}{2} = 15\ \text{links}$$

**Mechanisms.**

- **Layer 2**: RSTP/MSTP blocks redundant links (limited benefit, and blocked links are wasted capacity), or technologies such as Shortest Path Bridging (IEEE 802.1aq) and TRILL in enterprise-style networks. These are uncommon on plant floors.
- **Layer 3**: routed mesh with OSPF, using equal-cost multipath and BFD for detection. Common in plant backbones and utility WANs.
- **Multi-chassis aggregation**: presents two physical switches as one logical device to remove blocked links.

**Trade-offs.**

- Highest fault tolerance and load distribution.
- Highest cabling cost and configuration complexity.
- More potential for unexpected traffic paths and protocol interaction. Documentation and disciplined change control are essential.

### Pattern 9: Layer 3 Boundaries and Gateway Redundancy

**Description.** Controllers and servers on different subnets communicate through routers or Layer 3 switches. Gateway redundancy removes the default gateway as a SPOF.

**Mechanisms.**

| Mechanism | Description | Notes |
| --- | --- | --- |
| VRRP (RFC 5798) | Virtual router with a master and backups sharing a virtual IP | Open standard; tunable timers |
| HSRP / GLBP | Vendor-specific equivalents | Behavior and timers vendor-specific |
| Routing protocol failover (OSPF with BFD) | Alternative routes recalculated | Sub-second with tuned timers |
| Redundant firewall pairs (active/standby) | State synchronization between firewalls | Common at the IT/OT boundary; failover may reset sessions |

**Design points.**

- Place gateway pairs on independent power and network paths.
- Tune failover timers together with the application timeout, since aggressive timers can cause false failover and preemption flaps.
- At the IT/OT (DMZ) boundary, use redundant firewalls with state synchronization and test that industrial protocol sessions survive failover or reconnect promptly.

### Pattern 10: Fieldbus and Serial Topology Redundancy

Legacy and process-level buses need distinct patterns.

| Bus | Redundancy Pattern |
| --- | --- |
| PROFIBUS DP | Redundant masters with dual lines and redundant couplers/repeaters |
| PROFIBUS PA / FOUNDATION Fieldbus | Redundant segment couplers and trunk cables, redundant power conditioners |
| Modbus RTU (RS-485) | Dual redundant serial buses with master-level line selection, or gateways with redundancy |
| HART / 4–20 mA | Duplicated field wiring and redundant I/O modules for critical loops |
| Wireless (WirelessHART, ISA100.11a) | Mesh routing built into the protocol; gateways redundant |

Fieldbus redundancy usually protects the **trunk and coupler**, while individual spur devices remain non-redundant.

### Pattern Selection Framework

**Step 1: Requirements.**

- Maximum tolerable recovery time (derived from application watchdog or process dynamics).
- Required fault tolerance (single fault, dual fault, or maintenance during fault).
- Availability target and the consequence of downtime.
- Scale (number of nodes), geography (cabinet, plant, multi-site).
- Budget and lifecycle constraints (spares, staff skills).

**Step 2: Map requirement to candidate patterns.**

| Recovery Requirement | Candidate Patterns |
| --- | --- |
| Zero (no frame loss) | PRP dual LANs, HSR rings |
| Below ~50 ms | MRP fast profiles, DLR, dual-homed with protocol-native redundancy |
| 100 ms to ~1 s | RSTP (tuned), MRP standard profiles, VRRP with BFD |
| Seconds acceptable | Default RSTP/MSTP, NIC teaming, application-level failover |
| Minutes acceptable | Cold/warm standby, manual reconfiguration |

The time thresholds above are approximate orders of magnitude and depend on the specific product and configuration [Unverified for specific implementations].

**Step 3: Evaluate constraints.**

```mermaid
flowchart TD
    S[Start: Define recovery time and fault tolerance] --> Z{Zero recovery required?}
    Z -- Yes --> Z2{Ring cabling acceptable and devices HSR capable?}
    Z2 -- Yes --> HSR[HSR ring with RedBoxes for legacy devices]
    Z2 -- No --> PRP[PRP dual LANs]
    Z -- No --> F{Recovery under 50 ms needed?}
    F -- Yes --> R{Devices support MRP or DLR?}
    R -- Yes --> RING[Managed ring: MRP fast profile or DLR]
    R -- No --> DH[Dual-homed endpoints with protocol-native redundancy]
    F -- No --> T{Large plant hierarchy?}
    T -- Yes --> TREE[Redundant core, dual-homed aggregation, tuned RSTP/MSTP]
    T -- No --> SMALL[Single ring or dual star with RSTP]
```

**Step 4: Validate.** Simulate or model the pattern, then test recovery under fault injection (see failover testing practice) and record baselines.

### Combined Reference Architecture (Hierarchical Plant Network)

A widely used pattern combines several topologies at different levels:

| Level | Pattern | Rationale |
| --- | --- | --- |
| Machine/cell (Level 0-1) | MRP/DLR ring or line with dual-homed controller | Low cabling cost, fast recovery |
| Cell aggregation | Dual uplinks from each cell ring to two aggregation switches | Removes the cell uplink SPOF |
| Plant backbone (Level 2-3) | Redundant core pair, or PRP dual LANs for critical flows | High capacity, deterministic recovery |
| Supervisory (SCADA/MES) | Redundant server pair on dual-homed or PRP attachment | Server and NIC redundancy |
| IT/OT boundary (DMZ) | Redundant firewall pair with state sync, redundant routing | Segmentation with availability |
| Power and cabling | A/B feeds, diverse cable routes across all levels | Independence of physical layer |

```mermaid
flowchart TB
    subgraph L3[Enterprise / DMZ]
        FW1[Firewall A] --- FW2[Firewall B]
    end
    subgraph L2[Plant Backbone]
        CA[Core A] --- CB[Core B]
    end
    subgraph L1[Cell Level]
        R1[Cell Ring 1 - MRP]
        R2[Cell Ring 2 - DLR]
    end
    subgraph SV[Supervisory]
        SRV1[SCADA Primary] --- SRV2[SCADA Standby]
    end
    FW1 --- CA
    FW2 --- CB
    CA --- R1
    CB --- R1
    CA --- R2
    CB --- R2
    CA --- SRV1
    CB --- SRV2
    CA --- SRV2
    CB --- SRV1
```

### Availability Comparison

Using the series/parallel model, availability of a path is the product of its components' availabilities, and parallel independent paths combine as:

$$A_{sys} = 1 - \prod_{i=1}^{m}(1 - A_{path,i})$$

**Example**

A star with a single switch ($A_{sw} = 0.9998$) and single link ($A_{link} = 0.9999$):

$$A_{star} \approx 0.9998 \times 0.9999 \approx 0.9997$$

A dual-homed design with two independent identical paths:

$$A_{dual} = 1 - (1 - 0.9997)^2 = 1 - 9 \times 10^{-8} \approx 0.99999991$$

Any shared component (common power, shared tray) multiplies in as a series element and caps the achievable availability, which is why independence verification is more important than adding further parallel paths. Values are illustrative; real analysis requires failure-rate data and repair times, and should account for detection coverage of the failover mechanism.

### Pattern Comparison Summary

| Pattern | Fault Tolerance | Recovery Time | Cost | Complexity | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Line | None | n/a | Lowest | Lowest | Non-critical machines |
| Single star | Edge only | n/a | Low | Low | Small networks |
| Redundant star / dual-homed tree | Single switch/link | ms to seconds | Medium to high | Medium to high | Plant backbones, servers |
| Single ring (MRP/DLR/RSTP) | Single link/node | ~10 ms to seconds | Low to medium | Medium | Cell and line networks |
| Coupled rings | Single fault per ring | Same as ring | Medium | Medium to high | Multi-cell plants |
| PRP | One LAN failure | Zero | High (double network) | Medium | Critical control, substations |
| HSR | Single link/node | Zero | Medium | Medium | Process bus, small rings |
| Mesh (L3) | Multiple faults | Sub-second to seconds | High | High | Backbones, wide-area |
| Gateway redundancy (VRRP, firewall pairs) | Gateway failure | Sub-second to seconds | Medium | Medium | Subnet and IT/OT boundaries |

### Configuration Example: Redundant Star with RSTP

Illustrative generic configuration (syntax varies by vendor; verify against product documentation).

```plaintext
! Core switch 1 (primary root)
spanning-tree mode rapid-pvst
spanning-tree vlan 1-4094 root primary

! Core switch 2 (secondary root)
spanning-tree mode rapid-pvst
spanning-tree vlan 1-4094 root secondary

! Access switch, end-device port
interface GigabitEthernet1/0/5
 description PLC-01
 spanning-tree portfast
 spanning-tree bpduguard enable

! Access switch, uplinks to both aggregation switches
interface range GigabitEthernet1/0/49-50
 description Uplinks to Aggregation A/B
 spanning-tree guard root   ! use only on ports facing downstream tiers
```

**Key Points for the example**

- Explicit root and secondary root placement makes the active topology predictable.
- Edge port plus BPDU guard prevents end devices from participating in spanning tree.
- Root guard belongs on ports that must never become root ports (downstream-facing), not on access-switch uplinks toward the root. The last stanza is a placeholder showing syntax, and applying it to upstream links would be a configuration error, so adapt it to the actual role of each port.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Ring wired through one conduit | One cut opens the ring at two points | Route the closing segment separately and verify as-built |
| Ignoring failure-state bandwidth | Congestion after a fault, control traffic delayed | Plan capacity for the degraded topology; apply QoS |
| Mixing redundancy protocols without a defined boundary | Loops, storms, or slow reconvergence | Define domain boundaries; test protocol interaction |
| PRP LANs accidentally interconnected | Loops and loss of independence | Strict separation, configuration audits |
| Unmonitored redundant element | Latent failure, next fault becomes an outage | Alarm on ring open, PRP LAN silence, port-down on standby |
| Oversized rings or spanning-tree diameter | Recovery exceeds requirement | Respect protocol limits, partition into smaller domains |
| SAN devices on PRP without RedBox | Hidden SPOF | Identify SANs and attach through RedBoxes or accept the risk |
| Default root bridge election | Suboptimal or unstable paths | Set root, secondary root, and priorities explicitly |
| Redundant switches sharing power | Common-cause outage | Independent power feeds and UPS |
| Spanning tree on edge ports without guards | Accidental loops from desktop switches or miscabling | Edge port, BPDU guard, and storm control |
| Over-engineering | Complexity-induced failures, higher maintenance | Choose the simplest pattern meeting requirements |

### Design Guidelines

- Derive the recovery requirement from the application before choosing a topology.
- Eliminate SPOFs systematically by enumerating the components on each path and checking cut sets.
- Prefer **hierarchical, bounded failure domains**: small rings and clear tiers rather than one large flat network.
- Verify **physical independence** (power, tray, room, cabinet) in addition to logical independence.
- Use standards-based protocols (IEC 62439, IEEE 802.1, ODVA DLR) where multi-vendor interoperability matters, and confirm device support before committing to a pattern.
- Plan for **degraded operation**: capacity, QoS, and monitoring in the failure state.
- Document the topology, the protocol roles (root bridge, ring manager, supervisor), and the boundaries between redundancy domains.
- Test with fault injection at every relevant location and record baselines, then re-test after changes.
- Apply IEC 62443 zone and conduit principles so redundant links and coupling points do not undermine segmentation.

### Relevant Standards and References

- IEC 62439-1 to -7: High-availability automation networks (MRP in part 2, PRP and HSR in part 3)
- IEEE 802.1D, 802.1w, 802.1s, 802.1Q: STP, RSTP, MSTP
- IEEE 802.3ad / 802.1AX: Link aggregation
- IEEE 802.1aq: Shortest Path Bridging
- ODVA EtherNet/IP specification: Device Level Ring
- PROFINET specifications (PI): MRP, system redundancy (S2, R1, R2)
- IETF RFC 5798 (VRRP), RFC 5880 (BFD), RFC 2328 (OSPFv2)
- IEC 61850 and IEC 62439-3: substation communication with PRP/HSR
- IEC 62443: Industrial cybersecurity
- ISO/IEC 11801 and EN 50174: cabling and installation

**Conclusion**

Redundancy design patterns by topology connect the geometry of the network to its fault tolerance. Line and star topologies carry inherent single points of failure; rings provide inexpensive single-fault tolerance with fast managed recovery; dual-homed hierarchies and redundant cores protect plant backbones; PRP and HSR provide zero recovery time at the cost of duplicated infrastructure or ring-forwarding constraints; and Layer 3 mesh and gateway redundancy protect routed boundaries. Selecting among them means matching the application's recovery tolerance, scale, and budget to the pattern that meets the need with the least complexity, then confirming that physical paths and power are genuinely independent, monitoring redundancy health continuously, and validating behavior through fault injection.

**Related Topics**

- Media Redundancy Protocol (MRP) Profiles, Ring Sizing, and Interconnection
- Device Level Ring (DLR) Supervisor and Beacon Operation
- Rapid Spanning Tree Protocol (RSTP) and MSTP Design
- Parallel Redundancy Protocol (PRP) Node Types and RedBoxes
- High-availability Seamless Redundancy (HSR) and QuadBoxes
- Link Aggregation and Multi-Chassis LAG
- VRRP, HSRP, and Redundant Gateway Design
- Redundant Firewall Pairs at the IT/OT Boundary
- Availability Modeling and Reliability Block Diagrams
- Convergence Time and Failover Testing
- Power Supply and Cable Path Redundancy
- Network Segmentation and IEC 62443 Zones and Conduits