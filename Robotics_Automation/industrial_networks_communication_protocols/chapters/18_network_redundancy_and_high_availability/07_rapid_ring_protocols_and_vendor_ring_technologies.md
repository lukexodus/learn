## Rapid Ring Protocols and Vendor Ring Technologies


### Overview

**Rapid ring protocols** are Layer 2 redundancy mechanisms designed specifically for ring topologies in industrial Ethernet. They trade the generality of spanning tree (which supports arbitrary meshes) for much faster and more predictable recovery. Most of them work by logically breaking the ring at one point (a blocked port) during normal operation, and unblocking it when a fault is detected. Many were developed by switch vendors before open standards existed, and several remain in wide use alongside the open standards: MRP (IEC 62439-2), DLR (ODVA), and ITU-T G.8032 ERPS.

**Key Points**

- Purpose: sub-second (often tens of milliseconds) recovery from a single link or node failure in a ring.
- Common principle: one logical block in the ring prevents loops; a fault moves or removes the block.
- Most vendor ring protocols are **proprietary**, so interoperability between vendors is generally not available unless the protocol is standardized (for example MRP, ERPS, DLR).
- Recovery time claims are vendor-reported and depend on ring size, traffic, link type, and hardware; treat published figures as [Unverified] until tested on the target hardware.
- Rapid ring protocols recover from a fault, but they are **not bumpless**; zero-recovery-time needs PRP or HSR (IEC 62439-3).

### Why Not Just Use STP or RSTP

| Aspect | STP (802.1D) | RSTP (802.1w) | Rapid ring protocols |
| --- | --- | --- | --- |
| Topology | Any mesh | Any mesh | Ring (or ring-coupled) only |
| Typical recovery | Tens of seconds | Hundreds of ms to seconds, depends on diameter [Inference] | Milliseconds to a few hundred ms |
| Determinism | Low | Moderate, degrades with network size | High, bounded by ring size and timers |
| Recovery mechanism | Root election, timer-based | Proposal/agreement handshake | Dedicated ring manager or link-down signaling |
| Configuration | Mostly automatic | Mostly automatic | Explicit roles per ring |

RSTP's proposal/agreement handshake propagates hop by hop, so worst-case recovery grows with network diameter, and in some topologies it can fall back to timer-based behavior. Ring protocols avoid this by using a designated node and dedicated fault signaling.

### General Operating Model

```mermaid
flowchart LR
    M["Ring Master / Manager<br/>(one port BLOCKED)"] --- S1["Switch 1"]
    S1 --- S2["Switch 2"]
    S2 --- S3["Switch 3"]
    S3 --- S4["Switch 4"]
    S4 -. "logical block" .- M
```

Most ring protocols share the same phases:

1. **Normal state:** the manager blocks one ring port for data traffic, turning the ring into a line. Health frames still pass through the block.
2. **Fault detection:** either the manager notices missing health frames (polling) or an adjacent node reports link loss (event-driven signaling).
3. **Reconfiguration:** the manager opens the blocked port, and switches flush their MAC forwarding tables so frames are not sent toward the failed segment.
4. **Restoration:** when the fault clears, the manager re-blocks a port and triggers another flush.

#### Recovery Time Model

Recovery time is the sum of several contributions:

$$t_{recovery} = t_{detect} + t_{propagate} + t_{unblock} + t_{flush}$$

where $t_{detect}$ is the time to notice the failure (link-down interrupt or health-frame timeout), $t_{propagate}$ is the time for the fault message to reach the manager, $t_{unblock}$ is the time to change the port state, and $t_{flush}$ is the time for forwarding tables to be cleared and relearned. Polling-based detection is bounded by:

$$t_{detect,poll} \approx n_{miss} \times t_{interval}$$

where $n_{miss}$ is the number of missed health frames tolerated and $t_{interval}$ is the health-frame interval. Event-driven link-down notification can reduce $t_{detect}$ to near the link-loss detection time of the PHY.

### Standardized and Open Ring Protocols

#### ERPS (ITU-T G.8032)

**Ethernet Ring Protection Switching (ERPS)** is an ITU-T standard originally developed for carrier Ethernet and widely supported on industrial and telecom switches.

- **RPL (Ring Protection Link):** the link that is blocked in normal state, with an **RPL Owner** node that controls the block and an optional **RPL Neighbor**.
- **R-APS (Ring Automatic Protection Switching) messages:** control frames exchanged on a dedicated control VLAN, signaling signal-fail (SF), no-request (NR), and flush events.
- **Versions:** G.8032 v1 supports single rings; v2 adds multiple rings, ladder topologies, sub-rings, revertive and non-revertive modes, manual switch and forced switch commands.
- **Recovery:** the standard targets sub-50 ms protection switching for ring-friendly conditions [Unverified for specific hardware].
- **Timers:** guard timer, wait-to-restore (WTR), and hold-off timers prevent oscillation.

```mermaid
sequenceDiagram
    participant N1 as Node 1
    participant N2 as Node 2 (detects SF)
    participant RPL as RPL Owner
    Note over N1,RPL: Idle state, RPL blocked
    N2->>N1: R-APS (SF), flush FDB
    N2->>RPL: R-APS (SF)
    RPL->>RPL: Unblock RPL
    Note over N1,RPL: Protecting state, ring operates as a line
    N2->>RPL: R-APS (NR) after fault clears
    RPL->>RPL: Wait-to-restore, then re-block RPL
```

#### MRP (IEC 62439-2)

**Media Redundancy Protocol** is the open ring standard used with PROFINET. A Media Redundancy Manager blocks one port and monitors the ring with test frames, and clients signal link changes. Profiles of 500, 200, 30, and 10 ms maximum recovery are defined, with the faster ones needing suitable hardware. MRP has its own dedicated coverage as a separate topic.

#### DLR (ODVA)

**Device Level Ring** is the EtherNet/IP ring protocol for end devices with embedded two-port switches, using a supervisor that sends beacon frames in both directions. It is defined by ODVA rather than an international standards body. DLR has its own dedicated coverage as a separate topic.

#### RSTP-Based Rings

Some deployments simply run RSTP on a ring topology. Recovery is slower and less deterministic than dedicated ring protocols, but interoperability is broad and configuration is simple.

### Vendor Ring Technologies

The following are widely known vendor ring technologies. Names, capabilities, and claimed recovery times vary by product line and firmware version, and the figures below are vendor-published claims [Unverified] that should be checked against current datasheets.

| Technology | Vendor | Notes |
| --- | --- | --- |
| **HIPER-Ring** | Hirschmann (Belden) | One of the earliest industrial ring protocols; a redundancy manager blocks a port and monitors with ring-check frames |
| **Fast HIPER-Ring** | Hirschmann | Faster variant with event-driven signaling |
| **Turbo Ring / Turbo Ring V2** | Moxa | Ring master with backup master; V2 supports multiple coupled rings |
| **Turbo Chain** | Moxa | Chain topology extension without closing a physical ring |
| **X-Ring / X-Ring Pro** | Korenix, Oring, and others | Master switch blocks a port; used broadly among smaller vendors |
| **RSR (Rapid Spanning Ring)** and **HSR-style ring variants** | Various | Naming varies; verify the exact mechanism per product |
| **Rapid Ring / RRP** | Cisco (industrial series) | Vendor-specific ring mechanisms on Cisco industrial switches, alongside REP |
| **REP (Resilient Ethernet Protocol)** | Cisco | Segment-based protocol with a blocked port per segment and preemption controls |
| **Flex Links** | Cisco | Simple primary/backup uplink pair, not a ring protocol |
| **EAPS (Ethernet Automatic Protection Switching)** | Extreme Networks (RFC 3619) | Master node with control VLAN, published as an informational RFC |
| **ERP / S-Ring** | Siemens (SCALANCE) | Siemens implements MRP and HRP (High Speed Redundancy Protocol) alongside standard protocols |
| **HRP (High Speed Redundancy Protocol)** | Siemens | Proprietary fast ring protocol for SCALANCE switches |
| **Media Redundancy Protocol with Ring Coupling** | Multiple | Standard MRP coupled through interconnection |
| **Ring Redundancy / Fast Ring** | Phoenix Contact, Weidmüller, Westermo, others | Vendor-specific names, often with an MRP option |
| **FRNT (Fast Reconfiguration of Network Topology)** | Westermo | Ring protocol with recovery time claims in the low tens of ms |
| **RedundantRing / SuperRing** | Various | Names used by several smaller vendors |

**Key Points**

- Vendor names change over time and across product families; the same name can refer to slightly different behaviors on different generations of hardware.
- The mechanism is usually the same family: a manager or master, a blocked port, and health or link-status signaling.
- Interoperability across vendors generally requires standardized protocols such as MRP or ERPS.

### Example Vendor Protocol Details

#### Hirschmann HIPER-Ring

- A **Redundancy Manager (RM)** blocks one of its ring ports and sends ring-check frames.
- If check frames stop arriving, the RM unblocks the port.
- The vendor documents ring recovery times in the hundreds of milliseconds for the original HIPER-Ring and lower for Fast HIPER-Ring [Unverified; verify against the product documentation].
- Ring size limits apply to keep recovery within specification.

#### Moxa Turbo Ring V2

- One switch becomes the **Master**, and the **Backup Master** takes over if the master fails.
- The master blocks one ring port, and other switches are slaves.
- Turbo Ring V2 supports **ring coupling**, where two rings are joined by a backup path, and **dual homing** to attach a ring to an upstream network.
- Vendor documentation claims recovery in the tens to low hundreds of milliseconds depending on ring size and version [Unverified].

#### Cisco REP

- Devices are arranged in **segments** with two edge ports, and one alternate port is blocked per segment.
- Failures trigger **link status layer (LSL)** messaging, and a **hardware flood layer (HFL)** helps distribute notifications quickly.
- Preemption can be automatic or manual, and VLAN load balancing can put different VLANs on different blocked ports.
- REP is Cisco proprietary. Interoperation with non-Cisco devices is not expected.

#### EAPS (RFC 3619)

- A **master node** blocks its secondary port for the protected VLANs, and sends health-check frames on a **control VLAN**.
- Transit nodes forward health frames and report link-down events.
- EAPS domains protect specific VLANs, so multiple domains can share a physical ring.

### Ring Coupling and Multi-Ring Designs

Large networks are built from several rings joined together. The join must not create a loop across rings.

```mermaid
flowchart TB
    subgraph R1["Ring 1"]
        A1["Manager 1"] --- A2["Switch A2"]
        A2 --- A3["Switch A3 (coupler)"]
        A3 --- A1
    end
    subgraph R2["Ring 2"]
        B1["Manager 2"] --- B2["Switch B2 (coupler)"]
        B2 --- B3["Switch B3"]
        B3 --- B1
    end
    A3 == "primary coupling link" === B2
    A2 -. "standby coupling link" .- B3
```

Common coupling mechanisms:

| Mechanism | Description |
| --- | --- |
| **Ring coupling (vendor)** | Master and slave coupling ports exchange control frames; the standby link activates on failure of the primary |
| **MRP Interconnection** | IEC 62439-2 extension with interconnection manager and clients |
| **ERPS sub-rings** | G.8032 v2 sub-rings attach to a major ring at interconnection nodes |
| **Dual homing** | A ring node attaches to two upstream switches, with one path blocked |
| **Ladder and chain topologies** | Vendor-specific extensions such as Turbo Chain for non-ring layouts |

### Configuration Concepts

Although syntax differs, ring protocol configuration follows a pattern.

| Parameter | Description |
| --- | --- |
| Ring ID / domain | Identifies the ring (and can separate multiple rings on the same switches) |
| Role | Manager or master versus client or transit; some protocols use an RPL owner |
| Ring ports | The two ports that participate in the ring |
| Control VLAN | VLAN used for ring control frames (where the protocol uses one) |
| Health interval / timeout | Timing of check frames and the missed-frame threshold |
| Revertive mode | Whether the ring restores the original state automatically after repair |
| Wait-to-restore / guard timers | Prevent oscillation after a repair |

**Example (generic pseudocode; not a specific vendor's CLI)**

```plaintext
ring domain 1
  role manager
  ring-port 1 ethernet 1/1
  ring-port 2 ethernet 1/2
  control-vlan 100
  health-interval 10ms
  timeout-count 3
  revertive enable
  wait-to-restore 5s
  no shutdown
!
ring domain 1
  role transit
  ring-port 1 ethernet 1/1
  ring-port 2 ethernet 1/2
  control-vlan 100
```

Commission the ring as a line first, or leave one link physically disconnected until the manager is configured, since a closed ring without a blocking manager causes a broadcast storm.

### Design Guidelines

1. **Prefer standard protocols for multi-vendor networks:** use MRP, ERPS, or RSTP where switches from different vendors share a ring. Vendor protocols generally work only among the same vendor's devices.
2. **One manager per ring:** duplicate managers cause unstable blocking, though some protocols provide a backup master election (for example Turbo Ring V2).
3. **Keep ring size within documented limits:** recovery time guarantees hold only up to the stated node count.
4. **Do not run STP or RSTP on ring ports** unless the protocol explicitly supports the combination, since two loop-prevention mechanisms fight over port states.
5. **Ensure fast link-down detection:** use fixed-speed full-duplex links where possible, and avoid features that delay link-state signaling, such as energy-efficient Ethernet [Inference].
6. **Match recovery to the application:** the ring recovery time must be shorter than the application timeout, for example the PROFINET watchdog or the EtherNet/IP connection timeout.

$$t_{recovery} < t_{application\ timeout}$$

7. **Plan multicast behavior:** IGMP snooping tables and multicast forwarding can lag behind unicast after a topology change, so validate multicast recovery separately.
8. **Test failure scenarios:** verify recovery by pulling cables, powering off nodes, and testing at multiple points in the ring, because behavior varies with fault location and traffic load.
9. **Document the protocol and firmware version:** behavior and defaults differ between generations.
10. **Use fiber or shielded cabling and monitor link quality:** flapping links cause repeated reconfigurations.

### Comparison of Ring and Redundancy Approaches

| Feature | Vendor rings | ERPS (G.8032) | MRP | DLR | RSTP | PRP / HSR |
| --- | --- | --- | --- | --- | --- | --- |
| Standardization | Proprietary (EAPS is RFC 3619) | ITU-T | IEC 62439-2 | ODVA | IEEE | IEC 62439-3 |
| Multi-vendor | Generally no | Yes | Yes | Yes (EtherNet/IP devices) | Yes | Yes |
| Topology | Ring, coupled rings | Ring, sub-rings, ladder | Ring, interconnection | Ring | Mesh | Two LANs / ring |
| Typical recovery | Tens to hundreds of ms [Unverified] | Targeted below 50 ms [Unverified] | 10-500 ms profiles | Few ms typical [Unverified] | Hundreds of ms to seconds [Inference] | Zero |
| Bumpless | No | No | No | No | No | Yes |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Broadcast storm when ring closed | No manager, two rings bridged, or a protocol mismatch | Confirm a single manager per ring, and check for unintended cross-connections |
| Ring never closes (blocked port stays open) | Health frames not returning, wrong control VLAN, or a node not forwarding ring frames | Verify domain, control VLAN, and that all nodes run the same protocol |
| Slow recovery | Ring over size limit, polling timeout too long, or slow link-down detection | Reduce nodes, tune timers, use fixed-speed links |
| Repeated topology changes | Marginal cable, connector, or SFP | Inspect the physical layer and interface error counters |
| Multicast traffic lost after failover | IGMP snooping tables not refreshed | Configure a querier, and verify snooping behavior after topology change |
| Mixed-vendor ring not working | Proprietary protocol on non-supporting devices | Switch to a standard protocol such as MRP or ERPS |
| Two rings interfering | Shared control VLAN or overlapping domain IDs | Use unique ring IDs and control VLANs |

**Diagnostic Steps**

1. Read the ring state on the manager (ring closed or open, blocked port, topology change count).
2. Check logs for link-up and link-down events and identify the flapping segment.
3. Capture ring control frames (for example ERPS R-APS on the control VLAN, MRP on EtherType `0x88E3`) to observe health signaling.
4. Compare port error counters on each ring link.

**Example (Wireshark display filters)**

```plaintext
mrp
```

```plaintext
eth.type == 0x88e3
```

Filters for vendor protocols depend on the vendor's frame format, and many are not dissected by default.

### Limitations

- Single-fault tolerance per ring; a second failure can partition the ring.
- Recovery is not bumpless, so in-flight frames can be lost.
- Proprietary protocols create vendor lock-in and complicate migrations.
- Vendor recovery claims are measured under vendor-specific conditions, so they may not apply to a given network.
- Ring topology constrains cabling, and mesh networks need other mechanisms.
- Behavior, defaults, and naming vary by vendor and firmware version.

**Conclusion**

Rapid ring protocols deliver recovery in the millisecond to sub-second range by using a manager that blocks one ring port and reacts to health-frame loss or link-down signaling. The open options are MRP, ERPS, and DLR, while vendor protocols such as HIPER-Ring, Turbo Ring, REP, EAPS, and FRNT offer similar mechanisms with proprietary interoperability. A sound design chooses standard protocols in multi-vendor networks, respects ring size limits, keeps other loop-prevention protocols off ring ports, validates multicast behavior, and confirms through fault-injection testing that recovery time stays below the application's timeout.

**Related Topics**

- Media Redundancy Protocol (MRP) and MRP Interconnection
- Device Level Ring (DLR)
- ITU-T G.8032 ERPS configuration and sub-ring design
- Rapid Spanning Tree Protocol (RSTP) tuning in industrial networks
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Cisco REP and Flex Links
- IGMP snooping and multicast recovery after topology change
- Fault-injection testing and recovery time measurement