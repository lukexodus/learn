## Network Topologies


### Overview

A **network topology** describes the arrangement of the elements of a network: the devices (nodes), the links between them, and the paths that data can take. Two views exist, and they are often different for the same installation.

| View | Definition | Example |
| --- | --- | --- |
| **Physical topology** | The actual layout of cables, connectors, devices, and cabinets | Cables run from every device back to one switch in a control cabinet |
| **Logical topology** | The way data flows between devices, regardless of cabling | A switched star behaves logically like a set of point-to-point links |

Topology choice in PLC and industrial automation systems affects cabling cost, installation effort, fault tolerance, recovery time after a failure, determinism, scalability, and diagnosability. Industrial networks carry cyclic I/O, safety signals, motion synchronization, and supervisory traffic, so a topology that is acceptable in an office can be unsuitable on a plant floor.

**Refresher: Ethernet.** Ethernet (IEEE 802.3) defines the physical medium and the frame format used on most industrial networks. Full-duplex switched Ethernet allows each link to send and receive simultaneously without collisions.

**Refresher: switch.** A switch is a Layer 2 device that learns source MAC addresses and forwards frames only to the port where the destination address was learned. Unknown unicast, broadcast, and multicast frames are flooded.

**Refresher: fieldbus.** A fieldbus is a digital industrial communication system that connects controllers to field devices such as sensors, actuators, and drives. Classic examples include PROFIBUS DP, DeviceNet, CANopen, and Modbus RTU.

**Key Points**

- Physical and logical topologies can differ. A daisy chain of devices with built-in switches is physically a line, but each device performs switching, so the logical behavior is a series of point-to-point links.
- No topology is universally best. The choice balances cost, availability requirements, cable length, device capabilities, and protocol support.
- Loops in switched Ethernet are dangerous unless a loop-management or redundancy protocol is active, because broadcast frames can circulate indefinitely.
- Support for a topology depends on the device and protocol. Verify against the documentation of every component in the network.

### Topology Fundamentals

#### Graph Terminology

A network can be modeled as a graph, with devices as vertices and links as edges.

| Term | Meaning |
| --- | --- |
| Node | Any device on the network (PLC, drive, I/O block, switch, HMI) |
| Link | A communication connection between two nodes |
| Degree | Number of links attached to a node |
| Path | A sequence of links from a source to a destination |
| Hop | One link traversed along a path |
| Diameter | The largest number of hops on the shortest path between any two nodes |
| Segment | A section of a network sharing a medium or a link |
| Single point of failure | A component whose failure disconnects part or all of the network |
| Redundant path | An alternative path available if the primary path fails |

**Number of links in common topologies** for $N$ nodes:

| Topology | Number of Links | Notes |
| --- | --- | --- |
| Bus (single shared cable) | 1 shared medium ($N$ drops) | Cable count depends on implementation |
| Line (daisy chain) | $N - 1$ | Every interior node has degree 2 |
| Ring | $N$ | Every node has degree 2 |
| Star | $N$ (node-to-hub links) | Hub has degree $N$ |
| Full mesh | $\dfrac{N(N-1)}{2}$ | Every node connects to every other node |
| Tree | $N - 1$ | Hierarchical, no loops |

For a full mesh, the link count is:

$$L_{mesh} = \frac{N(N-1)}{2}$$

**Example:** With $N = 8$ nodes, a full mesh needs $\frac{8 \times 7}{2} = 28$ links, while a star needs 8 and a ring needs 8. This quadratic growth is why full mesh is limited to small, critical cores.

#### Evaluation Criteria

| Criterion | Question |
| --- | --- |
| Cost | How much cable, how many switch ports, and how much labor are needed? |
| Scalability | How easily can nodes be added? |
| Fault tolerance | What happens if one link or device fails? |
| Recovery time | How fast does the network recover after a failure? |
| Determinism | Is the delay predictable and bounded? |
| Diagnosability | How easily can a fault be located? |
| Bandwidth | How much capacity does each node receive? |
| Installation effort | How practical is wiring in the plant layout? |
| Protocol support | Do the chosen protocols and devices support this topology? |

### Core Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 640" width="900" height="640" role="img" aria-labelledby="topo_title">
<title id="topo_title">Basic Network Topologies (svg_diagram)</title>
<rect x="0" y="0" width="900" height="640" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Basic Network Topologies (svg_diagram)</text>

<text x="150" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#1a237e`">Bus</text>

<line x1="40" y1="120" x2="260" y2="120" stroke="`#1a237e`" stroke-width="3" />

<line x1="70" y1="120" x2="70" y2="150" stroke="`#1a237e`" stroke-width="2" />

<line x1="130" y1="120" x2="130" y2="150" stroke="`#1a237e`" stroke-width="2" />

<line x1="190" y1="120" x2="190" y2="150" stroke="`#1a237e`" stroke-width="2" />

<line x1="240" y1="120" x2="240" y2="150" stroke="`#1a237e`" stroke-width="2" />

<rect x="55" y="150" width="30" height="24" rx="3" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="1.5" />

<rect x="115" y="150" width="30" height="24" rx="3" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="1.5" />

<rect x="175" y="150" width="30" height="24" rx="3" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="1.5" />

<rect x="225" y="150" width="30" height="24" rx="3" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="1.5" />

<text x="150" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Shared cable, drops to nodes</text>

<text x="450" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#1b5e20`">Star</text>

<rect x="425" y="105" width="50" height="30" rx="4" fill="`#c8e6c9`" stroke="`#2e7d32`" stroke-width="2" />

<text x="450" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#1b5e20`">Switch</text>

<line x1="450" y1="105" x2="450" y2="80" stroke="`#2e7d32`" stroke-width="2" />

<rect x="435" y="68" width="30" height="12" rx="3" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="1.5" />

<line x1="425" y1="120" x2="385" y2="120" stroke="`#2e7d32`" stroke-width="2" />

<rect x="355" y="108" width="30" height="24" rx="3" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="1.5" />

<line x1="475" y1="120" x2="515" y2="120" stroke="`#2e7d32`" stroke-width="2" />

<rect x="515" y="108" width="30" height="24" rx="3" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="1.5" />

<line x1="450" y1="135" x2="420" y2="165" stroke="`#2e7d32`" stroke-width="2" />

<rect x="395" y="165" width="30" height="24" rx="3" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="1.5" />

<line x1="450" y1="135" x2="480" y2="165" stroke="`#2e7d32`" stroke-width="2" />

<rect x="475" y="165" width="30" height="24" rx="3" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="1.5" />

<text x="450" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Every node to a central switch</text>

<text x="750" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#4a148c`">Line (daisy chain)</text>

<rect x="640" y="110" width="30" height="24" rx="3" fill="`#f3e5f5`" stroke="`#6a1b9a`" stroke-width="1.5" />

<rect x="700" y="110" width="30" height="24" rx="3" fill="`#f3e5f5`" stroke="`#6a1b9a`" stroke-width="1.5" />

<rect x="760" y="110" width="30" height="24" rx="3" fill="`#f3e5f5`" stroke="`#6a1b9a`" stroke-width="1.5" />

<rect x="820" y="110" width="30" height="24" rx="3" fill="`#f3e5f5`" stroke="`#6a1b9a`" stroke-width="1.5" />

<line x1="670" y1="122" x2="700" y2="122" stroke="`#6a1b9a`" stroke-width="2" />

<line x1="730" y1="122" x2="760" y2="122" stroke="`#6a1b9a`" stroke-width="2" />

<line x1="790" y1="122" x2="820" y2="122" stroke="`#6a1b9a`" stroke-width="2" />

<text x="750" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Each node linked to the next</text>

<text x="150" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#bf360c`">Ring</text>

<circle cx="150" cy="340" r="55" fill="none" stroke="`#bf360c`" stroke-width="2" />

<rect x="135" y="272" width="30" height="24" rx="3" fill="`#fbe9e7`" stroke="`#bf360c`" stroke-width="1.5" />

<rect x="190" y="327" width="30" height="24" rx="3" fill="`#fbe9e7`" stroke="`#bf360c`" stroke-width="1.5" />

<rect x="135" y="385" width="30" height="24" rx="3" fill="`#fbe9e7`" stroke="`#bf360c`" stroke-width="1.5" />

<rect x="80" y="327" width="30" height="24" rx="3" fill="`#fbe9e7`" stroke="`#bf360c`" stroke-width="1.5" />

<text x="150" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Closed loop, two paths per pair</text>

<text x="450" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#004d40`">Tree (hierarchical)</text>

<rect x="430" y="280" width="40" height="24" rx="3" fill="`#b2dfdb`" stroke="`#00695c`" stroke-width="1.5" />

<line x1="450" y1="304" x2="390" y2="340" stroke="`#00695c`" stroke-width="2" />

<line x1="450" y1="304" x2="510" y2="340" stroke="`#00695c`" stroke-width="2" />

<rect x="370" y="340" width="40" height="24" rx="3" fill="`#b2dfdb`" stroke="`#00695c`" stroke-width="1.5" />

<rect x="490" y="340" width="40" height="24" rx="3" fill="`#b2dfdb`" stroke="`#00695c`" stroke-width="1.5" />

<line x1="390" y1="364" x2="360" y2="395" stroke="`#00695c`" stroke-width="2" />

<line x1="390" y1="364" x2="420" y2="395" stroke="`#00695c`" stroke-width="2" />

<line x1="510" y1="364" x2="480" y2="395" stroke="`#00695c`" stroke-width="2" />

<line x1="510" y1="364" x2="540" y2="395" stroke="`#00695c`" stroke-width="2" />

<rect x="345" y="395" width="30" height="22" rx="3" fill="`#e0f2f1`" stroke="`#00695c`" stroke-width="1.5" />

<rect x="405" y="395" width="30" height="22" rx="3" fill="`#e0f2f1`" stroke="`#00695c`" stroke-width="1.5" />

<rect x="465" y="395" width="30" height="22" rx="3" fill="`#e0f2f1`" stroke="`#00695c`" stroke-width="1.5" />

<rect x="525" y="395" width="30" height="22" rx="3" fill="`#e0f2f1`" stroke="`#00695c`" stroke-width="1.5" />

<text x="450" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Switches in layers, no loops</text>

<text x="750" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#880e4f`">Mesh (partial)</text>

<circle cx="700" cy="320" r="13" fill="`#fce4ec`" stroke="`#ad1457`" stroke-width="1.5" />

<circle cx="800" cy="320" r="13" fill="`#fce4ec`" stroke="`#ad1457`" stroke-width="1.5" />

<circle cx="680" cy="395" r="13" fill="`#fce4ec`" stroke="`#ad1457`" stroke-width="1.5" />

<circle cx="750" cy="365" r="13" fill="`#fce4ec`" stroke="`#ad1457`" stroke-width="1.5" />

<circle cx="820" cy="395" r="13" fill="`#fce4ec`" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="713" y1="320" x2="787" y2="320" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="700" y1="333" x2="682" y2="382" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="800" y1="333" x2="818" y2="382" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="700" y1="333" x2="745" y2="353" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="800" y1="333" x2="755" y2="353" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="745" y1="376" x2="690" y2="388" stroke="`#ad1457`" stroke-width="1.5" />

<line x1="755" y1="376" x2="810" y2="388" stroke="`#ad1457`" stroke-width="1.5" />

<text x="750" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Multiple redundant paths</text>

<text x="450" y="490" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Typical industrial use</text>

<text x="450" y="515" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Bus: legacy fieldbus (PROFIBUS DP, Modbus RTU, DeviceNet, CANopen)</text>

<text x="450" y="538" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Star and tree: switched Ethernet in control cabinets and plant backbones</text>

<text x="450" y="561" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Line and ring: machine-level I/O (EtherCAT, PROFINET, EtherNet/IP DLR)</text>

<text x="450" y="584" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Mesh: wireless and large redundant backbones</text>

</svg>

#### Comparison Summary

| Topology | Cost | Fault Tolerance | Scalability | Typical Industrial Use |
| --- | --- | --- | --- | --- |
| Bus | Low cable cost | Low: a cable break can split the network | Limited by length and node count | Legacy fieldbuses |
| Star | Higher cable cost, central switch | Link failure isolates one node, switch failure affects all | Good | Cabinet and cell networks |
| Line | Lowest cabling for machines | Low: a break isolates downstream devices | Moderate | Machine I/O with built-in switches |
| Ring | Moderate | High with a redundancy protocol | Moderate | Machine and plant rings |
| Tree | Moderate | Moderate: failure of an upper switch isolates branches | Very good | Plant backbones |
| Partial mesh | High | Very high | Complex | Critical backbones, wireless |
| Full mesh | Very high | Highest | Poor | Small critical cores |

### Bus Topology

In a **bus** topology, all nodes attach to a single shared communication medium.

| Aspect | Details |
| --- | --- |
| Medium access | Shared medium, so only one node transmits at a time. Access is controlled by a master-slave scheme, token passing, or arbitration |
| Termination | Both ends of the cable must be terminated to prevent signal reflections |
| Length limits | Depend on baud rate: higher speeds mean shorter allowed segment lengths |
| Node limits | A maximum number of nodes per segment, extendable with repeaters |
| Industrial examples | PROFIBUS DP (RS-485), Modbus RTU (RS-485 multidrop), DeviceNet, CANopen (CAN bus) |

**Strengths**

- Simple, low cabling cost for devices arranged along a line (for example a conveyor).
- Easy to add a device by tapping into the cable.
- Well-understood, mature technology with a large installed base.

**Weaknesses**

- A cable break or missing terminator can disable a whole segment.
- A faulty node that jams the medium can disrupt all communication.
- Bandwidth is shared among all nodes.
- Troubleshooting requires specialized tools such as bus analyzers and oscilloscopes.
- Physical bus Ethernet (10BASE2, 10BASE5 coaxial) is obsolete. Modern Ethernet uses switched twisted pair or fiber.

**Example: RS-485 multidrop bus for Modbus RTU**



```
PLC (master) ──┬── Drive 1 ──┬── Drive 2 ──┬── Meter 3 ──[120 Ω terminator]
               │             │             │
          [120 Ω terminator at master end]
```

Typical RS-485 practice is to place termination resistors (commonly 120 Ω, matching the cable's characteristic impedance) at the two physical ends of the cable and to keep stubs short. Exact requirements depend on the standard and the device manufacturer's documentation.

**Signal propagation and length.** The signal propagation delay along a cable of length $d$ with velocity factor $v_f$ is:

$$t_{prop} = \frac{d}{v_f \cdot c}$$

where $c \approx 3 \times 10^{8}$ m/s. For $d = 100$ m and $v_f = 0.65$ (typical of twisted pair), $t_{prop} = \dfrac{100}{0.65 \times 3 \times 10^{8}} \approx 0.51\ \mu\text{s}$.

### Star Topology

In a **star** topology, every node connects through its own link to a central device, usually a switch. This is the dominant arrangement in Ethernet networks.

| Aspect | Details |
| --- | --- |
| Central device | Managed or unmanaged switch (a hub in obsolete designs) |
| Link behavior | Dedicated full-duplex point-to-point links, no collisions |
| Cable length | Copper twisted pair Ethernet runs are specified to a maximum of 100 m per segment for the standard variants, and fiber supports much longer runs |
| Industrial examples | Control cabinet switches linking PLCs, HMIs, drives, and remote I/O gateways |

**Strengths**

- A failed cable or device affects only that node.
- Easy troubleshooting: link LEDs and port statistics isolate faults quickly.
- Each node gets dedicated bandwidth.
- Supports VLANs, QoS, port mirroring, and port security on managed switches.

**Weaknesses**

- The central switch is a single point of failure unless duplicated.
- More cable is needed than for a line, and the star requires a home-run cable to every device.
- Switch port count limits expansion.

**Extended star (hierarchical star).** Several stars are joined by connecting their central switches to a higher-level switch. This produces the tree topology below.

### Line (Daisy Chain) Topology

In a **line** topology, devices connect one after another. In industrial Ethernet this is possible because many field devices contain an **integrated two-port switch**.

| Aspect | Details |
| --- | --- |
| Hardware requirement | Devices with two (or more) Ethernet ports and an internal switch or on-the-fly processing |
| Industrial examples | EtherCAT slaves, PROFINET devices with two ports, EtherNet/IP devices with two ports |
| Cable saving | Short cable between neighboring devices instead of long home runs to a cabinet |

**Strengths**

- Very low cabling cost for machines with devices spread along a line.
- No external switches are needed for each device.
- Simple to extend by adding a device at the end.

**Weaknesses**

- A cable break or power loss in one device can disconnect all devices downstream of it, depending on the technology.
- Every hop adds latency, so long chains increase the cycle time or jitter.
- Maintenance replacement of a device in the middle of the line interrupts the devices behind it.

**Cumulative delay.** For a line with $H$ devices where each adds a forwarding delay $t_{fwd}$ in each direction and each cable adds a propagation delay $t_{prop}$, the end-to-end one-way delay is approximately:

$$t_{line} \approx H\,(t_{fwd} + t_{prop})$$

**Example:** With $H = 20$ devices, a per-device forwarding delay of $t_{fwd} = 1\ \mu\text{s}$, and $t_{prop} = 0.025\ \mu\text{s}$ per 5 m segment:

$$t_{line} \approx 20 \times (1 + 0.025) = 20.5\ \mu\text{s}$$

Actual per-device delay is vendor- and technology-specific [Inference: some technologies process frames on the fly with delays well under or near 1 µs, while store-and-forward switches add larger delays that depend on frame length].

### Ring Topology

In a **ring** topology each node connects to exactly two neighbors, and the last node connects back to the first. A ring provides two possible paths between any pair of nodes.

#### Physical Ring versus Redundant Ring

A **ring without a loop-management protocol** creates a network loop. In Ethernet this causes broadcast storms. A **ring with a redundancy protocol** blocks one link logically during normal operation and unblocks it when a failure is detected.

```mermaid
flowchart LR
    subgraph Normal["Normal operation"]
        direction LR
        M1["Ring manager"] --- N1["Node 1"]
        N1 --- N2["Node 2"]
        N2 --- N3["Node 3"]
        N3 -. "Blocked port" .- M1
    end
    subgraph Fault["After a link failure"]
        direction LR
        M2["Ring manager"] --- F1["Node 1"]
        F1 -. "Link failed" .- F2["Node 2"]
        F2 --- F3["Node 3"]
        F3 --- M2
    end
```

In the normal state, the ring manager blocks one port to prevent a loop, so the active topology is a line. When a link fails, the ring manager opens the blocked port and traffic reaches every node by the alternative path.

#### Industrial Ring Redundancy Protocols

| Protocol | Standard or Origin | Principle | Recovery Time (typical, indicative) |
| --- | --- | --- | --- |
| STP (Spanning Tree Protocol) | IEEE 802.1D | Elects a root bridge and blocks redundant links to form a loop-free tree | Tens of seconds (original STP) |
| RSTP (Rapid Spanning Tree Protocol) | IEEE 802.1D-2004 (previously 802.1w) | Faster convergence through rapid state transitions | Typically sub-second to a few seconds [Inference: depends on topology size] |
| MSTP (Multiple Spanning Tree Protocol) | IEEE 802.1Q | Multiple spanning tree instances mapped to VLANs | Similar to RSTP |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | One Media Redundancy Manager (MRM) in a ring of Media Redundancy Clients (MRC), blocking one port | Configurable, commonly 200 ms, with fast profiles at lower values |
| DLR (Device Level Ring) | ODVA, for EtherNet/IP | A ring supervisor monitors the ring with beacon frames and blocks one port | Typically in the low-millisecond range [Inference: depends on ring size and supervisor settings] |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Frames sent in both directions around a ring, duplicates discarded at the receiver | Zero recovery time (seamless) |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent parallel networks, each node attached to both, duplicates discarded | Zero recovery time (seamless) |
| EtherCAT cable redundancy | EtherCAT Technology Group | Master with two ports closes the line into a ring, so a break results in two lines both reachable from the master | Seamless or near-seamless, depending on implementation |
| Vendor-proprietary rings | Various | Proprietary ring management | Vendor-specific |

Recovery times vary with ring size, device performance, configuration, and firmware, so confirm numbers against the vendor's documentation. Protocols such as MRP, DLR, and the vendor rings are not mutually compatible. All devices in one ring must support the same protocol.

#### Worst-Case Ring Delay

For a ring of $N$ nodes where the blocked link is at one point, the longest path between two nodes can be up to $N - 1$ hops in normal operation, and after a fault the longest path between two nodes is also bounded by $N - 1$ hops. The application timeouts of the PLC and devices must tolerate both the added latency and the reconfiguration interval.

**Key Points**

- The ring recovery time must be shorter than the **watchdog or connection timeout** of the application protocol, otherwise devices drop their connections and outputs go to their fail-safe states even though the network recovers.
- A ring of unmanaged switches without a loop-protection protocol will cause a broadcast storm.
- Every device in the ring should be configured with the same redundancy protocol and compatible parameters.

**Example: Checking recovery time against a timeout**

A PROFINET device has a watchdog time derived from its update time and watchdog factor. If the update interval is 8 ms and the watchdog factor is 3, the application tolerates about 24 ms without data:

$$t_{watchdog} = t_{update} \times f_{wd} = 8\ \text{ms} \times 3 = 24\ \text{ms}$$

A ring protocol with a 200 ms recovery time exceeds this, so the device would fail. The design needs either a faster redundancy mechanism (for example a seamless protocol or a fast MRP profile) or a longer watchdog setting that the process can tolerate.

### Tree (Hierarchical) Topology

A **tree** topology arranges switches in layers, with a root at the top and branches below. It is the logical result of connecting several star networks.

| Layer (in a three-tier model) | Role | Typical Equipment |
| --- | --- | --- |
| Core | High-speed backbone between plant areas | Layer 3 switches, redundant links |
| Distribution (aggregation) | Connects several cell or area switches, enforces policy | Managed Layer 2 or Layer 3 switches |
| Access | Connects end devices | Industrial managed switches in cabinets and on machines |

Smaller plants often collapse the core and distribution layers into one, called a **collapsed core** or two-tier design.

**Strengths**

- Scales well, because branches can be added independently.
- Fits the physical structure of a plant (cell, line, area, site).
- Supports segmentation by VLAN or subnet for each branch.

**Weaknesses**

- A failure at an upper node isolates everything below it unless redundant uplinks exist.
- The aggregate uplink bandwidth can become a bottleneck (oversubscription).

**Oversubscription ratio.** If an access switch has $n$ ports of speed $R_{access}$ and an uplink of speed $R_{up}$, the oversubscription ratio is:

$$O = \frac{n \cdot R_{access}}{R_{up}}$$

**Example:** An access switch with $n = 20$ ports at 100 Mbit/s and a single 1 Gbit/s uplink has $O = \dfrac{20 \times 100}{1000} = 2$, meaning that if all ports transmitted at full rate the uplink would be oversubscribed by a factor of 2. Industrial traffic is usually bursty and low-rate, so moderate oversubscription is often acceptable, but video or large file transfers can change the picture.

### Mesh Topology

In a **mesh** topology, nodes are interconnected by multiple paths.

| Type | Description |
| --- | --- |
| Full mesh | Every node connects directly to every other node, with $\frac{N(N-1)}{2}$ links |
| Partial mesh | Selected nodes have multiple connections, the rest have fewer |
| Wireless mesh | Nodes relay traffic for each other over radio links |

**Industrial uses**

- Redundant plant backbones combining several rings or dual-homed links between switches.
- Wireless mesh networks for remote or mobile sites, for example WirelessHART (IEC 62591) and ISA100.11a field instrument networks, and mesh Wi-Fi in large facilities.
- Mesh-like designs in power utility substations using HSR or PRP rings and cross-connections.

**Strengths**

- Very high resilience, because several paths exist.
- Traffic can be distributed over paths for better bandwidth use (where the protocol supports it).

**Weaknesses**

- High cost and cabling complexity.
- Loop management is essential. Wired Ethernet meshes need spanning tree or a similar protocol, or Layer 3 routing, to prevent loops.
- Troubleshooting and documentation are more demanding.

### Hybrid Topologies

Real plants combine topologies, using each where it fits best.

```mermaid
flowchart TD
    CORE["Plant core: redundant Layer 3 switches"] --> DS1["Distribution switch Area 1"]
    CORE --> DS2["Distribution switch Area 2"]
    DS1 --> CELL1["Cell switch: star to PLC, HMI, drives"]
    DS1 --> RING1["Machine ring: MRP or DLR with I/O blocks and drives"]
    DS2 --> CELL2["Cell switch: star to PLC and vision"]
    DS2 --> LINE1["Daisy chain of EtherCAT slaves behind a machine controller"]
    DS1 <--> DS2
    CORE --> DMZ["Industrial DMZ and firewall to enterprise network"]
```

A common pattern is:

| Level | Typical Topology |
| --- | --- |
| Plant backbone | Redundant ring or partial mesh of core switches, often fiber |
| Area or line | Tree or star from distribution switches |
| Machine or cell | Star in the cabinet, plus ring or line for machine devices |
| Field | Line, ring, or star of remote I/O, drives, and sensors |
| Legacy segments | Bus fieldbuses connected through gateways |

### Topology Support in Industrial Ethernet Protocols

Support varies by protocol and by individual device. The table is a generalization [Inference: verify against each device manual and the current protocol specification].

| Protocol | Star | Line | Ring | Tree | Notes |
| --- | --- | --- | --- | --- | --- |
| PROFINET | Yes | Yes (devices with integrated switch) | Yes (MRP, and others) | Yes | Topology can be defined in engineering with port interconnections, supporting automatic device replacement |
| EtherNet/IP | Yes | Yes (devices with two ports) | Yes (DLR, RSTP) | Yes | DLR requires devices with ring support |
| EtherCAT | Possible with junction devices | Native topology | Cable redundancy with a second master port | Branches via junction slaves | Does not use ordinary switches in the cyclic path, since frames pass through each slave |
| Modbus TCP | Yes | Via devices with switches | Via switch protocols | Yes | Standard TCP/IP, depends on switch features |
| POWERLINK | Yes (with hubs) | Yes | Yes (with ring redundancy extensions) | Yes | Deterministic scheduling by the managing node |
| PROFIBUS DP | Limited | No (uses bus) | Via special repeaters | Via repeaters | RS-485 bus with termination |
| DeviceNet | Trunk and drop | Trunk line | No | Trunk and drop | Bus topology with power on the cable |
| CC-Link IE Field | Yes | Yes | Yes | Yes | Supports ring redundancy |
| OPC UA, MQTT | Any IP network | Any | Any | Any | Application layer, independent of topology |

#### EtherCAT Topology Detail

EtherCAT processes frames on the fly. The master sends one frame that passes through every slave in the logical ring, and each slave reads and writes its data as the frame passes. Physically, the frame returns to the master through the same line, because the last device loops the frame back.

The approximate cycle time of an EtherCAT network is:

$$T_{cycle} \gtrsim \frac{8 \cdot L_{frame}}{R} + N \cdot t_{fwd} + 2\,t_{cable}$$

where $L_{frame}$ is the frame length in bytes, $R$ is the data rate, $N$ is the number of slaves, $t_{fwd}$ is the forwarding delay of one slave, and $t_{cable}$ is the cable propagation delay. The master also needs processing time, so achievable values are higher in practice [Inference: actual figures are implementation-dependent].

**Example:** An EtherCAT frame of 1000 bytes at 100 Mbit/s has a serialization time of $\dfrac{8 \times 1000}{100 \times 10^{6}} = 80\ \mu\text{s}$. With $N = 50$ slaves and $t_{fwd} = 1\ \mu\text{s}$, the forwarding contribution is $50\ \mu\text{s}$, so the cycle time is at least on the order of $130\ \mu\text{s}$ plus cable and master processing time.

### Availability and Redundancy Analysis

#### Single Point of Failure Analysis

A systematic review lists every component and link and asks what is lost if it fails.

| Component | Failure Effect in a Star | Failure Effect in a Line | Failure Effect in a Redundant Ring |
| --- | --- | --- | --- |
| End device | That device only | That device, and possibly downstream devices | That device only |
| Cable to one device | That device only | All devices downstream of the cable | None, traffic reroutes (after recovery time) |
| Central switch | All connected devices | Not applicable | Devices behind that switch only |
| Power supply to a switch | All connected devices | Downstream devices (if the device forwards frames only when powered) | Devices behind that switch, ring heals around it |

#### Availability of Redundant Systems

The availability of a system with two independent parallel paths, each with availability $A$, is:

$$A_{parallel} = 1 - (1 - A)^2$$

and for components in series (all must work):

$$A_{series} = \prod_{i=1}^{n} A_i$$

**Example:** If a single link-and-switch path has an availability of $A = 0.999$ (99.9 percent), two independent parallel paths give $A_{parallel} = 1 - (0.001)^2 = 0.999999$. Real networks fall short of this ideal because of common-cause failures (shared power, shared cable trays, software faults), so actual availability is lower than the independence assumption suggests.

**Example (series chain):** A line of 5 devices where each has availability 0.9999 and a failure of any one interrupts the end of the line has an availability for the last device of $0.9999^5 \approx 0.9995$, lower than a star where each device depends only on itself and the switch.

#### Redundancy Design Practices

- Provide **physically diverse paths** (separate cable routes and trays) for the two sides of a redundant pair.
- Provide **separate power feeds** for redundant switches.
- Use **dual-homed** connections (two uplinks to two different switches) for critical devices where supported.
- **Test failover** under load during commissioning and periodically afterward.
- Monitor redundancy status so that a silently failed redundant path is detected before the second failure occurs.

### Topology and Determinism

| Topology Feature | Effect on Timing |
| --- | --- |
| Number of switch hops | Each hop adds store-and-forward or cut-through delay |
| Shared uplinks | Queuing delay from competing traffic |
| Daisy chain length | Cumulative forwarding delay |
| Ring recovery | Temporary interruption of cyclic data |
| Mixed traffic on one segment | Best-effort frames can delay real-time frames without prioritization |

Design guidance:

1. Limit the number of switch hops between a controller and its I/O devices.
2. Separate real-time control traffic from enterprise and engineering traffic using VLANs and QoS.
3. Use multicast filtering (IGMP snooping) on networks that carry multicast I/O traffic.
4. Check the vendor's published limits, for example the maximum number of devices in a line or ring and the maximum update times supported.

### Topology Selection

| Requirement | Suggested Topologies |
| --- | --- |
| Simplest troubleshooting and per-device isolation | Star |
| Lowest cabling cost for a machine with devices along a line | Line (daisy chain) |
| Fault tolerance at machine level with low cabling cost | Ring with MRP, DLR, or protocol-native redundancy |
| Large facility with many areas | Tree (core, distribution, access) with redundant uplinks |
| Zero recovery time (for example power substations, critical process) | HSR rings or PRP dual networks |
| Hard real-time motion with many axes | Line with EtherCAT or switched network with isochronous support (IRT, TSN) |
| Legacy device integration | Bus segments with gateways to Ethernet |
| Remote, mobile, or hard-to-wire locations | Wireless (mesh or point-to-multipoint), with the necessary reliability analysis |
| Safety-related communication | Topology supported by the safety protocol (for example PROFIsafe, CIP Safety, Fail Safe over EtherCAT), with protocol-specific recovery constraints |

**Decision flow**

```mermaid
flowchart TD
    A["Define availability and timing requirements"] --> B{"Is zero recovery time required?"}
    B -- "Yes" --> C["Use HSR or PRP, or protocol-native seamless redundancy"]
    B -- "No" --> D{"Is single-fault tolerance required?"}
    D -- "Yes" --> E{"Machine level or plant level?"}
    E -- "Machine" --> F["Ring with MRP, DLR, or EtherCAT cable redundancy"]
    E -- "Plant" --> G["Redundant tree or ring of core switches using RSTP or equivalent"]
    D -- "No" --> H{"Devices spread along a line with built-in switches?"}
    H -- "Yes" --> I["Line (daisy chain)"]
    H -- "No" --> J["Star from a managed switch"]
```

### Cabling and Physical Layer Considerations

| Topic | Guidance |
| --- | --- |
| Copper segment length | Standard twisted pair Ethernet has a maximum channel length of 100 m. Longer runs need fiber or switches or repeaters in between |
| Fiber | Multimode for medium distances, single-mode for long distances, immune to electrical noise, and useful for isolating ground potentials between buildings |
| Connectors | RJ45 for cabinet use, M12 (D-coded for 100 Mbit/s, X-coded for 1 Gbit/s and above) for machine-mounted devices with higher ingress protection |
| Shielding and grounding | Follow the manufacturer's rules for shield termination to limit noise and ground loops |
| Segregation | Separate communication cables from power cables, using spacing or separate trays as recommended by installation guidelines such as ISO/IEC 11801 and the relevant fieldbus installation guides |
| Power over Ethernet (PoE) | Powers devices over the data cable (IEEE 802.3af, at, bt), and the topology must account for switch power budgets |
| Single Pair Ethernet (SPE) | IEEE 802.3cg (10BASE-T1L, up to about 1000 m) and 802.3bw/bp variants carry Ethernet over one twisted pair for field devices [Inference: product availability and protocol integration are still developing] |

**Cable count and cost model**

For a star in which node $i$ sits at distance $d_i$ from the switch, total cable length is:

$$L_{star} = \sum_{i=1}^{N} d_i$$

For a line with nodes spaced $s$ apart:

$$L_{line} = (N - 1)\,s$$

**Example:** Twenty devices spaced 4 m apart along a conveyor, with the cabinet at one end, need $L_{line} = 19 \times 4 = 76$ m in a line. A star home-running each device to the cabinet needs $\sum d_i = 4 + 8 + \dots + 80 = 4 \times \dfrac{20 \times 21}{2} = 840$ m, more than eleven times the cable. This explains the popularity of daisy-chained devices on machines.

### Worked Example: Designing a Packaging Line Network

**Requirements**

- One machine controller (PLC), one HMI, 12 distributed I/O blocks, 6 servo drives, and 2 vision cameras.
- Devices are spread along a 30 m line, and the controller cabinet sits at one end.
- A single cable fault must not stop the line.
- A plant-level SCADA connection is needed.
- Cyclic I/O update time target: 4 ms.

**Design**

```mermaid
flowchart LR
    PLC["Machine PLC with two ring ports"] --- IO1["I/O block 1"]
    IO1 --- IO2["I/O block 2"]
    IO2 --- DR1["Drive 1"]
    DR1 --- DR2["Drive 2"]
    DR2 --- IOn["More I/O blocks and drives"]
    IOn --- PLC
    PLC --- SW["Cabinet switch"]
    SW --- HMI["HMI"]
    SW --- CAM["Vision cameras"]
    SW --- UP["Uplink to plant network via firewall"]
```

| Decision | Reason |
| --- | --- |
| Ring of I/O blocks and drives using the machine's native ring redundancy protocol (MRP, DLR, or EtherCAT cable redundancy depending on the controller family) | Satisfies single-fault tolerance with low cabling cost along the line |
| Star from a cabinet switch for HMI, cameras, and the uplink | Keeps bandwidth-heavy camera and HMI traffic away from the real-time ring |
| Uplink through a firewall or segmentation point | Separates machine network from plant network |
| Verify ring recovery time against watchdog times | Prevents connection loss during a reconfiguration |

**Checks**

1. **Device count and cycle time:** confirm with the vendor's tools or documentation that 20 ring devices can sustain a 4 ms update time.
2. **Recovery time versus watchdog:** with a 4 ms update time and watchdog factor 3, the tolerated outage is $4 \times 3 = 12$ ms. A ring protocol with a 200 ms recovery time would fail this check, so choose a faster or seamless mechanism or relax the process requirement [Inference: achievable recovery depends on ring size and device capabilities].
3. **Cable length:** the ring closes back to the controller, so cable length is about $L_{ring} \approx 2 \times 30 = 60$ m plus slack, well within the 100 m limit per hop since each hop is short.

**Output:** A ring of machine devices plus a star of auxiliary devices, with documented recovery time and verified timing, satisfies the requirements.

### Documentation and Commissioning

| Practice | Purpose |
| --- | --- |
| Network diagram with physical and logical views | Provides a shared reference for maintenance and troubleshooting |
| Port-to-port cable list | Allows quick identification of cables and ports |
| IP and VLAN plan | Prevents address conflicts and documents segmentation |
| Redundancy configuration record | Documents the ring manager, root bridge, priorities, and recovery settings |
| Switch configuration backups | Enables fast replacement of a failed switch |
| Failover test results | Proves that redundancy works under realistic conditions |
| Baseline of port statistics and traffic | Provides a reference for later diagnostics |

**Commissioning checklist**

1. Verify cable continuity and quality with a certified tester.
2. Verify link speed and duplex on every port.
3. Confirm that the ring manager or root bridge is the intended device.
4. Pull a cable in each ring segment in turn and measure the interruption time.
5. Confirm that devices recover and that outputs behave as designed during the fault.
6. Record the results.

### Common Pitfalls and Gotchas

1. **Accidental loops.** Plugging a spare cable between two ports of the same switch network without a loop-protection protocol can create a broadcast storm and bring the network down within seconds.
2. **Mixed redundancy protocols.** Devices that support different ring protocols cannot form one ring. Confirm that every device supports the chosen protocol, and that spanning tree and ring protocols are not set to conflict.
3. **Recovery time longer than the application timeout.** The ring heals, but devices have already faulted and outputs have reset. Compare the worst-case recovery time with watchdog settings.
4. **Overlong daisy chains.** Many hops add delay and raise the risk that one failure isolates a large group of devices. Check the vendor's maximum device count per line.
5. **Central switch as a hidden single point of failure.** A cabinet switch with one power supply and no redundancy can take down the whole machine.
6. **Unplanned device replacement in a line.** Replacing a device in the middle of a chain interrupts downstream devices. Plan the maintenance process, or use a ring or a star with a distribution block.
7. **Wrong termination on bus segments.** Missing or doubled terminators cause intermittent communication errors on RS-485 and CAN buses.
8. **Oversubscribed uplinks.** Cameras, file transfers, and engineering downloads can saturate an uplink and delay control traffic. Use QoS, VLANs, or dedicated links.
9. **Ignoring cable length limits.** Exceeding 100 m on copper Ethernet segments or fieldbus length limits produces errors that are intermittent and difficult to diagnose.
10. **Common-cause failures in redundant designs.** Both redundant paths routed through the same tray or powered from the same supply defeat the redundancy.
11. **Non-routable real-time protocols across subnets.** Layer 2 real-time protocols such as PROFINET RT cyclic data and EtherCAT do not cross ordinary IP routers, so topology and subnet planning must keep them in one Layer 2 domain or use a suitable gateway.
12. **Undocumented topology changes.** Field modifications that are not recorded make later fault finding slow and risky.
13. **Treating wireless as a drop-in replacement for cable.** Radio links add variable latency and loss, so they need a site survey, interference analysis, and application-level tolerance.
14. **Assuming a topology is supported because the cable fits.** Whether a device supports daisy chaining, ring redundancy, or a particular topology is a property of the device and firmware, and it must be confirmed in the documentation.

All behavior described in this reference is generalized. Recovery times, node limits, length limits, and topology support vary by protocol, vendor, firmware, and configuration, so confirm each specific figure against the current standards and the vendor documentation of the devices in use.

**Conclusion**

Network topology determines how a control network behaves when everything works and, more importantly, when something fails. Bus, star, line, ring, tree, and mesh arrangements each trade cabling cost, bandwidth, scalability, fault tolerance, and determinism differently. Industrial systems typically combine them: redundant rings or meshes for the plant backbone, trees and stars for areas and cabinets, and lines or rings for machine-level devices. A sound design identifies single points of failure, matches redundancy recovery time to application watchdog times, keeps real-time traffic separate from best-effort traffic, respects protocol- and device-specific topology support, and is verified by failover testing and complete documentation.

**Related Topics**

- Ethernet switching, VLANs, and loop prevention with STP and RSTP
- Media redundancy protocols (MRP, DLR, HSR, PRP) and their configuration
- EtherCAT, PROFINET, and EtherNet/IP topology planning
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- Network segmentation, zones and conduits (IEC 62443)
- Industrial wireless networks (Wi-Fi, WirelessHART, ISA100.11a, 5G)
- Fiber optic and structured cabling for industrial environments
- Network availability and reliability calculations
- Network monitoring with SNMP, LLDP, and topology discovery
- Single Pair Ethernet and Power over Ethernet in field devices