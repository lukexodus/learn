## Device Description Files: GSD, GSDML, EDS, ESI, IODD, CDD


### Overview

A **device description file** is a machine-readable document, supplied by the device vendor, that tells an engineering tool or network master everything it needs to know to integrate a field device without having the physical device present. It lets a vendor-neutral configuration tool (for example a PLC programming environment, an IO-Link master configurator, or an EtherCAT master tool) support devices from thousands of manufacturers using one generic mechanism.

Each major industrial network technology defines its own description format. The formats share a common purpose but differ in syntax (plain-text keywords, INI-style, or XML), in scope, and in who governs them.

| Format | Full Name | Network Technology | Syntax | Governing Organization |
| --- | --- | --- | --- | --- |
| GSD | General Station Description | PROFIBUS DP / PA | ASCII keyword = value | PROFIBUS & PROFINET International (PI) |
| GSDML | General Station Description Markup Language | PROFINET IO | XML (ISO 15745-based) | PI |
| EDS | Electronic Data Sheet | EtherNet/IP, DeviceNet, ControlNet (CIP) | INI-like ASCII | ODVA |
| EDS (CANopen) | Electronic Data Sheet (CiA 306) | CANopen | INI | CAN in Automation (CiA) |
| ESI | EtherCAT Slave Information | EtherCAT | XML | EtherCAT Technology Group (ETG) |
| IODD | IO Device Description | IO-Link | XML (ISO 15745-based) | IO-Link Community |
| CDD | CANdela Diagnostic Description | CAN-based diagnostics (UDS, KWP2000) | XML (CANDELA schema) | Vector Informatik (vendor format) |

The name "EDS" is used by two unrelated specifications: the ODVA CIP Electronic Data Sheet and the CiA 306 CANopen Electronic Data Sheet. They share only the name and the INI flavor, and their keys, sections, and semantics differ.

### What a Description File Typically Contains

Although the syntax differs, nearly all of these formats describe the same categories of information:

- **Identity:** vendor ID, device/product ID, revision, names, and family. Masters use these to verify that the physical device matches the configured one.
- **Communication capabilities:** supported baud rates or cycle times, timing parameters, mailbox or message support, and supported connection types.
- **Process data layout:** the size, direction, data type, and mapping of cyclic input/output data.
- **Parameters:** configurable settings with data types, ranges, defaults, units, and access rights.
- **Modularity:** slots, modules, and submodules for modular I/O stations.
- **Diagnostics and alarms:** error codes and event definitions with human-readable text.
- **Presentation data:** multilingual text, icons, and vendor logos for the engineering UI.

**Key Points**

- A description file is a static contract. The device must behave as described, and the master verifies identity at startup.
- Description files do not contain the device firmware or the runtime configuration. Runtime configuration is produced by the engineering tool and downloaded to the master.
- The files are versioned together with device hardware and firmware revisions. Using a file that does not match the device revision is a common source of commissioning faults.
- Behavior of import, caching, and validation differs between engineering tools and tool versions.

### Engineering Workflow

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img" aria-labelledby="ddw-title ddw-desc">
<title id="ddw-title">Device Description File Workflow (svg_diagram)</title>
<desc id="ddw-desc">A vendor publishes a description file, an engineering tool imports it, the configuration is downloaded to a master or controller, and the master validates identity against the field device.</desc>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Device Description File Workflow (svg_diagram)</text>
<rect x="20" y="55" width="190" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="115" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Device Vendor</text>
<text x="115" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">authors and validates file</text>
<rect x="240" y="55" width="190" height="80" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="335" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Description File</text>
<text x="335" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">GSD / GSDML / EDS / ESI / IODD</text>
<rect x="460" y="55" width="190" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="555" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Engineering Tool</text>
<text x="555" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">imports, configures, downloads</text>
<rect x="680" y="55" width="200" height="80" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="1.5" />
<text x="780" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Master / Controller</text>
<text x="780" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">runs the network</text>
<line x1="210" y1="95" x2="238" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#ddw-arrow)" />
<line x1="430" y1="95" x2="458" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#ddw-arrow)" />
<line x1="650" y1="95" x2="678" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#ddw-arrow)" />
<rect x="680" y="190" width="200" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="780" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Field Device</text>
<text x="780" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">identity must match file</text>
<line x1="780" y1="135" x2="780" y2="188" stroke="#334155" stroke-width="2" marker-end="url(#ddw-arrow)" />
<text x="790" y="165" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">identity check</text>
<rect x="20" y="170" width="620" height="150" rx="8" fill="#f1f5f9" stroke="#475569" stroke-width="1.2" />
<text x="35" y="195" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Format to network mapping</text>
<text x="35" y="218" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">GSD: PROFIBUS DP / PA</text>
<text x="35" y="237" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">GSDML: PROFINET IO</text>
<text x="35" y="256" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">EDS: EtherNet/IP, DeviceNet, ControlNet (CIP); CANopen (CiA 306)</text>
<text x="35" y="275" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">ESI: EtherCAT</text>
<text x="35" y="294" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">IODD: IO-Link</text>
<text x="35" y="313" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">CDD: CAN diagnostics (UDS / KWP2000), imported into diagnostic tools</text>
</svg>

```mermaid
flowchart TD
    A["Select field device"] --> B{"Network technology"}
    B -->|"PROFIBUS DP / PA"| C["GSD"]
    B -->|"PROFINET IO"| D["GSDML"]
    B -->|"EtherNet/IP, DeviceNet, ControlNet"| E["EDS (ODVA)"]
    B -->|"CANopen"| F["EDS / DCF (CiA 306)"]
    B -->|"EtherCAT"| G["ESI"]
    B -->|"IO-Link"| H["IODD"]
    B -->|"CAN diagnostics"| I["CDD"]
    C --> J["Import into engineering tool"]
    D --> J
    E --> J
    F --> J
    G --> J
    H --> J
    I --> K["Import into diagnostic tool"]
    J --> L["Configure and download to master"]
    L --> M["Master validates device identity at startup"]
    M --> N["Cyclic data exchange begins"]
```

### GSD (General Station Description)

#### Purpose and Scope

The GSD file describes a **PROFIBUS DP** (and, together with profile data, PROFIBUS PA) slave. It is a plain ASCII text file consisting of keyword–value pairs. The configuration tool of the DP master (class 1) reads it to build the parameter telegram (`Set_Prm`), the configuration telegram (`Chk_Cfg`), and the diagnostic interpretation for each slave.

#### File Naming and Language Variants

- The file name is typically built from a manufacturer abbreviation plus the 16-bit PROFIBUS **Ident_Number** in hexadecimal. Conventions are set by the PI GSD specification.
- The default-language file uses the extension `.GSD`. Language-specific files use extensions such as `.GSE` (English), `.GSG` (German), `.GSF` (French), `.GSI` (Italian), `.GSP` (Portuguese), and `.GSS` (Spanish).
- A bitmap referenced by `Bitmap_Device` accompanies the file for display in the tool.

#### Key Structure

Keywords fall into groups:

- **General:** `GSD_Revision`, `Vendor_Name`, `Model_Name`, `Revision`, `Ident_Number`, `Protocol_Ident`, `Station_Type`, `Hardware_Release`, `Software_Release`.
- **Baud rates and timing:** `9.6_supp` through `12M_supp` (1 = supported) and `MaxTsdr_<rate>` (maximum station delay responder time, in bit times).
- **DP features:** `Freeze_Mode_supp`, `Sync_Mode_supp`, `Auto_Baud_supp`, `Set_Slave_Add_supp`, `Min_Slave_Intervall` (in units of 100 µs).
- **Parameter data:** `User_Prm_Data_Len`, `User_Prm_Data`, `PrmText`, `ExtUserPrmData`, `Ext_User_Prm_Data_Const`, `Ext_User_Prm_Data_Ref`.
- **Modules:** `Modular_Station`, `Max_Module`, `Max_Input_Len`, `Max_Output_Len`, `Max_Data_Len`, followed by `Module = "name" <config bytes> ... EndModule` blocks.
- **Diagnostics:** `Max_Diag_Data_Len`, `Unit_Diag_Bit(n)`, `Unit_Diag_Area`, `Source_Diag`.

#### Configuration Identifier Bytes

Each `Module` declares a **configuration identifier** (a "Cfg" byte, or a longer special format) that the master sends to the slave in `Chk_Cfg`. In the compact format used by most simple I/O modules:

- Bits 0–3: data length minus 1 (in bytes or words).
- Bits 4–5: direction (`01` input, `10` output, `11` input and output).
- Bit 6: length unit (0 = bytes, 1 = words).
- Bit 7: consistency (0 = byte/word, 1 = whole length).

The slave compares the received identifiers to its expected module list. A mismatch results in a configuration fault in the slave's diagnostic data.

**Example**

Abbreviated, illustrative GSD for a modular digital I/O slave:

```text
#Profibus_DP
GSD_Revision        = 5
Vendor_Name         = "Example Automation GmbH"
Model_Name          = "EX-DIO Modular"
Revision            = "V1.2"
Ident_Number        = 0x4A01
Protocol_Ident      = 0
Station_Type        = 0
FMS_supp            = 0
Hardware_Release    = "A1.0"
Software_Release    = "Z1.0"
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
Implementation_Type = "SPC3"
Bitmap_Device       = "EXDIO_N"
Freeze_Mode_supp    = 1
Sync_Mode_supp      = 1
Auto_Baud_supp      = 1
Set_Slave_Add_supp  = 0
Min_Slave_Intervall = 6
Modular_Station     = 1
Max_Module          = 4
Max_Input_Len       = 8
Max_Output_Len      = 8
Max_Data_Len        = 16
Max_Diag_Data_Len   = 6
Slave_Family        = 3
User_Prm_Data_Len   = 3
User_Prm_Data       = 0,0,0

Module = "16 DI" 0x11
EndModule
Module = "16 DO" 0x21
EndModule
```

Here `0x11` means input (`01` in bits 4–5), length field 1, so 2 bytes. `0x21` means output, 2 bytes. Values such as `MaxTsdr_*`, `Slave_Family`, and `Implementation_Type` depend on the actual device ASIC and profile, so this example is illustrative only.

#### Tooling Notes

- A GSD that violates the specification may be rejected by a configuration tool or may import with silent defaults. PI provides a GSD checker for validation. Tool availability and versions change over time.
- The `Ident_Number` is assigned by PI to the vendor and device. A slave reports its ident number in diagnostics, and a master compares it with the configured value.

### GSDML (General Station Description Markup Language)

#### Purpose and Scope

GSDML is the XML-based description for **PROFINET IO** devices. It replaces the keyword text format with a schema-validated XML document following the ISO 15745 profile structure. It describes the Device Access Point (DAP), all pluggable modules and submodules, I/O data items, parameters, alarms, supported real-time classes, and multilingual texts.

#### File Naming

The conventional pattern is:

```text
GSDML-V<GSDML version>-<Vendor>-<Device or Family>-<yyyymmdd>[-<hhmmss>].xml
```

For example: `GSDML-V2.35-Example-RemoteIO-20240115.xml`. The GSDML version identifies the schema used (the V2.4x series is current at the time of writing; check PI for the latest). Graphic files referenced by the file are stored alongside it.

#### Structure Overview

```text
ISO15745Profile
├── ProfileHeader
└── ProfileBody
    ├── DeviceIdentity        (VendorID, DeviceID, InfoText, VendorName)
    ├── DeviceFunction        (Family)
    └── ApplicationProcess
        ├── DeviceAccessPointList   (DAP items)
        ├── ModuleList              (modules, submodules, I/O data, parameters)
        ├── ExternalTextList        (multilingual texts)
        ├── GraphicsList            (icons)
        ├── CategoryList            (grouping for UI)
        ├── ChannelDiagList         (channel diagnosis texts)
        └── UnitDiagTypeList        (unit diagnosis)
```

#### Identification Hierarchy

PROFINET IO identifies every addressable element with a numeric identity:

- **VendorID** (16-bit, assigned by PI) and **DeviceID** (16-bit, assigned by the vendor) identify the device type.
- **ModuleIdentNumber** (32-bit) identifies each module, and **SubmoduleIdentNumber** (32-bit) identifies each submodule.
- **API** (Application Process Identifier) groups profile-specific content (API 0 is the default).
- **Slot** and **Subslot** numbers locate a submodule physically or logically. The DAP is typically in slot 0, the interface submodule uses subslot `0x8000`, and port submodules use `0x8001` and following.

At connection establishment, the IO Controller sends the expected configuration (derived from GSDML and the engineering project) and the device compares it with its real configuration. Differences are reported as module-difference information.

**Example**

Abbreviated, illustrative GSDML fragment (attribute sets vary with the GSDML version and device capabilities):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile"
                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                 xsi:schemaLocation="http://www.profibus.com/GSDML/2003/11/DeviceProfile ../xsd/GSDML-DeviceProfile-V2.35.xsd">
  <ProfileHeader>
    <ProfileIdentification>PROFINET Device Profile</ProfileIdentification>
    <ProfileRevision>1.00</ProfileRevision>
    <ProfileName>Device Profile for PROFINET Devices</ProfileName>
    <ProfileSource>PROFIBUS Nutzerorganisation e. V. (PNO)</ProfileSource>
    <ProfileClassID>Device</ProfileClassID>
    <ISO15745Reference>
      <ISO15745Part>4</ISO15745Part>
      <ISO15745Edition>1</ISO15745Edition>
      <ProfileTechnology>GSDML</ProfileTechnology>
    </ISO15745Reference>
  </ProfileHeader>
  <ProfileBody>
    <DeviceIdentity VendorID="0x0ABC" DeviceID="0x0001">
      <InfoText TextId="IDT_INFO"/>
      <VendorName Value="Example Automation GmbH"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Example Remote IO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="IDD_DAP1" PhysicalSlots="0..4"
            ModuleIdentNumber="0x00000010" MinDeviceInterval="32"
            ImplementationType="EX-RIO" DNS_CompatibleName="ex-remote-io"
            FixedInSlots="0" ObjectUUID_LocalIndex="1"
            DeviceAccessSupported="false" MultipleWriteSupported="true"
            NameOfStationNotTransferable="false">
          <ModuleInfo>
            <Name TextId="IDT_DAP_NAME"/>
            <InfoText TextId="IDT_DAP_INFO"/>
            <VendorName Value="Example Automation GmbH"/>
            <OrderNumber Value="EX-RIO-100"/>
          </ModuleInfo>
          <IOConfigData MaxInputLength="64" MaxOutputLength="64"/>
          <UseableModules>
            <ModuleItemRef ModuleItemTarget="IDM_DI16" AllowedInSlots="1..4"/>
            <ModuleItemRef ModuleItemTarget="IDM_DO16" AllowedInSlots="1..4"/>
          </UseableModules>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="IDS_DAP_V" SubmoduleIdentNumber="0x00000001">
              <IOData/>
              <ModuleInfo><Name TextId="IDT_DAP_NAME"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
          <SystemDefinedSubmoduleList>
            <InterfaceSubmoduleItem ID="IDS_I" SubslotNumber="32768"
                SubmoduleIdentNumber="0x00000002" SupportedRT_Classes="RT_CLASS_1"
                SupportedProtocols="SNMP;LLDP" NetworkComponentDiagnosisSupported="false">
              <ApplicationRelations NumberOfAR="1">
                <TimingProperties SendClock="32" ReductionRatio="1 2 4 8 16 32 64 128 256 512"/>
              </ApplicationRelations>
            </InterfaceSubmoduleItem>
            <PortSubmoduleItem ID="IDS_P1" SubslotNumber="32769"
                SubmoduleIdentNumber="0x00000003" MaxPortRxDelay="350" MaxPortTxDelay="160"/>
          </SystemDefinedSubmoduleList>
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList>
        <ModuleItem ID="IDM_DI16" ModuleIdentNumber="0x00000101">
          <ModuleInfo>
            <Name TextId="IDT_DI16"/>
            <InfoText TextId="IDT_DI16_INFO"/>
          </ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="IDS_DI16" SubmoduleIdentNumber="0x00000101">
              <IOData>
                <Input>
                  <DataItem DataType="OctetString" Length="2" TextId="IDT_DI16_DATA"/>
                </Input>
              </IOData>
              <ModuleInfo><Name TextId="IDT_DI16"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
      </ModuleList>
      <ExternalTextList>
        <PrimaryLanguage>
          <Text TextId="IDT_DI16" Value="16 DI"/>
        </PrimaryLanguage>
      </ExternalTextList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

#### Timing Fields

`MinDeviceInterval` and `SendClock` are expressed in multiples of 31.25 µs. For example, `MinDeviceInterval="32"` gives:

$$T_{min} = 32 \times 31.25\,\mu s = 1\,ms$$

The `ReductionRatio` list defines the allowed multiples of the send clock for the actual update time.

#### Tooling Notes

- Validate the file against the GSDML XSD matching the version in its file name. PI provides a GSDML checker, and PROFINET conformance testing evaluates the file.
- Engineering tools usually cache imported GSDML files into a project or global catalog. Updating a device may require removing the old catalog entry or version, depending on the tool.

### EDS (Electronic Data Sheet)

#### CIP EDS (ODVA)

The ODVA EDS describes devices on **EtherNet/IP, DeviceNet, ControlNet, and CompoNet**, all of which use the Common Industrial Protocol (CIP). It is a text file in an INI-like layout.

##### Syntax Rules

- Sections are named in square brackets, for example `[Device]`.
- Each entry is `keyword = value(s);` and ends with a semicolon.
- Comments start with `$` and run to the end of the line.
- Strings are enclosed in double quotes. Numbers may be decimal or hexadecimal (`0x...`).
- Dates use `MM-DD-YYYY` and times use `HH:MM:SS`.

##### Core Sections

| Section | Purpose |
| --- | --- |
| `[File]` | Descriptive text, creation and modification dates, EDS file revision, `HomeURL`. |
| `[Device]` | Identity: `VendCode`, `VendName`, `ProdType`, `ProdTypeStr`, `ProdCode`, `MajRev`, `MinRev`, `ProdName`, `Catalog`. |
| `[Device Classification]` | Network classes the device supports, for example `Class1 = EtherNetIP;`. |
| `[Params]` | Configurable or readable parameters, each with link path, data type, range, and default. |
| `[EnumPar]` | Enumerated strings for parameter values. |
| `[Groups]` | Grouping of parameters for the UI. |
| `[Assembly]` | Assembly object instances that define I/O data layouts. |
| `[Connection Manager]` | Definitions of supported I/O connections (trigger, sizes, paths, assembly references). |
| `[Port]` / `[Capacity]` | Physical port descriptions and capacity limits such as maximum connections or packets per second. |
| `[Modules]` | Description of modular devices. |

##### Identity and Electronic Keying

The tuple of **Vendor ID, Device Type, Product Code, and Major/Minor Revision** forms the device's identity. When an EtherNet/IP connection is opened, the originator can enforce **electronic keying**:

- *Disable Keying:* identity is not checked.
- *Exact Match:* vendor, type, product code, and both revisions must match.
- *Compatible Module:* vendor, type, and product code match, and the physical device's major revision is acceptable relative to the configured one (rules are defined in the CIP specification).

A keying failure causes connection establishment to fail with a keying-related error.

##### Parameter Entry Format

A parameter entry lists these fields in order: a reserved field, link path size, link path, descriptor, data type code, data size, name, units, help string, minimum, maximum, default, four scaling fields (multiplier, divisor, base, offset), four link fields for the scaling parameters, and decimal places. Common CIP data type codes include `0xC1` (BOOL), `0xC2` (SINT), `0xC3` (INT), `0xC4` (DINT), `0xC6` (USINT), `0xC7` (UINT), `0xC8` (UDINT), and `0xD0` (STRING).

**Example**

Illustrative EDS for a discrete I/O adapter (field-level details of `[Connection Manager]` and `[Assembly]` should be checked against the ODVA specification before authoring a real file):

```text
$ Example EDS for EX-DIO16
[File]
        DescText = "EX-DIO16 EtherNet/IP Adapter";
        CreateDate = 01-15-2024;
        CreateTime = 10:00:00;
        ModDate = 01-15-2024;
        ModTime = 10:00:00;
        Revision = 1.1;
        HomeURL = "https://example.invalid/eds";

[Device]
        VendCode = 1234;
        VendName = "Example Automation GmbH";
        ProdType = 7;
        ProdTypeStr = "General Purpose Discrete I/O";
        ProdCode = 4097;
        MajRev = 1;
        MinRev = 1;
        ProdName = "EX-DIO16 EtherNet/IP Adapter";
        Catalog = "EX-DIO16";

[Device Classification]
        Class1 = EtherNetIP;

[Params]
        Param1 =
                0,                      $ reserved
                6, "20 64 24 01 30 03", $ link path size and path (class 0x64, inst 1, attr 3)
                0x0000,                 $ descriptor
                0xC7,                   $ data type: UINT
                2,                      $ data size in bytes
                "Input Filter Time",    $ name
                "ms",                   $ units
                "Debounce time for digital inputs", $ help
                0, 100, 10,             $ minimum, maximum, default
                1, 1, 1, 0,             $ scaling: mult, div, base, offset
                0, 0, 0, 0,             $ scaling links
                0;                      $ decimal places
```

##### CANopen EDS (CiA 306)

The CANopen EDS is a standard INI file (no trailing semicolons) that describes the device's **object dictionary**:

- `[FileInfo]`, `[DeviceInfo]` (vendor name, vendor number, product name, product number, supported baud rates, `SimpleBootUpSlave`, `NrOfRxPDO`, `NrOfTxPDO`), `[DummyUsage]`, `[Comments]`.
- `[MandatoryObjects]`, `[OptionalObjects]`, `[ManufacturerObjects]` list the object indices present.
- Each object has its own section named by its hex index, for example `[1018]` or `[6000sub1]`, with keys `ParameterName`, `ObjectType` (`0x7` VAR, `0x8` ARRAY, `0x9` RECORD), `DataType` (for example `0x0005` UNSIGNED8, `0x0007` UNSIGNED32), `AccessType` (`ro`, `wo`, `rw`, `const`), `DefaultValue`, and `PDOMapping` (0 or 1).

The related **DCF** (Device Configuration File) is an EDS extended with concrete values (`ParameterValue`) and a `[DeviceComissioning]` section (the spelling used in the specification) holding the node ID, node name, and baud rate for a specific node. CiA 311 additionally defines an XML-based description (XDD/XDC) for CANopen devices.

**Example**

```ini
[1018]
ParameterName=Identity Object
ObjectType=0x9
SubNumber=0x4

[1018sub0]
ParameterName=Highest sub-index supported
ObjectType=0x7
DataType=0x0005
AccessType=const
DefaultValue=4
PDOMapping=0

[1018sub1]
ParameterName=Vendor-ID
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00000ABC
PDOMapping=0
```

### ESI (EtherCAT Slave Information)

#### Purpose and Scope

The ESI is an XML file, specified by the EtherCAT Technology Group in **ETG.2000**, that describes an EtherCAT slave device. An EtherCAT master configuration tool uses it to:

- Identify the slave (vendor ID, product code, revision).
- Configure FMMUs (Fieldbus Memory Management Units) and SyncManagers.
- Build the process data image from PDO (Process Data Object) definitions.
- Set up mailbox protocols (CoE, FoE, EoE, SoE, AoE) and distributed-clock modes.
- Initialize the slave's SII EEPROM (Slave Information Interface).

The configuration tool combines the ESI files of all slaves in a project into an **ENI** (EtherCAT Network Information, ETG.2100) file, which the master runtime uses. Some tools skip the ENI and scan the bus online.

#### Identity Matching

A slave's identity is stored in its SII EEPROM (vendor ID, product code, revision number, serial number). The ESI `<Type>` element carries `ProductCode` and `RevisionNo`, and the `<Vendor><Id>` element carries the vendor ID (assigned by ETG). A tool matches a scanned slave to an ESI entry by these values.

#### Structure Overview

```text
EtherCATInfo
├── Vendor              (Id, Name, ImageData16x14)
└── Descriptions
    ├── Groups          (device groups for the UI)
    ├── Devices
    │   └── Device
    │       ├── Type    (ProductCode, RevisionNo)
    │       ├── Name, GroupType
    │       ├── Fmmu    (Outputs, Inputs, MBoxState)
    │       ├── Sm      (SyncManager definitions)
    │       ├── RxPdo   (master to slave, outputs)
    │       ├── TxPdo   (slave to master, inputs)
    │       ├── Mailbox (CoE, FoE, EoE, ...)
    │       ├── Dc      (distributed clock operation modes)
    │       └── Eeprom  (ByteSize, ConfigData)
    └── Modules         (for modular devices, see ETG.5001)
```

#### SyncManager Roles

| SyncManager | Typical Role | Typical Control Byte |
| --- | --- | --- |
| SM0 | Mailbox out (master to slave) | `#x26` |
| SM1 | Mailbox in (slave to master) | `#x22` |
| SM2 | Process data outputs | `#x64` |
| SM3 | Process data inputs | `#x20` |

The addresses and sizes are device-specific.

**Example**

Abbreviated, illustrative ESI for an 8-channel digital input slave:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<EtherCATInfo Version="1.2">
  <Vendor>
    <Id>#x00000ABC</Id>
    <Name>Example Automation GmbH</Name>
  </Vendor>
  <Descriptions>
    <Groups>
      <Group>
        <Type>ExampleIO</Type>
        <Name LcId="1033">Example I/O</Name>
      </Group>
    </Groups>
    <Devices>
      <Device Physics="YY">
        <Type ProductCode="#x00001001" RevisionNo="#x00010000">EX-DI8</Type>
        <Name LcId="1033">EX-DI8 8-channel digital input</Name>
        <GroupType>ExampleIO</GroupType>
        <Fmmu>Outputs</Fmmu>
        <Fmmu>Inputs</Fmmu>
        <Sm StartAddress="#x1000" DefaultSize="128" ControlByte="#x26" Enable="1">MBoxOut</Sm>
        <Sm StartAddress="#x1080" DefaultSize="128" ControlByte="#x22" Enable="1">MBoxIn</Sm>
        <Sm StartAddress="#x1100" DefaultSize="0"   ControlByte="#x64" Enable="1">Outputs</Sm>
        <Sm StartAddress="#x1180" DefaultSize="1"   ControlByte="#x20" Enable="1">Inputs</Sm>
        <TxPdo Fixed="1" Mandatory="1" Sm="3">
          <Index>#x1A00</Index>
          <Name>Input Channels</Name>
          <Entry>
            <Index>#x6000</Index>
            <SubIndex>1</SubIndex>
            <BitLen>1</BitLen>
            <Name>Input 1</Name>
            <DataType>BOOL</DataType>
          </Entry>
          <!-- Entries for Input 2 to Input 8 follow the same pattern -->
        </TxPdo>
        <Mailbox DataLinkLayer="true">
          <CoE SdoInfo="true" PdoAssign="false" PdoConfig="false" CompleteAccess="false"/>
        </Mailbox>
        <Dc>
          <OpMode>
            <Name>DcOff</Name>
            <Desc>DC unused</Desc>
            <AssignActivate>#x0000</AssignActivate>
          </OpMode>
        </Dc>
        <Eeprom>
          <ByteSize>2048</ByteSize>
          <ConfigData>050f0000</ConfigData>
        </Eeprom>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

#### Tooling Notes

- ESI files are validated against the EtherCAT XSD schema and are commonly distributed as a set of `.xml` files per product family.
- Master tools keep a local ESI repository, and the location and refresh behavior vary by product. A stale repository can cause "unknown device" or PDO-mismatch errors for newer hardware revisions.
- A revision mismatch between the scanned slave and the configured device may be handled by the tool in different ways (reject, warn, or compatible-match), depending on tool settings.

### IODD (IO Device Description)

#### Purpose and Scope

The IODD describes an **IO-Link** device (IEC 61131-9, SDCI). IO-Link is a point-to-point communication standard between a master port and a sensor or actuator, so an IODD focuses on parameters, process data, and diagnostics of one device. It is an XML file following the ISO 15745-based IODD schema (V1.1.x) and is typically distributed as a ZIP package containing the XML file plus PNG images (logo, device picture, icon).

A single IODD may cover several device variants that share firmware and a `deviceId`.

#### File Naming

A common pattern is `Manufacturer-DeviceName-<yyyymmdd>-IODD1.1.xml`. The IO-Link Community runs a central database (the IODD Finder) where vendors publish IODDs and users can look them up by vendor ID and device ID.

#### Identification

- **VendorID** (2 bytes) is assigned by the IO-Link Community.
- **DeviceID** (3 bytes) is assigned by the vendor.
- The IO-Link master can be configured with an **inspection level**: no check, type-compatible (compatible with the earlier protocol revision), or identical. The master compares identity read from the device's direct parameter page with its configuration.

#### Parameter Access

IO-Link parameters are addressed by a 16-bit **index** and an 8-bit **subindex** through the ISDU (Indexed Service Data Unit) channel. The IODD's `Variable` elements bind an index to a data type, access rights, and a UI name. Several indices are standardized and referenced from the IODD as standard variables:

| Index (hex) | Standard Variable |
| --- | --- |
| `0x0000` | Direct Parameter Page 1 (cycle times, revision, process data lengths, vendor and device ID) |
| `0x0002` | System Command |
| `0x0010` | Vendor Name |
| `0x0012` | Product Name |
| `0x0013` | Product ID |
| `0x0015` | Serial Number |
| `0x0016` | Hardware Revision |
| `0x0017` | Firmware Revision |
| `0x0018` | Application Specific Tag |
| `0x0024` | Device Status |
| `0x0028` | Process Data Input (read-back) |

Indices from `0x0040` upward are typically device-specific.

#### Structure Overview

```text
IODevice
├── DocumentInfo
├── ProfileHeader
├── ProfileBody
│   ├── DeviceIdentity      (vendorId, deviceId, DeviceVariantCollection)
│   ├── DeviceFunction
│   │   ├── Features
│   │   ├── VariableCollection     (parameters)
│   │   ├── ProcessDataCollection  (cyclic data layout)
│   │   ├── ErrorTypeCollection
│   │   ├── EventCollection
│   │   └── UserInterface          (menus, role-based views)
├── CommNetworkProfile      (IO-Link revision, physical layer, timing)
├── ExternalTextCollection  (multilingual texts)
└── Stamp                   (CRC and checker information)
```

**Example**

Abbreviated, illustrative IODD fragment for a pressure sensor (the full document requires all mandatory elements to pass the schema and checker):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
          xsi:schemaLocation="http://www.io-link.com/IODD/2010/10 IODD1.1.xsd">
  <DocumentInfo copyright="Example Automation GmbH" releaseDate="2024-01-15" version="V1.0.0"/>
  <ProfileHeader>
    <ProfileIdentification>IO Device Profile</ProfileIdentification>
    <ProfileRevision>1.1</ProfileRevision>
    <ProfileName>Device Profile for IO Devices</ProfileName>
    <ProfileSource>IO-Link Consortium</ProfileSource>
    <ProfileClassID>Device</ProfileClassID>
    <ISO15745Reference>
      <ISO15745Part>1</ISO15745Part>
      <ISO15745Edition>1</ISO15745Edition>
      <ProfileTechnology>IODD</ProfileTechnology>
    </ISO15745Reference>
  </ProfileHeader>
  <ProfileBody>
    <DeviceIdentity vendorId="2748" vendorName="Example Automation GmbH" deviceId="100001">
      <VendorText textId="TI_VendorText"/>
      <VendorUrl textId="TI_VendorUrl"/>
      <DeviceName textId="TI_DeviceName"/>
      <DeviceFamily textId="TI_DeviceFamily"/>
      <DeviceVariantCollection>
        <DeviceVariant productId="EX-PS-100">
          <Name textId="TI_VariantName"/>
          <Description textId="TI_VariantDesc"/>
        </DeviceVariant>
      </DeviceVariantCollection>
    </DeviceIdentity>
    <DeviceFunction>
      <VariableCollection>
        <StdVariableRef id="V_VendorName"/>
        <StdVariableRef id="V_ProductName"/>
        <StdVariableRef id="V_SerialNumber"/>
        <Variable id="V_Setpoint" index="64" accessRights="rw">
          <Datatype xsi:type="UIntegerT" bitLength="16">
            <ValueRange lowerValue="0" upperValue="1000"/>
          </Datatype>
          <Name textId="TN_V_Setpoint"/>
        </Variable>
      </VariableCollection>
      <ProcessDataCollection>
        <ProcessData id="PD_Main">
          <ProcessDataIn id="PD_In" bitLength="16">
            <Datatype xsi:type="UIntegerT" bitLength="16"/>
            <Name textId="TN_PD_In"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>
    </DeviceFunction>
  </ProfileBody>
  <CommNetworkProfile xsi:type="IOLinkCommNetworkProfileT" iolinkRevision="1.1" compatibleWith="IOLINK_V1.0 IOLINK_V1.1">
    <TransportLayers>
      <PhysicalLayer bitrate="COM2" minCycleTime="2300" sioSupported="true" mSequenceCapability="0x1B"/>
    </TransportLayers>
  </CommNetworkProfile>
  <ExternalTextCollection>
    <PrimaryLanguage xml:lang="en">
      <Text id="TI_DeviceName" value="EX-PS-100 Pressure Sensor"/>
    </PrimaryLanguage>
  </ExternalTextCollection>
</IODevice>
```

#### Tooling Notes

- The IO-Link Community provides an IODD checker for schema and semantic validation. The `Stamp` element records the checker run and CRC.
- Many IO-Link masters and engineering tools import IODDs to display parameter names and allow offline parameterization. Some masters can additionally perform **data storage** (backup and automatic restore of parameters when a device is replaced), which relies on consistent parameter definitions.

### CDD (CANdela Diagnostic Description)

#### Purpose and Scope

CDD is a Vector Informatik format that is commonly met in CAN-based systems, particularly vehicles, engine controllers, and off-highway machinery. It does not describe cyclic I/O exchange as GSD, GSDML, EDS, ESI, and IODD do. It describes the **diagnostic dialog** of an ECU: services, data identifiers, trouble codes, and routines. A .cdd file is an XML document based on the CANDELA schema, and software can parse it to decode raw UDS diagnostic bytes into human-readable values. In industrial contexts it appears where CAN or CAN FD networks carry UDS (ISO 14229) or KWP2000 (ISO 14230) diagnostics over ISO-TP (ISO 15765-2), or where J1939-style diagnostics are layered on CAN. [nuget](https://www-0.nuget.org/packages/DiagKit.VectorCdd)

Because "CDD" is not an industry-standard fieldbus configuration format governed by a consortium, details come mainly from vendor tool documentation. Other organizations may use the abbreviation differently [Unverified].

#### Authoring and Usage

- **Authoring:** The CANdelaStudio tool edits CDD files. It can exchange data with other formats such as ODX, AUTOSAR DEXT, CSV, and A2L. [mikrocontroller](https://www.mikrocontroller.net/attachment/448400/CANEASYvsVECTOR.pdf)
- **Consumption:** Vector's CANoe and CANalyzer can display CDD or ODX diagnostic descriptions to interpret diagnostic traffic symbolically.
- **Parsing:** Third-party libraries exist that read CDD files and decode UDS payloads, but format versions evolve with tool releases.

#### Content Model (Conceptual)

A CDD typically organizes content as follows (names are conceptual and simplified, not schema-accurate):

```text
CANDELA document
├── ECU document / variants      (one or more ECU variants)
│   ├── Diagnostic services      (session control, ReadDataByIdentifier, WriteDataByIdentifier,
│   │                             RoutineControl, ReadDTCInformation, SecurityAccess, ...)
│   ├── Data identifiers (DIDs)  (e.g., 0xF190 for vehicle identification number by convention)
│   ├── DTC catalogue            (codes, status bits, snapshot and extended data)
│   ├── Routines                 (start, stop, request results)
│   ├── Data types               (encoding, bit/byte layout, scaling, text tables)
│   └── Session and security structure
└── Language and text tables
```

#### Practical Decoding Example

Raw UDS exchange for a ReadDataByIdentifier of DID `0xF190`:

```text
Request  : 22 F1 90
Response : 62 F1 90 57 30 4C 30 30 30 31 32 33 34 35 36 37 38 39 30 31
```

Without a description file, a tool shows only bytes. With the CDD loaded, the tool maps service `0x22` to ReadDataByIdentifier, recognizes DID `0xF190` and its ASCII string type, and displays the decoded value. The positive response SID is the request SID plus `0x40`, so `0x22` becomes `0x62`.

### Related Description and Integration Technologies

- **EDD / EDDL:** The Electronic Device Description is independent of the fieldbus used, can reside on the host or in the device, and includes language elements for the user interface and communication access. It is used for HART, FOUNDATION Fieldbus, and PROFIBUS PA process devices, and FDI packages (Field Device Integration) build on it. [itwissen](https://itwissen.info/en/electronic-device-description-automation-EDD-118438.html)
- **FDT/DTM:** Frame application plus device-specific drivers (DTMs) provide richer, executable device integration than a static description file.
- **DCF/ENI:** Instance-level configuration files derived from the type-level descriptions (CANopen DCF, EtherCAT ENI).
- **CSP+ (CC-Link IE), SDDML (Sercos):** Equivalent description mechanisms for other networks.
- **AOP / vendor add-on profiles:** Proprietary packages that extend EDS-based integration in specific PLC ecosystems, with richer UI and parameter handling.

### Parsing Examples

The following Python sketch loads each format with the standard library. It is meant for inspection and inventory tasks, not as a full-featured validator.

```python
import re
import xml.etree.ElementTree as ET


def ns_of(root):
    """Return the namespace mapping for a root element, if it has one."""
    if root.tag.startswith("{"):
        return {"x": root.tag[1:].split("}")[0]}
    return {}


def parse_gsdml(path):
    root = ET.parse(path).getroot()
    ns = ns_of(root)
    ident = root.find(".//x:DeviceIdentity", ns)
    return {
        "vendor_id": ident.get("VendorID"),
        "device_id": ident.get("DeviceID"),
        "vendor": ident.find("x:VendorName", ns).get("Value"),
        "daps": [d.get("ID") for d in root.findall(".//x:DeviceAccessPointItem", ns)],
        "modules": {
            m.get("ID"): m.get("ModuleIdentNumber")
            for m in root.findall(".//x:ModuleItem", ns)
        },
    }


def parse_esi(path):
    root = ET.parse(path).getroot()   # ESI files normally have no namespace
    vendor_id = root.findtext("Vendor/Id")
    devices = []
    for dev in root.findall("./Descriptions/Devices/Device"):
        t = dev.find("Type")
        devices.append({
            "name": t.text,
            "product_code": t.get("ProductCode"),
            "revision": t.get("RevisionNo"),
            "tx_pdos": [p.findtext("Index") for p in dev.findall("TxPdo")],
            "rx_pdos": [p.findtext("Index") for p in dev.findall("RxPdo")],
        })
    return {"vendor_id": vendor_id, "devices": devices}


def parse_iodd(path):
    root = ET.parse(path).getroot()
    ns = ns_of(root)
    ident = root.find(".//x:DeviceIdentity", ns)
    variables = {
        v.get("id"): (v.get("index"), v.get("accessRights"))
        for v in root.findall(".//x:Variable", ns)
    }
    return {
        "vendor_id": ident.get("vendorId"),
        "device_id": ident.get("deviceId"),
        "variables": variables,
    }


def strip_comments(text):
    """Remove $-comments from an ODVA EDS, ignoring $ inside quoted strings."""
    out, in_q = [], False
    for line in text.splitlines():
        kept = []
        for ch in line:
            if ch == '"':
                in_q = not in_q
            if ch == "$" and not in_q:
                break
            kept.append(ch)
        out.append("".join(kept))
    return "\n".join(out)


def parse_eds(path):
    """Minimal parser for ODVA CIP EDS. Not suitable for CiA 306 CANopen EDS."""
    text = strip_comments(open(path, encoding="latin-1").read())
    header = re.compile(r"\s*\[([^\]]+)\]")
    stmt = re.compile(r'\s*([A-Za-z0-9_ ]+?)\s*=\s*((?:"[^"]*"|[^;"])*);')
    sections, current, pos = {}, None, 0
    while pos < len(text):
        m = header.match(text, pos)
        if m:
            current = m.group(1).strip()
            sections.setdefault(current, {})
            pos = m.end()
            continue
        m = stmt.match(text, pos)
        if m and current:
            sections[current][m.group(1).strip()] = " ".join(m.group(2).split())
            pos = m.end()
            continue
        pos += 1
    return sections


if __name__ == "__main__":
    eds = parse_eds("EX-DIO16.eds")
    dev = eds["Device"]
    print(dev["VendName"], dev["ProdName"], dev["ProdCode"], dev["MajRev"], dev["MinRev"])
```

**Output**

For the example EDS shown earlier, the final `print` statement produces (quotes are retained because values are returned as written):

```text
"Example Automation GmbH" "EX-DIO16 EtherNet/IP Adapter" 4097 1 1
```

### Version Management and Compatibility

- **Match the file to the hardware and firmware revision.** Vendors may ship one file per revision (EDS with `MajRev`/`MinRev`, ESI with `RevisionNo`, GSDML with a dated file name) or a single file that covers a range of revisions.
- **Retain old files.** Existing projects reference specific versions. Replacing a file in a shared catalog can alter a project's behavior or invalidate it.
- **Backward-compatible changes** typically add modules, parameters, or texts. Changes to data layouts, identification numbers, or mandatory timing generally require a new device version or a new file.
- **Multilingual consistency.** Missing translations typically fall back to the primary language, but the exact fallback behavior depends on the tool.

### Common Faults and Diagnosis

| Symptom | Likely Cause | Format |
| --- | --- | --- |
| Slave reports configuration fault | Module list or configuration identifiers in the project differ from the device's real modules | GSD |
| Parameter fault at start-up | `User_Prm_Data` length or contents do not match what the slave expects | GSD |
| Module/submodule difference alarm | Expected `ModuleIdentNumber` or `SubmoduleIdentNumber` differs from the plugged module | GSDML |
| Device not found by name | DNS-compatible station name not assigned or does not match the project | GSDML |
| Electronic keying mismatch | Vendor, product code, or revision differs from the configured identity | EDS |
| I/O connection rejected | Assembly size or connection path in the project does not match the device | EDS |
| Unknown device in scan | ESI for the scanned revision not present in the local repository | ESI |
| PDO or SyncManager size mismatch | Process data configuration does not match the slave's SII or firmware | ESI |
| Inspection fault on IO-Link port | Vendor ID or device ID read from the device differs from the master's configuration | IODD |
| Variables shown with wrong data type | IODD revision does not match the device firmware | IODD |
| Raw bytes only, no symbolic decoding | Wrong ECU variant or session selected, or CDD does not match the ECU software version | CDD |

Behavior and error messages vary across engineering tools and master implementations.

### Authoring and Quality Best Practices

- **Validate against the official schema** (GSDML, ESI, and IODD all have XSDs) and run the consortium's checker or conformance test where available.
- **Keep identity values immutable** for a given product: vendor ID, device ID or product code, and product-specific numbering should never be reused for a different device.
- **Document units, ranges, and defaults** for every parameter. These strings become the user's main source of information in the tool.
- **Provide complete multilingual texts** and keep text IDs stable across versions.
- **Describe real capabilities only.** Declaring a timing or feature the device does not support is a frequent cause of failed certification and field issues.
- **Use realistic default values** that leave the device in a safe state if the user does not change them.
- **Version the file** and archive each released version together with the firmware it matches.
- **Test with more than one engineering tool**, because tools differ in how strictly they interpret the specification.

**Conclusion**

Device description files provide a standardized, vendor-independent way to integrate field devices into their networks: GSD for PROFIBUS DP, GSDML for PROFINET IO, EDS for CIP-based networks and CANopen, ESI for EtherCAT, IODD for IO-Link, and CDD for CAN-based diagnostics. They share common elements (identity, communication parameters, process data layout, parameters, diagnostics, presentation data) but differ in syntax, governance, and what they enable. Selecting the correct file for the exact hardware and firmware revision, validating it against the official schema or checker, and managing versions carefully are the keys to reliable commissioning.

**Related Topics**

- Electronic Device Description Language (EDDL) and Field Device Integration (FDI)
- FDT/DTM device integration technology
- Object dictionaries and PDO mapping in CANopen (CiA 301, CiA 306, CiA 311)
- CIP object model, assemblies, and electronic keying
- PROFINET device naming, identification, and module/submodule addressing
- EtherCAT SII EEPROM layout, ENI generation, and distributed clocks
- IO-Link ISDU access, data storage, and master inspection levels
- UDS (ISO 14229), ISO-TP (ISO 15765-2), and ODX (ISO 22901) diagnostic descriptions
- Conformance testing and certification of fieldbus devices
- OPC UA companion specifications and asset administration shell as modern descriptive models