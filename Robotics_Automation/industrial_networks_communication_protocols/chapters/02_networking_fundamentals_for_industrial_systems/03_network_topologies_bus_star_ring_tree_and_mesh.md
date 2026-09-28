## Network Topologies: Bus, Star, Ring, Tree, and Mesh


### Topology as a Design Decision

**Key Points**

Network topology describes the physical and/or logical arrangement of connections between devices. In industrial contexts, topology choice directly affects **fault tolerance**, **cabling cost**, **reconfiguration effort**, and **worst-case reconvergence time** after a fault — making it a first-order design decision rather than a purely aesthetic one.

### Bus Topology

All devices connect to a single shared communication line (trunk cable), with each device tapping into the bus at a drop point.

**Characteristics:**

- Minimal cabling — a single trunk with short drop cables to each device
- **Single point of failure**: a break anywhere on the trunk can partition or disable the entire segment
- Requires termination resistors at both physical ends of the bus to prevent signal reflection
- Historically associated with serial fieldbuses (Profibus DP, older Modbus RTU installations over RS-485)

$$\text{Devices per segment is limited by electrical loading; RS-485, for example, commonly supports up to 32 unit loads per segment without repeaters}$$

### Star Topology

Every device connects individually to a central switch or hub, with no direct device-to-device connections.

**Characteristics:**

- **Fault isolation**: a single device or cable failure affects only that device, not the network as a whole
- **Central point of failure**: if the central switch fails, all connected devices lose connectivity
- Standard topology for switched Industrial Ethernet installations
- Cabling cost scales with distance from each device to the central switch, which can be significant in large facilities

### Ring Topology

Devices are connected in a closed loop, with each device connected to exactly two neighbors, and data can typically travel in either direction around the ring.

**Characteristics:**

- **Built-in redundancy**: if any single link or device fails, the ring can typically reconfigure to route traffic the opposite direction around the remaining path, maintaining connectivity to all still-functioning devices
- Requires a **redundancy protocol** to detect faults and reconverge — common industrial examples include Media Redundancy Protocol (MRP), Rapid Spanning Tree Protocol (RSTP), and vendor-specific ring protocols
- Reconvergence time is a key performance metric; MRP, for instance, is commonly cited as targeting reconvergence times under 200 ms in typical configurations, though exact figures depend on ring size and specific implementation [Inference: precise reconvergence figures vary by vendor, ring size, and configuration profile]
- Widely used in industrial Ethernet installations (PROFINET, EtherCAT can both be wired in ring configurations) specifically because it provides redundancy without the full cabling cost of a mesh

### Tree Topology

A hierarchical structure where multiple star or bus segments connect to a central point via intermediate switches, forming branches.

**Characteristics:**

- Scales well for large facilities by organizing switches hierarchically (e.g., cell-level switches connecting up to area switches, connecting up to a core switch)
- Inherits star's central point of failure risk at each branching node — a failure at a higher-level switch affects all branches beneath it
- Common in large plants where a flat star would require impractically long cable runs from every device to one central switch

### Mesh Topology

Multiple redundant paths exist between devices, ranging from **partial mesh** (some redundant paths) to **full mesh** (every device connected to every other device).

**Characteristics:**

- **Highest fault tolerance**: multiple path failures can often be tolerated while maintaining connectivity, depending on mesh density
- **Highest cabling/hardware cost**: full mesh cabling requirements grow according to $\binom{n}{2} = \frac{n(n-1)}{2}$ connections for $n$ devices, becoming impractical for large device counts
- Common in wireless industrial networks (mesh-based wireless sensor networks like WirelessHART) where redundant radio paths are achieved without additional cabling cost
- Requires more sophisticated routing/path-selection logic than simpler topologies

### Comparative Summary

| Topology | Fault Tolerance | Cabling Cost | Reconfiguration Complexity | Common Industrial Use |
| --- | --- | --- | --- | --- |
| Bus | Low (single point of failure) | Low | Low | Legacy serial fieldbus (Profibus, Modbus RTU) |
| Star | Medium (central switch is SPOF) | Medium-High | Low | Standard switched Ethernet cells |
| Ring | High (single fault tolerated) | Medium | Medium (redundancy protocol required) | Industrial Ethernet backbones (PROFINET, EtherCAT rings) |
| Tree | Medium (hierarchical SPOF risk) | Medium | Medium | Large facility hierarchical networks |
| Mesh | Very High (multiple faults tolerated) | High (wired) / Low (wireless) | High | Wireless sensor networks (WirelessHART) |

### Topology Selection Decision Flow

```mermaid
flowchart TD
    A[Start: Select Topology] --> B{Redundancy required?}
    B -->|No, cost-sensitive| C{Wired media available?}
    C -->|Yes| D[Bus or Star]
    B -->|Yes, single-fault tolerance| E[Ring with MRP/RSTP]
    B -->|Yes, high fault tolerance| F{Wireless feasible?}
    F -->|Yes| G[Wireless Mesh]
    F -->|No| H[Wired Mesh - cost permitting]
    E --> I{Large facility, many cells?}
    I -->|Yes| J[Tree of interconnected rings]
    I -->|No| K[Single ring]
```

### Illustration: Topology Shapes Compared (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold">Network Topology Shapes (svg_diagram)</text>

<text x="110" y="45" text-anchor="middle" font-size="11" font-weight="bold">Bus</text>

<line x1="40" y1="70" x2="180" y2="70" stroke="`#2b5797`" stroke-width="2" />

<circle cx="60" cy="70" r="6" fill="`#8bbcff`" />

<circle cx="100" cy="70" r="6" fill="`#8bbcff`" />

<circle cx="140" cy="70" r="6" fill="`#8bbcff`" />

<circle cx="180" cy="70" r="6" fill="`#8bbcff`" />

<text x="320" y="45" text-anchor="middle" font-size="11" font-weight="bold">Star</text>

<circle cx="320" cy="90" r="8" fill="`#ffcf8b`" stroke="`#b8860b`" />

<circle cx="280" cy="60" r="6" fill="`#8bbcff`" />

<circle cx="360" cy="60" r="6" fill="`#8bbcff`" />

<circle cx="280" cy="120" r="6" fill="`#8bbcff`" />

<circle cx="360" cy="120" r="6" fill="`#8bbcff`" />

<line x1="320" y1="90" x2="280" y2="60" stroke="`#2b5797`" />

<line x1="320" y1="90" x2="360" y2="60" stroke="`#2b5797`" />

<line x1="320" y1="90" x2="280" y2="120" stroke="`#2b5797`" />

<line x1="320" y1="90" x2="360" y2="120" stroke="`#2b5797`" />

<text x="540" y="45" text-anchor="middle" font-size="11" font-weight="bold">Ring</text>

<circle cx="540" cy="55" r="6" fill="`#8bbcff`" />

<circle cx="580" cy="90" r="6" fill="`#8bbcff`" />

<circle cx="565" cy="130" r="6" fill="`#8bbcff`" />

<circle cx="515" cy="130" r="6" fill="`#8bbcff`" />

<circle cx="500" cy="90" r="6" fill="`#8bbcff`" />

<polygon points="540,55 580,90 565,130 515,130 500,90" fill="none" stroke="`#2b5797`" stroke-width="2" />

<text x="110" y="200" text-anchor="middle" font-size="11" font-weight="bold">Tree</text>

<circle cx="110" cy="215" r="7" fill="`#ffcf8b`" stroke="`#b8860b`" />

<circle cx="70" cy="250" r="6" fill="`#a2c9ff`" />

<circle cx="150" cy="250" r="6" fill="`#a2c9ff`" />

<circle cx="50" cy="285" r="5" fill="`#8bbcff`" />

<circle cx="90" cy="285" r="5" fill="`#8bbcff`" />

<circle cx="130" cy="285" r="5" fill="`#8bbcff`" />

<circle cx="170" cy="285" r="5" fill="`#8bbcff`" />

<line x1="110" y1="215" x2="70" y2="250" stroke="`#2b5797`" />

<line x1="110" y1="215" x2="150" y2="250" stroke="`#2b5797`" />

<line x1="70" y1="250" x2="50" y2="285" stroke="`#2b5797`" />

<line x1="70" y1="250" x2="90" y2="285" stroke="`#2b5797`" />

<line x1="150" y1="250" x2="130" y2="285" stroke="`#2b5797`" />

<line x1="150" y1="250" x2="170" y2="285" stroke="`#2b5797`" />

<text x="450" y="200" text-anchor="middle" font-size="11" font-weight="bold">Mesh</text>

<circle cx="420" cy="220" r="6" fill="`#8bbcff`" />

<circle cx="480" cy="220" r="6" fill="`#8bbcff`" />

<circle cx="420" cy="280" r="6" fill="`#8bbcff`" />

<circle cx="480" cy="280" r="6" fill="`#8bbcff`" />

<line x1="420" y1="220" x2="480" y2="220" stroke="`#2b5797`" />

<line x1="420" y1="220" x2="420" y2="280" stroke="`#2b5797`" />

<line x1="420" y1="220" x2="480" y2="280" stroke="`#2b5797`" />

<line x1="480" y1="220" x2="420" y2="280" stroke="`#2b5797`" />

<line x1="480" y1="220" x2="480" y2="280" stroke="`#2b5797`" />

<line x1="420" y1="280" x2="480" y2="280" stroke="`#2b5797`" />

</svg>

### Practical Example: Reconvergence Time Calculation for a Ring

A production line with 10 switches wired in a ring using MRP experiences a single cable break. Approximate worst-case reconvergence behavior for MRP is commonly specified as a function of ring size and configured recovery profile, with typical vendor-specified worst cases in the range of 200 ms for standard profiles (some fast profiles targeting under 50 ms, node-count and configuration dependent). During this reconvergence window, cyclic control traffic that depends on the broken path is briefly interrupted. This is why applications with hard real-time requirements typically also specify a maximum tolerable communication interruption time separate from the topology's steady-state cycle time. [Inference: exact reconvergence figures are vendor- and configuration-specific; this example is illustrative of the general order of magnitude rather than a universal guarantee.]

### Hybrid Topologies in Practice

Real industrial installations frequently combine topologies rather than adopting a single pure form: a plant might use a **ring backbone** connecting multiple building/area switches, with each area switch serving a **star** of local device connections, and a **tree** structure organizing the overall hierarchy from plant core down to individual machine cells. This hybrid approach balances redundancy (via the ring backbone) against practical cabling cost (via localized star segments) rather than forcing the entire plant into one topology type.

### Common Pitfalls

- Deploying a pure bus topology for new installations without recognizing its single point of failure risk, when ring alternatives with comparable cabling cost are available in modern industrial Ethernet.
- Wiring a physical ring without configuring a redundancy protocol (MRP, RSTP), which can create a Layer 2 broadcast storm/loop rather than providing the intended fault tolerance.
- Assuming a star topology's central switch is inherently reliable; without redundant power or dual-homing, it remains a single point of failure for every device beneath it.

**Related Topics**

- Media Redundancy Protocol (MRP) and Ring Reconvergence
- Rapid Spanning Tree Protocol (RSTP) in Industrial Networks
- Physical Layer Media in Industrial Networks (RS-485, Fiber, Wireless)
- Wireless Mesh Networks in Industrial Sensing (WirelessHART, ISA100.11a)
- Network Redundancy Protocols (MRP, PRP, HSR)