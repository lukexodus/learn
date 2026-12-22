## CC Link and CC Link IE


### Overview and Scope

**CC-Link** (Control & Communication Link) is an open industrial network family originated by Mitsubishi Electric and now managed by the **CC-Link Partner Association (CLPA)**. The product literature spells it with a hyphen. The family has two lines:

- **CC-Link (classic)**: a serial fieldbus on RS-485 physical media, running from 156 kbps to 10 Mbps.
- **CC-Link IE** (Industrial Ethernet): a set of Gigabit and Fast Ethernet based networks. It includes CC-Link IE Controller, CC-Link IE Field, CC-Link IE Field Basic and CC-Link IE TSN.

All members use a **cyclic data model** built on bit and word link areas that are refreshed into PLC device memory. Most also provide a **transient (message) channel**, which is used for parameters, diagnostics and acyclic access. On Ethernet-based members, transient access commonly uses the CLPA-defined **SLMP** (Seamless Message Protocol).

**Key Points**

- Classic CC-Link is a master/slave bus with broadcast polling. Cyclic data is organized as **RX/RY** (bit data) and **RWr/RWw** (word data).
- CC-Link IE Controller links PLCs with each other. CC-Link IE Field, Field Basic and TSN link controllers with field devices.
- CC-Link IE TSN uses IEEE time-sensitive networking mechanisms so that cyclic control traffic and general Ethernet traffic can share one network.
- SLMP gives uniform message access to devices across networks, over TCP/UDP on Ethernet.
- CSP+ (CC-Link Family System Profile) files describe devices to engineering tools, much as EDS files do for CIP networks.
- The CC-Link family is standardized in the IEC 61158 / IEC 61784 series under communication profile family CPF 8. Specific type and profile numbers depend on the family member.
- Figures below are commonly published values. Limits depend on the module, firmware and specification version, so confirm them in the relevant manual.

### Family Evolution and Positioning

| Network | Introduced (approx.) | Medium | Speed | Primary role |
| --- | --- | --- | --- | --- |
| CC-Link Ver.1.00 / 1.10 | Late 1990s / early 2000s | RS-485 shielded twisted pair | 156 kbps – 10 Mbps | Remote I/O, remote devices, local PLC links |
| CC-Link Ver.2.00 | Mid 2000s | Same | Same | Extended cyclic (more data per station) |
| CC-Link/LT | Early 2000s | Dedicated 4-wire flat cable | Low-speed bit level | Compact, wiring-saving I/O |
| CC-Link Safety | Mid 2000s | Same as CC-Link | Same | Safety remote I/O |
| CC-Link IE Controller | Late 2000s | Multimode optical fiber, dual loop | 1 Gbps | Controller-to-controller data sharing |
| CC-Link IE Field | Late 2000s | Cat5e or better, 1000BASE-T | 1 Gbps | Controller-to-field-device |
| CC-Link IE Field Basic | Mid 2010s | Standard Ethernet, 100BASE-TX | 100 Mbps | Cost-sensitive control on standard Ethernet |
| CC-Link IE TSN | Specification released late 2018 | Ethernet with TSN-capable devices | 1 Gbps (100 Mbps devices also supported) | Deterministic control and motion with converged traffic |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" role="img">
<title>CC-Link Family Network Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="780" height="430" fill="#ffffff" stroke="#888888" />
<text x="390" y="30" font-family="sans-serif" font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link Family Network Hierarchy (svg_diagram)</text>
<rect x="20" y="50" width="740" height="62" fill="#e6d8f5" stroke="#555555" />
<text x="390" y="76" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Information Layer</text>
<text x="390" y="96" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">Standard Ethernet, SLMP, SCADA / MES / database connectivity</text>
<line x1="390" y1="112" x2="390" y2="132" stroke="#555555" stroke-width="2" />
<rect x="20" y="132" width="740" height="62" fill="#cfe8ff" stroke="#555555" />
<text x="390" y="158" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Controller Layer</text>
<text x="390" y="178" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">CC-Link IE Controller Network (1 Gbps, optical dual loop, PLC-to-PLC link devices)</text>
<line x1="390" y1="194" x2="390" y2="214" stroke="#555555" stroke-width="2" />
<rect x="20" y="214" width="236" height="76" fill="#d8f0d0" stroke="#555555" />
<text x="138" y="242" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link IE TSN</text>
<text x="138" y="262" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">1 Gbps, IEEE TSN</text>
<text x="138" y="278" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">control + motion + IT traffic</text>
<rect x="272" y="214" width="236" height="76" fill="#d8f0d0" stroke="#555555" />
<text x="390" y="242" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link IE Field</text>
<text x="390" y="262" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">1 Gbps, token passing</text>
<text x="390" y="278" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">line / star / ring</text>
<rect x="524" y="214" width="236" height="76" fill="#d8f0d0" stroke="#555555" />
<text x="642" y="242" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link IE Field Basic</text>
<text x="642" y="262" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">100 Mbps, UDP/IP</text>
<text x="642" y="278" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">standard Ethernet ports</text>
<line x1="390" y1="290" x2="390" y2="310" stroke="#555555" stroke-width="2" />
<rect x="20" y="310" width="236" height="76" fill="#ffe9b8" stroke="#555555" />
<text x="138" y="338" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link Ver.1 / Ver.2</text>
<text x="138" y="358" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">RS-485, 156 kbps - 10 Mbps</text>
<text x="138" y="374" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">broadcast polling</text>
<rect x="272" y="310" width="236" height="76" fill="#ffe9b8" stroke="#555555" />
<text x="390" y="338" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link/LT</text>
<text x="390" y="358" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">compact bit-level I/O</text>
<text x="390" y="374" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">wiring-saving cable</text>
<rect x="524" y="310" width="236" height="76" fill="#ffe9b8" stroke="#555555" />
<text x="642" y="338" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">CC-Link Safety</text>
<text x="642" y="358" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">safety remote I/O</text>
<text x="642" y="374" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">safety layer over CC-Link</text>
<text x="390" y="412" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Device Layer (bottom row) | Control Layer (middle row) | Controller Layer | Information Layer</text>
</svg>

### Core Concepts Shared by the Family

#### Station Roles

| Role | Function |
| --- | --- |
| Master station | Controls the network, owns network parameters, runs the cyclic scan |
| Standby master / sub-master | Takes over when the master fails (supported by some members) |
| Local station | A PLC (CPU module) on the network that exchanges cyclic data with the master and other PLCs |
| Remote I/O station | Bit-only I/O with no local intelligence |
| Remote device station | Bit and word data, such as analog modules and drives |
| Intelligent device station | Supports cyclic and transient transmission, with its own processing and buffer memory |

#### Cyclic Data Areas

| Area | Direction | Unit | Typical meaning |
| --- | --- | --- | --- |
| **RX** (Remote Input) | Slave to master | Bit | Inputs, status flags |
| **RY** (Remote Output) | Master to slave | Bit | Outputs, command flags |
| **RWr** (Remote Register read) | Slave to master | Word | Analog inputs, measured values |
| **RWw** (Remote Register write) | Master to slave | Word | Analog outputs, setpoints |

CC-Link IE Controller Network, which links PLCs to each other, uses **link relays (LB)** and **link registers (LW)**. Each station owns a send range, and every other station receives it.

The master module copies these areas to and from CPU device memory (for example X/Y/D/W/B devices) in a step called **link refresh**. The configured refresh devices decide where each station's data appears in the PLC program.

**Example**

For a classic CC-Link master with refresh devices RX = X1000, RY = Y1000, RWr = D1000 and RWw = D2000, where every station occupies 1 station of 32 bits and 4 words, station $n$ maps to:

$$A_{RX}(n) = \text{X1000} + 32\,(n-1)\quad(\text{hex})$$



$$A_{RWr}(n) = \text{D1000} + 4\,(n-1)$$

| Station | RX / RY range | RWr range |
| --- | --- | --- |
| 1 | X1000 – X101F | D1000 – D1003 |
| 2 | X1020 – X103F | D1004 – D1007 |
| 3 | X1040 – X105F | D1008 – D100B |

A module occupying 2 stations (numbers 3 and 4) would span X1040 – X107F and D1008 – D100F.

### Classic CC-Link (RS-485 Fieldbus)

#### Physical Layer

- **Medium**: CC-Link dedicated cable, a shielded twisted pair with three signal conductors (DA, DB, DG) plus a shield (SLD). A "Ver.1.10-compatible" high-performance cable was introduced later.
- **Topology**: multidrop bus. Modules connect with terminal blocks or connectors, and short T-branches are restricted.
- **Termination**: terminating resistors are fitted between DA and DB at both ends of the trunk. The value depends on the cable type (about 110 Ω for the original cable and about 130 Ω for the high-performance cable).
- **Station numbers and baud rate**: set on rotary or DIP switches on each device. Every device must use the same baud rate.

| Baud rate | Max overall cable length (Ver.1.10-compatible cable) |
| --- | --- |
| 156 kbps | 1200 m |
| 625 kbps | 900 m |
| 2.5 Mbps | 400 m |
| 5 Mbps | 160 m |
| 10 Mbps | 100 m |

The original Ver.1.00 cable gives shorter distances at higher speeds. Minimum spacing between stations is 20 cm when the whole system is Ver.1.10-compatible and larger otherwise. [Unverified: exact distances and spacing for mixed-version systems should be taken from the cable and module manuals.] Repeaters, including optical ones, extend the overall reach.

#### Communication Method: Broadcast Polling

The master runs a repeating link scan with these steps:

1. The master broadcasts a polling frame containing the output data (RY/RWw) for the slaves.
2. Each slave answers in turn with its input data (RX/RWr).
3. The master sends a refresh frame that distributes input data to local stations, so that PLCs on the network see a consistent view.

Frames are based on HDLC-style framing with CRC checking. [Inference: this description is simplified, and exact frame ordering and contents can differ by version and station type.]

```mermaid
sequenceDiagram
    participant M as Master Station
    participant S1 as Slave Station 1
    participant S2 as Slave Station 2
    participant L as Local Station
    loop Each link scan
        M->>S1: Broadcast poll with output data (RY, RWw)
        M->>S2: Broadcast poll with output data (RY, RWw)
        M->>L: Broadcast poll with output data (RY, RWw)
        S1-->>M: Response with input data (RX, RWr)
        S2-->>M: Response with input data (RX, RWr)
        L-->>M: Response with input data (RX, RWr)
        M->>L: Refresh frame with input data
    end
```

#### Versions and Capacity

| Item | Ver.1.00 / 1.10 | Ver.2.00 |
| --- | --- | --- |
| Max stations on the link | 64 | 64 |
| Max stations occupied by one device | 4 | 4 |
| Max link points per system | RX/RY 2048 bits each; RWr/RWw 256 words each | RX/RY 8192 bits each; RWr/RWw 2048 words each |
| Extended cyclic | Not available | Settings ×1, ×2, ×4, ×8 |
| Mixed with older stations | Not applicable | Ver.1 and Ver.2 stations can coexist, but extended cyclic data applies only to Ver.2 stations |

Typical per-station data for a single occupied station is shown below. [Unverified: confirm per module.]

| Extended cyclic setting | Bits per station (RX / RY) | Words per station (RWr / RWw) |
| --- | --- | --- |
| ×1 | 32 | 4 |
| ×2 | 32 | 8 |
| ×4 | 64 | 16 |
| ×8 | 128 | 32 |

#### Station-Count and Size Limits

Ver.1 system limits are expressed with two inequalities. With $a$, $b$, $c$ and $d$ as the numbers of devices occupying 1, 2, 3 and 4 stations:

$$(1\times a)+(2\times b)+(3\times c)+(4\times d)\le 64$$

With $A$ remote I/O stations (at most 64), $B$ remote device stations (at most 42) and $C$ local, standby master or intelligent device stations (at most 26):

$$(16\times A)+(54\times B)+(88\times C)\le 2304$$

**Example**

A line has 40 remote I/O stations (1 station each), 10 remote device stations (1 station each) and 2 intelligent device stations (2 stations each).

- Station count: $40+10+(2\times2)=54\le 64$, which passes.
- Second inequality: $(16\times40)+(54\times10)+(88\times2)=640+540+176=1356\le 2304$, which passes.

The configuration is valid for Ver.1 limits.

#### Link Scan Time

Scan time is dominated by the bit time $BT = 1/\text{baud rate}$ multiplied by the number of bits on the bus per scan. A generic estimate is:

$$T_{scan}\approx\sum_{i}\frac{8\,L_{frame,i}}{baud}+T_{overhead}$$

where $L_{frame,i}$ is the length of each poll, response and refresh frame in bytes. [Inference: vendor manuals give exact scan-time formulas per master module, and those should be used for design.] Two consequences follow from $BT$ alone:

- At 10 Mbps, $BT=0.1\ \mu s$. At 156 kbps (156.25 kbps nominal), $BT=6.4\ \mu s$.
- Link scan time scales roughly inversely with baud rate, so 156 kbps is about 64× slower than 10 Mbps.

Longer cables force lower baud rates and therefore slower scans. Plan cable length and speed together.

Link scan and PLC sequence scan are generally asynchronous unless a synchronous mode is set. Data can change between program scans, so use handshake bits for multi-signal consistency.

**Data consistency.** A 32-bit value that spans two consecutive RWr/RWw words can be read half-updated. Use the module's 32-bit data integrity setting, or a handshake or sequence flag, for double-word values.

#### Transient Transmission

Beyond cyclic data, intelligent device stations and remote device stations support acyclic access. Examples include reading and writing buffer memory and setting parameters. These are issued from the PLC through dedicated instructions or engineering tools (for example, remote buffer memory read/write instructions on MELSEC masters). [Unverified: instruction names vary by PLC series.] Transient access does not disturb the cyclic scan, but it adds load at low baud rates.

#### Station Behavior on Faults

| Setting | Options |
| --- | --- |
| Data link faulty station | Continue or stop link when a station fails |
| CPU down | Hold or clear outputs |
| Standby master | Takes over cyclic control if the master fails |

Always decide the fail-safe output state during design rather than relying on defaults.

#### CC-Link/LT and CC-Link Safety

**CC-Link/LT** is a compact, bit-level network aimed at wire-saving in dense I/O installations. It uses a dedicated multi-conductor cable that carries signals and I/O power. Its modules are typically small and low cost. [Unverified: speed, station limits and cable specifics should be confirmed against current documentation.]

**CC-Link Safety** adds a safety communication layer to CC-Link. It follows the black-channel principle, so the underlying fieldbus is not trusted and the safety layer adds its own error protection. Safety remote I/O stations communicate with a safety CPU or safety master, while standard stations share the same cable. Devices are designed for use in applications up to SIL 3 / PL e, and certification applies per product. Application validation remains the integrator's responsibility.

### CC-Link IE Family

#### CC-Link IE Controller Network

- 1 Gbps over multimode optical fiber in a **dual loop** (ring) topology.
- Intended for PLC-to-PLC data sharing among up to about 120 stations, with one control station and the others as normal stations. [Unverified: confirm station limits and station-to-station distance (several hundred meters) for the module in use.]
- Uses **link relays (LB)** and **link registers (LW)** shared by all stations through cyclic transmission.
- If one cable or station fails, traffic reroutes around the break through the second loop.

#### CC-Link IE Field Network

- 1 Gbps over twisted-pair Ethernet cabling (Cat5e or better). Station-to-station distance is up to 100 m.
- Topologies are line, star and ring. A ring with a master station gives cable-break tolerance through loopback.
- Cyclic communication uses **token passing**. The station holding the token transmits its data to the others, and the master supervises the process.
- A typical Mitsubishi master supports one master plus up to 120 slaves (121 stations in all). [Unverified: specification limits may differ per implementation.]
- A sub-master station can be configured for redundancy.
- Cyclic areas are RX/RY and RWr/RWw, with network-wide capacity much larger than classic CC-Link. [Unverified: exact point counts depend on the module.]
- Transient transmission uses SLMP and dedicated PLC instructions for reading and writing remote device data.

#### CC-Link IE Field Network Basic

- Runs on standard **100BASE-TX Ethernet** hardware with UDP/IP, so the master can be a built-in Ethernet port on a CPU module or a commercial PC library.
- Master/slave cyclic exchange with a configured number of slave stations. The number of slaves and per-station occupancy depend on the specification version. [Unverified: exact limits per version.]
- Uses UDP port numbers defined by the specification. [Unverified: the cyclic ports are reported as 61450 for the master side and 61451 for the slave side. Confirm in the CLPA documentation.]
- Not deterministic in the TSN sense. Its performance depends on network design and on the other traffic sharing the switches.
- Well suited to cost-sensitive machines needing centralized I/O without dedicated network hardware.

#### CC-Link IE TSN

CC-Link IE TSN applies IEEE time-sensitive networking standards to industrial control.

| Feature | Description |
| --- | --- |
| Time synchronization | IEEE 802.1AS (gPTP) distributes a common clock to all stations |
| Traffic scheduling | IEEE 802.1Qbv time-aware shaping reserves time slots in each communication cycle for cyclic control data |
| Converged traffic | Cyclic data, SLMP/transient messages and standard Ethernet traffic (HTTP, OPC UA, video) share the same wires |
| Speeds | 1 Gbps, with 100 Mbps devices also supported on the same network |
| Cycle time | Cycles as short as 31.25 µs are cited for motion use. Achievable cycle time depends on device class, station count and data size |
| Topologies | Line, star and ring (details depend on the device and master) |
| Motion | A motion-oriented profile supports synchronized multi-axis control |
| Safety | A safety communication layer is available on the same network |

Device conformance classes in the specification define the capabilities required of each device, including minimum cycle time and synchronization support. [Unverified: class names and numeric limits should be confirmed in the CLPA specification.]

[Inference] The communication cycle is divided into a scheduled cyclic phase, in which master and slaves exchange data in reserved slots, and a shared phase for transient and best-effort traffic. Real-time quality therefore depends on every switch and device in the path supporting the required TSN functions.

**Caution.** Later additions to the TSN family, such as profile extensions or security enhancements, may postdate this material. Check current CLPA releases for them.

```mermaid
flowchart TD
    A["Select a CC-Link family network"] --> B{"Need deterministic motion or converged IT traffic?"}
    B -- Yes --> C["CC-Link IE TSN"]
    B -- No --> D{"Need 1 Gbps field network with ring redundancy?"}
    D -- Yes --> E["CC-Link IE Field"]
    D -- No --> F{"Use built-in Ethernet and standard hardware?"}
    F -- Yes --> G["CC-Link IE Field Basic"]
    F -- No --> H{"Legacy RS-485 devices or long low-speed runs?"}
    H -- Yes --> I["Classic CC-Link Ver.1 / Ver.2"]
    H -- No --> J["Review requirements again"]
    K["PLC-to-PLC data sharing"] --> L["CC-Link IE Controller Network"]
```

#### Comparison of Family Members

| Feature | CC-Link Ver.2 | IE Controller | IE Field | IE Field Basic | IE TSN |
| --- | --- | --- | --- | --- | --- |
| Media | RS-485 | Optical fiber | Cat5e+ | Standard Ethernet | TSN-capable Ethernet |
| Speed | up to 10 Mbps | 1 Gbps | 1 Gbps | 100 Mbps | 1 Gbps (and 100 Mbps) |
| Method | Broadcast polling | Token passing, shared link devices | Token passing | UDP/IP master/slave | Time-scheduled master/slave |
| Strength | Simple, long low-speed runs | PLC data sharing | Large cyclic capacity | Low cost, no special NIC | Determinism with convergence |
| Typical topology | Bus | Dual ring | Line, star, ring | Star or line (per switch design) | Line, star, ring |

### SLMP (Seamless Message Protocol)

SLMP is a CLPA-defined command protocol for reading and writing devices and for other services over Ethernet. It generalizes the earlier Mitsubishi MELSEC Communication (MC) protocol. A client can reach a module directly, or through the network to modules on other CC-Link IE segments, by filling in the network and station fields of the frame. The TCP or UDP port is set by the user in the target's configuration.

#### 3E Binary Frame (Request)

| Field | Size | Typical value |
| --- | --- | --- |
| Subheader | 2 bytes | `50 00` (request) |
| Network number | 1 byte | `00` (own network) |
| PC (station) number | 1 byte | `FF` |
| Request destination module I/O number | 2 bytes (little-endian) | `FF 03` |
| Request destination module station number | 1 byte | `00` |
| Request data length | 2 bytes | Bytes from the monitoring timer to the end |
| Monitoring timer | 2 bytes | Units of 250 ms. `10 00` equals 16 × 250 ms = 4 s |
| Command | 2 bytes | For example `01 04` = batch read |
| Subcommand | 2 bytes | For example `00 00` = word units, `01 00` = bit units |
| Request data | Variable | Device specification and counts or data |

The **response** starts with subheader `D0 00`, then the same network, PC, I/O and station fields. A 2-byte response data length follows, then a 2-byte **end code** (`00 00` means success), then any response data.

The 4E frame adds a serial number field, which helps to match replies to requests when many are in flight.

#### Device Specification in Requests

A device is given as a 3-byte head number (little-endian) followed by a 1-byte device code and a 2-byte number of points.

| Device | Code | Unit |
| --- | --- | --- |
| X (input) | `9C` | Bit |
| Y (output) | `9D` | Bit |
| M (internal relay) | `90` | Bit |
| B (link relay) | `A0` | Bit |
| D (data register) | `A8` | Word |
| W (link register) | `B4` | Word |

The device code list above is an excerpt. Some series use additional codes and different address-number notations (hex for X/Y/B/W, decimal for M/D), so confirm against the target series manual.

#### Common Commands

| Command | Subcommand | Function |
| --- | --- | --- |
| `0401` | `0000` / `0001` | Batch read, words / bits |
| `1401` | `0000` / `0001` | Batch write, words / bits |
| `0403` | `0000` | Random read |
| `1402` | `0000` / `0001` | Random write |
| `0619` | `0000` | Self test (loopback) |

#### Example Frames

**Example**

Batch-read two words starting at D100 (data length = timer 2 + command 2 + subcommand 2 + data 6 = 12 bytes = `0C 00`):



```
Request:
50 00 00 FF FF 03 00 0C 00 10 00 01 04 00 00 64 00 00 A8 02 00

Response (D100 = 100, D101 = 200, end code 0x0000):
D0 00 00 FF FF 03 00 06 00 00 00 64 00 C8 00
```

#### End Codes

| End code | Typical meaning |
| --- | --- |
| `0x0000` | Normal completion |
| `0xC051` – `0xC054` | Number of points out of range |
| `0xC056` | Read/write request exceeds the maximum address |
| `0xC059` | Command or subcommand specification error |
| `0xC05C` | Request content error |
| `0xC061` | Request data length does not match the data |

[Unverified: this is a subset, and the exact meanings and additional codes depend on the target module and series.]

#### Python SLMP Client

```python
import socket
import struct

PLC_IP = "192.168.3.10"   # replace with the target device
PORT = 5007               # the port number is configured by the user on the target
TIMEOUT_S = 3

DEV_D = 0xA8              # data register device code
CMD_READ = 0x0401
CMD_WRITE = 0x1401
SUB_WORD = 0x0000


def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("socket closed")
        buf += chunk
    return buf


def build_3e(command, subcommand, data, timer=0x0010):
    body = struct.pack("<HHH", timer, command, subcommand) + data
    header = struct.pack("<HBBHBH", 0x0050, 0x00, 0xFF, 0x03FF, 0x00, len(body))
    return header + body


def device_spec(start, code, points):
    return struct.pack("<I", start)[:3] + bytes([code]) + struct.pack("<H", points)


def transact(sock, frame):
    sock.sendall(frame)
    # subheader(2) network(1) pc(1) io(2) station(1) length(2) = 9 bytes
    head = recv_exact(sock, 9)
    _, _, _, _, _, length = struct.unpack("<HBBHBH", head)
    rest = recv_exact(sock, length)
    end_code = struct.unpack("<H", rest[:2])[0]
    if end_code != 0:
        raise RuntimeError(f"SLMP end code 0x{end_code:04X}")
    return rest[2:]


def read_words(sock, start, points, code=DEV_D):
    data = device_spec(start, code, points)
    payload = transact(sock, build_3e(CMD_READ, SUB_WORD, data))
    return list(struct.unpack(f"<{points}H", payload))


def write_words(sock, start, values, code=DEV_D):
    data = device_spec(start, code, len(values)) + struct.pack(f"<{len(values)}H", *values)
    transact(sock, build_3e(CMD_WRITE, SUB_WORD, data))


with socket.create_connection((PLC_IP, PORT), timeout=TIMEOUT_S) as s:
    print("D100..D101 :", read_words(s, 100, 2))
    write_words(s, 200, [1234, 5678])
    print("D200..D201 :", read_words(s, 200, 2))
```

**Output**

Illustrative only. Actual values depend on the PLC program and data:



```
D100..D101 : [100, 200]
D200..D201 : [1234, 5678]
```

Notes on safe use:

- SLMP has no built-in authentication in the frame itself. Restrict which hosts can reach the port, and limit write access in the module's settings.
- Writing to devices that the PLC program also drives creates race conditions. Use dedicated command words with handshakes.
- Open-source libraries such as `pymcprotocol` wrap these frames. API details vary between versions.

### Engineering and Configuration Workflow

#### CSP+ Files

A **CSP+** file (CC-Link Family System Profile) describes a device's identity, occupied stations, cyclic data layout, parameters and supported modes. Engineering tools import it so that devices from different vendors appear in the network configuration with correct names, sizes and bit definitions.

#### Typical Procedure (Mitsubishi Engineering Tools)

1. **Hardware**: install the master module or enable the built-in port, and set station numbers and baud rate on classic CC-Link devices (or IP addresses on Ethernet-based devices).
2. **Project**: in the engineering tool, add the network module and set the **network number**, **station number**, station type and mode (for example Ver.2 with extended cyclic).
3. **Network configuration**: register slave stations (by CSP+ or standard profiles) in the order and occupancy that match the real devices.
4. **Link refresh**: assign refresh devices for RX, RY, RWr and RWw (or LB/LW), and make sure ranges do not overlap other device usage.
5. **Parameters**: set data link faulty station behavior, CPU down behavior, scan mode and any standby master or sub-master settings.
6. **Write and verify**: download to the CPU, reset or power cycle, then check the link status LEDs and the engineering tool's network diagnostics.

```mermaid
flowchart LR
    A["Set station numbers, baud rate, IP"] --> B["Add network module and parameters"]
    B --> C["Register slaves with CSP+"]
    C --> D["Assign link refresh devices"]
    D --> E["Set fault and CPU-down behavior"]
    E --> F["Download and reset"]
    F --> G{"Link LEDs and diagnostics OK?"}
    G -- Yes --> H["Test I/O and handshake logic"]
    G -- No --> I["Check wiring, settings, termination"]
    I --> F
```

### PLC Programming Patterns

#### Interlock on Link Health

Never act on remote data without confirming the link is healthy. On MELSEC modules, special link relays (SB) and registers (SW) report the status. For example, on Q-series CC-Link modules SB0047 reports baton pass status and SB0049 reports data link status. [Unverified: relay numbers depend on series and module, so confirm in the module manual.]

**Example**

A vendor-neutral Structured Text sketch. Map `Link_BatonPassOK`, `Link_DataLinkOK` and `Slave3_Ready` to the actual status bits:



```
(* Detect station loss and force a safe state *)
Link_Healthy := Link_BatonPassOK AND Link_DataLinkOK AND Slave3_Ready;

LinkLossTimer(IN := NOT Link_Healthy, PT := T#500ms);

IF LinkLossTimer.Q THEN
    Valve_Cmd := FALSE;          (* apply the designed fail-safe state *)
    Alarm_LinkLost := TRUE;
ELSIF Link_Healthy THEN
    Valve_Cmd := Cmd_Request AND NOT Fault_Latched;
END_IF;
```

#### Handshake for Command/Status Words

For parameters or commands passed through RWw/RWr, use a request/acknowledge pattern:

1. The master writes the command code and data into RWw.
2. The master sets a request bit in RY.
3. The slave executes the command, writes the result to RWr and sets a complete bit in RX.
4. The master clears the request bit and waits for the slave to clear the complete bit.

#### Reading Remote Device Station Status Bits

Remote device stations use a few bits in their RX/RY areas for system signals such as initial data processing, error status and remote READY. Always check the module's CSP+ or manual before using the final bits of a station's range for application data.

### Network Design Guidelines

**Classic CC-Link**

- Use only the specified CC-Link dedicated cable on one trunk, and avoid mixing cable types.
- Fit correct terminators at both ends, and connect the shield (SLD) and frame ground per the manual.
- Keep communication cabling away from power cables and drives, and cross them at right angles where unavoidable.
- Choose baud rate from length. If speed is not critical, use a lower rate for noisy or long installations.
- Never duplicate station numbers. Reserve skipped numbers for multi-station devices.

**CC-Link IE Field / TSN / Controller**

- Use shielded Cat5e or better, industrial connectors (M12, RJ45 with locking) and the specified fiber type for Controller.
- Use switches recommended or certified for the network, and treat unmanaged commercial switches with caution. On TSN, every switch in the path must support the required TSN features.
- Plan ring redundancy deliberately, and test it by pulling a cable during commissioning.
- Keep the network address plan documented: network numbers, station numbers, IP addresses.
- Keep non-control traffic off networks that do not support convergence (Field, Controller). Use separate segments or VLANs.
- Use IEEE 802.1AS-capable devices on TSN, and confirm cycle time against device classes and station count.

**Security**

- The classic and Ethernet-based CC-Link specifications focus on determinism and interoperability. Do not assume authentication or encryption between stations.
- Segment control networks behind firewalls, restrict SLMP and management ports to known hosts, and disable unused services on modules.

### Troubleshooting

#### Status LEDs

Indicator names vary by module, but commonly:

| LED | Meaning |
| --- | --- |
| RUN | Module powered and operating |
| ERR. | Module or parameter error |
| L RUN (D LINK on IE) | Data link (cyclic) in progress |
| L ERR. | Communication error at this station, for example CRC errors or setting mismatch |
| SD / RD | Sending and receiving activity |
| MST / S MST | Master or standby master operation |
| LINK (per port, IE) | Physical link established |

#### Common Faults

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| No data link at all | Wrong baud rate, missing terminator, DA/DB swapped, master parameter not written | Verify switches, wiring polarity, termination, parameter download |
| One station shows L ERR | Station number conflict, noise, loose terminal, cable break near that station | Check station switch setting, connectors, shield grounding |
| Intermittent station drop-outs | EMC noise, long cable at high baud rate, poor shield connection | Lower baud rate, reroute cables, check ground |
| Remote data appears at wrong addresses | Refresh device assignment or occupied-station mismatch | Recalculate offsets and compare with CSP+ occupancy |
| Slave not recognized in IE Field | Wrong network or station number, mode mismatch, switch not suitable | Compare configuration with device settings, check link LEDs |
| TSN cycle overruns or jitter | Non-TSN switch in path, too-short cycle for station count, time sync problems | Confirm switch support, lengthen cycle, check 802.1AS status |
| SLMP request fails | Port not enabled, firewall, wrong frame type, bad end code | Check module Ethernet settings, port number, frame format and end code |

#### Tools

- Engineering tool network diagnostics: shows station status, error history and link stats.
- Special relays and registers: for programmatic monitoring of station status.
- Packet capture: on Ethernet members, capture on a mirrored port or tap. Wireshark can decode SLMP when a dissector is available. [Unverified: dissector availability depends on the version.]
- Oscilloscope or bus analyzer: for classic CC-Link signal quality problems.

### Comparison with Other Industrial Networks

| Aspect | CC-Link IE TSN | EtherNet/IP | PROFINET | EtherCAT |
| --- | --- | --- | --- | --- |
| Governing body | CLPA | ODVA | PI | ETG |
| Lower layer | Ethernet with TSN | Ethernet, TCP/UDP/IP | Ethernet, RT/IRT | Ethernet, processing on the fly |
| Cyclic mechanism | Time-scheduled master/slave | Producer/consumer over UDP | Cyclic frames, RT/IRT | Master frame passing through slaves |
| Device description | CSP+ | EDS | GSDML | ESI |
| Strongest regional presence | Asia | Americas | Europe | Global |

### Conclusion

CC-Link and CC-Link IE form a layered family. Classic CC-Link provides a simple, robust RS-485 bus with broadcast polling and RX/RY/RWr/RWw data areas. CC-Link IE Controller and Field provide high-speed controller-to-controller and controller-to-field communications. CC-Link IE Field Basic brings the master/slave model to standard Ethernet hardware, and CC-Link IE TSN adds time-sensitive networking for deterministic control and converged traffic. Across all of them, success depends on matching station numbers and occupancy, assigning refresh devices correctly, interlocking logic with link status, setting fail-safe behavior, and designing cabling and switching to the specification. SLMP supplies uniform acyclic access, and CSP+ files give consistent device descriptions in engineering tools.

**Related Topics**

- CC-Link IE TSN: IEEE 802.1AS, 802.1Qbv scheduling and switch selection
- CC-Link Safety and CC-Link IE safety communication
- SLMP and MC Protocol: command sets, 4E frames and gateway routing
- MELSEC link refresh, special relays and registers, and dedicated network instructions
- CSP+ file structure and device profile authoring
- Ring and redundancy design: sub-master, dual loop and loopback
- Network diagnostics with engineering tools and packet captures
- Comparing CC-Link IE TSN with PROFINET IRT, EtherCAT and EtherNet/IP
- Cabling, grounding and EMC practice for industrial Ethernet and RS-485
- IEC 61158 / IEC 61784 communication profiles and conformance testing