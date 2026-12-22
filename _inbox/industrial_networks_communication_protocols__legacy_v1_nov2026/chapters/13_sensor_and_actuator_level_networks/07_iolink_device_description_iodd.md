## IO-Link Device Description IODD

The IO-Link Device Description (IODD) is the standardized, machine-readable XML description of an IO-Link Device. It tells an engineering tool, a PLC integration package, or an IO-Link Master configuration interface everything it needs to know about a Device without any proprietary software from the manufacturer.

**IO-Link refresher:** IO-Link (standardized as IEC 61131-9, Single-drop digital communication interface for small sensors and actuators, SDCI) is a point-to-point serial link between one Master port and one Device. It carries cyclic Process Data, acyclic On-request Data (accessed with ISDU, the Indexed Service Data Unit protocol), and Events. The protocol defines *how* data moves. The IODD defines *what* the data means.

---

### Purpose and Role

An IO-Link Device only exposes raw indexes, bit fields, and octets. The IODD adds the semantics:

- **Identification:** vendor, device, product variants, logos, and pictures.
- **Communication capabilities:** supported bit rate, minimum cycle time, M-sequence capability, wiring.
- **Parameters:** index, subindex, data type, range, default value, access rights, and descriptive text.
- **Process Data layout:** bit-exact mapping of cyclic input and output data into named values.
- **Diagnostics:** Events and Error Types the Device can report.
- **User interface structure:** how a tool should group parameters into menus for different user roles.
- **Localization:** all human-readable text, in multiple languages.

| Task | What the IODD provides |
| --- | --- |
| Parameterization | Parameter list with limits, defaults, and enumerations |
| PLC programming | Process Data bit mapping used to generate tags or data structures |
| Diagnostics | Event code to text translation |
| Device replacement | Data Storage-related attributes (e.g., exclusion flags) |
| Asset management | Vendor, product, and variant identity |

**Key Points**

- The IODD is a configuration-time artifact. The Device never transmits it, and a Master normally does not need it for cyclic operation.
- One IODD is valid for one `vendorId` and `deviceId` pair and may describe several product variants.
- The IODD must match the Device firmware's actual indexes and bit layouts. A mismatch produces wrong values or ISDU errors.

---

### Position in the IO-Link Architecture

The IODD sits on the engineering side. The tool uses the identity the Device reports (Vendor ID and Device ID) to find the matching IODD.

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool
    participant REPO as IODD Repository
    participant M as IO-Link Master
    participant D as IO-Link Device
    ENG->>M: Request port identification
    M->>D: Read Direct Parameter Page 1
    D-->>M: VendorID and DeviceID
    M-->>ENG: Port status with VendorID and DeviceID
    ENG->>REPO: Look up IODD by VendorID and DeviceID
    REPO-->>ENG: IODD package
    ENG->>ENG: Parse IODD and build parameter UI and Process Data map
    ENG->>M: Write parameter (ISDU Write, index 64)
    M->>D: ISDU Write Request
    D-->>M: ISDU Write Response
    M-->>ENG: Result
```

**Identity matching.** Direct Parameter Page 1 (index 0x0000 in the Device's Direct Parameter address space) holds 16 octets:

| Octet | Content |
| --- | --- |
| 0 | Master Command (reserved for Master use) |
| 1 | MasterCycleTime |
| 2 | MinCycleTime |
| 3 | M-sequenceCapability |
| 4 | RevisionID (IO-Link protocol revision) |
| 5 | ProcessDataIn |
| 6 | ProcessDataOut |
| 7–8 | VendorID (2 octets, assigned by the IO-Link Community) |
| 9–11 | DeviceID (3 octets, assigned by the vendor) |
| 12–13 | FunctionID (reserved) |
| 14 | Reserved |
| 15 | SystemCommand |

Tools match on VendorID (16 bits) and DeviceID (24 bits). A wrong ID in the IODD means the tool cannot associate the file with the Device.

---

### Standards, Versions, and File Conventions

- **Schema-based:** the IODD is an XML 1.0 document (UTF-8) validated against XML Schema (XSD) files published by the IO-Link Community.
- **ISO 15745 profile structure:** the IODD follows the ISO 15745-1 profile layout (a `ProfileHeader` plus a `ProfileBody`) and identifies itself with `ProfileTechnology = IODD`.
- **Versions:** IODD 1.0.1 describes IO-Link V1.0 Devices. The IODD 1.1 family describes IO-Link V1.1 Devices and is the form in common use. [Unverified: the exact maintenance numbering (1.1.x) and release dates; check the IO-Link Community download area for the current specification.]
- **Namespace (IODD 1.1 family):** `http://www.io-link.com/IODD/2010/10`.
- **Supporting files** defined by the specification include a main schema (`IODD1.1.xsd`), schema files for primitives and data types, and XML files with standard definitions (standard variables, events, error types) and standard units. [Exact file names may vary by version.]
- **File naming convention:** `<Vendor>-<DeviceName>-<yyyymmdd>-IODD<version>.xml`, for example `ExampleSensors-ES-IND-M12-20240315-IODD1.1.xml`.

---

### IODD Package Structure

An IODD is distributed as a ZIP archive containing one XML file and its image files.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="iodd-t1">
<title id="iodd-t1">IODD Package Structure (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IODD Package Structure (svg_diagram)</text>
<rect x="30" y="55" width="230" height="370" rx="8" fill="#eef3fb" stroke="#333333" />
<text x="145" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IODD package (ZIP)</text>
<rect x="45" y="100" width="200" height="60" rx="5" fill="#ffffff" stroke="#333333" />
<text x="145" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor-Device-yyyymmdd-</text>
<text x="145" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IODD1.1.xml</text>
<rect x="45" y="185" width="200" height="40" rx="5" fill="#ffffff" stroke="#333333" />
<text x="145" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor-logo.png</text>
<rect x="45" y="240" width="200" height="40" rx="5" fill="#ffffff" stroke="#333333" />
<text x="145" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor-Device-icon.png</text>
<rect x="45" y="295" width="200" height="40" rx="5" fill="#ffffff" stroke="#333333" />
<text x="145" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vendor-Device-pic.png</text>
<text x="145" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Images are referenced by file name</text>
<text x="145" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">from DeviceIdentity</text>
<line x1="245" y1="130" x2="288" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="290" y="55" width="450" height="370" rx="8" fill="#fdf6e8" stroke="#333333" />
<text x="305" y="78" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IODevice (root element)</text>
<rect x="305" y="90" width="420" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="320" y="110" font-family="Arial, sans-serif" font-size="12" fill="#111111">DocumentInfo (version, releaseDate, copyright)</text>
<rect x="305" y="128" width="420" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="320" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">ProfileHeader (ISO 15745 profile identification)</text>
<rect x="305" y="166" width="420" height="142" rx="4" fill="#f0f7ee" stroke="#333333" />
<text x="320" y="184" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">ProfileBody</text>
<rect x="320" y="192" width="190" height="36" rx="4" fill="#ffffff" stroke="#333333" />
<text x="335" y="214" font-family="Arial, sans-serif" font-size="12" fill="#111111">DeviceIdentity</text>
<rect x="520" y="192" width="190" height="110" rx="4" fill="#ffffff" stroke="#333333" />
<text x="535" y="208" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">DeviceFunction</text>
<text x="535" y="224" font-family="Arial, sans-serif" font-size="10" fill="#111111">Features</text>
<text x="535" y="236" font-family="Arial, sans-serif" font-size="10" fill="#111111">DatatypeCollection</text>
<text x="535" y="248" font-family="Arial, sans-serif" font-size="10" fill="#111111">VariableCollection</text>
<text x="535" y="260" font-family="Arial, sans-serif" font-size="10" fill="#111111">ProcessDataCollection</text>
<text x="535" y="272" font-family="Arial, sans-serif" font-size="10" fill="#111111">ErrorTypeCollection</text>
<text x="535" y="284" font-family="Arial, sans-serif" font-size="10" fill="#111111">EventCollection</text>
<text x="535" y="296" font-family="Arial, sans-serif" font-size="10" fill="#111111">UserInterface</text>
<rect x="305" y="316" width="420" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="320" y="336" font-family="Arial, sans-serif" font-size="12" fill="#111111">CommNetworkProfile (physical layer, wiring, test)</text>
<rect x="305" y="352" width="420" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="320" y="372" font-family="Arial, sans-serif" font-size="12" fill="#111111">ExternalTextCollection (PrimaryLanguage plus Language)</text>
<rect x="305" y="388" width="420" height="28" rx="4" fill="#ffffff" stroke="#333333" />
<text x="320" y="407" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stamp (CRC and checker information)</text>
</svg>

---

### XML Document Anatomy

| Element | Purpose |
| --- | --- |
| `DocumentInfo` | IODD document version, release date, copyright |
| `ProfileHeader` | ISO 15745 profile identification (profile name, revision, source, class, technology = IODD) |
| `ProfileBody/DeviceIdentity` | `vendorId`, `deviceId`, vendor and device names, URLs, logo, product variants |
| `ProfileBody/DeviceFunction` | Everything functional: features, data types, parameters, Process Data, errors, Events, menus |
| `CommNetworkProfile` | IO-Link revision, physical layer capabilities, wiring, test configurations |
| `ExternalTextCollection` | All localized strings, keyed by `textId` |
| `Stamp` | CRC and checker tool information added after validation |

**Text indirection.** Nearly all names and descriptions are not written inline. They use `textId` attributes that point into `ExternalTextCollection`. Adding a language means adding a `Language` element with the same `textId` set, without touching the functional structure.

---

### Device Identity

```xml
<DeviceIdentity vendorId="9999" deviceId="1001">
  <VendorName value="Example Sensors GmbH"/>
  <VendorText textId="TI_VendorText"/>
  <VendorUrl value="www.example.com"/>
  <VendorLogo name="ExampleSensors-logo.png"/>
  <DeviceName textId="TN_DeviceName"/>
  <DeviceFamily textId="TN_DeviceFamily"/>
  <DeviceVariantCollection>
    <DeviceVariant productId="ES-IND-M12"
                   deviceSymbol="ExampleSensors-ES-IND-M12-pic.png"
                   deviceIcon="ExampleSensors-ES-IND-M12-icon.png">
      <Name textId="TN_Variant"/>
      <Description textId="TD_Variant"/>
    </DeviceVariant>
  </DeviceVariantCollection>
</DeviceIdentity>
```

- `vendorId` is a 16-bit value assigned by the IO-Link Community. `deviceId` is a 24-bit value the vendor allocates.
- A `DeviceVariant` corresponds to an orderable product. Its `productId` matches the Device's `ProductID` variable (index 19). Several variants can share one IODD when they have the same parameter and Process Data structure.

---

### Communication Profile

The `CommNetworkProfile` summarizes the Device's physical-layer behavior.

```xml
<CommNetworkProfile xsi:type="IOLinkCommNetworkProfileT" iolinkRevision="V1.1">
  <TransportLayers>
    <PhysicalLayer bitrate="COM2" minCycleTime="2300"
                   sioSupported="true" mSequenceCapability="35">
      <Connection xsi:type="M12-4ConnectionT">
        <ProductRef productId="ES-IND-M12"/>
        <Wire1 color="BN" function="L+"/>
        <Wire2 color="WH" function="NC"/>
        <Wire3 color="BU" function="L-"/>
        <Wire4 color="BK" function="C/Q"/>
      </Connection>
    </PhysicalLayer>
  </TransportLayers>
</CommNetworkProfile>
```

[Attribute and child-element sets vary by IODD version. Validate against the XSD for the version you target.]

#### Bit Rates

| Mode | Baud rate | Bit time $T_{BIT}$ |
| --- | --- | --- |
| COM1 | 4.8 kbit/s | ≈ 208.3 µs |
| COM2 | 38.4 kbit/s | ≈ 26.04 µs |
| COM3 | 230.4 kbit/s | ≈ 4.34 µs |

The IODD `bitrate` attribute states the single rate the Device supports (COM1, COM2, or COM3). The Master adapts to it during startup.

#### Minimum Cycle Time

In the IODD, `minCycleTime` is given in microseconds ("2300" = 2.3 ms). On the wire, the Device reports it in the `MinCycleTime` octet of Direct Parameter Page 1 as a time base and multiplier:

| Bits 7–6 (time base) | Base $T_{base}$ | Offset $T_{offset}$ |
| --- | --- | --- |
| 00 | 0.1 ms | 0 ms |
| 01 | 0.4 ms | 6.4 ms |
| 10 | 1.6 ms | 32 ms |
| 11 | Reserved | Reserved |

Bits 5–0 form the multiplier $m$ (0–63):

$$T_{cycle} = T_{offset} + m \cdot T_{base}$$

For 2.3 ms: $m = 23$ with base 00, so the octet is `0b00010111` = `0x17`.

#### Lower-Bound Message Time

Each UART frame is 11 bits (start, 8 data, even parity, stop):

$$T_{frame} = 11 \cdot T_{BIT}$$

As an approximation, assume a Master message of 3 octets and a Device response of 4 octets on COM3. This ignores the Device response delay and the Master idle time:

$$T_{msg} \approx \frac{(3 + 4) \cdot 11}{230400\,\text{Hz}} \approx 334\,\mu\text{s}$$

The `minCycleTime` a Device declares must be at least this large plus the Device's internal processing and response delays. The real value is Device-specific.

#### M-sequence Capability Octet

| Bit(s) | Meaning |
| --- | --- |
| 0 | ISDU supported |
| 1–3 | M-sequence code supported in OPERATE |
| 4–5 | M-sequence code supported in PREOPERATE |
| 6–7 | Reserved |

The example value 35 (`0b00100011`) has bit 0 set, so ISDU is supported. The M-sequence type meaning of the code fields is defined in the IO-Link specification.

---

### Device Function

#### Features

```xml
<Features blockParameter="true" dataStorage="true" profileCharacteristic="0">
  <SupportedAccessLocks parameterAccess="false"
                        dataStorage="true"
                        localParameterization="false"
                        localUserInterface="false"/>
</Features>
```

- `blockParameter`: the Device supports block parameter transfer through System Commands (ParamDownloadStart, ParamDownloadStore, and so on).
- `dataStorage`: the Device supports Device Data Storage (parameter backup on the Master for automatic replacement). In IO-Link V1.1, the stored Device data is limited to 2048 octets. [Verify against the current specification.]
- `profileCharacteristic`: identifies supported common profiles.
- `SupportedAccessLocks`: which locks of the Device Access Locks parameter (index 12) are implemented.

#### Data Types

The IODD supports these data types:

| IODD type | Description | Notes |
| --- | --- | --- |
| `BooleanT` | 1 bit |  |
| `UIntegerT` | Unsigned integer | `bitLength` 1–64 |
| `IntegerT` | Signed integer | `bitLength` 2–64 |
| `Float32T` | IEEE 754 single precision | 32 bits |
| `StringT` | Character string | `fixedLength`, encoding US-ASCII or UTF-8 |
| `OctetStringT` | Raw octets | `fixedLength` |
| `TimeT` | Time stamp |  |
| `TimeSpanT` | Time span |  |
| `RecordT` | Structure of named items | Items have `subindex` and `bitOffset` |
| `ArrayT` | Homogeneous array | `count`, element `SimpleDatatype` |

Constraints and named values are added with:

- `ValueRange` (`lowerValue`, `upperValue`) for numeric limits.
- `SingleValue` (`value` plus a `Name`) for enumerations.

#### Variables (Parameters)

Each `Variable` maps to an ISDU index:

```xml
<VariableCollection>
  <StdVariableRef id="V_VendorName"/>
  <StdVariableRef id="V_ProductName"/>
  <StdVariableRef id="V_ProductID"/>
  <StdVariableRef id="V_SerialNumber"/>
  <StdVariableRef id="V_FirmwareRevision"/>
  <StdVariableRef id="V_ApplicationSpecificTag" defaultValue="***"/>
  <StdVariableRef id="V_SystemCommand">
    <StdSingleValueRef value="130"/>
  </StdVariableRef>
  <StdVariableRef id="V_DeviceStatus"/>
  <StdVariableRef id="V_DetailedDeviceStatus"/>

  <Variable id="V_SP1" index="64" accessRights="rw" defaultValue="500">
    <Datatype xsi:type="UIntegerT" bitLength="16">
      <ValueRange lowerValue="10" upperValue="2000"/>
    </Datatype>
    <Name textId="TN_SP1"/>
    <Description textId="TD_SP1"/>
  </Variable>

  <Variable id="V_OutLogic" index="66" accessRights="rw" defaultValue="0">
    <Datatype xsi:type="UIntegerT" bitLength="8">
      <SingleValue value="0"><Name textId="TN_NO"/></SingleValue>
      <SingleValue value="1"><Name textId="TN_NC"/></SingleValue>
    </Datatype>
    <Name textId="TN_OutLogic"/>
  </Variable>

  <Variable id="V_OperatingHours" index="67" accessRights="ro"
            dynamic="true" excludedFromDataStorage="true">
    <Datatype xsi:type="UIntegerT" bitLength="32"/>
    <Name textId="TN_OpHours"/>
  </Variable>
</VariableCollection>
```

Important attributes:

- `index` and optional `subindex`: the ISDU address.
- `accessRights`: `ro`, `wo`, or `rw`.
- `dynamic="true"`: the value can change without a write (counters, measurements), so a tool should not cache it.
- `excludedFromDataStorage="true"`: omitted from the Device Data Storage backup, as for counters.
- `modifiesOtherVariables`: a write may change other parameters, so a tool should reread them.

**Standard variables.** Variables defined in the IO-Link specification are referenced with `StdVariableRef` instead of being redefined:

| Index (dec) | Standard variable |
| --- | --- |
| 2 | `V_SystemCommand` |
| 3 | `V_DataStorageIndex` |
| 12 | `V_DeviceAccessLocks` |
| 13 | `V_ProfileCharacteristic` |
| 14 / 15 | `V_PDInputDescriptor` / `V_PDOutputDescriptor` |
| 16 | `V_VendorName` |
| 17 | `V_VendorText` |
| 18 | `V_ProductName` |
| 19 | `V_ProductID` |
| 20 | `V_ProductText` |
| 21 | `V_SerialNumber` |
| 22 | `V_HardwareRevision` |
| 23 | `V_FirmwareRevision` |
| 24 | `V_ApplicationSpecificTag` |
| 25 | `V_FunctionTag` |
| 26 | `V_LocationTag` |
| 32 | `V_ErrorCount` |
| 36 | `V_DeviceStatus` |
| 37 | `V_DetailedDeviceStatus` |
| 40 / 41 | `V_ProcessDataInput` / `V_ProcessDataOutput` |
| 48 | `V_OffsetTime` |

Device-specific parameters typically start at index 64. [Index range boundaries are defined by the IO-Link specification and vary by protocol revision.]

**Standard System Commands** (IO-Link V1.1) include `0x80` Device Reset, `0x81` Application Reset, `0x82` Restore Factory Settings, and `0x83` Back-to-Box. The IODD declares which of them the Device supports. [Verify command codes against the current specification.]

#### Process Data

```xml
<ProcessDataCollection>
  <ProcessData id="P_ProcessData">
    <ProcessDataIn id="PI_Main" bitLength="16">
      <Datatype xsi:type="RecordT" bitLength="16" subindexAccessSupported="false">
        <RecordItem subindex="1" bitOffset="0">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_PD_Out1"/>
        </RecordItem>
        <RecordItem subindex="2" bitOffset="1">
          <SimpleDatatype xsi:type="BooleanT"/>
          <Name textId="TN_PD_Out2"/>
        </RecordItem>
        <RecordItem subindex="3" bitOffset="2">
          <SimpleDatatype xsi:type="UIntegerT" bitLength="14"/>
          <Name textId="TN_PD_Distance"/>
        </RecordItem>
      </Datatype>
      <Name textId="TN_PDIn"/>
    </ProcessDataIn>
  </ProcessData>
</ProcessDataCollection>
```

- `bitOffset` counts from bit 0 (least significant bit) of the Process Data block. Here 14 bits at offset 2 occupy bits 15 to 2.
- A Device may declare several `ProcessData` entries, each guarded by a `Condition` on a parameter value (for example, a device mode). This supports Devices that change their Process Data layout at runtime.
- Process Data is up to 32 octets in each direction.

**Scaling.** Menus and Process Data references use `gradient` and `offset` to convert raw values to engineering units:

$$v_{phys} = g \cdot v_{raw} + o$$

**Example decode.** Raw PDin = `0x1F41` (binary `0001 1111 0100 0001`), gradient $g = 0.1$ mm, offset $o = 0$:

- Bit 0 = 1, so Out1 is active.
- Bit 1 = 0, so Out2 is inactive.
- Distance raw = `0x1F41 >> 2` = 2000, so $v_{phys} = 0.1 \cdot 2000 = 200.0$ mm.

#### Events and Error Types

```xml
<ErrorTypeCollection>
  <StdErrorTypeRef code="128" additionalCode="17"/>
  <StdErrorTypeRef code="128" additionalCode="48"/>
</ErrorTypeCollection>

<EventCollection>
  <StdEventRef code="16912"/>
  <Event code="20480">
    <Name textId="TN_Event_Contamination"/>
    <Description textId="TD_Event_Contamination"/>
  </Event>
</EventCollection>
```

- `StdErrorTypeRef` declares the ISDU error codes the Device may return. Here `0x80/0x11` (decimal 128/17) is *Index not available* and `0x80/0x30` (128/48) is *Parameter value out of range*.
- `StdEventRef` references standard Events. Code 16912 (`0x4210`) is *Device temperature over-run*.
- `Event` defines vendor-specific Event codes with text. When the Device raises an Event, a tool uses the code to look up the localized message.
- [Standard code assignments are defined in the IO-Link specification. Verify before use.]

#### User Interface Menus

Menus control how a tool organizes parameters for three user roles:

| Role | Menu set element | Typical menus |
| --- | --- | --- |
| Observer | `ObserverRoleMenuSet` | Identification, Observation |
| Maintenance | `MaintenanceRoleMenuSet` | Identification, Parameter, Observation, Diagnosis |
| Specialist | `SpecialistRoleMenuSet` | All of the above, with fuller access |

```xml
<UserInterface>
  <MenuCollection>
    <Menu id="M_Parameter">
      <Name textId="TN_M_Parameter"/>
      <VariableRef variableId="V_SP1"/>
      <VariableRef variableId="V_OutLogic"/>
    </Menu>
    <Menu id="M_Observation">
      <Name textId="TN_M_Observation"/>
      <RecordItemRef variableId="V_ProcessDataInput" subindex="3"
                     gradient="0.1" offset="0" unitCode="1013" displayFormat="Dec.1"/>
    </Menu>
  </MenuCollection>
  <MaintenanceRoleMenuSet>
    <ParameterMenu menuId="M_Parameter"/>
    <ObservationMenu menuId="M_Observation"/>
  </MaintenanceRoleMenuSet>
</UserInterface>
```

The `unitCode` value above is illustrative. Look up the correct code in the standard unit definitions file shipped with the IODD schemas.

#### Text Localization

```xml
<ExternalTextCollection>
  <PrimaryLanguage xml:lang="en">
    <Text id="TN_DeviceName" value="ES-IND-M12 Inductive Distance Sensor"/>
    <Text id="TN_SP1" value="Switching point 1"/>
    <Text id="TD_SP1" value="Distance at which output 1 switches"/>
  </PrimaryLanguage>
  <Language xml:lang="de">
    <Text id="TN_DeviceName" value="ES-IND-M12 Induktiver Abstandssensor"/>
    <Text id="TN_SP1" value="Schaltpunkt 1"/>
    <Text id="TD_SP1" value="Abstand, bei dem Ausgang 1 schaltet"/>
  </Language>
</ExternalTextCollection>
```

`PrimaryLanguage` (English) is mandatory and acts as the fallback when a translation is missing.

---

### Complete Annotated Example

**Example**

A condensed but structurally complete IODD for a fictional inductive distance sensor:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
          xmlns="http://www.io-link.com/IODD/2010/10"
          xsi:schemaLocation="http://www.io-link.com/IODD/2010/10 IODD1.1.xsd">

  <DocumentInfo version="V1.00" releaseDate="2024-03-15"
                copyright="Example Sensors GmbH"/>

  <ProfileHeader>
    <ProfileIdentification>IO Device Profile</ProfileIdentification>
    <ProfileRevision>1.00</ProfileRevision>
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
    <DeviceIdentity vendorId="9999" deviceId="1001">
      <VendorName value="Example Sensors GmbH"/>
      <VendorText textId="TI_VendorText"/>
      <VendorUrl value="www.example.com"/>
      <VendorLogo name="ExampleSensors-logo.png"/>
      <DeviceName textId="TN_DeviceName"/>
      <DeviceFamily textId="TN_DeviceFamily"/>
      <DeviceVariantCollection>
        <DeviceVariant productId="ES-IND-M12"
                       deviceSymbol="ExampleSensors-ES-IND-M12-pic.png"
                       deviceIcon="ExampleSensors-ES-IND-M12-icon.png">
          <Name textId="TN_Variant"/>
          <Description textId="TD_Variant"/>
        </DeviceVariant>
      </DeviceVariantCollection>
    </DeviceIdentity>

    <DeviceFunction>
      <Features blockParameter="true" dataStorage="true" profileCharacteristic="0">
        <SupportedAccessLocks parameterAccess="false" dataStorage="true"
                              localParameterization="false" localUserInterface="false"/>
      </Features>

      <VariableCollection>
        <StdVariableRef id="V_VendorName"/>
        <StdVariableRef id="V_ProductName"/>
        <StdVariableRef id="V_ProductID"/>
        <StdVariableRef id="V_SerialNumber"/>
        <StdVariableRef id="V_FirmwareRevision"/>
        <StdVariableRef id="V_ApplicationSpecificTag" defaultValue="***"/>
        <StdVariableRef id="V_SystemCommand">
          <StdSingleValueRef value="130"/>
        </StdVariableRef>
        <Variable id="V_SP1" index="64" accessRights="rw" defaultValue="500">
          <Datatype xsi:type="UIntegerT" bitLength="16">
            <ValueRange lowerValue="10" upperValue="2000"/>
          </Datatype>
          <Name textId="TN_SP1"/>
          <Description textId="TD_SP1"/>
        </Variable>
      </VariableCollection>

      <ProcessDataCollection>
        <ProcessData id="P_ProcessData">
          <ProcessDataIn id="PI_Main" bitLength="16">
            <Datatype xsi:type="RecordT" bitLength="16" subindexAccessSupported="false">
              <RecordItem subindex="1" bitOffset="0">
                <SimpleDatatype xsi:type="BooleanT"/>
                <Name textId="TN_PD_Out1"/>
              </RecordItem>
              <RecordItem subindex="3" bitOffset="2">
                <SimpleDatatype xsi:type="UIntegerT" bitLength="14"/>
                <Name textId="TN_PD_Distance"/>
              </RecordItem>
            </Datatype>
            <Name textId="TN_PDIn"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>

      <ErrorTypeCollection>
        <StdErrorTypeRef code="128" additionalCode="17"/>
        <StdErrorTypeRef code="128" additionalCode="48"/>
      </ErrorTypeCollection>

      <EventCollection>
        <StdEventRef code="16912"/>
      </EventCollection>

      <UserInterface>
        <MenuCollection>
          <Menu id="M_Parameter">
            <Name textId="TN_M_Parameter"/>
            <VariableRef variableId="V_SP1"/>
          </Menu>
        </MenuCollection>
        <MaintenanceRoleMenuSet>
          <ParameterMenu menuId="M_Parameter"/>
        </MaintenanceRoleMenuSet>
      </UserInterface>
    </DeviceFunction>
  </ProfileBody>

  <CommNetworkProfile xsi:type="IOLinkCommNetworkProfileT" iolinkRevision="V1.1">
    <TransportLayers>
      <PhysicalLayer bitrate="COM2" minCycleTime="2300"
                     sioSupported="true" mSequenceCapability="35"/>
    </TransportLayers>
  </CommNetworkProfile>

  <ExternalTextCollection>
    <PrimaryLanguage xml:lang="en">
      <Text id="TI_VendorText" value="Inductive sensors for industrial automation"/>
      <Text id="TN_DeviceName" value="ES-IND-M12"/>
      <Text id="TN_DeviceFamily" value="ES-IND Series"/>
      <Text id="TN_Variant" value="ES-IND-M12 PNP"/>
      <Text id="TD_Variant" value="M12 inductive distance sensor, IO-Link"/>
      <Text id="TN_SP1" value="Switching point 1"/>
      <Text id="TD_SP1" value="Distance at which output 1 switches (0.1 mm steps)"/>
      <Text id="TN_PD_Out1" value="Output 1"/>
      <Text id="TN_PD_Distance" value="Distance"/>
      <Text id="TN_PDIn" value="Process Data In"/>
      <Text id="TN_M_Parameter" value="Parameter"/>
    </PrimaryLanguage>
  </ExternalTextCollection>
</IODevice>
```

This file is a structural illustration. A production IODD must pass the official XSD and checker, and its content must match the real Device firmware.

---

### Parsing an IODD Programmatically

Many integration tools generate PLC tags from the IODD. This Python script lists the parameters and the Process Data mapping.

```python
import xml.etree.ElementTree as ET

NS = {"io": "http://www.io-link.com/IODD/2010/10"}
XSI_TYPE = "{http://www.w3.org/2001/XMLSchema-instance}type"

root = ET.parse("ExampleSensors-ES-IND-M12-20240315-IODD1.1.xml").getroot()

# Build textId -> English text lookup
texts = {
    t.get("id"): t.get("value")
    for t in root.findall("./io:ExternalTextCollection/io:PrimaryLanguage/io:Text", NS)
}

print("Parameters:")
for v in root.findall(".//io:VariableCollection/io:Variable", NS):
    dt = v.find("io:Datatype", NS)
    dtype = dt.get(XSI_TYPE) if dt is not None else "DatatypeRef"
    name = texts.get(v.find("io:Name", NS).get("textId"), "?")
    print(f"  index={v.get('index'):>4}  access={v.get('accessRights')}  "
          f"type={dtype:<10}  {name}")

print("Process Data In:")
for item in root.findall(".//io:ProcessDataIn//io:RecordItem", NS):
    sdt = item.find("io:SimpleDatatype", NS)
    bits = sdt.get("bitLength", "1")
    name = texts.get(item.find("io:Name", NS).get("textId"), "?")
    print(f"  subindex={item.get('subindex')}  bitOffset={item.get('bitOffset')}  "
          f"bitLength={bits}  {name}")

# Decode a raw 16-bit PDin value using the mapping
raw = 0x1F41
out1 = raw & 0x1
distance_raw = (raw >> 2) & 0x3FFF
print(f"Out1={out1}, Distance={distance_raw * 0.1:.1f} mm")
```

**Output**

```text
Parameters:
  index=  64  access=rw  type=UIntegerT   Switching point 1
Process Data In:
  subindex=1  bitOffset=0  bitLength=1  Output 1
  subindex=3  bitOffset=2  bitLength=14  Distance
Out1=1, Distance=200.0 mm
```

The output is illustrative for the condensed example file above. Standard variables referenced with `StdVariableRef` are not listed because their definitions live in the standard definitions file.

---

### Engineering Workflow and IODD Lifecycle

```mermaid
flowchart TD
    A[Define device parameters and Process Data] --> B[Author IODD XML and texts]
    B --> C[Add images and package files]
    C --> D[Validate against XSD with IODD Checker]
    D -->|Errors| B
    D -->|Pass| E[Stamp and package as ZIP]
    E --> F[Test with Master and engineering tools]
    F -->|Mismatch| B
    F -->|Pass| G[Publish to IODDfinder and vendor website]
    G --> H[Maintain IODD versions per firmware release]
```

#### Validation, Stamp, and Distribution

- **IODD Checker:** the IO-Link Community provides a checker that validates the XML against the XSD and performs additional semantic checks. It writes a `Stamp` element (CRC plus checker identification) into the file. [Details of the CRC scope are version-dependent. Unverified.]
- **IODDfinder:** the IO-Link Community operates a central online database (ioddfinder.io-link.com) where vendors publish IODDs and users download them by vendor, product, or IDs. Many engineering tools can import from it.
- **Conformance testing:** IO-Link Device conformance testing includes checks against the IODD. Consult the current IO-Link test specification for the scope.

#### Tools That Consume IODDs

Engineering tools differ in features and UI. Examples include:

- PLC-vendor port-configuration tools, such as Siemens S7-PCT.
- FDT/DTM environments with IODD DTM configurators, such as PACTware-based setups.
- Master vendors' own web or desktop configuration tools.
- Fieldbus configuration environments with IO-Link modules, such as CODESYS and TwinCAT.

Behavior (caching, menu rendering, handling of unknown elements) varies by tool and version.

---

### IODD Compared with Other Device Descriptions

| Network / technology | Description file | Format | Granularity |
| --- | --- | --- | --- |
| IO-Link | IODD | XML (XSD, ISO 15745 profile) | Per Device (leaf sensor/actuator) |
| PROFINET | GSDML | XML | Per fieldbus Device or module |
| PROFIBUS DP | GSD | Text | Per fieldbus device |
| EtherNet/IP and DeviceNet | EDS | INI-style text | Per CIP device |
| EtherCAT | ESI | XML | Per slave |

The IODD describes the leaf Device *behind* a Master port. The Master's own fieldbus description file (for example, a GSDML or EDS) describes the Master and its port modules, and the PLC reaches the IO-Link Device's data through the Master. The IODD content is therefore used alongside the fieldbus description, not instead of it.

---

### Best Practices

- **Unique, stable IDs:** never reuse a `deviceId` for a functionally different product.
- **Version the IODD:** increment `DocumentInfo version` and update `releaseDate` with every change. Keep older IODDs for Devices with older firmware.
- **Firmware synchronization:** a firmware change to indexes, data types, or Process Data requires an IODD update. If firmware changes alter the Process Data layout, consider a new `deviceId` or a conditional `ProcessData` structure.
- **Complete ranges and defaults:** specify `ValueRange` or `SingleValue` for every writable parameter so tools can validate input before sending an ISDU write.
- **Mark dynamic data:** flag counters and measurements `dynamic="true"` and `excludedFromDataStorage="true"` so Data Storage stays consistent.
- **Descriptive text:** provide English text for every `textId`, and add languages for the markets you serve.
- **Validate before release:** always run the official checker and test with at least two independent engineering tools.
- **Use standard references:** use `StdVariableRef`, `StdEventRef`, and `StdErrorTypeRef` for standardized items instead of redefining them.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Tool does not find or reject the IODD | Wrong `vendorId` or `deviceId`, XSD validation failure, or missing images |
| Parameter write returns an ISDU error | IODD index, length, or range differs from firmware (e.g., error 0x8030 for out-of-range) |
| Process Data values appear shifted or scaled wrongly | Wrong `bitOffset` or bit length, or wrong `gradient` and `offset` |
| Automatic Device replacement restores wrong values | Volatile or dynamic parameters not excluded from Data Storage |
| Missing text in the user interface | `textId` without an entry in `PrimaryLanguage` |
| Two IODD versions behave differently | Tool cached an old IODD, or the repository holds multiple versions for the same IDs |

[Behavior in specific tools and Master firmware versions may differ from the general description here.]

---

**Conclusion**

The IODD is the bridge between the byte-oriented IO-Link protocol and a usable engineering experience. Its XML structure separates Device identity, communication capabilities, parameters, Process Data, diagnostics, and user interface into well-defined elements, with text kept apart for localization. Correct, validated IODDs that stay synchronized with Device firmware are what make IO-Link Devices commission without proprietary tools.

**Related Topics**

- IO-Link Interface and System Specification (IEC 61131-9) and its M-sequence types
- ISDU (Indexed Service Data Unit) protocol and error codes
- IO-Link Device Data Storage and automatic Device replacement
- IO-Link Master port configuration and fieldbus integration (PROFINET GSDML, EtherNet/IP EDS)
- IO-Link Events and diagnostics
- IO-Link Safety extensions to the device description
- IO-Link Community IODD Checker and IODDfinder
- FDT/DTM and web-based engineering tools for IO-Link