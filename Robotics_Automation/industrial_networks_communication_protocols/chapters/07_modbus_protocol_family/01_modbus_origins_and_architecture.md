## Modbus Origins and Architecture


### Introduction

Modbus is an application-layer messaging protocol that provides client/server (historically master/slave) communication between devices connected on different types of buses or networks. It was published in 1979 by Modicon (now part of Schneider Electric) for use with its programmable logic controllers (PLCs). Because the specification is openly published, royalty-free, simple to implement, and easy to maintain, Modbus became one of the most widely deployed de facto standards in industrial automation, building automation, energy metering, and remote telemetry. It is maintained today by the Modbus Organization, and Modbus TCP is also standardized as part of IEC 61158 / IEC 61784 (CPF 15) and the serial line variant is referenced in Chinese standard GB/T 19582.

**Key Points**

- Originated in 1979 at Modicon as a way for PLCs to communicate with each other and with programming or supervisory devices.
- Sits at Layer 7 (application) of the OSI model; it defines a Protocol Data Unit (PDU) that is independent of the underlying transport.
- Uses a simple request/response transaction model: a client sends a request; the addressed server returns a response or an exception.
- Data model is built around four primary tables: coils, discrete inputs, input registers, and holding registers.
- Multiple transport mappings exist: serial (RTU and ASCII), TCP/IP, and others (UDP, Modbus Plus historically, and Modbus over TLS).
- Open, royalty-free, and simple, but has no built-in security, no native data typing, and limited diagnostics.

### Historical Origins

#### The Problem Modbus Solved

In the late 1970s, industrial controllers were proprietary islands. Modicon's 084 PLC (1969) and later models such as the 184 and 384 needed a common way to exchange register data with programming panels, operator terminals, and other controllers. Wiring each signal individually with analog or discrete connections was expensive, and each vendor's serial protocol was different.

#### Timeline

| Year | Milestone |
| --- | --- |
| 1968–1969 | Modicon (Modular Digital Controller) introduces the first PLC, the Modicon 084 |
| 1979 | Modbus protocol released by Modicon, initially over serial links (RS-232/RS-422/RS-485 style multidrop) |
| 1980s | Widespread adoption alongside Modicon 984/584 PLCs; third-party vendors implement Modbus for compatibility |
| 1996–1999 | Modbus TCP/IP developed by Schneider Electric to carry Modbus over Ethernet; registered port TCP 502 |
| 2004 | Schneider Electric transfers rights to the Modbus Organization (Modbus-IDA), which manages the open specification |
| 2007 | Modbus TCP becomes part of the IEC 61158 / 61784 fieldbus standards family |
| 2010s–present | Continued use in IIoT gateways, SCADA, energy, and building automation; Modbus/TCP Security (TLS) specification published |

Timeline dates for the TCP development period are approximate and vary by source.

#### Design Philosophy

The original design goals explain many of its characteristics:

- **Simplicity:** The frame is small and easy to parse on 8-bit microcontrollers.
- **Universality:** The protocol says nothing about what a register means; the meaning is defined by the device's register map.
- **Determinism through polling:** One master controls the bus, so there are no collisions on a serial multidrop line.
- **Openness:** Published specifications with no licensing fees encouraged broad adoption.

### Architectural Overview

Modbus is defined as a layered set of concepts. The core specification (the Modbus Application Protocol Specification, V1.1b3) defines the PDU and data model; separate documents define transport mappings.

```mermaid
flowchart TD
    APP["Application: Modbus Application Protocol (PDU: Function Code + Data)"]
    APP --> SER["Serial Line Mapping (adds Address + CRC/LRC = ADU)"]
    APP --> TCP["Modbus TCP Mapping (adds MBAP header = ADU)"]
    SER --> RTU["RTU Mode (binary, CRC-16)"]
    SER --> ASC["ASCII Mode (hex chars, LRC)"]
    RTU --> PHY1["RS-485 / RS-232 / RS-422"]
    ASC --> PHY1
    TCP --> IP["TCP/IP Stack (port 502)"]
    IP --> ETH["Ethernet / Wi-Fi / other IP media"]
```

#### Key Concepts

- **PDU (Protocol Data Unit):** The transport-independent core of a message: a one-byte function code followed by function-specific data.
- **ADU (Application Data Unit):** The PDU plus transport-specific fields (address and error check on serial; MBAP header on TCP).
- **Client/Server model:** The client initiates transactions; the server responds. Older documentation uses master/slave terminology, and the Modbus Organization now recommends client/server.

$$\text{ADU} = \text{Addressing/Header} + \text{PDU} + \text{Error Check (serial only)}$$

### Communication Model

#### Transaction Flow

A Modbus transaction has four steps:

1. The client builds a request (function code and data) and sends it to a server.
2. The server receives the request, validates it, and performs the action (read or write data).
3. The server returns a normal response containing the requested data or a confirmation.
4. If the request cannot be processed, the server returns an **exception response**.

```plaintext
Client                                   Server
|------- Request (FC + data) ---------->|
|                                       | processes request
|<------ Response (FC + data) ----------|
|                                       |
|------- Request (invalid) ------------>|
|<------ Exception (FC | 0x80, code) ----|
```

#### Serial Line Topology

On serial lines there is a single client and up to 247 servers on one multidrop segment.

- **Addresses:** 1–247 are valid unicast server addresses; address 0 is reserved for broadcast (no response is returned); 248–255 are reserved.
- **Broadcast:** Only write functions are meaningful in broadcast, and servers do not reply.
- **Physical layer:** RS-485 two-wire is the most common (up to 32 unit loads per segment under classic drivers, more with low-load transceivers), with RS-232 for point-to-point and RS-422 for four-wire.
- **Typical speeds:** 9600, 19200, 38400, 57600, and 115200 bit/s, with 19200 being the mandatory default in the serial specification.

#### TCP Topology

On Modbus TCP, any device may act as a client, a server, or both, and multiple simultaneous client connections to one server are possible (server-dependent). The standard TCP port is **502**. Unit Identifier in the MBAP header supports gateways that forward requests to serial servers behind an Ethernet-to-serial bridge.

### Data Model

Modbus defines four primary tables. Their meaning is application-defined; the protocol only specifies type, size, and access.

| Primary Table | Object Type | Access | Size | Typical Use |
| --- | --- | --- | --- | --- |
| Discrete Inputs | Single bit | Read-only | 1 bit | Digital field inputs (switches, sensors) |
| Coils | Single bit | Read/Write | 1 bit | Digital outputs (relays, solenoids) |
| Input Registers | 16-bit word | Read-only | 16 bits | Analog inputs, measurements |
| Holding Registers | 16-bit word | Read/Write | 16 bits | Setpoints, configuration, process values |

#### Addressing Conventions

Two numbering conventions cause frequent confusion:

- **PDU (protocol) addressing** is zero-based: the first coil is address 0x0000.
- **Legacy "reference" numbering** is one-based and prefixed by table:

| Table | Reference Range (5-digit) | PDU Address Range |
| --- | --- | --- |
| Coils | 00001–09999 | 0x0000–0x270E |
| Discrete Inputs | 10001–19999 | 0x0000–0x270E |
| Input Registers | 30001–39999 | 0x0000–0x270E |
| Holding Registers | 40001–49999 | 0x0000–0x270E |

**Example**

Holding register 40108 is transmitted in the PDU as address 107 (0x006B).

$$\text{PDU address} = \text{Reference number} - 40001 - (\text{offset if 6-digit numbering used})$$

For 6-digit numbering (e.g., 400001), the offset changes accordingly. Vendors document addresses differently, so the device manual must be checked.

#### Multi-Register Data Types

Because a register is only 16 bits, larger types span consecutive registers, and no standard defines their ordering.

| Data Type | Registers | Notes |
| --- | --- | --- |
| 16-bit signed/unsigned integer | 1 | Big-endian within the register (most significant byte first on the wire) |
| 32-bit integer or IEEE 754 float | 2 | Word order varies by vendor (AB CD, CD AB, etc.) |
| 64-bit values | 4 | Word order varies |
| ASCII strings | N | Usually two characters per register |

Byte order within a register is big-endian on the wire; word order across registers is device-specific.

**Example: Decoding a 32-bit float**

Two registers read: `0x41C8` and `0x0000` (big-endian word order, "AB CD").

$$\text{Value} = \text{IEEE754}(0x41C80000) = 25.0$$

If the device used swapped word order, the same bytes read as `0x0000 0x41C8` would yield a completely different number, so the byte/word order must be confirmed.

### Protocol Data Unit and Function Codes

The PDU is:

```plaintext
+---------------+----------------------------+
| Function Code | Data (variable, max 252 B) |
|    1 byte     |                            |
+---------------+----------------------------+
```

The maximum PDU size is 253 bytes (inherited from the RS-485 ADU limit of 256 bytes: 1 address + 253 PDU + 2 CRC).

#### Function Code Categories

| Category | Description |
| --- | --- |
| Public | Well-defined, validated, documented, unique codes (1–64, 73–99, 111–127) |
| User-defined | Vendor-specific codes (65–72 and 100–110) |
| Reserved | Used by some companies for legacy products; not available for public use |

#### Common Public Function Codes

| Code (Dec) | Hex | Name | Table |
| --- | --- | --- | --- |
| 01 | 0x01 | Read Coils | Coils |
| 02 | 0x02 | Read Discrete Inputs | Discrete Inputs |
| 03 | 0x03 | Read Holding Registers | Holding Registers |
| 04 | 0x04 | Read Input Registers | Input Registers |
| 05 | 0x05 | Write Single Coil | Coils |
| 06 | 0x06 | Write Single Register | Holding Registers |
| 15 | 0x0F | Write Multiple Coils | Coils |
| 16 | 0x10 | Write Multiple Registers | Holding Registers |
| 22 | 0x16 | Mask Write Register | Holding Registers |
| 23 | 0x17 | Read/Write Multiple Registers | Holding Registers |
| 08 | 0x08 | Diagnostics (serial only) | n/a |
| 43/14 | 0x2B/0x0E | Read Device Identification | n/a |

Typical quantity limits per request: up to 125 registers for FC 03/04, up to 2000 coils/inputs for FC 01/02, up to 123 registers for FC 16, and up to 1968 coils for FC 15.

#### Exception Responses

If a server cannot fulfill a request, it returns the original function code with the high bit set (function code + 0x80), followed by an exception code.

| Code | Name | Meaning |
| --- | --- | --- |
| 01 | Illegal Function | Function code not supported |
| 02 | Illegal Data Address | Address not valid for the device |
| 03 | Illegal Data Value | Value or quantity out of allowed range |
| 04 | Server Device Failure | Unrecoverable error while executing |
| 05 | Acknowledge | Long-duration command accepted; processing continues |
| 06 | Server Device Busy | Server is busy; retry later |
| 08 | Memory Parity Error | Extended file area parity error |
| 0A | Gateway Path Unavailable | Gateway misconfigured or overloaded |
| 0B | Gateway Target Device Failed to Respond | No response from target behind gateway |

### Message Examples

#### Read Holding Registers (FC 03)

Read 2 registers starting at PDU address 107 (0x006B) from server address 17.

**Request (Modbus RTU)**

```plaintext
Addr  FC   StartHi StartLo QtyHi QtyLo  CRC-Lo CRC-Hi
0x11  0x03  0x00    0x6B    0x00  0x02   (CRC-16, 2 bytes)
```

**Response (Modbus RTU)**

```plaintext
Addr  FC   ByteCount  Reg1Hi Reg1Lo Reg2Hi Reg2Lo  CRC
0x11  0x03  0x04       0x02   0x2B   0x00   0x64    (CRC-16)
```

Interpretation: register 108 = 0x022B = 555; register 109 = 0x0064 = 100.

#### Write Single Coil (FC 05)

Turn coil 172 (PDU address 0x00AC) ON on server 17. ON is encoded as 0xFF00 and OFF as 0x0000.

```plaintext
Addr  FC   AddrHi AddrLo ValHi ValLo  CRC
0x11  0x05  0x00   0xAC   0xFF  0x00   (CRC-16)
```

The normal response echoes the request.

#### Exception Example

Reading an invalid address returns:

```plaintext
Addr  FC(+0x80)  ExceptionCode  CRC
0x11  0x83        0x02          (CRC-16)
```

FC 0x83 = FC 03 with error flag; code 0x02 = Illegal Data Address.

### Transport Mappings

#### Modbus RTU

RTU (Remote Terminal Unit) uses compact binary encoding and is the most common serial mode.

```plaintext
+---------+---------------+-----------------+------------+
| Address | Function Code | Data            | CRC-16     |
| 1 byte  | 1 byte        | 0 to 252 bytes  | 2 bytes    |
+---------+---------------+-----------------+------------+
```

- **Framing:** Frames are delimited by silent intervals of at least 3.5 character times between frames; a gap of more than 1.5 character times within a frame indicates a broken frame.
- **Character format:** 1 start bit, 8 data bits, parity (even by default, or none with 2 stop bits), 1 stop bit; 11 bits per character.
- **Error check:** CRC-16 with polynomial $x^{16} + x^{15} + x^{2} + 1$ (0xA001 reflected), initial value 0xFFFF, low byte transmitted first.

Character time and inter-frame delay:

$$t_{char} = \frac{11}{\text{baud rate}}, \qquad t_{3.5} = 3.5 \cdot t_{char}$$

At 19200 baud: $t_{char} \approx 573\ \mu s$ and $t_{3.5} \approx 2.0\ \text{ms}$. For baud rates above 19200, the specification recommends fixed values: 750 µs for the 1.5-character timeout and 1.75 ms for the 3.5-character inter-frame delay.

**Example: CRC-16 in Python**

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc  # transmit low byte first

frame = bytes([0x11, 0x03, 0x00, 0x6B, 0x00, 0x03])
crc = crc16_modbus(frame)
print(f"CRC = 0x{crc:04X}; wire bytes: {crc & 0xFF:02X} {crc >> 8:02X}")
```

#### Modbus ASCII

ASCII mode encodes each byte as two hexadecimal characters, delimited by a colon start and CR-LF end, with an LRC check.

```plaintext
+-------+---------+-----------+------+-----+-------+
| ':'   | Address | Function  | Data | LRC | CR LF |
| 1 chr | 2 chr   | 2 chr     | 2n   | 2   | 2     |
+-------+---------+-----------+------+-----+-------+
```

- Twice the bandwidth cost of RTU but human-readable, tolerant of long inter-character gaps (up to 1 second).
- LRC is the two's complement of the 8-bit sum of the message bytes (excluding start and end delimiters).

$$\text{LRC} = \left(-\sum_{i} b_i\right) \bmod 256$$

#### Modbus TCP

Modbus TCP wraps the PDU in the **MBAP header** (Modbus Application Protocol header) and relies on TCP for reliable delivery and error detection, so no CRC/LRC is used.

```plaintext
+---------------+-------------+--------+---------+---------------+------+
| Transaction ID| Protocol ID | Length | Unit ID | Function Code | Data |
| 2 bytes       | 2 bytes     | 2 B    | 1 byte  | 1 byte        | n    |
+---------------+-------------+--------+---------+---------------+------+
|<---------------- MBAP (7 bytes) ------------->|<------ PDU ----------->|
```

| Field | Description |
| --- | --- |
| Transaction Identifier | Chosen by the client; echoed by the server to match responses to requests (enables pipelining) |
| Protocol Identifier | Always 0x0000 for Modbus |
| Length | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | Identifies a remote server behind a gateway; commonly 0xFF or 0x00 for directly addressed TCP servers |

The maximum ADU on TCP is 260 bytes (7-byte MBAP + 253-byte PDU).

**Example: Modbus TCP Read Holding Registers**

```plaintext
Request:
00 01  00 00  00 06  11  03  00 6B  00 03
|      |      |     |   |    |      |
|      |      |     |   |    |      +-- Quantity = 3
|      |      |     |   |    +-- Start address = 107
|      |      |     |   +-- FC 03
|      |      |     +-- Unit ID 17
|      |      +-- Length = 6
|      +-- Protocol ID = 0
 +-- Transaction ID = 1
```

**Example: Python client using pymodbus (conceptual)**

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.1.10", port=502)
client.connect()
rr = client.read_holding_registers(address=107, count=3, slave=17)
if not rr.isError():
    print(rr.registers)
client.close()
```

Parameter names (for example `slave` versus `device_id`) differ between pymodbus versions, so check the installed version's documentation.

#### Other Mappings

- **Modbus over UDP:** Non-standard, occasionally used for low-overhead or broadcast scenarios.
- **Modbus RTU over TCP (encapsulated):** Serial RTU frames (including CRC) carried directly in a TCP stream; common in cheap serial gateways but not part of the official specification.
- **Modbus Plus:** Proprietary token-passing network (1 Mbit/s) from Modicon; legacy.
- **Modbus/TCP Security:** Wraps Modbus TCP in TLS (typically TCP port 802) with mutual authentication and role-based authorization extensions.

### Serial vs. TCP Comparison

| Feature | Modbus RTU | Modbus ASCII | Modbus TCP |
| --- | --- | --- | --- |
| Encoding | Binary | ASCII hex | Binary |
| Error check | CRC-16 | LRC | TCP checksum / Ethernet FCS |
| Addressing | Server address 1–247 | Server address 1–247 | IP address + Unit ID |
| Max devices | 247 per segment | 247 per segment | Limited by network/IP |
| Concurrency | Single outstanding request | Single outstanding request | Multiple clients and pipelined transactions |
| Typical speed | 9.6–115.2 kbit/s | 9.6–38.4 kbit/s | 10/100/1000 Mbit/s |
| Efficiency | High | Lower (about half) | High (with 7-byte header) |
| Broadcast | Yes (address 0) | Yes (address 0) | Not natively |

### Client/Server Timing

On serial lines, the client should apply a **response timeout** (commonly 100 ms to several seconds depending on device and baud rate) and a limited number of retries. A **turnaround delay** (typically 100–200 ms) is used after a broadcast before sending the next request.

Approximate serial transaction time for a request of $N_{req}$ bytes and a response of $N_{resp}$ bytes:

$$T_{transaction} \approx \frac{(N_{req} + N_{resp}) \cdot 11}{\text{baud}} + 2 \cdot t_{3.5} + t_{server}$$

where $t_{server}$ is the server's processing time.

**Example**

Reading 10 holding registers at 19200 baud: the request is 8 bytes and the response is 25 bytes (1 + 1 + 1 + 20 + 2).

$$T \approx \frac{33 \cdot 11}{19200} \approx 18.9\ \text{ms} + 2(2.0\ \text{ms}) + t_{server} \approx 22.9\ \text{ms} + t_{server}$$

Polling 30 such servers sequentially takes on the order of 0.7 s plus server processing, illustrating why serial Modbus scan times grow linearly with device count.

### Gateways and Network Architectures

A typical brownfield architecture connects a SCADA/PLC client over Ethernet to serial servers through a Modbus TCP-to-RTU gateway.

```mermaid
flowchart LR
    SCADA["SCADA / HMI (Modbus TCP Client)"] --- SW["Ethernet Switch"]
    PLC["PLC (Client and Server)"] --- SW
    SW --- GW["Modbus TCP to RTU Gateway"]
    GW --- B1["RS-485 Bus"]
    B1 --- S1["Meter (Addr 1)"]
    B1 --- S2["Drive (Addr 2)"]
    B1 --- S3["Sensor (Addr 3)"]
```

The gateway maps the Unit ID in the MBAP header to the serial server address, forwards the PDU, appends the CRC, and returns the response. Serial-side single-request behavior means the gateway typically serializes requests from multiple TCP clients.

### Strengths and Limitations

**Strengths**

- Simple, small footprint; runs on inexpensive microcontrollers.
- Universal support across PLCs, drives, meters, sensors, and SCADA software.
- Open specification with no licensing costs.
- Easy to troubleshoot with protocol analyzers and simulators.

**Limitations**

- No built-in security (no authentication, encryption, or integrity beyond error checking) in the base protocol.
- No standardized data typing, engineering units, or device description; register maps must be documented per device.
- Polling-only model with no native report-by-exception or timestamps (unsolicited data is not supported).
- Limited object size (16-bit registers) and payload (253-byte PDU).
- Limited diagnostics and device discovery.
- Scalability constraints on serial multidrop networks.

### Security Considerations

Because the base protocol lacks authentication and encryption, any device with network access to a Modbus server can typically read or write its data. Recommended mitigations:

- Segment Modbus networks and apply firewall rules restricting TCP 502 to known clients (IEC 62443 zones and conduits).
- Use industrial firewalls or deep-packet inspection that can filter by function code (for example, blocking write functions from untrusted sources).
- Use Modbus/TCP Security (TLS) where devices support it, or tunnel over VPN.
- Disable unused write capabilities and enable device-level write protection.
- Monitor traffic for anomalies such as unexpected function codes or scanning behavior.

### Practical Design Guidelines

1. **Document register maps** with address, type, scale, units, byte/word order, and access mode.
2. **Confirm addressing base** (0-based vs 1-based) with a single test read before scaling up.
3. **Group contiguous registers** in a single request to reduce overhead.
4. **Choose polling rates** to match the process; avoid polling static configuration registers frequently.
5. **Apply timeouts and retries** deliberately; too-short timeouts cause false failures.
6. **Follow RS-485 best practices:** twisted-pair shielded cable, 120 Ω termination at both ends of the trunk, bias resistors at one point, daisy-chain topology, and common reference grounding.
7. **Limit bus loading:** Keep devices per segment within transceiver unit-load limits and use repeaters when necessary.
8. **Test with simulators** (for example, Modbus Poll/Slave utilities, diagslave, or pymodbus simulators) before field deployment.

### Common Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No response (serial) | Wrong baud/parity, wrong address, swapped A/B lines | Verify settings, swap A/B, check termination |
| CRC errors | Noise, incorrect termination, mismatched framing | Improve shielding, check terminators and grounding |
| Exception 02 | Address out of range or off-by-one addressing | Check the register map and base offset |
| Exception 03 | Bad quantity or value | Reduce quantity, verify value range |
| Garbage float values | Wrong word order or data type | Try alternate word/byte swaps |
| Intermittent timeouts on TCP | Gateway overload, connection limit reached | Reduce polling, check the maximum connection count |
| Gateway exception 0B | Downstream serial device not responding | Check the serial side wiring and address |

**Conclusion**

Modbus originated in 1979 as a minimalist master/slave messaging protocol for Modicon PLCs and grew into a universal industrial lingua franca through its openness and simplicity. Its architecture separates a transport-independent PDU (function code plus data) from transport-specific framing (RTU, ASCII, TCP), and organizes device data into four simple tables of bits and 16-bit registers. This design makes it easy to implement and integrate, but leaves data semantics, security, and diagnostics to the implementer and the surrounding network architecture. Specific parameters such as timeouts, register ordering, and connection limits vary by device and vendor, so device documentation should always take precedence.

**Related Topics**

- Modbus RTU Framing, CRC, and Timing
- Modbus ASCII and LRC Calculation
- Modbus TCP and the MBAP Header
- Modbus Function Codes and Exception Handling
- Modbus Register Mapping and Data Encoding
- RS-485 Physical Layer Design and Termination
- Modbus Gateways and Serial-to-Ethernet Conversion
- Modbus/TCP Security (TLS)
- Modbus Diagnostics and Protocol Analyzers
- Modbus Plus and Legacy Variants
- Integrating Modbus with OPC UA and MQTT