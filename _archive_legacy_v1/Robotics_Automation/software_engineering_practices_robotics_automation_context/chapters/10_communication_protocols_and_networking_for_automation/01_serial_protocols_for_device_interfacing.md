## Serial Protocols for Device Interfacing


### Overview

Serial protocols transmit data one bit at a time over a small number of wires, in contrast to parallel interfaces that use many wires simultaneously — the dominant approach for connecting sensors, actuators, and peripheral ICs to a microcontroller or embedded processor precisely because fewer wires means simpler routing, lower pin count requirements, and reduced susceptibility to the timing-skew issues that afflict wide parallel buses at higher speeds. This item covers the serial protocols most commonly encountered at the device-interfacing level (UART, SPI, I2C, and related variants), distinct from the network-oriented protocols (Ethernet, CAN as a network bus) covered elsewhere in this chapter.

### Serial Protocol Landscape

```mermaid
flowchart TD
    A[Serial Device Interfacing Protocols] --> B[Asynchronous]
    A --> C[Synchronous]
    B --> B1[UART / RS-232 / RS-485]
    C --> C1[SPI]
    C --> C2[I2C]
    C --> C3[1-Wire]
```

**Key Points**

- **Asynchronous protocols** (UART) have no shared clock signal between transmitter and receiver; both sides must independently agree on timing (baud rate) in advance, and framing bits (start/stop bits) mark each data unit's boundaries so the receiver can resynchronize
- **Synchronous protocols** (SPI, I2C) transmit an explicit clock signal alongside the data line(s), so the receiver samples data exactly when the clock indicates rather than relying on a pre-agreed timing convention — this generally permits higher, more reliable data rates than asynchronous transmission at a comparable wire count, at the cost of requiring an additional clock wire

### UART (Universal Asynchronous Receiver/Transmitter)

```mermaid
flowchart LR
    A[Device A: TX] -->|data line| B[Device B: RX]
    B2[Device B: TX] -->|data line| A2[Device A: RX]
    A -.common ground.- B
```

**Key Points**

- UART is a point-to-point, full-duplex protocol using two data lines (TX/RX, crossed between the two devices) plus a common ground — no shared clock, so both devices must be configured to the same baud rate (bits per second) in advance
- Each transmitted byte (or configurable word length) is framed by a start bit, the data bits, an optional parity bit, and one or more stop bits — this framing is what allows the receiver to detect the start of each new byte and resynchronize despite having no shared clock
- **RS-232**: the classic voltage-level standard for UART-based serial communication over longer distances than direct 3.3V/5V logic-level UART can reliably manage, using higher voltage swings (historically ±12V) for better noise immunity — largely legacy at the device level today but still found in some industrial and instrumentation equipment
- **RS-485**: a differential-signaling variant supporting longer cable runs and, notably, multi-drop bus topology (multiple devices sharing the same two-wire differential pair, unlike point-to-point UART) — common in industrial automation for connecting multiple sensors or controllers on a single bus run, requiring an additional application-level addressing/arbitration scheme since RS-485 itself doesn't inherently provide device addressing
- Common practical pitfalls: baud rate mismatch between devices (a frequent, simple cause of garbled received data), and confusing logic-level (3.3V/5V) UART directly connected to an RS-232 device without a voltage-level converter, which can damage the lower-voltage device

### SPI (Serial Peripheral Interface)

```mermaid
flowchart TD
    M[Master] -->|SCLK: clock| S1[Slave 1]
    M -->|MOSI: master out, slave in| S1
    S1 -->|MISO: master in, slave out| M
    M -->|CS1: chip select| S1
    M -->|CS2: chip select| S2[Slave 2]
    M -->|SCLK, MOSI, MISO shared| S2
```

**Key Points**

- SPI is a synchronous, full-duplex, master-driven protocol using four signal lines: SCLK (clock, driven by the master), MOSI (Master Out Slave In), MISO (Master In Slave Out), and one Chip Select (CS/SS) line per slave device — data is clocked in and out simultaneously on every clock edge, giving genuinely full-duplex operation unlike many other serial protocols
- Multiple slave devices share the same SCLK, MOSI, and MISO lines, distinguished only by which slave's individual CS line the master asserts — this means adding additional SPI devices requires an additional dedicated CS pin per device, a practical pin-budget constraint on microcontrollers with limited GPIO
- **Clock polarity (CPOL) and clock phase (CPHA)** configuration (together commonly described as SPI "mode" 0 through 3) must match between master and slave — a mismatch is a common and sometimes subtle source of garbled or entirely absent communication, since the devices will sample data at the wrong point in the clock cycle without necessarily producing an obviously invalid-looking error
- SPI generally achieves substantially higher throughput than I2C or standard UART, making it the common choice for higher-bandwidth peripherals (SD cards, high-resolution ADCs/DACs, some displays, certain IMUs requiring high sample rates) where I2C's lower typical clock speeds would be limiting

### I2C (Inter-Integrated Circuit)

```mermaid
flowchart LR
    M[Master] -->|SDA: shared data line| S1[Slave, addr 0x40]
    M -->|SCL: shared clock line| S1
    M --- S2[Slave, addr 0x41]
    M --- S3[Slave, addr 0x50]
```

**Key Points**

- I2C is a synchronous, half-duplex, multi-master-capable protocol using only two shared lines (SDA for data, SCL for clock), both requiring external pull-up resistors, with every device on the bus (including multiple potential masters) sharing the same two wires — a substantially more pin-efficient topology than SPI's per-device CS line requirement, at the cost of lower typical throughput
- Devices are distinguished by a 7-bit (or, less commonly, 10-bit) address transmitted at the start of each transaction, meaning I2C natively supports addressing multiple devices without additional select lines — but this also means two devices sharing the same fixed address cannot coexist on the same bus without an external mechanism (an address-configurable device variant, or a bus multiplexer IC) to resolve the conflict
- Standard I2C clock speeds (100 kHz "standard mode," 400 kHz "fast mode," with faster modes defined for capable devices) are generally lower than typical SPI clock speeds, making I2C a common choice for lower-bandwidth sensors (temperature, humidity, many IMUs at standard sample rates) where pin count savings matter more than maximum achievable throughput
- **Clock stretching**: a slave device can briefly hold the clock line low to signal the master to wait while it processes data — a feature not all master-side I2C implementations support correctly, and a common source of intermittent bus hangs when interfacing with a slave device that relies on it against a master/driver that doesn't handle it properly

### 1-Wire

**Key Points**

- 1-Wire (a Maxim/Dallas Semiconductor protocol) communicates over a single data line (plus ground, with power sometimes even parasitically drawn from the data line itself in some device configurations), trading further reduced pin count against 1-Wire's comparatively lower throughput and more involved timing-based bit encoding
- Common in applications where minimizing wiring is paramount and data rate requirements are modest — temperature sensor networks and simple identification/authentication chips are typical uses, less common in the core sensor/actuator interfacing needs of most robotics control loops compared to SPI/I2C

### Protocol Selection Comparison

**Example**

| Property | UART | SPI | I2C | 1-Wire |
| --- | --- | --- | --- | --- |
| Wire count (excluding ground) | 2 (point-to-point) | 3 + 1 per device (CS) | 2 (shared, any device count) | 1 |
| Clock signal | None (pre-agreed baud rate) | Explicit (SCLK) | Explicit (SCL) | None (timing-encoded) |
| Duplex | Full | Full | Half | Half |
| Typical max throughput | Low–moderate | High | Low–moderate | Low |
| Multi-device support | Point-to-point only (or RS-485 multi-drop with addressing) | Per-device CS line required | Native addressing, shared bus | Native addressing, shared bus |
| Common robotics use | Debug console, GPS modules, simple MCU-to-MCU links | High-rate IMUs, SD cards, displays, ADCs/DACs | Lower-rate sensors, EEPROMs, many IMUs at standard rates | Temperature sensor chains, ID chips |

### Interfacing Considerations Specific to Robotics/Automation

**Key Points**

- Electrical noise from motor drivers and switching power supplies (common in the same enclosure as sensor wiring) can corrupt serial communication, particularly over longer wire runs — differential signaling variants (RS-485, or SPI/I2C run over short, well-shielded traces rather than long cables) are generally preferred over long single-ended runs in electrically noisy robotics environments for this reason [Inference]
- When interfacing a serial peripheral to an MCU running an RTOS (as covered under real-time operating system concepts and interrupt handling and hardware timers), the choice between polling, interrupt-driven, and DMA-based transfer for a given serial peripheral follows the same latency/CPU-overhead tradeoffs discussed there — DMA-driven SPI/I2C transfers are common for higher-rate sensor polling specifically to avoid per-byte interrupt overhead at high sample rates
- Level-shifting between devices operating at different logic voltages (a common 3.3V MCU communicating with a legacy 5V peripheral, for instance) requires explicit voltage-level translation hardware on the relevant lines — connecting mismatched logic levels directly is a frequent source of intermittent or fully non-functional communication and, in some cases, device damage

---

**Related Topics**

- CAN bus as a networked, multi-controller serial protocol distinct from the point-to-device protocols covered here
- DMA-driven peripheral transfer patterns for high-rate SPI/I2C sensor polling
- Differential signaling and noise immunity considerations for serial wiring in electrically noisy environments
- RS-485 multi-drop addressing schemes for industrial sensor bus deployments
- Level-shifting and voltage-domain translation hardware for mixed-logic-level device interfacing