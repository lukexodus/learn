## EtherCAT Architecture and Distributed Clocks


### 1. Overview

**EtherCAT** (Ethernet for Control Automation Technology) is a real-time industrial Ethernet technology originated by Beckhoff Automation and maintained by the **EtherCAT Technology Group (ETG)**. It is standardized as **IEC 61158 Type 12** and **IEC 61784-2 Communication Profile Family 12**. EtherCAT is widely used for servo drive networks, robot axis control, remote I/O, and vision/sensor synchronization because it combines short cycle times, very high bandwidth efficiency, and a built-in nanosecond-class time synchronization mechanism called **Distributed Clocks (DC)**.

The architectural idea is that EtherCAT does not deliver one Ethernet frame per device. A single **summation frame** is sent by the master and passes through all slaves in turn. Each slave's hardware reads its input data from, and inserts its output data into, the frame **while the frame is passing through** (*processing on the fly*). The last slave in the chain returns the frame, and the master receives it after the full round trip.

**Key Points**

- EtherCAT is a **single-master, multi-slave** protocol. Only the master originates frames, and slaves only modify and forward them.
- Slaves use dedicated hardware, the **EtherCAT Slave Controller (ESC)**, so processing delay per device is small and deterministic. It is typically hundreds of nanoseconds [vendor-reported; depends on ESC and PHY].
- Frames use standard Ethernet framing with EtherType **`0x88A4`**, so the master can run on any standard Ethernet MAC. No special master hardware is required.
- The physical topology can be a line, tree, or star-like branch structure, but the **logical topology is always a ring**: outbound pass followed by return pass.
- **Distributed Clocks** give every DC-capable slave a common 64-bit nanosecond time base (32-bit in some ESCs). This lets all slaves sample inputs and apply outputs at the same instant, independent of master jitter and network position.
- Determinism comes from the topology and hardware forwarding, not from scheduling or priority queues.
- The master must still deliver its frame early enough that the data reaches every slave before the synchronized event fires.

### 2. Operating Principle

#### 2.1 Processing on the Fly

When a frame enters an ESC, the ESC does the following without store-and-forward buffering of the whole frame:

1. Receives bits from the PHY and forwards them to the next port almost immediately.
2. Parses the EtherCAT datagram headers as they stream by.
3. If the datagram's address matches the slave (by position, configured station address, broadcast, or logical address through an FMMU), it **copies data out of the frame** (outputs for the slave) and/or **inserts data into the frame** (inputs from the slave).
4. Updates the datagram's **Working Counter (WKC)** and the Ethernet frame check sequence (FCS), in the transmitted stream.

The delay per ESC is therefore a small, fixed forwarding delay (receive PHY + ESC logic + transmit PHY), not a function of frame length. Frame serialization time is paid only once, at the master, and not once per hop.

#### 2.2 Logical Ring and Frame Path

Each ESC has two to four ports. In a pure line topology, the frame travels downstream through every slave. The last slave has no link on its second port, so the ESC **auto-closes** that port and loops the frame back internally. The frame then travels upstream through every slave again (without changes by default) and arrives at the master. Because Ethernet links are full duplex, outbound and return traffic use separate wire pairs.

In a branching topology, a slave with more than two ports forwards the frame into each branch in a fixed order, collects it again from the branch, and finally forwards it back upstream. For ESCs with four ports, the processing order is port 0 → 3 → 1 → 2 → 0 (consult the ESC datasheet for the exact order of your device). The logical result is still a ring that visits every device.

EtherCAT Processing on the Fly and Frame Structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>EtherCAT Processing on the Fly and Frame Structure (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">EtherCAT Processing on the Fly and Frame Structure (svg_diagram)</text>
<rect x="20" y="60" width="100" height="90" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="70" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Master</text>
<text x="70" y="114" text-anchor="middle" fill="#111111">Standard NIC</text>
<rect x="170" y="60" width="100" height="90" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="220" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Slave 1</text>
<text x="220" y="114" text-anchor="middle" fill="#111111">ESC: RX to TX</text>
<rect x="320" y="60" width="100" height="90" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="370" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Slave 2</text>
<text x="370" y="114" text-anchor="middle" fill="#111111">ESC: RX to TX</text>
<rect x="470" y="60" width="100" height="90" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="520" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Slave 3</text>
<text x="520" y="114" text-anchor="middle" fill="#111111">ESC: RX to TX</text>
<rect x="620" y="60" width="100" height="90" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="670" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Slave N</text>
<text x="670" y="114" text-anchor="middle" fill="#111111">Port closed</text>
<line x1="120" y1="90" x2="168" y2="90" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#arrB)" />
<line x1="270" y1="90" x2="318" y2="90" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#arrB)" />
<line x1="420" y1="90" x2="468" y2="90" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#arrB)" />
<line x1="570" y1="90" x2="618" y2="90" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#arrB)" />
<line x1="168" y1="125" x2="122" y2="125" stroke="#b45309" stroke-width="2.5" marker-end="url(#arrA)" />
<line x1="318" y1="125" x2="272" y2="125" stroke="#b45309" stroke-width="2.5" marker-end="url(#arrA)" />
<line x1="468" y1="125" x2="422" y2="125" stroke="#b45309" stroke-width="2.5" marker-end="url(#arrA)" />
<line x1="618" y1="125" x2="572" y2="125" stroke="#b45309" stroke-width="2.5" marker-end="url(#arrA)" />
<path d="M720,90 H742 Q762,90 762,107 Q762,125 742,125 H722" fill="none" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#arrA)" />
<text x="20" y="176" fill="#1d4ed8" font-weight="bold">Blue: outbound pass (slaves read outputs, write inputs, WKC incremented)</text>
<text x="20" y="193" fill="#b45309" font-weight="bold">Amber: return pass (forwarded, optionally also processed); last slave loops the frame back</text>
<text x="390" y="218" text-anchor="middle" font-weight="bold" fill="#111111">Frame layout (one datagram shown)</text>
<rect x="105" y="226" width="80" height="40" fill="#dbeafe" stroke="#1d4ed8" />
<text x="145" y="243" text-anchor="middle" fill="#111111">Eth header</text>
<text x="145" y="258" text-anchor="middle" fill="#111111">14 B</text>
<rect x="185" y="226" width="60" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="215" y="243" text-anchor="middle" fill="#111111">ECAT hdr</text>
<text x="215" y="258" text-anchor="middle" fill="#111111">2 B</text>
<rect x="245" y="226" width="110" height="40" fill="#fef3c7" stroke="#b45309" />
<text x="300" y="243" text-anchor="middle" fill="#111111">Datagram header</text>
<text x="300" y="258" text-anchor="middle" fill="#111111">10 B</text>
<rect x="355" y="226" width="200" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="455" y="243" text-anchor="middle" fill="#111111">Data (process data / registers)</text>
<text x="455" y="258" text-anchor="middle" fill="#111111">n B</text>
<rect x="555" y="226" width="60" height="40" fill="#fef3c7" stroke="#b45309" />
<text x="585" y="243" text-anchor="middle" fill="#111111">WKC</text>
<text x="585" y="258" text-anchor="middle" fill="#111111">2 B</text>
<rect x="615" y="226" width="60" height="40" fill="#dbeafe" stroke="#1d4ed8" />
<text x="645" y="243" text-anchor="middle" fill="#111111">FCS</text>
<text x="645" y="258" text-anchor="middle" fill="#111111">4 B</text>
<text x="105" y="292" fill="#111111">EtherType 0x88A4. Datagram header: Cmd, Idx, Address (32 bit), Len/flags, IRQ.</text>
<text x="105" y="309" fill="#111111">Frames are padded so the Ethernet payload is at least 46 bytes.</text>
</svg>

#### 2.3 Comparison with Other Industrial Ethernet Approaches

| Aspect | EtherCAT | PROFINET IRT | EtherNet/IP with CIP Sync |
| --- | --- | --- | --- |
| Refresher | Summation frame passing all slaves | Scheduled isochronous real-time channel of PROFINET using planned time slots in IRT-capable switches | CIP over standard switched Ethernet (UDP/TCP/IP) with IEEE 1588 PTP time sync |
| Frames per cycle | One (or a few) shared by all slaves | One frame per device/IO relationship | One packet per connection |
| Slave hardware | ESC required (ASIC/FPGA/MCU with integrated ESC) | IRT-capable ASIC | Standard Ethernet MAC/switch (PTP support for sync) |
| Switches | None (ESC acts as 2 to 4 port switch) | Integrated switch in devices | Standard managed switches |
| Time sync mechanism | Distributed Clocks (hardware time stamps in the frame path, drift compensation by master) | PTCP (Precision Transparent Clock Protocol) | IEEE 1588 PTP |
| Bandwidth efficiency | Very high (payload of many slaves share headers) | Moderate | Lower for small payloads |

The table shows typical architectural differences. Achievable performance depends on the specific products and configuration.

### 3. Frame and Datagram Format

#### 3.1 Ethernet and EtherCAT Header

| Field | Size | Notes |
| --- | --- | --- |
| Destination MAC | 6 B | Often broadcast `ff:ff:ff:ff:ff:ff`; slaves ignore MAC addresses |
| Source MAC | 6 B | Master NIC MAC (or any value) |
| EtherType | 2 B | `0x88A4` (big-endian on the wire) |
| EtherCAT header | 2 B | Little-endian: bits 0..10 = length of the datagram area, bit 11 reserved, bits 12..15 = type |
| Datagrams | variable | One or more |
| Padding | variable | To reach the minimum 46-byte Ethernet payload |
| FCS | 4 B | Recomputed by ESCs when data is modified |

EtherCAT header **type** values: `1` = EtherCAT commands (the ordinary case), `4` = network variables, `5` = mailbox gateway. Frames can optionally be encapsulated in **UDP (port 34980 = 0x88A4)** so that they can cross IP routers. This is used for master-to-master or engineering access, not for deterministic cyclic traffic.

#### 3.2 Datagram Structure

| Field | Size | Description |
| --- | --- | --- |
| Cmd | 1 B | Command type (see table below) |
| Idx | 1 B | Index chosen by the master to match a returned datagram to its request |
| Address | 4 B | Two 16-bit parts (ADP + ADO) or a single 32-bit logical address |
| Len | 11 bits | Data length |
| Reserved | 3 bits |  |
| C | 1 bit | Circulating frame flag (set when a frame has been looped by the ring-closing logic) |
| M | 1 bit | More datagrams follow in this frame |
| IRQ | 2 B | Event information from slaves |
| Data | Len B | Payload |
| WKC | 2 B | Working counter, modified by slaves |

The maximum data of a single datagram in a standard 1500-byte Ethernet payload is $1500 - 2 - 10 - 2 = 1486$ bytes.

#### 3.3 Commands

| Code | Mnemonic | Addressing | Operation |
| --- | --- | --- | --- |
| 0 | NOP | none | No operation |
| 1 | APRD | Auto-increment (position) | Read |
| 2 | APWR | Auto-increment | Write |
| 3 | APRW | Auto-increment | Read and write |
| 4 | FPRD | Configured station address | Read |
| 5 | FPWR | Configured station address | Write |
| 6 | FPRW | Configured station address | Read and write |
| 7 | BRD | Broadcast | Read (OR of all slaves' data) |
| 8 | BWR | Broadcast | Write |
| 9 | BRW | Broadcast | Read and write |
| 10 | LRD | Logical | Read via FMMU |
| 11 | LWR | Logical | Write via FMMU |
| 12 | LRW | Logical | Read and write via FMMU |
| 13 | ARMW | Auto-increment | Read by addressed slave, write by all others |
| 14 | FRMW | Configured station address | Read by addressed slave, write by all others |

#### 3.4 Addressing Modes

- **Auto-increment (position) addressing:** the ADP field is the negated position of the slave in the ring (0 addresses the first slave, `0xFFFF` the second, and so on). Each ESC increments ADP as the datagram passes, and the slave that sees ADP = 0 is addressed. Used during bus scan, before station addresses exist.
- **Fixed (configured station) addressing:** ADP holds a 16-bit station address assigned by the master during startup (register `0x0010`) or an alias address from the device EEPROM. Used for mailbox and register access.
- **Broadcast addressing:** all slaves respond. ADO selects the register. Used for state changes, status polling, and DC time stamp latching.
- **Logical addressing:** a 32-bit address in a 4 GB logical address space. Each slave's **FMMU** maps parts of this space (down to single bits) to physical memory. Cyclic process data uses this mode, and many slaves are served by one datagram.

#### 3.5 Working Counter

The **Working Counter (WKC)** is incremented by an ESC when it successfully processes a datagram:

| Operation | Increment per addressing slave |
| --- | --- |
| Read only (e.g., LRD, FPRD, BRD) | +1 |
| Write only (e.g., LWR, FPWR, BWR) | +1 |
| Read and write (LRW) | +1 if read succeeded, +2 if write succeeded, +3 if both |

The master computes an **expected WKC** from its configuration. For an LRW covering $n_{in}$ slaves with inputs and $n_{out}$ slaves with outputs:

$$WKC_{expected} = n_{in} + 2\,n_{out}$$

A mismatch indicates a missing slave, a broken link, a state problem, or a SyncManager that is not in the expected state. The master should treat the process data as invalid and run its error handling.

#### 3.6 Example: Building and Parsing an EtherCAT Frame

```python
import struct

CMD = {0: "NOP", 1: "APRD", 2: "APWR", 3: "APRW", 4: "FPRD", 5: "FPWR",
       6: "FPRW", 7: "BRD", 8: "BWR", 9: "BRW", 10: "LRD", 11: "LWR",
       12: "LRW", 13: "ARMW", 14: "FRMW"}

def ecat_frame(datagrams, src_mac=bytes.fromhex("010101010101")):
    """datagrams: list of (cmd, idx, adp, ado, data, more). Returns a padded frame without FCS."""
    body = b""
    for cmd, idx, adp, ado, data, more in datagrams:
        flags = len(data) | (0x8000 if more else 0)      # bit 15 = M (more datagrams follow)
        body += struct.pack("<BBHHHH", cmd, idx, adp, ado, flags, 0) + data + b"\x00\x00"  # WKC = 0
    hdr = struct.pack("<H", len(body) | (0x1 << 12))     # length in bits 0..10, type 1 in bits 12..15
    frame = b"\xff" * 6 + src_mac + struct.pack(">H", 0x88A4) + hdr + body
    return frame.ljust(60, b"\x00")                      # pad to 60 bytes (64 with FCS)

def parse(frame):
    ethertype, = struct.unpack(">H", frame[12:14])
    hdr, = struct.unpack("<H", frame[14:16])
    length, ftype = hdr & 0x07FF, hdr >> 12
    off, out = 16, []
    while off < 16 + length:
        cmd, idx, adp, ado, flags, irq = struct.unpack_from("<BBHHHH", frame, off)
        dlen = flags & 0x07FF
        data = frame[off + 10: off + 10 + dlen]
        wkc, = struct.unpack_from("<H", frame, off + 10 + dlen)
        out.append({"cmd": CMD[cmd], "idx": idx, "adp": hex(adp), "ado": hex(ado),
                    "len": dlen, "more": bool(flags & 0x8000), "data": data.hex(), "wkc": wkc})
        off += 12 + dlen
    return hex(ethertype), ftype, length, out

frame = ecat_frame([
    (7, 0, 0x0000, 0x0130, b"\x00\x00", True),           # BRD of AL Status (0x0130), 2 bytes
    (12, 1, 0x0000, 0x0001, bytes([1, 2, 3, 4]), False)  # LRW at logical address 0x00010000
])
print(frame.hex(" "))
ethertype, ftype, length, dgs = parse(frame)
print(ethertype, ftype, length)
for d in dgs:
    print(d)
```

**Output**



```
ff ff ff ff ff ff 01 01 01 01 01 01 88 a4 1e 10 07 00 00 00 30 01 02 80 00 00 00 00 00 00 0c 01 00 00 01 00 04 00 00 00 01 02 03 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0x88a4 1 30
{'cmd': 'BRD', 'idx': 0, 'adp': '0x0', 'ado': '0x130', 'len': 2, 'more': True, 'data': '0000', 'wkc': 0}
{'cmd': 'LRW', 'idx': 1, 'adp': '0x0', 'ado': '0x1', 'len': 4, 'more': False, 'data': '01020304', 'wkc': 0}
```

For the LRW datagram, the 32-bit logical address `0x00010000` is stored little-endian as two 16-bit halves (low half in the ADP position, high half in the ADO position). A real master would additionally send the frame through a raw socket and compare the returned WKC against the expected value.

### 4. Slave Architecture

#### 4.1 EtherCAT Slave Controller (ESC)

Every EtherCAT slave contains an ESC. Typical implementations are dedicated ASICs (for example the Beckhoff ET1100/ET1200 family), ESC IP cores for FPGAs, or microcontrollers/SoCs with an integrated ESC (several vendors offer these). The ESC contains:

- **2 to 4 communication ports** (MII/RMII/RGMII for Ethernet PHYs, or E-Bus LVDS). It implements the frame forwarding, auto-closing logic, and FCS handling.
- **Register space** (`0x0000` to `0x0FFF`) for configuration, status, and DC.
- **Process data RAM** (starting at `0x1000`), a dual-ported memory shared between the EtherCAT side and the local application. Size varies by ESC (from about 1 KB to several 10s of KB).
- **FMMUs** (Fieldbus Memory Management Units), which map logical addresses to physical memory.
- **SyncManagers**, which protect the process data RAM against inconsistent access.
- **Distributed Clocks unit** (optional in some ESCs).
- **PDI (Process Data Interface)** toward the local application: digital I/O, SPI, 8/16-bit parallel microcontroller bus, or an on-chip bus for FPGA/SoC.
- **SII (Slave Information Interface)**, an EEPROM interface from which the ESC loads its configuration at power-up.
- **Watchdogs**, error counters, and the AL (Application Layer) state machine registers.

#### 4.2 Selected Register Map

The register map is defined in the ESC datasheets and the ETG specifications. Verify addresses and widths against your ESC.

| Address | Name | Notes |
| --- | --- | --- |
| `0x0000` | Type / Revision / Build | ESC identity |
| `0x0004` / `0x0005` | Number of FMMUs / SyncManagers |  |
| `0x0006` | Process data RAM size (KB) |  |
| `0x0010` | Configured station address | Written by master |
| `0x0100` | DL control | Port loop settings |
| `0x0110` | DL status | Link, communication, loop status per port |
| `0x0120` | AL control | Requested state |
| `0x0130` | AL status | Current state, error indication bit |
| `0x0134` | AL status code | Reason for a refused or failed transition |
| `0x0300+` | RX error counters | Per port; diagnostics |
| `0x0400`, `0x0420` | Watchdog divider, SM watchdog time | Process data watchdog |
| `0x0500+` | SII EEPROM interface |  |
| `0x0600+` | FMMU registers | 16 bytes each |
| `0x0800+` | SyncManager registers | 8 bytes each |
| `0x0900` to `0x09FF` | Distributed Clocks registers | Detailed in the DC section |
| `0x1000+` | Process data RAM | SM buffers live here |

#### 4.3 FMMU

An **FMMU** translates a window of the master's 32-bit logical address space onto a physical address range in the slave's process data RAM, with **bit granularity**. Its 16-byte configuration is:

| Offset | Size | Field |
| --- | --- | --- |
| 0 | 4 B | Logical start address |
| 4 | 2 B | Length (bytes spanned) |
| 6 | 1 B | Logical start bit |
| 7 | 1 B | Logical stop bit |
| 8 | 2 B | Physical start address |
| 10 | 1 B | Physical start bit |
| 11 | 1 B | Type (bit 0 = read, bit 1 = write) |
| 12 | 1 B | Activate |
| 13 | 3 B | Reserved |

Because of bit-level mapping, a slave with a 1-bit input and a 3-bit output can be packed densely into the process image. A master composes the full **process image** by assigning each slave's FMMU ranges to adjacent logical addresses. Then one LRW datagram (or a few) refreshes the whole image per cycle.

#### 4.4 SyncManager

A **SyncManager (SM)** controls access to a region of the process data RAM so that the EtherCAT side and the local application never see partially written data. Each is described by 8 bytes: physical start address (2 B), length (2 B), control (1 B), status (1 B), activate (1 B), PDI control (1 B).

| Mode | Description | Used for |
| --- | --- | --- |
| **Buffered (3-buffer) mode** | Three buffers rotate. The writer always has a free buffer, and the reader always gets the last completely written one. No handshake. | Cyclic process data |
| **Mailbox (1-buffer) mode** | A single buffer with a handshake: writing is only possible when empty, reading only when full. | Acyclic mailbox data |

Conventional channel assignment:

| SM | Typical function | Typical control byte |
| --- | --- | --- |
| SM0 | Mailbox out (master to slave) | `0x26` |
| SM1 | Mailbox in (slave to master) | `0x22` |
| SM2 | Process data outputs (master to slave) | `0x64` |
| SM3 | Process data inputs (slave to master) | `0x20` |

The control byte bits are: operation mode (bits 1:0; `00` buffered, `10` mailbox), direction (bits 3:2; `00` EtherCAT read, `01` EtherCAT write), interrupt enables (bits 4/5), and watchdog trigger (bit 6). SM2 typically uses the **watchdog trigger**: if the master stops writing outputs, the SM watchdog expires and the slave switches to its safe state. Addresses and lengths are device-specific and come from the device description (ESI) or EEPROM.

#### 4.5 PDI and SII

- The **PDI** connects the ESC to the local application. The application accesses process data RAM via the SyncManager mechanism and receives **AL events** (e.g., "outputs updated") through an interrupt line or register.
- The **SII EEPROM** stores vendor ID, product code, revision, serial number, mailbox sizes and supported protocols, default SM/FMMU settings, PDO descriptions, and PDI configuration. At power-up, the ESC reads it to configure itself. The master can read it to identify devices without a separate description file.

#### 4.6 Slave State Machine (ESM)

The master moves each slave through the **EtherCAT State Machine** by writing the requested state to AL Control (`0x0120`) and checking AL Status (`0x0130`).

| State | Code | Capabilities |
| --- | --- | --- |
| **Init** | `0x01` | No application communication. Master configures station addresses, DL settings, and mailbox SyncManagers (SM0/SM1) |
| **Pre-Operational** | `0x02` | Mailbox communication active (parameter and PDO configuration via CoE etc.) |
| **Safe-Operational** | `0x04` | Process data SMs/FMMUs configured. Slave sends valid inputs, **outputs stay in the safe state** |
| **Operational** | `0x08` | Full process data exchange, outputs active |
| **Bootstrap** | `0x03` | Optional, used for firmware download (FoE) |

If a transition fails, the slave sets the error indication bit (`0x10`) and writes a code into `0x0134`. The master acknowledges the error by writing the state back with the acknowledge bit.

```mermaid
stateDiagram-v2
    state "Pre-Operational" as PreOp
    state "Safe-Operational" as SafeOp
    state "Operational" as Op
    [*] --> Init
    Init --> PreOp : IP - mailbox SM0 and SM1 configured
    PreOp --> SafeOp : PS - SM2, SM3, FMMU and DC configured
    SafeOp --> Op : SO - valid outputs being sent
    Op --> SafeOp : OS
    SafeOp --> PreOp : SP
    PreOp --> Init : PI
    Op --> Init : OI
    SafeOp --> Init : SI
    Init --> Bootstrap : IB - firmware update
    Bootstrap --> Init : BI
```

### 5. Topology, Physical Layers, and Redundancy

**Topology**

- **Line:** the most common. Each device has two ports and the cabling is minimal.
- **Tree / branch:** junction devices with 3 or 4 ports (or dedicated junction modules) create branches. The topology does not require external switches.
- **Star-like:** achievable with a junction device, but note that the frame still visits each branch sequentially.
- **Ring (cable redundancy):** the master uses two Ethernet ports. Either one can break without losing devices (see below).
- A single segment supports up to **65,535 devices** (limit of the addressing scheme). Practical limits come from the cycle time and cumulative delay.

**Physical layers**

| Layer | Typical use | Notes |
| --- | --- | --- |
| 100BASE-TX | Machine wiring between devices | Up to 100 m per link, shielded Cat 5e or better |
| 100BASE-FX (fiber) | Long distances or EMC-harsh sections | Multimode/singlemode; reach depends on fiber type and transceiver |
| **E-Bus** (LVDS) | Modular I/O terminals on a backplane | Short, internal distances; also carries bus power |
| **EtherCAT P** | Data and power over one 4-wire cable | Superimposes two isolated 24 V supplies (system/sensor and actuator) on the data wires |
| **EtherCAT G / G10** | Gigabit and 10-Gbit segments | Higher bandwidth for larger data volumes or aggregation. [Unverified: exact framing and branching behavior depend on the specification edition and device generation] |

**Redundancy and hot connect**

- **Cable redundancy:** with a ring and a master with two ports, the master sends the frame out of both ports. During normal operation, the ring is closed by the last slave's pair of ports. If a cable breaks, both resulting line segments are served from opposite ends, so all devices stay reachable and the loss is typically limited to the frame(s) in transit.
- **Hot Connect:** groups of devices (e.g., tool changers on a robot flange) can be attached or removed during operation. The master configures the group as optional and detects arrival or removal through link status and WKC. DC propagation delays must be re-measured when the topology changes.
- **Master redundancy:** implemented at the application/system level (e.g., hot standby master with state synchronization). It is not intrinsic to the protocol.

### 6. Device Description and Application Layer

**Mailbox protocols**

Acyclic communication uses mailbox frames over SM0/SM1. The 6-byte mailbox header contains length, station address, channel/priority, and the protocol type.

| Protocol | Type code | Purpose |
| --- | --- | --- |
| **CoE** | `0x03` | CANopen over EtherCAT: object dictionary access (SDO), PDO mapping, emergency messages |
| **SoE** | `0x05` | Servo drive profile (SERCOS IDNs) over EtherCAT |
| **EoE** | `0x02` | Tunnels standard Ethernet frames through the mailbox |
| **FoE** | `0x04` | File transfer, typically firmware update |
| **AoE** | `0x01` | ADS (Beckhoff automation device specification) over EtherCAT |
| **VoE** | `0x0F` | Vendor-specific protocol |

**PDOs and CoE objects**

- **RxPDO**: process data received by the slave (master outputs). **TxPDO**: process data transmitted by the slave (master inputs).
- Mapping objects: `0x1600+` (RxPDO), `0x1A00+` (TxPDO). Assignment of PDOs to SyncManagers: `0x1C12` (SM2), `0x1C13` (SM3). SM communication type: `0x1C00`.
- The master writes these during the Pre-Op to Safe-Op transition, or takes the defaults from the ESI/ENI.

**Device and network description files**

- **ESI (EtherCAT Slave Information):** XML provided by the device vendor (ETG.2000). It lists the identity, PDO sets, SM/FMMU defaults, mailbox protocols, DC operation modes, and startup commands.
- **ENI (EtherCAT Network Information):** XML (ETG.2100) generated by an engineering tool. It describes the whole network for a specific master: slave order, process image layout, init commands, and cyclic frame composition.

**Drive profile: CiA 402 over CoE**

Servo drives commonly implement the CiA 402 profile. Key objects for robotics:

| Index | Name |
| --- | --- |
| `0x6040` / `0x6041` | Controlword / Statusword |
| `0x6060` / `0x6061` | Modes of operation / display |
| `0x607A` | Target position |
| `0x60FF` | Target velocity |
| `0x6071` | Target torque |
| `0x6064` / `0x606C` | Position actual value / velocity actual value |

Cyclic synchronous modes: **CSP** (mode 8, cyclic synchronous position), **CSV** (9), **CST** (10). In CSP, the master sends a target position every cycle, and the drive interpolates between samples. Typical enable sequence: Controlword `0x06` (shutdown), `0x07` (switch on), `0x0F` (enable operation). `0x80` is used to reset a fault. Statusword masked with `0x006F`: `0x21` ready to switch on, `0x23` switched on, `0x27` operation enabled. Exact bit usage can vary by vendor.

**Safety**

**Safety over EtherCAT (FSoE)**, defined in IEC 61784-3-12 and ETG.5100, is a black-channel protocol: the EtherCAT network is treated as an untrusted transport, and safety is guaranteed by sequence numbers, CRC, watchdog timeouts, and unique connection IDs between the safety master and each safety slave. It supports applications up to SIL 3 when implemented with certified components.

### 7. Master Architecture

**Master classes**

ETG.1500 defines master classes:

- **Class A:** full-featured master (e.g., including cable redundancy, hot connect, and required diagnostic and mailbox functions).
- **Class B:** basic master supporting core features such as cyclic communication and standard mailbox protocols. Consult ETG.1500 for the full feature list.

**Software stack responsibilities**

1. **Network access:** raw Ethernet via a kernel driver or a user-space zero-copy mechanism (NIC-specific driver, AF_PACKET with real-time-friendly settings, or dedicated drivers).
2. **Bus scan and identification:** count slaves using a BRD to a register (the WKC equals the number of slaves), read identity from SII.
3. **Configuration:** assign station addresses, set up SM and FMMU, apply startup commands, set DC parameters, and drive the ESM.
4. **Cyclic engine:** compose frames from the process image, send, receive, validate the WKC, and handle frame loss.
5. **Acyclic engine:** CoE SDO transfers and other mailbox traffic scheduled between or inside cyclic frames.
6. **Diagnostics:** link status, error counters, topology change detection, AL status codes.

Widely used open-source masters include **SOEM** (Simple Open EtherCAT Master) and the **IgH EtherCAT Master**. Commercial stacks and PLC runtimes also exist. APIs and behavior vary between implementations and versions.

**Typical cyclic loop**

```mermaid
flowchart TD
    A["Wake up at t_send, a fixed lead before SYNC0"] --> B["Receive the frame sent in the previous cycle"]
    B --> C["Check WKC and DC status"]
    C --> D["Read inputs from the process image"]
    D --> E["Run control, such as kinematics and trajectory"]
    E --> F["Write outputs to the process image"]
    F --> G["Append DC drift compensation datagram"]
    G --> H["Send the new frame"]
    H --> I["Sleep until next absolute wake time"]
    I --> A
```

**Real-time hosting guidance (Linux example)**

- Use a real-time kernel configuration (for example PREEMPT_RT), isolate CPU cores for the EtherCAT cycle thread, and pin NIC interrupts accordingly.
- Use absolute-time sleeps (`clock_nanosleep` with `TIMER_ABSTIME`) rather than relative sleeps to avoid cumulative drift.
- Dedicate a NIC to the EtherCAT network and disable energy-saving features (EEE, interrupt coalescing) on it.
- Lock memory (`mlockall`) and avoid allocations and page faults in the cycle thread.
- Achievable master jitter depends on hardware, driver, and kernel configuration. [Inference: tens of microseconds is typical for a tuned PREEMPT_RT system, and ranges vary widely]. Distributed Clocks decouple slave timing from this jitter, as described below.

### 8. Cycle Time and Bandwidth Estimation

A frame carrying $k$ datagrams with a total of $D$ data bytes has an Ethernet payload of

$$P = \max(46,\; 2 + 12k + D)$$

and, adding preamble/SFD (8 B), Ethernet header (14 B), FCS (4 B), and inter-frame gap (12 B), a wire time at rate $R$ (Mbit/s) of

$$T_{frame} = \frac{8\,(P + 38)}{R}\ \mu s$$

A minimum-size frame ($P = 46$) takes $8 \cdot 84 / 100 = 6.72\,\mu s$ at 100 Mbit/s.

The loop time of a line topology with $N$ slaves, per-pass forwarding delay $t_{fwd}$, and total one-way cable length $L$ is approximately

$$T_{loop} \approx T_{frame} + 2\,N\,t_{fwd} + 2\,L\,t_{cable}$$

with $t_{cable} \approx 5\,\text{ns/m}$. A minimal cycle time must also include the master's software overhead (driver, copy, wake-up latency).

```python
def frame_time_us(data_bytes, n_datagrams=1, rate_mbps=100.0):
    payload = max(2 + 12 * n_datagrams + data_bytes, 46)
    return 8 * (payload + 38) / rate_mbps    # 38 = preamble/SFD 8 + Eth header 14 + FCS 4 + IFG 12

def loop_time_us(data_bytes, n_datagrams, n_slaves, t_fwd_us, cable_m, rate_mbps=100.0):
    return (frame_time_us(data_bytes, n_datagrams, rate_mbps)
            + 2 * n_slaves * t_fwd_us + 2 * cable_m * 0.005)

# 50 drives, 12 B outputs + 12 B inputs each in one LRW (1200 B) plus an 8 B DC datagram
D, K, N = 1208, 2, 50
t_frame = frame_time_us(D, K)
t_loop = loop_time_us(D, K, N, t_fwd_us=0.5, cable_m=100)   # assumed 0.5 us per pass, 100 m total
t_min = t_loop + 40.0                                         # assumed 40 us master software overhead
print(f"frame time        : {t_frame:.2f} us")
print(f"loop time         : {t_loop:.2f} us")
print(f"min cycle (est.)  : {t_min:.2f} us")
print(f"wire utilization  : {t_frame / 250 * 100:.1f} % at 250 us cycle")
print(f"process-data eff. : {1200 / (D + 2 + 12 * K + 38 - 2 - 8 + 0 - 0) * 100:.1f} %")
```

The final line of the script is intentionally conservative, so replace it with the simpler expression `1200 / (max(2 + 12*K + D, 46) + 38) * 100` if you reuse the code. Both evaluate to the same value here, because the payload exceeds 46 bytes.

**Output**



```
frame time        : 101.76 us
loop time         : 152.76 us
min cycle (est.)  : 192.76 us
wire utilization  : 40.7 % at 250 us cycle
process-data eff. : 94.3 %
```

[Inference] The forwarding delay (0.5 µs per pass) and master overhead (40 µs) are assumed values. Real values depend on the ESC, PHY, NIC, and software. The result suggests that a 250 µs cycle is plausible for this load, but it must be verified by measurement.

### 9. Distributed Clocks

#### 9.1 Motivation

Without clock synchronization, each slave acts when its part of the frame arrives. The effective action time then differs between slaves (propagation and forwarding delays accumulate along the chain, up to several µs for 100 devices) and it also moves with the master's send jitter. For a robot, a 1 µs skew between axes can be tolerable, but 10 to 100 µs of jitter degrades interpolation quality, vibration, and path accuracy. Applications such as multi-axis motion, synchronized camera triggering, and time-stamped sensor data therefore need a shared time base.

**Distributed Clocks** solve this by giving each DC-capable ESC:

- a local **free-running clock**,
- a **system time** derived from it that is corrected to match one **reference clock**,
- hardware **time stamping** of frames,
- **SYNC0/SYNC1 outputs** and **LATCH inputs** that act at precise system times.

All slave actions can then be scheduled at identical system times, regardless of when the frame arrived (provided it arrived before the scheduled time).

#### 9.2 Time Model

- System time is a **64-bit counter in nanoseconds** (some ESCs implement 32 bits, which wraps after about 4.29 s). The epoch is **2000-01-01 00:00:00**. Resolution is typically 10 ns (ESC-dependent).
- The **reference clock** is one DC-capable slave (by default the first DC-capable slave in the ring). Its system time is the reference for all others. The master can optionally steer the reference clock to its own time source.
- Each slave $i$ keeps a local time $t_{loc,i}$ and an offset $O_i$, so that:

$$t_{sys,i} = t_{loc,i} + O_i$$

- The propagation delay $d_i$ from the reference clock to slave $i$ is measured by the master and stored in the slave.
- Slaves with DC placed **before** the reference clock in the ring cannot receive the reference time through the normal mechanism, so the reference clock should be the first DC-capable slave.
- A slave without DC capability still forwards frames but takes no part in synchronization.

#### 9.3 DC Register Overview

Verify the exact layout in the ESC datasheet. Widths and availability differ between ESC types.

| Address | Name | Description |
| --- | --- | --- |
| `0x0900` | Receive time port 0 | Latched local time when a frame with a write to this register passes port 0 (32-bit) |
| `0x0904`, `0x0908`, `0x090C` | Receive time ports 1, 2, 3 | Latched when the same frame arrives on those ports |
| `0x0910` | System time | Read: current system time. Write: input to the time control loop |
| `0x0918` | Receive time ECAT processing unit | 64-bit local time latched at frame processing |
| `0x0920` | System time offset | 64-bit offset between local time and system time, written by master |
| `0x0928` | System time delay | Propagation delay from the reference clock, written by master |
| `0x092C` | System time difference | Result of the time loop comparison (sign + magnitude) |
| `0x0930` / `0x0932` | Speed counter start / diff | Drift-compensation control |
| `0x0934` / `0x0935` | System time difference / speed counter filter depth | Loop filter settings |
| `0x0980` / `0x0981` | Cyclic unit control / Activation | Enables cyclic operation, SYNC0, SYNC1 generation |
| `0x0982` | Pulse length of SYNC signals | Unit 10 ns |
| `0x0990` | SYNC0 start time | 64-bit system time of first SYNC0 |
| `0x0998` | Next SYNC1 pulse |  |
| `0x09A0` | SYNC0 cycle time | ns |
| `0x09A4` | SYNC1 cycle time | ns, measured after SYNC0 |
| `0x09A8`, `0x09A9` | Latch0 / Latch1 control | Edge selection, single/continuous |
| `0x09AE`, `0x09AF` | Latch0 / Latch1 status |  |
| `0x09B0`, `0x09B8` | Latch0 time positive / negative edge | 64-bit system time stamps |
| `0x09C0`, `0x09C8` | Latch1 time positive / negative edge |  |

The `AssignActivate` value in an ESI file (for example `0x0300`) is written as a 16-bit value to `0x0980`. For `0x0300`, `0x0981` becomes `0x03`, meaning cyclic operation enabled and SYNC0 generation enabled. `0x0700` additionally enables SYNC1. Treat device-specific values from the ESI as authoritative.

#### 9.4 Initialization Sequence

```mermaid
sequenceDiagram
    participant M as Master
    participant R as Reference clock slave
    participant S as Other DC slaves
    M->>R: Read ESC features, select the first DC capable slave as reference
    M->>R: BWR to 0x0900 latches receive times on all ports of all slaves
    R-->>M: Frame returns with WKC
    M->>S: Read 0x0900 to 0x090C and 0x0918 from every DC slave
    Note over M: Compute propagation delays from timestamp differences
    M->>S: Write 0x0928 system time delay
    M->>S: Write 0x0920 system time offset
    loop Static drift compensation, many cycles
        M->>S: ARMW or FRMW distributes reference system time from 0x0910
    end
    M->>S: Write SYNC0 start time 0x0990 and cycle time 0x09A0
    M->>S: Write 0x0981 to activate SYNC0 generation
    Note over M,S: Request Safe-Op and then Op while drift compensation continues
```

**Step details**

1. **Detect DC capability and choose the reference clock.** Read the ESC feature flags (or the SII) of each slave. Select the first DC-capable slave.
2. **Latch receive times.** The master broadcasts a write (BWR) to `0x0900`. Every ESC stores its local time at the moment the frame passes each of its ports (the first outbound reception on port 0, and the return reception on the ports that carry the frame back).
3. **Read time stamps.** The master reads `0x0900` to `0x090C` and `0x0918` from every DC slave.
4. **Compute delays.** See the next subsection.
5. **Write delays and offsets.** The master writes `0x0928` (delay) and `0x0920` (offset) into each slave.
6. **Static drift compensation.** Before enabling SYNC signals, the master sends a large number of drift-compensation datagrams so the local clocks converge. The number of cycles is implementation-dependent, commonly thousands.
7. **Program SYNC0 (and optionally SYNC1/latches).** Choose a start time in the future and an aligned cycle time.
8. **Continue drift compensation permanently** during Safe-Op and Op.

#### 9.5 Propagation Delay Measurement

Because every ESC latches the local time when the same frame passes, the master obtains for each slave the **outbound reception time** $T_{fwd}$ and the **return reception time** $T_{ret}$ (for a slave in a line, the frame returning from downstream arrives on its second port). In a pure line, for a parent slave $p$ and its downstream neighbour $c$, assuming symmetric forwarding delays in both directions, the delay between the two receive events is

$$d_{p \to c} = \frac{(T_{ret,p} - T_{fwd,p}) - (T_{ret,c} - T_{fwd,c})}{2}$$

The numerator is the round-trip time spent in the parent plus link plus everything downstream, minus the time spent downstream of the child. Half of it is the one-way delay for that link. For the last slave, the return time corresponds to the internal loop-back at its closed port. Cumulative delay from the reference clock is the sum along the path:

$$d_i = \sum_{j=1}^{i} d_{(j-1) \to j}$$

The offset that aligns slave $i$ with the reference system time is derived from the same event (the BWR frame), seen at the reference clock at local time $T_{fwd,0}$ and at slave $i$ at local time $T_{fwd,i}$:

$$O_i = T_{fwd,0} + d_i - T_{fwd,i}$$

with $O_0 = 0$ for the reference clock.

For **branching topologies**, a junction slave has more than two timestamps (one per port that sees the returning frame). The master derives each branch delay from the differences between consecutive port timestamps and the ESC's known internal forwarding times, walking the topology tree. The exact treatment, including fixed per-ESC asymmetries, is specified in the ESC datasheets and ETG documents, and master stacks implement it with a topology graph.

**Example**

A four-slave line with arbitrary free-running clock offsets. The timestamps below were generated for known link delays of 600, 700, and 550 ns (including PHY and forwarding delays), and an internal loop-back time of 100 ns in the last slave.

```python
def dc_line_delays(fwd, ret):
    """fwd[i], ret[i]: local timestamps (ns) latched in slave i for the outbound and the
    return pass. Slave 0 is the reference clock. Line topology, symmetric delays assumed."""
    n = len(fwd)
    link = [((ret[i] - fwd[i]) - (ret[i + 1] - fwd[i + 1])) / 2 for i in range(n - 1)]
    delay = [0.0]
    for d in link:
        delay.append(delay[-1] + d)
    offset = [fwd[0] + delay[i] - fwd[i] for i in range(n)]
    return link, delay, offset

fwd = [5_000_000_000, 3_200_000_600, 9_100_001_300,   700_001_850]
ret = [5_000_003_800, 3_200_003_200, 9_100_002_500,   700_001_950]

link, delay, offset = dc_line_delays(fwd, ret)
print("link delays (ns):          ", [int(x) for x in link])
print("delay from reference (ns): ", [int(x) for x in delay])
print("system time offsets (ns):  ", [int(x) for x in offset])
```

**Output**



```
link delays (ns):           [600, 700, 550]
delay from reference (ns):  [0, 600, 1300, 1850]
system time offsets (ns):   [0, 1800000000, -4100000000, 4300000000]
```

The offsets can be large, because ESC clocks start at power-up. The ESC stores the offset as a 64-bit two's complement value. After this step, all slaves agree on system time within a small residual, which drift compensation then maintains.

#### 9.6 Drift Compensation

Each ESC has its own oscillator (commonly a crystal with tolerance of a few tens of ppm). Two clocks with a frequency difference $\Delta f$ (in ppm) diverge by

$$\Delta t = \Delta f \cdot 10^{-6} \cdot T$$

For example, 50 ppm gives 50 µs of drift per second, or 50 ns per 1 ms cycle. Holding synchronization within about 100 ns therefore requires correction **every cycle** or at least at a high rate.

**Mechanism**

1. The master adds a datagram to (typically) every cyclic frame: an **ARMW** or **FRMW** whose address points at the reference clock's System Time register `0x0910`. The reference clock slave **reads** its current system time into the datagram, and all following slaves **write** the datagram value into their own `0x0910`.
2. When an ESC receives that write, it compares the written time plus its stored delay (`0x0928`) with its own system time at the moment of frame reception (`0x0918`). The difference is placed in `0x092C`.
3. A hardware **time control loop** with filter (depths configurable in `0x0934/0x0935`) uses the difference to slightly adjust the local clock rate so that the difference converges to zero.

This gives frequency (drift) and phase alignment with a single mechanism. The reference clock is the only free-running oscillator, and every other clock follows it.

**Reference clock steering.** There are two common architectures:

| Scheme | Description | Consequence |
| --- | --- | --- |
| **Slaves follow the reference clock, master follows too** | The master reads the reference clock time and adjusts its cycle wake-up times so the frame arrival keeps a constant phase relative to SYNC0 | Good phase stability between master task and SYNC0. The master period adapts to the reference oscillator |
| **Reference clock follows the master** | The master writes its application time into the reference clock (periodic write to its `0x0910`), so the whole network follows the master's time base | Allows locking the network to an external time source, but the master's timer quality directly affects network timing |

Both are used in practice. The first is a common choice when the master's task timing is the weaker clock source.

#### 9.7 SYNC Signals and Latches

**SYNC0 and SYNC1**

- Once cyclic operation is activated (`0x0981`), the ESC generates **SYNC0** at system times $T_{start} + n \cdot T_{cycle,SYNC0}$.
- **SYNC1** occurs a configurable delay (`0x09A4`) after each SYNC0.
- The SYNC signals either trigger local application events (interrupt/PDI) or drive pins directly (for example, to start an ADC sample or a camera exposure).

The start time must lie in the future (leave margin for the master to program all slaves, commonly hundreds of ms) and must be aligned so that all slaves generate events at the same instants. With a common cycle time $T_{cycle}$ and a desired shift $T_{shift}$:

$$T_{start} = \left\lceil \frac{T_{sys,now} + \Delta_{lead}}{T_{cycle}} \right\rceil T_{cycle} + T_{shift}$$

Using the same rounded grid for all slaves keeps all SYNC0 events coincident.

**Latch units**

Each ESC may provide two latch inputs (**LATCH0/1**), each with separate positive-edge and negative-edge time stamp registers. These record the system time of an external signal edge with ESC clock resolution (commonly 10 ns). Typical uses are touch-probe position capture in drives and time-stamping external triggers (e.g., a photo sensor on a conveyor).

#### 9.8 Synchronization Modes

| Mode | Slave application triggered by | Typical use |
| --- | --- | --- |
| **Free Run** | Local timer, unrelated to the network | Slow I/O, no coordination needed |
| **SM-synchronous** | The SyncManager event (arrival of process data) | Simple cyclic I/O. Timing inherits master jitter and chain position |
| **DC SYNC0** | System-time-based SYNC0 event | Synchronized motion and sampling |
| **DC SYNC0 + SYNC1** | SYNC0 plus a second, shifted event | Separate input sampling and output application times, or multi-stage processing |

For CoE devices, the selected mode and timing are exposed in the SM parameter objects `0x1C32` (outputs, SM2) and `0x1C33` (inputs, SM3). Representative sub-indexes (see ETG.1020 and the device manual for exact semantics and supported values):

| Sub-index | Meaning |
| --- | --- |
| 1 | Synchronization type (free run, synchronous with SM event, DC SYNC0, DC SYNC1) |
| 2 | Cycle time (ns) |
| 3 | Shift time (ns) |
| 4 | Supported synchronization types |
| 5 | Minimum cycle time |
| 11 | Counter of missed SM events |
| 12 | Counter of cycles in which the processing time was too long |
| 32 | Synchronization error flag |

**ESI snippet** describing DC modes (abbreviated; element attributes follow the ETG.2000 schema and vary by device):

```xml
<Dc>
  <OpMode>
    <Name>SM-Synchron</Name>
    <Desc>SM-Synchron</Desc>
    <AssignActivate>#x0000</AssignActivate>
  </OpMode>
  <OpMode>
    <Name>DC</Name>
    <Desc>DC-Synchron</Desc>
    <AssignActivate>#x0300</AssignActivate>
    <CycleTimeSync0 Factor="1">0</CycleTimeSync0>
    <ShiftTimeSync0>0</ShiftTimeSync0>
  </OpMode>
</Dc>
```

#### 9.9 Application Timing with DC

With DC SYNC0, a typical drive behaves as follows:

1. The master's frame for cycle $k$ carries the new setpoints. Each slave stores them into its SM2 buffer **when the frame passes**.
2. At the next **SYNC0** event, the slave **applies** the stored setpoints (and, at the same event, **latches** its measured inputs, e.g., encoder position).
3. The latched inputs are returned to the master in a **subsequent** frame, so the input data of a given SYNC0 instant arrives with a latency of roughly one cycle (depending on shift settings).

The essential timing condition is that the data must reach the **last** slave before SYNC0:

$$t_{send,k} + T_{frame} + d_{max} + T_{margin} \le t_{SYNC0,k}$$

where $d_{max}$ is the outbound delay to the farthest slave and $T_{margin}$ covers master jitter and ESC processing. If the frame arrives late, the slave applies the previous values (the SM event is missed) and typically increments the missed-event counter or raises a synchronization error.

DC Timing of SYNC0 Relative to Frame Transit:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>Distributed Clocks SYNC0 Timing (svg_diagram)</title>
<rect width="780" height="350" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Distributed Clocks SYNC0 Timing (svg_diagram)</text>
<text x="22" y="80" fill="#111111" font-weight="bold">Master</text>
<line x1="20" y1="90" x2="760" y2="90" stroke="#6b7280" stroke-width="1.5" />
<text x="22" y="150" fill="#111111" font-weight="bold">Slave 1 (reference clock)</text>
<line x1="20" y1="160" x2="760" y2="160" stroke="#6b7280" stroke-width="1.5" />
<text x="22" y="220" fill="#111111" font-weight="bold">Slave N (last in line)</text>
<line x1="20" y1="230" x2="760" y2="230" stroke="#6b7280" stroke-width="1.5" />
<polyline points="130,90 170,160 270,230 275,230 375,160 415,90" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<polyline points="450,90 490,160 590,230 595,230 695,160 735,90" fill="none" stroke="#93c5fd" stroke-width="2.5" />
<text x="96" y="108" fill="#111111">t_send</text>
<line x1="330" y1="62" x2="330" y2="262" stroke="#b45309" stroke-width="2" stroke-dasharray="5,4" />
<line x1="650" y1="62" x2="650" y2="262" stroke="#b45309" stroke-width="2" stroke-dasharray="5,4" />
<text x="330" y="56" text-anchor="middle" fill="#b45309" font-weight="bold">SYNC0 (k)</text>
<text x="650" y="56" text-anchor="middle" fill="#b45309" font-weight="bold">SYNC0 (k+1)</text>
<circle cx="330" cy="160" r="4" fill="#b45309" />
<circle cx="330" cy="230" r="4" fill="#b45309" />
<text x="340" y="200" fill="#111111">SYNC0: common system-time event</text>
<line x1="130" y1="266" x2="270" y2="266" stroke="#111111" stroke-width="1.5" />
<line x1="130" y1="260" x2="130" y2="272" stroke="#111111" stroke-width="1.5" />
<line x1="270" y1="260" x2="270" y2="272" stroke="#111111" stroke-width="1.5" />
<text x="200" y="286" text-anchor="middle" fill="#111111">frame reaches last slave</text>
<line x1="275" y1="266" x2="330" y2="266" stroke="#111111" stroke-width="1.5" />
<line x1="275" y1="260" x2="275" y2="272" stroke="#111111" stroke-width="1.5" />
<text x="305" y="302" text-anchor="middle" fill="#111111">margin</text>
<line x1="330" y1="318" x2="650" y2="318" stroke="#111111" stroke-width="1.5" marker-start="url(#tc)" marker-end="url(#tc)" />
<text x="490" y="338" text-anchor="middle" fill="#111111">T_cycle = SYNC0 cycle time</text>
</svg>

#### 9.10 Master-Side Synchronization Practice

- **Beat avoidance:** if the master's cycle timer runs from an unrelated clock, its send time drifts relative to SYNC0 (a "beat" between the two periods). Eventually the frame arrives after SYNC0 and an event is missed. The master therefore either (a) adjusts its wake-up times based on the reference clock reading, or (b) forces the network onto its own time base through the reference clock write.
- **Shift tuning:** the SYNC0 shift time moves the apply instant later relative to the frame arrival, increasing margin against master jitter at the cost of extra latency.
- **Cycle choice:** the master cycle time and SYNC0 cycle time should be equal, or one an integer multiple of the other, so all events remain aligned.
- **External time:** to align a machine with a plant-wide time source, the master can be disciplined by IEEE 1588 PTP, which in turn drives the EtherCAT reference clock. [Inference: this is a common design pattern, but the achievable end-to-end accuracy depends on the PTP hardware support in the master and the implementation of the reference clock steering].

#### 9.11 Example: Master Cycle with DC

The following C skeleton follows the **IgH EtherCAT Master** userspace API (`ecrt.h`). Function names and signatures can differ between versions. Check the headers of the version you build. Configuration of PDO entries and `syncs` is omitted.

```c
#include <ecrt.h>
#include <stdint.h>
#include <time.h>

#define CYCLE_NS  1000000ULL   /* 1 ms application and SYNC0 cycle */
#define SHIFT_NS   200000ULL   /* SYNC0 shift: apply outputs 200 us after the nominal cycle point */
#define NSEC      1000000000ULL

static inline uint64_t ts_ns(const struct timespec *t) { return t->tv_sec * NSEC + t->tv_nsec; }

int main(void)
{
    ec_master_t *master = ecrt_request_master(0);
    ec_domain_t *domain = ecrt_master_create_domain(master);
    ec_slave_config_t *sc = ecrt_master_slave_config(master, 0, 0, VENDOR_ID, PRODUCT_CODE);

    ecrt_slave_config_pdos(sc, EC_END, syncs);                   /* PDO mapping from ESI/CoE */
    /* assign_activate 0x0300 = cyclic operation + SYNC0, value taken from the device ESI */
    ecrt_slave_config_dc(sc, 0x0300, CYCLE_NS, SHIFT_NS, 0, 0);
    /* ... register PDO entries with the domain ... */

    ecrt_master_activate(master);
    uint8_t *pd = ecrt_domain_data(domain);

    struct timespec wake;
    clock_gettime(CLOCK_MONOTONIC, &wake);

    for (;;) {
        /* absolute sleep to the next cycle boundary */
        uint64_t t = ts_ns(&wake) + CYCLE_NS;
        wake.tv_sec = t / NSEC; wake.tv_nsec = t % NSEC;
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &wake, NULL);

        ecrt_master_receive(master);                /* get the frame sent in the previous cycle */
        ecrt_domain_process(domain);                /* update WKC state, copy process data */

        /* read inputs from pd, run control, write outputs to pd */

        ecrt_domain_queue(domain);                  /* queue the process data datagram */
        ecrt_master_application_time(master, ts_ns(&wake));
        ecrt_master_sync_reference_clock(master);   /* write application time to the reference clock */
        ecrt_master_sync_slave_clocks(master);      /* distribute reference time to all other slaves */
        ecrt_master_send(master);
    }
}
```

In this arrangement, the **reference clock follows the master's application time**, and the other slaves follow the reference clock. A minimal **SOEM** configuration sequence looks like this (also version-dependent):

```c
#include "ethercat.h"
char IOmap[4096];

int main(void)
{
    if (!ec_init("eth0")) return 1;                         /* open NIC */
    if (ec_config_init(FALSE) <= 0) { ec_close(); return 1; } /* scan and identify slaves */
    ec_configdc();                                          /* detect DC slaves, measure delays, write offsets */
    ec_config_map(&IOmap);                                  /* build the process image (FMMU/SM setup) */

    for (int s = 1; s <= ec_slavecount; s++)
        if (ec_slave[s].hasdc)
            ec_dcsync0(s, TRUE, 1000000, 250000);           /* 1 ms SYNC0 cycle, 250 us shift */

    ec_statecheck(0, EC_STATE_SAFE_OP, EC_TIMEOUTSTATE * 4);
    ec_slave[0].state = EC_STATE_OPERATIONAL;
    ec_send_processdata();
    ec_receive_processdata(EC_TIMEOUTRET);
    ec_writestate(0);
    ec_statecheck(0, EC_STATE_OPERATIONAL, 50000);

    for (;;) {
        ec_send_processdata();                              /* includes DC time distribution datagram */
        int wkc = ec_receive_processdata(EC_TIMEOUTRET);
        /* check wkc against expected, read/write IOmap, wait for next cycle */
    }
}
```

#### 9.12 Accuracy and Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Oscillator tolerance and temperature drift | Clock rate differences between slaves | Per-cycle drift compensation, fast loop, stable reference clock |
| Cable and PHY asymmetry | Systematic offset error between outbound and return delay | Use consistent PHY types, avoid very mixed media. Fiber/copper conversion adds fixed delay that the measurement can include |
| Timestamp quantization | Typically 10 ns granularity (ESC-dependent) | Inherent limit |
| Topology changes | Wrong delays after hot connect or cable redundancy switchover | Re-measure delays on topology change |
| Master jitter | Frame arrives late and SYNC0 acts on old data | Adequate shift/margin, real-time tuning |
| Reference clock choice | Poor oscillator or position affects whole network | Put a good oscillator in the first DC position, avoid unneeded reference changes |

Vendors report system-wide synchronization jitter well below 1 µs, commonly tens of nanoseconds, for typical installations [vendor-reported; depends on the number of devices, hardware, and configuration].

**Redundancy and DC.** After a cable break in a redundant ring, the path between the reference clock and some slaves changes, so previously measured delays are no longer valid for the slaves now served from the opposite direction. [Inference] Master implementations typically either pre-compute delays for both directions or re-measure after a topology change. Check the capabilities of your master stack and the ETG documentation for the exact behavior.

#### 9.13 Troubleshooting Distributed Clocks

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Slave refuses Safe-Op/Op with a synchronization error (AL status code typically `0x001A`) | SYNC0 not generated or cycle time unsupported | Verify `0x0981` activation, SYNC0 start time in the future, cycle time within the device's minimum |
| SYNC0 never fires | Start time in the past, or 32-bit wrap issue | Recompute start time from the current system time, ensure alignment |
| Missed SM event counter increasing (`0x1C32:11`) | Frame arrives after SYNC0 | Increase shift or reduce master latency, verify beat between master timer and SYNC0 |
| "Cycle time too small" counter | Slave's local processing exceeds the cycle | Increase cycle time or check device minimum (`0x1C32:05`) |
| Large and drifting system time differences (`0x092C`) | Drift compensation datagram missing, wrong reference clock position, or insufficient static drift convergence | Confirm ARMW/FRMW datagram in every cycle, allow longer convergence before Op |
| Axes jitter relative to each other | Mixed DC and non-DC drives, different SYNC0 shifts | Configure all drives with the same cycle and shift, verify DC mode in each |
| Time diverges after hot connect | Delay not re-measured | Re-run delay measurement for the changed group |
| Watchdog or WKC errors unrelated to DC | Cabling, link errors | Check ESC RX error counters (`0x0300+`) |

Useful tools include the ESC error counters, a Wireshark capture (display filter `ecat`) on a mirror port or tap, and the master's diagnostics for per-slave DC difference values.

### 10. Design Guidelines for Robotics and Automation

**Cycle time and synchronization**

| Application | Typical cycle | Sync mode |
| --- | --- | --- |
| Remote I/O, valves, sensors | 1 to 10 ms | SM-synchronous or free run |
| Standard servo drives, multi-axis robot | 250 µs to 2 ms | DC SYNC0 with CSP/CSV |
| High-speed motion, CNC, high-bandwidth force control | 62.5 to 250 µs | DC SYNC0 (device capability dependent) |
| Time-stamped sensing, camera triggering | Application-dependent | DC with latch/SYNC outputs |

These are typical ranges only. Achievable values depend on device processing limits, master performance, and number of nodes.

**Architecture practices**

- Place the DC **reference clock** on a device close to the master and with a stable oscillator, and keep all motion drives in DC mode with identical cycle and shift settings.
- Set the SYNC0 cycle equal to the master control cycle. The drives' internal position and current loops run faster and interpolate between setpoints.
- Verify **expected WKC** each cycle, and design a defined reaction (stop, safe state) for repeated mismatches.
- Use **cable redundancy** for critical cells, and **hot connect** for tool changers or mobile attachments.
- Keep Ethernet segments **dedicated**. Connect IT networks through a gateway or a master with a second NIC, not through a bridge to the EtherCAT segment.
- Combine safety and motion on the same line using FSoE, but validate safety response times, including worst-case cycle and watchdog settings.
- For acyclic parameterization during operation, limit mailbox traffic so it does not delay cyclic datagrams.

**Commissioning checklist**

1. Check cabling, shields, link LEDs, and connector seating (M8/M12/RJ45).
2. Run a bus scan and compare discovered devices with the expected configuration (vendor ID, product code, revision).
3. Import ESI files and generate or update the network configuration (ENI).
4. Bring all slaves to Pre-Op, apply parameters, then Safe-Op.
5. Verify DC: delays plausible, system time differences small and stable, SYNC0 running, no sync error flags.
6. Move to Operational. Confirm WKC equals expected value and AL states are stable.
7. Measure cycle jitter and the missed-event counters under load (graphics, networking, logging).
8. Test fault behavior: cable pull, device power loss, master stop. Verify watchdog and safe-state reactions.
9. Validate safety functions end to end.
10. Archive the configuration and device parameters.

### 11. Security Considerations

EtherCAT itself does not provide authentication or encryption on the cyclic network. Any device attached to the segment can inject frames, so protection relies on architecture:

- Restrict **physical access** to the segment and open ports.
- Keep EtherCAT segments **isolated** from enterprise networks. Gateways (EoE, UDP-encapsulated access, or the master's second interface) should sit behind a firewall.
- Disable unused remote services on the master (web, ADS/AoE routes, engineering ports) and use authenticated engineering access.
- Use firmware signing and controlled FoE updates where devices support them.
- ETG publishes security guidance. Consult the current ETG documents and the IEC 62443 framework for zone/conduit design.

**Conclusion**

EtherCAT achieves high determinism and bandwidth efficiency by processing a single summation frame in hardware as it passes through each slave. The ESC with its FMMUs and SyncManagers gives each device consistent, bit-granular access to the shared process image, and the ring-based logical topology keeps timing predictable. Distributed Clocks add a common nanosecond time base by measuring propagation delays, writing offsets, and continuously compensating oscillator drift. This lets all slaves act at identical system times even though the frame reaches them at different moments and the master's send time jitters. For robotics and automation designers, the main tasks are to choose a cycle and SYNC0 shift that leave adequate margin for frame transit and master jitter, to keep the reference clock and DC configuration consistent across all motion devices, and to verify the design by measurement, since real delays, jitter, and limits depend on the specific ESCs, masters, and cabling.

**Related Topics**

- EtherCAT master implementation on real-time Linux (PREEMPT_RT, NIC drivers, zero-copy networking)
- CiA 402 drive profile and cyclic synchronous modes (CSP, CSV, CST) in multi-axis robot control
- CoE object dictionary, PDO mapping, and ESI/ENI file authoring
- Safety over EtherCAT (FSoE) black-channel protocol and safety response time calculation
- EtherCAT cable redundancy, hot connect, and master redundancy designs
- EtherCAT P, EtherCAT G/G10, and EoE/network integration
- IEEE 1588 PTP and TSN compared with EtherCAT Distributed Clocks
- ETG.1500 master conformance and ETG conformance test tool (CTT)
- Wireshark analysis of EtherCAT frames and ESC error counters
- Industrial network security zoning (IEC 62443) for EtherCAT cells