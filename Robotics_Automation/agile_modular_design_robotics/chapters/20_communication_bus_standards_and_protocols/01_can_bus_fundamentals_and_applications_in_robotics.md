## CAN Bus Fundamentals and Applications in Robotics


### Overview

Controller Area Network (CAN) is a multi-master, message-based serial communication protocol originally developed for automotive applications and now widely adopted in robotics for its noise immunity, deterministic arbitration, and multi-drop topology. In modular robotic systems, CAN is a common choice for connecting distributed subsystems — motor controllers, sensor nodes, battery management systems, and compute modules — over a shared two-wire bus that tolerates electrically noisy environments such as those near motor drivers and high-current switching.

### Physical Layer Fundamentals

**Key Points**

- CAN uses a differential pair, commonly labeled CAN_H and CAN_L, with signals defined relative to each other rather than to ground, giving strong common-mode noise rejection.
- The bus is terminated at each physical end with a 120 Ω resistor, giving a parallel differential termination impedance of 60 Ω, matched to the nominal characteristic impedance of standard twisted-pair CAN cable (~120 Ω).
- Two logical states: **dominant** (0) is actively driven, with CAN_H pulled toward ~3.5V and CAN_L toward ~1.5V (differential ≈ 2V); **recessive** (1) is passive, with both lines resting near 2.5V (differential ≈ 0V).
- Because dominant always wins over recessive when driven simultaneously, the bus behaves as a wired-AND for arbitration purposes.

#### Bit Rate vs. Bus Length

Classical CAN (CAN 2.0) supports bit rates up to 1 Mbit/s, but achievable bit rate is constrained by bus length due to signal propagation delay — every node must be able to sample a bit only after it has propagated to the farthest node and any response has propagated back, which bounds the usable bit time.

| Bit Rate | Typical Max Bus Length |
| --- | --- |
| 1 Mbit/s | ~40 m |
| 500 kbit/s | ~100 m |
| 250 kbit/s | ~250 m |
| 125 kbit/s | ~500 m |

**[Unverified]** These figures are commonly cited industry rule-of-thumb values; actual achievable length depends on cable capacitance, node input capacitance, and transceiver propagation delay, and should be verified against the specific transceiver datasheet and cable spec for a given robot's wiring harness.

### Frame Structure

A standard CAN 2.0A data frame consists of:

```mermaid
flowchart LR
    A[SOF 1 bit] --> B[Arbitration ID 11 bits]
    B --> C[RTR 1 bit]
    C --> D[Control Field 6 bits]
    D --> E[Data 0-8 bytes]
    E --> F[CRC 15 bits + delimiter]
    F --> G[ACK slot + delimiter]
    G --> H[EOF 7 bits]
```

- **SOF (Start of Frame):** A single dominant bit signaling the start of a transmission, used by receivers to synchronize.
- **Arbitration ID:** 11 bits for standard (CAN 2.0A) or 29 bits for extended (CAN 2.0B) frames; lower numerical ID value has higher bus priority.
- **RTR (Remote Transmission Request):** Distinguishes a data frame from a remote frame requesting data.
- **Control Field:** Includes the Data Length Code (DLC), specifying how many data bytes follow (0–8 for classical CAN).
- **Data Field:** Up to 8 bytes of payload for classical CAN (up to 64 bytes for CAN FD).
- **CRC Field:** 15-bit cyclic redundancy check plus a recessive delimiter bit, used by every receiver to validate frame integrity.
- **ACK Slot:** The transmitting node sends this bit recessive; any receiving node that correctly received the frame drives it dominant, providing frame-level acknowledgment without addressing a specific receiver.
- **EOF:** Seven recessive bits marking the end of the frame.

### Bitwise Arbitration

CAN's defining mechanism is non-destructive bitwise arbitration. When multiple nodes begin transmitting simultaneously, each node monitors the bus while transmitting its arbitration ID bit by bit. If a node transmits recessive (1) but observes dominant (0) on the bus, it detects that a higher-priority node is transmitting and immediately backs off, becoming a receiver for that frame without corrupting it or requiring retransmission from the winning node.

**Example**

Node A transmits ID `0100...`, Node B transmits ID `0101...`. Both transmit identically until the 4th bit: Node A sends 0 (dominant), Node B sends 1 (recessive). Node B reads back a dominant bus level, recognizes it lost arbitration, and stops transmitting immediately — Node A continues uninterrupted. Because lower binary ID value wins, careful ID assignment doubles as a priority scheme: safety-critical or time-critical messages (e.g., emergency stop, closed-loop motor current commands) should be assigned low ID numbers.

### Error Handling

CAN has one of the most robust built-in error detection systems among common industrial buses:

- **Bit monitoring:** every transmitter reads back the bus and compares to what it sent (except during arbitration, where this is expected to differ).
- **Bit stuffing:** after five consecutive identical bits, a complementary stuff bit is inserted, both for clock synchronization and error detection.
- **CRC check:** every receiver validates the 15-bit CRC.
- **Form check:** validates that fixed-format fields (CRC delimiter, ACK delimiter, EOF) contain the expected fixed bit pattern.
- **ACK check:** the transmitter verifies at least one receiver acknowledged the frame.

Each node maintains Transmit Error Count (TEC) and Receive Error Count (REC) values that increment on detected errors and decrement on successful transmissions/receptions. A node transitions through three states based on these counters:

$$\text{Error-Active} \xrightarrow{TEC/REC > 127} \text{Error-Passive} \xrightarrow{TEC > 255} \text{Bus-Off}$$

A **Bus-Off** node disconnects itself from the bus entirely, preventing a malfunctioning node from continuously disrupting bus traffic — a deliberate fault-containment design decision relevant to robotics, where a single faulty sensor node should not be able to take down communication for the entire robot.

### CAN FD (Flexible Data Rate)

CAN FD extends classical CAN with two key improvements relevant to modern robotics:

- Data payload increased from 8 bytes to up to 64 bytes per frame, reducing overhead for larger telemetry or command packets (e.g., multi-axis joint commands).
- A higher bit rate is permitted for the data phase (commonly up to 5–8 Mbit/s) after arbitration completes at the standard rate, since bit-stuffing/arbitration timing constraints are relaxed once a single node has won the bus.

**[Inference]** CAN FD is increasingly favored in newer robotic platforms needing higher throughput per message (e.g., streaming multiple sensor channels or richer diagnostic data), but it requires all nodes on the bus to use CAN FD–capable transceivers and controllers; a mixed classical-CAN/CAN-FD bus requires careful configuration since classical-CAN-only nodes cannot decode CAN FD frames' extended payload.

### Robotics-Specific Application Patterns

#### Distributed Motor Control

**Key Points**

- CAN is the dominant bus for connecting multiple brushless motor controllers (e.g., in a quadruped or manipulator arm) to a central compute unit, since each joint controller can independently report position/velocity/current telemetry and accept torque/velocity commands on its own arbitration ID.
- Common in platforms following the "smart actuator" architecture, where each joint module has its own local microcontroller running current-loop control and communicates high-level setpoints over CAN rather than raw PWM signals — this reduces the wiring complexity across articulated joints, since only a 2-wire bus (plus power) needs to cross each joint rather than dedicated PWM/encoder lines per motor.

#### Higher-Layer Protocols on CAN

Raw CAN only defines the frame format and arbitration; robotics systems typically layer a higher-level protocol on top to define message semantics, node addressing, and network management:

| Protocol | Common Use |
| --- | --- |
| CANopen | Industrial automation, many off-the-shelf motor drivers |
| DroneCAN / UAVCAN (now Cyphal) | UAV and robotics-focused distributed systems |
| J1939 | Heavy vehicle/mobile machinery, some outdoor robotics |
| Proprietary framing | Many in-house robotics platforms define custom ID/payload schemas |

**[Unverified]** Which higher-layer protocol is "standard" varies significantly by robotics subdomain and vendor ecosystem; a given commercial motor controller's documentation should be consulted directly rather than assuming CANopen or UAVCAN compatibility by default.

#### Termination and Topology in Robot Wiring

- A robot's CAN bus should be wired as a linear "trunk and stub" topology as closely as possible, with the two termination resistors at the physical ends of the trunk; long stubs (branch cables off the main trunk to reach a specific joint or sensor) should be kept short, since a stub acts as an unterminated transmission line stub that causes reflections at high bit rates.
- In an articulated robot, CAN bus continuity across rotating or sliding joints is a common integration challenge; slip rings or flex cables must be qualified for the bus's electrical characteristics, and adding a repeater/isolator IC at a joint crossing is a common mitigation for long-term reliability. **[Inference]** — repeater placement decisions are project-specific and should be validated against the physical joint design and expected duty cycle.

### Illustration: CAN Bus Topology in a Modular Robot (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">CAN Bus Trunk-and-Stub Topology (svg_diagram)</text>
<line x1="60" y1="120" x2="640" y2="120" stroke="black" stroke-width="3" />
<rect x="40" y="110" width="12" height="20" fill="black" />
<text x="46" y="145" text-anchor="middle" font-size="9">120Ω</text>
<rect x="648" y="110" width="12" height="20" fill="black" />
<text x="654" y="145" text-anchor="middle" font-size="9">120Ω</text>
<line x1="150" y1="120" x2="150" y2="70" stroke="black" stroke-width="2" />
<rect x="110" y="30" width="80" height="40" fill="none" stroke="black" />
<text x="150" y="55" text-anchor="middle" font-size="10">Compute Module</text>
<line x1="280" y1="120" x2="280" y2="70" stroke="black" stroke-width="2" />
<rect x="240" y="30" width="80" height="40" fill="none" stroke="black" />
<text x="280" y="55" text-anchor="middle" font-size="10">Joint 1 Driver</text>
<line x1="410" y1="120" x2="410" y2="70" stroke="black" stroke-width="2" />
<rect x="370" y="30" width="80" height="40" fill="none" stroke="black" />
<text x="410" y="55" text-anchor="middle" font-size="10">Joint 2 Driver</text>
<line x1="540" y1="120" x2="540" y2="70" stroke="black" stroke-width="2" />
<rect x="500" y="30" width="80" height="40" fill="none" stroke="black" />
<text x="540" y="55" text-anchor="middle" font-size="10">Battery Mgmt</text>
<line x1="280" y1="120" x2="280" y2="170" stroke="red" stroke-width="2" stroke-dasharray="4,2" />
<text x="330" y="185" text-anchor="middle" font-size="9" fill="red">Long stub (avoid) —</text>
<text x="330" y="197" text-anchor="middle" font-size="9" fill="red">causes reflections</text>
</svg>

### Diagnostic Considerations

- Bus-Off events, high error counts, or ACK failures observed via a CAN analyzer often indicate a physical-layer problem (bad termination, damaged cable, ground offset between modules) rather than a software/protocol problem, and should be diagnosed at the physical layer first.
- Split termination (using two 60 Ω resistors with a capacitor to ground at their midpoint) is sometimes used instead of a single 120 Ω resistor to improve common-mode noise rejection at the termination points — a technique worth considering in electrically noisy robotic environments with nearby motor switching.

**Related Topics**

- CANopen and UAVCAN/Cyphal protocol stacks for standardized robotic node communication
- CAN transceiver selection and galvanic isolation techniques
- Higher-speed alternatives (EtherCAT, RS-485/Modbus) and their tradeoffs versus CAN
- Distributed motor control architectures using smart actuator nodes
- Bus fault diagnosis using CAN analyzers and oscilloscope differential probing