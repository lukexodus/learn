## IO-Link Data Types (Process, Service, Event, Parameter Data)


IO-Link is the point-to-point serial communication standard for sensors and actuators, standardized as IEC 61131-9 (SDCI, Single-drop Digital Communication Interface). A single 3-wire connection (L+, L-, C/Q) carries four categories of data between an IO-Link Master port and one IO-Link Device: **Process Data**, **Parameter Data**, **Service Data** and **Event Data**. The categories differ in timing (cyclic or acyclic), initiator (Master or Device), payload size and the logical channel used. This reference covers the frame mechanics that carry them, their encodings, and how to design and debug them.

> Behavior described here follows the IO-Link Interface and System Specification (V1.1.x). It may vary by specification version (V1.0 vs. V1.1/V1.1.3), Master implementation and Device firmware. Always confirm against the Device's IODD and the Master manual.

---

### Overview and Terminology

| Industry term | Formal specification term | Logical channel | Timing | Initiator |
| --- | --- | --- | --- | --- |
| Process Data (PD) | Process Data (with Value Status) | Process channel | Cyclic, every M-sequence | Master (cycle), both directions |
| Parameter Data | Device Data (parameters, commands) | Page channel and ISDU channel | Acyclic, on request | Master |
| Service Data | On-request Data transported by ISDU / Application Layer services (`AL_Read`, `AL_Write`) | ISDU channel (and Page channel) | Acyclic, on request | Master |
| Event Data | Event Data (diagnosis) | Diagnosis channel plus the Event flag | Device raises flag, Master fetches | Device (signals), Master (reads) |

**Terminology note:** The specification defines *Process Data*, *Value Status*, *Device Data* (parameters and commands) and *Event Data*. It calls all non-cyclic traffic *On-request Data (OD)*. "Service Data" is vendor and integrator vocabulary for the acyclic request/response service channel (the ISDU mechanism) that transports parameter data. This document uses **Service Data** for the transport, framing and services, and **Parameter Data** for the payload objects (Index/Subindex addressed).

**Key Points**

- Process Data is cyclic, small (up to 32 octets per direction) and time-critical.
- Parameter, Service and Event Data are all On-request Data (OD), piggybacked on the cyclic frames in the OD field, so they never disturb the Process Data cycle.
- The 2-bit **communication channel** field in the Master Command byte selects which data category a frame's OD field belongs to.

---

### Protocol Foundation: Frames, Channels and Timing

#### UART Framing and Transmission Rates

IO-Link uses UART frames of 11 bits: 1 start bit, 8 data bits, 1 even-parity bit and 1 stop bit. Three transmission rates are defined, and a Device supports exactly one:

| Mode | Baud rate | Bit time $T_{bit}$ | UART frame time (11 bits) |
| --- | --- | --- | --- |
| COM1 | 4.8 kbit/s | 208.3 µs | ≈ 2.29 ms |
| COM2 | 38.4 kbit/s | 26.04 µs | ≈ 286.5 µs |
| COM3 | 230.4 kbit/s | 4.34 µs | ≈ 47.7 µs |

$$T_{bit} = \frac{1}{f_{baud}}, \qquad T_{frame} = 11\,T_{bit}$$

#### M-sequence Structure

Communication is Master-driven. In each cycle the Master sends a message and the Device answers immediately. One request plus response is an **M-sequence**.



```
Master message : | MC | CKT | [OD (0..n)] | [PDout (0..32)] |
Device response: | [PDin (0..32)] | [OD (0..n)] | CKS |
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 430" width="820" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>IO-Link M-sequence and Communication Channels (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold">IO-Link M-sequence and Communication Channels (svg_diagram)</text>
<text x="10" y="72" font-weight="bold">Master message</text>
<rect x="150" y="50" width="80" height="34" fill="#dbe8fb" stroke="#333" />
<text x="190" y="72" text-anchor="middle">MC</text>
<rect x="230" y="50" width="80" height="34" fill="#dbe8fb" stroke="#333" />
<text x="270" y="72" text-anchor="middle">CKT</text>
<rect x="310" y="50" width="140" height="34" fill="#fde9c8" stroke="#333" />
<text x="380" y="72" text-anchor="middle">OD (0..n octets)</text>
<rect x="450" y="50" width="170" height="34" fill="#d5f0d8" stroke="#333" />
<text x="535" y="72" text-anchor="middle">PDout (0..32 octets)</text>
<text x="10" y="122" font-weight="bold">Device response</text>
<rect x="150" y="100" width="170" height="34" fill="#d5f0d8" stroke="#333" />
<text x="235" y="122" text-anchor="middle">PDin (0..32 octets)</text>
<rect x="320" y="100" width="140" height="34" fill="#fde9c8" stroke="#333" />
<text x="390" y="122" text-anchor="middle">OD (0..n octets)</text>
<rect x="460" y="100" width="90" height="34" fill="#dbe8fb" stroke="#333" />
<text x="505" y="122" text-anchor="middle">CKS</text>
<text x="150" y="156" font-style="italic" fill="#555">The Device response follows the Master message in time. Green = cyclic Process Data, orange = On-request Data.</text>
<text x="10" y="192" font-weight="bold">MC byte</text>
<rect x="150" y="174" width="60" height="30" fill="#eef" stroke="#333" />
<text x="180" y="193" text-anchor="middle">R/W (7)</text>
<rect x="210" y="174" width="120" height="30" fill="#fde9c8" stroke="#333" />
<text x="270" y="193" text-anchor="middle">Channel (6-5)</text>
<rect x="330" y="174" width="300" height="30" fill="#eef" stroke="#333" />
<text x="480" y="193" text-anchor="middle">Address (4-0)</text>
<text x="10" y="237" font-weight="bold">CKT byte</text>
<rect x="150" y="219" width="180" height="30" fill="#eef" stroke="#333" />
<text x="240" y="238" text-anchor="middle">M-sequence type (7-6)</text>
<rect x="330" y="219" width="300" height="30" fill="#eef" stroke="#333" />
<text x="480" y="238" text-anchor="middle">6-bit checksum (5-0)</text>
<text x="10" y="282" font-weight="bold">CKS byte</text>
<rect x="150" y="264" width="120" height="30" fill="#f9d6d6" stroke="#333" />
<text x="210" y="283" text-anchor="middle">Event flag (7)</text>
<rect x="270" y="264" width="120" height="30" fill="#d5f0d8" stroke="#333" />
<text x="330" y="283" text-anchor="middle">PD status (6)</text>
<rect x="390" y="264" width="240" height="30" fill="#eef" stroke="#333" />
<text x="510" y="283" text-anchor="middle">6-bit checksum (5-0)</text>
<text x="10" y="326" font-weight="bold">The MC channel field selects the data category:</text>
<rect x="10" y="338" width="190" height="80" fill="#d5f0d8" stroke="#333" />
<text x="105" y="360" text-anchor="middle" font-weight="bold">00 Process channel</text>
<text x="105" y="380" text-anchor="middle">Process Data (cyclic)</text>
<text x="105" y="398" text-anchor="middle">PDin / PDout</text>
<rect x="210" y="338" width="190" height="80" fill="#fde9c8" stroke="#333" />
<text x="305" y="360" text-anchor="middle" font-weight="bold">01 Page channel</text>
<text x="305" y="380" text-anchor="middle">Direct Parameter Page</text>
<text x="305" y="398" text-anchor="middle">Parameter Data</text>
<rect x="410" y="338" width="190" height="80" fill="#f9d6d6" stroke="#333" />
<text x="505" y="360" text-anchor="middle" font-weight="bold">10 Diagnosis channel</text>
<text x="505" y="380" text-anchor="middle">Event Data</text>
<text x="505" y="398" text-anchor="middle">StatusCode + event memory</text>
<rect x="610" y="338" width="190" height="80" fill="#e5dcf7" stroke="#333" />
<text x="705" y="360" text-anchor="middle" font-weight="bold">11 ISDU channel</text>
<text x="705" y="380" text-anchor="middle">Service Data (acyclic)</text>
<text x="705" y="398" text-anchor="middle">Parameters via Index/Subindex</text>
</svg>

#### Control Byte Layouts

**Master Command byte (MC)**

| Bits | Field | Coding |
| --- | --- | --- |
| 7 | R/W | 1 = read, 0 = write |
| 6–5 | Communication channel | 00 Process, 01 Page, 10 Diagnosis, 11 ISDU |
| 4–0 | Address | Byte offset in a Page or event memory; flow-control value for the ISDU channel |

**Checksum/type byte (CKT, Master to Device):** bits 7–6 carry the M-sequence type (0, 1 or 2) and bits 5–0 a 6-bit checksum.

**Checksum/status byte (CKS, Device to Master):** bit 7 is the **Event flag**, bit 6 is the **PD status** (0 = Process Data valid, 1 = invalid, the per-cycle *Value Status*) and bits 5–0 a 6-bit checksum.

The 6-bit checksum is derived by XOR-ing all message octets with a seed value (0x52 in the specification), then folding the resulting 8 bits into 6.

**Example: MC byte values**

| Purpose | R/W | Channel | Address | MC |
| --- | --- | --- | --- | --- |
| Read `MinCycleTime` (Page address 0x02) | 1 | 01 | 00010 | `0xA2` |
| Read event `StatusCode` (Diagnosis address 0x00) | 1 | 10 | 00000 | `0xC0` |
| Write `StatusCode` (event acknowledge) | 0 | 10 | 00000 | `0x40` |
| Start an ISDU request write (flow control START, 0x10) | 0 | 11 | 10000 | `0x70` |

#### M-sequence Types and OD Size

The M-sequence type in CKT (0, 1, 2, each with sub-variants such as 1_1, 1_2, 1_V, 2_1 to 2_V) determines whether Process Data is carried in the frame and how many OD octets accompany it. The OD size per cycle is fixed or variable depending on the variant. Type 0 is used during STARTUP; Preoperate and Operate use the type advertised in Direct Parameter Page 1 (`M-sequenceCapability`). OD octets per cycle are small (typically 1 or 2, up to 32 for variable types), so large acyclic transfers are **segmented across many cycles**.

#### Communication Phases

```mermaid
stateDiagram-v2
    [*] --> SIO
    SIO --> STARTUP: Wake-up request and COM negotiation
    STARTUP --> PREOPERATE: Direct Parameter Page 1 read and identity check
    PREOPERATE --> OPERATE: DeviceOperate master command
    OPERATE --> PREOPERATE: DevicePreoperate master command
    OPERATE --> STARTUP: Communication loss or restart
    STARTUP --> SIO: Negotiation failed
```

| Phase | Process Data | Parameter/Service Data | Event Data |
| --- | --- | --- | --- |
| STARTUP | Not exchanged | Direct Parameter Page 1/2 via Page channel | Supported, but rarely relevant |
| PREOPERATE | Not exchanged (invalid) | Full access (Page and ISDU), used for parameterization | Yes |
| OPERATE | Cyclic PDin/PDout | Full access, piggybacked in OD | Yes |

Master Commands written to Page address 0x00 drive the transitions. Commonly listed values are `0x5A` Fallback, `0x95` MasterIdent, `0x96` DeviceIdent, `0x97` DeviceStartup, `0x98` ProcessDataOutputOperate, `0x99` DeviceOperate and `0x9A` DevicePreoperate. Verify against the specification's Master Command table for your version.

#### Cycle Time Calculation

The minimum time of one M-sequence is the number of UART frames times the frame time, plus the Device response delay $t_A$ (a few bit times) and inter-frame gaps:

$$T_{MSEQ} \approx (N_{M} + N_{D})\,T_{frame} + t_{A} + t_{gaps}$$



$$T_{cycle} \ge T_{MSEQ}, \qquad f_{PD} = \frac{1}{T_{cycle}}$$

**Example**

A hypothetical COM3 message with 4 Master octets (MC, CKT, 2 octets PDout) and 4 Device octets (2 octets PDin, 1 OD octet, CKS):

$$T_{MSEQ} \approx 8 \times 47.7\,\mu s = 382\,\mu s \;(+\,t_A,\ t_{gaps})$$

This is consistent with the commonly cited cycle times of roughly 400 µs at COM3 for small Process Data. Larger PD or COM2 devices have proportionally longer cycles. The Device advertises its minimum in `MinCycleTime`, and the Master picks `MasterCycleTime` at or above it.

---

### Data Type Encoding

Process Data, Parameter Data and Event payloads all use the same basic IO-Link data types. Multi-octet values are transmitted **big-endian** (most significant octet first).

| Type | Size | Notes |
| --- | --- | --- |
| `BooleanT` | 1 bit (1 octet when standalone) | `0x00` false, `0x01` true |
| `UIntegerT` | 2 to 64 bits (commonly 8, 16, 32) | Unsigned, big-endian |
| `IntegerT` | 2 to 64 bits | Two's complement, big-endian |
| `Float32T` | 32 bits | IEEE 754 single precision |
| `StringT` | 1 to 232 octets | Fixed length, ASCII/UTF-8 |
| `OctetStringT` | 1 to 232 octets | Opaque bytes |
| `TimeT` | 64 bits | 32-bit seconds since 1970-01-01 plus 32-bit fraction |
| `TimeSpanT` | 64 bits | Signed, resolution 1/2^32 s |
| `ArrayT` | n × simple type | Elements addressed by Subindex 1..n |
| `RecordT` | Mixed | Fields located by Subindex and **bit offset** |

**Composite addressing rules**

- Subindex 0 addresses the *whole* record or array. Subindex 1..n addresses individual items.
- In a `RecordT`, each field has a `subindex` and a `bitOffset`. The bit offset is counted from the **least significant bit of the last octet** of the record (offset 0 = LSB). A 32-bit record therefore has the field at offset 16 occupying bits 31..16 (the first two octets on the wire).
- Bit-packed Process Data (booleans, small integers, status bits mixed with a measurement) is the norm for IO-Link sensors.

---

### Process Data

#### Characteristics

- **Cyclic**, exchanged in every OPERATE M-sequence, with deterministic timing set by `MasterCycleTime`.
- **PDin**: Device to Master (sensor values, switching states). **PDout**: Master to Device (actuator setpoints, control bits).
- Up to **32 octets per direction** in V1.1 (V1.0 Devices are limited to 2 octets, version-dependent).
- Consistent within a cycle. Lengths are fixed after STARTUP.
- Layout is not self-describing on the wire. It is defined only in the Device's **IODD** (`ProcessDataIn` / `ProcessDataOut`).

#### Length Announcement (Direct Parameter Page 1)

The Device announces PD lengths in Page 1, address `0x05` (`ProcessDataIn`) and `0x06` (`ProcessDataOut`):

| Bit | Field | Meaning |
| --- | --- | --- |
| 7 | BYTE | 0 = length in bits, 1 = length in octets |
| 6 | SIO | 1 = Device supports Standard IO (SIO) mode (`ProcessDataIn` only) |
| 5 | Reserved |  |
| 4–0 | LENGTH | If BYTE = 0: 1..16 bits. If BYTE = 1: values 2..31 mean 3..32 octets (LENGTH + 1) |

**Example:** `0x83` in `ProcessDataIn` has BYTE = 1 and LENGTH = 3, meaning 4 octets of PDin. `0x0D` has BYTE = 0, meaning 13 bits (SIO not supported).

#### Value Status

Each Device response carries the **PD status** bit in the CKS byte (0 = valid, 1 = invalid). The Device sets it invalid when the measurement is unreliable (for example, startup or sensor fault). The Master forwards this to the controller. Masters and fieldbus gateways typically expose a **Port Qualifier (PQI)** with flags such as *input data valid* and *Device communicating*. The PQI is Master/fieldbus specific and is not transmitted on the IO-Link wire.

#### Process Data Definition in the IODD

**Example**

```xml
<ProcessDataCollection>
  <ProcessData id="PD_Sensor">
    <ProcessDataIn id="PDI_Sensor" bitLength="32">
      <Datatype xsi:type="RecordT" bitLength="32">
        <RecordItem subindex="1" bitOffset="16">
          <SimpleDatatype xsi:type="IntegerT" bitLength="16"/>
          <Name textId="TN_Temperature"/>
        </RecordItem>
        <RecordItem subindex="2" bitOffset="1">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_OUT2"/>
        </RecordItem>
        <RecordItem subindex="3" bitOffset="0">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_OUT1"/>
        </RecordItem>
      </Datatype>
    </ProcessDataIn>
  </ProcessData>
</ProcessDataCollection>
```

This is an illustrative fragment. Real IODD files follow the IODD XML schema and include gradient/offset scaling and text collections.

#### Decoding Process Data

**Example**

```python
import struct

def decode_pdin(raw: bytes) -> dict:
    """Decode a hypothetical 4-octet PDin: Int16 temperature (0.1 degC) + 2 status bits."""
    (word,) = struct.unpack(">I", raw)        # IO-Link is big-endian
    meas = (word >> 16) & 0xFFFF              # bitOffset 16, 16 bits
    if meas & 0x8000:                         # sign extension for IntegerT
        meas -= 0x10000
    return {
        "temperature_c": meas * 0.1,          # gradient defined in the IODD
        "out1": bool(word & 0x1),             # bitOffset 0
        "out2": bool((word >> 1) & 0x1),      # bitOffset 1
    }

print(decode_pdin(bytes([0x00, 0xFA, 0x00, 0x01])))
```

**Output**



```
{'temperature_c': 25.0, 'out1': True, 'out2': False}
```

Many devices reserve specific measurement values (for example, values near the range limits) to signal *out of range* or *sensor error*. These are vendor-specific and documented in the IODD as single values.

---

### Parameter Data

Parameter Data configures a Device and reads its identity and state. It is accessed acyclically through two mechanisms:

1. **Direct Parameter Pages** (Page channel), 32 octets addressable at any time, including STARTUP.
2. **Index/Subindex objects** (ISDU channel), 16-bit Index and 8-bit Subindex, used mostly in PREOPERATE and OPERATE.

#### Direct Parameter Page 1 (Addresses 0x00 to 0x0F)

| Addr | Name | Access | Purpose |
| --- | --- | --- | --- |
| 0x00 | MasterCommand | W | Drives state transitions (Fallback, DeviceOperate, and so on) |
| 0x01 | MasterCycleTime | R/W | Cycle time selected by the Master |
| 0x02 | MinCycleTime | R | Shortest cycle the Device supports |
| 0x03 | M-sequenceCapability | R | ISDU support, supported M-sequence types |
| 0x04 | RevisionID | R/W | Protocol version, `0x11` = V1.1 |
| 0x05 | ProcessDataIn | R | PDin length descriptor |
| 0x06 | ProcessDataOut | R | PDout length descriptor |
| 0x07–0x08 | VendorID (MSB, LSB) | R | 16-bit vendor identifier |
| 0x09–0x0B | DeviceID (3 octets) | R | 24-bit device identifier |
| 0x0C–0x0E | Reserved |  |  |
| 0x0F | SystemCommand | W | Legacy system command location |

**Cycle-time coding** (`MinCycleTime`, `MasterCycleTime`): bits 7–6 select the time base and bits 5–0 the multiplier.

| Time base bits | Formula | Range |
| --- | --- | --- |
| 00 | 0.1 ms × multiplier | 0 to 6.3 ms |
| 01 | 6.4 ms + 0.4 ms × multiplier | 6.4 to 31.6 ms |
| 10 | 32.0 ms + 1.6 ms × multiplier | 32.0 to 132.8 ms |

**Direct Parameter Page 2** (addresses 0x10 to 0x1F) holds 16 octets of Device-specific parameters, accessible through the Page channel and as ISDU Index 1.

#### Index Address Space (ISDU)

| Index (hex) | Purpose |
| --- | --- |
| 0x0000 | Direct Parameter Page 1 |
| 0x0001 | Direct Parameter Page 2 |
| 0x0002 | System Command |
| 0x0003 | Data Storage Index |
| 0x000C | Device Access Locks |
| 0x000D | Profile Characteristic |
| 0x000E / 0x000F | PDInput / PDOutput Descriptor |
| 0x0010 | Vendor Name |
| 0x0011 | Vendor Text |
| 0x0012 | Product Name |
| 0x0013 | Product ID |
| 0x0014 | Product Text |
| 0x0015 | Serial Number |
| 0x0016 | Hardware Revision |
| 0x0017 | Firmware Revision |
| 0x0018 | Application Specific Tag |
| 0x0019 / 0x001A | Function Tag / Location Tag |
| 0x0024 | Device Status |
| 0x0025 | Detailed Device Status |
| 0x0028 / 0x0029 | Process Data Input / Output (readable via ISDU) |
| 0x0100–0x3FFF | Device-specific (application) parameters |
| 0x4000–0x4FFF | Profile-specific ("preferred index") parameters |

Ranges beyond these are reserved. Exact allocations of lesser-used indices depend on the specification version.

#### Access Rights and Object Model

- Each parameter has an access right: **ro** (read-only), **wo** (write-only) or **rw**.
- Subindex 0 accesses the full object. Sub-objects can be read or written individually (subject to the Device supporting it).
- The IODD lists each parameter's Index, Subindex, data type, value range, default, access right and UI text.

**Example: IODD variable definition**

```xml
<Variable id="V_SP1" index="256" accessRights="rw" defaultValue="500">
  <Datatype xsi:type="IntegerT" bitLength="16">
    <ValueRange lowerValue="0" upperValue="1000"/>
  </Datatype>
  <Name textId="TN_SP1"/>
</Variable>
```

This defines a switch point at Index 256 (`0x0100`), which the Device rejects with error `0x8030` if a written value is outside 0 to 1000.

#### Identification and Compatibility Checking

During STARTUP the Master reads `VendorID` and `DeviceID` (and optionally `SerialNumber`) and compares them to the configured expectation. The typical inspection levels are:

| Level | Check |
| --- | --- |
| `NO_CHECK` | Any Device accepted |
| `TYPE_COMP` | VendorID and DeviceID must match |
| `IDENTICAL` | VendorID, DeviceID and SerialNumber must match |

The `VendorID + DeviceID` pair also selects the correct **IODD** in engineering tools.

#### System Commands (Index 0x0002)

| Value | Command |
| --- | --- |
| 0x01 / 0x02 | ParamUploadStart / ParamUploadEnd |
| 0x03 / 0x04 | ParamDownloadStart / ParamDownloadEnd |
| 0x05 | ParamDownloadStore |
| 0x06 | ParamBreak |
| 0x80 | Device Reset |
| 0x81 | Application Reset |
| 0x82 | Restore Factory Settings |
| 0x83 | Back-to-Box |

**Block parameterization:** The Master issues `ParamDownloadStart` (0x03), writes the parameters, then `ParamDownloadEnd` (0x04). The Device performs a consistency check when the download ends and may reject the set with error `0x8041` (inconsistent parameter set). `ParamDownloadStore` (0x05) commits the set to non-volatile memory. This prevents the Device from operating on a half-written parameter set.

#### Data Storage

The **Data Storage** mechanism (V1.1) backs up the Device's parameter set in the Master (or upstream Parameter Server) so that a replacement Device is configured automatically without an engineering tool.

| Subindex | Name | Purpose |
| --- | --- | --- |
| 1 | DS_Command | Upload/download start, end, break |
| 2 | State_Property | Data Storage state |
| 3 | Data_Storage_Size | Size of the stored parameter set (up to 2048 octets in the specification) |
| 4 | Parameter_Checksum | Checksum used to detect parameter changes |
| 5 | Index_List | List of parameters included in the backup |

When a parameter change alters the checksum, the Device raises the Data Storage upload request event (`0xFF91`, see Event Data), and the Master uploads the new set. IODD variables can be excluded from Data Storage (for example, counters and runtime data).

#### Device Access Locks (Index 0x000C)

A bit mask that disables specific access paths: parameter write access, Data Storage, local parameterization and local user interface. Writes to a locked path are rejected with an access-denied error (`0x8023`).

---

### Service Data (ISDU and Acyclic Services)

#### Concept

**Service Data** is the request/response transport for Index/Subindex access. The Master's application layer offers services (`AL_Read`, `AL_Write`, `AL_Abort`) that are turned into an **ISDU** (Indexed Service Data Unit). The ISDU is a variable-length PDU (up to 238 octets) that is **segmented** into the small OD field of consecutive M-sequences over the ISDU channel, then reassembled by the peer.

Related Application Layer service names:

| Service | Purpose |
| --- | --- |
| `AL_Read` / `AL_Write` | Acyclic parameter access (Index, Subindex) |
| `AL_Abort` | Abort a pending ISDU transfer |
| `AL_GetInput` / `AL_SetOutput` | Process Data access |
| `AL_NewInput` / `AL_PDCycle` | Process Data cycle notifications |
| `AL_Event` | Event delivery |
| `AL_Control` | Value-status / PD-valid signalling |

Gateways and fieldbus Masters typically expose these through the Master's **SMI** (System Management Interface) services such as `SMI_DeviceRead` and `SMI_DeviceWrite`, or through fieldbus-specific function blocks (for example, `IOL_CALL` in PROFINET environments).

#### ISDU Structure



```
| I-Service (4b) + Length (4b) | [ExtLength] | Index (1 or 2 octets) | [Subindex] | Data ... | CHKPDU |
```

- **Length nibble:** total ISDU length in octets. If the ISDU is longer than fits in the nibble, the nibble is set to 1 and an extended length octet follows.
- **CHKPDU:** 8-bit XOR checksum over all ISDU octets.

**I-Service coding**

| Code | Meaning |
| --- | --- |
| 0000 | No service |
| 0001 | Write Request, 8-bit Index |
| 0010 | Write Request, 8-bit Index and Subindex |
| 0011 | Write Request, 16-bit Index and Subindex |
| 0101 | Read Request, 8-bit Index |
| 0110 | Read Request, 8-bit Index and Subindex |
| 0111 | Read Request, 16-bit Index and Subindex |
| 1000 | Write Response (negative) |
| 1001 | Write Response (positive) |
| 1100 | Read Response (negative) |
| 1101 | Read Response (positive) |

#### ISDU Flow Control

The 5-bit address field in the MC byte doubles as **flow control** for the ISDU channel:

| Address | Meaning |
| --- | --- |
| 0x00–0x0F | Sequence counter for successive segments |
| 0x10 | START (first segment of a request or response) |
| 0x11 / 0x12 | IDLE (no data pending) |
| 0x1F | ABORT |

#### Worked ISDU Examples

**Example: read Vendor Name (Index 0x10) and receive "ACME"**

Request: Read Request 8-bit Index (`0101`), total length 3 → I-Service/Length `0x53`; Index `0x10`; CHKPDU = `0x53 ^ 0x10` = `0x43`.

Positive response: Read Response (+) (`1101`), length 6 → `0xD6`; data `41 43 4D 45` ("ACME"); CHKPDU = `0xDC`.

**Output**



```
Request : 53 10 43
Response: D6 41 43 4D 45 DC
```

**Example: write a hypothetical parameter at Index 0x0140, Subindex 1 = 0x0A**

Write Request 16-bit Index and Subindex (`0011`), length 6 → `0x36`.



```
Request         : 36 01 40 01 0A 7C
Response (+)    : 92 92
Response (-)    : 84 80 30 34     (Error 0x80, AddCode 0x30 = value out of range)
```

**Example: building an ISDU request in Python**

```python
def isdu_chk(octets: bytes) -> int:
    chk = 0
    for b in octets:
        chk ^= b
    return chk

def read_request_16(index: int, subindex: int) -> bytes:
    length = 5                       # service/length + index(2) + subindex + CHKPDU
    frame = bytes([(0b0111 \<\< 4) | length, index \>\> 8, index & 0xFF, subindex])
    return frame + bytes([isdu_chk(frame)])

print(read_request_16(0x0018, 0).hex(" "))   # Application Specific Tag
```

**Output**



```
75 00 18 00 6d
```

#### Negative Response Codes

A negative response carries an ErrorCode octet and an AdditionalCode octet:

| Code (Error+Add) | Meaning |
| --- | --- |
| 0x8000 | Device application error, no details |
| 0x8011 | Index not available |
| 0x8012 | Subindex not available |
| 0x8020 | Service temporarily not available |
| 0x8021 | Service temporarily not available, local control |
| 0x8022 | Service temporarily not available, device control |
| 0x8023 | Access denied |
| 0x8030 | Parameter value out of range |
| 0x8031 | Parameter value above limit |
| 0x8032 | Parameter value below limit |
| 0x8033 | Parameter length overrun |
| 0x8034 | Parameter length underrun |
| 0x8035 | Function not available |
| 0x8036 | Function temporarily unavailable |
| 0x8040 | Invalid parameter set |
| 0x8041 | Inconsistent parameter set |
| 0x8082 | Application not ready |
| 0x8100 | Vendor specific |

#### Throughput Estimate

Because each cycle carries only $n_{OD}$ OD octets, ISDU latency scales with cycle time:

$$N_{cycles} \approx \left\lceil \frac{L_{req}}{n_{OD}} \right\rceil + \left\lceil \frac{L_{resp}}{n_{OD}} \right\rceil + N_{idle}, \qquad T_{ISDU} \approx N_{cycles} \cdot T_{cycle}$$

**Example**

A 4-octet read request and a 22-octet response with $n_{OD} = 2$, $T_{cycle} = 2.3$ ms:

$$N_{cycles} \approx 2 + 11 + 1 = 14, \qquad T_{ISDU} \approx 14 \times 2.3\,ms \approx 32\,ms$$

[Inference] This is an order-of-magnitude estimate. Actual latency depends on the M-sequence type, Device processing time, Master scheduling and any queued requests on the same port. Masters supervise ISDU transfers with a timeout (typically several seconds).

---

### Event Data

#### Mechanism

Event Data lets a Device report diagnostics **without being polled by the controller**. The Device cannot transmit spontaneously because communication is Master-driven. It signals via the **Event flag** (CKS bit 7) in every response, and the Master then fetches the details over the Diagnosis channel.

```mermaid
sequenceDiagram
    participant D as Device
    participant M as Master
    participant P as PLC or Gateway
    D->>D: Event occurs and is stored in event memory
    D->>M: Response with CKS Event flag = 1
    M->>D: Read Diagnosis channel address 0x00 (StatusCode)
    D-->>M: StatusCode
    M->>D: Read Diagnosis channel addresses 0x01 to 0x12
    D-->>M: EventQualifier and EventCode entries
    M->>D: Write Diagnosis channel address 0x00 (acknowledge)
    D->>D: Clear Event flag
    M->>P: Forward event (AL_Event, fieldbus diagnosis or alarm)
```

#### Event Memory Map (Diagnosis Channel)

| Address | Content |
| --- | --- |
| 0x00 | `StatusCode` (event details indicator in bit 7, occupied-slot mask in bits 5–0) |
| 0x01 | EventQualifier 1 |
| 0x02–0x03 | EventCode 1 (16-bit, big-endian) |
| 0x04 | EventQualifier 2 |
| 0x05–0x06 | EventCode 2 |
| … | Up to **6 event entries** (3 octets each, addresses up to 0x12) |

The Master reads `StatusCode`, reads the indicated entries, then **writes to `StatusCode`** to acknowledge and clear the Event flag.

#### EventQualifier Bit Fields

| Bits | Field | Coding |
| --- | --- | --- |
| 7–6 | MODE | 01 single shot, 10 event disappears, 11 event appears |
| 5–4 | TYPE | 01 Notification, 10 Warning, 11 Error |
| 3 | SOURCE | 0 = Device, 1 = Master |
| 2–0 | INSTANCE | 0 unknown, 4 application (others reserved) |

**Example: over-temperature error**

An "appears" (11), "Error" (11), Device-sourced (0), application-instance (100) event has qualifier `1111 0100` = `0xF4`. With the standard code `0x4210` (Device temperature over-run), the event memory entry is `F4 42 10`. When the condition clears, the Device reports the "disappears" form: qualifier `0xB4`, same code.

#### Representative Standard Event Codes

| Code | Meaning |
| --- | --- |
| 0x1000 | General malfunction |
| 0x4000 | Temperature fault |
| 0x4210 | Device temperature over-run |
| 0x4220 | Device temperature under-run |
| 0x5000 | Device hardware fault |
| 0x5010 | Component malfunction |
| 0x5011 | Non-volatile memory loss |
| 0x5100 | General power supply fault |
| 0x5110 | Primary supply voltage over-run |
| 0x5111 | Primary supply voltage under-run |
| 0x6000 | Device software fault |
| 0x6320 | Parameter error |
| 0x6321 | Parameter missing |
| 0x6350 | Parameter changed |
| 0x7710 | Short circuit |
| 0x8C10 | Process variable range under-run |
| 0x8C20 | Measurement range over-run |
| 0x8C30 | Process variable range over-run, warning |
| 0x8C40 | Process variable range under-run, warning |
| 0xFF91 | Data Storage upload request |

This list is representative, not exhaustive. Vendor-specific codes are defined and text-mapped in the IODD's event collection, and the specification's annex lists the complete standard set.

#### Device Status Parameters

Event Data is complemented by two readable parameters:

| Index | Name | Content |
| --- | --- | --- |
| 0x0024 | Device Status | 0 OK, 1 Maintenance required, 2 Out of specification, 3 Functional check, 4 Failure |
| 0x0025 | Detailed Device Status | Array of currently active event entries (qualifier + code) |

The five status values align with the NAMUR NE 107 categories, so gateways map them to controller diagnostics.

#### Master and Port Events

Events with SOURCE = Master come from the Master itself (for example, communication loss, wrong or unexpected Device, validation failure). The Master forwards both Device and Master events through the same event interface (`AL_Event` / SMI), and the fieldbus integration typically turns them into alarms or diagnosis records.

---

### Comparison of Data Categories

| Property | Process Data | Parameter Data | Service Data | Event Data |
| --- | --- | --- | --- | --- |
| Channel | Process | Page / ISDU | ISDU (and Page) | Diagnosis |
| Timing | Cyclic, deterministic | Acyclic | Acyclic, segmented | Device-triggered, Master-fetched |
| Max size | 32 octets per direction | Up to 232 octets per object | ISDU ≤ 238 octets | 6 entries × 3 octets |
| Addressing | Fixed layout (IODD) | Index/Subindex | Index/Subindex in ISDU | Slot in event memory |
| Typical use | Measurements, switching bits, setpoints | Thresholds, identity, modes | Read/write transport, commands | Faults, warnings, maintenance |
| Timing impact | Sets the cycle | Extends over multiple cycles | Extends over multiple cycles | Adds a few OD reads |
| Failure indicator | PD status bit | Negative response codes | Negative response, ISDU timeout | Event flag stuck (not acknowledged) |

---

### End-to-End Example

This example traces a temperature sensor with 4-octet PDin from connection to a fault.

**Example**

1. **Wake-up and COM negotiation:** the Master wakes the Device and finds COM3 (230.4 kbit/s).
2. **STARTUP (Page channel):** read `MinCycleTime` (MC `0xA2`), `ProcessDataIn` (`0x83` = 4 octets), `VendorID` and `DeviceID`. The Master checks them against the configured inspection level and writes `MasterCycleTime` and `RevisionID`.
3. **PREOPERATE (ISDU):** the Master reads `Serial Number` (Index 0x15), then downloads parameters (`ParamDownloadStart`, writes, `ParamDownloadEnd`). A Data Storage download is performed if the Device is a replacement.
4. **OPERATE:** with the `DeviceOperate` command, PDin `00 FA 00 01` arrives every cycle, decoded as 25.0 °C, OUT1 active, PD status valid.
5. **Fault:** the sensor overheats. In the next response the CKS Event flag is set. The Master reads `StatusCode`, then the entry `F4 42 10` (error appears, over-temperature), acknowledges by writing `StatusCode`, and forwards the event. Meanwhile the PD cycle continues without interruption.
6. **Recovery:** the condition clears and the Device reports `B4 42 10`; the Master forwards the "disappears" event. `Device Status` (Index 0x24) returns to 0.

---

### Design Guidelines and Best Practices

- **Keep Process Data compact.** Put only fast, control-relevant values in PD. Configuration, statistics and diagnostics belong to Parameter Data or Events.
- **Use the IODD as the single source of truth** for PD layout, scaling and parameter definitions. Do not hard-code offsets in the PLC without deriving them from the IODD.
- **Respect big-endian and bit-offset conventions** when mapping PD into controller data types, and use the Master or fieldbus byte-swapping options only where needed.
- **Avoid tight-loop ISDU polling.** Each transfer takes multiple cycles. Trigger acyclic reads on demand or at low rates, and never from a fast cyclic task without queuing.
- **Prefer events over polling** for diagnostics, and use `Device Status` (0x24) for lightweight health checks.
- **Use block parameterization** (`ParamDownloadStart`/`End`/`Store`) for multi-parameter changes to avoid inconsistent intermediate states.
- **Enable Data Storage** for field-replaceable Devices, and exclude volatile or per-unit values (counters, calibration you do not want cloned) via the IODD.
- **Limit write frequency to persistent parameters.** [Inference] Devices commonly store parameters in flash or EEPROM, which has limited write endurance, so avoid using parameters as a frequently updated data path.
- **Match inspection level to intent:** `TYPE_COMP` for interchangeable models, `IDENTICAL` where exact Device identity matters.
- **Handle PD status.** Do not use PDin when the PD status bit or PQI reports invalid data. Provide safe substitute values in the control logic.

---

### Common Faults and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| PD always zero, PD invalid | Port not in OPERATE, wrong IODD/length, Device in fault | Check port state, PD length in Page 1, PQI flags |
| PD values scaled or garbled | Endianness or bit-offset mismatch | Re-derive layout from the IODD, verify big-endian handling |
| ISDU timeout | Long cycle time, very large transfer, busy Device | Reduce request size, check cycle time, retry with back-off |
| `0x8011` / `0x8012` | Wrong Index/Subindex or wrong IODD version | Verify against the IODD for the exact firmware revision |
| `0x8023` access denied | Device Access Lock or read-only parameter | Check Index 0x0C and the IODD access rights |
| `0x8030`–`0x8032` | Value outside range | Validate against IODD `ValueRange` before writing |
| `0x8041` inconsistent set | Interdependent parameters not consistent at `ParamDownloadEnd` | Adjust the full set, retry the block download |
| `0x8082` application not ready | Device busy (for example, calibrating) | Retry later, check `Device Status` |
| Repeating Data Storage events | Parameter set keeps changing | Exclude volatile variables from Data Storage |
| Event never clears | Master does not acknowledge `StatusCode` | Check Master event handling and gateway configuration |
| Device rejected at startup | VendorID/DeviceID mismatch vs. inspection level | Load correct IODD, adjust inspection level or replace with identical type |

---

**Key Points**

- IO-Link separates *cyclic* Process Data from *acyclic* On-request Data. The MC byte's 2-bit channel field (Process, Page, Diagnosis, ISDU) routes each category.
- Process Data (up to 32 octets per direction) is defined by the IODD and validated per cycle with the CKS PD-status bit.
- Parameter Data lives in Direct Parameter Pages (fast, always available) and in the Index/Subindex address space (ISDU).
- Service Data is the ISDU transport: I-Service coding, length, flow control, CHKPDU and negative response codes.
- Event Data uses the Event flag plus the Diagnosis channel's event memory (up to six entries of qualifier + code), acknowledged by writing `StatusCode`.
- All payloads share big-endian basic types, with composite `RecordT`/`ArrayT` addressed by Subindex and bit offset.

**Conclusion**

Understanding the four IO-Link data categories, and the channel and frame mechanics behind them, makes it possible to design predictable cyclic exchanges, configure Devices safely, exploit event-driven diagnostics and troubleshoot at the byte level. The Process Data cycle stays deterministic while parameter, service and event traffic ride alongside it without interfering.

**Related Topics**

- IO-Link Master architecture and port configuration (Class A/B ports, SIO mode)
- IODD structure, IODD Finder and engineering tool workflow
- M-sequence types and timing optimization
- IO-Link Data Storage and Device replacement workflows
- IO-Link integration into PROFINET, EtherNet/IP, EtherCAT and OPC UA (SMI and function blocks)
- IO-Link Wireless
- IO-Link Safety (black-channel communication and safety Process Data)
- NAMUR NE 107 diagnostics mapping