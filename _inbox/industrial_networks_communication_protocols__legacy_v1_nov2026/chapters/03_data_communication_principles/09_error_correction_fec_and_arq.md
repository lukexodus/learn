## Error Correction: FEC and ARQ


### Overview

**Error correction** is the set of techniques that let a communication system recover correct data after some bits or frames have been corrupted or lost. Error *detection* (parity, checksum, LRC, CRC) only tells the receiver that something is wrong. Error *correction* goes further and defines what happens next. There are two fundamental strategies:

| Strategy | Full name | Who fixes the error | How |
| --- | --- | --- | --- |
| **FEC** | Forward Error Correction | The receiver, alone | The sender adds enough redundancy that the receiver can compute the original data from a damaged copy. |
| **ARQ** | Automatic Repeat reQuest | The sender, on request | The receiver detects the error and the sender retransmits the damaged data. |
| **Hybrid ARQ (HARQ)** | Combination | Both | FEC corrects what it can, and ARQ handles the rest. |

In industrial networks both strategies appear constantly, often without being called by name. Modbus RTU masters retry a request after a timeout (an application-level ARQ). TCP retransmits lost segments (a sliding-window ARQ). Wireless sensor networks, industrial Wi-Fi, 5G private networks, and satellite or radio SCADA links use FEC codes because retransmission may be slow or impossible. A technician who understands both can read retry counters, choose timeouts, and judge when added redundancy is worth its cost.

**Learning Path**

1. We need the prerequisites first because both strategies depend on what a bit error is, what a check value is, and how long a message takes to cross a link.
2. We learn **ARQ** first because its logic (detect, acknowledge, retransmit) follows directly from error detection, which most readers already know, and it can be understood with timelines and counters.
3. We learn **FEC** second because it needs a new idea: designing redundancy so that errors can be *located*, not just noticed. We start with the simplest possible code (repetition) and work up to Hamming and Reed-Solomon.
4. We learn **hybrid schemes** third because they only make sense once the strengths and weaknesses of ARQ and FEC are both clear.
5. We finish with selection guidance, industrial examples, and troubleshooting.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Error detection | A check value (parity, checksum, LRC, or CRC) computed from the data lets the receiver decide whether a frame was corrupted. A passing check means no *detectable* error. |
| Bit error rate (BER) | The fraction of bits received in error. A BER of $10^{-5}$ means about 1 bit in 100 000 is wrong. |
| Frame error rate (FER) | The fraction of frames containing at least one error. For independent bit errors and a frame of $n$ bits, $\mathrm{FER} = 1 - (1 - \mathrm{BER})^n$. |
| Hamming distance | The number of bit positions in which two equal-length bit patterns differ. `10110` and `10011` differ in 2 positions. |
| Minimum distance $d_{min}$ | The smallest Hamming distance between any two valid codewords of a code. A code can **detect** up to $d_{min}-1$ errors and **correct** up to $\lfloor (d_{min}-1)/2 \rfloor$ errors. |
| Round-trip time (RTT) | The time for a message to reach the far end and for a reply to return. |
| Throughput vs bit rate | Bit rate is the raw speed of the link. Throughput is the rate of *useful* data delivered after overhead and retransmissions. |
| Code rate | For a code that turns $k$ data bits into $n$ transmitted bits, the code rate is $R_c = k/n$. A rate of 1/2 means half of the transmitted bits are redundancy. |
| XOR | Exclusive OR. The output is 1 if the inputs differ. XOR is addition modulo 2. |

**Checkpoint (Prerequisites).**

1. A code has $d_{min} = 5$. How many errors can it always detect and how many can it always correct? Answer: it detects up to 4 and corrects up to 2.
2. A frame has 1000 bits and the BER is $10^{-4}$. What is the approximate FER? Answer: $1 - (1 - 10^{-4})^{1000} \approx 1 - e^{-0.1} \approx 9.5\%$.
3. What is the code rate when 4 data bits are sent as 7 bits? Answer: $4/7 \approx 0.571$.

---

### Concrete Picture: Two Ways to Beat a Noisy Phone Line

Imagine reading a long number to a friend over a crackly phone line.

- **ARQ approach.** You read the number, and your friend repeats it back or says "OK". If they say "say that again", you repeat the part they missed. It costs no extra words when the line is clear, but every error costs a round trip of waiting.
- **FEC approach.** You say every digit three times: "five five five, two two two". Your friend takes the majority of each group. A single mis-heard digit is repaired on the spot, and no one has to ask again. But you spend three times as long on every call, even when the line is perfect.

That is the whole trade-off in miniature: **ARQ spends bandwidth only when errors occur but pays in delay. FEC spends bandwidth all the time but pays no delay for the errors it can fix.**

```mermaid
flowchart TD
    EC["Error control"] --> DET["Error detection only (parity, checksum, CRC)"]
    EC --> ARQ["ARQ: detect then retransmit"]
    EC --> FEC["FEC: add redundancy to correct at receiver"]
    EC --> HARQ["Hybrid ARQ: FEC plus retransmission"]
    ARQ --> SW["Stop-and-Wait"]
    ARQ --> GBN["Go-Back-N"]
    ARQ --> SR["Selective Repeat"]
    FEC --> BLK["Block codes: repetition, Hamming, BCH, Reed-Solomon"]
    FEC --> CONV["Convolutional codes and Viterbi decoding"]
    FEC --> MOD["Modern codes: Turbo, LDPC, polar"]
    HARQ --> T1["Type I: FEC on every transmission"]
    HARQ --> T2["Type II: incremental redundancy"]
```

---

### Part 1: ARQ (Automatic Repeat reQuest)

#### Principle

ARQ combines three ingredients:

1. **Error detection** at the receiver (usually a CRC) to identify bad frames.
2. **Feedback** from the receiver to the sender, in the form of **acknowledgments (ACK)** for good frames and sometimes **negative acknowledgments (NAK)** for bad ones.
3. **Retransmission** by the sender when a frame is reported bad, or when no acknowledgment arrives before a **timeout**.

Because ARQ needs a return path, it requires a half-duplex or full-duplex link (a simplex link cannot use it). Because it only retransmits on demand, the average overhead is low on a clean link.

ARQ must cope with three failure cases:

| Failure | What the sender sees | Remedy |
| --- | --- | --- |
| Data frame corrupted | NAK, or silence | Retransmit after NAK or timeout |
| Data frame lost entirely | Silence | Retransmit after timeout |
| ACK lost or corrupted | Silence (even though the data arrived) | Retransmit after timeout, and the receiver must **recognize and discard the duplicate** using a sequence number |

Sequence numbers are therefore not optional: without them, a retransmission caused by a lost ACK would be accepted as new data.

#### Timeout Selection

The retransmission **timeout** $T_{out}$ must be longer than the normal round trip, or the sender will retransmit needlessly:

$$T_{out} > T_{frame} + 2T_{prop} + T_{proc} + T_{ack}$$

where $T_{frame}$ is the time to transmit the frame, $T_{prop}$ the one-way propagation delay, $T_{proc}$ the receiver processing time, and $T_{ack}$ the time to transmit the acknowledgment. Too short a timeout causes spurious retransmissions and duplicates. Too long a timeout makes recovery sluggish. Adaptive protocols such as TCP estimate the RTT continuously and adjust the timeout. Industrial serial protocols such as Modbus typically use a fixed, configured response timeout.

#### Stop-and-Wait ARQ

**Mechanism.** The sender transmits one frame, then stops and waits for its acknowledgment. Only after the ACK arrives does it send the next frame. A 1-bit sequence number (alternating 0 and 1) is enough to distinguish a new frame from a duplicate.

```text
Sender                          Receiver
|--- Frame 0 ------------------->|  (OK)
|<------------------ ACK 1 ------|
|--- Frame 1 ------X (corrupted) |
|        (timeout expires)       |
|--- Frame 1 (retransmit) ------>|  (OK)
|<------------------ ACK 0 ------|
```

**Utilization.** While the sender waits, the link is idle. The fraction of time spent sending useful data on an error-free link is:

$$U_{SW} = \frac{T_{frame}}{T_{frame} + 2T_{prop} + T_{proc} + T_{ack}} \approx \frac{1}{1 + 2a}, \qquad a = \frac{T_{prop}}{T_{frame}}$$

where $a$ is the ratio of propagation delay to frame time (neglecting processing and acknowledgment time). When $a$ is small (short links, slow bit rates, long frames), stop-and-wait is efficient. When $a$ is large (long links, fast bit rates, short frames), it wastes most of the link.

**Effect of errors.** If each frame is corrupted independently with probability $P_f$, each frame needs on average $1/(1-P_f)$ transmissions. The utilization becomes:

$$U_{SW,err} = \frac{1 - P_f}{1 + 2a}$$

**Worked example (radio telemetry link).** A SCADA master polls a remote terminal unit over a radio link at 9600 bit/s. Frames are 100 bytes (800 bits), and the ACK is short enough to ignore. One-way propagation over 30 km is $30\,000 / (3 \times 10^8) = 100\ \mu s$.

1. $T_{frame} = 800 / 9600 = 83.3$ ms.
2. $a = 0.0001 / 0.0833 = 0.0012$, so $U_{SW} \approx 1 / (1 + 0.0024) \approx 99.8\%$ before accounting for processing. Propagation delay is negligible here.
3. Now add a radio turnaround and RTU processing time of 20 ms per exchange. Then $U \approx 83.3 / (83.3 + 20 + 0.2) \approx 80.5\%$.
4. With $P_f = 0.05$ (5% frame loss), $U \approx 0.95 \times 0.805 \approx 76.5\%$.

In this slow link the dominant cost is processing and turnaround, not propagation.

**Worked example (satellite link).** At 2 Mbit/s with 1000-byte frames, $T_{frame} = 4$ ms. For a geostationary satellite the one-way delay is about 250 ms, so $a = 250 / 4 = 62.5$ and $U_{SW} \approx 1 / (1 + 125) \approx 0.8\%$. Stop-and-wait would waste over 99% of the link, which is why high-delay links use sliding windows.

#### Sliding-Window ARQ

To keep the link busy, the sender may transmit several frames before receiving any acknowledgment. The number of unacknowledged frames allowed in flight is the **window size** $W$. Sequence numbers now range over a finite set (for $m$ sequence-number bits, there are $2^m$ values), and the numbers "slide" as frames are acknowledged.

The window needed to fill the link ("keep the pipe full") is:

$$W_{opt} \ge 1 + 2a$$

and the utilization for an error-free link is:

$$U = \begin{cases} 1 & W \ge 1 + 2a \\ \dfrac{W}{1 + 2a} & W < 1 + 2a \end{cases}$$

**Worked example (continuing the satellite link).** With $a = 62.5$, a window of $W \ge 126$ frames is needed to reach 100% utilization. With $W = 7$ (3-bit sequence numbers in Go-Back-N), $U = 7/126 \approx 5.6\%$.

##### Go-Back-N ARQ

**Mechanism.** The receiver accepts frames only in order. If frame $k$ is damaged or lost, the receiver discards it *and every later frame* until $k$ arrives correctly. The sender, on timeout or NAK for frame $k$, goes back and retransmits frame $k$ and every frame sent after it.

- **Receiver buffer:** only 1 frame (very simple).
- **Sender window:** up to $2^m - 1$ frames (with $m$-bit sequence numbers). The limit of $2^m - 1$ rather than $2^m$ prevents the receiver from confusing a new frame with a retransmission when ACKs are lost.
- **Cumulative ACKs:** an ACK for frame $k$ acknowledges all frames up to and including $k$.

```text
Sender:   F0  F1  F2  F3  F4  F5 ...
Receiver: ok  ok  X(lost)  (discard F3) (discard F4)
Sender:   timeout/NAK for F2 -> resend F2 F3 F4 F5 ...
```

**Efficiency under errors.** Each error forces the retransmission of the damaged frame plus the $N$ frames that followed. With frame error probability $P_f$ and a window $N = 1 + 2a$ (full pipe):

$$U_{GBN} = \frac{1 - P_f}{1 + 2aP_f}$$

(for $W \ge 1+2a$). The $2aP_f$ term in the denominator shows that each error costs about $2a$ extra frame times.

##### Selective Repeat ARQ

**Mechanism.** The receiver accepts and **buffers** out-of-order frames. Only the damaged or missing frame is retransmitted. The receiver delivers frames to the upper layer in order once the gap is filled.

- **Receiver buffer:** up to $W$ frames.
- **Sender window:** at most $2^{m-1}$ frames. The halved limit (compared with Go-Back-N) is needed so that the sender's and receiver's windows cannot overlap in sequence-number space, which would let a stale retransmission be mistaken for new data.
- **Individual (or selective) ACKs** are used, sometimes combined with cumulative ACKs.

**Efficiency under errors.** Only the failed frame is repeated, so for a full pipe:

$$U_{SR} = 1 - P_f$$

Selective repeat is the most bandwidth-efficient ARQ, but needs more memory and logic. TCP uses a hybrid: cumulative ACKs with optional selective acknowledgments (SACK, RFC 2018).

**Worked example (comparing the three).** A link has $a = 10$ ($1 + 2a = 21$), and frame error probability $P_f = 0.01$.

| Scheme | Formula | Utilization |
| --- | --- | --- |
| Stop-and-wait | $(1-P_f)/(1+2a)$ | $0.99/21 \approx 4.7\%$ |
| Go-Back-N (window $\ge$ 21) | $(1-P_f)/(1+2aP_f)$ | $0.99/(1+0.2) = 82.5\%$ |
| Selective repeat (window $\ge$ 21) | $1 - P_f$ | $99\%$ |

Go-Back-N loses about 16.5 percentage points relative to selective repeat because every error triggers a burst of about 21 repeated frames.

#### ARQ Simulation

**Example.** The program below simulates a lossy link and compares the number of frame transmissions needed by the three ARQ styles. It uses a simplified model in which each transmission is lost independently with probability $P_f$, and it counts frame transmissions (not time).

```python
import random

def simulate(scheme, n_frames, p_loss, window, seed=7):
    rng = random.Random(seed)
    sent = 0
    if scheme == "stop-and-wait":
        for _ in range(n_frames):
            while True:
                sent += 1
                if rng.random() >= p_loss:
                    break                    # frame (and its ack) got through
    elif scheme == "go-back-n":
        base = 0
        while base < n_frames:
            lost_at = None
            end = min(base + window, n_frames)
            for i in range(base, end):
                sent += 1
                if lost_at is None and rng.random() < p_loss:
                    lost_at = i              # receiver discards everything after this
            base = end if lost_at is None else lost_at
    elif scheme == "selective-repeat":
        for _ in range(n_frames):
            while True:
                sent += 1
                if rng.random() >= p_loss:
                    break
    return sent

N, P, W = 10000, 0.05, 8
for s in ("stop-and-wait", "go-back-n", "selective-repeat"):
    tx = simulate(s, N, P, W)
    print(f"{s:17s} transmissions = {tx:6d}   overhead = {(tx - N) / N:6.1%}")
```

**Output**

```text
(Exact counts vary with the random seed and Python version.)
```

[Inference] Based on the standard analysis, the expected overhead for stop-and-wait and selective repeat is about $P_f/(1-P_f) \approx 5.3\%$ at $P_f = 0.05$, while Go-Back-N is higher because each loss also repeats the frames that followed it within the window. Run the script locally to obtain actual counts. The simulation counts transmissions only and ignores time, so it shows *bandwidth overhead*, not the idle-time penalty of stop-and-wait.

#### Limits and Costs of ARQ

- **Needs a return channel.** Impossible on simplex links and impractical for broadcast to many receivers (each receiver would need to send feedback).
- **Latency grows with errors.** Each retransmission adds at least one round trip plus a timeout. Hard real-time control loops cannot tolerate this.
- **Throughput collapses under high error rates.** When $P_f$ approaches 1, almost every frame needs retransmission and the link becomes useless.
- **Needs buffering** at the sender (to hold unacknowledged frames) and, for selective repeat, at the receiver.
- **Retries may duplicate commands.** A retransmitted "start motor" command after a lost ACK must be idempotent or protected by sequence numbers, otherwise the action may be performed twice.
- **Positive feedback hazard.** On a congested network, retransmissions add load, which causes more loss, which causes more retransmissions (retransmission storms). Protocols add backoff and retry limits to prevent this.

#### ARQ in Industrial Protocols

| Protocol / Layer | ARQ behavior |
| --- | --- |
| Modbus RTU / ASCII | Application-level: the master waits for a response and, after a configured timeout, retries the request (typically 1 to 3 retries, then reports a communication fault). There are no sequence numbers or ACKs at the link level, so a retried write must be safe to repeat. |
| Modbus TCP, EtherNet/IP explicit messaging, OPC UA over TCP | TCP sliding-window ARQ with cumulative ACKs, timeouts, fast retransmit, and optional SACK. |
| HDLC / SDLC / LAPB | Go-Back-N or selective-reject ARQ with sequence numbers, supervisory frames (RR, REJ, SREJ), and a window up to 7 (modulo 8) or 127 (modulo 128). |
| PROFIBUS DP | Master repeats a failed request a configured number of times (retry limit) before flagging the slave as failed. |
| CAN | Automatic retransmission by the controller after an arbitration loss or error frame, with error counters (TEC/REC) that eventually disconnect a persistently faulty node (bus-off). |
| IEEE 802.15.4 (WirelessHART, ZigBee) | MAC-level acknowledgments and a limited number of retransmissions (macMaxFrameRetries). WirelessHART adds retries on alternate channels in later time slots. |
| Wi-Fi (IEEE 802.11) | Stop-and-wait ARQ per frame at the MAC layer (ACK after SIFS, retry with random backoff up to a retry limit). |
| Cyclic real-time Ethernet (PROFINET RT/IRT, EtherCAT, SERCOS III) | Generally no per-frame retransmission. The next cyclic telegram carries fresh data, and the application tolerates a configurable number of lost cycles (watchdog). See the discussion below. |

**Example (why cyclic protocols skip ARQ).** A PROFINET controller sends output data to a drive every 1 ms. If one telegram is lost, retransmitting it 2 ms later would deliver stale data after a newer one has already been scheduled. It is more useful to discard the lost telegram and wait for the next. The drive's **watchdog** declares a fault only after several consecutive cycles pass without valid data. This is a deliberate decision to trade completeness for timeliness. The exact behavior (watchdog factor, reaction) is configuration-dependent.

**Checkpoint (ARQ).**

1. Why are sequence numbers needed even if every frame has a CRC? Answer: if an ACK is lost, the sender retransmits a frame the receiver already accepted, and only the sequence number lets the receiver recognize it as a duplicate.
2. Which ARQ scheme needs a receiver buffer larger than one frame? Answer: selective repeat.
3. Compute stop-and-wait utilization for $a = 4$ and $P_f = 0$. Answer: $1/(1 + 8) \approx 11.1\%$.
4. Why is ARQ a poor choice for a satellite broadcast to thousands of receivers? Answer: it needs feedback from every receiver, the round trip is long, and retransmissions to a few receivers waste capacity for all.

---

### Part 2: FEC (Forward Error Correction)

#### Principle

In FEC, the sender uses an **error-correcting code** to map each group of $k$ data bits to a longer group of $n$ bits (the **codeword**), where $n > k$. Only a small subset of all $2^n$ possible bit patterns are valid codewords. When noise corrupts a codeword, the received pattern is usually *not* a valid codeword, and the receiver chooses the **nearest valid codeword** (in Hamming distance) as its best estimate of what was sent. This is called **minimum-distance decoding**.

The following picture makes this concrete: valid codewords are "islands" in the space of all bit patterns. If the islands are far enough apart, a few bit flips push the received pattern off an island but still closer to the original island than to any other, so the receiver can pull it back.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Codeword distance and correction radius (svg_diagram)">
<title>Codeword Distance and Correction Radius (svg_diagram)</title>
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Minimum Distance and Correction Spheres (svg_diagram)</text>
<circle cx="200" cy="130" r="70" fill="#1f5fa6" fill-opacity="0.18" stroke="#1f5fa6" stroke-width="2" />
<circle cx="560" cy="130" r="70" fill="#c2570c" fill-opacity="0.18" stroke="#c2570c" stroke-width="2" />
<circle cx="200" cy="130" r="7" fill="#1f5fa6" />
<circle cx="560" cy="130" r="7" fill="#c2570c" />
<text x="200" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f5fa6">Codeword A</text>
<text x="560" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c2570c">Codeword B</text>
<circle cx="240" cy="100" r="5" fill="#333333" />
<text x="256" y="96" font-family="Arial, sans-serif" font-size="11" fill="#222222">received (t errors)</text>
<line x1="240" y1="100" x2="205" y2="127" stroke="#333333" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="212" y="82" font-family="Arial, sans-serif" font-size="11" fill="#2e7d32">decoded back to A</text>
<line x1="207" y1="130" x2="553" y2="130" stroke="#333333" stroke-width="1.5" />
<text x="380" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">d_min</text>
<text x="130" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">radius t = floor((d_min - 1)/2)</text>
<text x="380" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Spheres of radius t must not overlap, so d_min is at least 2t + 1</text>
</svg>

The central relationship, again, is:

$$t = \left\lfloor \frac{d_{min} - 1}{2} \right\rfloor \quad \text{errors correctable}, \qquad d_{min} - 1 \quad \text{errors detectable}$$

A code can also trade between detection and correction: it can correct $t$ errors and simultaneously detect $s \ge t$ errors if $d_{min} \ge t + s + 1$.

#### Concrete First Example: The Repetition Code

The simplest FEC repeats each bit $n$ times (odd $n$). The receiver takes a **majority vote**.

**Example (3-repetition code).** Data bit 1 is sent as `111`, and data bit 0 as `000`. The two codewords differ in 3 positions, so $d_{min} = 3$ and $t = 1$.

| Sent | Received | Majority | Decoded | Result |
| --- | --- | --- | --- | --- |
| `111` | `111` | 1 | 1 | correct |
| `111` | `101` | 1 | 1 | one error corrected |
| `111` | `001` | 0 | 0 | two errors: **wrong** decoding |
| `000` | `010` | 0 | 0 | one error corrected |

The code rate is $R_c = 1/3$: two thirds of the bandwidth are redundancy. If the independent bit error probability is $p$, a decoded bit is wrong when 2 or 3 of the 3 copies are wrong:

$$P_b = 3p^2(1-p) + p^3$$

**Example.** For $p = 10^{-2}$: $P_b = 3 \times 10^{-4} \times 0.99 + 10^{-6} \approx 2.98 \times 10^{-4}$. A raw error rate of 1% becomes about 0.03%, a 33-fold improvement, for three times the bandwidth. This is correct but inefficient. Better codes achieve far more correction for far less redundancy.

```python
import random

def encode_rep(bits, n=3):
    return [b for b in bits for _ in range(n)]

def decode_rep(coded, n=3):
    out = []
    for i in range(0, len(coded), n):
        out.append(1 if sum(coded[i:i+n]) > n // 2 else 0)
    return out

def noisy(bits, p, rng):
    return [b ^ (rng.random() < p) for b in bits]

rng = random.Random(3)
data = [rng.randint(0, 1) for _ in range(100000)]
p = 0.01

raw = noisy(data, p, rng)
raw_err = sum(a != b for a, b in zip(data, raw)) / len(data)

dec = decode_rep(noisy(encode_rep(data), p, rng))
dec_err = sum(a != b for a, b in zip(data, dec)) / len(data)

print(f"Raw bit error rate     : {raw_err:.4%}")
print(f"After 3-repetition FEC : {dec_err:.4%}")
print("Theory after FEC       :", f"{3*p**2*(1-p)+p**3:.4%}")
```

**Output**

```text
(Exact values vary with the random seed.)
```

[Inference] With 100 000 bits the measured raw rate is expected near 1.00% and the post-FEC rate near 0.03%, matching the formula, but the precise numbers depend on the random seed. Run the script locally to see them.

#### Linear Block Codes

Repetition coding is wasteful. **Linear block codes** are far more efficient. An **$(n, k)$ block code** maps $k$ data bits to $n$ coded bits. It is **linear** if the XOR of any two codewords is also a codeword, which allows encoding and decoding with matrix arithmetic over $\mathrm{GF}(2)$ (binary arithmetic where addition is XOR).

- **Generator matrix $G$** ($k \times n$): encoding is $\mathbf{c} = \mathbf{m}G$, where $\mathbf{m}$ is the $k$-bit message row vector.
- **Parity-check matrix $H$** ($(n-k) \times n$): every valid codeword satisfies $H\mathbf{c}^T = \mathbf{0}$.
- **Syndrome:** for a received word $\mathbf{r}$, compute $\mathbf{s} = H\mathbf{r}^T$. If $\mathbf{s} = \mathbf{0}$, $\mathbf{r}$ is a valid codeword (no detectable error). If $\mathbf{s} \ne \mathbf{0}$, the syndrome tells the decoder which error pattern is most likely, because for a single error in position $j$, the syndrome equals column $j$ of $H$.

A systematic code keeps the original data bits unchanged and appends parity bits: $\mathbf{c} = [\mathbf{m} \mid \mathbf{p}]$, so the receiver can read the data directly when no error is flagged.

#### Hamming Codes

**Hamming codes** are the classic single-error-correcting codes. For any integer $r \ge 2$, a Hamming code has:

$$n = 2^r - 1, \qquad k = 2^r - 1 - r, \qquad d_{min} = 3$$

| $r$ | $(n,k)$ | Code rate | Redundancy |
| --- | --- | --- | --- |
| 3 | (7, 4) | 0.571 | 3 parity bits per 4 data bits |
| 4 | (15, 11) | 0.733 | 4 per 11 |
| 5 | (31, 26) | 0.839 | 5 per 26 |
| 8 | (255, 247) | 0.969 | 8 per 247 |

Because $d_{min} = 3$, a Hamming code corrects any single-bit error or detects any two-bit error (but not both at once).

**The Hamming (7,4) code.** Number the 7 bit positions 1 to 7. Positions that are powers of two (1, 2, 4) hold **parity bits** $p_1, p_2, p_4$. The other positions (3, 5, 6, 7) hold data bits $d_1, d_2, d_3, d_4$.

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Content | $p_1$ | $p_2$ | $d_1$ | $p_4$ | $d_2$ | $d_3$ | $d_4$ |

Each parity bit covers the positions whose binary index contains that power of two:

- $p_1$ covers positions 1, 3, 5, 7 (binary indices with the 1's bit set).
- $p_2$ covers positions 2, 3, 6, 7 (indices with the 2's bit set).
- $p_4$ covers positions 4, 5, 6, 7 (indices with the 4's bit set).

Each parity bit is chosen to make the XOR of its covered positions zero (even parity):

$$p_1 = d_1 \oplus d_2 \oplus d_4, \qquad p_2 = d_1 \oplus d_3 \oplus d_4, \qquad p_4 = d_2 \oplus d_3 \oplus d_4$$

**Decoding trick.** The receiver recomputes the three parity checks, producing syndrome bits $s_1, s_2, s_4$. Read as a binary number $s_4 s_2 s_1$, the syndrome is **exactly the position of the flipped bit** (or 0 if no error was detected). That is the elegant design property of the Hamming construction.

**Worked example.** Encode data $d_1 d_2 d_3 d_4 = 1011$.

1. $p_1 = d_1 \oplus d_2 \oplus d_4 = 1 \oplus 0 \oplus 1 = 0$.
2. $p_2 = d_1 \oplus d_3 \oplus d_4 = 1 \oplus 1 \oplus 1 = 1$.
3. $p_4 = d_2 \oplus d_3 \oplus d_4 = 0 \oplus 1 \oplus 1 = 0$.
4. Codeword in positions 1 to 7: $p_1, p_2, d_1, p_4, d_2, d_3, d_4 = 0, 1, 1, 0, 0, 1, 1$, that is `0110011`.

Now suppose position 6 is flipped in transit: the receiver sees `0110001`.

1. $s_1$ = XOR of positions 1, 3, 5, 7 = $0 \oplus 1 \oplus 0 \oplus 1 = 0$.
2. $s_2$ = XOR of positions 2, 3, 6, 7 = $1 \oplus 1 \oplus 0 \oplus 1 = 1$.
3. $s_4$ = XOR of positions 4, 5, 6, 7 = $0 \oplus 0 \oplus 0 \oplus 1 = 1$.
4. Syndrome $s_4 s_2 s_1 = 110_2 = 6$. The error is at position 6. Flip it back to recover `0110011`, then read data bits from positions 3, 5, 6, 7: `1011`.

```python
def hamming74_encode(d):
    d1, d2, d3, d4 = d
    p1 = d1 ^ d2 ^ d4
    p2 = d1 ^ d3 ^ d4
    p4 = d2 ^ d3 ^ d4
    return [p1, p2, d1, p4, d2, d3, d4]          # positions 1..7

def hamming74_decode(c):
    c = c.copy()
    s1 = c[0] ^ c[2] ^ c[4] ^ c[6]
    s2 = c[1] ^ c[2] ^ c[5] ^ c[6]
    s4 = c[3] ^ c[4] ^ c[5] ^ c[6]
    pos = s4 * 4 + s2 * 2 + s1                   # 0 means no error detected
    if pos:
        c[pos - 1] ^= 1                          # flip the bad bit
    return [c[2], c[4], c[5], c[6]], pos

data = [1, 0, 1, 1]
cw = hamming74_encode(data)
print("Data     :", data)
print("Codeword :", cw)

rx = cw.copy(); rx[5] ^= 1                        # flip position 6
print("Received :", rx)
decoded, pos = hamming74_decode(rx)
print("Syndrome position:", pos)
print("Decoded  :", decoded)

# Two errors: Hamming(7,4) will miscorrect
rx2 = cw.copy(); rx2[0] ^= 1; rx2[5] ^= 1
decoded2, pos2 = hamming74_decode(rx2)
print("Two errors -> decoded:", decoded2, "(wrong, syndrome pointed to position", pos2, ")")
```

**Output**

```text
Data     : [1, 0, 1, 1]
Codeword : [0, 1, 1, 0, 0, 1, 1]
Received : [0, 1, 1, 0, 0, 0, 1]
Syndrome position: 6
Decoded  : [1, 0, 1, 1]
Two errors -> decoded: [1, 0, 0, 1] (wrong, syndrome pointed to position 7 )
```

The last line shows a basic limitation: with two errors, the syndrome points at a position that was not actually wrong, and the decoder "corrects" the wrong bit, producing silently incorrect data. Positions 1 and 6 flipped together give syndrome $1 \oplus 6 = 7$ (XOR of the two position numbers), so the decoder flips position 7.

**Extended Hamming code (SECDED).** Adding one overall parity bit to a Hamming code gives $d_{min} = 4$, so it can **correct** 1 error and **detect** 2 errors (**Single Error Correction, Double Error Detection**). For example, (8,4) extends (7,4), and (72,64) is the common SECDED code used in ECC memory (64 data bits plus 8 check bits). The overall parity bit tells the decoder whether the number of errors is odd (single error, correct it) or even and non-zero (double error, flag it as uncorrectable).

#### Code Performance: Coding Gain

For a given target error rate, using a code lets the link operate at lower signal power. The reduction in required $E_b/N_0$ (energy per bit divided by noise power density) is the **coding gain**, usually in dB:

$$G_{coding}\ (\text{dB}) = \left(\frac{E_b}{N_0}\right)_{uncoded}\ (\text{dB}) - \left(\frac{E_b}{N_0}\right)_{coded}\ (\text{dB})$$

at the same output bit error rate. Redundancy lowers the energy available per *information* bit (because extra bits share the same transmit power), so the code must be strong enough to more than offset this loss. At high $E_b/N_0$ simple codes can show net *negative* gain.

[Unverified] Typical textbook coding gains at a BER of $10^{-5}$ are on the order of 1 to 3 dB for short block codes and convolutional codes, and 5 to 9 dB for strong modern codes (Turbo, LDPC), approaching within 1 dB or less of the Shannon limit. These figures depend on modulation, channel model, block length, and decoder, so check them against measured or published results for the specific system.

#### Burst Errors and Interleaving

Most real channels (radio fading, industrial EMI pulses) produce **bursts**: runs of adjacent errors. A code that corrects $t$ errors per codeword fails if a burst puts more than $t$ errors in a single word.

**Interleaving** rearranges the order of coded bits before transmission so that a burst on the channel is spread across many different codewords after deinterleaving at the receiver. Each codeword then sees only one or two errors, which the code can fix.

**Example (block interleaver).** Write 4 codewords (each 5 bits) as rows of a $4 \times 5$ table. Transmit **column by column**.

```text
Codewords (rows)        Transmitted (columns)
A1 A2 A3 A4 A5          A1 B1 C1 D1  A2 B2 C2 D2  A3 B3 C3 D3 ...
B1 B2 B3 B4 B5
C1 C2 C3 C4 C5
D1 D2 D3 D4 D5
```

A burst hitting 4 consecutive transmitted bits (for example `A2 B2 C2 D2`) damages exactly **one bit in each codeword**, which a single-error-correcting code repairs. Without interleaving, those 4 bits would all fall in one codeword and overwhelm it.

The price of interleaving is **latency and memory**: the receiver must collect the whole block before decoding. This makes deep interleaving unsuitable for hard real-time loops.

```python
def interleave(bits, rows, cols):
    assert len(bits) == rows * cols
    grid = [bits[r*cols:(r+1)*cols] for r in range(rows)]
    return [grid[r][c] for c in range(cols) for r in range(rows)]

def deinterleave(bits, rows, cols):
    grid = [[None]*cols for _ in range(rows)]
    i = 0
    for c in range(cols):
        for r in range(rows):
            grid[r][c] = bits[i]; i += 1
    return [b for row in grid for b in row]

rows, cols = 4, 7                     # four Hamming(7,4) codewords of 7 bits
data_words = [[1,0,1,1],[0,1,1,0],[1,1,0,0],[0,0,1,1]]
codewords = [hamming74_encode(d) for d in data_words]   # from the previous example
flat = [b for cw in codewords for b in cw]

tx = interleave(flat, rows, cols)
for i in range(8, 12):                # a burst of 4 consecutive wrong bits on the channel
    tx[i] ^= 1
rx = deinterleave(tx, rows, cols)

recovered = []
for k in range(rows):
    word = rx[k*cols:(k+1)*cols]
    d, _ = hamming74_decode(word)
    recovered.append(d)

print("Original :", data_words)
print("Recovered:", recovered)
print("Burst fully corrected:", recovered == data_words)
```

**Output**

```text
Original : [[1, 0, 1, 1], [0, 1, 1, 0], [1, 1, 0, 0], [0, 0, 1, 1]]
Recovered: [[1, 0, 1, 1], [0, 1, 1, 0], [1, 1, 0, 0], [0, 0, 1, 1]]
Burst fully corrected: True
```

This script reuses `hamming74_encode` and `hamming74_decode` from the Hamming example above, so define those functions first. The 4-bit burst hits one bit of each of the four codewords, so each Hamming decoder corrects its own single error.

#### Cyclic and BCH Codes

**Cyclic codes** are linear block codes in which any cyclic shift of a codeword is also a codeword. They can be encoded and decoded with shift registers and polynomial arithmetic. The CRC used for error detection is a cyclic code. The same mathematics, with a generator polynomial chosen for larger $d_{min}$, gives codes that can *correct*.

**BCH codes** (Bose, Chaudhuri, Hocquenghem) are a family of cyclic codes that can correct a designed number $t$ of random bit errors per block. For any positive integers $m \ge 3$ and $t < 2^{m-1}$, a binary BCH code exists with:

$$n = 2^m - 1, \qquad n - k \le mt, \qquad d_{min} \ge 2t + 1$$

**Example.** The BCH(15, 7) code has $m = 4$ and $t = 2$: it turns 7 data bits into 15 coded bits and corrects any 2 bit errors. BCH(63, 51) corrects $t = 2$ with $n - k = 12$ and BCH(127, 106) corrects $t = 3$ with $n - k = 21$. BCH codes appear in flash memory controllers, optical storage, DVB broadcasting standards, and some industrial radio links. Decoding uses the Berlekamp–Massey algorithm and the Chien search, whose details are outside this reference.

#### Reed-Solomon Codes

**Reed-Solomon (RS) codes** are non-binary BCH codes. Instead of individual bits, they operate on **symbols** of $m$ bits (for example, one byte for $m=8$), using arithmetic in a finite field $\mathrm{GF}(2^m)$. An RS$(n, k)$ code over $m$-bit symbols has:

$$n = 2^m - 1, \qquad n - k = 2t, \qquad d_{min} = n - k + 1$$

and can correct up to $t$ **symbol errors** per codeword, regardless of how many bits within each symbol are wrong. RS codes meet the Singleton bound with equality, which makes them **maximum distance separable (MDS)**: no other code of the same length and dimension has a larger minimum distance.

Two powerful properties follow:

1. **Burst tolerance.** A burst of up to $(t-1) \cdot m + 1$ bits touches at most $t$ symbols, so RS codes handle bursts naturally.
2. **Erasure correction.** An **erasure** is an error whose *location* is known (for example, a missing packet or a symbol flagged as unreliable). A code with $n - k$ parity symbols can correct $n - k$ erasures, twice as many as unknown-location errors. In general, $e$ erasures and $s$ errors are correctable when $e + 2s \le n - k$.

**Example (RS(255, 223)).** With $m = 8$, $n = 255$ bytes, and $k = 223$ data bytes, there are 32 parity bytes, so $t = 16$ byte errors are correctable, or up to 32 erasures. The code rate is $223/255 \approx 0.875$. This is the code used by CCSDS space-communication standards, including deep-space missions. Compact Discs use RS-based cross-interleaved codes, and QR codes use RS over $\mathrm{GF}(256)$ with selectable correction levels.

**Example (erasure coding across packets).** Suppose a sender wants to deliver 10 packets of data over a lossy radio link and adds 4 parity packets using an RS(14, 10) erasure code (each byte position across the packets forms one codeword). Any 10 of the 14 packets received are enough to rebuild all the data. Up to 4 lost packets can be tolerated without retransmission. This is an **application-layer FEC**, used for broadcast streaming and file delivery where no return channel is practical, and it is conceptually the same as RAID-6 style redundancy in storage.

[Inference] The packet-level scheme described is a conceptual example. Real systems such as RaptorQ (RFC 6330) use different code constructions with similar "any sufficiently large subset recovers the data" behavior.

#### Convolutional Codes and the Viterbi Algorithm

Block codes process data in separate chunks. **Convolutional codes** process a continuous stream with **memory**: each output bit depends on the current input bit and the previous $K - 1$ input bits, where $K$ is the **constraint length**. They are characterized by the code rate $k/n$ (for example, rate 1/2 outputs 2 coded bits per input bit) and by generator polynomials.

**Example.** The widely used rate-1/2, $K = 7$ code has generators 171 and 133 (octal). It was used in NASA deep-space links and in IEEE 802.11a/g Wi-Fi, DVB, and many other systems. A shift register of 6 memory cells feeds two XOR networks, and for every input bit two output bits are emitted.

**Viterbi decoding** finds the most likely transmitted sequence by tracing paths through a **trellis**, a diagram of the encoder's states over time. At each step it keeps, for every state, only the best path leading into it (the one with the smallest accumulated distance to the received sequence), discarding the rest. The complexity grows as $2^{K-1}$ states per time step.

- **Hard-decision decoding** uses received bits already rounded to 0 or 1 and measures Hamming distance.
- **Soft-decision decoding** uses the receiver's confidence values (for example 3-bit quantized voltages) and measures a Euclidean-style distance. Soft decisions typically give about 2 dB of extra coding gain over hard decisions. [Unverified] The 2 dB figure is a commonly cited approximation for the additive white Gaussian noise channel and varies with the code and quantization.

**Puncturing** deletes some coded bits according to a pattern to raise the code rate (for example, rate 1/2 to 2/3 or 3/4) with little extra decoder complexity. Wi-Fi and satellite systems use puncturing to adapt the code rate to channel conditions.

#### Modern Codes: Turbo, LDPC, and Polar

| Code family | Idea | Where used |
| --- | --- | --- |
| **Turbo codes** | Two or more simple convolutional encoders working on an interleaved copy of the data, decoded iteratively by exchanging soft information | 3G and 4G cellular data channels, deep-space links (CCSDS) |
| **LDPC (Low-Density Parity-Check)** | A block code defined by a sparse parity-check matrix, decoded by iterative message passing (belief propagation) | Wi-Fi (IEEE 802.11n/ac/ax), DVB-S2, 5G NR data channels, 10GBASE-T, many storage systems |
| **Polar codes** | Constructed from channel polarization, a recursive transform that makes some bit channels nearly perfect and others nearly useless, with data placed on the good channels | 5G NR control channels |

These codes approach the theoretical **Shannon limit**, the maximum rate at which reliable communication is possible. Shannon's noisy-channel coding theorem states that for any rate below the channel capacity $C$, there exist codes with arbitrarily small error probability. For an additive white Gaussian noise channel:

$$C = B \log_2\left(1 + \frac{S}{N}\right)$$

where $B$ is the bandwidth in Hz and $S/N$ is the signal-to-noise ratio (linear). Real codes pay for their near-optimal performance with long block lengths, iterative decoders, and computing resources, which matters for low-power industrial sensors.

**Example (Shannon capacity).** A 20 MHz channel with an SNR of 20 dB ($S/N = 100$) has $C = 20 \times 10^6 \times \log_2(101) \approx 133$ Mbit/s. No code can reliably exceed this rate on that channel, and a good code can get close.

#### FEC in Industrial and Related Systems

| System | FEC used | Notes |
| --- | --- | --- |
| IEEE 802.15.4 (2.4 GHz O-QPSK) | Direct-sequence spreading (32-chip sequences for each 4-bit symbol) | Spreading gives redundancy-like robustness, though not a classic algebraic FEC. Optional FEC appears in some sub-GHz PHYs of 802.15.4g (convolutional code). |
| IEEE 802.15.4g smart utility networks (sub-GHz) | Optional convolutional coding in some modes | Used in smart metering and field-area networks. |
| LoRa and LoRaWAN | Hamming-style FEC with selectable code rates 4/5 to 4/8, plus interleaving | Long-range, low-power telemetry. Code rate and spreading factor are configurable per link. |
| IEEE 802.11 (Wi-Fi) | Convolutional (a/g, optional in n/ac) and LDPC (n/ac/ax) | Combined with MAC-layer ARQ (HARQ-like behavior). |
| Cellular (4G/5G, private 5G for plants) | Turbo (4G), LDPC and polar (5G NR) with HARQ | Used in industrial private networks for mobile robots and remote I/O. |
| Power-line communication (G3-PLC, PRIME) | Reed-Solomon plus convolutional code, with interleaving | Impulsive power-line noise is bursty, so interleaving matters. |
| DSL / industrial remote links | Reed-Solomon plus Trellis-coded modulation and interleaving | Long copper links to remote sites. |
| Optical Ethernet (10G and above) | Reed-Solomon forward error correction (for example RS(528,514) in 25G/100G Ethernet) | Cleans up the raw bit error rate on high-speed fiber. |
| 10GBASE-T | LDPC | Used for 10 Gbit/s over twisted pair. |
| GNSS timing receivers | Convolutional coding in some navigation messages, plus parity and error checks | Satellite signals are weak and cannot be retransmitted. |
| ECC memory in PLCs and industrial PCs | SECDED Hamming-type codes | Corrects single bit flips from radiation or electrical disturbances in RAM. |
| CD, DVD, QR codes, flash storage | Reed-Solomon, BCH, LDPC | Used in data storage and barcoding. Industrial 2D symbols (Data Matrix, QR) use Reed-Solomon so that scratched or dirty marks can still be read. |

**Example (Data Matrix on a production line).** A laser-etched Data Matrix code on a part may be partly scratched or smudged. Its Reed-Solomon code lets the reader correct a certain fraction of damaged modules (the exact fraction depends on the symbol size and the error-correction level chosen). Reading succeeds without any retransmission, since the part cannot "send again." This is FEC applied to a storage-like channel.

**Example (LoRa code-rate choice).** LoRa transmits with a configurable coding rate $4/(4+CR)$ where $CR = 1, \dots, 4$. At $CR = 1$ (rate 4/5) one parity bit protects 4 data bits and mainly provides error detection. At $CR = 4$ (rate 4/8) the code can correct more errors but sends twice as many bits, so the time on air (and the energy per message) doubles relative to uncoded data. A designer reduces code rate in noisy environments and increases it where the link is clean. [Inference] The exact correction capability of each LoRa coding rate depends on the implementation, so confirm against the radio's documentation.

#### Strengths and Limitations of FEC

- **Strengths:**
  - No return channel needed, so it works on simplex links and for one-to-many broadcast.
  - Constant, predictable latency (no retransmission round trips), which suits real-time and long-delay links.
  - Better performance on high-delay links (satellite) where ARQ would waste time.
  - Lets receivers operate at lower SNR (coding gain), saving transmit power or extending range.
- **Limitations:**
  - Redundancy is sent all the time, even on a perfect link, reducing the useful data rate by the factor $R_c$.
  - A code is designed for a maximum number of errors per block. Errors beyond that can cause **uncorrectable blocks** or, worse, **miscorrection** into a wrong but valid-looking codeword.
  - Decoders can be complex and power-hungry (Viterbi, turbo, LDPC), which burdens battery-powered devices.
  - Long codes and interleavers add latency and memory.
  - FEC does not remove the need for error detection: a CRC on top of the decoded data catches miscorrections and decoder failures.

**Checkpoint (FEC).**

1. A code has $d_{min} = 7$. How many errors can it correct, and how many can it detect (without correcting)? Answer: it corrects up to 3 and detects up to 6.
2. In Hamming (7,4), the syndrome of a received word is $101_2$. Which position is flipped? Answer: position 5.
3. Why does interleaving help against burst errors? Answer: it spreads consecutive channel errors across many different codewords, so each codeword sees few errors that the code can correct.
4. What is the maximum number of lost packets an RS(14,10) erasure code can recover? Answer: 4.
5. Why must a decoded FEC output still be checked with a CRC? Answer: if more errors occurred than the code can correct, the decoder may output wrong data without any indication, and a CRC can detect most of these cases.

---

### Part 3: Hybrid ARQ (HARQ)

#### Why Combine Them?

ARQ is efficient when errors are rare but slow when they are frequent. FEC is robust against errors but wasteful when the channel is clean. **Hybrid ARQ** uses a light FEC code to fix the most common error patterns and falls back on retransmission for the rare cases the FEC cannot handle.

#### Types of Hybrid ARQ

| Type | Description |
| --- | --- |
| **Type I HARQ** | Every transmission carries data plus an error-detecting CRC and an FEC code. If the decoder fixes all errors and the CRC passes, the frame is accepted. If not, the receiver discards the frame and requests a retransmission of the same coded frame. |
| **Type II HARQ with Chase combining** | The receiver *keeps* the failed copy rather than discarding it. The sender retransmits the identical coded frame, and the receiver combines the soft values of all received copies (for example by adding log-likelihood ratios) before decoding. Each retransmission adds energy and improves the chance of success. |
| **Type II HARQ with incremental redundancy (IR)** | Each retransmission sends *different* parity bits (a different puncturing pattern) rather than a repeat. The first transmission uses a high code rate (few parity bits). If it fails, additional parity bits are sent, lowering the effective code rate as needed. The receiver combines everything received so far. This adapts the amount of redundancy to the actual channel quality. |

**Example (incremental redundancy).** A transmitter sends data using a rate-3/4 punctured code. If the receiver fails to decode, it sends a NAK. The transmitter then sends only the previously punctured bits. After the second transmission, the receiver holds all the bits of a rate-1/2 code and decodes again. On a good channel the first attempt succeeds and almost no redundancy is wasted. On a bad channel the system automatically falls back to a stronger code.

```mermaid
sequenceDiagram
    participant TX as Transmitter
    participant RX as Receiver
    TX->>RX: Transmission 1 (data + few parity bits, high code rate)
    RX->>RX: Decode with FEC, check CRC
    RX-->>TX: NAK (CRC failed)
    TX->>RX: Transmission 2 (extra parity bits only)
    RX->>RX: Combine with stored copy 1, decode again, check CRC
    RX-->>TX: ACK (CRC passed)
    Note over TX,RX: Redundancy sent only when needed
```

#### HARQ in Practice

- **Cellular (LTE and 5G NR).** HARQ operates at the MAC/physical layer with multiple parallel **HARQ processes** (stop-and-wait instances) so the link is not idle while waiting for feedback. It uses soft combining and incremental redundancy. The NAK/ACK arrives within a few milliseconds, which is fast enough for the combining benefit to outweigh the delay. This is relevant to **private 5G** deployments in factories.
- **Wi-Fi.** Standard IEEE 802.11 uses LDPC or convolutional FEC with per-frame MAC ACKs and retransmission (Type I-like behavior). Soft-combining HARQ is not part of the mainstream Wi-Fi standards, as of the versions widely deployed. [Unverified] Newer drafts may explore it, so check current specifications.
- **Parallel stop-and-wait.** Running several independent stop-and-wait processes in parallel (for example 8 HARQ processes) restores high utilization on links with moderate round-trip time, without the receiver complexity of selective repeat.

#### Throughput of a Simple Type I HARQ

For a code rate $R_c$ and a residual frame error probability $P_{f,coded}$ after FEC, using a selective-repeat style retransmission, the throughput efficiency is approximately:

$$\eta_{HARQ} \approx R_c \,(1 - P_{f,coded})$$

Compare with pure ARQ (no FEC, rate 1) with raw frame error probability $P_{f,raw}$:

$$\eta_{ARQ} \approx 1 - P_{f,raw}$$

**Worked example.** Frames of 1000 bits on a channel with BER $= 10^{-3}$.

1. Pure ARQ: $P_{f,raw} = 1 - (1 - 10^{-3})^{1000} \approx 1 - e^{-1} = 63.2\%$. So $\eta_{ARQ} \approx 36.8\%$.
2. Suppose a FEC code with rate $R_c = 0.8$ reduces the residual frame error probability to 5% (a figure assumed for illustration). Then $\eta_{HARQ} \approx 0.8 \times 0.95 = 76\%$.

On this noisy channel, adding a modest FEC roughly doubles throughput. On a clean channel (BER $= 10^{-7}$), $P_{f,raw} \approx 0.01\%$ and pure ARQ gives $\eta \approx 99.99\%$, while the same FEC would cap throughput at $R_c = 80\%$. The best choice depends on the channel.

---

### Comparing FEC, ARQ, and HARQ

| Aspect | ARQ | FEC | Hybrid ARQ |
| --- | --- | --- | --- |
| Needs return channel | Yes | No | Yes |
| Overhead on a clean link | Very low (CRC and ACKs only) | Constant (code redundancy) | Low to moderate |
| Overhead on a noisy link | Retransmissions grow quickly | Constant (until the code is overwhelmed) | Moderate, adapts |
| Latency | Variable (adds round trips) | Fixed (decoding time, interleaver delay) | Variable, but fewer retransmissions than ARQ |
| Works for broadcast/multicast | Poorly | Yes | Poorly (per-receiver feedback) |
| Suitable for long-delay links | Poor unless windowed | Good | Moderate |
| Hard real-time suitability | Poor when retries are needed | Good | Moderate |
| Receiver complexity | Low | Moderate to high | High |
| Behavior when errors exceed capability | Retries and eventually gives up | Uncorrectable or miscorrected block | Falls back to retransmission |
| Typical industrial examples | Modbus retries, TCP, HDLC, CAN retransmission, Wi-Fi MAC | LoRa, power-line carrier, optical Ethernet RS-FEC, ECC RAM, Data Matrix | Cellular and private 5G, some wireless sensor networks |

**Key Points**

- ARQ **detects and re-asks**. FEC **corrects without asking**. HARQ **does both**.
- Choose ARQ when a return path exists, errors are rare, and some delay is acceptable.
- Choose FEC when there is no return path, the delay is long, the data is time-critical, or many receivers listen at once.
- Choose HARQ when channel quality varies a lot (wireless) and efficiency matters.
- Error correction improves the *probability* that data is right. It does not guarantee it. Safety-related and high-integrity data still needs end-to-end detection (CRC, sequence numbers, watchdogs), because corrected data can still be wrong in rare cases.
- Cyclic industrial traffic often prefers **"replace instead of repair"**: lose a stale telegram and trust the next cyclic update, with a watchdog limit.

#### Selecting a Strategy

[Inference] The decision flow below is a simplified design heuristic, not a standard procedure.

```mermaid
flowchart TD
    Start["Choose an error-control strategy"] --> Q1{"Is there a usable return channel?"}
    Q1 -- "No" --> FEC["Use FEC (add interleaving for burst noise)"]
    Q1 -- "Yes" --> Q2{"Is data delivered cyclically and stale data is useless?"}
    Q2 -- "Yes" --> CYC["Skip retransmission: rely on next cycle plus watchdog"]
    Q2 -- "No" --> Q3{"Is the channel clean and the round trip short?"}
    Q3 -- "Yes" --> ARQ["Use ARQ (CRC plus ACK and retries)"]
    Q3 -- "No" --> Q4{"Is channel quality highly variable, for example wireless?"}
    Q4 -- "Yes" --> HARQ["Use hybrid ARQ (FEC plus retransmission)"]
    Q4 -- "No" --> Q5{"Is the delay very long, for example satellite?"}
    Q5 -- "Yes" --> WIN["Sliding-window ARQ plus FEC"]
    Q5 -- "No" --> ARQ
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" aria-label="FEC versus ARQ throughput versus error rate (svg_diagram)">
<title>Qualitative Throughput vs Channel Quality (svg_diagram)</title>
<rect width="760" height="290" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Qualitative Throughput vs Channel Error Rate (svg_diagram)</text>
<line x1="80" y1="230" x2="700" y2="230" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="230" stroke="#333333" stroke-width="1.5" />
<text x="390" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Channel error rate (low to high)</text>
<text x="30" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 30 140)">Useful throughput</text>
<polyline fill="none" stroke="#1f5fa6" stroke-width="3" points="90,62 250,66 380,100 480,160 580,215 690,228" />
<polyline fill="none" stroke="#c2570c" stroke-width="3" points="90,110 300,110 420,112 520,125 620,170 690,222" />
<polyline fill="none" stroke="#2e7d32" stroke-width="3" stroke-dasharray="7 4" points="90,66 250,70 380,82 480,105 580,145 690,205" />
<rect x="470" y="52" width="14" height="10" fill="#1f5fa6" />
<text x="490" y="61" font-family="Arial, sans-serif" font-size="11" fill="#222222">ARQ only</text>
<rect x="470" y="70" width="14" height="10" fill="#c2570c" />
<text x="490" y="79" font-family="Arial, sans-serif" font-size="11" fill="#222222">FEC only (fixed rate)</text>
<rect x="470" y="88" width="14" height="10" fill="#2e7d32" />
<text x="490" y="97" font-family="Arial, sans-serif" font-size="11" fill="#222222">Hybrid ARQ</text>
<text x="380" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Curves are qualitative illustrations of typical behavior, not measured data</text>
</svg>

---

### Design Considerations for Industrial Networks

**Latency budget.** Add up the worst-case time for a transmission, an acknowledgment timeout, and the allowed number of retries. If $N_r$ retries are allowed and each attempt can take up to $T_{out}$, then the worst-case delivery time for ARQ is roughly:

$$T_{worst} \approx (N_r + 1)\,T_{out}$$

**Example.** A Modbus RTU master uses a 200 ms response timeout with 3 retries. The worst-case time before it declares the slave failed is $4 \times 200 = 800$ ms. If the control loop must react within 500 ms, this configuration is too slow, and the timeout or retry count must be reduced, or the loop designed to tolerate the delay.

**Residual error probability.** The probability that a corrupted frame passes all checks is approximately the product of the frame error probability and the probability that the CRC fails to catch it (about $2^{-r}$ for an $r$-bit CRC under the random-error model). Retries and FEC reduce the frame error probability but do not change the CRC miss probability per erroneous frame. Higher-integrity applications need stronger checks and end-to-end protection.

**Retry limits and backoff.** Always bound the number of retries and use randomized or exponential backoff on shared media, to avoid retransmission storms.

**Idempotency.** Design commands so that repeating them does not cause harm (for example, "set valve to 40%" is idempotent, whereas "increase valve by 5%" is not). Use sequence numbers or transaction identifiers for non-idempotent operations.

**Choosing code rate.** A lower code rate gives more protection and less throughput. Pick the weakest code that meets the target residual error rate with margin, then confirm with measurements.

**Burst noise.** Where interference is bursty (motor drives, welding, switching relays), choose interleaving or symbol-based codes (Reed-Solomon), but check that the added latency is acceptable.

**Monitoring.** Track retry counters, CRC error counters, corrected-error counts (where the hardware exposes them), and signal quality indicators. A rising count of *corrected* errors is an early warning that the link margin is shrinking, even though the data still arrives correctly.

**Safety systems.** Functional-safety protocols treat the communication path as a "black channel" and add end-to-end CRCs, sequence counters, watchdogs, and addressing. They do not rely on the FEC or ARQ of the underlying network for integrity.

---

### Practical Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Modbus master shows many retries but data eventually arrives | Marginal serial link, noise, or slave too slow | Retry counters, termination and bias, cable routing, baud rate, slave response time |
| Link throughput collapses as load grows | Retransmission storms or congestion | Retry counts, queue depths, backoff settings, window size |
| TCP throughput is low on a long-delay link | Window smaller than the bandwidth-delay product | TCP window scaling, RTT, SACK support |
| Stop-and-wait protocol is slow on a satellite or WAN link | Low utilization ($1/(1+2a)$ with large $a$) | Move to a windowed protocol or add parallel sessions |
| Duplicate actions at the device after a retry | Non-idempotent command and lost ACK | Add sequence numbers or make commands idempotent |
| Wireless link works at close range but drops frames at the edge | Insufficient link margin | RSSI/SNR, retry rate, code rate or data rate selection |
| LoRa device uses much more energy than expected | High coding rate or spreading factor chosen for a link that does not need it | Coding rate, spreading factor, measured packet error rate |
| Occasional corrupted values pass all checks | Miscorrection or CRC escape, or corruption inside a gateway | End-to-end checks, FEC decoder statistics, gateway memory integrity |
| Optical or high-speed link shows many corrected FEC errors but no lost frames | Link margin shrinking (dirty connector, aging optics) | Pre-FEC BER counters, optical power levels, connector cleaning |
| Data Matrix or QR reads intermittently | Damage exceeds the code's correction capability | Print quality, lighting, error-correction level, symbol size |

Observed symptoms vary by device and implementation, so these are starting points rather than definitive diagnoses.

---

### Practice Problems

1. **FER.** A frame has 2000 bits and the independent BER is $5 \times 10^{-5}$. Estimate the frame error probability, then the average number of transmissions per frame under ARQ.
2. **Stop-and-wait.** A link has frame time $T_{frame} = 2$ ms and one-way propagation delay $T_{prop} = 5$ ms (ignore ACK time and processing). Compute $a$ and the utilization of stop-and-wait with no errors. What window size is needed to fill the link?
3. **Go-Back-N vs selective repeat.** With $a = 20$ and $P_f = 0.02$, compute the utilization of Go-Back-N and selective repeat, assuming a window large enough to fill the pipe.
4. **Distance.** A code has codewords `00000`, `01011`, `10101`, `11110`. Find $d_{min}$, and state how many errors it can detect and correct.
5. **Hamming.** Encode the data bits $d_1 d_2 d_3 d_4 = 0110$ using the Hamming (7,4) layout from this reference, then flip position 3 and show the syndrome.
6. **Repetition code.** With a 5-repetition code and bit error probability $p = 0.1$, compute the decoded bit error probability.
7. **Reed-Solomon.** An RS(255, 239) code over 8-bit symbols is used. How many parity symbols does it have, how many symbol errors can it correct, and what is the code rate?
8. **Worst-case delay.** A master uses a 150 ms timeout and 2 retries. What is the worst-case time before the slave is declared unreachable?

**Answers**

1. $P_f = 1 - (1 - 5 \times 10^{-5})^{2000} \approx 1 - e^{-0.1} \approx 0.095$, or about 9.5%. Average transmissions per frame $= 1/(1 - P_f) \approx 1.105$.
2. $a = 5/2 = 2.5$. $U = 1/(1 + 2a) = 1/6 \approx 16.7\%$. Window needed: $W \ge 1 + 2a = 6$ frames.
3. Go-Back-N: $(1 - 0.02)/(1 + 2 \times 20 \times 0.02) = 0.98/1.8 \approx 54.4\%$. Selective repeat: $1 - 0.02 = 98\%$.
4. Pairwise distances: `00000` vs `01011` = 3, `00000` vs `10101` = 3, `00000` vs `11110` = 4, `01011` vs `10101` = 4, `01011` vs `11110` = 3, `10101` vs `11110` = 3. So $d_{min} = 3$: it detects up to 2 errors and corrects 1.
5. $p_1 = d_1 \oplus d_2 \oplus d_4 = 0 \oplus 1 \oplus 0 = 1$. $p_2 = d_1 \oplus d_3 \oplus d_4 = 0 \oplus 1 \oplus 0 = 1$. $p_4 = d_2 \oplus d_3 \oplus d_4 = 1 \oplus 1 \oplus 0 = 0$. Codeword (positions 1 to 7): $1, 1, 0, 0, 1, 1, 0$ = `1100110`. Flip position 3: `1110110`. Syndrome: $s_1$ = positions 1, 3, 5, 7 = $1 \oplus 1 \oplus 1 \oplus 0 = 1$; $s_2$ = positions 2, 3, 6, 7 = $1 \oplus 1 \oplus 1 \oplus 0 = 1$; $s_4$ = positions 4, 5, 6, 7 = $0 \oplus 1 \oplus 1 \oplus 0 = 0$. Syndrome $= 011_2 = 3$, which correctly points to position 3.
6. A decoded bit is wrong if 3, 4, or 5 of the 5 copies are wrong: $P_b = \binom{5}{3}p^3(1-p)^2 + \binom{5}{4}p^4(1-p) + p^5 = 10(0.001)(0.81) + 5(0.0001)(0.9) + 0.00001 = 0.0081 + 0.00045 + 0.00001 = 0.00856$, about 0.86%. The raw 10% rate improves to under 1%, at a code rate of 1/5.
7. $n - k = 255 - 239 = 16$ parity symbols, so $t = 8$ symbol errors are correctable (or 16 erasures). Code rate $= 239/255 \approx 0.937$.
8. One original attempt plus 2 retries gives 3 attempts, so $3 \times 150 = 450$ ms.

**Conclusion**

Error correction closes the loop that error detection opens. ARQ repairs damage by asking the sender to try again, which keeps overhead low on clean links but adds delay and needs a return channel. Its three classic forms (stop-and-wait, Go-Back-N, and selective repeat) trade simplicity against efficiency, especially on links where the propagation delay is large compared with the frame time. FEC repairs damage at the receiver by adding structured redundancy, from simple repetition and Hamming codes to BCH, Reed-Solomon, convolutional, Turbo, and LDPC codes, so it works without a return path and with predictable latency, at the cost of constant overhead and a hard limit on the number of correctable errors. Hybrid ARQ combines both, adapting the amount of redundancy to the channel. Industrial designers choose among them according to the presence of a return channel, the timing requirements, the nature of the noise (random or bursty), and the cost of stale data, and they always keep end-to-end detection and watchdog mechanisms in place because no correction scheme is perfect.

**Related Topics**

- Error detection: parity, checksum, LRC, and CRC
- Sliding-window protocols: HDLC, TCP flow and congestion control
- Hamming codes, BCH codes, and Galois-field arithmetic
- Reed-Solomon coding and erasure coding
- Convolutional codes, trellis diagrams, and the Viterbi algorithm
- Turbo, LDPC, and polar codes
- Spread spectrum and channel coding in IEEE 802.15.4, LoRa, and WirelessHART
- Private 5G and HARQ in industrial wireless
- Black channel safety protocols (PROFIsafe, CIP Safety, FSoE)
- Bit error rate, signal-to-noise ratio, and Shannon capacity
- Watchdog timers and cyclic real-time communication
- Synchronous vs asynchronous transmission