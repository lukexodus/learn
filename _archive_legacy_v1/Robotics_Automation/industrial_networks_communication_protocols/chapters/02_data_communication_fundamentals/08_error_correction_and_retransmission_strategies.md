## Error Correction and Retransmission Strategies


Error detection tells a receiver that a frame is damaged. **Error control** decides what happens next. Two families of strategies exist: **Forward Error Correction (FEC)**, where the sender adds enough structured redundancy that the receiver can repair errors on its own, and **Automatic Repeat reQuest (ARQ)**, where the receiver signals a problem and the sender retransmits. **Hybrid ARQ (HARQ)** combines both. A refresher on the prerequisite concept: **error detection** uses a check value such as a parity bit or a Cyclic Redundancy Check (CRC), computed from the data and appended to it, so the receiver can recompute and compare to learn whether corruption occurred; detection alone cannot repair data. Industrial networks pick among these strategies according to latency limits, link direction, channel quality, and determinism requirements.

### Foundational Concepts

**Key Points**

- **Error correction** requires more redundancy than detection. A code with minimum Hamming distance $d_{min}$ (the smallest number of bit positions in which any two valid codewords differ) can detect up to $d_{min} - 1$ errors and correct up to $t = \lfloor (d_{min} - 1)/2 \rfloor$ errors.
- **Code rate** is the ratio of information bits to total transmitted bits:

$$R_c = \frac{k}{n}$$

where $k$ is the number of data bits and $n$ is the codeword length. Lower rates mean more redundancy and stronger protection, but lower useful throughput.

- **Coding gain** is the reduction in required signal-to-noise ratio (SNR) to reach a target bit error rate (BER) compared with an uncoded link.
- **Bit Error Rate (BER)** is the fraction of received bits in error. **Frame Error Rate (FER)** is the fraction of frames with at least one error. For independent bit errors with probability $p$ and a frame of $L$ bits:

$$FER = 1 - (1 - p)^L \approx L p \quad (\text{for small } p)$$

- **Round-Trip Time (RTT)** is the time for a frame to reach the receiver and for its acknowledgment to return. RTT determines how costly retransmission is.
- **Feedback channel**: ARQ requires a return path. FEC does not, which makes FEC the only option for simplex links (for example, one-way broadcast or data-diode paths).
- **Determinism**: ARQ makes delivery time variable because retransmissions add delay of unpredictable count. FEC delivery time is fixed by the code, but residual errors can still remain if errors exceed the code's capability.

### Strategy Overview

```mermaid
flowchart TD
    A[Error Control Strategies] --> B[FEC<br/>Forward Error Correction]
    A --> C[ARQ<br/>Automatic Repeat reQuest]
    A --> D[HARQ<br/>Hybrid ARQ]
    B --> B1[Block codes<br/>Hamming, BCH, Reed-Solomon]
    B --> B2[Convolutional codes<br/>Viterbi decoding]
    B --> B3[Modern codes<br/>Turbo, LDPC, Polar]
    C --> C1[Stop-and-Wait]
    C --> C2[Go-Back-N]
    C --> C3[Selective Repeat]
    D --> D1[Type I: FEC + detection + retransmit]
    D --> D2[Type II: incremental redundancy]
```

| Strategy | Needs Return Path | Latency Behavior | Bandwidth Cost | Best Suited For |
| --- | --- | --- | --- | --- |
| FEC | No | Fixed, low | Constant redundancy overhead | Simplex links, long-delay links, broadcast, noisy wireless |
| ARQ | Yes | Variable (retransmission delays) | Overhead only when errors occur | Low-error wired links, request/response control |
| HARQ | Yes | Bounded, lower than pure ARQ on poor links | Moderate | Cellular and other wireless links with varying quality |
| Redundant transmission (repeat N times) | No | Fixed | High | Very simple simplex telemetry |

### Forward Error Correction (FEC)

#### Repetition Codes

The simplest FEC transmits each bit $n$ times, and the receiver takes a **majority vote**. A 3x repetition code ($R_c = 1/3$) corrects any single error per 3-bit group. It is easy to implement but very inefficient.

**Example**

Data bit `1` is sent as `111`. If the channel flips one bit and the receiver gets `101`, majority vote returns `1`, correcting the error. If two bits flip (`001`), the vote returns `0`, an undetected wrong decision.

#### Hamming Codes

A **Hamming code** is a linear block code that corrects any single-bit error. A Hamming$(n, k)$ code uses $r$ parity bits, where $r$ satisfies:

$$2^r \ge k + r + 1$$

The well-known Hamming(7,4) code carries 4 data bits with 3 parity bits ($R_c = 4/7$) and has $d_{min} = 3$.

**Construction (Hamming(7,4))**

Bit positions are numbered 1 to 7. Positions that are powers of two (1, 2, 4) hold parity bits $p_1, p_2, p_4$; the remaining positions (3, 5, 6, 7) hold data bits $d_1, d_2, d_3, d_4$.

- $p_1$ covers positions 1, 3, 5, 7
- $p_2$ covers positions 2, 3, 6, 7
- $p_4$ covers positions 4, 5, 6, 7

Each parity bit is chosen so that the group it covers has even parity. At the receiver, the three parity checks form a binary **syndrome** $(s_4 s_2 s_1)$. A syndrome of `000` means no detected error; a nonzero syndrome equals the **position number** of the flipped bit.

```python
def hamming74_encode(d):
    """d is a list of 4 data bits [d1, d2, d3, d4]. Returns 7-bit codeword (positions 1..7)."""
    d1, d2, d3, d4 = d
    p1 = d1 ^ d2 ^ d4          # covers positions 1,3,5,7 -> data at 3,5,7 = d1,d2,d4
    p2 = d1 ^ d3 ^ d4          # covers positions 2,3,6,7 -> data at 3,6,7 = d1,d3,d4
    p4 = d2 ^ d3 ^ d4          # covers positions 4,5,6,7 -> data at 5,6,7 = d2,d3,d4
    return [p1, p2, d1, p4, d2, d3, d4]

def hamming74_decode(c):
    """c is a list of 7 bits. Returns (corrected data bits, error position or 0)."""
    c = c[:]
    s1 = c[0] ^ c[2] ^ c[4] ^ c[6]
    s2 = c[1] ^ c[2] ^ c[5] ^ c[6]
    s4 = c[3] ^ c[4] ^ c[5] ^ c[6]
    pos = s4 * 4 + s2 * 2 + s1
    if pos:
        c[pos - 1] ^= 1            # flip the erroneous bit
    return [c[2], c[4], c[5], c[6]], pos

data = [1, 0, 1, 1]
code = hamming74_encode(data)
print("Codeword:", code)

received = code[:]
received[4] ^= 1                    # inject a single-bit error at position 5
decoded, pos = hamming74_decode(received)
print("Error position:", pos)
print("Recovered data:", decoded)
```

**Output**



```
Codeword: [0, 1, 1, 0, 0, 1, 1]
Error position: 5
Recovered data: [1, 0, 1, 1]
```

Adding one **overall parity bit** produces the extended Hamming code (SECDED: Single Error Correction, Double Error Detection, $d_{min} = 4$). SECDED codes are standard in server ECC memory and are used in some industrial controller memories.

#### BCH and Reed-Solomon Codes

- **BCH codes** are cyclic block codes that correct multiple bit errors ($t$ errors) using algebraic decoding over Galois fields.
- **Reed-Solomon (RS) codes** are non-binary BCH codes operating on **symbols** (commonly 8-bit bytes) rather than bits. An $RS(n, k)$ code over symbols corrects up to $t = \lfloor (n - k)/2 \rfloor$ symbol errors, and up to $n - k$ **erasures** (errors whose positions are known).

Because RS codes work on symbols, they are especially effective against **burst errors**: a burst that damages many consecutive bits corrupts only a few symbols. RS(255,223) corrects up to 16 byte errors per codeword. RS codes appear in optical media, digital broadcasting, and some industrial wireless and long-haul telemetry links.

#### Convolutional Codes and Viterbi Decoding

A **convolutional code** produces output bits as a function of the current and previous input bits, using a shift register of **constraint length** $K$. The code rate is typically $1/2$ or $1/3$ (higher rates via **puncturing**). Decoding uses the **Viterbi algorithm**, which finds the maximum-likelihood path through a trellis. With **soft-decision** decoding (using the received signal's reliability rather than a hard 0/1 decision), convolutional codes provide substantial coding gain. IEEE 802.11a/g Wi-Fi uses a rate-1/2, $K = 7$ convolutional code with puncturing to rates 2/3 and 3/4.

#### Turbo, LDPC, and Polar Codes

- **Turbo codes** combine two convolutional encoders with an interleaver and iterative decoding, approaching the Shannon limit. Used in 3G/4G cellular.
- **Low-Density Parity-Check (LDPC) codes** use sparse parity-check matrices and iterative belief-propagation decoding. Used in Wi-Fi (802.11n and later), 5G NR data channels, and DVB-S2.
- **Polar codes** achieve capacity for certain channels with a structured construction and are used in 5G NR control channels.

**Shannon limit reminder**: the maximum error-free rate of a noisy channel of bandwidth $B$ and signal-to-noise ratio $SNR$ (linear) is $C = B \log_2(1 + SNR)$. Modern codes operate within a small fraction of a dB of this limit at large block lengths.

#### Interleaving

**Interleaving** rearranges the order of coded symbols before transmission so that a burst of channel errors is spread across many codewords after de-interleaving. Each codeword then sees only a few errors, which the code can correct. Interleaving trades added latency (the interleaver must fill before transmission) for burst-error resilience, so it is used mainly on wireless and long-delay links rather than latency-critical fieldbus links.

```mermaid
flowchart LR
    A[Data] --> B[FEC Encoder]
    B --> C[Interleaver]
    C --> D[Modulator]
    D --> E[Noisy Channel<br/>with burst errors]
    E --> F[Demodulator]
    F --> G[De-interleaver<br/>spreads burst]
    G --> H[FEC Decoder<br/>corrects scattered errors]
    H --> I[Recovered Data]
```

#### FEC Trade-Offs

**Key Points**

- **Advantages**: no return channel needed; delivery latency is constant; well suited to long-delay links (satellite, deep-space) where retransmission is too slow; suitable for broadcast to many receivers without per-receiver feedback storms.
- **Disadvantages**: redundancy is paid on every frame, even when the channel is clean; decoder complexity (especially for turbo/LDPC) increases cost and power; if errors exceed the correction capability, corruption may pass undetected unless FEC is combined with an error-detecting code such as a CRC.
- FEC is typically **paired with a CRC**: the FEC decoder repairs what it can, then the CRC verifies the result.

### Automatic Repeat reQuest (ARQ)

ARQ uses error detection plus feedback. The receiver returns **acknowledgments** to confirm correct receipt, and the sender retransmits lost or damaged frames.

**Control message types**

- **ACK**: positive acknowledgment of correct receipt.
- **NAK (or NACK)**: negative acknowledgment reporting a corrupted or missing frame.
- **Timeout**: the sender starts a **retransmission timer** when it sends a frame; if no acknowledgment arrives before the timer expires, the sender retransmits. The timeout must exceed the RTT plus receiver processing time.
- **Sequence numbers**: each frame carries a number so the receiver can detect duplicates (caused by lost acknowledgments) and reordering.

#### Stop-and-Wait ARQ

The sender transmits one frame, then waits for an acknowledgment before sending the next.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Frame 0
    R-->>S: ACK 1
    S->>R: Frame 1 (corrupted)
    Note over R: CRC fails, frame discarded
    Note over S: Timeout expires
    S->>R: Frame 1 (retransmit)
    R-->>S: ACK 0
```

With frame transmission time $T_f$, one-way propagation delay $T_p$, and negligible acknowledgment size and processing time, the link **utilization** without errors is:

$$U = \frac{T_f}{T_f + 2T_p} = \frac{1}{1 + 2a}, \quad a = \frac{T_p}{T_f}$$

Stop-and-Wait wastes capacity whenever $a$ is large (long links or short frames). With frame error probability $P_f$ (frames and acknowledgments assumed to fail independently in the simplest model where only data frames are lost), the expected number of transmissions per frame is $1/(1 - P_f)$, so:

$$U = \frac{1 - P_f}{1 + 2a}$$

**Sequence number requirement**: a 1-bit sequence number (alternating 0 and 1) suffices, which is why this scheme is also called the **alternating bit protocol**.

**Industrial relevance**: master/slave protocols such as Modbus RTU behave as application-level Stop-and-Wait, since the master sends one request and waits for the response (or a timeout) before issuing the next.

#### Go-Back-N ARQ

The sender may transmit up to $N$ frames (the **window size**) without waiting for acknowledgments. The receiver accepts frames only **in order**. When a frame is lost or damaged, the receiver discards it and all subsequent out-of-order frames, and the sender **goes back** and retransmits from the lost frame onward. Acknowledgments are typically **cumulative**: an acknowledgment for frame $n$ confirms all frames up to $n$.

- Receiver window size is 1 (no buffering of out-of-order frames).
- With $m$-bit sequence numbers, the sender window is limited to $N \le 2^m - 1$.
- To keep the link busy (a continuous pipeline), the window should cover the bandwidth-delay product:

$$N \ge 1 + 2a$$

- Utilization without errors is $\min\left(1, \frac{N}{1 + 2a}\right)$. With frame error probability $P_f$, the standard analysis gives:

$$U = \frac{N(1 - P_f)}{(1 + 2a)(1 - P_f + N P_f)} \quad (N < 1 + 2a)$$

and, when the window is large enough to fill the pipe ($N \ge 1 + 2a$):

$$U = \frac{1 - P_f}{1 + 2a P_f}$$

```mermaid
sequenceDiagram
    participant S as Sender (window N=4)
    participant R as Receiver
    S->>R: Frame 0
    S->>R: Frame 1 (lost)
    S->>R: Frame 2
    S->>R: Frame 3
    Note over R: Frame 2 and 3 out of order, discarded
    R-->>S: NAK 1 (or ACK 0 repeated)
    S->>R: Frame 1 (go back)
    S->>R: Frame 2
    S->>R: Frame 3
    R-->>S: ACK 4
```

**Advantages**: simple receiver (no reordering buffer); good throughput on low-error links.

**Disadvantages**: one error triggers retransmission of many good frames, which is wasteful at high error rates or large windows.

#### Selective Repeat ARQ

The sender retransmits **only** the damaged or lost frames. The receiver has a window larger than 1 and **buffers out-of-order frames**, delivering them to the upper layer in sequence once gaps are filled. Acknowledgments are typically per-frame (individual ACKs) or selective (SACK blocks).

- With $m$-bit sequence numbers, both sender and receiver windows are limited to $N \le 2^{m-1}$. A larger window causes ambiguity between new frames and retransmitted old frames after a wrap-around of sequence numbers.
- Efficiency with window large enough to fill the pipe:

$$U = 1 - P_f$$

```mermaid
sequenceDiagram
    participant S as Sender (window N=4)
    participant R as Receiver (buffers out-of-order)
    S->>R: Frame 0
    S->>R: Frame 1 (lost)
    S->>R: Frame 2
    S->>R: Frame 3
    R-->>S: ACK 0
    R-->>S: ACK 2 (buffered)
    R-->>S: ACK 3 (buffered)
    Note over S: Timer for Frame 1 expires
    S->>R: Frame 1 (only this frame retransmitted)
    R-->>S: ACK 1
    Note over R: Delivers frames 1, 2, 3 in order
```

**Advantages**: best bandwidth efficiency under errors; TCP with SACK behaves in this style.

**Disadvantages**: more complex sender and receiver (buffers, per-frame timers, reordering logic).

#### ARQ Comparison

| Attribute | Stop-and-Wait | Go-Back-N | Selective Repeat |
| --- | --- | --- | --- |
| Sender window | 1 | Up to $2^m - 1$ | Up to $2^{m-1}$ |
| Receiver window | 1 | 1 | Same as sender |
| Retransmission on error | The single frame | The lost frame and all following | Only the lost frame |
| Receiver buffering | None | None | Required |
| Sequence number bits | 1 | $m$ | $m$ |
| Efficiency on long links | Poor | Good at low error rates | Best |
| Complexity | Lowest | Moderate | Highest |
| Typical use | Modbus master/slave, simple serial protocols | HDLC/LAPB (modulo-8 default), older link layers | TCP with SACK, modern transport and link layers |

#### Timer and Retry Design

**Key Points**

- The retransmission timeout should be based on measured RTT plus a margin. TCP estimates a smoothed RTT and RTT variance and applies **exponential backoff** after successive timeouts to avoid congesting the network.
- On serial industrial buses, timeouts are commonly fixed values derived from baud rate, frame length, and slave processing time, plus a configurable **retry count** (for example, 2 to 3 retries) before the master declares the slave **offline** and moves on.
- Retransmitting without limit can starve other nodes and cause unbounded delay. Industrial protocols therefore bound retries and raise a **communication fault** so the application can enter a safe state.
- **Duplicate handling**: if only the acknowledgment was lost, the retransmitted frame is a duplicate. The receiver must recognize it through sequence numbers (or transaction identifiers) and avoid executing a command twice. This matters for **non-idempotent** operations such as "increment counter" or "toggle output"; idempotent commands such as "set output to 1" tolerate duplication.

**Example: Master Retry Loop for a Serial Request**

```python
import time

def request_with_retries(send, receive, frame, timeout_s=0.5, max_retries=3):
    """Application-level Stop-and-Wait with bounded retries.

    send(frame)      -> transmits the frame
    receive(timeout) -> returns a valid response bytes object, or None on timeout/CRC error
    """
    attempt = 0
    while attempt <= max_retries:
        send(frame)
        response = receive(timeout_s)
        if response is not None:
            return response
        attempt += 1
        time.sleep(0.05 * attempt)          # small linear backoff between attempts
    raise TimeoutError("Slave did not respond; raising communication fault")
```

### Hybrid ARQ (HARQ)

HARQ combines FEC with ARQ so that each transmission attempt benefits from error correction, and retransmissions carry additional information rather than being blindly discarded.

- **Type I HARQ**: every frame carries FEC plus an error-detecting code. If decoding fails (the CRC check fails after correction), the receiver discards the frame and requests a retransmission of the same coded frame.
- **Type II HARQ (Incremental Redundancy)**: the first transmission carries a high-rate (lightly protected) version. If it fails, the retransmission carries **additional parity bits** rather than a full repeat, and the receiver **combines** the stored first attempt with the new redundancy, effectively lowering the code rate progressively.
- **Chase Combining**: retransmissions repeat the same coded bits, and the receiver adds the soft values of all copies, improving the effective SNR.

HARQ is standard in LTE and 5G NR (which use fast retransmission cycles with soft combining), and in some other wireless systems. It improves throughput over pure ARQ on channels with varying quality, at the cost of receiver soft-buffer memory.

### Applying Strategies in Industrial Networks

| Network / Protocol | Error Control Approach | Notes |
| --- | --- | --- |
| Modbus RTU / ASCII | Detection (CRC-16 / LRC) plus master timeout and retry | Application-level Stop-and-Wait; retry count configurable |
| Modbus TCP, EtherNet/IP (explicit), OPC UA over TCP | TCP ARQ (cumulative ACK, retransmission timer, fast retransmit, SACK) | Ethernet FCS discards damaged frames before TCP sees them |
| Ethernet (IEEE 802.3) | Detection only (CRC-32 FCS); damaged frames are silently dropped | Recovery is left to upper layers |
| PROFINET RT/IRT, EtherNet/IP implicit I/O (UDP), EtherCAT | Detection plus cyclic re-transmission of fresh process data with watchdogs | The next cycle supplies new data, so per-frame ARQ is unnecessary; lost cycles are counted against a watchdog |
| CAN | Detection (CRC-15, stuff, form, ACK checks) with **automatic retransmission** on error frames | Transmitter automatically retries after an error frame; error counters lead to error-passive and bus-off states |
| PROFIBUS DP | Detection plus master retry; slave marked failed after a configured retry limit | Master/slave polling |
| HDLC / LAPB | Go-Back-N (or selective reject in extended variants) with sequence numbers | Windows commonly modulo-8 or modulo-128 |
| WirelessHART / ISA100.11a (IEEE 802.15.4) | MAC-level acknowledgments and retries, channel hopping, path diversity (graph routing) | TDMA slots reserved for retries on alternate channels or paths |
| Wi-Fi (IEEE 802.11) | MAC-level ACK and retry with backoff; convolutional/LDPC FEC in the PHY | Retry limits configurable; rate adaptation lowers rate after failures |
| LTE / 5G NR | HARQ at the MAC layer plus ARQ at the RLC layer | Multiple parallel HARQ processes |
| Safety protocols (PROFIsafe, CIP Safety, FSoE) | Detection (safety CRC), sequence counters, timeouts; **no reliance on correction** | On error or timeout, the safety function enters the safe state instead of recovering data silently |

**Cyclic data versus event data**

- **Cyclic process data** (I/O values refreshed every cycle) usually **does not use per-frame retransmission**. A lost update is superseded by the next cycle, and retransmitting stale data adds delay for no benefit. The watchdog tolerates a configured number of consecutive misses.
- **Acyclic or event data** (parameter writes, alarms, file transfers) requires reliable delivery and typically rides on a transport with ARQ (such as TCP) or an application-level acknowledgment scheme.

**Safety perspective**

In functional-safety communication, the **black channel** principle assumes the underlying network can corrupt, delay, duplicate, reorder, or lose messages. The safety layer counters these with safety CRCs, sequence numbers, timestamps or counters, and watchdog timeouts, and it treats an uncorrectable problem as a trigger for a **safe state** rather than trying to repair and continue silently.

### Selecting a Strategy

| Condition | Preferred Approach |
| --- | --- |
| Simplex link, no return path | FEC (or repeated transmission) |
| Very long propagation delay (satellite) | FEC or HARQ with large windows; avoid Stop-and-Wait |
| Low-error wired link, short frames | Detection plus simple ARQ or cyclic refresh |
| High-error wireless link with interference | FEC (convolutional/LDPC) plus ARQ or HARQ, frequency hopping, retries on alternate channels |
| Hard real-time cyclic control | Detection plus watchdog; skip per-frame retransmission; redundancy at the topology level (rings, PRP/HSR) |
| Large data transfers over noisy channel | Selective Repeat (for example, TCP with SACK) |
| Bursty interference | RS codes or interleaving with FEC |
| Safety-critical command paths | Detection, sequence counting, timeouts, fail-safe reaction |

**Topology-level redundancy** offers a related, retransmission-free approach for deterministic networks: **PRP (Parallel Redundancy Protocol)** sends each frame over two independent networks simultaneously and discards the duplicate at the receiver, while **HSR (High-availability Seamless Redundancy)** sends duplicates in both directions around a ring. Both provide zero recovery time after a single failure, at the cost of duplicated bandwidth.

### Common Pitfalls

**Key Points**

- **Retransmission storms**: aggressive timeouts on a congested or lossy network create more traffic, worsening the loss. Use backoff and bounded retries.
- **Timeout set below actual RTT**: causes spurious retransmissions and duplicate frames.
- **Ignoring non-idempotent commands**: retrying a write that already succeeded (with a lost acknowledgment) can execute an action twice. Use transaction identifiers or design commands as idempotent.
- **Retransmitting stale cyclic data**: wastes bandwidth and adds jitter; prefer the next cycle's fresh value.
- **Assuming FEC removes the need for detection**: residual errors beyond the code's capability can be accepted as valid data unless a CRC follows the decoder.
- **Window size larger than sequence number space allows**: for Selective Repeat, windows above $2^{m-1}$ produce ambiguity between old and new frames.
- **Masking persistent errors**: a link that "works" only because of frequent retries hides a physical fault (cable damage, EMI, termination, grounding). Monitor retry counters and CRC/FCS errors as health indicators.
- **Unbounded latency assumptions**: ARQ delivery time depends on the channel; control loops needing bounded latency must have a defined fallback when retries are exhausted.

**Behavioral Note**: throughput, latency, and retry behavior depend on implementation, configuration, channel conditions, and vendor firmware. The formulas above use idealized models (independent errors, negligible acknowledgment size); validate against measurements in the target network.

### Practical Diagnostics

- Track **retry counts**, **timeout counts**, and **CRC/FCS error counters** per device or port. Rising counts indicate degrading links before outright failure.
- On TCP-based links, packet captures reveal retransmissions, duplicate ACKs, and SACK blocks, which help distinguish network loss from application slowness.
- For serial buses, a spike in retries after a configuration change often traces to mismatched baud rate, parity settings, or missing termination.
- For wireless links, monitor packet delivery ratio, per-channel retry rates, and signal strength; blacklist poor channels where the protocol supports it.

### Conclusion

Error control completes the reliability picture that error detection begins. FEC repairs errors at the receiver using structured redundancy (repetition, Hamming, BCH, Reed-Solomon, convolutional, turbo, and LDPC codes), at the cost of constant overhead and with no need for a return path. ARQ (Stop-and-Wait, Go-Back-N, Selective Repeat) recovers from errors by retransmission, paying bandwidth only when errors occur but introducing variable delay. HARQ merges the two for fluctuating wireless channels. Industrial networks choose according to their constraints: retry-based master/slave exchanges on serial buses, TCP reliability for acyclic data, cyclic refresh with watchdogs for real-time control, topology-level redundancy for seamless failover, robust FEC and channel hopping for wireless, and detect-and-fail-safe behavior for safety functions.

**Related Topics**

- Error detection methods: parity, LRC, checksums, and CRC
- TCP reliability mechanisms: sliding window, congestion control, and SACK
- Flow control: XON/XOFF, RTS/CTS, credit-based, and IEEE 802.3x PAUSE
- Bit error rate analysis and channel modeling (AWGN, fading, burst models)
- Galois field arithmetic for BCH and Reed-Solomon codes
- Viterbi and belief-propagation decoding algorithms
- PRP and HSR redundancy protocols (IEC 62439-3)
- Ring redundancy protocols: MRP, RSTP, and DLR
- Black-channel principle and safety communication layers
- WirelessHART and ISA100.11a reliability: channel hopping, blacklisting, and graph routing