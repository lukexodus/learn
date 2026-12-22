## DP-V0 Cyclic Data Exchange


DP-V0 is the base functional level of PROFIBUS DP (Decentralized Periphery), standardized in IEC 61158 / IEC 61784-1 CPF 3 and originally in EN 50170. Its core function is **cyclic data exchange**: a Class 1 master polls each configured slave in a fixed list, sends the slave's output data in a request, and receives its input data in the response. This repeats continuously. This reference covers the roles and limits, the Data_Exchange telegram, the slave and master state machines, parameterization and configuration, process-image layout, diagnostics, Sync/Freeze, watchdog behavior, failure handling, cycle-time calculation, GSD content, and troubleshooting.

**Note:** Values follow the PROFIBUS specification and common PNO documentation. Reserved codes, state-transition details, and default parameters can vary by device, stack, and firmware. Verify them against the device documentation and a bus capture.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| DPM1 (DP master Class 1) | The cyclic master, typically a PLC. It parameterizes slaves and exchanges I/O data with them. |
| DPM2 (DP master Class 2) | An engineering, diagnostic, or commissioning master. It reads data but does not run the cyclic exchange. |
| DP slave | A passive station (field I/O, drive, transmitter) that answers only when addressed. |
| FDL | Fieldbus Data Link, the Layer 2 that handles framing, token passing, and master/slave polling. |
| SRD | Send and Request Data, the FDL service that carries a request and its response in one transaction. Data_Exchange uses SRD with high priority. |
| SAP | Service Access Point, an extension of the address that selects a service on the slave. Cyclic data uses the default SAP, meaning no SAP bytes are present. |
| GSD | Device description file (General Station Description) that lists a slave's identity, supported rates, timing, and modules. |
| Ident_Number | A 16-bit device identifier assigned by the PNO. It must match between master configuration and slave. |
| Process image | The ordered sequence of input and output bytes defined by the slave's configuration, mapped into the master's I/O memory. |
| Character | An 11-bit UART frame (1 start, 8 data, 1 even parity, 1 stop). |

### DP-V0 Scope and Limits

| Item | Value |
| --- | --- |
| Station addresses | 0 to 125 for operation. 126 is the default for unaddressed devices and 127 is broadcast. |
| Stations per segment | 32 RS-485 transceivers |
| User data per slave, inputs | up to 244 bytes |
| User data per slave, outputs | up to 244 bytes |
| User data per slave, combined | up to 368 bytes (inputs plus outputs) |
| Slave diagnostic data | up to 244 bytes (6 standard bytes plus extended diagnostics) |
| Services | Data_Exchange, Slave_Diag, Set_Prm, Chk_Cfg, Get_Cfg, Global_Control, Read_Inputs, Read_Outputs, Set_Slave_Add |
| Not in DP-V0 | Acyclic Read/Write, alarms (DP-V1); isochronous mode and slave-to-slave communication (DP-V2) |

**Key Points**

- A slave is "owned" by exactly one Class 1 master after it is parameterized. Other masters can read diagnostics and process images but cannot write outputs.
- Each slave uses one SRD transaction per cycle, so the cycle time scales with the number of slaves and their data volume.
- The PLC program scan and the DP cycle are generally asynchronous. The master stores the latest inputs and outputs in a process image that the PLC accesses at its own pace.

### Cyclic Exchange Principle

The master walks through its poll list in a fixed order. For each slave it sends one request containing the output bytes and receives one response containing the input bytes. After the last slave it starts again with the first.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="t1">
<title id="t1">DP-V0 Cyclic Polling Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">DP-V0 Cyclic Polling Timeline (svg_diagram)</text>
<rect x="30" y="80" width="80" height="50" fill="#1f6fb2" stroke="#000000" />
<text x="70" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Req S1</text>
<rect x="110" y="80" width="30" height="50" fill="#dddddd" stroke="#000000" />
<text x="125" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TSDR</text>
<rect x="140" y="80" width="80" height="50" fill="#2a8a3e" stroke="#000000" />
<text x="180" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Resp S1</text>
<rect x="220" y="80" width="35" height="50" fill="#dddddd" stroke="#000000" />
<text x="237" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TID1</text>
<rect x="255" y="80" width="80" height="50" fill="#1f6fb2" stroke="#000000" />
<text x="295" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Req S2</text>
<rect x="335" y="80" width="30" height="50" fill="#dddddd" stroke="#000000" />
<text x="350" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TSDR</text>
<rect x="365" y="80" width="80" height="50" fill="#2a8a3e" stroke="#000000" />
<text x="405" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Resp S2</text>
<rect x="445" y="80" width="35" height="50" fill="#dddddd" stroke="#000000" />
<text x="462" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TID1</text>
<rect x="480" y="80" width="80" height="50" fill="#1f6fb2" stroke="#000000" />
<text x="520" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Req S3</text>
<rect x="560" y="80" width="30" height="50" fill="#dddddd" stroke="#000000" />
<text x="575" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TSDR</text>
<rect x="590" y="80" width="80" height="50" fill="#2a8a3e" stroke="#000000" />
<text x="630" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#ffffff">Resp S3</text>
<rect x="670" y="80" width="35" height="50" fill="#dddddd" stroke="#000000" />
<text x="687" y="110" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#000000">TID1</text>
<text x="728" y="110" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#000000">...</text>
<line x1="30" y1="150" x2="255" y2="150" stroke="#000000" stroke-width="1.5" />
<line x1="30" y1="144" x2="30" y2="156" stroke="#000000" stroke-width="1.5" />
<line x1="255" y1="144" x2="255" y2="156" stroke="#000000" stroke-width="1.5" />
<text x="142" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">One exchange with slave 1</text>
<text x="142" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Req + TSDR + Resp + TID1</text>
<text x="380" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">DP cycle = sum of all slave exchanges, then the poll list repeats from slave 1</text>
<rect x="150" y="248" width="14" height="14" fill="#1f6fb2" stroke="#000000" />
<text x="170" y="260" font-family="sans-serif" font-size="11" fill="#000000">Master request (outputs)</text>
<rect x="330" y="248" width="14" height="14" fill="#2a8a3e" stroke="#000000" />
<text x="350" y="260" font-family="sans-serif" font-size="11" fill="#000000">Slave response (inputs)</text>
<rect x="510" y="248" width="14" height="14" fill="#dddddd" stroke="#000000" />
<text x="530" y="260" font-family="sans-serif" font-size="11" fill="#000000">Idle gap</text>
</svg>

```mermaid
flowchart TD
    A["Master in Operate state, token held"] --> B["Select next slave in poll list"]
    B --> C["Send Data_Exchange request with output bytes"]
    C --> D{"Response within slot time?"}
    D -- "Yes" --> E{"Response FC is DH?"}
    E -- "No" --> F["Store input bytes in process image"]
    E -- "Yes" --> G["Store inputs, then schedule Slave_Diag read"]
    G --> F
    D -- "No" --> H{"Retries left?"}
    H -- "Yes" --> C
    H -- "No" --> I["Mark slave failed, set diagnostic flag"]
    I --> J["Slave removed from fast poll list, retried later"]
    F --> K{"Last slave in list?"}
    J --> K
    K -- "No" --> B
    K -- "Yes" --> L["Handle diagnostics, GAP maintenance, token pass"]
    L --> B
```

**Key Points**

- The poll order is fixed by the master's configuration. DP-V0 cycles are deterministic as long as no slave fails and no extra traffic is inserted.
- The master always sends a request even when it has no new output data, because the request also triggers the input response and refreshes the slave watchdog.
- A slave must answer within the configured maximum station delay $T_{SDR,max}$, otherwise the master treats it as a timeout after the slot time $T_{SL}$ expires.

### The Data_Exchange Telegram

Data_Exchange is an SRD request sent with high priority. It uses the default SAP, so the telegram carries no DSAP/SSAP bytes and the address fields have bit 7 clear.

| Direction | Telegram | Function code | Notes |
| --- | --- | --- | --- |
| Master to slave, with outputs | SD2 (0x68), 9 + $n_{out}$ characters | 0x5D or 0x7D | Request (0x40) + FCV (0x10) + FCB (0x20 or 0) + SRD high (0x0D) |
| Master to slave, no outputs | SD1 (0x10), 6 characters | 0x5D or 0x7D | Typical for input-only modules [Unverified; stack-dependent] |
| Slave to master, with inputs | SD2, 9 + $n_{in}$ characters | 0x08 (DL) or 0x0A (DH) | Passive-station response; DH signals pending diagnostics |
| Slave to master, no inputs | SC (0xE5), 1 character | n/a | Typical for output-only modules [Unverified; stack-dependent] |

SD2 layout (from the telegram format of FDL):

```text
68 LE LE 68 DA SA FC [data bytes] FCS 16
```

$$LE = 3 + n_{data}, \qquad N_{chars} = LE + 6, \qquad FCS = \Big(DA + SA + FC + \sum DATA_i\Big) \bmod 256$$

#### Frame Count Bit and Frame Count Valid

The FCB toggles with each new request to a given slave, and FCV tells the slave whether to evaluate it. If a request is repeated after a missing response, the master keeps the same FCB. The slave recognizes the repetition and resends its last response instead of acting on the data again. This prevents duplicate processing without a sequence number field.

| FC | Binary | Meaning |
| --- | --- | --- |
| 0x6D | 0110 1101 | Request, FCB = 1, FCV = 0, SRD high (typically the first request to a slave) |
| 0x5D | 0101 1101 | Request, FCB = 0, FCV = 1, SRD high |
| 0x7D | 0111 1101 | Request, FCB = 1, FCV = 1, SRD high |

#### Slave Response Function Codes

| FC | Name | Meaning |
| --- | --- | --- |
| 0x08 | DL | Data low: response with data, no high-priority data pending |
| 0x0A | DH | Data high: response with data, diagnostics pending |
| 0x09 | NR | No response data available |
| 0x03 | RS | Service or SAP not activated |
| 0x02 | RR | No resource available to answer |
| 0x00 | OK | Positive acknowledgement |

#### Wire Examples

Master address 2, slave address 5, all values hexadecimal. The slave is configured as in the process-image example further below: 3 output bytes and 5 input bytes.

| Telegram | Bytes |
| --- | --- |
| Request 1 (outputs 3C 12 34, FCB = 0) | `68 06 06 68 05 02 5D 3C 12 34 E6 16` |
| Response 1 (inputs A5 00 00 03 E8) | `68 08 08 68 02 05 08 A5 00 00 03 E8 9F 16` |
| Request 2 (same outputs, FCB = 1) | `68 06 06 68 05 02 7D 3C 12 34 06 16` |

Checksum workings:

$$FCS_{req1} = (05 + 02 + 5D + 3C + 12 + 34)_{16} \bmod 256 = 0xE6$$



$$FCS_{resp1} = (02 + 05 + 08 + A5 + 00 + 00 + 03 + E8)_{16} \bmod 256 = 0x19F \bmod 256 = 0x9F$$

The request contains 12 characters and the response 14, so the exchange occupies $11 \times 26 = 286$ bit times of telegram content plus the station delay and idle gaps.

### Process Image and Data Layout

The byte layout of the cyclic telegrams is defined by the **configuration data** that the master sends in the Chk_Cfg service. The data is a list of configuration identifier bytes, one per module or slot. The slave compares the list with its own expected configuration and rejects a mismatch with a Cfg_Fault flag.

#### Compact Configuration Identifier (Bits 5 to 4 Not Zero)

| Bits | Field | Values |
| --- | --- | --- |
| 7 | Consistency | 0 = consistency over the unit (byte or word), 1 = consistency over the whole module length |
| 6 | Format | 0 = length counted in bytes, 1 = length counted in words (2 bytes) |
| 5 to 4 | Direction | 01 = input, 10 = output, 11 = input and output (same length each) |
| 3 to 0 | Length | Number of units minus 1 (so 1 to 16 units) |

Bits 5 to 4 equal to 00 select the **special identifier format**: bits 3 to 0 give the count of manufacturer-specific bytes that follow, and bits 7 to 6 indicate which length bytes follow (output length byte first, then input length byte). Each length byte holds the unit count minus 1 in bits 5 to 0, the word flag in bit 6, and the consistency flag in bit 7. The value 0x00 is used as an empty-slot placeholder.

**Note:** Some secondary sources list the direction, format, and consistency fields in a different bit order. The table above follows the compact identifier definition used in GSD files (for example, 0x93 is 4 bytes of consistent input and 0x20 is one output byte). Cross-check unfamiliar values against the GSD `Module` entries.

| Identifier | Binary | Meaning |
| --- | --- | --- |
| 0x10 | 0001 0000 | 1 input byte |
| 0x20 | 0010 0000 | 1 output byte |
| 0x30 | 0011 0000 | 1 input byte and 1 output byte |
| 0x93 | 1001 0011 | 4 input bytes, consistent over the module |
| 0xA3 | 1010 0011 | 4 output bytes, consistent over the module |
| 0xD1 | 1101 0001 | 2 input words (4 bytes), consistent |
| 0xE0 | 1110 0000 | 1 output word (2 bytes), consistent |

**Key Points**

- Input and output bytes are concatenated in slot order. The first input module occupies the first input bytes of the response, and the first output module occupies the first output bytes of the request.
- Total lengths must stay within the limits of 244 bytes input, 244 bytes output, and 368 bytes combined per slave.
- Consistency over the whole module guarantees that the module's bytes are transferred and presented together. Without it the slave and master only guarantee consistency per byte or word. Some PLC systems need special access functions for consistent data longer than a few bytes (for example, SFC14/SFC15 on Siemens S7) [vendor-specific].
- Byte order inside a multi-byte value is determined by the device and the master software. DP only guarantees that the bytes are delivered in the configured order.

**Example: Mapping a Configuration to the Process Image**

```python
def decode_cfg_id(b):
    kind = (b >> 4) & 0x03          # 1 = input, 2 = output, 3 = in/out, 0 = special
    if kind == 0:
        raise ValueError(f"0x{b:02X}: special identifier format (not handled)")
    unit = 2 if (b & 0x40) else 1   # word or byte
    n = ((b & 0x0F) + 1) * unit     # length in bytes
    return {"in": n if kind in (1, 3) else 0,
            "out": n if kind in (2, 3) else 0,
            "word": unit == 2,
            "consistent": bool(b & 0x80)}


cfg = [0x10, 0x20, 0xD1, 0xE0]
in_off = out_off = 0
for slot, b in enumerate(cfg, start=1):
    d = decode_cfg_id(b)
    print(f"slot {slot}: 0x{b:02X} in={d['in']} out={d['out']} "
          f"in_off={in_off if d['in'] else '-'} "
          f"out_off={out_off if d['out'] else '-'} "
          f"{'word' if d['word'] else 'byte'} "
          f"{'module-consistent' if d['consistent'] else 'unit-consistent'}")
    in_off += d["in"]
    out_off += d["out"]
print(f"Total: {in_off} input bytes, {out_off} output bytes")
```

**Output**

```text
slot 1: 0x10 in=1 out=0 in_off=0 out_off=- byte unit-consistent
slot 2: 0x20 in=0 out=1 in_off=- out_off=0 byte unit-consistent
slot 3: 0xD1 in=4 out=0 in_off=1 out_off=- word module-consistent
slot 4: 0xE0 in=0 out=2 in_off=- out_off=1 word module-consistent
Total: 5 input bytes, 3 output bytes
```

The request therefore carries 3 output bytes (1 from slot 2, 2 from slot 4) and the response carries 5 input bytes (1 from slot 1, 4 from slot 3), which matches the wire examples above.

### Slave State Machine

A DP slave progresses through states before it accepts cyclic data. Only a slave in the Data_Exchange state exchanges process data.

```mermaid
stateDiagram-v2
    [*] --> Power_On
    Power_On --> Wait_Prm: Initialization complete
    Wait_Prm --> Wait_Prm: Set_Prm rejected, Prm_Fault set
    Wait_Prm --> Wait_Cfg: Set_Prm accepted
    Wait_Cfg --> Wait_Cfg: Chk_Cfg rejected, Cfg_Fault set
    Wait_Cfg --> Data_Exchange: Chk_Cfg accepted
    Wait_Cfg --> Wait_Prm: New Set_Prm or watchdog expiry
    Data_Exchange --> Wait_Prm: Watchdog expiry or new Set_Prm
```

| State | Typical accepted services |
| --- | --- |
| Wait_Prm | Slave_Diag, Set_Prm, Set_Slave_Add |
| Wait_Cfg | Slave_Diag, Set_Prm, Chk_Cfg, Get_Cfg |
| Data_Exchange | Data_Exchange, Slave_Diag, Set_Prm, Chk_Cfg, Get_Cfg, Global_Control, Read_Inputs, Read_Outputs |

[Unverified] The exact service matrix and transition on watchdog expiry vary between stacks. A slave that loses its master typically drives its outputs to the safe state and requires re-parameterization before it resumes data exchange.

### Startup: Parameterization and Configuration

The Class 1 master brings each slave from Wait_Prm to Data_Exchange with a fixed handshake.

```mermaid
sequenceDiagram
    participant M as DP Master Class 1
    participant S as DP Slave
    M->>S: Slave_Diag request (DSAP 60)
    S-->>M: Diag response, Prm_Req set, Master_Add = 0xFF
    M->>S: Set_Prm request (DSAP 61)
    S-->>M: SC 0xE5
    M->>S: Chk_Cfg request (DSAP 62)
    S-->>M: SC 0xE5
    M->>S: Slave_Diag request (DSAP 60)
    S-->>M: Diag response, no fault flags, Master_Add = own address
    loop Every cycle
        M->>S: Data_Exchange request with outputs
        S-->>M: Data_Exchange response with inputs
    end
```

The master starts cyclic exchange only when the last diagnostic read shows no Station_Not_Ready, Cfg_Fault, or Prm_Fault, and Master_Add equals its own address.

#### Slave_Diag Standard Bytes

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Station_Status_1 | Bit 0 Station_Non_Existent (set by master), bit 1 Station_Not_Ready, bit 2 Cfg_Fault, bit 3 Ext_Diag, bit 4 Not_Supported, bit 5 Invalid_Slave_Response (set by master), bit 6 Prm_Fault, bit 7 Master_Lock (set by master) |
| 2 | Station_Status_2 | Bit 0 Prm_Req, bit 1 Stat_Diag, bit 2 fixed to 1, bit 3 WD_On, bit 4 Freeze_Mode, bit 5 Sync_Mode, bit 7 Deactivated (set by master) |
| 3 | Station_Status_3 | Bit 7 Ext_Diag_Overflow |
| 4 | Master_Add | Address of the owning master, 0xFF if unparameterized |
| 5 to 6 | Ident_Number | Device identifier, high byte first |
| 7 onward | Extended diagnostics | Optional, up to 244 bytes total |

Wire examples (master 2, slave 5; values illustrative):

| Telegram | Bytes |
| --- | --- |
| Slave_Diag request | `68 05 05 68 85 82 6D 3C 3E EE 16` |
| Diag response while waiting for parameters (status bytes 02 05 00, Master_Add FF, Ident 1A2B) | `68 0B 0B 68 82 85 08 3E 3C 02 05 00 FF 1A 2B D4 16` |

Both addresses carry the extension flag (0x80), so a DSAP and an SSAP follow the function code. The slave echoes the master's SSAP (0x3E, the Class 1 master service) as its DSAP.

#### Set_Prm (DSAP 61)

| Byte | Name | Content |
| --- | --- | --- |
| 1 | Station_Status | Bit 7 Lock_Req, bit 6 Unlock_Req, bit 5 Sync_Req, bit 4 Freeze_Req, bit 3 WD_On |
| 2 | WD_Fact_1 | Watchdog factor 1 (1 to 255) |
| 3 | WD_Fact_2 | Watchdog factor 2 (1 to 255) |
| 4 | Min_Tsdr | Minimum station delay in bit times (0 = default) |
| 5 to 6 | Ident_Number | Must match the slave's identifier |
| 7 | Group_Ident | Group mask for Sync and Freeze |
| 8 onward | User_Prm_Data | Device-specific parameters |

The slave watchdog time is:

$$T_{WD} = 10\ \text{ms} \times WD\_Fact\_1 \times WD\_Fact\_2$$

With factors 10 and 10 the watchdog is 1 s, and the maximum with factors 255 and 255 is 650.25 s.

Example: Set_Prm with Station_Status 0x88 (Lock_Req + WD_On), factors 10 and 10, Min_Tsdr 0, Ident 0x1A2B, Group_Ident 0:

```text
68 0C 0C 68 85 82 5D 3D 3E 88 0A 0A 00 1A 2B 00 C0 16
```

#### Chk_Cfg (DSAP 62)

Example with the configuration `10 20 D1 E0` from the process-image example:

```text
68 09 09 68 85 82 7D 3E 3E 10 20 D1 E0 E1 16
```

The slave replies with an SC (0xE5) if the configuration matches, and sets Cfg_Fault in its diagnostics if not.

**Key Points**

- The FC values in these examples assume FCV = 1 and the FCB position at that point of the sequence. A real master tracks FCB per slave.
- Lock_Req together with a matching Ident_Number binds the slave to one master. A second master attempting Set_Prm receives a diagnostic indicating Master_Lock.
- A slave that rejects Set_Prm (wrong Ident_Number, unsupported parameter value) reports Prm_Fault. Wrong Chk_Cfg identifiers cause Cfg_Fault.

### Master States

The Class 1 master itself has operating states that determine what output data the slaves receive.

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Stop: Master initialized
    Stop --> Clear: Start of cyclic communication
    Clear --> Operate: Release of outputs
    Operate --> Clear: Operator request or Auto_Clear after slave failure
    Clear --> Stop: Stop request
    Operate --> Stop: Stop request
    Stop --> Offline: Shutdown
```

| State | Behavior |
| --- | --- |
| Offline | No bus communication |
| Stop | No cyclic user-data exchange with slaves |
| Clear | The master reads slave inputs and sends cleared or fail-safe outputs |
| Operate | Full cyclic exchange with real output data |

**Key Points**

- With the **Auto_Clear** option, the master leaves Operate for Clear when any configured slave fails, so the plant does not run with partial I/O. Without it the master continues with the remaining slaves.
- The mapping of these states to PLC modes (RUN, STOP) is vendor-specific.

### Diagnostics During Cyclic Operation

A slave signals new diagnostic information by answering a Data_Exchange request with **FC = 0x0A (DH)** instead of 0x08 (DL). The response still carries the normal input data. The master handles the flag as follows:

1. Store the received inputs as usual.
2. Issue a Slave_Diag request to that slave (high priority).
3. Evaluate the diagnostic bytes, the Ext_Diag flag, and the extended diagnostic blocks.
4. Resume Data_Exchange. The slave returns to DL once the master has read the diagnostics.

Extended diagnostic blocks begin with a header byte whose top two bits select the type: 00 device-related, 01 identifier-related, 10 channel-related. Block layout beyond that depends on the device profile.

**Key Points**

- Static diagnostics (Stat_Diag set) tell the master not to expect valid data until the slave clears the condition. The master keeps polling and keeps reading diagnostics.
- A burst of diagnostic events at many slaves temporarily lengthens the cycle, because each diagnostic read adds a full request and response.
- A Class 2 master can read Slave_Diag, Read_Inputs, and Read_Outputs from any slave without disturbing the owning master's cyclic exchange.

### Synchronization with Sync and Freeze

Slaves that must update outputs or sample inputs at the same instant use Global_Control commands (DSAP 58) sent as an SDN broadcast with no response.

| Control_Command bit | Command | Effect |
| --- | --- | --- |
| 1 | Clear_Data | Slaves set outputs to the safe state |
| 2 | Unfreeze | Cancel Freeze mode |
| 3 | Freeze | Latch the input image of the addressed slaves |
| 4 | Unsync | Cancel Sync mode |
| 5 | Sync | Latch received outputs, then apply them to the physical outputs on the next Sync |

The second data byte is the Group_Select mask. A value of 0 addresses all slaves, otherwise only slaves whose Group_Ident shares a set bit respond.

Example: a Sync command to all slaves from master 2 (DA = 0x7F with extension flag = 0xFF, SDN high FC = 0x46):

```text
68 07 07 68 FF 82 46 3A 3E 20 00 5F 16
```

$$FCS = (FF + 82 + 46 + 3A + 3E + 20 + 00)_{16} \bmod 256 = 0x25F \bmod 256 = 0x5F$$

**Key Points**

- Sync and Freeze are enabled in Set_Prm (Sync_Req and Freeze_Req) and require the slave's GSD to declare `Sync_Mode_supp` and `Freeze_Mode_supp`.
- In Sync mode the slave still receives new output data every cycle, but applies it only on the next Sync command.
- Sync and Freeze give simultaneity only to the precision of the broadcast. DP-V2 isochronous mode is the mechanism for cycle-synchronous behavior across the bus.

### Watchdog and Fail-Safe Behavior

The slave watchdog monitors the master's cyclic communication.

1. Set_Prm enables the watchdog (WD_On) and sets $T_{WD}$.
2. Each valid request from the owning master restarts the timer.
3. If the timer expires, the slave assumes the master has failed. It drives its outputs to the safe state (typically zero, or the device's configured fail-safe state) and typically falls back to the parameterization state.

**Key Points**

- Choose $T_{WD}$ well above the worst-case cycle time, including retries, diagnostics, and any acyclic traffic. Several times the worst-case cycle time is a common practice [Inference].
- A watchdog value that is too short causes spurious output drops when a cycle is briefly extended. A value that is too long delays the plant's reaction to a communication failure.
- The master-side Clear and Auto_Clear behavior and the slave-side watchdog are independent mechanisms and should be configured together.
- When the master stops, it sends Clear_Data or stops polling, and the slaves react through their watchdog or the command.

### Failure Handling and Retries

1. The master sends a request and waits for the slot time $T_{SL}$ for the start of a response.
2. If nothing arrives, it repeats the request with the same FCB, up to the retry limit.
3. After the limit is exceeded, the master flags the slave as failed (Station_Non_Existent in its diagnostics), reports it to the PLC, and continues with the remaining slaves.
4. Failed slaves are polled less often, typically with Slave_Diag in the time left within the target rotation time, until they answer again. The master then re-parameterizes and reconfigures the slave before resuming Data_Exchange.

The worst-case time lost to one absent slave per cycle is approximately:

$$T_{lost} \approx (R + 1)\,\frac{T_{SL}}{f_{baud}}$$

where $R$ is the retry limit and $T_{SL}$ is in bit times.

### Multi-Master Operation

In a multi-master network, each Class 1 master polls only its own slaves, and masters share the bus by passing a token. A master may exchange data only while it holds the token, and the target rotation time $T_{TR}$ bounds the total available time per rotation. Each Class 1 master's cycle time then includes the time the other masters hold the token, so the effective cycle time per master is longer than in a single-master network.

### Cycle-Time Analysis

#### Per-Slave Exchange Cost

For a slave with $n_{out}$ output and $n_{in}$ input bytes, the number of characters depends on the telegram types:

- Request: $9 + n_{out}$ characters (SD2), or 6 characters (SD1) when $n_{out} = 0$
- Response: $9 + n_{in}$ characters (SD2), or 1 character (SC) when $n_{in} = 0$

$$B_{slave} = 11\,(C_{req} + C_{resp}) + T_{SDR} + T_{ID1}$$

where $T_{SDR}$ is the slave's actual station delay (at least 11 bit times) and $T_{ID1}$ is the idle time before the next request (about 37 bit times in many parameter sets [Inference; depends on the stack and configured timing]).

#### Network Cycle Time

$$T_{cycle} \approx \frac{\sum_{i=1}^{N} B_{slave,i}}{f_{baud}} + T_{extra}$$

$T_{extra}$ covers diagnostics reads, token passing, GAP maintenance, acyclic services, and master processing. The sum is therefore a lower bound.

Each slave also declares a **minimum slave interval** in its GSD (in units of 100 µs). The cycle time must satisfy:

$$T_{cycle} \ge \max_i \big(Min\_Slave\_Interval_i\big)$$

**Example: Cycle Time Across Baud Rates**

The network has 8 digital-input slaves (0 outputs, 2 inputs), 8 digital-output slaves (2 outputs, 0 inputs), and 4 drives (8 outputs, 8 inputs).

```python
CHAR_BITS = 11


def exchange_bits(n_out, n_in, tsdr=11, tid1=37):
    req = 6 if n_out == 0 else 9 + n_out    # SD1 or SD2
    rsp = 1 if n_in == 0 else 9 + n_in      # SC or SD2
    return CHAR_BITS * (req + rsp) + tsdr + tid1


slaves = {
    "DI (0 out / 2 in)": (0, 2, 8),
    "DO (2 out / 0 in)": (2, 0, 8),
    "Drive (8 out / 8 in)": (8, 8, 4),
}

total = 0
for name, (n_out, n_in, count) in slaves.items():
    bits = exchange_bits(n_out, n_in)
    total += count * bits
    print(f"{name:<22} {bits:>4} bits x {count}")
print(f"Total bits per cycle: {total}")

for rate in (93_750, 187_500, 500_000, 1_500_000, 3_000_000, 6_000_000, 12_000_000):
    print(f"{rate / 1e3:>8.2f} kbit/s  {total / rate * 1e3:>8.3f} ms")
```

**Output**

```text
DI (0 out / 2 in)       235 bits x 8
DO (2 out / 0 in)       180 bits x 8
Drive (8 out / 8 in)    422 bits x 4
Total bits per cycle: 5008
   93.75 kbit/s    53.419 ms
  187.50 kbit/s    26.709 ms
  500.00 kbit/s    10.016 ms
 1500.00 kbit/s     3.339 ms
 3000.00 kbit/s     1.669 ms
 6000.00 kbit/s     0.835 ms
12000.00 kbit/s     0.417 ms
```

**Key Points**

- Per-slave overhead dominates for small I/O. Of the 235 bits for a DI slave, only 16 are payload.
- Consolidating I/O into fewer, larger slaves shortens the cycle more effectively than raising the baud rate by a small step.
- Real cycle times exceed these figures by the token handling, diagnostics, and master processing time. Measure them with a bus analyzer or read the master's cycle-time diagnostics.
- $T_{SDR}$ differs per device. Slow slaves raise the total, and the configured maximum $T_{SDR}$ must cover the slowest device.

### GSD Content Relevant to Cyclic Exchange

The GSD file is the source for the master's configuration. These entries are illustrative.

```text
Vendor_Name        = "Example Corp"
Model_Name         = "Mixed IO 8DI/8DO/AI/AO"
Ident_Number       = 0x1A2B
Protocol_Ident     = 0
Station_Type       = 0
Hardware_Release   = "A1"
Software_Release   = "V1.0"

; Supported transmission rates
93.75_supp = 1
187.5_supp = 1
500_supp   = 1
1.5M_supp  = 1
12M_supp   = 1
MaxTsdr_1.5M = 150
MaxTsdr_12M  = 100

Auto_Baud_supp   = 1
Freeze_Mode_supp = 1
Sync_Mode_supp   = 1
Min_Slave_Intervall = 6      ; units of 100 us

Modular_Station   = 1
Max_Module        = 4
Max_Input_Len     = 5
Max_Output_Len    = 3
Max_Data_Len      = 8
Max_Diag_Data_Len = 6

Module = "8 DI"                   0x10
EndModule
Module = "8 DO"                   0x20
EndModule
Module = "2 AI 16 bit consistent" 0xD1
EndModule
Module = "1 AO 16 bit consistent" 0xE0
EndModule
```

The master builds the Chk_Cfg data from the `Module` identifiers in slot order, the Set_Prm Ident_Number from `Ident_Number`, and its timing parameters from the `MaxTsdr_*` entries of all slaves.

### Commissioning and Verification

1. Confirm every slave's address is unique and its Ident_Number matches the GSD used in the configuration.
2. Verify that all slaves support the chosen baud rate (`*_supp` entries).
3. Download the configuration and watch each slave's diagnostic bytes progress from Prm_Req, to no faults, to Data_Exchange.
4. Check that Master_Add of every slave equals the owning master's address.
5. Compare the actual process image with the intended slot layout by forcing known values and reading them back.
6. Measure the real cycle time and confirm it is shorter than the slave watchdog time by a comfortable margin.
7. Test failure behavior: remove a slave and confirm the Auto_Clear reaction, the master's diagnostics, and the slaves' fail-safe outputs.
8. Capture traffic with a bus analyzer and inspect repeat counters, DH responses, and signal quality.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Slave never reaches Data_Exchange, Prm_Fault set | Wrong Ident_Number or unsupported user parameter | Compare GSD, Set_Prm data, and the device's parameter ranges |
| Cfg_Fault set | Chk_Cfg identifiers differ from the slave's expected modules | Check slot order, module types, and consistency flags against the GSD |
| Station_Not_Ready stays set | Slave still initializing, or waiting for local conditions | Read extended diagnostics and the device manual |
| Master_Lock reported | Another master owns the slave | Read Master_Add, release the lock from the owning master |
| Outputs drop to zero at intervals | Watchdog shorter than the worst-case cycle | Increase the factors and review cycle jitter |
| Inputs do not change | Slave stuck in Freeze mode, or stale data due to Stat_Diag | Send Unfreeze, check Station_Status_2 bit 4 and diagnostics |
| Outputs do not update | Slave in Sync mode waiting for a Sync command | Check Station_Status_2 bit 5 and the Global_Control traffic |
| Frequent DH responses, long cycle | Slave posting diagnostics repeatedly | Read extended diagnostics and clear the underlying condition |
| One failed slave slows the whole cycle | Timeout and retries every cycle | Check $T_{SL}$, retry limit, and repair or remove the slave |
| Values appear byte-swapped | Byte order mismatch between device and PLC | Check the device's data format and the master's word handling |
| Sporadic telegram repeats | Termination, shielding, or baud-rate problems | Analyze the physical layer and repeat counters |

### Design Guidelines

- Select the lowest baud rate that meets the cycle-time requirement, and check the segment length limits for it.
- Reduce the slave count or consolidate I/O to limit per-slave overhead.
- Use module consistency only where values must be coherent, and keep consistent blocks small.
- Set watchdogs as a multiple of the worst-case cycle, and decide deliberately what each slave does on communication loss.
- Enable Auto_Clear where partial operation is unsafe.
- Use Sync and Freeze groups only for the slaves that need simultaneity.
- Keep diagnostics meaningful. Slaves that generate frequent non-critical diagnostics increase cycle time.

**Conclusion**

DP-V0 cyclic data exchange is a deterministic polling scheme. The Class 1 master parameterizes and configures each slave, then repeatedly runs an SRD high-priority transaction per slave. The configuration identifier list determines the byte layout of the process image, the slave watchdog guards the master link, and the DH function code announces pending diagnostics without breaking the cycle. The cycle time is the sum of per-slave telegram costs, dominated by overhead for small I/O, so efficient designs consolidate I/O, choose the right baud rate, and configure timing and watchdog parameters consistently.

**Related Topics**

- PROFIBUS telegram formats and function codes
- Bus timing parameters (slot time, TSDR, TID1, target rotation time)
- DP-V1 acyclic Read/Write and alarm handling
- DP-V2 isochronous mode and slave-to-slave communication
- GSD file structure and engineering workflow
- Slave diagnostics and extended diagnostic blocks
- Token passing and multi-master configurations
- PROFIBUS bus analyzers and cycle-time measurement
- PROFIsafe and fail-safe communication over PROFIBUS