## Modbus RTU and Modbus TCP


### Introduction

Modbus is an application-layer messaging protocol that Modicon (now Schneider Electric) introduced in 1979 for communication with its PLCs. It is open, royalty-free and maintained by the Modbus Organization. Its simplicity, small implementation footprint and universal vendor support have made it one of the most widely deployed protocols in industrial automation. PLCs, variable frequency drives, power meters, flow meters, temperature controllers, RTUs, sensors and SCADA/HMI systems commonly support it.

Modbus is a **request/response protocol** between a **client** and a **server**. These terms replace the older "master" and "slave". The client initiates every transaction and the server answers it. Servers never send unsolicited data.

The same core message, the **Protocol Data Unit (PDU)**, is carried over different transports:

| Variant | Transport | Error detection | Typical use |
| --- | --- | --- | --- |
| Modbus RTU | Serial line (RS-485, RS-232), binary framing | CRC-16 | Field devices, drives, meters, long multidrop cable runs |
| Modbus ASCII | Serial line, hex-text framing | LRC | Legacy and radio links with irregular character timing |
| Modbus TCP | TCP/IP over Ethernet, server port 502 | TCP checksum and Ethernet FCS | PLC-to-PLC, PLC-to-SCADA, Ethernet-attached devices |
| Modbus TCP Security | Modbus TCP wrapped in TLS, port 802 | TLS integrity | Networks that require authentication and encryption |

Two related terms are used throughout:

- **PDU:** the transport-independent part of a message, made of a function code and its data.
- **ADU (Application Data Unit):** the PDU plus the transport-specific addressing and error-check fields.

```text
PDU  = Function Code + Data
ADU  = Addressing/Header + PDU + Error Check (transport dependent)
```

Authoritative references are the *Modbus Application Protocol Specification* (V1.1b3), the *Modbus Messaging on TCP/IP Implementation Guide* (V1.0b) and the *Modbus over Serial Line Specification and Implementation Guide* (V1.02), all published by the Modbus Organization.

### Protocol Architecture

```mermaid
flowchart TD
    APP["Application: register map, PLC logic"] --> PDU["Modbus Application Layer: PDU = Function Code + Data"]
    PDU --> RTU["RTU ADU: Address + PDU + CRC"]
    PDU --> ASC["ASCII ADU: ':' + hex text + LRC + CRLF"]
    PDU --> TCP["TCP ADU: MBAP header + PDU"]
    RTU --> SER["RS-485 / RS-232 serial line"]
    ASC --> SER
    TCP --> IP["TCP port 502, IP, Ethernet"]
```

Characteristics shared by all variants:

- **Client-initiated polling only.** There are no events, subscriptions or time stamps.
- **Byte order.** 16-bit fields are transmitted big-endian (high byte first). The only exception is the RTU CRC, which is transmitted low byte first.
- **Maximum PDU size is 253 bytes.** This limit comes from the original 256-byte RS-485 ADU.
- **A server responds to each addressed request** with a normal response or an exception response. On serial lines, an unaddressed or corrupted request gets no response.

### Data Model

Modbus models a device's data as four logical tables. A device may keep them in separate memory areas or overlap them on the same memory.

| Primary table | Element size | Access | Read function codes | Write function codes | Conventional reference range |
| --- | --- | --- | --- | --- | --- |
| Discrete Inputs | 1 bit | Read-only | 02 | None | 10001-19999 |
| Coils | 1 bit | Read/Write | 01 | 05, 15 | 00001-09999 |
| Input Registers | 16 bit | Read-only | 04 | None | 30001-39999 |
| Holding Registers | 16 bit | Read/Write | 03, 23 | 06, 16, 22, 23 | 40001-49999 |

#### Addressing: Reference Numbers Versus PDU Addresses

Documentation often uses a **reference number** (for example `40108`). The wire protocol uses a **zero-based PDU address** within a table, so the table is selected by the function code and not by the number's prefix.

$$A_{PDU} = N_{ref} - N_{base} - 1$$

For holding register `40108`, $A_{PDU} = 40108 - 40000 - 1 = 107 = \texttt{0x006B}$.

Some devices use 6-digit references (`400001`-`465536`) to reach all 65,536 addresses. Many manuals print the already-converted PDU address, while others print one-based numbers. An **off-by-one error** is the most common Modbus configuration mistake. When a read fails with Exception 02 or returns the neighbouring register's value, check the base first.

#### Multi-Register Data Types

A register holds 16 bits. Larger and other types are built from consecutive registers, and the Modbus specification does not define their layout:

| Type | Registers | Notes |
| --- | --- | --- |
| INT16 / UINT16 | 1 | Signed values use two's complement |
| INT32 / UINT32 | 2 | Word order varies by vendor |
| FLOAT32 (IEEE 754) | 2 | Word and byte order vary |
| FLOAT64 | 4 | Word order varies |
| String | n | Usually 2 ASCII characters per register, high byte first |
| Bit fields | 1 | Status/alarm words, one bit per flag |
| Scaled integer | 1 | For example, value × 10 stored as an integer |

**Example: decoding `123.456` as a 32-bit float**

The IEEE 754 single-precision value is `0x42F6E979`.

| Word order | Register N | Register N+1 | Common name |
| --- | --- | --- | --- |
| High word first | `0x42F6` | `0xE979` | Big-endian, "ABCD" |
| Low word first | `0xE979` | `0x42F6` | Word-swapped, "CDAB" |

Confirm the order against the device manual. If a float decodes to nonsense such as `-1.2e+23` while the raw registers look reasonable, a swapped word or byte order is the usual cause.

### Function Codes

Function code ranges are:

- 1-64, 73-99 and 111-127 are public and defined by the specification.
- 65-72 and 100-110 are user-defined.
- 128-255 are reserved for exception responses (function code + `0x80`).

| Code | Hex | Name | Max quantity | Serial only |
| --- | --- | --- | --- | --- |
| 01 | 0x01 | Read Coils | 2000 | No |
| 02 | 0x02 | Read Discrete Inputs | 2000 | No |
| 03 | 0x03 | Read Holding Registers | 125 | No |
| 04 | 0x04 | Read Input Registers | 125 | No |
| 05 | 0x05 | Write Single Coil | 1 | No |
| 06 | 0x06 | Write Single Register | 1 | No |
| 07 | 0x07 | Read Exception Status | n/a | Yes |
| 08 | 0x08 | Diagnostics | n/a | Yes |
| 11 | 0x0B | Get Comm Event Counter | n/a | Yes |
| 12 | 0x0C | Get Comm Event Log | n/a | Yes |
| 15 | 0x0F | Write Multiple Coils | 1968 | No |
| 16 | 0x10 | Write Multiple Registers | 123 | No |
| 17 | 0x11 | Report Server ID | n/a | Yes |
| 20 | 0x14 | Read File Record | n/a | No |
| 21 | 0x15 | Write File Record | n/a | No |
| 22 | 0x16 | Mask Write Register | 1 | No |
| 23 | 0x17 | Read/Write Multiple Registers | Read 125, Write 121 | No |
| 24 | 0x18 | Read FIFO Queue | n/a | No |
| 43 | 0x2B | Encapsulated Interface Transport (MEI 0x0E: Read Device Identification) | n/a | No |

Most real-world applications use only `01`, `02`, `03`, `04`, `05`, `06`, `15` and `16`. Many devices implement just a subset of the full list, so always check the device's supported function codes.

**How the quantity limits arise:** the PDU is limited to 253 bytes.

- Read response (registers): $1 + 1 + 2n \le 253 \Rightarrow n \le 125$
- Write request (registers): $1 + 2 + 2 + 1 + 2n \le 253 \Rightarrow n \le 123$

#### Message Formats and Worked Examples

All values below are hexadecimal. Request and response PDUs are shown without transport headers.

**Example: FC 01, Read Coils** (coils 20-38, 19 coils, PDU address 19)

```text
Request PDU : 01 | 00 13 | 00 13
              FC   start   quantity (19)
Response PDU: 01 | 03 | CD 6B 05
              FC   byte  coil data
                   count
```

**Output:** the coil status bits are packed starting at the least significant bit of the first byte.

| Byte | Hex | Binary (MSB..LSB) | Coils (LSB first) |
| --- | --- | --- | --- |
| 1 | CD | 1100 1101 | 20=1, 21=0, 22=1, 23=1, 24=0, 25=0, 26=1, 27=1 |
| 2 | 6B | 0110 1011 | 28=1, 29=1, 30=0, 31=1, 32=0, 33=1, 34=1, 35=0 |
| 3 | 05 | 0000 0101 | 36=1, 37=0, 38=1, remaining bits zero-padded |

**Example: FC 05, Write Single Coil**

```text
Request PDU : 05 | 00 AC | FF 00      -> coil at address 0x00AC ON
              (use 00 00 for OFF; any other value is illegal)
Response PDU: 05 | 00 AC | FF 00      -> echo of the request
```

**Example: FC 06, Write Single Register**

```text
Request PDU : 06 | 00 01 | 00 03      -> register 1 = 0x0003
Response PDU: 06 | 00 01 | 00 03      -> echo
```

**Example: FC 16, Write Multiple Registers**

```text
Request PDU : 10 | 00 01 | 00 02 | 04 | 00 0A 01 02
              FC   start    qty     byte  value1 value2
                                    count
Response PDU: 10 | 00 01 | 00 02
```

**Example: FC 22, Mask Write Register**

The server computes:

$$R_{new} = (R_{current} \;\&\; AND_{mask}) \;|\; (OR_{mask} \;\&\; \sim AND_{mask})$$

```text
Request PDU : 16 | 00 04 | 00 F2 | 00 25
Current value 0x0012 -> new value 0x0017
```

This changes selected bits without a read-modify-write race between two clients.

**Example: FC 43 / MEI 0x0E, Read Device Identification**

```text
Request PDU : 2B | 0E | 01 | 00
              FC   MEI  Read   Object ID 0
                   type code 01 = basic stream
```

The basic category returns VendorName (object 0), ProductCode (object 1) and MajorMinorRevision (object 2). Regular and extended categories return more strings, such as ProductName and ModelName.

**FC 08 Diagnostics (serial line only)** uses a two-byte sub-function code. Commonly used sub-functions are:

| Sub-function | Purpose |
| --- | --- |
| 0x0000 | Return Query Data (loopback test) |
| 0x0001 | Restart Communications Option |
| 0x0004 | Force Listen Only Mode |
| 0x000A | Clear Counters and Diagnostic Register |
| 0x000B / 0x000C | Return Bus Message Count / Bus Communication Error (CRC) Count |

Treat FC 08, sub-function 0x0004, as an operational risk. A device in Listen Only Mode stops responding until it is restarted.

#### Exception Responses

If a request is well formed but cannot be executed, the server returns the function code with the most significant bit set, followed by one exception code byte.

```text
Request PDU : 03 | 00 6B | 00 03
Response PDU: 83 | 02                 (Illegal Data Address)
```

| Code | Name | Typical cause |
| --- | --- | --- |
| 01 | Illegal Function | Function code not supported by the device |
| 02 | Illegal Data Address | Address or address+quantity outside the device's mapped range |
| 03 | Illegal Data Value | Invalid quantity, malformed length, or value not allowed |
| 04 | Server Device Failure | Unrecoverable error while performing the action |
| 05 | Acknowledge | Request accepted, long processing time, poll for completion |
| 06 | Server Device Busy | Server busy, retry later |
| 07 | Negative Acknowledge | Program function cannot be performed |
| 08 | Memory Parity Error | Extended-memory parity error (file record functions) |
| 0A | Gateway Path Unavailable | Gateway misconfigured or overloaded |
| 0B | Gateway Target Device Failed to Respond | No response from the device behind the gateway |

The distinction between "no response" and "exception response" matters for diagnosis. An exception means the server is alive and understood the framing. A timeout means a physical, addressing, timing or framing problem.

### Modbus RTU

#### Serial Physical Layer

Modbus RTU runs over **RS-485** (EIA/TIA-485), a differential multidrop serial standard, or point-to-point **RS-232**.

**RS-485 2-wire guidelines**

- **Topology:** a daisy-chained bus (line), not a star. Keep stubs very short.
- **Termination:** a 120 Ω resistor at each end of the bus, and only at the two ends.
- **Biasing:** a fail-safe bias network (pull-up on one line, pull-down on the other, typically in the 450-650 Ω range in the Modbus serial line specification) at one point on the bus, so an idle bus has a defined state. Many masters or converters include it. [Unverified] Confirm resistor values against the device and converter manuals.
- **Common reference:** connect a signal common/ground (a third conductor, or the cable shield terminated according to the manufacturer's guidance) to limit common-mode voltage differences.
- **Cable:** shielded twisted pair, characteristic impedance near 120 Ω. The specification gives about 1000 m at 9600 bit/s, and usable length decreases at higher rates.
- **Node count:** a standard RS-485 driver supports 32 unit loads per segment. Larger networks need repeaters or fractional-unit-load transceivers.
- **Labelling:** vendors label the data lines A/B, D0/D1 or +/- inconsistently. If a link is silent after wiring, swapping the pair is a normal first check.
- **Half-duplex:** only one device drives the bus at a time. A 4-wire (full-duplex) variant is defined but rare.

#### Character Format and Serial Parameters

A Modbus RTU character is 11 bits on the wire:

| Bits | Content |
| --- | --- |
| 1 | Start bit |
| 8 | Data bits, least significant bit first |
| 1 | Parity bit (even by default, or odd) |
| 1 | Stop bit |

If no parity is used, the specification requires **two stop bits** so the character stays 11 bits long. In practice many devices accept 8N1 (10-bit characters). Both ends must be configured identically.

- **Baud rate:** the specification requires 9600 and 19200 bit/s support, with 19200 as the default. Devices commonly offer 1200 to 115200 bit/s.
- **Parity default:** Even.

$$T_{char} = \frac{11}{B}$$

where $B$ is the baud rate in bit/s.

#### Frame Format and Timing

An RTU frame is delimited only by **silent intervals** on the line, with no start or end characters:

```text
| Silent >= 3.5 char | Address (1 B) | Function (1 B) | Data (n B) | CRC (2 B) | Silent >= 3.5 char |
```

- A frame must be sent as a continuous stream. A gap between characters longer than **1.5 character times** ($t_{1.5}$) marks the frame as incomplete, and the receiver discards it.
- A silent interval of at least **3.5 character times** ($t_{3.5}$) marks the end of a frame and permits the next one to start.
- For baud rates above 19200 the specification fixes the timers at $t_{1.5} = 750\ \mu s$ and $t_{3.5} = 1.75\ ms$, because character-based timing becomes impractically short.

$$t_{3.5} = 3.5 \cdot T_{char} \quad (B \le 19200)$$

| Baud rate | $T_{char}$ | $t_{1.5}$ used | $t_{3.5}$ used |
| --- | --- | --- | --- |
| 4800 | 2.292 ms | 3.438 ms | 8.021 ms |
| 9600 | 1.146 ms | 1.719 ms | 4.010 ms |
| 19200 | 0.573 ms | 0.859 ms | 2.005 ms |
| 38400 | 0.286 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |
| 57600 | 0.191 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |
| 115200 | 0.096 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |

Software on a general-purpose operating system often cannot guarantee these timings. USB-to-serial adapters and OS buffering add latency (for example, an adapter's latency timer or driver buffering) and can break the inter-character rule. Implementations commonly use relaxed timeouts or hardware UARTs with idle-line detection. Behavior varies by adapter, driver and OS.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 336" width="100%" role="img" aria-label="Modbus RTU and Modbus TCP frame layouts (svg_diagram)">
<title>Modbus RTU and Modbus TCP Frame Layouts (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Modbus RTU and Modbus TCP Frame Layouts (svg_diagram)</text>
<text x="20" y="56" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Modbus RTU ADU (serial line)</text>
<rect x="20" y="66" width="70" height="44" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<text x="55" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Silence</text>
<rect x="90" y="66" width="90" height="44" fill="#1565c0" stroke="#0d47a1" />
<text x="135" y="92" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Address 1 B</text>
<rect x="180" y="66" width="90" height="44" fill="#2e7d32" stroke="#1b5e20" />
<text x="225" y="92" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Function 1 B</text>
<rect x="270" y="66" width="300" height="44" fill="#43a047" stroke="#1b5e20" />
<text x="420" y="92" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Data (0 to 252 B)</text>
<rect x="570" y="66" width="120" height="44" fill="#c62828" stroke="#8e0000" />
<text x="630" y="92" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">CRC-16 2 B</text>
<rect x="690" y="66" width="70" height="44" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<text x="725" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Silence</text>
<path d="M180 120 v6 H570 v-6" fill="none" stroke="currentColor" />
<text x="375" y="140" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">PDU (max 253 B)</text>
<path d="M90 148 v6 H690 v-6" fill="none" stroke="currentColor" />
<text x="390" y="168" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">ADU (max 256 B = 1 + 253 + 2), frame ends at 3.5 character silence</text>
<text x="20" y="206" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Modbus TCP ADU (TCP port 502)</text>
<rect x="20" y="216" width="90" height="44" fill="#6a1b9a" stroke="#4a148c" />
<text x="65" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">Trans. ID 2 B</text>
<rect x="110" y="216" width="90" height="44" fill="#8e24aa" stroke="#4a148c" />
<text x="155" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">Proto ID 2 B</text>
<rect x="200" y="216" width="90" height="44" fill="#6a1b9a" stroke="#4a148c" />
<text x="245" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">Length 2 B</text>
<rect x="290" y="216" width="80" height="44" fill="#1565c0" stroke="#0d47a1" />
<text x="330" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">Unit ID 1 B</text>
<rect x="370" y="216" width="90" height="44" fill="#2e7d32" stroke="#1b5e20" />
<text x="415" y="242" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Function 1 B</text>
<rect x="460" y="216" width="300" height="44" fill="#43a047" stroke="#1b5e20" />
<text x="610" y="242" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Data (0 to 252 B)</text>
<path d="M20 270 v6 H370 v-6" fill="none" stroke="currentColor" />
<text x="195" y="290" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">MBAP header (7 B)</text>
<path d="M370 270 v6 H760 v-6" fill="none" stroke="currentColor" />
<text x="565" y="290" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">PDU (max 253 B)</text>
<path d="M20 298 v6 H760 v-6" fill="none" stroke="currentColor" />
<text x="390" y="320" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">ADU (max 260 B = 7 + 253), no CRC: TCP and Ethernet provide error detection</text>
</svg>

#### Addressing and Broadcast

| Address | Meaning |
| --- | --- |
| 0 | Broadcast. All servers act on the request, **none respond**. Only write functions are meaningful. |
| 1-247 | Individual server addresses. |
| 248-255 | Reserved. |

After a broadcast, the client must wait for a **turnaround delay** (typically 100-200 ms) before sending the next request, so all servers can finish processing. A server never answers a broadcast, even with an exception.

#### CRC-16 Calculation

The CRC is a 16-bit cyclic redundancy check computed over the address, function code and data bytes:

- Polynomial $x^{16}+x^{15}+x^{2}+1$ (`0x8005`), used in reflected form as `0xA001`.
- Initial value `0xFFFF`.
- The 16-bit result is appended **low byte first**.
- Running the CRC over the complete frame including its CRC bytes yields `0x0000` for an error-free frame.

**Example: C implementation**

```c
#include <stdint.h>
#include <stddef.h>

uint16_t modbus_crc16(const uint8_t *buf, size_t len)
{
    uint16_t crc = 0xFFFF;
    for (size_t i = 0; i < len; i++) {
        crc ^= buf[i];
        for (int bit = 0; bit < 8; bit++) {
            if (crc & 0x0001) crc = (crc >> 1) ^ 0xA001;
            else              crc >>= 1;
        }
    }
    return crc;
}

/* Append to a frame of n bytes: */
/* crc = modbus_crc16(frame, n); */
/* frame[n]   = crc & 0xFF;   (low byte first) */
/* frame[n+1] = crc >> 8;                      */
```

Table-driven implementations (256-entry lookup) trade memory for speed on small microcontrollers.

**Example: complete RTU request and response**

Read 3 holding registers starting at PDU address 107 from server address 17 (`0x11`):

```text
Request : 11 03 00 6B 00 03 76 87
|  |  |---| |---| |---|
|  |  start  qty   CRC (0x8776, sent low byte first)
|  function 03
          server address 17

Response: 11 03 06 AE 41 56 52 43 40 49 AD
|  |  |  |---| |---| |---| |---|
|  |  |  reg107 reg108 reg109 CRC (0xAD49, sent low byte first)
|  |  byte count = 6
|  function 03
          server address 17
```

**Output:** register 107 = `0xAE41` (44609), register 108 = `0x5652` (22098), register 109 = `0x4340` (17216).

#### Server Processing Flow

```mermaid
flowchart TD
    A["Idle: receive frame, end on 3.5 character silence"] --> B{"CRC valid?"}
    B -- No --> A
    B -- Yes --> C{"Address is mine or 0?"}
    C -- No --> A
    C -- Yes --> D{"Function code supported?"}
    D -- No --> E["Exception 01"]
    D -- Yes --> F{"Address and quantity valid?"}
    F -- No --> G["Exception 02 or 03"]
    F -- Yes --> H["Execute request"]
    H --> I{"Execution failed?"}
    I -- Yes --> J["Exception 04"]
    I -- No --> K{"Broadcast request?"}
    K -- Yes --> A
    K -- No --> L["Send normal response"]
    E --> M{"Broadcast request?"}
    G --> M
    J --> M
    M -- Yes --> A
    M -- No --> N["Send exception response"]
    L --> A
    N --> A
```

Frames with a bad CRC, or addressed to another server, are discarded silently. The client detects the failure only through its **response timeout**.

#### Client Behavior: Timeouts and Retries

- **Response timeout:** the time the client waits after sending a request. It must cover request time on the wire, server processing time and response time. Typical values range from tens of milliseconds to a few seconds. Slow devices and large reads need longer values.
- **Retries:** commonly 1-3 retries on timeout or CRC failure. Reads are safe to repeat. Repeating a write is safe only if it is idempotent, so be careful with relative commands such as increments.
- **One outstanding request:** serial Modbus is strictly one transaction at a time on a bus. There is exactly one client (master) per RS-485 segment.

#### Timing Model and Polling Cycle

The time of one RTU transaction is:

$$T_{txn} = \frac{11\,(N_{req}+N_{resp})}{B} + 2\,t_{3.5} + t_{proc}$$

where $N_{req}$ and $N_{resp}$ are the frame sizes in bytes, and $t_{proc}$ is the server's processing time. The polling cycle for $N$ servers is:

$$T_{poll} = \sum_{i=1}^{N} T_{txn,i}$$

**Example: polling 10 devices, 10 holding registers each**

A FC 03 read of 10 registers has a request of 8 bytes and a response of $1+1+1+20+2 = 25$ bytes. Assume $t_{proc} = 5\ ms$.

| Baud rate | Frame time | $2\,t_{3.5}$ | $t_{proc}$ | $T_{txn}$ | $T_{poll}$ (10 devices) |
| --- | --- | --- | --- | --- | --- |
| 19200 | 18.91 ms | 4.01 ms | 5 ms | 27.9 ms | 279 ms |
| 115200 | 3.15 ms | 3.50 ms | 5 ms | 11.7 ms | 117 ms |

**Output:** a 6× faster baud rate shortens the cycle only about 2.4×, because silent intervals and server processing time do not scale with baud rate. Larger block reads and fewer devices per segment improve throughput more than higher baud rates.

**Payload efficiency** of a response reading $n$ registers:

$$\eta = \frac{2n}{5+2n}$$

This gives 28.6% for $n=1$ and 98.0% for $n=125$. Reading contiguous blocks in one request is much more efficient than reading registers individually.

#### Modbus ASCII (Brief)

- A frame starts with `:` (0x3A) and ends with CR LF.
- Each byte is sent as two ASCII hexadecimal characters.
- Error check is an 8-bit **LRC** (two's complement of the sum of the data bytes).
- Characters are 7 data bits, and gaps of up to about 1 second between characters are tolerated.
- It uses twice as many characters as RTU for the same data, but its relaxed timing suits slow or unreliable links.

### Modbus TCP

#### TCP/IP Encapsulation

Modbus TCP carries the unchanged PDU inside a TCP stream. The server listens on **TCP port 502**. The serial address and CRC are replaced by a 7-byte **MBAP header (Modbus Application Protocol header)**.

| Field | Size | Description |
| --- | --- | --- |
| Transaction Identifier | 2 B | Chosen by the client and echoed by the server. Used to match responses to requests. |
| Protocol Identifier | 2 B | Always `0x0000` for Modbus. |
| Length | 2 B | Number of following bytes: Unit Identifier + PDU. |
| Unit Identifier | 1 B | Addresses a serial server behind a gateway. Not significant for devices addressed directly by IP address. |
| PDU | n B | Function code and data, identical to RTU. |

$$L_{MBAP} = 1 + N_{PDU}$$

**Unit Identifier:** the implementation guide recommends `0xFF` when the field is not used. In practice, many devices accept any value, some require `0x00` or `0x01`, and some validate it. Check the device manual.

**Example: Modbus TCP read of 3 holding registers from address 107, Unit ID 17**

```text
Request : 00 01 | 00 00 | 00 06 | 11 | 03 00 6B 00 03
          TID     PID     Length  Unit  PDU
Response: 00 01 | 00 00 | 00 09 | 11 | 03 06 AE 41 56 52 43 40
```

The request length is $1 + 5 = 6$ and the response length is $1 + 1 + 1 + 6 = 9$.

**Example: Modbus TCP exception response**

```text
Response: 00 02 | 00 00 | 00 03 | 11 | 83 02
```

```mermaid
sequenceDiagram
    participant C as Client (PLC)
    participant S as Server (Device)
    C->>S: TCP connect to port 502
    S-->>C: Connection accepted
    C->>S: MBAP TID 1, FC 03 read request
    S-->>C: MBAP TID 1, FC 03 response with data
    C->>S: MBAP TID 2, FC 06 write request
    S-->>C: MBAP TID 2, FC 06 echo response
    C->>S: MBAP TID 3, FC 03 read illegal address
    S-->>C: MBAP TID 3, exception FC 83 code 02
    C->>S: TCP close (or keep connection open)
```

#### Error Detection

There is no Modbus CRC in Modbus TCP. Integrity depends on the Ethernet frame check sequence and the TCP checksum. Because TCP guarantees ordered delivery or connection failure, a Modbus TCP client does not need to handle garbled frames. It does need to handle **timeouts, connection resets and stale responses**.

#### Connection Management Practices

- **Use persistent connections.** Opening and closing a TCP connection per request adds latency and exhausts server connection tables and TIME_WAIT sockets.
- **Disable Nagle's algorithm** (`TCP_NODELAY`) on the client socket so small requests are sent immediately.
- **Check the Transaction ID** on every response. After a timeout, a late response can arrive and be mistaken for the answer to a later request. Many clients close and reopen the connection after a timeout.
- **Pipelining:** the specification allows a client to have multiple requests outstanding, matched by Transaction ID. Many devices handle only one request at a time. Behavior varies by device.
- **Respect server connection limits.** Embedded devices often allow only a small number of simultaneous client connections, and the limit is device-specific.
- **Reconnect with back-off** after connection loss, and use TCP keep-alive or an application heartbeat to detect dead peers.
- **Multiple clients** (for example a PLC, SCADA and a historian) can access the same server, but writes from different clients can conflict. Define which client owns which writable registers.

#### Performance Model

Transaction time on a switched LAN is approximately:

$$T_{txn} \approx RTT + t_{proc}$$

Network round-trip time $RTT$ is usually well below a millisecond on an unloaded LAN, so the server's processing time and stack latency typically dominate. [Inference] Typical device response times range from a few milliseconds to tens of milliseconds. Actual values depend on the device and must be measured. Modbus TCP over standard Ethernet has no determinism guarantee, because there is no bounded latency under congestion.

#### Gateways Between Modbus TCP and Modbus RTU

A gateway lets TCP clients reach serial devices. It maps the **Unit Identifier** to the **serial address**, strips the MBAP header, appends a CRC and forwards the RTU frame. It performs the reverse for the response.

```mermaid
flowchart LR
    CL["Client: PLC or SCADA"] -->|"Modbus TCP, Unit ID 3"| GW["Gateway: TCP to RTU"]
    GW -->|"RTU frame, address 3"| BUS["RS-485 bus"]
    BUS --> D1["Device address 1"]
    BUS --> D2["Device address 2"]
    BUS --> D3["Device address 3"]
```

- The serial side handles **one transaction at a time**. The gateway queues concurrent TCP requests, so TCP-side latency grows with the number of clients and the serial response times.
- If no serial device answers, a gateway returns **Exception 0B** (Gateway Target Device Failed to Respond). If the gateway path cannot be used, it returns **Exception 0A**.
- Serial parameters (baud rate, parity, stop bits) and the response timeout are configured in the gateway.
- Some gateways forward the serial frame untouched inside a TCP stream ("RTU over TCP"). This is non-standard, has no MBAP header and is not interoperable with standard Modbus TCP clients.

### Comparison of Modbus RTU and Modbus TCP

| Aspect | Modbus RTU | Modbus TCP |
| --- | --- | --- |
| Medium | RS-485 / RS-232 | Ethernet (TCP/IP) |
| Topology | Multidrop bus, single client | Switched network, multiple clients |
| Addressing | 1-247 serial address | IP address + port 502 + Unit ID |
| Maximum ADU | 256 B | 260 B |
| Error detection | CRC-16 | TCP checksum, Ethernet FCS |
| Framing | Silence of 3.5 characters | MBAP Length field |
| Speed | Typically 9.6-115.2 kbit/s | 10/100/1000 Mbit/s link rates |
| Concurrent transactions | One per bus | Multiple connections, possibly pipelined |
| Cable distance | Up to about 1000 m | 100 m per copper segment, longer via fiber or switches |
| Cost and wiring | Low, simple twisted pair | Higher per node, standard Ethernet infrastructure |
| Security | None | None (TLS in Modbus TCP Security) |
| Determinism | Predictable timing on a single bus | Not guaranteed on standard Ethernet |

### PLC Integration

#### Roles

- **PLC as client:** polls VFDs, meters, remote I/O and sensors over RTU or TCP.
- **PLC as server:** exposes a block of its memory as holding registers or coils to SCADA, HMI or another PLC.
- **PLC with gateway:** bridges serial devices onto Ethernet (see the gateway section).

Implementation differs by platform. Examples include Siemens `MB_CLIENT`/`MB_SERVER` (Modbus TCP) and `Modbus_Master`/`Modbus_Comm_Load` (RTU with a serial communication module), Schneider controllers with native Modbus support, and CODESYS-based controllers with a Modbus configurator. Many other platforms provide function blocks, add-on instructions or configuration tools. Instruction names, parameters and limits are vendor- and version-specific, so check the controller's documentation.

#### Mapping to Controller Memory

- Keep the register map **documented and stable**: address, name, data type, scaling, units, access (R/W) and valid range.
- Group data that is read together in **contiguous blocks**, so a single FC 03 request retrieves it.
- Separate **fast** data (process values, setpoints) from **slow** data (configuration, diagnostics), and poll them at different rates.
- Use FC 16 (or FC 23) to write related setpoints together. Values in one PDU are applied by the server as one request, but the specification does not guarantee atomicity across several separate requests. [Unverified] Atomicity within a single request depends on the device implementation.
- Use a **heartbeat/watchdog register** that the client increments or toggles periodically, so a server can detect loss of communications and enter a safe state.
- Treat 32-bit and floating-point values as two-register units, and read them in one request to avoid inconsistent halves.

**Example: pseudocode for a sequential poll with timeout and retry (IEC 61131-3 Structured Text)**

```iecst
(* Pseudocode: function block names and parameters are vendor specific *)
CASE state OF
  0: (* select next device *)
     dev := dev + 1;
     IF dev > NUM_DEVICES THEN dev := 1; END_IF;
     retries := 0;
     state := 1;

  1: (* send request *)
     mbRead(REQ   := TRUE,
            UNIT  := cfg[dev].unit,
            START := cfg[dev].start,
            COUNT := cfg[dev].count);
     tmo(IN := TRUE, PT := cfg[dev].timeout);
     state := 2;

  2: (* wait for completion *)
     IF mbRead.DONE THEN
        data[dev] := mbRead.DATA;  ok[dev] := TRUE;
        tmo(IN := FALSE);  state := 0;
     ELSIF mbRead.ERROR OR tmo.Q THEN
        retries := retries + 1;
        tmo(IN := FALSE);  mbRead(REQ := FALSE);
        IF retries > MAX_RETRIES THEN
           ok[dev] := FALSE;  state := 0;   (* mark device offline, continue *)
        ELSE
           state := 1;
        END_IF;
     END_IF;
END_CASE;
```

Modbus communication runs asynchronously from the PLC scan cycle. Data read by the communication task can change between program scans, so copy a coherent snapshot into working variables once per scan if related values must be consistent.

### Client Code Examples

**Example: raw Modbus TCP client in Python (no external libraries)**

```python
import socket
import struct

def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("connection closed by server")
        buf += chunk
    return buf

def read_holding_registers(host, unit, start, count, port=502, tid=1, timeout=2.0):
    pdu = struct.pack(">BHH", 0x03, start, count)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        s.sendall(mbap + pdu)
        rtid, pid, length, runit = struct.unpack(">HHHB", recv_exact(s, 7))
        body = recv_exact(s, length - 1)
    if rtid != tid or pid != 0:
        raise ValueError("unexpected transaction or protocol identifier")
    fc = body[0]
    if fc & 0x80:
        raise RuntimeError(f"Modbus exception code {body[1]:02X}")
    byte_count = body[1]
    return list(struct.unpack(">" + "H" * (byte_count // 2), body[2:2 + byte_count]))

regs = read_holding_registers("192.168.1.10", unit=17, start=107, count=3)
print(regs)   # e.g. [44609, 22098, 17216]

# Decode two registers as a high-word-first IEEE 754 float
value = struct.unpack(">f", struct.pack(">HH", 0x42F6, 0xE979))[0]   # ~123.456
```

**Example: raw Modbus RTU client with `pyserial`**

```python
import serial
import struct

def crc16(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def rtu_read_holding(ser, unit, start, count):
    req = struct.pack(">BBHH", unit, 0x03, start, count)
    req += struct.pack("<H", crc16(req))          # CRC low byte first
    ser.reset_input_buffer()
    ser.write(req)
    ser.flush()
    head = ser.read(5)                            # exception frame is 5 bytes long
    if len(head) < 5:
        raise TimeoutError("no response")
    if head[1] & 0x80:
        resp = head
    else:
        resp = head + ser.read(5 + 2 * count - 5)
    if crc16(resp[:-2]) != struct.unpack("<H", resp[-2:])[0]:
        raise ValueError("CRC error")
    if resp[1] & 0x80:
        raise RuntimeError(f"Modbus exception code {resp[2]:02X}")
    n = resp[2]
    return list(struct.unpack(">" + "H" * (n // 2), resp[3:3 + n]))

ser = serial.Serial("/dev/ttyUSB0", baudrate=19200, bytesize=8,
                    parity=serial.PARITY_EVEN, stopbits=1, timeout=1.0)
print(rtu_read_holding(ser, unit=17, start=107, count=3))
```

**Example: `pymodbus` library**

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.1.10", port=502, timeout=3)
client.connect()
rr = client.read_holding_registers(107, count=3, slave=17)   # keyword may be device_id in newer releases
if rr.isError():
    print("Modbus error:", rr)
else:
    print(rr.registers)
client.close()
```

The `pymodbus` API changes between major and minor releases (for example, the name of the unit/slave keyword argument and the serial client's framer option). Check the installed version's documentation.

**Example: `libmodbus` (C)**

```c
#include <modbus.h>
#include <stdio.h>
#include <errno.h>

int main(void)
{
    modbus_t *ctx = modbus_new_tcp("192.168.1.10", 502);
    /* RTU alternative: modbus_new_rtu("/dev/ttyUSB0", 19200, 'E', 8, 1); */
    modbus_set_slave(ctx, 17);
    if (modbus_connect(ctx) == -1) {
        fprintf(stderr, "connect failed: %s\n", modbus_strerror(errno));
        modbus_free(ctx);
        return 1;
    }
    uint16_t regs[3];
    int rc = modbus_read_registers(ctx, 107, 3, regs);
    if (rc == -1)
        fprintf(stderr, "read failed: %s\n", modbus_strerror(errno));
    else
        printf("%u %u %u\n", regs[0], regs[1], regs[2]);
    modbus_close(ctx);
    modbus_free(ctx);
    return 0;
}
```

**Example: `mbpoll` command-line tool**

```bash
# Modbus TCP: read 3 holding registers (type 4), starting at reference 108 (PDU address 107)
mbpoll -m tcp -a 17 -t 4 -r 108 -c 3 192.168.1.10

# Modbus RTU: same read over a serial port, 19200 baud, even parity
mbpoll -m rtu -a 17 -b 19200 -P even -d 8 -s 1 -t 4 -r 108 -c 3 /dev/ttyUSB0
```

`mbpoll` numbers references from 1 by default, and has an option to use zero-based PDU addressing instead. Option names and defaults can differ between versions.

### Security Considerations

Classic Modbus RTU and Modbus TCP have **no authentication, authorization or encryption**. Any device that can reach port 502, or physically access an RS-485 bus, can read values and issue write commands. There is no protocol-level way to distinguish a legitimate client from an attacker.

**Typical risks**

- Unauthorized writes to coils and registers, which can change setpoints or start and stop equipment.
- Reconnaissance with FC 43 (Device Identification) or FC 17 (Report Server ID).
- Denial of service through connection exhaustion or through FC 08 sub-function 0x0004 (Force Listen Only Mode).
- Replay and man-in-the-middle manipulation, since messages are cleartext.

**Mitigations**

- Never expose port 502 to the Internet. Place Modbus devices in dedicated network zones behind firewalls, following IEC 62443 zone and conduit principles.
- Allow-list client IP addresses on devices and firewalls.
- Use industrial firewalls or deep packet inspection that can filter by function code and address range, for example allowing read functions from SCADA and blocking writes except from the controlling PLC.
- Use VPNs or secure gateways for remote access.
- **Modbus TCP Security** (the Modbus Organization's TLS-based specification) uses port 802, TLS with mutual X.509 certificate authentication, and role-based authorization carried in certificates. [Inference] Adoption is far lower than that of classic Modbus TCP, so many installed devices do not support it.
- Restrict physical access to serial buses and enclosures, and log and monitor Modbus traffic for unexpected function codes or sources.

### Troubleshooting

#### Common Faults

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| RTU: no response at all | Wrong baud rate, parity or stop bits; wrong server address; swapped A/B lines; missing common reference | Match the serial settings on both ends, swap the data pair, verify the address |
| RTU: intermittent timeouts | Missing termination or biasing, noise, duplicate addresses, timeout too short | Termination at both ends only, shield grounding, unique addresses, increase timeout |
| RTU: CRC errors | Electrical noise, parity or character-format mismatch, timing violations from USB adapters | Cable routing away from power cables, serial format, adapter latency settings |
| Exception 01 | Function code not supported | Device manual, try FC 03 instead of FC 04 or the reverse |
| Exception 02 | Address or address range not mapped; off-by-one | PDU versus reference address, quantity versus the end of the mapped block |
| Exception 03 | Invalid quantity, value or length | Quantity limits (125 / 123 / 2000 / 1968), write value ranges |
| Exception 04 or 06 | Device fault or busy | Device state, reduce poll rate |
| Values appear scaled or wrong | Data type, scaling, signed/unsigned or word-order mismatch | Register map, word order of multi-register types |
| TCP: connection refused or reset | Firewall, wrong IP or port, server connection limit reached | Port 502 reachability, close idle connections, other clients |
| TCP: responses mismatch requests | Late response after a timeout, reused connection | Check the Transaction ID, reconnect after a timeout |
| Gateway Exception 0B | Serial device offline or serial settings wrong on the gateway | Gateway serial parameters, serial bus health, gateway timeout |
| Slow polling | Reading registers individually, too many devices on one bus, high timeouts for dead devices | Use block reads, split buses, shorten timeout for known offline devices |

#### Tools

- **Wireshark** decodes Modbus TCP (display filters `mbtcp` and `modbus`, or `tcp.port == 502`).
- **Serial protocol analyzers or logic analyzers** show RTU frames and timing on RS-485.
- **Master/slave simulators** such as Modbus Poll, Modbus Slave, `mbpoll` and `pymodbus` simulators emulate a client or server for isolation testing.
- **FC 08 sub-function 0x0000** (Return Query Data) provides a loopback test of the communication path on serial devices that support it.

#### Commissioning Checklist

1. Obtain the device's register map and confirm its addressing base (zero-based PDU versus one-based reference).
2. Verify serial parameters (baud rate, parity, stop bits) or IP settings (address, subnet, Unit ID).
3. Confirm unique addresses on an RTU bus, with termination at both ends and biasing at one point.
4. Test with a simple read of a known register using a laptop tool before connecting the PLC.
5. Verify data types, word order, scaling and units against known physical values.
6. Set response timeouts, retries and offline-device handling in the PLC program.
7. Measure the real polling cycle time and confirm it meets the process requirement.
8. Test failure behavior (cable removal, device power-off) and confirm that the PLC marks data invalid and enters a safe state.

### Limitations and Design Trade-offs

- **No security:** see the security section.
- **Polling only:** no events, no change notification and no time stamps. Fast changes between polls are missed.
- **Weak data typing:** no standard layout for floats, strings or structures, so each device needs its own register map.
- **No discovery or self-description:** FC 43 returns only a few identification strings.
- **Limited real-time behavior:** serial throughput is bounded by baud rate, silent intervals and device latency. Modbus TCP has no deterministic latency guarantee. For tight motion or hard real-time control, protocols with scheduled delivery are used instead.
- **Interoperability gaps:** implementation differences exist (Unit ID handling, supported function codes, address mapping, word order, number of connections). Always verify against the device documentation and test with the actual hardware. Behavior varies by vendor and firmware.
- **Strengths:** low implementation cost, a very large installed base, easy troubleshooting with common tools, and a stable specification.

**Key Points**

- Modbus is a client/server, request/response protocol. The PDU (function code + data) is identical on all transports.
- The data model consists of coils, discrete inputs, input registers and holding registers. PDU addresses are zero-based, while documentation often uses one-based references such as `40001`.
- Modbus RTU frames are delimited by 3.5-character silences, protected by a CRC-16 sent low byte first, and addressed with serial addresses 1-247 (0 is broadcast, with no response).
- Modbus TCP uses a 7-byte MBAP header (Transaction ID, Protocol ID 0, Length, Unit ID), port 502, and no application CRC.
- Quantity limits derive from the 253-byte PDU: 125 registers per read, 123 per write, 2000 coils per read and 1968 per write.
- Exception responses (function code + 0x80 and an exception code) distinguish a live server that rejected a request from a communication failure (timeout).
- Serial throughput depends heavily on silent intervals and device processing time, so reading contiguous blocks matters more than raising the baud rate.
- Multi-register types, word order, scaling and addressing base are not defined by the protocol and must be taken from each device's register map.
- Classic Modbus has no authentication or encryption, so network segmentation, firewalls and function-code filtering are required in practice.

**Conclusion**

Modbus RTU and Modbus TCP give PLC systems a simple, universally supported way to exchange register and coil data with field devices and supervisory systems. RTU suits low-cost, long multidrop RS-485 runs with a single client. TCP suits Ethernet networks with multiple clients. Reliable deployments depend on correct physical wiring and termination, matching serial or IP parameters, a verified register map (addressing base, data types, word order, scaling), well-chosen timeouts and block sizes, and network-level security controls because the protocol has none of its own.

**Related Topics**

- Modbus TCP Security (TLS, X.509 certificates, role-based authorization)
- RS-485 physical layer design: termination, biasing, grounding and surge protection
- Modbus gateways and protocol converters (TCP/RTU, Modbus to PROFIBUS, PROFINET or EtherNet/IP)
- Modbus ASCII and RTU-over-TCP variants
- Modbus register map design and documentation practices
- IEEE 754 float handling and endianness in industrial protocols
- PLC communication function blocks for Modbus (Siemens, Schneider, CODESYS, Rockwell)
- Industrial Ethernet protocols: EtherNet/IP, PROFINET, EtherCAT and OPC UA
- Network segmentation and IEC 62443 for OT networks
- Modbus traffic analysis with Wireshark and serial analyzers
- Simulating Modbus devices for testing (`pymodbus`, ModRSsim2, Modbus Slave)
- Polling strategy, scan-time impact and data consistency in PLC programs