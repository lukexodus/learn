## PROFIBUS DP Telegram Structure


### Introduction

PROFIBUS DP telegrams are the frames exchanged on the bus between masters and slaves. They are defined at the Fieldbus Data Link layer (FDL, OSI Layer 2) in IEC 61158 (Type 3) and IEC 61784-1 (CPF 3). DP applies these frames through a thin application-level interface, so the structure of every DP exchange (cyclic data, diagnostics, parameterization, configuration, acyclic access, token passing) is visible directly in the FDL frame fields.

| Element | Role |
| --- | --- |
| **Character (UART frame)** | 11-bit unit carrying one byte |
| **Telegram** | Sequence of characters forming one FDL frame (SD1, SD2, SD3, SD4, or SC) |
| **Address fields (DA, SA)** | Destination and source station addresses, with optional SAP extensions |
| **Function code (FC)** | Request or response type, priority, and frame-count control |
| **Data unit (DU)** | Payload: process data, parameters, diagnostics, or acyclic PDUs |
| **FCS** | Frame check sequence (arithmetic sum, modulo 256) |

**Key Points**

- Five telegram formats exist: SD1 (fixed, no data), SD2 (variable data), SD3 (fixed 8-byte data), SD4 (token), and SC (single-character acknowledgment).
- Every DP service is identified by a **Service Access Point (SAP)** encoded in the address fields, and by the FC.
- Numeric values below are the commonly documented ones. Verify against the current IEC 61158 / PI specification, because details can vary by edition and implementation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="11">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">FDL Telegram Formats (svg_diagram)</text>

<text x="20" y="52" fill="`#111111`" font-weight="bold">SD1 (no data)</text>

<g fill="`#dbeafe`" stroke="`#1e40af`">

<rect x="130" y="38" width="60" height="22" /><rect x="190" y="38" width="60" height="22" /><rect x="250" y="38" width="60" height="22" /><rect x="310" y="38" width="60" height="22" /><rect x="370" y="38" width="60" height="22" /><rect x="430" y="38" width="60" height="22" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="160" y="53">SD1 0x10</text><text x="220" y="53">DA</text><text x="280" y="53">SA</text><text x="340" y="53">FC</text><text x="400" y="53">FCS</text><text x="460" y="53">ED 0x16</text>

</g>

<text x="20" y="102" fill="`#111111`" font-weight="bold">SD2 (variable)</text>

<g fill="`#dcfce7`" stroke="`#166534`">

<rect x="130" y="88" width="50" height="22" /><rect x="180" y="88" width="40" height="22" /><rect x="220" y="88" width="40" height="22" /><rect x="260" y="88" width="50" height="22" /><rect x="310" y="88" width="40" height="22" /><rect x="350" y="88" width="40" height="22" /><rect x="390" y="88" width="40" height="22" /><rect x="430" y="88" width="90" height="22" /><rect x="520" y="88" width="40" height="22" /><rect x="560" y="88" width="50" height="22" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="155" y="103">SD2 0x68</text><text x="200" y="103">LE</text><text x="240" y="103">LEr</text><text x="285" y="103">SD2 0x68</text><text x="330" y="103">DA</text><text x="370" y="103">SA</text><text x="410" y="103">FC</text><text x="475" y="103">DU (0..246)</text><text x="540" y="103">FCS</text><text x="585" y="103">ED 0x16</text>

</g>

<text x="20" y="152" fill="`#111111`" font-weight="bold">SD3 (8 bytes)</text>

<g fill="`#fef3c7`" stroke="`#92400e`">

<rect x="130" y="138" width="60" height="22" /><rect x="190" y="138" width="40" height="22" /><rect x="230" y="138" width="40" height="22" /><rect x="270" y="138" width="40" height="22" /><rect x="310" y="138" width="100" height="22" /><rect x="410" y="138" width="40" height="22" /><rect x="450" y="138" width="60" height="22" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="160" y="153">SD3 0xA2</text><text x="210" y="153">DA</text><text x="250" y="153">SA</text><text x="290" y="153">FC</text><text x="360" y="153">DU (8 bytes)</text><text x="430" y="153">FCS</text><text x="480" y="153">ED 0x16</text>

</g>

<text x="20" y="202" fill="`#111111`" font-weight="bold">SD4 (token)</text>

<g fill="`#f3e8ff`" stroke="`#6b21a8`">

<rect x="130" y="188" width="70" height="22" /><rect x="200" y="188" width="50" height="22" /><rect x="250" y="188" width="50" height="22" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="165" y="203">SD4 0xDC</text><text x="225" y="203">DA</text><text x="275" y="203">SA</text>

</g>

<text x="20" y="252" fill="`#111111`" font-weight="bold">SC (short ack)</text>

<g fill="`#e5e7eb`" stroke="`#374151`">

<rect x="130" y="238" width="70" height="22" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="165" y="253">SC 0xE5</text>

</g>

<text x="380" y="300" text-anchor="middle" fill="`#374151`">Each box is one 11-bit character. Widths are illustrative.</text>

</svg>

---

### Character Format

Each byte is transmitted as an 11-bit UART character:

| Bit position | Content |
| --- | --- |
| 1 | Start bit (0) |
| 2 to 9 | Eight data bits, least significant bit first |
| 10 | Even parity bit |
| 11 | Stop bit (1) |

No gaps are allowed between characters of one telegram. A gap longer than one character time can be treated as a telegram error, and the receiver discards the frame. The times are:

$$t_{bit} = \frac{1}{f_{baud}}, \qquad t_{char} = 11 \cdot t_{bit}$$

At 12 Mbit/s, $t_{char} \approx 0.917\ \mu\text{s}$. At 1.5 Mbit/s, $t_{char} \approx 7.33\ \mu\text{s}$. At 93.75 kbit/s, $t_{char} \approx 117.3\ \mu\text{s}$.

The total time to send a telegram of $N$ characters is:

$$t_{telegram} = N \cdot 11 \cdot t_{bit}$$

**Example:** A 13-character SD2 telegram at 1.5 Mbit/s takes $13 \cdot 11 \cdot 0.667\ \mu\text{s} \approx 95.3\ \mu\text{s}$.

---

### Start Delimiters and Telegram Types

| Delimiter | Code | Telegram type | Characters | Typical DP use |
| --- | --- | --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field | 6 | `FDL_Status_Request`, polling without data, empty `Data_Exchange` |
| SD2 | `0x68` | Variable length data field | 9 + DU | `Data_Exchange`, `Set_Prm`, `Chk_Cfg`, `Slave_Diag`, DP-V1 acyclic |
| SD3 | `0xA2` | Fixed length, 8-byte data field | 14 | Rarely used in DP |
| SD4 | `0xDC` | Token | 3 | Token passing between masters |
| SC | `0xE5` | Short acknowledgment | 1 | Acknowledgment of SDA or an empty response |

The receiver identifies the format from the first character, and knows from the format how many further characters to expect.

---

### SD1: Fixed Length Without Data

```text
| SD1 | DA | SA | FC | FCS | ED |
|0x10 |dst |src |ctl | sum |0x16|
```

- Length: 6 characters.
- The FCS is computed over `DA`, `SA`, and `FC`.
- Used for requests that carry no data, such as `FDL_Status_Request` during GAP maintenance, and for responses without data.

$$FCS = (DA + SA + FC) \bmod 256$$



---

### SD2: Variable Length With Data

SD2 is the primary telegram of DP. Both cyclic and acyclic services use it.

```text
| SD2 | LE | LEr | SD2 | DA | SA | FC | [DSAP] [SSAP] | DU | FCS | ED |
|0x68 |len |len  |0x68 |dst |src |ctl | optional SAPs | data| sum |0x16|
```

| Field | Size | Description |
| --- | --- | --- |
| SD2 | 1 | Start delimiter `0x68` |
| LE | 1 | Length of the following user portion: DA, SA, FC, optional SAPs, and DU |
| LEr | 1 | Repetition of LE, for redundancy |
| SD2 | 1 | Second start delimiter `0x68` |
| DA | 1 | Destination address |
| SA | 1 | Source address |
| FC | 1 | Function code |
| DSAP / SSAP | 0 or 1 each | Destination and source SAP, present when the address extension bit is set |
| DU | 0 to 246 | Data unit (reduced by 2 when both SAP bytes are present) |
| FCS | 1 | Frame check sequence |
| ED | 1 | End delimiter `0x16` |

The length field and its limits are:

$$LE = 3 + n_{SAP} + n_{DU}$$

where $n_{SAP}$ is 0, 1, or 2 (number of SAP bytes present) and $n_{DU}$ is the data length. Since the maximum LE is 249, the data unit can hold up to 246 bytes when no SAP bytes are used, and up to 244 bytes when both SAPs are present. The overall telegram length is $LE + 6$ characters (SD2, LE, LEr, SD2, FCS, ED plus LE).

$$FCS = \left( DA + SA + FC + \sum DU \right) \bmod 256$$

**Example:** A cyclic `Data_Exchange` request from master 2 to slave 10 with 2 output bytes `0x12 0x34`, using the default SAP (no SAP bytes), and FC = `0x7D` (illustrative).

```text
68 05 05 68 0A 02 7D 12 34 FCS 16
LE = 3 + 0 + 2 = 5
FCS = (0x0A + 0x02 + 0x7D + 0x12 + 0x34) mod 256 = 0xF7 mod 256 = 0xF7
Complete: 68 05 05 68 0A 02 7D 12 34 F7 16
```

The FC value here is chosen only to make the example concrete. The actual FC depends on the FCB/FCV state, as described in the next section. The frame has 11 characters, which matches the earlier estimate ($9 + 2$).

---

### Address Fields and SAP Encoding

#### Station Addresses

| Address | Meaning |
| --- | --- |
| 0 to 125 | Valid station addresses |
| 126 | Default address of unconfigured slaves (changeable with `Set_Slave_Add`) |
| 127 | Global broadcast |

#### Address Extension Bit

Bit 7 of the `DA` and `SA` bytes serves as the **address extension** flag. If set, a SAP byte follows in the data field (`DSAP` after the `FC` for the destination, `SSAP` for the source), and the station address occupies bits 0 to 6.

| Byte | Bit 7 | Bits 6 to 0 |
| --- | --- | --- |
| DA | 1 = DSAP byte present | Destination station address |
| SA | 1 = SSAP byte present | Source station address |

**Example:** `DA = 0x8A` means the destination is station 10 and a DSAP byte follows.

Default cyclic `Data_Exchange` uses the **default SAP**, so no SAP byte is transmitted, which saves two characters per telegram. All other DP services select their function through explicit SAPs.

#### DP Service Access Points

| SAP (decimal) | Service | Direction | Notes |
| --- | --- | --- | --- |
| default (none) | `Data_Exchange` | Master to slave | Cyclic I/O exchange |
| 60 | `Slave_Diag` | Master to slave | Read diagnostics |
| 61 | `Set_Prm` | Master to slave | Parameter data |
| 62 | `Chk_Cfg` | Master to slave | Configuration check |
| 59 | `Global_Control` | Master to slaves | Broadcast or multicast (SDN) |
| 58 | `Get_Cfg` | Class 2 master | Read actual configuration |
| 57 | `Read_Inputs` | Class 2 master | Read input data |
| 56 | `Read_Outputs` | Class 2 master | Read output data |
| 55 | `Set_Slave_Add` | Master to slave | Change the address |
| 50 | MSAC_C1 | Class 1 master | DP-V1 acyclic (`Read`, `Write`, `Alarm`) |
| 49 | Alarm/acyclic response channel | Slave to master | DP-V1 |
| 48 | MSAC_C2 | Class 2 master | DP-V1 acyclic connection |

SAP numbering is listed as commonly documented. Sources differ on the exact assignment of some SAPs, so verify each value against the specification before implementing a stack or decoding captures.

---

### Function Code (FC) Byte

The FC byte tells the receiver whether the frame is a request or a response, how to handle it, and whether it repeats an earlier frame.

#### Request Frames

| Bit | Name | Meaning |
| --- | --- | --- |
| 7 | Reserved / `0` | Request frames set bit 7 to 0 in the standard layout (verify per edition) |
| 6 | `1` | Request indicator (`FC_Req`) |
| 5 | FCB | Frame Count Bit, toggled per new request to a given station |
| 4 | FCV | Frame Count Valid: 1 = FCB is evaluated, 0 = FCB is ignored |
| 3 to 0 | Function | Service code (for example SDA, SDN, SRD, and priority) |

Common request function codes (bits 3 to 0):

| Code | Function |
| --- | --- |
| `0x3` | SDA low priority |
| `0x4` | SDN low priority |
| `0x5` | SDA high priority |
| `0x6` | SDN high priority |
| `0x9` | Request FDL status |
| `0xC` | SRD low priority |
| `0xD` | SRD high priority |

#### Response Frames

| Bit | Name | Meaning |
| --- | --- | --- |
| 6 | `0` | Response indicator |
| 5 to 4 | Station type | 00 = slave, 01 = master not ready for ring, 10 = master ready for ring, 11 = master in ring |
| 3 to 0 | Response code | Status of the response |

Common response codes (bits 3 to 0):

| Code | Meaning |
| --- | --- |
| `0x0` | OK |
| `0x1` | User error (UE) |
| `0x2` | No resource (RR) |
| `0x3` | Service not activated (RS) |
| `0x8` | Data low (DL), no data to send |
| `0x9` | Data low, but user error |
| `0xA` | Data low, no resource |
| `0xC` | Data high (DH), data available in the next cycle |
| `0xD` | Data high, but user error |
| `0xE` | Data high, no resource |

The **data high** codes indicate that the slave has urgent information, such as new diagnostic data, so the master should read `Slave_Diag`. This is how a slave signals a diagnostic event without initiating a telegram.

The high-priority bit in cyclic requests (SRD high) lets the master continue polling even when the token is late. See the token rotation time discussion in the medium access mechanism.

#### Frame Count Bit Mechanism

The FCB provides a duplicate detection for acknowledged services:

1. The initiator toggles the FCB for every new request to a given station with FCV = 1.
2. If a response is lost, the initiator repeats the request with the **same** FCB.
3. The responder compares the received FCB with the stored value. If it is the same, the responder does not process the data again, and it repeats its last response.
4. On first contact, the initiator sends a request with FCV = 0 (and FCB = 1) to initialize the sequence.

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave
    M->>S: SRD request (FCV=1, FCB=0)
    S--xM: Response lost
    M->>S: SRD repeat (FCV=1, FCB=0, same)
    S-->>M: Repeat last response (data not processed twice)
    M->>S: New SRD request (FCV=1, FCB=1, toggled)
    S-->>M: New response
```

---

### SD3, SD4, and SC Telegrams

#### SD3: Fixed Length With 8 Data Bytes

```text
| SD3 | DA | SA | FC | DU (8 bytes) | FCS | ED |
|0xA2 |dst |src |ctl | 8 chars      | sum |0x16|
```

The length is 14 characters. It is defined by the standard, but seldom used in DP applications.

#### SD4: Token Telegram

```text
| SD4 | DA | SA |
|0xDC |dst |src |
```

- The length is 3 characters, with no FCS and no end delimiter.
- `DA` is the next master, and `SA` is the sender.
- The token time is $t_{token} = 33 \cdot t_{bit}$. At 1.5 Mbit/s, this is 22 µs.

#### SC: Short Acknowledgment

```text
| SC   |
|0xE5  |
```

A single character used as a positive acknowledgment for SDA, or as a response when a slave has no data to return in an SRD exchange.

---

### DP Services Mapped to Telegrams

#### Cyclic Data_Exchange (SRD)

Request from master to slave, default SAP:

```text
68 LE LE 68 | DA | SA | FC(SRD) | output data | FCS | 16
```

Response from slave to master:

```text
68 LE LE 68 | DA(master) | SA(slave) | FC(response) | input data | FCS | 16
```

If the slave has no input data, it replies with SC (`0xE5`) or with an SD1 short response depending on the configuration. If it has no output data and the master only reads, the request can be an SD1 telegram.

#### Slave_Diag (SAP 60)

The request carries no data. The response contains at least 6 standard diagnostic bytes, followed by optional extended diagnostics.

| Byte | Field | Content |
| --- | --- | --- |
| 1 | Station_Status_1 | `Station_Non_Existent`, `Station_Not_Ready`, `Cfg_Fault`, `Ext_Diag`, `Not_Supported`, `Invalid_Slave_Response`, `Prm_Fault`, `Master_Lock` |
| 2 | Station_Status_2 | `Prm_Req`, `Stat_Diag`, fixed bit, `WD_On`, `Freeze_Mode`, `Sync_Mode`, reserved, `Deactivated` |
| 3 | Station_Status_3 | `Ext_Diag_Overflow` and reserved bits |
| 4 | Master_Add | Address of the parameterizing master (255 = none) |
| 5 to 6 | Ident_Number | Slave ident number (high byte, low byte) |
| 7 onward | Extended diagnostics | Optional device-, identifier-, and channel-related blocks, and DP-V1 status and alarm blocks |

Extended diagnostic block headers use the top two bits of the first byte to define the block type:

| Header bits 7 to 6 | Block type |
| --- | --- |
| `00` | Device-related diagnostics |
| `01` | Identifier-related diagnostics (module status) |
| `10` | Channel-related diagnostics |
| `11` | Not used in DP-V0. Used in DP-V1 for status message and alarm blocks (verify per specification) |

Bits 5 to 0 of the header carry the block length in bytes (including the header).

#### Set_Prm (SAP 61)

| Byte | Content |
| --- | --- |
| 1 | Station status: `Lock_Req`, `Unlock_Req`, `Sync_Req`, `Freeze_Req`, `WD_On` |
| 2 | `WD_Fact_1` |
| 3 | `WD_Fact_2` |
| 4 | Minimum station delay responder ($\min T_{SDR}$) |
| 5 to 6 | Ident number |
| 7 | Group ident |
| 8 to 10 | DP-V1 status bytes (DP-V1 slaves) |
| 11 onward | DPV1 or user parameters, device-specific |

The watchdog time is:

$$T_{WD} = 10\ \text{ms} \cdot WD\_Fact\_1 \cdot WD\_Fact\_2$$

#### Chk_Cfg (SAP 62)

The data unit is a sequence of **identifier bytes**, one per module.

| Bits | Meaning |
| --- | --- |
| 3 to 0 | Length code (number of units minus 1) |
| 4 | Input (1) |
| 5 | Output (1) |
| 6 | Unit: 0 = byte, 1 = word |
| 7 | Consistency: 0 = over byte or word, 1 = over the whole length |

**Example:** `0x21` is a 2-unit output module (length code 1, output bit set, byte unit). `0x10` is a 1-byte input. `0x31` describes 2 bytes of input and output. Special identifier formats (with bit 7 to 4 patterns starting from `0x00`) allow longer data and manufacturer-specific information. Consult the specification for those.

#### Global_Control (SAP 59)

Sent with SDN to address 127 (broadcast) or a group. The data unit has two bytes.

| Byte | Content |
| --- | --- |
| 1 | Control command: `Clear_Data`, `Unfreeze`, `Freeze`, `Unsync`, `Sync` bits |
| 2 | Group select: one bit per group (eight groups). `0x00` = all slaves |

```text
68 04 04 68 7F 02 | FC(SDN high) | 3B | CMD | GROUP | FCS | 16
(illustrative, shows a broadcast Global_Control frame structure)
```

The layout of the control byte (a bit per command) and the exact SAP should be checked in the specification.

#### DP-V1 Acyclic Telegrams

DP-V1 acyclic data sits inside the data unit of an SD2 frame with the MSAC SAPs. The first byte is the **function number**.

```text
Read request
| Function_Num | Slot_Number | Index | Length |
|    0x5E      |    slot     | index | length |

Positive read response
| Function_Num | Slot_Number | Index | Length | Data ... |
|    0x5E      |    slot     | index | length | bytes    |

Write request
| Function_Num | Slot_Number | Index | Length | Data ... |
|    0x5F      |    slot     | index | length | bytes    |

Negative response
| Function_Num | Error_Decode | Error_Code_1 | Error_Code_2 |
|  0xDE / 0xDF |    0x80      |   class/code | manufacturer |
```

Function numbers are commonly cited values. `0x5C` is used for `Alarm`, `0x5D` for `Alarm_Acknowledge`, `0x57` for `Initiate`, `0x58` for `Abort`, and `0x51` for `Data_Transport`. Negative responses set bit 7 of the function number (`0x5E` becomes `0xDE`).

---

### Worked Example: Complete Slave Start-Up Telegrams

**Scenario:** Master 2 starts up slave 10 (ident number `0x1234`, 2 input bytes and 2 output bytes) at 1.5 Mbit/s. The values below are illustrative and the FC and FCS bytes are omitted where they depend on the FCB state.

| Step | Service | Telegram structure (conceptual) | Purpose |
| --- | --- | --- | --- |
| 1 | `Slave_Diag` | SD2, DA = `0x8A`, SA = `0x82`, DSAP = 60, SSAP = 62 | Check presence, ownership |
| 2 | `Set_Prm` | SD2, DSAP = 61, DU = 7 standard bytes + user parameters | Send parameters |
| 3 | `Chk_Cfg` | SD2, DSAP = 62, DU = `0x21 0x11` | Expected configuration (for example, 2 bytes out, 2 bytes in) |
| 4 | `Slave_Diag` | SD2, DSAP = 60 | Confirm no `Prm_Fault` or `Cfg_Fault` |
| 5 | `Data_Exchange` | SD2, default SAP, DU = output bytes | Cyclic exchange begins |

In the example, the identifier bytes `0x21` and `0x11` denote a 2-byte output and a 2-byte input module. The SSAP value in steps 1 to 4 for class 1 master requests is commonly the same as the DSAP numbering convention for the source, but the assignment should be verified against the specification.

```mermaid
sequenceDiagram
    participant M as Master 2
    participant S as Slave 10
    M->>S: SD2 Slave_Diag request (SAP 60)
    S-->>M: SD2 diagnostic response (6 bytes, Prm_Req set)
    M->>S: SD2 Set_Prm (SAP 61)
    S-->>M: SC 0xE5 (accepted)
    M->>S: SD2 Chk_Cfg (SAP 62)
    S-->>M: SC 0xE5 (accepted)
    M->>S: SD2 Slave_Diag request (SAP 60)
    S-->>M: SD2 diagnostic response (no faults)
    loop Every bus cycle
        M->>S: SD2 Data_Exchange (default SAP, output data)
        S-->>M: SD2 response (input data)
    end
```

---

### Telegram Timing and Efficiency

#### Overhead per Exchange

For a `Data_Exchange` without SAP bytes, each SD2 telegram has 9 overhead characters (SD2, LE, LEr, SD2, DA, SA, FC, FCS, ED), plus the data.

$$N_{req} = 9 + n_{out}, \qquad N_{resp} = 9 + n_{in}$$



$$t_{exchange} = (N_{req} + N_{resp}) \cdot 11 \cdot t_{bit} + T_{SYN} + T_{SDR} + T_{ID}$$

where $T_{SYN}$ is the synchronization time (33 bit times of idle before a request), $T_{SDR}$ is the responder delay, and $T_{ID}$ is the idle time before the next request. All three are configured bus parameters.

**Example:** With 4 output bytes and 4 input bytes at 1.5 Mbit/s: $N_{req} = N_{resp} = 13$. The telegram time is $26 \cdot 11 \cdot 0.667 = 190.7\ \mu\text{s}$. Adding $T_{SYN} = 33 \cdot 0.667 = 22\ \mu\text{s}$, an assumed $T_{SDR} = 11 \cdot 0.667 \approx 7.3\ \mu\text{s}$, and an assumed $T_{ID}$ of 37 bit times ($\approx 24.7\ \mu\text{s}$) yields about 245 µs per slave.

#### Payload Efficiency

$$\eta = \frac{n_{out} + n_{in}}{N_{req} + N_{resp}} = \frac{n_{out} + n_{in}}{18 + n_{out} + n_{in}}$$

For 4 + 4 data bytes, $\eta = 8/26 \approx 31\%$. For 32 + 32 bytes, $\eta = 64/82 \approx 78\%$. Larger data blocks per slave are more efficient, which is why grouping I/O in fewer slaves can reduce the cycle time. Adding SAP bytes, and the synchronization and response times, reduces the efficiency further.

```python
# Illustrative telegram builder and parser for PROFIBUS SD2 frames.
# Educational sketch only: FC handling, SAP semantics, and timing are simplified.

SD2, ED = 0x68, 0x16

def fcs(payload: bytes) -> int:
    return sum(payload) & 0xFF

def build_sd2(da: int, sa: int, fc: int, du: bytes = b"",
              dsap: int | None = None, ssap: int | None = None) -> bytes:
    if dsap is not None:
        da |= 0x80
    if ssap is not None:
        sa |= 0x80
    body = bytes([da, sa, fc])
    if dsap is not None:
        body += bytes([dsap])
    if ssap is not None:
        body += bytes([ssap])
    body += du
    le = len(body)
    if le > 249:
        raise ValueError("data unit too long")
    return bytes([SD2, le, le, SD2]) + body + bytes([fcs(body), ED])

def parse_sd2(frame: bytes) -> dict:
    if frame[0] != SD2 or frame[3] != SD2 or frame[1] != frame[2]:
        raise ValueError("bad SD2 header")
    le = frame[1]
    body = frame[4:4 + le]
    if frame[4 + le] != fcs(body) or frame[5 + le] != ED:
        raise ValueError("bad FCS or end delimiter")
    da, sa, fc = body[0], body[1], body[2]
    pos = 3
    dsap = ssap = None
    if da & 0x80:
        dsap = body[pos]; pos += 1
    if sa & 0x80:
        ssap = body[pos]; pos += 1
    return {"da": da & 0x7F, "sa": sa & 0x7F, "fc": fc,
            "dsap": dsap, "ssap": ssap, "du": body[pos:]}

if __name__ == "__main__":
    frame = build_sd2(da=10, sa=2, fc=0x7D, du=bytes([0x12, 0x34]))
    print(frame.hex(" "))            # 68 05 05 68 0a 02 7d 12 34 f7 16
    print(parse_sd2(frame))
```

---

### Error Detection and Handling

| Mechanism | Detects |
| --- | --- |
| Even parity per character | Single-bit errors in one character |
| Start and stop bit checks | Framing errors |
| LE and LEr comparison | Corrupted length field in SD2 |
| Repeated SD2 delimiter | Corrupted header |
| FCS (sum modulo 256) | Data corruption across the frame. It is weaker than a CRC, so parity and framing checks contribute most of the protection. |
| Character gap monitoring | Interrupted telegrams |
| End delimiter check | Incomplete or overlong frames |
| Slot time supervision ($T_{SL}$) | Missing response |
| FCB/FCV | Duplicate processing after retry |

On a failed check, the receiver discards the frame. The initiator detects the missing response when $T_{SL}$ expires and repeats the request, up to the configured `max_retry_limit`. If all retries fail, the master marks the slave as failed. Where higher integrity is needed (safety functions), PROFIsafe adds its own CRC and counters on top of DP (black channel principle) rather than relying on the FCS.

---

### Capturing and Decoding Telegrams

| Tool | Use |
| --- | --- |
| Protocol analyzer or bus monitor | Records raw frames with time stamps, decodes SAPs, FC bits, and diagnostics |
| Wireshark with a serial or PROFIBUS capture adapter | Offline decoding of captured PROFIBUS frames (depends on the capture hardware and dissector availability) |
| Master diagnostic buffer | Counters for retries, parity errors, and token loss |

**Decoding procedure for an SD2 frame:**

1. Verify the first delimiter `0x68`, then `LE == LEr`, then the second `0x68`.
2. Read `DA`, `SA`, `FC`. Check bit 7 of `DA` and `SA` for SAP bytes.
3. Determine request or response from FC bit 6, and the service from FC bits 3 to 0.
4. Extract the DU as the remaining bytes (excluding the FCS and ED).
5. Recompute the FCS and compare. Check the end delimiter `0x16`.
6. Interpret the DU by the SAP (`Slave_Diag`, `Set_Prm`, `Chk_Cfg`, and so on) or as process data for the default SAP.

**Key Points**

- Malformed frames are usually a physical-layer symptom (termination, EMC, baud rate mismatch), so check the wiring before suspecting the protocol stack.
- A repeated FCB with an identical payload indicates a retry, not a new request.
- Data-high response codes signal a pending diagnostic, so the next master action should be a `Slave_Diag` request.
- Exact bit assignments in FC and SAP tables should be confirmed against the standard for the edition in use.

---

### Conclusion

The PROFIBUS DP telegram structure builds on a small set of FDL frame formats. The SD2 variable-length frame carries nearly all DP traffic, using DA and SA (with an extension bit for SAPs), a function code with priority and frame-count control, and a data unit of up to 246 bytes. SD1 and SC provide compact requests and acknowledgments, and SD4 circulates the token. SAPs select the DP service (cyclic exchange on the default SAP, diagnostics, parameterization, configuration, global control, and DP-V1 acyclic channels). Understanding the fields, the frame timing, and the error detection mechanisms provides the basis for bus analysis, timing calculation, and troubleshooting.

**Related Topics**

- PROFIBUS Bus Parameters and Timing Calculation ($T_{SL}$, $T_{SDR}$, $T_{ID}$, $T_{TR}$)
- DP Slave Start-Up and Data Exchange State Machine
- DP Diagnostic Data Structure (Standard and Extended Diagnostics)
- GSD Files and Module Identifier Encoding
- DP-V1 Acyclic Services and Alarm PDUs
- PROFIsafe Telegram Structure and Black Channel
- Bus Analysis with Protocol Analyzers and Wireshark