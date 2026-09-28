## Frame Preemption with IEEE 802.1Qbu

### Overview

IEEE 802.1Qbu, "Frame Preemption," defines a MAC-layer mechanism that allows a high-priority **express** frame to interrupt the transmission of a lower-priority **preemptable** frame already in progress on the same physical link, resuming and completing the preempted frame afterward. It works in conjunction with the physical-layer companion standard **IEEE 802.3br** ("Interspersing Express Traffic," IET), which defines how the interrupted and resumed frame fragments are physically encoded and reassembled at the PHY level. Together, these two standards address a specific latency source in Time-Sensitive Networking: even with IEEE 802.1Qbv scheduled traffic reserving transmission windows, a large lower-priority frame that begins transmission just before a scheduled critical window can still delay that window's start, since standard Ethernet transmission is non-preemptive by default.

### Key Points

- **Two-standard pairing**: 802.1Qbu operates at the MAC layer (queue selection and preemption logic); 802.3br operates at the Physical layer (actual interruption and resumption of the bit stream).
- **Express vs. Preemptable traffic classes**: Each of a port's traffic queues is designated as either express (can preempt, cannot be preempted) or preemptable (can be preempted, cannot preempt), not per-frame but per-queue.
- **Reduces or eliminates the need for large guard bands**: Since an in-flight preemptable frame can be interrupted rather than waited out, 802.1Qbv's guard band can potentially be sized much smaller than the full worst-case frame transmission time, improving bandwidth efficiency for best-effort traffic.
- **Minimum fragment size**: A preempted frame is not interrupted arbitrarily — it must be fragmented at defined boundaries with a minimum fragment size, to keep the additional per-fragment overhead (extra preamble/SFD, inter-fragment gap) bounded relative to the benefit gained.

### Why Frame Preemption Is Needed

Standard Ethernet MAC transmission is atomic: once a frame begins transmission on the wire, it continues uninterrupted until complete. In a TSN network using only 802.1Qbv scheduling, if a large best-effort frame (up to the standard maximum of 1522 bytes, or larger with jumbo frames) begins transmission just before a scheduled critical window opens, that critical traffic must wait for the entire in-flight frame to finish — introducing latency proportional to the maximum frame size and inversely proportional to link speed.

```mermaid
flowchart TD
    A["Without Frame Preemption"] --> B["Large best-effort frame begins TX"]
    B --> C["Critical window scheduled to open"]
    C --> D["Critical frame must WAIT for in-flight frame to complete"]
    D --> E["Added worst-case latency = max frame TX time"]
```

At 100 Mbit/s, a maximum-size 1522-byte frame takes approximately 122 µs to transmit; at 1 Gbit/s, approximately 12.2 µs — either of which can represent a significant fraction of a tight industrial cycle time budget if it must be fully absorbed as guard band overhead. Frame preemption addresses this directly by allowing the in-flight frame to be paused.

```mermaid
flowchart TD
    A["With Frame Preemption"] --> B["Large best-effort (preemptable) frame begins TX"]
    B --> C["Critical (express) window scheduled to open"]
    C --> D["Preemptable frame INTERRUPTED mid-transmission"]
    D --> E["Express frame transmitted immediately"]
    E --> F["Preemptable frame fragment resumes and completes after express frame"]
```

### Express and Preemptable Queue Classification

Each of a port's up to eight priority queues is statically classified as either:

- **Express queue(s)**: Traffic that can interrupt (preempt) other traffic, and is itself never interrupted. Time-critical, scheduled traffic (e.g., the queue driven by 802.1Qbv's critical gate window) is typically classified as express.
- **Preemptable queue(s)**: Traffic that can be interrupted by express traffic, and does not itself interrupt anything. Standard best-effort/IT traffic is typically classified as preemptable.

This classification is configured per-port, not negotiated per-frame, meaning the preemption behavior is determined by which queue a frame is assigned to (via standard 802.1Q priority mapping) rather than any dynamic, frame-by-frame decision.

```mermaid
flowchart LR
    A["Frame arrives at port"] --> B{"Queue Classification"}
    B -->|"Express Queue"| C["Can preempt; never preempted"]
    B -->|"Preemptable Queue"| D["Can be preempted; never preempts"]
```

### Frame Fragmentation Mechanism (IEEE 802.3br)

When an express frame needs to transmit and a preemptable frame is currently in flight, 802.3br's physical-layer mechanism handles the actual interruption:

1. The in-flight preemptable frame's transmission is halted at a defined fragment boundary.
2. A **CRC** is appended to the transmitted fragment so the receiver can validate the partial fragment's integrity independently.
3. The express frame is transmitted in full (uninterrupted, since express frames are never themselves preempted).
4. After the express frame completes, transmission of the preemptable frame resumes, continuing from where it left off, with an additional fragment header allowing the receiver to correctly reassemble the fragments into the complete original frame.
5. If additional express frames arrive during the resumed preemptable transmission, further preemption can occur, continuing the same process.

**Minimum Fragment Size**: 802.3br defines a minimum non-final fragment size (commonly cited as 64 bytes, matching the standard Ethernet minimum frame size) to bound the relative overhead of preemption — since each fragment interruption/resumption adds inter-fragment framing overhead (extra preamble, start-of-frame delimiter equivalents, and fragment sequencing), excessively small fragments would make the preemption overhead disproportionate to the latency benefit gained.

```mermaid
sequenceDiagram
    participant TX as Transmitting Port (svg_diagram)
    participant RX as Receiving Port
    TX->>RX: Preemptable frame fragment 1 (with CRC)
    Note over TX: Express frame arrives - preemption triggered
    TX->>RX: Express frame (complete, uninterrupted)
    TX->>RX: Preemptable frame fragment 2 (resumed, with CRC)
    RX->>RX: Reassemble fragments 1+2 into original preemptable frame
```

### Relationship to IEEE 802.1Qbv Guard Bands

Frame preemption and scheduled traffic (802.1Qbv) are designed to be complementary:

| Approach | Guard Band Sizing Impact |
| --- | --- |
| 802.1Qbv alone (no preemption) | Guard band must accommodate the full worst-case frame transmission time to guarantee no interference |
| 802.1Qbv + 802.1Qbu/802.3br | Guard band can be reduced to accommodate only the smaller minimum fragment transmission time, since any in-flight preemptable frame can be interrupted rather than fully waited out |

This reduction in required guard band size directly improves bandwidth efficiency available for best-effort traffic within each cycle, making frame preemption a meaningful optimization particularly on lower-speed links (e.g., 100 Mbit/s) where the worst-case frame transmission time represents a larger fraction of a tight industrial cycle time.

[Inference] The magnitude of practical benefit from frame preemption depends on the specific link speed, cycle time, and traffic mix in a given deployment; at higher link speeds (e.g., 1 Gbit/s and above) where maximum frame transmission time is already a small fraction of typical industrial cycle times, the relative benefit of preemption may be less pronounced than at 100 Mbit/s, though exact figures are deployment-specific.

### Hardware Requirements

Frame preemption requires MAC and PHY hardware specifically supporting both 802.1Qbu's queue preemption logic and 802.3br's fragment interruption/resumption encoding — this is not achievable through firmware/software alone on standard, non-TSN-capable Ethernet silicon. Both the transmitting and receiving ends of a given link must support frame preemption for it to function on that link; a mismatched link (one preemption-capable device connected to one non-capable device) typically falls back to standard, non-preemptive behavior via capability negotiation.

### Capability Negotiation

802.1Qbu-capable devices typically use **Link Layer Discovery Protocol (LLDP)** extensions to advertise and negotiate preemption capability with their link partner before enabling preemptive behavior, ensuring both ends of a link agree on whether and how frame preemption will operate before it is used in practice.

### Example: Guard Band Comparison (100 Mbit/s Link, Illustrative)

```text
Without Frame Preemption:
  Max frame size: 1522 bytes
  Transmission time @ 100 Mbit/s: ~122 µs
  Required guard band: ~122 µs (full worst-case frame time)

With Frame Preemption (802.1Qbu/802.3br):
  Minimum fragment size: 64 bytes  
  Transmission time @ 100 Mbit/s: ~5.4 µs
  Required guard band: ~5.4 µs (reduced to minimum fragment time)

Cycle time bandwidth reclaimed for best-effort traffic: ~116.6 µs per cycle
```

[Inference] These figures are illustrative calculations based on standard Ethernet frame timing at the stated link speed; actual guard band requirements in a real deployment depend on the specific network's scheduling tool calculations, additional propagation delay factors, and the target hardware's actual preemption implementation, and should be verified against vendor-specific and network configuration tooling for the deployment in question.

### Conclusion

IEEE 802.1Qbu, paired with its physical-layer companion IEEE 802.3br, enables high-priority express traffic to interrupt in-flight lower-priority preemptable traffic and resume it afterward, directly addressing a latency source that scheduled traffic (802.1Qbv) alone cannot fully eliminate: the delay imposed by an already-transmitting large frame blocking a scheduled critical window. By reducing the guard band overhead required to protect critical traffic windows, frame preemption improves bandwidth efficiency for coexisting best-effort traffic, making it a valuable complementary mechanism — particularly on lower-speed links — within the broader Time-Sensitive Networking toolbox used by industrial TSN profiles.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper and guard band sizing
- IEEE 802.3br physical-layer fragment encoding details
- LLDP-based preemption capability negotiation
- TSN switch silicon hardware requirements for preemption support
- Bandwidth efficiency trade-offs in scheduled TSN networks
- PROFINET over TSN's use of frame preemption in industrial deployments