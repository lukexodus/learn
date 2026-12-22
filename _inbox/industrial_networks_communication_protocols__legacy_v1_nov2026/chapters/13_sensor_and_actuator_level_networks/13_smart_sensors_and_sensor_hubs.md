## Smart Sensors and Sensor Hubs


### Overview

A **smart sensor** combines a sensing element with signal conditioning, analog-to-digital conversion, a microcontroller, and a digital communication interface in one housing. Beyond measuring, it linearizes and compensates its own signal, stores identification and calibration data, monitors its own health, and exchanges parameters and diagnostics over a digital link. A conventional sensor delivers only a raw analog signal or a switching contact.

A **sensor hub** aggregates several sensors or sensor-level signals and presents them upstream through a single connection. The term covers several device classes:

- Passive junction boxes that only merge wiring.
- **IO-Link masters**, which terminate several smart-sensor ports and bridge them to a fieldbus or Ethernet network.
- **IO-Link I/O hubs**, which collect many simple binary or analog signals behind one IO-Link port.
- **Edge gateways** that collect, pre-process, and publish data to IT systems.
- Low-power **embedded sensor hubs** (microcontroller coprocessors) inside a single device that manage sensors and perform fusion.

**IO-Link**, standardized as IEC 61131-9 (SDCI, Single-drop Digital Communication Interface), is the most widely used smart-sensor link at the sensor and actuator level. It is a point-to-point, three-wire, 24 V serial connection between a device and an IO-Link master. This reference therefore uses IO-Link as the main concrete protocol and also covers IEEE 1451, wireless links, Ethernet-based sensor networking, and IT/OT data integration.

```mermaid
flowchart TB
    subgraph FIELD["Field level"]
        S1["Smart sensor (IO-Link)"]
        S2["Smart sensor (IO-Link)"]
        B1["Binary sensors"]
        H1["IO-Link I/O hub"]
        B1 --> H1
    end
    M["IO-Link master / sensor hub gateway"]
    S1 -->|"IO-Link"| M
    S2 -->|"IO-Link"| M
    H1 -->|"IO-Link"| M
    M -->|"PROFINET, EtherNet/IP, EtherCAT"| PLC["PLC / controller"]
    M -->|"OPC UA, MQTT"| EDGE["Edge / IIoT platform"]
    EDGE --> UP["SCADA, MES, analytics"]
```

**Key Points**

- A smart sensor transmits a **digital, scaled, validated value** plus status, so conversion errors and noise pickup of analog transmission are removed.
- Smart sensors carry an **electronic datasheet** (identification, parameters, diagnostics), enabling automatic commissioning and device replacement.
- IO-Link transports three kinds of data: cyclic **process data**, acyclic **service data** (ISDU), and **events**.
- A sensor hub is both a **physical concentrator** (fewer cables and I/O points) and a **logical gateway** (protocol conversion, buffering, pre-processing, security boundary).
- Bandwidth-limited sensor links need **edge feature extraction** rather than raw streaming for high-rate signals such as vibration.
- Typical upstream integration paths are fieldbus or industrial Ethernet to a PLC, and OPC UA or MQTT to IT systems. The two paths can operate in parallel.

### Smart Sensor Architecture

#### Functional Blocks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Smart Sensor Functional Blocks (svg_diagram)</text>
<rect x="20" y="60" width="100" height="60" rx="6" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="70" y="88" text-anchor="middle" fill="currentColor">Transducer</text>
<text x="70" y="104" text-anchor="middle" fill="currentColor">(sensing element)</text>
<rect x="150" y="60" width="100" height="60" rx="6" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="200" y="88" text-anchor="middle" fill="currentColor">Analog front</text>
<text x="200" y="104" text-anchor="middle" fill="currentColor">end</text>
<rect x="280" y="60" width="100" height="60" rx="6" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="330" y="95" text-anchor="middle" fill="currentColor">ADC</text>
<rect x="410" y="60" width="120" height="60" rx="6" fill="none" stroke="#c05621" stroke-width="2" />
<text x="470" y="88" text-anchor="middle" fill="currentColor">MCU / DSP</text>
<text x="470" y="104" text-anchor="middle" fill="currentColor">firmware</text>
<rect x="560" y="60" width="130" height="60" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="625" y="88" text-anchor="middle" fill="currentColor">Communication</text>
<text x="625" y="104" text-anchor="middle" fill="currentColor">interface (PHY)</text>
<line x1="120" y1="90" x2="150" y2="90" stroke="currentColor" stroke-width="2" />
<polygon points="150,90 141,85 141,95" fill="currentColor" />
<line x1="250" y1="90" x2="280" y2="90" stroke="currentColor" stroke-width="2" />
<polygon points="280,90 271,85 271,95" fill="currentColor" />
<line x1="380" y1="90" x2="410" y2="90" stroke="currentColor" stroke-width="2" />
<polygon points="410,90 401,85 401,95" fill="currentColor" />
<line x1="530" y1="90" x2="560" y2="90" stroke="currentColor" stroke-width="2" />
<polygon points="560,90 551,85 551,95" fill="currentColor" />
<line x1="435" y1="120" x2="435" y2="155" stroke="currentColor" stroke-width="1.5" />
<line x1="505" y1="120" x2="505" y2="155" stroke="currentColor" stroke-width="1.5" />
<rect x="380" y="155" width="110" height="50" rx="6" fill="none" stroke="#718096" stroke-width="1.5" />
<text x="435" y="176" text-anchor="middle" fill="currentColor">NVM</text>
<text x="435" y="192" text-anchor="middle" fill="currentColor">calibration, IDs</text>
<rect x="500" y="155" width="110" height="50" rx="6" fill="none" stroke="#718096" stroke-width="1.5" />
<text x="555" y="176" text-anchor="middle" fill="currentColor">Diagnostics</text>
<text x="555" y="192" text-anchor="middle" fill="currentColor">self-monitoring</text>
<rect x="20" y="155" width="230" height="50" rx="6" fill="none" stroke="#718096" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="135" y="176" text-anchor="middle" fill="currentColor">Power management</text>
<text x="135" y="192" text-anchor="middle" fill="currentColor">(24 V line, loop, or battery)</text>
</svg>

| Block | Role |
| --- | --- |
| Transducer | Converts the physical quantity (pressure, temperature, distance, vibration) to an electrical quantity |
| Analog front end | Amplification, filtering, excitation, and anti-alias filtering |
| ADC | Converts to digital counts. Resolution and sample rate set the achievable performance |
| MCU or DSP | Scaling, linearization, temperature compensation, filtering, feature extraction, protocol stack |
| Non-volatile memory | Calibration coefficients, serial number, parameter set, application tag |
| Diagnostics | Supply, internal temperature, signal-quality, and plausibility monitoring |
| Communication interface | Physical layer and protocol (for example IO-Link, Ethernet-APL, wireless) |

#### Typical Smart Functions

- **Linearization and compensation:** correct non-linearity, temperature drift, and cross-sensitivity using stored coefficients.
- **Scaling to engineering units:** the device outputs bar, mm, or °C rather than raw counts.
- **Filtering and averaging:** digital filters, damping, and oversampling.
- **Threshold and switching logic:** setpoints, hysteresis, windows, and teach-in.
- **Self-diagnostics:** detection of out-of-range signals, internal faults, and aging indicators.
- **Identification:** vendor, product, serial number, hardware and firmware revision.
- **Parameterization:** remote configuration and backup of device settings.
- **Event generation:** asynchronous notification of warnings and errors, independent of the cyclic data.

#### Digital Resolution, Oversampling, and Compensation

The quantization step of an $N$-bit converter with full-scale range $V_{FS}$ is:

$$\text{LSB}=\frac{V_{FS}}{2^{N}}$$

Averaging $\text{OSR}$ samples of white, uncorrelated noise reduces noise by $\sqrt{\text{OSR}}$ and increases the effective resolution:

$$N_{eff}=N+\tfrac{1}{2}\log_{2}(\text{OSR})$$

Two-point calibration maps raw counts $r$ to the physical quantity $x$ using two reference points $(r_1,x_1)$ and $(r_2,x_2)$:

$$G=\frac{x_2-x_1}{r_2-r_1},\qquad x=x_1+G\,(r-r_1)$$

A first-order temperature correction of offset drift subtracts a term proportional to the temperature deviation from a reference temperature $T_{ref}$:

$$x_c=x-k_T\,(T-T_{ref})$$

**Example**

A 12-bit ADC spans 0 to 10 bar:

$$\text{LSB}=\frac{10}{4096}\approx0.00244\ \text{bar}$$

With $\text{OSR}=16$ the effective resolution becomes $12+\tfrac{1}{2}\log_{2}16=14$ bits, so:

$$\text{LSB}_{eff}=\frac{10}{16384}\approx0.00061\ \text{bar}$$

This holds only if the noise is white and large enough to dither the converter, and the sensor's accuracy is a separate matter from its resolution.

**Example**

Two-point calibration with temperature compensation. The calibration points are 1000 counts for 0 bar and 3000 counts for 10 bar, and the offset temperature coefficient is 0.002 bar/°C relative to 25 °C:

```python
R1, X1 = 1000, 0.0      # counts, bar
R2, X2 = 3000, 10.0
GAIN = (X2 - X1) / (R2 - R1)   # 0.005 bar/count
KT = 0.002                     # bar per degC offset drift
T_REF = 25.0

def pressure_bar(raw, temp_c):
    x = X1 + GAIN * (raw - R1)
    return x - KT * (temp_c - T_REF)

# Raw count read at 45 degC when the true pressure is 5.00 bar
print(round(pressure_bar(2008, 45.0), 3))
```

**Output**

```text
5.0
```

Uncompensated, the reading would be $0.005\times1008=5.04$ bar. The temperature correction removes the $0.04$ bar drift.

#### Embedded Sensor Hub (Inside a Device)

Multi-sensor devices (for example a condition-monitoring sensor with an accelerometer, gyroscope, and temperature element) often contain a low-power **embedded sensor hub**. This is a small coprocessor or a sensor-integrated engine that manages sensors over short board-level buses (I²C, SPI, or I3C) while the main processor sleeps. Sensors buffer samples in a **FIFO** and raise an interrupt at a configurable **watermark**.

$$t_{fill}=\frac{D}{f_{ODR}}$$

Here $D$ is the FIFO depth in samples and $f_{ODR}$ is the output data rate.

**Example**

A FIFO holds $D=1024$ samples at $f_{ODR}=1600\ \text{Hz}$, so $t_{fill}=0.64\ \text{s}$. A watermark at 512 samples wakes the main processor about every $0.32\ \text{s}$, and a margin remains for wake-up latency.

Sensor fusion often uses a complementary filter to merge a drifting but smooth gyroscope rate $\omega_k$ with a noisy but drift-free accelerometer angle $\theta_{acc,k}$:

$$\hat{\theta}_k=\alpha\left(\hat{\theta}_{k-1}+\omega_k\,\Delta t\right)+(1-\alpha)\,\theta_{acc,k}$$

with $0<\alpha<1$ close to 1.

### From Analog Signals to Smart Devices

| Generation | Interface | Characteristics |
| --- | --- | --- |
| Analog current loop | 4–20 mA | One value per pair of wires, noise-tolerant, no diagnostics or parameters |
| HART | 4–20 mA plus FSK digital signal | Adds parameters and diagnostics over the same pair, slow digital channel |
| Digital fieldbus | PROFIBUS PA, CANopen (CiA 404 measuring devices profile), Modbus | Multidrop, richer data, device profiles |
| Point-to-point smart link | IO-Link | Per-port 24 V link, cyclic plus acyclic data, parameter backup |
| Ethernet-based | Ethernet-APL (10BASE-T1L), 10BASE-T1S single-pair Ethernet | IP connectivity to the sensor, long reach or short multidrop |
| Wireless | WirelessHART (IEC 62591), ISA100.11a (IEC 62734), IO-Link Wireless, LoRaWAN, Bluetooth LE | Cable-free sensors, trade-offs in latency, battery life, and determinism |

**Ethernet-APL** (Advanced Physical Layer) carries 10 Mbit/s Ethernet over a single twisted pair using 10BASE-T1L (IEEE 802.3cg), with reach up to about 1000 m and power delivery suitable for hazardous areas. It brings Ethernet to field instruments in process plants.

### IEEE 1451 Smart Transducer Model

**IEEE 1451** is a family of standards describing a vendor-independent smart transducer interface. Its central ideas are used, in various forms, by later industrial sensor protocols.

- **TEDS (Transducer Electronic Data Sheet):** machine-readable data stored in or associated with the transducer, describing its identity, calibration, and measurement characteristics.
- **TIM (Transducer Interface Module):** the sensor or actuator side, including signal conditioning, ADC, and TEDS.
- **NCAP (Network Capable Application Processor):** the network side, which reads TEDS and exposes the transducer over a network.
- Sub-standards address the common functions and TEDS formats (1451.0), NCAP information model (1451.1), point-to-point and multidrop transducer buses (1451.2 and 1451.3), mixed-mode analog sensors with TEDS (1451.4), wireless (1451.5), and RFID (1451.7). The list is not exhaustive.

In IO-Link the equivalent of a TEDS is the combination of the device's identification parameters and its **IODD** description file.

### IO-Link in Detail

#### Topology and Physical Layer

- **Point-to-point:** one device per master port.
- **Wiring:** three conductors carry **L+** (24 V), **L−** (ground), and **C/Q** (bidirectional communication and switching line). Cables can be up to 20 m (unshielded, standard 3-wire).
- **Port classes:** Class A uses pins 1 (L+), 3 (L−), and 4 (C/Q) of an M12 connector, with pins 2 and 5 free for device-specific use. Class B adds an auxiliary power supply (pins 2 and 5) for actuators that need extra power, isolated from the sensor supply.
- **Operating modes of a port:** **SIO** (standard I/O, the device acts as a simple switching sensor on C/Q), **IO-Link communication mode**, or inactive.
- **Signaling:** 24 V levels on C/Q, with the master initiating all communication and the device only replying.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<text x="360" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">IO-Link System Topology (svg_diagram)</text>
<rect x="20" y="30" width="130" height="50" rx="6" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="85" y="60" text-anchor="middle" fill="currentColor">PLC / controller</text>
<rect x="330" y="30" width="160" height="50" rx="6" fill="none" stroke="#c05621" stroke-width="2" />
<text x="410" y="52" text-anchor="middle" fill="currentColor">IO-Link master</text>
<text x="410" y="68" text-anchor="middle" fill="currentColor">(sensor hub gateway)</text>
<line x1="150" y1="55" x2="330" y2="55" stroke="currentColor" stroke-width="2" />
<text x="240" y="46" text-anchor="middle" fill="currentColor">Fieldbus / Ethernet</text>
<line x1="410" y1="80" x2="85" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="410" y1="80" x2="235" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="410" y1="80" x2="390" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="410" y1="80" x2="545" y2="170" stroke="currentColor" stroke-width="1.5" />
<text x="580" y="115" fill="currentColor">IO-Link, 3 wire</text>
<text x="580" y="131" fill="currentColor">up to 20 m per port</text>
<rect x="20" y="170" width="130" height="50" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="85" y="192" text-anchor="middle" fill="currentColor">Distance sensor</text>
<text x="85" y="208" text-anchor="middle" fill="currentColor">(measuring)</text>
<rect x="170" y="170" width="130" height="50" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="235" y="192" text-anchor="middle" fill="currentColor">Pressure and</text>
<text x="235" y="208" text-anchor="middle" fill="currentColor">temperature sensor</text>
<rect x="320" y="170" width="140" height="50" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="390" y="192" text-anchor="middle" fill="currentColor">IO-Link</text>
<text x="390" y="208" text-anchor="middle" fill="currentColor">I/O hub</text>
<rect x="480" y="170" width="130" height="50" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="545" y="192" text-anchor="middle" fill="currentColor">Valve manifold</text>
<text x="545" y="208" text-anchor="middle" fill="currentColor">(actuator)</text>
<line x1="390" y1="220" x2="340" y2="258" stroke="currentColor" stroke-width="1.2" />
<line x1="390" y1="220" x2="390" y2="258" stroke="currentColor" stroke-width="1.2" />
<line x1="390" y1="220" x2="440" y2="258" stroke="currentColor" stroke-width="1.2" />
<text x="390" y="278" text-anchor="middle" fill="currentColor">Binary sensors and actuators</text>
</svg>

**Wiring example.** The round-trip voltage drop on an L+/L− pair is:

$$\Delta V=I\cdot2\rho\frac{L}{A}$$

For copper ($\rho\approx0.0175\ \Omega\,\text{mm}^2/\text{m}$), a 20 m cable with $A=0.34\ \text{mm}^2$, and $I=0.2\ \text{A}$:

$$\Delta V=0.2\times2\times0.0175\times\frac{20}{0.34}\approx0.41\ \text{V}$$

Design the supply with this drop, plus the master's output tolerance, in mind. Devices must still operate at the lowest voltage they will see.

#### Communication Speeds and Timing

IO-Link defines three transmission rates, each tied to a minimum cycle time. Each byte is sent as an 11-bit UART frame (start bit, 8 data bits, even parity bit, stop bit).

| Mode | Baud rate | Minimum cycle time (as specified) |
| --- | --- | --- |
| COM1 | 4.8 kbaud | 18 ms |
| COM2 | 38.4 kbaud | 2.3 ms |
| COM3 | 230.4 kbaud | 0.4 ms |

$$t_{frame}=\frac{11}{f_{baud}},\qquad t_{msg}\approx N_{bytes}\cdot t_{frame}$$

**Example**

A cyclic message that exchanges 7 bytes in total on the wire (master and device combined):

```python
BAUD = {"COM1": 4800, "COM2": 38400, "COM3": 230400}
BITS_PER_FRAME = 11
N_BYTES = 7

for name, baud in BAUD.items():
    t_frame = BITS_PER_FRAME / baud
    t_msg = N_BYTES * t_frame
    print(f"{name}: frame {t_frame*1e6:.1f} us, message {t_msg*1e6:.1f} us")
```

**Output**

```text
COM1: frame 2291.7 us, message 16041.7 us
COM2: frame 286.5 us, message 2005.2 us
COM3: frame 47.7 us, message 334.2 us
```

**[Inference]** This is a simplified lower bound. The standard adds inter-byte and master-to-device response delays, which is why the specified minimum cycle times are slightly larger than these figures.

#### Startup and State Sequence

At startup the master sends a **wake-up pulse** on C/Q, then negotiates a transmission rate, typically trying the highest rate first and falling back to lower ones. After reading the device's **Direct Parameter page 1**, the master checks the device identity and compares it against its configuration, optionally performs a **data storage** transfer, and moves the port through the states STARTUP, PREOPERATE, and OPERATE.

```mermaid
sequenceDiagram
    participant M as IO-Link master port
    participant D as IO-Link device
    M->>D: Wake-up pulse on C/Q
    M->>D: Try COM3, then COM2, then COM1
    D-->>M: Respond at a supported rate
    M->>D: Read Direct Parameter page 1 (cycle time, revision, IDs)
    M->>D: Compare Vendor ID and Device ID with configuration
    M->>D: Optional data storage upload or download
    M->>D: Set master cycle time, enter PREOPERATE
    M->>D: Switch to OPERATE
    loop Every cycle
        M->>D: Process data out and service data segment
        D-->>M: Process data in and service data response
    end
```

#### Data Categories

| Category | Transfer type | Content | Typical use |
| --- | --- | --- | --- |
| **Process data** | Cyclic | Up to 32 bytes per direction | Measured values, switching states, setpoints |
| **Service data (ISDU)** | Acyclic, on request | Parameters addressed by index (16 bit) and subindex (8 bit) | Configuration, identification, diagnostics |
| **Events** | Acyclic, device-initiated | Notifications, warnings, errors | Alarm reporting without polling |
| **Valid/invalid flag** | Cyclic, with process data | One bit | Marks whether the process data is currently valid |

The device-level view is described by the **IODD** (IO Device Description), an XML file supplied by the manufacturer. Engineering tools use it to display the device name and image, parameter lists, process-data layout, and event texts.

**Direct Parameter page 1** (addresses in hex) contains information needed for startup:

| Address | Content |
| --- | --- |
| 0x00 | Master command |
| 0x01 | Master cycle time |
| 0x02 | Minimum cycle time |
| 0x03 | M-sequence capability |
| 0x04 | IO-Link revision ID (0x11 for V1.1) |
| 0x05, 0x06 | Process data input and output length |
| 0x07, 0x08 | Vendor ID (16 bit) |
| 0x09 to 0x0B | Device ID (24 bit) |

Commonly used **ISDU indices**:

| Index | Content |
| --- | --- |
| 0x0002 | System Command |
| 0x0003 | Data Storage Index |
| 0x000C | Device Access Locks |
| 0x0010 | Vendor Name |
| 0x0012 | Product Name |
| 0x0013 | Product ID |
| 0x0015 | Serial Number |
| 0x0016 | Hardware Revision |
| 0x0017 | Firmware Revision |
| 0x0018 | Application Specific Tag |
| 0x0024 | Device Status |
| 0x0025 | Detailed Device Status |

**Device Status** (index 0x0024) follows the self-diagnosis categories of NAMUR NE 107 (a recommendation for status signals of field devices):

| Value | Meaning |
| --- | --- |
| 0 | Device OK |
| 1 | Maintenance required |
| 2 | Out of specification |
| 3 | Function check |
| 4 | Failure |

#### Process Data Decoding

The process data layout (bit positions, scaling, and units) is defined in the device's IODD, and multi-byte values are transmitted most-significant byte first.

**Example**

Decoding a hypothetical 4-byte process-data input: a signed 16-bit distance in units of 0.1 mm, an unsigned 8-bit temperature in °C, and a status byte with two switching bits:

```python
import struct

def decode_pd(pd: bytes):
    dist_raw, temp_c, status = struct.unpack(">hBB", pd)
    return {
        "distance_mm": dist_raw * 0.1,
        "temperature_c": temp_c,
        "out1": bool(status & 0x01),
        "out2": bool(status & 0x02),
    }

print(decode_pd(bytes([0x01, 0xF4, 0x1E, 0x01])))
```

**Output**

```text
{'distance_mm': 50.0, 'temperature_c': 30, 'out1': True, 'out2': False}
```

**Note:** The layout above is illustrative. Always take bit offsets, data types, and scaling from the device's IODD.

#### Profiles and Standardized Functions

- **Smart Sensor Profile:** standardizes measuring data channels, binary data channels, switching signal channels (setpoints and hysteresis), and teach channels, so that comparable sensors from different vendors behave the same way.
- **Common Profile:** standardizes functions such as device identification, process data variable descriptions, and firmware update.
- **Data Storage:** the master can hold a copy of a device's parameter set. If a device is replaced with the same type, the master can download the stored parameters automatically, so replacement does not require an engineering tool.
- **Validation levels:** the master can check no identity, type compatibility, or full identity (vendor ID, device ID, and optionally serial number) at startup. Exact options depend on the master and specification version.

#### IO-Link Safety and IO-Link Wireless

- **IO-Link Safety** is an extension that transports safety-relevant data over the same link using the **black channel** principle (the safety layer treats the standard communication path as untrusted and protects data end-to-end). It targets applications up to SIL 2 or PL d with a safety-capable master and safe devices.
- **IO-Link Wireless** replaces the cable with a 2.4 GHz radio link between a wireless master and devices, for moving or hard-to-cable parts. **[Unverified]** Cycle times in the region of 5 ms and device counts per master are quoted by the community, but check the current specification.

### Sensor Hubs

#### Types and Roles

| Hub type | Intelligence | Function | Typical use |
| --- | --- | --- | --- |
| Passive junction box | None | Wiring concentration (multi-port M12 to one multi-wire cable) | Reduce home-run cabling for binary sensors |
| IO-Link I/O hub | Device-level | Many binary or analog points behind one IO-Link port | Bulk digital I/O in tight machine spaces |
| IO-Link master | Gateway | Terminates IO-Link ports, maps process data to fieldbus, hosts parameter storage | Standard integration of smart sensors |
| Fieldbus remote I/O block | Fieldbus slave | Digital and analog I/O in IP67 housings with a fieldbus interface | Distributed machine I/O |
| Edge gateway | Compute | Collects data from IO-Link, Modbus, OPC UA, and analog sources. Normalizes, buffers, and publishes to IT systems | Condition monitoring, retrofit, OEE |
| Wireless hub | Gateway | Aggregates battery or energy-harvesting sensors over a radio network | Moving or remote assets |
| Embedded sensor hub | Coprocessor | Sensor management and fusion inside a device | Multi-sensor smart devices |

#### Hub Data Path

```mermaid
flowchart LR
    ACQ["Acquisition: IO-Link, Modbus, analog, wireless"] --> NORM["Normalize: scaling, units, quality codes"]
    NORM --> BUF["Buffer: store-and-forward"]
    BUF --> PROC["Process: filter, features, rules"]
    PROC --> FB["Fieldbus path to PLC"]
    PROC --> IT["IT path: MQTT or OPC UA"]
    MGMT["Management: configuration, firmware, security"] -.-> ACQ
    MGMT -.-> PROC
    MGMT -.-> IT
```

Typical hub functions include:

- **Protocol conversion** between sensor-level links and fieldbus, industrial Ethernet, or IT protocols.
- **Aggregation** of many small messages into fewer, larger ones.
- **Timestamping**, ideally close to the source and from a synchronized clock.
- **Buffering and store-and-forward**, so data survives network interruptions.
- **Local logic and analytics**: thresholds, rolling statistics, rule engines, or containerized applications.
- **Security enforcement**: authentication, encryption on the uplink, and segmentation between the sensor network and the plant or IT network.
- **Parameter backup** and device replacement support.

#### Bandwidth Budgeting

The payload data rate that a hub must carry upstream is:

$$R_{payload}=\sum_{i}\frac{8\,n_i}{T_i}\ \text{bit/s}$$

where $n_i$ is the process-data size in bytes of sensor $i$ and $T_i$ is its update period.

**Example**

Eight IO-Link ports each deliver 2 bytes of process data every 5 ms:

$$R_{payload}=8\times\frac{16}{0.005}=25{,}600\ \text{bit/s}$$

This is a small load for a fieldbus or Ethernet uplink. The limiting factor is the sensor link, not the hub uplink.

A vibration sensor sampling at 25.6 kHz with 16-bit samples produces:

$$25{,}600\times16=409{,}600\ \text{bit/s}$$

A single IO-Link port cannot carry this raw stream, even at COM3 (230.4 kbaud line rate). The standard solution is **on-sensor feature extraction**. If four 16-bit features are sent every 100 ms, the rate drops to $4\times16/0.1=640\ \text{bit/s}$, a reduction of $409{,}600/640=640$ times.

**Example**

Vibration features computed over one window (root mean square, peak, crest factor, and kurtosis). A synthetic sine of unit amplitude is used so the expected values are known: RMS $=1/\sqrt{2}$, crest factor $=\sqrt{2}$, and kurtosis $=1.5$:

```python
import math

def features(x):
    n = len(x)
    mean = sum(x) / n
    d = [v - mean for v in x]
    m2 = sum(v ** 2 for v in d) / n
    m4 = sum(v ** 4 for v in d) / n
    rms = math.sqrt(sum(v ** 2 for v in x) / n)
    peak = max(abs(v) for v in x)
    return rms, peak, peak / rms, m4 / (m2 ** 2)

# 10 periods of a sine, 8 samples per period
x = [math.sin(2 * math.pi * k / 8) for k in range(80)]
rms, peak, crest, kurt = features(x)
print(f"rms={rms:.4f} peak={peak:.4f} crest={crest:.4f} kurtosis={kurt:.4f}")
```

**Output**

```text
rms=0.7071 peak=1.0000 crest=1.4142 kurtosis=1.5000
```

In practice, rising kurtosis and crest factor can indicate impulsive events such as bearing defects, while RMS tracks overall vibration energy. Alarm limits depend on the machine, and vibration severity classes are defined in the ISO 20816 series.

#### Report by Exception

To reduce traffic and storage, a hub can publish a value only when it deviates from the last published value by more than a **deadband**, and add a periodic heartbeat so the consumer knows the source is still alive.

**Example**

```python
def report_by_exception(samples, deadband):
    last, out = None, []
    for v in samples:
        if last is None or abs(v - last) >= deadband:
            out.append(v)
            last = v
    return out

data = [20.0, 20.1, 20.3, 20.6, 20.7, 21.2, 21.3, 20.5]
print(report_by_exception(data, 0.5))
```

**Output**

```text
[20.0, 20.6, 21.2, 20.5]
```

Four of eight samples are published, halving the traffic. The deadband must be smaller than the smallest change that matters to the consumer.

#### Timing, Latency, and Synchronization

End-to-end latency from the physical event to the controller is the sum of the stages:

$$L=t_{sense}+t_{proc}+t_{link}+t_{hub}+t_{net}+t_{ctrl}$$

In many implementations the sensor-link cycle runs **asynchronously** to the fieldbus cycle, so the value the controller sees can be up to one sensor-link cycle plus one bus cycle plus its own task period old. Behavior varies by master and configuration.

$$t_{age,max}\approx T_{link}+T_{bus}+T_{task}$$

**Example**

With $T_{link}=2.3\ \text{ms}$, $T_{bus}=4\ \text{ms}$, and $T_{task}=10\ \text{ms}$, the worst-case age is about $16.3\ \text{ms}$. This is a simplified estimate that ignores jitter and processing delays.

For multi-sensor correlation (for example comparing vibration on two machines), timestamps should come from synchronized clocks. **IEEE 1588 PTP** (Precision Time Protocol) distributes time over Ethernet with sub-microsecond accuracy when supported by the network hardware. A hub that timestamps at reception adds the link and queuing delay to the timestamp error.

### Integration with Control and IT Systems

#### Fieldbus and Industrial Ethernet

An IO-Link master appears to the PLC as an ordinary I/O device. The mapping places each port's process data at a fixed offset in the cyclic I/O image, and the master exposes acyclic access to ISDU parameters through the fieldbus's acyclic services or function blocks. Integration packages and engineering-tool plug-ins from controller vendors simplify configuration and parameter handling.

#### OPC UA and MQTT

- **OPC UA** is a platform-independent client/server and pub/sub protocol with an information model. **OPC 10000-100 (Devices)** defines a base model for device identification and parameters. Companion specifications cover IO-Link and other device families. Many masters and gateways contain an OPC UA server that exposes ports, devices, and process data.
- **MQTT** is a lightweight publish/subscribe protocol over TCP using a broker. **Sparkplug B** is a specification on top of MQTT that defines a topic namespace, state management, and a payload format. Its topic structure is `spBv1.0/group_id/message_type/edge_node_id/[device_id]`, with message types such as NBIRTH, NDEATH, DBIRTH, DDEATH, NDATA, and DDATA.
- Many masters also provide a REST/JSON interface for reading and writing process data and parameters. **[Unverified]** The IO-Link Community has published a JSON integration specification, but the supported feature set varies by master.

**Example**

A simple publisher on an edge hub using MQTT over TLS. It publishes a retained online status with a last-will message, then a measurement. The topic hierarchy is illustrative, not Sparkplug:

```python
import json
import time
import paho.mqtt.client as mqtt

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="hub-01")
client.tls_set()   # system CA bundle; add client certificates in production
client.will_set("plant1/line2/hub-01/status", payload="offline", qos=1, retain=True)
client.connect("broker.example.com", 8883, keepalive=30)
client.loop_start()
client.publish("plant1/line2/hub-01/status", "online", qos=1, retain=True)

sample = {
    "ts_ms": time.time_ns() // 1_000_000,
    "port": 3,
    "distance_mm": 50.0,
    "quality": "good",
}
client.publish("plant1/line2/hub-01/port3/measurement", json.dumps(sample), qos=1)
```

**Note:** The constructor signature shown applies to paho-mqtt 2.x. Version 1.x uses a different form.

#### NAMUR Open Architecture (NOA)

**NAMUR Open Architecture** is a concept from the process industry that adds a secondary, read-only information path beside the existing control path. Monitoring and optimization data (for example diagnostics from smart field devices) flow to higher-level systems without touching the safety-critical or control-critical automation layer. A sensor hub or edge gateway can implement this separation, for example by giving the IT-facing path its own network interface and a one-way data flow.

### Security

Smart sensors and hubs add intelligence and connectivity, and with them an attack surface.

- **Sensor link:** the standard IO-Link SDCI layer is a short-range point-to-point link that does not itself provide authentication or encryption of the data. **[Unverified]** for the newest specification revisions. Protection is therefore placed in the master, the hub, and the upper network layers.
- **Hub as boundary:** treat the hub as a security boundary. Use separate interfaces or VLANs for the control network and the IT uplink, minimal open services, and strong credentials.
- **Transport security:** use TLS for MQTT and OPC UA security modes with certificates, and avoid unauthenticated brokers or servers.
- **Firmware integrity:** verify signed firmware updates for both hubs and, where supported, devices.
- **Process alignment:** the IEC 62443 series gives a structured framework for zones, conduits, and security levels.
- **Physical access:** parameter locks (for example Device Access Locks in IO-Link) reduce unintended local changes.

### Functional Safety

Safety functions on smart sensor networks require components designed and certified for the purpose. Options include IO-Link Safety, safety fieldbus profiles, or hardwired safety sensors alongside the standard network. The achievable SIL or PL depends on the certified sensor, the safety master or controller, the diagnostics, and the application. Standard (non-safety) hubs and gateways must not carry safety functions unless they are part of a certified safety channel.

### Commissioning Workflow

1. **Plan the topology:** assign ports, cable lengths (within 20 m for IO-Link), port class (A or B), and power budget.
2. **Connect and power:** verify L+/L− polarity and supply voltage at the farthest device.
3. **Configure the port:** set the port mode (IO-Link, SIO, or inactive), cycle time, and validation level in the master.
4. **Import device descriptions:** load the IODD files into the engineering tool so process data and parameters appear with meaningful names.
5. **Map process data:** assign process data to PLC tags or the gateway's data model, noting byte order, scaling, and units.
6. **Set parameters:** configure ranges, filters, setpoints, and teach values, then enable data storage upload.
7. **Verify behavior:** check cyclic values, the valid flag, device status, and event reporting. Test device replacement and confirm automatic parameter download.
8. **Document:** record port assignment, device IDs, firmware versions, parameter sets, and network addresses.

### Selection Guidance

```mermaid
flowchart TD
    A["Add sensor data to the automation system"] --> B{"Binary signals or simple analog only?"}
    B -->|"Yes, many points, short distance"| C["Passive junction box or IO-Link I/O hub"]
    B -->|"No, rich data or parameters needed"| D{"Cabling situation?"}
    D -->|"Wired, up to 20 m per device"| E["IO-Link devices on an IO-Link master"]
    D -->|"Moving or hard to cable"| F["IO-Link Wireless or wireless gateway"]
    D -->|"Long run or hazardous area"| G["Ethernet-APL, HART, or PROFIBUS PA device"]
    E --> H{"Need analytics or IT integration?"}
    H -->|Yes| I["Master with OPC UA or MQTT, or an edge hub"]
    H -->|No| J["Fieldbus integration to PLC only"]
```

| Criterion | Guidance |
| --- | --- |
| Data richness | Parameters, diagnostics, and multiple values per device favor IO-Link or an Ethernet-based interface |
| Distance | IO-Link is limited to 20 m per port, while Ethernet-APL reaches about 1000 m |
| Environment | Hazardous areas call for intrinsically safe options such as Ethernet-APL or HART/PROFIBUS PA |
| Mobility | Wireless options trade determinism and battery life for flexibility |
| Data volume | High-rate signals need edge feature extraction or Ethernet-class bandwidth |
| Existing infrastructure | Reuse the existing fieldbus through a master with a matching interface |
| Lifecycle | Parameter backup and device replacement support reduce downtime |

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Port does not leave STARTUP | Wiring fault, wrong port class, incompatible device | Polarity, C/Q continuity, port mode, device IO-Link revision |
| Device found but rejected | Validation level stricter than the installed device | Vendor ID, device ID, serial number settings, stored configuration |
| Sporadic communication errors | EMI, long or poorly routed cable, supply droop | Cable routing, shielding, measured supply voltage at the device |
| Process data wrong by a constant factor | Scaling or unit mismatch | IODD scaling, gain and offset parameters |
| Process data bytes swapped | Wrong byte order assumption | Most-significant-byte-first mapping, PLC data type |
| Values frozen but link is up | Valid flag cleared or device in fault | Valid/invalid bit, Device Status, event log |
| Replacement device behaves differently | Parameters not restored | Data storage configuration, firmware compatibility |
| Intermittent MQTT or OPC UA data | Broker or network interruption, no buffering | Store-and-forward configuration, keepalive, certificate expiry |
| Timestamps inconsistent across hubs | Unsynchronized clocks | PTP or NTP status, timestamp point (sensor versus gateway) |
| PLC sees stale values | Link and bus cycles unsynchronized | Cycle times, task period, master buffering behavior |

### Best Practices

- Choose **IO-Link or a comparable digital interface** wherever diagnostics, parameter backup, and automatic replacement add value.
- Keep **cable runs, port class, and power budget** within the specification, and measure the supply voltage at the far end.
- Use **IODD and engineering-tool integration** for commissioning rather than manual byte-level mapping.
- Enable **data storage** and test the device replacement procedure before commissioning is declared complete.
- Transmit **features and events**, not raw high-rate data, over bandwidth-limited sensor links.
- Add **timestamps and quality codes** at the earliest reliable point, and keep clocks synchronized.
- Separate the **control path from the monitoring path**, and treat the hub as a security boundary.
- Log **Device Status and events** and map them to maintenance workflows using NAMUR NE 107 categories.
- Plan **hub redundancy and monitoring**, because a hub failure can affect many sensors at once.
- Behavior varies by device, master, and firmware, so confirm timing, validation, and parameter handling against the product documentation.

**Conclusion**

Smart sensors move conditioning, compensation, diagnostics, and identification into the sensor itself, and deliver digital, scaled values with status information instead of raw analog signals. IO-Link is the dominant sensor-level protocol for this purpose, offering cyclic process data, acyclic parameter access, events, and automatic parameter backup over a simple three-wire link. Sensor hubs extend the model in two ways. Concentrators and I/O hubs reduce wiring, while masters and edge gateways bridge sensor-level links to fieldbuses, OPC UA, and MQTT and add buffering, pre-processing, and security enforcement. Good designs match the interface to distance, environment, and data volume, extract features at the edge for high-rate signals, and manage timing, diagnostics, and security as part of the system.

**Related Topics**

- IO-Link master configuration and integration with PROFINET, EtherNet/IP, and EtherCAT controllers
- IODD files and IO-Link device profiles (Smart Sensor Profile, Common Profile)
- IO-Link Safety and IO-Link Wireless
- Ethernet-APL, 10BASE-T1L, and 10BASE-T1S single-pair Ethernet
- HART, PROFIBUS PA, and CANopen measuring device profiles
- OPC UA information models and companion specifications for devices
- MQTT, Sparkplug B, and IIoT data modeling
- NAMUR Open Architecture and NAMUR NE 107 diagnostics
- Condition monitoring, vibration analysis, and predictive maintenance
- IEEE 1451 smart transducer interfaces and TEDS
- IEEE 1588 PTP and time-aware data collection
- IEC 62443 industrial cybersecurity for edge gateways and sensor networks
- Asset Administration Shell and digital nameplates for field devices