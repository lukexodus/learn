## I2C, SPI, and UART Sensor Interfacing


### Overview

I2C, SPI, and UART are the three dominant serial communication protocols for connecting sensors to embedded microcontrollers and single-board computers in robotics. Each represents a different point in the trade-off space between wiring simplicity, speed, addressability (supporting multiple devices), and implementation complexity, making the choice of interface a first-order design decision when integrating any given sensor into a robotic system.

### UART (Universal Asynchronous Receiver-Transmitter)

**Key Points**

- UART is a simple, asynchronous, point-to-point serial protocol using two data lines (TX and RX, transmit and receive) plus a common ground — "asynchronous" means there is no shared clock line; instead, both devices must be independently configured to the same **baud rate** (bits per second), and timing is inferred from agreed-upon start/stop bits framing each transmitted byte.
- **Framing**: A typical UART frame consists of a start bit, 7–9 data bits (commonly 8), an optional parity bit (for basic error detection), and one or more stop bits — both communicating devices must agree on this exact framing configuration in addition to baud rate, or received data will be misinterpreted.
- **Key limitation**: UART is inherently point-to-point (one transmitter, one receiver, per pair of TX/RX lines) — connecting multiple UART sensors to a single microcontroller generally requires either multiple dedicated UART peripherals (a hardware resource often limited on smaller microcontrollers) or additional multiplexing hardware, unlike I2C or SPI's native support for multiple devices on shared lines.
- **Common use cases**: GPS/GNSS receivers, some LiDAR units (particularly lower-cost 2D scanning LiDARs), and many simple sensor modules commonly default to UART/serial output, often because it requires minimal protocol-specific hardware support and is straightforward to debug directly (e.g., via a serial terminal) during development.

### I2C (Inter-Integrated Circuit)

**Key Points**

- I2C is a synchronous, multi-drop serial bus using just two shared lines — **SDA** (serial data) and **SCL** (serial clock) — over which multiple devices (each with a unique 7-bit, or less commonly 10-bit, address) can communicate with a single controller (traditionally called "master") using open-drain signaling with pull-up resistors on both lines.
- **Addressing**: Because devices are distinguished by address rather than by dedicated physical lines, many different sensors can share the same two-wire bus — a significant wiring simplification advantage over UART for systems with many sensors, though it introduces the practical constraint that no two devices on the same bus may share the same address (a common practical issue when using multiple identical sensor modules, often mitigated by sensors offering a hardware-configurable address pin, or by using an I2C multiplexer IC to place otherwise address-colliding sensors on logically separate sub-buses).
- **Clock speeds**: Standard I2C operates at 100 kHz ("standard mode") or 400 kHz ("fast mode"), with faster variants (Fast Mode Plus at 1 MHz, High Speed mode at 3.4 MHz) also defined in the specification though less universally supported by low-cost sensor modules — the achievable speed in practice depends on both device support and bus loading (capacitance, which increases with additional devices and longer wire runs, ultimately limiting reliable operating speed).
- **Bus reliability considerations**: Because I2C uses shared open-drain lines with pull-up resistors, bus loading (total capacitance from all connected devices and wire length) affects signal integrity — too many devices, wires that are too long, or missing/incorrectly sized pull-up resistors are common practical causes of unreliable I2C communication, particularly at higher clock speeds. [Inference: exact acceptable bus length/capacitance depends on the specific pull-up resistor values and target clock speed, per the I2C specification's electrical guidelines.]
- **Common use cases**: IMUs, magnetometers, barometric pressure sensors, and many other low-to-moderate-data-rate sensors commonly default to I2C, largely due to its wiring economy when many sensors must share limited microcontroller pins.

```mermaid
flowchart LR
    subgraph I2C Bus - shared SDA/SCL
        MC[Microcontroller - Controller] ---|SDA/SCL| S1[IMU - Address 0x68]
        MC ---|SDA/SCL| S2[Barometer - Address 0x76]
        MC ---|SDA/SCL| S3[Magnetometer - Address 0x1E]
    end
```

### SPI (Serial Peripheral Interface)

**Key Points**

- SPI is a synchronous, full-duplex protocol typically using four lines: **SCLK** (serial clock, driven by the controller), **MOSI** (Master Out Slave In, controller-to-peripheral data), **MISO** (Master In Slave Out, peripheral-to-controller data), and **CS/SS** (Chip Select/Slave Select, one dedicated line per peripheral device, used to indicate which device is currently being addressed).
- **No built-in addressing — dedicated chip-select lines instead**: Unlike I2C's shared-bus addressing scheme, SPI distinguishes between multiple peripheral devices using a separate, dedicated CS line per device (only the device whose CS line is actively asserted responds to the shared SCLK/MOSI/MISO signals) — this means adding more SPI devices consumes additional microcontroller GPIO pins (one per device) even though the clock and data lines are shared, a different wiring trade-off than I2C's fully shared bus.
- **Clock speed**: SPI generally supports substantially higher clock speeds than I2C (often tens of MHz, versus I2C's typical maximum in the low single-digit MHz even in its fastest modes) — making SPI the preferred interface for sensors producing higher data rates (e.g., higher-resolution IMUs sampling at high rates, or certain camera/imaging sensor configuration and data-readout interfaces).
- **Clock polarity and phase (CPOL/CPHA)**: SPI devices must agree on **clock polarity** (whether the clock idles high or low) and **clock phase** (whether data is sampled on the leading or trailing clock edge) — together defining one of four standard "SPI modes" (Mode 0 through Mode 3); using a mismatched mode between controller and peripheral is a common and easily overlooked practical source of communication failure, since incorrect mode configuration produces garbled or entirely absent data without necessarily an obvious error indication.
- **Common use cases**: Higher-bandwidth or timing-critical sensors — many higher-performance IMUs, some higher-resolution ADCs, and SD card/flash memory interfaces on embedded robotic compute boards commonly use SPI specifically for its higher achievable throughput relative to I2C.

```mermaid
flowchart LR
    MC[Microcontroller - Controller] -->|SCLK| S1[IMU]
    MC -->|MOSI| S1
    S1 -->|MISO| MC
    MC -->|CS1| S1
    MC -->|SCLK| S2[High-Speed ADC]
    MC -->|MOSI| S2
    S2 -->|MISO| MC
    MC -->|CS2| S2
```

### Comparative Summary

| Aspect | UART | I2C | SPI |
| --- | --- | --- | --- |
| Lines required | 2 (TX/RX) per device pair | 2 shared (SDA/SCL) for all devices | 3 shared + 1 CS per device |
| Multi-device support | Not native (needs mux/multiple UARTs) | Native, via unique addresses | Native, via dedicated CS lines |
| Typical speed | Up to ~1–3 Mbps commonly | 100 kHz–3.4 MHz | Tens of MHz commonly |
| Clock signal | None (asynchronous) | Shared (synchronous) | Shared (synchronous) |
| Wiring complexity for N devices | Scales poorly | Scales very well | Scales moderately (extra CS pin per device) |

**Key Points**

- No single interface is universally superior — the appropriate choice for a given sensor depends on required data rate (favoring SPI for high-bandwidth needs), pin budget and number of similar sensors to connect (favoring I2C for pin economy with many devices), and simplicity/debuggability for lower-rate, standalone sensors (favoring UART, particularly for sensors like GNSS receivers that are frequently developed/debugged via direct serial terminal inspection).
- Many sensor ICs support multiple interface options (commonly I2C and SPI on the same physical part, selectable via a configuration pin or register), giving system designers flexibility to choose the interface best suited to their specific system's wiring and performance constraints without needing to select a different sensor part entirely. [Inference: multi-interface support varies by specific sensor part and is not universal.]

### Practical Example: Reading an I2C Sensor Register (Conceptual, Arduino-style)

```cpp
#include <Wire.h>

#define SENSOR_ADDR 0x68
#define REG_DATA_START 0x3B

void setup() {
  Wire.begin();
  Serial.begin(115200);
}

int16_t readSensorAxis() {
  Wire.beginTransmission(SENSOR_ADDR);
  Wire.write(REG_DATA_START);
  Wire.endTransmission(false);  // repeated start, keeping the bus held
  Wire.requestFrom(SENSOR_ADDR, 2);  // request 2 bytes (one 16-bit reading)

  int16_t value = (Wire.read() << 8) | Wire.read();
  return value;
}
```

**Key Points**

- The `endTransmission(false)` call issues a **repeated start** condition rather than a full stop — this is a common I2C pattern for register-read operations, where the controller first writes the target register address, then immediately (without releasing the bus) reads back the register's data, ensuring no other device can interject a transaction on the bus between the write and read phases.
- Multi-byte sensor readings (common for 16-bit ADC values from IMUs and similar sensors) require correct attention to byte order (endianness) — reading bytes in the wrong order is a common practical bug that produces plausible-looking but numerically incorrect sensor values, since the resulting number is a valid integer, just not the intended one.

### Practical Considerations for Robotic Deployment

**Key Points**

- **Electrical noise and cable length**: All three protocols were generally designed for short, board-level or short-cable connections; running any of them over long cables in an electrically noisy robotic environment (near motors, high-current wiring) increases susceptibility to communication errors — differential signaling variants (e.g., RS-485 for UART-like communication, or dedicated ruggedized sensor interfaces) are commonly used instead for longer-distance or noisier robotic sensor wiring runs where standard I2C/SPI/UART would be unreliable. [Inference: specific noise susceptibility and mitigation needs are installation- and environment-specific.]
- **Pull-up resistor selection (I2C)**: Incorrect pull-up resistor values (too weak, causing slow signal rise times that limit achievable clock speed; too strong, causing excessive power draw and potential signal integrity issues) are a common practical I2C troubleshooting issue — appropriate values depend on bus capacitance and target clock speed per the I2C specification's electrical characteristics tables. [Inference: exact optimal values are installation-specific and computed per relevant I2C specification guidance.]
- **Level shifting**: Sensors and microcontrollers operating at different logic voltage levels (commonly 3.3V vs. 5V) require level-shifting circuitry when interfacing directly, regardless of which of the three protocols is used — omitting necessary level shifting is a common cause of either unreliable communication or, in more severe voltage mismatches, permanent damage to a lower-voltage-tolerant device.
- **Driver/library availability**: Practical sensor integration effort is often dominated less by the wire protocol itself and more by the availability and quality of a software driver/library for the specific sensor part and target embedded platform — a well-supported sensor with mature drivers can be integrated with substantially less engineering effort than an otherwise electrically similar but poorly documented/supported part. [Inference: reflects general embedded systems engineering practice rather than a protocol-specific technical claim.]

### Related Topics

- IMU Bias and Scale-Factor Calibration
- Embedded Real-Time Sensor Data Acquisition Architectures
- Analog-to-Digital Conversion for Sensor Signal Interfacing
- RS-485 and Differential Signaling for Long-Distance Sensor Wiring
- I2C Multiplexers and Address Conflict Resolution
- Sensor Driver Development for Embedded Robotic Platforms
- Timing and Interrupt-Driven Sensor Polling on Microcontrollers