## Modbus Protocol History and Architecture


### Overview

Modbus is an application-layer messaging protocol originally developed by Modicon (now part of Schneider Electric) in 1979 for communication with programmable logic controllers (PLCs). Despite its age, Modbus remains one of the most widely deployed industrial communication protocols in existence, owing to its deliberately simple, openly published design and its indifference to the underlying physical transport — a characteristic that allowed it to migrate from its original serial physical layer onto Ethernet/TCP-IP networks decades after its initial release without fundamentally altering its core messaging model. Modbus's architecture directly builds on serial physical-layer and framing concepts covered elsewhere in this curriculum (RS-232, RS-485, UART framing, and serial error checking), applying them within a request/response application-layer structure.

### Historical Context

**Key Points**

Modbus was created to standardize communication between Modicon's own PLCs and other industrial devices, at a time when most industrial communication used proprietary, vendor-specific protocols incompatible with equipment from other manufacturers. Modicon published the protocol specification openly rather than keeping it proprietary, which — combined with the protocol's intentional simplicity — led to widespread adoption across the industrial automation industry well beyond Modicon's own product lines. This openness is frequently credited as the primary reason Modbus achieved and has sustained such broad multi-vendor interoperability, in contrast to many contemporaneous protocols that remained tied to a single manufacturer's ecosystem. The protocol's governance was later transferred to the Modbus Organization, a vendor-independent body that maintains and publishes the current specifications.

### Master/Slave (Client/Server) Architecture

**Key Points**

Modbus employs a strict **master/slave** request/response model (increasingly referred to in current specification language as **client/server** to align with contemporary terminology, though "master/slave" remains common in field documentation and legacy literature):

- **Master (client)**: Initiates all communication by issuing a request; there is exactly one master on a given serial Modbus segment (Modbus TCP relaxes this to allow multiple clients, discussed further under the TCP variant).
- **Slave (server)**: Responds only when addressed by a master's request; a slave never initiates unsolicited communication on a classic Modbus serial network, meaning true "event-driven" reporting is not natively supported by the base protocol — polling by the master is the only mechanism for a slave's data to be retrieved.

This strict polling discipline is the direct reason application-layer flow control is largely unnecessary in Modbus (as covered under serial protocol error checking and flow control) — because the master always waits for a complete response before issuing the next request, buffer overrun from unsolicited traffic cannot occur.

### Illustration: Modbus Master/Slave Request-Response Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.masterbox { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 2; }
.arrow { stroke: #1a5fb4; stroke-width: 2; fill: none; marker-end: url(#arrow2); }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Modbus Master/Slave Polling (svg_diagram)</text>
<rect x="280" y="40" width="140" height="50" class="masterbox" />
<text x="295" y="70" class="lbl">Master (Client)</text>
<rect x="60" y="170" width="130" height="50" class="box" />
<text x="75" y="200" class="lbl">Slave 1 (Addr 1)</text>
<rect x="290" y="170" width="130" height="50" class="box" />
<text x="305" y="200" class="lbl">Slave 2 (Addr 2)</text>
<rect x="510" y="170" width="130" height="50" class="box" />
<text x="525" y="200" class="lbl">Slave 3 (Addr 3)</text>
<path d="M300,90 L150,170" class="arrow" />
<text x="180" y="130" class="lbl">Request</text>
<path d="M170,170 L320,90" class="arrow" />
<text x="330" y="130" class="lbl">Response</text>

<text x="30" y="250" class="lbl">Only one master; slaves respond only when directly polled by address</text>

</svg>

### Transport Independence: Serial and Ethernet Variants

**Key Points**

A defining architectural strength of Modbus is that its application-layer message structure — function codes, register addressing, data payload — remains largely identical regardless of the underlying transport, with only the framing/encapsulation layer differing:

- **Modbus RTU**: Binary encoding transmitted over RS-232 or RS-485 serial physical layers, using CRC-16 for error checking and inter-frame timing gaps (as covered under serial protocol error checking) for frame delimiting rather than explicit start/end delimiter bytes.
- **Modbus ASCII**: An older, human-readable variant encoding each byte as two ASCII hexadecimal characters, framed with explicit start (':') and end (CR/LF) delimiter characters, and using a simpler LRC (Longitudinal Redundancy Check) rather than CRC-16. Less bandwidth-efficient than RTU but historically valued for its ability to be read directly off a serial line analyzer or terminal without a decoding tool.
- **Modbus TCP**: Encapsulates the same core Modbus Protocol Data Unit (PDU) within a TCP/IP packet, replacing serial-specific framing (CRC/LRC, inter-frame timing) with a Modbus Application Protocol (MBAP) header carrying a transaction identifier, protocol identifier, length field, and unit identifier — since TCP itself already provides reliable, ordered, error-checked delivery, making serial-style CRC/LRC redundant at this layer.

This layered separation between the transport-specific framing and the transport-independent PDU is the specific architectural feature that allowed Modbus to extend onto Ethernet without redesigning its core data model.

### Protocol Data Unit (PDU) and Application Data Unit (ADU) Structure

**Key Points**

Modbus formally distinguishes between:

- **PDU (Protocol Data Unit)**: The transport-independent core message — a function code byte followed by function-specific data — identical whether ultimately carried over RTU, ASCII, or TCP.
- **ADU (Application Data Unit)**: The PDU wrapped with transport-specific addressing and error-checking fields:
  - Modbus RTU ADU = Slave Address + PDU + CRC-16
  - Modbus ASCII ADU = Start delimiter + Slave Address + PDU + LRC + End delimiters
  - Modbus TCP ADU = MBAP Header + PDU (no slave address field in the traditional sense; a Unit Identifier field within the MBAP header serves an analogous role, primarily used when a TCP gateway bridges to a downstream serial Modbus segment)

### Function Code Model

**Key Points**

Modbus organizes all read/write operations around a small set of standardized **function codes**, each associated with one of four canonical data table types (this data model is covered in greater depth as its own dedicated topic, and only summarized here for architectural context):

- **Coils**: Single-bit, read/write (e.g., function code 01 Read Coils, 05 Write Single Coil)
- **Discrete Inputs**: Single-bit, read-only (e.g., function code 02 Read Discrete Inputs)
- **Input Registers**: 16-bit, read-only (e.g., function code 04 Read Input Registers)
- **Holding Registers**: 16-bit, read/write (e.g., function code 03 Read Holding Registers, 06/16 Write Single/Multiple Registers)

This addressing model — four distinct data tables rather than a single unified memory space — reflects Modbus's origin in mapping directly onto a PLC's discrete internal memory organization (physical input/output bits and internal register storage) rather than an abstract general-purpose data model designed independently of PLC architecture.

### Exception Response Mechanism

**Key Points**

When a slave cannot fulfill a request (invalid function code, illegal data address, illegal data value, or a slave-side processing failure), it responds with an **exception response**: the same function code as the request but with the most significant bit set (function code + 0x80), followed by a single exception code byte identifying the specific failure reason. This allows the master to distinguish a normal response from an exception response purely by inspecting the function code's high bit, without needing to separately parse the full payload to detect an error condition.

### Addressing Constraints

**Key Points**

- **Serial Modbus (RTU/ASCII)**: Slave addresses range from 1–247 (address 0 is reserved as a broadcast address that all slaves accept but do not individually acknowledge), imposing a maximum of 247 addressable devices on a single logical Modbus segment — consistent with, though not identical to, the RS-485 physical-layer unit-load limits covered separately, since a Modbus segment's addressable device count and a bus segment's electrical unit-load capacity are governed by different constraints that both typically apply simultaneously.
- **Modbus TCP**: The Unit Identifier field nominally still uses the 0-255 range but is frequently unused (set to 0 or 255) for native Modbus TCP devices, becoming meaningful primarily when a gateway device bridges Modbus TCP requests onto a downstream Modbus RTU serial segment carrying multiple addressed slaves.

### Mermaid Diagram: Modbus PDU/ADU Layering Across Variants

```mermaid
flowchart TD
    A[Modbus PDU - Function Code + Data] --> B[Modbus RTU ADU]
    A --> C[Modbus ASCII ADU]
    A --> D[Modbus TCP ADU]
    B --> B1[Slave Address + PDU + CRC-16]
    C --> C1[Start Delim + Slave Addr + PDU + LRC + End Delim]
    D --> D1[MBAP Header + PDU - no CRC, TCP handles reliability]
    B1 --> E[RS-232/RS-485 Physical Layer]
    C1 --> E
    D1 --> F[TCP/IP over Ethernet]
```

**Related Topics**

- Modbus RTU Frame Structure and CRC Error Checking
- Modbus Data Model: Coils, Discrete Inputs, and Registers
- Modbus TCP and the MBAP Header
- Modbus Function Code Reference and Exception Handling
- RS-485 Multidrop Network Design
- Modbus Gateway and Protocol Bridging Architectures