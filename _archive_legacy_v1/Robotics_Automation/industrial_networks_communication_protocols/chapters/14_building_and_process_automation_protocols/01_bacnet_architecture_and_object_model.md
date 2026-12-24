## BACnet Architecture and Object Model


### Overview

BACnet (Building Automation and Control Networks) is a data communication protocol for building automation and control systems (HVAC, lighting, access control, fire detection, metering, and elevators). It is standardized as ANSI/ASHRAE Standard 135 and adopted internationally as ISO 16484-5. The standard defines a vendor-neutral object model, a set of application services, and multiple data link options so that devices from different manufacturers can interoperate.

**Key Points**

- BACnet models every device as a collection of **objects**, each having a set of **properties**, accessed through standardized **services**.
- The protocol architecture is a collapsed four-layer stack (Physical, Data Link, Network, Application) derived from the OSI model.
- Multiple data links (BACnet/IP, MS/TP, Ethernet, BACnet/SC, and others) share a common network layer, allowing routing between media.
- Interoperability is described through **Protocol Implementation Conformance Statements (PICS)**, **BACnet Interoperability Building Blocks (BIBBs)**, and **Device Profiles**.
- The standard is revised regularly through addenda, so exact object types and features depend on the protocol revision a device implements.

### Protocol Architecture

#### Collapsed Layer Model

BACnet maps to four layers of the OSI model instead of seven.

| BACnet Layer | Approximate OSI Layers | Responsibility |
| --- | --- | --- |
| Application | 5-7 | Objects, properties, services, application protocol data units (APDUs) |
| Network | 3 (and part of 4) | Routing between networks, network numbers, network-layer messages |
| Data Link | 2 | Framing, media access, addressing per medium |
| Physical | 1 | Signaling and cabling |

#### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, sans-serif" font-size="12">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">BACnet Protocol Stack (svg_diagram)</text>
<rect x="200" y="50" width="360" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="380" y="80" text-anchor="middle">Application Layer (Objects, Properties, Services)</text>
<rect x="200" y="110" width="360" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="380" y="140" text-anchor="middle">Network Layer (NPDU, Routing, Network Numbers)</text>
<rect x="60" y="180" width="130" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="125" y="210" text-anchor="middle">BACnet/IP (UDP)</text>
<rect x="200" y="180" width="130" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="265" y="210" text-anchor="middle">MS/TP (RS-485)</text>
<rect x="340" y="180" width="130" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="405" y="210" text-anchor="middle">BACnet/SC (WebSocket)</text>
<rect x="480" y="180" width="130" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="545" y="210" text-anchor="middle">ISO 8802-3 Ethernet</text>
<rect x="620" y="180" width="110" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="675" y="210" text-anchor="middle">PTP / ZigBee</text>
<rect x="60" y="250" width="670" height="50" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="395" y="280" text-anchor="middle">Physical Layer (Ethernet, RS-485, Fiber, Wireless)</text>
<line x1="380" y1="100" x2="380" y2="110" stroke="#000" stroke-width="2" />
<line x1="380" y1="160" x2="380" y2="170" stroke="#000" stroke-width="2" />
<text x="380" y="345" text-anchor="middle" font-size="11">Data link options shown are representative; supported links depend on protocol revision.</text>
</svg>

#### Data Link Options

| Data Link | Medium | Notes |
| --- | --- | --- |
| BACnet/IP (Annex J) | UDP over IP, default port 47808 (0xBAC0) | Most common for backbone and supervisory networks; uses BVLL (BACnet Virtual Link Layer) |
| MS/TP (Master-Slave/Token-Passing) | RS-485 twisted pair | Common for field controllers; typical rates 9.6 to 115.2 kbit/s (higher rates appear in some products) |
| BACnet/SC (Secure Connect, Annex AB) | WebSocket over TLS | Adds authentication and encryption; hub-and-spoke logical topology |
| BACnet Ethernet (ISO 8802-3) | Ethernet with LLC | Non-IP Ethernet option, less common today |
| Point-to-Point (PTP) | EIA-232 | Dial-up and serial links |
| BACnet/ZigBee | ZigBee wireless | Defined in the standard, limited deployment |
| LonTalk tunneling | LonTalk | Defined in earlier revisions; usage is uncommon |

### Network Layer and Addressing

#### Network Numbers and Routing

- A **BACnet network** is one or more physical segments joined by repeaters or bridges, sharing a single **network number** (1 to 65534).
- A **BACnet internetwork** is two or more networks joined by **BACnet routers**.
- Only one path may exist between any two devices on an internetwork (the standard requires a loop-free topology at the BACnet network layer).
- Network-layer messages include `Who-Is-Router-To-Network`, `I-Am-Router-To-Network`, `Initialize-Routing-Table`, and `Reject-Message-To-Network`.

#### Device Addressing

A BACnet address combines a network number and a MAC address whose format depends on the data link.

| Data Link | MAC Address Format |
| --- | --- |
| BACnet/IP | 6 octets: 4-byte IPv4 address plus 2-byte UDP port |
| MS/TP | 1 octet (0-127 master, 128-254 slave) |
| Ethernet | 6-octet MAC address |
| BACnet/SC | 6-octet VMAC (virtual MAC) |

Device identity at the application layer is the **Device Object Identifier** (type Device plus instance number 0 to 4194302), which must be unique across the entire internetwork.

#### BACnet/IP Specifics

- **BBMD (BACnet Broadcast Management Device)**: forwards broadcast messages across IP subnets, since IP routers normally block broadcasts.
- **Foreign Device Registration**: lets a device on a subnet without a BBMD register with a remote BBMD to receive forwarded broadcasts.
- **BDT (Broadcast Distribution Table)** lists peer BBMDs; **FDT (Foreign Device Table)** lists registered foreign devices.
- Two BBMD distribution methods exist: one-hop (directed broadcast) and two-hop (unicast to peers).

#### MS/TP Specifics

- Token passing among master nodes; a node may transmit only while holding the token.
- Parameters include `Max_Master` (highest master MAC address polled) and `Max_Info_Frames` (frames per token hold).
- Practical segment limits: up to 32 unit loads per segment without repeaters, cable length about 1200 m at lower baud rates, and proper termination and biasing at the ends of the bus.
- Token rotation time grows with the number of masters, so heavily loaded MS/TP segments can respond slowly.

```mermaid
flowchart LR
    subgraph IPNet[Network 100 - BACnet/IP]
        WS[Workstation]
        CTRL1[IP Controller]
    end
    subgraph MSTP1[Network 200 - MS/TP]
        VAV1[VAV Controller]
        VAV2[VAV Controller]
    end
    R1[BACnet Router]
    WS --- R1
    CTRL1 --- R1
    R1 --- VAV1
    R1 --- VAV2
```

### Object Model

#### Concept

A BACnet device is a container of objects. Each **object** represents a piece of information or functionality (a sensor input, a setpoint, a schedule, a trend log) and is identified by an **Object Identifier**: a 32-bit value composed of a 10-bit object type and a 22-bit instance number.

$$ObjectID = (ObjectType \ll 22) \; | \; InstanceNumber$$

Every object exposes **properties**. Some properties are required (marked "R" in the standard), some optional ("O"), and some conditionally required. Every object has at least `Object_Identifier`, `Object_Name`, and `Object_Type`.

**Key Points**

- `Object_Name` is a character string unique within its device.
- `Object_Identifier` (type plus instance) is unique within its device.
- Proprietary objects and properties are permitted using vendor-specific type and property identifiers (object types 128 and above, property identifiers 512 and above).

#### Common Properties

| Property | Purpose |
| --- | --- |
| `Object_Identifier` | Unique type and instance |
| `Object_Name` | Human-readable unique name |
| `Object_Type` | Enumerated type |
| `Present_Value` | Current value of the object |
| `Description` | Free text |
| `Status_Flags` | Four flags: IN_ALARM, FAULT, OVERRIDDEN, OUT_OF_SERVICE |
| `Event_State` | NORMAL, FAULT, OFFNORMAL, HIGH_LIMIT, LOW_LIMIT, and others |
| `Out_Of_Service` | Decouples Present_Value from the physical input for testing |
| `Units` | Engineering units enumeration (analog objects) |
| `Reliability` | Fault detail such as NO_FAULT_DETECTED, OPEN_LOOP, SHORTED_LOOP |
| `Priority_Array` | 16-level command priority array (commandable objects) |
| `Relinquish_Default` | Value used when all priority slots are NULL |
| `Property_List` | List of properties the object supports |

#### Standard Object Types (Selected)

| Object Type | Category | Typical Use |
| --- | --- | --- |
| Analog Input (AI) | I/O | Temperature, pressure, or flow sensor reading |
| Analog Output (AO) | I/O | Valve or damper position command |
| Analog Value (AV) | Value | Setpoint, calculated value |
| Binary Input (BI) | I/O | Contact status, run feedback |
| Binary Output (BO) | I/O | Fan or pump start command |
| Binary Value (BV) | Value | Mode flag, enable |
| Multi-state Input (MSI) | I/O | Status with more than two states |
| Multi-state Output (MSO) | I/O | Multi-speed command |
| Multi-state Value (MSV) | Value | Operating mode |
| Device | System | Describes the device itself |
| Calendar | Scheduling | List of dates and date ranges |
| Schedule | Scheduling | Weekly and exception schedules driving property writes |
| Trend Log | Logging | Time-series collection of a monitored property |
| Trend Log Multiple | Logging | Multiple properties per log record |
| Event Log | Logging | Records event notifications |
| Notification Class | Alarming | Defines recipients and priorities for alarms |
| Event Enrollment | Alarming | Algorithmic event detection on any property |
| Alert Enrollment | Alarming | Notification of non-event conditions |
| Loop | Control | PID control loop |
| Program | Control | Represents an application program state |
| Command | Control | Writes multiple values in a single action |
| Life Safety Point / Zone | Safety | Fire and life safety inputs and groupings |
| Access Door, Access Point, Access Zone, Access User, Access Rights, Access Credential | Access control | Physical access control |
| Accumulator / Pulse Converter | Metering | Pulse counting and conversion |
| File | Data | File transfer (firmware, configuration) |
| Structured View | Organization | Hierarchical grouping of objects |
| Channel | Lighting/Control | Coordinated writes to multiple objects |
| Lighting Output, Binary Lighting Output | Lighting | Lighting control with fade and ramp |
| Network Port | Network | Configuration of network interfaces (introduced in later revisions) |
| Timer | Scheduling | Countdown timer behavior |
| Staging | Control | Stage-based control (later revisions) |
| Audit Log / Audit Reporter | Auditing | Records of operations (later revisions) |

The set of types above reflects a modern revision; older devices may implement only a subset, and the exact list depends on the standard revision. [Inference: readers should confirm against the PICS of a specific device.]

#### Commandable Objects and the Priority Array

Objects such as Analog Output, Binary Output, Multi-state Output, and (optionally) the Value types are **commandable**. Writes to `Present_Value` include a priority from 1 (highest) to 16 (lowest). The object stores commands in a 16-slot `Priority_Array` and uses the highest-priority non-NULL value; if none exist, it uses `Relinquish_Default`.

| Priority | Conventional Use |
| --- | --- |
| 1 | Manual-Life Safety |
| 2 | Automatic-Life Safety |
| 3-4 | Available |
| 5 | Critical Equipment Control |
| 6 | Minimum On/Off |
| 7 | Available |
| 8 | Manual Operator |
| 9-15 | Available (commonly used by automation, scheduling, optimization) |
| 16 | Available (lowest priority) |

Priorities 1, 2, 5, and 6 have standardized meanings; the rest are assignable by the project.

To release a command, a client writes NULL at the same priority it previously used.

```mermaid
flowchart TD
    W1[Write 72F at priority 16] --> PA[Priority Array]
    W2[Write 68F at priority 8] --> PA
    W3[Write 55F at priority 5] --> PA
    PA --> SEL{Highest non-NULL slot}
    SEL -->|Priority 5| PV[Present_Value = 55F]
    RD[Relinquish_Default] -.->|Used only if all slots NULL| PV
```

### Services

BACnet services are grouped into functional categories. Each service is carried in an APDU whose type indicates request, response, error, reject, abort, or unconfirmed.

#### Service Categories

| Category | Services | Purpose |
| --- | --- | --- |
| Alarm and Event | `ConfirmedEventNotification`, `UnconfirmedEventNotification`, `AcknowledgeAlarm`, `GetEventInformation`, `GetAlarmSummary`, `GetEnrollmentSummary`, `LifeSafetyOperation` | Alarm delivery and acknowledgment |
| File Access | `AtomicReadFile`, `AtomicWriteFile` | Read and write File objects |
| Object Access | `ReadProperty`, `ReadPropertyMultiple`, `ReadRange`, `WriteProperty`, `WritePropertyMultiple`, `CreateObject`, `DeleteObject`, `AddListElement`, `RemoveListElement` | Data access and object management |
| Remote Device Management | `DeviceCommunicationControl`, `ReinitializeDevice`, `ConfirmedTextMessage`, `TimeSynchronization`, `UTCTimeSynchronization` | Device-level operations |
| Virtual Terminal | `VT-Open`, `VT-Data`, `VT-Close` | Terminal sessions (rarely used) |
| Data Sharing / Discovery | `Who-Is`, `I-Am`, `Who-Has`, `I-Have` | Device and object discovery |
| Change of Value | `SubscribeCOV`, `SubscribeCOVProperty`, `ConfirmedCOVNotification`, `UnconfirmedCOVNotification` | Event-driven updates |

#### Confirmed and Unconfirmed Services

- **Confirmed** services require a response (or error/reject/abort) and use invoke IDs, timeouts, and retries. Examples: `ReadProperty`, `WriteProperty`.
- **Unconfirmed** services do not require a response. Examples: `Who-Is`, `I-Am`, `UnconfirmedCOVNotification`, `TimeSynchronization`.

#### Device Discovery Flow

```mermaid
sequenceDiagram
    participant C as Client
    participant N as Network
    participant D as Device (ID 1001)
    C->>N: Who-Is (broadcast, range 1000-1999)
    N->>D: Who-Is
    D-->>C: I-Am (Device 1001, max APDU, segmentation, vendor ID)
    C->>D: ReadProperty(Object_List)
    D-->>C: Object_List
    C->>D: ReadPropertyMultiple(Object_Name, Present_Value, Units)
    D-->>C: Property values
```

#### Change of Value (COV)

- A client sends `SubscribeCOV` for an object with a lifetime and a confirmed or unconfirmed notification preference.
- The server sends a notification on initial subscription and whenever the value changes by more than `COV_Increment` (analog) or the state changes (binary and multi-state), or when Status_Flags change.
- Subscriptions expire and must be renewed; a lifetime of 0 means indefinite in some implementations, so behavior varies by product.
- COV reduces polling traffic significantly, especially on MS/TP.

#### Alarming and Event Reporting

BACnet supports two reporting mechanisms:

- **Intrinsic reporting**: the object itself monitors its Present_Value against limit properties (`High_Limit`, `Low_Limit`, `Deadband`, `Time_Delay`) and generates notifications through a Notification Class.
- **Algorithmic reporting**: an Event Enrollment object monitors a property of another object using an event algorithm (for example `OUT_OF_RANGE`, `CHANGE_OF_STATE`, `FLOATING_LIMIT`, `COMMAND_FAILURE`).

Alarm transitions are `TO-OFFNORMAL`, `TO-FAULT`, and `TO-NORMAL`. Notification Class objects define recipient lists, priorities per transition, and acknowledgment requirements.

### Encoding and Message Structure

- Application data is encoded using **ASN.1-derived BACnet encoding rules**, with context tags and application tags.
- The network protocol data unit (NPDU) precedes the APDU and includes a version byte (always 1), control flags, and optional destination and source addresses, hop count, and network-layer message type.
- APDU types include Confirmed-Request, Unconfirmed-Request, SimpleACK, ComplexACK, SegmentACK, Error, Reject, and Abort.
- **Segmentation** allows APDUs larger than the data link maximum to be split; devices declare their segmentation support and maximum APDU size in `I-Am`.

Typical BACnet/IP frame layout:

```text
[ IP header ][ UDP header (port 47808) ][ BVLC header ][ NPDU ][ APDU ]
```

### Example: Reading a Property

**Example**

A client reads `Present_Value` of Analog Input 1 in device 1001 using the BACpypes3 Python library. The library API changes between versions, so this snippet is illustrative.

```python
import asyncio
from bacpypes3.app import Application
from bacpypes3.argparse import SimpleArgumentParser
from bacpypes3.pdu import Address

async def main():
    args = SimpleArgumentParser().parse_args()
    app = Application.from_args(args)
    try:
        value = await app.read_property(
            Address("192.168.1.50"),
            "analog-input,1",
            "present-value",
        )
        print(f"AI-1 Present_Value = {value}")
    finally:
        app.close()

asyncio.run(main())
```

**Output** (illustrative)

```text
AI-1 Present_Value = 21.7
```

#### Example: Object Definition (Conceptual)

```yaml
device:
  object_identifier: device,1001
  object_name: AHU-01-Controller
  objects:
    - object_identifier: analog-input,1
      object_name: SupplyAirTemp
      present_value: 13.2
      units: degrees-celsius
      status_flags: [false, false, false, false]
    - object_identifier: analog-output,1
      object_name: CoolingValvePosition
      present_value: 45.0
      units: percent
      priority_array: {16: 45.0}
      relinquish_default: 0.0
    - object_identifier: binary-output,1
      object_name: SupplyFanCmd
      present_value: active
    - object_identifier: schedule,1
      object_name: OccupancySchedule
```

### Interoperability Framework

#### PICS

The **Protocol Implementation Conformance Statement** (Annex A) is a manufacturer-supplied document listing the supported object types, properties, services, data links, character sets, and segmentation abilities for a product.

#### BIBBs

BACnet Interoperability Building Blocks are named groups of services that describe capabilities from the perspective of a client (A) or server (B).

| BIBB | Meaning |
| --- | --- |
| DS-RP-A / DS-RP-B | Data Sharing, ReadProperty (client / server) |
| DS-RPM-A / DS-RPM-B | Data Sharing, ReadPropertyMultiple |
| DS-WP-A / DS-WP-B | Data Sharing, WriteProperty |
| DS-COV-A / DS-COV-B | Data Sharing, Change of Value |
| AE-N-I-B | Alarm and Event, Notification Internal |
| SCHED-E-B | Scheduling, External |
| T-VMT-I-B | Trending, Viewing and Modifying Trends, Internal |
| DM-DDB-A / DM-DDB-B | Device Management, Dynamic Device Binding (Who-Is/I-Am) |

#### Device Profiles (Annex L)

| Profile | Typical Role |
| --- | --- |
| B-OWS | Operator Workstation |
| B-BC | Building Controller |
| B-AAC | Advanced Application Controller |
| B-ASC | Application Specific Controller |
| B-SA | Smart Actuator |
| B-SS | Smart Sensor |
| B-RTR | Router |
| B-GW | Gateway |
| B-BBC | BACnet Broadcast Management Device |

#### BTL Certification

The **BACnet Testing Laboratories (BTL)**, operated by BACnet International, tests and lists products against the standard. A BTL listing gives stronger assurance than a PICS claim alone.

### Security

- Original BACnet includes an optional network security architecture (Clause 24) that saw minimal adoption.
- **BACnet/SC** (Addendum bj, incorporated into recent revisions) uses TLS 1.3 with mutual certificate authentication over WebSockets, a hub function for routing between nodes, and optional direct connections between nodes.
- Recommended practices for BACnet/IP and MS/TP deployments:
  - Segment BACnet networks with VLANs and firewalls; restrict UDP 47808.
  - Limit BBMD and foreign-device registration to trusted sources.
  - Disable unused write access and use appropriate priorities.
  - Monitor for unauthorized `Who-Is` sweeps and `WriteProperty` operations.
  - Use VPNs for remote access rather than exposing BACnet directly.

### Design Considerations

- **Object naming**: adopt a consistent naming convention (for example `Site.Building.Equipment.Point`) since `Object_Name` is the main point-mapping key in supervisory systems.
- **Device instance planning**: assign device instances in structured ranges per network to avoid duplicates.
- **Polling versus COV**: prefer COV for values that change slowly and matter in near-real-time; use `ReadPropertyMultiple` to batch polls.
- **MS/TP loading**: limit master count and `Max_Info_Frames` tuning to maintain acceptable token rotation; consider routing high-traffic devices to IP.
- **Priority discipline**: document priority assignments to prevent stuck overrides at high priority.
- **Time synchronization**: distribute time with `TimeSynchronization` or `UTCTimeSynchronization` so trend logs and alarms are consistent.
- **Segmentation limits**: keep `Max_APDU_Length_Accepted` in mind when reading large `Object_List` properties.

### Common Pitfalls

- Duplicate device instance numbers across the internetwork causing binding failures.
- Duplicate BBMD entries or multiple BBMDs on the same subnet producing broadcast storms.
- Leaving points at a manual override priority (for example priority 8) after commissioning.
- Incorrect MS/TP termination, biasing, or duplicate MAC addresses.
- Assuming all devices support `ReadPropertyMultiple`, COV, or segmentation without checking the PICS.
- Confusing `Object_Name` with `Description` when mapping points.
- Relying on `Out_Of_Service` left set to true, which freezes `Present_Value` from the physical input.
- Routing loops created by multiple paths between networks.

**Conclusion**

BACnet's strength lies in its uniform object model: every device presents typed objects with standardized properties, discoverable and accessible through a small set of interoperable services, regardless of the underlying data link. Understanding the layered architecture, network numbering and routing, the object and property structure, the priority array, and the service categories provides the foundation for designing, commissioning, and securing BACnet systems. Behavior can vary across vendors and protocol revisions, so device PICS statements and BTL listings should guide integration decisions.

**Related Topics**

- BACnet/SC configuration: hubs, node certificates, and failover
- BACnet/IP BBMD design and multi-subnet deployment
- MS/TP physical layer design, tuning, and troubleshooting
- Alarm and event algorithm configuration in depth
- Scheduling, calendars, and trend log configuration
- BACnet Web Services (RESTful interface, Annex W) and BACnet/WS
- BACnet gateway mapping to Modbus, LonWorks, and OPC UA
- Haystack and Brick semantic tagging for BACnet points
- BACnet network analysis with Wireshark
- BACnet building automation cybersecurity guidance (IEC 62443 alignment)