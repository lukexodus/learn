## Network Topologies (Bus, Star, Ring, Tree, Mesh, Daisy Chain)


### Overview

A **network topology** describes the arrangement of nodes (devices) and links (media) in a communication network. Two views exist:

- **Physical topology**: the actual layout of cables, connectors, and devices (what you would see walking through a plant).
- **Logical topology**: the path data actually takes between nodes, independent of the cabling layout (for example, a physically star-wired network can behave logically as a ring or a bus).

In industrial networks, topology selection directly affects **determinism** (predictable delivery time), **availability** (behavior under cable or device failure), **installation cost**, **diagnostic effort**, and **scalability**. Fieldbus and industrial Ethernet standards commonly favor specific topologies, but many protocols support several.

**Key Points**

- Topology choice is a trade-off among cost, reliability, latency, and maintainability.
- Physical and logical topology can differ; always specify which one is being discussed.
- Industrial environments add constraints not common in office LANs: electrical noise, long distances, harsh conditions, hot-swap requirements, and hard real-time demands.
- Many real installations are **hybrid**, combining several topologies (for example, a star of daisy chains).

### Key Terminology

| Term | Definition |
| --- | --- |
| Node | Any device attached to the network (PLC, drive, I/O block, HMI, switch) |
| Link / Segment | A communication medium connecting two or more nodes |
| Drop / Stub | A short branch cable from the trunk to a device |
| Trunk | The main cable backbone in a bus |
| Point-to-point | A dedicated link between exactly two nodes |
| Multidrop | Multiple nodes sharing a single physical medium |
| Hop | One link traversal between adjacent nodes |
| Redundancy | Additional paths or devices allowing operation after a failure |
| Fault domain | The set of nodes affected by a single failure |

### Bus Topology

#### Description

All nodes attach to a single shared communication medium (the **trunk** or backbone) through **drops** or taps. Every transmission is visible to all nodes, and access to the medium must be arbitrated. Both ends of the trunk require **terminators** (matching resistors) to absorb signal energy and prevent reflections.

```mermaid
flowchart LR
    T1[Terminator] --- N1((Node 1))
    N1 --- N2((Node 2))
    N2 --- N3((Node 3))
    N3 --- N4((Node 4))
    N4 --- T2[Terminator]
```

#### Operation and Medium Access

Because the medium is shared, only one node can transmit at a time. Typical arbitration methods include:

- **Master/slave (polling)**: a master addresses each slave in turn (Modbus RTU, PROFIBUS DP with a single master).
- **Token passing**: a token grants transmission rights (PROFIBUS between masters).
- **Bitwise arbitration**: contention resolved non-destructively via message priority (CAN, used by CANopen and DeviceNet).
- **CSMA/CD**: collision detection on shared Ethernet (legacy 10BASE2/10BASE5; historical in industrial use).

#### Electrical Considerations (RS-485 Example)

RS-485 is a differential multidrop bus widely used in industrial fieldbuses. Typical characteristics (verify against the specific standard and transceiver datasheet, as limits vary by implementation):

- Up to 32 unit loads per segment on a standard transceiver (more with low-load transceivers).
- Maximum cable length inversely related to data rate; the commonly cited figure is roughly 1200 m at low rates and much shorter at high rates.
- Termination resistor approximately equal to the cable characteristic impedance (commonly 120 Ω) at both trunk ends.
- Biasing resistors keep the idle line in a defined state.

The reflection-free termination condition can be expressed as:

$$R_T = Z_0$$

where $R_T$ is the termination resistance and $Z_0$ is the characteristic impedance of the cable.

#### Advantages

- Low cabling cost and minimal cable length.
- Simple to extend by adding drops.
- Well suited to long linear layouts (conveyors, pipelines, tunnels).
- Mature, widely supported protocols.

#### Disadvantages

- A trunk break splits the network; a short or a bad terminator can take down the entire segment.
- Performance degrades as node count grows because bandwidth is shared.
- Stub length limits and reflections constrain high-speed operation.
- Fault location can be difficult without diagnostic tools.

#### Typical Industrial Uses

Modbus RTU, PROFIBUS DP, CAN/CANopen, DeviceNet, and Foundation Fieldbus H1 (which uses a trunk-and-spur arrangement).

**Example**

A Modbus RTU network with one master (PLC) and 8 slave devices (drives and meters) on a shared RS-485 pair:

```plaintext
PLC (Master) ---+----+----+----+----+----+----+----+---- [120 ohm]
|    |    |    |    |    |    |    |
               S1   S2   S3   S4   S5   S6   S7   S8
(120 ohm termination also at the PLC end of the trunk)
```

Each slave has a unique address (1 to 247 in Modbus). The master polls each in turn; only the addressed slave responds.

### Star Topology

#### Description

Every node connects through a dedicated point-to-point link to a **central hub or switch**. All traffic passes through the central device.

```mermaid
flowchart TD
    SW[Central Switch]
    SW --- N1((Node 1))
    SW --- N2((Node 2))
    SW --- N3((Node 3))
    SW --- N4((Node 4))
    SW --- N5((Node 5))
```

#### Hub vs. Switch

| Aspect | Hub | Switch |
| --- | --- | --- |
| OSI layer | Layer 1 (repeater) | Layer 2 (bridging) |
| Collision domain | Single shared domain | One per port |
| Bandwidth | Shared | Dedicated per port |
| Determinism | Poor (collisions) | Good (with QoS and VLANs) |
| Industrial relevance | Obsolete | Standard |

Modern industrial Ethernet star networks use **managed industrial switches**, which typically provide VLANs, QoS prioritization (IEEE 802.1p/Q), port mirroring, IGMP snooping for multicast, and SNMP-based diagnostics. Exact features vary by vendor and model.

#### Advantages

- A single cable or node failure isolates only that node.
- Easy to troubleshoot, add, or remove devices.
- Full-duplex switched links eliminate collisions and give predictable latency.
- Centralized management and diagnostics.

#### Disadvantages

- The central switch is a **single point of failure** (mitigated by redundant switches or dual-homing).
- Higher cable consumption than a bus, since every device needs a home-run cable.
- Switch port count limits scalability without cascading.

#### Typical Industrial Uses

PROFINET, EtherNet/IP, Modbus TCP, EtherCAT (with junction devices), and OPC UA over Ethernet. Star is the dominant topology for control-cabinet-centric installations.

**Example**

A PLC, an HMI, two remote I/O racks, and a drive connect to a managed 8-port switch, each on an individual Cat5e/Cat6 cable up to 100 m (per the standard copper Ethernet channel limit).

### Ring Topology

#### Description

Each node connects to exactly two neighbors, forming a closed loop. Data travels around the ring, passing through each node, which acts as a repeater (or forwards frames).

```mermaid
flowchart LR
    N1((Node 1)) --> N2((Node 2))
    N2 --> N3((Node 3))
    N3 --> N4((Node 4))
    N4 --> N5((Node 5))
    N5 --> N1
```

#### Ring Variants

- **Unidirectional ring**: traffic flows in one direction only (classic Token Ring; FDDI used counter-rotating dual rings for resilience).
- **Bidirectional ring**: traffic can travel either way, halving worst-case hop count and enabling failover.
- **Logical ring on physical star or line**: token passing among nodes on a bus or star (for example, token passing between PROFIBUS masters).

#### Redundancy and Ring Protocols in Industrial Ethernet

A physical ring of Ethernet switches would create a Layer 2 loop and cause broadcast storms unless a loop-prevention protocol is used. Common approaches:

| Protocol | Notes |
| --- | --- |
| STP/RSTP (IEEE 802.1D/802.1w) | General-purpose; recovery times are typically longer than dedicated industrial ring protocols and depend on network size |
| MRP (Media Redundancy Protocol, IEC 62439-2) | Ring manager blocks one port during normal operation and unblocks it on failure; commonly specified recovery of 200 ms (with variants for faster profiles) |
| PRP (Parallel Redundancy Protocol, IEC 62439-3) | Zero-recovery-time redundancy using two independent networks |
| HSR (High-availability Seamless Redundancy, IEC 62439-3) | Frames sent in both directions around a ring; zero recovery time |
| DLR (Device Level Ring, ODVA) | Used in EtherNet/IP; a ring supervisor manages the ring |
| Vendor rings | Proprietary implementations (behavior and recovery times vary; verify per product) |

**Note**: recovery times depend on ring size, device count, and configuration. Treat published figures as vendor or standard targets and validate them in the actual installation. [Unverified for any specific product]

#### Latency Model

For a unidirectional ring with $N$ nodes and per-node forwarding delay $t_{node}$, the worst-case one-way latency is approximately:

$$t_{max} \approx (N - 1) \cdot (t_{node} + t_{link})$$

where $t_{link}$ is the propagation delay of each link. This is a simplified model; real behavior depends on frame size, store-and-forward vs. cut-through operation, and queuing.

#### Advantages

- Deterministic behavior when the ring is managed with token passing or a scheduled protocol.
- No central device; with a redundancy protocol, a single cable break does not interrupt communication.
- Efficient use of cable in geographically distributed layouts.

#### Disadvantages

- In a simple (non-redundant) ring, a single node or link failure can break the entire ring.
- Adding or removing a node can interrupt operation (unless hot-insertion is supported).
- Latency grows with node count.
- Requires a ring management protocol to avoid loops.

#### Typical Industrial Uses

PROFINET with MRP, EtherNet/IP with DLR, SERCOS III (ring with automatic reconfiguration to line on failure), Interbus (summation-frame ring), and substation networks using PRP/HSR.

### Tree Topology

#### Description

A **hierarchical** arrangement combining star and bus characteristics: a root node connects to branch nodes, which connect further nodes or subtrees. It is effectively a star-of-stars (or a bus of stars).

```mermaid
flowchart TD
    ROOT[Core Switch / Root]
    ROOT --- D1[Distribution Switch A]
    ROOT --- D2[Distribution Switch B]
    D1 --- E1((Device 1))
    D1 --- E2((Device 2))
    D1 --- E3((Device 3))
    D2 --- E4((Device 4))
    D2 --- E5((Device 5))
    D2 --- D3[Access Switch C]
    D3 --- E6((Device 6))
    D3 --- E7((Device 7))
```

#### Characteristics

- Scales well: each subtree can be added or isolated independently.
- Supports segmentation, aligning with plant areas (cell, line, area, site) and with the layered models used in industrial security architectures (such as the Purdue model / ISA-95 levels and ISA/IEC 62443 zones and conduits).
- A failure in a branch affects only that subtree; a failure of the root or an upper-level link isolates everything beneath it.
- Redundancy can be added by dual-homing access switches to two distribution switches (which turns the pure tree into a partial mesh).

#### Advantages

- Highly scalable and easy to segment (VLANs, subnets, firewalls per zone).
- Easy fault isolation to a branch.
- Natural fit for hierarchical plant organization.

#### Disadvantages

- Dependence on upper-level nodes; the root is a critical component.
- Cabling and switch counts increase with depth.
- Latency accumulates with the number of hops between leaves in different branches.

#### Typical Industrial Uses

Plant-wide Ethernet backbones, multi-cell manufacturing lines, SCADA architectures with area switches, and Foundation Fieldbus H1 tree (or "chicken-foot") segments using junction boxes.

### Mesh Topology

#### Description

Nodes are interconnected by multiple links. Two variants exist:

- **Full mesh**: every node connects directly to every other node.
- **Partial mesh**: only some nodes have multiple direct connections, typically those carrying critical traffic.

```mermaid
flowchart LR
    A((Node A)) --- B((Node B))
    A --- C((Node C))
    A --- D((Node D))
    B --- C
    B --- D
    C --- D
```

#### Link Count

For a full mesh of $N$ nodes, the number of bidirectional links required is:

$$L = \frac{N(N-1)}{2}$$

Each node needs $N - 1$ ports. For example, $N = 6$ gives $L = 15$ links and 5 ports per node, which shows why full mesh is practical only for small node counts or critical backbones.

#### Wired vs. Wireless Mesh

- **Wired mesh**: typically a partial mesh of switches or routers running a routing or loop-prevention protocol (for example, RSTP, OSPF at Layer 3, or vendor protocols).
- **Wireless mesh**: nodes relay each other's traffic, forming self-organizing, self-healing networks. Industrial examples include **WirelessHART (IEC 62591)** and **ISA100.11a (IEC 62734)**, which use mesh routing with time-synchronized channel hopping to improve reliability in noisy environments.

#### Routing Approaches

- **Flooding**: forward frames on all links (simple but wasteful).
- **Routing tables**: precomputed or dynamically learned paths.
- **Graph routing** (WirelessHART): a network manager assigns redundant routes via graphs to each device.

#### Advantages

- High fault tolerance and multiple alternate paths.
- Load can be distributed across links.
- Wireless mesh avoids the need for cabling to remote or hard-to-reach sensors.

#### Disadvantages

- High cost and complexity for wired full mesh.
- Configuration and management are more demanding.
- Latency can be less predictable if routes change dynamically.
- Wireless mesh introduces power consumption trade-offs in battery devices due to relaying duties.

#### Typical Industrial Uses

Backbone links between critical switches or routers, wireless sensor networks for process monitoring (WirelessHART, ISA100.11a), and power-utility communications networks.

### Daisy Chain (Line) Topology

#### Description

Each device connects to the next in a sequence, forming a **linear chain**. In industrial Ethernet, devices contain an **embedded two-port (or multi-port) switch**, allowing a line arrangement without external switches. When the ends of a daisy chain are connected to each other, it becomes a ring.

```mermaid
flowchart LR
    PLC[Controller] --- D1[Device 1<br/>2-port switch]
    D1 --- D2[Device 2<br/>2-port switch]
    D2 --- D3[Device 3<br/>2-port switch]
    D3 --- D4[Device 4]
```

#### Characteristics

- Uses point-to-point links, so there is no shared-medium contention and no need for terminators (unlike a bus).
- Devices need integrated switching capability (for example, PROFINET devices with two ports, EtherCAT slaves, or Ethernet/IP devices with embedded switches).
- Data may traverse multiple devices, so latency grows with chain length.
- A failure or power loss of an intermediate device can isolate all devices downstream of it. [Behavior depends on the device design; some devices retain switch functionality when the application is halted, others do not.]

#### EtherCAT Processing Model (Example)

In EtherCAT, the controller sends a single frame that passes through every slave in the chain; each slave reads and writes its data **on the fly** as the frame passes, and the last device returns the frame. This gives very high efficiency and low jitter for a line topology. Cycle times in the tens to hundreds of microseconds are commonly cited for typical configurations; actual figures depend on node count, payload, and hardware. [Unverified for any specific configuration]

#### Daisy Chain vs. Bus

| Aspect | Bus | Daisy Chain |
| --- | --- | --- |
| Physical link | Shared multidrop medium | Point-to-point segments |
| Termination | Required at both ends | Not required (per-link) |
| Device requirement | Passive tap sufficient | Device forwards traffic |
| Signal regeneration | None (passive) | Each hop re-transmits |
| Break impact | Segment fault, possibly total | Downstream devices lose connectivity |

#### Advantages

- Minimal cabling and simple installation; no external switches needed.
- Easy to lay out along a machine or conveyor.
- Each link is a clean point-to-point connection with defined signal integrity.

#### Disadvantages

- No inherent redundancy; a break isolates downstream nodes (unless closed into a ring with a redundancy protocol).
- Cumulative latency and jitter with chain length.
- Power loss or fault in an intermediate device may cut off the rest of the chain.
- Maintenance often requires powering down or splitting the network.

#### Typical Industrial Uses

EtherCAT, PROFINET line topology, EtherNet/IP linear topology (with embedded-switch devices), machine-level drive and I/O chains, and serial-style connections such as RS-232/485 chained instruments.

**Example**

A PROFINET line with a controller and 5 I/O modules and drives, each with two ports. Cabling: controller port to Device 1 port 1; Device 1 port 2 to Device 2 port 1; and so on. To add redundancy, connect the last device back to the controller's second port and enable MRP, converting the line into a ring.

### Comparative Summary

| Criterion | Bus | Star | Ring | Tree | Mesh | Daisy Chain |
| --- | --- | --- | --- | --- | --- | --- |
| Cabling amount | Lowest | High | Moderate | High | Highest | Low |
| Installation ease | Moderate | Easy | Moderate | Moderate | Complex | Easy |
| Scalability | Limited | Good (port-limited) | Moderate | Excellent | Poor (full), good (partial) | Limited by latency |
| Fault tolerance | Low | Medium (central point) | High with redundancy protocol | Medium | Highest | Low |
| Fault isolation | Difficult | Easy | Moderate | Easy per branch | Good | Downstream loss |
| Latency behavior | Shared medium | Low, predictable | Grows with N | Grows with depth | Varies with route | Grows with N |
| Central device needed | No | Yes | No | Yes (hierarchical) | No (or routers) | No |
| Typical protocols | Modbus RTU, PROFIBUS DP, CAN | PROFINET, EtherNet/IP, Modbus TCP | MRP, DLR, SERCOS III | Plant backbones | WirelessHART, ISA100.11a | EtherCAT, PROFINET line |

### Hybrid Topologies

Real industrial networks combine topologies to balance cost and resilience. Common patterns:

- **Star of lines**: a switch in the cabinet with several daisy-chained machine segments.
- **Ring backbone with star access**: redundant ring of distribution switches with star-connected devices.
- **Tree with redundant uplinks**: access switches dual-homed to two distribution switches (partial mesh at the upper layers).
- **Bus with gateways**: a fieldbus segment (for example, PROFIBUS PA or CANopen) connected via a gateway to an Ethernet star.

```mermaid
flowchart TD
    CORE1[Core Switch 1] --- CORE2[Core Switch 2]
    CORE1 --- DS1[Dist. Switch A]
    CORE1 --- DS2[Dist. Switch B]
    CORE2 --- DS1
    CORE2 --- DS2
    DS1 --- DS2
    DS1 --- L1[Line Segment 1<br/>daisy chain]
    DS2 --- L2[Line Segment 2<br/>daisy chain]
    DS1 --- ST[Star cell<br/>I/O and HMI]
    DS2 --- GW[Gateway] --- FB[Fieldbus bus segment]
```

### Selection Guidelines

1. **Real-time requirements**: prefer switched star, or line/ring with a scheduled protocol (EtherCAT, PROFINET IRT), for tight determinism.
2. **Availability targets**: use rings (MRP, DLR, HSR) or dual-homed trees; consider PRP for zero-recovery-time needs.
3. **Physical layout**: linear machines favor daisy chain or bus; distributed sites favor ring or tree.
4. **Cost and installation effort**: bus and daisy chain minimize cable; star increases cable but simplifies maintenance.
5. **Segmentation and security**: tree layouts map naturally to zones and conduits; combine with VLANs and firewalls.
6. **Scalability**: tree and partial mesh scale best; bus and daisy chain are limited by loading and latency.
7. **Environment**: wireless mesh suits hard-to-wire process instrumentation; wired topologies suit high-throughput control.

### Common Pitfalls

- **Unintended loops**: connecting a redundant cable in a switched Ethernet network without enabling a loop-prevention protocol causes broadcast storms.
- **Missing or extra terminators** on RS-485 or CAN buses, causing reflections and intermittent errors.
- **Excessive stub length** on high-speed buses.
- **Ignoring intermediate device power dependency** in daisy chains.
- **Underestimating cumulative latency** in long lines or rings.
- **Mixing incompatible ring protocols** on the same physical loop.
- **Assuming physical topology equals logical topology** during troubleshooting.

**Conclusion**

Each topology represents a different balance of cost, reliability, and performance. Bus and daisy chain minimize cabling for linear layouts; star and tree provide manageability and scalability for switched Ethernet; ring and mesh add resilience through alternate paths. Industrial designs rarely use a single pure topology; they apply hybrids matched to protocol requirements, layout, and availability targets.

**Related Topics**

- Physical vs. logical topology and OSI layer mapping
- RS-485 and RS-422 electrical characteristics and termination
- CAN bus arbitration and bit timing
- Ethernet switching, VLANs, and QoS in industrial networks
- Media redundancy protocols: MRP, DLR, RSTP, PRP, and HSR
- Deterministic Ethernet: PROFINET IRT, EtherCAT, and Time-Sensitive Networking (TSN)
- Wireless industrial networks: WirelessHART and ISA100.11a
- Network segmentation using the Purdue model and ISA/IEC 62443 zones and conduits
- Cable types, shielding, and grounding practices
- Network diagnostics and troubleshooting tools