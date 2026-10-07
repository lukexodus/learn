## EtherNet/IP Overview


### Introduction

EtherNet/IP (EtherNet/Industrial Protocol, often abbreviated EIP or ENIP) is an industrial Ethernet application-layer protocol that carries the **Common Industrial Protocol (CIP)** over standard IEEE 802.3 Ethernet, TCP/IP, and UDP/IP. It is managed by **ODVA** (Open DeviceNet Vendors Association), standardized in **IEC 61158** (Type 2) and **IEC 61784-2** (CPF 2), and is widely deployed in North American manufacturing, process, and discrete automation, most prominently by Rockwell Automation / Allen-Bradley controllers.

The "IP" in the name stands for **Industrial Protocol**, not Internet Protocol, although it runs over the Internet Protocol suite.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol that defines a set of objects, services, and device profiles. The same CIP model is carried over different networks: EtherNet/IP (Ethernet), DeviceNet (CAN), ControlNet (CTDMA), and CompoNet.

### Key Points

- Media-independent CIP application layer mapped onto commercial off-the-shelf Ethernet
- Uses both **TCP port 44818** (explicit messaging, session management) and **UDP port 2222** (implicit I/O messaging), plus **UDP port 44818** for device discovery
- Producer/consumer model supports unicast and multicast I/O data delivery
- Supports two message classes: **explicit (client/server)** and **implicit (I/O, connected)**
- Extensions include **CIP Safety**, **CIP Motion**, **CIP Sync** (IEEE 1588 PTP), and **CIP Security**
- Real-time behavior is soft real-time by design; determinism depends on network design (switched topology, QoS, IGMP snooping)

### Protocol Stack

EtherNet/IP maps onto the OSI model as follows:

| OSI Layer | EtherNet/IP Component |
| --- | --- |
| Application (7) | CIP objects, services, device profiles |
| Presentation/Session (6-5) | CIP connection management, encapsulation protocol |
| Transport (4) | TCP (explicit), UDP (implicit, discovery) |
| Network (3) | IP (IPv4; IPv6 supported in newer specifications) |
| Data Link (2) | IEEE 802.3 Ethernet (MAC, VLAN tags, 802.1Q/p) |
| Physical (1) | 10/100/1000 Mbps copper or fiber; Device Level Ring topologies |

```mermaid
flowchart TB
    subgraph APP["CIP Application Layer"]
        OBJ["CIP Objects / Device Profiles"]
        SVC["CIP Services"]
        CM["Connection Manager"]
    end
    subgraph ENC["EtherNet/IP Adaptation Layer"]
        EP["Encapsulation Protocol"]
        CPF["Common Packet Format"]
    end
    subgraph TRN["Transport"]
        TCP["TCP 44818 - Explicit"]
        UDP1["UDP 2222 - Implicit I/O"]
        UDP2["UDP 44818 - Discovery"]
    end
    subgraph NET["Network and Link"]
        IP["IP"]
        ETH["IEEE 802.3 Ethernet"]
    end
    APP --> ENC
    ENC --> TRN
    TRN --> IP
    IP --> ETH
```

### Core Concepts

#### CIP Object Model

CIP models every device as a collection of **objects**. Each object belongs to a **class** and has:

- **Attributes**: data values (e.g., Vendor ID, Serial Number)
- **Services**: operations performed on an object (e.g., Get_Attribute_Single, Set_Attribute_Single)
- **Behavior**: defined state machine and semantics

Addressing uses a hierarchical path: **Class ID / Instance ID / Attribute ID**.

Mandatory objects in an EtherNet/IP device typically include:

| Class Code | Object | Purpose |
| --- | --- | --- |
| 0x01 | Identity | Vendor, device type, product code, revision, serial number, status |
| 0x02 | Message Router | Routes explicit messages to target objects |
| 0x06 | Connection Manager | Establishes and manages I/O and explicit connections |
| 0xF5 | TCP/IP Interface | IP address, subnet mask, gateway, DNS, configuration method |
| 0xF6 | Ethernet Link | MAC address, speed, duplex, interface counters |
| 0x04 | Assembly | Groups attributes from multiple objects into a single I/O data block |

#### Explicit vs. Implicit Messaging

| Characteristic | Explicit Messaging | Implicit (I/O) Messaging |
| --- | --- | --- |
| Model | Client/server, request/response | Producer/consumer |
| Transport | TCP (or UDP) | UDP |
| Port | 44818 | 2222 |
| Purpose | Configuration, diagnostics, parameter access | Cyclic real-time process/control data |
| Timing | Non-time-critical, on demand | Periodic (Requested Packet Interval, RPI) |
| Payload | Service code + path + data | Raw data with sequence count, no service overhead |
| Typical use | Reading a parameter, setting an attribute | PLC-to-drive I/O image exchange |

#### Encapsulation Protocol

The **encapsulation layer** wraps CIP messages for transport over TCP/UDP. Every encapsulation packet has a 24-byte header:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Command | 2 | Encapsulation command code |
| Length | 2 | Length of data portion following header |
| Session Handle | 4 | Assigned by target during RegisterSession |
| Status | 4 | Error status (0 = success) |
| Sender Context | 8 | Echoed by receiver; used to match responses |
| Options | 4 | Reserved, must be 0 |

Common encapsulation commands:

| Code | Command | Purpose |
| --- | --- | --- |
| 0x0000 | NOP | No operation (keepalive over TCP) |
| 0x0063 | ListIdentity | Device discovery (broadcast/unicast) |
| 0x0064 | ListInterfaces | Enumerate communication interfaces |
| 0x0065 | RegisterSession | Open an encapsulation session |
| 0x0066 | UnRegisterSession | Close a session |
| 0x006F | SendRRData | Send unconnected (request/reply) data |
| 0x0070 | SendUnitData | Send connected data (over TCP connected messaging) |

#### Common Packet Format (CPF)

Data inside SendRRData/SendUnitData (and implicit UDP I/O packets) is structured using the **Common Packet Format**: an item count followed by typed items, each with a 2-byte type ID and 2-byte length.

Typical item types:

| Type ID | Item |
| --- | --- |
| 0x0000 | Null Address Item |
| 0x00A1 | Connected Address Item (connection ID) |
| 0x00B1 | Connected Data Item |
| 0x00B2 | Unconnected Data Item |
| 0x8000 | Sockaddr Info, O→T |
| 0x8001 | Sockaddr Info, T→O |
| 0x8002 | Sequenced Address Item |

### Connection Establishment

Implicit I/O connections are created with the **Forward_Open** service (service code 0x54) sent to the **Connection Manager** (Class 0x06, Instance 1). The originator (e.g., a PLC scanner) sends it as an unconnected explicit message over a TCP session; the target (adapter) responds with connection IDs and parameters.

Key Forward_Open parameters:

- **Priority/Time_tick, Timeout_ticks**: timing for unconnected send handling
- **O→T / T→O Network Connection IDs**: identifiers for each direction
- **Connection Serial Number, Originator Vendor ID, Originator Serial Number**: unique connection triad
- **Connection Timeout Multiplier**: multiplies the RPI to derive the inactivity watchdog
- **O→T / T→O RPI** (microseconds): Requested Packet Interval
- **Network Connection Parameters**: connection type (point-to-point or multicast), priority, fixed/variable size, and connection size
- **Transport Class/Trigger**: e.g., Class 1 cyclic, or Class 3 (explicit connected)
- **Connection Path**: Electronic key segment, configuration assembly, and produced/consumed assembly paths

```mermaid
sequenceDiagram
    participant O as Originator (Scanner/PLC)
    participant T as Target (Adapter/Drive)
    O->>T: TCP connect to port 44818
    O->>T: RegisterSession (0x0065)
    T-->>O: Session Handle
    O->>T: SendRRData: Forward_Open (Connection Manager)
    T-->>O: Forward_Open Reply (Connection IDs, APIs)
    loop Every RPI
        O->>T: UDP 2222 - O to T I/O data (Class 1)
        T->>O: UDP 2222 - T to O I/O data (Class 1)
    end
    O->>T: SendRRData: Forward_Close
    T-->>O: Forward_Close Reply
    O->>T: UnRegisterSession (0x0066)
```

### Transport Classes

| Class | Description | Typical Use |
| --- | --- | --- |
| Class 0 | Connected, unacknowledged, no sequence count | Simple multicast I/O |
| Class 1 | Connected, includes 16-bit sequence count to detect duplicates | Standard cyclic I/O (most common) |
| Class 2/3 | Connected, acknowledged, client/server | Connected explicit messaging (e.g., Logix MSG instructions) |

### Trigger Types

- **Cyclic**: producer sends data at every RPI (dominant for I/O)
- **Change of State (COS)**: producer sends on change, with a heartbeat at a slower interval
- **Application-triggered**: sent when the application decides

### Producer/Consumer and Multicast

In implicit messaging, a **producer** publishes data identified by a Connection ID, and one or more **consumers** subscribe. With **multicast**, one T→O packet reaches many consumers, saving bandwidth. Considerations:

- Multicast addresses are derived from the device IP using the CIP multicast allocation algorithm (default range 239.192.1.0 - 239.192.255.255)
- **IGMP snooping** on managed switches prevents multicast flooding to all ports
- An **IGMP querier** must exist on the network segment for snooping to work correctly
- Unicast may be preferred where multicast handling on switches is unreliable (behavior varies by device and vendor configuration)

### Device Discovery and Addressing

- **ListIdentity** (0x0063) sent via UDP broadcast to port 44818 returns device identity data (vendor, product name, IP, serial number)
- IP assignment methods (configured in the TCP/IP Interface Object): **static**, **BOOTP**, **DHCP**
- Many devices also support **ACD (Address Conflict Detection)** per the CIP TCP/IP Interface Object specification

### Example

**Example: Reading the Identity Object Vendor ID (explicit message)**

A client sends a `Get_Attribute_Single` (service 0x0E) to Class 0x01, Instance 1, Attribute 1.

Conceptual byte layout of the CIP request:

```plaintext
Service:        0x0E        (Get_Attribute_Single)
Path Size:      0x03        (3 words)
Path:           0x20 0x01   (Class segment: class 0x01, Identity)
                0x24 0x01   (Instance segment: instance 1)
                0x30 0x01   (Attribute segment: attribute 1, Vendor ID)
```

Python example using the `pycomm3` library to read the same attribute and to list identity information (assuming `pip install pycomm3`):

```python
from pycomm3 import CIPDriver, Services, ClassCode

# Discover devices on the local subnet via ListIdentity broadcast
devices = CIPDriver.discover()
for dev in devices:
    print(dev.get("ip_address"), dev.get("product_name"), dev.get("vendor"))

# Explicit message: Get_Attribute_Single on Identity Object (Class 0x01, Inst 1, Attr 1)
with CIPDriver("192.168.1.10") as drv:
    resp = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=ClassCode.identity_object,
        instance=1,
        attribute=1,
        connected=False,
        unconnected_send=False,
        route_path=False,
    )
    print("Vendor ID:", resp.value)
```

**Output**

```plaintext
192.168.1.10  1756-EN2T/D  Rockwell Automation/Allen-Bradley
Vendor ID: b'\x01\x00'
```

The vendor ID `0x0001` corresponds to Rockwell Automation/Allen-Bradley. Exact return formatting may vary by library version and by how raw bytes are decoded [Unverified: library version-specific output formatting].

### Network Topologies

| Topology | Description | Notes |
| --- | --- | --- |
| Star | Devices connect to a central switch | Most common; simple diagnostics |
| Linear/Daisy-chain | Devices with embedded 2-port switches | Reduces cabling; failure of a mid-chain device breaks downstream nodes |
| Device Level Ring (DLR) | Ring topology with a ring supervisor | Single-fault tolerance, recovery in the low-millisecond range typical; exact recovery depends on ring size and devices |
| Parallel Redundancy Protocol (PRP) | Two independent LANs, frames duplicated | Zero recovery time; specified in newer ODVA editions |

#### Device Level Ring (DLR)

DLR is an ODVA-defined layer-2 ring protocol. A **ring supervisor** blocks one port to prevent loops during normal operation and unblocks it upon fault detection using beacon frames. **Ring participants** forward frames and report faults. Beacon frames use a dedicated multicast MAC address (01-21-6C-00-00-01) [Inference: recalled from ODVA specification conventions; verify against current Volume 2].

### Performance and Determinism

- **RPI** typically ranges from 1 ms to hundreds of milliseconds for I/O; motion applications using CIP Motion with CIP Sync use tighter, synchronized update cycles
- Determinism depends on:
  - Use of **switched Ethernet** (no hubs, full duplex)
  - **QoS**: DSCP marking and IEEE 802.1Q/p priority (CIP defines default DSCP values for scheduled, high-priority, low-priority, and explicit traffic)
  - Limiting broadcast/multicast domains via VLANs and IGMP snooping
  - Appropriate switch buffering and non-blocking backplane capacity
- Standard EtherNet/IP is soft real-time; hard real-time synchronization uses **CIP Sync** with **IEEE 1588 PTP**

Recommended DSCP values from the CIP QoS Object (typical defaults; verify with device documentation):

| Traffic Type | DSCP |
| --- | --- |
| Urgent | 55 |
| Scheduled | 47 |
| High | 43 |
| Low | 31 |
| Explicit | 27 |

### Extensions of EtherNet/IP

| Extension | Purpose |
| --- | --- |
| **CIP Safety** | Black-channel safety protocol (up to SIL 3 / PL e) carried over standard EtherNet/IP with CRCs, time stamps, and connection-based safety |
| **CIP Motion** | Real-time multi-axis motion control over EtherNet/IP using time-synchronized data |
| **CIP Sync** | Distributed time synchronization based on IEEE 1588 PTP |
| **CIP Security** | Authentication, integrity, and confidentiality using TLS (TCP) and DTLS (UDP), X.509 certificates, and pre-shared keys |
| **Device Level Ring** | Ring redundancy at the device level |

### Security Considerations

- Classical EtherNet/IP has **no built-in authentication or encryption**; anyone on the network able to reach TCP/UDP 44818 can issue CIP requests
- **CIP Security** adds device authentication, message integrity, and optional encryption
- Best practices (aligned with IEC 62443 zone-and-conduit concepts):
  - Segment control networks from IT networks using firewalls/DMZ
  - Restrict access to TCP/UDP 44818 and UDP 2222 to authorized hosts
  - Disable unused services and change default credentials on web servers of devices
  - Use managed switches with port security and disable unused ports
  - Monitor traffic using industrial IDS with CIP deep packet inspection

### Troubleshooting and Analysis

Useful tools:

- **Wireshark**: built-in dissectors for `enip` and `cip`; useful display filters:
  - `enip` (all EtherNet/IP encapsulation traffic)
  - `cip` (CIP payloads)
  - `enip.command == 0x0065` (RegisterSession)
  - `cip.service == 0x54` (Forward_Open, subject to the response bit being masked)
  - `udp.port == 2222` (implicit I/O)
- **Vendor tools**: Rockwell Studio 5000 / RSLinx, Network Analysis tools
- **nmap** with the `enip-info` NSE script for read-only identity discovery (use only on authorized networks)

Common issues:

| Symptom | Probable Causes |
| --- | --- |
| I/O connection timeout | RPI too aggressive, network congestion, cable fault, Connection Timeout Multiplier too low |
| Connection rejected on Forward_Open | Electronic keying mismatch, wrong assembly instance or size, exceeded connection limit on adapter |
| Multicast flooding | IGMP snooping disabled or missing querier |
| Duplicate IP address | Static/DHCP conflicts; ACD may detect and flag |
| Intermittent I/O faults | Duplex mismatch, bad cabling, ring reconfiguration events |

Behavior in these scenarios may vary by vendor implementation and firmware version.

### Comparison with Other Industrial Ethernet Protocols

| Feature | EtherNet/IP | PROFINET IO | Modbus TCP | EtherCAT |
| --- | --- | --- | --- | --- |
| Governing body | ODVA | PI (PROFIBUS & PROFINET International) | Modbus Organization | ETG |
| Application layer | CIP | PROFINET IO / DCP | Modbus | CoE, FoE, etc. |
| Standard stack | Standard TCP/UDP/IP | RT over Ethernet (IRT with special hardware) | TCP/IP | Ethernet frame processing on the fly |
| I/O model | Producer/consumer | Provider/consumer | Master/slave polling | Master/slave with on-the-fly processing |
| Typical determinism | Soft real-time (CIP Sync for tighter) | RT and IRT | Non-deterministic | Very high |
| Safety | CIP Safety | PROFIsafe | Not native | FSoE |

### Conclusion

EtherNet/IP combines the object-oriented CIP model with commodity Ethernet and TCP/UDP/IP, enabling a unified architecture across configuration, I/O control, safety, motion, and time synchronization. Its use of standard IT infrastructure eases integration and cost, but demands deliberate network design (switching, QoS, multicast management, segmentation) and, increasingly, adoption of CIP Security to meet modern cybersecurity expectations.

### Related Topics

- CIP object model deep dive: classes, instances, attributes, services
- CIP connection management: Forward_Open / Forward_Close / Unconnected_Send
- Assembly objects and I/O data mapping
- EDS (Electronic Data Sheet) files and device profiles
- Electronic keying and compatibility checking
- Requested Packet Interval (RPI) and Connection Timeout Multiplier tuning
- Multicast, IGMP snooping, and IGMP querier configuration
- Device Level Ring (DLR) and PRP redundancy
- CIP Safety, CIP Motion, CIP Sync, and CIP Security
- QoS and DSCP configuration for industrial networks
- Wireshark analysis of EtherNet/IP and CIP traffic
- Comparison of DeviceNet, ControlNet, and EtherNet/IP within the CIP family
- IEC 62443 network segmentation for EtherNet/IP architectures