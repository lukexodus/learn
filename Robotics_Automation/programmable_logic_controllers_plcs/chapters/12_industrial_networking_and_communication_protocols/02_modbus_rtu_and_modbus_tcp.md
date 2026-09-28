## Modbus RTU and Modbus TCP

### Overview

Modbus is an application-layer messaging protocol originally developed by Modicon in 1979, defining a request/response data exchange format independent of the underlying physical transport. Its simplicity, open (non-proprietary) specification, and broad multi-vendor support have made it one of the most widely implemented industrial communication protocols, existing in two principal variants relevant to PLC systems: Modbus RTU (serial) and Modbus TCP (Ethernet-based).

### Modbus Data Model

Regardless of transport variant, Modbus defines a common data model organizing device data into four addressable table types:

| Table Type | Access | Data Size | Typical Use |
| --- | --- | --- | --- |
| Coils | Read/Write | 1 bit | Discrete outputs (e.g., relay control) |
| Discrete Inputs | Read-only | 1 bit | Discrete inputs (e.g., switch/sensor status) |
| Input Registers | Read-only | 16 bits | Analog input values (e.g., sensor readings) |
| Holding Registers | Read/Write | 16 bits | Analog output values, configuration parameters |

Each table is addressed independently using its own numbering scheme, and register/coil addressing conventions (0-based vs. 1-based, and the historical 4xxxx/3xxxx/1xxxx/0xxxx reference numbering) vary between documentation styles — a frequent source of off-by-one addressing errors when integrating devices from different manufacturers or referencing older documentation.

### Common Modbus Function Codes

| Function Code | Name | Operation |
| --- | --- | --- |
| 01 | Read Coils | Read discrete output status |
| 02 | Read Discrete Inputs | Read discrete input status |
| 03 | Read Holding Registers | Read analog output/configuration values |
| 04 | Read Input Registers | Read analog input values |
| 05 | Write Single Coil | Write one discrete output |
| 06 | Write Single Register | Write one holding register |
| 15 | Write Multiple Coils | Write multiple discrete outputs |
| 16 | Write Multiple Registers | Write multiple holding registers |

### Modbus RTU (Serial Variant)

**Physical layer:** Modbus RTU operates over RS-485 (multi-drop) or RS-232 (point-to-point) serial connections, inheriting the electrical characteristics, distance limitations, and termination requirements of the chosen physical standard.

**Master/slave architecture:** Modbus RTU uses a strict master/slave (client/server) polling model — only the designated master initiates communication; slave devices respond only when addressed and never initiate unsolicited communication. On a shared RS-485 bus, this prevents multiple devices from transmitting simultaneously.

```mermaid
flowchart LR
    A[Modbus Master - PLC] -->|Poll: Slave Address 3, Function Code, Data| B[RS-485 Bus]
    B --> C[Slave 1 - Ignores]
    B --> D[Slave 2 - Ignores]
    B --> E[Slave 3 - Responds]
    E -->|Response Frame| A
```

**Message framing:** Modbus RTU uses a compact binary frame format with byte-level timing to delineate message boundaries:



```
[Slave Address][Function Code][Data][CRC-16 Error Check]
```

A silent interval of at least 3.5 character transmission times marks the boundary between messages, since RTU framing relies on this timing gap rather than explicit start/end delimiter characters — meaning excessive communication latency or jitter on a shared bus (e.g., from an overloaded network or misconfigured device) can cause frame misinterpretation.

**Error checking:** A 16-bit CRC (Cyclic Redundancy Check) is appended to each frame, allowing the receiver to detect transmission errors and discard corrupted frames rather than acting on invalid data.

**Addressing:** Each slave device on a bus is assigned a unique address (typically 1–247), configured via device DIP switches, rotary switches, or software configuration, which must be unique per device and known to the master's polling configuration.

### Modbus TCP (Ethernet Variant)

**Physical/transport layer:** Modbus TCP encapsulates the same fundamental Modbus data model and function codes within a standard TCP/IP packet, running over conventional Ethernet infrastructure rather than dedicated serial wiring.

**Message framing — MBAP header:** Modbus TCP replaces the RTU frame's slave address and CRC with a **Modbus Application Protocol (MBAP) header**, since Ethernet/TCP already provides framing and error detection at lower layers:



```
[Transaction Identifier][Protocol Identifier][Length][Unit Identifier][Function Code][Data]
```

- **Transaction identifier:** Allows a master to match responses to specific outstanding requests, supporting multiple simultaneous/pipelined transactions.
- **Unit identifier:** Serves a role analogous to the RTU slave address, primarily relevant when a Modbus TCP-to-RTU gateway bridges to a downstream serial sub-network with multiple RTU slaves.

```mermaid
flowchart LR
    A[Modbus Master - PLC/SCADA] -->|TCP/IP Port 502| B[Ethernet Network]
    B --> C[Modbus TCP Slave Device 1]
    B --> D[Modbus TCP Slave Device 2]
    B --> E[Modbus TCP to RTU Gateway]
    E -->|RS-485| F[Legacy RTU Slave Devices]
```

**Port and addressing:** Modbus TCP conventionally uses **TCP port 502**, and devices are addressed by standard IP address rather than a serial bus address, leveraging existing Ethernet/IP network infrastructure and addressing schemes.

**Multiple simultaneous connections:** Unlike RTU's strict single-master polling model, Modbus TCP's use of standard TCP connections allows a slave device to potentially maintain multiple simultaneous client connections (e.g., a PLC and a separate SCADA/HMI system both polling the same device), subject to the specific device's connection limit.

### Modbus RTU vs. Modbus TCP Comparison

| Aspect | Modbus RTU | Modbus TCP |
| --- | --- | --- |
| Physical layer | RS-485 or RS-232 | Ethernet |
| Framing | Binary, timing-based silent interval | MBAP header, TCP-delimited |
| Error checking | CRC-16 | Relies on underlying TCP/Ethernet error detection |
| Addressing | Slave address (1-247) | IP address + unit identifier |
| Max devices per network | Typically 247 (RS-485 electrical limit often lower, ~32 per segment without repeaters) | Limited by IP addressing/network design, not the protocol itself |
| Typical speed | Limited by serial baud rate | Limited by Ethernet speed, generally much faster |
| Cabling | Dedicated serial wiring | Standard Ethernet infrastructure, potentially shared with other traffic |

### Modbus TCP-to-RTU Gateways

A common integration pattern bridges legacy Modbus RTU field devices onto a modern Ethernet-based control architecture using a protocol gateway that receives Modbus TCP requests from a PLC/SCADA master and re-transmits them as Modbus RTU on a downstream serial bus, translating the unit identifier field to the appropriate RTU slave address. This allows continued use of existing RTU instrumentation while consolidating the primary network backbone onto Ethernet.

### Example PLC Read Request Pattern (Conceptual)



```
// Pseudocode: reading holding registers from a Modbus slave device
ModbusRead(
    TargetAddress := "192.168.1.50",  // or serial slave address for RTU
    FunctionCode := 3,                 // Read Holding Registers
    StartAddress := 40001,             // Device-specific register address
    Quantity := 2,                     // Number of 16-bit registers to read
    Result => TempSensorRawValue
);
```

### Common Data Type Handling: Multi-Register Values

Because a single Modbus register holds only 16 bits, values requiring greater precision or range (32-bit integers, IEEE 754 floating-point) are transmitted across two consecutive registers, with the combination order defined by:

- **Byte order (endianness):** Big-endian vs. little-endian byte arrangement within each 16-bit register.
- **Word order:** Whether the high-order or low-order 16-bit word is transmitted first among the two registers.

[Inference] Because Modbus itself does not standardize a single byte/word order convention for multi-register values, and different manufacturers have historically implemented different conventions, the specific device's register map documentation must be consulted to correctly reassemble a 32-bit value — assuming a default ordering without verification is a common source of erroneous readings (such as values that appear as very large numbers or garbage until reassembled with the correct order).

```mermaid
flowchart TD
    A[32-bit Float Value] --> B[Register N: High Word or Low Word?]
    A --> C[Register N+1: Remaining Word]
    B --> D[Byte Order Within Each Register: Big or Little Endian?]
    C --> D
    D --> E[Correct Reassembly Requires Device-Specific Documentation]
```

### Common Integration Pitfalls

- **Off-by-one addressing errors:** Confusion between 0-based protocol-level addressing and 1-based documentation/reference numbering conventions (e.g., holding register "40001" in documentation typically corresponds to protocol address 0).
- **Incorrect multi-register byte/word order assumptions:** As noted above, a frequent source of nonsensical analog values.
- **RTU bus timing violations:** Excessive polling frequency, long cable runs, or a master timeout set too short for the slowest-responding slave device on a shared RTU bus.
- **Modbus TCP port/firewall blocking:** Network security appliances blocking TCP port 502 between the PLC/SCADA master and target devices, particularly across VLAN or firewall boundaries in segmented industrial networks.
- **Exceeding a device's function code or register-count-per-request support:** Not all Modbus slave devices support every standard function code, or may limit the maximum number of registers readable in a single request, requiring the master to split larger reads into multiple requests.

**Related Topics:**

- Serial Communication Using RS-232 and RS-485
- Industrial Ethernet Protocols (Ethernet/IP, Profinet)
- Protocol Gateways and Media Converters
- IEEE 754 Floating-Point Representation in Industrial Data
- SCADA/HMI Integration and Multi-Master Polling Considerations
- Industrial Network Segmentation and Firewall Configuration