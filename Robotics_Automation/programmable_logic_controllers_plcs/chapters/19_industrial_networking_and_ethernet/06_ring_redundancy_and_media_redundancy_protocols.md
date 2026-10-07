## Ring Redundancy and Media Redundancy Protocols


### Overview

**Ring redundancy** is the practice of connecting switches or devices in a closed loop so that any single cable or node failure leaves an alternate path available. **Media redundancy protocols** are the mechanisms that make this possible on Ethernet, which by itself cannot tolerate a physical loop: a loop causes frames to circulate indefinitely (a broadcast storm) and corrupts MAC address tables.

Redundancy protocols solve this in one of two ways:

| Approach | Principle | Examples |
| --- | --- | --- |
| **Blocking (reconfiguration-based)** | One link or port is logically blocked during normal operation; on a fault it is unblocked and the network reconverges | STP, RSTP, MSTP, MRP, DLR, vendor fast-ring protocols |
| **Seamless (duplication-based)** | Frames are sent over two paths at once and duplicates are removed at the receiver, so no reconvergence is needed | PRP, HSR, IEEE 802.1CB FRER, EtherCAT cable redundancy |

**Key Points**

- Ring topology costs little more than a line topology (one extra link) yet tolerates one fault.
- Reconfiguration-based protocols have a **recovery time**; the application's connection watchdog must exceed it, otherwise devices drop to a safe state.
- Seamless protocols have effectively **zero recovery time** but need duplicated paths or specialized hardware.
- A ring that has suffered a first fault is a line with no redundancy left, so **fault detection and repair** matter as much as the protocol.
- All ring members must support the same protocol; mixing protocols in one ring requires approved coupling mechanisms.

### Why Loops Are Dangerous in Ethernet

Ethernet frames carry no hop counter. When a broadcast, multicast, or unknown-unicast frame enters a physical loop, each switch floods it out of every port except the ingress port, so copies circulate forever and multiply.

| Effect | Consequence |
| --- | --- |
| **Broadcast storm** | Links saturate within seconds; real-time traffic is starved |
| **MAC table instability** | The same source MAC appears on alternating ports, so unicast frames are misdirected |
| **Duplicate frame delivery** | End devices receive multiple copies |
| **CPU overload** | Switch and device processors are consumed by flooded traffic |

Every ring therefore needs a loop-prevention or duplicate-handling mechanism. Never close a ring cable before the protocol is configured and running.

### Redundancy Performance Metrics

| Metric | Definition |
| --- | --- |
| **Recovery time** | Time from a fault until traffic flows again over the alternate path |
| **Convergence time** | Time until all switches have consistent forwarding state |
| **Maximum ring size** | Number of nodes for which the recovery-time guarantee holds |
| **Fault coverage** | Which faults are handled (link, node, manager) |
| **Bandwidth overhead** | Extra load from test frames or duplicated traffic |

The design rule linking recovery to the application is:

$$T_{watchdog} > T_{recovery} + T_{margin}, \qquad T_{watchdog} = T_{update} \times WDF$$

where $T_{update}$ is the cyclic update interval and $WDF$ is the watchdog (data-hold) factor.

**Example:** With MRP recovery of 200 ms and an update time of 8 ms, the watchdog factor must exceed about $200/8 = 25$ plus margin. A default factor of 3 would drop connections at every ring event.

### Spanning Tree Family (STP, RSTP, MSTP)

**STP (IEEE 802.1D)** builds a loop-free logical tree over any topology by electing a **root bridge** and blocking redundant ports. **RSTP (IEEE 802.1w, now part of 802.1D-2004 and 802.1Q)** speeds up convergence with explicit handshakes. **MSTP (IEEE 802.1s, part of 802.1Q)** maps groups of VLANs to separate spanning-tree instances so different VLANs can use different active links.

| Element | Description |
| --- | --- |
| **Root bridge** | The switch with the lowest bridge ID (priority plus MAC); the reference point of the tree |
| **Root port** | Port on a non-root switch with the best path to the root |
| **Designated port** | Port that forwards toward the segment away from the root |
| **Alternate / backup port** | Blocking ports ready to take over |
| **BPDU** | Bridge Protocol Data Unit exchanged between switches |

**Port states (RSTP):** discarding, learning, forwarding.

**Edge ports:** RSTP lets ports connected to end devices (not switches) skip the learning delay by being declared edge ports (PortFast on some vendors).

| Aspect | STP | RSTP | MSTP |
| --- | --- | --- | --- |
| Convergence | 30 to 50 s typical | Sub-second to a few seconds, topology dependent | Similar to RSTP per instance |
| Topology | Any mesh | Any mesh | Any mesh |
| Scope | One tree | One tree | Multiple trees by VLAN group |
| Industrial suitability | Poor | Acceptable for non-critical or backbone use | Backbone and large plants |

RSTP convergence in real ring topologies varies with ring size and implementation; it is generally slower and less predictable than industrial ring protocols, so it is more common on plant backbones than on tightly timed machine networks. [Inference] Exact figures depend on the vendor and topology.

**Protection features commonly paired with RSTP:**

| Feature | Purpose |
| --- | --- |
| **BPDU guard** | Disables an edge port that receives a BPDU (rogue switch protection) |
| **Root guard** | Prevents a port from becoming a root port toward an unauthorized switch |
| **Loop guard** | Prevents alternate ports from forwarding if BPDUs stop arriving |

### Media Redundancy Protocol (MRP, IEC 62439-2)

**MRP** is the ring protocol standardized in IEC 62439-2 and widely used with PROFINET. It supports rings of up to 50 nodes for its standard recovery guarantee.

#### Roles

| Role | Function |
| --- | --- |
| **Media Redundancy Manager (MRM)** | Monitors the ring with test frames and controls one blocked port |
| **Media Redundancy Client (MRC)** | Forwards frames on both ring ports and reacts to link changes |
| **Media Redundancy Automanager (MRA)** | Optional role where several nodes can negotiate who acts as manager (implementation dependent) |
| **Media Redundancy Interconnection Manager/Client (MIM/MIC)** | Couples two rings for redundant interconnection |

#### Operating Principle

1. The MRM blocks one of its two ring ports for normal data frames but keeps sending **MRP_Test** frames out of both ring ports.
2. In a healthy ring, test frames circle around and arrive at the opposite port; the ring is **closed**.
3. When a link or node fails, test frames stop arriving (or a client sends a **link-down** notification), so the MRM declares the ring **open**.
4. The MRM unblocks its port and sends **MRP_TopologyChange** frames so all nodes flush their MAC tables.
5. Traffic resumes over the line formed by the surviving links.
6. When the fault is repaired, the MRM detects returning test frames, re-blocks a port, and again signals a topology change.

```mermaid
sequenceDiagram
    participant M as MRM (manager)
    participant C1 as MRC 1
    participant C2 as MRC 2
    participant C3 as MRC 3
    M->>C1: MRP_Test (port 1)
    C1->>C2: forward
    C2->>C3: forward
    C3->>M: MRP_Test arrives at port 2 - ring CLOSED
    Note over C2,C3: Link C2-C3 fails
    C2->>M: MRP_LinkChange (down)
    M->>M: Unblock port, ring OPEN
    M->>C1: MRP_TopologyChange (flush MAC tables)
    Note over M,C3: Traffic flows around both ends of the broken ring
```

#### Timing

| Parameter | Typical Value |
| --- | --- |
| Standard recovery profiles | 500 ms, 200 ms, 30 ms, 10 ms (selected by test-interval and count settings) |
| Test frame interval | Configurable (for example 3.5 ms to 20 ms depending on the profile) |
| Maximum nodes for guaranteed profile | 50 (for the 200 ms and 500 ms profiles; faster profiles support fewer) |

The shorter profiles require capable hardware and smaller rings. Check each device's supported recovery profile, because the ring performs at the level of its slowest member. [Inference] Practical achieved times are usually below the maximum stated by the profile.

Approximate recovery time is bounded by the detection time plus the reconfiguration time:

$$T_{recovery} \approx T_{detect} + T_{flush}$$

where $T_{detect}$ depends on link-down notification (fast, if a node sees the loss of link) or test-frame timeout (slower, if the failure is silent), and $T_{flush}$ is the time for topology-change propagation and MAC table relearning.

#### MRP Interconnection

Two rings can be coupled redundantly using an **MRP Interconnection** with two coupling links (one active, one standby) so a single failure of a coupling link or coupling node does not isolate a ring.

### Device Level Ring (DLR, ODVA)

**DLR** is the ring protocol of EtherNet/IP, defined by ODVA. Devices need **embedded 2-port switches with DLR support**; ordinary switches or devices without DLR firmware cannot be inserted in the ring.

#### Roles

| Role | Function |
| --- | --- |
| **Active ring supervisor** | Sends **beacon** frames in both directions, blocks one port for data during normal operation, and controls reconfiguration |
| **Backup ring supervisor(s)** | Take over if the active supervisor fails (highest precedence value wins) |
| **Ring node** | Forwards frames, reports link status, and reacts to beacons |
| **Redundant gateway** | Optional coupling of a DLR ring to another network |

#### Operating Principle

1. The active supervisor sends beacon frames out of both ring ports and blocks data on one of them (beacons still pass).
2. In normal operation, beacons circulate and arrive at the other port, confirming a closed ring (**normal state**).
3. A node that detects a link loss sends a link-status notification (Link_Status/Neighbor_Check frames) to the supervisor. Beacon timeout also signals a fault.
4. The supervisor unblocks its port, the ring becomes a line (**fault state**), and nodes flush their forwarding tables when beacons announce the change.
5. When the fault clears, the supervisor re-blocks a port.

| Parameter | Typical Value |
| --- | --- |
| Ring size | Up to 50 nodes commonly cited for the timing figure |
| Recovery time | Low milliseconds for small rings; the beacon interval and timeout influence the worst case (defaults around tens of ms for the timeout) |
| Beacon interval | Configurable (default in the range of 400 µs; timeout multiples thereof) |

Figures depend on ring size, beacon interval, and hardware. [Inference] Published performance claims should be verified against the device and controller documentation.

**DLR limits:** Only DLR-capable devices belong in the ring, but a ring can host non-DLR devices behind a DLR-capable switch acting as a gateway. A ring should have exactly one active supervisor, and a backup supervisor is recommended for availability.

### High-availability Seamless Redundancy (HSR, IEC 62439-3)

**HSR** creates a ring in which every frame is sent simultaneously in both directions.

| Element | Description |
| --- | --- |
| **DANH** | Doubly Attached Node for HSR, with two ring ports and an internal forwarding function |
| **HSR tag** | Adds a 6-byte tag with a path identifier, length, and a sequence number |
| **Duplicate discard** | The receiver keeps the first copy and discards the second based on source address and sequence number |
| **RedBox** | Redundancy Box connecting a non-HSR device or network to the ring |
| **QuadBox** | Couples two HSR rings |

**Behavior:** A source sends one copy clockwise and one counter-clockwise. Under normal conditions the destination receives both and drops the later copy. After a single cable or node failure, at least one copy still arrives, so recovery time is **zero**.

```mermaid
flowchart LR
    S[Source DANH] -- Copy A --> N1[Node 1] --> N2[Node 2] --> D[Destination DANH]
    S -- Copy B --> N4[Node 4] --> N3[Node 3] --> D
```

**Trade-offs:**

- Each frame occupies both directions of the ring, so bandwidth for unicast traffic is effectively halved and the ring load grows with the number of nodes.
- Requires HSR-capable devices (frame tagging and duplicate handling in hardware or firmware).
- Used widely in power utility automation (IEC 61850 substations).

### Parallel Redundancy Protocol (PRP, IEC 62439-3)

**PRP** achieves seamless redundancy with **two completely independent LANs**, called LAN A and LAN B.

| Element | Description |
| --- | --- |
| **DANP** | Doubly Attached Node for PRP, connected to both LANs |
| **SAN** | Singly Attached Node, connected to one LAN only |
| **RedBox** | Attaches a SAN to both LANs |
| **Redundancy Control Trailer (RCT)** | Six-byte trailer added to each frame with a sequence number and LAN identifier |

The sender transmits the same frame on both LANs. The receiver accepts the first copy and discards the duplicate identified by the RCT. The two LANs can have different topologies and are not aware of each other, so a failure in one has no effect on the other.

| Aspect | HSR | PRP |
| --- | --- | --- |
| Topology | Ring | Two independent networks (any topology) |
| Infrastructure | No extra switches needed in a pure ring | Two complete switch infrastructures |
| Recovery time | Zero | Zero |
| Fault isolation | Single ring | Complete network separation (protects against network-wide faults such as a storm on one LAN) |
| Cost | Lower infrastructure cost | Higher (doubled network) |

### EtherCAT Cable Redundancy

EtherCAT normally passes a single frame through all devices in a line and returns it. **Cable redundancy** closes the line into a ring by connecting the last device back to a second port of the master.

- The master sends the frame out of both ports.
- In normal operation the frame passes through all devices in one direction and returns on the other port.
- On a cable break, the two frames each reach the devices up to the break, so **all devices remain reachable** with no recovery time (bumpless), provided the master supports it.
- A break is detected by the master and reported so it can be repaired.

Slave devices need no special redundancy function, but the master needs two Ethernet ports and redundancy support. [Inference] Configuration options and behavior differ across master implementations.

### IEEE 802.1CB Frame Replication and Elimination (FRER)

**FRER** is the TSN counterpart to PRP and HSR. It replicates frames of selected streams over disjoint paths and eliminates duplicates at a merge point using a sequence number in the R-TAG. Redundancy can be applied per stream, so only critical traffic pays the bandwidth cost. It uses arbitrary topologies that provide disjoint paths, including rings.

### Link Aggregation as Link Redundancy (IEEE 802.1AX, LACP)

Link aggregation bundles several physical links between two devices into one logical link, adding bandwidth and link-level redundancy.

| Aspect | Description |
| --- | --- |
| **LACP** | Link Aggregation Control Protocol negotiates the bundle and detects link failure |
| **Failover** | Traffic redistributes over the remaining links, typically in well under a second |
| **Scope** | Protects against link failure between two adjacent devices, not against failure of an endpoint switch |
| **Load distribution** | Per-flow hashing (addresses or ports), so a single flow uses one member link |

Link aggregation is common between distribution and core switches and is often combined with ring or spanning-tree protocols for the rest of the network.

### Proprietary and Vendor Ring Protocols

Many switch vendors provide fast ring protocols (for example vendor-branded ring or chain protocols) with recovery times from a few milliseconds to a few tens of milliseconds and support for larger ring sizes or coupled rings. They typically work only among the same vendor's switches. Use them where the protocol vendor's interoperability rules permit and where ring members are homogeneous, and avoid them inside rings that include third-party PROFINET or EtherNet/IP devices needing MRP or DLR.

### Protocol Comparison

| Protocol | Standard | Topology | Recovery Time (typical) | Seamless | Typical Ecosystem |
| --- | --- | --- | --- | --- | --- |
| **STP** | IEEE 802.1D | Any | 30 to 50 s | No | Legacy IT |
| **RSTP** | IEEE 802.1w / 802.1D-2004 | Any | Sub-second to seconds | No | Plant backbones |
| **MSTP** | IEEE 802.1s | Any | Similar to RSTP | No | Large VLAN-based networks |
| **MRP** | IEC 62439-2 | Ring | 10 ms to 500 ms by profile (200 ms typical) | No | PROFINET |
| **DLR** | ODVA | Ring | Low ms for small rings | No | EtherNet/IP |
| **HSR** | IEC 62439-3 | Ring | 0 | Yes | Substation automation, motion |
| **PRP** | IEC 62439-3 | Dual network | 0 | Yes | Substations, critical infrastructure |
| **FRER** | IEEE 802.1CB | Any with disjoint paths | 0 | Yes | TSN networks |
| **EtherCAT cable redundancy** | ETG | Ring (line closed at master) | 0 (bumpless) | Yes | EtherCAT machines |
| **LACP** | IEEE 802.1AX | Parallel links | Sub-second | No | Uplinks |

Recovery times are typical values and vary with ring size, hardware, and configuration; confirm with vendor documentation.

### Selecting a Protocol

```mermaid
flowchart TD
    A[Redundancy requirement] --> B{Can the process tolerate interruption during recovery?}
    B -- No --> C{Ring or dual network?}
    C -- Ring --> D[HSR, EtherCAT cable redundancy, or FRER on ring]
    C -- Dual network --> E[PRP or FRER]
    B -- Yes --> F{Which control ecosystem?}
    F -- PROFINET --> G[MRP; check recovery profile and watchdog]
    F -- EtherNet/IP --> H[DLR]
    F -- Mixed / IT backbone --> I[RSTP or MSTP]
    F -- Single-vendor switches --> J[Vendor fast ring, if interoperability is not needed]
```

**Selection factors:**

1. **Application tolerance:** Compare the watchdog time of devices to the recovery time.
2. **Ecosystem support:** Controllers and field devices must support the protocol (MRP in PROFINET devices, DLR in EtherNet/IP devices).
3. **Ring size:** Recovery guarantees hold only up to the maximum node count.
4. **Bandwidth:** HSR and PRP duplicate traffic.
5. **Cost:** Seamless methods need special hardware or doubled infrastructure.
6. **Safety functions:** Safety protocols (PROFIsafe, CIP Safety, FSoE) have their own response-time monitoring, so the network's recovery time must fit within the safety function response time.
7. **Standards and interoperability:** Prefer standardized protocols in multi-vendor plants.

### Ring Design Examples

#### Example 1: PROFINET Machine Ring With MRP

**Situation:** A PLC and 12 remote I/O blocks (each with two ports) on a packaging machine; update time 4 ms; requirement to survive one cable break.

**Design:** Connect PLC port 1, the 12 devices in series, and back to PLC port 2. Configure the PLC as MRM and all devices as MRC in the same MRP domain.

**Timing check:** Selected MRP profile 200 ms. With $T_{update} = 4\ \text{ms}$:

$$WDF > \frac{200}{4} = 50 \;\Rightarrow\; WDF = 64 \text{ (next available value)}, \quad T_{watchdog} = 256\ \text{ms}$$

Whether a 256 ms data-hold is acceptable depends on the process's safe-state behavior. If not, choose an MRP profile with faster recovery supported by all devices, or a seamless approach.

#### Example 2: EtherNet/IP Ring With DLR

**Situation:** A controller with two ports and 8 DLR-capable drives and I/O modules; RPI 10 ms; connection timeout multiplier 4.

**Design:** Configure the controller (or a DLR-capable switch) as the active supervisor and a second capable node as backup supervisor. Confirm all devices report DLR support in their documentation.

**Timing check:** Connection timeout is $10 \times 4 = 40\ \text{ms}$, which exceeds typical DLR recovery in small rings, but verify with measurement because ring size and beacon settings vary.

#### Example 3: Plant Backbone Ring With RSTP and Redundant Coupling

**Situation:** Four building switches in a fiber ring with a core switch at the control room; cells hang off each building switch as stars.

**Design:** RSTP on the backbone, core switch set as root (lowest priority), secondary root configured on a second core-connected switch, edge ports on all end-device ports with BPDU guard.

**Result:** A single fiber cut leaves all buildings reachable after RSTP converges. Cell-level rings (for example MRP inside machines) connect to the backbone through defined coupling points, with protocol boundaries clearly documented.

### Ring Coupling and Multiple Rings

| Method | Description |
| --- | --- |
| **MRP Interconnection** | Two MRP rings coupled through redundant links using MIM/MIC roles |
| **Dual-homed connection** | Each ring attaches to the other through two switches and two links; a coupling protocol controls which link forwards |
| **Ring-in-ring** | A small machine ring connects to a backbone ring at two points |
| **Redundant gateway (DLR)** | DLR ring attaches to the wider network through redundant gateways |
| **Protocol boundary** | Use a switch that runs both protocols (for example MRP inside, RSTP outside) so that each protocol terminates at the boundary; the boundary switch must be configured so BPDUs and ring frames are not leaked across |

Improvised couplings often create loops; use documented mechanisms from the switch vendor.

### Configuration Example

**Example: Generic MRP configuration (illustrative, vendor-neutral syntax)**

```text
! Manager (for example the controller-side switch)
mrp domain 1
  role manager
  ring-port-1 port1
  ring-port-2 port2
  recovery-profile 200ms

! Client (each ring member)
mrp domain 1
  role client
  ring-port-1 port1
  ring-port-2 port2
```

For PROFINET, roles are commonly assigned in the controller's engineering software so that the domain is consistent. Command names, options, and supported profiles differ between products. Consult the manufacturer's documentation.

**Example: RSTP baseline (generic)**

```text
spanning-tree mode rstp
spanning-tree priority 4096          ! root candidate; use 8192 on the secondary root
interface range port1-port8          ! end-device ports
  spanning-tree edge-port
  spanning-tree bpdu-guard enable
interface uplink1
  spanning-tree link-type point-to-point
```

### Commissioning and Verification

1. **Prepare the topology as a line first:** Connect the ring but leave the closing cable disconnected.
2. **Configure roles and parameters** on every member (single manager or supervisor, domain or ring ID, consistent profile).
3. **Verify all members report the protocol active** with the ring shown as open.
4. **Close the ring** and confirm the manager reports a closed ring and that exactly one port is blocked (for blocking-based protocols).
5. **Measure recovery time:** Unplug cables at various positions (near the manager, mid-ring, and far end) and power off nodes; record the disruption with a ping, a controller diagnostic buffer, or a protocol analyzer.
6. **Compare** the measured worst case with the connection watchdog and safety response times.
7. **Test the manager failover** (for DLR backup supervisors and MRA).
8. **Check the fault reporting path:** Confirm a ring-open condition raises an alarm to the PLC, SCADA, or network management system.
9. **Document** ring roles, ports, profiles, and recovery measurements, and back up configurations.

### Monitoring and Diagnostics

| Item | What to Monitor |
| --- | --- |
| **Ring state** | Closed or open (manager/supervisor status); alarm on open |
| **Port states** | Which port is blocked, link up/down events |
| **Topology change counters** | Frequent changes indicate flapping links |
| **Error counters** | CRC and alignment errors point to marginal cables or connectors |
| **Supervisor/manager identity** | Ensure exactly one active manager or supervisor |
| **HSR/PRP counters** | Duplicates discarded, frames received per LAN; a persistent imbalance shows a failing path |
| **Redundancy status in PLC** | Expose ring status via diagnostic function blocks or device alarms |

Because a ring hides its first fault (traffic keeps flowing), a monitored alarm is essential; otherwise the network runs without redundancy until a second fault causes an outage.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Broadcast storm when the ring cable is closed | No manager configured, two protocols conflicting, or protocol disabled on a member | Open the ring, verify roles and protocol on every member, then close it |
| Ring always reported open | Faulty cable or connector, a member without ring support, wrong ring ports, or mismatched domain | Check link LEDs, ring port assignment, and domain IDs |
| Connections drop during a ring event | Watchdog shorter than recovery time | Increase the watchdog or update time, or select a faster or seamless protocol |
| Two managers alarm | More than one node configured as manager or supervisor | Correct the roles (single manager; backup only where supported) |
| Recovery slower than expected | Silent failure detected by test-frame timeout, large ring, slow member, or slow MAC-table flush | Use link-down detection, check the profile of every member, and reduce ring size |
| Some devices unreachable after recovery | MAC tables not flushed, or a VLAN missing on the alternate path | Verify topology-change handling and that all VLANs are allowed on ring ports |
| RSTP unexpected root change | Rogue switch or default priority on a new switch | Set explicit root priorities; enable BPDU and root guard |
| Flapping ring | Intermittent cable, connector, or EMI | Inspect physical layer; check error counters and shield grounding |
| HSR/PRP frame duplicates seen at an end device | Non-redundant device attached without a RedBox, or misconfigured node | Attach through a RedBox; verify node types |
| PROFINET topology mismatch after a ring event | LLDP information changed during reconfiguration | Refresh the online topology and compare with the configured topology |
| Multicast I/O lost after recovery | IGMP snooping tables not relearned | Check querier operation and snooping behavior after topology change |

Behavior varies by vendor, firmware, and installation; consult manufacturer documentation.

### Best Practices Summary

- Choose the protocol from **application tolerance**: compare recovery time with connection watchdogs and safety response times.
- Use **standardized, ecosystem-native protocols** (MRP for PROFINET, DLR for EtherNet/IP) in multi-vendor machine networks.
- Ensure **every ring member supports the protocol**; never place unmanaged switches inside a ring.
- Keep **exactly one manager or supervisor** per ring, and plan a backup where the protocol supports it.
- **Configure and verify before closing** the ring to avoid broadcast storms.
- Keep **ring sizes within the guaranteed limits** and use ring coupling for larger networks.
- Carry **all required VLANs on both ring ports** and on redundant paths.
- **Monitor ring status** and alarm on any open ring so a first fault is repaired quickly.
- **Test failure scenarios** (cable pull, node power-off, manager failover) at commissioning and after changes.
- Use **seamless redundancy** (HSR, PRP, FRER, EtherCAT cable redundancy) where no interruption can be tolerated.
- **Document** ring roles, profiles, ports, and measured recovery times.

### Conclusion

Ring redundancy turns a low-cost line topology into a single-fault-tolerant network, but only if a media redundancy protocol prevents loops and restores connectivity after a failure. Reconfiguration-based protocols such as RSTP, MRP, and DLR block one path in normal operation and recover in milliseconds to seconds, so their recovery time must be matched to the application's watchdogs. Seamless protocols such as HSR, PRP, FRER, and EtherCAT cable redundancy duplicate traffic to achieve zero recovery time at the cost of bandwidth or infrastructure. Reliable designs combine the correct protocol for the control ecosystem, disciplined commissioning and fault testing, active monitoring of ring state, and clear documentation.

**Related Topics**

- IEC 62439 series (MRP, PRP, HSR) in depth
- RSTP and MSTP configuration for plant backbones
- PROFINET MRP and system redundancy
- EtherNet/IP DLR supervisor configuration
- IEEE 802.1CB FRER and Time-Sensitive Networking
- Link aggregation and multi-chassis uplinks
- Ring coupling and multi-ring architectures
- Network monitoring of redundancy state via SNMP and PLC diagnostics
- Safety network response-time calculation with redundancy
- Fiber ring design for plant backbones