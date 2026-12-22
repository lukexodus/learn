## Allen-Bradley DF1, Data Highway Plus, and Remote I/O


### Overview and Historical Context

Allen-Bradley (now Rockwell Automation) built a family of proprietary networks around its PLC-2, PLC-3, PLC-5, and SLC 500 controllers. Three of them are the subject of this reference:

- **DF1** is a serial link-layer protocol. It carries Allen-Bradley PCCC (Programmable Controller Communications Commands) over RS-232, RS-422, or RS-485 between a PC, programming terminal, modem, or controller and a processor.
- **Data Highway Plus (DH+)** is a token-passing, peer-to-peer network over twinaxial cable. It connects PLC-5, SLC 5/04, ControlLogix (through a 1756-DHRIO module), PCs, and HMI stations, and carries the same PCCC command set as DF1.
- **Remote I/O (RIO)**, also called Universal Remote I/O, is a master/slave (scanner/adapter) network over the same twinaxial cable. It extends a controller's I/O image table to distributed racks, FLEX I/O, drives, and operator terminals.

All three are legacy technologies. They remain widespread in installed brownfield plants (steel, paper, mining, water/wastewater, automotive), and migration projects need engineers who can diagnose and bridge them. Product lifecycle status varies by catalog number and should be checked with the vendor.

**Key Points**

- DF1 is a point-to-point or polled serial link. DH+ is a multi-master token bus. RIO is a single-master polled I/O bus.
- DF1 and DH+ share one application layer (PCCC). RIO does not use PCCC and is dedicated to I/O image transfer and block transfer.
- DH+ and RIO use the same twinaxial cable (Belden 9463 or equivalent) and the same trunkline/dropline rules, but they are separate links and must never be mixed on one cable segment.
- DH+ station addresses are octal (00–77 octal, 64 stations). RIO rack addresses are also expressed in octal.
- None of these protocols provides authentication or encryption.

### Protocol Family Architecture

```mermaid
flowchart TD
    A["PCCC application commands: typed read/write, diagnostics, program upload/download"]
    A --> B["DF1 serial link layer: full-duplex or half-duplex"]
    A --> C["DH+ link layer: token passing, 57.6/115.2/230.4 kbaud"]
    A --> D["CIP PCCC Object class 0x67 over EtherNet/IP: Execute PCCC service 0x4B"]
    B --> E["RS-232 / RS-422 / RS-485 / modem / radio"]
    C --> F["Twinaxial cable, trunkline and droplines"]
    D --> G["Ethernet TCP/IP port 44818"]
    H["Remote I/O scanner/adapter polling: discrete transfer and block transfer"] --> F
```

The diagram shows two things. PCCC is the common application language for DF1, DH+, and the Ethernet encapsulation. RIO shares only the physical cable type with DH+.

### Part 1: DF1 Serial Protocol

#### Origins and Naming

The name "DF1" derives from two subcategories of the ANSI X3.28-1976 communication control procedure. D1 provides data transparency (via DLE character stuffing). F1 provides full-duplex transmission with embedded responses. DF1 implements these ideas with Allen-Bradley extensions and defines two operating modes:

| Mode | Topology | Master/slave? | Typical use |
| --- | --- | --- | --- |
| DF1 full-duplex (point-to-point) | Two devices | No, both peers may initiate | PC to PLC, programming, direct MSG between two controllers |
| DF1 half-duplex (master/slave, polled) | Multidrop (RS-485/RS-422), radio, leased-line or dial-up modems | Yes, one polling master and up to 255 stations | SCADA over radio/modems, multi-drop RTU-style networks |
| DF1 radio modem (later Logix firmware) | Radio networks | Peer broadcast style | Licensed or spread-spectrum radio without ACK handshaking |

#### Physical Layer

- **Electrical interfaces:** RS-232 (typical for programming ports), RS-422, and RS-485 through converters such as the 1761-NET-AIC, 1770-KF3, or third-party isolators.
- **Serial format:** commonly 8 data bits, 1 stop bit, no parity (parity may be even or none, depending on the device). Using no parity gives 10 bits per byte on the wire.
- **Baud rates:** 300 baud up to 19.2 kbaud on most legacy devices, 38.4 kbaud and higher on later controllers.
- **Handshaking:** none, or RTS/CTS for half-duplex modem control.

#### Control Symbols

| Symbol | Hex | Meaning |
| --- | --- | --- |
| DLE | 0x10 | Data link escape, prefixes all control sequences |
| STX | 0x02 | Start of text |
| ETX | 0x03 | End of text |
| ENQ | 0x05 | Enquiry, used to request the previous response again, or in polling |
| ACK | 0x06 | Positive acknowledgement |
| NAK | 0x15 | Negative acknowledgement |
| EOT | 0x04 | End of transmission, used by half-duplex slaves to indicate "nothing to send" |

Control sequences are always two bytes: `DLE ACK` (0x10 0x06), `DLE NAK` (0x10 0x15), `DLE ENQ` (0x10 0x05).

#### Message Frame Format

A DF1 message frame is:



```
DLE STX | application packet (DLE-stuffed) | DLE ETX | BCC or CRC
```

- **Data transparency:** any 0x10 byte inside the application packet is transmitted as `0x10 0x10`. The receiver collapses it back to one byte.
- **BCC (block check character):** the two's complement of the 8-bit sum of the application-packet bytes. It excludes the framing bytes and ETX. A receiver validates by confirming that sum of the packet plus BCC equals 0 modulo 256.
- **CRC-16:** polynomial $x^{16} + x^{15} + x^2 + 1$ (reflected constant 0xA001), initial value 0x0000, computed over the application packet and the ETX byte. The CRC is sent low byte first. Doubled DLE bytes are counted once.
- **Check bytes and stuffing:** the check bytes follow `DLE ETX` and are not DLE-stuffed in typical implementations (verify against the DF1 protocol manual for the target device).

BCC detects fewer errors than CRC. CRC is preferred on noisy links, but both endpoints must be configured identically.

#### Full-Duplex Exchange and Embedded Responses

In full-duplex mode, either node can transmit at any time, and a reply to a previous command may be embedded in the stream between other frames. The link layer acknowledges each received frame:

```mermaid
sequenceDiagram
    participant A as Node A - requester
    participant B as Node B - responder
    A->>B: DLE STX command packet DLE ETX BCC
    B-->>A: DLE ACK
    Note over B: Processor executes the PCCC command
    B->>A: DLE STX reply packet DLE ETX BCC
    A-->>B: DLE ACK
```

Error handling at the link layer:

- If the received check value is wrong, the receiver sends `DLE NAK` and the sender retransmits, up to the NAK retry limit.
- If no ACK arrives within the ACK timeout, the sender sends `DLE ENQ` to ask the receiver to repeat its last link response, up to the ENQ retry limit.
- If a retransmitted frame is received twice, duplicate packet detection (based on the packet's source, destination, command, and TNS) discards the extra copy while still ACKing it.

#### Half-Duplex Master/Slave Operation

In half-duplex mode, one master controls the line. Slaves transmit only when polled, and each slave has a unique station address (0–254 decimal; 255 is broadcast).

```mermaid
sequenceDiagram
    participant M as Polling Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    M->>S1: Poll packet for station 1
    S1-->>M: DLE EOT - nothing to send
    M->>S2: Poll packet for station 2
    S2->>M: Data frame DLE STX ... DLE ETX BCC
    M-->>S2: DLE ACK
    M->>S1: Command frame to slave 1
    S1-->>M: DLE ACK
    M->>S1: Poll packet for station 1
    S1->>M: Reply frame
    M-->>S1: DLE ACK
```

Common polling modes on Rockwell master ports:

- **Standard polling mode:** the master continuously walks a poll list. Each slave is polled even when the master has nothing to send to it.
- **Message-based mode:** the master polls only when a message instruction needs to talk to a slave, which reduces airtime on radio and modem networks.
- **Normal vs. priority poll lists:** priority slaves are polled every cycle, normal slaves are polled less often.
- **Slave-to-slave messaging:** slaves cannot talk to each other directly. The master receives the message and forwards it to the destination slave.

Because half-duplex slaves never speak unprompted, RTS/CTS timing (RTS send delay, RTS off delay) and the master's poll timeout matter on modem and radio links. Misconfigured RTS delays are a frequent cause of dropped first bytes.

#### Typical Link-Layer Parameters

| Parameter | Typical default (varies by device) | Purpose |
| --- | --- | --- |
| Baud rate | 19200 (commonly) | Must match on both ends |
| Parity | None | 10 bits/byte on the wire when none |
| Error detection | BCC or CRC | Must match on both ends |
| Station address | 0–254 | Link-layer address used in the application packet's DST/SRC |
| ACK timeout | About 1 s on many Logix ports (50 counts × 20 ms) | Wait before retrying |
| NAK retries | 3 | Retries after a NAK |
| ENQ retries | 3 | Retries of the enquiry |
| Duplicate detect | Enabled | Ignore repeated frames |
| Embedded responses | Auto-detect or enabled | Allow replies to be embedded in the transmit stream |

#### Application Layer: PCCC Packet Structure

PCCC rides inside the DF1 frame. The generic command packet is:

| Byte | Field | Description |
| --- | --- | --- |
| 0 | DST | Destination node (link-level address) |
| 1 | SRC | Source node |
| 2 | CMD | Command code |
| 3 | STS | Status (0 in requests) |
| 4–5 | TNS | Transaction number, 16-bit, little-endian, used to match replies to requests |
| 6 | FNC | Function code (for CMD 0x0F, and CMD 0x06 diagnostics) |
| 7+ | Data | Addressing and payload |

In a reply, DST and SRC are swapped, the CMD byte has bit 6 set (for example 0x0F becomes 0x4F), and STS reports the result.

Frequently used commands:

| CMD | FNC | Name | Typical target |
| --- | --- | --- | --- |
| 0x0F | 0xA2 | Protected typed logical read, 3 address fields | SLC 500, MicroLogix |
| 0x0F | 0xAA | Protected typed logical write, 3 address fields | SLC 500, MicroLogix |
| 0x0F | 0xAB | Protected typed logical write with mask | SLC 500, MicroLogix |
| 0x0F | 0x68 | Typed read (PLC-5 logical ASCII style) | PLC-5 |
| 0x0F | 0x67 | Typed write | PLC-5 |
| 0x06 | 0x00 | Diagnostic loop (echo) | All |
| 0x06 | 0x03 | Diagnostic read status | All |
| 0x01 / 0x08 | (none) | Unprotected read / unprotected write (PLC-2 compatible) | PLC-2 family and compatibility files |

CMD 0x0F also carries the program-management functions (change processor mode, upload, download, file access). Function codes and mode-specific behavior vary by processor family and firmware revision, so consult the device's PCCC reference before implementing them.

#### SLC 500 Logical Addressing

A 3-address-field SLC request supplies a byte count, file number, file type, element number, and sub-element. Element numbers above 254 are encoded as 0xFF followed by a 16-bit little-endian value.

| File type | Code | Example address |
| --- | --- | --- |
| Output | 0x82 | O:0 |
| Input | 0x83 | I:1 |
| Status | 0x84 | S:1 |
| Bit | 0x85 | B3:0 |
| Timer | 0x86 | T4:0 |
| Counter | 0x87 | C5:0 |
| Control | 0x88 | R6:0 |
| Integer | 0x89 | N7:0 |
| Float | 0x8A | F8:0 |
| String | 0x8D | ST9:0 |
| ASCII | 0x8E | A10:0 |

#### Status (STS) Byte

The low nibble reports link-layer or local errors. The high nibble reports remote-station errors. When the high nibble is 0xF, an extended status (EXT STS) byte follows.

| STS value | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x01 | Destination node out of buffer space |
| 0x02 | Cannot guarantee delivery (link layer) |
| 0x03 | Duplicate token holder detected |
| 0x04 | Local port is disconnected |
| 0x05 | Application layer timed out waiting for a response |
| 0x06 | Duplicate node detected |
| 0x07 | Station is offline |
| 0x08 | Hardware fault |
| 0x10 | Illegal command or format |
| 0x20 | Host has a problem and will not communicate |
| 0x30 | Remote station host is missing, disconnected, or shut down |
| 0x40 | Host could not complete the function due to a hardware fault |
| 0x50 | Addressing problem or memory-protect rungs |
| 0x60 | Function not allowed due to command protection selection |
| 0x70 | Processor is in Program mode |
| 0x80 | Compatibility-mode file missing or communication zone problem |
| 0x90 | Remote station cannot buffer the command |
| 0xB0 | Remote station problem due to download |
| 0xF0 | Error code is in the EXT STS byte |

#### Worked Example: Reading N7:0 from an SLC 500

**Example**

Goal: node 0 (a PC) reads one integer (2 bytes) at N7:0 from node 1 (an SLC 500) with TNS = 0x1234.

Application packet (hex):



```
01 00 0F 00 34 12 A2 02 07 89 00 00
DST SRC CMD STS TNS-lo TNS-hi FNC size file type elem sub
```

BCC computation. The byte sum is $1 + 0 + 15 + 0 + 52 + 18 + 162 + 2 + 7 + 137 + 0 + 0 = 394$.

$$394 \bmod 256 = 138 = \text{0x8A}$$



$$\text{BCC} = (256 - 138) \bmod 256 = 118 = \text{0x76}$$

Frame on the wire (no 0x10 bytes appear in the data, so no stuffing is needed):



```
10 02 01 00 0F 00 34 12 A2 02 07 89 00 00 10 03 76
```

The link-layer acknowledgement from the SLC 500 is `10 06`. The reply, carrying the integer value 1000 (0x03E8, sent low byte first), has swapped DST/SRC, CMD 0x4F, and the same TNS:



```
00 01 4F 00 34 12 E8 03
```

Its BCC is $(256 - ((0 + 1 + 79 + 0 + 52 + 18 + 232 + 3) \bmod 256)) = 256 - 129 = 127 = \text{0x7F}$, so the reply frame is:



```
10 02 00 01 4F 00 34 12 E8 03 10 03 7F
```

**Output**

The requester then sends `10 06` to acknowledge the reply, and the decoded value is $\text{0x03E8} = 1000$.

#### Reference Implementation of Framing

```python
DLE, STX, ETX, ENQ, ACK, NAK = 0x10, 0x02, 0x03, 0x05, 0x06, 0x15

def bcc(packet: bytes) -> int:
    """Two's complement of the 8-bit sum of the application packet."""
    return (-sum(packet)) & 0xFF

def crc16(packet: bytes) -> int:
    """CRC-16 (poly 0xA001 reflected, init 0) over packet plus ETX."""
    crc = 0x0000
    for b in packet + bytes([ETX]):
        crc ^= b
        for _ in range(8):
            crc = ((crc >> 1) ^ 0xA001) if (crc & 1) else (crc >> 1)
    return crc & 0xFFFF

def stuff(packet: bytes) -> bytes:
    return packet.replace(b"\x10", b"\x10\x10")

def build_frame(packet: bytes, use_crc: bool = False) -> bytes:
    check = crc16(packet).to_bytes(2, "little") if use_crc else bytes([bcc(packet)])
    return bytes([DLE, STX]) + stuff(packet) + bytes([DLE, ETX]) + check

def slc_typed_read(dst, src, tns, nbytes, file_no, file_type, element, sub=0):
    return bytes([dst, src, 0x0F, 0x00, tns & 0xFF, tns >> 8,
                  0xA2, nbytes, file_no, file_type, element, sub])

pkt = slc_typed_read(dst=1, src=0, tns=0x1234, nbytes=2,
                     file_no=7, file_type=0x89, element=0)
print(build_frame(pkt).hex(" "))
# 10 02 01 00 0f 00 34 12 a2 02 07 89 00 00 10 03 76
```

A receiver reverses the process: it scans for `DLE STX`, collapses `DLE DLE` pairs, stops at `DLE ETX`, reads the one BCC byte or two CRC bytes, and validates before accepting the packet. Wrap the I/O in a state machine with a timeout so that a half-received frame does not block the port.

#### Timing Estimate

For a serial link with 10 bits per byte, the time to transmit $N$ bytes is:

$$T = \frac{10 \cdot N}{\text{baud}}$$

For the example above at 19200 baud, the 17-byte command takes $170/19200 \approx 8.85$ ms. Each 2-byte ACK takes about 1.04 ms. The 13-byte reply takes about 6.77 ms. The total wire time is therefore about 17.7 ms per transaction, excluding processor turnaround and modem delays.

#### Configuration Checklist (Typical SLC 5/03 or ControlLogix Serial Port)

1. Set the channel driver to DF1 Full-Duplex (point-to-point) or DF1 Half-Duplex Slave/Master, as required.
2. Match baud rate, parity, stop bits, and error detection (BCC or CRC) on both endpoints.
3. Assign a unique station address per node (half-duplex) or per endpoint (full-duplex).
4. Enable duplicate packet detection unless the peer cannot support it.
5. On PC software (such as RSLinx Classic), configure an "RS-232 DF1 devices" driver (full-duplex) or a "DF1 Polling Master" driver (half-duplex), and use Auto-Configure to detect baud and error checking.
6. For modem or radio links, set RTS send/off delays and poll timeouts according to the radio's keying time.

#### PCCC over Ethernet

PCCC survived the move to Ethernet by being encapsulated in CIP:

- **PCCC Object:** class code 0x67, with the Execute PCCC service code 0x4B.
- **Request layout:** a 7-byte requester ID (length, vendor ID, serial number) followed by CMD, STS, TNS, FNC, and data. The DST/SRC link bytes are not carried.
- **Transport:** EtherNet/IP encapsulation over TCP port 44818. Older Ethernet-equipped PLC-5E and SLC 5/05 processors also support the earlier CSP encapsulation on port 2222 [Inference: availability depends on the specific processor and firmware].
- **Tools:** libraries such as libplctag and pycomm3 (via its SLC driver) read and write SLC/PLC-5 data tables over this path.

### Part 2: Data Highway Plus (DH+)

#### Characteristics

- **Access method:** token passing among up to 64 stations, forming a logical ring. Any station can initiate messages (multi-master peer-to-peer).
- **Speeds:** 57.6 kbaud (default), 115.2 kbaud, and 230.4 kbaud.
- **Addressing:** octal, 00–77 octal (decimal 0–63).
- **Application layer:** PCCC, the same as DF1.
- **Link layer framing:** synchronous, HDLC/SDLC-style frames [Inference: low-level details are proprietary and not fully published].

#### Physical Layer and Topology

DH+ uses a trunkline/dropline layout over a three-conductor twinaxial cable (Belden 9463 "blue hose" or equivalent).

| Item | Value |
| --- | --- |
| Conductors | Line 1 (clear), Shield, Line 2 (blue) |
| Connector | 3-pin Phoenix-style screw connector at each station |
| Max trunkline length at 57.6 kbaud | 10,000 ft (3,048 m) |
| Max trunkline length at 115.2 kbaud | 5,000 ft (1,524 m) |
| Max trunkline length at 230.4 kbaud | 2,500 ft (762 m) |
| Max dropline length | 100 ft (30 m) |
| Terminating resistors | 150 ohm at 57.6 kbaud, 82 ohm at 115.2 and 230.4 kbaud, at both trunk ends |
| Max stations | 64 |

Always verify cable-length and terminator specifications against the installation manual for the specific interface modules in use.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img">
<title>Twinaxial trunkline and dropline topology for DH+ and Remote I/O (svg_diagram)</title>
<rect x="0" y="0" width="780" height="340" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Trunkline-Dropline Topology (svg_diagram)</text>
<text x="390" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Trunk: 10,000 ft @ 57.6k, 5,000 ft @ 115.2k, 2,500 ft @ 230.4k</text>
<line x1="70" y1="130" x2="710" y2="130" stroke="#222222" stroke-width="5" />
<rect x="40" y="116" width="30" height="28" fill="#f5d6d6" stroke="#8a1c1c" stroke-width="2" />
<rect x="710" y="116" width="30" height="28" fill="#f5d6d6" stroke="#8a1c1c" stroke-width="2" />
<text x="55" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1c1c">Term.</text>
<text x="725" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1c1c">Term.</text>
<text x="55" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#8a1c1c">150/82 ohm</text>
<text x="725" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#8a1c1c">150/82 ohm</text>
<line x1="160" y1="130" x2="160" y2="200" stroke="#222222" stroke-width="3" />
<line x1="300" y1="130" x2="300" y2="200" stroke="#222222" stroke-width="3" />
<line x1="440" y1="130" x2="440" y2="200" stroke="#222222" stroke-width="3" />
<line x1="580" y1="130" x2="580" y2="200" stroke="#222222" stroke-width="3" />
<rect x="100" y="200" width="120" height="70" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<rect x="240" y="200" width="120" height="70" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<rect x="380" y="200" width="120" height="70" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<rect x="520" y="200" width="120" height="70" rx="6" fill="#e6f0fa" stroke="#1f4e79" stroke-width="2" />
<text x="160" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC-5</text>
<text x="160" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Station 01 (octal)</text>
<text x="300" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SLC 5/04</text>
<text x="300" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Station 02 (octal)</text>
<text x="440" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">1756-DHRIO</text>
<text x="440" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Station 03 (octal)</text>
<text x="580" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PC + 1784-KT</text>
<text x="580" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Station 77 (octal)</text>
<text x="165" y="170" font-family="Arial, sans-serif" font-size="10" fill="#333333">drop max 100 ft</text>
<text x="390" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Conductors: Line 1 (clear), Shield, Line 2 (blue)</text>
</svg>

#### Octal Addressing

DH+ station numbers are written and entered in octal. A frequent source of configuration errors is entering decimal values where octal is expected.

| Octal | Decimal | Octal | Decimal |
| --- | --- | --- | --- |
| 00 | 0 | 20 | 16 |
| 07 | 7 | 37 | 31 |
| 10 | 8 | 40 | 32 |
| 17 | 15 | 77 | 63 |

#### Token-Passing Operation

```mermaid
flowchart TD
    A["Station receives token"] --> B{"Message queued?"}
    B -- Yes --> C["Transmit message and wait for link-level ACK"]
    B -- No --> D["Skip transmission"]
    C --> E["Pass token to successor station"]
    D --> E
    E --> F{"Solicit-successor interval elapsed?"}
    F -- Yes --> G["Poll unused addresses to discover new stations"]
    F -- No --> H["Wait for next token arrival"]
    G --> H
    H --> A
```

Key behaviors:

- **Logical ring:** each station learns its successor from the active station list. The token visits stations in ascending address order and wraps around.
- **Solicit successor:** the station periodically probes unused addresses so new stations can join. Gaps in the address range increase this overhead.
- **Token recovery:** if the token holder fails, the ring re-forms after a timeout. A duplicate address or a faulty transceiver can instead produce the "duplicate node detected" or "duplicate token holder" conditions (STS 0x06 and 0x03).
- **Active node table:** PLC-5 and SLC 5/04 processors keep a bit-mapped table of stations they see on the link in channel diagnostics, which is the first place to look when a station will not appear on the network.

#### Performance Considerations

Token rotation time depends on the number of active stations, baud rate, and message load. As a simplified model:

$$T_{rot} \approx \sum_{i=1}^{N}\left(T_{token} + T_{msg,i}\right)$$

where $N$ is the number of active stations, $T_{token}$ is the token-pass overhead, and $T_{msg,i}$ is the transmission time of station $i$'s queued message. At 57.6 kbaud a bit lasts $1/57600 \approx 17.4\ \mu s$. [Inference: precise token and acknowledgement overheads are not publicly specified, so measure real rotation time on the live network.]

Practical guidance:

- Keep station addresses contiguous and start at the lowest available number to reduce solicit-successor overhead.
- Increase the baud rate (within the cable-length limit) before adding more stations.
- Limit the number of large block messages sent in the same scan from many stations.
- Typical per-message data limits are on the order of 100 words or more depending on processor type [Unverified: exact limits vary by processor and command].

#### Interfaces and Hardware

| Device | DH+ interface |
| --- | --- |
| PLC-5 | Built-in channel 1A (and 1B on some models), configurable as DH+ or RIO scanner/adapter |
| SLC 5/04 | Built-in channel 1 (DH+), plus channel 0 for RS-232 DF1 or DH-485 |
| ControlLogix | 1756-DHRIO module with two channels (A and B), each DH+ or RIO |
| PC | 1784-KT, 1784-KTX/KTXD, 1784-PCMK (PCMCIA), 1784-PCIDS |
| Gateways | 1785-KE (DH+ to RS-232 DF1), 1770-KF2 (Data Highway to RS-232) |

#### Messaging Over DH+

DH+ messages use PCCC commands. Two common instruction styles are shown below.

**Example**

PLC-5 to PLC-5 read using the MSG instruction (fields as presented in RSLogix 5):



```
Communication Command : PLC-5 Typed Read
Data Table Address    : N7:0      (local destination)
Size in Elements      : 10
Port Number           : 1A
Target Data Table     : N10:0     (remote source)
Local Station Address : 25        (octal)
Local / Remote        : Local
```

The message control block (MG) exposes bits such as EN, ST, DN, ER, CO, EW, NR, and TO. A rung should typically be conditioned so that a new message starts only when DN or ER has been serviced.

ControlLogix to PLC-5 or SLC 500 message through a 1756-DHRIO:



```
Message Type : PLC5 Typed Read  (or SLC Typed Logical Read)
Source Element : N7:0           (address in the target controller)
Number of Elements : 10
Destination Element : MyTagArray (INT[10] tag)
Communication Path : 1, 2, 2, 5  (illustrative: backplane port, DHRIO slot, channel 2 = A / 3 = B, station)
```

Use INT arrays for 16-bit integer files. Where a PLC-5 or SLC processor reads data from a Logix controller, the Logix controller's PLC/SLC mapping table (in the controller properties) maps file numbers such as N7 onto Logix tags. The DH+ station number is entered in octal in the Logix MSG communication dialog [Inference: verify against the software version in use].

**Output**

A successful read sets DN and copies 10 words from N10:0 in the target into N7:0 (or into the Logix array tag). On failure, ER is set and the error code in the control block points to the STS/EXT STS condition (for example, station offline, remote processor in Program mode, or bad address).

#### Bridging and Routing

- **Link ID routing:** PLC-5 MSG instructions can reach a station on another DH+ link through a bridging device by specifying a link ID and remote station address.
- **1756-DHRIO routing:** a ControlLogix chassis can bridge between DH+ channels A and B, and between DH+ and EtherNet/IP through other communication modules in the same chassis, using the message communication path.
- **RSLinx pass-through:** with an appropriately configured chain (Ethernet to ControlLogix to DH+), programming software can go online with PLC-5 and SLC processors on a remote DH+ link without a dedicated PC card.

### Part 3: Remote I/O (RIO)

#### Concept

Remote I/O extends a controller's I/O image table to distributed hardware. One scanner (master) polls adapters (slaves). Each adapter represents some portion of a logical rack. RIO is deterministic because the scanner cyclically polls all configured racks.

#### Components

| Role | Examples |
| --- | --- |
| Scanner | PLC-5 channel configured as scanner, 1771-SN (PLC-3/PLC-2 family), 1747-SN (SLC 500), 1756-DHRIO channel configured as scanner |
| Adapter modules | 1771-ASB (1771 I/O chassis), 1794-ASB (FLEX I/O), 1747-ASB (SLC 500 chassis), PLC-5 channel in adapter mode |
| Other adapter-capable devices | Drives with RIO option boards, PanelView terminals, some third-party instruments and gateways |

#### Physical Layer

RIO uses the same Belden 9463 twinaxial cable, trunkline/dropline layout, and baud/length limits as DH+:

| Baud rate | Max trunkline length |
| --- | --- |
| 57.6 kbaud | 10,000 ft (3,048 m) |
| 115.2 kbaud | 5,000 ft (1,524 m) |
| 230.4 kbaud | 2,500 ft (762 m) |

Terminators are 150 ohm at 57.6 kbaud and 82 ohm at 115.2 and 230.4 kbaud. A RIO link is typically specified for up to 32 physical devices (scanner and adapters), but verify against the hardware manuals. Dropline length is limited to 100 ft (30 m).

#### Racks, Groups, and Addressing

The I/O image uses a rack/group/bit hierarchy, all in octal:

- **Logical rack:** a block of image-table words, with 8 input words and 8 output words.
- **I/O group:** one 16-bit image word pair within a rack. A rack contains groups 0–7.
- **Rack sizes:** quarter (2 groups), half (4 groups), three-quarter (6 groups), and full (8 groups).
- **Starting group:** an adapter with a quarter, half, or three-quarter rack can begin at group 0, 2, 4, or 6 (depending on size), allowing several adapters to share one logical rack.

PLC-5 addressing follows `I:rrg/bb` or `O:rrg/bb`, where `rr` is the rack number, `g` is the group, and `bb` is the bit (octal).

**Example**

`I:012/05` means input rack 1, group 2, bit 5. `O:023/07` means output rack 2, group 3, bit 7.

Maximum rack numbers depend on the processor family and model (for example, small PLC-5 models support fewer racks than the larger ones).

#### Scanner Configuration Fields (PLC-5 Channel, Scanner Mode)

| Field | Meaning |
| --- | --- |
| Rack number | Logical rack the adapter occupies |
| Rack size | Quarter, half, three-quarter, or full |
| Starting group | First group in the logical rack |
| Baud rate | 57.6, 115.2, or 230.4 kbaud (identical on all devices) |
| Inhibit / Reset bits | Per-rack controls to disable a rack or reset outputs |
| Block-transfer length | Maximum words per block transfer |

#### Adapter Configuration (1771-ASB Style)

Adapters are configured with switches (or, on later devices, software) for:

- **Rack address:** the octal logical rack number.
- **Starting module group:** the first image group the adapter uses.
- **Last chassis:** marks whether this chassis is the final one assigned to the logical rack.
- **Baud rate:** must match the scanner.
- **Fail-safe behavior:** outputs reset to zero or hold their last state when communication stops.

#### Discrete Transfer vs. Block Transfer

```mermaid
flowchart LR
    S["RIO Scanner"] -->|"Cyclic discrete transfer: I/O image words"| A1["Adapter: Rack 01"]
    S -->|"Cyclic discrete transfer"| A2["Adapter: Rack 02"]
    S -->|"Asynchronous block transfer: BTR/BTW, up to 64 words"| A3["Analog or intelligent module in Rack 03"]
    A1 --> I1["Discrete I/O modules"]
    A2 --> I2["Drive or operator terminal"]
```

- **Discrete transfer:** the scanner continuously exchanges input and output image words with each adapter. Update time is independent of ladder logic but is bounded by the number of racks and the baud rate.
- **Block transfer:** BTR (read) and BTW (write) instructions move up to 64 words to and from intelligent modules (analog, thermocouple, encoder, communication modules). Block transfers are queued and executed in the gaps of the discrete scan, so their latency is longer and less predictable.
- **Block-transfer control:** each BT instruction uses a control block with enable, done, error, and timeout bits. Applications should check the error and timeout bits and retry or alarm as needed.

A simplified model of the discrete update time:

$$T_{RIO} \approx \sum_{r=1}^{R}\left(t_{poll,r} + \frac{N_{bits,r}}{\text{baud}}\right)$$

where $R$ is the number of polled racks, $t_{poll,r}$ is per-rack protocol overhead, and $N_{bits,r}$ is the number of bits exchanged. [Inference: RIO's frame format and per-rack overhead are proprietary, so use measured scan times from the scanner's diagnostics rather than this model for design decisions.]

#### Fault Handling

- **Rack fault bits:** the PLC-5 maintains an I/O status file with one fault bit per logical rack. Ladder logic should monitor these and take safe actions.
- **Adapter fail-safe:** adapters apply their reset-or-hold configuration when the scanner stops communicating.
- **Scanner inhibits:** inhibit bits let maintenance personnel remove a rack without faulting the processor.
- **Adapter LEDs:** typical indicators include steady green for normal communication, flashing green for configured but not communicating, and red for faults [Inference: indications vary by adapter model, so consult the module's manual].

### Comparison of the Three Technologies

| Attribute | DF1 | DH+ | RIO |
| --- | --- | --- | --- |
| Medium | RS-232/422/485, modem, radio | Twinaxial (Belden 9463) | Twinaxial (Belden 9463) |
| Access method | Point-to-point or polled master/slave | Token passing, multi-master | Scanner polling, single master |
| Speeds | 300 baud to 38.4 kbaud and higher | 57.6 / 115.2 / 230.4 kbaud | 57.6 / 115.2 / 230.4 kbaud |
| Max nodes | 255 (half-duplex), 2 (full-duplex) | 64 (octal 00–77) | About 32 physical devices (typical) |
| Addressing | Decimal station numbers | Octal station numbers | Octal rack/group/bit |
| Application layer | PCCC | PCCC | Dedicated I/O image and block transfer |
| Primary purpose | Programming, SCADA polling, simple peer messaging | Controller-to-controller, HMI, programming | Distributed I/O |
| Determinism | Moderate (modem/radio dependent) | Moderate (token rotation) | High (cyclic scan) |

### Comparison with Modbus RTU

| Aspect | DF1 half-duplex | Modbus RTU |
| --- | --- | --- |
| Framing | DLE STX/ETX with DLE stuffing | Silent-interval delimited |
| Error check | BCC or CRC-16 | CRC-16 |
| Addressing | Typed file/element data tables | 16-bit register/coil tables |
| Link-layer ACK | Yes (DLE ACK/NAK) | No, the response is the acknowledgement |
| Peer messaging | Yes (full-duplex peers), via master (half-duplex) | Master/slave only |

### Security Considerations

- **No authentication or encryption:** anyone with link access can read or write data tables and issue PCCC functions that change processor mode or transfer programs. Treat physical access to the cable and to serial or DH+ interface cards as equivalent to full control of the connected controllers.
- **Segmentation:** place legacy links behind gateways and firewalls, and restrict who can reach PCCC-capable gateways (for example Ethernet bridges to DH+).
- **Processor protection:** use processor keyswitch positions (Run/Program/Remote), password and privilege settings, and command-protection options where available. Behavior depends on the controller family and firmware.
- **Monitoring:** log and alert on unexpected program-mode changes, downloads, and unknown station addresses appearing in the active node table.

### Troubleshooting Matrix

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| DF1: no communication | Wrong baud, parity, or BCC/CRC mismatch; wrong cable (null-modem vs. straight) | Auto-configure the driver; compare channel settings; verify cabling and signal ground |
| DF1: intermittent NAKs | Electrical noise, long RS-232 runs, mismatched error detection | Use CRC, shorten the cable, add isolation or RS-422/485 |
| DF1 half-duplex: slave never answers | Duplicate or incorrect station address, RTS/CTS timing, poll list missing the slave | Review poll list and RTS delays; check slave station number |
| STS 0x70 | Remote processor in Program mode | Change processor mode if appropriate |
| STS 0x50 | Bad address or file not present | Verify file number, type, element range |
| DH+: station missing from the active node table | Duplicate address, bad terminator, bad drop, shield fault | Check terminators (150/82 ohm), verify addressing, measure resistance between Line 1 and Line 2 |
| DH+: slow messaging | High token rotation time, too many large messages, address gaps | Raise baud rate, close address gaps, spread messages across scans |
| RIO: rack fault bit set | Adapter powered down, wrong rack address, cable fault, baud mismatch | Check adapter LEDs, switch settings, cabling and terminators |
| RIO: analog values stale | Block transfer erroring or timing out | Inspect BT control block error/timeout bits and module configuration |
| Random drops on DH+ or RIO | Missing or extra terminator, drop longer than 100 ft, shield grounded at multiple points | Inspect trunk end terminators, drop lengths, and shield grounding (single point) |

### Migration and Interoperability Strategies

- **DH+ to EtherNet/IP:** replace PLC-5 and SLC 5/04 processors with ControlLogix or CompactLogix controllers. Use the 1756-DHRIO as a temporary bridge, or use EtherNet/IP gateways that translate PCCC messages between DH+ and Ethernet.
- **RIO to modern I/O:** replace 1771 or 1794 adapters with EtherNet/IP or ControlNet adapters (for example 1771-AENT or 1794-AENT). Where rewiring is infeasible, a 1756-DHRIO configured as RIO scanner can keep existing racks online under a ControlLogix controller.
- **DF1 to Ethernet:** use serial-to-Ethernet gateways or switch SCADA drivers to the EtherNet/IP PCCC path for controllers with Ethernet ports.
- **Mapping tables:** when Logix controllers answer PLC-5 or SLC messages, define PLC/SLC mapping so file numbers (for example N7) point to Logix tags.
- **Lifecycle:** many legacy catalog numbers have reached discontinued or limited status. Check vendor lifecycle notices before planning spares [Unverified: status changes over time].

### Common Pitfalls

- Mixing decimal and octal when entering DH+ station or RIO rack numbers.
- Mismatching BCC vs. CRC between endpoints, which appears as constant NAKs or timeouts.
- Using the same station address on two DH+ nodes, which causes token disruptions and an unstable ring.
- Terminating a link with the wrong resistor for the configured baud rate, or terminating at more than the two trunk ends.
- Exceeding dropline length (100 ft) or the trunk length for the selected baud rate.
- Running DH+ and RIO traffic on the same cable.
- Ignoring RIO rack-fault bits in ladder logic, so a failed rack goes unnoticed.
- Assuming half-duplex slaves can message each other directly. All slave traffic passes through the master.
- Sending block transfers faster than the module or scanner can service them, which causes queue overruns and timeouts.

### Review Questions

1. A full-duplex DF1 link shows repeated `DLE NAK` replies. List three configuration or physical causes.
2. A DH+ network has stations 01, 02, 03, and 40 octal. Why might token rotation be slower than with stations 01, 02, 03, and 04 octal?
3. A PLC-5 needs 24 analog inputs plus 96 discrete I/O points on RIO. How would you divide this between discrete rack image and block transfers?
4. Compute the wire time of a 30-byte DF1 packet at 9600 baud with 10 bits per byte.

**Conclusion**

DF1, DH+, and Remote I/O form the foundation of classic Allen-Bradley architectures. DF1 supplies a flexible serial transport for PCCC, DH+ provides a peer-to-peer controller network, and RIO provides deterministic distributed I/O. Understanding frame formats, addressing conventions, cable rules, and PCCC semantics is essential both for maintaining brownfield systems and for planning phased migration to EtherNet/IP. Specific limits and defaults vary by processor family, module series, and firmware, so confirm them against the device documentation before changing a live system.

**Related Topics**

- PCCC command set and file-type addressing for PLC-5, SLC 500, and MicroLogix
- DH-485 (RS-485 token-passing network for SLC 500 and MicroLogix)
- ControlNet and DeviceNet as successors for I/O and peer networking
- EtherNet/IP and the CIP PCCC Object for legacy messaging
- 1756-DHRIO configuration and routing in ControlLogix
- RSLinx driver configuration (DF1, KT, Ethernet devices)
- Block transfer programming for analog modules
- Serial-to-Ethernet gateways and protocol converters
- Legacy network security hardening and segmentation
- Migration planning from PLC-5/SLC 500 to Logix platforms