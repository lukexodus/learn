## Electronic Data Sheets in CIP


### Overview

An **Electronic Data Sheet (EDS)** is a standardized ASCII text file that describes the identity, capabilities, configurable parameters, I/O data layouts, and connection options of one specific CIP product. It is specified by ODVA in the Common Industrial Protocol specification (Volume 1, EDS chapter), with network-specific additions for EtherNet/IP, DeviceNet, ControlNet, and CompoNet. Chapter and volume numbering can change between editions, so verify them against the current ODVA publication.

Engineering tools such as network configurators, PLC programming software, and asset managers read the EDS file so that they can configure and connect to a device without vendor-specific drivers. The EDS turns the device's protocol-level capabilities into offline, human-readable, tool-readable knowledge.

| Question a tool must answer | EDS section that answers it |
| --- | --- |
| Which product is this, and which revision? | `[Device]` |
| What kind of device is it (which profile)? | `[Device]` (`ProdType`) |
| Which network does it support? | `[Device Classification]` |
| Which parameters can be configured, and with what limits? | `[Params]`, `[EnumPar]`, `[Groups]`, `[ParamClass]` |
| Which I/O data blocks (assemblies) exist and how are the bytes laid out? | `[Assembly]` |
| Which I/O connections can be opened, with what sizes and trigger types? | `[Connection Manager]` (EtherNet/IP), `[IO_Info]` (DeviceNet) |
| Which ports and links does the device expose? | `[Port]` |
| How many connections and how many packets per second can it handle? | `[Capacity]` |
| Is it a modular device with slots? | `[Modular]` |

**Key Points**

- The EDS describes a *product and revision*, not an individual device instance. Serial numbers, IP addresses, and live parameter values are not stored in it.
- The EDS is a description used by tools. The device itself never parses it, although many EtherNet/IP devices store a copy in internal memory for upload.
- The EDS complements the **device profile**: the profile defines what every device of a type must support, and the EDS describes what this particular product actually implements, including vendor extensions.

### Role in the CIP Ecosystem

```mermaid
flowchart TD
    V[Vendor authors EDS] --> L[EDS distribution: vendor site, ODVA library, or embedded copy in device]
    L --> T[Engineering tool registers EDS]
    T --> C1[Device catalog and icon]
    T --> C2[Parameter editor]
    T --> C3[I/O connection wizard]
    C3 --> FO[Forward_Open built from EDS connection path, sizes, RPI limits]
    C2 --> PO[Parameter reads and writes via explicit messages]
    FO --> D[Device]
    PO --> D
```

**Refresher, electronic keying:** the *electronic key* is the set of Vendor ID, Device Type, Product Code, and major/minor revision placed in the connection path of a Forward_Open (the CIP service that establishes a connection). The target compares it against its Identity Object. The EDS `[Device]` values are the source of these key values, so an EDS whose values do not match the actual device produces connection rejects.

**Refresher, Assembly Object:** the Assembly Object (class 0x04) groups data into a single byte array used as an I/O data block. The EDS `[Assembly]` and `[Connection Manager]` sections tell the tool which assembly instances exist and how to point a connection at them.

### File Syntax

#### Lexical Rules

| Element | Rule |
| --- | --- |
| Section header | Name in square brackets on its own line, for example `[Device]` |
| Entry | `Keyword = value list;` |
| Terminator | Every entry ends with a semicolon `;` |
| Field separator | Comma `,` between fields of an entry |
| Comment | `$` starts a comment that runs to the end of the line (outside quoted strings) |
| String | Double-quoted text; may contain commas and `$` |
| Numbers | Decimal, or hexadecimal with `0x` prefix |
| Empty field | Two adjacent commas (or a comma before the semicolon) mean the field is omitted or defaulted |
| Case | Keywords are treated case-insensitively by most tools, but the conventional spelling should be kept |
| Encoding | ASCII text (7-bit clean is safest), with any line-ending convention |

An entry can span several lines. The terminating semicolon, not the line break, ends it.

```plaintext
Param1 =
    0,          $ first field is always 0
    ,,          $ no link path
    0x0000,     $ descriptor
    0xC7, 2,    $ data type UINT, 2 bytes
    "Alarm Threshold",
    "counts",
    "Level at which the alarm output is raised",
    0, 1000, 500;  $ min, max, default
```

#### Section Order and Optionality

Only `[File]`, `[Device]`, and `[Device Classification]` are broadly considered mandatory. The remaining sections appear according to what the product supports. Tools generally tolerate any section order, but the conventional order follows the table in the overview.

### Section Reference

#### `[File]`

Describes the EDS file itself, not the product.

| Keyword | Meaning |
| --- | --- |
| `DescText` | Human-readable description of the file |
| `CreateDate`, `CreateTime` | Creation date (`mm-dd-yyyy`) and time (`hh:mm:ss`) |
| `ModDate`, `ModTime` | Last modification |
| `Revision` | **EDS file revision** (major.minor), independent of firmware revision |
| `HomeURL` | Optional vendor web page |

```plaintext
[File]
    DescText = "Example Discrete I/O Adapter";
    CreateDate = 01-15-2024;
    CreateTime = 10:00:00;
    ModDate = 03-02-2024;
    ModTime = 09:30:00;
    Revision = 1.2;
```

Increment the EDS file `Revision` whenever the file changes, even if the product firmware did not. Tools use it to decide which of several registered EDS files is newer.

#### `[Device]`

Identifies the product. These values must match the Identity Object of the real device.

| Keyword | Identity Object attribute | Meaning |
| --- | --- | --- |
| `VendCode` | 1 Vendor ID | ODVA-assigned vendor number |
| `VendName` | none | Vendor name string |
| `ProdType` | 2 Device Type | Device profile code |
| `ProdTypeStr` | none | Text for the profile |
| `ProdCode` | 3 Product Code | Vendor-assigned product code |
| `MajRev`, `MinRev` | 4 Revision | Firmware major and minor revision |
| `ProdName` | 7 Product Name | Product name |
| `Catalog` | none | Catalog or order number |
| `Icon` | none | Icon file name (optional) |

```plaintext
[Device]
    VendCode = 1234;
    VendName = "Example Vendor";
    ProdType = 7;
    ProdTypeStr = "General Purpose Discrete I/O";
    ProdCode = 100;
    MajRev = 1;
    MinRev = 1;
    ProdName = "Example IO Module";
    Catalog = "EX-IO-8";
```

`ProdName` in the EDS should equal the Identity `Product Name` string returned by the device so that scanning tools can match a discovered device to its EDS. Some tools match on Vendor ID, Device Type, Product Code, and major revision only. [Inference: matching details vary by engineering tool]

#### `[Device Classification]`

Declares the network types the product supports.

```plaintext
[Device Classification]
    Class1 = EtherNetIP;
```

Other values in the same style include `DeviceNet`, `ControlNet`, and `CompoNet`. A multi-network product lists several classes (`Class1`, `Class2`, and so on) and typically ships one EDS per network because the connection sections differ.

#### `[ParamClass]`

Describes the parameter set as a whole.

| Keyword | Meaning |
| --- | --- |
| `MaxInst` | Number of parameters defined |
| `Descriptor` | Class-level flags |
| `CfgAssembly` | Assembly instance number used as the configuration assembly, if parameters are delivered at connection open |

#### `[Params]`

Each `ParamN` entry describes one configurable or monitorable value so that a tool can build an editor screen. The field order is fixed.

| Field | Content |
| --- | --- |
| 1 | Reserved, always 0 |
| 2, 3 | Link path size and link path (object path of the attribute this parameter maps to); empty if the parameter is not directly linked |
| 4 | Descriptor bit field |
| 5 | Data type code |
| 6 | Data size in bytes |
| 7 | Parameter name |
| 8 | Units string |
| 9 | Help string |
| 10, 11, 12 | Minimum, maximum, default value |
| 13 to 16 | Scaling multiplier, divisor, base, offset |
| 17 to 20 | Scaling link references (parameter numbers holding the multiplier, divisor, base, offset) |
| 21 | Decimal places |

Descriptor bits (commonly published assignment):

| Bit | Meaning when set |
| --- | --- |
| 0 | Settable path (the link path can be changed) |
| 1 | Enumerated strings apply (see `[EnumPar]`) |
| 2 | Scaling is supported |
| 3 | Scaling values come from linked parameters |
| 4 | Read-only |
| 5 | Monitor parameter (value changes at run time) |
| 6 | Extended-precision scaling |

[Unverified: bit assignments follow commonly published tables and should be confirmed in the specification edition being implemented]

Data type codes used in `[Params]` match the CIP data type codes:

| Code | Type | Code | Type |
| --- | --- | --- | --- |
| 0xC1 | BOOL | 0xC8 | UDINT |
| 0xC2 | SINT | 0xCA | REAL |
| 0xC3 | INT | 0xD1 | BYTE |
| 0xC4 | DINT | 0xD2 | WORD |
| 0xC6 | USINT | 0xD3 | DWORD |
| 0xC7 | UINT | 0xDA | SHORT_STRING |

**Scaling.** When scaling is enabled, the displayed value is derived from the raw value:

$$V_{display} = \left( (V_{raw} + Offset) \times Multiplier \times Base \right) \div Divisor$$

The exact formula is defined in the specification and is applied by the tool for display only, and the device always stores the raw value. [Unverified: formula form varies by edition, so consult the specification before implementing a scaling engine]

Example with a linked path so a tool can read and write the value online:

```plaintext
Param2 =
    0,
    6, "20 0F 24 01 30 01",   $ link path: Parameter Object class 0x0F, instance 1, attribute 1
    0x0000,
    0xC7, 2,
    "Filter Time Constant",
    "ms",
    "Input filter time",
    0, 5000, 10,
    1, 1, 1, 0,
    0, 0, 0, 0,
    0;
```

Whether a link path targets the Parameter Object or the underlying object directly is a product design choice. Either way, the tool issues explicit messages (Get/Set_Attribute_Single) to the path.

#### `[EnumPar]`

Provides text for enumerated parameters. The entry `EnumN` belongs to `ParamN`, and the parameter's descriptor bit 1 must be set.

```plaintext
Param3 =
    0, ,,
    0x0002,
    0xC6, 1,
    "Fault Action",
    "",
    "Behavior of outputs when the connection is lost",
    0, 1, 0,
    1, 1, 1, 0,
    0, 0, 0, 0,
    0;

[EnumPar]
    Enum3 =
        0, "Hold Last State",
        1, "Go To Fault Value";
```

#### `[Groups]`

Organizes parameters into named groups for the editor screen.

```plaintext
[Groups]
    Group1 = "Basic Setup", 2, 1, 2;      $ name, count, parameter numbers
    Group2 = "Fault Handling", 1, 3;
```

#### `[Assembly]`

Documents the assembly instances and their byte or bit layouts.

| Field | Content |
| --- | --- |
| 1 | Assembly name |
| 2 | Path to the assembly (for example `"20 04 24 64 30 03"`) |
| 3 | Size in bytes (0 or empty if variable) |
| 4 | Descriptor |
| 5, 6 | Reserved |
| 7 onward | Member list: pairs of bit size and a reference to a parameter or a path; an empty reference denotes padding |

```plaintext
[Assembly]
    Assem100 =
        "Output Assembly",
        "20 04 24 64 30 03",
        2,
        0x0000,
        ,,
        8, ,        $ 8 bits: output byte 0 (unnamed)
        8, ;        $ 8 bits: output byte 1
    Assem101 =
        "Input Assembly",
        "20 04 24 65 30 03",
        2,
        0x0000,
        ,,
        16, ;
```

The member list is optional. Many products list only the name, path, and size, which is enough for the connection wizard to size the I/O image. The field layout above is illustrative. Tools differ in how strictly they parse omitted members. [Unverified: sample syntax should be validated with a real EDS parser]

#### `[Connection Manager]` (EtherNet/IP and ControlNet)

Each `ConnectionN` entry describes one connection the target accepts, in the order the scanner tool needs to populate a Forward_Open request.

| Field | Content |
| --- | --- |
| 1 | Trigger and transport bit field |
| 2 | Connection parameters bit field (fixed or variable size, priority, point-to-point or multicast, and so on) |
| 3, 4, 5 | O→T: RPI, size, format (a reference to an assembly or a size) |
| 6, 7, 8 | T→O: RPI, size, format |
| 9, 10 | Configuration part 1 size and format |
| 11, 12 | Configuration part 2 size and format |
| 13 | Connection name |
| 14 | Help string |
| 15 | Connection path template |

Trigger and transport field, as commonly used:

| Value | Typical meaning |
| --- | --- |
| `0x04010002` | Exclusive Owner, cyclic trigger, Transport Class 1 |
| `0x02010002` | Input Only, cyclic, Class 1 |
| `0x01010002` | Listen Only, cyclic, Class 1 |

In this encoding the low bits select supported transport classes, the next byte selects supported production triggers (cyclic, change of state, application), and the top byte carries connection type flags (Exclusive Owner, Input Only, Listen Only) and direction. [Unverified: exact bit positions should be confirmed in the specification]

```plaintext
[Connection Manager]
    Connection1 =
        0x04010002,               $ Exclusive Owner, cyclic, Class 1
        0x44640405,               $ connection parameter flags (see spec)
        ,2,Assem100,              $ O->T: default RPI, size 2, format Assem100
        ,2,Assem101,              $ T->O: default RPI, size 2, format Assem101
        ,,                        $ no configuration part 1
        ,,                        $ no configuration part 2
        "Exclusive Owner",
        "Standard scanner connection",
        "20 04 24 66 2C 64 2C 65";   $ config assembly 0x66, consuming point 0x64, producing point 0x65

    Connection2 =
        0x02010002,               $ Input Only
        0x44640405,
        ,2,Assem102,              $ heartbeat assembly consumed
        ,2,Assem101,
        ,,
        ,,
        "Input Only",
        "Reads inputs without controlling outputs",
        "20 04 24 66 2C 66 2C 65";
```

Because this is the field the connection wizard relies on most, errors here directly produce Forward_Open failures. The path in field 15 is the application portion of the Forward_Open connection path.

**Refresher, Input Only and Listen Only:** an Input Only connection receives the device's inputs while sending only a heartbeat, so it does not control outputs. A Listen Only connection shares a multicast input stream produced for another owner. Both consume a dedicated *heartbeat assembly* instance, which is why an EDS lists a separate assembly for them.

#### `[IO_Info]` (DeviceNet)

DeviceNet EDS files describe the predefined master/slave connection set instead of Forward_Open connections.

| Keyword | Meaning |
| --- | --- |
| `Default` | Default I/O connection types selected in a scanner |
| `PollInfo` | Polled connection, default input and output assemblies |
| `StrobeInfo` | Bit-strobe connection information |
| `COSInfo`, `CyclicInfo` | Change-of-state and cyclic connections |
| `InputN`, `OutputN` | Size, active bit mask, name, path, and help for each data block |

DeviceNet EDS files also carry `[Device]` values and additional `[DeviceNet Class]` details such as baud rate support and node capabilities. [Inference: field detail follows the DeviceNet volume and varies among products]

#### `[Port]`

Lists communication ports, which is used when the device routes messages to other links (for example, a gateway or a backplane device).

```plaintext
[Port]
    Port1 = TCP, "EtherNet/IP Port", "20 F5 24 01", 2;
```

The fields are the port type, a name, the path to the network object for that port, and a port number. Consult the specification for values used by gateways and ControlLogix-style chassis modules. [Unverified: field order and port-type keywords]

#### `[Capacity]`

States device limits so that tools can warn about overload during configuration.

```plaintext
[Capacity]
    MaxIOProducers = 4;
    MaxIOConsumers = 4;
    MaxCIPConnections = 8;
    TSpec1 = TxRx, 32, 1000;      $ direction, payload bytes, packets per second
    TSpec2 = Rx, 8, 500;
```

`TSpec` entries express supported traffic profiles (direction, size, and packet rate). A tool can compute the aggregate packet rate of planned connections:

$$PPS_{aggregate} = \sum_{i} \frac{1}{RPI_i}$$

and compare it against the declared capacity. [Inference: tool behavior in enforcing capacity varies]

#### `[Modular]`

Describes a device with slots or modules (for example, a remote I/O adapter). It lists slot count, module classes accepted, and how the adapter's assemblies depend on the installed modules. For modular products the input and output assembly sizes usually depend on the configured module set, so the EDS gives sizes only for the adapter and the tool composes the overall I/O image from module definitions or from vendor add-on profiles. [Inference: level of EDS-only support for modular devices varies by vendor]

### Related Objects and Services

| Object or service | Relationship to EDS |
| --- | --- |
| Identity Object (class 0x01) | Source of Vendor ID, Device Type, Product Code, Revision, Product Name that must match `[Device]` |
| Parameter Object (class 0x0F) | Runtime counterpart of `[Params]`, exposing name, units, limits, and value |
| Assembly Object (class 0x04) | Runtime counterpart of `[Assembly]` |
| Connection Manager (class 0x06) | Receives the Forward_Open that a tool builds from `[Connection Manager]` |
| File Object (class 0x37) | Used in many EtherNet/IP devices to store and serve an embedded EDS and icon so tools can upload them from the device |

#### Embedded EDS Retrieval

Devices that implement the File Object can serve their own EDS. By convention, one instance holds the EDS text and another holds the icon or a combined EDS-and-icon collection. Commonly cited instance numbers are 200 (0xC8) for the EDS and 201 (0xC9) for the collection. [Unverified: instance numbering and the exact transfer procedure should be taken from the specification and device manual]

The retrieval sequence uses File Object services for initiating an upload, then transferring segments, then confirming completion. The tool typically stores the result in its local EDS library. This is what the "upload EDS from device" button in configuration software performs.

```mermaid
sequenceDiagram
    participant T as Engineering Tool
    participant D as Device (File Object)
    T->>D: Get_Attribute_Single on Identity (vendor, type, code, revision)
    T->>T: Look up matching EDS in local library
    alt EDS found
        T->>T: Use local EDS
    else Not found
        T->>D: File Object: read state and size of EDS instance
        T->>D: Initiate upload, then transfer segments
        D-->>T: EDS bytes
        T->>T: Register EDS, refresh device catalog
    end
```

### Electronic Keying and EDS Matching

The tool builds the key segment of the Forward_Open connection path from `[Device]`:

```plaintext
34 04 <VendCode:2> <ProdType:2> <ProdCode:2> <MajRev|Compat:1> <MinRev:1>
```

| Keying mode | Effect |
| --- | --- |
| Exact Match | Vendor, Device Type, Product Code, Major, and Minor revision must all match |
| Compatible Module | Vendor, Device Type, Product Code must match; the major revision must be compatible and the minor revision at least the requested value |
| Disabled | Key fields zeroed; no validation |

Practical consequences:

1. If the physical device has a different major revision than the EDS in use, Exact Match or Compatible keying fails with connection extended status 0x0116.
2. If the vendor or product code differs, the failure is 0x0114. A different Device Type gives 0x0115.
3. A new firmware revision often ships with a new EDS file. Keep older EDS files available for machines that still run older firmware.

### Tooling and Workflow

| Tool | Purpose |
| --- | --- |
| ODVA EDS library | Public repository of vendor-submitted EDS files |
| Vendor websites | Latest EDS and icon files with firmware release notes |
| EDS installation utilities (for example, vendor hardware installation tools) | Register EDS files into engineering software |
| EDS authoring tools (for example, ODVA's EDS authoring utility) | Guided creation and editing of an EDS |
| ODVA conformance test software | Checks protocol behavior of the device, including consistency with the EDS |
| Text editor and a scripted linter | Manual review and automated checks |

#### Typical Commissioning Workflow

1. Identify the device's Identity values (browse the network or read the label).
2. Obtain the matching EDS (vendor site, ODVA library, or upload from the device).
3. Register the EDS in the engineering tool.
4. Add the device to the project; select a connection (Exclusive Owner, Input Only, or Listen Only).
5. Choose RPI within the device's supported range and set the timeout multiplier.
6. Configure parameters through the EDS-generated editor.
7. Download the project and confirm connection status, comparing the requested RPI with the Actual Packet Interval in the Forward_Open reply.

### Practical Examples

#### Example 1: Complete Minimal EDS

```plaintext
$ Example EDS for an 8-point discrete I/O adapter (illustrative)

[File]
    DescText = "Example 8-Point Discrete I/O Adapter";
    CreateDate = 01-15-2024;
    CreateTime = 10:00:00;
    Revision = 1.0;

[Device]
    VendCode = 1234;
    VendName = "Example Vendor";
    ProdType = 7;
    ProdTypeStr = "General Purpose Discrete I/O";
    ProdCode = 100;
    MajRev = 1;
    MinRev = 1;
    ProdName = "Example IO Module";
    Catalog = "EX-IO-8";

[Device Classification]
    Class1 = EtherNetIP;

[ParamClass]
    MaxInst = 1;
    Descriptor = 0x0000;
    CfgAssembly = 102;

[Params]
    Param1 =
        0,
        6, "20 0F 24 01 30 01",
        0x0002,
        0xC6, 1,
        "Fault Action",
        "",
        "Output behavior when the connection is lost",
        0, 1, 0,
        1, 1, 1, 0,
        0, 0, 0, 0,
        0;

[EnumPar]
    Enum1 =
        0, "Hold Last State",
        1, "Go To Fault Value";

[Groups]
    Group1 = "Fault Handling", 1, 1;

[Assembly]
    Assem100 = "Output Assembly", "20 04 24 64 30 03", 1, 0x0000, ,, 8, ;
    Assem101 = "Input Assembly",  "20 04 24 65 30 03", 1, 0x0000, ,, 8, ;
    Assem102 = "Configuration Assembly", "20 04 24 66 30 03", 1, 0x0000, ,, 8, Param1;

[Connection Manager]
    Connection1 =
        0x04010002,
        0x44640405,
        ,1,Assem100,
        ,1,Assem101,
        1,Assem102,
        ,,
        "Exclusive Owner",
        "",
        "20 04 24 66 2C 64 2C 65";

[Capacity]
    MaxIOProducers = 1;
    MaxIOConsumers = 1;
    MaxCIPConnections = 4;
    TSpec1 = TxRx, 8, 100;
```

The syntax follows the general EDS pattern, but the sample is a teaching illustration. Check field counts, connection parameter flags, and configuration fields against the specification and validate with a parser before shipping. [Unverified: sample constants and some field positions]

#### Example 2: Parsing an EDS with Python

```python
import re
from collections import OrderedDict

def split_entries(text):
    """Remove $-comments and split the text into ';'-terminated chunks."""
    chunks, cur, in_str, in_cmt = [], [], False, False
    for ch in text:
        if in_cmt:
            if ch == "\n":
                in_cmt = False
                cur.append(ch)
            continue
        if ch == '"':
            in_str = not in_str
        elif ch == "$" and not in_str:
            in_cmt = True
            continue
        if ch == ";" and not in_str:
            chunks.append("".join(cur))
            cur = []
        else:
            cur.append(ch)
    tail = "".join(cur).strip()
    if tail:
        chunks.append(tail)
    return chunks

def split_fields(value):
    """Split on commas that are outside quoted strings; unquote strings."""
    fields, cur, in_str = [], [], False
    for ch in value:
        if ch == '"':
            in_str = not in_str
            cur.append(ch)
        elif ch == "," and not in_str:
            fields.append("".join(cur).strip())
            cur = []
        else:
            cur.append(ch)
    fields.append("".join(cur).strip())
    return [f[1:-1] if len(f) >= 2 and f[0] == f[-1] == '"' else f for f in fields]

def parse_eds(path):
    with open(path, encoding="latin-1") as fh:
        text = fh.read()
    sections, current = OrderedDict(), None
    for chunk in split_entries(text):
        chunk = chunk.strip()
        while True:                       # consume one or more section headers
            m = re.match(r"\[([^\]]+)\]\s*", chunk)
            if not m:
                break
            current = m.group(1).strip()
            sections.setdefault(current, OrderedDict())
            chunk = chunk[m.end():]
        if current and "=" in chunk:
            key, value = chunk.split("=", 1)
            sections[current][key.strip()] = split_fields(value.strip())
    return sections

def to_int(s):
    return int(s, 0)  # handles decimal and 0x hexadecimal

if __name__ == "__main__":
    eds = parse_eds("ExampleIO.eds")
    dev = eds["Device"]
    print("Vendor      :", to_int(dev["VendCode"][0]))
    print("Device type :", to_int(dev["ProdType"][0]))
    print("Product code:", to_int(dev["ProdCode"][0]))
    print("Revision    :", f'{dev["MajRev"][0]}.{dev["MinRev"][0]}')
    for name, fields in eds.get("Assembly", {}).items():
        print(name, "->", fields[0], "size", fields[2])
```

This parser handles comments, quoted strings containing commas or `$`, multi-line entries, and hexadecimal numbers. It does not validate field counts or semantics.

#### Example 3: Verifying an EDS Against a Live Device

```python
import struct
from pycomm3 import CIPDriver, Services

eds = parse_eds("ExampleIO.eds")
dev = eds["Device"]
expected = (to_int(dev["VendCode"][0]), to_int(dev["ProdType"][0]),
            to_int(dev["ProdCode"][0]), to_int(dev["MajRev"][0]))

with CIPDriver("192.168.1.10") as drv:
    r = drv.generic_message(service=Services.get_attributes_all,
                            class_code=0x01, instance=1, connected=False)
    vendor, dev_type, prod_code = struct.unpack("<HHH", r.value[0:6])
    major = r.value[6]

actual = (vendor, dev_type, prod_code, major)
print("EDS   :", expected)
print("Device:", actual)
print("Keying-compatible" if expected == actual else "MISMATCH: expect Forward_Open key rejects")
```

Library return types and parameters differ by pycomm3 version, so adapt the calls to the installed release.

#### Example 4: A Lightweight EDS Linter

```python
def lint(eds):
    problems = []
    for sec in ("File", "Device", "Device Classification"):
        if sec not in eds:
            problems.append(f"missing section [{sec}]")
    asm = eds.get("Assembly", {})
    for name, f in eds.get("Connection Manager", {}).items():
        path = f[-1] if f else ""
        if not path:
            problems.append(f"{name}: empty connection path")
        for ref in (f[4] if len(f) > 4 else "", f[7] if len(f) > 7 else ""):
            if ref.startswith("Assem") and ref not in asm:
                problems.append(f"{name}: references undefined {ref}")
    par = eds.get("Params", {})
    enum = eds.get("EnumPar", {})
    for name, f in par.items():
        if len(f) > 3 and (to_int(f[3]) & 0x2) and f"Enum{name[5:]}" not in enum:
            problems.append(f"{name}: descriptor requests enum strings but no matching EnumPar")
    return problems

for p in lint(parse_eds("ExampleIO.eds")):
    print("WARN:", p)
```

The field positions used here follow the layout in this reference. Adjust indices if the target EDS uses a different variant.

### Authoring Guidelines

**Key Points**

- Keep `[Device]` values identical to the Identity Object values returned by the firmware the EDS describes.
- Ship one EDS per product per network type, and increment the EDS `Revision` for every edit.
- Name the connections clearly (for example, "Exclusive Owner", "Input Only", "Listen Only") and always offer heartbeat assembly-based connections if the product supports them.
- Document every assembly that a connection path refers to, including sizes, and keep sizes exact. A wrong size produces connection rejects or shifted data.
- Provide sensible default, minimum, and maximum values for every parameter, and use help strings that state units and effects.
- Use `[Groups]` to keep long parameter lists navigable.
- Populate `[Capacity]` honestly, based on measured limits, so tools can warn about overload.
- Set the read-only descriptor bit for status values and the monitor bit for values that change at run time.
- Keep the file ASCII, avoid tabs inside strings, and test it in at least two independent engineering tools.
- Do not embed secrets, internal URLs, or debugging notes in comments, because the file is public.

### Design and Integration Considerations

| Topic | Guidance |
| --- | --- |
| Firmware upgrades | Treat a change to the assembly layout, parameter set, or connection sizes as a reason to publish a new EDS and, where the layout is incompatible, to raise the major revision so keying detects it |
| Backward compatibility | Add new parameters at the end of a group or in new assemblies rather than reordering existing entries, so projects built with older EDS files keep working |
| Vendor extensions | Place vendor-specific assemblies, parameters, and objects in the vendor-specific instance and ID ranges, and describe them in the EDS |
| Generic EDS | Some tools include generic profiles for standard device types (for example, a generic discrete I/O module). These permit connection only with manually entered assembly numbers and sizes, and give no parameter names |
| Add-on profiles | Some vendor tools use their own add-on files in addition to or instead of the EDS for richer configuration. The EDS remains the interoperable baseline |
| Localization | EDS strings are typically English. Localization is handled by the tool or by add-on files |
| Version control | Store the EDS with firmware artifacts and record which EDS revision corresponds to which firmware build |

### Security and Integrity Considerations

- An EDS is passive data, but engineering tools parse it and derive connection paths and write targets from it. Obtain EDS files from the vendor or the ODVA library and verify integrity (for example, through vendor-published hashes) before registering them. [Inference: malformed or malicious files could cause parser faults or misconfiguration in a tool]
- A tampered `[Connection Manager]` path or parameter link path could direct writes to unintended attributes, so keep write access to devices restricted by network segmentation and, where supported, CIP Security.
- Embedded EDS upload from a device should be used only over trusted network segments.

### Troubleshooting

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| Tool shows "unknown device" or generic module | No EDS registered for the Vendor ID, Device Type, Product Code, and revision | Install the vendor EDS or upload it from the device |
| Forward_Open rejected with 0x0114, 0x0115, or 0x0116 | EDS `[Device]` values differ from the device Identity values | Use the EDS that matches the firmware; compare Identity attributes; review keying mode |
| Forward_Open rejected with 0x0117 or 0x0118 | Wrong assembly instance in the connection path | Compare the EDS connection path with the assemblies the device implements |
| Connection opens but data appears shifted | Assembly size or member layout in the EDS differs from the firmware | Update the EDS; confirm sizes, and whether the run/idle header is counted in the connection size |
| Parameter editor shows blank or wrong values | Link path or data type in `[Params]` incorrect | Read the attribute manually with Get_Attribute_Single and compare the type and size |
| Parameter values displayed with wrong scale | Scaling fields or descriptor bits incorrect | Review scaling multiplier, divisor, base, and offset |
| EDS fails to register | Syntax error such as a missing semicolon, unbalanced quote, or invalid section name | Run a parser or linter; check for stray characters and unterminated strings |
| Old behavior after installing a new EDS | Tool cached the previous EDS or a project pinned the old revision | Remove the old EDS registration; refresh the catalog; check the EDS `Revision` |
| Too many connections accepted by tool but device rejects at runtime | `[Capacity]` values too optimistic or absent | Measure device limits and correct the EDS |

### Comparison with Other Device Description Mechanisms

| Aspect | CIP EDS | Parameter Object (runtime) | Vendor add-on profile |
| --- | --- | --- | --- |
| Location | Offline text file (optionally embedded in device) | In the device, accessed through explicit messages | Installed with vendor software |
| Content | Identity, parameters, assemblies, connections, capacity | Parameter metadata and values | Rich UI, wizards, diagnostics |
| Tool independence | High | High for tools that implement the object | Tied to one vendor tool |
| Requires device connection | No | Yes | Usually no |
| Typical use | Interoperable configuration and I/O setup | Live parameter access | Deep product-specific commissioning |

### Conclusion

The Electronic Data Sheet is the interoperability bridge between a CIP device and the tools that configure it. Its sections express identity for electronic keying, parameters with limits and scaling for configuration screens, assembly layouts for I/O mapping, connection definitions from which Forward_Open requests are built, and capacity limits for planning. A correct EDS must agree exactly with the firmware it describes: `[Device]` must equal the Identity Object values, assembly sizes must equal the implemented sizes, and connection paths must point at real assembly instances. Sound authoring, revision discipline, validation with a parser and multiple tools, and trusted distribution together make EDS-based commissioning predictable across EtherNet/IP, DeviceNet, ControlNet, and CompoNet.

**Related Topics**

- Electronic keying modes and Forward_Open extended status codes
- Assembly Object, heartbeat assemblies, and Input Only / Listen Only connections
- Parameter Object and Parameter Group Object
- File Object and embedded EDS/icon retrieval
- CIP device profiles and profile-defined assemblies
- DeviceNet `[IO_Info]` and predefined master/slave connection set
- EDS authoring, validation, and ODVA conformance testing
- Modular I/O adapters and slot-based EDS descriptions
- CIP Security and trusted distribution of device description files