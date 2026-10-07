## IODD Files and Device Integration


The **IODD** (IO Device Description) is the machine-readable XML file that describes an IO-Link Device to engineering tools, PLC configurators, Masters, gateways and IIoT software. On the wire, an IO-Link Device exposes only numbers: a VendorID, a DeviceID, raw Process Data octets, and Index/Subindex objects. The IODD supplies everything else, including parameter names, data types, ranges, units, scaling, menus, event texts, images and wiring. Device integration is the workflow of obtaining the correct IODD, validating it, importing it into a tool chain, and using it to map Process Data, parameterize the Device and interpret diagnostics.

> Element and attribute names below follow IODD V1.1.x. Fragments are simplified and illustrative. Exact attribute sets, enumerations and required elements vary by IODD version, so always validate against the XML schema shipped with the IODD specification package you target.

**Prerequisite refresher** (concepts this topic builds on):

- **Direct Parameter Page 1** is a 16-octet page readable at any time. It holds the 16-bit VendorID at addresses 0x07–0x08 and the 24-bit DeviceID at addresses 0x09–0x0B. Together they are the identity key used to find an IODD.
- **ISDU** (Indexed Service Data Unit) is the acyclic request/response mechanism for reading and writing parameters by 16-bit Index and 8-bit Subindex. Every IODD parameter maps to an Index/Subindex.
- **Process Data (PD)** is the cyclic input/output payload, up to 32 octets per direction. Its internal layout is not self-describing on the wire, and multi-octet values are big-endian.
- **Event Data** consists of 16-bit EventCodes plus a qualifier (type, mode, source), reported by the Device and fetched by the Master.
- **Data Storage** backs up a Device's parameter set in the Master so that a replacement Device can be restored automatically.

---

### Purpose and Role of the IODD

#### What Lives on the Wire vs. What Lives in the IODD

| Information | Available from the Device at runtime | Provided by the IODD |
| --- | --- | --- |
| Identity | VendorID, DeviceID, optional identity strings | Human-readable vendor/device names, family, product variants, icons |
| Parameter meaning | Raw octets at an Index/Subindex | Name, description, data type, range, default, units, access rights |
| Process Data layout | Only the total length (Page 1 and PD descriptors) | Bit-accurate record: field names, offsets, types, scaling |
| Events | Numeric EventCode and qualifier | Localized name and description per code |
| Error responses | Numeric ErrorCode and AdditionalCode | Optional device-specific error texts |
| Presentation | None | Menus, role-based visibility, buttons for commands |
| Physical/communication properties | Partly (via Page 1) | Bitrate, minimum cycle time, wiring, connector type |

#### Who Consumes an IODD

| Consumer | Typical use |
| --- | --- |
| Engineering/commissioning software | Parameter dialogs, PD monitoring, identification, diagnosis |
| PLC configuration environments | Generating PD tags or add-on profiles for the Master port |
| Master web interfaces | Parameterization and diagnostic pages without a PC tool |
| Gateways and OPC UA servers | Generating typed information models for Devices |
| Test tools | Conformance testing of Device behavior against its own description |

The IO-Link test specification states that every IO-Link Device must have an associated IODD, and that the Device manufacturer is responsible for testing it with the IODD Checker tool available from the IO-Link Community. The test specification notes that any IO-Link device shall provide an associated IODD file, and that the manufacturer must test it with the IODD-Checker tool. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/Package_2024/IO-Link_Test-Spec_10032_V1.1.4_Jun24.pdf)

---

### Specification Versions and Compatibility

| IODD version | Describes Devices of | Notes |
| --- | --- | --- |
| V1.0.1 | IO-Link V1.0 Devices (and V1.1 Devices running in V1.0 compatibility mode) | Older schema, no descriptions of V1.1-only features |
| V1.1 and V1.1.x amendments | IO-Link V1.1 Devices | Adds description of V1.1 features such as block parameterization and Data Storage flags, bit-level record items, and conditional menus |

Two facts about the release state are worth knowing. A June 2024 Community document cites the IODD specification as V1.1.3 from January 2021, Order No. 10.012. The IO-Link Community's download page lists an IODD specification package V1.1.5 that includes schemas and standard definitions, alongside older V1.1.4 and V1.01 packages, and a D1.1.6 draft of the Interface and System specification under review. [Inference] The specification family evolves in step with the IO-Link Interface and System specification, so confirm the current release on the IO-Link Community download portal before starting a new IODD. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/Package_2024/IO-Link_CommonProfile_V1.2_Jan2024.pdf)[io-link](https://io-link.com/downloads)

**Version selection rules of thumb**

- The IODD's `iolinkRevision` attribute (for example `V1.1`) states the protocol revision of the Device. A `compatibleWith` attribute can list older revisions the Device can also run as.
- An IODD schema version (V1.0.1 vs. V1.1) is a different property from the IODD *document* version, which lives in `DocumentInfo/@version` and increments whenever the vendor republishes the file for the same Device.

---

### IODD Package Anatomy

A vendor ships an IODD as a ZIP archive, or a plain folder, containing several files.

| File | Purpose |
| --- | --- |
| Main IODD XML | The complete description in the primary language |
| Optional language XML files | External translations, one per language |
| PNG images | Vendor logo, device icon (small), device picture (large) |
| Optional documentation | Vendor HTML/PDF parameter descriptions |
| Standard Definitions XML files | Shared definitions of standard variables, events, error types and units. These come from the IO-Link Community and are normally built into the consuming tool rather than shipped per device. |

The IODD specification's file set includes the Standard Definitions file and the Standard Unit Definitions file, with the Standard Definitions also available in several language variants. [github](https://github.com/calumk/IODDForge_Checker)

**Example: file set and naming pattern**



```
ACME-TS100-20260115-IODD1.1.xml         main file, primary language
ACME-TS100-20260115-IODD1.1-de.xml      optional external German texts
ACME-logo.png                           vendor logo
ACME-TS100-icon.png                     device icon
ACME-TS100-pic.png                      device picture
```

The common convention is `<Vendor>-<Device>-<yyyymmdd>-IODD<schemaVersion>[-<languageCode>].xml`. Reference examples published with tool projects follow the same pattern, including a `-de` suffix for a German language file. Reference examples use names such as IO-Link-04-ExternalLangDevice-20180101-IODD1.1.xml with -de and -zh variants for translations. The naming convention is a strong recommendation, not something the Device enforces. [github](https://github.com/calumk/IODDForge_Checker)

#### Integrity Stamp

The last element of an IODD file is a `Stamp` carrying a 16-bit CRC and the name of the checker tool that produced it.

```xml
<Stamp crc16="12345">
  <Checker name="IODD-Checker V1.1.4" version="V1.1.4.0"/>
</Stamp>
```

- Changing even one byte of an IODD invalidates the stamp, and masters, engineering tools and the IODDfinder upload process may reject the file. [github](https://github.com/calumk/IODDForge_Checker)
- External language files depend on the main file's checksum, so editing the main IODD invalidates every translation. After any manual edit, re-run the official IODD Checker to re-stamp the main file and all language files. [github](https://github.com/calumk/IODDForge_Checker)
- [Inference] A CRC16 detects accidental corruption and manual edits. It is not a cryptographic signature and does not authenticate the source of a file.

---

### IODD XML Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 510" width="900" height="510" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>IODD Document Structure (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold">IODD Document Structure (svg_diagram)</text>
<rect x="350" y="40" width="200" height="32" rx="4" fill="#dbe8fb" stroke="#333" />
<text x="450" y="61" text-anchor="middle" font-weight="bold">IODevice (root element)</text>
<line x1="450" y1="72" x2="80" y2="106" stroke="#333" />
<line x1="450" y1="72" x2="225" y2="106" stroke="#333" />
<line x1="450" y1="72" x2="370" y2="106" stroke="#333" />
<line x1="450" y1="72" x2="515" y2="106" stroke="#333" />
<line x1="450" y1="72" x2="660" y2="106" stroke="#333" />
<line x1="450" y1="72" x2="805" y2="106" stroke="#333" />
<rect x="10" y="106" width="140" height="36" rx="4" fill="#eef" stroke="#333" />
<text x="80" y="129" text-anchor="middle" font-size="11">DocumentInfo</text>
<rect x="155" y="106" width="140" height="36" rx="4" fill="#eef" stroke="#333" />
<text x="225" y="129" text-anchor="middle" font-size="11">ProfileHeader</text>
<rect x="300" y="106" width="140" height="36" rx="4" fill="#fde9c8" stroke="#333" />
<text x="370" y="129" text-anchor="middle" font-size="11" font-weight="bold">ProfileBody</text>
<rect x="445" y="106" width="140" height="36" rx="4" fill="#d5f0d8" stroke="#333" />
<text x="515" y="129" text-anchor="middle" font-size="11">CommNetworkProfile</text>
<rect x="590" y="106" width="140" height="36" rx="4" fill="#e5dcf7" stroke="#333" />
<text x="660" y="129" text-anchor="middle" font-size="11">ExternalTextCollection</text>
<rect x="735" y="106" width="140" height="36" rx="4" fill="#f9d6d6" stroke="#333" />
<text x="805" y="129" text-anchor="middle" font-size="11">Stamp</text>
<line x1="370" y1="142" x2="200" y2="186" stroke="#333" />
<line x1="370" y1="142" x2="600" y2="186" stroke="#333" />
<rect x="120" y="186" width="160" height="32" rx="4" fill="#fde9c8" stroke="#333" />
<text x="200" y="207" text-anchor="middle">DeviceIdentity</text>
<rect x="520" y="186" width="160" height="32" rx="4" fill="#fde9c8" stroke="#333" />
<text x="600" y="207" text-anchor="middle">DeviceFunction</text>
<line x1="200" y1="218" x2="200" y2="232" stroke="#333" />
<line x1="600" y1="218" x2="600" y2="232" stroke="#333" />
<rect x="20" y="232" width="360" height="126" rx="4" fill="#fff8ec" stroke="#333" />
<text x="30" y="254">Attributes: vendorId, deviceId</text>
<text x="30" y="276">VendorName, VendorText, VendorUrl, VendorLogo</text>
<text x="30" y="298">DeviceName, DeviceFamily</text>
<text x="30" y="320">DeviceVariantCollection</text>
<text x="30" y="342"> DeviceVariant (productId, deviceIcon, deviceSymbol)</text>
<rect x="400" y="232" width="480" height="190" rx="4" fill="#fff8ec" stroke="#333" />
<text x="410" y="254">Features (blockParameter, dataStorage, SupportedAccessLocks)</text>
<text x="410" y="276">DatatypeCollection (RecordT, ArrayT, ranges, enumerations)</text>
<text x="410" y="298">VariableCollection (Variable, StdVariableRef)</text>
<text x="410" y="320">ProcessDataCollection (ProcessData, In/Out, Condition)</text>
<text x="410" y="342">ErrorTypeCollection (ErrorType, StdErrorTypeRef)</text>
<text x="410" y="364">EventCollection (Event, StdEventRef)</text>
<text x="410" y="386">UserInterface (MenuCollection, role menu sets,</text>
<text x="410" y="408"> ProcessDataRefCollection)</text>
<rect x="20" y="372" width="360" height="114" rx="4" fill="#eefaf0" stroke="#333" />
<text x="30" y="392" font-weight="bold">CommNetworkProfile (child of IODevice)</text>
<text x="30" y="414">TransportLayers &gt; PhysicalLayer (bitrate, minCycleTime,</text>
<text x="30" y="434">sioSupported, mSequenceCapability) &gt; Connection (wires)</text>
<text x="30" y="454">Test &gt; Config1 .. Config3 (conformance test values)</text>
<rect x="400" y="432" width="480" height="54" rx="4" fill="#f4f0fb" stroke="#333" />
<text x="410" y="450">ExternalTextCollection: PrimaryLanguage + Language (textId)</text>
<text x="410" y="466">Stamp: CRC16 + checker name and version</text>
<text x="410" y="482">Std Definitions and Unit Definitions: referenced, not embedded</text>
</svg>

#### Top-Level Elements

| Element | Content |
| --- | --- |
| `DocumentInfo` | IODD document version, release date, copyright |
| `ProfileHeader` | Fixed profile identification (profile name "Device Profile for IO Devices", source "IO-Link Consortium", ISO 15745 reference with technology "IODD") |
| `ProfileBody/DeviceIdentity` | Vendor/device IDs, names, logos, product variants |
| `ProfileBody/DeviceFunction` | The functional description: variables, data types, PD, events, UI |
| `CommNetworkProfile` | IO-Link revision, physical layer, wiring, test configuration |
| `ExternalTextCollection` | All human-readable text, referenced by `textId` |
| `Stamp` | CRC and checker identification |

**Example: annotated skeleton of a hypothetical temperature sensor**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
          xsi:schemaLocation="http://www.io-link.com/IODD/2010/10 IODD1.1.xsd">

  <DocumentInfo version="V1.0" releaseDate="2026-01-15" copyright="ACME Sensors"/>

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
    <DeviceIdentity vendorId="888" deviceId="67335">
      <VendorName value="ACME Sensors"/>
      <VendorText textId="TI_VendorText"/>
      <VendorUrl textId="TI_VendorUrl"/>
      <VendorLogo name="ACME-logo.png"/>
      <DeviceName textId="TN_DeviceName"/>
      <DeviceFamily textId="TI_DeviceFamily"/>
      <DeviceVariantCollection>
        <DeviceVariant productId="TS100-A" deviceSymbol="ACME-TS100-pic.png"
                       deviceIcon="ACME-TS100-icon.png">
          <Name textId="TN_TS100A"/>
          <Description textId="TD_TS100A"/>
        </DeviceVariant>
      </DeviceVariantCollection>
    </DeviceIdentity>

    <DeviceFunction>
      <Features blockParameter="true" dataStorage="true" profileCharacteristic="0">
        <SupportedAccessLocks parameter="true" dataStorage="true"
                              localParameterization="false" localUserInterface="false"/>
      </Features>
      <DatatypeCollection>...</DatatypeCollection>
      <VariableCollection>...</VariableCollection>
      <ProcessDataCollection>...</ProcessDataCollection>
      <ErrorTypeCollection>...</ErrorTypeCollection>
      <EventCollection>...</EventCollection>
      <UserInterface>...</UserInterface>
    </DeviceFunction>
  </ProfileBody>

  <CommNetworkProfile xsi:type="IOLinkCommNetworkProfileT"
                      iolinkRevision="V1.1" compatibleWith="V1.1">
    <TransportLayers>
      <PhysicalLayer bitrate="COM2" minCycleTime="2300" sioSupported="true"
                     mSequenceCapability="..."/>
    </TransportLayers>
  </CommNetworkProfile>

  <ExternalTextCollection>
    <PrimaryLanguage xml:lang="en">
      <Text id="TN_DeviceName" value="TS100 Temperature Sensor"/>
    </PrimaryLanguage>
  </ExternalTextCollection>

  <Stamp crc16="0"><Checker name="IODD-Checker" version=""/></Stamp>
</IODevice>
```

---

### Device Identity and Matching

The identity key of an IODD is the pair **(VendorID, DeviceID)**.

| Field | Size | Assigned by | On the wire |
| --- | --- | --- | --- |
| VendorID | 16 bit | IO-Link Community (per member company) | Page 1 addresses 0x07 (MSB) and 0x08 (LSB) |
| DeviceID | 24 bit | The vendor (per Device type) | Page 1 addresses 0x09 to 0x0B |
| ProductID | String | The vendor (per variant) | ISDU Index 0x0013 |

Several *variants* (for example different housings or cable lengths) can share one DeviceID and one IODD. Each has its own `DeviceVariant` entry with a `productId`, icon and picture.

**Example: identity values**

The IDs `888` and `67335` (used above) convert as follows:

- VendorID 888 = 0x0378, sent as octets `03 78`.
- DeviceID 67335 = 0x010707, sent as octets `01 07 07`.

A real-world documented pair is a photoelectric sensor whose datasheet lists VendorID 338 (0x152) and DeviceID 2151 (0x000867) for the HT3C.S3/L6-M8, with the IODD package downloadable from the manufacturer's site and IODDfinder. Its DeviceID is transmitted as `00 08 67`. [galco](https://pim.galco.com/Manufacturer/Leuze/TechDocument/Operating%20Instructions/ht3c.s_oi.pdf)

Tools also build derived keys. For instance, the OPC UA companion specification forms an ObjectType NodeId string from the IODD's VendorId, DeviceId and document version, like "888|67335|V1.1". A robust integration catalog therefore keys IODDs on VendorID + DeviceID + IODD document version, not on the device name. [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/7.3)

---

### Data Type Description (DatatypeCollection)

The `DatatypeCollection` defines reusable types. Variables and PD reference them by `id`, or declare types inline.

| IODD `xsi:type` | Wire encoding | Notes |
| --- | --- | --- |
| `BooleanT` | 1 bit | Implied bit length 1 |
| `UIntegerT` / `IntegerT` | 2 to 64 bit, big-endian | `IntegerT` is two's complement |
| `Float32T` | IEEE 754 single | 32 bit |
| `StringT` | Fixed-length octets | `fixedLength`, `encoding` attributes |
| `OctetStringT` | Fixed-length opaque octets | `fixedLength` |
| `TimeT`, `TimeSpanT` | 64 bit | Time stamp and duration |
| `ArrayT` | `count` items of one simple type | Items addressed by Subindex 1..n |
| `RecordT` | Bit-packed fields | Fields located by `subindex` and `bitOffset` |

#### Records, Bit Offsets and Enumerations

Each `RecordItem` states a `subindex` and a `bitOffset`. Offset 0 is the **least significant bit of the entire record**, which is the last octet on the wire. A 32-bit record with a 16-bit field at offset 16 therefore occupies the first two octets.

For a record read as an unsigned big-endian integer $W$, a field of length $n$ bits at offset $o_b$ is:

$$f = (W \gg o_b)\ \&\ (2^{n}-1)$$

and for `IntegerT` fields with the most significant field bit set:

$$f_{signed} = f - 2^{n}$$

**Example: datatype definitions**

```xml
<DatatypeCollection>
  <!-- Enumeration: output mode -->
  <Datatype id="D_OutMode" xsi:type="UIntegerT" bitLength="8">
    <SingleValue value="0"><Name textId="TN_ModeOff"/></SingleValue>
    <SingleValue value="1"><Name textId="TN_ModeHysteresis"/></SingleValue>
    <SingleValue value="2"><Name textId="TN_ModeWindow"/></SingleValue>
  </Datatype>

  <!-- Range-limited integer -->
  <Datatype id="D_Switchpoint" xsi:type="UIntegerT" bitLength="16">
    <ValueRange lowerValue="0" upperValue="1000"/>
  </Datatype>

  <!-- Fixed-length string -->
  <Datatype id="D_Tag" xsi:type="StringT" fixedLength="32" encoding="US-ASCII"/>

  <!-- Array of 4 thresholds, individually addressable -->
  <Datatype id="D_Thresholds" xsi:type="ArrayT" count="4" subindexAccessSupported="true">
    <SimpleDatatype xsi:type="UIntegerT" bitLength="16"/>
  </Datatype>

  <!-- Record: two related parameters under one Index -->
  <Datatype id="D_Filter" xsi:type="RecordT" bitLength="24" subindexAccessSupported="true">
    <RecordItem subindex="1" bitOffset="8">
      <SimpleDatatype xsi:type="UIntegerT" bitLength="16"/>
      <Name textId="TN_FilterTime"/>
    </RecordItem>
    <RecordItem subindex="2" bitOffset="0">
      <SimpleDatatype xsi:type="UIntegerT" bitLength="8"/>
      <Name textId="TN_FilterOrder"/>
    </RecordItem>
  </Datatype>
</DatatypeCollection>
```

`subindexAccessSupported="true"` tells tools that individual items can be read or written through their Subindex. When it is false, a tool must read or write the whole record through Subindex 0.

---

### Variables (Parameters)

The `VariableCollection` lists every ISDU-accessible object.

| Attribute or element | Meaning |
| --- | --- |
| `id` | Unique identifier used by menus and references |
| `index` | ISDU Index, written in **decimal** in the XML (256 = 0x0100) |
| `subindex` | Present when the variable is an item of a shared Index |
| `accessRights` | `ro`, `wo` or `rw` |
| `defaultValue` | Factory default |
| `dynamic` | Value can change without a write (counters, measurements), so tools should not cache it |
| `excludedFromDataStorage` | Excludes the value from Data Storage backups |
| `modifiesOtherVariables` | A write can change other parameters, so tools should re-read them |
| `Datatype` / `DatatypeRef` | Type, inline or by reference |
| `RecordItemInfo` | Per-item defaults for record variables |
| `Name`, `Description` | Text references |

**Example: variable definitions**

```xml
<VariableCollection>
  <!-- Standard variables come from the Standard Definitions file -->
  <StdVariableRef id="V_VendorName"/>
  <StdVariableRef id="V_ProductName"/>
  <StdVariableRef id="V_SerialNumber"/>
  <StdVariableRef id="V_ApplicationSpecificTag" defaultValue="***"/>
  <StdVariableRef id="V_SystemCommand">
    <StdSingleValueRef value="128"/>  <!-- Device Reset -->
    <StdSingleValueRef value="130"/>  <!-- Restore Factory Settings -->
  </StdVariableRef>

  <!-- Vendor-specific parameters start at Index 0x0100 (256) -->
  <Variable id="V_SP1" index="256" accessRights="rw" defaultValue="500">
    <DatatypeRef datatypeId="D_Switchpoint"/>
    <Name textId="TN_SP1"/>
    <Description textId="TD_SP1"/>
  </Variable>

  <Variable id="V_OutMode" index="257" accessRights="rw" defaultValue="1">
    <DatatypeRef datatypeId="D_OutMode"/>
    <Name textId="TN_OutMode"/>
  </Variable>

  <Variable id="V_Filter" index="258" accessRights="rw">
    <DatatypeRef datatypeId="D_Filter"/>
    <Name textId="TN_Filter"/>
    <RecordItemInfo subindex="1" defaultValue="100"/>
    <RecordItemInfo subindex="2" defaultValue="1"/>
  </Variable>

  <!-- Live value that must not be backed up -->
  <Variable id="V_OpHours" index="300" accessRights="ro" dynamic="true"
            excludedFromDataStorage="true">
    <Datatype xsi:type="UIntegerT" bitLength="32"/>
    <Name textId="TN_OpHours"/>
  </Variable>
</VariableCollection>
```

#### Standard Variables

Standard variables are defined once, in the Standard Definitions file, and referenced with `StdVariableRef`. Their indices are fixed by the IO-Link specification.

| Index (dec / hex) | Standard variable | Typical access |
| --- | --- | --- |
| 2 / 0x0002 | System Command | wo |
| 3 / 0x0003 | Data Storage Index | rw |
| 12 / 0x000C | Device Access Locks | rw |
| 16 / 0x0010 | Vendor Name | ro |
| 18 / 0x0012 | Product Name | ro |
| 19 / 0x0013 | Product ID | ro |
| 21 / 0x0015 | Serial Number | ro |
| 23 / 0x0017 | Firmware Revision | ro |
| 24 / 0x0018 | Application Specific Tag | rw |
| 36 / 0x0024 | Device Status | ro |
| 37 / 0x0025 | Detailed Device Status | ro |

The decimal-versus-hex difference is a frequent source of confusion. Documentation and Master interfaces often show hexadecimal, while the IODD stores decimal.

---

### Process Data Description

`ProcessDataCollection` describes how PDin and PDout octets decompose into named, typed fields.

```xml
<ProcessDataCollection>
  <ProcessData id="P_PD">
    <ProcessDataIn id="PI_PD" bitLength="32">
      <Datatype xsi:type="RecordT" bitLength="32">
        <RecordItem subindex="1" bitOffset="16">
          <SimpleDatatype xsi:type="IntegerT" bitLength="16"/>
          <Name textId="TN_Temp"/>
        </RecordItem>
        <RecordItem subindex="2" bitOffset="1">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_OUT2"/>
        </RecordItem>
        <RecordItem subindex="3" bitOffset="0">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_OUT1"/>
        </RecordItem>
      </Datatype>
      <Name textId="TN_PDI"/>
    </ProcessDataIn>
  </ProcessData>
</ProcessDataCollection>
```

Key behaviors:

- A `ProcessDataIn` or `ProcessDataOut` `bitLength` must agree with the length the Device announces in its PD length descriptors. A mismatch means the wrong IODD is loaded or the Device firmware differs from the description.
- **Conditional Process Data.** A Device with switchable PD layouts (for example, a different output mode) can define several `ProcessData` entries, each with a `Condition` element referencing a variable, subindex and value. The tool selects the active layout by reading that parameter.
- **Scaling and units are not part of the type.** They are attached in the `UserInterface/ProcessDataRefCollection` through `ProcessDataRecordItemInfo`, with `gradient`, `offset`, `unitCode` and `displayFormat`.

$$v_{phys} = v_{raw}\cdot g + o$$

where $g$ is the gradient and $o$ the offset.

```xml
<UserInterface>
  <ProcessDataRefCollection>
    <ProcessDataRef processDataId="P_PD">
      <ProcessDataRecordItemInfo subindex="1" gradient="0.1" offset="0"
                                 unitCode="1001" displayFormat="Dec.1"/>
    </ProcessDataRef>
  </ProcessDataRefCollection>
</UserInterface>
```

The `unitCode` values index the Standard Unit Definitions table. [Unverified] For example, 1001 is commonly used for degrees Celsius, but confirm the code against the unit table that ships with your IODD specification package.

**Example: an IODD-driven Process Data decoder**

This script reads the PDin layout and scaling from an IODD fragment and decodes a raw PDin frame. It handles the record types shown above and simple (non-conditional) PD definitions. It does not resolve `DatatypeRef` indirection.

```python
import struct
import xml.etree.ElementTree as ET

NS = {"i": "http://www.io-link.com/IODD/2010/10"}
XSI_TYPE = "{http://www.w3.org/2001/XMLSchema-instance}type"

IODD = """<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <ProfileBody><DeviceFunction>
    <ProcessDataCollection><ProcessData id="P_PD">
      <ProcessDataIn id="PI_PD" bitLength="32">
        <Datatype xsi:type="RecordT" bitLength="32">
          <RecordItem subindex="1" bitOffset="16">
            <SimpleDatatype xsi:type="IntegerT" bitLength="16"/>
            <Name textId="TN_Temp"/></RecordItem>
          <RecordItem subindex="2" bitOffset="1">
            <SimpleDatatype xsi:type="BooleanT"/><Name textId="TN_OUT2"/></RecordItem>
          <RecordItem subindex="3" bitOffset="0">
            <SimpleDatatype xsi:type="BooleanT"/><Name textId="TN_OUT1"/></RecordItem>
        </Datatype>
        <Name textId="TN_PDI"/>
      </ProcessDataIn>
    </ProcessData></ProcessDataCollection>
    <UserInterface><ProcessDataRefCollection>
      <ProcessDataRef processDataId="P_PD">
        <ProcessDataRecordItemInfo subindex="1" gradient="0.1" offset="0"
                                   unitCode="1001" displayFormat="Dec.1"/>
      </ProcessDataRef>
    </ProcessDataRefCollection></UserInterface>
  </DeviceFunction></ProfileBody>
  <ExternalTextCollection><PrimaryLanguage xml:lang="en">
    <Text id="TN_Temp" value="Temperature"/>
    <Text id="TN_OUT1" value="OUT1"/>
    <Text id="TN_OUT2" value="OUT2"/>
    <Text id="TN_PDI" value="Process Data In"/>
  </PrimaryLanguage></ExternalTextCollection>
</IODevice>
"""

root = ET.fromstring(IODD)

def texts(root):
    return {t.get("id"): t.get("value")
            for t in root.iterfind(".//i:PrimaryLanguage/i:Text", NS)}

def scaling(root):
    return {int(x.get("subindex")): (float(x.get("gradient", "1")),
                                     float(x.get("offset", "0")))
            for x in root.iterfind(".//i:ProcessDataRecordItemInfo", NS)}

def pdin_layout(root):
    pdin = root.find(".//i:ProcessDataIn", NS)
    total = int(pdin.get("bitLength"))
    items = []
    for ri in pdin.iterfind("i:Datatype/i:RecordItem", NS):
        sd = ri.find("i:SimpleDatatype", NS)
        items.append({
            "subindex": int(ri.get("subindex")),
            "bitOffset": int(ri.get("bitOffset")),
            "type": sd.get(XSI_TYPE),
            "bitLength": int(sd.get("bitLength", "1")),   # BooleanT implies 1 bit
            "name": ri.find("i:Name", NS).get("textId"),
        })
    return total, items

def decode(raw, total, items, txt, scal):
    assert len(raw) * 8 == total, "PDin length does not match the IODD"
    word = int.from_bytes(raw, "big")                     # IO-Link is big-endian
    out = {}
    for it in items:
        f = (word >> it["bitOffset"]) & ((1 << it["bitLength"]) - 1)
        t = it["type"]
        if t == "IntegerT" and f & (1 << (it["bitLength"] - 1)):
            f -= 1 << it["bitLength"]                     # two's complement
        elif t == "Float32T":
            f = struct.unpack(">f", f.to_bytes(4, "big"))[0]
        elif t == "BooleanT":
            f = bool(f)
        if t in ("IntegerT", "UIntegerT", "Float32T"):
            g, o = scal.get(it["subindex"], (1.0, 0.0))
            f = round(f * g + o, 6)
        out[txt.get(it["name"], it["name"])] = f
    return out

txt, scal = texts(root), scaling(root)
total, items = pdin_layout(root)
print(decode(bytes([0x00, 0xFA, 0x00, 0x01]), total, items, txt, scal))
print(decode(bytes([0xFF, 0x9C, 0x00, 0x02]), total, items, txt, scal))
```

**Output**



```
{'Temperature': 25.0, 'OUT2': False, 'OUT1': True}
{'Temperature': -10.0, 'OUT2': True, 'OUT1': False}
```

The first frame `00 FA 00 01` gives raw temperature $250$, so $250 \times 0.1 = 25.0$. The second frame `FF 9C 00 02` gives raw $0xFF9C = -100$ as a signed 16-bit value, so $-100 \times 0.1 = -10.0$.

---

### Events and Error Types

The IODD translates numeric codes into readable diagnostics.

```xml
<ErrorTypeCollection>
  <!-- Standard ISDU errors: 0x8030 = Parameter value out of range -->
  <StdErrorTypeRef code="128" additionalCode="48"/>
  <!-- Vendor-specific error -->
  <ErrorType code="128" additionalCode="1">
    <Name textId="TN_ERR_Calibrating"/>
    <Description textId="TD_ERR_Calibrating"/>
  </ErrorType>
</ErrorTypeCollection>

<EventCollection>
  <!-- Standard event 0x4210 = Device temperature over-run -->
  <StdEventRef code="16912"/>
  <!-- Vendor-defined event (illustrative code; must not collide with a standard code) -->
  <Event code="40960" type="Warning">
    <Name textId="TN_EV_LensDirty"/>
    <Description textId="TD_EV_LensDirty"/>
  </Event>
</EventCollection>
```

- `code` and `additionalCode` are decimal in the XML: 0x8030 is ErrorCode 0x80 (128) and AdditionalCode 0x30 (48).
- Tools show the event *name* when the code is defined in the IODD or the Standard Definitions, and fall back to the bare number otherwise.

---

### User Interface: Menus, Roles and Buttons

The `UserInterface` element defines how parameters are grouped and who may see them.

| Element | Purpose |
| --- | --- |
| `MenuCollection` | Reusable menus containing variable references, record item references, nested menu references and buttons |
| `ObserverRoleMenuSet` | Read-mostly view for operators |
| `MaintenanceRoleMenuSet` | View for maintenance staff, typically with common parameters |
| `SpecialistRoleMenuSet` | Full view for specialists and commissioning engineers |
| `IdentificationMenu`, `ParameterMenu`, `ObservationMenu`, `DiagnosisMenu` | The four menu slots inside a role menu set |

**Example: menus and a command button**

```xml
<UserInterface>
  <MenuCollection>
    <Menu id="M_Ident">
      <VariableRef variableId="V_VendorName"/>
      <VariableRef variableId="V_ProductName"/>
      <VariableRef variableId="V_SerialNumber" accessRightRestriction="ro"/>
      <Name textId="TN_M_Ident"/>
    </Menu>

    <Menu id="M_Param">
      <VariableRef variableId="V_SP1" gradient="0.1" offset="0"
                   unitCode="1001" displayFormat="Dec.1"/>
      <VariableRef variableId="V_OutMode"/>
      <RecordItemRef variableId="V_Filter" subindex="1"/>
      <RecordItemRef variableId="V_Filter" subindex="2"/>
      <Name textId="TN_M_Param"/>
    </Menu>

    <Menu id="M_Service">
      <VariableRef variableId="V_SystemCommand">
        <Button buttonValue="130">
          <Description textId="TD_Btn_Factory"/>
          <ActionStartedMessage textId="TI_Btn_FactoryMsg"/>
        </Button>
      </VariableRef>
      <Name textId="TN_M_Service"/>
    </Menu>
  </MenuCollection>

  <ObserverRoleMenuSet>
    <IdentificationMenu menuId="M_Ident"/>
  </ObserverRoleMenuSet>
  <MaintenanceRoleMenuSet>
    <IdentificationMenu menuId="M_Ident"/>
    <ParameterMenu menuId="M_Param"/>
  </MaintenanceRoleMenuSet>
  <SpecialistRoleMenuSet>
    <IdentificationMenu menuId="M_Ident"/>
    <ParameterMenu menuId="M_Param"/>
    <DiagnosisMenu menuId="M_Service"/>
  </SpecialistRoleMenuSet>
</UserInterface>
```

Points to note:

- A `VariableRef` may override presentation (gradient, offset, unit, display format) and may restrict access to a subset of the variable's rights (`accessRightRestriction`).
- A `Button` writes its `buttonValue` to the referenced variable. With `V_SystemCommand`, value 130 (0x82) is Restore Factory Settings, and 128 (0x80) is Device Reset.
- These structures feed downstream mappings. The OPC UA companion specification maps each IODD menu to a FunctionalGroupType object, each menu variable to an OPC UA Variable named by the IODD id, and each IODD button to an OPC UA Method. [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/7.3)

---

### Communication Profile and Test Configuration

The `CommNetworkProfile` element ties the description to the physical and protocol layer.

| Element or attribute | Meaning |
| --- | --- |
| `iolinkRevision`, `compatibleWith` | Protocol revision the Device implements and older revisions it can also serve |
| `PhysicalLayer/@bitrate` | `COM1` (4.8 kbit/s), `COM2` (38.4 kbit/s) or `COM3` (230.4 kbit/s) |
| `PhysicalLayer/@minCycleTime` | Shortest supported cycle, in microseconds (2300 means 2.3 ms) |
| `PhysicalLayer/@sioSupported` | Whether the Device supports Standard IO mode |
| `PhysicalLayer/@mSequenceCapability` | Decimal form of the M-sequence capability octet (ISDU support plus supported M-sequence types) |
| `Connection` | Connector type (for example `M12-4`), product references and per-wire function |
| `Test/Config1..Config3` | Values used by conformance test tools to configure the Device |

```xml
<Connection connectionType="M12-4">
  <ProductRef productId="TS100-A"/>
  <Wire1 function="L+"/>
  <Wire2 function="NC"/>
  <Wire3 function="L-"/>
  <Wire4 function="C/Q"/>
</Connection>
```

Wire-function enumerations and color attributes differ across IODD versions. The XML schema is authoritative.

---

### Localization

All display text lives in `ExternalTextCollection`.

- The `PrimaryLanguage` block (typically English) must define every `textId` used in the file.
- Additional `Language` blocks, embedded or in separate `-<lang>.xml` files, override texts per language. A tool that lacks a translation for a `textId` falls back to the primary language.
- Text identifiers (`TN_...` names, `TD_...` descriptions, `TI_...` general text) are conventions, not requirements. What matters is that each `textId` referenced anywhere resolves in the primary language.
- Because external language files carry a checksum tied to the main file, any change to the main IODD requires regenerating every translation stamp.

---

### Validation and Quality Assurance

#### IODD Checker

The IO-Link Community provides the **IODD Checker**, which validates a file and writes the `Stamp`. Typical checks include:

| Check | Example finding |
| --- | --- |
| XML schema validation | Missing required attribute, wrong element order |
| Referential integrity | `menuId`, `datatypeId` or `textId` that does not resolve |
| Uniqueness | Two variables sharing an Index/Subindex, duplicate `id` values |
| Standard-definition compliance | A standard variable redefined with a different Index |
| Stamp | CRC written for the main file and language files |

[Inference] The exact set of semantic checks depends on the Checker version, so treat it as the minimum gate and add your own tests.

**Example: a lightweight pre-check for common authoring errors**

```python
import sys
import xml.etree.ElementTree as ET

NS = {"i": "http://www.io-link.com/IODD/2010/10"}

def texts(root):
    return {t.get("id") for t in root.iterfind(".//i:PrimaryLanguage/i:Text", NS)}

def lint(root):
    problems, seen = [], {}
    known = texts(root)
    for v in root.iterfind(".//i:VariableCollection/i:Variable", NS):
        key = (v.get("index"), v.get("subindex"))
        if key in seen:
            problems.append(f"duplicate index/subindex {key}: {seen[key]} and {v.get('id')}")
        seen[key] = v.get("id")
    for el in root.iter():
        tid = el.get("textId")
        if tid and tid not in known:
            problems.append(f"missing text for textId '{tid}'")
    return problems

if __name__ == "__main__":
    tree = ET.parse(sys.argv[1])
    for p in lint(tree.getroot()):
        print("WARN:", p)
```

**Output** (for a file that defines two variables at Index 256 and references an undefined text)



```
WARN: duplicate index/subindex ('256', None): V_SP1 and V_SP1_dup
WARN: missing text for textId 'TN_MISSING'
```

#### Device-Side Conformance

A Device conformance test compares the real Device against its IODD. Typical items are the PD length against the description, parameter defaults and ranges, access rights, and the events the Device can raise. A manufacturer declaration then states conformity of the Device, its IODD and its test documents.

---

### Obtaining IODDs: IODDfinder and Vendor Sources

**IODDfinder** is the IO-Link Community's central database of IODDs. Software tools can read the Device's device ID and manufacturer ID right after connection and, if online, download the matching description file from the database automatically. Community members with a manufacturer account can upload their devices' IODDs. [profibus](https://www.profibus.com/newsroom/press-news/ioddfinder-the-smart-solution)

| Source | Strengths | Limitations |
| --- | --- | --- |
| IODDfinder (web or built-in tool lookup) | Cross-vendor, keyed by VendorID and DeviceID | Requires internet access |
| Vendor website | Often adds HTML parameter documentation, manuals and firmware notes | Per-vendor search |
| Master vendor catalogs | Pre-validated bundles for a given Master or PLC tool | May lag behind newest IODD versions |
| Internal repository | Reproducible builds and offline commissioning | Needs governance |

Vendor engineering tools follow the same pattern. For example, Banner's configuration software offers to search IODDFinder for a connected Device's IODD, with manual download as an alternative. [bannerengineering](https://info.bannerengineering.com/cs/groups/public/documents/literature/228876.pdf)

[Unverified] Third-party projects call IODDfinder's web API programmatically. That interface is not a documented public contract, so production systems should not depend on it. Prefer manual or tool-driven download, and store approved IODDs in your own version-controlled repository.

---

### Device Integration Workflows

#### End-to-End Integration Flow

```mermaid
flowchart TD
    A["Device connected to Master port"] --> B["Master reads VendorID and DeviceID from Direct Parameter Page 1"]
    B --> C{"Matches configured expectation?"}
    C -- "No" --> X["Port fault: wrong or unexpected Device"]
    C -- "Yes" --> D["Tool looks up IODD by VendorID and DeviceID"]
    D --> E{"IODD in local catalog?"}
    E -- "No" --> F["Fetch from IODDfinder or vendor site"]
    F --> G["Validate schema and CRC stamp, then import"]
    E -- "Yes" --> G
    G --> H["Map ProcessData layout to controller tags"]
    H --> I["Parameterize through ISDU using Variable definitions"]
    I --> J["Enable Data Storage and commission"]
```

#### IODD-Driven Parameter Write

```mermaid
sequenceDiagram
    participant U as Operator
    participant T as Engineering Tool
    participant I as IODD Interpreter
    participant M as IO-Link Master
    participant D as Device
    U->>T: Edit Switchpoint 1 = 50.0
    T->>I: Resolve Variable V_SP1
    I-->>T: Index 256, UIntegerT 16 bit, range 0 to 1000, rw, gradient 0.1
    T->>T: Convert 50.0 to raw 500 and check range
    T->>M: Write Index 256, Subindex 0, data 01 F4
    M->>D: ISDU write request, segmented over M-sequences
    D-->>M: Positive write response
    M-->>T: Success
    T->>M: Read back Index 256
    M-->>T: 01 F4
```

#### What a Tool Does with Each IODD Section

| IODD section | Integration effect |
| --- | --- |
| `DeviceIdentity` | Matches the connected Device, selects the catalog entry, shows name, icon and picture |
| `Features` | Decides whether to offer block parameterization and Data Storage handling |
| `VariableCollection` | Builds ISDU read/write calls, applies range checks before writing |
| `ProcessDataCollection` | Generates PD tags/structures, decodes PDin, encodes PDout |
| `EventCollection`, `ErrorTypeCollection` | Turns event and error codes into text |
| `UserInterface` | Builds dialogs and role views |
| `CommNetworkProfile` | Checks minimum cycle time and shows wiring |

#### Master and Controller Side

Masters expose Devices through the IO-Link System Management Interface (SMI), for example services for port configuration, port status, `SMI_DeviceRead`, `SMI_DeviceWrite` and PD access. Fieldbus function blocks or web APIs typically wrap them. Masters are usually configured per port with a mode, expected IDs and a validation level:

| Port setting | Meaning |
| --- | --- |
| Mode | Deactivated, digital input, digital output, IO-Link manual (fixed configuration) or IO-Link autostart |
| Expected VendorID and DeviceID | Used by the Master to accept or reject the connected Device |
| Validation level | For example no check, type-compatible, or identical (serial number checked) |
| Cycle time | Master cycle time at or above the Device's minimum |
| Data Storage mode | Backup, restore or off |

The Banner manual notes that a Master port set to manual IO-Link mode connects only Devices whose vendor ID and device ID match the configured values. [bannerengineering](https://info.bannerengineering.com/cs/groups/public/documents/literature/228876.pdf)

#### Controller Integration Patterns

| Environment | Typical pattern (vendor-specific, verify in the tool documentation) |
| --- | --- |
| EtherNet/IP with Rockwell | Studio 5000 Logix Designer treats IO-Link devices as EtherNet/IP devices. IODD files can be downloaded and registered, each Device gets its own add-on profile, and each Device gets its own controller tags. |
| PROFINET | The Master is imported through a GSDML file, and Device parameters and PD mapping are handled by a vendor IO-Link configuration tool that imports IODDs |
| EtherCAT and others | The Master appears through its own device description file, and IODDs are imported into the Master vendor's configuration tool |
| OPC UA | The OPC UA IO-Link companion specification defines an IOLinkDeviceType for generic Device information and creates a subtype when the server has an IODD for the Device. |
| Master web UI or REST/JSON | Upload the IODD once, and the UI or API resolves parameter names and PD fields |

#### Mapping Process Data into Controller Memory

- IO-Link PD is big-endian and bit offsets count from the LSB of the record. Big-endian controllers can typically overlay a structure directly. Little-endian controllers need a byte-swap of multi-octet fields, which some Masters or gateways offer as a port option.
- Derive offsets from the IODD instead of hand-typing them. A generated data structure stays correct when the IODD version changes.
- Decode the PD-valid flag or the Master's port qualifier before using PDin, and provide safe substitute values in control logic when it is invalid.

---

### Parameterization, Data Storage and Device Replacement

- **Read on demand, write with validation.** The IODD `ValueRange`, `SingleValue` and access rights let a tool reject invalid writes before they reach the Device, which avoids error responses such as 0x8030 (value out of range).
- **Block parameterization.** When `Features/@blockParameter` is true, the tool brackets multi-parameter changes with the System Command pair for download start and end, so the Device applies a consistent set.
- **Data Storage.** When `Features/@dataStorage` is true, the Master can back up and restore the Device's parameters. `excludedFromDataStorage` keeps volatile or per-unit values out of the backup.
- **Replacement scenario.** A replacement Device matching the configured VendorID and DeviceID is restored automatically only if it uses compatible parameters. Confirm that the replacement's IODD and firmware describe the same parameter layout.

Parameter uploads scale with the number of ISDU transfers. If a full IODD-driven read touches $N_{param}$ objects, each taking roughly $T_{ISDU}$:

$$T_{upload} \approx N_{param}\cdot T_{ISDU}$$

**Example**

With 40 parameters at about 32 ms per transfer, $T_{upload} \approx 40 \times 32\,ms \approx 1.3\,s$. [Inference] This is an estimate. Real times depend on cycle time, M-sequence type, Device processing time and Master scheduling.

---

### Authoring an IODD (Device Vendor Perspective)

1. **Fix the interface first.** Decide PD layout, parameter Indices, defaults, ranges and events. Reserve Index ranges for vendor parameters and use the standard variables for identity and status.
2. **Choose identity.** Obtain a VendorID through IO-Link Community membership, assign a DeviceID per Device type, and define one `DeviceVariant` per product ID.
3. **Write the XML** by hand or with an IODD editor. Reuse data types through `DatatypeCollection`, and reference standard variables instead of redefining them.
4. **Design the UI.** Put identification, parameters, observation and diagnosis into role menus. Add buttons only for commands that are safe to trigger from a tool.
5. **Provide texts.** Complete the primary-language texts, then add translations.
6. **Run the IODD Checker** to validate and stamp the file.
7. **Test against real hardware and interpreter tools**, including the declared PD length, defaults and ranges.
8. **Publish** through the IODDfinder manufacturer account and on the vendor site.

**Versioning practices**

- Increment `DocumentInfo/@version` and `releaseDate` for every republication.
- Keep Index/Subindex meanings stable across releases. If PD layout or parameter semantics change incompatibly, use a new DeviceID so tools and PLC projects cannot silently mix the two.
- Publish the IODD version in the release notes of the matching firmware.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Tool cannot find an IODD | Wrong VendorID/DeviceID (decimal vs. hex confusion), IODD not published for that revision | Re-read IDs from Page 1, search IODDfinder and the vendor site by both IDs |
| IODD rejected on import | Manual edit invalidated the CRC stamp, or schema version unsupported by the tool | Re-run the IODD Checker, use a tool that supports the file's schema version |
| Parameters show wrong values | Index entered in hex where the IODD uses decimal, or scaling not applied | Compare `index` with the Device manual, check gradient and offset in the menu reference |
| PD decodes to garbage | Wrong IODD version, PD layout switched by a mode parameter, endianness or offset error | Compare the IODD PD length with the announced length, evaluate `Condition` elements, check byte order |
| Names appear as raw IDs | Missing `textId` in the primary language | Add the text or load a corrected IODD |
| Write returns access denied | Device Access Lock active, or the variable is `ro` in the IODD | Check Device Access Locks and the variable's `accessRights` |
| Parameter change rejected at end of download | Interdependent parameters inconsistent | Adjust the whole set before the download-end step |
| Replacement Device behaves differently | Same DeviceID but different firmware or variant, or a different IODD version | Compare IODD versions and `productId` and keep the approved IODD pinned |
| Old parameter dialog after IODD update | Tool caches multiple versions | Remove superseded IODDs from the catalog or select the intended version explicitly |
| Data Storage keeps re-uploading | Volatile variables included in the backup | Set `excludedFromDataStorage="true"` for counters and live values |

---

### Security and Robustness Considerations

- Treat downloaded IODD archives as untrusted input. Extract ZIP files with path validation to avoid writing outside the target folder.
- Parse XML with external entity resolution and network access disabled (for example, a hardened parser configuration), and validate against the schema.
- The CRC stamp detects modification. It does not prove who created the file. [Inference] For regulated environments, add controls such as hashes recorded from a trusted source, signed internal repositories and review of changes.
- A malicious or faulty IODD can misdescribe ranges or buttons. Restrict destructive commands (such as factory reset) to specialist roles in your own tooling policy, and verify unfamiliar IODDs before use.

---

### Best Practices

- Keep a version-controlled IODD repository with the file, its hash, the source URL and the approval date. Commission from this repository, not from live downloads.
- Pin the IODD version in the project documentation alongside the Device firmware version.
- Generate PLC data structures from the IODD and regenerate them whenever the IODD or firmware changes.
- Use the validation level that matches the operational intent. Use type-compatible checking for interchangeable Devices, and identical checking when exact identity matters.
- Test replacement scenarios (Data Storage restore with a spare Device) before going live.
- Prefer event-driven diagnostics via the IODD's event texts, and use the standard Device Status variable for lightweight health polling.
- Verify at least once with the real Device that the IODD's PD length, defaults and access rights match reality.

---

**Key Points**

- The IODD is an XML description keyed by VendorID and DeviceID. It supplies names, types, ranges, units, PD layout, event texts, menus, images and wiring, none of which the Device transmits.
- The main structure is `DeviceIdentity`, `DeviceFunction` (variables, datatypes, PD, events, UI), `CommNetworkProfile`, `ExternalTextCollection` and a CRC `Stamp`.
- IODD indices, event codes and error codes are written in decimal, while manuals and Masters often show hexadecimal.
- Process Data is described as a `RecordT` with `subindex` and `bitOffset` (offset 0 = LSB of the record). Scaling and units are attached through the `UserInterface`.
- Standard variables, events, errors and units come from shared Standard Definitions files and are referenced, not redefined.
- Any manual edit invalidates the CRC stamp, so re-run the IODD Checker. Translations depend on the main file's stamp.
- Integration means matching IDs, loading the correct IODD version, mapping PD to controller tags, parameterizing through ISDU and enabling Data Storage.
- Manage IODDs like software artifacts: version them, pin them to firmware and treat downloads as untrusted input.

**Conclusion**

The IODD turns an IO-Link Device from a set of anonymous Index/Subindex objects and bit fields into a self-documenting, tool-consumable component. Understanding its structure, its version and stamping rules, and how tools use each section lets you integrate Devices predictably, avoid mismatches between firmware and description, generate correct controller data structures and author reliable IODDs of your own.

**Related Topics**

- IO-Link Master architecture and port configuration (SMI services, validation levels)
- IO-Link Data Storage and Device replacement workflows
- IO-Link Process Data, Parameter Data, Service Data and Event Data encodings
- IO-Link Smart Sensor Profile and Common Profile IODD requirements
- OPC UA companion specification for IO-Link (IODD-to-information-model mapping)
- IO-Link Wireless and IO-Link Safety device descriptions
- IODD Checker usage, IODDfinder publishing and manufacturer declarations
- Fieldbus integration of IO-Link Masters (PROFINET, EtherNet/IP, EtherCAT)
- IODD version management and change control in commissioning projects