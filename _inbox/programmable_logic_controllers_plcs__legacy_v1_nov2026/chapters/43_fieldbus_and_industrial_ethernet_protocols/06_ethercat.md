## EtherCAT


### Learning Path and Prerequisites

EtherCAT is easier to understand once four ideas are in place. Each one explains a specific design decision in the protocol.

**Prerequisite 1: Ethernet frames and full-duplex links.** An Ethernet frame is a block of bytes with a destination MAC address, a source MAC address, a 2-byte EtherType field that names the payload protocol, a payload of 46 to 1500 bytes, and a 4-byte checksum (FCS). On a full-duplex link, each cable pair carries traffic in one direction only, so frames never collide. Standard 100BASE-TX runs at 100 Mbit/s, which is 10 ns per bit and 80 ns per byte.

**Prerequisite 2: Cyclic process data versus acyclic service data.**

- **Process data** is small, time-critical I/O exchanged every cycle, such as sensor bits and drive setpoints.
- **Service data** is configuration and diagnostics exchanged on demand, such as setting a parameter or reading a serial number.

**Prerequisite 3: Master/slave control.** One master initiates all communication, and slaves only respond. A PLC or motion controller is typically the master and the I/O blocks and drives are slaves.

**Prerequisite 4: Clock synchronization.** Two independent clocks drift apart because their crystals differ slightly. A coordinated motion system needs all axes to act at the same instant, so the clocks must be compared and corrected continuously.

**Concrete analogy before the abstract principle.** Picture a freight train that passes through a chain of stations without stopping. At each station, workers lift off the cargo addressed to them and drop new cargo into empty wagons while the train keeps rolling. The train returns to the origin carrying everything the stations produced. EtherCAT works the same way, and the train is one Ethernet frame.

**Checkpoint 1.** Answer before moving on:

1. At 100 Mbit/s, how long does one byte take on the wire?
2. What is the difference between process data and service data?
3. Why can two independent device clocks not simply be trusted to agree?

*Answers:* (1) 80 ns. (2) Process data is cyclic, small, and time-critical, while service data is on-demand configuration or diagnostics. (3) Each crystal has a slightly different frequency, so the clocks drift apart over time.

### Overview, Standards, and Governance

EtherCAT (Ethernet for Control Automation Technology) is an Ethernet-based fieldbus system invented by Beckhoff Automation and introduced around 2003. The EtherCAT Technology Group (ETG), a user organization, maintains and promotes the technology. It uses standard IEEE 802.3 Ethernet frames and cabling, but replaces the usual "receive, buffer, process, reply" behavior with **processing on the fly** in dedicated slave hardware.

**Key Points**

- It is standardized in IEC 61158 (Type 12) and IEC 61784 (CPF 12), and its drive profile support is covered by IEC 61800-7.
- It uses EtherType `0x88A4`.
- A single master uses an ordinary Ethernet port with no special hardware. Every slave needs an **EtherCAT Slave Controller (ESC)**, an ASIC or FPGA block that does the on-the-fly processing.
- Technology Group document numbers worth knowing are ETG.1000 (protocol specification series), ETG.1500 (master classes), ETG.2000 (ESI file format), ETG.2100 (network information file), ETG.5001 (modular device profile), and ETG.6010 (CiA 402 implementation directive). These are recalled from general knowledge, so confirm the current numbers and editions on the ETG website.

### Core Principle: Processing on the Fly

**Refresher:** a conventional Ethernet device (or store-and-forward switch) must receive the complete frame, check it, process it, and then transmit a new frame. This costs microseconds per hop and wastes most of the frame on headers when the payload is small, such as a single sensor bit.

EtherCAT changes this in four ways:

1. The master sends **one frame** that contains data space for many slaves.
2. Each slave's ESC reads the bits addressed to it and writes its own input bits into the same frame **while the frame passes through the hardware**, with only a few bit-times of forwarding delay.
3. The last slave in the chain returns the frame, and it travels back through all the previous slaves (without further processing) to the master.
4. The master receives one frame carrying the updated data from every slave.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>EtherCAT Frame Path Through a Line Topology (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">EtherCAT Frame Path Through a Line Topology (svg_diagram)</text>
<rect x="20" y="90" width="110" height="80" fill="#dbe9f9" stroke="#334455" />
<text x="75" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Master</text>
<text x="75" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">standard NIC</text>
<rect x="210" y="90" width="110" height="80" fill="#e9f5e1" stroke="#334455" />
<text x="265" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Slave 1</text>
<text x="265" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ESC</text>
<rect x="370" y="90" width="110" height="80" fill="#e9f5e1" stroke="#334455" />
<text x="425" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Slave 2</text>
<text x="425" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ESC</text>
<rect x="530" y="90" width="110" height="80" fill="#e9f5e1" stroke="#334455" />
<text x="585" y="125" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Slave 3</text>
<text x="585" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ESC (last)</text>
<line x1="130" y1="115" x2="208" y2="115" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="320" y1="115" x2="368" y2="115" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="115" x2="528" y2="115" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="208" y1="145" x2="132" y2="145" stroke="#aa3333" stroke-width="2" marker-end="url(#arr)" />
<line x1="368" y1="145" x2="322" y2="145" stroke="#aa3333" stroke-width="2" marker-end="url(#arr)" />
<line x1="528" y1="145" x2="482" y2="145" stroke="#aa3333" stroke-width="2" marker-end="url(#arr)" />
<path d="M640,115 C680,115 680,145 640,145" fill="none" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="680" y="132" font-family="sans-serif" font-size="10" fill="#111111">loop-back</text>
<text x="170" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">out</text>
<text x="170" y="162" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#aa3333">return</text>
<text x="380" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Outbound pass: each ESC copies its outputs from the frame and inserts its inputs, while forwarding.</text>
<text x="380" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Return pass: the frame is only forwarded. The master receives the completed frame.</text>
<text x="380" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Logically a ring, physically full-duplex wiring: each cable carries both directions on separate pairs.</text>
</svg>

**Consequences of this design**

- Efficiency is high because one frame serves many devices.
- Delay per device is small and nearly constant, which is the basis for deterministic timing.
- Slave devices need special hardware (the ESC), because ordinary Ethernet controllers cannot modify a frame during reception.

### Physical Layer and Topologies

| Aspect | Detail |
| --- | --- |
| Speed | 100 Mbit/s full duplex (standard); faster Ethernet-based extensions exist (see Variants) |
| Copper | 100BASE-TX, Cat5e or better, up to 100 m between adjacent devices |
| Fiber | 100BASE-FX, commonly cited as up to about 2 km (multimode) and about 20 km (single-mode) per link; confirm with transceiver data |
| Backplane | E-bus (LVDS signaling) inside modular terminal blocks, with an optional copper-to-E-bus coupler |
| Nodes | Up to 65,535 devices per segment (16-bit addressing limit) |
| Ports per ESC | 2 to 4 (4 ports allow branching) |

**Topologies**

- **Line (daisy chain):** the most common layout. Each slave has an in-port and an out-port.
- **Tree and star:** a slave ESC with 3 or 4 ports, or a dedicated junction, branches the frame down several lines. The ESC visits all open branches in sequence, so it remains one logical ring.
- **Ring (cable redundancy):** the master uses a second Ethernet port to close the ring. A cable break turns the ring into two lines, and communication continues.
- **No special switches or hubs:** standard Ethernet switches must not sit inside the EtherCAT segment, because they would break the on-the-fly timing. Dedicated EtherCAT junctions are used instead.

**Auto-closing.** An ESC port with no link partner detected closes automatically, so the last device does not need explicit loop-back wiring. This also enables hot connect (see Redundancy and Hot Connect).

### Frame Structure

An EtherCAT frame has an Ethernet header, a 2-byte EtherCAT header, one or more **datagrams**, and the Ethernet FCS.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="780" height="260" role="img">
<title>EtherCAT Frame Layout (svg_diagram)</title>
<rect width="780" height="260" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">EtherCAT Frame Layout (svg_diagram)</text>
<rect x="20" y="40" width="120" height="50" fill="#dbe9f9" stroke="#334455" />
<text x="80" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Ethernet II hdr</text>
<text x="80" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">14 B</text>
<rect x="140" y="40" width="80" height="50" fill="#fdf0d5" stroke="#334455" />
<text x="180" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">EtherCAT hdr</text>
<text x="180" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2 B</text>
<rect x="220" y="40" width="230" height="50" fill="#e9f5e1" stroke="#334455" />
<text x="335" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Datagram 1</text>
<text x="335" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10 B hdr + data + 2 B WKC</text>
<rect x="450" y="40" width="230" height="50" fill="#e9f5e1" stroke="#334455" />
<text x="565" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Datagram 2 (optional)</text>
<text x="565" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10 B hdr + data + 2 B WKC</text>
<rect x="680" y="40" width="80" height="50" fill="#f3e3f3" stroke="#334455" />
<text x="720" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">FCS</text>
<text x="720" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">4 B</text>
<text x="20" y="130" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Datagram 1 expanded:</text>
<rect x="20" y="145" width="60" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="50" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cmd</text>
<text x="50" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1 B</text>
<rect x="80" y="145" width="60" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="110" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Idx</text>
<text x="110" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1 B</text>
<rect x="140" y="145" width="120" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="200" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Address</text>
<text x="200" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">4 B</text>
<rect x="260" y="145" width="100" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="310" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Len/R/C/M</text>
<text x="310" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2 B</text>
<rect x="360" y="145" width="70" height="55" fill="#fdf0d5" stroke="#334455" />
<text x="395" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IRQ</text>
<text x="395" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2 B</text>
<rect x="430" y="145" width="220" height="55" fill="#e9f5e1" stroke="#334455" />
<text x="540" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Data</text>
<text x="540" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0 to 1486 B</text>
<rect x="650" y="145" width="80" height="55" fill="#f8d7d7" stroke="#334455" />
<text x="690" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">WKC</text>
<text x="690" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2 B</text>
<text x="390" y="235" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">WKC = Working Counter. Frames shorter than the Ethernet minimum are padded before the FCS.</text>
</svg>

**EtherCAT header (2 bytes, little-endian bit order)**

| Bits | Field | Meaning |
| --- | --- | --- |
| 0 to 10 | Length | Total length of all datagrams in the frame, in bytes |
| 11 | Reserved | Set to 0 |
| 12 to 15 | Type | 1 = EtherCAT datagrams (process data and commands), 4 = network variables (master-to-master data), 5 = mailbox |

**Datagram header fields**

| Field | Size | Meaning |
| --- | --- | --- |
| Cmd | 1 B | Command type (see the command table) |
| Idx | 1 B | Index chosen by the master to match returning datagrams to requests; slaves do not alter it |
| Address | 4 B | Two 16-bit halves (position or station address plus register offset) or one 32-bit logical address, depending on the command |
| Len | 11 bits | Data length in bytes |
| R | 3 bits | Reserved |
| C | 1 bit | Circulating frame flag (set by the ESC to detect frames stuck in a loop) |
| M | 1 bit | More datagrams follow this one |
| IRQ | 2 B | Interrupt request bits from slaves |

The largest single-datagram payload is $1500 - 2 - 10 - 2 = 1486$ bytes. Each extra datagram in the same frame costs 12 bytes of overhead (10-byte header plus 2-byte WKC).

**Command set**

| Code | Name | Addressing | Operation |
| --- | --- | --- | --- |
| 0 | NOP | None | No operation |
| 1 | APRD | Auto-increment | Read |
| 2 | APWR | Auto-increment | Write |
| 3 | APRW | Auto-increment | Read and write |
| 4 | FPRD | Configured (fixed) | Read |
| 5 | FPWR | Configured (fixed) | Write |
| 6 | FPRW | Configured (fixed) | Read and write |
| 7 | BRD | Broadcast | Read |
| 8 | BWR | Broadcast | Write |
| 9 | BRW | Broadcast | Read and write |
| 10 | LRD | Logical | Read |
| 11 | LWR | Logical | Write |
| 12 | LRW | Logical | Read and write |
| 13 | ARMW | Auto-increment | Read from one slave, write to all others |
| 14 | FRMW | Configured | Read from one slave, write to all others |

**Example: counting slaves with a broadcast read**

Goal: the master discovers how many ESCs are present by broadcasting a read of the 1-byte type register at ESC address `0x0000`.

| Layer | Bytes (hex) | Meaning |
| --- | --- | --- |
| Ethernet header | `FF FF FF FF FF FF` + source MAC + `88 A4` | Broadcast destination, EtherCAT EtherType |
| EtherCAT header | `0D 10` | Length 13, type 1 (little-endian: 0x100D) |
| Datagram header | `07 00 00 00 00 00 01 00 00 00` | BRD, Idx 0, ADP 0x0000, ADO 0x0000, Len 1, IRQ 0 |
| Data | `00` | Placeholder byte |
| WKC | `00 00` | Starts at 0 |

**Output:** the frame is padded to the Ethernet minimum. On return, the WKC equals the number of slaves that answered, for example `03 00` for three slaves. Data from broadcast reads is the logical OR of the slaves' register values, so it is not useful as a per-device value.

### Working Counter

The **Working Counter (WKC)** is a 16-bit counter at the end of every datagram. Each ESC that successfully processes the datagram increments it, and the master compares the returned value to the expected value computed during configuration.

| Command type | Increment per slave |
| --- | --- |
| Read command, data read successfully | +1 |
| Write command, data written successfully | +1 |
| Read/write command (such as LRW), read part only | +1 |
| Read/write command, write part only | +2 |
| Read/write command, both read and written | +3 |

**Worked example: expected WKC for a logical read/write.**

Three slaves participate in one `LRW` datagram:

- Slave A has outputs only (a digital output block): +2.
- Slave B has inputs only (a digital input block): +1.
- Slave C is a drive with both outputs and inputs: +3.

$$WKC_{expected} = 2 + 1 + 3 = 6$$

If the returned WKC is lower than 6, at least one slave did not process the datagram. Causes include a slave that left Operational state, a broken link, or a disabled SyncManager. If the value is higher, something is wrong with the configuration, such as a stale mapping.

### Addressing Modes

**Refresher:** a master needs a way to name which slave, and which memory location within it, a datagram targets. EtherCAT offers four schemes.

| Mode | Address field | How It Works | Typical Use |
| --- | --- | --- | --- |
| **Auto-increment (position)** | ADP = negative position, ADO = register | Each ESC increments ADP when the datagram passes. The ESC where ADP becomes 0 executes the command. | Network scan at startup, before stations have addresses |
| **Configured station (fixed)** | ADP = station address, ADO = register | The ESC compares ADP to its configured station address (register `0x0010`) | Mailbox access and per-slave service access after startup |
| **Broadcast** | ADP ignored, ADO = register | Every ESC executes the command | Counting slaves, resetting registers, clearing state |
| **Logical** | 32-bit address in a 4 GB logical space | An ESC uses its FMMUs to decide whether any of its data lies in the addressed range | **Cyclic process data**, which is the main high-efficiency path |

**Why logical addressing matters.** The master treats the whole network as one process image. A single datagram can read and write bytes (even individual bits) belonging to dozens of slaves, with no per-slave address in the frame.

### ESC Hardware: Memory, FMMU, SyncManager, and SII

**Refresher:** the ESC is the hardware block inside each slave that handles the EtherCAT protocol. It contains dual-ported RAM that is accessible from both the network and the slave's local application (via a process data interface, PDI, such as SPI, parallel bus, or digital I/O).

**Address space.** The ESC address space is 64 KB. The first 4 KB hold registers, and process data RAM begins at `0x1000`.

| Address | Register |
| --- | --- |
| `0x0000` | ESC type, revision |
| `0x0004` / `0x0005` | Number of supported FMMUs / SyncManagers |
| `0x0010` | Configured Station Address |
| `0x0012` | Configured Station Alias |
| `0x0110` | DL (data link) status, including per-port link state |
| `0x0120` | AL (application layer) Control, used to request a state |
| `0x0130` | AL Status, the current state |
| `0x0134` | AL Status Code, the error reason |
| `0x0300` | RX error / CRC error counters per port |
| `0x0310` | Lost-link counters per port |
| `0x0400` to `0x0420` | Watchdog divider and watchdog times (including process data watchdog at `0x0420`) |
| `0x0500` | SII (EEPROM) interface |
| `0x0600` | FMMU configuration (16 bytes per FMMU) |
| `0x0800` | SyncManager configuration (8 bytes per channel) |
| `0x0900` | Distributed Clocks receive-time registers |
| `0x0910` | System time |
| `0x0920` / `0x0928` | System time offset / system time delay |
| `0x0980` to `0x09A0` | DC cyclic unit control, start time, SYNC0 and SYNC1 cycle times |

Register offsets above follow the commonly published ESC register map. Specific ESC chips may support only a subset, so confirm against the datasheet for the ESC in use.

**FMMU (Fieldbus Memory Management Unit).** An FMMU maps a range of the master's logical address space onto a range of physical ESC memory, with bit-level granularity. Each FMMU is configured with a logical start address and length, a start and stop bit, a physical start address and bit, a direction (read or write), and an enable flag.

**SyncManager.** A SyncManager controls access to a region of ESC memory so that the network side and the local application never read and write the same bytes at the same time (data consistency). Typical assignments:

| SyncManager | Typical Role | Buffer Mode |
| --- | --- | --- |
| SM0 | Mailbox from master to slave (write mailbox) | Mailbox (single buffer, handshake) |
| SM1 | Mailbox from slave to master (read mailbox) | Mailbox |
| SM2 | Process data outputs (master to slave) | Three-buffer |
| SM3 | Process data inputs (slave to master) | Three-buffer |

In three-buffer mode the writer and reader always get consistent data. In mailbox mode, a handshake ensures the writer cannot overwrite data until the reader has taken it.

**SII (Slave Information Interface).** A small EEPROM in the slave stores identity (vendor ID, product code, revision, serial number), default mailbox settings, and SyncManager and PDO descriptions. The ESC loads critical configuration from it at power-up, and the master can read it through the registers at `0x0500`.

**Worked example: mapping three slaves into one logical process image.**

Logical image base: `0x00010000`.

| Slave | Data | Direction | Logical Address Range | Bytes |
| --- | --- | --- | --- | --- |
| 1 (digital output block) | 8 DO | Output (master to slave) | `0x00010000` | 1 |
| 2 (digital input block) | 16 DI | Input | `0x00010001` to `0x00010002` | 2 |
| 3 (drive) | Setpoints | Output | `0x00010003` to `0x0001000A` | 8 |
| 3 (drive) | Feedback | Input | `0x0001000B` to `0x00010012` | 8 |

**Output:** one `LRW` datagram with address `0x00010000` and length 19 services all three slaves. Expected WKC is $2 + 1 + 3 = 6$. The frame carries 19 bytes in a minimum-size Ethernet frame (see Cycle Time and Performance for the efficiency consequence).

### EtherCAT State Machine

**Refresher:** a state machine is a set of states and the allowed transitions between them. Every EtherCAT slave implements the **EtherCAT State Machine (ESM)**, controlled by the master through the AL Control register and reported in the AL Status register.

| State | Code | Mailbox | Process Data | Notes |
| --- | --- | --- | --- | --- |
| Init | `0x01` | No | No | Basic register setup; station address assigned |
| Pre-Operational (Pre-Op) | `0x02` | Yes | No | Configuration via mailbox protocols (such as CoE) |
| Bootstrap | `0x03` | Limited (FoE) | No | Firmware update only; optional |
| Safe-Operational (Safe-Op) | `0x04` | Yes | Inputs valid, outputs held in a safe state | Slave tests its process data setup and, if used, DC synchronization |
| Operational (Op) | `0x08` | Yes | Inputs and outputs fully active | Normal run state |

Bit `0x10` in the AL Status register is the **error flag**. When set, a slave failed a requested transition or encountered a fault, and the reason is in the AL Status Code (register `0x0134`). The master must acknowledge it by writing the error acknowledge bit in AL Control.

```mermaid
flowchart LR
    INIT["Init"] <-->|"IP, PI"| PREOP["Pre-Op"]
    PREOP <-->|"PS, SP"| SAFEOP["Safe-Op"]
    SAFEOP <-->|"SO, OS"| OP["Operational"]
    INIT <-->|"IB, BI"| BOOT["Bootstrap"]
    OP -->|"OI"| INIT
    OP -->|"OP"| PREOP
```

Transitions are named by the two states they connect (for example IP is Init to Pre-Op). The master normally steps through states in order and may drop directly to a lower state in a single request.

**Example AL status codes** (confirm in the device manual, as vendors may add their own):

| Code | Typical Meaning |
| --- | --- |
| `0x0011` | Invalid requested state change |
| `0x0016` | Invalid mailbox configuration (Pre-Op) |
| `0x0017` | Invalid SyncManager configuration |
| `0x001A` | Synchronization error |
| `0x001B` | SyncManager watchdog (process data timeout) |

### Mailbox Protocols

The mailbox is the acyclic service channel. A mailbox message has a 6-byte header (length, address, channel and priority, type and counter) followed by protocol data. The type field selects the protocol:

| Type | Protocol | Purpose |
| --- | --- | --- |
| `0x01` | AoE (ADS over EtherCAT) | Beckhoff ADS services tunneled through the mailbox |
| `0x02` | EoE (Ethernet over EtherCAT) | Tunnels standard Ethernet frames (such as TCP/IP) through the bus to a device, for example a web server inside a slave |
| `0x03` | CoE (CANopen over EtherCAT) | Object dictionary access and PDO configuration |
| `0x04` | FoE (File over EtherCAT) | Simple file transfer for firmware updates |
| `0x05` | SoE (Servo drive profile over EtherCAT) | Sercos IDN parameters for servo drives |
| `0x0F` | VoE (Vendor specific over EtherCAT) | Vendor-defined |

Mailbox data uses SM0 and SM1 and is exchanged through separate datagrams, so acyclic traffic does not disturb the cyclic process data.

### CoE: CANopen over EtherCAT

**Refresher:** CANopen is a higher-layer protocol for CAN networks. It defines an **object dictionary**, a table where every object has a 16-bit **index** and an 8-bit **subindex**, plus a data type and access rights. Objects hold parameters, status values, and mappings. CoE brings this model to EtherCAT.

**Two kinds of CoE communication**

- **SDO (Service Data Object):** acyclic read or write of any dictionary entry, carried in the mailbox. Used for configuration and diagnostics.
- **PDO (Process Data Object):** cyclic data carried in the process data area. The **PDO mapping** says which dictionary entries are packed into the process data.

**Important dictionary objects**

| Index | Meaning |
| --- | --- |
| `0x1000` | Device type |
| `0x1008` | Device name |
| `0x1018` | Identity (subindex 1 vendor ID, 2 product code, 3 revision, 4 serial number) |
| `0x1600` to `0x17FF` | RxPDO (outputs) mapping |
| `0x1A00` to `0x1BFF` | TxPDO (inputs) mapping |
| `0x1C12` | SM2 PDO assignment (which RxPDOs are active) |
| `0x1C13` | SM3 PDO assignment (which TxPDOs are active) |
| `0x6000` to `0x9FFF` | Device profile objects (for example CiA 402 drives) |

**Mapping entry format.** Each mapping entry is a 32-bit value of index (16 bits), subindex (8 bits), and bit length (8 bits). For example, `0x60400010` maps object `0x6040:00` (Controlword) with a length of 16 bits.

**Worked example: configuring a drive's PDOs in Pre-Op.**

1. Write `0` to `0x1600:00` to disable the mapping.
2. Write `0x60400010` to `0x1600:01` (Controlword, 16 bits).
3. Write `0x607A0020` to `0x1600:02` (Target position, 32 bits).
4. Write `2` to `0x1600:00` to enable two entries.
5. Write `0` to `0x1C12:00`, then `0x1600` to `0x1C12:01`, then `1` to `0x1C12:00` to assign RxPDO `0x1600` to SM2.

**Output:** the drive's output process data becomes 6 bytes (2 + 4). The master then calculates the size and WKC contribution of this slave from the configuration.

#### CiA 402 Drive Profile

CiA 402 (IEC 61800-7-201) defines a standard drive state machine controlled by the **Controlword** (`0x6040`) and reported in the **Statusword** (`0x6041`). Common objects include Modes of Operation (`0x6060`), Target Position (`0x607A`), Position Actual Value (`0x6064`), and Target Velocity (`0x60FF`).

| Controlword Value | Command |
| --- | --- |
| `0x0006` | Shutdown |
| `0x0007` | Switch On |
| `0x000F` | Enable Operation |
| `0x0080` | Fault Reset |

| Statusword (masked) | Drive State |
| --- | --- |
| `(sw AND 0x004F) = 0x0040` | Switch on disabled |
| `(sw AND 0x006F) = 0x0021` | Ready to switch on |
| `(sw AND 0x006F) = 0x0023` | Switched on |
| `(sw AND 0x006F) = 0x0027` | Operation enabled |
| `(sw AND 0x004F) = 0x0008` | Fault |

### Distributed Clocks

**Refresher:** a clock that counts nanoseconds is only useful across devices if every device agrees on the time. **Distributed Clocks (DC)** is the EtherCAT mechanism that gives every capable slave a common system time. Its three jobs are propagation-delay measurement, offset correction, and drift compensation.

**Key Points**

- The **reference clock** is normally the first DC-capable slave after the master, and all other slaves follow it.
- System time is a 64-bit (some ESCs: 32-bit) nanosecond counter.
- DC allows outputs to be applied at the same instant across the network, and inputs to be sampled at the same instant.

**Step 1: Propagation delay measurement.** The master sends a broadcast write to the DC receive-time register block. Every ESC latches the local time at which the frame passes each port (outbound, and return). The master reads these timestamps and calculates delays.

For two neighboring slaves A and B on a line, where $T_{A0}$ is the local time A first saw the frame (outbound), $T_{A1}$ is the local time A saw it return from B's direction, and similarly for B, the one-way delay between A and B is:

$$t_{AB} = \frac{(T_{A1} - T_{A0}) - (T_{B1} - T_{B0})}{2}$$

This assumes the cable and PHY delays are symmetric in both directions, which is the standard assumption of the method. The master writes the accumulated delay to each slave's system time delay register.

**Step 2: Offset compensation.** The master reads each slave's local time, compares it to the reference clock plus the compensated delay, and writes the difference to the system time offset register.

**Step 3: Drift compensation.** Crystals differ by tens of parts per million, so the master continuously sends a read-multiple-write datagram (`ARMW` or `FRMW`). It reads the system time from the reference clock and writes it to all other slaves. Each ESC uses it to adjust its local clock rate with a hardware filter.

**Why continuous compensation is required.** For a 100 ppm relative drift:

$$\Delta t = 100 \times 10^{-6} \times 1\ s = 100\ \mu s \text{ per second}$$

Without correction, a 100 µs error would accumulate every second, far beyond what coordinated motion tolerates.

**Synchronization modes for slave application**

| Mode | Behavior | Typical Use |
| --- | --- | --- |
| Free Run | Slave application runs on its own local timer, unsynchronized | Simple I/O |
| SM-synchronous | Slave application is triggered when process data arrives at the SyncManager | Moderate synchronization needs |
| DC-synchronous (SYNC0/SYNC1) | Slave application is triggered by an ESC-generated pulse derived from system time | Coordinated motion, simultaneous sampling |

[Inference] Published jitter figures for DC-synchronous operation are commonly well below 1 µs under typical conditions, but the achieved value depends on the ESC, PHY, cable layout, and master implementation. Measure on the actual system rather than relying on a catalog value.

**Starting DC cyclic operation.** The master writes a start time (a future system time) to the start-time register and the cycle time to the SYNC0 cycle-time register, then enables cyclic unit control. The ESC then generates SYNC0 pulses at fixed intervals starting at that time.

### Cycle Time and Performance

At 100 Mbit/s, each byte takes 80 ns. The overhead of a single-datagram EtherCAT frame on the wire is 52 bytes: preamble and start delimiter (8), Ethernet header (14), EtherCAT header (2), datagram header (10), WKC (2), FCS (4), and interframe gap (12). For $n$ bytes of process data:

$$\eta = \frac{n}{n + 52}$$

When $n < 32$, the frame is padded to the Ethernet minimum, so the wire size is fixed at 84 bytes and efficiency falls further. For the maximum payload $n = 1486$, $\eta = 1486 / 1538 \approx 96.6\%$.

The bus round-trip time of one frame is approximately:

$$T_{rt} \approx \frac{8\,(n + 52)}{f_{bit}} + N\,t_d + \frac{2L}{v_p}$$

where $f_{bit}$ is the line rate in bit/s, $N$ is the number of slaves, $t_d$ is the round-trip forwarding delay per slave, $L$ is the total cable length, and $v_p$ is the signal propagation speed on the cable (about $2 \times 10^{8}$ m/s, or 5 ns per metre).

**Worked example: 20 slaves, 200 bytes of process data, one LRW datagram.**

Assumptions (illustrative, not vendor-specified): $t_d = 1\ \mu s$ round trip per slave (forward and return pass through its PHY and ESC), total line length $L = 100$ m, and no master processing time included.

- Wire size: $200 + 52 = 252$ bytes, giving $252 \times 80\ ns = 20.16\ \mu s$.
- Slave forwarding delay: $20 \times 1\ \mu s = 20\ \mu s$.
- Cable propagation: $2 \times 100\ m \times 5\ ns/m = 1\ \mu s$.

$$T_{rt} \approx 20.16 + 20 + 1 = 41.16\ \mu s$$

**Output:** the frame needs about 41 µs on the wire. A software master must add its own processing, driver, and operating system latency and jitter, so a practical cycle time must be chosen with margin. [Inference] A typical cycle of 100 µs to 1 ms is realistic for a software master on a real-time operating system or real-time kernel extension, but verify by measuring jitter on the target hardware.

**Contrast with a tiny payload.** Mapping only 19 bytes (the earlier three-slave example) pads the frame to 84 bytes on the wire (6.72 µs), giving efficiency $19 / 84 \approx 22.6\%$. This is why EtherCAT is most efficient when many devices share one frame.

### Network Configuration and Startup Workflow

**Configuration files**

- **ESI (EtherCAT Slave Information):** an XML file from the device vendor describing identity, SyncManagers, PDOs, mailbox protocols, and DC capabilities. The configuration tool imports ESI files.
- **ENI (EtherCAT Network Information):** an XML file generated by the configuration tool that describes the complete network (slave order, addresses, initialization commands, process image layout). A runtime master can load it directly instead of scanning.

```mermaid
flowchart TD
    A["Master opens Ethernet port, sends BRD to count slaves"] --> B["Assign station addresses using APWR to 0x0010"]
    B --> C["Read SII identity and compare with expected configuration"]
    C --> D{"Identities and slave count match?"}
    D -- "No" --> E["Report configuration error, stay in Init"]
    D -- "Yes" --> F["Configure mailbox SyncManagers SM0 and SM1, request Pre-Op"]
    F --> G["Write CoE SDOs: PDO mapping, parameters"]
    G --> H["Configure SM2, SM3 and FMMUs for process data"]
    H --> I["Measure delays, set offsets, start DC drift compensation"]
    I --> J["Request Safe-Op, start cyclic frames with safe outputs"]
    J --> K{"All slaves report Safe-Op without error?"}
    K -- "No" --> L["Read AL Status Code, acknowledge, correct configuration"]
    K -- "Yes" --> M["Request Operational, run cyclic process data"]
    M --> N["Check WKC every cycle"]
```

**Typical engineering steps in a PLC environment**

1. Install the vendor ESI files in the engineering tool.
2. Add the EtherCAT master to the project and select the network interface.
3. Scan the network, or add devices manually in physical order.
4. Review each slave's PDO assignment and enable only the entries needed (every extra byte costs cycle time).
5. Enable DC on the slaves that need synchronization and select the DC mode.
6. Set the cycle time, task priority, and watchdog behavior.
7. Link PDO entries to PLC variables.
8. Download, go online, and verify that every slave reaches Operational with the expected WKC.

### Master and Slave Implementations

**Master**

- Needs only a standard Ethernet port and a software stack that sends and receives raw Ethernet frames at the cycle rate.
- **Class A** masters implement the full feature set, while **Class B** masters implement a reduced set (ETG.1500 defines the classes).
- Examples: Beckhoff TwinCAT, CODESYS EtherCAT master, Omron Sysmac, Acontis EC-Master, the open-source SOEM (Simple Open EtherCAT Master), and the open-source IgH EtherCAT Master for Linux. Availability and licensing change over time, so confirm current terms.

**Slave**

- Uses an ESC implemented as an ASIC (Beckhoff ET1100 or ET1200 families), as a core in an FPGA, or integrated in microcontrollers and SoCs from several semiconductor vendors (for example Microchip LAN9252 and some Texas Instruments, Infineon, Renesas, and Hilscher devices).
- Local application processors connect through the PDI (SPI, parallel, or digital I/O). Simple I/O devices can use the ESC's digital I/O mode with no microcontroller.

### Redundancy and Hot Connect

**Cable redundancy.** The master uses two Ethernet ports. Frames are sent out of both ports, forming a ring. If a cable breaks, each half of the ring still receives the frame from one side, and the master merges the returned data. The master detects the break from the link or frame-return status and reports it, while communication continues.

**Master redundancy.** A second master can monitor the network and take over if the first fails. Implementation details are vendor-specific, so consult the master vendor's documentation.

**Hot connect.** Groups of devices (such as tool changers or modular machine sections) can be attached and detached during operation. The group is configured as optional, the master tolerates its absence (with a reduced expected WKC), and a unique alias or explicit identification is used to recognize the group when it reconnects.

### Variants and Extensions

- **EtherCAT P:** carries 24 V power for the slave system and for peripherals on the same four-wire Ethernet cable as the data signal. The commonly cited ratings are up to 3 A per supply line, but confirm the exact ratings and connector standards in the current ETG documentation.
- **EtherCAT G and G10:** [Unverified] extensions that raise the line rate to 1 Gbit/s and 10 Gbit/s while keeping the on-the-fly principle and compatibility with the EtherCAT protocol. This is a comparatively recent development, so check the ETG documentation for the current status and device availability.
- **EtherCAT over UDP/IP:** datagrams can be carried inside UDP (port `0x88A4`) so that frames can cross routers and subnets, at the cost of the deterministic hardware timing that raw Ethernet frames provide.
- **Master-to-master communication:** a separate frame type (type 4, network variables) allows the exchange of data between controllers, and some vendors implement higher-level master-to-master protocols on top of it.

### Safety over EtherCAT (FSoE)

**Refresher:** a "black channel" safety approach treats the communication network as unreliable. Safety is achieved by end-to-end protection added in the safety devices themselves.

**FailSafe over EtherCAT (FSoE)** uses the standard EtherCAT mailbox-free process data channel as the black channel. Safety data is wrapped in a **safety container** carrying a command, the safe data, a CRC, and a connection ID. Sequence numbers and watchdog timers in the safety master and slave detect corruption, delay, loss, repetition, insertion, and wrong addressing. It is specified in IEC 61784-3-12 and is typically used for applications up to SIL 3 or PL e, with the safety integrity ultimately depending on the certified devices, not on the protocol alone.

### PLC Integration

In an IEC 61131-3 environment, the EtherCAT master is configured as a device tree, and each PDO entry becomes a variable the PLC program reads or writes during its cyclic task. Tool-specific details differ, so the following examples are illustrative.

**Example: CiA 402 enable sequence in Structured Text**

`wControlword` and `wStatusword` are user-defined variables linked to PDO entries `0x6040` and `0x6041`.



```
(* Illustrative CiA 402 enable sequence, called once per PLC cycle *)
CASE iDriveState OF
    0:  (* Bring drive to Ready to switch on *)
        wControlword := 16#0006;                          (* Shutdown *)
        IF (wStatusword AND 16#006F) = 16#0021 THEN iDriveState := 1; END_IF;

    1:  wControlword := 16#0007;                          (* Switch On *)
        IF (wStatusword AND 16#006F) = 16#0023 THEN iDriveState := 2; END_IF;

    2:  wControlword := 16#000F;                          (* Enable Operation *)
        IF (wStatusword AND 16#006F) = 16#0027 THEN iDriveState := 3; END_IF;

    3:  (* Operation enabled: run motion commands here *)
        ;
END_CASE;

(* Fault handling: if the fault bit pattern is seen, pulse Fault Reset *)
IF (wStatusword AND 16#004F) = 16#0008 THEN
    wControlword := 16#0080;
    iDriveState  := 0;
END_IF;
```

**Example: reading a slave's Vendor ID by SDO (TwinCAT-style function block)**

The function block `FB_EcCoESdoRead` is from the TwinCAT `Tc2_EtherCAT` library as recalled from general knowledge. The parameter names and types vary by library version, so verify them in the library documentation. `sNetId` and `nSlaveAddr` are placeholders for the network ID and the station address of the target slave.



```
fbSdoRead(
    sNetId     := sNetId,
    nSlaveAddr := nSlaveAddr,
    nIndex     := 16#1018,       (* Identity object *)
    nSubIndex  := 1,             (* Vendor ID *)
    pDstBuf    := ADR(dwVendorId),
    cbBufLen   := SIZEOF(dwVendorId),
    bExecute   := bReadRequest,
    tTimeout   := T#5S);

IF NOT fbSdoRead.bBusy AND NOT fbSdoRead.bError THEN
    (* dwVendorId holds the result; a Beckhoff device returns 16#00000002 *)
END_IF;
```

**Example: process data health supervision.** Production code should also monitor the per-slave state and the WKC.



```
(* bMasterOk, bSlaveOp and diWkcActual/diWkcExpected come from the master's diagnostic variables *)
tonWkc(IN := (diWkcActual <> diWkcExpected), PT := T#50MS);

IF tonWkc.Q OR NOT bSlaveOp THEN
    bFaultLatched := TRUE;           (* alarm and safe-state logic goes here *)
END_IF;

IF bFaultLatched AND bResetPB AND bSlaveOp THEN
    bFaultLatched := FALSE;
END_IF;
```

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| Slave stuck in Init or Pre-Op | Wrong identity in configuration, bad mailbox setup, firmware mismatch | Vendor ID, product code, and revision against ESI; AL Status Code |
| Slave drops from Op to Safe-Op | Process data watchdog expired, DC sync lost, excessive jitter | AL Status Code (`0x001B`, `0x001A`), cycle time jitter, master load |
| WKC lower than expected | Slave not in Op, broken link, stale SyncManager configuration | Per-slave state, link LEDs, register `0x0110` |
| WKC fluctuates | Intermittent cable or connector fault | RX error counters (register `0x0300`), lost-link counters (`0x0310`) |
| CRC/RX errors on one port | Damaged cable, bad connector, noise, bad shield | Replace cable, check grounding, verify cable category and length |
| Frames not returning | Break in the line, device powered off, master port fault | Last responding slave, link status, cable redundancy status |
| DC synchronization error | Unstable reference clock, wrong cycle time, DC not enabled on the slave | DC settings and SYNC0 cycle time, first DC-capable slave |
| Intermittent errors only under load | Master CPU or driver latency, NIC power saving or interrupt moderation | Disable power saving, dedicate a core, use a real-time driver |

A protocol analyzer (Wireshark can decode EtherCAT frames) placed on the master's port, or in-line through a dedicated tap, shows the datagrams, WKC values, and timing.

### Comparison with Other Industrial Ethernet Approaches

| Feature | EtherCAT | PROFINET IRT | EtherNet/IP | POWERLINK |
| --- | --- | --- | --- | --- |
| Frame handling | One frame per cycle, processed on the fly | Time-slotted, hardware-assisted switching | Standard switched Ethernet with UDP/TCP | Master polls slaves in a time-slotted cycle |
| Slave hardware | ESC required | Dedicated ASIC for IRT | Standard Ethernet controller | Standard Ethernet controller plus stack |
| Master hardware | Standard Ethernet port | Standard or hardware-assisted | Standard Ethernet port | Standard Ethernet port |
| Infrastructure | No standard switches inside the segment | Special IRT-capable switches (usually integrated in devices) | Standard managed switches | Hubs or repeaters (and switches with care) |
| Application layer | CoE, SoE, FoE, EoE, AoE | PROFINET IO | CIP | CANopen-based |
| Efficiency for small I/O | Very high | Moderate | Lower (per-device packets) | Moderate |

[Inference] Choosing between these usually depends on ecosystem and vendor support as much as on raw performance. Confirm the real-world cycle times and node limits with the vendors of the devices you actually plan to use.

### Common Pitfalls

- **Placing a standard switch inside the segment.** It adds store-and-forward delay and may break the frame handling. Use only EtherCAT-aware junctions.
- **Mapping every PDO entry.** Unused entries add bytes and extra cycle time. Map only what is required.
- **Ignoring minimum frame size.** Small process images pad to 84 wire bytes, so combine devices into one frame instead of sending many tiny frames.
- **Choosing a cycle time too short for the master.** The bus may be fast enough, but a software master can still miss deadlines. Measure jitter under full load.
- **Forgetting the WKC check.** A slave can silently fall out of a cycle. Compare the actual WKC to the expected value on every cycle.
- **Mismatched ESI and device revision.** A new hardware revision can change PDO layout. Re-import the matching ESI.
- **Enabling DC on the wrong device.** The reference clock must be a DC-capable slave located first in the chain, so adding a non-DC device in front of it needs a design check.
- **Hot-connect groups without unique identification.** The master may attach the wrong module or fail to recognize it.
- **Using bad cabling.** Use shielded Cat5e or better, keep within 100 m per link, and check connectors and shield grounding.
- **Assuming a standard NIC is enough in slaves.** Slave devices require an ESC.

### Verification Checkpoints

**Checkpoint 2.** Answer before moving on:

1. Why does an EtherCAT slave not need to wait for the whole frame to arrive before inserting its data?
2. A frame carries 150 bytes of process data in a single datagram. How many wire bytes does it occupy, and what is the efficiency?
3. An `LRW` covers a drive (inputs and outputs), a digital input block, and two digital output blocks. What is the expected WKC?
4. Which register holds the AL Status Code, and what does it explain?
5. What are the three steps of Distributed Clocks, and why is the third one continuous?

*Answers:* (1) The ESC hardware reads and writes bits as they stream through, with only a few bit-times of forwarding delay, so no buffering of the full frame is needed. (2) $150 + 52 = 202$ bytes on the wire, and $\eta = 150/202 \approx 74.3\%$. (3) $3 + 1 + 2 + 2 = 8$. (4) Register `0x0134`, which gives the reason a requested state transition failed or an error occurred. (5) Propagation delay measurement, offset compensation, and drift compensation. Drift compensation is continuous because crystal frequencies differ, so clocks diverge steadily and would otherwise accumulate large errors.

**Conclusion**

EtherCAT achieves its performance by sending one Ethernet frame per cycle through all slaves, with each ESC reading and inserting data on the fly. Logical addressing, FMMUs, and SyncManagers let one datagram service many devices with consistent data. The ESM, CoE, and ESI/ENI files provide a standardized configuration and device model, while Distributed Clocks add the sub-microsecond-class synchronization needed for coordinated motion. The cost is the requirement for an ESC in every slave and for careful design of cycle time, process image size, and master timing. [Inference] Based on observed industry patterns, EtherCAT is widely used in motion control and high-speed machine automation, but the suitability of any specific system should be confirmed with measurements on that system.

**Next Steps**

- CANopen object dictionary and the CiA 402 drive profile in depth
- PLCopen Motion Control function blocks mapped onto EtherCAT drives
- Distributed Clocks tuning and measuring synchronization jitter
- Building a slave with an ESC, SII EEPROM content, and ESI authoring
- Using SOEM or the IgH EtherCAT Master for a custom master
- Wireshark capture and analysis of EtherCAT traffic

**Related Topics**

- PROFINET RT and IRT
- EtherNet/IP and CIP
- POWERLINK and Sercos III
- Functional safety networking (FSoE, CIP Safety, PROFIsafe)
- Industrial network redundancy and time synchronization (IEEE 1588)
- Real-time operating systems and low-latency Ethernet drivers for control