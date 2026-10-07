## Network Topologies: Star, Ring, and Daisy Chain


### Overview

A **network topology** describes how devices, switches, and cables in a network are physically arranged (physical topology) and how data logically flows between them (logical topology). In PLC-based industrial automation, topology drives cabling cost, fault isolation, availability, determinism, diagnostic capability, and scalability.

The three topologies most often used with Industrial Ethernet and fieldbus-derived networks are:

| Topology | Basic Idea | Typical Use |
| --- | --- | --- |
| **Star** | Every device connects to a central switch | Control cabinets, cell networks, plant distribution |
| **Ring** | Devices/switches form a closed loop with a redundancy mechanism | Availability-critical lines, plant backbones, machine networks |
| **Daisy chain (line)** | Devices connect in series, each passing traffic to the next | Compact machines, conveyors, remote I/O strings |

**Key Points**

- Topology is chosen from availability requirements, cabling length, device capabilities (integrated 2-port switch or not), and timing needs.
- Star isolates faults best but depends on the central switch; daisy chain minimizes cable but accumulates latency and creates dependency on upstream devices; ring adds single-fault tolerance to a line at modest cost.
- Rings require a **redundancy protocol** (MRP, DLR, RSTP, HSR, PRP-related schemes). A physical loop without one produces a broadcast storm.
- Real installations combine topologies (for example, a ring of switches, each feeding a star or line of devices).

### Foundations

#### Switch-Based vs. Embedded-Switch Devices

Many industrial Ethernet field devices (PROFINET, EtherNet/IP, EtherCAT devices) contain a **2-port (or multi-port) embedded switch**, which enables line and ring topologies without external switches. Devices with a single port require a star connection to an external switch.

| Device Type | Ports | Supported Topologies |
| --- | --- | --- |
| Single-port device | 1 | Star only |
| Embedded 2-port switch | 2 | Star, line, ring (if the redundancy protocol is supported) |
| Managed industrial switch | 4 to 24+ | All topologies, plus redundancy features |

#### Link Metrics Used to Compare Topologies

Cable count for $N$ end devices:

- Star: $N$ links (device-to-switch), plus switch uplinks.
- Line: $N$ links (each device to the previous one, or to the controller for the first).
- Ring: $N + 1$ links (the line plus the closing link).

Approximate end-to-end latency across $h$ switching elements using store-and-forward:

$$T_{latency} \approx \sum_{k=1}^{h} \left( T_{frame} + T_{proc,k} + T_{queue,k} \right) + T_{prop}$$

where $T_{frame} = \dfrac{N_{bytes} \times 8}{R_{link}}$, $T_{proc,k}$ is per-hop processing, $T_{queue,k}$ is queuing delay, and $T_{prop}$ is cable propagation delay (about 5 ns per meter in copper). Hop count is therefore the main topology-dependent factor in latency.

### Star Topology

#### Description

In a **star topology**, each end device connects by a dedicated link to a central **switch** (or a hierarchy of switches). All traffic between devices passes through the switch.

```mermaid
flowchart TD
    SW[Managed Switch]
    PLC[PLC] --- SW
    IO1[Remote I/O 1] --- SW
    IO2[Remote I/O 2] --- SW
    DRV[Drive] --- SW
    HMI[HMI] --- SW
    CAM[Vision Camera] --- SW
```

#### Characteristics

| Aspect | Star Topology |
| --- | --- |
| Hop count between any two devices on one switch | 1 (through the switch) |
| Fault isolation | Excellent: a cable or device failure affects only that port |
| Single point of failure | The central switch (and its power supply) |
| Cabling | More cable than a line; each device needs its own home run |
| Scalability | Easy: add ports, or cascade switches |
| Diagnostics | Per-port statistics, link status, and mirroring simplify troubleshooting |
| Determinism | Good: predictable, uniform hop count; dedicated bandwidth per port |
| Device requirement | Any Ethernet device (no embedded switch needed) |

#### Advantages

- Simple to understand, document, and troubleshoot.
- Adding or removing a device does not interrupt others.
- Dedicated full-duplex bandwidth per device with no shared medium.
- Central place for monitoring, port security, VLANs, and QoS.

#### Disadvantages

- The central switch is a single point of failure unless duplicated or connected redundantly.
- Higher cabling and cabinet space cost than a line.
- Long home runs may need fiber or intermediate switches when exceeding 100 m of copper.

#### Extended Star (Tree)

Larger systems cascade stars into a **tree**: access switches feed distribution switches, which feed a core.

```mermaid
flowchart TD
    CORE[Core Switch]
    CORE --- D1[Distribution Switch A]
    CORE --- D2[Distribution Switch B]
    D1 --- A1[Access Switch Cell 1]
    D1 --- A2[Access Switch Cell 2]
    D2 --- A3[Access Switch Cell 3]
    A1 --- P1[PLC 1]
    A1 --- I1[I/O]
    A2 --- P2[PLC 2]
    A3 --- P3[PLC 3]
```

Uplinks aggregate traffic from many devices, so calculate oversubscription. For an access switch with $n$ device ports each carrying average load $B_{dev}$, the required uplink bandwidth is roughly:

$$B_{uplink} \geq \sum_{i=1}^{n} B_{dev,i} \times (1 + M)$$

where $M$ is a safety margin (for example, 0.5 for 50 percent headroom). This is a sizing guideline, not a protocol requirement.

#### Redundant Star Options

- **Dual uplinks** with RSTP or link aggregation (IEEE 802.1AX) to two distribution switches.
- **Dual-homed devices** where the device supports two network interfaces (for example, PRP-attached devices connect to two independent stars).
- **Redundant power supplies** in switches (dual 24 V DC inputs).

#### Typical Applications

- Control cabinets with a PLC and single-port I/O.
- Cell/area networks with cameras, HMIs, and engineering access.
- Plant distribution networks.

### Daisy Chain (Line) Topology

#### Description

In a **daisy chain**, also called a **line topology** or **linear bus** in Ethernet contexts, devices are connected in series. Each device with an embedded switch forwards frames not addressed to it to the next device. The chain starts at a controller or switch port and ends at the last device, which has an unused port.

```mermaid
flowchart LR
    PLC[PLC] --- D1[Device 1] --- D2[Device 2] --- D3[Device 3] --- D4[Device 4]
```

#### Characteristics

| Aspect | Daisy Chain |
| --- | --- |
| Cabling | Minimum: only short links between neighbors |
| Hop count | Grows with position: device $k$ is $k$ hops from the controller |
| Fault isolation | Poor: a broken link or powered-off device isolates all devices downstream |
| Latency and jitter | Accumulate with each device; the last device sees the largest delay |
| Bandwidth | The first link carries aggregate traffic of the entire chain |
| Device requirement | Every device (except the last) needs an embedded 2-port switch |
| Hot swap | Replacing or removing a mid-chain device interrupts everything beyond it |

#### Accumulated Delay

For a chain with $N$ devices, each adding a forwarding delay $T_{sw}$:

$$T_{line,N} \approx N \times T_{sw} + T_{prop}$$

Typical embedded-switch delay is a few microseconds for store-and-forward at 100 Mbit/s (frame-length dependent); cut-through or on-the-fly processing reduces this. EtherCAT is a notable exception, in which a single frame passes through all devices with a per-device delay of the order of hundreds of nanoseconds.

**Example:** 20 devices with a 5 µs forwarding delay each

$$T_{line,20} \approx 20 \times 5\ \mu s = 100\ \mu s$$

This is acceptable for a 1 ms cycle but significant for a 125 µs cycle. Jitter also increases with chain length if forwarding delays vary with traffic.

#### Bandwidth Concentration

The link between the controller and the first device carries all downstream cyclic traffic. For a chain of $N$ devices each producing $B$ bit/s:

$$B_{first\ link} \approx N \times B$$

**Example:** 30 devices each exchanging 100 kbit/s in each direction load the first link in each direction with about $3\ \text{Mbit/s}$, a small fraction of 100 Mbit/s, so bandwidth rarely limits; latency and availability are the usual concerns.

#### Advantages

- Lowest cable and switch cost.
- Natural fit for linear machines (conveyors, packaging lines, modular machines).
- Compact wiring in drag chains and along machine frames.

#### Disadvantages

- Single-fault sensitivity: any interruption cuts off all downstream devices.
- Power loss in one device disrupts the rest of the chain if its embedded switch is not powered.
- Long chains degrade timing, and vendors specify a maximum recommended line depth (for PROFINET, guidance commonly considers dozens of devices with RT and fewer with IRT, depending on update time) [Inference: the exact limit is vendor and configuration dependent].
- Diagnostics can be more complex to isolate faults than in a star.

#### Best Practices

- Limit chain depth; split long chains into multiple branches from a switch.
- Power devices from a reliable supply, and consider devices whose embedded switch stays active when the application is unpowered (behavior varies by product).
- Place critical devices closer to the controller.
- Convert to a ring by closing the chain to a redundancy manager when availability requires it.

#### Fieldbus Note: Daisy Chain in Serial Buses

In serial fieldbuses such as RS-485 (PROFIBUS DP, Modbus RTU), the "daisy chain" is a true **multidrop bus** with shared medium: devices are connected in parallel with short or no stubs and terminated at both ends, which differs from Ethernet daisy chaining, where each link is a separate point-to-point connection with active forwarding.

### Ring Topology

#### Description

In a **ring topology**, devices or switches are connected in a closed loop. A ring provides two paths between any two nodes, so a single cable or node failure does not disconnect the remaining nodes, provided a redundancy protocol manages the loop.

```mermaid
flowchart LR
    M[Ring Manager / Switch] --- D1[Device 1]
    D1 --- D2[Device 2]
    D2 --- D3[Device 3]
    D3 --- D4[Device 4]
    D4 --- M
```

A physical loop in standard Ethernet causes frames to circulate endlessly (a **broadcast storm**), so a ring requires a mechanism that logically blocks one path during normal operation or duplicates frames.

#### Operating Principle (Blocking-Port Rings)

1. A **ring manager** (for example, the MRP Media Redundancy Manager or the DLR ring supervisor) designates one of its ring ports as **blocked** for normal data while still sending test/beacon frames around the ring.
2. In normal operation the ring behaves logically as a line, with data traffic flowing over the unblocked paths.
3. When a link or node fails, the test frames no longer arrive; the manager **unblocks** the port and notifies the other nodes so they flush their address tables.
4. Traffic is then restored over the alternate path, and the ring becomes a line again (now with a single fault).
5. When the fault is repaired, the manager re-blocks a port and the ring returns to normal.

```mermaid
sequenceDiagram
    participant RM as Ring Manager
    participant N1 as Node 1
    participant N2 as Node 2
    participant N3 as Node 3
    RM->>N1: Test frame (port A)
    N1->>N2: Forward
    N2->>N3: Forward
    N3->>RM: Test frame returns (port B) - ring intact
    Note over N2,N3: Link N2-N3 fails
    RM--xRM: Test frame not received
    RM->>RM: Unblock port, send topology change
    RM->>N1: Topology change (flush MAC table)
    Note over RM,N3: Traffic flows via both ends of the line
```

#### Ring Redundancy Protocols

| Protocol | Standard | Typical Recovery | Ecosystem / Notes |
| --- | --- | --- | --- |
| **STP / RSTP** | IEEE 802.1D / 802.1w | Seconds (STP), sub-second to seconds (RSTP), size and configuration dependent | Generic; works on arbitrary meshes; slower than industrial rings |
| **MRP** | IEC 62439-2 | About 200 ms (standard profile); faster variants exist | PROFINET ecosystem; one Media Redundancy Manager (MRM), others are Media Redundancy Clients (MRC) |
| **DLR** | ODVA (EtherNet/IP) | Low milliseconds for small rings | Requires DLR-capable devices; beacon-based ring supervisor |
| **HSR** | IEC 62439-3 | Zero recovery time | Frames sent in both directions around the ring; duplicates eliminated by receivers |
| **Proprietary ring protocols** | Vendor specific | Vendor specific | Some switch vendors offer fast rings; verify interoperability |
| **EtherCAT cable redundancy** | ETG | Bumpless (master uses two ports) | The master sends frames out of both ports, so a break still lets all devices be reached |

Recovery times are typical figures and depend on ring size, hardware, and configuration.

#### Recovery Time and Application Tolerance

The controller-to-device connection must survive the reconfiguration period, otherwise devices will time out and go to a safe state. The design rule is:

$$T_{watchdog} > T_{recovery} + T_{margin}$$

with the connection watchdog given by $T_{watchdog} = T_{update} \times WDF$, where $T_{update}$ is the update interval and $WDF$ is the watchdog (data-hold) factor.

**Example:** MRP with 200 ms recovery and $T_{update} = 8\ \text{ms}$:

$$WDF > \frac{200\ \text{ms} + T_{margin}}{8\ \text{ms}} \approx 25 + \text{margin}$$

A design with a small watchdog factor (for example, 3) would drop connections, whereas a slower update time or a seamless method (HSR, PRP, EtherCAT redundancy) avoids the problem. Some vendors provide **MRP with faster profiles** or dedicated fast-ring options [Inference: availability and timing depend on the product].

#### Ring Node Requirements

- Every ring member must support the chosen redundancy protocol (or be a passive/edge device connected through a ring-aware switch).
- Only one ring manager (or supervisor) should be active per ring, except for protocols that support backup managers (DLR supports backup supervisors, and MRP supports Media Redundancy Automanager in some implementations).
- All devices in the ring should have compatible port speed and duplex (auto-negotiation typically applies).

#### Ring Coupling and Multiple Rings

Larger networks link several rings.

| Method | Description |
| --- | --- |
| **Ring coupling (dual-homed connection)** | Two switches in ring A connect to two switches in ring B through redundant links, and the coupling protocol controls which links forward |
| **Ring-in-ring** | A small ring (for example, machine ring) attaches to a plant ring at two points |
| **Ring plus star** | Devices hang off ring switches as stars or lines |

Only use documented coupling mechanisms from the switch vendor; improvised interconnects can create loops.

#### Advantages

- Single-fault tolerance with about the same cabling as a line plus one link.
- Cost-effective redundancy for machine and plant networks.
- Fault and recovery events are visible in diagnostics (ring manager reports open/closed state).

#### Disadvantages

- Requires compatible devices and correct configuration; a misconfigured ring can cause broadcast storms.
- Recovery is not instantaneous with MRP, DLR, and RSTP.
- A second fault before repair can partition the network.
- Traffic patterns and path lengths change after a failure (longer paths, higher latency).
- Diagnostics must detect the first fault; an unnoticed open ring is a line with no redundancy left.

### Comparison Summary

| Criterion | Star | Daisy Chain (Line) | Ring |
| --- | --- | --- | --- |
| Cabling amount | High | Lowest | Low (line plus one link) |
| Hardware needs | Central managed switch(es) | Devices with embedded switches | Ring-capable switches/devices |
| Fault tolerance | Per-device isolation; central switch is a single point of failure | None: a break isolates downstream devices | Single fault tolerated |
| Latency uniformity | Uniform | Increases with position | Varies with position and fault state |
| Determinism | High | Reduced in long chains | Depends on protocol and recovery time |
| Scalability | Very good | Limited by chain depth | Limited by ring size and recovery time |
| Diagnostics | Excellent (port-level) | Moderate | Good, with ring status reporting |
| Configuration complexity | Low | Low | Medium (redundancy protocol setup) |
| Typical recovery from failure | Not applicable per device; replace/reconnect | Manual repair | Automatic (ms to seconds; or zero with HSR/PRP) |
| Best fit | Cabinet, cell, and plant networks | Compact linear machines | Availability-critical machines and backbones |

### Hybrid Topologies

Real plants combine the basic patterns.

```mermaid
flowchart TD
    CORE[Core Switch] --- S1[Ring Switch 1]
    S1 --- S2[Ring Switch 2]
    S2 --- S3[Ring Switch 3]
    S3 --- CORE
    S1 --- P1[PLC - star port]
    S2 --- IOA[I/O 1] --- IOB[I/O 2] --- IOC[I/O 3]
    S3 --- HMI[HMI - star port]
```

In this example, a ring of switches provides backbone redundancy, PLC and HMI attach as stars, and a short daisy chain of I/O devices hangs from one ring switch (and remains vulnerable to a break inside that chain). Design rules for hybrid networks:

- Keep the most critical devices on star or ring segments.
- Limit line lengths hanging off ring nodes.
- Use dual-attachment (two ring switches) for critical remote segments.
- Confirm that redundancy protocols on different segments do not conflict (for example, RSTP on the backbone and MRP inside machines must be coupled properly).

### Topology Selection Guidance

```mermaid
flowchart TD
    A[Start: Define availability and cabling needs] --> B{Need tolerance of a single cable or node fault?}
    B -- No --> C{Devices have embedded 2-port switches and are physically in a row?}
    C -- Yes --> D[Daisy chain / line with limited depth]
    C -- No --> E[Star with central switch]
    B -- Yes --> F{Zero recovery time required?}
    F -- Yes --> G[HSR / PRP / EtherCAT cable redundancy]
    F -- No --> H{Devices support ring protocol MRP / DLR?}
    H -- Yes --> I[Ring with MRP or DLR]
    H -- No --> J[Redundant star with RSTP or dual uplinks]
```

**Factors to weigh:**

1. **Availability target:** Downtime cost per hour, whether the process tolerates a controlled stop, and repair-time expectations.
2. **Timing:** Update time, jitter tolerance, and whether the connection watchdog exceeds the recovery time.
3. **Device capabilities:** Embedded switch, supported redundancy protocol, and line depth limits.
4. **Physical layout:** Machine geometry, cable run lengths, and cabinet locations.
5. **Cost:** Cable, switches, installation, and engineering.
6. **Diagnostics and maintenance:** Ease of locating and replacing faulty parts, and whether topology detection (LLDP) is used.
7. **Safety and regulatory needs:** Safety communication (PROFIsafe, CIP Safety, FSoE) inherits the topology and must meet response-time requirements even during reconfiguration.

### Worked Examples

#### Example 1: Packaging Line With Line Topology and a Closing Ring

**Situation:** A PLC and 15 remote I/O blocks with embedded switches distributed along a 40 m conveyor; PROFINET RT with 4 ms update time.

**Design:** Connect the devices in a line from the PLC's two ports, closing the ring at the last device with the PLC's second port configured as the MRP manager port pair. Plan the watchdog time from the MRP recovery time.

**Timing check:**

$$T_{watchdog} = T_{update} \times WDF = 4\ \text{ms} \times 3 = 12\ \text{ms}$$

With an MRP recovery time of about 200 ms, this watchdog is far too short. Options are to set a watchdog factor high enough (for example, $4\ \text{ms} \times 64 = 256\ \text{ms}$, provided the process can tolerate such a long fail-silent period) or to use a redundancy scheme with shorter recovery. The application's safe-state behavior determines whether a 256 ms data-hold is acceptable.

#### Example 2: Cabinet With Star Topology

**Situation:** A control cabinet with one PLC, 8 single-port I/O modules, a drive, and an HMI on a 10-port managed switch.

**Design:** Star topology, one VLAN for control, port security on unused ports, and dual 24 V DC inputs on the switch.

**Result:** Each device is isolated from the others' faults, and bandwidth per device is dedicated. The single switch remains a single point of failure, so the design accepts that risk or adds a second switch with a redundant PLC connection.

#### Example 3: Plant Backbone Ring With Star Cells

**Situation:** Four production cells each with a cell switch, plus a control room, in separate buildings.

**Design:** A fiber ring of cell switches with RSTP or a vendor fast-ring protocol; each cell uses a star for its own devices. The redundant control room connection uses dual-homed uplinks.

**Result:** A single fiber cut leaves all cells reachable, and cell-internal stars keep faults local.

### Configuration Example: Enabling a Ring Manager (Generic)

```text
! Illustrative, vendor-neutral syntax; commands differ per manufacturer
ring-protocol mrp
  domain 1
    role manager
    ring-port 1 port1
    ring-port 2 port2
    recovery-time 200ms

! On each client device/switch
ring-protocol mrp
  domain 1
    role client
    ring-port 1 port1
    ring-port 2 port2
```

Always use the manufacturer's engineering tool. For PROFINET, MRP roles are usually configured in the controller's hardware configuration so the domain is consistent for all devices.

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Devices beyond a certain point in a chain go offline | Broken cable, unpowered device, or failed embedded switch upstream | Trace the chain from the controller; check link LEDs and power at the last working device |
| Ring shows "open" status but network works | A first fault occurred and redundancy is now lost | Locate the failed link/node from the ring manager's diagnostics and repair before a second fault |
| Broadcast storm after connecting a cable | Physical loop without a functioning redundancy protocol | Remove the closing cable, verify ring roles and protocol configuration, then reconnect |
| Connections drop during ring reconfiguration | Watchdog shorter than recovery time | Increase the watchdog or update time, or use a faster or seamless redundancy scheme |
| More than one ring manager alarm | Two managers configured in one ring | Correct role assignment (single manager or supported backup) |
| Increased jitter at the end of a line | Excess chain depth or mixed traffic | Shorten the line, segment traffic, or change to star/ring |
| One switch failure disconnects an entire cell | Star with a single central switch | Add redundancy (dual uplinks, second switch, dual-homed critical devices) |
| Ring recovers but topology looks wrong in the engineering tool | LLDP neighbor data changed after recovery | Refresh the online topology and compare it with the configured topology |

**Useful checks:**

- Read the ring manager's status (closed/open) and link states in the engineering tool.
- Use port error counters (CRC, alignment) to find marginal cables.
- Compare the actual topology (LLDP-based) against the planned topology.
- Simulate failures during commissioning: pull cables and power down devices to measure recovery time and confirm safe behavior.

Behavior varies by vendor, firmware, and installation; consult the product documentation for authoritative limits.

### Design and Installation Best Practices

- Use **managed industrial switches** when redundancy, VLANs, and diagnostics are required.
- Keep **cable lengths** within the 100 m copper limit per link, or use fiber.
- **Document topology** with drawings that show every link, port number, and ring role.
- Configure **topology detection** (LLDP) where the protocol supports it, to enable automatic device replacement and mismatch alarms.
- Plan **spare ports** and growth (a common guideline is 20–30 percent).
- Avoid **mixing redundancy protocols** in one ring; where interconnection is required, use approved coupling.
- Test **fault scenarios** before production, including repair and re-closure of the ring.
- Monitor the **redundancy state** continuously so a first fault is repaired quickly.
- Separate **safety-critical** and **non-critical** traffic with VLANs or dedicated networks where the safety concept requires it.

### Conclusion

Star, ring, and daisy chain topologies represent the fundamental trade-offs between cabling cost, fault tolerance, latency, and complexity in industrial networks. Star networks provide isolation and easy diagnostics at the cost of more cable and a central switch dependency. Daisy chains minimize wiring but are vulnerable to single faults and accumulate latency. Rings add automatic recovery to a line for a small extra cost but require redundancy protocol support and careful matching of recovery times to connection watchdogs. Most real systems combine these patterns, and the selection should follow from availability targets, timing requirements, device capabilities, and physical layout, then be validated by fault testing.

**Related Topics**

- Redundancy protocols in depth (MRP, DLR, RSTP, HSR, PRP)
- Managed switch configuration (VLAN, QoS, IGMP snooping, port security)
- LLDP topology detection and automatic device replacement
- PROFINET, EtherNet/IP, and EtherCAT topology rules
- Line depth limits and update time planning
- Ring coupling and multi-ring design
- Fiber optic cabling and media converters
- Industrial network segmentation and the Purdue model
- Network diagnostics and packet analysis
- Time-Sensitive Networking (TSN) redundancy (IEEE 802.1CB)