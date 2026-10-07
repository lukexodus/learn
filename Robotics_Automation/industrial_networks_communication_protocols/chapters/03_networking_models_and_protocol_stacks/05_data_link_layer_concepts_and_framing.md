## Data Link Layer Concepts and Framing


### Overview

The **Data Link Layer (OSI Layer 2)** provides reliable, node-to-node transfer of data across a single physical link or network segment. It takes the raw bit stream offered by the Physical Layer (OSI Layer 1), which transmits unstructured bits over a medium, and organizes it into discrete units called **frames**. It adds addressing for local delivery, detects (and sometimes corrects) transmission errors, and arbitrates access to shared media.

In industrial networks, the Data Link Layer is where much of the determinism, robustness, and performance of a fieldbus or Industrial Ethernet protocol is decided. Media access methods (master/slave polling, token passing, bitwise arbitration, time-slotted access), frame formats, and error detection all live here. Many fieldbus protocols implement only OSI Layers 1, 2, and 7, so Layer 2 carries functions that IP-based stacks distribute across Layers 3-4.

**Key Points**

- The Data Link Layer converts a stream of bits into **frames**, adds **addressing** (MAC or node addresses), performs **error detection**, and controls **media access**.
- It is commonly divided into two sublayers defined by IEEE 802: **Logical Link Control (LLC, IEEE 802.2)** and **Media Access Control (MAC)**.
- Framing, addressing, and access control schemes differ substantially between protocols such as Modbus RTU, PROFIBUS, CAN, and Ethernet, and these differences drive latency, determinism, and topology constraints.
- Error detection at Layer 2 (CRC, parity, checksums) detects corruption on a single link; end-to-end integrity remains the concern of higher layers.

### Core Functions

| Function | Description |
| --- | --- |
| Framing | Delimiting the start and end of a unit of data within the bit stream |
| Physical (link-local) addressing | Identifying the source and destination on the local segment (MAC address, node ID, CAN identifier) |
| Error detection | Detecting bit errors with parity, checksum, LRC, or CRC |
| Error correction / retransmission | Optional forward error correction (FEC) or automatic repeat request (ARQ) |
| Flow control | Preventing a fast sender from overwhelming a slow receiver (e.g., IEEE 802.3x PAUSE, credit or polling schemes) |
| Media access control | Arbitrating access to a shared medium (polling, token passing, CSMA/CD, CSMA/BA, TDMA) |
| Link management | Establishing, maintaining, and releasing logical links, where the protocol defines them |

### Sublayers

#### Logical Link Control (LLC, IEEE 802.2)

LLC provides an interface between the network layer and the MAC sublayer and can multiplex multiple upper-layer protocols over a single MAC. It uses a header with a **DSAP** (Destination Service Access Point), **SSAP** (Source Service Access Point), and a control field. In modern Ethernet deployments, LLC is often replaced by the **EtherType** field in the Ethernet II frame, which identifies the upper-layer protocol directly.

#### Media Access Control (MAC)

The MAC sublayer manages frame construction, addressing, and access to the shared physical medium. For Ethernet, this includes the MAC address, the frame format, and (in half-duplex operation) CSMA/CD. For CAN, the MAC implements bitwise arbitration. For PROFIBUS, the MAC coordinates token passing and master/slave polling.

### Framing

Framing is how a receiver determines where one frame ends and the next begins within a continuous stream of bits or characters.

#### Framing Methods

| Method | Mechanism | Used In |
| --- | --- | --- |
| Character count | A header field states the frame length | Some legacy protocols; PROFIBUS FDL uses a length field within delimited frames |
| Flag bytes with byte stuffing | A special flag byte delimits frames; occurrences of the flag inside data are escaped | PPP, SLIP, HDLC (asynchronous), DNP3-independent serial variants |
| Flag bits with bit stuffing | A special bit pattern (e.g., `01111110`) delimits frames; a `0` is inserted after five consecutive `1`s in data | HDLC, CAN (stuffing after five identical bits) |
| Physical layer coding violations | Reserved symbols outside the data-symbol alphabet mark frame boundaries | Ethernet (4B/5B start/end delimiters in 100BASE-TX), FDDI |
| Idle-time (silent interval) delimiting | A gap in transmission of a defined duration marks the frame boundary | Modbus RTU (3.5 character times) |
| Start/end delimiter characters | Dedicated characters delimit the frame | Modbus ASCII (`:` start, CR LF end), PROFIBUS FDL (SD1-SD4, ED) |
| Preamble and start frame delimiter | Alternating pattern for synchronization followed by a delimiter | Ethernet (7-byte preamble + 1-byte SFD) |

#### Bit Stuffing Example

In HDLC-style bit stuffing, the flag is `01111110`. To prevent this pattern from appearing in the data, the transmitter inserts a `0` after every run of five consecutive `1`s, and the receiver removes it.



```
Original data:  0110 1111 1101 0111 1110
                      ^^^^^ five 1s -> insert 0
Stuffed data:   0110 1111 1 0 101 0111 1 0 110
```

The receiver removes any `0` that follows five consecutive `1`s. CAN uses a related rule, inserting a complementary bit after five consecutive identical bits (of either polarity) to guarantee edges for resynchronization.

#### Byte Stuffing Example

In byte stuffing, a flag byte such as `0x7E` inside data is replaced by an escape byte `0x7D` followed by the flag XORed with `0x20`:

| Original byte | Transmitted bytes |
| --- | --- |
| `0x7E` (flag) | `0x7D 0x5E` |
| `0x7D` (escape) | `0x7D 0x5D` |

### Error Detection

Layer 2 detects errors introduced by noise, crosstalk, or interference. Detection is a matter of adding redundancy that the receiver can verify.

| Method | Description | Detection Strength | Used In |
| --- | --- | --- | --- |
| Parity bit | One bit makes the count of 1s even or odd | Detects any odd number of bit errors | UART character framing (Modbus RTU, serial) |
| Longitudinal Redundancy Check (LRC) | Two's complement of the sum of bytes | Weak; simple to compute | Modbus ASCII |
| Checksum | Sum of data words, often folded | Moderate | Some legacy protocols, PROFIBUS FDL (arithmetic checksum FCS) |
| Cyclic Redundancy Check (CRC) | Polynomial division remainder | Strong; detects all burst errors up to the CRC length | Ethernet (CRC-32), Modbus RTU (CRC-16), CAN (CRC-15) |

#### CRC Fundamentals

A CRC treats the message bits as coefficients of a polynomial $M(x)$ and divides by a generator polynomial $G(x)$ of degree $r$. The transmitted frame is the message followed by the $r$-bit remainder:

$$T(x) = x^{r} M(x) + R(x), \quad R(x) = x^{r} M(x) \bmod G(x)$$

The receiver divides the entire received frame by $G(x)$; a nonzero remainder indicates an error.

Common generator polynomials in industrial and network use:

| CRC | Generator Polynomial | Used In |
| --- | --- | --- |
| CRC-16 (Modbus, ANSI/IBM) | $x^{16} + x^{15} + x^{2} + 1$ (reflected constant `0xA001`) | Modbus RTU |
| CRC-15 (CAN) | $x^{15} + x^{14} + x^{10} + x^{8} + x^{7} + x^{4} + x^{3} + 1$ | CAN 2.0 |
| CRC-32 (IEEE 802.3) | $x^{32} + x^{26} + x^{23} + x^{22} + x^{16} + x^{12} + x^{11} + x^{10} + x^{8} + x^{7} + x^{5} + x^{4} + x^{2} + x + 1$ | Ethernet FCS |

**Example**: Modbus RTU CRC-16 implementation in Python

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
    return crc & 0xFFFF

frame = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
crc = crc16_modbus(frame)
# Modbus RTU transmits the CRC low byte first
full_frame = frame + bytes([crc & 0xFF, (crc >> 8) & 0xFF])
print(full_frame.hex(" ").upper())
```

**Output**



```
01 03 00 00 00 02 C4 0B
```

**Example**: Ethernet CRC-32 verification with Python's standard library

```python
import zlib

payload = b"industrial-ethernet-frame-payload-example"
fcs = zlib.crc32(payload) & 0xFFFFFFFF
print(f"CRC-32: 0x{fcs:08X}")
```

The `zlib.crc32` function computes the same CRC-32 polynomial used by the Ethernet FCS, although the Ethernet FCS is computed over the header and payload with a specific bit ordering and byte order on the wire. [Inference] A byte-for-byte match with an on-wire FCS requires the same field coverage and byte-order handling.

#### Hamming Distance and Detection Capability

The **Hamming distance** $d$ between two valid codewords is the number of bit positions in which they differ. A code with minimum Hamming distance $d_{min}$ can:

- Detect up to $d_{min} - 1$ bit errors.
- Correct up to $\left\lfloor \frac{d_{min} - 1}{2} \right\rfloor$ bit errors.

Industrial links generally rely on detection plus retransmission rather than forward error correction, because retransmission is simpler and the link error rate is low in well-installed systems.

### Error Control and Flow Control

#### Automatic Repeat Request (ARQ)

| Scheme | Behavior |
| --- | --- |
| Stop-and-wait | Sender transmits one frame and waits for an acknowledgment before sending the next |
| Go-Back-N | Sender transmits up to $N$ frames; on error, retransmits from the erroneous frame onward |
| Selective repeat | Only the erroneous frames are retransmitted |

Most industrial fieldbuses use simple request/response (a form of stop-and-wait, often with a timeout and retry count handled at Layer 2 or Layer 7) or cyclic exchange where a lost update is simply replaced by the next cycle. Ethernet does not retransmit at Layer 2 in normal operation; corrupted frames are silently discarded and recovery is handled by higher layers (e.g., TCP) or by cyclic refresh in real-time protocols.

#### Flow Control

- **IEEE 802.3x PAUSE frames**: A receiver can request the sender to pause transmission for a specified time. Priority-based flow control (IEEE 802.1Qbb) applies pauses per traffic class.
- **Polling and scheduling**: Master/slave and TDMA schemes inherently regulate traffic because a node transmits only when polled or during its assigned slot.

### Addressing

| Scheme | Size | Example |
| --- | --- | --- |
| Ethernet MAC address | 48 bits (6 bytes) | `00:1A:2B:3C:4D:5E` |
| Modbus RTU slave address | 8 bits (1-247 for slaves, 0 = broadcast) | `0x01` |
| PROFIBUS station address | 7 bits (0-126, 126 default, 127 broadcast) | `0x0A` |
| CAN identifier | 11 bits (standard) or 29 bits (extended) | `0x123` |
| DeviceNet MAC ID | 6 bits (0-63) | `0x05` |

An Ethernet MAC address consists of a 24-bit **Organizationally Unique Identifier (OUI)** assigned by the IEEE Registration Authority and a 24-bit vendor-assigned portion. The least significant bit of the first byte distinguishes unicast (0) from multicast/broadcast (1), and the second least significant bit distinguishes globally administered (0) from locally administered (1) addresses. The broadcast address is `FF:FF:FF:FF:FF:FF`.

**CAN identifiers** are not node addresses; they identify the *message content* and simultaneously define the arbitration priority (lower numeric value wins).

### Media Access Control Methods

The MAC method determines who may transmit and when. It is the principal determinant of latency and determinism at Layer 2.

| Method | Mechanism | Determinism | Used In |
| --- | --- | --- | --- |
| Master/slave (polling) | The master addresses each slave in turn; slaves respond only when addressed | High (bounded by poll cycle) | Modbus RTU, AS-Interface, IO-Link, PROFIBUS DP (master-to-slave) |
| Token passing | A token grants the right to transmit; it circulates among masters | Bounded by token rotation time | PROFIBUS (master-to-master), Token Ring |
| CSMA/CD | Nodes listen before transmitting and detect collisions, backing off randomly | Non-deterministic | Legacy half-duplex Ethernet (shared medium) |
| CSMA/CA | Collision avoidance using channel reservation or backoff | Non-deterministic | IEEE 802.11 wireless |
| CSMA/BA (bitwise arbitration) | Nodes transmit simultaneously; dominant bits overwrite recessive ones so the highest priority message wins without destruction | Deterministic for highest-priority messages | CAN, DeviceNet, CANopen |
| TDMA (time-slotted) | Fixed time slots assigned to each node or traffic class | High (hard real-time) | PROFINET IRT, SERCOS III, POWERLINK, TTEthernet, TSN scheduled traffic |
| Summation frame / on-the-fly | One frame traverses all nodes; each node reads and inserts data as it passes | High | EtherCAT |
| Full-duplex switched | No shared medium; the switch buffers frames per port | Determinism depends on queueing and prioritization | Modern switched Ethernet |

#### CSMA/CD Backoff

When a collision occurs in half-duplex Ethernet, each station waits a random number of slot times chosen from $\{0, 1, \ldots, 2^{k} - 1\}$, where $k = \min(n, 10)$ and $n$ is the number of collisions experienced for the frame (truncated binary exponential backoff). After 16 failed attempts, the frame is dropped. The slot time for 10/100 Mbit/s Ethernet is 512 bit times. Modern industrial Ethernet is almost exclusively full-duplex and switched, so CSMA/CD is rarely active.

#### CAN Bitwise Arbitration

On a CAN bus, a dominant bit (logical 0) overrides a recessive bit (logical 1). While sending the identifier, each node also reads the bus. If a node sends a recessive bit but reads a dominant bit, it has lost arbitration and stops transmitting, retrying after the winning frame completes. The message with the numerically lowest identifier therefore wins without any data loss or delay for the winner.

```mermaid
sequenceDiagram
    participant A as Node A (ID 0x120)
    participant B as Node B (ID 0x100)
    participant Bus as CAN Bus (wired-AND)
    A->>Bus: SOF + ID bits (0x120 = 001 0010 0000)
    B->>Bus: SOF + ID bits (0x100 = 001 0000 0000)
    Note over A,B: Bits match until bit 8 of the identifier
    A->>Bus: recessive (1)
    B->>Bus: dominant (0)
    Bus-->>A: reads dominant (0) - arbitration lost
    Bus-->>B: reads dominant (0) - continues
    Note over A: Node A stops and retries after frame ends
    B->>Bus: Completes frame transmission
```

### Frame Formats

#### Ethernet II Frame

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble | 7 | Alternating `10101010` pattern for clock synchronization |
| Start Frame Delimiter (SFD) | 1 | `10101011` marks the start of the frame |
| Destination MAC | 6 | Destination address |
| Source MAC | 6 | Source address |
| 802.1Q VLAN tag (optional) | 4 | TPID `0x8100` + PCP (3 bits) + DEI (1 bit) + VID (12 bits) |
| EtherType / Length | 2 | Values >= 0x0600 indicate EtherType; values <= 1500 indicate an IEEE 802.3 length |
| Payload | 46-1500 | Data, padded to reach the minimum |
| Frame Check Sequence (FCS) | 4 | CRC-32 |

The minimum Ethernet frame (excluding preamble and SFD) is 64 bytes and the maximum standard frame is 1518 bytes (1522 with a VLAN tag). The minimum size ensures that a sender is still transmitting when a collision signal returns in half-duplex operation.

**Common industrial EtherTypes**

| EtherType | Protocol |
| --- | --- |
| `0x0800` | IPv4 |
| `0x86DD` | IPv6 |
| `0x0806` | ARP |
| `0x8100` | 802.1Q VLAN tag |
| `0x88CC` | LLDP |
| `0x8892` | PROFINET RT |
| `0x88A4` | EtherCAT |
| `0x88AB` | POWERLINK |
| `0x88B8` | IEC 61850 GOOSE |
| `0x88BA` | IEC 61850 Sampled Values |
| `0x88E3` | Media Redundancy Protocol (MRP) |
| `0x88F7` | IEEE 1588 PTP |

Frame illustration:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 130" width="760" height="130" font-family="monospace" font-size="11">
<title>Ethernet II Frame Layout (svg_diagram)</title>
<text x="380" y="16" text-anchor="middle" font-weight="bold">Ethernet II Frame Layout (svg_diagram)</text>
<rect x="10" y="30" width="80" height="44" fill="#e5e7eb" stroke="#374151" />
<text x="50" y="50" text-anchor="middle">Preamble</text>
<text x="50" y="65" text-anchor="middle">7 B</text>
<rect x="90" y="30" width="50" height="44" fill="#e5e7eb" stroke="#374151" />
<text x="115" y="50" text-anchor="middle">SFD</text>
<text x="115" y="65" text-anchor="middle">1 B</text>
<rect x="140" y="30" width="90" height="44" fill="#dbeafe" stroke="#1e3a8a" />
<text x="185" y="50" text-anchor="middle">Dest MAC</text>
<text x="185" y="65" text-anchor="middle">6 B</text>
<rect x="230" y="30" width="90" height="44" fill="#dbeafe" stroke="#1e3a8a" />
<text x="275" y="50" text-anchor="middle">Src MAC</text>
<text x="275" y="65" text-anchor="middle">6 B</text>
<rect x="320" y="30" width="80" height="44" fill="#fef3c7" stroke="#92400e" stroke-dasharray="4" />
<text x="360" y="50" text-anchor="middle">VLAN Tag</text>
<text x="360" y="65" text-anchor="middle">4 B (opt)</text>
<rect x="400" y="30" width="70" height="44" fill="#dcfce7" stroke="#14532d" />
<text x="435" y="50" text-anchor="middle">EtherType</text>
<text x="435" y="65" text-anchor="middle">2 B</text>
<rect x="470" y="30" width="190" height="44" fill="#fef9c3" stroke="#713f12" />
<text x="565" y="50" text-anchor="middle">Payload</text>
<text x="565" y="65" text-anchor="middle">46-1500 B</text>
<rect x="660" y="30" width="90" height="44" fill="#fee2e2" stroke="#7f1d1d" />
<text x="705" y="50" text-anchor="middle">FCS</text>
<text x="705" y="65" text-anchor="middle">4 B (CRC-32)</text>
<text x="10" y="100" font-size="10">Bytes counted on the wire; the FCS covers destination MAC through payload (including any VLAN tag and padding).</text>
</svg>

#### Modbus RTU Frame

| Field | Size | Description |
| --- | --- | --- |
| Silent interval | >= 3.5 character times | Frame start delimiter |
| Address | 1 byte | Slave address (0 = broadcast) |
| Function code | 1 byte | Requested operation |
| Data | 0-252 bytes | Function-specific data |
| CRC-16 | 2 bytes | Low byte first |
| Silent interval | >= 3.5 character times | Frame end delimiter |

The maximum RTU frame is 256 bytes (1 address + 1 function + 252 data + 2 CRC). If a gap of more than 1.5 character times occurs within a frame, the receiver treats the frame as incomplete and discards it.

#### Modbus ASCII Frame



```
: | Address (2 ASCII) | Function (2 ASCII) | Data (2n ASCII) | LRC (2 ASCII) | CR LF
```

Each data byte is transmitted as two ASCII hexadecimal characters. It is less efficient than RTU but tolerates long inter-character gaps.

#### PROFIBUS FDL Frame Types

| Frame | Start Delimiter | Description |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data (DA, SA, FC, FCS, ED) |
| SD2 | `0x68` | Variable length data (LE, LEr, SD2, DA, SA, FC, data, FCS, ED) |
| SD3 | `0xA2` | Fixed length with 8 bytes of data |
| SD4 | `0xDC` | Token frame (DA, SA) |
| SC | `0xE5` | Single character acknowledgment (short acknowledgment) |

PROFIBUS uses UART framing (11 bits per character: start, 8 data, even parity, stop) with an end delimiter `0x16` and an arithmetic checksum (FCS, the modulo-256 sum of the address, control, and data bytes).

#### CAN 2.0A (Standard) Data Frame

| Field | Size (bits) | Description |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Dominant bit |
| Identifier | 11 | Message identifier / priority |
| RTR | 1 | Remote transmission request |
| IDE | 1 | Identifier extension (0 = standard) |
| Reserved (r0) | 1 | Reserved |
| DLC | 4 | Data length code (0-8) |
| Data | 0-64 | 0-8 bytes |
| CRC | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive; receivers overwrite with dominant if the frame was received correctly |
| ACK delimiter | 1 | Recessive |
| End of Frame (EOF) | 7 | Recessive bits |

CAN 2.0B (extended) uses a 29-bit identifier. **CAN FD** extends the data field to up to 64 bytes, uses a larger CRC (CRC-17 or CRC-21, depending on payload length), and can switch to a higher bit rate during the data phase.

CAN provides built-in error handling through five error detection mechanisms: bit monitoring, bit stuffing checks, frame checks, ACK checks, and CRC checks. Error counters (transmit and receive) move a node through **error-active**, **error-passive**, and **bus-off** states so a faulty node cannot disable the bus indefinitely.

### Physical Address Resolution and Switching

At Layer 2 on Ethernet, **switches** forward frames based on the destination MAC address using a **MAC address table** (CAM table) learned dynamically from source addresses.

1. On receipt, the switch records the source MAC and ingress port.
2. If the destination MAC is in the table, the frame is forwarded only to the associated port.
3. If the destination is unknown, or the frame is broadcast/multicast, the frame is **flooded** to all ports except the ingress port (subject to VLAN and multicast filtering).
4. Table entries age out after a configurable timer (commonly 300 seconds).

Switching modes include **store-and-forward** (receives the entire frame, verifies the FCS, then forwards) and **cut-through** (begins forwarding after reading the destination MAC, lowering latency but potentially propagating corrupted frames). Behavior and latency vary by device and vendor.

```mermaid
flowchart TD
    A["Frame arrives on ingress port"] --> B["Learn source MAC and port"]
    B --> C{"Destination MAC in table?"}
    C -- "Yes" --> D{"Egress port equals ingress port?"}
    D -- "Yes" --> E["Filter (drop)"]
    D -- "No" --> F["Forward to the learned port"]
    C -- "No" --> G["Flood to all ports in VLAN except ingress"]
    A --> H{"Broadcast or multicast?"}
    H -- "Yes" --> G
```

### VLANs and Prioritization (IEEE 802.1Q / 802.1p)

The **802.1Q tag** inserts 4 bytes after the source MAC:

| Sub-field | Bits | Purpose |
| --- | --- | --- |
| TPID | 16 | `0x8100` identifies the tag |
| PCP (Priority Code Point) | 3 | 8 priority classes (0-7); the basis of 802.1p |
| DEI (Drop Eligible Indicator) | 1 | Indicates frames that may be dropped under congestion |
| VID (VLAN ID) | 12 | VLAN identifier (1-4094 usable) |

VLANs partition a physical network into separate broadcast domains, commonly used to isolate control traffic, diagnostics, and IT traffic in industrial plants. PCP-based prioritization allows real-time frames (for example, PROFINET RT typically mapped to priority 6) to be queued ahead of best-effort traffic in switches.

### Redundancy at Layer 2

| Protocol | Standard | Function |
| --- | --- | --- |
| STP / RSTP / MSTP | IEEE 802.1D / 802.1w / 802.1s | Loop prevention through a spanning tree; RSTP converges in a shorter time than STP |
| MRP | IEC 62439-2 | Media Redundancy Protocol for ring topologies, commonly used with PROFINET |
| DLR | ODVA | Device Level Ring for EtherNet/IP |
| PRP | IEC 62439-3 | Parallel Redundancy Protocol: two independent networks, zero recovery time |
| HSR | IEC 62439-3 | High-availability Seamless Redundancy: ring topology with duplicate frames in both directions |
| LACP | IEEE 802.1AX | Link aggregation for bandwidth and link redundancy |

Recovery times differ substantially: RSTP typically recovers in the order of milliseconds to seconds, MRP in the order of tens of milliseconds, and PRP/HSR with zero recovery time. [Inference] Exact figures depend on network size, configuration, and vendor implementation.

### Time-Sensitive Networking (TSN) at Layer 2

TSN is a set of IEEE 802.1 standards that add determinism to standard Ethernet at Layer 2.

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (generalized PTP profile) |
| IEEE 802.1Qbv | Time-aware shaper (scheduled gate control) |
| IEEE 802.1Qbu / 802.3br | Frame preemption |
| IEEE 802.1Qav | Credit-based shaper |
| IEEE 802.1CB | Frame replication and elimination for reliability |
| IEEE 802.1Qcc | Stream reservation and configuration |

### Encapsulation Within the Data Link Layer

Each layer wraps the data received from the layer above with its own header (and sometimes trailer). At Layer 2, the network layer packet becomes the frame payload:

```mermaid
flowchart LR
    A["Application data"] --> B["Transport segment<br/>(TCP/UDP header + data)"]
    B --> C["Network packet<br/>(IP header + segment)"]
    C --> D["Data link frame<br/>(Ethernet header + packet + FCS)"]
    D --> E["Physical layer bits"]
```

### Practical Example: Parsing an Ethernet Frame

The following Python example extracts Layer 2 fields from a raw Ethernet frame (without preamble and SFD, and assuming FCS is not included, as is typical in packet captures):

```python
import struct

def parse_ethernet(frame: bytes):
    dst, src = frame[0:6], frame[6:12]
    ethertype = struct.unpack("!H", frame[12:14])[0]
    offset = 14
    vlan = None
    if ethertype == 0x8100:
        tci, ethertype = struct.unpack("!HH", frame[14:18])
        vlan = {"pcp": tci >> 13, "dei": (tci >> 12) & 1, "vid": tci & 0x0FFF}
        offset = 18
    fmt = lambda b: ":".join(f"{x:02X}" for x in b)
    return {
        "dst": fmt(dst),
        "src": fmt(src),
        "vlan": vlan,
        "ethertype": f"0x{ethertype:04X}",
        "payload_len": len(frame) - offset,
    }

# PROFINET RT frame example (VLAN priority 6, VID 0) with truncated payload
frame = bytes.fromhex(
    "01 0E CF 00 00 00"      # Destination (PROFINET multicast)
    "00 1B 1B 12 34 56"      # Source
    "81 00 C0 00"            # 802.1Q tag: PCP=6, DEI=0, VID=0
    "88 92"                  # EtherType: PROFINET RT
    "FE FF 00 00 00 00 00 00" # Payload (truncated example)
)
print(parse_ethernet(frame))
```

**Output**



```
{'dst': '01:0E:CF:00:00:00', 'src': '00:1B:1B:12:34:56', 'vlan': {'pcp': 6, 'dei': 0, 'vid': 0}, 'ethertype': '0x8892', 'payload_len': 8}
```

### Efficiency and Overhead

**Frame efficiency** is the ratio of useful payload to total bits transmitted on the wire. For Ethernet with a payload of $L$ bytes (no VLAN tag), including the preamble, SFD, header, FCS, and inter-frame gap (20 bytes overhead outside the frame proper plus 18 bytes header and FCS):

$$\eta = \frac{L}{L + 38}$$

| Payload (bytes) | Efficiency |
| --- | --- |
| 46 (minimum) | $46 / 84 \approx 54.8\%$ |
| 100 | $100 / 138 \approx 72.5\%$ |
| 1500 (maximum) | $1500 / 1538 \approx 97.5\%$ |

Industrial control traffic typically consists of small frames (tens of bytes of process data), so efficiency is low for individual frames. Protocols such as EtherCAT mitigate this by aggregating the data of many devices into a single frame.

For a serial link, efficiency depends on the UART overhead (typically 10-11 bits per 8 data bits, so 72-80%) and the frame overhead. For Modbus RTU reading $n$ registers, the response contains $5 + 2n$ bytes (address, function, byte count, $2n$ data bytes, 2 CRC), and the total time is:

$$t_{resp} = \frac{(5 + 2n) \times 11}{\text{baud}} + t_{3.5}$$

### Common Layer 2 Issues in Industrial Networks

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| High CRC/FCS error counters | Cabling, EMI, connector faults (physical layer origin) | Check interface counters, test cabling |
| Runt or giant frames | Duplex mismatch, faulty NIC, MTU mismatch | Inspect switch counters and captures |
| Late collisions | Duplex mismatch or cable too long in half-duplex | Force matching speed/duplex settings or use auto-negotiation on both ends |
| Broadcast storm | Layer 2 loop without spanning tree | Enable RSTP/MRP, check for loops |
| MAC flapping | Loops, duplicate MAC addresses, or misconfigured redundancy | Review switch logs for MAC move events |
| Frames dropped for real-time traffic | Missing VLAN priority mapping, congested queues | Verify PCP mapping and QoS configuration |
| CAN bus-off | Wrong bit rate, missing termination, faulty node | Verify bit timing, termination, and the error counters |

### Conclusion

The Data Link Layer transforms a raw bit stream into structured, addressable, error-checked frames and governs how multiple nodes share a medium. In industrial networks, framing methods (silent intervals, delimiters, preambles, bit stuffing), error detection (parity, LRC, CRC), and media access methods (polling, token passing, bitwise arbitration, time-slotted scheduling, full-duplex switching) determine achievable latency, jitter, robustness, and topology. Understanding Layer 2 is essential for interpreting packet captures, sizing cycle times, designing redundancy, segmenting traffic with VLANs, and diagnosing field problems.

**Related Topics**

- Network Layer concepts and IP addressing in industrial networks
- Ethernet switching, MAC learning, and VLAN design for plant networks
- Time-Sensitive Networking (TSN) scheduling and stream reservation
- Layer 2 redundancy protocols (RSTP, MRP, DLR, PRP, HSR)
- CAN and CAN FD bit timing, arbitration, and error confinement
- PROFIBUS FDL token management and timing parameters
- CRC theory: polynomial selection, Hamming distance, and hardware implementation
- Wireshark analysis of Layer 2 frames and industrial EtherTypes
- IEEE 802.1X port-based network access control and MACsec
- Industrial Ethernet cyclic communication and frame aggregation (EtherCAT, PROFINET IRT)