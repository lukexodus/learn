## SERCOS III Architecture for Motion Control

### Overview

SERCOS III (Serial Realtime Communication System, generation III) is a real-time industrial Ethernet protocol developed by the SERCOS International (SI) user organization, purpose-built for high-performance motion control applications. It is the Ethernet-based evolution of the original SERCOS (fiber-optic ring) and SERCOS II standards, retaining their deterministic, hard real-time motion synchronization heritage while adopting standard Ethernet as the physical transport. SERCOS III is standardized under IEC 61491 and IEC 61158/61784 (as a real-time Ethernet profile).

SERCOS III uses a **summation frame** approach combined with **time-slot-based cyclic communication**, similar in spirit to other deterministic industrial Ethernet protocols, but with design choices specifically optimized for tightly synchronized multi-axis servo drive coordination.

### Key Points

- **Master-Slave architecture**: A single Master (typically a motion/CNC controller) coordinates communication with multiple Slaves (servo drives, I/O devices, encoders).
- **Ring topology with redundancy**: SERCOS III's default topology is a ring, providing built-in cable-break redundancy — if the ring breaks, communication automatically reroutes without loss of the cycle, unlike a simple line topology.
- **Two independent real-time channels**: SERCOS III can carry two logically separate real-time communication channels within the same physical cabling, allowing, e.g., isolated segments or redundant paths.
- **Cross-communication (CC)**: Slaves can exchange data directly with each other within the cycle without round-tripping through the Master, useful for coordinated axis-to-axis synchronization (e.g., electronic gearing/camming).
- **Sub-microsecond synchronization jitter**: SERCOS III is designed for extremely tight synchronization accuracy required in multi-axis servo/motion applications.

### Communication Cycle Structure

Each SERCOS III communication cycle is divided into defined phases:

**1. Master Sync Telegram (MST)**

A broadcast frame from the Master establishing the common time base for the cycle, analogous in purpose to EtherCAT's Distributed Clock sync or POWERLINK's SoC.

**2. Master Data Telegram (MDT)**

Contains command/setpoint data addressed to all slaves in the cycle (e.g., target position/velocity/torque commands for each axis), transmitted once and read by each slave as it passes through (in ring topology, each slave processes the frame on-the-fly, similar to EtherCAT's approach, rather than being individually polled).

**3. Slave Telegrams / Drive Telegrams (AT / Answer Telegram / Drive Telegram)**

Slaves insert their real-time response data (actual position, status, diagnostics) into a designated telegram as it passes through the ring, which continues on to the Master and/or other slaves depending on configuration.

**4. UC Phase (Unscheduled/Asynchronous Channel)**

The remaining cycle time is used for non-real-time, IP-based traffic (configuration, parameterization, diagnostics via standard TCP/UDP), coexisting with the real-time telegrams within the same overall cycle — this is sometimes referred to as the "UC channel" (Unscheduled Channel) in SERCOS III literature.

```mermaid
flowchart TD
    A["MST: Master Sync Telegram (time base broadcast)"] --> B["MDT: Master Data Telegram (setpoints to all slaves)"]
    B --> C["Slave/Drive Telegrams (AT) - actual values inserted on-the-fly"]
    C --> D["Cross-Communication (CC) - direct slave-to-slave data if configured"]
    D --> E["UC Phase: Unscheduled/Asynchronous IP Traffic"]
    E --> A
```

### Ring Topology and Redundancy

SERCOS III's default physical architecture is a **ring**: the Master's two Ethernet ports connect to the first and last slave, with slaves daisy-chained in between via their own dual ports. Frames circulate through the ring; each slave forwards the frame after extracting/inserting its data (on-the-fly processing, comparable in mechanism to EtherCAT's approach but layered on SERCOS-specific telegram types).

- **Normal operation**: The ring operates as two logical line segments from the Master's perspective, providing full-duplex-equivalent throughput.
- **Cable break**: If a break occurs anywhere in the ring, the Master detects the discontinuity and reconfigures communication to route around the break, maintaining connectivity to all remaining reachable slaves without dropping the cycle — this is a key differentiator for machines where communication reliability is critical (e.g., large multi-axis machine tools).

```mermaid
flowchart LR
    M["Master (svg_diagram)"] -->|Port A| S1["Slave 1"]
    S1 --> S2["Slave 2"]
    S2 --> S3["Slave 3"]
    S3 -->|Port B| M
```

### Cross-Communication (CC)

Cross-Communication allows slave devices to exchange real-time data with each other directly during the cycle, without requiring the data to pass through the Master first. This is particularly relevant for motion control applications involving coordinated axes — e.g., an electronic camming/gearing application where a follower axis needs a leader axis's position data with minimal latency. Because SERCOS III processes telegrams on-the-fly as they traverse the ring, CC data becomes available to downstream slaves within the same cycle pass, reducing coordination latency compared to a strict master-mediated round trip.

### Timing and Determinism

- Minimum cycle times for SERCOS III are commonly cited in the range of tens of microseconds up to low hundreds of microseconds for tightly-coupled multi-axis systems, though [Inference] exact achievable cycle time depends on the number of slaves, telegram payload size, and specific master/slave hardware implementation, so this should be treated as an order-of-magnitude expectation rather than a guaranteed figure.
- Synchronization jitter between axes is engineered to be extremely low (commonly cited at well under 1 microsecond in vendor documentation for compliant hardware), which is the primary design justification for SERCOS III in high-precision synchronized motion (e.g., CNC interpolation across multiple axes, printing/converting applications requiring tight registration).

### Application Layer: SERCOS Drive Profile

SERCOS III's application layer is built around the **SERCOS drive profile** (and general device profile concepts), historically influential in the definition of drive-related object models later adopted or paralleled by other fieldbus ecosystems (e.g., concepts overlapping with CiA 402 in the CANopen/POWERLINK/EtherCAT-CoE world). Key elements include:

- **IDN (Identification Number)**: SERCOS's parameter addressing scheme, analogous in role to CANopen's Object Dictionary index/sub-index, used to access drive parameters, configuration data, and diagnostic information.
- **Service Channel**: Used for acyclic parameter access (reading/writing IDNs) separate from the real-time cyclic motion data channel.
- **Real-time data**: Position, velocity, torque/current command and actual-value data mapped into the cyclic MDT/AT telegrams according to the configured operating mode.

### Safety: CIP Safety on SERCOS / SERCOS Safety

SERCOS III supports integration with safety protocols for safety-relevant motion functions (e.g., Safe Torque Off, Safely Limited Speed) via safety extensions compatible with the black-channel principle used across industrial Ethernet safety protocols — safety data is tunneled within the standard cyclic telegrams, verified end-to-end between safety-capable endpoints independent of the underlying transport's inherent reliability, following the same general design philosophy as FSoE (EtherCAT) and PROFIsafe (PROFINET).

### Example: Typical SERCOS III Cycle Configuration for a 6-Axis System

```text
Cycle Time: 250 µs
  MST: ~2 µs (broadcast)
  MDT: ~15 µs (setpoints for 6 axes)
  AT (aggregate slave responses): ~15 µs (actual values from 6 axes)
  Cross-Communication window: ~10 µs (if configured for electronic gearing)
  UC Phase (async/IP traffic): remaining budget (~200+ µs)
```

[Inference] This configuration is illustrative of typical proportions in a motion-control-oriented cycle; actual timing budgets must be derived from the specific master/drive vendor's engineering tools and validated against the application's required synchronization accuracy.

### Comparison with Other Real-Time Ethernet Protocols

| Aspect | SERCOS III | EtherCAT | POWERLINK |
| --- | --- | --- | --- |
| Default topology | Ring (built-in redundancy) | Line/tree (switch-based) | Hub-based star/tree |
| Frame processing | On-the-fly (ring) | On-the-fly (line) | Poll/response (SCNM) |
| Origin/heritage | SERCOS (fiber-optic motion bus) | Beckhoff-originated automation bus | B&R-originated, CANopen-based |
| Primary application focus | High-precision multi-axis motion/CNC | General automation + motion | General automation, CANopen migration |
| Cross-device data exchange | Cross-Communication (CC) | Distributed Clocks + mailbox | Cross-traffic (profile-dependent) |

### Conclusion

SERCOS III delivers deterministic, sub-microsecond-jitter real-time communication purpose-built for demanding multi-axis motion control, using a ring topology with inherent cable-break redundancy and on-the-fly telegram processing via Master Sync Telegrams, Master Data Telegrams, and slave-inserted response data. Its Cross-Communication feature and SERCOS drive profile heritage make it particularly well suited to CNC and coordinated-axis applications where tight synchronization and communication reliability are primary design drivers, distinguishing it from more general-purpose real-time Ethernet protocols.

**Related Topics**

- SERCOS drive profile and IDN parameter addressing
- Ring topology redundancy mechanisms across industrial Ethernet protocols
- Electronic gearing/camming using Cross-Communication
- SERCOS safety extensions and black-channel safety architecture
- Comparison of on-the-fly frame processing vs. poll-response protocols
- Multi-axis CNC interpolation timing requirements