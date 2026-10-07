## Device Level Ring


### Overview

**Device Level Ring (DLR)** is a Layer 2 ring redundancy protocol specified by **ODVA** as part of the EtherNet/IP (CIP) specification. It lets end devices with embedded two-port switch technology form a single ring, with no external switches required, and recover from a single cable or node failure. DLR is defined in *The CIP Networks Library, Volume 2: EtherNet/IP Adaptation of CIP*, and its behavior is exposed to applications through the **DLR Object** (CIP Class Code `0x47`).

DLR targets discrete and motion applications, where I/O connections are commonly configured with Requested Packet Intervals (RPI) of a few milliseconds and a network reconfiguration must complete before connection timeouts occur.

**Key Points**

- Standard: ODVA EtherNet/IP specification (not an IEC/IEEE standard); the CIP DLR Object is Class `0x47`.
- Topology: a single ring of devices, each with an embedded two-port switch (linear/daisy-chain wiring closed into a ring).
- Fault tolerance: one failure (link or node) per ring at a time.
- Recovery: commonly cited as under 3 ms for small rings in normal implementations, and the specification-level recovery figures depend on ring size and supervisor configuration [Unverified: vendor test figures vary by implementation].
- Frames: DLR uses its own EtherType, `0x80E1`, with beacon, announce, and other ring-management frames.
- Roles: **Ring Supervisor** (active or backup) and **Ring Nodes**.
- Loop prevention: the active supervisor blocks one of its ring ports for normal traffic while the ring is intact.

### Architecture

DLR turns a physical ring into a logical line during normal operation. The active supervisor blocks one port (for non-DLR traffic), which prevents broadcast loops. When a fault occurs, the supervisor unblocks the port so that traffic can reach every node through the surviving path.

| Role | Description |
| --- | --- |
| **Active Ring Supervisor** | Sends beacon frames, monitors ring integrity, blocks/unblocks a port, and sends announce frames |
| **Backup Ring Supervisor** | Configured supervisor that takes over when the active supervisor fails; the supervisor with the highest precedence value is active |
| **Ring Node (Beacon-based)** | Forwards frames, processes beacons, and detects local link failures |
| **Redundant Gateway** (optional) | Connects a DLR ring to the upper-level network redundantly |

A node requires **two Ethernet ports** with an embedded switch that supports DLR frame handling in hardware or firmware, and features such as IEEE 802.1D-style frame forwarding, a forwarding database, and fast link-status detection.

```mermaid
flowchart LR
    SUP["Active Supervisor<br/>Port 1: FORWARD<br/>Port 2: BLOCKED (non-DLR frames)"] --- N1["Node 1 (drive)"]
    N1 --- N2["Node 2 (I/O block)"]
    N2 --- N3["Node 3 (PLC adapter)"]
    N3 --- N4["Node 4 (HMI)"]
    N4 -. "blocked segment" .- SUP
```

### Ring States

The ring is in one of two states as seen by the supervisor.

| State | Description | Supervisor port behavior |
| --- | --- | --- |
| **RING_NORMAL_STATE** | Beacons sent by the supervisor on each ring port arrive at its other ring port | One port blocks non-DLR traffic; beacons and other DLR frames still pass |
| **RING_FAULT_STATE** | Beacons are missing on one or both ports, or a node has signaled a fault | Both ports forward; the ring operates as a line |

Nodes have their own state model: **IDLE_STATE** (before a supervisor is detected, ports simply forward, acting as a linear network), **FAULT_STATE**, and **NORMAL_STATE**. Nodes enter the fault or normal state based on the beacon information they receive.

### Frame Types

DLR frames are Ethernet frames with EtherType `0x80E1` and a DLR-specific header that carries a frame subtype, source port, and ring-level information. Destination MAC addresses use a reserved multicast range (`01-21-6C-00-00-0x`).

| Frame | Sender | Purpose |
| --- | --- | --- |
| **Beacon** | Active supervisor | Sent on both ring ports at a fixed interval to verify ring integrity; carries ring state, supervisor precedence, and beacon interval/timeout values |
| **Neighbor_Check_Request / Response** | Ring nodes | Exchanged between adjacent nodes to detect faults that do not produce a link loss |
| **Sign_On** | Active supervisor | Collects the list of participating nodes and their MAC/IP addresses, for diagnostics |
| **Link_Status / Neighbor_Status** | Ring nodes | Notifies the supervisor about a detected link fault |
| **Locate_Fault** | Supervisor | Assists fault location by triggering neighbor checks |
| **Announce** | Active supervisor | Tells nodes about the ring state (normal or fault) and triggers forwarding table flush |

The **Announce** frame is significant because MAC tables learned in the previous ring configuration are invalid after a topology change. Nodes flush their forwarding tables upon reconfiguration so that traffic stops going toward a failed segment.

### Operation

#### Normal Operation

1. The supervisor sends **Beacon** frames from both ring ports at the configured **Beacon Interval** (default commonly 400 µs, configurable in microseconds).
2. Each beacon travels around the ring in each direction. Nodes forward beacons and track their arrival.
3. When beacons from one port arrive at the supervisor's opposite port, the ring is confirmed intact and the supervisor keeps one port blocked.
4. The supervisor periodically sends **Announce** frames indicating the normal state, and (if configured) **Sign_On** frames to update the participant table.

#### Fault Detection

Multiple mechanisms detect failures:

1. **Immediate link loss on a node:** a node whose ring port loses link sends a link-status message to the supervisor, and it also sets its own state. This gives the fastest response.
2. **Beacon timeout at the supervisor:** the supervisor has a **Beacon Timeout** value (default commonly 1960 µs, configurable). If beacons stop arriving at a port within that time, the supervisor assumes a fault.
3. **Neighbor checks:** when a node detects beacon loss but the link remains up (for example, a unidirectional failure or a stalled node), neighbor-check frames determine which link is failing.

#### Recovery Sequence

```mermaid
sequenceDiagram
    participant SUP as Active Supervisor
    participant N1 as Node 1
    participant N2 as Node 2
    Note over SUP,N2: RING_NORMAL_STATE, Port 2 blocked
    N1-xN2: Link failure between Node 1 and Node 2
    N1->>SUP: Link_Status (fault detected)
    N2->>SUP: Link_Status (fault detected)
    SUP->>SUP: Unblock port, enter RING_FAULT_STATE
    SUP->>N1: Announce (fault state, flush FDB)
    SUP->>N2: Announce (fault state, flush FDB)
    Note over SUP,N2: Nodes relearn MACs; traffic flows on line topology
```

#### Ring Restoration

When the failed link or node recovers, beacon frames traverse the ring again and the supervisor detects that both ports see beacons. It returns to normal state, **re-blocks** a port, and sends an **Announce** frame that causes nodes to flush their forwarding tables. A short traffic disturbance can occur when the ring re-closes, so restoration should be planned in maintenance windows where practical.

#### Supervisor Election

Multiple devices may be configured as supervisors for resilience. The **supervisor precedence** value (0-255) determines which one becomes active; the highest precedence wins, and ties are resolved by the numerically higher MAC address. A backup supervisor observes beacons from the active supervisor and goes to the active role if those beacons stop.

Only one active supervisor is permitted per ring at a time. A second active supervisor would contend for control of the blocked port and can create unstable behavior, so precedence values must be assigned deliberately.

### DLR Object (Class 0x47)

The DLR Object exposes configuration and status through CIP explicit messaging and is what engineering tools and diagnostic software read.

| Attribute | Name | Description |
| --- | --- | --- |
| 1 | Network Topology | Linear (0) or Ring (1) |
| 2 | Network Status | Normal, ring fault, unexpected loop detected, partial network fault, rapid fault/restore cycle |
| 3 | Ring Supervisor Status | Backup, active, normal (non-supervisor), non-DLR-capable, or similar |
| 4 | Ring Supervisor Config | Supervisor enable, mode, precedence, beacon interval, beacon timeout, VLAN ID |
| 5 | Ring Faults Count | Number of ring faults since power-up |
| 6 | Last Active Node on Port 1 | IP/MAC of last active node |
| 7 | Last Active Node on Port 2 | IP/MAC of last active node |
| 8 | Ring Protocol Participants Count | Number of nodes participating |
| 9 | Ring Protocol Participants List | Addresses of participants |
| 10 | Active Supervisor Address | IP/MAC of active supervisor |
| 11 | Active Supervisor Precedence | Precedence of the active supervisor |
| 12 | Capability Flags | Announce-based or beacon-based node, supervisor capable, redundant gateway capable, flush table frame capable |

[Unverified] Attribute numbering and exact enumerations follow the ODVA specification revision in force; confirm them against the specific device's EDS and the current ODVA volume before implementation.

### Configuration

#### Typical Parameters

| Parameter | Description | Typical default |
| --- | --- | --- |
| Supervisor Enable | Enables the supervisor function | Disabled on most devices |
| Supervisor Precedence | Election priority (0-255) | 0 |
| Beacon Interval | Time between beacons | 400 µs |
| Beacon Timeout | Beacon absence before fault declared | 1960 µs |
| DLR VLAN ID | VLAN used for DLR frames | 0 (untagged) |

The beacon timeout is normally set to several times the beacon interval so that a single delayed beacon does not cause a false fault.

$$t_{timeout} \gtrsim n \times t_{interval}$$

where $n$ is the number of beacon intervals tolerated before a fault is declared.

**Example (Rockwell-style workflow, illustrative)**

```plaintext
1. Wire devices in a ring: Device1.Port2 -> Device2.Port1 -> ... -> DeviceN.Port2 -> Device1.Port1
2. Before closing the ring, connect as a line and assign IP addresses.
3. Enable ring supervisor on one device (set Precedence, Beacon Interval, Beacon Timeout).
4. Optionally enable a second device as backup supervisor with lower precedence.
5. Close the ring by connecting the last cable.
6. Verify Network Status = Normal in the DLR Object.
```

Closing the physical ring before configuring a supervisor can create a loop, since nodes without a supervisor forward all frames on both ports and can cause a broadcast storm. Commission the ring as a line first, or physically leave one link open until the supervisor is active.

**Example (reading the DLR Object with a CIP Get_Attributes_All sketch, pseudocode)**

```plaintext
Service: Get_Attribute_Single (0x0E)
Path:    Class 0x47, Instance 1, Attribute 2   ; Network Status
Response: 0x00 = Normal, 0x01 = Ring Fault, 0x02 = Unexpected Loop Detected
```

This is illustrative; actual enumeration values should be checked against the specification.

### Redundant Gateways

A **Redundant Gateway** connects a DLR ring to another network (for example, the plant backbone) using two or more gateway-capable switches, so that a single gateway failure does not isolate the ring. Gateways exchange status frames and use a precedence-based election to decide which gateway is active. Non-active gateways block the uplink to avoid loops between the ring and the upstream network. The upper network commonly runs RSTP or another redundancy mechanism, and interaction with that protocol should be planned and validated.

```mermaid
flowchart TB
    CORE["Plant backbone (RSTP)"]
    GW1["Redundant Gateway 1 (Active)"]
    GW2["Redundant Gateway 2 (Standby, uplink blocked)"]
    CORE --- GW1
    CORE -. blocked .- GW2
    subgraph DLR["DLR Ring"]
        GW1 --- D1["Node 1"]
        D1 --- D2["Node 2"]
        D2 --- GW2
        GW2 --- SUP["Supervisor"]
        SUP --- GW1
    end
```

### Design Guidelines

1. **One active supervisor:** configure at least one supervisor, and optionally a backup with a lower precedence.
2. **Use DLR-capable devices only inside the ring:** a standard unmanaged switch or a non-DLR device cannot participate, and it can break recovery behavior. Attach such devices through a DLR-capable switch port outside the ring, or through an appropriate ring-attached switch.
3. **Limit ring size:** the specification and vendor guidance state a maximum node count (commonly cited as up to 50 nodes per ring). Recovery time grows with node count [Unverified: exact limits vary by vendor and specification revision].
4. **Avoid connecting the ring to itself:** an unintended connection between ring nodes and another switch creates a loop that DLR does not prevent; the DLR Object's *unexpected loop detected* status exists to flag this case.
5. **Do not run STP on ring ports:** competing loop-prevention protocols can disrupt DLR.
6. **Match I/O timing to recovery:** the recovery time should stay below the shortest connection timeout, calculated from the RPI and the connection timeout multiplier.

$$t_{connection\_timeout} = RPI \times m_{timeout}$$

where $m_{timeout}$ is the timeout multiplier (for example, 4, 8, 16, and so on). The DLR recovery time must be less than $t_{connection\_timeout}$ for I/O connections to survive a fault.

7. **Plan multicast and IGMP behavior:** EtherNet/IP I/O uses multicast for produced data, so IGMP snooping and querier configuration affect how well traffic recovers after a topology change. Behavior may vary by switch vendor.
8. **Keep firmware consistent:** mixed firmware revisions in the ring can behave differently in beacon and neighbor-check handling.

### Comparison with Other Redundancy Protocols

| Feature | DLR (ODVA) | MRP (IEC 62439-2) | RSTP (IEEE 802.1w) | PRP / HSR (IEC 62439-3) |
| --- | --- | --- | --- | --- |
| Ecosystem | EtherNet/IP | PROFINET | General | Power utility, others |
| Topology | Ring of end devices | Ring | Any mesh | Dual LANs / ring |
| Loop prevention | Supervisor blocks port | Manager blocks port | Root election, port roles | Duplicate frames |
| Recovery | Typically few ms for small rings [Unverified] | 10-500 ms profiles | Typically hundreds of ms to seconds [Inference] | Zero |
| Standardization | ODVA specification | IEC | IEEE | IEC |
| Special hardware | Two-port embedded switch | Two-port embedded switch | Standard managed switch | Special interfaces for PRP/HSR |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Broadcast storm when ring closed | No active supervisor; two rings joined by a non-DLR path | Enable supervisor before closing the ring; look for unintended cross-connections |
| Network Status shows "Unexpected Loop Detected" | Ring nodes bridged to another path | Trace cabling; remove the extra link |
| Slow or inconsistent recovery | Too many nodes; beacon timeout too long; non-DLR device in path | Reduce node count, tune beacon values, replace non-DLR devices |
| Rapid fault/restore cycling | Marginal cable, connector, or SFP | Inspect the physical layer and per-port error counters |
| Repeated I/O connection timeouts at failure | RPI/timeout multiplier shorter than recovery time | Increase the multiplier, or lengthen the RPI |
| Two devices claim to be active supervisor | Equal precedence, or supervisor election issue | Assign unique precedence values |
| No supervisor detected | Supervisor disabled, or incompatible beacon settings | Verify DLR Object attribute 3/4 on the supervisor |

**Diagnostic Steps**

1. Read the DLR Object (Class `0x47`) attributes: Network Topology, Network Status, Active Supervisor Address, and Participants List.
2. Inspect device web pages or engineering tools (for example, Studio 5000 module properties, vendor DLR diagnostics tools).
3. Capture traffic with Wireshark filtered on the DLR EtherType.

**Example (Wireshark display filters)**

```plaintext
dlr
```

or by EtherType:

```plaintext
eth.type == 0x80e1
```

4. Review port statistics (CRC errors, link flaps) on each node.

### Limitations

- Single-fault tolerance per ring; a second concurrent failure can partition the ring into segments.
- Not bumpless: frames in flight during reconfiguration may be lost, and applications rely on connection timeouts being longer than the recovery time.
- Requires DLR-capable devices with embedded switch technology; standard end devices need a DLR-capable switch to connect.
- Ring topology only; it does not support mesh layouts.
- Recovery time depends on ring size, beacon timing, and device implementation, and behavior may vary by vendor and firmware version.
- The protocol is specific to the EtherNet/IP ecosystem, so it is not interoperable with MRP or PRP/HSR rings.

**Conclusion**

Device Level Ring gives EtherNet/IP networks a simple, low-cost ring redundancy method that uses the two-port embedded switches of the end devices themselves. A supervisor sends beacons in both directions around the ring and blocks one port during normal operation, and it unblocks the port when beacons or link-status messages indicate a fault, so that connections can survive a single failure. Reliable deployment depends on assigning supervisor precedence deliberately, commissioning the ring as a line before closing it, limiting ring size, avoiding non-DLR devices in the ring, and verifying that the recovery time stays below the I/O connection timeout.

**Related Topics**

- CIP DLR Object attributes and services (Class `0x47`)
- Redundant gateway configuration for DLR
- EtherNet/IP I/O connections, RPI, and timeout multipliers
- IGMP snooping and multicast behavior in EtherNet/IP networks
- Media Redundancy Protocol (MRP) and PROFINET rings
- Rapid Spanning Tree Protocol (RSTP) in industrial networks
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Network diagnostics with Wireshark and CIP tools