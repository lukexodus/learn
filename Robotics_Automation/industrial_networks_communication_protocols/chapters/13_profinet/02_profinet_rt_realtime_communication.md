## PROFINET RT Real-Time Communication

### Overview

PROFINET RT (Real-Time) is the core cyclic communication mechanism used by the majority of PROFINET Conformance Class A and B devices. It achieves deterministic, low-latency process data exchange by bypassing the standard TCP/IP protocol stack for time-critical traffic, using a dedicated EtherType and priority-based switch handling rather than requiring specialized hardware or scheduled time slots (the latter being reserved for PROFINET IRT).

### Key Points

- **Frame structure and EtherType**: PROFINET RT frames use EtherType `0x8892`, placing them directly on top of the Ethernet Layer 2 frame (no IP or UDP/TCP header), which eliminates protocol stack processing overhead at both the sending and receiving device.
- **Cyclic data exchange model**: An I/O Controller and I/O Device exchange process data at a configured cycle time (commonly ranging from 1 ms to 512 ms depending on application requirements), with the I/O Device required to respond within a defined watchdog time or the connection is flagged as failed.
- **Priority tagging via 802.1p**: RT frames are typically marked with a high IEEE 802.1p priority value (commonly PCP 6) within an 802.1Q VLAN tag, ensuring PROFINET-aware or standard QoS-capable switches queue them ahead of lower-priority IP traffic without requiring the switch to understand the PROFINET protocol itself.
- **No IP addressing required for the RT channel itself**: Because RT frames operate directly at Layer 2, they do not require IP address resolution for cyclic data exchange; device identification for RT communication relies on MAC address and PROFINET device name resolution (via DCP — Discovery and Configuration Protocol), while IP addressing remains used for the parallel TCP/UDP/IP channel (engineering access, diagnostics).
- **DCP (Discovery and Configuration Protocol)**: Used during commissioning to discover PROFINET devices on the network, assign device names and IP addresses, and identify devices independent of prior IP configuration — critical for initial setup and device replacement scenarios.
- **Alarm and diagnostic handling within RT**: In addition to cyclic process data, the RT channel carries acyclic alarm frames (e.g., module failure, wire break) with higher priority than routine cyclic data, ensuring fault conditions are communicated promptly.
- **Coexistence with standard IT traffic**: RT frames share the same physical switch infrastructure as standard TCP/IP traffic; because RT bypasses the IP stack and receives switch priority treatment, it can maintain single-digit-millisecond determinism even on standard (non-IRT-capable) switches, provided switches support 802.1p priority queuing. [Inference — achievable jitter/latency figures depend on specific switch hardware, network topology, and background traffic load.]

### RT Frame Path vs. Standard TCP/IP Path

```mermaid
graph TD
    A[Application Layer Process Data] --> B{Communication Channel Selection}
    B -->|Cyclic I/O Data| C[RT Channel<br/>EtherType 0x8892]
    B -->|Diagnostics/Engineering| D[Standard TCP/UDP/IP Stack]
    C --> E[Direct Layer 2 Framing<br/>No IP/TCP/UDP Header]
    D --> F[Full IP Stack Processing<br/>IP/TCP/UDP Headers]
    E --> G[802.1p Priority Tag<br/>PCP 6 typical]
    G --> H[Switch Fast-Path Queue]
    F --> I[Switch Standard Queue]
```

### RT Communication Cycle Sequence

```mermaid
graph LR
    A[I-O Controller sends cyclic RT frame] --> B[I-O Device receives, updates outputs]
    B --> C[I-O Device sends cyclic RT frame with input status]
    C --> D[I-O Controller receives, updates inputs]
    D -->|Next cycle| A
    B -.->|Watchdog timeout if no response| E[Connection Fault Flagged]
```

### Example: RT Cycle Time Configuration Considerations

| Application Type | Typical Cycle Time Range | Rationale |
| --- | --- | --- |
| Simple discrete I/O (sensors, basic actuators) | 32–128 ms | Non-time-critical; lower network overhead preferred |
| Standard factory automation (conveyors, basic process control) | 4–16 ms | Balance between responsiveness and network load |
| Fast discrete process control | 1–4 ms | Higher responsiveness for fast-changing process states |
| Motion control (non-synchronized) | Sub-millisecond to 1 ms | Approaches the boundary where IRT becomes necessary for true axis synchronization |

Cycle time selection also depends on the number of connected devices per controller, since total network bandwidth is shared across all RT connections in a given segment. [Inference — specific recommended cycle times vary by controller vendor, device count, and application tolerance for jitter.]

### Watchdog and Fault Detection

- Each RT connection has a configured **watchdog time**, typically set as a multiple of the cycle time (e.g., 3× the cycle time).
- If an I/O Device fails to receive expected cyclic frames within the watchdog window, it transitions its outputs to a configured safe/fail-safe state (implementation-dependent, often the "substitute value" or last-known-safe configuration).
- Conversely, if the I/O Controller fails to receive expected input data from a device within the watchdog window, the connection is flagged as faulted and diagnostic alarms are raised.

### Configuration Considerations

1. **Set cycle time based on application responsiveness needs, not by default**: Overly aggressive cycle times increase network bandwidth consumption unnecessarily across all connected devices.
2. **Ensure switches support 802.1p priority queuing**: While RT frames do not require PROFINET-aware switches to function, having switches that honor priority tags materially improves determinism under mixed traffic load.
3. **Segregate RT traffic via VLANs where converging with heavy IT traffic**: Reduces the risk of switch buffer congestion from unrelated broadcast/multicast traffic affecting RT frame delivery.
4. **Use DCP-based device replacement features**: Facilitates rapid device swap-out in the field without requiring a PC-based engineering tool to manually reassign IP addresses.

### Conclusion

PROFINET RT achieves its determinism primarily by bypassing the standard IP stack for cyclic process data and relying on Layer 2 framing with 802.1p priority tagging, making it deployable on standard, unmodified Ethernet switch infrastructure. This distinguishes it from PROFINET IRT, which requires scheduled time-slicing and IRT-capable switch hardware for the tighter, sub-microsecond determinism needed in synchronized motion control applications.

**Related Topics**

- PROFINET IRT Isochronous Real-Time and Time-Slicing
- Discovery and Configuration Protocol (DCP) Mechanics
- PROFINET Alarm and Diagnostic Frame Handling
- PROFINET Watchdog Timing and Fail-Safe Output Behavior
- 802.1p Priority Tagging Interaction with PROFINET RT
- PROFINET Network Load Planning and Cycle Time Selection