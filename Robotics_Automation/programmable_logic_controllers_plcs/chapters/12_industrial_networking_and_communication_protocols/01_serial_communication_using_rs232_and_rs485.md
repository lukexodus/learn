## Serial Communication Using RS-232 and RS-485

### Overview

RS-232 and RS-485 are physical-layer electrical standards defining voltage levels, signaling methods, and connector conventions for serial data communication. Despite the growth of industrial Ethernet, both standards remain widely deployed in PLC systems for point-to-point device configuration, legacy equipment interfacing, and multi-drop instrumentation networks, making them foundational knowledge for industrial communication.

### RS-232: Point-to-Point Single-Ended Signaling

**Electrical characteristics:** RS-232 uses single-ended signaling, meaning each signal is referenced to a common ground rather than transmitted as a differential pair. Standard voltage levels define a logic '0' (space) as +3V to +15V and a logic '1' (mark) as -3V to -15V at the driver output, with a deliberate dead zone between -3V and +3V to provide noise margin.

**Topology:** RS-232 is inherently a **point-to-point** standard — connecting exactly two devices, conventionally described as DTE (Data Terminal Equipment, e.g., a PLC or computer) and DCE (Data Communication Equipment, e.g., a modem), though in practice many industrial device-to-device connections do not strictly follow this DTE/DCE distinction and require a null-modem cable arrangement to function correctly.

**Cable length limitation:** Due to the single-ended signaling method's vulnerability to noise and voltage drop over distance, RS-232 is limited to relatively short cable runs — commonly cited as approximately 15 meters (50 feet) at standard baud rates, though [Inference] achievable distance in practice depends on cable quality, baud rate, and the specific electrical environment, so this figure should be treated as a conservative general guideline rather than a hard physical limit.

**Common connector and pinout:** Historically DB-25, more commonly DB-9 in modern equipment, with core signals including:

| Pin (DB-9) | Signal | Function |
| --- | --- | --- |
| 2 | RXD | Receive data |
| 3 | TXD | Transmit data |
| 5 | GND | Signal ground/common reference |
| 7 | RTS | Request to send (hardware flow control) |
| 8 | CTS | Clear to send (hardware flow control) |

### RS-485: Multi-Drop Differential Signaling

**Electrical characteristics:** RS-485 uses **differential signaling** over a twisted pair, transmitting each logic state as a voltage difference between two conductors (commonly labeled A/B or D+/D-) rather than referencing a single conductor to ground. This differential approach provides substantially greater noise immunity than RS-232's single-ended method, since electrical noise tends to induce similar (common-mode) interference on both conductors of the twisted pair, which the differential receiver largely rejects.

```mermaid
flowchart LR
    A[Transmitter] -->|Signal A - Non-inverted| B[Twisted Pair Cable]
    A -->|Signal B - Inverted| B
    B --> C[Receiver: Differential Amplifier]
    D[Induced Noise - Common Mode] -.->|Affects both conductors equally| B
    C -->|Noise Largely Cancelled| E[Recovered Digital Signal]
```

**Topology — multi-drop bus:** Unlike RS-232, RS-485 supports **multi-drop** connection of multiple devices (commonly up to 32 standard-load devices on a single bus segment, though many modern transceivers support higher device counts using reduced unit-load designs) sharing a common two-wire (or four-wire) cable, making it well suited to industrial instrumentation networks such as Modbus RTU.

**Cable length:** RS-485's differential signaling supports substantially longer runs than RS-232 — commonly cited as up to 1200 meters (approximately 4000 feet) at lower baud rates, with achievable distance decreasing as baud rate increases due to cable capacitance and signal degradation effects.

**Termination:** Because RS-485 operates as a transmission line at the cable lengths and speeds typically used, proper termination is important to prevent signal reflections that can corrupt data, particularly on longer or higher-baud-rate segments:

- **Termination resistors:** A resistor (commonly 120Ω, matching typical twisted-pair cable characteristic impedance) installed at each physical end of the bus, not at intermediate device connections.
- **Bias resistors (fail-safe biasing):** Pull-up and pull-down resistors that establish a defined idle-state voltage on the bus when no device is actively driving it, preventing the receiver from interpreting electrical noise as random data during idle periods.

```mermaid
flowchart LR
    A[120 ohm Termination] --- B[Device 1]
    B --- C[Device 2]
    C --- D[Device 3]
    D --- E[Device N]
    E --- F[120 ohm Termination]
```

**Half-duplex vs. full-duplex configuration:**

- **2-wire RS-485 (half-duplex):** A single twisted pair shared for both transmit and receive; only one device can transmit at a time, requiring a communication protocol (such as Modbus RTU's master/slave polling scheme) to manage bus access and avoid collisions.
- **4-wire RS-485 (full-duplex, sometimes termed RS-422 style when point-to-point):** Separate twisted pairs for transmit and receive, allowing simultaneous bidirectional communication, though in a true multi-drop configuration this still requires careful bus arbitration design since multiple devices may share the same transmit pair.

### Signal Levels Comparison

| Characteristic | RS-232 | RS-485 |
| --- | --- | --- |
| Signaling method | Single-ended | Differential |
| Max devices | 2 (point-to-point) | Typically 32+ (multi-drop) |
| Typical max cable length | ~15 m | ~1200 m |
| Noise immunity | Lower | Higher |
| Typical industrial use | Device configuration ports, legacy point-to-point links | Modbus RTU networks, multi-drop instrumentation |

### PLC Serial Port Configuration Parameters

Regardless of the electrical standard used, a serial connection requires matching configuration on both communicating devices:

| Parameter | Description |
| --- | --- |
| Baud rate | Bits per second (common industrial values: 9600, 19200, 38400, 115200) |
| Data bits | Number of bits per character, typically 7 or 8 |
| Parity | Error-checking bit: none, even, or odd |
| Stop bits | Marks end of a character frame: typically 1 or 2 |
| Flow control | Hardware (RTS/CTS) or software (XON/XOFF), or none |

All parameters must match exactly between communicating devices; a mismatch (e.g., 9600 baud on one end, 19200 on the other) typically results in garbled or entirely absent communication rather than a partial/degraded connection.

### Typical PLC Application Contexts

**RS-232 in PLC systems:**

- Programming/configuration port connections between a PLC and an engineering workstation (increasingly replaced by USB or Ethernet on modern PLCs, but still present on many installed legacy systems).
- Point-to-point connection to a single peripheral device such as a barcode scanner, printer, or a single instrument lacking network capability.

**RS-485 in PLC systems:**

- **Modbus RTU networks:** The most common industrial application — a PLC or SCADA master polls multiple slave devices (VFDs, power meters, temperature controllers, remote I/O) over a shared 2-wire RS-485 bus using the Modbus RTU protocol's binary framing and addressing scheme.
- **Building automation and utility metering networks:** Multiple sensors or meters reporting to a central controller over a shared bus, reducing wiring compared to individual point-to-point connections to each device.

### Modbus RTU Framing over RS-485 (Illustrative)

```mermaid
flowchart LR
    A[Master: Poll Request] -->|Slave Address + Function Code + Data + CRC| B[RS-485 Bus]
    B --> C[Slave Device 1 - Address 1]
    B --> D[Slave Device 2 - Address 2]
    B --> E[Slave Device 3 - Address 3]
    C -->|Only addressed slave responds| A
```

Only the slave device matching the polled address responds; all other devices on the shared bus remain silent, avoiding bus contention in the standard master/slave polling model.

### Common Installation and Troubleshooting Issues

- **Ground loops / lack of common reference:** While RS-485's differential signaling rejects common-mode noise, a shared signal ground (or ground reference) between devices is still generally required, particularly where devices are powered from different, potentially varying-potential sources; a dedicated ground/reference wire alongside the A/B pair is common practice in multi-drop installations.
- **Missing or incorrect termination:** Signal reflections from unterminated or improperly terminated bus ends are a frequent cause of intermittent communication errors that worsen with cable length or baud rate.
- **A/B (or +/-) polarity reversal:** Swapping the two differential conductors between devices is a common wiring error; unlike some other differential standards, [Inference] the specific behavior of a reversed A/B connection (complete failure to communicate versus intermittent/unreliable communication) can vary by transceiver implementation, so verifying correct polarity per the device documentation is preferable to relying on a particular failure symptom to diagnose the issue.
- **Exceeding maximum device/unit-load count:** Adding devices beyond the transceiver-rated unit-load capacity of the bus can degrade signal levels for all devices on the segment; repeaters are used to extend both distance and device count beyond a single segment's limits.
- **Baud rate/parameter mismatch:** As with any serial link, all configuration parameters must match precisely across all devices sharing the bus.

**Related Topics:**

- Modbus RTU and Modbus TCP Protocol Fundamentals
- Industrial Ethernet Protocols (Ethernet/IP, Profinet, Modbus TCP)
- Fieldbus Topologies and Network Segmentation
- PLC Communication Module Configuration
- Signal Integrity and Grounding Practices in Industrial Wiring
- Protocol Converters and Gateways (Serial-to-Ethernet)