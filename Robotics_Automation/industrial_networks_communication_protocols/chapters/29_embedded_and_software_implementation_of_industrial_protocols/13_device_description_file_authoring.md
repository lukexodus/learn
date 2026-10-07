## Device Description File Authoring


A **device description file** is a machine-readable document, supplied by the device vendor, that tells an engineering tool or controller what a device is, what it exchanges, and how to configure it. Examples are GSDML (PROFINET), ESI (EtherCAT), EDS (CANopen and CIP), and IODD (IO-Link). The embedded firmware implements the protocol, and the description file is the contract that lets third-party tools configure that firmware without custom code. Authoring these files correctly is as much a part of an industrial protocol implementation as the stack itself. A wrong file can make a working device unusable in the field.

> File formats, schema versions, and tool behavior change between specification releases and software versions. Behavior described here may vary by organization release, engineering tool, and controller vendor. Verify against the current specification and schema distributed by the relevant organization before release.

---

### Purpose and Role

| Role | What the description file provides |
| --- | --- |
| Identification | Vendor, product, and revision identity so the master can match the file to the physical device |
| Capability declaration | Supported services, communication parameters, timing limits, and modules |
| Data model | Process data layout (names, types, lengths, order) and mappable objects |
| Parameterization | Configurable parameters with types, ranges, defaults, units, and enumerations |
| Presentation | Human-readable names, help text, localized strings, and icons |
| Offline engineering | Network planning and configuration before the device is physically available |

**Key Points**

- The description file and the firmware describe the same device from two sides. Any disagreement between them is a defect, even if each side is internally consistent.
- Engineering tools generally trust the file. A device that is not described in the file, or is described incorrectly, will not be configured correctly.
- Most ecosystems tie file correctness to certification or conformance testing.

---

### Format Landscape

| Protocol or ecosystem | Description format | Syntax | Governing body or standard |
| --- | --- | --- | --- |
| PROFIBUS DP | GSD | Text, key-value | PROFIBUS and PROFINET International (PI) |
| PROFINET IO | GSDML | XML, ISO 15745 profile structure | PI |
| EtherNet/IP, DeviceNet (CIP) | EDS | Text, INI-like sections with semicolon-terminated keywords | ODVA |
| CANopen | EDS (device), DCF (configured device), XDD (XML form) | INI (EDS, DCF), XML (XDD) | CAN in Automation (CiA), CiA 306 and CiA 311 |
| Ethernet POWERLINK | XDD | XML | EPSG |
| EtherCAT | ESI | XML | EtherCAT Technology Group (ETG), ETG.2000 |
| IO-Link | IODD | XML | IO-Link Community, aligned with IEC 61131-9 |
| OPC UA | NodeSet2 XML (information model) | XML | OPC Foundation |
| HART, FOUNDATION Fieldbus, FDI | Device Description (DD/EDD, EDDL language) and FDI packages | Text (EDDL), packaged | IEC 61804 and IEC 62769 families |
| CC-Link IE | CSP+ profile | Text/XML-based profile | CLPA |
| Modbus RTU/TCP | No single standard device description | Vendor-defined (CSV, JSON, YAML, PDF tables) | None |

---

### Anatomy of a Description File

Despite format differences, nearly every description file is built from the same layers:

1. **Header and metadata**: file version, creation and modification dates, author, schema or profile reference.
2. **Identity**: vendor ID, product or device ID, revision, name, and family. These values must match what the firmware reports at run time.
3. **Communication capabilities**: supported baud rates or cycle times, mailbox or acyclic services, connection types.
4. **Process data model**: inputs and outputs, data types, bit or byte lengths, and ordering.
5. **Parameters and objects**: configurable values with data types, access rights, ranges, defaults, and units.
6. **Modularity**: slots, modules, and submodules for modular devices.
7. **Presentation resources**: text tables, language variants, icons, and help text.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Description File Relationship (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Description File Relationship (svg_diagram)</text>
<rect x="20" y="70" width="190" height="150" rx="6" fill="#a8d5a2" stroke="#333333" />
<text x="115" y="105" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Device firmware</text>
<text x="115" y="135" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Object dictionary</text>
<text x="115" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Modules and parameters</text>
<text x="115" y="169" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Identity constants</text>
<rect x="265" y="70" width="190" height="150" rx="6" fill="#f2d68a" stroke="#333333" />
<text x="360" y="105" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Description file</text>
<text x="360" y="135" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GSDML / ESI / EDS / IODD</text>
<text x="360" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Machine-readable contract</text>
<text x="360" y="169" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Schema-validated</text>
<rect x="510" y="70" width="190" height="150" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="605" y="105" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Engineering tool / master</text>
<text x="605" y="135" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Imports and validates</text>
<text x="605" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Builds process image</text>
<text x="605" y="169" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Generates configuration</text>
<line x1="210" y1="145" x2="263" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="455" y1="145" x2="508" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="237" y="136" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">authored</text>
<text x="482" y="136" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">imported</text>
<path d="M 605 220 L 605 285 L 115 285 L 115 222" fill="none" stroke="#b0413e" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="360" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b0413e">Run-time check: identity and data layout reported by the device must match the file</text>
<text x="20" y="328" font-family="sans-serif" font-size="10" fill="#555555">Conceptual relationship; exact check behavior differs per protocol and controller.</text>
</svg>

---

### Cross-Format Concept Mapping

The same engineering concept lands in different places in each format. The names below are the usual ones, but check your schema version.

| Concept | PROFINET GSDML | EtherCAT ESI | CANopen EDS | CIP EDS | IO-Link IODD |
| --- | --- | --- | --- | --- | --- |
| Vendor identity | `DeviceIdentity@VendorID` | `Vendor/Id` | `[DeviceInfo]` `VendorNumber` | `[Device]` `VendCode` | `DeviceIdentity@vendorId` |
| Device identity | `DeviceIdentity@DeviceID` | `Device/Type@ProductCode` | `[DeviceInfo]` `ProductNumber` | `[Device]` `ProdCode` (with `ProdType`) | `DeviceIdentity@deviceId` |
| Revision | `HardwareRelease`/`SoftwareRelease` in `ModuleInfo` | `Type@RevisionNo` | `RevisionNumber` | `MajRev`/`MinRev` | Device variant and version information |
| Process data | `IOData` with `Input`/`Output` `DataItem` | `RxPdo`/`TxPdo` with `Entry` | PDO mapping objects and mappable entries | `[Assembly]` | `ProcessDataIn`/`ProcessDataOut` |
| Parameters | `ParameterRecordDataItem` in `RecordDataList` | `Profile/Dictionary` objects | Object dictionary entries | `[Params]` | `Variable` elements |
| Localization | `ExternalTextList` | `Name@LcId` | None (strings in file) | None (strings in file) | `ExternalTextCollection` |
| Runtime identity source | Real identification data, I&M0 | SII EEPROM and ESC registers | Object `0x1018` | Identity Object (class `0x01`) | Direct Parameter Page 1 |

**Key Points**

- The identity row is the most important one. If the file says one thing and the device reports another, the master will refuse the device or report an identity mismatch.
- Process data is always the second most important item. A one-byte disagreement in length shifts every following signal in the controller's process image.

---

### Authoring Workflow

```mermaid
flowchart TD
    A[Protocol and product requirements] --> B[Single-source device model]
    B --> C[Generator or authoring tool]
    B --> D[Firmware constants and object dictionary]
    C --> E[Description file draft]
    E --> F{Schema validation}
    F -- fail --> C
    F -- pass --> G{Semantic cross-check against firmware}
    D --> G
    G -- mismatch --> B
    G -- match --> H[Import test in engineering tools]
    H --> I[Conformance and certification testing]
    I --> J[Release package and publication]
    J --> K[Version and change management]
    K --> B
```

#### Authoring Principles

1. **Single source of truth.** Keep one device model (YAML, JSON, spreadsheet, or the object dictionary source) and generate both the firmware constants and the description file from it. Hand-maintained duplicates drift.
2. **Declare only what is implemented and tested.** An optional feature in the file that the firmware does not honor causes field failures that are hard to diagnose.
3. **Validate against the official schema in CI.** Treat schema errors as build failures.
4. **Cross-check semantics, not just syntax.** A file can be schema-valid and still wrong, for example when process data lengths do not match firmware.
5. **Use stable identifiers.** XML `ID` attributes and text IDs are referenced by engineering projects. Renaming them between releases can break existing projects.
6. **Write for the engineer using the tool.** Names, units, help text, and defaults appear in the user interface.
7. **Use UTF-8 for XML formats** and keep non-ASCII characters out of identifiers. [Inference] Legacy text formats such as EDS may be parsed by older tools that expect ASCII and CRLF line endings, so test with target tools.
8. **Version and changelog every release.** Treat the file like a public API.

---

### Format-Specific Authoring

#### GSDML (PROFINET)

GSDML (General Station Description Markup Language) is an XML file following the ISO 15745 profile structure. Its main parts are:

- `ProfileHeader`: fixed identification of the profile and technology.
- `ProfileBody/DeviceIdentity`: `VendorID` (assigned by PI) and `DeviceID` (assigned by the vendor).
- `DeviceFunction`: product family classification.
- `ApplicationProcess`: `DeviceAccessPointList` (the DAP describes the device's network access, interface, and ports), `ModuleList`, `ExternalTextList`, and graphics references.

**Example** (abbreviated fragment; not a complete or valid GSDML, and required attributes and elements vary by schema version)

```xml
<ModuleList>
  <ModuleItem ID="ID_DI8" ModuleIdentNumber="0x00000010">
    <ModuleInfo>
      <Name TextId="T_DI8"/>
      <InfoText TextId="T_DI8_INFO"/>
    </ModuleInfo>
    <VirtualSubmoduleList>
      <VirtualSubmoduleItem ID="ID_DI8_SUB" SubmoduleIdentNumber="0x00000001"
                            API="0" MayIssueProcessAlarm="false">
        <IOData>
          <Input>
            <DataItem DataType="Unsigned8" TextId="T_DI8_DATA"/>
          </Input>
        </IOData>
        <ModuleInfo>
          <Name TextId="T_DI8_SUB"/>
        </ModuleInfo>
      </VirtualSubmoduleItem>
    </VirtualSubmoduleList>
  </ModuleItem>
</ModuleList>

<ExternalTextList>
  <PrimaryLanguage>
    <Text TextId="T_DI8" Value="8-channel digital input"/>
    <Text TextId="T_DI8_INFO" Value="Reads eight 24 V inputs."/>
    <Text TextId="T_DI8_SUB" Value="Inputs 0 to 7"/>
    <Text TextId="T_DI8_DATA" Value="Input byte"/>
  </PrimaryLanguage>
</ExternalTextList>
```

**Authoring rules**

- Module and submodule ident numbers in the file must equal those the firmware reports when the controller compares expected and real configuration. A mismatch is typically shown as a module difference in the controller diagnostics.
- Hexadecimal values use the `0x` prefix.
- Identifiers such as `ID` values must be unique within the file.
- `MinDeviceInterval` is expressed in units of 31.25 µs:

$$t_{min} = n \times 31.25\ \mu s$$

For example, $n = 32$ gives 1 ms.

- Reference text through `TextId` and place all display strings in `ExternalTextList`. Add `Language` blocks for each additional language.
- The conventional file name pattern is `GSDML-V<version>-<Vendor>-<Device>-<yyyymmdd>.xml`. Confirm the exact convention in the GSDML specification for your schema version.
- PI offers a GSDML checker tool and defines certification testing. Run both before release.

#### EDS for CIP (EtherNet/IP, DeviceNet)

A CIP EDS is a text file made of sections in square brackets. Each keyword assignment ends with a semicolon, and comment lines start with `$`.

**Example** (skeleton; identity numbers are placeholders)



```
$ Example EDS skeleton (illustrative)
[File]
        DescText = "Example I/O Adapter";
        CreateDate = 01-15-2026;
        CreateTime = 09:00:00;
        ModDate = 01-15-2026;
        ModTime = 09:00:00;
        Revision = 1.1;

[Device]
        VendCode = 0;               $ placeholder: use your ODVA-assigned vendor code
        VendName = "Example Corp";
        ProdType = 7;               $ General Purpose Discrete I/O device profile
        ProdTypeStr = "General Purpose Discrete I/O";
        ProdCode = 1;
        MajRev = 1;
        MinRev = 1;
        ProdName = "EX-IO-8";
        Catalog = "EX-IO-8";

[Device Classification]
        Class1 = EtherNetIP;
```

Further sections commonly present include `[Params]` (configurable parameters), `[EnumPar]` (enumerated values), `[Assembly]` (assembly instances with member sizes), `[Connection Manager]` (connection paths, triggers, and RPI limits), `[Port]` and `[Capacity]` (network characteristics).

**Authoring rules**

- `VendCode`, `ProdType`, `ProdCode`, `MajRev`, and `MinRev` must equal the values in the device's CIP Identity Object.
- Assembly instance numbers and sizes in the file must equal the sizes the firmware accepts in a Forward Open request. A mismatch typically surfaces as a connection error from the originator.
- [Unverified] CIP defines a File Object that a device can use to serve an embedded EDS. Confirm class and support requirements in the current ODVA volumes.
- Use ODVA-provided and vendor-provided EDS validation tools, and complete ODVA conformance testing for certified products.

#### CANopen EDS, DCF, and XDD

CANopen organizes all device data in an **object dictionary** (OD): a table addressed by a 16-bit index and an 8-bit sub-index. A **PDO** (Process Data Object) is a CAN message that carries mapped OD entries as cyclic process data. The EDS (Electronic Data Sheet) describes the OD of a device type. The DCF (Device Configuration File) is an EDS plus per-node values such as node ID and bit rate. The XDD is the XML-based counterpart.

Index ranges relevant to authoring: `0x1000`–`0x1FFF` communication profile, `0x2000`–`0x5FFF` manufacturer-specific, `0x6000`–`0x9FFF` standardized device profile area.

**Example**



```
[FileInfo]
FileName=ex_io8.eds
FileVersion=1
FileRevision=1
EDSVersion=4.0
Description=Example 8-channel digital I/O node
CreatedBy=Example Corp

[DeviceInfo]
VendorName=Example Corp
VendorNumber=0x00000000
ProductName=EX-IO-8
ProductNumber=0x00000001
RevisionNumber=0x00010000
BaudRate_250=1
BaudRate_500=1
BaudRate_1000=1
SimpleBootUpSlave=1
NrOfRXPDO=1
NrOfTXPDO=1
LSS_Supported=0

[MandatoryObjects]
SupportedObjects=3
1=0x1000
2=0x1001
3=0x1018

[1000]
ParameterName=Device Type
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00000191
PDOMapping=0

[1018]
ParameterName=Identity Object
ObjectType=0x9
SubNumber=5

[1018sub0]
ParameterName=Highest sub-index supported
ObjectType=0x7
DataType=0x0005
AccessType=ro
DefaultValue=4
PDOMapping=0
```

The abbreviated example above omits objects `0x1001`, the remaining `0x1018` sub-entries, and the optional and manufacturer sections. In `0x1000`, the lower 16 bits of the default value hold the device profile number (0x0191 is 401), and the upper 16 bits hold profile-specific additional information. Section names for sub-indices use the form `[1018sub1]`, with the sub-index in hexadecimal.

Common data type codes: `0x0001` BOOLEAN, `0x0002` INTEGER8, `0x0003` INTEGER16, `0x0004` INTEGER32, `0x0005` UNSIGNED8, `0x0006` UNSIGNED16, `0x0007` UNSIGNED32, `0x0009` VISIBLE_STRING. Common object type codes: `0x7` VAR, `0x8` ARRAY, `0x9` RECORD.

**Authoring rules**

- Every index listed under `SupportedObjects` must have a section, and `SubNumber` must equal the number of sub-index sections including sub-index 0.
- `0x1000`, `0x1001`, and `0x1018` are mandatory.
- The mapped length of a classic CAN PDO is limited by its 8-byte payload, so the sum of mapped entry bit lengths $b_k$ must satisfy:

$$\sum_{k=1}^{m} b_k \le 64$$

- A DCF adds per-node data. It writes the configured value into entries using `ParameterValue` and adds a commissioning section holding node ID, node name, and bit rate. The section name is spelled `[DeviceComissioning]` in CiA 306 as published; confirm in your edition.
- The EDS must describe the same OD that the firmware implements. Generating both from one source is the most reliable way to guarantee this.
- CiA 301 defines objects `0x1021` (store EDS) and `0x1022` (storage format) so a device can optionally hold its own EDS.
- Open-source tooling exists that edits an OD and exports both EDS and C source, such as the CANopenNode project's editor. [Unverified] Exact export formats vary by tool version.

#### EtherCAT ESI

The **ESI** (EtherCAT SubDevice Information) is an XML file, specified in ETG.2000, that lets an EtherCAT MainDevice's configuration tool describe a SubDevice without reading it. Its structure:

- `Vendor`: vendor ID assigned by ETG.
- `Descriptions/Groups`: grouping for tool display.
- `Descriptions/Devices/Device`: one entry per product and revision, with `Type` (carrying `ProductCode` and `RevisionNo`), `Fmmu`, `Sm` (SyncManager), `RxPdo`, `TxPdo`, `Mailbox`, `Dc` (distributed clocks), `Profile`, and optionally `Eeprom`.

Hexadecimal values in ESI use the `#x` prefix. From the SubDevice's perspective, `RxPdo` carries data **received** from the MainDevice (outputs) and `TxPdo` carries data **sent** to the MainDevice (inputs).

**Example** (abbreviated; identity values are placeholders)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<EtherCATInfo Version="1.2"
              xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
              xsi:noNamespaceSchemaLocation="EtherCATInfo.xsd">
  <Vendor>
    <Id>#x00000000</Id>
    <Name>Example Corp</Name>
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
        <Type ProductCode="#x00000001" RevisionNo="#x00010000">EX-IO-8</Type>
        <Name LcId="1033">EX-IO-8 8-channel digital I/O</Name>
        <GroupType>ExampleIO</GroupType>
        <Fmmu>Outputs</Fmmu>
        <Fmmu>Inputs</Fmmu>
        <Sm StartAddress="#x1000" DefaultSize="128" ControlByte="#x26" Enable="1">MBoxOut</Sm>
        <Sm StartAddress="#x1080" DefaultSize="128" ControlByte="#x22" Enable="1">MBoxIn</Sm>
        <Sm StartAddress="#x1100" DefaultSize="1" ControlByte="#x64" Enable="1">Outputs</Sm>
        <Sm StartAddress="#x1180" DefaultSize="1" ControlByte="#x20" Enable="1">Inputs</Sm>
        <RxPdo Fixed="1" Sm="2">
          <Index>#x1600</Index>
          <Name>Outputs</Name>
          <Entry>
            <Index>#x7000</Index>
            <SubIndex>1</SubIndex>
            <BitLen>8</BitLen>
            <Name>Digital outputs</Name>
            <DataType>USINT</DataType>
          </Entry>
        </RxPdo>
        <TxPdo Fixed="1" Sm="3">
          <Index>#x1A00</Index>
          <Name>Inputs</Name>
          <Entry>
            <Index>#x6000</Index>
            <SubIndex>1</SubIndex>
            <BitLen>8</BitLen>
            <Name>Digital inputs</Name>
            <DataType>USINT</DataType>
          </Entry>
        </TxPdo>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

**Authoring rules**

- `Vendor/Id`, `ProductCode`, and `RevisionNo` must match the identity stored in the SubDevice's SII (SubDevice Information Interface) EEPROM. Typically these are the 32-bit values at SII word addresses `0x0008`, `0x000A`, and `0x000C`.
- The SII EEPROM is a compact subset of the ESI (identity, mailbox configuration, sync manager and FMMU setup, and optional PDO categories). Its size is limited, commonly in the kilobyte range, so PDO descriptions may be authored in the ESI only. This is a memory trade-off covered by the SubDevice's EEPROM budget.
- Sync manager start addresses, sizes, and control bytes must match the ESC (EtherCAT SubDevice Controller) configuration the firmware applies.
- Modular SubDevices use the Modular Device Profile (ETG.5001 series). Confirm required `Profile` elements in the current ETG documents.
- ETG provides the XML schema and a conformance test tool for SubDevices. Validate against both.
- Distributed clock support is described in `Dc` operation modes (for example SYNC0 cycle and shift settings). Declare only modes the hardware and firmware support.

#### IODD (IO-Link)

An **IODD** (IO Device Description) is an XML file describing an IO-Link device: identity, process data, parameters (called variables), and menu structure for configuration tools. Its main parts:

- `DocumentInfo` and `ProfileHeader`: file metadata and profile reference.
- `ProfileBody/DeviceIdentity`: `vendorId` (assigned by the IO-Link Community), `deviceId` (24-bit, vendor-defined), vendor and device names, and device variants.
- `ProfileBody/DeviceFunction`: variables (indexed parameters), process data collections, and user interface menus.
- `CommNetworkProfile`: communication parameters such as transmission rate, minimum cycle time, and SIO support.
- `ExternalTextCollection`: localized text.

**Example** (abbreviated; many required elements omitted)

```xml
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
          xsi:schemaLocation="http://www.io-link.com/IODD/2010/10 IODD1.1.xsd">
  <!-- DocumentInfo, ProfileHeader omitted -->
  <ProfileBody>
    <DeviceIdentity vendorId="0" deviceId="1">  <!-- placeholders -->
      <VendorName>Example Corp</VendorName>
      <DeviceName textId="TN_DEVICE_NAME"/>
      <!-- DeviceFamily, DeviceVariantCollection omitted -->
    </DeviceIdentity>
    <DeviceFunction>
      <ProcessDataCollection>
        <ProcessData id="PD_Main">
          <ProcessDataIn id="PD_In" bitLength="16">
            <Datatype xsi:type="UIntegerT" bitLength="16"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>
    </DeviceFunction>
  </ProfileBody>
  <!-- CommNetworkProfile, ExternalTextCollection omitted -->
</IODevice>
```

**Authoring rules**

- `vendorId` and `deviceId` must equal the values the device reports in Direct Parameter Page 1. Standard identification parameters (such as vendor name, product name, and serial number) live at fixed indices in the `0x0010` range.
- Process data length in the IODD must equal the device's real process data length, and the bit offsets of fields must follow the IO-Link data type rules.
- File names conventionally include vendor, device, date, and IODD version. Confirm the current convention in the IO-Link documents.
- The IO-Link Community provides an IODD checker and a public IODD repository. [Unverified] The checker may add an integrity stamp to the file, so confirm that behavior in your checker version.

#### Formats Without a Single Standard

**Modbus.** Modbus defines function codes and the register model but no device description format. Publish a machine-readable register map instead of only a PDF table. Specify word order for 32-bit values, scaling, units, and access, because these are the most common integration errors.

```yaml
device: EX-IO-8
byte_order_within_register: big-endian
registers:
  - address: 0        # holding register, function 0x03/0x06/0x10
    name: output_state
    type: uint16
    access: rw
    unit: bitmask
  - address: 100
    name: supply_voltage
    type: uint32
    word_order: high-word-first   # state this explicitly for every 32-bit value
    scale: 0.001
    unit: V
    access: ro
```

**OPC UA.** The description is the server's own **information model**, shipped as a NodeSet2 XML file (`UANodeSet`) that defines types, variables, and references. Standardized companion specifications supply reusable device models. Code generators, such as the NodeSet compiler in open62541, turn NodeSet files into server source code. This makes the NodeSet the single source of truth for the address space.

**FDI and EDDL.** Field device ecosystems use a device description written in the EDDL language (IEC 61804), packaged with optional user interface plug-ins as an FDI package (IEC 62769). These carry parameter definitions, menus, and device methods, which are more expressive than the profile formats above.

---

### Data Encoding and Constraints

The description file expresses types that the firmware must serialize identically. Byte order is the most frequent source of silent errors.

| Protocol | Multi-byte process data on the wire |
| --- | --- |
| PROFINET IO | Big-endian (network byte order) |
| EtherCAT | Little-endian |
| CANopen | Little-endian |
| CIP (EtherNet/IP) | Little-endian |
| IO-Link | Big-endian (most significant byte first) |
| Modbus | Big-endian within a register; word order of 32-bit values is device-defined |

**Key Points**

- Do not rely on firmware behavior to hide an incorrect description. If a device sends a 16-bit value in the wrong byte order, correcting the file will not fix it.
- Padding, alignment, and bit packing in the description must reproduce the firmware's actual serialization. Include padding entries when the protocol format needs them (for example, unmapped bits in an EtherCAT PDO).
- Express units and scaling in the file so the engineering tool shows engineering values, not raw counts.
- Defaults and limits in the file must be enforced by the firmware. A parameter declared with range 0 to 100 that firmware accepts at 1000 is a defect in one of the two.

---

### Generating Description Files from a Single Source

This example keeps one Python object model that produces both a CANopen EDS fragment and a C header, so identity values and object indices cannot drift apart. Static EDS sections such as `[FileInfo]` and `[DeviceInfo]` come from a template that is concatenated with the generated part.

**Example**

```python
#!/usr/bin/env python3
"""Single-source CANopen object model -> EDS fragment + C header (illustrative)."""
from dataclasses import dataclass, field
from pathlib import Path

DATATYPE = {"BOOLEAN": 0x0001, "INTEGER8": 0x0002, "INTEGER16": 0x0003,
            "INTEGER32": 0x0004, "UNSIGNED8": 0x0005, "UNSIGNED16": 0x0006,
            "UNSIGNED32": 0x0007}
OBJTYPE = {"VAR": 0x7, "ARRAY": 0x8, "RECORD": 0x9}
MANDATORY = {0x1000, 0x1001, 0x1018}

# Placeholders: the vendor ID is assigned by CiA; the rest is product-specific.
IDENTITY = {"vendor_id": 0x00000000, "product_code": 0x00000001, "revision": 0x00010000}

@dataclass
class Entry:
    name: str
    dtype: str
    access: str                 # ro, wo, rw, const
    default: int | None = None
    pdo: bool = False

@dataclass
class Obj:
    index: int
    name: str
    otype: str                  # VAR, ARRAY or RECORD
    entries: list[Entry] = field(default_factory=list)

OBJECTS = [
    Obj(0x1000, "Device Type", "VAR", [Entry("Device Type", "UNSIGNED32", "ro", 0x00000191)]),
    Obj(0x1001, "Error Register", "VAR", [Entry("Error Register", "UNSIGNED8", "ro")]),
    Obj(0x1017, "Producer Heartbeat Time", "VAR",
        [Entry("Producer Heartbeat Time", "UNSIGNED16", "rw", 1000)]),
    Obj(0x1018, "Identity Object", "RECORD", [
        Entry("Highest sub-index supported", "UNSIGNED8", "ro", 4),
        Entry("Vendor-ID", "UNSIGNED32", "ro", IDENTITY["vendor_id"]),
        Entry("Product code", "UNSIGNED32", "ro", IDENTITY["product_code"]),
        Entry("Revision number", "UNSIGNED32", "ro", IDENTITY["revision"]),
        Entry("Serial number", "UNSIGNED32", "ro", 0)]),
]

def entry_lines(e: Entry) -> list[str]:
    lines = [f"ParameterName={e.name}", "ObjectType=0x7",
             f"DataType=0x{DATATYPE[e.dtype]:04X}", f"AccessType={e.access}"]
    if e.default is not None:
        lines.append(f"DefaultValue=0x{e.default:X}")
    lines.append(f"PDOMapping={int(e.pdo)}")
    return lines

def object_lines(o: Obj) -> list[str]:
    if o.otype == "VAR":
        return [f"[{o.index:04X}]"] + entry_lines(o.entries[0]) + [""]
    lines = [f"[{o.index:04X}]", f"ParameterName={o.name}",
             f"ObjectType=0x{OBJTYPE[o.otype]:X}", f"SubNumber={len(o.entries)}", ""]
    for n, e in enumerate(o.entries):
        lines += [f"[{o.index:04X}sub{n:X}]"] + entry_lines(e) + [""]
    return lines

def listing(title: str, items: list[Obj]) -> list[str]:
    out = [f"[{title}]", f"SupportedObjects={len(items)}"]
    out += [f"{i + 1}=0x{o.index:04X}" for i, o in enumerate(items)]
    return out + [""]

def render_eds_objects(objs: list[Obj]) -> str:
    mand = [o for o in objs if o.index in MANDATORY]
    mfr = [o for o in objs if 0x2000 <= o.index < 0x6000]
    opt = [o for o in objs if o.index not in MANDATORY and o not in mfr]
    lines = (listing("MandatoryObjects", mand) + listing("OptionalObjects", opt)
             + listing("ManufacturerObjects", mfr))
    for o in sorted(objs, key=lambda x: x.index):
        lines += object_lines(o)
    return "\n".join(lines)

def render_c_header(objs: list[Obj]) -> str:
    out = ["/* Generated file. Do not edit. */",
           "#ifndef OD_GENERATED_H", "#define OD_GENERATED_H", "",
           f"#define DEV_VENDOR_ID    0x{IDENTITY['vendor_id']:08X}UL",
           f"#define DEV_PRODUCT_CODE 0x{IDENTITY['product_code']:08X}UL",
           f"#define DEV_REVISION     0x{IDENTITY['revision']:08X}UL", ""]
    for o in objs:
        sym = "".join(c if c.isalnum() else "_" for c in o.name.upper())
        out.append(f"#define OD_IDX_{sym} 0x{o.index:04X}U")
    out += ["", "#endif /* OD_GENERATED_H */", ""]
    return "\n".join(out)

if __name__ == "__main__":
    Path("device_objects.eds.part").write_text(render_eds_objects(OBJECTS), encoding="utf-8")
    Path("od_generated.h").write_text(render_c_header(OBJECTS), encoding="utf-8")
```

**Output** (excerpt of `device_objects.eds.part`)



```
[MandatoryObjects]
SupportedObjects=3
1=0x1000
2=0x1001
3=0x1018

[OptionalObjects]
SupportedObjects=1
1=0x1017

[ManufacturerObjects]
SupportedObjects=0

[1018]
ParameterName=Identity Object
ObjectType=0x9
SubNumber=5

[1018sub0]
ParameterName=Highest sub-index supported
ObjectType=0x7
DataType=0x0005
AccessType=ro
DefaultValue=0x4
PDOMapping=0
```

The generated header begins with the three `DEV_*` identity macros followed by one `OD_IDX_*` macro per object. The firmware includes this header, so the identity constants in firmware and file derive from the same literal values.

---

### Validation

Validation has three layers, and a file should pass all three before release.

| Layer | Question answered | Typical means |
| --- | --- | --- |
| Syntax and schema | Is the file well-formed and structurally valid? | XML schema validation, INI parsing with duplicate detection |
| Semantic consistency | Does the file agree with the firmware's real behavior? | Custom cross-check scripts, round-trip tests against a firmware build |
| Ecosystem acceptance | Do real tools and controllers accept and use it? | Vendor engineering tools, official checkers, conformance and certification tests |

#### Schema Validation

```bash
# Schemas are distributed by the respective organization; file names vary by release.
xmllint --noout --schema EtherCATInfo.xsd ExampleDevice.xml
xmllint --noout --schema GSDML-DeviceProfile-V2.35.xsd GSDML-V2.35-Example-EXIO8-20260115.xml
xmllint --noout --schema IODD1.1.xsd Example-EXIO8-20260115-IODD1.1.xml
```

#### Semantic Cross-Check: ESI Process Data Length

**Example**

```python
from lxml import etree

TXPDO_BITS_FIRMWARE = 8     # taken from the same model that drives the firmware build

def pdo_bits(esi_path: str, device_type: str, tag: str) -> int:
    # Do not resolve entities or touch the network when parsing vendor-supplied XML.
    parser = etree.XMLParser(resolve_entities=False, no_network=True)
    tree = etree.parse(esi_path, parser)
    dev = tree.xpath("//Device[Type=$t]", t=device_type)[0]
    return sum(int(e.findtext("BitLen")) for pdo in dev.findall(tag)
               for e in pdo.findall("Entry"))

assert pdo_bits("ExampleDevice.xml", "EX-IO-8", "TxPdo") == TXPDO_BITS_FIRMWARE, \
    "ESI TxPdo length differs from firmware process data length"
```

#### Semantic Cross-Check: CANopen EDS Structure

**Example**

```python
import configparser
import re

SUB = re.compile(r"^([0-9A-Fa-f]{4})sub([0-9A-Fa-f]+)$")

def check_eds(path: str) -> list[str]:
    cp = configparser.ConfigParser(strict=True, interpolation=None)  # raises on duplicates
    cp.optionxform = str                                             # keep key case
    cp.read(path, encoding="utf-8")
    errors, listed = [], set()
    for sect in ("MandatoryObjects", "OptionalObjects", "ManufacturerObjects"):
        if cp.has_section(sect):
            for i in range(1, int(cp[sect]["SupportedObjects"], 0) + 1):
                listed.add(int(cp[sect][str(i)], 0))
    names = {s.upper(): s for s in cp.sections()}
    for idx in sorted(listed):
        key = f"{idx:04X}"
        if key not in names:
            errors.append(f"0x{key}: listed but no section")
            continue
        sec = cp[names[key]]
        if int(sec.get("ObjectType", "0x7"), 0) in (0x8, 0x9):
            declared = int(sec["SubNumber"], 0)
            actual = sum(1 for s in names if (m := SUB.match(s)) and m.group(1) == key)
            if declared != actual:
                errors.append(f"0x{key}: SubNumber={declared} but {actual} sub-sections")
    return errors
```

As an optional smoke test, load the generated file with a CANopen library that imports EDS files (for example, python-canopen's `import_od`) to confirm a third-party parser accepts it. Parsers vary in strictness, so passing one library does not prove conformance.

#### Ecosystem Acceptance Checklist

- Import the file into the leading engineering tools for the target market and confirm the device appears with the correct name, icon, and modules.
- Build a minimal project, download it, and bring the device to the data exchange state with a real controller.
- Verify process data values bit-by-bit (set a known pattern on the device and read it in the controller).
- Run the organization's checker and the conformance or certification test suite for that protocol.

---

### Versioning, Compatibility, and Release

| Item | Guidance |
| --- | --- |
| Identity revision | Increment the revision when behavior or process data layout changes in a way that engineering projects can observe. Follow each protocol's rules on what must change identity versus what may stay compatible. |
| File version | Track file version separately from firmware version. A file-only correction (for example, a text fix) should not change device identity. |
| Backward compatibility | Keep identifiers (`ID`, text IDs, object indices) stable so existing projects keep working. Add new items instead of renaming old ones. |
| Multiple device variants | Describe each as a separate device or access point entry rather than overloading one entry with conditional behavior. |
| Release package | Ship the file, referenced icons or images, language resources, a changelog, and a checksum or hash for integrity checking. |
| Archive | Archive the exact file that matched each firmware release. Field support needs to reproduce what customers imported. |

**Key Points**

- A firmware update that changes process data layout without a matching file release is a breaking change for every installed project.
- Keep a mapping table between firmware versions and compatible file versions, and make it part of the release notes.

---

### Device-Side Exposure and Memory Constraints

Some protocols let the device carry parts of its own description, which changes the embedded memory budget:

| Mechanism | What the device stores |
| --- | --- |
| CANopen `0x1021`/`0x1022` | Optionally the complete EDS or a compressed form, in flash |
| EtherCAT SII EEPROM | A compact subset of the ESI (identity, mailbox, SM/FMMU, optional PDO categories) |
| CIP File Object | Optionally an embedded EDS served over the network |
| OPC UA server | The information model itself, held in the address space (RAM and flash) |
| IO-Link, PROFINET | Nothing (the file is external). The device holds only identity and I&M or parameter data. |

Practical implications: store description text as `const` data in flash, compress it if the protocol permits, and generate the SII image from the same model as the ESI so the two cannot diverge.

---

### Security Considerations

- Treat description files from third parties as untrusted input in engineering tools or build pipelines. Disable XML external entity resolution and network access when parsing, as shown in the validation example.
- Publish a cryptographic hash alongside each release so integrators can verify integrity. [Unverified] Whether a given ecosystem defines signing for description files varies by organization and version.
- Do not embed secrets, internal URLs, or internal build paths in the file or its comments.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Identity in the file differs from firmware | Master rejects the device or reports identity mismatch | Generate both from one model and test on hardware |
| Wrong process data length or order | Shifted signals, silent data corruption | Cross-check bit lengths automatically in CI |
| Wrong byte order in firmware vs. documentation | Values appear garbled | Check the wire format table above and test with known values |
| Declaring unimplemented optional features | Field failures and support calls | Declare only tested capabilities |
| Renaming identifiers between releases | Existing engineering projects break | Keep IDs stable and add new items instead |
| Hand-editing a generated file | Next regeneration silently loses changes | Mark generated files and change only the source model |
| Missing or inconsistent text IDs | Blank labels or tool errors | Validate that every referenced text ID is defined |
| Ignoring schema version requirements | Tools reject the file | Pin the schema version and test with the oldest supported tool |
| Defaults and limits not enforced in firmware | Parameter values outside the documented range are accepted | Share limits between file and firmware via the model |
| Skipping certification re-test after changes | Loss of certified status | Re-run the checker and conformance tests for every release |

---

### Pre-Release Checklist

- File passes schema validation and the organization's official checker.
- Identity values (vendor, device or product, revision) equal the values reported by a real device.
- Process data layout equals firmware serialization, including byte order and padding.
- Parameter ranges, defaults, and units equal firmware behavior.
- Text IDs are all defined, and all supported languages are complete.
- Icons and referenced resources are present and named correctly.
- File imports and runs in the target engineering tools and with at least one real controller.
- Version, changelog, and checksum are recorded, and the firmware-to-file compatibility table is updated.

**Conclusion**

Device description file authoring turns a protocol implementation into something integrators can use. Formats differ (GSDML, ESI, EDS, IODD, NodeSet, and register maps), but they share a common anatomy of identity, capabilities, process data, parameters, and presentation. Treat the file and the firmware as two views of one device model. Generate both from a single source, validate at three levels (schema, semantic consistency, ecosystem acceptance), keep identifiers and versioning stable across releases, and re-run conformance testing whenever either side changes.

**Related Topics**

- Object Dictionary Design and PDO Mapping in CANopen
- GSDML Modular Device Design: DAPs, Modules, and Submodules
- EtherCAT SII EEPROM Layout and ESC Configuration
- CIP Assembly Objects and Forward Open Connection Parameters
- IO-Link Parameter Management, Data Storage, and Device Replacement
- OPC UA Information Modeling and NodeSet Code Generation
- Conformance Testing and Certification Workflows (PI, ODVA, ETG, CiA, IO-Link Community)
- Firmware Update Strategy and Description File Compatibility
- Automated CI Pipelines for Schema and Semantic Validation
- Asset Administration Shell and Digital Product Descriptions