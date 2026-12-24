## PROFIBUS Diagnostics: Standard, Extended, and Channel


### Overview

PROFIBUS DP (Decentralized Peripherals) is a master/slave fieldbus. A master cyclically exchanges process data with its slaves. **Diagnostics** is the mechanism by which a slave reports its own state and fault conditions to the master. It runs alongside the cyclic data and costs no extra process-data bytes in normal operation.

Diagnostics has three layers, and each is built on the one before it:

1. **Standard diagnostics:** a fixed 6-byte block that every DP slave returns. It reports protocol and station state, such as parameterization or configuration faults, and identifies the slave's master and device type.
2. **Extended diagnostics:** an optional variable-length area (up to 238 bytes) after the standard block. It holds device-related, identifier-related (module-related), and channel-related entries, plus the DP-V1 status messages and alarms.
3. **Channel-related diagnostics:** a compact 3-byte entry inside the extended area. It pinpoints a fault to one channel of one module and gives a standardized error type (short circuit, wire break, and so on).

The diagnostic data is fetched with the acyclic DP-V0 service **Slave_Diag**. How the master, the PLC, and the engineering tools present the data is vendor-specific.

---

### Diagnostic Signalling and Retrieval

#### How a Slave Reports a Diagnostic Event

A slave never sends diagnostics unprompted. The mechanism is:

1. The slave detects a new diagnostic event, or a protocol-level condition such as a parameter fault.
2. In its next response to a **Data_Exchange** request, the slave sets the **high-priority response** function code (often written DH) instead of the normal low-priority code (DL).
3. The master sees the high-priority code and sends a **Slave_Diag** request to the slave.
4. The slave returns its current diagnostic telegram. It stays ready to flag any further change the same way.

Because the signal travels in the cyclic response, no polling overhead is added during normal operation.

#### Relevant Service Access Points

| SAP | Service | Purpose |
| --- | --- | --- |
| 62 (master side) | Master default SSAP | Source SAP used by the master for DP services |
| 60 | Slave_Diag | Request and return diagnostic data |
| 61 | Set_Prm | Parameterization |
| 62 (slave side) | Chk_Cfg | Configuration check |
| 58 | Global_Control | Sync, Freeze, Clear_Data |
| 59 | Get_Cfg | Read actual configuration |
| 56 / 57 | RD_Inp / RD_Outp | Read inputs / outputs |
| 55 | Set_Slave_Add | Change the station address |

#### Telegram Structure and Timing Cost

A Slave_Diag request is an SD2 telegram carrying no user data. The response is an SD2 telegram carrying $N$ bytes of diagnostic data. Each UART character is 11 bits on the wire (start bit, 8 data bits, parity bit, stop bit).

The character counts are:

- Request: 4 (SD2, LE, LEr, SD2) + 3 (DA, SA, FC) + 2 (DSAP, SSAP) + 2 (FCS, ED) = **11 characters**.
- Response: the same 11-character overhead plus $N$ data bytes = **$11+N$ characters**.

The wire time, excluding station delay (TSDR) and idle times, is

$$t_{diag}=\frac{11\cdot\left[11+(11+N)\right]}{f_{baud}}$$

**Example:** an 11-byte diagnostic block (the example frame later in this section), at 1.5 Mbit/s:

- Characters: $11+(11+11)=33$, so $33\times11=363$ bits.
- $t_{diag}=363/1.5\times10^{6}\approx242\ \mu s$.

For the maximum 244-byte block at 1.5 Mbit/s:

- Characters: $11+255=266$, so $266\times11=2926$ bits.
- $t_{diag}\approx1.95$ ms.

A diagnostic exchange therefore interrupts the cyclic traffic. A slave that continuously changes its diagnostics, or a large diagnostic block, can noticeably lengthen the bus cycle. TSDR and idle times add further delay, so treat these figures as lower bounds.

---

### Standard Diagnostics (6 Bytes)

Every DP slave returns these six bytes at the start of its diagnostic telegram.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Slave_Diag telegram data layout (svg_diagram)</title>
<rect width="780" height="300" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Slave_Diag Data Layout (svg_diagram)</text>
<text x="20" y="56" font-weight="bold" fill="#000000">Standard diagnostics (6 bytes, always present)</text>
<rect x="20" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="70" y="82" text-anchor="middle" fill="#000000">Byte 1</text>
<text x="70" y="98" text-anchor="middle" font-size="11" fill="#000000">Station_Status_1</text>
<rect x="120" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="170" y="82" text-anchor="middle" fill="#000000">Byte 2</text>
<text x="170" y="98" text-anchor="middle" font-size="11" fill="#000000">Station_Status_2</text>
<rect x="220" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="270" y="82" text-anchor="middle" fill="#000000">Byte 3</text>
<text x="270" y="98" text-anchor="middle" font-size="11" fill="#000000">Station_Status_3</text>
<rect x="320" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="370" y="82" text-anchor="middle" fill="#000000">Byte 4</text>
<text x="370" y="98" text-anchor="middle" font-size="11" fill="#000000">Master_Add</text>
<rect x="420" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="470" y="82" text-anchor="middle" fill="#000000">Byte 5</text>
<text x="470" y="98" text-anchor="middle" font-size="11" fill="#000000">Ident_Number high</text>
<rect x="520" y="64" width="100" height="44" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="570" y="82" text-anchor="middle" fill="#000000">Byte 6</text>
<text x="570" y="98" text-anchor="middle" font-size="11" fill="#000000">Ident_Number low</text>
<text x="20" y="146" font-weight="bold" fill="#000000">Extended diagnostics (optional, up to 238 bytes, any combination of blocks)</text>
<rect x="20" y="154" width="190" height="60" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="115" y="174" text-anchor="middle" fill="#000000">Device-related block</text>
<text x="115" y="190" text-anchor="middle" font-size="11" fill="#000000">header bits 7-6 = 00</text>
<text x="115" y="205" text-anchor="middle" font-size="11" fill="#000000">length, then user data</text>
<rect x="210" y="154" width="190" height="60" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="305" y="174" text-anchor="middle" fill="#000000">Identifier-related block</text>
<text x="305" y="190" text-anchor="middle" font-size="11" fill="#000000">header bits 7-6 = 01</text>
<text x="305" y="205" text-anchor="middle" font-size="11" fill="#000000">1 bit per module</text>
<rect x="400" y="154" width="190" height="60" fill="#f4d9e8" stroke="#333333" stroke-width="2" />
<text x="495" y="174" text-anchor="middle" fill="#000000">Channel-related block</text>
<text x="495" y="190" text-anchor="middle" font-size="11" fill="#000000">byte 1 bits 7-6 = 10</text>
<text x="495" y="205" text-anchor="middle" font-size="11" fill="#000000">fixed length: 3 bytes</text>
<rect x="590" y="154" width="170" height="60" fill="#eeeeee" stroke="#333333" stroke-width="2" />
<text x="675" y="174" text-anchor="middle" fill="#000000">Further blocks</text>
<text x="675" y="190" text-anchor="middle" font-size="11" fill="#000000">DP-V1 status messages</text>
<text x="675" y="205" text-anchor="middle" font-size="11" fill="#000000">and alarms (device-related)</text>
<line x1="20" y1="236" x2="760" y2="236" stroke="#333333" stroke-width="1" />
<text x="20" y="258" font-size="11" fill="#000000">Total diagnostic data length is at most Max_Diag_Data_Len (GSD), with an upper limit of 244 bytes (6 standard + 238 extended).</text>
<text x="20" y="278" font-size="11" fill="#000000">Block type is decoded from header bits 7-6: 00 device, 01 identifier, 10 channel, 11 reserved.</text>
</svg>

#### Byte 1: Station_Status_1

| Bit | Name | Set by | Meaning |
| --- | --- | --- | --- |
| 0 | Diag.Station_Non_Existent | Master | The slave did not answer (set by the master, always 0 from the slave) |
| 1 | Diag.Station_Not_Ready | Slave | The slave is not yet ready for data exchange (starting up) |
| 2 | Diag.Cfg_Fault | Slave | The configuration data sent by the master differs from the slave's real configuration |
| 3 | Diag.Ext_Diag | Slave | At least one entry exists in the extended diagnostic area (if 0, no extended diagnostics are present) |
| 4 | Diag.Not_Supported | Slave | The slave was asked for a function it does not support |
| 5 | Diag.Invalid_Slave_Response | Master | The master received an implausible response (set by the master, 0 from the slave) |
| 6 | Diag.Prm_Fault | Slave | The last parameter telegram was faulty (wrong length, identity number, or value) |
| 7 | Diag.Master_Lock | Master | The slave is parameterized by another master (set by the master, 0 from the slave) |

Bits 0, 5, and 7 are written by the master into its own diagnostic copy for the PLC. They are never sent by a slave.

#### Byte 2: Station_Status_2

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | Diag.Prm_Req | The slave must be re-parameterized and re-configured. It stays set until parameterization completes. |
| 1 | Diag.Stat_Diag | **Static diagnostics.** The slave cannot deliver valid data. The master keeps fetching diagnostics until the slave clears the bit. |
| 2 | (always 1) | Fixed to 1 by definition |
| 3 | Diag.WD_On | The response monitoring (watchdog) is active |
| 4 | Diag.Freeze_Mode | The slave has received the Freeze command |
| 5 | Diag.Sync_Mode | The slave has received the Sync command |
| 6 | Reserved |  |
| 7 | Diag.Deactivated | The slave is flagged as inactive in the master's parameter set (set by the master) |

#### Byte 3: Station_Status_3

| Bit | Name | Meaning |
| --- | --- | --- |
| 7 | Diag.Ext_Diag_Overflow | More diagnostic information exists than fits in the telegram (some entries were dropped) |
| 0 to 6 | Reserved | Reserved by the base DP-V0 specification |

#### Bytes 4 to 6

| Byte | Name | Meaning |
| --- | --- | --- |
| 4 | Diag.Master_Add | Address of the master that parameterized this slave. 255 (0xFF) means no master has parameterized it. |
| 5 and 6 | Ident_Number | 16-bit manufacturer-assigned device identity (high byte first). The master compares it with the identity in the GSD file during parameterization. |

#### Static vs Dynamic Diagnostics

- **Dynamic** diagnostics (the normal case) report an event or fault that clears when the condition disappears. The slave updates the diagnostic data and the master fetches it when flagged.
- **Static** diagnostics (`Stat_Diag = 1`) tell the master the slave cannot deliver valid process data. The master keeps re-requesting diagnostics until the slave clears the bit. Use this only for faults that make the I/O data meaningless.

#### Parameterization-Phase Diagnostics

A slave passes through well-defined start-up states. The standard diagnostic bits reveal where a failure occurs.

```mermaid
stateDiagram-v2
    [*] --> Power_On
    Power_On --> Wait_Prm: device ready
    Wait_Prm --> Wait_Cfg: valid Set_Prm
    Wait_Prm --> Wait_Prm: invalid Set_Prm sets Prm_Fault
    Wait_Cfg --> Data_Exchange: valid Chk_Cfg
    Wait_Cfg --> Wait_Prm: invalid Chk_Cfg sets Cfg_Fault
    Data_Exchange --> Wait_Prm: watchdog expired or new Set_Prm
    Data_Exchange --> Data_Exchange: Slave_Diag on high priority response
```

| Phase | Typical diagnostic bits |
| --- | --- |
| Power-up and Wait_Prm | `Prm_Req = 1`, `Station_Not_Ready` possibly set |
| After faulty Set_Prm | `Prm_Fault = 1`, `Prm_Req` remains set |
| After faulty Chk_Cfg | `Cfg_Fault = 1`, `Prm_Req` remains set |
| Data_Exchange | `Prm_Req = 0`, `Station_Not_Ready = 0`, `WD_On` reflects configuration |
| Watchdog timeout | Slave returns to Wait_Prm, `Prm_Req = 1` |

---

### Extended Diagnostics

Extended diagnostics (also called slave-specific diagnostics) follow the 6 standard bytes. They are present only if `Diag.Ext_Diag = 1`. The area is a sequence of **blocks**, concatenated with no gaps. The type of each block is encoded in bits 7 and 6 of its first byte.

| Header bits 7-6 | Block type | Block length |
| --- | --- | --- |
| `00` | Device-related diagnostics | Bits 5-0 of the header give the total block length including the header byte |
| `01` | Identifier-related diagnostics | Bits 5-0 of the header give the total block length including the header byte |
| `10` | Channel-related diagnostics | Fixed 3 bytes |
| `11` | Reserved | Not used |

The length of the whole extended area is limited by the slave's `Max_Diag_Data_Len`, which is declared in its GSD file. The absolute upper limit is 244 bytes including the 6 standard bytes. The master uses this value to allocate buffers, so a slave must never exceed it.

#### Device-Related Diagnostics

Device-related diagnostics describe the state of the device as a whole, not one module or channel. The block starts with a header byte (`00` + length) and is followed by user data.

- In **DP-V0**, the content is entirely **manufacturer-specific**. The GSD file may declare text for individual bits so the engineering tool can display them. Typical GSD keywords for this (names per the GSD specification) are `Unit_Diag_Bit(n)`, `Unit_Diag_Area` with `Value(n)`, and `Unit_Diag_Area_End`.
- In **DP-V1**, device-related blocks are also used to carry **status messages** and **alarms**. These blocks add structured header fields after the length byte.

**Example of a DP-V1 device-related block layout** (field layout per the DP-V1 specification, confirm against the current IEC 61158 and PI documents):

| Field | Purpose |
| --- | --- |
| Header (length, bits 7-6 = `00`) | Block length including the header |
| Status_Type | Block kind: Diagnostic Alarm, Process Alarm, Pull Alarm, Plug Alarm, Status Alarm, Update Alarm, manufacturer-specific alarm, or Status Message |
| Slot_Number | Slot (module) the message refers to |
| Specifier | `0` no further differentiation, `1` error appears, `2` error disappears with slot OK, `3` error disappears with slot still faulty (alarm blocks also carry a sequence number and an acknowledge flag) |
| Diagnostic or alarm user data | Manufacturer or profile-specific payload |

Alarms (DP-V1 only) are acknowledged by the Class 1 master with the acyclic **Alarm_Ack** service. This lets the slave know the alarm was received and processed. Status messages are not acknowledged and are updated by the slave when the state changes.

#### Identifier-Related (Module-Related) Diagnostics

Identifier-related diagnostics answer the question **"which module has a fault?"** with one bit per module.

- Header: bits 7-6 = `01`, bits 5-0 = total length in bytes including the header.
- Following the header, there is one bit for each **configuration identifier** (Cfg byte entry) in the configured order. Bit 0 of the first byte is the first configured module, bit 1 the second, and so on, spilling into further bytes if needed.
- A bit set to 1 means the module has a diagnostic entry. The slave **may** also provide detail through channel-related blocks.

The length formula for $M$ configured identifiers is

$$L_{id}=1+\left\lceil\frac{M}{8}\right\rceil$$

For example, a modular I/O station with 12 configured modules needs $1+\lceil12/8\rceil=3$ bytes, a header plus two data bytes.

**Caveat:** a single "module" of the GSD can consist of several identifier bytes (for special identifier formats). The bit position counts configuration identifier bytes, not physical slots. Check the slave's manual for the mapping.

---

### Channel-Related Diagnostics

Channel-related diagnostics report **which channel** of **which module** has **which kind of error**. A block is always exactly 3 bytes, and several blocks can appear one after another.

| Byte | Bits | Content |
| --- | --- | --- |
| 1 | 7-6 | `10` (marks a channel-related block) |
| 1 | 5-0 | **Identifier number** (0 to 63): the position of the module among the configuration identifiers |
| 2 | 7-6 | **Input/output** indicator: `01` input, `10` output, `11` input/output, `00` reserved |
| 2 | 5-0 | **Channel number** (0 to 63) within the module |
| 3 | 7-5 | **Channel type** (data width of the channel): `001` bit, `010` 2 bits, `011` 4 bits, `100` byte, `101` word, `110` 2 words |
| 3 | 4-0 | **Error type** (0 to 31), see below |

#### Standard Error Types

| Code | Meaning |
| --- | --- |
| 1 | Short circuit |
| 2 | Undervoltage |
| 3 | Overvoltage |
| 4 | Overload |
| 5 | Overtemperature |
| 6 | Line break (wire break) |
| 7 | Upper limit value exceeded |
| 8 | Lower limit value undershot |
| 9 | Error (general) |
| 10 to 15 | Reserved |
| 16 to 31 | Manufacturer-specific |

#### Interplay with Identifier-Related Blocks

A typical faulty-module report contains **both** an identifier-related block (which modules fail) and one or more channel-related blocks (what exactly fails). The identifier block alone is enough for the PLC to light a module-fault lamp, while the channel blocks give the maintenance technician the exact channel and fault kind. A well-designed slave sets the same module bit in both places consistently.

#### Channel Diagnostics in the GSD

The GSD file can supply human-readable texts for manufacturer-specific error types with the `Channel_Diag(n)` keyword (confirm exact syntax in the current GSD specification). Engineering tools then display texts such as "Line break on channel 3" instead of raw codes.

---

### Worked Example: Decoding a Diagnostic Telegram

**Example**

Assume a slave with a station address of 12 returned this 11-byte diagnostic data block (hexadecimal):



```
08 04 00 02 12 34 42 04 82 43 A6
```

**Decoding the standard part (bytes 1 to 6):**

| Byte | Value | Interpretation |
| --- | --- | --- |
| 1 | `0x08` = `0000 1000` | Bit 3 set: `Ext_Diag`. No Cfg_Fault, no Prm_Fault, slave ready. |
| 2 | `0x04` = `0000 0100` | Only bit 2 (always 1) is set. No Stat_Diag, no Prm_Req. |
| 3 | `0x00` | No overflow |
| 4 | `0x02` | Parameterized by the master at address 2 |
| 5 and 6 | `0x1234` | Ident_Number (illustrative value) |

**Decoding the extended part (bytes 7 to 11):**

| Bytes | Value | Interpretation |
| --- | --- | --- |
| 7 | `0x42` = `01 000010` | Identifier-related block, total length 2 |
| 8 | `0x04` = `0000 0100` | Bit 2 set, so the module with identifier number 2 (the third configured identifier) has a fault |
| 9 | `0x82` = `10 000010` | Channel-related block for identifier number 2 |
| 10 | `0x43` = `01 000011` | Input channel number 3 |
| 11 | `0xA6` = `101 00110` | Channel type `101` (word), error type 6 (line break) |

**Result:** the third module reports a wire break on analog input channel 3.

#### Python Decoder Sketch

```python
STATUS1 = {
    0: "Station_Non_Existent", 1: "Station_Not_Ready", 2: "Cfg_Fault",
    3: "Ext_Diag", 4: "Not_Supported", 5: "Invalid_Slave_Response",
    6: "Prm_Fault", 7: "Master_Lock",
}
STATUS2 = {
    0: "Prm_Req", 1: "Stat_Diag", 3: "WD_On",
    4: "Freeze_Mode", 5: "Sync_Mode", 7: "Deactivated",
}
CH_TYPE = {1: "bit", 2: "2 bits", 3: "4 bits", 4: "byte", 5: "word", 6: "2 words"}
ERR_TYPE = {
    1: "short circuit", 2: "undervoltage", 3: "overvoltage", 4: "overload",
    5: "overtemperature", 6: "line break", 7: "upper limit exceeded",
    8: "lower limit undershot", 9: "error",
}
IO_DIR = {1: "input", 2: "output", 3: "input/output"}


def flags(value, table):
    return [name for bit, name in table.items() if value & (1 \<\< bit)]


def decode_diag(frame: bytes):
    if len(frame) < 6:
        raise ValueError("standard diagnostics needs at least 6 bytes")
    out = {
        "status1": flags(frame[0], STATUS1),
        "status2": flags(frame[1], STATUS2),
        "ext_diag_overflow": bool(frame[2] & 0x80),
        "master_address": frame[3],
        "ident_number": f"0x{(frame[4] << 8) | frame[5]:04X}",
        "blocks": [],
    }
    i = 6
    while i < len(frame):
        hdr = frame[i]
        kind = hdr \>\> 6
        if kind == 0b10:  # channel-related, fixed 3 bytes
            b1, b2, b3 = frame[i:i + 3]
            out["blocks"].append({
                "type": "channel",
                "identifier": b1 & 0x3F,
                "direction": IO_DIR.get(b2 >> 6, "reserved"),
                "channel": b2 & 0x3F,
                "channel_type": CH_TYPE.get(b3 >> 5, "reserved"),
                "error": ERR_TYPE.get(b3 & 0x1F, f"code {b3 & 0x1F}"),
            })
            i += 3
        elif kind in (0b00, 0b01):  # device or identifier, length in bits 5-0
            length = hdr & 0x3F
            if length == 0 or i + length > len(frame):
                break  # malformed block, stop decoding
            payload = frame[i + 1:i + length]
            if kind == 0b01:
                bits = [n for n in range(len(payload) * 8)
                        if payload[n // 8] & (1 \<\< (n % 8))]
                out["blocks"].append({"type": "identifier", "faulty": bits})
            else:
                out["blocks"].append({"type": "device", "data": payload.hex()})
            i += length
        else:
            break  # 0b11 is reserved
    return out


frame = bytes.fromhex("08 04 00 02 12 34 42 04 82 43 A6")
print(decode_diag(frame))
```

**Output**



```
{'status1': ['Ext_Diag'], 'status2': [], 'ext_diag_overflow': False,
 'master_address': 2, 'ident_number': '0x1234',
 'blocks': [{'type': 'identifier', 'faulty': [2]},
            {'type': 'channel', 'identifier': 2, 'direction': 'input',
             'channel': 3, 'channel_type': 'word', 'error': 'line break'}]}
```

Bit 2 of the second status byte is the fixed always-1 bit, so it is intentionally excluded from the decoded flag list.

---

### DP-V1 Diagnostics: Alarms and Status Messages

DP-V1 extends diagnostics with an event model that adds **acknowledged alarms** and non-acknowledged **status messages**. They use device-related blocks in the extended area. DP-V1 slaves also expose acyclic read and write services, so diagnostic data can additionally be read as data records.

| Item | Characteristic |
| --- | --- |
| Diagnostic Alarm | A fault appears or disappears in a module or channel (for example, wire break). Typically accompanied by channel-related blocks. |
| Process Alarm | A process condition occurred (for example, a limit was crossed). It is not a fault. |
| Pull Alarm / Plug Alarm | A module was removed or inserted during operation |
| Status Alarm | The status of a module changed (for example, a device mode change) |
| Update Alarm | A parameter of a module was changed |
| Manufacturer-specific alarm | Vendor-defined |
| Status Message | Information without acknowledgment (for example, a maintenance request) |

#### Alarm Handling Sequence

```mermaid
sequenceDiagram
    participant S as Slave
    participant M as Class 1 Master
    participant P as PLC Program
    S-\>\>M: Data_Exchange response with high priority flag
    M->>S: Slave_Diag request
    S->>M: Diagnostic data with alarm block
    M->>P: Alarm interrupt or diagnostic event
    P->>M: Alarm processed
    M->>S: Alarm_Ack (acyclic MSAC_C1)
    S->>S: Release alarm buffer and queue next alarm
```

- The slave holds an alarm until the master acknowledges it, then it releases that alarm's buffer and can report the next queued alarm.
- The number of alarms a slave can queue at once is declared in its GSD file, along with which alarm types it supports (for example, `Diagnostic_Alarm_Supp`, `Process_Alarm_Supp`, `Pull_Plug_Alarm_Supp`, `Status_Alarm_Supp`, `Update_Alarm_Supp`). Confirm keyword spellings in the current GSD specification.
- A slave that supports only DP-V0 cannot produce alarms or status messages. It reports faults in the standard and extended blocks.

---

### PROFIBUS PA Diagnostics

PROFIBUS PA devices run on the same DP protocol, via a DP/PA link or segment coupler, so the standard diagnostics apply unchanged. PA device profiles add structured, profile-defined diagnostic information on top of the base blocks.

- The cyclic process value of a PA device carries a **status byte** with quality (good, uncertain, bad), substatus, and limit flags. This byte alone tells the controller whether the value can be trusted, even without reading diagnostics.
- The profile's **DIAGNOSIS** parameter is a bit-coded field. Typical bits cover hardware or electronic failure, memory error, measurement failure, device not initialized, maintenance required, and similar conditions. The profile also defines extension bits. Several manufacturers also use the **NAMUR NE 107** classification (Failure, Function check, Out of specification, Maintenance required), but the exact mapping of profile bits is profile-version-specific.
- Device-related diagnostic blocks in the extended area reference these bits, so the PLC or asset management system can interpret them without a vendor tool.

Read the profile version of the specific PA device (for example, PA Profile 3.x) to confirm bit positions.

---

### Configuring and Using Diagnostics

#### GSD File Entries (Slave Side)

| GSD keyword | Purpose |
| --- | --- |
| `Max_Diag_Data_Len` | Maximum diagnostic data length, 6 to 244 bytes |
| `Ident_Number` | The 16-bit device identity returned in bytes 5 and 6 |
| `Unit_Diag_Bit(n)` | Text for bit $n$ in the device-related diagnostic data |
| `Unit_Diag_Area` / `Value(n)` / `Unit_Diag_Area_End` | Text for values within a multi-bit field |
| `Channel_Diag(n)` | Text for manufacturer-specific channel error types |
| `DPV1_Slave` and `*_Alarm_Supp` keywords | DP-V1 and alarm capabilities |

#### Master and PLC Side

How diagnostics reach the PLC program differs by vendor. Common patterns include:

- **Diagnostic interrupts and organization blocks** (for example, on Siemens S7 controllers, diagnostic and station-failure interrupt OBs such as OB82 and OB86, with SFC or SFB calls to read the raw slave diagnostics). Names and behavior depend on the platform.
- **Mapped diagnostic registers** in the process image or a diagnostic data area.
- **Function blocks** supplied by the vendor to decode standard diagnostics and channel-related data into structured tags for HMI display.
- **Class 2 master tools** (engineering and commissioning software) that read diagnostics with the same Slave_Diag service, usually acyclically and in parallel with the Class 1 master.

#### Design Guidelines for Slave Developers

- Set `Ext_Diag` only when at least one extended entry exists, and clear it when none remain.
- Never exceed `Max_Diag_Data_Len`. If more information exists than fits, set `Ext_Diag_Overflow` and keep the most important blocks.
- Use `Stat_Diag` only for faults that make data invalid, because it blocks normal data exchange.
- Keep module and channel numbering consistent with the configuration order, because the identifier numbers depend on it.
- Avoid rapidly toggling diagnostics (for example, a bouncing wire-break flag). Each change triggers a diagnostic read that consumes bus time. Add debounce or hold time in the firmware.
- Provide complete GSD texts so diagnostics are readable in any engineering tool.

---

### Troubleshooting with Diagnostics

| Observation | Likely cause | Action |
| --- | --- | --- |
| `Prm_Fault = 1` | Wrong user parameter length, value, or Ident_Number mismatch between the GSD file and the device | Check the GSD file version, the parameter bytes, and the device identity |
| `Cfg_Fault = 1` | Configured modules differ from the real hardware or the module order is wrong | Compare the configured modules with the actual ones, including the order |
| `Station_Not_Ready = 1` persistently | Device still initializing, internal fault, or power-supply problem | Wait for initialization, check device state and supply |
| `Prm_Req = 1` after being in data exchange | Watchdog expiry, master change, or device restart | Check bus quality, master state, and the watchdog time |
| `Master_Lock = 1` (seen in the master) | Another master has already parameterized the slave | Verify the master assignment and station addresses |
| `Invalid_Slave_Response = 1` | Corrupted or inconsistent telegram | Check cabling, termination, shield grounding, and the slave's firmware |
| `Station_Non_Existent = 1` | No response (power, cable, address, or baud rate fault) | Check power, address, wiring, and termination |
| `Not_Supported = 1` | The master requested a feature the slave lacks (for example, Sync or Freeze) | Disable the feature in the master configuration |
| `Ext_Diag_Overflow = 1` | The slave generates more diagnostics than the telegram can hold | Reduce the diagnostic volume or raise `Max_Diag_Data_Len` if possible |
| Frequent diagnostic reads, longer cycle time | Chattering fault or noisy signal source | Fix the field cause, add hold time, or filter in the device |
| Module bit set but no channel blocks | The slave only supports identifier-related diagnostics | Consult the device manual for the fault cause |

Behavior and reporting granularity vary between devices and master implementations, so consult the vendor documentation for the specific product.

---

**Key Points**

- Diagnostics are retrieved with the **Slave_Diag** service after the slave signals the event by the **high-priority response** in cyclic data exchange.
- **Standard diagnostics** are always 6 bytes: Station_Status_1 to 3, Master_Add, and Ident_Number. They show protocol-level problems such as `Prm_Fault`, `Cfg_Fault`, `Prm_Req`, `Stat_Diag`, and `Ext_Diag`.
- Three standard bits (`Station_Non_Existent`, `Invalid_Slave_Response`, `Master_Lock`) and `Deactivated` are set by the master, never by the slave.
- **Extended diagnostics** are a sequence of blocks after the standard bytes. The block type is given by header bits 7-6: `00` device-related, `01` identifier-related, `10` channel-related.
- **Identifier-related** blocks flag which configured modules have a fault using one bit per module. **Channel-related** blocks name the module (identifier number), channel number, direction, data width, and error type in exactly 3 bytes.
- Standard channel error types are codes 1 to 9 (for example, short circuit, undervoltage, line break), codes 16 to 31 are manufacturer-specific.
- The maximum diagnostic length is 244 bytes, declared per slave as `Max_Diag_Data_Len`. Larger information triggers `Ext_Diag_Overflow`.
- **DP-V1** adds acknowledged alarms (diagnostic, process, pull, plug, status, update) and status messages, carried in device-related blocks and acknowledged with Alarm_Ack.
- **PROFIBUS PA** devices add a profile-defined DIAGNOSIS field and a status byte on each process value.
- Each diagnostic exchange costs bus time (about 242 µs for an 11-byte block at 1.5 Mbit/s, excluding TSDR and idle times), so avoid chattering diagnostics.

**Conclusion**

PROFIBUS diagnostics form a layered model. The fixed standard block answers whether the device is alive and correctly parameterized and configured. The extended area narrows a fault to a device, module, or channel and gives it a standardized error type. DP-V1 alarms and status messages add event semantics with acknowledgment. Together with accurate GSD texts and well-behaved slave firmware, this gives maintenance staff the exact location and nature of a fault. Bit positions and block layouts shown here follow the DP-V0 and DP-V1 specifications as commonly documented, but exact keyword spellings, alarm field layouts, and master-side access functions should be confirmed against the current IEC 61158, IEC 61784, PI documentation, and the vendor manuals of the specific products.

**Related Topics**

- PROFIBUS DP-V1 acyclic communication (MSAC_C1 and MSAC_C2 services, data records)
- GSD file structure and device description keywords
- PROFIBUS bus parameters and timing (slot time, TSDR, TTR, watchdog)
- Slave startup sequence: Set_Prm, Chk_Cfg, and Data_Exchange
- PROFIBUS PA profiles, device DIAGNOSIS parameters, and NAMUR NE 107
- Bus analyzers and protocol tracing for diagnostic telegrams
- Physical-layer diagnostics: signal quality, reflections, and termination checks
- Master redundancy and diagnostic handling in redundant systems
- PROFIBUS diagnostics in PLC programs (diagnostic interrupts and function blocks)