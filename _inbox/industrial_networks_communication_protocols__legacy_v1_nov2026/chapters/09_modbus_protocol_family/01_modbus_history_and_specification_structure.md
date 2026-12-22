## Modbus History and Specification Structure

### Overview

Modbus is an application-layer messaging protocol (OSI layer 7) that provides client/server communication between devices connected on different types of buses or networks. It was created in 1979 by Modicon for its programmable logic controllers (PLCs). It is now one of the most widely deployed industrial protocols because its specification is simple, openly published, and royalty-free.

**Key Points**

- Modbus defines a **request/response transaction model** and a **simple data model** (four primary tables). It does not define a physical layer itself, though a serial line profile is standardized separately.
- The same Protocol Data Unit (PDU) is carried over multiple transports: serial lines (RTU/ASCII), TCP/IP, and, in legacy form, Modbus Plus.
- The specification is a **family of documents** maintained by the Modbus Organization, not a single monolithic standard.
- The simplicity that drove adoption also limits it: no native security (outside the newer Modbus/TCP Security profile), no device discovery, no time stamps, and no standardized semantic data types.

---

### Historical Background

#### Origins at Modicon

The first commercial PLC, the Modicon 084, appeared around 1968–1969. Through the 1970s, Modicon (a division of Gould Electronics from 1977) needed a way for PLCs to talk to programming terminals and to each other over serial links. Modbus was introduced in **1979** alongside the Modicon 584 PLC family as a master/slave messaging scheme for that purpose.

Design goals visible in the original protocol:

- **Minimal implementation cost**, so that it could be implemented on 8-bit microcontrollers with small memory.
- **Media independence** at the application layer, so the same request/response format works on RS-232, RS-485, and later Ethernet.
- **Register-oriented data model** mirroring how PLCs store I/O and variables (coils and holding registers).

#### Timeline

| Year (approx.) | Milestone |
| --- | --- |
| 1968–1969 | Modicon 084, the first commercial PLC |
| 1979 | Modbus introduced by Modicon (serial, master/slave) |
| 1980s | Modbus Plus (proprietary, token-passing network) developed by Modicon for higher-speed peer networks |
| 1989–1996 | Modicon's ownership passes to Schneider Electric through corporate acquisitions; Schneider becomes the steward of the protocol |
| 1999 | Modbus/TCP (Open Modbus/TCP Specification) published by Schneider Automation, mapping Modbus onto TCP/IP with the MBAP header |
| 2002–2004 | Modbus-IDA user group formed; **Modbus Organization** established (2004) and takes over the specification, which is published as open and royalty-free |
| 2004 | Modbus described in IEC PAS 62030 (Publicly Available Specification) [Unverified: current formal status of this IEC document] |
| 2006 | *Modbus Messaging on TCP/IP Implementation Guide V1.0b* and *Modbus over Serial Line Specification and Implementation Guide V1.02* published |
| 2012 | *Modbus Application Protocol Specification V1.1b3* published (the current core document) |
| 2018 | *Modbus/TCP Security Protocol Specification* published (TLS-based, port 802) |

**Key Points**

- Rights to the specification were transferred to the community-run Modbus Organization, which is why implementers do not pay licensing fees for the protocol itself.
- "Modbus Plus" is a **different, proprietary** network and is not part of the open Modbus specification set.
- Unofficial variants (Modbus RTU framing over TCP, Modbus over UDP) exist in the field but are **not part of the official specification set**.

---

### Specification Document Set

The official specification set is published by the Modbus Organization (modbus.org). Each document covers a distinct architectural layer.

| Document | Version | Scope |
| --- | --- | --- |
| **Modbus Application Protocol Specification** | V1.1b3 (2012) | Data model, PDU format, function codes, exception codes. Transport-independent core. |
| **Modbus Messaging on TCP/IP Implementation Guide** | V1.0b (2006) | MBAP header, TCP connection handling, port 502, gateway behavior |
| **Modbus over Serial Line Specification and Implementation Guide** | V1.02 (2006) | RTU and ASCII framing, CRC/LRC, timing, RS-485/RS-232 physical layer profile, addressing |
| **Modbus/TCP Security Protocol Specification** | 2018 release | TLS wrapping of Modbus/TCP, mutual authentication, role-based authorization (port 802) |

#### Layered View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus Specification Stack</title>
<rect x="0" y="0" width="720" height="440" fill="#ffffff" stroke="#cccccc" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus Specification Stack</text>
<rect x="180" y="50" width="360" height="62" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="76" text-anchor="middle" font-weight="bold" fill="#111111">Modbus Application Protocol V1.1b3</text>
<text x="360" y="96" text-anchor="middle" fill="#111111">Data model + PDU + Function codes + Exceptions</text>
<line x1="360" y1="112" x2="360" y2="132" stroke="#444444" stroke-width="2" />
<text x="372" y="127" fill="#444444">PDU (max 253 bytes)</text>
<rect x="20" y="136" width="210" height="150" fill="#dcfce7" stroke="#15803d" />
<text x="125" y="160" text-anchor="middle" font-weight="bold" fill="#111111">Serial Line V1.02</text>
<text x="125" y="182" text-anchor="middle" fill="#111111">Address byte + PDU</text>
<text x="125" y="202" text-anchor="middle" fill="#111111">RTU: CRC-16</text>
<text x="125" y="222" text-anchor="middle" fill="#111111">ASCII: LRC</text>
<text x="125" y="242" text-anchor="middle" fill="#111111">Master/slave, 1-247</text>
<text x="125" y="262" text-anchor="middle" fill="#111111">ADU max 256 bytes</text>
<rect x="255" y="136" width="210" height="150" fill="#fef9c3" stroke="#a16207" />
<text x="360" y="160" text-anchor="middle" font-weight="bold" fill="#111111">TCP/IP Guide V1.0b</text>
<text x="360" y="182" text-anchor="middle" fill="#111111">MBAP header (7 bytes) + PDU</text>
<text x="360" y="202" text-anchor="middle" fill="#111111">TCP port 502</text>
<text x="360" y="222" text-anchor="middle" fill="#111111">Transaction ID pipelining</text>
<text x="360" y="242" text-anchor="middle" fill="#111111">Unit ID for gateways</text>
<text x="360" y="262" text-anchor="middle" fill="#111111">ADU max 260 bytes</text>
<rect x="490" y="136" width="210" height="150" fill="#fee2e2" stroke="#b91c1c" />
<text x="595" y="160" text-anchor="middle" font-weight="bold" fill="#111111">Modbus/TCP Security</text>
<text x="595" y="182" text-anchor="middle" fill="#111111">TLS wrapper around TCP</text>
<text x="595" y="202" text-anchor="middle" fill="#111111">TCP port 802</text>
<text x="595" y="222" text-anchor="middle" fill="#111111">Mutual X.509 authentication</text>
<text x="595" y="242" text-anchor="middle" fill="#111111">Role-based authorization</text>
<text x="595" y="262" text-anchor="middle" fill="#111111">Same PDU inside</text>
<line x1="125" y1="286" x2="125" y2="320" stroke="#444444" stroke-width="2" />
<line x1="360" y1="286" x2="360" y2="320" stroke="#444444" stroke-width="2" />
<line x1="595" y1="286" x2="595" y2="320" stroke="#444444" stroke-width="2" />
<rect x="20" y="320" width="210" height="60" fill="#f3f4f6" stroke="#6b7280" />
<text x="125" y="346" text-anchor="middle" fill="#111111">RS-485 (2-wire) / RS-232</text>
<text x="125" y="366" text-anchor="middle" fill="#111111">UART framing</text>
<rect x="255" y="320" width="445" height="60" fill="#f3f4f6" stroke="#6b7280" />
<text x="477" y="346" text-anchor="middle" fill="#111111">Ethernet / IP networks</text>
<text x="477" y="366" text-anchor="middle" fill="#111111">TCP/IP stack</text>
<text x="360" y="414" text-anchor="middle" fill="#444444">One application layer, multiple transport mappings</text>
</svg>

#### Document Relationships

```mermaid
flowchart TD
    APP["Modbus Application Protocol V1.1b3<br/>Data model, PDU, function codes"]
    SER["Modbus over Serial Line V1.02<br/>RTU / ASCII, RS-485 profile"]
    TCP["Modbus Messaging on TCP/IP V1.0b<br/>MBAP header, port 502"]
    SEC["Modbus/TCP Security<br/>TLS, port 802"]
    APP -->|"PDU carried in serial ADU"| SER
    APP -->|"PDU carried in MBAP ADU"| TCP
    TCP -->|"wrapped in TLS"| SEC
```

---

### Core Concepts in the Application Protocol Specification

#### PDU and ADU

- **PDU (Protocol Data Unit):** the transport-independent part, consisting of a **function code (1 byte)** and **function data**.
- **ADU (Application Data Unit):** the PDU plus transport-specific fields.

| Transport | ADU Layout | Max ADU Size |
| --- | --- | --- |
| Serial (RTU) | Address (1) + PDU + CRC (2) | 256 bytes |
| TCP | MBAP header (7) + PDU | 260 bytes |

The maximum PDU size of 253 bytes is inherited from the original RS-485 limit:

$$253 = 256 - 1_{\text{address}} - 2_{\text{CRC}}$$

For TCP:

$$260 = 7_{\text{MBAP}} + 253$$

#### Client/Server Transaction Model

1. The **client** (historically "master") builds a request PDU containing a function code and parameters.
2. The **server** (historically "slave") processes the request and returns either a **normal response** (same function code) or an **exception response** (function code with the most significant bit set, i.e. $\text{FC} + 128$, followed by an exception code).

The Application Protocol V1.1b3 uses client/server terminology, while the serial line document uses master/slave [Inference: the Modbus Organization may have updated terminology in later revisions].

#### Data Model

Modbus defines four primary tables, which differ in element size and access:

| Primary Table | Object Type | Access | Typical Use |
| --- | --- | --- | --- |
| Discrete Inputs | Single bit | Read-only | Digital inputs from field |
| Coils | Single bit | Read-write | Digital outputs, flags |
| Input Registers | 16-bit word | Read-only | Analog inputs, measurements |
| Holding Registers | 16-bit word | Read-write | Setpoints, configuration, internal values |

**Key Points**

- The four tables are a **logical model**. How a device maps them to physical memory is vendor-defined, and the tables may overlap in the same memory.
- Protocol addresses are **zero-based, 16-bit** values (0–65535) inside the PDU.

#### Addressing Convention (Not Part of the Wire Protocol)

A legacy Modicon convention numbers references starting at 1 with a leading digit that indicates the table:

| Reference Range | Table |
| --- | --- |
| 00001–09999 | Coils |
| 10001–19999 | Discrete Inputs |
| 30001–39999 | Input Registers |
| 40001–49999 | Holding Registers |

A reference of `40001` corresponds to **PDU address 0** of the holding register table. Confusion between one-based documentation addresses and zero-based wire addresses is among the most common integration errors.

#### Data Encoding

- Addresses and data fields are transmitted **big-endian** (most significant byte first).
- A register is 16 bits. The specification does **not** define how 32-bit integers, 32-bit floats, 64-bit values, or strings span multiple registers, so **word order and byte order vary by vendor**. Always consult the device register map.

---

### Function Codes

#### Categories

| Category | Code Ranges | Meaning |
| --- | --- | --- |
| Public | 1–64, 73–99, 111–127 | Well-defined, validated by the Modbus Organization, unique, publicly documented |
| User-defined | 65–72, 100–110 | Vendor-specific; no Modbus Organization approval needed; not guaranteed unique |
| Reserved | Some codes in the public ranges (e.g. 8 sub-codes, 9, 10, 13, 14, 41, 42, 90, 91, 125, 126, 127) | Reserved for legacy products; avoid for new definitions |

Valid function codes fit in 7 bits (1–127); the high bit is used to flag exceptions.

#### Commonly Implemented Public Function Codes

| Code (Dec / Hex) | Name | Access | Notes |
| --- | --- | --- | --- |
| 01 / 0x01 | Read Coils | Bit | Up to 2000 coils |
| 02 / 0x02 | Read Discrete Inputs | Bit | Up to 2000 inputs |
| 03 / 0x03 | Read Holding Registers | Word | Up to 125 registers |
| 04 / 0x04 | Read Input Registers | Word | Up to 125 registers |
| 05 / 0x05 | Write Single Coil | Bit | Value 0xFF00 = ON, 0x0000 = OFF |
| 06 / 0x06 | Write Single Register | Word |  |
| 07 / 0x07 | Read Exception Status | Serial only |  |
| 08 / 0x08 | Diagnostics | Serial only | Sub-function codes (e.g. 0x0000 echo/loopback) |
| 11 / 0x0B | Get Comm Event Counter | Serial only |  |
| 12 / 0x0C | Get Comm Event Log | Serial only |  |
| 15 / 0x0F | Write Multiple Coils | Bit | Up to 1968 coils |
| 16 / 0x10 | Write Multiple Registers | Word | Up to 123 registers |
| 17 / 0x11 | Report Server ID | Serial only |  |
| 20 / 0x14 | Read File Record | File |  |
| 21 / 0x15 | Write File Record | File |  |
| 22 / 0x16 | Mask Write Register | Word | AND/OR mask |
| 23 / 0x17 | Read/Write Multiple Registers | Word | Combined operation in one transaction |
| 24 / 0x18 | Read FIFO Queue | Word |  |
| 43 / 0x2B | Encapsulated Interface Transport | MEI | MEI type 0x0E = Read Device Identification; 0x0D = CANopen General Reference |

The quantity limits are consequences of the 253-byte PDU limit. For example, a Read Holding Registers response carries 1 byte of function code, 1 byte count, and $2N$ data bytes:

$$1 + 1 + 2N \le 253 \Rightarrow N \le 126$$

The specification caps this at **125** registers.

For Write Multiple Registers, the request carries function code (1), starting address (2), quantity (2), byte count (1), and $2N$ data bytes:

$$1 + 2 + 2 + 1 + 2N \le 253 \Rightarrow N \le 123$$

#### Exception Codes

| Code | Name | Typical Cause |
| --- | --- | --- |
| 0x01 | Illegal Function | Function code not supported by the server |
| 0x02 | Illegal Data Address | Address or address + quantity outside the valid range |
| 0x03 | Illegal Data Value | Value in the data field not allowed (e.g. quantity out of range) |
| 0x04 | Server Device Failure | Unrecoverable error while executing the request |
| 0x05 | Acknowledge | Long-duration command accepted; processing continues |
| 0x06 | Server Device Busy | Server is busy with a long-duration command |
| 0x08 | Memory Parity Error | Parity error detected while reading file records |
| 0x0A | Gateway Path Unavailable | Gateway misconfigured or overloaded |
| 0x0B | Gateway Target Device Failed to Respond | No response from the device behind a gateway |

---

### Serial Line Specification Structure

The *Modbus over Serial Line* document defines the data link layer and an optional physical layer profile.

#### Addressing

| Address | Meaning |
| --- | --- |
| 0 | Broadcast (writes only; no response returned) |
| 1–247 | Individual server addresses |
| 248–255 | Reserved |

#### Transmission Modes

| Property | RTU | ASCII |
| --- | --- | --- |
| Character coding | 8-bit binary | Two ASCII hex characters per byte |
| Frame start | Silent interval ≥ 3.5 character times | `:` (0x3A) |
| Frame end | Silent interval ≥ 3.5 character times | CR LF (0x0D 0x0A) |
| Error check | CRC-16 | LRC (8-bit) |
| Bits per character | 11 (start + 8 data + parity + stop, or start + 8 data + 2 stop) | 10 (start + 7 data + parity + stop) |
| Throughput | Higher | Lower (about half) |
| Support requirement | **Mandatory** | Optional |

RTU is the mandatory mode. Default framing is **8E1** (even parity), and 8N2 is also accepted when no parity is used.

#### RTU Timing

The inter-frame silent interval at baud rates up to 19200 bit/s is:

$$t_{3.5} = 3.5 \times \frac{11}{\text{baud}}$$

At 9600 baud, $t_{3.5} \approx 4.01$ ms. At 19200 baud the formula gives about 2.01 ms. For baud rates above 19200, the specification recommends **fixed values** of 1.750 ms for the inter-frame interval and 750 µs for the inter-character timeout, since computed times become impractically short.

#### Error Checking

- **CRC-16 (RTU):** initial value 0xFFFF, reflected polynomial 0xA001 (equivalent to $x^{16} + x^{15} + x^2 + 1$). The CRC is appended **low byte first**.
- **LRC (ASCII):** the two's complement of the 8-bit sum of the message bytes (excluding the colon and CR LF).

#### Physical Layer Profile

- **Two-wire RS-485** is the required default interface, with an optional four-wire variant and RS-232 for point-to-point links.
- A single segment supports up to 32 unit loads without a repeater, while 247 is the logical address limit.
- Line termination and bias resistors are specified in the guide (the specification discusses 150 Ω termination while 120 Ω is common in practice [Inference: practice varies by cable and vendor]).

---

### Modbus TCP Implementation Guide Structure

#### MBAP Header

The Modbus Application Protocol (MBAP) header is 7 bytes:

| Field | Size | Description |
| --- | --- | --- |
| Transaction Identifier | 2 bytes | Copied by the server into the response; lets clients match responses to requests |
| Protocol Identifier | 2 bytes | 0x0000 for Modbus |
| Length | 2 bytes | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | 1 byte | Identifies a remote server behind a gateway or serial bridge |

Modbus/TCP drops the CRC because TCP provides its own integrity checking.

#### Other TCP Details

- Registered port **502** for servers.
- A server can handle multiple concurrent client connections.
- The **Unit Identifier** is used when a TCP-to-serial gateway forwards requests to serial slaves. For native TCP devices it is often 0xFF or 0x00 and ignored, though behavior varies by device.

---

### Modbus/TCP Security

The security specification wraps Modbus/TCP inside **TLS** (TLS 1.2 or later) on **TCP port 802**, with:

- **Mutual authentication** using X.509 certificates.
- **Role-based authorization**: a role identifier carried in an X.509 certificate extension can be used to control which function codes a client may issue.
- The unchanged Modbus PDU inside the TLS record, so existing application logic is reused.

Without this profile, standard Modbus (serial or TCP) provides **no authentication, authorization, or encryption**, and any host with network access can issue read or write requests.

---

### Worked Examples

**Example: Serial RTU read of holding registers**

Read 3 holding registers starting at address 0x006B (107) from server 0x11 (17):

```text
Request (RTU):
11 03 00 6B 00 03 76 87
|  |  |____| |____| |____|
|  |    |      |      CRC-16 (low byte first, value 0x8776)
|  |    |      Quantity of registers = 3
|  |    Starting address = 0x006B
|  Function code = 0x03
Server address = 0x11

Response (RTU):
11 03 06 AE 41 56 52 43 40 49 AD
|  |  |  |____| |____| |____| |____|
|  |  |    |      |      |     CRC-16
|  |  |    |      |      Register 109 = 0x4340
|  |  |    |      Register 108 = 0x5652
|  |  |    Register 107 = 0xAE41
|  |  Byte count = 6
|  Function code = 0x03
Server address = 0x11
```

**Example: Same read in ASCII mode**

```text
:1103006B00037E<CR><LF>
```

The LRC is computed as the two's complement of the byte sum:

$$\text{LRC} = (-(0x11 + 0x03 + 0x00 + 0x6B + 0x00 + 0x03)) \bmod 256 = (-0x82) \bmod 256 = 0x7E$$

**Example: Same read over Modbus/TCP**

```text
Request (TCP ADU):
00 01 00 00 00 06 11 03 00 6B 00 03
|____| |____| |____| |  |  |____| |____|
|      |      |    |  |    |      Quantity = 3
|      |      |    |  |    Starting address = 0x006B
|      |      |    |  Function code = 0x03
|      |      |    Unit ID = 0x11
|      |      Length = 6 (Unit ID + FC + 4 data bytes)
|      Protocol ID = 0
  Transaction ID = 1

Response (TCP ADU):
00 01 00 00 00 09 11 03 06 AE 41 56 52 43 40
```

**Example: Exception response**

If the client reads beyond the server's valid address range, the server answers with function code 0x03 + 0x80 = 0x83 and exception code 0x02:

```text
TCP exception response:
00 01 00 00 00 03 11 83 02
```

**Example: Python frame construction and parsing**

```python
import struct

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def lrc(data: bytes) -> int:
    return (-sum(data)) & 0xFF

def build_read_holding_pdu(start: int, qty: int) -> bytes:
    assert 1 <= qty <= 125, "Spec limit is 125 registers"
    return struct.pack(">BHH", 0x03, start, qty)

def rtu_adu(unit: int, pdu: bytes) -> bytes:
    body = bytes([unit]) + pdu
    crc = crc16_modbus(body)
    return body + struct.pack("<H", crc)          # CRC low byte first

def tcp_adu(tid: int, unit: int, pdu: bytes) -> bytes:
    length = 1 + len(pdu)                          # Unit ID + PDU
    return struct.pack(">HHHB", tid, 0, length, unit) + pdu

def parse_read_holding_response_pdu(pdu: bytes):
    fc = pdu[0]
    if fc & 0x80:                                  # exception response
        return {"exception": True, "function": fc & 0x7F, "code": pdu[1]}
    byte_count = pdu[1]
    regs = struct.unpack(f">{byte_count // 2}H", pdu[2:2 + byte_count])
    return {"exception": False, "registers": list(regs)}

pdu = build_read_holding_pdu(0x006B, 3)
print("RTU :", rtu_adu(0x11, pdu).hex(" "))
print("TCP :", tcp_adu(1, 0x11, pdu).hex(" "))
print("ASCII LRC:", hex(lrc(bytes([0x11]) + pdu)))

resp_pdu = bytes.fromhex("03 06 AE 41 56 52 43 40")
print(parse_read_holding_response_pdu(resp_pdu))
print(parse_read_holding_response_pdu(bytes([0x83, 0x02])))
```

**Output**

```text
RTU : 11 03 00 6b 00 03 76 87
TCP : 00 01 00 00 00 06 11 03 00 6b 00 03
ASCII LRC: 0x7e
{'exception': False, 'registers': [44609, 22098, 17216]}
{'exception': True, 'function': 3, 'code': 2}
```

The register values are the decimal forms of 0xAE41, 0x5652, and 0x4340. How a device assigns meaning to them (scaling, signedness, multi-register floats) is defined only in the device's own register map.

---

### Conformance Classes and Interoperability

The Application Protocol specification defines function code **conformance classes** that guide implementers:

- **Class 0:** minimum useful subset (Read Multiple Registers 0x03 and Write Multiple Registers 0x10).
- **Class 1:** commonly used basic functions (Read Coils, Read Input Registers, Write Coil, Write Single Register, Read Exception Status).
- **Class 2:** data-intensive functions such as Write Multiple Coils, Mask Write Register, and Read/Write Multiple Registers.

[Unverified: exact class membership may differ by specification revision; consult V1.1b3 for the authoritative lists.]

Practical interoperability hazards:

- Zero-based versus one-based addressing in vendor documentation.
- Register word/byte order for 32-bit and floating-point values.
- Differences in how devices handle quantity or address ranges that cross a table boundary.
- Differences in inter-frame timing tolerance among serial devices.
- Unit Identifier handling on native TCP devices.

Behavior in these areas varies by device and firmware version, so verify against the vendor documentation and test with real hardware.

---

### Modbus Family Members and Variants

| Variant | Official Spec | Transport | Notes |
| --- | --- | --- | --- |
| Modbus RTU | Yes (Serial Line) | RS-485 / RS-232 | Binary, CRC-16, mandatory serial mode |
| Modbus ASCII | Yes (Serial Line) | RS-485 / RS-232 | Hex ASCII, LRC, optional |
| Modbus/TCP | Yes (TCP/IP Guide) | TCP/IP, port 502 | MBAP header, no CRC |
| Modbus/TCP Security | Yes | TLS over TCP, port 802 | Authentication and encryption |
| Modbus Plus | No (proprietary) | Token-passing network, RS-485 style cabling | Schneider/Modicon legacy |
| RTU over TCP | No (de facto) | TCP | RTU frame with CRC sent inside a TCP stream; used by some gateways |
| Modbus UDP | No (de facto) | UDP | Non-standard; implementations vary |

---

### Strengths and Limitations Stemming from the Specification

**Strengths**

- Very small implementation footprint and easy diagnostics with a protocol analyzer.
- Free, open specification with broad vendor support and abundant open-source libraries.
- A uniform PDU across transports eases serial-to-Ethernet migration through gateways.

**Limitations**

- No built-in security in the base protocol.
- Polling-only, client-initiated communication (no unsolicited event reporting).
- No standard data typing, scaling, or self-description of registers.
- Limited quantities per transaction (125 read registers, 123 write registers).
- On serial multi-drop lines, one client at a time and strict timing sensitivity.

**Conclusion**

Modbus's longevity comes from a deliberately small specification: a four-table data model, a compact PDU with a handful of function codes, and thin transport adaptations for serial and TCP/IP. Understanding the layered document set (Application Protocol, Serial Line, TCP/IP Guide, and Security) lets engineers know which rules are normative (PDU format, function codes, framing, timing) and which are left to vendors (register maps, word order, address conventions).

---

**Related Topics**

- Modbus Data Model and Addressing
- Modbus RTU Framing, Timing, and CRC Calculation
- Modbus ASCII Framing and LRC
- Modbus TCP and the MBAP Header
- Modbus Function Codes in Detail (Read/Write Coils and Registers)
- Modbus Exception Handling and Diagnostics
- Modbus Gateways and Serial-to-Ethernet Bridging
- RS-485 Physical Layer Design for Modbus
- Modbus/TCP Security (TLS, Certificates, Roles)
- Modbus Plus and Other Legacy Schneider Networks
- Modbus Device Identification (FC 43 / MEI 14)
- Protocol Analysis and Troubleshooting with Wireshark and Serial Sniffers