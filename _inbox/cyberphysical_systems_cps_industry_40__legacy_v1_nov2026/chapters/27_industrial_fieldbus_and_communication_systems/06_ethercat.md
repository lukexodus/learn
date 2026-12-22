## EtherCAT

### Overview and Context

**EtherCAT** (Ethernet for Control Automation Technology) is a real-time industrial Ethernet technology. Beckhoff Automation developed it and introduced it in 2003, and the **EtherCAT Technology Group (ETG)** now maintains it. It is standardized as IEC 61158 (Type 12) and IEC 61784-2 (communication profile family CPF 12), and it is compatible with IEEE 802.3 Ethernet.

Standard industrial Ethernet protocols treat each device as a network node that receives, interprets and answers its own frame. EtherCAT instead uses **processing on the fly**: the master sends one frame that passes through all slaves in turn. Each slave's hardware extracts the output data addressed to it and inserts its input data while the frame is still moving, with a delay of only a fraction of a microsecond per device. The frame then returns to the master with all inputs filled in.

**Refresher on the terms used here.**

- **Ethernet frame:** destination MAC, source MAC, EtherType, payload and a 4-byte frame check sequence (FCS). EtherCAT frames use EtherType `0x88A4`.
- **Full duplex:** each cable carries traffic in both directions at once, on separate wire pairs.
- **Master / slave:** the master initiates all traffic, and slaves only respond by modifying passing frames.
- **ESC (EtherCAT Slave Controller):** the dedicated hardware (an ASIC or an FPGA core) that every slave must contain, because the on-the-fly processing is done in hardware, not software.

**Key Points**

- One frame serves many devices, so utilization is high (more than 90 % of the wire carries process data for typical networks).
- No switches are needed in the network. Topologies are line, tree, star (through junctions) and ring.
- Slaves need an ESC, but the **master needs only a standard Ethernet port** and software.
- Synchronization uses **Distributed Clocks (DC)**, which align all slave clocks, typically to well below 1 µs [typical value, hardware-dependent].
- Mailbox protocols (CoE, FoE, EoE, SoE, AoE, VoE) carry acyclic data next to the cyclic process data.
- Up to 65535 slaves can be addressed in one network.

### Operating Principle: Processing on the Fly

```mermaid
flowchart LR
    M["Master<br/>standard Ethernet port"] -->|"frame out"| S1["Slave 1<br/>ESC reads outputs, writes inputs"]
    S1 --> S2["Slave 2<br/>ESC"]
    S2 --> S3["Slave 3<br/>ESC at end of line"]
    S3 -->|"open port: ESC loops frame back"| S2b["Slave 2<br/>return path, forward only"]
    S2b --> S1b["Slave 1<br/>return path, forward only"]
    S1b -->|"frame back"| M
```

The sequence of events for one cycle is:

1. The master transmits a frame containing one or more **datagrams** (commands plus data).
2. Each slave's ESC receives the frame on one port, reads and writes the addressed data **while the frame is passing**, and forwards it immediately to the next port.
3. The last slave in a line detects that its next port has no link (an open port) and **loops the frame back automatically**. In the return direction, slaves only forward the frame.
4. The master receives the returned frame. It checks the **working counter (WKC)** of each datagram to confirm that all expected slaves processed it, then uses the returned input data.

Because the physical network is full duplex and the ESC closes the loop at the end of any line or branch, the physical topology can be a line or tree, while the frame always follows a logical ring.

### Physical Layer and Topologies

| Option | Description |
| --- | --- |
| 100BASE-TX | Cat5e copper, up to 100 m between two nodes |
| 100BASE-FX | Fiber, longer distances (on the order of kilometers) |
| E-bus (LVDS) | Beckhoff terminal backplane for modular I/O |
| EtherCAT P | Power and data on one 4-wire cable, with separately switchable 24 V supplies for system/sensors and peripherals/actuators |
| EtherCAT G / G10 | Gigabit and 10-gigabit variants using the same protocol [Unverified: details depend on the current ETG specification, check ETG publications] |

**Topologies**

- **Line:** slaves with two ports are daisy-chained.
- **Tree / star:** junction slaves with three or four ports branch the network. No switch is needed.
- **Ring (cable redundancy):** the master uses two Ethernet ports and the line is closed into a ring, so a single cable break does not interrupt communication to any slave.
- **Hot Connect:** groups of slaves can be detached or attached while the network runs (for example tool changers), and the master reconfigures that group.
- **Master redundancy:** a second master can monitor and take over, depending on the implementation.

### Frame and Datagram Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 270" width="780" height="270" role="img" font-family="Arial, Helvetica, sans-serif">
<title>EtherCAT Frame and Datagram Layout (svg_diagram)</title>
<rect x="0" y="0" width="780" height="270" fill="#ffffff" />
<text x="390" y="20" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">EtherCAT Frame and Datagram Layout (svg_diagram)</text>
<path d="M130,56 L130,50 L660,50 L660,56" fill="none" stroke="#1e3a8a" stroke-width="2" />
<text x="395" y="44" text-anchor="middle" font-size="12" fill="#1e3a8a">EtherCAT PDU (Ethernet payload, EtherType 0x88A4)</text>
<rect x="20" y="60" width="110" height="50" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="75" y="82" text-anchor="middle" font-size="12" fill="#111111">Ethernet Header</text>
<text x="75" y="98" text-anchor="middle" font-size="11" fill="#333333">14 B</text>
<rect x="130" y="60" width="80" height="50" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="170" y="82" text-anchor="middle" font-size="12" fill="#111111">EtherCAT Hdr</text>
<text x="170" y="98" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<rect x="210" y="60" width="120" height="50" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="270" y="82" text-anchor="middle" font-size="12" fill="#111111">Datagram Header</text>
<text x="270" y="98" text-anchor="middle" font-size="11" fill="#333333">10 B</text>
<rect x="330" y="60" width="140" height="50" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="400" y="82" text-anchor="middle" font-size="12" fill="#111111">Data</text>
<text x="400" y="98" text-anchor="middle" font-size="11" fill="#333333">0 to n bytes</text>
<rect x="470" y="60" width="70" height="50" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="505" y="82" text-anchor="middle" font-size="12" fill="#111111">WKC</text>
<text x="505" y="98" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<rect x="540" y="60" width="120" height="50" fill="#dcfce7" stroke="#166534" stroke-width="2" stroke-dasharray="5,3" />
<text x="600" y="82" text-anchor="middle" font-size="12" fill="#111111">Datagram 2 ...</text>
<text x="600" y="98" text-anchor="middle" font-size="11" fill="#333333">optional</text>
<rect x="660" y="60" width="70" height="50" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="695" y="82" text-anchor="middle" font-size="12" fill="#111111">FCS</text>
<text x="695" y="98" text-anchor="middle" font-size="11" fill="#333333">4 B</text>
<text x="20" y="140" font-size="12" font-weight="bold" fill="#166534">Datagram header (10 bytes, zoomed)</text>
<rect x="20" y="150" width="60" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="50" y="170" text-anchor="middle" font-size="12" fill="#111111">Cmd</text>
<text x="50" y="186" text-anchor="middle" font-size="11" fill="#333333">1 B</text>
<rect x="80" y="150" width="60" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="110" y="170" text-anchor="middle" font-size="12" fill="#111111">Idx</text>
<text x="110" y="186" text-anchor="middle" font-size="11" fill="#333333">1 B</text>
<rect x="140" y="150" width="240" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="260" y="170" text-anchor="middle" font-size="12" fill="#111111">Address (ADP + ADO, or 32-bit logical)</text>
<text x="260" y="186" text-anchor="middle" font-size="11" fill="#333333">4 B</text>
<rect x="380" y="150" width="120" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="440" y="170" text-anchor="middle" font-size="12" fill="#111111">Len / Flags</text>
<text x="440" y="186" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<rect x="500" y="150" width="120" height="44" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="560" y="170" text-anchor="middle" font-size="12" fill="#111111">IRQ</text>
<text x="560" y="186" text-anchor="middle" font-size="11" fill="#333333">2 B</text>
<text x="20" y="210" font-size="11" fill="#444444">byte 0</text>
<text x="80" y="210" font-size="11" fill="#444444">1</text>
<text x="140" y="210" font-size="11" fill="#444444">2</text>
<text x="380" y="210" font-size="11" fill="#444444">6</text>
<text x="500" y="210" font-size="11" fill="#444444">8</text>
<text x="390" y="234" text-anchor="middle" font-size="12" fill="#111111">EtherCAT header: 11-bit length, 1 reserved bit, 4-bit type (1 = datagrams, 4 = network variables, 5 = mailbox)</text>
<text x="390" y="252" text-anchor="middle" font-size="12" fill="#111111">Len/Flags: 11-bit length, 3 reserved bits, C (circulating) bit, M (more datagrams follow) bit</text>
</svg>

All multi-byte EtherCAT fields are **little-endian**. A frame shorter than the Ethernet minimum is padded after the datagrams, and the padding is not counted in the EtherCAT header length.

**Field summary**

| Field | Size | Meaning |
| --- | --- | --- |
| EtherCAT header | 2 B | Bits 0–10 length of all datagrams, bit 11 reserved, bits 12–15 type |
| Cmd | 1 B | Command (see the command table) |
| Idx | 1 B | Index chosen by the master to match returned datagrams to requests |
| Address | 4 B | Two 16-bit words (position or node address, plus register offset), or one 32-bit logical address |
| Len / Flags | 2 B | Data length (bits 0–10), C flag (bit 14), M flag (bit 15) |
| IRQ | 2 B | Interrupt/event request bits from slaves |
| Data | n B | Payload (up to 1486 bytes in a standard 1500-byte Ethernet payload) |
| WKC | 2 B | Working counter, incremented by slaves that processed the datagram |

The maximum data length of a single datagram in a standard frame is $1500-2-10-2=1486$ bytes.

### Commands and Addressing

**Datagram commands**

| Code | Name | Addressing | Function |
| --- | --- | --- | --- |
| 0 | NOP | none | No operation |
| 1 | APRD | auto-increment | Read from the slave at a position |
| 2 | APWR | auto-increment | Write to the slave at a position |
| 3 | APRW | auto-increment | Read and write |
| 4 | FPRD | configured | Read from the slave with a configured station address |
| 5 | FPWR | configured | Write to a configured station address |
| 6 | FPRW | configured | Read and write |
| 7 | BRD | broadcast | Read, results ORed across all slaves |
| 8 | BWR | broadcast | Write to all slaves |
| 9 | BRW | broadcast | Read and write |
| 10 | LRD | logical | Read from the logical address space |
| 11 | LWR | logical | Write to the logical address space |
| 12 | LRW | logical | Read and write in the logical address space |
| 13 | ARMW | auto-increment | Read from one slave, write to all following slaves |
| 14 | FRMW | configured | Read from one slave, write to all following slaves |

**Addressing modes**

- **Auto-increment (position) addressing:** the 16-bit address is $0$ minus the slave's position in the line. Every slave increments it as the frame passes, and the slave that sees the value 0 executes the datagram. It is used during startup, before stations have addresses.
- **Fixed (configured station) addressing:** the master assigns each slave a 16-bit station address (register `0x0010`) and then addresses slaves directly.
- **Broadcast:** all slaves process the datagram. Reading register `0x0000` with BRD returns a WKC equal to the number of slaves, which is the standard way to count devices.
- **Logical addressing:** a 32-bit logical address space (4 GB) is used for cyclic process data. Each slave maps part of its memory into it using an FMMU (see below), so one LRW datagram can serve many slaves at once.

**Working counter (WKC).** The WKC starts at 0 in each datagram. Each slave that successfully processes it increments the WKC:

| Operation | Increment |
| --- | --- |
| Read only | +1 |
| Write only | +1 |
| Read and write (LRW) | +3 if both a read and a write succeeded |

The master computes the **expected WKC** from its configuration (for example, two slaves that each both read and write give $2\cdot 3=6$). A mismatch means at least one slave did not process the datagram, which the master treats as a fault.

### EtherCAT Slave Controller (ESC)

The ESC provides the following functions:

- 2 to 4 communication **ports**, with automatic loop-back on ports without a link.
- A 4 KB **register space** at addresses `0x0000`–`0x0FFF`, followed by **process data RAM** (from a few KB up to 60 KB, depending on the ESC).
- **FMMUs**, **SyncManagers** and **Distributed Clock** units, typically 3 to 8 each, depending on the ESC.
- A **Process Data Interface (PDI)** toward the slave's application: SPI, 8/16-bit parallel microcontroller interface, 32 direct digital I/O pins, or an on-chip bus for FPGAs.
- An **EEPROM interface** (SII) for identity and default configuration.

**Selected ESC registers**

| Address | Register |
| --- | --- |
| 0x0000 | Type, revision, build |
| 0x0010 | Configured station address |
| 0x0110 | DL status (link and loop state of the ports) |
| 0x0120 / 0x0130 | AL control / AL status (EtherCAT state machine) |
| 0x0134 | AL status code |
| 0x0300–0x0307 | Invalid-frame and RX-error counters per port |
| 0x0310–0x0313 | Lost-link counters per port |
| 0x0400 / 0x0420 | Watchdog divider / process data watchdog time |
| 0x0500–0x050F | SII (EEPROM) interface |
| 0x0600–0x06FF | FMMU configuration (16 bytes each) |
| 0x0800–0x087F | SyncManager configuration (8 bytes each) |
| 0x0900–0x09FF | Distributed Clock registers |

#### FMMU (Fieldbus Memory Management Unit)

An FMMU maps a range of the **logical address space** onto **physical ESC memory**, with bit granularity. This is what lets one LRW datagram deliver outputs to many slaves and collect inputs from them.

**FMMU register (16 bytes):** logical start address (4), length (2), logical start bit (1), logical stop bit (1), physical start address (2), physical start bit (1), type (1: 1 = read, 2 = write, 3 = read/write), activate (1), reserved (3).

**Example.** A slave maps a 4-byte output area at physical address `0x1100` to logical address `0x00010000`:

```plaintext
00 00 01 00   Logical start address 0x00010000
04 00         Length 4 bytes
00            Logical start bit 0
07            Logical stop bit 7
00 11         Physical start address 0x1100
00            Physical start bit 0
02            Type: write (master writes, slave consumes)
01            Activate
00 00 00      Reserved
```

#### SyncManager

A **SyncManager (SM)** controls access to an area of the ESC memory so that the master and the slave application never read and write the same data at the same time. The ESC makes data available consistently even when the two sides run asynchronously.

| Mode | Used For | Behavior |
| --- | --- | --- |
| 3-buffer mode | Process data | Both sides can access at any time, and the reader always gets the most recent complete data |
| 1-buffer (mailbox) mode | Mailbox | Handshake: the writer fills the buffer, the reader empties it, and only then can it be written again |

**Typical SyncManager assignment**

| SM | Purpose | Control Byte |
| --- | --- | --- |
| SM0 | Mailbox write (master to slave) | `0x26` |
| SM1 | Mailbox read (slave to master) | `0x22` |
| SM2 | Process data outputs (master to slave) | `0x64` |
| SM3 | Process data inputs (slave to master) | `0x20` |

The control byte encodes the operation mode (bits 0–1: 00 = 3-buffer, 10 = mailbox), the direction (bits 2–3), event interrupts to the PDI (bit 5), and watchdog trigger enable (bit 6). For example, `0x64` means 3-buffer mode, written by EtherCAT and read by the application, with PDI interrupt and watchdog trigger enabled.

**Watchdog.** The SM watchdog stops outputs if the master stops sending process data. The timeout is:

$$T_{wd}=N_{wd}\cdot(div+2)\cdot 40\ \text{ns}$$

With the defaults $div=2498$ and $N_{wd}=1000$, this gives $T_{wd}=1000\cdot 2500\cdot 40\ \text{ns}=100\ \text{ms}$.

**Worked example: cyclic LRW.** Slave 1 has outputs (SM2) at physical `0x1100`, 4 bytes, mapped by an FMMU to logical `0x00010000`, and inputs (SM3) at `0x1400`, 4 bytes, mapped by a second FMMU to logical `0x00010004`. The master sends one LRW datagram to logical address `0x00010000` with 8 data bytes:

```plaintext
0C             Cmd = LRW
01             Idx
00 00 01 00    Logical address 0x00010000
08 00          Length 8, no more datagrams
00 00          IRQ
xx xx xx xx    Output data for slave 1 (written to physical 0x1100)
00 00 00 00    Input area (slave 1 inserts its inputs from physical 0x1400)
00 00          WKC (becomes 3 for one slave that read and wrote)
```

### EtherCAT State Machine (ESM)

Every slave follows a standard state machine, set through the AL control register (`0x0120`) and reported in AL status (`0x0130`):

| State | Code | Description |
| --- | --- | --- |
| Init | 0x01 | No mailbox or process data communication, master configures basic registers |
| Pre-Operational | 0x02 | Mailbox communication works (acyclic configuration), no process data |
| Bootstrap | 0x03 | Optional, for firmware download (FoE) |
| Safe-Operational | 0x04 | Inputs are delivered, outputs stay in a safe state |
| Operational | 0x08 | Inputs and outputs are fully active |

An error indication bit (`0x10`) is added to the status when a slave refuses or loses a state.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp : IP (mailbox SyncManagers configured)
    PreOp --> SafeOp : PS (process data SM, FMMU, PDO mapping, DC set up)
    SafeOp --> Op : SO (outputs enabled)
    Op --> SafeOp : OS
    SafeOp --> PreOp : SP
    PreOp --> Init : PI
    SafeOp --> Init : SI
    Op --> Init : OI
    Op --> PreOp : OP
    Init --> Boot : IB (firmware update)
    Boot --> Init : BI
```

**Typical master startup sequence**

1. Count slaves with BRD to register `0x0000` and check that the WKC matches the configured number of slaves.
2. Set all slaves to **Init**, reset registers, and assign configured station addresses with APWR to `0x0010`.
3. Read each slave's identity (vendor ID, product code, revision) from its SII EEPROM and compare it with the network configuration.
4. Configure the mailbox SyncManagers (SM0, SM1) and request **Pre-Operational**.
5. Over the mailbox (CoE), apply startup parameters (SDOs) and the PDO mapping.
6. Configure the process data SyncManagers (SM2, SM3) and FMMUs, set up Distributed Clocks, and request **Safe-Operational**.
7. Start sending cyclic process data frames (inputs become valid, outputs are in safe state), and then request **Operational**.

### Mailbox Protocols

The mailbox uses SM0 and SM1 and carries acyclic communication in a 6-byte-header message: length (2), address (2), channel and priority (1), and type with a 3-bit counter (1). The mailbox protocol types are:

| Protocol | Type Code | Description |
| --- | --- | --- |
| CoE (CANopen over EtherCAT) | 3 | CANopen object dictionary access (SDO) and PDO transmission, device profiles such as CiA 402 for drives |
| FoE (File access over EtherCAT) | 4 | Simple file transfer for firmware download and configuration files |
| EoE (Ethernet over EtherCAT) | 2 | Tunnels standard Ethernet frames (such as TCP/IP) through EtherCAT, for example to reach a slave's web server |
| SoE (Servo drive profile over EtherCAT) | 5 | Servo drive profile access, IEC 61800-7-204 |
| AoE (ADS over EtherCAT) | 1 | Beckhoff ADS messaging |
| VoE (Vendor specific over EtherCAT) | 15 | Vendor-defined protocols |

#### CoE: Object Dictionary, SDO and PDO

CoE reuses the CANopen **object dictionary**: a table of objects addressed by a 16-bit index and an 8-bit subindex.

- **SDO (Service Data Object):** acyclic read/write of dictionary entries through the mailbox. It is used for configuration and diagnostics.
- **PDO (Process Data Object):** cyclic data in the process image. Which dictionary objects are in the PDOs is defined by **PDO mapping**.

| Index Range | Meaning |
| --- | --- |
| 0x1000 | Device type |
| 0x1018 | Identity (1: vendor ID, 2: product code, 3: revision, 4: serial number) |
| 0x1600–0x17FF | RxPDO mapping (outputs, master to slave) |
| 0x1A00–0x1BFF | TxPDO mapping (inputs, slave to master) |
| 0x1C12 / 0x1C13 | PDO assignment for SM2 (outputs) / SM3 (inputs) |
| 0x6000–0x9FFF | Device-profile objects (for example CiA 402 drive objects) |

A mapping entry is a 32-bit value: index (16 bits), subindex (8 bits) and bit length (8 bits). For a CiA 402 drive:

```plaintext
0x1600:0 = 2           RxPDO has 2 entries
0x1600:1 = 0x60400010  Controlword (0x6040:0), 16 bits
0x1600:2 = 0x607A0020  Target position (0x607A:0), 32 bits
0x1A00:0 = 2           TxPDO has 2 entries
0x1A00:1 = 0x60410010  Statusword (0x6041:0), 16 bits
0x1A00:2 = 0x60640020  Position actual value (0x6064:0), 32 bits
0x1C12:0 = 1, 0x1C12:1 = 0x1600   SM2 uses RxPDO 0x1600
0x1C13:0 = 1, 0x1C13:1 = 0x1A00   SM3 uses TxPDO 0x1A00
```

This gives a 6-byte output image and a 6-byte input image for the axis.

**Byte-level SDO upload example:** reading the vendor ID (`0x1018:1`).

```plaintext
Request (written by the master into SM0):
0A 00          Mailbox length = 10
00 00          Address (master)
00             Channel 0, priority 0
13             Type 3 (CoE), counter 1
00 20          CoE header: service 2 (SDO Request)
40             SDO command: initiate upload request
18 10          Index 0x1018
01             Subindex 1
00 00 00 00    Unused data bytes

Response (read from SM1):
0A 00 00 00 00 23    Mailbox header (type 3, counter 2)
00 30                CoE header: service 3 (SDO Response)
43                   Expedited upload response, 4 data bytes
18 10 01             Index and subindex
02 00 00 00          Vendor ID 0x00000002
```

### Distributed Clocks (DC)

**Distributed Clocks** give all slaves a common time base, so that outputs are applied, and inputs are sampled, at the same instant across the network regardless of their position.

- Each DC-capable ESC has a local clock with 1 ns resolution (32 or 64 bit). The **system time** counts nanoseconds from 1 January 2000.
- The first DC-capable slave in the network acts as the **reference clock**.
- The ESC latches the **receive time** of a frame on each port in registers starting at `0x0900`.

**The synchronization procedure has three parts:**

1. **Propagation delay measurement.** The master sends a broadcast write (BWR) to `0x0900` so that every ESC latches the receive time of the frame on each of its ports. By reading the latched times of forward and return passes, the master calculates the delay between neighboring slaves in a line:

$$d_{parent\to child}=\frac{\Delta t_{parent}-\Delta t_{child}}{2}$$

Here $\Delta t$ is the time between the frame's arrival at a node's first port and its arrival back on the port toward the downstream branch, and for the last node it is its internal loop-back delay. The master writes the accumulated delay to each slave's system time delay register (`0x0928`).

2. **Offset compensation.** The master reads each slave's local time, computes the difference to the reference clock, and writes it to the system time offset register (`0x0920`).

3. **Drift compensation.** In every cycle (or every few cycles), the master sends an ARMW or FRMW datagram that reads the reference clock's system time (`0x0910`) and writes it to all following slaves. Each ESC adjusts its clock rate to follow the reference.

**SYNC signals.** DC slaves can generate **Sync0** and **Sync1** pulses from the common time base, based on a cycle time (register `0x09A0`) and a start time. This produces aligned output updates or input sampling, and a **latch** input can time-stamp external events with nanosecond resolution.

**Process data update modes**

| Mode | Trigger |
| --- | --- |
| Free Run | The slave's own local timer, not related to the master cycle |
| SM-synchronous | The SM2 event, when new output data arrives |
| DC-synchronous | The Sync0 event from the common time base |

In a typical network, the synchronization jitter between slaves is below 100 ns [typical value, depends on ESC hardware and network size].

### Performance and Timing

**Frame time.** The time to transmit a frame of $L_{wire}$ bytes (including preamble and inter-frame gap) at rate $R$ is:

$$T_{frame}=\frac{8\cdot L_{wire}}{R}$$

**Minimum cycle time.** For a line of $N$ slaves, with a forwarding delay $t_{fwd}$ per slave and pass, the frame travels through each slave twice (out and back). The completed frame is available at the master after approximately:

$$T_{cycle,min}\approx T_{frame}+2N\cdot t_{fwd}+2\cdot L_{cable}\cdot 5\ \text{ns/m}+T_{master}$$

Here $T_{master}$ is the master's own processing and driver delay.

**Example.** 100 slaves, each with 4 bytes of outputs and 4 bytes of inputs, served by a single LRW datagram of $100\cdot(4+4)=800$ data bytes at 100 Mbit/s:

- Wire size: $8$ (preamble) $+14$ (Ethernet header) $+2+10+800+2$ (EtherCAT header, datagram header, data, WKC) $+4$ (FCS) $+12$ (gap) $=852$ bytes.
- Frame time: $T_{frame}=\frac{8\cdot 852}{100\times10^{6}}\approx 68.2\ \mu s$.
- With $t_{fwd}=0.5\ \mu s$: $2N\cdot t_{fwd}=100\ \mu s$.
- So $T_{cycle,min}\approx 168\ \mu s$ plus the master's overhead [typical values, depend on the PHY and ESC].
- Process data efficiency: $\frac{800}{852}\approx 93.9\ \%$.

At a 250 µs cycle, the link utilization is $68.2/250\approx 27\ \%$. For comparison, a frame carrying a single small datagram is padded to the minimum size and costs $84\cdot 8/10^{8}=6.72\ \mu s$ on the wire.

The master needs a **real-time capable operating system** and a deterministic way to send frames at exact intervals, because jitter in when the master sends frames directly affects when outputs are applied, unless DC synchronization compensates for it.

### Device Description: ESI, ENI and SII

| File | Purpose |
| --- | --- |
| **ESI** (EtherCAT Slave Information) | XML file from the device vendor describing the device: identity, SyncManagers, PDOs, mailbox protocols, DC modes |
| **ENI** (EtherCAT Network Information) | XML file describing the whole network configuration (slaves, order, PDO mapping, startup commands), produced by a configuration tool and read by the master |
| **SII** | The slave's EEPROM, holding identity, mailbox configuration and default SyncManager configuration, readable through registers `0x0500`+ |

The excerpt below is abbreviated and illustrative:

```xml
<EtherCATInfo Version="1.2">
  <Vendor>
    <Id>#x00001234</Id>
    <Name>Example Corp</Name>
  </Vendor>
  <Descriptions>
    <Devices>
      <Device>
        <Type ProductCode="#x00000100" RevisionNo="#x00010000">EX-IO-8</Type>
        <Name>Example 8-channel digital I/O</Name>
        <Sm StartAddress="#x1000" ControlByte="#x26" Enable="1">MBoxOut</Sm>
        <Sm StartAddress="#x1080" ControlByte="#x22" Enable="1">MBoxIn</Sm>
        <Sm StartAddress="#x1100" ControlByte="#x64" Enable="1">Outputs</Sm>
        <Sm StartAddress="#x1400" ControlByte="#x20" Enable="1">Inputs</Sm>
        <RxPdo Sm="2" Fixed="1" Mandatory="1"> ... </RxPdo>
        <TxPdo Sm="3" Fixed="1" Mandatory="1"> ... </TxPdo>
        <Dc> ... </Dc>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

### Implementation Examples

#### Raw-Socket Python: Counting Slaves with BRD

This script sends a broadcast read to register `0x0000` and reads the returned working counter, which equals the number of slaves. It needs root privileges (or `CAP_NET_RAW`) on Linux, and no other EtherCAT master should be using the interface at the same time.

```python
import socket
import struct

IFACE = "eth0"
ETHERTYPE = 0x88A4
CMD_BRD = 7

s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(ETHERTYPE))
s.bind((IFACE, 0))
src_mac = s.getsockname()[4]

# Datagram: Cmd, Idx, ADP, ADO, Len/Flags, IRQ, 1 data byte, WKC
datagram = struct.pack("<BBHHHH", CMD_BRD, 0, 0x0000, 0x0000, 1, 0) + b"\x00" + struct.pack("<H", 0)
ecat_hdr = struct.pack("<H", len(datagram) | (0x1 << 12))        # 11-bit length, type 1 (datagrams)
frame = b"\xff" * 6 + src_mac + struct.pack(">H", ETHERTYPE) + ecat_hdr + datagram
s.send(frame.ljust(60, b"\x00"))                                  # pad to the Ethernet minimum

s.settimeout(1.0)
try:
    while True:
        pkt, meta = s.recvfrom(1600)
        if meta[2] == 4:                       # PACKET_OUTGOING: our own transmitted frame
            continue
        hdr, = struct.unpack_from("<H", pkt, 14)
        length, ftype = hdr & 0x7FF, hdr >> 12
        if ftype != 1:
            continue
        dg = pkt[16:16 + length]
        wkc, = struct.unpack_from("<H", dg, len(dg) - 2)
        print("Slaves detected (working counter):", wkc)
        break
except socket.timeout:
    print("No reply: check cabling, link state, or other masters on the interface")
```

**Output**

```plaintext
Slaves detected (working counter): 5
```

The transmitted frame is:

```plaintext
ff ff ff ff ff ff  <src MAC>  88 a4     Ethernet header
0d 10                                   EtherCAT header: length 13, type 1
07 00 00 00 00 00 01 00 00 00           BRD, Idx 0, ADP 0, ADO 0x0000, length 1, IRQ 0
00                                      Data byte
00 00                                   WKC (each slave adds 1)
```

#### Python with pysoem (SOEM wrapper)

For a full master (state machine, PDO mapping, process data), open-source masters such as **SOEM** (Simple Open EtherCAT Master) and the IgH EtherCAT Master for Linux exist, and `pysoem` wraps SOEM for Python. API details vary by version.

```python
import time
import pysoem

IFACE = "eth0"
master = pysoem.Master()
master.open(IFACE)

try:
    if master.config_init() <= 0:
        raise SystemExit("no slaves found")
    for i, slave in enumerate(master.slaves):
        print(i, hex(slave.man), hex(slave.id), slave.name)

    master.config_map()                                            # build the process image
    if master.state_check(pysoem.SAFEOP_STATE, 50_000) != pysoem.SAFEOP_STATE:
        raise SystemExit("not all slaves reached Safe-Operational")

    master.state = pysoem.OP_STATE
    master.write_state()
    master.state_check(pysoem.OP_STATE, 50_000)

    for _ in range(1000):                                          # demo cycle, not real-time
        master.send_processdata()
        wkc = master.receive_processdata(2000)                     # timeout in microseconds
        if wkc != master.expected_wkc:
            print("working counter mismatch:", wkc, "expected", master.expected_wkc)
        time.sleep(0.001)

    vendor = int.from_bytes(master.slaves[0].sdo_read(0x1018, 1), "little")   # CoE SDO read
    print("vendor id of slave 0:", hex(vendor))
finally:
    master.state = pysoem.INIT_STATE
    master.write_state()
    master.close()
```

**Output**

```plaintext
0 0x2 0x1234 EX-DIO-8
1 0x2 0x5678 EX-AI-4
vendor id of slave 0: 0x2
```

A Python loop with `time.sleep` is only suitable for experiments. Production masters run the cyclic task on a real-time OS (for example Linux with the PREEMPT_RT patch or a dedicated RTOS), use a driver that can transmit at exact intervals, and synchronize the cycle start to the DC reference clock.

### Functional Safety: FSoE

**Fail Safe over EtherCAT (FSoE)** transmits safety-related data inside the standard process data using the **black channel principle**: the EtherCAT network, master and slave communication stack are not trusted. FSoE is defined in IEC 61784-3-12 and supports applications up to SIL 3 (IEC 61508).

An FSoE master and an FSoE slave exchange safety frames embedded in PDOs. Each frame carries a command, the safe data, CRCs and a connection ID. The safety layer detects corrupted, lost, repeated, inserted, misordered, delayed or misaddressed messages through CRCs, sequence information that is part of the CRC calculation, a unique connection ID and a **watchdog timeout** per connection. If any check fails, the slave and master go to the safe state.

### Security Considerations

Standard EtherCAT has **no authentication or encryption**. Frames are Layer 2 and cannot cross routers, which limits remote attacks, but anyone who can inject frames into the network can control slaves.

- **Rogue master or frame injection:** unauthenticated APWR/FPWR/BWR writes can reconfigure slaves, change station addresses, alter state machines or modify process data.
- **EEPROM (SII) access:** writing identity or default configuration can disrupt or hijack a device [device-dependent protection].
- **Firmware update (FoE):** unauthenticated firmware download is possible unless the vendor adds signature checking.
- **EoE tunnels:** Ethernet frames tunneled through EtherCAT can bridge an IT network into the control network if gateways are misconfigured.
- **Denial of service:** extra frames or link manipulation disturb cycle timing.

**Mitigations**

1. **Physical and network isolation:** run the EtherCAT segment on a dedicated NIC, do not bridge it to the office network, and protect cabinets and cable access.
2. **Control the master's gateways:** restrict mailbox gateways, EoE and any remote engineering access on the master.
3. **Secure firmware update processes:** use signed firmware where devices support it and restrict FoE access.
4. **Monitoring:** use an EtherCAT-aware tap or the master's diagnostics to watch for unknown frames, topology changes and WKC anomalies.
5. **Follow ETG guidance:** the ETG publishes security guidelines for EtherCAT [verify the current document numbers on the ETG website].
6. **Use IT-level security at the master:** the master is usually an ordinary computer or PLC, so harden its operating system, network services and engineering interfaces.

### Integration with Industry 4.0 and CPS

- **Motion and robotics:** EtherCAT is widely used for CNC, robotics, packaging and semiconductor machinery, where tight, synchronized, short cycles matter. Standard profiles (CiA 402 for drives, and the ETG modular device profile) make devices from different vendors interchangeable.
- **Vertical integration:** the EtherCAT master sits in the machine controller or an edge device, which exposes process data and diagnostics to OPC UA, MQTT or databases. Machine data does not travel on the EtherCAT network itself.
- **Time-stamped data:** DC time stamps give sensors a common nanosecond time base, which makes data fusion and event sequencing across a machine accurate.
- **Controller-to-controller communication:** the **EtherCAT Automation Protocol (EAP)** and EtherCAT frames encapsulated in UDP (port 0x88A4, decimal 34980) support communication between controllers over standard IP networks.
- **Convergence:** EtherCAT G and the combination of EtherCAT with TSN-based backbones are in development [Unverified: status evolves, check ETG publications].
- **Condition monitoring:** the ESC counters (RX errors, lost links) and CoE diagnostics provide network and device health data for predictive maintenance.

### Comparison with Related Protocols

| Property | EtherCAT | PROFINET IRT | EtherNet/IP | Modbus TCP |
| --- | --- | --- | --- | --- |
| Medium access | Master-driven summation frame, processing on the fly | Time-scheduled phases through switches | Producer/consumer through switches | Polled request/response over TCP |
| Slave hardware | ESC required | ASIC support for IRT | Standard MAC (extra hardware for CIP Sync) | Standard TCP/IP stack |
| Network infrastructure | No switches, line/tree/ring | Integrated switches in devices | Standard switches (managed) | Standard switches |
| Time synchronization | Distributed Clocks, typically below 100 ns | PTCP, typically below 1 µs | CIP Sync (IEEE 1588) | None |
| Cycle time | Tens of µs for small networks [device-dependent] | Down to tens of µs (specification) | About 1 ms and above | Not real-time |
| Redundancy | Cable redundancy (ring), master redundancy | MRP, MRPD | DLR, PRP/HSR | None built in |
| Safety | FSoE | PROFIsafe | CIP Safety | None |

### Troubleshooting

**AL status codes (register 0x0134), selection**

| Code | Meaning |
| --- | --- |
| 0x0000 | No error |
| 0x0011 | Invalid requested state change |
| 0x0012 | Unknown requested state |
| 0x0016 | Invalid mailbox configuration in Pre-Operational |
| 0x0017 | Invalid SyncManager configuration |
| 0x001A | Synchronization error |
| 0x001B | SyncManager watchdog |
| 0x001D | Invalid output configuration |
| 0x001E | Invalid input configuration |
| 0x0024 | Invalid input mapping |
| 0x0025 | Invalid output mapping |

**Symptoms and checks**

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Fewer slaves than expected | Cable, connector or power problem, port without link | BRD working counter, DL status (`0x0110`), link LEDs |
| WKC mismatch in cyclic data | A slave dropped out, or wrong expected WKC in the configuration | Compare WKC per datagram, slave states |
| Slave stuck in Pre-Op or Safe-Op | Wrong PDO mapping, ESI revision mismatch, sync configuration | AL status code, ESI file version, startup SDOs |
| Sporadic frame loss | EMC, defective cable, bad connector | RX error counters (`0x0300`–`0x0307`), lost-link counters (`0x0310`–`0x0313`) |
| Outputs drop out (SM watchdog) | Cycle time too long or jitter, master load | Watchdog settings, master timing, CPU load |
| DC synchronization errors | Wrong DC configuration, missing drift compensation, unsuitable cycle time | DC registers, Sync0 cycle and start time, reference clock |
| Slave works only after restart | Station address or SII EEPROM issue | Compare SII content with the ESI file |
| Topology unexpected | Cables swapped, port order different from the ENI | Compare scanned network to the ENI |

Wireshark can dissect EtherCAT with the display filter `ecat`, and a tap or mirror port placed near the master shows the cyclic frames. A mirror port on a switch is not possible inside the network, because there are no switches, so use a dedicated tap.

### Design Best Practices

- **Use one cyclic frame per cycle where possible,** with all process data in one or few datagrams, to maximize efficiency.
- **Keep the cycle time realistic:** make it longer than $T_{cycle,min}$ plus the master's processing time and jitter margin, and verify the master's timing on the target hardware.
- **Use DC synchronization** when outputs or inputs must be aligned across nodes, and use the reference clock as the first DC-capable slave near the master.
- **Plan for redundancy:** use ring topology with a dual-port master where cable breaks must be tolerated, and use Hot Connect groups where devices change at run time.
- **Configure watchdogs deliberately:** set SM watchdog times to match the cycle time so a stopped master brings outputs to a safe state quickly.
- **Control configuration files:** keep the ESI files, ENI files and firmware versions under version control and match them to the installed hardware.
- **Check the working counter every cycle** and react to errors, because it is the main indicator that every slave processed the frame.
- **Use cabling and connectors rated for industrial use,** and monitor the ESC error counters to catch degrading links before they cause faults.
- **Use FSoE for safety functions** and never rely on standard process data for them.

**Conclusion**

EtherCAT achieves high efficiency and low latency by turning the network into a distributed shift register: one frame is processed on the fly by dedicated slave hardware, with logical addressing through FMMUs, consistent data exchange through SyncManagers, nanosecond-level time alignment through Distributed Clocks, and acyclic access through mailbox protocols such as CoE. In CPS and Industry 4.0 designs, EtherCAT is the field-level network of choice for synchronized motion and fast I/O, and edge gateways or controllers bridge its data to OPC UA, MQTT and analytics systems.

**Related Topics**

- CANopen object dictionary and the CiA 402 drive profile
- Distributed Clocks versus IEEE 1588 PTP and TSN time synchronization
- EtherCAT master implementation (SOEM, IgH EtherCAT Master, real-time Linux)
- Fail Safe over EtherCAT (FSoE) and IEC 61784-3
- EtherCAT Automation Protocol (EAP) and controller-to-controller communication
- EtherCAT P, E-bus and EtherCAT G physical layers
- ESI and ENI file authoring and configuration tools
- Cable redundancy and Hot Connect design
- Industrial Ethernet comparison: PROFINET IRT, EtherNet/IP, POWERLINK, SERCOS III
- Industrial network security with IEC 62443 zones and conduits