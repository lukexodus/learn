## Device Level Ring Topology

### Overview

Device Level Ring (DLR) is ODVA's standardized network topology and protocol for EtherNet/IP that enables ring-based physical wiring with fast fault detection and recovery, analogous in purpose to PROFINET's Media Redundancy Protocol (MRP) but specified as an EtherNet/IP-native mechanism. DLR allows EtherNet/IP devices with embedded dual-port switch capability to be connected in a ring, providing network resilience against a single cable or node failure without requiring external ring-capable switching hardware at every node.

### Key Points

- **Ring Supervisor role**: One device in the ring is configured as the **Ring Supervisor**, responsible for actively managing the ring's operational state — under normal conditions, it blocks one of its own ports to prevent a network loop, and upon detecting a fault, it unblocks that port to restore connectivity through the alternate path.
- **Beacon-based fault detection**: The Ring Supervisor (in Beacon mode, the higher-performance DLR mode) sends periodic Beacon frames around the ring in both directions; if Beacon frames fail to return within an expected time window, a break is detected and the Supervisor reconfigures the ring topology (unblocking its backup port) to restore connectivity. A simpler Announce-based mode exists as an alternative with different timing characteristics. [Inference — exact recovery time figures and mode-specific timing behavior are DLR-implementation and device-specific; commonly cited industry figures for DLR beacon-mode recovery are in the low tens of milliseconds, but should be verified against the specific device/controller documentation in use.]
- **Ring Nodes**: All other devices in the ring, aside from the Ring Supervisor, act as **Ring Nodes** (sometimes called Ring Participants), which simply forward traffic around the ring via their embedded dual-port switch and respond to Supervisor management frames (e.g., relaying Beacon frames, reporting their own link status).
- **Embedded switch requirement**: DLR relies on devices having an embedded 2-port Ethernet switch (common in EtherNet/IP-capable drives, I/O blocks, and other field devices), similar to PROFINET's reliance on integrated switch ports for line/ring topologies — DLR does not require external managed switches within the ring itself, though a Ring Supervisor is often implemented in a switch or a controller with appropriate DLR support.
- **Backup Ring Supervisor**: DLR supports configuring a secondary device as a **Backup Supervisor**, which monitors the active Supervisor and can take over the supervisory role if the primary Supervisor fails, improving overall ring resilience beyond single-cable-fault tolerance.
- **Fault localization**: Because the Ring Supervisor tracks which specific link/port reported the fault, DLR provides diagnostic information identifying the approximate location of a ring break, assisting maintenance personnel in locating the physical fault without needing to inspect the entire ring.
- **Star-ring hybrid topologies**: DLR supports a "Ring within a network" concept where a DLR ring segment can connect to a broader star-topology network via the Ring Supervisor or a gateway device, allowing DLR to be used for a specific machine or cell-level segment within a larger, non-ring plant network.

### DLR Roles Summary

| Role | Function |
| --- | --- |
| Ring Supervisor (Active) | Blocks one port under normal operation; detects faults via Beacon/Announce frames; unblocks port upon fault detection to restore connectivity |
| Ring Supervisor (Backup) | Monitors active Supervisor; assumes supervisory role if active Supervisor fails |
| Ring Node | Forwards ring traffic via embedded switch; reports link status; relays Supervisor management frames |

### DLR Ring Operation

```mermaid
graph TD
    RS[Ring Supervisor<br/>One Port Actively Blocked] --> N1[Ring Node 1]
    N1 --> N2[Ring Node 2]
    N2 --> N3[Ring Node 3]
    N3 --> RS
    RS -.->|Blocked Path - Normal Operation| N3
```

### DLR Fault Detection and Recovery Sequence

```mermaid
graph LR
    A[Ring Supervisor sends Beacon frames<br/>both directions around ring] --> B{Beacon frames return within expected window?}
    B -->|Yes - Ring Intact| C[Maintain blocked port, continue monitoring]
    B -->|No - Fault Detected| D[Supervisor unblocks backup port]
    D --> E[Traffic reroutes through alternate path]
    E --> F[Supervisor identifies approximate fault location<br/>for diagnostics]
```

### DLR vs. PROFINET MRP Comparison

| Characteristic | DLR (EtherNet/IP) | MRP (PROFINET) |
| --- | --- | --- |
| Governing body | ODVA | PI (PROFIBUS & PROFINET International) |
| Standard basis | ODVA DLR specification | IEC 62439-2 |
| Manager role | Ring Supervisor (Active/Backup) | Media Redundancy Manager (MRM) |
| Fault detection method | Beacon (or Announce) frames | Periodic test frames |
| Fault localization | Supported (approximate break location) | Supported (implementation-dependent detail level) |

### Example: DLR Deployment on a Packaging Machine

1. **Identify DLR-capable devices**: Confirm drives, I/O blocks, and other field devices support embedded DLR switch functionality and the desired DLR role (Ring Node vs. Supervisor-capable).
2. **Designate the Ring Supervisor**: Typically assigned to a managed switch or a controller-adjacent device with sufficient processing capability, configured with Beacon mode for faster fault detection where supported.
3. **Optionally configure a Backup Supervisor**: For higher-availability requirements, a second capable device is configured as Backup Supervisor to guard against Supervisor failure itself.
4. **Wire devices in a physical ring**, connecting each device's two embedded switch ports sequentially and closing the loop back to the Ring Supervisor.
5. **Validate fault recovery**: During commissioning, a deliberate single-link disconnection test confirms the ring reconfigures and restores connectivity within the expected recovery window, and that fault diagnostics correctly identify the affected link. [Inference — specific validation/test procedures are commonly recommended practice but not universally standardized across vendors.]

### Conclusion

Device Level Ring provides EtherNet/IP networks with a standardized, ODVA-native ring redundancy mechanism analogous in purpose to PROFINET's MRP, enabling fast fault detection and recovery using devices' embedded switch capability without requiring external ring-aware switching infrastructure at every node. The Ring Supervisor/Backup Supervisor model and Beacon-based fault detection give DLR both resilience against single-point cable failures and diagnostic capability for locating the fault, making it a common choice for machine- and cell-level EtherNet/IP network segments requiring high availability.

**Related Topics**

- ODVA DLR Specification and Beacon vs. Announce Mode Details
- PROFINET Media Redundancy Protocol (MRP) Comparison
- Embedded Switch Requirements for Ring Topologies
- Backup Ring Supervisor Configuration and Failover Behavior
- Hybrid Star-Ring Network Design for EtherNet/IP
- Network Fault Diagnostics and Localization in Ring Topologies