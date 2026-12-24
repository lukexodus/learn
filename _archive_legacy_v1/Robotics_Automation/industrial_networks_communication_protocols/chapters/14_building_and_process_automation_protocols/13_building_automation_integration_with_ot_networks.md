## Building Automation Integration with OT Networks


### Scope and Objectives

A **Building Automation System (BAS)**, also called a Building Management System (BMS) or Building Control System, monitors and controls building services: HVAC, lighting, metering, access, and interfaces to life-safety systems. **Operational Technology (OT)** is the hardware and software that monitors or controls physical processes, such as industrial control systems (ICS), SCADA, and PLC networks. Integration connects the two domains so that:

- Process plants, cleanrooms, data centers, hospitals, and campuses coordinate facility conditions (temperature, humidity, differential pressure, power) with production or mission state.
- Energy, demand-response, and sustainability analytics see both building and process loads.
- Alarms from facility systems reach the operations center that already handles process alarms.
- Enterprise systems (CMMS, ERP, cloud analytics, fault detection and diagnostics) receive normalized data without direct access to controllers.

**Key Points**

- BAS networks are historically flat, trust-based, and built around protocols with little or no native authentication. Integration is therefore as much a network-security and segmentation problem as a protocol-translation problem.
- The dominant BAS protocols are BACnet, Modbus, LonWorks, and KNX, plus vendor-specific interfaces. OT integration layers are typically OPC UA, MQTT (often with Sparkplug), and SNMP.
- The safe default is **read-mostly integration through a gateway or supervisory server in a defined zone**, with tightly governed write paths and hardwired safety interlocks that never depend on the integration path.
- Behavior of specific products (object limits, COV subscription counts, timeouts) varies by vendor and firmware. Verify against the device's Protocol Implementation Conformance Statement (PICS) and datasheets.

### Building Automation System Architecture

BAS architectures are commonly described in three tiers.

| Tier | Typical devices | Typical protocols | Function |
| --- | --- | --- | --- |
| Field | Sensors, actuators, dampers, valves, VFDs, meters, lighting ballasts, room controllers | Analog/digital I/O, Modbus RTU, BACnet MS/TP, LonWorks TP/FT-10, KNX TP, DALI, M-Bus | Measurement and actuation |
| Automation | DDC controllers, application-specific controllers (VAV, fan coil), plant controllers, BACnet routers | BACnet/IP, BACnet MS/TP, Modbus TCP, LonWorks/IP | Local control loops, schedules, trends, alarms |
| Management | BAS server, operator workstation, historian, gateway/integration server | BACnet/IP, HTTPS, OPC UA, MQTT, SNMP, vendor APIs | Supervision, visualization, data aggregation, integration |

#### BACnet Device Profiles

BACnet defines standardized device profiles that express capability classes:

| Profile | Name | Role |
| --- | --- | --- |
| B-OWS | Operator Workstation | UI, alarm and trend viewing, commands |
| B-BC | Building Controller | General-purpose controller with scheduling, trending, alarming |
| B-AAC | Advanced Application Controller | Programmable field controller with scheduling and alarming |
| B-ASC | Application Specific Controller | Fixed-function controllers (VAV, fan coil) |
| B-SA | Smart Actuator | Simple actuator device |
| B-SS | Smart Sensor | Simple sensor device |

Profiles matter for integration because they tell you which services (COV, ReadPropertyMultiple, event reporting) a device is guaranteed to support.

### Protocol Landscape

| Protocol | Governing standard | Transport and port | Native security | Typical integration role |
| --- | --- | --- | --- | --- |
| BACnet/IP | ANSI/ASHRAE 135, ISO 16484-5 | UDP 47808 (0xBAC0) | None in legacy deployments | Controller-to-server and controller-to-controller |
| BACnet MS/TP | ANSI/ASHRAE 135 | RS-485, 9.6 to 115.2 kbps | None | Terminal-unit and field trunks |
| BACnet/SC | ANSI/ASHRAE 135 Annex AB | WebSocket over TLS (TCP) | TLS 1.3 with mutual X.509 authentication | Secure BACnet backbone |
| Modbus TCP | Modbus Organization | TCP 502 | None | Meters, chillers, VFDs, UPS, gateways |
| Modbus RTU | Modbus over serial | RS-485/RS-232 | None | Field devices |
| LonWorks | ISO/IEC 14908, ANSI/CEA-709 | TP/FT-10 at 78.125 kbps; LonWorks/IP (CEA-852) over UDP | Optional authentication in the protocol [Inference: rarely enabled in practice] | Legacy installed base |
| KNX | ISO/IEC 14543-3, EN 50090 | TP at 9600 bps; KNXnet/IP over UDP 3671 | KNX Data Secure and IP Secure | Rooms, lighting, blinds |
| OPC UA | IEC 62541 | TCP 4840 (`opc.tcp`), also HTTPS | X.509, sign/encrypt, user tokens | IT/OT integration |
| MQTT | OASIS MQTT 3.1.1 and 5.0 | TCP 1883, TLS 8883 | TLS plus broker authentication | Telemetry to brokers and cloud |
| Sparkplug B | Eclipse Sparkplug | MQTT topic namespace and protobuf payloads | Inherits MQTT | Structured OT data over MQTT |
| SNMP | RFC 3411 series | UDP 161/162 | SNMPv3 authentication and privacy | UPS, PDU, network gear |
| Niagara Fox | Vendor-defined (Tridium) | TCP 1911; TLS variant 4911 | Varies by configuration | Vendor-framework integration |

#### BACnet in Depth

**Data link options.** ASHRAE 135 supports several data links, including BACnet/IP (Annex J), MS/TP, Point-to-Point, Ethernet, and BACnet/SC. Multiple data links join through **BACnet routers**, and each data-link network has a **network number** (1 to 65534) that must be unique across the internetwork.

**Identifiers.** Each device has a Device object whose **Object_Identifier** instance number is 0 to 4194302, with 4194303 reserved as the wildcard. Duplicate device instances anywhere on an internetwork cause unpredictable discovery and binding behavior.

**Object model.** Data is exposed as typed objects with properties.

| Object type | Type ID | Typical use |
| --- | --- | --- |
| Analog Input / Output / Value | 0 / 1 / 2 | Temperatures, valve positions, setpoints |
| Binary Input / Output / Value | 3 / 4 / 5 | Status, commands, enables |
| Calendar | 6 | Holiday and exception dates |
| Device | 8 | Device identity and capabilities |
| Multi-state Input / Output / Value | 13 / 14 / 19 | Modes, enumerations |
| Notification Class | 15 | Alarm routing and priorities |
| Schedule | 17 | Time-based commands |
| Trend Log | 20 | On-device time series |

Commonly used properties:

| Property | ID | Meaning |
| --- | --- | --- |
| Object_Identifier | 75 | Type plus instance |
| Object_Name | 77 | Unique name within the device |
| Present_Value | 85 | Current value |
| Status_Flags | 111 | IN_ALARM, FAULT, OVERRIDDEN, OUT_OF_SERVICE |
| Out_Of_Service | 81 | Decouples the object from its physical input |
| Priority_Array | 87 | 16-level command arbitration (commandable objects) |
| Relinquish_Default | 104 | Value used when all priority slots are empty |
| Units | 117 | Engineering units enumeration |
| COV_Increment | 22 | Change threshold for COV notifications |

**Services relevant to integration.**

| Service | Confirmed? | Service choice | Purpose |
| --- | --- | --- | --- |
| Who-Is / I-Am | Unconfirmed | 8 / 0 | Device discovery |
| Who-Has / I-Have | Unconfirmed | 7 / 1 | Object discovery by name or ID |
| ReadProperty | Confirmed | 12 | Read one property |
| ReadPropertyMultiple | Confirmed | 14 | Read many properties in one request (preferred for polling) |
| WriteProperty | Confirmed | 15 | Write one property, with priority |
| WritePropertyMultiple | Confirmed | 16 | Write many properties |
| SubscribeCOV | Confirmed | 5 | Subscribe to change-of-value notifications |
| ConfirmedCOVNotification / UnconfirmedCOVNotification | Confirmed / Unconfirmed | 1 / 2 | Deliver COV events |
| ReadRange | Confirmed | 26 | Retrieve Trend Log records |
| TimeSynchronization / UTCTimeSynchronization | Unconfirmed | 6 / 9 | Clock distribution |

**Command priority arbitration.** Commandable objects hold a 16-slot Priority_Array. The active value comes from the lowest-numbered occupied slot. Writing NULL at a priority relinquishes that slot.

| Priority | Standard meaning | Integration guidance (design guidance, site policy varies) |
| --- | --- | --- |
| 1 | Manual Life Safety | Reserved for life-safety functions |
| 2 | Automatic Life Safety | Reserved for life-safety functions |
| 5 | Critical Equipment Control | Reserved for equipment protection logic |
| 6 | Minimum On/Off | Reserved for equipment timing logic |
| 8 | Manual Operator | Operator overrides |
| 9 to 16 | Available | External optimization, demand response, scheduling; assign each integrating system its own level |

**Change-of-value (COV).** A client sends SubscribeCOV with a lifetime in seconds. The device sends notifications when Present_Value changes by at least COV_Increment, or when Status_Flags change. The subscriber must renew before expiry, and renewing at roughly half the lifetime is common practice. COV reduces bus and network load versus polling but consumes device subscription slots. The maximum number of concurrent subscriptions is device-dependent.

**BACnet/IP framing.** BACnet/IP wraps the network-layer PDU (NPDU) in a **BACnet Virtual Link Control (BVLC)** header. The BVLC type byte is `0x81`. Selected function codes:

| BVLC function | Code |
| --- | --- |
| Original-Unicast-NPDU | 0x0A |
| Original-Broadcast-NPDU | 0x0B |
| Forwarded-NPDU | 0x04 |
| Register-Foreign-Device | 0x05 |
| Distribute-Broadcast-To-Network | 0x09 |
| Read-Broadcast-Distribution-Table / Write-BDT | 0x02 / 0x01 |

A local-broadcast Who-Is (no device range) on the wire:

```text
81 0B 00 08 01 00 10 08
|  |  |     |  |  |  +-- Service choice 8 = Who-Is
|  |  |     |  |  +----- APDU type 0x10 = Unconfirmed-Request
|  |  |     |  +-------- NPDU control 0x00 (no DNET, no reply expected)
|  |  |     +----------- NPDU version 1
|  |  +----------------- BVLC length = 8
|  +-------------------- Original-Broadcast-NPDU
+----------------------- BVLC type (BACnet/IP)
```

A global-broadcast Who-Is adds a destination network of `FFFF`, DLEN 0, and hop count 255:

```text
81 0B 00 0C 01 20 FF FF 00 FF 10 08
```

**Crossing IP subnets: BBMD and foreign devices.** IP routers do not forward broadcasts, so BACnet/IP uses a **BACnet Broadcast Management Device (BBMD)** on each subnet.

- Each BBMD holds a **Broadcast Distribution Table (BDT)** listing its peer BBMDs.
- A mask of `255.255.255.255` in a BDT entry means **two-hop** distribution: the message is sent to the peer as unicast and the peer rebroadcasts locally. A subnet mask means **one-hop** distribution, where the message is sent as a directed broadcast to the peer's subnet. This requires the routers to permit directed broadcasts.
- A single device that is not on a BBMD subnet (such as a laptop or integration server) can register as a **foreign device** with a BBMD using Register-Foreign-Device with a time-to-live in seconds. The BBMD stores it in its **Foreign Device Table (FDT)**.

Example BDT for three sites (identical on each BBMD, using two-hop mode):

| BBMD | IP address | UDP port | Distribution mask |
| --- | --- | --- | --- |
| Site A | 10.20.30.2 | 47808 | 255.255.255.255 |
| Site B | 10.21.30.2 | 47808 | 255.255.255.255 |
| Site C | 10.22.30.2 | 47808 | 255.255.255.255 |

**Note on NAT.** BACnet/IP addresses can be embedded in APDU payloads and in the BVLC Forwarded-NPDU. Network address translation between BACnet peers is therefore fragile, and routed or BBMD-based designs without NAT are preferred.

**BACnet/SC.** BACnet Secure Connect replaces broadcast-based discovery with a **hub-and-spoke** topology. Nodes open WebSocket connections over TLS 1.3 to a **hub** and may also establish **direct connections** to peers. Each node uses an operational X.509 certificate issued under a trusted certificate authority. Because it uses ordinary outbound TCP connections, it traverses firewalls more readily than UDP broadcast, and it removes the need for BBMDs. Support depends on device firmware, so mixed deployments commonly use BACnet/SC routers or gateways in front of legacy BACnet/IP segments.

#### Modbus in Depth

Modbus uses a client (master) and server (slave) model with a simple data model:

| Table | Access | Legacy address notation | Protocol address (0-based) |
| --- | --- | --- | --- |
| Coils | Read/write bits | 00001 to 09999 | 0 to 9998 |
| Discrete inputs | Read-only bits | 10001 to 19999 | 0 to 9998 |
| Input registers | Read-only 16-bit | 30001 to 39999 | 0 to 9998 |
| Holding registers | Read/write 16-bit | 40001 to 49999 | 0 to 9998 |

The most common off-by-one integration error is confusing the 1-based documentation notation (`40001`) with the 0-based protocol address (`0`). Some vendors document one or the other, so confirm with a test read.

Common function codes: 01 (read coils), 02 (read discrete inputs), 03 (read holding registers), 04 (read input registers), 05 (write single coil), 06 (write single register), 15/0x0F (write multiple coils), 16/0x10 (write multiple registers).

Exception responses set the high bit of the function code, followed by an exception code:

| Code | Meaning |
| --- | --- |
| 01 | Illegal function |
| 02 | Illegal data address |
| 03 | Illegal data value |
| 04 | Server device failure |
| 06 | Server device busy |
| 0A | Gateway path unavailable |
| 0B | Gateway target device failed to respond |

**Modbus TCP framing** uses a 7-byte MBAP header: Transaction ID (2 bytes), Protocol ID (2 bytes, always 0), Length (2 bytes), Unit ID (1 byte).

```text
Request  (read 2 holding registers from address 100, unit 1):
00 01 00 00 00 06 01 03 00 64 00 02

Response (registers 0x41B4 and 0x0000):
00 01 00 00 00 07 01 03 04 41 B4 00 00
```

**32-bit values.** A float32 spans two registers, and word order varies by vendor. The value 22.5 is `0x41B40000` in IEEE 754.

| Word order | Register 1 | Register 2 |
| --- | --- | --- |
| ABCD (big-endian) | 0x41B4 | 0x0000 |
| CDAB (word-swapped) | 0x0000 | 0x41B4 |

**RTU timing budget.** On a serial line at $B$ baud with 11 bits per character (start, 8 data, parity, stop), one character takes $11/B$ seconds. A request to read $N$ registers is 8 bytes. The response is $5+2N$ bytes. Frames are separated by at least $3.5$ character times of silence.

$$t_{poll} \approx \frac{11\,(8 + 5 + 2N)}{B} + 2\cdot\frac{3.5\cdot 11}{B} + t_{turnaround}$$

For $B=19200$ and $N=10$:

$$t_{poll} \approx \frac{11 \cdot 25 + 11 \cdot 8}{19200} + 2\cdot 2.0\ \text{ms} \approx 18.9\ \text{ms} + 4.0\ \text{ms} \approx 22.9\ \text{ms}$$

Adding a few milliseconds of device turnaround gives roughly 25 to 30 ms per poll, or about 35 to 40 polls per second on one serial segment. This is a shared budget across every device on that segment. Actual figures depend on device response time.

#### OPC UA as the Integration Layer

**OPC UA** (IEC 62541) is a platform-independent, service-oriented architecture with an information model, subscriptions, historical access, and alarms and conditions. For BAS integration it is commonly used because it carries typed, self-describing data with built-in security.

- **Endpoint**: `opc.tcp://host:4840` (default port; deployments vary).
- **Security modes**: `None`, `Sign`, `SignAndEncrypt`.
- **Security policies**: current profiles include `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, and `Aes256_Sha256_RsaPss`. Legacy policies such as `Basic128Rsa15` and `Basic256` are deprecated and should be disabled.
- **Authentication**: X.509 application instance certificates for applications, and username/password, certificate, or issued token for users.
- **Subscriptions**: a client creates monitored items with a sampling interval, deadband, and queue size, and the server sends DataChange notifications on a publishing interval.
- **Alarms and Conditions**: a standardized model for alarm state, acknowledgment, and severity, suitable for mapping BACnet event reporting.

#### MQTT and Sparkplug

**MQTT** is a publish/subscribe transport through a central broker. **Sparkplug B** defines a topic namespace, birth/death lifecycle, and a protobuf payload on top of MQTT:

```text
spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}
```

| Message type | Purpose |
| --- | --- |
| NBIRTH / NDEATH | Edge node online (full metric set) / offline (via MQTT Last Will) |
| DBIRTH / DDEATH | Device online / offline |
| NDATA / DDATA | Metric changes |
| NCMD / DCMD | Commands to edge node or device |
| STATE | Primary host application state |

Birth certificates let subscribers discover the full point list and detect stale data when a death certificate arrives, which suits gateway-to-cloud or gateway-to-IDMZ telemetry.

### Integration Reference Architecture

#### Purdue Model and IEC 62443 Refresher

The **Purdue Enterprise Reference Architecture (Purdue Model)** organizes industrial systems into hierarchical levels: Level 0 (physical process, sensors, actuators), Level 1 (basic control), Level 2 (supervisory control), Level 3 (site operations), and Levels 4 and 5 (enterprise IT). A **Level 3.5 Industrial DMZ (IDMZ)** separates OT from IT.

**ISA/IEC 62443** is the industrial automation and control systems (IACS) security standards series. It organizes assets into **zones** (groups with common security requirements) connected by **conduits** (controlled communication paths). It defines target security levels (SL 1 to 4) and seven foundational requirements: identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability.

#### Mapping the BAS into the Model

The BAS is generally treated as its own zone, roughly aligned to Levels 0 to 2, with a conduit to the site OT network and a second conduit to the IDMZ for outbound data.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 470" width="720" height="470" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>BAS and OT Integration Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="720" height="470" fill="#ffffff" />
<text x="20" y="22" font-size="14" font-weight="bold" fill="#111111">BAS and OT Integration Reference Architecture (svg_diagram)</text>
<rect x="20" y="36" width="520" height="56" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="34" y="58" font-weight="bold" fill="#111111">Levels 4-5: Enterprise IT</text>
<text x="34" y="78" fill="#111111">ERP, CMMS, cloud analytics and FDD, identity services</text>
<rect x="20" y="96" width="520" height="16" fill="#fed7aa" stroke="#c2410c" />
<text x="280" y="108" text-anchor="middle" font-size="11" fill="#111111">F1: IT/OT firewall (outbound-initiated, allow-listed)</text>
<rect x="20" y="116" width="520" height="56" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="34" y="138" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ (IDMZ)</text>
<text x="34" y="158" fill="#111111">MQTT broker, OPC UA aggregator, historian replica, jump host</text>
<rect x="20" y="176" width="520" height="16" fill="#fed7aa" stroke="#c2410c" />
<text x="280" y="188" text-anchor="middle" font-size="11" fill="#111111">F2: OT firewall (IDMZ to site operations)</text>
<rect x="20" y="196" width="520" height="62" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="34" y="218" font-weight="bold" fill="#111111">Levels 3-2: Site operations and supervision</text>
<text x="34" y="238" fill="#111111">SCADA/HMI, process historian, BAS supervisory server</text>
<rect x="20" y="262" width="520" height="16" fill="#fed7aa" stroke="#c2410c" />
<text x="280" y="274" text-anchor="middle" font-size="11" fill="#111111">F3: BAS conduit firewall (protocol and function-code allow-list)</text>
<rect x="20" y="282" width="520" height="74" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="34" y="304" font-weight="bold" fill="#111111">Levels 2-1: BAS zone</text>
<text x="34" y="322" fill="#111111">Protocol gateway (BACnet, Modbus, OPC UA), DDC controllers on BACnet/IP</text>
<text x="34" y="340" fill="#111111">BACnet routers and BBMD, MS/TP trunks</text>
<rect x="20" y="360" width="520" height="58" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="34" y="382" font-weight="bold" fill="#111111">Level 0: Field devices</text>
<text x="34" y="402" fill="#111111">Sensors, dampers, valves, VFDs, power meters (Modbus), lighting (DALI)</text>
<rect x="560" y="196" width="140" height="222" rx="6" fill="#f3f4f6" stroke="#374151" stroke-dasharray="6,4" />
<text x="630" y="220" text-anchor="middle" font-weight="bold" fill="#111111">Safety-related</text>
<text x="630" y="236" text-anchor="middle" font-weight="bold" fill="#111111">zone</text>
<text x="630" y="264" text-anchor="middle" font-size="11" fill="#111111">Fire alarm panel</text>
<text x="630" y="280" text-anchor="middle" font-size="11" fill="#111111">Life-safety systems</text>
<text x="630" y="296" text-anchor="middle" font-size="11" fill="#111111">Hardwired interlocks</text>
<text x="630" y="326" text-anchor="middle" font-size="11" fill="#111111">BAS monitors via dry</text>
<text x="630" y="342" text-anchor="middle" font-size="11" fill="#111111">contacts or a read-only</text>
<text x="630" y="358" text-anchor="middle" font-size="11" fill="#111111">gateway</text>
<line x1="540" y1="319" x2="560" y2="319" stroke="#374151" stroke-dasharray="4,3" />
<text x="20" y="446" font-size="11" fill="#111111">Conduits are documented, monitored, and default-deny. Zones follow ISA/IEC 62443.</text>
</svg>

**Zones and conduits**

| Conduit | From to | Allowed traffic (example) | Direction policy |
| --- | --- | --- | --- |
| C1 | Enterprise to IDMZ | HTTPS, MQTT over TLS to IDMZ broker | Initiated from inside, never into OT |
| C2 | IDMZ to site operations | OPC UA (TCP 4840), MQTT over TLS | Aggregator pulls or broker bridges, no inbound from enterprise |
| C3 | Site operations to BAS zone | BACnet/IP (UDP 47808), OPC UA to gateway, Modbus TCP (TCP 502) | Limited to named hosts; reads by default |
| C4 | BAS zone to services | NTP (UDP 123), DNS, syslog, certificate services | Named servers only |

### Integration Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Flat / direct | Enterprise or cloud systems talk directly to controllers | Simple | Exposes controllers, no protocol enforcement, high attack surface; avoid |
| Gateway / edge | A hardened protocol gateway polls or subscribes to BAS points and republishes via OPC UA or MQTT | Isolation, normalization, single conduit | Gateway becomes a critical component (needs redundancy and patching) |
| Supervisory bridge | The BAS supervisory server (or its integration driver) exposes data northbound | Reuses existing point database and trending | Vendor-specific; server compromise exposes the whole BAS |
| Outbound-only cloud connector | Edge agent initiates TLS to the cloud, no inbound holes | Reduced inbound exposure | Data governance and connector trust need review |
| Unidirectional (data diode) | Hardware-enforced one-way transfer to the IDMZ or IT | Strongest assurance against write-back | Cannot support commands, acknowledgments, or protocols that need replies without proxying |

```mermaid
flowchart LR
    subgraph FIELD["Field and Automation Level"]
        SENS["Sensors and Actuators"]
        DDC["DDC Controllers"]
        MSTP["MS/TP Trunks"]
    end
    subgraph BASZ["BAS Zone"]
        RTR["BACnet Router and BBMD"]
        GW["Protocol Gateway"]
    end
    subgraph SITE["Site Operations"]
        SCADA["SCADA and HMI"]
        HIST["Process Historian"]
    end
    subgraph DMZ["Industrial DMZ"]
        AGG["OPC UA Aggregator"]
        BRK["MQTT Broker"]
    end
    subgraph ENT["Enterprise and Cloud"]
        CMMS["CMMS and ERP"]
        CLOUD["Cloud Analytics"]
    end
    SENS -->|"4-20 mA and dry contacts"| DDC
    MSTP -->|"BACnet MS/TP"| RTR
    DDC -->|"BACnet/IP UDP 47808"| RTR
    RTR -->|"BACnet/IP"| GW
    GW -->|"OPC UA TCP 4840"| SCADA
    SCADA --> HIST
    GW -->|"OPC UA TCP 4840"| AGG
    AGG --> BRK
    BRK -->|"MQTT over TLS 8883"| CLOUD
    BRK -->|"HTTPS API"| CMMS
```

### Gateway and Point Mapping

The gateway is where the engineering effort concentrates. Each mapped point needs an explicit definition of source, type, scaling, quality, and update method.

#### Point Mapping Example

A generic mapping file (format is illustrative and varies by gateway product):

```yaml
gateway: bas-gw-01
sources:
  - name: ahu1_bacnet
    protocol: bacnet-ip
    address: 10.20.30.21
    device_instance: 1201
    poll_interval_s: 30
    cov: true
  - name: chiller_meter
    protocol: modbus-tcp
    address: 10.20.40.15
    port: 502
    unit_id: 1
    poll_interval_s: 10
points:
  - id: AHU1.SAT
    source: ahu1_bacnet
    object: analogInput:3
    property: presentValue
    datatype: float
    unit: degC
    cov_increment: 0.2
    opcua_node: "ns=2;s=Building1.AHU1.SupplyAirTemp"
    access: read
  - id: AHU1.SAT_SP
    source: ahu1_bacnet
    object: analogValue:7
    property: presentValue
    datatype: float
    unit: degC
    access: write
    write_priority: 12
    write_limits: { min: 12.0, max: 18.0, max_step: 1.0 }
    opcua_node: "ns=2;s=Building1.AHU1.SupplyAirTempSetpoint"
  - id: CHW.POWER_KW
    source: chiller_meter
    register: { table: holding, address: 100, count: 2 }
    datatype: float32
    word_order: ABCD
    scale: 1.0
    unit: kW
    opcua_node: "ns=2;s=Building1.CHW.PowerKw"
    access: read
```

#### Data Quality and Status Mapping

BACnet Status_Flags carry information that has no direct Modbus equivalent. A gateway should translate them into a consistent quality model (for example, OPC UA StatusCode Good, Uncertain, Bad). The mapping is an implementation choice and should be documented per project. One reasonable mapping:

| BACnet condition | OPC UA quality | Notes |
| --- | --- | --- |
| No flags set | Good | Normal |
| FAULT set | Bad | Sensor or communication failure at the device |
| OUT_OF_SERVICE set | Uncertain | Value is manually or programmatically decoupled from the input |
| OVERRIDDEN set | Good with override annotation, or Uncertain | Value comes from a local override |
| IN_ALARM set | Good | Alarm is conveyed through the alarm model, not quality |
| Read timeout or error | Bad (with reason) | Distinguish communication loss from device fault |

#### Conversion Rules

- **Units**: convert to a consistent engineering unit set (SI recommended) at the gateway and record the source unit.
- **Scaling**: Modbus integers often use fixed-point scaling (for example, tenths of a degree). Apply $x_{eng} = x_{raw} \cdot k + b$ and document $k$ and $b$.
- **Deadband and COV**: apply the same significance threshold at the gateway that the consumer needs, to avoid publishing noise.
- **Timestamps**: BACnet Present_Value has no inherent timestamp. Use the gateway's receipt time, or read Trend Log records with ReadRange to get device timestamps. Keep gateway clocks synchronized.
- **Alarms**: map BACnet event states and Notification Class priorities to OPC UA Alarms and Conditions severity, and forward as syslog or SNMP traps where required.

### Network Engineering

#### Addressing and Segmentation

- Dedicate VLANs and IP subnets to the BAS zone, separate from IT and from process control networks.
- Keep BACnet/IP broadcast domains small. Distribute broadcasts only across BBMD links that need them.
- Assign static IP addresses to controllers and record every device instance number, network number, and MS/TP MAC in an inventory.
- Reserve non-overlapping ranges for device instances per site, for example 1000 to 1999 for Site A, so future site consolidation does not collide.

#### Load Estimation

For polling, the offered load on a link is approximately:

$$L = \frac{N \cdot S_{pair} \cdot 8}{T_{scan}}$$

where $N$ is the number of polled points, $S_{pair}$ is the total wire bytes for one request plus response (headers included), and $T_{scan}$ is the scan interval in seconds.

**Example** (design assumption: $S_{pair} = 120$ bytes for individual ReadProperty exchanges):

$$L = \frac{5000 \cdot 120 \cdot 8}{60} = 80{,}000\ \text{bit/s}$$

That is 80 kbps for 5000 points at 60 s. ReadPropertyMultiple amortizes header overhead across many properties and lowers $S_{pair}$ per point, and COV reduces load further for slowly changing values. Serial trunks (MS/TP, Modbus RTU) are far more constrained than Ethernet, so a gateway's aggregate polling of points behind one trunk must fit that trunk's budget.

**Choosing intervals.** Thermal processes change over minutes, so 30 to 60 s is usually adequate for temperatures, and power or pressure signals tied to faster dynamics may need shorter intervals. Use COV or event reporting for binary states and alarms.

#### Resilience

- Use redundant gateways, or a hot-standby pair, if the integration is operationally important. For two independent units with availability $A$ each, the parallel availability is:

$$A_{sys} = 1 - (1-A)^2$$

For $A = 0.99$, $A_{sys} = 0.9999$. This holds only if failures are independent and failover works. Shared power, shared switches, or shared configuration errors reduce the real figure.

- Run Rapid Spanning Tree or a ring protocol on the BAS network with tested convergence, since long convergence can look like a communication loss to BACnet confirmed services.
- Keep clock synchronization (NTP) available to controllers. Schedules, trend timestamps, and alarm times depend on it. BACnet TimeSynchronization and UTCTimeSynchronization can distribute time from the supervisory server.

#### Message Size Constraints

BACnet/IP supports a maximum APDU length of 1476 bytes. Large ReadPropertyMultiple responses can exceed a device's accepted APDU size, causing segmentation or aborts. Segmentation support is optional, so keep request batches within the device's `Max_APDU_Length_Accepted` and segmentation capability.

### Sequence: BACnet COV to OPC UA

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant G as Protocol Gateway
    participant A as AHU Controller
    C->>G: CreateSubscription and MonitoredItem for SupplyAirTemp
    G->>A: SubscribeCOV for analogInput 3, lifetime 300 s
    A-->>G: SimpleACK
    A->>G: UnconfirmedCOVNotification, Present_Value 13.4
    G-->>C: Publish DataChange, value 13.4, quality Good
    Note over G,A: Gateway renews subscription before 150 s elapse
    A->>G: UnconfirmedCOVNotification, Status_Flags FAULT
    G-->>C: Publish DataChange, quality Bad
```

### Security Architecture

#### Threats

| Threat | Mechanism | Consequence |
| --- | --- | --- |
| Internet exposure | BACnet/IP (UDP 47808), Modbus (TCP 502), and Niagara Fox (TCP 1911) reachable from outside and discoverable by internet-wide scanners | Unauthorized reads and writes |
| Unauthenticated writes | Legacy BACnet and Modbus accept commands from any peer that can reach them | Setpoint tampering, equipment damage, operational disruption |
| Discovery abuse | Who-Is broadcasts and ReadPropertyMultiple sweeps enumerate devices | Reconnaissance |
| Broadcast and reply storms | Misconfigured BBMDs or looped BDTs, mass Who-Is | Network degradation, controller communication loss |
| Vendor remote access | Persistent VPNs or shared credentials | Lateral movement into OT |
| Unpatched embedded devices | Long service life, rare firmware updates | Known vulnerabilities remain exploitable |
| Gateway compromise | Gateway bridges two trust zones | Pivot point between IT and OT |

#### Controls

| Control | Implementation | IEC 62443 foundational requirement |
| --- | --- | --- |
| Segmentation | Dedicated VLANs and firewalls with default-deny between zones | FR 5: Restricted data flow |
| Protocol and function allow-listing | Permit only required services and Modbus function codes (for example, only 03/04 for read-only meters), block WriteProperty from non-authorized hosts | FR 5, FR 2 |
| Authenticated transport | BACnet/SC, OPC UA `SignAndEncrypt`, MQTT over TLS, KNX Secure, SNMPv3 | FR 1, FR 4 |
| Least-privilege command paths | Named write accounts, per-system priority level, bounded setpoint ranges | FR 2 |
| Secure remote access | Jump host in the IDMZ, MFA, time-boxed vendor sessions, session recording | FR 1, FR 2 |
| Monitoring | Passive network monitoring and protocol-aware analysis; asset inventory from I-Am traffic | FR 6 |
| Hardening and patching | Disable unused services, change default credentials, track firmware, apply compensating controls where patching is impractical | FR 3, FR 7 |

**Example firewall conduit (nftables).** Behavior depends on kernel and nftables version. Test in a lab first.

```text
table inet bas_conduit {
  set bas_controllers {
    type ipv4_addr
    flags interval
    elements = { 10.20.30.0/24 }
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
    ct state invalid drop
    ct state established,related accept

    # Gateway polls BACnet/IP and Modbus TCP devices
    ip saddr 10.20.31.10 ip daddr @bas_controllers udp dport 47808 accept
    ip saddr 10.20.31.10 ip daddr @bas_controllers tcp dport 502 accept

    # Unsolicited COV notifications from controllers back to the gateway
    ip saddr @bas_controllers ip daddr 10.20.31.10 udp sport 47808 udp dport 47808 accept

    # SCADA OPC UA client to the gateway
    ip saddr 10.20.10.20 ip daddr 10.20.31.10 tcp dport 4840 accept

    # Controllers use the internal NTP server only
    ip saddr @bas_controllers ip daddr 10.20.50.5 udp dport 123 accept

    log prefix "bas-conduit-drop " counter drop
  }
}
```

The explicit COV rule is needed because a notification from a device is not a reply to a gateway-initiated flow in connection tracking terms.

**Modbus considerations.** Because Modbus has no authentication, security depends on network placement. A deep-packet-inspection firewall that restricts function codes and address ranges provides a meaningful control. Verify the firewall's Modbus parser handles your traffic before relying on it.

**Standards and guidance.** Relevant references include ISA/IEC 62443 (IACS security), NIST SP 800-82 Rev. 3 (Guide to Operational Technology Security), and, for US Department of Defense facilities, UFC 4-010-06 (Cybersecurity of Facility-Related Control Systems).

### Data Modeling and Semantics

Raw point names such as `AHU1_SAT` do not scale across sites. Semantic models attach machine-readable meaning:

- **Project Haystack**: a tagging convention (`ahu`, `discharge`, `air`, `temp`, `sensor`, `point`) with relationships such as `equipRef`.
- **Brick Schema**: an RDF ontology of building entities, points, and relationships.
- **ASHRAE Standard 223** (developed as 223P): a semantic model for describing building systems and their connections for interoperability.

Haystack (Trio format) example:

```text
id: @ahu1-sat
dis: "AHU-1 Discharge Air Temp"
point
sensor
discharge
air
temp
unit: "°C"
kind: "Number"
equipRef: @ahu1
```

Brick (Turtle) example:

```turtle
@prefix brick: <https://brickschema.org/schema/Brick#> .
@prefix bldg:  <urn:example-building#> .

bldg:AHU1 a brick:Air_Handling_Unit ;
    brick:hasPoint bldg:AHU1_SAT .

bldg:AHU1_SAT a brick:Supply_Air_Temperature_Sensor .
```

Apply the tagging or ontology at the gateway or integration server so downstream consumers do not depend on vendor point naming. Recent ASHRAE 135 revisions also add semantic tagging support in BACnet itself, but device support varies by firmware [Unverified for specific products].

### Safety, Control Authority, and Fail-Safe Behavior

- **Life safety stays independent.** Fire alarm, smoke control, and emergency shutdown functions must not rely on IT/OT integration paths. Interlocks are hardwired or handled by listed life-safety equipment. The BAS typically monitors these systems through dry contacts or a read-only interface, and code and authority-having-jurisdiction requirements (for example NFPA 72 for fire alarm systems) govern what a BAS may command.
- **Write governance.** Restrict write access to named hosts and accounts. Give each external system its own BACnet priority level. Enforce minimum and maximum limits and a maximum step size at the gateway. Log every write with source, value, and priority.
- **Communication-loss behavior.** Define what each controller does if supervisory communication is lost. It should revert to local schedules and safe defaults, not hold the last commanded value indefinitely. Use Relinquish_Default and relinquish (write NULL) at the priority level used by the external system when it releases control.
- **Heartbeat and watchdog.** The integrating system writes a periodically changing value to a watchdog point. The controller reverts to local control if the watchdog stops updating.
- **Fail-safe positions.** Confirm actuator failure positions (normally open or closed) and validate that loss of the integration path leaves the process in a safe state.

### Commissioning, Testing, and Troubleshooting

**Tools**

| Tool | Use |
| --- | --- |
| Wireshark | Protocol dissection for BACnet, Modbus, and OPC UA |
| YABE (Yet Another BACnet Explorer) | BACnet discovery and browsing |
| VTS (Visual Test Shell) | BACnet conformance and service testing |
| `mbpoll` or Modbus Poll | Modbus register testing |
| UaExpert | OPC UA browsing and subscription testing |
| MQTT Explorer | Topic and payload inspection |
| nmap with the `bacnet-info` script | Device identification (use only on authorized networks) |

**Useful Wireshark filters**

```text
bacnet                                   # all BACnet NPDU/APDU traffic
bvlc.function == 0x0b                    # original broadcast NPDUs
bacapp.unconfirmed_service == 8          # Who-Is
bacapp.unconfirmed_service == 0          # I-Am
bacapp.confirmed_service == 15           # WriteProperty
modbus                                   # all Modbus traffic
modbus.func_code == 16                   # Write Multiple Registers
```

Filter field names can vary by Wireshark version.

**Common faults**

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Devices on another subnet are not discovered | No BBMD or foreign-device registration | Configure BBMDs and BDT, or register the integration host as a foreign device |
| Devices appear, disappear, or bind to wrong addresses | Duplicate device instance numbers | Audit and renumber; enforce per-site instance ranges |
| Router traffic looks wrong across networks | Duplicate BACnet network numbers | Assign unique network numbers |
| Broadcast storm after adding a BBMD | BDT loop or mixed one-hop and two-hop masks | Correct BDT masks and remove redundant paths |
| Gateway reads succeed but values are wrong by a factor | Scaling or word-order error | Verify register scaling, endianness, and word order against a known value |
| Modbus read fails with exception 02 | Off-by-one addressing or unsupported register range | Confirm 0-based versus 1-based addressing and the device register map |
| COV notifications stop after a short time | Subscription lifetime expired without renewal | Renew before half the lifetime elapses |
| MS/TP segment slow or unstable | Too many masters, reflections, wrong termination or bias, MAC conflicts | Review Max_Master, termination, biasing, and MAC assignments |

**Acceptance checklist**

- Every mapped point is verified end to end against the field value (or a known injected value).
- Write points are tested with limits, priority behavior, and relinquish.
- Communication-loss and gateway-failover behavior are demonstrated.
- Firewall rules match the documented conduit table, and denied-traffic logging is active.
- Certificates, credentials, and firmware versions are recorded, and defaults are changed.
- Time synchronization is verified on controllers and gateways.

### Worked Example

**Scenario.** A cleanroom air handler is controlled by a BACnet/IP DDC controller. A SCADA system needs supply air temperature and differential pressure, and an energy meter provides power over Modbus TCP. Setpoint changes from SCADA must be bounded and auditable.

**Step 1: Discover and read BACnet points (Python, BAC0).** The BAC0 API differs across versions, so verify against the installed release.

```python
import BAC0

# Bind to the BAS-facing interface (address/prefix)
bacnet = BAC0.lite(ip="10.20.31.10/24", port=47808)

# Read supply air temperature and differential pressure
sat = bacnet.read("10.20.30.21 analogInput 3 presentValue")
dp  = bacnet.read("10.20.30.21 analogInput 4 presentValue")
print(f"SAT={sat:.1f} degC  DP={dp:.1f} Pa")

# Write a bounded setpoint at priority 12 (site policy reserves 12 for SCADA)
new_sp = 15.0
if 12.0 <= new_sp <= 18.0:
    bacnet.write(f"10.20.30.21 analogValue 7 presentValue {new_sp} - 12")

# Release SCADA control by relinquishing priority 12
bacnet.write("10.20.30.21 analogValue 7 presentValue null - 12")

bacnet.disconnect()
```

**Step 2: Read a Modbus float32 (Python, pymodbus).** Parameter naming differs across versions (newer releases rename `slave` to `device_id`).

```python
import struct
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("10.20.40.15", port=502, timeout=3)
client.connect()

rr = client.read_holding_registers(address=100, count=2, slave=1)
if rr.isError():
    raise RuntimeError(f"Modbus error: {rr}")

hi, lo = rr.registers                       # ABCD word order
power_kw = struct.unpack(">f", struct.pack(">HH", hi, lo))[0]
# For CDAB word order use: struct.pack(">HH", lo, hi)
print(f"Chiller power = {power_kw:.1f} kW")

client.close()
```

**Output** (illustrative)

```text
SAT=13.4 degC  DP=12.5 Pa
Chiller power = 22.5 kW
```

**Step 3: Publish through the gateway.** The gateway exposes the three read points and the bounded setpoint as OPC UA nodes (per the mapping example), sets quality from Status_Flags and read errors, and forwards a Sparkplug-formatted stream to the IDMZ broker over TLS.

**Step 4: Verify controls.** Confirm SCADA cannot write outside 12.0 to 18.0 degC, that a stopped watchdog returns the AHU to its local setpoint, and that the firewall drops BACnet writes from any host other than the gateway.

**Conclusion**

Integrating a BAS with OT networks is fundamentally an exercise in controlled trust. The protocols (BACnet, Modbus, LonWorks, KNX) were designed for cooperative, closed networks, so the integration architecture must supply what they lack: segmentation, authenticated transport, protocol-aware filtering, explicit write governance, and safe fallback behavior. A gateway or supervisory bridge in a documented zone, with OPC UA or MQTT northbound, a default-deny conduit, semantic point modeling, and independent hardwired safety, gives a maintainable and defensible design. Product behavior and standards support vary, so validate each design decision against device documentation and in a test environment.

**Related Topics**

- BACnet/SC deployment: certificate authority design, hub redundancy, and migration from BACnet/IP
- BBMD and foreign device design for multi-site BACnet/IP internetworks
- OPC UA information modeling, Alarms and Conditions, and PubSub
- Sparkplug B state management and primary host application design
- ISA/IEC 62443 zone and conduit modeling and security level target selection
- Industrial DMZ design and unidirectional gateway (data diode) architectures
- Semantic interoperability: Project Haystack, Brick Schema, and ASHRAE Standard 223
- Passive OT network monitoring and asset discovery for BAS networks
- Demand response and energy management protocols (OpenADR)
- Data center infrastructure management (DCIM) integration over Modbus, SNMP, and BACnet
- Modbus TCP and RTU gateway design, register mapping, and polling optimization
- Fault detection and diagnostics (FDD) pipelines from BAS telemetry