## PROFINET and PROFIBUS


### Introduction

**PROFIBUS** and **PROFINET** are the two fieldbus and Industrial Ethernet families maintained by PROFIBUS & PROFINET International (PI). Both connect a controller (PLC, robot controller, industrial PC) to field devices such as remote I/O, drives, sensors, valves, and safety modules.

- **PROFIBUS** is a serial fieldbus (RS-485, or MBP for process automation) that uses a hybrid token-passing and master/slave polling scheme. It is mature, with a very large installed base, and is mostly in maintenance and migration today.
- **PROFINET** is an Industrial Ethernet standard based on IEEE 802.3. It uses standard Ethernet hardware for non-real-time and soft-real-time traffic, optional hardware support for isochronous real-time, and the same application profiles as PROFIBUS (PROFIdrive, PROFIsafe, and others).

**Key Points**

- PROFIBUS DP exchanges cyclic process data by polling, with up to 244 bytes per direction per slave. PROFINET IO uses a provider/consumer model where each side sends its cyclic frames independently.
- Both define device description files (GSD for PROFIBUS, GSDML for PROFINET), acyclic parameter access, diagnostics, and application profiles, which makes migration between them practical.
- PROFINET RT is a Layer-2 protocol and is not routable. Controllers and devices must share a broadcast domain.

---

### Standards and Family Overview

| Item | PROFIBUS | PROFINET |
| --- | --- | --- |
| Governing body | PI | PI |
| IEC 61158 type | Type 3 | Type 10 |
| IEC 61784 communication profile family | CPF 3 | CPF 3 |
| Physical layers | RS-485, MBP (IEC 61158-2), fiber | 100BASE-TX, 1000BASE-T, fiber, wireless (WLAN, 5G variants), Ethernet-APL |
| Variants | DP (V0, V1, V2), PA, FMS (obsolete) | IO (RT, IRT), CBA (obsolete) |
| Device description | GSD (text) | GSDML (XML, ISO 15745 based) |
| Safety | PROFIsafe | PROFIsafe |
| Typical roles | Legacy factory I/O, process instrumentation | Factory automation, robot cells, motion, increasingly process automation |

Version numbers, conformance class names, and optional features evolve with each specification revision. Verify against the current PI specifications before committing a design [Unverified].

---

### PROFIBUS

#### Variants

| Variant | Purpose |
| --- | --- |
| DP-V0 | Cyclic data exchange, diagnostics, parameterization at startup |
| DP-V1 | Adds acyclic read/write (MS1 for a class 1 master, MS2 for a class 2 master) and alarms |
| DP-V2 | Adds isochronous mode, slave-to-slave communication (DXB, publisher/subscriber), clock synchronization, and upload/download services |
| PA | The DP protocol over the MBP physical layer for intrinsically safe process instrumentation, with the PA Devices profile |
| FMS | Peer-to-peer messaging between controllers, obsolete and replaced by Ethernet protocols |

#### Physical Layer and Installation

**RS-485** (EIA-485) with shielded twisted-pair cable, characteristic impedance about 150 Ω ("Type A"):

| Baud Rate | Typical Maximum Segment Length |
| --- | --- |
| 9.6, 19.2, 45.45, 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, 12 Mbit/s | 100 m |

Installation rules:

- Up to 32 stations per segment, 126 addresses (0 to 125) per network, and repeaters to extend segments. The permitted repeater depth is limited by timing.
- Wiring is **A** (green, inverting, 9-pin D-sub pin 8) and **B** (red, non-inverting, pin 3). Swapping A and B is a classic commissioning fault.
- Each segment end needs an active **termination** network (a pull-up to VP, a 220 Ω line resistor, and a pull-down to DGND) that stays powered. Switch the termination on only at the two segment ends.
- Keep stubs short. At 12 Mbit/s, use connectors designed for that rate (with inductive compensation) and avoid spur lines.
- Ground the shield at both ends over a large contact area, and separate bus cable from power cable.

**MBP** (Manchester Bus Powered) runs at 31.25 kbit/s and carries both power and data on the same pair, with FISCO-based intrinsic safety. Segment length and device count depend on the explosion-protection concept and the supply.

#### Medium Access and Bus Parameters

PROFIBUS uses a hybrid scheme:

- **Token passing** among masters, so only the token holder may initiate transactions.
- **Master/slave polling** by the token holder, so slaves answer only when addressed.

A **class 1 master** (PLC, robot controller) performs the cyclic exchange. A **class 2 master** (engineering or diagnostic tool) performs configuration and acyclic access. Each master measures the real token rotation time $T_{RT}$ and compares it with the configured **target rotation time** $T_{TR}$. Spare time is used for acyclic messages and for the GAP update, which polls unused addresses to find new masters.

Bus parameters (slot time $T_{SL}$, min and max station delay responder $T_{SDR}$, quiet time $T_{QUI}$, setup time $T_{SET}$, target rotation time $T_{TR}$, GAP update factor, highest station address HSA) are normally calculated by the engineering tool from the GSD data of all slaves. Do not edit them manually without a reason.

#### Telegram Formats

PROFIBUS characters use 11 bits (1 start, 8 data, 1 even parity, 1 stop):

$$t_{char} = \frac{11}{f_{baud}}$$

At 12 Mbit/s, $t_{char} \approx 0.917\,\mu s$.

| Format | Start Delimiter | Use |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data (for example status requests) |
| SD2 | `0x68` | Variable length, used for cyclic data and DP services |
| SD3 | `0xA2` | Fixed length with 8 data bytes |
| SD4 | `0xDC` | Token telegram (DA, SA only) |
| SC | `0xE5` | Short acknowledgement |

SD2 layout: `SD2 | LE | LEr | SD2 | DA | SA | FC | [DSAP | SSAP] | DU | FCS | ED(0x16)`. `LE` counts the bytes from DA through DU. `FCS` is the sum of those bytes modulo 256. Bit 7 of DA or SA flags a service access point (SAP) extension. A normal Data_Exchange uses the default SAP, so the data unit holds only process data (up to 244 bytes).

The function code (FC) of a cyclic request commonly appears as `0x5D` or `0x7D`: bit 6 marks a request, bit 5 is the frame count bit (FCB), bit 4 the frame count valid bit (FCV), and `0x0D` selects SRD high.

#### DP Services and SAPs

| Service | Destination SAP | Direction | Purpose |
| --- | --- | --- | --- |
| Data_Exchange | default | Master and slave | Cyclic outputs and inputs |
| Slave_Diag | 60 | Master requests | Standard and extended diagnostics |
| Set_Prm | 61 | Master to slave | Parameterization (watchdog, ident number, user parameters) |
| Chk_Cfg | 62 | Master to slave | Configuration check (module layout) |
| Get_Cfg | 59 | Master requests | Read the actual configuration |
| Global_Control | 58 | Master broadcast | Sync, Freeze, Clear_Data |
| RD_Inp / RD_Outp | 56 / 57 | Master requests | Read input or output image |
| Set_Slave_Add | 55 | Class 2 master | Assign a new station address |

A class 1 master typically uses SSAP 62 for these services. Cross-check against the specification when decoding captures.

#### Slave State Machine

```mermaid
stateDiagram-v2
    [*] --> Power_On
    Power_On --> Wait_Prm: Initialization complete
    Wait_Prm --> Wait_Cfg: Set_Prm accepted
    Wait_Prm --> Wait_Prm: Set_Prm rejected (diagnostic flag set)
    Wait_Cfg --> Data_Exchange: Chk_Cfg accepted
    Wait_Cfg --> Wait_Prm: Chk_Cfg rejected (configuration fault)
    Data_Exchange --> Wait_Prm: Watchdog expired or new Set_Prm
```

In Data_Exchange the slave answers each poll with its inputs and updates its outputs. When no valid master telegram arrives within the watchdog time, the slave falls back to Wait_Prm and drives its outputs to the configured fail-safe state.

#### Parameterization, Configuration, and Diagnostics

**Set_Prm** starts with 7 standard bytes, followed by user parameters:

| Byte | Content |
| --- | --- |
| 0 | Station status: Lock_Req, Unlock_Req, Sync_Req, Freeze_Req, WD_On |
| 1 | WD_Fact_1 |
| 2 | WD_Fact_2 |
| 3 | Minimum station delay responder (min $T_{SDR}$) |
| 4–5 | Ident_Number (16 bit, assigned by PI per device type) |
| 6 | Group_Ident |
| 7+ | User parameters (device-specific, defined by the GSD) |

The slave watchdog time, with the common 10 ms time base, is:

$$T_{WD} = 10\,ms \cdot WD\_Fact\_1 \cdot WD\_Fact\_2$$

**Chk_Cfg** sends one or more configuration identifier bytes. In the compact format:

| Bits | Meaning |
| --- | --- |
| 7 | Consistency: 0 = byte or word, 1 = entire length |
| 6 | Length unit: 0 = byte, 1 = word |
| 5–4 | Direction: 01 input, 10 output, 11 input and output (00 introduces the special format) |
| 3–0 | Length minus one |

For example, `0x20` is 1 output byte, `0x21` is 2 output bytes, and `0x51` is 2 input words. Modular slaves list one identifier per module in the order the GSD defines.

**Diagnostics** start with 6 standard bytes (Station_Status_1 to 3, master address, Ident_Number), followed by optional extended diagnostics: device-related, identifier-related (which module), and channel-related (channel number, error type). A slave sets the "Ext_Diag" flag to ask the master to fetch details. In DP-V1, alarms (diagnostic, process, pull, plug, update) travel through acyclic services.

#### Cycle Time Estimate

For one slave with $n_{out}$ output bytes and $n_{in}$ input bytes, using SD2 frames without SAP extension (9 framing characters plus data):

$$T_{exch} \approx \frac{11\,(9 + n_{out}) + 11\,(9 + n_{in}) + B_{idle}}{f_{baud}}$$

where $B_{idle}$ is the sum of station delay and idle bit times between telegrams.

**Example**

At 12 Mbit/s with 4 output and 4 input bytes: $(11 \cdot 13 + 11 \cdot 13) = 286$ bits. Assuming about 100 bit times of delay and idle time [Inference: depends on slave $T_{SDR}$ and the configured bus parameters], one exchange takes $(286 + 100)/12\,000\,000 \approx 32\,\mu s$. Twenty such slaves need about 0.64 ms, plus token handling and acyclic traffic. The result shows why DP at 12 Mbit/s achieves cycles around 1 ms for small networks, and why large networks or lower baud rates lengthen the cycle sharply.

#### GSD File

A GSD is a text file that tells the engineering tool what a slave supports. Excerpt (illustrative):

```plaintext
#Profibus_DP
GSD_Revision      = 5
Vendor_Name       = "Example Robotics"
Model_Name        = "EX-IO 8DI8DO"
Revision          = "V1.0"
Ident_Number      = 0x0F01
Protocol_Ident    = 0
Station_Type      = 0
Hardware_Release  = "A1"
Software_Release  = "1.0"
9.6_supp          = 1
12M_supp          = 1
MaxTsdr_12M       = 100
Freeze_Mode_supp  = 1
Sync_Mode_supp    = 1
Auto_Baud_supp    = 1
Min_Slave_Intervall = 1
Modular_Station   = 1
Max_Module        = 4
Max_Input_Len     = 32
Max_Output_Len    = 32
Max_Data_Len      = 64
Module = "8 DI" 0x10
EndModule
Module = "8 DO" 0x20
EndModule
```

Treat the GSD like a versioned interface. A firmware change that alters module identifiers or parameter layout needs a new GSD revision.

#### PROFIBUS PA

- Uses the DP protocol (DP-V1) over MBP at 31.25 kbit/s, normally behind a **segment coupler** or **DP/PA link** from a faster DP segment.
- Devices follow the **PA Devices** profile (function blocks such as Analog Input with value and status byte, plus transducer and physical blocks).
- The status byte accompanying each measured value (good, uncertain, bad, and substatus) must be evaluated by the application, not only the raw value.
- Wiring and intrinsic safety follow FISCO or other entity concepts. Segment design is a planning task for the process engineer.

#### Example: Telegram Builder and Parser

The code below builds and validates SD2 telegrams, which is useful for protocol analyzers, simulators, and test benches.

```python
from dataclasses import dataclass

SD2, ED = 0x68, 0x16


def fcs(data: bytes) -> int:
    return sum(data) & 0xFF


def build_sd2(da: int, sa: int, fc: int, du: bytes = b"",
              dsap: int | None = None, ssap: int | None = None) -> bytes:
    """Build an SD2 telegram. Bit 7 of DA/SA flags a DSAP/SSAP extension."""
    if (dsap is None) != (ssap is None):
        raise ValueError("DSAP and SSAP must be given together")
    if dsap is not None:
        body = bytes([da | 0x80, sa | 0x80, fc, dsap, ssap]) + du
    else:
        body = bytes([da, sa, fc]) + du
    le = len(body)
    if not 3 <= le <= 249:
        raise ValueError("LE out of range")
    return bytes([SD2, le, le, SD2]) + body + bytes([fcs(body), ED])


@dataclass
class Sd2Telegram:
    da: int
    sa: int
    fc: int
    dsap: int | None
    ssap: int | None
    du: bytes


def parse_sd2(frame: bytes) -> Sd2Telegram:
    if len(frame) < 9 or frame[0] != SD2 or frame[3] != SD2 or frame[1] != frame[2]:
        raise ValueError("bad SD2 header")
    le = frame[1]
    if len(frame) != le + 6:
        raise ValueError("length mismatch")
    body = frame[4:4 + le]
    if fcs(body) != frame[4 + le]:
        raise ValueError("FCS mismatch")
    if frame[5 + le] != ED:
        raise ValueError("missing end delimiter")
    da, sa, fc = body[0], body[1], body[2]
    pos, dsap, ssap = 3, None, None
    if da & 0x80:
        dsap, pos = body[pos], pos + 1
    if sa & 0x80:
        ssap, pos = body[pos], pos + 1
    return Sd2Telegram(da & 0x7F, sa & 0x7F, fc, dsap, ssap, body[pos:])


def test_data_exchange_request():
    frame = build_sd2(da=3, sa=2, fc=0x5D, du=bytes([1, 2, 3, 4]))
    assert frame.hex() == "6807076803025d010203046c16"
    t = parse_sd2(frame)
    assert (t.da, t.sa, t.fc, t.du) == (3, 2, 0x5D, bytes([1, 2, 3, 4]))


def test_slave_diag_with_saps():
    frame = build_sd2(da=3, sa=2, fc=0x6D, dsap=60, ssap=62)
    t = parse_sd2(frame)
    assert (t.dsap, t.ssap, t.du) == (60, 62, b"")


def test_corrupted_fcs_rejected():
    frame = bytearray(build_sd2(3, 2, 0x5D, b"\x01"))
    frame[-2] ^= 0xFF
    try:
        parse_sd2(bytes(frame))
        assert False, "expected ValueError"
    except ValueError:
        pass
```

---

### PROFINET

#### Concept and Device Model

PROFINET IO distinguishes three roles:

- **IO-Controller**: PLC, robot controller, or industrial PC that owns the cyclic exchange and parameterizes devices.
- **IO-Device**: field device, drive, remote I/O, or sensor that provides inputs and consumes outputs.
- **IO-Supervisor**: engineering or diagnostic tool that reads diagnostics and parameters.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>PROFINET IO Communication Model (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">PROFINET IO Communication Model (svg_diagram)</text>
<rect x="290" y="38" width="180" height="46" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="66" text-anchor="middle" font-size="13" fill="currentColor">IO-Supervisor (engineering)</text>
<rect x="25" y="130" width="195" height="175" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="122" y="155" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">IO-Controller</text>
<text x="122" y="180" text-anchor="middle" font-size="11" fill="currentColor">PLC or robot controller</text>
<text x="122" y="200" text-anchor="middle" font-size="11" fill="currentColor">Owns the Application</text>
<text x="122" y="216" text-anchor="middle" font-size="11" fill="currentColor">Relationship (AR)</text>
<text x="122" y="240" text-anchor="middle" font-size="11" fill="currentColor">Sends outputs, receives inputs</text>
<text x="122" y="260" text-anchor="middle" font-size="11" fill="currentColor">Handles alarms</text>
<rect x="505" y="115" width="230" height="195" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="138" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">IO-Device</text>
<rect x="520" y="150" width="200" height="34" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="620" y="171" text-anchor="middle" font-size="11" fill="currentColor">Slot 0: DAP (0x8000 interface, 0x8001 port)</text>
<rect x="520" y="192" width="200" height="34" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="620" y="213" text-anchor="middle" font-size="11" fill="currentColor">Slot 1: input module, subslot 1</text>
<rect x="520" y="234" width="200" height="34" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="620" y="255" text-anchor="middle" font-size="11" fill="currentColor">Slot 2: output module, subslot 1</text>
<text x="620" y="290" text-anchor="middle" font-size="10" fill="currentColor">Device, Slot, Subslot, Channel</text>
<line x1="222" y1="175" x2="503" y2="175" stroke="currentColor" stroke-width="2" marker-start="url(#pa)" marker-end="url(#pa)" />
<text x="362" y="168" text-anchor="middle" font-size="11" fill="currentColor">IO CR: cyclic RT or IRT (both directions)</text>
<line x1="222" y1="210" x2="503" y2="210" stroke="currentColor" stroke-width="2" stroke-dasharray="6,3" marker-start="url(#pa)" marker-end="url(#pa)" />
<text x="362" y="203" text-anchor="middle" font-size="11" fill="currentColor">Alarm CR: alarms and acknowledgements</text>
<line x1="222" y1="245" x2="503" y2="245" stroke="currentColor" stroke-width="2" stroke-dasharray="2,3" marker-start="url(#pa)" marker-end="url(#pa)" />
<text x="362" y="238" text-anchor="middle" font-size="11" fill="currentColor">Record Data CR: acyclic RPC over UDP</text>
<line x1="320" y1="84" x2="200" y2="130" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#pa)" />
<line x1="440" y1="84" x2="540" y2="115" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#pa)" />
<text x="380" y="325" text-anchor="middle" font-size="11" fill="currentColor">All relations (CRs) of one controller-device pair are bundled in one AR.</text>
</svg>

Key concepts:

- **Device model**: a device consists of **slots** (modules), each with one or more **subslots** (submodules). Submodules carry the actual IO data. Slot 0 holds the **Device Access Point (DAP)** with system submodules for the network interface (subslot `0x8000`) and each Ethernet port (`0x8001`, `0x8002`, and so on).
- **API** (Application Process Identifier): selects the profile or application area. API 0 is the default.
- **AR** (Application Relation): the logical connection between a controller and a device. It bundles several **CRs** (Communication Relations): IO CR (cyclic data), Alarm CR, and Record Data CR (acyclic).
- **IOPS / IOCS**: every data object carries a provider status (IOPS) and every consumed object carries a consumer status (IOCS). The value `0x80` means good. Bad status marks the data as invalid even when the frame arrives.
- **Identification**: a device is identified by its **NameOfStation** (not primarily by IP address), VendorID, DeviceID, and module and submodule ident numbers.

#### Communication Channels

| Channel | Transport | Typical Use | Determinism |
| --- | --- | --- | --- |
| Non-real-time (NRT) | TCP/UDP/IP, standard Ethernet | Parameterization via DCE/RPC, web servers, SNMP, engineering | None |
| RT (RT_CLASS_1) | Layer-2 frames, EtherType `0x8892`, VLAN priority 6 | Cyclic IO data, high-priority alarms | Prioritized, no hardware synchronization |
| IRT (RT_CLASS_3) | Layer-2, time-scheduled bandwidth reserved in hardware | Motion control, synchronized axes | Cycle times down to 31.25 µs with sub-microsecond jitter |
| TSN-based | IEEE 802.1 TSN mechanisms (time-aware shaping, preemption) | Convergence with standard switches | Depends on TSN configuration [Unverified: check product availability] |

PROFINET also defines **Conformance Classes**:

| Class | Scope |
| --- | --- |
| CC-A | Cyclic RT, acyclic services, alarms, basic diagnostics |
| CC-B | CC-A plus SNMP, LLDP topology detection, extended diagnostics |
| CC-C | CC-B plus IRT hardware support and synchronization |
| CC-D | TSN-based extension [Unverified: verify against the current specification] |

#### Ethernet Frame Types

| Protocol | EtherType | Identification |
| --- | --- | --- |
| PROFINET RT, DCP, alarms, PTCP | `0x8892` | FrameID after the EtherType |
| LLDP | `0x88CC` | Multicast `01:80:C2:00:00:0E` |
| MRP | `0x88E3` | Ring redundancy control frames |
| VLAN | `0x8100` | Priority tagging (RT uses priority 6) |

Selected FrameID values:

| FrameID | Meaning |
| --- | --- |
| `0xC000`–`0xFBFF` | Cyclic RT (RT_CLASS_1) |
| `0xFC01` | High-priority alarm |
| `0xFE01` | Low-priority alarm |
| `0xFEFC` / `0xFEFD` | DCP Hello / DCP Get or Set |
| `0xFEFE` / `0xFEFF` | DCP Identify request / response |

Ranges for synchronized and IRT frames and for PTCP follow the specification. Take exact values from the standard when implementing [Unverified].

#### Cyclic RT Frame and Timing

A cyclic RT frame has this structure:

| Field | Size | Notes |
| --- | --- | --- |
| Destination / source MAC | 6 + 6 B | Unicast, or multicast for some configurations |
| VLAN tag | 4 B | Priority 6 for cyclic RT |
| EtherType | 2 B | `0x8892` |
| FrameID | 2 B | Selects the IO CR |
| IO data objects and IOPS | variable | Data of each submodule followed by its IOPS, then IOCS bytes |
| Cycle counter | 2 B | Counts in 31.25 µs units |
| Data status | 1 B | State, redundancy, data valid, provider state, problem indicator. A healthy running primary frame often shows `0x35` |
| Transfer status | 1 B | Usually 0 |
| FCS | 4 B | CRC-32 |

The IO data length (including status bytes) of one IO CR ranges from 40 to 1440 bytes, with padding to the Ethernet minimum.

The cycle counter reflects the sender's clock:

$$CC = \left\lfloor \frac{t}{31.25\,\mu s} \right\rfloor \bmod 2^{16}$$

**Send clock, reduction ratio, and update time**

$$T_{send} = 31.25\,\mu s \cdot SCF$$



$$T_{update} = T_{send} \cdot RR$$



$$T_{wd} = DHF \cdot T_{update}$$

where $SCF$ is the send clock factor, $RR$ the reduction ratio (a power of two for RT), and $DHF$ the DataHoldFactor. A consumer reports a fault after $DHF$ consecutive missing frames, and typical values start at 3.

**Example**

$SCF = 32$ gives a 1 ms send clock. With $RR = 8$, the update time is 8 ms, and with $DHF = 3$ the watchdog time is 24 ms. The slowest update time a device supports comes from the `MinDeviceInterval` in its GSDML (in units of 31.25 µs).

**Bandwidth estimate**

A frame carrying $D$ bytes of IO data (including IOPS and IOCS) occupies, on the wire:

$$L_{wire} = \max(64,\ 28 + D) + 20 \ \text{bytes}$$

where 20 bytes cover the preamble and inter-frame gap. For $N$ devices at link rate $R$, the load per direction on the controller port is:

$$U = \frac{N \cdot 8\,L_{wire}}{R \cdot T_{update}}$$

With $N = 50$, $D = 40$ bytes, $R = 100$ Mbit/s, $T_{update} = 4$ ms: $L_{wire} = 88$ bytes, so $U = 50 \cdot 704 / (10^{8} \cdot 0.004) \approx 8.8\%$ per direction. Remember that non-real-time traffic shares the same links. Engineering tools and **netload classes** express how much non-real-time load a device must tolerate [Unverified: classes and limits depend on specification version].

**Important**: RT frames are Layer-2 only. They do not cross routers, and RT communication between sub-networks needs a proxy or a higher-level protocol such as OPC UA.

#### IRT and TSN

IRT divides each send clock into phases that the engineering tool computes from the topology:

- A **red** (reserved) interval carries IRT frames on a pre-calculated schedule. Switch hardware forwards them at fixed times.
- A **green** (open) interval carries standard Ethernet and RT traffic.
- A transition interval prevents a long standard frame from running into the red phase [Unverified: terminology of the intermediate phase varies].

Time synchronization uses PTCP (Precision Transparent Clock Protocol) to keep all nodes within about a microsecond. IRT requires ASIC or FPGA support in each device and a known topology, and changing the topology usually means re-engineering and regenerating the schedule. PI is moving the same ideas onto IEEE 802.1 TSN so that standard switches and mixed traffic classes can coexist [Unverified: verify specification status and product availability].

#### Addressing and DCP

**DCP** (Discovery and basic Configuration Protocol) is a Layer-2 protocol (FrameID `0xFEFE`/`0xFEFF` for Identify, `0xFEFD` for Get and Set) that:

- Discovers devices (**Identify**) via multicast `01:0E:CF:00:00:00`.
- Reads and writes the **NameOfStation**, IP address, subnet mask, and gateway.
- Makes a device identify itself (signal or flash an LED).
- Resets a device to factory settings.

Device naming is the most common source of commissioning problems. The controller resolves the configured name to an IP address by DCP at startup. The name must:

- Use lowercase letters, digits, hyphens, and dots, with labels separated by dots.
- Keep each label to 63 characters at most and the whole name to 240 characters.
- Not start or end a label with a hyphen.
- Not look like an IPv4 address (`1.2.3.4`).
- Not start with the reserved `port-xyz` pattern (three digits).

#### Startup Sequence

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify (multicast)
    D-->>C: DCP Identify response (name, IP, vendor and device ID)
    C->>D: DCP Set (name or IP, only if missing or wrong)
    C->>D: ARP / IP check
    C->>D: RPC Connect request (AR, IO CR, Alarm CR, expected submodules)
    D-->>C: Connect response (accepted or rejected modules)
    C->>D: RPC Write (parameter records)
    C->>D: RPC Control PrmEnd
    D-->>C: Control response
    D->>C: RPC Control ApplicationReady
    C-->>D: Control response
    D->>C: Cyclic RT frames (inputs, IOPS good)
    C->>D: Cyclic RT frames (outputs, IOPS good)
```

Details:

- The DCE/RPC endpoint runs over UDP, with port 34964 as the commonly used default for the connection manager.
- The **ExpectedSubmoduleBlock** in the connect request lists the modules and submodules the controller configured. The device compares it with its real plug configuration and flags mismatches (wrong module, substitute, missing). A mismatch typically produces a diagnosis entry rather than a total failure.
- Cyclic frames start flowing around the connect phase, but both sides mark data bad (IOPS bad) until parameterization and ApplicationReady complete.
- On a watchdog fault or release, the AR is torn down and the sequence restarts. Devices apply their configured substitute values to outputs.

#### Acyclic Data and I&M

Acyclic access uses **Record Data** read and write services (RPC over UDP) addressed by API, slot, subslot, and **index**. Standard records include:

| Index | Content |
| --- | --- |
| `0xAFF0` | I&M0: vendor ID, order ID, serial number, hardware and software revision, revision counter, profile ID, I&M version and supported records |
| `0xAFF1`–`0xAFF4` | I&M1 to I&M4: tag function and location, installation date, descriptor, signature |
| `0x8000`+ | Diagnosis and channel records (ranges defined per specification) |
| Profile or vendor ranges | PROFIdrive parameter access, device parameters |

I&M records give every device a machine-readable identity for asset management and plant documentation.

#### Alarms and Diagnostics

Alarms are sent on the Alarm CR with an acknowledgement protocol. Types include:

- **Diagnosis** (appears or disappears), **Process**, **Pull** and **Plug** (module removed or inserted), **Plug wrong submodule**, **Return of submodule**, **Update**, **Status**, and **Upload and Retrieval**.

Diagnosis data is structured as channel diagnosis (channel number, `ChannelErrorType`, direction, accumulative flag), extended channel diagnosis, and manufacturer-specific diagnosis. A running diagnosis list is available through record read, and any change triggers a diagnosis alarm. For robotics, this means a joint drive can report an overtemperature channel error to the PLC while the robot controller continues its motion program.

#### Topology, LLDP, and SNMP

- Devices exchange **LLDP** frames on every port. Each port knows its neighbor's name and port ID. This provides **topology detection** and enables **device replacement without an engineering tool**: a new device with factory settings gets its name from the controller because its neighbors identify its position (the feature must be supported and enabled).
- **SNMP** exposes interface counters, LLDP data, and device information to network management tools (required from CC-B).
- Supported topologies are line, star, tree, and ring (with MRP). A line topology is common inside machines and robot arms because every device has an integrated two-port switch.

#### Redundancy

| Mechanism | Description | Recovery |
| --- | --- | --- |
| **MRP** (IEC 62439-2) | Ring with one Media Redundancy Manager that blocks one port and unblocks it after a failure | Configurable profiles on the order of 500, 200, 30, or 10 ms [Unverified: check device support] |
| **MRPD** | IRT frames are duplicated and sent in both ring directions | Zero (bumpless) |
| **System redundancy (S2, R1, R2)** | Redundant controllers hold parallel ARs to the same device (S2) or devices connect through redundant networks (R1, R2) | Bumpless controller switchover |
| **Fast Start-Up (FSU)** | A device starts and connects much faster than a regular device | Start-up in well under a second is possible [Unverified: depends on device] |

#### Robotics-Oriented Features

- **Fast Start-Up** and **dynamic reconfiguration** allow **tool changers** to exchange end effectors during a cycle. A tool with an FSU-capable PROFINET device (gripper, screwdriver, sensor hub) reconnects quickly after the change. Plan the topology so the changer port is an isolated line end or use a **tool-changer PROFINET interface** designed for this purpose.
- **Shared Device** lets several IO-Controllers access different submodules of the same device (for example a robot controller and a safety PLC sharing one I/O block). **Shared Input** lets several controllers read the same input submodule.
- **PROFIsafe** transports safe I/O (emergency stop, light curtains, safe torque off) over the same cable.
- **PROFIenergy** switches parts of a plant to energy-saving states during pauses.
- Most industrial robot controllers can act as an **IO-Device**, an **IO-Controller**, or both through optional modules. Which role fits depends on who owns the cell logic.

#### Application Profiles

**PROFIdrive** standardizes drive communication on PROFIBUS and PROFINET. **Standard telegram 1** (speed control) carries 2 words each way:

| Direction | Word 1 | Word 2 |
| --- | --- | --- |
| Controller to drive | STW1 (control word) | NSOLL_A (speed setpoint, 16 bit, `0x4000` = 100 percent of the reference speed) |
| Drive to controller | ZSW1 (status word) | NIST_A (actual speed, same normalization) |

Larger telegrams (for example telegram 3 for speed control with position encoder, telegram 5 with dynamic servo control, and vendor-specific 1xx telegrams) add encoder values and torque limits.

The common bit pattern for the drive state machine is: `0x047E` prepares the drive (all enables set, ON bit clear), and `0x047F` switches it on. A rising edge on bit 7 acknowledges a fault. Verify the details against the drive manual, because the PROFIdrive telegram layout is standardized but bit use differs by vendor [Unverified].

**PROFIsafe** uses the black channel principle. The safety layer adds a consecutive number, a CRC, a watchdog time, and source and destination addresses to safety data, and detects corruption, loss, delay, repetition, insertion, and reordering in the endpoints. Certification (for example SIL 3 or PL e) applies to the safety devices and the complete safety function, never to the network components alone.

#### GSDML

A **GSDML** file describes a device type. The key elements are:

| Element | Content |
| --- | --- |
| `DeviceIdentity` | `VendorID`, `DeviceID`, vendor name |
| `DeviceAccessPointItem` | The DAP: `ModuleIdentNumber`, `MinDeviceInterval` (units of 31.25 µs), `DNS_CompatibleName`, supported features, `IOConfigData` (maximum lengths), usable modules and slots |
| `SystemDefinedSubmoduleList` | Interface and port submodules (`InterfaceSubmoduleItem`, `PortSubmoduleItem`) with supported RT classes and protocols |
| `ModuleList` | Pluggable modules with `ModuleIdentNumber`, containing virtual submodules with `IOData` (input and output lengths, consistency) |
| `ParameterRecordDataItem` | Parameters written at startup, with indexes and default values |
| `ExternalTextList` | Localized texts |

Trimmed excerpt (illustrative, not schema-complete):

```xml
<DeviceIdentity VendorID="0x0000" DeviceID="0x0001">
  <InfoText TextId="T_Info"/>
  <VendorName Value="Example Robotics"/>
</DeviceIdentity>
<DeviceAccessPointItem ID="DAP1" ModuleIdentNumber="0x00000001"
    MinDeviceInterval="32" DNS_CompatibleName="ex-io"
    PhysicalSlots="0..4" FixedInSlots="0">
  <IOConfigData MaxInputLength="64" MaxOutputLength="64"/>
  <UseableModules>
    <ModuleItemRef ModuleItemTarget="MOD_DI8" AllowedInSlots="1..4"/>
  </UseableModules>
</DeviceAccessPointItem>
<ModuleItem ID="MOD_DI8" ModuleIdentNumber="0x00000010">
  <VirtualSubmoduleList>
    <VirtualSubmoduleItem ID="MOD_DI8_V" SubmoduleIdentNumber="0x00000011">
      <IOData><Input><DataItem DataType="Unsigned8" TextId="T_DI"/></Input></IOData>
    </VirtualSubmoduleItem>
  </VirtualSubmoduleList>
</ModuleItem>
```

Generate and validate GSDML files with the PI tooling and schema, and keep module and submodule identifiers stable across firmware versions.

#### Example: DCP Discovery

The following Python scanner sends a DCP Identify-All frame on a Linux interface and decodes the responses. It needs root or `CAP_NET_RAW` because it uses an `AF_PACKET` raw socket.

```python
import socket
import struct
import time

ETH_P_PN = 0x8892
DCP_MCAST = bytes.fromhex("010ecf000000")
FID_IDENT_REQ, FID_IDENT_RSP = 0xFEFE, 0xFEFF


def get_mac(ifname: str) -> bytes:
    with open(f"/sys/class/net/{ifname}/address") as f:
        return bytes.fromhex(f.read().strip().replace(":", ""))


def build_identify_all(src_mac: bytes, xid: int) -> bytes:
    block = struct.pack("!BBH", 0xFF, 0xFF, 0)            # option ALL, suboption ALL
    pdu = struct.pack("!HBBIHH", FID_IDENT_REQ, 5, 0, xid, 1, len(block)) + block
    frame = DCP_MCAST + src_mac + struct.pack("!H", ETH_P_PN) + pdu
    return frame.ljust(60, b"\x00")                       # Ethernet minimum (without FCS)


def parse_identify_response(frame: bytes, xid: int):
    if len(frame) < 26:
        return None
    off = 14
    ethertype = struct.unpack_from("!H", frame, 12)[0]
    if ethertype == 0x8100:                               # VLAN tag present
        ethertype = struct.unpack_from("!H", frame, 16)[0]
        off = 18
    if ethertype != ETH_P_PN:
        return None
    fid, sid, stype, rxid, _delay, dlen = struct.unpack_from("!HBBIHH", frame, off)
    if fid != FID_IDENT_RSP or sid != 5 or stype != 1 or rxid != xid:
        return None
    info = {"mac": frame[6:12].hex(":")}
    pos = off + 12
    end = min(pos + dlen, len(frame))
    while pos + 4 <= end:
        opt, sub, blen = struct.unpack_from("!BBH", frame, pos)
        body = frame[pos + 4: pos + 4 + blen]
        if (opt, sub) == (2, 1):                          # type of station
            info["type"] = body[2:].decode("ascii", "replace")
        elif (opt, sub) == (2, 2):                        # NameOfStation
            info["name"] = body[2:].decode("ascii", "replace")
        elif (opt, sub) == (2, 3) and len(body) >= 6:     # vendor and device ID
            info["vendor_id"], info["device_id"] = struct.unpack_from("!HH", body, 2)
        elif (opt, sub) == (1, 2) and len(body) >= 14:    # IP parameters
            info["ip"] = socket.inet_ntoa(body[2:6])
            info["mask"] = socket.inet_ntoa(body[6:10])
            info["gateway"] = socket.inet_ntoa(body[10:14])
        pos += 4 + blen + (blen & 1)                      # blocks are padded to even length
    return info


def scan(ifname: str, window: float = 3.0) -> dict:
    xid = int(time.time()) & 0xFFFFFFFF
    s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(ETH_P_PN))
    s.bind((ifname, 0))
    s.settimeout(0.2)
    s.send(build_identify_all(get_mac(ifname), xid))
    found = {}
    deadline = time.monotonic() + window
    while time.monotonic() < deadline:
        try:
            frame = s.recv(1600)
        except socket.timeout:
            continue
        info = parse_identify_response(frame, xid)
        if info:
            found[info["mac"]] = info
    s.close()
    return found


def _fake_response(xid: int, name: bytes = b"robot-io-1") -> bytes:
    name_blk = struct.pack("!BBH", 2, 2, 2 + len(name)) + b"\x00\x00" + name
    if len(name) % 2:
        name_blk += b"\x00"
    ip_blk = (struct.pack("!BBH", 1, 2, 14) + b"\x00\x01"
              + bytes([192, 168, 0, 10, 255, 255, 255, 0, 192, 168, 0, 1]))
    blocks = name_blk + ip_blk
    pdu = struct.pack("!HBBIHH", FID_IDENT_RSP, 5, 1, xid, 0, len(blocks)) + blocks
    return bytes(6) + bytes.fromhex("aabbccddeeff") + struct.pack("!H", ETH_P_PN) + pdu


def test_parse_identify_response():
    info = parse_identify_response(_fake_response(0x1234), 0x1234)
    assert info["name"] == "robot-io-1"
    assert info["ip"] == "192.168.0.10"
    assert info["mac"] == "aa:bb:cc:dd:ee:ff"


def test_wrong_xid_is_ignored():
    assert parse_identify_response(_fake_response(1), 2) is None


if __name__ == "__main__":
    import sys
    for dev in scan(sys.argv[1]).values():
        print(dev)
```

**Output** (example, depends on the network):

```plaintext
{'mac': 'aa:bb:cc:dd:ee:ff', 'name': 'robot-io-1', 'ip': '192.168.0.10', 'mask': '255.255.255.0', 'gateway': '192.168.0.1'}
```

Wireshark with the `pn_dcp` filter shows the same exchange. The DCP Set service can change names and IP addresses without authentication, so run scans and changes only on networks you are authorized to manage.

#### Example: PROFIdrive Telegram 1

```python
import struct

STW1_ON            = 1 << 0
STW1_NO_OFF2       = 1 << 1
STW1_NO_OFF3       = 1 << 2
STW1_ENABLE_OP     = 1 << 3
STW1_ENABLE_RFG    = 1 << 4
STW1_UNFREEZE_RFG  = 1 << 5
STW1_ENABLE_SP     = 1 << 6
STW1_FAULT_ACK     = 1 << 7
STW1_CTRL_BY_PLC   = 1 << 10

STW1_READY = (STW1_NO_OFF2 | STW1_NO_OFF3 | STW1_ENABLE_OP | STW1_ENABLE_RFG
| STW1_UNFREEZE_RFG | STW1_ENABLE_SP | STW1_CTRL_BY_PLC)   # 0x047E
STW1_RUN = STW1_READY | STW1_ON                                          # 0x047F
N_REF_100 = 0x4000                                                       # 100 percent

ZSW1_BITS = {0: "ready_to_switch_on", 1: "ready_to_operate", 2: "operation_enabled",
             3: "fault", 4: "no_coast_stop", 5: "no_quick_stop",
             6: "switch_on_inhibited", 7: "warning", 8: "speed_in_tolerance",
             9: "control_requested", 10: "setpoint_reached"}


def pack_outputs(stw1: int, speed_percent: float) -> bytes:
    nsoll = max(-32768, min(32767, round(speed_percent / 100.0 * N_REF_100)))
    return struct.pack("!Hh", stw1, nsoll)        # PROFINET cyclic words are big-endian


def unpack_inputs(data: bytes):
    zsw1, nist = struct.unpack("!Hh", data[:4])
    flags = {name for bit, name in ZSW1_BITS.items() if zsw1 & (1 << bit)}
    return flags, nist / N_REF_100 * 100.0


def test_roundtrip():
    assert STW1_READY == 0x047E and STW1_RUN == 0x047F
    assert pack_outputs(STW1_RUN, 50.0) == bytes.fromhex("047f2000")
    flags, speed = unpack_inputs(bytes.fromhex("0237" "2000"))
    assert "operation_enabled" in flags and abs(speed - 50.0) < 0.01
```

The code reflects the common telegram 1 convention. Confirm bit meanings, scaling, and byte order in the drive's documentation before use [Unverified: vendor behavior differs].

#### Device-Side Implementation

Building a PROFINET IO-Device usually means one of:

- **A communication module or chip** (for example Hilscher netX, HMS Anybus, or an ERTEC-class ASIC) with a host interface to the application.
- **A licensed software stack** on an embedded Linux or RTOS target (vendors such as port, Softing, and others).
- **An open-source stack** such as rt-labs **p-net**, which supports PROFINET RT device functionality on Linux and several RTOSes [Unverified: check current license terms, supported conformance class, and certification status].

Structural outline when using a callback-driven stack like p-net. Function and field names differ between versions, so treat this as a template:

```c
#include <pnal.h>
#include <pnet_api.h>

static uint8_t outputs[8];   /* data received from the controller */
static uint8_t inputs[8];    /* data sent to the controller */

static int exp_module_ind(pnet_t *net, void *arg, uint32_t api,
                          uint16_t slot, uint32_t module_ident)
{
    return pnet_plug_module(net, api, slot, module_ident);   /* accept expected module */
}

static int exp_submodule_ind(pnet_t *net, void *arg, uint32_t api, uint16_t slot,
                             uint16_t subslot, uint32_t module_ident,
                             uint32_t submodule_ident,
                             const pnet_data_cfg_t *exp_data)
{
    /* Plug the submodule matching the expected one. Reject if the layout differs. */
    return pnet_plug_submodule(net, api, slot, subslot, module_ident,
                               submodule_ident, exp_data->data_dir,
                               exp_data->insize, exp_data->outsize);
}

static int connect_ind(pnet_t *net, void *arg, uint32_t arep, pnet_result_t *res)
{
    return 0;                                                 /* accept the AR */
}

/* Configuration at startup (abridged) */
void app_init(void)
{
    pnet_cfg_t cfg = {0};
    cfg.exp_module_cb    = exp_module_ind;
    cfg.exp_submodule_cb = exp_submodule_ind;
    cfg.connect_cb       = connect_ind;
    cfg.tick_us          = 1000;                              /* periodic handler interval */
    cfg.min_device_interval = 32;                             /* 1 ms, matches the GSDML */
    /* set station name, IM0 data, device and vendor IDs, LLDP and port settings */
    pnet_t *net = pnet_init(&cfg);
    (void)net;
}

/* Called every tick_us from a real-time-ish task */
void app_cycle(pnet_t *net)
{
    bool new_data;
    uint8_t iops;
    uint16_t size = sizeof(outputs);
    pnet_output_get_data_and_iops(net, 0, 1, 1, &new_data, outputs, &size, &iops);
    /* ... run application logic ... */
    pnet_input_set_data_and_iops(net, 0, 2, 1, inputs, sizeof(inputs), 0x80);
    pnet_handle_periodic(net);
}
```

For robotics, a common bridge pattern places a Linux PROFINET device stack beside the robot software and exchanges data through shared memory or a lock-free ring buffer:

```mermaid
flowchart LR
    ROS["ROS 2 nodes<br/>motion, perception"] <--> SHM["Shared memory<br/>lock-free ring buffer"]
    SHM <--> PN["PROFINET IO-Device stack<br/>(for example p-net)"]
    PN <-->|"PROFINET RT"| PLC["Cell PLC<br/>IO-Controller"]
    PLC <-->|"PROFIsafe"| SAFE["Safety I/O and E-stop"]
    PLC <--> IO["Cell I/O, conveyors, tool changer"]
```

Keep the process image in a defined layout with fixed byte order and versioning, and let the PLC own safety functions. The ROS 2 side must never be the only path to an emergency stop.

---

### Comparison and Migration

| Criterion | PROFIBUS DP | PROFINET IO |
| --- | --- | --- |
| Physical layer | RS-485, up to 12 Mbit/s | Ethernet 100 Mbit/s and 1 Gbit/s, fiber, wireless |
| Topology | Bus with repeaters, stubs limited | Line, star, tree, ring |
| Device count | 126 addresses, 32 per segment | Limited by network design and controller capacity |
| Data per device | Up to 244 bytes in and out | Up to 1440 bytes per IO CR |
| Typical cycle times | About 1 ms to tens of ms | 1 ms to hundreds of ms for RT, 31.25 µs and up for IRT |
| Addressing | Station address (0–125, set by switch or tool) | NameOfStation plus IP, assigned by DCP |
| Device description | GSD | GSDML |
| Diagnostics | Standard and extended diagnostics, alarms (DP-V1) | Channel diagnosis, alarms, SNMP and LLDP topology |
| Acyclic access | DP-V1 MS1 and MS2 | Record data read and write over RPC |
| Coexistence with IT traffic | None | Shares the cable with TCP/IP |
| Time synchronization | DP-V2 clock sync | PTCP (IRT), gPTP in TSN profiles |

**Migration paths**

- **Proxy or gateway**: a PROFINET IO-Device that acts as a master for a downstream PROFIBUS DP segment (often called an IE/PB link or PROFINET proxy). The PROFINET controller sees PROFIBUS slaves as modules behind the proxy.

```mermaid
flowchart LR
    PLC["IO-Controller"] -->|"PROFINET RT"| SW["Managed switch"]
    SW --> PX["PROFINET to PROFIBUS proxy"]
    PX -->|"PROFIBUS DP"| S1["DP slave 3"]
    PX --> S2["DP slave 4"]
    SW --> D1["Native PROFINET IO-Device"]
```

- **Controller replacement**: replace the master and re-engineer devices as PROFINET IO-Devices. GSD module structures often map to GSDML modules, but cyclic data layouts, parameters, and diagnostics must be verified.
- **Process automation**: PROFIBUS PA segments can be replaced by **PROFINET over Ethernet-APL** (10BASE-T1L based, with power and intrinsic safety) as devices become available.

Typical migration risks are timing differences, parameter handling, different diagnostic models, and device naming at replacement time.

---

### Software Engineering Practices

#### Validate Description Files and Names in CI

The following script checks structural properties of a GSDML (unique identifiers, required attributes) and validates station names against the naming rules. It complements, and does not replace, schema validation with the PI tools.

```python
import re
import sys
import xml.etree.ElementTree as ET

LABEL = re.compile(r"^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$")


def valid_station_name(name: str) -> bool:
    if not name or len(name) > 240:
        return False
    if not all(LABEL.match(label) for label in name.split(".")):
        return False
    if re.fullmatch(r"\d+(\.\d+){3}", name):                   # looks like an IPv4 address
        return False
    if re.match(r"^port-\d{3}(-\d{5})?(\.|$)", name):           # reserved port-xyz pattern
        return False
    return True


def local(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def find_all(root, name):
    return [e for e in root.iter() if local(e.tag) == name]


def check_gsdml(path: str) -> list[str]:
    root = ET.parse(path).getroot()
    problems: list[str] = []
    idents = find_all(root, "DeviceIdentity")
    if len(idents) != 1:
        problems.append("expected exactly one DeviceIdentity")
    else:
        for attr in ("VendorID", "DeviceID"):
            if idents[0].get(attr) is None:
                problems.append(f"DeviceIdentity: missing {attr}")
    seen: dict[int, str] = {}
    daps = find_all(root, "DeviceAccessPointItem")
    for item in daps + find_all(root, "ModuleItem"):
        item_id, ident = item.get("ID"), item.get("ModuleIdentNumber")
        if ident is None:
            problems.append(f"{item_id}: missing ModuleIdentNumber")
            continue
        key = int(ident, 0)
        if key in seen and seen[key] != item_id:
            problems.append(f"ModuleIdentNumber {ident} used by {seen[key]} and {item_id}")
        seen[key] = item_id
    for dap in daps:
        interval = int(dap.get("MinDeviceInterval", "0"))
        if interval <= 0:
            problems.append(f"{dap.get('ID')}: MinDeviceInterval missing or zero")
        else:
            print(f"{dap.get('ID')}: min device interval {interval * 31.25:.2f} us")
        name = dap.get("DNS_CompatibleName")
        if name is not None and not valid_station_name(name):
            problems.append(f"{dap.get('ID')}: invalid DNS_CompatibleName {name!r}")
    return problems


def test_station_names():
    assert valid_station_name("robot-io-1")
    assert valid_station_name("cell1.robot.io-2")
    assert not valid_station_name("Robot_IO")           # uppercase and underscore
    assert not valid_station_name("-bad")
    assert not valid_station_name("192.168.0.10")
    assert not valid_station_name("port-001")
    assert not valid_station_name("a" * 64)


if __name__ == "__main__":
    issues = check_gsdml(sys.argv[1])
    for issue in issues:
        print("ERROR:", issue)
    sys.exit(1 if issues else 0)
```

#### Recommended Practices

- **Treat configuration as code**: GSD or GSDML files, hardware configurations, station names, IP plans, and parameter records belong under version control. Pin each to the firmware version it was validated against.
- **Name devices systematically**: derive station names from position or function (`cell2-robot1-io`) and keep a name-to-device table. Document the naming convention, because name mismatches are the most common PROFINET startup failure.
- **Separate cyclic and acyclic paths**: never block the control task on record reads or parameter writes. Queue acyclic requests and process them with lower priority.
- **Evaluate IOPS and status bytes**: a value with IOPS bad or a PA status byte "bad" is not valid data, even when its bytes look normal.
- **Define the failure behavior**: set watchdog and DataHoldFactor values deliberately, define substitute values for outputs, and test what each device does on cable pull, controller stop, and power cycle.
- **Simulate**: unit-test frame parsers, process image mappings, and state handling against recorded or synthetic frames. Use hardware-in-the-loop tests with real devices for timing, and fault-injection tests for cable breaks and ring recovery.
- **Log health metrics**: AR state, diagnosis counts, cycle statistics (missed frames), port error counters, and LLDP neighbor changes, which provide early warning of cabling and load problems.
- **Plan device replacement**: enable topology-based naming or document the manual procedure (DCP name assignment) so a technician can replace a device without the full engineering project.
- **Use mirror ports or TAPs** to capture traffic in Wireshark (`pn_dcp`, `pn_io`, `pn_rt` dissectors for PROFINET). For PROFIBUS, use a bus monitor or analyzer, because a PC cannot capture RS-485 traffic without an adapter.

---

### Security

- PROFIBUS has no authentication or encryption. Physical access to the cable allows reading and writing process data.
- PROFINET RT and DCP are unauthenticated by default. DCP can rename or re-address devices, and RPC services can write parameters, so unauthorized network access is a real risk.
- PI defines **PROFINET Security Classes** with increasing protection for the network and the device, but support depends on the device and specification version [Unverified: verify availability for your products].
- Apply the **IEC 62443** approach: segment the control network into zones, connect zones through firewalled conduits, place an industrial DMZ between control and IT, and use managed switches with port security.
- Do not route PROFINET RT between zones. Use OPC UA, MQTT, or similar protocols with their own security at the zone boundary.
- Disable unused services (web servers, SNMP write access, unused ports), restrict engineering access, change default credentials, and keep an asset inventory with firmware versions.

---

### Troubleshooting

| Symptom | Protocol | Likely Causes | Checks |
| --- | --- | --- | --- |
| Slave not found or intermittent | PROFIBUS | Swapped A and B, missing or extra termination, wrong baud rate, duplicate address, damaged connector | Check wiring polarity, terminators at both segment ends only, address uniqueness, baud rate on all stations |
| Slave stays in parameterization (SF/BF LEDs) | PROFIBUS | Ident_Number mismatch, wrong GSD, Set_Prm rejected, configuration mismatch (`Chk_Cfg`) | Compare Ident_Number, GSD revision, and module order with the actual device |
| Errors rise with baud rate | PROFIBUS | Stubs, cable too long for the rate, poor connector or shield, EMC | Lower the baud rate for diagnosis, shorten stubs, inspect shielding and grounding |
| Cycle time longer than expected | PROFIBUS | Many slaves, large data, low baud rate, slow slave $T_{SDR}$, acyclic traffic | Recalculate bus parameters, review per-slave exchange time, reduce data or split segments |
| Device not found in network scan | PROFINET | Wrong VLAN, switch filtering multicast, device in a different broadcast domain | Check VLANs and switch configuration, scan with DCP from the same segment |
| Controller reports wrong or missing name | PROFINET | NameOfStation does not match the project, name typo or case, name conflict | Read the name with DCP Identify, rename the device, check for duplicates |
| Connection rejected or module fault | PROFINET | Expected module differs from the plugged module, GSDML version mismatch, wrong `ModuleIdentNumber` | Compare the Connect request with the actual configuration, read diagnosis |
| AR drops periodically | PROFINET | Network congestion, DataHoldFactor too low, link flaps, duplex mismatch, unmanaged switch multicast flooding | Check port counters and link LEDs, raise the update time or DHF, verify switch settings |
| IRT or sync errors | PROFINET | Topology differs from the engineered one, cable swapped between ports, unsupported device in the sync domain | Compare LLDP neighbors with the engineered topology, check port assignment |
| Device replacement not configured automatically | PROFINET | Topology-based naming disabled, wrong neighbor port, device not at factory state | Reset the device to factory settings, verify LLDP neighbors and port numbering |
| Values look valid but are stale | Both | IOPS or status ignored, controller in STOP, substitute values active | Check IOPS, DataStatus (provider state), and PA status bytes |
| Drive does not enable | Both (PROFIdrive) | Wrong STW1 sequence, missing enable bits, fault not acknowledged with an edge | Follow the state sequence (ready word, then run word), acknowledge faults with a rising edge |

**Key Points**

- PROFIBUS DP polls slaves with SD2 telegrams, relies on correctly terminated RS-485 and a bus-parameter set computed from GSD data, and has cycle times that follow from the baud rate and the slave count.
- PROFINET IO builds on Ethernet: DCP for discovery and naming, DCE/RPC for connection setup and acyclic data, Layer-2 RT frames for cyclic data, and optional IRT or TSN for tight synchronization.
- Both use description files (GSD, GSDML), application profiles (PROFIdrive, PROFIsafe), and diagnostics, which keeps engineering concepts transferable between them.
- Most field problems come from basic causes: cabling and termination on PROFIBUS, naming, topology, and configuration mismatch on PROFINET.
- Migration is usually staged, with a proxy for existing PROFIBUS segments and PROFINET for new equipment.
- Security needs to be designed in, since neither protocol authenticates peers by default.

**Conclusion**

PROFIBUS established a vendor-neutral, profile-based fieldbus for factory and process automation and remains common in installed plants. PROFINET carries the same engineering concepts onto standard Ethernet, adding larger data volumes, network-wide diagnostics, flexible topologies, and a path to synchronized motion and TSN. Engineers working on robotic and automated systems should know both: PROFIBUS for maintaining and migrating legacy cells, and PROFINET for new designs, including startup behavior, naming, timing parameters, redundancy, and safety. Treating description files, names, and parameters as versioned and tested artifacts, and testing failure behavior on real hardware, is what makes either network dependable in production.

**Related Topics**

- PROFIBUS bus parameter calculation and segment design (repeaters, spur lines, termination)
- PROFIBUS DP-V1 and DP-V2 services (acyclic access, isochronous mode, slave-to-slave communication)
- PROFIBUS PA, FISCO, and Ethernet-APL for process automation
- PROFINET IRT scheduling, PTCP, and TSN-based PROFINET
- PROFINET device development with GSDML, conformance testing, and PI certification
- PROFINET diagnostics (channel diagnosis, alarms, SNMP and LLDP)
- PROFINET security classes and IEC 62443 zone and conduit design
- PROFIsafe design and safety function validation
- PROFIdrive telegrams and drive state machines for robot axes
- MRP ring redundancy, MRPD, and PROFINET system redundancy
- Fast Start-Up and tool changer integration for robot cells
- Gateways between PROFINET, EtherCAT, and OPC UA in mixed-protocol plants