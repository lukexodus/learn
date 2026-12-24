## IO-Link Architecture: Master, Device, and Port Classes


### Overview

IO-Link is a point-to-point digital communication interface for the lowest level of the automation hierarchy: sensors, actuators, RFID readers, valve terminals and small I/O hubs. It is standardized as the Single-drop Digital Communication Interface for small sensors and actuators (SDCI) in IEC 61131-9 and is maintained by the IO-Link Community. Unlike a fieldbus, IO-Link does not form a shared bus. Each port of an **IO-Link master** connects to exactly one **device** over a short, unshielded cable. The master then passes the data upstream to a PLC over a fieldbus or Industrial Ethernet network.

Product documentation describes the physical interface as a three-wire, unshielded cable up to 20 m, in which the C/Q line toggles between 24 V and 0 V at a defined baud rate. This line carries process data, diagnostics and parameter requests on the same wire. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/bench-testing-br-x20ds4387-io-link-current-sensor-output)

**Key Points**

- **Topology**: Strictly point-to-point (one master port, one device). Many devices are reached by using many ports, or an IO-Link hub that aggregates standard I/O.
- **Roles**: The master initiates all communication. The device only replies. The master also acts as a gateway to the upstream network.
- **Port classes**: Class A ports provide a basic 3-wire connection (L+, L-, C/Q) plus an optional extra channel on pin 2. Class B ports add an isolated auxiliary supply (P24/N24) on pins 2 and 5 for higher-power actuators.
- **Transmission rates**: COM1 (4.8 kbaud), COM2 (38.4 kbaud) and COM3 (230.4 kbaud). A V1.1 master supports all three, while a device supports one.
- **Data types**: Cyclic process data, acyclic on-request data (parameters, diagnostics), and events.
- **Backward compatibility with plain I/O**: A port can fall back to standard I/O (SIO) mode and work with conventional 24 V sensors and actuators.
- **Extensions**: IO-Link Safety (functional safety over the same interface) and IO-Link Wireless (a wireless extension) build on the same device model.

### Position in the Automation Hierarchy

IO-Link sits below the fieldbus. The master is the only node that appears on the upstream network, and the connected devices are reached through the master's process image and acyclic services.

```mermaid
flowchart TD
    PLC["Controller (PLC / PC)"] -->|"Fieldbus / Industrial Ethernet"| M["IO-Link Master (gateway)"]
    M --> P1["Port 1 (Class A)"]
    M --> P2["Port 2 (Class A)"]
    M --> P3["Port 3 (Class B)"]
    M --> P4["Port 4 (Class A or SIO)"]
    P1 --> D1["IO-Link sensor"]
    P2 --> D2["IO-Link sensor"]
    P3 --> D3["Valve terminal / actuator"]
    P4 --> D4["Standard 24 V sensor (SIO)"]
    TOOL["Engineering tool + IODD files"] -.->|"Parameterization via master"| M
    PSU["24 V supply (sensor)"] --> M
    PSU2["24 V aux supply (actuator, Class B)"] --> M
```

### Architecture Components

| Component | Role |
| --- | --- |
| **IO-Link master** | Owns the ports, runs the communication state machine per port, stores the port configuration, relays data to the upstream controller, and optionally backs up device parameters |
| **IO-Link device** | The sensor, actuator or hub. Holds identification data, parameters, process data, events and (for most devices) technology-specific application logic |
| **Port** | The physical and logical interface between master and device. Defined by its class (A or B) and by its operating mode |
| **Cable and connector** | 3-wire (Class A) or 5-wire (Class B) unshielded cable up to 20 m. M12 5-pin A-coded connectors are widespread. M8 variants are also used [typical] |
| **IODD** | IO Device Description file (XML) that describes a device's parameters, process data and texts for engineering tools |
| **Engineering/configuration tool** | Reads IODDs, configures ports and devices through the master |
| **Upstream network** | Fieldbus or Industrial Ethernet that carries the master's process image to the controller |

### IO-Link Master

#### Master Types and Ports

A master typically provides 4, 8 or more ports and is available in several forms:

- Block-style IP67 modules with M12 sockets mounted on the machine.
- IP20 modules for the control cabinet.
- Cards or modules in modular I/O systems.
- Modules integrated into other networks. Examples are devices that combine an IO-Link master with a connection to the AS-Interface network.

A V1.1 master supports all three transmission rates and adapts to each device. Vendor documentation states that under specification V1.1 the master supports all data transmission rates and adapts automatically to the rate supported by the connected device. [bihl-wiedemann](https://bihl-wiedemann.de/eb/products/a-list/a-asi-io-link-masters-ip67-m12/t/BWU3821)

#### Master Functional Blocks

| Block | Function |
| --- | --- |
| Physical layer | Drives the C/Q line (push-pull 24 V logic), supplies L+, detects wake-up and short circuits |
| Data link layer | Handles message framing (M-sequences), mode control, process data handling, ISDU transport, command and event handling |
| Application layer | Maps cyclic process data and acyclic requests to the master's interface |
| Configuration manager | Applies the port configuration (mode, validation, cycle time) and checks the connected device |
| Process data exchange | Exchanges cyclic input and output data with the upstream process image |
| On-request data exchange | Handles read and write of parameters, diagnostics and commands |
| Data storage | Keeps a backup copy of a device's parameters so a replacement device can be restored automatically |
| Diagnosis unit | Collects events and port status for the upstream system |

The names of these blocks follow the specification's reference model, and exact decomposition varies between implementations [verify against IEC 61131-9].

#### Standardized Master Interface

Later revisions of the specification define a **Standardized Master Interface (SMI)**, an API through which tools and gateway software configure ports and exchange data with devices independently of the upstream fieldbus. Its details are defined in the current system specification [verify the exact version in which SMI is mandatory].

#### Port Configuration

A master port is configured by:

1. **Port mode** (see the next section).
2. **Cycle time**: Automatic (the device's minimum cycle time) or a fixed value.
3. **Validation / device check**: Whether and how strictly the master compares the connected device's VendorID and DeviceID with an expected device. Typical settings are no check, type-compatible check, or a check with data storage backup and restore [names vary by vendor].
4. **Data storage mode**: Backup and restore, restore only, or disabled.
5. **Process data lengths**: Derived from the device or checked against the configured expectation.

#### Process Image and Port Qualifier

Each port presents its process data to the upstream controller. Data sheets show per-port process data of up to 32 bytes, plus one qualifier byte. One master data sheet lists up to 32 bytes of process data plus 1 byte of PQI for each IO-Link port. The **PQI** (Port Qualifier Information) byte reports the validity and status of the port's data, such as whether a device is communicating and whether it has a pending event [bit layout: verify in the master manual]. [bihl-wiedemann](https://bihl-wiedemann.de/pl/download/dl1_datasheet/en_data_sheet_4400.pdf)

### Port Modes and Startup

A port operates in one of several modes:

| Mode | Behavior |
| --- | --- |
| IO-Link | The master and device communicate over C/Q with the IO-Link protocol |
| Digital input (SIO/DI) | C/Q is read as a plain digital input from a standard sensor |
| Digital output (SIO/DO) | C/Q drives a plain digital output |
| Deactivated | The port is switched off |

Class A ports additionally expose pin 2 as a separate digital channel. Product documentation states that on a Class A port, pin 4 is configurable as IO-Link, DI or DO, and pin 2 offers an additional digital I/O. Vendors also describe wiring options for the digital channels, such as single wiring (one input or output per connection), Y wiring (two per connection) and mixed wiring (one input and one output). [bihl-wiedemann](https://www.bihl-wiedemann.de/ca/download/dl1_datasheet/en_data_sheet_4386.pdf)

```mermaid
stateDiagram-v2
    [*] --> Deactivated
    Deactivated --> DigitalInput: configure as DI
    Deactivated --> DigitalOutput: configure as DO
    Deactivated --> Startup: configure as IO-Link (wake-up pulse)
    Startup --> PreOperate: device answers, COM rate found
    PreOperate --> Operate: parameters checked / data storage done
    Operate --> Operate: cyclic process data exchange
    Operate --> Startup: communication lost, retry
    Startup --> Fault: no device or validation mismatch
    Fault --> Startup: device replaced or reconfigured
```

**Startup sequence (typical)**

1. The master wakes the device with a current pulse on C/Q. The device, which was in standard I/O mode, switches to IO-Link communication.
2. The master finds the device's transmission rate, which it tries in a defined order of rates [verify the order and retry rules in the specification].
3. In the **PreOperate** phase, the master reads the device identification (VendorID, DeviceID, protocol revision, cycle time, process data sizes), validates it, and applies data storage and parameters.
4. In the **Operate** phase, the cyclic process data exchange begins.

### IO-Link Device

#### Device Types

Typical devices include proximity and photoelectric sensors, pressure and temperature sensors, RFID readers, valve terminals, motor starters, lighting and signaling elements, and hubs that bridge to conventional I/O.

#### Device Model

A device consists of:

- **Physical and data link layers** that mirror the master's counterparts and answer the master's requests.
- **Application layer** with the parameter manager (reads and writes parameters), data storage support, and an event dispatcher.
- **Device application**: The technology-specific functions (switching logic, measurement, drive control).

#### Identification

| Item | Purpose |
| --- | --- |
| VendorID (2 bytes) | Registered vendor identity |
| DeviceID (3 bytes) | Device type within the vendor's range |
| Revision ID | Protocol revision supported (V1.0 or V1.1) |
| Min. cycle time | Fastest cycle the device can handle |
| Process data size (in/out) | Number of bytes exchanged cyclically |
| Function ID / profile | Common profile membership, when applicable |

#### Parameters and Indices

Device parameters are addressed by **index** (and subindex). Standard indices include the direct parameter pages (indices 0 and 1) and the ISDU (Indexed Service Data Unit) space for identification, diagnostics and device-specific parameters. Representative standard entries are:

| Index | Content |
| --- | --- |
| 0 | Direct parameter page 1 (cycle times, revision, process data sizes, VendorID, DeviceID) |
| 2 | System command (for example reset functions) |
| 3 | Data storage index |
| 12 | Device access locks |
| 16–24 | Vendor name, vendor text, product name, product ID, product text, serial number, hardware revision, firmware revision, application-specific tag |
| 36–37 | Device status and detailed device status |
| 40–41 | Process data input / output copy |

These index assignments are from the specification's standard parameter list and should be confirmed in the current IEC 61131-9 text before implementation [verify].

#### IODD

The IODD is an XML file that describes the device's identity, parameter structure, process data layout, menus and texts in several languages. A tool imports the IODD so the user sees named parameters and decoded process data instead of raw bytes. IO-Link specification packages bundle the IODD specification with the interface and test specifications.

#### Events

A device reports events (errors, warnings, notifications, such as a short circuit or a calibration due) with a code and a qualifier. The master collects them and passes them to the controller or engineering tool.

### Port Classes

The IO-Link specification defines two port classes, which differ in connector wiring and power.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, Helvetica, sans-serif">
<title>IO-Link Port Class A and Class B Pin Assignment (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IO-Link Port Class A and Class B Pin Assignment (svg_diagram)</text>
<text x="130" y="62" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Port Class A</text>
<text x="500" y="62" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Port Class B</text>
<circle cx="130" cy="170" r="76" fill="#f4f6f7" stroke="#34495e" stroke-width="2" />
<circle cx="96" cy="136" r="12" fill="#a0522d" stroke="#34495e" /><text x="96" y="140" text-anchor="middle" font-size="12" fill="#ffffff">1</text>
<circle cx="164" cy="136" r="12" fill="#d5d8dc" stroke="#34495e" /><text x="164" y="140" text-anchor="middle" font-size="12" fill="#111111">2</text>
<circle cx="164" cy="204" r="12" fill="#2874a6" stroke="#34495e" /><text x="164" y="208" text-anchor="middle" font-size="12" fill="#ffffff">3</text>
<circle cx="96" cy="204" r="12" fill="#212f3d" stroke="#34495e" /><text x="96" y="208" text-anchor="middle" font-size="12" fill="#ffffff">4</text>
<circle cx="130" cy="170" r="12" fill="#ffffff" stroke="#34495e" /><text x="130" y="174" text-anchor="middle" font-size="12" fill="#111111">5</text>
<text x="222" y="134" font-size="12" fill="#111111">Pin 1: L+ (24 V)</text>
<text x="222" y="156" font-size="12" fill="#111111">Pin 2: I/Q (extra DI/DO)</text>
<text x="222" y="178" font-size="12" fill="#111111">Pin 3: L- (0 V)</text>
<text x="222" y="200" font-size="12" fill="#111111">Pin 4: C/Q (IO-Link / SIO)</text>
<text x="222" y="222" font-size="12" fill="#111111">Pin 5: not connected</text>
<circle cx="500" cy="170" r="76" fill="#f4f6f7" stroke="#34495e" stroke-width="2" />
<circle cx="466" cy="136" r="12" fill="#a0522d" stroke="#34495e" /><text x="466" y="140" text-anchor="middle" font-size="12" fill="#ffffff">1</text>
<circle cx="534" cy="136" r="12" fill="#e67e22" stroke="#34495e" /><text x="534" y="140" text-anchor="middle" font-size="12" fill="#111111">2</text>
<circle cx="534" cy="204" r="12" fill="#2874a6" stroke="#34495e" /><text x="534" y="208" text-anchor="middle" font-size="12" fill="#ffffff">3</text>
<circle cx="466" cy="204" r="12" fill="#212f3d" stroke="#34495e" /><text x="466" y="208" text-anchor="middle" font-size="12" fill="#ffffff">4</text>
<circle cx="500" cy="170" r="12" fill="#e67e22" stroke="#34495e" /><text x="500" y="174" text-anchor="middle" font-size="12" fill="#111111">5</text>
<text x="592" y="134" font-size="12" fill="#111111">Pin 1: L+ (24 V)</text>
<text x="592" y="156" font-size="12" fill="#111111">Pin 2: P24 (aux supply +)</text>
<text x="592" y="178" font-size="12" fill="#111111">Pin 3: L- (0 V)</text>
<text x="592" y="200" font-size="12" fill="#111111">Pin 4: C/Q (IO-Link / SIO)</text>
<text x="592" y="222" font-size="12" fill="#111111">Pin 5: N24 (aux supply 0 V)</text>
<text x="40" y="290" font-size="11" fill="#111111">Class A: pin 1/3 power the device, pin 4 carries communication, pin 2 is an optional extra digital channel.</text>
<text x="40" y="308" font-size="11" fill="#111111">Class B: pins 2/5 form an additional, galvanically isolated actuator supply (P24/N24).</text>
<text x="40" y="326" font-size="11" fill="#111111">Schematic of an M12 5-pin A-coded socket. Pin positions are illustrative and not to scale.</text>
</svg>

Vendor pin tables confirm this assignment. On a Class A port, pin 1 is L+, pin 2 is a digital input I/Q, pin 3 is L-, pin 4 is C/Q for IO-Link, DI or DO, and pin 5 is not connected. On a Class B port, pin 2 becomes P24, pin 5 becomes N24, and the other pins are unchanged. One manufacturer describes the Class B supply as an additional galvanically isolated power supply, fed from an auxiliary 24 V source, via pin 2 (P24) and pin 5 (N24). [smcworld](https://www.smcworld.com/upfiles/etc/international/imm/EX245-TF2Z395.pdf)[bihl-wiedemann](https://bihl-wiedemann.de/ca/products/a-list/a-asi-io-link-masters-ip67-m12/t/BWU2853)

#### Class Comparison

| Property | Class A | Class B |
| --- | --- | --- |
| Wires used | 3 (4 with pin 2 channel) | 5 |
| Pin 2 | Optional digital channel (I/Q) | P24 (actuator supply +) |
| Pin 5 | Not connected | N24 (actuator supply 0 V) |
| Power for actuators | Limited to the sensor supply (L+) | Separate, isolated supply via P24/N24 |
| Typical use | Sensors, small actuators, hubs | Valve terminals, motor starters, high-current actuators |
| Per-port L+ current (typical) | About 200–500 mA, derated with temperature | Same for L+, plus the P24 budget |

#### Power and Derating

Per-port limits depend on the master and on temperature. Example data sheet values show that the L+ and C/Q current limit per port may fall as the ambient temperature rises. One datasheet lists 500 mA per port up to +40 °C, 400 mA at +55 °C and 200 mA at +70 °C. The actuator supply of Class B ports also varies by product: some masters offer a few amperes per port, others offer a smaller figure. Always check the master's data sheet. [bihl-wiedemann](https://bihl-wiedemann.de/pl/download/dl1_datasheet/en_data_sheet_5160.pdf)

**Compatibility**

| Device | Class A port | Class B port |
| --- | --- | --- |
| Class A device (pins 1, 3, 4) | Works | Works. A device that uses pin 2 as a digital channel needs checking, because that pin carries P24 on a Class B port |
| Class B device | Only if the extra supply is provided separately and the port gives enough L+ current | Works |

This matrix is a general guideline, and the manufacturer's data sheets decide compatibility. For example, one vendor states that connected Class B devices with higher current consumption must be supplied directly from a separate power supply when used on a Class A style terminal assignment. [bihl-wiedemann](https://bihl-wiedemann.de/dk/products/a-list/a-asi-io-link-masters-ip67-m12/t/BWU4775)

#### Electrical Rules and Cable

- **Cable**: Unshielded 3-wire (Class A) or 5-wire (Class B), at most 20 m. The specification also limits cable capacitance and resistance [verify exact limits].
- **Logic levels**: Switching thresholds of about 5 V (low) and 15 V (high) are typical on master inputs.
- **Voltage drop**: For a copper cable with $\rho \approx 0.0175\ \Omega\,\text{mm}^2/\text{m}$, conductor cross-section $A = 0.34\ \text{mm}^2$ and length $L = 20$ m:

$$R_{loop} = \frac{2\rho L}{A} = \frac{2 \times 0.0175 \times 20}{0.34} \approx 2.06\ \Omega$$

With a 200 mA load, the drop on the supply loop is:

$$\Delta V = I \cdot R_{loop} = 0.2 \times 2.06 \approx 0.41\ \text{V}$$

This is a simple copper-resistance estimate, and the real design must follow the cable manufacturer's data and the device's minimum supply voltage.

### Communication Parameters and Timing

#### Transmission Rates

| Mode | Baud rate | Bit time |
| --- | --- | --- |
| COM1 | 4.8 kbaud | about 208 µs |
| COM2 | 38.4 kbaud | about 26 µs |
| COM3 | 230.4 kbaud | about 4.34 µs |

Vendor material lists these three rates. For example, the three standardized baud rates are COM1 at 4.8k, COM2 at 38.4k and COM3 at 230.4k. Under V1.0, the highest rate was optional. [ifm](https://www.ifm.com/us/en/shared/technologies/io-link/technology/io-link-wiring)

#### Frame Timing

Data is sent in UART frames of 11 bits (start bit, 8 data bits, even parity bit, stop bit). A frame at COM3 therefore lasts:

$$T_{frame} = \frac{11}{230\,400\ \text{baud}} \approx 47.7\ \mu s$$

The minimum cycle time for a message exchange is approximately the sum of all frames sent by the master and the device, plus short response and idle delays:

$$T_{cycle,min} \approx N_{frames} \cdot T_{frame} + T_{delays}$$

**Example** (assumed message composition): At COM3, suppose the master and device exchange 8 frames in total (master message and device reply, including checksum and a few data bytes).

$$N_{frames} \cdot T_{frame} = 8 \times 47.7\ \mu s \approx 382\ \mu s$$

With the short delays this gives a cycle on the order of 0.4 ms, which matches the fastest cycle times advertised for COM3 devices. This is an inference from the frame math, and the real message layout (M-sequence type) depends on the device's process data and on-request data sizes [Inference].

Published ranges for cycle time are wide. One bench-test source quotes a range of 0.5 ms to 132.8 ms, depending on baud rate and payload. The device's minimum cycle time is declared in its direct parameter page, and the master never polls faster than that. [industrialmonitordirect](https://industrialmonitordirect.com/blogs/knowledgebase/bench-testing-br-x20ds4387-io-link-current-sensor-output)

### Data Categories

| Category | Direction | Timing | Examples |
| --- | --- | --- | --- |
| Process data | Cyclic, in and out | Every cycle | Measured value, switching state, setpoint, valve command |
| Value status | Cyclic | With process data | Validity of the process data |
| On-request data | Acyclic | When requested | Parameter read/write, identification, diagnostics |
| Events | Acyclic, device-initiated notification | When raised | Short circuit, wire break, maintenance request |

Process data in V1.1 can span up to 32 bytes per direction. V1.0 allowed only 2 bytes. Parameter and diagnostic data move through the ISDU channel, which segments larger blocks into the small on-request data field of each cycle.

### Specification Versions and Extensions

| Item | Status / description |
| --- | --- |
| IO-Link V1.0 | Original version. Process data up to 2 bytes |
| IO-Link V1.1 | Adds larger process data, data storage and a mandatory master support for all baud rates |
| Package 2024 (V1.1.4) | Current bundled specification set, which includes the interface and system specification, the test specification and the IODD specification |
| IO-Link Safety | Safety extension, certified by TÜV SÜD (specification V1.1.4) |
| IO-Link Wireless | Wireless extension, standardized as IEC 61139-3:2023 |

The community maintains specifications in bundled "packages". Package 2024 contains the V1.1.4 interface and system, test and IODD specifications, and it is the active package. News sources report that TÜV Süd tested and certified the IO-Link Safety specification V1.1.4. The IO-Link community also states that IO-Link Wireless was published as IEC 61139-3:2023, and that IO-Link V1.1.3 is covered by IEC 61131-9 and IO-Link Safety by IEC 61139-2. [IOL Specification Validity Periods 10.312 oct24 +2](https://io-link.com/share/Downloads/Quality/IOL_Specification_Validity_Periods_10.312_oct24.pdf)

**IO-Link Safety**: Safety data travels in the cyclic process data between an FS-Device and an FS-Master or safety controller. A safety layer on top of the standard communication detects transmission errors, so the standard master and cable act as a transport channel [design principle; verify details in the safety specification]. The achievable SIL/PL depends on the certified components.

**IO-Link Wireless**: A wireless bridge or master replaces the cable between master and device, with time-division channels to provide deterministic cycles. Product literature mentions groups of devices on parallel tracks at cycle times such as 5 ms [verify per product].

### Worked Examples

#### Example 1: Port Power Budget

**Example**: A master has 4 Class A ports and 2 Class B ports. All limits below are assumed for the example. Ports: L+ limit 0.5 A each, L+ total 2.0 A, P24 limit 3.0 A per Class B port, P24 total 4.0 A.

| Port | Class | Device | L+ current | P24 current |
| --- | --- | --- | --- | --- |
| P1 | A | Inductive sensor | 0.040 A | n/a |
| P2 | A | Photoelectric sensor | 0.080 A | n/a |
| P3 | A | Pressure sensor | 0.120 A | n/a |
| P4 | A | RFID read head | 0.250 A | n/a |
| P5 | B | Valve manifold | 0.100 A | 1.5 A |
| P6 | B | IO-Link hub | 0.150 A | 2.0 A |

```python
LIMITS = {"L_port": 0.5, "L_sum": 2.0, "P24_port": 3.0, "P24_sum": 4.0}  # assumed
ports = [
    ("P1", "A", 0.040, 0.0),
    ("P2", "A", 0.080, 0.0),
    ("P3", "A", 0.120, 0.0),
    ("P4", "A", 0.250, 0.0),
    ("P5", "B", 0.100, 1.5),
    ("P6", "B", 0.150, 2.0),
]
ok = True
for name, cls, i_l, i_p in ports:
    if i_l > LIMITS["L_port"] or i_p > LIMITS["P24_port"] or (cls == "A" and i_p > 0):
        ok = False
        print(f"{name}: limit exceeded")
l_sum = sum(p[2] for p in ports)
p_sum = sum(p[3] for p in ports)
ok = ok and l_sum <= LIMITS["L_sum"] and p_sum <= LIMITS["P24_sum"]
print(f"L+ total: {l_sum:.3f} A (limit {LIMITS['L_sum']:.1f} A)")
print(f"P24 total: {p_sum:.3f} A (limit {LIMITS['P24_sum']:.1f} A)")
print("All ports within limits" if ok else "Check failed")
```

**Output**



```
L+ total: 0.740 A (limit 2.0 A)
P24 total: 3.500 A (limit 4.0 A)
All ports within limits
```

The result shows the budget passes with margin on L+ and a tighter margin on the auxiliary supply. In a real design, the derating curve at the planned ambient temperature replaces the assumed limits.

#### Example 2: Device Replacement with Data Storage

1. A parameterized sensor on port 3 fails. The master had stored the sensor's parameters in its data storage (backup and restore mode).
2. The technician installs a replacement of the same type and VendorID/DeviceID. No engineering tool is needed.
3. The master wakes the new device, checks its identity during PreOperate, finds the matching type, and downloads the stored parameters.
4. The port enters Operate, and the process data resume with the previous configuration.

If the replacement has a different DeviceID, the validation setting decides whether the master rejects it or accepts it without restoring [vendor-specific behavior].

### Design Guidelines

- Choose the **port class** from the load: Class A for sensors and small actuators, Class B when actuators need an isolated supply.
- Keep the cable **at or below 20 m**, unshielded, and follow the manufacturer's routing and EMC guidance.
- Check **per-port and total current** against the master's derating curve at the highest expected ambient temperature.
- Provide a **separate aux supply** for Class B ports, and plan for galvanic isolation between the sensor and actuator supplies.
- Select a **validation and data storage mode** deliberately. Backup and restore speeds up device replacement but requires a matching device type.
- Import the correct **IODD** (matching vendor, device and version) before parameterizing.
- Use **SIO mode** only for standard sensors, and note that pin 2 on a Class A port is an additional channel, not a communication line.
- Behavior near limits (timing, current, startup retries) varies by master and device. Verify against datasheets.

**Conclusion**

IO-Link architecture is built around a clear division of roles: a gateway-like master that owns the ports and connects upward, point-to-point devices that carry their identity and parameters with them, and two port classes that define wiring and power. The three transmission rates, cyclic process data and acyclic parameter access give a deterministic yet configurable link that coexists with plain 24 V I/O. Choosing the right port class, respecting the cable and power limits, and using validation with data storage are the main design decisions at the architectural level.

**Related Topics**

- IO-Link communication protocol: M-sequences, frame structure and ISDU transport
- IO-Link master startup, wake-up and device identification
- IODD structure, device profiles and engineering tools
- IO-Link data storage, validation and device replacement
- IO-Link hubs and SIO mode integration
- IO-Link Safety architecture and safety master integration
- IO-Link Wireless architecture and tracks
- Integration of IO-Link masters with PROFINET, EtherNet/IP and EtherCAT