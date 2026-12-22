## IO Link Smart Sensors


### Overview

**IO-Link** is a point-to-point serial communication standard between one **master** port and one **device** (sensor or actuator). It is standardized as IEC 61131-9, the Single-drop Digital Communication Interface for small sensors and actuators (SDCI), and maintained by the IO-Link Community under PROFIBUS & PROFINET International (PI). The link runs over a standard unshielded 3-, 4-, or 5-wire industrial cable, and the same port can also run a conventional switching sensor.

An **IO-Link smart sensor** is a sensor whose internal microcontroller exposes more than a switching state:

- **Process data**: the measured value (distance, temperature, pressure, and so on) as a digital number, with no analog conversion error
- **Parameters**: switching points, filters, output polarity, and modes, readable and writable from the PLC
- **Identification**: vendor, product, serial number, firmware revision, and user-defined tags
- **Diagnostics and events**: signal quality, contamination, over-temperature, supply faults, and wire-level communication status
- **Data storage**: automatic backup and restore of parameters, so a replacement device is configured without a laptop

IO-Link is a **sensor-level link**, not a fieldbus. The IO-Link master sits between the devices and the PLC and exposes device data to the PLC over PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, or a similar network.

| Capability | Conventional 3-wire switching sensor | IO-Link smart sensor |
| --- | --- | --- |
| Output information | 1 bit (on/off) | Up to 32 bytes of process data per direction, plus a status flag |
| Parameter change | Potentiometer, button teach, or manual | Remote, from the PLC, per product recipe |
| Replacement | Manual re-adjustment | Automatic parameter restore (Data Storage) |
| Diagnostics | LED only | Digital events, status, counters, signal margin |
| Cable | Sensor cable | Same standard sensor cable (unshielded, up to 20 m) |
| Wiring to PLC | One I/O point per signal | One master port per device, many data points |

### System Architecture

```mermaid
flowchart TD
    D1["Smart sensor A"] -->|"IO-Link, 3 to 5 wire, max 20 m"| M["IO-Link master"]
    D2["Smart sensor B"] -->|"IO-Link"| M
    D3["I/O hub or actuator"] -->|"IO-Link"| M
    D4["Standard 3-wire sensor"] -->|"SIO mode, switching only"| M
    M -->|"PROFINET, EtherNet/IP, EtherCAT, Modbus TCP"| PLC["PLC"]
    PLC --> HMI["HMI / SCADA"]
    ENG["Engineering tool + IODD files"] -.->|"Parameterize, diagnose"| M
    M -.->|"MQTT, REST/JSON, OPC UA (model dependent)"| IT["MES / cloud analytics"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>IO-Link Topology (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">IO-Link Topology (svg_diagram)</text>
<rect x="320" y="36" width="160" height="40" rx="5" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="400" y="61" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">PLC</text>
<line x1="400" y1="76" x2="400" y2="130" stroke="currentColor" stroke-width="2" />
<text x="412" y="108" font-family="sans-serif" font-size="11" fill="currentColor">Fieldbus / Industrial Ethernet</text>
<rect x="100" y="130" width="600" height="60" rx="6" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="400" y="166" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">IO-Link master (one point-to-point port per device)</text>
<circle cx="190" cy="190" r="6" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<circle cx="340" cy="190" r="6" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<circle cx="490" cy="190" r="6" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<circle cx="640" cy="190" r="6" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="190" y="210" text-anchor="middle">Port 1</text>
<text x="340" y="210" text-anchor="middle">Port 2</text>
<text x="490" y="210" text-anchor="middle">Port 3</text>
<text x="640" y="210" text-anchor="middle">Port 4</text>
</g>
<line x1="190" y1="196" x2="190" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="340" y1="196" x2="340" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="490" y1="196" x2="490" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="640" y1="196" x2="640" y2="270" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="198" y="245" font-family="sans-serif" font-size="11" fill="currentColor">max 20 m</text>
<rect x="125" y="270" width="130" height="60" rx="5" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="190" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Smart sensor</text>
<text x="190" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(distance)</text>
<rect x="275" y="270" width="130" height="60" rx="5" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="340" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Smart sensor</text>
<text x="340" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(temperature)</text>
<rect x="425" y="270" width="130" height="60" rx="5" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="490" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">IO-Link hub</text>
<text x="490" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">(DI/DO channels)</text>
<rect x="575" y="270" width="130" height="60" rx="5" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<text x="640" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Standard 3-wire</text>
<text x="640" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">sensor</text>
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="190" y="350" text-anchor="middle">IO-Link mode</text>
<text x="340" y="350" text-anchor="middle">IO-Link mode</text>
<text x="490" y="350" text-anchor="middle">IO-Link mode</text>
<text x="640" y="350" text-anchor="middle">SIO mode (switching only)</text>
<text x="380" y="392" text-anchor="middle">Each port carries cyclic process data, on-request parameters, and events;</text>
<text x="380" y="408" text-anchor="middle">a port set to SIO behaves like an ordinary digital input.</text>
</g>
</svg>

### Standards and Specifications

| Document | Scope |
| --- | --- |
| IEC 61131-9 | SDCI: physical layer, data link, application layer for IO-Link |
| IO-Link Interface and System Specification (V1.1.x) | Community specification aligned with the IEC standard; V1.1 added Data Storage, process data up to 32 bytes, serial-number inspection [verify the current revision] |
| IO-Link V1.0 devices | Earlier devices with a smaller process data size (up to 2 bytes); a V1.1 master can run them, but V1.0 devices lack features such as Data Storage |
| IODD specification (based on ISO 15745 XML) | Machine-readable device description file |
| IO-Link Smart Sensor Profile | Standardized process data and parameter structures for measuring and switching sensors |
| IO-Link Safety (system extension) | Functional safety communication for safety-rated devices |
| IO-Link Wireless | Wireless variant for moving or hard-to-wire devices |
| IO-Link Integration Specifications | PLC/fieldbus integration, including master-to-IT interfaces such as JSON [verify]; test specifications for masters and devices |

Always check which specification version the master and the device implement. A V1.1 device in a master that supports only V1.0 loses features, and compatibility is limited by the older component.

### Physical Layer

#### Connectors and Pinout

IO-Link uses M12 (A-coded) or M8 connectors. Pin 4 (**C/Q**) is the communication and switching line. Two port classes exist:

| Pin | Wire (typical) | Class A port | Class B port |
| --- | --- | --- | --- |
| 1 | Brown | L+ (supply, nominal 24 V) | L+ |
| 2 | White | DI or DO (optional), or not connected | P24 (auxiliary supply for actuators) |
| 3 | Blue | L- (0 V) | L- |
| 4 | Black | C/Q (communication or switching) | C/Q |
| 5 | Grey | Not connected | N24 (auxiliary supply return) |

Class A is the normal port for sensors. Class B adds a separately switchable auxiliary supply so that actuators (valve terminals, motorized devices) can be powered and shut down independently of the electronics. Class A and Class B devices are not interchangeable on pin 2 and pin 5; check the port class against the device datasheet. Colors and pin assignments are conventions, so verify them in the datasheet.

#### Electrical Characteristics

- Supply voltage at the device is nominally 24 V with a permitted range of about 18 to 30 V [verify].
- A Class A master port supplies at least about 200 mA on L+ [verify against the master datasheet].
- **C/Q** is a push-pull stage during communication. In **SIO mode** the same line works as a standard switching output (PNP, NPN, or push-pull), where PNP means the output switches +V to the load and NPN means it switches 0 V.
- Cable: unshielded, up to **20 m** per device. The specification sets limits on cable capacitance (about 3 nF) and conductor resistance [verify]. Shielded cable is allowed and is often used in noisy areas.
- The line is not a bus, so there are no terminators and no addressing, and each port connects exactly one device. Hubs create additional channels but do not daisy-chain IO-Link ports.

**Example (supply drop on a long cable)**: A device draws 150 mA on 20 m of 0.34 mm² copper cable. Copper resistivity is about $0.0175\ \Omega\cdot mm^2/m$.

$$R_{conductor} = 0.0175 \times \frac{20}{0.34} \approx 1.03\ \Omega$$



$$\Delta V = I \cdot 2R_{conductor} = 0.15 \times 2.06 \approx 0.31\ \text{V}$$

The device still receives about 23.7 V from a 24 V port, which is comfortably inside its supply range. With 200 mA and a thinner 0.25 mm² cable, the drop grows to about 0.56 V, so check the voltage at the device for long runs [illustrative].

#### Transmission Rates

| Mode | Baud rate | Bit time | Time per 11-bit UART frame |
| --- | --- | --- | --- |
| COM1 | 4.8 kbaud | 208.3 µs | about 2.29 ms |
| COM2 | 38.4 kbaud | 26.04 µs | about 286 µs |
| COM3 | 230.4 kbaud | 4.34 µs | about 47.7 µs |

Each device supports exactly one of these rates. The master detects the rate during startup. Each byte is sent as an 11-bit UART frame (start bit, 8 data bits, even parity bit, stop bit).

### Communication Fundamentals

#### Port Modes

| Mode | Behavior |
| --- | --- |
| IO-Link (communication) | The master wakes the device, validates it, and exchanges cyclic and acyclic data |
| SIO (standard I/O) | Pin 4 is a plain digital input; the device acts like a conventional sensor. This is the default state of a smart sensor that receives no wake-up |
| DI / DQ | The master port is configured as a digital input or output, with no IO-Link communication |
| Deactivated | The port is off |

A smart sensor starts in SIO mode after power-up. When a master sends a **wake-up** pulse (a short current pulse on C/Q), the device switches to IO-Link communication. This is why the same smart sensor works on any ordinary digital input without a master: it simply behaves as a switching sensor [Inference: some devices must be explicitly switched between modes through parameters; consult the datasheet].

Master port configuration commonly offers manual or automatic start and a **device validation (inspection) level**:

| Inspection level | Meaning |
| --- | --- |
| NO_CHECK | Accept any device |
| TYPE_COMP (type compatible) | Vendor ID and Device ID must match the configured values |
| IDENTICAL | Vendor ID, Device ID, and serial number must match (V1.1) |

#### Startup Sequence

```mermaid
sequenceDiagram
    participant M as IO-Link master
    participant D as Smart sensor
    M->>D: Wake-up pulse on C/Q
    D-->>M: Device enters IO-Link communication
    M->>D: Read Direct Parameter Page 1 (cycle time, PD sizes, Vendor ID, Device ID)
    M->>M: Compare identity with the configured inspection level
    M->>D: Write master cycle time, then request Preoperate
    Note over M,D: Preoperate: acyclic data only (parameters, events, Data Storage)
    M->>D: Data Storage upload or download, parameter writes
    M->>D: Request Operate
    Note over M,D: Operate: cyclic process data every master cycle
    D-->>M: Process data input + status (valid flag, event flag)
    M->>D: Process data output
```

Startup normally completes in well under a second, but it depends on the device, the Data Storage content, and the master [Inference].

#### Data Channels

| Channel | Direction | Timing | Typical Content |
| --- | --- | --- | --- |
| **Process data (PD)** | Cyclic, input and output | Every master cycle | Measured value, switching states, actuator setpoints (0 to 32 bytes per direction) |
| **PD status** | Device to master | Every cycle | Valid/invalid flag for the process data |
| **On-request data (ISDU)** | Acyclic | On demand, multiplexed into the cyclic frames | Parameters, identification, commands (index/subindex addressing, up to 232 bytes per transfer) |
| **Events** | Device to master, acyclic | When the device raises an event flag | Notifications, warnings, errors with a 16-bit code |
| **Direct Parameter Page** | Acyclic | Startup, and on demand | Fixed device capability data |

ISDU stands for Indexed Service Data Unit. A parameter is addressed by a 16-bit **index** and an 8-bit **subindex**. All multi-byte values are transmitted most-significant byte first (big-endian). A PLC platform may present the bytes in a different order in its I/O image, so verify byte order for every master and CPU combination.

#### Direct Parameter Page 1

| Address | Content |
| --- | --- |
| 0x00 | Master command |
| 0x01 | Master cycle time |
| 0x02 | Minimum cycle time (the shortest cycle the device supports) |
| 0x03 | M-sequence capability |
| 0x04 | IO-Link revision ID |
| 0x05 | Process data input length |
| 0x06 | Process data output length |
| 0x07 to 0x08 | Vendor ID (16 bit, assigned by the IO-Link Community) |
| 0x09 to 0x0B | Device ID (24 bit, assigned by the vendor) |
| 0x0F | System command |

[Verify addresses and encodings against the specification version in use.]

#### Cycle Time

The communication cycle is the time between successive exchanges with the same device. For COM3 the shortest possible cycle is on the order of **400 µs**, and a device declares its own minimum in the Direct Parameter Page. The master cycle time is a port setting, and the actual cycle time cannot be shorter than the device minimum.

An estimate for a single exchange (master message plus device reply) is:

$$t_{cycle} \approx n_{octets} \cdot 11 \cdot t_{bit} + t_{delays}$$

**Example**: A message pair with 7 octets in total at COM3:

$$7 \times 11 \times 4.34\ \mu s \approx 334\ \mu s$$

Adding the inter-frame delays brings the practical cycle to a few hundred microseconds above this, consistent with the 400 µs lower bound [Inference]. At COM2, the same exchange takes about $7 \times 286\ \mu s \approx 2.0$ ms, and at COM1 about 16 ms. Longer process data lengths raise the number of octets and therefore the cycle time.

**ISDU transfer time**: ISDU data travels in the on-request bytes of each cycle, typically one or two bytes per cycle, so large parameter blocks take many cycles:

$$t_{ISDU} \approx \left\lceil \frac{N + n_{ovh}}{n_{OD}} \right\rceil \cdot t_{cycle}$$

where $N$ is the payload length, $n_{ovh}$ is the ISDU header and check overhead, and $n_{OD}$ is the number of on-request bytes per cycle.

**Example**: Reading a 64-byte parameter with $n_{ovh} = 3$, $n_{OD} = 2$, and $t_{cycle} = 2.3$ ms gives $\lceil 67/2 \rceil \times 2.3 = 34 \times 2.3 \approx 78$ ms, before any device preparation time. Acyclic access is therefore much slower than cyclic data and is intended for configuration and diagnostics, not for high-speed control.

### Process Data

#### Layout and Scaling

The process data structure is defined in the device's IODD. IODD bit offsets count from the least significant bit of the last byte, so the lowest bit of the process data image is offset 0.

**Illustrative 3-byte process data input of a distance sensor** [device-specific; take the real layout from the IODD]:

| Bit offset | Length | Content |
| --- | --- | --- |
| 8 to 23 | 16 bits | Distance, signed integer (sensor counts, 0.1 mm per count) |
| 4 to 7 | 4 bits | Signal quality (0 to 15) |
| 1 | 1 bit | Switching signal channel 2 (SSC2) |
| 0 | 1 bit | Switching signal channel 1 (SSC1) |

The measured value is obtained with a gain and an offset from the IODD:

$$x = g \cdot raw + o$$

Specific values at the top of the signed range are commonly reserved to signal conditions such as out-of-range or no valid measurement. The reserved codes are defined by the device or the Smart Sensor Profile, so never interpret them as measurements [verify in the IODD].

#### Process Data Validity

Two levels of validity apply, and both should be checked:

1. **Master port status**: the master reports whether the device is connected, communicating, and delivering valid process data. The bits and their names are vendor-specific (often called port qualifier information).
2. **Value-level validity**: reserved measurement codes and the device's own quality or status bits.

A PLC program that only uses the number and ignores these flags can act on stale data after a cable break.

### Parameters, Identification, and the IODD

#### Standardized Indexes

Certain ISDU indexes are defined by the specification for every device:

| Index (hex) | Content | Access |
| --- | --- | --- |
| 0x0002 | System Command | Write |
| 0x0003 | Data Storage Index | Read/Write |
| 0x000C | Device Access Locks | Read/Write |
| 0x0010 | Vendor Name | Read |
| 0x0011 | Vendor Text | Read |
| 0x0012 | Product Name | Read |
| 0x0013 | Product ID | Read |
| 0x0014 | Product Text | Read |
| 0x0015 | Serial Number | Read |
| 0x0016 | Hardware Revision | Read |
| 0x0017 | Firmware Revision | Read |
| 0x0018 | Application Specific Tag | Read/Write |
| 0x0019 | Function Tag | Read/Write |
| 0x001A | Location Tag | Read/Write |
| 0x0024 | Device Status | Read |
| 0x0025 | Detailed Device Status | Read |
| 0x0028 | Process Data Input (snapshot) | Read |
| 0x0029 | Process Data Output (snapshot) | Read |

[Verify against the specification version; some indexes are optional for a given device.]

The **Application Specific Tag** is a free text field (commonly up to 32 characters) in which a plant can store a tag name such as the equipment identifier. Because it is stored in the device, it can follow the device and help identify it during maintenance.

**System commands** written to index 0x0002 include device reset (0x80), application reset (0x81), restore factory settings (0x82), and back-to-box (0x83) [verify].

**Device access locks** (index 0x000C) can block parameter writes, Data Storage, local parameterization on the device, and local operation panels, which protects settings against unintended changes [verify bit assignments].

Index ranges above these standardized entries hold vendor-specific parameters (switching points, filters, modes, teach commands, counters). Their indexes, data types, ranges, and meaning are described in the IODD, not in the specification.

#### ISDU Error Codes

When a read or write fails, the device returns an error code. Typical ones:

| Code | Meaning |
| --- | --- |
| 0x8011 | Index not available |
| 0x8012 | Subindex not available |
| 0x8023 | Access denied |
| 0x8030 | Parameter value out of range |
| 0x8033 | Parameter length overrun |
| 0x8034 | Parameter length underrun |
| 0x8035 | Function not available |
| 0x8036 | Function temporarily unavailable |
| 0x8040 | Invalid parameter set |
| 0x8041 | Inconsistent parameter set |
| 0x8082 | Application not ready |

[Verify exact codes in the specification; masters often wrap these into their own error codes.]

#### IODD (IO Device Description)

The **IODD** is an XML description file that makes a device usable without hand-written documentation. It contains:

| IODD Content | Used For |
| --- | --- |
| Vendor ID, Device ID, product variants | Automatic device identification and matching |
| Process data structure, bit layout, data types, scaling | Decoding and scaling values in engineering tools |
| Parameter list (index, subindex, type, range, default, access) | Parameterization screens and ISDU access |
| Menu structure and multi-language texts | Engineering-tool user interface |
| Events and error text | Readable diagnostics |
| Device images, icons, and connection diagrams | Documentation |

IODD files are obtained from the manufacturer or from the community's central IODD database (IODD Finder). Engineering tools and master configuration software import them so that a technician selects parameters by name rather than by index. The IODD version must match the device firmware; a mismatched file can give wrong scaling or parameter layouts.

#### Data Storage (Automatic Parameter Backup and Restore)

Data Storage keeps a copy of the device's parameter set in the master (or in the PLC project, depending on the system), so that a replacement device receives the same settings automatically.

```mermaid
sequenceDiagram
    participant D as Replacement device
    participant M as IO-Link master
    participant S as Stored parameter set
    M->>D: Startup, read identity (Vendor ID, Device ID, serial number)
    M->>M: Check inspection level and Data Storage mode
    M->>D: Read Data Storage checksum
    M->>S: Compare checksum with stored copy
    alt Checksums differ and restore is enabled
        S-->>M: Provide stored parameter set
        M->>D: Download parameter block
        M->>D: Request Operate
    else Checksums match
        M->>D: Request Operate
    end
    D-->>M: Event: upload request after later parameter changes
    M->>S: Upload and update the stored copy
```

Key points:

- The device keeps a **checksum** of its parameter set. When the parameters change, the device raises an upload-request event, and the master reads the new set.
- The stored parameter set is limited in size (on the order of 2 kB per device [verify]).
- Master configuration typically offers **Disabled**, **Backup and Restore**, and **Restore only** modes. The names and exact behavior vary by manufacturer.
- Restore works across devices of the same Vendor ID and Device ID (type compatible). A different device type will not receive the stored set.
- A replacement device may need a factory reset or may carry old parameters. Behavior depends on the master's mode and the device state, so test the replacement procedure before commissioning.

### Events and Diagnostics

A device sets an **event flag** in its status, and the master then reads the event qualifier and the 16-bit **event code** through the on-request channel.

| Event Type | Meaning |
| --- | --- |
| Notification | Information, no action required |
| Warning | Degraded condition that needs attention |
| Error | Malfunction; the function may be impaired |

Event modes are single-shot, appears, and disappears, which lets the PLC track the lifetime of a condition.

| Typical Event Code | Meaning [verify] |
| --- | --- |
| 0x4210 | Device temperature over-run |
| 0x5000 | Device hardware fault |
| 0x5110 / 0x5111 | Primary supply voltage over-run / under-run |
| 0x6320 | Parameter error |
| 0x7710 | Short circuit |
| 0x8C10 | Process variable range over-run, process data uncertain |
| 0xFF91 | Data Storage upload request |

Many masters forward events to the PLC as a status bit and a code register. The PLC should map the interesting codes to alarm texts and a severity (warning or stop).

#### Condition Monitoring Data

Smart sensors often provide additional values in process data or in readable parameters:

- Signal margin or excess gain for photoelectric sensors, defined as received signal over switching threshold:

$$M = \frac{S_{received}}{S_{threshold}}$$

A falling margin indicates contamination or misalignment. The warning level (for example $M < 1.5$) is an application choice [Inference].

- Internal and ambient temperature, minimum and maximum recorded values
- Operating hours and switching cycle counters
- Supply voltage, short-circuit counters, and communication error counters
- Vibration characteristics (RMS, peak, kurtosis) for condition monitoring sensors
- Quality of Run and Quality of Teach values in devices that implement the Smart Sensor Profile [verify]

Trend these values in the PLC, SCADA, or an analytics system to schedule cleaning or replacement before a failure.

### Smart Sensor Profile and Teach

The **Smart Sensor Profile** standardizes how measuring and switching sensors present their data, so that engineering tools and PLC code can reuse the same handling across vendors.

| Profile Element | Purpose |
| --- | --- |
| Measurement Data Channel (MDC) | A measured value with defined data type, unit, scaling, and reserved codes for special states |
| Binary Data Channel (BDC) | A binary state, for example the result of a switching signal channel |
| Switching Signal Channel (SSC) | Configurable switching point(s), hysteresis, and mode (single point, window, two-point) tied to an MDC |
| Teach | Commands to learn switching points from the current condition, with status feedback |
| Diagnostics | Standardized status, quality of run, and quality of teach indicators |

A profile-compliant device announces its profile characteristic in the identification data, and the engineering tool can then offer generic screens even before a specific IODD is loaded.

**Teach via IO-Link** lets a recipe-driven machine adapt a sensor to a new product: the PLC positions the product, sends a teach command through an ISDU write, and reads back the teach result and the new switching point.

### Sensor Types and Added Value

| Sensor Type | Typical Process Data | Typical Parameters and Diagnostics |
| --- | --- | --- |
| Photoelectric (diffuse, reflex, through-beam) | Switching state, optional received signal strength | Sensitivity, teach, light/dark switching, contamination warning |
| Distance (laser, ultrasonic, time-of-flight) | Distance value, status | Measuring range, filters, averaging, multiple SSCs, quality value |
| Inductive proximity | Switching state, optional distance or analog-like value | Switching distance window, mode, temperature, counters |
| Magnetic position / linear | Position value | Zero offset, scaling, direction, filters |
| Pressure | Pressure value, temperature | Units, damping, switching points, min/max memory |
| Temperature | Temperature value | Units, filter, limits, probe type |
| Flow | Flow rate, totalizer, temperature | Pulse scaling, damping, totalizer reset |
| Level | Level value, switching states | Medium type, probe length, empty/full calibration |
| Condition monitoring (vibration, acceleration) | Characteristic values (RMS, peak) | Frequency bands, thresholds, alarms |
| RFID reader | Tag data, status | Read/write commands via cyclic data or ISDU |
| Vision-based code reader or compact camera | Decoded code or inspection result (limited size) | Job selection, trigger, teach |
| Color and contrast | Color index, intensity | Reference colors, tolerance, teach |

Additional IO-Link devices that share the same master ports include **I/O hubs** (add many digital I/O channels behind one port), **analog converters**, **valve terminals**, **signal lights**, **motor starters**, and **power supply modules**.

### Master and PLC Integration

#### Master Types

| Type | Description | Typical Use |
| --- | --- | --- |
| IP65/67 block master | Machine-mounted fieldbus module with M12 ports | Distributed installations near sensors |
| IP20 module | Cabinet-mounted module or PLC rack module | Control cabinet wiring |
| PLC-integrated master | Module from the PLC manufacturer, tightly engineered into the controller project | Single-vendor systems |
| Multi-protocol master | Fieldbus plus IT interface (REST/JSON, MQTT, OPC UA) | IT/OT integration |

#### Data Mapping into the PLC

The master maps each port's process data into the cyclic I/O image of the fieldbus, with a fixed size reserved per port (the size is selectable in many masters). Typical items per port:

| Direction | Item | Notes |
| --- | --- | --- |
| Master to PLC | Process data input bytes | Sized per port configuration |
| Master to PLC | Port status or qualifier (device connected, PD valid, event pending) | Vendor-specific bits |
| PLC to master | Process data output bytes | For actuators and hubs |
| Acyclic | Parameter read/write (ISDU), event read | Through function blocks, record data, or explicit messaging |

Platform-specific access to ISDU data differs: PROFINET masters use acyclic record data (often wrapped in vendor function blocks), EtherNet/IP masters use explicit messaging or add-on instructions, and EtherCAT and Modbus TCP masters expose mailbox or register-based interfaces. Use the manufacturer's library where available, and check handshake bits, buffer size, and byte order.

#### End-to-End Latency

The time from a physical change to the PLC acting on it combines several asynchronous stages:

$$t_{latency,max} \approx t_{sensor} + t_{cycle,IOL} + t_{master} + t_{fieldbus} + t_{scan}$$

**Example**: sensor processing 2 ms, IO-Link cycle 2.3 ms, master processing 1 ms, fieldbus update 4 ms, PLC scan 10 ms gives roughly 19 ms in the worst case [illustrative numbers]. The stages are not synchronized, so jitter is present. For fast events (for example a reject trigger that must act within a millisecond), run the sensor's switching output in SIO mode into a hardware input, or use a dedicated fast input, and use IO-Link for the measured value, diagnostics, and configuration.

### PLC Programming Examples

The examples use IEC 61131-3 Structured Text. Master-specific interface signals are shown as function block inputs and outputs, because the way a platform exposes them varies.

#### Process Data Decoding and Scaling

```iecst
FUNCTION_BLOCK FB_IolDistancePd
VAR_INPUT
    PdIn          : ARRAY[0..2] OF BYTE;   // PD input image, first octet holds the distance MSB
    PortPdValid   : BOOL;                  // Master: device operating and PD valid
    Gain          : REAL := 0.1;           // mm per count (from the IODD)
    Offset        : REAL := 0.0;           // mm
    ReservedStart : UINT := 16#7FF8;       // First reserved code (device/profile specific)
    ReservedEnd   : UINT := 16#7FFF;
END_VAR
VAR_OUTPUT
    Distance_mm : REAL;     // Holds the last valid value
    Ssc1        : BOOL;
    Ssc2        : BOOL;
    Quality     : USINT;
    ValueValid  : BOOL;
    Reserved    : BOOL;     // Reserved code received (out of range, no valid data)
END_VAR
VAR
    RawU : UINT;
    RawS : REAL;
END_VAR

RawU := SHL(BYTE_TO_UINT(PdIn[0]), 8) OR BYTE_TO_UINT(PdIn[1]);
Reserved := (RawU >= ReservedStart) AND (RawU <= ReservedEnd);

// Convert the 16-bit two's complement value to a signed REAL
IF RawU >= 16#8000 THEN
    RawS := UINT_TO_REAL(RawU) - 65536.0;
ELSE
    RawS := UINT_TO_REAL(RawU);
END_IF;

Ssc1    := (PdIn[2] AND 16#01) <> 0;
Ssc2    := (PdIn[2] AND 16#02) <> 0;
Quality := BYTE_TO_USINT(SHR(PdIn[2], 4));

ValueValid := PortPdValid AND NOT Reserved;
IF ValueValid THEN
    Distance_mm := Gain * RawS + Offset;
END_IF;
END_FUNCTION_BLOCK
```

**Output** (illustrative, gain 0.1 mm per count):

| PdIn[0..2] (hex) | Raw | Distance_mm | Ssc1 | Ssc2 | Quality | ValueValid |
| --- | --- | --- | --- | --- | --- | --- |
| 04 B0 31 | 1200 | 120.0 | TRUE | FALSE | 3 | TRUE |
| 00 64 80 | 100 | 10.0 | FALSE | FALSE | 8 | TRUE |
| 7F FF 00 | reserved code | last valid value held | FALSE | FALSE | 0 | FALSE |

[Behavior note: the byte order of the I/O image, bit numbering, and reserved codes depend on the master, the CPU platform, and the device. Verify with a known value before commissioning.]

#### Port Supervision and Device Replacement Detection

The block combines the master's port flags with an identity comparison and a debounce, so a brief communication loss does not trip an alarm, but a wrong or lost device does.

```iecst
FUNCTION_BLOCK FB_IolPortSupervisor
VAR_INPUT
    DeviceCom        : BOOL;   // Master: device communicating (Operate)
    PdValid          : BOOL;   // Master: process data valid
    EventPending     : BOOL;   // Master: event flag from the device
    ActualVendorId   : UINT;
    ActualDeviceId   : UDINT;
    ExpectedVendorId : UINT;
    ExpectedDeviceId : UDINT;
    LossDebounce     : TIME := T#500ms;
    Reset            : BOOL;
END_VAR
VAR_OUTPUT
    Status   : INT;    // 0 Offline, 10 Starting, 20 Operating, 25 Operating with event,
                       // 30 Wrong device, 40 Communication lost
    PdUsable : BOOL;
    Alarm    : BOOL;
END_VAR
VAR
    tonLoss      : TON;
    WasOperating : BOOL;
    IdMatch      : BOOL;
END_VAR

IdMatch := (ActualVendorId = ExpectedVendorId) AND (ActualDeviceId = ExpectedDeviceId);
tonLoss(IN := WasOperating AND NOT DeviceCom, PT := LossDebounce);

IF Reset THEN
    WasOperating := FALSE;
END_IF;

IF DeviceCom THEN
    IF NOT IdMatch THEN
        Status := 30;
        WasOperating := FALSE;
    ELSIF NOT PdValid THEN
        Status := 10;
    ELSIF EventPending THEN
        Status := 25;
        WasOperating := TRUE;
    ELSE
        Status := 20;
        WasOperating := TRUE;
    END_IF;
ELSIF WasOperating THEN
    IF tonLoss.Q THEN
        Status := 40;        // Debounce elapsed: treat as lost
    END_IF;                  // Otherwise hold the previous status
ELSE
    Status := 0;
END_IF;

PdUsable := (Status = 20) OR (Status = 25);
Alarm    := (Status = 30) OR (Status = 40);
END_FUNCTION_BLOCK
```

Use `PdUsable` to gate any logic that depends on the measured value, and force a safe state (hold last product, stop the feeder, raise an alarm) when it is FALSE.

#### Acyclic Parameter Access (ISDU) with Handshake and Retry

The block runs one ISDU read or write through a master that provides a Request/Busy/Done/Error handshake. Result and write data move through master buffers, which are platform-specific. Transient timeouts are retried, but device error responses (for example "index not available") are not.

```iecst
FUNCTION_BLOCK FB_IolIsduAccess
VAR_INPUT
    Execute         : BOOL;           // Hold TRUE until Done or Fault, then set FALSE
    Write           : BOOL;           // FALSE = read, TRUE = write
    Index           : UINT;
    Subindex        : USINT;
    Length          : UINT;           // Bytes to write (ignored on read)
    MasterBusy      : BOOL;
    MasterDone      : BOOL;
    MasterError     : BOOL;
    MasterErrCode   : WORD;
    ResponseTimeout : TIME := T#3s;
    MaxRetries      : INT  := 2;
END_VAR
VAR_OUTPUT
    Req       : BOOL;                 // Request to the master
    WriteOut  : BOOL;
    IndexOut  : UINT;
    SubOut    : USINT;
    LengthOut : UINT;
    Busy      : BOOL;
    Done      : BOOL;                 // Held until Execute drops
    Fault     : BOOL;                 // Held until Execute drops
    ErrCode   : WORD;                 // Master/device code; 16#FFFF = PLC-side timeout
    Retries   : INT;
END_VAR
VAR
    State   : INT;                    // 0 Idle, 10 WaitFree, 20 Active, 30 Retry, 40 WaitRelease
    tonResp : TON;
END_VAR

tonResp(IN := (State = 20), PT := ResponseTimeout);

CASE State OF
    0: // Idle
        Req := FALSE;
        IF Execute THEN
            Done := FALSE;
            Fault := FALSE;
            ErrCode := 16#0000;
            Retries := 0;
            WriteOut := Write;
            IndexOut := Index;
            SubOut := Subindex;
            LengthOut := Length;
            Busy := TRUE;
            State := 10;
        END_IF;

    10: // Wait until the master channel is free and its flags are clear
        IF NOT MasterBusy AND NOT MasterDone AND NOT MasterError THEN
            Req := TRUE;
            State := 20;
        END_IF;

    20: // Active
        IF MasterDone THEN
            Req := FALSE;
            Done := TRUE;
            Busy := FALSE;
            State := 40;
        ELSIF MasterError THEN
            Req := FALSE;
            Fault := TRUE;                 // Device error responses are not retried
            ErrCode := MasterErrCode;
            Busy := FALSE;
            State := 40;
        ELSIF tonResp.Q THEN
            Req := FALSE;
            IF Retries < MaxRetries THEN
                Retries := Retries + 1;
                State := 30;
            ELSE
                Fault := TRUE;
                ErrCode := 16#FFFF;
                Busy := FALSE;
                State := 40;
            END_IF;
        END_IF;

    30: // Retry: let the master release the channel first
        IF NOT MasterBusy AND NOT MasterDone AND NOT MasterError THEN
            State := 10;
        END_IF;

    40: // Hold the result until the caller drops Execute
        IF NOT Execute AND NOT MasterDone AND NOT MasterError THEN
            Done := FALSE;
            Fault := FALSE;
            State := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

[Behavior note: if the master stays busy indefinitely, State 10 waits without a timeout. Add a supervisory timer if the master can block, and check the manufacturer's rules for how long read data remains valid after Done.]

#### Recipe-Driven Parameter Write with Read-Back Verification

At product changeover, the program writes a switching point to the sensor, reads it back, and confirms the value before releasing the line. Gap steps (15 and 35) keep `Execute` FALSE for a scan so the next command starts cleanly.

```iecst
PROGRAM PRG_SensorRecipe
VAR CONSTANT
    IDX_SP1 : UINT := 16#0040;   // Illustrative vendor-specific index; take the real one from the IODD
END_VAR
VAR
    StartCmd      : BOOL;
    Sp1Target     : UINT;                 // Switching point in sensor counts
    RecipeOk      : BOOL;
    RecipeFault   : BOOL;
    Step          : INT;
    rStart        : R_TRIG;
    Isdu          : FB_IolIsduAccess;     // Req/WriteOut/IndexOut/SubOut/LengthOut map to the master
    ExecCmd       : BOOL;
    ReadBack      : UINT;
    WriteBuf      : ARRAY[0..1] OF BYTE;  // Mapped to the master's ISDU write buffer
    ReadBuf       : ARRAY[0..1] OF BYTE;  // Mapped from the master's ISDU read buffer
    MasterBusy    : BOOL;                 // Mapped from the master's status
    MasterDone    : BOOL;
    MasterError   : BOOL;
    MasterErrCode : WORD;
END_VAR

rStart(CLK := StartCmd);
ExecCmd := (Step = 10) OR (Step = 30);

Isdu(Execute := ExecCmd, Write := (Step = 10), Index := IDX_SP1, Subindex := 0, Length := 2,
     MasterBusy := MasterBusy, MasterDone := MasterDone,
     MasterError := MasterError, MasterErrCode := MasterErrCode);

CASE Step OF
    0: // Idle
        IF rStart.Q THEN
            RecipeOk := FALSE;
            RecipeFault := FALSE;
            WriteBuf[0] := UINT_TO_BYTE(SHR(Sp1Target, 8));     // Big-endian on the IO-Link side
            WriteBuf[1] := UINT_TO_BYTE(Sp1Target AND 16#00FF);
            Step := 10;
        END_IF;

    10: // Write switching point 1
        IF Isdu.Done THEN
            Step := 15;
        ELSIF Isdu.Fault THEN
            Step := 90;
        END_IF;

    15: // Gap step: Execute is FALSE here
        IF NOT Isdu.Done AND NOT Isdu.Fault THEN
            Step := 30;
        END_IF;

    30: // Read it back
        IF Isdu.Done THEN
            ReadBack := SHL(BYTE_TO_UINT(ReadBuf[0]), 8) OR BYTE_TO_UINT(ReadBuf[1]);
            Step := 35;
        ELSIF Isdu.Fault THEN
            Step := 90;
        END_IF;

    35: // Gap step, then verify
        IF NOT Isdu.Done AND NOT Isdu.Fault THEN
            IF ReadBack = Sp1Target THEN
                Step := 100;
            ELSE
                Step := 90;
            END_IF;
        END_IF;

    90: // Fault
        RecipeFault := TRUE;
        IF NOT StartCmd THEN
            Step := 0;
        END_IF;

    100: // Success
        RecipeOk := TRUE;
        IF NOT StartCmd THEN
            Step := 0;
        END_IF;
END_CASE;
END_PROGRAM
```

**Output** (illustrative): for `Sp1Target = 1500` (0x05DC), the write buffer holds `05 DC`. After a successful write and read-back, `RecipeOk` is TRUE. If the device answers with an error such as 0x8030 (value out of range), `RecipeFault` is TRUE and `Isdu.ErrCode` holds the reported code.

### Commissioning Workflow

1. **Select the device and master**: check the port class, supply current, IO-Link revision, and process data size against the master capabilities.
2. **Wire** with the correct pinout. Keep the cable within 20 m, and separate it from power and drive cables.
3. **Import the IODD** into the engineering tool or the master configuration. Confirm the IODD version matches the device firmware.
4. **Configure the port**: IO-Link mode, process data lengths, cycle time (or leave it at the device minimum), and inspection level (type compatible or identical).
5. **Parameterize** the device: ranges, filters, switching points, output mode, and tags (Application Specific Tag, Location Tag).
6. **Enable Data Storage** (backup and restore) and test a replacement on a spare device.
7. **Map process data and status** into the PLC program. Check byte order and scaling with a known value.
8. **Implement supervision**: port status, event handling, timeouts, and safe states on invalid data.
9. **Test fault cases**: unplug the device, swap in a wrong device type, interrupt the supply, and observe the PLC behavior.
10. **Document**: device list, port assignments, IODD versions, firmware versions, parameter sets, and the replacement procedure.

### Design Guidelines

- **Power budget**: add up the no-load current of every sensor plus the loads they switch, and respect both the per-port limit and the master's total supply limit. Use the Class B auxiliary supply for actuators, so they can be shut down without losing sensor communication.
- **Cable length and type**: stay within 20 m per device. For long runs, check the voltage drop at the device. Use shielded cable where noise is expected, and ground the shield following the master manufacturer's guidance.
- **Pin 2**: on Class A ports, pin 2 may carry an additional digital signal. Verify that the master supports the feature the device expects.
- **Mixed installations**: a standard 3-wire sensor can use a master port in DI mode, which keeps panel and machine wiring uniform. Check that the port's input type matches the sensor's output type (PNP or NPN).
- **Hubs**: an I/O hub adds channels behind one port but shares that port's bandwidth, and all its channels appear in one process data image.
- **Speed requirements**: for fast or deterministic switching, use the device's SIO switching output in parallel, or a fast hardwired input.
- **Standardize**: select one master family and one IODD management practice per plant, to keep spares and procedures consistent.
- **Replacement readiness**: keep spare devices of the same type (and compatible firmware), and document the Data Storage mode.

### Related Extensions

#### IO-Link Safety

IO-Link Safety is a system extension for safety-rated devices. It uses a black-channel principle (a safety protocol on top of the standard communication), requires a safety-capable master (FS-Master) and certified safety devices (FS-Device), and can reach high safety integrity levels in suitable architectures [verify the certified levels for a given product]. Standard IO-Link devices are **not** safety devices, regardless of their diagnostics, and may share a master with safety devices only as the master's documentation permits.

#### IO-Link Wireless

IO-Link Wireless connects devices over a 2.4 GHz radio link to a wireless master, for rotating, moving, or hard-to-wire applications. The cycle time is longer than in wired COM3 mode (on the order of several milliseconds [verify]), and the device count per master is limited, so check the specification and the product data for the application.

#### Security Considerations

- Standard IO-Link communication has no built-in authentication or encryption [Inference: as of the V1.1.x family; check for newer security work from the IO-Link Community].
- Physical access to a port allows a device to be replaced or reconfigured. Use device access locks, master access control, and lockable enclosures where the risk warrants.
- Treat master IT interfaces (web server, REST/JSON, MQTT, OPC UA) as network endpoints: change default credentials, disable unused services, segment them from the control network, and keep firmware current.
- Treat device identification strings and parameter values read from devices as untrusted input when they are written into databases or recipes.

### Comparison with Other Sensor Interfaces

| Aspect | Standard 3-wire (PNP/NPN) | 4-20 mA / 0-10 V analog | IO-Link | Fieldbus sensor (for example CANopen, PROFINET) |
| --- | --- | --- | --- | --- |
| Wiring | One I/O point per signal | One analog channel per signal | One master port per device, standard cable | Bus cable, device addressing |
| Information | 1 bit | One value | Value, status, parameters, diagnostics | Full device profile |
| Conversion error | None | DAC and ADC errors | None (digital value) | None |
| Parameterization | Local | Local or HART | Remote, with Data Storage | Remote |
| Replacement effort | Manual setup | Manual setup/scaling | Automatic restore (when enabled) | Address and parameter setup |
| Typical speed | Fast (hardware) | Medium | Medium (cycle time 0.4 ms to several ms, plus fieldbus delays) | Medium to fast |
| Cost per point | Lowest | Low to medium | Medium | Highest |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Port shows no device | Wiring error, wrong port class, no supply, cable too long | Measure L+ and L-, verify pinout, check cable length and connector |
| Device stays in SIO mode | Port set to DI or deactivated, no wake-up, incompatible revision | Set the port to IO-Link, check the IO-Link revision, review master configuration |
| Wrong device error | Inspection level too strict, device type changed, wrong serial number configured | Compare Vendor ID, Device ID, and serial number; adjust the validation level or configuration |
| Process data not valid | Device in Preoperate, communication dropouts, cable noise | Check the port status, the cycle time, and cable routing and shielding |
| Process data reads nonsense | Wrong byte order, wrong bit layout, wrong IODD version, reserved codes not handled | Verify the layout in the IODD, compare with a known value, handle reserved codes |
| ISDU read or write fails | Wrong index/subindex, access denied (lock), device busy, master buffer size | Check the error code (for example 0x8011, 0x8023), the device access locks, and the master's acyclic limits |
| ISDU timeouts | Slow cycle time, master channel blocked, heavy acyclic traffic | Increase the timeout, reduce simultaneous acyclic requests, check the master status |
| Parameters lost or reset after replacement | Data Storage disabled, wrong mode, device type mismatch | Check the Data Storage mode, verify type compatibility, and test the restore procedure |
| Intermittent communication loss | EMI, damaged cable, marginal supply, loose connector | Check connector locking, supply voltage under load, cable routing, and shielding |
| Warnings after cleaning or alignment | Events not cleared, signal margin low | Read the event log and the margin value, and re-teach if necessary |
| Switching output not following process data | SIO output setting differs from the process data threshold | Verify the SSC configuration and the output mode in the parameters |
| Slow machine response | Using IO-Link process data for fast events | Use the SIO switching output or a hardware fast input for timing-critical signals |

Port LED patterns (steady, blinking) indicate communication state, but their meaning is manufacturer-specific. Consult the master and device manuals.

### Safety and Reliability Notes

- A smart sensor's diagnostics improve availability but do not make it a safety device. Safety functions require certified devices and architectures.
- Always define the PLC reaction to invalid data, lost communication, and wrong devices (safe state, alarm, or hold), instead of using the last value indefinitely.
- Writing parameters at runtime changes machine behavior. Interlock recipe writes with machine state, verify by read-back, and log changes.
- Behavior of Data Storage, startup, buffer handling, and error reporting varies by master and device, so verify against the manufacturer documentation and test before release.

**Key Points**

- IO-Link (IEC 61131-9) is a point-to-point digital link over standard unshielded sensor cable up to 20 m, backward compatible with conventional switching sensors in SIO mode.
- Smart sensors deliver process data, parameters, identification, events, and diagnostics, not just a switching bit.
- Transmission rates are COM1 4.8 kbaud, COM2 38.4 kbaud, and COM3 230.4 kbaud; COM3 reaches cycle times of roughly 400 µs.
- Process data (up to 32 bytes per direction) is cyclic; ISDU parameter access is acyclic and much slower, using index and subindex addressing.
- The IODD describes process data layout, parameters, and texts; keep the IODD version matched to the device firmware.
- Data Storage backs up parameters in the master so that a replacement device is configured automatically. Test the replacement procedure and the master's mode.
- Validate every device with an inspection level (type compatible or identical), and check both port status flags and value-level validity before using process data.
- IO-Link is not deterministic at the microsecond level; use SIO switching outputs or hardwired inputs for fast events.
- Use Class A ports for sensors and Class B ports where an auxiliary actuator supply is required.
- Standard IO-Link devices are not safety devices, and the standard link has no built-in security, so apply access control and network segmentation.

**Related Topics**

- IO-Link master configuration and fieldbus integration (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP)
- IODD files and engineering-tool workflows
- IO-Link Smart Sensor Profile and teach procedures
- IO-Link hubs, actuators, and Class B devices
- Condition monitoring and predictive maintenance with sensor diagnostics
- IO-Link Safety and IO-Link Wireless
- IT/OT integration of IO-Link data (MQTT, REST/JSON, OPC UA)
- PNP and NPN switching outputs and SIO mode
- Industrial network security and device access control
- Recipe management and automated sensor changeover