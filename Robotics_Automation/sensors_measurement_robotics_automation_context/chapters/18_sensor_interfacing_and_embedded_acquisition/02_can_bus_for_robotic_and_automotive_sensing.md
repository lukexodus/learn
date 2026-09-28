## CAN Bus for Robotic and Automotive Sensing


### Overview

Controller Area Network (CAN) is a multi-master, message-based serial bus protocol originally developed by Bosch for automotive electronics, and now widely adopted in robotics for sensor data acquisition, actuator control, and inter-node communication. CAN's core strengths — deterministic arbitration, robustness to electrical noise, and multi-drop wiring — make it the dominant fieldbus for connecting sensors (wheel encoders, IMUs, motor controllers, battery management systems) across distributed robotic and vehicle platforms.

Unlike point-to-point protocols (UART, SPI), CAN is a broadcast bus: every node receives every message, and message-level identifiers (not node addresses) determine relevance and priority. This makes CAN naturally suited to sensor networks where multiple consumers (motion controllers, loggers, safety monitors) need the same data simultaneously.

### Key Points

- **Differential signaling**: CAN_H and CAN_L form a twisted differential pair, giving strong common-mode noise rejection — critical in electrically noisy robotic/automotive environments (motor drivers, high-current switching).
- **Multi-master, priority-based arbitration**: Any node can transmit; bus access is resolved by message ID priority using non-destructive bitwise arbitration, not token-passing or time-slicing.
- **Two dominant standards**: Classical CAN (max 1 Mbit/s, 8-byte payload) and CAN FD (Flexible Data-Rate; up to 8 Mbit/s bit rate, 64-byte payload), the latter increasingly used where sensor bandwidth (e.g., high-rate IMU streams) exceeds Classical CAN's payload limits.
- **Termination**: Requires 120 Ω resistors at each physical end of the bus; incorrect termination is the most common cause of intermittent bus errors.
- **Not natively addressed**: CAN alone defines only the physical/data-link layers (ISO 11898); application-layer meaning of message IDs and payloads must be defined by a higher-layer protocol (e.g., CANopen, J1939, or a custom DBC-defined scheme).

### Physical and Data-Link Layer

**Physical layer (ISO 11898-2, high-speed CAN):**

- Two-wire differential bus, nominal 2.5V common mode, ~1V differential swing between dominant (logical 0) and recessive (logical 1) states.
- Bus topology: linear, with 120 Ω termination at both physical ends (not at every node).
- Typical bit rates: 125 kbit/s, 250 kbit/s, 500 kbit/s, 1 Mbit/s (Classical CAN); higher for CAN FD's data phase.
- Maximum bus length is inversely related to bit rate due to propagation-delay constraints on arbitration (e.g., ~40 m at 1 Mbit/s, several hundred meters at 125 kbit/s). [Inference] Exact limits depend on transceiver specifications and cable characteristics.

**Frame structure (Classical CAN, standard 11-bit identifier):**

| Field | Bits | Purpose |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Marks frame start |
| Identifier | 11 (or 29 extended) | Message ID; determines arbitration priority (lower value = higher priority) |
| RTR | 1 | Remote Transmission Request flag |
| Control | 6 | Includes Data Length Code (DLC) |
| Data | 0–8 bytes | Payload |
| CRC | 15 + delimiter | Error detection |
| ACK | 2 | Receiver acknowledgment |
| End of Frame | 7 | Frame termination |

**Arbitration mechanism:** During the identifier field, transmitting nodes monitor the bus while writing. A dominant bit (0) always overrides a recessive bit (1) at the electrical level. A node that writes recessive but reads dominant recognizes it has lost arbitration and immediately backs off, retrying once the bus is free. This produces deterministic, priority-based access without collisions or retransmission overhead — lower numerical IDs always win, so critical sensor/control messages should be assigned the lowest IDs.

### CAN FD vs. Classical CAN

| Property | Classical CAN | CAN FD |
| --- | --- | --- |
| Max payload | 8 bytes | 64 bytes |
| Arbitration bit rate | up to 1 Mbit/s | up to 1 Mbit/s |
| Data phase bit rate | same as arbitration | up to 8 Mbit/s |
| Backward compatibility | — | Coexists with Classical CAN nodes on same bus (with caveats) |
| Typical robotics use | Low-rate discrete sensors, actuator commands | High-rate IMU/encoder streams, multi-sensor payload aggregation |

### Higher-Layer Protocols for Sensor Data

CAN's raw frame is protocol-agnostic; robotic and automotive systems layer application semantics on top:

- **CANopen** (CiA 301): Common in industrial robotics and modular robot joints; defines Process Data Objects (PDOs) for real-time sensor/actuator data and Service Data Objects (SDOs) for configuration, plus a Network Management (NMT) state machine.
- **J1939**: Standard in heavy vehicles and off-road/agricultural robotics; defines Parameter Groups (PGNs) mapping to specific sensor quantities (engine RPM, wheel speed, temperature) over 29-bit extended CAN IDs.
- **UAVCAN / Cyphal**: Designed for aerospace and drone/robotics sensor networks; provides a data-centric publish-subscribe model with defined message types for sensors (GPS, IMU, airspeed) over CAN FD.
- **Custom DBC-defined schemes**: Many robotics platforms define a project-specific DBC (CAN database) file mapping IDs and byte offsets to sensor signals, decoded via tools like `cantools` (Python) or `python-can`.

### Example: Reading and Decoding CAN Sensor Frames (Linux SocketCAN)

```bash
# Bring up a CAN interface (e.g., via USB-CAN adapter using SocketCAN)
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

# Raw frame monitoring
candump can0
```

```python
import can
import cantools

# Load a DBC file defining signal layout for sensor messages
db = cantools.database.load_file('robot_sensors.dbc')

bus = can.interface.Bus(channel='can0', bustype='socketcan')

while True:
    message = bus.recv()  # blocks until a frame arrives
    try:
        decoded = db.decode_message(message.arbitration_id, message.data)
        print(f"ID: {hex(message.arbitration_id)} -> {decoded}")
        # Example decoded output: {'imu_accel_x': 0.23, 'imu_accel_y': -0.05, 'imu_accel_z': 9.79}
    except KeyError:
        # Message ID not defined in DBC; ignore or log for diagnostics
        pass
```

**Output**: Each `recv()` call yields a frame with an arbitration ID and up to 8 (or 64, for CAN FD) bytes of payload; `cantools` applies the DBC's scaling, offset, and bit-layout rules to convert raw bytes into physically meaningful sensor values (e.g., acceleration in $m/s^2$).

### Bus Topology and Termination Diagram

```mermaid
graph LR
    T1[120 ohm Termination] --- N1[ECU: Motor Controller]
    N1 --- N2[Node: Wheel Encoder]
    N2 --- N3[Node: IMU]
    N3 --- N4[Node: Battery Mgmt System]
    N4 --- N5[Node: Main Compute / Logger]
    N5 --- T2[120 ohm Termination]
```

### Electrical Signaling (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">CAN Differential Signaling (svg_diagram)</text>

<line x1="60" y1="200" x2="600" y2="200" stroke="#333" stroke-width="1" />
<text x="605" y="204" font-size="12">t</text>


<text x="30" y="110" font-size="12" fill="`#2b6cb0`">CAN_H</text>

<polyline points="60,140 140,140 160,110 260,110 280,140 400,140 420,110 520,110 540,140 600,140" fill="none" stroke="`#2b6cb0`" stroke-width="2" />



<text x="30" y="180" font-size="12" fill="`#c05621`">CAN_L</text>

<polyline points="60,150 140,150 160,180 260,180 280,150 400,150 420,180 520,180 540,150 600,150" fill="none" stroke="`#c05621`" stroke-width="2" />



<text x="180" y="100" font-size="11" fill="`#38a169`">Dominant (0)</text>

<text x="440" y="100" font-size="11" fill="`#38a169`">Dominant (0)</text>

<text x="90" y="130" font-size="11" fill="#666">Recessive (1)</text>

<text x="60" y="230" font-size="11">Differential voltage (CAN_H - CAN_L) determines logical bit value; ~2V nominal common mode.</text>

</svg>

### Design Considerations for Sensor Networks

- **Message ID allocation**: Assign lowest IDs to safety-critical or time-sensitive sensor data (e.g., emergency stop, wheel speed for closed-loop control); assign higher IDs to diagnostic/telemetry traffic.
- **Bus loading**: Total bus utilization should typically stay below ~70–80% of theoretical bandwidth to avoid excessive arbitration delays for lower-priority messages under load.
- **Error handling**: CAN controllers maintain Transmit/Receive Error Counters; a node exceeding error thresholds transitions Error-Active → Error-Passive → Bus-Off, autonomously disconnecting a faulty node to protect bus integrity — behavior that should be monitored, since a bus-off event in a sensor node causes silent data loss without necessarily raising a fault elsewhere.
- **Sampling point configuration**: The bit-timing sampling point (where a receiver samples the bit level within its time slot) must be consistently configured across all nodes; mismatched configuration is a common source of bus errors that only manifest under specific bus lengths or bit rates.

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Frequent bus-off events | Missing/incorrect termination, wiring fault, noise coupling |
| Sporadic single-frame errors under load | Bus utilization too high; message ID priority causing starvation of lower-priority sensor data |
| Correct wiring but garbled data | Bit-timing / sample-point mismatch between nodes |
| One node's traffic causes bus-wide errors | Faulty transmitter dominating bus or violating frame timing (should trigger error-passive/bus-off on that node) |

**Related Topics**

- CANopen Object Dictionary and PDO/SDO Configuration
- SocketCAN and Linux CAN Driver Stack
- Sensor Data Serialization: DBC Files and `cantools` Workflow
- CAN FD Bit-Timing and Arbitration/Data-Phase Configuration
- Comparison: CAN vs. EtherCAT vs. RS-485 for Robotic Sensor Buses
- Automotive Diagnostic Protocols (UDS, OBD-II) over CAN