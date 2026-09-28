## CAN Bus and CANopen in Industrial Automation


### Overview

CAN (Controller Area Network) is a robust, differential-signaling serial bus originally developed for automotive applications and now widely used in industrial automation and mobile robotics for connecting multiple distributed controllers over a single shared bus. CANopen is a higher-layer protocol built on top of raw CAN that standardizes device profiles, object addressing, and network management, turning CAN's low-level message-passing capability into an interoperable, multi-vendor device communication standard. This item builds on CAN bus's brief introduction under distributed computation across onboard processors, treating both the bus and its CANopen application layer in full depth.

### CAN Bus Electrical and Protocol Fundamentals

```mermaid
flowchart LR
    N1[Node 1] --- BUS["CAN_H / CAN_L differential pair"]
    N2[Node 2] --- BUS
    N3[Node 3] --- BUS
    N4[Node N] --- BUS
    BUS --- T1[Termination resistor 120Ω]
    BUS --- T2[Termination resistor 120Ω]
```

**Key Points**

- CAN uses a two-wire differential signaling pair (CAN_H, CAN_L), with all nodes connected to the same shared bus — differential signaling provides good noise immunity, a significant reason for CAN's popularity in electrically noisy automotive and industrial environments over single-ended alternatives
- The bus requires 120Ω termination resistors at each physical end of the bus (not at every node) — missing or incorrect termination is a common practical wiring fault producing reflections and unreliable communication, particularly noticeable at higher bus speeds or longer cable runs
- **Multi-master, broadcast bus**: every node can transmit, and every message is received by every other node on the bus (true broadcast, not addressed to a specific destination node) — filtering of relevant messages happens at each receiving node based on message identifier, not through any bus-level addressing/routing
- **Bitwise arbitration via dominant/recessive bits**: when multiple nodes attempt to transmit simultaneously, CAN's arbitration mechanism (based on the message identifier, where a lower numeric ID wins) allows the highest-priority message to proceed without any transmission being corrupted or needing retransmission-after-collision — a node whose bit loses arbitration simply stops transmitting and retries once the bus is free, making this a genuinely non-destructive, deterministic priority-based arbitration scheme rather than a collision-detection-and-backoff scheme like classic Ethernet
- **Message priority is baked into the identifier**: lower numeric CAN identifiers have higher bus priority by the arbitration mechanism itself, meaning message identifier assignment is a direct network-design decision about priority, not merely a naming/addressing convenience — this is a specific practical instance of the general fixed-priority scheduling concepts covered under task scheduling and priority assignment, applied at the network-message level rather than the CPU-task level

### CAN Frame Structure and Variants

**Key Points**

- **Standard CAN (CAN 2.0A)**: 11-bit identifier, up to 8 data bytes per frame
- **Extended CAN (CAN 2.0B)**: 29-bit identifier, also up to 8 data bytes, providing a larger identifier space for more complex networks with many distinct message types
- **CAN FD (Flexible Data-rate)**: extends the payload to up to 64 bytes per frame and allows a faster data-phase bit rate than the arbitration phase, substantially increasing effective throughput over classic CAN while retaining the same arbitration mechanism and largely backward-compatible bus electrical characteristics — increasingly common in newer industrial and automotive designs where classic CAN's 8-byte payload has become a practical limitation
- Classic CAN's maximum practical bus speed (1 Mbps) and small payload size are the two most common motivations cited for migrating to CAN FD in bandwidth-hungry applications, though classic CAN remains widely deployed and adequate for many lower-bandwidth control/status message use cases

### CANopen: Application Layer Over Raw CAN

Raw CAN defines only the electrical layer, bit-level framing, and arbitration — it says nothing about what a given message identifier or payload byte actually means. CANopen is the most widely adopted standardized application layer addressing this gap, defining device profiles, object addressing conventions, and network management services on top of raw CAN frames.

```mermaid
flowchart TD
    A[CANopen Stack] --> B[Application Layer: device profiles, object dictionary]
    A --> C[CANopen Communication Profile: PDO, SDO, NMT, heartbeat]
    A --> D[Raw CAN: frames, arbitration, electrical layer]
```

**Key Points**

- **Object Dictionary**: every CANopen device exposes its parameters, status, and commands as entries in a standardized object dictionary, addressed by a 16-bit index and 8-bit sub-index — this is the mechanism that lets a generic CANopen master interact with devices from different vendors using a common addressing scheme, provided both conform to the same device profile
- **Device profiles**: standardized specifications (e.g., CiA 402 for motion control devices) define what object dictionary entries a given device class must support and what they mean — a CiA 402-compliant motor drive from one vendor and another from a different vendor both expose comparable object dictionary entries for velocity, position, and status, enabling a degree of multi-vendor interoperability that a purely proprietary CAN-based protocol would not provide

### CANopen Communication Objects: PDO and SDO

```mermaid
flowchart LR
    A[CANopen Communication] --> B["PDO — Process Data Object"]
    A --> C["SDO — Service Data Object"]
    B --> B1["Fast, unconfirmed, fixed-mapping — for cyclic real-time data"]
    C --> C1["Slower, confirmed request/response — for configuration and diagnostics"]
```

**Key Points**

- **PDO (Process Data Object)**: used for time-critical, cyclic process data (e.g., a motor's current velocity, a sensor's latest reading) — PDOs are typically pre-configured to map directly to specific object dictionary entries, transmitted without a request/response handshake (broadcast-and-forget in the common case), minimizing per-message overhead for high-frequency control data
- **SDO (Service Data Object)**: used for configuration, parameter reading/writing, and diagnostics — SDOs follow an explicit request/response (confirmed) pattern, allowing arbitrary object dictionary entries to be read or written by index/sub-index, at the cost of higher per-transaction overhead and latency compared to PDO's pre-mapped, unconfirmed delivery
- This PDO/SDO split directly parallels the general distinction between latency-sensitive cyclic data and infrequent configuration/diagnostic traffic seen elsewhere in this domain (e.g., ROS2's topic/pub-sub model for cyclic sensor data versus its service model for on-demand request/response, introduced under services in ROS2) — CANopen's PDO maps conceptually to a topic-like publish pattern, and its SDO to a service-like request/response pattern, despite being defined independently and predating ROS2

### Network Management (NMT) and Heartbeat

**Key Points**

- **NMT (Network Management)**: a CANopen master (NMT master) can command individual nodes or the entire network through defined states (e.g., Pre-Operational, Operational, Stopped), providing a standardized way to bring up, reset, or halt CANopen devices in a coordinated fashion rather than relying on ad hoc, vendor-specific startup sequences
- **Heartbeat protocol**: each CANopen node periodically transmits a heartbeat message indicating its current NMT state; other nodes (commonly the NMT master) monitor for the absence of expected heartbeats within a configured timeout to detect a failed or disconnected node — this is the CANopen-standardized instance of the same heartbeat/liveness-monitoring principle introduced under distributed computation across onboard processors, here formalized as part of the protocol standard itself rather than left to a custom application-level mechanism
- **Node Guarding** is an older, largely superseded predecessor to the heartbeat mechanism, using a polling-based liveness check rather than heartbeat's simpler periodic broadcast — heartbeat is the more commonly recommended approach in current CANopen deployments

### CANopen in Motion Control: CiA 402

**Key Points**

- CiA 402 ("CANopen device profile for drives and motion control") standardizes the object dictionary entries and state machine for motor drives and similar motion-control devices, defining standard operation modes (profile position mode, profile velocity mode, homing mode, and others) that a compliant master can command using a common set of object dictionary writes regardless of the specific drive vendor
- This standardization is analogous in purpose, though distinct in mechanism, to `ros2_control`'s hardware interface abstraction (introduced under ROS2 middleware topics) — both aim to let higher-level software command motion-control hardware through a standard interface without needing vendor-specific code for each distinct physical drive, one at the CANopen protocol layer and the other at the ROS2 software abstraction layer
- A robotics system might bridge CiA 402 CANopen drives into a ROS2-based system via a `ros2_control` hardware interface plugin that translates `FollowJointTrajectory`-style commands into the corresponding CiA 402 PDO/SDO traffic — directly the same bridging pattern (deterministic fieldbus handling the innermost control loop, ROS2 handling supervisory coordination) discussed under lightweight and proprietary middleware alternatives

### CAN Bus Sizing and Bandwidth Considerations

**Example**

| Consideration | Classic CAN (up to 1 Mbps) | CAN FD |
| --- | --- | --- |
| Max payload per frame | 8 bytes | 64 bytes |
| Typical use case | Status/control messages, lower-rate sensor data | Higher-bandwidth telemetry, larger sensor payloads, more devices per bus |
| Backward compatibility | N/A | Requires CAN FD-capable transceivers on all nodes sharing the bus |
| Bus loading calculation | Sum of all messages' (arbitration + data + overhead) bits × transmission rate, must stay below available bus bandwidth with margin | Same principle, larger effective bandwidth budget due to faster data-phase rate and larger payload per frame |

**Key Points**

- Bus loading (the fraction of total available bus bandwidth consumed by all nodes' combined message traffic) must be calculated and kept with margin below 100% utilization — a CAN bus at or near saturation exhibits increasing message latency for lower-priority (higher-numeric-ID) messages specifically, since arbitration means lower-priority messages are the ones delayed under contention, directly connecting back to the priority-via-identifier-assignment point made above
- Adding devices or increasing message rates on an existing CAN network requires re-verifying this bus loading calculation rather than assuming headroom exists — a network designed with margin for its initial device set can become marginal or overloaded as a system grows, a common practical oversight in iteratively expanded industrial/robotics CAN deployments [Inference]

---

**Related Topics**

- CAN FD transceiver and controller compatibility requirements for mixed classic-CAN/CAN-FD networks
- CiA 402 motion control state machine and operation mode details for servo/motor drive integration
- `ros2_control` hardware interface bridging patterns for CANopen-based actuator hardware
- Bus loading and worst-case latency analysis for CAN networks under arbitration-based priority contention
- J1939 as an alternative, automotive/heavy-equipment-oriented higher-layer protocol built on CAN, distinct from CANopen's industrial/motion-control focus