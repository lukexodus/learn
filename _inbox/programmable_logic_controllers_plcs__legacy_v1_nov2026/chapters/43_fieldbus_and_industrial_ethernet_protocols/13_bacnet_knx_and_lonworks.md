## BACnet, KNX, and LonWorks


### Overview

BACnet, KNX and LonWorks are the three best-known open protocols for building automation and control systems (BACS). They connect HVAC equipment, lighting, shading, metering, access control and room controllers to supervisory systems. They are not classic machine-level fieldbuses, but PLC engineers meet them whenever a PLC controls plant rooms, energy systems, process-related HVAC or smart-building functions, or integrates with a building management system (BMS).

- **BACnet** (Building Automation and Control Networks) is an object-oriented, IP-friendly protocol for the management and automation levels.
- **KNX** is a decentralized system for room and building automation (lighting, blinds, heating, energy), configured with the ETS engineering tool.
- **LonWorks** (Local Operating Network) is a peer-to-peer control network built around the LonTalk protocol and "network variables" (NVs).

**Key Points**

- BACnet describes data as objects with properties and defines services to read, write, subscribe and alarm. It runs over IP, Ethernet, RS-485 (MS/TP) and the newer secure WebSocket link layer (BACnet/SC).
- KNX uses group addresses and typed datapoints (DPTs). Its media are twisted pair, powerline, radio and IP.
- LonWorks binds network variables between nodes. Its installed base is large, but the supply of its Neuron chips is ending.
- A PLC usually integrates these systems through native stacks, gateways or protocol interfaces, mapping their typed data to PLC tags.
- Building-automation protocols are not substitutes for certified safety functions. Life-safety and machine-safety functions need dedicated safety systems.

### At-a-Glance Comparison

| Aspect | BACnet | KNX | LonWorks |
| --- | --- | --- | --- |
| Typical level | Management and automation | Field and room level | Field and automation level |
| Standards | ASHRAE 135, ISO 16484-5 | EN 50090, EN ISO 22510, ISO/IEC 14543-3 | ANSI/CEA-709.1, ISO/IEC 14908 |
| Data model | Objects, properties, services | Group objects, datapoint types | Network variables, functional profiles |
| Addressing | Device instance, network number, object ID | Physical address (area.line.device), group address | Domain, subnet, node (plus 48-bit Neuron ID) |
| Media | IP, MS/TP (RS-485), BACnet/SC, others | TP, powerline, RF, IP, KNX IoT | Twisted pair (FT-10), powerline, RF, IP tunneling |
| Typical speeds | 9.6 to 115.2 kbit/s (MS/TP), Ethernet speeds | 9.6 kbit/s (TP) | 78 kbit/s (FT-10) |
| Engineering tool | Vendor tools, BACnet browsers | ETS | Network management tools (for example LonMaker-style tools) |
| Certification | BTL listing | KNX certification | LonMark certification |
| Security | BACnet/SC (TLS), authorization addenda | KNX Data Secure and IP Secure | Legacy authentication, relies on network isolation |

### BACnet

#### Standards and Status

- BACnet is maintained by ASHRAE (Standard 135) and by an ISO standard, ISO 16484-5. The BACnet community (BACnet International and the BACnet Testing Laboratories, BTL) handles interoperability testing and marketing.
- ANSI/ASHRAE 135-2024 was published on December 31, 2024. It rolls up 17 addenda to 135-2020 and adds BACnet/SC certificate-authority interchange formats and configuration (including certificate management), device proxying, authentication and authorization, new color object concepts, and modernized MS/TP language. [bacnet](https://bacnet.org/news/ansi-ashrae-135-2024-now-published/)
- ASHRAE continues to issue interpretations of 135-2024 into 2026, so implementers should check the interpretation list for corner cases. [ashrae](https://www.ashrae.org/technical-resources/standards-and-guidelines/standards-interpretations/interpretations-for-standard-135-2024)
- Conformance is described in a PICS (Protocol Implementation Conformance Statement) listing supported BIBBs (BACnet Interoperability Building Blocks), such as data sharing, alarm and event, scheduling, trending and device management. BTL-listed products have passed independent tests against these building blocks.

#### Architecture and Link Layers

BACnet uses a collapsed four-layer architecture: physical, data link, network and application. The network layer supports routing between different link types using network numbers.

A recent public-review draft's layer diagram lists these data-link options: Ethernet (ISO 8802-3), ARCNET, EIA-485 (MS/TP), EIA-232 (point-to-point), IPv4, IPv6, Zigbee, LonTalk, and the BACnet Secure Connect virtual link layer using WebSocket. [ashrae](https://osr.ashrae.org/Online-Comment-Database/ShowDoc2/Table/DocumentAttachments/FileName/4829-135-2024cb-PPR1-Draft.pdf/download/false)

| Link layer | Notes |
| --- | --- |
| BACnet/IP | UDP, default port 47808 (0xBAC0); BVLL (BACnet Virtual Link Layer); BBMDs forward broadcasts across IP subnets |
| MS/TP | Master-slave/token passing over RS-485, 9.6 to 115.2 kbit/s, up to 127 master addresses (0 to 127), slave addresses above that, about 1200 m per segment |
| BACnet/SC | WebSocket over TLS, hub-and-spoke with optional direct connections, uses certificates; designed to pass IT security policies and avoid BBMD broadcast handling |
| Ethernet, PTP, ARCNET | Legacy options, rarely used in new projects |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img">
<title>BACnet Network Architecture (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">BACnet Network Architecture (svg_diagram)</text>
<rect x="40" y="50" width="130" height="50" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="105" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Workstation / BMS</text>
<text x="105" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(operator, B-OWS)</text>
<rect x="200" y="50" width="130" height="50" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="265" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">PLC / controller</text>
<text x="265" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(native BACnet/IP)</text>
<rect x="360" y="50" width="130" height="50" rx="6" fill="#e6f5e6" stroke="#2e7d32" />
<text x="425" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">BACnet/SC hub</text>
<text x="425" y="88" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(WebSocket over TLS)</text>
<line x1="105" y1="100" x2="105" y2="130" stroke="#555555" stroke-width="2" />
<line x1="265" y1="100" x2="265" y2="130" stroke="#555555" stroke-width="2" />
<line x1="425" y1="100" x2="425" y2="130" stroke="#555555" stroke-width="2" />
<line x1="40" y1="130" x2="720" y2="130" stroke="#1f4e99" stroke-width="4" />
<text x="320" y="152" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">BACnet/IP backbone (UDP port 47808)</text>
<line x1="130" y1="130" x2="130" y2="190" stroke="#555555" stroke-width="2" />
<rect x="60" y="190" width="140" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="130" y="212" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">BACnet router</text>
<text x="130" y="228" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">IP to MS/TP</text>
<line x1="130" y1="240" x2="130" y2="285" stroke="#555555" stroke-width="2" />
<line x1="60" y1="285" x2="400" y2="285" stroke="#d4a800" stroke-width="4" />
<text x="230" y="276" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">MS/TP trunk (RS-485)</text>
<line x1="115" y1="285" x2="115" y2="305" stroke="#555555" stroke-width="2" />
<line x1="225" y1="285" x2="225" y2="305" stroke="#555555" stroke-width="2" />
<line x1="335" y1="285" x2="335" y2="305" stroke="#555555" stroke-width="2" />
<rect x="70" y="305" width="90" height="35" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="115" y="327" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">VAV-1</text>
<rect x="180" y="305" width="90" height="35" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="225" y="327" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">VAV-2</text>
<rect x="290" y="305" width="90" height="35" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="335" y="327" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">AHU ctrl</text>
<line x1="545" y1="130" x2="545" y2="190" stroke="#555555" stroke-width="2" />
<rect x="480" y="190" width="130" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="545" y="212" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">BBMD / router</text>
<text x="545" y="228" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(remote subnet)</text>
<line x1="685" y1="130" x2="685" y2="190" stroke="#555555" stroke-width="2" />
<rect x="630" y="190" width="110" height="50" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="685" y="212" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Gateway</text>
<text x="685" y="228" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Modbus / LON / KNX</text>
<line x1="685" y1="240" x2="685" y2="270" stroke="#555555" stroke-width="2" />
<rect x="630" y="270" width="110" height="40" rx="4" fill="#eeeeee" stroke="#555555" />
<text x="685" y="294" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Non-BACnet devices</text>
</svg>

#### Object Model

Every BACnet device contains a Device object and a set of other objects. Each object has a type and instance number (its Object_Identifier) and a list of properties.

| Property | Purpose |
| --- | --- |
| Object_Identifier | Object type plus instance number |
| Object_Name | Unique name within the device |
| Present_Value | Current value of the object |
| Status_Flags | In-alarm, fault, overridden, out-of-service flags |
| Event_State | Normal or alarm-related state |
| Out_Of_Service | Decouples Present_Value from the physical point for testing |
| Reliability | Sensor fault or configuration error indication |
| Units | Engineering units |
| Priority_Array, Relinquish_Default | Command-priority mechanism for commandable objects |

Common object types:

| Object type | Typical use |
| --- | --- |
| Analog Input / Output / Value | Temperatures, setpoints, valve positions |
| Binary Input / Output / Value | Status, enable, start/stop commands |
| Multi-state Input / Output / Value | Modes and discrete states |
| Schedule, Calendar | Time programs and exception days |
| Trend Log | Recorded history |
| Notification Class, Event Enrollment | Alarm routing and algorithmic reporting |
| Loop | Standard PID controller |
| Device, Network Port, File, Program | Management, networking and application functions |

Useful limits: device instance numbers range up to 4,194,302 (a 22-bit field with an all-ones wildcard), network numbers range from 1 to 65,534, and the standard object type space is large. Device instances must be unique across a whole BACnet internetwork.

#### Priority Array

Commandable objects (such as Analog Output or Binary Output) have 16 priority levels. The highest-priority non-null slot determines the Present_Value. A writer who relinquishes a command writes NULL to its priority slot. If all slots are null, the Relinquish_Default value applies.

| Priority | Standard use |
| --- | --- |
| 1 | Manual life safety |
| 2 | Automatic life safety |
| 5 | Critical equipment control |
| 6 | Minimum on/off |
| 8 | Manual operator |
| 3, 4, 7, 9 to 16 | Available for application use |

A good practice is to write only from a defined priority per source (for example scheduling at 16, PLC logic at 10, operator override at 8) and to relinquish commands explicitly rather than leaving stale writes.

#### Services

| Service | Purpose |
| --- | --- |
| Who-Is / I-Am | Discover devices and ranges of device instances |
| Who-Has / I-Have | Find an object by name or identifier |
| ReadProperty, ReadPropertyMultiple | Read one or many properties |
| WriteProperty, WritePropertyMultiple | Write properties (with priority) |
| SubscribeCOV | Receive change-of-value notifications instead of polling |
| ReadRange | Retrieve trend log records |
| Event notification, AcknowledgeAlarm | Alarms and acknowledgments |
| DeviceCommunicationControl, ReinitializeDevice | Device management |
| TimeSynchronization | Clock management |

```mermaid
sequenceDiagram
    participant W as Workstation (client)
    participant D as Controller (server)
    W->>D: Who-Is (broadcast)
    D-->>W: I-Am (device instance 2001)
    W->>D: ReadProperty (Device 2001, Object_List)
    D-->>W: Object list
    W->>D: SubscribeCOV (Analog Input 5, lifetime 600 s)
    D-->>W: SimpleACK
    D->>W: UnconfirmedCOVNotification (Present_Value 21.4, Status_Flags)
    W->>D: WriteProperty (Analog Output 3, Present_Value 40, priority 8)
    D-->>W: SimpleACK
```

#### Alarms and Scheduling

- **Intrinsic reporting:** objects such as Analog Input carry limit and deadband properties, a Notification_Class and event-enable settings, and generate alarms themselves.
- **Algorithmic reporting:** Event Enrollment objects monitor properties of other objects using algorithms such as out-of-range, change-of-state or floating limit.
- **Schedules:** Schedule objects hold weekly programs and exceptions, and write values to target properties. Calendar objects define holidays and special days.

#### BBMD and Network Planning

- BACnet/IP broadcasts (such as Who-Is) do not cross IP routers. A BBMD on each subnet forwards broadcasts to peer BBMDs listed in a broadcast distribution table. A device in a subnet without a BBMD can register as a foreign device with a remote BBMD.
- Network numbers must be unique per BACnet network. Each BACnet/IP subnet is a separate BACnet network with its own number, joined by routers.
- BACnet/SC removes the reliance on broadcast and BBMD configuration. Devices connect to a hub (with an optional failover hub) using certificate-authenticated WebSocket connections.

#### PLC Integration of BACnet

Methods:

- **Native BACnet stack in the controller:** supports BACnet server objects (exposing PLC tags as objects) and sometimes client functions (reading other devices).
- **Gateway or protocol converter:** maps Modbus, PROFINET or other PLC data to BACnet objects.
- **Library in the runtime:** libraries for IEC 61131-3 runtimes provide BACnet server and client function blocks [availability varies by platform].

Design guidance:

- Use COV subscriptions for values that change slowly or rarely, and polling with ReadPropertyMultiple for batches of values that need regular refresh. For $N$ points polled at interval $T_p$, the request rate is $R = N / T_p$ (for example 500 points every 10 s is 50 reads per second before batching).
- Map PLC tags to the right object type, with correct units and a Reliability or fault indication.
- Use Out_Of_Service and Status_Flags rather than overwriting Present_Value for simulation.

**Example**

A hypothetical PLC function block pattern for writing a setpoint to a BACnet Analog Output with an explicit priority and later relinquishing it (function and parameter names vary by library):

```st
// Hypothetical BACnet client function block
fbWriteAO(Execute := bSend,
          DeviceInstance := 2001,
          ObjectType := AnalogOutput,
          ObjectInstance := 3,
          Property := PresentValue,
          Priority := 10,
          Value := rSetpointPct);

IF bRelease THEN
    fbWriteAO(Execute := TRUE,
              DeviceInstance := 2001,
              ObjectType := AnalogOutput,
              ObjectInstance := 3,
              Property := PresentValue,
              Priority := 10,
              Value := NULL);      // relinquish: write NULL to priority 10
END_IF;
```

**Output**

While priority 10 holds 40.0, the object's Present_Value is 40.0 unless a higher-priority command (such as a manual override at priority 8) is active. After the relinquish, the next-highest non-null priority applies, or the Relinquish_Default if none remains.

### KNX

#### Standards and Organization

- KNX is operated by the KNX Association, which maintains the specifications, certification and the ETS engineering software.
- KNX is approved as a European standard (CENELEC EN 50090 and EN ISO 22510) and as an international standard (ISO/IEC 14543-3). [knx](https://media.knx.org/feed/file/1508)
- The KNX association describes the supported communication media as TP, PL, RF and IP, plus an extension toward the Internet of Things (KNX IoT). Over 500 manufacturers are listed. [knx](https://www.knx.org/knx-en/newsroom/news/press/20250822-knx-launches-standard-version-304/KNX-Standard-3.0.4-Press-Release-English.pdf)
- KNX Standard version 3.0.4 was announced in August 2025 with new function blocks for energy management and updates to datapoint type notes and application notes. [knx](https://www.knx.org/knx-en/newsroom/news/press/20250822-knx-launches-standard-version-304/KNX-Standard-3.0.4-Press-Release-English.pdf)
- KNX supports two configuration modes, system mode (ETS-based) and easy mode. [knx](https://media.knx.org/feed/file/1532)

#### Media

| Medium | Characteristics |
| --- | --- |
| TP (twisted pair, TP1) | 9.6 kbit/s, bus-powered (about 29 V DC SELV), most common medium |
| PL (powerline, PL110) | Data over mains wiring at a low data rate |
| RF | Radio (868 MHz band in Europe), battery or mains devices |
| IP (KNXnet/IP) | Tunneling and routing over Ethernet, UDP port 3671, routing multicast 224.0.23.12 |
| KNX IoT | IP-based point API and third-party API for IT/IoT integration |

KNX Association launched an official certification scheme for KNX IoT devices, and the KNX IoT stack from member Cascoda was certified and released as open source. [issuu](https://issuu.com/knxassociation/docs/knx_journal_2025_-_english)

#### TP Topology

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img">
<title>KNX TP Topology (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">KNX TP Topology (svg_diagram)</text>
<line x1="40" y1="55" x2="730" y2="55" stroke="#1f4e99" stroke-width="4" />
<text x="385" y="47" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Backbone line (area 0)</text>
<line x1="190" y1="55" x2="190" y2="75" stroke="#555555" stroke-width="2" />
<rect x="150" y="75" width="80" height="30" rx="4" fill="#dbe9ff" stroke="#1f4e99" />
<text x="190" y="95" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Area coupler 1</text>
<line x1="190" y1="105" x2="190" y2="135" stroke="#555555" stroke-width="2" />
<line x1="570" y1="55" x2="570" y2="75" stroke="#555555" stroke-width="2" />
<rect x="530" y="75" width="80" height="30" rx="4" fill="#dbe9ff" stroke="#1f4e99" />
<text x="570" y="95" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Area coupler 2</text>
<line x1="570" y1="105" x2="570" y2="135" stroke="#555555" stroke-width="2" />
<line x1="60" y1="135" x2="340" y2="135" stroke="#1f4e99" stroke-width="3" />
<text x="200" y="151" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Area 1 main line</text>
<line x1="440" y1="135" x2="720" y2="135" stroke="#1f4e99" stroke-width="3" />
<text x="580" y="151" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Area 2 main line</text>
<line x1="110" y1="135" x2="110" y2="165" stroke="#555555" stroke-width="2" />
<line x1="290" y1="135" x2="290" y2="165" stroke="#555555" stroke-width="2" />
<line x1="490" y1="135" x2="490" y2="165" stroke="#555555" stroke-width="2" />
<line x1="650" y1="135" x2="650" y2="165" stroke="#555555" stroke-width="2" />
<rect x="75" y="165" width="70" height="30" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="110" y="184" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">LC 1.1.0</text>
<rect x="255" y="165" width="70" height="30" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="290" y="184" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">LC 1.2.0</text>
<rect x="455" y="165" width="70" height="30" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="490" y="184" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">LC 2.1.0</text>
<rect x="615" y="165" width="70" height="30" rx="4" fill="#fff4d6" stroke="#8a6d00" />
<text x="650" y="184" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">LC 2.2.0</text>
<line x1="110" y1="195" x2="110" y2="240" stroke="#555555" stroke-width="2" />
<line x1="290" y1="195" x2="290" y2="240" stroke="#555555" stroke-width="2" />
<line x1="490" y1="195" x2="490" y2="240" stroke="#555555" stroke-width="2" />
<line x1="650" y1="195" x2="650" y2="240" stroke="#555555" stroke-width="2" />
<line x1="40" y1="240" x2="180" y2="240" stroke="#d4a800" stroke-width="4" />
<line x1="220" y1="240" x2="360" y2="240" stroke="#d4a800" stroke-width="4" />
<line x1="420" y1="240" x2="560" y2="240" stroke="#d4a800" stroke-width="4" />
<line x1="580" y1="240" x2="720" y2="240" stroke="#d4a800" stroke-width="4" />
<line x1="70" y1="240" x2="70" y2="252" stroke="#555555" stroke-width="2" />
<line x1="110" y1="240" x2="110" y2="252" stroke="#555555" stroke-width="2" />
<line x1="150" y1="240" x2="150" y2="252" stroke="#555555" stroke-width="2" />
<line x1="250" y1="240" x2="250" y2="252" stroke="#555555" stroke-width="2" />
<line x1="290" y1="240" x2="290" y2="252" stroke="#555555" stroke-width="2" />
<line x1="330" y1="240" x2="330" y2="252" stroke="#555555" stroke-width="2" />
<line x1="450" y1="240" x2="450" y2="252" stroke="#555555" stroke-width="2" />
<line x1="490" y1="240" x2="490" y2="252" stroke="#555555" stroke-width="2" />
<line x1="530" y1="240" x2="530" y2="252" stroke="#555555" stroke-width="2" />
<line x1="610" y1="240" x2="610" y2="252" stroke="#555555" stroke-width="2" />
<line x1="650" y1="240" x2="650" y2="252" stroke="#555555" stroke-width="2" />
<line x1="690" y1="240" x2="690" y2="252" stroke="#555555" stroke-width="2" />
<rect x="55" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="70" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.1.1</text>
<rect x="95" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="110" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.1.2</text>
<rect x="135" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="150" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.1.3</text>
<rect x="235" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="250" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.2.1</text>
<rect x="275" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="290" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.2.2</text>
<rect x="315" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="330" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">1.2.3</text>
<rect x="435" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="450" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.1.1</text>
<rect x="475" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="490" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.1.2</text>
<rect x="515" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="530" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.1.3</text>
<rect x="595" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="610" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.2.1</text>
<rect x="635" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="650" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.2.2</text>
<rect x="675" y="252" width="30" height="24" fill="#e6f5e6" stroke="#2e7d32" />
<text x="690" y="268" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">2.2.3</text>
<text x="380" y="316" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Physical address = area.line.device. Each TP line needs its own power supply with choke.</text>
<text x="380" y="336" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Group addresses (for example 1/2/3) are independent of topology and link senders to receivers.</text>
</svg>

| Limit | Typical value |
| --- | --- |
| Devices per TP line segment | Up to 64 (more with line repeaters, up to 256 in four segments) |
| Lines per area | Up to 15 (plus the main line) |
| Areas | Up to 15 |
| Line length (total cable) | 1000 m |
| Power supply to farthest device | 350 m |
| Distance between two devices | 700 m |
| Distance between two power supplies on one line | At least 200 m |
| Cable | Shielded twisted pair (for example YCYM 2×2×0.8 mm) |
| Bus voltage | About 21 to 30 V DC, 29 V nominal (SELV) |

The theoretical maximum per installation is 15 areas × 15 lines × 64 devices = 14,400 devices without repeaters.

#### Addressing

- **Physical (individual) address:** 16 bits written as area.line.device, such as 1.1.15 (4 + 4 + 8 bits). It identifies a device for programming and diagnostics.
- **Group address:** 16 bits written in a 2-level (main/sub) or 3-level (main/middle/sub, 5 + 3 + 8 bits) style, for example 1/2/3. Group addresses identify functions (such as "Hall light on/off"), not devices.
- **Communication objects (group objects):** each device exposes objects such as "Switch" or "Temperature". In ETS, a designer links a sender object and one or more receiver objects to the same group address.
- **Communication object flags:** C (communication), R (read), W (write), T (transmit) and U (update) control how an object reacts.

#### Telegrams and Medium Access

- A standard TP telegram carries control field, source address, destination address, an address-type/hop-count/length byte, a TPCI/APCI service (such as GroupValueWrite, GroupValueRead or GroupValueResponse), up to 14 data bytes and a checksum. Extended frames allow larger payloads.
- Each byte uses an 11-bit UART character (start, 8 data, even parity, stop).
- Medium access uses CSMA/CA with bitwise arbitration, so a higher-priority telegram wins without destroying the other one. Priority classes are system, alarm, high and low.
- A typical short telegram, including acknowledgment and inter-frame spacing, takes on the order of 20 to 30 ms at 9.6 kbit/s [approximation], so a line handles roughly tens of telegrams per second. Avoid cyclic sending at high rates.

```mermaid
sequenceDiagram
    participant S as Wall switch (1.1.5)
    participant B as KNX TP bus
    participant A as Dimmer actuator (1.2.8)
    participant L as Second actuator (1.2.9)
    S->>B: GroupValueWrite to 1/1/1, DPT 1.001 = on
    B-->>A: Telegram delivered (object linked to 1/1/1)
    B-->>L: Telegram delivered (object linked to 1/1/1)
    A-->>B: Link-layer acknowledgement
    A->>B: GroupValueWrite to 1/1/2 (status feedback)
```

#### Datapoint Types (DPT)

| DPT | Size | Meaning | Example |
| --- | --- | --- | --- |
| 1.001 | 1 bit | Switch (off/on) | Light on/off |
| 3.007 | 4 bit | Dimming control | Relative dim up/down |
| 5.001 | 1 byte | Scaling 0 to 100 % | Dimmer value |
| 7.xxx | 2 byte | Unsigned 16-bit | Counter, time period |
| 9.001 | 2 byte | Float, temperature (°C) | Room temperature |
| 14.xxx | 4 byte | IEEE float | Power, energy, pressure |
| 17.001 / 18.001 | 1 byte | Scene number / control | Scene recall |
| 232.600 | 3 byte | RGB color | Colored lighting |

DPT 9 uses a 16-bit representation with a sign bit, 4-bit exponent $E$ and 11-bit mantissa $M$ (two's complement with the sign):

$$value = 0.01 \times M \times 2^{E}$$

**Example**

A PLC function that decodes a DPT 9.001 value received from a KNX gateway:

```st
FUNCTION DPT9_TO_REAL : REAL
VAR_INPUT
    Raw : WORD;
END_VAR
VAR
    Sign : BOOL;
    Exp  : INT;
    Mant : INT;
END_VAR

Sign := (Raw AND 16#8000) <> 0;
Exp  := WORD_TO_INT(SHR(Raw, 11) AND 16#000F);
Mant := WORD_TO_INT(Raw AND 16#07FF);
IF Sign THEN
    Mant := Mant - 2048;
END_IF;
DPT9_TO_REAL := 0.01 * INT_TO_REAL(Mant) * EXPT(2.0, INT_TO_REAL(Exp));
END_FUNCTION
```

**Output**

`Raw = 16#0C1A` gives sign 0, exponent 1 and mantissa 1050, so the result is $0.01 \times 1050 \times 2 = 21.0\,°C$. `Raw = 16#860C` gives sign 1, exponent 0 and mantissa $1548 - 2048 = -500$, so the result is $-5.0\,°C$.

#### KNX Power Budget

**Example**

A TP line has 40 devices drawing about 10 mA each on a 640 mA power supply:

$$I_{total} = 40 \times 10\,mA = 400\,mA$$

**Output**

The line uses about 62 % of the supply rating. Keep headroom for future devices and check the cable length limits. If current or device count exceeds the limits, split the installation into additional lines with their own supplies.

#### KNX Security

- KNX Secure is designed around strong encryption according to ISO 18033-3, such as AES-128 CCM. [knx](https://media.knx.org/feed/file/1508)
- KNX Secure also protects IP communication between KNX devices. [knx](https://www.knx.org/wAssets/docs/news/2-new-knx-security-check-tools/2-new-KNX-Security-Tools-English.pdf)
- KNX Secure was released in 2015, but its controls are not automatically present in existing installations. [claroty](https://claroty.com/blog/managing-knx-risks-in-retail-bms)
- Two parts exist: KNX Data Secure (authenticating and encrypting group telegrams) and KNX IP Secure (protecting KNXnet/IP tunneling and routing). Secure commissioning uses a factory default setup key (FDSK) that should be managed carefully and deleted from labels or documentation once devices are commissioned.
- KNX encourages its community to prepare for upcoming regulations such as the EU Cyber Resilience Act (CRA). [knx](https://knx.org/news/forward-thinking-knx-strategy-and-roadmap-2026-and-beyond)

#### ETS Engineering Workflow

1. Create the ETS project and import the manufacturers' product databases.
2. Build the building structure (rooms, floors, functions).
3. Add devices to lines, assign physical addresses and parameterize them.
4. Create group addresses and link communication objects.
5. Program devices over TP or through a KNX IP interface (using the programming button or the programming-mode LED to select the device).
6. Test with the group monitor and bus monitor, and document the installation.

#### PLC Integration of KNX

- **KNX IP interface or router:** the PLC or a gateway uses KNXnet/IP tunneling to read and write group addresses.
- **Gateway modules:** devices that map KNX group addresses to Modbus, BACnet or fieldbus data.
- **Controller libraries:** some controllers and runtimes offer KNX function blocks or integrated KNX interfaces [availability varies by platform].
- Keep one authoritative owner of each group address (the device that sends the value) and avoid circular logic between multiple controllers that write the same address.

### LonWorks

#### Standards and Organization

- LonWorks was first introduced in 1990 and held national standards status (American, European, Chinese) before ISO and IEC approved it. [achrnews](https://www.achrnews.com/articles/109636-dec-26-2008-lonworks-networking-technology-is-now-iso-iec-standard)
- ISO and IEC formally approved LonWorks as ISO/IEC 14908, Parts 1, 2, 3 and 4. [ecmweb](https://www.ecmweb.com/content/lonworks-becomes-isoiec-standard)
- The parts are the communications protocol (-1), twisted-pair signaling (-2), power line signaling (-3) and IP compatibility (-4, an IP tunneling standard also known as ANSI/CEA-852). [Wikipedia](https://en.wikipedia.org/wiki/LonWorks)
- LonMark International certifies interoperability and promotes the standard. LON technology is standardized worldwide as ISO/IEC 14908 including its different transmission media. [lonmark](https://lonmark.org/?p=20758)

#### Neuron Chip and Supply Status

- The Neuron chip is a three-processor 8-bit device: two processors run the LonWorks protocol and one is available as the application processor. [chipkin](https://store.chipkin.com/Products/lonworks-to-notifier-nca)
- Renesas has announced the discontinuation of the remaining Neuron chip family, and LonMark International's chairman states that multiple companies have developed LonWorks-compatible node designs that do not rely on Neuron chips. Confirm last-time-buy and replacement details with the manufacturer [Unverified]. [automatedbuildings](https://www.automatedbuildings.com/?p=17388)
- One vendor guide describes FT-10 (ISO/IEC 14908-3) free-topology networks reaching 78 kbit/s and positions a power-line-based link layer, Nessum (ISO/IEC 14908-8), as a migration path that reuses FT-10 wiring. Treat such claims as vendor positioning and verify suitability for your installation [Unverified]. [megachips](https://hd-plc.megachips.com/blog/lonworks-ft-10-replacement-and-migration-guide/)
- LonMark has also demonstrated the LON protocol over a wireless mesh, introduced for use with the Neuron 6050 processor. [ycharts](https://ycharts.com/news/story/PRN-SF47411-20170720)

#### Protocol Architecture

LonTalk implements all seven OSI layers.

| Layer | Features |
| --- | --- |
| Physical | Channel types: TP/FT-10 (78 kbit/s free topology), TP/XF-1250 (1.25 Mbit/s), PL-20 (power line), TP/RS-485, RF and IP-852 tunneling |
| Link | Predictive p-persistent CSMA with optional priority slots; low collision rates under load |
| Network | Domain, subnet and node addressing; groups; routing through repeaters, bridges and routers |
| Transport/session | Message services: acknowledged, request/response, repeated, unacknowledged; authentication option |
| Application | Network variables (NVs), explicit messages, configuration properties |

#### Addressing

- A node has a unique 48-bit Neuron ID and is assigned a logical address: **domain** (0, 1, 3 or 6 bytes), **subnet** (1 to 255) and **node** (1 to 127).
- A domain supports up to $255 \times 127 = 32{,}385$ nodes.
- **Groups** address many nodes with a single message, and broadcast addresses reach all nodes in a subnet or domain.

#### Network Variables and Profiles

- **Network variables (NVs):** an output NV (for example `nvoTemp`) is bound to one or more input NVs (`nviTemp`) on other nodes. Binding is done by the network management tool, not in the node code, so connections can be changed without reprogramming devices.
- **SNVTs:** Standard Network Variable Types define data format and units, such as SNVT_temp_p (temperature) and SNVT_switch (value and state).
- **Configuration properties (CPs):** SCPTs and UCPTs hold device settings.
- **Functional profiles:** LonMark objects define a set of NVs and CPs for a function (for example a temperature sensor or a space comfort controller) so multi-vendor devices behave consistently.
- **Network management tools:** commission devices, assign addresses, define bindings and manage routers. Plug-ins allow vendor-specific configuration.

#### FT-10 Cabling Rules

| Topology | Typical limits (verify with the installation guide) |
| --- | --- |
| Free topology (singly terminated) | Total wire about 500 m, longest node-to-node path about 400 m (with suitable cable) |
| Bus topology (doubly terminated) | Up to about 2700 m at 78 kbit/s with suitable cable |
| Nodes per channel | Up to 64 |
| Termination | One termination for free topology, two for doubly terminated bus |

Routers divide a network into channels, reducing traffic, extending distance and allowing mixed media.

#### SNVT Decoding in a PLC

**Example**

SNVT_temp_p is a signed 16-bit value in 0.01 °C steps, with `16#7FFF` meaning invalid. SNVT_switch holds a value from 0 to 200 (0.5 % steps) and a state byte.

```st
FUNCTION SNVT_TempP_To_Real : REAL
VAR_INPUT
    Raw : INT;
END_VAR

IF Raw = 16#7FFF THEN
    SNVT_TempP_To_Real := -999.0;   // application-defined marker for invalid
ELSE
    SNVT_TempP_To_Real := INT_TO_REAL(Raw) * 0.01;
END_IF;
END_FUNCTION
```

```st
// SNVT_switch: Value 0..200 (0.5 % per step), State 0 = off, 1 = on, 16#FF = invalid
IF SwitchState = 16#FF THEN
    LightPct := 0.0;  LightValid := FALSE;
ELSE
    LightPct := BYTE_TO_REAL(SwitchValue) * 0.5;
    LightValid := TRUE;
END_IF;
```

**Output**

`Raw = 2150` yields 21.5 °C. A switch value of 100 with a valid state yields 50.0 %. A `Raw` of `16#7FFF` yields the invalid marker, so alarm or hold logic can react.

#### Migration Considerations

- Existing FT-10 wiring can often be reused when moving to another technology, but nodes, routers and tools typically need replacement or gateways.
- Common migration paths: keep LON nodes and add LON/IP gateways to BACnet/IP, replace controllers with BACnet or KNX devices, or use protocol converters during phased upgrades.
- Document the NV bindings, SNVT types and scaling before touching the installation, because binding information lives in the network database.

### Cross-Protocol Integration

```mermaid
flowchart LR
    PLC[PLC / controller] --- GW1[BACnet/IP interface]
    PLC --- GW2[KNX IP interface]
    PLC --- GW3[LON gateway]
    GW1 --- B[BACnet network: HVAC plant, chillers, metering]
    GW2 --- K[KNX installation: lighting, blinds, room control]
    GW3 --- L[LonWorks channel: legacy HVAC and lighting]
    PLC --- U[OPC UA or MQTT to SCADA, cloud, energy platform]
```

| Value | BACnet | KNX | LonWorks | PLC type |
| --- | --- | --- | --- | --- |
| Temperature | Analog Input/Value (REAL, units property) | DPT 9.001 (2-byte float) | SNVT_temp_p (INT16, 0.01 °C) | REAL |
| On/off | Binary Output/Value (INACTIVE/ACTIVE) | DPT 1.001 (1 bit) | SNVT_switch (value and state) | BOOL |
| Dimming/percent | Analog Value (0 to 100) | DPT 5.001 (1 byte, 0 to 100 %) | SNVT_lev_percent or SNVT_switch value | REAL or USINT |
| Mode | Multi-state Value | DPT 20.xxx (HVAC mode) | SNVT enumerations | INT/ENUM |
| Alarm | Event/intrinsic reporting | Alarm priority telegram | Alarm NV or configuration | BOOL plus timestamp |

Integration guidelines:

- Keep a point list that records protocol, address or object ID, data type, scaling, units, access rights and ownership of each value.
- Prefer event-driven (COV or change-triggered) updates for slowly changing values, and avoid cyclic bursts that can overload slow media such as KNX TP, MS/TP or FT-10.
- Handle invalid and fault states explicitly: BACnet Reliability and Status_Flags, KNX invalid or missing telegrams, and LON invalid markers.
- Synchronize time through one authoritative source and map schedules carefully, because each protocol has its own scheduling model.
- Verify the behavior of gateway write operations, including priorities, bit-level mapping and retry behavior, in the gateway documentation.

### Security Practices

- **BACnet:** prefer BACnet/SC where supported, segment BACnet/IP networks, restrict BBMD tables and foreign-device registration, and avoid exposing UDP 47808 to untrusted networks.
- **KNX:** enable Data Secure and IP Secure where devices support them, protect ETS project files and keys, and treat KNX IP interfaces as network entry points.
- **LonWorks:** use network isolation, protect network management tools and databases, and treat legacy authentication as a minimal control rather than a complete defense.
- Use unique credentials, keep gateway and router firmware updated, and monitor for unexpected devices on building networks.
- Do not rely on any of these protocols alone for life-safety or machine-safety functions.

### Troubleshooting

| Protocol | Symptom | Likely cause | Check |
| --- | --- | --- | --- |
| BACnet | Device not discovered | Wrong subnet, no BBMD, duplicate device instance, firewall | Who-Is across routers, BBMD table, UDP 47808 rules |
| BACnet | Write has no effect | Higher-priority command active, object not commandable | Priority_Array, Out_Of_Service, relinquish stale writes |
| BACnet | MS/TP communication drops | Baud mismatch, duplicate MAC, missing termination or bias | MAC addresses, termination, wiring polarity |
| KNX | Device does not respond | Wrong physical address, not programmed, line power fault | ETS diagnostics, bus voltage, programming mode |
| KNX | Wrong device switches | Group address collision or wrong link | Group monitor, address assignments |
| KNX | Slow or lost telegrams | Line overloaded, routing filters, IP configuration | Telegram rate, filter tables, multicast settings |
| LonWorks | Node not responding | Unbound NV, wrong subnet/node address, channel error | Network tool status, bindings, router configuration |
| LonWorks | High error rate | Termination or topology violation, noise | FT-10 topology limits, terminations, shielding |

### Selection and Lifecycle Guidance

- **BACnet** is the common choice for HVAC, energy and building supervisory integration, especially on IP networks. It fits PLC-based plant control through native BACnet or gateways.
- **KNX** fits room and building function control (lighting, blinds, room temperature) with a strong ecosystem in Europe and a single engineering tool.
- **LonWorks** is found in many existing buildings and lighting systems. For new work, plan for the discontinuation of Neuron chips and consider gateways or migration.
- [Inference] New projects often combine them: KNX at room level, BACnet/IP as the building backbone, and gateways to retain LonWorks segments.

**Conclusion**

BACnet, KNX and LonWorks solve building-automation integration in different ways: BACnet with an object and service model above IP-based networks, KNX with group addressing and typed datapoints configured in ETS, and LonWorks with bound network variables and standardized profiles. PLC engineers should understand each protocol's data model, addressing and media limits, map data types carefully, design for security, and plan gateways and migration for aging LonWorks installations.

**Related Topics**

- BACnet/SC deployment and certificate management
- BACnet BTL testing, PICS and BIBBs
- KNX IoT and KNX Secure commissioning
- ETS project design and KNX line power budgeting
- LonMark profiles, SNVTs and network management tools
- Modbus and OPC UA gateways for building data
- Building semantic models and metadata (for example ASHRAE Standard 223)
- DALI lighting control and its integration with building networks
- Cybersecurity regulations for building automation (for example the EU Cyber Resilience Act)

**Next Steps**

- Build a BACnet point list for a small plant room and decide COV versus polling for each point.
- Practice decoding DPT 9 and DPT 5 values in a PLC function and test with simulated telegrams.
- Design a KNX line with a power budget and a group address plan.
- Document an existing LonWorks network (NV bindings, SNVT types, routers) and sketch a gateway-based migration plan.