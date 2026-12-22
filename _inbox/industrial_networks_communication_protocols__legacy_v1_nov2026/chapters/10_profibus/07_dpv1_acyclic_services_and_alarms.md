## DP-V1 Acyclic Services and Alarms


### Overview

**DP-V1** is the first extension of PROFIBUS-DP (the base protocol is called DP-V0). DP-V0 only provides **cyclic** data exchange between a DP master Class 1 and its slaves, plus slave diagnostics and parameterization at startup. DP-V1 adds three major capabilities while remaining backward compatible with DP-V0 devices on the same bus:

1. **Acyclic read/write services** that access any addressable data record of a slave at any time, in parallel with cyclic data exchange.
2. **Alarm handling** with a structured, acknowledged alarm mechanism, replacing the DP-V0 practice of overloading diagnostics.
3. **Extended parameterization and diagnostics** (for example, the DP-V1 status bytes in `Set_Prm` and the alarm and status diagnostic blocks).

Acyclic services are typically used for parameter assignment of field devices, device identification and maintenance data, calibration, and asset management. They are the basis for engineering tools based on FDT/DTM or EDD to configure a device while a plant is running.

**Key Points**

- DP-V1 acyclic services run on **separate Service Access Points (SAPs)** and do not disturb the cyclic Data_Exchange traffic, apart from consuming bus time.
- Two acyclic channels exist: **MSAC_C1** (master Class 1, which is the cyclic controller) and **MSAC_C2** (master Class 2, typically an engineering or diagnostic tool).
- Data is addressed by **slot number**, **index**, and **length**. Slot and index are 8-bit values (0 to 254, with 255 reserved for special use).
- Alarms are **acknowledged** events: the slave signals a pending alarm in the diagnostic message, the master reads the alarm data and acknowledges it, and the slave then releases the alarm.
- Acyclic traffic uses leftover token-holding time. A target rotation time that is too small starves it (see the bus parameter timing rules in IEC 61158 and the engineering tool documentation).
- Exact PDU encodings, state machines, and limits are defined in IEC 61158 (Type 3) and the PROFIBUS specification of PROFIBUS & PROFINET International (PI). Device and tool behavior may vary.

### Architecture of DP-V1

#### Master Classes and Communication Relationships

| Element | Description |
| --- | --- |
| DP master Class 1 (DPM1) | The cyclic controller (PLC or similar). It parameterizes and configures slaves, exchanges cyclic data, and handles alarms. It can also issue acyclic reads and writes (MSAC_C1). |
| DP master Class 2 (DPM2) | An engineering, commissioning, or asset management station. It does not take part in cyclic exchange. It opens acyclic connections to slaves (MSAC_C2). |
| DP slave | Provides cyclic data, accepts acyclic requests on its data records, and raises alarms to its parameterizing master. |

Three acyclic communication relationships exist:

- **MSAC_C1**: connectionless in practice. It uses the same master that is already running the cyclic exchange with the slave, and the acyclic request is **interleaved** with the cyclic Data_Exchange telegram sequence. No connection setup is needed.
- **MSAC_C2**: **connection-oriented**. A Class 2 master first establishes a connection with `Initiate`, then performs `Read`/`Write`/`Data_Transport`, and finally ends it with `Abort`.
- **MSAL_C1**: the alarm channel between the slave and its Class 1 master.

Note: the PROFIBUS specification also defines `MSCY_C1` (cyclic services of the Class 1 master) and `MSCY_C2` (Class 2 cyclic service, used with DP-V2 isochronous or slave-to-slave constructs). This reference focuses on the acyclic and alarm services.

#### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img">
<title>DP-V1 communication relationships (svg_diagram)</title>
<rect x="0" y="0" width="800" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">DP-V1 communication relationships (svg_diagram)</text>
<rect x="60" y="70" width="200" height="80" rx="6" fill="#e3f0ff" stroke="#333333" />
<text x="160" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DP master Class 1</text>
<text x="160" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC: cyclic I/O, alarms,</text>
<text x="160" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">acyclic MSAC_C1</text>
<rect x="540" y="70" width="200" height="80" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="640" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DP master Class 2</text>
<text x="640" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engineering / asset tool</text>
<text x="640" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">acyclic MSAC_C2</text>
<rect x="300" y="260" width="200" height="80" rx="6" fill="#e6f7e6" stroke="#333333" />
<text x="400" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DP-V1 slave</text>
<text x="400" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Slots, indices, data records</text>
<text x="400" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alarm generator</text>
<line x1="200" y1="150" x2="350" y2="260" stroke="#1a5fb4" stroke-width="2" marker-start="url(#d1)" marker-end="url(#d1)" />
<text x="230" y="215" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cyclic data (MSCY_C1)</text>
<text x="230" y="230" font-family="Arial, sans-serif" font-size="11" fill="#111111">Acyclic (MSAC_C1)</text>
<text x="230" y="245" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alarms (MSAL_C1)</text>
<line x1="600" y1="150" x2="450" y2="260" stroke="#b05a00" stroke-width="2" marker-start="url(#d1)" marker-end="url(#d1)" />
<text x="520" y="215" font-family="Arial, sans-serif" font-size="11" fill="#111111">Initiate, Read, Write,</text>
<text x="520" y="230" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data_Transport, Abort</text>
</svg>

### DP-V1 Enablement and Parameterization

DP-V1 is activated per slave. The master recognizes a DP-V1 slave from its GSD (`DPV1_Slave = 1`) and sends the extended `Set_Prm` telegram. The first seven octets are the standard DP-V0 header. The additional **DP-V1 status bytes** follow before the user parameter data.

| Item | Function |
| --- | --- |
| `DPV1_Enable` | Master tells the slave to operate in DP-V1 mode |
| `Fail_Safe` | Slave behaviour on a master stop (continue with substitute values or clear outputs, device-dependent) |
| `Publisher_Enable` | Used with DP-V2 slave-to-slave communication |
| `WD_Base` | Watchdog time base (10 ms or 1 ms) |
| `Check_Cfg_Mode` | Relaxed configuration check |
| Alarm enable bits | Individually enable diagnostic, process, pull/plug, status, update, and manufacturer-specific alarms |
| `Alarm_Mode` | Maximum number of simultaneous active alarms per alarm type (alarm sequence control) |
| Prm structure | Selects block-structured parameter format, if supported |

The GSD keywords that advertise the slave's acyclic capabilities include `C1_Read_Write_supp`, `C1_Max_Data_Len`, `C2_Read_Write_supp`, `C2_Max_Data_Len`, `C2_Max_Count_Channels`, `Max_Initiate_PDU_Length`, and the `*_Alarm_supp` family. The bit positions of the DP-V1 status bytes are defined in IEC 61158 and the PI specification, so consult those documents for bit-level detail.

### Acyclic Data Model: Slot, Index, Length

#### Addressing

A DP-V1 slave exposes its data as **data records**, addressed by:

| Address element | Range | Meaning |
| --- | --- | --- |
| Slot number | 0 to 254 | Logical sub-unit of the device. For modular stations it usually corresponds to the **physical module slot**; slot 0 commonly refers to the device itself (the head station) |
| Index | 0 to 254 | The data record within a slot. 255 is reserved for special purposes |
| Length | 1 to 240 bytes | Number of bytes to read or write in that request (limited by the slave's `C1_Max_Data_Len` or `C2_Max_Data_Len` and by the PDU size) |

Slot/index pairs can be mapped by the vendor. Application profiles (for example, the PROFIBUS PA profile, PROFIdrive, or the I&M functions) pre-assign meaning to certain indices.

#### Index Ranges (Convention)

| Range | Typical use |
| --- | --- |
| 0 to 47 (PROFIBUS convention for DP slaves) | Manufacturer-specific data records for the device or module |
| 48 to 254 | Range split between vendor-specific and profile-specific data records. Profiles reserve defined ranges (for example, the I&M index and profile-specific indices) [Unverified: exact boundaries differ across profiles and device families, check the applicable profile document] |
| 255 | Reserved. Used by some profiles for extension mechanisms |

#### Identification and Maintenance (I&M)

I&M functions provide a standardized, vendor-independent way to read and write identity data over acyclic services. Common data records:

| I&M record | Content |
| --- | --- |
| I&M0 | Mandatory, read-only: manufacturer ID, order ID, serial number, hardware and software revision, profile ID and profile-specific type |
| I&M1 | Plant designation (tag function) and tag location (read/write) |
| I&M2 | Installation date |
| I&M3 | Descriptor (free text) |
| I&M4 | Signature (used for safety-related devices) |

[Unverified] In many DP-V1 devices, I&M data is accessible at slot 0 and a profile-defined index. The exact index depends on the device profile or vendor implementation, so consult the device manual or GSD.

### Acyclic Services

#### Service Summary

| Service | Channel | Description |
| --- | --- | --- |
| `Read` | MSAC_C1, MSAC_C2 | Master reads a data record from a slave identified by slot and index |
| `Write` | MSAC_C1, MSAC_C2 | Master writes a data record to a slave |
| `Initiate` | MSAC_C2 | Class 2 master establishes a connection to a slave |
| `Abort` | MSAC_C2 | Either side terminates the connection |
| `Data_Transport` | MSAC_C2 | Generic data transport on an established connection (vendor-specific or profile-specific use) |
| `Alarm` / `Alarm_Ack` | MSAL_C1 | Slave signals an alarm, master acknowledges |

#### Service Access Points

| SAP | Direction and purpose |
| --- | --- |
| SAP 50 | MSAC_C1 acyclic requests and responses between the Class 1 master and the slave (DP-V1 call, Read/Write) |
| SAP 51 | Alarm acknowledgment (`Alarm_Ack`) and related MSAL_C1 traffic [Unverified: some descriptions pair the alarm acknowledgment with SAP 50 or the Data_Exchange layer, depending on the exact service primitive; consult IEC 61158-5/-6 for the primitive mapping] |
| SAP 49 | MSAC_C2 connection-oriented traffic (Initiate, Read, Write, Data_Transport, Abort) on the slave side |
| SAP 48 | MSAC_C2 request SAP on the master side or an alternate Class 2 relationship (device-dependent) |
| SAP 56 to 59, 60 to 62 | DP-V0 SAPs for global control, diagnosis, parameterization, and configuration. Not part of DP-V1 acyclic traffic |

[Unverified] Mapping of individual SAP numbers to roles should be checked against the PROFIBUS specification before being used in protocol analyzer filters or low-level drivers.

#### MSAC_C1: Class 1 Acyclic Services

The Class 1 master embeds an acyclic request into the normal cyclic poll sequence. Using the token holding time, it follows a Data_Exchange cycle with the acyclic service for the same slave. The protocol uses a **call/response pattern**:

1. The master sends a `Write` or `Read` request (a DP-V1 request PDU) to the slave.
2. The slave answers with a short acknowledgment or, when it needs more time, with a *no-data* response.
3. The master repeats **polling** with a `Read` (or response-fetch) request until the slave returns the final response with data or an error.

Because the slave frequently needs several cycles to fulfil a request (for example, to read data from a sensor or write to non-volatile memory), the response is delivered asynchronously. The master therefore polls the slave on each following cycle until the final response arrives.

#### MSAC_C2: Class 2 Connection-Oriented Services

| Phase | Description |
| --- | --- |
| Connection establishment | Class 2 master sends `Initiate` with parameters (supported features, protocol profile, addressing type, S/D/R addresses). The slave responds positive or negative |
| Data transfer | `Read`, `Write`, or `Data_Transport` requests and responses on the open connection |
| Supervision | Connection may be monitored with a **send timeout** or similar mechanism. If the Class 2 master stops communicating, the slave aborts the connection after the monitoring time |
| Termination | `Abort` from either partner releases the connection resources |

A slave supports a limited number of simultaneous Class 2 connections, declared as `C2_Max_Count_Channels` in the GSD. The maximum PDU size of the `Initiate` request is given by `Max_Initiate_PDU_Length`. The maximum data length for later read/write is `C2_Max_Data_Len`.

#### Message Sequence: Class 2 Read

```mermaid
sequenceDiagram
    participant M2 as Class 2 Master (engineering tool)
    participant S as DP-V1 Slave
    M2->>S: Initiate request (SAP 49)
    S-->>M2: Initiate response (positive)
    M2->>S: Read request (slot, index, length)
    S-->>M2: Acknowledge, response not ready yet
    M2->>S: Poll for response
    S-->>M2: Read response (data record)
    M2->>S: Write request (slot, index, data)
    S-->>M2: Write response (positive)
    M2->>S: Abort
    S-->>M2: Connection released
```

#### Message Sequence: Class 1 Acyclic Write Interleaved with Cyclic Exchange

```mermaid
sequenceDiagram
    participant M1 as Class 1 Master
    participant S as DP-V1 Slave
    M1->>S: Data_Exchange (cyclic outputs)
    S-->>M1: Cyclic inputs
    M1->>S: Write request (slot, index, record data)
    S-->>M1: Short ack, processing
    M1->>S: Data_Exchange (cyclic outputs)
    S-->>M1: Cyclic inputs
    M1->>S: Read response request (poll)
    S-->>M1: Write response (positive or negative)
```

#### Request and Response Header Structure

DP-V1 acyclic PDUs use a compact structure. The fields below describe a Read or Write request on a conceptual level [Unverified: field order and exact byte offsets should be taken from IEC 61158-6 for real implementations]:

| Field | Size | Content |
| --- | --- | --- |
| Function number | 1 byte | Identifies the service, for example Read or Write. Error responses set bit 7 on the function number |
| Slot number | 1 byte | Target slot (0 to 254) |
| Index | 1 byte | Target data record (0 to 254) |
| Length | 1 byte | Number of data bytes requested or provided |
| Data | 0 to 240 bytes | Present in Write requests and in positive Read responses |

#### Negative Responses and Error Codes

A negative response carries a four-byte error block: **Error_Decode**, **Error_Code_1**, **Error_Code_2** (and a status byte for the reporting layer). The codes below are commonly encountered for DP-V1 devices:

| Error_Class (high nibble of Error_Code_1) | Meaning |
| --- | --- |
| 0x0 to 0x9 | Reserved |
| 0xA | **Application**: errors in the application layer of the slave (see table below) |
| 0xB | **Access**: errors related to access rights, invalid indices or slots, or type conflicts |
| 0xC | **Resource**: resources unavailable, temporarily busy, or a constraint conflict |
| 0xD to 0xF | User-specific |

| Common code (Error_Code_1) | Name | Meaning |
| --- | --- | --- |
| 0xA0 | read error | Read of the data record failed on the application side |
| 0xA1 | write error | Write of the data record failed on the application side |
| 0xA2 | module failure | Addressed module is missing or defective |
| 0xA9 to 0xAF | vendor-specific application errors | Device-specific |
| 0xB0 | invalid index | Index not supported by the slave |
| 0xB1 | write length error | Length of the write request is invalid |
| 0xB2 | invalid slot | Slot is not present or not addressable |
| 0xB3 | type conflict | Data type mismatch |
| 0xB4 | invalid area | Address range invalid |
| 0xB5 | state conflict | Operation is not allowed in the current device state |
| 0xB6 | access denied | Write protected or insufficient rights |
| 0xB7 | invalid range | Value outside the allowed range |
| 0xB8 | invalid parameter | Parameter value rejected |
| 0xB9 | invalid type | Unknown data type |
| 0xC0 | read constraint conflict | Resource limits hit during read |
| 0xC1 | write constraint conflict | Resource limits hit during write |
| 0xC2 | resource busy | Device is busy, retry later |
| 0xC3 | resource unavailable | Resource not available |

[Unverified] Verify code values and names against the PI specification and the device manual before depending on them in code. Vendor implementations may use user-specific codes in Error_Code_2.

### Timing and Bus Impact of Acyclic Services

Acyclic requests consume bus time that otherwise would be available for cyclic data. Consequences:

- Each acyclic transaction needs **at least two telegram pairs** on the bus: the request and an initial answer, followed by one or more polling exchanges until the response arrives.
- The master schedules acyclic traffic **within the token holding time** (target rotation time minus real rotation time) after the high-priority cyclic messages, so a small $T_{TR}$ leaves little room for it. A short cycle time target and heavy acyclic use compete for the same bus time.
- Large data records transmit in a single request, since DP-V1 acyclic services use one PDU of up to 240 data bytes. Larger records must be split by the application or the profile (for example, a profile with block transfers over several indices).

A planning estimate for the bus time consumed by one acyclic Read of $n$ response bytes at baud rate $f_{baud}$, with $k$ polling cycles until the slave answers:

$$T_{acyc} \approx (k+1) \times \left( T_{req} + T_{SDR} + T_{resp} + T_{ID1} \right)$$

where $T_{req}$ and $T_{resp}$ are the frame transmission times. Each UART character takes 11 bit times, and a frame in SD2 format with $n$ data bytes has about $9 + n$ characters, so:

$$T_{frame}(n) = 11 \times (9 + n)\ \text{bit times}$$

**Worked example (estimate).** A 100-byte acyclic read at 1.5 Mbit/s ($t_{bit} \approx 0.667\ \mu s$), with the slave answering after $k = 2$ polling cycles:

- Initial request frame (4 data bytes for the call header): $11 \times (9 + 4) = 143$ bit times
- Polling frame (short, 4 bytes): 143 bit times
- Response frame (100 data bytes plus header, about 104 bytes): $11 \times (9 + 104) = 1243$ bit times
- Assume $T_{SDR}$ of 100 bit times and $T_{ID1}$ of 37 bit times per exchange [Inference: illustrative only]

Total, approximating each poll with a short request and the last with the full response:

$$T_{acyc} \approx 3 \times (143 + 100 + 37) + (1243 - 143) = 840 + 1100 = 1940\ \text{bit times} \approx 1.29\ \text{ms}$$

This is spread over several bus cycles, since the master interleaves only one acyclic exchange per slave per cycle. The real latency from the application's viewpoint is several cycle times, and depends on the master implementation, the slave's processing time, and the bus load.

### Alarm Handling

#### Why DP-V1 Alarms

In DP-V0, a slave signalled events using the **diagnostic message** only. The slave raised `Ext_Diag` and the master polled the diagnostic. There was no standard acknowledgement, and fast-changing events could be lost or overwritten. DP-V1 introduces **alarm types** with defined semantics, a **sequence number**, and an **acknowledgement** from the master.

#### Alarm Types

| Alarm type | Code | Description |
| --- | --- | --- |
| Diagnostic alarm | 1 | A device or module reports a diagnostic condition, for example wire break, short circuit, or overtemperature |
| Process alarm | 2 | A process event, for example a limit value crossing on an analog input |
| Pull alarm | 3 | A module was removed from its slot |
| Plug alarm | 4 | A module was inserted into a slot |
| Status alarm | 5 | A module status changed, for example operating mode transition of a connected device |
| Update alarm | 6 | A parameter was changed locally on the device |
| Manufacturer-specific alarm | 31 | Vendor-defined event |
| Diagnostic alarm disappears | 126 | [Unverified] Some implementations use extended codes to signal the disappearance of a diagnostic condition |

[Unverified] Alarm type codes should be confirmed against IEC 61158 and the device GSD. Pull and plug are sometimes listed as a combined "pull/plug alarm" in GSD keywords (`Pull_Plug_Alarm_supp`), while the alarm types themselves are separate.

#### Alarm Message Structure

An alarm is transported as part of the slave diagnostic response, in an **Alarm status block** (an extended diagnostic block). The alarm diagnostic data contains:

| Field | Content |
| --- | --- |
| Header | Block length and the block type for alarm data |
| Alarm type | One of the alarm types above |
| Slot number | Slot of the module that raised the alarm |
| Alarm specifier | Includes the **sequence number** (5 bits), and flags for *added* alarm, *disappeared* alarm, and *add/disappear unknown* (error), as well as the alarm acknowledgement state |
| Alarm data | Diagnostic-specific or process-specific user data. Some alarm types include additional bytes of manufacturer data |

The **sequence number** increments for each new alarm and lets the master detect lost or duplicated alarm events. Many devices also expose two flag bits: `Add_Ack` (the slave expects an acknowledgement) and `Appears` / `Disappears`, to signal the state of the underlying condition.

[Unverified] The exact bit layout of the alarm specifier (sequence number position, flags, field width) must be taken from IEC 61158-6 when decoding alarm frames manually.

#### Alarm Flow

```mermaid
sequenceDiagram
    participant S as DP-V1 Slave
    participant M as Class 1 Master
    participant P as PLC Program
    S->>S: Event occurs (for example wire break)
    S-->>M: Diagnosis response with Ext_Diag set and alarm block
    M->>M: Decode alarm type, slot, sequence number
    M->>P: Trigger alarm OB or event handler
    P->>P: Process alarm
    P-->>M: Handling done
    M->>S: Alarm acknowledgment (Alarm_Ack, type, slot, sequence number)
    S-->>M: Acknowledgment accepted, alarm released
    S->>S: Next queued alarm may now be signalled
```

#### Alarm Sequence Control

To avoid flooding the master, the slave controls how many alarms it may have outstanding:

- The **alarm sequence mode** is parameterized in the `Set_Prm` DP-V1 status bytes. Some devices allow only **one alarm of any type** to be active (sequence mode off), others allow **one per alarm type** or several simultaneously, up to a device-specific limit.
- If the slave has the maximum number of unacknowledged alarms, it **queues** new events internally until an acknowledgement arrives. If its queue overflows, it sets an overflow indication in the diagnostic and may lose events.
- The master must **acknowledge each alarm** (type, slot, sequence number) after processing it. An unacknowledged alarm blocks the slave from releasing its alarm resources and, depending on implementation, from raising the next alarm of that type.

[Unverified] The exact number of simultaneous alarms and the queue behavior are device-specific. See the GSD (`Alarm_Mode` related keywords) and the device manual.

#### Interplay with Standard Diagnostics

DP-V1 devices still use the 6-byte standard diagnostic header. Relevant behavior:

- When an alarm is pending, the slave sets the **Ext_Diag** bit in diagnostic byte 1. The master reads the full diagnostic response.
- Extended diagnostic content is organized in **blocks**, each with a header giving its type: **device-related**, **identifier-related**, **channel-related**, **alarm** (status blocks, alarm blocks), and **manufacturer-specific** blocks.
- The alarm block is distinct from a **diagnostic alarm**: the alarm block *transports* any alarm, and the diagnostic alarm type is just one of those.
- `Ext_Diag_Overflow` (diagnostic byte 3, bit 7) indicates that more diagnostic data exists than fits in the buffer.
- `Stat_Diag` or `Prm_Req` flags keep their DP-V0 meaning.

### GSD Keywords for DP-V1 Features

| Keyword | Function |
| --- | --- |
| `DPV1_Slave` | Slave supports DP-V1 and the extended `Set_Prm` header |
| `C1_Read_Write_supp` | Class 1 acyclic Read/Write supported |
| `C1_Max_Data_Len` | Maximum acyclic data length for Class 1 |
| `C1_Response_Timeout` | Time in units of 10 ms the master may wait for a Class 1 response [Unverified: exact unit should be checked in the GSD specification] |
| `C2_Read_Write_supp` | Class 2 acyclic Read/Write supported |
| `C2_Max_Data_Len` | Maximum data length for Class 2 |
| `C2_Response_Timeout` | Response timeout for Class 2 |
| `C2_Max_Count_Channels` | Number of simultaneous Class 2 connections |
| `Max_Initiate_PDU_Length` | Maximum Initiate PDU size |
| `Diagnostic_Alarm_supp`, `Process_Alarm_supp`, `Pull_Plug_Alarm_supp`, `Status_Alarm_supp`, `Update_Alarm_supp`, `Manufacturer_Specific_Alarm_supp` | Supported alarm types |
| `Alarm_Sequence_Mode_Count` | Maximum number of simultaneous active alarms [Unverified: keyword spelling and semantics should be validated in the GSD specification] |
| `Extra_Alarm_SAP_supp` | Extra SAP for alarm acknowledgement |
| `Alarm_Mode`-related entries | Alarm queue handling |
| `Ident_Maintenance_supp` | Slave supports I&M functions |
| `WD_Base_1ms_supp` | 1 ms watchdog base supported |

### Example GSD Fragment



```
; DP-V1 features of a fictitious modular I/O device
DPV1_Slave                 = 1
C1_Read_Write_supp         = 1
C1_Max_Data_Len            = 240
C2_Read_Write_supp         = 1
C2_Max_Data_Len            = 240
C2_Max_Count_Channels      = 2
Max_Initiate_PDU_Length    = 52
Diagnostic_Alarm_supp      = 1
Process_Alarm_supp         = 1
Pull_Plug_Alarm_supp       = 1
Status_Alarm_supp          = 0
Update_Alarm_supp          = 1
Manufacturer_Specific_Alarm_supp = 0
Ident_Maintenance_supp     = 1
WD_Base_1ms_supp           = 1
```

### Programming Interfaces in Controllers

Most controllers expose DP-V1 acyclic services through function blocks or system calls. Names differ per vendor, but the pattern is similar.

| Vendor interface (examples) | Function |
| --- | --- |
| Siemens SIMATIC | `RDREC` and `WRREC` function blocks for data record read and write, `RALRM` for alarm reception, `SFC13` for diagnostic data |
| PROFIBUS function block libraries from other vendors | `READ_RECORD`, `WRITE_RECORD`, and alarm handlers |
| PC-based master stacks and drivers | API calls such as `DP_Read`, `DP_Write`, and `DP_Initiate`, plus callbacks for alarm events [Inference: names vary by driver] |

#### Pseudo-code: Reading a Data Record from a Controller

The following is **illustrative pseudo-code** and does not represent a specific vendor API:



```
// Read data record: slot 1, index 130, 8 bytes
request.hardware_id   = slave_id          // addresses the slave
request.slot          = 1
request.index         = 130
request.length        = 8
request.start         = TRUE              // rising edge triggers the job

WHILE NOT (response.done OR response.error) DO
    call_read_record(request, response)   // must be called every scan until finished
END

IF response.done THEN
    process(response.data[0..response.length-1])
ELSE
    log_error(response.error_code_1, response.error_code_2)
END
```

Key implementation points:

- The call is **asynchronous**: the job needs several scans or bus cycles to finish, so the function must be called repeatedly or must use a done/busy handshake.
- The **slot and index** values come from the device documentation, not from the GSD.
- Only one job per slave and master relationship should be in progress at a time. Starting another job before the previous one completes may produce a busy error [Inference: behavior depends on the controller].
- Alarm handlers must read the alarm data in the alarm handling routine and complete it quickly, since the slave may hold further alarms until the acknowledgement is sent.

### DP-V1 in Engineering and Asset Management

| Technology | Use of DP-V1 acyclic services |
| --- | --- |
| FDT/DTM | Class 2 master driver (communication DTM) opens connections and exchanges data records with device DTMs. The DTM knows the slot/index layout of the device |
| EDD (EDDL) | A host reads parameter data records and presents them using a text description of the device |
| PROFIBUS PA | PA profile devices use DP-V1 acyclic services as the primary parameter access path, through a DP/PA coupler or link |
| PROFIdrive | The parameter channel uses acyclic data records for drive parameter reads and writes |
| Condition monitoring and I&M readers | Poll I&M records and diagnostic data from many devices over the Class 2 relationship |

### Compatibility and Mixed Operation

- A DP-V1 master can operate DP-V0 slaves, using only cyclic exchange and the DP-V0 diagnostic mechanism.
- A DP-V0 master cannot use DP-V1 features, but it can still communicate with a DP-V1 slave in DP-V0 mode when the slave supports the fallback and the master sends no DP-V1 `Set_Prm` header [Inference: depends on slave implementation, many slaves operate in DP-V0 mode when parameterized without the V1 header].
- Mixed buses are common. The bus parameters and the token rotation time must account for the DP-V1 traffic of the V1 slaves and the Class 2 tools.
- A Class 2 master may be connected temporarily. Its traffic is added to the bus load, so connecting an engineering tool may extend the real rotation time.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Read or write returns "invalid index" (0xB0) or "invalid slot" (0xB2) | Wrong slot/index from the manual, or the module is not configured in that slot | Check the slot numbering convention (slot 0 versus first module), and the configured module list |
| Acyclic jobs time out | $T_{TR}$ too small, so no time remains after cyclic traffic, or the response timeout in the master is too short | Increase $T_{TR}$, check the master response timeout setting |
| Class 2 tool cannot connect | No free Class 2 connection (`C2_Max_Count_Channels` reached) or wrong address or SAP | Close other tools, check the slave configuration |
| `Resource busy` (0xC2) error | The slave is processing a previous request, or the device is in a state that blocks the operation | Retry after a delay, avoid simultaneous parameter access from two tools |
| Alarms are never received | Alarm types not enabled in `Set_Prm`, or the controller alarm handler not configured | Enable the alarm types in the engineering tool and confirm the controller's alarm logic |
| Alarms stop after the first event | Alarm not acknowledged, so the slave does not release the alarm | Make sure the alarm handling code completes the acknowledgement |
| Cycle time grows when a Class 2 tool is connected | Acyclic traffic consuming token holding time | Limit polling rates in the tool, increase $T_{TR}$ consciously |
| Slave shows `Ext_Diag_Overflow` | More diagnostic or alarm data than the buffer can hold | Check `Max_Diag_Data_Len` in the GSD, reduce the number of active diagnostic sources |
| DP-V1 features unavailable although the device supports them | GSD revision too old, or the master or tool does not support DP-V1 | Use a current GSD and a DP-V1-capable master firmware |

A PROFIBUS protocol analyzer, filtered on the acyclic SAPs, is the most direct way to see the request, the interim responses, the final response, and any error codes on the wire.

### Best Practices

- Use the **documented slot and index layout** of the device. Do not probe unknown indices on a running plant, because some write operations may change device configuration.
- Limit the **polling rate** of asset management and monitoring tools so that acyclic traffic does not delay cyclic data.
- Choose $T_{TR}$ so that acyclic and alarm traffic has headroom, and verify the real cycle time with the tool connected.
- **Enable only the alarm types** that the application processes. Unused alarms increase diagnostic traffic and controller load.
- Implement alarm handling to **acknowledge quickly** and without blocking calls.
- Treat write operations to data records as potentially persistent (non-volatile memory has limited write cycles). Avoid cyclic writes to parameter records.
- Check the **data record length limit** (`C1_Max_Data_Len`, `C2_Max_Data_Len`) before designing large data transfers.
- Maintain consistent **GSD versions** across engineering tools, so slot/index definitions and DP-V1 keywords match the device firmware.
- Document the I&M tag data (plant designation and location) as part of commissioning.

**Conclusion**

DP-V1 extends PROFIBUS-DP with acyclic read/write access to slot- and index-addressed data records, connection-oriented Class 2 communication for engineering and asset tools, and an acknowledged alarm mechanism with defined alarm types and sequence control. These additions allow device parameterization, identification, and event handling during live operation without disturbing the cyclic exchange, as long as the bus parameters leave enough token holding time for the extra traffic. Correct parameterization of the DP-V1 status bytes, accurate use of slot and index addresses, and prompt alarm acknowledgement are the main factors for reliable operation.

**Related Topics**

- PROFIBUS-DP telegram structure and Service Access Points (SAPs)
- Extended diagnostics: device-, identifier-, and channel-related blocks
- DP-V2: isochronous mode, slave-to-slave communication, and clock synchronization
- PROFIBUS PA profiles and the DP/PA link
- Identification and Maintenance (I&M) functions
- FDT/DTM and EDD device integration
- PROFIdrive parameter channel
- Bus parameters and token rotation time planning for acyclic traffic
- PROFIsafe and its interaction with DP-V1 acyclic data
- Migration from PROFIBUS to PROFINET acyclic record data services