## CIP Object Classes, Instances, and Attributes


### Overview

The Common Industrial Protocol (CIP) models every device as a collection of **objects**. Each object belongs to a **class**, exists as one or more **instances**, exposes data through **attributes**, and performs procedures through **services**. This hierarchy is the addressing and data model shared by all CIP network adaptations (EtherNet/IP, DeviceNet, ControlNet, CompoNet). Understanding how classes, instances, and attributes are defined, numbered, and accessed is the foundation for device configuration, diagnostics, and interoperability work.

This reference covers the terminology, the addressing scheme, class-level versus instance-level attributes, the numbering ranges, the encoding of attribute access on the wire, commonly used objects and their attributes, vendor-specific object design, and practical access examples.

### Core Terminology

| Term | Definition |
| --- | --- |
| **Object** | An abstract representation of a particular component within a device, defined by its attributes, services, and behavior |
| **Class** | A set of objects that all represent the same kind of system component; all objects in a class share the same attribute and service definitions |
| **Instance** | A specific, real occurrence of an object within a class; the terms "instance" and "object" are often used interchangeably |
| **Attribute** | A description of an externally visible characteristic or feature of an object (data value, configuration, or status) |
| **Service** | A function supported by an object or class (for example, Get_Attribute_Single) |
| **Behavior** | An indication of how the object responds to particular events, typically described by a state machine |

```mermaid
flowchart TD
    D[CIP Device] --> C1[Class 0x01 Identity]
    D --> C2[Class 0x02 Message Router]
    D --> C3[Class 0x04 Assembly]
    D --> C4[Class 0xF5 TCP/IP Interface]
    C3 --> I0[Instance 0: Class-level view]
    C3 --> I100[Instance 100: Output Assembly]
    C3 --> I101[Instance 101: Input Assembly]
    I100 --> A3[Attribute 3: Data]
    I100 --> A4[Attribute 4: Size]
    I0 --> CA1[Class Attribute 1: Revision]
    I0 --> CA2[Class Attribute 2: Max Instance]
```

### Object Addressing

A specific piece of data inside a device is located by a hierarchical tuple:

$$Address = \{Node\ Address,\ Class\ ID,\ Instance\ ID,\ Attribute\ ID,\ [Member\ ID]\}$$

| Level | Purpose | Example |
| --- | --- | --- |
| Node address | Selects the device on the network (IP address on EtherNet/IP, MAC ID on DeviceNet) | `192.168.1.10` |
| Class ID | Selects the object class | `0x01` (Identity) |
| Instance ID | Selects the instance within the class | `1` |
| Attribute ID | Selects the attribute | `7` (Product Name) |
| Member ID (optional) | Selects a structure member or array element within the attribute | member `2` |

#### The Special Role of Instance 0

Instance ID **0** does not refer to a real object instance. It addresses the **class itself**, so class-level attributes and class-level services are reached through instance 0.

| Request Path | Target |
| --- | --- |
| Class 0x04, Instance 0, Attribute 2 | Class attribute 2 (Max Instance) of the Assembly class |
| Class 0x04, Instance 100, Attribute 3 | Instance attribute 3 (Data) of Assembly instance 100 |

### Class Codes and Numbering Ranges

Class codes are 16-bit values (commonly written in hexadecimal). The specification partitions the class ID space so that open (ODVA-defined) objects and vendor-specific objects never collide.

| Range (approximate) | Allocation |
| --- | --- |
| 0x0001 to 0x0063 | Open objects defined by ODVA |
| 0x0064 to 0x00C7 | Vendor-specific objects |
| 0x00C8 to 0x00EF | Reserved by ODVA for future use |
| 0x00F0 to 0x02FF | Open objects defined by ODVA (extended range) |
| 0x0300 to 0x04FF | Vendor-specific objects (extended range) |
| 0x0500 to 0xFFFF | Reserved by ODVA for future use |

Exact boundaries are revised across specification editions. Always verify against the current ODVA Volume 1 publication. [Unverified: range boundaries listed above are widely cited but should be confirmed against the specific edition in use]

### Class-Level Attributes

Every class can expose **class attributes**, accessed through instance 0. The specification defines a standard set of class attributes numbered 1 to 7.

| Class Attr ID | Name | Type | Description |
| --- | --- | --- | --- |
| 1 | Revision | UINT | Revision of the object class definition (increments when the class definition changes) |
| 2 | Max Instance | UINT | Largest instance number currently created in this class |
| 3 | Number of Instances | UINT | Count of instances currently created |
| 4 | Optional Attribute List | STRUCT | Number of attributes followed by a list of optional instance attribute IDs implemented |
| 5 | Optional Service List | STRUCT | Number of services followed by a list of optional service codes implemented |
| 6 | Maximum ID Number Class Attributes | UINT | Highest class attribute ID implemented |
| 7 | Maximum ID Number Instance Attributes | UINT | Highest instance attribute ID implemented |

**Key Points**

- Support for class attributes is optional per class, but Revision (attribute 1) is expected on most open object classes.
- Class attribute 1 (Revision) reflects the *class definition* revision, which is unrelated to the device firmware revision in the Identity Object.
- Attributes 6 and 7 let a generic tool discover how far to scan when enumerating an unfamiliar object.
- Vendor-specific class attributes conventionally begin above the standard set (for example, ID 8 and above); confirm the exact rule in the specification.

### Instance-Level Attributes

Instance attributes describe the state and configuration of one occurrence of an object. The specification's attribute tables define, for each attribute:

| Property | Meaning |
| --- | --- |
| Attribute ID | Numeric identifier within the object |
| Need (Requirement) | **Required**, **Optional**, or **Conditional** |
| Access Rule | **Get**, **Set**, or **Get/Set** (some attributes are Get-only) |
| Name | Descriptive name |
| Data Type | CIP data type (elementary or constructed) |
| Description / Semantics | Meaning, units, valid ranges |
| Default / Limits | Default value and permitted range where applicable |
| NV (Non-volatile) | Whether the value persists across power cycles |

#### Attribute ID Ranges

| Range | Use |
| --- | --- |
| 1 to 99 | Open (ODVA-defined) instance attributes |
| 100 to 199 | Vendor-specific instance attributes |
| 200 to 255 | Reserved by ODVA for future use |

The ranges above are the commonly cited allocation for 8-bit attribute IDs. Confirm in the current specification, since some object definitions extend attribute IDs using 16-bit segments.

#### Required, Optional, and Conditional Attributes

| Need | Meaning |
| --- | --- |
| Required | Every implementation of the object must support the attribute |
| Optional | Implementation may support the attribute; support is discoverable through class attribute 4 or by attempting access (status 0x14 "Attribute not supported" indicates absence) |
| Conditional | Required only if a stated condition holds (for example, if a related feature is implemented) |

### Data Types for Attributes

Attribute values use CIP data types. Elementary types are fixed-size; constructed types (STRUCT, ARRAY) are built from elementary types.

| Type | Type Code | Size | Notes |
| --- | --- | --- | --- |
| BOOL | 0xC1 | 1 byte |  |
| SINT / INT / DINT / LINT | 0xC2 / 0xC3 / 0xC4 / 0xC5 | 1 / 2 / 4 / 8 bytes | Signed integers |
| USINT / UINT / UDINT / ULINT | 0xC6 / 0xC7 / 0xC8 / 0xC9 | 1 / 2 / 4 / 8 bytes | Unsigned integers |
| REAL / LREAL | 0xCA / 0xCB | 4 / 8 bytes | IEEE 754 |
| BYTE / WORD / DWORD / LWORD | 0xD1 / 0xD2 / 0xD3 / 0xD4 | 1 / 2 / 4 / 8 bytes | Bit strings |
| STRING | 0xD0 | 2-byte length + characters |  |
| SHORT_STRING | 0xDA | 1-byte length + characters | Common for names |
| EPATH | 0xDC | Packed path | Used for path attributes |
| STRUCT | 0xA2 (abbreviated) | Variable | Members concatenated, no padding |

CIP multi-byte values are encoded **little-endian** on the wire. Structure members are packed without alignment padding in explicit messages; padding rules differ for some vendor-specific mappings, so always consult the object definition.

### Services Operating on Classes, Instances, and Attributes

| Service Code | Name | Applies To | Description |
| --- | --- | --- | --- |
| 0x01 | Get_Attributes_All | Class or instance | Returns all attributes in the order defined by the object; order is fixed by the specification |
| 0x02 | Set_Attributes_All | Class or instance | Writes all settable attributes in defined order |
| 0x03 | Get_Attribute_List | Class or instance | Returns a chosen list of attributes with per-attribute status |
| 0x04 | Set_Attribute_List | Class or instance | Writes a chosen list of attributes with per-attribute status |
| 0x08 | Create | Class (instance 0) | Creates a new instance and returns its instance number |
| 0x09 | Delete | Instance | Removes an instance |
| 0x0E | Get_Attribute_Single | Class or instance | Reads one attribute |
| 0x10 | Set_Attribute_Single | Class or instance | Writes one attribute |
| 0x11 | Find_Next_Object_Instance | Class | Finds instance IDs of a given class |
| 0x16 | Save | Instance | Stores settings in non-volatile memory |
| 0x15 | Restore | Instance | Restores settings from non-volatile memory |
| 0x4B / 0x4D / 0x4E | Object-specific services | Varies | Service codes in the object-specific range carry meaning only within that class |

Services are either **common** (defined for all objects, codes 0x00 to 0x31) or **object class specific** (defined by a particular class). Vendor-specific service codes occupy a separate range.

### Request and Response Structure for Attribute Access

#### Request

```plaintext
| Service Code (1 B) | Path Size (1 B, in 16-bit words) | Path (EPATH) | Request Data |
```

#### Response

```plaintext
| Reply Service = Service | 0x80 (1 B) | Reserved (1 B) | General Status (1 B) | Additional Status Size (1 B) | Additional Status (words) | Response Data |
```

#### Building a Path for Attribute Access

Logical segments encode class, instance, and attribute:

| Segment | 8-bit Form | 16-bit Form |
| --- | --- | --- |
| Class | `20 cc` | `21 00 cc cc` |
| Instance | `24 ii` | `25 00 ii ii` |
| Attribute | `30 aa` | `31 00 aa aa` |
| Member | `28 mm` | `29 00 mm mm` |

The 16-bit forms include a pad byte after the segment byte so that the value is word-aligned.

**Example**: Read Identity Object (class 0x01), instance 1, attribute 7 (Product Name).

| Field | Bytes |
| --- | --- |
| Service | `0E` (Get_Attribute_Single) |
| Path Size | `03` |
| Path | `20 01 24 01 30 07` |

Request: `0E 03 20 01 24 01 30 07`

Response for a product name "PLC5":

| Field | Bytes |
| --- | --- |
| Reply Service | `8E` |
| Reserved | `00` |
| General Status | `00` |
| Additional Status Size | `00` |
| Data (SHORT_STRING) | `04 50 4C 43 35` |

**Example**: Read the class-level Revision (class attribute 1) of the Assembly class:

Request: `0E 03 20 04 24 00 30 01` (class 0x04, instance 0, attribute 1)

Response data is a UINT, for example `02 00` (revision 2).

### Status Codes Relevant to Object Access

| General Status | Name | Typical Cause in Object Access |
| --- | --- | --- |
| 0x00 | Success | Request completed |
| 0x04 | Path segment error | Segment not understood or malformed |
| 0x05 | Path destination unknown | Class or instance not present |
| 0x08 | Service not supported | Service not implemented for this object |
| 0x09 | Invalid attribute value | Written value outside range |
| 0x0E | Attribute not settable | Write attempted on a Get-only attribute |
| 0x0F | Privilege violation | Access restricted |
| 0x10 | Device state conflict | Object state disallows the operation |
| 0x13 | Not enough data | Request data shorter than required |
| 0x14 | Attribute not supported | Attribute ID does not exist in this object |
| 0x15 | Too much data | Request data longer than expected |
| 0x16 | Object does not exist | Instance not created |
| 0x1F | Vendor specific error | See additional status |
| 0x20 | Invalid parameter | Parameter not valid |
| 0x26 | Path size invalid | Path size field inconsistent with path |

**Key Points**

- Status 0x05 typically means the class or instance is absent, while 0x14 means the object exists but the attribute does not.
- Status 0x16 is used when an instance was addressed that does not exist; some devices return 0x05 in the same situation. Behavior can vary by implementation.
- Additional status words carry object-specific detail when the general status is nonzero.

### Standard Object Classes and Their Attributes

#### Identity Object (Class 0x01)

Required in every CIP device. Only instance 1 is required; additional instances may represent additional modules or sub-devices.

| Attr ID | Need | Access | Name | Type |
| --- | --- | --- | --- | --- |
| 1 | Required | Get | Vendor ID | UINT |
| 2 | Required | Get | Device Type | UINT |
| 3 | Required | Get | Product Code | UINT |
| 4 | Required | Get | Revision (Major, Minor) | STRUCT {USINT, USINT} |
| 5 | Required | Get | Status | WORD |
| 6 | Required | Get | Serial Number | UDINT |
| 7 | Required | Get | Product Name | SHORT_STRING |
| 8 | Optional | Get | State | USINT |
| 9 | Optional | Get | Configuration Consistency Value | UINT |
| 10 | Optional | Get/Set | Heartbeat Interval | USINT |

Common services: Get_Attributes_All (0x01), Get_Attribute_Single (0x0E), Reset (0x05).

The Status word (attribute 5) contains bits for owned, configured, minor recoverable fault, minor unrecoverable fault, major recoverable fault, and major unrecoverable fault, plus extended device status bits. Bit assignments are defined in the specification.

#### Message Router Object (Class 0x02)

| Attr ID | Need | Access | Name | Type |
| --- | --- | --- | --- | --- |
| 1 | Optional | Get | Object List | STRUCT {UINT count, ARRAY of UINT class IDs} |
| 2 | Optional | Get | Number Available | UINT |
| 3 | Optional | Get | Number Active | UINT |
| 4 | Optional | Get | Active Connections | ARRAY of UINT |

The Object List (attribute 1) is useful for discovering which classes a device implements.

#### Assembly Object (Class 0x04)

| Attr ID | Need | Access | Name | Type |
| --- | --- | --- | --- | --- |
| 1 | Optional | Get | Number of Members in List | UINT |
| 2 | Optional | Get/Set | Member List | ARRAY of STRUCT |
| 3 | Required | Get/Set | Data | ARRAY of BYTE |
| 4 | Optional | Get | Size | UINT |

Attribute 3 carries the actual I/O data. Whether it is settable depends on whether the assembly is an output (consumed) or input (produced) assembly.

#### Connection Manager Object (Class 0x06)

| Class/Instance | Notes |
| --- | --- |
| Instance 1 | Single instance in typical devices |
| Attributes 1 to 8 | Counters such as open requests, open format rejects, open resource rejects, open other rejects, close requests, close format rejects, close other rejects, and connection timeouts |

These counters are useful for diagnosing connection failures because they show how often Forward_Open requests were rejected and why.

#### Parameter Object (Class 0x0F)

Describes a configuration parameter in a self-documenting manner.

| Attr ID | Name | Type |
| --- | --- | --- |
| 1 | Parameter Value | Data type defined by attribute 5/6 |
| 2 | Link Path Size | USINT |
| 3 | Link Path | Packed EPATH |
| 4 | Descriptor | WORD |
| 5 | Data Type | EPATH |
| 6 | Data Size | USINT |
| 7 | Parameter Name String | SHORT_STRING |
| 8 | Units String | SHORT_STRING |
| 9 | Help String | SHORT_STRING |
| 10 | Minimum Value | Same as attribute 1 type |
| 11 | Maximum Value | Same as attribute 1 type |
| 12 | Default Value | Same as attribute 1 type |
| 13 | Scaling Multiplier | UINT |
| 14 | Scaling Divisor | UINT |
| 15 | Scaling Base | UINT |
| 16 | Scaling Offset | INT |
| 17 | Multiplier Link | UINT |
| 18 | Divisor Link | UINT |
| 19 | Base Link | UINT |
| 20 | Offset Link | UINT |
| 21 | Decimal Precision | USINT |

Attributes 1 to 21 are cited from the commonly documented layout; not every device implements all of them.

#### TCP/IP Interface Object (Class 0xF5) and Ethernet Link Object (Class 0xF6)

Required for EtherNet/IP devices.

| Class | Key Attributes |
| --- | --- |
| 0xF5 TCP/IP Interface | 1 Status, 2 Configuration Capability, 3 Configuration Control, 4 Physical Link Object (path), 5 Interface Configuration (IP address, mask, gateway, name servers, domain name), 6 Host Name |
| 0xF6 Ethernet Link | 1 Interface Speed, 2 Interface Flags, 3 Physical Address (MAC), 4 Interface Counters, 5 Media Counters, 6 Interface Control, 7 Interface Type, 10 Interface Label |

Instance numbering: instance 1 typically corresponds to the first physical Ethernet port; multi-port devices provide one Ethernet Link instance per port.

#### Other Frequently Encountered Classes

| Class Code | Name | Typical Role |
| --- | --- | --- |
| 0x03 | DeviceNet | MAC ID, baud rate, bus-off counters, allocation information |
| 0x05 | Connection | One endpoint of a connection |
| 0x08 / 0x09 | Discrete Input / Output Point | Individual binary I/O values |
| 0x0A / 0x0B | Analog Input / Output Point | Scaled analog values |
| 0x29 | Control Supervisor | Run/stop state machine for drives and motor starters |
| 0x2A | AC/DC Drive | Speed, torque, reference and feedback attributes |
| 0x47 | Device Level Ring (DLR) | Ring topology status and supervisor configuration |
| 0x48 | Quality of Service (QoS) | DSCP and 802.1Q tag configuration |
| 0x43 | S-Device Supervisor | Semiconductor device state |

Class code assignments should be verified against the current specification since some numbers are shared across specifications or revised over time. [Unverified: 0x43 and 0x48 assignments differ in various reference materials]

### Instance Numbering Conventions

| Conventions | Description |
| --- | --- |
| Instance IDs start at 1 | Instance 0 is reserved for the class |
| Contiguous vs sparse | Instances need not be contiguous; Max Instance (class attribute 2) may exceed Number of Instances (class attribute 3) |
| Static instances | Created at manufacture or startup; fixed in number |
| Dynamic instances | Created and deleted at run time using the Create and Delete services |
| Vendor-specific instance ranges | Some open objects (for example, Assembly) reserve instance ID ranges: open profile assemblies in low ranges, vendor-specific assemblies commonly in 100 to 199 (0x64 to 0xC7) |

Discovering instances:

1. Read class attribute 3 (Number of Instances) and class attribute 2 (Max Instance) through instance 0.
2. Iterate instance IDs from 1 to Max Instance and issue Get_Attribute_Single or Get_Attributes_All.
3. Treat status 0x05 or 0x16 as an absent instance and continue iteration.

### Object Behavior and State Machines

Objects can define a **behavior** described as a state machine. Attribute values and permitted services depend on the current state.

```mermaid
stateDiagram-v2
    [*] --> Nonexistent
    Nonexistent --> DeviceSelfTesting: Power Apply
    DeviceSelfTesting --> Standby: Self-test passed
    DeviceSelfTesting --> MajorUnrecoverableFault: Self-test failed
    Standby --> Operational: Start / Configured
    Operational --> Standby: Stop
    Operational --> MajorRecoverableFault: Recoverable fault
    MajorRecoverableFault --> DeviceSelfTesting: Reset
    MajorUnrecoverableFault --> [*]
```

The diagram illustrates the general Identity Object state model (attribute 8, State). State names and values are defined per object class; for the Identity Object, State values include 0 Nonexistent, 1 Device Self Testing, 2 Standby, 3 Operational, 4 Major Recoverable Fault, 5 Major Unrecoverable Fault, and 255 Default for Get_Attributes_All.

### Designing a Vendor-Specific Object

#### Design Steps

1. Select a class code from the vendor-specific range (for example, 0x64 to 0xC7).
2. Define class attributes (at minimum Revision).
3. Define instance attributes: assign IDs, names, data types, access rules, need, and defaults.
4. Define services: use common services where possible; assign object-specific codes only when necessary.
5. Define behavior and error responses.
6. Register the object with the Message Router so requests are dispatched to it.
7. Document the object in the EDS through a Parameter or Assembly mapping if generic tools need to configure it.

#### Example Definition Table

| Attr ID | Need | Access | Name | Type | Description |
| --- | --- | --- | --- | --- | --- |
| 1 | Required | Get | Sensor Value | REAL | Current measurement in engineering units |
| 2 | Required | Get/Set | Alarm Threshold | REAL | Threshold that raises the alarm flag |
| 3 | Required | Get | Alarm Status | BOOL | 1 when the threshold is exceeded |
| 4 | Optional | Get/Set | Filter Time Constant | UINT | Milliseconds |

### Practical Examples

#### Example 1: Enumerating Class Information with pycomm3

```python
from pycomm3 import CIPDriver, Services

with CIPDriver("192.168.1.10") as drv:
    def read_class_attr(class_code, attr):
        resp = drv.generic_message(
            service=Services.get_attribute_single,
            class_code=class_code,
            instance=0,
            attribute=attr,
            connected=False,
            unconnected_send=False,
            route_path=False,
        )
        return resp.value if not resp.error else None

    for cls in (0x01, 0x02, 0x04, 0xF5, 0xF6):
        rev = read_class_attr(cls, 1)
        max_inst = read_class_attr(cls, 2)
        print(f"Class 0x{cls:02X}: revision={rev}, max_instance={max_inst}")
```

Class attributes are optional. A device may return status 0x14 for attributes it does not implement. API parameter names vary between pycomm3 versions; consult the current library documentation.

#### Example 2: Reading an Attribute with Raw Bytes in Python

```python
import struct

def build_get_attribute_single(class_id, instance_id, attribute_id):
    path = bytes([0x20, class_id, 0x24, instance_id, 0x30, attribute_id])
    return bytes([0x0E, len(path) // 2]) + path

def parse_response(data):
    reply_service, _reserved, status, add_size = data[0], data[1], data[2], data[3]
    payload = data[4 + add_size * 2:]
    return reply_service, status, payload

req = build_get_attribute_single(0x01, 0x01, 0x01)
print(req.hex(" "))   # 0e 03 20 01 24 01 30 01

# Example response: Vendor ID 1
resp = bytes([0x8E, 0x00, 0x00, 0x00, 0x01, 0x00])
service, status, payload = parse_response(resp)
vendor_id = struct.unpack("<H", payload[:2])[0]
print(service, status, vendor_id)   # 142 0 1
```

#### Example 3: Decoding Get_Attributes_All Output for the Identity Object

Response data (after the 4-byte reply header) for a fictitious device:

```plaintext
01 00            Vendor ID        = 1
0C 00            Device Type      = 12 (Communications Adapter)
2A 00            Product Code     = 42
01 05            Revision         = 1.5
30 00            Status           = 0x0030
78 56 34 12      Serial Number    = 0x12345678
0A 45 78 61 6D 70 6C 65 4D 6F 64   Product Name: length 10, "ExampleMod"
03               State            = 3 (Operational)
```

Get_Attributes_All returns attributes in ascending ID order as defined by the object specification. The exact set of attributes included varies by device, since only implemented attributes in the "all" structure are returned for some objects; consult the device documentation.

#### Example 4: Wireshark Filters for Object Access Analysis

```plaintext
cip.class == 0x01 && cip.instance == 1
cip.service == 0x0e
cip.attribute == 7
cip.genstat != 0
```

Filter field names depend on the Wireshark version; use the Packet Details pane to confirm field names.

#### Example 5: Multiple_Service_Packet to Read Several Attributes in One Message

The Message Router supports service 0x0A, which packs several requests into one message. This reduces round trips when reading many attributes.

```plaintext
Service      : 0x0A
Path         : 20 02 24 01             (Message Router, instance 1)
Request Data :
  Number of services (UINT) : 3
  Offsets (UINT x 3)        : offset of each embedded request from the start of the count field
  Embedded request 1        : 0E 03 20 01 24 01 30 01   (Vendor ID)
  Embedded request 2        : 0E 03 20 01 24 01 30 02   (Device Type)
  Embedded request 3        : 0E 03 20 01 24 01 30 03   (Product Code)
```

The reply contains a matching count and offsets, followed by one embedded reply per request, each with its own status.

### EDS Representation of Objects and Attributes

Generic configuration tools rely on the EDS file to describe accessible parameters. Each `[Params]` entry maps a parameter to an object path.

```plaintext
[Params]
    Param1 =
        0,                  $ reserved
        6, "20 0F 24 01 30 01",   $ link path size and path: Parameter class 0x0F, instance 1, attribute 1
        0x0000,             $ descriptor
        0xC7, 2,            $ data type UINT, data size
        "Alarm Threshold",
        "counts",
        "Threshold for alarm",
        0, 1000, 500,       $ min, max, default
        1, 1, 1, 0,         $ scaling
        0, 0, 0, 0,         $ links
        0;                  $ decimal places
```

The fields above follow the general structure of the EDS parameter definition; the exact field order and the path encoding (for example, whether it references the Parameter Object or the target object directly) are defined in the ODVA EDS specification. [Unverified: sample values are illustrative]

### Design and Troubleshooting Guidelines

**Key Points**

- Always distinguish **class attributes** (instance 0) from **instance attributes** (instance 1 and higher).
- Use class attribute 2 (Max Instance) and class attribute 3 (Number of Instances) to bound enumeration loops.
- Prefer Get_Attribute_Single for targeted reads and Get_Attributes_All for a full snapshot; note that the layout returned by Get_Attributes_All is fixed and may differ between class revisions.
- Check the object class Revision (class attribute 1) before relying on attributes added in newer revisions.
- Optional attributes may be absent; handle status 0x14 gracefully.
- Writing an attribute may require the object to be in a specific state; status 0x10 or 0x0C indicates a state conflict.
- Non-volatile behavior varies; use the Save service (0x16) or vendor-documented commit procedures where the object defines them.
- Keep vendor-specific objects out of the open class range to avoid collisions with future ODVA definitions.
- Remember little-endian encoding when decoding attribute data captured from the wire.

### Summary Comparison

| Concept | Scope | Addressed By | Examples |
| --- | --- | --- | --- |
| Class | All objects of one kind in a device | Class ID (Instance 0 for class-level access) | Identity (0x01), Assembly (0x04) |
| Instance | One occurrence of a class | Class ID + Instance ID | Assembly instance 100 |
| Class attribute | Data describing the class as a whole | Class ID + Instance 0 + Attribute ID | Revision, Max Instance |
| Instance attribute | Data describing one instance | Class ID + Instance ID + Attribute ID | Vendor ID, Product Name |
| Member | Element inside a constructed attribute | Adds a Member ID segment | Field within a STRUCT |

### Conclusion

CIP object classes, instances, and attributes form a uniform, discoverable data model. Classes group like objects; instances represent concrete components; attributes hold data with well-defined types and access rules; and services operate on them through a class/instance/attribute path. Instance 0 exposes class-level information, standard class attributes support enumeration, and required objects such as Identity, Message Router, and Connection Manager give every device a minimal common surface. Mastering this model enables generic device browsing, EDS-driven configuration, protocol analysis, and the design of interoperable vendor-specific objects.

**Related Topics**

- CIP Services and General Status Codes in depth
- EPATH segment encoding and symbolic addressing
- Assembly Object and implicit I/O data mapping
- Connection Manager, Forward_Open, and connection parameters
- CIP Device Profiles and required object sets
- EDS file authoring and parameter mapping
- Vendor ID registration, Product Codes, and electronic keying
- CIP Safety objects (Safety Supervisor, Safety Validator)
- Device Level Ring, QoS, and other EtherNet/IP infrastructure objects