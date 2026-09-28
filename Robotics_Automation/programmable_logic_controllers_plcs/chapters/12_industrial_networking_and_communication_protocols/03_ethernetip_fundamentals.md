## EtherNet/IP Fundamentals

### Overview

EtherNet/IP ("Industrial Protocol") is an industrial Ethernet communication protocol built on the **Common Industrial Protocol (CIP)** application layer, running over standard Ethernet, TCP/IP, and UDP/IP infrastructure. Developed and promoted primarily by Rockwell Automation and managed by ODVA (Open DeviceNet Vendors Association), EtherNet/IP is widely used in Allen-Bradley/Rockwell-centric control architectures and supported broadly across many other vendors' PLCs, drives, and I/O devices.

### Relationship to CIP

EtherNet/IP is fundamentally an implementation of CIP over Ethernet — the same object-oriented application layer protocol also underlies DeviceNet (over CAN) and ControlNet (over a dedicated proprietary physical medium). This shared CIP foundation means devices designed with CIP-based objects, services, and data structures can, in principle, be accessed consistently regardless of which physical network carries the CIP traffic.

```mermaid
flowchart TD
    A[Common Industrial Protocol - CIP] --> B[EtherNet/IP - over Ethernet/TCP/UDP]
    A --> C[DeviceNet - over CAN]
    A --> D[ControlNet - over dedicated physical medium]
```

### CIP Object Model

CIP organizes device functionality and data into a structured object model:

- **Objects:** Represent a specific abstraction of device functionality (e.g., an Assembly Object, Identity Object, or a vendor-specific application object).
- **Instances:** A specific occurrence of an object class within a device (a device may have multiple instances of the same object type).
- **Attributes:** Data values associated with an object instance (e.g., a device's serial number attribute within its Identity Object).
- **Services:** Actions that can be performed on an object or attribute (e.g., Get_Attribute_Single, Set_Attribute_Single).

This object-oriented structure allows EtherNet/IP messaging to reference specific, well-defined data points on a device using a consistent addressing scheme (Class/Instance/Attribute) rather than an arbitrary register map, distinguishing it conceptually from Modbus's flat register-table model.

### Two Communication Types: Implicit and Explicit Messaging

**Implicit (I/O) messaging:** Cyclic, connection-based data exchange used for real-time control data — analogous to a continuously updating I/O table exchanged between a PLC and a device (drive, remote I/O rack, sensor) at a configured Requested Packet Interval (RPI). Implicit messaging typically uses UDP for its lower overhead, since the cyclic nature of the data means an occasionally dropped update is generally less consequential than the added latency of TCP's guaranteed delivery and retransmission mechanism.

**Explicit messaging:** Request/response, non-cyclic communication used for configuration, diagnostics, and non-time-critical data access — analogous to a query/response transaction rather than a continuous stream. Explicit messaging uses TCP, since guaranteed, ordered delivery is more important than minimal latency for this type of transaction.

```mermaid
flowchart LR
    A[PLC] -->|Implicit I/O Messaging - UDP, Cyclic| B[VFD / Remote I/O / Smart Device]
    A -->|Explicit Messaging - TCP, Request/Response| B
    B -->|Cyclic I/O Data Update| A
    B -->|Configuration/Diagnostic Response| A
```

### The Assembly Object and I/O Data Exchange

For implicit I/O messaging, most EtherNet/IP devices implement an **Assembly Object** that packages multiple individual data points into a single, contiguous block exchanged each communication cycle — for example, a VFD's output assembly might combine a control word and speed reference into one data block sent from PLC to drive, while its input assembly combines a status word and actual speed feedback into one block sent from drive to PLC.

```mermaid
flowchart TD
    A[PLC Output Data] --> B[Assembly Object: Control Word + Speed Reference]
    B -->|Single Cyclic Packet| C[VFD]
    C --> D[Assembly Object: Status Word + Actual Speed]
    D -->|Single Cyclic Packet| A
```

This packaging reduces network overhead compared to exchanging each data point as a separate transaction, at the cost of requiring the assembly's internal structure (which bit/byte represents which value) to be correctly matched between the PLC configuration and the connected device — typically defined by the device's Electronic Data Sheet (EDS) file.

### Electronic Data Sheet (EDS) Files

An EDS file is a standardized text-based device description file, provided by the device manufacturer, describing a device's supported CIP objects, available assemblies, configurable parameters, and default communication settings. PLC programming/configuration software imports the EDS file to auto-populate device configuration and correctly interpret the device's I/O data structure, reducing manual configuration effort and the risk of assembly-structure mismatches.

### Physical and Network Layer

EtherNet/IP runs over standard, unmodified Ethernet hardware (switches, cabling, NICs) at the physical and data-link layers, meaning conventional commercial or industrial-hardened Ethernet infrastructure can carry EtherNet/IP traffic — though industrial-rated switches and cabling are generally preferred in harsh environments for durability, and managed switches supporting features like IGMP snooping are commonly recommended where significant multicast implicit messaging traffic is present.

**Network topologies:** Star (via switches), linear/daisy-chain (where supported by devices with embedded switch ports), and ring topologies (using Device Level Ring — DLR — for network resiliency) are all commonly deployed, with topology choice driven by wiring practicality, required resiliency, and device capability.

```mermaid
flowchart LR
    A[PLC] --- B[Managed Switch]
    B --- C[VFD 1]
    B --- D[VFD 2]
    B --- E[Remote I/O Rack]
    B --- F[HMI]
```

### Device Level Ring (DLR)

DLR is an EtherNet/IP-specific network resiliency topology in which devices supporting embedded DLR functionality are connected in a physical ring; one device acts as a "ring supervisor," and if a break occurs anywhere in the ring, the supervisor detects the fault and reconfigures traffic flow around the remaining path, typically achieving fast recovery times suited to control applications where an extended network outage would disrupt production. [Inference] Actual DLR recovery time depends on the number of nodes, specific device implementations, and network conditions, so vendor-published typical recovery times should be verified against the specific devices and topology in a given installation rather than assumed as a universal figure.

### PLC Configuration Workflow (Typical)

```mermaid
flowchart TD
    A[Obtain Device EDS File from Manufacturer] --> B[Import EDS into PLC Programming Software]
    B --> C[Add Device to I/O Configuration Tree]
    C --> D[Configure IP Address / Device Identity]
    D --> E[Select or Configure Assembly Instances for I/O Data]
    E --> F[Set Requested Packet Interval - RPI]
    F --> G[Download Configuration to PLC]
    G --> H[Verify Connection Status and I/O Data Exchange]
```

**Requested Packet Interval (RPI):** Defines how frequently implicit I/O data is exchanged between the PLC and device (e.g., every 10ms, 50ms). Setting the RPI appropriately balances network bandwidth/loading against the responsiveness required by the application — an unnecessarily fast RPI for a slowly-changing process value consumes network capacity without functional benefit, while too slow an RPI can introduce unacceptable control loop latency for dynamic applications.

**Connection status monitoring:** PLC programming environments typically display per-device connection status (e.g., "Running," "Faulted," "Not Connected") derived from the underlying implicit messaging connection health, which PLC logic can reference to detect and respond to communication loss with a specific device.

### EtherNet/IP vs. Other Industrial Ethernet Protocols

| Aspect | EtherNet/IP | Profinet | Modbus TCP |
| --- | --- | --- | --- |
| Application layer | CIP | PROFIBUS-derived application layer | Modbus data model |
| Primary vendor association | Rockwell/ODVA | Siemens/PI (PROFIBUS & PROFINET International) | Vendor-neutral, originally Modicon |
| Device description file | EDS | GSD/GSDML | None standardized (register map documentation) |
| Real-time I/O transport | UDP-based implicit messaging | Can support RT and IRT (Isochronous Real-Time) for motion-grade timing | TCP-based polling |
| Object/data model | Object-oriented (CIP) | Slot/subslot-based device model | Flat register table |

### Common Integration Considerations

- **IP address planning:** As with any Ethernet-based industrial network, careful static IP address assignment (or, less commonly in control-critical applications, DHCP with reservations) and subnet planning are necessary, particularly as device counts grow.
- **Network segmentation:** Separating control-network EtherNet/IP traffic from general plant IT/business network traffic (via VLANs, separate physical infrastructure, or industrial firewalls) is widely recommended to protect control system determinism and security from unrelated network activity.
- **Bandwidth planning for implicit messaging:** Aggregate bandwidth consumed by multiple devices' cyclic I/O data, particularly with many devices at fast RPI settings, should be considered during network design, especially on shared/non-dedicated switch infrastructure.
- **EDS file version matching:** Using an outdated or incorrect EDS file version relative to a device's actual firmware can cause assembly structure mismatches or missing configuration parameters in the PLC programming environment.

**Related Topics:**

- Modbus RTU and Modbus TCP
- Industrial Ethernet Network Design and Segmentation
- Common Industrial Protocol (CIP) Object Model in Depth
- Integrating Variable Frequency Drives with PLCs
- Device Level Ring (DLR) and Network Resiliency Topologies
- Industrial Cybersecurity: OT/IT Network Segmentation