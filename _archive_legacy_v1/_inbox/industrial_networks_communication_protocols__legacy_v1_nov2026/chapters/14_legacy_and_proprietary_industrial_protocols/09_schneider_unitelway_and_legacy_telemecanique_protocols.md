## Schneider Uni-Telway and Legacy Telemecanique Protocols


### Introduction and Scope

Telemecanique, founded in France in 1924 and absorbed into Schneider Electric in the late 1980s, produced a distinct generation of PLCs (TSX 7, TSX 17, TSX 37 Micro, Premium) and a matching set of proprietary communication protocols. These are separate from the Modicon/Gould lineage (Modbus, Modbus Plus) that Schneider acquired later. **Uni-Telway** is the best-known Telemecanique serial protocol, and it sits inside a larger family built around the **X-Way** architecture and the **Uni-TE** application protocol.

This reference covers:

- The X-Way layered model and where Uni-Telway fits in it
- Physical, link, network, and application layer behavior
- Addressing, polling, and slave-to-slave relay
- The Uni-TE request/response model
- Configuration, tooling, troubleshooting, and security
- Related legacy protocols (Telway, Jbus, Fipway, Fipio, Ethway, Mapway)
- Migration and integration strategies

Byte-level details of Uni-Telway were distributed in Schneider/Telemecanique manuals and vary by controller family and firmware. Claims that are device-dependent or that I could not confirm from a primary source are marked **[Unverified]**. Verify them against the reference manual of the specific module or PLC before building production code.

### Historical Context and Protocol Family

| Protocol | Medium / Transport | Role | Typical Era |
| --- | --- | --- | --- |
| Telway | Proprietary serial/bus on TSX 7 era controllers | Original Telemecanique PLC-to-PLC/terminal link | 1980s [Unverified] |
| Uni-Telway | RS-485 (multi-drop) or RS-232 (point-to-point) | Master/slave serial link for PLCs, HMIs, programming terminals | Late 1980s to 2000s |
| Uni-TE | Carried over any X-Way link | Application-layer request/response messaging | Same as above |
| X-Way | Architecture spanning several media | Layered network model (addressing, routing, services) | Same as above |
| Jbus | RS-485/RS-232 | Modbus RTU-compatible protocol associated with Telemecanique/April | 1980s |
| Fipway | FIP (WorldFIP) bus | X-Way network over FIP | 1990s |
| Fipio | FIP (WorldFIP) bus | Remote I/O fieldbus for Premium/Atrium | 1990s |
| Ethway | Ethernet (IEEE 802.3) | X-Way over Ethernet | 1990s |
| Mapway | MAP token bus | X-Way over MAP 3.0 for large plants | Early 1990s [Unverified] |

Controller families that commonly spoke Uni-Telway include TSX 17, TSX Nano (07), TSX Micro (37), and TSX Premium/Atrium. Programming software such as PL7 Junior, PL7 Pro, and later Unity Pro (now Control Expert) used Uni-Telway on the PLC terminal port. Later Schneider platforms (for example Modicon M340) generally dropped native Uni-Telway in favor of Modbus and Ethernet **[Unverified per model]**.

### Architecture: X-Way Layering

X-Way is a layered communication architecture loosely following the OSI model. Uni-Telway implements only a subset of it: physical, data link, and application. Routing across heterogeneous networks (Uni-Telway, Fipway, Ethway) is handled by X-Way's network-layer addressing in gateway-capable modules.

```mermaid
flowchart TB
    subgraph APP["Layer 7 - Application: Uni-TE"]
        A1["Request codes: read/write objects, run/stop, identification"]
        A2["Response codes: request code + 0x30, 0xFE ACK, 0xFD NACK"]
    end
    subgraph NET["Layer 3 - Network: X-Way addressing"]
        N1["Network number / Station number / Gate"]
        N2["Routing between Uni-Telway, Fipway, Ethway"]
    end
    subgraph LNK["Layer 2 - Data Link: Uni-Telway"]
        L1["Master polling of slave addresses"]
        L2["Framing, checksum, acknowledgement"]
    end
    subgraph PHY["Layer 1 - Physical"]
        P1["RS-485 2-wire multi-drop or RS-232"]
        P2["Async serial, half duplex"]
    end
    APP --> NET --> LNK --> PHY
```

**Key Points**

- Uni-Telway is a link-level protocol. The functionality users interact with (read/write variables, run/stop a PLC) is defined by Uni-TE above it.
- The same Uni-TE messages can travel over Fipway or Ethway, so the application layer is largely medium-independent.

### Physical Layer

Uni-Telway is typically deployed on a shielded twisted pair with RS-485 signaling. RS-485 is a differential, half-duplex multi-drop standard (up to 32 unit loads per segment in the base specification). RS-232 point-to-point is also supported on some ports, notably PC-to-PLC programming links.

| Parameter | Typical Value | Notes |
| --- | --- | --- |
| Signaling | RS-485 2-wire (multi-drop) / RS-232 | Terminal ports often use a mini-DIN connector |
| Duplex | Half duplex | One transmitter on the bus at a time |
| Character format | 1 start, 8 data, parity bit, 1 stop | Odd parity is commonly used **[Unverified, confirm per device]** |
| Character length | 11 bits | Used in timing calculations below |
| Speeds | 1200 to 19200 bit/s common; 38400 on some modules | Default varies by device **[Unverified]** |
| Wiring | Shielded twisted pair, line polarization and termination | Termination at both bus ends |
| Maximum devices | Bounded by RS-485 loading and vendor limits | Vendor documents give module-specific limits **[Unverified]** |

Typical accessories included subscriber connection boxes (for example the TSX SCA family) and converter cables for connecting a PC to the PLC terminal port **[Unverified: model specifics]**.

**Character time**

$$T_c = \frac{N_{bits}}{B} = \frac{11}{B}$$

At $B = 19200$ bit/s, $T_c \approx 0.573\ \text{ms}$ per character.

### Link Layer: Master/Slave Polling

#### Roles and Addressing

Uni-Telway uses a single-master, multiple-slave model. The master owns the bus and polls each configured slave address in turn.

- **Master:** Holds the polling table and initiates every bus exchange. There is exactly one active master per segment. The master address is conventionally 0 **[Unverified]**.
- **Slaves:** Respond only when polled. Slave addresses are small integers (commonly in the 1 to 98 range) **[Unverified range]**.
- **Dual identity of a PLC slave:** A slave PLC typically presents separate **server** and **client** slave addresses, so it can both answer requests and originate its own. Exact allocation rules differ by controller **[Unverified]**.

#### Polling Cycle and Slave-Initiated Messages

Slaves cannot transmit unsolicited. A slave that wants to originate a request (for example, a PLC executing a read-variable function against another PLC) places the message in an outgoing buffer. It sends that message only when polled, and the master retrieves it and forwards it to the destination slave. This relay behavior gives slave-to-slave communication without breaking the strict master-driven discipline.

```mermaid
sequenceDiagram
    participant M as Master (addr 0)
    participant A as Slave A (client side)
    participant B as Slave B (server side)
    M->>A: Poll slave A
    A-->>M: Pending request addressed to B
    M->>B: Forward request to B
    B-->>M: Response to request
    M->>A: Poll slave A (deliver response)
    A-->>M: Link acknowledgement
```

The sequence above is conceptual. The exact number of link frames, acknowledgement handling, and retry logic are implementation details that may vary by module and firmware.

#### Frame Fields

The Uni-Telway link frame carries a Uni-TE or X-Way message plus control information. Representative logical fields:

| Field | Purpose |
| --- | --- |
| Start delimiter | ASCII control-character-based frame start **[Unverified: exact bytes]** |
| Destination / source link address | Slave or master addresses |
| Length | Number of data bytes in the frame |
| Data | X-Way/Uni-TE message (see Application Layer) |
| Checksum | Error detection, an 8-bit sum-type check rather than CRC-16 **[Unverified]** |

Because the framing uses control characters, frame boundaries are marked by delimiters and length rather than the inter-frame silence that Modbus RTU relies on. Timeout, retry, and turnaround behavior is configured per port, and the defaults depend on the module.

### Network Layer: X-Way Addressing and Routing

X-Way addresses identify a destination beyond the local link:

- **Network number:** Identifies the network segment (for example, a Uni-Telway segment or a Fipway network).
- **Station number:** Identifies the device on that network.
- **Gate / module position:** Identifies a rack/module/channel within the station, so a message can be steered to a specific communication module or application endpoint.

Gateway-capable modules (for example, a PLC with both a Uni-Telway port and a Fipway or Ethernet card) can route X-Way messages between networks. Numeric ranges for each address component differ by implementation **[Unverified]**.

### Application Layer: Uni-TE

Uni-TE defines request/response services independent of the medium. Each message begins with a one-byte code.

#### Response Coding Convention

- A positive response with data uses the request code plus `0x30`. For example, request `0x04` yields response `0x34`.
- `0xFE` is a positive acknowledgement carrying no data (typical for writes).
- `0xFD` is a negative response, followed by an error code.

#### Commonly Cited Request Codes

| Request | Code | Positive Response |
| --- | --- | --- |
| Read internal bit | `0x00` | `0x30` |
| Read internal word | `0x04` | `0x34` |
| Write internal bit | `0x10` | `0xFE` |
| Write internal word | `0x14` | `0xFE` |
| Identification | `0x0F` | `0x3F` |
| Run PLC | `0x24` | `0xFE` |
| Stop PLC | `0x25` | `0xFE` |
| Read objects | `0x36` | `0x66` |
| Write objects | `0x37` | `0x67` |

**[Unverified]** Code availability and payload layout differ across PLC families (TSX 17, Micro, Premium). Treat this table as an orientation aid and confirm against the specific controller's Uni-TE reference. Multi-byte values are generally transmitted least-significant byte first (little-endian) **[Unverified]**.

#### Illustrative Worked Decode

Assume a read of 4 internal words starting at word address 100. The layout below is illustrative **[Unverified: payload layout]**.

**Example**

Request Uni-TE PDU:



```
04 64 00 04 00
|  |---| |---|
|  addr  count
code (read internal words), address = 0x0064 = 100, count = 4
```

Positive response PDU:



```
34 34 12 01 00 FF 00 CD AB
|  |---| |---| |---| |---|
|  W100   W101  W102  W103
0x30 + 0x04
```

**Output**

| Word | Bytes (LSB first) | Value |
| --- | --- | --- |
| W100 | `34 12` | `0x1234` |
| W101 | `01 00` | `0x0001` |
| W102 | `FF 00` | `0x00FF` |
| W103 | `CD AB` | `0xABCD` |

### Typical Topologies

(svg_diagram) Uni-Telway multi-drop topology, drawn below:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img" aria-label="Uni-Telway multi-drop topology (svg_diagram)">
<title>Uni-Telway Multi-Drop Topology (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Uni-Telway Multi-Drop Topology (svg_diagram)</text>
<line x1="40" y1="130" x2="680" y2="130" stroke="currentColor" stroke-width="3" />
<rect x="28" y="118" width="12" height="24" fill="currentColor" opacity="0.5" />
<rect x="680" y="118" width="12" height="24" fill="currentColor" opacity="0.5" />
<text x="34" y="160" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Term.</text>
<text x="686" y="160" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Term.</text>
<line x1="120" y1="130" x2="120" y2="180" stroke="currentColor" stroke-width="2" />
<rect x="60" y="180" width="120" height="60" rx="6" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<text x="120" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Master PLC</text>
<text x="120" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">addr 0</text>
<line x1="270" y1="130" x2="270" y2="180" stroke="currentColor" stroke-width="2" />
<rect x="210" y="180" width="120" height="60" rx="6" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<text x="270" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Slave PLC</text>
<text x="270" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">addr 1</text>
<line x1="420" y1="130" x2="420" y2="180" stroke="currentColor" stroke-width="2" />
<rect x="360" y="180" width="120" height="60" rx="6" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<text x="420" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">HMI Terminal</text>
<text x="420" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">addr 2</text>
<line x1="570" y1="130" x2="570" y2="180" stroke="currentColor" stroke-width="2" />
<rect x="510" y="180" width="120" height="60" rx="6" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<text x="570" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Third-party Slave</text>
<text x="570" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">addr 3</text>
<text x="360" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">RS-485 shielded twisted pair (half duplex)</text>
</svg>

A common maintenance topology adds a PC running programming software to a PLC terminal port. In that case the PC behaves as the master toward a PLC that is configured as a slave (the default role of many terminal ports).

### Configuration on Telemecanique/Schneider Controllers

Configuration parameters vary across PL7 Junior/Pro and Unity/Control Expert, but the following categories are typical:

| Parameter | Description |
| --- | --- |
| Port mode | Uni-Telway master, Uni-Telway slave, or another protocol on the same port |
| Baud rate | Must match across all devices on the segment |
| Data bits / parity / stop bits | Must match exactly; parity mismatch is a leading cause of silent failures |
| Master address / slave address(es) | Unique per segment |
| Number of slaves / maximum address | Defines the master's polling table |
| Response timeout | Time the master waits for a slave reply before retrying or skipping |
| Retry count | Number of attempts before flagging a communication fault |

Application code initiates exchanges using communication function blocks such as `READ_VAR`, `WRITE_VAR`, `SEND_REQ`, and `DATA_EXCH`. A Structured Text-style illustration follows. Address string syntax and parameter names vary by software version **[Unverified]**.



```
(* Illustrative only: read 10 words (%MW100..%MW109) from slave address 3 *)
READ_VAR(ADDR('0.0.0.3'), '%MW', 100, 10, TimeoutMs, Report, DestBuffer);
```

### Python Tooling

The following code works with the parts of Uni-TE that are comparatively stable: the response-code convention and the positive/negative acknowledgement values. It leaves the link-layer wrapper as a documented stub, because framing and checksum bytes should be taken from the device manual.

```python
import struct
import time
import serial  # pip install pyserial

RESPONSE_OFFSET = 0x30
POSITIVE_ACK = 0xFE   # positive acknowledgement, no data
NEGATIVE_ACK = 0xFD   # negative response, followed by error code


def build_unite_request(code: int, payload: bytes = b"") -> bytes:
    """Build a raw Uni-TE PDU: one-byte request code plus payload."""
    return bytes([code]) + payload


def build_read_words_illustrative(address: int, count: int) -> bytes:
    """Illustrative layout (little-endian address and count).
    [Unverified] Confirm against the target controller's Uni-TE reference."""
    return build_unite_request(0x04, struct.pack("<HH", address, count))


def parse_unite_response(request_code: int, pdu: bytes):
    """Classify a Uni-TE response using the code + 0x30 convention."""
    if not pdu:
        return ("EMPTY", None)
    code = pdu[0]
    if code == NEGATIVE_ACK:
        err = pdu[1] if len(pdu) > 1 else None
        return ("NACK", err)
    if code == POSITIVE_ACK:
        return ("ACK", b"")
    if code == (request_code + RESPONSE_OFFSET) & 0xFF:
        return ("DATA", pdu[1:])
    return ("UNEXPECTED", pdu)


def wrap_link_frame(pdu: bytes, link_address: int) -> bytes:
    """Link-layer wrapper stub.
    Implement start delimiter, addressing, length and checksum exactly as
    specified in the device's Uni-Telway link-layer documentation."""
    raise NotImplementedError("Fill in from the Uni-Telway link-layer spec")


def capture(port: str, baud: int = 19200, duration: float = 30.0,
            gap_chars: float = 4.0):
    """Passive capture that groups bytes into bursts separated by idle gaps.
    Useful for studying real frames before writing a full driver. USB-serial
    adapters add buffering latency, so gap detection is approximate."""
    ser = serial.Serial(
        port, baudrate=baud, bytesize=serial.EIGHTBITS,
        parity=serial.PARITY_ODD, stopbits=serial.STOPBITS_ONE,
        timeout=0.001,
    )
    gap = gap_chars * 11 / baud
    buf, last = bytearray(), None
    t_end = time.monotonic() + duration

    def flush():
        if buf:
            print(f"{time.strftime('%H:%M:%S')} len={len(buf):3d}  "
                  f"{buf.hex(' ')}")
            buf.clear()

    while time.monotonic() < t_end:
        chunk = ser.read(256)
        now = time.monotonic()
        if chunk:
            if buf and last is not None and (now - last) > gap:
                flush()
            buf.extend(chunk)
            last = now
        elif buf and last is not None and (now - last) > gap:
            flush()
    flush()
    ser.close()
```

**Example**

```python
req = build_read_words_illustrative(100, 4)
print(req.hex(" "))          # 04 64 00 04 00

resp = bytes.fromhex("34 34 12 01 00 FF 00 CD AB")
status, data = parse_unite_response(0x04, resp)
words = struct.unpack("<4H", data)
print(status, [hex(w) for w in words])
```

**Output**



```
04 64 00 04 00
DATA ['0x1234', '0x1', '0xff', '0xabcd']
```

Run the capture function against a spare RS-485 adapter placed passively on a live bus to see real polling traffic. Compare the observed bytes with the manual to derive the exact link framing for your hardware.

### Performance Estimation

Serial polling performance is dominated by character time and turnaround delays. A transaction takes:

$$T_{txn} = n_{req} \cdot T_c + T_{ta} + n_{resp} \cdot T_c$$

where $n_{req}$ and $n_{resp}$ are the total bytes (PDU plus link overhead) in each direction and $T_{ta}$ is the slave turnaround time.

**Example**

Reading 10 words at 19200 bit/s, with illustrative assumptions of 6 bytes of link overhead per frame and a 5 ms turnaround:

- Request: 5-byte PDU + 6 = 11 bytes, which gives $11 \times 0.573 \approx 6.3\ \text{ms}$
- Response: 21-byte PDU + 6 = 27 bytes, which gives $27 \times 0.573 \approx 15.5\ \text{ms}$
- Turnaround: 5 ms

**Output**

$$T_{txn} \approx 6.3 + 5 + 15.5 \approx 26.8\ \text{ms}$$

For polling alone, assume a 4-byte poll plus a 2-byte idle reply and 2 ms turnaround. Ten idle slaves give a cycle of roughly $10 \times (6 \times 0.573 + 2) \approx 54\ \text{ms}$ before any data transfer. These figures are model estimates based on assumed overheads. Real timing depends on the module firmware, configured timeouts, and PLC scan synchronization.

### Other Legacy Telemecanique Protocols

#### Telway

Telway was the original Telemecanique PLC link used on early TSX 7 controllers. Uni-Telway later standardized the serial link on an open-ish master/slave model. Exact technical details of the original are sparsely documented publicly **[Unverified]**.

#### Jbus

Jbus is a master/slave serial protocol associated with Telemecanique that is closely related to **Modbus RTU**. Modbus RTU is a byte-oriented master/slave serial protocol using silent-interval frame delimiting and a CRC-16 error check. For basic function codes (read/write coils and registers), the two are generally interoperable on the wire. A commonly cited difference is documentation addressing convention: Jbus documentation often presented zero-based register numbers where Modbus references are one-based, producing an off-by-one confusion when mapping tables **[Unverified]**.

#### Fipway and Fipio

**Fipio** is a fieldbus based on WorldFIP, used for remote I/O on Premium and Atrium platforms and operating at around 1 Mbit/s. **Fipway** carries X-Way messages (including Uni-TE) over a FIP network for PLC-to-PLC communication **[Unverified: device-count limits]**.

#### Ethway

Ethway carried X-Way messages over Ethernet using Telemecanique-specific encapsulation. Later Ethernet modules bridged X-Way/Uni-TE-style services over TCP/IP, commonly on port 502 alongside Modbus/TCP **[Unverified]**.

#### Mapway

Mapway mapped X-Way onto MAP (Manufacturing Automation Protocol) token-bus networks for large installations, and it is largely obsolete **[Unverified]**.

### Comparison: Uni-Telway vs Modbus RTU

| Aspect | Uni-Telway | Modbus RTU |
| --- | --- | --- |
| Topology | Single master, multiple slaves | Single master, multiple slaves |
| Frame delimiting | Control-character/length based **[Unverified]** | Silent interval (about 3.5 character times) |
| Error check | Checksum **[Unverified]** | CRC-16 |
| Slave-initiated traffic | Yes, via polling and master relay | No |
| Application services | Rich Uni-TE set (identification, run/stop, object access) | Compact function-code set (coils, registers) |
| Routing across networks | X-Way network addressing | None natively |
| Ecosystem today | Legacy, declining | Ubiquitous |

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No devices respond | Baud/parity mismatch | Verify identical character format on all devices |
| Intermittent timeouts | Missing termination, noise, long stubs | Terminate both ends, use shielded twisted pair, shorten drops |
| Garbled data at one device | Reversed A/B polarity | Swap the pair at that node |
| One slave never answers | Duplicate or wrong address; not in master's polling table | Confirm unique addresses and polling range |
| Master reports slave faults sporadically | Timeout too short for a heavily loaded slave | Increase response timeout; reduce poll list |
| Programming software cannot connect | Port set to a different protocol | Reconfigure terminal port or use the matching driver/cable |
| Everything works until a drive starts | Electrical noise / ground loop | Check shield grounding, separate from power cabling |

Behavior and diagnostics differ by hardware generation, so consult the diagnostic words and bits documented for the specific communication module.

### Security Considerations

- **No authentication or encryption:** Uni-TE has no native mechanism to verify who is sending a request. Services such as run/stop and writes to program or data memory can be invoked by anyone with bus access.
- **Physical access is the trust boundary:** Anyone who can attach to the RS-485 segment or terminal port can act as a master.
- **Gateway exposure:** When a Uni-Telway segment is bridged to Ethernet (via a gateway or a PLC with an Ethernet module), the previously isolated serial bus may become reachable over IP. Place such gateways behind firewalls and segment them from enterprise networks.
- **Mitigation:** Restrict terminal-port access, lock cabinets, disable unused ports, and restrict gateway rules to specific source hosts and requests where the device supports it.

### Migration and Integration Strategies

1. **Inventory:** Record every Uni-Telway master/slave, addresses, speeds, and which application blocks (`READ_VAR`, `SEND_REQ`, and so on) depend on the link.
2. **Protocol conversion:** Third-party and Schneider gateways exist that map Uni-Telway or Uni-TE to Modbus RTU/TCP or other protocols **[Unverified: product availability]**. Convert at the boundary so legacy PLCs remain untouched.
3. **SCADA/OPC access:** Historic SCADA drivers and OPC servers (such as Schneider's OPC Factory Server) included Uni-Telway drivers **[Unverified: version support]**. Where possible, retain the OPC layer so upper-level systems are decoupled from the field link.
4. **Phased replacement:** Replace slaves first (HMIs and I/O stations) with Modbus-capable devices, then migrate the master, keeping a gateway as a transition layer.
5. **Spare strategy:** Stock RS-485 converters, terminal-port cables, and known-good configuration backups, since compatible hardware is increasingly hard to procure.

**Key Points**

- Uni-Telway is a master-driven serial link (typically RS-485) carrying Uni-TE messages, with slave-to-slave traffic relayed through the master.
- Uni-TE responses follow the "request code + `0x30`" convention, with `0xFE` as a data-less positive acknowledgement and `0xFD` as a negative response.
- X-Way adds network/station/gate addressing so messages can cross Uni-Telway, Fipway, and Ethway segments.
- Related legacy protocols (Jbus, Fipio, Fipway, Ethway, Mapway) share the Telemecanique lineage, with Jbus being the most interoperable with Modbus RTU.
- The protocol has no built-in security, so physical and network access control matter.
- Byte-level framing and Uni-TE payload layouts are family- and firmware-specific. Confirm them against the target device's manual before implementation.

**Conclusion**

Uni-Telway remains relevant mainly in brownfield plants running TSX Micro and Premium-era equipment. Understanding its master/slave polling model, the X-Way addressing scheme, and the Uni-TE request/response conventions makes it possible to maintain these systems, capture and diagnose traffic, and plan staged migrations to Modbus and Ethernet-based architectures.

**Related Topics**

- Modbus RTU framing, CRC-16, and timing
- Jbus-to-Modbus register mapping
- WorldFIP/FIP and Fipio remote I/O architecture
- Schneider Modbus Plus (token-passing peer network)
- RS-485 physical design: termination, biasing, grounding, and shielding
- Serial-to-Ethernet gateways and protocol converters
- OPC servers for legacy PLC connectivity
- PL7 to Control Expert application migration
- Industrial serial protocol security and segmentation