## GSDML Files and Engineering Workflow


### Overview

**GSDML** (General Station Description Markup Language) is the XML-based device description format used by PROFINET IO. Each PROFINET IO device vendor ships a GSDML file that tells an engineering tool (the configuration software for an IO Controller such as a PLC) everything it needs to know about the device without contacting it:

- Who the device is (vendor and device identity)
- Which communication features it supports (real-time classes, minimum cycle time, topology and diagnostics features)
- Which modules and submodules can be plugged into which slots
- How much cyclic input/output data each module exchanges
- Which parameters the device accepts and how they are encoded
- Human-readable texts, icons and documentation references

GSDML is the PROFINET counterpart of the GSD file in PROFIBUS DP. It is an XML profile in the ISO 15745 family, and its structure is governed by XML schema (XSD) files published by PROFIBUS & PROFINET International (PI).

**Key Points**

- The GSDML file is an *offline* description. The device itself is authoritative at runtime, and the controller sends an *expected configuration* that the device compares with its *real configuration*.
- The GSDML file enables vendor-independent engineering: any conformant engineering tool can configure any conformant device.
- The engineering workflow is: import GSDML → build the project (topology, modules, parameters) → assign device names and IPs → download → the controller establishes an Application Relationship (AR) with each device.
- Identification numbers (VendorID, DeviceID, ModuleIdentNumber, SubmoduleIdentNumber) tie the GSDML file to the physical device.

---

### GSDML File Basics

#### File Format and Naming

GSDML files are UTF-8 XML documents. The PI specification defines a naming convention:



```
GSDML-<Version>-<Vendor>-<DeviceFamilyOrName>-<YYYYMMDD>[-<Additional>].xml
```

Example: `GSDML-V2.4-ExampleCorp-DIO16-20250310.xml`

| Part | Meaning |
| --- | --- |
| `GSDML` | Fixed prefix |
| `V2.4` | GSDML schema version the file conforms to |
| `ExampleCorp` | Vendor name, no spaces |
| `DIO16` | Device family or name |
| `20250310` | Release date of the file (`YYYYMMDD`) |

Other files that accompany the XML file:

- **Graphics** (bitmaps or icons) referenced by `GraphicItem` elements, conventionally named `GSDML-<VendorID>-<DeviceID>-<name>.bmp`
- **Localized text** may be embedded inside the same file (see `ExternalTextList`), or provided as separate language-specific GSDML files

**Versions** [Unverified, confirm the current revision on the PI website]: GSDML schema revisions run from V1.0 through the V2.4x series. Newer revisions add features such as additional MAU types, security-related and time-related attributes, and profile-specific options. The `RequiredSchemaVersion` attribute on a `DeviceAccessPointItem` tells an engineering tool the minimum schema version needed to interpret that device, and tools reject GSDML files whose schema version they do not support.

#### Top-Level Structure



```
ISO15745Profile
├── ProfileHeader          (fixed header: identification, technology = GSDML)
└── ProfileBody
    ├── DeviceIdentity     (VendorID, DeviceID, vendor name, info text)
    ├── DeviceFunction     (device family classification)
    └── ApplicationProcess
        ├── DeviceAccessPointList   (DAPs: the head-station "interface" modules)
        ├── ModuleList              (pluggable modules)
        ├── ValueList               (optional shared value definitions)
        ├── ChannelDiagList        (channel error type texts)
        ├── UnitDiagTypeList       (manufacturer-specific diagnosis)
        ├── GraphicsList           (icon references)
        ├── CategoryList           (grouping of modules in the tool catalog)
        └── ExternalTextList       (all localized text, by TextId)
```

#### Core Elements Reference

| Element / Attribute | Purpose |
| --- | --- |
| `DeviceIdentity@VendorID` | 16-bit ID assigned to the vendor by PI |
| `DeviceIdentity@DeviceID` | 16-bit ID assigned by the vendor to the device type |
| `DeviceAccessPointItem` (DAP) | Describes the device's network access point, i.e. the head module that contains the PROFINET interface and ports |
| `DAP@PhysicalSlots` | Slot range physically available (e.g. `0..4`) |
| `DAP@ModuleIdentNumber` | 32-bit identifier of the DAP module |
| `DAP@MinDeviceInterval` | Minimum cyclic send interval in units of 31.25 µs |
| `DAP@DNS_CompatibleName` | Default station name suggested to the engineer |
| `DAP@ImplementationType` | Vendor string identifying the stack or implementation |
| `DAP@NameOfStationNotTransferable` | If true, the name of station cannot be transferred from the tool to the device |
| `DAP@LLDP_NoD_Supported` | Device supports LLDP-based name-of-device handling |
| `DAP@ResetToFactoryModes` | Supported reset-to-factory options |
| `DAP@SharedDeviceSupported` | Device supports Shared Device operation (multiple controllers) |
| `CertificationInfo@ConformanceClass` | Conformance class A, B or C |
| `IOConfigData` | Maximum input and output data length for the whole device |
| `UseableModules` / `ModuleItemRef` | Which modules may be plugged and into which slots |
| `SystemDefinedSubmoduleList` | Standard-defined submodules: `PNIO_Interface` (subslot 0x8000) and `PNIO_Port` (0x8001…) |
| `ModuleItem` | A pluggable I/O module |
| `VirtualSubmoduleItem` | A vendor-defined submodule within a module (holds IO data and parameters) |
| `IOData` | Describes `Input` and `Output` data items, consistency and lengths |
| `RecordDataList` / `ParameterRecordDataItem` | Parameter records written to the device during startup |
| `Ref` | A single parameter within a record: offset, data type, default, allowed values |
| `ExternalTextList` | Text dictionary keyed by `TextId` (for language support) |

---

### Identification: How the GSDML File Binds to Hardware

Identification is layered and essential to understanding both the file and runtime behavior.

| Level | Identifier | Width | Assigned by | Role |
| --- | --- | --- | --- | --- |
| Vendor | `VendorID` | 16 bit | PI | Uniquely identifies the manufacturer |
| Device | `DeviceID` | 16 bit | Vendor | Identifies the device type |
| Module | `ModuleIdentNumber` | 32 bit | Vendor | Identifies a module type in a slot |
| Submodule | `SubmoduleIdentNumber` | 32 bit | Vendor | Identifies a submodule type in a subslot |
| Location | API / Slot / Subslot | 32 / 16 / 16 bit | Device model | Addresses a submodule instance |

The **API** (Application Process Identifier) is 0 for the default application. Profile-specific data (for example PROFIdrive or encoders) may use other API values.

At AR establishment, the controller sends an *ExpectedSubmoduleBlock* listing, for every slot and subslot, the module and submodule ident numbers it expects (taken from the GSDML file). The device replies with one of these states per submodule:

- **OK**: the real submodule matches the expected one
- **Substitute**: a compatible replacement is present
- **Wrong**: a different submodule is present
- **No module**: nothing is plugged

The device then raises diagnosis or plug alarms accordingly. The **DeviceID** may also be checked (`CheckDeviceID_Allowed`) to reject a GSDML file that does not match the connected device type.

---

### Annotated GSDML Example (Abbreviated)

The following is an *illustrative excerpt*. It omits mandatory system-defined submodule detail and many optional attributes, so a real file must be validated against the schema (XSD) and the PI GSDML checker before use.

```xml
<?xml version="1.0" encoding="utf-8"?>
<ISO15745Profile
    xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="http://www.profibus.com/GSDML/2003/11/DeviceProfile ..\xsd\GSDML-DeviceProfile-V2.4.xsd">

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
    <DeviceIdentity VendorID="0x0FFF" DeviceID="0x0001">
      <InfoText TextId="TOK_DevIdent_Info"/>
      <VendorName Value="Example Corp"/>
    </DeviceIdentity>

    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Example DIO"/>
    </DeviceFunction>

    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP_1"
            PhysicalSlots="0..4"
            ModuleIdentNumber="0x00000001"
            MinDeviceInterval="32"
            ImplementationType="EXDIO-STACK"
            DNS_CompatibleName="example-dio"
            FixedInSlots="0"
            ObjectUUID_LocalIndex="1"
            MultipleWriteSupported="true"
            CheckDeviceID_Allowed="true"
            NameOfStationNotTransferable="false"
            LLDP_NoD_Supported="true"
            ResetToFactoryModes="2"
            RequiredSchemaVersion="V2.4">

          <ModuleInfo>
            <Name TextId="TOK_DAP_Name"/>
            <InfoText TextId="TOK_DAP_Info"/>
            <VendorName Value="Example Corp"/>
            <OrderNumber Value="EX-DIO-0001"/>
            <HardwareRelease Value="A1"/>
            <SoftwareRelease Value="V1.0"/>
          </ModuleInfo>

          <CertificationInfo ConformanceClass="B" ApplicationClass="" NetloadClass="III"/>
          <IOConfigData MaxInputLength="64" MaxOutputLength="64"/>

          <UseableModules>
            <ModuleItemRef ModuleItemTarget="MOD_DI8" AllowedInSlots="1..4"/>
            <ModuleItemRef ModuleItemTarget="MOD_DO8" AllowedInSlots="1..4"/>
          </UseableModules>

          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="DAP_1_Sub" SubmoduleIdentNumber="0x00000001"
                                  API="0" FixedInSubslots="1">
              <IOData/>
              <ModuleInfo>
                <Name TextId="TOK_DAP_Name"/>
                <InfoText TextId="TOK_DAP_Info"/>
              </ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>

          <SystemDefinedSubmoduleList>
            <InterfaceSubmoduleItem ID="IDS_I" SubslotNumber="32768"
                SubmoduleIdentNumber="0x00000002"
                SupportedRT_Classes="RT_CLASS_1"
                SupportedProtocols="SNMP;LLDP"
                SupportedMibs="MIB2"
                NetworkComponentDiagnosisSupported="false"
                TextId="TOK_Interface"/>
            <PortSubmoduleItem ID="IDS_P1" SubslotNumber="32769"
                SubmoduleIdentNumber="0x00000003"
                MAUTypes="16" TextId="TOK_Port1"/>
            <PortSubmoduleItem ID="IDS_P2" SubslotNumber="32770"
                SubmoduleIdentNumber="0x00000003"
                MAUTypes="16" TextId="TOK_Port2"/>
          </SystemDefinedSubmoduleList>
        </DeviceAccessPointItem>
      </DeviceAccessPointList>

      <ModuleList>
        <ModuleItem ID="MOD_DI8" ModuleIdentNumber="0x00000010">
          <ModuleInfo>
            <Name TextId="TOK_DI8_Name"/>
            <InfoText TextId="TOK_DI8_Info"/>
          </ModuleInfo>
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="MOD_DI8_Sub" SubmoduleIdentNumber="0x00000011"
                                  API="0" FixedInSubslots="1">
              <IOData>
                <Input Consistency="All items consistency">
                  <DataItem DataType="Unsigned8" TextId="TOK_DI8_Data"/>
                </Input>
              </IOData>
              <RecordDataList>
                <ParameterRecordDataItem Index="100" Length="2">
                  <Name TextId="TOK_DI8_Params"/>
                  <Ref DataType="Unsigned8" ByteOffset="0" DefaultValue="0"
                       AllowedValues="0..3" TextId="TOK_DI8_Filter"/>
                  <Ref DataType="Bit" ByteOffset="1" BitOffset="0" DefaultValue="0"
                       TextId="TOK_DI8_Invert"/>
                </ParameterRecordDataItem>
              </RecordDataList>
              <ModuleInfo>
                <Name TextId="TOK_DI8_Name"/>
                <InfoText TextId="TOK_DI8_Info"/>
              </ModuleInfo>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
        <!-- MOD_DO8 defined analogously with an Output element -->
      </ModuleList>

      <ExternalTextList>
        <PrimaryLanguage>
          <Text TextId="TOK_DAP_Name" Value="Example DIO Head"/>
          <Text TextId="TOK_DI8_Name" Value="DI 8x24V"/>
          <Text TextId="TOK_DI8_Filter" Value="Input filter time"/>
          <Text TextId="TOK_DI8_Invert" Value="Invert inputs"/>
          <!-- ... remaining TextIds ... -->
        </PrimaryLanguage>
        <Language xml:lang="de">
          <Text TextId="TOK_DI8_Filter" Value="Eingangsfilterzeit"/>
        </Language>
      </ExternalTextList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

**Key Points from the Example**

- `MinDeviceInterval="32"` means $32 \times 31.25\,\mu s = 1\,ms$ minimum cycle. The engineering tool will not offer a faster update time for this device.
- `FixedInSlots="0"` pins the DAP to slot 0. Modules are allowed only in slots 1 to 4.
- The parameter record at index 100 is written by the controller during connection setup (the *Parameter* phase) using the values chosen in the engineering tool, and the `Ref` entries define how the tool renders and encodes each parameter.
- All human-readable strings are indirected through `TextId` keys. Adding a language means adding a `Language` block, and no other element changes.

---

### Cycle Time and Data Length Arithmetic

The engineering tool derives timing and frame sizing from GSDML attributes.

The **send clock** is the base time grid of the controller, and the **update time** of an IO Connection Relationship (IO CR) is:

$$T_{update} = SendClockFactor \times ReductionRatio \times 31.25\,\mu s$$

For example, with `SendClockFactor = 32` (1 ms send clock) and `ReductionRatio = 4`:

$$T_{update} = 32 \times 4 \times 31.25\,\mu s = 4\,ms$$

The device's `MinDeviceInterval` constrains the result:

$$T_{update} \ge MinDeviceInterval \times 31.25\,\mu s$$

The **watchdog (data hold) time** is:

$$T_{watchdog} = DataHoldFactor \times T_{update}$$

If no valid cyclic frame arrives within $T_{watchdog}$, the receiving side declares a cyclic-data loss and the AR is aborted. (Typical default values chosen by tools are on the order of 3; exact defaults vary by tool.)

**Frame payload sizing.** Each submodule contributes its IO data plus one IO provider status (IOPS) byte, and one IO consumer status (IOCS) byte travels in the opposite direction for the data it received. The RT frame payload (C_SDU) is padded to a minimum of 40 bytes and is limited to 1440 bytes, so the tool checks that the sum stays within `IOConfigData@MaxInputLength` and `MaxOutputLength` and within the frame limit.

| Component | Contribution to the cyclic frame |
| --- | --- |
| Submodule input data | `Length` bytes (from `DataItem` types) |
| IOPS (provider status) | 1 byte per submodule sending data |
| IOCS (consumer status) | 1 byte per submodule for data it consumes |
| Cycle counter, data status, transfer status | 4 bytes (APDU status) |

---

### Engineering Workflow

#### Workflow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<title>GSDML Engineering Workflow (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">GSDML Engineering Workflow (svg_diagram)</text>
<rect x="20" y="50" width="130" height="60" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="85" y="76" text-anchor="middle">1. Obtain and</text>
<text x="85" y="94" text-anchor="middle">validate GSDML</text>
<rect x="180" y="50" width="130" height="60" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="245" y="76" text-anchor="middle">2. Install in</text>
<text x="245" y="94" text-anchor="middle">engineering tool</text>
<rect x="340" y="50" width="130" height="60" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="405" y="76" text-anchor="middle">3. Build topology,</text>
<text x="405" y="94" text-anchor="middle">add devices</text>
<rect x="500" y="50" width="130" height="60" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="565" y="76" text-anchor="middle">4. Plug modules,</text>
<text x="565" y="94" text-anchor="middle">set parameters</text>
<rect x="500" y="170" width="130" height="60" rx="8" fill="#fff4e0" stroke="#333" />
<text x="565" y="196" text-anchor="middle">5. Set names, IPs,</text>
<text x="565" y="214" text-anchor="middle">send clock, update</text>
<rect x="340" y="170" width="130" height="60" rx="8" fill="#fff4e0" stroke="#333" />
<text x="405" y="196" text-anchor="middle">6. Compile and</text>
<text x="405" y="214" text-anchor="middle">download to PLC</text>
<rect x="180" y="170" width="130" height="60" rx="8" fill="#fff4e0" stroke="#333" />
<text x="245" y="196" text-anchor="middle">7. Assign device</text>
<text x="245" y="214" text-anchor="middle">names (DCP)</text>
<rect x="20" y="170" width="130" height="60" rx="8" fill="#e6f4ea" stroke="#333" />
<text x="85" y="196" text-anchor="middle">8. AR established,</text>
<text x="85" y="214" text-anchor="middle">cyclic data flows</text>
<line x1="150" y1="80" x2="178" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="310" y1="80" x2="338" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="470" y1="80" x2="498" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="565" y1="110" x2="565" y2="168" stroke="#333" marker-end="url(#arr)" />
<line x1="500" y1="200" x2="472" y2="200" stroke="#333" marker-end="url(#arr)" />
<line x1="340" y1="200" x2="312" y2="200" stroke="#333" marker-end="url(#arr)" />
<line x1="180" y1="200" x2="152" y2="200" stroke="#333" marker-end="url(#arr)" />
<text x="380" y="280" text-anchor="middle" font-size="11">Offline engineering (blue) → online commissioning (orange) → runtime (green)</text>
</svg>

#### Step 1: Obtain and Validate the GSDML File

- Download from the vendor's website, the product data package, or the device itself. (Some devices expose their GSDML through a web server, but this is vendor-specific.)
- Confirm that `VendorID`, `DeviceID`, `SoftwareRelease` and `HardwareRelease` correspond to the installed hardware and firmware. A GSDML file for a different firmware revision may describe modules or parameters the device does not support.
- Validate the file against the schema (see the validation section below).

#### Step 2: Install the GSDML File in the Engineering Tool

The menu path differs by tool, and the following are typical examples (labels vary by version):

| Tool | Typical procedure |
| --- | --- |
| Siemens TIA Portal | *Options → Manage general station description files (GSD)* → add file → *Install* |
| Siemens STEP 7 Classic (HW Config) | *Options → Install GSD File…* |
| Rockwell Studio 5000 / Logix | Uses EDS for EtherNet/IP natively. PROFINET support typically via a PROFINET scanner module and its own configuration utility |
| Codesys | Device repository import of the GSDML file |
| Beckhoff TwinCAT | Copy GSDML to the TwinCAT configuration folder, then rescan or add the device |
| Vendor stacks and open-source controllers | Parse the GSDML file directly or convert it to a native configuration format |

After installation, the device appears in the hardware catalog, typically under *Other field devices → PROFINET IO → I/O → Vendor*, grouped according to the `CategoryList` and `Family` entries.

#### Step 3: Build the Network Topology

- Drag the device into the network view and connect it to the IO Controller's PROFINET subsystem.
- Optionally define the **topology** by wiring port-to-port in the topology editor. This enables *topology-based device naming* and device replacement without a programming device, using LLDP neighbor information from the port submodules.
- For IRT (RT_CLASS_3, conformance class C), a topology is mandatory because the schedule is computed from the port-to-port connections. Support depends on the device's `SupportedRT_Classes` values.

#### Step 4: Configure Modules and Parameters

- Plug modules into slots according to the `UseableModules` and `AllowedInSlots` restrictions.
- Set module parameters. The tool builds each parameter record from the `ParameterRecordDataItem` and `Ref` definitions and the values the engineer chooses.
- Review I/O addresses in the controller's process image. Address mapping is controller-specific, not part of GSDML.

#### Step 5: Configure Names, IP Addressing and Timing

| Setting | Notes |
| --- | --- |
| **Name of Station** | A DNS-compatible label, unique in the network. Lowercase letters, digits, hyphen and dot are used, and the device compares names case-insensitively per the standard's rules. The GSDML `DNS_CompatibleName` is only a proposal. |
| **IP address, subnet mask, gateway** | Usually assigned by the controller at startup via DCP. The device does not need a DHCP server unless configured that way. |
| **Send clock** | Set on the controller interface, with all devices on that IO system sharing the base clock grid. |
| **Update time / reduction ratio** | Selected per device within the limits from `MinDeviceInterval`. |
| **Watchdog / data hold factor** | Determines how many missed cycles are tolerated. |
| **Shared device / shared input** | Only available if the GSDML file declares `SharedDeviceSupported` or `SharedInputSupported`. |

#### Step 6: Compile and Download

The engineering tool validates the configuration (slot rules, data-length limits, timing limits, address overlaps), then downloads the hardware configuration to the controller. **The GSDML file is not downloaded to the device.** The controller receives only the resulting configuration data: names, IPs, expected modules, IO CR settings and parameter records.

#### Step 7: Assign Device Names (Commissioning)

A new device usually ships with an empty name of station. The **DCP** (Discovery and Configuration Protocol) is used, over Ethernet Layer 2 multicast, to:

1. **Identify**: broadcast a DCP Identify request and list responding devices (MAC, vendor, device role, IP, name).
2. **Set name**: send *DCP Set → NameOfStation* to write the configured name to the device flash.
3. **Set IP** (optional): assign IP suite parameters if the controller does not do so at startup.

Methods to assign names:

- **Manual**: the engineering tool's "Assign PROFINET device name" function, matched by MAC address.
- **Topology-based**: the controller (or tool) matches devices to the planned topology using LLDP neighbor data and assigns names automatically, which supports replacing a failed device without any tool.
- **Bulk or line-side flash tools**: production tooling that writes names before installation.

#### Step 8: Application Relationship Establishment

Once names match, the controller resolves each device's MAC address (DCP Identify by name), assigns the IP if needed, and opens an AR.

```mermaid
sequenceDiagram
    participant C as IO Controller
    participant D as IO Device
    C->>D: DCP Identify (NameOfStation)
    D-->>C: DCP Identify Response (MAC, IP, IDs)
    C->>D: DCP Set IP (if not yet set)
    C->>D: RPC Connect Request (AR, IOCR, AlarmCR, ExpectedSubmodule blocks)
    D-->>C: Connect Response (module diff, CR confirmations)
    C->>D: RPC Write (parameter records, index 100 etc.)
    D-->>C: Write Response
    C->>D: RPC Control (Parameter End)
    D-->>C: Control Response
    D->>C: RPC Control (Application Ready)
    C-->>D: Control Response
    C->>D: Cyclic RT frames (output data, IOPS)
    D->>C: Cyclic RT frames (input data, IOPS)
```

If the *expected* configuration from the GSDML file does not match the device's *real* configuration, the Connect Response includes a module difference block. The AR may still come up, but the affected submodules are flagged as wrong or missing, and diagnosis or plug alarms are raised.

---

### Validation of GSDML Files

Validate before distribution and before importing into a project.

1. **XSD validation** against the schema for the declared version.
2. **PI GSDML Checker**: PI publishes a tool that goes beyond XSD and checks semantic rules (for example, slot ranges, text references, consistency of IO lengths, MAU types). It is part of the certification toolchain.
3. **Engineering tool import**: a real import test in the target tools, since tools may be stricter or more lenient (behavior may vary by tool version).

#### Python Example: XSD Validation and Summary

```python
#!/usr/bin/env python3
"""
Validate a GSDML file against an XSD and print a module/submodule summary.
Requires: pip install lxml
Usage: python gsdml_inspect.py device.xml GSDML-DeviceProfile-V2.4.xsd
"""
import sys
from lxml import etree

NS = {"g": "http://www.profibus.com/GSDML/2003/11/DeviceProfile"}


def validate(xml_path: str, xsd_path: str) -> bool:
    schema = etree.XMLSchema(etree.parse(xsd_path))
    doc = etree.parse(xml_path)
    ok = schema.validate(doc)
    if not ok:
        for err in schema.error_log:
            print(f"[XSD] line {err.line}: {err.message}")
    return ok


def text_lookup(root):
    """Build TextId -> primary language text map."""
    texts = {}
    for t in root.xpath("//g:ExternalTextList/g:PrimaryLanguage/g:Text", namespaces=NS):
        texts[t.get("TextId")] = t.get("Value")
    return texts


def summarize(xml_path: str) -> None:
    root = etree.parse(xml_path).getroot()
    texts = text_lookup(root)

    ident = root.find(".//g:DeviceIdentity", NS)
    print(f"VendorID={ident.get('VendorID')}  DeviceID={ident.get('DeviceID')}")

    for dap in root.xpath("//g:DeviceAccessPointItem", namespaces=NS):
        interval = int(dap.get("MinDeviceInterval", "0"))
        print(f"\nDAP {dap.get('ID')}: slots={dap.get('PhysicalSlots')} "
              f"minCycle={interval * 31.25:.2f} us "
              f"ident={dap.get('ModuleIdentNumber')}")
        io = dap.find("g:IOConfigData", NS)
        if io is not None:
            print(f"  Max in={io.get('MaxInputLength')} out={io.get('MaxOutputLength')}")
        for rt in dap.xpath(".//g:InterfaceSubmoduleItem/@SupportedRT_Classes", namespaces=NS):
            print(f"  RT classes: {rt}")

    print("\nModules:")
    for mod in root.xpath("//g:ModuleList/g:ModuleItem", namespaces=NS):
        name_id = mod.xpath("g:ModuleInfo/g:Name/@TextId", namespaces=NS)
        name = texts.get(name_id[0], name_id[0]) if name_id else "?"
        print(f"  {mod.get('ID')} ident={mod.get('ModuleIdentNumber')} name='{name}'")
        for sub in mod.xpath(".//g:VirtualSubmoduleItem", namespaces=NS):
            in_len = out_len = 0
            for tag, target in (("Input", "in"), ("Output", "out")):
                for item in sub.xpath(f".//g:{tag}/g:DataItem", namespaces=NS):
                    size = {"Unsigned8": 1, "Integer8": 1, "Unsigned16": 2,
                            "Integer16": 2, "Unsigned32": 4, "Integer32": 4,
                            "Float32": 4}.get(item.get("DataType"), 0)
                    if target == "in":
                        in_len += size
                    else:
                        out_len += size
            print(f"    sub {sub.get('ID')} ident={sub.get('SubmoduleIdentNumber')} "
                  f"in={in_len}B out={out_len}B "
                  f"params={len(sub.xpath('.//g:ParameterRecordDataItem', namespaces=NS))}")


if __name__ == "__main__":
    xml_file = sys.argv[1]
    if len(sys.argv) > 2:
        print("Schema valid:", validate(xml_file, sys.argv[2]))
    summarize(xml_file)
```

This script maps only a few common `DataType` values, so it is a demonstration and not a complete size calculator. Types such as `VisibleString`, `OctetString`, or bit-level items require extra handling using their `Length` attribute.

---

### Text, Graphics and Localization

- All user-visible strings live in `ExternalTextList`. `PrimaryLanguage` (English) is required, and additional `Language` elements (`xml:lang="de"`, `"fr"`, and so on) are optional.
- If a `TextId` is missing in a secondary language, tools normally fall back to the primary language text [Inference, tool behavior varies].
- `GraphicsList` binds identifiers to bitmap or image files. Tools display the icon in the catalog and hardware view.
- `CategoryList` and `CategoryRef` organize modules into catalog folders such as "Digital Input" or "Analog Output".

---

### Parameterization Details

Parameter records are the main way engineers configure device behavior through GSDML.

| Attribute | Meaning |
| --- | --- |
| `ParameterRecordDataItem@Index` | Record index to write (vendor-specific range 0x0000 to 0x7FFF; standard-defined indices lie elsewhere) |
| `Length` | Record length in bytes |
| `TransferSequence` | Order when several records are written |
| `Ref@DataType` | `Bit`, `BitArea`, `Unsigned8`, `Unsigned16`, `Integer32`, `Float32`, `VisibleString`, and others |
| `Ref@ByteOffset` / `BitOffset` | Position within the record |
| `Ref@DefaultValue` | Initial value proposed in the tool |
| `Ref@AllowedValues` | Range or list of permitted values |
| `Ref@Changeable` / `Visible` | Whether the engineer may edit or even see the parameter |
| `ValueItem` / `Assign` | Maps numeric values to selectable text, producing dropdowns |

Parameters are written after Connect and before *Parameter End*. A device may reject a record, in which case the write response carries error codes and the AR setup fails.

Related **standard-defined records** are not described in GSDML but are always available, for example I&M0 (identification and maintenance data, record index 0xAFF0), which reports vendor, order number, serial number and hardware and software revisions, and I&M1 to I&M4 for user-writable fields (tag function, location, date, description).

---

### Shared Device, MRP and Other Feature Declarations

GSDML advertises optional capabilities the tool must respect.

| Feature | GSDML indication | Engineering consequence |
| --- | --- | --- |
| Media Redundancy Protocol (MRP) | `MediaRedundancy` element, `SupportedRole` (client, manager) | Tool offers a ring configuration and roles |
| Shared Device | `SharedDeviceSupported="true"` | Submodules can be assigned to different controllers |
| System Redundancy (S2, R1, R2) | `SystemRedundancy` element | Redundant controller pairs supported |
| IRT | `SupportedRT_Classes` includes `RT_CLASS_3` | Topology, isochronous mode and sync domain configuration |
| Fast Start-Up (FSU) | `PowerOnToCommReady`, `DCP_FastStartup` [Inference on exact attribute names, verify against the schema] | Shorter device restart time |
| PROFIsafe | `PROFIsafeSupported="true"` on submodule | Safety parameter record and F-parameters |
| Isochronous mode | `IsochroneModeSupported` on submodule | Application synchronization to bus cycle |

---

### Common Problems and Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| GSDML import rejected | Schema version newer than the tool supports, or malformed XML | Use an older GSDML, update the tool, or validate against the XSD |
| Device not visible in catalog | Category or family definition missing, or hardware catalog not refreshed | Check `CategoryList`, refresh or reinstall |
| Device not found by DCP | Wrong subnet segment, switch blocking multicast, device already named | Check Layer 2 connectivity, use DCP Identify in Wireshark (`pn_dcp` filter) |
| "Name of station mismatch" | Configured name differs from device flash | Re-run *Assign device name* |
| AR up but red diagnostic on module | Module difference (wrong or missing ident number) | Compare plugged hardware with configuration, check GSDML revision |
| Connect rejected | Timing (update time below device capability), data length beyond `IOConfigData`, or unsupported feature | Increase update time, reduce data, check RT class |
| Parameter write fails | Value outside allowed range, or wrong record length | Compare record definition with the firmware version |
| Device works with one tool, not another | Tool-specific interpretation of optional attributes | Test with the PI-conformant tool, request updated GSDML from vendor |

**Wireshark tips** (behavior may vary by dissector version): use the display filters `pn_dcp` for discovery, `pn_io` for RPC connect and record traffic, and `pn_rt` (or `pn_io && !pn_rt`) to separate cyclic from acyclic traffic.

---

### Design Guidance for Vendors Writing GSDML Files

1. Start from the PI-provided template and the schema for the target version, and keep the GSDML version as low as the device features permit for maximum tool compatibility.
2. Keep ident numbers stable. Changing a `ModuleIdentNumber` between firmware releases makes existing projects incompatible.
3. Set `MinDeviceInterval` conservatively, based on measured worst-case device processing time. Untested values can cause spurious AR aborts.
4. Populate `IOConfigData` to match true capacity, since tools use it for pre-download consistency checks.
5. Provide English text in `PrimaryLanguage` for every `TextId`, and add local languages as needed.
6. Version the file name by date, and reflect firmware compatibility in `SoftwareRelease`.
7. Run the PI GSDML Checker as part of continuous integration, and repeat during conformance testing (certification is performed by PI test labs).

---

### Conclusion

GSDML decouples device vendors from engineering tool vendors: the XML file carries identity, capabilities, module structure, IO data layout and parameter definitions. The engineering workflow imports this description, builds a project with topology, module selection, parameters and timing, and downloads only the derived configuration to the controller. At runtime, the controller matches expected against real configuration during AR establishment. Reliable projects depend on schema-valid GSDML files, stable ident numbers, correct name assignment through DCP, and timing values within the limits the device declares.

**Related Topics**

- PROFINET Device Naming and DCP (Discovery and Configuration Protocol)
- PROFINET Application Relationship (AR), IO CR and Alarm CR
- PROFINET Conformance Classes A, B, C and Certification Testing
- Identification and Maintenance (I&M) Data
- Topology Detection with LLDP and Topology-Based Naming
- MRP (Media Redundancy Protocol) Configuration
- IRT Engineering and Sync Domains
- PROFIsafe Parameterization
- Shared Device and Shared Input Configurations
- Diagnosis and Alarms (Channel, Extended Channel, Qualified Channel Diagnosis)
- PROFINET Device Stack Integration (GSDML-driven code generation)
- Wireshark Analysis of PROFINET Traffic