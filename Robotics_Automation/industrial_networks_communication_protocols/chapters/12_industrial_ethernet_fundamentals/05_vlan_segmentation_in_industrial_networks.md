## VLAN Segmentation in Industrial Networks

### Overview

VLAN (Virtual Local Area Network) segmentation, defined by IEEE 802.1Q, is the practice of logically partitioning a single physical switched Ethernet network into multiple isolated broadcast domains. In industrial networks, VLANs are a primary tool for separating real-time control traffic from non-real-time IT traffic, containing broadcast storms, enforcing security zones (per ISA/IEC 62443 zone-and-conduit models), and improving overall network manageability without requiring separate physical cabling infrastructure.

### Key Points

- **Broadcast domain isolation**: A VLAN confines broadcast and unregistered multicast traffic to only the ports assigned to that VLAN, preventing broadcast storms or noisy devices in one segment from degrading performance across the entire physical network.
- **IEEE 802.1Q tagging**: VLAN membership is signaled via a 4-byte tag inserted into the Ethernet frame header, containing a 12-bit VLAN ID (supporting up to 4094 usable VLANs) and a 3-bit Priority Code Point (PCP) field used for IEEE 802.1p traffic prioritization.
- **Access vs. trunk ports**: An **access port** carries traffic for a single VLAN and is typically used to connect end devices (PLCs, HMIs, drives) that are unaware of VLAN tagging. A **trunk port** carries tagged traffic for multiple VLANs simultaneously and is used for switch-to-switch links.
- **Native VLAN**: On a trunk port, the native VLAN carries untagged traffic; mismatched native VLAN configuration between two trunk-connected switches is a common source of VLAN "leakage" and security misconfigurations.
- **Segmentation strategy in industrial contexts**: A common pattern separates traffic into distinct VLANs for: (1) real-time control/cyclic I/O traffic, (2) engineering/diagnostic traffic, (3) safety-related traffic where applicable, and (4) general IT/enterprise traffic bridged only through a controlled boundary (e.g., an Industrial DMZ per the Purdue Model).
- **Interaction with real-time protocols**: Some industrial Ethernet protocols (e.g., PROFINET RT frames using EtherType `0x8892`) bypass the standard TCP/IP stack, and VLAN tagging must be configured carefully to avoid interfering with time-critical cyclic frame delivery — misconfigured VLAN trunking can introduce additional switch processing delay.
- **VLAN does not equal security boundary alone**: VLANs enforce Layer 2 traffic separation but do not by themselves provide authentication, encryption, or deep packet inspection; industrial security architectures (per IEC 62443) layer VLANs with firewalls, access control lists, and DMZ zones rather than relying on VLANs as a standalone security control.

### VLAN Tag Structure (802.1Q)

| Field | Size | Purpose |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | Identifies the frame as 802.1Q tagged (`0x8100`) |
| PCP (Priority Code Point) | 3 bits | 802.1p priority class (0–7) for QoS queuing |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames eligible for dropping under congestion |
| VLAN ID (VID) | 12 bits | VLAN identifier (0–4095; 0 and 4095 reserved) |

### Example: Typical Industrial VLAN Segmentation Plan

| VLAN ID | Purpose | Typical Devices | Priority (802.1p) |
| --- | --- | --- | --- |
| VLAN 10 | Real-time control/cyclic I/O | PLCs, drives, remote I/O | High (5–7) |
| VLAN 20 | Engineering/diagnostics | Engineering workstations, HMI configuration tools | Medium (3–4) |
| VLAN 30 | Safety network (if separate) | Safety PLCs, safety I/O | High (dedicated) |
| VLAN 40 | Plant IT/MES integration | Historian servers, MES gateways | Low-Medium (2–3) |
| VLAN 99 | Management | Switch management interfaces | Medium, access-restricted |

This is a representative pattern; actual VLAN allocation depends on the specific protocol, vendor recommendations, and plant security architecture. [Inference — specific VLAN numbering conventions are illustrative, not a standard requirement.]

```mermaid
graph TD
    subgraph "Physical Switch Infrastructure"
    SW1[Core Switch] ---|Trunk Port, Tagged| SW2[Cell/Area Switch]
    end
    subgraph "VLAN 10 - Control"
    PLC[PLC] ---|Access Port| SW2
    DRV[Drive] ---|Access Port| SW2
    end
    subgraph "VLAN 20 - Engineering"
    ENG[Engineering Workstation] ---|Access Port| SW2
    end
    subgraph "VLAN 40 - IT/MES"
    HIST[Historian Server] ---|Access Port| SW1
    end
```

### Configuration Considerations

1. **Assign VLAN membership per port purpose**: End-device ports are configured as access ports bound to a single VLAN; inter-switch links are configured as trunk ports carrying the required VLAN set.
2. **Prune unnecessary VLANs from trunks**: Restricting trunk ports to carry only the VLANs actually needed across that link reduces unnecessary broadcast propagation and improves security posture.
3. **Coordinate with QoS/802.1p**: VLAN tag PCP bits should align with the network's overall traffic prioritization scheme so real-time VLANs receive appropriate switch queue priority.
4. **Avoid VLAN 1 as a working VLAN**: VLAN 1 is the default VLAN on most switches and is often targeted in VLAN hopping attacks; industrial security guidance commonly recommends not using it for production traffic.
5. **Document native VLAN consistently**: Ensure native VLAN settings match across all trunk-connected switches to prevent unintended untagged traffic leakage.

### Conclusion

VLAN segmentation provides a foundational, cost-effective mechanism for organizing industrial Ethernet traffic into logically isolated domains aligned with functional and security boundaries, without requiring separate physical networks. It underpins both the traffic prioritization needed for real-time industrial protocols and the zone-based security architectures (Purdue Model, IEC 62443) standard in modern industrial network design, while requiring careful configuration discipline to avoid introducing latency or security gaps.

**Related Topics**

- IEEE 802.1p Priority Tagging and QoS Queuing
- Purdue Enterprise Reference Architecture and Zone Segmentation
- IEC 62443 Zones and Conduits Security Model
- Spanning Tree Protocol (STP/RSTP) Interaction with VLANs
- Industrial DMZ Design Patterns
- VLAN Hopping Attacks and Mitigation