## CAN FD Protocol


### Overview

CAN FD (Controller Area Network with Flexible Data-rate) is an extension of classical CAN, developed by Bosch (2012) and standardized in ISO 11898-1:2015 (later revised in ISO 11898-1:2024 together with CAN XL). It addresses the two main limits of classical CAN: the small payload (8 bytes) and the low maximum bit rate (1 Mbit/s).

CAN FD achieves higher throughput through two changes:

- **Larger payload**: up to 64 data bytes per frame.
- **Bit-rate switching (BRS)**: the bit rate can increase after arbitration and return to the nominal rate before the acknowledgment.

Arbitration, the wired-AND bus behavior, the message-oriented identifier scheme, and the error-signaling model are preserved, which allows CAN FD to be introduced incrementally into existing CAN architectures.

**Key Points**

- CAN FD frames use the same identifier space (11-bit base, 29-bit extended) and the same bitwise arbitration as classical CAN.
- Three new control bits distinguish FD frames: **FDF** (FD Format), **BRS** (Bit Rate Switch), and **ESI** (Error State Indicator). The reserved bit is renamed **res**.
- Data length codes above 8 map to non-linear payload sizes: 12, 16, 20, 24, 32, 48, and 64 bytes.
- CAN FD frames have no remote frame (RTR is removed).
- CRC is stronger (17-bit or 21-bit) and stuffing in the CRC field is changed to fixed stuff bits, with a stuff-bit counter added.
- **Transceiver Delay Compensation (TDC)** with a Secondary Sample Point (SSP) is needed at high data-phase bit rates.
- Classical CAN controllers that do not support FD flag CAN FD frames as errors, so an FD network must consist entirely of FD-capable (or protocol-exception-capable) nodes.

---

### Refresher: Classical CAN Fundamentals

Three classical CAN concepts are required to understand CAN FD:

- **Arbitration**: nodes transmit the identifier MSB first while monitoring the bus; a node that sends recessive (1) but reads dominant (0) loses arbitration. The lowest identifier wins.
- **Bit stuffing**: after five consecutive identical bits in the stuffed region, the transmitter inserts one complementary bit, which guarantees edges for resynchronization.
- **Bit timing**: each bit is divided into Sync_Seg, Prop_Seg, Phase_Seg1, and Phase_Seg2 (measured in time quanta), with the sample point at the end of Phase_Seg1.

The arbitration constraint is central: all nodes must see the same bus level at the sample point, so the round-trip propagation delay must fit inside one bit time. This limits the bit rate during arbitration, which is why CAN FD keeps arbitration at the slower **nominal** rate.

---

### Motivation and Comparison with Classical CAN

| Property | Classical CAN | CAN FD |
| --- | --- | --- |
| Maximum payload | 8 bytes | 64 bytes |
| Maximum bit rate (arbitration) | 1 Mbit/s | 1 Mbit/s (typically 500 kbit/s in practice) |
| Maximum bit rate (data phase) | 1 Mbit/s | 5 Mbit/s typical; 8 Mbit/s and higher with suitable transceivers (verify against transceiver specification) |
| CRC | 15-bit | 17-bit (payload up to 16 bytes), 21-bit (payload above 16 bytes) |
| Remote frames | Yes | No |
| Stuffing in CRC field | Dynamic | Fixed stuff bits plus stuff count |
| Bit-rate switching | No | Optional (BRS bit) |
| Error State Indicator | No | Yes (ESI bit) |
| Header overhead per payload byte | High for small payloads | Lower for large payloads |
| Backward compatibility | Not applicable | Not compatible with classical-only nodes on the same bus (unless protocol exception is used) |

---

### Frame Format

#### Base Frame (11-bit identifier) Layout

| Field | Length (bits) | Bit rate | Notes |
| --- | --- | --- | --- |
| SOF | 1 | Nominal | Dominant |
| Identifier | 11 | Nominal | Arbitration |
| RRS | 1 | Nominal | Dominant; replaces RTR (Remote Request Substitution) |
| IDE | 1 | Nominal | Dominant = base format |
| FDF | 1 | Nominal | Recessive = CAN FD frame |
| res | 1 | Nominal | Reserved; sent dominant |
| BRS | 1 | Nominal → Data | Recessive = switch to data bit rate |
| ESI | 1 | Data | Dominant = error-active, recessive = error-passive |
| DLC | 4 | Data | Data length code |
| Data | 0 to 512 | Data | 0 to 64 bytes |
| Stuff count | 3 | Data | Gray-coded count (mod 8) of dynamic stuff bits |
| Stuff parity | 1 | Data | Even parity over the stuff count |
| CRC sequence | 17 or 21 | Data | Fixed stuff bits inserted |
| CRC delimiter | 1 | Data → Nominal | Recessive |
| ACK slot | 1 | Nominal | Overwritten dominant by receivers |
| ACK delimiter | 1 | Nominal | Recessive |
| EOF | 7 | Nominal | Recessive |
| Intermission | 3 | Nominal | Recessive |

The **extended frame** uses SRR (recessive), IDE (recessive), the 18-bit identifier extension, then RRS, FDF, res, BRS, ESI, and the remaining fields identical to the base format.

**Frame structure diagram**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="900" height="230" font-family="monospace" font-size="11">
<title>CAN FD Frame Phases (svg_diagram)</title>
<text x="450" y="20" text-anchor="middle" font-weight="bold">CAN FD Frame Phases (svg_diagram)</text>
<rect x="20" y="50" width="330" height="60" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="185" y="75" text-anchor="middle">Arbitration phase</text>
<text x="185" y="92" text-anchor="middle">SOF, ID, RRS, IDE, FDF, res, BRS</text>
<rect x="350" y="50" width="330" height="60" fill="#fdebd0" stroke="#b9770e" />
<text x="515" y="75" text-anchor="middle">Data phase (fast, when BRS = 1)</text>
<text x="515" y="92" text-anchor="middle">ESI, DLC, Data, Stuff count, CRC</text>
<rect x="680" y="50" width="200" height="60" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="780" y="75" text-anchor="middle">Arbitration phase</text>
<text x="780" y="92" text-anchor="middle">CRC delim, ACK, EOF, IFS</text>
<line x1="350" y1="40" x2="350" y2="140" stroke="#000" stroke-dasharray="5,3" />
<line x1="680" y1="40" x2="680" y2="140" stroke="#000" stroke-dasharray="5,3" />
<text x="350" y="158" text-anchor="middle">Switch to data rate (at BRS sample point)</text>
<text x="680" y="176" text-anchor="middle">Switch back to nominal rate (at CRC delimiter)</text>
</svg>

#### FD-Specific Control Bits

- **FDF (FD Format)**: recessive indicates a CAN FD frame; dominant indicates a classical frame. It sits in the position that carried the classical `r0`/reserved bit, so classical controllers interpret an FD frame as a form violation.
- **BRS (Bit Rate Switch)**: recessive causes the transmitter and receivers to switch to the data-phase bit rate. Dominant keeps the nominal rate for the whole frame (an FD frame with a larger payload but no rate increase).
- **ESI (Error State Indicator)**: a dominant value from the transmitter means it is **error-active**; recessive means it is **error-passive**. Receivers can use it for diagnostics.
- **res**: reserved bit, transmitted dominant; receivers in newer revisions treat a recessive value as a protocol exception (behavior differs with the ISO revision, so check the controller documentation).

---

### Data Length Code and Payload Sizes

The 4-bit DLC maps to payload length as follows:

| DLC | Payload (bytes) |
| --- | --- |
| 0 to 8 | 0 to 8 (same as classical CAN) |
| 9 | 12 |
| 10 | 16 |
| 11 | 20 |
| 12 | 24 |
| 13 | 32 |
| 14 | 48 |
| 15 | 64 |

Payloads must exactly match one of these sizes. If the application has, for example, 30 bytes of data, it must pad to 32 bytes (DLC = 13). Padding bytes are conventionally set to a fixed value such as `0x00` or `0xAA`, according to the higher-layer specification.

---

### Bit-Rate Switching

#### Mechanism

When BRS is recessive, the controller changes from the **nominal bit timing** to the **data bit timing** at the sample point of the BRS bit. It returns to the nominal timing at the sample point of the CRC delimiter.

- **Nominal phase**: arbitration, control bits up to BRS, the ACK field, EOF, and intermission.
- **Data phase**: ESI, DLC, data field, stuff count, and CRC sequence.

Because only the transmitter that won arbitration drives the bus during the data phase, propagation delay no longer needs to fit within a bit for bit-wise comparison against other transmitters, which permits a much shorter bit time.

#### Throughput Estimate

For a frame with $n$ data bytes, the bit counts in the two phases can be approximated as follows (ignoring dynamic stuff bits):

$$T_{frame} \approx \frac{N_{nom}}{f_{nom}} + \frac{N_{data}}{f_{data}}$$

where $N_{nom}$ is the number of bits sent at the nominal rate and $N_{data}$ the number sent at the data rate.

**Example: 64-byte base frame, 500 kbit/s nominal, 2 Mbit/s data**

Approximate bit counts (base format, 21-bit CRC, including fixed stuff bits in the CRC field and ignoring dynamic stuff bits):

- Nominal-phase bits: about 29 (SOF, ID, RRS, IDE, FDF, res, BRS = 18; CRC delimiter, ACK, ACK delimiter, EOF, and intermission = 12; the exact partition depends on whether the BRS and CRC delimiter bits are counted in the nominal or data phase, so treat this as approximate).
- Data-phase bits: about 1 (ESI) + 4 (DLC) + 512 (data) + 4 (stuff count and parity) + 21 (CRC) + 6 (fixed stuff bits) = 548.

$$T_{frame} \approx \frac{29}{500{,}000} + \frac{548}{2{,}000{,}000} = 58\ \mu s + 274\ \mu s = 332\ \mu s$$

**Output**: approximately 332 µs for 64 bytes, giving an effective payload throughput near $\frac{512}{332\ \mu s} \approx 1.5$ Mbit/s. A classical CAN frame at 500 kbit/s carries 8 bytes in roughly 230 µs (worst-case ~270 µs), or about 0.28 Mbit/s of payload throughput. [Inference] Exact figures vary with stuffing and the precise phase boundaries.

---

### Error Detection: CRC and Stuffing Changes

#### CRC Polynomials

CAN FD uses two CRC polynomials, selected by payload length:

- **CRC-17** (payload up to 16 bytes):

$$G_{17}(x) = x^{17} + x^{16} + x^{14} + x^{13} + x^{11} + x^{6} + x^{4} + x^{3} + x^{1} + 1$$

- **CRC-21** (payload above 16 bytes):

$$G_{21}(x) = x^{21} + x^{20} + x^{13} + x^{11} + x^{7} + x^{4} + x^{3} + 1$$

The CRC is computed over the bit stream from SOF to the end of the data field, including the dynamic stuff bits (a departure from classical CAN, where the CRC covers only the destuffed bits). The CRC shift register is initialized with a leading 1 (bit 17 and 21 set), which helps detect frames consisting of long runs of zeros.

#### Fixed Stuff Bits in the CRC Field

Dynamic stuffing (insert after five identical bits) still applies from SOF through the end of the data field. In the CRC field, CAN FD instead inserts **fixed stuff bits**:

- One stuff bit before the first CRC bit.
- Then one stuff bit after every fourth CRC bit.
- The stuff bit has the opposite polarity of the preceding bit.

Fixed positions make the CRC field length deterministic, so the effect of a bit error on the stuffing pattern cannot cause an undetected shift.

#### Stuff Count

Before the CRC field, the transmitter sends the **stuff count**: the number of dynamic stuff bits inserted in the frame, modulo 8, encoded in 3 bits using Gray code, followed by an even-parity bit. The receiver compares this against its own count; a mismatch is a stuff or CRC error.

| Stuff bits mod 8 | Gray code |
| --- | --- |
| 0 | 000 |
| 1 | 001 |
| 2 | 011 |
| 3 | 010 |
| 4 | 110 |
| 5 | 111 |
| 6 | 101 |
| 7 | 100 |

This protects against an insertion or deletion of stuff bits, which the CRC calculated over a stuffed stream could otherwise mask.

---

### Transceiver Delay Compensation (TDC)

At high data-phase rates, the loop delay between the controller's TX output and its RX input (through the transceiver and bus) can exceed one bit time. If the transmitter sampled its own bit at the normal sample point, it would read the previous bit and raise false bit errors.

The solution is a **Secondary Sample Point (SSP)**, used only by the transmitter in the data phase:

$$t_{SSP} = t_{delay,measured} + t_{SSP\_offset}$$

- The controller measures the delay from the falling edge on TX to the corresponding edge on RX at the FDF/res transition (during the arbitration-to-data transition), yielding a value often called TDCV (TDC Value).
- An **offset** (TDCO, TDC Offset) is added, typically to place the SSP near the desired sample point within the delayed bit.
- Receivers do not need TDC; they use the standard data-phase sample point.
- TDC is generally required when the data bit rate exceeds roughly 1 to 2 Mbit/s [Inference: the exact threshold depends on the transceiver delay and topology], and is commonly enabled at 2 Mbit/s and above.

**Example**

Data phase 5 Mbit/s: $t_{bit} = 200\ \text{ns}$. Measured loop delay 150 ns; offset chosen so the SSP lands at 70% of the bit measured from the delayed edge:

$$t_{SSP} = 150\ \text{ns} + 0.7 \times 200\ \text{ns} - 150\ \text{ns} \cdot 0 = \text{configured as delay} + \text{offset}$$

In practice, one sets TDCO so that $t_{delay} + TDCO \approx t_{delay} + 0.7 \cdot t_{bit}$, giving TDCO ≈ 140 ns (28 time quanta if $t_q = 5\ \text{ns}$). Registers have limited ranges, so verify the available TDCV/TDCO range in the controller manual.

---

### Bit Timing Configuration

CAN FD uses **two independent bit timing sets**: nominal (for arbitration) and data.

| Parameter | Nominal | Data |
| --- | --- | --- |
| Prescaler | `NBRP` | `DBRP` |
| Time segment 1 | `NTSEG1` | `DTSEG1` |
| Time segment 2 | `NTSEG2` | `DTSEG2` |
| Synchronization jump width | `NSJW` | `DSJW` |
| TDC | Not applicable | `TDCV`, `TDCO`, `TDCEN` |

The bit rate follows the standard formula:

$$f_{bit} = \frac{f_{clk}}{BRP \cdot (1 + TSEG1 + TSEG2)}$$

**Example: 500 kbit/s / 2 Mbit/s with an 80 MHz controller clock**

| Parameter | Nominal | Data |
| --- | --- | --- |
| BRP | 10 | 2 |
| TSEG1 / TSEG2 | 13 / 2 | 15 / 4 |
| SJW | 2 | 4 |
| Sample point | 87.5% | 80% |
| Bit rate | 500 kbit/s | 2 Mbit/s |

**Guidelines**

- Use the same time quantum and sample-point placement across all nodes on the network, per the applicable specification (for example, CiA 601-3 for CAN FD bit timing recommendations).
- Nominal sample point typically 80% to 87.5%; data-phase sample point typically 70% to 80%, depending on the data rate and topology.
- Use crystal oscillators; the oscillator tolerance requirements are tighter at high data rates.
- Larger $N_{TQ}$ in the data phase gives finer sample-point resolution.

---

### Physical Layer

CAN FD reuses the two-wire differential bus (ISO 11898-2), but the higher data-phase rate places more demands on signal integrity:

- **Transceivers**: standard high-speed CAN transceivers are specified up to 1 Mbit/s. CAN FD-capable transceivers are specified for 2 Mbit/s or 5 Mbit/s (ISO 11898-2:2016 introduced the 5 Mbit/s class). **CAN SIC** transceivers (Signal Improvement Capability, CiA 601-4, standardized in ISO 11898-2:2024) actively suppress ringing to support up to 8 Mbit/s in larger topologies.
- **Topology**: star or long-stub topologies that are acceptable at 500 kbit/s can cause reflections that corrupt the data phase; linear bus topology with short stubs is preferred. Stub-length limits become tighter as the data rate rises.
- **Termination**: 120 Ω at both ends; split termination is used in some designs to reduce common-mode emissions.
- **Symmetry**: the loop delay and the asymmetry between dominant-to-recessive and recessive-to-dominant transitions must be within transceiver-specified limits, because edge asymmetry directly shortens the effective bit time.
- **EMC**: shorter bit times and faster edges raise emissions; common-mode chokes and careful layout are used.

Practical bus length for the data phase is much shorter than the nominal-phase limit, and depends on topology and transceivers, so always verify with measurements rather than relying only on tabulated figures.

---

### Arbitration and Error Handling in CAN FD

**Arbitration** is unchanged in principle: it occurs on the identifier and following control bits at the nominal rate, and lower identifiers win. Two frame-type tie-breaks are worth noting:

- A **classical CAN data frame** and a **CAN FD frame** with the same identifier: the classical frame has a dominant `r0`/reserved bit where the FD frame has FDF recessive, so the classical data frame wins. Identifiers should nonetheless be unique per message.
- A classical **remote frame** with the same base identifier as an FD frame is not applicable to FD, as CAN FD has no remote frames.

**Error handling** retains the five detection mechanisms (bit, stuff, CRC, form, ACK), the same error frames and overload frames, and the same TEC/REC fault confinement states (error-active, error-passive, bus-off). Differences include:

- **Error flags** are sent at the bit timing in force when the error occurred. In practice, controllers switch back to the nominal bit rate when signaling an error in the data phase (so that all nodes can interpret it), but exact behavior is defined by ISO 11898-1, so check the controller documentation.
- **Bit error at the transmitter in the data phase** is detected at the SSP.
- **Stuff count mismatch** is treated as a stuff error.
- **Higher effective error sensitivity**: the higher data-phase rate leaves less noise margin, so error rates may be higher than in a classical CAN network with the same cabling.
- The **TEC/REC counter rules** are the same as those of classical CAN.

**Protocol exception**: ISO 11898-1:2015 defines an optional **protocol exception event** where a controller that does not use CAN FD (or has FD disabled) treats a recessive `res` bit (or FDF frame) as a signal to wait for bus idle instead of generating error frames. This lets classical-only nodes tolerate FD traffic on the same bus, at the cost of being unable to receive it (a mixed network still requires careful design, because such nodes cannot acknowledge FD frames). Older controllers without this feature respond with error frames and can disrupt FD traffic.

---

### Comparison with Related Protocols

| Property | Classical CAN | CAN FD | CAN XL | Automotive Ethernet (100BASE-T1) |
| --- | --- | --- | --- | --- |
| Max payload | 8 bytes | 64 bytes | 2048 bytes | 1500 bytes |
| Max data rate | 1 Mbit/s | ~5 to 8 Mbit/s | ~10 to 20 Mbit/s | 100 Mbit/s |
| Arbitration | Bitwise | Bitwise (nominal rate) | Bitwise | None (switched) |
| Topology | Linear bus | Linear bus | Linear bus | Point-to-point / switched |
| Priority-based access | Yes | Yes | Yes | Via VLAN/TSN |

These are typical figures for orientation; confirm against the relevant standards.

---

### Implementation Examples

#### Linux SocketCAN Configuration

```bash
# Bring up a CAN FD interface: 500 kbit/s nominal, 2 Mbit/s data
sudo ip link set can0 type can \
    bitrate 500000 sample-point 0.875 \
    dbitrate 2000000 dsample-point 0.8 \
    fd on
sudo ip link set can0 up

# Optional TDC on drivers that support it
sudo ip link set can0 type can tdco 15 tdcv 0 tdc-mode auto

# Inspect settings
ip -details link show can0
```

**Output** (abbreviated, illustrative):



```
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 72 qdisc pfifo_fast state UP
    can <FD> state ERROR-ACTIVE
    bitrate 500000 sample-point 0.875
    dbitrate 2000000 dsample-point 0.800
```

Note that the interface MTU is 72 for CAN FD (`CANFD_MTU`) versus 16 for classical CAN. Available options (such as `tdc-mode`) depend on the kernel version and driver.

#### Sending and Receiving with can-utils

```bash
# Send a CAN FD frame: ID 123, flags 1 (BRS), 12 data bytes
cansend can0 123##1DEADBEEF0011223344556677

# Flags nibble: bit 0 = BRS, bit 1 = ESI
# Send with BRS and ESI set
cansend can0 123##3AABBCCDD

# Generate random CAN FD traffic
cangen can0 -f -b -L 64

# Monitor
candump can0
```

**Output** (example for candump)



```
  can0  123  [12]  DE AD BE EF 00 11 22 33 44 55 66 77
```

The `##` syntax denotes an FD frame, and the first hex digit after it is the flags nibble (BRS/ESI), followed by the data payload.

#### C Example with SocketCAN

```c
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <linux/can.h>
#include <linux/can/raw.h>

int main(void) {
    int s = socket(PF_CAN, SOCK_RAW, CAN_RAW);

    /* Enable CAN FD frames on this socket */
    int enable_fd = 1;
    setsockopt(s, SOL_CAN_RAW, CAN_RAW_FD_FRAMES,
               &enable_fd, sizeof(enable_fd));

    struct ifreq ifr;
    strcpy(ifr.ifr_name, "can0");
    ioctl(s, SIOCGIFINDEX, &ifr);

    struct sockaddr_can addr = {0};
    addr.can_family  = AF_CAN;
    addr.can_ifindex = ifr.ifr_ifindex;
    bind(s, (struct sockaddr *)&addr, sizeof(addr));

    struct canfd_frame frame;
    memset(&frame, 0, sizeof(frame));
    frame.can_id = 0x123;
    frame.len    = 32;               /* must be a valid FD length */
    frame.flags  = CANFD_BRS;        /* request bit-rate switching */
    memset(frame.data, 0xA5, frame.len);

    if (write(s, &frame, sizeof(frame)) != sizeof(frame))
        perror("write");

    close(s);
    return 0;
}
```

**Output**: a 32-byte CAN FD frame with ID 0x123 is transmitted with BRS set. The controller must have FD enabled and a valid data-phase timing configured, otherwise `write` fails.

#### Python (python-can)

```python
import can

bus = can.Bus(interface="socketcan", channel="can0", fd=True)

msg = can.Message(
    arbitration_id=0x123,
    data=bytes(range(16)),
    is_fd=True,
    bitrate_switch=True,
    is_extended_id=False,
)
bus.send(msg)

rx = bus.recv(timeout=1.0)
if rx is not None and rx.is_fd:
    print(f"ID=0x{rx.arbitration_id:X} len={rx.dlc} BRS={rx.bitrate_switch} ESI={rx.error_state_indicator}")
```

**Output** (example)



```
ID=0x123 len=16 BRS=True ESI=False
```

The behavior and parameter names depend on the python-can version.

#### M_CAN Register View (Bosch M_CAN-based MCUs)

```c
/* Illustrative M_CAN configuration; register names vary by vendor. */
CAN->CCCR |= CCCR_INIT | CCCR_CCE;   /* enter configuration mode */

CAN->CCCR |= CCCR_FDOE | CCCR_BRSE;  /* enable FD operation and bit-rate switching */

CAN->NBTP = (NSJW << 25) | (NBRP << 16) | (NTSEG1 << 8) | NTSEG2;
CAN->DBTP = (DBRP << 16) | (DTSEG1 << 8) | (DTSEG2 << 4) | DSJW | DBTP_TDC;
CAN->TDCR = (TDCO << 8) | TDCF;      /* transceiver delay compensation */

CAN->CCCR &= ~CCCR_INIT;             /* leave configuration mode */
```

This is a simplified sketch: field positions and register names vary by implementation (e.g., Microchip, ST, NXP integrations of M_CAN), so use the vendor's reference manual for exact layouts.

---

### Design and Migration Considerations

**Migrating from classical CAN**

1. **Verify all nodes**: every node on the bus must support CAN FD (or use protocol exception) before any FD frame is transmitted, since classical-only nodes generate error frames on FD traffic.
2. **Phased approach**: enable FD hardware first, keep traffic classical, and then switch selected messages to FD frames.
3. **Gateways**: use a gateway to bridge FD segments to classical segments, segmenting or repacking payloads as needed.
4. **Message re-mapping**: larger frames allow consolidating signals from several 8-byte messages into one, which reduces overhead but affects latency and priority granularity.

**Latency and bus load**

- Larger frames occupy the bus longer at the nominal rate during arbitration and ACK phases, but the data phase is faster, so the total frame time is usually lower per byte.
- Long frames can increase blocking for higher-priority frames because arbitration is non-preemptive. Use worst-case frame length (including stuff bits) in schedulability analysis.
- BRS off yields larger frames at the nominal rate only, useful when the topology cannot support fast bit rates.

**Practical guidelines**

1. Choose the highest data rate the physical topology can reliably support and validate with eye diagrams or an analyzer.
2. Configure the same bit timing on all nodes (nominal and data).
3. Enable TDC on all controllers that transmit at higher data rates.
4. Use CAN FD-rated transceivers (or CAN SIC for higher rates) and a linear topology with short stubs.
5. Keep bus load moderate to preserve latency headroom, using worst-case stuffed frame lengths.
6. Use higher-layer protection (E2E counters, CRC, timeouts) as the CRC guarantees apply only at the link level.

---

### Higher-Layer Protocols Using CAN FD

| Protocol | CAN FD support |
| --- | --- |
| **ISO 15765-2 (ISO-TP)** | Extended to allow up to 4095-byte (and larger, in the 32-bit length variant) messages with a Single Frame length up to 62 bytes via escape sequences in CAN FD |
| **UDS (ISO 14229)** | Runs over ISO-TP; benefits from larger frames for flashing |
| **CANopen FD (CiA 1301)** | Defines CANopen over CAN FD with larger PDOs and faster SDOs |
| **SAE J1939-22** | Defines J1939 over CAN FD for heavy vehicles |
| **AUTOSAR** | CAN FD supported in the CanIf/CanDrv modules and configuration |
| **ISOBUS / others** | Vary by adoption |

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Classical nodes flood the bus with error frames when FD traffic starts | Nodes do not support CAN FD | Replace or reconfigure, or enable protocol exception |
| Errors only when BRS is enabled | Data-phase timing or physical layer marginal | Reduce the data rate, adjust the data sample point, check termination and stubs |
| Bit errors at the transmitter only in the data phase | TDC or SSP misconfigured | Enable TDC, adjust the offset, verify measured delay |
| CRC or stuff-count errors on long frames | Noise, reflections, or oscillator tolerance | Improve cabling, use crystals, verify bit timing |
| Frame rejected with an invalid length | Payload not one of the allowed sizes | Pad to the next valid DLC size |
| Interface refuses to enable FD | Controller or driver lacks FD support, or MTU/settings mismatch | Check `ip -details link show`, driver, and kernel version |
| Data rate works on the bench but not in the vehicle | Topology differences (longer stubs, connectors) | Re-validate with signal measurements and consider CAN SIC transceivers |

**Diagnostic techniques**

1. Oscilloscope with CAN FD decode to inspect both phases and the switch points.
2. Protocol analyzers that report the effective sample point and SSP.
3. TEC/REC monitoring to detect degradation early.
4. Incremental increase of the data rate, watching error counters at each step.

---

**Conclusion**

CAN FD extends classical CAN by combining larger payloads (up to 64 bytes), bit-rate switching after arbitration, an enhanced CRC with fixed stuff bits and a stuff count, and Transceiver Delay Compensation for high-speed transmitter monitoring. It preserves CAN's priority-based bitwise arbitration, multi-master operation, and fault-confinement model, so existing design knowledge carries over. The main design burdens are physical-layer quality at higher data rates, careful bit-timing configuration for both phases, and a clean migration plan because classical-only nodes cannot coexist with FD traffic without protocol exception support.

**Related Topics**

- CAN arbitration and bit stuffing
- CAN error handling and fault confinement
- CAN bit timing and baud rate configuration
- CAN XL protocol and its priority-based arbitration with larger payloads
- CAN SIC and CAN SIC XL transceivers (Signal Improvement Capability)
- ISO 15765-2 (ISO-TP) with CAN FD
- CANopen FD (CiA 1301) and SAE J1939-22
- CAN physical layer: termination, topology, and EMC
- End-to-End (E2E) protection profiles
- SocketCAN configuration and CAN FD tooling