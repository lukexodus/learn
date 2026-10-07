## GSD Files and Device Configuration


### Introduction

The **GSD (General Station Description)** file is a plain-text device description that a PROFIBUS vendor supplies with every DP or PA device. It gives an engineering tool everything it must know to integrate the device without hard-coding vendor knowledge: supported baud rates, timing values, ident number, cyclic modules, parameters, and optional features such as DP-V1 acyclic access, alarms, isochronous mode, and slave-to-slave communication.

Device configuration in a PROFIBUS system is the process by which an engineering tool reads the GSD, lets the engineer choose modules and parameters, and produces the data that the class 1 master sends to the slave at start-up (`Set_Prm` and `Chk_Cfg`).

| Element | Role |
| --- | --- |
| **GSD file** | Static, vendor-supplied description of one device type (or family) |
| **Ident number** | 16-bit identifier assigned by PI (PROFIBUS & PROFINET International) that links a device to its GSD |
| **Engineering tool** | Imports GSDs, builds the network, assigns addresses, selects modules, and sets parameters |
| **Parameter data (`Set_Prm`)** | Standard bytes plus user parameters sent at start-up |
| **Configuration data (`Chk_Cfg`)** | Identifier bytes describing the expected cyclic modules |
| **Bus parameters** | Baud rate, slot time, $T_{SDR}$ limits, target rotation time, and other timing values computed from the GSD and the topology |

**Key Points**

- The GSD is a **static** description used offline. It is not read from the device at run time.
- The **ident number** in the GSD must match the ident number reported by the device in its diagnostics, otherwise the slave rejects the parameter telegram (`Prm_Fault`).
- GSD syntax, keyword names, and the extensions per DP version are defined by PI in the GSD specification. Keywords below are representative, and exact names, units, and limits should be verified against the current specification revision and the vendor file.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">From GSD to Running Slave (svg_diagram)</text>
<rect x="20" y="60" width="150" height="60" fill="#fef3c7" stroke="#92400e" />
<text x="95" y="86" text-anchor="middle" fill="#111111">GSD file</text>
<text x="95" y="104" text-anchor="middle" fill="#111111">(vendor supplied)</text>
<rect x="220" y="60" width="170" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="305" y="82" text-anchor="middle" fill="#111111">Engineering tool</text>
<text x="305" y="100" text-anchor="middle" fill="#111111">import, select modules,</text>
<text x="305" y="114" text-anchor="middle" fill="#111111">set parameters</text>
<rect x="440" y="60" width="150" height="60" fill="#dcfce7" stroke="#166534" />
<text x="515" y="82" text-anchor="middle" fill="#111111">Class 1 master</text>
<text x="515" y="100" text-anchor="middle" fill="#111111">project download</text>
<rect x="620" y="60" width="120" height="60" fill="#f3e8ff" stroke="#6b21a8" />
<text x="680" y="82" text-anchor="middle" fill="#111111">Slave</text>
<text x="680" y="100" text-anchor="middle" fill="#111111">Data_Exchange</text>
<line x1="170" y1="90" x2="220" y2="90" stroke="#374151" stroke-width="2" />
<line x1="390" y1="90" x2="440" y2="90" stroke="#374151" stroke-width="2" />
<line x1="590" y1="90" x2="620" y2="90" stroke="#374151" stroke-width="2" />

<text x="195" y="150" text-anchor="middle" fill="`#374151`" font-size="11">offline</text>

<text x="405" y="150" text-anchor="middle" fill="`#374151`" font-size="11">Set_Prm, Chk_Cfg</text>

<rect x="20" y="190" width="720" height="80" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="212" text-anchor="middle" fill="#111111" font-weight="bold">What the GSD contributes</text>
<text x="380" y="234" text-anchor="middle" fill="#111111">Ident number, baud rates and timing, module list, parameter texts and ranges,</text>
<text x="380" y="252" text-anchor="middle" fill="#111111">DP-V1/V2 capabilities, diagnostic texts, limits on data length</text>
</svg>

---

### GSD File Fundamentals

#### Format and Naming

| Aspect | Description |
| --- | --- |
| Encoding | Plain ASCII text, one keyword per line, `Keyword = value` |
| Comments | Lines beginning with `;` |
| Case | Keywords are not case-sensitive in most tools, though vendors use the specified capitalization |
| File name | Traditionally an 8.3 style name: 4 characters for the vendor or manufacturer code, 4 characters for the device or ident number, and the extension `.gsd` (default language) or `.gs*` for other languages, such as `.gsg` for German or `.gse` for English |
| Ident number | Hexadecimal value in the file, for example `0x0BB9` |
| Language variants | The language is encoded by the file extension. For example, the third letter selects the language. Newer GSDML files for PROFINET use XML and are a different format |
| Revision | `GSD_Revision` keyword indicates which specification level the file follows (for example 1 to 5). Higher revisions add keywords for newer features |

Modern engineering tools also accept GSD files with extended names, though the 8.3 convention remains the reference.

#### Ident Numbers

The ident number is a 16-bit value:

$$\text{Ident\_Number} \in [0x0000,\ 0xFFFF]$$

PI assigns ident numbers to manufacturers on request, so every device type has a unique number. **Profile ident numbers** (for example for PA devices conforming to the PA profile) let a device operate with a generic, profile-based GSD when a vendor-specific GSD is unavailable. The values assigned to profiles should be looked up in the current PI list.

#### Sections of a GSD

A GSD file is organized (loosely) into these groups of keywords:

| Section | Purpose |
| --- | --- |
| **General specifications** | Vendor, model, revision, ident number, hardware and software release, station type |
| **DP slave specification** | Supported baud rates, timing, sync/freeze support, maximum data lengths, diagnostic length |
| **Parameter definition** | User parameter bytes, their defaults, texts, and permitted values |
| **Module definitions** | Cyclic modules with identifier bytes and length information |
| **Slot definitions** | Modular device slot layout (which modules may go in which slots) |
| **DP-V1 and DP-V2 extensions** | Acyclic capabilities, alarms, isochronous mode, slave-to-slave communication |
| **Diagnostic text definitions** | Device-related, module-related, and channel-related diagnostic strings |
| **Bitmap references** | Device icons used in the engineering tool |

---

### Keyword Reference

#### General Specification Keywords

| Keyword | Meaning |
| --- | --- |
| `#Profibus_DP` | Mandatory first line, identifies a PROFIBUS DP GSD |
| `GSD_Revision` | Specification revision the file conforms to |
| `Vendor_Name` | Manufacturer name |
| `Model_Name` | Device name |
| `Revision` | Device revision |
| `Ident_Number` | 16-bit ident number |
| `Protocol_Ident` | 0 for PROFIBUS DP |
| `Station_Type` | 0 for a DP slave |
| `FMS_supp` | 0 if the device has no FMS support |
| `Hardware_Release`, `Software_Release` | Release strings |
| `Bitmap_Device`, `Bitmap_Diag`, `Bitmap_SF` | Icon file references for normal, diagnostic, and special function states |

#### Baud Rate and Timing Keywords

| Keyword | Meaning |
| --- | --- |
| `9.6_supp`, `19.2_supp`, `31.25_supp`, `45.45_supp`, `93.75_supp`, `187.5_supp`, `500_supp`, `1.5M_supp`, `3M_supp`, `6M_supp`, `12M_supp` | 1 if the baud rate is supported |
| `MaxTsdr_9.6` to `MaxTsdr_12M` | Maximum station delay responder $\max T_{SDR}$ in bit times at each baud rate |
| `MinTsdr` (older files) or the parameter-telegram value | Minimum station delay responder, in bit times |
| `Auto_Baud_supp` | Device detects the bus baud rate automatically |
| `Min_Slave_Intervall` | Minimum interval between two slave polling cycles, in units of 100 µs |
| `Redundancy` | 0 if no redundant medium support |
| `Repeater_Ctrl_Sig` | Type of repeater direction control signal (for example, 0 = not connected) |
| `24V_Pins` | 0 if pins 2 and 7 have no 24 V function |

The engineering tool uses the maximum $\max T_{SDR}$ values across all devices to compute the slot time and the target rotation time. The slot time must cover the slowest responder, the telegram durations, and the cable and repeater delays:

$$T_{SL} \ge T_{SDR,max} + T_{req} + T_{resp} + T_{delays} + \text{margin}$$

#### Functional Keywords

| Keyword | Meaning |
| --- | --- |
| `Freeze_Mode_supp` | Device supports the `FREEZE` global control command |
| `Sync_Mode_supp` | Device supports the `SYNC` global control command |
| `Fail_Safe` | Device supports fail-safe mode (DP-V1) |
| `Set_Slave_Add_supp` | Device accepts `Set_Slave_Add` to change its address |
| `Max_Diag_Data_Len` | Maximum length of the diagnostic telegram |
| `Modular_Station` | 1 for a modular device, 0 for a compact device |
| `Max_Module` | Maximum number of modules |
| `Max_Input_Len`, `Max_Output_Len`, `Max_Data_Len` | Maximum input, output, and combined data length in bytes |
| `Modul_Offset` | Offset of the first module number (typically 0 or 1) |
| `Info_Text` | Free-text device information |
| `Slave_Family` | Application family code (for example drives, encoders, I/O) |

#### DP-V1 Keywords

| Keyword | Meaning |
| --- | --- |
| `DPV1_Slave` | 1 if the device supports DP-V1 |
| `C1_Read_Write_supp` | Acyclic read/write with the class 1 master |
| `C2_Read_Write_supp` | Acyclic read/write with a class 2 master |
| `C1_Max_Data_Len`, `C2_Max_Data_Len` | Maximum acyclic data length |
| `C1_Response_Timeout`, `C2_Response_Timeout` | Response time in units of 10 ms |
| `C2_Max_Count_Channels` | Number of simultaneous class 2 connections |
| `Max_Initiate_PDU_Length` | Maximum length of the initiate PDU |
| `Diagnostic_Alarm_supp`, `Process_Alarm_supp`, `Pull_Plug_Alarm_supp`, `Status_Alarm_supp`, `Update_Alarm_supp`, `Manufacturer_Specific_Alarm_supp` | Alarm types supported |
| `Extra_Alarm_SAP_supp` | Alarms may use a dedicated SAP |
| `Alarm_Sequence_Mode_Count` | Number of simultaneously active alarms |
| `Alarm_Type_Mode_supp` | Device can manage one alarm of each type at a time |

#### DP-V2 Keywords

| Keyword | Meaning |
| --- | --- |
| `Isochron_Mode_supp` | Isochronous mode supported |
| `TBASE_DP`, `TDP_MIN`, `TDP_MAX` | Time base and minimum and maximum DP cycle (illustrative names, verify per revision) |
| `T_DX_MIN`, `T_DX_MAX` | Data exchange time limits in isochronous mode |
| `Publisher_supp`, `Subscriber_supp` | Slave-to-slave roles |
| `Max_Subscriber_Data_Len`, `Max_Publisher_Data_Len` | Limits for DXB data |
| `Time_Stamp_supp` | Time stamping support |
| `Upload_Download_supp` | Upload and download support |

Keyword names in the DP-V2 group vary between GSD revisions in the sources, so consult the PI GSD specification for the authoritative list.

---

### Example GSD File

The following file is illustrative. It shows the structure of a compact-plus-modular DP-V1 device. It is not a real vendor file.

```text
#Profibus_DP
; ---------- General ----------
GSD_Revision        = 4
Vendor_Name         = "Example Automation"
Model_Name          = "RIO-32 Remote IO"
Revision            = "V1.2"
Ident_Number        = 0x0F01
Protocol_Ident      = 0
Station_Type        = 0
FMS_supp            = 0
Hardware_Release    = "A1"
Software_Release    = "V1.2"
Bitmap_Device       = "RIO32_N"
Bitmap_Diag         = "RIO32_D"

; ---------- Baud rates ----------
9.6_supp            = 1
19.2_supp           = 1
45.45_supp          = 1
93.75_supp          = 1
187.5_supp          = 1
500_supp            = 1
1.5M_supp           = 1
3M_supp             = 1
6M_supp             = 1
12M_supp            = 1
MaxTsdr_9.6         = 60
MaxTsdr_19.2        = 60
MaxTsdr_45.45       = 60
MaxTsdr_93.75       = 60
MaxTsdr_187.5       = 60
MaxTsdr_500         = 100
MaxTsdr_1.5M        = 150
MaxTsdr_3M          = 250
MaxTsdr_6M          = 450
MaxTsdr_12M         = 800
Redundancy          = 0
Repeater_Ctrl_Sig   = 2
24V_Pins            = 0
Auto_Baud_supp      = 1

; ---------- Slave features ----------
Freeze_Mode_supp    = 1
Sync_Mode_supp      = 1
Set_Slave_Add_supp  = 0
Min_Slave_Intervall = 6
Modular_Station     = 1
Max_Module          = 8
Max_Input_Len       = 64
Max_Output_Len      = 64
Max_Data_Len        = 128
Max_Diag_Data_Len   = 24
Modul_Offset        = 1

; ---------- DP-V1 ----------
DPV1_Slave                = 1
C1_Read_Write_supp        = 1
C2_Read_Write_supp        = 1
C1_Max_Data_Len           = 64
C2_Max_Data_Len           = 64
C1_Response_Timeout       = 100
C2_Response_Timeout       = 100
C2_Max_Count_Channels     = 2
Max_Initiate_PDU_Length   = 52
Diagnostic_Alarm_supp     = 1
Process_Alarm_supp        = 0
Pull_Plug_Alarm_supp      = 1
Alarm_Sequence_Mode_Count = 1

; ---------- User parameters ----------
User_Prm_Data_Len   = 3
User_Prm_Data       = 0x00,0x01,0x00
Max_User_Prm_Data_Len = 3

PrmText = 1
  Text(0) = "Disabled"
  Text(1) = "Enabled"
EndPrmText

ExtUserPrmData = 1 "Input filter"
  Bit(0) 0 0-1
  Prm_Text_Ref = 1
EndExtUserPrmData
ExtUserPrmData = 2 "Substitute value on failure"
  Unsigned8 0 0-255
EndExtUserPrmData
Ext_User_Prm_Data_Const(0)  = 0x00
Ext_User_Prm_Data_Ref(1)    = 1
Ext_User_Prm_Data_Ref(2)    = 2

; ---------- Modules ----------
Module = "16 DI" 0x10,0x10
  EndModule
Module = "16 DO" 0x20,0x20
  EndModule
Module = "4 AI (16 bit)" 0x53
  EndModule
Module = "4 AO (16 bit)" 0x63
  EndModule

; ---------- Diagnostics text ----------
UnitDiagType = 16
  Value(0) = "Overtemperature"
  Value(1) = "Supply voltage low"
EndUnitDiagType
```

Real GSDs also contain slot definitions, a fuller parameter set, and language-specific text. The values above are chosen only to demonstrate the syntax.

---

### Module Definitions and Identifier Bytes

#### Purpose

A module in a GSD represents one selectable unit of cyclic data (for example, 16 digital inputs). Each module definition contains the **configuration identifier bytes** that the master sends in `Chk_Cfg`, and optional additional parameter data.

```text
Module = "<name>" <config bytes> [, <module ID>]
  [Ext_Module_Prm_Data_Len = n
   Ext_User_Prm_Data_Const(0) = ...]
EndModule
```

#### Identifier Byte Format (Compact)

| Bits | Meaning |
| --- | --- |
| 3 to 0 | Length code: (number of data units − 1) |
| 4 | 1 = input data present |
| 5 | 1 = output data present |
| 6 | Unit: 0 = byte, 1 = word (2 bytes) |
| 7 | Consistency: 0 = consistent over byte or word, 1 = consistent over the whole length |

The data length of a module follows from the identifier byte:

$$n_{units} = (\text{bits}\ 3..0) + 1, \qquad n_{bytes} = n_{units} \cdot (1 + \text{bit}_6)$$

**Examples:**

| Identifier | Bits | Meaning |
| --- | --- | --- |
| `0x10` | Input, length code 0, byte | 1 byte input |
| `0x20` | Output, length code 0, byte | 1 byte output |
| `0x21` | Output, length code 1, byte | 2 bytes output |
| `0x31` | Input and output, length code 1, byte | 2 bytes input and 2 bytes output |
| `0x53` | Input, length code 3, word | 4 words = 8 bytes input |
| `0xD3` | Input, length code 3, word, whole-length consistency | 8 bytes input, consistent over the whole block |

The `Module` lines in the example file above show `0x10,0x10` for "16 DI", which is two 1-byte input identifiers (2 bytes, 16 bits). `0x53` for "4 AI" is 4 words of input.

#### Special Identifier Format

For longer data or manufacturer-specific information, the **special identifier format** is used. The first byte's upper bits are `00`, and further bytes carry the input length, the output length, and optionally manufacturer-specific data.

| Field | Description |
| --- | --- |
| Byte 1 | Bits 7 to 6 = `00` for special format. Bits 5 to 4 select the data direction (input, output, or both). Bits 3 to 0 = number of manufacturer-specific data bytes (0 to 14, 15 = none). |
| Following bytes | Manufacturer-specific bytes, if any |
| Length byte(s) | One byte for output length, one for input length, when the direction bits require them. Each has bit 7 as a word flag, bit 6 as a consistency flag, and bits 5 to 0 as length code. |

Special formats allow up to 64 bytes or words per identifier. The exact bit layout should be checked in the specification before decoding real configuration data.

#### Total Data Length

The configuration must satisfy the device limits from the GSD:

$$\sum n_{in,i} \le \text{Max\_Input\_Len}, \qquad \sum n_{out,i} \le \text{Max\_Output\_Len}$$



$$\sum (n_{in,i} + n_{out,i}) \le \text{Max\_Data\_Len}, \qquad N_{modules} \le \text{Max\_Module}$$

**Example:** The sample device above with modules 16 DI (2 bytes in), 16 DO (2 bytes out), and 4 AI (8 bytes in), 4 AO (8 bytes out) gives 10 bytes in and 10 bytes out, with 4 modules. All limits are satisfied.

---

### Parameter Data (Set_Prm)

#### Structure

The parameter telegram contains standard parameters, then optional DP-V1 status bytes, then user parameters defined in the GSD.

| Byte | Content |
| --- | --- |
| 1 | Station status: `Lock_Req`, `Unlock_Req`, `Sync_Req`, `Freeze_Req`, `WD_On` |
| 2 | Watchdog factor 1 (`WD_Fact_1`) |
| 3 | Watchdog factor 2 (`WD_Fact_2`) |
| 4 | Minimum $T_{SDR}$ (`Min_Tsdr`) |
| 5 to 6 | Ident number |
| 7 | Group ident |
| 8 to 10 | DP-V1 status bytes 1 to 3 (for DP-V1 slaves) |
| 11 onward | User parameters, device- and module-specific |

The watchdog time is derived from the two factors:

$$T_{WD} = 10\ \text{ms} \cdot WD\_Fact\_1 \cdot WD\_Fact\_2$$

The engineering tool computes the factors from the desired watchdog time, and the watchdog should be several times the worst-case cycle time so that a single lost telegram does not trip the slave.

**Example:** For a desired watchdog of 500 ms, one choice is $WD\_Fact\_1 = 10$ and $WD\_Fact\_2 = 5$, since $10 \cdot 10 \cdot 5 = 500$ ms.

#### DP-V1 Status Bytes

| Byte | Bits |
| --- | --- |
| `DPV1_Status_1` | `DPV1_Enable`, `Fail_Safe`, `Publisher_Enable` (DP-V2) |
| `DPV1_Status_2` | Alarm enables: `Update`, `Status`, `Vendor`, `Diagnostic`, `Process`, `Pull_Plug` |
| `DPV1_Status_3` | Alarm mode: number of simultaneously active alarms |

#### User Parameter Definition in the GSD

The GSD describes user parameters through keywords that let the tool build a parameter dialog.

| Keyword | Meaning |
| --- | --- |
| `User_Prm_Data_Len`, `User_Prm_Data` | Length and default values of the device-level user parameters |
| `Max_User_Prm_Data_Len` | Maximum length including module parameters |
| `PrmText` ... `EndPrmText` | Named text list (value-to-text mapping) |
| `ExtUserPrmData` ... `EndExtUserPrmData` | Definition of one parameter: name, data type (`Bit`, `BitArea`, `Unsigned8`, `Unsigned16`, `Signed8`, and so on), default, range, and a reference to a text list |
| `Ext_User_Prm_Data_Const(offset)` | Fixed bytes at a given offset in the parameter data |
| `Ext_User_Prm_Data_Ref(offset)` | Places a defined parameter at a given offset |

```text
PrmText = 2
  Text(0) = "0-20 mA"
  Text(1) = "4-20 mA"
EndPrmText
ExtUserPrmData = 3 "Current range"
  BitArea(0-1) 1 0-1
  Prm_Text_Ref = 2
EndExtUserPrmData
```

Parameters may be defined at device level (in the general section) or per module through `Ext_Module_Prm_Data_Len` and the module's own `Ext_User_Prm_Data_Ref` lines. The tool concatenates device and module parameters into the transmitted parameter telegram. The exact offset rules and how module parameters follow device parameters vary by the GSD revision, so follow the specification.

---

### Configuration Workflow in an Engineering Tool

```mermaid
flowchart TD
    A["Import GSD files into hardware catalog"] --> B["Create DP master system and set baud rate"]
    B --> C["Insert slave from catalog and assign address"]
    C --> D["Select modules for each slot"]
    D --> E["Set parameters: filters, ranges, substitute values"]
    E --> F["Set DP-V1 options: alarms, fail-safe, watchdog"]
    F --> G["Compute bus parameters: Tsl, Tsdr, TTR, GAP factor, HSA"]
    G --> H["Check limits: data length, module count, cycle time"]
    H --> I["Download project to the class 1 master"]
    I --> J["Master runs Slave_Diag, Set_Prm, Chk_Cfg, Data_Exchange"]
```

#### Step Details

1. **Import the GSD.** The tool parses the file, checks the syntax, and adds the device (with its icon and module list) to the hardware catalog. A GSD with errors is rejected or partially loaded. Warnings usually identify the offending line.
2. **Select the baud rate.** Choose a rate supported by **every** device (`*_supp = 1`) and by the cable length.
3. **Insert devices and assign addresses.** Addresses are 0 to 125, unique on the bus. Address 126 is the default for unconfigured devices.
4. **Choose modules.** For modular slaves, place modules in slots according to the GSD slot rules. The tool tracks the input and output addresses in the master's process image.
5. **Set parameters.** The dialogs generated from `ExtUserPrmData` and `PrmText` show names and permitted values. Defaults come from the GSD.
6. **Set DP-V1 options.** Enable alarms and fail-safe behavior if the device and master support them.
7. **Compute bus parameters.** The tool derives $T_{SL}$, $T_{SDR}$ limits, $T_{TR}$, the GAP update factor, and HSA from the slowest device, the number of masters, and the topology (repeaters, optical link modules).
8. **Validate.** The tool checks total data length, module count, and (if required) isochronous timing.
9. **Download.** The master stores the project. At start-up it parameterizes and configures each slave.

#### What the Master Sends

The engineering data translates into the standard start-up sequence:

| Step | Service | Source of content |
| --- | --- | --- |
| 1 | `Slave_Diag` | Presence and ownership check |
| 2 | `Set_Prm` | Standard bytes, DP-V1 status bytes, and user parameters from the GSD-driven dialogs |
| 3 | `Chk_Cfg` | Identifier bytes from the selected modules |
| 4 | `Slave_Diag` | Confirms that no `Prm_Fault` or `Cfg_Fault` is set |
| 5 | `Data_Exchange` | Cyclic exchange begins |

---

### Configuration Example

**Scenario:** A PLC (class 1 master, address 2) controls a remote I/O station (address 10) with the sample GSD above. The bus runs at 1.5 Mbit/s.

1. Import the GSD. The device appears in the catalog with ident number `0x0F01`.
2. Insert it as address 10. The tool checks that `1.5M_supp = 1`.
3. Select the modules: 16 DI in slot 1, 16 DO in slot 2, 4 AI in slot 3.
4. Set the parameters: input filter enabled (text value 1), substitute value 0.
5. Enable the diagnostic and pull/plug alarms in the DP-V1 settings, and choose a watchdog of 500 ms.
6. The tool assigns the process image addresses, for example `IB0..1` (16 DI), `QB0..1` (16 DO), and `IW2..IW8` (4 AI words).
7. The tool computes the bus parameters using `MaxTsdr_1.5M = 150` bit times, then downloads the project.

The identifier bytes sent in `Chk_Cfg` for this selection follow from the module definitions:

```text
Chk_Cfg data unit: 10 10 | 20 20 | 53
                   16 DI   16 DO   4 AI
```

```python
# Illustrative decoder for compact-format configuration identifier bytes.
# Educational sketch only: special identifier formats are not handled.

def decode_compact_id(b: int) -> dict:
    if (b & 0xC0) == 0x00 and (b & 0x30) == 0x00 and False:
        pass
    length_code = b & 0x0F
    has_in = bool(b & 0x10)
    has_out = bool(b & 0x20)
    is_word = bool(b & 0x40)
    consistent_all = bool(b & 0x80)
    units = length_code + 1
    n_bytes = units * (2 if is_word else 1)
    return {
        "in_bytes": n_bytes if has_in else 0,
        "out_bytes": n_bytes if has_out else 0,
        "unit": "word" if is_word else "byte",
        "whole_length_consistency": consistent_all,
    }

def check_limits(ids, max_in, max_out, max_total, max_modules):
    din = dout = 0
    for b in ids:
        d = decode_compact_id(b)
        din += d["in_bytes"]
        dout += d["out_bytes"]
    ok = (din <= max_in and dout <= max_out and
          din + dout <= max_total and len(ids) <= max_modules)
    return din, dout, ok

if __name__ == "__main__":
    ids = [0x10, 0x10, 0x20, 0x20, 0x53]
    print(check_limits(ids, max_in=64, max_out=64, max_total=128, max_modules=8))
```

---

### GSD Versions and Compatibility

| Topic | Guidance |
| --- | --- |
| **Revision keyword** | `GSD_Revision` tells the tool which keyword set to expect. A tool that only supports older revisions may ignore newer keywords, and DP-V1 or DP-V2 functions are then unavailable. |
| **Device firmware vs. GSD** | A new firmware release may require a new GSD revision. Using an old GSD with new firmware may leave features unused. Using a new GSD with old firmware may cause parameter faults. |
| **Same ident number, different files** | Vendors normally keep the ident number for a device family and change the file's revision. Verify that the device's software release matches the GSD. |
| **Replacement devices** | A replacement with the same ident number and compatible module and parameter layout works without reconfiguration. A different layout requires a new configuration. |
| **Profile GSDs** | Generic profile GSDs (with profile ident numbers) allow operation of PA and other profile devices, but only with the profile's standardized functions. |
| **Master support** | Some masters ignore GSD features they do not implement (for example isochronous mode or DXB), so check the master documentation. |

#### Relationship to Other Description Technologies

| Technology | Content | Used for |
| --- | --- | --- |
| **GSD** | Cyclic configuration, bus parameters, basic parameters | PROFIBUS start-up in the master |
| **EDD** | Full parameter tree, menus, and methods | Asset management tools, handhelds |
| **FDT/DTM** | Vendor software component with its own user interface | Detailed configuration in FDT frame applications |
| **FDI** | Unified package combining EDD and UI plug-ins | Cross-vendor device integration in process automation |
| **GSDML** | XML-based description | PROFINET devices (not PROFIBUS) |

---

### Troubleshooting Configuration Problems

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Slave stays in parameterization (`Prm_Fault` in diagnostics) | Ident number mismatch, invalid user parameters, wrong DP-V1 status bytes | Compare the ident number in the GSD and the device, and review the parameter values against the GSD limits |
| `Cfg_Fault` set | Selected modules do not match the device's actual or expected configuration | Compare `Chk_Cfg` identifier bytes with the module list, and check the slot order and module count |
| GSD import fails | Syntax error, unsupported revision, missing mandatory keyword | Read the tool's import log, and check the first line `#Profibus_DP` and the mandatory keywords |
| Baud rate cannot be selected | One device lacks `*_supp` for the rate | Verify each device's supported rates, or replace the GSD |
| Long cycle time | Large data lengths, many slaves, high `Min_Slave_Intervall`, or a low baud rate | Reduce the data, raise the baud rate if the cable allows, and review the minimum slave interval |
| False slave failures | Bus parameters computed with wrong $\max T_{SDR}$ values, or repeater delays missing | Recompute the parameters, and check that the GSD values are current |
| Diagnostic texts not shown | Missing or incorrect `UnitDiagType` and related definitions, or a wrong language file | Check the diagnostic text sections and the file extension for the language |
| Module parameters appear at the wrong offset | Inconsistent `Ext_User_Prm_Data_Ref` offsets | Recheck the offset rules in the GSD specification |
| DP-V1 features unavailable | `DPV1_Slave = 0` or the master or tool ignores the keywords | Check the GSD revision, the master's DP-V1 support, and the DP-V1 status bytes |

**Tools:** PI-provided GSD checker (validation of syntax and consistency), the engineering tool's import log, protocol analyzers that decode `Set_Prm` and `Chk_Cfg` telegrams, and the master's diagnostic buffer.

**Key Points**

- Always use the GSD supplied for the exact device and firmware release, and keep it with the project documentation.
- Validate a new or edited GSD with the PI checker before distributing it.
- Many "device will not start" problems are mismatches between the GSD-driven configuration and the device: ident number, module list, or parameter values.
- Behavior of unsupported or malformed keywords differs between engineering tools, so test on the intended system.

---

### Conclusion

The GSD file is the bridge between a vendor's device and a PROFIBUS engineering tool. Through a compact keyword set, it defines the ident number, supported baud rates and timing, cyclic modules with their identifier bytes, user parameters, and the DP-V1 and DP-V2 capabilities. The tool uses this information to build the parameter and configuration telegrams that the class 1 master sends during slave start-up, and to compute consistent bus parameters for the whole network. Careful GSD handling, with matching ident numbers, firmware-consistent revisions, and validated files, is a prerequisite for reliable commissioning.

**Related Topics**

- GSD Keyword Specification and the PI GSD Checker
- Module Identifier Bytes and Special Identifier Formats
- Set_Prm Parameter Telegram Structure and User Parameters
- EDD, FDT/DTM, and FDI Device Integration
- Bus Parameter Calculation from GSD Timing Values
- Slave Start-Up Sequence and Diagnostic Handling
- PA Profile Devices and Profile Ident Numbers
- GSDML for PROFINET Compared with GSD for PROFIBUS