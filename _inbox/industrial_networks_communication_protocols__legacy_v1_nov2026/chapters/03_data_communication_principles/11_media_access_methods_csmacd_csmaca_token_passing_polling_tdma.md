## Media Access Methods: CSMA/CD, CSMA/CA, Token Passing, Polling, TDMA


### Introduction

A **media access control (MAC) method** is the rule set that decides which station may transmit on a shared communication medium, and when. Without such rules, simultaneous transmissions on a shared copper bus, radio channel or RS-485 line overlap and destroy each other. In the IEEE 802 reference model, the MAC sublayer sits above the physical layer and below the Logical Link Control (LLC) sublayer. Fieldbus standards such as PROFIBUS and Modbus embed equivalent logic directly in their data-link layer.

Industrial networks need MAC methods that satisfy requirements which office networks usually do not:

- **Determinism**: a bounded worst-case delay, not just a good average delay.
- **Low jitter**: variation in delivery time that stays within the control loop's tolerance.
- **Robustness**: graceful behavior under node failure, noise and overload.
- **Efficiency with small frames**: process data is typically a few bytes to a few dozen bytes.

This reference covers the five classic families: CSMA/CD, CSMA/CA, token passing, polling and TDMA. For each it gives the mechanism, timing behavior, mathematical models, industrial implementations and limitations.

### Classification of Media Access Methods

Access methods fall into three broad categories.

- **Contention-based (random access)**: stations compete for the medium and resolve conflicts probabilistically (ALOHA, CSMA/CD, CSMA/CA, CSMA/CR).
- **Controlled access (taking turns)**: a token or a master explicitly grants the right to transmit (token passing, polling).
- **Channel partitioning**: the medium is divided in time, frequency or code and each station gets a fixed share (TDMA, FDMA, CDMA).

```mermaid
flowchart LR
    MAC["Media Access Control"] --> C["Contention-based"]
    MAC --> CT["Controlled access"]
    MAC --> P["Channel partitioning"]
    C --> C1["CSMA/CD"]
    C --> C2["CSMA/CA"]
    C --> C3["CSMA/CR - CAN bitwise arbitration"]
    CT --> T1["Token passing"]
    CT --> T2["Polling"]
    P --> P1["TDMA"]
    P --> P2["FDMA"]
    P --> P3["CDMA"]
```

Methods are compared on the following criteria.

| Criterion | Meaning |
| --- | --- |
| Determinism | Is there a provable upper bound on access delay? |
| Light-load delay | Delay when few stations are active |
| Heavy-load behavior | Does throughput collapse, plateau or stay stable? |
| Fairness | Do all stations get equal opportunity? |
| Scalability | Behavior as the number of stations $N$ grows |
| Control | Decentralized (peer) or centralized (master/arbiter) |
| Complexity | Hardware, timing and configuration burden |

### Foundational Concepts

#### Collision, Collision Domain and Vulnerable Period

A **collision** occurs when two or more stations transmit so that their signals overlap at a receiver. A **collision domain** is the set of stations whose transmissions can collide. Because signals take finite time to propagate, a station may begin transmitting just before it hears another station's signal. The interval during which this can happen is the **vulnerable period**. It equals the one-way propagation delay $\tau$ for carrier-sensing methods, because a transmission started within $\tau$ of another is not yet audible.

#### ALOHA as the Baseline

ALOHA is the simplest random-access scheme. Stations transmit whenever they have data, with no carrier sensing. Let $G$ be the mean number of frame transmission attempts per frame time and $S$ the throughput (successful frames per frame time).

$$S_{pure} = G e^{-2G}, \quad S_{max} = \frac{1}{2e} \approx 0.184 \text{ at } G = 0.5$$



$$S_{slotted} = G e^{-G}, \quad S_{max} = \frac{1}{e} \approx 0.368 \text{ at } G = 1$$

Carrier sensing in CSMA improves on these figures, because stations avoid starting a transmission while the medium is already busy.

#### Key Timing Parameter: the Propagation Ratio

The normalized propagation delay is the key parameter for contention methods:

$$a = \frac{\tau}{T_{frame}}$$

Here $\tau$ is the one-way end-to-end propagation delay and $T_{frame}$ is the frame transmission time. Small $a$ (short network, long frames) favors CSMA and token passing. Large $a$ (long links, short frames) hurts every method that waits for feedback from the medium.

### CSMA/CD (Carrier Sense Multiple Access with Collision Detection)

#### Principle

CSMA/CD is defined in IEEE 802.3 for shared-medium Ethernet (10BASE5, 10BASE2, 10BASE-T with hubs, 100BASE-TX with repeater hubs). A station:

1. Senses the carrier before transmitting (listen before talk).
2. Transmits if the medium is idle.
3. Keeps listening while transmitting (listen while talking).
4. Aborts on detecting a collision, sends a short jam signal, and retries after a random delay.

#### Persistence Strategies in the CSMA Family

| Strategy | Behavior when medium is busy | Behavior when medium becomes idle |
| --- | --- | --- |
| 1-persistent | Keep sensing | Transmit immediately (probability 1) |
| Non-persistent | Wait a random time, then sense again | Transmit if idle at the re-sense |
| p-persistent | Keep sensing (slotted) | Transmit with probability $p$, otherwise defer one slot |

Ethernet uses 1-persistent CSMA/CD. It has the lowest delay at light load but is the most prone to collisions when several stations are waiting for the same busy period to end.

#### Algorithm

```mermaid
flowchart TD
    A["Frame ready"] --> B{"Medium idle?"}
    B -- "No" --> B
    B -- "Yes - wait inter-frame gap of 96 bit times" --> C["Transmit and monitor medium"]
    C --> D{"Collision detected?"}
    D -- "No - frame complete" --> E["Success - reset attempt counter"]
    D -- "Yes" --> F["Stop data and send jam signal"]
    F --> G["attempts = attempts + 1"]
    G --> H{"attempts above 16?"}
    H -- "Yes" --> I["Discard frame and report excessive collisions"]
    H -- "No" --> J["k = random integer from 0 to 2^min(attempts,10) - 1"]
    J --> K["Wait k x slot time"]
    K --> B
```

Pseudocode:

```python
def csma_cd_send(frame):
    attempts = 0
    while True:
        while medium_busy():
            pass                          # carrier sense
        wait_interframe_gap()             # 96 bit times
        start_transmit(frame)
        while transmitting():
            if collision_detected():
                abort_transmit()
                send_jam(32)              # jam signal, typically 32 bits
                attempts += 1
                if attempts > 16:
                    return "EXCESSIVE_COLLISIONS"
                k = random_int(0, 2 ** min(attempts, 10) - 1)
                wait(k * SLOT_TIME)       # 512 bit times
                break
        else:
            return "OK"
```

#### Binary Exponential Backoff (BEB)

After the $n$-th consecutive collision for the same frame, the station picks an integer $k$ uniformly from $[0,\ 2^{\min(n,10)} - 1]$ and waits $k$ slot times. The range doubles with each collision (up to the truncation limit of 10), which adapts the retry spread to the number of contending stations. Typical 10 Mbps values (slot time $51.2\ \mu s$) are shown below.

| Collision $n$ | Backoff range $k$ | Mean $k$ (slots) | Maximum wait at 10 Mbps |
| --- | --- | --- | --- |
| 1 | 0 – 1 | 0.5 | 51.2 µs |
| 2 | 0 – 3 | 1.5 | 153.6 µs |
| 3 | 0 – 7 | 3.5 | 358.4 µs |
| 4 | 0 – 15 | 7.5 | 768 µs |
| 5 | 0 – 31 | 15.5 | 1.59 ms |
| 6 | 0 – 63 | 31.5 | 3.23 ms |
| 7 | 0 – 127 | 63.5 | 6.50 ms |
| 8 | 0 – 255 | 127.5 | 13.06 ms |
| 9 | 0 – 511 | 255.5 | 26.16 ms |
| 10 – 15 | 0 – 1023 | 511.5 | 52.38 ms |
| 16 | frame discarded | – | – |

For two stations that collided at the same instant, the probability of colliding again on the $n$-th backoff (for $n \le 10$) is $2^{-n}$. It is $1/2$ after the first collision and $1/4$ after the second. Delay is therefore **probabilistic and unbounded in principle**, because a frame can be discarded after 16 attempts.

BEB has a known fairness side effect called the **capture effect**. A station that just won the channel resets its backoff range, so it tends to win again against stations whose ranges have already grown. This can starve stations on a busy shared segment.

#### Timing Constraints: Slot Time and Minimum Frame Size

For a sender to detect every collision, it must still be transmitting when the collision signature returns. In the worst case a collision occurs at the far end just before the sender's signal arrives, so detection takes a full round trip:

$$T_{frame} \ge 2\tau \quad \Rightarrow \quad L_{min} \ge 2\tau R = \frac{2dR}{v}$$

Here $R$ is the bit rate, $d$ the maximum network diameter and $v$ the propagation speed (about $2 \times 10^8$ m/s in copper or fiber). IEEE 802.3 fixes the **slot time** at 512 bit times for 10 and 100 Mbps. This corresponds to the 64-byte minimum frame (excluding preamble). The slot budget also covers repeater and transceiver delays, jam time and a safety margin, which is why standard collision-domain limits are shorter than the pure propagation bound.

| Rate | Slot time | Notes |
| --- | --- | --- |
| 10 Mbps | 51.2 µs | Classic Ethernet, 64-byte minimum frame |
| 100 Mbps | 5.12 µs | Collision domain shrinks to roughly 200 m with repeaters |
| 1 Gbps (half duplex) | 4.096 µs | 4096 bit times, so carrier extension pads short frames to 512 bytes of slot |

**Example**

Pure propagation bound on minimum frame size:

```python
V = 2e8  # propagation speed in cable, m/s (about 0.67 c)

def min_frame_bits(rate_bps, diameter_m):
    return 2 * diameter_m / V * rate_bps

cases = [(10e6, 2500), (100e6, 200), (1e9, 200)]
for rate, d in cases:
    bits = min_frame_bits(rate, d)
    print(f"{rate/1e6:>6.0f} Mbps, {d:>5} m -> {bits:7.0f} bits ({bits/8:6.2f} bytes)")
```

**Output**

```plaintext
    10 Mbps,  2500 m ->     250 bits ( 31.25 bytes)
   100 Mbps,   200 m ->     200 bits ( 25.00 bytes)
  1000 Mbps,   200 m ->    2000 bits (250.00 bytes)
```

The 1 Gbps case needs 2000 bits of frame time to cover a 200 m round trip. That is why half-duplex Gigabit Ethernet needs carrier extension, since a standard 64-byte frame lasts only 512 bits.

#### Efficiency Model

A classic approximation (assuming many stations and optimal retransmission probability) gives the channel efficiency as:

$$\eta \approx \frac{1}{1 + 2ea}, \quad e \approx 2.718$$

Different textbooks use slightly different constants depending on their model assumptions, so treat the formula as a trend indicator, not a design guarantee.

**Example**

```python
import math

V = 2e8

def csma_cd_efficiency(rate_bps, frame_bytes, diameter_m):
    tau = diameter_m / V
    t_frame = frame_bytes * 8 / rate_bps
    a = tau / t_frame
    return 1 / (1 + 2 * math.e * a)

for size in (1500, 64):
    eta = csma_cd_efficiency(10e6, size, 2500)
    print(f"{size:>5} B frames: efficiency = {eta*100:.2f} %")
```

**Output**

```plaintext
 1500 B frames: efficiency = 94.64 %
   64 B frames: efficiency = 42.97 %
```

Industrial traffic is dominated by short frames, so contention overhead matters far more than in bulk file transfer. This is one reason shared-medium Ethernet was considered unsuitable for control loops.

#### Collision Detection Failure Modes

- **Late collision**: a collision detected after the first 512 bits. It usually indicates a network longer than the standard allows or a **duplex mismatch**. In a mismatch, the full-duplex end never defers while the half-duplex end sees collisions and CRC errors. It is a common field fault on industrial switches with mixed auto-negotiation settings.
- **Excessive collisions**: 16 failed attempts, with the frame discarded.
- **Runts and fragments**: truncated frames shorter than 64 bytes, produced by collisions.

#### Modern Status

Switched full-duplex Ethernet gives every link a private collision domain, so CSMA/CD is not exercised. It is only used where half-duplex operation is still negotiated (legacy hubs, some old devices). [Inference] New industrial installations almost never rely on half-duplex CSMA/CD.

CSMA/CD-style behavior has returned in a new form with **IEEE 802.3cg 10BASE-T1S** (single-pair Ethernet multidrop). It supports CSMA/CD for mixed-segment compatibility. It also defines **PLCA (Physical Layer Collision Avoidance)**, in which nodes receive transmit opportunities in a fixed round-robin order after a beacon from node 0. PLCA is effectively a TDMA-like turn-taking scheme at the PHY. It gives bounded access latency on a shared multidrop pair, subject to implementation and segment configuration.

#### CSMA/CR (Collision Resolution): the CAN Variant

**CAN (ISO 11898)** is used throughout industrial and machine automation (CANopen, DeviceNet, J1939). It uses **non-destructive bitwise arbitration**, sometimes called CSMA/CR or CSMA/BA:

- A dominant bit (logical 0) overwrites a recessive bit (logical 1) on the bus.
- Each transmitter sends its identifier bit by bit while reading the bus. A station that sends a recessive bit but reads dominant has lost arbitration and stops immediately.
- The **lowest identifier wins** and its frame continues undamaged. No bandwidth is lost to a collision.

This gives deterministic priority-based access for the highest-priority message, though low-priority messages can be delayed indefinitely under overload. Because every node must see the same bit within one bit time, bus length and bit rate are tied by $T_{bit} \gtrsim 2\tau + \text{transceiver delays}$. Typical figures are about 40 m at 1 Mbit/s, about 100 m at 500 kbit/s, and about 500 m at 125 kbit/s. Exact limits depend on the cable and transceivers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="cdTitle">
<title id="cdTitle">CSMA/CD Collision Timing (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">CSMA/CD Collision Timing (svg_diagram)</text>
<text x="120" y="48" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Station A</text>
<text x="640" y="48" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Station B</text>
<line x1="120" y1="55" x2="120" y2="300" stroke="currentColor" stroke-opacity="0.4" />
<line x1="640" y1="55" x2="640" y2="300" stroke="currentColor" stroke-opacity="0.4" />
<rect x="114" y="60" width="12" height="190" fill="#3b82f6" fill-opacity="0.55" stroke="currentColor" />
<rect x="114" y="250" width="12" height="30" fill="#ef4444" fill-opacity="0.7" stroke="currentColor" />
<rect x="634" y="150" width="12" height="35" fill="#ef4444" fill-opacity="0.7" stroke="currentColor" />
<line x1="126" y1="60" x2="614" y2="155" stroke="#3b82f6" stroke-width="2" stroke-dasharray="6 3" />
<line x1="634" y1="150" x2="614" y2="155" stroke="#ef4444" stroke-width="2" stroke-dasharray="6 3" />
<line x1="614" y1="155" x2="126" y2="250" stroke="#ef4444" stroke-width="2" stroke-dasharray="6 3" />
<circle cx="614" cy="155" r="5" fill="#ef4444" />
<text x="598" y="140" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">Collision near B</text>
<text x="104" y="64" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">t0: A starts</text>
<text x="652" y="150" font-family="sans-serif" font-size="12" fill="currentColor">B starts just before</text>
<text x="652" y="165" font-family="sans-serif" font-size="12" fill="currentColor">A's signal arrives</text>
<text x="652" y="200" font-family="sans-serif" font-size="12" fill="currentColor">B sends jam</text>
<text x="104" y="254" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">A detects at about t0 + 2τ</text>
<text x="104" y="283" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">A sends jam</text>
<text x="380" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Rule: T_frame must be at least 2τ so A is still transmitting when the collision returns</text>
</svg>

### CSMA/CA (Carrier Sense Multiple Access with Collision Avoidance)

#### Why Collision Detection Fails on Radio

Collision detection is impractical on wireless media for three reasons:

1. A transceiver cannot listen on a channel while transmitting on it, because its own signal is many orders of magnitude stronger than any incoming one (half-duplex radios).
2. Even with full-duplex capability, a collision at the receiver may be invisible to the sender because of **hidden nodes**.
3. Fading and the near-far effect make the signal seen at the sender unrepresentative of that at the receiver.

CSMA/CA therefore **avoids** collisions with random backoff before every transmission, and **infers** failure from a missing acknowledgment.

#### Hidden and Exposed Nodes

- **Hidden node problem**: Stations A and C both reach the access point (AP) but cannot hear each other, so each believes the medium is idle and they collide at the AP. Typical in industrial plants with metallic shelving, machinery and long distances.
- **Exposed node problem**: A station defers unnecessarily because it hears a transmission whose receiver is out of its range, wasting capacity.

#### IEEE 802.11 DCF (Distributed Coordination Function)

DCF is the mandatory contention-based mode of IEEE 802.11. Carrier sensing has two parts.

- **Physical carrier sense**: clear channel assessment (CCA) by the radio.
- **Virtual carrier sense**: the **NAV (Network Allocation Vector)**, a timer set from the Duration field of overheard frames. The medium is treated as busy while the NAV is nonzero.

Basic access procedure:

1. If the medium has been idle for a **DIFS** (DCF interframe space), the station may transmit immediately (for a first attempt).
2. Otherwise it waits for the medium to be idle for DIFS, then draws a random **backoff counter** in $[0, CW]$ slots.
3. The counter decrements for each idle slot and **freezes** while the medium is busy. It resumes after another idle DIFS.
4. At zero the station transmits. The receiver replies with an ACK after a **SIFS** (short interframe space), which is shorter than DIFS so the ACK cannot be pre-empted by new contenders.
5. If no ACK arrives, the contention window doubles: $CW \leftarrow 2(CW+1) - 1$, up to $CW_{max}$. The frame is retried until the retry limit (default 7 short, 4 long) is exceeded. After success, $CW$ resets to $CW_{min}$.

For $CW_{min} = 15$, the window evolves as 15, 31, 63, 127, 255, 511, 1023, 1023, and so on.

```python
def dcf_send(frame):
    cw, retries = CW_MIN, 0
    while retries <= RETRY_LIMIT:
        wait_until_idle_for(DIFS)
        backoff = random_int(0, cw)
        while backoff > 0:
            if medium_idle_for_one_slot():
                backoff -= 1                  # counter freezes while busy
            else:
                wait_until_idle_for(DIFS)
        transmit(frame)
        if wait_for_ack(timeout=SIFS + ACK_TIME):
            return "OK"
        retries += 1
        cw = min(2 * (cw + 1) - 1, CW_MAX)
    return "DROPPED"
```

#### Interframe Spaces and Contention Window by PHY

| PHY | Slot | SIFS | DIFS | CWmin | CWmax |
| --- | --- | --- | --- | --- | --- |
| 802.11b (DSSS, 2.4 GHz) | 20 µs | 10 µs | 50 µs | 31 | 1023 |
| 802.11g (ERP-OFDM, short slot) | 9 µs | 10 µs | 28 µs | 15 | 1023 |
| 802.11a/n/ac/ax (5 GHz OFDM) | 9 µs | 16 µs | 34 µs | 15 | 1023 |

Relationship: $DIFS = SIFS + 2 \times Slot$ and $PIFS = SIFS + Slot$. Exact values depend on the PHY, band, mode and amendment.

#### RTS/CTS Handshake

To mitigate hidden nodes for long frames, a station can send a short **RTS (Request To Send)** and receive a **CTS (Clear To Send)** from the AP before sending data. Every station that hears either frame sets its NAV for the full exchange duration. RTS/CTS is used when the frame size exceeds the configured RTS threshold. It costs extra airtime for short frames, which are typical in industrial control, so it is often left disabled. It does not solve the exposed node problem.

```mermaid
sequenceDiagram
    participant A as Station A
    participant AP as Access Point
    participant C as Station C hidden from A
    A->>AP: RTS carrying NAV duration
    Note over C: C cannot hear A
    AP->>A: CTS after SIFS
    AP->>C: CTS is overheard so C sets NAV
    Note over C: C defers until NAV expires
    A->>AP: DATA after SIFS
    AP->>A: ACK after SIFS
    Note over A,C: Medium free so contention restarts after DIFS
```

#### EDCA (Enhanced Distributed Channel Access)

IEEE 802.11e introduced EDCA to prioritize traffic classes statistically. There are four **access categories (AC)**. Each has its own queue, **AIFS** ($AIFS[AC] = SIFS + AIFSN \times Slot$), contention window and **TXOP** (transmit opportunity) limit. Typical defaults for OFDM PHYs:

| Access category | Typical use | CWmin | CWmax | AIFSN | TXOP limit |
| --- | --- | --- | --- | --- | --- |
| AC_VO | Voice, alarms | 3 | 7 | 2 | 1.504 ms |
| AC_VI | Video | 7 | 15 | 2 | 3.008 ms |
| AC_BE | Best effort | 15 | 1023 | 3 | 0 (one frame) |
| AC_BK | Background | 15 | 1023 | 7 | 0 (one frame) |

EDCA gives higher-priority classes a statistical advantage. It does **not** guarantee bounded delay. Later amendments add scheduled and trigger-based access (for example OFDMA trigger frames in 802.11ax and restricted target wake time in 802.11be) aimed at more predictable latency. [Inference] Real-world determinism still depends on interference, node count and AP implementation.

#### IEEE 802.15.4 CSMA-CA

IEEE 802.15.4 (the basis of ZigBee, 6LoWPAN, WirelessHART and ISA100.11a PHYs) defines two CSMA-CA variants:

- **Unslotted CSMA-CA** (non-beacon mode): set $NB = 0$ and $BE = macMinBE$ (default 3). Wait a random number of unit backoff periods in $[0, 2^{BE} - 1]$. Perform one CCA. If idle, transmit. If busy, set $NB \leftarrow NB + 1$ and $BE \leftarrow \min(BE+1, macMaxBE)$ (default 5). If $NB > macMaxCSMABackoffs$ (default 4), report channel access failure.
- **Slotted CSMA-CA** (beacon-enabled): backoff aligns to slot boundaries within the **contention access period (CAP)**. Two consecutive idle CCAs ($CW = 2$) are required. The superframe can also include a **contention-free period (CFP)** with up to seven **guaranteed time slots (GTS)**, which is a TDMA element.

At 2.4 GHz (250 kbit/s, 16 µs symbols) the unit backoff period is 20 symbols, or 320 µs.

#### Worked Example: DCF Overhead

Single-station, collision-free 802.11a transfer: 1500-byte payload at 54 Mbps, ACK at 24 Mbps, mean backoff for $CW_{min} = 15$.

| Component | Calculation | Time |
| --- | --- | --- |
| DIFS | 16 + 2 × 9 | 34 µs |
| Mean backoff | 7.5 slots × 9 µs | 67.5 µs |
| Data frame | 20 µs PHY header + 57 OFDM symbols × 4 µs (1528 bytes plus service and tail bits) | 248 µs |
| SIFS | – | 16 µs |
| ACK | 20 µs PHY header + 2 symbols × 4 µs | 28 µs |
| **Total cycle** |  | **393.5 µs** |

$$\text{Throughput} = \frac{12000\ \text{bits}}{393.5\ \mu s} \approx 30.5\ \text{Mbps}$$

That is about 56% of the 54 Mbps PHY rate, even without collisions. The loss comes from fixed per-frame overhead (interframe spaces, backoff, PHY headers and ACK). For the small frames typical of process data, the overhead fraction is much larger. This is an idealized estimate. Actual results vary with the driver, rate adaptation, contention and interference.

### Token Passing

#### Principle

In token passing, a special control frame, the **token**, circulates among stations in a defined logical order (a physical or logical ring). Only the token holder may transmit. After finishing or when a **token holding time (THT)** expires, it passes the token to its successor. Access is **collision-free and deterministic**, because the worst-case wait is bounded by the token rotation time.

```mermaid
flowchart TD
    A["Token arrives at station"] --> B{"Frames queued?"}
    B -- "No" --> F["Pass token to successor"]
    B -- "Yes" --> C["Start token holding timer"]
    C --> D["Transmit frame"]
    D --> E{"More frames and timer not expired?"}
    E -- "Yes" --> D
    E -- "No" --> F
    F --> G{"Successor responds within timeout?"}
    G -- "Yes" --> H["Wait for next token arrival"]
    G -- "No" --> I["Retry then bypass successor and update ring"]
    I --> F
```

#### Token Rotation Time and Determinism

If each of $N$ stations may hold the token for at most $T_{THT}$, and the ring latency (propagation plus station delays) is $\tau_{ring}$, then the worst-case token rotation time is:

$$TRT_{max} \approx N \cdot T_{THT} + \tau_{ring}$$

A station waits at most $TRT_{max}$ before gaining access. For example, with $N = 20$ stations, $T_{THT} = 1$ ms and $\tau_{ring} = 0.1$ ms, $TRT_{max} \approx 20.1$ ms. Delay is bounded and scales linearly with the number of stations.

#### Efficiency (classic textbook model)

With one frame sent per token (release after transmission) at heavy load, normalized throughput is approximately:

$$S = \frac{1}{1 + a/N} \ (a < 1), \qquad S = \frac{1}{a(1 + 1/N)} \ (a > 1)$$

For small $a$ the efficiency approaches 100%, and heavy load does not cause throughput collapse. At light load, a station still waits for the token to arrive, so delay is higher than with CSMA.

#### Implementations

| System | Medium and speed | Notes |
| --- | --- | --- |
| IEEE 802.5 Token Ring | Twisted pair or fiber, 4/16 Mbps | Active monitor, priority and reservation bits, early token release at 16 Mbps. Now largely obsolete. |
| IEEE 802.4 Token Bus | Coax broadband/carrierband, 1–10 Mbps | Logical ring on a bus topology, four priority classes. Used in MAP (Manufacturing Automation Protocol). Withdrawn and historical. |
| FDDI | Dual counter-rotating fiber ring, 100 Mbps | Timed token protocol with synchronous and asynchronous traffic classes |
| PROFIBUS (IEC 61158 Type 3) | RS-485, 9.6 kbit/s to 12 Mbit/s | Token passes among masters only. The token holder then polls its slaves (hybrid). |
| ARCNET | Coax/twisted pair, 2.5 Mbps | Token-passing bus, long used in industrial and building control |
| BACnet MS/TP | RS-485 | Token passing among master nodes with master/slave behavior |
| Foundation Fieldbus H1 | 31.25 kbit/s | A Link Active Scheduler (LAS) schedules cyclic data and passes a token for unscheduled traffic |

#### Token Ring Frame and Priority (IEEE 802.5)

The 3-byte token has a start delimiter (SD), an access control (AC) byte and an end delimiter (ED). The AC byte holds three priority bits (PPP), a token bit (T), a monitor bit (M) and three reservation bits (RRR). A station with a frame of higher priority than the circulating token's can **reserve** the next token by setting RRR in passing frames. Only stations with frames at or above the token priority may seize it.

#### Timed Token Protocols

The **FDDI timed token protocol** agrees a **target token rotation time (TTRT)**. Synchronous traffic gets a guaranteed bandwidth allocation per rotation. Asynchronous traffic may only use the time by which the token arrives early. This bounds the maximum rotation time to at most $2 \times TTRT$.

**PROFIBUS** uses a similar idea with a **target rotation time $T_{TR}$**. When the token arrives, the master measures the real rotation time $T_{RR}$ and computes its token holding time:

$$T_{TH} = T_{TR} - T_{RR}$$

If $T_{TH} \le 0$ the master may only execute one high-priority message cycle before passing the token. Setting $T_{TR}$ too low starves low-priority and acyclic traffic. Setting it too high lengthens the cycle for all masters.

#### Fault Handling

Controlled access moves the failure risk to the token itself:

- **Lost token**: detected by a timeout, with a recovery procedure (claim token in 802.5, token regeneration by the lowest-address master in PROFIBUS).
- **Duplicate token**: detected by a monitor or by a master seeing traffic while it holds the token, followed by purge and re-initialization.
- **Station failure**: the predecessor fails to get an acknowledgment from its successor, retries, then bypasses it and updates the logical ring. PROFIBUS masters maintain a **list of active stations** and periodically probe the address **gap** to admit new masters (gap update).

#### Strengths and Weaknesses

- Strengths: bounded delay, stable throughput under overload, priority support, no collisions.
- Weaknesses: token overhead at light load, recovery complexity, ring maintenance, and sensitivity to a faulty station that corrupts or fails to release the token.

### Polling

#### Principle

In **polling**, a single **master** (primary station) grants access by asking each **slave** (secondary station) in turn whether it has data, or by sending a request that the slave must answer. Slaves never transmit unsolicited. There are no collisions, and cycle time is directly computable.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant S3 as Slave 3
    M->>S1: Request
    S1-->>M: Response
    M->>S2: Request
    S2-->>M: Response
    M->>S3: Request
    Note over M,S3: Slave 3 does not answer
    Note over M: Response timeout expires then retry or skip
    M->>S1: Next cycle begins
```

#### Polling Variants

| Variant | Description |
| --- | --- |
| Roll-call polling | The master polls each slave in a fixed order |
| Hub (go-ahead) polling | The master polls the first slave, which passes the poll to the next on completion (close to token passing) |
| Poll/select | The master either polls a slave for data or selects it to deliver data (for example an output write) |
| Cyclic vs acyclic | Cyclic polling of process data on a fixed schedule, with acyclic requests (diagnostics, parameters) interleaved |
| Scan classes | Fast devices are polled each cycle, slow ones every $k$-th cycle (typical in SCADA) |
| Report by exception | The master polls for class data, and slaves report only changes (DNP3 events) |

Service disciplines at each slave: **exhaustive** (send everything queued), **gated** (send only what was queued at poll arrival) or **limited** (at most $k$ frames).

#### Industrial Implementations

| Protocol | Details |
| --- | --- |
| Modbus RTU/ASCII | Single master, up to 247 slave addresses. Address 0 is broadcast (no reply). |
| AS-Interface | Cyclic master polling. Specified cycle ≤ 5 ms for 31 slaves and ≤ 10 ms for 62 slaves (A/B). |
| HART | Master/slave over 4–20 mA loop (FSK), up to two masters. Roughly 2–3 transactions per second typical. |
| DNP3 / IEC 60870-5-101 | SCADA class polls with optional unsolicited reporting |
| PROFIBUS-DP | Cyclic master–slave exchange by a token-holding master |
| IO-Link | A master polls point-to-point devices |
| POWERLINK | Managing node polls controlled nodes (PReq/PRes) within a time-sliced cycle |
| EtherCAT | Master-initiated frames pass through all slaves, which read and write data on the fly (related to polling, but not request-response per node) |

#### Modbus RTU Timing

Each RTU character is 11 bits (1 start, 8 data, 1 parity, 1 stop). Frames are delimited by silence: a gap of at least **3.5 character times** marks frame end, and the maximum gap inside a frame is **1.5 character times**. Above 19200 baud the specification fixes these at 1.75 ms and 0.75 ms. At 9600 baud one character takes about 1.146 ms, so the 3.5 character gap is about 4.0 ms. USB-serial adapters with buffering jitter can violate these timers and cause intermittent CRC and framing errors.

#### Cycle Time Model

$$T_{cycle} = \sum_{i=1}^{N} \left( T_{req,i} + T_{turn,i} + T_{resp,i} + T_{gap} \right)$$

For each unresponsive slave, add its timeout and retries: roughly $(1 + n_{retry}) \times T_{timeout}$ per cycle. A single failed device can therefore dominate the cycle time if timeouts are long.

**Example**

Modbus RTU master polling 20 slaves for 10 holding registers each at 19200 baud, assuming a 5 ms slave turnaround:

```python
baud = 19200
bits_per_char = 11            # 1 start + 8 data + 1 parity + 1 stop
t_char = bits_per_char / baud

req_chars = 8                 # addr, func, start(2), qty(2), CRC(2)
resp_chars = 5 + 2 * 10       # addr, func, byte count, 20 data bytes, CRC(2)
t_turn = 5e-3                 # assumed slave turnaround time
t_gap = 3.5 * t_char          # inter-frame silent interval

t_slave = (req_chars + resp_chars) * t_char + t_turn + t_gap
slaves = 20
print(f"per slave : {t_slave*1e3:.2f} ms")
print(f"full cycle: {slaves * t_slave * 1e3:.1f} ms")
```

**Output**

```plaintext
per slave : 25.91 ms
full cycle: 518.2 ms
```

If one slave goes offline with a 100 ms timeout and two retries, the cycle grows by roughly 300 ms or more. Each slave's data is then refreshed only about once every 0.8 s, which may be unacceptable for control.

#### Strengths and Weaknesses

- Strengths: simple slave logic, no collisions, easy cycle-time calculation, central diagnostics and control.
- Weaknesses: master is a single point of failure, polling overhead is wasted on idle slaves, latency scales with $N$, and event-driven data waits for the next poll. Mixing **unsolicited responses** with polling reintroduces collision risk on multidrop serial links.

### TDMA (Time Division Multiple Access)

#### Principle

TDMA divides time into repeating **frames**, each containing fixed **slots**. A station transmits only in the slot assigned to it. Access is **collision-free by construction**, and latency is bounded by the frame length. All participants need a shared notion of time, obtained from a beacon, a master clock or a synchronization protocol such as IEEE 1588 (PTP) or IEEE 802.1AS (gPTP).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img" aria-labelledby="tdmaTitle">
<title id="tdmaTitle">TDMA Frame Structure (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">TDMA Frame Structure (svg_diagram)</text>
<rect x="40" y="50" width="80" height="60" fill="#f59e0b" fill-opacity="0.45" stroke="currentColor" />
<text x="80" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Beacon</text>
<rect x="120" y="50" width="130" height="60" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<rect x="250" y="50" width="20" height="60" fill="#9ca3af" fill-opacity="0.6" stroke="currentColor" />
<text x="185" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Node 1</text>
<rect x="270" y="50" width="130" height="60" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<rect x="400" y="50" width="20" height="60" fill="#9ca3af" fill-opacity="0.6" stroke="currentColor" />
<text x="335" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Node 2</text>
<rect x="420" y="50" width="130" height="60" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<rect x="550" y="50" width="20" height="60" fill="#9ca3af" fill-opacity="0.6" stroke="currentColor" />
<text x="485" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Node 3</text>
<rect x="570" y="50" width="130" height="60" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<rect x="700" y="50" width="20" height="60" fill="#9ca3af" fill-opacity="0.6" stroke="currentColor" />
<text x="635" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Node 4</text>
<text x="260" y="45" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">G</text>
<text x="410" y="45" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">G</text>
<text x="560" y="45" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">G</text>
<text x="710" y="45" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">G</text>
<line x1="270" y1="135" x2="420" y2="135" stroke="currentColor" />
<line x1="270" y1="129" x2="270" y2="141" stroke="currentColor" />
<line x1="420" y1="129" x2="420" y2="141" stroke="currentColor" />
<text x="345" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">T_slot = T_payload + T_guard</text>
<line x1="40" y1="180" x2="720" y2="180" stroke="currentColor" />
<line x1="40" y1="174" x2="40" y2="186" stroke="currentColor" />
<line x1="720" y1="174" x2="720" y2="186" stroke="currentColor" />
<text x="380" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">T_frame = T_beacon + N x T_slot (G = guard time)</text>
</svg>

#### Frame Timing and Efficiency

$$T_{frame} = T_{beacon} + N \cdot (T_{payload} + T_{guard}), \qquad \eta = \frac{T_{payload}}{T_{payload} + T_{guard}}$$

Maximum access latency for a node equals one frame period ($T_{frame}$). Unused slots are not reclaimed in static TDMA, so capacity is wasted when nodes are idle.

#### Synchronization and Guard Time

Clock drift between nodes lets slots overlap unless a **guard time** absorbs the error. A conservative bound is:

$$T_{guard} \ge 2\,\delta\,T_{sync} + \Delta T_{prop} + T_{turnaround}$$

Here $\delta$ is the maximum relative clock drift (for example 20 ppm = $20 \times 10^{-6}$), $T_{sync}$ is the resynchronization interval, $\Delta T_{prop}$ is the difference in propagation delay between nodes, and $T_{turnaround}$ is the radio or transceiver switching time.

**Example**

16 nodes, 1 ms payload per slot, ±20 ppm clocks, resynchronization every 1 s (propagation and turnaround ignored):

```python
nodes = 16
t_payload = 1000e-6
drift_ppm = 20
t_sync = 1.0
guard = 2 * drift_ppm * 1e-6 * t_sync   # 40 us
slot = t_payload + guard
frame = nodes * slot
eff = t_payload / slot
print(f"guard = {guard*1e6:.0f} us, slot = {slot*1e6:.0f} us")
print(f"frame = {frame*1e3:.2f} ms, efficiency = {eff*100:.2f} %")
```

**Output**

```plaintext
guard = 40 us, slot = 1040 us
frame = 16.64 ms, efficiency = 96.15 %
```

Resynchronizing more often reduces the needed guard time and raises efficiency.

#### Static versus Dynamic TDMA

- **Static TDMA**: slot assignments are fixed at design time. This gives the best determinism and a simple implementation, but idle slots are wasted.
- **Dynamic or reservation TDMA**: nodes request slots (for example during a contention or reservation phase). This is more efficient for bursty traffic but adds protocol complexity.
- **Flexible TDMA (FTDMA)**: FlexRay's dynamic segment uses **minislots**, so a node with high priority can start earlier and extend its slot while idle minislots are skipped quickly.

#### Industrial and Wireless Implementations

| System | TDMA characteristics |
| --- | --- |
| PROFINET IRT | Cycle divided into a reserved ("red") phase for scheduled real-time frames and an open phase for other traffic. Cycle times down to 31.25 µs. Requires IRT-capable switching hardware. |
| SERCOS III | Cyclic telegrams (MST, MDT, AT) in a fixed cycle from 31.25 µs up to 65 ms, with a separate non-real-time channel |
| ControlNet | CTDMA (Concurrent Time Domain Multiple Access) with a fixed Network Update Time, scheduled and unscheduled phases |
| FlexRay | 10 Mbit/s, static TDMA segment plus dynamic minislot segment, communication cycle typically 1–5 ms |
| IEEE 802.1Qbv (TSN) | Time-aware shaper opens and closes egress gates per traffic class on a repeating schedule, synchronized with 802.1AS. Guard bands or frame preemption (802.1Qbu/802.3br) prevent a long lower-priority frame from blocking a gate. |
| WirelessHART | 10 ms timeslots in superframes, channel hopping across 15 channels, dedicated and shared (contention) slots |
| ISA100.11a | TDMA with channel hopping and configurable slot duration |
| IEEE 802.15.4e TSCH | Slotframes with channel hopping, basis of 6TiSCH |
| TTEthernet (SAE AS6802) | Time-triggered Ethernet for safety-critical networks |
| 10BASE-T1S PLCA | Round-robin transmit opportunities on a multidrop pair |

For TSN, the guard band size equals the transmission time of the largest frame that could still be in flight. A 1542-byte frame (including preamble and inter-frame gap) takes about 123 µs at 100 Mbps and about 12.3 µs at 1 Gbps.

#### Strengths and Weaknesses

- Strengths: hard latency bounds, very low jitter, scalable for known traffic patterns, and natural fit for energy-saving duty cycling in wireless nodes.
- Weaknesses: needs precise synchronization, wasted bandwidth for idle slots, design-time scheduling effort, and inflexibility when nodes join or leave (unless dynamic scheduling is added).

### Comparative Analysis

| Method | Access principle | Determinism | Light-load behavior | Heavy-load behavior | Control | Typical industrial use |
| --- | --- | --- | --- | --- | --- | --- |
| CSMA/CD | Random contention with detection and BEB | Probabilistic | Very low delay | Collisions grow, efficiency drops, delay unbounded | Decentralized | Legacy shared Ethernet, 10BASE-T1S in CSMA/CD mode |
| CSMA/CR | Bitwise arbitration, lowest ID wins | Deterministic for highest priority only | Low delay | Low-priority starvation possible | Decentralized | CAN, CANopen, DeviceNet |
| CSMA/CA | Random backoff with ACK | Probabilistic | Low delay (DIFS plus backoff) | Collisions, retries, fixed overhead | Decentralized (DCF) | Wi-Fi for AGVs and mobile HMIs, 802.15.4 |
| Token passing | Token grants right to transmit | Deterministic ($TRT_{max}$ bounded) | Wait for token | Stable, near full utilization | Decentralized, token-based | PROFIBUS masters, ARCNET, BACnet MS/TP, FDDI |
| Polling | Master asks each slave | Deterministic if cycle bounded | Polls wasted on idle slaves | Stable | Centralized | Modbus, AS-Interface, HART, DNP3, IO-Link |
| TDMA | Fixed time slots | Deterministic, fixed latency | Idle slots wasted | Stable | Global clock or master | PROFINET IRT, SERCOS III, FlexRay, WirelessHART, TSN |

Throughput behavior versus offered load:

- **CSMA/CD** efficiency drops as load and station count rise and as frames get shorter relative to $\tau$.
- **CSMA/CA** efficiency is capped by fixed overhead and degrades with node count because of collision probability.
- **Token passing, polling and TDMA** have bounded delay and plateau at (or near) their designed utilization instead of collapsing.

### Hybrid and Layered Approaches

Real industrial protocols combine methods to balance determinism, efficiency and flexibility.

| Protocol | Combination |
| --- | --- |
| PROFIBUS | Token passing among masters, polling of slaves by the token holder |
| POWERLINK | Time-sliced cycle (isochronous and asynchronous phases) with master polling inside it |
| PROFINET IRT | TDMA reserved phase plus open phase for standard Ethernet traffic |
| TSN | TDMA-style gate schedule combined with strict-priority queues |
| WirelessHART | TDMA with channel hopping, dedicated slots plus shared CSMA-like slots |
| IEEE 802.15.4 beacon mode | CSMA-CA in the CAP, TDMA GTS in the CFP |
| IEEE 802.11 | DCF/EDCA contention, with optional scheduled access (PCF, HCCA, trigger-based OFDMA) |
| Foundation Fieldbus H1 | LAS schedule for cyclic data, token for unscheduled traffic |

### Selection Guidelines

| Requirement | Suitable approach | Reasoning |
| --- | --- | --- |
| Motion control with cycle times under 1 ms and jitter under 1 µs | TDMA (PROFINET IRT, SERCOS III, TSN) | Fixed schedule and tight synchronization |
| Distributed I/O with moderate cycle times (1–50 ms) | Polling or token passing (PROFIBUS-DP, AS-i) | Simple, bounded and well understood |
| Priority-based event messaging on a small bus | CSMA/CR (CAN) | Non-destructive arbitration |
| Mobile equipment and non-critical monitoring | CSMA/CA (Wi-Fi, 802.15.4) | No wiring, tolerates contention |
| Wireless process monitoring with long battery life | TDMA with channel hopping (WirelessHART, TSCH) | Predictable duty cycle and interference resilience |
| Low-speed multidrop retrofit | Polling (Modbus RTU) or 10BASE-T1S with PLCA | Minimal hardware, predictable timing |
| Large number of devices with mixed traffic | Hybrid (TSN, token plus polling) | Combines bounded delay with flexibility |

### Common Pitfalls

- Using Wi-Fi (CSMA/CA) for hard real-time control loops and expecting bounded latency.
- Duplex mismatch on Ethernet links, producing late collisions and CRC errors.
- Exceeding the collision-domain diameter on half-duplex segments, which breaks the $T_{frame} \ge 2\tau$ rule.
- Setting the PROFIBUS target rotation time or slot time too low for the actual master and slave count.
- Setting Modbus timeouts too high, so one dead slave stalls the whole polling cycle.
- Ignoring inter-frame silence requirements on USB-serial converters.
- Underestimating clock drift in TDMA, which leads to slot overlap.
- Hidden nodes in metal-rich plants, which cause unexplained loss that RTS/CTS may help or hurt depending on frame size.
- Mixing unsolicited reporting with polling on shared serial lines.

**Key Points**

- A MAC method decides who transmits and when on a shared medium. The main families are contention-based, controlled access and channel partitioning.
- CSMA/CD listens while transmitting and uses binary exponential backoff. It requires $T_{frame} \ge 2\tau$ (slot time 512 bit times, 64-byte minimum frame at 10/100 Mbps). It is probabilistic and now largely replaced by full-duplex switching.
- CAN's bitwise arbitration (CSMA/CR) resolves contention without destroying frames, and the lowest identifier wins.
- CSMA/CA avoids collisions using carrier sense, random backoff, ACKs, NAV and optional RTS/CTS. It is the basis of Wi-Fi (DCF/EDCA) and IEEE 802.15.4, and it adds fixed overhead per frame.
- Token passing gives deterministic access with $TRT_{max} \approx N \cdot T_{THT} + \tau_{ring}$. Its cost is token management and recovery from token loss.
- Polling is simple and centralized, with cycle time $T_{cycle} = \sum (T_{req} + T_{turn} + T_{resp} + T_{gap})$. The master is a single point of failure and timeouts can dominate the cycle.
- TDMA gives bounded latency and very low jitter at the price of synchronization and guard-time overhead. Static schedules waste idle slots.
- Industrial protocols usually combine methods (token plus polling, TDMA plus CSMA, TSN gates plus priorities).

**Conclusion**

No single media access method is best for every industrial network. Contention methods (CSMA/CD, CSMA/CA) are flexible and cheap but cannot guarantee latency. Controlled methods (token passing, polling) bound the delay with modest overhead. TDMA delivers the tightest determinism at the cost of precise timing and scheduling. Choosing a method means matching the application's cycle time, jitter tolerance, node count, medium (wired or wireless) and fault-handling needs to each method's timing model.

**Related Topics**

- Slotted and pure ALOHA throughput derivations
- IEEE 802.3 half-duplex versus full-duplex operation and auto-negotiation
- CAN bit timing, arbitration and error confinement
- IEEE 802.11 PCF, HCCA and OFDMA trigger-based access
- IEEE 802.15.4 beacon-enabled mode and GTS allocation
- PROFIBUS token management, GAP update and timing parameters
- Modbus RTU framing, timeouts and error handling
- Time synchronization with IEEE 1588 PTP and IEEE 802.1AS
- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1CB)
- PROFINET RT versus IRT, POWERLINK and EtherCAT cycle models
- WirelessHART, ISA100.11a and 6TiSCH scheduling
- FDMA and CDMA channel partitioning
- Queueing models for polling systems (exhaustive, gated, limited service)