## Electronic Device Description Files (GSD, EDS, GSDML, IODD, FDI, EDDL, FDT/DTM)


### Purpose and Role of Device Description Technologies

Industrial fieldbus and Industrial Ethernet networks connect thousands of heterogeneous devices (drives, I/O blocks, sensors, valves, transmitters, gateways) from many vendors. For a master, controller, or engineering tool to configure and interoperate with a device it has never seen before, it needs a **machine-readable description** of that device: its identity, communication capabilities, parameters, data formats, and (for advanced technologies) its user interface.

Device description technologies solve this problem. They separate the **device's self-knowledge** (shipped by the vendor as a file or software package) from the **engineering tool** (supplied by the automation vendor or a third party). This yields:

- **Interoperability:** any conforming tool can configure any conforming device.
- **Plug-and-play engineering:** import the file, drag the device into the network configuration, and the tool knows the process data layout.
- **Lifecycle consistency:** the same description supports commissioning, diagnostics, parameterization, and maintenance.
- **Reduced manual errors:** parameter ranges, units, and enumerations are validated by the tool rather than typed from a paper manual.

**Key Points**

- Description files come in two broad families: **communication-level descriptions** (what the device exposes on the network: GSD, EDS, GSDML, IODD) and **application-level / parameter and UI descriptions** (how to present and manipulate parameters: EDDL, FDT/DTM, FDI).
- Each major protocol family has its own native description format, tied to its governing organization.
- Modern process-automation practice is converging on **FDI** (IEC 62769), which unifies EDDL and FDT concepts.

### Taxonomy Overview

| Technology | Primary Protocol(s) | Governing Body | Format | Standard |
| --- | --- | --- | --- | --- |
| GSD | PROFIBUS DP/PA | PI (PROFIBUS & PROFINET International) | ASCII text (keyword = value) | IEC 61158 / IEC 61784 profile context |
| GSDML | PROFINET IO | PI | XML | IEC 61158 / IEC 61784-2 context |
| EDS | DeviceNet, EtherNet/IP, ControlNet (CIP family) | ODVA | ASCII text (INI-like sections) | ODVA CIP specification |
| IODD | IO-Link | IO-Link Community (PI) | XML | IEC 61131-9 (SDCI); IODD spec by IO-Link Community |
| EDDL | HART, FOUNDATION Fieldbus, PROFIBUS PA, others | FieldComm Group, PI, OPC Foundation (EDDL Cooperation Team) | EDD language (text), compiled to binary | IEC 61804-3 |
| FDT/DTM | Protocol-independent (HART, PROFIBUS, FF, etc.) | FDT Group | Windows-based software components (DTMs) hosted in a Frame Application | IEC 62453 |
| FDI | Protocol-independent (HART, PROFIBUS, FF, PROFINET, etc.) | FieldComm Group, PI, ODVA, OPC Foundation, FDT Group | FDI Package (EDD + optional UIP + documents) | IEC 62769 |

[Note: Exact standard-number mappings for individual technologies should be verified against the current edition of each standard.]

### Conceptual Architecture

Description files sit between the **device** and the **engineering/asset-management tool**. The tool reads the description (offline) and then talks to the device (online) using the protocol's acyclic and cyclic services.

```mermaid
flowchart LR
    V[Device Vendor] -->|authors| DD[Device Description<br/>GSD / EDS / GSDML / IODD / EDD / DTM / FDI Package]
    DD -->|imported into| ET[Engineering Tool / Host / Master Configurator]
    ET -->|configuration download| PLC[Controller / Master]
    PLC <-->|cyclic I/O + acyclic parameter services| DEV[Field Device]
    ET <-->|online parameterization / diagnostics| DEV
    DEV -.->|identity: Vendor ID, Device ID, Revision| ET
```

### GSD (General Station Description) — PROFIBUS

#### Overview

The **GSD file** is the device description format for **PROFIBUS DP** (and PROFIBUS PA slaves). It is a plain **ASCII text file** with `keyword = value` statements, defined by PI. GSD files are named using the vendor's identification, typically `<VENDOR><IDENT>.gsd` (for example, `SI8047.GSD`), with language-specific variants using extensions like `.gse` (English), `.gsg` (German), `.gsf` (French).

#### Structure

A GSD file has three logical groups of keywords:

1. **General specifications:** vendor name, model name, revision, PROFIBUS ident number, supported baud rates, hardware/software release.
2. **Master-related specifications:** parameters that apply to the master's handling of the slave (max slaves, upload/download, etc.), mostly relevant for DP master devices.
3. **Slave-related specifications:** slave capabilities, I/O module definitions, user parameter (`User_Prm_Data`) definitions, diagnostics text, timing.

#### Key Keywords

| Keyword | Meaning |
| --- | --- |
| `Vendor_Name` | Manufacturer name |
| `Model_Name` | Device model |
| `Ident_Number` | 16-bit PNO-assigned unique identification number (hex) |
| `Revision` | Device revision string |
| `Protocol_Ident` | Protocol identifier (0 = PROFIBUS DP) |
| `Station_Type` | 0 = DP slave, 1 = DP master |
| `9.6_supp` … `12M_supp` | Supported baud rates (1 = supported) |
| `MaxTsdr_9.6` … | Maximum station delay time per baud rate |
| `Freeze_Mode_supp`, `Sync_Mode_supp` | Global control command support |
| `Auto_Baud_supp` | Automatic baud rate detection |
| `Min_Slave_Intervall` | Minimum slave polling interval (in units of 100 µs) |
| `Modular_Station` | 1 = modular device (module selection needed) |
| `Max_Module` | Maximum number of modules in modular station |
| `Max_Input_Len`, `Max_Output_Len`, `Max_Data_Len` | Data length limits |
| `Module` | Defines a selectable module with its configuration identifier bytes |
| `EndModule` | Ends module definition |
| `User_Prm_Data_Len` | Length of user parameter data |
| `User_Prm_Data` | Default user parameter bytes |
| `PrmText` / `ExtUserPrmData` | Text and bit-field definitions for user parameters |

#### Example

**Example**



```
#Profibus_DP
GSD_Revision      = 3
Vendor_Name       = "Example Automation GmbH"
Model_Name        = "EX-DIO16"
Revision          = "V1.0"
Ident_Number      = 0x0A1B
Protocol_Ident    = 0
Station_Type      = 0
FMS_supp          = 0
Hardware_Release  = "A1.0"
Software_Release  = "V1.0"
9.6_supp          = 1
19.2_supp         = 1
93.75_supp        = 1
187.5_supp        = 1
500_supp          = 1
1.5M_supp         = 1
3M_supp           = 1
6M_supp           = 1
12M_supp          = 1
MaxTsdr_9.6       = 60
MaxTsdr_19.2      = 60
MaxTsdr_93.75     = 60
MaxTsdr_187.5     = 60
MaxTsdr_500       = 100
MaxTsdr_1.5M      = 150
MaxTsdr_3M        = 250
MaxTsdr_6M        = 450
MaxTsdr_12M       = 800
Redundancy        = 0
Repeater_Ctrl_Sig = 2
24V_Pins          = 2
Freeze_Mode_supp  = 1
Sync_Mode_supp    = 1
Auto_Baud_supp    = 1
Set_Slave_Add_supp= 0
Min_Slave_Intervall = 6
Modular_Station   = 0
Max_Diag_Data_Len = 6
User_Prm_Data_Len = 1
User_Prm_Data     = 0x00
Module = "16 DI" 0x10
EndModule
Module = "16 DO" 0x20
EndModule
```

#### Engineering Workflow

1. Copy the GSD file into the configuration tool's GSD library (or use "Install GSD file").
2. Refresh the hardware catalog; the device appears under a vendor/family branch.
3. Insert the device onto the PROFIBUS line, assign a station address, select modules (if modular), and set user parameters.
4. Download the configuration to the DP master. The master sends **Set_Prm** (parameter telegram) and **Chk_Cfg** (configuration check) to the slave during start-up.

**Key Points**

- The **Ident_Number** must be unique and obtained from PI; it is how the master verifies the correct device is at an address.
- GSD is static and offline: it does not describe acyclic parameter access beyond basic diagnostics and user parameters. Richer parameter UIs for PROFIBUS devices historically required EDD or FDT/DTM.
- PROFIBUS PA devices typically ship with a GSD **plus** an EDD (for parameters) and/or a DTM.

### GSDML (Generic Station Description Markup Language) — PROFINET IO

#### Overview

**GSDML** is the XML-based successor concept for **PROFINET IO** devices. It is defined by PI using an **XML Schema (XSD)**, making files validatable with standard XML tooling. File naming convention:



```
GSDML-<GSDML version>-<Vendor>-<Device>-<Date>.xml
```

for example, `GSDML-V2.35-ExampleAutomation-DIO16-20240115.xml`.

#### Major Structural Blocks

| Block | Content |
| --- | --- |
| `ProfileHeader` | Profile identification (e.g., Device Access Point profile) |
| `ProfileBody / DeviceIdentity` | `VendorID`, `DeviceID`, `InfoText`, `VendorName` |
| `DeviceFunction` | Device family classification |
| `ApplicationProcess / DeviceAccessPointList` | **Device Access Points (DAP)**: the addressable head-station entity, with supported features (IO conformance class, MinDeviceInterval, DNS-compatible names, etc.) |
| `ModuleList` | Modules (and submodules) that can be plugged into slots |
| `ValueList` | Reusable enumerations and ranges for parameters |
| `GraphicsList` | Icons/graphics references |
| `CategoryList` | Catalog grouping and text |
| `ExternalTextList` | Multi-language text referenced via `TextId` |

#### Key Concepts

- **DAP (Device Access Point):** the mandatory access point through which the IO controller reaches the device; it may itself contain built-in modules/submodules and defines which additional modules are permissible in which slots.
- **Module / Submodule:** logical hierarchy mirroring the device's slot/subslot structure. Submodules define **input/output data** (`IOData`), **record data** (parameters, `RecordDataList`), and **diagnostic** or channel information.
- **Conformance Class (CC-A/B/C/D)** and **NetLoad class**: declared attributes indicating device capabilities and communication load tolerance.
- **IRT/RT capabilities:** timing-related attributes (`SendClock`, `ReductionRatio`, `IRT_FlexibleProgramming`).

#### Example

**Example**

```xml
<?xml version="1.0" encoding="utf-8"?>
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile"
                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                 xsi:schemaLocation="http://www.profibus.com/GSDML/2003/11/DeviceProfile ..\xsd\GSDML-DeviceProfile-V2.35.xsd">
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
      <InfoText TextId="TID_DeviceInfo"/>
      <VendorName Value="Example Automation GmbH"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Example DIO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..4"
            ModuleIdentNumber="0x00000001" MinDeviceInterval="32"
            ImplementationType="EX-DIO" DNS_CompatibleName="ex-dio16"
            FixedInSlots="0" ObjectUUID_LocalIndex="1"
            RequiredSchemaVersion="V2.35">
          <ModuleInfo>
            <Name TextId="TID_DAP_Name"/>
            <InfoText TextId="TID_DAP_Info"/>
            <VendorName Value="Example Automation GmbH"/>
            <OrderNumber Value="EX-DIO16"/>
          </ModuleInfo>
          <UseableModules>
            <ModuleItemRef ModuleItemTarget="MOD_DI16" AllowedInSlots="1..4"/>
          </UseableModules>
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList>
        <ModuleItem ID="MOD_DI16" ModuleIdentNumber="0x00000010">
          <ModuleInfo>
            <Name TextId="TID_MOD_DI16"/>
          </ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="SUB_DI16" SubmoduleIdentNumber="0x00000001">
              <IOData>
                <Input><DataItem DataType="Unsigned16" TextId="TID_DI_Data"/></Input>
              </IOData>
              <ModuleInfo><Name TextId="TID_SUB_DI16"/></ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
      </ModuleList>
      <ExternalTextList>
        <PrimaryLanguage>
          <Text TextId="TID_DAP_Name" Value="EX-DIO16 Head Station"/>
          <Text TextId="TID_MOD_DI16" Value="16 Digital Inputs"/>
        </PrimaryLanguage>
      </ExternalTextList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

[Note: The above is an illustrative skeleton; real GSDML files include additional mandatory elements and attributes that vary with the GSDML schema version.]

#### Engineering Workflow

1. Import the GSDML file into the PROFINET engineering tool's catalog.
2. Place the DAP, then plug modules/submodules into slots per `UseableModules` rules.
3. The tool assigns the **device name** (DNS-compatible) and IP parameters via DCP (Discovery and Configuration Protocol) or via the controller.
4. Connection setup: the IO controller establishes an **Application Relationship (AR)** with **Communication Relationships (CR)** based on the configured module layout; expected vs. actual configuration is compared during connect.

**Key Points**

- GSDML is validated against an XSD; schema version (e.g., V2.3x/V2.4x) dictates permitted elements and features.
- Unlike GSD, GSDML natively describes modular slot/subslot topologies and record-data parameters.
- Vendor ID/Device ID pairs are PI-assigned and must be unique.

### EDS (Electronic Data Sheet) — CIP Family

#### Overview

The **Electronic Data Sheet (EDS)** is ODVA's device description for the **Common Industrial Protocol (CIP)** family: **DeviceNet, ControlNet, and EtherNet/IP**. It is an ASCII text file organized into **sections** (`[Section Name]`) containing **fields** terminated by semicolons, in an INI-like syntax.

#### Standard Sections

| Section | Content |
| --- | --- |
| `[File]` | File description, creation date/time, revision, `DescText`, `EDSRevision` |
| `[Device]` | `VendCode`, `VendName`, `ProdType`, `ProdTypeStr`, `ProdCode`, `MajRev`, `MinRev`, `ProdName`, `Catalog` |
| `[Device Classification]` | Network classification (e.g., `Class1 = EtherNetIP;`) |
| `[Params]` | Configurable/monitorable parameters (`Param1`, `Param2`, …) |
| `[EnumPar]` | Enumeration strings for parameters |
| `[Assembly]` | Assembly objects: cyclic I/O data grouping (Assem100, Assem101, …) |
| `[Connection Manager]` | Supported I/O connections (`Connection1`, …), trigger types, sizes |
| `[Port]` | Physical ports and their attributes |
| `[Modular]` | Modular device definitions (where applicable) |
| `[Capacity]` | Connection and timing capacity (e.g., `MaxIOConnections`, `MaxCIPConnections`) |
| `[EtherNetIP Interface]` (EtherNet/IP) / `[DeviceNet Class]` | Network-specific behavior |

#### Identity Attributes

The **Identity Object** (CIP Class 0x01) uniquely identifies a device by **Vendor ID, Device Type, Product Code, Major Revision, Minor Revision**. The EDS `[Device]` section must match these values for the configuration tool to associate the file with the device (and for "electronic keying" to work).

**Electronic keying** lets a controller verify at connection time that the actual module matches the configured one (options: exact match, compatible module, disable keying).

#### Example

**Example**



```
$ Example Automation EtherNet/IP Digital I/O
[File]
        DescText = "EX-DIO16 EtherNet/IP Adapter";
        CreateDate = 01-15-2024;
        CreateTime = 10:00:00;
        ModDate = 01-15-2024;
        ModTime = 10:00:00;
        Revision = 1.1;
        HomeURL = "http://www.example.com";

[Device]
        VendCode = 1234;
        VendName = "Example Automation";
        ProdType = 12;
        ProdTypeStr = "Communications Adapter";
        ProdCode = 100;
        MajRev = 1;
        MinRev = 1;
        ProdName = "EX-DIO16";
        Catalog = "EX-DIO16-EIP";

[Device Classification]
        Class1 = EtherNetIP;

[Params]
        Param1 =
                0,                      $ reserved
                ,,                      $ link path size, link path
                0x0000,                 $ descriptor
                0xC6,                   $ data type: USINT (0xC6)
                1,                      $ data size in bytes
                "Input Filter Time",    $ name
                "ms",                   $ units
                "Digital input debounce time",  $ help string
                0,10,5,                 $ min, max, default
                1,1,1,0,                $ multipliers/divisors/base/offset
                0,0,0,0,                $ link
                0;                      $ decimal places

[Assembly]
        Revision = 2;
        Assem100 =
                "Input Assembly",
                ,
                2,                      $ size in bytes
                0x0000,
                ,,
                16, 0;                  $ 16 bits, member reference size
        Assem150 =
                "Output Assembly",
                ,
                2,
                0x0000,
                ,,
                16, 0;

[Connection Manager]
        Connection1 =
                0x04010002,             $ trigger and transport
                0x44640405,             $ point-to-point / multicast, size options
                ,
                150, 100, ,             $ output assembly, input assembly
                ,,
                "Exclusive Owner",
                "",
                "20 04 24 96 2C 64 2C 96";
```

[Note: The field layouts in this example are simplified for illustration. The exact field order and semantics of each EDS section are defined in the ODVA CIP specification (Volume 1, Appendix on Electronic Data Sheets) and must be followed precisely for real files.]

#### Engineering Workflow

1. Register the EDS in the configuration software (e.g., an EDS Hardware Installation Tool).
2. Add the device to the network tree; the tool reads `[Connection Manager]` and `[Assembly]` to build the I/O connection.
3. Set the requested packet interval (RPI), electronic keying policy, and connection parameters.
4. The scanner opens a **Forward_Open** connection to the adapter, exchanging implicit (cyclic) messages via the selected assembly instances.

**Key Points**

- EDS describes **CIP objects**, **assemblies**, and **connections**, reflecting CIP's object-oriented model.
- EDS files can be embedded in the device itself (an **Embedded EDS**, retrievable via the **File Object**), allowing tools to upload the description directly from the device.
- Parameters can be exposed through the **Parameter Object** (Class 0x0F) for explicit messaging access.

### IODD (IO Device Description) — IO-Link

#### Overview

**IO-Link** is a point-to-point serial communication interface for sensors and actuators (standardized in IEC 61131-9 as SDCI). Each IO-Link device is described by an **IODD**: an **XML file** (with accompanying PNG graphics) governed by the IO-Link Community. An IODD is delivered as a package, commonly a ZIP archive that contains:

- The IODD XML file (e.g., `Vendor-DeviceName-20240115-IODD1.1.xml`)
- Icon/logo/picture PNG files
- Optionally, language-specific text

The IO-Link Community also operates the **IODD Finder** database, a central repository where vendors upload IODDs and users download them.

#### Key Content of an IODD

| Element | Description |
| --- | --- |
| `DeviceIdentity` | `vendorId`, `deviceId`, vendor name/URL, device family |
| `DeviceFunction` | Variables, process data, user interface, wiring |
| `ProfileBody / DeviceFunction / VariableCollection` | Parameters accessible via ISDU (Index Service Data Unit) with index, subindex, data type, access rights, default value, ranges |
| `ProcessDataCollection` | Structure of cyclic **Process Data In/Out** (bit-level layout, record items, single values) |
| `ErrorTypeCollection` | Device-specific error codes |
| `EventCollection` | Diagnostic events with codes and text |
| `UserInterface` | Menus and groupings for presenting parameters to users (Identification, Parameter, Observation, Diagnosis menus) |
| `DeviceVariantCollection` | Product variants (e.g., different housings) sharing a single IODD |
| `CommNetworkProfile` | Supported IO-Link revision, min cycle time, baud rate (COM1/COM2/COM3), process data lengths |
| `ExternalTextCollection` | Multi-language text |

#### Data Access in IO-Link

IO-Link defines three data classes; the IODD describes each:

- **Process Data:** cyclic, time-critical (up to 32 bytes per direction).
- **On-request Data (ISDU):** acyclic parameter read/write, addressed by Index and Subindex.
- **Event Data:** device-initiated diagnostics (errors, warnings, notifications).

An IO-Link **master** (typically a multiport gateway to a fieldbus) reads the device's **Vendor ID, Device ID**, and revision, then the engineering tool matches them with the IODD in its library.

#### Example

**Example**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<IODevice xmlns="http://www.io-link.com/IODD/2010/10"
          xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
          xsi:schemaLocation="http://www.io-link.com/IODD/2010/10 IODD1.1.xsd">
  <DocumentInfo version="V1.0" releaseDate="2024-01-15" copyright="Example Automation"/>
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
    <DeviceIdentity vendorId="1234" deviceId="1001">
      <VendorText textId="TI_VendorText"/>
      <VendorUrl textId="TI_VendorUrl"/>
      <DeviceName textId="TN_DeviceName"/>
      <DeviceFamily textId="TN_DeviceFamily"/>
    </DeviceIdentity>
    <DeviceFunction>
      <VariableCollection>
        <Variable id="V_SwitchPoint" index="60" accessRights="rw">
          <Datatype xsi:type="UIntegerT" bitLength="16">
            <ValueRange lowerValue="0" upperValue="1000"/>
          </Datatype>
          <Name textId="TN_SwitchPoint"/>
        </Variable>
      </VariableCollection>
      <ProcessDataCollection>
        <ProcessData id="PD_Sensor">
          <ProcessDataIn id="PD_In" bitLength="16">
            <Datatype xsi:type="UIntegerT" bitLength="16"/>
            <Name textId="TN_ProcessValue"/>
          </ProcessDataIn>
        </ProcessData>
      </ProcessDataCollection>
    </DeviceFunction>
  </ProfileBody>
  <CommNetworkProfile xsi:type="IOLinkCommNetworkProfileT" iolinkRevision="V1.1">
    <TransmissionOptions>
      <Baudrate>COM2</Baudrate>
      <MinCycleTime>2000</MinCycleTime>
    </TransmissionOptions>
  </CommNetworkProfile>
  <ExternalTextCollection>
    <PrimaryLanguage xml:lang="en">
      <Text id="TN_DeviceName" value="EX-Sensor 1000"/>
      <Text id="TN_SwitchPoint" value="Switch Point"/>
    </PrimaryLanguage>
  </ExternalTextCollection>
</IODevice>
```

[Note: This is a reduced illustrative skeleton. Real IODD files are validated against the IODD XSD and include additional required elements. Schema versions (e.g., IODD 1.0.1 and 1.1) differ in supported features.]

#### Engineering Workflow

1. Obtain the IODD (from the vendor site or IODD Finder) and import it into the IO-Link master's configuration tool (or the PLC engineering environment's IO-Link integration).
2. The tool assigns the device to a master port and maps process data into the controller's I/O image.
3. Parameters are edited using the IODD-driven UI and written over ISDU; **parameter server** functionality in the master can store and restore parameter sets on device replacement.

**Key Points**

- IODD provides **automatic device identification** (Vendor ID + Device ID) and **automatic parameterization** for IO-Link.
- IODD's `UserInterface` section is a lightweight declarative UI, significantly simpler than EDDL/FDT but enough for typical sensor parameterization.

### EDDL (Electronic Device Description Language) — IEC 61804-3

#### Overview

**EDDL** is a **text-based, declarative language** used to write **Electronic Device Descriptions (EDD)**. It is standardized as **IEC 61804-3**. An EDD describes a device's parameters, their relationships, menus, methods, and diagnostics in a **platform-independent** way. The EDD is interpreted by a host application (handheld communicator, DCS engineering tool, asset management system) using an **EDD interpreter/engine** rather than being executed as native code.

EDDL originated from the HART Communication Foundation's Device Description Language (DDL) and evolved through **FOUNDATION Fieldbus** and **PROFIBUS** adoption into the unified **EDDL** specification, maintained via the **EDDL Cooperation Team** (FieldComm Group, PI, and OPC Foundation).

#### Language Building Blocks

| Construct | Purpose |
| --- | --- |
| `VARIABLE` | Defines a device parameter: data type, class (`DEVICE`, `DYNAMIC`, `CONTAINED`), label, help, constant unit, handling (`READ`/`WRITE`), validity conditions |
| `COMMAND` (HART) | Defines a HART command transaction (request/response data-item mapping) |
| `BLOCK`, `RECORD`, `ARRAY`, `COLLECTION` | Structure and group variables (e.g., Function Blocks in FF/PROFIBUS PA) |
| `MENU` | Hierarchical user interface structure (e.g., `root_menu`, `diagnostic_root_menu`, `offline_root_menu`) |
| `METHOD` | Procedural logic (C-like) executed by the host for wizards, calibration, and multi-step operations |
| `UNIT`, `REFRESH`, `WRITE_AS_ONE` | Relations between variables: unit propagation, refresh dependencies, atomic writes |
| `EDIT_DISPLAY` | Groups variables for editing in a single dialog |
| `IMAGE`, `GRID`, `CHART`, `GRAPH`, `SOURCE`, `WAVEFORM` | Graphical constructs (from EDDL extensions) for trends and plots |
| `IMPORT` | Imports standard definitions (e.g., device-type or manufacturer-independent libraries) |
| `CONDITIONAL` (IF/ELSE, SELECT) | Conditional presentation and validity based on other variable values |

#### Example

**Example**



```
MANUFACTURER 0x0ABC, DEVICE_TYPE 0x0101, DEVICE_REVISION 1, DD_REVISION 1

VARIABLE lower_range_value
{
    LABEL      "Lower Range Value";
    HELP       "Process value corresponding to 4 mA.";
    CLASS      CONTAINED;
    HANDLING   READ & WRITE;
    TYPE FLOAT
    {
        MIN_VALUE -10000.0;
        MAX_VALUE  10000.0;
        DEFAULT_VALUE 0.0;
    }
    CONSTANT_UNIT [engineering_unit_label];
}

MENU device_setup
{
    LABEL "Device Setup";
    ITEMS
    {
        lower_range_value,
        upper_range_value,
        damping_time
    }
}

MENU root_menu
{
    LABEL "Root";
    ITEMS { device_setup, diagnostics_menu }
}

METHOD calibrate_zero
{
    LABEL "Zero Trim";
    DEFINITION
    {
        int32 selection;
        ACKNOWLEDGE("Ensure zero pressure is applied, then continue.");
        send_command(35);   /* illustrative: vendor-specific trim command */
        ACKNOWLEDGE("Zero trim complete.");
    }
}
```

[Note: This snippet is a conceptual illustration of EDDL syntax and structure, not a compilable EDD for a specific device. Real EDDs are compiled using the FieldComm Group / PI DD tokenizer and validated against protocol-specific libraries.]

#### Compilation and Use

EDD source (`.ddl`, `.dd` in the HART/FF ecosystem, `.eddl`/`.txt` variants) is compiled by a **tokenizer** into a binary form (for example, `.fms`/`.sym` pairs in FOUNDATION fieldbus tooling, `.bin` in HART) that host applications load. The host's EDD engine then:

1. Builds a parameter database.
2. Renders menus and dialogs from `MENU` and `EDIT_DISPLAY`.
3. Executes `METHOD` scripts for guided procedures.
4. Handles unit conversion and dependent variable refresh according to `RELATION` definitions.

**Key Points**

- EDDL is **declarative and sandboxed**: it cannot execute arbitrary native code, improving cross-platform portability and safety compared to DTMs.
- Strengths: platform independence, long-term readability, and suitability for handheld communicators.
- Limitations: UI richness and complex proprietary visualizations are constrained compared to FDT/DTM (a gap later addressed via FDI's UIP).

### FDT/DTM (Field Device Tool / Device Type Manager) — IEC 62453

#### Overview

**FDT** is a **software interface standard** (IEC 62453) that defines how device-specific software components, called **DTMs (Device Type Managers)**, interact with a generic host, called the **Frame Application**. The FDT Group maintains the standard. The core idea: the vendor ships a **DTM**, effectively a device driver plus user interface, that the Frame Application loads, regardless of the field bus protocol or the vendor.

Historically FDT/DTM has been **Microsoft Windows-based** (COM/.NET technologies). FDT 2.x was based on Microsoft .NET/COM; **FDT3** (the successor generation) moved to a more modern architecture (with a platform-independent server-based approach intended to support multiple operating systems and web/cloud deployment) [Inference: exact platform-independence details should be verified against current FDT Group specifications for FDT3].

#### Architecture Components

| Component | Role |
| --- | --- |
| **Frame Application** | Host that manages the project, topology, DTM instances, and communication routing (e.g., an asset management system or engineering tool) |
| **Device DTM** | Device-specific driver and UI; encapsulates parameter access, diagnostics, and configuration for one device type |
| **Communication DTM** | Represents a communication interface/master (e.g., a PROFIBUS DP master card, HART modem, Ethernet gateway) |
| **Gateway DTM** | Represents a device that bridges networks (e.g., a remote I/O or a PROFIBUS-to-PA linking device), enabling nested topology |
| **Block DTM** (where applicable) | Represents function blocks within a device |
| **DTM Catalog** | Registry of installed DTMs used to populate the device library |

#### Topology and Communication Channels

FDT models the plant network as a **hierarchical topology tree**. A DTM instance is created per physical device. Communication requests from a Device DTM travel **up the tree** through Gateway DTMs to the Communication DTM, and then to the physical fieldbus. This **channel** concept allows a single DTM to work over different physical paths (for example, directly over HART or via a multiplexer).

```mermaid
flowchart TD
    FA[Frame Application]
    FA --> CD[Communication DTM<br/>e.g., PROFIBUS DP Master]
    CD --> GD[Gateway DTM<br/>e.g., DP/PA Linking Device]
    GD --> D1[Device DTM<br/>PA Transmitter A]
    GD --> D2[Device DTM<br/>PA Transmitter B]
    CD --> D3[Device DTM<br/>DP Drive]
    D1 -. channel request .-> GD
    GD -. forwarded .-> CD
    CD -. fieldbus telegram .-> NET[(Physical Network)]
```

#### DTM Capabilities

- **Configuration:** offline and online parameterization with custom, vendor-designed dialogs.
- **Diagnostics:** advanced diagnostics with proprietary visualizations (waveforms, valve signatures, spectra).
- **Documentation and persistence:** DTMs store and restore their data as part of the project; they support print/report functions.
- **Device-specific logic:** calibration, tuning, and proprietary algorithms embedded directly in the DTM code.

#### Example

**Example** — Typical interaction sequence in a Frame Application:

1. The user installs the vendor's DTM package (an installer that registers the DTM in the DTM Catalog).
2. The user updates the Frame Application's device catalog and adds the Communication DTM (e.g., "HART Modem").
3. The user adds a Device DTM under the Communication DTM for each device, or uses **network scan** to auto-detect and match devices to installed DTMs by identity.
4. The user opens the DTM's user interface, connects online, reads parameters, modifies values, and downloads them.

**Key Points**

- DTM offers the **richest user interface and logic freedom**, since it is executable code.
- Trade-offs: DTMs must be installed, versioned, and maintained per device and per Frame Application; they carry OS/runtime dependencies, and executable code raises validation and cybersecurity considerations.
- FDT is **protocol-independent** and is used across HART, PROFIBUS, PROFINET, FOUNDATION Fieldbus, Modbus, and others.

### FDI (Field Device Integration) — IEC 62769

#### Motivation

For years, the process automation industry maintained two competing device integration approaches: **EDDL** (lightweight, declarative, platform-independent) and **FDT/DTM** (powerful, code-based, Windows-centric). Users and hosts had to support both. **FDI** was developed jointly by **FieldComm Group, FDT Group, PI, ODVA, and the OPC Foundation** to provide **one unified, scalable device integration technology** standardized as **IEC 62769**.

#### FDI Package

An **FDI Package** is the deliverable that the device vendor ships. It bundles everything a host needs for device integration:

| Content | Description |
| --- | --- |
| **EDD** | Mandatory. Written in EDDL; defines device parameters, menus, methods, and business logic. |
| **UIP (User Interface Plug-in)** | Optional. Executable UI component (Windows-based or web-technology-based) for advanced visualization beyond EDDL's capability. |
| **UID (User Interface Description)** | The declarative UI derived from the EDD (menus, dialogs) that all hosts must support. |
| **Business Logic** | Rules and methods executed by the FDI host. |
| **Attachments / Documentation** | Manuals, certificates, and other files (e.g., PDFs, images). |
| **Manifest** | Metadata (device identification, package version, supported protocols, dependencies) and package integrity information. |
| **Protocol-specific files** | Where applicable (for example, communication-related definitions for specific fieldbuses). |

Packages are commonly distributed as a single archive file with the extension `.fdix` (FDI Package file) [Note: verify the exact extension and packaging conventions against the current IEC 62769 edition and FieldComm/FDT Group tooling].

#### FDI Architecture

FDI defines a reference architecture with the following main elements:

| Element | Function |
| --- | --- |
| **FDI Package** | The vendor-supplied integration artifact |
| **FDI Client** | The user-facing application (configuration, diagnostics UI); hosts EDD-derived UI and optional UIPs |
| **FDI Server** | Interprets the EDD, maintains the **Information Model**, manages device instances, handles communication, and provides services to clients |
| **Information Model** | An **OPC UA**-based address space representing the device topology (network, gateway, device, parameters, methods) |
| **Communication Server / Protocol Adapters** | Abstracts specific fieldbus access (HART, PROFIBUS, FOUNDATION Fieldbus, PROFINET, etc.) |
| **Device Catalog / Package Manager** | Manages the installed FDI Packages and their versions |

FDI leverages **OPC UA** for client-server communication, which provides a platform-independent, secure transport and a standardized information modeling foundation.

```mermaid
flowchart LR
    PKG[FDI Package<br/>EDD + UIP + docs + manifest] --> SRV
    subgraph HOST[FDI Host]
        direction LR
        CLI[FDI Client<br/>UI: UID + optional UIP] <-->|OPC UA| SRV[FDI Server<br/>EDD engine + Information Model]
        SRV --> CS[Communication Server / Protocol Adapters]
    end
    CS <-->|HART / PROFIBUS / FF / PROFINET ...| DEV[Field Devices]
```

#### Host Types (Scalability)

FDI defines scalable host profiles to fit different use cases:

- **Handheld devices / mobile tools:** rely mainly on EDD-derived UID; UIP support is not required.
- **DCS / engineering workstations:** full FDI Client/Server capability including UIP.
- **Asset management systems:** long-term device monitoring and configuration management.

#### Relationship to EDDL and FDT

| Aspect | EDDL | FDT/DTM | FDI |
| --- | --- | --- | --- |
| Nature | Declarative language | Executable software components | Package combining declarative EDD with optional executable UIP |
| Platform dependence | Independent | Historically Windows-dependent | EDD parts independent; UIP may be platform-specific (Windows or web-based) |
| UI flexibility | Limited by language constructs | Unlimited (custom code) | Standard UID plus optional custom UIP |
| Runtime engine | EDD interpreter | Frame Application loads DTM code | FDI Server (EDD engine) + FDI Client |
| Standard | IEC 61804-3 | IEC 62453 | IEC 62769 |

**Key Points**

- FDI **includes EDDL**: every FDI Package contains an EDD, so investments in EDDL continue to be usable.
- The **UIP** covers cases that EDDL alone cannot handle (complex graphics, proprietary wizards), addressing the historical FDT advantage without abandoning the declarative baseline.
- Device vendors can author **one FDI Package** intended to work across multiple FDI-compliant hosts, reducing per-host integration effort [Inference: actual interoperability depends on host conformance and package validation].

### Comparative Analysis

| Criterion | GSD | GSDML | EDS | IODD | EDDL | FDT/DTM | FDI |
| --- | --- | --- | --- | --- | --- | --- | --- |
| File/artifact format | ASCII text | XML | ASCII text | XML (+ PNG, ZIP) | Text language, compiled | Executable software | Package (EDD + UIP + docs) |
| Primary domain | Factory (PROFIBUS DP) | Factory (PROFINET) | Factory (CIP) | Factory (sensor level) | Process automation | Process and factory | Process automation (broad) |
| Describes I/O layout | Yes | Yes | Yes (assemblies) | Yes (process data) | Limited (protocol-dependent) | Via DTM logic | Via EDD |
| Describes parameters | Basic (user params) | Yes (record data) | Yes (`[Params]`) | Yes (ISDU variables) | Extensive | Extensive | Extensive |
| UI description | No | Minimal | No | Basic (menus) | Menus, dialogs, methods | Full custom UI | UID + optional UIP |
| Executes code | No | No | No | No | Sandboxed methods only | Yes (native) | Sandboxed methods + optional UIP |
| Validation approach | Keyword syntax checker | XSD validation | EDS checker (ODVA tools) | XSD + IODD checker | DD tokenizer/tester | DTM certification | FDI package validation |
| OS dependency | None | None | None | None | None | Historically Windows | EDD none; UIP may vary |

### Selection Guidance

| Scenario | Typical description technology |
| --- | --- |
| PROFIBUS DP remote I/O or drive | GSD |
| PROFIBUS PA transmitter | GSD + EDD, or DTM, or FDI Package |
| PROFINET IO device | GSDML |
| EtherNet/IP or DeviceNet adapter | EDS |
| IO-Link sensor/actuator | IODD |
| HART or FOUNDATION Fieldbus instrument | EDD (EDDL), DTM, or FDI Package |
| Complex analyzers or valve positioners needing advanced diagnostics UI | DTM or FDI Package with UIP |
| Multi-protocol plant with unified asset management | FDI (with FDT/DTM legacy support where needed) |

### Lifecycle and Management Considerations

- **Versioning:** Description files are tied to specific device revisions. Using an outdated file may hide new features, or cause identity mismatch (for example, EDS electronic keying failure or GSDML version conflicts). Firmware updates that change the identity (revision numbers) typically require an updated description.
- **Library management:** Engineering tools maintain catalogs of imported description files. Governance policies (approved versions, centralized repositories) reduce inconsistencies across engineering stations.
- **Integrity and authenticity:** Description files influence how controllers configure devices. Obtaining files from trusted vendor sources and verifying integrity (checksums, signed packages where supported, such as FDI Package signing) mitigates the risk of tampered descriptions [Inference: the level of signing/verification support varies by tool and technology].
- **Conformance and certification:** Organizations such as PI, ODVA, FieldComm Group, FDT Group, and the IO-Link Community provide test tools and certification programs that check both the device and its description file for conformance. Uncertified or hand-edited files may produce non-standard behavior.
- **Device replacement:** In IO-Link, parameter server functions and IODD-based restore simplify swapping devices. In PROFINET, name assignment and topology-based addressing (LLDP) support tool-less device replacement. Behavior varies by product and tool.

### Practical Troubleshooting Tips

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Device does not appear in catalog after import | Syntax error, schema version mismatch, wrong file type, or unsupported tool version | Validate against the relevant checker/XSD; confirm tool supports the file's schema version |
| Configuration downloads but device faults or "parameter error" | Wrong or outdated description, incorrect user parameter bytes (GSD), mismatched module configuration | Reconcile description version with device firmware; verify module/parameter selection |
| EtherNet/IP connection rejected (keying error) | EDS revision does not match device Identity Object | Use the EDS matching the actual device revision or adjust keying policy |
| PROFINET "module difference" diagnostic | Configured modules/submodules differ from actual plugged hardware | Compare `ModuleIdentNumber`/`SubmoduleIdentNumber` in GSDML to actual device |
| IO-Link device not recognized | IODD missing or Device ID mismatch | Obtain the correct IODD from the vendor or IODD Finder; check device variant |
| EDD-based tool shows missing parameters or menus | Device revision newer than installed EDD | Install the EDD matching the device's Manufacturer/Device Type/Device Revision/DD Revision |
| DTM fails to load or crashes Frame Application | Runtime dependency mismatch or DTM/Frame incompatibility | Verify Frame/DTM compatibility, install required runtimes, use vendor-recommended versions |

[Note: Behavior may vary by vendor tool, firmware, and protocol stack; consult the specific product documentation.]

### Conclusion

Electronic device description files are the mechanism that makes multi-vendor industrial networks practical to engineer. Communication-level formats (**GSD, GSDML, EDS, IODD**) let masters and controllers identify devices and map process data with minimal manual effort, while higher-level technologies (**EDDL, FDT/DTM, FDI**) address parameterization, diagnostics, and rich user interaction across the device lifecycle. FDI represents the industry's convergence effort, combining the portability of EDDL with the extensibility of FDT-style user interface components on an OPC UA-based architecture.

**Related Topics**

- PROFIBUS DP telegram structure and start-up sequence (Set_Prm, Chk_Cfg, Data_Exchange)
- PROFINET IO Application Relationships, Communication Relationships, and DCP
- CIP object model, Assembly Object, and Forward_Open connection establishment
- IO-Link SDCI protocol layers, ISDU services, and parameter server
- HART command structure and universal/common-practice/device-specific commands
- FOUNDATION Fieldbus function blocks and device descriptions
- OPC UA information modeling and its role in FDI and Companion Specifications
- FDT3 architecture and FDI/FDT interoperability
- Device identification and asset management strategies (NAMUR NE 105, Module Type Package concepts)
- Conformance testing and certification of industrial network devices