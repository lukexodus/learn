## Spanning Tree Family: STP, RSTP, MSTP


### Overview

The **Spanning Tree Protocol (STP)** family prevents Layer 2 forwarding loops in bridged Ethernet networks while still allowing physically redundant links. Ethernet frames have no Time-To-Live (TTL) field, so a loop in a switched topology causes **broadcast storms**, **MAC table instability** (MAC flapping), and **multiple frame copies**, which can saturate links and CPU resources within seconds. Spanning tree logically blocks selected redundant ports so that the active topology is a loop-free tree, and it unblocks them if an active path fails.

The family consists of three standardized protocols:

| Protocol | Standard | Key Characteristic |
| --- | --- | --- |
| **STP** | IEEE 802.1D-1998 (original, 1990 lineage) | One spanning tree for the whole network, slow timer-driven convergence (30–50 s) |
| **RSTP** | IEEE 802.1w, now merged into IEEE 802.1D-2004 and IEEE 802.1Q | Rapid convergence using a proposal/agreement handshake and port roles, typically sub-second to a few seconds |
| **MSTP** | IEEE 802.1s, now merged into IEEE 802.1Q | Multiple spanning tree instances, each mapped to a group of VLANs, enabling load balancing |

Vendor-specific variants exist (for example Cisco PVST+ and Rapid-PVST+, which run one tree per VLAN). They are not part of the IEEE standards, and their details differ by vendor and software version.

**Key Points**

- Spanning tree is a **loop prevention** protocol. Fast recovery after failure is a secondary design goal.
- Classic STP convergence in industrial networks is usually too slow for cyclic control traffic. RSTP or MSTP, or ring protocols (MRP, DLR, HSR/PRP, device-level rings), are typically used.
- Backward compatibility is built in. RSTP and MSTP bridges fall back to STP behavior on ports that receive legacy STP BPDUs, which reduces convergence speed on those ports.

### Why Industrial Networks Care

Industrial networks often use **ring** and **partial-mesh** topologies for cable redundancy. Without a loop-prevention mechanism, a ring of switches would collapse into a broadcast storm. Spanning tree is vendor-neutral and standards-based, and it interoperates between multi-vendor switches, which makes it common at the plant backbone and between machine cells. Deterministic or isochronous traffic usually needs recovery faster than RSTP can provide, so it is typically carried over protocols with bounded recovery (for example MRP with a typical 200 ms or 10 ms profile, or seamless redundancy such as PRP/HSR with zero recovery time).

### Fundamental Concepts

#### Bridge Protocol Data Units (BPDUs)

Switches exchange **BPDUs** to elect a root and compute the tree. BPDUs are sent to the reserved multicast MAC address `01:80:C2:00:00:00`. This address is in the range that standards-compliant bridges do not forward, so BPDUs are processed hop by hop.

| BPDU Type | Used By | Purpose |
| --- | --- | --- |
| Configuration BPDU (Type 0x00) | STP | Carries root bridge ID, path cost, sender bridge ID, port ID, and timers |
| TCN BPDU (Type 0x80) | STP | Topology Change Notification sent toward the root |
| RST BPDU (Type 0x02, version 2) | RSTP | Configuration BPDU extended with port role, state flags, proposal/agreement flags |
| MST BPDU (version 3) | MSTP | RST BPDU extended with MST configuration identifier and per-instance records |

BPDUs are encapsulated in LLC (DSAP/SSAP `0x42`) and are not VLAN-tagged on the common spanning tree in the usual standard behavior.

#### Bridge ID and Root Bridge Election

The **Bridge ID (BID)** is 8 bytes. In IEEE 802.1D-2004 and later it consists of:

| Field | Size | Description |
| --- | --- | --- |
| Bridge Priority | 4 bits | Multiple of 4096 (0, 4096, 8192, … 61440), default 32768 |
| System ID Extension | 12 bits | VLAN ID (per-VLAN variants) or MSTI ID (for MSTP instance) |
| MAC Address | 48 bits | Bridge base MAC address |

The bridge with the **lowest Bridge ID** (priority compared first, then MAC address) becomes the **root bridge**.

The comparison is numeric:

$$\text{BID} = (\text{Priority} \ll 48) + \text{MAC}$$

where lower values win.

**Key Points**

- Always set the root bridge priority deliberately (for example 4096 for the primary root, 8192 for the secondary). Leaving defaults lets the bridge with the lowest MAC (often the oldest switch) become root, which can lead to inefficient topologies.
- In industrial designs, the root is normally placed in the core or distribution layer, not in an edge machine cell.

#### Path Cost

Each link has a **path cost** inversely related to its speed. The root path cost is the sum of port costs along the path to the root.

| Link Speed | Legacy STP Cost (802.1D-1998, short) | RSTP/MSTP Cost (802.1D-2004, long) |
| --- | --- | --- |
| 10 Mbit/s | 100 | 2,000,000 |
| 100 Mbit/s | 19 | 200,000 |
| 1 Gbit/s | 4 | 20,000 |
| 10 Gbit/s | 2 | 2,000 |
| 100 Gbit/s | 1 (not distinguished) | 200 |

The long-cost method in IEEE 802.1D-2004 is calculated as:

$$\text{Cost} = \frac{20 \times 10^{9}}{\text{Link Speed in kbit/s}}$$

For example, a 1 Gbit/s link ($10^{6}$ kbit/s) yields $20{,}000$. Mixing short and long cost methods in the same network can produce unexpected root paths, so all bridges should use the same method.

#### Port Roles

| Role | Description | Protocol |
| --- | --- | --- |
| **Root Port** | The one port on a non-root bridge with the best path toward the root | STP, RSTP, MSTP |
| **Designated Port** | The port on a segment that offers the best path toward the root for that segment | STP, RSTP, MSTP |
| **Non-Designated (Blocking)** | A port that is neither root nor designated | STP |
| **Alternate Port** | Backup path to the root through a different bridge | RSTP, MSTP |
| **Backup Port** | Backup for a designated port on the same shared segment (same bridge) | RSTP, MSTP |
| **Master Port** | In MSTP, the port that provides the connection from an MST region to the root of the CIST | MSTP |

#### Port States

| STP State | RSTP State | Forwards Frames | Learns MACs | Receives/Sends BPDUs |
| --- | --- | --- | --- | --- |
| Disabled | Discarding | No | No | No |
| Blocking | Discarding | No | No | Receives only |
| Listening | Discarding | No | No | Yes |
| Learning | Learning | No | Yes | Yes |
| Forwarding | Forwarding | Yes | Yes | Yes |

RSTP collapses Disabled, Blocking, and Listening into a single **Discarding** state.

### Spanning Tree Calculation

The election and role assignment follow a fixed sequence:

1. **Elect the root bridge:** lowest Bridge ID.
2. **Elect one root port on each non-root bridge:** compare in order (a) lowest root path cost, (b) lowest sender Bridge ID, (c) lowest sender Port ID, (d) lowest local port ID.
3. **Elect one designated port per segment:** lowest root path cost advertised on the segment, then lowest sender Bridge ID, then lowest sender Port ID.
4. **Block everything else** (STP) or assign Alternate/Backup roles (RSTP/MSTP).

#### Priority Vector

A BPDU carries a **priority vector** that bridges compare to decide the best information:

$$\text{Vector} = \{\text{RootID},\ \text{RootPathCost},\ \text{BridgeID},\ \text{PortID}\}$$

The numerically lowest vector (compared field by field, left to right) is considered superior.

#### Worked Example

Consider a ring of four switches SW1–SW4, all linked at 1 Gbit/s using long costs (20,000 per link). SW1 has priority 4096 and the others have default 32768.

```mermaid
flowchart LR
    SW1["SW1 (Root, prio 4096)"] ---|"20000"| SW2["SW2 (prio 32768)"]
    SW2 ---|"20000"| SW3["SW3 (prio 32768)"]
    SW3 ---|"20000"| SW4["SW4 (prio 32768)"]
    SW4 ---|"20000"| SW1
```

**Calculation**

- Root: SW1 (lowest priority value).
- SW2: root path cost via SW1 = 20,000 (root port faces SW1).
- SW4: root path cost via SW1 = 20,000 (root port faces SW1).
- SW3: path via SW2 = 40,000 and path via SW4 = 40,000. This is a tie on cost, so the tie-break uses the sender Bridge ID. SW2 and SW4 have equal priority, so the lower MAC address wins. Suppose SW2 has the lower MAC.
- SW3 root port faces SW2. The SW3–SW4 link needs one end blocked. SW4 advertises root cost 20,000 and SW3 advertises 40,000 on that segment, so SW4 holds the designated port and **SW3's port toward SW4 becomes Alternate (blocking/discarding)**.

**Output** (illustrative result)

| Switch | Port toward | Role | State |
| --- | --- | --- | --- |
| SW1 | SW2 | Designated | Forwarding |
| SW1 | SW4 | Designated | Forwarding |
| SW2 | SW1 | Root | Forwarding |
| SW2 | SW3 | Designated | Forwarding |
| SW3 | SW2 | Root | Forwarding |
| SW3 | SW4 | Alternate | Discarding |
| SW4 | SW1 | Root | Forwarding |
| SW4 | SW3 | Designated | Forwarding |

If the SW1–SW2 link fails, SW2 receives superior information through SW3 only after SW3's Alternate port transitions, and the topology re-converges with SW3 now reaching the root through SW4.

### Classic STP (IEEE 802.1D-1998)

#### Timers

| Timer | Default | Role |
| --- | --- | --- |
| Hello Time | 2 s | Interval between BPDUs sent by the root bridge |
| Forward Delay | 15 s | Time spent in each of Listening and Learning |
| Max Age | 20 s | How long a bridge keeps stored BPDU information without refreshing |

#### Convergence

When a link fails, a blocked port must wait for **Max Age** to expire (20 s) before it starts transitioning, then spend **Forward Delay** twice (15 s Listening + 15 s Learning):

$$T_{conv} = T_{MaxAge} + 2 \times T_{FwdDelay} = 20 + 2 \times 15 = 50\ \text{s}$$

For direct link failures detected by the physical layer, the Max Age wait may be skipped, giving roughly 30 s. These numbers assume default timers.

#### Topology Change Handling

1. A bridge detecting a topology change sends a **TCN BPDU** out of its root port.
2. Each upstream bridge acknowledges it (via the TC-Ack flag) and forwards it toward the root.
3. The root sets the **TC flag** in its Configuration BPDUs for Max Age + Forward Delay seconds.
4. Bridges receiving the flag shorten the MAC table aging time to Forward Delay to flush stale entries quickly.

#### Timer Constraints

The standard defines relationships that must hold for stability:

$$2 \times (T_{FwdDelay} - 1) \ge T_{MaxAge}$$



$$T_{MaxAge} \ge 2 \times (T_{Hello} + 1)$$

The recommended network diameter assumption (7 bridges) is built into the default timers. Tuning timers for larger networks must follow these relationships.

### Rapid Spanning Tree Protocol (RSTP, IEEE 802.1w)

RSTP keeps the same election logic as STP but replaces timer-driven transitions with **explicit handshaking** between neighbors.

#### Key Improvements

- **New port roles:** Alternate and Backup ports are precomputed, so a replacement path is available immediately when the root port fails.
- **Edge ports:** Ports connected to end devices (PLC, drive, HMI) transition directly to Forwarding without any delay. Edge status is lost if a BPDU is received (unless BPDU Guard policy acts first).
- **Link type detection:** Full-duplex links are treated as **point-to-point** and are eligible for rapid transition. Half-duplex links are treated as **shared** and use the slower timer-based process.
- **BPDU as keepalive:** Every bridge sends its own BPDUs every Hello Time (2 s). Three missed BPDUs (6 s with defaults) means the neighbor information is declared aged out, rather than waiting for Max Age.
- **Proposal/Agreement handshake:** Designated ports negotiate transitions with neighbors using flags in the BPDU, rather than waiting for timers.
- **Topology change propagation:** Any non-edge port transition to Forwarding triggers a topology change that floods through the network (rather than using TCN BPDUs sent to the root).

#### Proposal/Agreement Handshake

```mermaid
sequenceDiagram
    participant A as Upstream Bridge (Designated Port)
    participant B as Downstream Bridge (new link)
    A->>B: BPDU with Proposal flag, port in Discarding
    Note over B: Receives superior info, port becomes Root Port candidate
    Note over B: Sync: moves all other non-edge ports to Discarding
    B->>A: BPDU with Agreement flag
    Note over A: Moves port to Forwarding immediately
    Note over B: Root Port moves to Forwarding
    Note over B: Sync repeats downstream on B's own designated ports
```

The **sync** operation means a bridge temporarily blocks its non-edge designated ports while negotiating, which prevents loops during the transition. The handshake ripples downstream hop by hop, so convergence time grows with network depth but remains much shorter than STP timers.

#### RSTP Convergence

- **Direct link failure on a point-to-point link:** often tens of milliseconds to about one second, depending on implementation.
- **Indirect failure** (the failure is not adjacent, for example a failure detected by missing BPDUs): about 3 × Hello Time = 6 s with default timers. [Inference: the exact figure depends on the vendor timer implementation and topology.]
- **Legacy STP neighbor present:** the port falls back to STP behavior and loses rapid transitions.

### Multiple Spanning Tree Protocol (MSTP, IEEE 802.1s)

RSTP/STP use a single tree for all VLANs, which blocks the same links for every VLAN and wastes redundant bandwidth. MSTP lets the administrator map groups of VLANs to separate **spanning tree instances**, each with its own root and topology, without needing one instance per VLAN.

#### Terminology

| Term | Meaning |
| --- | --- |
| **MST Region** | A set of bridges with identical MST configuration (name, revision level, VLAN-to-instance mapping) |
| **MSTI** | Multiple Spanning Tree Instance, a spanning tree inside a region for a set of VLANs (instances 1–4094) |
| **IST (Internal Spanning Tree)** | Instance 0 inside a region. It carries all VLANs not mapped to another instance and carries the region's BPDUs |
| **CST (Common Spanning Tree)** | The tree connecting regions (and legacy STP/RSTP bridges) to each other. Each region appears as a single virtual bridge |
| **CIST (Common and Internal Spanning Tree)** | The combination of the CST and the IST. It spans the entire network |

#### MST Configuration Identifier

Two bridges are in the same region only if all three of the following match exactly:

1. **Region name** (up to 32 characters)
2. **Revision number** (16-bit)
3. **VLAN-to-instance mapping table**, summarized as a 16-byte **MD5 digest** computed over the 4096-entry mapping

Even one VLAN mapped differently causes the bridges to be treated as being in different regions, which is a common cause of unexpected blocked ports.

#### Example: Load Balancing with Two Instances

Two distribution switches (DS1, DS2) connect to access switches in a ring or dual-homed layout.

| Instance | VLANs | Root Bridge | Secondary Root |
| --- | --- | --- | --- |
| 0 (IST) | Default / unmapped | DS1 | DS2 |
| 1 | 10, 20 (cell A control) | DS1 | DS2 |
| 2 | 30, 40 (cell B control) | DS2 | DS1 |

Cell A traffic uses the paths toward DS1 and Cell B traffic uses the paths toward DS2. Each uplink is blocked for one instance and forwarding for the other, so both uplinks carry traffic.

```mermaid
flowchart TB
    DS1["DS1: Root for MSTI 1, secondary for MSTI 2"]
    DS2["DS2: Root for MSTI 2, secondary for MSTI 1"]
    AS1["Access Switch 1"]
    AS2["Access Switch 2"]
    DS1 --- DS2
    AS1 ---|"Uplink A: fwd MSTI 1, blk MSTI 2"| DS1
    AS1 ---|"Uplink B: blk MSTI 1, fwd MSTI 2"| DS2
    AS2 ---|"Uplink A: fwd MSTI 1, blk MSTI 2"| DS1
    AS2 ---|"Uplink B: blk MSTI 1, fwd MSTI 2"| DS2
```

#### MSTP Behavior Notes

- Only the **IST (instance 0)** BPDUs are sent as standard RST BPDUs on the wire. MSTI information is carried as additional per-instance records inside the same MST BPDU, so one BPDU stream serves all instances.
- The number of BPDUs does not scale with the number of VLANs, which makes MSTP more scalable than per-VLAN protocols on large networks.
- Interoperability with RSTP/STP bridges outside the region is through the **CST**, where the whole region behaves like one bridge. Instance mappings are not exposed outside the region.
- The **hop count** (default 20) replaces Max Age inside a region for aging out information, because MSTP uses a remaining-hops counter in BPDUs.

### Comparison

| Feature | STP (802.1D-1998) | RSTP (802.1w) | MSTP (802.1s) |
| --- | --- | --- | --- |
| Number of trees | 1 | 1 | Multiple (per instance) |
| Convergence | 30–50 s | Typically sub-second to seconds | Same mechanism as RSTP |
| Port roles | Root, Designated, Non-designated | Adds Alternate, Backup | Adds Master, per-instance roles |
| Port states | 5 | 3 | 3 |
| Edge port support | No (PortFast is vendor-specific) | Yes | Yes |
| Load balancing | No | No | Yes, by VLAN groups |
| BPDU generation | Root only (relayed) | Every bridge | Every bridge |
| Scalability on many VLANs | One tree | One tree | High |
| Configuration complexity | Low | Low | Moderate to high |

### Protection Features

These features are standardized in concept but implemented with **vendor-specific names and commands**. Names below are common examples.

| Feature | Purpose | Typical Use |
| --- | --- | --- |
| **BPDU Guard** | Shuts down (err-disables) an edge port if a BPDU is received | PLC, drive, and HMI ports to stop rogue switches |
| **BPDU Filter** | Suppresses sending and/or processing BPDUs on a port | Use with caution, since it can hide loops |
| **Root Guard** | Prevents a port from becoming root port, so a superior BPDU puts it into a root-inconsistent state | Ports facing downstream or customer-controlled switches |
| **Loop Guard** | Prevents an Alternate/Root port from becoming Designated if BPDUs stop arriving unexpectedly (unidirectional link failure) | Point-to-point links between switches |
| **Edge / PortFast** | Immediate forwarding on edge ports | Device ports only |
| **Storm Control** | Rate-limits broadcast/multicast/unknown unicast | Last line of defense against loops |
| **UDLD / link-fault detection** | Detects unidirectional links | Fiber links |

**Key Points**

- Always enable edge port settings together with BPDU Guard on device-facing ports.
- An unprotected edge port that receives a rogue BPDU from a laptop or small unmanaged switch can trigger a root change and topology recalculation, interrupting production traffic.

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate the intent and must be adapted to the platform in use.

#### Linux Bridge (RSTP/STP Basics)

Linux's in-kernel bridge supports classic STP. RSTP and MSTP are typically provided by the userspace daemon `mstpd` (`mstpctl`).

```bash
# Create bridge and enable kernel STP
ip link add name br0 type bridge stp_state 1 priority 4096
ip link set eth0 master br0
ip link set eth1 master br0
ip link set br0 up
ip link set eth0 up
ip link set eth1 up

# Inspect STP details
bridge link show
bridge -d link show eth0
```

```bash
# With mstpd installed: use RSTP/MSTP
mstpctl setforcevers br0 rstp
mstpctl setbridgeprio br0 1          # priority is expressed in units of 4096
mstpctl setportadminedge br0 eth2 yes
mstpctl setportbpduguard br0 eth2 yes
mstpctl showbridge br0
mstpctl showport br0
```

#### Cisco-Style CLI Illustration (Rapid-PVST+ and MST)

```text
! Rapid PVST+ (vendor per-VLAN variant) with deliberate root placement
spanning-tree mode rapid-pvst
spanning-tree vlan 10,20 priority 4096
spanning-tree vlan 30,40 priority 8192

! Edge port with protection
interface GigabitEthernet1/0/10
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
 spanning-tree bpduguard enable
```

```text
! MSTP configuration (must match on all bridges in the region)
spanning-tree mode mst
spanning-tree mst configuration
 name PLANT-REGION-1
 revision 1
 instance 1 vlan 10,20
 instance 2 vlan 30,40
exit
spanning-tree mst 0-1 priority 4096
spanning-tree mst 2 priority 8192
```

#### Generic Industrial Managed Switch Illustration

Industrial switch vendors (for example Hirschmann, Siemens SCALANCE, Moxa, Phoenix Contact, Cisco IE) use their own CLI or web UI. The common parameters are:

```text
spanning-tree operation: enabled
protocol version: RSTP (or MSTP)
bridge priority: 4096
hello time: 2 s
forward delay: 15 s
max age: 20 s
edge port: enabled on device ports
BPDU guard: enabled on device ports
```

### Verification and Troubleshooting

#### Useful Checks

```bash
# Linux: view bridge STP state
bridge -d link
cat /sys/class/net/br0/bridge/root_id
cat /sys/class/net/br0/bridge/bridge_id
```

```text
! Cisco-style show commands (illustrative)
show spanning-tree
show spanning-tree summary
show spanning-tree vlan 10 detail
show spanning-tree mst configuration
show spanning-tree mst 1
show spanning-tree inconsistentports
```

**Output** (illustrative, abbreviated):

```text
VLAN0010
  Spanning tree enabled protocol rstp
  Root ID    Priority    4106
             Address     0011.2233.4400
             This bridge is the root
  Bridge ID  Priority    4106  (priority 4096 sys-id-ext 10)

Interface        Role Sts Cost      Prio.Nbr Type
---------------- ---- --- --------- -------- ----------------
Gi1/0/1          Desg FWD 4         128.1    P2p
Gi1/0/2          Desg FWD 4         128.2    P2p
Gi1/0/10         Desg FWD 4         128.10   P2p Edge
```

Note how the priority shown is the configured priority plus the VLAN ID (4096 + 10 = 4106) in per-VLAN variants.

#### Common Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Broadcast storm, switch CPU high | Loop from a missing or disabled STP, or a BPDU filter misuse | Enable STP, remove BPDU filter, use storm control |
| Unexpected root bridge | Default priorities, a new switch with lower MAC, or a rogue device | Set explicit priorities and enable Root Guard on boundary ports |
| Slow convergence (30 s+) | Legacy STP mode, or an STP-only neighbor forcing fallback on a port | Verify protocol version on all bridges and ports |
| Edge port flaps or err-disabled | Switch or unmanaged device connected to a port with BPDU Guard | Remove the device or reclassify the port |
| MSTP regions treated as separate | Region name, revision, or VLAN mapping mismatch | Compare the MST configuration digest on all bridges |
| Port stuck in root-inconsistent | Root Guard received superior BPDU | Find the source of the superior BPDU and fix root placement |
| Frequent topology changes | Flapping links or non-edge ports on end devices | Mark device ports as edge and investigate link quality |
| Unidirectional link blocks traffic | A fiber or cable fault causes one-way traffic | Enable Loop Guard or UDLD |

### Design Guidelines for Industrial Networks

1. **Choose the protocol deliberately.** Use RSTP or MSTP rather than legacy STP. For deterministic control traffic with tight recovery requirements, use ring protocols (such as MRP, DLR) or seamless redundancy (PRP/HSR) instead of relying on RSTP alone.
2. **Fix the root.** Assign primary and secondary root priorities in the core or distribution layer.
3. **Limit the diameter.** RSTP's proposal/agreement handshake and timers assume a bounded network diameter (the default assumption is 7 bridges). Rings with many switches can produce longer convergence. [Inference: the practical limit depends on the vendor implementation.]
4. **Classify ports.** Configure edge ports for end devices and enable BPDU Guard. Leave inter-switch links as non-edge.
5. **Use consistent cost methods.** Pick long path costs (802.1D-2004) on every switch to distinguish high-speed links.
6. **Keep MSTP simple.** Use few instances, document the VLAN-to-instance table, and apply identical configuration on every bridge in the region.
7. **Add protection.** Enable Root Guard on boundary ports, Loop Guard on inter-switch links, and storm control on all ports.
8. **Avoid mixing vendor-proprietary variants** (for example per-VLAN trees) with standard RSTP/MSTP without understanding the interworking rules.
9. **Test failover.** Measure recovery time with traffic generators or protocol analyzers under realistic load, because published convergence times are vendor- and topology-dependent.
10. **Document and monitor.** Record root placement, region configuration, and expected port roles. Monitor topology change counters and syslog or SNMP traps for root changes.

### Standards Reference Summary

| Standard | Content |
| --- | --- |
| IEEE 802.1D-1998 | Original STP (clause for spanning tree) |
| IEEE 802.1w-2001 | Rapid Spanning Tree Protocol amendment |
| IEEE 802.1D-2004 | Revision incorporating RSTP and removing legacy STP |
| IEEE 802.1s-2002 | Multiple Spanning Trees amendment |
| IEEE 802.1Q-2005 and later | Incorporates MSTP and RSTP for VLAN-aware bridges |
| IEEE 802.1Q-2014 / 802.1Q-2018 | Consolidated bridging specification covering RSTP, MSTP, and VLANs |

**Conclusion**

The spanning tree family provides standards-based loop prevention for switched Layer 2 networks. STP established the root-bridge and port-role model but converges slowly. RSTP retained that model and added explicit handshaking, Alternate/Backup roles, and edge ports for rapid recovery. MSTP extended RSTP with multiple instances and regions so that VLAN groups can use different forwarding topologies and all redundant links carry traffic. In industrial deployments, success depends on deliberate root placement, correct edge port and BPDU Guard configuration, consistent MSTP region settings, and verifying that recovery time meets the process requirements, falling back to ring or seamless-redundancy protocols when RSTP cannot meet them.

**Related Topics**

- IEEE 802.1Q VLAN tagging and trunking
- Link aggregation (IEEE 802.1AX / LACP) and its interaction with spanning tree
- Media Redundancy Protocol (MRP, IEC 62439-2) and ring redundancy
- Device Level Ring (DLR) for EtherNet/IP
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR), IEC 62439-3
- Shortest Path Bridging (IEEE 802.1aq) and loop-free alternatives
- Storm control, broadcast domain design, and loop detection
- Layer 2 security: BPDU Guard, Root Guard, port security, DHCP snooping
- Network resilience testing and failover time measurement
- Time-Sensitive Networking redundancy (IEEE 802.1CB frame replication and elimination)