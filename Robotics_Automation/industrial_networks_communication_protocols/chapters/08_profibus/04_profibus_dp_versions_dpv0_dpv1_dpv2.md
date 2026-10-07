## PROFIBUS DP Versions (DP-V0, DP-V1, DP-V2)


### Introduction

PROFIBUS DP (Decentralized Periphery) has evolved through three functional levels, each backward compatible with the previous one. All versions share the same Fieldbus Data Link layer (FDL, OSI Layer 2), the same RS-485 or fiber physical layer, and the same hybrid medium access (token passing among masters plus master-slave polling). The versions differ in the services offered at the application level (OSI Layer 7 interface).

| Version | Introduced (approx.) | Focus | Main additions |
| --- | --- | --- | --- |
| **DP-V0** | 1993 | Cyclic I/O exchange | Cyclic data exchange, diagnostics, parameterization, configuration, sync/freeze |
| **DP-V1** | Late 1990s | Acyclic access and alarms | Acyclic read/write (MSAC_C1, MSAC_C2), alarm handling, slot/index addressing |
| **DP-V2** | Early 2000s | Motion control and distributed intelligence | Isochronous mode, slave-to-slave communication (DXB), time stamping, upload/download, redundancy |

**Key Points**

- Versions are cumulative. A DP-V1 device supports all DP-V0 functions, and a DP-V2 device supports DP-V0 and DP-V1 functions.
- A slave declares its supported features in the **GSD** file. The master and engineering tool decide which features to use.
- Mixed operation is possible. A DP-V0 master can operate DP-V1/V2 slaves using only DP-V0 functions, and a DP-V1 master can operate DP-V0 slaves.
- Details such as telegram sizes, timing, and optional features may vary by vendor and standard edition. Verify against the device GSD and the current PI specification.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cumulative DP Versions (svg_diagram)</text>
<rect x="40" y="200" width="640" height="70" fill="#dbeafe" stroke="#1e40af" />
<text x="360" y="222" text-anchor="middle" font-weight="bold" fill="#111111">DP-V0</text>
<text x="360" y="242" text-anchor="middle" fill="#111111">Cyclic Data_Exchange, Diagnosis, Set_Prm, Chk_Cfg, Global_Control (SYNC/FREEZE)</text>
<rect x="110" y="120" width="500" height="70" fill="#dcfce7" stroke="#166534" />
<text x="360" y="142" text-anchor="middle" font-weight="bold" fill="#111111">DP-V1</text>
<text x="360" y="162" text-anchor="middle" fill="#111111">Acyclic MSAC_C1 / MSAC_C2, alarms, slot and index addressing</text>
<rect x="180" y="40" width="360" height="70" fill="#fef3c7" stroke="#92400e" />
<text x="360" y="62" text-anchor="middle" font-weight="bold" fill="#111111">DP-V2</text>
<text x="360" y="82" text-anchor="middle" fill="#111111">Isochronous mode, DXB slave-to-slave, time stamp, upload/download</text>
</svg>

---

### Common Foundation

#### Roles

| Role | Function |
| --- | --- |
| **Class 1 master (DPM1)** | Owns slaves. Performs cyclic exchange, parameterization, configuration, and diagnostics. Typically a PLC. |
| **Class 2 master (DPM2)** | Engineering, commissioning, monitoring. Does not own slaves. Uses acyclic services to read data and configuration. |
| **Slave** | Passive device. It replies when polled. |

#### Layer 2 Basis

Each character has 11 bits (1 start, 8 data, 1 even parity, 1 stop). The DP telegrams use the SD2 (variable length, `0x68`), SD1, SD3, SD4 (token), and SC delimiters, with an arithmetic-sum frame check sequence. The bit and character times are:

$$t_{bit} = \frac{1}{f_{baud}}, \qquad t_{char} = 11 \cdot t_{bit}$$

DP-V0 uses Layer 2 services **SRD** (Send and Request Data with reply) for cyclic exchange and **SDN** (Send Data with No acknowledge) for global control. DP-V1 adds services through Service Access Points (SAPs) for acyclic communication.

#### Service Access Points

| SAP (decimal) | Service | Version |
| --- | --- | --- |
| 60 | `Data_Exchange` default (no SAP used, default SAP) | V0 |
| 56 | `Slave_Diag` | V0 |
| 61 | `Set_Prm` | V0 |
| 62 | `Chk_Cfg` | V0 |
| 58 | `Get_Cfg` | V0 |
| 55 | `Global_Control` | V0 |
| 57 | `Set_Slave_Add` | V0 |
| 49 to 54 | Various (for example `Read_Inputs`/`Read_Outputs` at 56/57 depending on the class 2 usage) | V0 (class 2) |
| 50 | MSAC_C1 (class 1 acyclic) | V1 |
| 48 | MSAC_C2 (class 2 acyclic) | V1 |

SAP numbers listed here are indicative of the standard assignment. Verify exact values in the specification before implementation, because some SAPs are used in different ways by class 1 and class 2 masters.

---

### DP-V0: Cyclic Core

#### Feature Set

| Feature | Description |
| --- | --- |
| Cyclic `Data_Exchange` | The master writes outputs and reads inputs of each slave in one SRD request/response pair |
| `Slave_Diag` | Reads 6 standard diagnostic bytes plus optional extended diagnostics |
| `Set_Prm` | Sends parameters: station status, watchdog, minimum $T_{SDR}$, ident number, group assignment, user parameters |
| `Chk_Cfg` | Sends the expected configuration as module identifier bytes |
| `Get_Cfg` | Reads the actual configuration from the slave |
| `Global_Control` | Broadcast or multicast commands (SDN) to slaves and groups |
| `Set_Slave_Add` | Changes the address of a slave that supports it (address 126 default) |
| `Read_Inputs` / `Read_Outputs` | Class 2 master reads process data without owning the slave |
| Watchdog | Slave detects master failure and moves outputs to a safe state |

#### Slave State Machine

```mermaid
stateDiagram-v2
    [*] --> PowerOn
    PowerOn --> WaitPrm: Initialization complete
    WaitPrm --> WaitCfg: Set_Prm accepted
    WaitCfg --> DataExchange: Chk_Cfg accepted
    WaitPrm --> WaitPrm: Set_Prm rejected
    WaitCfg --> WaitPrm: Chk_Cfg rejected
    DataExchange --> WaitPrm: Watchdog timeout or Set_Prm from master
    DataExchange --> DataExchange: Cyclic Data_Exchange
```

#### Start-Up Sequence

1. `Slave_Diag`: the master reads the diagnostics to see whether the slave is present, and whether it is already owned by another master (the `Master_Lock` and `Prm_Fault` bits).
2. `Set_Prm`: parameter data is sent.
3. `Chk_Cfg`: expected module configuration is sent.
4. `Slave_Diag`: the master checks that the slave accepted the parameters and configuration (`Prm_Fault`, `Cfg_Fault`, and `Not_Ready` cleared).
5. `Data_Exchange`: cyclic exchange starts.

#### Parameter Telegram (Set_Prm)

The first 7 bytes are standardized:

| Byte | Content |
| --- | --- |
| 1 | Station status: `Lock_Req`, `Unlock_Req`, `Sync_Req`, `Freeze_Req`, `WD_On` |
| 2 | Watchdog factor 1 (WD_Fact_1) |
| 3 | Watchdog factor 2 (WD_Fact_2) |
| 4 | Minimum station delay responder ($\min T_{SDR}$) |
| 5 to 6 | Ident number (high and low byte) |
| 7 | Group ident |
| 8 onward | DP-V1 status bytes (in DP-V1 masters), then user parameters (device-specific) |

The watchdog time is the product of the two factors and a fixed base of 10 ms:

$$T_{WD} = 10\ \text{ms} \cdot WD\_Fact\_1 \cdot WD\_Fact\_2$$

The factors are each 1 to 255, so the range extends from 10 ms up to roughly 650 s. It should be several times the master's worst-case cycle time, so that a single lost telegram does not trip the slave.

**Example:** With $WD\_Fact\_1 = 10$ and $WD\_Fact\_2 = 5$, $T_{WD} = 10 \cdot 10 \cdot 5 = 500\ \text{ms}$.

#### Standard Diagnostic Bytes

| Byte | Bits and meaning (selected) |
| --- | --- |
| 1 (Station_Status_1) | `Station_Non_Existent`, `Station_Not_Ready`, `Cfg_Fault`, `Ext_Diag`, `Not_Supported`, `Invalid_Slave_Response`, `Prm_Fault`, `Master_Lock` |
| 2 (Station_Status_2) | `Prm_Req`, `Stat_Diag`, fixed 1, `WD_On`, `Freeze_Mode`, `Sync_Mode`, reserved, `Deactivated` |
| 3 (Station_Status_3) | `Ext_Diag_Overflow` |
| 4 (Master_Add) | Address of the master that parameterized the slave (255 if none) |
| 5 to 6 (Ident_Number) | Slave ident number |

Extended diagnostics follow after byte 6, in three formats in DP-V0: **device-related**, **identifier-related** (module status), and **channel-related** (channel number, type, and error code).

#### Global Control Commands

| Command | Effect |
| --- | --- |
| `SYNC` | Slaves apply the last received output data to their outputs at the same time, and keep the outputs frozen until the next `SYNC` |
| `UNSYNC` | Cancel `SYNC` mode |
| `FREEZE` | Slaves latch the current input state, which the master then reads (consistent snapshot across slaves) |
| `UNFREEZE` | Cancel `FREEZE` mode |
| `CLEAR_DATA` | Outputs go to the safe state |

The commands are sent using SDN with a group selection mask, so they act on up to eight groups.

#### Data Sizes

| Item | Typical limit |
| --- | --- |
| Input data per slave | Up to 244 bytes |
| Output data per slave | Up to 244 bytes |
| Input plus output combined | Up to 368 bytes for some implementations |
| Total diagnostic data | Up to 244 bytes |

Limits depend on the device. See the GSD keywords `Max_Input_Len`, `Max_Output_Len`, and `Max_Data_Len`.

#### Configuration Bytes (Identifiers)

`Chk_Cfg` carries one or more **identifier bytes**, each describing a module:

| Bits | Meaning |
| --- | --- |
| 0 to 3 | Length code: number of bytes or words minus 1 |
| 4 | Input (1) |
| 5 | Output (1) |
| 6 | Unit: 0 = byte, 1 = word |
| 7 | Consistency: 0 = over byte or word, 1 = over the whole length |

**Example:** `0x21` describes a module with 2 bytes... under this layout, `0x21` has length code 1 (2 units), output bit set, so it is a 2-byte output module. `0x10` is a 1-byte input. Special formats (identifier `0x00` and up, with special identifier bytes) permit longer data, manufacturer-specific bytes, and up to 16 bytes per identifier in the compact format. Verify against the specification for special formats.

---

### DP-V1: Acyclic Communication and Alarms

#### Motivation

DP-V0 only offers cyclic process data plus a limited diagnostic mechanism. For process instrumentation, field devices need parameter access at runtime (calibration, range, units), and events like limit violations should be reported reliably. DP-V1 adds these services without disturbing the cyclic exchange. The PA profile and many drive and encoder profiles rely on DP-V1.

#### Enabling DP-V1

A slave announces DP-V1 capability in the GSD (for example, `DPV1_Slave = 1`) and it is activated through DP-V1 status bytes in the `Set_Prm` telegram (bytes 8 to 10):

| Status byte | Content |
| --- | --- |
| DPV1_Status_1 | `DPV1_Enable`, `Fail_Safe`, `Publisher_Enable` (V2) |
| DPV1_Status_2 | Alarm enables: `Update_Alarm`, `Status_Alarm`, `Vendor_Alarm`, `Diagnostic_Alarm`, `Process_Alarm`, `Pull_Plug_Alarm` |
| DPV1_Status_3 | Alarm mode: maximum number of active alarms |

#### Acyclic Services

Acyclic communication is connection-oriented. A connection is established with an `Initiate` service, used by `Read`, `Write` or `Data_Transport`, and then closed by `Abort`.

| Channel | Master | Services | Notes |
| --- | --- | --- | --- |
| **MSAC_C1** | Class 1 master | `Read`, `Write`, `Alarm`, `Alarm_Acknowledge` | Uses the same master that runs cyclic exchange. The connection is created implicitly at start-up. |
| **MSAC_C2** | Class 2 master | `Initiate`, `Abort`, `Read`, `Write`, `Data_Transport` | Established by the engineering tool at runtime. It normally uses the token to send low-priority telegrams. |

Acyclic telegrams are sent during the master's token holding time, after the cyclic polling of all slaves. They therefore do not disturb the deterministic cyclic part, but their response time depends on the token rotation and bus load.

#### Addressing: Slot and Index

Acyclic data is addressed by **slot number** and **index** (each 0 to 254, with 255 reserved), plus a **length**.

| Field | Meaning |
| --- | --- |
| Slot | Identifies a module or block in a modular device (or a block instance in a PA device) |
| Index | Identifies a data record within the slot |
| Length | Number of bytes to read or write |

```text
Read request (conceptual)
| Function_Num=0x5E | Slot_Number | Index | Length |

Read response (positive)
| Function_Num=0x5E | Slot_Number | Index | Length | Data... |

Error response
| Function_Num=0xDE | Error_Decode | Error_Code_1 | Error_Code_2 |
```

The function numbers above (`0x5E` for read, `0x5F` for write, `0x5C` for alarm, `0x5D` for alarm acknowledge, `0x57`/`0x58` for initiate/abort on MSAC_C2, `0x51` for data transport) are commonly cited values. Verify against the current specification when implementing.

Index ranges are partly reserved. Manufacturers use the lower index range for device-specific data, and profiles such as PA, PROFIdrive, and the Common Application Profile define standard records. PA devices use slot and index to reach the physical, transducer, and function block parameters.

**Example:** A PA pressure transmitter has slot 1 for the Analog Input function block. The controller reads the block's `OUT_SCALE` parameter with `Read(slot = 1, index = 12, length = 8)`. The actual slot and index depend on the device's block structure, so consult the device documentation or the GSD/EDD.

#### Error Codes

| Field | Meaning (selected) |
| --- | --- |
| `Error_Decode` | `0x80` = DP-V1 error format |
| `Error_Code_1` | Error class and code, for example `0xA0` read error, `0xA1` write error, `0xA2` module failure, `0xB0` invalid index, `0xB1` write length error, `0xB2` invalid slot, `0xB3` type conflict, `0xB4` invalid area, `0xB5` state conflict, `0xB6` access denied, `0xB7` invalid range, `0xB8` invalid parameter, `0xB9` invalid type |
| `Error_Code_2` | Manufacturer-specific |

#### Alarm Handling

DP-V1 defines an **alarm mechanism** to report events reliably. An alarm is sent from the slave to the master when the alarm enable bit is set, and the slave holds the alarm until the master acknowledges it.

| Alarm type | Meaning |
| --- | --- |
| Diagnostic alarm | A diagnostic event occurred or cleared (for example, wire break) |
| Process alarm | Process value limit reached (for example, high or low threshold) |
| Pull alarm | Module removed |
| Plug alarm | Module inserted |
| Status alarm | Module status changed (for example, run/stop) |
| Update alarm | Parameter change accepted |
| Manufacturer-specific alarm | Vendor-defined |

**Transport of alarms:** The slave signals a pending alarm in the extended diagnostics (the `Ext_Diag` bit and an alarm status PDU). The master then reads the alarm data with the `Slave_Diag` service or through MSAC_C1, and confirms with an `Alarm_Acknowledge`. Only after acknowledgement can the slave send the next alarm of the same type (alarm sequence handling). The maximum number of parallel active alarms is set in `DPV1_Status_3`.

```mermaid
sequenceDiagram
    participant S as Slave
    participant M as Class 1 Master
    S->>S: Event occurs (for example, wire break)
    S-->>M: Diagnostic response with Ext_Diag set and alarm PDU
    M->>S: Acknowledge via Alarm_Acknowledge (MSAC_C1)
    S-->>M: Next diagnostic response (alarm cleared or next alarm)
    M->>M: Forward alarm to the controller application
```

#### Extended Diagnostics in DP-V1

DP-V1 adds diagnostic block types beyond the V0 formats: the **status message** (module status), the **alarm PDU** (alarm type, slot, sequence number, additional data), and a **diagnostic PDU** format that uses the channel-related diagnostics with standardized error types (for example, short circuit, undervoltage, overvoltage, overload, overtemperature, wire break, upper or lower limit exceeded, error, and so on).

#### Fail-Safe Mode

With `Fail_Safe` enabled in `DPV1_Status_1`, a slave stays in data exchange even if the master reports that it is in the STOP state. The master sends outputs with a data length of zero (or empty telegrams), and the slave applies safe outputs, instead of receiving old data. This distinguishes a master "STOP" from a bus failure.

#### DP-V1 Timing Effects

Acyclic services use low-priority telegrams, so they are affected by the token holding time:

$$T_{TH} = T_{TR} - T_{RR}$$

If $T_{TH} \le 0$, only one high-priority message may be sent, and acyclic traffic waits. An engineering tool reading many parameters through MSAC_C2 can therefore be slow on a heavily loaded bus, and it is usually not deterministic. Response time for `Read` and `Write` on MSAC_C1 depends on how the master schedules acyclic requests between cyclic cycles. Behavior is implementation dependent.

---

### DP-V2: Isochronous Mode, Slave-to-Slave Communication, and More

#### Motivation

DP-V2 targets **drive technology and motion control**, where multiple axes must be synchronized within microseconds, and where slaves need to exchange data directly, for example between a master encoder and slave drives, without routing through the controller.

#### Isochronous Mode (IsoM)

In isochronous mode, the bus cycle is **equidistant**: a fixed cycle time $T_{DP}$ with a low jitter, and all slaves and the master synchronize their local clocks to the bus cycle.

| Element | Description |
| --- | --- |
| **Global Control clock telegram** | The master broadcasts a `Global_Control` telegram (SDN) at the start of each cycle. Slaves use it as a synchronization reference. |
| **Cyclic part** | High-priority `Data_Exchange` with all isochronous slaves, followed by an idle reserve |
| **Acyclic part** | Token passing, low-priority services, and DP-V1 acyclic communication happen in the remaining time |
| **Clock synchronization** | Slaves derive a common time base and typically maintain a PLL to the clock telegrams |
| **Jitter** | Clock jitter of the clock telegram is specified below 1 µs in the standard |
| **Minimum cycle time** | About 250 µs is quoted in the standard for isochronous cycles at 12 Mbit/s with a small number of slaves. The achievable cycle depends on the devices. |

The cycle is divided as follows:

$$T_{DP} = T_{cyc} + T_{acyc} + T_{res}$$

where $T_{cyc}$ is the time for the cyclic exchange with all slaves, $T_{acyc}$ is the time for acyclic services and token passing, and $T_{res}$ is a reserve for jitter and safety margin.

Inside the cycle, the sampling instant and the application instant are defined in slave-relative terms:

| Timing point | Purpose |
| --- | --- |
| $T_I$ (time input) | Instant when the slave samples its inputs relative to the cycle start |
| $T_O$ (time output) | Instant when the slave applies outputs, relative to the cycle start |
| $T_{MAPC}$ (master application cycle) | The master's application cycle time, synchronized to the DP cycle |

The values $T_I$ and $T_O$ are transmitted in the parameter data, so that all axes of a machine sample and actuate at the same instants. This permits a closed control loop across the bus with low, constant dead time.

**Example (illustrative):** A machine with 8 servo drives runs at 12 Mbit/s with 4 bytes of output and 4 bytes of input per drive. The per-drive exchange is on the order of 25 to 30 µs, so 8 drives take about 0.2 to 0.25 ms. Adding the clock telegram, the acyclic window, and a reserve would result in a cycle around 1 ms, and a 1 ms isochronous cycle would be a typical choice. Actual values depend on device $T_{SDR}$ and the master.

```mermaid
gantt
    title Isochronous Cycle (illustrative, not to scale)
    dateFormat X
    axisFormat %s
    section Master
    Clock telegram (Global_Control) :a1, 0, 1
    Cyclic Data_Exchange with slaves :a2, 1, 5
    Acyclic window (token, DP-V1)   :a3, 6, 3
    Reserve                          :a4, 9, 1
```

#### Slave-to-Slave Communication (DXB, Data eXchange Broadcast)

In DXB, one slave acts as a **publisher** that sends its input data in the normal response to the master's request. Other slaves, configured as **subscribers**, listen to the response telegram and read part of the data, so the data flows directly from slave to slave with no additional bus traffic.

| Role | Function |
| --- | --- |
| **Publisher** | Slave that sends data with its cyclic response. It is enabled by `Publisher_Enable` in `DPV1_Status_1`. |
| **Subscriber** | Slave that monitors the publisher's response and extracts data. It gets the publisher's address, offset, and length through a **subscriber table** (`Sl_Sl_Comm`) delivered in the parameter data. |
| **Master** | Class 1 master that configures the relationship and receives the publisher's data normally |

DXB removes the delay of routing data through the master, for example for **master-slave drive coupling** (a leading encoder value delivered to several following drives in the same cycle). The master still owns and parameterizes all slaves.

**Constraints (typical):**

- Publisher and subscribers must be at the same baud rate on the same segment. Repeaters or OLMs must forward the response telegrams to subscribers.
- Subscribers depend on the publisher's response in each cycle. If a publisher fails, the subscribers must apply a substitute value or a safe state, as configured.
- Some sources discuss a fixed number of subscribed data links per slave, which is device dependent. Check the GSD.

#### Additional DP-V2 Functions

| Function | Description |
| --- | --- |
| **Upload and download** | Domain-like services for loading or reading larger data areas (for example, firmware or programs) in segments through MSAC_C2, without stopping cyclic operation |
| **Function invocation** | Start, stop, and control a function on a slave through acyclic services |
| **Time stamping** | Slaves attach a time stamp to events using a synchronized system time from the master (via a time-of-day telegram), which supports a sequence-of-events analysis with resolution better than 1 ms |
| **Redundancy** | Slave-side support for redundant communication paths and redundant masters. Implementation details are vendor-specific, and the DP-V2 specification defines the protocol behavior for redundant slaves. |

#### Profiles Using DP-V2

| Profile | Use of DP-V2 |
| --- | --- |
| **PROFIdrive** | Isochronous mode and DXB for multi-axis synchronization |
| **PROFIsafe** | Runs on top of any DP version using the black channel principle, so it does not depend on DP-V2 |
| **Encoder profile** | Isochronous position acquisition |
| **Time stamp profile** | Sequence-of-events recording |

---

### Comparison of DP-V0, DP-V1, and DP-V2

| Attribute | DP-V0 | DP-V1 | DP-V2 |
| --- | --- | --- | --- |
| Cyclic data | Yes | Yes | Yes (isochronous optional) |
| Acyclic read/write | No | Yes (MSAC_C1, MSAC_C2) | Yes |
| Alarms | Diagnostic bits only | Standardized alarm types with acknowledgement | Yes |
| Addressing of parameters | Not defined | Slot and index | Slot and index |
| Slave-to-slave | No | No | Yes (DXB) |
| Equidistant cycle | No | No | Yes |
| Time stamping | No | No | Yes |
| Upload and download | No | Limited via read/write | Yes |
| GSD keyword (example) | Base GSD | `DPV1_Slave = 1` | Isochronous and publisher keywords |
| Typical applications | Remote I/O, simple drives | Process instrumentation (PA), parameterizable devices, asset management | Multi-axis motion control |
| Compatibility | Baseline | Includes V0 | Includes V0 and V1 |

---

### GSD File Keywords by Version

The GSD is a plain-text file that describes device capabilities. Keywords below indicate typical ones:

```text
; DP-V0 keywords
Ident_Number       = 0x1234
Freeze_Mode_supp   = 1
Sync_Mode_supp     = 1
Set_Slave_Add_supp = 0
Max_Diag_Data_Len  = 16
Min_Slave_Intervall= 6

; DP-V1 keywords
DPV1_Slave         = 1
C1_Read_Write_supp = 1
C2_Read_Write_supp = 1
C1_Max_Data_Len    = 240
C2_Max_Data_Len    = 240
Diagnostic_Alarm_supp = 1
Process_Alarm_supp    = 1
Pull_Plug_Alarm_supp  = 1
Status_Alarm_supp     = 1
Update_Alarm_supp     = 1
Manufacturer_Specific_Alarm_supp = 1
Max_Alarm_Length   = 32

; DP-V2 keywords
Isochron_Mode_supp = 1
IsoM_Min_Cycle_Time = 32   ; in units of 31.25 us (illustrative)
Publisher_supp     = 1
Subscriber_supp    = 1
```

The keywords above are representative. Consult the current GSD specification for the authoritative names, units, and valid ranges.

---

### Implementation and Migration Guidance

#### Choosing the Version

| Need | Minimum version |
| --- | --- |
| Remote I/O with cyclic exchange only | DP-V0 |
| Runtime parameter access, device asset management, PA instruments, alarms | DP-V1 |
| Synchronized multi-axis motion control, slave-to-slave data flow, time stamping | DP-V2 |

#### Design Checks

1. **Master capability:** Confirm that the class 1 master supports the acyclic services and alarms (DP-V1) or isochronous mode (DP-V2) that the project requires. Many PLCs limit the number of DP-V1 slaves or alarms.
2. **Slave GSD:** Import the correct GSD revision that lists the required features.
3. **Bus parameters:** For isochronous systems, set the baud rate to 12 Mbit/s where the cable allows, and let the tool compute the cycle. Include repeater delays.
4. **Acyclic load:** Limit the amount of engineering traffic (MSAC_C2 reads) on a heavily loaded bus, since it competes for the token holding time.
5. **Alarm handling:** Make sure the controller program acknowledges alarms. An unacknowledged alarm blocks new alarms of the same type at that slave.
6. **Watchdog:** Choose a watchdog time in line with the cycle time, or use `Fail_Safe` where the master STOP state must not trigger a bus-level failure.

#### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Slave stuck in parameterization | Ident number mismatch, wrong DP-V1 status bytes, or invalid user parameters | Compare GSD and device ident number, and read the diagnostic bytes (`Prm_Fault`) |
| `Read`/`Write` returns error `0xB0` or `0xB2` | Invalid index or slot | Verify addressing against the device documentation or GSD |
| Acyclic access is slow or times out | Low token holding time, high cyclic load, low baud rate | Check $T_{TR}$ and the master's acyclic scheduling |
| Alarms are not received or repeat | Alarm enable bits not set, or alarm not acknowledged | Check `DPV1_Status_2` and the acknowledge logic |
| Isochronous jitter or lost synchronization | Timing parameters too tight, repeater delays not included, slave not isochronous capable | Recompute with the tool, verify slave capability, and add reserve time |
| Subscriber gets no data | Wrong publisher address or offset, publisher not in data exchange | Check the subscriber table and the publisher state |

**Key Points**

- Feature use is negotiated through the GSD and the parameter telegram, so version support of both the master and the slave decides what is available.
- Acyclic traffic is low priority and not deterministic, whereas isochronous cyclic traffic in DP-V2 is reserved and equidistant.
- Vendor implementations differ in limits (number of alarms, acyclic connections, subscribers), so consult the device and master manuals.

---

### Conclusion

PROFIBUS DP grew in three cumulative steps. DP-V0 established deterministic cyclic exchange with a compact configuration and diagnostic model. DP-V1 added acyclic slot/index access and a standardized alarm mechanism, which enabled parameterization and asset management of field devices, including PA instruments. DP-V2 added isochronous cycles, slave-to-slave publisher/subscriber communication, time stamping, and upload/download services for motion control and distributed applications. Selecting the right version depends on the required determinism, the need for runtime parameter access, and master and device support.

**Related Topics**

- DP Slave Start-Up: Set_Prm, Chk_Cfg, and Diagnostics in Detail
- GSD File Structure and Keyword Reference
- DP-V1 Acyclic Services: MSAC_C1, MSAC_C2, and Slot/Index Addressing
- PROFIBUS Alarm Model and Diagnostic PDU Formats
- Isochronous Mode Timing Calculation and Configuration
- Slave-to-Slave Communication (DXB) Configuration
- PROFIdrive Telegrams and Motion Control over PROFIBUS
- PROFIsafe Black Channel Safety Layer