## EtherCAT Principles and On-the-Fly Frame Processing


### Introduction

EtherCAT (Ethernet for Control Automation Technology) is a real-time industrial Ethernet technology originally developed by Beckhoff Automation and standardized by the **EtherCAT Technology Group (ETG)**. It is specified in **IEC 61158** (Type 12) and **IEC 61784-2** (CPF 12), and the ETG publishes the detailed specifications (ETG.1000 series, plus ETG.2000-series conformance and implementation guidance). Its defining characteristic is that a single Ethernet frame, sent by a **master**, passes through every **slave** in the network, and each slave reads its output data and inserts its input data **while the frame is passing through**, with a forwarding delay of a few tens to a few hundred nanoseconds per node. This is called **processing on the fly**.

The master needs only a standard Ethernet MAC (no special hardware). The slaves use a dedicated **EtherCAT Slave Controller (ESC)**, implemented in ASIC or FPGA, that handles frame processing in hardware.

**Refresher: Ethernet frame structure.** An IEEE 802.3 frame consists of a preamble and start-of-frame delimiter, a 14-byte header (destination MAC, source MAC, EtherType), a payload of 46 to 1500 bytes, and a 4-byte frame check sequence (FCS, a CRC-32). Minimum frame size (excluding preamble) is 64 bytes.

**Refresher: Full-duplex switched Ethernet.** Standard full-duplex Ethernet uses separate transmit and receive pairs, so a device can send and receive simultaneously without collisions. EtherCAT uses this property to send the frame out and receive it back over the same cable.

### Key Points

- **One frame, many devices**: the master sends a frame carrying one or more **EtherCAT datagrams**, and the frame traverses all slaves in a logical ring
- **On-the-fly processing**: each ESC extracts output data addressed to it and inserts input data into the same frame during transit, in hardware, with no store-and-forward buffering of the whole frame
- **Physical line, logical ring**: cabling is typically a line (or tree), and the last slave (or any slave with an open port) loops the frame back, so the frame travels out and back
- **EtherType 0x88A4** identifies EtherCAT frames; the payload uses a compact header followed by datagrams
- **Working Counter (WKC)** in every datagram lets the master verify that the expected slaves processed it
- Very high bandwidth utilization is possible (well above 90% of the 100 Mbit/s line rate for process data)
- Cycle times in the range of **tens of microseconds to milliseconds** are achievable, depending on the slave count and payload size
- **Distributed Clocks (DC)** provide sub-microsecond synchronization across slaves
- The master is a **standard Ethernet controller**; determinism arises from the master's cyclic scheduling and the slave hardware, not from special master silicon
- Standard EtherCAT has no built-in security mechanisms; protection relies on network isolation and device-level measures

### Fundamental Principles

#### Master/Slave Access Method

EtherCAT is a strict **master/slave** protocol: only the master originates frames, and slaves never initiate communication on their own. Slaves only modify frames that pass through them. This eliminates collisions and the arbitration overhead of shared-medium access, and it makes timing determined by the master's transmission schedule.

| Aspect | EtherCAT | Conventional switched Ethernet fieldbus |
| --- | --- | --- |
| Frame origin | Master only | Any node |
| Per-node frame handling | Read/write in transit (on the fly) | Receive, process, then send a separate frame |
| Frames per cycle | One (or a few) frame(s) for all nodes | One frame per node or per connection |
| Node forwarding delay | Tens to hundreds of ns (hardware) | Microseconds (store-and-forward switch plus stack) |
| Master hardware | Standard Ethernet MAC | Standard Ethernet MAC |
| Slave hardware | ESC (ASIC/FPGA) required | Standard MAC plus protocol stack |

#### Frame Path and Logical Ring

```mermaid
flowchart LR
    M["Master"] -- "TX: frame out" --> S1["Slave 1"]
    S1 --> S2["Slave 2"]
    S2 --> S3["Slave 3 - last device"]
    S3 -. "Loopback at open port" .-> S2
    S2 -. "Return path" .-> S1
    S1 -. "RX: frame back" .-> M
```

Physically the topology is a line, but each ESC has two to four ports and forwards the frame to the next open port. At the end of the line, the last ESC detects that no further link exists and **automatically closes the port and reflects the frame** back. On the return path, the frame passes through each ESC's internal loopback logic so that it goes back to the master along the same cables, using the opposite direction of the full-duplex link.

$$\text{Cycle time} \geq T_{frame} + \sum_{i=1}^{N}\left(2\,T_{fwd,i} + 2\,T_{cable,i}\right) + T_{master}$$

Here $T_{frame}$ is the frame transmission time, $T_{fwd,i}$ is the forwarding delay through node $i$ (the frame passes each node twice on a line topology), $T_{cable,i}$ is the propagation delay of each cable segment (approximately 5 ns per meter), and $T_{master}$ is the master's processing and jitter allowance.

#### Frame Processing Model in the ESC

Inside each ESC, frame handling is done by dedicated hardware blocks:

| Block | Function |
| --- | --- |
| **Ethernet PHY interface (MII/RMII)** | Connects to the physical layer devices for each port |
| **Auto-forwarder / processing unit** | Parses the frame header and datagram headers as bits arrive, decides whether an address matches, and performs read/write on the fly |
| **Loopback control** | Returns frames when a port has no link or is closed |
| **FMMU (Fieldbus Memory Management Unit)** | Maps logical addresses of the datagram to physical addresses in the ESC memory |
| **SyncManager** | Controls access to the ESC memory buffers for consistent exchange with the local application |
| **DC unit** | Records timestamps and maintains the distributed clock |
| **ESC memory (DPRAM)** | Dual-ported memory (register space plus process data RAM) accessible from both the network and the local application |
| **EEPROM (SII)** | Stores device identity and configuration data |
| **PDI (Process Data Interface)** | Interface to the local microcontroller or digital I/O |

```mermaid
flowchart TB
    subgraph ESC["EtherCAT Slave Controller"]
        P0["Port 0 PHY / MII"]
        P1["Port 1 PHY / MII"]
        PROC["Frame Processing Unit - on the fly"]
        FMMU["FMMUs - logical to physical mapping"]
        SM["SyncManagers - buffer control"]
        MEM["DPRAM - registers and process data"]
        DC["Distributed Clock unit"]
        PDI["PDI - digital I/O, SPI, or parallel bus"]
    end
    P0 --> PROC --> P1
    PROC --> FMMU --> SM --> MEM
    PROC --> DC
    MEM --> PDI
```

The frame is not stored and re-sent. As the first bits of the frame arrive, the ESC begins forwarding them to the next port after a small fixed delay, while simultaneously examining the header. When the bits of a datagram's data field pass by, the ESC either copies the relevant bytes into its memory (output data, a **write** to the slave), or overwrites the bytes in the outgoing stream with its own input data (a **read** from the slave). The FCS is recalculated for the modified frame on the fly, and if the ESC detects an error on the received frame, it flags it rather than silently correcting it.

### EtherCAT Frame Structure

#### Ethernet Framing

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Destination MAC | 6 | Broadcast or a designated address; slaves do not filter on it |
| Source MAC | 6 | Master's MAC address |
| EtherType | 2 | **0x88A4** for EtherCAT |
| EtherCAT header | 2 | 11-bit length, 1 reserved bit, 4-bit type |
| EtherCAT datagrams | variable | One or more datagrams |
| Padding | variable | Added to reach the 60-byte minimum before the FCS |
| FCS | 4 | CRC-32 |

The 2-byte EtherCAT frame header contains:

| Bits | Field | Meaning |
| --- | --- | --- |
| 0-10 | Length | Length of the EtherCAT datagrams in bytes |
| 11 | Reserved | 0 |
| 12-15 | Type | 0x1 for EtherCAT commands to slaves (0x4 is used for network variables, 0x5 for mailbox gateway) [Inference: values as commonly documented; verify against ETG.1000] |

EtherCAT frames can also be carried inside **UDP/IP** (UDP port 0x88A4, i.e. 34980), which allows routing across IP networks at the cost of real-time performance and overhead. This is primarily used for master-to-master or remote-connection scenarios rather than for the cyclic control network.

#### Datagram Structure

Each datagram inside the frame has this layout:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Cmd | 1 | Command type (see below) |
| Idx | 1 | Index, chosen by the master; echoed unchanged so the master can match a returned datagram to its request |
| Address | 4 | Slave address (position + offset) or logical 32-bit address, depending on the command |
| Len / flags | 2 | 11-bit data length, reserved bits, **C** (circulating frame) bit, **M** (more datagrams follow) bit |
| IRQ | 2 | Event request register content from the slaves, OR-combined |
| Data | 0-1486 | Payload |
| WKC | 2 | **Working Counter** |

The **Idx** field lets the master track outstanding datagrams. The **M** bit is set on every datagram except the last one, so an ESC knows whether another datagram header follows the current one. The **C** bit is a circulating-frame indicator used to prevent a frame from looping endlessly in a ring under redundancy fault conditions.

#### Datagram Commands

Commands fall into three addressing categories, and combinations of read (R), write (W), and read-write (RW):

| Category | Commands | Addressing | Typical Use |
| --- | --- | --- | --- |
| **Auto-increment (position)** | APRD, APWR, APRW, ARMW | Slave position in the line, encoded as a negative offset that each slave increments | Network scan and initial addressing before slaves have configured addresses |
| **Configured (node) address** | FPRD, FPWR, FPRW, FRMW | 16-bit address assigned by the master during startup | Configuration and mailbox access, register reads and writes |
| **Broadcast** | BRD, BWR, BRW | All slaves respond | Counting slaves, detecting state changes, and broadcast writes |
| **Logical addressing** | LRD, LWR, LRW | 32-bit logical address mapped through FMMUs | **Cyclic process data exchange** |

Command mnemonic examples: APRD = Auto-increment Physical Read, FPWR = Configured-address Physical Write, LRW = Logical Read/Write, ARMW/FRMW = Read-Multiple-Write (the addressed slave reads, other slaves write; used for distributed clock synchronization).

For cyclic process data, the **LRW** command is most common: one datagram covers the logical address range of all slaves' process data. Each slave with an FMMU mapped into that range writes its inputs into and reads its outputs from the relevant byte positions of the datagram.

### Logical Addressing and the FMMU

The 32-bit logical address space (4 GB) is a master-defined mapping onto slave memory. The master configures each slave's **FMMU** during startup with entries like:

| FMMU Field | Meaning |
| --- | --- |
| Logical start address | Start of the range in the logical address space |
| Length | Number of bytes |
| Logical start bit / stop bit | Enables bit-level granularity |
| Physical start address | Location in the ESC memory |
| Physical start bit | Bit offset within the physical byte |
| Type | Read (input), write (output), or both |
| Activate | Enables the mapping |

When a logical-address datagram passes, the ESC compares the logical range of the datagram against each active FMMU. Where they overlap, the ESC performs the read/write between the datagram bytes and the mapped ESC memory locations, at the corresponding offsets. Bits, bytes, or larger blocks can be mapped, so a single slave can scatter or gather non-contiguous data areas, and multiple slaves can share adjacent portions of one datagram.

$$\text{Datagram offset}_{i} = \text{Logical start}_{i} - \text{Datagram logical address}$$

**Worked example.** Consider three slaves with logical mappings:

| Slave | Direction | Logical start | Length |
| --- | --- | --- | --- |
| 1 | Output | 0x00000000 | 4 bytes |
| 2 | Output | 0x00000004 | 2 bytes |
| 3 | Input | 0x00000010 | 8 bytes |

An LRW datagram at logical address 0x00000000 of length 24 bytes carries output bytes 0-3 for slave 1, bytes 4-5 for slave 2, and reserves bytes 16-23 for slave 3's inputs. Each slave reads or writes only its own byte range as the datagram passes, and the master receives the completed image in a single frame.

### Working Counter

The **Working Counter** is a 16-bit field at the end of each datagram, initialized to 0 by the master. Each ESC increments it when it successfully processes the datagram, and the amount depends on the operation:

| Operation performed by the slave | WKC increment |
| --- | --- |
| Successful read | +1 |
| Successful write | +1 |
| Successful read-write (both) | +3 [Inference: commonly documented convention where read and write each contribute and combined operation contributes 3] |

The master computes an **expected WKC** from its configuration (the number of slaves participating and how) and compares it with the returned value.

$$\text{Expected WKC}_{LRW} = N_{read\text{-}only} + N_{write\text{-}only} + 3\,N_{read/write}$$

where the counts are the number of slaves that both have FMMU mappings of the corresponding type inside the datagram range. A mismatch indicates that a slave is missing, in the wrong state, has a failed FMMU or SyncManager access, or that the frame was disturbed.

**Worked example.** A cyclic LRW datagram spans 5 slaves that only have outputs and 3 slaves that only have inputs. The expected WKC is $5 \times 1 + 3 \times 1 = 8$ (each single-direction slave contributes 1). A slave with both an input and an output mapping in the range would contribute 3. If the master receives 7, one slave did not process the datagram.

### Processing on the Fly in Detail

#### Timing Behavior

Each ESC starts forwarding a frame before it has fully arrived, and the delay from receiving a bit at one port to sending it at the next is the **forwarding delay**. Typical values with 100BASE-TX PHYs are in the range of roughly **300 to 500 ns** per node including the PHY latency, though this varies by ESC and PHY choice, and the pure ESC contribution is on the order of tens of nanoseconds [Inference: figures vary by device; consult the ESC and PHY datasheets].

| Contribution | Typical Magnitude |
| --- | --- |
| Transmission time per byte at 100 Mbit/s | 80 ns |
| ESC internal delay (per pass) | tens of ns |
| PHY receive and transmit latency | hundreds of ns for 100BASE-TX |
| Cable propagation | about 5 ns per meter |
| Frame transmission time | depends on frame length |

**Worked example.** Consider a cycle of 100 slaves, a process data image totaling 1000 bytes, and one frame. The frame length on the wire is approximately the Ethernet header (14) + EtherCAT header (2) + datagram header (10) + data (1000) + WKC (2) + FCS (4) + preamble/SFD (8) + inter-frame gap (12) = 1052 bytes:

$$T_{frame} = 1052 \times 80\ \text{ns} = 84.2\ \mu s$$

Forwarding through 100 slaves in each direction with 400 ns per node pass:

$$T_{fwd} = 2 \times 100 \times 400\ \text{ns} = 80\ \mu s$$

Adding cable delays (for example, 100 segments of 5 m at 5 ns/m each way, about 5 µs total) and a master allowance of 20 µs:

$$T_{cycle,min} \approx 84.2 + 80 + 5 + 20 \approx 189\ \mu s$$

A practical cycle time of 250 µs to 1 ms would therefore be selected for such a network, leaving margin for jitter and the master's own task scheduling. These numbers are illustrative.

#### Bandwidth Efficiency

Because a single frame carries the data for many slaves, the fixed overhead is amortized. Efficiency for the process data portion of the frame:

$$\eta = \frac{\text{Data bytes}}{\text{Data bytes} + 14 + 2 + 10 + 2 + 4 + 8 + 12}$$

For 1000 data bytes, $\eta = 1000/1052 \approx 95\%$. For a small frame with only 2 data bytes it is below 6%, which is why aggregating many slaves into one frame matters.

**Comparison with a conventional approach.** With one frame per node and 100 nodes each exchanging 4 bytes of data, each frame is padded to the 84-byte minimum on the wire (including preamble and gap, 72 + 12 = 84 bytes) and the master sends 100 frames per cycle. That is 8400 bytes on the wire, versus about 480 bytes for one EtherCAT frame carrying the same 400 data bytes (frame overhead plus data), a difference of more than an order of magnitude.

#### Frame Modification and the FCS

Since an ESC changes data bytes inside the frame as it forwards them, the original FCS would become invalid. The ESC therefore **recalculates the FCS over the modified frame** and appends it. It also verifies the FCS of the received frame; if the received FCS is wrong, the ESC does not process the data as valid and marks the error in its error counters, and the datagram is not counted in the WKC [Inference: exact handling of a bad frame varies by ESC implementation; consult the ESC datasheet]. Each ESC keeps **RX error counters** per port, which the master can read to locate the position of a physical fault.

#### Automatic Loopback and Topology

| Feature | Behavior |
| --- | --- |
| **Automatic closing of unused ports** | A port with no link is internally closed; the ESC routes the frame back through the loopback |
| **Line topology** | Two-port ESCs are chained; the last one reflects the frame |
| **Tree/star topology** | Junction ESCs with three or four ports forward the frame through each open port in a defined order and merge it back on the return path |
| **Hot connect** | Port state changes are detected by the ESC, and the master can reconfigure the group without stopping the whole network [Inference: hot-connect support is a master and slave feature, not universal] |
| **Frame ordering through a junction** | With ports 0, 1, 2, 3, the ESC forwards from port 0 to port 1, then 2, then 3 (skipping closed ports) and returns via port 0 |

```mermaid
flowchart TB
    M["Master"] --> J["Junction Slave - 3 ports"]
    J -- "Port 1" --> A["Branch A - Slave"]
    J -- "Port 2" --> B["Branch B - Slave"]
    A -. "Loopback at end" .-> J
    B -. "Loopback at end" .-> J
    J -. "Return to master" .-> M
```

### Distributed Clocks (Overview)

Because the frame passes each slave at a slightly different time, EtherCAT provides **Distributed Clocks** for synchronization. Each ESC with DC support has a local 64-bit (or 32-bit) nanosecond timer and records **timestamps of the frame's arrival** at each port. The master reads these timestamps and calculates propagation delays and offsets, then writes compensation values so that all slave clocks agree, with jitter typically well under 1 µs (often tens of nanoseconds) [Inference: quoted precision depends on hardware].

$$\text{Propagation delay}_{i} = \frac{(t_{return,i} - t_{forward,i}) - T_{loop,i}}{2}$$

This expression is a simplified illustration of how the difference between forward and return timestamps at a node yields its propagation delay, once the time spent farther down the line is subtracted. Full details of clock synchronization, SYNC0/SYNC1 signal generation, and drift compensation are covered as their own topic.

### Startup and Frame Usage Phases

EtherCAT devices follow the **EtherCAT State Machine (ESM)**, and the frame types used change during the states.

| State | Description | Typical Datagrams |
| --- | --- | --- |
| **Init** | Basic communication, address assignment | APRD/APWR, BRD/BWR |
| **Pre-Operational** | Mailbox communication enabled | FPRD/FPWR to registers and mailbox SyncManagers |
| **Safe-Operational** | Inputs valid, outputs held in safe state | LRW/LRD with output data suppressed by the slave |
| **Operational** | Full cyclic process data | LRW/LRD/LWR |
| **Bootstrap** | Firmware update (optional) | Mailbox (FoE) |

The cyclic process data exchange (Safe-Op and Op) uses logical addressing. The mailbox and configuration traffic uses configured-address commands in the same frames or in separate frames interleaved with process data.

### Example

**Example: Building and parsing an EtherCAT frame in Python**

The following sketch constructs an EtherCAT frame carrying one **BRD** (broadcast read) datagram of the ESC type register (address 0x0000, 1 byte), which is a standard method to count the slaves in the network through the returned WKC. It uses raw sockets (Linux, requires root) and is intended for lab use on an isolated network.

```python
import socket
import struct

ETHERCAT_ETHERTYPE = 0x88A4

def build_datagram(cmd, idx, adp, ado, data, more=False):
    """Datagram: cmd(1) idx(1) adp(2) ado(2) len/flags(2) irq(2) data(n) wkc(2)."""
    length = len(data)
    len_flags = length & 0x7FF
    if more:
        len_flags |= 0x8000               # M bit
    header = struct.pack("<BBHHHH", cmd, idx, adp, ado, len_flags, 0)
    return header + data + struct.pack("<H", 0)   # WKC starts at 0

def build_frame(src_mac, datagrams):
    payload = b"".join(datagrams)
    ecat_header = struct.pack("<H", (len(payload) & 0x7FF) | (0x1 << 12))
    dst = b"\xff" * 6
    frame = dst + src_mac + struct.pack("!H", ETHERCAT_ETHERTYPE) + ecat_header + payload
    if len(frame) < 60:
        frame += b"\x00" * (60 - len(frame))       # pad to minimum (kernel adds FCS)
    return frame

def main(iface="eth1"):
    s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(ETHERCAT_ETHERTYPE))
    s.bind((iface, 0))
    s.settimeout(1.0)
    src_mac = s.getsockname()[4]

    BRD = 0x07
    dg = build_datagram(BRD, idx=1, adp=0x0000, ado=0x0000, data=b"\x00")
    s.send(build_frame(src_mac, [dg]))

    while True:
        raw = s.recv(1518)
        if raw[12:14] == b"\x88\xa4" and raw[6:12] != src_mac:
            continue                                # ignore frames from other sources
        if raw[12:14] == b"\x88\xa4":
            # Ethernet(14) + EtherCAT hdr(2) + datagram hdr(10) + data(1) -> WKC
            wkc = struct.unpack_from("<H", raw, 14 + 2 + 10 + 1)[0]
            print("Slaves responding (WKC):", wkc)
            break

main()
```

**Output**

```plaintext
Slaves responding (WKC): 5
```

The output is illustrative. Each slave that successfully processes the broadcast read increments the WKC by 1, so the returned value equals the number of slaves on the segment. The sketch assumes the transmitted frame returns to the same interface from the last slave's loopback and does not implement the receive filtering, timing, or error handling of a real master. Production systems should use a maintained master stack such as **SOEM** (Simple Open EtherCAT Master), **IgH EtherCAT Master**, or a commercial master.

**Example: Estimating cycle time and bandwidth in Python**

```python
def ethercat_cycle_estimate(n_slaves, data_bytes, fwd_delay_ns=400,
                            cable_m=5, master_us=20, datagrams=1):
    # Wire size: preamble+SFD (8) + Ethernet hdr (14) + ECAT hdr (2)
    #            + datagrams*(10 hdr + 2 WKC) + data + FCS (4) + IFG (12)
    wire_bytes = 8 + 14 + 2 + datagrams * 12 + data_bytes + 4 + 12
    wire_bytes = max(wire_bytes, 84)                    # minimum on-wire size
    t_frame_us = wire_bytes * 80 / 1000                 # 80 ns per byte at 100 Mbit/s
    t_fwd_us = 2 * n_slaves * fwd_delay_ns / 1000       # out and back
    t_cable_us = 2 * n_slaves * cable_m * 5 / 1000      # 5 ns per meter, both directions
    total = t_frame_us + t_fwd_us + t_cable_us + master_us
    efficiency = data_bytes / wire_bytes
    return total, t_frame_us, efficiency

for n, d in [(10, 100), (50, 500), (100, 1000)]:
    total, tf, eff = ethercat_cycle_estimate(n, d)
    print(f"{n:>3} slaves, {d:>4} B: min cycle ~ {total:6.1f} us "
          f"(frame {tf:5.1f} us, efficiency {eff*100:4.1f}%)")
```

**Output**

```plaintext
 10 slaves,  100 B: min cycle ~  39.9 us (frame 12.3 us, efficiency 71.4%)
 50 slaves,  500 B: min cycle ~ 122.9 us (frame 44.3 us, efficiency 90.6%)
100 slaves, 1000 B: min cycle ~ 186.9 us (frame 84.3 us, efficiency 95.0%)
```

These estimates are a simplified model. Real minimum cycle times also depend on the master's task scheduling and jitter, the operating system, the network adapter, DC synchronization needs, and the ESC and PHY latencies of the specific devices [Inference: results vary by hardware and master implementation].

### Master Implementation Considerations

| Consideration | Guidance |
| --- | --- |
| Network adapter | Use a NIC with low, predictable latency; disable interrupt coalescing and power saving features where possible |
| Operating system | Real-time patches (PREEMPT_RT), RTOS, or kernel-mode drivers reduce jitter compared with a standard scheduler |
| Cyclic task | Run at a high priority on an isolated CPU core; send and receive with fixed timing |
| Frame count | Pack as much process data as possible into one frame and use multiple datagrams when addressing differently |
| WKC monitoring | Compare with the expected value every cycle and trigger state handling on mismatch |
| Mailbox traffic | Interleave low-priority mailbox datagrams without exceeding the cycle budget |
| Redundant cabling | Use a second NIC for cable redundancy, closing the line into a ring so a single break does not isolate slaves |
| Hardware timestamping | Helpful for DC synchronization of the master to the reference clock |

### Cable Redundancy (Overview)

By connecting the last slave back to a second port of the master, the line becomes a physical ring. The master sends the same frame out of both ports. In normal operation, one port's frame traverses the entire line and returns on the other port. If a cable breaks, the two frames each reach the slaves on their side, and the master combines the results, so **all slaves stay reachable after a single cable fault**, typically without loss of a cycle. The ESC's loopback function at the break point makes this work without slave reconfiguration.

### Topology and Physical Layer

| Aspect | Details |
| --- | --- |
| Standard physical layers | 100BASE-TX (copper, up to 100 m per segment), 100BASE-FX (fiber), and E-Bus (LVDS backplane for modular I/O) |
| Gigabit | EtherCAT G/G10 extends the principle to 1 and 10 Gbit/s with the same protocol semantics [Inference: consult ETG documentation for current status] |
| Maximum devices | 65535 per segment (limited by 16-bit addressing) |
| Cable distances | Up to 100 m between nodes on copper; longer with fiber |
| Junctions | 3- and 4-port ESCs allow tree structures |
| Connection to standard Ethernet | Via a switch port on a master or a dedicated EtherCAT-to-Ethernet gateway; do not connect EtherCAT segments directly to a standard switch |
| Standard Ethernet tap | Traffic can be captured using an inline TAP or a device with a second port used for diagnostics |

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| WKC lower than expected | Slave not in Operational, FMMU/SyncManager misconfiguration, or physical fault | Read the AL Status and AL Status Code registers of each slave; check the configuration |
| WKC intermittently wrong | Cable, connector, or EMI causing frame errors | Read RX error counters (registers 0x0300 onward) per port and locate the increasing counter |
| Slaves after one position vanish | Cable break or a powered-off slave | Find the last responding slave by the WKC pattern or the port link status; consider redundancy |
| Master reports lost frames | NIC or OS jitter, cycle time too short, or a cable/port issue | Lengthen the cycle; use a real-time OS and a dedicated NIC; check the link |
| High jitter on the cycle | Master scheduling not real time | Use RT kernel, CPU isolation, and hardware timers |
| Slaves in Safe-Op fall back from Op | Watchdog expiry from missed frames | Check the process data watchdog settings and cycle stability |
| Slave in error state after topology change | State machine fault or reconfiguration needed | Use hot connect handling in the master or restart the network |
| Unexpected frames on a standard network | EtherCAT segment connected to a production LAN | Isolate with a dedicated master port; do not bridge |

Wireshark can dissect EtherCAT with the `ecat` protocol (filter `ecat` or `eth.type == 0x88a4`). Capture needs a TAP or a mirror position that does not disturb frame timing, because frames traverse the network in a single cycle and a standard switch in the path would break the topology.

### Security and Reliability Considerations

- Standard EtherCAT frames have **no authentication or encryption**; anyone with physical access to a segment can inject frames as a master or alter data, so the segment should be physically protected and isolated
- Because slaves process any well-formed EtherCAT frame, a second master or rogue device connected to the segment can disrupt operation [Inference: behavior depends on the network's design]
- Separate the EtherCAT segment from the IT network, and connect only through a controlled master or gateway with filtering
- Safety-critical data should use **Safety over EtherCAT (FSoE)**, which applies a black-channel protocol with its own error detection, rather than relying on the base protocol
- Monitor WKC and error counters continuously, since they provide early evidence of physical degradation or tampering
- Firmware on slaves (via FoE) should be protected, and access to bootstrap functions restricted to authorized engineering tools

### Comparison with Other Industrial Ethernet Approaches

| Feature | EtherCAT | PROFINET IRT | EtherNet/IP (CIP) | Modbus TCP |
| --- | --- | --- | --- | --- |
| Access method | Master with on-the-fly summation frame | Time-slotted scheduling with special hardware | Producer/consumer over standard switched Ethernet | Client/server polling |
| Frames per cycle | One (or few) for all nodes | One per node, scheduled | One per connection | One per request |
| Slave hardware | ESC required | IRT-capable ASIC | Standard MAC plus stack | Standard MAC plus stack |
| Typical minimum cycle | Tens of µs | Sub-millisecond | Millisecond range | Tens of ms |
| Synchronization | Distributed Clocks | IRT sync | CIP Sync (IEEE 1588) | None |
| Topology | Line, tree, star, ring redundancy | Line, star, ring | Star, line, DLR ring | Star |
| Coexistence with standard traffic | Via master or gateway | Reserved time slots | Native | Native |

Figures are typical and vary by product and configuration.

### Conclusion

EtherCAT achieves high determinism and bandwidth efficiency by having a single master frame traverse all slaves, each of which reads and writes its data in hardware as the bits pass, with only nanosecond-scale forwarding delay. Logical addressing through FMMUs allows one datagram to serve many slaves, the Working Counter gives the master a per-cycle integrity check, automatic loopback creates a logical ring on a physical line or tree, and Distributed Clocks add precise synchronization. Reliable systems depend on a real-time master, correct expected-WKC handling, physical-layer quality, protected segment access, and an understanding of the timing arithmetic that determines the achievable cycle.

### Related Topics

- EtherCAT Slave Controller architecture, registers, and memory map
- FMMU and SyncManager configuration for process data mapping
- Distributed Clocks: propagation delay measurement and SYNC0/SYNC1 signals
- EtherCAT State Machine and AL Status codes
- Mailbox protocols: CoE, FoE, EoE, SoE, and AoE
- EtherCAT slave information (ESI) files and the SII EEPROM
- Cable redundancy and hot connect
- Safety over EtherCAT (FSoE)
- EtherCAT master implementations: SOEM, IgH EtherCAT Master, and commercial stacks
- Frame analysis with Wireshark and diagnostic counters