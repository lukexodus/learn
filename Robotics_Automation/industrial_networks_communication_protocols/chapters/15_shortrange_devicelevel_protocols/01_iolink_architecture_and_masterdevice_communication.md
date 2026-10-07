## IO-Link Architecture and Master-Device Communication


### Scope and Definitions

**IO-Link** is a standardized point-to-point serial communication interface between an **IO-Link master** and a single sensor or actuator (an **IO-Link device**). It is standardized as **SDCI (Single-drop Digital Communication Interface for small sensors and actuators)** in IEC 61131-9 and specified by the IO-Link Community in the *IO-Link Interface and System Specification* (V1.1.3 is widely deployed; later revisions may exist [Unverified]). It is not a fieldbus. Each port is an independent link. The master aggregates ports and bridges them to a fieldbus or industrial Ethernet network, which acts as the upstream network toward the controller.

IO-Link carries three kinds of data over one 3-wire connection:

- **Process Data (PD)**: cyclic, time-deterministic values such as measurements or actuator commands.
- **On-request Data (OD)**: acyclic data such as parameters, identification, and diagnostics.
- **Events**: device- or master-generated notifications such as warnings and faults.

**Key Points**

- IO-Link uses a UART frame (8 data bits, even parity, 1 stop bit) on the C/Q line at one of three fixed baud rates: 4.8, 38.4, or 230.4 kbaud.
- Communication is strictly **master-initiated**. The master sends a message and the device answers within a defined response delay. This exchange is called an **M-sequence**.
- A cycle carries up to 32 bytes of PD in each direction, plus a small OD field. Parameters (ISDU) and events are tunneled through the OD field, so large acyclic transfers take many cycles.
- A device without IO-Link communication runs in **SIO mode** (standard I/O), where C/Q is a plain switching signal. The master enters IO-Link mode with a **wake-up pulse**.
- Devices are described by an **IODD** (IO Device Description) XML file, which tools and PLC engineering software use to present parameters and interpret PD.
- **Data Storage** in the master lets a replaced device be reparameterized automatically.
- IO-Link has no authentication or encryption. Security relies on physical access control and on securing the master's Ethernet side.
- Timing limits, retry behavior, and feature support vary by product. Verify against the master and device datasheets and the IODD.

### System Architecture

#### Components

| Component | Description |
| --- | --- |
| IO-Link device | Sensor, actuator, valve terminal, I/O hub, RFID reader, or display. Implements the device stack and exposes PD, parameters, and events. |
| IO-Link master | Provides multiple ports (commonly 4 or 8, but not fixed by the specification). Implements one master stack instance per port and a gateway to the upstream network. |
| Cable | Standard unshielded 3- to 5-wire cable, up to 20 m, point-to-point. |
| IODD | XML device description with identity, parameter definitions, PD structure, texts, and menus. Published per Vendor ID and Device ID. |
| Engineering tool | PLC engineering software or a vendor tool that imports IODDs, configures ports, and reads or writes parameters. |
| Upstream network | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, or similar, with PD mapped to the controller's process image and ISDU access exposed through acyclic services or an API. |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>IO-Link System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="410" fill="#ffffff" />
<text x="20" y="24" font-size="14" font-weight="bold" fill="#111111">IO-Link System Architecture (svg_diagram)</text>
<rect x="20" y="40" width="240" height="64" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="34" y="62" font-weight="bold" fill="#111111">PLC / Controller</text>
<text x="34" y="82" fill="#111111">Process image, acyclic services</text>
<rect x="500" y="40" width="240" height="64" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="514" y="62" font-weight="bold" fill="#111111">Engineering tool</text>
<text x="514" y="82" fill="#111111">IODD import, parameter UI</text>
<line x1="140" y1="104" x2="140" y2="150" stroke="#111111" stroke-width="2" />
<text x="150" y="132" fill="#111111">Fieldbus or industrial Ethernet</text>
<line x1="620" y1="104" x2="620" y2="150" stroke="#111111" stroke-dasharray="6,4" />
<text x="610" y="132" text-anchor="end" fill="#111111">Ethernet, web or API</text>
<rect x="20" y="150" width="720" height="110" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="34" y="172" font-weight="bold" fill="#111111">IO-Link Master (independent ports)</text>
<rect x="60" y="190" width="140" height="52" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="130" y="210" text-anchor="middle" font-weight="bold" fill="#111111">Port 1</text>
<text x="130" y="228" text-anchor="middle" fill="#111111">Class A, IO-Link</text>
<rect x="240" y="190" width="140" height="52" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="310" y="210" text-anchor="middle" font-weight="bold" fill="#111111">Port 2</text>
<text x="310" y="228" text-anchor="middle" fill="#111111">Class B, IO-Link</text>
<rect x="420" y="190" width="140" height="52" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="490" y="210" text-anchor="middle" font-weight="bold" fill="#111111">Port 3</text>
<text x="490" y="228" text-anchor="middle" fill="#111111">Class A, IO-Link</text>
<rect x="600" y="190" width="140" height="52" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="670" y="210" text-anchor="middle" font-weight="bold" fill="#111111">Port 4</text>
<text x="670" y="228" text-anchor="middle" fill="#111111">Class A, SIO (DI)</text>
<line x1="130" y1="242" x2="130" y2="300" stroke="#111111" stroke-width="2" />
<line x1="310" y1="242" x2="310" y2="300" stroke="#111111" stroke-width="2" />
<line x1="490" y1="242" x2="490" y2="300" stroke="#111111" stroke-width="2" />
<line x1="670" y1="242" x2="670" y2="300" stroke="#111111" stroke-width="2" />
<rect x="55" y="300" width="150" height="64" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="130" y="326" text-anchor="middle" font-weight="bold" fill="#111111">Smart sensor</text>
<text x="130" y="346" text-anchor="middle" fill="#111111">PD in, parameters</text>
<rect x="235" y="300" width="150" height="64" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="310" y="326" text-anchor="middle" font-weight="bold" fill="#111111">Valve terminal</text>
<text x="310" y="346" text-anchor="middle" fill="#111111">aux power P24/N24</text>
<rect x="415" y="300" width="150" height="64" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="490" y="326" text-anchor="middle" font-weight="bold" fill="#111111">IO-Link hub</text>
<text x="490" y="346" text-anchor="middle" fill="#111111">digital I/O channels</text>
<rect x="595" y="300" width="150" height="64" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="670" y="326" text-anchor="middle" font-weight="bold" fill="#111111">Standard sensor</text>
<text x="670" y="346" text-anchor="middle" fill="#111111">switching only (SIO)</text>
<text x="20" y="392" fill="#111111">Each port is a separate point-to-point link, cable up to 20 m, 3 to 5 wires (L+, L-, C/Q, optional I/Q or aux power).</text>
</svg>

#### Topology Rules

- One device per port. There is no daisy chain or multidrop. Fan-out uses **IO-Link hubs** (a device that exposes several conventional I/O channels as PD) or additional master ports.
- Ports are independent. A fault, cable break, or device swap on one port does not disturb the others, and each port can run at its own baud rate and cycle time.
- Masters can be standalone modules (IP65/IP67 field masters or IP20 cabinet modules), PLC I/O cards, or software stacks in gateways.
- A master supports all three baud rates. A device supports exactly one.
- Backward compatibility: V1.1 masters generally accept V1.0 and V1.1 devices, while a V1.1 device may require a V1.1 master. Confirm in the device documentation.

### Protocol Stack

The specification decomposes both master and device into the following entities. Names follow the specification's terminology.

| Layer or entity | Role |
| --- | --- |
| Physical layer (PL) | Line driver and receiver on C/Q, wake-up detection, baud rate selection, UART framing |
| Data link layer (DL) | Message Handler (M-sequence construction and checksum), Process Data Handler, ISDU Handler, Command Handler, Event Handler, DL-mode Handler (state control) |
| Application layer (AL) | Services such as AL_Read, AL_Write, AL_GetInput, AL_SetOutput, AL_Control, AL_Event |
| System Management (SM) | Port configuration on the master, device identity checks, startup sequence, device state machine |
| Master applications | Configuration Manager (CM), Data Storage (DS), On-request Data Exchange (ODE), Diagnosis Unit (DU), Process Data Exchange (PDE) |
| Device application | Parameter Manager, Data Storage, Event Dispatcher, and the technology-specific application (measurement or actuation) |

### Physical Layer

#### Connector and Wiring

The common connector is M12 A-coded (M8 is also used on compact devices). Wire colors follow the standard sensor color code.

| Pin | Signal | Function | Typical color |
| --- | --- | --- | --- |
| 1 | L+ | Nominal 24 V DC supply (typically 18 to 30 V at the device) | Brown |
| 2 | I/Q | Class A: additional digital input or output, or unused. Class B: P24, auxiliary supply for actuators | White |
| 3 | L- | 0 V supply | Blue |
| 4 | C/Q | IO-Link data (COM mode) or switching signal (SIO mode) | Black |
| 5 | N24 | Class B only: auxiliary 0 V, otherwise not connected | Grey |

**Port classes**

- **Class A**: three mandatory wires plus optional use of pin 2. A single supply feeds both the device electronics and its load. The master provides at least 200 mA per port on L+ (per specification; check the master's port rating).
- **Class B**: adds galvanically separated auxiliary power on pins 2 and 5 so actuator loads (valves, drives) can be switched off independently of the device's logic supply.

**Cabling limits**: length up to 20 m, unshielded, with limits on total cable capacitance and loop resistance (per specification, on the order of a few nF and a few ohms). Exceeding them degrades the signal at COM3 first.

#### Signaling

- C/Q uses 24 V-level push-pull signaling with defined thresholds. The master transmitter and device transmitter never drive at the same time.
- **SIO mode**: after power-up the device behaves as a conventional switching sensor or actuator on C/Q, so an IO-Link device can be connected to a plain digital input.
- **COM mode**: after a successful wake-up, C/Q carries UART traffic.
- **Wake-up (WURQ)**: the master applies a current pulse of specified amplitude and duration on C/Q. The device detects it, leaves SIO mode, and prepares to communicate. The master then scans baud rates, trying COM3 first, then COM2, then COM1.

#### Transmission Rates

| Mode | Baud rate | Bit time $T_{bit}$ |
| --- | --- | --- |
| COM1 | 4.8 kbaud | 208.33 µs |
| COM2 | 38.4 kbaud | 26.04 µs |
| COM3 | 230.4 kbaud | 4.34 µs |

Each byte is one UART frame of 11 bits: start bit, 8 data bits, even parity bit, stop bit.

$$T_{byte} = 11 \cdot T_{bit} = \frac{11}{f_{baud}}$$

At COM3, $T_{byte} \approx 47.7\ \mu s$.

### Data Link Layer: M-sequences

#### Message Structure

One M-sequence is a master message followed by a device message.

```text
Master message:  | MC | CKT | [PD out ...] | [OD ...] |
Device message:  | [OD ...] | [PD in ...] | CKS |

MC   = M-sequence Control        (1 byte)
CKT  = Checksum / M-sequence Type (1 byte)
CKS  = Checksum / Status          (1 byte)
PD   = process data (0 to 32 bytes per direction)
OD   = on-request data: master OD is present on writes, device OD on reads
```

**MC byte (master to device)**

| Bit | Field | Meaning |
| --- | --- | --- |
| 7 | R/W | 1 = read, 0 = write |
| 6 to 5 | Communication channel | 0 = Process, 1 = Page, 2 = Diagnosis, 3 = ISDU |
| 4 to 0 | Address | Offset within the channel. On the ISDU channel it carries the flow-control value. |

**CKT byte (master to device)**

| Bit | Field | Meaning |
| --- | --- | --- |
| 7 to 6 | M-sequence type | 0 = TYPE_0, 1 = TYPE_1, 2 = TYPE_2 |
| 5 to 0 | Checksum | 6-bit checksum over the master message |

**CKS byte (device to master)**

| Bit | Field | Meaning |
| --- | --- | --- |
| 7 | Event flag | 1 = the device has pending events |
| 6 | PD status | 1 = device process data invalid |
| 5 to 0 | Checksum | 6-bit checksum over the device message |

**Checksum.** The 6-bit checksum is derived by XORing all message bytes (with the checksum field zeroed, starting from a fixed seed value; 0x52 is commonly documented [Unverified]) and folding the resulting byte into 6 bits with a defined parity-and-pair compression. The exact seed and bit mapping are in the specification's annex and are not reproduced here. Real stacks and protocol analyzers implement it. A checksum mismatch causes the receiver to discard the message, and the master retries (typically up to two retries before declaring communication lost, per the specification's MaxRetry).

#### Communication Channels

| Channel | Code | Purpose | Address field meaning |
| --- | --- | --- | --- |
| Process | 0 | Cyclic process data | Not used for data addressing |
| Page | 1 | Direct Parameter Page (DPP) access | Parameter address 0 to 31 |
| Diagnosis | 2 | Event memory access | Event memory offset |
| ISDU | 3 | Indexed Service Data Unit tunnel | Flow control (FlowCTRL) value |

#### M-sequence Types

| Type | Content | Used in |
| --- | --- | --- |
| TYPE_0 | No PD, one OD byte per cycle | STARTUP, and OPERATE for devices without PD |
| TYPE_1_x | No PD, larger OD field (several bytes) | PREOPERATE, to speed up parameterization |
| TYPE_2_x | PD plus OD field | OPERATE. Fixed PD/OD combinations exist, and TYPE_2_V supports variable PD length with OD of a few bytes. |

The exact OD length per cycle and the mapping of type codes are announced in the device's **M-sequence Capability** parameter and documented in the device datasheet. In OPERATE, the master mixes cycles that move only PD with cycles that also carry OD for Page, Diagnosis, or ISDU access.

#### Cycle Timing

The M-sequence duration is the sum of the master message, the device response delay, and the device message.

$$T_{Mseq} \approx T_{bit}\cdot\left(11\,(n_m + n_d) + t_A + t_1 (n_m-1) + t_2 (n_d-1)\right)$$

where $n_m$ and $n_d$ are the byte counts of master and device messages, $t_A$ is the device response delay (1 to 10 bit times), $t_1$ is the master inter-byte delay (at most 1 bit time), and $t_2$ is the device inter-byte delay (at most 3 bit times). This is a simplified budget derived from those limits. It ignores the master's idle time between cycles and internal processing.

The **Master Cycle Time** written to the device must be at least the device's **MinCycleTime** and at least the M-sequence duration. Cycle times are encoded in one byte:

| Time base (bits 7 to 6) | Formula (multiplier $m$ = bits 5 to 0) | Range |
| --- | --- | --- |
| 00 | $m \times 0.1$ ms | 0 to 6.3 ms (the smallest permitted cycle time is 0.4 ms) |
| 01 | $6.4 + m \times 0.4$ ms | 6.4 to 31.6 ms |
| 10 | $32 + m \times 1.6$ ms | 32.0 to 132.8 ms |
| 11 | Reserved | n/a |

**Budget examples**

| Case | Bytes (master, device) | Bits | Budget |
| --- | --- | --- | --- |
| COM3, PD 2 bytes in and out, 1 OD byte read | 4, 4 | 88 | 0.39 to 0.48 ms |
| COM2, PD 4 bytes in, none out, 1 OD byte read | 2, 6 | 88 | 2.32 to 2.97 ms |
| COM1, TYPE_0 read | 2, 2 | 44 | 9.38 to 12.08 ms |
| COM3, PD 32 bytes in and out, 1 OD byte read | 34, 34 | 748 | 3.25 to 3.86 ms |

### Startup and State Machines

#### Port Modes (Master Side)

| Port mode | Behavior |
| --- | --- |
| DEACTIVATED | Port off, C/Q not driven |
| DI_CQ | C/Q read as a digital input (SIO input) |
| DO_CQ | C/Q driven as a digital output (SIO output) |
| IOL_MANUAL | IO-Link communication is started on demand by the master application |
| IOL_AUTOSTART | The master starts IO-Link communication automatically |

The master exposes port status values such as NO_DEVICE, DEACTIVATED, PORT_DIAG, PREOPERATE, OPERATE, DI_CQ, and DO_CQ to the upstream network.

```mermaid
flowchart TD
    A["Port configured"] --> B{"PortMode"}
    B -->|"DEACTIVATED"| C["Port off"]
    B -->|"DI_CQ"| D["C/Q read as digital input"]
    B -->|"DO_CQ"| E["C/Q driven as digital output"]
    B -->|"IOL_MANUAL or IOL_AUTOSTART"| F["Wake-up and baud rate scan"]
    F --> G["STARTUP: read Direct Parameter Page 1"]
    G --> H{"Identity check against configuration"}
    H -->|"pass"| I["PREOPERATE: ISDU, Data Storage, events"]
    H -->|"fail"| J["Port diagnostic, no cyclic exchange"]
    I --> K["OPERATE: cyclic process data"]
    K -->|"communication lost, retries exhausted"| F
    J -->|"device replaced or configuration changed"| F
```

#### Startup Sequence

```mermaid
sequenceDiagram
    participant M as IO-Link Master
    participant D as IO-Link Device
    Note over M,D: Device in SIO mode
    M->>D: Wake-up current pulse on C/Q
    M->>D: Try COM3, then COM2, then COM1
    D-->>M: Reply at supported baud rate
    Note over M,D: STARTUP
    M->>D: Read Direct Parameter Page 1
    D-->>M: MinCycleTime, M-sequence Capability, RevisionID, PD lengths, VendorID, DeviceID
    M->>M: Compare identity with port configuration
    M->>D: Write Master Cycle Time
    M->>D: Master Command DevicePreoperate
    Note over M,D: PREOPERATE
    M->>D: ISDU access, Data Storage, event handling
    M->>D: Master Command DeviceOperate
    Note over M,D: OPERATE
    loop every cycle time
        M->>D: MC, CKT, PD out
        D-->>M: PD in, CKS
    end
```

#### Direct Parameter Page 1

Page 1 is a fixed 16-byte structure read in STARTUP. It is also accessible through the Page channel and ISDU index 0x0000.

| Address | Parameter | Content |
| --- | --- | --- |
| 0x00 | Master Command | Master writes commands here (state transitions, fallback) |
| 0x01 | Master Cycle Time | Cycle time the master will use (encoded as above) |
| 0x02 | MinCycleTime | Shortest cycle time the device supports |
| 0x03 | M-sequence Capability | Bit 0: ISDU supported. Bits 3 to 1: PREOPERATE M-sequence code. Bits 5 to 4: OPERATE M-sequence code. |
| 0x04 | RevisionID | 0x10 = V1.0, 0x11 = V1.1 |
| 0x05 | ProcessDataIn | Input PD length, in bits or bytes, plus an SIO capability bit |
| 0x06 | ProcessDataOut | Output PD length, same encoding |
| 0x07 to 0x08 | VendorID | 16-bit ID assigned by the IO-Link Community |
| 0x09 to 0x0B | DeviceID | 24-bit ID assigned by the vendor |
| 0x0C to 0x0D | FunctionID | Reserved for profiles |
| 0x0E | Reserved | n/a |
| 0x0F | System Command | Reserved for system use on the page |

Page 2 (addresses 0x10 to 0x1F) is vendor-specific.

**Master commands** (written to address 0x00). The numeric values below are recalled from V1.1.x and should be confirmed against the specification revision in use [Unverified].

| Command | Value | Effect |
| --- | --- | --- |
| Fallback | 0x5A | Device leaves IO-Link mode and returns to SIO |
| MasterIdent | 0x95 | Master identification during startup |
| DeviceIdent | 0x96 | Device identification step |
| DeviceStartup | 0x97 | Enter STARTUP |
| ProcessDataOutputOperate | 0x98 | Output PD are valid |
| DeviceOperate | 0x99 | Enter OPERATE |
| DevicePreoperate | 0x9A | Enter PREOPERATE |

#### Identity Validation

The master compares the device's VendorID and DeviceID (and optionally serial number) with its port configuration. Typical validation options are: no check, type compatible V1.0, type compatible V1.1, type compatible V1.1 with backup and restore, and type compatible V1.1 with restore. On a mismatch the master raises a port event and does not enter OPERATE.

### Process Data

- Up to 32 bytes per direction. Lengths are announced in ProcessDataIn and ProcessDataOut.
- Data types are transmitted **big-endian**. IODD bit offsets within a PD record are counted from the least significant bit of the record.
- The **PD status bit** in the CKS byte marks device input data as invalid. The master forwards this to the upstream network as a port qualifier.
- Output PD are marked valid by the master through the ProcessDataOutputOperate command. Until then, actuators should hold a safe state.
- The master maps each port's PD into the controller's process image. Some masters add a **port qualifier** (device connected, PD valid) alongside the PD.

**Example: decoding a fictional 16-bit input PD**

| Bits | Field |
| --- | --- |
| 15 to 2 | Distance, unsigned, 0.1 mm per LSB |
| 1 | Switching output 2 |
| 0 | Switching output 1 |

Wire bytes `0F A3` give the value $0x0FA3 = 4003$. The distance field is $4003 \gg 2 = 1000$, so 100.0 mm, and the low two bits are `11`, so both outputs are on.

### On-request Data: Direct Parameters, ISDU, and Events

#### ISDU (Indexed Service Data Unit)

ISDU is a request/response protocol tunneled through the OD field on the ISDU channel. The application addresses parameters by **Index** (and optionally **Subindex**).

**Standard index map (selection)**

| Index | Name | Notes |
| --- | --- | --- |
| 0x0000 | Direct Parameter Page 1 | 16 bytes, see above |
| 0x0001 | Direct Parameter Page 2 | Vendor-specific |
| 0x0002 | System Command | 0x80 device reset, 0x81 application reset, 0x82 restore factory settings, 0x83 back-to-box |
| 0x0003 | Data Storage Index | Data Storage control and status |
| 0x000C | Device Access Locks | Locks for parameterization, Data Storage, local user interface |
| 0x0010 | Vendor Name | String |
| 0x0011 | Vendor Text | String |
| 0x0012 | Product Name | String |
| 0x0013 | Product ID | String |
| 0x0014 | Product Text | String |
| 0x0015 | Serial Number | String |
| 0x0016 | Hardware Revision | String |
| 0x0017 | Firmware Revision | String |
| 0x0018 | Application Specific Tag | User-writable string (typically 32 bytes) |
| 0x0019 | Function Tag | V1.1 |
| 0x001A | Location Tag | V1.1 |
| 0x0020 | Error Count | Counter |
| 0x0024 | Device Status | 0 OK, 1 maintenance required, 2 out of specification, 3 functional check, 4 failure |
| 0x0025 | Detailed Device Status | List of active events |
| 0x0028 | Process Data Input | Read-back of current PD input |
| 0x0029 | Process Data Output | Read-back of current PD output |
| 0x0040 and above | Profile and vendor-specific | Defined by profiles and the IODD |

**ISDU frame structure**

```text
| I-Service (4 bits) | Length (4 bits) | [Extended length] | Index (1 or 2 bytes) | [Subindex] | [Data ...] | CHKPDU |
```

- Length nibble: total ISDU length in bytes when 2 to 15. The value 1 signals that an extended-length byte follows.
- CHKPDU: 8-bit XOR over all ISDU bytes, so the XOR of the complete PDU is zero.
- I-Service codes (V1.1; verify against the specification [Unverified]): write request with 8-bit index = 0x1, with 8-bit index and subindex = 0x2, with 16-bit index and subindex = 0x3, write response negative = 0x4, write response positive = 0x5, read request with 8-bit index = 0x9, 0xA, 0xB for the other index forms, read response negative = 0xC, read response positive = 0xD.

**ISDU transport.** ISDU bytes travel one OD field at a time. The **FlowCTRL** value in the MC address field sequences the segments: START (0x10) begins a transfer, COUNT (0x00 to 0x0F, wrapping) numbers subsequent segments, IDLE_1 (0x11) and IDLE_2 (0x12) signal no active transfer, and ABORT (0x1F) cancels. The master writes the request segments, then polls with reads until the device returns the response.

$$T_{ISDU} \approx \left(\left\lceil \frac{L_{req}}{n_{OD}} \right\rceil + \left\lceil \frac{L_{rsp}}{n_{OD}} \right\rceil + N_{wait}\right)\cdot T_{cycle} + t_{device}$$

where $L_{req}$ and $L_{rsp}$ are ISDU lengths in bytes, $n_{OD}$ is the OD bytes per cycle, $N_{wait}$ is the number of polling cycles while the device prepares its answer, and $t_{device}$ is the device's internal processing time. With 1 OD byte per cycle and a 2.6 ms cycle time, a 14-byte exchange takes on the order of 36 ms plus device processing [Inference: simplified estimate].

```mermaid
sequenceDiagram
    participant AL as Master Application
    participant M as Master Data Link
    participant D as Device
    AL->>M: Read Index 0x0010
    M->>D: ISDU channel write, FlowCTRL START, request bytes
    Note over M,D: Request segmented over one or more cycles
    M->>D: ISDU channel read, FlowCTRL START
    D-->>M: Busy indication while preparing response
    D-->>M: Response segments with counting FlowCTRL
    M-->>AL: Positive read response with data
```

**ISDU error codes (selection, verify against the specification [Unverified])**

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

#### Events

1. The device sets the **event flag** in the CKS byte.
2. The master reads the **event memory** on the Diagnosis channel: address 0 holds the StatusCode, followed by up to six event entries, each an EventQualifier byte plus a 2-byte EventCode.
3. The master acknowledges by writing to the StatusCode address, which clears the device's event memory.
4. The master forwards the events to the upstream network as diagnostics.

**EventQualifier fields:** MODE (single shot, event disappears, event appears), TYPE (notification, warning, error), SOURCE (device or master), and INSTANCE (originating instance, such as the application).

**Example event codes (verify against the specification [Unverified])**

| Code | Meaning |
| --- | --- |
| 0x1000 | General malfunction |
| 0x4210 | Device temperature over-run |
| 0x5000 | Device hardware fault |
| 0x6320 | Parameter error |
| 0x7710 | Short circuit |
| 0x8C10 | Simulation active |
| 0x8C20 | Process variable range over-run |

### Parameterization and Data Storage

#### Data Storage

**Data Storage (DS)** keeps a copy of the device's parameter set in the master so a replacement device can be restored without an engineering tool.

- **Upload**: after a parameter change, the device signals a Data Storage upload request event. The master reads the parameter set and stores it with a checksum.
- **Download**: when a device with a different or empty parameter set is connected, the master writes the stored set to it before entering OPERATE.
- The parameter set is limited to a maximum size defined in the specification (2048 bytes in V1.1). Devices exclude runtime or diagnostic values from the DS set.
- Validation level and DS behavior are configured per port (see identity validation above).

#### Device Access Locks

Locks at index 0x000C can disable parameterization, Data Storage, local parameterization, and local user interface access. They protect against accidental change but are not authentication.

#### IODD

The **IODD** is an XML file that contains:

- Device identity (VendorID, DeviceID, names, images)
- Parameter definitions (index, subindex, data type, range, access rights, defaults)
- Process data structure (record items, bit offsets, data types, scaling, units)
- Menus and multi-language texts for the UI
- Communication profile (supported baud rate, M-sequence capability, minimum cycle time)

IODDs are typically retrieved from the manufacturer or the community's IODD Finder. A PLC tool or master web interface uses the IODD to generate the parameter dialog and PD tags. Since PD layout lives only in the IODD, importing the wrong version leads to misinterpreted PD.

#### Profiles

Common profiles standardize behavior across vendors: the Common Profile (identification), the Smart Sensor Profile (standardized measurement PD and teach functions), the Firmware Update Profile, and the Blob Transfer Profile for larger data transfers. Support is announced in the IODD and the Profile Characteristic index (0x000D).

### Integration with Upstream Networks

- **Cyclic PD**: the master copies each port's PD into the fieldbus process image. Port assignment, PD length, and byte order (IO-Link is big-endian) must match the PLC's data types. Some fieldbus profiles require byte swapping.
- **Acyclic ISDU**: exposed through fieldbus record data services (for example, function blocks provided by PLC vendors) or through the master's own API. Vendor-specific.
- **Master configuration**: port modes, validation, and cycle times are set through the fieldbus configuration (GSD or similar), the master's web interface, or a vendor tool.
- **Higher-level interfaces**: the IO-Link Community and the OPC Foundation have defined vendor-neutral master interfaces (a JSON-based interface and an OPC UA companion specification). Exact scope and version support vary by master [Unverified].

**Comparison with alternatives**

| Attribute | Analog 4-20 mA | Binary PNP/NPN | AS-Interface | IO-Link |
| --- | --- | --- | --- | --- |
| Topology | Point-to-point | Point-to-point | Two-wire bus | Point-to-point via master ports |
| Data | One analog value | One bit | Few bits | Up to 32 bytes PD plus parameters |
| Parameterization | Manual | Manual | Limited | Remote via ISDU, with Data Storage |
| Diagnostics | Wire break only | None | Basic | Events, device status, identity |

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Port stays in NO_DEVICE | Wiring error (pin 4 not connected), wrong port mode (DI_CQ), supply below range | Check pin assignment and supply, set port to IOL_AUTOSTART |
| Device connects but drops out at COM3 | Cable too long or high capacitance, EMC noise on unshielded cable | Shorten cable, use a compliant cable, or reduce EMC coupling |
| Port in PORT_DIAG, incorrect device | VendorID or DeviceID differs from configuration | Match the port configuration to the installed device or change validation level |
| PD values scaled or shifted wrong | Wrong IODD version, byte order or bit offset mismatch | Reimport the IODD, check PLC data type and endianness |
| PD invalid flag set | Device reports invalid measurement (out of range, warm-up) | Read Device Status (0x0024) and events |
| ISDU access times out | Device busy, request exceeds device buffer, Data Storage upload in progress | Retry, reduce parameter size, wait for storage to complete |
| Replaced device runs old parameters | Data Storage disabled or set to a validation level without restore | Enable backup and restore on the port |
| Actuator does not switch on Class B port | Auxiliary supply (P24/N24) missing or shorted | Check pins 2 and 5, and the master's auxiliary supply |
| Repeated short-circuit events | Overloaded C/Q or L+ output, cabling fault | Check cable, reduce load, verify port current limit |

Useful tools include the master's web diagnostics (port status, event log), engineering software with IODD import, an IO-Link USB master for bench work, and an oscilloscope on C/Q for signal integrity checks.

### Security and Extensions

**Security.** IO-Link itself has no authentication, integrity protection beyond checksums, or encryption, so a device or master with physical access can be read or reconfigured. Practical controls: physical access control to devices and cabling, Device Access Locks, restricting master web and API access through network segmentation, and disabling unused management interfaces on the master. Behavior varies by product.

**Extensions**

- **IO-Link Safety**: a safety communication layer running over the standard IO-Link link on a black-channel principle, using safety PDU content with CRC and counters, targeting safety devices with an FS-Master and FS-Device. The integrity claims depend on certification of the specific master and device.
- **IO-Link Wireless**: a 2.4 GHz wireless variant of the master-device link with short cycle times, intended for moving or hard-to-cable devices. Capacity and latency figures are product-specific [Unverified].

### Worked Example

**Scenario.** A smart distance sensor with a 16-bit input PD and a switching-point parameter is connected to a Class A port of an 8-port master. The goal is to identify the device, label it, and interpret its PD.

**Step 1: Port configuration.** Set the port to IOL_AUTOSTART. Set validation to type compatible V1.1 with backup and restore. Import the device's IODD.

**Step 2: Startup.** The master sends the wake-up pulse and scans COM3, then COM2, then COM1. Assume the device answers at COM2. The master reads Direct Parameter Page 1: MinCycleTime, M-sequence Capability, RevisionID = 0x11, PD lengths, VendorID, DeviceID. It writes Master Cycle Time, for example 2.5 ms (byte `0x19`), sends DevicePreoperate, performs Data Storage handling, then sends DeviceOperate.

**Step 3: ISDU access.** The controller reads the vendor name (index 0x0010) and writes an application tag (index 0x0018). The helper code below builds and parses these frames and encodes cycle times.

```python
import math
from functools import reduce
from operator import xor

T_BIT_US = {"COM1": 1e6 / 4800, "COM2": 1e6 / 38400, "COM3": 1e6 / 230400}


def decode_cycle_time_us(byte: int) -> int:
    base, mult = byte >> 6, byte & 0x3F
    if base == 0:
        return 100 * mult
    if base == 1:
        return 6400 + 400 * mult
    if base == 2:
        return 32000 + 1600 * mult
    raise ValueError("reserved time base")


def encode_cycle_time_us(us: int) -> int:
    # Rounds up to the next representable cycle time.
    # Note: the specification forbids values below 0.4 ms (400 us).
    if us <= 6300:
        return (0 << 6) | -(-us // 100)
    if us <= 31600:
        return (1 << 6) | max(0, -(-(us - 6400) // 400))
    if us <= 132800:
        return (2 << 6) | -(-(us - 32000) // 1600)
    raise ValueError("cycle time out of range")


def mseq_budget_us(com, pd_out, pd_in, od_bytes, write_od=False):
    # Simplified budget from the specification's timing limits
    # (t_A 1..10 bit times, t_1 <= 1, t_2 <= 3). Ignores master idle time.
    m = 2 + pd_out + (od_bytes if write_od else 0)   # MC, CKT, PD out, OD (write)
    d = 1 + pd_in + (0 if write_od else od_bytes)    # CKS, PD in, OD (read)
    bits = 11 * (m + d)
    tb = T_BIT_US[com]
    lo = (bits + 1) * tb
    hi = (bits + 10 + (m - 1) * 1 + (d - 1) * 3) * tb
    return bits, lo, hi


def isdu_request(index, sub=None, data=None) -> bytes:
    write = data is not None
    data = data or b""
    if index <= 0xFF and sub is None:
        kind, idx = 0, bytes([index])
    elif index <= 0xFF:
        kind, idx = 1, bytes([index, sub])
    else:
        kind, idx = 2, index.to_bytes(2, "big") + bytes([sub or 0])
    service = (0x1 if write else 0x9) + kind        # verify codes against the spec
    body = idx + data
    total = 1 + len(body) + 1                       # I-Service/Length byte + body + CHKPDU
    if total <= 15:
        head = bytes([(service \<\< 4) | total])
    else:
        head = bytes([(service << 4) | 0x1, total + 1])   # extended length form
    pdu = head + body
    return pdu + bytes([reduce(xor, pdu, 0)])


def isdu_parse_response(pdu: bytes):
    if reduce(xor, pdu, 0) != 0:
        raise ValueError("CHKPDU mismatch")
    service, length = pdu[0] \>\> 4, pdu[0] & 0x0F
    off = 2 if length == 1 else 1
    body = pdu[off:-1]
    if service == 0xD:
        return "read_ok", body
    if service == 0xC:
        return "read_error", body    # ErrorCode, AdditionalCode
    if service == 0x5:
        return "write_ok", b""
    if service == 0x4:
        return "write_error", body
    raise ValueError(f"unexpected I-Service {service:#x}")


# --- Demonstration ---
print(hex(encode_cycle_time_us(2500)), decode_cycle_time_us(0x19))
print(hex(encode_cycle_time_us(10000)), hex(encode_cycle_time_us(50000)))
print(isdu_request(0x0010).hex(" "))
print(isdu_request(0x0018, data=b"PUMP-07").hex(" "))
kind, data = isdu_parse_response(bytes.fromhex("db 45 78 61 6d 70 6c 65 43 6f bf"))
print(kind, data.decode("ascii"))
for label, args in [("COM3 PD 2/2 B", ("COM3", 2, 2, 1)),
                    ("COM2 PD 4/0 B", ("COM2", 0, 4, 1)),
                    ("COM1 TYPE_0", ("COM1", 0, 0, 1)),
                    ("COM3 PD 32/32 B", ("COM3", 32, 32, 1))]:
    bits, lo, hi = mseq_budget_us(*args)
    print(f"{label}: {bits} bits, {lo/1000:.2f}-{hi/1000:.2f} ms")
```

**Output** (illustrative)

```text
0x19 2500
0x49 0x8c
93 10 83
1a 18 50 55 4d 50 2d 30 37 30
read_ok ExampleCo
COM3 PD 2/2 B: 88 bits, 0.39-0.48 ms
COM2 PD 4/0 B: 88 bits, 2.32-2.97 ms
COM1 TYPE_0: 44 bits, 9.38-12.08 ms
COM3 PD 32/32 B: 748 bits, 3.25-3.86 ms
```

**Step 4: Cyclic operation.** In OPERATE the controller reads the 2-byte PD each cycle, decodes distance and switching bits as shown in the Process Data section, and checks the port qualifier and PD-valid flag. If the sensor is later replaced by a compatible unit, the master downloads the stored parameter set before resuming cyclic exchange, provided backup and restore is enabled and the device is unlocked for Data Storage.

**Conclusion**

IO-Link turns the last meter of an automation network into a digital, parameterizable, diagnosable link while keeping the familiar 3-wire cabling of switching sensors. Its architecture is strictly master-driven: a wake-up pulse and baud rate scan bring the device into communication, Direct Parameter Page 1 establishes identity and timing, and then cyclic M-sequences move process data while parameters (ISDU) and events share the small on-request field. Cycle time is therefore a budget shared between PD volume, baud rate, and acyclic traffic. Good designs pick a baud rate and cycle time that fit the PD size, keep cables within limits, rely on IODDs and Data Storage for engineering and replacement, and protect the master's network side, since the link itself offers no authentication. Timing details, feature support, and numeric codes vary by specification revision and product, so validate against the datasheets and the specification version in use.

**Related Topics**

- IO-Link Safety: safety communication layer, FS-Master and FS-Device
- IO-Link Wireless: architecture, tracks, and coexistence
- IODD structure, IODD Finder, and device integration in PLC engineering tools
- IO-Link master integration with PROFINET, EtherNet/IP, EtherCAT, and Modbus TCP
- IO-Link JSON and OPC UA master interfaces
- Smart Sensor Profile, Firmware Update Profile, and Blob Transfer Profile
- Cabling, EMC, and installation practice for IO-Link
- IO-Link hubs and I/O expansion patterns
- Condition monitoring and predictive maintenance with IO-Link diagnostics
- Network segmentation and hardening of IO-Link master interfaces