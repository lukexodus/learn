## Gateways and Protocol Conversion


### Overview

A **gateway** in industrial automation is a device or software component that connects two or more networks that use different protocol stacks. It translates data, services and sometimes timing semantics between them. This differs from a switch or router, which forwards frames or packets without changing the application protocol. The term is also ambiguous. In IP networking, a "default gateway" is a router. In automation, a "gateway" usually means a **protocol converter**, for example PROFIBUS DP to Modbus TCP or EtherNet/IP to PROFINET IO.

In robotics and automation architectures, gateways exist because plants and robot cells are heterogeneous by nature:

- A PLC may speak PROFINET IO while the robot controller speaks EtherNet/IP.
- Legacy drives may be on CANopen or Modbus RTU, while new servo drives use EtherCAT.
- Sensors reach the system through IO-Link masters.
- Supervisory and cloud layers speak OPC UA, MQTT or REST.

**Key Points**

- A gateway terminates one protocol stack, translates the payload and semantics, and originates another stack. It is an active participant on both networks.
- Conversion has two layers. *Syntactic* conversion covers framing, addressing and encoding. *Semantic* conversion covers meaning, units, scaling, quality and timing.
- A gateway adds latency, jitter and a failure point. It is also a natural security enforcement point.
- Behavior, performance and feature coverage vary by vendor, firmware and configuration. Verify against the specific product documentation.

### Gateway Taxonomy

| Device | Typical OSI Layer | Function | Protocol Awareness |
| --- | --- | --- | --- |
| Repeater / media converter | L1 | Regenerates the signal or changes medium (copper to fiber) | None |
| Bridge / switch | L2 | Forwards frames by MAC address, VLAN, QoS | Ethernet only |
| Router | L3 | Forwards packets between IP subnets, optional NAT | IP |
| Protocol gateway | L4–L7 (payload translation) | Translates between two different industrial protocol stacks | Both stacks |
| Application proxy / aggregator | L7 | Presents many devices as one server, for example an OPC UA aggregating server | Application layer |
| Edge gateway | L7 plus compute | Protocol conversion plus buffering, filtering, analytics, store-and-forward to IT/cloud | Multiple stacks |

Common product categories include:

- fieldbus-to-fieldbus converters
- fieldbus-to-Industrial-Ethernet couplers
- Ethernet-to-Ethernet gateways (for example PROFINET to EtherNet/IP)
- serial device servers (RS-232/485 to TCP)
- IO-Link masters (point-to-point sensor protocol to a fieldbus or Ethernet)
- OT-to-IT edge gateways (OPC UA, MQTT, REST)

### Why Gateways Exist in Robotics and Automation

1. **Brownfield integration:** Existing equipment cannot be replaced economically, so a gateway extends its life.
2. **Multi-vendor cells:** The PLC vendor and the robot vendor often prefer different industrial Ethernet families.
3. **Migration paths:** A plant moves from PROFIBUS or DeviceNet to Ethernet-based networks incrementally.
4. **IT/OT convergence:** Machine data must reach MES, historians and cloud platforms through IT-friendly protocols.
5. **Sensor-level connectivity:** Smart sensors and actuators reach the control network through a master or gateway.
6. **Robotics middleware bridging:** A ROS 2 system, which uses DDS publish/subscribe, often needs to exchange data with a PLC through a bridge node that speaks OPC UA or Modbus.

### Architecture of a Protocol Gateway

A typical gateway contains two (or more) protocol stacks joined by a mapping engine that operates on a shared process image. A supervisory block handles watchdogs, diagnostics, configuration and security.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Protocol Gateway Internal Architecture (svg_diagram)</text>
<rect x="20" y="100" width="130" height="150" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="85" y="150" text-anchor="middle" font-weight="bold" fill="#111111">Network A</text>
<text x="85" y="170" text-anchor="middle" fill="#111111">e.g. PROFINET IO</text>
<text x="85" y="190" text-anchor="middle" fill="#111111">(PLC side)</text>
<rect x="190" y="50" width="380" height="295" rx="10" fill="#f3f4f6" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Gateway</text>
<rect x="205" y="90" width="95" height="145" rx="6" fill="#bfdbfe" stroke="#1d4ed8" />
<text x="252" y="140" text-anchor="middle" fill="#111111">Stack A</text>
<text x="252" y="160" text-anchor="middle" fill="#111111">IO-Device</text>
<text x="252" y="180" text-anchor="middle" fill="#111111">Ethernet MAC</text>
<rect x="315" y="90" width="130" height="145" rx="6" fill="#fde68a" stroke="#b45309" />
<text x="380" y="125" text-anchor="middle" font-weight="bold" fill="#111111">Mapping Engine</text>
<text x="380" y="148" text-anchor="middle" fill="#111111">Process image</text>
<text x="380" y="168" text-anchor="middle" fill="#111111">(double-buffered)</text>
<text x="380" y="190" text-anchor="middle" fill="#111111">scale | swap | pack</text>
<text x="380" y="210" text-anchor="middle" fill="#111111">quality / timeout</text>
<rect x="460" y="90" width="95" height="145" rx="6" fill="#bbf7d0" stroke="#15803d" />
<text x="507" y="140" text-anchor="middle" fill="#111111">Stack B</text>
<text x="507" y="160" text-anchor="middle" fill="#111111">Adapter</text>
<text x="507" y="180" text-anchor="middle" fill="#111111">Ethernet MAC</text>
<rect x="205" y="255" width="350" height="75" rx="6" fill="#e9d5ff" stroke="#7e22ce" />
<text x="380" y="280" text-anchor="middle" font-weight="bold" fill="#111111">Supervisor</text>
<text x="380" y="302" text-anchor="middle" fill="#111111">Watchdog | Diagnostics | Config store | Security</text>
<rect x="610" y="100" width="130" height="150" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="675" y="150" text-anchor="middle" font-weight="bold" fill="#111111">Network B</text>
<text x="675" y="170" text-anchor="middle" fill="#111111">e.g. EtherNet/IP</text>
<text x="675" y="190" text-anchor="middle" fill="#111111">(robot side)</text>
<line x1="150" y1="162" x2="205" y2="162" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="300" y1="162" x2="315" y2="162" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="445" y1="162" x2="460" y2="162" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="555" y1="162" x2="610" y2="162" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
</svg>

The main functional blocks are:

- **Protocol stack A / B:** Complete implementations, each acting as a conforming device (slave, adapter or IO-Device) or as a master/scanner. Each side normally needs its own conformance certification.
- **Process image:** A shared memory area, often double-buffered, holding the latest inputs and outputs from each side.
- **Mapping engine:** Moves and transforms data between the two images according to a mapping table.
- **Supervisor:** Handles watchdog supervision of both sides, diagnostic aggregation, configuration, firmware and security functions.

### Conversion Strategies

#### 1. Cyclic Process-Data Mapping

Each network exchanges fixed-size cyclic data (the PROFINET IO cyclic data exchange, EtherNet/IP implicit I/O assemblies, PROFIBUS DP data, EtherCAT PDOs). The gateway copies and transforms bytes between the images at its own scan rate. This is the most common mode in robot cells.

#### 2. Request/Response Translation

A client request on one side becomes a request on the other side. Modbus TCP to Modbus RTU is the classic case. The PDU (function code plus data) is identical, and only the framing differs.

**Example**

Modbus TCP request to read 3 holding registers starting at address 0x006B from unit 0x11:



```
MBAP header: 00 01 | 00 00 | 00 06 | 11       (transaction ID, protocol ID, length, unit ID)
PDU:         03 00 6B 00 03                   (function 03, start address, quantity)

Gateway emits on the serial line (Modbus RTU):
11 03 00 6B 00 03 76 87                       (address, PDU, CRC-16 low byte first)
```

The gateway strips the 7-byte MBAP header, uses the unit ID as the serial slave address, appends a CRC-16, and then, on the reply path, removes the CRC and rebuilds the MBAP header with the original transaction ID. A serial bus has one master and one transaction at a time, so the gateway **serializes** concurrent TCP clients' requests into a queue. The effect is a bandwidth bottleneck on the serial side (quantified later).

#### 3. Tunneling / Encapsulation

The payload is carried transparently inside another protocol without being interpreted. Serial tunneling over TCP (a device server forwarding raw RS-485 bytes) is one example. The gateway does not understand the application data, so semantic conversion is the endpoint's responsibility.

#### 4. Aggregation / Proxy

The gateway acts as a server toward upper layers and as a client or master toward many devices. An OPC UA server that fronts a set of Modbus devices is typical. It exposes an *information model* (named, typed nodes) in place of raw register addresses.

#### 5. Publish/Subscribe Bridging

The gateway subscribes to data on one side and publishes it on the other, for example OPC UA PubSub or client subscriptions to MQTT topics. A common pattern is a ROS 2 node that subscribes to DDS topics and writes to PLC tags through OPC UA.

### Protocol Characteristics That Drive Conversion

| Protocol | Model | Cyclic / Acyclic | Typical Multi-Byte Order | Device Description |
| --- | --- | --- | --- | --- |
| Modbus RTU / TCP | Registers and coils, client/server | Polled request/response | Big-endian within a register (multi-register layout is vendor-defined) | Vendor register map document |
| PROFIBUS DP | Master/slave, cyclic I/O | DP-V0 cyclic, DP-V1 acyclic | Typically big-endian | GSD |
| PROFINET IO | Controller/device | RT/IRT cyclic, record data acyclic | Typically big-endian | GSDML |
| EtherNet/IP (CIP) | Object model, assemblies | Implicit (UDP) cyclic, explicit (TCP) | Little-endian | EDS |
| DeviceNet | CIP over CAN | Implicit and explicit | Little-endian | EDS |
| CANopen | Object dictionary | PDO cyclic/event, SDO acyclic | Little-endian | EDS/DCF |
| EtherCAT | Processing on the fly, ring-like | PDO cyclic, CoE SDO acyclic | Little-endian | ESI (XML) |
| IO-Link | Point-to-point, master/device | Process data cyclic, ISDU acyclic | Defined per device | IODD |
| OPC UA | Information model, client/server and PubSub | Subscriptions, method calls | Little-endian (binary encoding) | NodeSet2 XML |
| MQTT | Topic-based publish/subscribe | Event-driven | Payload is opaque (defined by the application, for example Sparkplug B) | Topic namespace documentation |

Byte-order entries marked "typically" describe common practice. Application data layouts can differ on any protocol, so always confirm against the device documentation.

Because many pairs have different object models, a gateway must map concepts as well as bytes. An example is a CANopen object dictionary entry to an EtherCAT PDO to a PROFINET slot/subslot.

CIP-based networks are a special case. EtherNet/IP and DeviceNet share the same application layer (the Common Industrial Protocol), so routing between them can be done at the CIP level rather than by data mapping.

### Semantic Translation

Moving bytes is the easy part. Most commissioning problems come from semantics:

| Concern | What Can Go Wrong | Typical Gateway Feature |
| --- | --- | --- |
| **Endianness** | Values appear byte-reversed | Byte swap, word swap, 32-bit order options |
| **Data type width** | A 32-bit float split across two 16-bit registers | Multi-register decode with selectable order |
| **Signedness** | Raw 0xFFFF becomes 65535 instead of -1 | Explicit int16/uint16 type in the mapping |
| **Scaling and units** | A raw value 853 means 85.3 °C only with a 0.1 factor | Linear scale and offset: $y = ax + b$ |
| **Address base** | Documentation says 40001, the wire says 0 | Offset configuration (0-based vs 1-based) |
| **Bit packing** | Status bits are in different positions | Bit-field extraction/insertion |
| **Enumerations** | Different mode codes per vendor | Lookup tables |
| **Time** | Different epochs, resolutions, timestamp sources | Timestamp attachment at the gateway |
| **Quality** | The source device is offline, but the last value looks valid | Propagate quality/validity flags |
| **Strings** | Different encodings and length conventions | Padding, truncation rules |

**Linear scaling** between an integer source register and an engineering-unit value is:

$$y = a \cdot x_{raw} + b$$

where $a$ is the scale factor and $b$ the offset. The inverse transform on the write path must round and clamp correctly to avoid overflow in the target data type.

**32-bit float register orders.** A 32-bit IEEE 754 float occupies two 16-bit Modbus registers. Labeling the four bytes A B C D (A is the most significant), four orderings appear in practice:

| Name | Byte Sequence | Meaning |
| --- | --- | --- |
| ABCD | A B C D | Big-endian words, big-endian bytes |
| CDAB | C D A B | Word-swapped |
| BADC | B A D C | Byte-swapped within words |
| DCBA | D C B A | Fully reversed |

### Timing, Latency, and Determinism

A gateway almost always breaks end-to-end determinism guarantees that each network provides individually. Each network has its own cycle time, and the gateway has its own scan.

#### First-Order Latency Model

For cyclic mirroring across asynchronous stages, a first-order upper-bound estimate of the worst-case end-to-end latency is:

$$L_{max} \approx T_A + T_g + T_B + \delta_A + \delta_B$$

where $T_A$ is the source network cycle time, $T_g$ is the gateway scan period, $T_B$ is the destination network cycle time, and $\delta_A$, $\delta_B$ are transmission and processing delays on each network. Each asynchronous sampling stage can add up to one full period of waiting. If the gateway scan is synchronized to a network cycle, the corresponding term can shrink. This is a simplified model, and actual behavior depends on the implementation.

**Example**

Take a PROFINET RT cycle of 4 ms, a gateway scan of 2 ms and an EtherNet/IP requested packet interval (RPI) of 10 ms. Assume roughly 0.2 ms of transmission delay per side (illustrative values):

$$L_{max} \approx 4 + 2 + 10 + 0.2 + 0.2 = 16.4\ \text{ms}$$

A robot that must react to a PLC command within 5 ms cannot rely on this path. Move such interlocks to hardwired signals, a safety network, or a shared network.

#### Serial Bottleneck: Modbus RTU

For a Modbus RTU transaction, the time on the wire is:

$$T_{txn} = \frac{(N_{req} + N_{resp}) \cdot b}{R} + 2\,T_{3.5} + T_{turn}$$

where $N_{req}$ and $N_{resp}$ are the request and response sizes in bytes, $b$ is the number of bits per character, $R$ is the baud rate, $T_{3.5}$ is the inter-frame silent interval, and $T_{turn}$ is the slave's turnaround time. For baud rates up to 19200, $T_{3.5} = 3.5\,b/R$. Above 19200 bit/s, the Modbus serial specification fixes it at about 1.75 ms.

**Example**

Read 10 holding registers (function 03) at 19200 baud, 8E1 framing (1 start, 8 data, 1 parity, 1 stop gives $b = 11$), with an assumed 3 ms slave turnaround:

- Character time: $11 / 19200 \approx 0.573$ ms
- Request: 8 bytes (address, function, start, quantity, CRC) is about 4.58 ms
- Response: 25 bytes (address, function, byte count, 20 data bytes, CRC) is about 14.32 ms
- Two silent intervals: about 4.01 ms
- Turnaround: 3 ms

$$T_{txn} \approx 4.58 + 14.32 + 4.01 + 3 \approx 25.9\ \text{ms}$$

With 8 slaves polled round-robin, a full refresh takes about $8 \times 25.9 \approx 207$ ms, so each device updates at roughly 4.8 Hz regardless of how fast the Ethernet side is.

#### Data Consistency

Multi-word values (a 32-bit position, a 64-byte command block) can be read half-updated if the gateway or a network stack reads while another context writes. Common countermeasures are:

- double-buffering with an atomic buffer swap
- a sequence counter written before and after the payload (readers retry if they differ, as in a seqlock)
- a heartbeat or toggle counter inside the payload so the consumer can detect a stalled producer

### Reference Architecture: Robot Cell

The diagram shows a robot cell in which a PLC and robot controller use different industrial Ethernet protocols, with an edge gateway to IT.

```mermaid
flowchart LR
    subgraph IT["IT Zone"]
        MES["MES / SCADA"]
        BROKER["MQTT Broker"]
    end
    subgraph CELL["Robot Cell Zone"]
        PLC["PLC - PROFINET IO-Controller"]
        GW1["Gateway A - PROFINET to EtherNet/IP"]
        ROB["Robot Controller - EtherNet/IP Scanner"]
        EDGE["Edge Gateway - OPC UA to MQTT"]
    end
    subgraph FIELD["Field Level"]
        DRV["Servo Drives - EtherCAT"]
        IOL["IO-Link Master"]
        VIS["Vision System - TCP/IP"]
    end
    PLC <-->|"PROFINET RT cyclic"| GW1
    GW1 <-->|"CIP implicit I/O"| ROB
    PLC <-->|"OPC UA client/server"| EDGE
    EDGE -->|"MQTT over TLS"| BROKER
    MES <--> BROKER
    ROB --> DRV
    PLC --> IOL
    ROB --> VIS
```

In this layout:

- Gateway A exchanges a fixed block of cyclic data in each direction between the PLC and the robot controller.
- The edge gateway enforces a one-way (or tightly controlled) conduit between the cell and IT.
- Safety signals between PLC and robot are carried by a dedicated safety mechanism, not by the generic mapping path (see Safety Considerations).

#### Command/Acknowledge Handshake

Because the two networks run asynchronously, a one-cycle pulse on a command bit can be missed. A robust design uses a **level-based handshake with a sequence counter**:

| Byte Offset | Direction | Field | Purpose |
| --- | --- | --- | --- |
| 0–1 | PLC to Robot | Command word | Start, stop, reset, mode bits |
| 2 | PLC to Robot | Command sequence | Incremented by the PLC for each new command |
| 3 | PLC to Robot | Speed override (%) | 0 to 100 |
| 4–7 | PLC to Robot | Target program/pose index | uint32 |
| 0–1 | Robot to PLC | Status word | Ready, running, fault, at-home bits |
| 2 | Robot to PLC | Acknowledged sequence | Echo of the last accepted command sequence |
| 3 | Robot to PLC | Fault code | 0 means no fault |
| 4–7 | Robot to PLC | Actual program/pose index | uint32 |

The PLC treats a command as accepted only when the echoed sequence equals the one it sent. Neither side depends on seeing a short pulse.

### Worked Example: Register Decoding Engine

A minimal, standard-library implementation of the decode half of a mapping engine. It converts raw Modbus holding registers into typed, scaled values ready for publishing through any upper-layer protocol.

**Example**

```python
import json
import struct
from dataclasses import dataclass

# Byte index permutations applied to the wire bytes A B C D
ORDERS = {
    "ABCD": (0, 1, 2, 3),
    "CDAB": (2, 3, 0, 1),
    "BADC": (1, 0, 3, 2),
    "DCBA": (3, 2, 1, 0),
}

def to_int16(reg: int) -> int:
    """Interpret an unsigned 16-bit register as signed."""
    return struct.unpack(">h", struct.pack(">H", reg))[0]

def to_float32(r0: int, r1: int, order: str = "ABCD") -> float:
    """Decode two 16-bit registers into an IEEE 754 float."""
    raw = struct.pack(">HH", r0, r1)                  # bytes as transmitted
    reordered = bytes(raw[i] for i in ORDERS[order])  # apply device-specific order
    return struct.unpack(">f", reordered)[0]

@dataclass
class Point:
    name: str
    addr: int
    dtype: str            # "int16" | "float32" | "bit"
    scale: float = 1.0
    order: str = "ABCD"
    bit: int = 0

def decode(regs, points, base=0):
    out = {}
    for p in points:
        i = p.addr - base
        if p.dtype == "int16":
            out[p.name] = round(to_int16(regs[i]) * p.scale, 3)
        elif p.dtype == "float32":
            out[p.name] = round(to_float32(regs[i], regs[i + 1], p.order) * p.scale, 3)
        elif p.dtype == "bit":
            out[p.name] = bool((regs[i] >> p.bit) & 1)
        else:
            raise ValueError(f"unknown dtype {p.dtype}")
    return out

points = [
    Point("motor_temp_c",    0, "int16",   scale=0.1),
    Point("shaft_speed_rpm", 1, "float32", order="CDAB"),
    Point("ready",           3, "bit", bit=0),
    Point("fault",           3, "bit", bit=1),
    Point("at_speed",        3, "bit", bit=2),
]

# Registers as read from the device: temperature, float (word-swapped), status
regs = [853, 0x7000, 0x44BB, 0x0005]
print(json.dumps(decode(regs, points)))
```

**Output**



```
{"motor_temp_c": 85.3, "shaft_speed_rpm": 1499.5, "ready": true, "fault": false, "at_speed": true}
```

The device sends the float 1499.5 (IEEE 754 hex `0x44BB7000`) word-swapped as `0x7000, 0x44BB`, which is why the `CDAB` order is selected. The status word `0x0005` has bits 0 and 2 set.

A production gateway wraps this logic with:

- a polling scheduler
- per-point quality flags
- timeouts
- a write path with range checks
- diagnostic counters

### Gateway Configuration Model

Most gateways are configured through a vendor tool that imports device description files (GSDML, EDS, ESI, IODD) and lets the engineer define a mapping table. The vendor-neutral sketch below shows the typical information content. It is illustrative and not the schema of any real product.

```yaml
gateway:
  name: cell01-gw
  watchdog_ms: 100
  on_source_timeout: hold_last     # hold_last | zero | substitute
networks:
  - id: pn
    type: profinet-io-device
    device_name: cell01-gw-pn
    cycle_ms: 4
  - id: eip
    type: ethernet-ip-adapter
    ip: 192.168.10.20
    rpi_ms: 10
mappings:
  - from: pn.out[0:2]
    to:   eip.in[0:2]
    transform: none
  - from: pn.out[2]
    to:   eip.in[2]
  - from: eip.out[0:2]
    to:   pn.in[0:2]
  - from: eip.out[4:8]
    to:   pn.in[4:8]
    transform: { byte_order: swap32 }
substitutes:
  pn.in[0:2]: 0x0000               # status word reported as "not ready" on loss of robot
```

### Request Translation Flow

When the gateway acts as an aggregating server, it can answer from a cache or poll on demand:

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant G as Gateway
    participant S as Modbus RTU Slave
    C->>G: Read NodeId Motor.Temperature
    G->>G: Check cache age against max age
    alt cache stale
        G->>S: FC03 Read Holding Registers addr 0 qty 1
        S-->>G: Response with CRC
        G->>G: Decode, scale, set quality Good
    end
    G-->>C: DataValue 85.3, Good, timestamp
```

The *max age* policy determines whether a client request triggers a serial transaction or is served from the cache. A short max age means fresher data but heavier load on the serial bus. A long one does the opposite.

### Fault Handling and Data Quality

A gateway sits between two failure domains, so the behavior on loss of either side must be designed explicitly.

| Failure | Detection | Typical Policy |
| --- | --- | --- |
| Source device offline | Timeout, connection loss, missing heartbeat | Mark data *Bad* or *Uncertain*, apply the hold-last, zero or substitute policy |
| Gateway power loss or reboot | Consumer-side connection loss | Consumers must default to a safe state, with no reliance on stale values |
| One network down | Stack-level link or connection monitoring | Mirror the loss to the other side (for example, clear the "valid" bit) |
| Frozen producer | Counter or heartbeat unchanged | Treat as a timeout even if the link is up |
| Write out of range | Range check at the mapping | Reject, clamp or latch a fault, according to policy |

For OPC UA upstream interfaces, the status code (Good, Uncertain, Bad) and the source timestamp carry this information. In a purely cyclic mapping with no quality channel, add an explicit "data valid" bit and a heartbeat counter.

### Safety Considerations

- Functional safety protocols such as PROFIsafe, CIP Safety and Fail Safe over EtherCAT (FSoE) use the **black channel** principle. The safety layer provides end-to-end integrity checks (sequence numbers, CRCs, timeouts), so standard network components, including a gateway that forwards frames unchanged, are not part of the safety function.
- A generic protocol gateway that *interprets and re-encodes* data cannot be assumed to preserve a safety function. Converting between two safety protocols normally requires a safety-rated device (for example a safety controller that terminates one protocol and originates the other). Verify this against the vendors' safety manuals and the applicable standards.
- For robot cells, keep emergency stop and protective-stop signals on safety-rated paths, and use gateways only for non-safety data unless a certified solution is specified.

### Cybersecurity

A gateway is a **conduit** between security zones in the IEC 62443 model, so it is a natural enforcement point.

- Many legacy industrial protocols were designed for trusted networks. Standard Modbus/TCP has no authentication or encryption. Security extensions exist for several protocols (Modbus/TCP Security, CIP Security, PROFINET security classes), but device support varies.
- Apply least privilege. Allow only the required function codes, address ranges and directions (for example, read-only toward IT).
- Disable unused services such as web servers, FTP, Telnet, and change default credentials.
- Prefer authenticated, encrypted upper-layer protocols (OPC UA with signing and encryption, MQTT over TLS) on the IT-facing side.
- Use signed firmware, maintain patching procedures and log configuration changes.
- Segment: place the gateway between VLANs or subnets, and avoid dual-homing a device that bridges zones unintentionally.

### Redundancy and Availability

A gateway is a single point of failure unless it is deliberately duplicated.

- **Dual gateways** in active/standby or active/active arrangements, with defined takeover behavior. Both must present consistent identities (IP, device name) or the consumers must handle both.
- **Network redundancy** on each side (for example MRP rings, PRP, HSR) is independent of gateway redundancy.
- Specify **restart behavior**: cold-start outputs, time to resume cyclic exchange, and whether connections re-establish automatically.

### Diagnostics and Commissioning

**Checklist**

1. Import the correct device description files on each side, and confirm the gateway is a certified device for each protocol.
2. Verify addressing: IP and subnet, PROFINET device name, Modbus unit IDs, node IDs.
3. Confirm byte order, word order, signedness and scaling with known test values (inject 1499.5 and check it arrives as 1499.5).
4. Check the address base (0-based versus 1-based) against the device documentation.
5. Measure end-to-end latency and jitter with a loopback test (toggle an output, time the echoed input).
6. Fault-inject: pull cables, power-cycle each side, stop the producer, and confirm the documented safe behavior and recovery.
7. Capture traffic with a protocol analyzer. Wireshark includes dissectors for Modbus/TCP, EtherNet/IP and CIP, PROFINET and EtherCAT.
8. Review gateway diagnostic counters (CRC errors, timeouts, retries, queue depth) under load.
9. Document the mapping table as part of the system's configuration baseline.

### Selection Criteria and Integration Options

| Option | Strengths | Weaknesses |
| --- | --- | --- |
| External hardware gateway | Quick, vendor-supported, isolated | Added latency, cost, one more device to manage |
| Dual-protocol device or scanner/adapter module | Fewer hops, tight integration | Tied to vendor and platform |
| Embedded multi-protocol module in a product | Product natively supports several networks | Development effort and certification effort |
| Software gateway on an edge PC or container | Flexible, scriptable, good for IT/OT bridging | Less deterministic, depends on OS scheduling |
| OPC UA middleware or aggregation server | Uniform information model | Needs OPC UA support or drivers for each device |

Selection criteria include:

- supported protocols and roles (master, slave, scanner, adapter)
- maximum process-data size per direction
- minimum scan time and measured latency
- number of simultaneous connections
- transform features (endianness, scaling, bit access)
- diagnostics
- redundancy options
- security features
- environmental ratings (temperature, vibration, ingress protection)
- certification status

### Common Pitfalls

- **Assuming bytes map one-to-one:** Mismatched endianness gives plausible but wrong numbers.
- **Ignoring update-rate mismatch:** A fast producer feeding a slow consumer drops samples, and a slow producer feeding a fast consumer repeats values. Neither side is told.
- **Using single-cycle pulses:** Commands get lost across asynchronous cycles. Use sequence counters and level-based handshakes.
- **Treating the gateway as transparent:** It adds latency, jitter and a failure mode that must be in the system timing and safety analysis.
- **Missing quality propagation:** The last good value remains in the image after the source dies.
- **Oversubscribing serial buses:** The Ethernet side looks fast while the serial side limits the real refresh rate.
- **Skipping acyclic services:** Parameter access (PROFINET record data, CANopen SDO, CIP explicit messages) does not map automatically to cyclic mappings. Check whether the gateway offers pass-through.
- **Leaving defaults in place:** Default credentials, open services and wide-open access rules.

### Recent and Emerging Directions

- **OPC UA FX (Field eXchange):** An OPC Foundation effort to extend OPC UA to field-level and controller-to-controller communication, potentially reducing the need for protocol gateways between controllers. [Unverified] Current release status and vendor adoption should be checked against the OPC Foundation's published material.
- **OPC UA over TSN:** Combines the OPC UA information model with Time-Sensitive Networking for deterministic transport.
- **MQTT with Sparkplug B:** Defines a topic namespace and state management (birth and death messages) for industrial MQTT, which many edge gateways use for OT-to-IT data flow.
- **Ethernet-APL:** Brings Ethernet to process-instrument environments, with gateways to existing fieldbus installations during migration.
- **Containerized and virtualized gateways:** Protocol conversion runs as software on edge platforms, which gives flexibility but requires attention to real-time behavior.
- **Robotics middleware bridges:** ROS 2 nodes that translate between DDS topics and industrial protocols (OPC UA, Modbus), often used for mobile robots and research cells.

**Conclusion**

A gateway is a design element with consequences for timing, safety, security and maintainability, not a plug-and-play cable replacement. Good designs choose the conversion strategy that fits the data (cyclic mapping, request translation, aggregation or pub/sub), make semantics explicit (byte order, scaling, quality, time), budget end-to-end latency from the cycle times of every stage, and define behavior for every failure mode. Safety functions stay on certified paths, and the gateway is treated as a controlled conduit between security zones.

**Related Topics**

- PROFINET IO device model and GSDML engineering
- EtherNet/IP implicit and explicit messaging, CIP assemblies and EDS files
- EtherCAT CoE and mailbox gateways
- CANopen PDO/SDO mapping
- IO-Link masters, IODD and ISDU
- OPC UA information modeling and aggregation servers
- MQTT Sparkplug B and edge-to-cloud architectures
- Time-Sensitive Networking (TSN) for converged industrial networks
- IEC 62443 zones, conduits and secure remote access
- Functional safety over fieldbus (black channel, PROFIsafe, CIP Safety, FSoE)
- Network redundancy (MRP, PRP, HSR)
- Industrial protocol analysis with Wireshark
- ROS 2 to PLC integration patterns