## CIP Architecture and Object Model


### Overview

The Common Industrial Protocol (CIP) is an object-oriented, media-independent application-layer protocol for industrial automation, specified by ODVA. It defines a common set of services, objects, data types, device profiles, and an electronic data sheet mechanism, and it is carried over multiple networks. Network adaptations of CIP include:

| Network | Transport / Data Link | Primary Specification Volume |
| --- | --- | --- |
| EtherNet/IP | Ethernet, TCP/UDP over IP | Volume 2 |
| DeviceNet | CAN (ISO 11898) | Volume 3 |
| ControlNet | CTDMA (Concurrent Time Domain Multiple Access) | Volume 4 |
| CompoNet | Time-slotted master/slave | Volume 5 |
| CIP Safety | Safety layer on top of the above | Volume 5 (Safety) |
| CIP Sync / CIP Motion | Time synchronization (IEEE 1588) and motion profiles | Volumes 1 and 8 |

Volume 1 (Common Industrial Protocol Specification) defines the network-independent architecture. Volume numbering may change between specification editions; verify against the current ODVA publication.

The key design goal is that an application object model, service set, and device profile written once can be reused across networks, so a device's application behavior does not depend on the physical medium.

### CIP Layered Architecture

CIP occupies the upper layers of the OSI model (Application, Presentation, and part of Session), while the network adaptation supplies the lower layers.

```mermaid
flowchart TD
    A[User Device Profiles: Generic Device, AC Drive, Discrete I/O, etc.] --> B[CIP Application Objects Library]
    B --> C[CIP Data Management Services: Get/Set Attribute, Reset, etc.]
    C --> D[CIP Message Routing and Connection Management]
    D --> E1[EtherNet/IP Encapsulation over TCP/UDP]
    D --> E2[DeviceNet over CAN]
    D --> E3[ControlNet over CTDMA]
    D --> E4[CompoNet]
    E1 --> F1[Ethernet / IP]
    E2 --> F2[CAN Data Link]
    E3 --> F3[ControlNet Data Link]
    E4 --> F4[CompoNet Data Link]
```

#### Layer Responsibilities

| Layer | Responsibility |
| --- | --- |
| Device Profiles | Define the minimum required objects, behaviors, and configuration for a device type |
| Application Objects | Encapsulate device functionality as classes, instances, attributes, and services |
| Data Management Services | Uniform services to read, write, create, delete, and reset attributes and instances |
| Message Routing / Connection Management | Route explicit and implicit messages, establish and close connections |
| Network Adaptation | Maps CIP to a specific data link and transport (encapsulation, framing, timing) |

### The Producer/Consumer Model

CIP uses a producer/consumer communication model rather than a purely source/destination model. Data is identified by a **Connection ID (CID)** and not by the address of the sender or receiver.

- A **producer** transmits data once, tagged with a connection identifier.
- One or more **consumers** accept the data if they have been configured to listen for that identifier.
- This supports multicast, efficient bandwidth use, and consistent data delivery to multiple consumers.

Communication styles:

| Style | Description | Typical Use |
| --- | --- | --- |
| Point-to-point | One producer, one consumer | Configuration, diagnostics, unicast I/O |
| Multicast | One producer, many consumers | Shared process data, safety and sync data |
| Cyclic | Producer sends at fixed rate (RPI) | Cyclic I/O |
| Change of state | Producer sends on value change with a heartbeat | Discrete I/O, reducing traffic |
| Application-triggered | Producer sends when triggered by the application | Event-driven data |

### Message Types

| Type | Also Called | Characteristics |
| --- | --- | --- |
| **Explicit messaging** | Client/server, request/response | Connected or unconnected; carries a full service code and path; used for configuration, diagnostics, and non-time-critical data |
| **Implicit messaging** | I/O messaging | Connected only; the connection ID conveys the meaning of the data; no service code or path in each packet; used for real-time cyclic I/O |

**Key Points**

- Explicit messages are self-describing (service, class, instance, attribute are in the message).
- Implicit messages are lightweight; their meaning is fixed at connection establishment through the connection path and connection parameters.
- On EtherNet/IP, explicit messages typically use TCP port 44818 (encapsulation) or UDP 44818, and implicit I/O uses UDP port 2222.

### CIP Object Model

CIP models every device as a collection of **objects**. The object model is the central abstraction of the protocol.

#### Object Model Terminology

| Term | Definition |
| --- | --- |
| **Class** | A set of objects that represent the same kind of system component (for example, the Identity Object class) |
| **Instance** | A specific occurrence of a class; also called an object |
| **Attribute** | A characteristic or data value of an object (class-level or instance-level) |
| **Service** | A procedure an object performs, such as Get_Attribute_Single |
| **Behavior** | The defined reaction of an object to events and service requests |

```mermaid
classDiagram
    class Class {
        +Class Code
        +Class Attributes (Revision, Max Instance, ...)
        +Class Services
    }
    class Instance {
        +Instance ID
        +Instance Attributes
        +Instance Services
        +Behavior
    }
    Class "1" --> "0..*" Instance : contains
```

#### Addressing Objects: the Logical Path

Every object attribute is addressed using a hierarchical path made of segments:

$$Path = \{Class\ ID,\ Instance\ ID,\ Attribute\ ID,\ (Member\ ID)\}$$

- **Class ID**: identifies the class.
- **Instance ID**: identifies the instance within the class. **Instance 0** refers to the class itself (class-level attributes and services).
- **Attribute ID**: identifies the attribute within the instance or class.
- **Member ID** (optional): addresses a structure member or array element within an attribute.

Also, a network **node address** (IP address on EtherNet/IP, MAC ID on DeviceNet) identifies the device, and the object path identifies the resource within the device.

#### Object Address Space Ranges

| Range | Purpose |
| --- | --- |
| Open (ODVA-defined) class codes | Standard objects, publicly specified (for example, 0x01 Identity) |
| Vendor-specific class codes | Vendor-defined objects (ranges are defined in the specification, for example 0x64 to 0xC7 for classes) |
| Reserved | Reserved for future ODVA use |

Class ranges and attribute ranges have separate vendor-specific and open ranges. Consult the specification for the exact boundaries.

### Segment Encoding (EPATH)

CIP paths are encoded as EPATHs, a sequence of typed segments. The first byte of a segment identifies segment type and format.

| Segment Type | Bits 7-5 | Purpose |
| --- | --- | --- |
| Port segment | 000 | Routing through ports/links to other nodes |
| Logical segment | 001 | Class, instance, attribute, member, connection point, etc. |
| Network segment | 010 | Network parameters (for example, schedule, fixed tag, production inhibit time) |
| Symbolic segment | 011 | Symbolic name (ASCII) addressing |
| Data segment | 100 | Embedded data (for example, simple data or ANSI extended symbol) |
| Data type segments | 101 to 110 (constructed/elementary data types) | Data type description |

#### Logical Segment Encoding

Logical segment byte layout:

$$Byte = [\underbrace{001}_{type}\ \underbrace{TTT}_{logical\ type}\ \underbrace{FF}_{format}]$$

| Logical Type (bits 4-2) | Meaning |
| --- | --- |
| 000 | Class ID |
| 001 | Instance ID |
| 010 | Member ID |
| 011 | Connection Point |
| 100 | Attribute ID |
| 101 | Special |
| 110 | Service ID |

| Format (bits 1-0) | Meaning |
| --- | --- |
| 00 | 8-bit value |
| 01 | 16-bit value (followed by a pad byte, then the 16-bit value) |
| 10 | 32-bit value |

#### Example EPATH

Address Identity Object (class 0x01), instance 1, attribute 7 (Product Name):

| Segment | Bytes | Meaning |
| --- | --- | --- |
| Class segment | `20 01` | 0x20 = logical, class, 8-bit; value 0x01 |
| Instance segment | `24 01` | 0x24 = logical, instance, 8-bit; value 0x01 |
| Attribute segment | `30 07` | 0x30 = logical, attribute, 8-bit; value 0x07 |

Full EPATH: `20 01 24 01 30 07` (path size is 3 words).

### CIP Services

Services are identified by a **service code** (one byte). Service codes 0x00 to 0x31 are common services defined for all objects, 0x32 to 0x4A are reserved for vendor-specific services at the object level, and higher ranges include reserved and object-class-specific codes. The high bit (bit 7) of the service code in a response indicates the reply.

| Code | Service | Description |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Returns all attributes of an object in a defined structure |
| 0x02 | Set_Attributes_All | Writes all settable attributes |
| 0x03 | Get_Attribute_List | Returns a list of selected attributes |
| 0x04 | Set_Attribute_List | Writes a list of attributes |
| 0x05 | Reset | Resets an object or device (parameter selects the reset type) |
| 0x06 | Start | Starts an object's behavior |
| 0x07 | Stop | Stops an object's behavior |
| 0x08 | Create | Creates an object instance |
| 0x09 | Delete | Deletes an object instance |
| 0x0A | Multiple_Service_Packet | Packs several service requests into one message |
| 0x0D | Apply_Attributes | Applies pending attribute changes |
| 0x0E | Get_Attribute_Single | Reads one attribute |
| 0x10 | Set_Attribute_Single | Writes one attribute |
| 0x11 | Find_Next_Object_Instance | Discovers instances |
| 0x14 | Error Response | Used in some networks for error replies |
| 0x15 | Restore | Restores non-volatile settings |
| 0x16 | Save | Saves settings to non-volatile storage |
| 0x4B | Execute_PCCC | Encapsulated legacy PCCC command (vendor-specific use) |
| 0x4C | Read_Tag (Logix) | Vendor-specific, Rockwell Automation controller tag read |
| 0x4D | Write_Tag (Logix) | Vendor-specific, Rockwell Automation controller tag write |

Codes above 0x4A are commonly object-class-specific or vendor-specific; the last three rows are examples of vendor use, not universal CIP services.

#### Explicit Message Format (Request)

```plaintext
| Service Code (1 B) | Request Path Size (1 B, in 16-bit words) | Request Path (EPATH) | Request Data (variable) |
```

#### Explicit Message Format (Response)

```plaintext
| Reply Service (1 B) = Service Code | 0x80 | Reserved (1 B) | General Status (1 B) | Additional Status Size (1 B, words) | Additional Status | Response Data |
```

#### General Status Codes (Common)

| Code | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x01 | Connection failure |
| 0x02 | Resource unavailable |
| 0x03 | Invalid parameter value |
| 0x04 | Path segment error |
| 0x05 | Path destination unknown |
| 0x06 | Partial transfer |
| 0x07 | Connection lost |
| 0x08 | Service not supported |
| 0x09 | Invalid attribute value |
| 0x0A | Attribute list error |
| 0x0B | Already in requested mode/state |
| 0x0C | Object state conflict |
| 0x0E | Attribute not settable |
| 0x0F | Privilege violation |
| 0x13 | Not enough data |
| 0x14 | Attribute not supported |
| 0x15 | Too much data |
| 0x16 | Object does not exist |
| 0x1F | Vendor specific error |

### Required and Common Objects

#### Objects Required in Every CIP Device

| Object | Class Code | Purpose |
| --- | --- | --- |
| Identity | 0x01 | Device identification and general status |
| Message Router | 0x02 | Routes explicit messages to the correct object |
| Network-specific object | varies | For example, DeviceNet Object (0x03), TCP/IP Interface (0xF5) and Ethernet Link (0xF6) for EtherNet/IP |
| Connection Manager | 0x06 | Required for devices supporting connections (all connected messaging) |

#### Identity Object (Class 0x01)

Instance attributes (instance 1):

| Attr ID | Name | Type | Access |
| --- | --- | --- | --- |
| 1 | Vendor ID | UINT | Get |
| 2 | Device Type | UINT | Get |
| 3 | Product Code | UINT | Get |
| 4 | Revision (Major, Minor) | STRUCT of USINT, USINT | Get |
| 5 | Status | WORD | Get |
| 6 | Serial Number | UDINT | Get |
| 7 | Product Name | SHORT_STRING | Get |
| 8 | State | USINT | Get (optional) |

The Vendor ID is assigned by ODVA. The combination of Vendor ID, Device Type, Product Code, and major Revision is the **electronic key** used to validate that the correct device is installed.

#### Message Router Object (Class 0x02)

The Message Router receives an explicit request, parses the path, and dispatches the service to the target object. It also processes Multiple_Service_Packet requests.

#### Connection Manager Object (Class 0x06)

The Connection Manager handles connection establishment. Its main services:

| Code | Service | Description |
| --- | --- | --- |
| 0x52 | Unconnected_Send | Sends an unconnected message through routing hops |
| 0x54 | Forward_Open | Opens a connection (standard, up to 511-byte connection sizes) |
| 0x4E | Forward_Close | Closes a connection |
| 0x5B | Large_Forward_Open | Opens a connection with larger connection sizes (up to 65535 bytes) |
| 0x5A | Get_Connection_Owner | Reports connection ownership |
| 0x56 | Get_Connection_Data | Retrieves data about a connection |

#### Assembly Object (Class 0x04)

The Assembly Object groups attributes from multiple objects into a single block, so they can be transferred in one I/O message. Assemblies are the standard container for implicit (I/O) data.

| Attr ID | Name | Description |
| --- | --- | --- |
| 1 | Number of Members in List | Count of members (static assemblies may omit) |
| 2 | Member List | Structure of member paths and sizes |
| 3 | Data | The assembled byte array (input or output data) |
| 4 | Size | Size of the assembly data in bytes |

Assembly instances are typically identified as **Input assemblies** (device produces), **Output assemblies** (device consumes), and **Configuration assemblies**. Instance numbers are device profile specific; vendor-specific ranges typically begin at instance 100 (0x64). Exact ranges are profile dependent.

#### Connection Object (Class 0x05)

Represents one endpoint of a connection inside a device. Common instance types include Explicit Messaging connection and I/O connection.

#### Parameter Object (Class 0x0F)

Exposes configuration parameters with metadata (name, units, min, max, default, data type), enabling generic configuration tools to render device settings without a vendor-specific driver when combined with EDS.

#### Other Commonly Used Objects

| Class Code | Object |
| --- | --- |
| 0x03 | DeviceNet |
| 0x07 | Register |
| 0x08 | Discrete Input Point |
| 0x09 | Discrete Output Point |
| 0x0A | Analog Input Point |
| 0x0B | Analog Output Point |
| 0x0E | Presence Sensing |
| 0x10 | Parameter Group |
| 0x29 | Control Supervisor |
| 0x2A | AC/DC Drive |
| 0x2B | Acknowledge Handler |
| 0x2C | Overload |
| 0x2D | Softstart |
| 0x30 | Selection |
| 0x43 | S-Device Supervisor |
| 0x48 | Safety Supervisor |
| 0x4A | Safety Validator |
| 0xF4 | Port |
| 0xF5 | TCP/IP Interface |
| 0xF6 | Ethernet Link |
| 0x47 | Device Level Ring (DLR) |
| 0x43 (varies) | See specification for context-specific overlaps |

Class codes must be verified against the current ODVA specification, because some codes are reused across network adaptations or revised across editions.

### Class and Instance Attributes

Every class exposes **class attributes** (via instance 0) in addition to instance attributes.

| Class Attr ID | Name | Description |
| --- | --- | --- |
| 1 | Revision | Revision of the object class definition |
| 2 | Max Instance | Highest instance number currently created |
| 3 | Number of Instances | Count of instances |
| 4 | Optional attribute list | List of optional instance attributes implemented |
| 5 | Optional service list | List of optional services implemented |
| 6 | Maximum ID Number Class Attributes | Highest class attribute ID implemented |
| 7 | Maximum ID Number Instance Attributes | Highest instance attribute ID implemented |

Class attributes 1 to 7 are the standard set defined by the specification for objects that implement them; support for attributes 2 to 7 can vary by class.

### CIP Data Types

#### Elementary Data Types

| Type | Code | Size |
| --- | --- | --- |
| BOOL | 0xC1 | 1 byte (1 bit meaningful) |
| SINT | 0xC2 | 1 byte signed |
| INT | 0xC3 | 2 bytes signed |
| DINT | 0xC4 | 4 bytes signed |
| LINT | 0xC5 | 8 bytes signed |
| USINT | 0xC6 | 1 byte unsigned |
| UINT | 0xC7 | 2 bytes unsigned |
| UDINT | 0xC8 | 4 bytes unsigned |
| ULINT | 0xC9 | 8 bytes unsigned |
| REAL | 0xCA | 4 bytes IEEE 754 |
| LREAL | 0xCB | 8 bytes IEEE 754 |
| STIME | 0xCC | 4 bytes |
| DATE | 0xCD | 2 bytes |
| TIME_OF_DAY | 0xCE | 4 bytes |
| DATE_AND_TIME | 0xCF | 6 bytes |
| STRING | 0xD0 | Variable (UINT length + characters) |
| BYTE | 0xD1 | 1 byte bit string |
| WORD | 0xD2 | 2 bytes bit string |
| DWORD | 0xD3 | 4 bytes bit string |
| LWORD | 0xD4 | 8 bytes bit string |
| STRING2 | 0xD5 | 16-bit character string |
| FTIME | 0xD6 | 4 bytes |
| LTIME | 0xD7 | 8 bytes |
| ITIME | 0xD8 | 2 bytes |
| STRINGN | 0xD9 | N-byte character string |
| SHORT_STRING | 0xDA | USINT length + characters |
| TIME | 0xDB | 4 bytes |
| EPATH | 0xDC | Packed path |
| ENGUNIT | 0xDD | Engineering units |
| STRINGI | 0xDE | International string |

#### Byte Ordering

CIP encodes multi-byte values in **little-endian** format on the wire. This applies to CIP data and paths, whereas the EtherNet/IP encapsulation header also uses little-endian for its fields. IP headers and Ethernet frames retain their usual network conventions.

### Connection Establishment

#### Connection Types

| Type | Description |
| --- | --- |
| Unconnected | Message is self-contained, using the Unconnected Message Manager (UCMM); higher overhead per message |
| Connected | Connection is set up via Forward_Open, uses connection IDs, allows resource pre-allocation and timeout monitoring |

#### Forward_Open Parameters

| Parameter | Description |
| --- | --- |
| Priority / Time_tick | Timing base for timeouts |
| Timeout ticks | Units for the connection timeout |
| O→T Connection ID | Originator-to-target connection identifier |
| T→O Connection ID | Target-to-originator connection identifier |
| Connection Serial Number | Unique per originator |
| Originator Vendor ID and Serial Number | Identify the originator |
| Connection Timeout Multiplier | Multiplier applied to the RPI to determine timeout |
| O→T / T→O RPI | Requested Packet Interval in microseconds |
| O→T / T→O Network Connection Parameters | Connection type (point-to-point, multicast), priority, fixed/variable size, connection size |
| Transport Class and Trigger | Production trigger (cyclic, change of state, application) and transport class (0 to 3) |
| Connection Path | Path to configuration assembly, consuming assembly (output), producing assembly (input) |

The timeout for a connection is:

$$T_{timeout} = RPI \times 2^{Multiplier}\ \ (\text{ multiplier encoded as } 4,\ 8,\ 16,\ ...,\ 512 \text{ times the RPI})$$

In practice, the Connection Timeout Multiplier field selects a multiplier from the set $\{4, 8, 16, 32, 64, 128, 256, 512\}$ applied to the RPI.

#### Transport Classes

| Class | Description |
| --- | --- |
| 0 | Producer-only or consumer-only, no acknowledgment or sequence count (typical for multicast I/O) |
| 1 | Class 0 plus a 16-bit sequence count prefix in data (typical for EtherNet/IP I/O) |
| 2 | Server/client with acknowledgment |
| 3 | Class 2 with support for explicit messaging with acknowledgment |

#### Connection Establishment Sequence

```mermaid
sequenceDiagram
    participant O as Originator (Scanner/PLC)
    participant T as Target (Adapter/Device)
    O->>T: Forward_Open request (via UCMM/Connection Manager)
    T->>T: Validate electronic key, path, parameters, allocate resources
    T-->>O: Forward_Open reply (success, connection IDs, API)
    loop Every RPI
        O->>T: Output data (consumed by target via O→T CID)
        T->>O: Input data (produced by target via T→O CID)
    end
    O->>T: Forward_Close
    T-->>O: Forward_Close reply
```

#### Actual Packet Interval

The target may adjust the requested packet interval; the reply returns the **Actual Packet Interval (API)**, which applies if it differs from the requested RPI. Engineers should compare RPI and API when troubleshooting timing.

### Device Profiles

A **device profile** is a formal definition of the object set, I/O data format, configuration parameters, and behavior for a device type, so that devices of the same profile from different vendors are interchangeable at the protocol level.

| Device Type Code | Profile |
| --- | --- |
| 0x00 | Generic Device (deprecated) |
| 0x02 | AC Drive |
| 0x03 | Motor Overload |
| 0x04 | Limit Switch |
| 0x05 | Inductive Proximity Switch |
| 0x06 | Photoelectric Sensor |
| 0x07 | General Purpose Discrete I/O |
| 0x09 | Resolver |
| 0x0C | Communications Adapter |
| 0x0E | Programmable Logic Controller |
| 0x10 | Position Controller |
| 0x13 | DC Drive |
| 0x15 | Contactor |
| 0x16 | Motor Starter |
| 0x17 | Soft Starter |
| 0x18 | Human-Machine Interface |
| 0x1A | Mass Flow Controller |
| 0x1B | Pneumatic Valve |
| 0x1C | Vacuum Pressure Gauge |
| 0x1D | Process Control Value |
| 0x1E | Residual Gas Analyzer |
| 0x1F | DC Power Generator |
| 0x20 | RF Power Generator |
| 0x21 | Turbomolecular Vacuum Pump |
| 0x22 | Encoder |
| 0x23 | Safety Discrete I/O Device |
| 0x24 | Fluid Flow Controller |
| 0x25 | CIP Motion Drive |
| 0x26 | CompoNet Repeater |
| 0x27 | Mass Flow Controller, Enhanced |
| 0x28 | CIP Modbus Device |
| 0x29 | CIP Modbus Translator |
| 0x2A | Safety Analog I/O Device |
| 0x2B | Generic Device (keyable) |
| 0x2C | Managed Ethernet Switch |
| 0x32 | ControlNet Physical Layer Component |

Vendor-specific device types occupy defined ranges (for example, 100 to 199 and 200 to 299 in the specification's allocation scheme). Verify individual codes against the current ODVA publication because the list is extended over time.

Device profiles specify:

1. Required objects and optional objects.
2. Required and optional attributes and services.
3. Standard I/O assemblies (instance numbers and data formats).
4. Device behavior (state machines).
5. Configuration parameters and defaults.

### Electronic Data Sheets (EDS)

An **EDS** is an ASCII file that describes a device's identity, parameters, assemblies, connections, and capabilities for configuration tools.

#### EDS Section Structure

| Section | Content |
| --- | --- |
| `[File]` | File description, creation date, revision |
| `[Device]` | Vendor code, Vendor name, product type, product code, major/minor revision, product name, catalog number |
| `[Device Classification]` | Class 1, Class 2, etc. |
| `[Params]` | Configurable parameters |
| `[EnumPar]` | Enumerated parameter values |
| `[Assembly]` | Assembly definitions |
| `[Connection Manager]` | Connection definitions (I/O connections with size, RPI, trigger) |
| `[Port]` | Physical port descriptions |
| `[Capacity]` | Connection and message capacity |
| `[Groups]` | Parameter grouping |
| `[Modular]` | Modular device slot information (may vary) |

#### Minimal EDS Example

```plaintext
[File]
    DescText = "Example Discrete I/O Adapter";
    CreateDate = 01-15-2024;
    CreateTime = 10:00:00;
    Revision = 1.1;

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

[Assembly]
    Assem100 =
        "Output Assembly",
        "",
        1,
        0x0000,
        ,,
        8,
        16;
    Assem101 =
        "Input Assembly",
        "",
        2,
        0x0000,
        ,,
        8,
        16;

[Connection Manager]
    Connection1 =
        0x04010002,
        0,, 
        0x2F01,
        0x2F01,
        0x2F01,
        "Exclusive Owner",
        "",
        "20 04 24 64 2C 64 2C 65";
```

The exact field order and syntax follow the ODVA EDS specification (Volume 1, Chapter 7); the sample above is illustrative and may need adjustment for a real tool. [Unverified: field values in this sample are placeholders]

The connection path in the sample (`20 04 24 64 2C 64 2C 65`) reads as: Assembly class 0x04, instance 0x64 as configuration, followed by connection points 0x64 (output) and 0x65 (input).

### Practical Examples

#### Example 1: Reading the Identity Object Using Python (pycomm3)

```python
from pycomm3 import CIPDriver, Services

with CIPDriver("192.168.1.10") as drv:
    # Get_Attributes_All on Identity Object (class 0x01, instance 1)
    response = drv.generic_message(
        service=Services.get_attributes_all,
        class_code=0x01,
        instance=1,
        connected=False,
    )
    print(response)

    # Get_Attribute_Single: Product Name (attribute 7)
    response = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=0x01,
        instance=1,
        attribute=7,
        connected=False,
    )
    print(response.value)
```

Library API details vary by version; consult the pycomm3 documentation.

#### Example 2: Raw Get_Attribute_Single Request Bytes

Read the Identity Vendor ID (class 0x01, instance 1, attribute 1):

| Field | Bytes |
| --- | --- |
| Service | `0E` |
| Request Path Size | `03` (3 words) |
| Request Path | `20 01 24 01 30 01` |

Request payload: `0E 03 20 01 24 01 30 01`

A successful response returns:

| Field | Bytes |
| --- | --- |
| Reply Service | `8E` |
| Reserved | `00` |
| General Status | `00` |
| Additional Status Size | `00` |
| Data (Vendor ID as UINT, little-endian) | e.g., `01 00` for Vendor ID 1 |

#### Example 3: Unconnected Explicit Message Over EtherNet/IP

On EtherNet/IP, a CIP request is wrapped in an encapsulation header and a Common Packet Format (CPF).

```plaintext
Encapsulation Header (24 bytes):
  Command (UINT)          : 0x006F  (SendRRData)
  Length (UINT)           : length of the data portion
  Session Handle (UDINT)  : obtained by RegisterSession (0x0065)
  Status (UDINT)          : 0
  Sender Context (8 B)    : echoed by the target
  Options (UDINT)         : 0

Command Specific Data:
  Interface Handle (UDINT): 0 (CIP)
  Timeout (UINT)          : seconds
  Item Count (UINT)       : 2
  Item 1: Null Address Item (Type ID 0x0000, Length 0)
  Item 2: Unconnected Data Item (Type ID 0x00B2, Length N)
           Data: CIP request (service, path size, path, data)
```

Session setup requires RegisterSession before SendRRData; the target returns a Session Handle used on all later encapsulation commands.

For implicit I/O, the I/O payload travels in UDP packets using the Sequenced Address Item (Type ID 0x8002) and Connected Data Item (Type ID 0x00B1).

#### Example 4: Forward_Open Path Interpretation

A connection path of `20 04 24 01 2C 96 2C 64` decodes as:

| Segment | Meaning |
| --- | --- |
| `20 04` | Class 0x04 (Assembly) |
| `24 01` | Instance 0x01 (configuration assembly) |
| `2C 96` | Connection point 0x96 (150), output/consumed assembly |
| `2C 64` | Connection point 0x64 (100), input/produced assembly |

The relationship between the O→T and T→O connection points and the direction of data flow depends on the device's EDS and on which side is the producer.

### Routing in CIP

CIP supports routing across dissimilar networks using **port segments** in the path.

- The **Message Router** and the **Connection Manager** forward messages hop by hop.
- Each hop's port segment names the outgoing port number and the link address of the next node (for example, a backplane slot number, an IP address, or a DeviceNet MAC ID).
- A route path might traverse Ethernet, then a ControlLogix backplane, then ControlNet, then DeviceNet.

Example port segment: `01 03` means port 1 (backplane), link address 3 (slot 3).

$$Full\ Path = Route\ Path\ (port\ segments) + Target\ Object\ Path\ (logical\ segments)$$

### CIP Safety and CIP Sync Overview

| Extension | Purpose | Key Concept |
| --- | --- | --- |
| CIP Safety | Functional safety up to SIL 3 (IEC 61508) and PLe (ISO 13849) | Black channel principle: safety layer with CRCs, time stamps, and sequence checks over standard CIP transport |
| CIP Sync | Time synchronization | Uses IEEE 1588 Precision Time Protocol to synchronize device clocks |
| CIP Motion | Coordinated motion control | Uses CIP Sync time base and a Motion Axis Object; supports drives with distributed timing |
| CIP Security | Secure communication | Uses TLS/DTLS, certificates, and user authentication for EtherNet/IP |

Certification level and applicability depend on the implementing product and its approval; these are architectural capabilities, not guarantees for any given device.

### Design and Troubleshooting Guidelines

**Key Points**

- Always identify a resource by the complete tuple of node address, class, instance, and attribute.
- Use instance 0 to retrieve class-level information such as revision and number of instances when exploring an unfamiliar device.
- Use Get_Attributes_All on the Identity Object as the first diagnostic step to verify communication and confirm the electronic key values.
- For I/O connection failures, check Forward_Open extended status codes (for example, 0x0100 connection in use, 0x0106 ownership conflict, 0x0111 RPI not supported, 0x0114 vendor ID or product code mismatch, 0x0115 product type mismatch, 0x0116 revision mismatch, 0x0117 invalid produced or consumed application path, 0x0203 connection timed out).
- Electronic keying mismatches are a common cause of failed connections; set the key to Compatible Module or Exact Match according to the change management policy.
- Compare RPI against the API returned by the device and the network's bandwidth capacity.
- For multicast I/O, confirm switches support IGMP snooping (or configure static multicast filtering), because unmanaged switches flood multicast traffic to all ports.
- Endianness errors are common when parsing raw CIP data; remember the little-endian byte order.

#### Diagnostic Tools

| Tool | Use |
| --- | --- |
| Wireshark | Decodes EtherNet/IP, CIP, and CIP Safety with the built-in `enip` and `cip` dissectors |
| RSLinx / Studio 5000 Who Active | Browses devices and reads identity data (vendor tools) |
| ODVA Conformance Test Tool | Device conformance verification (through ODVA test services) |
| EDS Hardware Installation Tool | Registers EDS files in vendor engineering software |
| pycomm3, cpppo, OpENer | Open-source stacks and libraries for scripting and device development |

Wireshark display filters:

```plaintext
enip
cip
cip.service == 0x0e
enip.command == 0x6f
cip.class == 0x01
```

### Architecture Comparison Summary

| Aspect | Traditional Fieldbus Model | CIP Model |
| --- | --- | --- |
| Data addressing | Node address and register or process image offset | Class/instance/attribute path |
| Communication model | Master/slave or source/destination | Producer/consumer |
| Device description | Vendor-specific or GSD/EDS variants | Object model plus EDS plus device profiles |
| Network independence | Tied to one network | Same object model across EtherNet/IP, DeviceNet, ControlNet, CompoNet |
| Real-time and configuration traffic | Often separate mechanisms | Implicit vs explicit messaging in one protocol |

### Conclusion

CIP provides a unified object-oriented application layer for industrial automation. Devices expose functionality as classes, instances, attributes, and services, addressed through logical EPATH segments, and communicate using a producer/consumer model with explicit (request/response) and implicit (I/O) messaging. The Connection Manager establishes connections through Forward_Open, the Assembly Object packages I/O data, device profiles enforce interoperability, and EDS files enable tool-driven configuration. Because the model is network-independent, the same knowledge applies across EtherNet/IP, DeviceNet, ControlNet, and CompoNet.

**Related Topics**

- EtherNet/IP encapsulation, CPF items, and UDP/TCP port usage
- DeviceNet physical layer, MAC ID assignment, and connection sets
- ControlNet scheduling and CTDMA
- CIP Safety architecture, Safety Supervisor and Safety Validator objects
- CIP Sync and IEEE 1588 time synchronization
- CIP Motion and the Motion Axis Object
- CIP Security (TLS/DTLS, certificate profiles)
- EDS authoring and device profile conformance testing
- Connection Manager extended status codes and Forward_Open troubleshooting
- Device Level Ring (DLR) and Parallel Redundancy Protocol integration with EtherNet/IP