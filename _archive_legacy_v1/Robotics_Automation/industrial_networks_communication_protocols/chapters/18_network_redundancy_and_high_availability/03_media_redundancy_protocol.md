## Media Redundancy Protocol


### Overview

**Media Redundancy Protocol (MRP)** is a ring-based Layer 2 network redundancy protocol standardized as **IEC 62439-2**. It provides deterministic recovery from a single link or switch failure in Industrial Ethernet ring topologies. It is widely used with PROFINET, and it is also supported by other Ethernet-based industrial protocols and vendor devices.

MRP is designed for automation networks where recovery time must be short and predictable. Standard spanning tree variants recover more slowly and less predictably, which can exceed the watchdog and update-time tolerances of controlled processes.

**Key Points**

- Standard: IEC 62439-2 (MRP); PROFINET redundancy classes reference MRP for media redundancy.
- Topology: a single ring of switches (or devices with integrated switch ports).
- Tolerates: one failure (link or node) in the ring at a time.
- Recovery time: configurable profile, with typical maximum recovery times of 500 ms, 200 ms, 30 ms, or 10 ms (profile support depends on the device and its hardware).
- Operates at Layer 2 with dedicated multicast MAC addresses and EtherType `0x88E3`.
- Bumpless recovery is not provided; MRP causes a short interruption during reconfiguration. Applications requiring zero recovery time use PRP/HSR instead.

### Design Principle

MRP logically breaks a physical ring into a **line topology** during normal operation, preventing loops. When a failure occurs, the logical break is closed to restore connectivity.

Two roles exist in an MRP ring:

| Role | Abbreviation | Function |
| --- | --- | --- |
| Media Redundancy Manager | MRM | Monitors ring health, blocks one ring port in normal operation, unblocks on failure |
| Media Redundancy Client | MRC | Passive participant that forwards frames and reports link changes |

**Additional role (optional):** Media Redundancy Automanager (MRA) allows several devices to negotiate which becomes the manager, with a priority-based election. The MRA is defined in the standard's extended features and is not supported by every device.

### Ring Roles and Port States

The MRM has two ring ports, **Primary (P)** and **Secondary (S)**.

- **Normal state (ring closed):** the MRM forwards traffic on the primary port and **blocks** the secondary port for normal data frames (MRP test frames still pass). The ring behaves as a line.
- **Failure state (ring open):** the MRM sets the secondary port to forwarding, restoring a complete path.

MRC ring ports are always forwarding, and each MRC ring port is designated as ring port 1 or ring port 2 in configuration.

```mermaid
flowchart LR
    MRM["MRM<br/>Primary: FORWARD<br/>Secondary: BLOCKED"] --- MRC1["MRC 1"]
    MRC1 --- MRC2["MRC 2"]
    MRC2 --- MRC3["MRC 3"]
    MRC3 --- MRC4["MRC 4"]
    MRC4 -. "blocked path (secondary)" .- MRM
```

### Frame Types

MRP uses dedicated frames carried directly over Ethernet (EtherType `0x88E3`), with reserved multicast destination addresses in the `01-15-4E-00-00-xx` range.

| Frame | Sender | Purpose |
| --- | --- | --- |
| **MRP_Test** | MRM | Sent periodically on both ring ports to verify ring continuity |
| **MRP_TopologyChange** | MRM | Instructs MRCs to flush their forwarding databases (FDB) after a topology change |
| **MRP_LinkDown** | MRC | Signals a detected link loss to the MRM for faster detection |
| **MRP_LinkUp** | MRC | Signals link restoration to the MRM |
| **MRP_InTest / InTopologyChange / InLinkDown / InLinkUp** | Interconnection roles | Used for MRP interconnection topologies |

### Operation

#### Ring Monitoring

The MRM sends **MRP_Test** frames out both ring ports at a configured interval. In a healthy ring, each test frame traverses the ring and arrives on the opposite port. If the MRM does not receive its own test frames within a configured number of intervals, it declares the ring open.

#### Failure Detection

Two mechanisms exist:

1. **Test-frame timeout (MRM polling):** detection time is governed by the test interval and the allowed number of missed frames.
2. **Link-change notification (MRC signaling):** an MRC detecting a local link loss sends **MRP_LinkDown** immediately, allowing the MRM to react without waiting for test-frame timeouts. This is the primary mechanism enabling the fastest recovery profiles.

#### Recovery Sequence

```mermaid
sequenceDiagram
    participant MRM
    participant MRC1
    participant MRC2
    Note over MRM,MRC2: Ring closed, secondary port blocked
    MRC1->>MRM: MRP_LinkDown (link to MRC2 lost)
    MRM->>MRM: Set secondary port to FORWARD (ring open state)
    MRM->>MRC1: MRP_TopologyChange
    MRM->>MRC2: MRP_TopologyChange
    Note over MRC1,MRC2: Flush FDB, relearn MAC addresses
    Note over MRM,MRC2: Traffic flows over the line topology
```

The **MRP_TopologyChange** frame is essential because MAC address tables learned in the old topology point to the wrong ports. Flushing the forwarding database forces relearning; otherwise frames would be sent toward the failed segment until the entries age out.

#### Ring Repair

When the failed link recovers, the MRM detects the restored path via test frames or MRP_LinkUp frames. It then re-blocks the secondary port and sends another MRP_TopologyChange. Because this transition can briefly disturb traffic, the standard specifies a configurable interval before reblocking in some implementations. Exact behavior may vary by vendor.

### Recovery Time Profiles

| Profile | Max recovery time | Typical use |
| --- | --- | --- |
| 500 ms | 500 ms | Non-critical process data, slow cycle times |
| 200 ms | 200 ms | General automation |
| 30 ms | 30 ms | Fast motion or discrete manufacturing (requires supporting hardware) |
| 10 ms | 10 ms | Highest-performance PROFINET IRT-type applications (requires supporting hardware) |

Configured test intervals and counts are tied to the selected profile. Typical timing parameters, as commonly presented in device documentation, are approximately:

| Parameter | 500 ms | 200 ms | 30 ms | 10 ms |
| --- | --- | --- | --- | --- |
| Test interval (default) | 20 ms | 10 ms | 3.5 ms | 1 ms |
| Test monitoring count | 3 | 3 | 3 | 3 |
| Topology change interval | 20 ms | 10 ms | 0.5 ms | 0.5 ms |

[Unverified] Exact default values differ by vendor and device firmware; consult the specific device manual before relying on these figures.

**Important:** The maximum recovery time applies to the ring as a whole, and it depends on the maximum ring size and per-node delay. The standard bounds the number of nodes for each profile (for example, up to 50 devices for the 500 ms profile is commonly cited; smaller limits for tighter profiles). Verify limits against the standard and vendor documentation.

### Configuration

#### Parameters Common to MRM Setup

| Parameter | Description |
| --- | --- |
| Domain name / UUID | Identifies the MRP domain (default domain UUID is all `FF`) |
| Role | Manager, Client, or Automanager |
| Ring port 1 / Ring port 2 | The two physical ports participating in the ring |
| Recovery profile | 500/200/30/10 ms |
| Manager priority | Used by MRA election |
| Test interval / count | Timing of test frames |

**Example (generic managed-switch CLI pseudocode)**

```plaintext
mrp domain 1
  role manager
  ring-port 1 gigabitethernet 1/1
  ring-port 2 gigabitethernet 1/2
  recovery-time 200ms
  no shutdown
!
mrp domain 1
  role client
  ring-port 1 gigabitethernet 1/1
  ring-port 2 gigabitethernet 1/2
```

This syntax is illustrative and not a specific vendor's command set; real devices use vendor-specific configuration models or engineering tools.

#### PROFINET Integration

In PROFINET, MRP parameters can be assigned through GSD (GSDML) descriptions and engineering tools (for example, TIA Portal for Siemens systems). The IO controller or configured MRM devices are typically commissioned with:

- MRP domain name
- Role (manager/client) per device
- Ring port assignment
- Recovery profile

In PROFINET networks, MRP is commonly used with **Conformance Class B** and above devices. Neighbor detection via LLDP supports topology validation.

### Design Guidelines

1. **One manager per ring:** exactly one MRM per domain unless using automanager with proper election.
2. **Use dedicated ring ports:** avoid mixing ring ports with uplinks or edge ports that also participate in other redundancy mechanisms.
3. **Disable conflicting protocols on ring ports:** STP/RSTP must not run on MRP ring ports, since competing loop-prevention mechanisms cause instability.
4. **Match profiles across devices:** all nodes should agree on the recovery profile and domain.
5. **Respect maximum ring size:** exceeding the node limit invalidates the guaranteed recovery time.
6. **Ensure fast link failure detection:** use full-duplex, fixed-speed or reliably auto-negotiated links; disable features such as energy-efficient Ethernet that can delay link status changes [Inference].
7. **Consider PROFINET update times:** the recovery time must be shorter than the application watchdog (for example, watchdog factor multiplied by the send clock/update time) to avoid device timeouts.

$$t_{watchdog} = n_{factor} \times t_{update}$$

The selected MRP profile's maximum recovery time should satisfy $t_{recovery} < t_{watchdog}$ for connection survival.

### MRP Interconnection

**MRP Interconnection** (defined as an extension in IEC 62439-2) links two independent MRP rings, or an MRP ring with another network, through redundant interconnection points, without introducing loops.

| Role | Function |
| --- | --- |
| **Media Redundancy Interconnection Manager (MIM)** | Controls the blocking state of the interconnection port |
| **Media Redundancy Interconnection Client (MIC)** | Participates in interconnection without controlling it |

Interconnection ports use dedicated **MRP_InTest** frames to monitor the coupling path. Two topologies exist:

- **Link check mode:** monitoring the physical link between interconnection nodes.
- **Ring check mode:** monitoring the path through the other ring via test frames.

```mermaid
flowchart TB
    subgraph RingA["MRP Ring A"]
        A1["MRM A"] --- A2["MRC A2 (MIM)"]
        A2 --- A3["MRC A3 (MIC)"]
        A3 --- A1
    end
    subgraph RingB["MRP Ring B"]
        B1["MRM B"] --- B2["MRC B2 (MIC)"]
        B2 --- B3["MRC B3"]
        B3 --- B1
    end
    A2 == "interconnection link" === B2
    A3 -. "blocked/standby interconnection" .- B3
```

### Comparison with Other Redundancy Protocols

| Feature | MRP (IEC 62439-2) | RSTP (IEEE 802.1w) | PRP / HSR (IEC 62439-3) | DLR (ODVA) |
| --- | --- | --- | --- | --- |
| Topology | Ring | Any mesh | Dual networks / ring | Ring |
| Recovery | 10-500 ms profile | Typically hundreds of ms to seconds [Inference] | Zero | Typically under tens of ms [Unverified] |
| Loop prevention | Manager blocks a port | Root election/port roles | Duplicate frames, no blocking | Supervisor blocks a port |
| Ecosystem | PROFINET | General IT/OT | Substation automation, others | EtherNet/IP |
| Complexity | Low | Medium | Higher (hardware) | Low |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Ring never closes (secondary always forwarding) | Test frames not returning; a device not forwarding MRP frames; mismatched domain | Verify domain UUID, profile, and that all nodes forward `0x88E3` |
| Broadcast storm | Two managers, or ring closed without blocking | Ensure a single MRM; check for STP misconfiguration |
| Long recovery on failure | Profile mismatch; link loss not detected quickly; too many nodes | Verify profile, check port speed/duplex, count nodes |
| Devices lose PROFINET connection at failure | Watchdog shorter than recovery time | Increase watchdog factor or use faster profile |
| Frequent topology changes | Unstable cable/SFP | Inspect physical layer and error counters |

**Diagnostic Steps**

1. Read the MRM state (ring closed / ring open) via SNMP, web interface, or engineering tool.
2. Check the MRP MIB (where supported) for topology change counters.
3. Capture traffic filtered on `ether proto 0x88e3` to observe test frames.

**Example (Wireshark display filter)**

```plaintext
mrp
```

or, by EtherType:

```plaintext
eth.type == 0x88e3
```

### Limitations

- Single-fault tolerance per ring; a second failure may partition the network.
- Not bumpless; frames in transit during recovery may be lost.
- Ring topology only; meshed networks require other mechanisms.
- Guaranteed recovery depends on ring size and hardware support; the faster profiles may require dedicated hardware.
- Behavior may vary across vendors, firmware versions, and options such as automanager.

**Conclusion**

MRP provides a simple, deterministic, and standardized ring redundancy method for industrial Ethernet, particularly PROFINET. By having a single manager block one ring port and using test and link-change frames to detect faults, it achieves recovery times ranging from 500 ms down to 10 ms depending on profile and hardware. Correct design requires respecting ring size limits, ensuring profile consistency, keeping other loop-prevention protocols off ring ports, and validating that recovery time is shorter than application watchdog times.

**Related Topics**

- IEC 62439 series overview (parts 1 to 7)
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Device Level Ring (DLR) for EtherNet/IP
- Rapid Spanning Tree Protocol (RSTP) in industrial networks
- PROFINET system redundancy (S2, R1, R2) and conformance classes
- MRP Interconnection and Automanager configuration
- LLDP and topology discovery in PROFINET
- Network diagnostics with SNMP and Wireshark