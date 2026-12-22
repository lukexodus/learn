## PROFIBUS Architecture and Variants: DP, PA, FMS


### Overview

**PROFIBUS** (Process Field Bus) is a serial fieldbus family used in factory automation and process automation. It is maintained by PROFIBUS & PROFINET International (PI) and standardized in the IEC 61158 series (Type 3 fieldbus) and IEC 61784-1 (communication profile family CPF 3). Earlier national standards were DIN 19245 and EN 50170.

PROFIBUS is not a single protocol but one **common data link** with three **application variants** and several **physical layers**:

| Variant | Full name | Primary purpose | Typical level |
| --- | --- | --- | --- |
| **DP** | Decentralized Periphery | Fast cyclic exchange between a controller and distributed I/O, drives, and sensors | Field level (factory automation) |
| **PA** | Process Automation | DP protocol on an intrinsically safe, bus-powered physical layer for process instruments | Field level (process industry, hazardous areas) |
| **FMS** | Fieldbus Message Specification | Peer-to-peer messaging between intelligent stations using an object dictionary | Cell level (legacy) |

**Key Points**

- All three variants share the same **Layer 2 (Fieldbus Data Link, FDL)** and the same medium access method: token passing between masters and polling of slaves.
- **DP** is by far the most widely deployed variant. **PA** is DP-V1 communication carried over a different physical layer (MBP). **FMS** is a legacy messaging service that has largely been replaced by Ethernet-based protocols.
- DP and FMS can run on the same RS-485 cable (mixed operation). PA devices connect to DP through a **segment coupler** or **DP/PA link**.
- PROFIBUS uses a **big-endian** byte order for multi-byte values (most significant byte first).
- PROFIBUS has no built-in authentication or encryption. Security relies on physical access control and network design.

---

### Standards and Organization

| Item | Description |
| --- | --- |
| Standard family | IEC 61158 (Type 3 fieldbus, parts for physical layer, data link layer, application layer services and protocols) and IEC 61784-1 (CPF 3 profiles) |
| Physical layer for PA | IEC 61158-2 (MBP, Manchester Coded Bus Powered, 31.25 kbit/s) |
| Maintenance body | PI (PROFIBUS & PROFINET International) with regional organizations |
| Device description | GSD file (Generic Station Description) for DP, plus EDD or FDT/DTM or FDI packages for parameterization, especially for PA |
| Device identity | A 16-bit **Ident Number** assigned by PI, matched against the GSD during start-up |
| Conformance | Devices are certified by PI test laboratories |

[Inference] PROFIBUS FMS was introduced in the late 1980s to early 1990s, DP followed in the early 1990s, and PA in the mid 1990s. Treat these dates as approximate.

---

### Protocol Architecture

PROFIBUS uses a reduced ISO/OSI model. Only the layers that are needed are implemented.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" font-family="sans-serif" font-size="12">
<rect x="0" y="0" width="720" height="270" fill="#ffffff" />
<text x="10" y="20" font-size="15" font-weight="bold" fill="#000000">PROFIBUS Protocol Stacks by Variant (svg_diagram)</text>
<text x="210" y="44" text-anchor="middle" font-weight="bold" fill="#000000">DP</text>
<text x="410" y="44" text-anchor="middle" font-weight="bold" fill="#000000">PA</text>
<text x="610" y="44" text-anchor="middle" font-weight="bold" fill="#000000">FMS</text>
<text x="10" y="77" fill="#000000">User layer</text>
<text x="10" y="122" fill="#000000">Layer 7</text>
<text x="10" y="167" fill="#000000">Layer 2</text>
<text x="10" y="212" fill="#000000">Layer 1</text>
<rect x="120" y="52" width="180" height="40" fill="#d5e8d4" stroke="#333333" />
<text x="210" y="77" text-anchor="middle" fill="#000000">DP-V0/V1/V2 + profiles</text>
<rect x="320" y="52" width="180" height="40" fill="#d5e8d4" stroke="#333333" />
<text x="410" y="77" text-anchor="middle" fill="#000000">PA profile + DP-V1</text>
<rect x="520" y="52" width="180" height="40" fill="#d5e8d4" stroke="#333333" />
<text x="610" y="77" text-anchor="middle" fill="#000000">FMS applications</text>
<rect x="120" y="97" width="180" height="40" fill="#eeeeee" stroke="#333333" />
<text x="210" y="122" text-anchor="middle" fill="#000000">not used</text>
<rect x="320" y="97" width="180" height="40" fill="#eeeeee" stroke="#333333" />
<text x="410" y="122" text-anchor="middle" fill="#000000">not used</text>
<rect x="520" y="97" width="180" height="40" fill="#fff2cc" stroke="#333333" />
<text x="610" y="122" text-anchor="middle" fill="#000000">FMS + LLI</text>
<rect x="120" y="142" width="580" height="40" fill="#dae8fc" stroke="#333333" />
<text x="410" y="167" text-anchor="middle" fill="#000000">FDL: token passing + master/slave (shared by all variants)</text>
<rect x="120" y="187" width="180" height="40" fill="#f8cecc" stroke="#333333" />
<text x="210" y="212" text-anchor="middle" fill="#000000">RS-485 or fiber</text>
<rect x="320" y="187" width="180" height="40" fill="#e1d5e7" stroke="#333333" />
<text x="410" y="212" text-anchor="middle" fill="#000000">MBP 31.25 kbit/s</text>
<rect x="520" y="187" width="180" height="40" fill="#f8cecc" stroke="#333333" />
<text x="610" y="212" text-anchor="middle" fill="#000000">RS-485 or fiber</text>
<text x="120" y="252" fill="#000000">LLI = Lower Layer Interface. DP uses the Direct Data Link Mapper (DDLM) as its interface to FDL.</text>
</svg>

**Key Points**

- **DP** has no Layer 7. Its user interface accesses the FDL services directly through service access points (SAPs). This is why DP is efficient: little protocol overhead and no connection management for cyclic data.
- **PA** reuses the DP-V1 protocol unchanged. Only the physical layer and the device profile differ.
- **FMS** adds a Layer 7 with an object dictionary, connections, and MMS-derived services, and uses the LLI to map FMS services onto FDL.

---

### Common Data Link Layer (FDL)

#### Medium Access: Hybrid Method

PROFIBUS combines two mechanisms:

1. **Token passing** among **active stations (masters)**, forming a logical ring ordered by ascending station address.
2. **Master/slave polling** between a master holding the token and its **passive stations (slaves)**.

A master may use the bus only while it holds the token. It polls its slaves, then passes the token to the next master. A single-master system has no token passing in practice.

```mermaid
sequenceDiagram
    participant M1 as Master 1 (addr 2)
    participant S1 as Slave (addr 10)
    participant S2 as Slave (addr 11)
    participant M2 as Master 2 (addr 5)
    participant S3 as Slave (addr 20)
    Note over M1: Holds token
    M1->>S1: Request (outputs)
    S1-->>M1: Response (inputs)
    M1->>S2: Request (outputs)
    S2-->>M1: Response (inputs)
    M1->>M2: Token telegram
    Note over M2: Holds token
    M2->>S3: Request
    S3-->>M2: Response
    M2->>M1: Token telegram (next in ring)
```

**Token rotation timing.** Each master measures the **real token rotation time** $T_{RR}$ and compares it to the configured **target token rotation time** $T_{TTR}$. If the token arrives early, the master may handle lower-priority and acyclic traffic for the remaining time:

$$T_{remaining} = T_{TTR} - T_{RR}$$

If $T_{RR} \ge T_{TTR}$, only high-priority (cyclic) messages are handled in that visit.

#### Station Addressing

| Address | Use |
| --- | --- |
| 0 to 125 | Station addresses for masters and slaves |
| 126 | Default address of an unconfigured slave, changed with `Set_Slave_Add` |
| 127 | Broadcast (all stations), used for `Global_Control` |

A segment holds up to 32 stations. Repeaters extend the bus up to 126 addresses in total.

#### Telegram Formats

Every UART character is **11 bits**: 1 start bit, 8 data bits, 1 even parity bit, 1 stop bit.

| Format | Start delimiter | Description |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field (DA, SA, FC, FCS, ED) |
| SD2 | `0x68` | Variable length, carries data, with length bytes LE and LEr repeated |
| SD3 | `0xA2` | Fixed length with 8 data bytes |
| SD4 | `0xDC` | Token telegram (DA, SA only) |
| SC | `0xE5` | Short acknowledgment, a single character |

The SD2 telegram layout is:

```text
SD2 | LE | LEr | SD2 | DA | SA | FC | [DSAP | SSAP] | Data (0..244) | FCS | ED(0x16)
```

- **LE** is the number of bytes from DA through the end of data. The maximum is 249, which corresponds to 244 user data bytes plus DA, SA, FC, DSAP, and SSAP.
- **FCS** is the arithmetic sum, modulo 256, of the bytes from DA to the end of data.
- When **bit 7 of DA/SA is set**, the DSAP/SSAP fields follow the FC byte (address extension carrying the service access point).
- **FC** (function code) encodes request or response, frame count bit (FCB), frame count valid (FCV), and the service function.

| Request FC (low nibble) | Service |
| --- | --- |
| 3 | SDA low priority |
| 4 | SDN low priority |
| 5 | SDA high priority |
| 6 | SDN high priority |
| 12 (`0x0C`) | SRD low priority |
| 13 (`0x0D`) | SRD high priority |

Bit 6 of the FC marks a request, bit 5 is FCB, and bit 4 is FCV. A `Data_Exchange` request therefore commonly appears as FC `0x5D` or `0x7D`, and a `Global_Control` broadcast as FC `0x46`.

#### FDL Services

| Service | Name | Behavior |
| --- | --- | --- |
| SDA | Send Data with Acknowledge | Data is sent, and the responder acknowledges with SC |
| SRD | Send and Request Data with Reply | Data is sent and the responder returns data in the same transaction. This is the basis of the DP cyclic exchange |
| SDN | Send Data with No Acknowledge | Unconfirmed, used for broadcast and multicast such as `Global_Control` |
| CSRD | Cyclic Send and Request Data | Cyclic polling by the FDL. Used by FMS and certain implementations |

#### Bus Parameters

Timing is expressed in **bit times** ($t_{bit} = 1/f_{baud}$) and must be set consistently for all masters in a project. The engineering tool normally calculates them.

| Parameter | Meaning |
| --- | --- |
| $T_{SL}$ (slot time) | Maximum time a master waits for a response before retrying |
| $T_{SDR}$ min / max | Minimum and maximum response delay of a responder |
| $T_{ID1}$, $T_{ID2}$ | Idle times a master observes after acknowledgments or unacknowledged sends |
| $T_{QUI}$ | Quiet time for modulator output fall time (repeaters, fiber) |
| $T_{SET}$ | Setup time, the reaction time to an event |
| $T_{TTR}$ | Target token rotation time |
| G (GAP update factor) | Number of token rotations between GAP list updates (search for new stations in address gaps) |
| HSA | Highest station address among active stations |
| Max retry limit | Number of repeated requests before a station is marked unresponsive |

**Key Points**

- Slow stations or long cable runs may need larger $T_{SDR}$ and $T_{SL}$, which lengthens the cycle.
- Setting $T_{SL}$ too small causes false timeouts. Setting it too large wastes time when a slave fails.
- The **GAP list** lets a master discover stations that join the ring. A small HSA reduces the search effort.

---

### Physical Layers

#### RS-485 (Transmission Technology for DP and FMS)

| Item | Specification |
| --- | --- |
| Topology | Linear bus with terminated ends (repeaters allow trees and stars of segments) |
| Cable (Type A) | Shielded twisted pair, 150 Ω characteristic impedance, about 0.34 mm² (22 AWG), capacitance below about 30 pF/m, loop resistance about 110 Ω/km |
| Stations per segment | 32 (repeaters count as stations) |
| Connector | 9-pin D-sub: pin 3 = B (RxD/TxD-P), pin 8 = A (RxD/TxD-N), pin 5 = DGND, pin 6 = VP (+5 V), pin 4 = RTS (optional) |
| Termination | 390 Ω pull-up to VP, 220 Ω across the pair, 390 Ω pull-down to DGND, at both segment ends and powered |
| Encoding | NRZ, asynchronous UART characters |
| Baud rates | 9.6, 19.2, 45.45, 93.75, 187.5, 500 kbit/s, and 1.5, 3, 6, 12 Mbit/s |

Maximum segment length with Type A cable depends on the data rate:

| Data rate | Max segment length |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 to 12 Mbit/s | 100 m |

At data rates of 1.5 Mbit/s and above, **spur lines (stubs)** should be avoided because their capacitance causes reflections. Special connectors with integrated inductors are used at 12 Mbit/s.

Other options include **RS-485-IS** (intrinsically safe RS-485 for hazardous areas) and **fiber optic** (glass or plastic fiber, with ring, star, or line topology and converters) for electromagnetic immunity, potential isolation, and long distances.

#### MBP (Manchester Coded, Bus Powered) for PA

| Item | Specification |
| --- | --- |
| Data rate | 31.25 kbit/s fixed |
| Encoding | Manchester, synchronous bit transmission |
| Signaling | Current modulation (about ±9 mA) on top of the device basic current, on a DC supply |
| Power | Devices are powered from the bus |
| Cable (Type A) | Shielded twisted pair, about 100 Ω impedance, about 0.8 mm² conductors, loop resistance about 44 Ω/km |
| Max trunk length | About 1900 m without intrinsic safety, about 1000 m in intrinsically safe FISCO installations |
| Topology | Line, tree, star, or combinations, using a trunk with short spurs |
| Termination | Passive terminator (about 100 Ω in series with about 1 µF) at each end of the trunk |

Values for PA are typical figures from the physical layer specification. Always verify them against the installation guidelines of PI and the device manuals.

---

### PROFIBUS DP

#### Station Classes

| Class | Examples | Role |
| --- | --- | --- |
| **DP Master Class 1 (DPM1)** | PLC, DCS controller | Cyclic exchange with assigned slaves, parameterization and configuration at start-up, diagnostics evaluation |
| **DP Master Class 2 (DPM2)** | Engineering tool, diagnostic tool, HMI configuration | Commissioning, reading inputs and outputs and diagnostics of slaves without owning them, acyclic access (DP-V1) |
| **DP Slave** | Remote I/O, drive, encoder, valve terminal, field instrument | Passive, responds when polled. Cannot start communication on its own |

In a **multi-master** system, each slave is assigned to exactly one class 1 master that can write its outputs. Other masters can read its inputs. A `Master_Lock` diagnostic bit indicates that a slave is parameterized by another master.

#### Functional Levels

| Level | Capabilities |
| --- | --- |
| **DP-V0** | Cyclic data exchange, station diagnostics, parameterization and configuration at start-up, `Global_Control` (SYNC, FREEZE, CLEAR_DATA) |
| **DP-V1** | Acyclic read and write (MSAC_C1 with a class 1 master, MSAC_C2 with a class 2 master), extended alarms (diagnostic, process, pull, plug, status, update, manufacturer-specific), integration with device parameterization tools |
| **DP-V2** | Isochronous mode (equidistant bus cycle with a bus-wide clock for synchronized sampling and output), slave-to-slave communication (Data eXchange Broadcast), time synchronization, up/download, redundancy |

Isochronous mode locks slaves to a periodic `Global_Control` clock telegram, and Data eXchange Broadcast lets one slave publish its input data so other slaves can read it directly. Both are optional DP-V2 features, and a device declares support in its GSD file.

#### DP Slave Start-Up

At power-up, a master brings each slave into cyclic data exchange through a fixed sequence of services:

```mermaid
stateDiagram-v2
    [*] --> Wait_Prm : Power on
    Wait_Prm --> Wait_Cfg : Set_Prm accepted
    Wait_Cfg --> Data_Exchange : Chk_Cfg accepted
    Wait_Prm --> Wait_Prm : Slave_Diag polling, Prm_Req set
    Wait_Cfg --> Wait_Prm : Parameter error
    Data_Exchange --> Wait_Prm : Watchdog expired or master lock lost
    Data_Exchange --> Data_Exchange : Cyclic Data_Exchange
```

| Step | Service (DP-V0 SAP) | Purpose |
| --- | --- | --- |
| 1 | `Slave_Diag` (SAP 60) | The master checks that the slave is present and requests parameters (`Prm_Req`) |
| 2 | `Set_Prm` (SAP 61) | Sends parameters: watchdog, minimum $T_{SDR}$, Ident Number, group assignment, user parameters |
| 3 | `Chk_Cfg` (SAP 62) | Sends the expected I/O configuration as configuration identifier bytes |
| 4 | `Slave_Diag` (SAP 60) | The master confirms there is no parameter or configuration fault |
| 5 | `Data_Exchange` (default SAP) | Cyclic exchange of output and input data |

Other DP-V0 services include `Global_Control` (SAP 58), `Get_Cfg` (SAP 59), `Read_Inputs` (SAP 56), `Read_Outputs` (SAP 57), and `Set_Slave_Add` (SAP 55).

#### Standard Diagnostic Bytes

The first 6 bytes of the slave diagnostic response are standardized. Extended diagnostics may follow.

| Byte | Content |
| --- | --- |
| 1 (Station status 1) | Bit 0 `Station_Non_Existent`, bit 1 `Station_Not_Ready`, bit 2 `Cfg_Fault`, bit 3 `Ext_Diag`, bit 4 `Not_Supported`, bit 5 `Invalid_Slave_Response`, bit 6 `Prm_Fault`, bit 7 `Master_Lock` |
| 2 (Station status 2) | Bit 0 `Prm_Req`, bit 1 `Stat_Diag`, bit 2 always 1, bit 3 `WD_On`, bit 4 `Freeze_Mode`, bit 5 `Sync_Mode`, bit 7 `Deactivated` |
| 3 (Station status 3) | Bit 7 `Diag.Overflow` |
| 4 | Master address (the master that parameterized the slave, `0xFF` if none) |
| 5 to 6 | Ident Number (high byte first) |

#### Watchdog

The slave watchdog is configured through two factors in `Set_Prm`:

$$T_{WD} = 10\ \text{ms} \cdot WD\_Fact_1 \cdot WD\_Fact_2$$

With each factor from 1 to 255, the maximum watchdog time is $255 \cdot 255 \cdot 10\ \text{ms} = 650.25\ \text{s}$. If a slave receives no valid telegram from its master within $T_{WD}$, it leaves data exchange and applies its fail-safe output state.

#### Global_Control Commands

| Command | Control byte bit | Effect |
| --- | --- | --- |
| CLEAR_DATA | `0x02` | Slaves clear (reset) their outputs |
| UNFREEZE | `0x04` | End freeze mode |
| FREEZE | `0x08` | Slaves hold their current input image until the next FREEZE |
| UNSYNC | `0x10` | End sync mode |
| SYNC | `0x20` | Slaves apply received outputs only on the next SYNC command |

A second byte, **Group_Select**, restricts the command to slave groups (a value of 0 addresses all slaves).

#### Cycle Time Estimation

A single `Data_Exchange` transaction consists of the master's request, the slave's response delay, the slave's response, and idle time. With $n_{out}$ output bytes and $n_{in}$ input bytes using SD2 frames (9 overhead bytes each), 11 bits per character:

$$T_{slave} = \frac{11 \cdot (9 + n_{out}) + 11 \cdot (9 + n_{in}) + b_{ovh}}{f_{baud}}$$

where $b_{ovh}$ is the sum of response delay and idle bit times, which depends on configured timing and the slave ASIC. The DP cycle time for a single master is approximately:

$$T_{cycle} \approx \sum_{i=1}^{N} T_{slave,i} + T_{GC} + T_{acyclic} + T_{token}$$

```python
def frame_bits(data_bytes, overhead_bytes=9):
    return (overhead_bytes + data_bytes) * 11

def slave_bits(n_out, n_in, ovh_bits=60):
    return frame_bits(n_out) + frame_bits(n_in) + ovh_bits

def cyclic_us(baud, slaves, ovh_bits=60):
    bits = sum(slave_bits(o, i, ovh_bits) for o, i in slaves)
    return bits / baud * 1e6

slaves = [(2, 2)] * 10          # 10 slaves with 2 bytes in and 2 bytes out
for baud in (12e6, 1.5e6, 500e3, 187.5e3, 93.75e3):
    print(f"{baud:>10.0f} bit/s : {cyclic_us(baud, slaves):9.1f} us")
```

**Output**

```text
  12000000 bit/s :     251.7 us
   1500000 bit/s :    2013.3 us
    500000 bit/s :    6040.0 us
    187500 bit/s :   16106.7 us
     93750 bit/s :   32213.3 us
```

The 60-bit overhead per slave is an assumed placeholder for response delay and idle time. Real values depend on the slave ASICs, the configured $T_{SDR}$, and the bus parameters, so use the engineering tool's calculated timing for real projects. The figures exclude token passing, `Global_Control`, and acyclic traffic.

---

### PROFIBUS PA

#### Concept

PROFIBUS PA connects **process field instruments** (pressure, temperature, level, and flow transmitters, valves, positioners) over two wires that carry both **power and data**. It satisfies the needs of process plants:

- Intrinsic safety for explosive atmospheres, using the FISCO model or the entity concept.
- Bus power for field devices.
- Tree and line topologies with short spurs.
- Vendor-independent device profiles for interchangeability.

PA uses the **DP-V1 protocol** (cyclic exchange plus acyclic read and write) and differs from DP only at the physical layer and in the device profile.

#### Typical PA System

```mermaid
flowchart LR
    PLC["Class 1 master: PLC or DCS"] -- "DP: RS-485, up to 12 Mbit/s" --> LNK["DP/PA link or segment coupler"]
    ENG["Class 2 master: engineering tool"] -- "DP" --> LNK
    LNK -- "PA trunk: MBP 31.25 kbit/s, power + data" --> JB["Junction box or field barrier"]
    JB -- "spur" --> T1["Pressure transmitter"]
    JB -- "spur" --> T2["Temperature transmitter"]
    JB -- "spur" --> V1["Valve positioner"]
    JB -- "trunk continues" --> T3["Flow transmitter"]
    T3 -. "terminator at trunk end" .- TERM["Terminator"]
```

#### Coupling DP and PA

| Device | Behavior | Notes |
| --- | --- | --- |
| **Segment coupler** | Transparent physical converter between RS-485 and MBP. It has no PROFIBUS address | Fixed DP data rate (typically 45.45 or 93.75 kbit/s), because it must match the PA timing. Provides bus power |
| **DP/PA link** | A protocol gateway with its own DP slave address. It acts as a master toward the PA devices | DP side can run up to 12 Mbit/s. Several PA segments can be attached, and PA cyclic data is buffered |

The choice affects overall cycle time. With a segment coupler, the whole DP segment runs at the slow rate. With a link, the DP segment stays fast while the PA side runs at 31.25 kbit/s.

#### PA Device Profile

The PA profile defines a **block model** for each instrument:

| Block | Role |
| --- | --- |
| **Physical Block (PB)** | Device-level data: identification, hardware and software revision, device state |
| **Transducer Block (TB)** | Sensor or actuator interface: calibration, linearization, scaling, engineering unit |
| **Function Block (FB)** | Standardized functions, such as Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), and in some devices totalizer or PID |

Parameters are accessed acyclically using **slot** and **index** addressing with DP-V1 `Read` (function number `0x5E`) and `Write` (function number `0x5F`) services.

#### Cyclic Process Values and Status

A cyclic analog value is 5 bytes: a 4-byte IEEE 754 float (big-endian) followed by a **status byte** describing data quality.

| Status bits | Meaning |
| --- | --- |
| 7 to 6 (quality) | `00` bad, `01` uncertain, `10` good (non-cascade), `11` good (cascade) |
| 5 to 2 (substatus) | Details such as sensor failure, out of service, configuration error |
| 1 to 0 (limits) | `00` OK, `01` low limited, `10` high limited, `11` constant |

**Example**

A level transmitter reports 12.5 m with good status:

```text
Value (float32, big-endian):  41 48 00 00     (12.5)
Status byte:                  80              (quality = good, substatus = OK, limits = OK)
Cyclic data (5 bytes):        41 48 00 00 80
```

The status byte lets the controller detect a failed or limited measurement without evaluating separate diagnostics.

#### Intrinsic Safety and Power Budget

In hazardous areas, power and energy on the bus are limited. The **FISCO** concept (Fieldbus Intrinsically Safe Concept) allows interconnection of certified devices without per-device entity calculations, with limits on supply output (about 13.5 V for gas group IIC), segment current (about 110 mA for IIC), and cable length (about 1000 m total with spurs at most about 30 m). [Inference] Exact limits depend on gas group, certificates, and the barrier or coupler used. Check the device certificates and the installation guideline.

The bus current is the sum of the **basic currents** of all devices (typically about 10 to 15 mA each) plus any fault disconnection electronics (FDE) reserve:

$$I_{seg} = \sum_{k=1}^{N} I_{dev,k} + I_{FDE}$$

Voltage at the farthest device must remain above the minimum device operating voltage (about 9 V):

$$V_{end} = V_{supply} - I_{seg} \cdot R_{loop}, \qquad R_{loop} = r \cdot L$$

where $r \approx 44\ \Omega/\text{km}$ for Type A cable. This is a worst-case approximation that assumes all current flows over the full length.

```python
def pa_budget(v_supply, n_dev, i_dev_ma, length_m,
              r_per_km=44.0, i_extra_ma=0.0, v_min=9.0):
    i_seg_a = (n_dev * i_dev_ma + i_extra_ma) / 1000.0
    r_loop = r_per_km * length_m / 1000.0
    drop = i_seg_a * r_loop
    v_end = v_supply - drop
    return {"i_seg_mA": i_seg_a * 1000, "drop_V": round(drop, 2),
            "v_end_V": round(v_end, 2), "margin_V": round(v_end - v_min, 2)}

print(pa_budget(24.0, 12, 15.0, 800))
```

**Output**

```text
{'i_seg_mA': 180.0, 'drop_V': 6.34, 'v_end_V': 17.66, 'margin_V': 8.66}
```

This non-IS example leaves a comfortable margin. In an intrinsically safe segment, the available current (for example 110 mA) limits the device count to roughly 8 to 10 devices at 10 to 12 mA each. [Inference]

#### PA Timing

At 31.25 kbit/s, one bit time is 32 µs. A short cyclic exchange of about 300 bits therefore takes roughly $300 / 31250 \approx 9.6\ \text{ms}$ per device. Cycle times of tens to hundreds of milliseconds are typical for PA segments, which suits process control loops but not motion control. [Inference]

---

### PROFIBUS FMS

#### Concept

FMS provides **peer-to-peer messaging** between intelligent stations, such as PLCs, computers, and operator stations. It builds on an **object-oriented communication model** derived from MMS (Manufacturing Message Specification, ISO 9506), with a limited service set suited to a fieldbus. Typical uses were program and data exchange between controllers at cell level and configuration of complex devices.

#### Architecture

| Component | Description |
| --- | --- |
| **Virtual Field Device (VFD)** | Abstract representation of a station's communicating data and functions |
| **Object Dictionary (OD)** | Table of communication objects with index, data type, access rights, and name. Static entries are fixed, and dynamic entries can be created or deleted at run time |
| **Communication Relationship List (CRL)** | Lists the connections (communication references) a station supports and their properties |
| **FMS services** | Application services operating on OD objects |
| **LLI (Lower Layer Interface)** | Maps FMS connections to FDL services and handles connection establishment, monitoring, and data segmentation |

#### Objects and Services

Typical OD object types are simple variable, array, record, domain (a block of data for upload or download), program invocation, and event.

| Service group | Examples |
| --- | --- |
| Context management | `Initiate`, `Abort`, `Reject` |
| Variable access | `Read`, `Write`, `Information Report` |
| Domain management | Domain upload and download |
| Program invocation | Create, start, stop, resume, reset, kill |
| Event management | `Event Notification`, alter event condition |
| VFD support | `Status`, `Identify`, `Get OD` |

Confirmed services return a response, while unconfirmed services such as `Information Report` and `Event Notification` do not. [Inference] The exact service set and encodings are defined in the application layer parts of IEC 61158 for Type 3, so consult those parts when implementing.

#### Communication Relationships

| Type | Description |
| --- | --- |
| Connection-oriented, master-master | Acyclic connection between two masters |
| Connection-oriented, master-slave | Acyclic connection between a master and a slave |
| Connectionless (broadcast and multicast) | Unconfirmed data to all or a group of stations, using SDN |

A connection is established with `Initiate`, which negotiates parameters such as maximum PDU sizes and supported services, and ended with `Abort` or on error.

```mermaid
sequenceDiagram
    participant A as FMS Master A (client)
    participant B as FMS Master B (server)
    A->>B: Initiate.request (connection setup)
    B-->>A: Initiate.response (negotiated parameters)
    A->>B: Read.request (OD index 0x2001)
    B-->>A: Read.response (value)
    A->>B: Write.request (OD index 0x2002, value)
    B-->>A: Write.response (ack)
    B->>A: Information Report (unconfirmed, variable data)
    A->>B: Abort or release
```

**Key Points**

- FMS is **acyclic and message-oriented**. It is not suited to fast deterministic I/O. DP handles that.
- FMS needs more resources (memory, CPU) than DP because of the object dictionary and connection management.
- FMS typically runs at lower data rates (for example 500 kbit/s or below), and long messages are segmented. [Inference]
- New designs rarely use FMS. The role is covered by Ethernet-based protocols such as PROFINET, OPC UA, and TCP/IP services.

---

### Mixed Operation of DP and FMS

DP and FMS can share one RS-485 cable because both use the same FDL.

- A **combined master** (class 1 DP master with FMS capability) can serve cyclic DP slaves and FMS connections.
- During each token rotation, high-priority cyclic DP exchange is handled first, then acyclic FMS and low-priority messages in the remaining time up to $T_{TTR}$.
- Bus parameters must be set to satisfy both the DP slave timing and FMS timing, and the bus is then usually run at a rate below 12 Mbit/s with a larger $T_{TTR}$.

[Inference] Mixed operation adds engineering complexity, so many projects separate the traffic types onto different networks.

---

### Comparison of the Variants

| Aspect | DP | PA | FMS |
| --- | --- | --- | --- |
| Main purpose | Fast cyclic I/O | Process instrumentation with bus power | Peer-to-peer messaging |
| Layers implemented | 1, 2, user interface | 1 (MBP), 2, user interface | 1, 2, 7 |
| Data model | Process image, I/O bytes, GSD | Block model, values with status, EDD/DTM | Object dictionary, VFD |
| Traffic pattern | Cyclic plus DP-V1 acyclic | Cyclic plus DP-V1 acyclic | Acyclic, connection-oriented |
| Physical layer | RS-485, fiber | MBP (31.25 kbit/s) | RS-485, fiber |
| Data rates | 9.6 kbit/s to 12 Mbit/s | 31.25 kbit/s | Up to 1.5 Mbit/s typical. [Inference] |
| Bus power | No (separate supply, except RS-485-IS options) | Yes | No |
| Hazardous areas | RS-485-IS or fiber | FISCO, entity concept | Not a design goal |
| Max data per telegram | 244 bytes | 244 bytes (carried by DP link) | Limited by FDL frame size |
| Typical status today | Dominant installed base | Standard in process plants | Legacy |

```mermaid
flowchart TD
    A["What does the application need?"] --> B{"Intrinsic safety or bus-powered process instruments?"}
    B -- Yes --> C["PROFIBUS PA via DP/PA link or segment coupler"]
    B -- No --> D{"Cyclic I/O, drives, or remote I/O?"}
    D -- Yes --> E["PROFIBUS DP, choose V0, V1, or V2 by function"]
    D -- No --> F{"Peer-to-peer messaging between controllers?"}
    F -- Yes --> G["FMS if the installed base requires it, otherwise Ethernet-based protocol"]
    F -- No --> H["Re-evaluate requirements"]
```

---

### Application Profiles

PROFIBUS devices follow **application profiles** that standardize behavior and data across vendors.

| Profile | Domain |
| --- | --- |
| PROFIdrive | Variable-speed drives, including motion control with isochronous mode |
| PROFIsafe | Functional safety over the same bus, using a safety layer on top of standard PROFIBUS (black channel principle) |
| PA Devices | Process instruments, with the block model described above |
| Encoders | Absolute and incremental encoders |
| Ident Systems | RFID and barcode readers |
| Weighing and Dosing | Scales and dosing controllers |
| Robots / NC | Handling and numerical control devices |

---

### Engineering and Configuration

| Element | Role |
| --- | --- |
| **GSD file** | Text file describing a DP device: Ident Number, supported baud rates, minimum $T_{SDR}$, modules, I/O sizes, parameter definitions, DP-V1 and DP-V2 capabilities |
| **Engineering tool** | Imports GSD files, configures the master and slaves, assigns addresses, computes bus parameters and cycle time, downloads the configuration |
| **EDD / FDT-DTM / FDI** | Device integration technologies for full parameterization and diagnostics, especially for PA instruments and complex DP devices |
| **Address assignment** | By DIP switches or rotary switches on the device, or with `Set_Slave_Add` if the device supports it and address 126 is used initially |

---

### Implementation Examples

#### Building DP Telegrams (Python)

The helper below builds SD2 telegrams and demonstrates the address extension and FCS rules described earlier.

```python
def fcs(b: bytes) -> int:
    return sum(b) & 0xFF

def sd2(da: int, sa: int, fc: int, dsap: int, ssap: int, data: bytes = b"") -> bytes:
    da |= 0x80                      # bit 7 set: SAP extension present
    sa |= 0x80
    body = bytes([da, sa, fc, dsap, ssap]) + data
    le = len(body)
    return bytes([0x68, le, le, 0x68]) + body + bytes([fcs(body), 0x16])

def hexs(b: bytes) -> str:
    return b.hex(" ").upper()

# Slave_Diag request: master 2 to slave 5, DSAP 60, SSAP 62, FC 0x6D
print(hexs(sd2(5, 2, 0x6D, 60, 62)))

# Global_Control SYNC broadcast from master 2: DA 127, DSAP 58, SSAP 62, FC 0x46
print(hexs(sd2(127, 2, 0x46, 58, 62, bytes([0x20, 0x00]))))
```

**Output**

```text
68 05 05 68 85 82 6D 3C 3E EE 16
68 07 07 68 FF 82 46 3A 3E 20 00 5F 16
```

These frames were derived from the frame definition above. [Inference] Real masters may differ in FCB/FCV usage and SAP selection, so verify against a bus capture.

#### Decoding Slave Diagnostics (Python)

```python
STATUS1 = ["Station_Non_Existent", "Station_Not_Ready", "Cfg_Fault",
           "Ext_Diag", "Not_Supported", "Invalid_Slave_Response",
           "Prm_Fault", "Master_Lock"]
STATUS2 = ["Prm_Req", "Stat_Diag", "(always 1)", "WD_On",
           "Freeze_Mode", "Sync_Mode", "(reserved)", "Deactivated"]

def decode_diag(d: bytes):
    flags = [n for i, n in enumerate(STATUS1) if d[0] >> i & 1]
    flags += [n for i, n in enumerate(STATUS2) if d[1] >> i & 1 and n != "(always 1)"]
    return {
        "flags": flags,
        "diag_overflow": bool(d[2] & 0x80),
        "master_addr": d[3],
        "ident": f"0x{d[4]:02X}{d[5]:02X}",
    }

print(decode_diag(bytes([0x00, 0x0C, 0x00, 0x02, 0x80, 0x1A])))
```

**Output**

```text
{'flags': ['WD_On'], 'diag_overflow': False, 'master_addr': 2, 'ident': '0x801A'}
```

The slave is parameterized by master 2 with the watchdog active and no faults. Bit 2 of status 2 (always 1) is ignored on purpose.

#### Watchdog Calculation (Python)

```python
def watchdog_s(f1: int, f2: int) -> float:
    return 0.010 * f1 * f2

print(watchdog_s(10, 10))      # 1.0 s
print(watchdog_s(255, 255))    # 650.25 s
```

**Output**

```text
1.0
650.25
```

---

### Design and Installation Guidelines

1. **Segment limits.** Respect 32 stations per segment and the cable length for the chosen data rate. Use repeaters to extend.
2. **Termination.** Place active termination (powered) at both ends of an RS-485 segment. Missing or duplicated terminators cause reflections.
3. **Avoid spurs at high speed.** At 1.5 Mbit/s and above, keep stubs out of the topology or use connectors designed for it.
4. **Cable and routing.** Use Type A cable, keep it away from power cables, cross at right angles, and avoid contact with high-noise sources such as frequency inverters.
5. **Shielding.** Connect the shield at both ends with low-impedance 360-degree contact, and use equipotential bonding to reduce ground currents.
6. **Addressing.** Keep every address unique, and keep the highest station address (HSA) as low as practical.
7. **Cycle budget.** Check the engineering tool's computed cycle time against the control task period. Include acyclic traffic and retry reserve.
8. **PA segments.** Check the power budget, the number of devices, spur lengths, and the maximum cable length. Install terminators at both trunk ends, and use field barriers or spur protection so a short on one spur does not fail the segment.
9. **Documentation.** Record addresses, baud rate, bus parameters, GSD versions, and cable routes.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Slave not found or shows `Station_Non_Existent` | Wrong address, wrong baud rate, A/B wires swapped, device unpowered | Confirm address and rate, check polarity, check supply |
| `Cfg_Fault` | Configuration does not match the slave's module setup | Compare modules and I/O lengths with the GSD |
| `Prm_Fault` | Parameter or Ident Number mismatch | Check GSD version and user parameters |
| Intermittent dropouts | Poor termination, ground loops, EMC interference, too many nodes | Verify termination and shielding, and check signal quality with a bus tester |
| Entire bus fails at high baud rates only | Stubs, excessive cable length, wrong connectors | Reduce speed to test, remove spurs, check lengths |
| `Master_Lock` | Slave parameterized by another master | Check master assignment in multi-master setups |
| Slow cycle time | Too many slaves or too much I/O data, wrong bus parameters | Recompute timing, raise baud rate, check retries |
| PA device offline | Insufficient voltage, missing terminator, shorted spur, polarity | Measure segment voltage and current, check spurs |
| PA noisy or unstable | Poor shielding, grounding, damaged cable | Check shield continuity and signal quality |
| Slave drops out of data exchange | Watchdog expired | Check master load and the configured $T_{WD}$ |

**Key Points**

- A **protocol analyzer** (PROFIBUS tester) shows telegrams, timing, repeat counts, and signal levels.
- The **live list** of an engineering tool shows which addresses respond and is useful for detecting duplicates.
- A rising count of **telegram repetitions** indicates marginal physical layer quality even when the system still works.

---

### Security Considerations

- PROFIBUS offers no authentication, authorization, or encryption. Any device that connects physically can read data or act as a master.
- Protect the bus physically (locked cabinets, controlled access to connectors and junction boxes).
- Treat DP/PA links, gateways, and engineering access (class 2 master) as security boundaries, and restrict engineering station access.
- Safety functions use PROFIsafe, which protects against communication errors but is not a security mechanism.

---

### Migration and Successors

- **PROFINET** is the Ethernet-based successor for factory automation. Proxy devices and gateways (PROFINET-to-PROFIBUS) let PROFIBUS segments be integrated into PROFINET networks during gradual migration.
- **Ethernet-APL** (Advanced Physical Layer, based on 10BASE-T1L) provides a two-wire, bus-powered, intrinsically safe Ethernet physical layer intended for process instruments, and is positioned as the long-term successor of PROFIBUS PA together with PROFINET.
- Existing PROFIBUS installations are expected to remain in service for many years, so maintenance, spare parts, and documentation remain relevant.

---

### Best Practices

1. **Choose the variant by function.** Use DP for I/O and drives, PA for process instruments, and Ethernet-based protocols instead of FMS in new designs.
2. **Use the highest data rate the topology supports**, and keep the physical layer clean.
3. **Prefer a DP/PA link over a segment coupler** when DP speed or large PA systems matter.
4. **Verify GSD files and firmware versions** before commissioning and keep them under version control.
5. **Reserve cycle time** for retries and acyclic services, and do not size the cycle to the theoretical minimum.
6. **Monitor diagnostics** continuously, including repetition counters and extended diagnostics.
7. **Use device profiles** for interchangeability, particularly for PA instruments and drives.
8. **Document the installation** and test it with a bus analyzer after commissioning and after any change.
9. **Plan the migration path** to PROFINET and Ethernet-APL where long-term support is needed.

---

**Conclusion**

PROFIBUS is a family of protocols built on a common Fieldbus Data Link layer that combines token passing among masters with master/slave polling. **DP** is the high-speed cyclic variant for I/O and drives, available in V0 (cyclic exchange and diagnostics), V1 (acyclic services and alarms), and V2 (isochronous mode, slave-to-slave communication, and others). **PA** carries the DP-V1 protocol over the bus-powered, intrinsically safe MBP physical layer at 31.25 kbit/s and adds a block-based device profile with status-qualified process values. **FMS** provides object-dictionary-based peer messaging at Layer 7 and is mostly legacy. Successful designs match the variant to the function, respect cable and timing limits, document bus parameters and device descriptions, and plan for gradual migration to PROFINET and Ethernet-APL.

---

**Related Topics**

- PROFIBUS DP-V0 Cyclic Exchange, Global_Control, and Diagnostics
- PROFIBUS DP-V1 Acyclic Services and Alarms
- DP-V2 Isochronous Mode and Slave-to-Slave Communication
- PROFIBUS Telegram Formats and FDL Services in Detail
- Bus Parameters: Slot Time, TSDR, Token Rotation Time, and GAP Update
- RS-485 Physical Layer, Termination, Cabling, and Grounding
- PROFIBUS PA Physical Layer, FISCO, and Intrinsic Safety
- DP/PA Links and Segment Couplers
- GSD Files, EDD, FDT/DTM, and FDI
- PROFIdrive and PROFIsafe Profiles
- PROFIBUS Diagnostics and Protocol Analysis
- Migration from PROFIBUS to PROFINET and Ethernet-APL