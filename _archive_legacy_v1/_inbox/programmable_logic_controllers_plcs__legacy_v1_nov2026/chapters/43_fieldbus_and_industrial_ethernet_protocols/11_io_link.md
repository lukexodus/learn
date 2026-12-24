## IO Link

### Overview

IO-Link is a point-to-point digital communication interface between a master and a single small sensor or actuator. It reuses the familiar three-wire connection of a standard switching sensor and adds bidirectional serial communication on the signal line. A PLC gets more than a bit: it also gets measured values, parameters, diagnostics and identification data.

IO-Link is not a fieldbus in the strict sense, because each port connects exactly one device. The IO-Link master acts as a gateway between its ports and an upper-level fieldbus or industrial Ethernet network such as PROFINET, EtherNet/IP, EtherCAT or Modbus TCP.

**Key Points**

- One master port connects to exactly one device (or one hub).
- Standard unshielded cable up to 20 m is used, with the same M12 or M8 connectors as ordinary sensors.
- A port runs either in IO-Link communication mode or in SIO mode (plain digital switching).
- Cyclic process data (up to 32 bytes in and 32 bytes out per device) is separate from acyclic on-request data (parameters, identification, diagnostics) and from events.
- Devices are described by IODD files, which engineering tools use to configure them.
- The master can store a device's parameter set (Data Storage), enabling tool-free device replacement.
- Extensions exist for functional safety (IO-Link Safety) and wireless links (IO-Link Wireless).

### Standards, Versions and Community

- IO-Link is described by its community as the first globally standardized IO technology for sensors and actuators, standardized in IEC 61131-9. [io-link](https://io-link.com/)
- The current edition is EN IEC 61131-9:2022, titled "Single-drop digital communication interface for small sensors and actuators (SDCI)". SDCI is the formal name for the technology commonly marketed as IO-Link. [standards](https://shop.standards.ie/en-ie/standards/en-iec-61131-9-2022-1306497_saig_cenelec_cenelec_3183427)
- The base specification "IO-Link Interface and System" has long been published as version 1.1.3 (June 2019). Test specifications and safety extensions reference it. [profibus](https://www.profibus.com/download/io-link-safety-test-assessment-specification)
- Starting with Package 2024 and base specification version 1.1.4, the community bundles cross-checked specification versions into packages. A package includes the interface and system specification, test specification, IODD specification, common profile specification, and the IO-Link Safety and IO-Link Wireless extensions with their test specifications. [io-link](https://io-link.com/share/Downloads/Package-2024-released/IO-Link-MaintenanceCycle_04_25.pdf)
- The IO-Link Community is operated under the umbrella of PI (PROFIBUS & PROFINET International).

### System Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img">
<title>IO-Link System Architecture (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">IO-Link System Architecture (svg_diagram)</text>
<rect x="30" y="55" width="120" height="55" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="90" y="86" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">PLC</text>
<line x1="150" y1="82" x2="230" y2="82" stroke="#1f4e99" stroke-width="3" />
<text x="190" y="72" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Fieldbus / Ethernet</text>
<rect x="230" y="55" width="190" height="55" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="325" y="78" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">IO-Link Master</text>
<text x="325" y="96" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">(ports, data storage, gateway)</text>
<rect x="480" y="55" width="250" height="55" rx="6" fill="#e6f5e6" stroke="#2e7d32" />
<text x="605" y="78" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">IODD files + engineering tool</text>
<text x="605" y="96" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">(parameterization, identification)</text>
<line x1="420" y1="82" x2="480" y2="82" stroke="#2e7d32" stroke-width="2" stroke-dasharray="5 4" />
<line x1="250" y1="110" x2="80" y2="235" stroke="#555555" stroke-width="2" />
<line x1="287" y1="110" x2="220" y2="235" stroke="#555555" stroke-width="2" />
<line x1="325" y1="110" x2="360" y2="235" stroke="#555555" stroke-width="2" />
<line x1="362" y1="110" x2="500" y2="235" stroke="#555555" stroke-width="2" />
<line x1="400" y1="110" x2="640" y2="235" stroke="#555555" stroke-width="2" />
<rect x="241" y="104" width="18" height="12" fill="#d4a800" stroke="#555555" />
<rect x="278" y="104" width="18" height="12" fill="#d4a800" stroke="#555555" />
<rect x="316" y="104" width="18" height="12" fill="#d4a800" stroke="#555555" />
<rect x="353" y="104" width="18" height="12" fill="#d4a800" stroke="#555555" />
<rect x="391" y="104" width="18" height="12" fill="#d4a800" stroke="#555555" />
<text x="110" y="180" font-family="Arial, sans-serif" font-size="10" fill="#111111">max. 20 m per link</text>
<rect x="20" y="235" width="120" height="55" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="80" y="257" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Port 1</text>
<text x="80" y="275" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Distance sensor</text>
<rect x="160" y="235" width="120" height="55" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="220" y="257" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Port 2</text>
<text x="220" y="275" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">IO-Link hub (8 DI)</text>
<rect x="300" y="235" width="120" height="55" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="360" y="257" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Port 3 (Class B)</text>
<text x="360" y="275" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Valve manifold</text>
<rect x="440" y="235" width="120" height="55" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="500" y="257" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Port 4</text>
<text x="500" y="275" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">RFID read/write head</text>
<rect x="580" y="235" width="120" height="55" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="640" y="257" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Port 5 (SIO)</text>
<text x="640" y="275" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Standard switching sensor</text>
<text x="380" y="330" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">One device per port; hubs fan out standard I/O behind a single IO-Link port</text>
</svg>

### Physical Layer

#### Connector Pinout (M12, A-coded)

| Pin | Class A port | Class B port |
| --- | --- | --- |
| 1 | L+ (18 to 30 V supply, nominal 24 V) | L+ |
| 2 | Optional extra digital signal (DI/DQ) or not used | P24 (auxiliary power for actuators) |
| 3 | L− (0 V) | L− |
| 4 | C/Q (communication and switching signal) | C/Q |
| 5 | Not used | N24 (auxiliary power return) |

#### Electrical and Cable Rules

| Item | Typical specification |
| --- | --- |
| Topology | Point-to-point, star around the master |
| Cable | Unshielded, 3-wire (Class A) or 5-wire (Class B) |
| Maximum cable length | 20 m |
| Signal levels | 24 V logic on C/Q (switching in the IEC 61131-2 style) |
| Typical master port current (Class A) | At least 200 mA on L+ [verify per master] |
| Class B auxiliary power | Separate supply, galvanically separated, higher current for actuators |
| Connectors | M12 and M8 standard sensor connectors; some devices use other mechanical forms |

Because the cable is unshielded and standard, existing 3-wire sensor wiring can often be reused for IO-Link.

### Transmission Modes and Port Startup

#### Baud Rates

| Mode | Baud rate | Bit time |
| --- | --- | --- |
| COM1 | 4.8 kbaud | About 208 µs |
| COM2 | 38.4 kbaud | About 26 µs |
| COM3 | 230.4 kbaud | About 4.3 µs |

Each byte is sent in a UART frame of 11 bits: 1 start bit, 8 data bits, 1 even-parity bit and 1 stop bit. A device supports one of the three rates, and the master finds it automatically.

#### SIO Mode

SIO (standard I/O) mode means the port behaves like a conventional digital input or output. A device that has not been woken up, or a master port set to digital input or output, works in SIO mode. This allows a mixed installation of IO-Link devices and ordinary sensors on the same master.

#### Wake-up and Startup

The master sends a wake-up current pulse on the C/Q line. A device capable of IO-Link wakes up and answers. The master then tries the communication rates until the device replies. After identification it moves the device through the states below.

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> WakeUp: Port configured for IO-Link
    WakeUp --> Startup: Device answers at COM3, COM2 or COM1
    WakeUp --> SIO: No device answer
    SIO --> WakeUp: Retry
    Startup --> Preoperate: Identity and cycle time checked
    Preoperate --> Operate: Parameters written, cyclic exchange enabled
    Operate --> Preoperate: Parameter change or restart
    Operate --> Inactive: Communication lost or port disabled
```

### Data Link Layer: M-Sequences

Communication consists of master message and device response pairs called M-sequences. The master always initiates, and the device answers within a short response delay.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="100%" role="img">
<title>IO-Link M-sequence Structure (svg_diagram)</title>
<rect width="640" height="260" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">IO-Link M-sequence Structure (svg_diagram)</text>
<text x="60" y="55" font-family="Arial, sans-serif" font-size="12" fill="#111111">Master message</text>
<rect x="60" y="65" width="60" height="40" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="120" y="65" width="60" height="40" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="180" y="65" width="140" height="40" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="320" y="65" width="120" height="40" fill="#fff4d6" stroke="#8a6d00" />
<text x="90" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">MC</text>
<text x="150" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">CKT</text>
<text x="250" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">PD out (0..32 B)</text>
<text x="380" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">OD (0..n B)</text>
<text x="60" y="140" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device message</text>
<rect x="60" y="150" width="140" height="40" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="200" y="150" width="120" height="40" fill="#fff4d6" stroke="#8a6d00" />
<rect x="320" y="150" width="60" height="40" fill="#dbe9ff" stroke="#1f4e99" />
<text x="130" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">PD in (0..32 B)</text>
<text x="260" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">OD (0..n B)</text>
<text x="350" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">CKS</text>
<text x="60" y="215" font-family="Arial, sans-serif" font-size="10" fill="#111111">MC: read/write bit, channel (2 bits), address (5 bits) CKT: M-sequence type (2 bits), checksum (6 bits)</text>
<text x="60" y="232" font-family="Arial, sans-serif" font-size="10" fill="#111111">CKS: event flag, PD-valid flag, checksum (6 bits) PD = process data OD = on-request data</text>
<text x="60" y="249" font-family="Arial, sans-serif" font-size="10" fill="#111111">Each byte is an 11-bit UART frame (start, 8 data, even parity, stop).</text>
</svg>

#### Cycle Time

The M-sequence cycle time is roughly:

$$T_{M\text{-}seq} \approx T_{bit} \times \left(11 \times (N_M + N_D) + t_A + t_{idle}\right)$$

Here $N_M$ is the number of bytes in the master message, $N_D$ is the number of bytes in the device message, and $t_A$ and $t_{idle}$ are the response delay and idle time expressed in bit times. This is an approximation. Exact values depend on the specification version and device.

**Example**

A device at COM3 ($T_{bit} \approx 4.34\,\mu s$) sends 2 bytes of process data in, no process data out, and 1 on-request byte per cycle. The master message has MC, CKT and 1 OD byte ($N_M = 3$). The device message has 2 PD bytes, 1 OD byte and CKS ($N_D = 4$). Assume 10 bit times for response delay and idle combined:

$$T_{M\text{-}seq} \approx 4.34\,\mu s \times (11 \times 7 + 10) \approx 378\,\mu s$$

**Output**

About 0.38 ms, so the device would report a minimum cycle time of about 0.4 ms. The master cycle time is set per port and must be at least as long as the device's minimum cycle time.

### Communication Channels and Data Types

| Channel | Direction | Content |
| --- | --- | --- |
| Process data | Cyclic, up to 32 bytes in and 32 bytes out | Measured values, switching states, setpoints, with a PD-valid flag |
| On-request data (ISDU) | Acyclic, transported in the OD field of the M-sequence | Parameters, identification, diagnostic data, commands |
| Page channel | Acyclic | Direct Parameter Page for startup data |
| Events | Device-initiated with an event flag | Notifications, warnings, errors |

- **ISDU** stands for Indexed Service Data Unit. A parameter is addressed by an index and optional subindex. Because the OD field carries only a few bytes per cycle, large parameter transfers take many cycles.
- **Events** carry a qualifier (instance, type such as notification, warning or error, and mode such as appears or disappears) and an event code. The master forwards them to the PLC as diagnostic alarms.

#### Direct Parameter Page 1

| Address | Content |
| --- | --- |
| 0x00 | Master command |
| 0x01 | Master cycle time |
| 0x02 | Minimum cycle time of the device |
| 0x03 | M-sequence capability |
| 0x04 | Revision ID |
| 0x05 | Process data input length |
| 0x06 | Process data output length |
| 0x07 to 0x08 | Vendor ID |
| 0x09 to 0x0B | Device ID |
| 0x0F | System command |

Vendor ID plus Device ID uniquely identify the device type and link it to the right IODD.

#### Selected Standard ISDU Indexes

| Index | Parameter |
| --- | --- |
| 0x0002 | System command |
| 0x0003 | Data Storage index |
| 0x000C | Device access locks |
| 0x0010 | Vendor name |
| 0x0012 | Product name |
| 0x0013 | Product ID |
| 0x0015 | Serial number |
| 0x0016 | Hardware revision |
| 0x0017 | Firmware revision |
| 0x0018 | Application-specific tag |
| 0x0024 | Device status |
| 0x0025 | Detailed device status |
| 0x0028 | Process data input (read-back) |
| 0x0029 | Process data output (read-back) |

Always confirm index assignments in the device's IODD and datasheet. Vendor-specific parameters start above the standardized range.

### IODD: IO Device Description

- An IODD is an XML-based file set that describes a device: identity, parameters with data types and ranges, process data layout, menus, events, texts in several languages and an image.
- IODDs let the IO-Link master and higher-level systems recognize connected devices automatically and configure them correctly. [jumo](https://www.jumo.group/ae/en/services/faq/io-link)
- The community also defines a Common Profile specification, and a profile mechanism based on IODD snippets is described in the Package 2024 changes, with a requirement for a uniform profile look and feel in IODDs. [io-link](https://io-link.com/share/Downloads/Package-2024-released/IO-Link-MaintenanceCycle_04_25.pdf)
- IODD files are downloaded from the device manufacturer or the IODD finder service and imported into the engineering tool or master web interface.

### Master Features

#### Port Configuration

| Parameter | Typical options |
| --- | --- |
| Port mode | Deactivated, IO-Link manual, IO-Link autostart, digital input (SIO), digital output (SIO) |
| Validation | No check; type-compatible (Vendor ID and Device ID match); identical (also serial number match) |
| Data Storage | Disabled, backup and restore, restore only |
| Cycle time | Fastest possible or a fixed value |
| Process data length | Taken from the device or configured to match |

#### Data Storage and Device Replacement

The master can hold a copy of a device's parameter set in non-volatile memory. The specification limits the data storage size per device (2,048 bytes in the base specification). After a replacement of the same device type, the master can download the stored parameters automatically, so no engineering tool is needed.

```mermaid
flowchart TD
    A[Device fails] --> B[Technician swaps in same type of device]
    B --> C[Master wakes up port, reads Vendor ID and Device ID]
    C --> D{Validation passes?}
    D -- No --> E[Port flags identity mismatch, device not started]
    D -- Yes --> F{Data Storage restore enabled?}
    F -- No --> G[Device runs with factory or manual parameters]
    F -- Yes --> H[Master downloads stored parameter set]
    H --> I[Device enters OPERATE with original settings]
```

### IO-Link Devices

- **Smart sensors:** proximity, distance, pressure, temperature, flow, level and vibration sensors with value output plus parameters and diagnostics.
- **Actuators:** valve manifolds, small drives, lights and signal columns.
- **IO-Link hubs (I/O modules):** convert several standard digital or analog signals into one IO-Link device.
- **Identification devices:** RFID and code-reader heads with read/write access.
- **Special devices:** power supplies, condition-monitoring sensors and communication adapters.

### IO-Link Safety

IO-Link Safety extends the technology with functional safety. It lets safety-related sensors and actuators communicate with a safety controller over the same IO-Link wiring.

- IO-Link Safety brings functional safety to IO-Link and enables secure communication between safety-related sensors, actuators and the higher-level safety control system. [io-link](https://io-link.com/)
- IO-Link Safety is covered by IEC 61139-2. [arcweb](https://www.arcweb.com/blog/io-link-wireless-now-international-iec-standard)
- TÜV SÜD has tested and certified the IO-Link Safety specification V1.1.4. [io-link](https://io-link.com/news/news-detail/io-link-safety-reaches-important-milestone-retuev-sued-certifies-specification)
- Components are an FS-Master and FS-Device. Safety data rides on the standard channel using a black-channel approach, where a safety protocol layer detects corruption, delay, loss and repetition errors [achievable safety integrity depends on the certified components and the overall safety function].

### IO-Link Wireless

- IO-Link Wireless is an extension of conventional IO-Link communication that connects sensors and actuators wirelessly to control systems. [jumo](https://www.jumo.group/ae/en/services/faq/io-link)
- The IEC published IEC 61139-3:2023 for IO-Link Wireless in November 2023. Version 1.1 of the community specification was published in 2018. [arcweb](https://www.arcweb.com/blog/io-link-wireless-now-international-iec-standard)
- It suits moving or hard-to-wire parts, such as tool changers and rotating tables. Cycle times, range and coexistence behavior depend on the wireless master and radio environment.

### IT and Cloud Integration

- The newer JSON integration specification (version 2) adds support for IO-Link Wireless and expanded MQTT functions. [io-link](https://io-link.com/news/news-detail/new-machine-readable-specification-for-json-mapping)
- The specification is fully described with OpenAPI and AsyncAPI, so it is machine-readable. [profibus](https://www.profibus.com/newsroom/press-news/io-link-releases-new-machine-readable-specification-for-json-mapping)
- Many masters also expose a web server, REST/JSON access and OPC UA servers, which allows analytics software to read device data without passing through the PLC.

### PLC Integration

#### Integration Methods

| Method | Description |
| --- | --- |
| Fieldbus master block | IP67 or IP20 IO-Link master with PROFINET, EtherNet/IP, EtherCAT or Modbus TCP interface |
| Master module in the PLC rack | Dedicated IO-Link master communication module [models vary by vendor] |
| EtherCAT terminal | IO-Link master terminals inside a terminal-based I/O system |
| Acyclic access | PROFINET record read/write, CIP explicit messaging, EtherCAT CoE or vendor function blocks for ISDU access |

Process data appears in the PLC's I/O image like any other fieldbus input and output. Parameters and identification data are accessed acyclically.

#### Reading Process Data

**Example**

A hypothetical distance sensor on master port 3 supplies 2 bytes of process data in the byte order shown. Bits 15 to 2 hold the distance in 0.1 mm units and bits 1 and 0 hold two switching outputs. The IODD of a real device defines the real layout, and the byte order in the PLC image depends on the platform and master.

```st
VAR
    PdIn        : ARRAY[0..1] OF BYTE;  // mapped from master port 3 input image
    PortOk      : BOOL;                 // master status: port in OPERATE and PD valid
    Raw16       : WORD;
    DistRaw     : UINT;
    Distance_mm : REAL;
    Sw1         : BOOL;
    Sw2         : BOOL;
    SensorFault : BOOL;
END_VAR

IF PortOk THEN
    Raw16       := SHL(BYTE_TO_WORD(PdIn[0]), 8) OR BYTE_TO_WORD(PdIn[1]);
    DistRaw     := WORD_TO_UINT(SHR(Raw16, 2));
    Distance_mm := UINT_TO_REAL(DistRaw) * 0.1;
    Sw1         := (Raw16 AND 16#0001) <> 0;
    Sw2         := (Raw16 AND 16#0002) <> 0;
    SensorFault := FALSE;
ELSE
    Distance_mm := 0.0;   // or hold the last valid value, per application rule
    Sw1         := FALSE;
    Sw2         := FALSE;
    SensorFault := TRUE;
END_IF;
```

**Output**

With a valid port and raw process data `16#1F42`, the distance field is `16#1F42 >> 2 = 2000`, so `Distance_mm` is 200.0 and both switching outputs are 0. If the device disconnects, `PortOk` goes FALSE, the outputs fall back to a defined state and `SensorFault` is set.

#### Acyclic Parameter Access

Most platforms provide a function block or message mechanism. The call shape below is hypothetical, and real names and parameters vary by vendor.

```st
// Hypothetical vendor function block: read ISDU index 16#0010 (vendor name) on port 3
fbReadIsdu(Execute := bStart, Port := 3, Index := 16#0010, SubIndex := 0);
IF fbReadIsdu.Done THEN
    sVendorName := fbReadIsdu.Data;
END_IF;
```

### Commissioning Procedure

1. Select devices and masters, and confirm port class (A or B), current budget and cable length (maximum 20 m).
2. Wire each device to its own port with standard sensor cable. Do not split or branch the C/Q line.
3. Import the IODD files into the engineering tool and add the master to the PLC hardware configuration.
4. Set each port mode, validation level and process data length, and enable Data Storage where wanted.
5. Download the configuration, then check that each port reaches OPERATE and shows no identity mismatch.
6. Parameterize each device (scaling, switching points, filters) through the tool or ISDU writes.
7. Map process data into the PLC program and qualify it with port status and PD-valid information.
8. Test fault handling by unplugging devices and by swapping in a replacement.

### Design Rules

- Use only one device per port. Use an IO-Link hub if several simple sensors share one location.
- Keep cable length at or below 20 m and use unshielded standard sensor cable.
- Use a Class B port or separate auxiliary supply for actuators with high current demand, and keep the auxiliary supply separate from the sensor supply.
- Keep cables away from high-current or switching power lines to limit EMC problems.
- Check the port current rating against the total consumption of each device, including startup current and any device capacitance.
- Match master cycle time to the slowest device on the port, and plan for the long transfer time of large ISDU parameter sets.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Port stays in SIO mode | Port not set to IO-Link, device not IO-Link capable, wake-up failed | Port mode, device type, wiring on C/Q |
| Identity mismatch | Wrong device type or serial number under strict validation | Vendor ID, Device ID, validation level |
| Process data invalid | Device not in OPERATE, cable fault, supply too low | Port state, cable, supply voltage |
| Intermittent communication | Cable above 20 m, poor contacts, EMC interference | Cable length, connectors, routing |
| Parameters not restored after replacement | Data Storage disabled or parameter set too large | Data Storage mode, device storage size |
| Actuators do not move on a Class B port | Auxiliary supply missing or miswired | Pins 2 and 5, auxiliary supply |
| Device events flooding the PLC | Warning or fault condition active at the device | Event codes and the device manual |

### Comparison with Related Technologies

| Technology | Wiring | Data per node | Typical use |
| --- | --- | --- | --- |
| Plain digital I/O (SIO) | 3 wires | 1 bit | Simple switching sensors |
| Analog 4 to 20 mA / 0 to 10 V | 2 to 4 wires | One value | Legacy transmitters |
| IO-Link | 3 to 5 wires, point-to-point | Up to 32 bytes in and out plus acyclic data | Smart sensors, parameter-rich actuators |
| AS-Interface | Two-wire bus with power | 4 bits per slave in classic form | Many simple binary devices on one cable |
| Fieldbus nodes (PROFINET, EtherNet/IP) | Ethernet | Large | Controllers, drives, I/O stations |

IO-Link and AS-Interface solve different problems and can coexist on the same machine.

### Security Notes

IO-Link itself has no authentication or encryption on the wired link. Protect the master's web interface, JSON/REST and OPC UA services by network segmentation, authentication and firmware updates. Treat parameter write access as a controlled function, using device access locks where the device supports them.

**Conclusion**

IO-Link turns ordinary sensor wiring into a digital link with process data, parameters, diagnostics and identification. It adds little cabling cost, and its master, IODD and Data Storage concepts support fast commissioning and tool-free device replacement. PLC engineers should qualify process data with port status, plan cycle time from the device's minimum, and use the extensions (Safety, Wireless, JSON) only after checking the actual device and master support.

**Related Topics**

- IODD files and IO-Link engineering tools
- IO-Link Safety (FS-Master, FS-Device)
- IO-Link Wireless
- IO-Link Common Profile and smart sensor profiles
- JSON/REST and OPC UA access to IO-Link masters
- PROFINET and EtherNet/IP integration of IO-Link masters
- Fieldbus comparison for the sensor/actuator level
- Condition monitoring with IO-Link sensors

**Next Steps**

- Configure a master port, import an IODD and read process data from a smart sensor.
- Practice Data Storage by swapping a device and confirming automatic parameter restore.
- Write a PLC function that decodes process data and handles port faults safely.
- Study acyclic parameter access in your PLC platform (ISDU read/write function blocks or messages).