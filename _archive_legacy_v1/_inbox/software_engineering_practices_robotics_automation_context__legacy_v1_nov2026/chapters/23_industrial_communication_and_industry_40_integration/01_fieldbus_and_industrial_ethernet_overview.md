## Fieldbus and Industrial Ethernet Overview


### Introduction

Industrial communication networks connect controllers (PLCs, robot controllers, industrial PCs) with field devices (sensors, actuators, drives, remote I/O, safety devices). Two technology generations dominate:

- **Fieldbus**: digital serial networks that replaced point-to-point analog wiring (4–20 mA, 24 V discrete). Examples: Modbus RTU, PROFIBUS, CAN/CANopen, DeviceNet, Foundation Fieldbus, AS-Interface.
- **Industrial Ethernet**: IEEE 802.3 Ethernet adapted for deterministic, robust control traffic. Examples: EtherCAT, PROFINET, EtherNet/IP, Modbus TCP, POWERLINK, SERCOS III, CC-Link IE.

A third layer, **vertical integration protocols** (OPC UA, MQTT), links the control level to MES, cloud, and analytics. These are not fieldbuses, but they complete the Industry 4.0 picture.

**Key Points**

- A fieldbus replaces many parallel wires with one shared digital medium and a cyclic data exchange model.
- Industrial Ethernet keeps the familiar Ethernet physical layer but adds mechanisms for determinism, synchronization, and device description.
- The right choice depends on cycle time, jitter, topology, ecosystem, and safety requirements, not on bandwidth alone.

---

### Requirements That Distinguish Industrial Networks

| Requirement | Office/IT Network | Industrial Control Network |
| --- | --- | --- |
| Traffic pattern | Bursty, best-effort | Cyclic, small payloads, periodic |
| Latency goal | Low average | Bounded worst-case |
| Jitter | Tolerated | Often must be below microseconds to tens of microseconds for motion |
| Payload | Large (up to 1500 B) | Small (bytes to tens of bytes per device) |
| Availability | Minutes of downtime tolerable | Seconds of downtime may stop a line |
| Environment | Climate-controlled | EMI, vibration, temperature, moisture |
| Lifecycle | 3–5 years | 15–25 years |
| Device configuration | DHCP, DNS, plug-and-play | Engineered configuration, device description files |
| Safety | Not applicable | Functional safety (SIL/PL) over the same wire |

**Determinism** means the time between a trigger (for example, an input change) and the resulting reaction (for example, an output change) has a known upper bound. **Jitter** is the variation of that time:

$$J = T_{max} - T_{min}$$



---

### Evolution of Industrial Communication

1. **Analog signaling (1960s onward)**: 4–20 mA current loops, one pair of wires per signal.
2. **Serial protocols (1970s)**: Modbus (1979) introduced a simple master/slave register model over RS-232/RS-485.
3. **Fieldbus era (1980s–1990s)**: PROFIBUS, CAN-based buses, INTERBUS, Foundation Fieldbus, and others. Many incompatible families emerged. The IEC 61158 and IEC 61784 standards collected them as protocol "types" and communication profile families (CPFs) rather than one winner.
4. **Industrial Ethernet (2000s)**: EtherNet/IP, PROFINET, EtherCAT, POWERLINK, and SERCOS III reused Ethernet silicon and cabling for higher speed and IT convergence.
5. **Convergence (2015 onward)**: Time-Sensitive Networking (TSN), OPC UA Pub/Sub and OPC UA FX, and single-pair Ethernet (Ethernet-APL, 10BASE-T1L) aim to unify controller-to-controller, controller-to-device, and controller-to-cloud communication.

Analyst surveys, such as the annual HMS Networks market study, report that industrial Ethernet now holds the majority share of newly installed nodes. Exact percentages vary by year and methodology [Unverified].

---

### Fieldbus Fundamentals

#### Core Characteristics

- **Shared medium or daisy chain**: typically a trunk with drops or a line topology.
- **Master/slave (polling) or producer/consumer** access, so there is no collision in normal operation.
- **Reduced protocol stack**: usually OSI layers 1, 2, and 7 only (the layers in between are collapsed).
- **Cyclic process data** (inputs and outputs exchanged every cycle) plus **acyclic parameter/diagnostic data** (read/write on demand).
- **Low to moderate speeds**: from 31.25 kbit/s (process automation) to 12 Mbit/s (PROFIBUS DP) and 1 Mbit/s (classical CAN).

#### Physical Layers

| Physical Layer | Used By | Notes |
| --- | --- | --- |
| RS-485 | Modbus RTU, PROFIBUS DP | Differential, multidrop, up to 32 unit loads per segment (more with modern transceivers), 120 Ω termination at both ends |
| CAN (ISO 11898) | CANopen, DeviceNet, J1939 | Differential, bitwise arbitration, 120 Ω termination at both ends, up to 1 Mbit/s at short lengths (about 40 m) |
| MBP / IEC 61158-2 | PROFIBUS PA, Foundation Fieldbus H1 | 31.25 kbit/s, power and data on the same pair, intrinsic safety support |
| 3-wire point-to-point | IO-Link (IEC 61131-9) | 4.8, 38.4, and 230.4 kbit/s, up to 20 m, standard unshielded cable |
| 2-wire flat cable | AS-Interface | Power and data on one cable, 31 slaves in standard addressing, about 5 ms cycle for 31 slaves |

#### Major Fieldbus Families

| Fieldbus | Medium Access | Typical Use |
| --- | --- | --- |
| Modbus RTU/ASCII | Master/slave polling | Simple devices, meters, drives, legacy integration |
| PROFIBUS DP | Token passing between masters, polling of slaves | Factory automation I/O and drives |
| PROFIBUS PA | Same protocol as DP over MBP | Process instrumentation |
| CANopen (CiA 301) | CAN priority arbitration, event-driven or SYNC-driven PDOs | Embedded systems, mobile machines, medical, robotics |
| DeviceNet | CIP over CAN | Discrete manufacturing I/O (North America) |
| Foundation Fieldbus H1 | Scheduled plus unscheduled communication (link active scheduler) | Process control |
| AS-Interface | Master/slave polling | Binary sensors and actuators |
| IO-Link | Point-to-point master/device | Smart sensors and actuators, parameterization |

#### Modbus Basics

Modbus defines a data model of four tables: coils (1-bit read/write), discrete inputs (1-bit read-only), input registers (16-bit read-only), and holding registers (16-bit read/write). Key function codes are 0x03 (read holding registers), 0x04 (read input registers), 0x06 (write single register), and 0x10 (write multiple registers).

Modbus RTU frames look like this:

| Field | Size |
| --- | --- |
| Slave address | 1 byte (1–247 valid for individual devices) |
| Function code | 1 byte |
| Data | N bytes |
| CRC-16 | 2 bytes |

Frames are delimited by a silent interval of at least 3.5 character times.

**Example: Polling Cycle Estimate**

Read 10 holding registers from one slave at 9600 baud, 8E1 (11 bits per character: 1 start, 8 data, 1 parity, 1 stop):

- Request: address (1) + function (1) + start address (2) + quantity (2) + CRC (2) = 8 bytes.
- Response: address (1) + function (1) + byte count (1) + 20 data bytes + CRC (2) = 25 bytes.
- Total characters on the wire: 33 bytes, so 363 bits.

$$T_{tx} = \frac{363}{9600} \approx 37.8\,ms$$

- Two inter-frame silent gaps of 3.5 characters each:

$$T_{gap} = 2 \cdot \frac{3.5 \cdot 11}{9600} \approx 8.0\,ms$$

- Per-slave exchange: about 45.8 ms. This excludes slave processing time, which adds further delay.
- Polling 10 slaves sequentially gives a cycle time of $T_{cycle} \approx 10 \cdot 45.8 \approx 458\,ms$.

This shows why low-speed serial fieldbuses suit slow processes but not motion control.

#### CAN and CANopen Basics

CAN is a multi-master, message-oriented protocol. The identifier of each frame defines both content and priority (lower numeric value wins arbitration without data loss). Classical CAN carries up to 8 data bytes. CAN FD raises this to 64 bytes and allows a higher bit rate in the data phase.

CANopen adds an application layer:

- **NMT**: network management (Initialisation, Pre-operational, Operational, Stopped states).
- **SDO**: acyclic access to the object dictionary (index/subindex addressing).
- **PDO**: cyclic or event-driven process data, mapped from object dictionary entries.
- **SYNC**: broadcast trigger for synchronous PDO exchange.
- **Heartbeat/EMCY**: supervision and error reporting.
- **Device profiles**: for example CiA 402 for drives and motion control.

**Example: CANopen SDO Access with python-canopen**

```python
import canopen

network = canopen.Network()
# Keyword for the backend selector is version dependent:
# newer python-can/python-canopen use interface=, older releases use bustype=.
network.connect(channel="can0", interface="socketcan")

node = network.add_node(5)  # Node-ID 5, empty object dictionary (no EDS)

# Read object 0x1000 (Device Type), subindex 0, via SDO upload
device_type = node.sdo.upload(0x1000, 0)
print("Device type:", device_type.hex())

# Write Controlword (0x6040, CiA 402) = 0x0006 (Shutdown), UINT16 little-endian
node.sdo.download(0x6040, 0, (0x0006).to_bytes(2, "little"))

network.disconnect()
```

---

### Industrial Ethernet Fundamentals

#### Why Standard Ethernet Is Not Enough

Switched full-duplex Ethernet removes CSMA/CD collisions, but standard switches still introduce **queuing delay** when several frames contend for the same egress port. A control frame can wait behind a 1500-byte frame, and at 100 Mbit/s one maximum-size frame takes about 123 µs on the wire. Industrial Ethernet protocols therefore use one of three strategies:

1. **Standard TCP/UDP/IP with application-layer protocols** (Modbus TCP, EtherNet/IP). Typical cycle times are milliseconds with moderate jitter. Quality of service (VLAN priority, DiffServ) is used where needed.
2. **Layer-2 real-time frames with prioritization** (PROFINET RT). The protocol bypasses TCP/IP for cyclic data and uses its own EtherType plus VLAN priority tagging.
3. **Modified MAC behavior or scheduled time slots in hardware** (EtherCAT, PROFINET IRT, SERCOS III, POWERLINK). These achieve cycle times down to tens of microseconds with sub-microsecond jitter, but need specialized hardware or dedicated segments.

#### Frame Efficiency

Define payload efficiency as:

$$\eta = \frac{L_{payload}}{L_{payload} + L_{overhead}}$$

**Example: Modbus TCP versus EtherCAT**

- Modbus TCP response with 4 holding registers (8 data bytes): Ethernet header 14 + IP 20 + TCP 20 + MBAP header 7 + PDU (function 1 + byte count 1 + 8 data) 10 = 71 bytes, plus FCS 4, preamble and start delimiter 8, and inter-frame gap 12. That is 95 bytes on the wire for 8 bytes of useful data, so $\eta \approx 0.084$ (about 8%).
- EtherCAT with one datagram carrying 800 bytes of process data for many slaves: preamble 8 + Ethernet header 14 + EtherCAT frame header 2 + datagram header 10 + data 800 + working counter 2 + FCS 4 + inter-frame gap 12 = 852 bytes, so $\eta = 800/852 \approx 0.94$ (about 94%).

EtherCAT achieves this because one frame serves many devices, whereas request/response protocols spend a whole frame per device.

#### Protocol Comparison

| Protocol | Governing Body | Layer-2/Transport | Determinism Mechanism | Typical Cycle Time (approximate) | Topology |
| --- | --- | --- | --- | --- | --- |
| EtherCAT | ETG (IEC 61158 Type 12, IEC 61784 CPF 12) | EtherType 0x88A4 (UDP encapsulation optional) | Single frame processed on the fly by slave hardware | 31.25 µs to a few ms | Line, tree, star, ring (cable redundancy) |
| PROFINET RT | PI (IEC 61158 Type 10, IEC 61784 CPF 3) | EtherType 0x8892 | Layer-2 frames, VLAN priority | 1–10 ms | Star, line, ring (MRP) |
| PROFINET IRT | PI | EtherType 0x8892 | Time-scheduled reserved bandwidth in dedicated hardware | 31.25 µs to 4 ms | Line and ring typical |
| EtherNet/IP | ODVA (IEC 61158 Type 2, IEC 61784 CPF 2) | CIP over UDP 2222 (implicit I/O), TCP 44818 (explicit) | Producer/consumer, multicast, requested packet interval (RPI) | 1–100 ms typical | Star, line, DLR ring |
| Modbus TCP | Modbus Organization | TCP port 502 | None (best effort) | 10 ms to hundreds of ms | Any Ethernet topology |
| POWERLINK | EPSG | Own EtherType (0x88AB) | Managing node polls controlled nodes in time slots | 100 µs to ms | Star, line |
| SERCOS III | SERCOS International | Own EtherType, ring | Time slots in a ring, hard sync | 31.25 µs and up | Ring or line |
| CC-Link IE Field/TSN | CLPA | Layer-2 (TSN variant uses IEEE TSN) | Token passing (Field) or scheduled traffic (TSN) | 0.1–several ms | Star, line, ring |

Cycle times are typical ranges and depend on node count, payload size, and hardware [Unverified: exact numbers vary by implementation and vendor].

---

### EtherCAT Deep Dive

#### Principle

The master sends one Ethernet frame containing one or more **datagrams**. Each EtherCAT Slave Controller (ESC) reads the data addressed to it and inserts its input data while the frame is still passing through, with a forwarding delay of a few hundred nanoseconds to about a microsecond depending on hardware. The last slave in the line (or the open port of a branch) loops the frame back. The master receives the completed frame after one full round trip.

(svg_diagram) in the title of the following figure marks it as an inline SVG.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 240" width="720" height="240" role="img">
<title>EtherCAT Processing on the Fly (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">EtherCAT Processing on the Fly (svg_diagram)</text>
<rect x="40" y="60" width="100" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="90" y="95" text-anchor="middle" font-size="14" fill="currentColor">Master</text>
<text x="90" y="118" text-anchor="middle" font-size="11" fill="currentColor">sends 1 frame</text>
<rect x="200" y="60" width="110" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="255" y="95" text-anchor="middle" font-size="14" fill="currentColor">Slave 1</text>
<text x="255" y="118" text-anchor="middle" font-size="11" fill="currentColor">ESC: on the fly</text>
<rect x="350" y="60" width="110" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="405" y="95" text-anchor="middle" font-size="14" fill="currentColor">Slave 2</text>
<text x="405" y="118" text-anchor="middle" font-size="11" fill="currentColor">ESC: on the fly</text>
<rect x="500" y="60" width="110" height="80" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="555" y="95" text-anchor="middle" font-size="14" fill="currentColor">Slave 3</text>
<text x="555" y="118" text-anchor="middle" font-size="11" fill="currentColor">ESC: on the fly</text>
<line x1="140" y1="85" x2="198" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="310" y1="85" x2="348" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="460" y1="85" x2="498" y2="85" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="198" y1="115" x2="142" y2="115" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="348" y1="115" x2="312" y2="115" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="498" y1="115" x2="462" y2="115" stroke="currentColor" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<path d="M610,85 H640 V115 H612" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="660" y="104" font-size="11" fill="currentColor">loopback</text>
<text x="360" y="175" text-anchor="middle" font-size="12" fill="currentColor">Solid arrows: outbound path. Dashed arrows: return path.</text>
<text x="360" y="198" text-anchor="middle" font-size="12" fill="currentColor">Each ESC writes inputs and reads outputs while forwarding the frame.</text>
<text x="360" y="221" text-anchor="middle" font-size="12" fill="currentColor">Each addressed slave increments the working counter (WKC) in the datagram.</text>
</svg>

#### Key Concepts

- **ESC (EtherCAT Slave Controller)**: dedicated ASIC or FPGA block that handles frame processing in hardware, independent of the slave's microcontroller.
- **FMMU (Fieldbus Memory Management Unit)**: maps logical process-image addresses to physical ESC memory.
- **SyncManager**: protects shared memory between the EtherCAT side and the local application (mailbox and process data buffers).
- **Working Counter (WKC)**: each datagram carries a counter that addressed slaves increment. The master compares the received value with the expected value to detect missing or non-responding slaves.
- **Distributed Clocks (DC)**: a reference clock in one ESC is propagated to all others. Compensating for propagation delays gives synchronization with sub-microsecond accuracy.
- **Mailbox protocols**: CoE (CANopen over EtherCAT), SoE (SERCOS over EtherCAT), FoE (file transfer), EoE (Ethernet tunneling), AoE (ADS over EtherCAT).
- **ESI file**: XML device description used by the master and engineering tools.

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: Mailbox configured
    PreOp --> SafeOp: Process data mapping and sync configured
    SafeOp --> Op: Outputs enabled by master
    Op --> SafeOp: Fault or master request
    SafeOp --> PreOp
    PreOp --> Init
    Init --> Bootstrap: Firmware update (optional)
    Bootstrap --> Init
```

In **SafeOp**, slaves send valid inputs but keep outputs in a safe state. In **Op**, inputs and outputs are both valid.

#### Cycle Time Estimate

For a single logical read/write datagram, the cycle time is approximately:

$$T_{cycle} \approx T_{frame} + N \cdot t_{fwd} + T_{cable} + T_{master}$$

where $T_{frame} = L_{bits}/R$ is the frame serialization time, $N$ is the slave count, $t_{fwd}$ is the per-slave forwarding delay (hardware dependent), $T_{cable}$ is the propagation delay (about 5 ns per meter), and $T_{master}$ is the master's processing and driver overhead.

**Example**

100 slaves, 8 bytes per slave in the logical area (4 output bytes and 4 input bytes), one datagram, 100 Mbit/s:

- Process data: 800 bytes. Wire frame from the earlier efficiency example: 852 bytes = 6816 bits.
- $T_{frame} = 6816 / 100\,000\,000\,s \approx 68.2\,\mu s$.
- Assuming $t_{fwd} = 1\,\mu s$ per slave: $100 \cdot 1\,\mu s = 100\,\mu s$.
- Cable: 100 m total at 5 ns/m gives about $0.5\,\mu s$.
- Result: $T_{cycle} \approx 169\,\mu s$ plus master overhead, so a 250 µs cycle is realistic. The forwarding delay assumption is hardware dependent [Inference].

#### Code Example: Scanning and Cyclic Exchange with pysoem

```python
import time
import pysoem

IFACE = "eth0"  # Requires root or CAP_NET_RAW; uses raw Ethernet frames

master = pysoem.Master()
master.open(IFACE)

try:
    if master.config_init() <= 0:
        raise RuntimeError("No EtherCAT slaves found")

    for i, slave in enumerate(master.slaves):
        print(f"Slave {i}: {slave.name} (man=0x{slave.man:08X}, id=0x{slave.id:08X})")

    master.config_map()  # Build process image (FMMU/SyncManager setup)

    # Move to SAFE-OP, then OP
    if master.state_check(pysoem.SAFEOP_STATE, 50_000) != pysoem.SAFEOP_STATE:
        raise RuntimeError("Not all slaves reached SAFE-OP")

    master.state = pysoem.OP_STATE
    master.write_state()
    master.send_processdata()
    master.receive_processdata(2000)  # timeout in microseconds
    master.state_check(pysoem.OP_STATE, 50_000)

    # Cyclic loop (Python is NOT hard real-time; use C and PREEMPT_RT for production)
    for _ in range(1000):
        master.slaves[0].output = bytes([0x01, 0x00])  # Example output bytes
        master.send_processdata()
        wkc = master.receive_processdata(2000)
        if wkc != master.expected_wkc:
            print(f"WKC mismatch: got {wkc}, expected {master.expected_wkc}")
        inputs = master.slaves[0].input
        time.sleep(0.001)
finally:
    master.state = pysoem.INIT_STATE
    master.write_state()
    master.close()
```

Behavior varies by pysoem and SOEM version. Slave-specific PDO mapping (for example CiA 402 drives) usually needs configuration via CoE SDOs before `config_map()`.

---

### PROFINET Overview

PROFINET IO uses a **controller / device / supervisor** model:

- **IO-Controller**: PLC or robot controller that owns the cyclic exchange.
- **IO-Device**: field device (remote I/O, drive, sensor).
- **IO-Supervisor**: engineering or diagnostic tool.

**Communication channels**

| Channel | Mechanism | Use |
| --- | --- | --- |
| TCP/UDP + RPC | Standard IP | Connection establishment, parameterization, acyclic read/write |
| RT (Real-Time) | Layer-2 frames, EtherType 0x8892, VLAN priority | Cyclic I/O, alarms |
| IRT (Isochronous Real-Time) | Time-scheduled slots, hardware support | Motion control with tight synchronization |
| DCP | Layer-2 discovery and configuration protocol | Assigning device names and IP addresses |

**Practical engineering notes**

- Devices are identified by a **station name**, not primarily by IP address. The controller resolves names to IP addresses through DCP at startup. A wrong or missing station name is a very common commissioning failure.
- Device capabilities are described in a **GSDML** XML file.
- **Conformance Classes** (A, B, C) specify the feature level: Class A is basic RT, Class B adds network diagnostics and topology awareness, Class C adds IRT.
- **MRP** (Media Redundancy Protocol, IEC 62439-2) provides ring redundancy with recovery in the order of tens to hundreds of milliseconds depending on configuration. **PROFINET also supports system redundancy** for bumpless controller failover.

---

### EtherNet/IP Overview

EtherNet/IP runs the **Common Industrial Protocol (CIP)** on standard Ethernet, TCP/IP, and UDP/IP. CIP also runs over CAN (DeviceNet) and other networks, so one object model spans several physical networks.

- **Explicit messaging**: TCP port 44818, request/response for configuration and diagnostics.
- **Implicit messaging**: UDP port 2222, cyclic I/O using a producer/consumer model, often via IP multicast.
- **RPI (Requested Packet Interval)**: the cycle at which a connection produces data.
- **EDS file**: device description.
- **CIP object model**: devices expose objects (Identity, Assembly, Connection Manager) with attributes and services.
- **Extensions**: CIP Sync (IEEE 1588 PTP), CIP Motion, CIP Safety, CIP Security (TLS/DTLS-based).
- **DLR (Device Level Ring)**: ring redundancy for daisy-chained devices.

**Practical notes**

- Multicast I/O traffic floods all ports of an unmanaged switch. Use managed switches with **IGMP snooping** (and an IGMP querier) to avoid saturating device ports.
- Plan RPI values against network load. A node count multiplied by connection rate multiplied by packet size gives the required throughput.

---

### Modbus TCP Overview

Modbus TCP wraps the Modbus PDU in a TCP segment with a 7-byte **MBAP header** (transaction ID, protocol ID, length, unit ID). CRC is dropped, since TCP and Ethernet provide integrity checks. It is simple, widely supported, and has no built-in determinism, authentication, or encryption.

**Example: Reading and Writing Registers with pymodbus**

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.0.10", port=502, timeout=1.0)
try:
    if not client.connect():
        raise ConnectionError("Modbus TCP connect failed")

    # The keyword for the unit identifier is version dependent:
    # many pymodbus 3.x releases use slave=, newer releases use device_id=.
    rr = client.read_holding_registers(address=0, count=4, slave=1)
    if rr.isError():
        raise RuntimeError(f"Modbus exception response: {rr}")
    print("Registers:", rr.registers)

    wr = client.write_register(address=10, value=1500, slave=1)
    if wr.isError():
        raise RuntimeError(f"Write failed: {wr}")
finally:
    client.close()
```

**Pitfall**: vendor documentation often uses 1-based "40001"-style register numbers, while the protocol uses 0-based addresses. Off-by-one errors are common. Multi-register values (32-bit integers, floats) also have vendor-specific word and byte order.

---

### POWERLINK, SERCOS III, and CC-Link IE

- **Ethernet POWERLINK**: open protocol using a **Managing Node** that polls **Controlled Nodes** in an isochronous phase and offers an asynchronous phase for IP traffic. Open-source stacks such as openPOWERLINK exist.
- **SERCOS III**: designed for drive synchronization. Telegrams circulate in a ring (or line with loopback) with hard time slots, and master and slaves are synchronized to a fixed cycle (minimum cycle about 31.25 µs).
- **CC-Link IE Field / TSN**: Mitsubishi-led family. CC-Link IE TSN uses IEEE 802.1 TSN mechanisms for scheduled traffic on a standard-Ethernet basis.

---

### Real-Time Performance and Timing Budgets

#### Control Loop Considerations

A networked control loop includes sensor sampling, network transmission, controller computation, network transmission back, and actuator update. The end-to-end latency is:

$$T_{loop} = T_{sense} + T_{net,in} + T_{ctrl} + T_{net,out} + T_{act}$$

A common design rule of thumb is to choose the sampling frequency 10–20 times the desired closed-loop bandwidth:

$$f_s \ge 10 \cdot f_{bw}$$

The fieldbus cycle time and jitter must fit within this budget [Inference: a rule of thumb, not a guarantee for every plant].

#### Typical Application Classes

| Application | Typical Cycle Requirement | Suitable Technologies |
| --- | --- | --- |
| Process monitoring, building automation | 100 ms to seconds | Modbus RTU/TCP, PROFIBUS PA, FF H1, OPC UA |
| Discrete I/O, conveyors | 1–20 ms | PROFIBUS DP, PROFINET RT, EtherNet/IP, CANopen |
| Servo and robot axes | 0.25–4 ms | EtherCAT, PROFINET IRT, SERCOS III, CIP Motion, POWERLINK |
| High-performance CNC, multi-axis synchronized | 31.25–250 µs | EtherCAT, IRT, SERCOS III |

#### Sources of Latency and Jitter

- Frame serialization time (length divided by bit rate).
- Switch store-and-forward delay and queuing behind other traffic.
- Slave processing time and synchronization to local application cycles.
- Operating-system scheduling jitter in the master (a dominant factor in software masters).
- Cable propagation (about 5 ns per meter, usually negligible except at very short cycles).

---

### Time Synchronization

Distributed motion and sampling need a common time base.

- **IEEE 1588 Precision Time Protocol (PTP)**: a master clock exchanges timestamped messages with slaves. With Sync sent at $t_1$ (received at $t_2$) and Delay_Req sent at $t_3$ (received at $t_4$), and assuming a symmetric path:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$



$$\text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

- Hardware timestamping in the PHY or MAC removes most software jitter. Path asymmetry limits accuracy.
- **IEEE 802.1AS (gPTP)** is the TSN profile of PTP. PTP uses EtherType 0x88F7 for layer-2 operation.
- **EtherCAT Distributed Clocks** and **PROFINET IRT / CIP Sync** provide protocol-specific time synchronization.

---

### Time-Sensitive Networking and the Convergence Path

**Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 and 802.3 standards that add deterministic services to standard Ethernet switches:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (gPTP) |
| IEEE 802.1Qbv | Time-aware shaper: scheduled transmission windows per traffic class |
| IEEE 802.1Qbu / 802.3br | Frame preemption: express frames interrupt long frames |
| IEEE 802.1CB | Frame replication and elimination for seamless redundancy |
| IEEE 802.1Qcc | Stream reservation and centralized network configuration |
| IEC/IEEE 60802 | TSN profile for industrial automation |

Related convergence efforts:

- **OPC UA Pub/Sub and OPC UA FX (Field eXchange)**: vendor-neutral controller-to-controller and controller-to-device communication, intended to run over TSN. The ecosystem is still maturing, so verify current specification and product status before committing a design [Unverified].
- **Single Pair Ethernet / Ethernet-APL (10BASE-T1L, IEEE 802.3cg)**: 10 Mbit/s over a single twisted pair up to about 1000 m with power delivery, targeting process-automation field devices and intrinsic safety.

---

### Network Redundancy

| Mechanism | Standard | Principle | Recovery Time |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1D | Spanning tree blocks redundant links | Hundreds of ms to seconds |
| MRP | IEC 62439-2 | Ring manager blocks one ring port and unblocks it on failure | Tens to hundreds of ms (configuration dependent) |
| DLR | ODVA | Ring supervisor with beacon frames | Typically a few to tens of ms |
| PRP | IEC 62439-3 | Two independent parallel networks, duplicate frames, receiver discards the duplicate | Zero |
| HSR | IEC 62439-3 | Frames sent both ways around a ring | Zero |
| EtherCAT cable redundancy | ETG | Master with two ports, line closed to a ring | Without frame loss in many cases (hardware dependent) |
| 802.1CB (FRER) | IEEE | Stream replication across disjoint paths | Zero |

Recovery times are typical and depend on ring size and device implementation [Unverified].

---

### Functional Safety Over Fieldbus

Safety protocols exchange safety-related data over the same network using the **black channel principle**. The safety layer assumes the underlying network can corrupt, delay, duplicate, reorder, or lose messages, and detects all of these in the endpoints.

| Protocol | Network | Safety Mechanisms |
| --- | --- | --- |
| PROFIsafe | PROFIBUS, PROFINET | Consecutive number, CRC, watchdog timeout, authenticity (codename) |
| CIP Safety | EtherNet/IP, DeviceNet | Time stamps, CRC, connection supervision |
| FSoE (Safety over EtherCAT) | EtherCAT | Sequence number, CRC, watchdog, connection ID |
| CANopen Safety (EN 50325-5) | CANopen | Redundant transmission and CRC |

Safety certification (for example SIL 3 per IEC 61508 or PL e per ISO 13849) applies to the endpoint devices and the safety function as a whole, not to the network alone.

---

### Device Description and Configuration Files

| Technology | File | Format | Contents |
| --- | --- | --- | --- |
| PROFIBUS | GSD | Text | Supported baud rates, I/O modules, parameters |
| PROFINET | GSDML | XML | Modules, submodules, data layouts, timing capabilities |
| EtherNet/IP, DeviceNet, CANopen | EDS | INI-like text | Object dictionary entries, connection parameters |
| EtherCAT | ESI | XML | PDO mapping, sync managers, mailbox protocols, distributed clock settings |
| IO-Link | IODD | XML | Parameters, process data, menu structure |
| OPC UA | NodeSet2 | XML | Information model (types, nodes, references) |

**Engineering practice**: treat these files as versioned artifacts. A device firmware update can change the module layout, so pin the description file version to the firmware version and verify them together in CI where possible.

---

### Industry 4.0 Integration Architecture

Industry 4.0 integration connects the cyclic, deterministic control level with the IT level without exposing real-time networks directly to enterprise or internet traffic. The classic reference is a layered model (ISA-95 / Purdue levels 0–4).

```mermaid
flowchart TB
    subgraph L4["Enterprise and Cloud (IT)"]
        ERP["ERP / MES / Analytics / Digital Twin"]
    end
    subgraph L3["Supervisory and Edge (OT/IT Boundary)"]
        GW["Edge Gateway<br/>OPC UA Server, MQTT Client"]
        SCADA["SCADA / HMI"]
    end
    subgraph L2["Control"]
        PLC["PLC / Robot Controller<br/>Fieldbus Master or IO-Controller"]
    end
    subgraph L1["Field Network"]
        IO["Remote I/O"]
        DRV["Servo Drives"]
        SAF["Safety I/O"]
    end
    subgraph L0["Process"]
        SENS["Sensors and Actuators<br/>IO-Link, 4-20 mA"]
    end
    ERP <-->|"MQTT / AMQP / REST (TLS)"| GW
    GW <-->|"OPC UA"| PLC
    SCADA <-->|"OPC UA / vendor protocol"| PLC
    PLC <-->|"EtherCAT / PROFINET / EtherNet/IP"| IO
    PLC <-->|"EtherCAT / PROFINET / EtherNet/IP"| DRV
    PLC <-->|"FSoE / PROFIsafe / CIP Safety"| SAF
    IO <--> SENS
```

#### Vertical Integration Protocols

- **OPC UA**: platform-independent, service-oriented architecture with an information model, browsing, subscriptions, methods, and built-in security (certificates, signing, encryption). It supports client/server and Pub/Sub.
- **MQTT** (often with the Sparkplug B payload convention): lightweight publish/subscribe over TCP, well suited to telemetry to cloud brokers. Verify the Sparkplug specification version your platform implements.
- **Gateways** translate between fieldbus data and OPC UA or MQTT. Map each variable explicitly (units, scaling, quality, timestamp) rather than forwarding raw registers.

**Example: Reading a Robot Controller Value over OPC UA with asyncua**

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.0.20:4840"

async def main():
    async with Client(url=URL) as client:
        node = client.get_node("ns=2;s=Robot.Axis1.ActualPosition")
        value = await node.read_value()
        print("Axis 1 position:", value)

        # Subscribe to data changes instead of polling
        class Handler:
            def datachange_notification(self, node, val, data):
                print("Changed:", val)

        sub = await client.create_subscription(100, Handler())  # 100 ms publishing interval
        await sub.subscribe_data_change(node)
        await asyncio.sleep(5)

asyncio.run(main())
```

Node identifiers (`ns=2;s=...`) are server-specific. Browse the server's address space or use its NodeSet file to find them.

---

### Industrial Cybersecurity

- Classic fieldbuses and many Industrial Ethernet protocols (Modbus, PROFIBUS, basic PROFINET RT, EtherNet/IP I/O) were designed without authentication or encryption. Anyone with network access can read or write process values.
- **Security measures**: network segmentation and zone/conduit design (IEC 62443), industrial DMZ between OT and IT, managed switches with port security, firewalls restricting protocol-specific ports, disabling unused services, and read-only gateways where possible.
- **Protocol-level security** where available: OPC UA security modes (Sign, SignAndEncrypt) with certificate management, CIP Security (TLS/DTLS), and PROFINET Security. Check the maturity and device support of each before relying on it [Unverified].
- **Operational practices**: asset inventory, firmware update policy, passive network monitoring (copy of traffic on a SPAN port), and backup of controller and device configurations.

---

### Software Engineering Practices

#### Isolate the Fieldbus Behind a Port

Business and control logic should not call fieldbus libraries directly. Define a narrow interface (a port) and implement it per technology (adapters). This allows simulation, unit tests without hardware, and migration between networks.

```python
from abc import ABC, abstractmethod


class FieldbusPort(ABC):
    """Cyclic process-image exchange, independent of the physical fieldbus."""

    @abstractmethod
    def connect(self) -> None: ...

    @abstractmethod
    def exchange(self, outputs: bytes) -> bytes:
        """Write the output image, return the freshly read input image."""

    @abstractmethod
    def close(self) -> None: ...


class SimulatedPort(FieldbusPort):
    """Loopback adapter for tests and CI (no hardware required)."""

    def __init__(self, size: int):
        self._size = size
        self._last = bytes(size)

    def connect(self) -> None:
        pass

    def exchange(self, outputs: bytes) -> bytes:
        self._last = outputs[: self._size].ljust(self._size, b"\x00")
        return self._last

    def close(self) -> None:
        pass


def control_step(port: FieldbusPort, setpoint: int) -> int:
    inputs = port.exchange(setpoint.to_bytes(2, "little"))
    return int.from_bytes(inputs[:2], "little")


def test_control_step_roundtrip():
    port = SimulatedPort(size=2)
    port.connect()
    assert control_step(port, 1234) == 1234
```

#### Real-Time Cyclic Loop on Linux (C)

Software masters are only as deterministic as the host operating system. Typical measures include a PREEMPT_RT kernel, CPU isolation (`isolcpus`), `SCHED_FIFO` priority, locked memory, and an absolute-time sleep to avoid drift.

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <sys/mman.h>
#include <time.h>

#define CYCLE_NS 1000000L /* 1 ms cycle */

static void timespec_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) {
        t->tv_nsec -= 1000000000L;
        t->tv_sec++;
    }
}

int main(void) {
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) return 1;
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) return 1; /* avoid page faults */

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        timespec_add_ns(&next, CYCLE_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        /* 1. Receive process data (inputs) */
        /* 2. Run control logic (bounded, no dynamic allocation, no blocking I/O) */
        /* 3. Send process data (outputs) */
        /* 4. Record cycle jitter and working-counter statistics */
    }
}
```

Measure the achieved latency with a tool such as `cyclictest` under realistic load before trusting a cycle time. Achievable jitter depends on kernel, hardware, and driver configuration.

#### Practices for Robust Fieldbus Software

- **Separate cyclic and acyclic paths**. Never block the cyclic task on acyclic parameter access (SDO, CoE, explicit messaging).
- **Supervise everything**: working counter (EtherCAT), connection timeouts (EtherNet/IP, PROFINET), heartbeats (CANopen), and watchdogs for the master itself. Define the safe output state for each failure.
- **Version and validate configuration**: store device description files, PDO mappings, and network topology as code or configuration under version control. Check the discovered topology against the expected topology at startup.
- **Log cycle statistics** (min, mean, max cycle time, missed cycles, frame loss) as health metrics.
- **Test at several levels**: unit tests with simulated ports, hardware-in-the-loop tests with real devices, and fault-injection tests (cable pull, node power cycle, flooding traffic).
- **Robotics integration**: ROS 2 `ros2_control` hardware interfaces can wrap an EtherCAT or CANopen master so controllers consume joint states and write commands without knowing the bus. Community EtherCAT drivers exist, but check their maintenance status before depending on them [Unverified].

#### Diagnostics and Tooling

| Tool | Purpose |
| --- | --- |
| Wireshark | Protocol dissectors for EtherCAT (`ecat`), PROFINET (`pn_io`, `pn_dcp`), EtherNet/IP and CIP (`enip`, `cip`), Modbus TCP (`mbtcp`), OPC UA (`opcua`), PTP (`ptp`) |
| `tcpdump -i eth0 ether proto 0x88a4` | Capture EtherCAT frames (0x8892 for PROFINET, 0x88F7 for PTP) |
| Vendor engineering tools | Topology scan, device naming, IO mapping, diagnostics |
| `candump` / `cansend` (can-utils) | CAN and CANopen traffic inspection |
| PRBS or protocol conformance testers | Conformance and interoperability testing |

---

### Technology Selection Guide

| Criterion | Preferred Options |
| --- | --- |
| Highest synchronization and shortest cycles | EtherCAT, PROFINET IRT, SERCOS III |
| Large installed base with a specific PLC vendor | Match the vendor ecosystem: PROFINET (Siemens), EtherNet/IP (Rockwell), CC-Link IE (Mitsubishi) |
| Simple integration of meters and legacy devices | Modbus RTU/TCP |
| Embedded devices, mobile machines, tight cost | CANopen, CAN FD |
| Smart sensor parameterization | IO-Link |
| Binary sensors with minimal wiring | AS-Interface |
| Process automation, hazardous areas | PROFIBUS PA, FF H1, Ethernet-APL |
| Cloud and MES connectivity | OPC UA, MQTT (via gateway) |
| Future convergence on standard switches | TSN-capable networks, OPC UA FX (verify product availability) |

Further decision factors: available master stacks and licensing, device ecosystem, certification requirements, diagnostics tooling, skill availability in the team, and long-term vendor support.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Intermittent communication loss on RS-485 or CAN | Missing or doubled termination, poor grounding or shielding, wrong baud rate, stub lengths too long | Measure bus resistance (about 60 Ω for two 120 Ω terminators), check shield grounding, verify baud rate and sample point |
| Modbus timeouts or garbled responses | Wrong parity or stop bits, address collision, turnaround time too short | Match 8E1/8N2/8N1 settings, verify unique unit IDs, increase inter-frame delay |
| Modbus values off by one register or swapped words | 0-based versus 1-based addressing, word or byte order | Verify the device manual's convention, test with a known value |
| EtherCAT working counter mismatch | Missing slave, cable fault, wrong expected WKC after configuration change, EMI | Check link LEDs and topology scan, compare expected versus actual slave count |
| EtherCAT jitter or missed cycles | Non-real-time OS, NIC driver or interrupt coalescing, shared NIC | Use a dedicated NIC, a real-time kernel, and CPU isolation |
| PROFINET device not found or not starting | Wrong station name, name conflicts, GSDML version mismatch | Use DCP discovery, rename the device, verify the GSDML against the firmware |
| EtherNet/IP network overload | Multicast flooding on unmanaged switches, RPI too short | Enable IGMP snooping and a querier, raise the RPI, check bandwidth |
| Link flaps or CRC errors | Cable longer than 100 m on 100BASE-TX, bad connector, duplex mismatch, EMI | Inspect cabling and connectors, force or verify auto-negotiation, check counters on managed switches |
| Time sync drifting | PTP asymmetry, missing hardware timestamping, boundary-clock misconfiguration | Check PTP offset and path delay statistics, enable hardware timestamping |

**Key Points**

- Fieldbus and Industrial Ethernet both deliver cyclic process data, but they differ in speed, topology, determinism mechanism, and ecosystem.
- Determinism comes from protocol design (polling, time slots, on-the-fly processing, scheduled traffic), not from bandwidth alone.
- Frame efficiency matters: aggregating many devices into one frame (EtherCAT) is far more efficient than one frame per device (Modbus TCP).
- Safety, redundancy, and synchronization are layered on top of the base protocol through standardized extensions.
- The control network should connect to IT systems through gateways and protocols such as OPC UA or MQTT, with segmentation and security controls.
- Isolating fieldbus access behind an abstraction port enables simulation, testing, and technology migration.

**Conclusion**

Fieldbus technologies established digital, cyclic communication in industrial automation and remain relevant for cost-sensitive, embedded, and legacy installations. Industrial Ethernet extends the model to higher speeds, richer diagnostics, and closer integration with IT systems. TSN, OPC UA, and Ethernet-APL are driving convergence toward standard, interoperable infrastructure. Selecting a technology means weighing cycle time, jitter, topology, safety, ecosystem, and lifecycle against the application. Engineering discipline (abstraction layers, supervision, versioned configuration, real-time-aware hosts, and security segmentation) determines whether the system behaves reliably in the field.

**Related Topics**

- EtherCAT master design and distributed clocks
- PROFINET IO device and controller engineering with GSDML
- EtherNet/IP and the CIP object model
- CANopen device profiles (CiA 402 drives)
- IO-Link master integration and IODD parsing
- Time-Sensitive Networking configuration (802.1Qbv, 802.1Qcc)
- OPC UA information modeling and OPC UA FX
- MQTT and Sparkplug B for IT/OT data pipelines
- PTP (IEEE 1588) deployment and clock quality analysis
- Functional safety protocols and the black channel principle
- IEC 62443 zones, conduits, and industrial DMZ design
- Real-time Linux (PREEMPT_RT) tuning for motion control
- ros2_control hardware interfaces for fieldbus-connected robots
- Hardware-in-the-loop and simulation-based testing of fieldbus software