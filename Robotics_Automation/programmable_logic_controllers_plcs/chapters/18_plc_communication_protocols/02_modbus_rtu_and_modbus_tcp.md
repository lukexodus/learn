## Modbus RTU and Modbus TCP


Modbus is an application-layer messaging protocol, published by Modicon in 1979, that defines a simple request/response (client/server) exchange for reading and writing data in remote devices. It is one of the most widely supported protocols in industrial automation and connects PLCs, HMIs, VFDs, meters, sensors, RTUs, gateways, and SCADA systems. The Modbus data model and function codes are transport independent. Modbus RTU carries them over serial lines (RS-232, RS-422, RS-485) using compact binary framing with a CRC-16 check. Modbus TCP carries the same protocol data unit (PDU) over TCP/IP Ethernet, prefixed by a 7-byte MBAP header and without a CRC, since TCP provides error detection. The specification is maintained by the Modbus Organization.

Register addresses, supported function codes, data type conventions, word order, timing limits, and diagnostic features vary by manufacturer, model, and firmware. The concepts below are vendor-neutral; confirm exact details in the device documentation.

### Protocol Architecture

```mermaid
flowchart TD
    A[Modbus Application Layer: Function Code plus Data = PDU] --> B{Transport / Framing}
    B --> C[Modbus RTU: Address + PDU + CRC-16]
    B --> D[Modbus ASCII: Colon + Hex ASCII + LRC + CRLF]
    B --> E[Modbus TCP: MBAP Header + PDU]
    C --> F[Serial Line: RS-485 / RS-232 / RS-422]
    D --> F
    E --> G[TCP/IP over Ethernet, port 502]
```

| Component | Description |
| --- | --- |
| PDU (Protocol Data Unit) | Function code plus function-specific data; identical across all transports |
| ADU (Application Data Unit) | PDU plus transport-specific addressing and error checking |
| RTU ADU | Slave address (1 byte) + PDU + CRC (2 bytes) |
| TCP ADU | MBAP header (7 bytes) + PDU |

**Key Points**

- The PDU maximum size is 253 bytes, derived from the original RS-485 ADU limit of 256 bytes (1 address byte + 253 PDU bytes + 2 CRC bytes).
- Because the PDU is common to RTU and TCP, a gateway can translate between the two by replacing the framing without altering the function code or data.

### Terminology: Master/Slave versus Client/Server

Older documents use master/slave; the current Modbus specification uses client/server.

| Legacy term | Current term | Role |
| --- | --- | --- |
| Master | Client | Initiates requests |
| Slave | Server | Responds to requests |

This document uses client/server for Modbus TCP and master/slave for Modbus RTU where the serial context is conventional, with the terms being equivalent.

### Modbus Data Model

Modbus defines four primary data tables, each with a distinct access type and size.

| Table | Object type | Size | Access | Typical use |
| --- | --- | --- | --- | --- |
| Coils | Single bit | 1 bit | Read/Write | Digital outputs, control flags |
| Discrete Inputs | Single bit | 1 bit | Read-only | Digital inputs, status |
| Input Registers | 16-bit word | 16 bits | Read-only | Analog inputs, measurements |
| Holding Registers | 16-bit word | 16 bits | Read/Write | Setpoints, parameters, configuration |

#### Addressing Conventions

There are two addressing conventions, which is a frequent source of off-by-one errors.

| Convention | Description |
| --- | --- |
| Protocol (PDU) address | Zero-based address sent on the wire (0 to 65535) |
| Reference (register number) | One-based numbering with a leading table digit, such as 40001 |

Traditional reference numbering:

| Range | Table |
| --- | --- |
| 00001–09999 | Coils |
| 10001–19999 | Discrete Inputs |
| 30001–39999 | Input Registers |
| 40001–49999 | Holding Registers |

Conversion from reference to PDU address for holding registers:

$$\text{PDU address} = \text{Register number} - 40001$$

**Example:** Holding register 40108 has PDU address $40108 - 40001 = 107$ (0x006B). Some device manuals list the PDU address directly, and others list one-based numbers, so verify which convention the manual uses. Extended ranges (for example, 400001–465536) exist for 5-digit-address devices.

#### Data Types Across Registers

A register holds 16 bits. Larger and other data types span multiple registers and are not standardized by Modbus itself.

| Data type | Registers | Notes |
| --- | --- | --- |
| INT16 / UINT16 | 1 | Native register width |
| INT32 / UINT32 | 2 | Word order varies |
| FLOAT32 (IEEE 754) | 2 | Word and byte order vary |
| FLOAT64 | 4 | Rare |
| String | N | Two ASCII characters per register, often high byte first |
| Bit fields | 1 | Individual bits within a register |

Modbus transmits register contents in **big-endian** byte order (high byte first). Word order for multi-register values is device specific.

| Word order name | Register 1 | Register 2 |
| --- | --- | --- |
| Big-endian (ABCD) | High word | Low word |
| Word-swapped (CDAB) | Low word | High word |
| Byte-swapped (BADC) | Bytes swapped within each word |  |
| Little-endian (DCBA) | Fully reversed |  |

**Example:** The IEEE 754 float 123.456 is 0x42F6E979. In ABCD order the registers are 0x42F6, 0xE979. In CDAB order they are 0xE979, 0x42F6. Reading with the wrong order gives an incorrect value, so check the device manual and test with a known value.

Scaling is often used instead of floating point: a temperature of 23.5 °C may be stored as integer 235 with a scale factor of 0.1.

$$\text{Engineering value} = \text{Raw} \times \text{Scale} + \text{Offset}$$

### Function Codes

#### Public Function Codes (Common)

| Code (dec / hex) | Name | Operation |
| --- | --- | --- |
| 01 / 0x01 | Read Coils | Read 1–2000 coils |
| 02 / 0x02 | Read Discrete Inputs | Read 1–2000 inputs |
| 03 / 0x03 | Read Holding Registers | Read 1–125 registers |
| 04 / 0x04 | Read Input Registers | Read 1–125 registers |
| 05 / 0x05 | Write Single Coil | Write one coil (0xFF00 = ON, 0x0000 = OFF) |
| 06 / 0x06 | Write Single Register | Write one holding register |
| 15 / 0x0F | Write Multiple Coils | Write 1–1968 coils |
| 16 / 0x10 | Write Multiple Registers | Write 1–123 registers |
| 22 / 0x16 | Mask Write Register | AND/OR mask on one register |
| 23 / 0x17 | Read/Write Multiple Registers | Combined write then read |
| 24 / 0x18 | Read FIFO Queue | Read FIFO contents |
| 43 / 0x2B | Encapsulated Interface Transport | Includes MEI type 14: Read Device Identification |

#### Serial-Line Only Function Codes

| Code | Name |
| --- | --- |
| 07 / 0x07 | Read Exception Status |
| 08 / 0x08 | Diagnostics (with sub-functions) |
| 11 / 0x0B | Get Comm Event Counter |
| 12 / 0x0C | Get Comm Event Log |
| 17 / 0x11 | Report Server ID |

Support for these codes varies. Many devices implement only 03, 04, 06, and 16, and sometimes 01, 02, 05, and 15.

#### Maximum Quantities per Request

The limits derive from the 253-byte PDU limit.

| Function | Maximum quantity |
| --- | --- |
| Read Coils / Discrete Inputs | 2000 bits (250 bytes of data) |
| Read Holding / Input Registers | 125 registers (250 bytes) |
| Write Multiple Coils | 1968 bits |
| Write Multiple Registers | 123 registers |
| Read/Write Multiple (0x17) | Read 125, write 121 |

#### Function Code Classes

| Class | Range | Description |
| --- | --- | --- |
| Public | 1–64, 73–99, 111–127 | Publicly documented, unique, and validated by the Modbus Organization |
| User-defined | 65–72, 100–110 | Vendor-specific, not standardized |
| Reserved | Others | Used by legacy products |

### PDU Structures

#### Request and Response Formats (Common Functions)

**Function 0x03 Read Holding Registers**

| Field | Bytes | Description |
| --- | --- | --- |
| Function code | 1 | 0x03 |
| Starting address | 2 | PDU address (big-endian) |
| Quantity of registers | 2 | 1 to 125 |

Response:

| Field | Bytes | Description |
| --- | --- | --- |
| Function code | 1 | 0x03 |
| Byte count | 1 | $2 \times N$ |
| Register values | $2N$ | Big-endian 16-bit values |

**Function 0x06 Write Single Register**

| Field | Bytes | Description |
| --- | --- | --- |
| Function code | 1 | 0x06 |
| Register address | 2 | PDU address |
| Register value | 2 | Value to write |

The normal response echoes the request.

**Function 0x10 Write Multiple Registers**

| Field | Bytes | Description |
| --- | --- | --- |
| Function code | 1 | 0x10 |
| Starting address | 2 | PDU address |
| Quantity of registers | 2 | 1 to 123 |
| Byte count | 1 | $2 \times N$ |
| Register values | $2N$ | Data |

Response: function code, starting address, and quantity (echoing the request header).

**Function 0x05 Write Single Coil**

The value field is 0xFF00 for ON and 0x0000 for OFF. Other values are illegal.

#### Read Response Data Length (Coils and Discrete Inputs)

For a read of $Q$ bits, the byte count is:

$$N_{bytes} = \left\lceil \frac{Q}{8} \right\rceil$$

Bits are packed least-significant bit first: the first requested coil is bit 0 of the first data byte. Unused high bits in the last byte are padded with zeros.

**Example:** Reading 19 coils returns $\lceil 19/8 \rceil = 3$ data bytes.

### Exception Responses

If a server cannot perform a valid request, it returns an exception response.

| Field | Value |
| --- | --- |
| Function code | Original function code with MSB set (add 0x80) |
| Exception code | 1 byte identifying the error |

**Example:** A failed 0x03 request returns function code 0x83.

| Code | Name | Typical cause |
| --- | --- | --- |
| 0x01 | Illegal Function | Function not supported by the server |
| 0x02 | Illegal Data Address | Address or address range not valid on the device |
| 0x03 | Illegal Data Value | Value in the request is invalid (for example, quantity out of range) |
| 0x04 | Server Device Failure | Unrecoverable error while performing the action |
| 0x05 | Acknowledge | Long-duration command accepted, still processing |
| 0x06 | Server Device Busy | Server is busy; retry later |
| 0x08 | Memory Parity Error | Extended file record consistency failure |
| 0x0A | Gateway Path Unavailable | Gateway cannot allocate a path to the target |
| 0x0B | Gateway Target Device Failed to Respond | No response from device behind the gateway |

**Key Points**

- An exception response proves the device is alive and communicating; a missing response indicates a communication, addressing, or timing problem.
- Exception 0x02 is most often an addressing convention error (off by one) or a request extending beyond the mapped range.

### Modbus RTU

#### Physical Layer

Modbus RTU is normally implemented over RS-485 two-wire half-duplex. RS-232 and RS-422/four-wire RS-485 are also used. The Modbus serial line specification recommends a linear bus with termination at both ends, a common reference conductor, and bias resistors.

| Parameter | Typical values |
| --- | --- |
| Physical layer | RS-485 (two-wire recommended), RS-232 (point to point) |
| Baud rate | 1200 to 115200 bps (9600 and 19200 are most common; 19200 is the specification default requirement) |
| Character format | 8 data bits, LSB first |
| Parity | Even (specification default), Odd, or None |
| Stop bits | 1 with parity; 2 if no parity (for the standard 11-bit character) |
| Node addresses | 1–247 (0 = broadcast, 248–255 reserved) |
| Devices per segment | Up to 32 unit loads (more with low-load transceivers); up to 247 addresses |

The standard 11-bit RTU character is: 1 start bit, 8 data bits, 1 parity bit, 1 stop bit (or 2 stop bits with no parity). Many products also allow 8N1 (10-bit characters), which deviates from the strict specification but is widely supported; verify compatibility.

#### RTU Frame Structure

```plaintext
| Silent >= 3.5 char | Address (1) | Function (1) | Data (N) | CRC-16 (2: Lo, Hi) | Silent >= 3.5 char |
```

| Field | Size | Description |
| --- | --- | --- |
| Address | 1 byte | Slave address (0 for broadcast) |
| Function code | 1 byte | Requested operation |
| Data | 0–252 bytes | Function-specific data |
| CRC | 2 bytes | CRC-16, transmitted low byte first |

The maximum RTU frame is 256 bytes.

#### Frame Delimiting with Silent Intervals

RTU has no start or end characters. Frames are separated by silent intervals.

- **$t_{3.5}$:** Minimum silence between frames (3.5 character times). A new frame begins after this gap.
- **$t_{1.5}$:** Maximum gap allowed between characters within a frame (1.5 character times). Exceeding it marks the frame incomplete and it is discarded.

$$t_{char} = \frac{N_{bits/char}}{\text{Baud}}$$



$$t_{1.5} = 1.5 \, t_{char}, \qquad t_{3.5} = 3.5 \, t_{char}$$

For baud rates greater than 19200, the specification recommends fixed values: $t_{1.5} = 750\ \mu s$ and $t_{3.5} = 1.75$ ms.

**Example:** At 9600 baud with 11-bit characters, $t_{char} = \frac{11}{9600} \approx 1.146$ ms, so $t_{1.5} \approx 1.72$ ms and $t_{3.5} \approx 4.01$ ms. At 19200 baud, $t_{char} \approx 0.573$ ms, $t_{3.5} \approx 2.0$ ms.

**Key Points**

- Software UARTs and operating systems with non-real-time scheduling often cannot meet $t_{1.5}$ precisely. Many implementations enforce only $t_{3.5}$.
- A gap larger than $t_{3.5}$ inside a message, caused by PLC scan delay or USB-serial adapter buffering, splits the frame and causes CRC errors or dropped responses.

#### CRC-16 Calculation

Modbus RTU uses CRC-16 with polynomial 0xA001 (the reflected form of 0x8005), initial value 0xFFFF. The CRC covers the address, function code, and data. It is appended low byte first.

Algorithm:

1. Initialize the CRC register to 0xFFFF.
2. XOR the next message byte into the low byte of the CRC.
3. Repeat 8 times: if the least-significant bit is 1, shift right one bit and XOR with 0xA001; otherwise, just shift right.
4. Repeat steps 2–3 for every byte.
5. Append the CRC low byte, then the high byte.

```iecst
FUNCTION Modbus_CRC16 : WORD
VAR_INPUT
    Data   : ARRAY[0..255] OF BYTE;
    Length : INT;
END_VAR
VAR
    crc : WORD := 16#FFFF;
    i, j : INT;
END_VAR

FOR i := 0 TO Length - 1 DO
    crc := crc XOR BYTE_TO_WORD(Data[i]);
    FOR j := 1 TO 8 DO
        IF (crc AND 16#0001) <> 0 THEN
            crc := SHR(crc, 1) XOR 16#A001;
        ELSE
            crc := SHR(crc, 1);
        END_IF;
    END_FOR;
END_FOR;

Modbus_CRC16 := crc;
END_FUNCTION
```

The function name, `SHR` operator, and type conversion syntax vary by platform. Most PLCs provide built-in CRC or Modbus library blocks.

#### Worked RTU Example: Read Holding Registers

Read 2 holding registers starting at PDU address 0x006B (register 40108) from slave 17 (0x11).

Request (hex):

```plaintext
11 03 00 6B 00 02 B6 7E
```

| Bytes | Meaning |
| --- | --- |
| 11 | Slave address 17 |
| 03 | Function: Read Holding Registers |
| 00 6B | Starting address 107 |
| 00 02 | Quantity: 2 registers |
| B6 7E | CRC-16 (illustrative; verify with a CRC calculator) |

A typical response, if registers hold 0x022B and 0x0000:

```plaintext
11 03 04 02 2B 00 00 xx xx
```

| Bytes | Meaning |
| --- | --- |
| 11 | Slave address |
| 03 | Function |
| 04 | Byte count (4) |
| 02 2B | Register 1 = 0x022B = 555 |
| 00 00 | Register 2 = 0 |
| xx xx | CRC-16 |

The CRC bytes shown should be recomputed for any real frame; the values above are illustrative.

#### Worked RTU Example: Write Single Register

Write the value 0x0003 to register PDU address 0x0001 in slave 1:

```plaintext
Request:  01 06 00 01 00 03 xx xx
Response: 01 06 00 01 00 03 xx xx   (echo of the request)
```

#### RTU Frame Length and Timing

Frame length in bytes for common requests:

| Message | Request bytes | Normal response bytes |
| --- | --- | --- |
| Read $N$ registers (0x03/0x04) | 8 | $5 + 2N$ |
| Read $Q$ coils/inputs (0x01/0x02) | 8 | $5 + \lceil Q/8 \rceil$ |
| Write single register/coil (0x06/0x05) | 8 | 8 |
| Write $N$ registers (0x10) | $9 + 2N$ | 8 |
| Exception response | – | 5 |

Transaction time for one request/response (master to slave and back):

$$t_{trans} = \left(L_{req} + L_{resp}\right) t_{char} + t_{3.5} + t_{proc} + t_{turnaround}$$

Where $L_{req}$ and $L_{resp}$ are frame lengths in bytes, $t_{proc}$ is the slave processing time, and $t_{turnaround}$ includes driver enable and disable delays. Accounting for the inter-frame silence after both the request and the response gives:

$$t_{trans} \approx \left(L_{req} + L_{resp}\right) t_{char} + 2\,t_{3.5} + t_{proc}$$

**Example:** Read 10 holding registers at 19200 baud, 8E1 ($t_{char} \approx 0.573$ ms): $L_{req} = 8$, $L_{resp} = 5 + 20 = 25$, so the wire time is $33 \times 0.573 \approx 18.9$ ms. With $2\,t_{3.5} \approx 4$ ms and $t_{proc} = 5$ ms, $t_{trans} \approx 27.9$ ms.

Poll cycle for $n$ slaves:

$$t_{cycle} \approx \sum_{i=1}^{n} t_{trans,i}$$

**Example:** 10 slaves at about 28 ms each gives a poll cycle of approximately 280 ms. [Inference] Real cycle times also depend on master scheduling, retries, and timeouts on unresponsive slaves.

#### Broadcast and Turnaround

- A request to address 0 is a **broadcast**. All slaves execute it, but none respond. Only write functions are valid for broadcast.
- After a broadcast, the master must wait a **turnaround delay** (commonly 100–200 ms, product dependent) before the next request, allowing slaves to finish processing.
- After a unicast request with no response, the master waits for the **response timeout** (commonly 100 ms to 1 s or more) before declaring a timeout.

#### RTU Serial Line Design

- Two-wire half-duplex RS-485 with a linear (daisy chain) topology.
- 120 Ω termination at both ends of the trunk.
- One bias network (pull-up on one line, pull-down on the other) to define the idle state.
- Shielded twisted pair, with a signal common conductor connecting nodes' reference grounds (often through resistance).
- Unique slave address per device.
- Matching baud rate, parity, and stop bits on all devices.

Refer to serial communication fundamentals for detailed electrical guidance.

### Modbus TCP

#### Overview

Modbus TCP encapsulates the Modbus PDU in a TCP segment. Servers listen on the registered **TCP port 502**. TCP provides reliable delivery, ordering, and error detection, so Modbus TCP omits the RTU CRC and inter-frame timing. Reliability is also improved by Ethernet frame check sequences.

#### MBAP Header

The Modbus Application Protocol (MBAP) header is 7 bytes.

| Field | Size | Description |
| --- | --- | --- |
| Transaction Identifier | 2 bytes | Chosen by the client; echoed by the server; matches requests and responses |
| Protocol Identifier | 2 bytes | 0x0000 for Modbus |
| Length | 2 bytes | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | 1 byte | Address of a device behind a gateway (serial slave address); often 0xFF or 0x01 for direct TCP devices |

The ADU is the MBAP header followed by the PDU (function code and data). The Length field is:

$$\text{Length} = 1 + L_{PDU}$$

Where the 1 accounts for the Unit ID byte.

**Example:** A Read Holding Registers request has a 5-byte PDU (function 1 byte, address 2, quantity 2), so Length = 6.

#### Worked TCP Example: Read Holding Registers

Read 2 holding registers starting at address 107 (0x006B) from unit 1:

```plaintext
Request (hex):
00 01  00 00  00 06  01  03  00 6B  00 02
```

| Bytes | Meaning |
| --- | --- |
| 00 01 | Transaction ID = 1 |
| 00 00 | Protocol ID = 0 (Modbus) |
| 00 06 | Length = 6 (unit ID + 5-byte PDU) |
| 01 | Unit ID |
| 03 | Function code |
| 00 6B | Starting address |
| 00 02 | Quantity |

Response for registers 0x022B and 0x0000:

```plaintext
Response (hex):
00 01  00 00  00 07  01  03  04  02 2B  00 00
```

| Bytes | Meaning |
| --- | --- |
| 00 01 | Same Transaction ID |
| 00 00 | Protocol ID |
| 00 07 | Length = 7 (unit ID + function + byte count + 4 data bytes) |
| 01 | Unit ID |
| 03 | Function code |
| 04 | Byte count |
| 02 2B 00 00 | Register data |

There is no CRC in the frame.

#### Frame Size Limits

The TCP ADU is at most $7 + 253 = 260$ bytes, retaining the same PDU limit as serial.

#### Client/Server Model and Connections

```mermaid
sequenceDiagram
    participant Client
    participant Server as Server (port 502)
    Client->>Server: TCP SYN (connect to port 502)
    Server-->>Client: SYN-ACK / connection established
    Client->>Server: Request ADU (MBAP + PDU), Transaction ID = 1
    Server-->>Client: Response ADU, Transaction ID = 1
    Client->>Server: Request ADU, Transaction ID = 2
    Server-->>Client: Response ADU, Transaction ID = 2
    Client->>Server: TCP FIN (close, or keep open for reuse)
```

- **Persistent connections:** Keeping the TCP connection open for repeated polling avoids per-request connection setup overhead and is recommended.
- **Connection limits:** Devices support a limited number of concurrent TCP connections (often 1 to 16 or more). Exceeding the limit causes connection refusals.
- **Multiple outstanding transactions:** A client can send multiple requests without waiting (pipelining), using the Transaction ID to match responses. Many servers process requests sequentially and some support only one outstanding request at a time.
- **Timeouts and keep-alive:** Detect dead connections with request timeouts and TCP keep-alive, since a broken cable does not immediately close a TCP session.
- **Security:** Standard Modbus TCP has no authentication or encryption. Modbus/TCP Security (using TLS, typically on TCP port 802) adds authentication and encryption, but support is not universal.

#### Unit Identifier Usage

| Scenario | Unit ID |
| --- | --- |
| Direct connection to a native Modbus TCP device | Often ignored by the device; commonly 0xFF or 0x01 (follow the device manual) |
| Modbus TCP to RTU gateway | The serial slave address (1–247) of the target device |
| Multiple logical devices within one IP address | Selects the logical device |

The Unit ID lets one IP address (the gateway) reach many serial devices, each identified by its slave address.

#### Transaction Time and Throughput

Ethernet transmission time is negligible compared with device processing at typical speeds. Approximate round-trip time:

$$t_{RTT,Modbus} \approx t_{network} + t_{stack} + t_{proc}$$

Where $t_{network}$ is the Ethernet transit time (typically well under 1 ms on a local switched network), $t_{stack}$ the device TCP/IP stack latency, and $t_{proc}$ the application processing time. Real devices commonly show round trips from a few milliseconds to tens of milliseconds. [Inference] Simple embedded devices often dominate the latency.

Maximum data volume per request is 125 registers (250 bytes), so reading a block of $R$ registers requires:

$$N_{requests} = \left\lceil \frac{R}{125} \right\rceil$$

**Example:** Reading 500 contiguous holding registers takes 4 requests.

### Modbus RTU versus Modbus TCP

| Feature | Modbus RTU | Modbus TCP |
| --- | --- | --- |
| Transport | Serial (RS-485, RS-232, RS-422) | TCP/IP over Ethernet |
| Addressing | Slave address 1–247 | IP address + Unit ID |
| Error checking | CRC-16 | TCP checksum and Ethernet FCS; no Modbus CRC |
| Frame delimiting | Silent intervals ($t_{3.5}$) | MBAP length field |
| Header overhead | 1 address + 2 CRC = 3 bytes | 7 bytes MBAP |
| Max ADU | 256 bytes | 260 bytes |
| Communication model | Master/slave, strictly one request at a time | Client/server, multiple clients, pipelining possible |
| Speed | 9.6 kbps to 115.2 kbps typical | 10/100/1000 Mbps link; latency dominated by device |
| Distance | Up to ~1200 m per RS-485 segment | 100 m per copper segment, longer with fiber or switches |
| Devices per network | 32 UL per segment (up to 247 addresses) | Limited by IP and device capacity |
| Multiple masters | Not supported by the basic protocol | Multiple clients supported |
| Wiring | Daisy chain twisted pair | Star topology with switches |
| Timing constraints | Sensitive ($t_{1.5}$, $t_{3.5}$) | Relaxed |
| Security | None | None (TLS variant exists) |
| Typical use | Field devices, meters, VFDs | PLC-to-PLC, PLC-to-SCADA, gateways |

### Gateways and Bridging RTU with TCP

A Modbus TCP-to-RTU gateway allows TCP clients to reach serial devices.

```mermaid
flowchart LR
    A[SCADA / PLC: Modbus TCP Client] -- Ethernet --> B[Gateway: TCP Server port 502]
    B -- RS-485 Modbus RTU --> C[Slave ID 1]
    B -- RS-485 Modbus RTU --> D[Slave ID 2]
    B -- RS-485 Modbus RTU --> E[Slave ID 3]
```

**Conversion steps performed by the gateway:**

1. Receive the TCP ADU and read the Unit ID.
2. Extract the PDU.
3. Build an RTU frame: Unit ID as the slave address, the same PDU, and a computed CRC.
4. Transmit on the serial line and wait for the response.
5. Verify the CRC, remove the RTU framing, and build the MBAP response using the original Transaction ID.
6. If no response arrives, return exception 0x0B (Gateway Target Device Failed to Respond); if the path is unavailable, return exception 0x0A.

**Key Points**

- The serial side is inherently sequential, so the gateway typically serializes requests. Multiple TCP clients polling aggressively can saturate the serial bus.
- Poll rates on the TCP side should be matched to the RTU baud rate and device response times.
- Gateways may cache data, which changes latency and freshness behavior. Verify the mode used.
- The gateway's serial settings (baud, parity, stop bits, response timeout, inter-frame delay) must match the slave devices.

### PLC Implementation

#### Common PLC Roles

| Role | Description |
| --- | --- |
| Modbus RTU master (client) | PLC serial port polls RS-485 slaves (meters, VFDs, sensors) |
| Modbus RTU slave (server) | PLC exposes its data to an HMI or supervisory master over serial |
| Modbus TCP client | PLC reads and writes data in remote devices over Ethernet |
| Modbus TCP server | PLC responds to SCADA/HMI clients, mapping internal tags to Modbus tables |

#### Typical Configuration Parameters

**RTU:**

| Parameter | Description |
| --- | --- |
| Port mode | RS-232, RS-485 two-wire, RS-485 four-wire |
| Baud rate, data bits, parity, stop bits | Must match all devices |
| Slave address | Unique 1–247 |
| Response timeout | Wait time for a reply |
| Retries | Number of retransmissions before error |
| Turnaround / inter-poll delay | Delay between requests |
| Direction control | Automatic or RTS-based (RS-485) |

**TCP:**

| Parameter | Description |
| --- | --- |
| IP address, subnet mask, gateway | Network settings |
| Remote IP address and port | Target server (default 502) |
| Unit ID | Logical device or serial slave address |
| Connection timeout | Time to establish a session |
| Response timeout | Time to wait for a reply |
| Poll interval | Rate at which requests are issued |
| Keep-alive | Detects broken connections |
| Maximum concurrent connections (server) | Capacity for clients |

#### Structured Text: Modbus TCP Client Poll Sequence (Generic)

Function block names differ across platforms (for example, `MB_CLIENT`, `MSG` instructions, `ModbusRequest`). The pattern below uses a generic block to illustrate sequencing, timeout, and retry logic.

```iecst
VAR
    fbModbusRead  : MB_READ;           // Platform-specific block (generic name)
    State         : INT := 0;
    Poll_Timer    : TON;
    Resp_Timer    : TON;
    Retry_Count   : INT := 0;
    Max_Retries   : INT := 3;
    Comm_Fault    : BOOL;

    Reg_Data      : ARRAY[0..9] OF WORD;
    Temperature   : REAL;
    Raw_Temp      : INT;
    Execute_Read  : BOOL;
END_VAR

Poll_Timer(IN := (State = 0), PT := T#500ms);
Resp_Timer(IN := (State = 1), PT := T#1s);

CASE State OF
    0: // Wait for poll interval
        Execute_Read := FALSE;
        IF Poll_Timer.Q THEN
            Execute_Read := TRUE;
            State := 1;
        END_IF;

    1: // Request in progress
        fbModbusRead(
            Execute    := Execute_Read,
            ServerIP   := '192.168.1.50',
            Port       := 502,
            UnitID     := 1,
            Function   := 3,             // Read Holding Registers
            StartAddr  := 100,           // PDU address (zero-based)
            Quantity   := 10,
            Data       := Reg_Data
        );
        IF fbModbusRead.Done THEN
            Retry_Count := 0;
            Comm_Fault  := FALSE;
            State := 2;
        ELSIF fbModbusRead.Error OR Resp_Timer.Q THEN
            Retry_Count := Retry_Count + 1;
            IF Retry_Count >= Max_Retries THEN
                Comm_Fault := TRUE;
                Retry_Count := 0;
            END_IF;
            Execute_Read := FALSE;
            State := 0;
        END_IF;

    2: // Process data
        Raw_Temp    := WORD_TO_INT(Reg_Data[0]);
        Temperature := INT_TO_REAL(Raw_Temp) * 0.1;   // Scale factor 0.1 per device manual
        Execute_Read := FALSE;
        State := 0;
END_CASE;
```

**Output:** Every 500 ms the PLC reads 10 holding registers from the server at 192.168.1.50, scales register 0 to a temperature value, retries up to three times on error or 1 s timeout, and sets `Comm_Fault` if all attempts fail.

#### Structured Text: Combining Registers into a Float (Word-Order Aware)

```iecst
VAR
    Reg_Hi     : WORD;     // First register received
    Reg_Lo     : WORD;     // Second register received
    Swap_Words : BOOL := FALSE;    // TRUE for CDAB devices
    Dw         : DWORD;
    Value      : REAL;
END_VAR

IF Swap_Words THEN
    Dw := SHL(WORD_TO_DWORD(Reg_Lo), 16) OR WORD_TO_DWORD(Reg_Hi);
ELSE
    Dw := SHL(WORD_TO_DWORD(Reg_Hi), 16) OR WORD_TO_DWORD(Reg_Lo);
END_IF;

// Reinterpret the DWORD bit pattern as REAL (platform-specific: union, pointer, or conversion block)
// Value := DWORD_AS_REAL(Dw);
```

The bit-pattern reinterpretation from DWORD to REAL is not a numeric conversion. Use the platform's union, `MEMCPY`, or dedicated bit-cast function.

#### Register Map Design for a PLC Modbus Server

| Practice | Rationale |
| --- | --- |
| Group related data in contiguous blocks | Allows fewer, larger read requests |
| Separate read-only status from writable command registers | Prevents accidental writes to status |
| Document units, scaling, data types, and word order | Avoids integration errors |
| Reserve address space for expansion | Prevents remapping when adding tags |
| Use a heartbeat or watchdog register | Lets clients detect a frozen PLC |
| Keep multi-register values consistent (atomic access) | Prevents reading half-updated 32-bit values |

**Atomicity:** A multi-register value may be updated by the PLC between two register reads if the client reads them in separate requests. Read multi-register values in a single request, and be aware that even within one request atomicity depends on the server implementation. [Inference] Some devices use a snapshot or latch mechanism.

### Polling Design and Optimization

| Technique | Benefit |
| --- | --- |
| Read contiguous registers in one request (up to 125) | Reduces per-request overhead |
| Use function 0x03/0x04 block reads rather than many single reads | Fewer transactions |
| Group fast and slow data on different polling rates | Saves bus bandwidth |
| Use function 0x17 (read/write multiple) where supported | Combines write and read |
| Poll on change is not native to Modbus | Modbus has no event mechanism; polling is required |
| Limit writes to when a value changes | Avoids wear on non-volatile parameter memory |
| Stagger requests across devices | Prevents bursts |
| Use exception and timeout handling | Keeps the cycle moving despite failed devices |

For RTU, minimize timeouts on absent devices, since each unresponsive slave delays the whole cycle by the timeout plus retries:

$$t_{cycle,worst} \approx \sum_{i \in \text{healthy}} t_{trans,i} + \sum_{j \in \text{failed}} \left(1 + N_{retry}\right) t_{timeout}$$

**Example:** 8 healthy slaves at 30 ms and 2 failed slaves with a 500 ms timeout and 2 retries: $8 \times 30 + 2 \times 3 \times 500 = 240 + 3000 = 3240$ ms. Many masters therefore skip or slow-poll failed nodes.

### Error Handling and Diagnostics

| Error type | RTU indicator | TCP indicator |
| --- | --- | --- |
| No response | Timeout | Timeout or TCP reset/closed connection |
| Corrupted frame | CRC error | Rare (TCP/Ethernet catches it; may see connection resets) |
| Wrong slave | Response from an unexpected address | Unit ID or Transaction ID mismatch |
| Device exception | Function code with MSB set plus exception code | Same |
| Framing/parity | UART framing or parity error | Not applicable |
| Connection failure | Not applicable | Connection refused, host unreachable |

Diagnostic counters to monitor: requests sent, valid responses, timeouts, CRC errors (RTU), exception counts, retries, and reconnects (TCP).

The serial-line Diagnostics function (0x08) provides sub-functions such as Return Query Data (loopback, sub-function 0x0000), Restart Communications Option, Return Bus Message Count, Return Bus Communication Error Count, and Return Slave Message Count, where supported.

### Commissioning Procedure

```mermaid
flowchart TD
    A[Obtain device register map: addresses, types, scaling, word order, function codes] --> B[Configure physical layer: RS-485 wiring or Ethernet addressing]
    B --> C[Set communication parameters: baud, parity, ID or IP, Unit ID]
    C --> D[Test with a Modbus tool: read a known register]
    D --> E{Valid response?}
    E -- No --> F[Check wiring, polarity, settings, addressing base, firewall, port 502]
    F --> D
    E -- Yes --> G[Verify data type, scaling, word order with known values]
    G --> H[Configure PLC master/client blocks and polling rates]
    H --> I[Test error handling: unplug, timeout, exception]
    I --> J[Measure cycle time and error counters under load]
    J --> K[Document configuration and register map]
```

| Step | Check |
| --- | --- |
| 1 | Confirm which addressing convention the device manual uses (zero-based or one-based) |
| 2 | Verify unique slave addresses (RTU) or IP addresses (TCP) |
| 3 | Test each device with a PC-based Modbus tool before integrating with the PLC |
| 4 | Confirm function codes supported and maximum registers per request |
| 5 | Verify data type, scaling, and word order using values with known expected results |
| 6 | Confirm behavior on exceptions and timeouts |
| 7 | Verify polling load and update times |
| 8 | For RTU: check termination, bias, shield grounding, and error counters |
| 9 | For TCP: check firewall rules, VLANs, IP conflicts, and connection limits |
| 10 | Document final register maps and communication settings |

**Testing tools:** PC Modbus master/slave simulators, serial monitors, protocol analyzers, and packet capture tools that decode Modbus (Wireshark dissects Modbus TCP on port 502).

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| No response (RTU) | Wrong baud/parity, reversed A/B, wrong slave ID, missing common reference, direction control problem | Verify serial settings, swap A/B, confirm ID, check termination and bias |
| Intermittent CRC errors (RTU) | Noise, missing termination, ground potential differences, gaps in transmission from slow PLC or USB adapters | Improve shielding and termination, add isolation, reduce baud rate, check inter-character timing |
| Exception 0x02 Illegal Data Address | Off-by-one addressing, register not implemented, range exceeds mapped block | Check addressing base, reduce quantity, consult register map |
| Exception 0x03 Illegal Data Value | Quantity too large, invalid value | Check limits (125 read, 123 write registers) and legal values |
| Exception 0x01 Illegal Function | Device does not support the function | Use a supported function (for example 0x03 instead of 0x04) |
| Wrong numeric values | Word or byte order mismatch, wrong data type, incorrect scaling | Test with known values, adjust order, check signed/unsigned |
| Values off by one register | Addressing convention mismatch | Shift start address by one |
| Writes appear to succeed but value does not change | Register is read-only or overwritten by device logic, write requires an unlock sequence, or parameters need save command | Consult manual; check write protection and save/commit register |
| Connection refused (TCP) | Wrong IP or port, device connection limit reached, firewall, service disabled | Verify IP and port 502, close unused sessions, check firewall |
| Timeouts (TCP) | Network problem, device overloaded, gateway waiting on slow serial device | Check network path, reduce poll rate, increase timeout |
| Response with mismatched Transaction ID | Client or gateway pipelining error, stale response after timeout | Flush the connection on timeout; verify client implementation |
| Only first request works (TCP) | Server closes connection after each response | Reconnect per request or check device settings |
| Gateway returns exception 0x0B | Serial device not responding | Check serial side wiring, baud, slave ID |
| Slow overall polling (RTU) | Failed nodes causing repeated timeouts, low baud rate, small block reads | Remove or slow-poll failed nodes, increase baud rate, use block reads |
| Communication works on bench but fails on site | Cable length, ground potential, noise, network switch settings | Add isolation, verify termination, check switch and VLAN configuration |

### Security and Reliability Considerations

- **No built-in security:** Standard Modbus (RTU and TCP) offers no authentication, authorization, or encryption. Any device with network access can read or write data, including control commands.
- **Network segmentation:** Place Modbus TCP devices in isolated industrial networks or VLANs, and control access using firewalls, allow-lists, and a DMZ between IT and OT networks.
- **Do not expose port 502 to the internet.**
- **Modbus/TCP Security:** Uses TLS for authentication and encryption, where supported.
- **Write protection:** Restrict write access to critical registers by design (separate command registers, validation logic in the PLC, and range checks).
- **Command validation:** Validate written values within the PLC before applying them to outputs.
- **Safety:** Modbus is not a safety protocol. Do not use it for safety-rated functions; use certified safety communications or hardwired safety circuits.
- **Loss of communication:** Define safe states for outputs when communication is lost, using timeouts, heartbeat registers, and watchdog logic.
- **Monitoring:** Log unusual traffic, unexpected clients, and write commands in critical systems.

**Key Points**

- Because Modbus was designed for trusted serial links, treat any networked deployment as needing external security controls.
- Heartbeat counters written by the client and checked by the server (or vice versa) detect frozen applications even when the transport link is healthy.

### Best Practices

1. **Start from the register map.** Confirm addressing base, data types, scaling, word order, and supported function codes before configuring the PLC.
2. **Test with a PC tool first,** then integrate.
3. **Use block reads** and group data logically to minimize transactions.
4. **Choose the lowest polling rate that meets process needs,** and stagger fast and slow data.
5. **For RTU, respect serial-line design rules:** linear bus, termination at both ends, single bias point, shielded twisted pair, isolation where needed.
6. **Keep RTU timing predictable:** avoid PLC scan or adapter delays that insert gaps within frames.
7. **For TCP, use persistent connections** and manage connection counts.
8. **Handle every failure mode:** timeouts, exceptions, retries, reconnects, and stale data flags.
9. **Skip or slow-poll failed devices** to protect cycle time.
10. **Write only when necessary,** and be aware of non-volatile memory wear in device parameters.
11. **Secure the network:** segment, firewall, and avoid exposing Modbus to untrusted networks.
12. **Document everything:** register maps, addresses, IPs, unit IDs, timeouts, and scaling factors.

### Conclusion

Modbus defines a simple, widely supported request/response protocol built around four data tables (coils, discrete inputs, input registers, holding registers) and a compact set of function codes. Modbus RTU delivers the protocol over serial links, typically RS-485, using binary framing delimited by silent intervals and protected by a CRC-16, and it suits low-cost multidrop field devices. Modbus TCP delivers the same PDU over Ethernet inside an MBAP header on TCP port 502, gaining speed, multiple clients, and easier infrastructure integration at the cost of a larger header and reliance on TCP behavior. Reliable integration depends on correct addressing conventions, data type and word-order handling, well-designed polling, careful timeout and retry logic, proper physical-layer practice for RTU, and network segmentation for TCP, since neither variant provides built-in security or safety. Because register maps, supported function codes, timing limits, connection capacity, and diagnostic features vary between manufacturers and firmware versions, the device documentation and the Modbus Organization specifications are the authoritative sources for exact behavior.

**Related Topics**

- Serial communication fundamentals: RS-232, RS-422, RS-485
- Modbus ASCII and serial-line specification details
- CRC and LRC error detection algorithms
- Modbus TCP-to-RTU gateways and serial device servers
- Modbus/TCP Security and industrial network segmentation
- EtherNet/IP, PROFINET, and other industrial Ethernet protocols
- Register mapping, scaling, and data type conversion
- OPC UA and gateway-based data aggregation
- PLC-to-HMI and PLC-to-SCADA communication design
- Wireshark analysis of Modbus TCP traffic
- Polling optimization and communication diagnostics
- Migration strategies from serial Modbus to Ethernet-based protocols