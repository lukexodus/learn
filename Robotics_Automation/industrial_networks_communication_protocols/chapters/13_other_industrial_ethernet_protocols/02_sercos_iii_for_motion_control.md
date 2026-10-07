## SERCOS III for Motion Control


### Overview

**SERCOS III** (Serial Real-time Communication System, third generation) is a real-time industrial Ethernet protocol designed primarily for high-performance, multi-axis motion control. It is standardized in **IEC 61158 (Type 19)** and **IEC 61784-2 (CPF 16)**, and maintained by the **SERCOS International (SI)** organization. It builds on the SERCOS interface heritage (SERCOS I and II used fiber-optic rings at 2, 4, 8, or 16 Mbit/s) but moves to standard **100BASE-TX Fast Ethernet** physical media and IEEE 802.3 framing, with an optional fiber-optic 100BASE-FX physical layer.

The motion-control heritage shapes the protocol: it provides very short cycle times, precise cyclic synchronization, and a standardized **drive profile** (the SERCOS Profile, and the **CIP Motion**/**IDN**-based parameter model). The application layer uses **IDNs** (Identification Numbers), a standardized parameter addressing scheme for drives and I/O.

**Key Points**

- SERCOS III uses EtherType `0x88CD` for its frames.
- Communication is organized in a fixed **communication cycle** with cycle times from **31.25 µs** up to **65 ms** (typical motion values: 250 µs to 4 ms).
- A single **Master** communicates with up to **511 Slaves** per network, in **line** or **ring** topology. [Unverified: practical device counts depend on cycle time and payload.]
- Ring topology provides **cable redundancy** with automatic switchover in a single cycle without losing data.
- Frames use standard Ethernet MAC/PHY hardware, but slaves need special hardware (FPGA, ASIC, or dedicated IP core) to process frames on the fly, since standard MAC-based stacks cannot meet the timing.
- **Cross Communication (CC)** allows slaves to exchange data directly with other slaves.
- **Non-real-time (NRT) channel** carries standard Ethernet traffic (e.g., TCP/IP) during a reserved window.

### Architecture

#### Protocol Layering

```mermaid
flowchart TB
    APP[Application: Drive Profiles, Motion Control, Safety]
    SVC[Service Layer: IDN parameter model, Service Channel, Real-Time Channel]
    CP[Communication Phases CP0 to CP4 - Cyclic Control]
    MDT[MDT and AT Telegrams + NRT Channel]
    MAC[Ethernet MAC - IEEE 802.3, EtherType 0x88CD]
    PHY[Physical: 100BASE-TX or 100BASE-FX, full-duplex]
    APP --> SVC --> CP --> MDT --> MAC --> PHY
```

#### Topology

SERCOS III supports two topologies, both built from devices with **two Ethernet ports** (P1 and P2) and internal forwarding:

- **Line topology**: Master port P1 (or P2) connects to Slave 1, which chains to Slave 2, and so on. The last slave loops the frame back internally, so the frame travels out on one wire pair and returns on the other (full-duplex).
- **Ring topology**: The master connects with both P1 and P2 to the two ends of the chain. Under normal operation, the master sends the same telegrams out of both ports; if a cable breaks, each half of the ring still receives the telegrams, and the network degrades to two lines without data loss. When the break is repaired, the master reverts to ring operation.

In both cases, the master transmits **Master Data Telegrams (MDT)** and receives **Acknowledge Telegrams (AT)**, and each slave uses its two ports to forward frames with very low latency (on the order of hundreds of nanoseconds).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="Arial, sans-serif" font-size="12">
<title>SERCOS III Ring Topology (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">SERCOS III Ring Topology (svg_diagram)</text>
<rect x="330" y="40" width="140" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="400" y="62" text-anchor="middle">Master</text>
<text x="400" y="78" text-anchor="middle">P1 / P2</text>
<rect x="60" y="170" width="110" height="50" fill="#dcfce7" stroke="#166534" />
<text x="115" y="200" text-anchor="middle">Slave 1</text>
<rect x="245" y="170" width="110" height="50" fill="#dcfce7" stroke="#166534" />
<text x="300" y="200" text-anchor="middle">Slave 2</text>
<rect x="445" y="170" width="110" height="50" fill="#dcfce7" stroke="#166534" />
<text x="500" y="200" text-anchor="middle">Slave 3</text>
<rect x="630" y="170" width="110" height="50" fill="#dcfce7" stroke="#166534" />
<text x="685" y="200" text-anchor="middle">Slave n</text>
<polyline points="350,90 115,130 115,170" fill="none" stroke="#1e3a8a" stroke-width="2" />
<line x1="170" y1="195" x2="245" y2="195" stroke="#1e3a8a" stroke-width="2" />
<line x1="355" y1="195" x2="445" y2="195" stroke="#1e3a8a" stroke-width="2" />
<line x1="555" y1="195" x2="630" y2="195" stroke="#1e3a8a" stroke-width="2" />
<polyline points="450,90 685,130 685,170" fill="none" stroke="#b45309" stroke-width="2" />
<text x="200" y="125" text-anchor="middle" fill="#1e3a8a">P1 path</text>
<text x="600" y="125" text-anchor="middle" fill="#b45309">P2 path</text>
<text x="400" y="250" text-anchor="middle">Ring: telegrams sent on both ports; a single break leaves two working lines</text>
</svg>

### Communication Cycle Structure

Each cycle is fixed in duration and divided into time slots. The master starts the cycle by sending the MDTs, and all slaves synchronize to them.

| Segment | Direction | Content |
| --- | --- | --- |
| **MDT0 to MDT3** | Master to Slaves | Master Data Telegrams: Master Synchronization Telegram (MST) inside MDT0, plus the Service Channel and Real-Time Channel (RTC) output data |
| **AT0 to AT3** | Slaves to Master | Acknowledge Telegrams: each slave inserts its input data (feedback, status) into its assigned area |
| **NRT channel** | Bidirectional | Non-real-time window for standard Ethernet frames (TCP/IP) |
| **Idle** | none | Margin until the next cycle |

- The **Master Synchronization Telegram (MST)** is a short field at the start of each MDT0 and AT0 that signals the phase, cycle counter, and master time reference. All slaves derive their cycle synchronization from the MST reception instant.
- Up to **four MDTs and four ATs** may be sent per cycle, depending on the amount of data. MDTs and ATs are standard Ethernet frames of up to 1500 bytes of payload.
- The **Service Channel (SVC)** is a fixed-size field in each telegram per slave used to exchange acyclic parameter data (IDNs) over multiple cycles without disturbing real-time traffic.
- The **Real-Time Channel (RTC)** carries cyclic data (command values from master to slave, actual values from slave to master). Content is configured through the connection setup.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant Sn as Slave n
    Note over M,Sn: Start of cycle
    M->>S1: MDT0 (MST + Service + RTC outputs)
    S1->>S2: forwarded on the fly
    S2->>Sn: forwarded on the fly
    Sn-->>M: AT0 returns with inserted inputs (S1, S2, Sn add data)
    Note over M,Sn: NRT window (standard Ethernet traffic)
    Note over M,Sn: Idle until next cycle
```

#### Timing Model

The cycle time $T_{cycle}$ must satisfy the sum of transmission and propagation components:

$$T_{cycle} \ge \sum_{j=1}^{N_{MDT}} T_{MDT,j} + \sum_{k=1}^{N_{AT}} T_{AT,k} + T_{NRT} + T_{prop} + T_{margin}$$

where:

- $T_{MDT,j}$ and $T_{AT,k}$ are the transmission times of telegram $j$ and $k$, including preamble and inter-frame gap
- $T_{NRT}$ is the reserved non-real-time window
- $T_{prop}$ is the accumulated cable and slave forwarding delay along the line or ring
- $T_{margin}$ is guard time

The transmission time of an $L$-byte Ethernet frame at 100 Mbit/s (with 8-byte preamble/SFD and 12-byte inter-frame gap) is:

$$T_{frame} = \frac{8\,(L + 8 + 12)}{10^{8}}\ \text{s}$$

**Example:** For 8 slaves, each with 16 bytes of cyclic command data (MDT) and 16 bytes of feedback (AT), plus an 8-byte service channel field per slave in each direction, one MDT carries about $8 \times (16 + 8) = 192$ bytes of data and one AT the same. Padded frames near 220 bytes give:

$$T_{frame} = \frac{8\,(220 + 20)}{10^{8}} = 19.2\ \mu s$$

Two frames (MDT and AT) take about 38.4 µs. With about 1 µs of forwarding and cable delay per slave chain (say 10 µs total including the return path) and a 100 µs NRT window, a 250 µs cycle is feasible with margin, and a 125 µs cycle is possible if the NRT window is reduced. [Inference: actual limits depend on hardware forwarding delay, topology length, and master implementation.]

### Synchronization

Precise synchronization is central for coordinated multi-axis motion.

- **Cycle synchronization**: every slave locks its local cycle timer to the MST. Because MDT0 travels through the chain, each slave compensates for its known propagation delay.
- **Propagation delay measurement**: during **Communication Phase 2 (CP2)** the master measures line delays by exchanging timing telegrams, then distributes the delay values (in IDN `S-0-1011` family entries and related parameters) so that slaves can align their actions to a common instant.
- **Jitter**: SERCOS III specifications target cycle jitter in the sub-microsecond range (commonly below 1 µs at the slave). [Unverified: specific figure depends on implementation and hardware.]
- **Master jitter compensation**: the MST includes information so slaves can detect variations in master transmission timing.

The result is that all drives sample feedback and apply commands at the same instant, independent of their position in the chain.

### Communication Phases

Startup follows a state machine of **communication phases** (CP0 to CP4). The master steps all slaves through the phases together.

| Phase | Name | Purpose |
| --- | --- | --- |
| **CP0** | Link detection | Master sends MST only; slaves detect link, topology (line/ring) is recognized |
| **CP1** | Slave identification | Master identifies slaves, assigns addresses via the topology-based order; slaves respond |
| **CP2** | Parameterization (non-real-time) | Only the Service Channel is used for configuring slaves via IDNs; timing and telegram assignment are computed |
| **CP3** | Parameterization (real-time) | Real-time telegrams active for checks; drives verify parameters, cyclic data begins but the drives are not yet enabled |
| **CP4** | Normal operation | Full cyclic operation with valid drive control |

```mermaid
stateDiagram-v2
    [*] --> CP0
    CP0 --> CP1: links detected, topology established
    CP1 --> CP2: all slaves identified
    CP2 --> CP3: parameters, timing, connections set
    CP3 --> CP4: transition check passed
    CP4 --> CP0: error / phase reset
    CP2 --> CP0: fault
    CP3 --> CP0: fault
```

Transitions between phases are commanded by the master through the MST **phase** field and confirmed by slaves. **Transition checks** are executed by drives through procedure commands (IDN `S-0-0127` for CP3 transition check, `S-0-0128` for CP4 transition check), which confirm that parameter sets are consistent before the phase change is accepted.

### IDN Parameter Model

SERCOS uses **IDNs** (Identification Numbers) as the universal addressing scheme for parameters, commands, and diagnostics.

- An IDN is a 16-bit number plus a structure instance (SI) and structure element (SE) for multi-instance objects.
- **Standard IDNs (S-0-xxxx)** are defined by the SERCOS specification (S-0-0000 to S-0-4095 range, with extension via set number and parameter blocks).
- **Product-specific IDNs (P-0-xxxx)** are defined by the device manufacturer.
- Each IDN has attributes: data length, data type, unit, scaling, minimum/maximum, operation data, and access rights per communication phase.

| IDN example | Meaning |
| --- | --- |
| `S-0-0001` | NC cycle time (control unit cycle time) |
| `S-0-0002` | SERCOS communication cycle time |
| `S-0-0011` | Class 1 diagnostic |
| `S-0-0012` | Class 2 diagnostic (warning) |
| `S-0-0013` | Class 3 diagnostic (status) |
| `S-0-0032` | Primary operation mode |
| `S-0-0040` | Velocity feedback value 1 |
| `S-0-0047` | Position command value |
| `S-0-0051` | Position feedback value 1 |
| `S-0-0134` | Master control word |
| `S-0-0135` | Drive status word |
| `S-0-0127` | CP3 transition check (procedure command) |
| `S-0-0128` | CP4 transition check (procedure command) |

[Unverified: exact IDN numbers and their assigned meanings should be confirmed against the SERCOS parameter specification version in use.]

Connections between master and slaves are configured by **connection IDNs** (Connection Control, Connection Length, Connection Configuration lists) that define which IDNs are mapped into the real-time channel, akin to PDO mapping in other fieldbuses.

### Motion Control Aspects

#### Drive Operation Modes

The SERCOS drive profile supports several control modes selected by the master:

- **Torque (current) control**
- **Velocity control**
- **Position control**, with either the master closing the position loop (drive receives velocity or torque commands) or the drive closing it (master sends position commands)
- **Interpolated position** and **cyclic synchronous** style modes, where the master sends position command values every cycle and the drive interpolates between them

In a typical central-controller architecture, the **NC/PLC** generates trajectories at the SERCOS cycle rate, transmits them as command values in the MDT, and reads back actual position, velocity, and status in the AT.

#### Control Loop Timing

A distributed control loop involves the following delay chain:

$$T_{loop} \approx T_{sample} + T_{AT\,transfer} + T_{controller} + T_{MDT\,transfer} + T_{apply}$$

Because SERCOS III is synchronous, each term is deterministic and repeatable, which allows the controller to compensate for delay and achieve tight coordination. With 250 µs or shorter cycles, a controller can close a position loop across the network (centralized control) with acceptable phase margin. [Inference: the achievable loop bandwidth depends on drive current loop, mechanical system, and controller design.]

#### Cross Communication (CC)

Cross Communication lets slaves publish data (for example, master axis position) that other slaves consume in the same cycle without routing through the controller. It is used for:

- Electronic gearing and camming between axes
- Master-slave axis coupling
- Direct drive-to-drive I/O exchange
- Controller-to-controller communication (Controller-to-Controller, C2C) between multiple masters

**Slave-to-slave** data is inserted into the AT by the producer and read from the AT by consumers positioned later in the frame path or in the next MDT. [Unverified: specific latency depends on telegram position and topology; verify against the CC specification.]

#### Hot Plug

Hot Plug allows adding slaves to a running network. Newly connected devices are detected by the master, brought through the communication phases individually, and integrated into the cyclic data without stopping the other axes. [Unverified: availability and behavior vary by master and slave implementation.]

### Redundancy and Fault Behavior

- **Ring redundancy**: Both master ports transmit; a cable break is detected by a missing return of telegrams at a port. Data continues to flow to all devices, and the master reports the break position through topology diagnostics (the slave adjacent to the break sees link loss on the corresponding port).
- **Line topology**: A cable break isolates all devices downstream of the break. Since the last slave loops back frames, devices downstream become unreachable and the master flags missed AT data.
- **Fault handling in slaves**: If a slave misses consecutive MDTs beyond its configured tolerance, it can trigger a drive-side fault reaction (e.g., controlled stop) as defined in the drive parameters.
- **Communication error counters**: diagnostic IDNs record invalid telegrams (by port), missing MST, and link loss, so intermittent physical problems can be identified.

### Non-Real-Time Channel and IP Integration

The NRT channel carries **standard Ethernet frames** (for example TCP/IP, HTTP, FTP, or engineering tools) between devices during a reserved window in each cycle. Frames must be short enough to complete within the window. Key characteristics:

- Slaves with an IP stack expose web servers, firmware update, and diagnostics through this channel.
- The master (or a device with the IP gateway function) can bridge the SERCOS III network to a standard Ethernet network.
- Real-time traffic has strict priority; NRT frames are forwarded only within their slot.

**Example (typical use):** During CP4 operation, an engineer connects a laptop to an open port of the network's last slave (or through the master gateway) and reads drive diagnostics via a device web page, without affecting axis synchronization.

### Safety Integration

**CIP Safety on SERCOS** and **Safety over SERCOS III** provide functional safety communication (up to SIL 3 per IEC 61508 and PL e per ISO 13849) using a **black channel** approach: safety data is packaged inside the standard cyclic telegrams with additional CRC, sequence counters, and timeout monitoring, so the standard network does not need to be safety-certified. [Unverified: the specific safety protocol variants (CIP Safety on SERCOS versus other implementations) differ by vendor; verify against certification documents.]

### Configuration Workflow

1. **Plan the topology** (line or ring) and estimate cable lengths and slave count.
2. **Collect device descriptions** (device description files with supported IDNs, profile, and capabilities).
3. **Define axes and connections**: for each slave, choose the IDNs mapped into cyclic MDT and AT data (command values, actual values, status).
4. **Set the communication cycle time** (`S-0-1002`) and the NC/controller cycle (`S-0-0001`), typically as a multiple relationship.
5. **Configure the NRT window** based on required IP throughput.
6. **Run the phase startup** (CP0 to CP4); the master computes the telegram layout and timing.
7. **Verify** timing, jitter, and error counters during operation.
8. **Tune the drives** (current, velocity, and position loops) with the network active.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Stuck in CP0 | No link or wrong port connection | Check cables, P1/P2 wiring, and link LEDs |
| Fails CP1 | Slave not detected or address conflict | Verify topology and slave power; check for a dead device that blocks forwarding |
| Fails CP2 to CP3 | Parameter errors or invalid connection configuration | Read the transition check diagnostics (`S-0-0021` list of invalid IDNs for CP2, `S-0-0022` for CP3, `S-0-0025` for CP4) |
| Drops from CP4 | Missing MSTs or excess telegram errors | Check error counters per port and physical layer |
| Ring reports single break | Cable or connector fault | Locate via topology diagnostics and replace the segment |
| Jitter or lost synchronization | Master timing jitter, overloaded cycle | Verify cycle time budget and master real-time behavior |
| NRT traffic disrupts motion | NRT window misconfigured | Resize the window; confirm strict priority separation |

**Diagnostic tools**

- **Wireshark** has a SERCOS III dissector; capture requires a TAP or a port placed in the ring, since the frames are consumed by devices on the fly.
- **Master-side tools** from motion vendors (for example, Bosch Rexroth IndraWorks) display phase state, topology, and error counters.
- **Slave LEDs** show link, activity, phase, and error indications.

**Example (Wireshark display filters):**

```text
sercosiii                              # all SERCOS III frames
sercosiii.mst.phase == 4               # frames signaling communication phase 4
frame.time_delta > 0.000260            # gaps exceeding a 250 µs cycle plus tolerance
```

### Comparison with Related Protocols

| Feature | SERCOS III | EtherCAT | POWERLINK | PROFINET IRT |
| --- | --- | --- | --- | --- |
| Access method | Master telegrams (MDT/AT) with fixed cycle | On-the-fly frame processing | Polling with time slots | Time-scheduled TDMA |
| Minimum cycle | About 31.25 µs | About 12.5 µs to 50 µs typical practical | About 100 µs | About 31.25 µs |
| Slave hardware | Dedicated controller/FPGA required | ESC required | Standard MAC possible | ASIC required |
| Topology | Line, ring (redundant) | Line, ring, tree | Line, star, tree (hubs) | Line, ring, star with switches |
| Motion profile | Native SERCOS drive profile with IDNs | CoE with CiA 402 | CANopen CiA 402 | PROFIdrive |
| Non-real-time traffic | Dedicated NRT channel | Ethernet over EtherCAT (EoE) | Async phase | Open channel |

[Inference: minimum cycle figures are typical published values and depend on the number of nodes and payload.]

### Best Practices

**Key Points**

- Choose **ring topology** for critical machines so a single cable fault does not stop production.
- Size the cycle time from a full timing budget: telegram lengths, propagation delay, NRT window, and guard time.
- Use a synchronous cycle relationship (the NC cycle as an integer multiple of the communication cycle) to avoid interpolation artifacts.
- Keep the NRT window only as large as needed, since it directly consumes cycle time.
- Use **Cross Communication** for electronic gearing or camming to avoid controller round-trip latency.
- Use shielded industrial cables with proper shield grounding, and keep runs under the 100 m limit per segment.
- Run the transition checks and read invalid-IDN lists to speed up commissioning.
- Register-level behavior, IDN sets, and timing values vary between vendors and specification versions; verify against SERCOS International specifications and device documentation.

**Conclusion**

SERCOS III combines standard Ethernet hardware with a strict master-driven cycle of MDT and AT telegrams, precise synchronization through the MST, and the IDN parameter model to deliver deterministic, low-jitter multi-axis motion control. Its ring redundancy, hot plug, cross communication, and dedicated non-real-time channel make it suitable for demanding machine automation, while the communication phase model (CP0 to CP4) and standardized diagnostics provide a structured path from power-up to synchronized operation.

**Related Topics**

- SERCOS IDN parameter set and drive profiles in detail
- SERCOS III telegram structure (MST, MDT, AT, Service Channel, RTC fields)
- Communication phases and transition checks
- Cross Communication and Controller-to-Controller (C2C) exchange
- CIP Motion and CIP Sync compared with SERCOS III
- Safety over SERCOS III and CIP Safety
- Ring redundancy behavior and topology diagnostics
- SERCOS III device description files and master configuration tools
- Wireshark analysis of SERCOS III communication
- Comparison of motion-oriented fieldbuses (EtherCAT CoE, PROFIdrive, POWERLINK CiA 402)