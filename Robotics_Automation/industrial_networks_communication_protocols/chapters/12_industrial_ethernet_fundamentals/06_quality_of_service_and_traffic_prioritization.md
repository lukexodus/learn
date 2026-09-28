## Quality of Service and Traffic Prioritization


### Overview

Quality of Service (QoS) and traffic prioritization in industrial Ethernet networks refers to the set of mechanisms used to ensure that time-critical control traffic (cyclic I/O, motion synchronization, alarms) receives preferential treatment over best-effort traffic (diagnostics, file transfers, general IT traffic) as it traverses switches. Because full-duplex switched Ethernet alone does not guarantee bounded latency when multiple traffic classes share the same links, QoS mechanisms are the primary tool for maintaining determinism in converged industrial networks.

### Key Points

- **The core problem**: When a switch has multiple ingress ports sending traffic toward a single egress port simultaneously (oversubscription), frames must be queued. Without prioritization, queuing is typically first-in-first-out (FIFO), meaning a burst of low-priority traffic (e.g., a large file transfer) can delay a time-critical control frame arriving moments later.
- **IEEE 802.1p Class of Service (CoS)**: A 3-bit Priority Code Point (PCP) field within the IEEE 802.1Q VLAN tag, providing 8 priority levels (0–7). Switches use the PCP value to place frames into different internal egress queues, with higher-priority queues serviced preferentially.
- **Queue scheduling disciplines**: Common approaches include **strict priority** (higher-priority queues are always serviced first, potentially starving lower queues) and **weighted fair queuing / WRR** (Weighted Round Robin, which guarantees a minimum bandwidth share to lower-priority queues while still favoring higher-priority traffic).
- **DiffServ (Differentiated Services) at Layer 3**: For traffic that crosses IP-routed boundaries (e.g., between plant and enterprise networks), the DSCP (Differentiated Services Code Point) field in the IP header provides a Layer 3 equivalent to 802.1p, allowing routers to apply consistent prioritization policy independent of VLAN tagging.
- **Protocol-specific real-time channels**: Some industrial Ethernet protocols avoid relying solely on QoS queuing and instead use a dedicated mechanism to guarantee determinism — e.g., PROFINET RT frames (EtherType `0x8892`) are prioritized ahead of standard IP traffic by default in PROFINET-aware switches, and PROFINET IRT additionally uses time-slicing (isochronous scheduling) rather than relying purely on priority queues.
- **Time-Sensitive Networking (TSN)**: A newer IEEE 802.1 standards suite (802.1Qbv time-aware shaping, 802.1AS time synchronization, 802.1CB frame replication) that extends QoS beyond simple priority queuing to scheduled, guaranteed-bandwidth transmission windows on standard Ethernet hardware, increasingly positioned as a convergence layer across competing industrial Ethernet protocols.
- **Congestion and buffer management**: Switch buffer sizing and per-port queue depth affect how well QoS mechanisms perform under burst conditions; undersized buffers can cause tail-drop of even high-priority frames during extreme congestion, while oversized buffers can introduce "bufferbloat" latency.

### QoS Mechanism Comparison

| Mechanism | Layer | Granularity | Typical Use |
| --- | --- | --- | --- |
| IEEE 802.1p (PCP) | Layer 2 | 8 priority classes | Switch-level queue prioritization within a LAN |
| DSCP (DiffServ) | Layer 3 | 64 code points | Router-level prioritization across IP boundaries |
| Protocol-native prioritization | Layer 2 (EtherType-based) | Protocol-defined | PROFINET RT frame prioritization ahead of IP |
| TSN (802.1Qbv Time-Aware Shaper) | Layer 2 | Scheduled time windows | Deterministic, bandwidth-guaranteed transmission on converged networks |

### Example: Priority Mapping for a Converged Industrial Network

| Traffic Type | 802.1p PCP | Queue Treatment |
| --- | --- | --- |
| Motion/cyclic I/O (real-time) | 6–7 | Strict priority, highest queue |
| Alarms/events | 5 | Strict priority, second queue |
| Engineering/diagnostic traffic | 3 | Weighted, medium share |
| Video/vision system streams | 2–3 | Weighted, medium share |
| General IT (email, file transfer, web) | 0–1 | Best-effort, lowest queue |

This mapping is illustrative; specific priority assignments should follow the recommendations of the industrial Ethernet protocol vendor and the organization's network design standard. [Inference — exact PCP-to-traffic-class mapping conventions vary by vendor and site standard.]

```mermaid
graph TD
    A[Incoming Frames at Switch Ingress] --> B{Classify by 802.1p PCP / DSCP}
    B -->|PCP 6-7| C[High Priority Queue<br/>Strict Priority Scheduling]
    B -->|PCP 3-5| D[Medium Priority Queue<br/>Weighted Round Robin]
    B -->|PCP 0-2| E[Best Effort Queue<br/>Remaining Bandwidth]
    C --> F[Egress Port]
    D --> F
    E --> F
```

### Configuration Considerations

1. **Classify traffic at the source or edge switch**: Assign PCP/DSCP markings as close to the traffic origin as possible so prioritization is consistent across the entire path, rather than relying on default or re-marked values deep in the network.
2. **Align queue scheduling with traffic criticality**: Use strict priority queuing sparingly (reserved for genuinely time-critical traffic) since it can starve lower-priority queues entirely under sustained high-priority load; weighted schemes are generally preferred for mixed-criticality traffic.
3. **Verify switch hardware supports required queue depth**: Not all switches support the full 8 priority queues per 802.1p; some implement fewer hardware queues, requiring PCP values to be mapped down to available queues. [Inference — queue count is switch-model-specific and should be verified against hardware documentation.]
4. **Coordinate QoS policy with VLAN segmentation**: Since PCP is carried within the 802.1Q tag, QoS marking and VLAN design are implemented together, not independently.
5. **Consider TSN for greenfield or high-determinism requirements**: For new deployments requiring sub-microsecond determinism across a converged (mixed real-time and IT) network, TSN mechanisms may offer stronger guarantees than 802.1p priority queuing alone.

### Conclusion

QoS and traffic prioritization mechanisms are what allow time-critical industrial control traffic to coexist reliably with general IT traffic on a shared, converged Ethernet infrastructure. While IEEE 802.1p priority queuing remains the baseline mechanism across most industrial Ethernet protocols, increasingly demanding determinism requirements are driving adoption of Time-Sensitive Networking standards as a more rigorous, scheduled alternative to best-effort priority queuing.

**Related Topics**

- Time-Sensitive Networking (TSN) Standards Suite (802.1Qbv, 802.1AS, 802.1CB)
- IEEE 802.1Q VLAN Tagging and PCP Field Structure
- Switch Buffer Management and Microburst Handling
- PROFINET RT vs. IRT Prioritization Mechanisms
- DiffServ (DSCP) Marking for IT/OT Boundary Traffic
- Network Congestion Analysis and Latency Budgeting