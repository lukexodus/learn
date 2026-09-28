## Industrial network protocols (Profinet, Modbus, EtherNet/IP)


### Overview

Industrial network protocols provide the communication backbone connecting programmable logic controllers (PLCs), sensors, actuators, human-machine interfaces (HMIs), and supervisory systems on a factory floor. Unlike general-purpose IT networks, these protocols are engineered for deterministic timing, high reliability in electrically noisy environments, and long device lifecycles (often 15-20 years). The three protocols covered here—Modbus, EtherNet/IP, and Profinet—represent three successive generations of industrial connectivity design.

### Protocol Comparison Matrix

| Attribute | Modbus | EtherNet/IP | Profinet |
| --- | --- | --- | --- |
| Origin year | 1979 | 2001 | 2003 |
| Governing body | Modbus Organization | ODVA | PROFIBUS & PROFINET International (PI) |
| Physical layer | RS-232/RS-485 (RTU), TCP/IP (TCP) | Standard Ethernet | Standard Ethernet |
| OSI model position | Application layer | Application layer (CIP over TCP/UDP) | Application layer with optional real-time frame injection |
| Topology | Bus (RTU), Star (TCP) | Star, Ring (DLR) | Star, Ring, Line |
| Real-time class | None (polling only) | Soft real-time (CIP Sync/Time-critical) | Hard real-time (IRT) available |
| Typical cycle time | 10-100 ms | 1-10 ms | 1 ms (RT), 31.25 µs (IRT) |
| Max nodes | 247 (RTU addressing) | Practically unlimited (IP-based) | Practically unlimited (IP-based) |

### Modbus

**Key Points**

- Modbus is a request-response, master-slave (client-server) protocol originally developed by Modicon for PLC communication.
- [Confirmed] Modbus RTU uses a binary encoding over RS-485/RS-232 serial lines, while Modbus TCP encapsulates the same data model inside a TCP/IP packet on port 502.
- The data model is organized into four primary tables: Discrete Inputs, Coils, Input Registers, and Holding Registers.

#### Modbus Data Model



```
Coils            (1-bit, read/write)   -> function codes 01, 05, 15
Discrete Inputs  (1-bit, read-only)    -> function code 02
Input Registers  (16-bit, read-only)   -> function code 04
Holding Registers(16-bit, read/write)  -> function codes 03, 06, 16
```

Each table is addressed independently from 0 to 65535, and a single physical value (e.g., a temperature reading) is typically mapped to one or more contiguous registers, sometimes packed as a 32-bit float across two 16-bit registers.

#### Modbus RTU Frame Structure

| Field | Size | Description |
| --- | --- | --- |
| Slave Address | 1 byte | Target device ID (1-247) |
| Function Code | 1 byte | Operation to perform |
| Data | 0-252 bytes | Payload (registers, values) |
| CRC | 2 bytes | Cyclic redundancy check |

**Example**

A master reading 2 holding registers starting at address 0 from slave device 17:



```
Request:  11 03 00 00 00 02 C5 CB
|  |  |     |     |
|  |  |     |     CRC-16
|  |  |     Quantity of registers
|  |  Starting address
|  Function code (03 = Read Holding Registers)
          Slave address (0x11 = 17)
```

[Inference] In practice, Modbus's simplicity makes it a durable choice for point-to-point sensor integration and legacy retrofits, but its lack of native security (no authentication or encryption) means it is generally deployed only on isolated OT networks or behind an industrial firewall/gateway.

### EtherNet/IP

**Key Points**

- EtherNet/IP ("Industrial Protocol") layers the Common Industrial Protocol (CIP) over standard Ethernet, using TCP for explicit (configuration/diagnostic) messaging and UDP multicast for implicit (I/O) messaging.
- CIP is object-oriented: every device exposes its functionality as a collection of objects (Identity Object, Assembly Object, Connection Manager Object, etc.) with attributes, services, and behaviors.
- [Confirmed] Because CIP is shared across DeviceNet, ControlNet, and EtherNet/IP, a device's application-layer object model can, in principle, be reused across those physical media.

#### CIP Object Model (simplified)



```
Device
 ├── Identity Object       (vendor ID, product code, serial number)
 ├── Assembly Object       (aggregates I/O data into single package)
 ├── Connection Manager    (establishes/manages I/O connections)
 └── Vendor-Specific Objects (application-specific I/O, parameters)
```

#### Communication Modes

1. **Explicit Messaging (TCP, port 44818)**: Client-server, connection-oriented, used for configuration, diagnostics, and acyclic data exchange. Lower priority, non-time-critical.
2. **Implicit Messaging / I/O Messaging (UDP, port 2222)**: Producer-consumer model using multicast, pre-configured "connections" that stream cyclic I/O data with a Requested Packet Interval (RPI), typically 1-10 ms.

#### Device Level Ring (DLR)

EtherNet/IP commonly uses the Device Level Ring topology for network resilience:



```
                (svg_diagram)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260">
<text x="150" y="20" font-size="14" font-family="sans-serif" font-weight="bold">EtherNet/IP Device Level Ring (svg_diagram)</text>
<circle cx="200" cy="140" r="90" fill="none" stroke="#333" stroke-width="2" />
<circle cx="200" cy="50" r="18" fill="#4a90d9" />
<text x="200" y="55" font-size="10" text-anchor="middle" fill="white">Ring Sup.</text>
<circle cx="280" cy="90" r="18" fill="#7fbf7f" />
<text x="280" y="95" font-size="10" text-anchor="middle">PLC</text>
<circle cx="280" cy="190" r="18" fill="#7fbf7f" />
<text x="280" y="195" font-size="10" text-anchor="middle">I/O 1</text>
<circle cx="200" cy="230" r="18" fill="#7fbf7f" />
<text x="200" y="235" font-size="10" text-anchor="middle">I/O 2</text>
<circle cx="120" cy="190" r="18" fill="#7fbf7f" />
<text x="120" y="195" font-size="10" text-anchor="middle">I/O 3</text>
<circle cx="120" cy="90" r="18" fill="#7fbf7f" />
<text x="120" y="95" font-size="10" text-anchor="middle">Drive</text>
</svg>

One node acts as Ring Supervisor, sending beacon frames around the ring; if a break is detected, the supervisor reconfigures the ring into a linear topology within milliseconds, restoring communication without a network-wide reboot.

**Example**

A drive's Assembly Object might package speed reference, direction, and fault-reset into a single 4-byte output assembly and package actual speed, current, and fault code into a 6-byte input assembly, both exchanged cyclically over the same I/O connection at a fixed RPI.

### Profinet

**Key Points**

- Profinet is built directly on standard Ethernet frames (IEEE 802.3) and, unlike Modbus TCP and standard EtherNet/IP, defines a hard real-time channel that bypasses the normal TCP/IP stack for time-critical cyclic data.
- Profinet has two primary conformance/performance classes relevant here: **Profinet RT** (Real-Time) and **Profinet IRT** (Isochronous Real-Time).
- Device roles follow an IO-Controller / IO-Device / IO-Supervisor model, conceptually similar to master/slave but standardized around GSD (General Station Description) files for configuration.

#### Profinet Communication Channels

| Channel | Transport | Typical Use | Cycle Time |
| --- | --- | --- | --- |
| TCP/IP (Standard) | TCP/UDP | Parameterization, diagnostics, HTTP/SNMP | Non-cyclic |
| RT (Real-Time) | Raw Ethernet (Ethertype 0x8892) | Cyclic process data | ~1 ms |
| IRT (Isochronous RT) | Raw Ethernet with hardware time slicing | Motion control, synchronized axes | 31.25 µs - 1 ms |

[Confirmed] RT frames are prioritized using a dedicated EtherType and VLAN priority tagging (IEEE 802.1Q), allowing switches to forward them ahead of standard TCP/IP traffic without requiring specialized hardware. IRT, by contrast, requires Profinet-certified switches/ASICs that reserve fixed time slots synchronized to a common clock, guaranteeing jitter below 1 microsecond—necessary for coordinated multi-axis motion control.

#### Profinet Device Model



```
IO-Controller (e.g., PLC)
      │
      ├── cyclic RT/IRT data exchange
      │
IO-Device (e.g., remote I/O, drive)
      │
      └── configured via GSD file (XML-based device description)

IO-Supervisor (engineering/diagnostic tool, e.g., PLC programming software)
```

#### Startup Sequence (simplified)

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP (Discovery and Config Protocol) - identify device
    C->>D: Connect Request (establish Application Relationship)
    D-->>C: Connect Response
    C->>D: Parameterize (write configuration data)
    D-->>C: Parameter acknowledgment
    C->>D: Application Ready
    loop Cyclic Data Exchange
        C->>D: Output data (RT/IRT frame)
        D->>C: Input data (RT/IRT frame)
    end
```

**Example**

In an IRT-based multi-axis packaging machine, the IO-Controller and servo drives share a synchronized clock distributed via the Precision Transparent Clock Protocol (a Profinet-specific profile related to IEEE 1588 PTP), ensuring that position setpoints for six coordinated axes are applied at the same instant across the network, which is essential for cam-profile synchronization in applications like flying shears or rotary knife cutters.

### Selecting a Protocol: Decision Factors

- **Modbus**: [Inference] Appropriate for low-node-count, cost-sensitive, non-time-critical integrations (e.g., reading a single VFD's status or a bank of temperature sensors) where simplicity and broad legacy device support outweigh the lack of built-in security or determinism.
- **EtherNet/IP**: A reasonable fit when the automation stack is centered on Rockwell Automation/Allen-Bradley controllers, since CIP is native to that ecosystem, and where DLR-based ring resilience is desired without requiring IRT-level motion synchronization.
- **Profinet**: The typical choice for Siemens-centric architectures and for applications requiring isochronous motion control across many coordinated axes, since IRT provides sub-microsecond jitter guarantees that RT-only protocols cannot match.

[Unverified] Direct performance figures (exact cycle times, jitter numbers) vary by vendor implementation, network topology, switch hardware, and controller scan-cycle configuration; the figures above represent commonly cited nominal ranges rather than guaranteed values for any specific installation.

### Network Segmentation and Security Considerations

- All three protocols were originally designed for closed, trusted networks and generally lack strong native authentication or encryption at the application layer.
- Common mitigations include placing OT networks behind an industrial demilitarized zone (IDMZ), using protocol-aware firewalls/deep packet inspection for Modbus/CIP/Profinet traffic, and restricting engineering-station access via VLAN segmentation.
- [Confirmed] Standards such as IEC 62443 provide a zone-and-conduit framework commonly referenced when segmenting industrial networks running these protocols.

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) and clock synchronization in industrial networks
- IEC 61850 for substation automation communication
- OPC UA as a vendor-neutral, secure information-modeling layer above these fieldbus protocols
- Time-Sensitive Networking (TSN) as a converged Ethernet standard for future deterministic industrial communication
- Industrial firewall and IDS/IPS deployment for OT network security (IEC 62443 zones and conduits)
- PLC programming languages per IEC 61131-3 (Ladder Logic, Structured Text, Function Block Diagram)