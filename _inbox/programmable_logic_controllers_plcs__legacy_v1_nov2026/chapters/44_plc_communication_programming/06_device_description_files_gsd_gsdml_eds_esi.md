## Device Description Files (GSD, GSDML, EDS, ESI)


### Overview

A device description file is a standardized, machine-readable document that tells an engineering tool and a controller (or fieldbus master) what a field device is and how to talk to it. It plays the role of a driver and data sheet combined. The file identifies the device, lists the communication features it supports, describes its input and output data, and defines its configurable parameters, diagnostics, and modules. Engineering software reads the file to build a hardware catalog entry, so a remote I/O block, drive, or valve terminal can be dragged into a project and configured without any knowledge of the device's internals.

Four formats cover the most widely used industrial Ethernet and fieldbus systems:

- **GSD** (General Station Description): a text file for PROFIBUS DP and PA devices.
- **GSDML** (GSD Markup Language): an XML file for PROFINET IO devices.
- **EDS** (Electronic Data Sheet): a text file for CIP networks (EtherNet/IP, DeviceNet, ControlNet).
- **ESI** (EtherCAT Slave Information): an XML file for EtherCAT slaves.

**Key Points**

- A description file is a contract between the device firmware and the engineering project. The controller compares the identity it configured from the file against the identity the real device reports. A mismatch causes a configuration fault or refused connection.
- The file describes the device and does not run on it. The device's behavior comes from its firmware, and the file must match that firmware's identity and data layout.
- Each format is governed by a standards body: PROFIBUS & PROFINET International (PI) for GSD and GSDML, ODVA for EDS, and the EtherCAT Technology Group (ETG) for ESI.
- Identity is built from vendor, device or product, and revision numbers, which the standards body or vendor assigns. Altering these values in a file breaks identification.
- Description files are project artifacts. Archive the exact file versions used, because behavior can change between file revisions.
- Exact keywords, schema versions, and tool menus vary by standard revision and engineering software version. Verify against the specification and the tool documentation.

### Why Description Files Exist

Without a description file, an engineer would need the device's manual and would have to hand-enter byte offsets, parameter bit positions, and timing limits. That is slow and error-prone, and the data would not be reusable across tools. Description files solve four problems:

1. **Vendor independence:** any compliant engineering tool can configure any compliant device, regardless of manufacturer.
2. **Offline engineering:** the project can be fully configured and checked before the hardware exists.
3. **Consistency checks:** limits such as maximum data length, supported cycle times, and allowed modules are enforced at configuration time instead of failing at commissioning.
4. **Identification:** the configured identity gives the controller something to verify against the real device at startup.

### The Four Formats at a Glance

| Attribute | GSD | GSDML | EDS | ESI |
| --- | --- | --- | --- | --- |
| Network | PROFIBUS DP / PA | PROFINET IO | EtherNet/IP, DeviceNet, ControlNet (CIP) | EtherCAT |
| Governing body | PI | PI | ODVA | ETG |
| File format | Plain text keyword/value | XML (ISO 15745 profile) | Plain text, INI-like sections with `;` terminators | XML |
| Typical extension | `.gsd` (language variants `.gse`, `.gsg`, `.gsf`) | `.xml` (name begins `GSDML-`) | `.eds` | `.xml` |
| Device identity | `Ident_Number` (16 bit) | VendorID and DeviceID (16 bit each), plus module and submodule ident numbers (32 bit) | Vendor code, product type, product code, major and minor revision | Vendor ID, product code, revision number (32 bit each) |
| Process data description | Module configuration bytes | Modules and submodules with data items | Assembly objects and connection definitions | PDO entries and sync managers |
| Parameter description | `User_Prm_Data` bytes with text references | Parameter record data items | `[Params]` and `[EnumPar]` sections | CoE object dictionary and startup commands |
| Multi-language | One file per language | Text list inside one file | Typically single language | `LcId` attribute on name elements |
| Identity authority | PI assigns Ident Number | PI assigns Vendor ID (shared with PROFIBUS manufacturer ID) | ODVA assigns Vendor ID | ETG assigns Vendor ID |

### Role in the Engineering and Startup Workflow

The description file is consumed twice: at engineering time to build the configuration, and indirectly at runtime when the controller verifies the device against what the file described.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 290" width="820" height="290" role="img" aria-label="Device Description File Workflow (svg_diagram)">
<title>Device Description File Workflow (svg_diagram)</title>
<rect width="820" height="290" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Device Description File Workflow (svg_diagram)</text>
<rect x="15" y="60" width="130" height="70" fill="#cfe2ff" stroke="#333333" />
<text x="80" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device vendor</text>
<text x="80" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">writes and certifies</text>
<rect x="180" y="60" width="130" height="70" fill="#ffe8b3" stroke="#333333" />
<text x="245" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Description file</text>
<text x="245" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GSD / GSDML /</text>
<text x="245" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">EDS / ESI</text>
<rect x="345" y="60" width="130" height="70" fill="#d1f0d1" stroke="#333333" />
<text x="410" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Engineering tool</text>
<text x="410" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">imports into</text>
<text x="410" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">hardware catalog</text>
<rect x="510" y="60" width="130" height="70" fill="#f3d1ff" stroke="#333333" />
<text x="575" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Controller project</text>
<text x="575" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">expected identity,</text>
<text x="575" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I/O layout, params</text>
<rect x="675" y="60" width="130" height="70" fill="#cfe2ff" stroke="#333333" />
<text x="740" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field device</text>
<text x="740" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">reports actual</text>
<text x="740" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">identity</text>
<line x1="145" y1="95" x2="180" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#dd_arr)" />
<line x1="310" y1="95" x2="345" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#dd_arr)" />
<line x1="475" y1="95" x2="510" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#dd_arr)" />
<line x1="640" y1="95" x2="675" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#dd_arr)" />
<path d="M740,130 L740,185 L575,185 L575,132" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#dd_arr)" />
<text x="657" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Runtime identity check: configured vs actual</text>
<text x="410" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Match: parameters sent, cyclic data starts. Mismatch: configuration fault, no data exchange.</text>
<text x="410" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The file is used at engineering time. The identity it defines is verified at runtime.</text>
</svg>

**Startup sequence**

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool
    participant CTRL as Controller
    participant DEV as Field Device
    ENG->>ENG: Import description file into catalog
    ENG->>ENG: Configure device, modules, parameters
    ENG->>CTRL: Download project (expected identity, I/O layout, parameters)
    CTRL->>DEV: Connect and read actual identity
    DEV-->>CTRL: Identity (vendor, device or product code, revision)
    CTRL->>CTRL: Compare actual identity with configured identity
    alt Identity matches
        CTRL->>DEV: Send parameters and configure I/O layout
        DEV-->>CTRL: Ready, cyclic data exchange begins
    else Mismatch
        CTRL->>CTRL: Raise configuration or keying fault, do not start exchange
    end
```

**Selecting the format**

```mermaid
flowchart TD
    A["Field device network technology"] --> B{"Which technology?"}
    B -- "PROFIBUS DP or PA" --> C["GSD file"]
    B -- "PROFINET IO" --> D["GSDML file"]
    B -- "EtherNet/IP, DeviceNet, ControlNet" --> E["EDS file"]
    B -- "EtherCAT" --> F["ESI file"]
    B -- "IO-Link" --> G["IODD file"]
    B -- "CANopen" --> H["EDS or DCF per CiA 306"]
    B -- "Other or rich parameter UI needed" --> I["Vendor profile, DTM, or FDI package"]
```

### Anatomy of a Device Description

Although syntax differs, all four formats cover the same categories of information.

| Category | Content | Why the engineering tool needs it |
| --- | --- | --- |
| Identity | Vendor name and ID, device or product ID, revision, order number, hardware and software release | Catalog display and runtime identity verification |
| Communication capabilities | Supported baud rates or cycle times, redundancy, diagnostics support, timing limits | Prevents configuring unsupported timing |
| Modularity | Whether the device is fixed or modular, which modules fit which slots, slot limits | Builds the allowed configuration tree |
| Process data | Input and output size, data types, ordering, consistency | Builds the process image and variable mapping |
| Parameters | Configurable values with defaults, ranges, units, and display text | Builds the parameter dialogs |
| Diagnostics | Channel diagnostic codes and texts, alarm capabilities | Gives readable fault messages |
| Presentation | Icons, bitmaps, multi-language texts, help strings | Catalog and tree appearance |
| Conformance data | Schema or specification version, certification references | Version compatibility checks |

### Where Identity Lives in the Device

The identity in the description file must correspond to identity stored in the device. This is how the match is verified.

| Network | Identity stored in the device | Notes |
| --- | --- | --- |
| PROFIBUS DP | `Ident_Number` in the slave diagnostic response | The master compares it to the configured value before parameterizing |
| PROFINET IO | VendorID and DeviceID reported through the device identification and the Identification & Maintenance (I&M0) data, plus module and submodule ident numbers as modules are plugged | Module ident numbers are checked per slot |
| CIP | Identity Object (class 0x01): Vendor ID, device type, product code, revision, serial number, product name | The scanner applies the configured electronic key |
| EtherCAT | Slave Information Interface (SII) EEPROM and the CoE identity object 0x1018: vendor ID, product code, revision, serial number | The master compares these values to the ESI or network information file |

### GSD (PROFIBUS)

#### Structure and Syntax

A GSD file is plain ASCII with `Keyword = Value` lines. Comments begin with a semicolon. The file is divided informally into general specifications, DP-slave specifications, module definitions, and parameter text definitions. File names follow a convention of manufacturer abbreviation plus ident number, and the extension indicates the language: `.gsd` is the default, with `.gse` (English), `.gsg` (German), and `.gsf` (French) among the variants.

| Keyword | Meaning |
| --- | --- |
| `GSD_Revision` | Version of the GSD specification the file follows |
| `Vendor_Name`, `Model_Name`, `Revision` | Descriptive identity strings |
| `Ident_Number` | 16-bit identity assigned by PI |
| `Protocol_Ident`, `Station_Type` | Protocol (0 = PROFIBUS DP) and station type (0 = slave) |
| `9.6_supp` … `12M_supp` | Supported baud rates, 9.6 kbit/s to 12 Mbit/s |
| `MaxTsdr_*` | Maximum station delay response time per baud rate, in bit times |
| `Freeze_Mode_supp`, `Sync_Mode_supp` | Support for global control freeze and sync commands |
| `Auto_Baud_supp` | Automatic baud rate detection |
| `Min_Slave_Intervall` | Minimum slave polling interval in units of 100 µs |
| `Modular_Station` | 1 if the station is built from modules |
| `Max_Module`, `Max_Input_Len`, `Max_Output_Len`, `Max_Data_Len` | Configuration limits |
| `Max_Diag_Data_Len` | Maximum length of diagnostic data |
| `User_Prm_Data_Len`, `User_Prm_Data` | Length and default of device-specific parameter bytes |
| `Module = "name" <config bytes>` … `EndModule` | A selectable module and its configuration identifier |
| `PrmText`, `ExtUserPrmData` | Text lists and parameter definitions with bit position, default, and range |

#### Example



```
; Illustrative abbreviated GSD (fictional vendor)
#Profibus_DP
GSD_Revision        = 5
Vendor_Name         = "Example Automation"
Model_Name          = "EX-DP-IO"
Revision            = "V1.2"
Ident_Number        = 0x0999
Protocol_Ident      = 0
Station_Type        = 0
Hardware_Release    = "A1.0"
Software_Release    = "Z1.2"
9.6_supp            = 1
19.2_supp           = 1
93.75_supp          = 1
187.5_supp          = 1
500_supp            = 1
1.5M_supp           = 1
3M_supp             = 1
6M_supp             = 1
12M_supp            = 1
MaxTsdr_9.6         = 60
MaxTsdr_19.2        = 60
MaxTsdr_93.75       = 60
MaxTsdr_187.5       = 60
MaxTsdr_500         = 100
MaxTsdr_1.5M        = 150
MaxTsdr_3M          = 250
MaxTsdr_6M          = 450
MaxTsdr_12M         = 800
Freeze_Mode_supp    = 1
Sync_Mode_supp      = 1
Auto_Baud_supp      = 1
Min_Slave_Intervall = 6
Modular_Station     = 1
Max_Module          = 8
Max_Input_Len       = 32
Max_Output_Len      = 32
Max_Data_Len        = 64
Max_Diag_Data_Len   = 16
Slave_Family        = 3
User_Prm_Data_Len   = 1
User_Prm_Data       = 0x00

PrmText = 1
Text(0) = "Filter off"
Text(1) = "Filter on"
EndPrmText

ExtUserPrmData = 1 "Input filter"
Bit(0) 0 0-1
Prm_Text_Ref = 1
EndExtUserPrmData
Ext_User_Prm_Data_Ref(0) = 1

Module = "8 DI"          0x10
EndModule
Module = "8 DO"          0x20
EndModule
Module = "4 AI 16 bit"   0x53
EndModule
```

All values are illustrative. Real baud-rate delay values and capability flags must come from the device's certified file.

#### Configuration Identifier Bytes

The hex value after a module name is its configuration identifier. In the common format, bits 0 to 3 hold the data length minus one, bit 4 marks input, bit 5 marks output, bit 6 selects the unit (0 = byte, 1 = word), and bit 7 requests consistency over the whole length. The data size of a module is

$$L_{bytes}=((b\land 15)+1)\cdot(1+b_6)$$

where $b$ is the identifier byte and $b_6$ is bit 6.

| Identifier | Meaning | Size |
| --- | --- | --- |
| `0x10` | 1 byte input | 1 byte in |
| `0x20` | 1 byte output | 1 byte out |
| `0x31` | 2 bytes input and output | 2 bytes in, 2 bytes out |
| `0x50` | 1 word input | 2 bytes in |
| `0x53` | 4 words input | 8 bytes in |
| `0x71` | 2 words input and output | 4 bytes in, 4 bytes out |

Some devices use a special identifier format for longer data or manufacturer-specific information. [Version dependent] Consult the PROFIBUS specification for the full coding.

#### Parameterization and Watchdog

The master sends a parameter telegram to the slave at startup. It starts with a standard header (station status, watchdog factors, minimum station delay, and the ident number) followed by the user parameter bytes from `User_Prm_Data`, modified by the user's selections. The slave's response watchdog time is

$$T_{wd}=10\ \text{ms}\cdot WD\_Fact\_1\cdot WD\_Fact\_2$$

For $WD\_Fact\_1=10$ and $WD\_Fact\_2=5$, $T_{wd}=500$ ms.

**Process image consistency check.** The configuration the tool builds must satisfy the limits in the file:

$$\sum_i L_{in,i}\le Max\_Input\_Len$$

For the example, one `8 DI` module (1 byte) plus one `4 AI 16 bit` module (8 bytes) gives 9 bytes, within the limit of 32.

### GSDML (PROFINET)

#### Structure

GSDML is XML that follows a PI-published schema and is built as an ISO 15745 device profile. The root contains a profile header and a profile body. The body has the device identity, device function (family), and an `ApplicationProcess` holding the device access point, modules, texts, and graphics.

| Element | Purpose |
| --- | --- |
| `DeviceIdentity` | `VendorID` and `DeviceID` attributes (16 bit each) |
| `DeviceFunction` / `Family` | Product family classification |
| `DeviceAccessPointList` / `DeviceAccessPointItem` | Device access point (DAP), the device's own head module in slot 0 |
| `ModuleList` / `ModuleItem` | Pluggable modules, each with a `ModuleIdentNumber` (32 bit) |
| `VirtualSubmoduleList` / `VirtualSubmoduleItem` | Submodules carrying I/O data, each with a `SubmoduleIdentNumber` |
| `IOData` / `Input` / `Output` / `DataItem` | Data types and sizes of cyclic data |
| `RecordDataList` / `ParameterRecordDataItem` | Parameters sent as acyclic records, with defaults, ranges, and value lists |
| `UseableModules` / `ModuleItemRef` | Which modules may be placed in which slots |
| `SystemDefinedSubmoduleList` | Interface and port submodules (network features such as LLDP, SNMP, supported real-time classes) |
| `ChannelDiagList` | Channel diagnostic error types and texts |
| `ExternalTextList` | Language texts referenced by `TextId` |
| `GraphicsList` | Icons and images |

Key attributes of the DAP include `MinDeviceInterval` (the minimum cyclic update interval in units of 31.25 µs), `PhysicalSlots` (the slot range), `DNS_CompatibleName`, and `ObjectUUID_LocalIndex`. File names follow the convention `GSDML-V<schema version>-<Vendor>-<Device>-<yyyymmdd>.xml`.

#### Example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Illustrative abbreviated GSDML (fictional vendor). Real files must validate
     against the PI schema, and element order matters. -->
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile"
                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <ProfileHeader>
    <ProfileIdentification>PROFINET Device Profile</ProfileIdentification>
    <ProfileRevision>1.00</ProfileRevision>
    <ProfileName>Device Profile for PROFINET Devices</ProfileName>
    <ProfileSource>PROFIBUS Nutzerorganisation e. V. (PNO)</ProfileSource>
    <ProfileClassID>Device</ProfileClassID>
  </ProfileHeader>
  <ProfileBody>
    <DeviceIdentity VendorID="0x0999" DeviceID="0x0101">
      <InfoText TextId="T_DEVINFO"/>
      <VendorName Value="Example Automation"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Example IO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP_1" PhysicalSlots="0..8"
            ModuleIdentNumber="0x00000001" MinDeviceInterval="32"
            ImplementationType="EXDEV" DNS_CompatibleName="ex-io-device"
            FixedInSlots="0" ObjectUUID_LocalIndex="1">
          <ModuleInfo>
            <Name TextId="T_DAP"/>
            <VendorName Value="Example Automation"/>
            <OrderNumber Value="EX-IO-16"/>
            <SoftwareRelease Value="V1.2"/>
          </ModuleInfo>
          <UseableModules>
            <ModuleItemRef ModuleItemTarget="MOD_DI8" AllowedInSlots="1..8"/>
            <ModuleItemRef ModuleItemTarget="MOD_AI4" AllowedInSlots="1..8"/>
            <ModuleItemRef ModuleItemTarget="MOD_DO8" AllowedInSlots="1..8"/>
          </UseableModules>
          <!-- VirtualSubmoduleList, SystemDefinedSubmoduleList (interface and port),
               IOConfigData, and timing properties omitted for brevity -->
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList>
        <ModuleItem ID="MOD_DI8" ModuleIdentNumber="0x00000010">
          <ModuleInfo><Name TextId="T_DI8"/></ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="MOD_DI8_S1" SubmoduleIdentNumber="0x00000011">
              <IOData>
                <Input><DataItem DataType="Unsigned8" TextId="T_DI8_DATA"/></Input>
              </IOData>
              <RecordDataList>
                <ParameterRecordDataItem Index="100" Length="1">
                  <Ref ValueType="Unsigned8" DefaultValue="0" AllowedValues="0..1"
                       ByteOffset="0" TextId="T_FILTER"/>
                </ParameterRecordDataItem>
              </RecordDataList>
              <ModuleInfo><Name TextId="T_DI8"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
        <ModuleItem ID="MOD_AI4" ModuleIdentNumber="0x00000020">
          <ModuleInfo><Name TextId="T_AI4"/></ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="MOD_AI4_S1" SubmoduleIdentNumber="0x00000021">
              <IOData>
                <Input>
                  <DataItem DataType="Integer16" TextId="T_CH1"/>
                  <DataItem DataType="Integer16" TextId="T_CH2"/>
                  <DataItem DataType="Integer16" TextId="T_CH3"/>
                  <DataItem DataType="Integer16" TextId="T_CH4"/>
                </Input>
              </IOData>
              <ModuleInfo><Name TextId="T_AI4"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
        <ModuleItem ID="MOD_DO8" ModuleIdentNumber="0x00000030">
          <ModuleInfo><Name TextId="T_DO8"/></ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="MOD_DO8_S1" SubmoduleIdentNumber="0x00000031">
              <IOData>
                <Output><DataItem DataType="Unsigned8" TextId="T_DO8_DATA"/></Output>
              </IOData>
              <ModuleInfo><Name TextId="T_DO8"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
      </ModuleList>
      <ExternalTextList>
        <PrimaryLanguage>
          <Text TextId="T_DEVINFO" Value="Example modular I/O device"/>
          <Text TextId="T_DAP" Value="EX-IO-16 head module"/>
          <Text TextId="T_DI8" Value="8 DI"/>
          <Text TextId="T_AI4" Value="4 AI"/>
          <Text TextId="T_DO8" Value="8 DO"/>
          <Text TextId="T_FILTER" Value="Input filter (0 = off, 1 = on)"/>
        </PrimaryLanguage>
      </ExternalTextList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

#### Addressing Model

PROFINET addresses data as **API → slot → subslot**. Slot 0 holds the DAP. Subslot `0x8000` is the interface submodule and `0x8001` and above are ports. Each module plugs into a slot and carries one or more submodules, and each submodule has its own ident number. The controller compares the configured module and submodule ident numbers with those the device reports as plugged. A difference produces a "wrong module" or "no module" diagnosis for that slot.

#### Timing and Capacity

The cyclic update time equals the send clock multiplied by the reduction ratio:

$$T_{upd}=T_{send}\cdot RR$$

where $T_{send}=31.25\ \mu s\cdot SCF$ and $SCF$ is the send clock factor. For $SCF=32$ (1 ms) and $RR=8$, $T_{upd}=8$ ms. The result must not be smaller than the device's `MinDeviceInterval`. The file also lists the allowed reduction ratios as timing properties.

Cyclic real-time frames carry a status byte for each submodule (IOPS for provider data, IOCS for consumer data) in addition to the I/O data. The minimum RT frame payload is 40 bytes, so small configurations are padded. Add these overheads when estimating frame sizes.

#### What Is Not in the File

The device's station name and IP address are not defined by the GSDML. They are assigned at commissioning through the discovery and configuration protocol or topology-based naming. The file supplies only a default name hint (`DNS_CompatibleName`).

#### Schema and Validation

GSDML schema versions range from V1.0 up to the V2.4x series. [Version dependent] Engineering tools support a maximum schema version, and importing a newer file into an older tool can fail or silently drop features. Vendors validate files against PI's XSD and PI's GSDML checker during device certification.

### EDS (CIP Networks)

#### Structure

An EDS is an ASCII file organized in bracketed sections. Each entry has the form `Name = value;`, may span several lines, and ends with a semicolon. Comments start with `$`.

| Section | Content |
| --- | --- |
| `[File]` | Description text, creation and modification dates, file revision, vendor URL |
| `[Device]` | Identity: `VendCode`, `VendName`, `ProdType`, `ProdTypeStr`, `ProdCode`, `MajRev`, `MinRev`, `ProdName`, `Catalog`, icon |
| `[Device Classification]` | Network class, for example `EtherNetIP` or `DeviceNet` |
| `[Params]` and `[EnumPar]` | Configurable parameters (data type, units, limits, default) and enumerated value lists |
| `[Groups]` | Grouping of parameters for display |
| `[Assembly]` | Assembly objects: the data blocks exchanged on I/O connections |
| `[Connection Manager]` | Supported I/O connections with trigger, transport, RPI limits, sizes, and assembly paths |
| `[Port]` and `[Capacity]` | Network port description and capacity limits such as maximum connections |
| `[Modular]` and related | Descriptions for modular devices |

#### Example



```
$ Illustrative abbreviated EDS (fictional vendor)
[File]
    DescText = "Example I/O Adapter";
    CreateDate = 03-14-2024;
    CreateTime = 10:00:00;
    ModDate = 03-14-2024;
    ModTime = 10:00:00;
    Revision = 1.1;
    HomeURL = "http://www.example.com";

[Device]
    VendCode = 1234;
    VendName = "Example Automation";
    ProdType = 12;
    ProdTypeStr = "Communications Adapter";
    ProdCode = 100;
    MajRev = 2;
    MinRev = 1;
    ProdName = "EX-IO-16 EtherNet/IP Adapter";
    Catalog = "EX-IO-16";

[Device Classification]
    Class1 = EtherNetIP;

[Assembly]
    Revision = 2;
    $ Simplified: name, path, size in bytes, descriptor, reserved fields, member list
    Assem100 =
        "Input Data",
        "20 04 24 64 30 03",    $ class 4, instance 100, attribute 3
        2,
        0x0000,
        ,
        ,
        16;
    Assem150 =
        "Output Data",
        "20 04 24 96 30 03",    $ class 4, instance 150, attribute 3
        2,
        0x0000,
        ,
        ,
        16;
```

The assembly and connection entries are simplified for illustration. The precise field layout is defined in the ODVA EDS specification, which is part of the CIP Networks Library.

#### Electronic Keying

The five identity fields `VendCode`, `ProdType`, `ProdCode`, `MajRev`, and `MinRev` form the **electronic key**. When a scanner opens a connection, it compares the key configured from the EDS with the identity in the device's Identity Object. Controllers expose keying options:

| Keying mode (Rockwell Logix terminology) | Behavior |
| --- | --- |
| Exact Match | Every key field must match, including major and minor revision |
| Compatible Keying | Vendor, type, and product code must match. The device decides whether it can emulate the configured revision. [Unverified] Details depend on the device firmware and controller version. |
| Disable Keying | No identity check. This is risky and should only be used deliberately, for example during a controlled device swap. |

#### Assemblies and Connections

I/O data on CIP networks is exchanged as **assembly object** instances. The EDS describes which instances exist and their sizes. The connection manager section describes the connections a scanner may open:

| Item | Meaning |
| --- | --- |
| Trigger and transport | Cyclic or change-of-state, transport class, client or server |
| Connection type | Point-to-point or multicast, fixed or variable size |
| RPI limits | Minimum and maximum requested packet interval |
| O→T and T→O sizes | Output (scanner to device) and input (device to scanner) data sizes |
| Configuration assembly | Optional assembly carrying startup configuration data |
| Path | Assembly instance paths for configuration, output, and input |

Typical named connections are Exclusive Owner, Input Only, and Listen Only.

#### CIP Data Type Codes

Parameter and data type descriptions use CIP type codes:

| Code | Type |
| --- | --- |
| `0xC1` | BOOL |
| `0xC2` | SINT |
| `0xC3` | INT |
| `0xC4` | DINT |
| `0xC6` | USINT |
| `0xC7` | UINT |
| `0xC8` | UDINT |
| `0xCA` | REAL |

#### Without an EDS

If no EDS is available, a generic module profile (such as a "Generic Ethernet Module" in Rockwell tools) can be used. The engineer manually enters the assembly instance numbers and sizes from the device manual. This works but offers no parameter dialogs, no electronic-key help, and a higher risk of data layout errors. Some devices also expose their own EDS through the CIP File Object, which allows tools to upload it directly from the device. [Version dependent] Support varies by device and tool.

### ESI (EtherCAT)

#### Structure

An ESI file is XML defined by ETG. A single file normally describes a vendor's device family, with one `Device` element per product and revision.

| Element | Purpose |
| --- | --- |
| `Vendor` / `Id` | ETG-assigned vendor ID |
| `Descriptions` / `Groups` | Product grouping for the catalog |
| `Device` | One slave variant |
| `Type` (attributes `ProductCode`, `RevisionNo`) | Product code and revision identity |
| `Name`, `GroupType` | Display name (with `LcId` for languages) and group assignment |
| `Fmmu` | Fieldbus memory management units used |
| `Sm` | Sync managers: start address, control byte, and purpose (mailbox out, mailbox in, outputs, inputs) |
| `RxPdo` / `TxPdo` | Process data objects with `Entry` children (object index, subindex, bit length, name, data type) |
| `Mailbox` / `CoE` / `InitCmds` | Mailbox protocols supported and startup commands |
| `Dc` | Distributed clocks operation modes |
| `Eeprom` | Contents for the slave's EEPROM, including identity words |
| `Profile` | Object dictionary description |

#### Example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Illustrative abbreviated ESI (fictional vendor). Real files follow ETG.2000. -->
<EtherCATInfo Version="1.2">
  <Vendor>
    <Id>#x00000999</Id>
    <Name>Example Automation</Name>
  </Vendor>
  <Descriptions>
    <Groups>
      <Group>
        <Type>ExampleIO</Type>
        <Name LcId="1033">Example I/O</Name>
        <Name LcId="1031">Beispiel E/A</Name>
      </Group>
    </Groups>
    <Devices>
      <Device Physics="YY">
        <Type ProductCode="#x00001234" RevisionNo="#x00010000">EX-DI8</Type>
        <Name LcId="1033">EX-DI8 8-channel digital input</Name>
        <GroupType>ExampleIO</GroupType>
        <Fmmu>Inputs</Fmmu>
        <Sm StartAddress="#x1000" ControlByte="#x00" Enable="1">Inputs</Sm>
        <TxPdo Fixed="1" Sm="0">
          <Index>#x1A00</Index>
          <Name>Inputs</Name>
          <Entry>
            <Index>#x6000</Index>
            <SubIndex>1</SubIndex>
            <BitLen>8</BitLen>
            <Name>Input byte</Name>
            <DataType>USINT</DataType>
          </Entry>
        </TxPdo>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

Real input terminals frequently describe each channel as a separate one-bit PDO. The single byte entry above is used only to keep the example short.

#### Concepts

- **Identity matching:** the master reads the vendor ID, product code, and revision from the slave and matches them to an ESI entry. The revision number can be matched strictly or, in many tools, matched to the closest compatible entry. [Version dependent]
- **Sync managers and PDOs:** by convention, sync managers 0 and 1 carry the mailbox, sync manager 2 carries output process data, and sync manager 3 carries input process data (devices without a mailbox start process data at sync manager 0). PDO mapping objects live at `0x1600`–`0x17FF` (RxPDO) and `0x1A00`–`0x1BFF` (TxPDO). Objects `0x1C12` and `0x1C13` assign PDOs to sync managers.
- **CoE object dictionary:** devices supporting CANopen over EtherCAT expose parameters and mapping as dictionary objects. The ESI declares the objects and any startup commands that write parameters at boot.
- **ENI versus ESI:** the ESI describes device types. The EtherCAT Network Information (ENI) file describes one specific network, generated by a configuration tool from the ESIs. Some masters read an ENI at runtime, while others (for example TwinCAT) can configure from ESIs and an online scan.
- **File location:** TwinCAT 3 reads ESI files from a configuration folder (commonly `C:\TwinCAT\3.1\Config\Io\EtherCAT`), and a "Reload Device Descriptions" action refreshes the catalog. [Version dependent]

### Related Description Formats

| Format | Used for | Notes |
| --- | --- | --- |
| IODD | IO-Link devices | XML describing process data, parameters, and menus for sensors and actuators |
| EDS / DCF (CiA 306) | CANopen | Text-based object dictionary description. The DCF is a configured instance |
| CSP+ | CC-Link family | Profile package for Mitsubishi and partner devices |
| HART DD / EDDL | HART field instruments | Describes device variables and methods |
| FDT/DTM | Multi-protocol | Device-specific software modules with rich parameter dialogs |
| FDI package | Process automation (IEC 62769) | Combines device definition, user interface, and optional documentation |
| Add-On Profile (AOP) | Rockwell Studio 5000 | Vendor-supplied profile with custom dialogs, richer than an EDS |
| OPC UA companion specification information models | Semantic device models | Describe device data models for OPC UA rather than fieldbus configuration |

GSD, GSDML, EDS, and ESI describe communication structure. Where a rich, device-specific user interface is needed (for example, a servo drive tuning screen), the vendor typically supplies an additional profile or package alongside the description file.

### Installation and Management in Engineering Tools

| Platform | Typical import location | Notes |
| --- | --- | --- |
| Siemens TIA Portal | Options → Manage general station description files | Imports GSD and GSDML into the catalog |
| Siemens STEP 7 (classic) | Options → Install GSD File in HW Config | For GSD and older GSDML support |
| Rockwell Studio 5000 / RSLinx | EDS Hardware Installation Tool (Tools menu) | Registers EDS files, with AOPs added separately |
| CODESYS | Tools → Device Repository | Accepts GSDML, EDS, ESI, and CODESYS-native device descriptions |
| Beckhoff TwinCAT 3 | ESI folder plus Reload Device Descriptions | Also scans devices online |
| Omron Sysmac Studio, Mitsubishi GX Works3, others | Vendor-specific import for ESI, EDS, or CSP+ | Check the tool documentation |

Menu names change between tool versions. [Version dependent]

**Procedure**

1. Obtain the file from the device vendor's website or the device itself. Match it to the device's hardware and firmware revision.
2. Record the file name, version, and checksum in the project documentation.
3. Import the file into the engineering tool and confirm that the device appears in the catalog with the expected revision.
4. Add the device to the project and configure modules, slots, and parameters from the file's options.
5. Assign network addressing (station address, station name and IP, or EtherCAT position) according to the platform.
6. Download and verify that the configured identity matches the connected hardware. Check diagnostics for mismatch or keying errors.
7. Archive the description file with the project backup.

### Inspecting Description Files with Python

Scripted inspection helps with auditing, comparing revisions, and generating documentation. The following scripts use only the standard library. Wildcard namespace matching (`{*}`) requires Python 3.8 or later.

**Example (GSDML and ESI)**

```python
import xml.etree.ElementTree as ET

SIZES = {"Unsigned8": 1, "Integer8": 1, "Unsigned16": 2, "Integer16": 2,
         "Unsigned32": 4, "Integer32": 4, "Float32": 4,
         "Unsigned64": 8, "Integer64": 8, "Float64": 8}


def data_bytes(parent, direction):
    """Sum the byte size of Input or Output data items (bit-level items not handled)."""
    total = 0
    for item in parent.iterfind(f".//{{*}}{direction}/{{*}}DataItem"):
        dtype = item.get("DataType")
        if dtype in ("OctetString", "VisibleString"):
            total += int(item.get("Length", "0"))
        else:
            total += SIZES.get(dtype, 0)
    return total


def summarize_gsdml(path):
    root = ET.parse(path).getroot()
    texts = {t.get("TextId"): t.get("Value")
             for t in root.iterfind(".//{*}PrimaryLanguage/{*}Text")}
    ident = root.find(".//{*}DeviceIdentity")
    print(f"VendorID={ident.get('VendorID')} DeviceID={ident.get('DeviceID')}")
    for dap in root.iterfind(".//{*}DeviceAccessPointItem"):
        interval = int(dap.get("MinDeviceInterval", "0"))
        print(f"DAP {dap.get('ID')} ident={dap.get('ModuleIdentNumber')} "
              f"MinDeviceInterval={interval} ({interval * 31.25 / 1000:.3f} ms)")
    for mod in root.iterfind(".//{*}ModuleList/{*}ModuleItem"):
        name_el = mod.find("{*}ModuleInfo/{*}Name")
        name = texts.get(name_el.get("TextId"), "?") if name_el is not None else "?"
        print(f"Module {mod.get('ID')} ident={mod.get('ModuleIdentNumber')} "
              f"name='{name}' in={data_bytes(mod, 'Input')} B "
              f"out={data_bytes(mod, 'Output')} B")


def hexval(s):
    return int(s[2:], 16) if s.startswith("#x") else int(s)


def summarize_esi(path):
    root = ET.parse(path).getroot()
    print(f"Vendor 0x{hexval(root.find('{*}Vendor/{*}Id').text):08X}")
    for dev in root.iterfind(".//{*}Devices/{*}Device"):
        t = dev.find("{*}Type")
        print(f"Device {t.text} ProductCode=0x{hexval(t.get('ProductCode')):08X} "
              f"Revision=0x{hexval(t.get('RevisionNo')):08X}")
        for kind in ("RxPdo", "TxPdo"):
            for pdo in dev.iterfind(f"{{*}}{kind}"):
                bits = sum(int(e.find("{*}BitLen").text)
                           for e in pdo.iterfind("{*}Entry"))
                idx = hexval(pdo.find("{*}Index").text)
                name = pdo.find("{*}Name").text
                print(f"  {kind} 0x{idx:04X} '{name}': {bits} bit(s) = "
                      f"{(bits + 7) // 8} byte(s)")


summarize_gsdml("GSDML-V2.35-ExampleAutomation-EXIO-20240314.xml")
summarize_esi("Example_EX-DI8.xml")
```

**Output**



```
VendorID=0x0999 DeviceID=0x0101
DAP DAP_1 ident=0x00000001 MinDeviceInterval=32 (1.000 ms)
Module MOD_DI8 ident=0x00000010 name='8 DI' in=1 B out=0 B
Module MOD_AI4 ident=0x00000020 name='4 AI' in=8 B out=0 B
Module MOD_DO8 ident=0x00000030 name='8 DO' in=0 B out=1 B
Vendor 0x00000999
Device EX-DI8 ProductCode=0x00001234 Revision=0x00010000
  TxPdo 0x1A00 'Inputs': 8 bit(s) = 1 byte(s)
```

**Example (EDS device section)**

```python
import re


def read_eds_section(path, section):
    text = open(path, encoding="latin-1").read()
    text = re.sub(r"\$[^\n]*'', '''', text)     # strip $ comments (simplified: ignores $ inside strings)
    m = re.search(rf"^\[{section}\](.*?)(?=^\[|\Z)", text, re.S | re.I | re.M)
    if not m:
        return {}
    return {k: v.strip().strip('"')
            for k, v in re.findall(r"(\w+)\s*=\s*([^;]+);", m.group(1))}


print(read_eds_section("example.eds", "Device"))
```

**Output**



```
{'VendCode': '1234', 'VendName': 'Example Automation', 'ProdType': '12', 'ProdTypeStr': 'Communications Adapter', 'ProdCode': '100', 'MajRev': '2', 'MinRev': '1', 'ProdName': 'EX-IO-16 EtherNet/IP Adapter', 'Catalog': 'EX-IO-16'}
```

This parser handles the common simple case only. Entries containing semicolons inside quoted strings, or `$` characters in text, need a fuller tokenizer.

### Creating and Maintaining Description Files (Vendor Perspective)

Device manufacturers write the file alongside the firmware. The practices below apply to any of the four formats.

- **Derive from a template or protocol stack kit:** most communication stacks and module vendors supply a starting file or generator.
- **Keep identity numbers consistent with firmware.** Vendor ID, device or product ID, module ident numbers, and revision fields must match what the firmware reports.
- **Never reuse an identity number for a different function.** Add new modules or product codes instead of changing the meaning of existing ones.
- **Preserve backward compatibility within a product revision line.** A configuration made with an older file revision should still be accepted by newer firmware.
- **Version every release.** Use the date and revision fields (for example, the date in the GSDML file name) and keep old versions available.
- **Validate against the official schema and checker** before release, and run the conformance and certification tests of the governing body (PI, ODVA, or ETG). Hand-editing a certified file can invalidate the certification.
- **Test with several engineering tools.** Tools interpret optional features differently.
- **Provide complete texts and graphics,** including every language the product is sold in.

### Version and Revision Management

| Situation | Risk | Handling |
| --- | --- | --- |
| New device firmware with an old file | New features unavailable, or identity mismatch if revision changed | Install the file version published for that firmware |
| Old firmware with a new file | Parameters or modules the device does not support | Match file revision to firmware revision |
| File schema newer than the engineering tool | Import failure or ignored elements | Upgrade the tool or use the older file revision |
| Spare device is a newer revision | Electronic key or revision check rejects it | Use compatible keying where the vendor documents compatibility, or update the project |
| Several file revisions of one device in the catalog | Wrong revision selected in a project | Remove obsolete entries from the catalog and document the chosen version |
| Project migrated between tool versions | Catalog entries missing | Re-import the archived files |

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Device missing from the catalog | File not imported, import failed, catalog not refreshed, file is for a different protocol | Check the import log, confirm file type, refresh or restart the tool |
| Import rejected or errors reported | Invalid XML or syntax, schema version unsupported, corrupted download | Validate the file, compare checksums, try the vendor's published version |
| Controller reports wrong or unknown device | Identity mismatch (Ident Number, Vendor/Device ID, product code, revision) | Compare the configured identity to the device's reported identity |
| Electronic key or revision fault (CIP, EtherCAT) | Firmware revision differs from the configured revision | Choose the matching file revision or adjust keying deliberately |
| Wrong module or empty slot diagnosis (PROFINET) | Configured module or submodule ident number differs from the plugged module | Compare module configuration to the physical build |
| Process data shifted or garbled | Wrong file version, wrong module order, byte order assumption | Compare the file's data layout with the actual device, test with known values |
| Parameters not taking effect | Parameter not downloaded, device does not support the option, default overridden | Read back parameters, verify the file version matches firmware |
| Text shown as IDs or in the wrong language | Missing translation, language file not installed (GSD) | Install the language variant or check the text list |
| EtherCAT slave stays in Init/Pre-Op | PDO or sync manager mismatch between configuration and slave | Compare the ESI revision to the slave, rescan, check the sync manager settings |
| Duplicate or conflicting entries | Multiple file revisions installed | Clean the repository and reinstall the intended version |

### Security and Integrity

- Description files are parsed by engineering software, so treat files from untrusted sources as untrusted input. Download them from the vendor's official channels and verify published checksums or signatures where offered.
- Malformed or hostile XML can exploit parsers. [Inference] Keep engineering software updated and avoid opening files from unknown senders.
- Store the exact files used in a project in version control or the project archive, so a rebuild reproduces the same configuration.
- Restrict write access to the shared device repositories used by engineering teams.
- Changes to a description file can change what the controller expects from a device. Review such changes like code changes.

### Best Practices Checklist

- Identify the correct description format for the network, and always use the vendor-supplied file for the exact hardware and firmware revision.
- Record file names, versions, and checksums in project documentation, and archive the files with the project.
- Verify the identity fields in the file match the device in hand before commissioning.
- Keep a single approved version of each file in shared catalogs and remove superseded versions.
- Avoid hand-editing certified description files. Request a corrected file from the vendor instead.
- Do not disable keying or identity checks to silence faults without understanding the revision difference.
- Check module order, slot assignments, and data sizes against the physical device after configuration.
- Use the format's validation tools (schema validation, vendor checkers) when producing or reviewing files.
- Plan for spare parts: confirm that replacement devices are compatible with the configured revision.
- Treat device descriptions and project configurations together when upgrading firmware or engineering tools.

**Conclusion**

Device description files turn a physical device into a configurable catalog item with a verifiable identity. GSD, GSDML, EDS, and ESI differ in syntax and governing body, but they answer the same questions: who the device is, which communication features it supports, what data it exchanges, and which parameters it accepts. Most integration faults trace back to a mismatch between the file used for engineering and the firmware on the device. Disciplined version control of description files, understanding of each format's identity fields, and use of the vendor's certified files prevent the majority of those faults.

**Related Topics**

- PROFINET device naming, IP assignment, and Identification & Maintenance data
- EtherNet/IP implicit and explicit messaging and the CIP object model
- EtherCAT CoE, PDO mapping, and distributed clocks
- PROFIBUS DP parameterization and diagnostics telegrams
- IO-Link IODD files and master configuration
- FDT/DTM and FDI device integration
- Rockwell Add-On Profiles and Generic Ethernet Module configuration
- PROFINET GSDML schema versions and certification testing
- Conformance and certification testing (PI, ODVA, ETG)
- Firmware update procedures and revision compatibility planning
- OPC UA companion specifications and device information models