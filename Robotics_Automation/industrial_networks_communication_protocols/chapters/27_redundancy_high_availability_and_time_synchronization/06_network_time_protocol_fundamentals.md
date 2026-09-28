## Network Time Protocol Fundamentals


### Overview

Network Time Protocol (NTP) is a widely deployed protocol for synchronizing clocks across a network, standardized originally in RFC 958 and refined through subsequent RFCs (most recently RFC 5905 for NTPv4). In industrial networks, accurate and consistent timekeeping underpins alarm sequencing, event log correlation across multiple systems, historian data alignment, and forensic analysis after an incident. While NTP's millisecond-level accuracy is insufficient for the sub-microsecond synchronization some motion control and protection applications require (addressed instead by IEEE 1588 Precision Time Protocol), it remains the standard mechanism for general-purpose timekeeping across IT and OT systems alike.

### Why Time Synchronization Matters in Industrial Networks

**Key Points**

- **Alarm and event sequencing**: when an incident occurs across multiple devices (PLCs, RTUs, historians), accurately ordered timestamps are essential to reconstruct the actual sequence of events—without synchronized clocks, the recorded order of alarms may not reflect what actually happened.
- **Data historian alignment**: process data collected from multiple sources (PLCs, sensors, SCADA) must share a consistent time base for trend analysis, batch reporting, and regulatory record-keeping to be meaningful.
- **Log correlation for security and troubleshooting**: correlating firewall logs, switch logs, and device logs during an incident investigation depends on consistent timestamps across all sources; unsynchronized clocks can make root-cause analysis significantly more difficult.
- **Certificate validity checks**: modern industrial devices increasingly use digital certificates for authentication (e.g., in OPC UA or secure remote access); certificate validity checking depends on the device having a reasonably accurate clock.

### NTP Architecture: Stratum Hierarchy

**Key Points**

NTP organizes time sources into a hierarchy of "strata," reflecting distance from an authoritative reference clock:

| Stratum | Description |
| --- | --- |
| Stratum 0 | Reference clocks themselves (GPS receivers, atomic clocks, radio time signals)—not directly network-addressable |
| Stratum 1 | Servers directly synchronized to a Stratum 0 device; considered highly accurate primary time sources |
| Stratum 2 | Servers that synchronize from Stratum 1 servers |
| Stratum 3+ | Further servers down the hierarchy, each synchronizing from the stratum above; accuracy degrades slightly at each additional hop |

```mermaid
flowchart TD
    S0[Stratum 0 - GPS/Atomic Reference Clock] --> S1[Stratum 1 - NTP Server]
    S1 --> S2A[Stratum 2 - Plant NTP Server A]
    S1 --> S2B[Stratum 2 - Plant NTP Server B]
    S2A --> S3A[Stratum 3 - PLCs, Switches, Historians]
    S2B --> S3B[Stratum 3 - PLCs, Switches, Historians]
```

### NTP Operation

**Key Points**

- **Client-server polling**: an NTP client periodically sends a request to its configured server(s) and calculates the round-trip delay and offset based on four timestamps recorded during the exchange (client transmit, server receive, server transmit, client receive).
- **Offset and delay calculation**: NTP's algorithm assumes symmetric network delay in both directions to estimate the true time offset between client and server; asymmetric network paths introduce error into this estimate. [Inference] The magnitude of error depends on the actual asymmetry present on the specific network path.
- **Clock discipline**: rather than abruptly jumping the local clock to match the server (which could cause backward time jumps and disrupt time-dependent logic), NTP typically uses a gradual "slewing" adjustment, incrementally speeding up or slowing down the local clock until it converges with the reference time.
- **Multiple server polling and selection algorithm**: NTP clients are commonly configured with multiple servers and use a selection/combining algorithm to detect and discard outliers (a server reporting significantly divergent time, termed a "falseticker") while combining agreement from the remaining sources.

### NTP Message Format and Ports

**Key Points**

- NTP operates over UDP port 123.
- Standard NTP packets include fields for stratum, precision, root delay, root dispersion, reference identifier, and the four timestamps used in offset calculation, all defined in RFC 5905.
- NTPv4 introduced improvements over NTPv3 including better algorithms for clock discipline and support for both IPv4 and IPv6, though NTPv3 remains present in some legacy industrial devices.

### NTP Deployment Architecture in Industrial Networks

**Key Points**

- **Local stratum 1 reference**: many industrial sites deploy their own on-site GPS-disciplined Stratum 1 NTP server (or a redundant pair) rather than relying solely on external internet-based time sources, both for reliability (no dependency on external connectivity) and to avoid introducing an external network dependency into the OT environment.
- **Redundant NTP servers**: best practice is to configure at least two independent NTP server sources for client devices, allowing the client's selection algorithm to detect a faulty source and continue operating from the remaining valid reference.
- **NTP and network segmentation**: since NTP servers often need to reach devices across multiple network segments (control network, DMZ, business network), firewall rules permitting UDP 123 traffic in the appropriate direction(s) must be deliberately configured as part of the network's segmentation design, consistent with the site's Industrial DMZ architecture.
- **Avoiding direct internet NTP access from OT devices**: for security reasons, OT devices are typically not permitted direct outbound access to public internet NTP pools; instead, a site's own internal NTP server(s) synchronize from external sources (or GPS) and redistribute time internally, keeping OT devices isolated from direct internet dependency.

```mermaid
flowchart LR
    GPS[GPS Receiver] --> NTP1[Site NTP Server - Primary]
    GPS -.-> NTP2[Site NTP Server - Backup]
    NTP1 --> SW[Control Network Switches/PLCs]
    NTP2 --> SW
    NTP1 --> HIST[Historian/SCADA Servers]
```

### NTP Accuracy and Limitations

**Key Points**

- Typical NTP accuracy over a local area network is commonly cited in the low-millisecond range, and can be sub-millisecond under favorable conditions (low-latency, low-jitter network paths); accuracy degrades with increased network latency, jitter, and asymmetric routing. [Inference] Actual achieved accuracy depends heavily on the specific network path characteristics between client and server.
- This level of accuracy is generally adequate for alarm sequencing, historian timestamping, and log correlation, but is insufficient for applications requiring microsecond or sub-microsecond synchronization, such as high-speed sequence-of-events recording in protection relays or synchronized motion control across multiple axes—these applications require IEEE 1588 Precision Time Protocol instead.
- NTP's accuracy can also be affected by asymmetric network paths (where the delay differs meaningfully between the outbound and return direction), since NTP's core algorithm assumes symmetric delay; this is a known limitation addressed with varying degrees of success by more advanced configurations and algorithm refinements. [Inference]

### Security Considerations

**Key Points**

- **NTP authentication**: NTP supports symmetric key authentication (and, in newer implementations, Network Time Security per RFC 8915) to allow a client to verify that time updates are genuinely coming from a trusted server rather than a spoofed source; unauthenticated NTP is vulnerable to time-spoofing attacks that could disrupt log correlation or certificate validation.
- **NTP as an attack vector**: historically, NTP servers configured as open, unrestricted responders have been exploited in amplification-based denial-of-service attacks against third parties; industrial NTP server configurations should restrict which clients/networks are permitted to query them.
- **Firmware and protocol version currency**: as with any protocol implementation, keeping NTP server/client software current addresses known vulnerabilities that have been identified in various NTP implementations over time.

### Common Pitfalls

- Allowing OT devices direct internet access for NTP synchronization, introducing an unnecessary external dependency and security exposure into the control network.
- Configuring only a single NTP server source, leaving no fallback if that source becomes unavailable or begins reporting inaccurate time.
- Overlooking firewall rules for UDP port 123 when segmenting networks, resulting in devices silently failing to synchronize and gradually drifting out of alignment with the rest of the plant.
- Assuming NTP's accuracy is sufficient for applications that actually require IEEE 1588 PTP-level precision, leading to incorrectly sequenced high-speed event records.
- Neglecting NTP authentication, leaving the time synchronization infrastructure vulnerable to spoofing that could undermine log correlation integrity during a security investigation.

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) for Industrial Networks
- Industrial DMZ (IDMZ) Architecture and Firewall Rule Design
- Log Correlation and Security Event Management for OT Networks
- GPS-Disciplined Time Sources and Stratum 1 Reference Design
- Network Documentation and As-Built Standards
- Cybersecurity Considerations for Time Synchronization Infrastructure