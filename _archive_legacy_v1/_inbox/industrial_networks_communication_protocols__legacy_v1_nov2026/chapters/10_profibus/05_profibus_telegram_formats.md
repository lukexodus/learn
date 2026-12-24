## PROFIBUS Telegram Formats


PROFIBUS telegrams are the frames exchanged on the bus by the Fieldbus Data Link layer (FDL, Layer 2 of the PROFIBUS protocol stack per IEC 61158 Type 3). Every telegram is built from 11-bit UART characters and falls into one of a small number of fixed formats identified by a start delimiter (SD). This reference covers the character frame, the five telegram formats, the address and function-code fields, the frame check sequence, service access points, the DP telegram set (cyclic data, parameterization, configuration, diagnostics, global control, DP-V1 acyclic), token handling, worked decoding examples, and timing and troubleshooting.

**Note:** Field values and codes below follow IEC 61158-4/-6 Type 3 and PNO documentation as commonly published. Details such as reserved codes, extended address handling, and vendor-specific behavior can vary by stack and firmware, so verify against the specification and device documentation.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| FDL | Fieldbus Data Link, the PROFIBUS Layer 2 that handles telegram framing, bus access (token passing plus master/slave polling), and error detection |
| Character | One 11-bit UART frame: 1 start bit (0), 8 data bits (LSB first), 1 even-parity bit, 1 stop bit (1) |
| SD | Start Delimiter, the first character of a telegram, which selects the telegram format |
| DA / SA | Destination Address / Source Address |
| FC | Function Code, which identifies the telegram type and carries flow-control bits |
| FCS | Frame Check Sequence, the arithmetic checksum over the telegram body |
| ED | End Delimiter, always 0x16 |
| SAP | Service Access Point, an extension to the address that selects a service on the destination station |
| Initiator / Responder | The station that sends a request / the station that answers it |
| $T_{SYN}$ | Required bus idle time (33 bit times) before every request |

### Character Frame and Transmission Rules

Each byte is sent as an 11-bit character.

| Bit position | Content |
| --- | --- |
| 1 | Start bit (logic 0) |
| 2 to 9 | Data bits D0 to D7, least significant bit first |
| 10 | Even parity over D0 to D7 |
| 11 | Stop bit (logic 1) |

The 11-bit frame is the same at every baud rate. The even-parity bit $P$ is chosen so the number of 1s among the data bits plus parity is even:

$$P = D_0 \oplus D_1 \oplus D_2 \oplus D_3 \oplus D_4 \oplus D_5 \oplus D_6 \oplus D_7$$

**Key Points**

- Characters within a telegram are sent back-to-back, with no idle bit times between them. A gap inside a telegram causes the receiver to discard it.
- A receiver detects a frame error from a bad start/stop bit, a parity error, or a gap, and from the telegram-level checks (length fields, FCS, ED).
- Every request is preceded by at least $T_{SYN}$ = 33 bit times of idle bus.
- A character at rate $f_{baud}$ takes:

$$T_{char} = \frac{11}{f_{baud}}$$

For example, at 12 Mbit/s a character takes 0.917 µs, and at 93.75 kbit/s it takes 117.3 µs.

### Telegram Format Overview

PROFIBUS defines five frame formats, distinguished by the first character.

| SD value | Name | Typical use | Length |
| --- | --- | --- | --- |
| 0x10 | SD1 | Fixed length, no data field | 6 characters |
| 0x68 | SD2 | Variable length data field | 9 + data characters (max. total 255) |
| 0xA2 | SD3 | Fixed length, 8-byte data field | 14 characters |
| 0xDC | SD4 | Token telegram | 3 characters |
| 0xE5 | SC | Short acknowledgement | 1 character |

```mermaid
flowchart TD
    A["First character received"] --> B{"Value?"}
    B -- "0x10" --> C["SD1: DA SA FC FCS ED"]
    B -- "0x68" --> D["SD2: LE LEr SD DA SA FC DSAP SSAP DATA FCS ED"]
    B -- "0xA2" --> E["SD3: DA SA FC DATA 8 bytes FCS ED"]
    B -- "0xDC" --> F["SD4 Token: DA SA"]
    B -- "0xE5" --> G["SC: short acknowledgement"]
    B -- "Other" --> H["Discard and wait for idle"]
```

### SD1: Fixed Length Without Data

SD1 carries a request or response with no payload (for example, a status request or an FDL status answer).

| Offset | Field | Size | Value |
| --- | --- | --- | --- |
| 0 | SD1 | 1 | 0x10 |
| 1 | DA | 1 | Destination address |
| 2 | SA | 1 | Source address |
| 3 | FC | 1 | Function code |
| 4 | FCS | 1 | $(DA + SA + FC) \bmod 256$ |
| 5 | ED | 1 | 0x16 |

Total length is 6 characters. The FCS formula is:

$$FCS = (DA + SA + FC) \bmod 256$$

### SD2: Variable Length With Data

SD2 is the workhorse format for DP cyclic data, parameterization, configuration, and diagnostics.

| Offset | Field | Size | Description |
| --- | --- | --- | --- |
| 0 | SD2 | 1 | 0x68 |
| 1 | LE | 1 | Length of the field from DA through the end of the data unit (DA, SA, FC, optional SAP bytes, and DATA_UNIT) |
| 2 | LEr | 1 | Repeat of LE |
| 3 | SD2 | 1 | 0x68 (repeated) |
| 4 | DA | 1 | Destination address (may carry the extension flag) |
| 5 | SA | 1 | Source address (may carry the extension flag) |
| 6 | FC | 1 | Function code |
| 7 | DSAP | 0 or 1 | Destination SAP, present when DA bit 7 is set |
| 8 | SSAP | 0 or 1 | Source SAP, present when SA bit 7 is set |
| ... | DATA_UNIT | 0 to 244 | Payload |
| n-2 | FCS | 1 | Checksum |
| n-1 | ED | 1 | 0x16 |

The LE field counts DA, SA, FC, any SAP bytes, and the data unit:

$$LE = 3 + n_{SAP} + n_{data}$$

where $n_{SAP} \in \{0, 1, 2\}$. The total number of characters on the wire is:

$$N_{chars} = LE + 6$$

(the four leading characters SD2, LE, LEr, SD2, plus the FCS and ED). For a Data_Exchange with no SAP bytes, $LE = 3 + n_{data}$ and the total is $9 + n_{data}$ characters.

The FCS covers DA through the last data byte:

$$FCS = \left(DA + SA + FC + \sum_{i} DATA_i + \text{(SAP bytes, if present)}\right) \bmod 256$$

**Key Points**

- LE ranges from 4 to 249, so the maximum SD2 telegram is 255 characters. With two SAP bytes this leaves up to 246 bytes of data unit, and without SAP bytes up to 246 as well, though DP profiles generally cap cyclic user data at 244 bytes per direction.
- The repeated LE and repeated SD2 provide early plausibility checks: a receiver rejects a frame whose LE and LEr differ.
- A request with DSAP/SSAP is addressed to a specific service. Cyclic Data_Exchange uses the default SAP (no SAP bytes), which keeps the overhead at 9 characters.

### SD3: Fixed Length With 8 Data Bytes

| Offset | Field | Size | Value |
| --- | --- | --- | --- |
| 0 | SD3 | 1 | 0xA2 |
| 1 | DA | 1 | Destination address |
| 2 | SA | 1 | Source address |
| 3 | FC | 1 | Function code |
| 4 to 11 | DATA | 8 | Fixed 8-byte data unit |
| 12 | FCS | 1 | $(DA + SA + FC + \sum DATA_i) \bmod 256$ |
| 13 | ED | 1 | 0x16 |

Total length is 14 characters. SD3 is rarely used in DP, mainly for fixed 8-byte payloads such as some Global_Control or special services in certain stacks [Unverified; usage depends on the stack].

### SD4: Token Telegram

The token is passed between masters in a multi-master network.

| Offset | Field | Size | Value |
| --- | --- | --- | --- |
| 0 | SD4 | 1 | 0xDC |
| 1 | DA | 1 | Address of the next token holder |
| 2 | SA | 1 | Address of the sender |

Total length is 3 characters. The token telegram has no FC, FCS, or ED.

### SC: Short Acknowledgement

A single character, 0xE5, acknowledges a request that needs no data in return. It is sent by the responder after the minimum station delay and carries no addresses.

### Address Field Details

The DA and SA fields are one byte each, and bit 7 has a special meaning.

| Bit | Meaning in DA / SA |
| --- | --- |
| 7 (0x80) | Extension flag: 1 = a SAP byte follows in the data section (DSAP for DA, SSAP for SA); 0 = default SAP |
| 0 to 6 | Station address 0 to 125; 127 (0x7F) is the broadcast address used in DA |

**Key Points**

- Valid station addresses are 0 to 125. 126 is reserved for default commissioning of new devices (Set_Slave_Add) and is not for normal operation. 127 is broadcast.
- With a broadcast DA (127), no response is returned. Global_Control telegrams are typically sent to 127 with the extension flag set for the global-control SAP.
- Because the bit 7 flag is part of the byte, the checksum is computed over the byte as transmitted, including the flag.

### Function Code (FC) Field

The FC byte indicates the frame type and carries flow-control bits.

```text
Bit:   7      6      5        4        3 2 1 0
      +------+------+--------+--------+--------+
|  0   | Req  | FCV/   | FCB/   | Func   |
|      | /Res | Stn    | Stn    |  code  |
      +------+------+--------+--------+--------+
```

For a **request** (bit 6 = 1):

| Bits | Name | Meaning |
| --- | --- | --- |
| 7 | Reserved | 0 |
| 6 | Frame type | 1 = request |
| 5 | FCB | Frame Count Bit, toggles with each new request to a given responder |
| 4 | FCV | Frame Count Bit Valid: 1 = FCB is evaluated, 0 = FCB ignored |
| 3 to 0 | Function | Request function code |

For a **response** (bit 6 = 0):

| Bits | Name | Meaning |
| --- | --- | --- |
| 5 to 4 | Station type | 00 = passive station (slave), 01 = master not ready to enter the token ring, 10 = master ready to enter the token ring, 11 = master in the token ring |
| 3 to 0 | Function | Response code |

#### Common Request Function Codes (Low Nibble)

| Code | Name | Use |
| --- | --- | --- |
| 0x0 | Time Event | Reserved |
| 0x3 | SDA low | Send Data with Acknowledge, low priority |
| 0x4 | SDN low | Send Data with No acknowledge, low priority |
| 0x5 | SDA high | Send Data with Acknowledge, high priority |
| 0x6 | SDN high | Send Data with No acknowledge, high priority (used for Global_Control) |
| 0x7 | MSRD | Request FDL status |
| 0x9 | Request FDL Status | Poll a station's FDL state and type |
| 0xC | SRD low | Send and Request Data, low priority |
| 0xD | SRD high | Send and Request Data, high priority (used for DP Data_Exchange) |
| 0xE | Ident | Request identification |
| 0xF | LSAP status | Request LSAP status |

[Unverified] Some of the low-nibble assignments above (notably 0x0, 0x7, 0xE, 0xF) are rarely seen on a DP bus and are listed for completeness. Check IEC 61158-4 Type 3 for the authoritative table.

#### Common Response Function Codes (Low Nibble)

| Code | Meaning |
| --- | --- |
| 0x0 | OK, acknowledgement positive |
| 0x1 | User error (UE) |
| 0x2 | No resource for send data (RR) |
| 0x3 | No service activated (RS) |
| 0x8 | DL, data low (response with data, no more high-priority data waiting) |
| 0x9 | NR, no response data available |
| 0xA | DH, data high (response with data, high-priority data waiting; used to signal diagnostics) |
| 0xC | RDL, response with data low, resource unavailable |
| 0xD | RDH, response with data high, resource unavailable |

**Key Points**

- A typical DP Data_Exchange request from a master to a slave has FC = 0x7D or 0x5D, depending on FCB and FCV: SRD high (0x0D) with FCV = 1 (bit 4 = 0x10), request bit (0x40), and the FCB toggling (bit 5 = 0x20). So the values 0x5D and 0x7D alternate.
- A slave response with data commonly uses FC = 0x08 (DL, passive station), or 0x0A (DH) when it wants the master to read diagnostics.
- The FCB toggling lets a responder distinguish a new request from a retry. A repeated request keeps the same FCB, and the responder resends its last response.

### Service Access Points (SAPs)

DP services are selected by SAPs in the DSAP and SSAP bytes (present when bit 7 of the corresponding address is set).

#### DP Slave SAPs (DSAP)

| SAP (decimal) | SAP (hex) | Service |
| --- | --- | --- |
| default (none) | n/a | Data_Exchange (cyclic I/O) |
| 53 | 0x35 | Master-to-master (MS0 / MS2 related, DP-V1 class 2 connection) [Unverified; vendor-specific usage] |
| 54 | 0x36 | Master-to-master SAP, address/slave takeover [Unverified] |
| 55 | 0x37 | Set_Slave_Add (change station address) |
| 56 | 0x38 | Read_Inputs |
| 57 | 0x39 | Read_Outputs |
| 58 | 0x3A | Global_Control |
| 59 | 0x3B | Get_Cfg (read configuration) |
| 60 | 0x3C | Slave_Diagnosis (Slave_Diag) |
| 61 | 0x3D | Set_Prm (parameterization) |
| 62 | 0x3E | Chk_Cfg (check configuration) |

**Key Points**

- Cyclic Data_Exchange uses no SAP bytes, which minimizes overhead on every cycle.
- Acyclic DP-V1 services (read, write, alarm acknowledge) use SD2 telegrams with Function Code extensions inside the data unit, and a master Class 1 uses the default SAP while a Class 2 master uses dedicated SAPs [Inference; the exact SAP assignment depends on the profile and stack].
- The SSAP in a request typically identifies the master's service (for example, 62 for a Class 1 master's service, and 50 for slave-to-master related services [Unverified]). Always confirm with a bus analyzer on the target stack.

### Worked Frame Examples

All values are hexadecimal unless noted. The slave address is 5 and the master address is 2.

#### Example 1: Slave_Diag Request (SD2 With SAP)

The master requests diagnostics from slave 5 through the Slave_Diagnosis SAP (60 = 0x3C). Because both addresses carry the extension flag, one SAP byte follows in each direction.

| Field | Value | Note |
| --- | --- | --- |
| SD2 | 68 | Start |
| LE | 05 | DA + SA + FC + DSAP + SSAP = 5 |
| LEr | 05 | Repeat |
| SD2 | 68 | Start repeated |
| DA | 85 | 0x80 + 5 (extension flag set) |
| SA | 82 | 0x80 + 2 (extension flag set) |
| FC | 6D | Request (0x40) + FCB (0x20) + FCV (0x10)... see note below |
| DSAP | 3C | Slave_Diagnosis |
| SSAP | 3E | Master service SAP [Unverified] |
| FCS | computed | $(DA + SA + FC + DSAP + SSAP) \bmod 256$ |
| ED | 16 | End |

Using FC = 0x6D, which is Request (0x40) + FCB (0x20) + SRD high (0x0D), with FCV left clear:

$$FCS = (0x85 + 0x82 + 0x6D + 0x3C + 0x3E) \bmod 256 = 0x1A6 \bmod 256 = 0xA6$$

So the telegram bytes on the wire are:

```text
68 05 05 68 85 82 6D 3C 3E A6 16
```

(11 characters, consistent with $N_{chars} = LE + 6 = 11$.)

#### Example 2: Data_Exchange Request (SD2 Without SAP)

The master sends 4 output bytes (0x11 0x22 0x33 0x44) to slave 5 with the default SAP.

| Field | Value | Note |
| --- | --- | --- |
| SD2 | 68 | Start |
| LE | 07 | DA + SA + FC + 4 data = 7 |
| LEr | 07 | Repeat |
| SD2 | 68 | Start repeated |
| DA | 05 | Slave 5, no extension |
| SA | 02 | Master 2, no extension |
| FC | 5D | Request + FCV + SRD high, FCB = 0 |
| DATA | 11 22 33 44 | Output data |
| FCS | computed | $(05 + 02 + 5D + 11 + 22 + 33 + 44) \bmod 256$ |
| ED | 16 | End |

$$FCS = (0x05 + 0x02 + 0x5D + 0x11 + 0x22 + 0x33 + 0x44) \bmod 256 = 0x10E \bmod 256 = 0x0E$$

Wire bytes:

```text
68 07 07 68 05 02 5D 11 22 33 44 0E 16
```

The total is 13 characters, which matches $9 + n_{data} = 13$.

The slave answers with an SD2 response carrying, for example, 2 input bytes (0xAA 0xBB) and FC = 0x08 (passive station, DL):

$$LE = 3 + 2 = 5,\quad FCS = (0x02 + 0x05 + 0x08 + 0xAA + 0xBB) \bmod 256 = 0x16A \bmod 256 = 0x6A$$

(In the response the destination is the master and the source is the slave, so DA = 02 and SA = 05.)

```text
68 05 05 68 02 05 08 AA BB 6A 16
```

#### Example 3: Short Acknowledgement and Token

```text
E5                 ; SC: positive short acknowledgement
DC 03 02           ; SD4: master 2 passes the token to master 3
10 05 02 49 xx 16  ; SD1: FDL status request, FC = 0x49 [value illustrative]
```

The SD1 FCS (`xx`) is computed as $(05 + 02 + 49) \bmod 256 = 0x50$, so the telegram is `10 05 02 49 50 16`.

### DP Service Telegrams

#### Slave State Machine and Startup Sequence

A DP Class 1 master brings each slave from power-up to cyclic exchange.

```mermaid
sequenceDiagram
    participant M as DP Master Class 1
    participant S as DP Slave
    M->>S: Slave_Diag request (SAP 60)
    S-->>M: Slave_Diag response (Prm_Req, Cfg_Fault flags set)
    M->>S: Set_Prm (SAP 61), parameters and lock
    S-->>M: SC 0xE5
    M->>S: Chk_Cfg (SAP 62), expected configuration
    S-->>M: SC 0xE5
    M->>S: Slave_Diag request (SAP 60)
    S-->>M: Slave_Diag response (ready, no faults)
    loop Cyclic
        M->>S: Data_Exchange request (outputs)
        S-->>M: Data_Exchange response (inputs and status)
    end
```

#### Slave_Diag Response Data

The standard diagnostic block is 6 bytes, optionally followed by extended diagnostics.

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Station_Status_1 | Bit 0 Station_Non_Existent, bit 1 Station_Not_Ready, bit 2 Cfg_Fault, bit 3 Ext_Diag, bit 4 Not_Supported, bit 5 Invalid_Slave_Response, bit 6 Prm_Fault, bit 7 Master_Lock |
| 2 | Station_Status_2 | Bit 0 Prm_Req, bit 1 Stat_Diag, bit 2 fixed to 1, bit 3 WD_On, bit 4 Freeze_Mode, bit 5 Sync_Mode, bit 6 reserved, bit 7 Deactivated |
| 3 | Station_Status_3 | Bit 7 Ext_Diag_Overflow, other bits reserved |
| 4 | Master_Add | Address of the master that parameterized this slave (0xFF if none) |
| 5 to 6 | Ident_Number | 16-bit manufacturer identifier (high byte first) |
| 7 onward | Extended diagnostics | Optional, variable length |

Extended diagnostics are organized as typed blocks: device-related diagnostics (header 0b00 in the top bits of the length/type byte), identifier-related diagnostics (0b01), and channel-related diagnostics (0b10). The exact block structure depends on the profile (DP-V0, DP-V1 status messages and alarms, PA profile).

#### Set_Prm Data (SAP 61)

The parameterization data unit has a 7-byte standard header followed by user parameters.

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Station_Status | Bit 7 Lock_Req, bit 6 Unlock_Req, bit 5 Sync_Req, bit 4 Freeze_Req, bit 3 WD_On |
| 2 | WD_Fact_1 | Watchdog factor 1 (1 to 255) |
| 3 | WD_Fact_2 | Watchdog factor 2 (1 to 255) |
| 4 | Min_Tsdr | Minimum station delay, in bit times (0 = default) |
| 5 to 6 | Ident_Number | Device identifier, must match the slave |
| 7 | Group_Ident | Group assignment bit mask for Sync and Freeze |
| 8 onward | User_Prm_Data | Device-specific parameters (DP-V1 slaves use the first bytes for DPV1_Status_1/2/3) |

The slave watchdog time is the product of the two factors and the 10 ms base unit:

$$T_{WD} = 10\ \text{ms} \times WD\_Fact\_1 \times WD\_Fact\_2$$

For example, factors 10 and 20 give $T_{WD} = 2$ s.

#### Chk_Cfg Data (SAP 62)

The configuration data is a list of **configuration identifier bytes**, one or more per module or slot. In the compact format, an identifier encodes the data direction and length.

| Bits | Meaning |
| --- | --- |
| 7 to 6 | I/O direction: 01 = input, 10 = output, 11 = input and output |
| 5 | Consistency: 0 = by byte or word, 1 = over the whole module |
| 4 | Format: 0 = byte, 1 = word |
| 3 to 0 | Length minus 1 (0 to 15, so 1 to 16 bytes/words) |

For example, 0x23 means 1x Input, byte format... see the decoding below.

$$0x23 = 0010\,0011_2$$

Here bits 7 to 6 are `00` (special identifier format), so 0x23 is not a compact-format example. Use 0x13 = `0001 0011`... the decoding below uses an unambiguous value: 0x21 = `0010 0001`, bits 7-6 = `00`, which again falls into the special-identifier format. A correct compact example is **0x21 is invalid; 0x41 = `0100 0001`**, which means input, byte format, length 1+1 = 2 bytes.

**Example: Decoding 0x41, 0x81, 0xC1**

| Value | Binary | Meaning |
| --- | --- | --- |
| 0x41 | 0100 0001 | Input, 2 bytes, byte consistency |
| 0x81 | 1000 0001 | Output, 2 bytes, byte consistency |
| 0xC1 | 1100 0001 | Input and output, 2 bytes each |

Special identifier formats (bits 5 to 4 non-zero with bits 7 to 6 = 00 for "special" use, with a header byte followed by length bytes) are used for modules larger than 16 units or with manufacturer-specific data. See the GSD `Module` keywords for the identifiers a particular device expects.

#### Global_Control (SAP 58)

Global_Control is sent with DA = 127 (broadcast) and SDN high, with no response. The data unit has two bytes.

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Control_Command | Bit 1 Clear_Data, bit 2 Unfreeze, bit 3 Freeze, bit 4 Unsync, bit 5 Sync |
| 2 | Group_Select | Group mask; 0 addresses all slaves |

Sync latches outputs at the slaves until the next Sync command, so outputs of several slaves update simultaneously. Freeze latches inputs so that several slaves present a consistent input image taken at the same instant.

#### Set_Slave_Add (SAP 55)

Changes the station address of a slave that supports it (including address 126, the default for new devices). The data unit carries the new address, the Ident_Number, and a flag that determines whether the change is permanent.

| Byte | Content |
| --- | --- |
| 1 | New_Slave_Address |
| 2 to 3 | Ident_Number |
| 4 | No_Add_Chg flag (1 = address may not be changed again by this service) |
| 5 onward | Optional user data |

#### Read_Inputs and Read_Outputs (SAP 56, 57)

Return the slave's current input or output process image without a prior Data_Exchange. They are used by a Class 2 master (engineering tool) for monitoring. The response data length equals the configured input or output length.

### DP-V1 Acyclic Telegrams

DP-V1 extends DP with acyclic read/write and alarm services. The request header sits at the start of the SD2 data unit, and the layout below reflects the commonly documented MS1/MS2 form.

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Function_Num | 0x5E = Read, 0x5F = Write, 0x48 = Data_Transport [Unverified; verify in IEC 61158-6] |
| 2 | Slot_Number | Module slot (0 to 254) |
| 3 | Index | Data record index (0 to 255) |
| 4 | Length | Requested or provided data length in bytes |
| 5 onward | Data | Present in a write request and a read response |

A negative response replaces Function_Num with a value that has bit 7 set (for example 0xDE for a read error) and carries error codes such as Error_Decode, Error_Code_1, Error_Code_2.

**Key Points**

- DP-V1 acyclic traffic is interleaved with cyclic traffic. The master inserts it in the remaining time of the target token rotation, so heavy acyclic traffic lengthens the cycle.
- A Class 1 master (the PLC) can read and write acyclic records over its existing cyclic connection. A Class 2 master (engineering tool) uses a separate connection established through the Initiate service on the MS2 SAP.
- Alarms are signalled through diagnostic telegrams (the slave answers with DH and the master reads the alarm data), then acknowledged by an Alarm_Acknowledge write.

### Token Passing and Bus Access

In a multi-master network, masters pass a logical token in ascending address order, forming a **logical token ring**. A master holding the token may communicate with its slaves until the token holding time expires. The remaining time in the target rotation time $T_{TR}$ is available for low-priority traffic and GAP maintenance.

```mermaid
stateDiagram-v2
    [*] --> Listen_Token
    Listen_Token --> Active_Idle: Token ring observed
    Active_Idle --> Use_Token: Token telegram received (SD4, DA = own)
    Use_Token --> Check_Access_Time: Send high priority requests
    Check_Access_Time --> Pass_Token: Time left is zero or no more work
    Check_Access_Time --> Use_Token: Time left, low priority work
    Pass_Token --> Check_Token_Pass: Send SD4 to next master (NS)
    Check_Token_Pass --> Active_Idle: Next master acknowledged by bus activity
    Check_Token_Pass --> Pass_Token: No activity, retry
    Active_Idle --> Listen_Token: Timeout, token lost
```

The timing of the rotation is governed by:

$$T_{RR} \le T_{TR}\quad\text{(target)}$$

where $T_{RR}$ is the real token rotation time. The time a master may spend on low-priority traffic at each token receipt is:

$$T_{TH} = T_{TR} - T_{RR}$$

If $T_{TH} \le 0$, the master may only send one high-priority request per token visit.

**Key Points**

- A master with an address gap ("GAP") periodically polls the addresses between itself and its next master using FDL status requests (SD1 with FC for Request FDL Status), to find new masters that want to join the ring. This is governed by the GAP update factor (GUD) and the highest station address (HSA).
- Token loss is recovered by a timeout (time-out time $T_{TO}$ derived from the slot time and the station address), after which the master with the lowest address regenerates the token.
- A single-master DP system still uses the same FDL, but the token only circulates to itself, so token telegrams are normally not seen.

### Error Detection and Telegram Validation

A receiver validates a telegram in several stages and discards it on the first failure.

| Check | Applies to | Failure cause |
| --- | --- | --- |
| Start delimiter value | All formats | Noise, wrong format |
| Character parity and stop bit | Every character | Bit error, baud mismatch |
| No inter-character gap | Every character | Collision, noise, a faulty transceiver |
| LE equals LEr and SD2 repeated | SD2 | Corruption in the header |
| Length consistency | SD2 | Truncated or extended frame |
| FCS | SD1, SD2, SD3 | Corrupted payload |
| End delimiter 0x16 | SD1, SD2, SD3 | Truncated or corrupted frame |
| Destination address match | All | Not addressed to this station |

The 8-bit arithmetic sum is a weaker error check than a CRC, but the 11-bit even-parity characters add a per-character check, and the combined parity, length, FCS, and delimiter checks give a Hamming distance of 4 for the telegram as a whole [Unverified; stated in PNO and literature, the exact figure depends on the frame type].

**Example: Telegram Builder and Parser**

```python
CHAR_BITS = 11


def parity_even(byte):
    return bin(byte).count("1") % 2


def fcs(body):
    return sum(body) & 0xFF


def build_sd1(da, sa, fc):
    return bytes([0x10, da, sa, fc, fcs([da, sa, fc]), 0x16])


def build_sd2(da, sa, fc, data=b"", dsap=None, ssap=None):
    body = [da, sa, fc]
    if dsap is not None:
        body.append(dsap)
    if ssap is not None:
        body.append(ssap)
    body += list(data)
    le = len(body)
    return bytes([0x68, le, le, 0x68] + body + [fcs(body), 0x16])


def parse(frame):
    sd = frame[0]
    if sd == 0xE5:
        return {"type": "SC"}
    if sd == 0xDC:
        return {"type": "TOKEN", "da": frame[1], "sa": frame[2]}
    if sd == 0x10:
        da, sa, fc, chk, ed = frame[1:6]
        if ed != 0x16 or chk != fcs([da, sa, fc]):
            raise ValueError("SD1 check failed")
        return {"type": "SD1", "da": da, "sa": sa, "fc": fc}
    if sd == 0x68:
        le, ler, sd2 = frame[1], frame[2], frame[3]
        if le != ler or sd2 != 0x68:
            raise ValueError("SD2 header mismatch")
        body = frame[4:4 + le]
        chk, ed = frame[4 + le], frame[5 + le]
        if ed != 0x16 or chk != fcs(body):
            raise ValueError("SD2 check failed")
        da, sa, fc = body[0], body[1], body[2]
        rest = body[3:]
        dsap = ssap = None
        if da & 0x80:
            dsap, rest = rest[0], rest[1:]
        if sa & 0x80:
            ssap, rest = rest[0], rest[1:]
        return {"type": "SD2", "da": da & 0x7F, "sa": sa & 0x7F, "fc": fc,
                "dsap": dsap, "ssap": ssap, "data": bytes(rest)}
    raise ValueError(f"Unknown start delimiter 0x{sd:02X}")


req = build_sd2(0x05, 0x02, 0x5D, bytes([0x11, 0x22, 0x33, 0x44]))
print("Request :", req.hex(" ").upper())
print("Parsed  :", parse(req))
print("SD1     :", build_sd1(0x05, 0x02, 0x49).hex(" ").upper())
print("Token   :", bytes([0xDC, 0x03, 0x02]).hex(" ").upper())
```

**Output**

```text
Request : 68 07 07 68 05 02 5D 11 22 33 44 0E 16
Parsed  : {'type': 'SD2', 'da': 5, 'sa': 2, 'fc': 93, 'dsap': None, 'ssap': None, 'data': b'\x11"3D'}
SD1     : 10 05 02 49 50 16
Token   : DC 03 02
```

### Telegram Length and Cycle-Time Impact

The bit cost of an SD2 exchange (request plus response) follows directly from the character counts, with $T_{SDR}$ and $T_{ID1}$ idle gaps added:

$$B_{exchange} = 11\left[(9 + n_{out}) + (9 + n_{in})\right] + T_{SDR} + T_{ID1}$$

The 9 characters of fixed overhead per direction mean small payloads are inefficient, and per-slave overhead dominates for I/O of 1 to 4 bytes.

| Payload (out + in) | Characters (req + resp) | Bits (excluding gaps) |
| --- | --- | --- |
| 1 + 1 byte | 20 | 220 |
| 4 + 4 bytes | 26 | 286 |
| 16 + 16 bytes | 50 | 550 |
| 64 + 64 bytes | 146 | 1606 |
| 244 + 244 bytes | 506 | 5566 |

**Key Points**

- Combining small I/O into fewer, larger modules on fewer slaves reduces overhead and shortens the cycle.
- Extended-diagnostics-heavy slaves that answer with DH repeatedly cause additional diagnostic reads, which lengthen the cycle.
- Acyclic DP-V1 traffic adds SD2 telegrams with 4-byte headers, plus their own gaps, so large records at low baud rates take many milliseconds.

### Analyzing Telegrams

A bus analyzer or a protocol-aware capture decodes telegrams in this order: start delimiter, length fields, addresses and flags, function code, SAPs, data unit, and checksum.

| Observation | Interpretation |
| --- | --- |
| Repeated identical SD2 to one address with no response | Slave absent, wrong address, or response lost; the master retries up to the retry limit |
| Response FC with DH (0x0A) | Slave has high-priority data (diagnostic or alarm) pending, and the master should read Slave_Diag next |
| Response with NR (0x09) or RS (0x03) | Slave has no data or service not activated; check configuration and SAP activation |
| Frequent SD1 FDL status requests | GAP maintenance, check GUD and HSA settings |
| Token telegrams appear repeatedly with no data | Idle multi-master ring or lost slave traffic |
| FCS or parity errors rising | Physical layer problem: termination, shielding, cabling, or baud rate mismatch |

### Troubleshooting Telegram-Level Problems

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Slave never leaves parameterization | Ident_Number mismatch, wrong Chk_Cfg identifiers | Compare the master configuration with the slave's GSD and with Slave_Diag flags (Prm_Fault, Cfg_Fault) |
| Slave reports Master_Lock | Another master has locked the slave | Release the lock or check the master address in Master_Add |
| Intermittent telegram repeats | Reflections, missing termination, EMC | Analyze signal quality and the repeat counter, and inspect the physical layer |
| Slave watchdog trips | Cycle time exceeds $T_{WD}$ | Recompute the cycle time and raise the watchdog factors |
| Global_Control commands ignored | Wrong group mask, slave does not support Sync/Freeze | Check the GSD for `Sync_Mode_supp`, `Freeze_Mode_supp`, and the group configuration |
| Two masters conflict | Overlapping slave ownership or duplicate addresses | Check Master_Add in Slave_Diag, address assignment, and token ring structure |

### Conclusion

PROFIBUS telegram formats are compact and efficient by design. Five frames (SD1, SD2, SD3, SD4, and the single-character SC) cover all bus traffic, with DP functions selected by SAPs and function codes inside SD2 telegrams. The layered validation, comprising 11-bit parity characters, repeated length fields, an 8-bit FCS, and fixed end delimiters, gives robust detection of corrupted telegrams. The practical consequences are that the cycle time depends on per-slave telegram overhead, that diagnostics and acyclic services use the same frame structures as cyclic data, and that accurate decoding of SD, FC, SAP, and data fields is the main skill used in bus analysis.

**Related Topics**

- PROFIBUS FDL services and token-passing protocol
- DP-V0, DP-V1, and DP-V2 services (isochronous mode and slave-to-slave communication)
- GSD file structure and keywords
- Slave diagnostics, extended diagnostics, and alarms
- Bus timing parameters and cycle-time optimization
- PROFIBUS PA telegrams and the PA device profile
- Bus analyzers and telegram capture tools
- PROFIsafe safety telegram layer
- Multi-master configurations and the logical token ring