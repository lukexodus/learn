## EtherCAT Slave Information Files (ESI)


An EtherCAT Slave Information (ESI) file is an XML document that describes the capabilities and default configuration of an EtherCAT slave (SubDevice) *type*. Configuration tools and masters (MainDevices) read ESI files to learn which process data a device offers, how its SyncManagers and FMMUs must be set up, which mailbox protocols it supports, which Distributed Clocks (DC) modes it offers, and which startup commands are required. With the ESI, a network can be configured **offline**, before any hardware is connected. The format is specified in ETG.2000 (EtherCAT Slave Information Specification), with an XML schema (XSD) published by the EtherCAT Technology Group (ETG). Details in this document should be verified against the current ETG.2000 revision and the device manufacturer's documentation.

### Purpose and Role

**Key Points**

- The ESI is a **device-type description**, one file (or one file with many `<Device>` entries) per vendor product family. It is not a description of a concrete network.
- The **ENI** (EtherCAT Network Information) file, in contrast, describes a specific network: the slaves in order, their configured settings, startup commands, and the process image layout. Configuration tools typically **generate the ENI from ESI files** plus the user's choices.
- The ESI serves as the counterpart of the **SII EEPROM** on the slave, but with far more information. The SII holds only a compact subset (identity, mailbox defaults, basic SM/FMMU settings, and for simple slaves a fixed PDO layout).
- ESI files are supplied by the device vendor, usually as a download, and can be shared through the ETG.
- Each slave type is identified by **Vendor ID**, **Product Code**, and **Revision Number**, which must match the identity read from the slave for the ESI to apply.

| Artifact | Scope | Content | Produced by |
| --- | --- | --- | --- |
| **SII EEPROM** | Physical slave | Identity, mailbox defaults, SM/FMMU defaults, string data, optional fixed PDOs | Vendor (programmed into the device) |
| **ESI** | Device type | Full capability description in XML | Vendor |
| **ENI** | One network | Ordered slave list, configuration, startup commands, process image | Configuration tool |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="sans-serif" font-size="12">
<title>ESI and ENI Configuration Flow (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">ESI to ENI Configuration Flow (svg_diagram)</text>
<rect x="20" y="70" width="130" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="97" text-anchor="middle">Vendor ESI files</text>
<text x="85" y="114" text-anchor="middle">(XML, per device)</text>
<rect x="220" y="70" width="150" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="295" y="97" text-anchor="middle">Configuration Tool</text>
<text x="295" y="114" text-anchor="middle">(offline or online scan)</text>
<rect x="440" y="70" width="130" height="60" fill="#dcfce7" stroke="#166534" />
<text x="505" y="97" text-anchor="middle">ENI file</text>
<text x="505" y="114" text-anchor="middle">(one network)</text>
<rect x="630" y="70" width="110" height="60" fill="#fce7f3" stroke="#9d174d" />
<text x="685" y="97" text-anchor="middle">Master</text>
<text x="685" y="114" text-anchor="middle">runtime</text>
<line x1="150" y1="100" x2="220" y2="100" stroke="#111" stroke-width="2" marker-end="url(#a)" />
<line x1="370" y1="100" x2="440" y2="100" stroke="#111" stroke-width="2" marker-end="url(#a)" />
<line x1="570" y1="100" x2="630" y2="100" stroke="#111" stroke-width="2" marker-end="url(#a)" />
<rect x="220" y="170" width="150" height="50" fill="#ede9fe" stroke="#5b21b6" />
<text x="295" y="192" text-anchor="middle">Slave SII EEPROM</text>
<text x="295" y="208" text-anchor="middle">(identity, read online)</text>
<line x1="295" y1="170" x2="295" y2="130" stroke="#111" stroke-dasharray="4,3" marker-end="url(#a)" />
</svg>

### File Structure

An ESI file is an XML document whose root element is `EtherCATInfo`. The principal elements are:

| Element | Purpose |
| --- | --- |
| `EtherCATInfo` | Root; carries the `Version` attribute (ESI schema version) |
| `Vendor` | Vendor ID, name, and optional vendor image |
| `Descriptions` | Container for groups, devices, and modules |
| `Groups` / `Group` | Device grouping for display in configuration tools (name, type, icon) |
| `Devices` / `Device` | One entry per device type and revision |
| `Modules` / `Module` | Module descriptions for modular devices (ETG.5001) |

Skeleton:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<EtherCATInfo xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
              xsi:noNamespaceSchemaLocation="EtherCATInfo.xsd"
              Version="1.2">
  <Vendor>
    <Id>#x00000999</Id>
    <Name>Example Vendor GmbH</Name>
  </Vendor>
  <Descriptions>
    <Groups>
      <Group SortOrder="1">
        <Type>ExampleIO</Type>
        <Name LcId="1033">Example I/O</Name>
      </Group>
    </Groups>
    <Devices>
      <Device Physics="YY">
        <Type ProductCode="#x00001234" RevisionNo="#x00010000">EX-1008</Type>
        <Name LcId="1033">EX-1008 8-Channel Digital Input</Name>
        <GroupType>ExampleIO</GroupType>
        <Fmmu>Inputs</Fmmu>
        <Sm StartAddress="#x1000" ControlByte="#x26" Enable="1">Inputs</Sm>
        <TxPdo Fixed="1" Mandatory="1" Sm="0">
          <Index>#x1A00</Index>
          <Name>DI Channels</Name>
          <Entry>
            <Index>#x6000</Index>
            <SubIndex>1</SubIndex>
            <BitLen>1</BitLen>
            <Name>Input 1</Name>
            <DataType>BOOL</DataType>
          </Entry>
        </TxPdo>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

Numeric values are commonly written in hexadecimal with the prefix `#x` (for example `#x1A00`). Element names, attributes, and defaults are defined by the schema; the example above is illustrative and simplified.

### Vendor and Device Identification

The `Type` element of a `Device` carries the identity that a master matches against the slave's SII contents:

| Attribute / element | Meaning |
| --- | --- |
| `Vendor/Id` | Vendor ID assigned by ETG |
| `Type@ProductCode` | Vendor-defined product code |
| `Type@RevisionNo` | Revision number; matching may be exact or masked, depending on the tool |
| `Type@CheckRevisionNo` | Optional; controls how strictly the revision is compared |
| `Type@TcSmClass` | Optional tool-specific hint (for example, a TwinCAT device class) |
| `Physics` | Physical layer per port: `Y` (100BASE-TX/MII), `K` (EBUS), and others; one character per port |

**Physics example**: `Physics="YY"` describes a two-port device where both ports use Ethernet (100BASE-TX). `Physics="KY"` would describe a device with an EBUS port and an Ethernet port. [Unverified: verify the full list of physics codes in ETG.2000.]

Revision handling is a common source of errors. If a slave's revision does not match any `Device` entry, tools may refuse to configure it, fall back to a similar revision with a warning, or ask for an updated ESI.

### Mailbox Description

| Element | Purpose |
| --- | --- |
| `Mailbox` | Container for mailbox protocol support |
| `Mailbox/CoE` | Flags such as `SdoInfo`, `PdoAssign`, `PdoConfig`, `CompleteAccess`, `PdoUpload`, `StartupCheck` |
| `Mailbox/FoE` | File access over EtherCAT is supported |
| `Mailbox/EoE` | Ethernet over EtherCAT is supported (with IP/MAC options) |
| `Mailbox/SoE`, `AoE`, `VoE` | Support flags for the other protocols |
| `Sm` entries with `MailboxOut`/`MailboxIn` | Default mailbox SyncManager addresses and sizes |
| `Mailbox@DataLinkLayer` | Whether the mailbox uses the data link layer repeat service |
| `Mailbox/Timeout` | Request and response timeouts |

The CoE flags tell the master what it may do at runtime. For example, `PdoAssign="1"` means the master may write 0x1C12/0x1C13 to select PDOs, `PdoConfig="1"` means PDO mapping entries can be edited, and `CompleteAccess="1"` allows single-transfer access to whole objects.

```xml
<Mailbox DataLinkLayer="true">
  <CoE SdoInfo="true" PdoAssign="false" PdoConfig="false"
       CompleteAccess="true" PdoUpload="true"/>
  <FoE/>
</Mailbox>
```

### SyncManager and FMMU Description

| Element | Purpose |
| --- | --- |
| `Sm` | Default SyncManager configuration: `StartAddress`, `DefaultSize`, `MinSize`, `MaxSize`, `ControlByte`, `Enable`, and a content string (`MBoxOut`, `MBoxIn`, `Outputs`, `Inputs`) |
| `Fmmu` | Declares an FMMU and its use (`Outputs`, `Inputs`, `MBoxState`) |

The **ControlByte** encodes SyncManager mode and direction, as it will be written to the SyncManager control register. Common values are `#x26` (3-buffer mode, ECAT write, PDI read: typically outputs) and `#x22` (3-buffer mode, ECAT read, PDI write: typically inputs), and `#x26`/`#x22` for the mailbox pair are replaced by 1-buffer values such as `#x26` (mailbox out) and `#x22` (mailbox in). Exact control byte values depend on the mode and the direction, and must be taken from the device ESI. [Unverified: verify bit fields against the ESC SyncManager register definition in the ESC data sheet.]

```xml
<Sm StartAddress="#x1000" DefaultSize="128" ControlByte="#x26" Enable="1">MBoxOut</Sm>
<Sm StartAddress="#x1080" DefaultSize="128" ControlByte="#x22" Enable="1">MBoxIn</Sm>
<Sm StartAddress="#x1100" ControlByte="#x64" Enable="1">Outputs</Sm>
<Sm StartAddress="#x1400" ControlByte="#x20" Enable="1">Inputs</Sm>
<Fmmu>Outputs</Fmmu>
<Fmmu>Inputs</Fmmu>
<Fmmu>MBoxState</Fmmu>
```

The `MBoxState` FMMU maps the mailbox-full status bit of SM1 into the process image so the master can detect a pending response without additional polling datagrams.

### Process Data Description: RxPdo and TxPdo

PDOs are described with `RxPdo` (received by the slave, outputs) and `TxPdo` (transmitted by the slave, inputs) elements.

| Attribute / element | Meaning |
| --- | --- |
| `Index` | PDO mapping object index (0x1600 to 0x17FF for RxPDO, 0x1A00 to 0x1BFF for TxPDO) |
| `Name` | Human-readable name |
| `Entry` | One mapped object (`Index`, `SubIndex`, `BitLen`, `Name`, `DataType`); an entry with `Index` 0 is a **gap** (padding) |
| `@Fixed` | If `1`, the mapping (entries) cannot be changed |
| `@Mandatory` | If `1`, the PDO is always active and cannot be removed from the assignment |
| `@Sm` | Number of the SyncManager the PDO is assigned to |
| `@Fixed`/`@Mandatory` combinations | Distinguish fixed, selectable, and variable PDOs |
| `Exclude` | Lists PDO indices that cannot be active at the same time |
| `@OSFac`, `@OSMin`, `@OSMax`, `@OSIndexInc` | Oversampling parameters for PDOs that can repeat entries |

```xml
<RxPdo Fixed="0" Mandatory="1" Sm="2">
  <Index>#x1600</Index>
  <Name>Drive Outputs</Name>
  <Entry>
    <Index>#x6040</Index><SubIndex>0</SubIndex><BitLen>16</BitLen>
    <Name>Controlword</Name><DataType>UINT</DataType>
  </Entry>
  <Entry>
    <Index>#x607A</Index><SubIndex>0</SubIndex><BitLen>32</BitLen>
    <Name>Target position</Name><DataType>DINT</DataType>
  </Entry>
</RxPdo>
<TxPdo Fixed="0" Mandatory="1" Sm="3">
  <Index>#x1A00</Index>
  <Name>Drive Inputs</Name>
  <Entry>
    <Index>#x6041</Index><SubIndex>0</SubIndex><BitLen>16</BitLen>
    <Name>Statusword</Name><DataType>UINT</DataType>
  </Entry>
  <Entry>
    <Index>#x6064</Index><SubIndex>0</SubIndex><BitLen>32</BitLen>
    <Name>Position actual value</Name><DataType>DINT</DataType>
  </Entry>
</TxPdo>
```

The resulting process image length of a SyncManager is the sum of the bit lengths of all active entries:

$$L_{SM} = \sum_{PDO\ active}\ \sum_{entry} BitLen$$

For the two PDOs above, outputs are $16 + 32 = 48$ bits (6 bytes) and inputs are $16 + 32 = 48$ bits (6 bytes).

**Fixed, selectable, and variable PDOs in the ESI**

| Type | ESI expression | Master behavior |
| --- | --- | --- |
| Fixed | `Fixed="1"` | Mapping cannot change; PDO is used as described |
| Selectable | Several PDOs with `Mandatory="0"`; `Exclude` used where needed | Master or tool chooses which PDOs go into 0x1C12/0x1C13 |
| Variable | `Fixed="0"` with `PdoConfig` enabled in CoE flags | Entries can be edited (subindex 0 to 0, edit entries, restore count) |

### Object Dictionary Description

The optional `Dictionary` element (under `Profile`) describes the CoE object dictionary of the device:

| Element | Purpose |
| --- | --- |
| `Profile/ProfileNo` | Device profile number (for example, 5001 for modular devices, 402 for drives) |
| `Profile/Dictionary/DataTypes` | Data type definitions, including structured types (`SubItem`) and arrays |
| `Profile/Dictionary/Objects` | Object entries with `Index`, `Name`, `Type`, `BitSize`, `Info` (default value, min, max), and `Flags` |
| `Flags/Access` | `ro`, `wo`, `rw`, plus write restrictions per state (`WriteRestrictions`) |
| `Flags/PdoMapping` | `R` (RxPDO mappable), `T` (TxPDO mappable), `RT` (both), or none |
| `Flags/Category` | `m` (mandatory), `o` (optional), `c` (conditional) |
| `Flags/Backup` | `1` if the object should be included in backup and restore |
| `Flags/Setting` | `1` if the object is a device setting |

```xml
<Profile>
  <ProfileNo>402</ProfileNo>
  <Dictionary>
    <DataTypes>
      <DataType><Name>UINT</Name><BitSize>16</BitSize></DataType>
      <DataType><Name>DINT</Name><BitSize>32</BitSize></DataType>
    </DataTypes>
    <Objects>
      <Object>
        <Index>#x6040</Index>
        <Name>Controlword</Name>
        <Type>UINT</Type>
        <BitSize>16</BitSize>
        <Info><DefaultData>0000</DefaultData></Info>
        <Flags>
          <Access>rw</Access>
          <PdoMapping>R</PdoMapping>
        </Flags>
      </Object>
    </Objects>
  </Dictionary>
</Profile>
```

`DefaultData` is expressed as a hexadecimal byte string in little-endian order. Offline configuration tools use this description to present objects and to validate PDO mapping without an SDO Information upload from real hardware.

### Distributed Clocks Description

The `Dc` element lists the DC operation modes the device offers. Each `OpMode` contains the register values and timing hints the master needs.

| Element | Purpose |
| --- | --- |
| `OpMode/Name` | Identifier used by tools (for example, `FreeRun`, `DC`, `SM-Synchron`) |
| `OpMode/Desc` | Human-readable description |
| `OpMode/AssignActivate` | 16-bit value written to the DC Activation registers to enable SYNC generation (for example `#x0300` for SYNC0, `#x0700` for SYNC0 and SYNC1); `#x0000` for no DC |
| `OpMode/CycleTimeSync0` | SYNC0 cycle time; the `Factor` attribute expresses the multiple of the master cycle time, and a non-zero value gives a fixed time in ns |
| `OpMode/ShiftTimeSync0` | Shift of SYNC0 relative to the master cycle or a fixed value |
| `OpMode/CycleTimeSync1` | SYNC1 cycle time or delay relative to SYNC0 |
| `OpMode/ShiftTimeSync1` | Shift of SYNC1 |

```xml
<Dc>
  <OpMode>
    <Name>DC</Name>
    <Desc>DC-Synchron</Desc>
    <AssignActivate>#x0300</AssignActivate>
    <CycleTimeSync0 Factor="1">0</CycleTimeSync0>
    <ShiftTimeSync0 Input="1">0</ShiftTimeSync0>
  </OpMode>
  <OpMode>
    <Name>FreeRun</Name>
    <Desc>Free Run</Desc>
    <AssignActivate>#x0000</AssignActivate>
  </OpMode>
</Dc>
```

**Cycle time calculation**: if `CycleTimeSync0 Factor="2"` with value `0` and the master cycle is 1 ms, the tool sets

$$T_{SYNC0} = Factor \cdot T_{master} = 2 \cdot 1\ \text{ms} = 2\ \text{ms}$$

If a non-zero value is given (for example `125000`), the tool writes that fixed value in nanoseconds. Whether a given combination is legal also depends on the minimum cycle time in object 0x1C32:5.

### Startup Commands

The `Mailbox/CoE/InitCmds` element (and equivalent `Mailbox/EoE/InitCmds`, `Mailbox/SoE/InitCmds`) holds **default startup commands**. Additionally, `InitCmds` can appear directly under `Device` to describe register (ESC) writes. Each command belongs to one or more state transitions.

| Element | Purpose |
| --- | --- |
| `InitCmd` | One command |
| `Transition` | State transitions during which the command is executed: `IP`, `PS`, `SO`, `SP`, `OS`, `OP`, and others |
| `Index` / `SubIndex` / `Data` | CoE SDO write target and value (hexadecimal, little-endian) |
| `Comment` | Explanation shown in tools |
| `Timeout` | Timeout for the command |
| `Requires` | `cs` (complete access) for Complete Access writes |
| `OpMode` | Restricts the command to a DC operation mode |

```xml
<Mailbox>
  <CoE SdoInfo="true" PdoAssign="true" PdoConfig="true" CompleteAccess="true"/>
  <InitCmds>
    <InitCmd>
      <Transition>PS</Transition>
      <Index>#x6060</Index>
      <SubIndex>0</SubIndex>
      <Data>08</Data>
      <Comment>Modes of operation = Cyclic Synchronous Position (8)</Comment>
    </InitCmd>
  </InitCmds>
</Mailbox>
```

Startup commands execute in the order listed, at the moment of the named transition. For example, a command with transition `PS` runs when the master requests Safe-Op from Pre-Op. The tool copies applicable commands into the ENI, and the master executes them at runtime.

### Modular Devices (ETG.5001)

Modular devices, such as bus couplers with a variable number of I/O modules, use the **Modular Device Profile**:

- The `Modules` element defines module types, each with its own PDOs, object dictionary entries, and slot-dependent index offsets.
- The `Device` refers to allowed modules through `Slots` (with `SlotGroup`, `MinSlots`, `MaxSlots`, and module lists).
- Object indices for a module in slot $n$ are derived from a base index and a fixed increment:

$$Index_{slot\ n} = Index_{base} + n \cdot Increment$$

- The device reports its actual module configuration at runtime through objects such as 0xF000 (Modular Device Profile), 0xF030 (configured module ident list), and 0xF050 (detected module ident list), allowing the master to compare configured against detected modules.

[Unverified: verify object numbers and ident-list semantics against ETG.5001.]

### The ESI Cache and Configuration Tools

| Tool or master | Typical ESI handling |
| --- | --- |
| **TwinCAT** | ESI files stored in the `TwinCAT\3.1\Config\Io\EtherCAT` directory; tool scans and re-reads them on start or reload |
| **Other engineering tools** | Import ESI files into a device repository; generate ENI export |
| **SOEM (Simple Open EtherCAT Master)** | Does not require ESI files; it reads the SII EEPROM and, for CoE devices, can read PDO mappings via SDO. ESI or ENI files can be used with additional tooling. |
| **IgH EtherCAT Master** | Configuration through application code or the `ethercat` tool (for example `ethercat cstruct` generates code from an online scan); ESI/ENI files are not required by the core master |
| **Commercial masters** (for example acontis EC-Master) | Import ENI files generated by an ESI-aware configurator |

Directory locations, import commands, and supported ESI schema versions differ between products and versions; consult the documentation of the tool in use.

### Working with ESI Files: Practical Steps

1. **Obtain the ESI** from the device vendor. Verify that the file version matches the firmware revision on the device.
2. **Import** it into the configuration tool's device repository.
3. **Add the device** to the network offline, or **scan** the network online so the tool matches Vendor ID, Product Code, and Revision to the ESI.
4. **Select PDOs** and set variable mappings where the ESI allows them.
5. **Choose the DC operation mode** and cycle time.
6. **Review startup commands** and add project-specific ones.
7. **Export the ENI** (if the master requires it) and download it to the master.
8. **Validate** by taking the network to Op and checking for AL Status Codes and working counter mismatches.

### Programmatic ESI Parsing Example

The following Python sketch reads device identity and PDO layouts from an ESI file. It is illustrative and simplified; real ESI files contain many optional elements and vendor extensions.

```python
import xml.etree.ElementTree as ET

def parse_int(text):
    text = text.strip()
    if text.startswith("#x"):
        return int(text[2:], 16)
    return int(text)

def summarize_esi(path):
    root = ET.parse(path).getroot()
    vendor_id = parse_int(root.find("Vendor/Id").text)
    print(f"Vendor ID: 0x{vendor_id:08X}")

    for dev in root.findall("Descriptions/Devices/Device"):
        t = dev.find("Type")
        name = dev.find("Name").text
        pc = parse_int(t.get("ProductCode"))
        rev = parse_int(t.get("RevisionNo"))
        print(f"\nDevice: {name}  PC=0x{pc:08X}  REV=0x{rev:08X}")

        for tag, label in (("RxPdo", "Outputs"), ("TxPdo", "Inputs")):
            total_bits = 0
            for pdo in dev.findall(tag):
                idx = parse_int(pdo.find("Index").text)
                bits = sum(int(e.find("BitLen").text) for e in pdo.findall("Entry"))
                total_bits += bits
                print(f"  {label} PDO 0x{idx:04X}: {bits} bits")
            print(f"  Total {label}: {total_bits} bits ({(total_bits + 7) // 8} bytes)")

if __name__ == "__main__":
    summarize_esi("example_esi.xml")
```

**Output** (illustrative)

```text
Vendor ID: 0x00000999

Device: EX-1008 8-Channel Digital Input  PC=0x00001234  REV=0x00010000
  Inputs PDO 0x1A00: 1 bits
  Total Inputs: 1 bits (1 bytes)
```

### Validation and Versioning

- **Schema validation**: ESI files should validate against the ETG-provided XSD (`EtherCATInfo.xsd` and related schema files). Validation catches malformed elements but not semantic errors.
- **ETG ESI validator**: ETG provides tools and checklists for verifying ESI content against the device (for example, comparing object dictionary and PDO descriptions with real behavior).
- **ESI version attribute**: The `Version` attribute of `EtherCATInfo` declares the ESI specification version used. Newer schema versions add elements (for example, extra Distributed Clocks or modular-device information). Older tools may ignore or reject unknown elements.
- **Revision management**: A new hardware or firmware revision that changes PDOs, objects, or timing normally requires a **new `Device` entry** (new revision number) rather than editing the old one, so existing projects continue to match.
- **ESI and SII consistency**: Values in the SII EEPROM (identity, mailbox sizes, default SM addresses) must match the ESI. Mismatches are a frequent cause of failing Init to Pre-Op transitions.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Tool reports "device not found" or unknown revision | ESI revision does not match the slave's SII revision | Read Vendor ID, Product Code, and Revision (SII words 0x0008 to 0x000B) and compare with the ESI `Type` element |
| Init to Pre-Op fails with mailbox-related AL Status Code (0x0016) | Mailbox SM addresses or sizes in the ESI differ from the firmware | Compare `Sm` entries and mailbox `DefaultSize` with the SII and the firmware |
| Pre-Op to Safe-Op fails with 0x0017, 0x001D to 0x001E, or 0x0024/0x0025 | PDO mapping or SM size in the ENI conflicts with the device | Recompute total bit lengths; verify `Fixed` and `Exclude` rules |
| SDO abort 0x06020000 on a startup command | Object does not exist for this revision | Check the ESI dictionary against the actual device |
| Process data offset shifted | PDO selection changed after the process image was built | Rebuild the image; verify 0x1C12/0x1C13 |
| DC sync error codes (0x0030 to 0x0037) | `AssignActivate` or cycle factor illegal for the chosen master cycle | Compare `CycleTimeSync0` against 0x1C32:5 minimum cycle time |
| Tool ignores part of the ESI | Unsupported ESI schema version or unknown vendor extension | Check the `Version` attribute and tool release notes |

### Design Considerations

**Key Points**

- Treat the ESI as part of the **product**: version it together with firmware and hardware revisions.
- Keep the ESI, SII EEPROM contents, and actual firmware object dictionary consistent. Automated comparison of an SDO Information upload against the ESI helps catch drift.
- Describe DC modes accurately, including minimum cycle time and shift constraints, so tools do not generate illegal configurations.
- Mark PDOs `Fixed` only when the firmware truly cannot change them, and state `Exclude` rules explicitly when PDOs conflict.
- Provide meaningful `Name` and `Comment` strings, including localized names using `LcId`, since they appear directly in engineering tools.
- Include startup commands that are truly required by the device; leave application-specific parameters to the user.
- Test the ESI with several configuration tools and masters, since tool interpretation of optional elements can differ.
- Tool behavior, supported schema versions, and handling of optional or vendor-specific elements vary by product and version.

### Common Pitfalls

- **Editing a released ESI without changing the revision**: Existing projects silently receive different descriptions, causing configuration mismatches.
- **Hexadecimal formatting errors**: Missing `#x` prefix or wrong byte order in `DefaultData` and `Data` elements.
- **Byte order mistakes**: Data strings are little-endian; writing `0800` instead of `08` for an 8-bit object changes the write length.
- **Wrong SM control bytes or sizes**: Cause failed SyncManager configuration and AL Status Code 0x0017.
- **Inconsistent PDO entry lengths**: Entry bit lengths that do not match the object's data type cause mapping aborts (SDO abort 0x06040042 or 0x06070010).
- **Forgetting gap entries**: Padding to byte boundaries is described with entries whose `Index` is 0; omitting them shifts the process image.
- **Missing `Exclude`**: Allowing incompatible PDO combinations produces devices that fail in Safe-Op.
- **Stale ESI cache**: Configuration tools may cache ESI files; changes on disk may not take effect until the cache is refreshed.
- **Assuming ESI equals ENI**: The ESI does not contain network-specific settings such as slave order or configured startup values.

### Conclusion

The ESI file is the standardized, XML-based description of an EtherCAT slave type. It captures identity, mailbox capabilities, SyncManager and FMMU defaults, PDO layouts, the CoE object dictionary, Distributed Clocks modes, and startup commands, enabling offline engineering, validation, and automatic ENI generation. Reliable systems keep the ESI consistent with the SII EEPROM and firmware, manage revisions carefully, describe DC and PDO constraints accurately, and validate the file against the ETG schema and against real hardware.

**Related Topics**

- EtherCAT Network Information (ENI) Files
- SII EEPROM Structure and Categories
- Modular Device Profile (ETG.5001)
- PDO Mapping and Assignment Objects (0x1600 to 0x1C13)
- Distributed Clocks Operation Modes and 0x1C32 / 0x1C33
- CANopen over EtherCAT (CoE) Object Dictionary
- ETG.2000 Schema and ESI Validation Tools
- Master Configuration Workflows (TwinCAT, EC-Master, IgH, SOEM)
- Startup Commands and State Transitions
- EtherCAT Conformance Test Tool (CTT)