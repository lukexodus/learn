## EtherNet/IP and the Common Industrial Protocol


### Overview

**EtherNet/IP** (Ethernet Industrial Protocol) is an industrial Ethernet network standard managed by ODVA and defined in IEC 61158 and IEC 61784-2 (CPF 2/2). The "IP" stands for *Industrial Protocol*, not Internet Protocol. It carries the **Common Industrial Protocol (CIP)** over standard Ethernet (IEEE 802.3) using TCP and UDP over IP, so control traffic can share infrastructure with IT traffic.

The **Common Industrial Protocol (CIP)** is an object-oriented application-layer protocol that defines how devices are modeled, addressed, configured, and how they exchange data. CIP is media independent, so the same object model and services run on several networks:

| Network | CIP Adaptation | Underlying Medium |
| --- | --- | --- |
| **EtherNet/IP** | CIP over TCP/UDP/IP | Ethernet (IEEE 802.3) |
| **DeviceNet** | CIP over CAN | CAN bus |
| **ControlNet** | CIP over CTDMA | Coaxial / fiber |
| **CompoNet** | CIP over time-slot protocol | Flat cable |

**Key Points**

- EtherNet/IP = CIP + Ethernet + TCP/IP encapsulation.
- Uses a **producer/consumer** model for I/O, supporting multicast delivery.
- Explicit messaging uses TCP port **44818**; implicit (I/O) messaging uses UDP port **2222**. UDP port 44818 is also used for discovery (List Identity).
- Devices are described by **EDS (Electronic Data Sheet)** files.
- Related CIP extensions: **CIP Safety**, **CIP Motion**, **CIP Sync** (IEEE 1588), **CIP Security**.

### Protocol Architecture

```mermaid
flowchart TD
    A[Application Layer: Device Profiles - I/O, Drives, HMI, Safety] --> B[CIP Object Library and Services]
    B --> C[CIP Data Management, Messaging, Connection Management]
    C --> D[EtherNet/IP Encapsulation Layer]
    D --> E1[TCP 44818 - Explicit Messaging]
    D --> E2[UDP 2222 - Implicit I/O Messaging]
    D --> E3[UDP 44818 - Discovery / List Identity]
    E1 --> F[IP]
    E2 --> F
    E3 --> F
    F --> G[Ethernet IEEE 802.3 + optional VLAN/QoS]
```

| Layer Group | Contents |
| --- | --- |
| **CIP Application** | Device profiles, objects, services |
| **CIP Data Management** | Object model, attributes, classes, instances |
| **CIP Message Routing** | Connection manager, message router |
| **Encapsulation** | EtherNet/IP encapsulation header, command set |
| **Transport / Network / Data Link / Physical** | TCP/UDP, IP, Ethernet |

### CIP Object Model

CIP models each device as a collection of **objects**. Each object belongs to a **class** and has **instances**, and each instance has **attributes** (data) and supports **services** (operations).

| Concept | Description | Example |
| --- | --- | --- |
| **Class** | Set of objects sharing a purpose | Identity Object (Class 0x01) |
| **Instance** | A specific occurrence of a class | Instance 1 of Identity |
| **Attribute** | A data item of a class or instance | Vendor ID, Serial Number |
| **Service** | An operation on a class, instance, or attribute | Get_Attribute_Single (0x0E) |

A CIP address (logical path) is therefore expressed as **Class / Instance / Attribute**, for example `0x01 / 1 / 7` addresses the Product Name attribute of the Identity Object.

**Common required and standard objects:**

| Class Code | Object | Purpose |
| --- | --- | --- |
| 0x01 | **Identity** | Vendor ID, device type, product code, revision, status, serial number, product name |
| 0x02 | **Message Router** | Routes explicit messages to target objects |
| 0x04 | **Assembly** | Groups attributes from various objects into a single data block for I/O exchange |
| 0x06 | **Connection Manager** | Establishes and manages connections (Forward_Open / Forward_Close) |
| 0x0F | **Parameter** | Configurable parameters with metadata |
| 0x47 | **Device Level Ring (DLR)** | Ring topology management |
| 0xF5 | **TCP/IP Interface** | IP address, subnet, gateway, DHCP/BOOTP configuration |
| 0xF6 | **Ethernet Link** | Link speed, duplex, MAC address, interface counters |
| 0x43 / 0x44 | **Time Sync / Quality of Service (QoS)** related objects | Timing and DSCP configuration (class codes vary; verify against the ODVA specification) |

### Device Profiles

A **device profile** standardizes the minimum object set and behavior for a device type, supporting interchangeability.

| Profile | Device Type Code (decimal) |
| --- | --- |
| Generic Device | 0 |
| AC Drive | 2 |
| Communications Adapter | 12 (0x0C) |
| Discrete I/O | 7 |
| Analog I/O | 10 (0x0A) |
| Programmable Logic Controller | 14 (0x0E) |
| Human-Machine Interface | 24 (0x18) |

Type codes are commonly cited values; confirm against the current CIP specification for a given device.

### Messaging Types

CIP defines two fundamental classes of messaging.

| Type | Transport | Purpose | Characteristics |
| --- | --- | --- | --- |
| **Explicit (Class 3 / UCMM)** | TCP 44818 (or UDP) | Configuration, diagnostics, parameter read/write, on-demand data | Request/response, connected or unconnected, higher latency, self-describing (contains class/instance/attribute path) |
| **Implicit (Class 0/1 I/O)** | UDP 2222 | Cyclic real-time I/O | Producer/consumer, unicast or multicast, data-only packets (meaning defined at connection setup), sequence count in Class 1 |

**Transport classes:**

- **Class 0:** Connection-based, no sequence count (data only).
- **Class 1:** Connection-based with a 16-bit sequence count (used for cyclic I/O; duplicate detection).
- **Class 3:** Connected explicit messaging (request/response).
- **UCMM (Unconnected Message Manager):** Explicit messaging with no prior connection; the full route is carried in each message.

### EtherNet/IP Encapsulation

CIP messages are wrapped in a 24-byte **encapsulation header** followed by command-specific data.

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Command | 2 | e.g., 0x0065 RegisterSession, 0x006F SendRRData, 0x0070 SendUnitData, 0x0063 ListIdentity |
| Length | 2 | Length of data portion |
| Session Handle | 4 | Assigned by the target on RegisterSession |
| Status | 4 | Error code (0 = success) |
| Sender Context | 8 | Echoed by the target |
| Options | 4 | Reserved (0) |

The header fields are transmitted in little-endian order.

**Typical commands:**

| Command | Code | Use |
| --- | --- | --- |
| NOP | 0x0000 | Keep-alive (no response) |
| ListServices | 0x0004 | Discover supported services |
| ListIdentity | 0x0063 | Discover devices (broadcast, UDP or TCP) |
| ListInterfaces | 0x0064 | Optional |
| RegisterSession | 0x0065 | Open an EtherNet/IP session over TCP |
| UnRegisterSession | 0x0066 | Close session |
| SendRRData | 0x006F | Unconnected request/response (UCMM) |
| SendUnitData | 0x0070 | Connected messages over TCP |

### Session and Connection Establishment

```mermaid
sequenceDiagram
    participant O as Originator (PLC / Scanner)
    participant T as Target (I/O Adapter)
    O->>T: TCP connect to port 44818
    O->>T: RegisterSession
    T-->>O: Session Handle
    O->>T: SendRRData: Forward_Open (Connection Manager)
    T-->>O: Forward_Open Reply (O->T and T->O connection IDs)
    loop Every RPI
        O->>T: UDP 2222: Output data (Class 1)
        T-->>O: UDP 2222: Input data (Class 1)
    end
    O->>T: Forward_Close
    O->>T: UnRegisterSession
```

**Forward_Open** (Connection Manager service 0x54) carries the connection parameters:

| Parameter | Meaning |
| --- | --- |
| **RPI (Requested Packet Interval)** | Update period for each direction (microseconds) |
| **Connection Timeout Multiplier** | Timeout = RPI × multiplier (typically 4, 8, 16, ... 512 as encoded values) |
| **O→T / T→O connection type** | Point-to-point or multicast |
| **Priority / Size / Fixed-Variable** | Network connection parameters |
| **Connection Path** | Points to the configuration assembly and the consumed/produced assembly instances |
| **Transport class trigger** | Cyclic, change-of-state, or application-triggered; class 0/1/3 |

The connection timeout is:

$$T_{timeout} = RPI \times M_{timeout}$$

For example, RPI = 10 ms with a timeout multiplier of 4 gives a timeout of 40 ms, after which the connection is considered lost.

### Producer/Consumer Model

Instead of addressing a message to a specific destination on every cycle, a **producer** sends data identified by a **connection ID**, and any number of **consumers** on the network can subscribe. With multicast this reduces bandwidth when several devices need the same data (for example, one I/O module's inputs being read by two controllers).

| Model | Description |
| --- | --- |
| **Point-to-point** | One producer, one consumer (unicast UDP) |
| **Multicast** | One producer, multiple consumers (IP multicast, IGMP snooping recommended to prevent flooding) |

Multicast address ranges are derived from the device's IP address using a documented CIP algorithm; the exact range is configurable through the TCP/IP Interface object.

### Assembly Object and I/O Data

The **Assembly Object (Class 0x04)** collects attributes from multiple objects into a single block so a scanner can exchange them in one packet.

| Assembly Role | Direction | Example |
| --- | --- | --- |
| **Input (produced) assembly** | Target → Originator | Digital inputs, analog values, status |
| **Output (consumed) assembly** | Originator → Target | Digital outputs, setpoints, commands |
| **Configuration assembly** | Originator → Target at open | Startup parameters |

**Example: Simplified EDS excerpt**

```text
[File]
  DescText = "Example 16-Point Discrete I/O Module";
  CreateDate = 01-15-2024;
  ModDate = 01-15-2024;
  Revision = 1.1;

[Device]
  VendCode = 0000;           $ Placeholder - real values assigned by ODVA
  VendName = "Example Vendor";
  ProdType = 7;              $ Discrete I/O
  ProdTypeStr = "Discrete I/O";
  ProdCode = 1;
  MajRev = 1;
  MinRev = 1;
  ProdName = "Example 16DI/16DO";

[Connection Manager]
  Connection1 =
    0x04030002,              $ Trigger and transport
    0x44640405,              $ Connection parameters
    Assem100, 4,             $ O->T assembly and size (bytes)
    Assem101, 2,             $ T->O assembly and size (bytes)
    ,,,
    "Exclusive Owner",
    "",
    "20 04 24 01 2C 65 2C 64"; $ Connection path

[Assembly]
  Assem100 = "Output Data", "", 4, 0x0000, , , 32, ;
  Assem101 = "Input Data",  "", 2, 0x0000, , , 16, ;
```

Values above are illustrative placeholders. The EDS file format is defined by ODVA; real files are supplied by the device vendor.

### Explicit Messaging Examples

**Example: Get_Attribute_Single on the Identity Object**

Reading the Vendor ID (Identity Class 0x01, Instance 1, Attribute 1):

```text
Service:          0x0E  (Get_Attribute_Single)
Request Path:     20 01  (Class 0x01)
                  24 01  (Instance 1)
                  30 01  (Attribute 1)
Request bytes:    0E 03 20 01 24 01 30 01
                  ^^ ^^
|  path size in 16-bit words
                  service code
Reply (success):  8E 00 00 00 <2-byte Vendor ID>
                  ^^ reply service = 0x0E | 0x80
```

**Common CIP services:**

| Code | Service | Purpose |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Read every attribute of an instance |
| 0x02 | Set_Attributes_All | Write all attributes |
| 0x0E | Get_Attribute_Single | Read one attribute |
| 0x10 | Set_Attribute_Single | Write one attribute |
| 0x05 | Reset | Reset object or device |
| 0x4B / 0x4C | Read Tag / Write Tag (Logix symbolic services; see next section) | Symbolic tag access on Rockwell Logix controllers (vendor extension) |
| 0x54 | Forward_Open | Open a CIP connection |
| 0x4E | Forward_Close | Close a CIP connection |

Service codes 0x4B and 0x4C are shown as commonly cited vendor-specific values; the standard Logix tag read/write services are typically 0x4C (Read Tag) and 0x4D (Write Tag). [Unverified] Confirm against the vendor's data access documentation before implementing.

### Controller Integration: Typical Scanner/Adapter Architecture

A PLC acts as the **scanner (originator)** and I/O devices act as **adapters (targets)**.

```mermaid
flowchart LR
    ENG[Engineering Workstation] -- Explicit: config, diagnostics --> SW[Managed Switch]
    PLC[PLC / Scanner - Originator] -- Implicit I/O, UDP 2222 --> SW
    SW --> IO1[Remote I/O Adapter]
    SW --> DRV[Drive - Adapter]
    SW --> HMI[HMI]
    SW --> PLC2[Second PLC - Peer Producer/Consumer]
```

**Example: Generic commissioning workflow for an I/O adapter**

1. **Install EDS:** Register the device's EDS file in the engineering software.
2. **Assign IP address:** Use a BOOTP/DHCP tool, rotary switches, or the engineering software to set a unique IP address, subnet mask, and gateway.
3. **Add device to the I/O configuration:** Select the module definition (e.g., "Exclusive Owner" connection) and enter its IP address.
4. **Set the RPI:** Choose an RPI appropriate for the application (e.g., 10 ms for general I/O, 2–5 ms for faster loops), staying within the device's minimum supported RPI.
5. **Map tags:** The software creates controller-scoped tags for the input and output assemblies.
6. **Download and verify:** Confirm that module status indicators show a running connection, and check that no connection fault exists in the controller's diagnostics.

**Example: Structured Text using mapped assembly data**

```iecst
VAR
    (* Tags generated from the I/O configuration *)
    Module1_In_Data   : DWORD;     (* Produced by adapter *)
    Module1_Out_Data  : DWORD;     (* Consumed by adapter *)
    Module1_Fault     : BOOL;      (* Connection fault indicator *)
    StartPB           : BOOL;
    MotorContactor    : BOOL;
END_VAR

StartPB := Module1_In_Data.0;

IF NOT Module1_Fault AND StartPB THEN
    Module1_Out_Data.0 := TRUE;
ELSE
    Module1_Out_Data.0 := FALSE;
END_IF;
```

Tag naming, bit-access syntax, and connection fault indicators depend on the PLC platform and its I/O configuration tool.

### Producing and Consuming Between Controllers (Peer-to-Peer)

Controllers can share data using **produced/consumed tags** or **MSG instructions**.

| Method | Communication | Behavior |
| --- | --- | --- |
| **Produced/Consumed Tags** | Implicit, cyclic (Class 0/1 multicast or unicast) | Deterministic; one producer, multiple consumers; both controllers must be configured with matching data types |
| **MSG instruction** | Explicit (Class 3 / UCMM) | On-demand; suited for infrequent transfers and diagnostics |

### Addressing and Network Design

EtherNet/IP uses standard IP addressing.

| Aspect | Practice |
| --- | --- |
| **IP assignment** | Static addressing is common in automation; DHCP/BOOTP is used at commissioning; the TCP/IP Interface Object defines the mode |
| **Subnetting** | Segment cells/lines with VLANs and subnets; use a router or layer-3 switch between them |
| **Multicast** | Enable IGMP snooping (with a querier) on managed switches so multicast I/O traffic reaches only subscribing ports |
| **QoS** | Use DSCP marking: CIP defines default DSCP values (for example, urgent, scheduled, high, low priority classes) that can be honored by managed switches |
| **Speeds** | 10/100 Mbit/s and 1 Gbit/s are typical; 10 Gbit/s appears in backbones |
| **Cabling** | Cat5e/Cat6 copper up to 100 m per segment; fiber for longer distances and EMI immunity; M12 D-coded and RJ45 connectors |

**Bandwidth estimate (rough):**

$$B_{conn} \approx \frac{N_{bytes} + O_{overhead}}{RPI} \times 8$$

where $N_{bytes}$ is the I/O payload size, $O_{overhead}$ is the per-packet protocol overhead (Ethernet, IP, UDP, and CIP headers, roughly 60–90 bytes depending on encapsulation), and $RPI$ is in seconds. Actual load depends on multicast, VLAN tagging, and connection types.

### Topologies and Redundancy

| Topology | Notes |
| --- | --- |
| **Star** | Most common; devices connect to a managed switch |
| **Line (daisy chain)** | Devices with embedded 2-port switches; latency accumulates, and a device failure can isolate downstream devices |
| **Ring (DLR)** | Device Level Ring; a Ring Supervisor blocks one port under normal conditions and unblocks it on a fault; typical recovery is in the low milliseconds for small rings (varies by ring size and configuration) |
| **Parallel Redundancy Protocol (PRP)** | Two independent networks with duplicated frames for zero-time recovery (supported in newer specifications and some products) |
| **RSTP** | Standard spanning tree on switch backbones; slower convergence than DLR |

**DLR details:**

- Uses beacon frames from the supervisor (active ring supervisor) to monitor ring integrity.
- Beacon-based nodes react to link loss to reroute.
- Supports one active supervisor with optional backup supervisors.
- Requires DLR-capable devices (embedded switch technology).

### CIP Extensions

| Extension | Function |
| --- | --- |
| **CIP Safety** | Safety communication over the same network using a black channel approach (safety-specific CRCs, time expectation, connection identification); certified up to SIL 3 / PL e per IEC 61508 |
| **CIP Motion** | Coordinated multi-axis motion using synchronized time and cyclic data with time stamps |
| **CIP Sync** | Distributed clock synchronization using IEEE 1588 PTP for time stamping and scheduled outputs |
| **CIP Security** | Device authentication, message integrity, and encryption using TLS/DTLS and X.509 certificates; aligned with IEC 62443 |
| **Energy** | Standard objects for energy monitoring and control |

Availability of these extensions varies by device and controller vendor.

### Diagnostics

| Level | Mechanism | Examples |
| --- | --- | --- |
| **Device status** | Identity Object Status attribute (Attribute 5) | Owned, configured, minor/major recoverable fault |
| **Module LEDs** | Module Status (MS), Network Status (NS), Link/Activity | Green solid: connected; flashing green: no connections; red: conflict or fault |
| **Connection status** | Controller I/O configuration | Connection timeout, RPI too fast, electronic keying mismatch |
| **Network statistics** | Ethernet Link Object counters, switch SNMP | Collisions, CRC errors, missed frames |
| **Packet analysis** | Wireshark with the ENIP and CIP dissectors | Forward_Open parameters, sequence counts, timeouts |

**Electronic keying:** During connection setup, the Identity attributes (Vendor ID, Device Type, Product Code, Revision) in the configuration are compared to the actual device. Keying options are typically *Exact Match*, *Compatible Module*, or *Disable Keying*; mismatches cause a connection fault.

### Security Considerations

- Segment automation networks and apply firewalls or an industrial DMZ between IT and OT (IEC 62443 zones and conduits).
- Restrict access to TCP 44818 and UDP 2222/44818 between zones, allowing only required traffic.
- Disable unused services (web servers, unneeded Telnet/FTP).
- Apply CIP Security where devices support it, and manage certificates.
- Enable controller keyswitch/mode protections and role-based access.
- Monitor network traffic for unexpected Forward_Open or write services.

Traditional EtherNet/IP without CIP Security has no built-in authentication, so protective network design matters.

### Comparison with Other Industrial Ethernet Protocols

| Feature | EtherNet/IP | PROFINET | Modbus TCP | EtherCAT |
| --- | --- | --- | --- | --- |
| Governing body | ODVA | PI | Modbus Organization | ETG |
| Application layer | CIP (object model) | PROFINET IO | Modbus registers | CoE / SoE / FoE |
| Transport | TCP/UDP over IP | Ethernet Layer 2 (RT) | TCP | Ethernet frames (processed on the fly) |
| Communication model | Producer/consumer | Provider/consumer | Client/server | Master/slave |
| Device description | EDS | GSDML | None | ESI |
| Typical I/O update | ~1–10 ms (faster possible) | ~1 ms (RT), <1 ms (IRT) | ~10–100 ms | ~100 µs and below |
| Safety | CIP Safety | PROFIsafe | — | FSoE |

Figures are typical, not guaranteed, and depend on hardware, configuration, and network load.

### Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Device not found | Wrong IP/subnet, cable fault, VLAN/port issue, IP conflict | Ping the device, check link LEDs, verify IP settings, scan with a ListIdentity tool |
| I/O connection fault / timeout | RPI too fast, network congestion, EMI, multicast flooding, cable fault | Increase RPI, review the timeout multiplier, enable IGMP snooping, inspect cabling |
| Electronic keying mismatch | Different revision or product code than configured | Update the configuration or select a compatible keying option |
| Intermittent I/O loss | Duplicate IP, unmanaged switch overload, faulty ring or spanning tree events | Check switch logs, review ring supervisor status, isolate segments |
| Slow explicit messages | Overloaded target CPU, too many concurrent connections | Reduce message frequency, check the target's connection limits |
| Devices flood the network | Unmanaged switch with multicast traffic | Use managed switches with IGMP snooping and a querier |
| Cannot write parameters | Object not writable, wrong path, device mode restrictions | Verify the class/instance/attribute and access rule in the EDS/manual |

Behavior varies by vendor, firmware, and network design; consult the manufacturer's documentation and ODVA installation guidelines.

### Conclusion

EtherNet/IP combines the media-independent CIP object model with standard Ethernet and TCP/IP, enabling deterministic producer/consumer I/O, flexible explicit messaging, and integration with enterprise networks. Effective use requires understanding CIP's class/instance/attribute addressing, the encapsulation and session model, Forward_Open connection parameters (RPI, timeout multiplier, assemblies), EDS-based configuration, multicast and QoS network design, and redundancy options such as DLR, along with security practices such as segmentation and CIP Security.

**Related Topics**

- CIP Safety and functional safety networks
- CIP Motion and CIP Sync (IEEE 1588)
- CIP Security and IEC 62443 zones and conduits
- Device Level Ring (DLR) and Parallel Redundancy Protocol
- DeviceNet and ControlNet
- IGMP snooping, QoS, and managed switch configuration
- Wireshark analysis of EtherNet/IP and CIP traffic
- Produced/consumed tags versus MSG instructions
- PROFINET, EtherCAT, and Modbus TCP comparison
- OPC UA integration with EtherNet/IP controllers