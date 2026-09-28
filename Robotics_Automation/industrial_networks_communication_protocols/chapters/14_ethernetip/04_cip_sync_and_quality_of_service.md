## CIP Sync and Quality of Service

### Overview

CIP Sync and CIP QoS are ODVA-defined extensions to the base EtherNet/IP/CIP architecture that address, respectively, precision time synchronization across devices and traffic prioritization within converged networks. CIP Sync provides the timing foundation required for applications like CIP Motion (synchronized multi-axis control) and time-stamped data, while CIP QoS ensures implicit (cyclic I/O) traffic receives appropriate priority treatment when sharing switch infrastructure with other traffic types.

### Key Points

- **CIP Sync basis in IEEE 1588 PTP**: CIP Sync is built directly on IEEE 1588 Precision Time Protocol (PTP), rather than a CIP-proprietary synchronization mechanism, allowing EtherNet/IP devices to achieve sub-microsecond clock synchronization using an industry-standard timing protocol also used outside the CIP ecosystem.
- **Grandmaster clock election**: As with standard PTP, CIP Sync networks use the Best Master Clock Algorithm (BMCA) to automatically elect a **Grandmaster Clock** (the most accurate/preferred clock source in the network), with all other devices synchronizing as **Slave Clocks** to that reference.
- **Time-stamped data and synchronized events**: With CIP Sync established, devices can timestamp I/O data and events using a shared network time reference, enabling applications such as correlating sensor data across geographically distributed devices or coordinating precisely timed actions (e.g., synchronized valve firing) that would be difficult to achieve with cyclic data exchange timing alone.
- **CIP Motion dependency on CIP Sync**: CIP Motion, the EtherNet/IP mechanism for synchronized multi-axis servo motion control (functionally comparable in purpose to PROFINET IRT), relies on CIP Sync's precise time base to coordinate position/velocity commands across multiple drives with the tight timing correlation motion applications require.
- **CIP QoS object**: A CIP object that allows configuration of DSCP (Differentiated Services Code Point) values applied to different EtherNet/IP message types — implicit I/O messages, explicit messages, and CIP Sync (PTP event) messages — enabling network infrastructure supporting DiffServ to apply appropriate queuing priority to each.
- **DSCP-based prioritization rather than solely 802.1p**: Because EtherNet/IP traffic is entirely IP-based (unlike PROFINET RT's non-IP frames), its native prioritization mechanism is DSCP marking at the IP layer, which can additionally be mapped to 802.1p at the Ethernet layer by switches for Layer 2 queue prioritization — giving EtherNet/IP QoS applicability across both Layer 2 switched segments and Layer 3 routed boundaries.
- **PTP message types relevant to CIP Sync**: Sync, Follow_Up, Delay_Req, and Delay_Resp messages (standard PTP message types) are exchanged between Grandmaster and Slave clocks to measure and correct for network propagation delay, ensuring synchronization accuracy accounts for actual path latency rather than assuming symmetric, zero-delay links.

### CIP Sync and CIP QoS Relationship to Base EtherNet/IP

```mermaid
graph TD
    A[Base EtherNet/IP - CIP over TCP/UDP/IP] --> B[CIP Sync<br/>IEEE 1588 PTP-based Time Synchronization]
    A --> C[CIP QoS<br/>DSCP/802.1p Traffic Prioritization]
    B --> D[CIP Motion<br/>Synchronized Multi-Axis Control]
    B --> E[Time-Stamped I-O Data and Events]
    C --> F[Prioritized Implicit Messaging<br/>Under Network Load]
```

### PTP Grandmaster Election and Sync Flow

```mermaid
graph LR
    A[Devices Exchange PTP Announce Messages] --> B[Best Master Clock Algorithm<br/>Elects Grandmaster]
    B --> C[Grandmaster sends Sync/Follow_Up]
    C --> D[Slave Clocks Measure Offset]
    D --> E[Slave Clocks Send Delay_Req]
    E --> F[Grandmaster Responds Delay_Resp]
    F --> G[Slave Clocks Correct for Path Delay<br/>Achieve Synchronized Time Base]
```

### Recommended DSCP Mapping for CIP Traffic

| CIP Traffic Type | Recommended DSCP Priority Tier | Rationale |
| --- | --- | --- |
| CIP Sync (PTP event messages) | Highest | Timing accuracy directly depends on minimal, consistent latency |
| Implicit I/O messaging (urgent) | High | Time-critical cyclic control data |
| Implicit I/O messaging (scheduled) | Medium-High | Cyclic data, somewhat less time-sensitive |
| Explicit messaging | Medium | Configuration/diagnostics, tolerant of some delay |
| General/best-effort IP traffic | Low | Non-time-critical background traffic |

Specific DSCP value assignments should follow ODVA's published CIP QoS recommendations and be coordinated with overall network DiffServ policy. [Inference — the tiering shown is representative of general CIP QoS design intent; exact recommended DSCP numeric values should be verified against the current ODVA CIP QoS specification.]

### Example: Deploying CIP Sync for Synchronized Motion

1. **Confirm all participating drives and the controller support CIP Sync/CIP Motion**, since not all EtherNet/IP devices implement these optional CIP extensions.
2. **Designate or allow automatic election of the Grandmaster Clock**, typically the controller or a dedicated time source, ensuring the network's PTP configuration (e.g., boundary clock behavior on switches, if applicable) supports accurate propagation delay measurement.
3. **Verify switch PTP transparency or boundary clock support**: Standard switches without PTP awareness introduce variable queuing delay that can degrade synchronization accuracy; PTP-aware ("transparent clock" or "boundary clock") switches correct for this, improving achievable synchronization precision. [Inference — the degree of synchronization degradation from non-PTP-aware switches is topology and switch-model dependent.]
4. **Configure CIP Motion connections** between the controller and drives, which then use the established CIP Sync time base to coordinate multi-axis position/velocity commands.
5. **Apply CIP QoS DSCP marking** to ensure PTP and motion-critical implicit messaging receive appropriate priority across any shared network segments.

### Conclusion

CIP Sync extends EtherNet/IP with IEEE 1588 PTP-based precision timing, forming the foundation for CIP Motion and other time-correlated applications, while CIP QoS provides the DSCP/802.1p-based traffic prioritization framework needed to protect time-critical CIP traffic when sharing network infrastructure with less time-sensitive data. Together, these extensions allow EtherNet/IP — architecturally built entirely on standard IP transport — to achieve determinism and synchronization capability comparable in application scope to protocols like PROFINET IRT, while remaining grounded in standard, widely supported networking protocols (PTP, DiffServ).

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) Fundamentals
- CIP Motion Architecture and Multi-Axis Coordination
- PTP Transparent Clock and Boundary Clock Switch Behavior
- DiffServ (DSCP) Marking Strategy for Converged Industrial Networks
- Best Master Clock Algorithm (BMCA) Mechanics
- Time-Sensitive Networking as a Future Convergence Layer for CIP Sync