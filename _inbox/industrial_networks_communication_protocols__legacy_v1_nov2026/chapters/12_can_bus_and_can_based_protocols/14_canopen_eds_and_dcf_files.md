## CANopen EDS and DCF Files


### Overview

A CANopen device exposes its functionality through an **Object Dictionary (OD)**, a table of parameters and process data addressed by a 16-bit index and an 8-bit sub-index. Configuration tools, masters and diagnostic software need a machine-readable description of that table before they can talk to a device. CiA 306 (Electronic Data Sheet and Device Configuration File specification) defines a family of INI-style text files for this purpose.

| File type | Extension | Describes | Typical author |
| --- | --- | --- | --- |
| **EDS** (Electronic Data Sheet) | `.eds` | A device **type**: all objects the product supports, with defaults and limits | Device vendor |
| **DCF** (Device Configuration File) | `.dcf` | A **configured instance** of a device: EDS content plus node-specific values | Configuration tool |
| **XDD** (XML Device Description) | `.xdd` | XML-based successor describing devices (CiA 311, ISO 15745-1 based) | Vendor / tool |
| **XDC** (XML Device Configuration) | `.xdc` | XML-based instance configuration (CiA 311) | Configuration tool |
| **CPJ** (Nodelist Project) | `.cpj` | List of nodes in a network and their DCFs | Configuration tool |

**Key Points**

- An EDS is a **static catalog**. It says what a device can do, and it is shipped with the product. It does not say which Node-ID or bit rate a particular unit uses.
- A DCF is an EDS plus **configuration**. It adds the Node-ID, bit rate, PDO mapping, parameter values and network-level information, so that a master can reproduce a working configuration.
- Both use the same section and key syntax. A DCF can be thought of as a superset of an EDS.
- The EDS is a description, not a guarantee. The firmware of an individual unit may differ from its EDS, and tools should verify critical objects by reading them over SDO. Behavior and exact keys may vary by CiA 306 version and tool.
- EDS and DCF files are plain text and are normally kept under version control alongside the project.

### Background Refresher

- **Object Dictionary**: indices `0x1000`–`0x1FFF` hold the communication profile (CiA 301), `0x2000`–`0x5FFF` are manufacturer-specific, and `0x6000`–`0x9FFF` are standardized by device profiles such as CiA 401 (I/O modules) and CiA 402 (drives).
- **Object types**: a single value is a VAR, a table of same-type entries is an ARRAY (sub-index 0 holds the entry count), and a mixed collection is a RECORD.
- **SDO**: a confirmed request/response service for reading and writing OD entries. **PDO**: an unconfirmed real-time frame carrying mapped OD entries. A PDO mapping entry is a 32-bit value `index(16) | sub-index(8) | length in bits(8)`.
- **COB-ID**: the CAN identifier of a CANopen object, for example `0x600 + Node-ID` for an SDO request.
- **Node-ID**: unique address in the range 1–127 within one CANopen network.

### File Format Fundamentals

EDS and DCF files are text files in **INI format**.

- Sections are written as `[SectionName]`.
- Entries are `Key=Value`, one per line.
- Lines starting with `;` are comments.
- Key names and section names are not case sensitive in the specification, but a tool-compatible style (CamelCase keys) is conventional [tool behavior may vary].
- Numbers are written in decimal, hexadecimal with a `0x` prefix (such as `0x1017`), or octal with a leading `0` (the octal form is rarely used and a common source of errors).
- Section names for object dictionary entries use the index in **hexadecimal without prefix**, so object `0x1017` is `[1017]` and sub-index 1 of object `0x1800` is `[1800sub1]`.
- Text values are strings, and boolean-like keys use `0` or `1`.
- Encoding is usually ASCII or UTF-8, and line ends are normally CR/LF on Windows toolchains. Most parsers accept both.

#### Mandatory and Optional Sections

| Section | Content | EDS | DCF |
| --- | --- | --- | --- |
| `[FileInfo]` | File name, version, creation data, description | Mandatory | Mandatory |
| `[DeviceInfo]` | Vendor, product, baud rates, PDO capacity, feature flags | Mandatory | Mandatory |
| `[DummyUsage]` | Which dummy data types may be mapped into PDOs | Optional | Optional |
| `[Comments]` | Free-form comments | Optional | Optional |
| `[MandatoryObjects]` | Index list of mandatory objects | Mandatory | Mandatory |
| `[OptionalObjects]` | Index list of optional objects | Optional | Optional |
| `[ManufacturerObjects]` | Index list of manufacturer-specific objects | Optional | Optional |
| `[<index>]`, `[<index>sub<n>]` | One section per object and sub-object | Mandatory for listed objects | Mandatory |
| `[DeviceComissioning]` | Node-ID, bit rate, net name and other configuration | Not present | Mandatory in DCF |

The spelling `DeviceComissioning` (one `m` in "Comis-") is the historical spelling used in the specification, and tools rely on it exactly [verify against your tool's output].

### `[FileInfo]`

| Key | Meaning | Example |
| --- | --- | --- |
| `FileName` | Name of the file | `sample_io.eds` |
| `FileVersion` | Version of this file (integer) | `1` |
| `FileRevision` | Revision of this file (integer) | `0` |
| `EDSVersion` | EDS specification version used | `4.0` |
| `Description` | Free text | `Digital I/O module` |
| `CreationTime` | Time of creation | `10:15AM` |
| `CreationDate` | Date of creation | `11-07-2026` |
| `CreatedBy` | Author | `Example Vendor` |
| `ModificationTime` / `ModificationDate` / `ModifiedBy` | Latest change info |  |

The date format has historically been `MM-DD-YYYY` with `HH:MMAM/PM` times. Tools may differ, so parsers should be tolerant.

### `[DeviceInfo]`

| Key | Meaning |
| --- | --- |
| `VendorName` | Vendor text |
| `VendorNumber` | Unique CiA-assigned vendor ID (equals object `0x1018:01`) |
| `ProductName` | Product text |
| `ProductNumber` | Vendor-defined product code (equals `0x1018:02`) |
| `RevisionNumber` | Revision (equals `0x1018:03`) |
| `OrderCode` | Order code text |
| `BaudRate_10`, `BaudRate_20`, `BaudRate_50`, `BaudRate_125`, `BaudRate_250`, `BaudRate_500`, `BaudRate_800`, `BaudRate_1000` | `1` if the device supports that bit rate in kbit/s, otherwise `0` |
| `SimpleBootUpMaster` | `1` if the device can act as a simple NMT boot-up master |
| `SimpleBootUpSlave` | `1` if the device supports the simple boot-up as slave |
| `Granularity` | Smallest mappable data-length granularity in bits (commonly 8) |
| `DynamicChannelsSupported` | `1` if dynamic PDO mapping is supported |
| `GroupMessaging` | `1` if group messaging is supported |
| `NrOfRXPDO` | Number of receive PDOs supported |
| `NrOfTXPDO` | Number of transmit PDOs supported |
| `LSS_Supported` | `1` if Layer Setting Services (CiA 305) are supported |

### Object Description Keys

Every object section, and every sub-object section, uses the same set of keys.

| Key | Meaning |
| --- | --- |
| `ParameterName` | Human-readable name |
| `ObjectType` | `0x07` VAR, `0x08` ARRAY, `0x09` RECORD (and `0x02` DOMAIN, `0x05` DEFTYPE, `0x06` DEFSTRUCT) |
| `DataType` | Data type code (see table below) |
| `AccessType` | `ro`, `wo`, `rw`, `rwr` (read-write on process input), `rww` (read-write on process output), `const` |
| `DefaultValue` | Value after reset to defaults |
| `PDOMapping` | `1` if the object can be mapped into a PDO, otherwise `0` |
| `LowLimit` / `HighLimit` | Allowed value range |
| `SubNumber` | For ARRAY and RECORD: number of sub-object sections that follow |
| `CompactSubObj` | For ARRAYs: number of identical sub-objects in a compact description |
| `ObjFlags` | Flags such as `0x1` (refuse writes on download), `0x2` (refuse reads on scan) [CiA 306 detail] |
| `ParameterValue` | **DCF only**: value to be written to the device at configuration |
| `Denotation` | **DCF only**: application-specific label for the object |

#### Data Type Codes

| Code | Type | Code | Type |
| --- | --- | --- | --- |
| `0x0001` | BOOLEAN | `0x0009` | VISIBLE_STRING |
| `0x0002` | INTEGER8 | `0x000A` | OCTET_STRING |
| `0x0003` | INTEGER16 | `0x000B` | UNICODE_STRING |
| `0x0004` | INTEGER32 | `0x000F` | DOMAIN |
| `0x0005` | UNSIGNED8 | `0x0010` | INTEGER24 |
| `0x0006` | UNSIGNED16 | `0x0015` | INTEGER64 |
| `0x0007` | UNSIGNED32 | `0x001B` | UNSIGNED64 |
| `0x0008` | REAL32 | `0x0011` | REAL64 |

### Example: A Minimal EDS Fragment

**Example**

```ini
[FileInfo]
FileName=sample_io.eds
FileVersion=1
FileRevision=0
EDSVersion=4.0
Description=Example 8-in 8-out digital I/O module
CreationTime=10:15AM
CreationDate=11-07-2026
CreatedBy=Example Vendor

[DeviceInfo]
VendorName=Example Vendor
VendorNumber=0x12345678
ProductName=EX-IO8
ProductNumber=0x00010001
RevisionNumber=0x00000001
OrderCode=EX-IO8-001
BaudRate_10=0
BaudRate_20=0
BaudRate_50=1
BaudRate_125=1
BaudRate_250=1
BaudRate_500=1
BaudRate_800=0
BaudRate_1000=1
SimpleBootUpMaster=0
SimpleBootUpSlave=1
Granularity=8
DynamicChannelsSupported=0
GroupMessaging=0
NrOfRXPDO=1
NrOfTXPDO=1
LSS_Supported=0

[MandatoryObjects]
SupportedObjects=3
1=0x1000
2=0x1001
3=0x1018

[OptionalObjects]
SupportedObjects=5
1=0x1017
2=0x1400
3=0x1600
4=0x1800
5=0x1A00

[ManufacturerObjects]
SupportedObjects=0

[1000]
ParameterName=Device Type
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x000F0191
PDOMapping=0

[1001]
ParameterName=Error Register
ObjectType=0x7
DataType=0x0005
AccessType=ro
PDOMapping=1

[1017]
ParameterName=Producer Heartbeat Time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=0
PDOMapping=0

[1018]
ParameterName=Identity Object
ObjectType=0x9
SubNumber=5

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
DefaultValue=0x12345678
PDOMapping=0

[1018sub2]
ParameterName=Product code
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00010001
PDOMapping=0

[1018sub3]
ParameterName=Revision number
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00000001
PDOMapping=0

[1018sub4]
ParameterName=Serial number
ObjectType=0x7
DataType=0x0007
AccessType=ro
PDOMapping=0
```

In this fragment, `[1000]` is a VAR (one value), whereas `[1018]` is a RECORD whose `SubNumber=5` tells a parser to expect five `[1018subN]` sections (sub-indices 0 to 4). Object section ranges in the index lists must contain every object that has a section.

### Special Value Syntax

#### `$NODEID`

PDO COB-IDs depend on the Node-ID, which is not known when the EDS is written. The EDS therefore stores a symbolic expression:

```ini
[1800sub1]
ParameterName=COB-ID used by TPDO
ObjectType=0x7
DataType=0x0007
AccessType=rw
DefaultValue=$NODEID+0x180
PDOMapping=0
```

A configuration tool replaces `$NODEID` with the actual Node-ID when it generates a DCF. For Node 5, the value becomes `0x185`. Arithmetic is limited to addition of the form `$NODEID+<number>` in most tools.

Bit 31 of a PDO COB-ID marks the PDO as invalid. A disabled PDO's default can therefore be written as:

```ini
DefaultValue=$NODEID+0x80000280
```

#### Compact Storage for Arrays

For arrays with many identical sub-objects, `CompactSubObj` shortens the file:

```ini
[6000]
ParameterName=Read Digital Input 8-bit
ObjectType=0x8
DataType=0x0005
AccessType=ro
PDOMapping=1
CompactSubObj=8
```

A parser then synthesizes sub-indices 1..8 from the description of the array, with names that may be derived from `ParameterName` or from an additional `ObjectLinks` or `Denotation` mechanism [tool behavior may vary].

#### Object Links

The `[<index>]` section may carry `ObjectLinks` for objects that are related, for example the `ObjectLinks` section lists related object indices:

```ini
[1A00Value]
NrOfEntries=1
1=0x6000
```

This is used by tools to suggest valid mapping targets. Support in tools varies [Unverified].

### DCF Files

A DCF takes the EDS structure and adds the information needed to reproduce a configured node.

#### What a DCF Adds

| Addition | Where | Purpose |
| --- | --- | --- |
| `[DeviceComissioning]` section | Header area | Node-ID, node name, bit rate, network number and name, CANopen manager flag, LSS serial |
| `ParameterValue` key | Object sections | Value the master must write to the device during configuration |
| `Denotation` key | Object sections | User label for the object in this application |
| Resolved `DefaultValue` | Object sections | `$NODEID` expressions replaced by actual values |
| `[DeviceComissioning]` `NetNumber` / `NetworkName` | Header area | Network-level identification |

#### `[DeviceComissioning]`

| Key | Meaning |
| --- | --- |
| `NodeName` | Name of this node (for example `Conveyor_IO_1`) |
| `NodeID` | Node-ID in the range 1–127 |
| `Baudrate` | Bit rate in kbit/s (for example `250`) |
| `NetNumber` | Network number |
| `NetworkName` | Network name |
| `CANopenManager` | `1` if the device is a CANopen manager |
| `LSS_SerialNumber` | Serial number used for LSS addressing |

**Example**

```ini
[DeviceComissioning]
NodeName=Conveyor_IO_1
NodeID=5
NetNumber=1
NetworkName=Line1
CANopenManager=0
Baudrate=250
LSS_SerialNumber=0x0000A1B2
```

#### ParameterValue and DefaultValue

- `DefaultValue` states what the device has after a restore-defaults operation.
- `ParameterValue` states what the configuration tool wants the device to hold.
- A master that supports DCF-driven configuration downloads every object that has a `ParameterValue` (and `ObjFlags` permitting download), in the correct order, during boot-up of the node.
- If `ParameterValue` is absent for an object, the master leaves the device value untouched.

**Example**: a DCF that sets a 500 ms heartbeat producer and maps TPDO1 to the first digital input block:

```ini
[1017]
ParameterName=Producer Heartbeat Time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=0
ParameterValue=500
PDOMapping=0

[1800sub1]
ParameterName=COB-ID used by TPDO
ObjectType=0x7
DataType=0x0007
AccessType=rw
DefaultValue=0x180+$NODEID
ParameterValue=0x185
PDOMapping=0

[1800sub2]
ParameterName=Transmission type
ObjectType=0x7
DataType=0x0005
AccessType=rw
DefaultValue=255
ParameterValue=255
PDOMapping=0

[1A00sub0]
ParameterName=Number of mapped objects
ObjectType=0x7
DataType=0x0005
AccessType=rw
DefaultValue=1
ParameterValue=1
PDOMapping=0

[1A00sub1]
ParameterName=Mapped object 1
ObjectType=0x7
DataType=0x0007
AccessType=rw
DefaultValue=0x60000108
ParameterValue=0x60000108
PDOMapping=0
```

The mapping value `0x60000108` means index `0x6000`, sub-index `0x01`, length `0x08` bits.

#### Download Order

When writing PDO configuration from a DCF, the sequence matters. A correct order, done by configuration masters automatically:

1. Disable the PDO (set bit 31 of the COB-ID).
2. Set the number of mapped objects (sub-index 0) to 0.
3. Write the mapping entries (sub-indices 1..n).
4. Set sub-index 0 to the number of entries.
5. Write the PDO communication parameters (transmission type, inhibit time, event timer).
6. Enable the PDO by writing the valid COB-ID.

A DCF listing sections in ascending index order does not by itself guarantee this sequence. The loader must apply it [behavior varies by implementation].

#### Concise DCF

CiA 306 defines a **concise DCF**, also written to the object `0x1F22` (Concise DCF) of a CANopen manager. It stores the configuration as a compact binary list of `(index, sub-index, length, data)` records for each node, so that a manager can configure nodes without parsing text. A concise DCF is generated from a DCF and is often named `concise.dcf` or embedded as `.bin` [Unverified for individual tools; format specified in CiA 302/306].

#### Nodelist Project (`.cpj`)

A `.cpj` file lists the nodes of a network and the DCF of each:

```ini
[Topology]
NetName=Line1
Nodes=3
Node1Present=0x01
Node1Name=Conveyor_IO_1
Node1DCFName=conveyor_io_1.dcf
Node2Present=0x01
Node2Name=Drive_A
Node2DCFName=drive_a.dcf
Node3Present=0x01
Node3Name=Master
Node3DCFName=master.dcf
EDSBaseName=eds
```

The `.cpj` format is defined in CiA 306 (Nodelist project). Some tools use a vendor-specific project file instead [verify against your tool].

### EDS vs DCF vs XDD/XDC

| Aspect | EDS | DCF | XDD / XDC |
| --- | --- | --- | --- |
| Describes | Device type | Configured device instance | Same, in XML |
| Syntax | INI | INI (EDS plus extra keys) | XML (ISO 15745-1) |
| Node-ID | Symbolic (`$NODEID`) | Concrete (`NodeID=5`) | Symbolic in XDD, concrete in XDC |
| Written by | Vendor | Tool, user | Vendor or tool |
| Use at runtime | Rarely (design time) | Master boot-up configuration | Design time and boot-up |
| Standard | CiA 306 | CiA 306 | CiA 311 |
| Parser complexity | Very low | Low | Higher |
| Extensible | Limited | Limited | Strongly (schema-based) |

### Workflows

#### Typical Engineering Workflow

```mermaid
flowchart TD
    A[Vendor writes EDS for product] --> B[Engineer imports EDS into configuration tool]
    B --> C[Place node in network project and set Node-ID and bit rate]
    C --> D[Edit parameters, PDO mapping, heartbeat, limits]
    D --> E[Tool resolves $NODEID and writes DCF per node]
    E --> F[Tool builds nodelist CPJ and optional concise DCF]
    F --> G[Master loads DCF or concise DCF at boot-up]
    G --> H[Master downloads ParameterValue entries over SDO]
    H --> I[Node set to Operational, PDO exchange begins]
```

#### DCF-Driven Node Boot-up Sequence

```mermaid
sequenceDiagram
    participant N as Node 5
    participant M as CANopen Manager
    N->>M: 0x705 [00] Boot-up message
    M->>N: SDO read 0x1000 and 0x1018 identity
    N-->>M: Device type and vendor, product, revision
    Note over M: Compare with DCF expectations
    M->>N: SDO write 0x1017 heartbeat producer time
    M->>N: SDO write PDO communication and mapping
    M->>N: SDO write application parameters
    M->>N: NMT Start 0x000 [01 05]
    N->>M: 0x705 [05] Heartbeat Operational
```

#### EDS Structure Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">EDS and DCF File Structure (svg_diagram)</text>
<rect x="20" y="50" width="230" height="250" rx="6" fill="#4dabf7" fill-opacity="0.12" stroke="currentColor" />
<text x="135" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">EDS (device type)</text>
<rect x="35" y="86" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="135" y="106" text-anchor="middle" fill="currentColor">[FileInfo]</text>
<rect x="35" y="124" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="135" y="144" text-anchor="middle" fill="currentColor">[DeviceInfo]</text>
<rect x="35" y="162" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="135" y="182" text-anchor="middle" fill="currentColor">[Mandatory/Optional/ManufacturerObjects]</text>
<rect x="35" y="200" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="135" y="220" text-anchor="middle" fill="currentColor">[1000] [1018] [6000] ...</text>
<text x="135" y="262" text-anchor="middle" fill="currentColor">DefaultValue, $NODEID</text>
<text x="135" y="280" text-anchor="middle" fill="currentColor">no node-specific data</text>
<rect x="300" y="50" width="230" height="250" rx="6" fill="#51cf66" fill-opacity="0.12" stroke="currentColor" />
<text x="415" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">DCF (configured instance)</text>
<rect x="315" y="86" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="415" y="106" text-anchor="middle" fill="currentColor">[FileInfo] [DeviceInfo]</text>
<rect x="315" y="124" width="200" height="30" rx="4" fill="#ffa94d" fill-opacity="0.25" stroke="currentColor" />
<text x="415" y="144" text-anchor="middle" fill="currentColor">[DeviceComissioning]</text>
<rect x="315" y="162" width="200" height="30" rx="4" fill="none" stroke="currentColor" />
<text x="415" y="182" text-anchor="middle" fill="currentColor">Object index lists</text>
<rect x="315" y="200" width="200" height="30" rx="4" fill="#ffa94d" fill-opacity="0.25" stroke="currentColor" />
<text x="415" y="220" text-anchor="middle" fill="currentColor">[1017] + ParameterValue</text>
<text x="415" y="262" text-anchor="middle" fill="currentColor">NodeID=5, Baudrate=250</text>
<text x="415" y="280" text-anchor="middle" fill="currentColor">Denotation, resolved values</text>
<rect x="580" y="50" width="200" height="250" rx="6" fill="#ffa94d" fill-opacity="0.12" stroke="currentColor" />
<text x="680" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">Consumers</text>
<text x="680" y="108" text-anchor="middle" fill="currentColor">Configuration tools</text>
<text x="680" y="140" text-anchor="middle" fill="currentColor">CANopen master stacks</text>
<text x="680" y="172" text-anchor="middle" fill="currentColor">Code generators</text>
<text x="680" y="204" text-anchor="middle" fill="currentColor">Analyzers and test tools</text>
<text x="680" y="236" text-anchor="middle" fill="currentColor">Documentation generators</text>
<line x1="250" y1="175" x2="298" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#edsArr)" />
<text x="274" y="165" text-anchor="middle" fill="currentColor">add</text>
<line x1="530" y1="175" x2="578" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#edsArr)" />
<text x="554" y="165" text-anchor="middle" fill="currentColor">load</text>
<text x="400" y="320" text-anchor="middle" fill="currentColor">Same INI syntax; a DCF extends the EDS with node-specific configuration</text>
</svg>

### Writing an EDS Correctly

Checklist before releasing an EDS for a product:

1. **Identity must match firmware.** `VendorNumber`, `ProductNumber` and `RevisionNumber` in `[DeviceInfo]` must equal the values in `0x1018`, and `DefaultValue` of `[1000]` must equal the device type reported by the firmware.
2. **Index lists must be complete.** Every object with a section appears in `[MandatoryObjects]`, `[OptionalObjects]` or `[ManufacturerObjects]`, and `SupportedObjects` equals the count of entries.
3. **Sub-objects must match `SubNumber`.** For RECORDs and ARRAYs, `SubNumber` counts the sub-object sections including sub-index 0, and sub-index 0 is present.
4. **Types and access modes must be truthful.** Do not declare `rw` for a read-only object. Tools use `AccessType` to decide what they download.
5. **`PDOMapping=1` only for mappable objects.** Setting it wrongly produces mapping errors in tools and aborts in the device.
6. **Limits must reflect the device.** Provide `LowLimit` and `HighLimit` wherever the firmware rejects out-of-range values, so that tools can validate input.
7. **Use `$NODEID` in COB-ID defaults,** not a hard-coded ID.
8. **Provide default PDO configuration** (`0x1400`+, `0x1600`+, `0x1800`+, `0x1A00`+) that matches what the device does after reset to defaults.
9. **Validate** with a CiA-provided or vendor EDS checker before release, and test import in at least two tools.
10. **Version the file.** Increment `FileVersion` or `FileRevision` for every release and keep it aligned with firmware revisions.

### Parsing and Tooling

#### Python: Reading an EDS with `canopen`

The `python-canopen` library loads an EDS or DCF into an in-memory OD and uses it for symbolic SDO access (API details may vary between library versions).

```python
import canopen

# Import the OD from an EDS (or DCF); the node id is taken from the argument
od = canopen.import_od("sample_io.eds", node_id=5)

# Walk all objects
for index in sorted(od.keys()):
    obj = od[index]
    print(f"0x{index:04X}  {obj.name}")

# Inspect one object
hb = od[0x1017]
print(hb.name, hb.data_type, hb.access_type, hb.default)

# Use the OD with a live node
network = canopen.Network()
# Older python-can versions use bustype="socketcan" instead of interface="socketcan"
network.connect(interface="socketcan", channel="can0")
node = network.add_node(5, od)

node.sdo["Producer Heartbeat Time"].raw = 500
print(node.sdo[0x1018][1].raw)        # Vendor-ID by index and sub-index
network.disconnect()
```

In older library versions the import is done with `canopen.RemoteNode(5, "sample_io.eds")`. The `canopen.import_od` function exists in recent releases [version-dependent].

#### Python: Minimal Standalone Parser

When a full library is unnecessary, the standard-library `configparser` is adequate for read-only access. The default parser lowercases keys and rejects some characters, so it is configured explicitly.

```python
#!/usr/bin/env python3
"""Minimal EDS/DCF reader using only the standard library."""
import configparser
import re

TYPE_NAMES = {
    0x0001: "BOOLEAN", 0x0002: "INTEGER8", 0x0003: "INTEGER16",
    0x0004: "INTEGER32", 0x0005: "UNSIGNED8", 0x0006: "UNSIGNED16",
    0x0007: "UNSIGNED32", 0x0008: "REAL32", 0x0009: "VISIBLE_STRING",
    0x000A: "OCTET_STRING", 0x000F: "DOMAIN", 0x0011: "REAL64",
    0x0015: "INTEGER64", 0x001B: "UNSIGNED64",
}


def to_int(text, node_id=None):
    """Convert EDS numeric text: decimal, 0x hex, optional $NODEID."""
    text = text.strip()
    if "$NODEID" in text.upper():
        if node_id is None:
            raise ValueError("Value uses $NODEID but no node id was given")
        text = re.sub(r"\$NODEID", str(node_id), text, flags=re.IGNORECASE)
        # Evaluate simple sums such as "5+0x180"
        total = 0
        for part in text.split("+"):
            total += int(part.strip(), 0)
        return total
    return int(text, 0)


def load(path):
    cp = configparser.ConfigParser(strict=False, interpolation=None)
    cp.optionxform = str.lower       # key names are not case sensitive
    cp.read(path, encoding="utf-8-sig")
    return cp


def describe(cp, node_id=None):
    sec_re = re.compile(r"^([0-9A-Fa-f]{4})(?:sub([0-9A-Fa-f]+))?$")
    rows = []
    for name in cp.sections():
        m = sec_re.match(name)
        if not m:
            continue
        index = int(m.group(1), 16)
        sub = int(m.group(2), 16) if m.group(2) else None
        s = cp[name]
        dtype = to_int(s["datatype"]) if "datatype" in s else None
        default = None
        if "defaultvalue" in s:
            try:
                default = to_int(s["defaultvalue"], node_id)
            except ValueError:
                default = s["defaultvalue"]
        rows.append((index, sub, s.get("parametername", ""),
                     TYPE_NAMES.get(dtype, "-"), s.get("accesstype", "-"),
                     default))
    return sorted(rows, key=lambda r: (r[0], -1 if r[1] is None else r[1]))


if __name__ == "__main__":
    cp = load("sample_io.eds")
    for index, sub, name, dtype, access, default in describe(cp, node_id=5):
        sub_txt = "  " if sub is None else f"{sub:02X}"
        print(f"0x{index:04X}:{sub_txt}  {name:<32} {dtype:<14} {access:<5} {default}")
```

**Output** (for the example EDS above):

```text
0x1000:    Device Type                      UNSIGNED32     ro    983441
0x1001:    Error Register                   UNSIGNED8      ro    None
0x1017:    Producer Heartbeat Time          UNSIGNED16     rw    0
0x1018:    Identity Object                  -              -     None
0x1018:00  Highest sub-index supported      UNSIGNED8      const 4
0x1018:01  Vendor-ID                        UNSIGNED32     ro    305419896
0x1018:02  Product code                     UNSIGNED32     ro    65537
0x1018:03  Revision number                  UNSIGNED32     ro    1
0x1018:04  Serial number                    UNSIGNED32     ro    None
```

Values print in decimal. `983441` is `0x000F0191`, which identifies a CiA 401 I/O module.

#### C: Generating an Object Dictionary Skeleton

Open-source stacks such as CANopenNode and CANopen for Linux ship tools that convert an EDS or a tool-specific project file into C source (an OD table). The generated structure typically looks like the following. The exact structure names differ between stacks and versions.

```c
/* Illustrative only: not the API of a specific stack */
typedef struct {
    uint16_t index;
    uint8_t  subindex;
    uint8_t  data_type;        /* from DataType */
    uint8_t  access;           /* ro, wo, rw, const */
    uint8_t  pdo_mappable;     /* from PDOMapping */
    uint16_t length;
    void    *data;
} od_entry_t;

static uint32_t device_type = 0x000F0191u;
static uint16_t heartbeat_ms = 0;

static const od_entry_t od[] = {
    { 0x1000, 0, 0x07, ACCESS_RO, 0, 4, &device_type  },
    { 0x1017, 0, 0x06, ACCESS_RW, 0, 2, &heartbeat_ms },
    /* ... generated from the EDS ... */
};
```

Generating the OD from the EDS keeps firmware, documentation and the shipped EDS consistent. Many vendors treat the EDS as the single source of truth and generate both the C table and the released file from one project [common practice, varies by vendor].

#### Command-Line Checks

Check what the device actually reports against its EDS:

```bash
# Read Device Type (0x1000) from Node 5
cansend can0 605#40.00.10.00.00.00.00.00
# Read Vendor-ID (0x1018:01)
cansend can0 605#40.18.10.01.00.00.00.00
```

**Output** (typical):

```text
can0  585   [8]  43 00 10 00 91 01 0F 00     <- 0x000F0191
can0  585   [8]  43 18 10 01 78 56 34 12     <- 0x12345678 (little-endian)
```

A mismatch with the EDS `VendorNumber` or `DefaultValue` of `[1000]` indicates the wrong EDS, a firmware revision issue, or a customized device.

### Validation and Verification

A reliable process uses four checks:

1. **Syntactic**: the file parses as INI, with all mandatory sections and no duplicate section names.
2. **Semantic**: section names match their index lists, `SubNumber` equals the real count, data types and defaults agree, and limits are consistent (`LowLimit` is at most `DefaultValue` which is at most `HighLimit`).
3. **Consistency with firmware**: read `0x1000` and `0x1018` over SDO and compare with the file. For a sample of objects, compare the live default with `DefaultValue`.
4. **Functional**: import into at least two configuration tools, export a DCF, load the DCF in a master and run the boot-up sequence on real hardware.

The CiA organization offers an EDS checker for members, and several commercial tools include validators. Availability and exact checks vary [Unverified].

### Design Guidelines

- Treat the EDS as part of the **product release**. A firmware change that alters objects, defaults or limits requires an updated EDS and revised version numbers.
- Keep manufacturer-specific objects in `0x2000`–`0x5FFF` documented in the EDS with clear `ParameterName` text, units and limits, since the file doubles as documentation.
- Prefer `$NODEID` expressions for any value derived from the Node-ID. Do not embed example Node-IDs in a released EDS.
- Store DCFs and the nodelist (`.cpj`) in the same repository as the PLC or master project, and review diffs on every change. Because they are text, they diff well.
- Do not hand-edit a DCF without re-validating PDO mapping order and sub-index 0 counts.
- Keep `ParameterValue` only for objects that must be set. Writing every object on every boot lengthens start-up and risks overwriting values that the device calibrates itself.
- For safety-relevant or calibrated parameters, add a verification step (read back and compare) after the download.
- If the project uses CANopen FD (CiA 1301) or an XML workflow, plan for XDD/XDC as well [XML file support is tool-dependent].
- Check the EDS version (`EDSVersion`) against the tool's supported range, since older tools may reject files with newer keys.

### Troubleshooting

| Symptom | Possible Cause |
| --- | --- |
| Tool refuses to import the EDS | Missing mandatory section (`FileInfo`, `DeviceInfo`, `MandatoryObjects`), duplicate sections, or encoding problem (unexpected BOM or non-ASCII characters) |
| Objects missing in the tool | Index absent from the `[OptionalObjects]` or `[ManufacturerObjects]` list, or `SupportedObjects` count too small |
| Array shows wrong number of entries | `SubNumber` does not match the number of sub-sections, or sub-index 0 section is missing |
| Wrong PDO COB-ID after configuration | `$NODEID` not substituted, bit 31 handling wrong, or the tool applied the value to the wrong node |
| PDO mapping fails during boot-up | Download order wrong (mapping written while PDO is valid), mapped object not `PDOMapping=1`, or total mapped length exceeds 64 bits |
| SDO abort `0x06010002` on download | Object is read-only (`ro` or `const`) but the DCF has a `ParameterValue` for it |
| SDO abort `0x06090030` | `ParameterValue` outside the device's accepted range; check `LowLimit` and `HighLimit` |
| SDO abort `0x06020000` | Object does not exist in this firmware; EDS and firmware versions are mismatched |
| Identity check fails at boot-up | `VendorNumber`, `ProductNumber` or `RevisionNumber` in the DCF differ from the device's `0x1018` |
| Wrong values after a numeric edit | Leading zero parsed as octal (for example `010` equals 8) |
| Values lost after power cycle | Parameters written to RAM only, and the configuration step did not store them with `0x1010` |
| Mismatched baud rates | `Baudrate` in `[DeviceComissioning]` not supported by the device (see `BaudRate_*` keys) or the device uses LSS to change the rate |

**Common Pitfalls**

- Reusing an EDS from another product revision without checking changed objects.
- Writing `DefaultValue` for objects whose actual default depends on the Node-ID or on hardware options.
- Declaring `AccessType=rw` for objects that the firmware locks in Operational state.
- Assuming that every tool honors `CompactSubObj`, `ObjFlags` or `ObjectLinks` identically.
- Editing a DCF by hand and forgetting to update the derived concise DCF or nodelist.
- Treating the EDS as proof of capabilities. The authoritative source of truth is the device, so verify critical objects over SDO.

**Conclusion**

EDS and DCF files make CANopen devices self-describing for tools and masters. The EDS describes what a device type can do, with identity, bit rates, objects, data types, access rights, defaults and limits. The DCF extends that description with node-specific configuration (Node-ID, bit rate, concrete parameter values and PDO setup), so that a master can reproduce a validated configuration at every start-up. Accurate files, matched to firmware revisions, checked against real hardware and kept under version control, are a foundation for reliable commissioning and interoperable CANopen systems.

**Related Topics**

- CANopen Object Dictionary Structure and Data Types
- CANopen Device Profiles: CiA 401 and CiA 402
- CANopen PDO Mapping and Transmission Types
- CANopen SDO Transfers and Abort Codes
- CANopen NMT and Boot-up Procedures (CiA 302)
- CANopen Layer Setting Services (LSS, CiA 305)
- XDD and XDC XML Device Descriptions (CiA 311)
- Concise DCF and Object 0x1F22
- Persistent Parameter Storage with Object 0x1010
- CANopen Configuration Tools and Code Generators
- Version Management and Testing of Device Descriptions
- CANopen FD (CiA 1301) Device Descriptions