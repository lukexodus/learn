## Communication Stacks on Microcontrollers


### Scope and Architectural Role

Every robot is a distributed system. Even a single-board controller exchanges data with motor drivers, IMUs, encoders, radios, a host computer, and often a fleet backend. A **communication stack** is the layered software that turns raw peripheral activity (bits on a wire) into reliable, typed, bounded-latency messages that application code can use. On microcontrollers (MCUs), stacks must run within kilobytes of RAM, meet real-time deadlines, tolerate noisy links, and fail safely.

**Key Points**

- A stack is a set of layers with strict responsibilities: **physical/peripheral**, **link (framing, addressing, arbitration)**, **network/transport (routing, reliability, flow control)**, **session/protocol (commands, object models, RPC)**, and **application (typed messages)**. Not every link uses every layer.
- Correct design starts from **requirements**: latency, determinism, throughput, topology, distance, number of nodes, error rate, safety integrity, and power budget. The protocol choice follows from them.
- The most common failure sources are not the protocol logic but the **boundaries**: ISR-to-task handoff, buffer ownership, DMA and cache coherency, queue overflow, and timeout handling.
- Every receive path must be treated as **hostile input**. Lengths, indices, and enumerations arriving from the wire are validated before use.
- Real-time traffic (control setpoints, safety heartbeats) and best-effort traffic (logging, configuration, firmware update) must be separated by priority, bandwidth budget, or physically separate channels.
- Safety messages require end-to-end protection (CRC, sequence counters, timeouts, and sometimes redundancy) beyond what the link layer provides. A link-layer CRC does not protect against a faulty stack or a stuck transmitter.
- Throughput, timing, and register-level details are device- and library-specific. Verify against the target's reference manual and the stack version in use, and measure on hardware.

### Foundational Concepts

- **Frame:** a link-layer unit delimited on the wire (start/end markers, length field, or inter-frame gap).
- **Packet / datagram / message:** a unit at the network or application level, which may span multiple frames (fragmentation) or share a frame (aggregation).
- **Segmentation and reassembly (SAR):** splitting a large message across frames and rebuilding it at the receiver (CAN ISO-TP, 6LoWPAN fragmentation, BLE L2CAP).
- **Framing:** the method for finding message boundaries in a byte stream: delimiters with escaping (SLIP, COBS-delimited), length prefix, fixed-size frames, or idle-line timing.
- **Arbitration:** the method that resolves simultaneous transmitters (CAN bitwise arbitration, CSMA/CA, token passing, TDMA, master/slave polling).
- **Reliability:** acknowledgement, retransmission, sequence numbers, and duplicate suppression. Optional, and costs latency and memory.
- **Flow control:** preventing a fast sender from overrunning a slow receiver (credits, windowing, XON/XOFF, RTS/CTS, back-pressure via queue-full status).
- **Determinism:** bounded worst-case latency and jitter. Achieved by scheduled access (TDMA, EtherCAT, TSN) or by priority arbitration with analyzable load.
- **Endianness and alignment:** byte order on the wire versus in memory, and the alignment requirements of the core.
- **Zero-copy:** passing ownership of a buffer between layers instead of copying it.
- **Stack footprint:** flash for code, RAM for buffers, queues, connection state, and task stacks.

### Protocol Landscape for Robotics MCUs

| Protocol | Layer(s) | Topology | Typical rate | Determinism | Typical robotics use |
| --- | --- | --- | --- | --- | --- |
| **UART / RS-232 / RS-485** | PHY + byte stream | Point-to-point or multidrop (RS-485) | 9.6 kbit/s to several Mbit/s | Depends on framing and polling protocol | Debug console, GPS, lidar, Modbus RTU, servo buses (vendor-specific) |
| **SPI** | PHY + synchronous transfer | Master with chip-selects | Up to tens of Mbit/s | Master controlled, very low jitter | IMUs, ADCs, flash, motor-driver ICs, short on-board links |
| **I²C / SMBus** | PHY + addressed transactions | Multi-master/multi-slave bus | 100 kbit/s to 1 Mbit/s (more in some modes) | Moderate, clock-stretching can add jitter | Low-rate sensors, EEPROMs, power monitors |
| **CAN 2.0 / CAN FD** | PHY + link (arbitration, CRC, ACK) | Multi-master bus | 1 Mbit/s (CAN), higher data-phase in FD | Priority-based, analyzable | Joint controllers, battery systems, vehicle and robot internal networks |
| **CANopen / CANopen FD** | Application over CAN | Master/slave style with PDOs/SDOs | CAN rate | Analyzable with scheduling | Industrial motion and I/O |
| **J1939 / ISOBUS / UAVCAN-DroneCAN / Cyphal** | Application over CAN | Multi-node | CAN rate | Priority-based | Vehicles, drones, field machinery |
| **LIN** | PHY + link | Single master, multiple slaves | Up to about 20 kbit/s | Schedule table | Low-cost body-style peripherals |
| **Modbus (RTU/ASCII/TCP)** | Application | Master/slave | Serial or Ethernet | Master polling | Industrial sensors, drives, PLC integration |
| **Ethernet (10/100/1000) + TCP/UDP/IP** | Full stack | Switched star | 10 Mbit/s and above | Best effort (determinism needs TSN or dedicated media) | Host links, vision, fleet connectivity |
| **EtherCAT** | PHY + processing-on-the-fly link | Daisy-chain / ring | 100 Mbit/s | Hard real-time, sub-100 µs cycles possible | Servo drives, coordinated multi-axis motion |
| **PROFINET IRT, EtherNet/IP, POWERLINK, Sercos III** | Industrial Ethernet | Line/ring/star | 100 Mbit/s | Real-time variants available | PLC-centric automation |
| **TSN (IEEE 802.1 profiles)** | Ethernet extensions | Switched | 100 Mbit/s and above | Scheduled and bounded | Converged deterministic networks |
| **USB (CDC, HID, vendor, DFU)** | Full stack | Host/device tree | 12 Mbit/s and above | Host scheduled (polled) | Host link, firmware update, debug |
| **BLE** | PHY + link + L2CAP + ATT/GATT | Star/mesh | About 1 to 2 Mbit/s raw | Connection-interval based | Configuration, telemetry, handheld controllers |
| **Wi-Fi** | Full stack | Infrastructure/Ad hoc | Tens of Mbit/s | Best effort | Cloud, video, ROS bridge |
| **802.15.4 (Thread, Zigbee), LoRa/LoRaWAN, sub-GHz proprietary** | PHY + MAC (+ network) | Mesh/star | Kbit/s to hundreds of kbit/s | Duty-cycle limited | Sensor networks, remote field nodes |
| **micro-ROS (XRCE-DDS), MQTT, CoAP, LwM2M** | Middleware/application | Client to agent/broker | Link dependent | Best effort | Robot and fleet integration |
| **MAVLink** | Application framing | Point-to-point or multi-hop | Serial/radio link rate | Best effort with heartbeats | UAV, rover and general telemetry |

Selecting a protocol:

1. **Determinism and bandwidth** decide the physical technology (SPI/CAN for on-board control, EtherCAT for multi-axis servo synchronization, Wi-Fi/BLE for non-critical wireless).
2. **Topology and wiring** (distance, number of nodes, noise) restrict the options (RS-485 and CAN tolerate noisy, longer runs. SPI and I²C are board-level).
3. **Ecosystem and certification** (CANopen device profiles, EtherCAT conformance, safety variants) may be mandated by the target market.
4. **Footprint** (flash/RAM) on small devices excludes heavyweight stacks, so choose lighter alternatives, or place the heavy stack on a companion processor.

### Reference Layered Architecture

```mermaid
flowchart TD
    APP["Application: control loops, state machines, behaviors"]
    MSG["Message layer: typed messages, serialization, schema/versioning, RPC"]
    SES["Session / protocol: CANopen, Modbus, MAVLink, micro-ROS, MQTT, GATT"]
    TRN["Transport: ISO-TP, TCP/UDP, L2CAP, reliability, flow control, SAR"]
    NET["Network: IP, 6LoWPAN, routing, addressing"]
    LNK["Link: framing, arbitration, CRC, MAC"]
    DRV["Peripheral driver: ISR, DMA, FIFO, error flags"]
    HW["Hardware: UART, SPI, CAN, Ethernet MAC, radio"]
    APP --> MSG --> SES --> TRN --> NET --> LNK --> DRV --> HW
    SAFE["Safety layer (optional): CRC, counters, timeouts, redundancy"] -. "wraps critical messages" .- MSG
    OBS["Diagnostics: counters, tracing, error log"] -. "taps every layer" .- DRV
```

Design principles:

1. **Each layer exposes a small interface.** Higher layers know nothing about peripherals. Lower layers know nothing about message semantics.
2. **Interfaces carry buffer ownership explicitly.** A transmit call either takes ownership of a buffer until a completion callback, or copies the data. The contract must be documented.
3. **ISRs are thin.** They move data between hardware and a buffer, record errors, and notify a task. All parsing and protocol logic runs in task context.
4. **Everything is bounded.** Queue depths, retries, timeouts, message sizes, and parse work per call have explicit upper limits.
5. **Every layer counts its failures.** Dropped frames, CRC errors, overruns, retransmissions, and timeouts are counters visible to diagnostics.

### Driver Layer: Moving Bytes Safely

#### Reception Strategies

| Strategy | Mechanism | Advantage | Weakness |
| --- | --- | --- | --- |
| **Polling** | CPU reads status in a loop | Simple | Wastes CPU and loses data at speed |
| **Interrupt per byte** | RX interrupt pushes into a ring buffer | Simple, adequate at low rates | Interrupt load scales with the baud rate |
| **DMA circular + idle-line / half-complete interrupts** | DMA fills a ring. Interrupts fire on idle line, half, and complete | Minimal CPU, handles variable-length frames | Requires careful tail computation and cache handling |
| **DMA with fixed-size frames** | One DMA transfer per frame | Deterministic completion | Only for fixed-length protocols |
| **Hardware FIFO + watermark interrupt** | Peripheral FIFO triggers at a threshold | Reduces interrupt rate | Latency depends on the watermark and timeout |
| **Hardware message objects (CAN mailboxes/FIFOs)** | Peripheral filters and stores full frames | Offloads acceptance filtering | Limited number of objects, device-specific semantics |

Interrupt load for a byte-per-interrupt UART at $B$ baud with 10 bits per byte (8N1) and per-interrupt service time $t_{isr}$:

$$U_{isr} = \frac{B}{10} \cdot t_{isr}$$

At 921600 baud and 2 µs per ISR this is $92160 \times 2\ \mu s \approx 18\%$ of the CPU, which is why DMA or FIFOs are used at high rates.

#### Single-Producer / Single-Consumer Ring Buffer

The ring buffer is the universal driver-to-task handoff. With one writer context (ISR/DMA) and one reader context (task), it needs no lock if each index is written by only one side.

```c
#define RB_SIZE 512U                       /* power of two */
typedef struct {
    uint8_t           buf[RB_SIZE];
    volatile uint16_t head;                /* written by producer only */
    volatile uint16_t tail;                /* written by consumer only */
    volatile uint32_t dropped;             /* producer counts overflow */
} rb_t;

static inline bool rb_put(rb_t *r, uint8_t b)         /* producer (ISR) */
{
    uint16_t next = (uint16_t)((r->head + 1U) & (RB_SIZE - 1U));
    if (next == r->tail) { r->dropped++; return false; }
    r->buf[r->head] = b;
    __DMB();
    r->head = next;
    return true;
}

static inline bool rb_get(rb_t *r, uint8_t *b)        /* consumer (task) */
{
    if (r->tail == r->head) return false;
    *b = r->buf[r->tail];
    __DMB();
    r->tail = (uint16_t)((r->tail + 1U) & (RB_SIZE - 1U));
    return true;
}
```

Size the ring from the worst-case arrival rate and the maximum time the consumer can stall. For a byte rate $\lambda$ (bytes/s) and a stall of $T_{stall}$ seconds:

$$N_{ring} \ge \lceil \lambda \, T_{stall} \rceil + N_{margin}$$

#### DMA UART Receive with Idle-Line Detection (STM32-style, illustrative)

```c
#define RXDMA_LEN 256U
static uint8_t  rx_dma[RXDMA_LEN];
static uint16_t rx_tail;
static rb_t     rx_rb;

static void rx_drain(void)                                  /* call from IDLE and DMA HT/TC ISRs at the same priority */
{
    uint16_t head = (uint16_t)(RXDMA_LEN - DMA_STREAM->NDTR);
    while (rx_tail != head) {
        (void)rb_put(&rx_rb, rx_dma[rx_tail]);
        rx_tail = (uint16_t)((rx_tail + 1U) % RXDMA_LEN);
    }
    notify_comms_task_from_isr();
}
```

Register names, the idle-flag clearing sequence, and DMA mapping differ across vendors. Where the MCU has a data cache, invalidate the DMA buffer region before reading it, or place it in a non-cacheable region.

#### Transmission Strategies

- **Blocking transmit** (task blocks on a semaphore until done): simple, suitable only for non-critical channels.
- **Queue + DMA transmit:** a transmit queue holds pending frames. A single transmit state machine starts DMA for the head frame and, on the completion interrupt, starts the next. Prevents concurrent access to the peripheral.
- **Zero-copy transmit:** the caller passes a buffer pointer and a completion callback. The buffer must remain valid and unmodified until the callback.
- **Half-duplex direction control (RS-485):** drive the transceiver's DE pin high before the first byte and release it only after the *last bit has left the shift register* (the transmission-complete flag, not the transmit-buffer-empty flag). Releasing too early truncates the frame, and releasing too late blocks the reply.

```c
void rs485_send(const uint8_t *buf, size_t n)
{
    gpio_write(RS485_DE, 1);                 /* enable driver */
    uart_dma_tx_start(buf, n);               /* TC interrupt fires after the last stop bit */
}
void uart_tc_isr(void)                       /* transmission complete: shifter empty */
{
    gpio_write(RS485_DE, 0);                 /* return to receive */
}
```

### Framing and Message Boundaries

A byte stream has no inherent boundaries. The framing layer defines them and must resynchronize after corruption.

| Method | How it works | Resynchronization | Overhead | Notes |
| --- | --- | --- | --- | --- |
| **Length-prefixed** | Header contains payload length | Needs a sync marker or timeout. A corrupted length desynchronizes the stream | Small | Validate length against the maximum before use |
| **Delimiter with escaping (SLIP/HDLC style)** | Special end byte, with escape sequences for data bytes equal to the delimiter | Next delimiter restores sync | Data-dependent (worst case about 2x) | Simple, robust |
| **COBS (Consistent Overhead Byte Stuffing)** | Encodes data so a zero byte never appears inside the frame, and zero is the delimiter | Next zero restores sync | Bounded, at most 1 byte per 254 plus 1 | Predictable worst-case size |
| **Idle-line / inter-character timeout (Modbus RTU)** | Silence of at least a defined interval ends the frame | Timing-based | None | Sensitive to scheduling jitter, requires hardware timers |
| **Fixed-size frames** | Every frame has the same length | Frame counter or sync pattern | None | Wasteful for small payloads |
| **Self-delimiting protocols (CAN, Ethernet)** | The link layer delivers whole frames | Hardware | n/a | No software framing needed |

**Frame format example with sync, length, type, sequence, payload, and CRC:**

```text
+------+-----+------+-----+-----+-------------+--------+
| 0xA5 | LEN | TYPE | SEQ | ... | PAYLOAD     | CRC16  |
+------+-----+------+-----+-----+-------------+--------+
 1 B    1 B   1 B    1 B          LEN bytes     2 B
```

**Robust byte-by-byte parser (state machine, bounded work per byte):**

```c
typedef enum { P_SYNC, P_LEN, P_TYPE, P_SEQ, P_DATA, P_CRC0, P_CRC1 } pstate_t;

typedef struct {
    pstate_t state;
    uint8_t  len, type, seq, idx;
    uint8_t  data[MAX_PAYLOAD];
    uint16_t crc_rx, crc_calc;
    uint32_t err_len, err_crc, ok;
} parser_t;

bool parser_feed(parser_t *p, uint8_t b, frame_t *out)
{
    switch (p->state) {
    case P_SYNC: if (b == 0xA5) { p->crc_calc = 0xFFFFU; p->state = P_LEN; } break;
    case P_LEN:
        if (b > MAX_PAYLOAD) { p->err_len++; p->state = P_SYNC; break; }   /* validate before use */
        p->len = b; p->crc_calc = crc16_update(p->crc_calc, b); p->state = P_TYPE; break;
    case P_TYPE: p->type = b; p->crc_calc = crc16_update(p->crc_calc, b); p->state = P_SEQ; break;
    case P_SEQ:  p->seq  = b; p->crc_calc = crc16_update(p->crc_calc, b);
                 p->idx = 0; p->state = (p->len ? P_DATA : P_CRC0); break;
    case P_DATA:
        p->data[p->idx++] = b; p->crc_calc = crc16_update(p->crc_calc, b);
        if (p->idx == p->len) p->state = P_CRC0;
        break;
    case P_CRC0: p->crc_rx = b; p->state = P_CRC1; break;
    case P_CRC1:
        p->crc_rx |= (uint16_t)b << 8; p->state = P_SYNC;
        if (p->crc_rx == p->crc_calc) {
            out->type = p->type; out->seq = p->seq; out->len = p->len;
            memcpy(out->data, p->data, p->len); p->ok++;
            return true;
        }
        p->err_crc++;
        break;
    }
    return false;
}
```

Add an inter-byte timeout that resets the parser to `P_SYNC` if a frame stalls mid-way, otherwise a lost byte can swallow the beginning of the next frame.

### Error Detection and Integrity

| Mechanism | Detects | Notes |
| --- | --- | --- |
| **Parity bit** | Single-bit errors per character | Weak, used by UART option |
| **Checksum (sum/XOR)** | Many random errors, misses reordered or compensating errors | Cheap and weak |
| **CRC-8/16/32** | Burst errors up to the polynomial degree, random errors with high probability | Standard choice. Use hardware CRC engines where available. The polynomial, initial value, reflection, and final XOR must match on both ends |
| **Sequence counters** | Lost, duplicated, or reordered messages | Essential for streams of setpoints and safety messages |
| **Timeouts / heartbeats** | Silent peer or broken link | Define per message class, with fail-safe reaction |
| **Message authentication code (HMAC/CMAC/AEAD tag)** | Deliberate modification and spoofing | Needs key management. Counters or timestamps prevent replay |
| **Redundant channels / dual transmission** | Single-path faults | For safety functions |

CRC properties depend on the polynomial and the message length. A CRC with a Hamming distance of $d$ detects all error patterns of fewer than $d$ bits for messages within its length limit. A CRC protects against accidental corruption only. Authenticity needs a keyed primitive.

**Example: CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF, no reflection):**

```c
uint16_t crc16_update(uint16_t crc, uint8_t b)
{
    crc ^= (uint16_t)b \<\< 8;
    for (int i = 0; i < 8; i++)
        crc = (crc & 0x8000U) ? (uint16_t)((crc << 1) ^ 0x1021U) : (uint16_t)(crc << 1);
    return crc;
}
```

Hardware CRC peripherals frequently use different defaults, so configure them explicitly and verify against a known test vector (for CRC-16/CCITT-FALSE the check value for the ASCII string `123456789` is 0x29B1).

### Serialization and Message Definition

The way structured data is encoded determines compatibility, size, and parse cost.

| Approach | Characteristics | Cautions |
| --- | --- | --- |
| **Raw struct memcpy/cast** | Fastest, zero effort | Non-portable (padding, endianness, alignment). Fragile across versions. Do not use for external interfaces |
| **Explicit field-by-field packing** | Portable and predictable, small | Manual maintenance |
| **Code-generated fixed schemas (MAVLink, DroneCAN DSDL, Cyphal DSDL, ROS IDL, custom generators)** | Consistent code on both ends, versioned definitions | Generator versions and schema evolution rules matter |
| **Protocol Buffers / nanopb** | Compact, schema evolution (field numbers), small C runtime | Varint decoding costs cycles. Static allocation options exist (nanopb) |
| **CBOR (RFC 8949)** | Compact binary, self-describing, JSON-like | Must bound nesting and sizes when decoding untrusted input |
| **MessagePack** | Compact binary JSON-like | Same bounds concerns |
| **JSON** | Human-readable | Large, slow, and memory heavy. Avoid on constrained control paths |
| **FlatBuffers / Cap'n Proto** | Zero-copy access | Alignment and verification requirements |

Rules for wire formats:

1. **Define byte order** (commonly little-endian on Cortex-M devices, big-endian in some industrial protocols) and **serialize field by field**.
2. **Include a version or schema ID** and define compatibility rules (ignore unknown fields, never reuse identifiers).
3. **Specify units and ranges** (rad, m/s, mA) in the definition, using fixed-point or scaled integers where float transport is wasteful.
4. **Bound every variable-length field** and validate counts before looping.
5. **Never cast received bytes to a struct pointer.** Use explicit readers.

```c
static inline void wr_f32_le(uint8_t *p, float v)      /* explicit, alignment-safe */
{
    uint32_t u; memcpy(&u, &v, 4);
    p[0] = (uint8_t)u; p[1] = (uint8_t)(u \>\> 8); p[2] = (uint8_t)(u >> 16); p[3] = (uint8_t)(u >> 24);
}
static inline float rd_f32_le(const uint8_t *p)
{
    uint32_t u = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
    float v; memcpy(&v, &u, 4); return v;
}
```

Scaled-integer encoding example: transmit a joint angle in $[-\pi, \pi]$ as an `int16`, with resolution

$$\Delta\theta = \frac{2\pi}{2^{16}} \approx 9.59 \times 10^{-5}\ \text{rad}$$

so decode with $\theta = q \cdot \Delta\theta$ and confirm that the quantization error is acceptable for the control loop.

### Reliable Delivery over Unreliable Links

Reliability protocols add state. Use them only where the data justifies it.

| Data class | Recommended delivery | Rationale |
| --- | --- | --- |
| **Periodic state or setpoints** | Unreliable, latest-value-wins, sequence counter, timeout | A retransmitted old setpoint is worse than a newer one |
| **Commands with side effects** | Acknowledged with retransmission and idempotent handling | Lost commands must be retried, duplicates must not repeat the action |
| **Configuration and bulk transfer** | Reliable with windowing, or a request/response protocol | Correctness over latency |
| **Logs and diagnostics** | Best effort with drop counters | Must never starve control traffic |
| **Safety messages** | Periodic with end-to-end protection, redundancy, and watchdog reaction | Determinism and fault detection |

**Stop-and-wait ARQ** (one outstanding message) is the simplest reliable scheme. With round-trip time $RTT$, frame time $t_f$, and ack time $t_a$, link utilization is approximately

$$U \approx \frac{t_f}{t_f + t_a + RTT}$$

which is poor on long or slow links, motivating **sliding windows** with window size $W$ (utilization approaches $\min(1,\ W \cdot t_f/(t_f + RTT))$ in the ideal case, ignoring errors).

```c
typedef struct {
    uint8_t  seq;               /* next sequence to send */
    uint8_t  inflight;          /* 0 or 1 */
    uint32_t t_sent_ms;
    uint8_t  retries;
    frame_t  last;
} arq_t;

void arq_send(arq_t *a, const frame_t *f)
{
    a->last = *f; a->last.seq = a->seq;
    a->inflight = 1; a->retries = 0; a->t_sent_ms = time_ms();
    link_tx(&a->last);
}

void arq_on_ack(arq_t *a, uint8_t seq)
{
    if (a->inflight && seq == a->last.seq) { a->inflight = 0; a->seq++; }
}

void arq_tick(arq_t *a)
{
    if (a->inflight && (uint32_t)(time_ms() - a->t_sent_ms) >= ACK_TIMEOUT_MS) {
        if (++a->retries > MAX_RETRIES) { a->inflight = 0; link_fault_report(); return; }
        a->t_sent_ms = time_ms(); link_tx(&a->last);
    }
}
```

Rules: bound the number of retries, back off exponentially on shared media to avoid congestion, make command handlers **idempotent** (a repeated "enable" or "set position X" is harmless, a repeated "increment" is not), and report persistent failure upward as a fault and not as an infinite retry.

### CAN Stack Design

CAN is the dominant on-robot control bus, so its stack deserves specific treatment.

#### Frame and Arbitration Basics

- A classical CAN data frame carries up to 8 data bytes. CAN FD carries up to 64 bytes with an optional faster data phase.
- The **identifier** determines both message identity and priority: a numerically lower ID wins arbitration. Standard IDs are 11 bits, extended IDs 29 bits.
- Hardware performs CRC, acknowledgement, bit stuffing, error signaling, and automatic retransmission.
- Nodes keep error counters and move through error-active, error-passive, and bus-off states, which stack firmware must handle explicitly (see below).

Worst-case frame length for a classical CAN frame with an 11-bit ID and $n$ data bytes, including bit stuffing and inter-frame space, is commonly given as:

$$C_{frame} = \left(55 + 10\,n\right) \tau_{bit}$$

where $\tau_{bit}$ is the bit time (for an 11-bit identifier). At 1 Mbit/s an 8-byte frame is at most $135\ \mu s$. Verify the formula and the stuffing assumptions against the CAN response-time analysis literature before using it for design margins.

Bus utilization for periodic messages $i$ with frame time $C_i$ and period $T_i$:

$$U_{bus} = \sum_i \frac{C_i}{T_i}$$

A common design guideline is to keep utilization well below 100% (typical targets are 30 to 70%, project dependent) to leave room for error frames and retransmissions, and to confirm deadlines with response-time analysis.

#### Message Set and ID Allocation

```text
ID range (11-bit)    Class                         Example
0x000 - 0x07F        Safety / emergency            E-stop broadcast, fault events
0x080 - 0x1FF        High-rate control             Torque/velocity setpoints, actual state
0x200 - 0x3FF        Medium-rate state             Temperatures, bus voltage
0x400 - 0x6FF        Configuration / SDO-style     Parameter read/write
0x700 - 0x7FF        Heartbeat / network mgmt      Node heartbeats, boot-up messages
```

The allocation above is an illustrative pattern. Assign IDs so that deadline-critical traffic has the lowest numeric values, document the message set in a single source of truth (a DBC file, DSDL, or a spreadsheet that generates code), and reserve ranges for future messages.

#### Acceptance Filtering

Hardware filters or mask-and-match registers discard irrelevant frames without CPU involvement. Configure them from the message database so that a node wakes only for relevant IDs. A node with no filters and a busy bus can be overwhelmed by interrupt load.

#### Transmit and Receive Architecture

```c
/* Receive path: hardware FIFO -> ISR -> bounded queue -> comms task */
void CAN_RX_IRQHandler(void)
{
    can_frame_t f;
    while (can_hw_fifo_pop(&f)) {                    /* drain the hardware FIFO */
        if (!queue_put_from_isr(&can_rx_q, &f)) g_can_rx_drops++;
    }
    notify_comms_task_from_isr();
}

/* Transmit path: prioritized queue, single owner of the peripheral */
bool can_send(const can_frame_t *f, uint32_t timeout_ms);
```

Considerations:

- **Transmit priority inversion:** hardware transmit mailboxes may send in mailbox-number order and not in ID order. Check how the device orders transmissions and use a single priority-ordered software queue feeding the mailboxes, or configure the peripheral to prioritize by ID.
- **Timestamping:** use the hardware receive timestamp (where available) for sensor fusion and latency measurement, instead of the time the ISR ran.
- **Loopback and self-test modes:** use them in bring-up and production test.

#### Bus-Off and Error Handling

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: error counters exceed threshold
    ErrorPassive --> ErrorActive: counters recover
    ErrorPassive --> BusOff: transmit error counter exceeds limit
    BusOff --> Recovering: recovery policy allows (delay / manual / automatic)
    Recovering --> ErrorActive: bus recovery sequence complete
    BusOff --> SafeState: repeated bus-off or critical node
```

A node in **bus-off** state stops participating. The stack must decide a recovery policy (automatic after a delay, limited number of retries, or require supervisor action), count occurrences, and put the robot into a defined safe state when a safety-relevant node loses its bus. Automatic immediate recovery from a persistent wiring fault produces repeated bus disruptions, so use a back-off delay and a retry limit.

#### Segmented Transport (ISO-TP / ISO 15765-2) for Messages Over 8 Bytes

ISO-TP splits messages across frames with four frame types (single, first, consecutive, flow control) and receiver-controlled flow control (block size and separation time). It is common for diagnostics and bulk transfers (for example firmware update or large parameter blocks). Account for its **timing parameters** and for the fact that it adds latency and state per concurrent transfer. Safety-critical periodic data should be designed to fit in a single frame.

#### CANopen Essentials

| Element | Purpose |
| --- | --- |
| **Object dictionary (OD)** | Table of addressable parameters (index and subindex) describing a node's data and configuration |
| **PDO (process data object)** | Real-time, unconfirmed messages mapping OD entries to CAN frames, event-, time-, or sync-triggered |
| **SDO (service data object)** | Confirmed, segmented access to OD entries for configuration |
| **NMT (network management)** | Node state control (pre-operational, operational, stopped) and heartbeat/boot-up |
| **SYNC / TIME / EMCY** | Synchronization, time distribution, and emergency messages |
| **Device profiles (for example CiA 402 drives)** | Standardized behavior and state machines for motion devices |

Open-source stacks (for example CANopenNode) and commercial stacks exist. Verify the license, supported MCU ports, conformance status, and the version of the specification implemented. The CiA 402 drive state machine is a good example of a protocol-defined state machine that the firmware must implement exactly.

### Industrial Ethernet and EtherCAT (Overview)

**EtherCAT** processes frames on the fly: a master sends a frame that passes through each slave, which reads and writes its portion of the data as the frame passes, giving very short and deterministic cycle times. Slaves require a dedicated EtherCAT slave controller (ESC), typically a hardware block or external chip, and firmware interacts with it through process-data memory and the ESC's state machine (Init, Pre-Operational, Safe-Operational, Operational). The MCU's job is to map application variables to process-data objects, handle mailbox protocols (CoE, the CANopen over EtherCAT layer), and meet the synchronization (distributed clocks) timing.

| Aspect | Guidance |
| --- | --- |
| **Slave implementation** | Use a certified ESC and a vendor stack, and run the conformance tests. Writing a protocol from scratch is rarely justified |
| **Synchronization** | Distributed clocks give sub-microsecond alignment of outputs across nodes. Tie the control interrupt to the SYNC signal |
| **Cycle timing** | The control loop runs in lockstep with the bus cycle. The MCU must finish input processing and output computation inside the cycle |
| **Master side** | Usually a Linux or RTOS PC-class system with a real-time master stack. MCUs are usually slaves |
| **Safety** | Black-channel safety protocols (for example FSoE) can run over standard EtherCAT, with their own certification requirements |

For general Ethernet on an MCU, a lightweight TCP/IP stack is needed, covered next.

### TCP/IP Stacks on MCUs

| Stack | Character | Notes |
| --- | --- | --- |
| **lwIP** | Widely used, small footprint, raw/netconn/socket APIs | Many vendor SDKs integrate it. Tune memory pools and buffer counts |
| **FreeRTOS+TCP** | Integrated with FreeRTOS | Zero-copy buffer design |
| **Zephyr networking** | Full-featured, devicetree integrated | Supports IPv4/IPv6, sockets, many link types |
| **Azure RTOS NetX (Eclipse ThreadX NetX)** | Commercial-heritage stack | Verify current licensing |
| **Vendor-supplied stacks (ESP-IDF, Mbed, etc.)** | Tightly integrated | Version-specific behavior |

Key engineering points:

1. **Memory is the constraint.** Receive buffers, transmit buffers, and PCB/connection state dominate RAM. Configure the pool sizes from the number of concurrent connections and the maximum segment size, not from defaults.
2. **Zero-copy paths:** the Ethernet MAC DMA descriptors should point directly into network buffers to avoid copies. Descriptor rings and buffers must be in DMA-reachable, cache-managed memory.
3. **Prefer UDP for real-time telemetry and setpoints** (no head-of-line blocking from retransmission), and TCP for configuration, file transfer, and anything that needs ordered reliable delivery.
4. **TCP on lossy wireless links** can stall control traffic while retransmitting. Keep control and bulk traffic on separate sockets, and ideally separate links.
5. **Timeouts and keepalives:** set application-level heartbeats. Detecting a dead peer by TCP timeout alone can take minutes.
6. **Network jitter:** standard Ethernet with a switch is not deterministic under load. Use traffic prioritization (VLAN PCP and DSCP), TSN where available, or isolate real-time traffic on a dedicated network.
7. **Security:** disable unused services, apply TLS (mbedTLS, wolfSSL) for external links, and keep the stack patched. A network-facing MCU is an attack surface.

**lwIP-style configuration sketch (names illustrative, verify against the version in use):**

```c
/* lwipopts.h excerpt: size from actual needs */
#define MEM_SIZE                (16 * 1024)
#define PBUF_POOL_SIZE          16
#define PBUF_POOL_BUFSIZE       LWIP_MEM_ALIGN_SIZE(TCP_MSS + 40 + PBUF_LINK_ENCAPSULATION_HLEN)
#define MEMP_NUM_TCP_PCB        4
#define MEMP_NUM_UDP_PCB        4
#define TCP_MSS                 1460
#define TCP_SND_BUF             (4 * TCP_MSS)
#define TCP_WND                 (4 * TCP_MSS)
#define LWIP_CHECKSUM_ON_COPY   0
#define CHECKSUM_GEN_IP         0     /* only if the MAC offloads checksums */
#define LWIP_NETIF_STATUS_CALLBACK 1
```

When using a socket or netconn API on an RTOS, run the stack in its own task (the *tcpip thread*) and communicate with application tasks through its mailbox, which provides serialization without global locks.

### Wireless Stacks

#### BLE

BLE layers: PHY, link layer (advertising, connections, scheduling), L2CAP, ATT/GATT (attribute protocol and services), and GAP (roles and discovery). Most MCUs use a vendor-provided or open-source controller and host (for example Zephyr's Bluetooth stack, NimBLE, or a vendor SoftDevice), with strict real-time requirements on the radio timing that make it a poor fit for hand-rolled code.

| Concern | Guidance |
| --- | --- |
| **Connection interval and latency** | Trade responsiveness for energy. Short intervals give lower latency and higher power |
| **MTU and data length extension** | Increase throughput by sending larger packets per event |
| **Notifications vs indications** | Notifications are unacknowledged at the application level, indications are acknowledged |
| **Security** | Use LE Secure Connections with authenticated pairing for control interfaces. Open, unauthenticated GATT write access to a robot is a safety and security hazard |
| **Coexistence** | A shared 2.4 GHz band (Wi-Fi, 802.15.4) requires coexistence configuration |
| **Real-time control** | BLE connection events are periodic with jitter, so avoid using it for closed-loop control. Use it for configuration, telemetry, and supervisory commands with a heartbeat and a fail-safe stop |

#### Wi-Fi, 802.15.4 (Thread/Zigbee), LoRa/LoRaWAN, and Sub-GHz Proprietary Links

- **Wi-Fi:** high throughput, high power, variable latency. Use for video, cloud connectivity, and ROS bridge links. Account for reconnection behavior and roaming delays in the robot's safe-state logic.
- **802.15.4-based (Thread, Zigbee):** low rate, mesh, low power. Thread provides IPv6 connectivity (6LoWPAN) and sleepy end devices.
- **LoRa / LoRaWAN:** long range and very low data rate, regulated duty cycles, and high airtime per packet, so only small, infrequent payloads are viable. Compute airtime and duty-cycle limits before designing the message set.
- **Proprietary sub-GHz links:** flexible but require careful regulatory compliance and a custom reliability layer.

For all wireless links, define **link-loss behavior**: how long the robot continues under the last command, when it decelerates, and when it stops. This policy is a safety requirement and not a communication detail.

### Application-Level Protocols and Middleware

#### micro-ROS (XRCE-DDS)

micro-ROS lets MCUs participate in a ROS 2 graph. The MCU runs a **micro XRCE-DDS client** and communicates over a serial, UDP, or custom transport with an **agent** on a host that bridges to the full DDS network [verify details against the micro-ROS release in use].

```mermaid
flowchart LR
    subgraph MCU["Microcontroller (RTOS)"]
        APP["micro-ROS application: rclc nodes, publishers, subscribers"]
        XC["Micro XRCE-DDS client"]
        TR["Transport: serial / UDP / CAN-bridge"]
    end
    AG["micro-ROS Agent (on host)"]
    DDS["ROS 2 / DDS graph"]
    APP --> XC --> TR --> AG --> DDS
```

| Design consideration | Guidance |
| --- | --- |
| **Static memory** | Configure the maximum number of publishers, subscribers, and message sizes at build time. Dynamic allocation after initialization is discouraged |
| **Transport** | Serial with framing (HDLC-style) is common over UART or USB CDC. UDP over Ethernet or Wi-Fi is also supported |
| **QoS** | Best-effort QoS suits high-rate sensor streams. Reliable QoS adds retransmission state and latency |
| **Executor timing** | The executor and transport run in tasks with defined priorities. Avoid blocking in callbacks |
| **Agent availability** | Handle agent loss and reconnection explicitly in the application state machine |
| **Message types** | Use compact message definitions. Large messages (point clouds, images) belong on a more capable processor |

#### MQTT, CoAP, and LwM2M

- **MQTT:** publish/subscribe over TCP through a broker. Small header, topic hierarchy, QoS 0/1/2, retained messages, and last-will messages (useful to signal a node that vanished). Good for telemetry and fleet integration, not for hard real-time control.
- **CoAP:** REST-like protocol over UDP with optional confirmable messages. Small footprint, resource observation, block-wise transfer. Suits constrained wireless networks.
- **LwM2M:** device-management layer (object model, firmware update object, bootstrap) typically over CoAP.

#### MAVLink

A lightweight, code-generated message framing format with message IDs, sequence numbers, CRC (with a per-message extra seed that guards against schema mismatch), and optional signing in newer versions. Widely used for UAV and rover telemetry and command. Implement heartbeat supervision and treat the command set (arm, disarm, mode change) as a security-relevant interface.

#### Modbus

A simple master/slave register protocol. RTU frames are delimited by idle time (at least 3.5 character times in the classic specification, with fixed values recommended above 19200 baud), include a 16-bit CRC, and address up to 247 slaves on RS-485. Implementation is small, but the timing-based framing needs a hardware timer or a reliable idle-line interrupt. Modbus offers no authentication in its basic forms, so do not expose it to untrusted networks.

### Concurrency Architecture for Communication Software

#### Task and Queue Structure

```mermaid
flowchart LR
    ISR_RX["RX ISR / DMA callbacks"] --> RXQ["Bounded RX queue / ring"]
    RXQ --> PARSE["Protocol task: framing, CRC, dispatch"]
    PARSE --> EVQ["Application event queues"]
    EVQ --> APP["Application tasks / active objects"]
    APP --> TXQ["Priority TX queue"]
    TXQ --> TXT["TX task: owns the peripheral"]
    TXT --> DMA_TX["DMA / hardware TX"]
    DMA_TX --> ISR_TX["TX-complete ISR"]
    ISR_TX --> TXT
    PARSE -. "counters, faults" .-> DIAG["Diagnostics / supervisor"]
```

Rules:

1. **One task owns each peripheral's transmit path.** Other tasks send messages to it. This eliminates peripheral-level mutexes and priority-inversion hazards (the gatekeeper pattern).
2. **All queues are bounded, with an explicit overflow policy** (drop newest, drop oldest, or raise a fault) chosen per message class. Never silently drop commands, and never let logging block control.
3. **Prioritize the protocol task** according to the deadline of the traffic it carries, and analyze it as part of the system's response-time analysis.
4. **Separate control and bulk traffic** into different queues (and where possible different channels) so that a firmware update or log burst cannot delay a setpoint.
5. **Deliver parsed messages by value or by pooled buffer** with explicit ownership, avoiding references into a ring that the producer may overwrite.

#### Buffer Pools and Zero-Copy

A fixed-block pool gives deterministic allocation for packet buffers. Descriptor-based pipelines (Ethernet DMA, USB endpoints, BLE controllers) benefit from passing buffer pointers through layers with a reference-count or single-owner discipline.

```c
typedef struct { uint8_t data[MTU]; uint16_t len; uint8_t owner; } pktbuf_t;
static pktbuf_t pool[N_PKT];
static uint32_t  pool_free_mask;

pktbuf_t *pkt_alloc(void);              /* O(1), returns NULL when exhausted: count and handle */
void      pkt_free(pktbuf_t *p);        /* only the current owner frees */
```

Define who frees a buffer at every handoff (the receiver after processing, or the transmit-complete callback). Double frees and leaks both appear as slow failures in the field. Count allocation failures and the pool's high-water mark.

### Timing, Latency, and Determinism

End-to-end latency for a control message crossing a link is the sum of stages:

$$L_{e2e} = t_{sample} + t_{encode} + t_{queue,tx} + t_{arb/medium} + t_{wire} + t_{isr,rx} + t_{queue,rx} + t_{parse} + t_{task\ wakeup} + t_{apply}$$

Worst-case analysis uses the maximum of each term. The wire time for a frame of $N$ bytes (including overhead) at bit rate $R_b$ is $t_{wire} = 8N / R_b$ (plus any bit-stuffing or encoding expansion). For a periodic control loop with period $T_c$, the message latency plus jitter should consume only a small fraction of $T_c$, otherwise the loop's phase margin degrades.

| Latency source | Mitigation |
| --- | --- |
| Queueing behind lower-priority traffic | Priority queues, shaping, separate channels |
| Arbitration or polling delay | Priority arbitration (CAN), scheduled access (TDMA/EtherCAT), shorter polling cycles |
| ISR and task wake-up delay | High-priority protocol task, direct ISR-to-task notification, hardware timestamps |
| Retransmission | Avoid reliable transport for periodic state, use latest-value semantics |
| Batching/Nagle-like delays | Disable coalescing for control sockets (for example `TCP_NODELAY`) or use UDP |
| Clock synchronization error between nodes | Timestamped messages and a time-sync protocol (PTP, EtherCAT DC, CANopen TIME, custom sync frames) |

**Time synchronization:** when sensor fusion or coordinated motion requires a common timebase, either distribute a periodic sync frame and timestamp locally on reception with the hardware timer, or use a protocol with hardware-assisted timestamping (IEEE 1588 PTP, EtherCAT distributed clocks). Account for the message's own propagation and processing delay.

### Safety and Security in Communication Stacks

#### Safety Communication (Black Channel Principle)

The **black channel** approach treats the underlying communication as untrusted and adds a safety layer that detects every failure mode: corruption, repetition, loss, insertion, incorrect sequence, delay, masquerade, and addressing errors. A typical safety frame adds:

| Safety measure | Failure mode addressed |
| --- | --- |
| **CRC (typically stronger than the link CRC)** | Corruption |
| **Sequence number / counter** | Repetition, loss, reordering, insertion |
| **Time-out / watchdog on reception** | Delay, loss, stuck sender |
| **Unique connection or source ID** | Masquerade, misaddressing |
| **Redundant or inverted data** | Undetected corruption within the stack |
| **Heartbeat** | Liveness |

Established safety protocols (for example PROFIsafe, FSoE, CIP Safety, and CANopen Safety/openSAFETY-like profiles) exist and are certified, which is generally preferable to inventing one. Obligations for functional safety (IEC 61508, ISO 13849, IEC 61784-3 for safety fieldbus profiles) depend on the safety integrity level or performance level and on jurisdiction, so confirm with compliance specialists. A general-purpose stack is not automatically suitable for safety functions.

**Fail-safe reaction on link loss** is part of the safety design: define the time-out per message class, the reaction (hold, ramp down, stop, brake), and the recovery procedure. The reaction must not depend on the communication stack that has just failed. Hardware-level mechanisms (watchdogs, safe torque off) remain authoritative.

```c
typedef struct { uint32_t last_rx_ms; uint8_t last_seq; uint32_t timeout_ms; bool valid; } rx_supervisor_t;

void rx_supervise(rx_supervisor_t *s, bool new_frame, uint8_t seq)
{
    uint32_t now = time_ms();
    if (new_frame) {
        if ((uint8_t)(seq - s->last_seq) != 1U && s->valid) comm_fault(COMM_SEQ_GAP);
        s->last_seq = seq; s->last_rx_ms = now; s->valid = true;
    }
    if (s->valid && (uint32_t)(now - s->last_rx_ms) > s->timeout_ms) {
        s->valid = false;
        comm_fault(COMM_TIMEOUT);          /* triggers the defined safe reaction */
    }
}
```

#### Security

| Threat | Mitigation |
| --- | --- |
| **Eavesdropping** | Encrypt sensitive links (TLS/DTLS, BLE LE Secure Connections, AEAD at the application layer) |
| **Spoofing and injection** | Authenticate peers (certificates, pre-shared keys per device, message authentication codes, CAN SecOC-style schemes) |
| **Replay** | Counters, nonces, or timestamps covered by the authentication tag |
| **Denial of service** | Rate limiting, bounded queues and connection counts, and authenticated management traffic |
| **Parser exploits** | Strict length validation, fuzzing, bounded recursion in decoders, memory-safe languages where practical |
| **Unauthenticated debug/command interfaces** | Remove or authenticate them in production, and apply least privilege to remote commands |
| **Credential storage** | Keep keys in protected storage (secure element, TrustZone, write-protected flash), never in source |
| **Supply chain and firmware updates** | Signed images and authenticated update channels |

Physical buses such as CAN, RS-485, and I²C have no built-in authentication. Anyone with physical access can inject frames, so critical commands on externally reachable buses need application-layer authentication, or the bus must be treated as inside the trusted boundary and physically protected. The resources and key management needed for message authentication on small MCUs (for example CMAC with a truncated tag in a CAN frame, with a freshness counter) trade strength for payload space, and must be evaluated for the threat model.

### Diagnostics and Observability

| Metric / feature | Purpose |
| --- | --- |
| **Per-channel counters** (frames RX/TX, CRC errors, framing errors, overruns, drops, retransmissions, timeouts, bus-off events) | Health and trend monitoring |
| **Queue and pool high-water marks** | Right-sizing and early warning |
| **Latency histograms** (timestamp at send and at apply) | Verify real-time budgets |
| **Bus load measurement** | Compare against the design utilization target |
| **Protocol tracing hooks** (compile-time optional) | Debugging without a bus analyzer |
| **Bus analyzers** (CAN analyzers, logic analyzers with protocol decoders, Wireshark with appropriate adapters) | Independent verification |
| **Error injection** | Validate error paths (corrupt CRCs, drop frames, delay frames, flood the bus) |
| **Loopback / echo test modes** | Production test and bring-up |

**Output** (illustrative diagnostics report for one channel; values are examples):

```text
chan=can0  rx=1843201 tx=921600 crc_err=0 rx_overrun=0 rx_drop=0 tx_timeout=0
           bus_off=0 err_passive=1 busload_pct_peak=41.2 rxq_hwm=7/32 latency_us_p99=410
chan=uart2 rx=88213 frame_err=3 crc_err=3 parser_resync=3 rb_dropped=0 timeouts=0
```

### Testing Strategy

| Test | Purpose |
| --- | --- |
| **Host-based unit tests** | Parsers, CRC, serializers, ARQ state machines, and schedulers tested on a PC with scripted byte streams |
| **Fuzzing** | Feed random and mutated frames to parsers and deserializers under sanitizers (ASan, UBSan) with coverage-guided fuzzers |
| **Conformance tests** | CANopen, EtherCAT, USB, BLE, and Bluetooth/Wi-Fi certification suites for standardized stacks |
| **Hardware-in-the-loop** | Real peripherals, buses, and injected faults (bus shorts, disconnects, noise) |
| **Timing tests** | Measure worst-case latency and jitter under load with the bus analyzer and GPIO toggling |
| **Stress and soak** | Saturated buses, long runs, many connect and disconnect cycles, memory pool exhaustion |
| **Fault-injection** | Corrupted CRCs, sequence gaps, delayed or duplicated frames, bus-off, link loss, brownouts |
| **Interoperability** | Different vendor implementations, old and new firmware versions on the same network |
| **Regression recording** | Replay captured traces (candump, pcap) against the stack on the host |

**Example: host-side parser fuzz harness (libFuzzer-style)**

```c
#include <stdint.h>
#include <stddef.h>

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
{
    parser_t p = {0};
    frame_t  f;
    for (size_t i = 0; i < size; i++) {
        (void)parser_feed(&p, data[i], &f);     /* must never crash, overflow, or hang */
    }
    return 0;
}
```

### Footprint and Performance Tuning

| Technique | Effect | Caution |
| --- | --- | --- |
| Hardware CRC/AES/hash engines | Lower CPU use and latency | Verify configuration (polynomial, reflection) and DMA interplay |
| DMA for all bulk RX/TX | Frees CPU and reduces jitter | Cache and alignment management |
| Hardware acceptance filters (CAN, MAC address filters) | Lower interrupt rate | Document and test the filter configuration |
| Static buffer pools sized from analysis | No fragmentation, bounded memory | Pool exhaustion must be handled |
| Compile-time feature selection (Kconfig, `#define`) | Remove unused protocols and diagnostics | Test every supported configuration |
| Compact encodings (scaled integers, bit-packing) | Smaller frames, shorter air or bus time | Document the encoding. Validate precision |
| Aggregation of small messages | Fewer headers and wake-ups | Adds latency, bounded by a maximum delay |
| Link-time garbage collection and size optimization | Smaller flash footprint | Re-measure timing and stack |
| Offload to a companion network processor or modem | Removes heavy stacks from the main MCU | Adds an interface and a failure mode |

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Parsing or protocol logic inside ISRs | Long ISRs, missed deadlines, data races | ISRs move bytes and notify. A task parses |
| No framing resynchronization | One corrupted byte desynchronizes the stream permanently | Delimiters or sync words plus inter-byte timeouts |
| Trusting length fields from the wire | Buffer overflow, hang, or memory corruption | Validate against the maximum before use |
| Casting byte buffers to structs | Misaligned access faults, endianness bugs, version fragility | Explicit field-by-field serialization |
| Unbounded or unprotected queues | Memory exhaustion or silent loss | Bounded queues, overflow policy, drop counters |
| RS-485 direction released too early or late | Truncated frames or missed replies | Use the transmission-complete event, size turnaround delays from the protocol |
| Interrupt-per-byte at high baud rates | CPU saturation | DMA or FIFO with idle-line or watermark interrupts |
| CRC parameter mismatch | Every frame rejected, or hardware and software CRCs disagree | Test with a known check vector and document init, polynomial, reflection, and final XOR |
| Cache incoherency on DMA buffers | Stale or corrupted received data | Clean/invalidate or non-cacheable regions, aligned buffers |
| Reliable transport used for periodic state | Latency spikes from head-of-line blocking | Latest-value semantics with sequence counters |
| Non-idempotent commands with retransmission | Action executed twice | Idempotent command design or duplicate suppression by sequence ID |
| Infinite retries | Stuck tasks and bus flooding | Retry limits, backoff, and escalate to a fault |
| CAN transmit priority inversion in mailboxes | Low-priority frame transmitted ahead of urgent frame | Software priority queue, or peripheral configured for ID-ordered transmission |
| Immediate automatic bus-off recovery | Repeated disruption of a faulty bus | Backoff, retry limits, supervisor-controlled recovery |
| Control and bulk traffic share one queue or channel | Firmware update or logging stalls control | Separate queues and bandwidth budgets, and ideally separate channels |
| Wireless link-loss behavior undefined | Robot continues moving after losing the operator | Defined timeout and safe reaction, independent of the stack |
| Unauthenticated command interface | Remote takeover | Authentication, encryption, and least-privilege commands |
| Timing-based framing (Modbus RTU idle gaps) with jittery scheduling | Merged or split frames | Hardware timer or idle-line interrupt, not task-level timing |
| Stack memory defaults left untuned (lwIP, BLE, micro-ROS) | Exhaustion under load or wasted RAM | Size pools and buffers from analysis and measure high-water marks |
| Assuming TCP/IP or Wi-Fi is deterministic | Missed deadlines under load | Use deterministic media for control, or isolate and prioritize traffic |
| Skipping diagnostics counters | Field failures cannot be diagnosed | Counters, tracing hooks, and telemetry at every layer |
| Writing a safety protocol from scratch | Undetected failure modes, certification problems | Use certified safety profiles and follow the applicable standard |

### Design Checklist

- [ ] Requirements captured per link: latency, determinism, throughput, topology, distance, node count, error environment, safety integrity, power
- [ ] Protocol and physical layer chosen from requirements, with footprint and ecosystem verified
- [ ] Layered architecture defined, with buffer ownership and ISR-to-task handoff documented at each boundary
- [ ] DMA, FIFOs, and hardware filters used, with cache and alignment handling verified
- [ ] Framing method selected, with resynchronization and inter-byte timeouts
- [ ] Every wire-originated length, index, and enumeration validated before use
- [ ] Integrity measures defined per message class (CRC, sequence counters, timeouts, MACs), and CRC parameters verified against test vectors
- [ ] Serialization is explicit, versioned, endian-defined, and independent of compiler layout
- [ ] Delivery semantics chosen per data class (latest-value, acknowledged, reliable bulk), with idempotent commands
- [ ] All queues and pools are bounded, with overflow policies, drop counters, and high-water monitoring
- [ ] One owner task per peripheral transmit path, with prioritized transmit queues
- [ ] Control, safety, and bulk traffic separated by priority, bandwidth budget, or physical channel
- [ ] CAN specifics: ID allocation, bus-load analysis, acceptance filters, bus-off policy, and transmit ordering verified (where applicable)
- [ ] Link-loss and peer-loss reactions defined per message class and independent of the failed stack
- [ ] Safety messages use certified or analyzed black-channel protection where required
- [ ] Authentication, encryption, and access control defined by the threat model, with keys stored securely
- [ ] Diagnostics counters, tracing, and latency measurements available at runtime
- [ ] Parsers fuzzed, fault injection and soak tests automated, and conformance tests run where applicable
- [ ] Stack versions, generators, and schema definitions pinned and recorded

**Conclusion**

A communication stack on a microcontroller is a pipeline of small, bounded components: peripheral drivers that move bytes with DMA and thin ISRs, a framing layer that finds message boundaries and recovers from corruption, an integrity layer that detects errors, a serialization layer with explicit and versioned wire formats, a delivery layer whose semantics match each data class, and an application layer that consumes typed messages through bounded queues with clear buffer ownership. Protocol choice follows requirements: SPI and I²C for on-board peripherals, CAN and CANopen for distributed control, EtherCAT for synchronized multi-axis motion, TCP/IP, BLE, and Wi-Fi for host and fleet connectivity, and middleware such as micro-ROS, MQTT, or MAVLink for integration. Real-time behavior comes from priority separation, bounded queues, and latency analysis, and safety and security come from end-to-end protection, authenticated interfaces, and defined fail-safe reactions that do not depend on the stack that failed. Validated with fuzzing, fault injection, timing measurements, and always-on diagnostics counters, this structure yields communication software whose behavior under load and under failure is understood and defended.

**Related Topics**

- CAN FD, CANopen CiA 402 drive profile, and Cyphal/DroneCAN message design
- EtherCAT slave implementation and distributed clock synchronization
- Time-Sensitive Networking (TSN) profiles and deterministic Ethernet
- micro-ROS internals, QoS tuning, and DDS-XRCE transports
- BLE host and controller architecture, GATT service design, and secure pairing
- Functional safety communication profiles (PROFIsafe, FSoE, CIP Safety) and the black channel principle
- Message authentication on constrained buses (SecOC, CMAC, AEAD) and key management
- Wireless coexistence, link-budget analysis, and regulatory duty-cycle limits
- Protocol fuzzing, formal verification of protocol state machines, and conformance testing
- Gateway design between fieldbuses, Ethernet, and ROS 2