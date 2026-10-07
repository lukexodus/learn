## PROFIBUS Family Overview (DP, PA, FMS)


### Introduction

PROFIBUS (Process Field Bus) is a serial fieldbus family standardized in IEC 61158 (fieldbus protocol types) and IEC 61784-1 (communication profile family CPF 3). It is maintained by PROFIBUS & PROFINET International (PI). The family uses one shared data link layer (Layer 2) and one arbitration mechanism, a hybrid of token passing between masters and master-slave polling. It exposes three application-level "flavors" for different automation domains:

| Variant | Full name | Primary domain | Typical role |
| --- | --- | --- | --- |
| **PROFIBUS DP** | Decentralized Periphery | Factory automation, drives, remote I/O | Fast cyclic I/O exchange between a controller and field devices |
| **PROFIBUS PA** | Process Automation | Process industries, hazardous areas | DP protocol plus intrinsically safe, bus-powered physical layer and a device profile for instruments |
| **PROFIBUS FMS** | Fieldbus Message Specification | Cell-level peer-to-peer communication | Multi-master, object-oriented, acyclic messaging |

**Key Points**

- All three variants share the same Layer 2 (Fieldbus Data Link, FDL) and can, with restrictions, coexist on one RS-485 cable.
- DP is by far the most widely deployed variant. PA is DP with a different physical layer and a device profile. FMS is a legacy messaging service largely displaced by Ethernet-based solutions.
- Behavior, limits, and timing parameters can vary by device vendor, master implementation, and standard edition. Always consult the device GSD file, the master manual, and the current PI guidelines.

---

### Historical Context

- **1987**: A German consortium of manufacturers and research institutes starts the fieldbus project.
- **1989**: PROFIBUS-FMS is the first published variant, aimed at complex cell-level communication.
- **1993**: PROFIBUS-DP is introduced as a lean, faster protocol optimized for sensor/actuator communication.
- **Mid-1990s**: PROFIBUS-PA is added, using the IEC 61158-2 physical layer for process instrumentation.
- **1996 onward**: Standardized in EN 50170, later folded into IEC 61158 / IEC 61784.
- **2000s onward**: DP evolves through DP-V0, DP-V1, and DP-V2, and PI adds PROFINET (Industrial Ethernet) as the successor technology family.

---

### Protocol Architecture

PROFIBUS implements a reduced OSI model using Layers 1, 2, and 7. Layers 3 to 6 are empty.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PROFIBUS Protocol Stack (svg_diagram)</text>

<text x="140" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">DP</text>

<text x="360" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">PA</text>

<text x="580" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">FMS</text>

<rect x="40" y="60" width="200" height="90" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="82" text-anchor="middle" fill="#111111">Layer 7: Application</text>
<text x="140" y="102" text-anchor="middle" fill="#111111">DP-V0 / V1 / V2 services</text>
<text x="140" y="120" text-anchor="middle" fill="#111111">Application profiles</text>
<text x="140" y="138" text-anchor="middle" fill="#111111">(PROFIdrive, PROFIsafe, ...)</text>
<rect x="260" y="60" width="200" height="90" fill="#dcfce7" stroke="#166534" />
<text x="360" y="82" text-anchor="middle" fill="#111111">Layer 7: Application</text>
<text x="360" y="102" text-anchor="middle" fill="#111111">DP-V1 services</text>
<text x="360" y="120" text-anchor="middle" fill="#111111">PA device profile</text>
<text x="360" y="138" text-anchor="middle" fill="#111111">(AI, AO, DI, DO blocks)</text>
<rect x="480" y="60" width="200" height="90" fill="#fef3c7" stroke="#92400e" />
<text x="580" y="82" text-anchor="middle" fill="#111111">Layer 7: Application</text>
<text x="580" y="102" text-anchor="middle" fill="#111111">FMS (MMS-derived)</text>
<text x="580" y="120" text-anchor="middle" fill="#111111">Object Dictionary, VFD</text>
<text x="580" y="138" text-anchor="middle" fill="#111111">+ LLI (Lower Layer Interface)</text>
<rect x="40" y="160" width="640" height="50" fill="#e5e7eb" stroke="#374151" />
<text x="360" y="182" text-anchor="middle" fill="#111111">Layer 2: Fieldbus Data Link (FDL)</text>
<text x="360" y="200" text-anchor="middle" fill="#111111">Token passing among masters + master-slave polling, telegram framing, FCS</text>
<rect x="40" y="220" width="200" height="70" fill="#f3e8ff" stroke="#6b21a8" />
<text x="140" y="242" text-anchor="middle" fill="#111111">Layer 1: RS-485 or fiber</text>
<text x="140" y="260" text-anchor="middle" fill="#111111">9.6 kbit/s to 12 Mbit/s</text>
<text x="140" y="278" text-anchor="middle" fill="#111111">NRZ, 150 ohm cable</text>
<rect x="260" y="220" width="200" height="70" fill="#f3e8ff" stroke="#6b21a8" />
<text x="360" y="242" text-anchor="middle" fill="#111111">Layer 1: MBP (IEC 61158-2)</text>
<text x="360" y="260" text-anchor="middle" fill="#111111">31.25 kbit/s, Manchester</text>
<text x="360" y="278" text-anchor="middle" fill="#111111">Bus powered, Ex-capable</text>
<rect x="480" y="220" width="200" height="70" fill="#f3e8ff" stroke="#6b21a8" />
<text x="580" y="242" text-anchor="middle" fill="#111111">Layer 1: RS-485 or fiber</text>
<text x="580" y="260" text-anchor="middle" fill="#111111">Typically 500 kbit/s</text>
<text x="580" y="278" text-anchor="middle" fill="#111111">to 1.5 Mbit/s</text>

<text x="360" y="320" text-anchor="middle" font-size="11" fill="`#374151`">Layers 3 to 6 are not used (empty)</text>

</svg>

**Key Points**

- **Layer 1** provides the electrical/optical transmission (RS-485, fiber optic, or MBP).
- **Layer 2 (FDL)** provides bus access control, addressing, framing, and error detection.
- **Layer 7** differs per variant and defines the services the application sees.

---

### Common Foundation: Layer 2 (FDL)

#### Medium Access: Hybrid Method

PROFIBUS combines two mechanisms:

1. **Token passing** among *active stations* (masters). A token is a special telegram that grants the right to initiate transmissions for a bounded time.
2. **Master-slave polling**. The master holding the token addresses *passive stations* (slaves), which reply only when polled.

Stations that can hold the token form a *logical token ring* ordered by ascending station address. Each master maintains a *List of Active Stations* (LAS) and a *GAP list*, which is used to find new masters in address gaps.

The token hold time for a master is:

$$T_{TH} = T_{TR} - T_{RR}$$

where $T_{TR}$ is the *target token rotation time* configured for the bus and $T_{RR}$ is the *real rotation time* measured at the master's last token arrival. If $T_{RR} \ge T_{TR}$, the master may send only one high-priority message before passing the token on.

#### Address Space

| Address | Meaning |
| --- | --- |
| 0 to 125 | Valid station addresses |
| 126 | Default address for unconfigured slaves, changeable with the `Set_Slave_Add` service |
| 127 | Broadcast (all stations) |

Up to 126 stations can be addressed in a network. One RS-485 segment is limited to 32 devices, counting repeaters.

#### Character and Telegram Format

Each character is a UART frame of 11 bits: 1 start bit, 8 data bits, 1 even-parity bit, 1 stop bit. The bit time and character time are:

$$t_{bit} = \frac{1}{f_{baud}}, \qquad t_{char} = 11 \cdot t_{bit}$$

At 12 Mbit/s, $t_{bit} \approx 83.3\ \text{ns}$ and $t_{char} \approx 0.917\ \mu\text{s}$.

| Delimiter | Code | Telegram type |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field |
| SD2 | `0x68` | Variable length data field |
| SD3 | `0xA2` | Fixed length, 8-byte data field |
| SD4 | `0xDC` | Token telegram |
| SC | `0xE5` | Short acknowledgment |

The SD2 variable-length telegram layout is:

```text
| SD2 | LE | LEr | SD2 | DA | SA | FC | [DSAP][SSAP] | DATA_UNIT | FCS | ED |
|0x68 |len |len  |0x68 |dst |src |ctl | optional SAPs| 0..246 B  | sum | 0x16|
```

- `LE`/`LEr` are the length and its repeat, used as a redundancy check.
- `DA`/`SA` are destination and source addresses. Extended addressing uses SAP bits flagged in the address bytes.
- `FC` is the function code (request/response, frame count bit, FCB/FCV).
- `FCS` is the frame check sequence, an arithmetic sum of the bytes from `DA` to the end of the data unit, modulo 256.
- `ED` is the end delimiter, `0x16`.

#### Layer 2 Services

| Service | Acknowledged? | Response data? | Typical use |
| --- | --- | --- | --- |
| SDA (Send Data with Acknowledge) | Yes | No | Acyclic writes, FMS |
| SDN (Send Data with No acknowledge) | No | No | Broadcast/multicast, DP global control |
| SRD (Send and Request Data with reply) | Yes | Yes | Cyclic DP data exchange |
| CSRD (Cyclic Send and Request Data) | Yes | Yes | Cyclic polling in FMS |

#### Key Bus Timing Parameters

| Parameter | Meaning |
| --- | --- |
| $T_{SL}$ (slot time) | Maximum wait for a response before retry |
| $T_{SDR}$ (min/max) | Station delay of responder, minimum and maximum |
| $T_{QUI}$ | Quiet time for transmitter-to-receiver switching |
| $T_{SET}$ | Setup time |
| $T_{TR}$ | Target token rotation time |
| $G$ (GAP update factor) | How often a master checks its address gaps for new masters |
| HSA | Highest station address for active masters |

These parameters are normally computed by the configuration tool. Incorrect values may lead to spurious retries or lost stations.

---

### Physical Layer Options

#### RS-485 (DP and FMS)

| Parameter | Value |
| --- | --- |
| Topology | Line (bus) with terminated ends, short stubs discouraged at high baud rates |
| Cable | Shielded twisted pair, Type A: 150 ohm impedance, about 0.34 mm² (22 AWG), capacitance below 30 pF/m |
| Devices per segment | 32 (including repeaters) |
| Connector | 9-pin D-sub (pin 3 = B / RxD/TxD-P, pin 8 = A / RxD/TxD-N, pin 5 = DGND, pin 6 = VP) |
| Wire colors | Typically green = A, red = B |
| Encoding | NRZ |

**Baud rates and maximum segment length (Type A cable):**

| Baud rate | Max segment length |
| --- | --- |
| 9.6, 19.2, 45.45, 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, 12 Mbit/s | 100 m |

**Termination:** Each end of a segment must terminate with a network of 390 ohm (pull-up to VP), 220 ohm (between A and B), and 390 ohm (pull-down to DGND). The termination must be powered, which is why active terminators or connectors with switchable termination take their supply from pin 6 (VP).

#### Fiber Optic (DP and FMS)

Fiber Optic Links (FOL) or optical link modules convert RS-485 signals to optical form. They support star, ring, and line topologies, extend distances well beyond copper limits, and provide galvanic isolation and EMC immunity. Glass, plastic, and PCF fibers are used depending on distance.

#### MBP (PA)

**Manchester Bus Powered (MBP)** is the IEC 61158-2 physical layer used by PROFIBUS PA and Foundation Fieldbus H1.

| Parameter | Value |
| --- | --- |
| Baud rate | 31.25 kbit/s fixed |
| Encoding | Manchester II, self-clocking |
| Signaling | Approximately 9 mA peak-to-peak current modulation on the supply current (voltage swing about 0.75 to 1 V pp) |
| Supply | 9 to 32 V DC (non-Ex); lower limits in hazardous areas |
| Cable | Type A: shielded twisted pair, about 100 ohm at 31.25 kHz, loop resistance about 44 ohm/km |
| Max segment length | Up to 1900 m (non-Ex); typically up to 1000 m in Ex-ia IIC installations |
| Devices per segment | Up to 32 (non-Ex); fewer in Ex, limited by supply current and Ex certification |
| Termination | 100 ohm plus 1 µF (series RC) at each end of the trunk |
| Topologies | Line, tree (spurs via junction boxes), star, redundant ring (with special couplers) |

For intrinsically safe segments, the FISCO (Fieldbus Intrinsically Safe Concept) and FNICO (Fieldbus Non-Incendive Concept) models simplify certification by defining allowed voltage, current, and power limits instead of calculating cable parameters.

A simple planning check for supply current limits is:

$$N_{max} = \left\lfloor \frac{I_{supply}}{I_{device}} \right\rfloor$$

and for voltage at the last device:

$$V_{end} = V_{supply} - I_{total} \cdot R_{loop}$$

**Example**: A coupler supplies 110 mA. Each transmitter draws 12 mA. Then $N_{max} = \lfloor 110/12 \rfloor = 9$ devices. Over a 500 m trunk with 44 ohm/km loop resistance, $R_{loop} = 22\ \Omega$, so the drop at 110 mA is about 2.4 V, which must still leave the far device above its minimum operating voltage. Actual limits depend on the coupler, the Ex certification, and the device datasheets.

---

### PROFIBUS DP

#### Purpose

DP (Decentralized Periphery) is optimized for fast, cyclic exchange of process data between a **DP master** (usually a PLC or industrial PC) and distributed **DP slaves** (remote I/O, drives, valve terminals, sensors). It bypasses the general-purpose application layer and uses a direct interface between the user application and Layer 2 (Layer 7 services are implemented as a thin layer on FDL).

#### Master Classes

| Class | Role | Typical device |
| --- | --- | --- |
| **Class 1 master (DPM1)** | Cyclic data exchange with assigned slaves, parameterization, configuration, diagnostics | PLC |
| **Class 2 master (DPM2)** | Engineering, commissioning, diagnostics, and reading of I/O/config data; does not own slaves | Programming device, configuration tool |
| **Slave** | Passive device that replies when polled | Remote I/O, drive, transmitter via coupler |

#### DP Versions

| Version | Key features |
| --- | --- |
| **DP-V0** | Cyclic data exchange, diagnostics, parameterization, configuration, sync/freeze control |
| **DP-V1** | Acyclic read/write (MSAC_C1 with class 1 master, MSAC_C2 with class 2 master), alarms (process alarm, diagnostic alarm, pull/plug, status, update, manufacturer-specific) |
| **DP-V2** | Isochronous mode (equidistant cycles, clock synchronization), slave-to-slave communication (publisher/subscriber, also called DXB), time stamping, upload/download, redundancy extensions |

#### Slave Start-Up Sequence

A class 1 master brings a slave into cyclic data exchange using a defined sequence:

1. `Slave_Diag`: reads the diagnostic block to check that the slave is present and not owned by another master.
2. `Set_Prm`: sends parameter data (watchdog, ident number, lock/unlock, user parameters).
3. `Chk_Cfg`: sends the expected configuration (module identifiers describing input/output lengths).
4. `Slave_Diag`: reads diagnostics again to confirm parameterization and configuration were accepted.
5. `Data_Exchange`: cyclic exchange begins.

```mermaid
stateDiagram-v2
    [*] --> WaitPrm: Power on
    WaitPrm --> WaitCfg: Set_Prm accepted
    WaitCfg --> DataExchange: Chk_Cfg accepted
    DataExchange --> WaitPrm: Watchdog timeout or master reset
    WaitPrm --> WaitPrm: Set_Prm rejected
    WaitCfg --> WaitPrm: Chk_Cfg rejected
    DataExchange --> DataExchange: Cyclic Data_Exchange
```

#### Data Sizes

- Up to 244 bytes of input and 244 bytes of output per slave in `Data_Exchange` (device-dependent).
- Diagnostic telegram: 6 standard bytes plus extended diagnostics, up to 244 bytes total.
- Parameter data: up to 244 bytes, of which 7 are standard.

#### Global Control Commands

Masters can send broadcast/multicast `Global_Control` telegrams (SDN) with commands:

| Command | Effect |
| --- | --- |
| `SYNC` / `UNSYNC` | Slaves freeze and then apply outputs simultaneously |
| `FREEZE` / `UNFREEZE` | Slaves latch inputs simultaneously |
| `CLEAR_DATA` | Outputs to safe state |

#### Watchdog and Fail-Safe Behavior

Each slave supervises the master with a watchdog timer configured via `Set_Prm`. If no valid telegram arrives before expiry, the slave leaves data exchange and switches outputs to a configured safe state. Similarly, a master detects a missing slave via failed retries and reports a diagnostic to the controller application.

#### GSD Files

The **GSD (General Station Description)** is a plain-text device description file provided by the vendor. It lists supported baud rates, timing values, ident number, module definitions, and parameter texts. The engineering tool imports GSDs to build the configuration.

```text
#Profibus_DP
GSD_Revision      = 4
Vendor_Name       = "Example Automation"
Model_Name        = "Remote IO 16DI/16DO"
Ident_Number      = 0x1234
Protocol_Ident    = 0
Station_Type      = 0
Hardware_Release  = "A1"
Software_Release  = "V1.0"
9.6_supp          = 1
93.75_supp        = 1
1.5M_supp         = 1
12M_supp          = 1
MaxTsdr_12M       = 100
Redundancy        = 0
Freeze_Mode_supp  = 1
Sync_Mode_supp    = 1
Auto_Baud_supp    = 1
Set_Slave_Add_supp= 0
Min_Slave_Intervall = 6
Modular_Station   = 1
Max_Module        = 4
Max_Input_Len     = 32
Max_Output_Len    = 32
Max_Data_Len      = 64
Module = "16 DI" 0x10
EndModule
Module = "16 DO" 0x20
EndModule
```

The file above is illustrative only. Real GSD syntax and keywords are governed by the current PI specification.

#### Cyclic Data Exchange Timing Estimate

A rough bus cycle estimate for a single-master system is:

$$T_{cycle} \approx \sum_{i=1}^{N} \left( T_{req,i} + T_{SDR,i} + T_{resp,i} + T_{idle} \right) + T_{overhead}$$

where $T_{req,i}$ and $T_{resp,i}$ are the transmission times of the request and response telegrams for slave $i$, $T_{SDR,i}$ is the slave's response delay, and $T_{idle}$ covers synchronization and idle times between telegrams.

**Example (illustrative):** A `Data_Exchange` with 2 output bytes and 2 input bytes uses an SD2 telegram of 11 characters (SD2, LE, LEr, SD2, DA, SA, FC, 2 data bytes, FCS, ED) in each direction. That is $11 \times 11 = 121$ bits per direction. At 12 Mbit/s, each direction takes about 10 µs. With synchronization time, response delay, and idle time, one slave may consume roughly 25 to 40 µs. Real-world values depend on the master hardware, slave $T_{SDR}$, and configured timing parameters.

```python
# Illustrative bus cycle estimate for a single PROFIBUS DP master.
# Values are approximate; real timing depends on device and master parameters.

def dp_cycle_time_us(baud, slaves, overhead_bits=110, tsyn_bits=33, tsdr_bits=11):
    """Estimate cyclic bus time in microseconds.

    slaves: list of (out_bytes, in_bytes) tuples
    Each request/response uses an SD2 telegram: 9 overhead characters + data.
    """
    t_bit_us = 1e6 / baud
    total_bits = 0
    for out_b, in_b in slaves:
        req_chars = 9 + out_b   # SD2, LE, LEr, SD2, DA, SA, FC, FCS, ED + data
        resp_chars = 9 + in_b
        total_bits += (req_chars + resp_chars) * 11
        total_bits += tsyn_bits + tsdr_bits
    total_bits += overhead_bits  # token handling, GAP maintenance, etc.
    return total_bits * t_bit_us

if __name__ == "__main__":
    slaves = [(2, 2)] * 20 + [(16, 16)] * 5
    for baud in (1_500_000, 12_000_000):
        print(f"{baud/1e6:>5.1f} Mbit/s -> {dp_cycle_time_us(baud, slaves)/1000:.3f} ms")
```

#### Common DP Application Profiles

| Profile | Purpose |
| --- | --- |
| PROFIdrive | Variable-speed drives, motion control |
| PROFIsafe | Functional safety over the same bus (black channel, safety layer up to SIL 3 / PL e depending on implementation) |
| Encoder | Rotary, angle, and linear encoders |
| Ident Systems | RFID and barcode readers |
| Weighing and Dosing | Process weighing |
| HART on DP | Tunneling HART commands to field devices |

---

### PROFIBUS PA

#### Purpose

PA connects process instrumentation (pressure, temperature, level, flow transmitters, valve positioners) in the process industry. It is not a separate protocol at the data link level. It is **DP-V1 protocol plus the MBP physical layer plus the PA device profile**. This allows a PA segment to be attached to a DP network through a coupler while remaining transparent to the DP master.

#### Coupling PA to DP

| Device | Function |
| --- | --- |
| **Segment coupler** | Physical layer converter (RS-485 at fixed 93.75 kbit/s to MBP at 31.25 kbit/s). Transparent to the master, which addresses PA devices directly. |
| **DP/PA link** | Gateway with its own master on the PA side. Allows a faster DP backbone (up to 12 Mbit/s) and re-maps PA devices into a single slave on the DP side, so the DP network is decoupled from PA timing. |

```mermaid
flowchart LR
    PLC["PLC / DP Master (Class 1)"] -->|"RS-485, 1.5 Mbit/s"| DPBUS["DP backbone"]
    ENG["Engineering station (Class 2)"] --> DPBUS
    DPBUS --> RIO["Remote I/O (slave)"]
    DPBUS --> DRV["Drive (slave)"]
    DPBUS --> LINK["DP/PA link"]
    LINK -->|"MBP, 31.25 kbit/s, bus powered"| PAT["PA trunk"]
    PAT --> T1["Pressure transmitter"]
    PAT --> T2["Temperature transmitter"]
    PAT --> V1["Valve positioner"]
```

#### PA Device Profile

The PA profile (PROFIBUS Profile for Process Control Devices) defines a block-oriented device model:

| Block type | Role |
| --- | --- |
| **Physical Block** | Device-wide data: identification, hardware/software revision, write protection, diagnostics |
| **Transducer Block(s)** | Measurement or actuation specifics (sensor linearization, calibration, valve travel) |
| **Function Block(s)** | Standardized process functions: Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), Totalizer |

Cyclic process values are transmitted as **5 bytes**: a 4-byte IEEE 754 floating-point value followed by a 1-byte **status** describing quality (good, uncertain, bad) and sub-status/limit information. This lets controllers evaluate measurement validity without separate diagnostics.

Acyclic parameters such as ranges, units, and calibration data are accessed via DP-V1 read/write services using slot and index addressing.

#### Device Integration

| Technology | Role |
| --- | --- |
| GSD | Cyclic configuration (identical mechanism to DP) |
| EDD (Electronic Device Description) | Text-based description of parameters, menus, and methods for asset management tools |
| DTM (FDT/DTM) | Vendor-supplied software components for device configuration inside an FDT frame application |
| FDI | Newer unified device integration technology combining EDD and packages |

#### Installation Practices in Hazardous Areas

- Use intrinsically safe segment couplers or barriers certified for the zone (Ex ia / Ex ib), or use non-intrinsically safe concepts such as Ex e / Ex nA trunks with Ex i spurs, depending on the plant concept.
- Verify FISCO/FNICO limits: maximum supply voltage and current, cable length, and device certification.
- Terminate the trunk at both ends and never at spurs.
- Ground the shield according to the plant's grounding concept, typically at one point in Ex applications, with capacitive coupling elsewhere.

**Note:** Ethernet-APL (Advanced Physical Layer) is a newer two-wire Ethernet physical layer for process plants that PI promotes as an evolutionary path for process instrumentation. Whether it replaces PA in a given plant depends on project economics and lifecycle plans.

---

### PROFIBUS FMS

#### Purpose

FMS (Fieldbus Message Specification) is aimed at **cell-level** communication between intelligent, equal-rank devices such as PLCs, CNC controllers, and robot controllers. It provides a rich, object-oriented, multi-master, largely acyclic communication model. The concept is derived from the Manufacturing Message Specification (MMS, ISO 9506) with a reduced service set.

#### Architecture

- **Application Layer (Layer 7)**: FMS services and the **Object Dictionary (OD)**.
- **Lower Layer Interface (LLI)**: maps FMS onto FDL services, managing **Communication Relationships (CR)**.
- **FDL (Layer 2)**: transports frames.

#### Virtual Field Device (VFD) and Object Dictionary

A **VFD** is the abstract view of a device's communicable data. The **Object Dictionary** describes each accessible object:

| Object type | Example |
| --- | --- |
| Simple variable | Temperature setpoint |
| Array | Recipe table |
| Record | Structured data set |
| Domain | Program or bulk data for upload/download |
| Program invocation | Start/stop of a program |
| Event | Alarm definition |

Each object has an **index** and an entry with data type, length, and access rights (password, group, read/write permissions).

#### FMS Services

| Group | Services |
| --- | --- |
| Context management | Initiate, Abort, Reject |
| Variable access | Read, Write, Information Report, Define Variable List |
| Domain management | Initiate Download/Upload sequence, Request Domain Download/Upload, Terminate |
| Program invocation | Create, Delete, Start, Stop, Resume, Reset, Kill |
| Event management | Event Notification, Acknowledge Event, Alter Event Condition Monitoring |
| VFD support | Status, Unsolicited Status, Identify, Get OD |

#### Communication Relationships

Before exchanging data, FMS devices establish logical connections (CRs) listed in a **Communication Relationship List (CRL)**. CR types cover master-slave and master-master acyclic and cyclic relationships, plus broadcast and multicast. CR details, such as connection-oriented versus connectionless, depend on the variant and device implementation. Consult the device documentation.

#### Typical Parameters and Deployment

- Baud rates typically 500 kbit/s to 1.5 Mbit/s, though all standard rates are defined.
- FMS and DP devices can share one bus in so-called **mixed operation**. Timing (especially token rotation) must be configured to satisfy both, and DP slaves are polled by a DP master while FMS masters exchange messages.
- FMS is considered a legacy technology in most new designs. Cell-level and vertical communication is now normally handled with Ethernet, OPC UA, or PROFINET. FMS support in new products is limited.

---

### Comparison Summary

| Attribute | DP | PA | FMS |
| --- | --- | --- | --- |
| Layer 7 | DP-V0/V1/V2 (direct FDL interface) | DP-V1 + PA profile | FMS + LLI (MMS-derived) |
| Layer 1 | RS-485 / fiber | MBP (IEC 61158-2) | RS-485 / fiber |
| Baud rate | 9.6 kbit/s to 12 Mbit/s | 31.25 kbit/s | Typically up to 1.5 Mbit/s |
| Communication | Cyclic + acyclic (V1) | Cyclic + acyclic | Mainly acyclic, object-oriented |
| Masters | Mono- or multi-master | Via coupler/link | Multi-master, peer-to-peer |
| Bus power | No | Yes | No |
| Ex protection | Via external barriers or fiber | Intrinsic safety supported (FISCO/FNICO) | Not designed for Ex |
| Typical partners | PLC, I/O, drives | Transmitters, positioners | PLC-to-PLC, PLC-to-CNC |
| Current relevance | Very widely installed base | Widely installed in process plants | Legacy |

---

### Example: Mixed DP/PA System Design

**Scenario:** A batch plant uses a PLC as class 1 master, one drive cabinet, one remote I/O station, and 12 PA field instruments in a hazardous area.

1. **DP backbone:** Run RS-485 at 1.5 Mbit/s with 200 m maximum segment length. Terminate at both ends using active terminators in the first and last connectors.
2. **Remote I/O:** Assign address 5. Import the vendor GSD, add modules for 16 DI and 16 DO.
3. **Drive:** Assign address 7. Configure a PROFIdrive telegram (for example, standard telegram 1 for speed control) in the engineering tool.
4. **DP/PA link:** Assign address 10 on the DP side. Attach two PA segments with 6 instruments each, keeping current draw within the coupler's Ex supply rating.
5. **PA devices:** Address them 3 to 8 on each PA segment. Import each transmitter's GSD for cyclic data (measured value as 5 bytes) and load EDD/DTM files for parameter access.
6. **Timing:** Let the configuration tool compute $T_{TR}$ and the slave watchdog times. Verify the resulting bus cycle against the process requirement.
7. **Commissioning:** Use a class 2 master or bus analyzer to verify that all stations reach `Data_Exchange`, and check the PA signal quality (for example, signal amplitude and noise) at the segment end.

---

### Diagnostics and Troubleshooting

| Symptom | Common causes | Checks |
| --- | --- | --- |
| Slaves drop out intermittently | Missing/incorrect termination, ground loops, poor shielding, excessive stub length | Measure termination, check shield connections, use a PROFIBUS tester |
| Duplicate address | Two stations with identical address | Scan with a class 2 tool or master diagnostic |
| Slave stays in parameterization | Ident number mismatch, wrong GSD, incorrect user parameters | Compare ident number in GSD and device, review diagnostic bytes |
| PA device not visible | Wrong polarity (PA devices may be polarity-insensitive, but couplers or junction boxes may not be), insufficient voltage, missing termination | Check segment voltage at the last device, signal amplitude, and termination |
| Very long cycle times | Low baud rate, many slaves, large data, mis-set timing | Recompute $T_{TR}$, raise baud rate if the cable allows, split into multiple masters |
| Communication errors on long lines | Cable length exceeds baud-rate limit | Reduce baud rate or add repeaters, then recalculate timing |

**Tools:** Handheld bus testers (signal quality, termination, and topology checks), protocol analyzers (telegram capture), and master-integrated diagnostic buffers.

**Key Points**

- Most PROFIBUS faults are physical: termination, shielding, cable quality, and connector wiring.
- Diagnostic data from slaves (standard 6 bytes plus extended) is the first source of information in the master.
- Behavior of retries, watchdog handling, and diagnostic reporting may differ across master implementations.

---

### Conclusion

The PROFIBUS family is a layered set of protocols sharing one data link mechanism. DP delivers deterministic cyclic I/O for factory automation and drives. PA adapts DP to process plants using bus-powered, intrinsically safe transmission and a standardized instrument profile. FMS provides object-oriented peer-to-peer messaging that has largely been superseded. Understanding the shared FDL and physical-layer constraints is the foundation for designing, commissioning, and troubleshooting any PROFIBUS installation.

**Related Topics**

- PROFIBUS DP-V0, DP-V1, and DP-V2 Services in Detail
- PROFIBUS Physical Layer: RS-485 Wiring, Termination, and Shielding
- PROFIBUS PA Physical Layer: MBP, FISCO/FNICO, and Segment Design
- Fieldbus Data Link (FDL) Token Passing and Timing Parameters
- GSD Files and Device Integration (EDD, FDT/DTM, FDI)
- PROFIBUS Application Profiles (PROFIdrive, PROFIsafe, PA Profile)
- PROFIBUS Diagnostics and Bus Analysis
- Migration from PROFIBUS to PROFINET and Ethernet-APL