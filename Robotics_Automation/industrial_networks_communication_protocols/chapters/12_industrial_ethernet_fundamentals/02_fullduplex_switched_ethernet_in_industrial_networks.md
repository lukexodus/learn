## Full-Duplex Switched Ethernet in Industrial Networks

### Overview

Full-duplex switched Ethernet is the foundational transmission mode and topology model for nearly all modern industrial Ethernet protocols, including PROFINET, EtherNet/IP, and Modbus TCP. It replaces the shared-medium, collision-prone half-duplex Ethernet (10BASE-T hubs, CSMA/CD) with dedicated, simultaneous bidirectional links between each device and a switch port, eliminating collisions and making network behavior deterministic enough for real-time control traffic.

### Key Points

- **Full-duplex operation**: Each Ethernet link consists of two independent signal paths (transmit and receive), allowing a device and its switch port to send and receive simultaneously. This is distinct from half-duplex, where only one direction can be active at a time.
- **Collision elimination**: Because full-duplex links do not share the medium, Carrier Sense Multiple Access with Collision Detection (CSMA/CD) is disabled. There is no collision domain per link — each switch port is its own isolated collision domain of size one.
- **Switched topology vs. shared media**: A switch (unlike a hub) is an active Layer 2 device that forwards frames only to the port associated with the destination MAC address (via a MAC address table / forwarding database), rather than repeating traffic to all ports.
- **Auto-negotiation**: IEEE 802.3 auto-negotiation (Clause 28) allows link partners to agree on speed (10/100/1000 Mbps) and duplex mode automatically. In industrial settings, duplex mismatches (one side full-duplex, the other half-duplex) are a common and severe cause of intermittent packet loss and performance degradation, so many integrators hard-set speed/duplex on both ends to avoid negotiation failures.
- **Determinism**: Full-duplex switching, combined with correct network design (star or ring topologies, QoS/priority tagging, adequate switch buffering), is what allows industrial Ethernet protocols to achieve the low, bounded latency and jitter required for closed-loop control.
- **Broadcast and multicast handling**: Switches still flood broadcast frames (and unregistered multicast, unless IGMP snooping is used) to all ports in a VLAN, so broadcast storms remain a risk even in switched, full-duplex networks.

### Half-Duplex vs. Full-Duplex Ethernet

| Characteristic | Half-Duplex | Full-Duplex |
| --- | --- | --- |
| Simultaneous TX/RX | No | Yes |
| Collision domain | Shared (hub-based) | Isolated per link |
| Access method | CSMA/CD | Not used |
| Typical device | Legacy hub-connected NIC | Switch-connected NIC |
| Determinism | Poor (collision backoff) | High |
| Industrial protocol suitability | Unsuitable for real-time control | Required baseline |

### How Switching Works

1. A frame arrives on an ingress port.
2. The switch inspects the frame's destination MAC address.
3. The switch consults its MAC address table (learned dynamically by inspecting source MAC addresses of incoming frames, or configured statically).
4. If the destination MAC is known, the frame is forwarded only to the corresponding egress port (unicast forwarding).
5. If unknown, the frame is flooded to all ports except the ingress port.
6. Broadcast (`FF:FF:FF:FF:FF:FF`) and unregistered multicast frames are flooded to all ports in the same VLAN/broadcast domain.

```mermaid
graph LR
    subgraph "Star Topology (Full-Duplex Switched)"
    PLC[PLC] ---|Full-Duplex Link| SW[Industrial Switch]
    SW ---|Full-Duplex Link| HMI[HMI]
    SW ---|Full-Duplex Link| DRV1[Drive 1]
    SW ---|Full-Duplex Link| DRV2[Drive 2]
    SW ---|Full-Duplex Link| IO[Remote I/O]
    end
```

### Example: Duplex Mismatch Symptom Pattern

A common field scenario: a switch port is hard-configured to 100 Mbps/Full-Duplex, but a connected legacy device is left on auto-negotiation and falls back to 100 Mbps/Half-Duplex (per IEEE 802.3 rules, a device that fails negotiation defaults to half-duplex at the sensed speed). The result is:

- The full-duplex side transmits without regard for collisions.
- The half-duplex side expects to detect collisions and applies CSMA/CD backoff.
- Symptom: late collisions, FCS (Frame Check Sequence) errors, and severe throughput collapse (often to a small fraction of link capacity), frequently misdiagnosed as cabling or switch hardware failure.

**Diagnostic approach**: Check switch port statistics for FCS/alignment errors and late collisions (late collisions should be structurally impossible on a correctly matched full-duplex link, so their presence is a strong indicator of a mismatch). [Inference — exact counter names and availability vary by switch vendor/firmware.]

### Physical Layer Considerations

- **Cabling**: Industrial full-duplex Ethernet typically runs over Category 5e/6 shielded twisted pair (for EMI immunity in plant environments) or fiber optic (for long runs, electrical isolation, and EMI-hostile zones near VFDs and welding equipment).
- **Connectors**: Standard RJ45 is common but industrially hardened variants (M12 D-coded/X-coded circular connectors) are widely used for vibration and ingress protection (IP67).
- **Distance limits**: 100 m per segment for copper (100BASE-TX/1000BASE-T); fiber extends this significantly depending on the optical budget and fiber type (multimode vs. single-mode).

### Design Implications for Industrial Networks

- **Switch buffering and queueing**: Since multiple full-duplex ports may simultaneously send traffic destined for a single egress port, switches require adequate frame buffering and per-port queues to avoid drops during momentary oversubscription (microbursts).
- **Quality of Service (QoS)**: IEEE 802.1p priority tagging (carried in the 802.1Q VLAN tag) allows time-critical control traffic (e.g., cyclic real-time frames) to be queued ahead of best-effort traffic (diagnostics, HTTP, file transfers) at each switch hop.
- **Managed vs. unmanaged switches**: Managed switches expose port statistics, VLAN configuration, and diagnostics essential for troubleshooting duplex mismatches and traffic prioritization; industrial deployments favor managed switches for this visibility.
- **Topology extensions**: Full-duplex switching is the enabling substrate for daisy-chain and ring topologies used by protocols like PROFINET (via embedded switches in field devices) and Media Redundancy Protocol (MRP), which rely on full-duplex point-to-point links between adjacent switch ports.

### Conclusion

Full-duplex switched Ethernet removes the nondeterminism of shared-medium collision handling and provides the isolated, simultaneous bidirectional links that industrial control protocols depend on for predictable latency. Correct duplex/speed configuration and switch-aware topology design (buffering, QoS, VLAN segmentation) are the practical prerequisites for reliable industrial deployment, and duplex mismatch remains one of the most common root causes of unexplained industrial network faults.

**Related Topics**

- IEEE 802.1Q VLAN Tagging and Traffic Segmentation
- IEEE 802.1p Class of Service and Traffic Prioritization
- Media Redundancy Protocol (MRP) and Ring Topologies
- Spanning Tree Protocol (STP/RSTP) in Industrial Networks
- Managed Industrial Ethernet Switch Configuration
- Auto-Negotiation and Duplex Mismatch Diagnostics