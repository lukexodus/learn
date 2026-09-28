## Switching, Bridging, and Routing Concepts


### Forwarding Devices Across the Layer Stack

**Key Points**

Switching, bridging, and routing all move data between network segments, but they operate at different OSI layers and make forwarding decisions based on different addressing information. Understanding these distinctions is essential for designing industrial networks that balance segmentation, performance, and fault domain containment.

| Function | OSI Layer | Forwarding Decision Basis | Typical Device |
| --- | --- | --- | --- |
| Bridging | Layer 2 | MAC address | Legacy network bridge (largely superseded by switches) |
| Switching | Layer 2 (some Layer 3 capable) | MAC address (and VLAN tag) | Industrial Ethernet switch |
| Routing | Layer 3 | IP address | Router or Layer 3 switch |

### Bridging Fundamentals

A **bridge** connects two network segments at Layer 2, learning which devices reside on which side by observing source MAC addresses in passing traffic, then forwarding frames only toward the segment containing the destination MAC — rather than blindly repeating all traffic to both sides as a simple repeater would.

Bridging concepts underlie modern switching, but standalone bridges have been largely superseded by multi-port switches, which perform the same MAC-learning function across many ports simultaneously rather than just two.

### Switching Fundamentals

An **Ethernet switch** learns the MAC address associated with each port by inspecting incoming frame source addresses, building a **MAC address table** (also called a forwarding table or CAM table) that maps addresses to ports.

**Key switching behaviors relevant to industrial networks:**

- **Store-and-forward vs. cut-through**: store-and-forward switches buffer the entire frame and verify its CRC before forwarding, adding latency proportional to frame size but filtering corrupted frames; cut-through switches begin forwarding after reading only the destination address, reducing latency at the cost of potentially forwarding corrupted frames.
- **VLAN segmentation**: Virtual LANs (IEEE 802.1Q) logically partition a physical switch infrastructure into separate broadcast domains, allowing, for example, real-time control traffic and general diagnostic/IT traffic to be isolated from each other even when sharing the same physical switches and cabling.
- **Quality of Service (QoS) / priority tagging**: IEEE 802.1p priority bits within the 802.1Q VLAN tag allow switches to expedite forwarding of tagged high-priority frames (such as real-time control traffic) ahead of lower-priority queued traffic during congestion.
- **Managed vs. unmanaged switches**: managed industrial switches support configuration of VLANs, QoS, redundancy protocols (RSTP, MRP), and diagnostics (SNMP), whereas unmanaged switches simply forward traffic with no configurable behavior — a critical distinction, since real-time industrial Ethernet protocols typically require managed switch features to achieve their determinism guarantees.

### Routing Fundamentals

A **router** (or Layer 3 switch) forwards packets between different IP subnets based on destination IP address, consulting a **routing table** to determine the appropriate next-hop or exit interface.

**Relevance to industrial networks:**

- Routing is typically used at higher levels of the Purdue model (Level 2/3 boundary and above) to connect distinct subnets — for example, separating a control-level subnet from a supervisory-level subnet while still allowing controlled inter-subnet communication.
- Routing introduces additional processing overhead per packet compared to switching, and IP-based routing decisions are generally considered less suited to the sub-millisecond determinism required at Level 0/1, which is why most hard real-time cyclic I/O traffic remains within a single Layer 2 broadcast domain rather than being routed.
- **Access Control Lists (ACLs)** on routers or Layer 3 switches are commonly used as a security control at subnet boundaries, permitting only specifically required traffic types (protocols, ports) to cross between zones — a practical implementation mechanism for the "conduits" concept in zone-based segmentation models.

### Broadcast Domains and Their Industrial Significance

A **broadcast domain** is the set of devices that receive a Layer 2 broadcast frame. Switches forward broadcasts to all ports within the same VLAN; routers do not forward broadcasts between subnets by default. Large broadcast domains in industrial networks can be problematic because:

- Broadcast traffic (e.g., ARP requests, certain discovery protocols) consumes bandwidth and processing on every device within the domain, regardless of relevance.
- A misbehaving device generating excessive broadcast traffic ("broadcast storm") can degrade performance for all devices sharing that broadcast domain.
- VLANs and routing boundaries are the primary tools for containing broadcast domains to a manageable size, typically aligned with functional or physical production zones.

### Segmentation Decision Flow

```mermaid
flowchart TD
    A[Traffic Segmentation Need] --> B{Same functional zone, need MAC-level forwarding?}
    B -->|Yes| C[Switch with VLANs]
    A --> D{Cross-subnet, need IP-level control?}
    D -->|Yes| E[Router / Layer 3 Switch with ACLs]
    A --> F{Need to isolate real-time traffic from general traffic?}
    F -->|Yes| G[VLAN segmentation + 802.1p priority tagging]
    C --> H[Contains broadcast domain within zone]
    E --> I[Enforces conduit-style access control between zones]
```

### Illustration: Switching vs. Routing Decision Basis (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold">Switching vs Routing Forwarding Basis (svg_diagram)</text>
<rect x="60" y="50" width="220" height="200" fill="#dbe9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="170" y="75" text-anchor="middle" font-size="12" font-weight="bold">Switch (Layer 2)</text>
<text x="170" y="100" text-anchor="middle" font-size="10">Forwards based on:</text>
<text x="170" y="120" text-anchor="middle" font-size="11" font-weight="bold">MAC Address</text>
<text x="170" y="150" text-anchor="middle" font-size="9">Builds MAC table by</text>
<text x="170" y="163" text-anchor="middle" font-size="9">learning source addresses</text>
<text x="170" y="190" text-anchor="middle" font-size="9">Same broadcast domain</text>
<text x="170" y="203" text-anchor="middle" font-size="9">(unless VLAN-segmented)</text>
<text x="170" y="230" text-anchor="middle" font-size="9">Low latency, high determinism</text>
<rect x="360" y="50" width="220" height="200" fill="#a2c9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="470" y="75" text-anchor="middle" font-size="12" font-weight="bold">Router (Layer 3)</text>
<text x="470" y="100" text-anchor="middle" font-size="10">Forwards based on:</text>
<text x="470" y="120" text-anchor="middle" font-size="11" font-weight="bold">IP Address</text>
<text x="470" y="150" text-anchor="middle" font-size="9">Consults routing table</text>
<text x="470" y="163" text-anchor="middle" font-size="9">for next-hop/exit interface</text>
<text x="470" y="190" text-anchor="middle" font-size="9">Separates broadcast domains</text>
<text x="470" y="203" text-anchor="middle" font-size="9">between subnets</text>
<text x="470" y="230" text-anchor="middle" font-size="9">Higher overhead, supports ACLs</text>
</svg>

### Practical Example: Segmenting a Plant Network

Consider a facility with three production cells, each generating cyclic control traffic, plus a shared SCADA supervisory layer:

1. **Within each cell**: a managed switch handles Layer 2 switching for all devices in that cell, with 802.1p priority tagging ensuring control traffic is forwarded ahead of any diagnostic traffic sharing the same switch.
2. **Between cells**: each cell is assigned its own VLAN, containing broadcast traffic to within that cell rather than propagating across the entire plant.
3. **Cell-to-SCADA boundary**: a Layer 3 switch or router connects the cell VLANs to the SCADA subnet, with ACLs permitting only the specific protocol/port combinations required (e.g., the relevant industrial Ethernet protocol's supervisory data) rather than open access between all subnets.

This layered approach means a broadcast storm or misconfiguration in Cell 1 remains contained to Cell 1's VLAN and does not directly degrade Cell 2 or Cell 3's control traffic, while the SCADA layer retains visibility into all cells through explicitly permitted, routed connections. [Inference: the specific segmentation boundaries and protocols permitted through ACLs are installation-specific design choices rather than a universal template.]

### Common Pitfalls

- Deploying unmanaged switches in a network requiring VLAN segmentation, QoS prioritization, or redundancy protocols, since unmanaged switches offer no such configuration capability.
- Allowing a single flat VLAN to span an entire facility, creating an oversized broadcast domain vulnerable to plant-wide disruption from a single misbehaving device.
- Introducing IP routing into a hard real-time cyclic control path without accounting for the additional processing latency routing decisions add compared to Layer 2 switching.

**Related Topics**

- VLAN Segmentation and 802.1Q Tagging in Industrial Networks
- Quality of Service (QoS) and Traffic Prioritization
- IEC 62443 Security Zones and Conduits
- Network Topologies: Bus, Star, Ring, Tree, and Mesh
- Rapid Spanning Tree Protocol (RSTP) in Industrial Networks