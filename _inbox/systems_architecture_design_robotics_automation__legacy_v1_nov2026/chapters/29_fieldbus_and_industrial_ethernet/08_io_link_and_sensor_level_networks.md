## IO Link and Sensor Level Networks


Sensor level networks connect the lowest tier of an automation system (proximity sensors, photoelectric sensors, encoders, valves, indicators, RFID heads, and small actuators) to the controller. The dominant modern technology at this tier is **IO-Link**, a point-to-point digital communication interface standardized as IEC 61131-9 (Single-drop Digital Communication Interface for small sensors and actuators, SDCI). It sits alongside bus-style sensor networks such as AS-Interface, CANopen, and DeviceNet, serial links such as Modbus RTU, and emerging Single Pair Ethernet options.

This document covers architecture, electrical and data-link behavior, state machines, parameter management, timing budgets, fieldbus integration, safety and wireless extensions, competing sensor-level technologies, and design guidance for robotics and automation systems. Descriptions follow the published specifications at a conceptual level. Exact register values, timing limits, and optional features vary by specification version and vendor implementation, so verify them against the current normative documents and device datasheets before design freeze.

**Key Points**

- IO-Link is **not a fieldbus**. It is a point-to-point link between one master port and one device, using a standard unshielded 3-wire (or 5-wire) sensor cable up to 20 m.
- A port can fall back to **SIO mode** (Standard Input/Output), so a plain 24 V switching sensor works on the same port as a smart device.
- Three transmission rates (COM1, COM2, COM3) are defined: 4.8, 38.4, and 230.4 kbaud.
- Each device carries up to 32 bytes of cyclic process data in each direction, plus acyclic parameters (ISDU) and events.
- Devices are described by an **IODD** (IO Device Description, XML), which lets engineering tools configure any device without custom drivers.
- **Data Storage** in the master supports tool-free device replacement.
- Safety (IO-Link Safety) and wireless (IO-Link Wireless) extensions exist for specific needs.
- AS-Interface remains relevant for many simple binary devices on a shared two-wire cable, with deterministic polling.

---

### Sensor Level in the Automation Architecture

#### Placement and Purpose

In the classic automation hierarchy, the sensor level (often called the field or device level) sits below the control level. Its job is to move small amounts of data very close to the process, cheaply and robustly.

Conventional wiring has recurring problems:

- **Analog signals (0 to 10 V, 4 to 20 mA):** susceptible to drift, noise, and conversion error, and they need shielded cable and analog input modules.
- **Discrete 24 V signals:** carry only one bit per wire, with no diagnostics beyond on/off.
- **Manual parameterization:** setpoints, teach-in, and thresholds are set with potentiometers or buttons on the device, and are lost or mis-set when a device is replaced.
- **No visibility:** the controller cannot tell a failed sensor from a quiet one.

Digital sensor level networks address these problems by providing:

- Digital transmission of measured values (no analog conversion error).
- Remote parameterization and parameter backup.
- Device identification and diagnostics.
- Reduced cabling variety through standardized connectors and cables.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="380" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Sensor Level Architecture with IO-Link Master (svg_diagram)</text>
<rect x="30" y="50" width="840" height="46" fill="#eeeeee" stroke="#777777" />
<text x="450" y="78" text-anchor="middle" font-size="13" fill="#111111">Supervisory level: SCADA / MES / Cloud (OPC UA, MQTT, REST)</text>
<rect x="30" y="120" width="840" height="46" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="450" y="148" text-anchor="middle" font-size="13" fill="#111111">Control level: PLC / robot controller / motion controller</text>
<path d="M450,96 V120" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<path d="M450,166 V200" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<text x="462" y="188" font-size="11" fill="#111111">Industrial Ethernet or fieldbus (cyclic + acyclic)</text>
<rect x="260" y="200" width="380" height="60" fill="#ffe5b4" stroke="#b26a00" />
<text x="450" y="224" text-anchor="middle" font-size="13" fill="#111111">IO-Link Master (gateway)</text>
<text x="450" y="244" text-anchor="middle" font-size="11" fill="#111111">Ports P1 .. Pn: IO-Link mode, DI, DO, or deactivated</text>
<rect x="30" y="310" width="150" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="105" y="332" text-anchor="middle" font-size="12" fill="#111111">Smart sensor</text>
<text x="105" y="348" text-anchor="middle" font-size="10" fill="#111111">IO-Link device</text>
<rect x="200" y="310" width="150" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="275" y="332" text-anchor="middle" font-size="12" fill="#111111">Valve terminal</text>
<text x="275" y="348" text-anchor="middle" font-size="10" fill="#111111">IO-Link device</text>
<rect x="370" y="310" width="150" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="445" y="332" text-anchor="middle" font-size="12" fill="#111111">I/O hub</text>
<text x="445" y="348" text-anchor="middle" font-size="10" fill="#111111">many binary points</text>
<rect x="540" y="310" width="150" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="615" y="332" text-anchor="middle" font-size="12" fill="#111111">RFID reader</text>
<text x="615" y="348" text-anchor="middle" font-size="10" fill="#111111">IO-Link device</text>
<rect x="710" y="310" width="160" height="50" fill="#eeeeee" stroke="#777777" />
<text x="790" y="332" text-anchor="middle" font-size="12" fill="#111111">Plain 24 V sensor</text>
<text x="790" y="348" text-anchor="middle" font-size="10" fill="#111111">SIO mode (no data link)</text>
<path d="M300,260 L105,310" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<path d="M350,260 L275,310" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<path d="M450,260 L445,310" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<path d="M550,260 L615,310" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<path d="M600,260 L790,310" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#a1)" />
<text x="450" y="296" text-anchor="middle" font-size="10" fill="#111111">one 3-wire or 5-wire cable per port, up to 20 m</text>
</svg>

---

### Landscape of Sensor Level Networks

| Technology | Topology | Data per device | Typical use | Notes |
| --- | --- | --- | --- | --- |
| Discrete 24 V PNP/NPN | Point-to-point | 1 bit | Presence, limit switches | Simple, no diagnostics |
| Analog 0 to 10 V / 4 to 20 mA | Point-to-point | One analog value | Legacy measurement | Drift and noise; 4 to 20 mA also used with HART in process plants |
| IO-Link | Point-to-point (star via master) | Up to 32 bytes cyclic per direction plus acyclic | Smart sensors, valves, RFID, hubs | Standardized IODD, data storage |
| AS-Interface (ASi) | Bus, tree, line on yellow cable | 4 bits per slave in classic profiles | Binary devices, safety at work | Power and data on one cable; polled cycle |
| CANopen (CAN, CiA 301) | Line | Up to 8 bytes per CAN frame | Mobile machines, drives, I/O | Device profiles such as CiA 401 (I/O) and CiA 404 (measuring devices) |
| DeviceNet (CIP on CAN) | Trunk and drop | Up to 8 bytes per message | Discrete I/O in older plants | 125, 250, or 500 kbit/s; up to 64 nodes; bus power on trunk |
| Modbus RTU (RS-485) | Multidrop line | Registers | Meters, simple instruments | No built-in device description |
| SSI / BiSS-C | Point-to-point (encoder) | Position word | Absolute encoders | Synchronous serial, clock-driven |
| IO-Link Wireless | Star (radio) | Same model as IO-Link | Moving or hard-to-wire parts | 2.4 GHz, scheduled access |
| Single Pair Ethernet (10BASE-T1L, 10BASE-T1S) | Point-to-point or multidrop | Ethernet frames | Emerging field devices | IEEE 802.3cg; see below |

The sections that follow focus on IO-Link, then cover AS-Interface and the other sensor-level options.

---

### IO-Link Fundamentals

#### Standards and Governance

- **IEC 61131-9** defines the SDCI (IO-Link) interface.
- The **IO-Link Community** (a working group of PROFIBUS and PROFINET International) maintains the interface and system specification, test specifications, IODD specification, and profiles. The widely deployed version of the main specification is V1.1.x. The older V1.0 is still supported by many masters.
- Vendor IDs are 16-bit values assigned by the community. Device IDs are 24-bit values assigned by the vendor.
- Conformance testing through the community ensures interoperability between masters and devices from different vendors.

#### System Components

| Component | Role |
| --- | --- |
| **IO-Link Device** | Sensor, actuator, hub, or other peripheral with an IO-Link interface |
| **IO-Link Master** | Provides one or more ports, runs the data-link state machines for each port, and exposes data to the upper network |
| **Port** | One point-to-point connection (connector and transceiver) |
| **IODD** | XML file describing the device: identity, parameters, process data layout, menus, texts |
| **Engineering tool** | Parameterization and configuration software that reads IODD files and talks to the master |
| **Upper-level network** | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, OPC UA, or another network that connects the master to the controller |

#### Connectors, Pinout, and Port Classes

Standard connectors are M12 (A-coded) and M8, with 3, 4, or 5 pins.

| Pin (M12) | Wire color (typical) | Class A function | Class B function |
| --- | --- | --- | --- |
| 1 | Brown | L+ (24 V sensor supply) | L+ (24 V sensor supply) |
| 2 | White | DI or DO (optional second signal) | P24 (auxiliary actuator supply) |
| 3 | Blue | L- (0 V) | L- (0 V) |
| 4 | Black | C/Q (IO-Link communication or SIO) | C/Q |
| 5 | Grey | Not used | N24 (auxiliary supply ground) |

- **Port Class A:** the standard port. Pins 2 and 5 are optional signal or unused. Supply current is limited (a nominal 200 mA per port is common, but check the master datasheet).
- **Port Class B:** adds a separate auxiliary supply (pins 2 and 5) for higher-power actuators, so that actuators can be switched off or powered separately from the sensor electronics.
- Mating a Class A device on a Class B port is generally permitted in the specification, but a Class B device on a Class A port is not functional.

Cable properties defined by the specification include a maximum length of 20 m and limits on cable capacitance and loop resistance (approximately 3 nF and 6 ohm [Unverified, verify in the current specification]). Standard unshielded sensor cable is typically sufficient, which keeps installation costs low. Shielded cable is used in harsh EMC environments.

#### Signal Levels and the C/Q Line

The C/Q line carries both the IO-Link communication and, in SIO mode, a switching signal.

- Nominal supply is 24 V DC (typically 18 to 30 V range).
- In IO-Link mode, the master and device drive C/Q with push-pull stages, and communication is half-duplex UART.
- The signal is current-based during wake-up (the master sends a current pulse), so the line works through long cable runs.
- In SIO mode, C/Q behaves as a standard switching output (PNP, NPN, or push-pull) or input.

#### Port Operating Modes

A master port can be configured as:

- **IO-Link mode:** full communication with the device.
- **DI:** the port reads a digital input on C/Q (no communication).
- **DO:** the port drives a digital output on C/Q.
- **Deactivated:** the port is turned off.

A device that supports IO-Link also provides an SIO mode. If it receives no wake-up request, it runs as a standard sensor with a switching output. This is the basis of the coexistence of smart and non-smart devices.

---

### Physical and Data Link Layer

#### UART Frame and Transmission Rates

IO-Link uses a standard UART frame: 1 start bit, 8 data bits, 1 even parity bit, and 1 stop bit, for 11 bits per byte.

| Mode | Baud rate | Bit time $T_{BIT}$ | Time per byte (11 bits) |
| --- | --- | --- | --- |
| COM1 | 4.8 kbaud | 208.3 µs | 2.292 ms |
| COM2 | 38.4 kbaud | 26.04 µs | 286.5 µs |
| COM3 | 230.4 kbaud | 4.340 µs | 47.74 µs |

$$T_{BIT} = \frac{1}{f_{baud}}$$

A device supports one of these rates (devices commonly support one, and a master must support all three). The master discovers the rate during start-up.

#### M-sequences

The master initiates every exchange. One **M-sequence** consists of a master message followed by a device response.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="260" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">IO-Link M-sequence Structure (svg_diagram)</text>
<text x="20" y="56" font-size="12" fill="#111111">Master message</text>
<rect x="20" y="66" width="70" height="44" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="55" y="92" text-anchor="middle" font-size="12" fill="#111111">MC</text>
<rect x="95" y="66" width="70" height="44" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="130" y="92" text-anchor="middle" font-size="12" fill="#111111">CKT</text>
<rect x="170" y="66" width="120" height="44" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="230" y="92" text-anchor="middle" font-size="12" fill="#111111">PD out (0..32 B)</text>
<rect x="295" y="66" width="110" height="44" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="350" y="92" text-anchor="middle" font-size="12" fill="#111111">OD (on-request)</text>
<rect x="410" y="66" width="60" height="44" fill="#eeeeee" stroke="#777777" stroke-dasharray="5,3" />
<text x="440" y="92" text-anchor="middle" font-size="11" fill="#111111">t_A</text>
<text x="480" y="56" font-size="12" fill="#111111">Device message</text>
<rect x="480" y="66" width="120" height="44" fill="#d4edda" stroke="#2e7d32" />
<text x="540" y="92" text-anchor="middle" font-size="12" fill="#111111">PD in (0..32 B)</text>
<rect x="605" y="66" width="110" height="44" fill="#d4edda" stroke="#2e7d32" />
<text x="660" y="92" text-anchor="middle" font-size="12" fill="#111111">OD (on-request)</text>
<rect x="720" y="66" width="70" height="44" fill="#d4edda" stroke="#2e7d32" />
<text x="755" y="92" text-anchor="middle" font-size="12" fill="#111111">CKS</text>
<rect x="795" y="66" width="85" height="44" fill="#eeeeee" stroke="#777777" stroke-dasharray="5,3" />
<text x="837" y="92" text-anchor="middle" font-size="11" fill="#111111">idle to cycle</text>
<line x1="20" y1="135" x2="880" y2="135" stroke="#333333" stroke-width="2" />
<text x="450" y="155" text-anchor="middle" font-size="12" fill="#111111">One cycle (master cycle time, at least the device minimum cycle time)</text>
<text x="20" y="190" font-size="12" fill="#111111">UART byte (11 bits):</text>
<rect x="150" y="174" width="30" height="24" fill="#ffe5b4" stroke="#b26a00" />
<text x="165" y="191" text-anchor="middle" font-size="10" fill="#111111">Start</text>
<rect x="180" y="174" width="240" height="24" fill="#ffffff" stroke="#333333" />
<text x="300" y="191" text-anchor="middle" font-size="10" fill="#111111">D0 D1 D2 D3 D4 D5 D6 D7</text>
<rect x="420" y="174" width="40" height="24" fill="#ffe5b4" stroke="#b26a00" />
<text x="440" y="191" text-anchor="middle" font-size="10" fill="#111111">Parity</text>
<rect x="460" y="174" width="30" height="24" fill="#ffe5b4" stroke="#b26a00" />
<text x="475" y="191" text-anchor="middle" font-size="10" fill="#111111">Stop</text>
<text x="20" y="230" font-size="11" fill="#111111">MC = M-sequence Control (read/write, channel, address); CKT = checksum plus M-sequence type; CKS = checksum plus status (event flag, PD valid)</text>
<text x="20" y="246" font-size="11" fill="#111111">OD = on-request data (page, ISDU, or diagnosis channel); PD = process data; t_A = device response delay</text>
</svg>

Field summary:

- **MC (M-sequence Control):** one byte holding the read/write direction, the communication channel (process, page, diagnosis, or ISDU), and an address within that channel.
- **CKT (Checksum / M-sequence Type):** M-sequence type and a 6-bit checksum over the master message.
- **PD out / PD in:** cyclic process data (present only in M-sequence types that include process data).
- **OD (On-request Data):** a window of 1 to a few bytes (larger in V1.1 types) per cycle that carries the page, ISDU, or diagnosis (event) channel.
- **CKS (Checksum / Status):** checksum over the device message plus status bits, including the **event flag** and the **PD valid** indicator.

M-sequence types (simplified):

| Type family | Process data | Typical use |
| --- | --- | --- |
| TYPE_0 | None | Devices without process data, or low-demand parameter access |
| TYPE_1_x | None | Parameter-focused operation during PREOPERATE (larger OD per cycle) |
| TYPE_2_x | Yes (varying sizes) | Normal OPERATE mode with process data and OD |

Exact byte layouts, OD sizes, and the allowed combinations are listed in the specification and depend on version. Devices declare their capabilities in a register (M-sequence Capability), and the master selects a compatible type.

#### Cycle Time

The master cycle time must be at least the device **minimum cycle time**, which the device declares in a register. The encoding uses three time bases:

| Encoded range | Resolution |
| --- | --- |
| 0.4 ms to 6.3 ms | 0.1 ms |
| 6.4 ms to 31.6 ms | 0.4 ms |
| 32.0 ms to 132.8 ms | 1.6 ms |

The duration of one M-sequence is approximately:

$$T_{Mseq} \approx T_{BIT}\times\left(11(m+n) + t_A + (m-1)\,t_1 + (n-1)\,t_2\right)$$

where $m$ is the number of bytes in the master message, $n$ is the number of bytes in the device message, $t_A$ is the device response delay (allowed range 1 to 10 bit times), and $t_1$ and $t_2$ are inter-byte idle times (up to 1 and 3 bit times respectively in this model). This is a simplified form of the specification's timing model [Inference], so use the timing annex of the specification for design calculations.

**Example**

A device with 2 bytes of process data in each direction and 1 byte of OD per direction. Assume the master message has $m = 2 + 2 + 1 = 5$ bytes (MC, CKT, PD out, OD) and the device message has $n = 2 + 1 + 1 = 4$ bytes (PD in, OD, CKS).

- Best case ($t_A = 1$, no inter-byte gaps): $11 \times 9 + 1 = 100$ bit times.
- Worst case ($t_A = 10$, $t_1 = 1$, $t_2 = 3$): $99 + 10 + 4 + 9 = 122$ bit times.

**Output**

| Mode | Best case | Worst case |
| --- | --- | --- |
| COM3 (230.4 kbaud) | 434 µs | 529 µs |
| COM2 (38.4 kbaud) | 2.60 ms | 3.18 ms |
| COM1 (4.8 kbaud) | 20.8 ms | 25.4 ms |

Practical cycle times also include device-internal processing time, so the device-declared minimum cycle time governs. The table shows that COM3 is needed for sub-millisecond cycles, and that larger process data sizes at COM2 or COM1 quickly lead to cycle times of tens of milliseconds.

---

### Start-up and State Machines

#### Wake-up and Communication Establishment

When a master port is set to IO-Link mode, the master starts communication with a wake-up current pulse on C/Q. A device that supports IO-Link recognizes the pulse and switches from SIO to communication. The master then tries to establish communication at COM3, then COM2, then COM1, until the device answers.

```mermaid
flowchart TD
    A["Port set to IO-Link mode"] --> B["Master sends wake-up current pulse on C/Q"]
    B --> C["Try COM3 at 230.4 kbaud"]
    C -->|"No answer"| D["Try COM2 at 38.4 kbaud"]
    D -->|"No answer"| E["Try COM1 at 4.8 kbaud"]
    E -->|"No answer"| F["Retry or report no device: port stays in wait state"]
    C -->|"Answer"| G["Read Direct Parameter Page 1: cycle time, revision, IDs"]
    D -->|"Answer"| G
    E -->|"Answer"| G
    G --> H{"Device identity matches configured inspection level?"}
    H -->|"No"| I["Report compatibility error and stay in PREOPERATE or stop"]
    H -->|"Yes"| J["PREOPERATE: parameter download, data storage handling"]
    J --> K["OPERATE: cyclic process data exchange"]
    K -->|"Communication loss"| A
```

#### Device Start-up States

A device conceptually moves through these states:

- **SIO:** standard I/O behavior, no communication.
- **Establish communication:** answers the master's initial requests at the rate the master selected.
- **PREOPERATE:** communication is established but cyclic process data are not yet valid. Parameters are exchanged (ISDU), and identity is checked.
- **OPERATE:** cyclic process data are exchanged along with on-request data and events.

#### Validation (Inspection Levels)

Masters usually offer a configurable inspection level that decides what happens if the connected device differs from the configured one:

| Level (typical naming) | Behavior |
| --- | --- |
| No check | Any device is accepted |
| Type compatible | Vendor ID and Device ID must match (a compatible revision is accepted) |
| Identical | Vendor ID, Device ID, and additional identity such as serial number must match |

Names and options differ between master vendors, so confirm them in the master documentation.

---

### Communication Channels

IO-Link defines four logical channels carried inside the M-sequences:

| Channel | Purpose | Cyclic or acyclic |
| --- | --- | --- |
| **Process channel** | Process data (PD in, PD out) | Cyclic |
| **Page channel** | Direct Parameter Page access (device identity and timing registers), master commands | On request |
| **ISDU channel** | Indexed Service Data Unit access to parameters (read and write by index and subindex) | On request |
| **Diagnosis channel** | Event reporting | On request, signaled via the event flag |

#### Direct Parameter Page 1

A small set of registers at fixed addresses that every device supports. Typical contents:

| Address | Content |
| --- | --- |
| 0x00 | Master Command |
| 0x01 | Master Cycle Time |
| 0x02 | Minimum Cycle Time |
| 0x03 | M-sequence Capability |
| 0x04 | Revision ID (0x11 for version 1.1) |
| 0x05 | Process Data In (length and format) |
| 0x06 | Process Data Out (length and format) |
| 0x07 to 0x08 | Vendor ID |
| 0x09 to 0x0B | Device ID |
| 0x0F | System Command |

Verify the address map against the specification version in use.

#### Process Data

- Up to 32 bytes per direction per device.
- Data are transmitted big-endian (most significant byte first) for multi-byte values. In IODD descriptions, process data are treated as a bit string, and bit offset 0 refers to the least significant bit of the last byte.
- The device indicates **PD valid** in the status of the device message. Masters expose this through a port qualifier (often called PQI) in the process image: bits typically signal whether a device is present, whether communication is valid, and whether the process data are valid.
- The meaning of the bits (for example a distance value, quality indicator, and switching flags) is described in the IODD. Standard profiles (see below) can define fixed formats.

#### ISDU (Indexed Service Data Unit)

ISDUs provide read and write access to device parameters identified by a 16-bit index and an 8-bit subindex. Large parameters are segmented over several cycles, so ISDU transfer time depends on the OD window size and the cycle time.

Selected standard indices (verify in the specification):

| Index | Parameter |
| --- | --- |
| 0x0002 | System Command (for example restore factory settings, trigger data storage upload) |
| 0x0003 | Data Storage Index |
| 0x000C | Device Access Locks |
| 0x0010 | Vendor Name |
| 0x0011 | Vendor Text |
| 0x0012 | Product Name |
| 0x0013 | Product ID |
| 0x0014 | Product Text |
| 0x0015 | Serial Number |
| 0x0016 | Hardware Revision |
| 0x0017 | Firmware Revision |
| 0x0018 | Application Specific Tag |
| 0x0019 | Function Tag |
| 0x001A | Location Tag |
| 0x0020 | Error Count |
| 0x0024 | Device Status |
| 0x0025 | Detailed Device Status |
| 0x0028 | Process Data Input (read-back) |
| 0x0029 | Process Data Output (read-back) |
| 0x4000 and above | Vendor-specific and profile-specific parameters |

The three **tag** parameters (application, function, location) are free-text fields that plant engineers can write for asset tracking, which survive device replacement through Data Storage.

```mermaid
sequenceDiagram
    participant PLC as PLC or Engineering Tool
    participant M as IO-Link Master
    participant D as IO-Link Device
    PLC->>M: Acyclic read request for index 0x0012 subindex 0
    M->>D: ISDU read request sent in OD window of cycle n
    D-->>M: Device busy while preparing the response
    M->>D: Poll for response in following cycles
    D-->>M: Response data returned in segments over several cycles
    M-->>PLC: Complete response with Product Name string
```

**Example**

Reading a 32-byte parameter when the OD window is 1 byte per cycle and the cycle time is 2 ms. The response needs about 32 cycles, plus a few cycles for the request and polling, so the transfer takes roughly 70 ms [Inference]. With an 8-byte OD window the same read needs about 4 cycles for data, so the transfer takes roughly 10 ms. The exact count depends on the M-sequence type and master implementation.

$$t_{ISDU} \approx \left(\left\lceil \frac{L_{req}}{OD_{size}} \right\rceil + \left\lceil \frac{L_{resp}}{OD_{size}} \right\rceil + c_{overhead}\right)\times T_{cycle}$$

where $L_{req}$ and $L_{resp}$ are the request and response lengths in bytes and $c_{overhead}$ accounts for polling and busy cycles.

#### Events

Devices signal events through the event flag in the cyclic device message. The master then reads the event memory over the diagnosis channel. An event carries a qualifier (instance, source, type, mode) and a 16-bit code.

- **Types:** Notification, Warning, Error.
- **Modes:** Single shot, Appears, Disappears.
- Several events can be queued in the device event memory.

Examples of standard event codes (verify exact wording in the specification):

| Code | Meaning |
| --- | --- |
| 0x4210 | Device temperature over-run |
| 0x5000 | Device hardware fault |
| 0x6320 | Parameter error |
| 0x7710 | Short circuit |
| 0x8C10 | Process variable range over-run |
| 0x8C20 | Measurement range over-run |

Masters usually forward events to the upper network as diagnostic alarms (for example as PROFINET alarms or vendor-specific diagnosis objects), and they can also log them locally.

---

### Parameter Management

#### IODD (IO Device Description)

The IODD is an XML file (with accompanying images and text files, packaged for distribution) that describes the device in a vendor-neutral way. Its major parts are:

- **Device identity:** vendor ID, device ID, names, text, version.
- **Device function:** parameters (variable collection), process data layout, supported commands, events, and the user interface menus for the engineering tool.
- **External text collection:** translated strings.
- **Communication profile:** supported baud rate, minimum cycle time, M-sequence capability, ISDU support.

An illustrative and simplified fragment (structure only, not a complete valid IODD):

```xml
<ProcessDataIn id="PD_In" bitLength="32">
  <Datatype xsi:type="RecordT" bitLength="32">
    <RecordItem subindex="1" bitOffset="16">
      <SimpleDatatype xsi:type="IntegerT" bitLength="16"/>
      <Name textId="TN_Distance"/>
    </RecordItem>
    <RecordItem subindex="2" bitOffset="4">
      <SimpleDatatype xsi:type="UIntegerT" bitLength="12"/>
      <Name textId="TN_SignalStrength"/>
    </RecordItem>
    <RecordItem subindex="3" bitOffset="1">
      <SimpleDatatype xsi:type="BooleanT" bitLength="1"/>
      <Name textId="TN_SSC2"/>
    </RecordItem>
    <RecordItem subindex="4" bitOffset="0">
      <SimpleDatatype xsi:type="BooleanT" bitLength="1"/>
      <Name textId="TN_SSC1"/>
    </RecordItem>
  </Datatype>
</ProcessDataIn>
```

Practical points:

- Public IODD repositories (the community operates an IODD finder) allow lookup by vendor and device ID.
- IODD files are version-specific. A firmware change can require a new IODD.
- Engineering tools can validate an IODD against the schema and run a consistency check. Vendors supply IODDs, and the quality of the file affects the commissioning experience.

#### Data Storage

Data Storage keeps a backup of the device parameters in the master.

1. After a parameter change on the device (through ISDU or local controls), the device raises an upload request through an event or a flag.
2. The master uploads the parameter set into its storage.
3. When a device is replaced with an identical type, the master detects an empty or different parameter set and downloads the stored parameters to the new device.

Notes:

- The device defines a maximum storage size (limited, on the order of kilobytes) and a checksum used to detect changes.
- Masters allow the function to be disabled, set to backup and restore, or set to restore only. Naming varies.
- Device Access Locks (index 0x000C) let a device restrict parameter writes, data storage, and local operation, which helps prevent unintended changes.

#### Profiles

The IO-Link Community defines profiles that standardize device behavior on top of the interface:

- **Smart Sensor Profile:** standardizes measurement data channels and switching signal channels (thresholds, hysteresis, modes) and the layout of process data, which makes devices of the same kind interchangeable.
- **Common Profile:** common parameters and identification.
- **Firmware Update Profile:** a standard way to transfer firmware images to a device through IO-Link.
- **Binary Data Channel and BLOB transfer:** transfer of larger data objects using the ISDU channel.
- **Device Identification:** standardized identification parameters, which supports device discovery.

---

### IO-Link Master Architecture and Fieldbus Integration

#### Master Design

An IO-Link master contains:

- **Port transceivers:** integrated circuits that handle the C/Q line, wake-up pulse, current limiting, and short-circuit protection. Examples of commercially available parts include the Analog Devices MAX14819 (master) and Texas Instruments TIOL111 (device) families, so check current availability and datasheets.
- **Master stack:** firmware implementing the data-link layer state machines, ISDU handling, events, data storage, and the application layer.
- **Gateway function:** maps port process data to the upper network and exposes acyclic access, diagnostics, and configuration.
- **Form factors:** IP67 block modules mounted in the field, IP20 DIN-rail modules for cabinets, and master cards that plug into a controller backplane. Some robot tool changers and end-of-arm tooling integrate a compact master.

#### Integration Paths

| Upper network | Cyclic data | Acyclic access to ISDU | Remarks |
| --- | --- | --- | --- |
| PROFINET | Process image of each port | Record data services, typically wrapped by a function block from the master vendor | Widely supported, with GSDML files for masters |
| EtherNet/IP | Assembly objects | CIP explicit messaging | Vendor EDS files |
| EtherCAT | PDO mapping | CoE (CANopen over EtherCAT) objects | ESI files |
| Modbus TCP | Registers | Vendor-specific register map | Simple to use with generic gateways |
| OPC UA | Information model | Methods and variables | An OPC UA companion specification for IO-Link exists, and support depends on the master [Unverified] |
| REST / JSON, MQTT | On demand or published | Via vendor API | Vendor-specific, typically used for IT integration and condition monitoring |

Acyclic ISDU access from a PLC normally goes through a function block supplied by the master or PLC vendor. Parameter names and calling conventions differ, so consult the master's integration guide.

#### End-to-End Latency

Process data from the device are not synchronized with the upper network cycle, so the worst-case age of a value at the PLC is the sum of several asynchronous stages:

$$L_{worst} \approx t_{sense} + T_{IOL} + t_{gw} + T_{bus} + T_{PLC}$$

where $t_{sense}$ is device internal sampling and processing time, $T_{IOL}$ is the IO-Link cycle time, $t_{gw}$ is master gateway processing time, $T_{bus}$ is the upper network cycle, and $T_{PLC}$ is the controller scan or task period.

**Example**

- $t_{sense} = 1$ ms, $T_{IOL} = 2$ ms, $t_{gw} = 0.5$ ms [Inference], $T_{bus} = 4$ ms, $T_{PLC} = 5$ ms.

$$L_{worst} \approx 1 + 2 + 0.5 + 4 + 5 = 12.5\,\text{ms}$$

For hard real-time requirements (for example precise position capture on a fast conveyor), use a dedicated hardware input, a sensor with an encoder or time-stamping feature, or a synchronous protocol rather than relying on IO-Link process data alone. IO-Link does not itself provide synchronized timestamps across ports.

#### Decoding Process Data in the Controller

The sensor in the earlier IODD fragment sends 4 bytes: a signed 16-bit distance in mm (bits 16 to 31), a 12-bit signal strength (bits 4 to 15), and two switching flags (bits 1 and 0).

**Example (IEC 61131-3 Structured Text)**

```iecst
VAR
    raw       : DWORD;   (* 4 bytes of PD in as delivered by the master mapping *)
    distance  : INT;
    strength  : UINT;
    ssc1      : BOOL;
    ssc2      : BOOL;
END_VAR

(* Byte order depends on the PLC and fieldbus mapping, swap bytes if required *)
distance := WORD_TO_INT(DWORD_TO_WORD(SHR(raw, 16)));
strength := WORD_TO_UINT(DWORD_TO_WORD(SHR(raw, 4)) AND 16#0FFF);
ssc1     := (raw AND 16#00000001) <> 0;
ssc2     := (raw AND 16#00000002) <> 0;
```

**Example (Python)**

```python
import struct

def decode_pd_in(pd_bytes: bytes) -> dict:
    """Decode a 4-byte big-endian IO-Link process data word (layout from the IODD)."""
    (raw,) = struct.unpack(">I", pd_bytes)
    distance = (raw >> 16) & 0xFFFF
    if distance & 0x8000:            # sign-extend 16-bit value
        distance -= 0x10000
    return {
        "distance_mm": distance,
        "signal_strength": (raw >> 4) & 0x0FFF,
        "ssc1": bool(raw & 0x1),
        "ssc2": bool((raw >> 1) & 0x1),
    }

# pd_bytes would come from the master's API (vendor specific)
print(decode_pd_in(bytes.fromhex("04B00A51")))
```

**Output**

```text
{'distance_mm': 1200, 'signal_strength': 165, 'ssc1': True, 'ssc2': False}
```

Also check the port qualifier (device present, PD valid) before using the values, because stale or invalid data can otherwise look like legitimate readings.

---

### IO-Link Extensions

#### IO-Link Safety

IO-Link Safety adds a safety communication layer on top of the standard IO-Link transport, following the black-channel principle: the safety protocol does not rely on the integrity of the underlying channel and detects corruption, loss, repetition, insertion, wrong sequence, and delay with its own checks. It is intended for safety-rated devices such as light curtains, safety switches, and safety I/O, and the safety integrity level that can be reached depends on the device and system design (up to SIL 3 or PL e claims are made for compliant implementations [Unverified, verify against certification documents]). The safety master and safety devices require certified implementations, and a safety-capable upper network or safety controller is typically needed.

#### IO-Link Wireless

IO-Link Wireless replaces the cable with a 2.4 GHz radio link while keeping the IO-Link application model (process data, ISDU, events, IODD). It uses scheduled access and frequency hopping to achieve low latency (cycle times in the range of a few milliseconds are targeted) and high reliability. A wireless master (W-Master) serves several tracks, each of which serves a limited number of wireless devices, and the numbers depend on the specification version [Unverified]. Typical applications are rotating or moving machine parts, tool changers, and retrofits where cable is impractical. Battery or wireless power considerations apply to the device.

#### Condition Monitoring and Industry 4.0

Because IO-Link devices expose diagnostics and extra measured values (temperature, vibration, operating hours, counters) alongside the primary signal, they are used for predictive maintenance. A common pattern is to connect the master to the controller for control data, and use a second path (REST, MQTT, or OPC UA) from the master to an edge device or cloud service for diagnostics and analytics. This separates control traffic from monitoring traffic.

---

### AS-Interface

AS-Interface (Actuator-Sensor Interface, ASi) is a bus for binary sensors and actuators that carries power and data on one unshielded two-wire cable (the yellow flat cable with a profile that prevents reverse polarity). Devices connect by piercing contacts (insulation displacement), which allows tapping anywhere along the cable.

- **Master/slave polling:** one ASi master polls each slave in turn. The cycle time follows the number of slaves.
- **Classic slaves:** 4 bits of input and 4 bits of output per slave. Address 0 is the default for unaddressed devices, and addresses 1 to 31 are usable (31 slaves in the original specification, and 62 slaves with A/B addressing in V2.1 and later).
- **Topology:** line, tree, or star with unlimited branches, up to 100 m per segment (extendable with repeaters, subject to limits).
- **Power:** 24 V ASi power supply (a special decoupled supply) on the same cable. Additional black cable for 24 V auxiliary power for actuators is common.
- **Safety at Work:** safety devices share the same cable and communicate through a safety monitor, which suits emergency stop and guard door chains.

The polling cycle time is approximately:

$$T_{ASi} \approx (N + 1) \times 156\,\mu s$$

**Example**

- 31 slaves: $(31 + 1) \times 156\,\mu s \approx 5\,\text{ms}$.
- 62 slaves with A/B addressing: about 10 ms, because A and B slaves alternate in successive cycles.

ASi-5 is a later generation that increases the data per slave and shortens cycle times, and it can carry IO-Link devices. Check the current specification for exact data sizes and cycle times, as figures vary by profile [Unverified].

AS-Interface and IO-Link complement each other. ASi is efficient for large numbers of simple binary devices with shared cabling, while IO-Link is the choice for smart devices needing parameters and diagnostics.

---

### CANopen, DeviceNet, and Serial Sensor Links

- **CANopen:** built on CAN (Controller Area Network) with the CiA 301 application layer. Devices expose an Object Dictionary, and cyclic data move in PDOs (up to 8 bytes per CAN frame) while parameters use SDOs. Device profiles such as CiA 401 (generic I/O) and CiA 404 (measuring devices) standardize behavior. CAN is common on mobile robots, vehicles, and compact machines.
- **DeviceNet:** CIP (Common Industrial Protocol) over CAN, with 125, 250, or 500 kbit/s and up to 64 nodes. It carries 24 V bus power on the trunk cable. It remains in installed bases, while new designs tend to prefer Ethernet-based options.
- **Modbus RTU:** a master/slave protocol over RS-485 multidrop. It is simple and widely supported on meters, drives, and instruments, but lacks a device description mechanism, so register maps come from documentation.
- **SSI and BiSS-C:** synchronous serial interfaces used to read absolute encoder positions. The master clocks the data out of the encoder. BiSS-C is an open protocol that adds bidirectional communication and higher speeds. They are used inside servo loops rather than as general sensor networks.

---

### Single Pair Ethernet and APL

Single Pair Ethernet (SPE) brings Ethernet to the sensor level over one twisted pair.

- **10BASE-T1L (IEEE 802.3cg):** 10 Mbit/s full duplex, point-to-point, link lengths up to 1000 m, optional power over the data line (Power over Data Line, PoDL).
- **10BASE-T1S (IEEE 802.3cg):** 10 Mbit/s, short reach (around 25 m) multidrop segments, with a collision-avoidance scheme for deterministic access (PLCA).
- **APL (Advanced Physical Layer):** an Ethernet physical layer for process plants based on 10BASE-T1L, with intrinsic safety support for hazardous areas.
- **Connectors:** the industrial SPE connector family is standardized in IEC 63171.

SPE and IO-Link address different needs. IO-Link is optimized for very small, low-cost devices with a mature ecosystem, whereas SPE offers native IP connectivity and longer reach. Both are expected to coexist, and the relative adoption is still evolving [Speculation].

---

### Design Guidance

#### Selecting a Sensor Level Technology

```mermaid
flowchart TD
    A["Start: new sensor or actuator group"] --> B{"Needs parameters, diagnostics, or multi-byte data?"}
    B -->|"Yes"| C{"Device available with IO-Link?"}
    C -->|"Yes"| D["Use IO-Link via master ports"]
    C -->|"No"| E["Use a device with fieldbus or Ethernet interface"]
    B -->|"No"| F{"Many binary devices spread along a line?"}
    F -->|"Yes"| G["AS-Interface with shared yellow cable"]
    F -->|"No"| H["Discrete 24 V, possibly through IO-Link I/O hubs"]
    D --> I{"Safety function required?"}
    I -->|"Yes"| J["Use certified safety devices: IO-Link Safety or ASi Safety at Work"]
    I -->|"No"| K["Standard IO-Link devices"]
```

Practical considerations beyond protocol features:

- **Device availability:** the ecosystem decides most choices, so check that the sensors, valves, and tooling you need exist for the technology.
- **Cabling cost:** IO-Link uses one cable per device, so the cabling is star-shaped, which is simple but needs more cable than a bus.
- **Controller and master support:** confirm the master supports the upper network and any acyclic access method your application needs.

#### Cable and Power Budgeting

- **Voltage drop:** $V_{drop} = I \times R_{loop}$. For a 20 m cable with 0.34 mm² copper conductors (about 0.052 ohm per metre per conductor), the loop resistance is about $2 \times 20 \times 0.052 \approx 2.1\,\Omega$. At 200 mA the drop is about 0.42 V, which is acceptable for a 24 V supply but should be included in the budget when the master supply is near its lower limit.
- **Port current:** keep the sum of device currents within both the per-port limit and the total master supply limit.

$$I_{total} = \sum_{i=1}^{n} I_{port,i} \le I_{supply}$$

- **Actuators:** use Class B ports or separate power for devices with high or switched load, so that actuator switching does not disturb the sensor supply.
- **Cable length:** respect the 20 m limit. For longer distances, place the master closer to the devices (field-mounted IP67 master) rather than extending the cable.

#### Layout and EMC

- Place IP67 masters near clusters of devices to shorten cables, and run the upstream Ethernet link as the long distance.
- Keep unshielded IO-Link cables away from motor power cables and drives, and use shielded cable where interference is expected.
- Use consistent connector coding, and label cables with port and device identifiers.
- Make sure the sensor 0 V reference and shielding concept match the machine grounding plan.

#### Parameter and Change Management

- Enable Data Storage where tool-free replacement is desired, and test the replacement procedure during commissioning.
- Set the inspection level deliberately. Strict checking prevents wrong-device installation, while permissive checking eases maintenance.
- Archive IODD files and device parameter sets with the project, and record the firmware revision of each device.
- Use the application, function, and location tags to document devices in the system.

#### Security Considerations

IO-Link itself has no built-in authentication or encryption, so security relies on the surrounding system.

- Restrict access to the master's network and management interfaces (segmentation, authentication, disabled unused services).
- Use Device Access Locks to limit local and remote parameter changes where appropriate.
- Treat firmware updates through IO-Link as a controlled process.

---

### Commissioning Workflow

1. Collect the IODD files for all devices and the GSDML, EDS, or ESI file for the master.
2. Import them into the engineering tool, and add the master to the upper network configuration.
3. Configure each port: mode (IO-Link, DI, DO, or deactivated), inspection level, data storage behavior, and cycle time (minimum or fixed).
4. Map process data into the PLC process image, and define the data types according to the IODD.
5. Download the configuration and connect the devices.
6. Observe each port's start-up and confirm the state reaches OPERATE with valid process data.
7. Parameterize devices (thresholds, modes, teach-in) through the engineering tool or ISDU function blocks.
8. Verify data storage by reading the stored parameters, then test a device replacement.
9. Record the final configuration, the port assignments, and the IODD versions.

---

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Port stays in wait or shows no device | Wrong wiring, polarity, supply too low, cable too long, device does not support IO-Link | Measure 24 V at the device, check pin 4, try DI mode to see if the device switches |
| Device found but compatibility error | Inspection level too strict, wrong device or revision, stale IODD | Compare Vendor ID, Device ID, and revision against configuration |
| Frequent communication restarts | EMC interference, damaged cable, marginal supply | Check cable routing and shield, review master port error counters |
| Process data present but values wrong | Byte order or bit offset mismatch, wrong IODD version | Compare raw bytes with the IODD layout, check endianness in the PLC mapping |
| Parameter writes fail | Device Access Locks, wrong index or data type, ISDU timeout | Read index 0x000C, check ISDU error codes in the master response |
| Replaced device does not receive parameters | Data storage disabled, device not empty, different device type | Check storage mode and stored checksum, verify the device matches the inspection level |
| Long delay on parameter reads | Slow baud rate, small OD window, long cycle time | Compute ISDU time, consider COM3 or a shorter cycle |
| Intermittent PD invalid flag | Device internal error or sensor out of range | Read events and device status, check the port qualifier |

Useful tools:

- The master's web interface or diagnostic objects, which usually show port state, error counters, and events.
- Dedicated IO-Link tester or analyzer tools that capture the C/Q line, when available.
- Controller-side logging of port qualifier bits and event alarms.

---

### Common Pitfalls

- Assuming IO-Link is a bus and attempting to daisy-chain devices. Each port serves one device, and branching requires an IO-Link hub that presents itself as one device.
- Exceeding the 20 m cable limit, or ignoring the voltage drop on long runs.
- Setting a cycle time shorter than the slowest device's minimum cycle time, or forgetting that each device may have a different minimum.
- Ignoring the port qualifier and using process data that are flagged invalid.
- Mixing up byte order or bit offsets when decoding process data, especially across different PLC and fieldbus mappings.
- Relying on IO-Link process data for synchronized, time-critical measurements across several sensors.
- Disabling Data Storage and later discovering that replaced devices need manual re-teaching.
- Using outdated IODD files after a device firmware update.
- Overloading the master supply by summing device currents without checking the total budget.
- Treating the vendor-advertised minimum cycle times as design values without validating them on the actual device and master combination.

**Conclusion**

Sensor level networks bring digital communication, diagnostics, and remote parameterization to the lowest tier of an automation system. IO-Link has become the standard approach for smart sensors and actuators because it keeps the cabling simple and backward compatible through SIO mode, while adding process data, acyclic parameters, events, standardized device descriptions, and automatic parameter backup. AS-Interface remains effective for large numbers of simple binary devices on a shared cable, and CANopen, DeviceNet, serial links, and emerging Single Pair Ethernet cover other needs. A good design selects the technology per device group, budgets cable length, supply current, and latency, uses IODD and Data Storage consistently, and validates timing and behavior on the actual masters and devices.

**Related Topics**

- IEC 61131-9 (SDCI) specification structure
- IODD authoring and validation
- IO-Link Safety and safety communication layers
- IO-Link Wireless architecture
- AS-Interface Safety at Work and ASi-5
- CANopen CiA 401 and CiA 404 profiles
- Modbus RTU and RS-485 physical layer design
- SSI and BiSS-C encoder interfaces
- Single Pair Ethernet (IEEE 802.3cg) and Advanced Physical Layer
- OPC UA companion specification for IO-Link
- PROFINET, EtherNet/IP, and EtherCAT master integration
- Condition monitoring and predictive maintenance architectures

**Next Steps**

- Build a small test bench with an IO-Link master and two devices, and measure port start-up time and ISDU transfer time at different cycle times.
- Write a timing and power budget worksheet using the formulas above, for a target machine with a given number of ports.
- Import IODD files into an engineering tool, and practice the Data Storage replacement procedure.
- Compare IO-Link, AS-Interface, and Single Pair Ethernet for a sample robotic cell layout.