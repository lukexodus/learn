## EtherCAT Frame Structure and Datagrams


An EtherCAT frame carries process data and mailbox traffic in a compact, hardware-processed format. Each EtherCAT Slave Controller (ESC) reads and writes datagram contents "on the fly" while the frame passes through. Understanding the frame layout, the datagram header, the command set, addressing, and the Working Counter is essential for building masters, analyzing captures, and diagnosing faults. The normative definitions are in IEC 61158-4-12 and ETG.1000.4; this document summarizes them, and field-level details should be verified against the current specification.

### Protocol Layering

**Key Points**

- EtherCAT uses standard IEEE 802.3 Ethernet framing; no changes to the MAC layer are required on the master side.
- The EtherCAT payload is identified by **EtherType 0x88A4**.
- An EtherCAT frame contains a 2-byte EtherCAT header followed by one or more datagrams.
- EtherCAT can also be transported inside UDP/IP (UDP port **0x88A4**, i.e., 34980) so that it can cross IP routers. This mode is not used for hard real-time segments because it adds processing overhead, and slaves need a UDP-capable ESC or gateway to handle it.
- Slaves do not have MAC or IP addresses at the EtherCAT layer; addressing is done inside datagrams.

### Ethernet Frame Layout

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble + SFD | 8 | Physical layer synchronization (not part of the MAC frame proper) |
| Destination MAC | 6 | Typically broadcast `FF:FF:FF:FF:FF:FF`, though the ESC does not evaluate it in the standard forwarding mode |
| Source MAC | 6 | Master NIC address (ESCs may modify bits of it, see notes below) |
| (Optional) VLAN tag | 4 | 802.1Q tag, permitted |
| EtherType | 2 | `0x88A4` |
| EtherCAT header | 2 | Length, reserved bit, type |
| Datagram 1 ... N | variable | One or more EtherCAT datagrams |
| Padding | 0-n | Added so the frame reaches the Ethernet minimum of 60 bytes (excluding FCS) |
| FCS | 4 | CRC-32, recalculated by each ESC when it modifies the frame |
| Inter-frame gap | 12 | Minimum idle time (physical layer) |

**Notes**

- Because every ESC that modifies datagram content must recompute the FCS, the frame check sequence remains valid end-to-end. ESCs check the incoming FCS and, on error, increment an error counter and mark the frame so the master can detect corruption.
- The destination MAC is commonly set to broadcast. Some masters use a different value when frames traverse an EtherCAT-unaware bridge or switch. [Inference: exact ESC handling of source MAC bits varies; ESCs may set a bit in the source MAC to mark a frame as having been processed, which helps the master distinguish sent frames from returned frames on the same port.]

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" font-family="sans-serif" font-size="12">
<title>EtherCAT Frame Layout (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">EtherCAT Ethernet Frame Layout (svg_diagram)</text>
<rect x="10" y="40" width="80" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="50" y="62" text-anchor="middle">Dest MAC</text>
<text x="50" y="78" text-anchor="middle">6 B</text>
<rect x="90" y="40" width="80" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="130" y="62" text-anchor="middle">Src MAC</text>
<text x="130" y="78" text-anchor="middle">6 B</text>
<rect x="170" y="40" width="80" height="50" fill="#fef9c3" stroke="#854d0e" />
<text x="210" y="62" text-anchor="middle">EtherType</text>
<text x="210" y="78" text-anchor="middle">0x88A4</text>
<rect x="250" y="40" width="80" height="50" fill="#fce7f3" stroke="#9d174d" />
<text x="290" y="62" text-anchor="middle">ECAT Hdr</text>
<text x="290" y="78" text-anchor="middle">2 B</text>
<rect x="330" y="40" width="130" height="50" fill="#dcfce7" stroke="#166534" />
<text x="395" y="62" text-anchor="middle">Datagram 1</text>
<text x="395" y="78" text-anchor="middle">10 B hdr + data + 2 B WKC</text>
<rect x="460" y="40" width="130" height="50" fill="#dcfce7" stroke="#166534" />
<text x="525" y="62" text-anchor="middle">Datagram 2 ... N</text>
<text x="525" y="78" text-anchor="middle">same structure</text>
<rect x="590" y="40" width="70" height="50" fill="#f3f4f6" stroke="#374151" />
<text x="625" y="62" text-anchor="middle">Padding</text>
<text x="625" y="78" text-anchor="middle">(if needed)</text>
<rect x="660" y="40" width="70" height="50" fill="#fee2e2" stroke="#991b1b" />
<text x="695" y="62" text-anchor="middle">FCS</text>
<text x="695" y="78" text-anchor="middle">4 B</text>
<text x="380" y="130" text-anchor="middle" fill="#444">Header fields are little-endian; the frame is processed by each ESC as it streams through</text>
<text x="380" y="150" text-anchor="middle" fill="#444">Minimum Ethernet payload is 46 B, so short EtherCAT frames are padded</text>
</svg>

### EtherCAT Header (2 bytes)

The EtherCAT header directly follows the EtherType and describes the datagram area.

| Bits | Field | Description |
| --- | --- | --- |
| 0-10 | Length | Total length in bytes of all datagrams following the header (11 bits) |
| 11 | Reserved | Set to 0 |
| 12-15 | Type | Protocol type: `1` = EtherCAT datagrams (commands to slaves); other values are used for network variables and mailbox gateway traffic |

- The 11-bit length field limits the datagram area to 2047 bytes, but the maximum Ethernet payload of 1500 bytes is the practical bound for standard frames.
- Multi-byte fields in EtherCAT headers and datagrams are transmitted **little-endian** (least significant byte first).

**Header interpretation example**

A header value of `0x1030` (little-endian bytes `30 10`):

$$\text{Length} = 0x1030 \,\&\, 0x07FF = 0x030 = 48\ \text{bytes}, \quad \text{Type} = (0x1030 \gg 12) = 1$$

so the frame carries 48 bytes of EtherCAT datagrams.

### Datagram Structure

Each datagram has a **10-byte header**, a **data field**, and a **2-byte Working Counter (WKC)**.

| Field | Size | Description |
| --- | --- | --- |
| Cmd | 1 byte | Command code (see command table) |
| Idx | 1 byte | Index set by the master, used to match responses to requests; not modified by slaves |
| Address | 4 bytes | Slave and memory address (two 16-bit parts or a 32-bit logical address, depending on command) |
| Len | 11 bits | Length of the data field in bytes |
| R | 3 bits | Reserved, set to 0 |
| C | 1 bit | Circulating frame flag (used to detect frames looping in a ring; set by the first ESC that sees a frame with a redundancy loop) |
| M | 1 bit | More datagrams follow: `1` if another datagram is in the frame, `0` for the last |
| IRQ | 2 bytes | Event request: ESCs OR their AL event/interrupt bits into this field |
| Data | 0 to n bytes | Payload; length given by Len |
| WKC | 2 bytes | Working Counter |

The Len, R, C, and M fields together occupy a 16-bit word: bits 0-10 Len, bits 11-13 reserved, bit 14 C (Circulating), bit 15 M (More).

**Datagram size arithmetic**

$$L_{datagram} = 10 + L_{data} + 2$$

For a maximum-size standard frame, the data budget is approximately:

$$L_{data,max} \approx 1500 - 2 - 10 - 2 = 1486\ \text{bytes}$$

for a single-datagram frame (1500-byte Ethernet payload minus the EtherCAT header, datagram header, and WKC). [Inference: the value 1486 assumes no VLAN tag and a single datagram; every additional datagram costs 12 bytes of overhead.]

### Command Set

Commands are grouped by the addressing mode they use.

| Cmd | Code | Name | Addressing | Operation |
| --- | --- | --- | --- | --- |
| NOP | 0x00 | No operation | None | Slaves ignore it |
| APRD | 0x01 | Auto-increment physical read | Position | Read from the slave at the given position |
| APWR | 0x02 | Auto-increment physical write | Position | Write to the slave at the given position |
| APRW | 0x03 | Auto-increment physical read/write | Position | Read and write |
| FPRD | 0x04 | Configured address physical read | Node | Read from the slave with the given station address |
| FPWR | 0x05 | Configured address physical write | Node | Write to the slave with the given station address |
| FPRW | 0x06 | Configured address physical read/write | Node | Read and write |
| BRD | 0x07 | Broadcast read | All slaves | OR of all slave data is returned |
| BWR | 0x08 | Broadcast write | All slaves | Written by all slaves |
| BRW | 0x09 | Broadcast read/write | All slaves | Read and write |
| LRD | 0x0A | Logical memory read | Logical | Read via FMMU mapping |
| LWR | 0x0B | Logical memory write | Logical | Write via FMMU mapping |
| LRW | 0x0C | Logical memory read/write | Logical | Combined read and write, typical for cyclic process data |
| ARMW | 0x0D | Auto-increment read multiple write | Position | Read from one slave (by position), write to all others |
| FRMW | 0x0E | Configured address read multiple write | Node | Read from one slave (by station address), write to all others |

ARMW and FRMW are the commands normally used for **Distributed Clocks drift compensation**: the reference clock's system time is read and distributed to all following slaves in one pass.

### Addressing Modes in the Address Field

The 4-byte Address field is interpreted according to the command:

**Physical (position, node, broadcast) commands**

| Bytes | Field | Meaning |
| --- | --- | --- |
| 0-1 | ADP | Address Position (16 bit): auto-increment position or configured station address |
| 2-3 | ADO | Address Offset (16 bit): physical register or memory address inside the ESC |

**Logical commands**

The whole 32-bit field is a **logical address**. Each ESC compares it against its FMMU configuration; if a segment overlaps a configured FMMU window, data are read or written between the datagram and physical ESC memory.

- **Position (auto-increment) addressing**: ADP holds a negative number (0 for the first slave, 0xFFFF for the second, 0xFFFE for the third, and so on, i.e., $-position$). Each ESC increments ADP as the datagram passes; the ESC that sees ADP equal to 0 processes the datagram. Used mainly at startup, before station addresses are assigned.
- **Node (fixed) addressing**: ADP is the station address assigned by the master (via register 0x0010). Independent of topology order.
- **Broadcast**: Every ESC processes the datagram; ADP is ignored but incremented, and the WKC increments once per ESC.
- **Logical addressing**: 4 GB address space, mapped through FMMUs; a single datagram can serve many slaves.

### Working Counter (WKC)

The WKC is a 16-bit field at the end of each datagram. The master sends it as 0; each ESC that successfully processes the datagram increments it according to the command.

| Command class | Increment rule |
| --- | --- |
| Read commands (APRD, FPRD, BRD, LRD) | +1 if data were successfully read |
| Write commands (APWR, FPWR, BWR, LWR) | +1 if data were successfully written |
| Read/write commands (APRW, FPRW, BRW, LRW) | +1 if read succeeded, +2 if write succeeded, +3 if both |
| ARMW / FRMW | +1 for the successful read (the reading slave), +1 per slave that successfully writes (details depend on implementation) |

For a cyclic LRW datagram, the master computes:

$$WKC_{expected} = N_{in\text{-}only} \cdot 1 + N_{out\text{-}only} \cdot 2 + N_{in/out} \cdot 3$$

where each term counts slaves whose FMMUs cover the datagram for input only, output only, or both directions.

**Example**

A network has 3 slaves in one LRW datagram: a digital input terminal (inputs only), a digital output terminal (outputs only), and a drive (both).

$$WKC_{expected} = 1 + 2 + 3 = 6$$

If the master receives WKC = 4, at least one slave did not process its portion, for example because it is not in Safe-Op/Op, its FMMU is misconfigured, or a SyncManager was locked.

**Key Points**

- The master must compare the returned WKC with the expected value on **every** cycle.
- A WKC mismatch does not identify which slave failed; diagnostic reads (for example, of AL Status or error counters) are needed to localize the fault.
- ESCs increment the WKC only if the relevant FMMU is enabled and the SyncManager permits access.

### IRQ Field

The 16-bit IRQ field carries a summary of slave events. Each ESC ORs its AL Event Request register (or a subset) into the field when the datagram passes. The master can therefore detect events from any slave with one look at the returned datagram, without polling every slave. Not all masters use this feature.

### Multiple Datagrams per Frame

A single frame may hold several datagrams. This is common when:

- Cyclic process data (LRW) is sent together with an ARMW/FRMW for DC drift compensation.
- Acyclic mailbox polling (FPRD of the mailbox status) is piggybacked onto the cyclic frame.
- Multiple logical windows are addressed in separate datagrams.

The **M (More)** bit is set to 1 in all datagrams except the last. Each datagram has its own Idx and its own WKC. Because datagrams are self-contained, an ESC that cannot serve any of them still forwards the frame unchanged.

```mermaid
flowchart LR
    A[Ethernet Header<br/>EtherType 0x88A4] --> B[EtherCAT Header<br/>Length + Type]
    B --> C[Datagram 1<br/>LRW, M=1]
    C --> D[Datagram 2<br/>FRMW, M=1]
    D --> E[Datagram 3<br/>FPRD, M=0]
    E --> F[Padding if needed]
    F --> G[FCS]
```

### Worked Example: Decoding a Frame

Consider the following hex dump of an EtherCAT frame carrying one broadcast read (BRD) of register 0x0000 (ESC type/revision), sent by a master to a 2-slave network. (Illustrative values.)

```text
FF FF FF FF FF FF          Destination MAC (broadcast)
01 01 01 01 01 01          Source MAC (master)
88 A4                      EtherType (EtherCAT)
0E 10                      EtherCAT header: Length=0x00E=14, Type=1
07                         Cmd = BRD
00                         Idx = 0
00 00                      ADP = 0x0000
00 00                      ADO = 0x0000 (register 0x0000)
02 00                      Len=2, C=0, M=0 (bytes 02 00)
00 00                      IRQ = 0
xx xx                      Data (2 bytes, filled by slaves)
00 00                      WKC (initially 0)
```

**Decoding**

1. Header `0E 10` little-endian is `0x100E`: Length = `0x100E & 0x07FF = 14`, Type = `0x100E >> 12 = 1`.
2. The datagram length is $10 + 2 + 2 = 14$ bytes, which matches the header.
3. Cmd `0x07` is BRD, so every ESC processes the datagram.
4. After the frame returns, the WKC equals 2 (one increment per slave).
5. The master concludes 2 slaves are present. This is the standard "count the slaves" step at startup.

**Note:** This frame would be shorter than the 60-byte Ethernet minimum, so padding would be appended before the FCS.

### Building a Frame in Code

The following C sketch shows how a master might assemble a single-datagram LRW frame. It is illustrative; field packing, endianness handling, and NIC access differ per platform.

```c
#include <stdint.h>
#include <string.h>

#pragma pack(push, 1)
typedef struct {
    uint8_t  dst[6];
    uint8_t  src[6];
    uint16_t ethertype;      /* 0x88A4, network order on wire */
} eth_hdr_t;

typedef struct {
    uint16_t len_type;       /* bits 0-10 length, bit 11 reserved, bits 12-15 type */
} ecat_hdr_t;

typedef struct {
    uint8_t  cmd;
    uint8_t  idx;
    uint32_t address;        /* logical address for LRW */
    uint16_t len_flags;      /* bits 0-10 len, bit 14 C, bit 15 M */
    uint16_t irq;
} dg_hdr_t;
#pragma pack(pop)

/* Assumes a little-endian host; convert with helper macros otherwise. */
size_t build_lrw(uint8_t *buf, const uint8_t *src_mac,
                 uint32_t log_addr, const uint8_t *out, uint16_t len,
                 uint8_t idx)
{
    eth_hdr_t  *eth = (eth_hdr_t *)buf;
    ecat_hdr_t *eh  = (ecat_hdr_t *)(buf + sizeof(eth_hdr_t));
    dg_hdr_t   *dg  = (dg_hdr_t *)((uint8_t *)eh + sizeof(ecat_hdr_t));
    uint8_t    *dat = (uint8_t *)dg + sizeof(dg_hdr_t);

    memset(eth->dst, 0xFF, 6);
    memcpy(eth->src, src_mac, 6);
    eth->ethertype = (uint16_t)((0x88A4 >> 8) | (0x88A4 << 8)); /* to network order */

    uint16_t dg_len = (uint16_t)(sizeof(dg_hdr_t) + len + 2);   /* + WKC */
    eh->len_type = (uint16_t)((dg_len & 0x07FF) | (1u << 12));

    dg->cmd       = 0x0C;          /* LRW */
    dg->idx       = idx;
    dg->address   = log_addr;
    dg->len_flags = (uint16_t)(len & 0x07FF);   /* C=0, M=0 */
    dg->irq       = 0;

    memcpy(dat, out, len);
    dat[len] = 0; dat[len + 1] = 0;             /* WKC = 0 */

    return sizeof(eth_hdr_t) + sizeof(ecat_hdr_t) + dg_len;    /* pad to 60 B if smaller */
}
```

**Output** (for a 4-byte payload; illustrative)

```text
Frame length before padding: 14 + 2 + 10 + 4 + 2 = 32 bytes
Padded to Ethernet minimum:  60 bytes (FCS added by NIC/ESCs)
```

### Frame Processing Inside an ESC

1. The ESC receives the frame on a port and starts forwarding it immediately, in a cut-through style.
2. It parses the datagram header while bits stream in.
3. If the datagram is addressed to this slave (via ADP/ADO or an FMMU window), it reads or writes ESC memory at the specified positions in the stream.
4. It increments the WKC if the operation succeeded.
5. It recomputes the FCS for the modified frame.
6. At the last open port, the ESC loops the frame back. The return path passes through each ESC again, typically without further modification.

The per-slave forwarding delay is small (on the order of hundreds of nanoseconds for each direction, hardware dependent), so total latency scales roughly linearly with node count.

### Frame Timing and Efficiency

Wire time at 100 Mbit/s is 80 ns per byte:

$$T_{frame} = \frac{(L_{frame} + 8 + 12) \cdot 8}{100 \times 10^6}\ \text{s}$$

where $L_{frame}$ includes the Ethernet header, payload, padding, and FCS, and the extra 8 + 12 bytes are the preamble/SFD and inter-frame gap.

**Example**

A frame with 1486 bytes of data in one datagram has an Ethernet payload of 1500 bytes; with a 14-byte MAC header and 4-byte FCS the frame is 1518 bytes:

$$T_{frame} = \frac{(1518 + 20) \cdot 8}{10^8} \approx 123\ \mu s$$

Payload efficiency is then approximately $1486 / 1538 \approx 96.6\%$ of the wire bytes carrying process data. Smaller frames have proportionally more overhead.

### Special Cases and Extensions

- **EtherCAT over UDP**: The EtherCAT header and datagrams are placed inside a UDP payload (port 0x88A4). Useful across routers; adds IP/UDP overhead and typically higher latency and jitter.
- **Network Variables and mailbox gateway**: Other values in the Type field of the EtherCAT header identify non-command traffic such as the ADS or mailbox gateway. [Unverified: exact type codes beyond 1 should be checked against ETG.1000.4.]
- **Cable redundancy**: The master sends the same frame on two ports. The C (circulating) flag and the ring-closing behavior at an interrupted segment allow the master to detect and handle the break.
- **EtherCAT G / G10**: Newer extensions add gigabit and 10-gigabit speeds and use extended frame handling; framing differs in some details from classic EtherCAT. [Unverified: consult the current ETG.1000 revisions and ETG.1020 for exact frame format changes.]

### Diagnostics with Wireshark

Wireshark includes an EtherCAT dissector (filter `ecat`). Useful display filters:

```text
ecat                          # all EtherCAT frames
ecat.cmd == 0x0C              # LRW datagrams
ecat.wc != 6                  # WKC differs from expectation (example value)
ecat.idx == 5                 # specific index
```

Practical checks include comparing the WKC against the expected value for each datagram, verifying that the Idx of each response matches a request, and looking for missing responses (lost frames), which appear as unanswered requests.

### Design Considerations

**Key Points**

- Keep the number of datagrams per frame small enough that the frame fits in the Ethernet MTU; split process data across frames if necessary.
- Choose Idx values so that every outstanding request has a unique index; masters that send multiple frames per cycle rely on this to match responses.
- Order datagrams so that time-critical ones (for example, DC drift compensation) are placed consistently, since datagram position affects when each ESC applies them.
- Always pad to the minimum Ethernet frame size; some NICs do this automatically, some do not.
- Behavior around corner cases (WKC increments for ARMW/FRMW, handling of oversized frames, and datagram ordering constraints) can vary by ESC type; verify against the ESC data sheet.

### Common Pitfalls

- **Endianness errors**: EtherCAT fields are little-endian while the EtherType is in network (big-endian) order on the wire.
- **Wrong WKC expectation**: Forgetting that LRW increments by up to 3 per slave.
- **Length mismatch**: The EtherCAT header length must equal the sum of all datagram lengths; an inconsistency causes the frame to be discarded.
- **Leaving the M bit set on the last datagram**: The ESC may treat trailing bytes as another datagram.
- **Idx reuse**: Reusing an index before the previous response returns makes response matching ambiguous.

### Conclusion

An EtherCAT frame is a standard Ethernet frame with EtherType 0x88A4 that contains a 2-byte header and a chain of self-describing datagrams. Each datagram carries a command, index, address, length and flags, an event field, payload data, and a Working Counter that slaves increment as they process it. Logical addressing through FMMUs allows a single datagram to service many slaves, and the WKC gives the master a compact, per-datagram validation of successful processing. Mastery of these structures enables frame construction, capture analysis, and fault diagnosis.

**Related Topics**

- FMMU and SyncManager Configuration
- Working Counter Diagnostics and Error Counters
- Distributed Clocks Drift Compensation with ARMW/FRMW
- EtherCAT over UDP
- Cable Redundancy and the Circulating Frame Flag
- Mailbox Protocols (CoE, FoE, EoE)
- ESC Register Map
- Wireshark Analysis of EtherCAT Traffic
- EtherCAT G and G10 Frame Extensions