## PROFINET IRT Isochronous Real-Time Communication

### Overview

PROFINET IRT (Isochronous Real-Time) is the highest-determinism communication mechanism within the PROFINET architecture, designed for applications requiring sub-microsecond jitter — most notably synchronized multi-axis motion control. Unlike PROFINET RT, which relies on priority-based frame handling on standard switches, IRT achieves its determinism through time-slicing (scheduled bandwidth reservation) and requires IRT-capable switch hardware embedded in each participating device.

### Key Points

- **Time-slotted bus cycle**: IRT divides each communication cycle into two windows — a **deterministic (red) phase**, reserved exclusively for scheduled IRT frames, and an **open (green) phase**, during which standard RT and TCP/IP traffic may be transmitted. This partitioning guarantees that IRT frames never contend with best-effort traffic for bandwidth during their reserved window.
- **Hardware dependency**: IRT requires switch ASICs with hardware-level support for scheduled frame forwarding (found in PROFINET-certified IRT switches and devices with integrated switch ports), because the precision required (typically sub-microsecond jitter) exceeds what software-based queuing on a general-purpose switch CPU can reliably achieve.
- **Clock synchronization**: All IRT-participating devices must maintain a shared, precisely synchronized clock, achieved via PTCP (Precision Transparent Clock Protocol), a PROFINET-specific synchronization mechanism conceptually related to IEEE 1588 PTP, ensuring all devices agree on when the deterministic phase begins and ends.
- **Topology-dependent scheduling**: Because IRT scheduling depends on precise knowledge of frame propagation and switching delay through each hop, the network topology must be fixed and known at configuration time — IRT requires an engineering tool to calculate and download a scheduling plan based on the exact physical topology (device order, cable lengths implicitly via propagation delay).
- **Line/ring topology prevalence**: IRT is most commonly deployed using line or ring topologies with devices containing integrated 2-port (or more) switches, allowing daisy-chaining without requiring a separate external switch at every device — this also simplifies the scheduling calculation compared to arbitrary star topologies.
- **Sync domains**: IRT devices operate within a defined **sync domain**, coordinated by a **Sync Master** (typically the I/O Controller or a designated device), with all IRT-participating devices in that domain (Sync Slaves) synchronized to the same time base.

### IRT Cycle Structure

```mermaid
graph TD
    A[PROFINET IRT Bus Cycle] --> B[Red Phase - Deterministic Window<br/>IRT Frames Only, Scheduled Time Slots]
    A --> C[Green Phase - Open Window<br/>RT and TCP/IP Traffic]
    B --> D[Guaranteed Sub-microsecond Jitter]
    C --> E[Best-Effort/Priority-Based Handling]
```

### Sync Domain and Topology Model

```mermaid
graph LR
    SM[Sync Master<br/>e.g., I-O Controller] -->|PTCP Sync| S1[Sync Slave 1<br/>Drive with Integrated Switch]
    S1 -->|PTCP Sync, Daisy-Chain| S2[Sync Slave 2<br/>Drive with Integrated Switch]
    S2 -->|PTCP Sync, Daisy-Chain| S3[Sync Slave 3<br/>Drive with Integrated Switch]
```

### IRT vs. RT Comparison

| Characteristic | PROFINET RT | PROFINET IRT |
| --- | --- | --- |
| Determinism mechanism | 802.1p priority queuing | Scheduled time-slicing (red/green phase) |
| Typical jitter | Low milliseconds | Sub-microsecond |
| Hardware requirement | Standard switches (802.1p support) | IRT-capable switch ASICs required |
| Topology flexibility | Flexible, standard switching topology | Fixed, pre-calculated topology (line/ring common) |
| Clock synchronization | Not required for basic RT | PTCP-synchronized sync domain required |
| Conformance Class | CC-A / CC-B | CC-C |
| Typical application | General factory I/O, standard automation | Synchronized multi-axis motion control |

### Example: Engineering Workflow for IRT Deployment

1. **Define physical topology in the engineering tool**: The exact device order and port connections must be specified (e.g., in TIA Portal for Siemens-based systems), since the scheduling calculation depends on precise propagation delay through each hop.
2. **Assign Sync Master and Sync Slave roles**: Typically the I/O Controller is the Sync Master; all IRT-participating I/O Devices are configured as Sync Slaves within the same sync domain.
3. **Configure the IRT send clock and cycle time**: Selected based on the fastest required update rate among synchronized axes (commonly sub-millisecond for tightly coupled motion applications).
4. **Download the calculated schedule to all IRT devices**: The engineering tool computes the red/green phase allocation and per-device time slots, which must be downloaded consistently to every device in the sync domain before the system can operate in IRT mode.
5. **Validate synchronization quality post-commissioning**: Diagnostic tools report achieved jitter/synchronization accuracy, which should be verified against the application's tolerance (e.g., for CNC-grade motion synchronization). [Inference — validation procedures and diagnostic tooling are vendor-specific.]

### Configuration Considerations

- **Topology changes require re-engineering**: Because the schedule is calculated against a specific physical topology, adding, removing, or reordering devices in an IRT sync domain requires recalculating and redownloading the schedule — unlike RT, which tolerates more topology flexibility.
- **Mixing IRT and RT/IT traffic on the same segment**: The green phase accommodates RT and TCP/IP traffic, but available green-phase bandwidth shrinks as more red-phase time is reserved for IRT frames, so IRT cycle time and reserved bandwidth should be sized to leave adequate room for diagnostic and engineering traffic.
- **Device selection**: Not all PROFINET devices support IRT (CC-C); device selection must explicitly confirm IRT/CC-C support rather than assuming general PROFINET compatibility implies IRT capability.

### Conclusion

PROFINET IRT extends the PROFINET architecture with scheduled, hardware-enforced time-slicing to achieve the sub-microsecond determinism required for synchronized motion control — a level of precision beyond what priority-based RT communication can guarantee. Its dependency on fixed topology, synchronized clocks (via PTCP), and IRT-capable switch hardware makes it a more engineering-intensive deployment than RT, reserved for applications where standard RT determinism is insufficient.

**Related Topics**

- PTCP (Precision Transparent Clock Protocol) Synchronization Mechanics
- PROFINET Conformance Class C Device Requirements
- Line and Ring Topology Design for IRT Networks
- PROFINET RT Real-Time Communication (Non-Isochronous Baseline)
- Motion Control Synchronization Accuracy Requirements
- Time-Sensitive Networking as a Convergence Path for IRT