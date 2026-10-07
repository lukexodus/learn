## I2C and SPI for Intra-Module Communication


### Overview

I2C (Inter-Integrated Circuit) and SPI (Serial Peripheral Interface) are the two dominant short-distance, chip-to-chip communication buses used within a single robotic module — for example, connecting a microcontroller to onboard sensors (IMUs, ADCs, encoders), EEPROMs, and peripheral ICs on the same PCB. Unlike CAN, which is designed for robust multi-module communication across longer, noisier cabling, I2C and SPI are optimized for short PCB-trace-length interconnects between chips that share a common ground plane and power supply, and neither is generally suitable for crossing module boundaries without additional signal conditioning.

### I2C Fundamentals

#### Physical Layer

**Key Points**

- I2C uses two open-drain signal lines: SDA (Serial Data) and SCL (Serial Clock), each requiring an external pull-up resistor (commonly 2.2 kΩ–10 kΩ, depending on bus capacitance and speed) since devices only pull the line low, never drive it high.
- Because both lines are open-drain and shared, any number of devices can be connected to the same two wires, each identified by a unique 7-bit (or 10-bit extended) address.
- Standard operating modes: Standard Mode (100 kHz), Fast Mode (400 kHz), Fast Mode Plus (1 MHz), and High-Speed Mode (3.4 MHz), with actual achievable speed constrained by total bus capacitance from trace length and number of connected devices.

#### Protocol Structure

A typical I2C transaction:

```mermaid
flowchart LR
    A[START condition] --> B[7-bit Address + R/W bit]
    B --> C[ACK from slave]
    C --> D[Data byte]
    D --> E[ACK from receiver]
    E --> F{More bytes?}
    F -- Yes --> D
    F -- No --> G[STOP condition]
```

- **START condition:** SDA transitions high-to-low while SCL is high, signaling the beginning of a transaction.
- **Address + R/W:** The master sends a 7-bit device address followed by a read/write bit.
- **ACK/NACK:** After each byte, the receiving device pulls SDA low (ACK) to confirm receipt, or leaves it high (NACK).
- **STOP condition:** SDA transitions low-to-high while SCL is high, ending the transaction and releasing the bus.

#### Multi-Master and Clock Stretching

- I2C natively supports multiple masters on the same bus, with arbitration handled similarly in spirit to CAN — a master monitors SDA while transmitting, and if it detects a mismatch (it sent recessive/high but the bus is low), it loses arbitration and backs off. **[Inference]** Multi-master I2C configurations are less common in typical robotics module design than single-master/multi-slave, since most microcontroller-to-sensor-array use cases only require one bus controller; this should be confirmed against the specific system's architecture.
- **Clock stretching** allows a slave device to hold SCL low to pause the bus when it needs more time to process a request (e.g., an ADC still converting) — the master must support and correctly handle clock stretching for devices that use it, since not all master implementations do so reliably.

#### Addressing and Bus Limitations

| Consideration | Detail |
| --- | --- |
| Address space | 7-bit gives 128 addresses (some reserved), 10-bit extended available |
| Address conflicts | Common with multiple identical sensor ICs (e.g., two of the same IMU); resolved via address-select pins, address-translator ICs, or separate I2C buses/multiplexers |
| Bus capacitance limit | Standard spec limits total bus capacitance to 400 pF, constraining practical trace length and device count |
| Multiplexing | TCA9548A-style I2C multiplexers commonly used to isolate multiple identical-address devices onto separate sub-buses |

### SPI Fundamentals

#### Physical Layer

**Key Points**

- SPI uses four signal lines in the standard configuration: SCLK (clock), MOSI (Master Out Slave In), MISO (Master In Slave Out), and SS/CS (Slave Select/Chip Select, one per slave device unless daisy-chained).
- Unlike I2C's shared open-drain bus, SPI is push-pull (actively driven high and low) and typically point-to-point per chip-select line, giving it higher achievable clock rates (commonly tens of MHz, sometimes 50+ MHz) with far less susceptibility to the capacitive loading limits that constrain I2C.
- Because each slave has a dedicated chip-select line, no addressing scheme is needed on the data lines themselves — device selection is done entirely by which CS line the master asserts.

#### Clock Polarity and Phase (CPOL/CPHA)

SPI has four operating modes defined by two configuration bits:

$$\text{Mode} = 2 \times CPOL + CPHA$$

| Mode | CPOL | CPHA | Clock Idle State | Data Sampled On |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | Low | Rising edge |
| 1 | 0 | 1 | Low | Falling edge |
| 2 | 1 | 0 | High | Falling edge |
| 3 | 1 | 1 | High | Rising edge |

Mismatched SPI mode between master and slave is one of the most common causes of garbled or entirely absent SPI communication during bring-up, since the two devices will sample data on opposite clock transitions, corrupting every bit.

#### Multi-Slave Configurations

```mermaid
flowchart TD
    M[Master MCU] -->|SCLK, MOSI, MISO shared| S1[Slave 1]
    M -->|SCLK, MOSI, MISO shared| S2[Slave 2]
    M -->|SCLK, MOSI, MISO shared| S3[Slave 3]
    M -->|CS1| S1
    M -->|CS2| S2
    M -->|CS3| S3
```

- **Independent chip-select topology:** Each slave gets its own dedicated CS line from the master; the shared SCLK/MOSI/MISO lines are common to all, but only the addressed (CS-asserted) slave drives MISO or interprets MOSI.
- **Daisy-chain topology:** Some SPI devices (e.g., shift registers, some ADC/DAC chains) support daisy-chaining, where MISO of one device feeds MOSI of the next, forming a long shift register clocked by a shared SCLK and a single shared CS — useful when GPIO pin count on the master is limited, but requires all devices in the chain to be clocked together even if only one needs updating.

### I2C vs. SPI: Selection Criteria for Robotics Modules

| Criterion | I2C | SPI |
| --- | --- | --- |
| Pin count | 2 (shared across all devices) | 4 + 1 per additional slave |
| Max practical speed | Up to ~3.4 MHz (High-Speed mode) | Tens of MHz typical |
| Wiring complexity with many devices | Low (shared bus) | Higher (CS lines scale with device count) |
| Addressing | Built into protocol (7/10-bit address) | None; determined by physical CS line |
| Error checking | ACK/NACK per byte | None built-in; must be handled at application layer |
| Typical robotics use | Low-speed sensors: IMUs, environmental sensors, EEPROMs, low-res ADCs | High-speed peripherals: high-res ADCs/DACs, SD cards, displays, high-sample-rate IMUs, motor driver configuration registers |

**[Inference]** The choice between I2C and SPI on a given module is frequently dictated by the fixed interface the target sensor or peripheral IC actually implements rather than by a free architectural choice — many sensor families are offered in both I2C and SPI variants specifically so the system designer can choose based on pin budget versus speed requirements.

### Signal Integrity Considerations for Short-Distance Buses

- Both buses assume a shared, low-impedance ground reference between master and slave; running either bus across a module boundary (e.g., through a connector to a physically separate PCB) reintroduces the ground-offset and reflection risks that differential buses like CAN or RS-485 are specifically designed to avoid, which is why I2C/SPI are generally kept intra-module.
- For SPI at higher clock rates or with longer on-board trace runs, series termination resistors (commonly 22–33 Ω) near the driving pin can reduce ringing from trace impedance mismatch, particularly on the SCLK line which toggles most frequently.
- For I2C, pull-up resistor value must be chosen as a tradeoff: too high a resistance combined with high bus capacitance slows the rising edge below the timing spec for the target speed grade; too low a resistance increases power dissipation and loading on the open-drain output stage.

### Practical Debugging Patterns

**Example**

A common bring-up sequence when a new I2C sensor is not responding:

1. Verify pull-up resistors are present and appropriately sized (a bus with no pull-ups will show both SDA and SCL stuck low or floating on a scope/logic analyzer).
2. Confirm the device address matches the datasheet, including whether the datasheet address already includes or excludes the R/W bit (a frequent source of "wrong address" confusion).
3. Check for address conflicts if multiple identical sensor ICs share the bus without an address-select mechanism.
4. Use a logic analyzer to confirm ACK bits are actually being returned — a device that never ACKs its address indicates either a wiring fault or incorrect address, while a device that ACKs the address but fails on data bytes suggests a protocol-level (register/command) issue.

**Example**

A common bring-up sequence for a non-functional SPI peripheral:

1. Confirm SPI mode (CPOL/CPHA) matches the datasheet exactly.
2. Verify chip-select is idled correctly (active-low CS devices must have CS pulled high when not selected) and that the master asserts CS before clocking begins, per the specific device's timing diagram.
3. Check bit order (MSB-first vs. LSB-first) matches between master configuration and slave expectation.
4. If daisy-chained, verify the total shift register length matches the number of devices and that data is being clocked through fully before latching.

### Illustration: I2C vs SPI Wiring Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">I2C Shared Bus vs SPI Star Wiring (svg_diagram)</text>
<text x="150" y="45" text-anchor="middle" font-size="12" font-weight="bold">I2C</text>
<rect x="90" y="60" width="120" height="30" fill="none" stroke="black" />
<text x="150" y="80" text-anchor="middle" font-size="10">MCU (Master)</text>
<line x1="110" y1="90" x2="110" y2="200" stroke="black" stroke-width="2" />
<line x1="190" y1="90" x2="190" y2="200" stroke="black" stroke-width="2" />
<text x="70" y="95" font-size="8">SDA</text>
<text x="195" y="95" font-size="8">SCL</text>
<rect x="80" y="110" width="140" height="25" fill="none" stroke="black" />
<text x="150" y="127" text-anchor="middle" font-size="9">Sensor 1 (Addr 0x68)</text>
<rect x="80" y="150" width="140" height="25" fill="none" stroke="black" />
<text x="150" y="167" text-anchor="middle" font-size="9">Sensor 2 (Addr 0x76)</text>
<rect x="80" y="190" width="140" height="25" fill="none" stroke="black" />
<text x="150" y="207" text-anchor="middle" font-size="9">EEPROM (Addr 0x50)</text>
<text x="530" y="45" text-anchor="middle" font-size="12" font-weight="bold">SPI</text>
<rect x="470" y="60" width="120" height="30" fill="none" stroke="black" />
<text x="530" y="80" text-anchor="middle" font-size="10">MCU (Master)</text>
<line x1="490" y1="90" x2="450" y2="120" stroke="black" stroke-width="2" />
<line x1="530" y1="90" x2="530" y2="150" stroke="black" stroke-width="2" />
<line x1="570" y1="90" x2="610" y2="120" stroke="black" stroke-width="2" />
<rect x="390" y="120" width="120" height="25" fill="none" stroke="black" />
<text x="450" y="137" text-anchor="middle" font-size="9">ADC (CS1)</text>
<rect x="470" y="150" width="120" height="25" fill="none" stroke="black" />
<text x="530" y="167" text-anchor="middle" font-size="9">Flash (CS2)</text>
<rect x="550" y="120" width="120" height="25" fill="none" stroke="black" />
<text x="610" y="137" text-anchor="middle" font-size="9">Display (CS3)</text>
<text x="530" y="200" text-anchor="middle" font-size="8" fill="gray">Shared SCLK/MOSI/MISO + dedicated CS per device</text>
</svg>

### Common Failure Modes in Robotics Modules

**Key Points**

- I2C bus lockup, where a slave holds SDA low indefinitely (often due to power-on reset occurring mid-transaction), requiring a bus recovery sequence (clocking up to 9 SCLK pulses while SDA is monitored) implemented in firmware.
- SPI data corruption from excessive clock rate relative to trace length/loading — increasing SCLK frequency without verifying signal integrity on a scope is a common cause of intermittent sensor read errors that only appear at higher CPU clock/bus speeds.
- Ground loops or noise coupling when I2C/SPI wiring is inadvertently routed near motor driver switching nodes on the same module, since neither bus has CAN's differential noise immunity.

**Next Steps**

- I2C bus recovery and fault-tolerant firmware design patterns
- SPI daisy-chain configurations for shift-register-based peripheral arrays
- Level-shifting and voltage-domain crossing for mixed 3.3V/5V I2C and SPI devices
- I2C multiplexer (TCA9548A-style) architectures for repeated-address sensor arrays
- Differential bus alternatives (CAN, RS-485) for extending communication beyond module boundaries