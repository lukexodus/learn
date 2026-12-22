## Simplex, Half Duplex, and Full Duplex Operation


### Overview

**Transmission mode** (also called **communication direction** or **duplex mode**) describes *in which direction(s) information may flow on a link, and whether both directions may be used at the same time*. There are three modes:

| Mode | Direction of flow | Simultaneous both ways? |
| --- | --- | --- |
| **Simplex** | One direction only, fixed | No (there is only one direction) |
| **Half duplex** | Both directions, but one at a time | No |
| **Full duplex** | Both directions | Yes |

In industrial networks this choice drives cable counts, protocol design, latency, and the way multiple devices share a medium. RS-485 fieldbuses (Modbus RTU, PROFIBUS DP), HART loops, switched Ethernet, and one-way sensor broadcasts each use a different mode, and a technician who cannot tell them apart will misdiagnose collisions, "bus turnaround" problems, and duplex mismatches.

**Learning Path**

1. We need the prerequisites first because "direction" only has meaning once you know what a transmitter, a receiver, and a shared medium are.
2. We learn **simplex** first because it has only one direction, so there is nothing to coordinate.
3. We learn **half duplex** second because it adds the central new problem: two parties must *take turns* on one channel.
4. We learn **full duplex** third because it removes the turn-taking by separating the two directions, which requires new ideas (separate paths, echo cancellation, or hybrids).
5. We then compare the modes, look at industrial examples, and examine common faults.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Transmitter (Tx) and receiver (Rx) | The Tx drives a signal onto the medium. The Rx reads the signal from the medium. A device that has both is called a **transceiver**. |
| Medium | The physical path carrying the signal (copper pair, fiber, radio channel). |
| Point-to-point vs multidrop | Point-to-point links connect exactly two devices. A multidrop bus connects many devices to one shared medium. |
| Bandwidth and bit rate | Bandwidth (Hz) is the width of a frequency range. Bit rate (bit/s) is the number of bits sent per second. |
| Collision | Two devices transmitting on the same shared channel at the same time, corrupting each other's signals. |
| Differential signaling | Sending a signal as the voltage *difference* between two wires, which rejects noise common to both. |
| Latency | The time between sending a message and its arrival or its response. |

**Checkpoint (Prerequisites).**

1. What happens if two transmitters drive the same single copper pair at the same moment? Answer: their signals superimpose and corrupt each other (a collision or bus contention).
2. Name the minimum hardware a device needs to both send and receive. Answer: a transmitter and a receiver, together called a transceiver.

---

### Concrete Analogies

- **Simplex** is a radio broadcast or a public-address system. The announcer talks, the audience listens, and the audience cannot answer through the same system.
- **Half duplex** is a walkie-talkie. Both people can talk, but only one at a time. After speaking, you say "over" to hand the channel to the other person.
- **Full duplex** is a telephone conversation. Both people can speak and hear simultaneously.

```mermaid
flowchart LR
    subgraph SX["Simplex"]
        A1["Device A (Tx only)"] -->|"data"| B1["Device B (Rx only)"]
    end
    subgraph HD["Half duplex"]
        A2["Device A (Tx/Rx)"] <-->|"one direction at a time"| B2["Device B (Tx/Rx)"]
    end
    subgraph FD["Full duplex"]
        A3["Device A (Tx/Rx)"] -->|"path 1"| B3["Device B (Tx/Rx)"]
        B3 -->|"path 2"| A3
    end
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Simplex, half duplex and full duplex comparison (svg_diagram)">
<title>Simplex, Half Duplex, and Full Duplex (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Three Transmission Modes (svg_diagram)</text>
<text x="30" y="72" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Simplex</text>
<rect x="150" y="48" width="110" height="46" rx="6" fill="#1f5fa6" />
<text x="205" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Sender</text>
<rect x="500" y="48" width="110" height="46" rx="6" fill="#444444" />
<text x="555" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Receiver</text>
<line x1="262" y1="71" x2="496" y2="71" stroke="#1f5fa6" stroke-width="3" marker-end="url(#arrR)" />
<text x="380" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">one fixed direction</text>
<text x="30" y="182" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Half duplex</text>
<rect x="150" y="150" width="110" height="64" rx="6" fill="#1f5fa6" />
<text x="205" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Device A</text>
<text x="205" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Tx or Rx</text>
<rect x="500" y="150" width="110" height="64" rx="6" fill="#c2570c" />
<text x="555" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Device B</text>
<text x="555" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Tx or Rx</text>
<line x1="262" y1="182" x2="496" y2="182" stroke="#1f5fa6" stroke-width="3" stroke-dasharray="8 5" marker-end="url(#arrR)" />
<line x1="496" y1="190" x2="262" y2="190" stroke="#c2570c" stroke-width="3" stroke-dasharray="8 5" marker-end="url(#arrL)" opacity="0.55" />
<text x="380" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">shared channel, alternating turns</text>
<text x="30" y="282" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Full duplex</text>
<rect x="150" y="250" width="110" height="64" rx="6" fill="#1f5fa6" />
<text x="205" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Device A</text>
<text x="205" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Tx and Rx</text>
<rect x="500" y="250" width="110" height="64" rx="6" fill="#2e7d32" />
<text x="555" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Device B</text>
<text x="555" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Tx and Rx</text>
<line x1="262" y1="270" x2="496" y2="270" stroke="#1f5fa6" stroke-width="3" marker-end="url(#arrR)" />
<line x1="496" y1="294" x2="262" y2="294" stroke="#2e7d32" stroke-width="3" marker-end="url(#arrG)" />
<text x="380" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">two independent directions, simultaneous</text>
</svg>

---

### Simplex Operation

#### Definition

In **simplex** operation, data flows in **one direction only**, and the direction never changes. One end has a transmitter, the other has a receiver. The receiving end has no way to send anything back over the same link.

#### Characteristics

- **Hardware:** the sender needs only a transmitter and the receiver only a receiver, which reduces cost.
- **No feedback:** the receiver cannot acknowledge data, request a retransmission, or report a fault. Reliability must therefore come from the physical layer (robust coding, shielding) or from error-correcting codes added by the sender (forward error correction).
- **No contention:** there is only one transmitter per link, so there are no collisions.
- **One-to-many is easy:** one sender can feed many receivers (broadcast), because the receivers never transmit.

#### Industrial Examples

| Example | Why it is simplex |
| --- | --- |
| Analog 4–20 mA transmitter feeding a PLC analog input (without HART) | The sensor sends a current-encoded value, and the PLC input cannot send data back on that loop. |
| A sensor with a one-way digital output (for example an encoder with a continuous serial data stream) | The encoder transmits position data, with no return channel. |
| GNSS time and position reception (GPS satellites to a substation clock) | Satellites broadcast and receivers only listen. |
| Radio paging, FM broadcast, and some telemetry beacons | Broadcast-only. |
| Legacy "talker-only" serial devices (for example a scale or a barcode reader that prints a continuous ASCII line) | The device transmits, and the host only receives. |
| Fiber-optic or RS-232 **unidirectional links** used for security | A single fiber (Tx on one side, Rx on the other) physically prevents reverse traffic. These are called data diodes. |
| Digital outputs such as a relay coil drive | One-way command with no data return. |

**Example (data diode).** In an OT/IT security design, a plant historian is fed from the control network through a data diode. The control side has only an optical transmitter. The enterprise side has only an optical receiver. Because no reverse light path exists, attacks from the enterprise side cannot reach the control side through that link. Because there is no return channel, the receiver cannot request retransmission, so designers use protocols that tolerate loss, such as UDP-style transfers with forward error correction or repeated transmission. The behavior of commercial diodes varies by vendor.

#### Worked Example: Simplex Sensor Frame

A one-way sensor sends a repeated 4-byte frame: 1 sync byte (0xAA), 2 data bytes, 1 checksum byte. Because the receiver cannot request a repeat, the sender repeats the value every 100 ms.

1. Frame size is 4 bytes, so with 8N1 asynchronous characters (10 bits each) a frame is 40 bits.
2. At 9600 bit/s, frame time is $40 / 9600 \approx 4.17$ ms.
3. Channel utilization is $4.17 / 100 = 4.17\%$.
4. If a frame is corrupted, the receiver waits at most one more period (100 ms) for the next good value. The loss of one frame therefore costs 100 ms of data freshness, not retransmission delay.

```python
def make_frame(value):
    hi, lo = (value >> 8) & 0xFF, value & 0xFF
    chk = (0xAA + hi + lo) & 0xFF
    return bytes([0xAA, hi, lo, chk])

def parse_frame(frame):
    if len(frame) != 4 or frame[0] != 0xAA:
        return None                      # cannot ask for a resend: just discard
    if (frame[0] + frame[1] + frame[2]) & 0xFF != frame[3]:
        return None
    return (frame[1] << 8) | frame[2]

good = make_frame(1234)
bad = bytearray(good); bad[2] ^= 0x01     # corrupt one bit

print("Good frame ->", parse_frame(good))
print("Bad frame  ->", parse_frame(bytes(bad)))
```

**Output**

```text
Good frame -> 1234
Bad frame  -> None
```

The receiver silently drops the bad frame and uses the next periodic one.

#### Strengths and Limitations

- **Strengths:** simplest and cheapest hardware, no arbitration, natural fit for broadcast and security isolation.
- **Limitations:** no acknowledgments, no flow control, no remote configuration or diagnostics, and delivery cannot be confirmed from the receiver side.

**Checkpoint (Simplex).**

1. Why can a simplex link not use ARQ (automatic repeat request)? Answer: ARQ requires the receiver to send acknowledgments or retransmission requests back to the sender, which simplex does not allow.
2. Name an industrial simplex link and say how it copes with errors. Answer: a one-way sensor stream or data diode, which copes by periodic repetition, checksums, and forward error correction.

---

### Half-Duplex Operation

#### Definition

In **half-duplex** operation, data can travel in **both directions, but only one direction at a time**. Both ends have a transmitter and a receiver, but they share a single communication channel (one wire pair, one fiber wavelength, or one radio frequency). A device must stop transmitting before it can receive.

#### The Turn-Taking Problem

Because the channel is shared, the system needs rules for who may transmit and when. Four common approaches:

1. **Master–slave polling.** One master addresses a slave, and only the addressed slave replies. This is deterministic and has no collisions. Used by Modbus RTU, PROFIBUS DP, and HART multidrop.
2. **Token passing.** The right to transmit circulates among stations (PROFIBUS master-to-master traffic, ARCNET).
3. **Contention with collision handling.** Stations transmit when the channel appears free, and detect or avoid collisions (CSMA/CD in classic shared Ethernet, CSMA/CA in Wi-Fi and some wireless sensor networks).
4. **Push-to-talk or scheduled slots.** The user presses a key, or a schedule assigns time slots (two-way radio, time-slotted wireless).

#### Bus Turnaround

When a half-duplex device switches from transmitting to receiving (or the reverse), it needs a short guard time, called the **turnaround time**, to let the line settle and the driver disable itself. If a second device starts talking too early, its first bits are lost. If a device holds its driver enabled too long, it corrupts the reply.

**Example (RS-485 driver control).** An RS-485 transceiver has a driver-enable (DE) pin and a receiver-enable (RE) pin. For half-duplex operation the DE and RE pins are often tied together:

1. The master sets DE high and sends the request.
2. After the **last stop bit has actually left the line** (not merely after the UART's transmit register is empty), the master sets DE low, releasing the bus.
3. The master listens for the slave reply until a response timeout.
4. The slave does the same in reverse: it waits for its turn, enables its driver, replies, and releases the bus.

A frequent firmware bug is releasing DE when the software buffer is empty while the UART shift register is still sending the last character. The final byte is then truncated, and the slave sees a CRC or framing error. Some UARTs provide an automatic RS-485 direction-control feature, so behavior depends on the device.

```mermaid
sequenceDiagram
    participant M as Master (RS-485)
    participant S as Slave
    M->>M: Enable driver (DE=1)
    M->>S: Request frame
    M->>M: Wait for last bit, then DE=0
    Note over M,S: Turnaround gap
    S->>S: Enable driver (DE=1)
    S->>M: Response frame
    S->>S: Release driver (DE=0)
    Note over M,S: Bus idle until next request
```

#### Worked Example: Half-Duplex Poll Cycle Time

**Example.** A Modbus RTU master polls 10 slaves on an RS-485 half-duplex bus at 19 200 bit/s with 11-bit characters. The request to read holding registers is 8 bytes. The reply carries 10 data bytes plus 5 bytes of overhead, so it is 15 bytes. Each slave takes 5 ms to prepare its reply, and the inter-frame silence is 1.75 ms at this rate.

1. Character time: $11 / 19\,200 = 0.573$ ms.
2. Request time: $8 \times 0.573 = 4.58$ ms.
3. Reply time: $15 \times 0.573 = 8.59$ ms.
4. Time per slave: request + turnaround/processing + reply + silence $= 4.58 + 5 + 8.59 + 1.75 = 19.92$ ms.
5. Full cycle for 10 slaves: $10 \times 19.92 \approx 199$ ms.

Roughly 25% of each exchange (the 5 ms processing and 1.75 ms silence) is spent not transmitting data. A full-duplex link would not remove the processing time, but would allow overlapping the next request with the previous reply in protocols that support pipelining.

```python
def modbus_cycle_ms(n_slaves, baud, bits_per_char, req_bytes, resp_bytes,
                    slave_delay_ms, silence_ms):
    t_char = bits_per_char / baud * 1000.0
    per_slave = (req_bytes + resp_bytes) * t_char + slave_delay_ms + silence_ms
    return n_slaves * per_slave

for baud in (9600, 19200, 115200):
    print(baud, "bit/s ->", round(modbus_cycle_ms(10, baud, 11, 8, 15, 5, 1.75), 1), "ms")
```

**Output**

```text
9600 bit/s -> 311.4 ms
19200 bit/s -> 199.2 ms
115200 bit/s -> 90.6 ms
```

Note: this simplified calculation uses the 1.75 ms inter-frame delay at all rates. At 9600 bit/s the Modbus specification calls for a 3.5-character silence (about 4.01 ms with 11-bit characters), so the real cycle time would be longer. At 115 200 bit/s the fixed 5 ms slave delay dominates, which shows that raising the baud rate alone yields diminishing returns.

#### Collision Handling in Shared Media

On shared half-duplex Ethernet (10BASE5, 10BASE2, and hub-based 10BASE-T/100BASE-TX), stations use **CSMA/CD (Carrier Sense Multiple Access with Collision Detection)**:

1. **Listen** before sending. If the medium is idle, begin transmitting.
2. **Detect collisions** while transmitting. If a collision occurs, send a jam signal.
3. **Back off** for a random time chosen by **binary exponential backoff**, then retry.

After the $n$-th collision a station waits a random number of slot times chosen from $0$ to $2^{\min(n,10)} - 1$, and gives up after 16 attempts.

To detect a collision, a sender must still be transmitting when the collision signal returns. This gives the **minimum frame length** rule:

$$T_{frame,min} \ge 2\,T_{prop,max}$$

For 10 Mbit/s Ethernet the slot time is 512 bit times, which is $51.2\ \mu s$, corresponding to a 64-byte minimum frame. This limits the network's physical diameter. At 100 Mbit/s the same 512-bit slot time shrinks to $5.12\ \mu s$, so the allowed collision domain is much smaller (the rule of thumb is about 205 m diameter for 100BASE-TX with repeaters, though exact limits depend on the repeater class and cabling). Gigabit half duplex needed **carrier extension** and **frame bursting** to keep the slot time workable, and it is essentially never used in practice.

**Example.** At 10 Mbit/s, the minimum frame of 64 bytes (512 bits) takes $512 / 10^7 = 51.2\ \mu s$. With a signal speed of about $2 \times 10^8$ m/s on copper, a round trip within 51.2 µs allows a one-way path of about 5 km in theory, but repeater and transceiver delays reduce the practical limit substantially (the standard limit is 2500 m for the whole 10 Mbit/s collision domain).

**Throughput under contention.** Shared Ethernet cannot reach its nominal bit rate under heavy load because collisions and backoff waste time. [Unverified] A common textbook rule of thumb is that sustained utilization above roughly 30% to 40% on a busy shared segment leads to noticeable delay, and the figure varies with frame size and number of stations. Because CSMA/CD gives no hard upper bound on delay, it is considered non-deterministic, which is one reason industrial Ethernet moved to switches.

#### Other Half-Duplex Industrial Examples

| System | How half duplex is achieved |
| --- | --- |
| Modbus RTU / ASCII over RS-485 (2-wire) | One shared pair, master-initiated poll, slave reply. |
| PROFIBUS DP (RS-485) | One shared pair; token between masters, poll between master and slaves. |
| HART digital communication | Master–slave, one device speaks at a time (FSK on the loop). |
| FOUNDATION Fieldbus H1 / PROFIBUS PA (31.25 kbit/s) | One shared pair; a Link Active Scheduler grants the right to speak. |
| CAN bus | One shared differential pair; nodes arbitrate by identifier priority, so only one winning node transmits at a time. |
| Two-way radio, WirelessHART, Wi-Fi | One radio channel at a time, using time slots or CSMA/CA. |
| 10BASE-T1S (IEEE 802.3cg multidrop) | Shared single pair, with a PLCA mechanism (Physical Layer Collision Avoidance) giving each node a transmit opportunity. |
| LIN bus | Single wire, master-driven schedule. |

**Example (CAN arbitration).** Two nodes start sending at the same time. Each sends its identifier bit by bit and monitors the bus. A dominant bit (0) overrides a recessive bit (1). A node that sends 1 but reads 0 knows it lost arbitration and immediately stops transmitting, so the lower identifier wins without any data being corrupted. This is **non-destructive bitwise arbitration** (CSMA/CR, collision resolution) rather than collision detection.

#### Strengths and Limitations

- **Strengths:** only one channel (one wire pair or one frequency) needed, which lowers cabling cost; supports many devices on one multidrop bus; mature, inexpensive transceivers.
- **Limitations:** the usable bandwidth is shared by both directions, so effective throughput in each direction is at most the link rate minus the other direction's usage; turnaround overhead; needs an access rule; non-deterministic if contention-based.

**Checkpoint (Half duplex).**

1. Why must an RS-485 master wait for the last bit to leave the line before disabling its driver? Answer: releasing the driver earlier truncates the final character and corrupts the frame.
2. Why does CSMA/CD require a minimum frame length? Answer: a sender must still be transmitting when news of a collision reaches it, so the frame must last at least one round-trip propagation time.
3. Why is polling called deterministic while CSMA/CD is not? Answer: polling gives a fixed, calculable schedule, while CSMA/CD uses random backoff, so worst-case delay is not bounded.

---

### Full-Duplex Operation

#### Definition

In **full-duplex** operation, both ends can transmit **and** receive **at the same time**. The two directions use independent paths, so one direction never blocks the other.

#### Ways to Separate the Two Directions

| Method | How it works | Examples |
| --- | --- | --- |
| **Space division** (separate conductors or fibers) | One pair or fiber for each direction | RS-422 and 4-wire RS-485; 10/100BASE-TX (one pair for Tx, one for Rx); 100BASE-FX; RS-232 (separate TxD and RxD wires) |
| **Frequency division** | Each direction uses a different frequency band on the same medium (this is FDD, frequency-division duplexing) | DSL, cable modems, FDD cellular and radio systems, some power-line carrier links |
| **Time division with very fast switching (TDD)** | Directions alternate in short bursts that appear continuous. [Inference] Strictly this is half duplex made to look full duplex, so classifications differ. | DECT, TD-LTE, some wireless industrial links |
| **Echo cancellation / hybrid** | Both directions share the same wires at the same time, and each end subtracts its own transmitted signal from what it receives | 1000BASE-T (four pairs, each used in both directions simultaneously), 10GBASE-T, 100BASE-T1 and 1000BASE-T1 (single-pair automotive and industrial Ethernet), analog telephone line |

**Example (4-wire vs 2-wire).** A 4-wire RS-485 (RS-422-style) network has separate pairs for master-transmit and slave-transmit. The master's driver is always enabled and slaves listen on one pair. Slaves transmit on the other pair, which only the master listens to. This allows the master to send the next request while the slave is still replying, but it needs two pairs and the slaves still must take turns on the shared slave-to-master pair (so in a multidrop 4-wire bus, the slave side is still half duplex between slaves).

#### Full-Duplex Ethernet

Modern **switched Ethernet** is the dominant full-duplex system in industry:

- Each switch port is connected to one device by a dedicated link, with independent transmit and receive paths (separate pairs in 10/100BASE-TX, separate fibers in 100BASE-FX).
- With the shared medium gone, there is **no collision domain**, so CSMA/CD is switched off and the minimum-frame/distance limit no longer applies. Cable length is then limited by signal attenuation rather than collision timing (about 100 m on twisted pair for the common copper PHYs).
- Each direction runs at the full link rate. A 100 Mbit/s full-duplex link can carry up to 100 Mbit/s each way, so 200 Mbit/s of aggregate throughput.
- IEEE 802.3x **PAUSE** frames provide flow control, letting a receiver ask the sender to stop briefly.
- Autonegotiation (IEEE 802.3 Clause 28) lets the two ends agree on speed and duplex mode.

**Example (aggregate throughput).** On a 1 Gbit/s full-duplex link, each device can send 1 Gbit/s and receive 1 Gbit/s at once, so the aggregate is 2 Gbit/s. On a half-duplex 1 Gbit/s link, the combined sum of transmit and receive traffic cannot exceed 1 Gbit/s.

**Example (EtherCAT and full duplex).** EtherCAT uses a full-duplex physical layer to forward the frame through all devices and back. The frame travels out through each slave in the line, and the last slave in the chain loops it back, so each device effectively sees the frame go both ways. The frame loops back through the same links in the opposite direction, which the duplex capability of the PHYs makes possible. The overall behavior is protocol-specific.

#### Duplex Mismatch

A **duplex mismatch** is one of the most common industrial network faults. It happens when one end of a link operates at full duplex and the other at half duplex, typically because autonegotiation failed or one side was manually forced while the other was left at auto.

**What happens:**

- The full-duplex end transmits whenever it has data and never listens for collisions.
- The half-duplex end follows CSMA/CD. When the full-duplex end transmits while the half-duplex end is also sending, the half-duplex end sees a collision, aborts, and retries.
- The full-duplex end sees truncated frames and counts them as errors (typically CRC and runt-frame errors).

**Symptoms:**

- The link comes up and a ping works, but throughput is poor, especially for sustained transfers such as firmware downloads or historian backfills.
- High error counters on one side: **late collisions**, collisions, and runts on the half-duplex side, and **CRC/FCS errors** and alignment errors on the full-duplex side.
- Small, sporadic messages (a typical control telegram) may work, so cyclic I/O seems normal while bulk traffic fails. This is why the fault is easy to overlook.

**Prevention:**

1. Leave both ends on **autonegotiation** for speed and duplex, unless a specific device requires otherwise.
2. If you force a setting on one end, force the **same** setting on the other. Forcing one end while leaving the other on auto usually causes the auto end to fall back to half duplex, because a forced end does not take part in negotiation (the exact behavior depends on the implementation).
3. For 1000BASE-T and faster, autonegotiation is required by the standard, so forcing is not allowed in the usual sense.
4. Check port statistics on both sides after commissioning.

```mermaid
flowchart TD
    Start["Poor throughput on an Ethernet link"] --> C1{"Errors on port counters?"}
    C1 -- "No" --> Other["Check congestion, VLAN, QoS, application"]
    C1 -- "Yes" --> C2{"Late collisions or runts on one side, CRC on the other?"}
    C2 -- "Yes" --> Mis["Suspect duplex mismatch"]
    C2 -- "No" --> Phys["Check cable, connector, EMI, SFP"]
    Mis --> Fix["Set both ends to auto, or force both to the same speed and duplex"]
    Fix --> Verify["Clear counters and re-check statistics"]
```

#### Echo Cancellation (Concrete First, Then the Principle)

**Concrete picture.** Imagine you and a friend talk over one shared string telephone at the same time. Each of you hears your own voice mixed with your friend's. If you know exactly what you said, you can mentally subtract your own voice and be left with your friend's words.

**Principle.** On a single pair used in both directions simultaneously, a **hybrid circuit** and a **digital echo canceller** estimate how much of the local transmitter signal appears at the local receiver and subtract it. Let $x(t)$ be the signal sent by the local device, $y(t)$ the signal from the remote device, and $h$ the echo path (reflections and coupling). The receiver sees:

$$r(t) = y(t) + (h * x)(t) + n(t)$$

where $*$ denotes convolution and $n(t)$ is noise. The canceller computes an estimate $\hat{h}$ and outputs:

$$\hat{y}(t) = r(t) - (\hat{h} * x)(t)$$

The better $\hat{h}$ matches $h$, the cleaner $\hat{y}(t)$ is. This costs digital signal-processing power and silicon area, which is why echo-cancelled PHYs (1000BASE-T, 10GBASE-T, and the single-pair Ethernet variants such as 100BASE-T1 and 1000BASE-T1) are more complex than separate-pair PHYs. Exact algorithms (typically adaptive filters) are implementation-specific.

#### Full-Duplex Industrial Examples

| System | Notes |
| --- | --- |
| Switched Ethernet (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, CC-Link IE) | Full-duplex point-to-point links between each device and a switch or between daisy-chained devices. |
| RS-232 | Separate TxD and RxD wires, so full duplex on a point-to-point link. |
| RS-422 | Separate Tx pair and Rx pair, point-to-point or one-master multidrop. |
| 4-wire RS-485 (some PROFIBUS DP and motion-control setups) | Master transmit pair and slave transmit pair are separate. |
| SERCOS III | Ring or line over full-duplex Ethernet PHYs. |
| Fiber links (100BASE-FX, 1000BASE-SX/LX) | One fiber (or wavelength) per direction. |
| Telephone-style modems and DSL | FDD or echo cancellation on a single pair. |
| Single-pair Ethernet (10BASE-T1L, 100BASE-T1, 1000BASE-T1) | 10BASE-T1L is full duplex point-to-point over one pair, for field-device connections up to 1000 m (as defined by IEEE 802.3cg). |

**Example (10BASE-T1L vs 10BASE-T1S).** Both are IEEE 802.3cg single-pair Ethernet variants, but they operate differently. 10BASE-T1L is a long-reach point-to-point link that supports full duplex. 10BASE-T1S is a short-reach multidrop variant (up to 25 m) that supports half-duplex operation using PLCA, with an additional point-to-point full-duplex option. This illustrates that duplex mode is a property of the physical layer and topology, not of the "Ethernet" name.

#### Strengths and Limitations

- **Strengths:** highest aggregate throughput (each direction at the full rate), no collisions on a dedicated link, lower and more predictable latency, simple scaling of distance (limited by attenuation, not collision timing), and support for simultaneous request/acknowledge traffic.
- **Limitations:** needs two paths or echo-cancelling hardware; more complex transceivers for single-pair operation; point-to-point topology (multidrop buses are mostly half duplex); duplex mismatch risk if configured inconsistently; the benefit shrinks when traffic is mostly one-way.

**Checkpoint (Full duplex).**

1. What is the aggregate throughput of a 100 Mbit/s full-duplex link? Answer: up to 200 Mbit/s (100 Mbit/s in each direction).
2. Why is CSMA/CD not needed on a full-duplex switched Ethernet link? Answer: each link is a dedicated point-to-point connection with separate transmit and receive paths, so collisions cannot occur.
3. Give the typical symptom pattern of a duplex mismatch. Answer: the link is up but slow, with late collisions/runts on the half-duplex side and CRC errors on the full-duplex side.

---

### Comparison

| Aspect | Simplex | Half duplex | Full duplex |
| --- | --- | --- | --- |
| Direction | One fixed direction | Both, alternating | Both, simultaneous |
| Typical channels | 1 path, 1 direction | 1 shared path | 2 paths (or 1 path with FDD or echo cancellation) |
| Transceiver needs | Tx at one end, Rx at the other | Tx and Rx at both ends | Tx and Rx at both ends, plus separation |
| Return channel for ACK | None | Yes (after the sender finishes) | Yes (concurrent) |
| Collision possibility | None | Yes, unless managed by master, token, or arbitration | None on dedicated links |
| Medium access rule | Not needed | Required | Not needed on point-to-point links |
| Latency | Lowest for one-way data | Includes turnaround and wait for turn | Lowest for two-way data |
| Maximum throughput per direction | Full rate one way | Shared: Tx + Rx total is at most the link rate | Full rate in each direction |
| Cost and wiring | Lowest | Low (one pair) | Higher (two pairs, or complex PHY) |
| Typical industrial use | 4–20 mA, GNSS, data diodes, talker-only devices | RS-485 buses, HART, fieldbus, CAN, wireless | Switched Ethernet, RS-232/422, fiber |

**Key Points**

- **Simplex** has a fixed direction and no return path, so reliability must be built into the sender.
- **Half duplex** shares one channel, so it needs an access method (polling, token, arbitration, or CSMA) and has turnaround overhead.
- **Full duplex** separates the two directions (space, frequency, or echo cancellation), so there are no collisions and throughput doubles in aggregate.
- Do not confuse **bit rate** with **duplex mode**: the same 9600 bit/s can run on a half-duplex 2-wire RS-485 bus or a full-duplex RS-232 link, with very different protocol designs.
- Duplex mode is a property of a **specific link** and often of its topology, not of the protocol family. For example, Ethernet can be half or full duplex depending on the medium and devices.

#### Choosing a Mode

[Inference] The decision flow below is a simplified design heuristic, not a standard procedure.

```mermaid
flowchart TD
    Start["Select a link mode"] --> Q1{"Does the receiver ever need to send data back?"}
    Q1 -- "No" --> Q2{"Is one-way isolation or broadcast desired?"}
    Q2 -- "Yes" --> SIM["Simplex (broadcast or data diode)"]
    Q2 -- "No" --> Q3{"Is feedback worth the cost?"}
    Q3 -- "No" --> SIM
    Q3 -- "Yes" --> Q4
    Q1 -- "Yes" --> Q4{"Many devices on one cable, low cost, modest speed?"}
    Q4 -- "Yes" --> HD["Half duplex (multidrop bus with polling or arbitration)"]
    Q4 -- "No" --> Q5{"Need high throughput, low latency, or simultaneous traffic?"}
    Q5 -- "Yes" --> FD["Full duplex (switched Ethernet, 4-wire, fiber)"]
    Q5 -- "No" --> HD
```

---

### Efficiency and Capacity Calculations

#### Half-Duplex Utilization

Let a request occupy $T_{req}$, the reply occupy $T_{resp}$, and the total of turnaround, processing, and silence gaps be $T_{gap}$. The fraction of a cycle spent on actual data is:

$$U = \frac{T_{req} + T_{resp}}{T_{req} + T_{resp} + T_{gap}}$$

Using the Modbus values from earlier ($T_{req} = 4.58$ ms, $T_{resp} = 8.59$ ms, $T_{gap} = 6.75$ ms):

$$U = \frac{13.17}{19.92} \approx 66.1\%$$

#### Effective Throughput with Shared Capacity

For a half-duplex link of rate $R$ where a fraction $f$ of time is used by the forward direction and $1 - f$ by the reverse direction (ignoring gaps):

$$R_{fwd} = fR, \qquad R_{rev} = (1-f)R, \qquad R_{fwd} + R_{rev} = R$$

For full duplex of rate $R$ per direction:

$$R_{fwd} + R_{rev} = 2R$$

**Example.** A device sends 80 kbit/s of process data to a server and receives 20 kbit/s of commands. Both flows total 100 kbit/s. A half-duplex 128 kbit/s link has enough capacity (78% loaded) but leaves little headroom after gaps and overhead, while a full-duplex 128 kbit/s link would use only 62.5% in the busy direction (80/128) and 15.6% in the other (20/128).

#### Link Turnaround Latency

For a request–response exchange over a link with one-way propagation delay $T_p$:

- **Half duplex:** the link is idle for at least one round trip while the requester waits, and the channel must be turned around twice per exchange.
- **Full duplex:** the sender may issue the next request immediately, as long as the protocol allows more than one outstanding request. If only one request is allowed at a time, the round-trip latency is $2T_p$ plus processing in both modes, and full duplex gains nothing for a single outstanding request.

**Example.** A radio link of 30 km has $T_p = 30\,000 / (3 \times 10^8) = 100\ \mu s$. The round trip is $200\ \mu s$ of pure propagation, which is small compared with a 5 ms slave processing delay, so the processing delay dominates over short and medium distances.

---

### Practical Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| RS-485 replies truncated or corrupted | DE released too early or too late; no bus bias or termination | Driver-enable timing, termination at both ends, fail-safe biasing |
| Two devices answer at once on a 2-wire bus | Duplicate slave addresses, or a device that transmits spontaneously | Address list, device configuration, bus capture |
| Half-duplex bus works at low baud but fails at high baud | Turnaround time larger than the guard interval | Master inter-frame delay, slave response latency |
| Ethernet link up but slow, with late collisions and CRC errors | Duplex mismatch | Port duplex on both ends, autonegotiation settings |
| Intermittent collisions on a "switched" network | A hub, media converter, or device forced to half duplex in the path | Inline hubs, port settings, topology |
| No data received on a diode-isolated link | Reverse-direction protocol (TCP, ARP) cannot cross the diode | Use of one-way-capable protocols such as UDP or a proxy on each side |
| Echo or signal reflections on a single-pair link | Cable defects, impedance mismatch, poor connectors | Cable test, connector quality, link diagnostics |

Observed symptoms vary by device and implementation, so these are starting points rather than definitive diagnoses.

---

### Practice Problems

1. **Classification.** Classify each as simplex, half duplex, or full duplex: (a) GPS receiver reading satellite signals, (b) 2-wire RS-485 Modbus RTU, (c) switched 100BASE-TX with autonegotiation, (d) walkie-talkie, (e) RS-232 between a PC and a PLC using TxD and RxD wires.
2. **Throughput.** A 100 Mbit/s Ethernet link is full duplex and carries 60 Mbit/s one way and 30 Mbit/s the other. What is the aggregate throughput and the utilization in each direction? If the same link ran half duplex, would the traffic fit?
3. **Modbus timing.** At 9600 bit/s with 11-bit characters, find the time of a 12-byte request, then the cycle time to poll 5 slaves if each reply is 9 bytes, each slave needs 4 ms to respond, and the inter-frame silence is 4.01 ms.
4. **CSMA/CD.** At 10 Mbit/s, what is the minimum frame size in bits for a slot time of $51.2\ \mu s$? What happens to that slot time at 100 Mbit/s if the same minimum frame size is kept?
5. **Duplex mismatch.** Port A is forced to 100 Mbit/s full duplex. Port B is set to auto. What duplex does B most likely use, and what error counters would you expect on each side?

**Answers**

1. (a) simplex, (b) half duplex, (c) full duplex, (d) half duplex, (e) full duplex.
2. Aggregate = $60 + 30 = 90$ Mbit/s. Utilization: 60% forward and 30% reverse. In half duplex, the total of 90 Mbit/s would fit in the 100 Mbit/s capacity on paper (90% utilization), but turnaround overhead and contention would make it impractical.
3. Character time = $11/9600 = 1.146$ ms. Request = $12 \times 1.146 = 13.75$ ms. Reply = $9 \times 1.146 = 10.31$ ms. Per slave = $13.75 + 4 + 10.31 + 4.01 = 32.07$ ms. For 5 slaves: about 160 ms.
4. $51.2\ \mu s \times 10 \text{ Mbit/s} = 512$ bits (64 bytes). At 100 Mbit/s with 512 bits, the slot time becomes $512 / (100 \times 10^6) = 5.12\ \mu s$, which shortens the allowed collision-domain diameter.
5. B most likely falls back to half duplex, because a forced port does not take part in autonegotiation (behavior depends on the implementation). Expected counters: late collisions, collisions, and runts on B; CRC/FCS and alignment errors on A.

**Conclusion**

Simplex, half-duplex, and full-duplex operation describe whether a link carries data one way only, both ways in turn, or both ways at once. Simplex is the cheapest and offers natural isolation and broadcast, but gives no feedback. Half duplex shares a single channel between both directions and therefore needs an access method such as polling, token passing, arbitration, or CSMA, with turnaround overhead. Full duplex separates the directions by space, frequency, or echo cancellation, giving the highest throughput and the most predictable latency on point-to-point links, at the price of extra wiring or more complex transceivers. Industrial installations combine all three: 4–20 mA and GNSS (simplex), RS-485 fieldbuses (half duplex), and switched Ethernet (full duplex), and correct commissioning depends on matching duplex settings across every link.

**Related Topics**

- RS-232, RS-422, and RS-485 electrical standards and bus termination
- Bus biasing, fail-safe receivers, and RS-485 driver-enable control
- Modbus RTU framing and timing
- PROFIBUS DP and PA medium access
- CSMA/CD, CSMA/CA, and CAN arbitration
- Ethernet autonegotiation (IEEE 802.3 Clause 28) and duplex mismatch diagnosis
- IEEE 802.3x flow control and IEEE 802.3cg single-pair Ethernet (10BASE-T1L and 10BASE-T1S)
- Data diodes and unidirectional gateways in OT security
- Echo cancellation and hybrid circuits
- Time-division and frequency-division duplexing (TDD and FDD)
- Multiplexing: TDM, FDM, and CDM
- Synchronous vs asynchronous transmission