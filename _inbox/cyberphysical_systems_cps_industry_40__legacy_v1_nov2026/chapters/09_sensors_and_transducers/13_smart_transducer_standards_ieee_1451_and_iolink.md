## Smart Transducer Standards: IEEE 1451 and IO-Link


### Role in Cyber-Physical Systems and Industry 4.0

A cyber-physical system must know what each sensor or actuator is, how to convert its raw signal into engineering units, how to configure it, and how to replace it without manual re-engineering. Smart transducer standards answer these questions with machine-readable self-description, a defined data model, and a defined communication interface.

Two standards dominate this space:

- **IEEE 1451** is a family of smart transducer interface standards. It defines the **Transducer Electronic Data Sheet (TEDS)**, a machine-readable record of a transducer's identity, channels, units, and calibration. It also defines a functional model that separates network-side processing from transducer-side hardware. It is largely interface-agnostic, with parts for serial, multidrop, mixed-mode analog, wireless, and RFID links.
- **IO-Link** (IEC 61131-9, "Single-drop Digital Communication Interface for small sensors and actuators", SDCI) is a complete, deployed point-to-point protocol from the sensor to an **IO-Link master**, which bridges to fieldbuses and Industrial Ethernet. It carries cyclic process data, acyclic parameters, and diagnostic events, and it uses an XML **IO Device Description (IODD)** file as its machine-readable device description.

**Key Points**

- Both standards solve the same problem of **self-describing, replaceable, parameterizable sensors**, at different layers. IEEE 1451 emphasizes the description and information model (TEDS, NCAP/TIM). IO-Link specifies the wire, the protocol, the parameter model, and the device description file.
- In IEEE 1451, a **TIM** (Transducer Interface Module) hosts transducer channels and TEDS. An **NCAP** (Network Capable Application Processor) connects TIMs to a network and exposes them to applications.
- IEEE 1451.4 (mixed-mode) brought TEDS to analog sensors, notably IEPE accelerometers and microphones in test and measurement.
- IO-Link uses a 3-wire, unshielded, point-to-point link, typically up to 20 m, with a 24 V supply. Devices start in a plain switching mode (SIO) and switch to communication mode when the master sends a wake-up request.
- IO-Link data falls into four classes: **process data** (cyclic), **on-request data** (ISDU parameters, acyclic), **events**, and **direct parameters**.
- IO-Link has no native time-stamping. Timing accuracy depends on the master, fieldbus, and controller.
- Neither standard is a cybersecurity mechanism by itself. Secure the master, gateway, and network around them.
- Specification editions, part numbers, and figures change over time. Statements marked [Unverified] should be confirmed against the current documents listed in the source table.

### Shared Concepts

| Concept | IEEE 1451 term | IO-Link term |
| --- | --- | --- |
| Machine-readable device description | TEDS (embedded in the device, or virtual) | IODD (XML file, held off-device) plus identification parameters read from the device |
| Unique identity | Meta-TEDS identity and UUID (10 octets in IEEE 1451.0 [Unverified]); Basic TEDS in IEEE 1451.4 | VendorID and DeviceID (Direct Parameter Page 1), serial number parameter |
| Channel description | TransducerChannel TEDS | Process data description in the IODD |
| Calibration and scaling | Calibration TEDS, Transfer Function TEDS, templates | Gradient, offset, and unit in the IODD; vendor calibration parameters |
| Network-side gateway | NCAP | IO-Link master |
| Device-side module | TIM (STIM, TBIM) | IO-Link device |
| Parameter access | TEDS read/write commands | ISDU read/write (index and subindex) |
| Diagnostics | Status and commands defined per part | Events, Device Status, NAMUR NE107-style categories |
| Replacement without reconfiguration | Read TEDS from the new module | Data Storage (parameter backup and restore in the master) |

### IEEE 1451 Family

#### Architecture: NCAP, TIM, and Transducer Channels

The IEEE 1451 functional model splits the system into a network-facing processor and a transducer-facing module:

- **TIM (Transducer Interface Module):** a hardware module containing one or more **transducer channels** (sensor, actuator, or event sensor), signal conditioning, ADC/DAC, and the TEDS memory. Depending on the part, it appears as a STIM (IEEE 1451.2), TBIM (IEEE 1451.3), or an equivalent module.
- **NCAP (Network Capable Application Processor):** runs application logic, exposes a transducer services interface, and connects to a network.
- **Module communication:** the link between NCAP and TIM. It is defined by the specific IEEE 1451.x part, such as point-to-point serial, multidrop, wireless, or RFID.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 370" width="980" height="370" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="980" height="370" fill="#ffffff" />
<text x="490" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IEEE 1451 Reference Architecture (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="20" y="60" width="140" height="110" rx="8" fill="#eaf2fb" />
<rect x="200" y="60" width="210" height="110" rx="8" fill="#eaf2fb" />
<rect x="540" y="60" width="420" height="200" rx="8" fill="#f4f8ec" />
<rect x="555" y="95" width="140" height="70" rx="6" fill="#fff4e0" />
<rect x="555" y="180" width="140" height="65" rx="6" fill="#eaf2fb" />
<rect x="715" y="95" width="230" height="40" rx="6" fill="#eaf2fb" />
<rect x="715" y="145" width="230" height="40" rx="6" fill="#eaf2fb" />
<rect x="715" y="195" width="230" height="40" rx="6" fill="#eaf2fb" />
<rect x="540" y="292" width="420" height="44" rx="8" fill="#e8e8e8" />
</g>
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="90" y="100" font-weight="bold">Network</text>
<text x="90" y="120">OPC UA, MQTT,</text>
<text x="90" y="136">HTTP, SCADA,</text>
<text x="90" y="152">cloud</text>
<text x="305" y="88" font-weight="bold">NCAP</text>
<text x="305" y="108">Application logic</text>
<text x="305" y="126">Transducer services API</text>
<text x="305" y="144">Network interface</text>
<text x="305" y="160">(information model)</text>
<text x="750" y="82" font-weight="bold">TIM (STIM, TBIM, or equivalent)</text>
<text x="625" y="120" font-weight="bold">TEDS memory</text>
<text x="625" y="138">Meta, Channel,</text>
<text x="625" y="154">Calibration</text>
<text x="625" y="207" font-weight="bold">Conditioning</text>
<text x="625" y="225">ADC / DAC, timing</text>
<text x="830" y="120">Channel 1: sensor</text>
<text x="830" y="170">Channel 2: actuator</text>
<text x="830" y="220">Channel N: event sensor</text>
<text x="750" y="319" font-weight="bold">Physical process: transducers</text>
<text x="474" y="100" font-size="11">Module communication</text>
<text x="474" y="134" font-size="10">(IEEE 1451.2, .3, .4, .5, .7)</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none">
<line x1="160" y1="115" x2="198" y2="115" marker-start="url(#arr1451)" marker-end="url(#arr1451)" />
<line x1="410" y1="115" x2="538" y2="115" marker-start="url(#arr1451)" marker-end="url(#arr1451)" />
<line x1="750" y1="290" x2="750" y2="262" marker-start="url(#arr1451)" marker-end="url(#arr1451)" />
</g>
<text x="490" y="358" text-anchor="middle" font-size="12" fill="#111111">The NCAP faces the network; the TIM carries the TEDS that describe each transducer channel.</text>
</svg>

#### Parts of the Family

| Part | Scope | Typical use | Notes |
| --- | --- | --- | --- |
| IEEE 1451.0 | Common functions, commands, and TEDS formats independent of physical layer | Foundation for all other parts | Published 2007 [Unverified: confirm current edition] |
| IEEE 1451.1 | NCAP information model (object model for network-side applications) | Uniform network-side view of transducers | Original 1999; later revisions exist [Unverified year] |
| IEEE 1451.1.6 | Networked device communication with MQTT and JSON | IoT-style publication of transducer data | [Unverified: confirm designation and year] |
| IEEE 1451.2 | Point-to-point serial link between STIM and NCAP (Transducer Independent Interface) | Legacy embedded designs | 1997; STIM with a 10-line interface |
| IEEE 1451.3 | Multidrop digital communication and TEDS (TBIM) | Distributed transducer buses | 2003; limited adoption |
| IEEE 1451.4 | Mixed-mode: analog signal plus digital TEDS access, with template-based TEDS | IEPE accelerometers, microphones, bridge sensors in test and measurement | 2004; the most widely used part in data acquisition |
| IEEE 1451.5 | Wireless transducer interface (802.11, 802.15.1 Bluetooth, 802.15.4 ZigBee, 6LoWPAN) | Wireless sensor nodes | 2007 |
| IEEE 1451.7 | Transducers with RFID systems | Tags carrying sensor data | 2010 |
| IEEE 1451.99 | Harmonization of IoT devices and systems | Protocol adaptation to IoT platforms | [Unverified: confirm designation and year] |

ISO/IEC/IEEE adoptions (for example ISO/IEC/IEEE 21450 for the common functions, and 21451-x for several parts) exist [Unverified: confirm numbers and editions].

#### Transducer Electronic Data Sheet (TEDS)

A TEDS is a structured data block that stores information about a transducer. Its purposes are:

1. **Self-identification:** manufacturer, model, version, serial number.
2. **Self-description:** number and types of channels, physical units, data model (integer or floating point), ranges, timing capability.
3. **Calibration data:** correction curves, calibration date, and calibration interval.
4. **Application data:** user-assigned names, geographic location, and vendor-specific extensions.

Representative TEDS blocks in IEEE 1451.0 include the Meta TEDS (whole-module properties), TransducerChannel TEDS (per-channel properties), Calibration TEDS, User's Transducer Name TEDS, and PHY TEDS (physical layer properties). The full list, tuple encodings, and access codes are in the standard and vary by part [Unverified: consult the standard for the complete set].

Binary TEDS are commonly organized as type-length-value (TLV) tuples. Units are described as exponents of SI base units, so a receiver can check dimensional consistency. Acceleration in $\mathrm{m/s^2}$, for example, corresponds to an exponent of $+1$ on the meter and $-2$ on the second.

A physical value is often obtained from a raw reading $x$ through a polynomial transfer function stored in the TEDS:

$$y = \sum_{i=0}^{n} c_i\,x^{i}$$

For an IEPE accelerometer described by a sensitivity $S$ in mV/g, a measured voltage $V$ in mV converts to acceleration in g as:

$$a_g = \frac{V}{S}$$

#### Discovery and Data Flow

```mermaid
sequenceDiagram
    participant App as NCAP application
    participant NCAP as NCAP services
    participant TIM as TIM
    App->>NCAP: Discover TIMs and channels
    NCAP->>TIM: Read Meta-TEDS
    TIM-->>NCAP: Channel count, timing, identity
    NCAP->>TIM: Read TransducerChannel TEDS and Calibration TEDS
    TIM-->>NCAP: Units, data model, conversion parameters
    NCAP->>NCAP: Build raw-to-engineering-unit conversion
    App->>NCAP: Read channel data
    NCAP->>TIM: Trigger and read raw sample
    TIM-->>NCAP: Raw data
    NCAP-->>App: Value in SI units with timestamp
```

The flow shows the plug-and-play idea: no per-sensor configuration files are needed, because the NCAP builds its conversion from what the TIM reports. Command names, timing models (immediate, triggered, pre- and post-trigger capture), and sampling behaviors are part-specific, so confirm them in the standard for the part in use.

#### IEEE 1451.2 and 1451.3: Module Interfaces

- **IEEE 1451.2** defines a STIM connected to an NCAP by a 10-line Transducer Independent Interface (TII). It has a synchronous serial data path plus trigger, interrupt, acknowledge, and power lines. It is a legacy, embedded, point-to-point design.
- **IEEE 1451.3** defines a Transducer Bus Interface Module (TBIM) on a multidrop bus. The physical layer is derived from a home-networking technology [Unverified detail]. Adoption has been limited.

#### IEEE 1451.4: Mixed-Mode Interface and Template-Based TEDS

IEEE 1451.4 adds TEDS to analog sensors without changing their analog signal path. A small 1-Wire memory device holds the TEDS. In "TEDS mode," the sensor line is used for digital access, and in "sensor mode" it carries the analog measurement. Class 1 and Class 2 mixed-mode interfaces differ in wiring and excitation arrangement [Unverified: confirm electrical details in the standard].

Two TEDS formats exist:

1. **Basic TEDS (64 bits):** the minimum identity record.
2. **Template-based TEDS:** a template ID selects a predefined layout (for example, accelerometers, microphones, bridge sensors), and the TEDS supplies the parameters for that template (sensitivity, reference frequency, reference temperature, calibration date).

| Basic TEDS field | Width (bits) |
| --- | --- |
| Manufacturer ID | 14 |
| Model number | 15 |
| Version letter | 5 |
| Version number | 6 |
| Serial number | 24 |

Many data acquisition systems read the TEDS of connected IEPE (integrated electronics piezoelectric) sensors and configure sensitivity, units, and channel names automatically. This is the most common practical use of IEEE 1451 in industry, primarily in test, measurement, and condition-monitoring instrumentation.

#### IEEE 1451.5 and 1451.7

- **IEEE 1451.5** maps the TIM and NCAP model onto wireless standards. It lets wireless sensor nodes expose TEDS and channel data through a common model.
- **IEEE 1451.7** connects the model to RFID systems, so a tag can carry a sensor value and a TEDS-based description.

#### Information Model and IoT Bindings

IEEE 1451.1 defines an object-oriented view of the NCAP so that applications see transducers uniformly regardless of module interface. IoT-oriented parts bind that model to MQTT and JSON payloads. A design principle for Industry 4.0 is to keep the TEDS-style description (identity, units, scaling, calibration, quality) alongside every published value. Applications then need no out-of-band documentation to interpret the data.

#### Adoption and Practical Caveats

- The IEEE 1451.4 mixed-mode approach has strong practical adoption in vibration, acoustic, and dynamic measurement.
- The digital module-interface parts (IEEE 1451.2 and 1451.3) have seen limited adoption in factory automation, and the field bus and IO-Link ecosystems fill that role [Inference].
- Vendors implementing "IEEE 1451" may implement only some parts, some TEDS types, or a subset of commands. Check the conformance statement of the product, not just the label.

### IO-Link

#### System Overview

An IO-Link system has three parts:

1. **IO-Link devices:** sensors, actuators, or hubs with an IO-Link interface.
2. **IO-Link master:** provides one or more ports, each with a point-to-point link to one device. The master is a gateway to a fieldbus or Industrial Ethernet, and some masters also offer OPC UA, MQTT, or REST/JSON interfaces (vendor-specific).
3. **Engineering tooling:** an IODD interpreter and configuration tool (often integrated into the PLC engineering software or the master's web interface), and IODD files, publicly searchable through the IODDfinder database.

IO-Link is not a fieldbus. Each port is a separate two-node link, and the master multiplexes the ports onto the upstream network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 390" width="980" height="390" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="980" height="390" fill="#ffffff" />
<text x="490" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IO-Link Point-to-Point Topology (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="20" y="70" width="170" height="100" rx="8" fill="#eaf2fb" />
<rect x="280" y="50" width="230" height="290" rx="8" fill="#f4f8ec" />
<rect x="295" y="95" width="200" height="46" rx="6" fill="#fff4e0" />
<rect x="295" y="155" width="200" height="46" rx="6" fill="#fff4e0" />
<rect x="295" y="215" width="200" height="46" rx="6" fill="#fff4e0" />
<rect x="295" y="275" width="200" height="46" rx="6" fill="#fff4e0" />
<rect x="660" y="92" width="300" height="52" rx="8" fill="#eaf2fb" />
<rect x="660" y="152" width="300" height="52" rx="8" fill="#eaf2fb" />
<rect x="660" y="212" width="300" height="52" rx="8" fill="#eaf2fb" />
<rect x="660" y="272" width="300" height="52" rx="8" fill="#e8e8e8" />
</g>
<g font-size="12" fill="#111111" text-anchor="middle">
<text x="105" y="104" font-weight="bold">PLC, edge gateway,</text>
<text x="105" y="122" font-weight="bold">or cloud</text>
<text x="105" y="146">OPC UA, MQTT, SCADA</text>
<text x="395" y="76" font-weight="bold">IO-Link Master</text>
<text x="395" y="122">Port 1 (Class A)</text>
<text x="395" y="182">Port 2 (Class B)</text>
<text x="395" y="242">Port 3 (Class A)</text>
<text x="395" y="302">Port 4 (Class A)</text>
<text x="810" y="114" font-weight="bold">IO-Link sensor</text>
<text x="810" y="131">process data, parameters, events</text>
<text x="810" y="174" font-weight="bold">IO-Link actuator</text>
<text x="810" y="191">aux power via Class B port</text>
<text x="810" y="234" font-weight="bold">IO-Link I/O hub</text>
<text x="810" y="251">many binary channels on one port</text>
<text x="810" y="294" font-weight="bold">Standard 3-wire sensor</text>
<text x="810" y="311">SIO mode, no communication</text>
<text x="235" y="104" font-size="11">Fieldbus or</text>
<text x="235" y="140" font-size="11">Ethernet</text>
<text x="577" y="108" font-size="11">3-wire, up to 20 m</text>
<text x="577" y="168" font-size="11">IO-Link</text>
<text x="577" y="228" font-size="11">IO-Link</text>
<text x="577" y="288" font-size="11">SIO</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none">
<line x1="190" y1="120" x2="278" y2="120" marker-start="url(#arrIOL)" marker-end="url(#arrIOL)" />
<line x1="495" y1="118" x2="658" y2="118" />
<line x1="495" y1="178" x2="658" y2="178" />
<line x1="495" y1="238" x2="658" y2="238" />
<line x1="495" y1="298" x2="658" y2="298" />
</g>
<text x="490" y="368" text-anchor="middle" font-size="12" fill="#111111">Each port is a separate link: SIO, or communication at COM1 (4.8), COM2 (38.4), or COM3 (230.4 kbaud).</text>
</svg>

#### Physical Layer

| Item | Typical value or rule | Note |
| --- | --- | --- |
| Connector | M12 (A-coded, 4 or 5 pin) or M8 | Master side may be IP67 block or IP20 cabinet module |
| Pin 1 | L+ (supply, nominal 24 V, 18 to 30 V) |  |
| Pin 3 | L− (0 V) |  |
| Pin 4 | C/Q (communication or switching signal) | Push-pull in communication mode |
| Pin 2 | Second signal (Class A), or auxiliary supply + (Class B) |  |
| Pin 5 | Not connected (Class A), or auxiliary supply − (Class B) | Class B is for actuators needing more power |
| Cable | Unshielded 3-wire acceptable; maximum length 20 m | Capacitance and resistance limits apply [Unverified exact limits] |
| Master supply per port | Minimum guaranteed current of about 200 mA [Unverified] | Confirm with the master datasheet |

Operating modes on the C/Q line:

- **SIO (Standard I/O) mode:** the default at power-up. The device behaves like a conventional switching sensor, so an IO-Link device can replace a standard sensor on a standard input.
- **SDCI (IO-Link) mode:** entered when the master sends a **wake-up request** (a current pulse on the line). After a successful start-up, communication continues until the port is switched back.

#### Transmission and Data Link Layer

- **Baud rates:** COM1 = 4.8 kbaud, COM2 = 38.4 kbaud, COM3 = 230.4 kbaud. A device supports one of these, and the master detects it.
- **UART frame:** 11 bits per character (1 start, 8 data, 1 even parity, 1 stop).
- **Byte order:** multi-byte values are transmitted most significant byte first (big-endian).
- **Master-driven, cyclic:** the master sends a **master message** and the device answers with a **device message** in each **M-sequence**. Timing is set by the master cycle time, which must be at least the device's minimum cycle time.

An M-sequence has this structure:

| Element | Content |
| --- | --- |
| M-sequence control (MC) | Read/write bit, communication channel (Process, Page, Diagnosis, ISDU), and address |
| Checksum / M-sequence type (CKT) | M-sequence type and a 6-bit checksum |
| Master data | Process data output and/or on-request data, depending on the M-sequence type |
| Device data | Process data input and/or on-request data |
| Checksum / status (CKS) | Event flag, process data valid flag, and 6-bit checksum |

The four communication channels carry, respectively, cyclic **process data**, **page** (direct parameters), **diagnosis** (events), and **ISDU** (indexed service data) traffic. Field layouts, M-sequence type names, and their process and on-request byte counts are defined in the specification [Unverified: confirm bit layouts before implementing a stack].

**Minimum cycle time estimate.** With $N$ total bytes on the line per M-sequence (master and device, including checksum bytes) at baud rate $f_{baud}$, the character time alone gives:

$$T_{min} \approx \frac{11\,N}{f_{baud}}$$

Inter-character delays and the device response delay add to this, so the real value is larger. With $N = 8$, the character-time lower bounds are about 0.382 ms at COM3, 2.29 ms at COM2, and 18.3 ms at COM1. The specification allows master cycle times as low as roughly 0.4 ms at COM3 [Unverified].

**Process data throughput** for $N_{PD}$ payload bytes per cycle at cycle time $T_{cycle}$:

$$R_{PD} = \frac{8\,N_{PD}}{T_{cycle}}$$

For 4 bytes at 2.3 ms, this is about 13.9 kbit/s.

**Cycle time encoding.** The cycle time parameters on Direct Parameter Page 1 use a 2-bit time base $b$ and a 6-bit multiplier $m$ [Unverified: confirm in the specification]:

- $b = 00$: $T = 0.1\,\text{ms} \times m$
- $b = 01$: $T = 6.4\,\text{ms} + 0.4\,\text{ms} \times m$
- $b = 10$: $T = 32\,\text{ms} + 1.6\,\text{ms} \times m$

#### Data Objects

| Data class | Direction and timing | Content | Access |
| --- | --- | --- | --- |
| Process data (PD) | Cyclic, both directions; up to 32 bytes each way in V1.1 [Unverified] | Measurement values, switching bits, control values | Mapped into the PLC or gateway process image |
| Direct parameters | Acyclic, small fixed pages (Page 1, Page 2) | Cycle times, M-sequence capability, revision, process data lengths, VendorID, DeviceID, FunctionID, system command | Page communication channel |
| ISDU (Indexed Service Data Unit) | Acyclic, on request; a large object is segmented over many cycles | Parameters addressed by index (16 bit) and subindex (8 bit): identification, configuration, teach, diagnostics | ISDU communication channel |
| Events | Signaled by the event flag in the device response, then read via diagnosis channel | Notification, Warning, or Error with an event code | Diagnosis channel |

The **time to transfer a parameter** that needs $N$ bytes with $N_{OD}$ on-request bytes per cycle is approximately:

$$t_{ISDU} \approx \left\lceil \frac{N}{N_{OD}} \right\rceil T_{cycle}$$

For a 64-byte parameter with 2 on-request bytes per cycle and a 2.3 ms cycle, this is about 74 ms. Parameter transfers are therefore much slower than process data, so keep bulk configuration out of time-critical paths.

Commonly used **standard indices** (confirm in the specification [Unverified]):

| Index | Object |
| --- | --- |
| 0x0000 / 0x0001 | Direct Parameter Page 1 / Page 2 |
| 0x0002 | System (standard) command |
| 0x0003 | Data Storage index |
| 0x000C | Device access locks |
| 0x0010 to 0x0018 | Vendor name, vendor text, product name, product ID, product text, serial number, hardware revision, firmware revision, application-specific tag |
| 0x0024 | Device status |
| 0x0025 | Detailed device status |

**Device Access Locks** (index 0x000C) can block parameter writes, Data Storage, local parameterization, and local user interface use. They are a basic protection against accidental or unauthorized changes on the device.

Data types used in ISDU and process data include Boolean, signed and unsigned integers of various bit lengths, IEEE 754 32-bit floating point, strings and octet strings, and records and arrays of these.

#### Start-Up Sequence and Master Port States

```mermaid
flowchart TD
    A["Power on: port operates in SIO mode"] --> B["Master sends wake-up request"]
    B --> C["Device responds; master establishes communication at a supported baud rate"]
    C --> D["Startup: master reads Direct Parameter Page 1 - VendorID, DeviceID, cycle time, revision, PD lengths"]
    D --> E{"Identity and revision match the port configuration?"}
    E -->|"No"| X["Port fault: master reports mismatch event or falls back per configuration"]
    E -->|"Yes"| F["Data Storage: upload or download parameter set as configured"]
    F --> G["Preoperate: parameterization via ISDU, on-request data only"]
    G --> H["Operate: cyclic process data plus on-request data and events"]
    H -->|"communication lost"| X
```

The compatibility check between the configured and the connected device is called **validation**. Validation and Data Storage behavior (no check, type-compatible, identical device, backup only, backup and restore) are configurable per port in most masters [Unverified: option names vary by vendor and master].

#### Data Storage and Device Replacement

With **Data Storage**, the master keeps a copy of the device's parameter set. When a device is replaced by a compatible one, the master can download the stored parameters to it automatically, so no engineering tool is needed on site. The usable parameter storage per device is limited (on the order of 2 kB in V1.1 [Unverified]), and a device or vendor may exclude some parameters. Confirm that a replacement device revision is accepted by the validation setting.

#### IO Device Description (IODD)

The IODD is an XML file (with an accompanying schema, plus optional icons and translated text) supplied by the device vendor. An IODD typically contains:

- **Device identity:** VendorID, DeviceID, names, text, and version information.
- **Process data description:** how the bits of the process data are split into variables, with data type, bit offset, scaling (gradient and offset), and unit.
- **Variable (parameter) collection:** ISDU index, subindex, data type, access rights, default and range, and menu placement.
- **User interface description:** menus and groupings for generic engineering tools.
- **Text and language resources.**

Exact XML element and attribute names are defined in the IODD specification and should be taken from it, not from examples [Unverified].

The IODD is what makes IO-Link "plug-and-play" in engineering: a generic tool can build a parameter dialog and decode process data for any device from the IODD alone. IODDs are identified by VendorID and DeviceID, and some vendors publish several IODD versions per device revision.

#### Profiles

IO-Link profiles standardize common behaviors so that different vendors' devices look alike. Examples include the Common Profile (identification and diagnosis), the Smart Sensor Profile (measurement data channels, switching signal channels, teach), Binary Data Channel and Process Data Variable profiles, and a Firmware Update Profile [Unverified: confirm the current profile list and editions]. Profiles reduce integration effort but are optional, so a device may use only vendor-specific definitions.

#### Diagnostics and NAMUR NE107

NAMUR NE107 defines a standardized set of device status categories: failure, function check, out of specification, and maintenance required. IO-Link's **Device Status** parameter maps to that scheme:

| Value | Meaning |
| --- | --- |
| 0 | Device operating properly |
| 1 | Maintenance required |
| 2 | Out of specification |
| 3 | Function check |
| 4 | Failure |

Events carry a code plus qualifier information (mode, type, and source), and the event type is Notification, Warning, or Error. Predictive maintenance signals (operating hours, temperature, signal quality, switching cycle counts) are usually exposed as ISDU parameters, sometimes as process data, and their meaning is vendor-specific.

#### Extensions and Ecosystem

- **IO-Link Safety:** an extension for functional safety communication over IO-Link, using a black-channel approach with safety-capable masters and devices. Claimed safety levels depend on the certified product [Unverified: confirm the specification version and its scope].
- **IO-Link Wireless:** a wireless variant for cable-free devices (industrial 2.4 GHz band). It is defined in a separate specification and is reported to be standardized in the IEC 61139 series [Unverified: confirm designation].
- **Upstream integration:** masters map process data into fieldbus process images (PROFINET, EtherNet/IP, EtherCAT, and others). Acyclic ISDU access is usually reached through function blocks, a master web/REST interface, or an OPC UA companion specification for IO-Link [Unverified: confirm current availability and vendor support].
- **IO-Link security:** the base protocol has no authentication or encryption. A security extension has been discussed by the IO-Link Community [Unverified status], so today security relies on access control at the master, network segmentation, and device access locks.
- **Specification versions:** V1.0 and V1.1 exist, with V1.1.x maintenance releases [Unverified: confirm the latest]. A V1.1 master supports V1.0 and V1.1 devices, while a V1.0 master supports only V1.0 devices.

### IEEE 1451 and IO-Link Compared

| Aspect | IEEE 1451 | IO-Link |
| --- | --- | --- |
| Primary purpose | Standard self-description (TEDS) and functional model for smart transducers | Complete sensor-to-master communication for factory automation |
| Scope | Description, information model, and per-part module interfaces | Electrical, protocol, parameter model, device description, engineering workflow |
| Topology | Depends on part: point-to-point, multidrop, wireless, RFID, mixed-mode analog | Point-to-point (master port to device) |
| Description format | Binary TEDS in the device (and text-based forms) | IODD XML off-device, identification data in the device |
| Sensor types most served | Analog dynamic sensors (IEEE 1451.4), general transducer modules | Industrial binary, analog, and smart sensors and actuators |
| Time synchronization | Timing and triggering concepts in the model | None native; depends on master and fieldbus |
| Replacement without tools | Read TEDS from the new module | Data Storage parameter restore |
| Industrial ecosystem | Instrumentation and test and measurement, research | Large multi-vendor factory automation ecosystem; the IO-Link Community reports installed-node counts in the tens of millions [Unverified: check current figures] |
| Security | Not addressed by the standard itself | Not addressed by the base protocol |

Related interfaces that fill neighboring roles: **HART** (digital communication over 4 to 20 mA loops, common in process instrumentation), **IEPE without TEDS** (analog only), and **OPC UA companion specifications** and **Asset Administration Shell** models (upstream semantic layers). The choice depends on the sensor class, the installed base, and the control architecture.

### Combined Architecture in Industry 4.0

```mermaid
flowchart LR
    subgraph FIELD["Field devices"]
        D1["IO-Link sensors and actuators"]
        D2["IEPE sensors with 1451.4 TEDS"]
    end
    subgraph GATE["Gateways"]
        M["IO-Link master: ports, Data Storage, event handling"]
        DAQ["DAQ or NCAP: reads TEDS, converts raw data"]
    end
    subgraph EDGE["Edge layer"]
        SEM["Semantic mapper: IODD and TEDS to unified metadata"]
        LOC["Local logic and safety functions"]
    end
    subgraph PLAT["Platform"]
        BUS["OPC UA or MQTT with defined payload schema"]
        TS["Time-series storage"]
        DT["Digital twin, asset registry, maintenance"]
    end
    D1 --> M
    D2 --> DAQ
    M --> SEM
    DAQ --> SEM
    SEM --> BUS
    SEM --> LOC
    BUS --> TS
    TS --> DT
    DT -.->|"configuration and calibration updates"| SEM
```

Design principles:

- **One canonical metadata model.** Whichever standard supplies the description (IODD or TEDS), map it into one asset model with identity, units, scaling, range, calibration version, and status. Downstream analytics then never depend on the source standard. The exact mapping is a design choice, not defined by either standard [Inference].
- **Keep safety local.** Trip logic must act through local controllers, not through cloud services.
- **Time-stamp at the edge.** IO-Link carries no time stamp, so the controller or gateway assigns one. Record whether it is sample time or arrival time.
- **Manage IODD and TEDS as artifacts.** Store IODD files and TEDS dumps in version control, tied to device revisions.
- **Publish quality with values.** Include unit, scaling version, and NE107-style status with each value.

**Example: Semantic Payload Derived From IO-Link Identification Data**

```json
{
  "asset_id": "line3-conv-sensor-07",
  "source": {
    "protocol": "IO-Link",
    "master_port": 2,
    "vendor_id": 1234,
    "device_id": 567890,
    "product_name": "Example distance sensor",
    "serial_number": "SN-000123",
    "firmware_revision": "1.4.2"
  },
  "values": [
    {"name": "distance", "value": 30.0, "unit": "mm", "status": "OK"}
  ],
  "diagnostics": {
    "ne107": "OK",
    "iodd_version": "1.2",
    "ts": "2026-09-30T08:15:30Z"
  }
}
```

The values are illustrative and not from a specific device.

### Worked Examples

#### Example: Basic TEDS Field Packing (Illustrative Layout)

This packs the five IEEE 1451.4 Basic TEDS fields into a 64-bit word, most significant field first. It illustrates the field widths only. The real on-wire bit order and character encoding of the version letter are defined by the standard and must be checked before parsing actual TEDS memory [Unverified].

```python
FIELDS = (
    ("manufacturer_id", 14),
    ("model_number", 15),
    ("version_letter", 5),
    ("version_number", 6),
    ("serial_number", 24),
)


def pack_basic_teds(values):
    word = 0
    for name, width in FIELDS:
        v = values[name]
        if not 0 <= v < (1 \<\< width):
            raise ValueError(f"{name} does not fit in {width} bits")
        word = (word << width) | v
    return word


def unpack_basic_teds(word):
    out, shift = {}, 64
    for name, width in FIELDS:
        shift -= width
        out[name] = (word \>\> shift) & ((1 << width) - 1)
    return out


packed = pack_basic_teds({
    "manufacturer_id": 17,
    "model_number": 1234,
    "version_letter": 1,
    "version_number": 2,
    "serial_number": 100000,
})
print(f"0x{packed:016X}")
info = unpack_basic_teds(packed)
print(info)
print(chr(64 + info["version_letter"]))  # illustrative 1 -> 'A' mapping
```

**Output**

```plaintext
0x00442690420186A0
{'manufacturer_id': 17, 'model_number': 1234, 'version_letter': 1, 'version_number': 2, 'serial_number': 100000}
A
```

#### Example: IO-Link Timing Calculations

```python
import math


def decode_cycle_time_ms(byte):
    base = (byte >> 6) & 0b11
    mult = byte & 0x3F
    if base == 0:
        return 0.1 * mult
    if base == 1:
        return 6.4 + 0.4 * mult
    if base == 2:
        return 32.0 + 1.6 * mult
    raise ValueError("reserved time base")


def mseq_min_time_ms(total_bytes, baud):
    """Character-time lower bound; real cycle times are longer."""
    return total_bytes * 11 / baud * 1000.0


def isdu_time_ms(n_bytes, od_per_cycle, cycle_ms):
    return math.ceil(n_bytes / od_per_cycle) * cycle_ms


for b in (0x0A, 0x45, 0x82):
    print(f"0x{b:02X} -> {decode_cycle_time_ms(b):.1f} ms")

for name, baud in (("COM1", 4800), ("COM2", 38400), ("COM3", 230400)):
    print(f"{name}: {mseq_min_time_ms(8, baud):.3f} ms")

print(f"ISDU 64 bytes: {isdu_time_ms(64, 2, 2.3):.1f} ms")
```

**Output**

```plaintext
0x0A -> 1.0 ms
0x45 -> 8.4 ms
0x82 -> 35.2 ms
COM1: 18.333 ms
COM2: 2.292 ms
COM3: 0.382 ms
ISDU 64 bytes: 73.6 ms
```

The cycle time encoding follows the scheme described in the timing section [Unverified: confirm against the specification]. The M-sequence byte count of 8 is an assumption for illustration.

#### Example: Decoding Process Data and Device Status

The process data layout below is hypothetical: a big-endian signed 16-bit value with a gradient of 0.1, followed by one byte of switching bits. A real layout must come from the device's IODD.

```python
import struct

NE107 = {
    0: "OK",
    1: "Maintenance required",
    2: "Out of specification",
    3: "Function check",
    4: "Failure",
}


def decode_pdin(raw):
    value_raw, flags = struct.unpack(">hB", raw)  # big-endian int16 + flag byte
    return {
        "value": round(value_raw * 0.1, 1),  # gradient from the (hypothetical) IODD
        "ssc1": bool(flags & 0x01),
        "ssc2": bool(flags & 0x02),
    }


print(decode_pdin(bytes([0x01, 0x2C, 0x01])))
print(decode_pdin(bytes([0xFF, 0x9C, 0x02])))
print(NE107[2])
```

**Output**

```plaintext
{'value': 30.0, 'ssc1': True, 'ssc2': False}
{'value': -10.0, 'ssc1': False, 'ssc2': True}
Out of specification
```

### Selection and Deployment Checklist

1. Identify the sensor class: dynamic analog (vibration, acoustic) favors IEPE with IEEE 1451.4 TEDS. Discrete and process-level sensors and actuators in machines favor IO-Link.
2. Confirm the **conformance level**: which IEEE 1451 parts and TEDS types, or which IO-Link specification version and profiles, the product implements.
3. Check the **master** for supported IO-Link version, port classes (A or B), validation and Data Storage options, and upstream interfaces (fieldbus, OPC UA, REST, MQTT).
4. Budget **cycle time** and **parameter transfer time** against the application, using the timing formulas.
5. Obtain and version-control **IODD files** (or TEDS dumps) for every device revision in service.
6. Define the **canonical asset metadata** (identity, units, scaling, calibration version, status) and the mapping from IODD or TEDS to it.
7. Assign **time stamps** at a defined point and document the timing accuracy.
8. Plan **device replacement**: Data Storage settings, allowed revision differences, and a test procedure after swap.
9. Apply **access controls**: master access, device access locks, network segmentation, and authenticated upstream protocols.
10. Monitor device status and events, and feed them into maintenance planning.

### Common Pitfalls

- Assuming "IEEE 1451 compliant" means all parts, all TEDS types, and full plug-and-play across vendors.
- Treating the IODD as optional documentation. Without the right IODD, process data cannot be decoded reliably in generic tools.
- Using an IODD for the wrong device revision, so scaling or bit layout is misinterpreted.
- Setting strict "identical device" validation and then being unable to swap in a compatible replacement, or setting "no check" and silently accepting a wrong device type.
- Expecting a large parameter set or firmware transfer to complete quickly. ISDU transfers are segmented and slow.
- Ignoring that a device's minimum cycle time may exceed what the master or fieldbus schedule provides, which can reduce update rates.
- Assuming IO-Link provides time synchronization or timestamps.
- Exceeding the 20 m cable limit or using unsuitable cable, and confusing Class A and Class B port wiring.
- Relying on Data Storage as a full configuration backup when the device excludes some parameters from storage.
- Leaving IO-Link parameter access open on a network-reachable master. The protocol itself does not authenticate anything.
- Reading TEDS from a mismatched sensor after a swap, and applying the previous sensor's calibration.
- Mixing units without consulting the description (TEDS unit exponents or IODD unit codes).

**Conclusion**

IEEE 1451 and IO-Link both make sensors self-describing and replaceable, but at different layers. IEEE 1451 supplies a general-purpose transducer information model and the TEDS concept, with a mature niche in mixed-mode analog instrumentation (IEEE 1451.4). IO-Link supplies a complete, widely deployed factory-floor solution that combines a point-to-point wire protocol, a parameter model, event diagnostics, and an XML device description. In Industry 4.0 architectures the two ideas converge: whichever standard supplies the description, publish values together with their identity, units, scaling, calibration version, and health status, keep time-stamping and safety logic local, and treat device descriptions (IODD files or TEDS) as version-controlled engineering artifacts.

**Verification Sources**

| Topic | Primary source to consult |
| --- | --- |
| IEEE 1451 parts, TEDS formats, commands | IEEE Standards Association and IEEE Xplore (IEEE Std 1451.0, 1451.4, and other parts) |
| ISO/IEC/IEEE adoptions | ISO catalogue (21450, 21451 series) |
| IO-Link protocol, indices, M-sequences | IO-Link Community: IO-Link Interface and System Specification |
| SDCI standard text | IEC 61131-9 |
| IODD schema and files | IO-Link Community (IODD specification) and the IODDfinder database |
| IO-Link profiles, Safety, Wireless, security extensions | IO-Link Community specification downloads |
| NAMUR NE107 | NAMUR recommendation NE 107 |

**Related Topics**

- Transducer Electronic Data Sheet encoding and template design
- IEPE signal conditioning and constant-current excitation
- IO-Link master integration with PROFINET, EtherNet/IP, and EtherCAT
- IODD parsing and automated engineering workflows
- OPC UA companion specifications for sensors and IO-Link
- Asset Administration Shell submodels for digital nameplates and technical data
- MQTT Sparkplug and JSON payload design for sensor telemetry
- IO-Link Safety and functional safety fundamentals (IEC 61508)
- IO-Link Wireless and industrial wireless sensor networks
- Sensor calibration traceability and calibration data management
- Predictive maintenance using sensor diagnostic parameters
- Industrial cybersecurity for field-level devices (IEC 62443)